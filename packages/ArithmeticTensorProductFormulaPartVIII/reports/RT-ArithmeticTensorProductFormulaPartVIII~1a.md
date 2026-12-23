<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43298#issuecomment-7972813101 -->
Red team round 1 pass a (claude) of a44ecbb

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (ATG Lemmas 10.2, 10.3 and 14.1, Theorem 9.1, Sections 9.2 and 11; the docstrings of StampSpec, SpeedSpec, Euc/Frame, Balance and TripSpec in OAI26lib), none shared beyond the seven words of C04; largest share OAI26lib, 38 of 54 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats and with the sections of ATG: independent (Layer 0 gathers twelve modules, Layers 5–7, 9–10 and 11–13 divide three folders by statement, and the order is forced by the needs lines).

**Research link:** The speed class is one input of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and Goal.lean of OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and ATG, unrefereed, read at commit 25d68c0 of openai/math. Field: mathematics (circuits, combinatorics, tensor prices). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The contract line for ExpanderGraphsPartII §2.1 states the peeling clause (2) without the expansion hypothesis, and as written it is false

   A reader of `## Exact supplier contracts` takes the line under "From TauCetiRoadmap.ExpanderGraphsPartII" as what 5.2 may assume. Its clause (2) reads: for A > 0 and A ≥ 2r/3, the rounds S_(j+1) = (S_j)′ from S_0 = S empty S after ⌊log₂|S|⌋ + 1 rounds (`packages/ArithmeticTensorProductFormulaPartVIII/README.md`, line 1079). The words "under expansion A up to size K with |S| ≤ K" stand only in the second half of clause (1); the first half of (1) is "for every S", so nothing carries the hypothesis into (2). Without it the clause fails: take r = 3, A = 2 (so A > 0 and A ≥ 2r/3) and S = {i} with the three edges of i at one right vertex y. Then y receives three edges of S × [r], it is no unique neighbour, S′ = S, and S_j = S for every j, while ⌊log₂ 1⌋ + 1 = 1 round is claimed to empty S. The unit itself (`additions/unique-neighbours-and-peeling.md`, clause (2)) and its Lean signature (`iterate_nonuniqueCore_eq_empty`, hypotheses `hE` and `hS`) state the hypothesis, and 5.2 applies the clause only to subsets of size at most sparse(I) of a fan, where it holds; so no target is affected, only the contract sentence. Smallest repair: in line 1079 write "(2) under expansion A up to size K with A > 0 and A ≥ 2r/3, and |S| ≤ K, the rounds … empty S after ⌊log₂|S|⌋ + 1 rounds". On the instance above the repaired clause no longer applies: N({i}) = {y} has 1 < 2 = A·|S| elements, so the multigraph has no expansion 2 up to size 1.

**Summary.** One finding (P2), a missing hypothesis in one line of the supplier contracts; five small corrections and three format notes, none blocking. Every route marked T1 and every Check was recomputed (table below) and none failed. The three supplier additions were recomputed and are sound. The filed text is carried without departure.

## C01 — The *Needs:* lines of 5.1, 5.2 and 7.2 cite a whole layer of the supplier where the section they use has an id

The *Needs:* lines of 5.1 (line 478), 5.2 (line 498) and 7.2 (line 604) read "ExpanderGraphsPartII Layer 2 (its section on unique neighbours and peeling, which this roadmap adds)", "ExpanderGraphsPartII Layer 3 (…)" and "ChernoffBoundsForBoundedSums Layer 5 (…)", while the routes, the Status lines, the Dependencies paragraphs of Layers 5 and 7 and the supplier contracts all cite the same sections as ExpanderGraphsPartII §§2.1 and 3.3 and ChernoffBoundsForBoundedSums §5.3. A reader of the needs line alone cannot tell which section of the layer is meant, and an edge to a layer does not follow the section if its id changes at the port. Write the needs lines as the Dependencies paragraphs do: "ExpanderGraphsPartII §§2.1 and 3.3" (5.1), "ExpanderGraphsPartII §2.1" (5.2), "ChernoffBoundsForBoundedSums §§5.2 and 5.3" (7.2). The words "which this roadmap adds" then go: the Scope section already says which sections are stated in those roadmaps for this use.

## C02 — The Check of 0.3 applies the cut without fixing H, and for H = 0 the cut does not apply

