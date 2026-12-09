# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7d85c93`. Accepted, with no finding. The change replaces the declared dyadic spinor-norm gap in §4.7, the Layer 4 dependencies, the scope and the supplier contract with GeometryOfNumbersAndQuadraticArithmetic §2.10, which this pull request adds. At `A = ℤ₂`, its statement 2.10.1 states exactly the unit property that §4.7 needs (CT20 Proposition 3.7) at `p = 2`, under the same regularity hypothesis and with the spinor-norm normalisation of §4.6 and Tau Ceti. There is one small correction and one format note, both about untouched text and neither blocking. One bookkeeping fact about the declared gaps is left to the human reviewers.

## C01 — Untouched text: README, §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract under "From TauCetiRoadmap.RepresentationTheory and ReductiveGroups" (lines 3231–3234) and §1.3's "ReductiveGroups Layer 9 with the identification requested there" (lines 230–231) present as missing something that ReductiveGroups on `main` already supplies. As written, an implementer waits on that request and the intake announces it to ReductiveGroups. ReductiveGroups §9B.6 is in its Layer 9, under "Split forms and the pinned models". It identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum, and `SO(q_{2n})`, `n ≥ 2`, with the pinned model of the `D_n` datum. Its standard split forms (Conventions for §§9B.5–9B.8) are `q_l = Σ_{i≤n} x_i x_{l+1−i}`, plus `x_{n+1}²` when `l` is odd. These are the contract's two forms: for example `x₁x₃ + x₂²` and `x₁x₄ + x₂x₃`. §9B.6 builds `SO(q)` as a group scheme over `ℤ`, so the comparison holds on `ℤ₂`-points by base change. ReductiveGroups' Downstream consumers paragraph names this roadmap as a consumer of §§9B.5–9B.6, and §9B.6 was on `main` before this roadmap merged.

The fix belongs in a separate pull request, made the way this one handles the spinor norm. Replace the "What ReductiveGroups must provide" bullet with a citation of ReductiveGroups §9B.6. In §1.3, replace "with the identification requested there" with "§9B.6".

## N01 — Untouched text: two headings in Layer 4 name masses that their sections do not determine

The heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1477) and the label "4.17 The masses of Sp₁₆" (line 1556) promise more than the text delivers. §4.13 itself says it determines the masses only through `SO₁₃` and `Sp₁₂`. The words after the numbers could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known". (Carried from the earlier review.)

## Previous findings

The earlier review, of the pull request that added this roadmap (at `ed0a93c`), had no finding. Its format note on the headings of §4.13 and §4.17 is not repaired. That text is untouched and not affected by this change, so the note is written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.7 *Needs:*, `p = 2` from GeometryOfNumbersAndQuadraticArithmetic 2.10.1, even rank | `c = [[0,1],[0,0]]` over `ℤ₂`; `γ = diag(3, 1/3)` | `det(c+cᵀ) = −1`, a unit; `γ = τ_(1,1)τ_(1,3)`, norm `1·3 = 3`; §4.6: `Q(−1) = 16/3 ≡ 3`, `v₂ = 4` | agree; unit class | none |
| Same, odd rank | `x₁x₃ + x₂²` | §4.7: `det(c+cᵀ) = −2`, regular; 2.10.1: half-discriminant `−1 ∈ ℤ₂^×`, nondegenerate | hypotheses coincide | none |
| Regularity needed (negative control) | `x₁² + x₂²`; rotation `(a,b) ↦ (−b,a)`, in `SO(ℤ_p)` for every `p` | `det = 4`: fails both hypotheses; `τ_(1,1)τ_(1,0)`: norm `2`; Zassenhaus `Φ₄(−1) = 2`; `a = b = 0`, `2` not a square | the conclusion fails without the hypothesis; both texts exclude the form | none |
| Spinor-norm normalisation in §4.6, 2.10.1 and Tau Ceti | reflection `τ_v` | Tau Ceti: `[Q v]`, `spinorNorm` the restriction; 2.10.1: `θ(τ_v) = q(v)`; with `b_q(v,v) = 2q(v)` the value changes by `2^k`, `k` even on `SO` | agree | none |
| §4.7 against CT20 Proposition 3.7 (seeded) | hypotheses, conclusion; `SO₃`, `P = Φ₁Φ₆` | CT20 lines 1245–1249, printed p. 30: free `ℤ`-module, regular `q`, `Q(1)Q(−1) ≠ 0`, `γ_p` for every `p`; README and Lean say the same; `Φ₆(−1) = 3`, not a square | matches | none |
| Degenerate ranks | `n = 1`, `q = u x²`; `n = 0` | `SO` trivial; `P = X − 1`, `Q(−1) = 1 = 1²`; `n = 0`: `P = Q = 1`, both conclusions `1 = 1²` | holds; 2.10.1 not needed | none |
| Contract bullet "§2.10" against 2.10.1 | generality, route | contract: `ℤ₂`, `n ≥ 1`; 2.10.1: any local domain with `char K ≠ 2`; lift to `GSpin(q)(A)`, `Pic A = 0`, as in CT20 lines 1252–1254 | special case; holds | none |
| Layer 4 Dependencies and Scope lines | GeometryOfNumbersAndQuadraticArithmetic §§2.4, 2.10 at this head | §2.4 and 2.4.2 present; §2.10 "Integral spinor norms over a local ring" with 2.10.1; no other roadmap states the dyadic property | resolve | none |
| C01: `gap:split-orthogonal-regular-form` against ReductiveGroups §9B.6 | `q₃ = x₁x₃ + x₂²`, `q₄ = x₁x₄ + x₂x₃` | gap's forms with `n = 1, 2` equal §9B.6's `q₃`, `q₄`; adjoint `B_n`, and `D_n` for `n ≥ 2`, identified there | already provided | C01 |

