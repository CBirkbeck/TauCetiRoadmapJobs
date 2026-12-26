<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8090410885 -->
Red team round 1 pass a (claude) of 3d808ba

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (8 of OAI26TSF at its locators, 6 docstrings and structures of OAI26lib), none shared beyond a run of four words; largest share OAI26lib, 30 of 39 locator lines; contents compared with the file list of OAI26lib: each section corresponds to one to three of its files, in the order the *Needs:* lines force, and the division into sections is the filed text's (reported to the human reviewers).

**Research link:** The cube obstruction and the one-bit step are the finite design behind Theorem 12.9 (obstruction to mixing) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint, not refereed), whose formal assemblies reach finiteness of Ш and rank statements for elliptic curves; rests on the README Summary and OAI26TSF §12.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for the OpenAI collection, whose files FW/Stencil, Geo/Pitch, Geo/Assign and Geo/Lanes carry the four headlines (opened); field test passed (finite combinatorics, real inequalities, lattices); no refereed source states a headline; the sources' author matches no author of the pull request.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed bounds on the capacities, w ≤ full_i ≤ spec for every hue and full_i ≤ marker off fog, are not carried, although two routes use them

   The filed text, in its section 2 on hues and shapes (board issue 41706), states after the four capacities: "so w ≤ full ≤ spec and full ≤ marker off fog". The README gives the four capacities in the Conventions item on hues (line 38) and in 1.2 (line 149), and states neither inequality anywhere. They are not decoration. 1.2(a) concludes k ≤ spec (line 155), which needs full_i ≤ spec; the route of 1.5(c) takes "k ≤ marker" for a move along a non-fog hue (line 243), which needs full_i ≤ marker off fog; the natural-number subtraction in bits (1.2) and the embedding of boards in counts ≤ spec (5.24, line 827) use the other two. A reader who looks for the input of those steps finds nothing to cite. The inequalities are true: w = n^100 ≤ 47·n^100 ≤ n^120 ≤ n^140 for n ≥ 2^40, since 47 ≤ n^20. The library has them as Stage.full_lo, Stage.full_hi and Stage.full_mark (OAI26lib Geo/Shape.lean, opened), and the Locators line of 1.2 does not name these either.

   Smallest repair: in 1.2, after the definition of a shape, add the sentence "For every hue i, w ≤ full_i ≤ spec, and full_i ≤ marker if i is not fog (47 ≤ n^20)", and add full_lo, full_hi and full_mark to the Locators line of 1.2. Nothing else changes.

**Summary.** One finding (P2), a departure from the filed text: a sentence of the filed section on hues is not carried, and two routes use it. No stated result was found false: every theorem of `Suggested.lean` and every numbered statement of Layers 0–5 was recomputed (tables below). Three small corrections and one format note, none blocking.

## C01 — Two definitions of `Suggested.lean` serve no stated theorem

`RegisterTurn.extraSize` and `OneBitRise.extraDepth` (lines 353–356 and 366–368) are used only by each other: neither `OneBitRise.assign_tail_injective` nor `OneBitRise.ncard_tails_le` mentions the depths, directly or through `regAt`, `assignTile` or `tailOf` (the register recursion uses `mainWidth`, `modeAt`, `regPair`, `digitOf` and `sendOf` only). The file is the acceptance test and keeps only the definitions its statements need.

Delete the two definitions from `Suggested.lean` and their two names from the "Lean:" line of 3.16 (line 588). The README keeps the schedule of depths and the capacity bound of 3.16(a) as they are.

## C02 — The Scope paragraph describes Theorem 12.9 of the manuscript as a statement about exact lengths in ℚ-linear abelian categories; only Lemma 12.12 is

The last paragraph of "Scope and ownership" (line 951) says of OAI26TSF Theorem 12.9 and Lemma 12.12 together that "they are statements the manuscript makes about exact lengths in ℚ-linear abelian categories". That describes Lemma 12.12 (OAI26TSF line 16908, p. 340: a rational-linear abelian category with a faithful length). Theorem 12.9 (OAI26TSF lines 16847–16880, pp. 338–339) is of another kind: a standard rule producing internal boxes, a mass unit and primitive stacks, with actual ranks equal to volumes up to a negligible error, and the conclusion that some graph and primitive violate the graph inequality. A reader comparing 2.12 with the manuscript is sent to the wrong kind of statement.

Say it of the lemma alone, for instance: "Lemma 12.12 is a statement about exact lengths in ℚ-linear abelian categories, and Theorem 12.9, which the manuscript derives from it, is a statement about its internal boxes and stacks; 2.12 is the collection's statement on the same subject."

