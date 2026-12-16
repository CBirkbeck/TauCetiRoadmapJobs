# FIX-DESIGN-ArithmeticTensorPrices~3

Repair of the review REV-DESIGN-ArithmeticTensorPrices~2 (1 finding, 2 small corrections, 1 format note). Files changed:
`packages/ArithmeticTensorPrices/design/README.md`, `packages/ArithmeticTensorPrices/design/plan.json`,
`packages/ArithmeticTensorPrices/sources.toml`. No source was fetched and no `needs-references.toml` was written.

## F01 (P2) — applied

10.1: "The square case is `ValuationSubring.exists_eq_mul_diagonal_mul` … rest proved here" → cites `Matrix.exists_smith_normal_form_of_preValuationRing` (chain = ordering) and the two invariant-factor divisibilities (minors). Proved here: scaling and padding, the absolute-value reading, perturbation. The first bullet covers every k ≤ r. Routes, *Needs*, Scope, supplier list and plan follow (details below).

## Details of the F01 repair

Verified at the pin. `Matrix.exists_smith_normal_form_of_preValuationRing` (`TauCeti/LinearAlgebra/Matrix/SmithNormalForm/Basic.lean`) works for `[PreValuationRing R]` on `Fin n` square matrices and returns `IsUnit L.det`, `IsUnit Q.det` and `s i ∣ s j` for `i ≤ j`. A `ValuationSubring` is a `ValuationRing` (Mathlib `RingTheory/Valuation/ValuationSubring.lean`, the instance at line 118), and `ValuationRing` extends `PreValuationRing`, so the theorem applies to `AbsoluteValue.valuationSubring`. The two divisibility theorems are in `TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean`, and both hold over any commutative ring. "One minor divides all the others" is `TauCeti.PreValuationRing.exists_forall_dvd` (`TauCeti/RingTheory/Valuation/FinsetDvd.lean`), which is now cited.

What changed in detail:

- First bullet: the cases k = 1 and k = r become "for 1 ≤ k ≤ r, v(d₁ ⋯ d_k) is the largest absolute value of a k × k minor", and both old cases are kept as "in particular". This is the library's statement, so the citation is exact. The consumers are unaffected: 12.1 step 3 uses k = 1 and 12.2 step 2 uses k = r.
- Routes 1–3 (rectangular, ordering by permutations, minors by hand) become:
  1. scale by c ≠ 0 and pad with zero rows, then apply the chain theorem; the ordering comes from the chain and the zero entries come last;
  2. the rectangular argument is kept and applied to L⁻¹;
  3. minors come from the two library divisibilities plus `exists_forall_dvd`, divided by v(c)^k.

  Route 4 (perturbation) is unchanged.
- `ValuationSubring.exists_eq_mul_diagonal_mul` is no longer used, so it is dropped from the *Needs* line, from "From Tau Ceti" and from the plan prerequisites. It gives no ordering.
- A new Check, *All rows and columns*: ((0, 1), (1, 0)) has v(d₁) = 1, while both of its principal 1 × 1 minors are 0. This separates the statement from a wrong reading by principal minors only, which the library's docstring warns about.
- Scope: "the rectangular form, minor bound and perturbation clause" → "the passage from square matrices over the valuation ring to rectangular matrices over the field, the reading of the characterisation by minors in absolute values, and the perturbation clause". The Tau Ceti line of "Stated elsewhere" now names the Smith form with its chain and the characterisation by minors.
- `Matrix.le_valuation_det_submatrix_mul_mul`, which the review mentions for 12.1 step 1, gives only the product bound u(d′₁ ⋯ d′_k) ≤ u(d₁ ⋯ d_k). The termwise bound proved in 12.1 is stronger and stays, as the review says. No change there.

## Small corrections and format notes

