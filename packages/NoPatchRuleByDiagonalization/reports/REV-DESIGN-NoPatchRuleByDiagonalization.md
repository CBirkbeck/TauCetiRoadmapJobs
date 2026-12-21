<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41683#issuecomment-7921791471 -->
Review (codex) of 5d468d8

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources, with no copied prose identified; largest share OAI26lib, all 16 source-bearing target locator blocks. Its source modules were compared by mathematical content and imports: the design groups value definitions from Soup, GrammarKnit and PhaseALoom together and separates their specification and assembly. OAI26's contents (printed p. 6) instead runs spectral prices, wire networks and an external-wire diagonal, not these five layers. The design's order is supported by its explicit needs: readings precede values, values precede phases, and phases precede the diagonal.

**Research link:** The README connects the patch obstruction through planar tensor prices to divisor classes and function-field BSD, and dyadically to its named arithmetic consumers. OpenAI (2026), FF/NoPatch.lean, formally states the obstruction; OAI26 §16, printed pp. 77–83, describes a different tensor diagonal. The further arithmetic implications were not proved in this review.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed status and research fit. The opened Flavor, Map, Soup, Grammar, Final and NoPatch declarations carry the central notions and headline obstruction. The subject is mathematics (combinatorics, tensor theory and circuit complexity); elementary finite carriers meet the pinned libraries. No independent refereed venue is claimed.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The unique-realisation Check needs unequal off-diagonal keys.

   The Check of 3.3, line 275 of `packages/NoPatchRuleByDiagonalization/design/README.md`, asserts uniqueness under a condition that still permits repeated sockets. Set a = b = c = 0 and d = 1. Its sockets are (0,0), (0,0), (0,0), (1,1), and c ≠ d holds. There are four realising involutions: the identity and the three transpositions on ports 0, 1, 2, each fixing port 3. In particular both the identity and the claimed pairing (0 1) realise the record. This does not refute 3.3(a)(ii), which correctly assumes injectivity of the sockets; OAI26lib, D/GrammarSocket.lean, Map.Match.unique, extraction lines 254–257, has that hypothesis.

   Add a ≠ b to this Check, retaining c ≠ d. Then the two off-diagonal sockets are distinct and neither is diagonal, so the four sockets are distinct. With a = 0, b = 1, c = 2, d = 3, enumeration gives exactly (0 1), fixing 2 and 3. Retain the coincident-key instance as a negative control if useful.

2. **F02** (P2) Importing bounded local rules drops the filed integer-weight carrier.

   An implementer following 3.2, line 231, inherits local rules from ArithmeticTensorPricesPartII §8.1, whose weights are restricted to −1, 0, 1. The filed text, board issue 40685 §6(a), instead defines arbitrary integer weights and puts the restriction into smallness. This distinction is explicit in OAI26lib, D/PatchLocal.lean, LocalRule and LocalRule.Small, extraction lines 29–43: the weight field is integer-valued and its bound belongs to Small. A one-state rule with weight 2 and all messages (0,0) is a filed local rule, and its one-vertex closed partition function is 2; it is not a local rule of the imported carrier. The comparison at line 237 establishes agreement only for small rules, not for the filed general definition.

   Keep the supplier citation for bounded rules and the patch theorem, but state the filed arbitrary-integer-weight local rule and its partition function here, with smallness carrying the weight bound. The weight-2 example must remain a legal rule that fails smallness. Apply the same carrier distinction to the plan's 3.2 and to slabs using these rules. The headline patch rule need not change.

