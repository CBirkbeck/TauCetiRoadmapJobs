<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7936291351 -->
Red team round 2 pass a (claude) of 5751f3d

Verdict: accepted

**Source independence:** 6 passages compared with 2 sources in this round (OAI26 §16; OAI26lib D/Flavor.lean), no wording shared beyond a seven-word technical phrase and forced formulas; largest share OAI26lib, about 60 of 61 locators; contents: OAI26lib is a folder of Lean modules with no chapter order, and the layer order is the one the Needs lines force (readings → maps → values → named statements → assembly): independent.

**Research link:** the headline 5.2 is the failure of the patch rule that ArithmeticTensorPricesPartII §8.1 (dyadic, the failure of the two-error crossing rule) and PlanarPricesInPositiveCharacteristic §§2.5, 3.3 (no exact resolution modulo m) build on, in the tensor-price programme of OpenAI (2026; OAI26lib FF/NoPatch.lean, D/Final.lean); this rests on the README and on the supplier READMEs.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines (patch rule, diagonal, sockets) and notions (readings, soups, hosts, kits) are carried by openai/math lean/OAI (Diagonal, FF/NoPatch.lean), which meets the published, personal and fit tests; field: combinatorics of tensor networks and circuit complexity, mathematics; no refereed source, none needed under the decision.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two format notes, none blocking. Every repair of round 1 is in place and introduced no error. A full second pass recomputed the Checks of every section and compared the 61 declarations of `Suggested.lean` with the README and with the supplier text of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1–2.5 at their open heads. It found nothing false, nothing overclaimed and no supplier citation that fails.

## Repairs of round 1

Neither pass of round 1 raised a finding. Each small correction and format note is checked below against the head.

| earlier item | repaired passage at this head | status |
|---|---|---|
| r1a C01 / r1b C01 (two short computations stated as targets in `Suggested.lean`) | `Suggested.lean` now has three theorems: `balanced_iff_exists_realises`, `not_hostDiagonal_and_phaseA_and_phaseB` and `not_patchRule`. `PortMap.Realises.unique`, `Host.value_eq_one_add_of_pinCount` and `Soup.signedCount` are gone. Conventions, "Formal statements" (line 26): "The pin form (3.1(a)) and the uniqueness half of the socket theorem (3.3(a)(ii)) are not stated there". 3.1 (line 248) and 3.3 (line 299) say the same, and so does the module docstring (lines 40–44). | repaired; no name of the README is now left undeclared (all 54 checked) |
| r1a C02 (DivisorClassesOnSurfacesOverFiniteFields named as if it existed) | Summary (line 3): "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make given named inputs"; Downstream consumers (line 510): "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" | repaired. The board holds a folder of that name with no accepted design, and the roadmap is not in the merge order, so "planned" is accurate |
| r1a C03 (Parts III, VIII–X cited as existing) | Conventions (line 25): "Parts II–X are planned roadmaps of their own … the part planned to write a route; the outlines … are those that PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 give"; "planned for Part N" in 1.4, 3.5, 4.1, 4.3 and 5.2 | repaired. PlanarPricesInPositiveCharacteristic §2.2 (route outline, steps 1–7) and §2.4 (route outline) do give the outlines |
| r1a C04 (5.1 Check matched (a) with all of PP §2.5) | 5.1 Check, line 480: "modulo m it is the second and third steps of the route of PlanarPricesInPositiveCharacteristic §2.5. The first step of the latter, from the patch rule at m to compression by (c_m), belongs to (b)." | repaired. At its head PP §2.5 has step 1 by (c_m), step 2 the two phases and step 3 the diagonal |
| r1a N01 (`Soup.Fast` docstring pointed to 1.4) | `Suggested.lean` line 335: "(README 4.2, as in ArithmeticTensorPricesPartII §8.1; its clauses on keys and charges are read in README 1.4)" | repaired |
| r1b C02 ((GA) vocabulary credited to PP) | 4.1 (GA), line 385: "In the words of OAI26lib (D/SeparatorGraded.lean: Recognize, Access, Query)" | repaired. PP §2.2(f) at its head uses none of the three words |
| r1b C03 (ownership sentence against 5.2) | Scope and ownership (line 523): "the failure of the patch rule for a reading given as a parameter, with its dyadic instance (Layer 5); its instance modulo m is PlanarPricesInPositiveCharacteristic §2.5, which 5.2 cites"; line 528: "§2.5 … cited by 5.2 as its instance modulo m" | repaired. Consistent with 5.2 (line 484) and filed §12(b) |
| r1b N01 (Layer 3 guide) | Line 16: "Layer 3 values in a reading: soups and hosts, local rules and the patch rule, sockets, kits and decks, slabs and compression, and looms" | repaired. Covers 3.1–3.5 |

