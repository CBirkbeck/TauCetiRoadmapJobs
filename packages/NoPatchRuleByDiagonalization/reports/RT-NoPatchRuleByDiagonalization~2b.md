<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7936382644 -->
Red team round 2 pass b (claude) of 5751f3d

Verdict: needs_changes

**Source independence:** 7 passages compared with 2 sources: the docstrings of D/Near.lean, D/Disk.lean, D/GrammarKnit.lean, D/PhaseALoom.lean, D/Soup.lean and D/GrammarSocket.lean against 1.2, 2.1, 3.3, 3.5 and 3.1; and OAI26 §16 against Scope and ownership. One passage, the §16 sentence of Scope and ownership, shares three runs of 10, 8 and 7 words in the source's order (R01); none else shared. Largest share OAI26lib: 28 of 30 citations (55 file locators); OAI26 2. Contents compared with OAI26lib's folder D: independent. A folder of Lean modules has no chapter order, and the layers follow the Needs lines (readings → maps → values → named statements → assembly).

**Research link:** by the README's Summary and PlanarPricesInPositiveCharacteristic's Conventions, the failure of the patch rule (5.2) is the diagonal step through which PlanarPricesInPositiveCharacteristic (OpenAI collection, 2026; OAI26lib FF/NoPatch.lean) obtains the absence of exact resolutions modulo m and planar dual-test prices in characteristic p. ArithmeticTensorPricesPartII §8.1 obtains, in the dyadic reading, the failure of the two-error crossing rule. This rests on the README and on the supplier texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets the tests of published mathematics, personal mathematics and fit for the headlines (patch rule, diagonal, soups, hosts, sockets), all carried by openai/math lean/OAI (Diagonal folder, FF/NoPatch.lean), verified at 25d68c0. Field: combinatorics of tensor networks and circuit complexity, which is mathematics. No author name matches CBirkbeck.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence on OAI26 §16 in Scope and ownership follows the source's opening paragraph of that section clause by clause, with three verbatim runs

   The roadmap is published under the project's licence, so a close paraphrase of a source's sentences is not allowed, even in a remark that says nothing rests on it. I compared the passage with OAI26 §16 at its opening paragraph (printed pp. 77–78; worker extraction OAI26 lines 3579–3594). The README sentence (Scope and ownership, line 532) runs through the source's points in the source's order:
   - the largest dimension of a spectral flat;
   - two tensors on the same wire ends;
   - the grid of copies of the RAM computation;
   - the controller;
   - the compressed replacement;
   - "chosen last";
   - Z(a) = Ẑ(a) + I.

   Three runs are shared word for word: "largest dimension of a spectral flat over a finite field" (10 words, line 3579), "two tensors on the same external wire ends" (8 words, line 3580), and "copies of a universal weighted RAM computation" (7 words, line 3583). None of them is a formula or a standard name the mathematics forces. The filed text has the same sentence (its §13, board issue 40685), so it came from the filer. The rules carry a filed passage in the roadmap's own words, so rewording it is no departure from the filed text.

   A replacement that keeps every fact the roadmap uses: "The manuscript OAI26 has a diagonal argument of its own in §16 (p. 77). It assumes a bound on the dimension of spectral flats over a finite field and compares an exact tensor network with a compressed copy that has the same external legs, the wiring being fixed by a program that is chosen after the compression; the two differ by the identity. No statement here rests on it."

**Summary.** I found one finding (P2) and two format notes. The finding is that the sentence in Scope and ownership describing OAI26 §16 follows the source's opening paragraph of that section clause by clause, with three runs of 7–10 words taken verbatim. The repair is to rewrite that one sentence; a replacement is given below. Every round-1 remark is repaired at this head, and no repair introduced an error. On a fresh pass:
- every Check and route computes correctly;
- every Lean declaration says what the README says, and matches the library's definition;
- every supplier citation holds at the suppliers' current heads;
- both mechanical checks are clean.

## Round 1, finding by finding

Neither round-1 pass raised a finding (P1 or P2). Their small corrections and format notes were all applied, and each is checked here at 5751f3d.

