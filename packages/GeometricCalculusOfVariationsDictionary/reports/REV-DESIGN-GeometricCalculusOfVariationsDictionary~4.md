<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43582#issuecomment-8032687452 -->
Review (claude) of ea7fce8

Verdict: accepted

**Source independence:** 16 passages compared with 10 sources, none shared beyond formulas and standard names; largest share DeLellisSpadaro2011, 21 of about 98 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, its material being spread over 1.1, 1.3, 1.5, 1.6, 1.9, 2.1, 2.3 and 2.4 among other sources.

**Research link:** the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the manifest's DOIs and the References give them, publishers' pages not opened.

**Summary.** The design is accepted: the one finding of the third round (the route of the
Lipschitz extension theorem for Q = 1) is repaired, and so are its small correction and two format
notes; the repairs introduced no error. I recomputed every passage the repair changed, read the
fifteen sampled targets against their sources at the locators, and resolved every supplier citation
and library name again; all hold. There is no finding; one small correction and one format note
remain, neither blocking.

## C01 — The Lipschitz approximation bullet of 2.1 is stated for the section's whole range 1 ≤ p ≤ ∞, but its bound only reads for p < ∞

In 2.1 the exponent is fixed as 1 ≤ p ≤ ∞ at the head of the section, and the bullet "Lipschitz
approximation and approximate differentiability" (line 518) bounds the exceptional set by
`C λ^{−p} ∫ (|Du|^p + |u|^p)`, an expression with no meaning at p = ∞. The source separates the two
cases: DeLellisSpadaro2011 Proposition 4.4 gives Lip(f_λ) ≤ Cλ and |E_λ| ≤ C ‖|Df|‖_p^p λ^{−p}, and
its proof treats p = ∞ apart as immediate (DeLellisSpadaro2011 lines 2843–2850). The README's form
(Lip ≤ λ after rescaling λ, and a larger right-hand side) follows from the source's for p < ∞, so
nothing stated is false; an implementer only cannot tell what is asked at p = ∞. Add "for p < ∞"
to the bullet (for p = ∞ the map is Lipschitz on a bounded Lipschitz domain and u_λ = u serves for
large λ, if the case is wanted).

## N01 — In the last Check of 1.3, "slope ±1 on every interval (k − 1, k)" holds off the midpoint of the interval for the tent-shaped components (i ≠ k), so "|g′| = √n there" is an almost-everywhere statement; say "almost everywhere on".

## Earlier findings, one by one

| Earlier remark | Repaired passage | Result |
|---|---|---|
| F01 (P2): the case Q = 1 of the Lipschitz extension given to `LipschitzOnWith.extend_real` | 1.3, route: "for Q = 1 the cone extension (1.10) in the proof of that lemma applies as it stands, a single sheet never splitting, with constants that do not depend on n, so Kirszbraun's theorem is not needed; extending the n components separately, as Mathlib `LipschitzOnWith.extend_real` does for each, gives only the constant √n Lip(f) and no sup bound, as the last Check shows"; the lemma is gone from the Needs line of 1.3, from Layer 1's Dependencies and from the plan's prerequisites of 1.3; a new last Check of 1.3 carries the instance | repaired. I read (1.10) in the source (DeLellisSpadaro2011 lines 541–561) and recomputed the constants and the Check (rows below) |
| C01: 4.1 uses the 𝐅-metric and the varifold of a cycle and lists neither | Needs of 4.1: "§§3.1, 3.2, 3.4 and 3.5; GeometricCurrents §§G1, G4e, G4h, G6.1 and G6.7; Varifolds §1.4; …"; the same additions on 4.2 (§G6.7) and 4.4 (§§G6.1 and G6.7), in the Dependencies of Layer 4 and in the plan | applied; no cycle (3.2 cites nothing of Layer 4; the section check reports 0 findings) |
| N01: sign of the outer direction in the first Check of 6.2 | "along u ∘ Ψ_t, the convention of this section, its first inner variation is the outer first variation along φ = ⟨ξ, ∇u⟩ (along −⟨ξ, ∇u⟩ for the convention u ∘ Ψ_t⁻¹ of the second Check of 6.1), which vanishes since φ ∈ C¹_c(Ω) and ∫⟨∇u, ∇φ⟩ = −∫ φ Δu = 0" | applied; recomputed (row below) |
| N02: 𝐅 on 𝐈_k for every k | "On integral or mod-two currents S, T ∈ 𝐈_n(M; G), of the dimension of the varifolds above" and "𝐅 is a metric on varifolds of finite mass, on 𝐈_n(M; G)" | applied |

