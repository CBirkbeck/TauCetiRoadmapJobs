<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7933602208 -->
Red team round 1 pass a (claude) of 4ca850b

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (OAI26lib: the Soup, Host, PatchSpec, PatchLocal, DSL, SoupFast, Near, Final and GrammarSocket docstrings against README 1.2, 1.4, 3.1, 3.2, 3.3, 4.2 and the Lean docstrings), no wording shared beyond standard names; largest share OAI26lib, about 60 of 61 locators; contents compared with the file list of OAI26lib's folder D: independent (a folder of Lean modules has no chapter order, and the README's layers follow its own Needs lines).

**Research link:** the headline 5.2 is the failure of the patch rule that ArithmeticTensorPricesPartII §8.1 (dyadic) and PlanarPricesInPositiveCharacteristic §§2.5, 3.3 (modulo m) use to show that the crossing has no cheap resolution, and so that Euclidean dual-test prices exist (OpenAI, 2026, OAI26 and OAI26lib FF/NoPatch.lean); this rests on the README and on the library files I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by the OpenAI collection (openai/math, lean/OAI, Diagonal and FF/NoPatch.lean), which meets the published, personal and fit tests here; field: combinatorics of tensor networks and circuit complexity, mathematics; no refereed source found, none needed under the decision.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding: every theorem, Check and route I computed holds, the Lean statements say what the README says, every supplier section cited exists at its current head and states what is used, and the package carries the filed text without departure. Accepted; four small corrections and one format note, none blocking.

## C01 — Two of the five theorems of `Suggested.lean` are short computations, not headline theorems

`PortMap.Realises.unique` (README 3.3(a)(ii), line 499 of `Suggested.lean`) follows from the injectivity hypothesis in two steps. Both realisations send the partner of a dart d to a dart carrying the reverse of the socket at d, so injectivity makes the two partners equal, and extensionality of the structure ends the proof. The formal library already proves it this way, in two tactics (OAI26lib, D/GrammarSocket.lean, `Map.Match.unique`). `Host.value_eq_one_add_of_pinCount` (3.1(a), line 388) is a regrouping of a finite sum by the pin of each valid multiset, which the library also writes in about ten lines (D/Soup.lean, `Soup.val_by_pin` and `Host.val_eq_one_add`). As targets they ask an implementer for almost nothing, beside the two deep statements of the file. The repair would be to delete them from `Suggested.lean`, keeping both statements in the README as targets (and, if the author wishes, keeping the socket existence 3.3(a)(i), which does need a matching argument). If the README's headline list (lines 11–12) keeps "Pins" and "Sockets", one sentence there could say that these are lemmas of the format and not deep results.

## C02 — DivisorClassesOnSurfacesOverFiniteFields is named as if it existed

The Summary (line 3) says that this roadmap "makes" two statements, and Downstream consumers (line 510) speaks of its "planar input". No roadmap of that name is on main, among the open roadmap pull requests, among the board's packages, or in the merge order. Other roadmaps that name it call it "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" (for example ResolutionInPositiveCharacteristic, Summary). A reader who looks for it finds nothing. The repair is the same word: "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields would state, given named inputs, …". The end goal itself is the filed one and stays.

## C03 — Parts III, VIII, IX and X are cited as writing routes, but no such roadmap exists yet

Conventions (line 25), 4.1 ((NS), (PC), (CS), (GA), (MS)), 4.3 ((I2_φ)–(I4_φ)), 3.5 and Downstream consumers (line 508) say that "Part III", "Part VIII", "Part IX" and "Part X" of this roadmap write the routes, and list them as consumers. Parts II, IV, V, VI and VII are packages on the board. Parts III, VIII, IX and X are not on main, not open pull requests and not on the board. Nothing is unowned as a result: every class and input is stated, with locators, in PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 and ArithmeticTensorPricesPartII §8.1, and the README says so. But the present tense misleads a reader about what exists. One sentence in the Conventions bullet "Routes and named statements" would do it: Parts III and VIII–X are planned, and until they exist the routes are those outlined in the cited supplier sections.

## C04 — The Check "The two instances" of 5.1 matches 5.1(a) with the whole route of PlanarPricesInPositiveCharacteristic §2.5