The Check "A counter forces mass" (line 132) fixes f = 1, lo = 5, hi = 0 and L = 1 and says that at m = 5 the cut with b ≤ 4 "asks z + 5 ≤ b + 1". The cut 0.3(i) has a second hypothesis, z + L·m ≤ H·(b + 1), here 5 ≤ 5H at z = 0 and b = 4. The Check names no H; for H = 0 the certificate still holds (by 0.3(vii): 2^5·|F_5| = 32 ≤ 2^5 and F_(5,0) = 1 ∈ 2^(−5)·ℤ) but the cut's second hypothesis fails, so the conclusion 1 ≈_0 0 is not what the cut gives. The conclusion is true in any case (0.2, precision 0). Add "and H ≥ 1" to the data of the Check, and "b = 4" where it says "b ≤ 4" with z = 0.

## C03 — The convention on words does not separate "market", "quote" and "frame" from the objects of those names in ArithmeticTensorProductFormulaPartVI

The paragraph "Words" of the Conventions (line 33) sets this roadmap's vocabulary apart from the layouts, scores and boxes of ArithmeticTensorProductFormula, and 0.9 then defines *market* and *quote* and 0.7 *frame*. ArithmeticTensorProductFormulaPartVI, earlier in the merge order, defines a *market* in its §3.1 (costs strictly positive, and connectedness in one direction: a property that holds at one site and passes from the first end of every supply to the second holds everywhere), a *quote* in its §3.5 and a *frame* in its §1.2 (a port frame on bases and lanes). These are other objects: the market of 9.1 is connected in the sense of 0.9(a) (both directions along wires of positive cost, as the library's StampSpec.lean has it) but not in the one-directional sense, since no wire leaves row m for another row, so the property "lies in row m" passes along every wire and fails in row 0. A reader who knows the sibling will read 0.9 and 9.1 with the wrong definition. Add to "Words" one sentence: the markets and quotes of 0.9 (marked wires of cost 0, connectedness in both directions) and the frames of 0.7 are not those of ArithmeticTensorProductFormulaPartVI §§3.1, 3.5 and 1.2.

## C04 — The sentence of 7.5 on the manuscript's sorter keeps the lemma's own list of means in the lemma's order

In the comparison paragraph of 7.5 (line 653) the description of ATG Lemma 10.3 runs through the lemma clause by clause and keeps its enumeration "by fixed permutations, sentinel padding and calls of the device" (ATG line 2534: seven consecutive words shared up to a comma, and "list of length L ≥ N" before them). It is the closest passage to a source in the README; the others compared are in the roadmap's own words. Would read as the roadmap's own: "from a stable sorter of N records (N ≥ 16 a power of two) the manuscripts build a stable sorter of every longer list, using the short sorter as a black box between rearrangements fixed in advance, at a cost in positions that is L times a power of 1 + log L/log N".

## C05 — The unit added as ExpanderGraphsPartII §2.1 defines a second predicate of bipartite expansion in the supplier without saying how it relates to the supplier's own

The supplier's `Suggested.lean` has `isBipartiteVertexExpander` on its `MultiDiGraph` carrier (equal sides, real K), and its sample space `Ω` of tuples `Fin r → Fin n → Fin n`. The unit's declarations (`additions/unique-neighbours-and-peeling.lean`: `leftNeighbours`, `IsLeftExpander`, `nonuniqueCore`) live on maps `Fin n × Fin r → Fin m`, and its prose says that this "is the bipartite vertex expansion of this layer, with a right part of size m". That sentence is true of the mathematics but no statement links the two predicates, so an implementer of the supplier has two notions and no bridge. Would add to the unit one clause of the comparison at m = n: for the multigraph `Ω n r M`, expansion A up to size K in the sense of the unit is the supplier's bipartite vertex expansion with the same A and K. The equal-sided predicate cannot be reused as it stands, since it fixes the number of vertices at 2n; that is the reason for the new carrier and could be said.

## N01 — The needs line of the unit added as ExpanderGraphsPartII §2.1 cites "Layers 1 and 2", its own layer among them; "Layer 1 (multidigraphs and outgoing neighbourhoods) and the definitions of this layer" says what it rests on.

