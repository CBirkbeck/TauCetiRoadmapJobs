# Package report: PKG-NoPatchRuleByDiagonalizationPartVII

This package writes out the accepted design of NoPatchRuleByDiagonalizationPartVII as the roadmap folder. The design was accepted by REV-DESIGN~4 with no finding; its two small corrections (C01, C02) and two notes (N01, N02) are applied, and its question on the Lean file is answered below. Deliverables:

- `packages/NoPatchRuleByDiagonalizationPartVII/README.md`: the design README with the review's notes applied, the overview tightened to the house length, a sentence "Lean: …" in every section that has declarations, and the convention "Formal statements" rewritten to say what `Suggested.lean` states.
- `packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean`: nine headline theorems against the pinned Mathlib, with 61 definitions.
- `packages/NoPatchRuleByDiagonalizationPartVII/metadata.toml`: `topic = "math.CO"`, `core = true`. This is finite combinatorics, as for NoPatchRuleByDiagonalization and its Parts II and VI.
- `packages/NoPatchRuleByDiagonalizationPartVII/sources.toml`: unchanged, one key (OAI26lib). `sources check` reports 0 problems.
- `packages/NoPatchRuleByDiagonalizationPartVII/additions.json`: `{"additions": []}`. The plan's `gaps` list is empty, and no statement was found missing from a supplier at this stage.
- `design/plan.json`: unchanged.

The three statement-hygiene findings of the worker's check (two uses of `h.choose` in `Zipper.sock`, and `Classical.choose` in the descriptor's layout) are repaired; the section "Repair: statement hygiene" below says how.

The pins are Mathlib 9a422c5 and Tau Ceti f98bd9c. The content checkout was at 48ef728. The supplier heads read are NoPatchRuleByDiagonalization at 665c444, NoPatchRuleByDiagonalizationPartII at 43e69c7 and PlanarPricesInPositiveCharacteristic at 031ad26, the same heads the accepting review read.

## Headline theorems

| Headline | README | Lean name | Status |
|---|---|---|---|
| Unique-lift criterion: π_* is a bijection at x when every realised configuration below has exactly one lift realised by the same map | 2.4 | `UnweightedKit.Proj.existsUnique_config_map_eq` | stated |
| Refinements keep Σ g(Σ cost)·Π weight for every g into a commutative ring, hence bundle values | 3.1(a) | `KitWithHeat.finsum_eq_of_refines` | stated |
| The aggregate weight of a structural configuration is the closed partition function of any realisation | 4.2(b) | `Deck.aggregateWeight_eq_closedPartitionFunction` | stated |
| The zipper: balanced multisets are exactly flattenings with balanced port sockets | 6.1 with 6.2(a) | `Zipper.balanced_iff` | stated |
| Factorisation over boundary messages on glued windows | 7.2 | `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` | stated |
| Factorisation along any partition of the vertices | 7.4 | `PortMap.closedPartitionFunction_eq_sum_blocks` | stated |
| Every structural configuration of a cut deck is the sum of exactly one multiset of descriptors | 10.1(b) with 10.3 | `CutDeck.existsUnique_sum_descriptors` | stated |
| The expanded deck satisfies the assembly condition | 12.3 | `CutDeck.Catalog.assemblyCondition` | stated |
| New configurations over an old one correspond bijectively to the choices | 13.1 | `CutDeck.Catalog.bijOn_expansion` | stated |

Every headline can be stated at the pins, and every one is stated.

This answers the review's question. Of the ten statements the design named:

- 4.3 is not stated. It regroups a finite sum over the fibres of a projection; NoPatchRuleByDiagonalization leaves its regrouping by pins out of its file for the same reason.
- 4.2 is stated in its part (b).
- 3.1 is stated in its form (a); (b) is (a) with g = κ_φ(j, ·).
- 10.3 is stated together with 10.1(b), as the Summary's headline "every structural configuration is the sum of exactly one multiset of descriptors".

The module docstring names the README targets not restated. They are 0.1–0.2, 1.1–1.3, 2.2–2.3, 3.2–3.3, 4.1, 4.3, Layer 5, 6.2(b)–(c), 7.1, 7.3, Layer 8, 9.3, 10.2, 11.1–11.4, 12.3(a)–(c) and 13.2. Among them:

- 7.3 is 4.2(b) followed by 7.2.
- 11.4 is 7.3 applied to the disc.
- 13.2 is the additivity of 8.1(c) together with 7.3.

