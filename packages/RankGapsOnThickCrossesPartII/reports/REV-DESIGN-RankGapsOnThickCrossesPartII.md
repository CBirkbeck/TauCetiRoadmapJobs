<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41007#issuecomment-7906830059 -->
Review (codex) of 1d45c6d

Verdict: needs_changes

**Source independence:** 20 target passages compared with OAI26lib and StacksDualizing (the 15 sampled targets and five additional passages in §§0.12, 8.5, 10.3, 12.4 and 15.3), plus the scope comparison against OAI26TCD. No reproduced prose or source tables were found. OAI26lib has the largest share: 39 of 39 target Locator blocks, with three additional Stacks tags in the §0.11 route. Its module organization and the manuscript's contents were compared: the latter's §§2–7 do not correspond to this roadmap's layers. The former supplies mathematical definitions, but the dependencies force the jet → meromorphic → principal → slot chain, stage → constraints → detection chain, and recovery → geometric gap → exponent chain. No unforced source-chapter sequence was identified.

**Research link:** The source is OpenAI's 2026 formal development of a route to the Tate conjecture for divisors, using Frobenius, twisted bundles, cohomology and tensor-rank tests. OAI26lib MasterGap and boundedExponent carry the headline interfaces; OAI26TCD Theorem 5.1 and Corollary 7.2 give the related manuscript route. The README correctly distinguishes those formulations.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection's rank-gap and bounded-exponent development. The subject is algebraic geometry and finite-dimensional linear algebra. The source modules carry the central notions, the manuscript connects them to the Tate conjecture, and the lowest inputs meet pinned series, tensor-product and cohomology APIs. Ordinary local cohomology supports the general §0.11 extension.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The cited Part I sections do not yet provide the geometric contracts this design consumes.

   The geometric construction cannot be scheduled or checked against its supplier as supplied. The contract list in `packages/RankGapsOnThickCrossesPartII/design/README.md`, lines 2080–2097, consumes numbered statements including RankGapsOnThickCrosses §§0.4, 6.2(iii), 6.3 and 7.2(iv)–(vi); the Needs lines of §§0.13, 9.3, 13.2 and 14.3 actually use them. RankGapsOnThickCrosses has no README on main or at an indexed open roadmap head. Its board package exists, but `packages/RankGapsOnThickCrosses/target.md`, lines 18–40, describes its intended ownership with lettered subdivisions and does not state these numbered contracts. In particular it supplies neither the exact definition of evaluation-goodness nor the cited comparison inequalities. This is not a claim that Part I exists nowhere.

   Make the Part I specification available with the actual contracts, then resolve this design's citations to its stable ids and check the hypotheses of each use. Keep Part I's ownership: reproducing those constructions as a second plan here would not repair the missing supplier. The citation table below records precisely which edges remain unresolved.

2. **F02** (P1) The definition of compression is vacuous over an admitted imperfect field.

   The definition in §15.2, lines 1633–1641, can label every calm family compressed of degree zero without approximating any letters. Take K = 𝔽̄₂, k = K(s), r = 1 and a panel obtained by base change from K. For e ≥ 1 the absolute Frobenius on the surface, and hence the indicated map of thickenings, has rank 2^{2e}[k:k^{2^e}] = 2^{3e}; the definition quantifies only over pushes with index cardinality 2^{2e}. There are no such pushes. For e = 1 the two ranks are 8 and 4: a local basis includes the additional coefficient digit s, alongside the two geometric digits. Every hit condition is therefore true, and the empty repertoire and identity automorphism witness degree-zero compression for every family. The Check at lines 1654–1657 notices the larger rank but does not repair the definition.

   Make the general definition use the actual rank of the finite locally free push and require that the pushes being approximated exist; specify the Frobenius construction when absolute Frobenius is not finite. Its perfect-field specialization must recover r·p^{2e}. Test the repaired definition on K(s), where it must examine rank-eight pushes at e = 1. The coefficient-degree calculation is the same as the design’s 𝔽₂(s) Check. OAI26lib `JetCompression/Spec.lean`, `HitsCarrier`, lines 43–50, has the same restricted cardinality; its algebraically closed application does not justify a nonvacuous definition over the larger field class here. This finding does not assert that §15.3's algebraically closed theorem is false.

3. **F03** (P2) The recovery proof needs scalar rigidity at twists through 12T, not just 3T.

   The gluing step of §13.2, lines 1349–1353, omits inputs used by the cited proof. OAI26lib `EvaluationRecovery/Eval.lean`, `ScalarGood`, lines 55–57, requires restriction isomorphisms at m·(3T) for 0 ≤ m ≤ 4. In `EvaluationRecovery/Koszul.lean`, `glue_cross`, lines 163–169, the inputs are twists 2U, 3U and 4U, and `glue`, lines 202–213, takes U = 3T. At T = 1 these are 6, 9 and 12; none is covered by the claimed bound 3.

   Replace that step by the precise assertion that the coordinate powers at 3T are glued using rigidity at the multiples j·(3T), 0 ≤ j ≤ 4. Ensure that the actual Part I §6.3 contract supplies those isomorphisms. This repairs the route without changing the recovery theorem, provided evaluation-goodness has the source's full meaning.

4. **F04** (P2) The scalar-growth Check claims sharpness that its own division argument disproves.

   The Check in §9.5, lines 802–803, would discourage a valid stronger estimate. For 0 ≤ g ≤ w, truncate only the Y-mark coordinates to their first g horizontal coefficients. The target has dimension hgd, rather than 2hgd. On its kernel, division by α_Y^g puts the representative back in the scalar space for L: at Y it removes g powers of t, and at W it divides by a power-series unit. Thus the same proof at lines 782–788 gives dim 𝔖_a(L·L_{H^g}) ≤ dim 𝔖_a(L) + hgd. In particular g = w, h = 1, d = 4 gives an increment at most 4w, whereas the Check declares that no improvement over 8w is possible.

   Keep the stated, valid coarse bound and replace the sharpness assertion with a Check of that bound. For example: “At g = w the stated allowance is 2hwd; truncating only at the Y marks even gives the allowance hwd.” The countercalculation uses exactly the same two marked sides and division law as the existing route.