3. **F03** (P2) The kit and deck definitions impose finiteness on a coordinate set that was filed as arbitrary.

   The definitions in 3.3 and 3.4, lines 257 and 281, only provide kits, decks and gates over finite Δ. The filed text, board issue 40685 §7(b)–(d), permits an arbitrary set Δ and imposes finiteness only in §7(f), for a compression. The source agrees: OAI26lib, D/GrammarKnit.lean, Knit, Kit and CostGate, extraction lines 34–52, 154–175, have an arbitrary type D; D/GrammarProject.lean, Deck, lines 312–314, does too. Finiteness is added by Grammar.Compression in D/GrammarSpec.lean, lines 84–88.

   For a concrete separator, take Δ = ℕ, b = 1 and an empty record set, with empty key set and the unique empty data maps. Its assembly condition is vacuous on nonempty vertex sets. This is a filed kit and a filed deck; a gate has τ = 0 and constant-zero slopes and limits. It is excluded by the design solely because Δ is infinite. Restore arbitrary Δ for these definitions and their full-kit statement; keep finite Δ in compression. Their sums remain finite: configurations have no repeated records by the assembly condition (D/GrammarKnit.lean, Knit.Valid.nodup and its Fintype instance, lines 119–128). Make the corresponding change in plan target 3.3 and its inherited data for 3.4.

4. **F04** (P2) The imported panel definition omits the filed zero-terminal panels.

   The inherited-object convention at line 21 and 4.1's citation use PlanarPricesInPositiveCharacteristic §2.2, whose panel definition requires b ≥ 1. The filed text, board issue 40685 §4(c), defines panels for every natural b, as does OAI26lib, D/Disk.lean, Panel, extraction lines 79–84. This is a genuine carrier difference even though the compression theorem uses positive b. On one vertex with four stubs, mark no terminal and set b = 0. Every flow exposed on the empty list vanishes on all four stubs; total area and boundary area are both 0, and the graph is connected. Thus it is a panel in the filed definition, while the imported definition excludes it.

   Carry the filed panel definition for b = 0 as well as positive b, citing the supplier for its positive-terminal restriction. Keep b ≥ 1 for kits and panel certificates. This also supplies the zero-terminal object used by the Check in 4.1. No source correction or change to the headline theorem is needed.

**Summary.** The conditional diagonal argument is sound, and its four inputs resolve to the stated suppliers with the advertised class hypotheses. Changes are needed for a false socket Check and three departures from the filed carrier definitions. There are four P2 findings, one small correction and no format notes; Lean elaboration is unavailable in this design lane.

## C01 — The library convention overstates which definitions depend on the reading.

The sentence “Every definition of D takes the flavour as a parameter” in Conventions, line 24, is inaccurate: OAI26lib, D/Scale.lean, Scale (extraction lines 39–46), and D/Map.lean, Map (lines 35–37), contain no flavour parameter. Replace it with “The value and approximation definitions carry the reading; the underlying scales and port maps do not.” This agrees with the following sections and changes no result.

## Verified sound

Reviewed all 16 numbered design targets and the plan's statements, hypotheses and prerequisites, with the 15 seeded targets checked against their defining source declarations. Also read the seven-class specification in 4.1. The four findings concern a new Check and lost ambient generality; they do not refute the numerical diagonal, pin regrouping or socket theorem. No prior review or maintainer notes were supplied. No supplier additions are declared.

The mathematical circuit-size definition in 1.4 is background mathematics, not an executable algorithm. The source library was read as text; no downloaded code was run. No route-specific prime restriction, new supplier gap, upward citation or cycle was found. The two readings remain distinct even at modulus 2.

### Adversarial computations

