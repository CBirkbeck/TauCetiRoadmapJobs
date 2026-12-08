# Review of ScalarDiffractionAndFourierOptics (pull request #4783 at 4dc7f59)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the Check of 2.4 says the representation cannot hold for the plane wave `e^(ik⟪v, x⟫)`, which is false at `k = 0` (the constant `1` is its own Poisson integral) and contradicts the Check of 2.2. Every theorem, route, Check and worked example was otherwise recomputed and found correct, and `Suggested.lean` elaborates with `sorry` as its only warning. There are no small corrections and three format notes. Three points are left to the human reviewers: the source cited most (the Stamnes lecture notes) and the Bempp page could not be read from a legal place, and the sources are lecture notes, an arXiv tutorial and a software handbook.

## R01 (P2) — The Check of 2.4 asserts that the representation cannot hold for the plane wave; at `k = 0` it does hold

A reader takes from this Check that the radiation hypothesis is what separates the functions the formula represents from those it does not, and at `k = 0` that is wrong: the plane wave is the constant `u ≡ 1`, `K_0 = P` is the Poisson kernel, `y ↦ P(x, y) · 1` is integrable with integral `1` (`TauCeti.integral_halfSpacePoissonKernel`), so both conclusions of 2.4 hold for it although it is not radiating. The Check of 2.2 says exactly this ("For `k = 0`, `K_0 = P` is integrable and `RS_0 1 = 1`"), so the two Checks contradict each other. The sentence is in the Check of 2.4 (README lines 223–225): "its trace `1` is not integrable, so the representation cannot hold for it". The reason given is also not the operative one for `k ≠ 0`: the theorem claims integrability of `K_k(x, ·) u`, not of the trace, and what fails is that `|K_k(x, y)| ~ z|k|/(2π‖y‖²)` is not integrable on the plane (the computation of the Check of 2.2), so the Bochner integral is `0 ≠ u(x)`.

Smallest change: restrict the sentence to `k ≠ 0` and give that reason, for instance "for `k ≠ 0`, `K_k(x, ·)` is not integrable against its trace `1` (Check of 2.2), so the conclusion fails and the hypothesis excludes it; at `k = 0` the conclusion holds for `u ≡ 1`, so radiation is sufficient, not necessary".

## N01 — Three `*Needs:*` lines omit sections their statements or routes use

2.4 is stated with the radiation condition of 2.3 and its route quotes "the computation of 2.3", but its `*Needs:*` line lists only 1.1 and 1.2; 3.1, 3.2, 4.1 and 4.2 are stated with the kernel and integral of 2.1 without listing it; Step 0 of 3.1 uses a change of variables on `(0, ∞)` that no listed declaration provides. Adding the items would let an implementer read the build order from the lines alone.

## N02 — The README names no consumer

There is no sentence saying which roadmap or theorem will use these results, so the statements the roadmap exists for had to be taken from the Summary's headlines (2.4 and 4.3 were used for the downstream-use check). One sentence naming the intended use would settle it.

## N03 — 1.1, 2.2 and 2.3 carry no source locator