No two stated theorems follow from each other in one term:

- 7.2 is not a case of 7.4 by substitution. The boundaries are pairs below 2^l at the ports, while 7.4 sums over messages in M at the crossing darts. Ports fixed by ψ, or paired within one window, are summed inside the window.
- 3.1(a) takes the bijectivity as a hypothesis, so it does not rest on 2.4.

### The 61 definitions

Every definition has a real body. One definition carries a proof obligation: the involutivity of `PortMap.induce`, which is proved (by `simp`, no `sorry`). The definitions are:

- **From NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2 and 3.3:**
  - port maps, connectedness, flows, `wedge`, `area`, `totalArea`, disks, open lifts and panels;
  - cuts;
  - local rules, smallness and partition functions;
  - sockets, balance, realisation, configurations (`IsConfig`) and the assembly condition.
- **From PlanarPricesInPositiveCharacteristic §2.2:** partitions into connected blocks, arcs, sparseness and the cut size.
- **From NoPatchRuleByDiagonalizationPartII §3.3:** windows (on `Fin n` with `0 < n`), substitution and the glued map (as the predicate `IsGluedMap`, with `familyPort`).
- **This roadmap's own:**
  - unweighted kits, configurations, costs and projections;
  - kits with heat and refinements;
  - decks, the full-kit sockets and aggregate weights;
  - the induced map;
  - the zipper's records, sockets, copies, flattenings, type multisets and port sockets;
  - cut decks, outer sockets, layouts, descriptors, layout choices (`CutDeck.LayoutChoice`) and port sockets;
  - exhibits, alternatives and catalogs;
  - the catalog's tags, windows, records, terminals, bits and sockets;
  - `down` and `expansion`.

Every one of them is used by a headline statement. I traced each definition to a theorem that mentions it, directly or through another definition.

### Choices of encoding, said in the README

- **Windows on `Fin n`.** A window's vertex set is `Fin n` with `0 < n`. Every notion here is carried along bijections (README 0.2; NoPatchRuleByDiagonalizationPartII §1.3), so nothing is lost. Structural equality then expresses "W′ = W" in substitution.
- **The glued map as a property.** `IsGluedMap` is a property of a port map, not a construction. The property forces ψ to be involutive and determines the map. This avoids a proof obligation inside a definition.
- **Bijections as unique existence.** Configurations are multisets with a property. The bijection π_* of 2.4 (and in `KitWithHeat.Refines`) is therefore written as "every configuration of L is π(u) for exactly one configuration u of U", which is bijectivity by 2.2(c). The bijection of 13.1 is `Set.BijOn` onto the set of configurations over c.
- **Finiteness of records.** The record type of a kit carries no finiteness in the structure. The theorems about kits assume `[Fintype R]`, as the README's finite set of records asks.
- **The layout of a descriptor is a datum.** A descriptor can have several layouts, so its layout is not determined by it. The fixed layouts are a datum, a layout choice (`CutDeck.LayoutChoice`, README 9.2), passed to `CutDeck.portSocket`, `CutDeck.Exhibit`, `CutDeck.Alternative` and `CutDeck.Catalog`. The theorems 12.3 and 13.1 are stated for every layout choice, and so cover the one the filed text fixes.
- **The port index of a zipper socket by search.** `Zipper.sock` finds the index j of a port by searching the ports in order (`List.find?` over `List.finRange`). The ports are distinct, so this is the only such j.

## What the README could not support

Nothing. Every target, Check and worked example of the design stays.

## Notions moved down from later roadmaps

None. Every supplier is on main or earlier in the merge order:

| Supplier | Where | Line of ORDER.txt |
|---|---|---|
| PlanarPricesInPositiveCharacteristic | open pull request | 527 |
| NoPatchRuleByDiagonalization | open pull request | 529 |
| NoPatchRuleByDiagonalizationPartII | open pull request | 556 |
| NoPatchRuleByDiagonalizationPartVII (this roadmap) | — | 557 |
| TemperleyLiebOperatorAlgebras, LowRankRandomizedAndTensorApproximation, MeanFieldAndBeliefPropagation (7.4, comparison only) | main | — |

## Duplication sweep (removals: none)

I searched by object with `roadmaps grep -i --readme-only` (main plus the open heads), in the pinned Mathlib and in the pinned Tau Ceti.

