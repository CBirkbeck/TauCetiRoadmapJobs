# Review of GeometricCalculusOfVariationsDictionary (pull request #8626 at 70ef20c)
**Verdict:** accepted

**Summary.** Accepted: every sampled locator matches its source. The eight `Suggested.lean` theorems are true as stated, their degenerate cases included, and none closes in one tactic. The two sections the pull request adds to GeometricCurrents (§G4l constancy modulo p, §G4m small fillings modulo p) are correct and placed by the rule. There are two small corrections: the codomain of the Lavrentiev gap, and an attribution in 3.3. There are three format notes and one question to the author. The only item left for a human is a fact about the generated merge-order paragraph.

## C01 — The Lavrentiev gap of 5.6 is a difference of two values in [0, ∞] with no stated codomain, and the natural formal reading truncates it at 0

ℒ(w, B) = ℱ̄(w, B) − ℱ(w, B) (5.6, line 1218) subtracts two energies that the Conventions and 5.1 and 5.5 place in [0, ∞]. `Suggested.lean` types both as `ℝ≥0∞`, so an implementer who writes ℒ there gets truncated subtraction: ℒ ≥ 0 for every integrand. "No Lavrentiev gap" (ℒ = 0) then means only ℱ̄ ≤ ℱ. That reading makes the third Check of 5.6 false: for F(z) = 2z⁴ − 2z² + 1 the sawtooth sequence gives ℱ̄(0, B) ≤ 1/2 < 1 = ℱ(0, B), and the README concludes ℒ(0, B) < 0. The two readings agree for convex F, which is De Filippis–Mingione's setting. A clause in 5.6 would fix the meaning: "ℒ takes values in (−∞, ∞], the difference being taken in the extended reals."

## C02 — In 3.3, Marques–Neves 2018 is said to write the base of the double cover as the cycle space, but there Z_n(M; ℤ₂) already means the boundaries

3.3 (lines 805–807) says that Zhou2020 §5 and MarquesNeves2018 §5 both write the base as Z_n(M; ℤ/2), "which 3.4 compares with B_n(M; ℤ/2)". This is true of Zhou2020, whose notation section defines Z_k(M, ℤ₂) as the mod 2 cycles. It is not true of MarquesNeves2018, whose introduction (MarquesNeves2018 line 115) defines Z_n(M; ℤ₂) as the chains T = ∂U, which is B_n(M; ℤ/2) itself. A reader of 3.4 would expect a comparison that MN2018 does not need. A smaller change to the parenthesis would do: "Zhou2020 writes the base as the cycle space Z_n(M; ℤ/2), which 3.4 compares with B_n(M; ℤ/2); MarquesNeves2018 defines Z_n(M; ℤ₂) as B_n(M; ℤ/2)".

## N01 — The References of GeometricCurrents gain no entries for the three sources that the new §§G4l–G4m cite

De Pauw–Hardt 2014 (Theorem 7.6), De Lellis–Hirsch–Marchese–Spolaor–Stuvard 2026 (§12.4) and Almgren 1962 (Theorem 2.4) are cited inline in §§G4l–G4m, but none of them is in that roadmap's `## References`, which lists the other works it cites inline (White, Marchese–Stuvard, Marques–Neves 2017).

## N02 — "Double-well potential" names a narrower class in 4.3 than in AllenCahnPhaseTransitions §1.1

4.3 (line 997) defines a double-well potential as Guaraco's C³ class with exactly three critical points. AllenCahnPhaseTransitions §1.1 (`IsDoubleWell`) gives the same name to every C² function W ≥ 0 that vanishes exactly at ±1 with W″(±1) > 0. 4.3 states the relation, but a qualified name ("Guaraco double-well potential") would keep one meaning per term across the two roadmaps.

## N03 — The docstring of `altCaffarelli_halfSpace_stationary_iff` speaks of ℝⁿ, n ≥ 1, while the Lean `n` is one less

The statement lives on `EuclideanSpace ℝ (Fin (n + 1))` with `n : ℕ` unrestricted, so "ℝⁿ, n ≥ 1" in the docstring (line 261) refers to a different `n` than the binder. "On ℝ^(n+1), n ≥ 0, with xₙ₊₁ its last coordinate" would match the binder.

## Questions for the author

