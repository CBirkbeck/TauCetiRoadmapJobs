# Review of TimeFrequencyAnalysis (pull request #10555 at 78c908a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 618 changed lines since `da77a0f`. Possibly out of scope: the necessity half of §9.5 (surface-order defect on balls forces a finite first moment) is stated by no refereed source read; a maintainer has already ruled the pull request in scope. Accepted, with no finding: every statement of Layers 6–9 and each of the 21 new Lean declarations was recomputed (signs, normalisations, degenerate cases), 19 source locators were read at the text, and the two supplier sections cited were opened. There are four small corrections, none blocking, and one question of scope for the human reviewers.

## C01 — The description does not say that the change adds suppliers

A reader of the description learns of four layers and that "the only roadmap touched is TimeFrequencyAnalysis", but not that the roadmap now depends on roadmaps it did not use before. The head adds SpecialFunctionsAffineHeisenbergGroups §§3.1 and 3.4 to the `*Needs:*` lines of §§7.1–7.2, and names GeometricMeasureTheory (Convention 7, the whole-space perimeter) and ThetaKernelsForUnitaryDualPairs §3.45 (the finite-dimensional Fock model) in the supplier contracts (README lines 1112–1132). All three are on `main`. One sentence would do: "New suppliers: SpecialFunctionsAffineHeisenbergGroups §§3.1, 3.4, GeometricMeasureTheory Convention 7, and ThetaKernelsForUnitaryDualPairs §3.45 as owner of the Fock model."

## C02 — `HilbertBasis.stft` (§7.4, line 751, and the supplier contract, line 1121) is a name I could find nowhere

An implementer of §7.4 is told to "use `HilbertBasis.stft` for two Hermite bases" and has nothing to open. The name is not declared in the pinned Tau Ceti, nor in the STFT and Hilbert-basis modules of the later Tau Ceti commit of 27 December that the checkout holds (its `Analysis/Fourier/STFT/Basic.lean` has `stft` for vectors only), nor in any roadmap. If a later library commit has it, say in which module; otherwise describe it in prose as a proposed construction (the two-index basis `V_{e_n} f_m` of `K` built from two Hilbert bases, by §1.3) and add it to the route of §7.4.

## C03 — Layer 7 cites Fock-model declarations that the pinned Tau Ceti does not have, and the README does not say so

§7.1 (lines 656–673) and the supplier contract (lines 1116–1119) cite `Fock.bargmannSpace`, `Fock.bargmannTransform`, `Fock.coeFn_schroedingerRep`, `Fock.BargmannSpace.evalCLM`, `inner_schroedingerRep_schroedingerEquiv_symm` and `denseRange_bargmannL2` as Tau Ceti declarations. None is at the roadmap's pin; I found each in `Analysis/HeisenbergModel/Fock/` at the later library commit of 27 December (`EntireHilbertSpace.lean`, `SegalBargmann.lean`, `Schroedinger.lean`, `Completion.lean`). The docstring of `Suggested.lean` says the pin predates the Segal–Bargmann equivalence, and Layer 1 of the README says the same of the STFT module; §7.1 says nothing, so a reader who searches the pin finds none of the six names. Add the sentence Layer 1 has, with the module path.

## C04 — `abs_ncard_sub_volume_le` is a statement about an arbitrary summable family, not about the concentration operator