| Object searched | Found |
|---|---|
| "zipper", "unweighted kit", "expanded deck", "cut deck", "descriptor of", "type multiset", "boundary messages" | no match on main or in any open roadmap pull request |
| "aggregate weight" | FinancialMathematics/MarketImpact only (portfolio aggregation, unrelated) |
| "matching pattern" | PositivityOfUniversalPairings (orientability of surfaces, unrelated) |
| "flattening" | Galois-representation and filtration roadmaps (unrelated senses) |
| "glued map" | geometric gluings in about ten roadmaps on main (AdicEtaleGeometry, GeometricTopology, FukayaTheory, …), unrelated; and NoPatchRuleByDiagonalizationPartII §3.3, which is cited for windows and glued maps |
| partition functions over blocks or induced maps | ConstructiveFieldTheoryPhi4 (Ising blocks, unrelated); NoPatchRuleByDiagonalization (local rules, cited) |
| "belief propagation" | MeanFieldAndBeliefPropagation §2.2 (compared in 7.4, not used) |
| Tau Ceti at f98bd9c: port maps, sockets, kits, zipper, partition function | no port maps, sockets or kits; "partition function" only in Probability/Gibbs and hard-core models (measures, not local rules on port maps) |
| Mathlib at 9a422c5 | the multiset and big-operator facts cited in the contracts; nothing on port maps or sockets |

The design's ownership split stands:

| Owner | What |
|---|---|
| NoPatchRuleByDiagonalization | port maps, flows, panels, cuts, local rules, sockets, kits, decks, configurations, bundle values, (OL)/(SR) as named statements |
| NoPatchRuleByDiagonalizationPartII | renaming, joins, windows, substitution, glued maps, that panels are limited by 0, the routes of (OL) and (SR) |
| PlanarPricesInPositiveCharacteristic §2.2 | induced maps, connected partitions, sparseness, (OL) and (SR) as statements |
| This roadmap | everything listed under "This roadmap owns" in Scope and ownership |

Ownership against the open pull requests was checked with the tools above, against the heads they index (441 open roadmap pull requests, index of 2026-12-23T00:17:43Z). `scratch/overlaps.md` lists no pull request that changes this roadmap, no cited id that a pull request drops, and no id that only a revision defines.

## Review notes of REV-DESIGN~4 and what was done

- **C01 (the route of 11.3 does not show the filed citation of Part II for "limited by 0").** Applied.
  - The route now reads "limited by 0 (PlanarPricesInPositiveCharacteristic §2.2(b); NoPatchRuleByDiagonalizationPartII §1.2(d) for any number of terminals)".
  - `NoPatchRuleByDiagonalizationPartII §1.2` is added to the `*Needs:*` line of 11.3, the Layer 11 Dependencies paragraph, Scope and ownership, and the contract from NoPatchRuleByDiagonalizationPartII (§1.2, its statement (d)).
  - Its §1.2(d) at the head 43e69c7 reads that every panel, with any number of terminals, is limited by 0.
- **C02 (the Check of 5.3 needs a ≠ b).** Applied: "…, with a ≠ b, form a balanced multiset". Computed:
  - with a ≠ b, all four sockets are balanced and the port value {(a, b)} is not;
  - with a = b, both are balanced.
- **N01 (deck weights).** Applied in 1.1: "a deck is an unweighted kit with a local rule at each record whose weights lie in {−1, 0, 1}". The Lean `Deck` carries the field `rule_weight`.
- **N02 (planned consumers).**
  - Applied in Downstream consumers: Parts VIII, IX and X are now "a planned part", with "is to write" and "is planned to use".
  - The same was done in the Summary and in Scope ("the planned NoPatchRuleByDiagonalizationPartVIII").
  - The Summary's end goal now names DivisorClassesOnSurfacesOverFiniteFields as a planned roadmap "to make" its two statements, as NoPatchRuleByDiagonalization's Summary does.
- **Question (which headlines the Lean file states).** Answered above under "Headline theorems", and in the README convention "Formal statements".

## Other changes to the design text

