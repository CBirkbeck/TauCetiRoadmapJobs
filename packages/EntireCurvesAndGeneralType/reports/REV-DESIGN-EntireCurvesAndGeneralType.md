<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38394#issuecomment-7838458620 -->
Review (claude) of 69b1681

Verdict: needs_changes

**Source independence:** 33 locators and 8 further passages (Conventions, routes of 1.4(g), 2.3(c), 4.4(c), 5.4(c), 6.4(g), Remarks of 4.5 and 5.4) compared with 1 source, none shared (the cited files are Lean code without prose, and no identifier of theirs is used as a name); largest share AAC26, 33 of 33 locators; contents compared with AAC26 (its folders and the order of its steps): independent.

**Research link:** The layers set up the statement and the tools of the theorem "no entire curve on the cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); Layer 1 states the Kodaira dimension of Iitaka (1971). Rests on the README and AAC26, AH/ModelsAndBlowups/Dominates.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for the headlines of Layers 4–6, carried only by the unrefereed Alpöge–Anonymous–Claude development. Field: mathematics. No author match. Headline 1 is classical (Iitaka, J. Math. Soc. Japan 23, 1971; publisher's page seen, text not read); the README cites no reference for it.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Remark of 1.2 says that d_S is the Kobayashi pseudo-distance of the image of S in projective space, which is false for a set S that is not stable under nonzero scalars

   Section 1.2 defines the chain pseudo-distance for every subset S of ℂ^N and its bullets (monotonicity, linear maps) are stated at that generality, and Downstream consumers promises that a roadmap on Kobayashi hyperbolicity "would identify its pseudo-distance, lifted to cones, with §1(c)". A reader who takes the Remark (line 78) at the generality of the section gets a false comparison. Take N = 2 and S the unit sphere of ℂ². A holomorphic X on the disc with |X_1|² + |X_2|² = 1 has Δ(|X|²) = 4(|X_1′|² + |X_2′|²) = 0, so X is constant; by induction on the chain relation every chain from p ends at a multiple of p, so d_S(p, q) = ∞ for p, q ∈ S not proportional. The image of S in ℙ¹(ℂ) is all of ℙ¹(ℂ), whose Kobayashi pseudo-distance is 0. So the two sides are ∞ and 0.

   For S stable under nonzero scalars the sentence is right: a disc in the image lifts to ℂ^N ∖ {0} and the lift lies in S. The smallest change is to add that hypothesis: "For S stable under multiplication by nonzero scalars (as S(V) is), d_S is the Kobayashi pseudo-distance of the image of S …". On the unit sphere the repaired sentence no longer applies.

2. **F02** (P2) The Examples of Layer 3 state that the punctured polydisc is pseudoconvex, which is false in ℂ^n for n ≥ 2

   Everywhere else in the text "punctured" means "with the origin removed" (punctured line, punctured axes, punctured cone), so the example (line 291) reads as B(0, s) ∖ {0}, and it is offered as a consequence of 3.3. For n = 2 that set has no exhaustion as in 3.3(d). Suppose ρ were one. The discs D_t = {(z_1, t) : |z_1| ≤ s/2}, 0 < |t| < s/2, lie in the set, their boundary circles lie in the compact set {|z_1| = s/2, |t| ≤ s/2} on which ρ ≤ a for some a, and ρ restricted to each disc is subharmonic, so ρ ≤ a on every D_t. The sublevel set {ρ ≤ a} then contains the points (0, t), which converge to the origin, outside the set: it is not compact. (For n = 1 the punctured disc is pseudoconvex, by the second bullet of 3.3 with h = z.)

   What the two bullets of 3.3 give is the polydisc with a coordinate hyperplane removed, or a product of punctured discs. The smallest change: "The polydisc with the hyperplane {z_1 = 0} removed (for n = 1 the punctured disc) and the complement of a hypersurface in ℂ^n are pseudoconvex (3.3)." The Kontinuitätssatz argument above does not apply to it, since the discs D_t then leave the set only through {z_1 = 0}.

**Summary.** The design needs changes, but only two one-clause repairs: every definition and theorem of the six layers recomputed sound, all 33 source locators and all step numbers hold, and every supplier section exists and states what is used. The two findings are false sentences beside the results: the Remark of 1.2 identifies the chain pseudo-distance with a Kobayashi pseudo-distance for every set S, which fails for sets that are not stable under scalars, and the Examples of Layer 3 call the punctured polydisc pseudoconvex, which fails in dimension at least two. There are six small corrections and two format notes, none blocking.

