<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43478#issuecomment-7982612251 -->
Red team round 2 pass b (claude) of 70068bd

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (the docstrings and section comments of OAI26lib beside 3.1, 3.2(c), 4.3, 7.1, 7.3, 8.2, 9.1, 9.2, 10.1, 12.1, 13.1 and the docstring of `CutDeck.Layout`), none shared beyond four consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the 13 section comments of its three main files: independent in grouping (Layer 10 spans three headings, Layers 1, 2, 5 and 9 have none, Layer 0 and 7.4 have no counterpart), the order being forced by the `*Needs:*` lines (2.3 on 1.1, 3.3 on 2.4, 4.2 on 2.3, 6.1 on 5.2, 7.2 on 5.3, 9.2 on 5.3 and 8.1, 10.1 on 9.2, 11.1 on 10.1, 12.3 on 6.2 and 11.2, 13.1 on 12.3).

**Research link:** OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the publication, personal-mathematics and fit tests for the unrefereed library openai/math, which carries every notion and eight of nine Lean headlines (read at commit 25d68c0); 7.4 is the roadmap's general form of the library's `factor`. Field: finite combinatorics, resting on Mathlib multisets and finite sums.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted; two small corrections and one format note, none blocking. The one finding of round 1 and all its small corrections are repaired at this head, and no repair introduced an error. The full pass was run again: every line of the README and of `Suggested.lean` was read, the nine Lean statements were checked against their sections on degenerate instances, the suppliers were reopened at their heads (unchanged since round 1), the formal library was reopened for the definitions and statements of Layers 3, 4, 7 and 9–13, and the two factorisations and the zipper were recomputed with my own code.

Source independence: 12 passages compared with 1 source (the docstrings and section comments of OAI26lib beside 3.1, 3.2(c), 4.3, 7.1, 7.3, 8.2, 9.1, 9.2, 10.1, 12.1, 13.1 and the docstring of `CutDeck.Layout`), none shared beyond four consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the 13 section comments of its three main files: independent in grouping (Layer 10 spans three headings, Layers 1, 2, 5 and 9 have none, Layer 0 and 7.4 have no counterpart), the order being forced by the `*Needs:*` lines (2.3 on 1.1, 3.3 on 2.4, 4.2 on 2.3, 6.1 on 5.2, 7.2 on 5.3, 9.2 on 5.3 and 8.1, 10.1 on 9.2, 11.1 on 10.1, 12.3 on 6.2 and 11.2, 13.1 on 12.3).

Research link: OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the publication, personal-mathematics and fit tests for the unrefereed library openai/math, which carries every notion and eight of nine Lean headlines (read at commit 25d68c0); 7.4 is the roadmap's general form of the library's `factor`. Field: finite combinatorics, resting on Mathlib multisets and finite sums.

## Round 1, finding by finding

| round-1 remark | state at this head | witness |
|---|---|---|
| passes a and b, F01 (P2): the second half of the filed Check of the zipper is not carried | repaired | 6.1, Checks, line 475: "*Two window types.* On 200 random families of one or two connected windows, each with one or two vertices, at most two ports and port sockets over two keys of K (99 of the families having two windows), each of the 832 balanced multisets … has one multiplicity at all vertices of each window". My own run of the same experiment (200 families, 91 with two windows): 818 balanced multisets, 0 failures, 374 with different multiplicities on the two windows, 10 balanced only across the two windows. The counts of a sample differ from run to run; the outcome and the orders of magnitude agree. |
| pass a, C01: the last sentence of the Check of 0.2 | repaired | line 73: "The superscript names the bijection W → V: G^e is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along e⁻¹ : {u, v} → {1, 2}, and renaming G^e along e … gives back G, which pairs (e(2), 1) = (u, 1) with (e(1), 3) = (v, 3)". Recomputed with the involution d ↦ e(flip(e⁻¹ d)) of that section: true. |
| pass a, C02: the last clause of (M5) is Mathlib's | repaired | line 40: "this last claim is Mathlib's `Fintype.nodup_map_univ_iff_injective`"; the same on the `*Needs:*` line of 0.1 (line 45), in the route and under "From Mathlib" (line 988). The declaration is in `Mathlib/Data/Fintype/Defs.lean` at the pin, `(Multiset.map f univ.val).Nodup ↔ Function.Injective f`. |
| pass a, C03: "no class is used" in 12.3 | repaired | line 891: "of 11.1 only the definition of an exhibit is used, not its existence statements". |
| pass a, N01 and pass b, C02: docstring of `UnweightedKit` | repaired | `Suggested.lean` line 237: "The type of records carries no finiteness, which the statements that need it assume." |
| pass a, N02: 12.3 uses 9.3 | repaired | line 889 lists 9.3; the route cites "(V is nonempty and descriptors are nonempty, 9.3)"; the Dependencies of Layer 12 list it. |
| pass a, N03 and pass b, C01: Conventions, "Numbering" | repaired, with a residue | line 24 no longer says who cites the lettered numbering; what it now refers to is C02 below. |
| pass b, C03: the boundary sums of §2.1(a) | repaired | line 1001: "§2.1: port maps, flows exposed on a list, disks, open lifts and panels with b terminals for every b ∈ ℕ (1.1, 1.2, 9.2)."; line 975 likewise. The string "2.1(a)" no longer occurs. |
| pass b, N01: "§4.3 there" | repaired | line 979: "no input of NoPatchRuleByDiagonalization §4.3 is proved here". |
| pass b, N02: 9.1 needs 1.1 | repaired | line 655: "*Needs:* 1.1; NoPatchRuleByDiagonalization §2.3; NoPatchRuleByDiagonalization §3.3."; Dependencies of Layer 9 likewise. No cycle (1.1 needs 0.1 and supplier sections only). |

