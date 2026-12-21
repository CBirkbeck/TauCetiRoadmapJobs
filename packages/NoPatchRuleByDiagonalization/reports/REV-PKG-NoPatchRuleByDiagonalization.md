<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42076#issuecomment-7930506432 -->
Review (codex) of c6ae29a

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources, including all 15 sampled sections, the final assembly and five additional convention/route/docstring passages. OAI26lib supplies all 15 externally sourced numbered targets; §2.2 explicitly gives an original comparison, and OAI26 is comparison-only. No copied prose found. The collection catalogue and OAI26 contents were opened: the five mathematical layers do not follow the manuscript's 16 sections. Source modules are regrouped by formats, interfaces and assembly; needs force those stages.

**Research link:** OpenAI (2026), OAI26lib, FF/NoPatch.no_patch and ExtendedRiemannHypothesis/Price/TensorHeight.noCrossing connect the port-map diagonal to tensor-price obstructions. The README and filed motivation place it upstream of planar-price and arithmetic applications. OAI26 §16 is a distinct tensor diagonal, not the proof of these targets.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these definitions and all four headlines. The subject is combinatorics and tensor mathematics. Native finite sets, multisets, rational vector spaces and real sums provide its lowest rung. The external assembly terms were read at commit 25d68c0; no refereed venue is claimed.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Importing cuts only for distinct names narrows the filed cut predicate.

   A reader cannot use the filed cut predicate on repeated names, or at block bound zero, although both are permitted by the filed text. In the inherited-objects convention, `packages/NoPatchRuleByDiagonalization/README.md`, line 21, cuts are taken entirely from PlanarPricesInPositiveCharacteristic §2.2. That supplier's definition in `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, line 148 (the Cuts bullet), assumes distinct vertex names and K ≥ 1. In contrast, the filed text, §10(a), board issue 40685, defines cuts for names ν and keys κ without injectivity and for a,K ∈ ℕ. The cited formal source agrees with the filed generality: OAI26lib, D/SeparatorSpec.lean, Cut, extraction lines 74–78, has arbitrary name and key functions and natural a,K; injectivity appears separately in SepScheme, lines 85–89.

   For a witness, take two vertices joined by one edge, all remaining darts stubs, both names 0, both keys 0, a = 1 and K = 2. The sole block is connected, either vertex supplies its leader, its size is 2 ≤ 2, and the cut size is 0, so the required inequality is 0 ≤ 2 + 2k for every k. This is a filed cut, but its names are not distinct. Also the empty map with K = 0 satisfies the filed predicate: all conditions are empty and the bound is 0 ≤ 0. Retain the general cut definition in this roadmap, with its four clauses and the Cut locator, and identify the supplier's distinct-name, positive-K version as its restriction. No change to the supplier's separator existence theorem is needed; the two witnesses above then remain cuts as filed.

**Summary.** Changes are needed because the imported cut predicate does not retain the generality of the filed definition. The Lean file elaborates, the dependency and section checks pass, and the sampled numerical and combinatorial checks agree with the stated formulas. There is one P2 finding, no small corrections and no format notes.

## Verified sound

Read the five package files, all 13 numbered sections of the filed text, and the complete README and Lean statements. No previous review or maintainer notes were supplied. The additions manifest is empty. No sorry'd data, set_option, imported roadmap module, computational implementation, or route restricted to selected moduli was found. The Boolean-circuit predicate specifies a mathematical size bound; it is not an executable algorithm.

The original Suggested.lean elaborated with exit status 0 and precisely five warnings, all declarations using sorry. A separate copy checked all 64 elaborated declaration types with `#check @name`; it also elaborated. Scale, reading, input, finiteness and socket-injectivity binders remain where needed. The finite-type representation of partition functions agrees with the finite-set statements. There are no lost standing hypotheses in the five theorem signatures.

The headline inventory is: failure of the patch rule in every reading; incompatibility of the host diagonal and phases A/B; the pin-count implication; socket existence and uniqueness. These are the five sorried theorems at Suggested.lean lines 388, 493, 499, 532 and 538. The conditional assembly of §5.1(b) is explicitly discussed in the module docstring; its compression and certificate carriers are not defined at the pins. No free predicate substitutes for them. Every kept definition participates in one of the stated headlines.

The one-tactic probe tried simp, rfl and infer_instance at every sorry on a separate copy. None closed; simp reduced the diagonal to the implication between its three predicates but left it unproved. The library search supplied no single pinned lemma proving any of these five statements on these carriers. None is a boundary calculation or a restated Check. In particular the pin theorem needs finite regrouping, and socket uniqueness needs injectivity plus extensionality, not merely unfolding its conclusion.