## C01 — The boundaries with neighbours do not name SingularHermitianMetricsAndL2Methods, which already defines weak pseudoconvexity and owns plurisubharmonic functions

SingularHermitianMetricsAndL2Methods (on main, in the folder of RiemannHypothesisForDirichletLFunctions) defines in its Conventions a weakly pseudoconvex complex manifold by a smooth plurisubharmonic exhaustion, the notion that 3.3(d) defines for open sets of ℂ^n, and its Layer 0 owns plurisubharmonic functions with values in [−∞, ∞) (§0.1), its Layer 3 Hörmander's estimates on pseudoconvex domains (§3.1). The paragraph "Plurisubharmonicity" under Boundaries with neighbours (line 708) says instead that plurisubharmonic functions without smoothness "are defined in EntireCurvesAndGeneralTypePartIII", a roadmap that is neither on main nor an open pull request nor a package on the board.

A reader cannot tell from the text that 3.3(d) is the open-set case of a notion a roadmap on main names, nor who owns non-smooth plurisubharmonic functions. Would the paragraph say: weak pseudoconvexity of a complex manifold is defined in the Conventions of SingularHermitianMetricsAndL2Methods, 3.3(d) is its case for open subsets of ℂ^n with the two closure properties that roadmap does not state; plurisubharmonic functions without smoothness are owned by its Layer 0; the disc and viscosity forms are outside this roadmap and planned for Part III.

## C02 — The route of 1.4(g) cites `exists_isTranscendenceBasis'` for a statement that declaration does not make

The route (line 119) needs "a generating set of a field extension contains a transcendence basis" and cites `exists_isTranscendenceBasis'` "applied to the generating set". At the pin that theorem (`Mathlib/RingTheory/AlgebraicIndependent/TranscendenceBasis.lean`) only says that some transcendence basis exists, indexed by some type; it has no generating set in its statement. The declaration that gives the step is `exists_isTranscendenceBasis_between` in the same file (for s ⊆ t with s algebraically independent and the algebra algebraic over the subalgebra generated by t, a transcendence basis u with s ⊆ u ⊆ t), with s = ∅ and t the set of ratios. Replace the name in the route, in the needs line of (g) and in the Mathlib contract.

## C03 — Several "[step k]" labels cover clauses that the step of the source does not contain

The Conventions say a step number locates a statement in the fields of the source's structure. Four labelled statements go beyond their step, and a reader who opens the step does not find the clause: 3.1(b)(iii) (step 2 has the Green–Jensen formula and the ∂̄ formula only; AAC26, AH/HolomorphicPeakFunctions/Space.lean, the two clauses of the definition behind field 2); properness in 2.2(a) (step 64 gives a realising scheme only; AH/ModelsAndBlowups/Dominates.lean); 4.3(b)(vii) (step 30 ends with the clause (vi); AH/HyperbolicCones/Regular.lean); and separating transcendence bases in 6.3(c) (step 75 assumes an embedding of k in ℂ, hence characteristic 0). Each addition is correct and has its route here. Say at each that the clause is this roadmap's addition to the step.

## C04 — The Conventions describe the source's inner product as Σ u_i·conj(v_i), but the cited definitions conjugate the first argument

The last sentence of "Points and vectors" (line 20) says the source development writes ⟨u, v⟩ = Σ u_i·conj(v_i), "which is ⟪v, u⟫ here". In AAC26, AH/HyperbolicCones/Cone.lean, the Gram determinant, the Fubini–Study length and the Hermitian form of a matrix are written with the star on the first vector (star (B a) ⬝ᵥ B b, star y ⬝ᵥ V, star V ⬝ᵥ H V), which is Mathlib's ⟪u, v⟫ and the convention of this README; no cited file introduces a bracket ⟨u, v⟩. The sentence sends a reader looking for a transposition that is not there. Delete it or say that the source's dot-product expressions agree with ⟪·, ·⟫.

## C05 — The Dependencies of Layer 6 omit Layers 1 and 3

The closing line of Layer 6 (line 658) lists Layers 2, 4 and 5, while the needs line of 6.2 cites 3.3(d) (the pseudoconvex Ω of 6.2(b)) and 6.3(c) uses the separating transcendence bases of 1.3(d). Add Layer 3 (3.3(d)) and Layer 1 (1.3(d)); add 1.3(d) to the needs line of 6.3(c) as well.