No repair changed a statement, a Lean signature or a section id. The only new mathematical text is the Check "Two window types", tested above.

## C01 — Four Locator lines name library declarations for statements of which the library proves only a special case

The Conventions say that a Locator line "names the declarations that prove the statement of its section" in the library, and the README is careful about this elsewhere (3.2 says that (b) is written here, 7.4 says "none in OAI26lib", 8.2 says what the library bounds). Four lines are not: a reader who opens the library at these names finds less than the section asks to prove.

- 7.1 asks for the exact number 2^(l·s₁ + 2l·s₂) of boundaries. The library's `Boundary.card` is the inequality `Fintype.card (Boundary φ l) ≤ 2^(2*l * ∑ i, k i)` only (OAI26lib, D/GrammarZipper.lean, the theorem `card` of the namespace `Boundary`), and no other declaration counts boundaries. The filed text has the exact count as a computed Check.
- 3.1(a), for every function g of the total cost: `Refines.value` is the equality of bundle values for a cost gate, that is 3.1(b) (D/GrammarProject.lean; OAI26lib line 160).
- 4.3(a), likewise: `Deck.bundle_eq` is stated with the coefficient of a cost gate, that is 4.3(b) (OAI26lib line 440).
- 2.1, the API (identity and composite of projections): the file defines `Proj` and uses the identity inside `trimRefines`, and has no declaration for either statement.

All four statements are true and their routes are written in full (I recomputed the count of 7.1 on all involutions of at most five ports and l ≤ 2; the general g changes no step of the two routes). The smallest change is one clause on each Locator line, in the form 3.2 already uses: "the library states the bound; the exact count is written here", "the library states (b); (a) is written here, by the same route", "the API is written here".

## C02 — The convention "Numbering" refers to a numbering that no text of the tree carries

After the repair, line 24 reads "Section N.m of Layer N … is the clause §N(x) of the numbering of this part by paragraphs and letters". No roadmap cites this roadmap by §N(x) (NoPatchRuleByDiagonalizationPartVIII at its open head cites 2.4, 8.2(iii), 11.4), and the README itself never uses the lettered form, so the sentence points a reader at a numbering they cannot find. Would read correctly as "…of the numbering of the text this roadmap was written from", or the sentence and its three examples could go; the last two sentences of the item (7.4 has no letter; Layer 0 holds (M1)–(M6) and the windows) stand on their own.

## N01 — In `Suggested.lean` the two theorems of Layer 7 (`IsGluedMap.closedPartitionFunction_eq_sum_boundaries`, `PortMap.closedPartitionFunction_eq_sum_blocks`) stand under the comment "Layers 5 and 6", before the zipper of Layer 6; a comment "Layer 7" after `Zipper`, or "Layers 5 to 7" on the existing one, would match the README's order.

## Verified sound

