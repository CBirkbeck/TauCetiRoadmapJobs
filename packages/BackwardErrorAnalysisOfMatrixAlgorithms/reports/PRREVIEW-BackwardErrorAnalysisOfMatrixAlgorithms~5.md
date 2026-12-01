# Review of BackwardErrorAnalysisOfMatrixAlgorithms (pull request #3319 at 83b02d4)

**Verdict:** accepted

**Summary.** Accepted: incremental re-review of the 31 lines changed since `9290f84`, and no finding remains. The change only turns five mentions of MatrixFactorizationsAndSparseElimination into links, that roadmap being on main now; the link target, every section it is cited for (§§2.1–2.2, 3.1, 4.1, 5.1–5.2, 6.1) and the three definitions copied from it were checked against main and agree. There are two format notes and no small correction. The questions for the humans who approve are unchanged.

## N01 — The open copy of Higham–Mary numbers theorems and algorithms in one sequence

Carried from the previous review, unchanged at this head. The reference entry for Higham–Mary says its numbers are those of the journal version. A reader with the authors' open manuscript on HAL (hal-03537373v2) finds the same results on the same pages under other numbers: Theorem 6.2 for the README's Theorem 6.1 (HM line 949), Theorems 4.2–4.3 for 4.1–4.2 (HM lines 653, 692), Algorithm 7.3 and Theorem 7.4 for Algorithm 7.2 and Theorem 7.2 (HM lines 1122, 1176). One clause saying so would help.

## N02 — The supplier-contract heading for MatrixFactorizationsAndSparseElimination is still plain text

The headings "From FloatingPointArithmetic" and "From ConditioningAndPerturbation" in the supplier contracts are links, and the five mentions changed here now are; the heading "From MatrixFactorizationsAndSparseElimination" (README line 785) is not, although the roadmap is on main. Linking it would make the three headings for suppliers on main uniform.

## Previous findings

- none: the previous report, of `9290f84`, had no finding (R) and no small correction; its one format note is not taken up and is written again as N01.

## Verified sound

| Statement or passage | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Link `../MatrixFactorizationsAndSparseElimination/README.md` (5 places: overview, *Needs* of 1.3, 3.1, 4.1, scope bullet) | path from this folder, on main | resolves to `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/README.md` on main; absent on the branch itself, which predates it | resolves after merge | none |
| Sections cited with the link | headings on main | §2.1 line 174, §2.2 line 203, §3.1 line 251, §4.1 line 291, §5.1 line 399, §5.2 line 419, §6.1 line 452; Conventions line 63 | all present | none |
| 3.1 *Needs*, §4.1 `entryMax` | `[[1, −3], [2, 0]]`; empty matrix | main: `Finset.univ.sup ‖A i j‖₊`, value 3, and 0; local copy: same body, same values | identical | none |
| 4.1 *Needs*, §5.1 `householder` | `v = 0`; `v = e₀`, `m = 2` | main: `1 − (2/(star v ⬝ᵥ v)) • vecMulVec v (star v)`: `I` (2/0 = 0), `diag(−1, 1)`; local copy: same body | identical | none |
| 1.3 *Needs*, §6.1 `IsLeastSquaresSolution` | `A = 0`, `m = n = 1` | main: `∀ y, ‖b − A x‖ ≤ ‖b − A y‖`, every `x` a solution; local copy: same body | identical | none |
| 3.1 *Needs*, §3.1 "pivoting" | statement on main | main §3.1: a run with partial pivoting is elimination of `P A` without interchanges (line 261); README line 404 says the same | agrees | none |
| Scope bullet "belong to MatrixFactorizationsAndSparseElimination" | its Scope on main | main owns LU, pivoting, growth factors, reflectors, QR, least squares; leaves "rounding errors of every algorithm here" to others and names this roadmap's subject as a consumer | one owner each | none |

The rows for the untouched statements stand as in the previous review, of `9290f84`.

- Source locators checked against the text: 0; the changed passages carry none, and the seeded sample does not fall in them.
- Library declarations opened: none; the Lean file is identical to the one read at `9290f84`. Three definitions compared with the supplier's `Suggested.lean` on main (lines 326, 421, 474 there; 173, 178, 184 here).
- Cross-roadmap citations resolved: MatrixFactorizationsAndSparseElimination Conventions, §§2.1–2.2, 3.1, 4.1, 5.1–5.2, 6.1 on main; none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: exit 0, 44 `sorry` warnings and the output of the `#check` lines, no error, no other warning. Signature comparison and one-tactic probe stand as before, the file being unchanged.
- Automatic checks: all pass except one about form, set aside below. No change outside the folder; no machine path or pull-request number in the changed lines.
- Pull request text against the head: the description already lists MatrixFactorizationsAndSparseElimination under "Suppliers, on main" and the dependency block names only the two suppliers still open; the head contradicts nothing, and added links need no statement.
- Overlap check: read FloatingPointArithmetic, MatrixFactorizationsAndSparseElimination, ConditioningAndPerturbation (on main; the open ones as read in the previous review, the change adding no object); nothing shared.

Source independence: changed passages only; 0 passages compared, the 31 changed lines being link markup and reflowed lines with no new prose. Largest share H, 58 of 84 citation groups, text and table of contents not read; no layer added, removed or reordered.

Research link: Layer 5 is the residual-and-solver model behind the limiting accuracy of mixed precision refinement (Carson and Higham 2018, as stated by Higham and Mary 2022); §2.2 states the Jeannerod–Rump bound `nu`; Layer 1 states Wedin's two theorems. Rests on the README and HM lines 947–956.

## Not verifiable

- The numbering of the journal version of HM, as in the previous review: only the open HAL manuscript was readable (N01).
- Every locator into H, D, TB, SS and M, as in the previous reviews: no legal copy.

Automatic checks set aside as false positives: a section comment with no declaration under it, where the comment heads the `#check` lines that pin the library names cited in the README, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: H carries 58 of 84 citation groups and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- Licence: the README says `Suggested.lean` shares names with the author's own repository lean-NASC (Apache-2.0 per the README's section on prior formalization), for example `limsup_norm_le_of_refinement_bound`; the repository was not opened.
- Scope: the README corrects four statements of H's first edition and says its induction for Theorem 10.7 is incomplete (README, §§3.1–3.2); the mathematics was recomputed, the book was not seen.