## C06 — The Kodaira dimension is called "the classical form of Iitaka's" and the valuative criterion of 5.1(f) is classical, but neither carries a locator and the References list one work

1.4(f)–(g), 1.5(h) and 5.1(f) are this roadmap's statements of classical results, proved here by complete routes, and the reference list holds the Lean development alone. A reader who wants the classical statement (and a maintainer who checks that the first headline is published mathematics) has nothing to open. Add a reference with a locator for the Kodaira dimension as a transcendence degree (the DOI 10.2969/jmsj/02320356 resolves to S. Iitaka, On D-dimensions of algebraic varieties, J. Math. Soc. Japan 23 (1971); I saw the publisher's page, not the text, so the locator is the author's to supply), and one for the valuative criterion of integral dependence on an ideal.

## N01 — One needs line serves several statements in 4.6, 6.2 and 6.4, and the defining sections 5.2, 6.1 and 6.5 have none

6.2(a) is listed behind 3.3(d), which only 6.2(b) uses; 6.4(e) behind 6.4(f), which only (g) uses; 4.6(f) behind the Lebesgue-number lemma of (e). A needs line for each lettered statement, and one for the definitions of 5.2 (2.1, 5.1, 1.3(d)), would let them be built separately.

## N02 — The statement of 4.2(a) is headed "For B = (B_1, …, B_k)" and then speaks of V_1, …, V_k

The family B of the heading does not occur in the three clauses; the heading should introduce V_1, …, V_k.

## Questions for the author

- Parts II–IV are announced with their section numbers, and Part III is described as holding "plurisubharmonic functions in disc and viscosity form, L² estimates". SingularHermitianMetricsAndL2Methods on main owns plurisubharmonic functions (Layer 0) and L² estimates for ∂̄ (Layer 3). Is Part III meant to cite those layers? Nothing here depends on the answer.

## Verified sound

**Dependency check.** Output: `candidate: EntireCurvesAndGeneralType is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)`; `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`. No UPWARD or CYCLE line. The plan declares no gap and the text has none.

**Sources.** All 33 AAC26 locators of the README were opened in the cached texts of the files at commit 91ea0fd, among them every sampled target (1.3, 2.1, 2.2, 3.1, 3.2, 4.1, 4.4, 4.7, 5.1, 5.3, 5.4, 6.1, 6.2, 6.4, 6.5). The step numbers were recomputed from the order of the 85 fields of the structure in AH/AnalyticStepProofs/BirationalData.lean: 2, 3, 18, 23, 24, 30, 31, 32, 47, 57, 64–68, 70–80 and 82 are the fields the README says (through the implications defined in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean and AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean). Statements compared hypothesis by hypothesis: the projective variety, model, charts, pluriforms, regularity and divisorial rings (ProjVariety.lean); general type at all valuation rings (IdealCondition.lean); chains and hyperbolicity modulo a set (Chain.lean); absence of entire curves, step 57 and framed maps (Brody.lean); cones, frames, curvature fields, Φ, ω and the Green integral (Cone.lean); steps 18, 30, 31, 32, 47 (Regular.lean; Field.lean proves step 31); branched-cover data and steps 23, 24 (EqnRoot.lean); realisation, steps 64–68, domination, data, sections, steps 70–80 and 82, Theorems A and B (Dominates.lean; PluriFormPiTensorProduct.lean proves step 72, MvPolynomialAeval.lean step 74 with the constant [K : k(ξ)]·(S + 1)^(n−1) of the README, MvPolynomial2.lean step 82; IntegralFilter.lean holds the two final theorems). The author flagged no locator as unverified.