Counts: 70 declarations of `Suggested.lean` read (9 theorems, 61 definitions, structures and abbreviations), each against its elaborated type and its README sentence "Lean: …"; 42 sections and every bold target read; 42 Locator lines read, with the declarations of Layers 3, 4, 7 and 9–13 opened in the library (list below); 53 Checks tested (re-derived or recomputed; four random samples cannot be reproduced, see Not verifiable); 47 supplier citations checked at the suppliers' heads; 14 Mathlib declarations opened at the pin in the files the contract names.

### Headline theorems and padding

The Summary's headlines are: unique lifts (2.4, 3.1(a)); factorisation (7.2, 7.4, 4.2(b)); the zipper (6.1 with 6.2(a)); catalogs (10.1(b) with 10.3, the assembly condition of 12.3, 13.1). All nine are stated, all are statable at the pins, none through a stand-in; the module docstring says so. No padding: no theorem beyond the nine, no `example`, no `#check`, no `set_option`, no `lemma`, no sorry'd data (`PortMap.induce` has a real proof of its involution). Every definition is used by a headline or is a field of a structure a headline needs.

### Declarations of Suggested.lean, with context

| declaration | variables and instances in scope | README | values and result |
|---|---|---|---|
| `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | `{V : Type*}`; `[Fintype V]` written on `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | Conventions "Maps"; NoPatchRuleByDiagonalization §2.1 | a stub outside the list has u = −u = 0; the one-vertex map with four stubs and terminal 0 is a panel (flow 0, 0 = area((0, 0))); same definitions as the supplier's §2.1 read at its head |
| `IsConnectedPartition`, `arcs`, `Sparse`, `cutSize`, `IsCut`, `induce` | `{V}`, `[Fintype V]` on `Sparse`, `cutSize`, `IsCut` | 9.1, 7.4 | the four clauses of §2.3 one by one; `Sparse` with 200(#S + k), over index types in `Type` (enough: V is finite); on the empty map every clause is vacuous and a·0 ≤ 0 + K·k |
| `sockets`, `Balanced`, `PortMap.Realises` | `{R κ V}` | Conventions | reverse is `Prod.swap`; a stub forces equal keys |
| `IsConfig`, `AssemblyCondition` | `{b} [NeZero b] {R κ}` | 1.1 | the terminal `0` needs `NeZero b`: in scope; empty multiset: 0 roots, not a configuration; {r, r} of the one-record kit: 2 roots |
| `UnweightedKit`, `Config`, `cost`, `Proj`, `Proj.existsUnique_config_map_eq` | `{b} [NeZero b] {Δ R κ}`; theorem has `[Fintype RU] [Fintype RL]`, hypothesis over all finite `W : Type` | 1.1, 2.1, 2.4 | true as typed: a configuration is ⟦f⟧ on `Fin n`, 2.3 gives the fibre; two-state deck: two lifts, hypothesis fails, two configurations over {r} |
| `KitWithHeat`, `Refines`, `finsum_eq_of_refines` | `{b} [NeZero b] {Δ}`; theorem with `b : I → ℕ`, `[∀ i, NeZero (b i)]`, `[Fintype I]`, finite records | 3.1(a) | both `finsum`s have finite index types (configurations have no repeated record); I empty: g(0) = g(0); two lifts of weight 1: 2 against 1, excluded by `Refines` |
| `LocalRule`, `Small`, `partitionFunction`, `closedPartitionFunction` | `{V} [Fintype V]`, mentioned by both definitions | NoPatchRuleByDiagonalization §3.2 | with no legs every dart is matched, so a stub carries (h, h); V empty: 1 |
| `Deck`, `fullSock`, `aggregateWeight`, `aggregateWeight_eq_closedPartitionFunction` | `{b} [NeZero b] {Δ R κ}`, `[Fintype R]` on the theorem | 4.1, 4.2(b) | weights 1, −1: 0 = 0; a state with (0, 1) at a stub: 1 = 1 (that state is never matched) |
| `Window`, `Substitutes`, `familyPort`, `IsGluedMap`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` | `{b : ℕ}` without `NeZero`, `{I} {k}`, `[Fintype I]` on the theorem | 0.3, 7.2 | I empty: 1 = 1; l = 0: one boundary, all messages (0, 0); 600 random families with fixed ports and pairs inside one window: equal |
| `PortMap.closedPartitionFunction_eq_sum_blocks` | own `[Fintype V] [Fintype I]`, `hM` on crossing darts and all states | 7.4 | an empty block gives the factor 1; M = {(0, 0)} with a crossing message (1, 1): 1 against 0, excluded by `hM`; 1,462 random maps and partitions: equal |
| `Zipper.Record`, `sock`, `copy`, `flatten`, `typeMultiset`, `portSockets`, `balanced_iff` | `{b} {T} {k} {K}`, T any type | 6.1, 6.2(a) | m = 0: p = 0; a non-port stub carries a self-reverse internal socket; both directions hold, `Sum.inl` and `Sum.inr` keeping darts and K apart |
| `CutDeck`, `Outer`, `Layout`, `IsDescriptor`, `Descriptor`, `LayoutChoice`, `portSocket`, `existsUnique_sum_descriptors` | `{b} [NeZero b] {Δ R κ P} {a K}`, `[Fintype R]` on the theorem | 9.1, 9.2, 10.1(b) with 10.3 | K = 0: no structural configuration, vacuous; one-part deck: {r} = Σ{{r}} only; descriptors are nonempty (`0 < n`), so p cannot be padded by empty ones |
| `Exhibit`, `Alternative`, `Catalog`, `Tag`, `window`, `Record`, `terminal`, `bit`, `sock`, `assemblyCondition`, `down`, `expansion`, `bijOn_expansion` | same, with `{L} {θ} {Δ'}`; `hc : Config x c` on 13.1 | 11.1, 12.1–12.3, 13.1 | `Substitutes` applied as "the alternative's window for the layout's"; without `hc` the target set would be empty while choices exist, so `hc` is needed; count 0: no choice, no configuration over c |

No declaration has lost a binder its statement needs; the elaborated types agree with the table.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (M2)–(M4) | {x, y} in two orders; constant f on two points | e(1) = b, e(2) = a; g ≠ g′ with ⟦g⟧ = ⟦g′⟧ | hold; injectivity needed in (M4) | none |
| (M6) | ((a, b), (b, a), (c, c)); ((a, b), (b, a), (a, b)) | one involution (1 2); counts 2 against 1 | holds | none |
| 0.2 Check | G pairs (u, 1), (v, 3); e(1) = v, e(2) = u | G^e pairs (2, 1), (1, 3); back along e: (u, 1), (v, 3) | holds | none |
| 1.1 Checks | one-record kit; {r, r} | flow (0, 0, 0, 0), areas 0 = 0; two roots, disconnected, (0, 0) at two darts | hold | none |
| 1.3 | empty multiset; {r} | no root; x = 1 forced | holds | none |
| 2.1 Check | (7, 7), (5, 6), (6, 5), (8, 8) | flow (0, a, −a, 0), area wedge(a, −a) = 0; (1, 1), (2, 2) not reverses | as stated | none |
| 2.4, 3.1 Checks | two states with (0, 0) everywhere | two configurations over {r}; sums 2 and 1 | hypotheses needed | none |
| 3.2(b), (c) | #D = 4#X, #D_P = 4#P; D_P empty; D_P = D | 8#X + 8#P ≤ 16#X; bound 2#D; 4#D | hold | none |
| 3.3 | keys ℕ | four keys ≤ 8 | holds | none |
| 4.2, 4.3 Checks | weights 1, −1; (0, 1) at port 2 | 0; 1; regrouped sum 0 = 0; I empty g(0) = g(0) | hold | none |
| 5.1, 5.2, 5.3 Checks | (a, a), (a, a), (c, c), (d, d); (a, b) at two ports; one port with (a, b) | two realisations, one not a panel; 4 against 2; port values {(a, b)} unbalanced | hypotheses needed | none |
| 6.1, one type | all connected maps on two labelled vertices | 764 involutions of 8 darts − 10² without a cross pair = 664 | count confirmed | none |
| 6.1, two types | 200 random families (own code) | 91 with two windows; 818 balanced; 0 failures; 374 uneven; 10 balanced only across | holds; not vacuous | none |
| 6.2 Check | f(1) = f(2) = t | darts (1, d), (2, d) carry one internal socket | (c) needs injective f | none |
| 7.1 | fixed port; orbit of two; ≤ 5 ports, l ≤ 2 | 2^l; 2^(2l); (1 + 1 + 2 + 4 + 10 + 26)·3 = 132 cases | holds; l·s₁ + 2l·s₂ ≤ 2l·Σk | C01 (locator) |
| 7.2 | 600 random families of ≤ 3 windows, ≤ 2 vertices, ≤ 2 ports, wirings with fixed points and pairs inside a window, l = 1 (own code) | both sides equal in all; 158 nonzero | holds | none |
| 7.4 | 1,462 random maps on ≤ 3 vertices, ≤ 3 blocks (connected or not, empty allowed), ≤ 6 crossing darts (own code) | both sides equal in all; 33 nonzero | holds | none |
| 7.4 Check | (1, 1) on the edge, M = {(0, 0)} | 1 against 0 | M must contain the crossing messages | none |
| 8.1 | heat 1 at q = 0; one-record kit | 0 < 1; obs = {(0, 1)} | (d) needs q ≥ 1 | none |
| 8.2 | a = 2, n = 2; n = 1; a = 0; a = 1, n = 5 multisets | 7 and 6 against 9; 1 + a = (a + 1)¹; 1 = 1; C(6, 5) = 6 ≤ 32 | holds | none |
| 9.1, 9.2, 9.3 | cap 0; one-part deck; K = 0 | no configuration; a·0 ≤ 1 + K·k; no descriptor, bound 1 | hold | none |
| 10.1 | a block with no terminal and no port | B = V, so the root lies in B | k ≥ 1 holds | none |
| 11.3 | a fixed port; two ports of one descriptor paired | socket self-reverse, not outer; peer(σ₁) = peer(σ₂), not outer | neither occurs, cut size = Σ k_i | none |
| 12.3 Check 1 | K ≥ 2: {r, r} | two vertices with terminal 0, ports 1 paired: every layout clause holds; two roots | a descriptor, as stated | none |
| 12.3 Check 2 | a = (1, 0), b = (0, 1), c = (−1, −1) | glued with W: area(a, b, c) + area(c, b, a) = 1 − 1 = 0; W along its ports: total area −area(l), area = 1 ≠ 0; with W′: 2 ≠ 0 | as stated | none |
| 13.1 | count 0; #I = 0 | no choice and no configuration over c; excluded by one root | holds | none |
| (OL) as used in 10.1(b) | one vertex, S = all four stubs; S = {(v, 0)} with 1–2 paired; the supplier's route (spanning tree, other edges carrying 0) | port order lifts; flow (0, a, −a, 0), area 0; the tree's merged word orders S | consistent with the supplier's statement | none |

### Citations of other roadmaps

The suppliers were opened at the heads of the open pull requests that add them, NoPatchRuleByDiagonalization at 665c444, NoPatchRuleByDiagonalizationPartII at 43e69c7 and PlanarPricesInPositiveCharacteristic at 031ad26 (the heads of round 1; nothing moved), and the three compared roadmaps on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renamed map d ↦ e(flip(e⁻¹ d)); flows, areas, connectedness, Disk, OpenLift, panels carried |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins; (b) with nonempty connected pieces; (c) finite |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map with fixed points |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals, b ∈ ℕ |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition, kits with heat, decks |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | no repeated record, 2^k |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | each terminal at exactly one vertex |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | κ_φ, bundle values, finiteness |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | full kit, (b) |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | closed partition function, stubs matched |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels along bijections |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | legs are distinct stubs |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | smallness: both numbers below 2^w |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | parts with the leaving darts made stubs |
| 7.4 | TemperleyLiebOperatorAlgebras §1.6 | yes (main) | yes | comparison only |
| 7.4 | LowRankRandomizedAndTensorApproximation §6.1 | yes (main) | yes | comparison only |
| 7.4 | MeanFieldAndBeliefPropagation §2.2 | yes (main) | yes | comparison only |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | names not injective, K = 0 allowed |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | open lifts along any list |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL): every set S of stubs of a finite connected map |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a), a "Prove" item with its route outline |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | a·c(κ) ≤ #V + K·k |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (b); its panels have b ≥ 1, as cut decks do |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d) |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a), for a finite family |