### Adversarial computations

Values below were recomputed from the displayed definitions; the area, finite-involution counts and bit indicator were also enumerated independently. Symbolic powers are kept symbolic rather than constructing enormous integers. Rows about a class test its stated interface, not its entire existence proof.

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
| inherited cut, filed §10(a) | two connected vertices, ν=κ=0,a=1,K=2; empty graph,K=0 | block size 2≤2, cross=0, bound 0≤2+2k; empty bound 0≤0; supplier injectivity fails in first, K≥1 fails in second | filed generality lost | R01 |
| 4.2 types A/B | their cap and fastness parameters | cap ratio B(10^20+10^899)>1; widths B(1000)≤B(30000), costs B(10^200)≤B(10^600) | fastness inclusion does not give smallness inclusion | none |
| 4.3 class use | four assembly signatures | class-argument counts 0,4,2,0; SR occurs in inputs 2 and 3; NS→PC and GA→MS | agrees with sources | none |
| 5.1 and 5.2 | same F,A,B,x after thresholds | upper error 1/4+1/4=1/2; lower distance ≥1; contradiction 1≤1/2 | quantifiers close correctly, for both readings | none |

### Source sample

All 15 seeded sections were compared with their named source declarations; §5.2 was checked as well. No locator was marked unverified by the author. OAI26lib uses declaration locators, not printed theorem numbers or PDF pages. In the following table, D and FF have the meanings fixed in the README; extraction lines refer to the separately fetched module named in the same row.

| target | source opened and decisive location | result |
|---|---|---|
| 1.1 | D/Flavor.lean, Flavor, cash, modulus, Expands | two readings and residue exponent-zero requirement agree |
| 1.2 | D/Near.lean, lines 26–29, 71–125 | all error inequalities agree; circle comparison independently follows from the pinned norm formula |
| 1.3 | D/Scale.lean, lines 39–73 | definitional B replaces an explicitly constrained B field; existence argument agrees |
| 1.4 | D/DSL.lean, lines 44–173; D/SoupFast.lean, lines 61–106 | list circuits encode finite derivations; digitwise rather than simultaneous cost retained |
| 2.1 | D/Disk.lean, lines 43–84; D/Map.lean, Preconn, induce, Part | arbitrary exposed lists and zero-terminal panels agree with the source |
| 2.2 | PlanarMaps §§1.1–1.2; LaplacianSpectraAndSpanningTrees §11.3 | original comparison, not a claimed external theorem; branch sets and nonempty dart condition verified |
| 3.1 | D/Soup.lean, lines 74–216; D/Host.lean, lines 63–73 | counts, caps, sparsity, wiring and fastness agree; empty coordinates explicitly compared with the source's nonempty coordinates |
| 3.2 | D/PatchLocal.lean, LocalRule.Small, Matched, partition; D/PatchSpec.lean, lines 36–83 | bounds and quantifier order agree |
| 3.3 | D/GrammarSocket.lean, lines 149–169, 249–257; D/GrammarProject.lean, lines 312–338 | existence, uniqueness and full-kit assembly agree |
| 3.4 | D/GrammarKnit.lean, lines 69–128, 154–189; D/GrammarSpec.lean, lines 84–127 | finite configurations, compression bounds and CP quantifiers agree |
| 3.5 | D/PhaseALoom.lean, lines 44–93 | marks, charge inequalities and exponent/cap bounds agree |
| 4.1 | D/DiskSpec.lean, lines 22–57; D/SeparatorSpec.lean, lines 74–141; D/SeparatorGraded.lean, Numeric; D/MesoSpec.lean, lines 74–94 | seven interfaces agree with supplier instances; general cut discrepancy is R01 |
| 4.2 | D/Final.lean, PhaseA; D/SoupFast.lean, PhaseB; D/Host.lean, HostDiagonal | thresholds precede scales; host precedes soup |
| 4.3 | D/HostSimulate.lean, stepFlavor, lines 457–462; D/GrammarStep.lean, lines 709–717; D/PhaseA.lean, lines 143–144; D/PhaseBOutput.lean, lines 540–548 | the four terms and exactly the stated class arguments are present |
| 5.1, 5.2 | D/Final.lean, lines 37–59; FF/NoPatch.lean, lines 23–35 | unconditional assembly supplies all seven classes, then uses the four inputs |

Also opened the seven class assembly terms in DiskRouting, SeparatorTree, DiskPanel, SeparatorConstruction, SeparatorNumeric and SeparatorMeso, and the dyadic assembly in ExtendedRiemannHypothesis/Price/TensorHeight.lean, lines 41–48. These support the recorded formal-development status; the external development was read, not built. OAI26 §16 starts on printed page 77, as its contents and running head show; its external-wire tensors and controller diagonal differ from this package's pin/soup formulation.

