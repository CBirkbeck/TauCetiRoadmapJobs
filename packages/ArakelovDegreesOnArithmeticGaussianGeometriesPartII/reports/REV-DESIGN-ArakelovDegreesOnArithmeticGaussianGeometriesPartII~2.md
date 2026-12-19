<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39064#issuecomment-7857955082 -->
Review (claude) of 80f270b

Verdict: accepted

**Source independence:** 17 passages compared with 1 source, none shared; largest share AAC26, all 78 file locators; contents compared with AAC26 (its folders under Framework and LocalDegreesAtPrimes): independent.

**Research link:** Layers 5–7 are three of the ten conditions that the Lean development of Alpöge, Anonymous and Claude (2026; readable edition Sutherland) bundles at one constant for an Arakelov degree, and Layer 8 is its asymptotic place; this rests on the source (AAC26, MDD/ScalarColumnImage.lean) and on the README's downstream consumers. No refereed publication is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance here, the Alpöge–Anonymous–Claude proofs carrying all four headlines and the central notions (read in the source). The field is mathematics. The sharper constants (κ, 24·log 24, the factor 3) are the roadmap's own, with the source's forms kept as consequences.

**Summary.** The design is accepted: both findings and all nine minor remarks of the first round are repaired in the text, and the passages the repairs changed or added hold on every instance I computed. The fifteen sampled sections agree with the source files, every supplier citation of a changed section resolves to a section that states what is used, and the dependency check shows no upward or cyclic edge. There are three small corrections (two attributions to the source and one miscounted constant in the outline of 8.1) and one format note, none blocking.

Source independence: 17 passages compared with 1 source, none shared; largest share AAC26, all 78 file locators; contents compared with AAC26 (its folders under Framework and LocalDegreesAtPrimes): independent.

Research link: Layers 5–7 are three of the ten conditions that the Lean development of Alpöge, Anonymous and Claude (2026; readable edition Sutherland) bundles at one constant for an Arakelov degree, and Layer 8 is its asymptotic place; this rests on the source (AAC26, MDD/ScalarColumnImage.lean) and on the README's downstream consumers. No refereed publication is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance here, the Alpöge–Anonymous–Claude proofs carrying all four headlines and the central notions (read in the source). The field is mathematics. The sharper constants (κ, 24·log 24, the factor 3) are the roadmap's own, with the source's forms kept as consequences.

## The first round, finding by finding

- **F01 (1.5 restated the two-set projection inequality): repaired.** 1.5 now reads "For m = 2, (b) is the inequality for projections onto three sets of ContinuousRankLatticesAndFiltrationsPartII §5.3, with A = K(J_1), B = K(J_2) and C = K(J_1 ∩ J_2); this section uses it and does not restate it", (a) keeps only `d(p, P_K(p)) ≤ d(p, q) + d(q, P_K(q))`, and (b) is proved by induction from §5.3. The home is "Layer 5" in 1.5, in the scope section, in the contracts and in the plan record. I opened §5.3 at the head of that roadmap: A closed, convex and nonempty, B nonempty, C ⊇ proj_A(B), `d(y, C)² ≤ d(y, A)² + d(y, B)²`; the induction step uses exactly this with B = K(J_2 ∩ ⋯ ∩ J_m).
- **F02 (false one-cell bound in the route of 5.1): repaired.** The route now bounds single cells only "for a_k ≤ a − δ" and "for a_k ≥ a + 2δ" and treats "the two points around m" together by `δ·(f(a) + f(a + δ)) ≤ ∫ of f over [a, a + δ] + δ·f(m)`. Recomputed below.
- **C01 (locator of 4.1): repaired.** "(AAC26, FH/PowLeAdd.lean for the statement, FH/Swap.lean for the bounds on the block projections that the route uses.)" The statement is at AAC26 lines 97–102 of FH/PowLeAdd.lean.
- **C02 (generality of 1.4): repaired.** "(AAC26, FH/MetricSpaceMemElimFixData.lean, which states it for every set, metric space and map π.)"
- **C03 (cost of G in 2.4(b)): repaired.** "the first inequality of 2.2(c), with N = 1, bounds δ_ℚ(K₀, G) by cost(G) … cost(G) ≤ card ι·log(2 + card ι′) + card ι′·log 2 ≤ λ(card ι + card ι′)".
- **C04 (second extra term in 1.1): repaired.** "the two extra terms S_0 ⊓ S′_(2i+1) and S_(2i+1) ⊓ S′_0 of c^odd_(i+1) lie below S_0 ⊓ S′_(2i) and S_(2i) ⊓ S′_0".
- **C05 (2.3(b) in 8.1): repaired**, with one constant left over (C02 below). "Below, 2.3(b) does not apply, since T_J has no left inverse once M_J ≥ 1; instead the column join 2.4(a) …", and (r8) now comes from 2.4(b) with g = [e_J(−φ)⁻¹·t_J | 1].
- **C06 (owner of the Hadamard property): repaired.** 7.3: "The L² filtrations of Sub(1) form a Hadamard space (LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4)".
- **C07 (the norm ‖x‖): repaired.** 5.2: "of norm ‖x‖ (EntropyProfilesAndGaussianModels §5.4)", and the step ranks now come from §§8.5 and 10.3 there through the clause (chain).
- **N01, N02: repaired.** The Check of 1.2 uses "χ equal to 1 off ⊥ and to 0 at ⊥"; the Check of 7.3 reads "a near-maximiser of the 𝒢-invariant function".

