<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46134#issuecomment-8092072642 -->
Red team round 2 pass b (claude) of c30b01f

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (9 of OAI26TSF at its locators, 6 docstrings of OAI26lib), none shared beyond a run of 5 words; largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with OAI26lib's file list and OAI26TSF §§11.3 and 12.4: each section restates one to three files, the layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), and the order is the one the *Needs:* lines force: independent.

**Research link:** the cube obstruction and the one-bit step are the finite design behind the veto of ObstructionToMixingPartIII, which the formal assemblies of OpenAI (2026) take as input toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Theorem 12.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, lead_fog, tail_inj, card_lane; read at commit 25d68c0), their general forms derived in the README; no refereed source. Field: mathematics.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. Every finding, small correction and format note of round 1 (both passes) is repaired at this head, or was disputed with a reason that holds, and no repair introduced an error. The full pass was run again: the seven Lean statements are true as typed, the 30 sections and their 69 Checks were recomputed (the two exhaustive enumerations of 3.16 and 3.17, not rerun in round 1, were run this time and pass), the 59 supplier citations resolve and state what is used, and no departure from the filed text was found. No new finding (S-numbered) is raised.

## Earlier findings, at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| pass a F01 and pass b F01 (P2): the filed capacity bounds were not carried | repaired | 1.2 opens "The capacities satisfy w ≤ full_i ≤ spec for every hue i, and full_i ≤ marker for every non-fog hue i"; its route has "w ≤ 47w ≤ n^20·w = marker ≤ spec, since 47 ≤ n^20 for n ≥ 2^40"; its Locators name full_lo, full_hi, full_mark, which are in OAI26lib Geo/Shape.lean with those statements (full_mark under i ≠ fog). Recomputed: n^100 ≤ 47·n^100 ≤ n^120 ≤ n^140; at fog n^140 > n^120, so the restriction is needed. The five routes that use the bounds (1.3(c), 1.5(c), 2.10(a), 3.13(c), 5.24) now point to 1.2, and 2.10 and 3.13 list it |
| pass a C01, pass b C03: two unused definitions | repaired | `Suggested.lean` has 80 declarations, none named `extraSize` or `extraDepth`; the "Lean:" line of 3.16 does not name them; every name of the file is in the README and every own name of the README is declared (compared mechanically) |
| pass a C02, pass b C06: Theorem 12.9 described as a statement on exact lengths | repaired | Scope, last paragraph: "The lemma is a statement about exact lengths in ℚ-linear abelian categories, and the cube obstruction 2.12 takes its place … The theorem … is a statement of another kind: a rule giving internal boxes, a mass unit and primitive stacks". Agrees with OAI26TSF lines 16847–16852 and 16908–16910 |
| pass a C03, pass b C01: section numbers of a roadmap with no text | repaired | 0.28 and Scope: "that SimultaneousArithmeticRealization plans", no ids. That roadmap still has no text (a target on the board, no design, no pull request), so the wording is right today |
| pass a N01: docstring of `GlyphTriple.IsOrthogonal` | repaired | "agree at no coordinate or at exactly two" |
| pass b C02: the convention on the letters s, e, d | repaired | Conventions: "In every estimate, d is n^200 and a power of s is a power of exp(−n^40) … The letter s also names a shape, a board or a scene, and e the shape erase_i s in a route, the tolerance of the packing (0.29, 2.12(a)) and the extra register of 3.16". True of every use I read (N02 below for two letters it does not list) |
| pass b C04: index set of the existential in 1.7(a) | repaired | "for b in a finite set B, freq(∃b ∈ B, P_b) ≤ Σ_(b∈B) freq(P_b)"; matches `Finset.dens_biUnion_le` and `Finset.dens_biUnion` at the pin |
| pass b C05: four *Needs:* lines | repaired | 1.6 lists 1.2; 3.13 lists 1.2; 3.17 lists 3.14; 4.21 lists 3.14; the Dependencies paragraphs agree (C02 below for two lines of the same kind the repair's search did not reach) |
| pass b C07: the first Check of 2.30 | disputed; the reason holds | The Check computes the first block column (I, F₀, F₁F₀) of 2.30's own T⁻¹ and so fixes the order f₁∘f₀ for the map 2.30 defines; recomputed, F₁F₀ = [[0, 0], [0, 1]] and F₀F₁ = [[1, 0], [0, 0]]. It is true and is a convention witness; not raised again |
| pass b N01: page of §11.3.1 | repaired in the README | References: "§11.3.1 (pp. 316–317)"; the heading is at OAI26TSF line 15770 under the running head of p. 316 and the cited sentence at line 15776 on p. 317 (N01 below for the manifest) |
| pass b N02: docstring of `MixingStage.half` | repaired | "A natural number between `1` and `L`." |
| pass b N03: `Int.card_Icc` | repaired | route of 1.7(c), the *Needs:* line and the Mathlib contracts name it; at the pin `Int.card_Icc : #(Icc a b) = (b + 1 - a).toNat` |

New errors introduced by the repairs: none found. The changed sentences were each recomputed (rows 1.2, 1.7 and Conventions of the table of the adversarial pass).

## C01 — In the second Check of 4.22 the interval said to hold many separators is a single point

The Check "Two separators" (line 782) says that any b between the right end of the last cell with send ≤ τ and the left end of the next cell is a separator, "so separators are far from unique". An implementer reads from this that the value of zsep is free at every threshold. It is not: the z-cells of consecutive k abut. zmid(σ, i, k) = shift(σ)_i + knot_K(zone, k), the knots are zone/K = row apart (3.14, 3.18), and a cell has width row, so the right end zmid(σ, i, k) + row/2 of one cell is the left end zmid(σ, i, k + 1) − row/2 of the next; the two inequalities of the definition then force b to that one value whenever some but not all k < K have send(i, m, k) ≤ τ. The freedom is at the two ends: if no k has send ≤ τ, every b in [−1, zmid(σ, i, 0) − row/2] is a separator, and if every k has (always the case at τ = T − 1, since send ≤ T − 1), every b in [zmid(σ, i, K − 1) + row/2, 1] is, an interval of positive length because zmid + row/2 ≤ 1/2 (3.18(a)). So the conclusion of the Check and 4.22(d) stand; only the reason given is wrong. The library's proof makes the same two cases (OAI26lib Geo/Tone.lean, zsep_exists).

Smallest change: replace the first sentence by "At τ = T − 1 every k < K has send(i, m, k) ≤ τ, and every b with zmid(σ, i, K − 1) + row/2 ≤ b ≤ 1 is a separator; when some but not all k have send ≤ τ, the cells abut and b is forced", and keep the closing clause on (d).

## C02 — The *Needs:* lines of 3.18 and 4.22 omit 3.13, whose t, u and h they use

This is the kind of omission round 1 corrected in four sections; two remain. 3.18(a) states bounds by h/2 and (1 − cut)·u/2, and its route uses h + u = 1; h and u are defined in 3.13, and the line lists 3.14, 3.16, 3.17 (line 659). The route of 4.22(b) uses t ≥ 1/(100d), d·u ≤ 100 and h ≥ 1/2, which are 3.13(a), and the line lists 1.1, 3.14, 3.16, 3.17, 3.18 (line 773). In both, 3.13 is reached through 3.14, so the order is unaffected and no cycle arises. Add 3.13 to the two lines and to the two Dependencies sentences.

## N01 — The manifest still gives p. 317 for §11.3.1

`sources.toml` has "§11.3.1 (p. 317)" in the locator of OAI26TSF, where the References now have "(pp. 316–317)". One of the two for the section; p. 317 stays right for the sentence cited in 3.16.

## N02 — The Conventions list the second uses of s and e, and not those of n and w

n is the stage's natural and also a grid size (1.7(c), 4.19–4.21, "Call n fine if n ≥ s^(−450)") and the number of indices or the length in 0.29 and 2.30; w is n^100 and also the width of a grid in the Knots item, 1.7(c) and 4.19. Each use says what the letter is, and the estimates write N for the stage's n, so nothing is ambiguous; one more clause in the sentence on letters would say so.

## The adversarial pass: the stated theorems

`Suggested.lean` has no `variable` and no `include`; every binder stands in its declaration, and each elaborated type the worker lists was read beside its README statement. No Lean was run in this pass.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.29, `packing_by_relative_rank` | n = 0, 1; three lines of K² with Y = 0; the chain valued in ℤ × ℤ lex; a lattice that is not modular | n = 0: 0 ≤ v(D) − v(⊥) from (V2). Lines: 3·1 − 3·1 = 0 ≤ 2, second form −6 ≤ 2, without the e-term 3 ≤ 2 false. Chain: (1, −1) ≤ (1, 0). Route rederived from (V1), (V2) only: rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c) is v(a ⊔ b ⊔ c) − v(c) split at v(b ⊔ c); the triangle inequality is rel(a, c) ≤ v(a ⊔ b ⊔ c) − v(c); the sum is n·r − (0 + … + (n − 1))·e. e ≥ 0 is used by the second form only | true as typed | none |
| 1.3(d), `CountShape.IsMove.dial_reciprocity` | symbolic; the witness of the Check; k = 0; k > 0 | with u = P(e) − 1, v = B(e) − 1, Q = q(s_i), c = q(k): (u + Qc)(v + 1/Q) − c(u + Q)(v + 1/(Qc)) = (c − 1)(1 − uv). Witness: 0.25·(1 − 1.1·0.9) = 1/400; without q(k), 2.975·1.56667 − 2.6·1.43333 = 0.934167 = 1121/1200. k = 0: equal counts, both sides 0. k > 0: s_i < full_i, so the full non-fog hue is another one and `eraseAt` sets the count to 0 | true as typed | none |
| 1.5(a), `CountShape.IsMove.price_ratio_eq` | k = 0; signs | 1 − tax = P(s)/P(t) ∈ (0, 1]; 1 − toll = q(k)P(s)B(t)/(P(t)B(s)) > 0; toll ≥ 0 from defect ≥ N^(−186) − N^(−187) > 0 on fog-free shapes and defect(s) = defect(e) + y(k)(P(e) − 2) + x(k)(2 − B(e)) with P(e) > 2 ≥ B(e); q(k)^d = 2^k | true as typed | none |
| 1.6(c), `CountShape.fog_drop` | counts 48, 1, 0 | d·path(spec)·pair/4 = ((log 2)³/2)(N^(−40) + (n_red + n_blue − w)·n_mark·N^(−260)) = signal·count; errors N^(−58) + N^(200 − 245) ≤ N^(−44), then N^(−44) + N^(−57) ≤ N^(−43) | true as typed | none |
| 3.17(c), `OneBitRise.assign_tail_injective` | each turn; machine: A ∈ {3, 4, 5}, K ∈ {5, …, 9}, every T with K/T ∈ [11/20, 11/10], bypass ∈ {1, 3, 5}, d ≤ 3 | pair injective in each turn: (2g + a mod 2, ⌊a/2⌋), (g, a), (⌊g/2⌋, 2a + g mod 2). 837 parameter sets: widths in [A, 4A]; no emit when rate ≤ 1, no take when rate ≥ 1; step keeps liveness; (send, step) injective on live pairs and k < K; send·divby ≤ ticket < (send + 1)·divby and \|rate·send − k\| ≤ 2; (assign, tail) injective on Pass × [0, K)^d; the recursion of 3.17(a) with the probe; 0 failures. T ≥ 1 because target ≥ (10/11)·K, so `yCount - 1` and `rateOf` carry no junk | true as typed | none |
| 3.17(c), `OneBitRise.ncard_tails_le` | both regimes of the rate | rate ≥ 1: capacity(i + 1) ≤ (buckets + 1)·depth ≤ (t/u)·capacity(i). rate ≤ 1: ≤ buckets·(depth + 1) ≤ g·capacity(i) + 4A with g ≤ min(1, t/u). bypass·(t/u)^d ≤ 2·10^5·2^(bit − cat) ≤ s^90000·I; A·s^90000·I + 4dA ≤ s^80000·I. The set lies in [0, width(d)) × [0, depth(d)), so `ncard` is its size; machine: the number of tails ≤ width(d)·depth(d) in the 837 sets | true as typed | none |
| 5.26(d), (e), `TapeMedium.card_lanes` | blank; a step that leaves i pending; a step that fills i; a board with three pending non-fog hues | blank: no pending hue, #Lanes = #Tape = lanes(blank). x ↦ (wipe(a, x), read(a, x)) and (y, k) ↦ write(a, k, y) are inverse on Lanes(s) and pool × [0, m), by the six fields. When i is filled, m = rank(a) and `read_lt` gives the condition. No board has red, blue and mark pending (it would need a glyph orthogonal to itself, cross(x, x) = 3), in agreement with the shape axiom. `HueCompat` by cases on the 16 pairs of hues agrees with 2.8; `default` is (0, 0, 0) | true as typed | none |