All four roadmaps named as suppliers of statements are earlier in the merge order than this one. NoPatchRuleByDiagonalizationPartVIII at its open head cites sections of this roadmap that all exist with the content it names.

### Sources

Opened in OAI26lib at commit 25d68c0 and set beside the README: `CutDeck` (fields `name`, `part`, `peer`, `own`, `guarantee`), `outer_iff`, `Layout` (its eight conditions, one by one those of 9.2), `Desc` with `card`, `small`, `k_le`, `size_pos`, `terms_zero`, `k_pos`, `card_desc` with the bound (#R + 1)^cap, `realize` under `[HasOpenLift]`, `Exhibit`, `exhibit`, `bound` under `[SparseGenus]`, `Alt` (substitution in the direction of 12.1, weights of absolute value at most 1), `Catalog`, `sound` (with nonempty V and at most one root), `equiv`, `Window` and `Subs` (D/DiskWindow.lean), `Boundary` with `code` and `card`, `factor`, `deck_factor`, `card_lists`, `card_soups`, `finite_card_list`, `finite_card_soup`, `inBal_boundary`, `Socket.recode` with the bounds 16·#X and 8·#P, `Refines` and `Refines.value`, `Grammar.sum_pi_fiber`, `Deck.bundle_eq`, `weight_eq`, `roots_eq_of_panel`, `existsUnique_valid`, `Map.Match.rename`. Each says what its section says, except in the four places of C01.

The Mathlib names of "From Mathlib" are at the pin in the files named (`Fintype.sum_sigma` and `Fintype.sum_equiv` as the additive forms of `Fintype.prod_sigma` and `Fintype.prod_equiv`, `Finset.sum_comm` of `Finset.prod_comm`). The pinned Tau Ceti has no port maps, sockets, kits or cut decks: "Nothing is used from Tau Ceti" holds.

### Ownership, policy and form

Unweighted kits, projections, matching patterns, zipper sockets, cut decks, descriptors, exhibits, catalogs and expanded decks are stated by no roadmap on main and by no other open roadmap; NoPatchRuleByDiagonalizationPartVIII cites this one for each. The restated carriers of `Suggested.lean` live in this roadmap's namespace. The pull request changes only the package folder and its reports; there is no supplier addition, no gap token and no "must provide" line; no pull-request number, machine path, line-numbered source locator, `lemma` or `set_option` in the README or the Lean file.

Dependency check:

    depcheck: 89 roadmaps, 368 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against f23009d1fb99 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Filed text

Compared with the filed text of board issue 40785, section by section: the Scope, the statuses, the notions of earlier parts, the Conventions (M1)–(M5), §§1–13, "Not in this part", the end goal and the sources. Every filed statement is carried with its hypotheses ("Given (OL)" in 10.1(a) and 11.1(a), "Given (SR)" in 11.3(a)) and its status (T1 as "Route detail: in full"); the filed citations of Parts I and II follow those texts to the sections they have now, under the same roadmap names; the general forms (3.1(a), 3.2(b), 4.3(a), 7.4, the unconditional 10.1(b), 11.1(b), 11.3(b)) stand beside the filed ones, which stay targets. The second half of the filed Check of §6 is now carried. The filed Checks of §§3 and 7 are carried on the roadmap's own, larger samples, and the exact count of boundaries of the filed Check of §7 is stated in 7.1 (C01 is about its Locator line, not its truth).

Filed text: 20 sections compared; departures: none

## Not verifiable

- The samples of the random Checks of 3.2 (2,000 systems), 6.1 (200 families: 832, 386 and 6), 7.2 (400 families, 95 nonzero) and 7.4 (2,100 maps, 111 nonzero) cannot be reproduced without their seeds. I ran the experiments of 6.1, 7.2 and 7.4 on my own samples (table above): the same outcome in each, with counts of the same order.
- (OL) and (SR) themselves, on which 10.1(b), 11.1(b), 11.3(b) and `CutDeck.existsUnique_sum_descriptors` rest, are statements of PlanarPricesInPositiveCharacteristic §2.2(a) and (b). I checked that the supplier states them at the generality used here and read its route outline for (a); I did not check the routes of NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3.
- No Lean was run in this pass; the elaborated types the worker produced were read, and the repair of round 1 changed one docstring only.
- The licence file of openai/math was not opened; the README and the manifest say Apache-2.0.

## Source issues

- none

## For the human reviewers

- **Licence.** `CutDeck`, `CutDeck.Layout`, `CutDeck.Exhibit`, `CutDeck.Alternative` and `CutDeck.Catalog` in `Suggested.lean` have the fields of `CutDeck`, `Layout`, `Exhibit`, `Alt` and `Catalog` of openai/math, D/GrammarReplace.lean, several under the same names (`name`, `part`, `peer`, `guarantee`, `count`, `alt`, `charge`); the README records the repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70068bdc0353ed9442ef862d4303fc72da8bb88d", "job": "RT-NoPatchRuleByDiagonalizationPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