| Where | Before | Now |
|---|---|---|
| Overview | 658 words | about 530 words, mostly the end goal that the filed text asks for. Each headline still states its hypotheses: finitely many kits; g into a commutative ring; finitely many windows. Catalogs now read "the sum of exactly one multiset of descriptors". The layer guide is one sentence. |
| Summary, first paragraph | "the two statements of DivisorClassesOnSurfacesOverFiniteFields"; "NoPatchRuleByDiagonalizationPartVIII writes" | "the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make"; "the planned NoPatchRuleByDiagonalizationPartVIII" |
| Conventions, "Formal statements" | the plan of a companion file | what `Suggested.lean` states and restates, and its encodings |
| 0.3, 1.1, 2.1, 2.4, 3.1, 4.1, 4.2, 6.1, 6.2, 7.1, 7.2, 7.4, 9.1, 9.2, 10.1, 10.3, 11.1, 12.1, 12.2, 12.3, 13.1 | — | a sentence "Lean: …" after the Locator |
| 2.1 | "API:" with a second bullet that was a remark | "Prove the following API." with one bullet; the remark is a sentence |
| 12.2 | "API:" | "Prove the following API." |
| 7.4, *Needs:* and Dependencies | no comparison roadmaps | TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2, marked "for the comparison only", as in the filed Needs of §7 |
| 7.4, Comparison | "Three statements on main are close and none is used" | "Three statements of other roadmaps are close, and the route above does not rest on them" (timeless) |
| Scope, last paragraph | "Compared and not used" | "Compared in 7.4 and not used by its route" |
| Exact supplier contracts | — | `finsum`, `Set.BijOn` and `Relation.ReflTransGen` with their files; "Nothing is used from Tau Ceti"; NoPatchRuleByDiagonalizationPartII §1.2; one subsection for each of the three compared roadmaps |

No statement of a target changed.

## Supplier additions

None. `additions.json` is `{"additions": []}`, and `additions/` is not created.

## Elaboration of Suggested.lean

The command was `lake env lean <abs path>/packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean`, run from the content checkout. It gave exactly 9 warnings `declaration uses 'sorry'`, at lines 284, 321, 412, 470, 491, 546, 629, 710 and 727 (the nine headlines), and no other message.

**Imports.** `#min_imports` (on a scratch copy) proposed these modules:

- `Mathlib.Algebra.BigOperators.Finprod`
- `Mathlib.Algebra.Ring.Rat`
- `Mathlib.Data.Fintype.Pi`
- `Mathlib.Data.Fintype.Prod`
- `Mathlib.Data.Fintype.Sigma`
- `Std.Internal.Order.Automation`, which belongs to another package and was dropped.

The header is the five Mathlib modules as `public import` lines after `module`. The file elaborates with it, with the count above. It has no `set_option`, no `lemma`, no `#eval`/`#print`, and no Tau Ceti or roadmap import. It is 737 lines long.

**`#check @name` comparison.** I put all 70 declarations in one scratch file and elaborated it once. Every elaborated type matches its README statement:

- Each theorem carries its binders in its own signature: `[Fintype RU] [Fintype RL]`, `[Fintype R]`, `[Fintype I]`, `[∀ i, NeZero (b i)]` and `[CommRing S]` where needed.
- Section `variable`s supply only the types and `[NeZero b]`, which every such declaration's type mentions.
- `PortMap.partitionFunction` and `closedPartitionFunction` take `[Fintype V]` from the section, and their types mention it.

Nothing changed after the comparison.

After the statement-hygiene repair I re-ran `#check @name` for every changed declaration: `Zipper.sock`, `CutDeck.LayoutChoice` with its fields `layout` and `records_eq`, `CutDeck.portSocket`, `CutDeck.Exhibit` with `fits`, `CutDeck.Alternative` with `substitutes`, `CutDeck.Catalog`, `CutDeck.Catalog.window`, `CutDeck.Catalog.sock`, `CutDeck.Catalog.expansion`, `CutDeck.Catalog.assemblyCondition` and `CutDeck.Catalog.bijOn_expansion`. Each elaborated type takes the layout choice θ as an explicit argument (`portSocket`, the three structures) or through the type of its catalog (`{θ : L.LayoutChoice}` before `(C : L.Catalog θ Δ')`). It reads the ports and windows of `θ.layout d`, and drops no binder. The types match README 9.2–13.1.

**Identifier check.** A short script compared the declarations with the backticked names of the README. All 70 declarations are backticked in the README, and no backticked name under one of the file's roots (`PortMap`, `UnweightedKit`, `KitWithHeat`, `LocalRule`, `Deck`, `Window`, `IsGluedMap`, `Zipper`, `CutDeck`) is undeclared. `roadmaps resolve` on the README lists no citation and no Lean name found nowhere. I ran both again after the statement-hygiene repair. There are still 70 declarations, all backticked in the README: `CutDeck.Descriptor.layout` is gone from both files, and `CutDeck.LayoutChoice` is new in both. `roadmaps resolve` again lists nothing.

