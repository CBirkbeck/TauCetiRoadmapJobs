<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43582#issuecomment-8020181064 -->
Review (claude) of 21a5964

Verdict: needs_changes

**Source independence:** 12 passages compared with 9 sources, none shared beyond formulas and standard names; largest share DeLellisSpadaro2011, 24 of about 106 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, its material being spread over 1.1, 1.3, 1.5, 1.6, 1.9, 2.1, 2.3 and 2.4 among other sources.

**Research link:** the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

1. **F01** (P2) In 1.3 the case Q = 1 of the Lipschitz extension is given to componentwise extension by `LipschitzOnWith.extend_real`, which proves neither the constant C(m, Q) nor the sup bound

   The Lipschitz extension bullet of 1.3 (lines 213–217) states an extension with Lipschitz constant at
   most C(m, Q) Lip(f), a constant that does not depend on the dimension n of the target, and the bound
   `sup G(f̄, Q[[P]]) ≤ C(m, Q) sup_B G(f, Q[[P]])` for every P. Its route ends "for Q = 1,
   componentwise extension by Mathlib `LipschitzOnWith.extend_real`", and the Mathlib entry of the
   supplier contracts (line 1364) lists that lemma for "the case Q = 1 of Lipschitz extension (1.3)".
   An implementer who follows this proves a weaker statement and is then stuck at the base of the
   induction: a library lemma is cited for a statement it does not make.

   How I know. Componentwise extension of a map into ℝⁿ gives the constant √n Lip(f), and no better.
   Instance, with m = 1 and any n: B = {0, 1, …, n} ⊆ ℝ and f(k) = e₁ + ⋯ + e_k ∈ ℝⁿ. Then
   |f(k) − f(j)| = |k − j|^{1/2} ≤ |k − j|, so Lip(f) = 1, and each component f_i = 1_{k ≥ i} has
   Lipschitz constant exactly 1 on B. The extension of `extend_real` is
   g_i(x) = min_k (f_i(k) + |x − k|). On every interval (k − 1, k) each g_i has slope ±1 (slope 1 on
   (i − 1, i), a tent between two equal values elsewhere), so |g′| = √n there: no constant C(1, 1)
   bounds it for all n. For x < 0 one gets g(x) = |x|(1, …, 1), which is unbounded although
   sup_B |f| = √n, so the sup bound fails as well. The source says the same in the proof of its
   Lemma 1.8 (DeLellisSpadaro2011 line 527): the easy extension has constant √n Lip(f), and the
   constant-preserving one is Kirszbraun's theorem. Neither pinned library has Kirszbraun's theorem
   (searched by name in both).

   The statement itself is true and needs no library input for Q = 1. The cone formula (1.10) of the
   proof of DeLellisSpadaro2011 Lemma 1.8 applies as it stands when Q = 1 (the sheets never separate,
   so its second case always holds): for h on ∂B₁ and P = h(x₀),
   f(x) = |x| h(x/|x|) + (1 − |x|) P has Lip(f|∂B_r) = Lip(h), radial Lipschitz constant at most
   max |h − P| ≤ 2 Lip(h), and |f(x) − P′| ≤ max_{∂B₁} |h − P′| for every P′; none of these depends on
   n. The Whitney argument then gives the theorem for Q = 1 as for every Q.

   Smallest change: replace the last clause of the route by "for Q = 1 the cone extension of
   DeLellisSpadaro2011 Lemma 1.8, (1.10), applies unchanged, so Kirszbraun's theorem is not needed;
   componentwise extension by Mathlib `LipschitzOnWith.extend_real` gives only the constant
   √n Lip(f) and no sup bound"; in the Mathlib entry of the supplier contracts say what the lemma is
   used for (the real-valued case), or drop it from that entry and from the Needs line of 1.3 and the
   plan's prerequisites of 1.3 if nothing else uses it. Tested on the instance above: on the ball
   containing B the cone construction and the skeleton induction give a constant independent of n,
   where the componentwise extension gave √n.