## The adversarial pass: the README statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.28(a)–(e), Checks | a < 0; x = 0; a = 1 with x = 1/2 and x = 0; d = 1000, s = 10^(−6) | (1 + a)(1 − a/2) = 1 + a/2 − a²/2 ≥ 1 on [0, 1]; e^(1/2) = 1.6487 ≤ 2; e/2 = 1.359 ≥ 1; d²s = 1, s^(−1000) = 10^6000, ε·M^10 = 1 | true | none |
| 1.1(a)–(c), Checks | n = 2^40, L = A^10000; L = N | log(10^5·N^40) = 1120.5; log(N^90·log 2) = 2495.0; log(10^5·log L) = 30.3; N^200·log 2 > N | true | none |
| 1.2 (with the repaired sentence) | each hue | red n^100; blue 47·n^100 ≤ n^120 since 47 ≤ n^20; mark n^120 ≤ n^140; fog n^140 > n^120 | true | none |
| 1.3(a)–(c), 1.4, 1.5(b)–(c), 1.6(a)–(b) | base; terminal counts; n_red = n_blue = 0 with n_mark = marker; d·toll = 1/10 | bias ≤ 2(log 2)²N^(−180) + N^(−186) ≤ 10·path(cat); Σx ≤ 8·log 2·N^(−60); the identity for defect − pair − N^(−186) rederived; pair = 96(log 2)²N^(−180) = 46.1·N^(−180) at the top and 0 at the bottom; 1232.3·N^(−60) and 7.47·N^(−80); 1 − 0.999^100 = 0.0952; 2·(5/2)^8 = 3052 | true | none |
| 1.7(a)–(c), Checks | empty type; B empty; n = 3, l = −5/2, u = 1/2; n = 2, w = 2, ρ = 1; ρ = 0 | count ⌊u⌋ − ⌈l⌉ + 1 ∈ (u − l − 1, u − l + 1]; one integer counted against u − l − 1 = 2; knots ±1/2, frequency 1, bounds 0 ≤ 1 ≤ 1; for ρ = 0 the hypothesis 1/n ≤ η·ρ/w fails, so no case with η < 0 arises | true | none |
| 2.8, 2.9 Checks | glyph counts; the four boards; V = 0 | 3375 + 675 + 45 + 1 = 4096; counts 48, 1, 1, 0; 48·signal ≤ 2·signal/pop | true | none |
| 2.10(a)–(e) | exponents; I a point | pop^141·signal/pop^200 = signal/pop^59; 2·signal·pop² + δ ≤ signal·pop³; signal/pop^127 + signal/pop^200 ≤ signal/pop^120; pop^100·signal/pop^120 = signal/pop^20; the squares of (b) are §5.20(b) with a_k = edge(push(s, i, k), j) | true | none |
| 2.11(a)–(e) | the chain of constants | ±2δ, then −2δ and +3δ for the drop; −3δ per ride; lower bound −2δ − 6δ; upper bound δ + δ + 6δ = 8δ; J ≤ signal·count + 3δ + δ, then +8δ = 12δ; (signal − 8δ) − 12δ; (signal + 3δ) − (signal − 8δ) = 11δ | true | none |
| 2.12(a)–(d), Checks | cross 0, 1, 2, 3; id + id = 0 | coefficient cross − 1 = −1, 0, 1, 2; 4096·(20 + 45056) + 147 = 184631443; 4096 − 2352 = 1744; quotient 105866.65 | true | none |
| 2.30 | n = 0; F₀, F₁ | T⁻¹ single x = (x, f₀x, f₁f₀x); F₁F₀ = [[0, 0], [0, 1]] | true | none |
| 3.13–3.15, 3.18 | bounds on t, u; rate; the tail | t ∈ [0.277/d, 0.934/d], u ∈ [0.137/d, 0.463/d]; t/u − K/target = (t/u)(t + u)/(1 + t); (3/5)(11/12) = 11/20; 2K/target² ≤ 2.42/K; A^(−38) + N^(−138) ≤ n^(−130); ymid(τ) − knot_K(field, k) = ((rate·τ − k) + (rate − 1)/2)·field/K; h/2 + field/2 − span ≤ 1/2 | true | none |
| 4.19–4.21 | exponents of A and s | d·s^350 ≤ s^300; A^(−500) ≤ A^(−240)·A^(−200)/5; K·side/band = h/(1 + t); A^(−40) − A^(−47) ≥ A^(−44), 2A^(−185)/A^(−44) ≤ A^(−130); 8·A^901·N^200 faces, N^200 = A^(2/5); \|4·(probe a − probe b)\| ≤ 1 + 1/precision < 4 | true | none |
| 4.22(a)–(d), Checks | (b) and (c) rederived; the cells of consecutive k | each coordinate of yScore(v, y) − yScore(v′, y) is ≥ 0 and coordinate i gives ≥ volume(i)·gap; the tones of l are ≥ 0 on its own cell, so a later coordinate costs at most 2·T·volume(m); 400·404²·N^500400·exp(−400·N^40) < 1; \|z_i − cz(σ, j)_i\| ≤ (1 − margin)·row/2; consecutive cells share an end point | true; one Check gives a wrong reason | C01 |
| 5.23–5.27 | 𝔽₂²; X = ℤ; glyphs (0,0,0), (0,0,1), (0,1,1); the four hues | masses 2·2 = 4; 0·1 = 0; red(g)² = 3·red(g); masses 2^(cat + w), 2^(cat + 47w), 2^(cat + marker), 2^(cat + spec); #Space = 2^(4cat + 48w + marker − w + spec); 4·5601 + 48 = 22452 ≤ 40000; both directions of 5.27(a) from the axioms; bits ≥ s_i, so bypass has no rounding | true | none |
| Conventions (repaired sentence on letters) | every power of s and every d from 1.1 on | all are exp(−n^40) and n^200; e is erase_i s, a tolerance, or a register where the sentence says | true | N02 |

