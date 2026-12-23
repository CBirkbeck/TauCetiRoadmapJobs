<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43478#issuecomment-7980509539 -->
Red team round 1 pass b (claude) of 6efbfc2

Verdict: needs_changes

**Source independence:** 16 passages compared with 1 source (the docstrings and section comments of OAI26lib beside 3.1, 3.2, 7.1, 8.2, 9.1, 9.2, 10.1, 11.1, 12.1–12.3, 13.1 and five docstrings of `Suggested.lean`), none shared beyond four consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the files and section comments of OAI26lib: independent, 14 layers against 16 headed blocks of three files with Layer 0 and Layer 1 drawn from four other files, the order being forced by the `*Needs:*` lines (6.1 on 5.2, 7.2 on 5.3, 9.2 on 5.3 and 8.1, 10.1 on 9.2, 11.1 on 10.1, 12.3 on 6.2 and 11.2, 13.1 on 12.3).

**Research link:** OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the publication, personal-mathematics and fit tests for the unrefereed library openai/math, which carries every notion and eight of nine Lean headlines (read at commit 25d68c0); 7.4 is the roadmap's general form of the library's `factor`. Field: finite combinatorics, resting on Mathlib multisets and finite sums.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The second half of the filed Check of §6, on families of one or two windows, is not carried

   The filed text of board issue 40785, §6, ends its Check with a second computation: on 200 random families of one or two connected windows with one or two vertices and two keys in K, each balanced multiset with multiplicities at most 2 has equal multiplicities on each window. The Check of 6.1 (README line 474) keeps only the exhaustive count on a single window type. The package's own report lists this as not carried, and by the rules on the filed text the review that follows a package raises it. It is not a duplicate of the half that stays: the exhaustive count takes one window type at a time, so it never tests that the internal sockets of two different types cannot balance each other, which is what the statement of 6.1 for a set T of several types asserts; a reader checking the definition of the zipper keys (darts of the disjoint union, "kept apart") loses the one Check that exercises it.

   I recomputed it on my own sample: 200 random families of one or two connected windows on one or two vertices, with at most two stubs as ports and port sockets over two keys of K; of all multisets of records with multiplicities at most 2, 813 are balanced for the zipper sockets, and in each of them every window has the same multiplicity at all its vertices (0 failures; in 353 of them the two windows, or the two vertices, carry different multiplicities overall, so the test is not vacuous). The smallest repair is one more bullet in the Checks of 6.1 carrying the filed Check on families of two window types, with the numbers of the repairer's own run (the filed sample cannot be reproduced without its seed), for instance: "*Two window types.* On 200 random families of one or two connected windows with one or two vertices and port sockets over two keys of K, every balanced multiset of records with multiplicities at most 2 has the same multiplicity at all vertices of each window (computed)."

**Summary.** One finding, a departure from the filed text (half of a filed Check is not carried); three small corrections and two format notes, none blocking. No stated result, Check or Lean statement was found false: every target was recomputed on degenerate instances, the nine Lean statements were read against their README sections and against the suppliers at their open heads, and all 232 declaration names of the Locator lines were found in the cited files of the formal library at commit 25d68c0.

## C01 — The convention "Numbering" says the later parts cite this roadmap as §N(x), and the one later part that exists does not

The Conventions item "Numbering" (README line 24) says that Section N.m "holds the statement that the later parts of this roadmap cite as §N(x)", with the examples "§2(d) is 2.4, §8(b)(iii) is 8.2(iii), §11(d) is 11.4". NoPatchRuleByDiagonalizationPartVIII at its open head cites the decimal ids throughout: `NoPatchRuleByDiagonalizationPartVII §2.4`, `§8.2(iii)`, `§11.4`, `§11.1(a)`, `§3.2(c)`, and no citation of the form §N(x) (its README, the section "From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII" and its routes). Parts IX and X have no text yet. So the sentence describes the numbering of the filed text, not what a reader of the tree will meet, and it sends a reader looking for citations "§2(d)" that are nowhere. Would read correctly as: "Section N.m of Layer N holds the statement that the text this roadmap was written from numbers §N(x), x being the m-th letter", or the item could be dropped, since every roadmap that cites this one uses the section ids.