5. **F05** (P2) The tile-dimension Check omits the number of marks.

   In §8.2, line 365, the two dimensions are asserted for the arbitrary finite set S of §8.1. Both need the factor #S: they are 4nw#S and (2n)(2w)#S. With n = w = 1 and #S = 2, both sides have dimension 8, not 4; with S empty they have dimension 0. This follows directly from §8.1's formula at line 286 and OAI26lib `LaurentJets/Band.lean`, `finrank_band`, lines 76–78.

   Insert #S on both sides, or explicitly make this Check the singleton-mark case. Keep the general tile theorem unchanged, and make the corresponding test in `design/plan.json`, target 8.2, agree.

6. **F06** (P2) Empty symbols make Recovery automatic but do not make a vacuum structure empty of content.

   The Checks in §10.3, lines 902–903, and §12.2, lines 1200–1201, conflate two different statements. When σ is empty, the word domains are empty and there is exactly one family, the empty function, rather than no families. Recovery is indeed automatic. The vacuum span clause in §10.4 still says (H + 𝔞^{(n)}) ∩ (V + 𝔞^{(n)}) ⊆ 𝔞^{(n)}. Take C = k of characteristic 2, q = 2, 𝔞 = 0, H = V = k and an empty σ. Recovery holds, but at n = 1 the span clause would say k ⊆ 0, or 1 = 0. The source retains this clause for empty σ: OAI26lib `FrobeniusGraphDetection/Spec.lean`, `Vacuum.v_span`, lines 160–162.

   Say that there is one empty family and Recovery is automatic, while the other vacuum clauses remain. Keep the explicit nonemptiness hypothesis of §12.2 and describe where its proof uses it; do not justify it by claiming the entire structure has no information.

7. **F07** (P2) The transfer Check matches the varying digit margin to the wrong comparison margin.

   The Check in §15.5, lines 1764–1766, contradicts the matching definition in §9.1. For R = 2 and b = 0, the digit margin has values (0, 0, 0, 1); a constant margin has (0, 0, 0, 0). Replicating these indexed margins by nonempty sets cannot make them equal: one has a positive proportion of entries equal to 1 and the other has none.

   Replace “the constant margin b on [2]² × {∗}” by “the digit margin μ_b on [2]² × {∗}”. This is the matching assertion of §9.4(d). The constant margin on the large-band side of stitching remains Rb, as §15.5's definition already states. At b = 0 both corrected small-side comparisons now have the same proportion 1/4 of entries equal to 1.

8. **F08** (P2) Truncation and the affine read-out are defined even on low letters.

   The Check in §15.7, lines 1830–1831, asserts a nonexistent domain restriction, also suggested by line 1808. Section 8.1 defines π_w on all jets and explicitly computes π₁(t^{−1}) = 0. With h = 1 and a = b′ = 0, the Y component of ω is t^{−1}, so π₁(ω) is defined and equals zero, despite a + b′ < h. OAI26lib `BoundedGerbeExponent/Letters.lean`, `transMatrix`, lines 49–55, likewise defines the affine matrix without a vanishing assumption.

   State that Θ_w is defined for all letters. The vanishing condition ensures that the untruncated sum has horizontal order at least zero, which is what the proof needs to identify its truncation with the meromorphic section. Replace the Check with this calculation and retain the framing hypothesis of the theorem. The “domain of the band reading” wording in §8.1, line 319, should likewise distinguish the nonnegative-order subspace from the domain of the total truncation map.

**Summary.** Changes are needed: the cited Part I contracts are unavailable, and compression is vacuous over an admitted imperfect field. Six further findings concern the recovery proof and false assertions in Checks; there are two small locator corrections and no format notes. The abstract detection construction has substantial supporting evidence, including explicit computations with a square-zero algebra, but this review does not certify the unresolved geometric supplier interfaces.

## C01 — The evaluation-kernel assertion should cite its direct source.

The locator of §0.13, line 252, names `CoherentSheaves/BoundFactor.lean`, `regular_factor_eval` and `bound_factor`. Those support the factoring step. Add OAI26lib `CoherentSheaves/BoundEval.lean`, `regular_eval`, for part (i): its lines 53–56 give surjectivity of evaluation and the uniform regularity of its kernel. The mathematical assertion need not change; its use of Part I remains subject to R01.

## C02 — The scalar-space locator should include Veil.lean.

The locator of §9.5, line 807, names only `BoundedGerbeExponent/Row.lean`. Add `BoundedGerbeExponent/Veil.lean`, `veil`, `veil_smul_horiz`, `horiz_prod`, `veil_le_twist` and `finrank_veil`, for the definitions and parts (a)–(c). These are at source lines 51, 70, 88, 98 and 119 respectively; Row supplies the subsequent word and correction statements.

## Questions for the author

- The formal-statement paragraph, lines 103–109, groups all omitted statements under missing Godement/twisted-bundle carriers. The headline §0.11 uses ordinary schemes and quasi-coherent modules instead. Which particular canonical map or carrier prevents stating that headline at the pins? Its statability needs a separate assessment when preparing the acceptance file.
- Does the tilt-composition convention at lines 66–72 restrict both maps to be over k? For a semilinear second map S, the general formula pulls c_T back by S; the displayed formula suppresses that action. The absent Part I definition prevents settling which maps this convention admits. For example Frobenius sends a coefficient c in 𝔽₄ to c², which can differ from c.

## Verified sound

