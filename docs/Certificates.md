# Auditing the generated Lean proofs

The [formalv2 snapshot](https://github.com/sheilman77/one_third_two_thirds_formalv2/tree/7ad40d624cd6099c8e2c67ffa5289fa49489b111)
contains 18,982 generated files in `NOTT/KProof/Run` and `NOTT/KProof/Paged`.
Together they contain 3,287,309,101 bytes, including 1,241,844 occurrences
of `decide +kernel`. These figures concern just those two directories.

## Read the original Lean text

From the project root, use Python 3.10 or later with the standard `lzma` module.
On Windows the executable may be called `python`.

```sh
python3 inspect_certificates.py NOTT/KProof/Run/R00010.lean
python3 inspect_certificates.py NOTT/KProof/Paged/R00091/L96P1/Pages00000.lean
python3 inspect_certificates.py --jobs 2
```

The first two commands print complete original modules, including their imports.
The last reconstructs every generated file in memory and compares its SHA-256
digest with the original [manifest](../data/formalv2-SHA256SUMS).
To check the reference independently, compare that manifest with
[SHA256SUMS at the original commit](https://github.com/sheilman77/one_third_two_thirds_formalv2/blob/7ad40d624cd6099c8e2c67ffa5289fa49489b111/SHA256SUMS).
The comparison covers the generated files only. The Lean port changes other
parts of the project, including imports and some proof scripts.

## How the compact version builds

Each file declares its imports in plain text. Lean's module system makes
the imports public and exposes definitions that later calculations unfold.
There are 17,226 adjacent `.lean.xz` files. Each contains the original
UTF-8 Lean command text for a portion of one module. When a final exclusion
theorem is separate from the data, it can also be read in the main file.
The other 1,756 modules in these directories use ordinary source text throughout.

The [reader](../NOTT/Certificates.lean) runs the local Python standard library
with isolated startup to decompress a single bounded XZ stream. It requires a
regular file at the path determined by the module name. It accepts no network
inputs or serialized Lean proof objects. Lean parses and elaborates declarations
and checks the proofs, including each call to `decide +kernel`. The only
role of the digest in the module comment is source integrity. A digest
does not prove a theorem.

The [source checker](../verify.py) verifies the release manifest and the
digest and path in each module. Lake tracks the `.lean` source directly.
After editing a payload, update its digest in the corresponding source and
regenerate the release manifest. Use a fresh build to verify the new snapshot.
The original-file comparison should fail if the original commands have changed.

## Build with plain-text sources

For an independent inspection, write a **new directory outside this checkout**.
This takes over 3.3 GB before dependencies and build products. The export contains
the Lean 4.37 project, toolchain, dependencies manifest and notices. The generated
modules are ordinary Lean text. They use the migrated module headers and no XZ
reader. The original two-directory comparison runs during export.

```sh
python3 inspect_certificates.py --expand ../balance-plain --jobs 2
cd ../balance-plain
lake exe cache get
lake build +Verify:olean +Challenge:olean +Solution:olean
```

Use the expanded directory only for local review. Its size exceeds Palomar's
checkout limit. Keep the compact tree, including the XZ files, for the submission.
An export or a successful checksum comparison does not establish successful
Lean compilation or independent kernel replay.