## C02 — The docstring of `UnweightedKit` says the records are a finite set in every statement below, and four of the nine statements do not assume it

In `Suggested.lean` the docstring of `UnweightedKit` (line 235) reads "records `R` (a finite set in every statement below)". `Zipper.balanced_iff`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` and `PortMap.closedPartitionFunction_eq_sum_blocks` involve no kit, and `CutDeck.Catalog.assemblyCondition` is about a cut deck whose type `R` of records carries no `Fintype` instance (correctly: its route never uses finiteness of `R`, a realised placement being finite). The README says it exactly, in 1.1: "The type of records carries no finiteness, which the statements that need it assume." Use that sentence in the docstring.

## C03 — The supplier contract lists the boundary sums of NoPatchRuleByDiagonalization §2.1(a) as used in 1.1, 1.2 and 9.2, and no section uses them

The contract "From TauCetiRoadmap.NoPatchRuleByDiagonalization", §2.1 (README line 1000), ends "and its statement (a), the boundary sums along distinct stubs (1.1, 1.2, 9.2)", and Scope and ownership (line 974) repeats "with the boundary sums of §2.1(a)". No statement, route or Check of 1.1, 1.2 or 9.2, nor of any other section, invokes the boundary sums: the string "2.1(a)" occurs in the README only on those two lines, and the routes of 1.1, 1.2 and 9.2 use from §2.1 only the definitions (panels, one terminal vertex for each terminal, open lifts). The boundary sums enter through NoPatchRuleByDiagonalizationPartII §3.3(a), inside that supplier's route. Drop the clause from both lines, or name the step that uses it.

## N01 — "no input of §4.3 there" in Scope and ownership

Line 978 writes "No class of NoPatchRuleByDiagonalization §4.1 and no input of §4.3 there is proved here". This roadmap has a section 4.3 of its own, so the shorthand reads as a citation of it; write `NoPatchRuleByDiagonalization §4.3`.

## N02 — The `*Needs:*` line of 9.1 does not list 1.1

The definition of a cut deck in 9.1 quantifies its guarantee over the structural configurations of the deck, which 1.1 defines; the line lists only the two supplier sections. Adding 1.1 (and the same in the Dependencies paragraph of Layer 9) creates no cycle.

## Verified sound

Counts: 70 Lean declarations read (9 theorems, 61 definitions and structures, each against its README sentence "Lean: …"); 42 sections and their targets read, every line of the README and of `Suggested.lean`; 232 declaration names of 42 Locator lines checked against the eight cited files of OAI26lib at commit 25d68c0 (all declared in the file named; the statements listed under Sources opened and compared); 51 Checks tested (recomputed or re-derived; the three random samples of 3.2, 7.2 and 7.4 could not be reproduced, see Not verifiable); 45 supplier citations checked at the suppliers' heads (table below); 14 cited Mathlib declarations opened at the pin with their files.

### Headline theorems and padding

The README's headlines are the four of its Summary: unique lifts (2.4, 3.1(a)), factorisation (7.2, 7.4, 4.2(b)), the zipper (6.1 with 6.2(a)), catalogs (10.1(b) with 10.3, 12.3, 13.1). All nine are stated in `Suggested.lean` and all are statable at the pins; none is forced through a stand-in. No padding: the file has no theorem beyond the nine, no `example`, no `#check`, no `set_option`, no `lemma`, no sorry'd data (`PortMap.induce` carries a real proof of its involution). Every definition is used by a headline statement or is a field of a structure one of them needs (`arcs`, `Sparse`, `cutSize`, `IsCut` for the guarantee of `CutDeck`; `induce` for 7.4; `cost` for 3.1(a)).

### Suggested.lean declarations, with context