The complete README (39 numbered sections), all 39 plan targets, and all three source entries were read. There is no earlier review to reconcile and no maintainer note to adjudicate. No copied source passage, computational algorithm, sorry'd data, set_option, machine path, or second copy of this roadmap was found in the reviewed design. There are no supplier additions. General coefficients in §0.12, nonreduced curves in §0.11, and separably closed fields in the expansion statements are intentional generalizations, not “good primes” shortcuts. The unresolved comparison with Part I prevents certification of their geometric uses.

The following are computed tests, not claims that finite testing proves the theorems. Here dimensions are over k unless normalized explicitly. For the detection rows, “raw” is §11.2's raw count; rank = raw + padding − dim answers.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 0.11, two lattices | ℙ¹, O, S = {∞} | ker(k[t] ⊕ k[[u]] → k((u))) = k; cokernel = 0; (h⁰,h¹) = (1,0) | agrees | none |
| 0.11 | ℙ¹, O(−2∞) | kernel = 0; cokernel has basis u; (h⁰,h¹) = (0,1) | agrees | none |
| 0.11, nonreduced and excluded case | double line; then ℙ¹ with S empty and O(−2) | double-line kernel dimension 1, cokernel 0, χ = 1; excluded affine-complement test would give h¹ = 0 versus actual 1 | agrees with hypotheses | none |
| 0.12, monomial bases | R = 2, one variable modulo X⁴; nonmultiple X⁵ | basis over even powers has rank 2 and total dimension 4 = 2·2; length 5 is not divisible by base length 3 | tests exponent divisibility | none |
| 0.13, evaluation | elliptic curve, L = O(P), F = O | at t = 1 evaluation vanishes at P; at t = 2 it is onto with kernel L^{−2}; H¹(kernel⊗L²) has dimension 1, H¹(kernel⊗L³) dimension 0 | constant necessary | C01; supplier unresolved |
| 8.1, bands | singleton S, n = 2, w = 3 | basis 1,t,t²,xt^{−1},x,xt; dimension 6 = 2·3 | agrees | none |
| 8.1, truncation | w = 1 | π₁(t^{−1})π₁(t) = 0, whereas π₁(1) = 1 | multiplicativity needs order restriction | R08 |
| 8.1, inflation | characteristic 3 | β₃(1−t) = 1−t³ = (1−t)³; β₂(1−t) = 1−t² differs from (1−t)² | distinguishes substitution from Frobenius | none |
| 8.2, carry | R = 2, p = (1,1), f_p = t^{−1} | carry = 1; output xt^{−1} has horizontal order 0, input has −1 | agrees | none |
| 8.2, dimension | R = 2, n = w = 1; #S = 2 and 0 | actual dimensions (8,8) and (0,0), versus printed (4,4) in both cases | fails | R05 |
| 8.3–8.4, axes and meromorphic jets | Y and W marks | α_Y is t and 1−t respectively; α_Y+α_W = 1 and α_Yα_W = t(1−t); server replacement (m,f) → (m+1,ywf) leaves f/(yw)^m unchanged | agrees | geometric carriers unresolved |
| 8.5, principal law | rational curve, trivial neutral line; zero bundle | intersection dimension 1 and quotient dimension 0; zero bundle gives (0,0) | agrees with two-lattice computation | supplier unresolved |
| 9.1–9.2, tips and splittings | n = 1,w = 2,m = 1; trivial split | tip(t^{−1}) = 1, tip(t) = 0; A = B = 1 gives AB = 1, zero pair gives AB = 0 | separates plausible wrong maps | none |
| 9.5, word twists | n = 2 | n² factors each twisted by 6 give 24; (t−24)+24 = t; correction adds n³ = 8 | agrees | C02 |
| 9.5, growth | g = w = 1,h = 1,d = 4 | Y-only target dimension 4; all-mark target dimension 8; kernel dimension ≤ dim 𝔖_a(L) in either argument | sharpness assertion fails | R04 |
| 10.1, stage | k = 𝔽₂,C = k[ε]/ε²,q = 2,𝔞 = (ε) | 𝔞² = 0; F(a+bε) = a; F(ε) = 0, F(1) = 1 | agrees; characteristic-zero field cannot supply q = 0 | none |
| 10.2, graph direction | same C, singleton index, H₀ = C, other H_i = k, V_i = 0 | Γ = k, dimension 1 and codimension 1; replacing F by id gives Γ = C, dimension 2 and codimension 0 | detects distinguished Frobenius position | none |
| 10.3, Recovery | q = 2, σ empty; then singleton σ,v = 0,H = V = 0 | empty words: 0; families: 1; singleton test has pair and graph sums 0, but x_i = 1 violates conclusion 1 ∈ 0 | genuine condition; empty-family count fails | R06 |
| 10.4, empty vacuum | C = k,𝔞 = 0,q = 2,H = V = k,σ empty | Recovery true; span at n = 1 is k ⊆ 0, false | structure not vacuous | R06 |
| 10.5, normalization and defects | dual numbers, index size 2 | dim₁(C²) = 2/2 = 1; dim₂(C²) = 4/2 = 2; full pair/graph spans have defects 0; preceding singleton graph has defect 1 | agrees; denominator needs nonempty index | none |
| 11.1, bags and tails | q = 3, symbol weights 1 and 2 | bags are ∅,{1},{1,1},{2}, with rooms 3,2,1,1 | agrees | none |
| 12.1, compatibility hypothesis | k², F₁ = k(1,1), P = k(1,0), Q = k(0,1) | (P+F₁)∩(Q+F₁) has dimension 2; (P∩Q)+F₁ dimension 1 | excludes simultaneous-adaptation counterexample | none |
| 11.2,12.2,12.4, toy detection | C = k,q = 2,no symbols,one twist,one section,index singleton | vacuum: raw 10,padding 2,answers 1,rank 11; charged H = H⁺ = k,V = 0: raw 10,padding 1,answers 1,rank 10; tail 0,density 1; 1+0+1 = 2 and 10+1 = 11 | vacuum bound and score gap agree | none |
| 11.2,12.2–12.4, nonreduced detection | 𝔽₂[ε]/ε²,q = 2,one weight-one symbol ε,one twist 1,index singleton | U dimension 8,W dimension 16,two bags; tail dimensions 4 and 7,total 11; vacuum raw 133,padding 26,answers 14,rank 145; charged raw 127,padding 24,answers 13,rank 138 | 14+11+1 = 26; 13+11 = 24; 127+11 ≤ 133+11; 138+1 ≤ 145 | none |
| 13.1–13.2, symbols | q = 2; scalar error at A = 2K₀ and 2K₀−1 | symbol weight necessarily 1; 𝔞² = 0; floor(A/2)−K₀ equals 0 and −1 respectively | threshold calculation agrees | none |
| 13.2, gluing | T = 1 | source uses U = 3, then twists 2U,3U,4U = 6,9,12; printed rigidity range stops at 3 | insufficient route | R03 |
| 14.1–14.2, charges | q = 2,x = 1 | full-warp weighted sum 2−1−1 = 0; row sums 1,−1,−1; pair weighted sum 1−1 = 0 | conventions agree | supplier inequalities unresolved |
| 14.3, scale window | q = 2,n = 6,m = 0 | choose R = 2^{104}; 6^{40} ≤ R ≤ 6^{41}; n^{37} ≥ 1 | window is nonempty | full uniformity rests on unresolved suppliers |
| 15.1, push | identity with basis 1; nonflat quotient k[ε]/ε² → k | identity push has rank 1; quotient module has nonzero ε-annihilator and cannot be free of rank 1 | flatness is material | none |
| 15.2, letters | h = 2,l = 3,d = 4 | positions 4·2·3 = 24; low positions 4·(2·3/2) = 12 | agrees | none |
| 15.2, Frobenius | p = 2,e = 1,r = 1; perfect field and 𝔽̄₂(s) | perfect rank 4; imperfect rank 8 versus prescribed 4; number of admissible rank-four pushes 0, so every hit true | vacuous general definition | R02 |
| 15.3, quantifier order | fixed board,c,threshold n; varying level and family | κ = 2^n stays the same for every level and rank; at n = 6,κ = 64 | source order agrees | Part I level contract unresolved |
| 15.4, digit basis | R = 2,n = 1,only v_(0,0) = 1 and v_(1,0) = t | polynomial packing and jet tile both give 1 + xt²; digit basis has four elements 1,t,x,xt | agrees | none |
| 15.5, matching | R = 2,b = 0 | varying margin (0,0,0,1) versus constant (0,0,0,0); value-1 frequencies 1/4 versus 0 | fails | R07 |
| 15.6, scale error | R ≥ n^{40},n ≥ 1 | R·n^{26} ≤ R² since n^{26} ≤ n^{40} ≤ R | dimension estimate compatible | none |
| 15.7, low letter | h = w = 1,a = b′ = 0 | ω_Y = t^{−1},π₁(ω_Y) = 0,defined; order = −1 | domain assertion fails | R08 |
| 15.7, framed read-out | h = 1,w = 2,l = 3 | Θ_Y = T(i,0,1)+tT(i,0,2),Θ_W = 1; error order l−h = 2 is killed at width 2 | theorem's truncation step agrees | none |
| 15.8, contradiction | n = 1; Frobenius exponent e_G = e | interior nonzero weights ±1 lie within claimed bound 2^1 = 2; shifted exponent e_G+1−e = 1 | no off-by-one defect | depends on preceding geometric interfaces |
| 15.9–15.10, common scale | n = 6,c = 0,parameters below 6 | K = 82; 6n²+n³ = 432 ≤ n⁴ = 1296; R² ≤ n^{82} | numerical allowances agree | none |