- Which source states almost minimizing in the form of 4.2: absolute cycles T ∈ Z_n(M; ℤ/2), the global 𝐅(|T|, V) < ε and spt²(T_i − T) ⊆ U? The only locator, MarquesNeves2017 Definitions 2.9–2.10, uses cycles relative to M ∖ U and 𝐅 localised to U, as the README says. The two classes of competitors differ, and I found no source in the manifest for the absolute form. Pitts' book (§3.1) may be that source, but it is not in the manifest and I could not read it.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 G, `qDist_eq_dist_sortedValues` | Q = 0; a ≤ b, c ≤ d; T = [[0]]+[[2]], S = 2[[1]]; A₃ non-example | Q = 0: both sides 0; crossed minus monotone = 2(b−a)(d−c) ≥ 0; G² = 2 = centred G²; G(2[[0]]+[[1]], [[0]]+2[[1]]) = 1 | holds | none |
| 1.2 G_s (DHMS2022 Def 2.2, Prop 2.6) | (S, ±1), S = [[a]]+[[−a]]; (Q[[P]], 1) against (S, −1) | G_s = 2a; cross formula = G(Q[[P]], S)² by (2.2); ι pulls back product metric, zero set = collapsed pairs | holds | none |
| 1.3 `exists_qLipschitz_extension` | Q = 0, n = 0, m = 0, B = ∅, K = 0; componentwise McShane | trivial cases hold; B = ∅ forces Q[[P]] for all P; componentwise: abs(g′) = √n, g(x) = abs(x)(1,…,1) for x < 0 | holds; DS2011 Thm 1.7: C(m,Q), (1.8) for every P, one f̄ | none |
| 1.6 differentiable / strongly | [[x]]+[[−x]] at 0; Σ_{w²=z}[[w]] at 0 | common slope L: G² = 2x²(1+L²); slopes forced {1, −1}; G(u(h), 2[[0]]) = √2 abs(h)^½ | holds | none |
| 1.6 `ae_isQStronglyDifferentiableAt` | m = 0 (volume a Dirac mass), Q = 0, n = 0 | m = 0: only h = 0, qDist(u x, qPoint v) = 0 | holds; DS2011 Def 1.9 = strong, Thm 1.13 | none |
| 1.8 graph current | [[x]]+[[−x]] on (−1, 1), extended to [−1, 1] | ∂ = δ(1,1)+δ(1,−1)−δ(−1,−1)−δ(−1,1); 0 in (−1,1)×ℝ; mass ∫2√2 = 4√2 | holds; DS2015 Def 1.10, Cor 1.11, Thm 2.1 | none |
| 2.1 `memQW1p_two_iff_sortedValues`, `qDirichletEnergy_eq_sum_of_sortedValues` | Q = 0; m = 0; [[x]]+[[−x]]; Ω of infinite measure | Q = 0: ψ = 0, f = 0, both sides true; Dir = ∫(1+1) = 4; G(u, Q[[e]]) ≥ √Q/2 on {abs(u) ≤ √Q/2}: class empty | holds (U bounded) | none |
| 2.1 Check √z | sheets holomorphic off 0 | abs(Du)² = 2·1/(2abs(z)) = 1/abs(z); Dir = ∫₀¹ 2π dr = 2π | holds | none |
| 2.3 Dir-minimizing | rescalings; Q = 1; gluing | factors ρ^(2−m), λ², 1; Dir(u+φ) = Dir u + Dir φ; G(v,T)−G(u,T) ∈ W^(1,2)_0 extends by 0 | holds; DHMS2022 Def 6.2 | none |
| 2.4 frequency | √z; P of degree d; zero map | D = 2πr, H = 4πr², I = ½; I = d by Euler; H ≡ 0, no frequency | holds; DS2011 Thm 3.15, DHMS2022 Thm 9.2 | none |
| 3.1 no concentration | {δ_p}; circles of radius s in a disc of radius r | sup = 1; arc in disc ≤ πr ≤ 2πr | holds | none |
| 3.2 𝐅-metric | Dirac varifolds δ_a, δ_b | d ≤ 2: f(a) = d/2, f(b) = −d/2; d > 2: ±1; Tau Ceti `boundedLipschitzDist` = sup over 1-Lipschitz, bound 1 | holds, "exactly" | none |
| 3.3 double cover | M two spheres; deck map | four sheets; U + [[M]] = U forces M([[M]]) = vol(M) = 0 | holds | C02 |
| 3.4 sweepouts | slices of S^(n+1); constant map; λᵏ = λʲ ∪ λ^(k−j) | lift 0 → [[S^(n+1)]] not closed; H¹(pt) = 0 | holds; MN2017 Def 4.1, Rem 4.2 (1) | none |
| 3.5 ω_k | metric c²g; round sphere | masses ×cⁿ, balls r ↔ r/c, flat norms within max(cⁿ, c^(n+1)); slice mass abs(Sⁿ)(1−t²)^(n/2) | holds; MN2017 Def 4.3, Zhou2020 Def 5.1 | none |
| 4.1 widths | parallel slices of S^(n+1) | 𝐅-continuous; M(Φ(s)−Φ(s′)) → 2abs(Sⁿ); X = [−1,1] contractible, width 0 ≤ abs(Sⁿ) | holds ("at most") | none |
| 4.2 almost minimizing | minimizing T; change of metric on G_n(M) | every admissible T_N has M(T_N) ≥ M(T); mass of abs(T) < ‖V‖(M)+1 when 𝐅 < 1 | holds; absolute form not at its locator | question |
| 4.3 Allen–Cahn | W = (1−u²)²/4; tanh(x₁/(√2ε)) | W′ = −u(1−u²), W″(±1) = 2, W″(0) = −1; σ_W = 2√2/3; εu′²/2 = W/ε, ε²u″ = W′(u) | holds; Guaraco2018 §§3.1, 3.4 | N02 |
| 4.4 min-max hypersurface | critical set | x_j with M → L; compactness; mass of limit L since M compact | holds; MN2016 Thm 3.8 | none |
| 5.2 (p,q)-growth | double phase; abs(z)^p log(e+abs(z)); q′ ≥ q | L = max(1, ‖a‖∞); ν = 1, L = L(q); a^(q/2) ≤ a^(p/2)+a^(q′/2) | holds; DFM2025 (1.11)₂ | none |
| 5.3 (p,q)-ellipticity | abs(z)^p, p ≥ 2; Marcellini along te₁ | eigenvalues p·abs(z)^(p−2) to p(p−1)·abs(z)^(p−2); min p(1+t²)^((p−2)/2), max ~ t^(q−2), ratio ~ t^(q−p) | holds; DFM2025 (1.11)₃,₄, (1.12) | none |
| 5.5 `relaxedFunctional` | constant sequence; restriction to U′ | needs w ∈ W^(1,p) ∩ W^(1,q); restriction continuous linear, weak limits kept | holds; DFM2025 Def 2, (1.14) | none |
| 5.6 `integralFunctional_le_relaxedFunctional` | convex Carathéodory F; F = 2z⁴−2z²+1; Maniá | Fatou + Mazur; discriminant 4(5ν−1) ≤ 0 iff ν ≤ 1/5; F(2^(−½)) = ½ < 1 = F(0); u = x: 8/105 | holds | C01 |
| 6.1 inner variation | ∫u′²; abs(x)^(5/2) | along u∘Ψ_t: 2u′²ξ′ − u′²ξ′ = u′²ξ′; along Ψ_t⁻¹: −u′²ξ′; r_t′(0) = −(5/2)t^(3/2) | holds; CFFS2026 (3.2)–(3.3) use u∘Ψ_t | none |
| 6.2 `hasDerivAt_integral_comp_innerVariation` | y = Ψ_t x; n = 0; N = 0 | d/dt DΨ_t(Ψ_t⁻¹y) = Dξ, d/dt det DΨ_t⁻¹ = −div ξ; −Σ T_ji ∂_iξ_j = ∂F[Du Dξ] − F div ξ | holds | none |
| 6.2 `altCaffarelli_halfSpace_stationary_iff` | λ, Q > 0; ℝ¹ | ∫_{x_n>0} 2λ²∂_nξ_n − (λ²+Q²) div ξ = (Q²−λ²)∫_{x_n=0} ξ_n; on ℝ¹ (Q²−λ²)ξ(0) | holds, iff λ = Q | N03 |
| 6.2 area Check | F(P) = √det(I+PᵀP); N = 1 | ∂F = F P g⁻¹, FI − Pᵀ∂F = F g⁻¹; Σ_i ∂_iT_ji = −∂_ju · div(∇u/W) | holds; HirschSpolaor2026 (1.2) | none |
| 7.1 Möbius energy | unit circle; corner of angle α | ∫₀^π (1/(4sin²(θ/2)) − θ⁻²) = 1/π, E = 2π·2/π = 4; s²+t²−2st cos α < (s+t)² iff cos α > −1 | holds | none |
| GeometricCurrents §G4l | Möbius band, p = 2, 3, 4 | ∂T = −2[[c]] ≡ 0 for p = 2; p = 3: only class 0; p = 4: 2T reduced, c = p/2 | holds; DHMSS2026 §12.4 | N01 |
| GeometricCurrents §G4m | k = 0; S¹; flat 2-torus | C = 2; F²(δ_x+δ_y) = d, the longer arc fails when 3d < 2π; F²([[γ]]) = 1, γ not a boundary, so ν ≤ 1 | holds | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | HarmonicMapsDictionary §7.1 | yes (#7289 head) | yes | continuous sections, d([a],[b]), sign cover |
| 1.7 | Varifolds §2.2 | yes | yes | v(Γ, θ) |
| 1.7 | Varifolds §2.3 | yes | yes | |
| 1.7 | Varifolds §3.1 | yes | yes | push-forward |
| 1.7 | GeometricMeasureTheory §2.2 | yes | yes | graph area bound |
| 1.8 | GeometricCurrents §G2 | yes | yes | integer rectifiable, Lipschitz push-forward |
| 1.8 | GeometricCurrents §G6.1 | yes | yes | associated tangent-plane measure |
| 1.8 | GeometricMeasureTheory §2.2 | yes | yes | graph Jacobian |
| 2.1 | PDE §1.1 | yes | yes | names `TauCeti.W1p`, `TauCeti.HasWeakFDerivOn` |
| 2.1 | PDE §1.2 | yes | yes | `Wkp0` |
| 2.1 | PDE §1.6 | yes | yes | trace, ker T = W^(1,p)_0 |
| 2.3 | PDE §1.2 | yes | yes | `Wkp0.extendByZeroₗᵢ` |
| 2.3 | PDE §1.6 | yes | yes | |
| 2.4 | PDE §1.6 | yes | yes | traces on spheres |
| 3.1 | GeometricCurrents §G1 | yes | yes | mass measure |
| 3.1 | GeometricCurrents §G4e | yes | yes | mass measure modulo p |
| 3.2 | Varifolds §1.2 | yes | yes | Grassmann bundle |
| 3.2 | Varifolds §1.3 | yes | yes | |
| 3.2 | Varifolds §1.4 | yes | yes | convergence |
| 3.2 | Varifolds §2.2 | yes | yes | |
| 3.2 | Varifolds §3.1 | yes | yes | |
| 3.2 | Varifolds §5.2 | yes | yes | varifolds on M ⊆ ℝ^L |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | yes | yes | min(a, 2) on Dirac masses |
| 3.2 | GeometricCurrents §G4c | yes | yes | flat norm |
| 3.2 | GeometricCurrents §G4e | yes | yes | |
| 3.2 | GeometricCurrents §G6.1 | yes | yes | |
| 3.2 | GeometricCurrents §G6.7 | yes | yes | varifold mod p |
| 3.2 | GeometricMeasureTheory Layer 5 | yes | yes | reduced boundary |
| 3.2 | GeometricMeasureTheory §7.3 | yes | yes | Riemannian reduced boundary |
| 3.3 | GeometricCurrents §G4e | yes | yes | |
| 3.3 | GeometricCurrents §G4f | yes | yes | p = 2: multiplicity-one class |
| 3.3 | GeometricCurrents §G4h | yes | yes | ∂ continuous, flat topology |
| 3.3 | GeometricCurrents §G4l | yes (added here) | yes | constancy mod 2, converse |
| 3.3 | GeometricCurrents §G4m | yes (added here) | yes | linear mass bound |
| 3.3 | CharacteristicClasses §1.5 | yes | yes | w₁, Möbius line Check |
| 3.4 | GeometricCurrents §G4e | yes | yes | |
| 3.4 | GeometricCurrents §G4h | yes | yes | |
| 3.4 | GeometricCurrents §G4m | yes (added here) | yes | B_n open and closed |
| 3.4 | AlgebraicTopology §6.2 | yes | yes | cup product, `TopCat.singularCup` |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (#6414 head) | yes | I(m, j) |
| 3.5 | GeometricCurrents §G1 | yes | yes | |
| 3.5 | GeometricCurrents §G4e | yes | yes | |
| 4.1 | GeometricCurrents §G1 | yes | yes | |
| 4.1 | GeometricCurrents §G4e | yes | yes | |
| 4.1 | GeometricCurrents §G4h | yes | yes | |
| 4.1 | GeometricCurrents §G6.1 | yes | yes | |
| 4.1 | GeometricCurrents §G6.7 | yes | yes | |
| 4.1 | Varifolds §1.4 | yes | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.1 | yes (#6414 head) | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (#6414 head) | yes | X(j), n(i, j) |
| 4.2 | Varifolds §1.3 | yes | yes | |
| 4.2 | Varifolds §2.2 | yes | yes | |
| 4.2 | GeometricCurrents §G1 | yes | yes | |
| 4.2 | GeometricCurrents §G4e | yes | yes | |
| 4.2 | GeometricCurrents §G4g | yes | yes | spt², the 2[[σ]] Check |
| 4.2 | GeometricCurrents §G4h | yes | yes | |
| 4.2 | GeometricCurrents §G6.7 | yes | yes | |
| 4.3 | GeometricCurrents §G2 | yes | yes | weighted coarea |
| 4.3 | Varifolds §1.3 | yes | yes | |
| 4.3 | Varifolds §1.4 | yes | yes | |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 4.4 | Varifolds §1.4 | yes | yes | |
| 4.4 | Varifolds §2.2 | yes | yes | |
| 4.4 | Varifolds §4.3 | yes | yes | stationarity |
| 4.4 | Varifolds §9.1 | yes | yes | regular and singular sets |
| 4.4 | GeometricCurrents §G6.1 | yes | yes | |
| 4.4 | GeometricCurrents §G6.7 | yes | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2 | yes | yes | |
| 5.1 | PDE §1.1 | yes | yes | |
| 5.2 | PDE §1.1 | yes | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | yes | yes | Legendre condition |
| 5.4 | PDE §1.2 | yes | yes | |
| 5.4 | SobolevMapsBetweenManifolds §1.2 | yes | yes | |
| 5.5 | PDE §1.1 | yes | yes | |
| 5.5 | VariationalMethods §1.1 | yes | yes | weak lsc |
| 5.5 | VariationalMethods §1.2 | yes | yes | convex energies |
| 5.6 | VariationalMethods §1.2 | yes | yes | |
| 6.1 | SobolevMapsBetweenManifolds §2.2 | yes | yes | change of variables |
| 6.1 | PDE §1.1 | yes | yes | |
| 6.2 | MinimalSurfaces §2.1 | yes | yes | nested roadmap RiemannianGeometry/MinimalSurfaces, cited by that path; div(Du/√(1+abs(Du)²)) = 0 for u ∈ C²(Ω) |
| 6.2 | GeometricMeasureTheory §2.2 | yes | yes | |
| 6.2 | HarmonicMapsDictionary §4.3 | yes (#7289 head) | yes | S_u = ½abs(du)²g − u*h, same sign |
| 7.1 | GeometricMeasureTheory §1.1 | yes | yes | |
| 7.1 | GeometricMeasureTheory §1.2 | yes | yes | |
| GeometricCurrents §G4l | GeometricMeasureTheory §§3.1–3.3 | yes | yes | integer BV, one-dimensional case |
| GeometricCurrents §G4l | GeometricMeasureTheory Layer 4 | yes | yes | coarea and relative isoperimetric inequality named as the layer's inputs |

- Source locators checked against the text: about 60, in 14 sources (DeLellisSpadaro2011, DeLellisSpadaro2015, DeLellisHirschMarcheseStuvard2022, DeLellisHirschMarcheseSpolaorStuvard2026, MinterWickramasekera2024, MarquesNeves2014, MarquesNeves2016, MarquesNeves2017, MarquesNeves2018, Zhou2020, DeFilippisMingione2025, ChanFernandezRealFigalliSerra2026, Guaraco2018, HirschSpolaor2026), covering all 15 sampled targets.
- Library declarations opened at the pin: Tau Ceti `MeasureTheory.boundedLipschitzDist` (MeasureTheory/Measure/BoundedLipschitzDist.lean), `TauCeti.mapDirichletEnergyDensity` and `mapDirichletEnergyOn` (Geometry/Manifold/Riemannian/ParametricArea/Basic.lean, density ½ abs(Df)²), `TauCeti.W1p`, `W1p.value`, `W1p.gradient` (Analysis/Sobolev/W1p/Basic.lean), `W1p.posPart`, `Wkp0.extendByZeroₗᵢ`, `Distribution.exists_isIntegerRectifiable_of_bilipschitz`, `Distribution.IsIntegerRectifiable`, `TopCat.singularCup`, `TauCeti.riemannianVolume`, `TauCeti.CountablyRectifiable`; 14 Mathlib names resolved by `#check`. Neither library has flat chains modulo p or Q-valued maps.
- Cross-roadmap citations resolved: 86 rows above, all found and all stating what is used.
- Automatic checks at this head, rerun: the full gate OK (every count 0, the supplier-gap check included); the dependency check reports 120 roadmaps, 550 edges, 0 problems; the section check reports 0 findings; `lake env lean` on `Suggested.lean` gives only the 8 `sorry` warnings.
- `#check @name` for all 18 declarations, elaborated together; each type matches its README statement and no binder was lost. One-tactic probe (`simp`, `rfl`, `trivial`, `norm_num`, `infer_instance`, `aesop`): 0 of 8 theorems close.
- Filed text: 25 sections compared; departures: none. Two-valued sections are carried as the citation of HarmonicMapsDictionary §7.1, which defines continuous (and Cᵏ) sections but not the filed measurable variant; 1.4's comparison with 2-points is pointwise and covers it. The filed citation of TotalCurvatureAndFaryMilnor is refused by the dependency check (outside the merge order), and 7.1 uses none of that layer. DifferentialGeometry's own section on rectifiable curves names GeometricMeasureTheory as their owner. The corrected rows of the earlier rounds (2.4, the first Check of 5.5, the first Check of 6.2) were recomputed.
- Beyond the filed text: §§1.2, 1.9, 1.10, 2.2, 3.3, 4.3 and 5.1 as sections of their own; the eight Lean theorems; GeometricCurrents §§G4l–G4m; the negative-gap Check of 5.6 and the polygon Check of 7.1. All of them are reviewed in the table above.

Downstream use: the volume spectrum ω_k(M) (3.5; filed target, used by Zhou2020 and LiWang2025), 8 clauses: closed connected Riemannian M → Conventions, Tau Ceti `riemannianVolume`; 𝐈_(n+1)(M; ℤ/2), B_n(M; ℤ/2) and the flat topology → GeometricCurrents §§G4f, G4h; mass modulo 2 → §G4e; λ̄ → 3.3 (GeometricCurrents §§G4l, G4m, CharacteristicClasses §1.5, Mathlib `IsCoveringMap`); cup powers → AlgebraicTopology §6.2, `TopCat.singularCup`; cubical domains → PolyhedralAndCubicalComplexesDictionary §4.2; no concentration of mass → 3.1; inf and sup → Mathlib. Not statable at the pins, as the module docstring says.
Downstream use: the Dir-minimizing special Q-valued map and its frequency (2.3–2.4; DHMSS2026 §3), 7 clauses: 𝒜_Q(ℝⁿ) with G_s → 1.2 on Mathlib `Sym`; W^(1,2)(Ω, 𝒜_Q) → 2.2 on 2.1 and `TauCeti.W1p`; same trace → 2.1 with PDE §1.6; Dir → 2.2; competitors on Lipschitz Ω′ ⋐ Ω → 2.3 with PDE §§1.2 and 1.6; D_x and H_x → 2.4 with PDE §1.6 and Mathlib `MeasureTheory.Measure.toSphere`; the limit → Mathlib.
Downstream use: the LSM relaxation and the Lavrentiev gap (5.5–5.6; DFM2025 Definitions 2–3 and (1.15)), 6 clauses: Carathéodory F with (p, q)-growth → 5.2; ℱ(w, U) → 5.1 (`integralFunctional`); W^(1,q) membership → `relaxedFunctional`'s `MemLp` clauses; weak convergence → the dual of `W1p volume U p`; liminf and inf → Mathlib; ℒ with its convention → 5.6 (codomain: C01). Written in Lean as `integralFunctional_le_relaxedFunctional`, which elaborates with no hypothesis beyond the README's.

Overlap check: read GeometricCurrents, Varifolds and GeometricMeasureTheory on main and GeometricCurrents at the #5447, #6810 and #7207 heads (none adds a §G4l or §G4m), MinimalSurfacesInThreeManifolds, MinimalConesAndBernsteinProblem and AllenCahnPhaseTransitions (open). MinimalSurfacesInThreeManifolds §10.1 owns Simon–Smith widths, a different object from Almgren–Pitts widths. AllenCahnPhaseTransitions §1.1 (open, outside the merge order) owns the wider class of double-well potentials; 4.3 states Guaraco's class and the energy varifold in a section of its own and says where they belong (N02). Nothing else is shared.

Source independence: 21 passages compared with 11 sources (wording of the definitions in 1.6, 1.10, 2.1, 3.2, 3.4, 4.2, 5.2, 5.5, 6.1 and 7.1, and the docstrings of `qDist`, `IsQSobolevBound` and `relaxedFunctional`, beside DS2011, DS2015, DHMS2022, MW2024, MN2014, MN2017, Zhou2020, DFM2025, CFFS2026, Guaraco2018 and HirschSpolaor2026), none shared beyond forced formulas; largest share DeLellisSpadaro2011, 25 of about 127 locators; contents compared with DeLellisSpadaro2011: independent. Layers 1–2 draw on five sources, the Almgren embedding (DS2011 Ch. 2) is outside the roadmap, and the order 2.1 → 2.3 → 2.4 is forced by their Needs lines.

Research link: Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026) on area-minimizing hypersurfaces modulo p and of Minter–Wickramasekera (2024); Layers 3–4 that of Zhou (2020, multiplicity one) and Li–Wang (2025); Layer 5 that of De Filippis–Mingione (2025); Layer 6 that of Chan–Fernández-Real–Figalli–Serra (2026). This rests on the README's Downstream consumers and the sources I read.

Scope: mainstream mathematics — headline targets in Mem. Amer. Math. Soc. 211 (2011), Acta Math. 237 (2026), Ann. of Math. 192 (2020) and 202 (2025), Duke Math. J. 174 (2025), J. Amer. Math. Soc. 39 no. 4 (2026). Verified from arXiv journal-ref fields, the Annals pages and the DOI redirect; no source author is the pull request's author.

## Not verifiable

- Almgren1962 Theorem 2.4, DePauwHardt2014 Theorem 7.6, OHara1991, HutchinsonTonegawa2000: settled as uncertified and not read; the first two were checked through MarquesNeves2017 §3.1 and DeLellisHirschMarcheseSpolaorStuvard2026 §12.4, which cite them.
- Numbering in the published versions of DeLellisSpadaro2015 (Ann. Sc. Norm. Super. Pisa) and DeLellisHirschMarcheseStuvard2022 (Comm. Pure Appl. Math.): only the arXiv versions were read.
- Venue of MarquesNeves2017: its arXiv record says "to appear in Inventiones Mathematicae"; the volume was not confirmed (the publisher's DOI page did not resolve).
- Pitts' book, a possible source for the absolute form of 4.2: not in the manifest, not read.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, (3.41), p. 45: the source writes the homogeneity identity on B_ϱ as abs(y)^α f(ϱy/abs(y)); it should be (abs(y)/ϱ)^α f(ϱy/abs(y)), which agrees only when ϱ = 1; affects nothing.
- **Misprint** in DeLellisSpadaro2015 at Corollary 1.11, (1.7), and the Cauchy–Binet line before it, p. 7: the source takes the minors of DF^j while summing over i; they should be the minors of Df_i; affects nothing.
- **Gap** in MarquesNeves2017 at §4, p. 15: the source deduces H¹(Z_n(M; ℤ₂); ℤ₂) = ℤ₂ from Almgren's isomorphism with Z_n all mod 2 cycles (§2.1); it should restrict to the component of 0 (the boundaries), Z_n being disconnected when H_n(M; ℤ₂) ≠ 0; affects nothing.
- **Gap** in Zhou2020 at §5, p. 30: the source writes H¹(Z_n(M, ℤ₂), ℤ₂) = ℤ₂ with Z_n the mod 2 cycles of its notation section; it should be the boundaries, as MarquesNeves2018 defines Z_n; affects nothing.

## For the human reviewers

- The generated merge-order paragraph of the description names #6810 as a prerequisite "for" Varifolds and RiemannianGeometry; both roadmaps are on main, and the README cites them there.