## Supplier citations

HyperfiniteLengthCategories and its Parts II and III were read as the accepted designs on the board, the only texts they have; ContinuousRankLatticesAndFiltrationsPartIII and ActivationOfProjectedProductsPartII at their open heads; SieveMethodsAndPrimePatterns and ApproximateNashEquilibria on main. Every cited heading was found this round, and the clauses used were read in each.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, accepted board design | yes | §§2.1–2.3 of the rank roadmap read in a linearly ordered abelian group |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head | yes | (b), (d), (e), stated for real values; read in Γ through 0.21 above |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes | Davenport's estimate; at n = 1, H = 1 the error is H·V₀ = 1 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes | knots, bound, cover, gap, strict and non-strict uniqueness |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes, accepted board design | yes | internal types (c) |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer (a)–(d), the quotation ★ (e) |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, accepted board design | yes | internal maps, internal finiteness, [n] with its value map |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes, accepted board design | yes | ℕˢ, ℝˢ and their arithmetic (a)–(c) |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes, accepted board design | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes, accepted board design | yes | legality on internal types |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes, accepted board design | yes | closure rules, definitions by cases (b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted board design | yes | ≼ and ≺ (a) |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted board design | yes | scales, moderate elements (d); at ⊥ moderate means finite (Checks) |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | R_G (a), res with 0 off the moderate elements (b) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted board design | yes | signatures; Π, eval, single among the knobs |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | length categories at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | subobjects, dim, modular law, U ≤ V with dim V ≤ dim U gives U = V (c) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | maps by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | injective iff kernel ⊥ (a); inverse of a bijective map (b); endomorphisms |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, accepted board design | yes | transfer (a)–(d), the quotation ★ (e) |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes, accepted board design | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes, accepted board design | yes | legality on internal types |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes, accepted board design | yes | closure rules, definitions by cases (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted board design | yes | R_G (a), res with 0 off the moderate elements (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted board design | yes | small types (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | [n] small for moderate n (a); residue sums, sum of a constant (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | subobjects, dim, modular law, U ≤ V with dim V ≤ dim U gives U = V (c) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | maps by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted board design | yes | ⋁U ≤ W iff every U_i ≤ W, U legal (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted board design | yes | peeling (b); triangular bijectivity (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted board design | yes | the family (a), squares (b), the three bounds of (c), for one n and one f |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, accepted board design | yes | modularity of dim for zones (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted board design | yes | D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | subobjects, dim, modular law, U ≤ V with dim V ≤ dim U gives U = V (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | maps by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted board design | yes | 2.8(a)–(c) for subobjects (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | [n] small for moderate n (a); residue sums, sum of a constant (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, accepted board design | yes | D increasing in its first argument, D(U, V) ≤ dim U (a) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted board design | yes | subobjects, dim, modular law, U ≤ V with dim V ≤ dim U gives U = V (c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | maps by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | injective iff kernel ⊥ (a); inverse of a bijective map (b); endomorphisms |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, accepted board design | yes | 2.8(a)–(c) for subobjects (b) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted board design | yes | products of objects (b); maps into a product, single and eval (c) |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted board design | yes | dim ΠU = Σ dim U_i (c) |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes, accepted board design | yes | internal maps, internal finiteness, [n] with its value map |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes, accepted board design | yes | spaces, plots, legal elements; proofs are legal (c) |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes, accepted board design | yes | closure rules, definitions by cases (b) |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted board design | yes | [n] small for moderate n (a); residue sums, sum of a constant (b) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, accepted board design | yes | signatures; Π, eval, single among the knobs |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, accepted board design | yes | length categories at a scale |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes, accepted board design | yes | R⁻¹ and S∘R (a) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted board design | yes | maps by graphs (a); f(U ⊓ f⁻¹V) = f(U) ⊓ V (b); rank–nullity (c); D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, accepted board design | yes | injective iff kernel ⊥ (a); inverse of a bijective map (b); endomorphisms |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted board design | yes | products of objects (b); maps into a product, single and eval (c) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted board design | yes | peeling (b); triangular bijectivity (d) |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes, accepted board design | yes | the family (a), squares (b), the three bounds of (c), for one n and one f |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes | knots, bound, cover, gap, strict and non-strict uniqueness |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes | log #J < 2kε², k-uniform as a multiset of size k, one-sided bound |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head | yes | knots, bound, cover, gap, strict and non-strict uniqueness |