**Summary.** Both findings of the second round are repaired, and so are its two small corrections
and three format notes; the repairs introduced no error. One passage that neither earlier round
computed needs a change of one clause: the route of the Lipschitz extension theorem in 1.3 gives its
case Q = 1 to a Mathlib lemma that does not provide it (the constant it gives grows like √n, and it
gives no sup bound). Everything else was recomputed and holds, at all fifteen sampled locators as
well. There is one small correction and two format notes, none blocking.

## C01 — 4.1 uses the 𝐅-metric of 3.2 and the varifold of a cycle modulo 2, and its Needs line lists neither

The second Check of 4.1 (lines 864–869), as repaired, says the slices are "continuous in the
𝐅-metric (3.2)", and the definition of K(S) and of the image sets (lines 851–857) takes varifold
limits of |φ_i(x)|, the associated varifold of GeometricCurrents §G6.7 by the Conventions. The
Needs line of 4.1 (lines 874–875), the Dependencies of Layer 4 and the plan's prerequisites of 4.1
list §§3.1, 3.4, 3.5 and GeometricCurrents §§G1, G4e, G4h, so 4.1 can be scheduled before either is
available. Add GeometricCurrents §G6.7 to the three places, and §3.2 as well (or say in the
Dependencies that the second Check is its only use). No cycle arises: 3.2 needs nothing of Layer 4.

## N01 — The first Check of 6.2 says the inner variations of a harmonic function are "outer variations along −⟨ξ, ∇u⟩", which is the sign for the convention u ∘ Ψ_t⁻¹; along u ∘ Ψ_t, the convention of 6.2, the direction is +⟨ξ, ∇u⟩. Both vanish, so the Check holds; name the convention as the second Check of 6.2 does.

## N02 — 3.2 defines 𝐅 on currents of 𝐈_k(M; G) for every k, while the varifold 𝐅 it uses is set up for n-varifolds and a metric on G_n(M); say "for the Grassmann bundle G_k(M)" or restrict the sentence to k = n, the only case used.

## Earlier findings, one by one

| Earlier remark | Repaired passage | Result |
|---|---|---|
| F01 "continuous in mass" in the second Check of 4.1 | "form a sweepout, continuous in the 𝐅-metric (3.2), hence in the flat topology, and without concentration of mass … It is not continuous in mass: for s ≠ s′ the two slices are disjoint, so `M(Φ(s) − Φ(s′)) = \|Sⁿ\|((1 − s²)^{n/2} + (1 − s′²)^{n/2})`" | repaired; recomputed (row below). The pattern occurs nowhere else: the Checks of 3.3, 3.4 and 3.5 and Summary statement 2 claim flat continuity only |
| F02 O(t²) remainder in C¹ in the second Check of 6.1 | "u ∘ Ψ_t⁻¹ = u − t⟨ξ, ∇u⟩ + r_t with r_t supported in spt ξ and o(t) in C¹ … The remainder is O(t²) in C¹ when D²u is Lipschitz, but not for every u ∈ C²: for u(x) = \|x\|^{5/2} … r_t′(0) = u′(−t) = −(5/2)t^{3/2}" | repaired; recomputed (row below). No other remainder estimate in the text |
| C01 sentence of 1.6 on generalised-C¹ maps | 1.10, second bullet: "A generalised-C¹ map whose one-sided derivatives match crosswise at the points of C_f … is C¹ in the sense of 1.6"; 1.6 keeps a pointer outside its Needs line | applied; the bullet agrees with MinterWickramasekera2024 Remark (2) after Definition 1.3 (line 644), and I checked the implication (row below) |
| C02 HarmonicMapsDictionary §4.3 in a Check of 6.2 | Layer 6 Dependencies: "The last Check of 6.2 compares the energy–momentum tensor with the stress–energy tensor of HarmonicMapsDictionary §4.3; that Check is the only use of the section" | applied |
| N01 W^{1,q} against W^{1,p} ∩ W^{1,q} | Summary statement 3 and the first Check of 5.5: "for w ∈ W^{1,p}(U) ∩ W^{1,q}(U) … when U has finite measure the intersection is W^{1,q}(U)" | applied |
| N02 potential and closedness in the second Check of 4.3 | "for the potential of the first Check, whose local maximum is γ = 0 with W(0) = 1/4, the constant 0 on a closed M has energy vol(M)/(4ε)" | applied |
| N03 letters in 6.2 | u : Ω → ℝ^N throughout 6.2; area Check for maps Ω ⊆ ℝⁿ → ℝ^N | applied; formula recomputed (row below) |

