<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41007#issuecomment-7908352165 -->
Review (codex) of a97dd61

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 source works: the 15 seeded targets plus §§0.11,0.12,8.5,9.4,12.4,13.2; no copied prose, source tables or lists of exercises found. OAI26lib has the largest share, appearing in all 39 target Locator blocks, with three StacksDualizing tags additionally used in §0.11. Its module organization and dependencies, and OAI26TCD's contents, were compared with the layers: jets → meromorphic/principal → slots, stage → system → detection, and recovery → geometric gap → exponent are forced by the stated needs. No independent layer-order defect was found.

**Research link:** OpenAI (2026), OAI26lib MasterGap and boundedExponent, supplies the formal rank-gap/exponent interfaces. OAI26TCD §1.3 and Theorem 5.1/Corollary 7.2 connect the related rank-test method to divisor classes and the Tate conjecture. This rests on the source texts and the README's explicit comparison, not an assertion that the two formulations are identical.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal mathematics collection here. The subject is algebraic geometry and finite-dimensional linear algebra; its formal modules carry the central interfaces and its manuscript relates them to Tate. The general two-lattice input is derived from ordinary local cohomology, meeting the pinned scheme/cohomology APIs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The digit-margin theorem states matching in the reverse direction.

   The statement cannot supply the matching hypothesis used in the score comparison. In §9.4(d), `packages/RankGapsOnThickCrossesPartII/design/README.md`, line 738, the margin on `[R]² × {∗}` is said to match the margin on `[R]² × I`. But §9.1, lines 575–577, defines “m matches m₀” by a bijection from the index of m₀ times a finite set onto the index of m. Take R = 2 and #I = 2. The asserted direction would require 8·#α = 4, impossible for a finite α. The proof at lines 743–744 instead constructs the bijection with cardinalities 4·2 = 8, proving the opposite direction. This is also the direction needed in §§14.1 and 15.8.

   Change just §9.4(d) to say that μ_b on `[R]² × I` matches μ_b on `[R]² × {∗}`, and make the direction explicit in target 9.4's statement and API in `design/plan.json`, lines 689 and 723. Keep the existing proof: its α = I verifies the corrected statement, including I empty. OAI26lib, `ThickenedCross/Margin.lean`, Matching, lines 24–25, puts the reference margin first; `BoundedGerbeExponent/Pack.lean`, digitMargin_match, lines 62–65, uses that order correctly. The source's argument order should not be read as the English direction chosen in §9.1.

2. **F02** (P2) The repaired transfer Check needs a nonempty index.

   The new negative assertion fails for the zero bundle, which §15.5 permits. In the Margins Check of §15.5, `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 1815–1819, the margin on `[2]² × I` is said not to match the constant margin on `[2]² × {∗}`. For I empty it does match: take α empty in §9.1's definition, giving the unique bijection from a set of size 4·0 = 0 to a set of size 0, with the equality condition vacuous. The claimed proportion of entries equal to 1 is then also not 1/4: there are zero entries. Zero-index neutral bundles are explicitly allowed by RankGapsOnThickCrosses §2.3, line 947, and §15.5 imposes no nonemptiness restriction.

   Begin this Check with “For R = 2 and I nonempty”, and make the same adjustment to its test in `design/plan.json`, line 1856. Do not restrict the transfer theorem itself. With #I = 1 or 2, the positive-margin counts are respectively 1 of 4 and 2 of 8, whereas any replication of the constant-zero margin has no positive entries; this verifies the repaired negative assertion. The positive matching assertion remains valid even when I is empty.

3. **F03** (P2) The plan's Frobenius example omits the perfect-field hypothesis.

   The plan retains an incorrect rank test that the README already states correctly. Target 15.1's Frobenius test in `packages/RankGapsOnThickCrossesPartII/design/plan.json`, line 1650, says the absolute Frobenius of 𝔸² has the p² monomials x^a y^b as a basis. Neither that test nor the target's hypotheses at lines 1612–1615 restrict the coefficient field. For k = 𝔽₂(s), the map on k[x,y] has image k²[x²,y²], and the module has basis s^a x^b y^c for a,b,c ∈ {0,1}: its rank is 8, not 4. In particular s is not in the span of 1,x,y,xy over the image. This is the same coefficient factor correctly retained by §15.2.

   Add “over a perfect field of characteristic p” to this plan test, matching the README's §15.1 Check at lines 1633–1635. For k = 𝔽₂ the coefficient factor is 1 and the four geometric monomials do form a basis, so that minimal change restores the intended example without narrowing the general push law.

**Summary.** Changes are needed: §9.4 reverses the defined matching relation, the repaired §15.5 Check is false for an empty index, and the plan omits perfectness from its Frobenius example. Seven earlier findings are repaired; the eighth is repaired for nonempty indices but needs that last boundary correction. There are two small corrections and no format notes.

## C01 — The blanket explanation of omitted signatures does not describe the two-lattice headline.

The Formal statements paragraph, `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 105–112, says all statements outside the four listed algebraic targets concern Godement cochains and twisted bundles. The two-lattice statement at lines 124–138 instead concerns an ordinary quasi-coherent module, completed stalks and ordinary sheaf cohomology. Separate §0.11 from that explanation and give its own statability assessment when preparing the acceptance file. This is a correction to the explanation, not a finding that a presently absent Lean signature fails: there is no acceptance file at this design stage. The relevant comparison targets are SchemeAndStackFoundations §2.7, lines 4999–5013, rather than the twisted-bundle carrier.

