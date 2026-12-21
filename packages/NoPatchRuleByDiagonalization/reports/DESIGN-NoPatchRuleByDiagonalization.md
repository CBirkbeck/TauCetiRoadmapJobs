# Design report: NoPatchRuleByDiagonalization

Job DESIGN-NoPatchRuleByDiagonalization. Deliverables: `design/README.md`, `design/plan.json` (16 targets, one per README section), `sources.toml` (cited_for moved to the README's section ids; notes brought up to date). The specification is the filed text of board issue #40685 (`filed.md`); the triage is `target.md`.

## What the design covers

The roadmap is Part I of the ten filed parts of the diagonal argument by which the patch rule fails, for a reading φ that is dyadic or modulo an integer m ≥ 2. Five layers, as filed:

- **Layer 1** (filed §§1–3). 1.1 readings: exponent weight, modulus and expansion, with the filed list of the places where the reading acts. 1.2 nearness in a reading: (a) the comparison with the norm of Mathlib's `AddCircle` μ_φ, proved via `AddCircle.norm_eq` and `round_le`; (b) the calculus (i)–(iv), with the route in full. 1.3 arbitrarily large scales, route in full. 1.4 the bit language: derivability and presentations are cited from ArithmeticTensorPricesPartII §8.1. Easy functions, emissions and the standard presentations are defined here, with their monotonicity.
- **Layer 2** (filed §4). The vocabulary of port maps is cited (ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.2). 2.1 proves the facts of the area identity that the filed Check uses: boundary sums, the one-vertex disk and the empty map. 2.2 turns the two filed comparisons into proved statements: with combinatorial maps (PlanarMaps §§1.1–1.2), which needs V nonempty, and with minors (LaplacianSpectraAndSpanningTrees §11.3).
- **Layer 3** (filed §§5–8). The values of soups and hosts in a reading and their regrouping by pins (3.1). The patch rule PR_φ (3.2). Sockets, balance and realisation, the heat, and decks with their full kits (3.3). Gate coefficients, bundle values, compressions and CP_φ (3.4). Looms (3.5). Each value is defined once with φ as a parameter, and its two instances are proved against AP2 §8.1 and PP §2.1(i)–(v).
- **Layer 4** (filed §§9–11). 4.1: the seven classes are cited from PP §2.2(a)–(g), each with the Part that writes its route. 4.2: PA_φ, PB_φ and HD_φ as named statements, their instances, and the pin form of the diagonal. 4.3: (I1_φ)–(I4_φ) as named statements with the class hypotheses of the library's terms, and both directions of their relation with the supplier inputs.
- **Layer 5** (filed §12). 5.1 has (a) the diagonal (HD_φ, PA_φ and PB_φ do not all hold) and (b) the conditional failure, both with routes in full. 5.2 is the failure in every reading, from the inputs that AP2 §8.1 and PP §2.4 state. Filed §13 goes to Scope and ownership and References.

The design writes routes in full for 1.1–1.4, 2.1, 2.2, 3.1, 3.3, 3.5, 4.2, 4.3(a)–(b) and 5.1. Layer 4's named statements carry exact statements and the Part that writes each route.

**Ownership against open pull requests.** `roadmaps overlaps` on ArithmeticTensorPricesPartII (#6991) and PlanarPricesInPositiveCharacteristic (#7654):

- no other pull request changes either;
- neither drops a section id;
- no notion is defined only by an open revision.

Their closest neighbours are each other, ArithmeticTensorPrices, SpectralPointsOfPlacedTensors and RankTestsAndBlockApproximation (#7661); apart from AP2 and PP themselves, the design cites none of them. `roadmaps grep --readme-only` for "patch rule", "soup", "loom", "host diagonal" and "full kit" over main and the open roadmap pull requests matches only #6991 (AP2) and #7654 (PP, which also edits ArithmeticTensorPrices). The one other hit is a test string in a script.

Three board designs not yet in the merge order touch the vocabulary. Triage D5 makes them comparisons, so the README does not cite them:

- BooleanCircuitsAndBitArithmetic §1(c): derivability is circuit size over the basis of all Boolean functions of at most max(4, w) arguments. 1.4 states this in words.
- LocalCertificationOfGraphProperties §§1, 12: port maps with k ports; name and sum schemes.
- EdgeSeparatorsOfMinorSparseGraphs §1: k-sparsity as minor-sparsity. 2.2(b) proves the comparison with minors, against LaplacianSpectraAndSpanningTrees §11.3.

Each can cite 2.2 or 1.4 when it is placed.

## Adversarial-pass table

Each statement was tried on the instances below. Every value was computed by hand from the definitions.

| Statement | Instances tried | Computed values / outcome |
|---|---|---|
| 1.1 ω_φ(0) = 1, ω_φ ≥ 0, μ_φ ≥ 2 | dyadic; m = 2, 3 | 2^0 = 1, [0 = 0] = 1; μ = 2, 2, 3 |
| 1.1 product of weights modulo m | a = 1, b = −1, m = 2 | ω(1)ω(−1) = 0·0 = 0 < ω(0) = 1: strict, as stated; dyadic 2·(1/2) = 1 = ω(0) |
| 1.1 expansions | x = 3 | dyadic ((1,1),(0,1)): 2 + 1 = 3 ✓; modulo 2 not (exponent 1). (0, 1) modulo 2: 3 ≡ 1 ✓; dyadic 1 ≠ 3 |
| 1.1 empty family | x = 0, 4, 5 at m = 2 | dyadic only 0; modulo 2: 0 and 4 expand, 5 does not |
| 1.2(a) circle | m = 3, x = 2.6 | round(2.6/3) = 1, norm |2.6 − 3| = 0.4: 0.4-near, not 0.3-near |
| 1.2(b)(i) | modulo 2: 0 ~ 1/2 ~ 1, both 1/2 | composite 1-near: |−1 − 2·0| = 1 ✓ |
| 1.2(b)(ii) | k = 1, n = 3, l = 2: two terms 1/8-near | sum error ≤ 1/4 = err(2) ✓. Modulo 4, k = 0, n = l = 0: two terms 1-near give 2, not 1-near 0 (|2 − 4z| ≥ 2): the count is needed |
| 1.2(b)(iii) | a = b = c = 1 at modulus 2 | 0 not 1/2-near 1 (|−1 − 2z| ≥ 1): fails without c < a. a = b = 2, c = 1: 1/4 + 1/4 = 1/2 ✓ |
| 1.2(b)(iv) | μ = 2, z = 0, 1; μ = 1 | |1 − 0| = 1, |1 − 2| = 1: sharp. μ = 1, z = 1: 0, so m = 1 is excluded |
| 1.3 large scales | t = 0; non-scale T = f + 1 | u = 2·10^5000, T = 2^(4·10^5000): T^f = 2^(4·10^10000) < 2^T. T = f + 1: T^f ≥ 2^(16000·f) > 2^(f+1) |
| 1.4 standard presentation | {0, …, 4}; {0} | 3 digits, image indicator ¬(b₂ ∧ (b₁ ∨ b₀)) (complement 101, 110, 111). 2 digits not injective. Nat.clog 2 1 = 0 |
| 1.4 two's complement | −1 | every Int.testBit is 1; a sign–magnitude reading gives another word |
| 1.4 monotonicity | width 4 → w′, cost k → k′ | gate arity ≤ max(4, w) ≤ max(4, w′); amounts ≤ 2^k ≤ 2^(k′); lengths #I ≤ k ≤ k′ |
| 2.1(a) boundary sums | one vertex, b = four stubs; two vertices with ports 0 paired, b = the two ports 1 | Σ = vertex sum = 0. Ports 2, 3 vanish; u(v,1) = −u(v,0), u(w,1) = u(v,0): Σ_b = 0 ✓ |
| 2.1(b) one vertex | values (1,0),(0,1),(−1,0),(0,−1) | port order area 2; order 0,2,1,3 area 0 + 1 − 1 − 1 + 1 + 0 = 0: not a disk along it |
| 2.1(c) empty map | — | no vertex, no dart, no arc: connected, disk, k-sparse |
| 2.2(a) combinatorial map | α = (0 1)(2 3) and α = (0 2)(1 3), σ = (0 1 2 3) | faces {0,2},{1},{3}: χ = 1 − 2 + 3 = 2. One face (0 3 2 1): χ = 0. Empty map: no dart, not connected in PlanarMaps §1.2 |
| 2.2(b) minors | path u – v – w | blocks {u,v},{w}: arcs ({u,v},{w}), ({w},{u,v}); one edge. {u,w} induces no link: not a partition into connected blocks. Edges = arcs/2 ≤ 100(#s + k) |
| 3.1(a) regrouping | rows r₀ (e 0, weight 1), r₁ (e −1, weight −1), cap 1, no charge | valid ∅, {r₀}, {r₁}; S = 1 + 1 − 1/2 = 3/2; c₀ = 2, c₁ = −1, Σ ω(−i)c_i = 3/2 ✓. Host with C₀ = 3, C₁ = −1: F = 5/2 = 1 + S ✓ |
| 3.1(b) instances | same soup modulo 2; host C₀ = 0, C₁ = 1 | S = c₀ = 2. F = 1/2 dyadic, 0 modulo 2; the constant weight 1 would give 1 |
| 3.1 wirings | N processors, L cables each, n bits | N·L/2 cables, 2^(n·N·L/2) wirings |
| 3.2 PR_φ instances | modulo m window; s = 0 | e_j = 0, (−L + M)w < 0 < Hw since L > 2M. One vertex, weight −1: −1 ≠ Σ 2^(e_j)·1 ≥ 0 |
| 3.3(a) balance ⇔ realisation | sockets (a,b),(b,a),(c,c),(c,c); with (d,d) in place of one (c,c); lone (a,b) | 2 realisations (stubs or 2↔3); exactly 1; none (the partner would carry (b,a); not a stub since a ≠ b) |
| 3.3(b) full kit | a pair of realised full-kit darts | reverse of ((k,h),(k′,h′)) is ((k′,h′),(k,h)): deck sockets reversed, messages swapped |
| 3.4 compressions | empty family r = 0, j = 0 | left 1, right κ_φ(0,0); 1 not err-near 0, so every gate accepts (0,0), every l(δ) ≥ 0 |
| 3.4 coefficients | c(τ) = 1, j = −1, −2 at modulus 2 | exponent 0: 1 and 1; exponent −1: 1/2 and 0 |
| 3.4 one-vertex slab | four stubs, terminal 0, states ±1 with bits 0, 1 | panel (flows exposed on (v,0) vanish, area 0 = 0); value 1 at x = 0, −1 at x = 1 |
| 3.5 looms | no marked label; empty multiset | value 0 (N ≥ 1 marks needed); ∅ weavable, valid nowhere. Two inputs differ at p: the mark for p carries x(p) |
| 4.1 (PC) needs b ≥ 1 | b = 0, nonempty panel | last clause forbids every passing labelling, first clause asks for one: contradiction |
| 4.1 (MS) budget | f(n) = B(10^24·32^n) | f(n)^32 = 2^(32·10^24·32^n·T) = f(n + 1); f(0) = 2^(10^24·T) ≥ 4096 |
| 4.1 (CS) constant | the library's term, a = 1 | Q = 2a, b = 8a: K = 1025^(32768a)·(8a + 1); at a = 1, 1025^32768·9 (exponential, the header says polynomial) |
| 4.2(a) instances | dyadic; modulo m | substitution of 1.2 and 3.1(b) gives AP2 §8.1(a), (d), (e) and PP §2.4 (a_m), (d_m), (e_m) word for word |
| 4.2(b) pin form | C_i = [i = 0] + c_i at x | 3.1(a) in each reading with the same host and input |
| 4.2 types A/B | fastness; caps | B(1000) ≤ B(30000), B(10^200) ≤ B(10^600). Caps differ by B(10^20 + 10^899) |
| 4.3(a)/(b) | inputs with and without class hypotheses | dropping hypotheses weakens; the classes discharge them |
| 5.1(a) diagonal | errors 1/4 + 1/4 | 1/2-near and u = 1 + u′ forces 1/2 ≥ 1: contradiction; at modulus 2, z = 1: |1 − 2| = 1 > 1/2 |
| 5.1 quantifiers | host chosen after the soup | A depends on F, B on A: the host must precede the soup |
| 5.2 every reading | modulus 2 | dyadic and modulo-2 patch rules differ (3.2 Check: weight ω(−1) 1/2 vs 0) and both fail |

## Notions moved down

None. No notion of this roadmap belongs to an earlier roadmap that lacks it: every dyadic object is already in AP2 §8.1, and every residue object, class and port-map notion is already in PP §2.

## Proposed Part IIs

None beyond the filing. The filed text divides the argument into Parts II–X. The design names, in each section and under Downstream consumers, which Part writes which route. plan.json lists Parts II–X as consumers under the names NoPatchRuleByDiagonalizationPartII…PartX; none is a package yet.

## Gaps

None. Every prerequisite is in Mathlib at the pin or in a roadmap that precedes this one in the merge order.

## Sources

- **OAI26lib**, openai/math at commit 25d68c0, folder lean/OAI. Read through the sources service:
  - every file the README's Locator lines name;
  - the files of the library's terms;
  - SpectralPrices/NoPatch.lean, ExtendedRiemannHypothesis/Price/TensorHeight.lean and CONTENTS.md.

  Every declaration named in a Locator line was found at that commit. Two needed a closer look: `Patch.Piece.Bounds` is a structure in nested namespaces, and `heat` is a field of `Knit`.
- **OAI26**, paper.pdf at the same commit: §16 begins on printed page 77, and its content matches filed §13.
- **Sources not readable:** none. No needs-references file was written.
- **Not checked exhaustively:** that the two proofs D/Clip.lean and D/GrammarExpand.lean are the only proofs of D that split by the reading (filed §1(d)). Both splits were seen. Among the 36 library files fetched for this design (34 of them in D), only those two mention the dyadic or residue case or split on the flavour; Flavor.lean defines the weight and modulus by cases. The other 42 files of D were not read.

## Dependency check

Output of `gate --candidate design/README.md --only NoPatchRuleByDiagonalization --order merge-order/ORDER.txt --content <content checkout>` (exit 0):

```
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

Output of `gate --sections design/README.md --name NoPatchRuleByDiagonalization --content <content checkout>` (exit 0):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks, all clean:

- `roadmaps resolve design/README.md`, against main 73c82ec and 416 open roadmap pull requests: no cross-roadmap citation and no Lean name found nowhere.
- `signs design/README.md`: 0 problems.
- `sources check sources.toml`: 0 problems.
- The saved READMEs of AP2 and PP are byte-identical to `roadmaps show` at the end of the job.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, owned elsewhere, notation | Summary; Conventions; Scope and ownership | reworded. The T1/T2/T3 statuses become "Route detail: in full" and "named statement … Part N". The vertex-finiteness convention is carried without its line locator |
| §1 The two readings: (a) readings; (b) nearness and the circle; (c) lemma (i)–(iv) with route; (d) where the readings differ; Check | 1.1 (a), (d), Checks; 1.2 (b) definition, (a) the circle as a proved statement, (b) the calculus with the filed route | reworded. Every clause carried, including the Parts VIII–X sentence and the m = 2 witness. The dyadic and modulo-m nearness are also cited (AP2 §8.1, PP §2.1(iv)) |
| §2 Scales: definition, lemma, route, Check | 1.3 | reworded. The definitions are cited: ArithmeticTensorPricesPartII §8.1. Lemma, route and Check same |
| §3 The bit language: (a) derivability; (b) presentations, easy, fast, standard presentations; (c) emissions | 1.4 | reworded. Derivability, presentations and fastness are cited: ArithmeticTensorPricesPartII §8.1, with the filed circuit-size reading kept in words. Easy, emissions and standard presentations same. "Calculus is Part IV" carried |
| §4 Port maps: (a) maps, environments, connectedness, induced maps, partitions, comparison with PlanarMaps §1.1; (b) flows, area, disk, open lifts, limited; (c) panels; (d) arcs, sparseness, cut size, comparison with minors; Check | Layer 2 intro and Conventions (definitions); 2.2(a), (b) (comparisons); 2.1(b), (c) (Check) | definitions cited: ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. Comparisons reworded into proved statements; Check same. "A panel is limited by 0 (Part II)" cited: PlanarPricesInPositiveCharacteristic §2.2(b) |
| §5 Soups and hosts: (a)–(c) definitions; (d) lemma and route; modulo m; nonempty coordinates; Check | 3.1 | reworded. Rows, validity, sparsity, smallness, fastness, hosts and wirings are cited: AP2 §8.1. Values, (d), the modulo-m values, the comparison and the Checks same |
| §6 Local rules and the patch rule: (a) rules, partition functions; (b) patches, pieces; (c) PR_φ, weights comparison; Check | 3.2 | reworded. Rules are cited: AP2 §8.1; pieces are cited: PP §2.3. PR_φ, the comparison and the Check same; "PP §1(a)(5)" corrected to PP §2.1(v) |
| §7 Records, kits, decks, slabs, compression: (a) sockets with lemma; (b) kits (heat); (c) gates, κ_φ, bundle value; (d) decks, full kit, lemma; (e) slabs; (f) compression, CP_φ; comparison paragraph | 3.3 ((a), heat, (d)); 3.4 ((c), (e), (f), comparison) | reworded. Kits, configurations, gates and slabs are cited: AP2 §8.1; heat as "kit with heat". Lemma (a) and the full-kit lemma same; message variables renamed (h, h′) to avoid clashing with the involution. "PP §1(a)(3)" corrected to PP §2.1(iii) |
| §8 Looms | 3.5 | same. The finiteness, N marks and one input are added (Beyond) |
| §9 Classes (OL), (SR), (NS), (PC); Check b ≥ 1 | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d). The Parts naming the routes and the Check carried |
| §10 Cuts and (CS); grades and (GA); (MS); Check | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(e)–(g). The (CS) constant remark, the grade vocabulary, the (MS) clause and the budget Check carried |
| §11 PA_φ, PB_φ, HD_φ; (I1_φ)–(I4_φ); "these are AP2 §8.1(a), (c), (d), (e) with class hypotheses" | 4.2 (definitions, instances); 4.3 (named statements, relations (a), (b)) | reworded; statements and Parts same. "PP §1(b)" corrected to PP §2.4 |
| §12(a) Conditional failure, route; Check | 5.1(b), with the diagonal split out as 5.1(a); route and Checks same; the class Check is in 4.3 | reworded |
| §12(b) Unconditional forms | 5.2 (statement in every reading, its status "holds as far as" Parts II, III, V and VIII–X); the crossing form cited: ArithmeticTensorPricesPartII §8.1 | reworded. Status carried as filed; "PP §1(c)" corrected to PP §2.5 |
| §13 The manuscripts | Scope and ownership (last paragraph); References [OAI26] | moved |
| "Not in this entry" | Scope and ownership, last bullet; Downstream consumers | moved |

No filed section is NOT CARRIED.

How the cited forms differ from the filed text:

- **PP §2.2 panels** ask b ≥ 1. Filed §4(c) and the library's Panel allow b = 0. Every use (slabs, kits, (PC)) has b ≥ 1, so nothing changes.
- **PP's sparseness** quantifies over every connected partition and every finite set of parts. The filed version is over finite I and s ⊆ I. They are equivalent: restrict to the parts that occur, or extend by empty parts.
- **AP2 §8.1's soups** need not have a coordinate. Carried as the comparison of 3.1, as filed.
- **AP2's local rules** carry the weight bound; the filed text puts it in smallness. Carried as the comparison of 3.2, as filed.
- **AP2's kits** have no heat. Carried as the comparison of 3.4, as filed.

## Beyond the filed text

- 1.1: the API, including ω modulo m being supermultiplicative and not multiplicative, the closure of expansions under sums, and the residue congruence. Checks: 3 in the two readings at modulus 2; the empty family.
- 1.2: (a) is proved as a statement with a route, through `AddCircle.norm_eq` and `round_le`; the filed text has it as a remark. Added the API (symmetric, monotone, reflexive, empty for ε < 0, finite sums) and the Checks on sharpness, modulus 3, (iii) without c < a, and (ii) without the count.
- 1.3: Checks for the non-scale, the construction at t = 0 and the symmetry of neighbours.
- 1.4: monotonicity in width, cost and bits; cost-0 facts; the word presentation is fast. Checks on {0, …, 4}, {0} and −1.
- 2.1(a): boundary sums, which make area(u(b)) the doubled area of a closed polygon. Checks on port order and reversal.
- 2.2: the comparisons are proved statements. (a) needs V nonempty, because PlanarMaps §1.2 asks for a dart (as `TauCeti.PermutationTriple.IsConnected` does), and is given as an equivalence of connectedness. (b) adds the symmetry of arcs. Checks: figure eight against torus, and the path.
- 3.1: Checks on host pins (1/2 against 0), the empty multiset, finiteness and the number of wirings.
- 3.2: Checks on the window modulo m, and on why s > 0 is needed.
- 3.3: the kit with heat as a definition; Checks with two realisations, one realisation, an unbalanced socket, and messages.
- 3.4: Checks. The empty family forces every gate limit to be ≥ 0; coefficients at j = −1, −2; the one-vertex slab.
- 3.5: finitely many valid multisets, exactly N marks, valid at no more than one input; Checks.
- 4.2(b): the pin form of the diagonal. 4.2(a): the instances as a proved statement. Checks on types A and B and on quantifiers.
- 4.3(a) and (b): both directions of the relation with the supplier inputs.
- 5.1(a): the diagonal as a statement of its own, so that 5.2 can use it with the supplier inputs.
- 5.2: the Check that modulus 2 and the dyadic reading are both covered.

## Doubts about the filed text

1. **Stale PP locators (corrected as plain slips).** The filed text uses an earlier numbering of PlanarPricesInPositiveCharacteristic. At #7654 head 36ed10d:
   - §1(a), §1(a)(3), §1(a)(5) are now §2.1, §2.1(iii), §2.1(v);
   - §1(b) is §2.4; §1(c) is §2.5;
   - §2 is Layer 3, with §2(a) now §3.2 and §2(b) now §3.3;
   - §3 is Layer 4.

   The seven classes and the pieces, which the filed text restates, are PP §2.2(a)–(g) and §2.3. This mapping is triage D4's, and I checked it against the saved copy.
2. **Who cites whom.** "Why it matters" says AP2 §8.1 and PP §1 could cite §§1–8 and §§9–12 of this roadmap. Both precede it in the merge order (517, 520), so that would be an upward edge. The design runs the other way: it cites them, and 4.3(b) records how the later Parts prove their inputs.
3. **§12(b) and triage D3.5.** Triage asked for §12(b) as a pointer only, with the unconditional theorem as Part X's final target. The filed text makes the final statement part of this entry ("the final statement derived from them (§12)"), and the filed text wins. 5.2 states it with the filed status, from the inputs of AP2 §8.1 and PP §2.4, which precede this roadmap, so there is no upward edge. Part X's design should cite 5.2 and not restate it.
4. **§1(d), "exactly two proofs in D split by the reading."** Both proofs were seen, and no other split appears in the 34 files of D fetched. Exhaustiveness was not checked across all 76 files (see Sources). The README keeps the filed claim with its library locators.
5. **§10(a), the (CS) constant.** Confirmed: the term in D/SeparatorConstruction.lean has K = 1025^(4096·8a)·(2a·4 + 1) = 1025^(32768a)·(8a + 1), while the header of D/SeparatorSpec.lean says "K polynomial". Carried as filed.
6. **§4(a) comparison with PlanarMaps §1.1.** The filed comparison omits V nonempty. Connectedness in PlanarMaps §1.2 needs a dart, so the empty map is connected as a port map but not as a combinatorial map. 2.2(a) adds the hypothesis; this is a correction of the comparison, not of a statement.
7. **End goals through ArithmeticTensorProductFormula.** This board design sits at 518 in the merge order, before this roadmap, so it cannot consume it. The dyadic route to its end goals goes through AP2 §8.1, which it does consume. The Summary carries the filed sentence. The chain beyond the filed text was not verified.

## Risks

- **Proof-level inversion.** AP2 §8.1 and PP §2.4 state the inputs with locators and outlines; their full routes are planned for Parts II–X of this roadmap, which come later. 5.2 therefore rests on supplier statements whose proofs are written downstream. The direction of citation is correct; whether that is acceptable for the end goals is the maintainers' decision.
- **Open suppliers.** AP2 (#6991) and PP (#7654) are open pull requests. If either renumbers §8.1 or §§2.1–2.5, the citations here must follow.
- **Companion Lean file.** A roadmap file cannot import another, so the formal statements must restate the AP2 §8.1 and PP §§2.2–2.3 definitions they use (Conventions, "Formal statements"). That file will be large.
- **Unrefereed sources.** The source library is machine-written and unrefereed. The README cites it by file and declaration at one commit and rests no step on it.