## Adversarial table

Rows for the passages the repairs changed, the fifteen sampled targets, the Summary statements, the
target of R01, and the sections the second round's table did not carry (1.1, 1.3, 1.4, 1.9, 1.10,
5.1–5.4). The second round's rows with computed values are relied on for 1.5, 1.6, 1.8, 2.2–2.4,
3.2, 4.2, 4.4 and 7.1; I recomputed several of those too and they agree.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 metric, splitting, ordered cone | [[0]] + [[2]] vs 2[[1]]; 2[[0]] + [[1]] vs [[0]] + 2[[1]]; a ≤ b, c ≤ d | 1 + 1 = 2 = 2 + 2·0; best matching (0,0,1)↔(0,1,1) gives 1 with equal supports; (a − d)² + (b − c)² − (a − c)² − (b − d)² = 2(b − a)(d − c) ≥ 0 | holds | none |
| 1.2 G_s, ι, parts | (S, ±1), S = [[a]] + [[−a]]; (Q[[P]], 1) vs (S, −1); ε = −1 in ι | 2a² + 2a² + 0, distance 2a; 0 + \|S ⊖ η(S)\|² + Q\|P − η(S)\|² = G(Q[[P]], S)²; u⁺ = Q[[0]] ⊕ η = Q[[η]] | holds; agrees with (2.6), Definition 2.4, Proposition 2.6, Definition 2.7 | none |
| 1.3 Lipschitz extension, route for Q = 1 | B = {0, …, n} ⊆ ℝ, f(k) = e₁ + ⋯ + e_k | Lip(f) = 1; componentwise extension has \|g′\| = √n on each (k − 1, k) and g(x) = \|x\|(1, …, 1) for x < 0; cone formula: constants 1, 2 and 1, independent of n | route fails for Q = 1; statement true | R01 |
| 1.3 splitting, ordered sheets, sum of sheets | [[x]] + [[−x]]; √z | ordered sheets ∓\|x\| with Lip 1; G(f(x), f(y)) ≤ (Σ\|f_i(x) − f_i(y)\|²)^{1/2}; branches exchange around 0 | holds; hypothesis 3(Q − 1) Lip(f) diam B as in Proposition 1.6 | none |
| 1.4 two-valued sections | a, b ∈ ℝⁿ; θ ↦ ±e^{iθ/2} | matchings 2\|a − b\|² and 2\|a + b\|², so G = √2·d; \|f\|² = 2\|a\|²; holonomy −1 | holds | none |
| 1.7 graph varifold | [[x]] + [[−x]]; Lipschitz sheet | multiplicity 2 at one point, H¹-null; J ≤ ∏(1 + σ_i²)^{1/2} ≤ (1 + Lip²)^{m/2} | holds; θ as in v(g) of the source | none |
| 1.9 regular points | [[x]] + [[−x]]; √z; Q[[g]] | sheets {x, −x} meet at 0 and differ: singular at 0 only; no continuous selection near 0; f_i ≡ f_j | holds | none |
| 1.10 C_f, R_f, B_f | [[x]] + [[−x]]; [[0]] + [[\|x\|]]; [[√\|x\|]] + [[−√\|x\|]]; Q = 2 with 2[[0]] for x < 0 and [[x]] + [[−x]] for x > 0 | four half-lines, slopes ∓1 crosswise; f₁ = 0, f₂ = \|x\| with Df₁ ≠ Df₂ on one side, 0 ∈ C_f, jets {0, 1} and {0, −1} do not glue; four arcs (±t, ±t²) all tangent to one line, 0 ∉ C_f, sheets not differentiable; three half-lines, crosswise matching fails (0 ≠ ±1) | holds | none |
| 1.10 second bullet (moved from 1.6) | g_j = f_j on Ω⁺, f_{Q−j+1} on Ω⁻ near y ∈ C_f; approach to B_f | equal values on the interface, equal one-sided derivatives at every interface point (all in C_f), so g_j ∈ C¹; jets at C_f points are limits of Df on U ∖ C_f, continuous up to B_f | holds | none |
| 2.1 classes, energy | Ω of infinite measure; ordered sheets; √z | G(u, Q[[e]]) ≥ √Q/2 on a set of infinite measure; t = a − λ∂_j a stays in the cone where sheets coincide, so \|∂_j u\| = \|∂_j a\|; 2·(1/(4\|z\|))·2 = \|z\|⁻¹, ∫_{B₁} = 2π | holds | none |
| 3.1 nonconcentration | point masses; atomless μ; circles | 1 for every r; μ({p}) ≥ ε contradiction; arc length ≤ 2πr | holds; display as in MarquesNeves2017 §3.7 | none |
| 3.3 double cover | two fillings; small ball | difference a cycle, 0 or [[M]]; mass of two small fillings ≤ 2CF < vol M | holds given the two planned sections | none |
| 3.4 sweepouts | slices on the circle; j ≤ k; X′ → X injective on Hᵏ | lift 0 → [[S^{n+1}]]; λᵏ = λʲ ∪ λ^{k−j}; f*(Φ*λᵏ) ≠ 0 | holds | none |
| 3.5 ω_k | c²g; round sphere | masses × cⁿ, balls of radius r/c; slice mass \|Sⁿ\|(1 − t²)^{n/2} ≤ \|Sⁿ\| | holds | none |
| 4.1 second Check (repaired) | s = 0, s′ → 0; s → ±1 | M of the difference → 2\|Sⁿ\|; flat norm ≤ volume of the slab → 0; mass → 0 at the poles, so 𝐅 → 0 | holds | C01 on the Needs line |
| 4.3 potentials, varifold | W = (1 − u²)²/4; tanh(x₁/(√2 ε)); zero at γ | W′ = −u(1 − u²), W″(±1) = 2, σ_W = 2√2/3; εu′²/2 = W/ε, −ε²u″ + W′ = 0, weight integrates to 1; W ≡ 0 near γ gives infinitely many critical points | holds; assumption A as in Guaraco2018 §3.1 | none |
| 5.1 functional | w = (2x₁, x₂) on the unit square; ⟨a, x⟩ | ½(4 + 1) = 5/2; \|U\| | holds | none |
| 5.2 growth | double phase; t = (\|z\|² + μ²)^{1/2}; log integrand | ≤ max(1, ‖a‖_∞)(t^q + t^p); t^q ≤ t^p + t^{q′} for t ≤ 1 and t ≥ 1; F/\|z\|^p = log(e + \|z\|) unbounded | holds | none |
| 5.3 ellipticity | \|z\|^p; Marcellini along te₁; ratio | p\|z\|^{p−2}(\|ξ\|² + (p − 2)⟨z/\|z\|, ξ⟩²) between p and p(p − 1); eigenvalues ~t^{q−2} and p(1 + t²)^{(p−2)/2}; R ≤ (L/ν)(t^{q−p} + 1) | holds | none |
| 5.4 local minimizers | harmonic u, φ ∈ W^{1,2}_0(B) | cross term 2∫⟨Du, Dφ⟩ = 0 | holds | none |
| 5.5 relaxation; Summary 3 | constant sequence; U′ ⊆ U; F = \|z\|^p with q > p on a ball | ≤; restriction; W^{1,q}(B) dense in W^{1,p}(B), so ℱ̄ = ℱ and the gap on balls is 0 | holds | none |
| 5.6 Maniá | u = x; K-Lipschitz u | 1/3 − 2/5 + 1/7 = 8/105; Kx < x^{1/3} on (0, K^{−3/2}) | holds | none |
| 6.1 second Check (repaired) | u = \|x\|^{5/2}, ξ ≡ 1 near 0 | r_t′(0) = u′(−t) − u′(0) + t u″(0) = −(5/2)t^{3/2}: o(t), not O(t²) | holds | none |
| 6.2 tensor, half-plane, area | n = 1, F = z²; λx_n⁺; g = I + PᵀP | T = −u′², δE = +∫u′²ξ′, the Conventions' witness; λ²(−1 + 2)∫ξ_n − Q²∫ξ_n; dF = F tr(g⁻¹PᵀdP), F I − PᵀF P g⁻¹ = F g⁻¹ | holds | N01 |
| 7.1 Möbius energy | unit circle | 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4 | holds | none |
| Planned: constancy modulo p | orientation change on a set A | changes the current by 2c[[A]], ≡ 0 exactly when 2c ≡ 0 mod p | holds; general | none |
| Planned: small fillings modulo p | T = R + ∂S; k = 0 | M(R) + M(S) ≤ 2F, R filled with mass ≤ C M(R); a 0-chain of mass < 1 is 0 | holds; general | none |