## C03 — Section numbers of SimultaneousArithmeticRealization are given for a text a reader cannot open

0.28 (line 74) and the Scope paragraph (line 938) say that 0.28 belongs with "SimultaneousArithmeticRealization §§1.1(a) and 1.3, which state them for that family". That roadmap is not on main, not in an open pull request and not in the merge order; on the board it has a target and two design reviews asking for changes, and no accepted design, so no text carries these two section numbers today. (The Conventions item on homonyms, line 49, also says a stage here is not a stage of that roadmap.)

Name the subject without the numbers ("belongs with the environments and the logarithmic comparison of SimultaneousArithmeticRealization, a roadmap planned for that family"), or keep the numbers once a text with them exists.

## N01 — The docstring of `GlyphTriple.IsOrthogonal` reads oddly

"agree at an even number of coordinates other than three" (line 255): three is not even. "agree at no coordinate or at exactly two" says what the definition says.

## Adversarial pass: the stated theorems

`Suggested.lean` has no `variable` and no `include`; every binder is in the declaration's own signature, and each was read against its README statement (no Lean was run in this pass).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.29, `packing_by_relative_rank` | n = 0; n = 1; three lines of K², Y = 0, D = K²; chain ⊥ < a < b valued (0,0), (0,1), (1,0) in ℤ × ℤ lex; e < 0 | n = 0: 0 ≤ v(D) − v(⊥) by (V2); n = 1: r ≤ rel(X, Y) ≤ v(X) − v(⊥); lines: 3 − 3·1 = 0 ≤ 2 and 3·(1 − 3) = −6 ≤ 2, without the e-term 3 ≤ 2 false; chain: rel(b, a) = (1, −1) ≤ (1, 0); n = 1, e = −1, r = v(D) − v(⊥): second form r + 1 ≤ r false, so `he` is needed for it. Route rederived from (V1), (V2) alone: rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) and the triangle inequality hold without modularity | true as typed | none |
| 1.3(d), `CountShape.IsMove.dial_reciprocity` | symbolic with u = P(e) − 1, v = B(e) − 1, Q = q(s_i), q = q(k); the witness 21/10, 19/10, 3/2, 5/4; k = 0; k > 0 with the erase that changes nothing | (u + Qq)(v + 1/Q) − q(u + Q)(v + 1/(Qq)) = (q − 1)(1 − uv); witness 0.25·0.01 = 1/400, without q(k): 4.660833 − 3.726667 = 1121/1200; k = 0: t = s (structure with equal counts), both sides 0; k > 0 forces s_i < full_i, so another non-fog hue is full and `eraseAt` sets the count to 0 | true as typed | none |
| 1.5(a), `CountShape.IsMove.price_ratio_eq` | k = 0; signs at N = 2^40 | 1 − tax = P(s)/P(t), 1 − toll = q(k)P(s)B(t)/(P(t)B(s)), q(k)^d = 2^k, lanes(t) = 2^k·lanes(s) (bits ≥ 0 by a full non-fog hue); P, B ∈ [3/2, 5/2] from \|P − 2\| ≤ 8·log 2·N^(−60) + log 2·N^(−100); defect ≥ 0 from defect(t) = defect(e) + y(k)(P(e) − 2) + x(k)(2 − B(e)) and defect − pair − N^(−186) bounded by N^(−187) on fog-free shapes | true as typed | none |
| 1.6(c), `CountShape.fog_drop` | terminal counts; n_mark = 0; n_red = n_blue = 0, n_mark = marker | d·path(spec)·pair/4 = ((log 2)³/2)(N^(−40) + (n_red + n_blue − w)n_mark·N^(−260)) = signal·count; count 48, 1, 0 (1 with truncated subtraction: the Lean computes in ℝ); error N^(−58) + N^(200−245) ≤ N^(−44) for the fog move and N^(−57) for price(e)/unit | true as typed | none |
| 3.17(c), `OneBitRise.assign_tail_injective` | each turn for the injectivity of pair; K = 7, T = 9, width 4 with floor and with ceiling | take (2g + a mod 2, ⌊a/2⌋), keep (g, a), emit (⌊g/2⌋, 2a + g mod 2) each determine (a, g); tickets with one stamp lie in an interval of length rate·W ≤ ⌈rate·W⌉ and agree mod ⌈rate·W⌉; floor: tickets 0 and 3 share stamp 0 and digit 0 (the Check); T ≥ 1 since target ≥ (10/11)K, so no junk in `rateOf` or `yCount - 1`. The argument uses only state < width, which holds for every a, so `ha` and `hb` restrict to the README's Pass and are not needed for truth | true as typed | none |
| 3.17(c), `OneBitRise.ncard_tails_le` | both regimes of the rate | rate ≥ 1: capacity(i + 1) ≤ (buckets + 1)·depth ≤ (t/u)·capacity(i); rate ≤ 1: ≤ buckets·(depth + 1) ≤ g·capacity(i) + 4A, g ≤ min(1, t/u); bypass·(t/u)^d ≤ 2·10^5·2^(bit − cat) ≤ s^90000·I; A·s^90000·I + 4dA ≤ s^80000·I since I ≥ s^(−100000); the set is inside a finite box, so `ncard` is its size | true as typed | none |
| 5.26(d), (e), `TapeMedium.card_lanes` | blank; one step with i still pending; one step that fills i | blank: no pending hue, #Lanes = #Tape = lanes(blank); x ↦ (wipe(a, x), read(a, x)) is a bijection Lanes(s) ≅ pool × [0, m) by the six fields (inverse (y, k) ↦ write(a, k, y)); the pool of s serves t with m doubled, also when i becomes full (m = rank, `read_lt`); every board pushes up to blank, whose glyphs are all default; the tape space of 5.25 has 2^(4cat + 48w + marker − w + spec) = lanes(blank) points, so the structure is inhabited | true as typed | none |