No repair introduced an error. The deletions left no dangling reference: `signedCount`, `value_eq_one_add_of_pinCount` and `Realises.unique` occur in neither file. The headline list (lines 7–12) still names "Pins" and "Sockets", now as "two lemmas of the formats", which matches the file.

## N01 — The Notation defines gap = 10^900 and gap/10 = 10^899, but no later line uses the name

Conventions, "Notation" (line 22). The constants 10^1000 − 10^900 and 10^1000 − 10^899 are written out wherever they occur (4.2, the Check "Types A and B", and `Soup.SmallA`/`Soup.SmallB`). One option is to drop "gap"; another is to use it in 4.2.

## N02 — In the patch rule of 3.2 the letter L names a free bound, while the Conventions fix L = B(10⁶) at a scale

The definition of PR_φ (line 267, "for all L, H > 2M") follows ArithmeticTensorPricesPartII §8.1, which has the same clash, and the Lean binder `L : ℕ` in `PatchRule` is local, so nothing is wrong. A half-sentence ("L and H here are bounds, not the processor length of 1.3") would spare a reader the double reading.

## Verified sound

**Running table of `Suggested.lean`** (61 declarations read, in their sections). The only section variables are `(s : Scale)`, `{X : Type*}`, `{Y : Type*} (P : Presentation Y)`, `{V : Type*} (G : PortMap V)` (twice), `{s : Scale} (S : Soup s)`, `{s : Scale} (F : Host s)` and `{R κ V : Type*}`. None carries a hypothesis, so no binder can be lost. `IsDisk`, `totalArea`, `partitionFunction` and `balanced_iff_exists_realises` carry their `[Fintype V]` in their own signatures. I compared the elaborated types in the worker's signature listing with the README. I ran no Lean, since this brief allows none.

