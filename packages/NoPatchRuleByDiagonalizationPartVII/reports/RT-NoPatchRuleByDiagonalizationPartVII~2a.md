<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43478#issuecomment-7982304137 -->
Red team round 2 pass a (claude) of 70068bd

Verdict: accepted

**Source independence:** 15 passages compared with 1 source (the module docstrings of GrammarProject, GrammarZipper and GrammarReplace beside the Summary and the openings of Layers 2, 6, 9, 12 and 13; the docstrings of `equiv_fiber`, `Socket.recode`, `Kit.trim`, `Deck`, `Deck.weight`, `Deck.bundle_eq`, `Boundary`, `CutDeck` and `Layout` beside 2.3, 3.2(c), 3.3, 4.1, 4.2, 4.3, 7.1, 9.1 and 9.2 and the docstrings of `UnweightedKit.Proj` and `CutDeck`), none shared beyond three consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the 13 section comments of its three files: independent in grouping (Layer 10 spans three of them, Layers 3, 4 and 8 two each, Layers 0, 1, 5 and 9 none), the order being the filed numbering and forced by the needs (2 → 3 and 4; 5 → 6 and 7; 8 → 9 → 10 → 11 → 12 → 13).

**Research link:** OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, BSD over function fields, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and fit for OAI26lib, whose declarations at commit 25d68c0 carry every headline but 7.4, a finite regrouping that generalises its `factor`. Field: finite combinatorics. No refereed venue is claimed; the lowest layer is Mathlib's multisets and finite sums.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Second round. The one finding of round 1 and its eleven small corrections and format notes are repaired at this head, and no repair introduced an error. The full pass was run again: every line of the README and of `Suggested.lean` read, the suppliers re-opened at their current heads, the library's text re-opened for the locators, and the Checks recomputed. No stated result, Check or Lean statement was found false, and no departure from the filed text remains. Accepted; two small corrections and one format note, none blocking.

Source independence: 15 passages compared with 1 source (the module docstrings of GrammarProject, GrammarZipper and GrammarReplace beside the Summary and the openings of Layers 2, 6, 9, 12 and 13; the docstrings of `equiv_fiber`, `Socket.recode`, `Kit.trim`, `Deck`, `Deck.weight`, `Deck.bundle_eq`, `Boundary`, `CutDeck` and `Layout` beside 2.3, 3.2(c), 3.3, 4.1, 4.2, 4.3, 7.1, 9.1 and 9.2 and the docstrings of `UnweightedKit.Proj` and `CutDeck`), none shared beyond three consecutive words; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the 13 section comments of its three files: independent in grouping (Layer 10 spans three of them, Layers 3, 4 and 8 two each, Layers 0, 1, 5 and 9 none), the order being the filed numbering and forced by the needs (2 → 3 and 4; 5 → 6 and 7; 8 → 9 → 10 → 11 → 12 → 13).

Research link: OAI26lib (OpenAI, 2026) uses these identities on records with sockets in the compression step of its diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, BSD over function fields, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and fit for OAI26lib, whose declarations at commit 25d68c0 carry every headline but 7.4, a finite regrouping that generalises its `factor`. Field: finite combinatorics. No refereed venue is claimed; the lowest layer is Mathlib's multisets and finite sums.

## The findings and remarks of round 1, at this head

