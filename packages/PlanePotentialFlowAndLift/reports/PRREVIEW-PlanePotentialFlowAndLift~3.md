# Review of PlanePotentialFlowAndLift (pull request #4677 at 3cceaa3)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the new 4.2 proves injectivity of the Joukowski map outside the aerofoil circle, and the curl is now `TauCeti.Green.curl`), and every stated formula, including the new identity of 4.2 and all numerical Checks, was recomputed and agrees. There are one small correction (the divergence and curl hypotheses of 1.4 play no part in its equivalence) and four format notes, none blocking. Two questions (the kind of sources, an outside formalisation) are left for the human reviewers.

## C01 — The equivalence of 1.4 holds for every continuous field, so its hypotheses `div u = 0` and `curl u = 0` do nothing

A reader takes 1.4 to say that a divergence- and curl-free field has a potential exactly when its closed integrals vanish, and the route spends its first half showing that `F = conj ∘ u` is holomorphic. Neither direction uses that. If `u = conj w′` on `Ω` with `w` holomorphic, the integral of `γ′ · conj u(γ)` is `w(γ b) − w(γ a) = 0`. Conversely `TauCeti.Contour.isExactOn_of_forall_closed_integral_eq_zero` (`TauCeti/Analysis/Contour/Primitive.lean`) asks only that `conj ∘ u` be continuous on `Ω`, and the primitive it gives is holomorphic by itself. An instance outside the hypotheses: `u(z) = z` has `div u = 2`; there is no `w` with `w′ = conj z`, and round the unit circle `∫ γ′ conj γ = 2πi ≠ 0`; both sides are false and the equivalence stands.

Since 1.4 is meant as the bridge from the real field to the complex potential, the smallest change that keeps its content is to make the bridge a conclusion: for `u` continuous on `Ω`, a potential exists iff the closed integrals vanish; and separately (or as a further clause) a real differentiable `u` with `div u = curl u = 0` on `Ω` has `conj ∘ u` holomorphic on `Ω`, which is what the first half of the route proves and what the second Check (star-shaped `Ω`) actually uses. Keeping the statement as it is and saying in one sentence that the two hypotheses are not needed for the equivalence would also do.

## N01 — The *Needs* line of 4.4 omits 3.1
The route of 4.4 uses "the pointwise computation of 3.1" and the vanishing of the constant-pressure term; the *Needs* line (line 544) and the layer's Dependencies (line 554) list 2.2, 3.3, 4.1, 4.3 only. Adding 3.1 creates no cycle.

## N02 — The scope sentence on the normalized Joukowski map does not say where those results are
"The normalized Joukowski map `(w + 1/w)/2` appears in Bernstein-ellipse results" (line 572) names no library, file or roadmap, and the pinned Mathlib and Tau Ceti contain no Joukowski declaration. Naming the place (a roadmap and section, or the outside repository already cited two paragraphs below) would let a reader find them.

## N03 — `injOn_circleMap_of_abs_sub_le` gives injectivity on `(0, 2π]`, not `[0, 2π)`
In 4.2 (line 444) the lemma is cited for injectivity of `γ` on `[0, 2π)`; at the pin it concludes `(Ι a b).InjOn`, the half-open interval `(0, 2π]`. The variant `injOn_circleMap_of_abs_sub_le'` in the same file gives `Set.Ico`. Either interval serves the consequence.

