<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44761#issuecomment-8038885246 -->
Red team round 1 pass b (claude) of c791452

Verdict: accepted

**Source independence:** 15 passages compared with 8 sources (DeLellisSpadaro2011 Definitions 0.5, 0.7, 0.10, Proposition 1.6, Theorem 1.7; MarquesNeves2017 2.9 and 4.1; DeFilippisMingione2025 Definitions 1–3; Guaraco2018 Section 3.1; MinterWickramasekera2024 Definitions 1.1–1.4; DeLellisHirschMarcheseStuvard2022 Theorem 9.2; ChanFernandezRealFigalliSerra2026 Definition 3.1; DeLellisSpadaro2015 Lemma 1.1), none shared beyond formulas and lists of hypotheses (longest common run six words); largest share DeLellisSpadaro2011, 24 of 124 locators; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent (Layer 1 merges its 1.1–1.2 into one section among ten drawn from six sources; Layer 2 starts from its Introduction and Chapter 4, not Chapter 2).

**Research link:** The sections are the definitions in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026), Hirsch–Spolaor (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the filed text's list of sources, with the texts of seven of them opened.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Acta Math. 237 (2026), Ann. of Math. 192 (2020), J. Amer. Math. Soc. 37 (2024), Duke Math. J. 174 (2025), Mem. Amer. Math. Soc. 211 (2011); venues read from the filed DOIs and the README's references, not from publishers' pages.

No finding (P1 or P2). Two small corrections and three format notes, none blocking. Every line of
`packages/GeometricCalculusOfVariationsDictionary/README.md`, of `Suggested.lean` and of the two
units under `additions/` was read; no Lean was run (the statements were read against the
definitions at the pins).

Source independence: 15 passages compared with 8 sources (DeLellisSpadaro2011 Definitions 0.5, 0.7, 0.10, Proposition 1.6, Theorem 1.7; MarquesNeves2017 2.9 and 4.1; DeFilippisMingione2025 Definitions 1–3; Guaraco2018 Section 3.1; MinterWickramasekera2024 Definitions 1.1–1.4; DeLellisHirschMarcheseStuvard2022 Theorem 9.2; ChanFernandezRealFigalliSerra2026 Definition 3.1; DeLellisSpadaro2015 Lemma 1.1), none shared beyond formulas and lists of hypotheses (longest common run six words); largest share DeLellisSpadaro2011, 24 of 124 locators; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent (Layer 1 merges its 1.1–1.2 into one section among ten drawn from six sources; Layer 2 starts from its Introduction and Chapter 4, not Chapter 2).

Research link: The sections are the definitions in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026), Hirsch–Spolaor (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the filed text's list of sources, with the texts of seven of them opened.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Acta Math. 237 (2026), Ann. of Math. 192 (2020), J. Amer. Math. Soc. 37 (2024), Duke Math. J. 174 (2025), Mem. Amer. Math. Soc. 211 (2011); venues read from the filed DOIs and the README's references, not from publishers' pages.

## C01 — The hypothesis that Ω is open plays no part in the first inner variation as stated in Lean

In `hasDerivAt_integral_comp_innerVariation` (and in the first bullet of 6.2, "Let Ω ⊆ ℝⁿ be
open") the set Ω enters only through `LipschitzOnWith K u Ω` and `closure D ⊆ Ω`, with D open.
For |t| small the map Ψ_t is a diffeomorphism that fixes the complement of `tsupport ξ` pointwise,
so it maps D onto D, and both sides of the statement see u on D alone: the computation
`E(t) = ∫_D F(Du(y) DΨ_t(Ψ_t⁻¹y)) |det DΨ_t⁻¹(y)| dy` and its derivative
`∫_D (∂F(Du)[Du Dξ] − F(Du) div ξ)` go through word for word when Ω is, say, the compact set
`closure D`. An implementer loses nothing, but a reader may look for the place where openness of
Ω is used. Would drop `hΩ`, or keep it and say in the docstring that it is only there to match
the README's standing convention.

## C02 — The half-space theorem of 6.2 is a worked example that also stands as a Check

`altCaffarelli_halfSpace_stationary_iff` evaluates the first inner variation of one function,
λx_n⁺, and its content is the second Check of 6.2 (the value (λ² − Q²)∫_{x_n=0} ξ_n, with the sign
changed for the convention u ∘ Ψ_t; recomputed here: Dirichlet part
λ²∫_{x_n>0}(2∂_nξ_n − div ξ) = −λ²∫_{x_n=0}ξ_n, volume part −Q²∫_{x_n>0} div ξ = +Q²∫_{x_n=0}ξ_n,
total (Q² − λ²)∫_{x_n=0}ξ_n, so the statement is true). It is not a one-line consequence of the
library, but it is a computed value of an example mirrored by a Check, and
`altCaffarelliEnergy` is in the file only for it. If the file is to hold headline statements
alone, delete these two declarations from `Suggested.lean`; the README keeps the bullet and the
Check. If the authors regard it as the test that the definition of stationarity encodes the
free-boundary condition, it may stay: nothing in it is wrong.

## N01 — The *Needs:* line of 3.3 names the two added sections in words while the text, the Dependencies paragraph and the supplier contracts cite GeometricCurrents §§G4l and G4m

Once the two units are in GeometricCurrents, one form (the ids) would let a reader match the line
to the sections.

## N02 — 1.7 opens with an arbitrary Ω ⊆ ℝ^m and then forms a varifold on Ω × ℝⁿ

Varifolds §§1.3 and 2.2 take an open subset; say "Ω ⊆ ℝ^m open" where the graph varifold is
defined, as 1.8 does.

## N03 — In the route of the added unit G4m the decomposition with M(A) + M(B) < 2F_M^p(T) exists only when F_M^p(T) > 0

When F_M^p(T) = 0 the class T is 0 (G4h: F_M^p is a metric) and S = 0 serves; one clause would
close the case.

## Verified sound

Counts: 18 declarations of `Suggested.lean` read (10 definitions, 8 theorems); 32 README sections
and the 2 added units read; about 100 of the 124 source citations opened in the texts of 14
sources; 122 README Checks and the 4 Checks of the added units read, with the values below
recomputed; 84 supplier-section citations resolved in 13 roadmaps, each section opened and its statement read.

Headline theorems (README Summary, statements 1–4): Lipschitz extension, Rademacher, the
isometry of A_Q(ℝ) with the ordered cone, the W^(1,2) criterion and energy formula for real
values, ℱ ≤ ℱ̄ for convex integrands, the first inner variation and the half-space example are
stated; the boundary double cover (3.3), the volume spectrum (3.5) and the graph current (1.8)
are named in the module docstring as not statable, with the missing carriers (the pinned Tau
Ceti has `Distribution.IsIntegerRectifiable` on open subsets of an inner product space,
`RealFlatChain` and `Distribution.lipschitzPushforward`, which is 0 off normal currents with
compact support, and nothing modulo p). No `set_option`, no sorry'd data, no `lemma`, no
pull-request number or machine path in the README, the Lean file or the units.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `qDist`, `qDist_eq_dist_sortedValues` (1.1) | Q = 0; a ≤ b, c ≤ d in A₂(ℝ); 2[[0]]+[[1]] vs [[0]]+2[[1]] | 0 = 0; crossed minus monotone matching = 2(b − a)(d − c) ≥ 0; G = 1 with equal supports | holds | none |
| splitting of the barycentre (1.1) | T = [[0]]+[[2]], S = 2[[1]] | G² = 2 = 2 + 2·0 | holds | none |
| G_s (1.2) | (S, ±1), S = [[a]]+[[−a]]; (Q[[P]], 1) vs (S, −1); parts T⁺, T⁻ | 2a² + 2a² + 0 = (2a)²; 0 + \|S⊖η\|² + Q\|P − η\|² = G(Q[[P]], S)²; G(T, Q[[η(S)]])² ≤ G_s² | holds | none |
| `exists_qLipschitz_extension` (1.3) | m = 0; Q = 0; K = 0; B = ∅; M = 0 with B nonempty; component-wise extension of f(k) = e₁+⋯+e_k | constant extension, C ≥ 1; trivial; constant; clause guarded by `B.Nonempty`; g ≡ Q[[P]]; \|f(k) − f(j)\| = \|k − j\|^(1/2), \|g′\| = √n, g(x) = \|x\|(1,…,1) for x < 0 | holds; same as DeLellisSpadaro2011 Theorem 1.7 | none |
| two-valued sections (1.4) | [a], [b] | matchings 2\|a − b\|², 2\|a + b\|²; \|f\|² = 2\|a\|² | holds | none |
| homogeneity (1.5) | α = 0 at y = 0; square-root map, r = 1/4; value Q[[e]] at 0 | u(0) free; (4\|z\|)^(1/2)·roots of z/(4\|z\|) = roots of z; formula holds off 0, u not 1-homogeneous | holds | none |
| `IsQStronglyDifferentiableAt`, `ae_isQStronglyDifferentiableAt` (1.6) | [[x]]+[[−x]] at 0; m = 0; uniqueness of the jet for {L₁h, L₂h} | 2x²(1 + L²) ≠ o(x²); h ≡ 0 so 0 = o(0); ∏(s − ⟨ζ, L_j h⟩) determined | holds | none |
| graph current (1.8) | [[x]]+[[−x]] on [−1, 1] | boundary δ_(1,1) + δ_(1,−1) − δ_(−1,−1) − δ_(−1,1); mass 2·2√2 | holds | none |
| generalised-C¹ (1.10) | [[x]]+[[−x]]; [[0]]+[[\|x\|]]; [[√\|x\|]]+[[−√\|x\|]] | Df₁⁺ = −1 = Df₂⁻ (crosswise match); slopes {0, 1} for h > 0, {0, −1} for h < 0; four half-curves (±t, ±t²) tangent to one line | holds; agrees with MinterWickramasekera2024 Remarks (1)–(2) after Definition 1.3 | none |
| `IsQSobolevBound`, `MemQW1p`, `qDirichletEnergy`, the two theorems of 2.1 | Q = 0; m = 0; U of infinite measure, u = Q[[0]]; [[x]]+[[−x]]; square root; boundary of the cone a_i = a_(i+1) | both sides true; 0 = 0; G(u, Q[[e]]) = √Q ∉ L², so boundedness is needed; ∫(1 + 1) = 4; ∫_(B₁)\|z\|⁻¹ = 2π; ∇a_i = ∇a_(i+1) a.e. there, so ±∂_j a lies in the tangent cone and sup_T \|∂_j G(u, T)\| = \|∂_j a\| | holds | none |
| special Sobolev maps (2.2) | (w, 1); ([[x]]+[[−x]], sign x) | Dir(w ⊖ η∘w) + 0 + Q Dir(η∘w); 2 + 2 + 0 = 4 | holds | none |
| Dir-minimizers (2.3) | gluing v on Ω′ with u on Ω″ ∖ Ω′ | G(v, T) − G(u, T) ∈ W₀^(1,2)(Ω′), bounds max(ψ, ψ′), \|∂Ω′\| = 0 | holds | none |
| frequency (2.4) | square root; harmonic polynomial of degree d; Q[[c]], c ≠ 0; Q[[0]]; rescaling | r·2πr/(4πr²) = 1/2; d; 0; undefined; ρ^(2−m)/ρ^(1−m)·r = ρr | holds | none |
| nonconcentration (3.1) | Dirac family; atomless measure; circles of radius s ≤ 1 | 1 for every r; μ({p}) ≥ ε contradiction; arc in a ball ≤ 2πr | holds | none |
| 𝐅-metric (3.2) | δ_a, δ_b with d ≤ 2 and d > 2; V, 0 | f(a) − f(b) = d; 2; ‖V‖(M) | holds; test class equals `MeasureTheory.boundedLipschitzDist` | none |
| double cover (3.3) with G4l, G4m | two fillings of mass ≤ C F; disconnected M; nonorientable M, p = 2, 3, 4 | difference of mass ≤ 2C F < vol(M) is 0; four sheets; class [[M]], only 0, c = 2 with mass 2·area | holds | none |
| sweepouts, widths (3.4, 3.5, 4.1) | slices of S^(n+1); metric c²g; disjoint slices | lift from 0 to [[S^(n+1)]]; masses × cⁿ, balls of radius r/c; M(Φ(s) − Φ(s′)) → 2\|Sⁿ\| | holds | none |
| almost minimizing (4.2) | V = 0; T mass minimizing; two metrics on G_n(M) | M(T_N) ≥ 0 ≥ −ε; M(T_N) ≥ M(T); \|M(T) − ‖V‖(M)\| < ε, choose η ≤ ε | holds; the absolute form is the filed one | none |
| Allen–Cahn (4.3) | W = (1 − u²)²/4; tanh(x₁/(√2 ε)); u ≡ 0 | σ_W = 2√2/3, Guaraco's constant √2/3; εu′²/2 = W/ε, weight integrates to 1; energy vol(M)/(4ε) | holds | none |
| growth and ellipticity (5.2, 5.3) | double phase; \|z\|^p log(e + \|z\|); \|z\|^p; Marcellini along te₁ | L = max(1, ‖a‖_∞); F/\|z\|^p unbounded; p\|z\|^(p−2)(\|ξ\|² + (p − 2)⟨z/\|z\|, ξ⟩²); smallest eigenvalue p(1 + t²)^((p−2)/2) | holds | none |
| `integralFunctional`, `relaxedFunctional`, `integralFunctional_le_relaxedFunctional` (5.1, 5.5, 5.6) | p = 1; p = ∞; n = 0; F = 2z⁴ − 2z² + 1 (not convex); Maniá at u = x | gradients converge weakly in Lᵖ, sublevels closed and convex; same in L^∞; trivial; discriminant 20ν − 4 ≤ 0 iff ν ≤ 1/5, F(2^(−1/2)) = 1/2 < 1 = F(0); 1/3 − 2/5 + 1/7 = 8/105 | holds; measurability in x and continuity in z are in the signature | none |
| `hasDerivAt_integral_comp_innerVariation` (6.2) | n = 1, F(z) = z²; index check of T | T = −u′², −∫Tξ′ = ∫u′²ξ′; ∂F[Du Dξ] − F div ξ = −Σ T_(ji) ∂_i ξ_j | holds | C01 |
| remainder in 6.1 | u = \|x\|^(5/2), ξ ≡ 1 near 0 | r_t′(0) = −(5/2)t^(3/2), not O(t²) | holds | none |
| `altCaffarelliEnergy`, `altCaffarelli_halfSpace_stationary_iff` (6.2) | λ = Q; λ ≠ Q with ∫ξ_n ≠ 0; dimension 1 | (Q² − λ²)∫_{x_n=0}ξ_n = 0; ≠ 0; (Q² − λ²)ξ(0) | holds | C02 |
| area integrand (6.2) | F(P) = √det(I + PᵀP) | ∂F = F P g⁻¹, F I − Pᵀ∂F = √det g · g⁻¹ | holds | none |
| Möbius energy (7.1) | unit circle; right-angled corner | 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4; integrand homogeneous of degree −2 and positive | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HarmonicMapsDictionary §7.1 | open head of the pull request that adds it | yes: E/±1, fibre distance, norm, sign cover | earlier in the merge order |
| 1.7 | Varifolds §§2.2, 2.3, 3.1 | main | yes: v(Γ, θ), varifold of a C¹ submanifold, push-forward | |
| 1.7 | GeometricMeasureTheory §2.2 | main | yes: area of Lipschitz graphs in every codimension | used after extending each piece from M_k |
| 1.8 | GeometricCurrents §§G2, G6.1 | main | yes: integer-rectifiable currents and push-forward; associated varifold | |
| 1.8 | GeometricMeasureTheory §2.2 | main | yes: graph Jacobian √det(I + A*A) | |
| 2.1 | PDE §§1.1, 1.2, 1.6 | main | yes: `TauCeti.W1p`, W₀ spaces, traces with kernel W₀^(1,p) | |
| 2.3 | PDE §§1.2, 1.6 | main | yes: zero extension (`Wkp0.extendByZeroₗᵢ`), kernel of the trace | |
| 2.4 | PDE §1.6 | main | yes: traces on Lipschitz domains (balls) | |
| 3.1 | GeometricCurrents §§G1, G4e | main | yes: mass measure; mass measure modulo p | |
| 3.2 | Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1, 5.2 | main | yes | |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | main | yes: same test class, finite measures, value min(a, 2) on Dirac masses | |
| 3.2 | GeometricCurrents §§G4c, G4e, G6.1, G6.7 | main | yes: flat norm, flat norm modulo p, varifold of a current and of a class modulo p | |
| 3.2 | GeometricMeasureTheory Layer 5 and §7.3 | main | yes: finite perimeter, reduced boundary, Riemannian case | |
| 3.3 | GeometricCurrents §§G4e, G4f, G4h | main | yes: mass modulo 2 of the class of multiplicity one, B_n and I_(n+1) with flat metrics, continuity of ∂ | |
| 3.3 | GeometricCurrents Layer G4, the added units G4l and G4m | units of this package | yes: constancy modulo p with its converse on nonorientable sets; fillings of mass ≤ C F | ids free on main |
| 3.3 | CharacteristicClasses §1.5 | main | yes: w₁ of a real line bundle, values on the trivial and Möbius lines | |
| 3.4 | GeometricCurrents §§G4e, G4h | main | yes | |
| 3.4 | AlgebraicTopology §6.2 | main | yes: cup product, `TopCat.singularCup` | |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | open head of the pull request that adds it | yes: I(m, j) and subcomplexes | earlier in the merge order |
| 3.5 | GeometricCurrents §§G1, G4e | main | yes | |
| 4.1 | GeometricCurrents §§G1, G4e, G4h, G6.1, G6.7 | main | yes | |
| 4.1 | Varifolds §1.4 | main | yes: varifold convergence and compactness | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 | open head | yes: X(j), n(i, j) | |
| 4.2 | Varifolds §§1.3, 2.2 | main | yes | |
| 4.2 | GeometricCurrents §§G1, G4e, G4g, G4h, G6.7 | main | yes: support modulo p with spt²(2[[σ]]) = ∅ | |
| 4.3 | GeometricCurrents §G2 | main | yes: weighted coarea on rectifiable sets | |
| 4.3 | Varifolds §§1.3, 1.4 | main | yes | |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | main | yes: W^(1,p)_loc(M; F) | |
| 4.4 | Varifolds §§1.4, 2.2, 4.3, 9.1 | main | yes | |
| 4.4 | GeometricCurrents §§G6.1, G6.7 | main | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2; PDE §1.1 | main | yes | |
| 5.2 | PDE §1.1 | main | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | main | yes: Legendre condition | |
| 5.4 | PDE §1.2; SobolevMapsBetweenManifolds §1.2 | main | yes | |
| 5.5 | PDE §1.1; VariationalMethods §§1.1, 1.2 | main | yes: weak lower semicontinuity of convex norm-lsc functions | |
| 5.6 | VariationalMethods §1.2 | main | yes: `Convex.toWeakSpace_closure` on sublevels | |
| 6.1 | SobolevMapsBetweenManifolds §2.2; PDE §1.1 | main | yes: D(u ∘ Φ) = Du(Φ) ∘ dΦ for C¹ Φ with invertible derivative | |
| 6.2 | MinimalSurfaces §2.1 | main, in the folder `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces` (the README writes the citation as RiemannianGeometry/MinimalSurfaces §2.1) | yes: area integrand of graphs | used in a Check |
| 6.2 | GeometricMeasureTheory §2.2 | main | yes: area integrand of graphs | used in a Check |
| 7.1 | GeometricMeasureTheory §§1.1, 1.2 | main | yes: arclength factorization and integral | |
| G4l (added unit) | GeometricMeasureTheory Layers 3 and 4 | main | yes: BV functions; relative isoperimetric inequality for n ≥ 2 in the opening of Layer 4 (the unit treats m = 1 itself) | GeometricMeasureTheory does not consume GeometricCurrents: no cycle |

The added units: G4l and G4m are the next free ids after G4k, GeometricCurrents on main mentions
neither, no roadmap on main or open states a constancy theorem or small fillings modulo p (searched
by object), both are in the supplier's generality (any p ≥ 2, any connected open U; any
0 ≤ k < dim M), their form is that of G4k (heading, `*Needs:*`, `Checks:`), and their sources
are cited with the locators the README gives (De Pauw–Hardt Theorem 7.6, as
DeLellisHirschMarcheseSpolaorStuvard2026 line 2339 cites it; Almgren Theorem 2.4, as
MarquesNeves2017 line 429 cites it). The route of G4l was followed step by step (the jumps of φ
that are not multiples of p lie where A has multiplicity ≥ 1; residue sets of perimeter < ε).

The sentence of 4.3 about AllenCahnPhaseTransitions §1.1 (a roadmap added by an open pull
request of another author, not cited on a `*Needs:*` line) is true at that head: C², W ≥ 0,
zeros exactly ±1, W″(±1) > 0, surface tension ∫√(2W); that roadmap states no energy varifold.

Ownership: searched main and the open heads by object for Q-valued maps, Dir-minimizers, the
frequency function, sweepouts, the volume spectrum, almost minimizing varifolds, the Lavrentiev
gap, inner variations, the Alt–Caffarelli energy and the Möbius energy: no other owner.

The direction check printed `depcheck: 118 roadmaps, 530 edges, 0 problem(s)`. The check of the
needs of the sections printed `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and
UNSECTIONED all empty), reading HarmonicMapsDictionary and
PolyhedralAndCubicalComplexesDictionary at the heads of the pull requests that add them.

Filed text: 26 sections compared (the 25 definitions of board issue 41463 and its rules); departures: none. The rows `corrected: F01` (2.4, the frequency of the zero map), `corrected: N01` of the third design review (5.5, Check 1) and `corrected: N01` of the fourth (6.2, Check 1) were checked against those remarks and against the mathematics (the instances are in the table above); the citation of TotalCurvatureAndFaryMilnor, which no roadmap on main, in the merge order or among the open heads bears, is recorded as refused and its content is carried by GeometricMeasureTheory §§1.1–1.2.

## Not verifiable

- OHara1991, HutchinsonTonegawa2000, DePauwHardt2014 (Theorem 7.6) and Almgren1962 (Theorem 2.4):
  recorded as uncertified; only the passages of the sources that cite them were opened.
- Bishop2025 (1.1): the extraction is OCR and the display is illegible; the locators (1.1),
  Theorem 1.2 and Definition 8 exist, the formula was not compared.
- ChanFernandezRealFigalliSerra2026: OCR; (3.2)–(3.3), Definitions 3.1 and 10.1 were read through
  it, symbols partly garbled.
- GasparGuaraco2018 "Section 1 and Theorem 6", LiWang2025, Bellettini2025 and HeWentworthZhang2026,
  cited only for what lies outside the roadmap or as consumers: not opened.
- Elaboration: no Lean was run; the elaborated types the worker recorded were read for the eight
  theorems and agree with the README statements.
- The remark in 1.3 that the cone extension (1.10) gives a constant independent of n for Q = 1 was
  read against the proof of Lemma 1.8 (DeLellisSpadaro2011 line 541–561) but not re-derived.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, (3.41), printed page 45: the source says an α-homogeneous map on the ball of radius ϱ equals |y|^α times its value at ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects nothing.
- **Error** in DeLellisSpadaro2011 at Theorem 3.15, printed page 45: the source says the frequency of a Dir-minimizer not vanishing near x is a positive function; it should be nonnegative, a nonzero constant map having frequency 0; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c791452e6d1f160e0d45dbfdba013e71433c1763", "job": "RT-GeometricCalculusOfVariationsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