The Lean statement for §9.1 quantifies over a bare `r : ι → ℝ` with values in `[0,1]` and sum `v`, and mentions none of the roadmap's objects, so as an acceptance test it does not check that the count is that of the eigenvalues of §4.5. It is true as written (for `A = Σ_{r>t}(1−r)` and `B = Σ_{r≤t} r` one has `|A − B| ≤ A + B ≤ Σ r(1−r)/min(t,1−t)`), and it is the scalar core of the argument. Either state it for the operator, with the hypotheses `accumulated_error` already uses (`IsLocalization g g (Ω.indicator 1) T`, a Hilbert basis `b` with `T (b j) = r j • b j`, `v = (volume Ω).toReal`, and `leakage g Ω` on the right), or say in its docstring that it is the scalar lemma behind §9.1.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.1 kernel `K_g(z,w) = e(−y·(ω−η)) V_g g(z−w)/c`; `stft_projection` | `z = w`; covariance §1.2 with `(a,b) = (y,η)`; `g = 0` | `K_g(z,z) = ‖g‖²/c = 1`; `A_g A_g* F(z) = ∫⟪π(z)g,π(w)g⟫F(w)dw` from §1.4 with `k = π(z)g`; `g = 0`: Lean kernel `0/0 = 0`, theorem assumes `g ≠ 0` | holds | none |
| 6.2 `symplecticFourier_mul_stft_conj_stft` (sample) | `z = 0`; `k ↦ ik`; commutation `π(w)π(z) = e(−σ(z,w))π(z)π(w)` | left at 0: `⟪h,f⟫⟪g,k⟫` by Moyal; right: `A(f,h)(0)·conj A(g,k)(0)`, same; both sides × `i` under `k ↦ ik`; centring phases `e(±x·ω/2)` cancel | holds | none |
| 6.3 `ambiguity_self_eq_iff`, `norm_stft_eq_ae_iff`, `phaseRetrieval_of_dense` | `f = 0`; `g = 0`; `g = u = 𝟙_[0,1]`, `v = 𝟙_[3,4]` | `f = 0`: `‖h‖² = A(h,h)(0) = 0`; `g = 0`: `U_g = ∅`, both sides true; `V_g u` lives on `x ∈ (−1,1)`, `V_g v` on `(2,4)`, so `|V_g(u±v)|` agree everywhere, `u+v ≠ c(u−v)` | holds; negative control valid | none |
| 7.1 `gaussianBargmann`, `gaussianBargmann_isometry` | `f = γ`; Jacobian of `ζ = √π(x−iω)`; `D` against the library action `ϱ(s+it)φ(u) = e^{−is·t}e^{−2iu·t}φ(u+s)` | `U V_γ γ = 1`; `dζ = π^d dx dω`, so norm `= ‖f‖²`; `D e(−xω/2)π(x,ω) D⁻¹ = ϱ(√π x + i√π ω)`; `Dγ = (2/π)^{d/4}e^{−u²}`, norm 1 | holds | none |
| 7.2 `P_mn`; `stft_twoPiHermiteFunctionLp` (sample) | `(m,n) = (1,0),(0,1),(1,1)`; direct Gaussian integral for `V_γ h₁`; library `E_mn` | `V_γ h₁ = ζ e^{−πixω−|ζ|²/2}`; `P_01 = −conj ζ` via `π(z)⁻¹ = e(−xω)π(−z)`; `∫|P_11|²e^{−|ζ|²}/π = 1−2+2 = 1`; `α = (−X+iY)/√2 = ζ` at `X = −√(2π)x`, `Y = −√(2π)ω`; `W(h₁,h₁)(0) = −2` | holds | none |
| 7.3 `gaussian_toeplitz` | constant mask 1 | unimodular prefactors cancel; weak formula of §4.1 becomes `∫ a G_f conj(G_k) e^{−|ζ|²}/π`; mask 1 gives `⟪k,f⟫` | holds | none |
| 7.4 true and full polyanalytic spaces (sample) | `N = 0, 1, 2`; `P_01` | `F₀ = 0`, `F₁` = Bargmann space; `deg_{conj ζ} P_mn = n` in both cases; `⟪conj ζ, ζ^k⟫ = 0` | holds | none |
| 8.1 `radialEigenvalue`, `radial_hermite` | `a = 1`; `a = e^{−st}`; `d = 1` | `λ_n = 1`; `λ_n = (1+s)^{−(n+d)}`; sum of `Gamma(αⱼ+1)` is `Gamma(n+d)`; `π|z|² = |ζ|²` | holds | none |
| 8.2 `disk_hermite` | `n = 0`; `R = 0`; trace; annulus `πr² > 1` | `1 − e^{−s}`; empty set and `P(n+1,0) = 0`; `Σ = s^d/d! = |B_R|`; `λ₁ − λ₀ = s_r e^{−s_r} − s_R e^{−s_R} > 0`; library `regularizedGamma` is the lower one | holds | none |
| 8.3 ellipses | `U π(z) U⁻¹` computed; `b = 0`; `det S` | `= e(−b(x/a)²/2) π(x/a, aω + bx/a)`; `det S = 1`; shape matrix `S⁻ᵀS⁻¹` is a triangular (Cholesky) factorisation | holds | none |
| 8.4 `eq_disk_of_hermite_eigenvector` | slit disk; annulus; series of `F` at infinity; sign of `Re z/(z−w₀)` | slit disk: same operator, not regular open; annulus: exterior disconnected; `F(w) = −Σ w^{−k}∫z^kρ = 0`; `Re = (|z|² − Re z·conj w₀)/|z−w₀|² > 0` for `|z| ≥ |w₀|`, `z ≠ w₀` | holds | none |
| 9.1 `abs_ncard_sub_volume_le` | threshold at an eigenvalue; `A`, `B` as in C04 | `|A − B| ≤ D/min(t,1−t)`; agrees with the cited `max{1/δ, 1/(1−δ)}` | holds | C04 |
| 9.2 `leakage`, `tendsto_leakage_div` (sample) | `d = 0`; scaling `Ω ↦ RΩ` | `D(RΩ) = R^{2d}∫κ(u)|Ω ∖ (Ω − u/R)|du`, and `|Ω∖(Ω−h)| = |Ω△(Ω+h)|/2`; dominated by `2vκ`; `d = 0`: `D = 0` | holds | none |
| 9.3 `two_mul_leakage_le` (sample) | Gaussian; `g = 𝟙_[0,1]` | `κ = e^{−π|u|²}`; `κ(x,ω) = sin²(πω(1−|x|))/(πω)²`, `∫|ω|κ dω` diverges logarithmically; bound at `R = 1` from `|Ω△(Ω+h)| ≤ |h|P(Ω)` | holds | none |
| 9.4 `accumulated`, `accumulated_error` | `v = 0`; `0 < v < 1`; `d = 0`, `Ω` the point | `err = N + v − 2Σ_J λ = N − v + 2Σ_{∉J}λ`; chain `Σ_{∉J}λ² ≤ aΣ_{∉J}λ ≤ aΣ_J(1−λ) ≤ Σ_Jλ(1−λ)`; `err ≥ 1−v`; point: `1+1−2 = 0` | holds | none |
| 9.5 `integrable_iff_leakage_ball_le` (sample) | chord slicing at `s = |h|/2 ≤ 1/2`; Gaussian; interval window | `|B₁∖(B₁+h)| ≥ ωₙ₋₁(3/4)^{(n−1)/2}|h|`; `D/R^{n−1} ≥ cₙ∫_{|u|≤R}|u|κ`; converse `2D ≤ R^{n−1}P(B₁)M₁`; `err ≤ 1 + 2D ≤ 3·max(D, R^{n−1})` for `R ≥ 1` | holds | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | SpecialFunctionsAffineHeisenbergGroups §3.4 | yes, on main | yes: one-variable Fock space, Bargmann isometry with `B h_n` the monomial, intertwining | the `d`-dimensional model is taken from the Tau Ceti declarations of C03 |
| 7.2 | SpecialFunctionsAffineHeisenbergGroups §3.1 | yes, on main | yes: closed form of `hermiteMatrixElement` in both index ranges | Laguerre normalisation as the README says |