The repaired pattern (a library lemma cited for more than it states) was looked for in the rest
of the design: the other library citations in routes are `LipschitzWith.ae_differentiableAt` for
Q = 1 in 1.6 (it is Rademacher's theorem for maps between finite-dimensional spaces, exactly the
case), `TauCeti.W1p.posPart` with p ≠ ∞ in 2.1 (the README says "for p < ∞" and treats p = ∞
apart), `Wkp0.extendByZeroₗᵢ` in 2.3, `Convex.toWeakSpace_closure` in 5.6, and
`LipschitzOnWith.extend_real` in 3.2, now for a real-valued function, which is what it states.

## Adversarial table

Rows for the passages the repair changed, the fifteen sampled targets, the four statements of the
Summary and the two planned supplier sections. For the sections outside these I rely on the rows
with computed values of the third round's table (1.1, 1.4, 1.8–1.10, 2.2, 2.3, 4.3, 5.1–5.5, 6.1,
7.1), several of which I recomputed again and which agree.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 route for Q = 1 (repaired) | h Lipschitz on ∂B₁ → ℝⁿ, P = h(x₀), f(x) = \|x\| h(x/\|x\|) + (1 − \|x\|)P | on ∂B_r: \|f(rθ) − f(rφ)\| = r\|h(θ) − h(φ)\| ≤ Lip(h)\|rθ − rφ\|; radial: \|h(θ) − P\| ≤ 2 Lip(h); \|f(x) − P′\| ≤ \|x\|\|h − P′\| + (1 − \|x\|)\|P − P′\| ≤ max_{∂B₁}\|h − P′\| | constants 3 and 1, no n; the splitting case of the lemma needs two sheets, so it is void for Q = 1 | none |
| 1.3 new Check (componentwise extension) | Q = 1, B = {0, …, n}, f(k) = e₁ + ⋯ + e_k; x ∈ (j − 1, j); x < 0 | \|f(k) − f(j)\|² = \|k − j\|, Lip = 1; g_i on (j − 1, j): j < i tent min(x − j + 1, j − x); j = i: x − i + 1 (the other branch is 1 + i − x, larger); j > i: 1 + tent (the branch x − i + 1 ≥ x − j + 2 is larger); so \|g′\|² = n a.e.; x < 0: g_i = \|x\|, \|g(x)\| = √n\|x\| unbounded, sup_B\|f\| = √n | true and it separates: a constant C(1, 1) fails for n > C² | N01 on "every" |
| 1.3 splitting, ordered sheets, extension statement | [[x]] + [[−x]]; hypothesis of Proposition 1.6; Theorem 1.7 | ordered sheets ∓\|x\|, Lip 1; threshold 3(Q − 1) Lip(f) diam B as in the source (line 442); C(m, Q) and the sup bound (1.8) as in the source (lines 495–502) | holds | none |
| 1.2 G_s | (S, ±1), S = [[a]] + [[−a]]; (Q[[P]], 1) against (S, −1) | 2a² + 2a² + 0 = 4a², distance 2a; 0 + \|S ⊖ η(S)\|² + Q\|P − η(S)\|² = G(Q[[P]], S)² by (2.2) | holds; (2.3)–(2.6) and Remark 2.3 as in the source (lines 201–220) | none |
| 1.5 homogeneity | t = \|y\|/r; y = 0, α > 0; Σ[[L_i y]] with value Q[[e]] at 0; α = 0 | u(y) = (\|y\|/r)^α u(ry/\|y\|) ⇒ u(ty) = (t\|y\|/r)^α u(ry/\|y\|) = t^α u(y); u(0) = t^α u(0) forces Q[[0]]; with u(0) = Q[[e]], u(t·0) = Q[[e]] ≠ tQ[[e]]; for α = 0 no condition at 0 | holds; the README's (\|y\|/r)^α corrects the source's display | none |
| 1.6 jets | [[x]] + [[−x]] at 0; common slope L; √z; uniqueness | G² = (x − Lx)² + (x + Lx)² = 2x²(1 + L²); G(u(h), 2[[0]]) = √2\|h\|^{1/2} against O(\|h\|); G(Σ[[L_j h]], Σ[[L′_j h]]) is 1-homogeneous and o(\|h\|), so 0, and the factors s − ⟨ζ, L_j h⟩ are irreducible | holds; Definition 1.9 with its clause (ii) is the "strong" notion (lines 629–640) | none |
| 1.7 graph varifold | [[x]] + [[−x]]; Lipschitz sheet | multiplicity 2 at one point, H¹-null; Jacobian ≤ (1 + Lip²)^{m/2} | holds; graph and v(g) as in MinterWickramasekera2024 Section 1.4 (lines 504–557) | none |
| 2.1 classes and energy | Ω of infinite measure; √z; [[x]] + [[−x]]; Lipschitz approximation | G(u, Q[[e]]) ≥ √Q − √Q/2 on {\|u\| ≤ √Q/2}, of infinite measure by Chebyshev; \|D√z\|² = 2·(1/(4\|z\|)), two sheets give \|z\|⁻¹, ∫_{B₁} = 2π; ∫_{−1}^{1} 2 = 4; Lip ≤ Cλ and \|E_λ\| ≤ C‖Df‖_p^p λ^{−p} rescale to the README's form with C^{p+1} | holds for p < ∞ | C01 |
| 2.4 frequency | √z; harmonic P of degree d; u(x + ρy); Q[[c]]; Q[[0]] | D = 2πr, H = 2r·2πr, I = 1/2; D = (d/r)H, I = d; ρ^{2−m}D(ρr), ρ^{1−m}H(ρr), I(ρr); D = 0, H > 0, I = 0; H ≡ 0, I undefined | holds; the dichotomy is Theorem 3.15 with Remark 3.14, and Theorem 9.2 for special maps (lines 2244–2251; 1218–1224) | none |
| 3.1 nonconcentration | point masses; atomless μ; circles of radius s | 1 for all r; μ({p}) ≥ ε; s ≤ r: 2πs ≤ 2πr; s > r: 2s·arcsin(r/s) ≤ πr | holds; display as in MarquesNeves2017 §3.7 and Zhou2020 Definition 1.10 | none |
| 3.2 𝐅-metric (changed) | δ_a, δ_b with D = d(a, b); S = [[Σ]], T = 0; extrinsic form | f = max(−1, min(1, d(·, b) − min(1, D/2))): D ≤ 2 gives D/2 − (−D/2) = D, D > 2 gives 1 − (−1) = 2; F([[Σ]]) + area(Σ) > 0; McShane extension of a 1-Lipschitz f, truncated at ±1, is 1-Lipschitz, bounded by 1 and equal to f on G_n(M) | holds; `LipschitzOnWith.extend_real` states exactly the extension used; the varifold term needs dim = n | none |
| 3.3 double cover | two fillings; T, T′ near T₀; U near a lift | difference a cycle, 0 or [[M]]; Q(T) − Q(T′) − Q″ is a cycle of mass ≤ C(F(T − T₀) + F(T′ − T₀) + F(T − T′)) < vol M, so 0, and M(Q(T) − Q(T′)) ≤ C F(T − T′); F([[M]]) = vol M in top dimension, so the two sheets are flat-separated | holds given the two planned sections | none |
| 3.4 sweepouts | slices of S^{n+1}; j ≤ k | lift runs 0 → [[S^{n+1}]]; Φ*λᵏ = Φ*λʲ ∪ Φ*λ^{k−j} ≠ 0 forces Φ*λʲ ≠ 0 | holds; Definition 4.1 and Remark 4.2 (1) as cited | none |
| 3.5 ω_k | c²g; round sphere | masses × cⁿ, balls B_r^{c²g} = B_{r/c}^g; slice {x₁ = t} has radius (1 − t²)^{1/2}, mass \|Sⁿ\|(1 − t²)^{n/2} ≤ \|Sⁿ\| | holds; Definition 4.3 and Zhou2020 Definition 5.1 as cited | none |
| 4.1 widths (Needs changed) | constant 0; slices of S^{n+1}; Π ⊆ 𝒫_p | 0; M(Φ(s) − Φ(s′)) → 2\|Sⁿ\| as s, s′ → 0 while flat ≤ volume of the slab; inf over a subset ≥ inf over 𝒫_p | holds; L(S), K(S), C(S) as in MarquesNeves2017 2.5–2.6 (lines 273–294) | none |
| 4.2 almost minimizing (Needs changed) | T mass-minimizing; V = 0; ε ≤ ε′; two metrics on G_n(M) | M(T_N) ≥ M(T); M(T_N) ≥ 0 ≥ −ε; the admissible T for (ε, δ) are admissible for (ε′, δ); \|M(T) − ‖V‖(M)\| ≤ 𝐅(\|T\|, V) < 1 | holds; Definitions 2.9–2.10 as described, with the stated differences (relative cycles, 𝐅 on U, annuli of ℝ^L) | none |
| 5.6 Lavrentiev gap | p = q, F = \|z\|^p; convex F; Maniá at u = x and at K-Lipschitz u | 0; ℱ ≤ ℱ̄; 1/3 − 2/5 + 1/7 = 8/105; Kx < x^{1/3} iff x < K^{−3/2}, so u(b) = 0 ≠ b^{1/3} | holds; the gap functional and (1.13), (1.15) as in the source (lines 155–192) | none |
| 6.2 first Check (repaired) | u harmonic C²; n = 1, u = x | u(x + tξ) = u + t⟨ξ, ∇u⟩ + o(t); ∫⟨∇u, ∇φ⟩ = −∫φΔu = 0; ∫ξ′ = 0 | holds; sign agrees with the Conventions' witness +∫u′²ξ′ | none |
| Summary 1 | [[x]] + [[−x]] on (−1, 1) | sheets ∓\|x\|, ∫ (1 + 1) = 4 | holds (2.1, bounded Ω) | none |
| Summary 2 | round S^{n+1}; c²g | as in 3.3–3.5 | holds | none |
| Summary 3 | constant sequence; F = \|z\|^p, q > p, on a ball | ℱ̄ ≤ ℱ on W^{1,p} ∩ W^{1,q}; W^{1,q}(B) dense in W^{1,p}(B) and ℱ strongly continuous, so ℱ̄ = ℱ | holds | none |
| Summary 4 | n = 1, F = z²; λx_n⁺; general F | T = u′² − 2u′² = −u′², δE = +∫u′²ξ′; λ²(−1 + 2)∫ξ_n − Q²∫ξ_n; d/dt ∫F(Du(I + tDξ))(1 − t div ξ) = ∫(Duᵀ∂F)_{ji}∂_iξ_j − F div ξ = −∫T_{ji}∂_iξ_j | holds | none |
| Planned: constancy modulo p | orientation reversed along a loop; changed on a set A; p odd, p = 2, p = 2Q | c ≡ −c, so 2c ≡ 0; the current changes by 2c[[A]] ≡ 0; c ≡ 0; c ∈ {0, 1}; c ∈ {0, Q} | holds; general in p and in the manifold | none |
| Planned: small fillings modulo p | T = R + ∂S with M(R) + M(S) ≤ 2F; k = 0 | R is a small cycle, filled with mass ≤ C M(R)^{(k+1)/k} ≤ C M(R) once M(R) ≤ 1; a 0-chain of mass < 1 is 0 | holds; general in p and k | none |