The repair also changed, beyond what was asked, every citation of EntropyProfilesAndGaussianModelsPartII §§5.2 and 5.3 (that roadmap states its Layer 5 on the mixed alphabet only): the action on L² filtrations is now read on every coordinate alphabet through ContinuousRankLatticesAndFiltrationsPartII §8.2(d), and the stability of the step family through the Conventions of the base roadmap. Both are checked in the table of citations below. I looked for the repaired patterns in the rest of the design: no other section restates a supplier's statement (searched by object across main, the open roadmaps and the board), no other route cites 2.3(b) for a matrix without a left inverse, and no other citation of a mixed-alphabet section is used on a general alphabet.

## C01 — The source has 1.5(a), and the bound of 1.5(b) for m sets in the instance of 7.1; the design cites only the file with two sets and calls the m-set bound its own

A reader who looks for the source of 1.5 is sent to CG/DistLePow.lean "which has the case of two sets", and the manifest's note lists "the bound for m sets in 1.5" among the roadmap's own statements. The file FH/MetricSpaceMemElimFixData.lean, which 1.4 and 7.3 already cite, states both parts for the fixed sets of the coordinate subgroups: the inequality `d(p, P p) ≤ d(p, q) + d(q, P q)` (AAC26 lines 72–73 of that file) and the sum bound for the intersection of a nonempty finite family of coordinate sets, by the same induction (AAC26 lines 78–79).

What is the roadmap's is the statement for every compatible family in a Hadamard space. Add FH/MetricSpaceMemElimFixData.lean to the locators of 1.5 and of 7.1(b), and say in 1.5 and in the manifest's note that the source has the m-set bound for the family of 7.1.

## C02 — In the outline of 8.1, the upper bound from 2.3(a) has the constant 2λ(M_J + 2·card ρ), not 2λ(M_J + card ρ)

T_J has card ρ rows and M_J + card ρ columns, so 2.3(a), whose constant is 2λ(card ι + card κ), gives 2λ((M_J + card ρ) + card ρ). The sentence "plus 2λ(M_J + card ρ)" in the Boundedness step undercounts. Nothing depends on it, since either term is o(s_J); the (r8) step counts correctly (2λ(m_J + 2) for one row and m_J + 1 columns). Write 2λ(M_J + 2·card ρ).

## C03 — The sentence on the origin of 2.4(b) credits the roadmap with what the source has

After the locators of 2.4 the text says that "the comparison (b) with a logarithmic term for every bound N, and the constant 2λ in it, are this roadmap's statement of the source's lemma with 3λ". The source has both the form at N = 1 with 2λ (AAC26, MDD/FromColsHS.lean, lines 46–49) and the form with the term rank(tS)·log N for every N > 0, with 3λ (lines 69–73). Only the constant 2λ at every N is the roadmap's; say so.

## N01 — In the Summary, the invariance estimate is stated "for every y with integer steps within R" without the condition that y has finitely many step-generated values, and the paragraph on the asymptotic place omits the growth hypotheses of Layer 8 (lam_J → ∞ and lam_J² ≤ c₀·log u_J along the ultrafilter); one clause each would make the overview agree with 7.4 and 8.2.

## Verified sound

