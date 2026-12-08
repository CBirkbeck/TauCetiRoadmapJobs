# Review of PlanePotentialFlowAndLift (pull request #4677 at dcca844)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons. Layer 4 never shows that the Joukowski map is injective on the exterior of the cambered circle: 4.1 proves injectivity only on `‖ζ‖ > c`, and for `β ≠ 0` the circle of 4.2 and 4.3 dips inside `‖ζ‖ < c`, so "the mapped flow past the aerofoil" has no provider. The scalar curl `planarCurl` restates `TauCeti.Green.curl`, which the pinned Tau Ceti already has with the same sign. Every stated formula was recomputed and found correct; there are one small correction and four format notes, and two questions (scope of the sources, an outside formalisation) are left for the human reviewers.

## R01 (P2) — For `β ≠ 0` the circle of 4.2–4.3 enters `‖ζ‖ < c`, where 4.1 gives no injectivity, so nothing in the roadmap makes `J ∘ γ` a simple curve or `W/J′` a velocity field in the `z`-plane

4.3 is read as the force on a body in a flow: the summary speaks of "the mapped flow" and "the pressure force on the aerofoil". That reading needs `J` to be injective on the closed exterior `‖ζ − ζ₀‖ ≥ a`: only then is `J ∘ γ` a simple closed curve and `z ↦ W(ζ)/J′(ζ)`, `z = J ζ`, a well-defined holomorphic velocity outside it, tangent to it and tending to `U e^{−iα}`. 4.1 proves injectivity on `‖ζ‖ > c` only, and an implementer who wants 4.3 as a statement about a flow (for instance as an instance of 3.4 in the `z`-plane) has no target to cite.

The two domains differ whenever `β ≠ 0`. The circle `‖ζ − ζ₀‖ = a` and the circle `‖ζ‖ = c` both pass through `c`; one contains the other only if `‖ζ₀‖ ≤ a − c`, and `‖ζ₀‖² = a² − 2ac cos β + c²`, so this holds only for `cos β = 1`. In the README's own Check of 4.2 and 4.3 (`c = 1.1`, `a = 1.3`, `β = 0.25`): `ζ₀ ≈ −0.1596 + 0.3216i`, `‖ζ₀‖ ≈ 0.3590`, and the least modulus on the circle is `a − ‖ζ₀‖ ≈ 0.9410 < 1.1 = c`. The missing statement is nevertheless true: by the first clause of 4.1, `J ζ₁ = J ζ₂` with `ζ₁ ≠ ζ₂` forces `ζ₂ = ι(ζ₁)`, `ι(ζ) = c²/ζ`; `ι` maps the closed exterior of the circle (with `∞`) onto a closed disc whose boundary circle passes through `c` with the same tangent (`ι′(c) = −1`), contains `0` and omits `−c = ι(−c)`; so that disc lies inside `‖ζ − ζ₀‖ ≤ a` and meets the circle only at the fixed point `c`. Numerically, in the Check's case, `max ‖c²/ζ − ζ₀‖` over the circle is `1.3000 = a`, attained only at `ζ = c`.