**Library names.** All 125 backticked Mathlib and Tau Ceti names resolve at the pins and all 40 file paths exist. Opened and compared with the use made of them: `iInf_valuationSubring_superset` (`Mathlib/RingTheory/Valuation/LocalSubring.lean`); `TauCeti.montel` (domain a proper complex normed space, every member holomorphic on Ω, `IsLocallyBoundedOn`: the eventual form of 3.2(c)(iii) is indeed not an instance); `TauCeti.cauchyPompeiu_jordanBoundaryCycle` (the formula of the route of 3.1(ii), with (2π)⁻¹ and f_x + i·f_y); `TauCeti.fubiniStudyHermitian` (denominator π‖z‖⁴, so FS = π·Re as the Conventions say); `TauCeti.leviForm_apply_self`, `leviForm_comp_apply` (g complex C² at the point), `leviForm_scalar_comp_apply` (the factor 1/4); `TauCeti.mul_norm_sq_le_setIntegral_ball` (inner product spaces only, so the polydisc inequality 3.2(c)(ii) is not in the library); `Algebra.FormallyEtale.of_isSeparable`; the instance `IsProper (Proj.toSpecZero 𝒜)` under `Algebra.FiniteType (𝒜 0) A`; `Scheme.Hom.dense_smoothLocus_of_perfectField`; `IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`. `TauCeti/Analysis/Complex/Pseudoconvex.lean` has pointwise strong pseudoconvexity of functions, not the open-set predicate of 3.3.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5(h) | EllipticSurfacesAndUniruledness §0.1 | yes, main | yes | `canonicalSheaf`, `canonicalPower` take `[Smooth (S ↘ Spec k)]` over any field |
| 1.5(h) | SchemeAndStackFoundations §0.6 | yes, main | yes | reflexive extension over complements of depth ≥ 2; locally free sheaves reflexive |
| 2.3(c) | StableReduction §4.1 | yes, main | yes | blow-up of a quasi-coherent ideal is Tau Ceti's, with the universal property |
| 2.4(d) | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, main | yes | generically reduced Noetherian quasi-excellent ℚ-schemes; regular centres; isomorphism over the regular locus |
| 2.4(d) | ResolutionOfSingularitiesCharacteristicZero §7.8 | yes, main | yes | the source is smooth over a field of characteristic 0 |
| 2.4(d) | StableReduction §4.1 | yes, main | yes | as above |
| 3.1(b) | ComplexHessianEquations §7.1 | yes, main | yes | Green representation on a disc and Jensen's formula at the centre |
| 1.5 Remark | LogPluricanonicalForms §2.1 | yes, main | yes | over ℂ; its scope excludes a general Kodaira-dimension function |
| 1.5 Remark | MinimalModelProgramDictionary §3.4 | yes, open, earlier in the order | yes | log general type by birationality to Proj of a finitely generated ring |
| 4.5 Remark | ComplexKahlerGeometry §7.2; ComplexHessianEquations §6.1 | yes, main | yes | ω_FS with i/(2π); the Ricci form |
| Scope | ComplexKahlerGeometry §3.1; ComplexComparisonPartII C1.6; GlobalHolomorphicFunctions §6.4; IntegralClosureOfIdealsAndReductions; HilbertModularSurfaces Layer 6 | yes, main | yes | the valuative criterion is among the "not treated" items of IntegralClosureOfIdealsAndReductions; κ ∈ {−1, 0, 1, 2} in HilbertModularSurfaces |

