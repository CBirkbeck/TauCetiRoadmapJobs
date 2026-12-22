<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7932388158 -->
Review (codex) of 4ca850b

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources: the sampled definitions/statements, the assembly, and additional area, carrier-comparison, route, source-comparison and docstring passages. OAI26lib supplies all 16 numbered sections carrying external statement locators; §2.2 gives its own comparison route. Its modules and collection catalogue, and OAI26's contents, were compared with the five layers: the format/geometry/interface/assembly organization is independent. No copied prose or reused figure/table was found; formal-definition licence treatment remains a human question below.

**Research link:** OpenAI (2026), OAI26lib, FF/NoPatch.no_patch supplies the obstruction used by the residue planar-price programme; README §§4.3–5.2 connect it to the dyadic tensor-price programme and the stated arithmetic consumers. OAI26 §16 is explicitly a different tensor diagonal, not evidence for the port-map theorem.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these interfaces and headlines. The field is combinatorics and tensor mathematics; finite sets, multisets and rational vector spaces are native pinned carriers. Published-mathematics, personal-mathematics and fit tests are met by that decision for this source; no refereed venue is claimed.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the previous cut-generality finding is repaired, and no blocking finding remains. The sampled declarations, new cut examples, current supplier interfaces and five Lean headlines agree with the stated mathematics. Elaboration and both dependency checks pass; there are no small corrections or format notes.

## Previous finding

**F01 — repaired.** The definition in §2.3 of `packages/NoPatchRuleByDiagonalization/README.md`, lines 197–205, now quantifies over arbitrary names and keys and states all four cut clauses. In particular: “Neither ν nor κ is asked to be injective, and K = 0 is allowed.” This restores the generality of the filed text, §10(a), board issue 40685. OAI26lib, D/SeparatorSpec.lean, Cut, extraction lines 74–78, has precisely these four clauses, with no injectivity or positive-K binder. Its SepScheme, lines 85–89, separately requires injective names, and HasSeparator, line 96, separately supplies positive K.

The repaired convention, Layer 2 introduction and dependencies, §4.1, ownership paragraph and supplier contract consistently distinguish this definition from the restriction in PlanarPricesInPositiveCharacteristic §2.2. The new Checks at lines 217–219 distinguish repeated names, the empty map at K=0, and a key naming a vertex outside its own block. Their computations appear below. No remaining instance of the original narrowing was found. The comparison sentence in §4.1 is correct because both supplied separator schemes have injective names and positive block size.

## Verified sound

Read the package's README, Suggested.lean, metadata, sources and empty additions manifest, and compared all 13 sections of the filed text. This is a repair review: the earlier review's computed adversarial rows are retained for unchanged material; the sampled targets were reopened, and the changed cut passages and their uses were checked afresh. No conclusion here relies on a prior row that merely said “checked”. No maintainer notes were supplied.

The package has general readings for every m≥2, no selected-prime restriction, no executable computational algorithm, no sorry'd data or set_option, and no supplier gap. The circuit language specifies mathematical circuit size. The metadata's math.CO and core=true agree with the combinatorial objects and theorem. No supplier addition or package-text edit was made in this review.

### Lean and headline coverage

`lake env lean` on `packages/NoPatchRuleByDiagonalization/Suggested.lean`, run from the pinned content checkout, exited 0 with exactly five warnings, all “declaration uses sorry”, at lines 388, 493, 499, 532 and 538. All imports exist; no Tau Ceti object build was needed. A separate copy with `#check @name` for all 64 declarations also elaborated. Reading, scale, finite vertex type, pin-count hypothesis and socket-injectivity binders agree with the README; no standing hypothesis disappeared.

The four headline groups are failure of the patch rule in every reading; incompatibility of the host diagonal and phases A/B; pin-count equality implying a value increment of one; and socket existence plus uniqueness. They are represented by all five sorried theorems. The module docstring explicitly names the additional conditional assembly §5.1(b) and its missing compression/certificate carriers; no free predicate stands in for them. The definitions retained in the file feed these headlines. Every own backticked declaration named in the README resolves in this namespace.

