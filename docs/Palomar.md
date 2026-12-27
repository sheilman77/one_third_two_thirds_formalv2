# Publishing the candidate with GitHub Desktop

Use the [formalv2 repository](https://github.com/sheilman77/one_third_two_thirds_formalv2).
This package is based on commit
`11616d850bd04990e8e49d26002b87e9e7a03103`. It contains the entire project.

1. Unpack into an empty directory. Check that `Solution.lean`, the `NOTT`
   folder and the hidden `.github` directory sit together at the top level.
   Keep every `.lean.xz` file compressed.
2. Open a terminal in the extracted directory and run the commands below.
   These commands check the source files and inventory. A complete proof check
   still requires a build and replay. See the main README.

   ```sh
   python3 verify.py
   python3 inspect_certificates.py --jobs 2
   ```

3. In GitHub Desktop start a new branch, e.g. `palomar-optimized`, from the
   specified commit in a clean checkout. Reconcile any newer work first.
   In that branch move `NOTT/KProof/Run` and `NOTT/KProof/Paged` **out of the
   checkout** so old page modules cannot remain. Copy all files from the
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

A standard preflight has 19,800 seconds of execution time. This proof may
take longer. If a run times out or exhausts memory, keep the run URL and
ask in the **#Palomar** channel on [Lean Zulip](https://leanprover.zulipchat.com/)
about a larger runner. Include the repository, commit, failed step and log.
If Lean reports an error, resolve it and rerun the check on the new commit.

## Registration

After verification, open the successful commit on GitHub and copy its full
40-character SHA. Follow [Palomar's instructions](https://palomar-registry.org/how-to-submit)
at the [submission site](https://submit.palomar-registry.org/).

| Field | Value |
| --- | --- |
| Public repository | `sheilman77/one_third_two_thirds_formalv2` |
| Commit | The new verified commit's full SHA |
| Project directory | Repository root |
| Comparator configuration | `comparator.json` |
| Metadata | `formalization.yaml` in the root |
| Declaration | `BalanceSubmission.main_result` |

The workflow does not submit a registration. Check the authorship, attribution
and licensing in the public commit before submitting. A successful preflight
does not imply acceptance.