## Adversarial pass

The values were computed this round with an exact-arithmetic script in the scratch directory (`adv.py`, 5 min 42 s), or read off the Lean elaboration.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `Zipper.balanced_iff` (6.1 with 6.2(a)) | every connected port map on two labelled vertices (664), every ordered list of at most two stubs as ports, port sockets over two keys | 59,032 cases; 531,288 multisets with multiplicities ≤ 2; 105,672 balanced; disagreements between "balanced" and "a whole number of copies with balanced port sockets": 0 | holds | none |
| same, negative control | two vertices with only stubs (not connected) | multiplicities (1, 0): balanced, not whole | `Window.connected` excludes it, as the Check of 6.1 says | none |
| `IsGluedMap.closedPartitionFunction_eq_sum_boundaries` (7.2) | 400 random families of 0–3 windows with 1–2 vertices and ≤ 2 ports, random ψ with fixed points (161 families with a fixed port), rules with 1–2 states, messages in {0, 1}², weights in {−1, 0, 1}, l = 1; G built from `IsGluedMap` and checked involutive | 400/400 equal; 100 nonzero; I = ∅: 1 = 1 | holds, fixed ports included | none |
| `PortMap.closedPartitionFunction_eq_sum_blocks` (7.4) | 600 random port maps on ≤ 4 vertices, 1–3 blocks (blocks disconnected in 28,477 block evaluations), rules with 1–3 states, M the messages at crossing darts | 600/600 equal; 14 nonzero | holds for blocks that are not connected | none |
| 7.4 Check (M too small) | two vertices joined at port 0, messages (1, 1) there, M = {(0, 0)} | left 1, right 0 | hM is needed | none |
| `UnweightedKit.Proj.existsUnique_config_map_eq` (2.4) | the one-record kit r and its full kit with two states, message (0, 0) everywhere | configurations of the full kit over {r} at x = 1: 2 | the conclusion ∃! fails exactly as the hypothesis (two realised lifts) fails; with one state there is 1 | none |
| `KitWithHeat.finsum_eq_of_refines` (3.1(a)) | I = ∅; the two-lift deck with weights 1, 1, g ≡ 1 | I = ∅: g(0)·1 on both sides; two-lift: 2 against 1 | the second clause of `Refines` excludes the two-lift projection, as the Check of 3.1 says | none |
| `Deck.aggregateWeight_eq_closedPartitionFunction` (4.2(b)) | r with two states of weight 1: (0, 0) everywhere; (0, 1) at port 2 | aggregate weight 1 (the second full-kit record has ((2, 0), (2, 1)) at port 2 with no reverse); closed partition function of one vertex with four stubs 1 | holds; counting states without matching gives 2 | none |
| `Deck.aggregateWeight` off configurations | c not a structural configuration at x | no full-kit configuration lies over c (2.2(c)), value 0 | as the README's Lean sentence says | none |
| 5.3 Check (C02) | a ≠ b; a = b | (all balanced, ports balanced) = (True, False); (True, True) | a ≠ b needed | "with a ≠ b" added |
| 11.3 route and Check (C01) | two one-port parts wired to each other | cut size 2 = Σ k; the bound reads 2a ≤ #c | holds; the disc has b ≥ 1 terminals, so either citation covers "limited by 0" | Part II §1.2(d) cited |
| `Window.Substitutes` (12.3, second Check) | T with W, T with W′; a = (1, 0), b = (0, 1), c = (−1, −1) | T + W total area 0; area(a, b, c) = 1, area(c, b, a) = −1; T + W′ total area 2 | W′ is not a substitute for W, and the second glued map is not a panel, as the Check says | none |
| `IsConfig`, `AssemblyCondition` (1.1) | one-record kit (sockets (0, 0), (1, 1), (2, 2), (3, 3), terminal 0, bit 1); {r, r} | {r}: one realisation (all darts fixed), a panel, config at x = 1 and not at x = 0; {r, r}: 2 roots, not a config and outside the condition's premise | holds | none |
| `AssemblyCondition`, negative control (5.1 Check) | one record with (a, a), (a, a), (c, c), (d, d), terminal 0 | the pairing of ports 0 and 1 realises it and (v, 0) is not a stub | the condition fails, so this is not a kit | none |
| `PortMap.IsCut` (9.1, base 2.3) | K = 0 on one vertex; the empty map | block of v has 1 > 0 vertices: no cut; on the empty map 0 ≤ 0 + 0·k: a cut | agrees with NoPatchRuleByDiagonalization §2.3, Checks | none |
| `CutDeck.existsUnique_sum_descriptors` | the one-part deck; cap K = 0 | {r} = Σ{{r}}, and q = {{r}} is the only multiset with Σq = {r}; K = 0: no structural configuration (no cut of block size 0 on a nonempty map), statement vacuous | holds | none |
| `CutDeck.Catalog.bijOn_expansion` | one-part catalog with n alternatives; n = 0 | n choices ↔ n configurations over {r}; n = 0: ∅ → ∅ is a bijection | holds | none |
| `CutDeck.Catalog.assemblyCondition` | one-part catalog with K ≥ 2 and a tag t of the descriptor {r, r} | new({t}) has 2 roots, outside the premise (≤ 1 root); a single tag of {r} at one vertex: four stubs, a panel | holds | none |
| `Zipper.sock` (6.1), defined by search | a dart (v, q) that is the port j of w_t; a dart that is no port | proved in Lean in a scratch file, with no `sorry`: at the port j the socket is (inr e_t(j).1, inr e_t(j).2); at a dart (v, p) that is no port it is (inl ((t, v), p), inl the partner of (v, p) in w_t), the search returning none | agrees with the README's definition, and the found j is the unique port index | `h.choose` replaced by the search |
| `CutDeck.LayoutChoice` (9.2) | the one-vertex window with its four stubs as ports, in the four rotations of the port order and with the first two swapped; z = ((1, 0), (0, 1), (−1, 0), (0, −1)) | area of z in each rotation: 2, 2, 2, 2, so each rotation lifts openly; with the first two swapped the area is 0 ≠ 2 | a descriptor with such a record has at least four layouts with different port orders, so its layout is a datum and not determined by it; 12.3 and 13.1 hold for every layout choice, since their routes use only the conditions of a layout | `Classical.choose` replaced by the layout choice as an argument |
| `PortMap.induce` | block {v} of two vertices with the ports 0 paired | the induced partner of (v, 0) is (v, 0); involutivity proved in Lean | holds | none |
| Context | every theorem | binders explicit; `#check` types as stated | holds | none |
| Generality, both directions | windows on `Fin n` vs "a nonempty finite set"; `IsGluedMap` vs the join | equivalent by renaming (NoPatchRuleByDiagonalizationPartII §1.3) and by uniqueness of the glued map; `IsGluedMap` admits no other map, since it prescribes the partner of every dart | as said in the README | sentences in 0.3 and Conventions |
| Unused hypotheses | `hψ` in 7.2; `[Fintype R]` in 2.4, 4.2(b), 10, 13.1 | `hψ` follows from `hG`, as the partner is involutive and the ports injective; finiteness matches the README's finite set of records | kept, harmless | none |

