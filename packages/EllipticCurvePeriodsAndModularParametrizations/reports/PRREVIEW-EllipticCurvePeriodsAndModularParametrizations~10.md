# Review of EllipticCurvePeriodsAndModularParametrizations (pull request #7171 at 7562b7c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `7920d6c`. The change is a supplier addition: §1.7 (the covolume of the period lattice equals `2 ∫_ℂ |4z³ + b₂z² + 2b₄z + b₆|⁻¹ dλ`) at the end of Layer 1, with its theorem at the end of `Suggested.lean`; the head is the one the previous review read, and the identity, its integrability clause, its route and its four Checks were recomputed here and hold. No finding. There are three small corrections (one on the description, two `Untouched text:` remarks for a separate pull request) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The description's line on the supplier addition does not say what this folder gains

A reader of this roadmap learns from the description only that the folder gains "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The change is one section, §1.7, and one theorem at the end of `Suggested.lean`, `covolume_periodLattice_eq_two_mul_integral` (43 README lines, 14 Lean lines, no deletion). Text that would be right: "Supplier addition: EllipticCurvePeriodsAndModularParametrizations §1.7, the covolume as an area integral, at the end of Layer 1, with the theorem `covolume_periodLattice_eq_two_mul_integral` at the end of its `Suggested.lean`; ExplicitConsequencesOfAbc 7.1 and 10.1 cite it; nothing else in that folder changes."

## C02 — Untouched text: README Layer 1, §§1.1–1.3, 1.5 and 1.6 — items the pinned Tau Ceti realises name no declaration

§1.7 starts from the lattice of 1.1, and a reader of 1.1 is not told that the library already has it: the README has no `*In Tau Ceti:*` line, while the pinned Tau Ceti has
- for 1.1: `WeierstrassCurve.periodLattice` with its discreteness and `IsZLattice ℝ` instances, `WeierstrassCurve.exists_periodPair_lattice_eq_periodLattice`, `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq` (`Analysis/SpecialFunctions/Elliptic/Period/Lattice.lean`);
- for 1.2: `WeierstrassCurve.Δ_eq_of_periodLattice_eq`, `WeierstrassCurve.j_eq_of_periodLattice_eq` (same file);
- for 1.3: `WeierstrassCurve.variableChange_periodLattice`, `WeierstrassCurve.covolume_variableChange_periodLattice` (same file);
- for 1.5: `WeierstrassCurve.mem_periodLattice_map_conj`, `WeierstrassCurve.covolume_periodLattice_map_conj` (`Period/Conjugation.lean`);
- for 1.6: `WeierstrassCurve.periodLattice_rectangular_of_pos`, `WeierstrassCurve.periodLattice_rhombic_of_neg` (`Period/Real.lean`), `WeierstrassCurve.realPeriod_eq_realComponentCount_mul_leastPositiveRealPeriod` (`Period/Integral.lean`).

The consumer of §1.7, ExplicitConsequencesOfAbc 7.1, has to argue for itself that the lattice of 1.1 is Tau Ceti's. In a separate pull request, add an `*In Tau Ceti:*` line to each of these items, keeping its statement.

## C03 — Untouched text: README §4.10 rests on `gap:eisenstein-elliptic-unit-inputs`

The roadmap had this gap on main: §4.10 names it on three needs lines and in the surrounding text (lines 1283–1286, 1362–1364, 1388–1391), and the supplier contracts state it as a contract (line 2279), so the CM Iwasawa comparison, the elliptic-unit interpolation and the non-vanishing input rest on statements no section states. In a separate pull request, state the three clauses as new sections at the end of the relevant layer of the supplier the text names and cite them, or state them in §4.10 if they are special to this roadmap.

## N01 — §1.7's route could name the pinned declarations behind three of its steps