## Dependency and section checks

Direction check, its output: "candidate: GeometricCalculusOfVariationsDictionary is not in the merge
order yet; checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it
when its design is accepted)" and "depcheck: 111 roadmaps, 500 edges, 0 problem(s)". No UPWARD or
CYCLE line.

Section check, its output: "sections: citations of roadmaps not on main read against the head of
the open pull request that adds each: HarmonicMapsDictionary; PolyhedralAndCubicalComplexesDictionary"
and "sections: 0 finding(s)".

Supplier citations, each resolved this round by its heading and, for the sections the repair newly
cites, by its text: GeometricCurrents §§G1, G2, G4a, G4c, G4e, G4f, G4g, G4h (cycle spaces Z_k and
B_k, flat and mass topologies, continuity of ∂), G6.1 and G6.7 (the associated varifold of a class
rectifiable modulo p, multiplicity one for p = 2 where a representative is odd) on main; Varifolds
§§1.2, 1.3, 1.4, 2.2, 2.3, 3.1, 4.3, 5.2, 9.1; GeometricMeasureTheory §§1.1, 1.2, 2.2, Layer 5,
§7.3; PDE §§1.1, 1.2, 1.6 (trace for 1 ≤ p < ∞ with ker T = W^{1,p}_0); SobolevMapsBetweenManifolds
§§1.2, 2.2, 4.1; VariationalMethods §§1.1, 1.2; EllipticSystemsAndElasticity §1.1;
MathematicalStatisticsHigherOrderAndResampling §1.2; AlgebraicTopology §6.2 (cup product,
`TopCat.singularCup`); CharacteristicClasses §1.5 (w₁ as the pullback of the generator, values on
the Möbius and trivial lines); RiemannianGeometry/MinimalSurfaces §2.1, all on main;
HarmonicMapsDictionary §§4.3, 7.1 and PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 (grid
complexes I(m, j), nearest-vertex maps) at their open heads, both earlier in the merge order.
Every cited section exists and states what is used. No roadmap that may not be cited is cited.