## Adversarial pass: the definitions of `Suggested.lean`

| declarations | README | compared | result |
| --- | --- | --- | --- |
| `MixingStage`, `.realN`, `.bigA`, `.dim`, `.wUnit`, `.markCap`, `.fogCap`, `.catWidth`, `.sEnv` | 1.1 | fields 2^40 ≤ n, n = 2^k, (n^500)^10000 ≤ L ≤ e^n, 1 ≤ half ≤ L; exponents 500, 200, 100, 120, 140, 90; s = exp(−N^40); same as OAI26lib Geo/Stage.lean | agrees |
| `MixingHue`, `MixingStage.capacity`, `CountShape`, `.bitCount`, `.IsMove`, `.eraseAt` | 1.2 | capacities w, 47w, marker, spec; zero count is no shape; erase_red at base returns base | agrees |
| `MixingStage.chipLen`, `.pathLen`, `.qFactor`, `.xRise`, `.yFall`, `.xOffset`, `.biasTerm`, `.yOffset`, `CountShape.dialP`, `.dialB`, `.defectOf` | 1.3 | q(d) = 2, x(d) = 1, y(d) = 1/2; ox = path(w) − 20·path(cat); bias with 1/N^186; signs of P and B | agrees |
| `CountShape.laneCount`, `.priceOf`, `.tollOf`, `.taxOf` | 1.5 | exponents d and d + 8; toll over P(t)·B(s); tax q(s_i)x(k)/P(t) | agrees |
| `MixingStage.clearShape`, `.unitPrice`, `.signalLevel`, `CountShape.countRatio` | 1.6 | clear: fog 0, others full; signal (log 2)³/(2N^40); count in ℝ | agrees |
| `GlyphTriple`, `.agreement`, `.IsOrthogonal`, `HueCompat`, `GlyphBoard` | 2.8 | 3375, 675, 45, 1 glyphs at cross 0, 1, 2, 3; all 16 hue pairs of Compat by cases; default (0, 0, 0) | agrees (N01) |
| `MixingStage.laneWidth`, `OneBitRise`, `.bitIdx`, `.relRise`, `.relFall`, `.palette` | 3.13 | t ∈ [0.277/d, 0.934/d], u ∈ [0.137/d, 0.463/d] | agrees |
| `MixingStage.zCount`, `.bandFactor`, `OneBitRise.ySpan`, `.yCount`, `.rateOf`, `.bypassCount` | 3.14 | span = t·band·h/(K(1 + t)); T = ⌊band·u/span⌋ ≥ 1; bypass a quotient of powers of two | agrees |
| `RegisterTurn`, `OneBitRise.bucketCount`, `.turnAt`, `RegisterTurn.mainSize`, `.extraSize`, `OneBitRise.mainWidth`, `.extraDepth`, `.modeAt`, `RegisterTurn.nextMain`, `.nextExtra`, `.regPair`, `OneBitRise.ticketOf`, `.sendOf`, `.digitOf`, `.regStep` | 3.16 | widths stay in [A, 4A] in each of the three turns for rate ∈ [11/20, 11/10]; argument order of pair(τ, a, g) and step | agrees (C01 for two of them) |
| `OneBitRise.regAt`, `.assignTile`, `.tailOf` | 3.17 | reg(a, j, 0) = (0, a); j_i = 0 for i ≥ d | agrees |
| `HueBlock`, `MixingStage.blockRank`, `GlyphBoard.blockAt`, `MixingStage.blankBoard`, `TapeMedium`, `TapeMedium.IsOn` | 5.24–5.26 | rank 2^(cat + full_i); six axioms in the README's order; On over pending hues only | agrees |