The Check (line 480) correctly says that in the dyadic reading the route of 5.1(a) is the second and third steps of the route of ArithmeticTensorPricesPartII §8.1. It then says that modulo m it is "the route of PlanarPricesInPositiveCharacteristic §2.5". That route has three steps, and its first one (the patch rule at m gives compression, by (c_m)) is not part of 5.1(a): it belongs to 5.1(b). Repair: "modulo m it is steps 2 and 3 of the route of PlanarPricesInPositiveCharacteristic §2.5".

## N01 — The docstring of `Soup.Fast` points to README 1.4

`Soup.Fast` (`Suggested.lean`, line 343) cites "README 1.4". Fastness of soups is defined by ArithmeticTensorPricesPartII §8.1, and the README names `Soup.Fast` in 4.2 ("Lean: …"). 1.4 only mentions two of its clauses. "README 4.2" would let a reader find the declaration's README entry.

## Verified sound

**Running table of `Suggested.lean`.** All 64 declarations were read, in their sections and with their `variable` blocks. The file has no `variable` that carries a hypothesis: the only section variables are `(s : Scale)`, `{X : Type*}`, `{Y : Type*} (P : Presentation Y)`, `{V : Type*} (G : PortMap V)`, `{s : Scale} (S : Soup s)`, `{s : Scale} (F : Host s)` and `{R κ V : Type*}`. The elaborated types in the worker's signature listing were compared with the README statements, and no binder is lost. I ran no Lean: the brief allows none here, and the file is unchanged since the last elaboration, which gave exactly 5 `sorry` warnings.

