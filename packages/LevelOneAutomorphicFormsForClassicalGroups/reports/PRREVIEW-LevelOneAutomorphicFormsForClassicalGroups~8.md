# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7d85c93`. Accepted, with no finding. The folder and its supplier section are the same text the previous review read, so the change was checked again at this head: §4.7, the Layer 4 dependencies, the scope and the supplier contract cite GeometryOfNumbersAndQuadraticArithmetic §2.10 for the dyadic spinor norm, and statement 2.10.1 there, at `A = ℤ₂`, is the unit property §4.7 needs (CT20 Proposition 3.7) under the same regularity hypothesis and spinor-norm normalisation. There is one small correction and one format note, both about untouched text and neither blocking. One bookkeeping fact about the declared gaps is left to the human reviewers.

## C01 — Untouched text: README, §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract under "From TauCetiRoadmap.RepresentationTheory and ReductiveGroups" (lines 3231–3234) and §1.3's "ReductiveGroups Layer 9 with the identification requested there" (lines 230–231) present as missing something ReductiveGroups on `main` already supplies, so an implementer waits on a request that is already met. ReductiveGroups §9B.6 ("Orthogonal groups of a quadratic module and the Dickson invariant", in its Layer 9) identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum and `SO(q_{2n})`, `n ≥ 2`, with that of the `D_n` datum, for the split forms `q_l = Σ_{i≤n} x_i x_{l+1−i}` (plus `x_{n+1}²` for `l` odd). These are the contract's two forms, for example `x₁x₃ + x₂²` and `x₁x₄ + x₂x₃`; `SO(q)` is built there as a group scheme over `ℤ`, so the comparison holds on `ℤ₂`-points by base change.

The fix belongs in a separate pull request, made as this one handles the spinor norm: replace the "What ReductiveGroups must provide" bullet with a citation of ReductiveGroups §9B.6, and in §1.3 replace "with the identification requested there" with "§9B.6".

## N01 — Untouched text: two headings in Layer 4 name masses that their sections do not determine

The heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1477) and the label "4.17 The masses of Sp₁₆" (line 1556) promise more than the text delivers: §4.13 itself says the masses are determined only through `SO₁₃` and `Sp₁₂`. The words after the numbers could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `27d4498`) had no finding. Its small correction and its format note concern untouched text that this change does not affect; neither is repaired, and both are written again above as C01 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.7 *Needs:*, `p = 2` from GeometryOfNumbersAndQuadraticArithmetic 2.10.1, even rank | `q = x₁x₂` over `ℤ₂`; `γ = diag(3, 1/3)` | `det(c+cᵀ) = −1`, unit; `γ = τ_(1,1)τ_(1,3)`, norm `1·3 = 3`; §4.6: `Q(−1) = (−4)(−4/3) = 16/3 ≡ 3`, `v₂ = 4` even | agree; unit class | none |
| Same, odd rank | `x₁x₃ + x₂²` | §4.7: `det(c+cᵀ) = −2`, regular; 2.10.1: `det ∈ 2ℤ₂^×`, half-discriminant a unit | hypotheses coincide | none |
| Regularity needed (negative control) | `x₁² + x₂²`, rotation of order four | `det(c+cᵀ) = 4`: fails both hypotheses; spinor norm `Φ₄(−1) = 2`, not a unit class at `p = 2` | conclusion fails without the hypothesis; both texts exclude the form | none |
| Spinor-norm normalisation, §4.6 against 2.10.1 | reflection `τ_v` | 2.10.1: `θ(τ_v) = q(v)`; with `b_q(v,v) = 2q(v)` the class changes by `2^k`, `k` even on `SO` | agree | none |
| §4.7 against CT20 Proposition 3.7 (seeded sample, the one target in the affected text) | hypotheses, conclusion; `SO₃`, `P = Φ₁Φ₆` | CT20 lines 1245–1249: regular `q`, `Q(1)Q(−1) ≠ 0`, `γ_p` for every `p`; README the same; `Φ₆(−1) = 1+1+1 = 3`, not a square | matches | none |
| Degenerate ranks | `n = 1`, `q = u x²` | `SO` trivial; `P = X − 1`, `Q = 1`, `Q(−1) = 1 = 1²` | holds; 2.10.1 not needed | none |
| Contract bullet "§2.10" against 2.10.1 | generality, route | contract: `ℤ₂`, regular `q`; 2.10.1: any local domain with `char K ≠ 2`, `n ≥ 1`, same nondegeneracy | special case; holds | none |
| Layer 4 Dependencies and Scope lines | §§2.4, 2.10 at this head | §2.4 and 2.4.2 present (nondyadic, rank ≥ 2); §2.10 "Integral spinor norms over a local ring" with 2.10.1 | resolve | none |
| C01: `gap:split-orthogonal-regular-form` against ReductiveGroups §9B.6 | `n = 1`, `n = 2` | gap's forms `x₁x₃ + x₂²`, `x₁x₄ + x₂x₃` equal §9B.6's `q₃`, `q₄` | already provided | C01 |