- Source locators checked against the text: 19 (Bartusel 3, On accumulated spectrograms 7, Finite ensembles 4, Abreu 1, Dewage–Ólafsson 2, Abreu–Dörfler 3, Acuña Valverde 4, Abreu–Pereira–Romero 5, some shared between sections); all at the page and number the README gives.
- Library declarations opened at the pin: `hermiteMatrixElement` and `hermiteMatrixElement_eq_integral` (`RepresentationTheory/Heisenberg/Schroedinger/Hermite/MatrixElement.lean`), `twoPiHermiteFunction` (`Analysis/SpecialFunctions/Hermite/Function/Fourier/Basic.lean`), `regularizedGamma`, `regularizedGamma_natCast` (`Analysis/SpecialFunctions/IncompleteGamma/Basic.lean`), `cauchyTransform` (`Analysis/Complex/Pompeiu/Basic.lean`), `lintegral_enorm_comp_add_sub_le_mul_totalVariationOn` (`Analysis/BoundedVariation/Translation.lean`), Mathlib `RKHS.eval`, `RKHS.kerFun`, `RKHS.kernel` (`Analysis/InnerProductSpace/Reproducing.lean`); 15 further cited names found by declaration at the pin.
- Cross-roadmap citations resolved: 5 (SpecialFunctionsAffineHeisenbergGroups §§3.1, 3.4; ThetaKernelsForUnitaryDualPairs §3.45; GeometricMeasureTheory Convention 7; QuantumHarmonicAnalysis scope), all on main.
- Automatic checks at this head: all passed. Dependency check rerun: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against da77a0fec961`.
- Elaboration of `Suggested.lean`: exit 0, 38 `sorry` warnings and nothing else. `#check @name` on the 21 new declarations: every instance binder of `E` present, no lost section variable. One-tactic probe on a scratch copy: none of the 38 statements closes.
- Record: 5 layers at the merge base, all kept with their titles; 27 fingerprint changes, all from the overview, `editorial` is right (Layers 1–5 are textually unchanged). `core = true` present.
- Downstream use: `phaseRetrieval_of_dense`, 3 clauses: window with dense non-zero set of `A(g,g)` → §2.1; a.e. equal magnitudes → §1.2; phase orbit → §6.3. `eq_disk_of_hermite_eigenvector`, 4 clauses: region hypotheses → Mathlib topology; indicator localisation → §4.1/§4.5; Hermite vector → Tau Ceti `twoPiHermiteFunctionLp`; disk → §8.2. `integrable_iff_leakage_ball_le`, 3 clauses: first moment → §9.3; leakage → §9.2 (`leakage`); Euclidean ball → Conventions.
- Filed text: none found.