## Adversarial pass: the README statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.28(a)–(e) and Checks | a < 0; x = 0; a = 1, x = 1/2 and x = 0; d = 1000, s = 10^(−6) | Close(a, x, y) with a < 0 forces x = y = 0; 1/(1 − a/2) ≤ 1 + a on [0, 1]; e/2 ≈ 1.359 ≥ 1; d²s = 1, εM^10 = 1; validity as OAI26lib Housing/Basic.lean Env.Valid | true | none |
| 1.1(a)–(c) and Checks | n = 2^40, L = A^10000; L = N | log(10^5·N^40) = 1120.55, log(N^90·log 2) = 2494.97, log(10^5·log L) = 30.26 | true | none |
| 1.2, 1.3(a)–(c), 1.4, 1.5(b)–(c), 1.6(a)–(b) | base shape; terminal counts; n_red = n_blue = 0 with n_mark = marker | pair = 0 and defect ≈ N^(−186) > 0 there; pair = 96(log 2)²N^(−180) ≈ 46.1·N^(−180) at the top; 1233·N^(−60) and 7.5·N^(−80) recomputed; 2·(5/2)^8 = 3052 ≤ 10^5; 1 − 0.999^100 = 0.0952 | true | R01 (a sentence missing) |
| 1.7(a)–(c) and Checks | empty type; n = 3, l = −5/2, u = 1/2; n = 2, w = 2 | count ⌊u⌋ − ⌈l⌉ + 1 ∈ (u − l − 1, u − l + 1]; knots ±1/2, frequency 1 | true | none |
| 2.8–2.11 | the four boards of the Check of 2.11; V = 0 | counts 1, 1, 1, 0; (clear) and (mist) at V = 0 give pop ≤ 1/24; σ·pop³/pop^130 + σ/pop^200 ≤ σ/pop^120; pop^100·σ/pop^120 ≤ δ | consistent | none |
| 2.12(a)–(d) and Checks | cross 0, 1, 2, 3; id + id = 0 | coefficient cross − 1 = −1, 0, 1, 2; 4096·45076 + 147 = 184631443; 184631443/1744 = 105866.65 | true | none |
| 2.30 | n = 0; F₀, F₁ of the Check | (Tx)_m = x_m − f_(m−1)x_(m−1); F₁F₀ = [[0, 0], [0, 1]], F₀F₁ = [[1, 0], [0, 0]] | true | none |
| 3.13–3.15, 3.18 | bounds on t, u, h | t/u = q(bit)²q(1)B/P ∈ [3/5, 1.0304]; t/u − K/target = (t/u)(t + u)/(1 + t) ≥ 0.0118/d; span + 4·field/K ≤ 500/(dK) | true | none |
| 4.19–4.22 | exponents of A and s | 2A^(−185)/A^(−44) = 2A^(−141) ≤ A^(−130); 8·A^901·N^200 faces; each coordinate of yScore(v) − yScore(v′) is ≥ 0 and coordinate i gives ≥ volume(i)·gap | true | none |
| 5.23–5.27 | 𝔽₂² with P(a, b) = (a, 0); X = ℤ; glyphs (0,0,0), (0,0,1), (0,1,1) | masses 2·2 = 4; 0·1 = 0 = Nat.card ℤ; detect∘spread = cross mod 2; both directions of 5.27(a) rederived from the axioms | true | none |

## Supplier citations

