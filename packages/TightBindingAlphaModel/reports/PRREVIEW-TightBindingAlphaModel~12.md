# Review of TightBindingAlphaModel (pull request #4632 at fbb6524)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. The Conventions now restrict "rank exactly one when `v ≠ 0`" to `0 ≤ κ` and state the zero matrix at `κ = -1`, 3.2 says which part of its route needs a finite index type, and the description's supplier line lists §3.5 and §5.3; each was recomputed or elaborated and is true. There are no small corrections and no format notes. Scope and the reuse of the author's public formalisation remain for the human reviewers.

## Previous findings

- R01 — repaired: the Conventions read "rank at most one; for `0 ≤ κ`, exactly one when `v ≠ 0`, while at `κ = -1` the junk value `softCoupling (-1) = 0` makes it the zero matrix". All three clauses elaborate on a copy.
- C01 — repaired: 3.2 reads "For finite `ι` this is `Matrix.posSemidef_vecMulVec_self_star` (stated under `[Finite n]` at the pin) and `Matrix.PosSemidef.smul`; for a general `ι`, `Matrix.PosSemidef` quantifies over finitely supported `x`".
- C02 — repaired: the description's supplier line reads "Conventions, §3.2, §3.5, §5.1–§5.3, §6.2, §7.1, §10.1, §10.3" and, for the second supplier, "Conventions, 1.3, 3.1, 3.3, Layer 4".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, rank of `darkRingTransfer κ v` as revised | κ = −1; κ ≥ 0 with v ≠ 0; v = 0 | κ = −1: 1/0 = 0, matrix 0 (`simp` closes it); κ ≥ 0: s = 1/(1+κ) > 0, entry (i,i) = s·vᵢ² ≠ 0, so rank 1; v = 0: rank 0 | true | none |
| Conventions, "singular for `v ≠ 0`, at least two indices" (untouched clause the change sits beside) | ι = Fin 2, any κ | rank ≤ 1 < 2 | true | none |
| 3.2 `posSemidef_darkRingTransfer`, route as revised | finite ι; general ι; κ = 0; v = 0 | finite: the two named lemmas close it under `[Finite ι]` on a copy; general: s·(∑ xᵢvᵢ)² ≥ 0 over the support of x, s ≥ 0; zero matrix PSD | true; statement and Lean signature unchanged (any `ι`) | none |
| 3.1 `softCoupling_bounds` (cited by the `*Needs:*` of 3.2) | κ = 0; κ = 1; κ → ∞ | 1; 1/2; → 0⁺, all in (0, 1] | true; gives the `0 ≤ s` the route uses | none |

The rows for the untouched statements stand as in the previous review, of `8dafb93`.

- Elaboration of `Suggested.lean` (unchanged since `8dafb93`): 14 `sorry` warnings, nothing else; no `set_option`, no sorry'd data.
- Library declarations opened at the pin, all in `Mathlib/LinearAlgebra/Matrix/PosDef.lean`: `Matrix.PosSemidef` (Hermitian and nonnegative on finitely supported `x`, no finiteness of the index type), `Matrix.posSemidef_vecMulVec_self_star` (under `[Finite n]`), `Matrix.PosSemidef.smul` (for `0 ≤ a`). The README's description of each agrees.
- Seeded sample within the changed passages: 3.2. Its source line names no external text ("new framework definition", proved over the Mathlib file above); the file and the two declarations exist as cited.
- Cross-roadmap citations: the two changed passages cite no other roadmap (3.2 needs Layer 3.1 of this roadmap only), so there is no citation table this round. Citations of the untouched sections stand as resolved in the previous review.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: the targeted build passes; the only check that reported anything is the one on backticked names (set aside below). The bare `import Mathlib` is noted by the checks and is not a remark.
- Title and description read against this head: the Layer 3 bullet ("on an arbitrary index type … via `Matrix.posSemidef_vecMulVec_self_star`") is consistent with 3.2 as revised; the supplier line now matches the `*Needs:*` lines; that the pull request adds a new roadmap is stated.
- Overlap check: read TightBindingDiscreteLatticeAlphaModelDimensionlessGap, HorizonThermodynamicsAndUnruh (no roadmap on main is close); nothing shared beyond the supplier objects, owned by those two roadmaps and cited, as in the previous review.

Source independence: changed passages only: 2 passages (the Conventions bullet on the dark-ring matrix, the route sentence of 3.2) compared with the docstrings of the three Mathlib declarations they cite and with no external source (the diff adds no external locator), none shared; largest share unchanged (`Mass.lean` of the cited formalisation, 1 of 1 external locators); the arrangement was not compared again (no layer added, removed or reordered).

Research link: none found. The README says the framework and its definitions are proposed by this roadmap (scope note; 2.2; scope section); its only external source is the author's own unpublished formalisation, and its References list Mathlib declarations only.

## Not verifiable

- The value `12π/Λ` of the de Sitter horizon area was checked by computation (radius `√(3/Λ)`, area `4π·3/Λ`), not against Gibbons and Hawking 1977; the README cites no text for it.
- That the cited formalisation compiles was not checked; its statements were read, not built.

Automatic checks set aside as false positives: three names in `*Needs:*` lines (the positivity of the chain gap, the strict monotonicity of the coherence constant, the positivity of the string tension) were read as this roadmap's own declarations; each is the supplier's theorem, cited with the supplier's name and section.

## Source issues

- none

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; scope section) says its definitions and results are "proposed by this roadmap" with no external source; I found no refereed statement of them and no later theory that uses them.
- **Scope.** The headline 4.3 is a conjunction of ten facts; four are the suppliers' theorems verbatim, one is its own hypothesis (said so in the README), and six further statements are marked sanity checks. Both suppliers are open pull requests by the same author.
- **Licence.** `effMass`, `gravitationalCoupling` and `gravitationalCoupling_pos` in `Suggested.lean` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (Apache 2.0, unpublished; copyright line names Eduardo Nava-Hernandez); one docstring is nearly the same.