For every sorry, a copy tested `simp`, `rfl` and `infer_instance` with a failure guard requiring that none solve the goal. The copy elaborated with the same five sorry warnings and no guard failure. Inspection of the pinned definitions found no single existing library lemma giving these statements on their carriers. The pin theorem requires finite regrouping; socket uniqueness requires injectivity and function/structure extensionality. No headline is a boundary calculation or restated Check.

### Adversarial computations

The unchanged rows below retain the earlier review's explicit computed values, checked against the present formulas. The finite-involution counts, three areas, binary indicator and all new cut cases were also recomputed in this round. Powers involving the scale are evaluated symbolically. Interface rows test the hypotheses and quantifiers, not a replacement for the source proofs.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weights and product | e = −1; a = 1,b = −1 | dyadic weight 1/2; residue weight 0; residue product 0 versus weight(a+b)=1 | correct, genuinely different readings | none |
| 1.1 expansions | empty family; x=3 with (1,1),(0,1) | empty sum 0: x=0 dyadically, x≡0 modulo m; nonempty dyadic sum 2+1=3, residue exponent condition false | correct | none |
| 1.2 circle and symmetry | m=3, difference 13/5; negative difference | nearest distances both 2/5; radius 3/10 fails, 2/5 succeeds | correct | none |
| 1.2 error composition | 0,1/2,1 modulo 2 | two distances 1/2; total distance 1, not ≤1/2 | strict budget conditions needed | none |
| 1.2 summation count | two copies of 1 modulo 4, k=n=l=0 | individual distance 1; sum distance 2>1; count 2>2^0 | negative control correct | none |
| 1.2 diagonal separation | m=1,2,3,4, difference 1 | minimum distances 0,1,1,1 respectively; for all m≥2 and z≤0 or z≥1, distance ≥1 | m≥2 is necessary | none |
| 1.3 large scales | f=10^5000,u=2f,T=2^(4f) | T^f=2^(4f²); 4f²<2^(4f)=T; B(1)=2^T | construction and constants agree | none |
| 1.3 non-scale/neighbours | T=f+1; flip one bit twice | log₂(T^f)>16000f>f+1; 0→1→0 and 1→0→1 | both Checks hold | none |
| 1.4 presentations | Fin 5, Fin 1; constant −1 | length 3,0; image test on 000…111: 1,1,1,1,1,0,0,0; every digit of −1 is 1 | correct | none |
| 1.4 zero and monotonicity | no slots, no gates; w′≥w,k′≥k | emitted vector 0; gate count 0≤k′; max(4,w)≤max(4,w′), 2^k≤2^k′ | correct | none |
| 2.1 areas | unit square; ports 0,2,1,3; reversed square | total/boundary area 2/2 in port order, 2/0 in reordered boundary, −2/−2 reversed | orientation control works | none |
| 2.1 boundary hypotheses | paired ports, boundary [0]; repeated stub boundary [0,0,1] | with values a,−a,0,0, boundary sums a and a, versus claimed zero only under distinct-stub hypotheses | hypotheses necessary | none |
| 2.1 repeated dart/open lifting | four stubs, boundary [0,0] | all flows 0; both areas 0; requested boundary (1,0),(−1,0) has unequal entries and cannot equal (u0,u0) | disk does not imply open lifting for arbitrary lists | none |
| 2.1 empty map/zero-terminal panel | empty map; one vertex, four stubs, no terminals | empty arc count 0≤200k; all exposed-empty flows on stub vertex zero, area 0=0 | correct | none |
| 2.1 coordinate comparison | scalar flow u | vector flow (u,0) has first coordinate u; both vertex sums and partner sums are (0,0) | surjectivity onto scalar flows holds | none |
| 2.2 maps | α=(01)(23), σ=(0123); α=(02)(13) | faces 3,1; Euler values 1−2+3=2 and 1−2+1=0 | correct convention | none |
| 2.2 minors | path u–v–w, blocks {u,v},{w} | 2 directed arcs, 1 unordered edge; {u,w} induced edge count 0 and is disconnected | correct branch-set condition | none |
| 3.1 values and pins | only pin 1 has count 1; adding 1 at pin 0 | values 1/2 and 0; after increment 3/2 and 1, both increments exactly 1 | correct in both readings | none |
| 3.1 finite sums | r rows, cap 0 or 1 | possible multisets 1 or r+1, equal to (r+1)^0 or (r+1)^1; empty product 1 | finite regrouping has support | none |
| 3.1 wirings | each unoriented cube edge | n independent bits per edge; N L/2 edges; 2^(nNL/2) assignments | reverse reading imposes no extra palindromicity | none |
| 3.2 zero legs | one state of weight −1; empty piece | closed value −1; each empty piece value 1; dyadic sums nonnegative; residue sum of m−1 copies ≡−1 | correct exclusion/contrast | none |
| 3.2 small rules/window | weight 2; residue exponent 0, w≥1 | weight fails {−1,0,1}; (−L+M)w<0<Hw; at w=0 both widths 0 | correct | none |
| 3.3 sockets | four examples with keys 0,1,2,3,4 as appropriate | involution counts 2,1,4,0 for repeated diagonal sockets, distinct sockets, triple coincidence, unbalanced sockets | both directions and uniqueness control hold | none |
| 3.3 full kit | paired socket ((k,h),(k′,h′)) | reversal ((k′,h′),(k,h)) projects to (k′,k) and (h′,h); duplicate full sockets imply duplicate base sockets | assembly implication holds | none |
| 3.4 bundle/gate | empty tuple,j=0; accepted cτ=1,j=−1,−2 | empty product 1, coefficient 0 or 1; coefficients (1,1/2) dyadic versus (1,0) residue | compression forces acceptance at (0,0) | none |
| 3.4 finite configurations/slab | repeated record; one-vertex signed slab; empty kit over ℕ | repeated record repeats port-0 socket; slab values +1,−1; empty kit has 0 configurations and value 0 | correct | none |
| 3.5 looms | no marks, empty multiset | marked count 0 versus N≥1; no valid multiset, value 0; each valid multiset has N marks | correct | none |
| 4.1 panel certificates and budget | b=0 nonempty stub panel; f(n)=B(10^24·32^n) | panel area 0=0 but root count 0; f(n)^32=2^(10^24·32^(n+1)T)=f(n+1)≥4096 | b≥1 and budget checks work | none |
| 4.2 types A/B | their cap and fastness parameters | cap ratio B(10^20+10^899)>1; widths B(1000)≤B(30000), costs B(10^200)≤B(10^600) | fastness inclusion does not give smallness inclusion | none |
| 4.3 class use | four assembly signatures | class-argument counts 0,4,2,0; SR occurs in inputs 2 and 3; NS→PC and GA→MS | agrees with sources | none |
| 5.1 and 5.2 | same F,A,B,x after thresholds | upper error 1/4+1/4=1/2; lower distance ≥1; contradiction 1≤1/2 | quantifiers close correctly, for both readings | none |