### Ownership and suppliers

Read the scope and ownership of the five distinct closest roadmaps, and the two comparison suppliers. ArithmeticTensorPrices on main supplies price and crossing notions, not these port-map formats. ArithmeticTensorPricesPartII §8.1 supplies the dyadic objects and inputs. PlanarPricesInPositiveCharacteristic §§2.1–2.5 supplies the residue specialization and common certificates. This package cites those instances and gives the joint reading, extended carriers and comparisons; it does not claim to construct geometric prices anew. RankTestsAndBlockApproximation uses operator tuples and rank testers; RankGapsOnThickCrosses uses geometric flags and cochains. Their similarly named cuts, panels, compression and looms are different objects.

The supplied overlap facts contained no dropped id, competing addition or second copy. The live object search was run across roadmaps and compared with the package index. No same-name folder on main was found. The main roadmaps PlanarMaps, LaplacianSpectraAndSpanningTrees and ArithmeticTensorPrices were read as examples of existing mathematical organization, without enforcing their layout on this package.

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
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes for seven classes | its cut definition is narrower than filed; R01 |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps and scales |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic HD/PA/PB instances |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | residue instances |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | four unconditional dyadic inputs imply versions with hypotheses |
| 4.3 | PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 | yes | yes | classes discharge the conditional versions |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inputs and crossing implication |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | residue failure |

Supplier evidence: ArithmeticTensorPricesPartII, pull request 6991, README §8.1 begins at line 683 and its inputs immediately after the definitions; PlanarPricesInPositiveCharacteristic, pull request 7654, README §§2.1–2.5 begin at lines 115,140,184,224,241. Comparison suppliers: PlanarMaps README lines 202 and 262; LaplacianSpectraAndSpanningTrees README line 976. Citations in conventions, ownership and supplier contracts were compared with the same passages, including the generality restriction reported in R01.

Mechanical outputs:

```text
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 7f39c2bf1390 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, RankGapsOnThickCrosses, ArithmeticTensorPrices; dyadic formats/inputs belong to ArithmeticTensorPricesPartII §8.1, residue instances and seven certificate theorems to PlanarPricesInPositiveCharacteristic §§2.1–2.5, crossing prices to ArithmeticTensorPrices; the other two share vocabulary but no object. The general cut extension needed by R01 belongs here, retaining the supplier's restriction by citation.

Pinned library declarations opened: Mathlib/Analysis/Normed/Group/AddCircle.lean:70 (`AddCircle.norm_eq`); Mathlib/Algebra/Order/Round.lean:160 (`round_le`); Mathlib/Data/Nat/Log.lean:336 (`Nat.clog`); Mathlib/Data/ZMod/Defs.lean:138 (`ZMod`); Mathlib/Order/Filter/AtTopBot/Defs.lean:43 (`Filter.atTop`); Mathlib/Logic/Relation.lean:382 (`Relation.ReflTransGen`); Mathlib/Algebra/BigOperators/Finprod.lean:102 (`finprod`, with additive finite sums); TauCeti/Combinatorics/PermutationTriple/Basic.lean:450 (`PermutationTriple.IsConnected`). The last explicitly includes n≠0, unlike port-map connectedness. Searches for the objects and their structure fields found no pinned port-map patch-rule or host-diagonal theorem. The apparent Small match concerns universe resizing, not bounds on local rules.

Downstream use: failure in every reading, 6 clauses: reading and m≥2 → 1.1; patch size and local rules → 3.2; pieces/disks → 2.1 and 3.2; expansion bounds → 3.2; four inputs → 4.3 and the two suppliers; contradiction → 5.1. `not_patchRule` states this on the actual defined objects.

Downstream use: conditional diagonal assembly, 5 clauses: large common scale → 1.3; fast host chosen before soup → 4.2; two approximations → 4.2–4.3; same-input value gap → 3.1 and HD; error contradiction → 1.2 and 5.1. The incompatibility theorem is present; the compression/class formulation omitted from Lean is identified in its docstring.

Downstream use: socket realization, 4 clauses: finite vertex family → 3.3 and the Fintype binder; balanced multiset → sockets/Balanced; involutive matching → PortMap.Realises; uniqueness under injective sockets → 3.3(a)(ii). Both Lean signatures retain these conditions.

Filed text: 13 sections compared; departures: R01.

## Filed text

All rows refer to the numbered sections of the filed text in board issue 40685.

| filed section | package location | disposition |
|---|---|---|
| 1 | 1.1–1.2 | reworded; readings, circle and error calculus retained |
| 2 | 1.3 | reworded |
| 3 | 1.4 | cited: ArithmeticTensorPricesPartII §8.1 for derivability/presentations; easy/emissions retained |
| 4 | 2.1–2.2, conventions | reworded; general lists and zero-terminal panels retained; limited/sparse objects cited to PlanarPricesInPositiveCharacteristic §2.2 |
| 5 | 3.1,4.2 | cited: ArithmeticTensorPricesPartII §8.1; nonempty-coordinate source variant and harmless extra coordinate explicitly compared |
| 6 | 3.2 | reworded; full bounds supplied |
| 7 | 3.3–3.4 | reworded; heat retained as kit-with-heat, forgotten only where irrelevant |
| 8 | 3.5 | reworded |
| 9 | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d), with matching class statements and routes |
| 10 | 4.1 and conventions | NOT CARRIED in full: general cut predicate narrowed, R01; remaining classes cited to PlanarPricesInPositiveCharacteristic §2.2(e)–(g) |
| 11 | 4.2–4.3 | reworded; class hypotheses retained |
| 12 | 5.1–5.2 | reworded; conditional form and unconditional assembly retained |
| 13 | Scope and ownership, References | reworded; separate manuscript argument distinguished |

The filed older PlanarPricesInPositiveCharacteristic numbering was followed to the same text at §§2.1–2.5, not redirected to another owner. Named-statement status is retained through the source proof locators and descriptions of later routes. The external no_patch term supplies the classes, so the unconditional Lean statement does not weaken the filed result.

## Beyond the filed text

Added explicit negative controls for nearness, scales, presentations, arbitrary exposed lists, socket collisions, zero legs, weights, infinite coordinates and empty looms; finite-count bounds; the connectedness equivalence and arc-to-edge factor in the comparisons; the explicit diagonal incompatibility headline and supplier-instance comparisons. These were included in the checks above. The end-goal overview follows the filed motivation.

Source independence: 21 passages compared with 2 sources, including all 15 sampled sections, the final assembly and five additional convention/route/docstring passages. OAI26lib supplies all 15 externally sourced numbered targets; §2.2 explicitly gives an original comparison, and OAI26 is comparison-only. No copied prose found. The collection catalogue and OAI26 contents were opened: the five mathematical layers do not follow the manuscript's 16 sections. Source modules are regrouped by formats, interfaces and assembly; needs force those stages.

Research link: OpenAI (2026), OAI26lib, FF/NoPatch.no_patch and ExtendedRiemannHypothesis/Price/TensorHeight.noCrossing connect the port-map diagonal to tensor-price obstructions. The README and filed motivation place it upstream of planar-price and arithmetic applications. OAI26 §16 is a distinct tensor diagonal, not the proof of these targets.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these definitions and all four headlines. The subject is combinatorics and tensor mathematics. Native finite sets, multisets, rational vector spaces and real sums provide its lowest rung. The external assembly terms were read at commit 25d68c0; no refereed venue is claimed.

## Not verifiable

- The external OAI development was not built. Reading closed proof terms and their signatures verifies the stated locators and hypotheses, not independent kernel checking of their full import closure.
- The assertion that exactly two proofs in all 76 modules split on the reading was not exhaustively established; Clip and GrammarExpand were fetched, but a full collection-wide exclusivity audit is outside the evidence recorded here.
- The later Parts II–X have no supplied package heads or source text in this review. Their promised routes were not reviewed; no mathematical prerequisite here was accepted solely on that promise.
- Full proofs of the downstream arithmetic end goals were not audited; the end-goal sentence was compared with the filed motivation, and this review tests the package's own downstream interfaces.

Automatic checks set aside as false positives: the same-name Small lead is universe smallness, not LocalRule.Small; no mathematical duplication follows from it.

## Source issues

- **Misprint** in OAI26lib at D/SeparatorSpec.lean, introductory docstring, and D/SeparatorConstruction.lean, HasSeparator.assemblyStep: the source says the block-size parameter is polynomial in shrink; it should be exponential for the displayed choice 1025^(32768a)(8a+1); affects nothing.

## For the human reviewers

- Suggested.lean's wedge definition (line 241) uses the same conventional name, binders and determinant expression as OAI26lib D/Disk.lean, wedge. The manifest records Apache-2.0; review formal-source attribution/licence treatment for this and structurally similar definitions.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c6ae29a432a24c5cd0b0ca96069e4d54ea7be27e", "job": "REV-PKG-NoPatchRuleByDiagonalization", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