The smallest change: add to 4.1 (or as the first sentence of 4.3, with 4.1's first clause in its *Needs*) the target "if `‖−c − ζ₀‖ < a` and `‖c − ζ₀‖ = a`, then `J` is injective on `‖ζ − ζ₀‖ ≥ a`", with the route above, and state it in `Suggested.lean` beside `joukowski_mapping` (it is statable now: `InjOn (joukowski c) {ζ | a ≤ ‖ζ − aerofoilCentre c a β‖}` under `hlead`). The formulas of 4.2 and 4.3 need no change.

## R02 (P2) — `planarCurl` is `TauCeti.Green.curl` of the components, which the pinned Tau Ceti already defines with the same orientation

The scope section says the definitions in Conventions are "Owned here", and the description reports that no library counterpart was found. The pinned Tau Ceti has, in `TauCeti/Analysis/Green/Basic.lean`, `TauCeti.Green.curl (P Q : ℂ → ℝ) (z : ℂ) : ℝ := fderiv ℝ Q z 1 − fderiv ℝ P z I`, with `ContDiff.continuous_curl`, `HasCompactSupport.curl`, `curl_eq_deriv_slices`, and the Green theorem `green_ac_index_one` stated with it (the same file has the circulation integrand `circulationFun`). I proved in a scratch file, against the pins, that for `u` real differentiable at `z`,
`planarCurl u z = TauCeti.Green.curl (fun x => (u x).re) (fun x => (u x).im) z`
(two `HasFDerivAt.comp` steps with `reCLM`, `imCLM`, then `simp`). A second definition of the same object splits the API: 1.2 and 1.4 would be proved about `planarCurl`, the Green identities about `Green.curl`, with a bridge lemma between them.

The smallest change: state 1.2 and 1.4 with `TauCeti.Green.curl` of the real and imaginary parts (or keep `planarCurl` as an abbreviation whose body is that expression), add `import TauCeti.Analysis.Green.Basic`, and list the declaration under "From Tau Ceti". In the same sentence of the scope section, say that the scalar vorticity `ω = ∂₁u₂ − ∂₂u₁` of a plane field is also the `d = 2` identification of IncompressibleFluids §6.1, with the same sign (rigid rotation has `ω = 2` there and `curl = 2` in the Check of 1.2). `planarDiv` has no named counterpart at the pin (the flux form `green_ac_flux` writes the divergence inline) and can stay.

## C01 — The Check of 3.2 compares `0` with `0`, so it cannot detect the wrong sign or a missing factor in the moment formula

For the centred cylinder both sides vanish, and so would `Re(+(ρ/2) ∮ z W² dz)` or any multiple. Since 3.2 is also the one theorem with no source to compare the sign against, a Check with a nonzero value would earn its place. One that I computed on both sides: the cylinder centred at `ζ₀ = 1`, `a = 1.3`, `U = 0.9`, `α = 0`, `Γ = 2.2`, `ρ = 1.2`, `C = 3.3`, `γ(t) = 1 + 1.3 e^{it}`. The pressure acts through the centre, so the moment about the origin is `Im(conj ζ₀ · F) = −ρΓU = −2.376`; the contour side is `Re(−(ρ/2)(2ζ₀AΓ + 2πi(−2U²a² − Γ²/(4π²)))) = −ρΓU Re(ζ₀ e^{−iα}) = −2.376`; quadrature of both integrals gives `−2.37600`. The opposite sign gives `+2.376`.

## N01 — 3.2 carries no locator
"(Blasius's moment formula; the proof is the computation of 3.1.)" names no text. None of the three open sources states the moment formula (Dunkel ch. 20 and the slides stop at the force; Tong §2.4.2 computes the force on the cylinder only). A locator into a text you have read, or the plain statement that the formula is proved here without a source, would tell the reader which.

## N02 — The sentence about "Tau Ceti's current main (after the pin)" dates the text
The scope section describes a file that is not at the pin (the pinned Tau Ceti has no Joukowski declaration; I searched it). Saying only how 4.1 differs from the normalized map `(w + 1/w)/2` keeps the paragraph true after the next pin change.

## N03 — Slide numbers of the Solà-Morales text are positions in the file
The slides print no number. Where a slide has a named item the README already cites it ("Problem 8.4", "Theorem (of Blasius)"); the same would serve for slide 11 ("Corollary (Kutta–Joukowski Theorem)") and slide 9 ("Problem 8.5").

## N04 — 3.4 holds for any constant winding number
The route uses only that `γ` has the same winding number `n` about every point outside `Ω`: then `∫_γ W² = n ∮ W² = 2A · n ∮ W = 2A ∫_γ W`. The hypothesis `= 1` is the physical case; a remark, or the general form, would be welcome but is not needed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 gradients, trajectories | general `w′`; `w = z²/2` | `Re(w′h) = ⟪conj w′, h⟫`; `Im(w′h) = ⟪i conj w′, h⟫`; `(w∘x)′ = w′ conj w′ = ‖w′‖²` | true; slides 1–3 support | none |
| 1.2 div, curl, steady Euler | `w = z²/2`; rigid rotation | `∂ₓu = conj w″`, `∂ᵧu = −i conj w″`: div `0`, curl `0`; `ρ w′conj w″ − ρ w′conj w″ = 0`; rotation: curl `2` | true; Tong (2.9) supports | R02 (curl carrier) |
| 1.3 weak solenoidality | `Ω = ∅`, junk of `deriv` off `Ω` | integrand supported in a compact of `Ω`; `0 = −∫ φ·0` | true; defs equal main's §1.1 text | none |
| 1.4 potential iff closed integrals vanish | `u = conj(1/z)` on `ℂ∖{0}`; `Ω = ∅`; `a > b` | `∂ᵧF = i∂ₓF`; `∮ dz/z = 2πi ≠ 0`; empty `Ω`: both sides true | true; matches Tau Ceti converse-Cauchy hypothesis shape | R02 |
| 2.1 circle theorem | `f = Ue^{−iα}z`; `f = (Γ/2πi) log z` | on `‖z‖ = a`: `f+g = 2Re f`, `z(f+g)′ = 2i Im(zf′)`; `g′ → 0`; vortex: circulation `2Γ` | true; Problem 8.4 supports | none |
| 2.2 cylinder, stagnation points | `Γ = 0`; `Γ = 20, U = a = 1`; `|Γ| = 4πaU`; `z = ζ₀` | roots `a(±cos θ + i sin θ)`; `2.8297i`, `0.3534i`, product `1`; at `ζ₀`: `W = Ue^{−iα} ≠ 0` | true; Tong §2.4.1, slide 13 support | none |
| 3.1 Blasius force | centred cylinder; `W = 1+z` non-streamline | `F = −iρUΓ`, contour `iρUΓ = conj F`; control: `ρπ` vs `0` | true; Dunkel (499)–(507), slide 10 | none |
| 3.2 Blasius moment | centred; off-centre `ζ₀ = 1` | centred `0 = 0`; off-centre `−2.376` both sides (quadrature `−2.37600`) | true; no source | C01, N01 |
| 3.3 circle identity | `R₀ < 0`; `R ≤ 0`; Check's `W` | entire case `0 = 0`; `2A·2πi(0.9+1.4i) = 0.1257 + 27.2690i` | true; Dunkel (508)–(514) | none |
| 3.4 Kutta–Joukowski | `Ω = ℂ`; off-centre cylinder; winding `−1` | `Ω = ℂ`: `Γ = 0 = F`; `F = 0.8147 − 2.2320i`, modulus `2.376`; `n = −1` still holds | true; slide 11 `F = −iρV∞Γ` agrees | N04 |
| 4.1 Joukowski map | `ζ₁ζ₂ = c²`; `c = 1.1, R = 1.7`; `z = 0` | `Jζ₁ − Jζ₂ = (ζ₁−ζ₂)(1 − c²/ζ₁ζ₂)`; semi-axes `2.4118`, `0.9882`, foci `2.2` | true on `‖ζ‖ > c` | R01 |
| 4.2 Kutta condition | `U = 0`; Check's data; `Γ + 0.01` | `e^{−iβ}W(c) = −i(2U sin(α+β) + Γ/2πa)`; `Γ = −5.0893`; limit speed `(c/2)·2U cos 0.4/a = 0.6235` | true; Dunkel (494), (498) for `β = 0` | none |
| 4.3 aerofoil force | Check's data; `sin(α+β) = 0` | quadrature `−0.76054 + 5.03217i`; formula `−0.76054 + 5.03217i`; hlead `0.9939 < 1.3` | true | R01 |
| Injectivity on the exterior of the circle (absent) | Check's data | least `‖ζ‖` on circle `0.9410 < c = 1.1`; `max‖c²/ζ − ζ₀‖ = 1.3000 = a` | true, unstated | R01 |
| `planarCurl` vs `TauCeti.Green.curl` | differentiable `u` | equality proved in scratch at the pins | same object | R02 |


Downstream use: Kutta–Joukowski (3.4), 9 clauses: open `Ω` ⊇ exterior of a disc → Mathlib; `W` holomorphic → Mathlib; limit `A` → Mathlib `cobounded`; closed piecewise-`C¹` `γ` → `TauCeti.IsPiecewiseC1On`; winds once → `TauCeti.Contour.windingNumber`; streamline → Conventions; circulation → interval integral, Conventions; Bernoulli force → `bernoulliPressure`, `pressureForce`; conclusion → 3.1, 3.3, `TauCeti.Contour.Cycle.homologyCauchyTheorem`.

Downstream use: lift on a Joukowski aerofoil (4.3), 7 clauses: circle and centre → `aerofoilCentre`; enclosure of `−c` → hypothesis; cylinder flow → 2.2; Kutta circulation → 4.2; `J`, `J′` → 4.1; aerofoil a simple curve and `W/J′` a flow outside it → no provider (R01); force → Conventions, 3.3.
- Source locators checked against the text: 21 (Dunkel 8, Solà-Morales 10, Tong 2 read; Milne-Thomson 1 not read).
- Library declarations opened at the pin: 17 Mathlib names and 11 Tau Ceti names of the supplier contracts all exist under the cited names; `TauCeti.IsPiecewiseC1On` (`Analysis/Calculus/ContDiff/PiecewiseC1On.lean`), `TauCeti.Contour.isExactOn_of_forall_closed_integral_eq_zero` (`Analysis/Contour/Primitive.lean`), `TauCeti.Contour.Cycle.homologyCauchyTheorem` (`Analysis/Contour/Cycle/HomologyCauchy.lean`), `TauCeti.Contour.windingNumber`, `TauCeti.Green.curl` read in full.
- Cross-roadmap citations resolved: IncompressibleFluids §1.1 (definitions identical to main's, with the same `variable` line) and §6.1 (Kelvin's circulation theorem), both on main.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning; the 13 theorems were each tried with `rfl` and `simp` on a scratch copy and none closed; elaborated types compared with the README statements, no binder lost.
- Pull-request text read against the head: counts (13 theorems, 12 definitions), imports, sources and boundaries agree; no correction.

Overlap check: read GravitationalLensing, PlanarDeformingSwimmers, IncompressibleFlows (open), IncompressibleFluids, StokesReciprocity, ContourIntegration (main); shared: weak divergence and solenoidal fields — owner IncompressibleFluids §1.1 (cited); plane scalar vorticity — owners Tau Ceti `TauCeti.Green.curl` and IncompressibleFluids §6.1 (R02); nothing else shared.

Source independence: 11 passages compared with 3 sources, none shared; largest share sola-morales-complex-methods, 10 of 21 locators; contents compared with sola-morales-complex-methods (23 unsectioned slides): independent — Layer 2 takes slides 9 and 13 ahead of 10–12, and the order of the layers is forced by the *Needs* lines of 3.4 (3.1, 3.3) and 4.3 (2.2, 3.3, 4.1, 4.2). Milne-Thomson 1940 not read.

Research link: none found. The headline targets are the classical theorems of Blasius, Kutta–Joukowski and Milne-Thomson (1940), as stated in the README's sources (course notes of Dunkel 2015, Solà-Morales, Tong); the README names no later research that uses them. Rests on the README and the three texts read.

## Not verifiable

- Milne-Thomson, Hydrodynamical images (1940): paywalled; cited for attribution without a locator, so no statement rests on it. The circle theorem was checked by computation and against Problem 8.4 of the slides.
- The outside formalisations named under "Prior formalization" (five repositories at given commits) were not opened; nothing in the roadmap depends on them.

## Source issues

- **Misprint** in sola-morales-complex-methods at slide 15: the source says the Joukowski map sends the exterior of the circle to the exterior of the segment from −2A to A; it should be the segment from −2A to 2A; affects nothing.
- **Misprint** in sola-morales-complex-methods at slide 9, Problem 8.4: the source spells the name of the circle theorem's author with a "p"; it should be Milne-Thomson; affects nothing.
- **Error** in sola-morales-complex-methods at slide 6: the source says the speed of the potential vortex decreases linearly with the distance to the origin; it should be inversely proportional to the distance, as its own velocity formula shows; affects nothing.
- **Misprint** in sola-morales-complex-methods at slide 16: the source gives the lift magnitude on the Joukowski profile without the density; it should carry the factor ρ, as Kutta–Joukowski on slide 11 does; affects nothing.
- **Misprint** in dunkel-18354-ch20 at eq. (495), p. 95: the source writes the radius of the shifted circle with the letter a; it should be R + λ, as in eqs. (496)–(498); affects nothing.

## For the human reviewers

- Scope: the three sources carrying locators are course notes and slides (dunkel-18354-ch20, sola-morales-complex-methods, tong-fluids), not refereed texts; the one published source (Milne-Thomson 1940) carries no locator. The subject is classical textbook hydrodynamics; the README names no research consumer.
- Licence: the README (scope section, "Prior formalization") says the formula of `cylinderVelocity` at `ζ₀ = 0` is `JoukowskiBranch.circleVelocity` of facebookresearch/atlas-lean, `PhyslibExt/FluidDynamics/IdealAirfoilModels.lean`; I did not open that repository or its licence.
- Licence: tong-fluids was read from the author's own domain (davidtong.org), reached by redirect from the Cambridge page the README cites; I vouched for it as an author's page.