Each value below was recomputed from the definitions; socket counts were additionally enumerated over the 24 permutations of four darts. Symbolic scale calculations avoid expanding the enormous integers.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights and products | e = −1; a = 1, b = −1 | Dyadic weight 1/2, residue weight 0; dyadic product 2·1/2 = 1; residue product 0 versus weight of sum 1 | Correct, including strict inequality | None |
| 1.1 expansion, empty and singleton | x = 3; empty family at m = 2 | ((1,1),(0,1)) sums to 3 dyadically, fails residue exponent condition; (0,1) sums to 1, congruent to 3 modulo 2; empty sum 0, hence x = 0 versus x ≡ 0 | Correct | None |
| 1.2 circle and triangle | μ = 3, difference 13/5; μ = 2, chain 0, 1/2, 1 | round(13/15) = 1; distance 2/5, exceeds 3/10; chain errors 1/2 + 1/2 = 1, final distance 1 | Correct | None |
| 1.2 budgets and obstruction | k = 1, n = 3, l = 2; a = b = 2, c = 1; μ = 1,2,3 | 2·1/8 = 1/4; 1/4 + 1/4 = 1/2; minimum distance of 1 to μℤ is 0,1,1 respectively | Correct; μ ≥ 2 essential | None |
| 1.2 API | empty sum; ε = −1; same endpoints | Sum 0, error 0; absolute value ≥ 0 cannot be ≤ −1; reflexive residual 0 | Correct | None |
| 1.3 scales | f = 10^5000, t = 0, u = 2f, T = 2^(4f) | log₂(T^f) = 4f² < 2^(4f) = log₂(2^T); T = f+1 instead gives f·log₂(f+1) > f+1 | Correct construction and non-example | None |
| 1.4 digits and budgets | five-element and one-element sets; −1; zero emission | Lengths 3 and 0; indicator on 000,…,111 is 1,1,1,1,1,0,0,0; −1 has every bit 1; zero slots sum to 0 | Correct | None |
| 1.4 monotonicity | w = 0→1, k = 0→1 | Allowed arity 4→4; amount bound 1→2; constants use 0 gates in both | Correct, monotone rather than strictly increasing | None |
| 2.1 area and boundary | square edges; reordered square; empty map | Boundary sum (0,0); port area 2; order 0,2,1,3 gives 0; reversed order −2; empty areas 0 = 0, arcs 0 ≤ 200k | Correct | None |
| 2.2 map comparison | α=(01)(23) and (02)(13), σ=(0123) | σα cycles (02),(1),(3), hence χ=1−2+3=2; second has (0321), hence χ=1−2+1=0 | Correct; empty dart set fails supplier connectedness | None |
| 2.2 minors | path u–v–w; blocks {u,v},{w} | Two ordered arcs, one minor edge; 1 ≤ 100(2+k); {u,w} has no internal path | Correct | None |
| 3.1 regrouping and pins | cap 1, zero charges, rows (e,weight)=(0,1),(−1,−1) | Empty multiset plus two singletons: c₀=2,c₁=−1; dyadic S=3/2, residue S=2; counts C₀=3,C₁=−1 give F=5/2 or 3, respectively 1+S | Correct | None |
| 3.1 finiteness and wiring | r rows, cap 0; one hypercube edge of n bits | One empty multiset = (r+1)^0; one independent cable gives 2^n assignments; NL/2 independent edges give 2^(nNL/2) | Correct | None |
| 3.2 patch boundary | no legs, one weight −1; arbitrary weight 2 | Closed value −1 versus a nonnegative sum of empty-piece values 2^e; weight 2 gives closed value 2 and fails Small | Positive-leg restriction correct; arbitrary rule omitted | R02 |
| 3.2 residue window | M=1,L=H=3,w=1 | −2 < 0 < 3; exponent 0 invokes width 1000 | Correct for positive eventual w | None |
| 3.3 sockets | a=b=c=0,d=1; corrected a=0,b=1,c=2,d=3 | Balanced in both cases; first has 4 involutions, second 1; unmatched (0,1) without (1,0) has 0 | Main iff and injective uniqueness correct; Check false | R01 |
| 3.3 full kit | paired key/message sockets | reverse((k,h),(k′,h′))=((k′,h′),(k,h)); projections give (k′,k) and (h′,h) | Assembly projects correctly | None |
| 3.3–3.4 ambient Δ | Δ=ℕ, empty records, b=1 | 0 configurations; empty record data satisfy assembly; gate at zero cost and j=0 has coefficient 1 | Filed carrier exists; design excludes it | R03 |
| 3.4 empty bundle and coefficients | r=0,j=0; c(τ)=1,j=−1,−2 | Product 1; rejected bundle 0 is distance 1 from 1, too large; accepted coefficients 1,1/2 dyadic and 1,0 residue | Correct | None |
| 3.4 slab | one terminal, states of weights 1,−1 and bits 0,1 | Slab values S(0)=1, S(1)=−1; exposed flow zero, areas 0=0 | Correct | None |
| 3.5 looms | no marks; empty multiset | Required mark count N≥1, actual 0; no valid terms and value 0; empty labelling passes every local test | Correct distinction between weavable and valid | None |
| 4.1 panels and budgets | b=0 on one stub vertex; f(n)=B(10^24·32^n) | Terminal obligations empty; flow and both areas 0; f(n)^32=2^(10^24·32^(n+1)T)=f(n+1) | Budget correct; filed panel excluded | R04 |
| 4.2 phases and pins | same pin example as 3.1; cap ratio | Differences F−S=1 in both readings; A-cap/B-cap=B(10^20+10^899)>1 | Correct, small A does not imply small B | None |
| 4.3 class implications | PR true, I2 and its four classes true | CP=true; I3 with SR,MS gives PA=true; I4 gives PB=true; no NS/GA hypothesis needed directly | Correct propositional use | None |
| 5.1 diagonal | thresholds replaced by their maximum, μ=2, z=0,1 | Two errors total 1/2; diagonal residuals abs(1−2z)=1,1; would require 1≤1/2 | Correct contradiction with host fixed first | None |
| 5.2 every reading | dyadic; residue m=2 and m=3 | Same errors 1/2; minimum residual 1 in every case; PR therefore false given supplier inputs | Correct conditional assembly | None |