The rows of the design's own Checks that no change touched were recomputed by the accepting review (its table: 0.1, 0.2, 0.3, 1.1, 2.1, 3.2, 4.1, 4.2, 4.3, 5.1, 6.1, 7.1, 7.2, 7.4, 8.1, 8.2, 9.2, 10.3, 11.3, 11.4, 12.3, 13.1). I rely on them for the text no change touched, and recomputed above every row that a change, a Lean statement or a review note touches.

## Citations of other roadmaps

All read at the heads named at the top, the three compared roadmaps on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, realisation |
| 0.2, 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | the renamed map along a bijection carries flows, disks, open lifts and panels |
| 0.3 | NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3 | yes | yes | joins of any family, connectedness (b), additivity (c); windows (nonempty, connected, ports distinct stubs, port 0 of a terminal vertex a stub and no port), substitution, the glued map |
| 1.1, 1.2, 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on any list, disks, open lifts, panels for every b ∈ ℕ |
| 1.1, 1.3, 2.2, 2.3, 4.1, 5.2, 6.2, 9.1, 10.2, 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i)–(ii), kits with heat, decks with weights in {−1, 0, 1}, full kits and (b) |
| 1.1, 3.1, 4.2, 4.3, 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, costs, cost gates, κ_φ, bundle values; no repeated record, at most 2^k configurations |
| 4.2, 7.1, 7.2, 7.4, 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules with integer weights, smallness, partition functions with legs and closed |
| 9.1, 10.1, 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names and keys that need not be injective, K = 0 allowed |
| 10.1, 11.1, 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) and (SR) as the statements (a), (b) of PlanarPricesInPositiveCharacteristic §2.2 |
| 7.4, 10.1, 11.1, 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions with the leaving darts made stubs, arcs, sparse up to k, crossing number; (a) open lifts; (b) sparse minors and a panel limited by 0 |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d): every panel, with any number of terminals, is limited by 0 (C01) |
| 12.1, 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | substitution; (a) substitution keeps panels for a finite family |
| 7.4 | TemperleyLiebOperatorAlgebras §1.6 | yes (main) | yes, for the comparison | finite Potts and ice-type partition-function identities |
| 7.4 | LowRankRandomizedAndTensorApproximation §6.1 | yes (main) | yes, for the comparison | summing a train over all bonds but one factors the cut unfolding |
| 7.4 | MeanFieldAndBeliefPropagation §2.2 | yes (main) | yes, for the comparison | belief propagation is exact on trees |