Each was checked in the text; "repaired" means that the passage quoted stands at this head and that I recomputed what it says.

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2): the second half of the filed Check of §6 of board issue 40785, on families of one or two windows, was not carried | repaired | Checks of 6.1, third bullet (README line 475): "*Two window types.* On 200 random families of one or two connected windows, each with one or two vertices, at most two ports and port sockets over two keys of K (99 of the families having two windows), each of the 832 balanced multisets …". My own run (200 families, 104 with two windows): 891 balanced multisets with multiplicities at most 2, 0 with unequal multiplicities on a window, 419 with different multiplicities on the two windows, 5 balanced only across the two windows. The counts differ with the sample, as they must; the outcome and the two non-vacuity counts are of the same size. The Examples line of Layer 6 names the Check. |
| pass a C01: the last sentence of the Check of 0.2 used "renaming along e⁻¹" against the paragraph above it | repaired | line 73: "The superscript names the bijection W → V: G^e is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along e⁻¹ : {u, v} → {1, 2}, and renaming G^e along e … gives back G". With the supplier's involution d ↦ e′(flip(e′⁻¹ d)) at e′ = e⁻¹: (2, 1) ↦ e⁻¹(flip(u, 1)) = e⁻¹(v, 3) = (1, 3). True. |
| pass a C02: the last clause of (M5) is a Mathlib theorem | repaired | (M5), line 40: "this last claim is Mathlib's `Fintype.nodup_map_univ_iff_injective`"; the same name on the `*Needs:*` line of 0.1, in the route, under "From Mathlib" and in Scope and ownership. At the pin it is in `Mathlib/Data/Fintype/Defs.lean`, in the namespace `Fintype`, and states `(Multiset.map f univ.val).Nodup ↔ Function.Injective f`. `Multiset.nodup_map_iff_inj_on` is cited nowhere any more. |
| pass a C03: 12.3 says no class is used while its needs reach 11.1 | repaired | route of 12.3: "(of 11.1 only the definition of an exhibit is used, not its existence statements)". |
| pass a N01 and pass b C02: docstring of `UnweightedKit` | repaired | `Suggested.lean`, docstring of `UnweightedKit`: "The type of records carries no finiteness, which the statements that need it assume." |
| pass a N02: 12.3 uses 9.3 without listing it | repaired | 9.3 on the `*Needs:*` line of 12.3, in its route ("descriptors are nonempty, 9.3") and in the Dependencies of Layer 12. 9.3 needs 0.1, 8.1, 8.2 and 9.2: no cycle. |
| pass a N03 and pass b C01: the convention "Numbering" | repaired | line 24: "is the clause §N(x) of the numbering of this part by paragraphs and letters". I checked the correspondence for all thirteen layers (for instance §1(b) is 1.2, §4(c) is 4.3, §12(c) is 12.3). |
| pass b C03: the boundary sums of NoPatchRuleByDiagonalization §2.1(a) listed as used | repaired | the contract line of §2.1 ends "panels with b terminals for every b ∈ ℕ (1.1, 1.2, 9.2)."; the string "2.1(a)" occurs nowhere in the README. |
| pass b N01: "no input of §4.3 there" | repaired | last line of "Not in this part": "no input of NoPatchRuleByDiagonalization §4.3 is proved here". |
| pass b N02: the needs of 9.1 lacked 1.1 | repaired | 1.1 on the `*Needs:*` line of 9.1 and in the Dependencies of Layer 9. |

No repair changed a Lean signature, a section id or a locator; the consumer NoPatchRuleByDiagonalizationPartVIII, read at its open head, cites sections 1.1, 2.1, 2.2(b), 2.4, 3.1(b), 3.2(a) and (c), 3.3, 4.1, 4.2(a), 4.3(b), 5.1, 5.2, 8.1(d), 8.2, 9.1–9.3, 11.1(a), 11.4, 12.1, 12.2 and 13.1, all of which hold that content here.

## C01 — The Locator lines of 3.1, 4.3 and 7.1 name library declarations for statements that are wider than what those declarations prove

The Conventions say that a Locator line "names the declarations that prove the statement of its section there", and 3.2, 7.4 and 8.2 say where a statement is written here and not in the library. Three sections do not. In 3.1 and 4.3 the clause (a), for every commutative ring and every function g of the total cost, has no declaration: `Refines.value` (OAI26lib line 160, in D/GrammarProject.lean) is the equality of two bundle values, and `Deck.bundle_eq` (OAI26lib line 440) is the regrouping with the real coefficient `CostGate.coeff`; these are the clauses (b). In 7.1 the exact count 2^(l·s₁ + 2l·s₂) has no declaration: `Boundary.card` in D/GrammarZipper.lean is the bound 2^(2l·Σ_i k_i) only. A reader who opens the library for (a) or for the exact count finds a narrower statement. The three statements are true (the routes are written in full, and I recomputed the exact count in all 132 cases of the Check); only the attribution is loose. One clause in each Locator line settles it, in the manner of 3.2: "the library states (b); (a) is written here, with the same route", and in 7.1 "the library states the bound; the exact count is written here".