**Adversarial pass.**

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 1.2(c) chain distance | S = ℂ² ∖ {0}; unit sphere of ℂ² | line p + Rz(q − p): length log((R+1)/(R−1)) → 0; sphere: only constant discs, d = ∞ off multiples | definition and Checks hold; Remark fails on the sphere | R01 |
| 1.3(d) R_m | k(t), m ≥ 1; n = 0; 𝔽_p(s)(t, s^(1/p)) | f·t^(2m) at ∞ needs deg f + 2m ≤ 0: f = 0; R_m = K; dim Ω = 2 | holds | none |
| 1.4(g) general type ⇔ κ = n | n = 0, K = k; P_m not a line | m = 0 witness exists, κ = 0; ω_i = β_1 ⊗ ⋯ ⊗ α_i ⊗ ⋯ ⊗ β_n = r_i·ω_0 in the same order of factors | holds for every field | C02 (name only) |
| 1.5(h) sections = R_m | ℙ¹, 𝔸¹, Spec L, imperfect k | 0 = 0 for m ≥ 1; k[t](dt)^m ≠ 0 against 0; L = L; local rings at codimension 1 are discrete valuation rings containing k | holds | none |
| 2.1 realising scheme | (1), (1, t), (1, u², u³) | transition maps are identities of A_b[x_b/x_c] ⊆ K; cusp chart k[u², u³] | holds | none |
| 2.2(a), 2.3(b), (c) | ℙ² blown up at [1:0:0] | e = 1, g = (s, t); charts k[s, t/s], k[s/t, t]; x′_(0,1) = 1 | holds | C03 |
| 3.1(b) | u = \|z\|²; g = conj z; g = z | m(u) − u(0) = 1 and (2/π)·2π·∫_0^1 r·log(1/r) dr = 4·(1/4) = 1; π = π; π = π | holds | C03 |
| 3.2(c)(ii) | n = 0; h = 1 − 2\|z\|²/s² | 1 = 1; mean of \|h\|² is ∫_0^1 (1 − 2τ)² dτ = 1/3 < 1 | holds | none |
| 3.2(c)(iii) | h_k = 1/(z − 1/k) on D ∖ {0} | pole 1/k ∈ Ω for k ≥ 2; limit 1/z | holds | none |
| 3.3(d) and bullets | ℂ with h = e^(z²); B(0, s) ∖ {0}, n = 2 | x² − 2x² = −x² on the real axis; discs D_t force a non-compact sublevel | definition and bullets hold; example fails | R02 |
| 4.1 cones | y_1y_2; y_1²; conic; c = 0 | gradient (0, a) ≠ 0; (2y_1, 0) = 0 on zeros; (t², −2t, 1)·(0, 1, 2t) = 0 | holds | none |
| 4.2(a) | k = 1; y = 2e_1, V = e_2; k = 2 | equality; 4 = 16·(1/4); 4 ≤ 25/4 | holds | N02 |
| 4.4 curvature field | conic at (1, 0, 0); ℂ^(n+1); \|y\|⁻²·I | Gram = 1 + 4a + a² (a = \|t\|²), Levi form 4; K = 0; K(y)y = y/\|y\|² ≠ 0 | holds; agrees with −Ric + (n+1)FS = 2 + 2 | none |
| 4.5(d)(iv) Jensen identity | ℂ², X = (1, z) | both sides −2·log 2 (∫_0^1 r·log(1/r)/(1 + r²)² dr = (log 2)/4) | holds | none |
| 5.1(f) | t ≼ {1, t}; r = 1 | t² − (1 + t)t + t = 0; integrality over k | holds | C06 |
| 5.2 data and sections | k(t), (1, t) | μ = ±1; H(E, j) = polynomials of degree ≤ j − E | holds | N01 |
| 5.4(c) | general O; k(t); plane cubic | c_i ∈ (ξ̂_i′/ξ̂_i0)^j·(ξ̂_i/ξ̂_i0)·ξ̂_i0^(j+1−m)·O ⊆ O for j < m; H(3m, j) = 0 for j < 3m; H(3m, m) ≠ 0 with κ = 0 | holds, j < m sharp | none |
| 5.5(d) | j = 0; t² + 1; w² = t | constants; degree 2 ≤ j iff j ≥ 2; 1 ≤ 2j iff j ≥ 1; weighted degrees add to j·d | holds | none |
| 5.6(e)(ii) | k(t); plane cubic | max(0, j + i − E + 1) ≤ i; 3(3j + 3i − E) ≤ 9i when 3j < E | holds, C independent of E | none |
| 6.1, 6.2 | P = t² − ξ, Δ = 4ξ; a = 1, 2 | 4ξ = −4P + 2t·∂_tP; ρ_a(ξ_0) ≤ \|ξ_0\| for a ≥ 2 since 4^a·r^(a−1) ≤ (2 + r²)^(a²) (r ≤ 1: 2^(2a) ≤ 2^(a²); r ≥ 1: (2 + r²)² ≥ 8r²); ρ_1(1) = 4/3 > 1 | holds for large a | none |
| 6.3(d) | w² = ξ | 1/(2√ξ) on both sides | holds | none |
| 6.4(e), (g) | r = 0; c = (1, −1); all G_j = 0 | F ≼ ∅ never; hypothesis holds and conclusion fails without independence; with G = 0 the F_a are multiples of P | holds | none |
| 6.5(h), (i) | k(ξ), model (1, ξ); n = 0 | Gram = 1, \|u\|²·Gram = 1 + \|ξ\|², P_l = 1, B = 1; q ≤ deg P | holds | none |
| Summary headlines | each against its section | same hypotheses (n ≥ 1; any fields; characteristic 0 and j < m; frames on the closed disc) | agree | none |

