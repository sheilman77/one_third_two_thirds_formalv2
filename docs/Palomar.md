# Publishing the candidate with GitHub Desktop

Use the [formalv2 repository](https://github.com/sheilman77/one_third_two_thirds_formalv2).
This package is based on commit
`21388f4731717ddd841ffc9ae70391e352048105`. It contains the entire project.

1. Unpack into an empty directory. Check that `Solution.lean`, the `NOTT`
   folder and the hidden `.github` directory sit together at the top level.
   The case proofs are plain Lean files.
2. Open a terminal in the extracted directory and run the commands below.
   These commands check the source files and inventory. A complete proof check
   still requires a build and replay. See the main README.

   ```sh
   python3 verify.py
   python3 inspect_certificates.py --jobs 2
   ```

3. In GitHub Desktop start a new branch, e.g. `palomar-rapid`, from the
   specified commit in a clean checkout. Reconcile any newer work first.
   In a **fresh checkout** on that branch, move the entire `NOTT` directory
   outside the checkout to keep obsolete cases and the previous reader out of the build. Copy all files from the
   extracted directory into the checkout, replacing matching files. Include
   hidden files and keep the checkout's `.git` folder intact.
4. Run both source checks again in the checkout. Expect thousands of changed
   and removed files. Confirm that no build products or ZIP files are staged.
   Commit the changes and publish the new branch when ready. The supplied
   workflow triggers automatically only on pushes to `palomar`.
5. After a successful local build, and when capacity and cooldown allow,
   select the new branch under **Actions → Palomar mechanical preflight → Run
   workflow**. A green source job confirms file consistency. The second job
   performs the actual preflight. Preserve the report for the new commit.

## Timing

Allow four hours for all phases together when evaluating this candidate.
The earlier [failed run](https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/52183252119)
spent 8,432 seconds in the solution build and 11,102 seconds in Comparator
before the deadline. The latter is a lower bound on the old replay time.
The [Palomar runner documentation](https://github.com/PalomarRegistry/PalomarSubmission)
describes the separate 19,800-second production limit shared by the phases.
The four-hour target leaves 5,400 seconds of that limit unused.

Look for a successful **full** preflight. In its mechanical report check the elapsed
time for the whole job as well as the entries in `resource_summary` for the solution
build, export, comparator and additional checks. A completed source check or sample
benchmark gives no full-job time. A completed job above 14,400 seconds still misses
the four-hour target. Compare runs on the same hardware and workflow revision.