## C02 — The second Check of 7.4 does not say which partition it takes, and for one of the two partitions of two vertices its claim fails

The Check "M must contain the crossing messages" gives two vertices with their ports 0 paired and one state at each, and says that with M = {(0, 0)} the right side is 0. That is so for the partition into two blocks of one vertex: the two crossing darts get y = (0, 0), and the partition function of each block, with its leg carrying (0, 0), is 0 because the only state carries (1, 1) there. For the partition with one block there is no crossing dart, the hypothesis on M is empty, and the right side is the closed partition function, 1. Add "each vertex its own block" to the Check.

## N01 — In `Suggested.lean` the two factorisation theorems of Layer 7 (`IsGluedMap.closedPartitionFunction_eq_sum_boundaries`, `PortMap.closedPartitionFunction_eq_sum_blocks`) stand under the section comment "Layers 5 and 6: Windows, glued maps and the zipper", and no comment names Layer 7; "Layers 5 to 7" would let a reader find them.

## Verified sound

Counts: 70 declarations of `Suggested.lean` read (9 theorems, 61 definitions, structures and abbreviations), the nine theorems also against their elaborated types; 42 numbered sections with every bold target read; 42 Locator lines, of which 229 declaration names were found by a search of the six files D/GrammarSocket.lean, GrammarKnit.lean, GrammarProject.lean, GrammarZipper.lean, GrammarReplace.lean and DiskWindow.lean at commit 25d68c0 (all present in the file named), and 35 statements opened and compared (listed below); 52 Checks tested (table below; four recomputed by program); 47 citations of other roadmaps on `*Needs:*` lines opened at the suppliers' current heads (table below); 13 Mathlib declarations and 5 import modules found at the pin under the files the README names.

- **Headline theorems.** The README's headlines are the four of its Summary: unique lifts (2.4, 3.1(a)), factorisation (7.2, 7.4, 4.2(b)), the zipper (6.1 with 6.2(a)) and catalogs (10.1(b) with 10.3, the assembly condition of 12.3, 13.1). All nine are stated, none through a stand-in, and the module docstring says that every headline is statable. No padding: no theorem beyond the nine, no `example`, no `#check`; every definition is used by a stated theorem or is a field of a structure the README defines. No `sorry` in data (`PortMap.induce` proves its involution), no `set_option`, no `lemma`.
- **Lean against README, with context.**

