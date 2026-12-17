<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37153#issuecomment-7802709876 -->
Review (claude) of ab89db1

Verdict: accepted

**Source independence:** 24 passages compared with 1 source (16 files of it read this round), none shared (the source is Lean code without prose; the README uses its terminology, as it says, and none of its identifiers); largest share AAC26, 42 of 42 locators; contents compared with the folder structure of AAC26: independent.

**Research link:** none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, 2026, readable edition by Sutherland), a machine-written Lean development whose project folders concern abc, Roth, the subspace theorem and class groups. This rests on the source's folder names and the README's list of planned consumers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. All twelve remarks of the first round are repaired, and the passages the repairs changed or added survived the instances I computed. The supplier sections were resolved again at their current heads, the fifteen sampled targets were checked against the source or recomputed, and the supply direction is clean. There are two small corrections and two format notes, none blocking; the two statements this design shares with ContinuousRankLatticesAndFiltrationsPartII are recorded for the human reviewers.

## C01 — The locator of 1.5(b) names the file that builds the map on L² points, and not the file that proves it preserves the distance

A reader who opens CG/L2Point.lean for 1.5(b) finds the construction of the image of an L² point under a map preserving ⊓, val, the shifts and the base (AAC26, CG/L2Point.lean, line 84 of the extraction), and no statement about d. The isometry is the last theorem of CG/Isometry.lean (line 68 there). The statement is correct and the route is the README's own, so nothing depends on this. Cite both files for (b): "CG/L2Point.lean and CG/Isometry.lean for (b)". The plan's locator for 1.5 has the same two names without Isometry.lean.

## C02 — Layers 11–13 state the source's results for closed systems over R, and the text says that the source is over ℤ only for Layers 4–10

The note under 4.1 says that the source states closed systems over ℤ and that "nothing in Layers 4–8 uses a property of ℤ"; 9.1 and 10.1 say the same for themselves. Layers 11–13 fix "a closed system over R" and cite the source without that remark, although the source's realisations, places and local heights are stated for its closed systems over ℤ, and 13.3(b), (c) for integer matrices (AAC26, FH/BoundedDegree.lean, the statements at lines 142 and 160; SRI/GeometryPlace.lean, line 29). A reader comparing 13.3 with its locator sees a wider statement than the file has and no sentence that says so. I checked the routes of 11.1–11.4 and 13.1–13.4: none uses a property of ℤ (they use 3.2–5.4 and the axioms only). Extend the note of 4.1 to "Layers 4–8 and 11–13", or add the sentence to the locator lines of Layers 11–13.

## N01 — The indexing of the finite-step case in the route of 11.2

"If s is ⊤ up to β₁, takes values S_i on (β_(i−1), β_i]" leaves the first interval without a left end, and the sum G = Σ_i scale_(−β_i)(r(S_i)) gives the stated log index only if it includes the term shift_(β₁)(o). Reading S₁ = ⊤ with β₀ = −∞ makes everything consistent (for 1_ℓ: G = o + scale_(−1)(r(ℓ)), log index 0 + 1·(1/2)). Would "s = S_i on (β_(i−1), β_i] for i = 1, …, p, with S₁ = ⊤ and β₀ = −∞" do?

## N02 — The rate is finite, and at most card ι, for every closed subspace

4.2 now defines rate(S) = rel(S, scale_1 S) for every closed S, the Conventions call the rate real, and 5.2(d) proves the bound rate ≤ card ι only inside some scale_(−t)(o^ι). The bound holds for every closed S: by (C3), trunc_φ(scale_1 S) = scale_1(trunc_(φ−1) S) ⊇ scale_1(trunc_φ S), so rel(trunc_φ S, trunc_φ scale_1 S) ≤ ind(A) − ind(scale_1 A) = card ι for the lattice A = trunc_φ S, and 4.3(a) takes the supremum. One sentence in 5.2(d) would make "real" true as read.

## Questions for the author