**Duplication audit.** By object, in the pinned libraries and the roadmaps on main and open: no Kodaira dimension function, no general-type predicate for field extensions, no chain or Kobayashi pseudo-distance, no cones with curvature fields, no domination relation, no branched-cover data is stated elsewhere (HilbertModularSurfaces uses κ of a surface as a classification value; BallQuotientsAndComplexHyperbolicLattices mentions the Kobayashi distance without defining it). Weak pseudoconvexity is the one shared notion (C01).

Overlap check: read SingularHermitianMetricsAndL2Methods, LocalUniformization, LogCalabiYauPairs, NormalizedLinksAndModelFunctions (and LogPluricanonicalForms, HilbertModularSurfaces, MinimalModelProgramDictionary); weak pseudoconvexity by a smooth plurisubharmonic exhaustion is defined in the Conventions of SingularHermitianMetricsAndL2Methods for manifolds and owned here only as the open-set predicate of 3.3 with its two closure properties; plurisubharmonic functions are owned by SingularHermitianMetricsAndL2Methods Layer 0; nothing else shared.

**Organisation.** The layers are named by their mathematics and do not follow the source: the source's steps appear in the order 64–67, 2–3, 18–57 and 68, 70–74, 23–24 and 75–82, and its folders are split across layers (Layer 6 draws on two of them).

Downstream use: Theorem A of the family (target scope; Summary), 6 clauses: projective variety → 1.1(a); dimension n ≥ 1 → 1.1(a) with Mathlib `IsTranscendenceBasis`; k → ℂ → Conventions (`Algebra k ℂ`); S(V) → 1.1(a); no entire curve → 1.2(b); general type → 1.4(e). The proof is outside this roadmap (planned Part IV), as the text says.
Downstream use: Theorem B, 2 further clauses: hyperbolic modulo a set → 1.2(c); the zero set of a homogeneous G ∉ I → 1.1(a).
Downstream use: sections give general type (5.4(c)), 5 clauses: characteristic 0 → hypothesis; model → 2.1; data → 5.2 (existence 5.3(b)); section at ((n + 2)m, j) → 5.2; general type → 1.4(e).

Source independence: 33 locators and 8 further passages (Conventions, routes of 1.4(g), 2.3(c), 4.4(c), 5.4(c), 6.4(g), Remarks of 4.5 and 5.4) compared with 1 source, none shared (the cited files are Lean code without prose, and no identifier of theirs is used as a name); largest share AAC26, 33 of 33 locators; contents compared with AAC26 (its folders and the order of its steps): independent.

Research link: The layers set up the statement and the tools of the theorem "no entire curve on the cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); Layer 1 states the Kodaira dimension of Iitaka (1971). Rests on the README and AAC26, AH/ModelsAndBlowups/Dominates.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for the headlines of Layers 4–6, carried only by the unrefereed Alpöge–Anonymous–Claude development. Field: mathematics. No author match. Headline 1 is classical (Iitaka, J. Math. Soc. Japan 23, 1971; publisher's page seen, text not read); the README cites no reference for it.

## Not verifiable

- Elaboration: not available in this lane and not applicable to a design (there is no `Suggested.lean`); nothing was elaborated.
- The detailed estimates behind the outlined routes of 6.2(a)(iii), 6.2(b), 4.4(c), 4.6(e), (f) and 5.6(e)(ii): the statements were compared with the source's, which are machine-checked; the README's outlines were read for consistency, not reproved.
- The counting lemma that 5.6(e)(ii) attributes to the development sits in a file that was not among the cached texts; the constant was checked in MvPolynomialAeval.lean, which applies it.
- Ownership against open pull requests was checked through the search of their heads, not by reading every open roadmap.
- Iitaka's article: the publisher's page was reached, the text was not.

## Source issues

- none

## For the human reviewers

- The family's goal (no entire curve implies general type; Theorems A and B of AAC26) is, in the refereed literature, an open conjecture of Lang; its only source is the unrefereed Lean development. This roadmap proves neither.
- Decision 1 was applied by source (the Alpöge–Anonymous–Claude repository, project 04); a maintainer may wish to confirm that it extends to this project, which is complex-analytic rather than arithmetic Gaussian geometry.
- Licence: AAC26 is stated as Apache-2.0 in the manifest; statements are restated in prose, none of its code is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "69b168151ba07a51558e2038a042c4e77722f6af", "job": "REV-DESIGN-EntireCurvesAndGeneralType", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