## Dependency check

```text
depcheck: 85 roadmaps, 340 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. `gate --candidate` on the package folder gives `depcheck: 84 roadmaps, 340 edges, 0 problem(s)`.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
sections: 0 finding(s) against 48ef728b06c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`signs` on the README: 0 problems.

## Sources

`sources.toml` is unchanged: one key, OAI26lib (certified, author-page, commit 25d68c0). `sources check` reports 0 problems. No new source was fetched, and `needs-references.toml` was not written.

The only entry of `## References` is OAI26lib, the text the roadmap was written from. New with it, as far as I can tell, is the whole calculus of records with sockets: unweighted kits, projections and the unique-lift criterion, refinements, matching patterns and recoding, trimming, aggregate weights of decks, the zipper, boundaries of a width, cut decks, layouts, descriptors, exhibits, alternatives, catalogs, the expanded deck and the bijection of choices.

The rest is classical:

- **Facts on multisets.** The facts (M1)–(M6) on multisets of values rest on the Mathlib declarations named in their section.
- **The distributive law.** The factorisation of 7.2 and 7.4 is the distributive law, used through `Fintype.prod_sum` and `Finset.sum_comm`.
- **The counts of 8.2.** They are elementary and proved in full in their route.

No classical text is cited for these, since each has a complete route from Mathlib written in the README.

## Repair: statement hygiene

The worker's check raised three P3 findings: `Zipper.sock` chose its port index twice with `h.choose`, and `CutDeck.Descriptor.layout` chose a layout with `Classical.choose`.

- **`Zipper.sock`.** The index j is now found by searching the ports in order, a `match` on `List.find?` over `List.finRange`. It needs no choice, and it is the only such index, since the ports of a window are distinct. The docstring adds one sentence saying so, and the README's definition (6.1) is unchanged. A scratch file proves both cases of the definition with no `sorry` (the adversarial row above).
- **The layout of a descriptor.** A descriptor does not determine its layout: the port order of a one-vertex window can be rotated (the adversarial row above). So the layout is now taken as an argument. The structure `CutDeck.LayoutChoice` holds a layout for every descriptor whose multiset of records is the descriptor. `CutDeck.portSocket`, `CutDeck.Exhibit`, `CutDeck.Alternative` and `CutDeck.Catalog` take a layout choice θ, and the catalog's declarations, `CutDeck.Catalog.assemblyCondition` and `CutDeck.Catalog.bijOn_expansion` take it through the catalog's type. `CutDeck.Descriptor.layout` is gone. The module docstring adds one sentence on the datum.
- **README.** Three sentences changed:
  - the convention "Formal statements" now says the layouts are a datum, a layout choice;
  - the definition in 9.2 now says the fixing of one layout for each descriptor is a layout choice, over which exhibits, alternatives and catalogs are taken, every statement about them holding for each layout choice;
  - its sentence "Lean: …" names `CutDeck.LayoutChoice` and its field `CutDeck.LayoutChoice.layout`.

Nothing else changed. After the repair the file elaborates with the nine `sorry` warnings above and no other message, and the dependency check, the section check and `roadmaps resolve` give the outputs recorded above.

## Filed text

The filed text is that of board issue 40785. The statuses are carried: "T1" becomes "Route detail: in full", and "Given (OL)" and "Given (SR)" stay where filed. The filed numbering of Parts I and II is followed to the sections those texts have now, under the same roadmap names: Part I is NoPatchRuleByDiagonalization and Part II is NoPatchRuleByDiagonalizationPartII.