| declaration | section / variables in scope | binders the statement needs | README | result |
|---|---|---|---|---|
| `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | `{V : Type*}`; `[Fintype V]` written on each of `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | finiteness for total areas: present | Conventions "Maps"; NoPatchRuleByDiagonalization §2.1 | same definitions as the supplier's file (`area [p,q] = wedge p q`; unit square 2) |
| `IsConnectedPartition`, `arcs`, `Sparse`, `cutSize`, `IsCut`, `induce` | `{V : Type*}`, `[Fintype V]` on `Sparse`, `cutSize`, `IsCut` | present | 9.1, 7.4 | four clauses of §2.3 one by one; `Sparse` bound 200(#S + k) |
| `sockets`, `Balanced`, `PortMap.Realises` | `{R κ V}` | none | Conventions | reverse = `Prod.swap`; a stub forces equal keys |
| `IsConfig`, `AssemblyCondition` | `{b} [NeZero b] {R κ}` | `NeZero b` for the terminal `0`: in scope, used by `some 0` | 1.1 | one root, bits `x i`; "at least one record, at most one root" as `Nonempty V` and `card ≤ 1` |
| `UnweightedKit`, `Config`, `cost`, `Proj` | `{b} [NeZero b] {Δ R κ}` | — | 1.1, 2.1 | five kept data and compatibility with `r = r'`, `i = i'` allowed |
| `Proj.existsUnique_config_map_eq` | same, `[Fintype RU] [Fintype RL]` | hypothesis over all finite `W : Type` | 2.4 | true as typed (2.3 gives the fibre; a configuration is realisable on `Fin n`) |
| `KitWithHeat`, `Refines`, `finsum_eq_of_refines` | `{b} [NeZero b] {Δ}`; theorem has its own `b : I → ℕ`, `[∀ i, NeZero (b i)]`, `[Fintype I]` | present | 3.1(a) | true: the product of the bijections reindexes the `finsum` |
| `LocalRule`, `Small`, `partitionFunction`, `closedPartitionFunction` | `{V} [Fintype V]` section variable, mentioned by both definitions | present | Conventions; NoPatchRuleByDiagonalization §3.2 | with no legs every dart, stubs included, is matched |
| `Deck`, `fullSock`, `aggregateWeight`, `aggregateWeight_eq_closedPartitionFunction` | `{b} [NeZero b] {Δ R κ}`, `[Fintype R]` on the theorem | present | 4.1, 4.2(b) | true; value 0 off the structural configurations, as the README says |
| `Window`, `Substitutes`, `familyPort`, `IsGluedMap`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` | `{b : ℕ}` (no `NeZero`, as 7.2 asks), `{I} {k}`, `[Fintype I]` on the theorem | involutive `ψ`, smallness: present | 0.3, 7.2 | true, fixed ports and pairs inside one window included |
| `PortMap.closedPartitionFunction_eq_sum_blocks` | own binders `[Fintype V] [Fintype I]` | `hM` on crossing darts | 7.4 | true; an empty block contributes 1 |
| `Zipper.Record`, `sock`, `copy`, `flatten`, `typeMultiset`, `portSockets`, `balanced_iff` | `{b} {T} {k} {K}` | none (T any type) | 6.1, 6.2(a) | true in both directions |
| `CutDeck`, `Outer`, `Layout`, `IsDescriptor`, `Descriptor`, `LayoutChoice`, `portSocket`, `existsUnique_sum_descriptors` | `{b} [NeZero b] {Δ R κ P} {a K}`, `[Fintype R]` on the theorem | present | 9.1, 9.2, 10.1(b) with 10.3 | true given the supplier's statement (OL) |
| `Exhibit`, `Alternative`, `Catalog`, `Tag`, `window`, `Record`, `terminal`, `bit`, `sock`, `assemblyCondition`, `down`, `expansion`, `bijOn_expansion` | same; `{L} {θ} {Δ'}` in `Catalog` | `hc` on `c` in 13.1: present | 11.1, 12.1–12.3, 13.1 | true; `Substitutes` is applied in the right direction (the alternative's window for the layout's) |

The elaborated type of each of the nine theorems was compared with its README statement (for instance 2.4 elaborates with `[NeZero b]`, `[Fintype RU]`, `[Fintype RL]` and the hypothesis over every finite `W : Type`; 13.1 with `[NeZero b]`, `[Fintype R]`, `[Fintype I]` and `L.Config x c`); no declaration lost a binder its statement needs.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 (M2)–(M4) | {x, y} in two orders; constant f with two lifts | e(1) = b, e(2) = a; g ≠ g′ with equal multisets | hold; injectivity needed in (M4) | none |
| 0.1 (M6) | ((a,b),(b,a),(c,c)), a ≠ b; ((a,b),(b,a),(a,b)) | one involution (1 2); counts 2 against 1, none | holds | none |
| 0.2 | two-vertex map, (u,1)–(v,3), e(1) = v, e(2) = u | renamed map pairs (2,1) with (1,3); agrees with NoPatchRuleByDiagonalizationPartII §1.3 along e⁻¹ | holds | none |
| 0.3 | one window without ports; ψ with a fixed port; I = ℕ with one-vertex windows | window itself; port stays a stub; not connected, no chain from 0 to 1 | holds | none |
| 1.1 | one-record kit, sockets (0,0),…,(3,3); {r, r} | only realisation four stubs, flow on ((v,0)) is 0, areas 0 = 0; two roots, disconnected, (0,0) twice | holds; one root needed | none |
| 1.3 | empty multiset; {r} | no root, configuration at no x; x = 1 forced | holds; nonzero needed | none |
| 2.1 Check | u with (7,7),(5,6),(6,5),(8,8) → r | flow (0, a, −a, 0), area wedge(a, −a) = 0; (1,1), (2,2) not reverses | not compatible, as stated | none |
| 2.2(c), 2.3, 2.4 | two-state rule over r | two realised lifts, two configurations over {r} | criterion's hypothesis fails exactly there | none |
| 3.1(a) | the same pair with weights 1, 1, g ≡ 1; I empty | 2 against 1; g(0) = g(0) | bijectivity needed | none |
| 3.2(b), (c) | D empty; D_P empty; D_P = D; eight keys 0..7 | bounds 0; 2#D; 4#D; codes 0..7 < 8 | hold; 2·4#X + 2·4#P ≤ 16#X | none |
| 3.2 Check 3 | c, d merged | (c,c) at ports 2 and 3, pairing 2–3 newly realises | pattern changes | none |
| 3.3 | keys ℕ | four keys ≤ 8 | holds | none |
| 4.2 | state weights 1, −1; a state with (0,1) at port 2 | w = 0 with two lifts; w = 1 (the stub rejects (0,1) ≠ (1,0)) | converse of (a) fails, (b) holds | none |
| 4.3 | one deck with cancellation; I empty | 0 = 0; g(0) = g(0) | holds | none |
| 5.1 | (a,a),(a,a),(c,c),(d,d) | four stubs: panel; ports 0–1 paired: realises, not a panel | distinct sockets needed | none |
| 5.2 | (a,b) at ports 0 and 1, {r, r} | 4 occurrences against multiplicity 2 | one port needed | none |
| 5.3(ii) | one vertex, port (v,0), (a,b),(b,a),(c,c),(c,c), a ≠ b | all four balanced; {(a,b)} not | P must mark exactly the ports | none |
| 6.1 | all two-vertex windows, exhaustively | 664 maps (764 involutions of 8 darts less 100 without a cross pair); 32,920 cases; 59,976 balanced multisets, 0 with unequal multiplicities | holds; the three numbers reproduced | none |
| 6.1, several types | 200 random families of one or two windows | 813 balanced multisets, 0 failures | holds | R01 |
| 6.2(a) | f not injective | internal sockets with multiplicity 2 on both sides | holds; (c) needs injective f | none |
| 7.1 | all involutions of ≤ 5 ports, l ≤ 2 | 44 involutions × 3 widths = 132 cases, each exactly 2^(l·s₁ + 2l·s₂) | holds | none |
| 7.2 | I empty; l = 0; a fixed port; two ports of one window paired | 1 = 1; one boundary, all messages (0,0); (h,h) summed gives the stub condition; the two legs carry swapped values | holds | none |
| 7.4 | two vertices, message (1,1) on the edge, M = {(0,0)} and M ∋ (1,1); an empty block | 1 against 0; 1 = 1; factor 1 | holds; M must contain the crossing messages | none |
| 8.1 | heat 1 at q = 0; the one-record kit | 0 < 1; obs = {(0,1)} | (d) needs q ≥ 1 | none |
| 8.2 | a = 2, n = 2; n ≤ 1; a = 0 | 7 and 6 against 9; equality 1 + a = (a+1)¹; 1 = 1 | holds | none |
| 9.1 | cap 0; the one-part deck | no structural configuration; a·0 ≤ 1 + K·k | holds | none |
| 9.2, 9.3 | {r}; {r, r} at K ≥ 2; K = 0 | descriptor (empty list lifted by the zero flow); descriptor with two terminal vertices, ports 1 paired; none, bound 1 | hold | none |
| 10.3 | two descriptors with one part name | two leaders with one name, against injective names | uniqueness holds | none |
| 11.3 | two parts, one port each | 2a ≤ #c | the guarantee at k = 0 | none |
| 12.3 Check 2 | T, W, W′ on one vertex each | glued with W: area(a,b,c) + area(c,b,a) = 0; W: total area −area(l), area((1,0),(0,1),(−1,−1)) = 1 ≠ 0; glued with W′: 2 against 0 | as stated | none |
| 12.3, 13.1 | one-part catalog, n = 0 and n ≥ 1; #p = 2 | no choice, no configuration; n configurations; two roots | hold | none |

### Citations of other roadmaps

Each supplier was opened at the head of the open pull request that adds it (NoPatchRuleByDiagonalization at 665c444, NoPatchRuleByDiagonalizationPartII at 43e69c7, PlanarPricesInPositiveCharacteristic at 031ad26) or on main (the three compared roadmaps).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renaming along a bijection V → W, carrying flows, areas, connectedness, disks, open lifts, panels |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins, (b) with nonempty connected pieces, (c) for finite families |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map of any family |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition, kits with heat, decks |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | no repeated record, 2^k configurations |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | each terminal at exactly one vertex |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | κ_φ, bundle values, finiteness |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | full kit with paired sockets, (b) |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | closed partition function |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations and weights |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle values |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels carried along bijections |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | balance |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | partition function with legs, smallness |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | the same |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | the same |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | parts "with the darts leaving it made stubs" |
| 7.4 | TemperleyLiebOperatorAlgebras §1.6 | yes | yes | `Z_ice` as a sum over edge labels of the medial graph; comparison only |
| 7.4 | LowRankRandomizedAndTensorApproximation §6.1 | yes | yes | route of "TT ranks are cut ranks"; comparison only |
| 7.4 | MeanFieldAndBeliefPropagation §2.2 | yes | yes | belief propagation exact on trees; comparison only |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts, names not injective, K = 0 allowed, its Check "Block size 0" |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | decks |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | open lifts along a list |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cut: connected blocks, leader, size |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) as a named statement |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a), under "Prove" |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | the bound a·c(κ) ≤ #V + K·k |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (b): limited by k implies sparse up to k; a panel is limited by 0 |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d), every panel limited by 0 |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, partition functions |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | substitution |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a), for a finite family |