The cubic `F_W` is Mathlib's `WeierstrassCurve.Ψ₂Sq`, which §1.6 already uses under that name; "its discriminant is `16Δ`" is Mathlib's `WeierstrassCurve.twoTorsionPolynomial_discr`; the substitution `x = t − b₂/12` is Tau Ceti's `WeierstrassCurve.eval_Ψ₂Sq_eq_c₄_c₆`. Naming them on the *Needs:* line would show an implementer that only the change of variables and the degree-2 count remain.

## Verified sound

Previous findings: the previous report (same head) had none; its three small corrections and its format note concern the description and untouched text, which this head leaves as they were, and are carried above.

### Adversarial table

| Statement | Instance | Left side | Right side | Result |
|---|---|---|---|---|
| §1.7 identity `covol Λ(W) = 2∫_ℂ abs(F_W)⁻¹ dλ` | `y² = x³ − x`, `F = 4z³ − 4z` | `ϖ² = 2.6220576² = 6.8751858` | own quadrature (polar grids at the roots, 700²·3 points): `6.8751877` | agree to 2·10⁻⁶ |
| §1.7 identity | `11a1`: `b₂ = −4`, `b₄ = −20`, `b₆ = −79`; roots `4.3463082`, `−1.6731541 ± 1.3208489i` | worked example `2·0.6346047·1.4588166 = 1.8515437` | own quadrature: `1.85147` | agree to 4·10⁻⁵ (grid error) |
| Check 1, "one sheet gives half" | `y² = x³ − x` | `∫ abs(F)⁻¹ = 3.4375938` | `ϖ²/2 = 3.4375929` | holds |
| Hypothesis `[W.IsElliptic]` | `y² = x³`, `F = 4z³` | `∫ over abs(z)<1 of abs(4z³)⁻¹ = (π/2)∫₀¹ r⁻² dr = ∞` | no lattice | needed; Lean carries it |
| Substitution `F_W(t − b₂/12)` | general `W` | `t`-coefficient `2b₄ − b₂²/12`; constant `b₂³/216 − b₂b₄/6 + b₆` | `−c₄/12` with `c₄ = b₂² − 24b₄`; `−c₆/216` with `c₆ = −b₂³ + 36b₂b₄ − 216b₆` | equal; `t²` terms cancel |
| "discriminant `16Δ`" | `y² = x³ − x` | `disc(4z³ − 4z) = 16·64 = 1024` (`4⁴·((0−1)(0+1)(1+1))² = 256·4`) | `16Δ = 16·64` | holds; Mathlib `twoTorsionPolynomial_discr` |
| Route: area of `P` | general `W` | `∫_P 1 = ∫_P abs(℘′)²·abs(F_W(X))⁻¹` | `2∫_ℂ abs(F_W)⁻¹`, `X` 2-to-1 off three roots | holds; degree 2 from `weierstrassP_eq_weierstrassP_iff` |
| Integrability | simple root; infinity | `∫₀ r⁻¹·r dr < ∞` | `∫^∞ r⁻³·r dr < ∞` | holds |
| Check 3 (cubic without the 4) | `y² = x³ − x` | `2∫abs(z³ − z)⁻¹ = 4·6.87519 = 27.5007` | covol of `2Λ`: `(2ϖ)² = 27.5007` | holds |
| Check 4 `F_W(u²z + r) = u⁶F_{C•W}(z)` | `2y + a₁x + a₃ = u³(2y′ + a₁′x′ + a₃′)` squared | `∫abs(F_{C•W})⁻¹ = abs(u)⁶·abs(u)⁻⁴·∫abs(F_W)⁻¹` | `covol(C•W) = abs(u)²·covol(W)` (1.3) | holds |
| Lean `covolume_periodLattice_eq_two_mul_integral` | elaborated type | `∀ W [W.IsElliptic], Integrable (‖F‖⁻¹) volume ∧ covolume (periodLattice W) volume = 2 * ∫ z, ‖F z‖⁻¹` | README: every elliptic `W/ℂ`, Lebesgue measure, same cubic | same generality; junk `‖0‖⁻¹ = 0` on a null set |

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7 | this roadmap 1.1 | yes | yes: a period pair with `g₂ = c₄/12`, `g₃ = c₆/216` | `exists_periodPair_periodLattice` |
| §1.7 | this roadmap 1.3 | yes | yes: covolume scales by `abs(u)²` | used by Check 4 |
| §1.7 | Mathlib `PeriodPair.derivWeierstrassP_sq` | `Analysis/SpecialFunctions/Elliptic/Weierstrass.lean` | yes, for `z ∉ L.lattice` | |
| §1.7 | Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` | `Algebra/Module/ZLattice/Covolume.lean`, `MeasureTheory/Function/Jacobian.lean` | yes | |
| §1.7 | Tau Ceti `PeriodPair.weierstrassPoint_surjective`, `PeriodPair.weierstrassP_eq_weierstrassP_iff` | `Elliptic/Uniformization.lean`, `Elliptic/AdditionTheorem.lean` | yes: `℘(z) = ℘(w)` iff `z − w` or `z + w` is a period, off the lattice | |

No changed section cites another roadmap.

- Downstream use: ExplicitConsequencesOfAbc 7.1 (`covol ≥ max(abs(c₄)³, abs(c₆)²)^(−1/6)`), 3 clauses: the identity → §1.7; integrability → §1.7; Tau Ceti's lattice is the lattice of 1.1 → Tau Ceti `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`. Its uses at 7.1, 10.1 and in its supplier list quote §1.7 as stated.
- Source locators checked: none. §1.7 cites no source and derives its statement from 1.1 and the pinned declarations; no target of the seeded sample (§§1.1, 1.5, 1.6, 2.2, 2.5, 2.7, 3.4, 4.1, 4.3, 4.4, 4.6–4.8, 4.10, 4.12) lies in a changed or affected passage.
- Library declarations opened at the pins: the 6 cited ones, Tau Ceti `WeierstrassCurve.periodLattice`, `exists_periodPair_lattice_eq_periodLattice`, `periodLattice_eq_iff_g₂_eq_and_g₃_eq`, `eval_Ψ₂Sq_eq_c₄_c₆`, Mathlib `Ψ₂Sq`, `twoTorsionPolynomial_discr`, and the 11 names of C02. Neither library states the area identity.
- Record: 57 insertions, 0 deletions; the 5 layers keep ids and titles; §1.7 is the next free id after §1.6, placed before Layer 1's Examples; no section tag, no record line and no list line added. The two old citations `PadicMeasuresIwasawaAlgebras §§1.7` carry that roadmap's name.
- Elaboration of `Suggested.lean`: exit 0, 38 `declaration uses sorry` warnings, no other message. Padding probe decided by reading: the statement needs the change of variables and the degree-2 count; no one tactic closes it.
- Dependency check: `depcheck: 46 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check.
- Overlap check: read EllipticCurveModularity, BianchiModularForms and HeegnerPointEulerSystems on main and WindingQuotientsAndUniformTorsionBounds at its open head; searched main and the open heads for the area-integral object, which occurs only in this pull request (here and in its consumer ExplicitConsequencesOfAbc); nothing shared.

Source independence: changed passages only; §1.7 and its docstring cite no source, so 0 passages had a source text to compare with; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: the period lattice and its covolume enter the Birch–Swinnerton-Dyer period, the Faltings height (Faltings 1983) and Stevens' minimal curve (Stevens 1989); §1.7 is the analytic input of ExplicitConsequencesOfAbc's Szpiro-type bounds for the Faltings height. Rests on the README's summary and references and on the consumer's README.

Scope: mainstream mathematics — §1.7 is the classical identity covol Λ = ½|∫_{E(ℂ)} ω∧ω̄| (Faltings, Invent. Math. 73, 1983; Silverman, AEC, Springer GTM 106, 2009; venues verified via Crossref) written in the x-coordinate through its degree-2 map, derived in the section; no author matches the pull request's.

## Not verifiable

- Faltings 1983 (the Hodge metric as an area integral): paywalled; §1.7 does not cite it, and the identity was checked by its derivation and numerically instead.

## Source issues

- none

## For the human reviewers

- none