| declarations | variables and instances in scope | what the README asks | result |
|---|---|---|---|
| `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | `{V : Type*}`; `[Fintype V]` written on `totalArea`, `IsDisk`, `LiftsOpenly`, `IsPanel` | NoPatchRuleByDiagonalization §2.1, read at its head: vertex sums 0, u(d′) = −u(d) off the list; disk; open lift; panel with four clauses | same, clause by clause; `area [p, q] = wedge p q` |
| `IsConnectedPartition`, `arcs`, `Sparse`, `cutSize`, `IsCut`, `induce` | `{V : Type*}`; `[Fintype V]` on `Sparse`, `cutSize`, `IsCut` | PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalization §2.3: 200(#S + k) arcs; four clauses of a cut | same; the leader clause is ∀ v ∃ w, κ w = κ v ∧ ν w = κ v, as the supplier writes it |
| `sockets`, `Balanced`, `PortMap.Realises` | `{R κ V : Type*}` | NoPatchRuleByDiagonalization §3.3 | same; a stub forces a socket with equal keys |
| `IsConfig`, `AssemblyCondition` | `{b} [NeZero b] {R κ}`; the terminal `some 0` needs `NeZero b`, which the elaborated types carry | NoPatchRuleByDiagonalization §§3.3, 3.4 | same: one record at the terminal 0, bits x_i; "at least one record, at most one root" |
| `UnweightedKit`, `Config`, `cost`, `Proj`, `Proj.existsUnique_config_map_eq` | `{b} [NeZero b] {Δ R κ}`; `[Fintype RU] [Fintype RL]` on the theorem | 1.1, 2.1, 2.4 | true as typed: a configuration is ⟦f⟧ on some `Fin n`, so the hypothesis over `W : Type` suffices |
| `KitWithHeat`, `Refines`, `finsum_eq_of_refines` | the theorem has its own `b : I → ℕ` with `[∀ i, NeZero (b i)]`, `[Fintype I]`, `[∀ i, Fintype (RU i)]`, `[∀ i, Fintype (RL i)]` | 3.1(a) | true: the product of the bijections reindexes the `finsum`, costs and weights kept record by record |
| `LocalRule`, `Small`, `partitionFunction`, `closedPartitionFunction` | `{V} [Fintype V]`, mentioned by both definitions | NoPatchRuleByDiagonalization §3.2 | same; with no legs the stubs are matched too |
| `Deck`, `fullSock`, `aggregateWeight`, `aggregateWeight_eq_closedPartitionFunction` | `{b} [NeZero b] {Δ R κ}`; `[Fintype R]` and `[Fintype V]` on the theorem | 4.1, 4.2(b) | true; the proof needs the assembly condition of the deck only, not of its full kit |
| `Window`, `Substitutes`, `familyPort`, `IsGluedMap`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` | `{b : ℕ}` without `NeZero`, `{I} {k}`; `[Fintype I]` on the theorem | 0.3, 7.2 for every b ∈ ℕ | true; a fixed port forces (h, h) on both sides |
| `PortMap.closedPartitionFunction_eq_sum_blocks` | its own `[Fintype V] [Fintype I]` | 7.4 | true; an empty block contributes the factor 1 |
| `Zipper.Record`, `sock`, `copy`, `flatten`, `typeMultiset`, `portSockets`, `balanced_iff` | `{b} {T} {k} {K}`, T any type | 6.1 with 6.2(a) | true in both directions |
| `CutDeck`, `Outer`, `Layout`, `IsDescriptor`, `Descriptor`, `LayoutChoice`, `portSocket`, `existsUnique_sum_descriptors` | `{b} [NeZero b] {Δ R κ P} {a K}`; `[Fintype R]` on the theorem | 9.1, 9.2, 10.1(b) with 10.3 | true given PlanarPricesInPositiveCharacteristic §2.2(a) |
| `Exhibit`, `Alternative`, `Catalog`, `Tag`, `window`, `Record`, `terminal`, `bit`, `sock`, `assemblyCondition`, `down`, `expansion`, `bijOn_expansion` | the same, with `{L} {θ} {Δ′}`; `[Fintype I]`, `[Fintype R]` and the hypothesis that c is a configuration on 13.1 | 11.1, 12.1–12.3, 13.1 | true; `Substitutes` is applied with the layout's window first, so the alternative substitutes for it |

  No Lean was run in this pass. The elaborated types that the package's checks produced were read for the nine theorems and compared with the README; none lost a binder its statement needs, and nothing changed.
- **Routes re-derived.** 2.3 and 2.4 (the uniqueness of the realisation by distinct sockets carries a lift realised by another map to G); 6.1 and 6.2(a) (an internal socket has its dart as first key, so it occurs once; the pairs joining two vertices are not stubs, hence not ports, so connectedness spreads the multiplicity); 7.2 and 7.4 (each matched choice of states contributes to exactly one boundary); 10.1 and 10.3 (the decomposition is the family of the multisets of records of c by part); 11.3 (no port of an exhibit is fixed by ψ, a fixed port carrying a socket with equal keys, which is not outer; so the cut size is Σ_i k_i); 12.3 (the chain balance → flattening → old configuration → exhibit → injective tags → distinct sockets → substitution keeps panels → transfer).
- **Ownership.** Unweighted kits, projections, matching patterns, zipper sockets, cut decks, descriptors, exhibits, catalogs and expanded decks occur in no roadmap on main and in no other open roadmap except the consumer NoPatchRuleByDiagonalizationPartVIII, which cites this one. The pinned Tau Ceti has no port maps, kits or cut decks. The restated supplier definitions live in this roadmap's namespace.
- **Supplier additions.** None: `additions.json` is empty, and the README has no gap and no "must provide" line.
- **Policy.** No pull-request number, machine path, line-numbered source locator, `lemma` or `set_option` in the README or the Lean file. The pull request changes the package folder only.