| 2.3 repeated names | two vertices joined at port 0, ν=κ=0, a=1, K=2 | block {u,v}, leader u, size 2≤2, cross=0; bound 0≤2+2k | valid without injective names | prior F01 repaired |
| 2.3 block size zero | empty map; one stub vertex | empty: sizes [], cross=0, bound 0≤0; nonempty: block size 1>0 | exactly empty maps admit K=0 | none |
| 2.3 leader negative control | names (0,1,2), keys (2,2,0) versus (0,0,2), edge u–v | first block has names {0,1}, missing key 2; second partition has leaders u,w, sizes 2,1≤2, cross=0 and 0≤3+2k | first fails, second passes for every a | none |
| 2.3 shrink and directed cut | two vertices joined by one edge, distinct singleton keys, K=1 | cross=2, bound 2a≤2+k; at k=0, a=1 passes (2=2), a=2 fails (4>2); a=0 gives 0≤2+k | excludes counting an edge only once | none |
| 4.1 repaired comparison | CS and MS schemes on injective names | CS K>0; MS K=2^(10^950 T)≥2; both meet K≥1 | no change to supplied classes | none |

### Source sample

All 15 seeded targets were compared with the named declarations at commit 25d68c0, together with §§1.1 and 5.2. No author locator is marked unverified. These are file/declaration locators rather than theorem/page citations; no missing theorem number or inferred PDF page was substituted. D and FF denote the source folders specified in the README. Each extraction line below is qualified by its module.

