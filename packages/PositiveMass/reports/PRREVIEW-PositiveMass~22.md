# Review of PositiveMass (pull request #7019 at 3506a9d)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the head the previous review read (`9d49247`), and this round read the pull request's title and description, as they now stand, against the head. The title, the row for PositiveMass, the list of what is left out and the "Checks run" sentences agree with the head. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review (of `9d49247`) had no finding, no small correction and no format note; the folder is the same, line for line, at this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.0, the section the pull request changes against main: `L = aΔ⁺ + V` realized through UO-D06 and VariationalMethods §5.1 | `S¹` of length 2π, a = 1, V = −1/2 | eigenvalues `m² − 1/2`, so λ₁ = −1/2 < 0; shift α = 1: `j∘S₁ e^{imθ} = e^{imθ}/(m² + 1/2)`, values 2, 2/3, 2/9, … → 0, compact; α = 1/2 gives 1/m², undefined at m = 0, so α must exceed 1/2 | holds; §5.1 asks α ≥ ω with ω from coercivity | none |
| Description row: "Five citations "VariationalMethods V2.3, V5.1" read §2.3 and §5.1, the ids that roadmap uses" | the folder's diff against the merge base `cb36662`; VariationalMethods on main | 5 insertions and 5 deletions, at README lines 548, 729, 1128, 1226, 1227; "V2.3" and "V5.1" occur 0 times at the head; VariationalMethods has headings "2.3 Energy space and forcing maps" and "5.1 The compact-pair specialization", no V-ids | agrees | none |
| Title: "fifteen roadmaps (fourteen from their last reviews)" | the diff against main at this head | 18 files in 15 roadmap folders; the table has 15 rows, one (PolynomialsOverFiniteFields) marked as found by another review | agrees | none |
| Description, "Checks run": the three `Suggested.lean` edits | the diff of each file against main | GraphDirectedSystemsAndSchiefsTheorem: 4 hunks, all in docstrings; PolynomialsOverFiniteFields: 1 docstring name, 3 statements restated, 1 `#check`; PCurvature: 11 declarations removed, 3 added (`horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span`) | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.0 (line 548) | VariationalMethods §5.1 | yes, "5.1 The compact-pair specialization", on main | yes: the operator of a compact form pair and the compact shifted inverse `j ∘ S_α` | |
| Layer 3 Dependencies (line 729) | VariationalMethods §2.3, §5.1 | yes, "2.3 Energy space and forcing maps" | yes: the 𝕜-linear forcing map `S_α` | each id carries its own sign |
| Scope and ownership (line 1128) | VariationalMethods §2.3, §5.1 | yes | yes | |
| Supplier contract (lines 1226–1227) | VariationalMethods §2.3 and §5.1 | yes | yes | |

- **Change since `9d49247`:** 0 lines in the folder. Against the merge base: 10 lines of `README.md` (5 insertions, 5 deletions); no heading, layer or Lean declaration removed, added or restated; 9 layers at the merge base and at the head.
- **Pull request text against the head.** Checked: the title (15 folders, 14 rows from the roadmaps' own last reviews); the PositiveMass row; "Nothing here changes what a target states mathematically" (true of this folder: five citation ids only); "Left out": SolvingPolynomialEquationsByRadicals is not in the diff against main; "Checks run": 15 READMEs changed, and the three `Suggested.lean` edits are as described (row above). The section check on PositiveMass gives 0 findings, as the description says.
- **Cross-roadmap citations resolved: 2** (VariationalMethods §2.3 and §5.1), on main; this pull request does not change VariationalMethods, and no open pull request drops either id. Library declarations opened: 0 (no Lean name touched). Source locators checked: 0 (no changed passage carries one).
- **Automatic checks.** Every check on the folder passed; the bare `import Mathlib` is a point of form and is not raised. **Dependency check:** `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. **Section check:** `sections: 0 finding(s) against cb366628780b`.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0 with `sorry` warnings only, at `:128` and `:154`.
- **Outside the folders the pull request owns:** no change. No other open pull request changes this folder.
- **Downstream-use check:** not run: an incremental re-review, and no statement changed.

Overlap check: read Yamabe, EinsteinConstraintEquations, RiemannianGeometry/Surfaces and PositiveScalarCurvature as in the previous reviews, and VariationalMethods for the changed citations; nothing shared. The form realization belongs to VariationalMethods and UnboundedOperators, and PositiveMass consumes it.

Source independence: changed passages only. The diff since the previous review is empty, so 0 passages were compared with 0 sources. Largest share of the README's source mentions: Cecchini–Zeidler, about 25 of 64. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the spin version with arbitrary other ends of Cecchini–Zeidler (2024). The Yamabe roadmap on main applies PositiveMass 3.0, 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). This rests on the README overview and references, and on the Yamabe README.

Scope: mainstream mathematics — Cecchini–Zeidler, Trans. Amer. Math. Soc. 377 (2024), verified from the arXiv record's journal reference. Schoen–Yau and Witten (Comm. Math. Phys. 65, 1979; 80, 1981) and Lee–Parker (Bull. Amer. Math. Soc. 17, 1987) are as the README records them: their publisher pages refused access this round.

## Not verifiable

- Schoen–Yau 1979, §3–§5, and Schoen–Yau, *On the structure of manifolds with positive scalar curvature*: no readable legal copy, and the README marks both uncertified. They lie in untouched text.
- The seeded sample (0.1–8.3) was not checked again against its sources: the folder did not change, so none of it lies in a changed or affected passage.
- The description's sentence about one generated line of `umbrellas/GRH-targets.md` concerns another folder and a later synchronisation of main; it was not checked.

## Source issues

- none

## For the human reviewers

- none