## N04 — "after converting the circulation" in the Layer 4 Example suggests a sign conversion that is not needed
Dunkel's potential (486) carries `−(iΓ/2π) ln z = (Γ/(2πi)) ln z`, so his `Γ` in (498) is the counterclockwise circulation of this README with no change of sign. What the Example does is pass from the circulation (498) to the lift by 3.4; "by 3.4 applied to the circulation of eq. (498)" would say that.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 gradients, trajectories | general `w′` | `Re(w′h) = ⟪conj w′, h⟫`; `Im(w′h) = ⟪i conj w′, h⟫`; `(w∘x)′ = w′ conj w′ = ‖w′‖²` | true; slides 1 and 3 support | none |
| 1.2 div, curl, steady Euler | `w = z²/2`; rigid rotation | `∂ₓu = conj w″`, `∂ᵧu = −i conj w″`: div `0`, curl `0`; `ρw′conj w″ − ρw′conj w″ = 0`; rotation: curl `2`, `p = +ρr²/2` | true; Tong (2.9) supports | none |
| 1.3 weak solenoidality | `Ω = ∅`; junk of `deriv` off `Ω` | integrand supported in a compact of `Ω`; `0 = −∫ φ·0` | true; definitions equal main's IncompressibleFluids §1.1 with its `variable` line | none |
| 1.4 potential iff closed integrals vanish | `u = conj(1/z)` on `ℂ∖{0}`; `u = z` (div `2`) | `∮ dz/z = 2πi`; for `u = z`: no potential, integral `2πi`, iff still holds | true; hypotheses idle | C01 |
| 2.1 circle theorem | `f = Ue^{−iα}z`; `f = (Γ/2πi) log z` | on circle `f+g = 2Re f`, `z(f+g)′ = zf′ − conj(zf′)`; vortex: `g′ = (Γ/2πi)/z`, circulation `2Γ` | true; Problem 8.4 supports | none |
| 2.2 cylinder, stagnation points | `Γ = 0, ±3, ±20, 4π`; off-centre, `α ≠ 0` | `‖W‖ ≤ 7·10⁻¹⁶` at every listed point; moduli `a` or `2.8297`; other root `0.3534`, product `1` | true; Tong §2.4.1, slide "The rotating cylinder flow" | none |
| 3.1 Blasius force | centred cylinder; `W = 1+z` | `F = −iρUΓ`, contour `iρUΓ = conj F`; control `ρπ` against `0` | true; Dunkel (499)–(507), "Theorem (of Blasius)" | none |
| 3.2 Blasius moment | cylinder at `ζ₀ = 1` | quadrature `−2.37600` both sides; contour integral `−2.3760 + 10.7834i` | true; Wikipedia states the same formula | none |
| 3.3 circle identity | `R₀ < 0`; Check's `W` at `R = 0.9, 3` | entire case `0 = 0`; `0.12566 + 27.26902i` on both sides at both radii | true; Dunkel (508)–(514) | none |
| 3.4 Kutta–Joukowski | `Ω = ℂ`; island component, `n = 0`; off-centre cylinder; `n = 2` | `0 = 0`; `0 = 0`; `0.81473 − 2.23195i` quadrature and formula; `n = 2`: `1.62945 − 4.46390i` | true; Corollary gives `F = −iρV∞Γ` | none |
| 4.1 Joukowski map | `ζ₁ζ₂ = c²`; `c = 1.1, R = 1.7`; `z = 0` | `Jζ₁−Jζ₂ = (ζ₁−ζ₂)(1−c²/ζ₁ζ₂)`; semi-axes `2.41176`, `0.98824`, foci `2.2` | true | none |
| 4.2 injectivity outside the aerofoil circle | identity expanded by hand and at 3 random `(c,a,β,ζ)` incl. `c < 0`; Check's circle; `x₀ = 0`; `c=1,a=0.8,β=0` | identity residual `≤ 9·10⁻¹⁶`; max partner distance `1.3000 = a` at `ζ = c`; `x₀=0`: deviation `2·10⁻¹⁵`; partner at `1.1802 > 0.8` | true; `c = 0` excluded by hypothesis (`‖ζ₀‖ = a`) | none |
| 4.3 Kutta condition | `U = 0`; Check's data; `Γ + 0.01` | `e^{−iβ}W(c) = −i(2U sin(α+β) + Γ/2πa)`; `Γ = −5.08932`; speeds `0.6235` against `6.76, 6.7·10⁴, 6.7·10⁸` | true; Dunkel (494), (498) for `β = 0` | none |
| 4.4 aerofoil force | Check's data; `a < c`, `β = 0` control | quadrature `−0.760538 + 5.032171i`, formula the same; control: `−2.9389 + 0.5239i = 2AΓ − 2πi·res` | true | N01 |
| Curl convention | `TauCeti.Green.curl` at the pin | `fderiv ℝ Q z 1 − fderiv ℝ P z I` with `P = Re u`, `Q = Im u`: `∂ₓu₂ − ∂ᵧu₁` | as Conventions say | none |

Downstream use: Kutta–Joukowski (3.4), 9 clauses: open `Ω` ⊇ exterior of a disc → Mathlib; `W` holomorphic → Mathlib; limit `A` → `Bornology.cobounded`; closed piecewise-`C¹` `γ` → `TauCeti.IsPiecewiseC1On`; constant winding number → `TauCeti.Contour.windingNumber` (complex valued, compared with an integer cast); streamline → Conventions; circulation → interval integral; Bernoulli force → `bernoulliPressure`, `pressureForce`; conclusion → 3.1, 3.3, `TauCeti.Contour.Cycle.homologyCauchyTheorem`.

Downstream use: lift on a Joukowski aerofoil (4.4), 7 clauses: circle and centre → `aerofoilCentre`; enclosure of `−c` → hypothesis; cylinder flow → 2.2; Kutta circulation → 4.3; `J`, `J′` → 4.1; aerofoil a simple curve and `W/J′` a function on its exterior → 4.2; force → Conventions, 3.1 (pointwise), 3.3.

