# Review of EllipticCurvePeriodsAndModularParametrizations (pull request #7171 at 7562b7c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `7920d6c`. The change is a supplier addition: §1.7 (covolume of the period lattice = 2∫_ℂ |4z³ + b₂z² + 2b₄z + b₆|⁻¹ dλ) at the end of Layer 1, with its theorem in `Suggested.lean`. The identity, its integrability clause and all four Checks are correct; the two numerical Checks were recomputed independently by quadrature. No finding. There are three small corrections: one on the description's line about the addition, and two `Untouched text:` remarks for a separate pull request. There is one format note. Nothing is left for a human to decide.

## C01 — The description's line on the supplier addition does not say what this folder gains

A reader of this roadmap learns from the description only that it gains "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". In fact the change adds one section, §1.7, and one theorem at the end of `Suggested.lean`, `covolume_periodLattice_eq_two_mul_integral` (diff: 43 README lines, 14 Lean lines, 0 deletions). Suggested text: "Supplier addition: EllipticCurvePeriodsAndModularParametrizations §1.7, the covolume as an area integral, at the end of Layer 1, with the theorem `covolume_periodLattice_eq_two_mul_integral` at the end of its `Suggested.lean`; ExplicitConsequencesOfAbc 7.1 and 10.1 cite it; nothing else in that folder changes."

## C02 — Untouched text: README Layer 1, §§1.1–1.3, 1.5 and 1.6 — items the pinned Tau Ceti realises name no declaration

The new §1.7 starts from 1.1, so a reader of 1.1 should learn that the lattice already exists in the library. The README has no `*In Tau Ceti:*` line anywhere, though the pinned Tau Ceti has the following:
- 1.1: `WeierstrassCurve.periodLattice` with its `DiscreteTopology` and `IsZLattice ℝ` instances, `WeierstrassCurve.exists_periodPair_lattice_eq_periodLattice` and `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq` (`Analysis/SpecialFunctions/Elliptic/Period/Lattice.lean`).
- 1.2: `WeierstrassCurve.Δ_eq_of_periodLattice_eq` and `WeierstrassCurve.j_eq_of_periodLattice_eq`.
- 1.3: `WeierstrassCurve.variableChange_periodLattice` and `WeierstrassCurve.covolume_variableChange_periodLattice`.
- 1.5: `WeierstrassCurve.mem_periodLattice_map_conj` and `WeierstrassCurve.covolume_periodLattice_map_conj` (`Period/Conjugation.lean`).
- 1.6: `WeierstrassCurve.periodLattice_rectangular_of_pos`, `WeierstrassCurve.periodLattice_rhombic_of_neg`, `WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod`, `Submodule.leastPositiveRealPeriod` and `WeierstrassCurve.realComponentCount`.

ExplicitConsequencesOfAbc 7.1, the consumer of §1.7, states its bound for the Tau Ceti lattice and has to argue that the two lattices agree. In a separate pull request, add an `*In Tau Ceti:*` line to each of these items, keeping its statement.

## C03 — Untouched text: README §4.10 consumes `gap:eisenstein-elliptic-unit-inputs`

The roadmap had this gap on main. §4.10 names it in three needs lines and in the surrounding text (README lines 1283–1286, 1362–1364, 1388–1391), so the CM Iwasawa comparison, the elliptic-unit interpolation and the Hida non-vanishing input rest on statements no section states. In a separate pull request, state the three clauses as new sections at the end of the relevant layer of EulerSystemsCyclotomicMainConjecture, the roadmap the text names, and cite them there; or state them in §4.10 if they are special to this roadmap.

## N01 — §1.7's route could name the pinned declarations behind three of its steps

The cubic `F_W` is Mathlib's `WeierstrassCurve.Ψ₂Sq`, which §1.6 already uses, and Mathlib's `WeierstrassCurve.twoTorsionPolynomial_discr` is the claim "discriminant `16Δ`". Tau Ceti's `WeierstrassCurve.eval_Ψ₂Sq_eq_c₄_c₆` is the substitution `x = t − b₂/12`. `WeierstrassCurve.exists_periodPair_lattice_eq_periodLattice` with `periodLattice_eq_iff_g₂_eq_and_g₃_eq` gives the period pair `L` of the first line. Naming these in the *Needs:* line would show an implementer that only the change-of-variables argument remains.

## Verified sound

