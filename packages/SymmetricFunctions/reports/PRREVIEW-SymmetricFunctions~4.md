# Review of SymmetricFunctions (pull request #3416 at 4516fc1)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, and the pull request's title and description, read here against the head, agree with it; the one small correction of the previous review (the description's mention of a Mathlib pull request that the README does not cite) is repaired. `Suggested.lean` elaborates with `sorry` as its only warning and the dependency check reports no problem. There are no findings, no small corrections and no format notes. Left to the humans, as before: Macdonald and Stanley could not be read, and the author's open question about the completed ring that MotivicStructuresInModuliOfCurves asks of SchurWeyl.

## Previous findings

The previous review, of `4516fc1`, had no finding (R); its one small correction is accounted for here.

- C01 — repaired: the description's "Mathlib prior art" paragraph now reads "The Zulip thread "Symmetric Functions" is cited in the supplier contracts", which is what "From Mathlib" does; no pull-request number remains in that paragraph.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Lean `sum_pow_majorIndex_mul_prod_hookLength` (§5.3; the description's "major-index formula") | μ = (2,1); μ = ∅ | maj = 2 and 1, hooks 3,1,1: `(q+q²)[3]` = `q¹·[1][2][3]`; `1·1 = 1·1` | true |
| Lean `exists_zeroOne_matrix_iff_dominates` (§1.3; the description's "Gale–Ryser") | (μ,ν) = ((2),(1,1)); ((1,1),(2)); ((2),(2)); n = 0 | matrix `[1 1]`, `μᵗ=(1,1) ⊵ (1,1)`; column `[1;1]`, `(2) ⊵ (2)`; none (one column holds one 1 per row), `(1,1) ⋭ (2)`; r = c = 0, true | true, both directions |
| Lean `sum_planePartition_mul_prod` (§3.5; "MacMahon's box formula") | a = b = c = 1; c = 0 | `(1+q)·[1] = [2]`; one plane partition, `∏[i+j+1]` both sides | true |
| Description: "9 theorems are `sorry`; its 7 definitions have real bodies", "four Tau Ceti modules" | the file at this head | 9 `theorem`s, 9 `sorry` warnings; 7 `def`s with bodies; 4 `TauCeti.*` imports after `import Mathlib` | agrees |
| Description: the pins have "no carrier of symmetric functions in infinitely many variables, no skew Schur polynomial, no Gaussian binomial and no λ-ring" | case-insensitive search of the pinned Mathlib and Tau Ceti for those objects | only hits: two bibliography or docstring mentions of λ-rings in `RingTheory/Binomial.lean` of each library; no declaration | agrees |
| Description: "Builds on" names three roadmaps | README "Exact supplier contracts" | three `From TauCetiRoadmap.…` subsections: SchurWeyl, SchemeKTheoryOperations, ArithmeticStatisticsPartIV | agrees |

The rows for the untouched statements stand as in the previous review, of `4516fc1`, and in the review before it.

- The description's five layer bullets were set beside the README's 44 headings and its scope section: every item named (Gale–Ryser §1.3, Ω §1.4, Bernstein operators §2.1, Giambelli and ribbons §2.3, MacMahon §3.5, plethysm by λ-ring evaluation §4.3, the four standard substitutions §4.4, Littlewood's identities §4.5, Pólya §4.7, the terminal-object theorem §5.5) is in the layer the description gives. The "Boundaries" paragraph agrees with the scope section item by item; the README does not mention the Lindström–Gessel–Viennot lemma, as the description says.
- Cross-roadmap citations of the description resolved on main: SchurWeyl Layer 7 (§§7.1–7.9 present), SchemeKTheoryOperations §§6.2.1–6.2.2, ArithmeticStatisticsPartIV §3.2, SmoothRepresentationsOfLocalGroups §SR.4.3; main has no `SymmetricFunctions` folder, so the pull request adds the roadmap, as its title says.
- Source locators: none checked this round; the diff is empty and the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 38 roadmaps, 309 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: nine `sorry` warnings (lines 46, 54, 64, 86, 95, 113, 130, 148, 157) and nothing else. No statement changed, so the binder comparison and the one-tactic probe of the earlier reviews stand.
- No layer added, removed or reordered; no file changed outside the folder.

Overlap check: read SchurWeyl (main; Layer 7 headings and the cited sections); the scopes of NonintersectingPathsAndLGV, HallAlgebraOfFiniteAbelianPGroups, TypeAHeckeAlgebras and ClassicalGroups stand as read in the earlier reviews, nothing having changed here; q-hook formula in `ℤ⟦t⟧`: owner FiniteReductiveGroups §5.5, cited here; nothing else shared.

Source independence: changed passages only: the folder did not change, so 0 passages compared with 0 sources this round; largest share Macdonald, 21 of 64 locators; arrangement not compared again, no layer having changed; Macdonald's text and contents page could not be read.

Research link: Layer 5 states the terminal-object theorem of Aguiar, Bergeron and Sottile (2006, read) and the QSym–NSym duality of Gelfand et al. (1995) and Malvenuto–Reutenauer (1995), per the README's references; Layer 4's plethystic calculus is what MotivicStructuresInModuliOfCurves and TypeAHeckeAlgebras §1.7 on main use (their READMEs).

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, and Stanley, *Enumerative Combinatorics* 1 and 2: no legal copy; their locators remain unchecked, as in the earlier reviews.
- Gessel (Theorem 1), Luoto–Mykytiuk–van Willigenburg (Chapter 3), Zelevinsky, Knutson, Loehr–Remmel, Malvenuto–Reutenauer: cited by locator only.
- The description's account of how the text was written and checked (the author's self-review, the brute-force checks, the colleague's feedback) and the supplier contract's account of the Zulip thread: statements about process, not checkable against the head.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald has the largest share of the locators (21 of 64) and Stanley the second (17); neither text nor contents page could be read, so wording and arrangement were not compared with them.
- **Scope.** MotivicStructuresInModuliOfCurves (main, supplier contracts) asks SchurWeyl for a completed ring `Λ̂((h))` as a filtered special λ-algebra; §§1.4 and 4.5 here build `Λ̂` over a special λ-ring with no Laurent variable. The description leaves open whether they share a carrier.