For the nonreduced detection computation, the vacuum is H = V = H⁺ = k·1 with v = 1; in the charged family all H = H⁺ = k·1 and V = 0. Counting the cross, pair and full constraints gives raw counts 96+14+7 = 117 plus the full W term 16, hence 133 for the vacuum, and 90+14+7+16 = 127 for the charged family. The answer-space dimensions are obtained by solving the corresponding linear constraints over 𝔽₂. This tests nilpotents and the nonempty symbol set, beyond the field example.

The 15 seeded source targets were checked against the pinned source text. There are no locators marked unverified by the author. OAI26lib has declaration locators, not printed theorem/page numbers; the source commit is 25d68c071b4859f800ddbe07a3d51f37830104d2. The table distinguishes a source statement from the extra mathematics needed to generalize it.

| sampled target | source opened at its locator | outcome |
|---|---|---|
| 0.11 | LaurentJets/Principal.lean, PartsSystem; StacksDualizing Lemmas 0A6R, 0AM0, 0956 | PartsSystem only supplies the panel form, as the README explicitly says. The Stacks lemmas support the extended Čech and completion steps for the general argument; no finite-generation assumption on E is needed. |
| 0.13 | CoherentSheaves/BoundFactor.lean, regular_factor_eval, bound_factor; BoundEval.lean, regular_eval; BoundTensor.lean | Source supports evaluation and factoring with uniform constants. Direct evaluation locator is C01; the source's polarization and regularity infrastructure must be resolved through Part I. |
| 8.1 | LaurentJets/Core.lean, Bounds.lean, Inflate.lean, Band.lean | Coefficient bounds, truncation and the dimension formula agree; truncation is total. Inflation as substitution is distinguished from coefficient Frobenius. |
| 8.2 | LaurentJets/Tile.lean, tile_apply, tile_mul, vert_tile, X_tile, hor_tile, paint_tile | Carry, vertical order and truncation identities agree. The dimension Check omits #S (R05). The roadmap's nonzero scalar rescaling is an additional algebraic conjugation, not part of the unscaled source definition. |
| 8.4 | LaurentJets/Mer.lean, MerAlgebra.lean, MerTensor.lean, MerTilt.lean, AtMark.lean, MatrixMark.lean | Server independence, products, functoriality and the marked-point operations have matching source forms. Source geometry assumes algebraic closure; the proposed separably closed extension depends on the local expansion argument and unresolved Part I carriers. |
| 9.5 | BoundedGerbeExponent/Row.lean and Veil.lean | Word and correction twists agree. Veil carries the scalar-space and growth statements (C02); the stronger sharpness assertion is not a source claim (R04). |
| 10.1 | FrobeniusGraphDetection/Spec.lean, Stage, Stage.fil | q ≥ 2, prime-power characteristic, nilpotent ideal, k-linear F killing the ideal, finite twists and positive symbol weights agree. “Any field” permits a stage only when these hypotheses can be supplied. |
| 10.2 | FrobeniusGraphDetection/Spec.lean, pairSpan, pairRel, Stage.graph, Stage.graphSpan, Stage.graphRel | Pair products are plain; only graph position 0 uses F. No perfectness of k is assumed here. |
| 10.5 | FrobeniusGraphDetection/Spec.lean, Stage.branchDim, pairDefect, Stage.graphDefect, Better | Quotient dimensions, powers of index cardinality and all four domination directions agree. Nonempty indices are used in the gap applications. |
| 12.2 | FrobeniusGraphDetection/VacBasis.lean, VacCode.lean, VacTop.lean, VacPropagate.lean, VacBase.lean | The adapted basis, kept/anchor count, leading-term moves and Hidden.zero support the stated inequality. The empty-σ commentary is R06. |
| 13.2 | ThickenedCross/SymbolExists.lean, symbols_of_scalar; SymbolBasis.lean, WeightedBasis, exists_weighted_reps; ScalarSystem.lean, approximate; EvaluationRecovery/Eval.lean and Results.lean, RecoveryLaw; Readers, Two, Last, Koszul, Links, Independent, GraphRelations | Symbol construction and the reader/recovery route are present. The gluing synopsis drops the source's higher rigidity twists (R03). The source is algebraically closed; the geometric extension cannot be fully certified without Part I. |
| 15.2 | JetCompression/Frame.lean, Letters, transition, Frame, Transition, Framed; JetCompression/Spec.lean, HitsCarrier, Compressed | Letter indexing, vanishing, framing and simultaneous repertoire quantifiers agree. The restricted Frobenius rank is vacuous over an imperfect field (R02). Calmness is an intentional additional restriction. |
| 15.4 | BoundedGerbeExponent/DigitBasis.lean, digit_basis | Source gives a basis along the tilt whose expansion is the tile, under the over-k and positive-thickness hypotheses. The roadmap adds the scalar c_U consistently to its algebraic packing formula. |
| 15.7 | BoundedGerbeExponent/Letters.lean, transMatrix, readEntry_hor | The affine read-out is total; nonnegative order is proved using vanishing. The source supports the theorem's role of l ≥ w+h, not the domain claim in the Check (R08). |
| 15.8 | BoundedGerbeExponent/Block.lean, blockade | Fit, round gap, corrected rows, affine reading and lightness are distinct inputs. The conclusion is relief within 2^n; the interior-weight contradiction and exponent shift match the route. |