The sections named in prose were opened too: NoPatchRuleByDiagonalization §§1.1, 4.3 and 5.2 and the opening of its Layer 2 (induced maps), and NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 (complete routes of (OL) and (SR)) and its Conventions (port maps on any set). The consumer NoPatchRuleByDiagonalizationPartVIII cites sections 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2(iii), 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1 and 13.2 of this roadmap; all exist with the content it names.

### Sources

Opened in OAI26lib at commit 25d68c0 and compared with the README: `Proj.bijective_cfg` (2.4), `Kit.Refines` with `Refines.value` (3.1), `SameMatches` and `Socket.recode` with the bounds `card X * 16` and `card {x // P x} * 8` (3.2), `code_one` and `code_two`, private as the Locator says, `CutDeck`, `outer_iff`, `Layout` with its eight conditions, `Desc` and `card_desc` (9.1–9.3), `realize` and `cover` under `[HasOpenLift]`, `unique` (10.3), `Exhibit`, `exhibit`, `bound` under `[SparseGenus]`, `data_card` (11.1–11.4), `Alt`, `Catalog`, `output`, `valid_after`, `equiv`, `mass`, `cost`, `weight` (12.1–13.2), `Boundary.card` (7.1), `finite_card_list`, `card_lists`, `card_soups` (8.2, with the remark on `Nat.card` borne out). The Locator of 7.4, "none in OAI26lib, written here", is right: the library has `factor` for glued windows only.

