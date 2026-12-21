<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41007#issuecomment-7912698532 -->
Review (claude) of 219d7b2

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources (the statements and docstrings of the OAI26lib declarations behind the 15 sampled targets, the three Stacks lemmas of 0.11, and Theorem 5.1 and Corollary 7.2 of OAI26TCD), none shared; largest share OAI26lib, 39 of 49 locators; contents compared with the module tree of OAI26lib (it has no table of contents): independent. Its folders ThickenedCross and BoundedGerbeExponent are each spread over several layers (9, 13, 14 and 9, 15), Layers 9, 13, 14 and 15 each draw on several folders, and the order 8 → 9 → 13 → 14 → 15 with 10 → 11 → 12 → 14 is the one the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.5 force.

**Research link:** 14.3 and 15.3 are the interfaces `MasterGap` and `boundedExponent` of the formal library of OpenAI (2026), whose manuscript OAI26TCD (OpenAI, 2026) uses a related rank-gap method (its Theorem 5.1 and Corollary 7.2) toward the Tate conjecture for divisors. Rests on the two sources as read and on the README's comparison paragraph.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers publication, provenance and fit for the unrefereed OpenAI formal collection carrying these interfaces. The field is algebraic geometry and finite-dimensional linear algebra. The preprint connects the method to Tate; the general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the previous round is repaired, and the adversarial pass over the repaired Check, the fifteen sampled targets and the five headline theorems found no false statement, missing hypothesis or unowned prerequisite. There are four small corrections (a `*Needs:*` entry that is not a prerequisite, two planned roadmaps named as if they existed, a Check whose title claims more than it shows, and a slot used at a generality its cited definition does not state) and four format notes, none blocking. Nothing was elaborated: there is no Lean file at the design stage and this lane does not elaborate.

Source independence: 20 passages compared with 3 sources (the statements and docstrings of the OAI26lib declarations behind the 15 sampled targets, the three Stacks lemmas of 0.11, and Theorem 5.1 and Corollary 7.2 of OAI26TCD), none shared; largest share OAI26lib, 39 of 49 locators; contents compared with the module tree of OAI26lib (it has no table of contents): independent. Its folders ThickenedCross and BoundedGerbeExponent are each spread over several layers (9, 13, 14 and 9, 15), Layers 9, 13, 14 and 15 each draw on several folders, and the order 8 → 9 → 13 → 14 → 15 with 10 → 11 → 12 → 14 is the one the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.5 force.

Research link: 14.3 and 15.3 are the interfaces `MasterGap` and `boundedExponent` of the formal library of OpenAI (2026), whose manuscript OAI26TCD (OpenAI, 2026) uses a related rank-gap method (its Theorem 5.1 and Corollary 7.2) toward the Tate conjecture for divisors. Rests on the two sources as read and on the README's comparison paragraph.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers publication, provenance and fit for the unrefereed OpenAI formal collection carrying these interfaces. The field is algebraic geometry and finite-dimensional linear algebra. The preprint connects the method to Tate; the general two-lattice input uses ordinary local cohomology and meets the pinned scheme/cohomology APIs.

## C01 — The needs line of 0.12 lists a section that neither its statement nor its route uses

A scheduler reads every entry of a `*Needs:*` line as a prerequisite, so 0.12 is held behind a section it does not rest on. In 0.12 (the `*Needs:*` line, line 223, and the sentence on 0.12 in the Dependencies of Layer 0, lines 279–280) the first entry is SchemeAndStackFoundations §0.29. The statement is about polynomial, power-series and Laurent-series rings over a commutative ring, and the route uses only Tau Ceti's expanded polynomial basis and Mathlib's `PowerSeries.expand` and `PowerSeries.order_expand`. I read SchemeAndStackFoundations §0.29 on main: it states the scheme Frobenius, its iterates and the rank of the relative Frobenius, and no monomial basis.

The smallest change is to drop that entry from the two lines. The opening sentence of 0.12, which names §0.29 as the natural home, says what is meant and can stay.

## C02 — Two planned roadmaps are named as if they existed