## C02 — The description of Part I's numbering is out of date.

The opening of §0.11, `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 121–122, says Part I has §§0.1–0.10. The Part I design at commit 4583d25 also has §0.11, “Detection of cohomology on thickenings”, at line 567. Remove or update the historical claim about where Part I's numbering stops. Keep this roadmap's existing ids and its distinct two-lattice target.

## Verified sound

The review covers the 39 numbered targets and 93 plan tests, all changed passages, the 15 seeded source targets, and the five headlines. The pins in `design/plan.json` agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Earlier numerical rows were used only for unchanged material; the repaired statements and seeded targets were checked again. No maintainer notes were supplied. There are no supplier additions.

No computational procedure is proposed as a roadmap deliverable, and no copied source passage, sorry'd data, set_option, private machine path, or second copy of this roadmap was found in the design. The imperfect-field repair uses the actual finite Frobenius rank rather than silently treating that field as perfect. The broader two-lattice statement has its own local-cohomology route; the source's narrower principal-law interface is not presented as proving it.

The three findings above are the only blocking remarks. The design files and the author's three source entries have been left unchanged.

Prior findings and repairs, checked individually:

| earlier remark | repaired passage in the current README | assessment and evidence |
|---|---|---|
| F01, unavailable Part I contracts | §13.2, lines 1368–1374: “restriction of sections of H^{j·3T} from D_n to D_A is bijective for A ≤ n ≤ qA and 0 ≤ j ≤ 4” | Repaired. The numbered Part I design was retrieved at the repair's cited commit 4583d25. Its §6.3, lines 1716–1725, supplies this clause, readers and both cohomological detection conditions. Its other consumed contracts are resolved below. This is a board design, not a claim that Part I is on main. |
| F02, vacuous compression | §15.2, lines 1664–1673: “#M = r·ρ_e”; “For every such M a push of index M exists” | Repaired. The field has finite p-degree and the surface is smooth. Relative rank p² times coefficient degree [k:k^p] gives ρ_e. At k = K(s), p = 2, e = 1, the rank is 8, not 4. Infinite p-degree is explicitly outside the finite-push definition. The separate plan Check in 15.1 still drops perfectness (R03). |
| F03, insufficient rigidity | §13.2, lines 1368–1374: “twists 2U, 3U and 4U” and “at U and 2U” | Repaired. U = 3T gives 6, 9, 12 for gluing and 3, 6 for detection at T = 1. Part I §6.3 and OAI26lib ScalarGood supply these exact multiples. |
| F04, false sharpness | §9.5, lines 806–811: “The growth allowance is coarse”; “these are 8w and 4w” | Repaired. Truncation only at Y gives hgd; the published target remains the valid coarse 2hgd bound. The W factor is a power-series unit. |
| F05, omitted marks | §8.2, lines 368–369: “dimension 4·n·w·#S” and “dimension 2n·2w·#S” | Repaired in README and plan. For n = w = 1 and #S = 2 both are 8; for S empty both are 0. |
| F06, empty symbols | §10.3, lines 911–915: “There is exactly one family, the empty one”; §12.2, lines 1216–1218: “would say k ⊆ 0” | Repaired. Recovery is automatic for empty σ, but the span clause remains substantive. VacBase.Hidden.zero uses Nonempty σ to extend the slice's word. |
| F07, constant versus digit margin | §15.5, lines 1816–1817: “it matches the digit margin μ_b” | Partly repaired. The intended nonempty comparison is now right; the added universal negative assertion fails at I empty, as R02 computes. Searching the other matching passages also found R01. |
| F08, domain of truncation | §15.7, line 1860: “It is defined for all letters”; §8.1, line 324: “defined on all jets” | Repaired. π₁(t⁻¹) = 0; low letters cause no domain failure. Framing still gives the nonnegative-order representative needed by read-out. |
| earlier C01 | §0.13, lines 254–255: “CoherentSheaves/BoundEval.lean (regular_eval) for (i)” | Repaired; regular_eval, source lines 53–56, states the evaluation and kernel bound. |
| earlier C02 | §9.5, lines 815–817: “Veil.lean … for the scalar spaces and (a)–(c)” | Repaired; veil, veil_smul_horiz, horiz_prod, veil_le_twist and finrank_veil were opened. |
| earlier tilt question | Conventions, line 70: “c_{T∘S} = S^*(c_T)·c_S^r” | Repaired. Pulling back twice gives this formula; on 𝔽₄, Frobenius sends ω to ω² ≠ ω. The board iterate is over k. |
| earlier §0.11 question | Formal statements paragraph is unchanged | The distinction between ordinary cohomology and twisted cochains still needs C01. No Lean omission finding is made at design stage. |

Adversarial computations follow. These are separating examples and direct counts, not a claim that a finite sample proves the general theorems. In the square-zero rows, C = 𝔽₂[ε]/(ε²), q = 2, F(a+bε) = a, one twist 1, one weight-one symbol ε, and a singleton index. Vacuum slots have H = V = H⁺ = k; charged slots have H = H⁺ = k and V = 0. Tensor words in {1, ε}³ give the eight coordinates of U; the two bags give 16 unknowns. The constraint ranks below were recomputed independently over 𝔽₂.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, semilinear constant | k = 𝔽₄, S = Frobenius, c_T = ω, c_S = 1 | S*(c_T)c_S^r = ω²; formula without pull-back gives ω; ω² = ω+1 | corrected convention distinguishes them | none |
| 0.11, two lattices | ℙ¹, S = {∞}, O and O(−2∞) | O: kernel k, cokernel 0, (h⁰,h¹) = (1,0); O(−2∞): kernel 0, cokernel k·u, (0,1) | agrees | none |
| 0.11, nonreduced and excluded input | double line; ℙ¹ with S empty and O(−2) | double line: kernel dimension 1, cokernel 0, χ = 1; excluded nonaffine complement: proposed h¹ = 0 versus actual 1 | affineness matters | none |
| 0.12, powers | R = 2, A a field; x⁴ and x⁵ quotients | rank 2 over A[y]/y² gives 4 = 2·2; length 5 is not a multiple of length 3 | tests thickness divisibility | none |
| 0.13, evaluation | elliptic curve, L = O(P), F = O | t = 1 evaluation fails at P; t = 2 kernel L⁻²; h¹(kernel⊗L²) = 1 and h¹(kernel⊗L³) = 0 | constant needed | none |
| 8.1, band and truncation | n = 2, w = 3, one mark; then w = 1 | six monomials, dimension 6 = 2·3; π₃(xt⁻²) = 0; π₁(t⁻¹)π₁(t) = 0 while π₁(1) = 1 | distinguishes total truncation from an algebra map | none |
| 8.1, zero and inflation | n = 0, w = 0 or S empty; characteristic 3 | band dimension 0 in each zero case; β₃(1−t) = 1−t³ = (1−t)³; β₂(1−t) = 1−t² ≠ 1−2t+t² | agrees with stated domains | none |
| 8.2, carry and dimensions | R = 2, p = (1,1), f_p = t⁻¹; #S = 2 or 0 | carry 1; tile xt⁻¹ has horizontal order 0 while input has −1; dimensions 8 = 8 or 0 = 0 | repaired dimension and carry agree | none |
| 8.3, expansion and scalar action | D₂ at Y and W; λ = ω in 𝔽₄ | e(xw) = x(1−t) at Y and xt at W; e(y+w) = 1; absolute Frobenius gives ω² versus k-linear inflation ω | over-k hypothesis necessary | none |
| 8.5, principal law | conic, n = 1, O; zero bundle | rational principal parts at eight marks have quotient 0; M(O)∩V = k, dimension 1; zero bundle gives kernel and quotient dimensions 0 | agrees with H⁰,H¹ | none |
| 9.1–9.2, tip and splitting | n = 1,w = 2,m = 1; unit bundle | tip(t⁻¹) = 1; tip(t) = 0; A = B = 1 gives AB = 1 whereas A = B = 0 gives 0 | separates definitions | none |
| 9.3, fitting estimate | n = 2,m = 1,w = 3 | discarded horizontal orders ≥ w−m = 2 have vertical order ≥ 2−(2−1) = 1 | kernel lies in vertical jets | none |
| 9.4(d), matching direction | R = 2,#I = 2 | claimed direction requires 8·#α = 4; proof's direction gives 4·2 = 8 | false as written | R01 |
| 9.4, empty index | R = 2,I empty | corrected direction: 4·0 = 0; printed direction: 0·#α = 4 | confirms asymmetry | R01 |
| 9.5, growth and words | h = 1,d = 4,g = w; n = 2 | coarse allowance 8w, Y-only allowance 4w; 4 factors twisted by 6 give 24, (t−24)+24 = t; correction adds 8 | repaired Check and twist count agree | none |
| 10.1–10.2, stage and graph | square-zero C, H⁺₀ = C, other H⁺ = k,V = 0 | ε² = 0; F(ε) = 0,F(1) = 1; graph span dimension 1, codimension 1; identity in place of F gives dimension 2,codimension 0 | F position detected | none |
| 10.2, pair span | singleton index, both H⁺ = C | pair(1,1) = 1 and pair(1,ε) = ε; span dimension 2 = dim C | full-pair Check agrees | none |
| 10.3, Recovery | σ empty; then singleton σ,v = 0,H = V = 0 | empty words 0, families 1; second instance has pair and graph sums 0 but conclusion for x_i = 1 is 1 ∈ 0 | distinguishes automatic from substantive Recovery | none |
| 10.4, vacuum at empty σ | C = k,𝔞 = 0,H = V = k,n = 1 | span condition reads k∩k ⊆ 0; dimensions 1 versus 0 | correctly excluded by repaired Check | none |
| 10.4, square-zero clauses | σ singleton,v = 1,H = V = k | n = 1 span is C ⊆ C, dimensions 2 and 2; n = 2 is k ⊆ k, dimensions 1 and 1; cε ∈ k forces c = 0 | agrees | none |
| 10.5, normalization | dual numbers, index size 2 | dim₁(C²) = 2/2 = 1; dim₂(C²) = 4/2 = 2 | nonempty-index denominators agree | none |
| 11.1, bags and shifts | q = 3, weights 1 and 2; q = 2 single symbol | four bags with rooms 3,2,1,1; λ_i on a vector at the nonempty bag gives ε in factor i at the empty bag; λ_i² = 0 and (1+λ_i)² = 1 | agrees | none |
| 11.1, tails | square-zero stage | dim U = 8,dim W = 16; tails at rooms 2 and 1 have dimensions 4 and 7; sum 11 | agrees | none |
| 11.2, test identity | square-zero vacuum and charged family | vacuum: raw 133,padding 26,answers 14,rank 145, so 145+14 = 133+26 = 159; charged: 138+13 = 127+24 = 151 | agrees | none |
| 11.2, empty carrier | ι empty,q = 2 | C^ι = 0,U = 0,W = 0; raw,padding,answers,rank all 0 | identity 0+0 = 0+0 | none |
| 12.1, adapted basis obstruction | M = k²,F₁ = k(1,1),P = k(1,0),Q = k(0,1) | dim((P+F₁)∩(Q+F₁)) = 2; dim((P∩Q)+F₁) = 1 | hypothesis excludes three incompatible lines | none |
| 12.1, charged bound | square-zero charged family | padding 24; answers+tail = 13+11 = 24 | equality | none |
| 12.2, vacuum bound | square-zero vacuum; field toy | 14+11+1 = 26; field toy 1+0+1 = 2 | equality in both | none |
| 12.3, domination and prices | square-zero example | raw+tail: 127+11 = 138 ≤ 133+11 = 144; prices of 1,ε are 2,1; threshold counts 2 and 1 equal dim(k+𝔞),dim(k+𝔞²) | agrees | none |
| 12.4, detection law | square-zero example; field toy | 138+1 ≤ 145; field toy 10+1 = 11; ρ = 1 | correct sign and normalization | none |
| 13.1–13.2, stage and rigidity | q = 2,T = 1,U = 3 | (e^A)² = e^(2A) = 0; required twists 6,9,12 and 3,6 versus old maximum 3 | repaired range supplies all | none |
| 14.1–14.2, graph weights | q = 2,x = 1 | full-warp weighted sum 2−1−1 = 0; pair sum 1−1 = 0; row sums 1,−1,−1 | supplier conventions agree | none |
| 14.3, scale window | q = 2,m = 0,n = 6 | 6⁴⁰ < 2¹⁰⁴ < 6⁴¹; n³ ≤ 2¹⁰⁴ and n³⁷ ≥ 1 | nonempty admissible scale window | none |
| 15.1, plan Frobenius Check | k = 𝔽₂(s), p = 2; then k = 𝔽₂ | actual rank 8 = 2·2² versus claimed 4; over the perfect field actual rank 4 = 4 | plan omits perfectness already in README | R03 |
| 15.1, push | identity; nonflat quotient k[ε]/ε² → k | identity rank 1 with basis 1; quotient has nonzero ε-annihilator so cannot be free of positive rank | flatness distinguishes the failed model | none |
| 15.2, letters | d = 4,h = 2,l = 3 | 24 positions, 4·(2·3/2) = 12 low positions | agrees | none |
| 15.2, Frobenius rank | p = 2,r = 1,e = 1,2 | perfect field ranks 4,16; K(s) ranks 8,64 = 2^(2e)·2^e; e = 0 rank 1 | repaired domain is nonvacuous | none |
| 15.2, existence | K(s),e = 1,#M = 8 | basis {s^a u^b v^c : a,b,c ∈ {0,1}} has 8 members; D×[1] and M both have 8 | pushes can be reindexed | none |
| 15.3, uniform quantifiers | level N = 1; c = 0 | level (1,1,1), bad weights none; choose x = 1 with 0 < 1 ≤ κ for κ ≥ 1; K = 82+52·0 = 82 | boundary agrees; bound chosen before level | none |
| 15.5, nonempty margin Check | R = 2,b = 0,#I = 1 or 2 | digit values (0,0,0,1) repeated: positive proportions 1/4 and 2/8; constant margin 0 has 0 positive entries | repaired comparison holds here | R02 adds nonemptiness |
| 15.5, empty margin Check | R = 2,b = 0,I empty | 0 entries; α empty gives 4·0 = 0 and a match with the constant margin | new negative assertion false | R02 |
| 15.7, read-out | h = w = 1,a = b′ = 0; then b′ = 1 | low weight t⁻¹ truncates to 0; weight 1 truncates to 1; Θ has W-entry 1 and Y-entry respectively 0 or T | totality and low-letter vanishing distinguished | none |
| 15.8–15.10, exponent closure | n = 6,c = 0,m = d = 3,w = 6 | 6n²+n³ = 432 ≤ 1296; K = 82; R² ≤ 6⁸²; resulting κ = 2⁶ = 64 | size calculation and read-out threshold agree | none |

Source verification:

All 15 seeded targets were checked against the named formal-source declarations at commit 25d68c0, including their binder hypotheses. Those sources are Lean modules, so there is no printed theorem number or page to substitute for the file and declaration locator. The supplied cache entry contains only Exponent.lean; the additional modules were retrieved through the sources service under the existing OAI26lib key. No new source key or author-entry revision was needed. No locator was explicitly marked unverified by the author.

| seeded target | source locations opened | result |
|---|---|---|
| 8.1 Jets and bands | OAI26lib LaurentJets/Core.lean, Jet/Band/cf; Bounds.lean, order predicates; Band.lean, finrank_band, lines 76–78; Inflate.lean | Quotient/band carriers, truncation convention and n·w·#S agree. Substitution fixes scalars and is distinguished from coefficient Frobenius. |
| 8.2 Tiles | LaurentJets/Tile.lean, tile, lines 181–194; vert_tile, X_tile, hor_tile and paint_tile, lines 214–243 | R nonzero, residue digits, carry and truncation identity agree. The roadmap's coefficient-ring extension in 0.12 has its own proof. |
| 8.3 Expansion | LaurentJets/Mer.lean, HasExpansion; Expansion.lean, Expansion/ExpansionLaw, lines 27–42; ExpansionProof.lean, existence and unique | Source assumes IsAlgClosed and a one-isomorphism tilt; roadmap explicitly gives its separably-closed and c_T extension. Part I's rational marks and smooth local parameters cover the local argument. |
| 9.5 Scalar spaces and rows | BoundedGerbeExponent/Veil.lean, lines 51–57,70–71,88–104,119–135; Row.lean, input/high/cost/word_horiz/corrected_word | Corrected locator covers the scalar spaces and coarse 2hgd bound. Twists 6n² and n³ and the direction of correction agree. |
| 10.2 Pair and graph spans | FrobeniusGraphDetection/Spec.lean, pair through graphRel, lines 84–110 | H⁺/V relations and F at position zero agree. |
| 10.3 Recovery | Spec.lean, Recovery, lines 133–146 | Tests, signs, omission/update of words and one common coefficient tensor agree. Empty σ now described correctly. |
| 10.4 Vacuum/charged | Spec.lean, Vacuum/Charged/density, lines 151–179 | Independence, all-thickness span, evaluation and charged-position clauses agree. |
| 11.1 Constraint system | Tensor.lean; Tail.lean; Shift.lean, mass/D/room/W/atBag; Twist.lean, undo, lines 50–55; Pair.lean; Full.lean; System.lean, lines 53–97 | Bags have positive room; readings and relations are distinct; pair spectators and the full inverse-image relation agree. |
| 11.2 Test | Realize.lean, valid/decompose/realize, lines 61–74,127–134; System.lean, generated_rel/read_plug/systemTest, lines 99–131 | Uniform finite test and the exact rank identity agree; finite-dimensional C is retained. |
| 12.1 Adapted bases/charged | Adapt.lean, constraints/rich_pair, lines 225–230; Charged.lean, charged_bound; Twist.lean, pair/full cancellation | Compatibility with filtration is retained. Charged intersection and sign of the bound agree. |
| 12.2 Vacuum bound | VacBasis.lean; VacCode.lean, Hidden/count/bound_of_invisible, lines 80–91,119–122; VacTop.lean; VacPropagate.lean; VacBase.lean, Hidden.zero, lines 199–216 | Nonempty σ is a real hypothesis of the vanishing proof. Counting retains the extra #σ^(q+1) term. |
| 12.3 Domination | Price.lean, hist, lines 46–55; Match.lean; PairSize.lean, ratio_pairR, lines 164–173; Full.lean, ratio_fullR; Gap.lean, baseline_le, lines 37–52 | Nonempty indices, normalized comparison, pair factor (dim C/𝔞)^(q−1) and reversed defect inequality agree. |
| 15.2 Frames/compression | JetCompression/Frame.lean, lines 23–57; Spec.lean, HitsCarrier/Compressed, lines 43–58; HermitianEndpoint/Frob.lean | Frames and quantifier order agree. The finite-p-degree rank extension is derived from the pinned relative Frobenius and Part I §0.8, not claimed to be in HitsCarrier. |
| 15.3 Bounded exponent | Exponent.lean, BoundedExponent, lines 28–34; UniformBound.lean, room/boundedExponent, lines 35–70 | Board/compression degree precede κ; level/rank/family follow it. Part I §2.8 supplies the dropped restriction-triviality hypothesis. |
| 15.7 Read-out | BoundedGerbeExponent/Letters.lean, weight/transMatrix, lines 39–55; transpose_frame, line 174 | Affine reading is unconditional; framing and w+h≤l are needed by the theorem. |

The further comparisons were §0.11 with StacksDualizing Lemmas 9.1 (0A6R, printed p. 14), 9.7 (0AM0, printed p. 16) and 10.3 (0956, printed pp. 18–19); §0.12 with Tile.exists_digit; §8.5 with Principal.PartsSystem; §9.4 with Pack.digitMargin_match; §12.4 with Law.uniform_gap; and §13.2 with Eval.ScalarGood and Koszul.glue. The source supports the completion/Čech route under Noetherian and flatness hypotheses, and the source principal law itself is narrower than §0.11, as the README acknowledges.

Library audit at the pins:

| declaration opened | file and line | content checked |
|---|---|---|
| TauCeti.Polynomial.expandBasis | TauCeti/RingTheory/Polynomial/ExpandBasis.lean:90 | R[x] as a module via positive-power expansion; basis Fin n of monomials. Imported one-variable case of 0.12. |
| PowerSeries.order_expand | Mathlib/RingTheory/PowerSeries/Expand.lean:118 | Expansion multiplies order by the positive exponent. |
| Basis.piTensorProduct | Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean:36 | Finite product of basis index types indexes the tensor basis. |
| LinearMap.finrank_range_add_finrank_ker | Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173 | Finite source module; rank plus nullity equals source dimension. |
| Submodule.finrank_sup_add_finrank_inf_eq | Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53 | Finite-dimensional subspaces; sum/intersection dimension formula. |
| Finset.all_card_le_biUnion_card_iff_exists_injective | Mathlib/Combinatorics/Hall/Basic.lean:116 | Finite-set Hall inequalities give an injective selection. |
| Module.free_of_flat_of_isLocalRing | Mathlib/RingTheory/LocalRing/Module.lean:300 | Finite flat module over a local ring is free; no omitted finite-generation assumption in the finite-map use. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine | TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252 | Affine scheme and quasi-coherent module give vanishing in degree n+1. |
| TauCeti.IsStrictlyHenselianLocalRing | TauCeti/RingTheory/Henselian/Strict.lean:99 | Extends HenselianLocalRing; residue field separably closed, not assumed algebraically closed. |
| AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension | TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95 | SmoothOfRelativeDimension n, characteristic p, relative rank p^n; finite/flat instances at lines 72–87. |
| AlgebraicGeometry.Scheme.Hom.relativeFrobenius_fst | TauCeti/AlgebraicGeometry/Frobenius/Relative.lean:89 | Relative Frobenius followed by the first projection is absolute Frobenius. |

Searches by the jet, band, recovery, graph-defect, compression and exponent objects found no existing pinned implementation of this roadmap's new interfaces. The native series, tensor-product, submodule and Frobenius results are imported, not claimed as new. Topological Godement resolutions exist at the pin; they are not the strict étale cochain/twisted-bundle interface of Part I.

Supplier audit:

Part I below means `packages/RankGapsOnThickCrosses/design/README.md` at 4583d25. It was read directly, including its scope and contracts; its absence from this branch's working tree does not make it an absent design. RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic are the available board designs in their respective `packages/<Name>/design/README.md`. SchemeAndStackFoundations is the README on main. Each row resolves an actual cited section, not just a matching heading. The table covers changed sections and the unchanged cross-roadmap needs as well.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses §0.3 | board 4583d25, line 233 | yes | geometric-point Godement cochains. |
| Conventions | RankGapsOnThickCrosses §1.2 | board 4583d25, line 679 | yes | panels, rational marked points and thick curves. |
| Conventions | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| Conventions | RankGapsOnThickCrosses §1.4 | board 4583d25, line 782 | yes | Frobenius tilts under smoothness and perfectness. |
| Conventions | RankGapsOnThickCrosses §2.2 | board 4583d25, line 880 | yes | twisted lines from local generators. |
| Conventions | RankGapsOnThickCrosses §2.5 | board 4583d25, line 972 | yes | direct images and rank multiplication. |
| Conventions | RankGapsOnThickCrosses §6.3 | board 4583d25, line 1701 | yes | vacuum shadows and full evaluation-goodness. |
| 0.11 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 0.11 | SchemeAndStackFoundations §2.7 | main, line 4989 | yes | supports, localization, excision and local-cohomology comparison. |
| 0.11 Check | RankGapsOnThickCrosses §0.6 | board 4583d25, line 411 | yes | divisor sequences. |
| 0.12 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 0.13 | RankGapsOnThickCrosses §0.4 | board 4583d25, line 299 | yes | uniform regularity, generation and tensor rule. |
| 8.1 | RankGapsOnThickCrosses §1.1 | board 4583d25, line 649 | yes | flag sections and axes. |
| 8.3 | RankGapsOnThickCrosses §1.2 | board 4583d25, line 679 | yes | panels, rational marked points and thick curves. |
| 8.3 | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 8.3 | RankGapsOnThickCrosses §2.1 | board 4583d25, line 844 | yes | cochain rings and pull-back. |
| 8.3 Check | RankGapsOnThickCrosses §1.4 | board 4583d25, line 782 | yes | Frobenius tilts under smoothness and perfectness. |
| 8.4 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | RankGapsOnThickCrosses §1.2 | board 4583d25, line 679 | yes | panels, rational marked points and thick curves. |
| 8.5 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 8.5 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.1 | RankGapsOnThickCrosses §2.9 | board 4583d25, line 1197 | yes | warps, balanced weights and batches. |
| 9.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 9.3 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 9.3 | RankGapsOnThickCrosses §2.6 | board 4583d25, line 1005 | yes | bounds and readiness. |
| 9.3 | RankGapsOnThickCrosses §6.3 | board 4583d25, line 1701 | yes | vacuum shadows and full evaluation-goodness. |
| 9.3 | RankGapsOnThickCrosses §7.1 | board 4583d25, line 1799 | yes | charged data and normalized ahead conditions. |
| 9.3 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | quasi-coherent cohomology, affine vanishing and Serre finiteness. |
| 9.5 | RankGapsOnThickCrosses §0.6 | board 4583d25, line 411 | yes | divisor sequences. |
| 9.5 | RankGapsOnThickCrosses §6.4 | board 4583d25, line 1759 | yes | correction over an infinite field. |
| 9.5 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 10.1 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 11.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 12.4 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 13.1 | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §0.6 | board 4583d25, line 411 | yes | divisor sequences. |
| 13.2 | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 13.2 | RankGapsOnThickCrosses §6.3 | board 4583d25, line 1701 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §2.9 | board 4583d25, line 1197 | yes | warps, balanced weights and batches. |
| 14.1 | RankGapsOnThickCrosses §6.3 | board 4583d25, line 1701 | yes | vacuum shadows and full evaluation-goodness. |
| 14.1 | RankGapsOnThickCrosses §7.1 | board 4583d25, line 1799 | yes | charged data and normalized ahead conditions. |
| 14.2 | RankGapsOnThickCrosses §0.8 | board 4583d25, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 14.2 | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 14.2 | RankGapsOnThickCrosses §2.8 | board 4583d25, line 1125 | yes | levels, badness, calmness and transport. |
| 14.2 | RankGapsOnThickCrosses §6.4 | board 4583d25, line 1759 | yes | correction over an infinite field. |
| 14.2 | RankTestsAndBlockApproximation §8.1 | board design, line 709 | yes | slots, tests, outputs, ranks and normalized scores. |
| 14.3 | RankGapsOnThickCrosses §0.2 | board 4583d25, line 182 | yes | étale stalk/direct-image contract (EB). |
| 14.3 | RankGapsOnThickCrosses §2.8 | board 4583d25, line 1125 | yes | levels, badness, calmness and transport. |
| 14.3 | RankGapsOnThickCrosses §2.9 | board 4583d25, line 1197 | yes | warps, balanced weights and batches. |
| 14.3 | RankGapsOnThickCrosses §3.1 | board 4583d25, line 1285 | yes | uniform bounds and readiness. |
| 14.3 | RankGapsOnThickCrosses §3.3 | board 4583d25, line 1358 | yes | motions and uniform compression costs. |
| 14.3 | RankGapsOnThickCrosses §4.1 | board 4583d25, line 1438 | yes | regularisation with quantifiers over pushed finite alphabets. |
| 14.3 | RankGapsOnThickCrosses §4.2 | board 4583d25, line 1464 | yes | eventual regularisation at n³−c over perfect fields. |
| 14.3 | RankGapsOnThickCrosses §5.2 | board 4583d25, line 1573 | yes | barrier for a bad level. |
| 14.3 | RankGapsOnThickCrosses §6.2 | board 4583d25, line 1651 | yes | uniform reservoir supply over algebraically closed fields. |
| 14.3 | RankGapsOnThickCrosses §6.3 | board 4583d25, line 1701 | yes | vacuum shadows and full evaluation-goodness. |
| 14.3 | RankGapsOnThickCrosses §6.4 | board 4583d25, line 1759 | yes | correction over an infinite field. |
| 14.3 | RankGapsOnThickCrosses §7.2 | board 4583d25, line 1829 | yes | shift, graph and slot comparisons. |
| 15.1 | RankGapsOnThickCrosses §0.2 | board 4583d25, line 182 | yes | étale stalk/direct-image contract (EB). |
| 15.1 | RankGapsOnThickCrosses §2.1 | board 4583d25, line 844 | yes | cochain rings and pull-back. |
| 15.1 | RankGapsOnThickCrosses §2.2 | board 4583d25, line 880 | yes | twisted lines from local generators. |
| 15.1 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.1 | RankGapsOnThickCrosses §2.5 | board 4583d25, line 972 | yes | direct images and rank multiplication. |
| 15.2 | RankGapsOnThickCrosses §0.8 | board 4583d25, line 476 | yes | Frobenius line bundles, cartesian thickenings and fibre formula. |
| 15.2 | RankGapsOnThickCrosses §1.2 | board 4583d25, line 679 | yes | panels, rational marked points and thick curves. |
| 15.2 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.2 | RankGapsOnThickCrosses §2.8 | board 4583d25, line 1125 | yes | levels, badness, calmness and transport. |
| 15.2 | RankTestsAndBlockApproximation §1.1 | board design, line 36 | yes | tuples and repertoires. |
| 15.2 | RankTestsAndBlockApproximation §1.3 | board design, line 78 | yes | approximation with an error bound. |
| 15.2 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative and absolute Frobenius, with rank and composition. |
| 15.3 | RankGapsOnThickCrosses §2.8 | board 4583d25, line 1125 | yes | levels, badness, calmness and transport. |
| 15.3 | RankTestsAndBlockApproximation §4.1 | board design, line 354 | yes | Euc: existence of a Euclidean planar price system. |
| 15.3 | RankTestsAndBlockApproximation §6.2 | board design, line 563 | yes | recipe exclusion over an infinite field with Euc. |
| 15.3 | RankTestsAndBlockApproximation §8.7 | board design, line 849 | yes | detector exclusion for some n beyond any threshold. |
| 15.4 | RankGapsOnThickCrosses §1.3 | board 4583d25, line 721 | yes | two-isomorphism tilts, cartesian restrictions and smooth boards. |
| 15.6 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.7 | RankGapsOnThickCrosses §2.3 | board 4583d25, line 907 | yes | twisted bundles, matrix morphisms and neutral vector bundles. |
| 15.7 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.8 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.8 | RankTestsAndBlockApproximation §8.2 | board design, line 722 | yes | vaults, words, affine reading and working detectors. |
| 15.9 | RankGapsOnThickCrosses §2.8 | board 4583d25, line 1125 | yes | levels, badness, calmness and transport. |
| 15.9 | RankTestsAndBlockApproximation §1.7 | board design, line 156 | yes | light tuples. |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | board design, line 478 | yes | Part (c) supplies a Euclidean-wire price system over every field. |

The added supplier references in §15.2 therefore resolve to existing statements; the rank calculation is an application of them, not an unowned prerequisite. Part I §6.3 supplies the repaired rigidity range. In §14.3, regularisation explicitly comes from Part I §§4.1–4.2, and the motion and comparison inputs from §§3.3 and 7.2. The supplier hypotheses used here are at least as strong as those required: algebraic closure for supply, infinitude for correction, perfectness for regularisation, smoothness for the Frobenius rank. No upward edge or supply cycle was found.

Dependency command output (exit 0):

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 221 edges, 0 problem(s)
```