They are proved in full in the README, so nothing is unsupported; a textbook locator for each (the fundamental solution of the Helmholtz operator, the gradient form of the radiation condition) would let a reader compare conventions.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `helmholtzKernel_helmholtz` | `n = 3` normalisation; `k = 0`; radial Laplacian | `3·1·(4π/3) = 4π`, so `N = 1/(4π‖x‖)`; `(r f)″ = −k² r f` with `r f = e^(ikr)/(4π)`; `k = 0` gives harmonic `N` | true | none |
| 1.2 `helmholtz_kirchhoff` | sign of the limit; `k = 0, u ≡ 1`; unit ball with plane wave; `Ω = ∅`; `σ = 0` | `r² f′(r) → −1/(4π)`, shell term `→ −u(x)`; Gauss `∫ ∂_ν N = −1`; ball: `e^(ik)(cos k − sin k/k) − (ik − 1)e^(ik) sin k/k = 1`; `σ = 0` forces `Ω = ∅` | true | none |
| Conventions: `K_k = −2 ∂_v Φ_k` and `K_k = z(1 − ikR)e^(ikR)/(2πR³)` | pinned kernel body at `n = 3` | `2z · (3 · 4π/3)⁻¹ R⁻³ = z/(2πR³)`; `∂_v Φ_k(w) = −⟪v,w⟫(1 − ikr)e^(ikr)/(4πr³)` | agree | none |
| 2.1 `rayleighSommerfeld_helmholtz` | bounds on the ball of radius `z₀/2` | `R ≥ z₀/2`, `z ≤ 2z₀`; derivatives of `z h(R)` bounded uniformly in `y` | true | none |
| 2.2 `tendsto_rayleighSommerfeld` | `f′`, both bounds, disc integral; `g ≡ 1`, `k ≠ 0` and `k = 0` | `f′(R) = k² R e^(ikR)`; `∫_{‖w‖≤1} dw/‖w‖ = 2π` gives `C z k²/2`; outer part `z(2 + |k|)‖g‖₁/(2π)`; `g ≡ 1`: non-integrable for `k ≠ 0`, `RS_0 1 = 1` | true | none |
| 2.3 `IsRadiating`, `isRadiating_rayleighSommerfeld` | `ρ < 0` (then `g = 0`); the three gradient terms | `‖x‖/2 ≤ R ≤ 2‖x‖`; `‖x‖|K| ≤ (1 + |k|)/π`; `h′ − ikh = (−3s⁻⁴ + 2ik s⁻³)e^(iks)/(2π)`; all three terms `O(1/‖x‖²)` | true | none |
| 2.4 `eq_rayleighSommerfeld_of_isRadiating` | bottom-face kernel; face area; point source below the plane, `k = 2`, `x = v`, `x₀ = −v/2`; plane wave at `k = 0` and `k ≠ 0` | `∂_{y₃}G = 2(z − δ)(1 − ikR)e^(ikR)/(4πR³)`; area `≤ 12L²`; quadrature `−0.0525207 + 0.0074866 i` vs `Φ = −0.0525207 + 0.0074866 i`; `k = 0`: `RS_0 1 = 1 = u` | theorem true; its Check false at `k = 0` | R01 |
| 3.1 `rsKernel_eq_integral` | `k = 0`; `k = 2, z = 1, w = 0`; `k = 2, z = 0.7, ‖w‖ = 0.9`; `k = −2`; Step 0 derivatives; Step 1 constant | `k = 0`: Poisson kernel `z/(2πR³)`; `0.2232065 + 0.2771828 i` both sides; `0.0810629 + 0.1686873 i` both sides; `k = −2`: `0.4774648` vs `0.2232 − 0.2772 i`; `(z/(8π^(3/2)))·√π·(8/R³)·(1 + mR)/2 = z(1 + mR)/(2πR³)` | true; the Check for `k < 0` true | none |
| 3.2 `rayleighSommerfeld_eq_angularSpectrum` | Fubini bound; sign of the phase in `𝓕` | integrand modulus `|g(y)| e^(−z Re …)`, integrable by the bound of 3.1; inner integral is Mathlib's `𝓕g(ξ)` | true | none |
| 4.1 `norm_rayleighSommerfeld_sub_fresnel_le` | `k = 0`; `ρ < 0`; axis, `k = 3, a = 1, z = 10` | `φ − R ≤ d⁴/(8z³)`; exact `−0.14407366 − 0.03876815 i`; Fresnel term within `0.0049767`; bound `0.00655625` | true | none |
| 4.2 `norm_rayleighSommerfeld_sub_farField_le` | `ρ = 0`; same axial instance | `(8rρ + 4ρ²)/r³ ≤ 10ρ/r²` for `ρ ≤ r/2`; Fraunhofer term within `0.016167`; bound `47/200 = 0.235` | true | none |
| 4.3 `airyAmplitude`, `norm_rayleighSommerfeld_disc_sub_airy_le` | `a = 0`; `a = 1.3, q = 2.1`; first zero of `J₁`; series derivative | `a = 0`: both sides `0`; `2π∫₀^a J₀(qr) r dr = 1.68147795 = πa²·2J₁(qa)/(qa)`; `J₁(3.8317) > 0 > J₁(3.8318)`; `(2m + 2)/(2^(2m+1) m!(m+1)!) = 1/(2^(2m) m!²)` | true | none |
| Layer 2 example: disc on the axis | quadrature at `k = 3, a = 1, z = 10` | closed form `−0.1440736575 − 0.0387681516 i`; Simpson quadrature of the kernel gives the same ten digits | true | none |
| One-tactic probe of the 11 theorems | `rfl`, `simp`, `infer_instance` on a probe copy of the file | all 11 still need `sorry` | no padding | none |

