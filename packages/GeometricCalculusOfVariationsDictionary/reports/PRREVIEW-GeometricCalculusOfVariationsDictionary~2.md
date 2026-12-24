# Review of GeometricCalculusOfVariationsDictionary (pull request #8626 at 70ef20c)
**Verdict:** accepted

**Summary.** Accepted: the head is the one the previous review read, and a second full pass finds no finding. Every Check was recomputed, the fifteen sampled targets match their sources at the locators given, the eight `Suggested.lean` theorems are true as stated with their degenerate cases and none closes in one tactic, and the two sections added to GeometricCurrents (§G4l, §G4m) are sound and placed at the end of their layer. Two small corrections and two format notes remain, the same as before and none blocking, with one question to the author. Nothing is left for a human to decide beyond the final approval.

## C01 — The Lavrentiev gap of 5.6 is a difference of two values of [0, ∞] with no stated codomain, and the natural formal reading truncates it at 0

In 5.6 (line 1218) ℒ(w, B) = ℱ̄(w, B) − ℱ(w, B) subtracts two energies that the Conventions and 5.1 and 5.5 place in [0, ∞], and `Suggested.lean` types both as `ℝ≥0∞`. An implementer who writes ℒ there gets truncated subtraction, so ℒ ≥ 0 for every integrand, and "no Lavrentiev gap" means only ℱ̄ ≤ ℱ. Under that reading the third Check of 5.6 is false: for F(z) = 2z⁴ − 2z² + 1 the sawtooth sequence gives ℱ̄(0, B) ≤ 1/2 < 1 = ℱ(0, B), and the README concludes ℒ(0, B) < 0. De Filippis–Mingione define ℒ only for convex F, where it is nonnegative and the two readings agree (their display after Definition 3). One clause in 5.6 fixes the meaning: "ℒ takes values in (−∞, ∞], the difference being taken in the extended reals."

## C02 — In 3.3, Marques–Neves 2018 is said to write the base of the double cover as the cycle space, but there Z_n(M; ℤ₂) already denotes the boundaries

3.3 (lines 805–807) says of Zhou2020 Section 5 and MarquesNeves2018 Section 5 that "both write the base as Z_n(M; ℤ/2), which 3.4 compares with B_n(M; ℤ/2)". For Zhou2020 this is right: its Z_n(M, ℤ₂) is the space of all mod 2 cycles. MarquesNeves2018 defines Z_n(M; ℤ₂) in its Introduction as the chains T = ∂U (MarquesNeves2018 line 115), which is B_n(M; ℤ/2) itself, so there is nothing for 3.4 to compare and a reader is sent looking for a difference that is not there. A parenthesis that says so would do: "Zhou2020 writes the base as the cycle space Z_n(M; ℤ/2), which 3.4 compares with B_n(M; ℤ/2); MarquesNeves2018 defines its Z_n(M; ℤ₂) as the boundaries, that is B_n(M; ℤ/2)".

## N01 — The References of GeometricCurrents gain no entry for the three works the new §§G4l–G4m cite

De Pauw–Hardt 2014 (Theorem 7.6), De Lellis–Hirsch–Marchese–Spolaor–Stuvard 2026 (Section 12.4) and Almgren 1962 (Theorem 2.4) are cited in the text of §§G4l–G4m with full titles, but that roadmap's `## References` list, which carries the other works it cites, has none of the three.

## N02 — "Double-well potential" names a narrower class in 4.3 than in AllenCahnPhaseTransitions §1.1

4.3 (line 997) gives the name to Guaraco's C³ class with exactly three critical points; AllenCahnPhaseTransitions §1.1 gives it to every C² function W ≥ 0 vanishing exactly at ±1 with W″(±1) > 0. 4.3 states the inclusion correctly; a qualified name ("Guaraco double-well potential") would keep one meaning per term across the two roadmaps.

## Questions for the author