| declaration / target | context | instances tried | values on each side | result |
|---|---|---|---|---|
| `Reading.weight`, `modulus` (1.1) | none | e = −1, 0, 1, dyadic and mod 2 | 1/2, 1, 2; 0, 1, 0; μ = 2 both | as README; same match arms as OAI26lib D/Flavor.lean (`cash`, `modulus`) |
| `Reading.Expands` (1.1 Checks) | `[Fintype J]` | 3 as ((1,1),(0,1)); 3 as (0,1); empty J | dyadic 2+1 = 3 ✓, mod 2 fails (exponent 1); mod 2 3 ≡ 1 ✓, dyadic 1 ≠ 3; empty: x = 0, resp. m ∣ x | Checks true; body identical to D/Flavor.lean `Expands` |
| 1.1 API, mod m | — | a = 1, b = −1 | ω(1)ω(−1) = 0 < ω(0) = 1 | true |
| `Reading.Near` (1.2) | — | mod 3, 2.6; mod 2, (0, 1/2, 1); mod 4, sum 2; mod 1 | \|2.6 − 3\| = 0.4 (0.4-near, not 0.3); \|−1 − 2z\| ≥ 1; \|2 − 4z\| ≥ 2; \|1 − 1\| = 0 | all five Checks true; (b)(ii): 2^k·2^(−n) ≤ 2^(−l) iff k + l ≤ n; (b)(iii): 2^(−a)+2^(−b) ≤ 2^(−c) for a, b ≥ c+1 |
| `Scale` (1.3) | structure | t = 0: u = 2·10^5000, T = 2^(4·10^5000); T = f + 1 | 2uf ≤ u² < 2^(2u); T^f = 2^(4·10^10000) < 2^T; (10^5000)^f = 2^(f·16609.6…) > 2^(f+1) | route and Checks true; fields as AP2 §8.1 "Scales" |
| `Scale.IsWiring`, `Cables` (3.1) | `(s)` | `k.rev` = n − 1 − k | AP2: c_p(j,k) = c_p′(j, n−1−k); N·L/2 cables → 2^(n·N·L/2) wirings | true |
| `Scale.inputBits`, `argumentBits` (4.2) | `(s)` | count | L + 1; L + 1 + clog₂(D+1) + L·n | as AP2 "Hosts" (the bits of p, β, the digits of i, the bits of c) |
| `Derivable`, `IntDerivable` (1.4) | `{X}` | {0,…,4}, 3 digits; constant −1 | indicator ¬(b₂∧(b₁∨b₀)), one gate of 3 ≤ 4 args, cost 1; `testBit (−1) i` true for all i, a constant | Checks true; clauses as AP2 "Derivability" |
| `Presentation`, `bitSet`, `Fast`, `Easy`, `Emits` (1.4) | `{Y} (P)` | `Nat.clog 2 1` = 0; word presentation | length 0; indicator constant true | as AP2; Emits = "a sum of at most k point charges" |
| `PortMap`, `Connected` (Layer 2) | `{V} (G)` | empty V; stub (a,i) fixed | ReflTransGen vacuous ⇒ connected; relation symmetric since partner is an involution | as README |
| `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk` (2.1) | `{V}`, `[Fintype V]` | square in port order; order 0,2,1,3; reversed; b = ((v,0),(v,1)); b = ((v,0),(v,0)); b = ((v,0)); b = ((v,0),(v,0),(v,1)) | 1+0−1+1+0+1 = 2; 0+1−1−1+1+0 = 0; −2; flows (a,−a,0,0), areas 0 = 0; only flow 0; sums a, a | all six Checks of 2.1 true; `area (p :: l)` = Σ_{q∈l} wedge(p,q) + area l = Σ_{i<j} |
| 2.2 Checks | — | α = (01)(23), σ = (0123); α = (02)(13); path u–v–w | σα = (0 2), faces {0,2},{1},{3}, χ = 2; σα = (0 3 2 1), χ = 0; 2 arcs, 1 edge; {u,w} has no joining dart | true |
| 2.3 Checks | — | repeated names; empty map with K = 0; keys (2,2,0) and (0,0,2) | c = 0 ≤ 2 + 2k; 0 ≤ 0; block {u,v} lacks name 2; leaders u, w | true; definition as PP §2.2 "Cuts" for distinct names and K ≥ 1 |
| `Soup` and members (3.1) | `{s} (S)` | field by field against AP2 "Soups"; one added coordinate (threshold 0, empty-word presentation, no slots) | caps N·B(10^1000+10^20), sparsity N·B(10^1000−10^900), B(10^950) per key; type B cap N·B(10^1000−10^899); widths/costs B(1000)/B(10^200), B(30000)/B(10^600) | identical to AP2 §8.1; comparison paragraph true (validity 0 ≤ 0, sparsity +0, presentation of length 0 fast at cost 0) |
| `Host`, `pinCount`, `value`, `Fast` (3.1) | `{s} (F)` | C_0 = 0, C_1 = 1 | dyadic 1/2, mod 2 0 (PP §2.1 Check gives the same) | true; B(50), B(10^1200), \|F\| ≤ 1 as AP2 |
| 3.1(a) (README only) | — | valid μ has e(μ) ∈ [−D, 0] | Σ_i ω(−i)([i=0] + c_i) = ω(0) + S_φ = 1 + S_φ | true |
| `LocalRule`, `Small`, `partitionFunction`, `Piece`, `PatchRule` (3.2) | none | one vertex, weight −1, s = 0; weight 2; window at w ≥ 1 and w = 0; leg value ≥ 2^w | Z = −1 vs Σ 2^e ≥ 0; mod m, r = m − 1 copies of the empty piece; (−L+M)w < 0 < Hw; Z = 0 | Checks true; quantifiers and bounds identical to AP2 "Patch rule" (K, M > 0, L, H > 2M, large w, ≤ 2^(2w) pieces, ≤ 3s vertices, 1000(K+1)w, 1000w window); mod m: e_j = 0 and congruence, as PP §2.1(v). A natural M is equivalent to a real one: ⌈M⌉ only enlarges the upper bound (H+M)w and shrinks the window |
| `sockets`, `Balanced`, `PortMap.Realises` (3.3) | `{R κ V}` | (a,b),(b,a),(c,c),(c,c); (a,b),(b,a),(c,c),(d,d); a = b = c = 0, d = 1; unmatched (a,b) | ≥ 2 realisations; exactly 1; identity + (01),(02),(12) = 4; none | Checks true |
| `balanced_iff_exists_realises` (3.3(a)(i)) | `[Fintype V]` | κ off the diagonal / on it; V empty | ⇒ partner bijects κ-darts onto swap κ-darts; ⇐ match by rank, diagonal darts may be fixed; empty: both sides true | true as typed |
| 3.3(b), 3.4, 3.5 (README only) | — | full-kit socket reverse; empty family r = 0, j = 0; gate at c(τ) = 1, j = −1, −2; one-vertex slab; Δ = ℕ kit without records; loom without marks | reverse of ((k,h),(k′,h′)) is ((k′,h′),(k,h)); 1 not err-near 0 ⇒ l ≥ 0; 1/1 and 1/2/0; values 1, −1; bundle value 0; value 0 | all true; compression bounds as AP2 "Compression", modulo m as PP §2.1(iii) |
| 4.1 Checks | — | b = 0 in (PC); f(n) = B(10^24·32^n) | first clause on the four-stub vertex against the last clause; f(n)^32 = 2^(10^24·32^(n+1)·T) = f(n+1) | true; (CS) constant 1025^(32768a)(8a+1) = PP's 1025^(4096b)(4Q+1) at b = 8a, Q = 2a; (MS) parameters as PP §2.2(g) |
| `PhaseA`, `PhaseB`, `HostDiagonal` (4.2) | none | quantifier order; types A, B | T₀ first in PA, PB; host before soup in HD; caps differ by B(10^20 + 10^899) | as AP2 §8.1(a), (d), (e) and PP §2.4 (a_m), (d_m), (e_m) |
| 4.3 Check | — | classes per input | (I2): PC, OL, SR, CS; (I3): SR, MS | matches PP §2.4 route outline ((c_m) from 2.2(a), (b), (d), (e); (d_m) from (b), (g)) |
| `not_hostDiagonal_and_phaseA_and_phaseB` (5.1(a)) | none | μ = 2 and μ = m | 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μz\| | true as typed (1.3 supplies the scale) |
| `not_patchRule` (5.2) | none | dyadic, mod m | AP2 route steps 1–3; PP §2.5 | holds as far as the cited inputs; status as filed |