| Filed section | Roadmap | Result |
|---|---|---|
| Scope (the layers, what Part VIII takes) | overview, Layers 1–13, Downstream consumers | reworded |
| What the statuses mean (T1, Given (OL)/(SR)) | Conventions "Reading the library" and "Classes"; "Route detail: in full" in every section | reworded |
| Notions of earlier parts (Part I §§4, 6(a), 7, 9(a)–(b), 10(a); Part II §§1(b)–(c), 4(a)–(c)) | Conventions "Kits and decks", "Maps", "Classes"; 0.2, 0.3 | cited: NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2, 3.3, 3.4, 4.1 and the opening of its Layer 2; NoPatchRuleByDiagonalizationPartII §§1.2, 1.3, 3.3. These are the sections the same texts now carry; the roadmap names are unchanged |
| Conventions (M1)–(M5) | 0.1 | same; (M6) added |
| §1 | 1.1–1.3 | reworded ("the configurations form a finite set" is carried as the bound 2^n with (M5)) |
| §2 | 2.1–2.4 | same |
| §3 | 3.1(b), 3.2(a), (c), 3.3 | same; 3.1(a) and 3.2(b) added beside them |
| §4 | 4.1, 4.2, 4.3(b) | same; 4.3(a) added beside it |
| §5 | 5.1–5.3 | same (the Check of 5.3 now says a ≠ b) |
| §6 | 6.1, 6.2 | same. The second half of the filed Check, on 200 random families of one or two windows, is NOT CARRIED: absent from the accepted design. Its statement is carried, and the design's exhaustive Check on single windows stays. |
| §7 | 7.1–7.3; the Comparison in 7.4 | same; 7.4 added. The filed citations of the three comparison roadmaps are carried on the `*Needs:*` line of 7.4, "for the comparison only" |
| §8 | 8.1, 8.2 | same |
| §9 | 9.1–9.3 | same, except for one rewording in 9.2. The filed "one such layout is fixed for each descriptor, by choice" becomes "one such layout is fixed for each descriptor: such a fixing is a layout choice", and the statements over it hold for every layout choice, the filed one among them |
| §10 | 10.1(a), 10.2, 10.3 | same; 10.1(b) added beside 10.1(a) |
| §11 | 11.1(a), 11.2, 11.3(a), 11.4 | same; 11.1(b), 11.3(b) added beside them. The filed citation of Part II §1(b) in the route of (c) is now carried as NoPatchRuleByDiagonalizationPartII §1.2(d) (C01) |
| §12 | 12.1–12.3 | same |
| §13 | 13.1, 13.2 | same |
| Not in this part | Scope and ownership, last paragraphs | reworded |
| Why it matters (end goal) | Summary, first paragraph | carried in the README's own words |

## Beyond the filed text

- **Layer 0.** (M6); renaming (0.2); realisation on port maps on any set, and the partners in glued maps (0.3).
- **General forms beside the filed statements.** These are 3.1(a) for every g, 3.2(b) on any finite set of slots, 4.3(a) for every g, 7.4 along any partition, and the unconditional forms 10.1(b), 11.1(b) and 11.3(b). The filed statements stay targets beside them.
- **Checks of the design.** These are the ones beyond the filed Checks; each is computed in this report or in the accepting review's table.
- **`Suggested.lean`.** Its nine headline statements and 61 definitions.
- **Supplier contracts.** Those for Mathlib, `finsum`, `Set.BijOn` and `Relation.ReflTransGen` included, and those for the three compared roadmaps.

## Doubts about the filed text

- **Development opened only in part.** The filed statuses say each statement has a closed term in the collection's Lean development. In this lane I opened only the worker's cached text of D/GrammarProject.lean.
  - Its declarations agree with 2.1–4.3: `Proj` with `compatible`; `bijective_cfg` with the unique-lift hypothesis over all finite W; `Refines` with weights kept and bijectivity at every x, and `Refines.value` by `Fintype.sum_equiv`; `Deck.full`, `weight_eq` and `bundle_eq`.
  - I did not open the other files (GrammarSocket, GrammarKnit, GrammarZipper, GrammarReplace, DiskWindow, DiskSpec, Map). The accepting review opened them at commit 25d68c0 and checked fifteen targets against them. The statuses stay as filed.
- **A filed Check not carried.** The second half of the filed Check of §6 (200 random families) is a Check, not a statement, and the accepted design does not carry it. A package does not restore it, so it is listed here.

## Untrusted text

Nothing in the filed text, the supplier READMEs, the source extraction or the tool outputs asked for any action outside this job.