The *Needs:* lines write a length-category citation as the roadmap's full name and one id, one per item, as the Conventions say; SamplingFromExpandingNetsPartII at its open head writes its citations of the same roadmaps in the same form. No id stands in a list after another roadmap's name, so no id can be read as this roadmap's. The prose citations were opened too: HyperfiniteLengthCategoriesPartII §5.14(e) defines EjS_j; SamplingFromExpandingNetsPartII §4.19(b) is its sampling theorem; HyperfiniteLengthCategories §0.14 is "Stage systems".

Dependency check:

    depcheck: 154 roadmaps, 800 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier additions

The two statements the design planned are written as sections of this roadmap, each with the sentence saying where it belongs: 0.28 (environments, Up and Close; it belongs with what SimultaneousArithmeticRealization plans, which has no text and is not on main) and 0.29 (the packing; it belongs with ContinuousRankLatticesAndFiltrationsPartIII §2.3, which is an open pull request, so no unit can be added to it). `additions.json` records both under this roadmap's name with the ids they carry. Neither is stated elsewhere: no roadmap on main or at an open head states Up and Close or a packing inequality for relative ranks (searched by object, among them the four open parts of SimultaneousArithmeticRealization), and HyperfiniteLengthCategoriesPartIII §§0.21 and 5.19 state the laws in Γ and the peeling over an internal index, not the finite form. No `gap:` token and no "must provide" line stands in the README. The pull request changes nothing outside the package's folder.