- Which source states almost minimizing in the form of 4.2, with absolute cycles T ∈ Z_n(M; ℤ/2), the global 𝐅(|T|, V) < ε and spt²(T_i − T) ⊆ U? The one locator, MarquesNeves2017 Definitions 2.9–2.10, takes T in Z_n(M, M ∖ U; ℤ₂) and the localised F_U, as the README itself says, and the two competitor classes differ. Zhou2020 Section 1 refers for its form to Zhou–Zhu's Definition 6.1 and Proposition 6.5, a text that is not in the manifest and that I did not read; if that is the source, its locator belongs in 4.2.

## Verified sound

The previous review accepted this same head with no finding; there was nothing to repair. Its two small corrections (now C01, C02) and two of its format notes (now N01, N02) are unchanged in the text and are raised again; its third format note, on the docstring of `altCaffarelli_halfSpace_stationary_iff`, is not raised: the docstring says the function on ℝⁿ, n ≥ 1, is "written on ℝ^(n+1) with its last coordinate".

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 G; `qDist_eq_dist_sortedValues` | Q = 0; a ≤ b, c ≤ d; A₃ non-example; T = [[0]]+[[2]], S = 2[[1]] | Q = 0: both sides 0; crossed − monotone = 2(b−a)(d−c) ≥ 0; sorted (0,0,1), (0,1,1): distance 1; G² = 2 = centred G² | holds; DS2011 Defs 0.1–0.2 | none |
| 1.2 G_s | (S, ±1), S = [[a]]+[[−a]]; (Q[[P]], 1) against (S, −1); parts | G_s² = 2a²+2a²; cross = abs(S⊖η)² + Q·abs(P−η)² = G(Q[[P]], S)²; G(T, Q[[η(S)]])² ≤ G_s² | holds; DHMS2022 Def 2.2, (2.6), Rem 2.3, Prop 2.6 | none |
| 1.3 `exists_qLipschitz_extension` | Q = 0, n = 0, m = 0, B = ∅, K = 0, M < 0; f(k) = e₁+⋯+e_k | trivial cases hold; B = ∅ would force Q[[P]] for all P; abs(f(k)−f(j)) = abs(k−j)^½; McShane g = abs(x)(1,…,1), x < 0 | holds; DS2011 Thm 1.7 with C(m, Q) and (1.8) for every P | none |
| 1.5 homogeneous | square-root map, r = 1/4; Σ[[L_i y]] with Q[[e]] at 0 | (4abs(z))^½ · roots of z/(4abs(z)) = roots of z; formula holds off 0, u(0) ≠ t·u(0) | holds; DS2011 Cor 3.16, Rem 3.17 | none |
| 1.6 `ae_isQStronglyDifferentiableAt` | m = 0; Q = 0; [[x]]+[[−x]] at 0; √ map | common slope: G² = 2x²(1+L²); G(u(h), 2[[0]]) = √2·abs(h)^½ | holds; DS2011 Def 1.9 (ii) is the strong notion, Thm 1.13 | none |
| 1.8 graph current (not statable) | [[x]]+[[−x]] on [−1, 1] | ∂ = δ(1,1)+δ(1,−1)−δ(−1,−1)−δ(−1,1); mass ∫2√2 = 4√2 | holds; docstring's reason stands: `Distribution.lipschitzPushforward` exists, no graph current | none |
| 1.10 generalised-C¹ | [[x]]+[[−x]]; [[0]]+[[abs(x)]]; ±√abs(x) | four half-lines, N = 4 ≥ 3, Df₁ = −1 ≠ 1 = Df₂ on x > 0; crosswise slopes −1, −1; curves (±t, ±t²) share a tangent | holds; MW2024 Defs 1.1–1.4, Remarks (1)–(2) | none |
| 2.1 `memQW1p_two_iff_sortedValues`, `qDirichletEnergy_eq_sum_of_sortedValues` | Q = 0; coincidence set; infinite measure; √ map | Q = 0: both sides true; ∂_j a_i = ∂_j a_(i+1) a.e. on {a_i = a_(i+1)}, so sup over T attains abs(∂_j a); Σ(1−abs(u_i))² ≥ Q/4; Dir = 2π | holds for bounded U | none |
| 2.2 special Sobolev | ([[x]]+[[−x]], sign x) on (−1, 1) | u⁺⊖η = [[x⁺]]+[[−x⁺]]; Dir = 2+2+0 = 4 | holds; DHMS2022 Def 3.1, (3.1) | none |
| 2.3 Dir-minimizing | rescalings; Q = 1; gluing | factors ρ^(2−m), λ², 1; Dir(u+φ) = Dir u + Dir φ | holds; DS2011 after Def 0.7, DHMS2022 Def 6.2 | none |
| 2.4 frequency | √ map; scaling; zero map | D = 2πr, H = 4πr², I = ½; ρ^(2−m)D(ρr), ρ^(1−m)H(ρr), I(ρr); H ≡ 0 | holds; DS2011 Def 3.13, Thm 3.15; DHMS2022 Def 9.1, Thm 9.2 | none |
| 3.1 no concentration | {δ_p}; circles in a disc | sup = 1 for every r; arc length ≤ 2πr | holds; MN2017 §3.7, Zhou2020 Def 1.10 | none |
| 3.2 𝐅-metric | δ_a, δ_b | d ≤ 2: f(a) = d/2, f(b) = −d/2; d > 2: ±1 | holds; Tau Ceti `boundedLipschitzDist`: 1-Lipschitz, bounded by 1 | none |
| 3.3 double cover (not statable) | two fillings; M = two spheres; deck map | M(Q−Q′) ≤ 2C·F < vol(M) excludes [[M]]; four sheets; U+[[M]] = U needs vol(M) = 0 | holds | C02 |
| 3.5 ω_k (not statable) | metric c²g; round sphere | masses ×cⁿ, balls r ↔ r/c; slice mass abs(Sⁿ)(1−t²)^(n/2) ≤ abs(Sⁿ) | holds; MN2017 Def 4.3, Zhou2020 Def 5.1 | none |
| 4.1 widths | parallel slices; Π ⊆ 𝒫_p | M(Φ(s)−Φ(s′)) → 2abs(Sⁿ) as s, s′ → 0; inf over larger class is smaller | holds; MN2017 §§2.1–2.5, Defs 2.3, 2.4, 2.6 | none |
| 4.2 almost minimizing | minimizing T; V = 0 | every admissible T_N has M(T_N) ≥ M(T); T = 0 serves | holds as defined; absolute form not at its locator | question |
| 4.3 Allen–Cahn | W = (1−u²)²/4; tanh(x₁/(√2ε)) | W″(±1) = 2, W″(0) = −1; σ_W = 2√2/3; εu′²/2 = W/ε; √(2W)·abs(∇u) ≤ ε·abs(∇u)²/2 + W/ε | holds; Guaraco2018 §3.1 A | N02 |
| 4.4 min-max hypersurface | critical set | bounded mass, convergent subsequence, limit mass L on compact M | holds; MN2017 Def 2.6, Prop 2.7 | none |
| 5.4 local minimizers | W^(1,1)_0 against W^(1,p)_0; harmonic u | smaller class on a ball; ℱ(u+φ) = ℱ(u) + ℱ(φ) | holds; DFM2025 Defs 1, 3 | none |
| 5.6 `integralFunctional_le_relaxedFunctional` | convex F; p = ∞; F = 2z⁴−2z²+1; Maniá | Fatou + weakly closed sublevels; discriminant 20ν−4 ≤ 0 iff ν ≤ 1/5; F(2^(−½)) = ½ < 1; 1/3−2/5+1/7 = 8/105 | holds; DFM2025 (1.13)–(1.15) | C01 |
| 6.2 `hasDerivAt_integral_comp_innerVariation` | n = 0, N = 0, D = ∅; index check | −Σ T_ji ∂_iξ_j = ∂F[Du Dξ] − F div ξ; d/dt det DΨ_t⁻¹ = −div ξ | holds | none |
| 6.2 `altCaffarelli_halfSpace_stationary_iff` | ℝ¹; λ ≠ Q | Dirichlet part −λ²∫ξ_n, volume part +Q²∫ξ_n: (Q²−λ²)∫_(x_n=0) ξ_n; on ℝ¹ (Q²−λ²)ξ(0) | holds, iff λ = Q | none |
| 6.2 area Check | N = 1 | ∂F = F·P·g⁻¹; F·I − Pᵀ∂F = F·g⁻¹; Σ_i ∂_iT_ji = −∂_ju · div(∇u/W) | holds | none |
| 7.1 Möbius energy | unit circle; corner | [−½cot(θ/2) + 1/θ]₀^π = 1/π; E = 2π·2/π = 4; s²+t²−2st·cos α < (s+t)² iff cos α > −1 | holds; Bishop2025 (1.1), Def 8 | none |
| GeometricCurrents §G4l | Möbius band, p = 2, 3, 4 | ∂T = −2[[c]] ≡ 0 for p = 2; p = 3 leaves class 0; p = 4: 2T reduced, mass 2·area | holds | N01 |
| GeometricCurrents §G4m | k = 0; S¹; flat torus | M(A) < 1 forces A = 0, C = 2; longer arc fails when (C+1)d < 2π; M(A) ≥ M²(π_♯A) = 1 | holds | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | HarmonicMapsDictionary §7.1 | yes (open head) | yes | fibre distance min(abs(a−b), abs(a+b)), sign cover |
| 1.7 | Varifolds §2.2 | yes (main) | yes | v(Γ, θ); C¹ submanifold; push-forward |
| 1.7 | Varifolds §2.3 | yes (main) | yes | v(Γ, θ); C¹ submanifold; push-forward |
| 1.7 | Varifolds §3.1 | yes (main) | yes | v(Γ, θ); C¹ submanifold; push-forward |
| 1.7 | GeometricMeasureTheory §2.2 | yes (main) | yes | graph area √det(I + Dφ*Dφ) for Lipschitz φ |
| 1.8 | GeometricCurrents §G2 | yes (main) | yes | integer-rectifiable currents; associated varifold |
| 1.8 | GeometricCurrents §G6.1 | yes (main) | yes | integer-rectifiable currents; associated varifold |
| 1.8 | GeometricMeasureTheory §2.2 | yes (main) | yes | graph Jacobian |
| 2.1 | PDE §1.1 | yes (main) | yes | names `TauCeti.W1p`, `HasWeakFDerivOn`; W_0; trace with ker T = W^(1,p)_0, p < ∞ |
| 2.1 | PDE §1.2 | yes (main) | yes | names `TauCeti.W1p`, `HasWeakFDerivOn`; W_0; trace with ker T = W^(1,p)_0, p < ∞ |
| 2.1 | PDE §1.6 | yes (main) | yes | names `TauCeti.W1p`, `HasWeakFDerivOn`; W_0; trace with ker T = W^(1,p)_0, p < ∞ |
| 2.3 | PDE §1.2 | yes (main) | yes | zero extension; kernel of the trace |
| 2.3 | PDE §1.6 | yes (main) | yes | zero extension; kernel of the trace |
| 2.4 | PDE §1.6 | yes (main) | yes | traces on bounded Lipschitz domains (balls) |
| 3.1 | GeometricCurrents §G1 | yes (main) | yes | mass measure; mass measure modulo p |
| 3.1 | GeometricCurrents §G4e | yes (main) | yes | mass measure; mass measure modulo p |
| 3.2 | Varifolds §1.2 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | Varifolds §1.3 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | Varifolds §1.4 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | Varifolds §2.2 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | Varifolds §3.1 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | Varifolds §5.2 | yes (main) | yes | Grassmann bundle, varifolds, convergence, embedded M ⊆ ℝ^L |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | yes (main) | yes | `boundedLipschitzDist δ₀ δ_a = min a 2` |
| 3.2 | GeometricCurrents §G4c | yes (main) | yes | flat distance; varifold of a class modulo p |
| 3.2 | GeometricCurrents §G4e | yes (main) | yes | flat distance; varifold of a class modulo p |
| 3.2 | GeometricCurrents §G6.1 | yes (main) | yes | flat distance; varifold of a class modulo p |
| 3.2 | GeometricCurrents §G6.7 | yes (main) | yes | flat distance; varifold of a class modulo p |
| 3.2 | GeometricMeasureTheory Layer 5 | yes (main) | yes | finite perimeter; Riemannian reduced boundary |
| 3.2 | GeometricMeasureTheory §7.3 | yes (main) | yes | finite perimeter; Riemannian reduced boundary |
| 3.3 | GeometricCurrents §G4e | yes (main) | yes | p = 2 multiplicity-one representative; ∂ flat-continuous onto B_k |
| 3.3 | GeometricCurrents §G4f | yes (main) | yes | p = 2 multiplicity-one representative; ∂ flat-continuous onto B_k |
| 3.3 | GeometricCurrents §G4h | yes (main) | yes | p = 2 multiplicity-one representative; ∂ flat-continuous onto B_k |
| 3.3 | GeometricCurrents §G4l | yes (added by this pull request) | yes | constancy mod p with converse; filling with M ≤ C·F |
| 3.3 | GeometricCurrents §G4m | yes (added by this pull request) | yes | constancy mod p with converse; filling with M ≤ C·F |
| 3.3 | CharacteristicClasses §1.5 | yes (main) | yes | w₁ of the Möbius line over S¹ nonzero, of the trivial line 0 |
| 3.4 | GeometricCurrents §G4e | yes (main) | yes | cycle and boundary spaces, flat topology |
| 3.4 | GeometricCurrents §G4h | yes (main) | yes | cycle and boundary spaces, flat topology |
| 3.4 | GeometricCurrents §G4m | yes (added by this pull request) | yes | B_k open and closed in Z_k |
| 3.4 | AlgebraicTopology §6.2 | yes (main) | yes | cup product, `TopCat.singularCup` |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (open head) | yes | grid complexes I(m, j) |
| 3.5 | GeometricCurrents §G1 | yes (main) | yes | mass modulo 2 |
| 3.5 | GeometricCurrents §G4e | yes (main) | yes | mass modulo 2 |
| 4.1 | GeometricCurrents §G1 | yes (main) | yes | mass, cycle spaces, varifold of a class |
| 4.1 | GeometricCurrents §G4e | yes (main) | yes | mass, cycle spaces, varifold of a class |
| 4.1 | GeometricCurrents §G4h | yes (main) | yes | mass, cycle spaces, varifold of a class |
| 4.1 | GeometricCurrents §G6.1 | yes (main) | yes | mass, cycle spaces, varifold of a class |
| 4.1 | GeometricCurrents §G6.7 | yes (main) | yes | mass, cycle spaces, varifold of a class |
| 4.1 | Varifolds §1.4 | yes (main) | yes | varifold limits |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.1 | yes (open head) | yes | X(j), nearest-vertex maps n(i, j) |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (open head) | yes | X(j), nearest-vertex maps n(i, j) |
| 4.2 | Varifolds §1.3 | yes (main) | yes | varifolds, integral varifolds |
| 4.2 | Varifolds §2.2 | yes (main) | yes | varifolds, integral varifolds |
| 4.2 | GeometricCurrents §G1 | yes (main) | yes | spt^p with the 2[[σ]] Check |
| 4.2 | GeometricCurrents §G4e | yes (main) | yes | spt^p with the 2[[σ]] Check |
| 4.2 | GeometricCurrents §G4g | yes (main) | yes | spt^p with the 2[[σ]] Check |
| 4.2 | GeometricCurrents §G4h | yes (main) | yes | spt^p with the 2[[σ]] Check |
| 4.2 | GeometricCurrents §G6.7 | yes (main) | yes | spt^p with the 2[[σ]] Check |
| 4.3 | GeometricCurrents §G2 | yes (main) | yes | weighted coarea on rectifiable sets |
| 4.3 | Varifolds §1.3 | yes (main) | yes | weight; compactness |
| 4.3 | Varifolds §1.4 | yes (main) | yes | weight; compactness |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | yes (main) | yes | W^(1,p)_loc(M; F) by charts |
| 4.4 | Varifolds §1.4 | yes (main) | yes | stationary varifolds; regular and singular sets |
| 4.4 | Varifolds §2.2 | yes (main) | yes | stationary varifolds; regular and singular sets |
| 4.4 | Varifolds §4.3 | yes (main) | yes | stationary varifolds; regular and singular sets |
| 4.4 | Varifolds §9.1 | yes (main) | yes | stationary varifolds; regular and singular sets |
| 4.4 | GeometricCurrents §G6.1 | yes (main) | yes | associated varifolds |
| 4.4 | GeometricCurrents §G6.7 | yes (main) | yes | associated varifolds |
| 5.1 | SobolevMapsBetweenManifolds §1.2 | yes (main) | yes | W^(1,p)_loc(Ω; F) |
| 5.1 | PDE §1.1 | yes (main) | yes | `TauCeti.W1p` |
| 5.2 | PDE §1.1 | yes (main) | yes | W^(1,p) |
| 5.3 | EllipticSystemsAndElasticity §1.1 | yes (main) | yes | Legendre condition with constant λ |
| 5.4 | PDE §1.2 | yes (main) | yes | W^(1,p)_0 |
| 5.4 | SobolevMapsBetweenManifolds §1.2 | yes (main) | yes | local classes |
| 5.5 | PDE §1.1 | yes (main) | yes | W^(1,p) |
| 5.5 | VariationalMethods §1.1 | yes (main) | yes | weak lsc of convex norm-lsc functions, norm powers |
| 5.5 | VariationalMethods §1.2 | yes (main) | yes | weak lsc of convex norm-lsc functions, norm powers |
| 5.6 | VariationalMethods §1.2 | yes (main) | yes | `Convex.toWeakSpace_closure` on sublevels |
| 6.1 | SobolevMapsBetweenManifolds §2.2 | yes (main) | yes | D(u ∘ Φ) = Du(Φ) ∘ dΦ for C¹ Φ with invertible derivative |
| 6.1 | PDE §1.1 | yes (main) | yes | W^(1,p) |
| 6.2 | MinimalSurfaces §2.1 | yes (main) | yes | the nested roadmap RiemannianGeometry/MinimalSurfaces; div(Du/√(1 + abs(Du)²)) = 0 |
| 6.2 | GeometricMeasureTheory §2.2 | yes (main) | yes | area integrand in every codimension |
| 6.2 | HarmonicMapsDictionary §4.3 | yes (open head) | yes | S_u = ½abs(du)²g − u*h, same sign as T |
| 7.1 | GeometricMeasureTheory §1.1 | yes (main) | yes | arclength factorization; arclength integral |
| 7.1 | GeometricMeasureTheory §1.2 | yes (main) | yes | arclength factorization; arclength integral |
| GeometricCurrents §G4l | GeometricMeasureTheory §§3.1–3.3 | yes (main) | yes | BV derivative measure; one-dimensional BV |
| GeometricCurrents §G4l | GeometricMeasureTheory Layer 4 | yes (main) | yes | scalar coarea and the relative isoperimetric inequality, n ≥ 2, both stated in that layer |