Previous findings: the previous report, of the roadmap's original pull request, had none, so there is nothing to account for.

### Adversarial table

| Statement | Instance | Left side | Right side | Result |
|---|---|---|---|---|
| §1.7 identity `covol Λ(W) = 2∫_ℂ abs(F_W)⁻¹ dλ` | `y² = x³ − x`, `F = 4z³ − 4z` | `ϖ² = (π/AGM(1,√2))² = 6.8751858` | quadrature: `2·3.4375923 = 6.8751846` | agree to 2·10⁻⁷ |
| §1.7 identity | `11a1`, `F = 4z³ − 4z² − 40z − 79`, roots `4.346308`, `−1.673154 ± 1.320849i` | worked example: `2xy = 2·0.6346047·1.4588166 = 1.8515436` | quadrature: `2·0.9257712 = 1.8515425` | agree to 6·10⁻⁷ |
| §1.7 "one sheet gives half" | `y² = x³ − x` | `∫_ℂ abs(F)⁻¹ = 3.4375923` | `ϖ²/2 = 3.4375929` | holds |
| §1.7 hypothesis `[W.IsElliptic]` | `y² = x³` (`F = 4z³`); `y² = x³ + x²` (`F = 4z²(z+1)`) | `∫ over abs(z)<1 of abs(4z³)⁻¹ = (π/2)∫r⁻²dr = ∞`; double root: `∫ dr/r = ∞` | both sides undefined | needed; Lean carries it |
| §1.7 "discriminant `16Δ`" | `y² = x³ − x`; `11a1` | `disc(4z³−4z) = 1024`; `disc(4z³−4z²−40z−79) = −2576816` | `16·64 = 1024`; `16·(−161051) = −2576816` | holds; Mathlib `twoTorsionPolynomial_discr` |
| §1.7 substitution `F_W(t − b₂/12) = 4t³ − (c₄/12)t − c₆/216` | `11a1`, `t = 0` (`x = 1/3`) | `F(1/3) = (4 − 12 − 360 − 2133)/27 = −2501/27` | `−c₆/216 = −20008/216 = −2501/27` | holds |
| §1.7 `F_W(X(z)) = ℘′(z)²` | general `W` | `℘′² = 4℘³ − g₂℘ − g₃` (Mathlib `derivWeierstrassP_sq`, `z ∉ Λ`) | with `g₂ = c₄/12`, `g₃ = c₆/216` (1.1) | holds off the lattice |
| Check 3 (dropping the factor 4) | `y² = x³ − x` | `2∫abs(z³ − z)⁻¹ = 4·6.8751846 = 27.50074` | covol of `Λ_{dx/y} = 2Λ`: `(2ϖ)² = 27.50074` | holds |
| Check 4 `F_W(u²z + r) = u⁶ F_{C•W}(z)` | `y² = x³ − x`, `C = (2, 1, 0, 0)`: `b₂' = 3`, `b₄' = 1/4`, `b₆' = 0` (Mathlib `variableChange_b₂/b₄/b₆`) | `F_W(4z+1) = 256z³ + 192z² + 32z` | `64(4z³ + 3z² + z/2) = 256z³ + 192z² + 32z`; RHS scales `2⁶·2⁻⁴ = 4 = abs(u)²` | holds; matches 1.3 |
| Lean `covolume_periodLattice_eq_two_mul_integral` | elaborated type | `∀ W [IsElliptic], Integrable (‖F‖⁻¹) volume ∧ covolume (periodLattice W) volume = 2 * ∫ z, ‖F z‖⁻¹` | README: every elliptic `W/ℂ`, Lebesgue measure, same cubic | same generality; `‖0‖⁻¹ = 0` only at 3 points |

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | this roadmap §1.1 | yes | yes: a period pair with `g₂ = c₄/12`, `g₃ = c₆/216` | also realised in Tau Ceti (C02) |
| §1.7 | this roadmap §1.3 | yes | yes: covolume scales by `abs(u)²` (used by Check 4) | |
| §1.7 | Mathlib `PeriodPair.derivWeierstrassP_sq` | `Analysis/SpecialFunctions/Elliptic/Weierstrass.lean` | yes, for `z ∉ L.lattice` | |
| §1.7 | Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` | `Algebra/Module/ZLattice/Covolume.lean`, `MeasureTheory/Function/Jacobian.lean` | yes | |
| §1.7 | Tau Ceti `PeriodPair.weierstrassPoint_surjective`, `PeriodPair.weierstrassP_eq_weierstrassP_iff` | `Elliptic/Uniformization.lean`, `Elliptic/AdditionTheorem.lean` | yes: every `x` is `℘(z)`, and `℘(z) = ℘(w)` iff `z ∓ w ∈ Λ` off `Λ` | |

No changed section cites another roadmap.

- Downstream use: ExplicitConsequencesOfAbc 7.1 (`covol ≥ max(|c₄|³, |c₆|²)^(−1/6)`) has 3 clauses: the identity → §1.7; integrability → §1.7; Tau Ceti lattice = §1.1 lattice → Tau Ceti `periodLattice_eq_iff_g₂_eq_and_g₃_eq` with §1.1. Its disc bound `(4 + 1/12 + 1/216)R³ < 5R³` and `2π/5 ≥ 1` were recomputed.
- Source locators checked: none. §1.7 cites no source, and none of the seeded sample (§§1.1, 1.6, 2.1, 2.4, 2.6, 3.4, 3.7, 4.7–4.9, 4.11, 5.1, 5.3, 5.5, 5.6) lies in a changed or affected passage.
- Library declarations opened at the pins: 7 cited ones, plus `WeierstrassCurve.periodLattice` and 13 neighbours in Tau Ceti `Elliptic/Period/`, Mathlib `Ψ₂Sq`, `twoTorsionPolynomial_discr`, `variableChange_b₂/b₄/b₆`, Tau Ceti `eval_Ψ₂Sq_eq_c₄_c₆` and `Δ_eq_of_eq_prod_three_roots`. Neither library states the area identity.
- Record: 0 headings and 0 lines removed; the 5 layers keep their ids and titles; §1.7 is the next free id after §1.6; no section tag added; no record line on the new section.
- Elaboration of `Suggested.lean`: exit 0, 38 `declaration uses sorry` warnings (37 old and 1 new), no other message. The new theorem's elaborated type keeps `[W.IsElliptic]`, and no binder was dropped. Padding probe decided by reading: the statement needs the change of variables and the degree-2 count, so no single tactic closes it.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check. My re-run reproduced every result except outside-folder (see below).
- Overlap check: read EllipticCurveModularity (main and both open heads), BianchiModularForms, EllipticCurves and WindingQuotientsAndUniformTorsionBounds, plus ArakelovGeometryAndAbelianHeights §2.7 on `‖α‖²_Fal`; searched main and all open heads for the area-integral object. It occurs only in this pull request; ArakelovGeometryAndAbelianHeights owns the Faltings metric and the isogeny-degree formula, not this identity; nothing shared. #5417 also touches this folder and merges cleanly with this head.

Source independence: changed passages only; §1.7 and its Lean docstring cite no source, so 0 passages had a source text to compare with; no layer was added, removed or reordered, so the arrangement was not compared, and the accepted text's comparison stands.

Research link: the period lattice and its covolume enter the Birch–Swinnerton-Dyer period, the Faltings height (Faltings 1983, §3) and Stevens' minimal curve (Stevens 1989); §1.7 is the analytic input of ExplicitConsequencesOfAbc's Szpiro-type Faltings-height bounds. Rests on the README's summary and references and on the consumer's README.

Scope: mainstream mathematics — §1.7 is the classical identity covol Λ = ½|∫_{E(ℂ)} ω∧ω̄| (Faltings, Invent. Math. 73, 1983; Silverman, AEC, Springer GTM 106, 2009; venues verified via Crossref) written in the x-coordinate through its degree-2 map, derived in the section; no author matches the pull request's.

## Not verifiable

- Faltings 1983 §3 (the Hodge metric as an area integral): paywalled. Only the venue was verified, through Crossref.
- AAC26 `P5/MD/TwoCubic.lean`, to which ExplicitConsequencesOfAbc attributes the identity: it sits inside the archived tarballs under `original/` of the alpoge-anon-claude repository, which were not opened.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (so that no other roadmap is edited without a review of its own), when run on this folder by itself, counts the three files of ExplicitConsequencesOfAbc as such changes; that folder is the new roadmap of the same pull request, with a review of its own, so these files are part of the pull request's own work and not changes outside it.

## Source issues

- none

## For the human reviewers

- none