### Source verification

OAI26lib was checked at commit 25d68c0, by file and declaration (these are code locators, not printed-page citations). All fetched modules used the source service and the existing OAI26lib key; the author's manifest entries remain unchanged.

| Targets | Source declarations opened | Verification |
|---|---|---|
| 1.1 | D/Flavor.lean, Flavor, cash, modulus, Expands, extraction lines 15–47 | Both readings, integer exponents and all-zero residue exponents agree |
| 1.2 | D/Near.lean, Near, err and Near calculus, lines 26–125 | Quantifiers and strict budget inequalities agree; AddCircle comparison is the roadmap's derivation |
| 1.3 | D/Scale.lean, Scale and exists_large, lines 39–65 and proof | B is bundled with its defining equality in the source; equivalent numerical scale data |
| 1.4 | D/DSL.lean, Makes, Codec and standard codecs, lines 44–173; Makes.weaken, line 236; D/SoupFast.lean, Emissions and Emits, lines 61–74 | Joint derivation for sets; per-digit and per-coordinate costs agree |
| 2.1, 2.2 | D/Map.lean, Map, Preconn, induce, Part; D/Disk.lean, Flow, Disk, Panel, lines 58–84; D/SeparatorSpec.lean, arcs, Sparse, cross, lines 38–51 | Empty connectedness and doubled-area convention agree; comparisons are proved here; R04 concerns carrier range |
| 3.1 | D/Soup.lean, Soup, Valid, val_by_pin, Paired, Host.val_eq_one_add, lines 74–216 | Exponent interval and signs agree; source requires nonempty Coord, explicitly discussed by design |
| 3.2 | D/PatchLocal.lean, LocalRule, Small, Matched, partition; D/PatchSpec.lean, Piece, Bounds, CanExpand, PatchRule, lines 36–83 | Positive legs, width bounds, all-input expansion and quantifier order agree; ambient-rule discrepancy R02 |
| 3.3 | D/GrammarSocket.lean, bal_tab, Map.Match.unique, lines 249–257; D/GrammarProject.lean, Deck.full, lines 312–338 | Existence iff balance and injective uniqueness agree; R01 is not in source |
| 3.4 | D/GrammarKnit.lean, Knit, Cfg, Kit, CostGate, bundleValue; D/GrammarProject.lean, CostGate.coeff; D/GrammarSpec.lean, Compression, HasCompression, lines 84–124 | Repeated slab indices, j≤0, total record bound and finite compression coordinates agree; R03 is ambient generality |
| 3.5 | D/PhaseALoom.lean, Loom through val, lines 44–93 | Exact multiset of marked inputs, finite coordinate set and bounds agree |
| 4.1 | D/DiskSpec.lean; D/SeparatorSpec.lean; D/SeparatorGraded.lean, Numeric; D/MesoSpec.lean, MesoScheme | Seven class statements agree with the supplier; proof endpoints opened in DiskRouting, SeparatorTree, DiskPanel, SeparatorConstruction, SeparatorNumeric, SeparatorMeso |
| 4.2, 4.3 | D/Host.lean, HostDiagonal; D/SoupFast.lean, PhaseB; D/Final.lean, PhaseA; HostSimulate Host.stepFlavor; GrammarStep PatchImpliesCompression.stepFlavor; PhaseA CompressionImpliesPhaseA.stepFlavor; PhaseBOutput Recut.stepFlavor | Host precedes soup; phase thresholds precede scale; I2 has PC,OL,SR,CS, I3 has SR,MS, I1/I4 have no class hypotheses |
| 5.1, 5.2 | D/Final.lean, diagonal_impossible, lines 37–47; FF/NoPatch.lean, no_patch, lines 23–35 | Complete numerical assembly; no_patch explicitly supplies the seven classes and four inputs |