- Source locators checked against the text this round: 58, in 12 sources (DeLellisSpadaro2011, DeLellisHirschMarcheseStuvard2022, DeLellisHirschMarcheseSpolaorStuvard2026, MinterWickramasekera2024, MarquesNeves2016, MarquesNeves2017, MarquesNeves2018, Zhou2020, DeFilippisMingione2025, ChanFernandezRealFigalliSerra2026, Guaraco2018, Bishop2025), covering the fifteen sampled targets.
- Library declarations opened at the pin: Tau Ceti `MeasureTheory.boundedLipschitzDist` (MeasureTheory/Measure/BoundedLipschitzDist.lean), `TauCeti.W1p.posPart` (Analysis/Sobolev/W1p/ChainRule.lean, with `p ≠ ∞`), `Distribution.exists_isIntegerRectifiable_of_bilipschitz` (Analysis/Distribution/Rectifiable/LipschitzPatch.lean), `Distribution.lipschitzPushforward` (Analysis/Distribution/Flat/LipschitzPushforward.lean), `TauCeti.CountablyRectifiable`, `TauCeti.mapDirichletEnergyOn`, `TauCeti.riemannianVolume`, `TopCat.singularCup`. Neither library has Q-valued maps or flat chains modulo p.
- Cross-roadmap citations resolved: the 86 rows above, each section opened on main, at the open head of its roadmap, or in this pull request's addition.
- Automatic checks at this head, rerun: every check passes, the supplier-gap check included; the dependency check reports 121 roadmaps, 551 edges, 0 problems; the section check reports 0 findings; `lake env lean` on `Suggested.lean` gives the 8 `sorry` warnings and nothing else.
- Elaborated types of the 18 declarations compared with their README statements: generality equal, no binder lost. One-tactic probe (`rfl`, `simp`, `trivial`, `norm_num`, `infer_instance`, `aesop`, `simp` with the definitions unfolded): 0 of 8 theorems close.
- Filed text: 25 sections compared; departures: none. Two-valued sections are carried as the citation of HarmonicMapsDictionary §7.1 with the comparison in 1.4; the frequency of 2.4, the first Check of 5.5 and the first Check of 6.2 are carried as the earlier rounds corrected them and were recomputed; the filed citation of TotalCurvatureAndFaryMilnor in 7.1 is not carried as a supplier, that roadmap being outside the merge order, and 7.1 uses GeometricMeasureTheory §§1.1–1.2 for the curves.
- Beyond the filed text: 1.2, 1.9, 1.10, 2.2, 3.3, 4.3 and 5.1 as sections of their own; the eight Lean theorems; GeometricCurrents §§G4l–G4m; the negative-gap Check of 5.6 and the polygon Check of 7.1. All are in the table above.
- The pull request's text against the head: title and description agree with it (a new roadmap, eight theorems, two sections added to GeometricCurrents and nothing else outside the folder, two open suppliers named).