- Source locators checked against the cached text: CT20 Proposition 3.7 and its proof (lines 1245–1265, printed pp. 30–31) and the spinor-norm conventions of §3.2 (lines 1169–1204). Of the seeded sample, only §4.7 falls in the changed or affected passages.
- Library declarations opened at the pin. In Tau Ceti's `LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`: `CliffordAlgebra.orthogonalSpinorNorm`, `CliffordAlgebra.spinorNorm`, `spinorNorm_apply` and `orthogonalSpinorNorm_reflectionOrthogonal`. In `NumberTheory/QuadraticForm/OrthogonalGroup/Integral/SpinorNorm.lean`: `TauCeti.QuadraticMap.map_spinorNorm_comap_integralOrthogonalSubgroup_eq_unitSquareClasses`, which requires `p ≠ 2`. The pin has no dyadic counterpart.
- Cross-roadmap citations resolved: GeometryOfNumbersAndQuadraticArithmetic §§2.4, 2.4.2 and 2.10 at this head; §2.10's inputs ReductiveGroups §§9B.6–9B.7 and SchemeAndStackFoundations §2.11 on `main`. None of these cites this roadmap as a supplier; ReductiveGroups only lists it as a consumer. The tool's resolution of the README lists nothing unresolved.
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every file changed outside this folder is in a folder of the pull request's own.
- Elaboration of `Suggested.lean` with `lake env lean`: `sorry` is the only warning (lines 92, 135, 148, 160). The file is unchanged since the merge base and adds, removes or restates no declaration, so the earlier signature comparison and one-tactic probe stand.
- The roadmap as a record: the merge base and this head have the same eight layers, with no heading or id removed. No open pull request drops an id this README cites, and this pull request drops no id of this README.
- Pull request's text: the title and description read against this folder's change. The description's citations paragraph and its table row "GeometryOfNumbersAndQuadraticArithmetic §2.10" cover the change. "Every cited roadmap is on `main`" holds here. No supplier is added or dropped, since GeometryOfNumbersAndQuadraticArithmetic was already a supplier. No sentence is contradicted.
- Declared gaps: the README now declares eight (lines 3045, 3052, 3104, 3115, 3125, 3146, 3220, 3231). The acceptance is conditional on them.

Downstream use: the spinor obstruction §4.7 (the statement the change affects), 7 clauses: regular integral form → §4.7 `IsRegularIntegralForm`; `ℤ_p`-points → §4.7 `specialOrthogonalPoints`; characteristic polynomial → Mathlib `Matrix.charpoly`; spinor norm → Tau Ceti `CliffordAlgebra.orthogonalSpinorNorm`; unit class at odd `p` → GeometryOfNumbersAndQuadraticArithmetic 2.4.2; unit class at `p = 2` → GeometryOfNumbersAndQuadraticArithmetic 2.10.1; Zassenhaus form → §4.6 with SymplecticReidemeisterTorsionModSquares §4.1.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass on `main`. The closest open roadmaps are revisions of OrthogonalTamagawaAndLatticeMass, and the list by results and headings is empty. The shared objects are as in the earlier review: the level-one Siegel operator and theta maps are owned here and cited by SiegelModularForms; the Leech lattice is owned by Rank24LatticeConstructions and cited here. The changed passage shares nothing with these three: OrthogonalTamagawaAndLatticeMass takes spinor norms from OrthogonalSpinGroups and states no dyadic integral image. The dyadic unit property therefore has one owner, GeometryOfNumbersAndQuadraticArithmetic §2.10, and a search of the open heads and of `main` finds no second.

Source independence: changed passages only. Four passages (the §4.7 *Needs:* line, the §2.10 contract bullet, the Layer 4 dependencies and the scope line) were compared with 1 source (CT20 §3.2, Proposition 3.7 and its proof). None shares wording beyond the forced phrase for the image of the units in the square classes. The largest share is CT20, 122 of about 182 source citations, unchanged by the diff. The change adds, removes or reorders no layer, so the contents were not compared again.

Research link: the targets are the classification theorems of Chenevier–Lannes (2014, Théorème F) and Chenevier–Taïbi (2020, Theorems 1–5 and Corollary 1), built on Arthur's endoscopic classification and Taïbi (2017). Chenevier–Taïbi (2019) realises the weight-13 forms on the Leech lattice. §4.7 is CT20 Proposition 3.7. This line rests on the README's sources.

## Not verifiable

- None in the changed passages. The untouched items listed by the earlier review (the `H₁₆` data on the authors' web page, and KT87 and Böcherer 1989 cited by locator only) were not revisited.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `integral-spinor-norm-units`, which the README no longer declares (§4.7 now cites GeometryOfNumbersAndQuadraticArithmetic §2.10). It still lacks `scalar-lowest-weight-packet-character`, which the README declares at line 3125.