| target | OAI26lib source opened | decisive agreement |
|---|---|---|
| 1.1 | D/Flavor.lean, Flavor, cash, modulus, Expands, lines 15–46 | residue exponents must all vanish; dyadic and residue weights differ |
| 1.2 | D/Near.lean, Near, sum_budget, trans_budget, diag, lines 26–29, 85–88, 111–125 | integer witness, cardinal bound and strict error budgets retained |
| 1.3 | D/Scale.lean, Scale and exists_large, lines 39–73 | B is definitionally 2^(iT); explicit scale construction agrees |
| 1.4 | D/DSL.lean, Makes, Digits, Codec, Easy, Fast, fin, lines 52–97, 164–173; D/SoupFast.lean, FastData | per-digit derivations and image recognition are distinct conditions |
| 2.1 | D/Map.lean, Map, Preconn, Part; D/Disk.lean, lines 45–84 | arbitrary exposed lists; factor-two area; panels allow zero terminals |
| 2.2 | D/Map.lean, Part, line 142; D/SeparatorSpec.lean, arcs and Sparse, lines 38–48 | original comparison route, with nonempty branch sets and two arcs per edge |
| 2.3 | D/SeparatorSpec.lean, Cut, lines 74–78 | arbitrary names/keys, natural a,K, four clauses exactly |
| 3.1 | D/Soup.lean, Valid, val_by_pin, val_eq_one_add, lines 106–124, 147–148, 199–209 | finite regrouping and increment at pin zero; empty-coordinate comparison explicit |
| 3.2 | D/PatchLocal.lean, Small and partition, lines 39–43, 74–83; D/PatchSpec.lean, lines 36–83 | state/message/weight bounds, positive leg count and uniform expansion |
| 3.3 | D/GrammarSocket.lean, lines 149–151, 175–196, 249–257; D/GrammarProject.lean, Deck.full, lines 312–338 | balance iff involutive realization; injectivity gives uniqueness; projection gives assembly |
| 3.4 | D/GrammarKnit.lean, lines 34–81, 154–189; D/GrammarSpec.lean, lines 77–127 | heat is unused free data; Δ arbitrary for kits, finite for compression; all bounds agree |
| 3.5 | D/PhaseALoom.lean, lines 44–93 | input marks, charge inequalities, cap and exponent range agree |
| 4.1 | D/DiskSpec.lean, lines 22–57; D/SeparatorSpec.lean, lines 80–141; D/SeparatorGraded.lean, Numeric, lines 232–246; D/MesoSpec.lean, lines 74–94 | seven interfaces and their hypotheses agree with the cited supplier |
| 4.2 | D/Final.lean, PhaseA; D/SoupFast.lean, PhaseB; D/Host.lean, HostDiagonal | common scale threshold first; diagonal host chosen before soup |
| 4.3 | D/HostSimulate.lean, stepFlavor, lines 457–462; D/GrammarStep.lean, lines 709–717; D/PhaseA.lean, lines 143–144; D/PhaseBOutput.lean, lines 540–548 | class arguments respectively 0,4,2,0, as stated |
| 5.1, 5.2 | D/Final.lean, diagonal_impossible, lines 37–47; FF/NoPatch.lean, no_patch, lines 23–35 | same-input contradiction; seven class terms supplied before the four inputs |

The source's use of Nonempty Coord is explicitly compared in §3.1 with the supplier's wider carrier: adding one zero-charge coordinate preserves valid multisets and all relevant bounds. The local-rule, arbitrary-coordinate kit, arbitrary-boundary and zero-terminal comparisons are likewise stated explicitly. None silently substitutes a special case for the filed object.

### Suppliers, ownership and pins