HyperfiniteLengthCategories and its Parts II and III were read as the accepted designs on the board (`packages/<Name>/design/README.md`), the only texts they have; ContinuousRankLatticesAndFiltrationsPartIII and ActivationOfProjectedProductsPartII at their open heads; SieveMethodsAndPrimePatterns and ApproximateNashEquilibria on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, board design | yes: §§2.1–2.3 of the rank roadmap read in a linearly ordered abelian group | |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head | yes: (b), (d), (e) | |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes: Davenport's estimate, n = 1, H = 1 | |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes: knots, bound, cover, gap, uniqueness | |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes | yes: internal types | |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes | yes: transfer, the quotation (e) | |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes | yes: [n] = ★(Fin n) and its value map | |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes | yes: ℕˢ, ℝˢ and their arithmetic | |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes | yes: spaces, plots, legal elements | |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes | yes: legality on internal types | |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes | yes: closure rules | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes: ≼ and ≺; 1 ≺ x means infinite (its Conventions) | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes: scales, moderate (d); at ⊥ moderate is finite (Checks) | |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes: R_G (a), res with 0 off the moderate elements (b) | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes | yes: signatures | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes: length categories at a scale | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes: subobjects, dim | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: maps, kernels | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes: the ring of endomorphisms (c) | |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes | yes | |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes | yes | |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes: small types (d) | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes: Σ_s c = res(card s)·c (b) | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: rank–nullity (c) | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes: ⋁U ≤ W iff every U_i ≤ W, U legal (d) | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes | yes: peeling (b), no legality asked of the maps g_i | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes | yes for fixed n and f: squares (b), the second and third bounds of (c); joint legality comes from 2.30 | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes: modularity, for zones | carried to subobjects by 3.9(c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes: D increasing in its first argument (a), for zones | carried to subobjects by 3.14(b) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes: modular law for dim (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: f(U ⊓ f⁻¹V) = f(U) ⊓ V (b), rank–nullity (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes: sum of a constant over 49 slots | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes: U ≤ V with dim V ≤ dim U gives U = V (c) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: D(f(U), V) = D(U, f⁻¹V) (d) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes: injective iff kernel ⊥, dim f(U) = dim U (a) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes: eval∘single (c) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes: dim ΠU = Σ dim U_i (c) | |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes | yes: [n] and the value map | |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes | yes: proofs are legal (c) | |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes | yes: definitions by cases (b) | |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes: [n] small for moderate n (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes | yes: products, eval, single in the knobs | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes | yes: R⁻¹ and S∘R legal (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: maps coded by graphs, equal when equal at ⊤ (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes: inverse of a bijective map (b) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes: (b), (c) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes | yes: (d) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes | yes: the route of (a), the same T | |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes: strict log \|J\| < 2kε², k-uniform as a multiset of size k | |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes: strict and non-strict uniqueness | |

The *Needs:* lines write the length-category citations as the full name and a bare id, one per item. Read with the repository's own parser against a tree in which those three roadmaps are present, every one resolves to the cited section and none is taken for a section of this roadmap (which has its own 2.8, 3.13 and 3.14); read against today's tree, where they are absent, no false edge appears. No remark.

Dependency check:

    depcheck: 153 roadmaps, 794 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against 94c5e3c05e7b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Headline theorems and padding

Headlines of the Summary: the cube obstruction 2.12(c) with the stencil inequality 2.12(d) (not statable at the pins: no internal types, residue fields R_G or length categories at a scale in the pinned Mathlib or Tau Ceti; named in the module docstring); exact price reciprocity 1.3(d) with the price ratio 1.5(a) and the fog drop 1.6(c) (stated); the injectivity of the one-bit step with its count of final states 3.17(c) (stated); the lane count 5.26(d), (e) (stated). The packing inequality 0.29 is stated as the general form behind the first. No statable headline is absent and none goes through a stand-in. Padding: none among the seven theorems (none follows by one tactic or one library lemma); two unused definitions (C01).

## Verified sound

