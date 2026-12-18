# Review of PositiveMass (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the head the previous review read (`635f4b1`), and this round read the pull request's title and description against the head. Its row for PositiveMass, its title, its list of what is left out and its "Checks run" sentences agree with the head. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review (of `635f4b1`) had no finding, no small correction and no format note; the folder is the same, line for line, at this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.0, the sentence the pull request changes against main: `L = aΔ⁺ + V` realized through UO-D06 and VariationalMethods §5.1 | `S¹` of length 2π, a = 3, V = −2 | eigenvalues `3m² − 2`; α = 2 gives `3m²`, zero at m = 0, so the shift must be an admissible ω > 2; α = 3: `j∘S₃ e^{imθ} = e^{imθ}/(3m²+1)` → 0, compact; λ₁ = −2 = 3·(−2/3) | holds; §5.1 asks α ≥ ω with ω from the coercivity of the pair | none |
| 3.0, conformal law (same section) | round `S³`, a₃ = 8, Scal = 6, φ ≡ c | λ₁ = 6; `Scal(c⁴g) = 6c⁻⁴ = λ₁φ^(−4)` | holds | none |
| Description row: "Five citations "VariationalMethods V2.3, V5.1" read §2.3 and §5.1, the ids that roadmap uses" | the folder's diff against the merge base `cb36662`; VariationalMethods on main | 5 lines changed, 5 inserted and 5 deleted, at README lines 548, 729, 1128, 1226, 1227; "V2.3" and "V5.1" occur 0 times at the head; VariationalMethods has headings 2.3 and 5.1 and no V-ids | agrees | none |
| Title: "fifteen roadmaps (fourteen left open by their last reviews)" | the diff against main at this head | 18 files in 15 roadmap folders; the table has 15 rows, one of them (PolynomialsOverFiniteFields) marked as found by another review | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.0 (line 548) | VariationalMethods §5.1 | yes, "5.1 The compact-pair specialization"; identical on main and at this head | yes: the operator of a compact form pair on UO-D06's closed-form operator, and the compact self-adjoint shifted inverse `j ∘ S_α` for every α ≥ ω | |
| Layer 3 Dependencies (line 729) | VariationalMethods §2.3, §5.1 | yes, "2.3 Energy space and forcing maps" | yes: the `H`-forcing map `S_α : H →L[𝕜] V`, `a_α(S_α h, v) = inner h (j v)`, 𝕜-linear | each id carries its own sign |
| Scope and ownership (line 1128) | VariationalMethods §2.3, §5.1 | yes | yes | |
| Supplier contract (lines 1226–1227) | VariationalMethods §2.3 and §5.1 | yes | yes: 𝕜-linearity of `S_α`; `j ∘ S_α` "compact since `j` is" | |

- **Change since `635f4b1`:** 0 lines in the folder. Against the merge base: 10 lines of `README.md` (5 insertions, 5 deletions), no heading, layer or Lean declaration removed, added or restated; 9 layers at the merge base and at the head.
- **Pull request text against the head.** Checked: the title (15 folders); the PositiveMass row; "Nothing here changes what a target states" (true of this folder: five citation ids only); "Left out": SolvingPolynomialEquationsByRadicals is not in the diff against main at this head; "Checks run": 15 READMEs changed, the `Suggested.lean` edits of GraphDirectedSystemsAndSchiefsTheorem and PolynomialsOverFiniteFields lie inside docstrings, and that of PCurvature removes the seven theorems and the four definitions its row names and adds nothing. The section check run on PositiveMass at this head gives 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG, as the description says.
- **Cross-roadmap citations resolved: 2** (VariationalMethods §2.3 and §5.1), on main; the folder of VariationalMethods is not changed by this pull request. Library declarations opened: 0, since no Lean name is touched. Source locators checked: 0, since no changed passage carries one.
- **Automatic checks.** Every check on the folder passed; the bare `import Mathlib` is a point of form and is not raised. **Dependency check:** `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0 with `sorry` warnings only, at `:128` and `:154`.
- **Outside the folders the pull request owns:** no change. One other open pull request (marking the core roadmaps) changes this folder; the two merge cleanly, and the description's shared-folder list names it.
- **Downstream-use check:** not run: an incremental re-review, and no statement changed.

Overlap check: read Yamabe, EinsteinConstraintEquations, RiemannianGeometry/Surfaces and PositiveScalarCurvature as in the previous reviews, and VariationalMethods for the changed citations; nothing shared. The form realization belongs to VariationalMethods and UnboundedOperators, and PositiveMass consumes it.

Source independence: changed passages only. The diff since the previous review is empty, so 0 passages were compared with 0 sources. Largest share of the README's source mentions: Cecchini–Zeidler, about 25 of 64. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the spin version with arbitrary other ends of Cecchini–Zeidler (2024). The Yamabe roadmap on main applies PositiveMass 3.0, 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). This rests on the README overview and references, and on the Yamabe README.

Scope: mainstream mathematics — Cecchini–Zeidler, Trans. Amer. Math. Soc. 377 (2024), verified from the arXiv record's journal reference. Schoen–Yau and Witten (Comm. Math. Phys. 65, 1979; 80, 1981) and Lee–Parker (Bull. Amer. Math. Soc. 17, 1987) are as the README records them: their publisher pages refused access this round.

## Not verifiable

- Schoen–Yau 1979, §3–§5, and Schoen–Yau, *On the structure of manifolds with positive scalar curvature*: no readable legal copy, and the README marks both uncertified. They lie in untouched text.
- The seeded sample (0.1–8.4) was not checked again against its sources: the folder did not change, so none of it lies in a changed or affected passage.
- The description's sentence about one generated line of `umbrellas/GRH-targets.md` concerns another folder and a later synchronisation of main; it was not checked.

## Source issues

- none

## For the human reviewers

- none