A reader who looks for TwistedBundlesAndHermitianPencilsPartIV or TwistedBundlesAndHermitianPencilsPartV finds neither on main, nor among the open roadmap pull requests, nor among the board's packages; only TwistedBundlesAndHermitianPencils itself is a package. The Summary (lines 35–36) says they "consume" 15.2, 14.3 and 15.3, Downstream consumers (lines 2049–2054) says what each "uses" and "produces", and Scope and ownership (lines 2100–2102) says the existence of compressed families "is the subject of" Part IV.

RankGapsOnThickCrosses writes "the proposed TwistedBundlesAndHermitianPencilsPartIV" for the same roadmap. Adding "the proposed" (or "planned") at these three places makes the text true. The statements 15.3 takes as input stay as they are: admissible families are hypotheses there, so nothing in this roadmap is unowned.

## C03 — The Check "Large A is needed in (i)" of 13.2 shows that the route needs large A, not that the statement does

The title (line 1419) promises an instance where symbols fail to exist for small A, and the text gives none. It observes that the bound ⌊i/2⌋ − K₀ of the route is negative for i < 2K₀, and then states a conditional whose hypothesis (a class all of whose representatives have negative horizontal order) is not exhibited on any board. I recomputed the bound: x^i·z^{2s−i}/(yw)^s with s = ⌈i/2⌉ has expansion x^i·(t(1 − t))^{−s}, of horizontal order i − s = ⌊i/2⌋, so the route does need i ≥ 2K₀.

Retitling it "Where large A enters the route" would make it accurate as it stands. A genuine negative control would be a board and an A with no symbols; I do not know one, and none is required.

## C04 — Layers 10–12 take slots over an arbitrary algebra, while the definition they cite assumes finite dimension

The opening of Layer 10 (lines 862–865) and 10.1 (line 877) take C to be any commutative k-algebra and say that slots are those of RankTestsAndBlockApproximation §8.1 over C. That section, as its package now reads, defines slots "for a commutative k-algebra C, finite-dimensional over k". So for 10.1–10.4 the cited definition does not literally apply. The two readings agree: a slot is a triple of k-subspaces of C^ι, which uses no finiteness, and the supplier's Lean structure `Slot` carries no finiteness hypothesis either.

One clause in the opening of Layer 10 settles it, for example "a slot is a triple of subspaces as in RankTestsAndBlockApproximation §8.1, here for any C; tests, ranks and scores are used only for finite-dimensional C".

## N01 — The ids 0.11–0.13 continue Part I's Layer 0, and 0.11 is also a section of Part I

RankGapsOnThickCrosses has its own §0.11 (detection of cohomology on thickenings). The text says so at lines 128–129, and every citation is unambiguous because Part I's sections carry its name. The letter form of the Conventions ("§15(b) is 15.2") has no obvious reading for Layer 0. Would it help to say that Layer 0 sections are cited by number only?

## N02 — In 9.4 the letter c is both the scalar of s_c and the carry c(p)

Lines 747–750 fix c ∈ k^× and then write μ_b(p, i) = b + c(p). A different letter for the scalar (the constant is c_U wherever 9.4 is used) would avoid the clash.

## N03 — The q = 4 control of 11.1 does not name its endomorphism F

At lines 1055–1057 the stage is given by k, C, 𝔞 and "the same twist and symbol". A stage also needs F with F(𝔞) = 0; "F the projection onto the constants", as in the q = 3 example, completes it.

## N04 — Two routes use the notions of 9.2 through 9.3 only

The routes of 13.2(i) and 14.1 speak of scalar bounds and pole bounds, defined in 9.2; their `*Needs:*` lines (lines 1439 and 1518) list 9.3, which needs 9.2. Listing 9.2 would make the lines complete; no order changes.

## Verified sound

**The previous finding.** F01 (the Check "Position 0 keeps u_0" of 11.1 claimed that ν_0 differs from u_0^{−1} once q ≥ 3): repaired. The passage now reads "ν_0 = u_0 need not equal u_0^{−1}; the following q = 3 example distinguishes them", and ends with the control "for q = 4, k = 𝔽₂, C = k[ε]/(ε²) … λ_0 ≠ 0 but λ_0² = 0 since ε² = 0, so u_0² = 1 and ν_0 = u_0 = u_0^{−1}". I looked for the pattern (a universal "differs" or "is needed" in a Check without an instance) in every Check of the README; the only other case is C03, which asserts nothing false. The plan's test of 11.1 carries the same control.