| round-1 remark | at this head | status |
|---|---|---|
| r1a C01, r1b C01: `PortMap.Realises.unique` and `Host.value_eq_one_add_of_pinCount` are short computations | `Suggested.lean` declares neither name, nor `Soup.signedCount` (61 declarations, 3 `sorry`'d theorems). README 3.1: "the signed counts and (a), a regrouping of a finite sum, are not stated there"; 3.3: "(a)(ii), which follows at once from the distinctness of the sockets, is not stated there". Summary: "followed by two lemmas of the formats" | repaired |
| r1a C02: DivisorClassesOnSurfacesOverFiniteFields named as if it existed | Summary: "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make given named inputs"; Downstream consumers: "the planar input of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" | repaired |
| r1a C03: Parts III, VIII–X cited as if they existed | Conventions, "Routes and named statements": "Parts II–X are planned roadmaps of their own … "Part N" names the part planned to write a route; the outlines … are those that PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 give". 4.1, 4.3, 1.4, 3.5 and 5.2 say "planned for Part N" | repaired |
| r1a C04: 5.1 Check matched 5.1(a) with all of PP §2.5's route | 5.1 Check: "modulo m it is the second and third steps of the route of PlanarPricesInPositiveCharacteristic §2.5. The first step of the latter … belongs to (b)". PP §2.5 at its head: step 1 is (c_m), and steps 2–3 are the phases and the diagonal | repaired |
| r1a N01: `Soup.Fast` docstring pointed to README 1.4 | "(README 4.2, as in ArithmeticTensorPricesPartII §8.1; its clauses on keys and charges are read in README 1.4)" | repaired |
| r1b C02: (GA) vocabulary credited to PP §2.2(f) | 4.1 (GA): "In the words of OAI26lib (D/SeparatorGraded.lean: Recognize, Access, Query)". `Recognize`, `Access` and `Query` are present in that file at 25d68c0 | repaired |
| r1b C03: ownership of the failure modulo m stated twice | Scope: "the failure of the patch rule for a reading given as a parameter, with its dyadic instance (Layer 5); its instance modulo m is PlanarPricesInPositiveCharacteristic §2.5, which 5.2 cites"; the §2.5 item: "cited by 5.2 as its instance modulo m" | repaired |
| r1b N01: Layer 3 guide incomplete | Line 16: "Layer 3 values in a reading: soups and hosts, local rules and the patch rule, sockets, kits and decks, slabs and compression, and looms" | repaired |

New errors from the repairs: none. The deleted declarations are named nowhere else in the README or the Lean file. The new "planned" sentences are true:
- Parts II–X are not on main, not open pull requests, and not in the merge order.
- PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 do give route outlines.
- ArithmeticTensorPricesPartII §8.1 gives locators only, and the Conventions sentence does not claim otherwise.

## N01 — The *Needs:* lines of 1.1, 1.2 and 5.1 omit supplier sections that their comparisons cite

1.2 says its nearness "is ε-nearness modulo 2 of ArithmeticTensorPricesPartII §8.1, and modulo m … that of PlanarPricesInPositiveCharacteristic §2.1(iv)". 1.1 sends the crossing rule to ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic Layer 3. The Check "The two instances" of 5.1 cites the routes of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.5. Yet the *Needs:* lines (and Dependencies) of these sections are "Mathlib `ZMod`", "1.1; Mathlib …" and "1.2, 1.3, 3.2, 3.4, 4.1, 4.2, 4.3". Both suppliers are already suppliers of the roadmap, so no edge of the merge order changes. Adding them, or marking them "for comparison only", would make the lines complete.

## N02 — "The pin form" names two different statements

Conventions ("Formal statements") and the module docstring of `Suggested.lean` call 3.1(a) "the pin form". The README's own heading for that name is 4.2(b), "The pin form of the diagonal"; 3.1(a) is headed "Regrouping by pins". The docstring's list of targets that are not restated also omits 4.2(b), 3.3(b), 2.2 and the API of 1.1 and 1.4, although it reads as complete. Would say "the regrouping by pins (3.1(a))", and either end the list with "among others" or complete it.

## Verified sound

**Running table of `Suggested.lean`.** I read all 61 declarations, in their sections. The only section variables are:
- `(s : Scale)`;
- `{X : Type*}`;
- `{Y : Type*} (P : Presentation Y)`;
- `{V : Type*} (G : PortMap V)`, twice;
- `{s : Scale} (S : Soup s)`;
- `{s : Scale} (F : Host s)`;
- `{R κ V : Type*}`.

None carries a hypothesis. I compared the elaborated types in the worker's signature listing with the README; `balanced_iff_exists_realises` keeps `[Fintype V]`, and `PortMap.IsDisk` takes `[Fintype V]` itself. I ran no Lean: this brief gives no Lean command. Each restated object was compared clause by clause with OAI26lib at 25d68c0, and with ArithmeticTensorPricesPartII §8.1 at 571f6d5:
- `Flavor`, `cash`, `modulus` and `Expands` (D/Flavor.lean);
- `Makes`, `Digits`, `Codec` and `Codec.Easy` (D/DSL.lean);
- `Soup`, `Valid`, `val`, `sparsity`, `SmallA` and `SmallB` (D/Soup.lean);
- `LocalRule`, `Small` and `Map.partition` (D/PatchLocal.lean);
- `Piece`, `Bounds`, `CanExpand` and `PatchRule` (D/PatchSpec.lean).

| declaration / target | context | instances tried | values on each side | result |
|---|---|---|---|---|
| `Reading.weight`, `modulus` / 1.1 | none | e = −1, 0, 1; dyadic, mod 2 | 1/2, 1, 2; 0, 1, 0; μ = 2 and 2 | Conventions witness true |
| 1.1 API | — | a = 1, b = −1 mod m | ω(1)ω(−1) = 0 < ω(0) = 1 | strictness true |
| `Reading.Expands` / 1.1 Checks | `[Fintype J]` | 3 as ((1,1),(0,1)) and (0,1); J = ∅ | 2+1 = 3 dyadic ✓, mod 2 ✗ (exponent 1); 3 ≡ 1 mod 2 ✓, 1 ≠ 3 dyadic ✗; ∅: x = 0 resp. m ∣ x | true; agrees with `Expands` of D/Flavor.lean |
| `Reading.Near` / 1.2(a) | — | mod 3, u − u′ = 2.6 | pinned `AddCircle.norm_eq`: \|2.6 − round(2.6/3)·3\| = 0.4; 0.4-near (z = 1), not 0.3 | true |
| 1.2(b)(ii) Check | — | mod 4, k = n = l = 0 | \|1 − 0\| = 1 ≤ 1; \|2 − 4z\| ≥ 2 > 1 | true |
| 1.2(b)(iii) Check | — | mod 2, a = b = c = 1 | ½-near twice; \|−1 − 2z\| ≥ 1 > ½; 2^(−c−1)·2 = 2^(−c) | true |
| 1.2(b)(iv), m = 1 | — | modulus 1, z = 1 | \|1 − 1\| = 0 | fails at 1, as stated; `hm : 2 ≤ m` in Lean |
| `Scale` / 1.3 route | structure | t = 0: u = 2·10^5000, T = 2^(4·10^5000) | T^f = 2^(4·10^10000) < 2^T; 2uf ≤ u² iff u ≥ 2f | true |
| 1.3 non-scale | — | T = f + 1 | log₂(10^5000) ≈ 16609.6 > 16000, so T^f > 2^(16000f) > 2^(f+1) | true |
| `IsWiring` / 3.1 Check | `(s)` | count | N·L/2 cables × n bits → 2^(n·N·L/2) | true; `k.rev` = n − 1 − k as in AP2 |
| `Derivable`, `IntDerivable` / 1.4 | `{X}` | {0..4} by `Nat.clog 2 5` = 3 digits; constant −1 | value ≥ 5 iff b₂ ∧ (b₁ ∨ b₀); `Int.testBit (−1) i` = true | true; list form of `Makes` |
| `Presentation.*` / 1.4 | `{Y} (P)` | {0} by clog 2 1 = 0 digits; zero charge | length 0; J = ∅, empty sum 0 | true |
| `PortMap`, `Connected` / Layer 2 | `{V} (G)` | V = ∅ | `ReflTransGen` vacuous | connected, as 2.1(c) |
| `area` / Conventions, 2.1 Checks | — | square; ports 0,2,1,3; reversed | 1+0−1+1+0+1 = 2; 0+1−1−1+1+0 = 0; −1+0+1−1+0−1 = −2 | all true; Σ_(i<j) p_i∧p_j = shoelace 2A |
| `IsFlow`, `IsDisk` / 2.1 Checks | `[Fintype V]` | 0–1 paired, b = ((v,0),(v,1)); 4 stubs, b = ((v,0),(v,0)); b = ((v,0)); b = ((v,0),(v,0),(v,1)) | flows (a,−a,0,0), both areas wedge(a,−a) = 0; only flow 0; sums a and a + a − a = a | all true |
| 2.2(a) Checks | — | α = (0 1)(2 3), σ = (0 1 2 3); α = (0 2)(1 3) | σα: (0 2),(1),(3), χ = 1−2+3 = 2; (0 3 2 1), χ = 0 | true; same as PlanarMaps §1.1 figure-eight Check (φ = σα) |
| 2.2(b) | — | arcs symmetric; PP sparse ≤ 200(#s+k) arcs | edges = arcs/2 ≤ 100(#s+k) | true |
| 2.3 Checks | — | repeated names; K = 0; keys (2,2,0) vs (0,0,2) | 0 ≤ 2+2k; 0 ≤ 0+0·k; {u,v} lacks name 2; leaders u, w | true |
| `Soup`, `Valid`, `value`, `groupSparsity`, `SmallA`, `SmallB` / 3.1, 4.2 | `{s} (S)` | coordinate-free soup + one dummy coordinate (threshold 0, empty word) | 0 ≤ 0; sparsity unchanged; length 0, indicator constant 1 | 3.1 comparison true; fields match D/Soup.lean and AP2 §8.1 |
| 3.1 Checks | — | pins C = (0,1,0,…) | dyadic 1/2, mod 2: 0, all-ones 1; empty multiset gives ω(0) = 1; ≤ (#rows+1)^cap | true |
| `Soup.Fast`, `FastA`, `FastB` / 4.2 Check | — | monotonicity | B(1000) ≤ B(30000), B(10^200) ≤ B(10^600); caps differ by B(10^20 + 10^899) | true |
| `Host.*` / 3.1 | `{s} (F)` | digits of a pin | `Nat.clog 2 (D+1)` bits cover 0..D | true; as AP2 "Hosts" |
| `LocalRule.Small`, `partitionFunction` / 3.2 Checks | — | one vertex, weight −1, s = 0 | Z = −1 vs Σ 2^e·1 ≥ 0; mod m: m − 1 empty pieces | true |
| 3.2 window | — | w = 0, w ≥ 1 | (−L+M)w < 0 < Hw for w ≥ 1 since L > M > 0; widths 0 at w = 0 | true |
| `Piece`, `PatchRule` / 3.2 | — | field by field vs D/PatchSpec.lean and AP2 "Patch rule" | bounds −Lw ≤ e ≤ (H+M)w, 1000(K+1)w, window 1000w, ≤ 2^(2w) pieces, ≤ 3s vertices | equal |
| `sockets`, `Balanced`, `Realises` / 3.3 Checks | `{R κ V}` | (a,b),(b,a),(c,c),(c,c); …,(c,c),(d,d); (0,0)³,(1,1) | ≥ 2 realisations; exactly 1; involutions of {0,1,2}: 1 + 3 = 4 | true |
| `balanced_iff_exists_realises` / 3.3(a)(i) | `[Fintype V]` | κ ≠ swap κ; κ = swap κ | needs #κ = #swap κ off the diagonal ⇔ swap-invariance; diagonal darts fixed | true |
| 3.3(b) | — | reverse of ((k,h),(k′,h′)) | ((k′,h′),(k,h)) | route true |
| 3.4 Checks | — | r = 0, j = 0; c(τ) = 1 at j = −1, −2; one-vertex slab; Δ = ℕ | gate accepts (0,0) so l ≥ 0; κ = 1, 1 and ½, 0; values 1, −1; bundle value 0 | true |
| 3.5 | — | no marks; empty multiset | N ≥ 1 marks needed; weavable on ∅, valid nowhere | true |
| 4.1 Checks | — | b = 0 in (PC); f(n) = B(10^24·32^n) | four-stub vertex vs PP §2.2(d) last clause; f(n)^32 = 2^(10^24·32^(n+1)·T) | true; (CS) K = 1025^(4096·8a)(8a+1) = 1025^(32768a)(8a+1), as PP (e) and SeparatorConstruction.lean |
| `PhaseA`, `PhaseB`, `HostDiagonal` / 4.2 | — | vs AP2 §8.1(a),(d),(e) and PP §2.4 | thresholds before host/soup; host before soup | equal |
| `not_hostDiagonal_and_phaseA_and_phaseB` / 5.1(a) | — | dyadic, mod 2 | ¼ + ¼ = ½ < 1 ≤ \|1 − μz\| | true as typed (uses 1.3 for a large scale) |
| `not_patchRule` / 5.2 | — | dyadic, mod m | 5.1(a) with AP2 §8.1(a),(c),(d),(e), resp. PP §2.4 | target; holds as far as those inputs, as the README says |

Counts:
- 61 declarations read.
- 19 sections read in full (1.1–1.4, 2.1–2.3, 3.1–3.5, 4.1–4.3, 5.1, 5.2), with Conventions, Scope and the supplier contracts.
- 55 Checks recomputed, all true.
- Locators verified: all OAI26lib file-and-declaration locators, mechanically against the 74 cached files at commit 25d68c0 (no name missing), and OAI26 §16 at p. 77 (contents page and section head).
- Pinned declarations opened:
  - `AddCircle.norm_eq`, which gives |x − round(p⁻¹x)·p|;
  - `round_le`;
  - `norm_add_le`, generated by `to_additive`;
  - `Nat.clog`;
  - `ZMod`;
  - `Int.testBit` (Batteries/Data/Int.lean);
  - `TauCeti.PermutationTriple.IsConnected`, which asks n ≠ 0.
- Every module of the header exists at the pin.

**Headline theorems.** The four headlines of the README are:
- *Every reading*, 5.2, stated as `not_patchRule`.
- *The diagonal*, 5.1(a), stated as `not_hostDiagonal_and_phaseA_and_phaseB`. Its "hence" clause, 5.1(b), is named in the docstring as not restated. Given 5.1(a) it is a composition of hypotheses, and stating it would need the whole class and compression vocabulary.
- *Pins*, 3.1(a), a regrouping, named as not restated.
- *Sockets*, 3.3(a): (i) is stated; (ii) is named as not restated.

No padding: every definition of the file is used by a stated theorem.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3, 1.4, 2.1, 2.3, 3.1, 3.5, 4.1, 4.2, 4.3, 5.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head 571f6d5) | yes | "Scales", "Derivability", "Hosts", "Soups", "Nearness", "Patch rule", "Kits and cost gates", "Compression"; inputs (a)–(e); route steps 1–3 |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | local rules with weights in {−1,0,1}, the bounds of the patch rule |
| 3.3, 3.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | assembly condition, balance, configurations, gates, bundle value, slabs, compression with the same bounds |
| 1.2 (prose), 3.1, 3.2, 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes (open head 36ed10d) | yes | changes (i)–(v), API on integrality and composition |
| 2.1, 2.2, 2.3, 3.5, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, flows, limited and sparse maps (200(#s+k)), panels b ≥ 1, cuts K ≥ 1, amounts, (a)–(g); Checks of limitation by 0 and 1 |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes | pieces; masks (f) |
| 4.2, 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | (a_m), (c_m), (d_m), (e_m) |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure at every m ≥ 2 |
| 2.2 | PlanarMaps §§1.1 and 1.2 | yes (main) | yes | `CombinatorialMap`, φ = σα, `IsConnected` |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes (main) | yes | `MinorModel`: disjoint connected branch sets |

Downstream consumers' claim that PlanarPricesInPositiveCharacteristic records a second, dyadic route is borne out by its Conventions, "Two routes", and its 3.3 and 6.3.

Supplier additions: none (`additions.json` is `{"additions": []}`). The diff against main touches only the package folder.

Dependency check:

```text
depcheck: 71 roadmaps, 255 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against fb4b242651d2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** Merge order: ArithmeticTensorPricesPartII is at 519, PlanarPricesInPositiveCharacteristic at 522 and this roadmap at 523. Neither supplier cites this roadmap.
- BooleanCircuitsAndBitArithmetic (544) and EdgeSeparatorsOfMinorSparseGraphs (545) are later, and neither is cited.
- Tau Ceti and Mathlib have no port maps, soups, hosts or patch rule. The grep hits for partition functions are Gibbs and lozenge partition functions, unrelated.
- No readable roadmap declares a name in this namespace.

**Policy.** No `set_option`, no `lemma`, no sorry'd data and no `True` placeholder. No pull-request number or machine path appears in the README or the Lean file. Every section has a locator, or "written here" (2.2).

Filed text: 13 sections compared (§§1–13 of the filed form, board issue 40685), with the Why-it-matters end goal; departures: none. R01 asks for the rewording of a copied passage of filed §13, which the rules allow.

## Not verifiable

- That the closed terms of OAI26lib build at 25d68c0: no Lean is run here, and the library is not pinned. These are the `stepFlavor` terms and the seven class terms, which `not_patchRule` rests on.
- lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean (the locator in 5.2): not opened.

## Beyond the filed text

The list below names what the roadmap adds beyond the filed text. Each item was checked above:
- 5.1(a) as a statement of its own;
- the comparison with combinatorial maps in 2.2(a), stated precisely where filed §4 gives it as a remark;
- the API of 1.1 and 1.4;
- 3.3(b) for decks;
- 4.2(b);
- 4.3(a)–(b);
- the Lean file.

## Source issues

- **Gap** in OAI26lib at D/SeparatorSpec.lean, module header: the header says the block size K is polynomial in the shrink parameter; the term `HasSeparator.assemblyStep` (D/SeparatorConstruction.lean) gives K = 1025^(32768a)·(8a + 1), exponential in a; affects nothing.

Source independence: 7 passages compared with 2 sources: the docstrings of D/Near.lean, D/Disk.lean, D/GrammarKnit.lean, D/PhaseALoom.lean, D/Soup.lean and D/GrammarSocket.lean against 1.2, 2.1, 3.3, 3.5 and 3.1; and OAI26 §16 against Scope and ownership. One passage, the §16 sentence of Scope and ownership, shares three runs of 10, 8 and 7 words in the source's order (R01); none else shared. Largest share OAI26lib: 28 of 30 citations (55 file locators); OAI26 2. Contents compared with OAI26lib's folder D: independent. A folder of Lean modules has no chapter order, and the layers follow the Needs lines (readings → maps → values → named statements → assembly).
Research link: by the README's Summary and PlanarPricesInPositiveCharacteristic's Conventions, the failure of the patch rule (5.2) is the diagonal step through which PlanarPricesInPositiveCharacteristic (OpenAI collection, 2026; OAI26lib FF/NoPatch.lean) obtains the absence of exact resolutions modulo m and planar dual-test prices in characteristic p. ArithmeticTensorPricesPartII §8.1 obtains, in the dyadic reading, the failure of the two-error crossing rule. This rests on the README and on the supplier texts.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"). It meets the tests of published mathematics, personal mathematics and fit for the headlines (patch rule, diagonal, soups, hosts, sockets), all carried by openai/math lean/OAI (Diagonal folder, FF/NoPatch.lean), verified at 25d68c0. Field: combinatorics of tensor networks and circuit complexity, which is mathematics. No author name matches CBirkbeck.

## For the human reviewers

- Licence: in `Suggested.lean`, `Reading` (with `dyadic` and `modulo m hm`) mirrors OAI26lib's `Flavor` (`dyadic`, `residue m hm`; D/Flavor.lean). The fields of `Soup` (`Row`, `Coord`, `Key`, `charge`, `extCharge`, `threshold`, `weight`, `cap`, `key`) and of `Piece` follow D/Soup.lean and D/PatchSpec.lean. The repository openai/math is under Apache-2.0, with its copyright notice unfilled.
- Licence: OAI26lib, the source of every headline, is machine-written and unrefereed by its repository's own README. The scope rests on maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5751f3de97a060f50404db3af027f3c8515ea921", "job": "RT-NoPatchRuleByDiagonalization~2b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