Planned additions: both entries of the plan name GeometricCurrents, on main, and its layer G4,
whose last unit on main is G4k. Neither statement is on main or at the head of either open pull
request that changes GeometricCurrents (searched there for constancy and fillings modulo p; G4 has
the same eleven units G4a–G4k at both heads). Both are stated in the supplier's generality, the
README lists both under that supplier as sections the package adds, the two `gap:` prerequisites of
3.3 are the two declared entries, and no sentence says the supplier states them today.

Library names opened at the pins: Mathlib `LipschitzOnWith.extend_real`
(Topology/MetricSpace/Lipschitz.lean; one real-valued function, same constant),
`LipschitzWith.ae_differentiableAt` (Analysis/Calculus/Rademacher.lean),
`MeasureTheory.Measure.euclideanHausdorffMeasure` (Geometry/Euclidean/Volume/Measure.lean),
`MeasureTheory.Measure.toSphere`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`,
`Convex.toWeakSpace_closure`, `naturalParameterization`, `eVariationOn`, `IsCoveringMap`,
`AnalyticOnNhd`, `Distribution`; Tau Ceti `TauCeti.W1p` (Analysis/Sobolev/W1p/Basic.lean),
`TauCeti.W1p.posPart` (Analysis/Sobolev/W1p/ChainRule.lean, with p ≠ ∞), `TauCeti.HasWeakFDerivOn`,
`TauCeti.Wkp0`, `Wkp0.extendByZeroₗᵢ`, `TauCeti.mapDirichletEnergyOn`,
`TauCeti.CountablyRectifiable`, `MeasureTheory.boundedLipschitzDist`, `TopCat.singularCup`,
`TauCeti.riemannianVolume`, `Distribution.IsIntegerRectifiable`. All exist. Neither pinned library
has Kirszbraun's theorem (no file of either mentions it), as the repaired route says.

## Verified sound

- Earlier findings: F01 repaired; C01, N01, N02 applied (table above).
- Sample of 15 targets read against the texts (arXiv versions) at the locators, every number and
  hypothesis agreeing: 1.2 (DeLellisHirschMarcheseStuvard2022 Definitions 2.1, 2.2, (2.1)–(2.6),
  Remark 2.3, Proposition 2.6, Corollary 2.8); 1.3 (DeLellisSpadaro2011 Propositions 0.4 and 1.6,
  Theorem 1.7, Lemma 1.8 with (1.9)–(1.10), Section 1.1.1; DeLellisSpadaro2015 Lemma 1.1 (a)–(b));
  1.5 (DeLellisSpadaro2011 Corollary 3.16, Remark 3.17; DeLellisHirschMarcheseSpolaorStuvard2026
  Section 3, property (iv)); 1.6 (DeLellisSpadaro2011 Definition 1.9, Remark 1.10, Theorem 1.13,
  Definition 2.6; DeLellisSpadaro2015 Lemma 1.1 (c)); 1.7 (MinterWickramasekera2024 Section 1.4);
  2.1 (DeLellisSpadaro2011 Definitions 0.5–0.7, (0.2)–(0.3), Corollary 2.7, Propositions 2.17, 4.1,
  4.2, 4.4); 2.4 (DeLellisSpadaro2011 Definition 3.13, Theorem 3.15;
  DeLellisHirschMarcheseStuvard2022 Definition 9.1, Theorem 9.2;
  DeLellisHirschMarcheseSpolaorStuvard2026 Section 3); 3.1 (MarquesNeves2017 §3.7; Zhou2020
  Definition 1.10); 3.2 (MarquesNeves2014 Section 4; MarquesNeves2017 Section 2.1; MarquesNeves2016
  Section 2; Zhou2020 Section 1, Notations); 3.3 (Zhou2020 Introduction and Section 5;
  MarquesNeves2017 Lemma 3.2); 3.4 (MarquesNeves2017 Definition 4.1, Remark 4.2 and the paragraph
  after it; Zhou2020 Section 5); 3.5 (MarquesNeves2017 Definition 4.3; Zhou2020 Definition 5.1); 4.1
  (MarquesNeves2017 Sections 2.1–2.5, Definitions 2.3, 2.4, 2.6; MarquesNeves2016 Definitions 3.1,
  3.3–3.5; Zhou2020 Section 1.1); 4.2 (MarquesNeves2017 Definitions 2.9–2.10); 5.6
  (DeFilippisMingione2025, the display after Definition 3, (1.13), (1.15)). The author flagged no
  locator as unverified.
- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no
  algorithm, no copied passage, no machine path, pull-request number or process word in the
  README, the plan or the manifest. There is no Lean file at the design stage, and this lane does
  not elaborate.
- Completeness: 7 layers, 32 sections, each with a Needs line (the plan lists 32 targets and 122
  tests); every theorem with hypotheses and a locator; every Check I recomputed is true and tests
  something (N01 aside). The layers are named by their mathematics and each rests on several
  sources.
- Manifest: 20 entries, every work the README cites is recorded, 18 certified and 2 uncertified,
  no path in it.
- Overlap facts: no open pull request changes this roadmap, drops an id it cites, or defines an id
  it cites only in a revision; it is no second copy of a roadmap on main.
- Downstream use: the structure theorem for Dir-minimizing special Q-valued maps
  (DeLellisHirschMarcheseSpolaorStuvard2026 Theorem 3.1, README consumers), 6 clauses: special
  Q-points → 1.2; W^{1,2}(Ω, 𝒜_Q) → 2.2; Dir-minimizing, local form → 2.3; singular set → 1.9;
  frequency → 2.4; α-homogeneous → 1.5.
- Downstream use: a relaxed minimizer under (p, q)-growth and ellipticity
  (DeFilippisMingione2025, README consumers), 5 clauses: ℱ → 5.1; growth → 5.2; ellipticity → 5.3;
  local and relaxed minimizers → 5.4, 5.5; Lavrentiev gap → 5.6.
- Downstream use: ω_k(M) realised by min-max hypersurfaces with multiplicities (Zhou2020
  Section 5), 4 clauses: ω_k → 3.5; sweepouts and nonconcentration → 3.1, 3.4 (the class λ̄ → 3.3,
  with the two planned GeometricCurrents sections as providers); hypersurfaces with multiplicities
  → 4.4; regular and singular sets → Varifolds §9.1.
- Filed text: 25 sections compared; departures: none. The frequency function (2.4), the first
  Check of the relaxation (5.5) and the first Check of stationary points (6.2) are carried as
  corrected in the earlier rounds (rows `corrected:` in the repair reports of rounds 2, 3 and 4);
  the two-valued section is carried as the citation of HarmonicMapsDictionary §7.1 with its
  comparison in 1.4; the filed cycle space Z_n(M; ℤ/2)_0 is B_n(M; ℤ/2) of GeometricCurrents §G4h;
  the filed citations of roadmaps that exist under no such name follow their content as the
  design's report records (board issue 41463, the Needs lines of the Möbius energy and of the
  Almgren–Pitts width). The route clause and the Check added to 1.3 in this round are the design's
  additions, true and sourced.

Overlap check: read GeometricCurrents, Varifolds, GeometricMeasureTheory (main), HarmonicMapsDictionary, MinimalSurfacesInThreeManifolds, MinimalConesAndBernsteinProblem and AllenCahnPhaseTransitions (open) and the two open revisions of GeometricCurrents; shared objects: currents and cycle spaces modulo p, owner GeometricCurrents (cited); two-valued sections and the stress–energy tensor, owner HarmonicMapsDictionary (cited); double-well potentials and the surface tension, which AllenCahnPhaseTransitions §1.1 owns for a wider class on Euclidean space and which 4.3 states for Guaraco's class on a manifold with the comparison, that roadmap being outside the merge order (settled in the second round); MinimalSurfacesInThreeManifolds Layer 10 owns the Simon–Smith width of saturated families of smooth surfaces in a three-manifold, a different object from the Almgren–Pitts widths of cycle-space sweepouts of Layers 3–4, and MinimalConesAndBernsteinProblem shares nothing; cohomological sweepouts, the volume spectrum, Q-valued maps, the Lavrentiev gap, inner variations and the Möbius energy are stated by no other roadmap, on main or open (searched by object).

Source independence: 16 passages compared with 10 sources, none shared beyond formulas and standard names; largest share DeLellisSpadaro2011, 21 of about 98 locators; contents compared with DeLellisSpadaro2011 (elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, its material being spread over 1.1, 1.3, 1.5, 1.6, 1.9, 2.1, 2.3 and 2.4 among other sources.

Research link: the roadmap states the vocabulary in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; README "Downstream consumers" and the texts read.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. AMS 211 (2011), Comm. Pure Appl. Math. 75 (2022), J. AMS 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues as the manifest's DOIs and the References give them, publishers' pages not opened.

## Not verifiable

- OHara1991 and HutchinsonTonegawa2000: paywalled, cited without locators, not read.
- Bishop2025 (1.1), Theorem 1.2 and Definition 8: not reopened this round (no sampled target); the
  normalisation of 7.1 was recomputed on the circle in the third round (E = 4).
- Agreement of the arXiv numbering with the published versions named in the References.
- LiWang2025, Bellettini2025, HeWentworthZhang2026, GasparGuaraco2018, Guaraco2018,
  HirschSpolaor2026 and ChanFernandezRealFigalliSerra2026 carry no sampled target this round and
  were not reopened.
- The proofs of the two planned GeometricCurrents sections: their statements were tested on
  instances, not proved here.
- Ownership against open pull requests was checked by searching the open roadmaps for the objects
  named in the Overlap line and reading the closest ones, not by reading every open roadmap.
- Elaboration: there is no Lean file at the design stage, and this lane does not elaborate.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, equation (3.41): the source says a map on B_ϱ is α-homogeneous when f(y) equals |y|^α times f at the point ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects a stated result.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ea7fce8a56752a94e194f4132b39c5f638fd10d2", "job": "REV-DESIGN-GeometricCalculusOfVariationsDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