Downstream use: the volume spectrum ω_k(M) (3.5; the filed target, used by Zhou2020 and LiWang2025), 8 clauses: closed connected Riemannian M → Conventions, Tau Ceti `riemannianVolume`; 𝐈_(n+1)(M; ℤ/2), B_n(M; ℤ/2), flat topology → GeometricCurrents §§G4f, G4h; mass modulo 2 → GeometricCurrents §G4e; λ̄ → 3.3 on GeometricCurrents §§G4l, G4m and CharacteristicClasses §1.5; cup powers → AlgebraicTopology §6.2; cubical domains → PolyhedralAndCubicalComplexesDictionary §4.2; no concentration of mass → 3.1; inf and sup → Mathlib. Not statable at the pins, as the module docstring says: the pins have no integral currents modulo 2 on a manifold.
Downstream use: Dir-minimizing special Q-valued maps and their frequency (2.3–2.4; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3), 7 clauses: 𝒜_Q(ℝⁿ) with G_s → 1.2; W^(1,2)(Ω, 𝒜_Q) → 2.2 on 2.1 and `TauCeti.W1p`; same trace → 2.1 with PDE §1.6; Dir → 2.2; competitors on Lipschitz Ω′ ⋐ Ω → 2.3 with PDE §§1.2, 1.6; D_x, H_x → 2.4 with PDE §1.6 and Mathlib `MeasureTheory.Measure.toSphere`; the limit → Mathlib.
Downstream use: the relaxation and the Lavrentiev gap (5.5–5.6; DeFilippisMingione2025 Definitions 2–3, (1.15)), 6 clauses: Carathéodory F with (p, q)-growth → 5.2; ℱ(w, U) → 5.1, `integralFunctional`; W^(1,q) membership → the `MemLp` clauses of `relaxedFunctional`; weak convergence → the dual of `W1p volume U p`; liminf and inf → Mathlib; ℒ → 5.6 (codomain: C01). Written in Lean as `integralFunctional_le_relaxedFunctional`, with no hypothesis beyond the README's.