- Earlier findings: R01 repaired ("is injective on the closed exterior `E`", 4.2, with route and three Checks); R02 repaired ("is Tau Ceti's `TauCeti.Green.curl`", Conventions, 1.2, 1.4, import added); C01 repaired (3.2 Check with value `−2.376`); N01–N04 taken up.
- Source locators checked against the text: 25 (sola-morales-complex-methods 14, dunkel-18354-ch20 8, tong-fluids 2, Wikipedia "Blasius theorem" 1); Milne-Thomson 1940 not read.
- Library declarations opened at the pin: 23 Mathlib names of the *Needs* lines and contracts, all present under the cited names; Tau Ceti `IsPiecewiseC1On`, `Contour.windingNumber`, `Contour.isExactOn_of_forall_closed_integral_eq_zero`, `Contour.Cycle.homologyCauchyTheorem`, `Contour.circleCycle`, `Cycle.integral_circleCycle`, `Cycle.windingNumber_circleCycle_eq_one_of_dist_lt`, `Cycle.integral_of_raw`, `Cycle.windingNumber_of_raw`, `Green.curl` read.
- Cross-roadmap citations resolved: IncompressibleFluids §1.1 (two definitions identical to main's) and §6.1 (Kelvin's circulation theorem, `d = 2` vorticity), both on main.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (14); each theorem tried with `rfl`, `simp`, `infer_instance` on a scratch copy, none closed; `#check @name` for all 25 declarations compared with the README, no binder lost, nothing changed.
- Pull-request text read against the head: counts (14 theorems, 11 definitions, three Tau Ceti imports), the item list, sources and boundaries agree; no correction.

Overlap check: read GravitationalLensing, PlanarDeformingSwimmers, IncompressibleFlows (open), IncompressibleFluids, StokesReciprocity, GlobalHolomorphicFunctions (main), and AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (open, found by searching for the Joukowski map); shared: weak divergence and solenoidal fields, owner IncompressibleFluids §1.1 (cited); plane scalar curl, owner Tau Ceti `TauCeti.Green.curl` (cited); the Joukowski map is used in a theorem name of the orthogonal-polynomials roadmap but defined by neither it nor any other roadmap, so this roadmap owns `joukowski`; nothing else shared.

Source independence: 12 passages compared with 4 sources, none shared; largest share sola-morales-complex-methods, 14 of 26 locators; contents compared with sola-morales-complex-methods (23 slides without sections): independent, the cylinder with circulation is taken ahead of Blasius and Kutta–Joukowski and the order of Layers 3 and 4 is forced by the *Needs* lines of 3.4 (3.1, 3.3) and 4.4 (2.2, 3.3, 4.3); against dunkel-18354-ch20 (§§20.1–20.4) the order is reversed. Milne-Thomson 1940 not read.

Research link: none found. The headline targets are the classical theorems of Blasius, Kutta–Joukowski and Milne-Thomson (1940), stated as in the README's sources (lecture notes of Dunkel 2015, Solà-Morales, Tong); the README names no later research that uses them. Rests on the README and the texts read.

## Not verifiable

- Milne-Thomson, Hydrodynamical images (1940): paywalled; cited for attribution without a locator, so no statement rests on it. The circle theorem was checked by computation and against Problem 8.4 of the slides.
- The outside formalisations named under "Prior formalization" (six repositories at given commits) were not opened; nothing in the roadmap depends on them.

## Source issues

- **Misprint** in sola-morales-complex-methods at the slide "The Joukowski Transformation": the source says the exterior of the circle maps to the exterior of the segment from −2A to A; it should be the segment from −2A to 2A; affects nothing.
- **Misprint** in sola-morales-complex-methods at Problem 8.4: the source spells the circle theorem's author with a "p"; it should be Milne-Thomson; affects nothing.
- **Error** in sola-morales-complex-methods at the slide on the potential vortex (third example of simple potentials): the source says the speed decreases linearly with the distance to the origin; it should be inversely proportional to the distance, as its own velocity formula shows; affects nothing.
- **Misprint** in sola-morales-complex-methods at the slide after "The Joukowski Transformation": the source gives the lift magnitude on the profile without the density; it should carry the factor ρ, as its Kutta–Joukowski corollary does; affects nothing.
- **Misprint** in dunkel-18354-ch20 at eq. (495), p. 95: the source writes the radius of the shifted circle with the letter a; it should be R + λ, as in eqs. (496)–(498); affects nothing.
- **Error** in tong-fluids at §2.4.1, p. 45: the source places the off-surface stagnation point at angle π/2 for every large circulation and says its quadratic has a positive root; for negative circulation both roots are negative and the point is at −π/2; affects nothing.

## For the human reviewers

- Scope: the sources carrying locators are course notes and slides (dunkel-18354-ch20, sola-morales-complex-methods, tong-fluids) and a Wikipedia article (3.2); the one published source (Milne-Thomson 1940) carries no locator. The subject is classical textbook hydrodynamics; the README names no research consumer.
- Licence: the README's scope section says the formula of `cylinderVelocity` at `ζ₀ = 0` is `JoukowskiBranch.circleVelocity` of facebookresearch/atlas-lean, `PhyslibExt/FluidDynamics/IdealAirfoilModels.lean`; that repository and its licence were not opened.
- Licence: the Wikipedia article "Blasius theorem" (cited in 3.2 and References) has no entry in the package's source manifest, which records three texts; tong-fluids was read from the author's own domain, reached from the Cambridge page the README cites.