- Source locators checked against the text: 6, all in Mansuripur2020 (§4 Eq. (22), line 185; §5 Eq. (25), line 239; Appendix E, lines 1644–1693; (J1)–(J5), lines 2068–2096; (J3), line 2084); all support the formulas they are cited for (real `k₀`, no hypotheses, as the README says).
- Library declarations opened at the pins: 20 of Mathlib and 7 of Tau Ceti named in the supplier contracts, each present under the stated name and file; the bodies of `TauCeti.newtonianKernel`, `TauCeti.halfSpacePoissonKernel`, `Complex.besselJ` and the statement of `TauCeti.tendsto_halfSpacePoissonIntegral` read and compared with the README. No declaration about the Helmholtz equation in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 4 (SpecialFunctionsMotionGroupsBessel 5.3 `fourier_radial`, signature as quoted, `n = 2` gives `2π∫ φ J₀ r dr`; GeometricMeasureTheory 6.2; SpecialFunctionsBessel 1.5; BoundaryIntegralEquationsAndBoundaryElements, Helmholtz left out).
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pins: 11 `sorry` warnings, nothing else. `#check @name` for all 17 declarations compared with the README statements: no binder lost, same generality.
- Downstream use: 2.4 (representation), 6 clauses: half-space and unit normal → Tau Ceti `halfSpacePoissonKernel` carrier; plane with Lebesgue measure → Mathlib; `C²`, continuity, Laplacian → Mathlib; radiating → 2.3; kernel and integral → 2.1; integrability → stated in the conclusion.
- Downstream use: 4.3 (Airy pattern), 5 clauses: indicator of the disc on the plane → Mathlib; `Λ` → 4.3 with `Complex.besselJ`; field → 2.1; `θ`, `r ≥ 2a` → hypotheses; bound → 4.2 with SpecialFunctionsMotionGroupsBessel 5.3.
- Overlap check: read NewtonianPotentialAndKelvinTransform, HalfSpaceElasticityAndHertzContact, SpecialFunctionsAiry, DiracScatteringAndNonlinearFourierTransform, QuaternionicAnalysis; nothing shared. A search of all open and main roadmaps for the Rayleigh–Sommerfeld integral, the angular spectrum, the Helmholtz–Kirchhoff formula, the radiation condition and the Fraunhofer field found no other owner; SpecialFunctionsSpheroidal only separates the Helmholtz equation in spheroidal coordinates.

Source independence: 7 passages compared with 1 source (Mansuripur2020), none shared; largest share StamnesPHYS261, 8 of 13 target citations, its text and table of contents could not be read; contents compared with Mansuripur2020 (§§3–5, Appendix J): independent, the order Layer 1 → Layer 2 is forced by the `*Needs:*` lines of 2.1 and 2.4, and Layer 2's boundary values, radiation and Layer 4's bounds have no counterpart there.

Research link: none found to current research. The headline targets are the classical Kirchhoff, Rayleigh–Sommerfeld and Weyl formulas as surveyed in Mansuripur 2020, §§4–5 and Appendix J (source read); the README names no research result that uses them. Flagged to the human reviewers.

## Not verifiable

- Stamnes, PHYS 261 notes, (0.1.6)–(0.1.21) and (0.2.1)–(0.2.19): the only copy named is on a university page under another user's directory, which the sources service does not classify; not read. This leaves the locators of 2.1, 4.1, 4.2 and 4.3 unchecked (their mathematics was recomputed), and one of the two or three locators of 1.2, 2.4, 3.1, 3.2.
- Bempp handbook, Green's representation theorem (cited for 1.2): host not classified by the sources service; not read.
- The "Prior formalization" paragraph: the declarations of google-deepmind/formal-papers, formal-papers-2020 and westurner/sustainablefactory named there are outside the pins and were not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** The three sources are lecture notes (Stamnes, 2005), an arXiv tutorial (Mansuripur, arXiv:2009.06706v1) and a software handbook page (Bempp); no refereed text is cited, and the README names no later theory that uses the results.
- **Licence.** The Stamnes notes are cited from a URL under another person's directory on a university host; whether that is a legal place to read them was not settled. The licence of the Bempp handbook page was not read.
- **Not tested.** StamnesPHYS261 has the largest share of locators (8 of 13); its text and table of contents were not read, so wording and arrangement were not compared with it. By the README's own locators, 4.1–4.3 follow its §0.2.1–0.2.4 in order.
- **Licence.** The README credits three outside Lean libraries (two named as Apache-2.0, one with no licence named in the README) and says its definitions differ; `Suggested.lean` was not compared with them.