Overlap check: read GeometricCurrents, Varifolds and GeometricMeasureTheory on main, and MinimalSurfacesInThreeManifolds and AllenCahnPhaseTransitions at their open heads. MinimalSurfacesInThreeManifolds says Almgren–Pitts min-max in higher dimensions is in no roadmap; Varifolds leaves it outside. AllenCahnPhaseTransitions (open, outside the merge order) owns the wider class of double-well potentials and the surface tension; 4.3 states Guaraco's class and the energy varifold in a section of its own and says where they belong (N02). No other roadmap, open or on main, states Q-valued maps, sweepouts, the volume spectrum, the Lavrentiev gap, inner variations or the Möbius energy. Nothing else shared.

Source independence: 16 passages compared with 7 sources (the definitions of 1.1, 1.2, 1.3, 1.6, 1.10, 2.1, 2.4, 3.1, 3.4, 4.1, 4.2, 4.3, 5.2, 5.5, 5.6 and 6.2 beside DS2011, DHMS2022, MW2024, MN2017, DFM2025, CFFS2026 and Guaraco2018), none shared beyond formulas and forced lists of hypotheses; largest share DeLellisSpadaro2011, 24 of 118 locators; contents compared with DeLellisSpadaro2011: independent (Layers 1–2 draw on five sources, its Chapter 2 on Almgren's embedding is outside the roadmap, and the order 2.1 → 2.3 → 2.4 is forced by the Needs lines).

Research link: Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026) and Minter–Wickramasekera (2024) on area minimizers modulo p; Layers 3–4 that of Zhou (2020) and Li–Wang (2025) in min-max theory; Layer 5 that of De Filippis–Mingione (2025); Layer 6 that of Chan–Fernández-Real–Figalli–Serra (2026). Rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — headline targets in Mem. Amer. Math. Soc. 211 (2011), Acta Math. 237 (2026), Duke Math. J. 174 (2025), all three verified from the arXiv journal-reference fields this round; Ann. of Math. 192 (2020) and J. Amer. Math. Soc. 39 (2026) as the filed DOIs give. No source author is the pull request's author.