## Dependency and section checks

Direction check: "candidate: GeometricCalculusOfVariationsDictionary is not in the merge order yet;
checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its
design is accepted)" and "depcheck: 108 roadmaps, 492 edges, 0 problem(s)". No UPWARD or CYCLE line.

Section check: "sections: citations of roadmaps not on main read against the head of the open pull
request that adds each: HarmonicMapsDictionary; PolyhedralAndCubicalComplexesDictionary" and
"sections: 0 finding(s)".

Supplier citations, each opened this round: GeometricCurrents §§G1, G2 (with its weighted coarea),
G4a, G4c, G4e, G4f, G4g, G4h, G4k, G6.1, G6.7 on main; Varifolds §§1.2, 1.3, 1.4, 2.2, 2.3, 3.1,
4.3, 5.2, 9.1; GeometricMeasureTheory §§1.1, 1.2, 2.2, Layer 5, §7.3; PDE §§1.1, 1.2, 1.6 (the
trace with ker T = W^{1,p}_0 for p < ∞); SobolevMapsBetweenManifolds §§1.2, 2.2, 4.1;
VariationalMethods §§1.1, 1.2; EllipticSystemsAndElasticity §1.1;
MathematicalStatisticsHigherOrderAndResampling §1.2 (definition and the value min(a, 2));
AlgebraicTopology §6.2; CharacteristicClasses §1.5 (w₁, trivial and Möbius lines);
RiemannianGeometry/MinimalSurfaces §2.1, all on main; HarmonicMapsDictionary §§4.3, 7.1 and
PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 at their open heads, both earlier in the merge
order. Every cited section exists and states what is used. No roadmap that may not be cited as a
supplier is cited.