Filed text: 20 sections compared (Scope, statuses, notions of earlier parts, Conventions, §§1–13, "Not in this part", the end goal, the sources); departures: none

### Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (M2) and its Check | V = {a, b}, W = {1, 2}, f = (x, y), g = (y, x) | e(1) = b, e(2) = a gives g = f ∘ e | true | none |
| (M4) Check | f, p constant, g = (y₁, y₂), g′ = (y₂, y₁) | equal multisets, g ≠ g′ | injectivity needed | none |
| (M5) last claim | f constant on {1, 2}; f the identity | {x, x} has a repetition; {1, 2} has none | the pinned statement is the claim | none |
| (M6) Checks | ((a, b), (b, a), (c, c)); ((a, b), (b, a), (a, b)) | one involution (1 2)(3); counts 2 against 1 | true | none |
| 0.2 Check | G pairs (u, 1), (v, 3); e(1) = v, e(2) = u | G^e pairs (2, 1), (1, 3); back along e: (u, 1), (v, 3) | true | none |
| 0.3 Checks | one window without ports; a fixed port; I = ℕ | the window itself; a stub; no chain from 0 to 1 | true | none |
| 1.1 one-record kit | sockets (0,0), (1,1), (2,2), (3,3), b = 1 | four stubs forced; flow exposed on ((v, 0)) is 0; areas 0 = 0 | a kit, {r} at x = 1 only | none |
| 1.1 two roots, mass | {r, r}; q = 0, 1 | two vertices of stubs, not connected, (0, 0) twice; μ_1 = #m, μ_0 counts heat 0 | true | none |
| 1.3 | empty multiset; {r} | no root, no x; x = 1 forced | "nonzero" needed | none |
| 2.1 Check | (7,7), (5,6), (6,5), (8,8) to the one-record kit | realisation pairs 1 with 2; flow (0, a, −a, 0), area wedge(a, −a) = 0; images (1,1), (2,2) not reverses | not compatible | none |
| 2.4 Check | two states with (0, 0) at every port | two lifts realised, two configurations of L⁺ over {r} | hypothesis fails, π_* not injective | none |
| 3.1 Check | both weights 1, g ≡ 1 | 2 against 1 | bijectivity needed | none |
| 3.2(b) | 2,000 random systems with at most 8 slots and 6 keys, D_P random (own code) | pattern kept and both bounds met in 2,000 | true | none |
| 3.2(c) and Checks | #D = 4#X, #D_P = 4#P; eight keys 0..7; c and d merged | 8#X + 8#P ≤ 16#X; codes 0..7 < 8; ports 2, 3 become pairable | true | none |
| 3.3 Check | keys ℕ | four keys, bound 8 | true | none |
| 4.2 Checks | weights 1, −1; a state with (0, 1) at port 2 | 1 − 1 = 0 with two configurations above; (0, 1) ≠ (1, 0) at a stub, so w = 1 | true | none |
| 4.3 Checks | the cancelling deck, g ≡ 1; I empty | 0 = 0; g(0) = g(0) | true | none |
| 5.1 Check | (a,a), (a,a), (c,c), (d,d) with the terminal 0 | four stubs: a panel; ports 0, 1 paired: realises, (v, 0) not a stub | distinct sockets needed | none |
| 5.2 Check | (a, b) at ports 0 and 1, {r, r} | 4 against 2 | true | none |
| 5.3 Check | (a,b), (b,a), (c,c), (c,c), port (v, 0) | balanced; {(a, b)} not; the property holds at (v, 1) too | true | none |
| 6.1 first Check | the number of maps | 764 involutions of 8 darts less 10² without a cross pair = 664 | true | none |
| 6.1 "Two window types" | 200 random families (own code) | 104 with two windows; 891 balanced; 0 failures; 419 uneven; 5 balanced only across windows | true, not vacuous | none |
| 6.1 third Check, 6.2 Check | two vertices of stubs; f(1) = f(2) | (1, 0) balanced; the darts (1, d), (2, d) carry one socket | true | none |
| 7.1 | every involution of at most five ports, l ≤ 2 (own code) | 132 cases, each exactly 2^(l·s₁ + 2l·s₂) | true | C01 (attribution) |
| 7.2 | I empty; a fixed port; l = 0 | 1 = 1; (h, h) on both sides; one boundary of zeros | true | none |
| 7.4 | 2,560 random maps on at most four vertices, one to three states, messages in {0, 1}², weights in {−1, 0, 1}, at most three blocks and six crossing darts (own code) | the two sides agree in all; 63 values nonzero | true | none |
| 7.4 second Check | two blocks; one block | right side 0; right side 1 | true for two blocks only | C02 |
| 8.1 | heat 1 at q = 0; the one-record kit | 0 < 1; obs = {(0, 1)} | true | none |
| 8.2 | a = 2, n = 2; n ≤ 1; a = 0 | 7 and 6 against 9; 1 + a = (a + 1)¹; 1 = 1 | true | none |
| 9.1 Checks | cap 0; one part, K ≥ 1 | no structural configuration; a·0 ≤ 1 + K·k | true | none |
| 9.2 Check, 9.3 | {r}; K = 0 | zero flow along the empty list; no descriptor, bound 1 | true | none |
| 10.3 Check | the one-part deck | {r} = Σ{d} only | true | none |
| 11.3 Check | two parts, one port each | 2a ≤ #c | true | none |
| 12.1 Check | a descriptor with a terminal | substitution forces W′ = W; bit 1 forced | true | none |
| 12.3 first Check | K ≥ 2 | {r, r} is a descriptor (ports 1 paired, sockets (1, 1) reverse of each other, zero flow lifts along the empty list); old({t}) has two roots | true | none |
| 12.3 second Check | T, W, W′; a = (1, 0), b = (0, 1), c = (−1, −1) | with W: area(a, b, c) + area(c, b, a) = 0; W: total area −area(l); with W′: wedge sums 1 − 1 + 1 = 1, twice, total 2 against 0 | true | none |
| 13.1, 13.2 Checks | n choices; n = 0 | n configurations; none | true | none |