## Headline theorems and padding

Headlines of the Summary: the cube obstruction 2.12(c) with the stencil inequality 2.12(d) (not statable at the pins, which have no internal types, no residue field R_G and no length category at a scale; the module docstring names both and what is missing); exact price reciprocity 1.3(d) with the price ratio 1.5(a) and the fog drop 1.6(c) (stated); the injectivity of the one-bit step with the count of final states 3.17(c) (stated); the lane count 5.26(d), (e) (stated). The packing 0.29 is stated as the general form behind the first. No statable headline is absent and none goes through a stand-in. Padding: none; no theorem follows by one tactic or one library lemma, and every definition is used by a stated theorem.

## Verified sound

- Declarations read: 80 of 80 (7 theorems; 73 definitions, structures and inductive types). No `set_option`, no sorry'd data, no `lemma`, no placeholder; three Mathlib imports. No process word, pull-request number or machine path in the README or the docstrings.
- README targets read: 30 sections of 30, with every route. Checks tested: 69 of 69 recomputed (the two exhaustive ones by machine); 68 sound, one with a wrong reason (C01); none vacuous, none a restatement of its definition.
- Mathlib names opened at the pin: 24, among them `Real.abs_exp_sub_one_sub_id_le`, `one_add_mul_le_pow`, the nine `Finset.dens` laws, `Fintype.card_piFinset`, `Int.card_Icc`, `Nat.ModEq.eq_of_abs_lt`, `LinearMap.IsIdempotentElem.isCompl`, `Submodule.prodEquivOfIsCompl`, `AddMonoidHom.toIntLinearMap`, `Nat.card_prod`, `Nat.card_pi`; all exist with the statements the README gives.
- Locators verified: the 11 of OAI26TSF (Theorem 11.23, p. 315; §11.3.1, pp. 316–317; Theorem 12.9, p. 338; Definition 12.10, p. 339; Lemma 12.12 and Definition 12.13, p. 340; §12.4.2 from p. 341; Definition 12.14 and the three named paragraphs, pp. 342–343). Of OAI26lib, all 47 files named were opened at commit 25d68c0: 575 declaration names of the Locators lines found in their files (matched mechanically; the three the matcher could not place, erase_move in Geo/Pitch.lean and the fields of Cube, by hand), none of the 47 contains `sorry`, `admit` or an axiom, and the statements of finite_peel, Cube.absurd, full_lo, full_hi, full_mark, lead_fog, assign_inj, tail_inj, card_tail, card_lane, zsep_exists, Sample.regular and empirical were read beside the README's.
- Sibling citations checked: 59 *Needs:* items (table above) and three prose citations.
- Ownership: no second owner of any object of the Scope list on main or at an open head; overlap list empty; no declaration name of `Suggested.lean` occurs in a readable sibling.
- A finding of the package review settled as "not actionable in this package" (the three length-category roadmaps are in no pull request) is not raised again: they are accepted designs earlier in the merge order, and every cited section is there.
- Filed text: 27 sections and the scope, status, ownership, notation, why-it-matters and sources paragraphs compared (board issue 41706); departures: none. The capacity bounds of its section 2 are carried again; its sections 1 and 12 are carried with the environments and the packing moved into 0.28 and 0.29, as the rule on additions requires for suppliers that are not on main; the end goal of its "Why it matters" is named in the Summary.