**Adversarial pass.** Each row gives values I computed. "Toy" is the toy stage of the Layer 10 Examples (C = k of characteristic 2, q = 2, 𝔞 = 0, F = id, one twist 1, no symbols, ι a point).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.1 Check, repaired sentence | q = 3, k = 𝔽₃, C = k[ε]/(ε³), w = 1⊗1⊗1⊗1 at {z} | v = λ_0w = ε⊗1⊗1⊗1 at ∅; λ_0v = 0; ν_0w = w + v; u_0^{−1}w = u_0²w = w + 2v; difference v ≠ 0 | the two differ | none |
| 11.1 Check, new control | q = 4, k = 𝔽₂, C = k[ε]/(ε²), one symbol ε of weight 1; also no symbols | stage axioms: 𝔞⁴ = 0, 0 < 1 < 4; λ_0²(w)(a) = ε²·w(a + 2z) = 0; u_0² = 1 + 2λ_0 + λ_0² = 1; with no symbols λ_0 = 0 | ν_0 = u_0^{−1} although q ≥ 3; new wording holds | N03 |
| 12.1(ii), twist τ (uses ν_0) | general q | ν_0τ = u_0·u_0^{q−1}·∏_{i≠0}u_i = ∏_{i≠0}u_i; ν_iτ = u_0^{−1}∏_{l≠0,i}u_l | independent of whether ν_0 = u_0^{−1} | none |
| 0.11 (a)–(c) | double line {x² = 0} ⊂ ℙ², S = (0:1:0); ℙ¹ with O(−2·∞); S = ∅ | double line: k[t] ⊕ k[t]x′ → k((u)) ⊕ k((u))x″ with t^a ↦ u^{−a}, t^ax′ ↦ u^{−a−1}x″: kernel k, both cokernels 0, so χ = 1 = 1 + 0; O(−2∞): kernel k[u^{−1}] ∩ u²k[[u]] = 0, cokernel spanned by u, h¹ = 1; S = ∅, X affine: 0 → H⁰ → E(X) → 0 → H¹ → 0 | agrees | none |
| 0.11, hypotheses | S = ∅ on ℙ¹ with O(−2); doubled origin of 𝔸² | sequence would give h¹ = 0 against 1; H²(X, O) ≅ H¹(𝔸² ∖ 0, O) ≠ 0 with U affine, and no principal ideal of a 2-dimensional local ring has radical 𝔪 | affineness and f_s both needed | none |
| 0.11, the map E(U) → Ê_s[1/f_s] | preimage of S in Spec Ô_s | a closed point s′ ≠ s is no generisation of s, so the preimage of S is V(𝔪_sÔ_s), the closed point, and the preimage of U is D(f_s) | map defined as stated | none |
| 0.12(ii), orders | R = 2, g = y^{−1}, e = 1; m = −1 and m = 0 | x·x^{−2} = x^{−1}: −1 ≥ −2 and −1 ≥ −1 both true; at m = 0 both false; in general e + R·o ≥ Rm ⇔ o ≥ m for 0 ≤ e < R | agrees | none |
| 0.12, thickness | A[x]/(x⁵) over the image of A[x²] | image is A[y]/(y³); 5 is not a multiple of 3 | not free | none |
| 0.13(i) | elliptic curve, L = O(P), F = O (regular at 1) | t = 2: kernel O(−2P); H⁰(2P)⊗H⁰(2P) → H⁰(4P) has image of dimension 3 < 4, so not regular at 2; H⁰(3P)⊗H⁰(2P) → H⁰(5P) has image 1, x, y, x², xy of dimension 5, so regular at 3; C = 3 serves | a constant is needed and exists | none |
| 0.13(i), sums of d and d + 1 | Frobenius number | d(d + 1) − d − (d + 1) = d² − d − 1, so every n ≥ d(d − 1) is a sum | as stated | none |
| 0.13(ii) against Part I | tensor rule §0.4(c) | M^∨ locally free regular at b, K coherent regular at C: M^∨ ⊗ K regular at b + C + C_⊗; Ext¹(M(−a), K) = H¹(M^∨ ⊗ K ⊗ L^a) = 0 for a ≥ b + C + C_⊗ | hypotheses of (c) met | none |
| 9.1, tips and V_m | n = 1, w = 2, m = 1 | tip of t^{−1} is π_2(1) = 1; tip of t is π_2(t²) = 0; t_m(𝒱) = monomials x^it^j with j ≥ m_i, 0 ≤ i + j < w | agrees | none |
| 9.3(i), splittings | A = e_n(A′)/(α_Yα_W)^μ | A·B = e_n((yw)^{2μ})/(α_Yα_W)^{2μ} = 1; vertical order ≥ −μ, and i ≥ 0 gives horizontal order ≥ −μ | pole bound μ | none |
| 9.3(ii), detection | y = (α_Y/α_W)^N z, N = b + 1 + K + C | α_Y/α_W is t/(1 − t) at Y marks (order +1) and (1 − t)/t at W marks (order −1); orders ≥ −b − 1 + N = K + C and ≥ w − b − 1 − N ≥ K + C iff w ≥ 2(b + 1 + K + C) | the stated width is exactly what the route uses | none |
| 9.3 Check, width | D_1, L_H, m = b = 0, w = 1 | K ≥ 1 because 1 ∈ M_O has order 0; C ≥ 0 because entries of order ≥ 1 give a product of order ≥ 2 ≠ order of 1; 2(0 + 1 + 1 + 0) = 4 > 1 | consistent | none |
| 9.3(iii), codimension | general | inside(m)/((M ∩ inside(m)) + 𝒱) → 𝒥/(M + 𝒱) injective since 𝒱 ⊆ inside(m) for m ≥ 0, surjective when 𝒥 = M + inside(m); kernel of t_m has vertical order ≥ w − m_i − (n − 1) ≥ 1 | agrees | none |
| 9.4, τ^♭ and margins | R = 2, n = w = 1, S a point | τ^♭ sends the four coordinates to 1, t, x, x·t^{−1}, the basis of ℬ_{2,2}; μ_b = b + 1 only at p = (1, 1); matching 4·2 = 8 forward, 8·#α ≠ 4 backward | bijection and direction as stated | N02 |
| 9.4(c), vertical side | term of p | vertical order p₂ − R·c(p) + R·o ≥ Rb ⇔ o ≥ b + c(p) because 0 ≤ p₂ < R | agrees | none |
| 10.1, 10.4 | stage of the 10.1 Checks with H = V = H⁺ = k, v = 1 | span at n = 1: C ⊆ k + 𝔞 = C; at n = 2: k ⊆ k; evaluation at n = 2: c·ε ∈ k forces c = 0 | clauses hold | none |
| 10.3, Recovery | σ = ∅; then σ a point, v = 0, H = V = 0 | σ = ∅: no words, one family; v = 0: every pair and graph has a factor 0 (q ≥ 2), conclusion asks 1 ∈ 0 | automatic at ∅, a real condition otherwise | none |
| 10.5 and 12.3, direction | toy, charged against vacuum | dim_n H: 1 ≤ 1; dim_n V: 0 ≤ 1; pd and gd all 0; larger H, V and smaller defects give larger relations, so raw grows towards S₀ | inequality points the right way | none |
| 11.2 | toy, vacuum and charged | 6 cross, 2 pair, 1 full check, each relation of dimension 1: raw = 1 + 9 = 10; padding 2 and 1; answers 1; ranks 11 and 10; rank formula dim U^A + dim R − dim f^{−1}(R) rederived from rank–nullity | agrees | none |
| 12.1(i) | M = k², F_1 = k(1,1), P = ke₁, Q = ke₂ | (P + F_1) ∩ (Q + F_1) = M, (P ∩ Q) + F_1 = F_1; three distinct lines, two basis vectors | hypothesis needed | none |
| 12.2, 12.4 | toy | 1 + 0 + 1 ≤ 2; 10 + 1³ ≤ 11 | equalities | none |
| 12.3, prices | C = k[ε]/(ε²), q = 2, H = k·1 | price ≥ 1: 2 letters = dim(H + 𝔞) = 1 + 1; price ≥ 2: 1 letter = dim_2(H) + 0 | count formula holds | none |
| 13.1 | symbols and K_r | x-order ≥ wt·A puts the class in K_wt; independence at r = q gives a basis of K_1, at r gives that weights ≥ r span K_r; Inf_Q(e^A) = c_Q^A·e^{qA} = 0 in ℬ_{qA,w} | stage axioms hold | none |
| 13.2(i) | layer i | x^iz^{2s−i} is a section of H^{2s} (2s ≥ i); horizontal order i − s = ⌊i/2⌋; error ≥ ⌊i/2⌋ − K₀ ≥ 0 for i ≥ A ≥ 2K₀ | route sound | C03 |
| 14.1, parameters | warp of weight ≤ 2q | merged margin ≤ 2q(b + 1), so it fits (qA, w) for w ≥ 2q(b + 1) + qA; b ≥ K + C ≥ 1 | choices consistent | none |
| 14.1, domination | 9.3(iii) on D_{rA} | dim H = #ι·dim ℬ − dim V + h⁰ − h¹, so dim_r(H) = dim ℬ_{rA,w} − dim_r(V_m) + nχ | slot clause of "ahead" gives the H clause | none |
| 14.3, scale | q = 2, m = 0, n = 6 | powers of q differ by the factor q ≤ n, the ratio of [n^40, n^41]; n³ ≤ q^s once n^37 ≥ q^m | window nonempty | none |
| 15.2 | h ≤ l; k = K(s), p = 2 | Σ_{a<h}(h − a) = h(h + 1)/2 vanishing positions; ρ_1 = 2²·2 = 8 against 4 | agrees | none |
| 15.3(i) against the suppliers | clauses of a working detector | #I = R² ≤ n^K; e·G + (1 − e) = ℓ_W + ℓ_Y = 1; letters light with one repertoire of size ≤ (RqA + n^50 + n^30)^c ≤ n^K and error n^{−30}; correction through 9.5(e); gap for 0 < |d| < 2^n from the row gap | every clause has a provider | none |
| 15.5 | both directions of stitching | 𝔭((α_Yα_W)^m z) = (α_Yα_W)^{Rm}𝔭(z), so a server m for z gives the server Rm for 𝔭(z); conversely a server Rm (8.4(i)) and injectivity of 𝔭 give one for z | "if and only if" holds | none |
| 15.7 | h = w = 1 | ω has horizontal order a + b′ − h; error of vertical order ≥ l − h ≥ w is truncated to 0 | agrees | none |
| 15.10 | n = 6, c = 0, m = d = 3, w = 6 | 6n² + n³ = 432 ≤ 1296; R·n^26 ≤ R² for R ≥ n^40; d(Rm + 6) ≤ n^44; 3n^50 ≤ n^52; K = 82 | all five inequalities | none |
| Conventions, constant of a tilt | composite; S the 2-Frobenius over 𝔽₄ | (T∘S)^*x = S^*(c_T)·(c_Sx^s)^r, so c_{T∘S} = S^*(c_T)·c_S^r; S^*(c) = c² ≠ c for a generator of 𝔽₄^× | agrees | none |
| 8.3(iv), last clause | Inf_T(α_b) = α_b^r | needs (1 − t)^r = 1 − t^r; a tilt of a panel has (y + w)^r = y^r + w^r with yw ≠ 0, which gives it | holds by the tilt axiom | none |