The dyadic endpoint in NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean, noCrossing, extraction lines 41–48, supplies the named instances to NoCrossing.assemblyStep as claimed.

The two flavour case splits cited in 1.1 were opened: D/Clip.lean, extraction line 312, and D/GrammarExpand.lean, line 407. The residue branch kills nonzero exponents, and the singleton branch uses exponent zero. An import-closure search across 68 fetched modules found these two proof case splits outside Flavor itself; it did not establish completeness of the claimed 76-file folder.

### Library and ownership audit

At the pins, opened `Mathlib/Analysis/Normed/Group/AddCircle.lean:70` (AddCircle.norm_eq), `Mathlib/Algebra/Order/Round.lean:160` (round_le), `Mathlib/Data/ZMod/Defs.lean:138` (ZMod), `Mathlib/Data/Nat/Log.lean:336` (Nat.clog), `Batteries/Data/Int.lean:19` (Int.testBit), and `TauCeti/Combinatorics/PermutationTriple/Basic.lean:450` (TauCeti.PermutationTriple.IsConnected). In particular IsConnected explicitly includes n ≠ 0, whereas Map.Preconn quantifies only over vertex pairs. ZMod uses natural moduli; the stipulated integer m≥2 has its equivalent natural representation. No new construction is needed for either library carrier.

Object searches in pinned Mathlib and Tau Ceti and the roadmap search over main and open heads found no native implementation of these soups, looms, host diagonals or socket realisations. Read the scopes of the closest roadmaps and the two main comparison roadmaps. ArithmeticTensorPrices' two-error comparison, RankTestsAndBlockApproximation's nearness of operator tuples, and this roadmap's nearness modulo μ are different objects. No second copy on main was identified. The shared dyadic and residue objects are explicitly imported; the new results combine the readings and compare their carriers. No conflicting head or dropped cited id was reported by the overlap inventory.

Overlap check: read PlanarPricesInPositiveCharacteristic (pull request 7654), ArithmeticTensorPricesPartII (6991), RankTestsAndBlockApproximation (7661), and ArithmeticTensorPrices (main and open revisions 5447 and 7134, whose scopes were also read); dyadic scales/hosts/soups/patches/compression belong to ArithmeticTensorPricesPartII §8.1; residue values/inputs/failure and common map certificates belong to PlanarPricesInPositiveCharacteristic §§2.1–2.5; rank-test tuples and arithmetic prices have no shared owned construction here. The comparison maps belong to PlanarMaps §§1.1–1.2 and minor models to LaplacianSpectraAndSpanningTrees §11.3.