StacksDualizing was read at Lemma 9.1/tag 0A6R (printed page 14), Lemma 9.7/tag 0AM0 and Lemma 10.3/tag 0956 (printed pages 18–19 for the latter). Tags, rather than PDF positions, identify these results. The first is the extended Čech description, the second the flat torsion comparison, and the third the Noetherian derived-torsion comparison. The hypotheses used in §0.11 fit them. OAI26TCD Theorem 5.1 (printed page 25) and Corollary 7.2 (printed page 38) were also read: they concern the manuscript's rank fractions and polynomial-scale contradiction, not the identical objects or theorem statements of this roadmap. This supports retaining the explicit distinction in Scope and ownership.

The following pinned declarations were opened by object, not just searched by proposed names. These are existing inputs, not new targets. Paths in this table are paths within the two pinned library repositories.

| pinned file and line | declaration | verified content and boundary |
|---|---|---|
| Mathlib/RingTheory/PowerSeries/Basic.lean:56 | PowerSeries | one-variable multivariate power series; no field or finiteness hypothesis built into the carrier |
| Mathlib/RingTheory/LaurentSeries.lean:100 | LaurentSeries | integer-indexed Hahn series; the field structure is additional, not part of the carrier |
| Mathlib/Algebra/Polynomial/Expand.lean:42 | Polynomial.expand | substitution X ↦ X^p, not Frobenius on coefficients |
| Mathlib/RingTheory/PowerSeries/Expand.lean:33,118 | PowerSeries.expand, PowerSeries.order_expand | positive expansion factor; order multiplied by that factor |
| Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean:102 | PiTensorProduct | native tensor product carrier |
| Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean:36 | Module.Basis.piTensorProduct | basis of pure tensors from the factor bases |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53,173 | Submodule.finrank_sup_add_finrank_inf_eq; LinearMap.finrank_range_add_finrank_ker | finite-dimensional dimension identities; not the filtered adaptation theorem of §12.1 |
| Mathlib/Combinatorics/Hall/Basic.lean:116 | Finset.all_card_le_biUnion_card_iff_exists_injective | finite Hall condition and injective choice |
| Mathlib/RingTheory/LocalRing/Module.lean:300 | Module.free_of_flat_of_isLocalRing | finite flat modules over local rings are free; Noetherianity is not required |
| TauCeti/RingTheory/Polynomial/ExpandBasis.lean:90,98 | TauCeti.Polynomial.expandBasis | polynomial monomial basis for a positive expansion factor; not the whole multivariable/truncated/Laurent extension |
| TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252 | AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine | positive-degree affine cohomology vanishing for the quasi-coherent module in scope |
| TauCeti/RingTheory/Henselian/Strict.lean:99 | TauCeti.IsStrictlyHenselianLocalRing | Henselian local ring with separably closed residue field; does not assert that the residue field is perfect |