- The first round's question stands: no closed system satisfying the scalar condition at a prime is exhibited, so 7.2 at v = v_ℓ, 9.3(a) and 9.4 over F_P have no instance in the text. The repair report answers that local systems at primes belong to later roadmaps of the family. Would a sentence in 7.2 or in the Scope say so, so that a reader does not look for the instance here?

## Verified sound

**The repairs of round 1, one by one.**

- F01 (the two intervals in the route of 6.1(b)): repaired. The route now reads "would need qE = E on (−∞, −v(q)] and qE = 0 on (−v(q), 0], so E = 0". Recomputed with scale_t[V] = [V_(·+t)]: scale_v(o) is E where ω + v ≤ 0.
- F02 (the bound in 13.5): repaired. "abs(h(S, n)) ≤ card ι·max(rel(n, o), rel(o, n)) for S pure in ι coordinates by 13.2(a), (d), and here S = r(y_β) has one coordinate." From 13.2(d) with n′ = o and with the roles exchanged, and h(S, o) = 0. The new Check (S = o², n = scale_c(o): abs h = 2c = 2·max(0, c)) is correct.
- C01 (locators of Layer 2): repaired. 2.1 cites CG/OfApply.lean and CG/AddBound2.lean, 2.2 and 2.3 cite CG/IntegralIdentityIdentity.lean, 2.4 reads "No source". I opened IntegralIdentityIdentity.lean (the complete CAT(0) instance, the geodesic point as least upper bound, affinity of val, level sets assumed nonempty), AddBound2.lean (the mean-value step uses `exists_hasDerivAt_eq_slope`) and OfApply.lean (the stepwise bound).
- C02 (the Check on the base in 1.5): repaired. The swap is now "The shifts must be preserved"; the new witness f(a, b) = (a + 1, b − 1) preserves min, a + b and the shifts and sends (0, 0) to (1, −1), whose second coordinate is not 0.
- C03 (three Checks that tested nothing): repaired. 13.3 "Three lines" (left side 0 or −1/2, right side 0), 13.3 "(c) for the diagonal" (h(t·o, shift_c o) = c against 2c for o²), 12.4 "Λ-equivariance alone is not enough" (σ = g = shift_c: (shift_c y)° = y°, so ev(σy) has log index 0 and g(ev y) has log index c).
- C04 (planned roadmaps in the present tense): repaired. "The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them", with "would" throughout.
- C05 (the reason for stating 12.1 here): repaired, differently. The locator paragraph of 12.1 and "Owned here" give the reason from the scope of CATZeroSpaces and the form 12.3 needs; the Scope now names the two statements shared with ContinuousRankLatticesAndFiltrationsPartII (see the duplication audit).
- N01–N05: applied (the numbering table has a heading that says what it maps; the Summary's gloss of a real-valued lattice has the monotone-sequence condition; the shift line is reparametrised to unit speed; 5.2(d) extends the rate; the manifest's `cited_for` has the 42 sections whose locator cites AAC26 and none of 2.4, 4.5, 6.1, 6.2, 12.5).