| declaration / target | context | instances tried | values on each side | result |
|---|---|---|---|---|
| `Reading.weight` / 1.1 | none | e = −1, 0, 1; dyadic and mod 2 | dyadic 1/2, 1, 2; mod 2: 0, 1, 0 | matches 1.1 and Conventions witness |
| `Reading.Expands` / 1.1 Checks | `[Fintype J]` | x = 3 as ((1,1),(0,1)) and (0,1); empty J | dyadic 2+1 = 3 ✓, mod 2 exponent 1 ✗; mod 2: 3 ≡ 1 ✓, dyadic 1 ≠ 3 ✗; empty: x = 0, resp. m ∣ x | Checks true |
| 1.1 API, ω multiplicativity mod m | — | a = 1, b = −1 | ω(1)ω(−1) = 0 < ω(0) = 1 | true |
| `Reading.Near` / 1.2(a) | — | mod 3, u−u′ = 2.6 | `AddCircle.norm_eq`: \|2.6 − round(0.867)·3\| = 0.4; 0.4-near (z = 1), not 0.3 | true; pinned `AddCircle.norm_eq` is \|x − round(p⁻¹x)·p\| |
| 1.2(b)(iii) Check | — | mod 2, a = b = c = 1 | 0 is ½-near ½, ½ is ½-near 1, \|−1 − 2z\| ≥ 1 > ½ | Check true |
| 1.2(b)(ii) Check | — | mod 4, k = n = l = 0 | 1 is 1-near 0; \|2 − 4z\| ≥ 2 > 1 | Check true |
| 1.2(b)(iv), m = 1 | — | modulus 1 | \|1 − 0 − 1·1\| = 0 | (iv) fails at 1, as stated; `hm : 2 ≤ m` in Lean |
| `Scale` / 1.3 | structure | t = 0: f = 10^5000, u = 2f, T = 2^(4·10^5000) | T^f = 2^(4·10^10000) < 2^T; f = 10^5000, T = f + 1: T^f ≥ 2^(16609·f) > 2^(f+1) | route and both Checks true; matches OAI26lib D/Scale.lean (`T_small : T ^ far < B 1`) |
| `Scale.IsWiring` / 3.1 Check | `(s : Scale)` | count | N·L/2 cables of n bits, so 2^(n·N·L/2) wirings | true; `k.rev` = n − 1 − k |
| `Derivable`, `IntDerivable` / 1.4 | `{X}` | {0,…,4} with 3 digits; constant −1 | indicator ¬(b₂ ∧ (b₁ ∨ b₀)) excludes 5, 6, 7; `Int.testBit (−1) i` = true for all i | Checks true; same as OAI26lib `Makes`/`Digits` (list form, equivalent) |
| `Presentation.Fast`, `Easy`, `Emits` | `{Y} (P)` | zero charge; word presentation | no slots, Σ over empty J = 0; image everything, indicator constant | as README; same as `Codec.Fast`, `Codec.Easy`, `Codec.Emits` |
| `PortMap`, `Connected` / Layer 2 | `{V}` | empty V | ReflTransGen vacuous | connected, as 2.1(c) |
| `area`, `totalArea` / Conventions | — | unit square in order and reversed; ports 0,2,1,3 | 1+0−1+1+0+1 = 2; −1+0+1−1+0−1 = −2; 0+1−1−1+1+0 = 0 | all three Checks true |
| `IsFlow`, `IsDisk` / 2.1 Checks | `[Fintype V]` | ports 0–1 paired, b = ((v,0),(v,1)); four stubs, b = ((v,0),(v,0)); b = ((v,0)); b = ((v,0),(v,0),(v,1)) | flows (a,−a,0,0), both areas 0; only flow 0; boundary sums a and a + a − a = a | all Checks true |
| 2.2(a) Checks | — | α = (01)(23), σ = (0123); α = (02)(13) | σα = (0 2): faces {0,2},{1},{3}, χ = 2; σα = (0 3 2 1), χ = 0 | true; matches PlanarMaps §1.1 figure eight |
| 2.2(b) Check | — | path u–v–w, blocks {u,v},{w} and {u,w},{v} | 2 arcs, 1 edge; {u,w} induces no dart between u and w | true |
| 2.3 Checks | — | repeated names; K = 0; keys (2,2,0) vs (0,0,2) | 0 ≤ 2 + 2k; 0 ≤ 0; block {u,v} lacks name 2; leaders u, w | all true |
| `Soup`, `Valid`, `value`, `signedCount`, `groupSparsity`, `SmallA`, `SmallB`, `Fast` / 3.1, 4.2 | `{s} (S)` | coordinate-free soup vs one added coordinate (threshold 0, no charge, empty word) | same valid multisets (0 ≤ 0), sparsity unchanged, coordinate presentation of length 0 fast at cost 0 | README comparison true; otherwise field by field as OAI26lib D/Soup.lean and D/SoupFast.lean (`FastData`), minus `coord_ne` |
| `Host.value_eq_one_add_of_pinCount` / 3.1(a) | `{s} (F)` | C = (0,1,0,…) dyadic vs mod 2 | 1/2 vs 0 | true: each valid μ has e(μ) = −i for exactly one i ≤ D, so Σ_i ω(−i)c_i = S_φ, and ω(0) = 1 |
| `LocalRule.Small`, `partitionFunction` / 3.2 Checks | — | one vertex, 4 stubs, one state of weight −1 | Z = −1, while pieces for 0 legs give 1 each; mod m: m − 1 empty pieces | Checks true |
| 3.2 window Check | — | w = 0 and w ≥ 1 | (−L+M)w < 0 < Hw for w ≥ 1; both widths 0 at w = 0 | true |
| `Piece`, `PatchRule` / 3.2 | — | field by field against D/PatchSpec.lean | `Piece`, `Bounds`, `CanExpand`, `PatchRule` agree (Finite vs Fintype) | Lean equals README and library |
| `sockets`, `Balanced`, `Realises` / 3.3 Checks | `{R κ V}` | (a,b),(b,a),(c,c),(c,c); (a,b),(b,a),(c,c),(d,d); a = b = c = 0, d = 1 | 2 realisations; 1; involutions of {0,1,2} fixing 3: 4 | true |
| `balanced_iff_exists_realises` / 3.3(a)(i) | `[Fintype V]` | κ ≠ swap κ and κ = swap κ | needs #κ = #swap κ for κ off the diagonal, which is exactly swap-invariance; diagonal sockets may be fixed | true |
| 3.4 Checks | — | r = 0, j = 0; c(τ) = 1 at j = −1, −2; one-vertex slab; Δ = ℕ | gate accepts (0,0) so l ≥ 0; κ = 1/1 and ½/0; values 1, −1; bundle value 0 | true |
| 3.5 claims and Checks | — | no marks; empty multiset | N ≥ 1 marked labels needed; weavable via the empty map | true |
| 4.1 Checks | — | b = 0 in (PC); f(n) = B(10^24·32^n) | four-stub vertex is a panel with no terminal; f(n)^32 = 2^(10^24·32^(n+1)·T) = f(n+1) | true |
| `PhaseA`, `PhaseB`, `HostDiagonal` / 4.2 | — | against D/Final.lean, D/SoupFast.lean, D/Host.lean | same quantifier order; caps differ by B(10^20 + 10^899) | true |
| `not_hostDiagonal_and_phaseA_and_phaseB` / 5.1(a) | — | mod 2 and dyadic | ¼ + ¼ = ½ < 1 ≤ \|1 − μz\| | true (as D/Final.lean `diagonal_impossible`) |
| `not_patchRule` / 5.2 | — | dyadic and mod m | 5.1(a) with AP2 §8.1(a),(c),(d),(e), resp. PP §2.4 | target, holds as far as those inputs; as FF/NoPatch.lean `no_patch` |

