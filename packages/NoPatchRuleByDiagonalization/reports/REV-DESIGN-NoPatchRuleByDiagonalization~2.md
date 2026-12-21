<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41683#issuecomment-7923571088 -->
Review (claude) of 3d77636

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (docstrings of Near, Disk, GrammarKnit, PatchSpec, PatchLocal, Final, SoupFast, GrammarSpec, DSL in OAI26lib; the opening of OAI26 §16), none copied, the longest shared runs being three noun phrases of 7 to 9 words in the Scope paragraph on §16; largest share OAI26lib, 16 of 16 locator lines; contents compared with the module list of its folder D: independent (five layers regroup some twenty-five modules, in an order the needs lines force).

**Research link:** The README places the failure of the patch rule under the planar prices of PlanarPricesInPositiveCharacteristic and, dyadically, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormula, toward divisor classes on surfaces over finite fields and Ш over function fields; OpenAI (2026), FF/NoPatch.lean, states it formally. Rests on the README and the library text; the arithmetic chains were not audited.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Flavor, Near, Soup, GrammarSocket, Final and NoPatch files carry every headline and central notion. Field: mathematics (combinatorics, circuit complexity). No author matches the pull request's. The lowest rung is finite types, multisets, `ZMod` and `AddCircle`.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The second route of PlanarPricesInPositiveCharacteristic does not avoid the diagonal argument; it rests on its dyadic inputs.

   The last bullet of Downstream consumers (line 479) says that PlanarPricesInPositiveCharacteristic "also records a second route to these forms that avoids the diagonal argument". A reader takes from this that the end goals named in the Summary can be reached without anything this roadmap and its nine later parts prove, which would make the whole family optional for them. That is not so.

   At the head of its open pull request, PlanarPricesInPositiveCharacteristic says the opposite in three places. Its Conventions, "Two routes": 3.3 and what uses it "hold through either set of library inputs: those of 2.4, or those of ArithmeticTensorPricesPartII §8.1". Its 6.3: the second route goes through ArithmeticTensorPricesPartII §§9.2(b) and 2.3(b), and "This route rests on the inputs of ArithmeticTensorPricesPartII §8.1, the written one on those of 2.4". And the needs lines of ArithmeticTensorPricesPartII confirm the chain: 9.2 needs 9.1, which needs 8.4, which needs 8.3(a), which needs 8.2(c), which needs 8.1. The inputs (a)–(e) of §8.1 are the host diagonal, the two phases and the compression steps in the dyadic reading: the diagonal argument itself. So the second route avoids the reading modulo m, not the diagonal argument.

   The smallest change: replace the parenthesis by "(PlanarPricesInPositiveCharacteristic also records a second route to these forms, which does not use the reading modulo m and rests instead on the dyadic inputs of ArithmeticTensorPricesPartII §8.1)". Tested on the instance that refutes the original: the route of 6.3 there uses §9.2(b), hence §8.1(a)–(e), and no statement of its 2.4. The sentence is not in the filed text, so nothing else moves.

**Summary.** The four findings and the small correction of round 1 are all repaired, and the repaired passages survive a fresh adversarial pass; the definitions, the pin regrouping, the socket lemma and the diagonal agree with the library text at every sampled locator. One finding remains (P2): a sentence of the Downstream consumers says that PlanarPricesInPositiveCharacteristic has a second route to its planar forms "that avoids the diagonal argument", and that route rests on the dyadic inputs of ArithmeticTensorPricesPartII §8.1, which are the diagonal argument. There are four small corrections and one format note, none blocking.

## Round 1, finding by finding