- **C01 — applied.** `sources.toml`, the Cassels1967 `version_note`: "… in Mathlib and on GlobalFields 3.3." → "… in Mathlib." The other mentions of GlobalFields 3.3 (README 2.3 locator, Downstream consumers, Scope; plan 2.3 locator) are comparisons only, not needs, and stay.
- **C02 — applied, and the same pattern repaired in two more places.**
  - 11.2 step 3 now sets k = ⌊k_n⌋, an integer with rank Z′ ≤ k ≤ N, and applies 3.2(b) with k. Averaging gives (N − k)(αn − log₂ c₀) ≤ k·n·arch(B). For k ≥ 1 and αn ≥ log₂ c₀, dividing by k and using k ≤ k_n gives the old conclusion (N/k_n − 1)(αn − log₂ c₀) ≤ n·arch(B). For k = 0 it gives 0 ≤ log₂ c₀ − αn.
  - Same construction (3.2(b) applied with a real bound on a rank): 4.2 step 5 (k = 2^(εn)·s^n) now uses k′ = ⌊k⌋, with k′ ≥ 1 because r·2^(−c) < 1, and N/k′ ≥ N/k. 7.2 step 4 (r = N·2^(−(δ/ℓ−η)k|H|)) now uses r′ = ⌊r⌋ ≥ 1, because ‖E‖ < 1 ≤ |det A|, and (N − r′)/r′ ≥ (N − r)/r.
  - In both places the conclusions were true; only the step needed the integer.
  - 11.2 step 4 uses k_n only to count rows ("more than k_n rows") and as an exponent bound in the right direction (a_v < 0, N − j ≥ N − k_n), so it is correct as written.
- **N01 — applied.** 3.2 route (a) is reworded. The determinant is now written as a sum over the sets J of row indices, each summand having the rows of Z₀ in J and the rows of G₀ elsewhere. The summand is 0 when #J > R and lies in p^(−bj+q(s−j))·ℤ when #J = j ≤ R. The plan's short API line is left as it is.

## Checks run