The current heads of ArithmeticTensorPricesPartII (pull request 6991), §8.1, and PlanarPricesInPositiveCharacteristic (pull request 7654), §§2.1–2.5, were reopened. Their README locators are respectively `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, line 683 onward, and `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, lines 115, 140, 184, 224 and 241. The restricted cut is at line 148. PlanarMaps §§1.1–1.2 and LaplacianSpectraAndSpanningTrees §11.3 were read on main, at README lines 202, 262 and 976 respectively; their opening scopes were also read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales; explicit existence route added here |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | derivability and presentations |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | distinct-stub restriction |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | limited/sparse maps and positive-terminal panels |
| 2.2 | PlanarMaps §§1.1 and 1.2 | yes | yes | fixed-point-free involution; nonempty transitive dart action |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | disjoint nonempty connected branch sets |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | arc bound 200(#s+k) |
| 3.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, hosts and their fastness |
| 3.1 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | residue values |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic patch bounds |
| 3.2 | PlanarPricesInPositiveCharacteristic §§2.1 and 2.3 | yes | yes | residue rule and pieces |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | finite-coordinate kits and balance |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic compression |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | residue compression |
| 3.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scale and processors |
| 3.5 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments/tests |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | seven classes; cuts restricted to distinct names and K≥1 |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps and scales |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic HD/PA/PB instances |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | residue instances |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | four unconditional dyadic inputs imply versions with hypotheses |
| 4.3 | PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 | yes | yes | classes discharge the conditional versions |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inputs and crossing implication |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | residue failure |

| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | four-port maps and involution |
| 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | partitions, sparsity and directed cut size; general cut is defined here |

These resolutions also cover the corresponding convention, scope and supplier-contract citations. The changed §4.1 retains the supplier's classes; its new §2.3 prerequisite supplies only the wider cut predicate. No upward citation, two-way supply, dropped supplier id or competing addition was found. The package index and main tree contain no second copy of this roadmap. The object search over main and open heads returned the dyadic host at ArithmeticTensorPricesPartII §8.1 and the residue/cut forms at PlanarPricesInPositiveCharacteristic §§2.1–2.5. General cuts remain here because the supplier is open and its current predicate is narrower.

Mechanical outputs:

```text
depcheck: 72 roadmaps, 263 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a727fc08bfd8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII; dyadic formats and inputs belong to ArithmeticTensorPricesPartII §8.1, residue instances and seven classes to PlanarPricesInPositiveCharacteristic §§2.1–2.5, and the unified readings and wider cuts to this package. The rank-test and thick-cross roadmaps concern operators, jets and twisted bundles, not these port-map cuts or soup/host formats. There were no closest-on-main entries.

Pinned declarations opened include `AddCircle.norm_eq` in Mathlib/Analysis/Normed/Group/AddCircle.lean:70, `round_le` in Mathlib/Algebra/Order/Round.lean:160, `Nat.clog` in Mathlib/Data/Nat/Log.lean:336, `ZMod` in Mathlib/Data/ZMod/Defs.lean:138, `Filter.atTop` in Mathlib/Order/Filter/AtTopBot/Defs.lean:43, `Relation.ReflTransGen` in Mathlib/Logic/Relation.lean:382, `finprod` in Mathlib/Algebra/BigOperators/Finprod.lean:102, and `Int.testBit` in Batteries/Data/Int.lean:19. `TauCeti.PermutationTriple.IsConnected`, TauCeti/Combinatorics/PermutationTriple/Basic.lean:450, explicitly includes n≠0; the package correctly excludes the empty map from its comparison. Searches of the pinned sources by the port-map, socket, soup and separator objects found no existing headline theorem on these carriers. The universe-smallness near-match is unrelated to small local rules.

Downstream use: patch-rule failure, 6 clauses: reading and m≥2 → §1.1; local rules/size → §3.2; disk pieces → §§2.1,3.2; uniform expansion bounds → §3.2; four inputs → §4.3 and its resolved suppliers; contradiction → §5.1. `not_patchRule` states the assembled headline on these carriers.

Downstream use: diagonal assembly, 5 clauses: arbitrarily large common scale → §1.3; fast host chosen before soup → §4.2; two approximations → §§4.2–4.3; same-input value increment → §§3.1,4.2; error separation → §§1.2,5.1. The incompatibility theorem is present; the larger conditional carrier requirements are identified in the docstring.

Downstream use: sockets, 4 clauses: finite vertex family → §3.3 and Fintype V; balanced multiset → sockets/Balanced; involutive realization → PortMap.Realises; uniqueness under injective sockets → §3.3(a)(ii). Both Lean theorems retain the necessary hypotheses.

Filed text: 13 sections compared; departures: none.

## Filed text

All rows refer to the filed text in board issue 40685. The source-development status and conditional status of the named-input assembly are retained. The older PlanarPricesInPositiveCharacteristic section numbers follow the same text to §§2.1–2.5, not to another owner.

| filed section | package location | disposition |
|---|---|---|
| 1 | §§1.1–1.2 | reworded; two readings, nearness, budgets and differing values |
| 2 | §1.3 | reworded; arbitrary large scales |
| 3 | §1.4 | cited: ArithmeticTensorPricesPartII §8.1; easy functions/emissions retained |
| 4 | §§2.1–2.2 | reworded; arbitrary lists and zero-terminal panels retained; limited/sparse vocabulary cited to its owner |
| 5 | §§3.1,4.2 | cited: ArithmeticTensorPricesPartII §8.1; joint values and explicit empty-coordinate comparison retained |
| 6 | §3.2 | reworded; exact patch bounds retained |
| 7 | §§3.3–3.4 | reworded; sockets, decks, heat, arbitrary Δ and compression retained |
| 8 | §3.5 | reworded; looms and validity |
| 9 | §4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d) |
| 10 | §§2.3,4.1 | reworded: general cuts restored; classes cited to PlanarPricesInPositiveCharacteristic §2.2(e)–(g) |
| 11 | §§4.2–4.3 | reworded; four inputs with their class hypotheses |
| 12 | §§5.1–5.2 | reworded; conditional and assembled forms both retained |
| 13 | Scope and ownership; References | reworded; different manuscript diagonal distinguished |

## Beyond the filed text

Added negative controls for the definitions, finite-count bounds, connectedness and minor comparisons, explicit diagonal incompatibility, and supplier-instance comparisons. This repair adds the repeated-name, zero-block-size and wrong-leader cut controls and the ownership sentence for general cuts; all were tested above.

Source independence: 21 passages compared with 2 sources: the sampled definitions/statements, the assembly, and additional area, carrier-comparison, route, source-comparison and docstring passages. OAI26lib supplies all 16 numbered sections carrying external statement locators; §2.2 gives its own comparison route. Its modules and collection catalogue, and OAI26's contents, were compared with the five layers: the format/geometry/interface/assembly organization is independent. No copied prose or reused figure/table was found; formal-definition licence treatment remains a human question below.

The dependencies force the essential order: values require weights and scales; kits require maps and sockets; the phases use values; the final contradiction uses scales, nearness and the phase interfaces. The README does not reproduce the manuscript's 16-section progression. OAI26 §16 begins on printed page 77 and concerns two external-wire tensors, not these pin-count definitions.

Research link: OpenAI (2026), OAI26lib, FF/NoPatch.no_patch supplies the obstruction used by the residue planar-price programme; README §§4.3–5.2 connect it to the dyadic tensor-price programme and the stated arithmetic consumers. OAI26 §16 is explicitly a different tensor diagonal, not evidence for the port-map theorem.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these interfaces and headlines. The field is combinatorics and tensor mathematics; finite sets, multisets and rational vector spaces are native pinned carriers. Published-mathematics, personal-mathematics and fit tests are met by that decision for this source; no refereed venue is claimed.

## Not verifiable

- The external OAI development was read as source text, not built. The located closed assembly terms support the recorded source status; this review does not independently kernel-check their entire import closure.
- The claim that exactly two proofs throughout all D modules split on the reading was not established exhaustively. The earlier review recorded the same limit; this is not evidence that the claim is false.
- The later Parts II–X were not reviewed as completed proofs. The present statements use the resolved supplier interfaces and located source terms, not an assumed future implementation.
- The downstream arithmetic end goals were compared with the filed motivation; their full proofs are outside this package review.

Automatic checks set aside as false positives: the same-name Small near-match concerns universe resizing, not small local rules.

## Source issues

- **Misprint** in OAI26lib at D/SeparatorSpec.lean, introductory docstring, and D/SeparatorConstruction.lean, HasSeparator.assemblyStep: the source says the block-size parameter is polynomial in shrink; it should be exponential for the displayed choice 1025^(32768a)(8a+1); affects nothing.

## For the human reviewers

- Suggested.lean line 241 uses the conventional wedge name, binders and determinant expression of OAI26lib D/Disk.lean, wedge. The manifest records Apache-2.0; formal-source attribution and licence treatment remain for human review, as in the previous round.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "4ca850b7782d2b738a7303c1d9744cae9045086d", "job": "REV-PKG-NoPatchRuleByDiagonalization~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