For the sections outside the sample I rely on the rows of the previous round that carry computed values (8.1, 8.2, 8.4, 8.5, 9.5, 10.2, 15.1, 15.4, 15.6, 15.8, 15.9); I reread each statement and its Checks and recomputed 8.1 (band of dimension 2·3), 8.2 (carry at p = (1, 1)), 9.5(b) (rank–nullity with g < w) and 15.6 (the three clauses of goodness).

**Sources: the seeded sample.** No locator is flagged as unverified by the author. For each sampled target I opened the cited OAI26lib file at commit 25d68c0 and compared the declaration with the README statement.

- 0.11: StacksDualizing Lemma 9.1 (0A6R), Lemma 9.7 (0AM0), Lemma 10.3 (0956) state what the route uses; `LaurentJets/Principal.lean` (`PartsSystem`, `PrincipalLaw`) has the thickened-curve case only, as the README says.
- 0.12: `LaurentJets/Tile.lean` (`Digit`, `exists_digit`) exist; the two-variable case over a field.
- 0.13: `CoherentSheaves/BoundEval.lean` (`regular_eval`): surjective on sections gives surjective and kernel regular at C. `BoundFactor.lean` (`regular_factor_eval`, `bound_factor`): a bound b and b + C ≤ a give the factoring through a free module. Same hypotheses.
- 9.1: `Tip.lean` (`inside`, `vertical`, `tip`, `vertSide`, `Fits`), `Margin.lean` (`Matching` with a bijection ι₀ × α ≃ ι, `Margins`), `SlotDefs.lean` (`horSide`, `slot`, `WDetect`), `Warp.lean` (`scale`, `weight`, `merge`, `bandGraph`), `WarpRel.lean` (`rel`, `defect`). The bound θ_G is `threshold` in `WarpSplit.lean`, term for term.
- 9.3: `Adequate.lean`, `Split.lean` (`ScalarBounds`, `Interpolates`, `Split`), `Detect.lean` (`detect_of_separated`, width 2(M + K)), `SlotPP.lean` (`range_secTip`, `injective_secTip`, `slot_defect`, `map_horSide_cutVec`), `GraphPP.lean` (`graph_defect`). The source assumes k algebraically closed; the README's separably closed form has its own route.
- 9.4: `Tile.lean` (`tile`, `paint_tile`), `BoundedGerbeExponent/Pack.lean`, `Veil.lean` exist.
- 10.1, 10.3, 10.5: `FrobeniusGraphDetection/Spec.lean` (`Stage`, `Recovery`, `Vacuum`, `Charged`, `branchDim`, `pairDefect`, `graphDefect`, `Better`) and `Test.lean`. Recovery has one tensor c for all positions, as in the README.
- 12.2: `VacBasis.lean`, `VacCode.lean` (`keep`, `mark`, `Hidden`, `count`, `bound_of_invisible`), `VacTop.lean` (`Lead.out`, `Lead.rest`, `Lead.move`), `VacPropagate.lean`, `VacBase.lean` (`Hidden.zero`, with a nonempty σ).
- 12.3: `Price.lean`, `Match.lean`, `PairSize.lean`, `Full.lean` (`ratio_fullR`), `Gap.lean` (`baseline_le`) exist.
- 13.2: `SymbolExists.lean` (`symbols_of_scalar`, threshold 2M), `SymbolBasis.lean`, `EvaluationRecovery/Results.lean` (`RecoveryLaw`, with the three fitting hypotheses of the README), `Eval.lean` (`EvalGood`, `ScalarGood` with m ≤ 4).
- 14.3: `UniformRankGap/Master.lean` (`RowGap`, `RoundGap`, `MasterGap`): the quantifier order (A, T, b, w, test, δ before n; R, U, w_c after) is the README's.
- 15.2: `JetCompression/Frame.lean` (`Frame` with the twist h + 6, `Transition`, `Framed`), `Spec.lean` (`HitsCarrier`, `Compressed` with d(h + 6) ≤ l and size ≤ (h + l + N)^A), `HermitianEndpoint/Frob.lean` (`frobD`).
- 15.5: `BoundedGerbeExponent/Transfer.lean` (`Stitch`, `Transfer`, `Stitch.detect`).

