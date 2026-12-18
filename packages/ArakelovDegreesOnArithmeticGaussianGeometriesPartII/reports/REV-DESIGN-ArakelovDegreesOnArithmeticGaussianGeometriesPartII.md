<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39064#issuecomment-7856288934 -->
Review (claude) of 54615ff

Verdict: needs_changes

**Source independence:** 18 passages compared with 1 source, none shared; largest share AAC26, all 77 file locators; contents compared with AAC26 (its folders under Framework and LocalDegreesAtPrimes): independent.

**Research link:** Layers 5–7 are three of the ten conditions that the Lean development of Alpöge, Anonymous and Claude (2026; readable edition Sutherland) bundles at one constant for an Arakelov degree, and Layer 8 is its asymptotic place; this rests on the source (AAC26, MDD/ScalarColumnImage.lean) and on the README's downstream consumers. No refereed publication is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance here, the Alpöge–Anonymous–Claude proofs carrying all four headlines and the central notions (read in the source). The field is mathematics. The sharper constants (κ, 24·log 24, the factor 3) are the roadmap's own, with the source's forms kept as consequences.

1. **F01** (P2) Section 1.5 restates the two-set projection inequality that ContinuousRankLatticesAndFiltrationsPartII §5.3 already states, and the design says that roadmap does not have it

   An implementer who follows the design proves the same inequality twice, once in each roadmap, and a reader is told that the statement "belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 2", where it is absent, while it stands in that roadmap's Layer 5.

   How I know. ContinuousRankLatticesAndFiltrationsPartII (open pull request #7002, head 17e47b7, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md`, line 578, "5.3 Projections onto three sets") states: for a Hadamard space X, A closed, convex and nonempty, B nonempty and C ⊇ proj_A(B), `d(y, C)² ≤ d(y, A)² + d(y, B)²`. Its route opens with the lemma `d(u, proj_A(v))² ≤ d(u, proj_A(u))² + d(u, v)²`, proved from CATZeroSpaces §§1.3 and 3.3 exactly as in 1.5(a) here, and its third Check is "the family form", A = K(S), B = K(T), C = K(S ∩ T), with the remark that only `proj_(K(S))(K(T)) ⊆ K(S ∩ T)` is used. That is 1.5(b) for m = 2 and the first inequality of 1.5(a). Both texts cite the same source file (AAC26, CAT0Geometry/DistLePow.lean; the lemma is at AAC26 line 42 of that file, the two-set form at line 37). The design's plan record for this section says that ContinuousRankLatticesAndFiltrationsPartII gives "not the bound of the squared distance to an intersection by the sum of squared distances for a compatible family"; §5.3 gives it. That roadmap is earlier in the merge order and is already a supplier here (§§2.1, 2.3, 6.2, 6.3, 7.1, 7.2), so the citation is available.

   The smallest change. In 1.5, cite ContinuousRankLatticesAndFiltrationsPartII §5.3 for the two-set bound and keep only what is new: the second inequality of (a), `d(p, P_K(p)) ≤ d(p, q) + d(q, P_K(q))`, and the m-set bound of (b), by induction on m from §5.3 with A = K(J_1), B = K(J_2 ∩ ⋯ ∩ J_m) and C = K(J_1 ∩ ⋯ ∩ J_m). The first inequality of (a) has no other use in the design (7.3 uses the second) and goes. Write "belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 5" in 1.5, in the scope section and in the supplier contracts, add §5.3 to the `*Needs:*` of 1.5, to the Layer 1 Dependencies and to the contracts, and correct the plan record. Tested on the design's own instance: in ℝ³ with K(J) the coordinate subspaces, p = (1, 1, 1), I = {1, 2}, J = {2, 3}, §5.3 with A = K(I), B = K(J), C = K({2}) reads 2 ≤ 1 + 1, the equality of the Check of 1.5.

2. **F02** (P2) In the route of 5.1, the bound "δ·f(θ + kδ) ≤ ∫ f over [θ + kδ, θ + (k + 1)δ] for the points θ + kδ ≤ m" is false at the last such point, and the Check under it is the counterexample

   An implementer who formalises the route as written is asked to prove a false inequality; the statement of 5.1 itself is true.

   How I know. The inequality needs f increasing on the whole cell, that is θ + (k + 1)δ ≤ m. For the last grid point a ≤ m the cell [a, a + δ] crosses m. In the Check of 5.1 (the tent of height 1 and width η < 1, δ = 1, θ = 0 = m) the point is a = 0, δ·f(0) = 1, and the integral of f over [0, 1] is η/4 < 1. The sentence that follows ("the two families of intervals overlap in at most one cell") shows what is meant, but the pointwise claim before it does not hold.

   The smallest change. Use the two monotone comparisons only for the points with θ + (k + 1)δ ≤ m and with θ + (k − 1)δ ≥ m, and treat the at most two remaining points a ≤ m < a + δ together: `δ·(f(a) + f(a + δ)) ≤ ∫_a^(a+δ) f + δ·f(m)`, because `∫_a^(a+δ) f ≥ (m − a)·f(a) + (a + δ − m)·f(a + δ)` and f(a), f(a + δ) ≤ f(m). On the tent: 1·(1 + 0) ≤ η/4 + 1. The statement, its constant δ·f(m) and the use in 5.2 are unchanged.

**Summary.** The design needs changes, on two points that are each a few lines to repair: section 1.5 states again the projection inequality that ContinuousRankLatticesAndFiltrationsPartII §5.3 already states (and says that roadmap lacks it), and one sentence of the route of 5.1 is false as written, refuted by the Check under it. Everything else I computed or opened holds: the mathematics of Layers 1–7 was recomputed by hand, every supplier citation resolves to a section that states what is used, and the fifteen sampled sections agree with the source files. There are seven small corrections and two format notes, none blocking.

## C01 — The locator of 4.1 names a file that does not contain the statement

4.1 cites "AAC26, FH/Swap.lean". That file has the block-exchange lemmas the route uses (the bound for [1 | 0] and [0 | 1] at AAC26 lines 145 and 169 of it), but no statement about a preimage. The degree of a preimage, with the constant `card κ·log N + 3λ(card ι + 2·card κ)`, hypothesis N ≥ 1 and a finite set of primes disjoint from the support, is in FH/PowLeAdd.lean (AAC26 lines 97–102 of that file), the file 4.2 already cites for the rank jump (lines 71–73). Cite FH/PowLeAdd.lean for the statement of 4.1, and FH/Swap.lean for the lemmas if wanted.

## C02 — The source already states 1.4 for every set, metric space and map π

After the locator of 1.4 the text says "The statement for every set, metric space and map π is this roadmap's." The source's statements (AAC26, FH/MetricSpaceMemElimFixData.lean, lines 17–45) are for arbitrary types F and X, a metric on X, a set 𝓕 ⊆ F and a map π : F → X, with the same constants 4·(ε/Λ)^(1/2) and 2a/Λ + 4·(ε/Λ)^(1/2). The sentence credits the roadmap with a generality the source has; delete it or say that the source states it so.

## C03 — In the route of 2.4(b), the bound λ(card ι + card ι′) for δ_ℚ(K₀, G) is not what 2.2(c) gives as cited

G is a square matrix on ι ⊔ ι′, so the last expression of 2.2(c) is λ(2·(card ι + card ι′)), which is too large for the constant 2λ(card ι + card ι′) of (b). The stated bound is true, from the first inequality of 2.2(c) with N = 1 and a count of nonzero entries: the rows of the first block have at most 1 + card ι′ of them and those of the second block one, so `cost(G) ≤ card ι·log(2 + card ι′) + card ι′·log 2 ≤ λ(card ι + card ι′)` (for card ι ≥ 1, 2 + card ι′ ≤ 2·(card ι + card ι′)). Say that the cost is counted, as the route already does for E in (c).

## C04 — The join identity in the route of 1.1 names one of the two extra terms

c^odd_(i+1) has two terms that are not terms of c_(2i): S_0 ⊓ S′_(2i+1), which the route treats, and S_(2i+1) ⊓ S′_0, which it omits; the second lies below S_(2i) ⊓ S′_0, a term of c^even_i. One clause repairs it.

## C05 — The boundedness step of 8.1 cites 2.3(b), which does not apply to T_J

2.3(b) needs s·t = c·1, so t injective, and T_J = [(v_jk·t^k_J) | e_J(−φ)·1] has card ρ rows and more columns, so it has no left inverse once a word has m_J ≥ 1. The lower bound follows instead from 2.4(a) and 2.2(b): with the block W^ρ first, `δ_ℚ(X_J, T_J) = δ_ℚ(W^ρ, e_J(−φ)·1) − δ_ℚ(K, [0 | 1]) ≥ card ρ·log e_J(−φ) − (Σ_k m^k_J + card ρ)·log 2`. The same remark may apply to "(r8) from 2.3(b)"; see the question below.

## C06 — 7.3 cites ContinuousRankLatticesAndFiltrationsPartII §7.2(a) for the Hadamard property of the L² filtrations, which that roadmap says a consumer cites from LatticeSystemsWithRealScalingAndPlaces

The scope section of ContinuousRankLatticesAndFiltrationsPartII says that the Hadamard property of 𝔉(L) is made as well by LatticeSystemsWithRealScalingAndPlaces, "which owns them and is the roadmap a consumer cites for them" (its §2.2 for the shift lattice of its §2.4, both of which I opened). Cite LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4 in 7.3 and in its `*Needs:*`; the cone structure and pairing stay with ContinuousRankLatticesAndFiltrationsPartII §7.2(b).

## C07 — The norm ‖x‖ of a finitely supported filtration in 5.2 and in the first headline is used without a citation

5.2 cites EntropyProfilesAndGaussianModels §§4.1 and 4.3 for finitely supported filtrations, but ‖x‖ is the norm of its Layer 5 (§§5.4, 5.5), which no `*Needs:*` line names. Since ‖F x‖ = ‖x‖ (EntropyProfilesAndGaussianModelsPartII §5.3(a)) the two readings agree; either cite the section that defines ‖x‖ or state the estimate with ‖F x‖.

## N01 — The Check "χ(⊤) = 0 is needed" of 1.2 uses χ ≡ 1, which also violates χ(⊥) = 0; χ = 1 off ⊥ and 0 at ⊥ isolates the hypothesis it names.

## N02 — In the Check "One class" of 7.3, "the near-maximiser of −D − (Λ/2)·‖(·)°‖², which is 𝒢-invariant" reads as if the near-maximiser were invariant; it is the function that is.

## Questions for the author

- Layer 8 is stated on every coordinate alphabet, the source on the mixed alphabet, and the route is an outline. In the six source files cited at 8.1 and 8.2 the mixed alphabet enters only as the index of the renaming group, but I could not follow their imports. Does the construction of the place, of B or of property (vi) use, further down, a statement that the suppliers have only on the mixed alphabet (constant invariant filtrations, the mixed-alphabet copies)?
- (r8) in 8.1 is said to follow "from 2.3(b) and the growth bounds of the word". For v = (1) the matrix T_J = [t_J | e_J(−φ)] is a row, so 2.3(b) does not apply to it directly. Which matrix is 2.3(b) applied to?

## Verified sound

**Gate.** The dependency check, run on the design, prints: `candidate: ArakelovDegreesOnArithmeticGaussianGeometriesPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometries (the intake inserts it when its design is accepted)` and `depcheck: 46 roadmaps, 161 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier named is on main (CATZeroSpaces) or earlier in the merge order. No `*Needs:*` line uses a list after a singular opener or a shorthand for another roadmap; every list carries `§§`. The README contains no gap token, no contract in "must provide" form, no machine path, no pull-request number and no LaTeX delimiter. This is a design: there is no `Suggested.lean`, and elaboration is not available in this lane, so nothing was elaborated.

**Principles.** No route-specific shortcut (the statements are on every alphabet and every degree, with the source's weaker constants kept as consequences); Part II of a planned base, whose scope hands exactly these objects to it (base README, scope: "the degree calculus …, changed integral structures, preimages, the estimates for filtration heights and the asymptotic place … are planned for ArakelovDegreesOnArithmeticGaussianGeometriesPartII"); no algorithm; statements in the design's own words. The five lattice and metric sections whose home is a roadmap that is still a pull request are stated here in sections of their own with a sentence naming the home, as the rule for such suppliers asks (R01 concerns the one that is already stated there).

**Adversarial pass.** All 30 sections were read against their routes and Checks; the rows below carry the computed values for the sampled sections, the headlines and the sections the findings touch.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grid lemma (headline core) | [0, 1] chain, r = q = 1; subspaces of K² with χ = −val²; reindexed q = 0; odd/even identities at general i | chain: left 0.5 + 0.2 + 0.4 + 0 = 1.1, convolution 0.5, 0.4, 0.2, 0, sum 1.1; K²: left −1/2, right −1, error 2·2·(1/2) = 2; c_1 = S_1 ⊔ S′_1, c_2 = S_1 ⊓ S′_1; c^odd_1 = c_1 and c^even_(2^q) = c_(2^(q+1)), so 2^q − 1 pairs; error 2·2^(q−1)·q + 2^q − 1 ≤ 2^q·(q + 1); staircase identity of the supplier with u_k = S_(k−1), w_k = S′_(n+1−k) gives the stated meet form | holds | C04 |
| 1.3 halving | const_0; w = const_1 on the grid (1, 2); w = 1_S | (u₁)_a = w_(2δ⌈a/δ⌉), (u₂)_a = w_((2⌈a/δ⌉−1)δ); const_1 ↦ const_0, const_1; even k and odd k in (−2r, 2r] partition the sum; (‖m°‖ + δ)² ≤ ‖m°‖² + 2Rδ + δ² ≤ ‖m°‖² + 3Rδ; two lines: M(y, z) = 0, d² = 1, bound 0 ≤ 1/4 − 1/4 + 3 | holds | none |
| 1.4 near-maximisers | Ψ = −Λy²/2 on ℝ; Λ = 0 | midpoint identity −Λ(y + z)²/8 on both sides; 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2); (c): t² ≤ 2(a/Λ)t + 16ε/Λ gives t ≤ 2a/Λ + 4(ε/Λ)^(1/2) | holds | C02 |
| 1.5 projections | ℝ³ coordinate subspaces; two lines at angle θ; x-axis with u = (0, 1), y = (1, 0) | 2 ≤ 1 + 1; 2·abs(p)²·sin²(θ/2) < abs(p)² iff θ < π/2; 2 ≤ 1 + 2 | holds; duplicate | R01 |
| 2.2 upper bounds | g = (q); X = W ⊕ W; X = L_q; t = (1/2), N = 1/2 | log abs(q) ≤ log abs(q) + log 2; 0 ≤ 2·log 2; deg L_q + log abs(q) ≤ 2·log 2; −log 2 ≤ −log 2 + log 2; cost ≤ card κ·log(1 + card ι) ≤ λ(card ι + card κ) | holds | none |
| 2.4 column joins, comparison, raising | S′ = 0; ι = ι′ = 1, t = (q), t′ = (1); lines K_c | degree terms cancel to deg S − deg(S ∩ ker t) − deg(tS); local: 0 + v_ℓ(q) = v_ℓ(q); G maps K₀ onto K; (b) general N by a rational x with max abs(g) ≤ x ≤ N; (c): left ≤ log abs(q) + 2·log 2, right ≥ log abs(q) + 2·log 2 | holds | C03 |
| 2.5 join inequality | S = S′; W ⊕ 0 and (1, ℓ)·W | cost(g) = card ι·(log 3 + log 2), log 6 + 2·log 2 = log 24 ≈ 3.178 < 4; second: ≤ 2·log 2 − 2·log 24 < 0 | holds | none |
| 2.7 row towers | R = 0; z = 1_U; ι = ι′ = 1 | λ(ι + ι′) + 2λ(2ι + ι′) ≤ 3λ(2ι + ι′); Σ_(k<n) λ(2k + 3) ≤ n·λ(2n + 1); m(1_U) = rank U = (1 + rank U) − 1; 6R·λ(4R + 1) ≤ 6R·5R·4·log(2R), with log 10 ≈ 2.30 ≤ 4·log 2 ≈ 2.77 at R = 1 | holds | none |
| 3.2 local heights | S = W with t = (q); S = L_q with the first projection, n = shift_c(o) | c ≤ 0 + c + v(q); h(L_q, n) = c ≤ c + v_ℓ(q); h is real (the bracket is increasing and bounded in the supplier) | holds | none |
| 3.3 changes of structure | trivial change; n = shift_c(o) with c ≠ 0 | deg_ν(W^ι) = card ι·ind = 0; with c ≠ 0 the integral over a ≤ 0 of c·log ℓ diverges while D_ν(const_0) = 0 | holds | none |
| 3.4 image inequality, pairing bound | trivial change; constants; shifts | disjoint prime sets give Σ ≤ gdef; b_y(o) = 0 and ‖y°‖-Lipschitz give (c); the supplier's (c) at n′ = o gives (d) | holds | none |
| 4.1 preimage | Λ = W^κ; t = 0 | κ·log N + 2λ + λ = constant of the statement; both Checks read −card κ·log N − 3λ ≤ 0 | holds | C01 |
| 5.1 Riemann sums | tent, δ = 1, θ = 0 | sum 1, integral η/2, claim 1 ≤ η/2 + 1; route's pointwise bound 1 ≤ η/4 fails | statement holds, route sentence false | R02 |
| 5.2 Gaussian step estimate (headline) | x = zero; A = 0; numerics | κ = 2·0.90320 = 1.80639; 2·h(P(Z ≥ 1)) = 0.87487 ≥ log 2 = 0.693; 2·log 2 + 4·3^(1/2) = 8.3145; (3 + 4·3^(1/2))·π = 31.190; max of s·(1 − 2·log s) is 2·e^(−1/2) ≈ 1.21 ≤ 2 | holds | C07 |
| 6.2, 6.3 box-sum inequality (headline) | constants; R = δ; χ ≡ 1 off 0 | 2^q < 4R/δ, q + 1 < 3 + log₂(R/δ), so δ·2^q·(q + 1) < R·(12 + 5.78·log(R/δ)) ≤ R·(16.6 + 24·log(R/δ)); 24·log 24 = 76.273; χ̃ supermodular up to e exactly when the hypothesis holds, by 6.1(b) | holds | none |
| 6.4 local form | exact realisation; const_0; sign | weight −1 and e = 0 turn 3.2(c) into the hypothesis of 6.2; (b): the terms log ℓ·sci_ℓ at ℓ ∈ supp ν cancel, the others are dropped with sign ≥ 0 | holds | none |
| 7.1 coordinate subgroups | binary alphabet; I ∩ J = ∅; trivial action | s fixes J, commutes with H_S (disjoint supports), s·g·s⁻¹ is a renaming on σ(T) disjoint from I ∖ J and fixes I ∩ J; d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q) | holds | R01 (its use of 1.5) |
| 7.3 core statement | trivial change; B = 1 | Ψ_s ≤ B·a·x − Λx²/2 ≤ (B·a)²/(2Λ); the sets I_(s̄∖{i}) have empty intersection; d(y°, const_γ)² = ‖y°‖² + γ² | holds | C06 |
| 7.4 invariance estimate (headline) | B = 0; a ≤ 1; R = 0; main case | 8·β^(3/2)·(a·ϱ·ε/2)^(1/2) = 2·(β·a·ϱ·8β²ε)^(1/2) ≤ β·a·ϱ + 8β²ε; (3/2)·Λ·R·δ ≤ (3/2)·R; 2RN ≤ 6·(RBa)² ≤ (2 + RBa)⁴; 3β + 13.5·β²R ≤ 33·β²R·log 3; 18·24·log 24 + 33 = 1405.92; 18·96 + 33 = 1761; 3·B^(3/4) < B iff B > 81 | holds | none |
| 8.1 word functional | base word, φ ≤ 0 and φ > 0; κ empty; (r2) with κ empty | r_φ = φ − φ = 0 and r_φ = φ, so max(0, φ), the supplier's model value at the tag 0; κ empty: card ρ·φ − card ρ·φ = 0; (r2): card ρ·(φ′ − φ) | Checks hold; route outlined | C05 |
| 8.2 asymptotic place (headline) | constant sequences; ξ = 1, z = y | 0 → 0 in (i) and (iii); the six properties match the source's structure field by field | statement matches the source; route outlined | none |

**Supplier citations.** Each cited section was opened in the supplier as it is now: on main for CATZeroSpaces, at the open head for the seven roadmaps that are pull requests, and in the accepted design on the board for the three that are not yet pull requests (the base roadmap, ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII). Abbreviations: AD = ArakelovDegreesOnArithmeticGaussianGeometries, AGG = ArithmeticGaussianGeometries, AGG2 = ArithmeticGaussianGeometriesPartII, CRLF = ContinuousRankLatticesAndFiltrations, CRLF2 = its Part II, LS = LatticeSystemsWithRealScalingAndPlaces, EPGM = EntropyProfilesAndGaussianModels, EPGM2 = its Part II, RMRF = RealisationOfMatrixRankFunctionals, RMRF2 = its Part II.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AGG2 §5.1; EPGM §1.1; AD §§1.4, 2.1 and Conventions; LS §13.1; CRLF §§3.1, 3.2, 3.3, 4.3, 5.1, 7.1, 7.2, 10.3; CRLF2 §7.2; EPGM2 §5.2; ArakelovGeometryAndAbelianHeights §1.3 | yes | yes | dilation, discretisation, truncation and shift conventions agree with CRLF §§3.2, 3.3 |
| 1.1 | CRLF §2.1 | yes | yes | staircase identity, modular lattice with ⊥ |
| 1.2 | CRLF §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | yes | yes | convolution formula with the left regularisation |
| 1.3 | CRLF §§3.3, 4.4, 5.1, 7.2; CRLF2 §7.1 | yes | yes | §7.1(c): CN point for finite-step filtrations |
| 1.5 | CATZeroSpaces §§1.1, 1.3, 3.3 | yes | yes | see R01 for CRLF2 §5.3 |
| 2.1 | AD §§1.4, 2.1, 2.2, and 2.3 in a Check; AGG2 §5.3; EPGM2 §5.2; CRLF §§9.2, 9.4, 10.2 | yes | yes | §5.3(a): product formula and determinant law |
| 2.2 | AD §§2.1, 2.2, and 2.3 in a Check | yes | yes | (D7), (D8) in the form used |
| 2.3 | CRLF §10.2 | yes | yes | rank–nullity |
| 2.4 | AD §§1.1, 1.2, 1.4, 2.2, and 2.3 in a Check; AGG2 §3.2; AGG §2.1; CRLF §10.2 | yes | yes | §3.2(c) direct sums; (R4) |
| 2.5 | AD §§1.4, 2.1, and 2.3 in a Check | yes | yes | jdef = gdef([1 \| 1], S ⊕ S′) |
| 2.6 | AD §2.3 in a Check | yes | yes | lines within 2·log 2 |
| 2.7 | CRLF §§3.2, 8.1 | yes | yes | M(1_⊤, x) = m(x) |
| 3.1 | AD §§2.1, 2.2; EPGM2 §5.2; CRLF §§3.2, 3.3, 8.1 and Layer 8 | yes | yes | ID_deg with deg(⊤) = 0 |
| 3.2 | AGG2 §1.1; AGG §2.1; LS §§8.1, 13.1, 13.2, 13.3; AD §1.2 in a Check | yes | yes | 13.3(a), (b) have the finiteness hypotheses the route supplies |
| 3.3 | AGG2 §5.1; AD §2.2; LS §§8.2, 13.2, 13.5 | yes | yes | 13.5 needs ind n = 0, which the definition asks |
| 3.4 | AD §2.1; AGG2 §§5.1, 5.2; LS §12.3 | yes | yes | Lipschitz constant ‖y°‖; (c) at n′ = o |
| 4.2 | AGG2 §§4.1, 5.3; CRLF §10.2 | yes | yes | (N1), (N4), (N5), red(W^ι) = W^ι |
| 5.2 | AD §§2.1, 2.2; EPGM §§4.1, 4.3; EPGM2 §5.3; CRLF §3.3 | yes | yes | see C07 for ‖x‖ |
| 6.1 | AD §§1.2, 1.4, 2.1; AGG §2.1; AGG2 §5.1; LS §§3.3, 4.1; CRLF §§7.2, 9.1, 10.1 | yes | yes | C(ι) is a sublattice of Sub(ι) by (C1) |
| 6.2 | AGG §2.1; CRLF §8.2 in a Check | yes | yes | r(S ∩ S′) = r(S) ∩ r(S′) |
| 6.3 | AD §2.2 | yes | yes | |
| 6.4 | AGG2 §5.1; LS §§12.2, 13.5 | yes | yes | (A3), (A4), (A7): the place of 12.2(a) |
| 7.1 | EPGM §§1.1, 2.1, 2.2, 2.4; CRLF2 §§2.1, 2.3 | yes | yes | 2.1(b) is stated for directed families; 2.3(b) gives the fixed point within r |
| 7.2 | EPGM2 §5.2 | yes | yes | |
| 7.3 | EPGM2 §5.2; CRLF2 §7.2; CRLF §5.1 | yes | yes | see C06 |
| 7.4 | LS §8.2 | yes | yes | |
| Layer 7 | EPGM §1.1; AGG2 §5.2(b) | yes | yes | (b) is stated on the mixed alphabet, as used |
| 8.1 | RMRF §9.1; AD §2.3 in a Check | yes | yes | twelve axioms; model value max(0, φ + x₀) |
| 8.2 | EPGM2 §6.3; CRLF §§11.4, 11.5; CRLF2 §§6.2, 6.3; LS §§8.2, 11.4, 12.2, 12.4, 13.5; RMRF2 §§4.2, 5.3 | yes | yes | sections exist and state the objects named; the outline itself is not checked |
| Scope | SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4 | yes (on main) | yes, as a comparison | |

**Library names at the pins.** Opened, with file: `MeasureTheory.exists_le_setAverage` (`Mathlib/MeasureTheory/Integral/Average.lean`), `Real.le_sqrt_of_sq_le` (`Mathlib/Analysis/Real/Sqrt.lean`), `MonotoneOn.sum_le_integral` and `AntitoneOn.sum_le_integral` (`Mathlib/Analysis/SumIntegralComparisons.lean`), `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`), `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`), `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`), `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`). All twelve exist under the names given.

**Sources.** The author flagged no locator as unverified. For the fifteen sampled sections I read the cited files of AAC26 at the pinned commit: 1.3 (FH/MaxLeRange.lean: the two halves, their grid, the additivity of integrals, the bound +δ and the bound with 3·R·δ), 1.4 (FH/MetricSpaceMemElimFixData.lean), 1.5 (CAT0Geometry/DistLePow.lean), 2.2 (MDD/DegBound2.lean, FH/Swap.lean), 2.4 (MDD/AddBound.lean, MDD/FromColsHS.lean: 2λ at N = 1 and 3λ with the logarithmic term), 2.5 (4·card ι in the source, as the design says), 2.7 (MDD/Row.lean: 4λ and 160·R²), 3.2 (FH/BoundedDegree.lean, for integer matrices and a closed system), 3.3 and 3.4 (MDD/ScalarColumnImage.lean, FH/MvPolynomialLog.lean, FH/PsiLeSupp.lean), 4.1 (statement found in FH/PowLeAdd.lean, see C01), 6.4 (FH/MvPolynomialLog.lean lines 101–103 and 200–202), 7.1 (PartitionPaths/AIdentity.lean, MvPolynomialIffMatrix.lean, RenamingGroup.lean: the subgroup is {g : g(ω) agrees with ω on I}, as defined here), 7.3 (FH/PsiLeSupp.lean lines 108–113, same hypotheses and the same bound on t²), 8.1 (WordMatrices/WordDiag.lean: m_J³ ≤ c·s_J, entries at most exp(c·s_J), the order with exp(η·s_J) for every η > 0, the base word, the shift by ⌈exp⌉ or its inverse, the limit r − card ρ·φ). Outside the sample I also read the statements of 7.2, 7.4 (PrimeWeightedDegrees/ArithmeticBox2.lean: factor 3 for a, R ≥ 1 with 18·C + 33, factor 5 in general, 18·96 + 33) and 8.2 (the structure at ScalarColumnImage.lean lines 166–193). One locator slip (C01) and one attribution slip (C02); every other sampled statement is supported with the hypotheses given.

**Duplication audit.** By object, in the pinned libraries and across main and the open roadmaps: degree defects, filtration heights, box defects, the grid lemma with an error, halving and near-maximisers of midpoint-concave functions appear in no other roadmap and in neither library; Tau Ceti has CAT(0) spaces and the Gaussian fourth moment, both cited. The one duplicate is R01. The base roadmap and ArithmeticGaussianGeometriesPartII both name this Part II as the owner of the degree calculus and the asymptotic place, and LatticeSystemsWithRealScalingAndPlaces leaves "the asymptotic place of a degree" to later roadmaps. The automatic overlap report lists no other pull request changing this roadmap, no dropped id and no revision-only id; I found none either.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, GaussianModelsFromPlanarPricesPartII, ContinuousRankLatticesAndFiltrationsPartII (the other two lists are empty); shared: the two-set projection inequality, owner ContinuousRankLatticesAndFiltrationsPartII §5.3 (R01); the Hadamard property of the L² filtrations, owner LatticeSystemsWithRealScalingAndPlaces §2.2 (C06); nothing else.

**Completeness.** Every section has its hypotheses in the statement, a locator, a `*Needs:*` line and Checks; every layer ends with Examples and Dependencies. The Checks of all 30 sections (80 bullets by my count) were evaluated against the statements of their sections; all are true, and each tests something (N01 sharpens one). The layers are the design's own: each draws on several folders of the source (Layer 1 on three, Layer 6 on three), and the order 1 → 2 → 3 → 4, 5, 6 → 7 → 8 is forced by the `*Needs:*` lines (6.3 needs 2.5 and 3.1; 7.2 needs 6.4 and 1.3; 8.2 needs 2.7 and 6.4).

**Headline theorems.** From the Summary: the Gaussian step estimate (5.2(b)), the box-sum inequality (6.3, with its lattice core 1.1), the invariance estimate (7.4), and the asymptotic place (8.2). Each is stated in its layer with the same hypotheses as in the Summary. There is no Lean file at this stage, so the padding probe and the comparison of signatures do not apply.

Downstream use: Gaussian step estimate, 7 clauses: finitely supported filtration x → EntropyProfilesAndGaussianModels §§4.1, 4.3; ‖x‖ → EntropyProfilesAndGaussianModels Layer 5, uncited (C07); F → ArithmeticGaussianGeometriesPartII §5.1; disc and trunc → ContinuousRankLatticesAndFiltrations §3.3; fsg → ArithmeticGaussianGeometriesPartII §5.1; D → 3.1; κ → Conventions with Mathlib `ProbabilityTheory.gaussianReal`, `Real.binEntropy`.

Downstream use: box-sum inequality, 6 clauses: fsg y, z → ArithmeticGaussianGeometriesPartII §5.1; grid (δ, R) → Conventions and 1.2; ⊞ → ContinuousRankLatticesAndFiltrations §7.1; sci_ℓ → 6.1, finite by 6.1(c); D → 3.1; C ≥ 24·log 24 → 2.5 and 6.2.

Downstream use: invariance estimate, 9 clauses: rich alphabet → Layer 7 and EntropyProfilesAndGaussianModels §1.1; constant invariant filtrations → Layer 7, and ArithmeticGaussianGeometriesPartII §5.2(b) on the mixed alphabet; pairwise disjoint finite I_i → statement; Fix(I) → 7.1; ν, n_ℓ, ind n_ℓ = 0 → 3.3; the action of g on n_ℓ → LatticeSystemsWithRealScalingAndPlaces §8.2 with (A12); d(n_ℓ, o_ℓ) → the space X_ℓ of (A3); integer steps within R → Conventions; D_ν and ‖y°‖ → 3.3 and ContinuousRankLatticesAndFiltrations §§5.1, 7.2(d).

Downstream use: asymptotic place, 5 clauses: ultrafilter and growth of u, lam → Layer 8 with Mathlib `Ultrafilter`; place → LatticeSystemsWithRealScalingAndPlaces §12.2; admissible sequences → 8.1; a(y, z; R′, R, x) → 8.1 with 2.7(c); pl → 8.1 with 6.3.

**Copyright.** The only source is a Lean development: it has no prose to copy, and the design uses none of its identifiers (I compared the names in the fifteen sampled sections with the files; none recurs). No table, figure or list is taken over. The source's arrangement is by folders of machine-named files; no run of layers maps onto a run of its files or folders.

Source independence: 18 passages compared with 1 source, none shared; largest share AAC26, all 77 file locators; contents compared with AAC26 (its folders under Framework and LocalDegreesAtPrimes): independent.

Research link: Layers 5–7 are three of the ten conditions that the Lean development of Alpöge, Anonymous and Claude (2026; readable edition Sutherland) bundles at one constant for an Arakelov degree, and Layer 8 is its asymptotic place; this rests on the source (AAC26, MDD/ScalarColumnImage.lean) and on the README's downstream consumers. No refereed publication is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance here, the Alpöge–Anonymous–Claude proofs carrying all four headlines and the central notions (read in the source). The field is mathematics. The sharper constants (κ, 24·log 24, the factor 3) are the roadmap's own, with the source's forms kept as consequences.

## Not verifiable

- The routes of Layer 8 are outlines by the design's own statement; I checked the statements against the source and the two Checks of 8.1, not the outline (see C05 and the questions).
- The claim that 8.1 and 8.2 hold on every coordinate alphabet: the source proves them on the mixed alphabet and I could not follow the imports of the cited files.
- Three cited statements of LatticeSystemsWithRealScalingAndPlaces (§§13.3(a), 13.3(b), 13.5) have outlined routes in that roadmap, as the Conventions here say; they are that roadmap's to complete.
- Three suppliers (the base roadmap, ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII) are not yet pull requests of the roadmap repository; their sections were read in the accepted designs on the board, which can still change before they are ported.
- Elaboration: not available in this lane, and there is no Lean file at the design stage.

Automatic checks set aside as false positives: the three cross-roadmap citations reported as found nowhere (the base roadmap §2.1, ArithmeticGaussianGeometries §2.1, RealisationOfMatrixRankFunctionalsPartII §§4.2) resolve in the accepted designs of those roadmaps on the board, which are earlier in the merge order.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "54615ff00732e6e9ae443413bf6b5791b2c5029b", "job": "REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometriesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