- **F01 (the unique-realisation Check): repaired.** The Check of 3.3 now reads "With sockets (a, b), (b, a), (c, c), (d, d), a ≠ b and c ≠ d, the four sockets are distinct", and the instance a = b = c = 0, d = 1 is kept as the negative control "Coincident keys" with its four involutions. Recomputed: with a ≠ b, c ≠ d the only involution of the four darts matching every socket with its reverse is (0 1); at a = b = c = 0, d = 1 there are four (the identity and the transpositions of two of the ports 0, 1, 2).
- **F02 (integer weights): repaired.** 3.2 now reads "Define a *local rule*: a finite set of states, for every state and port a message, a pair of natural numbers, and for every state an integer weight. It is *small at width w* when … every weight lies in {−1, 0, 1}", and the rules of ArithmeticTensorPricesPartII §8.1 are said to be the instances with weights in {−1, 0, 1}. This is the carrier of OAI26lib, D/PatchLocal.lean (LocalRule, LocalRule.Small; OAI26lib lines 29–43 of that file's extraction).
- **F03 (Δ arbitrary): repaired.** 3.3 reads "Define a *kit* on b ≥ 1 terminals over a set Δ, finite or not", decks are "over a set Δ", 3.4 takes gates "read with Δ any set", and only a compression asks "a finite set Δ with #Δ ≤ B(1)". The added statement that a bundle value is a finite sum is correct (below).
- **F04 (panels with no terminal): repaired.** 2.1 reads "Define, for b ∈ ℕ, a *panel with b terminals*", with the supplier cited for b ≥ 1 and the one-vertex panel with b = 0 as a Check, which the Check of (PC) in 4.1 now points to.
- **C01 (which definitions take the reading): applied.** Conventions now says "The definitions of D that carry values or nearness take the flavour as a parameter; the scales, port maps, local rules and kits beneath them do not."

The repaired patterns were looked for in the rest of the design: every other Check with a uniqueness or "exactly" claim was recomputed (table below), and every other inherited carrier (soups, hosts, looms, cost gates, slabs, cuts, schemes) was set beside the filed text and the library; no further narrowing was found.

## C01 — Statement 1.2(b)(i) modulo m is already the second API bullet of PlanarPricesInPositiveCharacteristic §2.1.

That supplier states, under "API, proved here", that ε-nearness and δ-nearness modulo m compose to (ε + δ)-nearness, the integers adding; 1.2(b)(i) proves the same for every reading, and in the residue reading it is that bullet. 1.2 already says that the definition modulo m is §2.1(iv); one more clause ("and (b)(i) modulo m is the API of §2.1") tells an implementer that this case is cited, not proved twice. The same holds for "and they are integers" in 3.1(b), which is the first API bullet there.

## C02 — The Check "Why s > 0" of 3.2 gives a reason that holds in the dyadic reading only.

The Check ends "the rule with s = 0 allowed would be false", after an argument about powers of 2. Modulo m the clause s = 0 is harmless: a closed partition function Z is congruent to the sum of (Z mod m) pieces with no vertex, each of value 1 and exponent 0, and (Z mod m) < m ≤ 2^(2w) for large w, with all bounds on the pieces vacuous. So a reader of the residue reading is told s > 0 is forced when it is only inherited. Add "in the dyadic reading" to the last clause, and, if wished, the sentence on the residue case.

## C03 — The later parts are spoken of in the present tense, and none of them can be opened yet.

"Its route is written by Part II of this roadmap" (4.1, 4.3, 5.2, Conventions, Downstream consumers, Scope) reads as a pointer to an existing text. Parts II–X are filed targets; none is on main, in an open pull request or a package on the board. Say once, in Conventions under "Routes and named statements", that the later parts are planned and that until they exist the named statements rest on the supplier sections cited with them (which state them with locators and outlines). The sentences naming the part for each statement can stay.

## C04 — "Formal statements" in Conventions describes a companion Lean file that the folder does not have, and commits it to restating the suppliers' definitions.

At this stage there is no such file, so the paragraph (line 26) points at nothing. It also says the supplier definitions "are restated there", which decides in advance what the package may only decide headline by headline: the socket headline is statable with a multiset and an involution, while the diagonal needs soups, hosts, fastness and smallness with real bodies, which is more than the few simple definitions an acceptance file carries. Reword to say that the package states the headlines that are statable at the pins and names the others with the carrier each lacks.

## N01 — The first sentence of the Summary runs to about eighty words with two semicolons.

It would read more easily cold as two or three sentences (the surface goal; the function-field goal; the three roadmaps on zeros, rank and Ш).

## Verified sound

### Sources: the seeded sample

All fifteen sampled targets, and 4.1, were checked against OAI26lib at commit 25d68c0, by file and declaration (the README cites no line numbers; the line numbers below are of the worker's extractions).

| Target | Declarations opened | Result |
|---|---|---|
| 1.1 | D/Flavor.lean: Flavor, Working, cash, modulus, two_le_modulus, Expands (lines 15–47) | two constructors, residue with 2 ≤ m; weights 2^e and [e = 0]; expansion in ℝ, resp. all exponents 0 and a congruence in ZMod m: as stated |
| 1.1, list of places | reading splits searched in 75 of the 76 files of D | exactly two outside Flavor.lean: Clip.lean (expands_prod, line 312) and GrammarExpand.lean (line 407), as stated |
| 1.2 | D/Near.lean: Near, err, symm, mono, trans, trans_budget, sum, sum_budget, diag (lines 26–125) | quantifiers and the strict inequalities of (iii) as stated; the circle comparison is the README's own |
| 1.3 | D/Scale.lean: Scale, peak, gap, exists_large (lines 31–70) | horizon ≤ far < T, T^far < B 1; L = B(10⁶), n = B(peak), D = N²; the route is the library's (u ≥ max(t, 2f), T = 2^(2u)) |
| 1.4 | D/DSL.lean: Makes, Bit, Test, Digits, Codec, Easy, Fast, word, bool, fin, prod, pi, Makes.weaken (lines 44–173, 236); D/SoupFast.lean: Emissions, Emits (61–74) | one derivation for a set, one per digit; width max 4 w; slots ≤ k, amounts ≤ 2^k: as stated |
| 2.1 | D/Map.lean: Map, Env, env, Adj, Preconn, induce, Part; D/Disk.lean: wedge, area, totalArea, Flow, Disk, OpenLift, Limited, Panel (45–84); D/SeparatorSpec.lean: arcs, Sparse, cross (38–51) | Panel is defined for every b; area is Σ_(i<j) wedge; as stated |
| 2.2 | no locator claimed; objects as above | comparison written in the README; checked against the suppliers below |
| 3.1 | D/Soup.lean: Soup, Valid, val, pinCounts, val_by_pin, Paired, Host, pinCounts, val, val_eq_one_add (74–216) | as stated; the nonempty coordinate set is the difference the Comparison names |
| 3.2 | D/PatchLocal.lean: LocalRule, Small, Matched, partition; D/PatchSpec.lean: Piece, Bounds, CanExpand, PatchRule (36–83) | s > 0, c ≤ 2^(2w), both width bounds, expansion at every x: as stated |
| 3.3 | D/GrammarSocket.lean: Socket, InBal, sockets, Bal, Map.Match, tab_involutive, bal_tab, Map.Match.unique (149–257); D/GrammarKnit.lean: Knit, Kit (34–52, 154–156); D/GrammarProject.lean: Deck, Deck.full (312–338) | as stated; the type of coordinates is arbitrary |
| 3.4 | D/GrammarKnit.lean: Valid, Valid.nodup, Cfg, cost, CostGate, Accept, exponent, bundleValue; D/GrammarProject.lean: CostGate.coeff (436); D/GrammarSpec.lean: Slab, Small, value, Tiny, Compression, HasCompression (40–124) | as stated, including j ≤ 0, repeated indices, the record bound and finite coordinates in a compression only |
| 3.5 | D/PhaseALoom.lean: Loom, Woven, Weavable, Inputs, Checks, Valid, val (44–93) | as stated |
| 4.1 | D/DiskSpec.lean; D/SeparatorSpec.lean (Cut, SepScheme, HasSeparator, NameScheme, SumScheme, HasNames); D/SeparatorGraded.lean (Budget, Recognize, Access, Query, Amount, Numeric); D/MesoSpec.lean (MesoScheme, HasMeso); D/SeparatorConstruction.lean (HasSeparator.assemblyStep) | as stated; K = 1025^(4096·8a)·(8a + 1) |
| 4.2 | D/Final.lean: PhaseA; D/SoupFast.lean: PhaseB (116–119); D/Host.lean: Host.Fast, HostDiagonal (64–73) | thresholds first in the phases, host before soup with no threshold in the diagonal |
| 4.3 | Host.stepFlavor (D/HostSimulate.lean), PatchImpliesCompression.stepFlavor and assemblyStep (D/GrammarStep.lean), CompressionImpliesPhaseA.stepFlavor (D/PhaseA.lean), Recut.stepFlavor (D/PhaseBOutput.lean) | class arguments: (PC), (OL), (SR), (CS) for the second; (SR), (MS) for the third; none for the first and fourth |
| 5.1, 5.2 | D/Final.lean: diagonal_impossible, NoCrossing.assemblyStep (37–59); FF/NoPatch.lean: no_patch (23–35); Price/TensorHeight.lean: noCrossing (41–48) | as stated; no_patch supplies seven classes and four inputs |

OAI26 §16 begins on printed page 77 under the title the README gives, and its opening paragraphs are what the Scope paragraph describes, ending with Z(a) = Ẑ(a) + I (printed page 78). CONTENTS.md at the commit lists neither of the two write-ups the docstrings name.

### Adversarial pass

Values recomputed in this round; the repaired or added passages are marked †.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights | e = −1; a = 1, b = −1 | dyadic 1/2, residue 0; residue product 0·0 = 0 < ω(0) = 1; dyadic 2·1/2 = 1 | true, strict | none |
| 1.1 expansion | x = 3 with ((1,1),(0,1)) and with (0,1); empty J | 2 + 1 = 3 dyadic, exponent 1 refused modulo 2; 1 ≠ 3 dyadic, 3 ≡ 1 mod 2; empty sum 0 so x = 0, resp. m ∣ x | true | none |
| 1.2(a) circle | μ = 3, x = 2.6 | round(2.6/3) = 1, norm abs(2.6 − 3) = 0.4 > 0.3 | true | none |
| 1.2(b)(ii)–(iv) | modulus 4, two terms 1; modulus 2, chain 0, 1/2, 1; μ = 1 | abs(2 − 4z) ≥ 2 > 1; abs(−1 − 2z) ≥ 1 > 1/2 at a = b = c = 1; abs(1 − 1·1) = 0 | the three non-examples hold | none |
| 1.3 | f = 10^5000, u = 2f, T = 2^(4f); T = f + 1 | log₂ T^f = 4f² = 4·10^10000 < 2^(4f); f·log₂(f + 1) > 16609f > f + 1 | true | none |
| 1.4 | {0,…,4}; {0}; −1; widths 0 → 1 | clog₂ 5 = 3, indicator on 000…111 is 1,1,1,1,1,0,0,0 = ¬(b₂ ∧ (b₁ ∨ b₀)), one gate of 3 ≤ 4 inputs; clog₂ 1 = 0; every digit of −1 is 1; max(4,0) = max(4,1) = 4 | true | none |
| 2.1 areas | square in port order, order 0,2,1,3, reversed | 1+0−1+1+0+1 = 2; 0+1−1−1+1+0 = 0; −1+0+1−1+0−1 = −2 | true | none |
| 2.1 panel, b = 0 † | one vertex, four stubs; same with b = 1; empty map with b = 1 | u(d) = −u(d) at four stubs so u = 0 and 0 = area([]); ports 1–3 force 0 and the vertex sum forces u(v,0) = 0; no vertex for terminal 0 | panels, panel, not a panel | none |
| 2.2(a) | α = (0 1)(2 3) and (0 2)(1 3), σ = (0 1 2 3) | σα = (0 2)(1)(3), 1 − 2 + 3 = 2; σα = (0 3 2 1), 1 − 2 + 1 = 0; PlanarMaps §1.1 has the same figure eight with φ = (0 2) | true | none |
| 2.2(b) | path u–v–w | blocks {u,v},{w}: arcs (uv,w),(w,uv), one edge ≤ 100(2 + k); {u,w} induces no pair, not connected | true | none |
| 3.1(a) | cap 1, rows (e, weight) = (0, 1), (−1, −1), no charges | c₀ = 1 + 1 = 2, c₁ = −1; S = 3/2 dyadic, 2 modulo m; with C = (3, −1): F = 5/2, resp. 3 = 1 + S | true in both readings | none |
| 3.1 Checks | pins (0, 1); hypercube | 1/2 against 0; N·L/2 cables of n free bits, the pairing consistent since reversing twice is the identity | true | none |
| 3.2 local rules † | one state, weight 2; weight −1; out-of-range leg | closed value 2, small at no width; closed value −1, small at width 0; Z(x) = 0 when a number of x_i is ≥ 2^w | true | none |
| 3.2 "Why s > 0" | closed value −1, dyadic and modulo 3 | dyadic: −1 ≠ Σ 2^(e_j) > 0; modulo 3: two empty pieces give 2 ≡ −1 | dyadic only | C02 |
| 3.3(a) † | (a,b),(b,a),(c,c),(d,d) at (0,1,2,3) and at (0,0,0,1); (a,b),(b,a),(c,c),(c,c) | 1 involution; 4 involutions; at least the two named | true | none |
| 3.3(b) | paired socket ((k,h),(k′,h′)) | reverse is ((k′,h′),(k,h)); projections (k′,k) and (h′,h) | the assembly condition projects | none |
| 3.3–3.4 kit over ℕ † | Δ = ℕ, b = 1, no record; Δ = ∅ | no placement on a nonempty set, 0 configurations, bundle value 0; no gate exists on ∅ | consistent | none |
| 3.4 finiteness † | records r₀ (terminal 0), r₁; multiset {r₀, r₁, r₁} | balanced gives a realising map, one root gives distinct sockets, two copies of r₁ repeat the socket at port 0: not a configuration; at most 2² subsets | true | none |
| 3.4 empty family | r = 0, j = 0; c(τ) = 1, j = −1, −2 | left side 1, right side κ(0,0) ∈ {0,1}, and 1 is not err(n)-near 0 for n ≥ 1; κ = 1, 1 and 1/2, 0 | true | none |
| 3.4 slab | one vertex, terminal 0, weights 1, −1, bits 0, 1 | S(0) = 1, S(1) = −1 | true | none |
| 3.5 | no marked label; empty multiset; two inputs differing at p | 0 marked against N ≥ 1; weavable on the empty map, invalid; the marked label for p carries x(p) | true | none |
| 4.1 Checks | b = 0 on the one-vertex panel, M = 1; f(n) = B(10^24·32^n) | first clause: 1 passing labelling, last clause: 0; f(n)^32 = 2^(10^24·32^(n+1)·T) = f(n+1) | true | none |
| 4.2 | caps of types A and B; a soup with no rows and the cap of type A | ratio B(10^20 + 10^899) > 1; small of type A, not of type B | true | none |
| 5.1(a) | μ = 2 and 3, z = 0, 1 | 1/4 + 1/4 = 1/2; abs(1 − μz) = 1, 1 and 1, 2: never ≤ 1/2 | contradiction as stated | none |
| 5.2 | dyadic; m = 2, 3 | inputs from the two suppliers give HD, PA, PB; 5.1(a) excludes PR | true given the cited inputs | none |
| Downstream, second route | the route of PlanarPricesInPositiveCharacteristic §6.3 | uses ArithmeticTensorPricesPartII §9.2(b), which needs §8.1 through 9.1, 8.4, 8.3, 8.2 | false as written | R01 |

### Library declarations opened at the pins

`AddCircle.norm_eq` (`Mathlib/Analysis/Normed/Group/AddCircle.lean`: the norm of the class of x is abs(x − round(p⁻¹·x)·p), with no hypothesis on p), `round_le` (`Mathlib/Algebra/Order/Round.lean`), `norm_add_le` (`Mathlib/Analysis/Normed/Group/Basic.lean`), `Nat.clog` (`Mathlib/Data/Nat/Log.lean`), `ZMod` (`Mathlib/Data/ZMod/Defs.lean`), `Filter.atTop` (`Mathlib/Order/Filter/AtTopBot/Defs.lean`), `Int.testBit` (`Batteries/Data/Int.lean`), and `TauCeti.PermutationTriple.IsConnected` (`TauCeti/Combinatorics/PermutationTriple/Basic.lean`: n ≠ 0 and transitivity, so the empty port map is not connected there, as the Check of 2.2 says). Neither library has port maps, soups, cost gates, a patch rule or a host diagonal (searched by object).

### Suppliers

ArithmeticTensorPricesPartII was read at the head of pull request 6991 (571f6d5), PlanarPricesInPositiveCharacteristic at the head of pull request 7654 (36ed10d), PlanarMaps and LaplacianSpectraAndSpanningTrees on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | nearness modulo 2 |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | (iv); its API also has (b)(i) modulo m (C01) |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales; large scales only inside its route, step 2 |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | derivability, presentations, fastness, the point-charge clause |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps, stubs, the area identity |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | flows, sparseness, panels for b ≥ 1 |
| 2.2 | PlanarMaps §§1.1 and 1.2 | yes | yes | σ, α, φ = σα, the figure eight; connectedness with at least one dart |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | disjoint connected branch sets with an edge between adjacent ones |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | arcs, connected partitions, the one-vertex Checks |
| 3.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups (coordinates may be empty), hosts, wirings |
| 3.1 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | (i), (ii) |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | rules with weights in {−1, 0, 1}; the patch rule and its bounds |
| 3.2 | PlanarPricesInPositiveCharacteristic §§2.1 and 2.3 | yes | yes | (v); pieces; masks (f) |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | kits over a finite Δ, the assembly condition, balance |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | configurations, gates, slabs, compression |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | (iii) |
| 3.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | processors and inputs |
| 3.5 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments and tests |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a)–(g), with the same constants |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps and derivability |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | (a), conclusions of (d), (e) |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | (a_m), (d_m), (e_m) |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | (a), (c), (d), (e), without class hypotheses |
| 4.3 | PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 | yes | yes | classes; (a_m), (c_m), (d_m), (e_m) |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inputs; (b) and route step 1 for the crossing form |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure at every m ≥ 2 |

No needs line lists another roadmap's sections after a bare opener; every list carries §§. No supplier addition is declared and none is needed; there is no gap. The citation of the filed text's "PlanarPrices §§1, 2, 3" follows the same text to §§2.1–2.5 and Layers 3–4 of PlanarPricesInPositiveCharacteristic as it is numbered now.

Dependency check:

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 241 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Duplication and ownership

Searched main and the open heads by object ("patch rule", "cost gate", "host diagonal", ε-nearness): only ArithmeticTensorPricesPartII and the pull request of PlanarPricesInPositiveCharacteristic state them; RankTestsAndBlockApproximation's nearness is of tuples over a repertoire, another object. No pull request changes this roadmap, drops an id it cites, or adds a second copy; no id is cited that only a revision defines.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation and ArithmeticTensorPrices (main; its two open revisions were searched for the objects above and have none); the reading modulo m, its inputs and the failure at m belong to PlanarPricesInPositiveCharacteristic §§2.1, 2.4, 2.5, the port-map vocabulary and the seven classes to its §2.2, the dyadic objects and inputs to ArithmeticTensorPricesPartII §8.1, all cited here; this roadmap owns the reading as a parameter, the widened carriers, sockets, decks, looms, the pin regrouping and the conditional assembly; nothing is shared with the other two.

### Completeness, headlines and downstream use

Every section has a needs line, a locator (2.2 says it has none and why) and Checks that test something. The layers are named by their mathematics and their order is forced by the needs lines (readings before values, values before the phases, the phases before the diagonal). This lane does not elaborate: elaboration is not available, there is no Lean file in the folder, and no one-tactic probe was run. The headline theorems of the Summary are the diagonal with the conditional failure (5.1), the failure in every reading (5.2), the pin form (3.1(a)) and the socket lemma (3.3(a)).

Downstream use: conditional failure (filed §12(a); 5.1(b)), 6 clauses: reading → 1.1; PR_φ → 3.2; CP_φ → 3.4; five classes → 4.1 and PlanarPricesInPositiveCharacteristic §2.2; four inputs → 4.3; one scale beyond both thresholds and the contradiction → 1.3, 1.2(b)(i), (iv), 4.2.

Downstream use: failure in every reading (filed §12(b); 5.2), 4 clauses: dyadic or modulo m ≥ 2 → 1.1; dyadic inputs → ArithmeticTensorPricesPartII §8.1(a), (c), (d), (e) through 4.3(a); failure modulo m → PlanarPricesInPositiveCharacteristic §2.5 through 3.2; assembly → 5.1(a).

Downstream use: the named statements the later parts prove (plan's consumers), 3 clauses: each class → 4.1 with its supplier statement; each input with its class hypotheses → 4.3; the objects in their statements → 1.4, Layers 2 and 3.

### Copyright and scope

Source independence: 10 passages compared with 2 sources (docstrings of Near, Disk, GrammarKnit, PatchSpec, PatchLocal, Final, SoupFast, GrammarSpec, DSL in OAI26lib; the opening of OAI26 §16), none copied, the longest shared runs being three noun phrases of 7 to 9 words in the Scope paragraph on §16; largest share OAI26lib, 16 of 16 locator lines; contents compared with the module list of its folder D: independent (five layers regroup some twenty-five modules, in an order the needs lines force).

Research link: The README places the failure of the patch rule under the planar prices of PlanarPricesInPositiveCharacteristic and, dyadically, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormula, toward divisor classes on surfaces over finite fields and Ш over function fields; OpenAI (2026), FF/NoPatch.lean, states it formally. Rests on the README and the library text; the arithmetic chains were not audited.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Flavor, Near, Soup, GrammarSocket, Final and NoPatch files carry every headline and central notion. Field: mathematics (combinatorics, circuit complexity). No author matches the pull request's. The lowest rung is finite types, multisets, `ZMod` and `AddCircle`.

### Filed text

| Filed section (board issue 40685) | Where | Status |
|---|---|---|
| §1 readings, nearness, list of places | 1.1, 1.2 | same; nearness modulo m also cited: PlanarPricesInPositiveCharacteristic §2.1 |
| §2 scales | 1.3 | cited: ArithmeticTensorPricesPartII §8.1 for the definition; the lemma same |
| §3 bit language | 1.4 | cited for derivability and presentations; easy functions and emissions same |
| §4 port maps | Layer 2 | cited: ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.2 (flows there take values in ℚ² and are exposed on distinct stubs); panels for every b same (corrected in round 1) |
| §5 soups and hosts | 3.1 | cited for the data (coordinates may be empty there; the Comparison is the filed one); values and (d) same |
| §6 local rules, patch rule | 3.2 | same |
| §7 sockets, kits, decks, slabs, compression | 3.3, 3.4 | same; the heat is carried as "kit with heat" |
| §8 looms | 3.5 | same |
| §9, §10 classes | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(g) |
| §11 inputs | 4.2, 4.3 | same, statuses as filed |
| §12 failure | 5.1, 5.2 | same, statuses as filed |
| §13 manuscripts | Scope and ownership, References | reworded |

Filed text: 13 sections compared; departures: none.

## Beyond the filed text

The API and Checks of 1.1–1.4; 2.1(a) and the Checks of Layer 2; 2.2 as proved comparisons; the Checks of Layer 3; the finiteness of bundle values; the finiteness and uniqueness statements on looms; 4.2(b) and 4.3(a)–(b); 5.1(a) as a separate statement; the sentence on the second route of PlanarPricesInPositiveCharacteristic (R01).

## Not verifiable

- Lean elaboration and the one-tactic probe: not available in this lane, and the folder has no Lean file.
- "Exactly two proofs of D" (1.1): confirmed in 75 of the 76 files. D/DSLRealize.lean could not be read: the sources service returns it as an unrecognised file at the cited commit. No request was filed for it, since no statement rests on it.
- The chains from the failure of the patch rule to the arithmetic end goals of the Summary were read only as far as the cited supplier sections; they are carried as filed.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K is polynomial in the shrink parameter; it should say exponential, the construction giving 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- Licence: the repository's LICENSE is Apache-2.0; the Lean files cited carry no header. No Lean file is delivered at this stage; if the package restates library declarations, their names and statements should be compared with lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3d77636cdc40d2b0867cb6a9157a0da392991ef6", "job": "REV-DESIGN-NoPatchRuleByDiagonalization~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