- Source locators checked against the cached text: CT20 Proposition 3.7 and its proof (CT20 lines 1245–1265). Of the seeded sample only §4.7's statement lies in the changed or affected passages; the other fourteen targets are untouched and unaffected.
- Library declarations: none is named by the changed lines beyond Mathlib's `Matrix.toQuadraticForm'`, `Matrix.charpoly` and `PadicInt`, unchanged from the merge base; the pinned Tau Ceti has the nondyadic unit statement only (`TauCeti.QuadraticMap.map_spinorNorm_comap_integralOrthogonalSubgroup_eq_unitSquareClasses`, which requires `p ≠ 2`), so §2.10 duplicates nothing at the pin.
- Cross-roadmap citations resolved at this head: GeometryOfNumbersAndQuadraticArithmetic §§2.4, 2.4.2, 2.10 (2.10.1); ReductiveGroups §9B.6 on `main` for C01.
- Unchanged since the previous review's head: this folder, GeometryOfNumbersAndQuadraticArithmetic and ReductiveGroups (empty diff from `27d4498`).
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every file changed outside this folder lies in a folder of the pull request's own.
- Elaboration of `Suggested.lean` with `lake env lean`: `sorry` is the only warning (lines 92, 135, 148, 160). The file is unchanged since the merge base: no declaration added, removed or restated, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: the merge base and this head have the same eight layers, same titles; no heading or id removed. No open pull request drops an id this README cites; this pull request drops none of this README's ids; the three other open pull requests that touch this pull request's files conflict in other folders only.
- Pull request's text: the description's table row "GeometryOfNumbersAndQuadraticArithmetic §2.10, §2.11, §6.12" and its citations paragraph cover this folder's change; "Every cited roadmap is on `main`" holds for this folder; no supplier is added or dropped. No sentence is contradicted by this folder.
- Declared gaps: the README declares eight (lines 3045, 3052, 3104, 3115, 3125, 3146, 3220, 3231); the acceptance is conditional on them.

Downstream use: the spinor obstruction §4.7 (the statement the change affects), 7 clauses: regular integral form → §4.7 `IsRegularIntegralForm`; `ℤ_p`-points → §4.7 `specialOrthogonalPoints`; characteristic polynomial → Mathlib `Matrix.charpoly`; spinor norm → Tau Ceti `CliffordAlgebra.orthogonalSpinorNorm`; unit class at odd `p` → GeometryOfNumbersAndQuadraticArithmetic 2.4.2; unit class at `p = 2` → GeometryOfNumbersAndQuadraticArithmetic 2.10.1; Zassenhaus form → §4.6.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass on `main` (the closest open roadmaps are revisions of the last; the list by results and headings is empty); the changed passage shares nothing with them, and the dyadic unit property has one owner, GeometryOfNumbersAndQuadraticArithmetic §2.10.

Source independence: changed passages only; 4 passages (the §4.7 *Needs:* line, the §2.10 contract bullet, the Layer 4 dependencies, the scope line) compared with 1 source (CT20 Proposition 3.7 and its proof), none shared beyond the forced phrase for the image of the units in the square classes; largest share CT20, unchanged by the diff; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the classification theorems of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realises the weight-13 forms on the Leech lattice; §4.7 is CT20 Proposition 3.7. Rests on the README's sources.

## Not verifiable

- None in the changed passages.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `integral-spinor-norm-units`, which the README no longer declares (§4.7 cites GeometryOfNumbersAndQuadraticArithmetic §2.10), and lacks `scalar-lowest-weight-packet-character`, which the README declares at line 3125.