The headline 15.3 was compared with `Exponent.lean` (`Synthesis.BoundedExponent`) and `UniformBound.lean` (`room`, `boundedExponent`). The seven locators of OAI26TCD in the comparison paragraph are at the printed pages given (display (2.1) p. 9, display (3.2) p. 19, Theorem 3.11 p. 21, Lemma 4.3 p. 23, Lemma 4.4 p. 24, Theorem 5.1 p. 25, Corollary 7.2 p. 38). The manifest records all three cited works.

**Library declarations opened at the pins.** `TauCeti.Polynomial.expandBasis` (`TauCeti/RingTheory/Polynomial/ExpandBasis.lean`); `PowerSeries.expand`, `PowerSeries.order_expand` (`Mathlib/RingTheory/PowerSeries/Expand.lean`); `Polynomial.expand`; `PowerSeries`; `LaurentSeries`; `PiTensorProduct`; `Basis.piTensorProduct`; `LinearMap.finrank_range_add_finrank_ker` and `Submodule.finrank_sup_add_finrank_inf_eq` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`); `Finset.all_card_le_biUnion_card_iff_exists_injective`; `Module.free_of_flat_of_isLocalRing`; `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (`TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`); `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; `TauCeti.IsStrictlyHenselianLocalRing`; `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` and `AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst`. All sixteen exist under the names and files the README gives.

**Duplication audit.** Searched main and the open heads by object (two-lattice or repartition descriptions of H¹, Laurent jets, detector tests, vacuum structures, digit bases, bounded exponent of gerbes). GlobalFields states the repartition ring of a function field over all places, a different object from the sequence of 0.11 for a finite set of closed points on a noetherian scheme. SchemeAndStackFoundations §2.7 states the localisation triangle, excision, the comparison with local cohomology of modules and flat base change, which 0.11 cites and does not restate. Part I's §0.4 uses the kernel-regularity step of 0.13(i) inside a route and does not state it. No object of this roadmap has a second owner. Ownership was checked against the open pull requests whose files were available; no open pull request changes this roadmap or drops an id it cites.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, LocalGainOfThetaChains; nothing shared (the first supplies the price system of 15.3(ii) through its §6.4(c), the other two own prices and theta chains).

**Supplier-order audit.** RankGapsOnThickCrosses was read at the head of its package on the board, which is newer than the design the previous round read; between the two, §0.4 gained names and a longer route, and rules (b) and (c), which 0.13 uses, say the same. RankTestsAndBlockApproximation was read at the head of its package, PlanarPricesInPositiveCharacteristic at its open head (36ed10d), SchemeAndStackFoundations on main. The merge order on the board's main branch places RankGapsOnThickCrosses, RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic before this roadmap's place; the copy of the order in the reviewed branch predates the entry of RankGapsOnThickCrosses.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §§2.6 and 2.7 | main | yes | affine vanishing; supports, excision, module comparison, flat base change |
| 0.12 | SchemeAndStackFoundations §0.29 | main | exists, not used | C01 |
| 0.13 | RankGapsOnThickCrosses §0.4 | package head | yes | rules (b), (c) and the Koszul step |
| 9.1 | RankGapsOnThickCrosses §2.9; RankTestsAndBlockApproximation §8.1 | package heads | yes | warps, scale, weight, pair and full warp; slots |
| 9.3 | RankGapsOnThickCrosses §§2.3, 2.6, 6.3, 7.1 | package head | yes | twist turns bound b into b + \|t\|; normalised dimensions; graph bundles |
| 9.5 | RankGapsOnThickCrosses §§0.6, 6.4; RankTestsAndBlockApproximation §8.2 | package heads | yes | correctable at t; words |
| 10.1, 11.2, 12.4 | RankTestsAndBlockApproximation §8.1 | package head | yes | C04 on the generality |
| 13.2 | RankGapsOnThickCrosses §§0.6, 1.3, 6.3 | package head | yes | evaluation-goodness, first clause with m ≤ 4 |
| 14.1 | RankGapsOnThickCrosses §§2.9, 6.3, 7.1 | package head | yes | vacuum base, charged data, ahead; E_0 is not V |
| 14.2 | RankGapsOnThickCrosses §§0.8, 1.3, 2.8, 6.4 | package head | yes | §0.8(b), levels and badness, a board's Q is over k |
| 14.3 | RankGapsOnThickCrosses §§0.2, 2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.2, 6.3, 6.4, 7.2 | package head | yes | clauses 3.1(vi), 3.3(ii)–(v), 6.2(iii), 7.2(iv)–(vi) exist with these labels |
| 15.1 | RankGapsOnThickCrosses §§0.2, 2.1, 2.2, 2.3, 2.5 | package head | yes | stalk clause of (EB) for finite maps |
| 15.2 | RankGapsOnThickCrosses §§0.8, 1.2, 2.3, 2.8; RankTestsAndBlockApproximation §§1.1, 1.3; SchemeAndStackFoundations §0.29 | package heads, main | yes | fibre formula (c); repertoires; approximability |
| 15.3 | RankTestsAndBlockApproximation §§4.1, 6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | package head, open head | yes | Euc, 6.2(a), 8.7(b), 6.4(c) |
| 15.6–15.9 | RankTestsAndBlockApproximation §§1.7, 8.2 | package head | yes | lightness, vaults, working detectors |

The dependency check printed:

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The section check printed sixteen lines of one shape, for lines 619, 843, 892, 1129, 1320, 1555, 1749, 1750, 1790 (three), 1889, 1929, 1976 (two) and 2009 of the README:

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 16 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It reported no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Every section has a `*Needs:*` line, every layer its Dependencies, and the two agree for all 39 sections (apart from N04). Lists of another roadmap's sections are written with the roadmap's name and `§§` throughout.

**Completeness and organisation.** 39 targets in nine layers, each with hypotheses, a route or Checks, a Locator and a `*Needs:*` line. The README does not say it follows a source, and no layer is named after a source's file. No machine path, pull-request number, `set_option` or algorithm in the text.

**Headline theorems.** The Summary lists five: the two-lattice sequence (0.11), the principal law (8.5), the detection law (12.4), the score gap (14.3) and bounded exponent (15.3). Each is stated in its layer with the hypotheses of the Summary. There is no `Suggested.lean` at the design stage; the Conventions say which headlines the package will state (0.12, 8.2, 11.2, 12.4 and clause (b) of 0.11) and why the others cannot be stated at the pins. The padding probe and the elaboration belong to the package stage.

Downstream use: bounded exponent for every board over every algebraically closed field of prime characteristic (15.3(ii), which the Downstream consumers name), 5 clauses: board → RankGapsOnThickCrosses §1.3; level and badness → RankGapsOnThickCrosses §2.8; admissible and compressed family → 15.2 with 15.1, RankTestsAndBlockApproximation §§1.1 and 1.3 and the two Tau Ceti Frobenius declarations; the uniform κ → 14.3, 15.9, 15.10 and RankTestsAndBlockApproximation §8.7(b); the recipe exclusion over k → RankTestsAndBlockApproximation §§4.1 and 6.2(a) with PlanarPricesInPositiveCharacteristic §6.4(c).

Downstream use: the score gap (14.3), 6 clauses: board and tilt over k → RankGapsOnThickCrosses §1.3; band ℬ_{qA,w}(Mark_d) → 8.1; detector test and score → RankTestsAndBlockApproximation §8.1; slots, margins, W-detection → 9.1; pushes, rows, row gap and round gap → Conventions and 14.2 with RankGapsOnThickCrosses §§2.5, 2.8 and 6.4; the order of quantifiers → stated in 14.3 itself.

Downstream use: the detection law (12.4), 5 clauses: field and finite-dimensional algebra → Mathlib; stage → 10.1; slot, test, score → RankTestsAndBlockApproximation §8.1; vacuum structure, density, charged family → 10.4 with 10.3; domination → 10.5.

In Lean: not applicable at the design stage; nothing was elaborated.

## Not verifiable

- The outlined routes of 9.3(iv), 12.2, 13.2(ii) and 14.3 name their steps and the OAI26lib modules that carry the rest. I checked the statements, the declarations and the hypotheses against those modules, not the proofs inside them; the library was read as text and nothing was built.
- TwistedBundlesAndHermitianPencilsPartIV and TwistedBundlesAndHermitianPencilsPartV have no text to read (C02), so what they would take from 15.2, 14.3 and 15.3 could not be compared with a statement of theirs.
- No Lean file exists at the design stage, so the Lean form, the padding probe and the binder check were not run.

Automatic checks set aside as false positives: the sixteen UNRESOLVED lines of the section check. Each cites RankTestsAndBlockApproximation, which is a package on the board and not yet on main or in an open roadmap pull request; I read its §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and 8.7 at the package's head and each states what is used. The two citations listed as found nowhere are the same case and the citation form "RankGapsOnThickCrosses §k.n" of the Conventions.

## Source issues

- **Error** in OAI26lib at JetCompression/Spec.lean (HitsCarrier): the source says a hit examines neutral bundles of index size r·p^{2e} over any field of characteristic p; it should be r·p^{2e}·[k : k^p]^e, since over an imperfect field no push has the smaller size and every hit holds vacuously; affects nothing (the library uses it over algebraically closed fields).

## For the human reviewers

- 0.11 and 0.12 are general statements whose own text names SchemeAndStackFoundations (on main) as their natural home (README lines 127 and 189); they are stated in this roadmap, not added to that one. Which roadmap should own them is yours to decide.
- The suppliers RankGapsOnThickCrosses and RankTestsAndBlockApproximation are packages on the board, not yet roadmap pull requests; this design's citations were read at those packages' heads, which can still move.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "219d7b29ac3b43d873b5333b6c340e79b9aa7869", "job": "REV-DESIGN-RankGapsOnThickCrossesPartII~5", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