### Citations of other roadmaps

NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII and PlanarPricesInPositiveCharacteristic were read at the heads of the open pull requests that add them, which are the heads round 1 read; all three are earlier in the merge order. The three compared roadmaps are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renaming along a bijection V → W with involution d ↦ e(flip(e⁻¹ d)); joins, (b) for connected nonempty pieces, (c) |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renaming along a bijection V → W with involution d ↦ e(flip(e⁻¹ d)); joins, (b) for connected nonempty pieces, (c) |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map of any family, (a) for a finite family |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on any list, disks, open lifts, panels with b terminals for every b |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations at x, costs, weights, bundle values, no repeated record, at most 2^k configurations |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on any list, disks, open lifts, panels with b terminals for every b |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations at x, costs, weights, bundle values, no repeated record, at most 2^k configurations |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition function with distinct stubs as legs, closed form |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations at x, costs, weights, bundle values, no repeated record, at most 2^k configurations |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations at x, costs, weights, bundle values, no repeated record, at most 2^k configurations |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renaming along a bijection V → W with involution d ↦ e(flip(e⁻¹ d)); joins, (b) for connected nonempty pieces, (c) |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition function with distinct stubs as legs, closed form |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition function with distinct stubs as legs, closed form |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition function with distinct stubs as legs, closed form |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions, sparse up to k, crossing number; (a) and (b) under "Prove", with "a panel is limited by 0" |
| 7.4 | TemperleyLiebOperatorAlgebras §1.6 | yes | yes | on main; ice-model comparison; comparison only |
| 7.4 | LowRankRandomizedAndTensorApproximation §6.1 | yes | yes | on main; TT ranks are cut ranks; comparison only |
| 7.4 | MeanFieldAndBeliefPropagation §2.2 | yes | yes | on main; belief propagation is exact on trees; comparison only |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations at x, costs, weights, bundle values, no repeated record, at most 2^k configurations |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K, names and keys not injective, K = 0 allowed; four clauses |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on any list, disks, open lifts, panels with b terminals for every b |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K, names and keys not injective, K = 0 allowed; four clauses |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) for every connected map and every set of its stubs; (SR) |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions, sparse up to k, crossing number; (a) and (b) under "Prove", with "a panel is limited by 0" |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) for every connected map and every set of its stubs; (SR) |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions, sparse up to k, crossing number; (a) and (b) under "Prove", with "a panel is limited by 0" |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K, names and keys not injective, K = 0 allowed; four clauses |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) for every connected map and every set of its stubs; (SR) |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions, sparse up to k, crossing number; (a) and (b) under "Prove", with "a panel is limited by 0" |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d): every panel, with any number of terminals, is limited by 0 |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition function with distinct stubs as legs, closed form |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map of any family, (a) for a finite family |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, assembly condition, decks, full kits, (b) |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map of any family, (a) for a finite family |