## Not verifiable

- The texts of HyperfiniteLengthCategories and its Parts II and III as they will reach the roadmap repository: only their board designs exist, so a renumbering at their packaging would not show here.
- ObstructionToMixingPartII, ObstructionToMixingPartIII, SimultaneousArithmeticRealization and ExtractionOfGaussianFlags have targets on the board and no text: what Downstream consumers says the first two use, and the homonyms named for the last two, could not be checked.
- That `Suggested.lean` elaborates: no Lean was run in this pass, by its rules; the types were read from the worker's list of elaborated signatures.
- That the declaration production of Production.lean applies the veto, as the filed text says and Downstream consumers repeats: the two declarations exist (relative in Geo/Relative.lean, production in Production.lean); the files they import were not read.

## Source issues

- none

Source independence: 15 passages compared with 2 sources (9 of OAI26TSF at its locators, 6 docstrings of OAI26lib), none shared beyond a run of 5 words; largest share OAI26lib, on all 30 Locators lines (OAI26TSF on 9); contents compared with OAI26lib's file list and OAI26TSF §§11.3 and 12.4: each section restates one to three files, the layers are not the library's folders (Geo spreads over Layers 1, 3, 4 and 5), and the order is the one the *Needs:* lines force: independent.

Research link: the cube obstruction and the one-bit step are the finite design behind the veto of ObstructionToMixingPartIII, which the formal assemblies of OpenAI (2026) take as input toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, lead_fog, tail_inj, card_lane; read at commit 25d68c0), their general forms derived in the README; no refereed source. Field: mathematics.

## For the human reviewers

- Licence: the definitions and the seven statements of `Suggested.lean` restate, under other names, declarations of openai/math (Geo/Stage.lean Stage, Geo/Medium.lean Medium, Geo/Tuning.lean lead_fog, Geo/Assign.lean tail_inj, Geo/Lanes.lean card_lane); `sources.toml` records the repository as Apache-2.0.
- Licence: both sources are unpublished and machine-written (README Conventions and References); the manuscript is compared only, and the library is the sole source of the statements.
- Arrangement: each of the 27 filed sections corresponds to one to three files of the formal library; the division is the filed text's (board issue 41706), the layers are the roadmap's own.
- Suppliers: HyperfiniteLengthCategories and its Parts II and III, on which Layer 2 rests, exist only as accepted designs on the board, in no pull request of the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c30b01fc67f7cf4ad0b4b4e8daf86f6d60db2ec2", "job": "RT-ObstructionToMixing~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
