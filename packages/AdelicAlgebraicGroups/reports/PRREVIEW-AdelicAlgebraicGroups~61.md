# Review of AdelicAlgebraicGroups (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review: since `94f6fb5` the head gained one commit, a merge of `main`, and in this folder it changes only the two generated files `STATUS.md` and `PROGRESS.md`, which are `main`'s byte for byte. `README.md` and `Suggested.lean` are as the previous review accepted them, the citations of this roadmap in the other folders are unchanged, and the description still agrees with the head in every sentence about this roadmap. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `94f6fb5` raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4 Check, cited by the merged status text: `d^×x` is the product of `(1 − q_v⁻¹)⁻¹ |dx/x|_v` | `q_v = 2, 3`; a constant factor; `K = ℚ` without factors | `(1/2)·2 = 1`, `(2/3)·(3/2) = 1`; constant `c`: `c/2 = 1` and `2c/3 = 1` incompatible; `∏_p (1 − 1/p) = 0` | true; status text agrees with the README | none |
| The folder's change since `94f6fb5` | diff of the folder; the merge commit's two parents | 2 files, 26 insertions, 18 deletions, both generated; diff against the `main` parent `72435ad`: empty; `README.md`, `Suggested.lean`: 0 lines | no statement changed | none |
| Folder against the merge base | diff against `main` | `README.md` 330 insertions, 3 deletions; headings 4 added (§2.8, §2.9, §3.9, §4.15), 0 removed; Lean declarations 0 changed | as at `94f6fb5` | none |
| Citations of this roadmap elsewhere, since `94f6fb5` | changed lines naming the roadmap, outside the folder | 2 lines, both in the generated status file of ArithmeticLocallySymmetricSpaces; 0 in any README or Lean file | no citation changed | none |
| Description: "51 README files and eight Lean files" | file list against the merge base | 51 + 8 = 59 files, 0 outside the roadmap folders | agrees | none |
| Description: #3027 "inserts a §2.6 at the end of Layer 2 … the only conflict of an open pull request with this head in that README" | trial merges with the live heads of #3027 (`bc61eb1`), #5417 (`0cf3975`) and `main` (`c5d46a6`) | #3027: 1 conflict block in this README, `### 2.8`/`### 2.9` against `### 2.6`; #5417: 0; `main`: 0 | agrees; order stated | none |
| Description: list entry "AdelicAlgebraicGroups: §2.8, §2.9, §3.9, §4.15"; §3.1 "gains a condition at the archimedean places" | live description, 15 mentions of the roadmap | same sentences as at `94f6fb5`; README unchanged | agrees | none |

The rows for the roadmap's own statements stand as in the previous review, of `94f6fb5`: the diff since then changes none.

- No section of the README changed, so no supplier citation was added or altered and the table of supplier citations has no row this round.
- The merge resolved by hand only the READMEs of AlgebraicModuliForArithmeticGeometry and ShimuraVarietiesPartII; neither change names this roadmap. `main`'s copy of this folder's README did not change between the old and the new merge base.
- Source locators checked against the text: 0 this round (the seeded sample falls in no changed passage). Library declarations opened at the pin: 0; the pins are unchanged since `94f6fb5`.
- The declarations the merged status text links (the idele measure through convergence factors) are of a Tau Ceti commit later than the pin; the README claims none of them.
- Record: against `main` no layer is removed or retitled, no heading is removed, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check of the worker passed. Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- The description was read at the live head of the pull request, which is two commits past `bdfdddf`; those commits change other folders only and leave this one untouched.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared (as at `94f6fb5`; no id this README cites is dropped by an open pull request, and this one drops none).

Source independence: 0 passages compared with 0 sources (changed passages only: the README and the Lean file have no changed passage since `94f6fb5`), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request (149 declarations, 106 units, 27 suppliers), were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