### Supplier citations

Files below are `TauCetiRoadmap/<roadmap>/README.md`. Read ArithmeticTensorPricesPartII §8.1 at pull request 6991, PlanarPricesInPositiveCharacteristic §§2.1–2.5 at pull request 7654, and the two comparison suppliers on main. Supplier statement locations include ArithmeticTensorPricesPartII lines 691–705, PlanarPricesInPositiveCharacteristic lines 116–258, PlanarMaps lines 203–279, and LaplacianSpectraAndSpanningTrees lines 977–994 in the opened displays (which include one provenance line).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scale data and arbitrarily large T in route step 2 |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | derivability, presentations, fastness |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | maps and area identity |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes, with R04 | flows, sparsity; positive-terminal panels only |
| 2.2 | PlanarMaps §1.1 | yes | yes | fixed-point-free α and face permutation σα |
| 2.2 | PlanarMaps §1.2 | yes | yes | nonempty connectedness |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | disjoint nonempty connected branch sets |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | arcs and sparse partitions |
| 3.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | inherited soup and host data |
| 3.1 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | zero-exponent values |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | small rules only | R02 concerns the ambient filed carrier |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | residue expansion |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes | yes | connected disc pieces, integer exponent |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | finite Δ only | R03 concerns the ambient filed carrier |
| 3.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes for compression | finite Δ is correct here, unlike general kits |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.1 | yes | yes | gate exponent and residue coefficient |
| 3.5 | ArithmeticTensorPricesPartII §8.1 | yes | yes | scales and processor inputs |
| 3.5 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments and tests |
| 4.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | underlying maps and bit language |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | all seven classes; positive b in PC |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic diagonal and phases |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | residue diagonal and phases |
| 4.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | four inputs without class premises |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | discharge class premises |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.4 | yes | yes | residue inputs |
| 5.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | dyadic inputs and crossing implication |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.5 | yes | yes | failure for every m≥2 |

Mechanical dependency output:

```text
candidate: NoPatchRuleByDiagonalization is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline and downstream-use audit

The Summary lists the diagonal/conditional failure, failure in every reading, pin-count implication, and socket existence/uniqueness. This is a design, with no Suggested.lean among its deliverables. Elaboration: not available (this lane does not elaborate). No sorried declarations exist to probe for padding, no actual imports to validate, and no inferred Lean signatures were tested. Conventions' present-tense claim about a companion file describes future package work, not an elaboration result. A package must apply the headline-only rule and must not infer permission from that paragraph to copy an entire supplier API.

Downstream use: conditional patch failure (Summary and 5.1), 6 clauses: reading → 1.1; PR → 3.2; CP → 3.4; five class assumptions → 4.1 and PlanarPricesInPositiveCharacteristic §2.2; four implications → 4.3; contradiction at one common scale and input → 1.2, 1.3, 4.2, 5.1.

Downstream use: failure in every reading (Summary and 5.2), 4 clauses: exhaustive dyadic/residue cases → 1.1; dyadic inputs → ArithmeticTensorPricesPartII §8.1(a),(c),(d),(e); residue inputs → PlanarPricesInPositiveCharacteristic §2.4 and failure → §2.5; assembly and stated conditional status → 4.3 and 5.1. No new primality assumption appears.

Downstream use: socket realisation (Summary and 3.3), 4 clauses: finite vertex set and involution → inherited maps; reversal-invariant multiset → 3.3 balance; existence → 3.3(a)(i); injective-socket uniqueness → 3.3(a)(ii). R01 affects its example, not these clauses.

### Filed fidelity

Compared all 13 numbered sections of the filed text, board issue 40685. Their locations are: §1 → 1.1–1.2; §2 → 1.3; §3 → 1.4; §4 → Layer 2 and cited supplier vocabulary; §5 → 3.1 and ArithmeticTensorPricesPartII §8.1; §6 → 3.2; §7 → 3.3–3.4; §8 → 3.5; §§9–10 → 4.1 and PlanarPricesInPositiveCharacteristic §2.2; §11 → 4.2–4.3; §12 → 5.1–5.2; §13 → Scope and ownership and References. R02 concerns §6, R03 §7, and R04 §4. The design's comparison of empty-coordinate soups explicitly preserves their equivalence by adding a zero-charge coordinate. The filed conditional status of §12 and the source's proved no_patch endpoint are both retained. Old PlanarPrices citations follow the same material to §§2.1–2.5 and Layer 3; they are not redirected to another owner.

Filed text: 13 sections compared; departures: R02, R03, R04.

### Beyond the filed text

Added material comprises the weight and expansion API, extra nearness laws and Checks, monotonicity and digit Checks, boundary-sum proof and map/minor Checks, pin and wiring computations, socket examples, the empty-bundle consequence, loom finiteness and uniqueness of input, and explicit supplier equivalences and the separated diagonal theorem. R01 concerns one added Check. The main new mathematical derivations have their providers above.

Source independence: 21 passages compared with 2 sources, with no copied prose identified; largest share OAI26lib, all 16 source-bearing target locator blocks. Its source modules were compared by mathematical content and imports: the design groups value definitions from Soup, GrammarKnit and PhaseALoom together and separates their specification and assembly. OAI26's contents (printed p. 6) instead runs spectral prices, wire networks and an external-wire diagonal, not these five layers. The design's order is supported by its explicit needs: readings precede values, values precede phases, and phases precede the diagonal.

Research link: The README connects the patch obstruction through planar tensor prices to divisor classes and function-field BSD, and dyadically to its named arithmetic consumers. OpenAI (2026), FF/NoPatch.lean, formally states the obstruction; OAI26 §16, printed pp. 77–83, describes a different tensor diagonal. The further arithmetic implications were not proved in this review.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed status and research fit. The opened Flavor, Map, Soup, Grammar, Final and NoPatch declarations carry the central notions and headline obstruction. The subject is mathematics (combinatorics, tensor theory and circuit complexity); elementary finite carriers meet the pinned libraries. No independent refereed venue is claimed.

## Not verifiable

- Lean elaboration and the one-tactic probe are unavailable in this design lane. The external formal library was not built; reading a proof term is not a fresh kernel check.
- The assertion in 1.1 that *exactly* two proofs in all of D split by reading was not certified across the entire 76-file folder. The import-closure search fetched 68 modules including NoPatch. The source service refused D/DSLRealize.lean as an unrecognised document at the cited commit; the remaining folder coverage is therefore not established. Both named cases were opened and match the description. The two named titles have no match in CONTENTS.md at the cited commit.
- The full chains to all arithmetic end goals in the opening were not audited beyond the cited supplier interfaces. They are retained as filed motivation, not claimed here as independently verified arithmetic theorems.

## Source issues

- **Gap** in OAI26lib at D/SeparatorSpec.lean, introductory module docstring (extraction lines 17–18): the source describes polynomial block-size dependence; it should describe the exponential bound supplied by D/SeparatorConstruction.lean, HasSeparator.assemblyStep; affects nothing. The class itself requires no polynomial bound.

## For the human reviewers

- OAI26lib LICENSE, lines 5–7, identifies Apache-2.0. No Lean file is delivered here, so no signature-level reuse was compared; review licence requirements if the package adapts external formal declarations.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5d468d8656a5b903ac0ba177b27817ac29a3b395", "job": "REV-DESIGN-NoPatchRuleByDiagonalization", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