For the native carriers, the defining expressions at the pin are `PowerSeries R := MvPowerSeries Unit R` and `LaurentSeries R := R⟦ℤ⟧`; the latter requires `[Zero R]`. The strictly Henselian class extends `HenselianLocalRing S` and carries `IsSepClosed (IsLocalRing.ResidueField S)`, with no perfectness field. These distinctions matter to the field generality of the expansion argument.

The library pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Searches for Laurent-jet bands, vacuum structures, graph detection and regular factorization did not uncover a second implementation of these new objects. Existing polynomial expansion and ordinary tensor/dimension results are already cited rather than owned again. The generic local-cohomology machinery belongs to SchemeAndStackFoundations; its §§2.6–2.7 state the inputs, not this exact completed-local-module sequence. FunctionFieldArithmetic's curve/Riemann–Roch scope does not duplicate the general nonreduced statement.

For supplier resolution, the read copies were `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main, `packages/RankTestsAndBlockApproximation/design/README.md`, and `packages/PlanarPricesInPositiveCharacteristic/design/README.md`. The latter two are genuine board designs available for this review. Their relevant locators are: RankTests §§1.1 at line 36, 1.3 at 78, 1.7 at 156, 4.1 at 354, 6.2 at 563, 8.1 at 709, 8.2 at 722 and 8.7 at 849; PlanarPrices §6.4 at 478; SchemeAndStackFoundations §§0.29 at 2458, 2.6 at 4913 and 2.7 at 4989. “Missing” below means that the exact Part I section is not provided, not that its target package is absent.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §2.6 | main | yes | Quasi-coherent vanishing and coherent finiteness. |
| 0.11 | SchemeAndStackFoundations §2.7 | main | yes | Supports, localization, excision and local cohomology. |
| 0.12 | SchemeAndStackFoundations §0.29 | main | yes | Scheme Frobenius; background, not the monomial-basis target. |
| 0.13 | RankGapsOnThickCrosses §0.4 | missing | unverifiable | R01: only the target specification is available. |
| 8.1 | RankGapsOnThickCrosses §1.1 | missing | unverifiable | R01: only the target specification is available. |
| 8.3 | RankGapsOnThickCrosses §1.2 | missing | unverifiable | R01: only the target specification is available. |
| 8.3 | RankGapsOnThickCrosses §1.3 | missing | unverifiable | R01: only the target specification is available. |
| 8.3 | RankGapsOnThickCrosses §2.1 | missing | unverifiable | R01: only the target specification is available. |
| 8.4 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 8.5 | SchemeAndStackFoundations §2.6 | main | yes | Quasi-coherent vanishing and coherent finiteness. |
| 8.5 | RankGapsOnThickCrosses §1.2 | missing | unverifiable | R01: only the target specification is available. |
| 8.5 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 9.1 | RankGapsOnThickCrosses §2.9 | missing | unverifiable | R01: only the target specification is available. |
| 9.1 | RankTestsAndBlockApproximation §8.1 | board design | yes | Slots, tests, outputs and normalized scores. |
| 9.3 | SchemeAndStackFoundations §2.6 | main | yes | Quasi-coherent vanishing and coherent finiteness. |
| 9.3 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 9.3 | RankGapsOnThickCrosses §2.6 | missing | unverifiable | R01: only the target specification is available. |
| 9.3 | RankGapsOnThickCrosses §6.3 | missing | unverifiable | R01: only the target specification is available. |
| 9.3 | RankGapsOnThickCrosses §7.1 | missing | unverifiable | R01: only the target specification is available. |
| 9.5 | RankGapsOnThickCrosses §0.6 | missing | unverifiable | R01: only the target specification is available. |
| 9.5 | RankGapsOnThickCrosses §6.4 | missing | unverifiable | R01: only the target specification is available. |
| 9.5 | RankTestsAndBlockApproximation §8.2 | board design | yes | Vaults, correction, affine reading and working detectors. |
| 10.1 | RankTestsAndBlockApproximation §8.1 | board design | yes | Slots, tests, outputs and normalized scores. |
| 11.2 | RankTestsAndBlockApproximation §8.1 | board design | yes | Slots, tests, outputs and normalized scores. |
| 12.4 | RankTestsAndBlockApproximation §8.1 | board design | yes | Slots, tests, outputs and normalized scores. |
| 13.1 | RankGapsOnThickCrosses §1.3 | missing | unverifiable | R01: only the target specification is available. |
| 13.2 | RankGapsOnThickCrosses §0.6 | missing | unverifiable | R01: only the target specification is available. |
| 13.2 | RankGapsOnThickCrosses §1.3 | missing | unverifiable | R01: only the target specification is available. |
| 13.2 | RankGapsOnThickCrosses §6.3 | missing | unverifiable | R01: only the target specification is available. |
| 14.1 | RankGapsOnThickCrosses §2.9 | missing | unverifiable | R01: only the target specification is available. |
| 14.1 | RankGapsOnThickCrosses §6.3 | missing | unverifiable | R01: only the target specification is available. |
| 14.1 | RankGapsOnThickCrosses §7.1 | missing | unverifiable | R01: only the target specification is available. |
| 14.2 | RankGapsOnThickCrosses §0.8 | missing | unverifiable | R01: only the target specification is available. |
| 14.2 | RankGapsOnThickCrosses §1.3 | missing | unverifiable | R01: only the target specification is available. |
| 14.2 | RankGapsOnThickCrosses §2.8 | missing | unverifiable | R01: only the target specification is available. |
| 14.2 | RankGapsOnThickCrosses §6.4 | missing | unverifiable | R01: only the target specification is available. |
| 14.2 | RankTestsAndBlockApproximation §8.1 | board design | yes | Slots, tests, outputs and normalized scores. |
| 14.3 | RankGapsOnThickCrosses §0.2 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §2.8 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §3.1 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §3.3 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §4.2 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §5.2 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §6.2 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §6.3 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §6.4 | missing | unverifiable | R01: only the target specification is available. |
| 14.3 | RankGapsOnThickCrosses §7.2 | missing | unverifiable | R01: only the target specification is available. |
| 15.1 | RankGapsOnThickCrosses §0.2 | missing | unverifiable | R01: only the target specification is available. |
| 15.1 | RankGapsOnThickCrosses §2.1 | missing | unverifiable | R01: only the target specification is available. |
| 15.1 | RankGapsOnThickCrosses §2.2 | missing | unverifiable | R01: only the target specification is available. |
| 15.1 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 15.1 | RankGapsOnThickCrosses §2.5 | missing | unverifiable | R01: only the target specification is available. |
| 15.2 | RankGapsOnThickCrosses §1.2 | missing | unverifiable | R01: only the target specification is available. |
| 15.2 | RankGapsOnThickCrosses §1.4 | missing | unverifiable | R01: only the target specification is available. |
| 15.2 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 15.2 | RankGapsOnThickCrosses §2.8 | missing | unverifiable | R01: only the target specification is available. |
| 15.2 | RankTestsAndBlockApproximation §1.1 | board design | yes | Tuples and repertoires. |
| 15.2 | RankTestsAndBlockApproximation §1.3 | board design | yes | Approximation with its error parameter. |
| 15.3 | RankGapsOnThickCrosses §2.8 | missing | unverifiable | R01: only the target specification is available. |
| 15.3 | RankTestsAndBlockApproximation §4.1 | board design | yes | Euc is existence of the planar price system. |
| 15.3 | RankTestsAndBlockApproximation §6.2 | board design | yes | Part (a): infinite field and Euc imply recipe exclusion. |
| 15.3 | RankTestsAndBlockApproximation §8.7 | board design | yes | Part (b): recipe exclusion over algebraic closure; uniform n beyond n₀. |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | board design | yes | Part (c): Euclidean-wire price system over every field. |
| 15.4 | RankGapsOnThickCrosses §1.3 | missing | unverifiable | R01: only the target specification is available. |
| 15.6 | RankTestsAndBlockApproximation §8.2 | board design | yes | Vaults, correction, affine reading and working detectors. |
| 15.7 | RankGapsOnThickCrosses §2.3 | missing | unverifiable | R01: only the target specification is available. |
| 15.7 | RankTestsAndBlockApproximation §8.2 | board design | yes | Vaults, correction, affine reading and working detectors. |
| 15.8 | RankTestsAndBlockApproximation §1.7 | board design | yes | One repertoire and automorphism for every z. |
| 15.8 | RankTestsAndBlockApproximation §8.2 | board design | yes | Vaults, correction, affine reading and working detectors. |
| 15.9 | RankGapsOnThickCrosses §2.8 | missing | unverifiable | R01: only the target specification is available. |
| 15.9 | RankTestsAndBlockApproximation §1.7 | board design | yes | One repertoire and automorphism for every z. |

There are 71 individual external-section citations in the Needs table. Additional prose citations were checked as follows: SchemeAndStackFoundations §3.3, line 6861, is curve degree, Riemann–Roch and duality background, not a second owner of §0.11; PlanarPricesInPositiveCharacteristic §2.2, line 139, states its residue inputs; ArithmeticTensorPricesPartII §8.1, line 683, at open pull request #6991 states the corresponding dyadic inputs. Those last two citations describe the planar supplier’s provenance, not an alternative unresolved route in this roadmap. Part I conventions and the clause-level subreferences in the supplier list remain covered by R01.

The dependency-order command completed with this output:

```text
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