**Dependency check.** Output:

    candidate: LatticeSystemsWithRealScalingAndPlaces is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrations (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 144 edges, 0 problem(s)

No UPWARD or CYCLE line. The suppliers are ContinuousRankLatticesAndFiltrations (earlier in the merge order, now an open roadmap pull request, read at its head) and CATZeroSpaces (on main; its open revision keeps 1.1, 3.1 and the scope sentence on the boundary at infinity). Neither is on the excluded list. No `gap:` token, no "must provide" line, no supplier addition planned.

**Principles.** No route-specific shortcut (closed systems over any commutative ring, restriction of scalars as 4.5, the coefficient changes of 9.3 over ℤ because the scalar conditions are); no re-planned roadmap; no algorithm; no copied passage (the source is Lean code). There is no Lean file at the design stage, so no `sorry`'d data or `set_option`; this lane does not elaborate.

**Adversarial table** (the sampled targets, the headline theorems, the passages the repairs changed or added, and the sections with no source).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | ℝ² with shift_s(a, b) = (a + s, b); ℤ; rank 0 | val(shift_s) = a + b + s, base (0,0) ≤ (s,0); no automorphism of ℤ raises val by 1/2; val(base) ≤ val(shift_1 base) = rank | holds | none |
| 1.2 Check | (a, b) in the flow in one direction | rel((a,b), shift_r o) = max(a − r, 0) + max(b, 0); rel(o, shift_r(a,b)) = max(−a − r, 0) + max(−b, 0); integrable iff b = 0 | holds | none |
| 1.4(c), (d), (e) | shift_s F against F; F = shift_(−φ)o, G = shift_φ o, rank 1 | d(shift_s F, F)² = s²·rank; ρ_FG(δ) = 0 = ρ_GF(δ) puts μ on [−δ, δ]; d² = 4φ² = 2φ·2φ = δ·rd | holds | none |
| 1.5(a), (b) | ℝⁿ coordinatewise; swap; f(a,b) = (a+1, b−1) | (max(f,g) − h)² + (min(f,g) − h)² = (f − h)² + (g − h)²; swap sends (1,0) to (0,1), not L²; f sends (0,0) to (1,−1), not L² | holds | locator, C01 |
| 2.1(b), 2.2 (headline 1) | H = F, G, γ(τ); three lines of K² | d(F, M_τ)² ≤ τ²D²; at γ(τ): (1−τ)τ²D² + τ(1−τ)²D² − τ(1−τ)D² = 0; K²: 1/4 ≤ 1/2 + 1/2 − 1/4 | holds | none |
| 2.3(b) | rank 0; rank > 0 | X = {o}, level set at c ≠ 0 empty; shift_(c/rank)(o) has val c | holds | none |
| 2.4(a) | join of two members; shifts; const_e; c = 0 | val(x_b ⊔ y_b) = val x_b + val y_b − val(x_b ⊓ y_b) → the value at a as b ↑ a, so the pointwise join is left-continuous; val(shift_s y) = val(y) + c·s; val(const_0) = ∫(c·1_(a≤0) − c·1_(a<0)) = 0; c = 0 gives one point | holds | none |
| 2.4(b) | y against const_0; x against y | rel(y, shift_r const_0) = ∫_(a>r) val(y_a) da, integrated over r > 0: ∫_0^∞ a·val(y_a) da (condition (5)); rel(const_0, shift_r y) = ∫_(b≤−r) (c − val y_b) db (condition (6)); ρ_xy(r) = ∫ rel(x_a, y_(a−r)) da = I(x, y, r); val(x) = ∫_0^∞ val x_a − ∫_(−∞)^0 (c − val x_a) = m(x) | holds | none |
| 3.2, 3.3(b) (headline 2a) | E = K, ι = 2: A = K² to 0, ℓ on (0,1]; j first inclusion, p second projection | ind A = 1; ℓ = K ⊕ 0: ind(j⁻¹A) + ind(pA) = 1 + 0; ℓ diagonal: 0 + 1 | holds | none |
| 4.1 | the system of 6.1, axiom by axiom | (C3): both sides are S_(·+t) plus E^ι on (−∞, −φ]; (C4): trunc_φ S is E^ι on (−∞, −φ]; (C5): two lines give rel(trunc_φ S, trunc_φ S′) = φ ↑ ∞; (C6): S_n = S_(n+1) on (−n, ∞) glue | holds | none |
| 4.2 | v(1), v(−1), sign; ℓ = 4 | v(1) = 2v(1); −v(q) = ind(scale_(v(q)) o) ≤ 0; multiplicity of 4 in 2 is 0 and in 4 is 1, so o = 2·(2·o) = scale_1(o) with ind −1 | holds | none |
| 4.5 | ℤ → ℚ on the field system; (L3) with ts = 1 over R′ | ℤ·(1,0) is not distinguished; the images of t, s in R still satisfy ts = 1 | holds | none |
| 5.2(c), (d), 5.4 (headline 2b) | S = K² on (−∞,−1], ℓ on (−1,0]; X = scale_(−t)(S) | N_S(φ) = φ, then 2φ − 1; rel(S, scale_1 S) = 1 + 1; rate(o^ι + X) = card ι since o^ι ⊆ o^ι + X ⊆ scale_(−t)(o^ι), so rate(o^ι ∩ X) = rate(S) | holds | note N02 |
| 6.1(a), (b), (c) | (L3) for s⁻¹A with ts = 1; (L4); E = K, v(q) = 1; closed [V] ⊆ o^ι | s⁻¹(0) = ker s = 0; an integrable decreasing integer-valued function vanishes eventually; scale_1(o) is K on (−∞, −1], so qK = K and qK = 0; ∫(len V_ω − len V_(ω+1)) telescopes to len V_(−∞) | holds | none |
| 7.1, 7.2 (headline 2c) | t = (1,2)ᵀ; p = [[1,1],[1,−1]]; ι empty; v = 0 | s = (1,0), st = 1; q·K = s(tK) = 0 forces K = 0; rel(o, scale_v o) = v by (L5), (L6); det −2: v₂ = 1, v₃ = 0; empty: v(1) = 0; rel(o^ι, pY) = v(det p) + rel(p·o^ι, pY) | holds | none |
| 9.3 | E = ℚ over ℤ; E = ℤ/4 | qx = qy with y ∈ scale_1(o), x − y ∈ o ∩ ker q = 0; qX′ = X′ and q bijective give q⁻¹X′ = X′; ℤ/4: 2 not bijective, module not killed by a prime | holds | none |
| 11.1 | r(⊤), r(⊥); the realisation through ℓ₀ | lr(r(⊤)) = 1 = lr(o), lr(r(⊥)) = 0, with 5.3(e); lr = 1/2 = val(ℓ), r(ℓ₁ + ℓ₂) = o ≠ r(ℓ₁) + r(ℓ₂) | holds | none |
| 11.2 | const_c; 1_ℓ; the step G_(i−1) ∩ scale_(−β_i) r(S_i); s ≡ ⊤; a closed upper bound U | lub of shift_β(o), β ≤ c, is shift_c(o), ind c; ind = 0 + 1·(1/2); the intersection is scale_(−β_(i−1)) r(S_i) by purity inside shift_(β_(i−1))(o); rel(shift_β o, o) = β unbounded; M ⊆ n(s_a) ⊆ trunc_(−a)(U) for all a | holds | note N01 |
| 11.4 (headline 3a) | y′ = const_0; the two realisations of K² | r(y_a ⊔ ⊤) = o = r(y_a) + o, r(y_a ⊔ ⊥) = r(y_a); rel(F, shift_u G) = ind F − ind(F ∩ shift_u G) ≤ I(y, y′, u); distances 1 = 1 and 0 < 1 | holds | none |
| 12.1 | ℝ at speed c; tripod; speed 0 | f_t(n) = cn − n²/(2t); (ct − d)(ct + d)/(2t) → c·busemann; tripod: (t² − (s+t)²)/(2t) → −s; c = 0: −d(n, γ0)²/(2t) → 0 | holds | none |
| 12.2 | y = 1_ℓ in K²; σ = g = shift_c | m = 1/2, ev(1_ℓ) is K² to −1/2, ℓ to 1/2, norm² = (1/2)(1/4) + (1/2)(1/4); d(ev ξy, ev ξ′y) between abs(ξ − ξ′)·‖y°‖ and itself; ind ev(shift_c y) = 0 ≠ c | holds | none |
| 12.3 (headline 3b) | Reshetnyak at (n′, n, γt, γ′t); y = 1_ℓ, z = 1_(ℓ′) | combination ≤ d(n, n′)·d(γt, γ′t)/t ≤ d(n, n′)·d(y°, y′°); f_t(ev z) ≥ M − ‖z°‖²/(2t); M(y°, z°) = (1/4 + 1/4 − 1)/2 = −1/4 | holds | none |
| 12.5 (headline 4) | E = K, K² | scale_(−β) r(y_β) is y_β on (−∞, β]; the bound is [ω ↦ y_ω] | holds | none |
| 13.1 | S = r(ℓ), n = [K² to −1/2, ℓ′ to 1/2]; the identity of (a) | B = rel(P, S) − rel(P, A ∩ P) from the two chains through A ∩ S; B_(1/2) = 1/4 − 0 or 1/4 − 1/2; bound rel(A ∩ P, S) ≤ rel(A ∩ P, o^ι) since A ∩ P ∩ o^ι ⊆ S | holds | none |
| 13.3 | three lines; t = (1,1)ᵀ, s = (1,0); o² and the first projection | (a): 0 or −1/2 against 0; (c): tS ∩ scale_u(o^κ) = t(S ∩ scale_u o^ι), h(t·o, shift_c o) = c; (b): 2·ind n ≤ ind n + ind n | holds | attribution, C02 |
| 13.4 | x = scale_φ o, x′ = scale_(−φ) o; x = shift_c o, x′ = o | integrands vanish for r ≥ φ; x ⊆ shift_φ o ⊆ shift_(2φ) x′; 4φ² = 2φ·2φ; rel = c = d | holds | none |
| 13.5 bound | S = o², n = scale_c o; S = o | abs h = 2c against 2·max(0, c); c against c | holds | repaired |
| 6.1(b) route | E = K, v(q) = 1 | scale_1(o) = K on (−∞,−1], 0 on (−1,0]; q·o = qK on (−∞,0] | holds | repaired |

**Supplier citations** (all sections; each resolved at the supplier's current text).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.1, 2.4 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | conditions (i)–(iv); rel(a, b) = 0 exactly when a ≤ b |
| 1.2, 1.4, 2.1, 2.2, 5.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | triangle inequality for rel, val 1-Lipschitz, joint Lipschitz (c) |
| 2.1, 2.2, 2.4, 5.4, 11.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed joins, (c) completeness, (d) distributive law |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations 1.4 | yes | yes | (a) modules of finite length |
| 2.4, 6.2, 11.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (1)–(6) |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | constants, one-step filtrations, shifts |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation as a reparametrisation |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | rank measure with μ_x([a, ∞)) = val(x_a) |
| 2.4, 6.2, 11.2, 11.4, 12.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | m, M and the symmetry (b) |
| 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | measures of dilated filtrations |
| 2.4, 6.2, 11.2, 11.4, 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | I, d, (b) and (c) |
| 1.4 | ContinuousRankLatticesAndFiltrations 5.3 | yes | yes | the route of the triangle inequality |
| 11.4, 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) density of finite-step filtrations |
| 12.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (d) centring at total rank 1 |
| 3.1, 4.5, 6.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems over a commutative ring |
| 3.1, 3.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | direct sums, products, powers |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms and actions |
| 3.1–3.3, 4.1, 4.3, 5.1, 5.2, 6.1, 7.1, 9.1, 9.2, 10.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), strict, complete, the contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank of a finite-mass system |
| 11.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) a continuous rank lattice |
| 10.1 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | completion |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving actions |
| 9.1, 11.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotient A/B with rel(A, B) < ∞, finite mass not assumed |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete space |
| 2.3, 12.2 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets, for every geodesic segment |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean; extends the geodesic-space class, no completeness field), `TauCeti.IsGeodesicSegment.dist_sq_le` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (same file), `TauCeti.IsGeodesicSegment` (Topology/MetricSpace/Length.lean; a curve ℝ → X read on [0, 1], which is why 2.2(b) extends M_τ constantly), `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean), `TauCeti.convexAlongGeodesics_dist_sq` (Analysis/GradientFlow/GeodesicConvex.lean), `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (Topology/MetricSpace/Busemann.lean; the supremum of t − d(γ t, x), as the Conventions say). Mathlib: `StieltjesFunction.measure`, `MeasureTheory.Measure.ext_of_Ioc`, `MeasureTheory.lintegral_iSup`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.lintegral_prod`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `ConvexOn.continuousOn_interior`, `ConvexOn.monotoneOn_rightDeriv`, `exists_hasDerivAt_eq_slope`, `Module.length_eq_add_of_exact`, `Submodule.exists_smith_normal_form_of_rank_eq`, `padicValInt.mul` (with the prime as a `Fact`), `Matrix.adjugate_mul`, `Matrix.det_diagonal`: all found.

**Sources: the seeded sample.** The author flagged no locator as unverified. Read at the locators, in AAC26:

- 1.1: SS/MeasuredSystems/RealValuedLattice.lean (the class: rank, the order isomorphisms, the flow law, val of a shift, the base) and CG/L2Point.lean (shift_0, inverse, rel preserved, rank ≥ 0). Confirmed.
- 1.4: CG/Isometry.lean (the metric, the measure with d² = ∫a², the bound rd ≤ rank^(1/2)·d, continuity of val, the shift formula, the bound δ·rank^(1/2)), CG/AddBound.lean (monotonicity, subadditivity, reflection, convexity, integrability). Confirmed; the refinement d² ≤ δ·rd in (e) is the README's and was recomputed.
- 1.5: CG/SubmoduleEqTop.lean (meet and join are L² points, the join inequality), CG/L2Point.lean and CG/Isometry.lean for (b) (C01).
- 2.4, 4.5, 12.5: "No source"; recomputed (table above).
- 4.1: LSD/ClosedSubmoduleSystem.lean. The seven groups of axioms, purity, the local rank, both scalar conditions. Confirmed, over ℤ as the README says.
- 7.2: GBE/RelEqPadicValInt.lean. Injective integer matrices have trivial kernel on closed subspaces and preserve rel; the determinant formula and the formula for pY. Confirmed, in the source for a place at a prime; the README's version for a function v was recomputed.
- 9.3: FMS/Lift.lean, the two closing theorems (the reduction over ℚ under the trivial condition and over ZMod P under the condition at a prime P). Confirmed.
- 11.1, 11.2: FH/CmpPure.lean (the data of a realisation, r(⊤) = o, r(⊥) = 0, existence of the bound with its log index, uniqueness, monotonicity, translation, comparable joins), SRI/ExistsIsLUB.lean (monotone limits of lattices, existence of bounds). Confirmed.
- 12.2: SRI/GeometryPlace.lean (the structure, the 1-Lipschitz map, log index = first moment, translation, the point at centred filtrations, the level set), CG/IsClosedConvexNonempty.lean (the predicate). Confirmed.
- 13.1, 13.3, 13.4: FH/BoundedDegree.lean (monotone bounded bracket, the formula of 13.1(a), stabilisation, the bound of 13.1(c), the three inequalities of 13.3, squeezed lattices, approximation, rel ≤ d, and the constant 4φ). Confirmed, with integer matrices in 13.3 (C02).

**Duplication audit.** Searched by object (shift lattice, L² point, log index, squared Busemann limit, local height of a pure subspace) in the pinned Mathlib and Tau Ceti, the roadmaps on main and the open roadmap pull requests: no other owner. The one overlap is with ContinuousRankLatticesAndFiltrationsPartII, which is a package on the board and neither on main nor an open pull request: its 3.1 states the squared Busemann limits (for rays in a pseudometric space, with concavity and the inequality on CAT(0) spaces) and its 7.2(a) states that the L² filtrations form a Hadamard space. Here these are 12.1 and 2.2 with 2.4. That roadmap is later in the order and cannot be cited from here, so the two notions are stated here: this is a notion moved down, recorded as the rule asks, and the Scope says so in its own words ("Two of its statements are also made here"). ContinuousRankLatticesAndFiltrations names this roadmap as the owner of shift lattices, lattice systems, closed systems and places, and RealisationOfMatrixRankFunctionals lists lattice and closed systems as this roadmap's.

Overlap check: read ContinuousRankLatticesAndFiltrations (open), CATZeroSpaces (main and its open revision), InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary; nothing shared.

**Completeness.** Every target has its hypotheses, a route or a named outline, a `*Needs:*` line and a locator or "No source"; every layer its dependencies. The organisation is the roadmap's own: the layers draw on the source's folders in mixed order, and the order is forced (3 needs 1; 4 needs 3; 5 needs 4; 9 needs 5 and 7; 11 needs 5; 12 needs 2 and 11; 13 needs 12). All named roadmaps in the Scope exist (on main, or as an open pull request for MetzlerMatricesAndPositiveSystems), and ClassicalArithmeticCompletion 3.3 and 3.40 are the Smith decompositions.

**Headline theorems** (from the Summary, each tested against its section): the Hadamard space of L² points with its geodesic points (2.1, 2.2); the shift lattice of a lattice system (3.2), modularity, rank–nullity and saturation of the rate (5.2, 5.4), determinants (7.2); the map y ↦ n(y) and the pairing (11.4, 12.3); real filtrations of a module of finite length (6.1, 6.2, 12.5). Same hypotheses in the Summary and in the sections. No Lean file at this stage.

Downstream use: reduction under the trivial scalar condition (named consumer; 9.1–9.3), 5 clauses: closed system over ℤ → 4.1; trivial scalar condition → 4.2; finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1; the embedding e and the map ρ → 9.1, 9.2; coefficients in ℚ → 9.3(b).

Downstream use: the closed system around a lattice system (named consumer; 10.1), 4 clauses: lattice system over R → 3.1; chain and tails → 3.1; closed system → 4.1; the isomorphisms e_ι with their compatibilities → 10.1.

Downstream use: local heights compute the pairing (later roadmaps; 13.5), 6 clauses: place → 12.2; realisation → 11.1; finite-step filtration → ContinuousRankLatticesAndFiltrations 3.2; n ∈ X with ind n = 0 → 3.4, 3.2; b_y → 12.3; h → 13.1.

Source independence: 24 passages compared with 1 source (16 files of it read this round), none shared (the source is Lean code without prose; the README uses its terminology, as it says, and none of its identifiers); largest share AAC26, 42 of 42 locators; contents compared with the folder structure of AAC26: independent.

Research link: none found in the refereed literature. The README names no published result; its one source is AAC26 (Alpöge, Anonymous and Claude, 2026, readable edition by Sutherland), a machine-written Lean development whose project folders concern abc, Roth, the subspace theorem and class groups. This rests on the source's folder names and the README's list of planned consumers.

## Not verifiable

- The four outlined routes (2.1(b), 10.1, 13.3(a), (b), 13.5) were checked on instances and against the source's statements, not step by step; the source's proofs of them run through further files.
- The source's statement behind 10.1 (TFR/SubEqApp.lean) and the remark in 12.3 that the source has (c) and (e) only at log index 0 were not reopened this round; the first round read the former.
- The licence of AAC26 (Apache-2.0 in the manifest) was not opened.

## Source issues

- **Gap** in AAC26 at LSD/ClosedSubmoduleSystem.lean, the scalar condition at ℓ: the source states the condition for an arbitrary natural number ℓ; it should require ℓ prime, since for ℓ = 4 no closed system satisfies it; affects nothing.

## For the human reviewers

- **Scope.** The only source is AAC26, a machine-written, unrefereed Lean development (the manifest's `version_note`). No refereed text is cited for any headline theorem, and I found none for shift lattices or closed systems.
- **Scope.** The named consumers (RealisationOfMatrixRankFunctionalsPartII, EntropyProfilesAndGaussianModelsPartII) exist nowhere; the README calls them planned.
- **Ownership.** ContinuousRankLatticesAndFiltrationsPartII (board package) states squared Busemann limits (its 3.1) and the Hadamard property of L² filtrations (its 7.2(a)); this design states both (12.1; 2.2 with 2.4) and is earlier in the order. Which roadmap keeps them is yours to settle.
- **Licence.** The manifest records AAC26 as Apache-2.0 from its NOTICE file; I did not open that file. The README reuses the source's terminology and none of its identifiers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab89db19002ba07cb7c00dd937a60b2de8c3f814", "job": "REV-DESIGN-LatticeSystemsWithRealScalingAndPlaces~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