Overlap check: read QuantumHarmonicAnalysis, QuantumHarmonicOscillator, SemiclassicalAnalysis (main), SegalBargmannSpaceAndCoherentStates and FractionalFourierTransform (open); nothing shared: QuantumHarmonicAnalysis leaves single-pair localization to this roadmap and spectral asymptotics outside, SegalBargmannSpaceAndCoherentStates leaves Toeplitz operators outside, FractionalFourierTransform owns rotations (§8.3 uses chirps and dilations only). The other open pull request that changes this roadmap (#6810) merges cleanly with this head.

Source independence: 14 passages compared with 8 sources (changed passages only), none shared; largest share On accumulated spectrograms, 6 of 21 new locators; contents compared with it (range of the STFT, Toeplitz operators, BV and eigenvalue estimates, accumulated spectrogram): independent, Layers 6–8 have no counterpart there and Layer 9 draws on three sources. Daubechies could not be read.

Research link: STFT phase retrieval through the ambiguity function (Bartusel 2023), spectral asymptotics of time-frequency localization and accumulated spectrograms (Abreu–Gröchenig–Romero 2016; Abreu–Pereira–Romero 2017), the inverse problem for localization domains (Abreu–Dörfler 2012), and Daubechies' 1988 disk spectra; from the README's sources as read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for one clause: the necessity half of §9.5 and of `integrable_iff_leakage_ball_le` is stated by no refereed source read; the README derives it from Acuña Valverde (2.6) (Bull. LMS 52, 2020, by DOI). The rest is harmonic analysis stated in Abreu–Gröchenig–Romero (Trans. AMS 368, 2016; J. Stat. Phys. 174, 2019), Abreu–Pereira–Romero and Abreu–Dörfler (Inverse Problems 33, 2017; 28, 2012), venues from arXiv records. No cited author is the pull request's author. A maintainer has ruled the pull request in scope.

## Not verifiable

- Daubechies, §§IV.A–B and V.B with pp. 608–612 (cited in §§8.2–8.3): the sources service found no legal copy it could read; the formulas of §§8.2–8.3 were checked by computation and against Dewage–Ólafsson, Corollary 2.15, not against her text.
- The venues of Bartusel, Abreu (polyanalytic) and Dewage–Ólafsson: their arXiv records give no journal reference, and I read no publisher page.
- Whether a Tau Ceti commit later than 27 December declares `HilbertBasis.stft` (C02).

## Source issues

- **Misprint** in Abreu–Gröchenig–Romero, *On accumulated spectrograms* (arXiv v2) at (11), p. 8: the source says the reproducing kernel is `V_g g(z−z′)` times a phase in `ξ·x′` alone; it should be the phase `e(−x′·(ξ−ξ′))`, so that the kernel is 1 on the diagonal; affects nothing.
- **Error** in Abreu–Pereira–Romero, *Sharp rates of convergence for accumulated spectrograms* (arXiv v1) at Theorem 1.6, p. 6, and Proposition 3.2: the source says the two-sided rate `R^{2d−1}` holds for every unit window in `L²` and every `R > 0`; it should assume the first-moment condition for the upper bound and `R` bounded below, since the defect is at most `|B_R|`; affects a stated result.
- **Gap** in Abreu–Dörfler, *An inverse problem for localization operators* (arXiv v2) at Theorem 1, p. 3: the source says a simply connected domain with one Hermite eigenfunction is a centred disk; it should say so up to a null set or under a regularity hypothesis, a slit disk being a counterexample to set equality; affects a stated result.

## For the human reviewers

- Scope: §9.5 states an equivalence whose necessity direction (defect of order `R^{2d−1}` on balls implies a finite first moment of `|V_g g|²`) I found in no refereed source; the README proves it in a paragraph from a published overlap formula. A maintainer has ruled the pull request in scope.
- Not tested: Daubechies' article (two locators, §§8.2–8.3) could not be read, so wording and locators were not compared with it.