The section command completed with this output:

```text
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:603: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:808: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:857: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1083: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1269: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1495: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1663: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1664: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1704: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1800: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1836: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1883: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1883: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1916: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was emitted. Every numbered section has a Needs line; the internal references and the layer dependency paragraphs were read, including the forward edges §15.3 → §§15.9–15.10. Those edges do not return to §15.3. The order command's success does not resolve R01: an unavailable supplier contract is a separate defect from an upward edge. The 17 section diagnostics are addressed under Not verifiable below.

Ownership was checked against main and the available open heads by object. The three closest-roadmap lists collectively name ArithmeticTensorPricesPartII (open #6991), LocalGainOfThetaChains (main and open #3027), and GaussianModelsFromPlanarPricesPartII (open #7258). Their scope sections were read: `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, line 962, owns tensor prices and their existence; `TauCetiRoadmap/GaussianModelsFromPlanarPricesPartII/README.md`, line 833, owns Gaussian realizations and price defects; `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/README.md` owns theta-chain/unitary local-gain constructions. None owns these Laurent-jet bands, vacuum/recovery structures or the gerbe-exponent theorem. Planar prices remain owned upstream and imported through PlanarPricesInPositiveCharacteristic. No conflicting modification of this folder, dropped cited id, or second copy of this roadmap was found at the compared heads. The Part I target's ownership boundary agrees that jets, detection and bounded exponent belong to Part II, but does not supply the missing sections.

Overlap check: read ArithmeticTensorPricesPartII, GaussianModelsFromPlanarPricesPartII, LocalGainOfThetaChains (main and open head); planar tensor-price existence is owned by ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic and only consumed here; no shared ownership of jets, recovery, detection or bounded exponent found.