- Declarations read: 82 of 82 (7 theorems, 75 definitions and structures); no `set_option`, no sorry'd data, no `lemma`, no `True` placeholder; imports are three Mathlib modules that exist at the pin.
- README targets read: 30 sections of 30, with every route and every Check; Checks recomputed: 67 of 69, all true, none vacuous and none a restatement of its definition (the two exhaustive enumerations of 3.16 and 3.17 were not rerun).
- Mathlib names opened at the pin: 22 (among them `Real.abs_exp_sub_one_sub_id_le`, `one_add_mul_le_pow`, the nine `Finset.dens` laws, `Fintype.card_piFinset`, `Nat.ModEq.eq_of_abs_lt`, `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`, `Nat.card_congr`, `Fintype.card_pi`, `Finset.sum_range_id_mul_two`); all exist with the statements the README gives them. No density law over `Fintype.piFinset` exists at the pin, as 1.7(a) says.
- Locators verified: all 11 of OAI26TSF (Theorem 11.23 on p. 315, §11.3.1 with the reversal on p. 317, Theorem 12.9 on p. 338, Definition 12.10 on p. 339, Lemma 12.12 and Definition 12.13 on p. 340, §12.4.2 from p. 341, Definition 12.14 and the three named paragraphs on pp. 342–343; printed numbers read from the running heads). Of OAI26lib, 21 files opened (Housing/Basic, Housing/Ratio, Geo/Stage, Shape, Pitch, Defect, Price, Tuning, Hierarchy, Laser, Funnels, Engine, Assign, Medium, Lanes, Fibers, FW/Board, Cube, Joint, Stencil, HX/Advance): the declarations named for 0.28, 1.1–1.3, 1.6, 2.9, 2.12, 2.30, 3.17 and 5.26 are there with the stated content, and none of the 21 contains `sorry` or an axiom.
- Sibling citations checked: 59 *Needs:* items (table above) and the prose citations of SamplingFromExpandingNetsPartII §4.19(b), HyperfiniteLengthCategoriesPartII §5.14(e) and HyperfiniteLengthCategories §0.14; the homonyms of the Conventions against PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProducts §1.1(a), SimultaneousFeasibilityOfPrices and ControlledPermutationNetworks at their heads.
- Ownership: no roadmap on main or at an open head states Up and Close, the reciprocity, cubes, the coder or lanes (search by object); no declaration name of `Suggested.lean` occurs in a readable sibling.
- Record of an earlier round: the finding of the package review that the three length-category roadmaps are found in no pull request was answered "not actionable in this package". It is not raised again: the three are accepted designs earlier in the merge order, and every cited section was found there.
- Filed text: 27 sections and the scope, status, ownership and notation paragraphs compared; departures: R01.

## Not verifiable

- The 25 files of OAI26lib not opened in this pass (among them Geo/Chip, Freq, Occupancy, Rise, Fraction, Tiles, Retention, Sample, Clarity, Decoder, Tone, Score, Prism, Folio, Frames, Swap; FW/Vertex, Ride, Face, Ink; Geo/Relative and Production): their locators rest on the package's own check.
- The texts of HyperfiniteLengthCategories and its Parts II and III as they will reach the roadmap repository: only their board designs exist.
- SimultaneousArithmeticRealization §§1.1(a) and 1.3 (C03), and ObstructionToMixingPartII and PartIII, which have targets on the board and no text.
- That `Suggested.lean` elaborates: no Lean was run in this pass, by the rules of the pass.
- The exhaustive enumerations of the second Check of 3.16 and the first Check of 3.17 (small schedules): not rerun; the statements they illustrate were rederived by hand (table above).

## Source issues

- none

Source independence: 14 passages compared with 2 sources (8 of OAI26TSF at its locators, 6 docstrings and structures of OAI26lib), none shared beyond a run of four words; largest share OAI26lib, 30 of 39 locator lines; contents compared with the file list of OAI26lib: each section corresponds to one to three of its files, in the order the *Needs:* lines force, and the division into sections is the filed text's (reported to the human reviewers).

Research link: The cube obstruction and the one-bit step are the finite design behind Theorem 12.9 (obstruction to mixing) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint, not refereed), whose formal assemblies reach finiteness of Ш and rank statements for elliptic curves; rests on the README Summary and OAI26TSF §12.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for the OpenAI collection, whose files FW/Stencil, Geo/Pitch, Geo/Assign and Geo/Lanes carry the four headlines (opened); field test passed (finite combinatorics, real inequalities, lattices); no refereed source states a headline; the sources' author matches no author of the pull request.

## For the human reviewers

- Licence: `MixingStage`, `CountShape`, `TapeMedium` and the statements of `dial_reciprocity`, `fog_drop` and `assign_tail_injective` follow Stage, Shape, Medium, Move.reciprocity, lead_fog and assign_inj of openai/math (lean/OAI, Geo/Stage, Shape, Medium, Pitch, Tuning, Assign) with other names.
- Licence: both sources are unpublished and machine-written; the filed text reports Apache-2.0 with the copyright placeholder unfilled. The LICENSE file was not opened in this pass.
- Arrangement: the 27 filed sections correspond to one to three files of the formal library each (30 of 39 locator lines); the order is forced by the *Needs:* lines, the division is the filed text's.
- Suppliers: HyperfiniteLengthCategories and its Parts II and III, which Layer 2 rests on, exist only as accepted designs on the board, in no pull request of the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d808ba62fb79eaeb3fd9a25849caeaa1bf6aed3", "job": "RT-ObstructionToMixing~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
