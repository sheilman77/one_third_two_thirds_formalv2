# Publishing the candidate with GitHub Desktop

Use the [formalv2 repository](https://github.com/sheilman77/one_third_two_thirds_formalv2).
The candidate was prepared from commit
`7ad40d624cd6099c8e2c67ffa5289fa49489b111`. That commit identifies the
starting point. Palomar needs the new commit created below.

1. In [GitHub Desktop](https://desktop.github.com/), use **File → Clone repository → URL**
   and paste the repository URL. If you have it already, select it and update
   `main` with **Fetch origin** and **Pull origin** if offered. Start with
   a clean Changes tab. If the repository has advanced since the starting
   commit, reconcile newer work before replacing files.
2. Use **Current Branch → New Branch**, name it `palomar`, and base it on `main`.
   Use **Repository → Show in Explorer** or **Show in Finder**.
3. Extract the ZIP separately. Copy its contents into the clone's top level.
   Merge matching folders and replace matching files. Leave `.git` alone.
   The new `Challenge.lean` should be beside the existing `Verify.lean`.
   Include hidden files, particularly `.github/workflows/palomar-preflight.yml`,
   `.gitattributes` and `.gitignore`. In Finder, Command–Shift–period toggles
   hidden files. Keep every `.lean.xz` file compressed.
4. In **Changes**, expect many thousands of files. Check that the new files are
   at the top level and that no build products, extracted second copy or ZIP
   are included. The compact snapshot preserves the original paths. You
   should see no deletions when starting from the specified commit.
5. Enter a summary such as “Prepare the 1/3–2/3 conjecture for Palomar”.
   Click **Commit to palomar**, then **Publish branch** or **Push origin**.
   There is no need to merge the branch to test it.
6. Open [Actions](https://github.com/sheilman77/one_third_two_thirds_formalv2/actions).
   The workflow first checks the release and reconstructs the generated files.
   A separate job requests a full mechanical check from the pinned
   [Palomar verifier](https://github.com/PalomarRegistry/PalomarSubmission/tree/e6254aed82dfc3bace3b4a7109c2c29a1cca56e8).
   Only the second job attempts the proof build and independent checks.
   A green source job alone is insufficient.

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