Counts: 64 declarations read; 23 numbered targets and sections of the README read in full (1.1–5.2); 41 Checks computed (all true); every locator into OAI26lib checked against the cached files of the library at commit 25d68c0 (about 150 declaration names, all present; `Knit.heat` is the field `heat` of `Knit`). I also checked the README's claim that only D/Clip.lean and D/GrammarExpand.lean split by the reading: they are the only files apart from Flavor.lean that match on the flavour. Pinned declarations opened: `AddCircle.norm_eq`, `round_le`, `norm_add_le` (as `to_additive` of the triangle inequality), `Int.testBit` (Batteries/Data/Int.lean), `Nat.clog`, `TauCeti.PermutationTriple.IsConnected` (asks n ≠ 0, as the README says). Imports: every module of the header exists at the pin.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.3, 1.4, 2.1, 2.3, 3.1, 3.5, 4.1, 4.3, 5.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | scales, derivability, presentations, hosts, soups, nearness, patch rule, kits, compression, inputs (a)–(e), route steps 1–3 |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | the "Patch rule" definition: local rules with weights in {−1, 0, 1}, smallness at width w, partition function at legs, connected disk pieces on at most 3s vertices, the bounds −Lw ≤ e_j ≤ (H + M)w and the widths 1000(K + 1)w and 1000w; 3.2 widens the weights to ℤ and claims agreement only on rules small at some width, which is right |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | the "Kits and cost gates" definition: records with terminal, bit, weight, charges and four sockets; the assembly condition; balance as invariance of the multiset of sockets under reversal; 3.3 widens Δ to any set and says §8.1's kits are those over a finite Δ |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | configurations, costs, weights, cost gates, bundle value ("Kits and cost gates") and slabs, compression with #Δ ≤ B(1), \|g\| ≤ 1, \|l\| ≤ D, 2^(B(t+100)) records and keys, nearness 2^(−N·B(z)·B(1)), and the compression property for p, z ≥ 0, t ≥ 100 ("Compression"); the same bounds as 3.4 |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head) | yes | inputs (a) host diagonal, (d) Phase A and (e) Phase B with their quantifier order (threshold T₀ before the host or soup; host before soup in (a)), and the caps of types A and B under "Soups" (N·B(10^1000 + 10^20), N·B(10^1000 − 10^899)) used in the Check "Types A and B" |
| 1.2, 3.1, 3.2, 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes (open head) | yes | the five changes (i)–(v) and the API |
| 2.1, 2.2, 2.3, 3.5, 4.1, 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | tests, flows, limited and sparse maps, panels, cuts, amounts, (a)–(g) |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes | pieces; masks (f) |
| 4.2, 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | (a_m), (c_m), (d_m), (e_m) |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure at every m ≥ 2 |
| 2.2 | PlanarMaps §§1.1, 1.2 | yes (main) | yes | combinatorial maps, connectedness |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes (main) | yes | `MinorModel`: disjoint connected branch sets |

Both open suppliers are earlier in the merge order (lines 519 and 522; this roadmap is 523), and neither cites this roadmap.

Dependency check:

```text
depcheck: 72 roadmaps, 258 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 26c2db596c1e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** Checked against the closest roadmaps that the overlap listing names. PlanarPricesInPositiveCharacteristic owns the residue reading, its inputs and its failure (§§2.1, 2.4, 2.5), and this roadmap cites them as the instances of its statements for a general reading. ArithmeticTensorPricesPartII owns the dyadic definitions and inputs, and they are cited. BooleanCircuitsAndBitArithmetic is later in the merge order and plans to supply the calculus of later parts, not this one. No fully qualified name collides. The package makes no supplier addition (`additions.json` is empty), and the diff touches only the package folder.

**Policy.** No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no pull-request number or machine path in the README or Lean file; every target has a locator, or says "written here" (2.2).

Filed text: 13 sections compared; departures: none.

## Filed text

| filed section (board issue 40685) | where | status |
|---|---|---|
| §1 readings, nearness, lemma, where readings act | 1.1, 1.2, Conventions | same |
| §2 scales | 1.3 | same |
| §3 bit language | 1.4 | same (monotonicity added) |
| §4 port maps, flows, disks, panels, sparsity | Layer 2, 2.1, 2.2 | same; limited maps and k-sparseness cited: PlanarPricesInPositiveCharacteristic §2.2 (same wording, 200(#s + k)) |
| §5 soups and hosts, lemma (d) | 3.1 | same |
| §6 local rules, patch rule | 3.2 | same; PP §1(a)(5) followed to PP §2.1(v) |
| §7 sockets, kits, gates, decks, slabs, compression | 3.3, 3.4 | reworded (heat as "kit with heat") |
| §8 looms | 3.5 | same |
| §9 (OL), (SR), (NS), (PC) | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d), same statements |
| §10 cuts, (CS), (GA), (MS) | 2.3, 4.1 | 2.3 same; classes cited: PP §2.2(e)–(g), same statements |
| §11 four inputs | 4.2, 4.3 | same |
| §12 failure of the patch rule | 5.1(b), 5.2 | same, statuses as filed |
| §13 manuscripts | Scope and ownership | same |

## Beyond the filed text

The diagonal 5.1(a) as a statement of its own; 2.2 (comparison with combinatorial maps and minors), stated precisely where §4 gives it as a remark; the API and monotonicity of 1.1 and 1.4; the claims of 3.5; and the Lean file.

## Not verifiable

- That OAI26lib proves its named statements (the terms of DiskRouting, SeparatorTree, DiskPanel, SeparatorConstruction, SeparatorNumeric, SeparatorMeso, HostSimulate, GrammarStep, PhaseA and PhaseBOutput, and `no_patch`): nothing was built, and the library is not pinned.
- lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean (5.2 locator): not among the cached files I opened.
- OAI26 §16 (p. 77): not reopened; it is cited only to say that its argument is a different one.

## Doubts about the filed text

- none

## Source issues

- **Gap** in OAI26lib at D/SeparatorSpec.lean, module header: the header says the block size K can be taken polynomial in the shrink parameter a; it should say that the term `HasSeparator.assemblyStep` (D/SeparatorConstruction.lean) gives K = 1025^(32768a)·(8a + 1), exponential in a; affects nothing.

Source independence: 9 passages compared with 1 source (OAI26lib: the Soup, Host, PatchSpec, PatchLocal, DSL, SoupFast, Near, Final and GrammarSocket docstrings against README 1.2, 1.4, 3.1, 3.2, 3.3, 4.2 and the Lean docstrings), no wording shared beyond standard names; largest share OAI26lib, about 60 of 61 locators; contents compared with the file list of OAI26lib's folder D: independent (a folder of Lean modules has no chapter order, and the README's layers follow its own Needs lines).
Research link: the headline 5.2 is the failure of the patch rule that ArithmeticTensorPricesPartII §8.1 (dyadic) and PlanarPricesInPositiveCharacteristic §§2.5, 3.3 (modulo m) use to show that the crossing has no cheap resolution, and so that Euclidean dual-test prices exist (OpenAI, 2026, OAI26 and OAI26lib FF/NoPatch.lean); this rests on the README and on the library files I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are carried by the OpenAI collection (openai/math, lean/OAI, Diagonal and FF/NoPatch.lean), which meets the published, personal and fit tests here; field: combinatorics of tensor networks and circuit complexity, mathematics; no refereed source found, none needed under the decision.

## For the human reviewers

- Licence: `Suggested.lean` restates, under other names and binders, declarations of OAI26lib (openai/math, Apache-2.0): `Piece`/`PatchRule` ↔ D/PatchSpec.lean; `Soup` ↔ D/Soup.lean; `Host.value_eq_one_add_of_pinCount` ↔ `Host.val_eq_one_add`; `PortMap.Realises.unique` ↔ `Map.Match.unique`; `balanced_iff_exists_realises` ↔ `bal_tab`.
- Personal mathematics: the pull request's author (CBirkbeck) is not an author of the sources cited (OpenAI); no name matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4ca850b7782d2b738a7303c1d9744cae9045086d", "job": "RT-NoPatchRuleByDiagonalization~1a", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