Mathlib at the pin: `Multiset.map_univ_coe`, `Multiset.count_map`, `Multiset.nodup_map_iff_inj_on`, `Equiv.ofFiberEquiv`, `Equiv.sigmaFiberEquiv`, `Fintype.prod_sigma`, `Fintype.prod_equiv`, `Fintype.prod_sum`, `Finset.prod_comm` (the additive forms being generated), `Multiset.toList`, `finsum`, `Set.BijOn`, `Relation.ReflTransGen`, each in the file the contract names. The pinned Tau Ceti has no port maps, sockets or kits; "Nothing is used from Tau Ceti" holds.

### Ownership

Searched by object (unweighted kits, zipper sockets, cut decks, aggregate weights, descriptors, matching patterns, boundaries of a width) in the roadmaps on main and at the open heads: only NoPatchRuleByDiagonalizationPartVIII uses these notions, and it cites this roadmap for each. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a sibling: the restated carriers live in this roadmap's namespace, and they agree with the base roadmap's file definition by definition (`PortMap`, `IsFlow`, `area`, `totalArea`, `IsDisk`, `LocalRule`, `Small`, `partitionFunction`).

### Policy and form

The pull request changes only the package folder (five files); `additions.json` is empty and no supplier gap, "must provide" line or `gap:` token occurs. No pull-request number, machine path or source line number in the README or the Lean file.