Section command output (exit 1):

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:608: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:818: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:867: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1096: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1287: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1520: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1714: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1715: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1755: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1853: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1893: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1940: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1940: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1973: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no CYCLE, UPWARD, HELD, NO-NEEDS or UNSECTIONED diagnostic. The unresolved diagnostics above reflect the two board-only suppliers, whose actual sections and contents are resolved in the table. No replacement checker or alteration of merge order was used.

Duplication and scope boundaries:

The object search across main and open roadmap heads found no other plan of Laurent-jet bands, this Recovery/vacuum structure, this detector gap, or compressed-family bounded exponent. Part I owns flags, cochains, twisted bundles, regularisation and geometric comparisons; Part II owns jets, the abstract detector law and the final assembly. RankTestsAndBlockApproximation owns tests and scores, and the README cites that owner. The acceptance-file paragraph must be implemented within the rule allowing only simple supporting definitions; it does not license a second supplier API or an import of a roadmap file. There is no Suggested.lean here to assess for such duplication yet.

The closest scopes read were `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, open pull request #6991, Scope and ownership at line 962; and `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/README.md`, both main (line 1928) and open pull request #3027 (line 2406). ArithmeticTensorPricesPartII owns prices and their existence; LocalGainOfThetaChains owns theta-chain lattices and local gains. Neither owns the jets, recovery structures or gerbe exponent theorem here. No conflicting head, dropped cited id, or duplicate main folder was found.

Overlap check: read ArithmeticTensorPricesPartII and LocalGainOfThetaChains (main and open head); planar tensor-price existence is owned by ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic and only consumed here; nothing else shared with the closest-roadmap scopes.

Headline and downstream audit:

The five README headlines are §0.11 (two lattices), §8.5 (principal law), §12.4 (detection), §14.3 (uniform score gap) and §15.3 (bounded exponent). The additional named algebraic acceptance targets are §§0.12, 8.2 and 11.2. No Suggested.lean exists at this design stage. Thus there are zero sorried declarations to probe for padding, no imports or binders to elaborate, and no admitted examples or stand-ins to inspect. Elaboration: not available (this lane does not elaborate; no Lean command was run). This is not a missing-file finding. C01 corrects the explanation concerning §0.11; each headline will need its own signature or specific missing-carrier explanation at package stage.

Downstream use: detection law, 7 clauses: finite-dimensional commutative algebra and prime-power stage → §10.1; slots and normalized scores → RankTestsAndBlockApproximation §8.1; one stage-dependent test → §11.2; vacuum and density → §10.4; charged family → §10.4; domination → §10.5; positive score gap → §§12.1–12.4. The field toy and square-zero computations above check the exact signs and normalization.

Downstream use: uniform score gap, 6 clauses: algebraically closed prime-characteristic board → Part I §1.3; test and δ before n → §14.3; n^40≤R≤n^41 and over-k tilt → §14.3 using Part I §6.2; Frobenius pushes and n²-letter rows → §14.2 and Part I §§0.8,4.1–4.2; zero-weight correction → Part I §6.4 and §9.5; bad-weight comparison against vacuum → §§14.1–14.2 and Part I §§6.3,7.1–7.2. The digit application must use the direction repaired by R01.

Downstream use: bounded exponent, 6 clauses: algebraically closed prime-characteristic board → §15.3 and Part I §1.3; compression degree c → §15.2; levels, positive ranks, calm admissible families → §15.2 and Part I §2.8; bound independent of level and family → §15.3 with RankTestsAndBlockApproximation §8.7(b); nonzero x with |x|≤κ and no badness → §§15.8–15.9; κ=2^n and existence of n → §§15.3,15.10, RankTestsAndBlockApproximation §§4.1,6.2,8.7 and PlanarPricesInPositiveCharacteristic §6.4(c). The repaired Frobenius rank specializes to p^(2e) in this application.

Source independence: 21 passages compared with 2 source works: the 15 seeded targets plus §§0.11,0.12,8.5,9.4,12.4,13.2; no copied prose, source tables or lists of exercises found. OAI26lib has the largest share, appearing in all 39 target Locator blocks, with three StacksDualizing tags additionally used in §0.11. Its module organization and dependencies, and OAI26TCD's contents, were compared with the layers: jets → meromorphic/principal → slots, stage → system → detection, and recovery → geometric gap → exponent are forced by the stated needs. No independent layer-order defect was found.

Research link: OpenAI (2026), OAI26lib MasterGap and boundedExponent, supplies the formal rank-gap/exponent interfaces. OAI26TCD §1.3 and Theorem 5.1/Corollary 7.2 connect the related rank-test method to divisor classes and the Tate conjecture. This rests on the source texts and the README's explicit comparison, not an assertion that the two formulations are identical.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal mathematics collection here. The subject is algebraic geometry and finite-dimensional linear algebra; its formal modules carry the central interfaces and its manuscript relates them to Tate. The general two-lattice input is derived from ordinary local cohomology, meeting the pinned scheme/cohomology APIs.

## Not verifiable

- Lean elaboration, #check binder inspection and executable one-tactic probes are not available in this design lane. No passing elaboration is claimed.
- The complete proof of every external formal-source module was not replayed or built. Source certification here means the cited statements and relevant proof steps were read, with the numerical and mathematical checks above.
- The two named future consumer specifications, TwistedBundlesAndHermitianPencilsPartIV and PartV, were not available as readable numbered designs in the provided materials. The downstream audit tests the present README's promised interfaces rather than asserting agreement with an unread consumer.
- The brief identifies no personal author of this design for comparison against source authorship. The primary formal source is attributed to OpenAI; no identity match is inferred.

Automatic checks set aside as false positives: the 17 UNRESOLVED lines reproduced above for RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic. Their board designs contain the cited sections with the required statements, resolved individually in the supplier table. No source text needed for the sampled targets remains unavailable.

## Source issues

- none

## For the human reviewers

- OAI26lib is recorded as Apache-2.0 in the manifest's version notes. No external Lean declaration is adapted at design stage; any later reuse of code needs its applicable repository licence checked.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a97dd6134bb1fff0ca9be7d480820bcae3ee4add", "job": "REV-DESIGN-RankGapsOnThickCrossesPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