Dependency check (the brief's command):

    candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line.

Design-plan validator (`lanes.design.validate_plan` and `design_summary`): `problems: []`, giving "design of ArithmeticTensorPrices: 12 layers, 41 targets, 102 tests, 0 gaps". The test count includes the new `all_minors` test of 10.1.

Full gate on a scratch copy (design README, placeholder `Suggested.lean`, metadata): every check is 0 (latex, tex, round-labels, readme-ids-missing, private-paths, layer-ids, target-ids, …) except `depcheck=1` (NOT IN ORDER, expected at the design stage) and `git=1` (the scratch copy is not a repository). `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The Tau Ceti names added to the README were checked by hand at the pin `f98bd9c` (files above).

No `Suggested.lean` exists at the design stage, so there is no elaboration and no `#check` comparison.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.1 first bullet, every k ≤ r | (3, 6) with \|·\|₃, k = 1; diag(1, 3), k = 1, 2; ((0, 1), (1, 0)), k = 1, 2; ((1, 1), (1, 1)), r = 1; trivial v; M = 0 | 1/3 = max(1/3, 1/3); 1 and 1/3 = \|det\|₃; 1 (off-diagonal) and \|det\| = 1 = v(d₁d₂); d₁ = 1, the 2 × 2 minor 0 is not asked (k ≤ r = 1); v = 1 on nonzero d_i and some k × k minor ≠ 0 for k ≤ r; r = 0, bullet empty | holds | bullet generalised; Check *All rows and columns* added |
| 10.1 route 1, scaling and padding | (3, 6): c = 1/3, c·M = (1, 2), M̃ = ((1, 2), (0, 0)) | library s = (1, 0) (chain: 1 ∣ 0); d₁ = s₁/c = 3, v(d₁) = 1/3; zero entry last since 0 ∣ x forces x = 0 | agrees with the Check | new route |
| 10.1 route 2, rectangular | same M̃ = I·diag(1, 0)·((1, 2), (0, 1)) | first column of L⁻¹ = (1, 0)ᵀ vanishes in the padding row; top block (1) completes to U = (1); M = (1)(3, 0)((1, 2), (0, 1)) = (3, 6) | holds | route renumbered |
| 10.1 route 3, minors | (3, 6), k = 1; ((0, 1), (1, 0)), k = 1 | 1 × 1 minors of M̃: {1, 2, 0, 0}; 1 divides all; s₁ = 1 and 1 divide each other, v = 1; divide by v(c) = 3: 1/3. Second: minors {0, 1, 1, 0}, 1 divides all, v(s₁) = 1 | holds | new route |
| 10.1 ordering from the chain | s = (3, 9, 0) in ℤ_(3) | 3 ∣ 9 ∣ 0: v = 1/3 ≥ 1/9 ≥ 0, zero last | holds | none |
| 11.2 step 3 (C02) | k_n = 1.9, N = 4, x = αn − log₂ c₀ = 2; g = 0, c₀ = √2, α = 1, n = 1 | k = 1: (4/1.9 − 1)·2 = 2.21 ≤ (4/1 − 1)·2 = 6, so the k_n form follows; k = 0: 0 ≤ 0.5 − 1 is false, which is the contradiction | holds | ⌊k_n⌋ introduced |
| 11.2 step 3, sign of x | αn < log₂ c₀ | k_n ≤ N gives N/k_n − 1 ≥ 0, LHS ≤ 0; the step is used only for large n, where x > 0 | holds | condition αn ≥ log₂ c₀ stated |
| 4.2 step 5 (pattern) | r = 2, c = 2, s = 1, ε = 1/2, n = 1 | k = √2 = 1.414, k′ = 1; k′ = 0 would give 1 ≤ (2·2^(−2))^(nN) = 0.25, false; N/k′ = 2 ≥ N/k = 1.414 | holds | ⌊k⌋ introduced |
| 7.2 step 4 (pattern) | ℓ = 1, N_𝒱 = 2, δ = 1/2, η = 1/4, p = 2, k\|H\| = 2 | N = 4, r = 4·2^(−0.5) = 2.83, r′ = 2; ‖E‖ ≤ (2·2^(−2))² = 1/4 < 1; (4 − 2)/2 = 1 ≥ (4 − 2.83)/2.83 = 0.414 | holds | ⌊r⌋ introduced |
| 3.2(a) reworded (N01) | the Check: p = 2, b = q = 1, s = 2, R = 1 | J = ∅: det G₀ = 0; J = {1}: det((1, −1/2), (2, 0)) = 1 ∈ 2^0·ℤ; J = {2}: 0; J = {1, 2}: det Z₀ = 0 (dependent); sum 1 = det(Z₀ + G₀); exponents −bj + q(s − j) − (q(s − R) − bR) = (q + b)(R − j) ≥ 0 | holds | wording only |
| Scope / "From Tau Ceti" lines | the library statements at the pin | `prod_dvd_…` needs unit determinants and the chain; `dvd_prod_…` needs only the equation; `exists_forall_dvd` needs a finite nonempty index | as described | none |

## Supplier citations of the changed sections

10.1 cites no other roadmap. The changed steps of 4.2, 7.2 and 11.2 cite only this roadmap's sections. The *Needs* lines of those changed sections cite these roadmaps (SpectralPointsOfPlacedTensors read at its accepted package text on the board branch `chris-x24/PKG-SpectralPointsOfPlacedTensors`, AsymptoticSpectra on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | SpectralPointsOfPlacedTensors 4.1 and its Check | yes | yes | "log₂ of the flattening rank across A is a price with sum constant 1" |
| 4.2 | AsymptoticSpectra 3.1, 3.2 | yes | yes | `flatRank`, monotone under restriction |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 (R10) | yes | yes | UP(T) = d(a, b)·log₂ rank(T) for legs at a and b |

## For the maintainer

- No name that another roadmap cites has changed. The plan's target name for 10.1 (`Matrix.exists_eq_mul_diagonal_mul_of_abv`) is unchanged. No section id has changed.
- Ownership narrows: the minor characterisation of 10.1 is now cited from the pinned Tau Ceti and is not this roadmap's. The statements this roadmap still owns in 10.1 (the passage to rectangular matrices over K, the absolute-value reading, the perturbation clause) are not in the library: searched at the pin by object (`InvariantFactor.lean`, `SmithNormalForm/*`).
- No new supplier, no supplier addition, no gap. Ownership against the open roadmap pull requests was not re-checked beyond the review's search, because no new construction is claimed.