**Gate.** The dependency check on the design prints:

    candidate: ArakelovDegreesOnArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometries (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 163 edges, 0 problem(s)

No UPWARD or CYCLE line. Every `*Needs:*` line and Dependencies paragraph writes another roadmap's sections with its full name and a sign; no shorthand stands for another roadmap. The README has no gap token, no "must provide" contract, no machine path, no pull-request number, no LaTeX delimiter and no line number of a source. This is a design: there is no `Suggested.lean`; elaboration is not available in this lane, and nothing was elaborated.

**Principles.** No route-specific shortcut (statements on every coordinate alphabet and for every Arakelov degree, the source's weaker constants kept as consequences); a Part II whose base hands it exactly these objects (base roadmap, scope: the degree calculus, changed integral structures, preimages, the estimates for filtration heights and the asymptotic place "are planned for ArakelovDegreesOnArithmeticGaussianGeometriesPartII"); no algorithm; statements in the design's own words. The five sections whose home is a roadmap that is still a pull request (1.1–1.5) are stated here, each with the sentence naming its home, as the rule for such suppliers asks; the plan records each under its slug with this roadmap as supplier.

**Adversarial pass.** Rows for every passage the repairs changed or added, the sampled sections and the headlines. For Layers 1–7 outside these rows I relied on the first round's table, whose rows carry computed values; I recomputed the rows marked "again".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 route (repaired) | tent of width η < 1, δ = 1, θ = 0; indicator of [−1/2, 1/2], θ = 1/2; general cell | pair bound: δ(f(a) + f(a+δ)) = [(m−a)f(a) + (a+δ−m)f(a+δ)] + [(a+δ−m)f(a) + (m−a)f(a+δ)] ≤ ∫ + δ·f(m); tent: 1 ≤ η/4 + 1 and total 1 ≤ η/2 + 1; indicator: 2 = 1 + 1; cells [a_k, a_k+δ] for a_k ≤ a−δ, [a, a+δ], [a_k−δ, a_k] for a_k ≥ a+2δ tile ℝ | holds, sharp | none |
| 1.5(a), (b) (repaired) | ℝ³ coordinate subspaces, p = (1,1,1), m = 2 and 3; two lines at angle θ; m = 1 | m = 2: 2 ≤ 1 + 1; m = 3: 3 ≤ 1 + 1 + 1; lines: abs(p)² > 2·abs(p)²·sin²(θ/2) for θ < π/2; induction: C = K(J_1 ∩ J′) ⊇ P_(K(J_1))(K(J′)) is the hypothesis at (J_1, J′), J′ ∈ 𝒥 | holds; compatibility needed | C01 |
| 1.3 halving (sample) | const_0; w = 1_S on (1, 2) | (u₁)_a = w_(2δ⌈a/δ⌉), (u₂)_a = w_((2⌈a/δ⌉−1)δ); at a = −rδ: w_(−2rδ) = w_(−(2r+1)δ) = ⊤; 1_S: u₁ = const_0, u₂ = 1_S; (‖m°‖+δ)² ≤ ‖m°‖² + 2Rδ + δ² ≤ ‖m°‖² + 3Rδ | holds | none |
| 1.4 near-maximisers (sample) | Ψ = −Λy²/2; Λ → 0 | t² ≤ 2(a/Λ)t + 16ε/Λ ⇒ t ≤ a/Λ + ((a/Λ)² + 16ε/Λ)^(1/2) ≤ 2a/Λ + 4(ε/Λ)^(1/2); quadratic: 2·(2ε/Λ)^(1/2) = 2.83·(ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2) | holds | none |
| 1.1 grid lemma (again) | chain [0,1]; K² with χ = −val²; q = 0; i = 0, 1 of the odd/even identities | chain: 1.1 = 1.1; K²: −1/2 − 2 ≤ −1 and −1/2 > −1 without error; c_1 = S_1 ⊔ S′_1, c_2 = S_1 ⊓ S′_1; c^odd_2 ⊔ c^even_1 = S′_2 ⊔ S_1⊓S′_1 ⊔ S_2 = c_2; end terms c^odd_1 = c_1, c^even_(2^q) = c_(2^(q+1)); 2·2^(q−1)·q + 2^q − 1 ≤ 2^q(q+1) | holds | none |
| 2.4 (sample; (b) repaired) | ι = ι′ = 1; card ι = 0; S′ = 0 | G maps (x, x′) ↦ (x − g x′, x′), K₀ onto K (t(x − gx′) + t′x′ = 0); cost(G) = log 3 + log 2 = 1.79 ≤ λ(2) = 2.77; card ι = 0: card ι′·log 2 ≤ λ(card ι′); total (card ι + card ι′)·log 2 + λ ≤ 2λ | holds | C03 |
| 2.5 join inequality (sample) | S = S′; W ⊕ 0 and (1, ℓ)·W | cost(g) = card ι·(log 3 + log 2); log 6 + 2·log 2 = log 24 = 3.178 < 4; second Check: ≤ 2·log 2 − 2·log 24 < 0 | holds | none |
| 2.6 linear form (sample) | e = 1, p = (0,1), (q,1); e = 2 | e = 2: s = [[0, p₂, p₁], [0, 0, p₂]], s·m_p = p₂²·1, entries ≤ abs(p₂) when abs(p₁) ≤ abs(p₂); 2.3(b): rank S·log(abs(p₂)^e / abs(p₂)^(e−1)) − 2λ(2e+1); p = (q,1): −deg((−q,1)·W) within 2·log 2 of log abs(q), and 2λ(3) = 6·log 6 | holds | none |
| 2.3(a) constant (again) | ι = 0, κ = 1; general | κ·log(1+ι) + (2ι+κ)·log 2 ≤ (κ + 2ι)·log(2n) ≤ 2λ(n), n = ι + κ; at ι = 0, κ = 1: log 2 ≤ 2·log 2 | holds | none |
| 2.7(c) (again) | R = 1; R = 0 | Σ_(k<n) 3λ(2k+3) ≤ 3n·λ(2n+1); n = 2R: 6R·λ(4R+1) ≤ 6R·5R·4·log(2R) since 8R+2 ≤ 16R⁴ (10 ≤ 16 at R = 1) | holds | none |
| 3.1 filtration heights (sample) | const_c; 1_S; trunc_(1/2)(1_U); ξ = 0 | D(const_c) = 0 since deg W = deg 0 = 0; D(1_S) = −deg S; truncation: −deg(U)/2 < −deg U; 0·D = D(const_0) = 0 | holds | none |
| 3.2 local heights (sample) | t = 1, t = 0; S ⊆ S′; n = shift_c(o) | (b): h ≤ h(0) + h + 0 and h ≤ h + 0 + 0; (c) equality for nested; h_r(W, shift_c o) = c | holds | none |
| 4.1 preimage (sample) | Λ = W^κ; t = 0 | 2λ(ι+2κ) from 2.3(a) for the κ × (ι⊔κ) matrix E, plus (ι+κ)·log 2 ≤ λ(ι+2κ): total 3λ(ι+2κ), the source's constant; both Checks read −card κ·log N − 3λ ≤ 0 | holds | none |
| 5.2 Gaussian step estimate (headline, sample) | x = zero; A = 0; numerics | ∫_0^∞ h(P(Z ≥ u)) du = 0.90320, κ = 1.80639; 2·h(P(Z ≥ 1)) = 0.87487 ≥ log 2 = 0.69315; 2·log 2 + 4·3^(1/2) = 8.31450; (3 + 4·3^(1/2))·π = 31.19037; max of s(1 − 2·log s) is 2·e^(−1/2) = 1.213 ≤ 2; κσ + δ·log 2 ≤ C(σ + δ) for C ≥ κ ≥ log 2 | holds | none |
| 5.2(b) ranks on every alphabet (repaired) | x = zero; x = F(π_I) on one binary coordinate | chain law with p = q = ‖x‖, r = 0 gives the law of ‖x‖Z; ‖zero‖ = 0 gives const_0; ‖x‖² = log 2 and step rank 1/2 at 0 | holds | none |
| 6.3 box-sum inequality (headline, sample) | R = δ; constants | 24·log 24 = 76.2733 < 96; e = log 24 from 2.5 at card ι = 1; right side D(y) + D(z) + C·δ·log 2 at R = δ | holds | none |
| 7.1 coordinate subgroups (sample) | binary alphabet; I ∩ J = ∅; trivial action | σ(T) ∩ (I∖J) = σ(T ∩ σ(I∖J)) = ∅; s moves only (I∖J) ∪ σ(I∖J), outside J and outside S∖(I∖J); d(g·q, q) ≤ d(g·q, g·s⁻¹q) + d(s⁻¹q, q) = 2·d(s·q, q) ≤ 4·d(q_S, q) | holds | C01 |
| 7.2 midpoint concavity (sample) | y = z = const_0; Λ = 0 | ε₀ = C·R·log(2r)/2 + (3/2)ΛRδ: half of the box error plus (Λ/2)·3Rδ; −ε₀ ≤ 0 at constants | holds | none |
| 7.3 core statement (sample; neighbour step repaired) | B = 1; trivial change | (2a/Λ + 4(ε/Λ)^(1/2)) + 4(ε/Λ)^(1/2) = 2a/Λ + 8(ε/Λ)^(1/2) by 1.5(a); ⋂_i I_(s̄∖{i}) = ∅ for pairwise disjoint I_i; d(y°, const_γ)² = ‖y°‖² + γ²; Ψ_s ≤ B·a·x − Λx²/2 ≤ (B·a)²/(2Λ) | holds | none |
| 7.4 invariance estimate (headline, again) | a ≤ 1; R = 0; main case | B·a·t ≤ β·a·ϱ + 8β^(3/2)(aϱε/2)^(1/2) ≤ 2βaϱ + 8β²ε; (3/2)ΛRδ ≤ 3βa²R/N ≤ (3/2)R; 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 3β + 13.5β²R ≤ 16.5β²R ≤ 33β²R·log 3; 18·24·log 24 + 33 = 1405.92 < 1761; 3·B^(3/4) < B iff B > 81 | holds | none |
| 8.1 boundedness and (r8) (repaired) | κ empty; base word; one row t_J with entries ≤ exp(c·s_J), φ ≤ −c | 2.4(a) with W^ρ first: δ_ℚ(X_J, T_J) = card ρ·log e − δ_ℚ(K_J, [0 | 1]) ≥ card ρ·log e − (M_J + card ρ)·log 2; (r8): t·g = [t_J | e] = T_J, entries of g ≤ 1, T_J X_J = W, so δ ≤ log e + 2λ(m_J + 2); both sides/s_J → −φ, r_φ = 0, which gives the supplier's (r8); upper constant of the boundedness step is 2λ(M_J + 2·card ρ) | holds | C02 |
| 8.2 asymptotic place (headline, sample) | constant sequences; ξ = 1, z = y | the hypotheses (𝒰 finer than cofinite, lam → ∞, lam² ≤ c₀·log u) and the six properties match the source's structure and its existence theorem clause by clause; 0 → 0 in (i), (iii) | statement matches; route outlined | N01 |
| Conventions, g·y (repaired) | const_c; binary alphabet | a monotone rank-preserving f with f(⊤) = ⊤, f(⊥) = ⊥ fixes const_c and commutes with shifts levelwise; isometry, dilations and ∗ from the supplier's 8.2(c), (d) | holds | none |

**Supplier citations of the changed sections.** Each was opened in the supplier as it is now: on main for CATZeroSpaces, at the open head for the seven roadmaps that are pull requests, and on the board for the three that are not yet pull requests (the base roadmap in its package, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII in their accepted designs). Abbreviations: AD = ArakelovDegreesOnArithmeticGaussianGeometries, AGG = ArithmeticGaussianGeometries, AGG2 = ArithmeticGaussianGeometriesPartII, CRLF = ContinuousRankLatticesAndFiltrations, CRLF2 = its Part II, LS = LatticeSystemsWithRealScalingAndPlaces, EPGM = EntropyProfilesAndGaussianModels, EPGM2 = its Part II, RMRF = RealisationOfMatrixRankFunctionals.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EPGM2 §5.2 | yes | yes | action by isometries fixing const_c, commuting with ∗, dilations and shifts; on the mixed alphabet, as the text now says |
| Conventions | CRLF2 §8.2(d) | yes | yes | a group acting by rank-preserving automorphisms acts on each 𝔉(Sub(ι)) by isometries fixing const_0 and commuting with dilations and ∗ |
| Conventions | AGG2 (Conventions) | yes | yes | reads Gaussian geometries and the action g·y on every coordinate alphabet through CRLF2 §8.2(d), with shifts and every const_c |
| Conventions | AD (Conventions) | yes | yes | step family closed under ∩, +, images and preimages under rational matrices, and stable under 𝒢 on every coordinate alphabet, with its derivation |
| 1.1 | CRLF §2.1 | yes | yes | with u_k = S_(k−1), w_k = S′_(n+1−k), m = n + 1 both sides are the two forms of c_n |
| 1.2 | CRLF §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | yes | yes | discretisation value x_(θ + δ⌈(a − θ)/δ⌉) as in the Conventions |
| 1.5 | CATZeroSpaces §§1.1, 3.3 | yes | yes | on main |
| 1.5 | CRLF2 §5.3 | yes | yes | C need only contain proj_A(B); d(y, A) = d(y, proj_A(y)) is stated there |
| 2.1 | EPGM2 §5.2; AD (Conventions) | yes | yes | §5.2 has the stability of the step family on the mixed alphabet; AD's Conventions on every alphabet |
| 2.1 | AD §§1.4, 2.1, 2.2; AGG2 §5.3; CRLF §§9.2, 9.4, 10.2 | yes | yes | (D1)–(D8) as used: (D7) with rank·log max and cost, (D8) with card(ι ⊔ κ)·log 2 |
| 2.4 | AD §§1.1, 1.2, 1.4, 2.2, and 2.3 in a Check; AGG2 §3.2; AGG §2.1; CRLF §10.2 | yes | yes | §3.2(c) direct sums; (R4); lines within 2·log 2 of −log abs(q) |
| 3.1 | AD §§2.1, 2.2 and Conventions; EPGM2 §5.2; CRLF2 §8.2; CRLF §§3.2, 3.3, 8.1 | yes | yes | deg W = deg 0 = 0 on every coordinate alphabet (§2.2(a)) |
| 5.2 | EPGM §§4.1, 4.3, 5.4 | yes | yes | §5.4 defines ‖x‖ for finitely supported filtrations |
| 5.2 | EPGM §§8.5, 10.3 | yes | yes | "finitely supported filtration" satisfies the closure conditions; then F(zero) = const_0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | AGG2 §5.1 and Conventions; EPGM2 §5.3 | yes | yes | the clause (chain) is the chain law for the finitely supported filtrations (EPGM2 §5.1), read on every alphabet by AGG2's Conventions |
| 5.2 | AD §§2.1, 2.2; CRLF §3.3 | yes | yes | (D6) |
| 7.2 | EPGM2 §5.2; CRLF2 §8.2; AD (Conventions) | yes | yes | |
| 7.3 | LS §§2.2, 2.4 | yes | yes | 2.2(a): complete and CAT(0); 2.4(b): the L² points are the L² filtrations with the distance of CRLF §5.1 |
| 7.3 | EPGM2 §5.2; CRLF2 §8.2; CRLF §5.1 | yes | yes | |
| 7.1 (uses the changed 1.5) | EPGM §§1.1, 2.1, 2.2, 2.4; CRLF2 §§2.1, 2.3 | yes | yes | 2.1(b) holds for directed families; 2.3(b) gives a fixed point within r |
| 8.1 | RMRF §9.1 | yes | yes | (r8) asks r_φ((1), (x)) → 0 as φ → −∞; the route gives 0 for φ ≤ −c |
| 8.1 | AD §2.3 in a Check | yes | yes | |
| Scope, contracts | CRLF2 §§5.3, 7.1, 7.2, 8.2; LS §§2.2, 2.4; EPGM §§5.4, 8.5, 10.3 | yes | yes | the lines agree with the sections as opened |

The other citations (Layers 2–4, 6, 8.2 and the scope's comparison with SlopesOfHermitianVectorBundles) were resolved in the first round with the same heads' section numbers; I re-opened the section headings each names (AGG2 §§1.1, 3.2, 4.1, 5.1–5.3; LS §§3.3, 8.2, 12.2, 12.3, 13.1, 13.3, 13.5; CRLF §§8.2, 10.2; EPGM2 §6.3; RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3) and all are in place.

**Library names at the pins.** Opened again, name and file: `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral` (`Mathlib/Analysis/SumIntegralComparisons.lean`), `MeasureTheory.exists_le_setAverage` (`Mathlib/MeasureTheory/Integral/Average.lean`), `Real.le_sqrt_of_sq_le` (`Mathlib/Analysis/Real/Sqrt.lean`), `Real.binEntropy`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`), `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`), `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`), `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`, value 3·v²). All exist as named.

**Sources.** The author flagged no locator as unverified. For the fifteen sampled sections I read the cited files of AAC26 at the pinned commit:

- 1.3 and 7.2, FH/MaxLeRange.lean: the two halves and their values (lines 23–34), their grid (55–61), additivity of integrals for χ(⊥) = χ(⊤) = 0 (73–75), the bound +δ (87, 110–114), the bound with 3·R·δ (98–100), and the midpoint statement with Λ ≥ 0 and the error C·R·log(2R/δ)/2 + (3/2)·Λ·R·δ (136–139).
- 1.4, FH/MetricSpaceMemElimFixData.lean, lines 17–45: nonempty 𝓕, ε > 0, Λ > 0, constants 4·(ε/Λ)^(1/2) and 2a/Λ + 4·(ε/Λ)^(1/2).
- 1.5, CG/DistLePow.lean, lines 37–43 (two sets and the lemma); see C01 for the other file.
- 2.4, MDD/AddBound.lean lines 135–139 for (a), MDD/FromColsHS.lean lines 46–49 and 69–73 for (b), 123–126 for (c) with abs(x) ≥ 1; FH/Swap.lean lines 145–146 and 169–170.
- 2.5, MDD/DegBound2.lean lines 113–115, with 4·card ι.
- 2.6, MDD/AddBound.lean lines 202–203 (coprime p, 2λ(2e + 1)), MDD/Matrix.lean lines 21–42 (the two division matrices).
- 3.1, MDD/ScalarColumnImage.lean line 61 and FH/MvPolynomialLog.lean lines 25–54, 189–190.
- 3.2, FH/BoundedDegree.lean lines 63–71, 96–97, 124–126, 142–144 (integer matrices, a closed system), as the design says.
- 4.1, FH/PowLeAdd.lean lines 97–102.
- 5.2, MDD/ScalarColumnImage.lean lines 80–81, FH/GaussianReal.lean lines 16 and 36–39, LDP/PrimeWeightedDegrees/HpSumLeSum2.lean lines 25–27.
- 6.3, HpSumLeSum2.lean lines 56–57 (96) with MDD/ScalarColumnImage.lean lines 83–84.
- 7.1, PP/RenamingGroup.lean lines 110 and 116–117, PP/MvPolynomialIffMatrix.lean lines 56–75, PP/AIdentity.lean lines 56–57, 85–88, 104–117.
- 7.3, FH/PsiLeSupp.lean lines 108–113: same hypotheses, same bound on t².
- 8.2, MDD/ScalarColumnImage.lean lines 163–193 and LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean lines 34–36.

Outside the sample I read the statements behind 1.1 (MDD/InfLeOfRightLeInfLeOfLeftLe.lean lines 242–247, the error 2^q·(q + 1)·e) and 7.4 (LDP/PrimeWeightedDegrees/ArithmeticBox2.lean lines 141–144 and 192–194, MDD/ScalarColumnImage.lean lines 86–92). Every sampled statement is supported with the hypotheses the design gives; the two attribution slips are C01 and C03. All 78 file locators of the README name files that exist at the pinned commit.

**Duplication audit.** By object, in the pinned libraries, on main, at the open heads and on the board: degree defects of matrices, filtration heights, changes of integral structure, box defects, the grid lemma with an error, halving, near-maximisers of approximately midpoint-concave functions, fixed sets of coordinate subgroups and the word functional are stated nowhere else. The projection inequality for two sets is now cited from its owner. ArithmeticGaussianGeometriesPartII §4.5 owns local heights at the lattice of a filtration with integer jumps, a different statement from the calculus of h_r in 3.2 here. Tau Ceti has CAT(0) spaces and the Gaussian fourth moment, both cited. No other open pull request changes this roadmap, drops an id it cites, or defines an id only in a revision.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels (the other two lists are empty); shared: the two-set projection inequality, owner ContinuousRankLatticesAndFiltrationsPartII §5.3, cited; the Hadamard property of the L² filtrations, owner LatticeSystemsWithRealScalingAndPlaces §2.2, cited; the asymptotic place and the degree calculus, which the three family roadmaps leave to this one; nothing else.

**Completeness.** All 30 sections have their hypotheses in the statement, a locator, a `*Needs:*` line and Checks (81 bullets); every layer ends with Examples and Dependencies. The Checks the repairs added or changed (1.2, 1.5, 5.1 twice, 7.3) are true and each tests something. The organisation is the design's own: every layer draws on several folders of the source, and the order 1 → 2 → 3 → 4, 5, 6 → 7 → 8 is forced by the `*Needs:*` lines (6.3 needs 2.5 and 3.1; 7.2 needs 6.4 and 1.3; 8.2 needs 2.7 and 6.4).

**Headline theorems.** From the Summary: the Gaussian step estimate (5.2(b)), the box-sum inequality (6.3, with its lattice core 1.1), the invariance estimate (7.4) and the asymptotic place (8.2). Each is stated in its layer with the hypotheses of the Summary, up to N01. There is no Lean file at this stage, so the padding probe and the comparison of signatures do not apply.

Downstream use: Gaussian step estimate, 7 clauses: finitely supported filtration x → EntropyProfilesAndGaussianModels §§4.1, 4.3; ‖x‖ → EntropyProfilesAndGaussianModels §5.4; F → ArithmeticGaussianGeometriesPartII §5.1 and Conventions; disc and trunc → ContinuousRankLatticesAndFiltrations §3.3; fsg → ArithmeticGaussianGeometriesPartII §5.1; D → 3.1; κ → Conventions with Mathlib `ProbabilityTheory.gaussianReal`, `Real.binEntropy`.

Downstream use: box-sum inequality, 6 clauses: fsg y, z → ArithmeticGaussianGeometriesPartII §5.1; grid (δ, R) → Conventions and 1.2; ⊞ → ContinuousRankLatticesAndFiltrations §7.1; sci_ℓ → 6.1, finite by 6.1(c); D → 3.1; C ≥ 24·log 24 → 2.5 and 6.2.

Downstream use: invariance estimate, 9 clauses: rich alphabet → Layer 7 and EntropyProfilesAndGaussianModels §1.1; constant invariant filtrations → Layer 7, and ArithmeticGaussianGeometriesPartII §5.2(b) on the mixed alphabet; pairwise disjoint finite I_i → statement; Fix(I) → 7.1; ν, n_ℓ, ind n_ℓ = 0 → 3.3; the action of g on n_ℓ → LatticeSystemsWithRealScalingAndPlaces §8.2 with (A12); d(n_ℓ, o_ℓ) → the space X_ℓ of (A3); integer steps within R → Conventions; D_ν and ‖y°‖ → 3.3 and ContinuousRankLatticesAndFiltrations §§5.1, 7.2(d).

Downstream use: asymptotic place, 5 clauses: ultrafilter and growth of u, lam → Layer 8 with Mathlib `Ultrafilter`; place → LatticeSystemsWithRealScalingAndPlaces §12.2; admissible sequences → 8.1; a(y, z; R′, R, x) → 8.1 with 2.7(c); pl → 8.1 with 6.3.

**Copyright.** The only source is a Lean development with no prose; the design uses none of its identifiers (compared in the sampled sections) and takes over no table, figure or list. The source is arranged by folders of machine-named files; no run of layers maps onto a run of its files or folders (Layer 1 draws on MDD, FH and CG; Layer 5 on MDD, FH, BSF and LDP; Layer 7 on PP, CG, FH, LDP and MDD).

## Not verifiable

- The routes of Layer 8 are outlines by the design's own statement. I checked the statements against the source, the two Checks of 8.1 and the repaired boundedness and (r8) steps, not the rest of the outline.
- That 8.1 and 8.2 hold on every coordinate alphabet: the source proves them on the mixed alphabet. The author's answer (the outline uses only the action of 𝒢 on words and on L² filtrations, now read through ContinuousRankLatticesAndFiltrationsPartII §8.2(d)) is consistent with the files I read, but I did not follow the imports of the six files cited in Layer 8.
- Three cited statements of LatticeSystemsWithRealScalingAndPlaces (§§13.3(a), 13.3(b), 13.5) have outlined routes in that roadmap, as the Conventions here say.
- Three suppliers (the base roadmap, ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII) are not yet pull requests of the roadmap repository; their sections were read on the board and can still change before they are ported.
- Elaboration: not available in this lane, and there is no Lean file at the design stage.

Automatic checks set aside as false positives: the three cross-roadmap citations reported as found nowhere (the base roadmap §2.1, ArithmeticGaussianGeometries §2.1, RealisationOfMatrixRankFunctionalsPartII §§4.2) resolve on the board, in roadmaps that are earlier in the merge order.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80f270bc4d0781a12476d40f0b47902216c4bf33", "job": "REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