Counts: 61 declarations read; 21 numbered targets and sections (1.1–5.2, with 3.1(a), 3.3(a)(ii) and 5.1(b) as README targets) read in full; 46 Checks recomputed, all true; locators: OAI26 §16 verified (heading on printed p. 77, the running head of the next page reads 78), and OAI26lib D/Flavor.lean verified line by line. Pinned files opened: `Mathlib/Basic/Real/Basic.lean` and every other module of the header exist at the pin.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | nearness modulo 2 (cited in the text of 1.2, not on its *Needs:* line) |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | scales: f, T with 10^5000 ≤ f < T, T^f < 2^T; B(i), L, N, n, D |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | derivability with width and cost, two's-complement digits, fast presentations; fastness clauses of soups on keys and charges |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | flows exposed on distinct stubs, the area identity, disks |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | the four-dart maps of the patch rule on which cuts are taken |
| 3.1 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | soups (rows, exponents, weights, validity, value) and hosts with wirings and their value |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | local rules with weights in {−1, 0, 1}, partition function with legs, the patch rule (quantifiers over K, M, L, H, w; 2^(2w) pieces; widths 1000(K + 1)w and 1000w) |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | sockets, balance of configurations, kits with the assembly condition over a finite Δ; matching condition of the partition function |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | configurations, costs, weights, cost gates, bundle value, slabs, compression and the compression property (finite Δ, bounds B(1), 2^(B(t+100)), D) |
| 3.5 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | scales and processors with their bits for the labels of a loom |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | the maps to which the seven classes of PlanarPricesInPositiveCharacteristic §2.2 are applied |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | inputs (a), (d), (e) (host diagonal, Phase A, Phase B) with smallness and fastness of types A and B, fast hosts |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | inputs (a), (c), (d), (e) as the dyadic instances of the four inputs |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | inputs (a)–(e) and route steps 1–3; the failure of the two-error crossing rule |
| 1.2, 3.1, 3.2, 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes (open head, #7654) | yes | (i)–(v) and the API (integrality, composition of nearness) |
| 2.1, 2.2, 2.3, 3.5, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, flows on distinct stubs (signed areas, half of ours), limited/sparse maps, panels b ≥ 1, cuts K ≥ 1, amounts, (a)–(g) |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes | pieces; masks (f) |
| 4.2, 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | (a_m), (c_m), (d_m), (e_m) |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure at every m ≥ 2 |
| 2.2 | PlanarMaps §§1.1 and 1.2 | yes (main) | yes | combinatorial maps; connectedness asks for a dart |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes (main) | yes | minor models |

Both open suppliers come earlier in the merge order (lines 519 and 522; this roadmap is line 523). The package makes no supplier addition (`additions.json` is `{"additions": []}`), and the diff against main touches only the package folder.

Dependency check:

```text
depcheck: 70 roadmaps, 252 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 04079ef5c2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** The closest roadmaps are PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII, and both are cited for what they state. BooleanCircuitsAndBitArithmetic (merge order 544) and EdgeSeparatorsOfMinorSparseGraphs (545) come later and name this roadmap as a consumer of what they plan. This roadmap cites neither of them, so it has no upward edge. The 13 names that the citation resolver could not find are all declared in this `Suggested.lean`. The overlap listing shows no dropped id, no second copy and no shared addition. No fully qualified name is declared in a roadmap I can read.

**Policy.** No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no pull-request number and no machine path in the README or the Lean file. Every target has a locator, or says "written here" (2.2).

**Wording (part 1).** I compared 6 passages: OAI26 §16 against the Scope paragraph (they share the phrase "two tensors on the same external wire ends", a technical description of seven words, and nothing else), and D/Flavor.lean against 1.1 and the docstrings of `Reading`, `weight`, `modulus` and `Expands`, where only the forced formulas are shared. From earlier rounds, the comparison with the docstrings of Soup, Host, PatchSpec, Near, SoupFast and GrammarSocket stands, since those passages are unchanged.

Filed text: 13 sections compared; departures: none. The round-1 repair changed wording only: "planned" for the Parts and for DivisorClassesOnSurfacesOverFiniteFields, the (GA) attribution, and the ownership sentence. The filed headline §12(a) is still 5.1(b) with its status "given the named statements", and §12(b) is 5.2 with "holds as far as Parts II, III, V and VIII–X prove them". §5(d) is 3.1(a) and §7(a) is 3.3(a), both still README targets.

## Filed text

| filed section (board issue 40685) | where | status |
|---|---|---|
| §§1–4 | 1.1–1.4, Layer 2 | same (unchanged since round 1) |
| §5 incl. (d) pin lemma | 3.1 | same; (d) stays a README target |
| §§6–8 | 3.2–3.5 | same / reworded as in round 1 |
| §§9–10 | 2.3, 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(g); (GA) vocabulary now credited to OAI26lib |
| §11 | 4.2, 4.3 | same; "planned for Part N" |
| §12 | 5.1, 5.2, Scope | same, statuses as filed |
| §13 | Scope and ownership | same |

## Beyond the filed text

The same as in round 1: 5.1(a) stated on its own, the comparisons of 2.2, the API of 1.1 and 1.4, the claims of 3.5, and the Lean file. Nothing new was added in this round.

## Not verifiable

- OAI26lib modules other than D/Flavor.lean (PatchSpec, Soup, Host, Final, FF/NoPatch and the rest) are not in the local cache, and the sources service refused the raw GitHub URL. The Lean definitions were therefore compared with the supplier READMEs at their heads, not with those modules again. Round 1 compared them with the modules.
- That the closed terms of OAI26lib build without `sorry`: nothing was built.

## Source issues

- none

Source independence: 6 passages compared with 2 sources in this round (OAI26 §16; OAI26lib D/Flavor.lean), no wording shared beyond a seven-word technical phrase and forced formulas; largest share OAI26lib, about 60 of 61 locators; contents: OAI26lib is a folder of Lean modules with no chapter order, and the layer order is the one the Needs lines force (readings → maps → values → named statements → assembly): independent.
Research link: the headline 5.2 is the failure of the patch rule that ArithmeticTensorPricesPartII §8.1 (dyadic, the failure of the two-error crossing rule) and PlanarPricesInPositiveCharacteristic §§2.5, 3.3 (no exact resolution modulo m) build on, in the tensor-price programme of OpenAI (2026; OAI26lib FF/NoPatch.lean, D/Final.lean); this rests on the README and on the supplier READMEs.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines (patch rule, diagonal, sockets) and notions (readings, soups, hosts, kits) are carried by openai/math lean/OAI (Diagonal, FF/NoPatch.lean), which meets the published, personal and fit tests; field: combinatorics of tensor networks and circuit complexity, mathematics; no refereed source, none needed under the decision.

## For the human reviewers

- Licence: `Suggested.lean`'s `Reading`/`weight`/`modulus`/`Expands` agree in statement, and `Expands` in body, with openai/math lean/OAI/…/Diagonal/Flavor.lean (Apache-2.0); round 1 listed the same for `Soup`, `Piece`, `PatchRule`, `HostDiagonal`, `sockets`.
- Personal mathematics: the pull request's author (CBirkbeck) is not an author of the cited sources (OpenAI); no name matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5751f3de97a060f50404db3af027f3c8515ea921", "job": "RT-NoPatchRuleByDiagonalization~2a", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