Dependency check:

    depcheck: 88 roadmaps, 357 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against 6ad0080455a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Filed text

Compared section by section with the filed text of board issue 40785: the Scope, the statuses, the notions of earlier parts, the Conventions (M1)–(M5), §§1–13 and the closing paragraph. Statements, hypotheses ("Given (OL)", "Given (SR)" in 10.1(a), 11.1(a), 11.3(a)) and statuses (T1 as "Route detail: in full") are carried; the filed numbering of Parts I and II is followed to the sections those texts have now, under the same roadmap names; the comparison citations of §7 stand on the `*Needs:*` line of 7.4. The Checks of §§3 and 7 are carried on the roadmap's own larger samples, which I count as carried. The end goal of the filed "Why it matters" is in the Summary in the README's words.

Filed text: 19 sections compared; departures: R01

Source independence: 16 passages compared with 1 source (the docstrings and section comments of OAI26lib beside 3.1, 3.2, 7.1, 8.2, 9.1, 9.2, 10.1, 11.1, 12.1–12.3, 13.1 and five docstrings of `Suggested.lean`), none shared beyond four consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the files and section comments of OAI26lib: independent, 14 layers against 16 headed blocks of three files with Layer 0 and Layer 1 drawn from four other files, the order being forced by the `*Needs:*` lines (6.1 on 5.2, 7.2 on 5.3, 9.2 on 5.3 and 8.1, 10.1 on 9.2, 11.1 on 10.1, 12.3 on 6.2 and 11.2, 13.1 on 12.3).

Research link: OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the publication, personal-mathematics and fit tests for the unrefereed library openai/math, which carries every notion and eight of nine Lean headlines (read at commit 25d68c0); 7.4 is the roadmap's general form of the library's `factor`. Field: finite combinatorics, resting on Mathlib multisets and finite sums.

## Not verifiable

- The random samples quoted in the Checks of 3.2 (2,000 systems), 7.2 (400 families, 95 nonzero values) and 7.4 (2,100 maps, 111 nonzero values) cannot be reproduced without their seeds. The statements they illustrate were checked by their routes and on the instances of the table above.
- The statements (OL) and (SR) themselves, on which 10.1(b), 11.1(b), 11.3(b) and `CutDeck.existsUnique_sum_descriptors` rest, are the suppliers' (PlanarPricesInPositiveCharacteristic §2.2(a), (b), with routes in NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3); I checked that the suppliers state them, and (OL) on three one-vertex maps, not their routes.
- No Lean was run in this pass; the truth of each Lean statement was checked by reading it against its route, and its elaboration is the package's.

## Source issues

- none

## For the human reviewers

- Licence: the structures `CutDeck` (fields `name`, `part`, `peer`, `guarantee`), `CutDeck.Layout`, `CutDeck.Exhibit` and `CutDeck.Catalog` (`count`, `alt`, `charge`) of `Suggested.lean` share names and field names with `GrammarReplace.lean` of openai/math (Apache-2.0, no copyright line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6efbfc2989fbe5472e224dbd06a21e5191098d45", "job": "RT-NoPatchRuleByDiagonalizationPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