## N02 — Gates is defined in 0.4 by derivations on a set of situations (BooleanCircuitsAndBitArithmetic §1.5), so the composition and union of gate counts used in 1.1(d), 3.2(c′) and 4.2 are the bullet "Laws" of that §1.5; the routes cite §§1.3–1.4 (circuits on words), which is the same count only when the pins are finite. Citing §1.5 beside them would cover the encodings on infinitely many pins.

## N03 — In 0.1 the route of (ii) chooses M ≥ max(k, 2g) where M ≥ max(k, g) is what the definition asks; the factor 2 is used nowhere.

## Adversarial pass: record

`Suggested.lean` declares nothing (module docstring and an empty namespace), so the table of its declarations is empty; the nine declarations of `additions/*.lean` are in the table.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1(ii) existence of a scale | dS ≥ g, S = 2^dS | S ≥ dS² ≥ g·dS; dJ = S² ≥ g·M·S since S ≥ g³·M; h ≥ 2^S ≥ S⁵ ≥ g·S⁴ | holds | N03 |
| 0.1 Check, dimension 0 | k = 0 | no scale has k = 0 (k ≥ 1), Large_0 vacuous | holds | none |
| 0.1 Check, thresholds | R = g·R0, dS = g²·R0 | dS < 2^R0 as R0 ≥ g² | holds | none |
| 0.2(ii)–(vi) | I = ∅; z′ = z; i < 0; r = min − 1 | 0 ≈ 0; errors |I|·2^(−z) ≤ 2^(−z′); 2^(|i|−z); 2^(−m) + 2^(−n) ≤ 2^(−r) | hold | none |
| 0.2 Check, transitivity | z = 1 | 0 vs 1: d = 0 leaves 1 > 1/2; d ≠ 0 leaves ≥ 2 − 1 = 1 > 1/2 | holds | none |
| 0.3(i) cut | t = [l > b], c = −(z + m); t = [l ≤ b < u], c = z + L·m | tail ≤ 2^(−z); middle ∈ 2^z·ℤ | holds | none |
| 0.3(iii), (iv), (v), (vii) | one term; product; sum | test at c + n then c + n + m; 2^(c−L·n−L·m); sup of low clause = 2^c·Σ 2^(L·l)·|F_l| | hold | none |
| 0.3 Check | f = 1, lo = 5, L = 1, H = 0 and H = 1 | m ≥ 5; cut needs 5 ≤ 5H | Check silent on H | C02 |
| 0.4 Checks | n = 2, w = 1; dst = (1, 2, 0), src = (0, 0, 1) | 2!·2² = 8 of 2²·2⁴ = 64; tgt = (1, 0, 0), other reading (0, 1, 0) | hold | none |
| 0.5 Check, negative costs | each of the eight rules | a negative total forces a negative premise (r ≥ 0 in mix, r > 0 in place); empty sum is 0 | holds | none |
| 0.5 Check, a wire | |Y| = 2^E, q = −p | ‖p − q‖·E = 2E | holds | none |
| 0.6 return rail | k = 1, A = {0, 1} | 2 of 4 assignments; price 2·1 | holds | none |
| 0.7 Check, zero price | k ≥ 1; k = 0 | 0 ≤ 4k·h_F·M_F − k·L + η as L ≤ M_F; no tip at k = 0 and a pair exists on a one-point set | holds | none |
| 0.9 Check, empty request | D = ∅, μ = 0 | ticket 1, charge 0 ≤ z + B, Balance at mass 0 | holds | none |
| 1.1(c) and Check | slot 1 invalid, dropped | product 1 after resize, 0 before | negative control holds | none |
| 2.1 Check | |Y| = 1, 3 | fee 0; 2·‖p − q‖ | holds | none |
| 3.1(b′) | exponents | 10^9 + 10^5 + 5·10^8 = 1 500 100 000 < 3·10^9; z + 1 + m ≤ L1·(b + 1) as L1 ≥ 2·r0^(5·10^8) | holds | none |
| 3.2 Check | ticks 3, 5; rooms 1, 2 | −4, −10, aggregate −14 | holds | none |
| 4.1, 4.2 Checks | a = (0, 0, 1), b = (1, 0, 0) | π(2) = 0, two permutations; squeeze_1 of two enabled calls has weight 0 | hold | none |
| 5.1(a) | r = 16, A = 13 | e^14·2197 ≈ 2^31.30; 2^(−480.7)·n³ ≤ 2^(−304.6)·n³ | holds | none |
| 5.1(b) | from §2.1(1) | 13·|S′| ≤ 3·|S|, so 2·|S′| ≤ |S| | holds | none |
| 6.1 | |I| ≥ 1 | (1 − 2^(−512))^(2^520·|I|) ≤ e^(−256·|I|), 4^|I| < e^(256·|I|) | holds | none |
| 7.1 Check | w ≥ 2^(10^9) | d ≥ 10^6·10^9 = 10^15; satisfiable at D = d = 2^(10^9): 3·10^15 ≤ 2^(10^9) | holds | none |
| 7.2(b), (b⁺) and Check | I = {0, 1}, x = z = {0}, t = 1, v = 0 | identity 1/2 > 1/4, transposition −1/2; e^(−t) − 1 + t ≤ t²/2; m′ − S′ identity checked | hold | none |
| 7.2, the library's averaging | ordered pairs (i, j) | mean change of gap = (2·|x|·|z| − 2n·A)/n² = −(2/n)·gap | holds | none |
| 7.4, 7.5 counts | k = 128(D − 1) | 2t^k + (2k − 1)·t^k = (2k + 1)·t^k; 2 000 009 at D = 1, step 2.56·10^8 ≤ 10^15 | hold | none |
| 8.2 Check | contacts ±M′·e_i | 2M′·capacity per axis, k axes | holds | none |
| 9.1 market | k ≥ 1 | |Σ| ≥ 2 as μ(π_i^+) ≠ μ(π_i^−); connected in the sense of 0.9(a) | holds | C03 |
| 9.2(i)–(iv) | h ≥ h_F | payload + h·bill ≤ rate₁ + k·y; (v + excess)·rate₂; 2w + 12w/P^95 ≤ 3w; 3 + 2 + 2 = 7 | hold | none |
| 10.1 and Check | rows μ + (i mod 2)·e; k = 1, L = M_F = 1 | probe ρ_a; 1 ≤ 2η; √2 − 1 ≈ 0.414, 2 − √2 ≈ 0.586 | holds | none |
| 10.2 Check | factor = 8·(h + m·h_F)·D_M | both sides 16·k·M_F·(h + m·h_F)·D_M·b·w | holds | none |
| 11.2 | radius 1 | 2kE − g + 8k·⌈log₂|I|⌉ ≤ 2kE − g′ | holds | none |
| 12.1 step 1 | (src.d, dst.d, D_M, …) | 10^6·(10000·M·S + 104·S) ≤ 2^S; s^104 ≥ 2^(10^9) | hypotheses of 7.1 met | none |
| 13.1 Check; 13.2 Check | dst = (1, 2, 0); i = 0, S | sort = dst⁻¹, src∘sort = (1, 0, 0); 10000·M·S = 10000·dp; G = s^240 at i = S | hold | none |
| 14.1(b) | R0 ≥ Φ(D_M) | r0 = 2^R0 > R0 | holds | none |
| contract line of ExpanderGraphsPartII §2.1, clause (2) | r = 3, A = 2, S = {i}, one right end | S′ = S, never empty | false as written | R01 |
| addition §2.1 (1), (2) and Lean | r = 0; S = ∅; r = 2, A = 1 stall | A·|S| ≤ 0 case; `Nat.log 2 0 + 1 = 1` round; S′ = S | hold | none |
| addition §3.3 and Lean | n = K = 1, m = 16, r = 4, A = 2 | 4e³ ≈ 80.3 ≤ 85.3; bound 0.314, true 2^(−12); bracket [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s rederived | holds | none |
| addition §5.3 (1), (2) and Lean | population (1, 0), one draw; ι of the size of κ | cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331; left side 1 | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, on main | yes | P-closeness, symmetry, monotonicity, real case with g ∈ ℤ |
| 0.4 | BooleanCircuitsAndBitArithmetic §1.5 | yes, open head | yes | derivations on any set of situations, first bullet |
| 0.4 | BooleanCircuitsAndBitArithmetic §4.3 | yes | yes | offset code on ⌈log₂(2m + 1)⌉ bits |
| 0.4 | BooleanCircuitsAndBitArithmetic §§7.2 and 7.3 | yes | yes | encodings, products, option code |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | views on any set of points, products, push-forward, pull-back, atoms |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | flats, (F_d), isometric pull-back |
| 0.7, 0.9, 9.2, 10.1, 10.2, 14.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices, d_p, (d) the plane; the zero function satisfies the four laws as stated there |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3 and 1.4 | yes | yes, for finitely many pins | N02 |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes | yes | every function of n bits over B₂ |
| 5.1, 5.2 | ExpanderGraphsPartII §2.1 (written as Layer 2 on the needs lines) | Layer 2 on main; §2.1 is the unit `additions/unique-neighbours-and-peeling.md` | yes | C01; R01 on the contract line |
| 5.1 | ExpanderGraphsPartII §3.3 (written as Layer 3) | Layer 3 on main, last unit 3.2; §3.3 is the unit `additions/unbalanced-random-bipartite-expanders.md` | yes | C01 |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, on main | yes | lower Poisson bound, for t ≤ 0, population in [0, 1] |
| 7.2 | ChernoffBoundsForBoundedSums §5.3 (written as Layer 5) | Layer 5 on main, last unit 5.2; §5.3 is the unit `additions/sub-gaussian-sampling-without-replacement.md` | yes | C01 |
| 7.4 | BooleanCircuitsAndBitArithmetic §§9.1 and 9.2 | yes | yes | `Tuple.sort` of keys carried by records, and its circuit |
| 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §9.2 | yes | yes | stable sorting circuit |
| addition §2.1 | ExpanderGraphsPartII Layers 1 and 2 | yes, on main | yes | N01 |
| addition §3.3 | ExpanderGraphsPartII §3.1; new §2.1 | yes | yes | 3.1 has K = n/(e³r⁴), A = r − 2, 2/3, as the unit's Check says |
| addition §5.3 | ChernoffBoundsForBoundedSums §5.1 | yes, on main | yes | convex comparison; the embedding is carried |

## Checks of the tools

Dependency check, output: `depcheck: 84 roadmaps, 335 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII` and `sections: 0 finding(s)`.

Three citations name sections that main does not have yet (ExpanderGraphsPartII §§2.1 and 3.3, ChernoffBoundsForBoundedSums §5.3): they are the three additions of this package. On main the two layers end at 3.2 and 5.2 and Layer 2 of ExpanderGraphsPartII has no unit, so the ids 2.1, 3.3 and 5.3 are the next free ones.

## Ownership

The shared objects of Layer 0 (scales, closeness, balance, encodings and calls, paid functions, workers, fast forms, stamps, frames) are also laid out in the design of the board package ArithmeticTensorProductFormulaPartIV, which is later in the merge order and has no README yet. This roadmap is the earlier owner, as its Scope section says; the later part cites these sections when it is packaged. ArithmeticTensorProductFormulaPartVI (open, earlier) owns none of them; its markets, quotes and frames are other objects (C03). No declaration of `Suggested.lean` or of the additions has the fully qualified name of a declaration in a roadmap that could be read. Ownership was checked against the roadmaps on main, the open pull requests whose files were given and the board packages of the family.

## Headline theorems and padding

Headlines: colour pairing (4.1 with 6.3(d)), exact radix reduction (7.1 with 7.5(e)), speed at a scale (14.1(a)), the speed class in every positive dimension (14.2(c), (e)). None is statable at the pins: neither library has circuits with a gate count, views, or dual-test prices (searched by object), and each is named in the module docstring with the carrier it lacks. Stating colour pairing or radix reduction without the gate bound would be a stand-in (property (i) of 4.1 alone is the existence of a bijection between equal fibres; the identity of 7.1 without sizes holds with a one-point guess space on valid calls). No padding: the file declares nothing.

## Verified sound

- README read whole (1091 lines); `Suggested.lean` read whole (0 declarations); the three units and nine declarations of `additions/` read whole.
- Targets read: 38 sections in 15 layers. Checks tested: 54 (47 of the README, 7 of the additions), all hold (one silent on a parameter, C02). T1 routes recomputed: all of Layers 0–3, 4.2, 5.1, 5.2, 6.1, 7.2, 7.5, 9.2, 10.1, 11.2, 14.1, 14.2.
- Library definitions opened and compared with the README: Scale and Large, Near and Coeff, Balance, Checks, Call and Tagged, Paid (eight rules), pole, railView, returnRail, socketView and Speed, Tip and Partition, Fast and its evaluation, pages, settings, sockets and Taggable, Frame, Pair, Chain and Valid with the orientation class, Market, Request, Quote, Key, Form, Sound, Offers and the stamp class, the speed class (k ≥ 2), and the three top-level lemmas of Speed/Assemble.lean. All agree with 0.1–0.9 and 14.1.
- Locators verified in the manuscripts: ATG 14 of 14 (Lemma 5.10 and Corollary 5.11 p. 17; Section 9 p. 34; Theorem 9.1 p. 35; Section 9.2 p. 37; Lemmas 10.2, 10.3 and Section 11 p. 50; Theorem 12.1 p. 55; Lemma 13.1 p. 57 and its proof p. 64; Lemma 14.1 and "Distributing the calls" p. 65; "Using the original rails" p. 66); OAI26 2 of 2 (Lemma 10.2 p. 47, Lemma 14.2 p. 71).
- Pinned declarations opened: `Nat.le_pow_clog`, `Nat.choose_le_pow_div`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `Real.one_sub_le_exp_neg`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `iIndepFun.mgf_sum`, `iIndepFun_pi`, `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `sampleWithoutReplacement`, `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn`.
- Sibling citations checked: 18 rows above, all found.
- Policy: no pull-request number, no `lemma`, no `set_option`, no machine path, every target has a locator; the pull request changes only the package folder and its reports.
- Filed text: 15 sections compared (the preamble and §§1–14 of board issue 40870, with "Why it matters"); departures: none. Statuses T1 and T2, the phrase "proved in the collection's Lean development" and the hypotheses of §§10, 12 and 14 are as filed; the citations of Parts IV and V are carried as Layer 0, as the supplier records of the package say; 10.1 is §10(c) moved; 7.2(b⁺) and 14.2(e) are additions beside the filed statements.

Source independence: 11 passages compared with 3 sources (ATG Lemmas 10.2, 10.3 and 14.1, Theorem 9.1, Sections 9.2 and 11; the docstrings of StampSpec, SpeedSpec, Euc/Frame, Balance and TripSpec in OAI26lib), none shared beyond the seven words of C04; largest share OAI26lib, 38 of 54 locators; contents compared with the module tree of OAI26lib under HeckeWeil/Flats and with the sections of ATG: independent (Layer 0 gathers twelve modules, Layers 5–7, 9–10 and 11–13 divide three folders by statement, and the order is forced by the needs lines).

Research link: The speed class is one input of the induction on the dimension by which the OpenAI collection obtains flats over ℚ; its manuscript counterpart is the acceleration theorem (OpenAI, Arithmetic tensor geometry, 2026, Theorem 9.1). Rests on the README Summary, ATG Section 9 and Goal.lean of OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and ATG, unrefereed, read at commit 25d68c0 of openai/math. Field: mathematics (circuits, combinatorics, tensor prices). No cited author or owner matches the pull request's author.

## Not verifiable

- The gate counts and widths marked T2 (1.1(d), 3.2(c′), 4.2, 5.2, 6.2, 6.3, 7.4, 7.5, 13.1): the library closes them by its own tactic and nothing was built here.
- The routes marked T2 of 6.2, 7.3, 7.4, 10.2(b), 12.1 and 13.2: read against the library's file and lemma names only; the steps inside Speed/Radix, Speed/Box and Speed/Assemble were not recomputed.
- Elaboration of `Suggested.lean` and of the supplier files with the additions appended: no Lean was run in this pass; the signatures were read against the pinned declarations.
- The design of ArithmeticTensorProductFormulaPartIV was not compared with Layer 0 definition by definition.

## Questions for the author

- none

## Doubts about the filed text

- none

## Source issues

- none

## For the human reviewers

- **Not tested.** The statuses "proved in the collection's Lean development" (6.3, 7.5, 10.2, 14.2) rest on OAI26lib read as text at commit 25d68c0; the README's Conventions say it was not built, and it was not built in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a44ecbb4dc3a063def707bfd655d1ac2eadbbfe3", "job": "RT-ArithmeticTensorProductFormulaPartVIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