## Not verifiable

- Almgren1962 Theorem 2.4, DePauwHardt2014 Theorem 7.6, OHara1991, HutchinsonTonegawa2000: recorded as uncertified and not read; the first is used as MarquesNeves2017 Section 3.1 states it, which was read.
- Published numbering of DeLellisSpadaro2015 and DeLellisHirschMarcheseStuvard2022: only the arXiv versions were read.
- The journal of Zhou2020: its arXiv record carries no journal reference; the venue is the one the README and the filed DOI give.
- Zhou–Zhu's definition of almost minimizing, a possible source for the form of 4.2: not in the manifest, not read.
- DeLellisSpadaro2015 Lemma 1.9, Corollary 1.11 and Theorem 2.1 (1.8, outside the sample) were not reopened this round; the previous review read them at this head.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, (3.41), p. 45: the source writes the homogeneity identity on B_ϱ as abs(y)^α f(ϱy/abs(y)); it should be (abs(y)/ϱ)^α f(ϱy/abs(y)), the two agreeing only for ϱ = 1; affects nothing.
- **Gap** in MarquesNeves2017 at Section 4, p. 15: the source deduces H¹(Z_n(M; ℤ₂); ℤ₂) = ℤ₂ from Almgren's isomorphism with Z_n all mod 2 cycles; it should restrict to the component of 0, Z_n being disconnected when H_n(M; ℤ₂) ≠ 0; affects nothing.
- **Gap** in Zhou2020 at Section 5: the source writes H¹(Z_n(M, ℤ₂), ℤ₂) = ℤ₂ with Z_n the space of all mod 2 cycles; it should be the space of boundaries, as MarquesNeves2018 defines Z_n; affects nothing.

## For the human reviewers

- none