The README's five headline theorems are §0.11 (two lattices), §8.5 (principal law), §12.4 (detection), §14.3 (uniform score gap) and §15.3 (bounded exponent). Its additional proposed algebraic acceptance statements are §§0.12, 8.2 and 11.2. There is no Suggested.lean at this design stage, so there are no sorried theorems on which to run a one-tactic padding probe, no declaration binder types to compare, and no imports to elaborate. No missing-file finding is raised. The plan must not treat a replacement algebraic theorem as a substitute for one of the geometric headlines: the eventual module docstring must identify each genuinely unstatable headline and its missing carrier. The blanket omission rationale needs the specific clarification about §0.11 asked above.

Downstream use: detection law, 7 clauses: finite-dimensional commutative k-algebra and prime-power stage → §10.1; slots and normalized scores → RankTestsAndBlockApproximation §8.1; a test depending only on the stage → §11.2; vacuum and density → §10.4; charged family → §10.4; domination → §10.5; score difference at least ρ^{q+1} → §§12.1–12.4. These providers are available, and both field and square-zero numerical instances appear above.

Downstream use: uniform score gap, 6 clauses: algebraically closed prime-characteristic board → Part I §1.3, unresolved (R01); one test and δ before n → §14.3 and OAI26lib MasterGap; tilt scale n^{40} ≤ R ≤ n^{41} → §14.3; Frobenius pushes and n²-letter rows → §14.2; zero-weight correction → Part I §6.4, unresolved (R01), and §9.5; bad-weight comparison against the vacuum → §§14.1–14.2 plus Part I §§6.2–6.3 and 7.2, unresolved (R01). The recovery input needs R03. The quantifier order matches the source; the unavailable provider statements prevent full downstream certification.

Downstream use: bounded exponent, 6 clauses: every algebraically closed prime-characteristic board → §15.3 with Part I §1.3 unresolved (R01); each compression degree c → §15.2; all levels, positive ranks and admissible families → §15.2 with Part I §2.8 unresolved (R01); one bound independent of those choices → §15.3, using RankTestsAndBlockApproximation §8.7(b); a nonzero x with |x| ≤ κ and not bad → §§15.8–15.9 with Part I badness unresolved (R01); κ = 2^n and existence of a suitable n → §§15.3, 15.10, RankTestsAndBlockApproximation §§4.1, 6.2(a), 8.7(b), and PlanarPricesInPositiveCharacteristic §6.4(c). The perfect-field specialization avoids R02's counterexample, but the general compression interface still needs repair.

Source independence: 20 target passages compared with OAI26lib and StacksDualizing (the 15 sampled targets and five additional passages in §§0.12, 8.5, 10.3, 12.4 and 15.3), plus the scope comparison against OAI26TCD. No reproduced prose or source tables were found. OAI26lib has the largest share: 39 of 39 target Locator blocks, with three additional Stacks tags in the §0.11 route. Its module organization and the manuscript's contents were compared: the latter's §§2–7 do not correspond to this roadmap's layers. The former supplies mathematical definitions, but the dependencies force the jet → meromorphic → principal → slot chain, stage → constraints → detection chain, and recovery → geometric gap → exponent chain. No unforced source-chapter sequence was identified.

Research link: The source is OpenAI's 2026 formal development of a route to the Tate conjecture for divisors, using Frobenius, twisted bundles, cohomology and tensor-rank tests. OAI26lib MasterGap and boundedExponent carry the headline interfaces; OAI26TCD Theorem 5.1 and Corollary 7.2 give the related manuscript route. The README correctly distinguishes those formulations.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection's rank-gap and bounded-exponent development. The subject is algebraic geometry and finite-dimensional linear algebra. The source modules carry the central notions, the manuscript connects them to the Tate conjecture, and the lowest inputs meet pinned series, tensor-product and cohomology APIs. Ordinary local cohomology supports the general §0.11 extension.

## Not verifiable

- Exact Part I hypotheses and section contracts: its target is available, but its numbered design is not. All affected citations are marked explicitly in the supplier table. In particular this prevents certifying the claimed separably closed geometric extension, uniform reservoir estimates, level properties and comparison inequalities.
- Elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run. There is no Suggested.lean in the design under review; padding probes and #check binder inspection therefore have no declarations to inspect.
- The 15 seeded source locations were readable. No additional source request is outstanding. Source modules were read as mathematical text, not downloaded and executed or independently rebuilt. The sample verification does not certify every theorem in the external formalization or every proof imported by it.
- The OAI26TCD comparison's Theorem 5.1 and Corollary 7.2 were checked at their printed pages. The remaining manuscript comparison pointers were located, but are not independently certified theorem-by-theorem here; they are not sources for a roadmap target.
- The intended future consumers TwistedBundlesAndHermitianPencilsPartIV and PartV are named by the Part I target, but their downstream specifications were not available in the supplied design files. The downstream-use checks above therefore test the statements of this README, rather than asserting agreement with an unread consumer.
- Personal-provenance comparison: the review brief does not identify the pull-request author's name. The cited primary authorship is OpenAI, and the source-specific scope decision applies; no identity match is asserted.

Automatic checks set aside as false positives: all 17 UNRESOLVED lines printed by the section command, for RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic. The supplied board designs contain exactly the cited sections and contracts, with file/line evidence and use-by-use resolution above. No Part I diagnostic is being set aside; its missing specification is R01.

## Source issues

- none

## For the human reviewers

- The manifest labels openai/math Apache-2.0; this review read its mathematical files, not the repository licence. No adapted Lean declarations are submitted at this design stage. Any later code reuse needs the applicable licence checked.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "1d45c6dfc1c017ab77d23c6600a1fbfaad05f84d", "job": "REV-DESIGN-RankGapsOnThickCrossesPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