Planned additions: both entries name GeometricCurrents, on main, and its layer G4, whose last unit
is G4k. Neither open pull request that changes GeometricCurrents adds a unit to G4 or states either
result (I compared both heads with main), and neither statement is on main or in an open roadmap
(searched by object). Both are in that roadmap's generality (any p, any k, any compact boundaryless
M), the README lists both under that supplier as sections the package adds, and 3.3 is their only
user, as the plan's prerequisites say.

Library names, each opened at the pins: Mathlib `LipschitzOnWith.extend_real`
(Topology/MetricSpace/Lipschitz.lean), `LipschitzWith.ae_differentiableAt`
(Analysis/Calculus/Rademacher.lean), `MeasureTheory.Measure.euclideanHausdorffMeasure`
(Geometry/Euclidean/Volume/Measure.lean), `MeasureTheory.Measure.toSphere`,
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`, `Convex.toWeakSpace_closure`,
`naturalParameterization`, `eVariationOn`, `IsCoveringMap`, `AnalyticOnNhd`, `Distribution`,
`HolderWith`; Tau Ceti `TauCeti.W1p` (Analysis/Sobolev/W1p/Basic.lean), `TauCeti.W1p.posPart`
(Analysis/Sobolev/W1p/ChainRule.lean, with p ≠ ∞), `TauCeti.HasWeakFDerivOn`, `TauCeti.Wkp0`,
`Wkp0.extendByZeroₗᵢ`, `TauCeti.mapDirichletEnergyOn` (half the squared Frobenius norm),
`TauCeti.CountablyRectifiable`, `MeasureTheory.boundedLipschitzDist`, `TopCat.singularCup`,
`TauCeti.riemannianVolume`, `Distribution.IsIntegerRectifiable`. All exist.

## Verified sound

- Sample of 15 targets against the texts (arXiv versions), every number and hypothesis agreeing:
  1.2 (DeLellisHirschMarcheseStuvard2022 Definitions 2.1, 2.2, 2.4, 2.7, (2.1)–(2.6), Remark 2.3,
  Proposition 2.6, Corollary 2.8); 1.4 (HarmonicMapsDictionary §7.1 at its open head: fibre
  distance, norm, sign cover); 1.7 (MinterWickramasekera2024 Section 1.4, graph and v(g)); 1.9
  (DeLellisSpadaro2011 Definition 0.10; HirschSpolaor2026 Definition 1.1;
  DeLellisHirschMarcheseStuvard2022 Definition 10.1); 1.10 (MinterWickramasekera2024
  Definitions 1.1–1.4, the Remark before Definition 1.2 and Remarks (1)–(2) after Definition 1.3);
  2.1 (DeLellisSpadaro2011 Definitions 0.5–0.7, 2.6, Corollary 2.7, Propositions 2.17, 4.1, 4.2,
  4.4); 3.1 (MarquesNeves2017 §3.7; Zhou2020 Definition 1.10); 3.3 (Zhou2020 Introduction,
  Section 1 and Section 5; MarquesNeves2017 Lemma 3.2); 3.4 (MarquesNeves2017 Definition 4.1,
  Remark 4.2 and the paragraph after it); 3.5 (MarquesNeves2017 Definition 4.3; Zhou2020
  Definition 5.1); 4.1 (MarquesNeves2017 §§2.1–2.5, Definitions 2.3, 2.4, 2.6; MarquesNeves2016
  Definitions 3.1, 3.3–3.5); 5.3 (DeFilippisMingione2025 (1.11)₃,₄ and (1.12)); 5.5 (Definition 2,
  (1.14), Definition 3); 5.6 (the display after Definition 3, (1.13), (1.15)); 6.2
  (ChanFernandezRealFigalliSerra2026 (3.2)–(3.3), Definitions 3.1 and 10.1; HirschSpolaor2026
  (1.2)). Also read outside the sample: DeLellisSpadaro2011 Propositions 0.4 and 1.6, Theorem 1.7
  and Lemma 1.8; DeLellisSpadaro2015 Lemma 1.1; Guaraco2018 §3.1; DeFilippisMingione2025 (1.10),
  (1.11)₂ and Definition 1. The author flagged no locator as unverified.
- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no
  algorithm, no copied passage, no machine path, pull-request number or process word in the README,
  the plan or the manifest. There is no Lean file at the design stage; this lane does not
  elaborate.
- Completeness: 32 sections, each with a Needs line; every theorem with hypotheses and a locator;
  every Check recomputed is true and tests something (C01 and N01 aside). The seven layers are
  named by their mathematics and rest on several sources each.
- Manifest: 20 entries, every work the README cites is recorded, 18 certified and 2 uncertified,
  no path in it.
- Downstream use: the structure theorem for Dir-minimizing special Q-valued maps
  (DeLellisHirschMarcheseSpolaorStuvard2026, README consumers), 6 clauses: special Q-points → 1.2;
  W^{1,2}(Ω, 𝒜_Q) → 2.2; Dir-minimizing, local form → 2.3; singular set → 1.9; frequency → 2.4;
  α-homogeneous → 1.5.
- Downstream use: a relaxed minimizer under (p, q)-growth and ellipticity minimizes ℱ
  (DeFilippisMingione2025 Theorem 1, README consumers), 5 clauses: ℱ → 5.1; growth → 5.2;
  ellipticity → 5.3; local and relaxed minimizers → 5.4, 5.5; Lavrentiev gap → 5.6.
- Downstream use: ω_k(M) realised by min-max hypersurfaces with multiplicities (Zhou2020 Section 5),
  4 clauses: ω_k → 3.5; sweepouts and nonconcentration → 3.1, 3.4 (the class λ̄ → 3.3, with the two
  planned GeometricCurrents sections as providers); hypersurfaces with multiplicities → 4.4; regular
  and singular sets → Varifolds §9.1.
- Filed text: 25 sections compared; departures: none. The frequency function (2.4) is carried as
  corrected in the first round (corrected: F01) and the first Check of the relaxation (5.5) as
  corrected in the second (corrected: N01); the route clause of R01 is the design's addition, not
  filed text. The filed cycle space Z_n(M; ℤ/2)_0 is B_n(M; ℤ/2) of GeometricCurrents §G4h; the
  filed citations of roadmaps that exist under no such name follow their content as the design's
  report records (PolyhedralAndCubicalComplexesDictionary; GeometricMeasureTheory §§1.1–1.2 for
  rectifiable curves).

Overlap check: read GeometricCurrents, Varifolds, GeometricMeasureTheory (main), HarmonicMapsDictionary, AllenCahnPhaseTransitions and the two open revisions of GeometricCurrents; shared objects: currents and cycle spaces modulo p, owner GeometricCurrents (cited); two-valued sections and the stress–energy tensor, owner HarmonicMapsDictionary (cited); double-well potentials and the ε-energy, which AllenCahnPhaseTransitions owns on Euclidean spaces for a wider class of potentials and which 4.3 states on a Riemannian manifold for Guaraco's class with the comparison; that roadmap is outside the merge order, and the earlier rounds settled this form.

Source independence: 12 passages compared with 9 sources, none shared beyond formulas and standard names; largest share DeLellisSpadaro2011, 24 of about 106 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, its material being spread over 1.1, 1.3, 1.5, 1.6, 1.9, 2.1, 2.3 and 2.4 among other sources.

Research link: the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the filed DOIs and the References give them, publishers' pages not opened.

## Not verifiable

- OHara1991 and HutchinsonTonegawa2000: paywalled, cited without locators, not read.
- Bishop2025 (1.1): relied on the second round's reading of the place; the normalisation of 7.1
  was recomputed on the circle (E = 4).
- Agreement of the arXiv numbering with the published versions named in the References.
- LiWang2025, Bellettini2025, HeWentworthZhang2026, GasparGuaraco2018 and MarquesNeves2014 carry
  no sampled target and were not reopened this round.
- The proofs of the two planned GeometricCurrents sections: their statements were tested on
  instances, not proved here.
- Ownership against open pull requests was checked by searching the open roadmaps for the objects
  named in the Overlap line, not by reading every open roadmap.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, equation (3.41): the source says a map on B_ϱ is α-homogeneous when f(y) equals |y|^α times f at the point ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "21a5964c5f4c4d64b2dd9be1907d2b906af6748f", "job": "REV-DESIGN-GeometricCalculusOfVariationsDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