### Sources

Opened in OAI26lib at commit 25d68c0 and compared with the section that cites them: `Knit.Proj`, `valid_iff`, `equiv_fiber`, `bijective_cfg` (2.1–2.4); `Kit.Refines`, `Refines.value` (3.1); `SameMatches`, `Socket.recode` with the bounds 16·#X and 8·#P, `match_iff`, `card_trim_key`, `trimRefines` (3.2, 3.3); `Deck`, `Deck.weight`, `lift_weight`, `weight_eq`, `sum_pi_fiber`, `bundle_eq` (4.1–4.3); `count_eq`, `flat_pack`, `balanced` (6.1, 6.2); `Boundary`, `Boundary.card`, `factor` (7.1, 7.2); `finite_card_list`, `card_lists`, `card_soups` (8.2); `CutDeck`, `Layout`, `card_desc`, `realize` under the class of open lifts, `unique`, `bound` under the class of sparse minors, `Alt`, `sound`, `equiv` (9.1–13.1). Each states what its section says, up to C01. D/Map.lean and D/DiskSpec.lean were not re-opened in this round.

### The two mechanical checks

Dependency check:

    depcheck: 90 roadmaps, 372 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against 215cd91587ed (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Not verifiable

- The exhaustive counts 32,920 and 59,976 of the first Check of 6.1 and the samples of the Checks of 3.2 (2,000 systems), 7.2 (400 families, 95 nonzero) and 7.4 (2,100 maps, 111 nonzero) are the author's runs; I did not rerun the exhaustive count in this round (both passes of round 1 reproduced its three numbers), and a random sample cannot be reproduced without its seed. The statements were tested on my own samples, in the table above.
- The statements (OL) and (SR), on which 10.1(b), 11.1(b), 11.3(b) and `CutDeck.existsUnique_sum_descriptors` rest, are PlanarPricesInPositiveCharacteristic §2.2(a) and (b); I checked that the supplier states them for every connected map and every set of its stubs, and (OL) on one vertex with the ports 0 and 2 paired, not their routes.
- No Lean was elaborated in this pass.
- The licence file of the repository openai/math was not opened; the README and the manifest say Apache-2.0.

## Source issues

- none

## For the human reviewers

- **Licence.** `UnweightedKit.Proj`, `CutDeck` (fields `name`, `part`, `peer`, `guarantee`), `CutDeck.Layout` and `CutDeck.Alternative` in `Suggested.lean` have the fields of `Knit.Proj`, `CutDeck`, `Layout` and `Alt` of openai/math, D/GrammarProject.lean and D/GrammarReplace.lean; the README records that repository as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70068bdc0353ed9442ef862d4303fc72da8bb88d", "job": "RT-NoPatchRuleByDiagonalizationPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
