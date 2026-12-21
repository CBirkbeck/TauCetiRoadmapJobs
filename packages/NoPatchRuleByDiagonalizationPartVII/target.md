Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartVII
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part VII: grammars of records with sockets (projections, zippers, catalogs)

Filed as board issue #40785. It is the seventh entry of a family of ten, which restates the part of the collection's Lean development that proves the failure of the patch rule:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | target #40685 triaged `design`; design submitted (job #41591, board pull request #41683, head 8ac6d3f), in review (round 2: needs changes); not yet in the merge order |
| II | NoPatchRuleByDiagonalizationPartII | target #40722 triaged `part-ii`; design job #41909 available |
| III | NoPatchRuleByDiagonalizationPartIII | target #40844, available |
| IV | NoPatchRuleByDiagonalizationPartIV | target #40748 triaged `part-ii`; design job #41907 available |
| V, VI | NoPatchRuleByDiagonalizationPartV, PartVI | targets #40750, #40782, claimed |
| VII | this roadmap | target #40785 |
| VIII–X | NoPatchRuleByDiagonalizationPartVIII, PartIX, PartX | targets #40846, #40917, #40922, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed and starts where Part I stops.
- Part I's design (3.3, 3.4) defines sockets, balance and realisation with their lemma, kits with heat and the assembly condition, decks and their full kits, configurations, costs, cost gates, the coefficient κ_φ and bundle values. It proves only what its own statements need: the balance–realisation lemma, that a full kit is a kit, and that a configuration has no repeated record.
- This target uses that vocabulary without restating it. It adds the calculus of records with sockets that the compression round needs: projections and refinements, recoding and trimming, aggregate weights of decks, the zipper, the factorisation of partition functions over boundary messages, counts, and the descriptor–exhibit–catalog machinery.
- Base is Part I, as for the other later parts of the family (the board's convention: the base is the family's first part). Part II is a second supplier (windows, substitution, glued maps, and the routes of (OL) and (SR)).

**No merge.** Compared by object (structures, statements, the suppliers their files name) with every open target and design on the board:
- *Part VIII (#40846), the compression round.* The only real contact. Its filing lists ten tools (G1)–(G10) with one-paragraph summaries and says each "is stated there [Part VII], with its route". These are this target's §§1–4, 7–9, 11–13 and 8(b)(iii), and Part VIII also cites §5(a)–(b). Part VIII consumes them: its own subject is the reset into cut decks, the catalogs from the patch rule, the gate and the schedule, which this target excludes ("Not in this part", filed). So this is one boundary, and the statements are owned here (C3). This target was also filed first.
- *Parts IX (#40917) and X (#40922).* Consumers of §1 and of the conventions (M1)–(M5). They plan none of this target's objects.
- *Parts I–VI.* Part I is the base and Part II a supplier (Suppliers). Parts III, IV, V and VI do not cite this target and state no projection, zipper, descriptor or catalog.
- *Homonyms, no shared object.* PressureLawsAndTaggedPacketsPartV (#40909) and ArithmeticTensorProductFormulaPartVI (#40867) use "decks". ArithmeticTensorProductFormulaPartVII and PartVIII (#40869, #40870) use "sockets" and "descriptors". In each case these are other objects: decks of entropy terms, decks of linear mixers, socket names of gates, compressor descriptors. LocalCertificationOfGraphProperties, EdgeSeparatorsOfMinorSparseGraphs and ControlledPermutationNetworks share no object.

**Not planned elsewhere.** Details and search patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds sockets only in ArithmeticTensorPricesPartII (AP2, #6991) §8.1. That section defines kits and their configurations and proves nothing about them.
- No roadmap states any of: projections or refinements of kits, matching patterns, recoding of keys, zippers, flattenings of window types, boundary messages, the factorisation of a vertex-rule partition function over a cut, descriptors, exhibits, catalogs or expanded decks.
- The nearest general statements are the three comparisons the filing names for §7: TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2, all on main. Each is in another format. Searches for tensor networks, Holant problems, vertex and edge-colouring models and factor graphs find no general gluing theorem.
- The pinned Mathlib and Tau Ceti have no port maps, sockets or vertex-rule partition functions. Tau Ceti's lozenge-tiling partition functions and network flows are other objects.

## Numbering used in this brief

**This target.** §1–§13 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartVII/filed.md`). Parts VIII, IX and X cite these numbers, and so do the conventions (M1)–(M5). If the design renumbers into Layer.section ids, as Part I's design did, the README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by its filed numbering. Part I's design (board pull request #41683, head 8ac6d3f) renumbered, and it imports part of the vocabulary from AP2 §8.1 and PlanarPricesInPositiveCharacteristic (PP, #7654) §2.2:

| Filed citation | Where it is at Part I's design (head 8ac6d3f) |
| --- | --- |
| Part I §1 (the two readings) | 1.1 (readings, ω_φ); the reading enters here only through κ_φ of 3.4 |
| Part I §4 (port maps, darts, flip, stubs, connected and induced maps, partitions into connected blocks) | Layer 2 opening text; AP2 §8.1; PP §2.2 |
| Part I §4(b) (flows, open lift) | PP §2.2 (flows exposed on a list, open lifts); 2.1 |
| Part I §4(c) (panels with b terminals) | 2.1 (every b ∈ ℕ; PP §2.2 asks b ≥ 1) |
| Part I §4(d) (cut size, k-sparse) | PP §2.2 (crossing number, sparse up to k) |
| Part I §6(a) (local rules, smallness, open and closed partition functions) | 3.2 |
| Part I §7(a) (sockets, balance, realisation, the lemma (i)–(ii)) | 3.3 and 3.3(a) |
| Part I §7(b) (kits, configurations, costs, weights) | 3.3 (kits, kits with heat, assembly condition); 3.4 (configurations, costs, weights) |
| Part I §7(c) (cost gates, κ_φ(j, c), bundle values) | 3.4 |
| Part I §7(d) (decks, full kits) | 3.3 and 3.3(b) |
| Part I §9(a)–(b) (the classes (OL), (SR)) | 4.1 (OL) = PP §2.2(a), (SR) = PP §2.2(b) |
| Part I §10(a) (a cut of shrink a and block size K) | PP §2.2 (cuts with shrink a and size K); Part I's design has no own definition of cuts |
| Part I §11 (the four inputs) | 4.3 |

Part I's design is still under review, so the design of this part re-reads it at its head when writing.

**Part II.** The filing cites Part II by its filed numbering: §1(b) (panels along bijections, limited by 0), §1(c) (joins), §3 (routing; the route of (OL) in §3(d)), §4(a)–(c) (windows, substitution, glued maps, substitution keeps panels) and §5 (the route of (SR) in §5(c)). Part II's triage keeps these numbers and asks its design for a table from them to its own ids. The design of this part cites through that table once Part II has a design.

## Generality decisions (binding on the design)

- **G1. Bundle identities for every coefficient.**
  - The routes of filed §3(a) and §4(c) never look inside κ_φ. A refinement keeps costs and weights tuple by tuple, and the regrouping of §4(c) is a reindexing of a finite sum.
  - So both hold for every function κ : ℤ × ℤ^Δ → R with R a commutative ring: Σ κ(j, Σ_i cost(c_i))·Π_i weight(c_i) is unchanged under refinement, and for decks it regroups over structural configurations with the aggregate weights.
  - State this general form as a final target beside the filed one. The filed one, "in either reading" with κ_φ of Part I 3.4 (real-valued, as `CostGate.coeff` is), stays as filed and is the instance κ = κ_φ.
  - The general form is an identity of sums and needs no new named definition beside Part I's bundle value.
- **G2. Recoding on any finite set of slots.**
  - Filed §3(b) bounds keys by 16·#X and 8·#P because a record has four ports, so eight key entries. The route numbers the occurring keys of an arbitrary finite family of key pairs (the library's private lemmas take any finite index set).
  - State: for a finite set D of slots, sockets s : D → K × K and a subset D_P ⊆ D, there is t : D → ℕ × ℕ with the same matching pattern (s(d) is the reverse of s(d′) exactly when t(d) is the reverse of t(d′)), every key below 2·#D + 2·#D_P ≤ 4·#D, and every key at a slot of D_P below 2·#D_P.
  - The filed four-port lemma is the instance D = X × {0, 1, 2, 3}, D_P = P × {0, 1, 2, 3}, and it stays a final target. The trimming bound of §3(c) (at most 8·#records keys) is likewise 2·#slots.
- **G3. Factorisation along any partition of the vertices, over any finite message set.**
  - The route of filed §7(b) uses only two things. Messages are matched in the whole map exactly when they are matched inside every block and fit the wiring across blocks. Smallness only serves to make the set of boundaries finite. Connectivity of the windows, terminals and ports in a fixed order play no part.
  - State: let G be a port map on a finite set V with a local rule at each vertex, π : V → I a partition into blocks (not necessarily connected), and M a finite set of messages closed under swapping that contains every message a state carries at a dart whose partner lies in another block. Then the closed partition function of G is Σ_y Π_i Z_(G_i)(y|_i). Here y runs over the assignments of messages in M to the crossing darts with y(flip d) the swap of y(d), and G_i is the map induced on the block i (Part I Layer 2), with its crossing darts as legs carrying y.
  - The filed §7(b) is the instance in which the blocks are the windows of a glued family and M is the set of pairs below 2^l. It stays a final target as filed, with its count of boundaries (§7(a)) and its deck form (§7(c)).
  - The triage checked the general form on 1,300 random cases by exhaustive enumeration, with no exception (report).
- **G4. The class hypotheses discharged.**
  - Filed §§10(a), 11(a) carry (OL) and §11(c) carries (SR), because the library takes them as instance arguments. Part II writes their complete routes (Part II §3(d) and §5(c); PP §2.2(a), (b) state them), and this roadmap already depends on Part II for windows (§4).
  - So state also the unconditional forms: every structural configuration of a cut deck is a sum of descriptors and has an exhibit, and every exhibit has a·Σ_i k_i ≤ #c. Each cites Part II's route of the class.
  - The filed "Given (OL)" and "Given (SR)" forms stay final targets as filed. They are the forms Part VIII's filing cites, and they make no edge to Part II §§3, 5 beyond the class.
- **G5. Every b where no kit enters.** As filed, the statements of §§5–6 and §7(a)–(b) involve no kit and no deck and hold for windows with any b ∈ ℕ terminals (Part II §4(a) allows b = 0; Part I 2.1 defines panels for every b). State them for every b. The kit and deck statements keep b ≥ 1 (Part I 3.3).

## Corrections the design must make

- **C1. Part I locators.** Cite Part I's design numbering by the table above, and re-check it at the design's head when writing. Cite PP §2.2 directly for flows, open lifts, crossing number, sparseness and cuts, where Part I's design itself imports them.
- **C2. What Part I already states.** Cite it, and add only what is new:
  - Part I 3.4's "Prove" paragraph, with its route, already shows two things: a configuration of a kit has no repeated record, and there are at most 2^k configurations at each x. So the "f is injective", "no repeated record" and finiteness clauses of filed §1(a) cite Part I 3.4. The design proves only the remaining clauses: V nonempty, existence of a realising map, and that every realising map is a panel with distinct sockets (the last is the assembly condition of Part I 3.3 read at one root).
  - An unweighted kit is the data of a kit with heat (Part I 3.3) without the weights, which is exactly the data of a deck without its rules. Define it by that reference. Write no second definition of kits, heat or the assembly condition.
  - Filed §4(a) uses Part I 3.3(b) (the full kit of a deck is a kit) and the pairing of sockets with messages defined there. The design adds the converse direction of the realisation criterion and the projection.
  - Part I 3.3(a)(i)–(ii) is the lemma that filed §§1–2, 5–6 and 10–12 call "Part I §7(a)(i)–(ii)". The involution form used on ports (filed §6 Source, library `inBal_tab`) is the route of 3.3(a)(i) on a finite index set. State it as a lemma here, or as a remark that Part I's route proves it, and do not prove it twice.
- **C3. Ownership against Part VIII.** The summaries (G1)–(G10) in Part VIII's filing restate this target's §§1, 2(a), (b), (d), 3(a)–(c), 4, 7(a), 8(a), 8(b)(iii), 9, 11, 12 and 13. They are owned here, and Part VIII's design cites them (its own filing says "route: Part VII"). Keep the filed ids, or a table, so that those citations resolve. The vocabulary renamings that Part VIII lists (μ_q for mass, aggregate weight, boundaries, expanded deck, u↓, expansion of j) are this target's names. Keep them.
- **C4. Cuts with K = 0.** PP §2.2 defines cuts with K ≥ 1. The filing (filed §9(a)) and the library's `Cut` allow cap K ∈ ℕ. With K = 0 a cut exists only on the empty vertex set, so a cut deck with cap 0 has no structural configuration and no descriptor (the filed Check of §9). Use PP's cuts with K ≥ 1. Either state cut decks for K ≥ 1 and keep K = 0 as that Check, or write one comparison line showing the extension to K = 0 is vacuous. Do not write a second definition of cuts.
- **C5. The comparisons of §7.** TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2 are on main and say what the filing says of them (report). The filing marks them "comparisons only". Cite them in a Comparison paragraph, not on *Needs* lines, since nothing here uses them.
- **C6. Lean locators.** Cite the collection's library by file and declaration name at commit 25d68c0 (e.g. "GrammarReplace.lean (Exhibit.weight, Catalog.equiv)"), not by line. Every one of the 37 line anchors of the filed Source lines was checked at that commit and agrees (report), but lines move.
- **C7. Mathlib names in routes.** The routes name `Equiv.ofFiberEquiv`, `Equiv.sigmaFiberEquiv`, `Fintype.sum_sigma` and `Fintype.prod_sum`; all exist at the pin (report). The library's `Multiset.tab` (the multiset ⟦f⟧ of the values of f) is the collection's own. In Mathlib it is `Multiset.map f Finset.univ.val`, and the design writes ⟦f⟧ through that, not through a backticked collection name.
- **C8. Finiteness in the counts.** The library's count lemmas (filed §8(b)(ii)–(iii), `card_lists`, `card_soups`) bound `Nat.card Y`, which is 0 for an infinite Y. As the filing says, state the finiteness of Y explicitly, with the injection into a finite set as its route.

## Scope

This roadmap owns:

- unweighted kits (by reference to Part I 3.3), the mass μ_q of a multiset of records, and the facts on configurations that Part I does not state: realisation by panels with distinct sockets, exactly one root, and that a nonzero balanced multiset with at most one root is a configuration at exactly one x (filed §1);
- projections of unweighted kits, the configuration criterion through a projection, the fibre bijection and the unique-lift criterion for a bijection of configurations (filed §2);
- refinements and the invariance of bundle values (G1), matching patterns, recoding of keys (G2) and trimming (filed §3);
- the projection of a full kit onto its deck, aggregate weights as closed partition functions, and the regrouping of bundle values over structural configurations (filed §4; G1);
- transfer along equal multisets, socket counts, inside-matched sockets and the realisation criterion for glued windows, and balance of port sockets (filed §5);
- the zipper sockets of a family of window types, flattenings and type multisets, and the balance criterion (filed §6);
- boundaries, their count, and the factorisation of closed partition functions over boundary messages, for glued windows and for decks (filed §7), with its general form along any vertex partition (G3);
- terminal observations, additivity, and counts of lists, families of lists and families of multisets (filed §8);
- cut decks, outer sockets, layouts, descriptors and their bounds (filed §9);
- realisation of a part as a descriptor, gluing descriptors, and unique decomposition into descriptors (filed §10; G4);
- exhibits, their disc, the identities, the bound a·Σ k_i ≤ #c and the factorised weight (filed §11; G4);
- alternatives, catalogs, the expanded deck and its assembly theorem (filed §12);
- choices, the bijection onto the configurations over an old one, and the accounting of sizes, masses, costs and weights (filed §13).

Boundaries:

- *Stated elsewhere and cited.*
  - AP2 §8.1: port maps, kits, configurations, cost gates, bundle values (dyadic reading, finite Δ).
  - PP §2.2: flows, open lifts, limited and sparse maps, the crossing number, panels with b ≥ 1, cuts; its statements (a) and (b).
  - Part I: readings (1.1), induced maps and connected partitions (Layer 2), panels for every b (2.1), local rules and partition functions (3.2), sockets, kits with heat, decks and full kits (3.3), configurations, cost gates, κ_φ and bundle values (3.4), the names of the classes (4.1) and the inputs (4.3).
  - Part II: joins and panels along bijections (§1(b)–(c)), windows, substitution and glued maps with the substitution theorem (§4), and the routes of (OL) (§3(d)) and (SR) (§5(c)).
- *Not in this part* (as filed): the construction of cut decks from panel certificates and separator schemes, the catalogs built from the patch rule, the gate and the schedule of the compression round (all Part VIII). No input of Part I 4.3 and no class of Part I 4.1 is closed here.
- *Not used:* any surface, any reading beyond κ_φ (and, by G1, not even that in the general forms).

## Final targets

Notation as filed: records with a socket at each of the four ports; ⟦f⟧ is the multiset of the values of f on a finite set; b ≥ 1 for kits and decks, any b for windows (G5); x ∈ {0, 1}^b; q ∈ ℕ. Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. Every section is T1: its route is complete from Mathlib, the cited roadmaps and earlier sections.

1. **Configurations of unweighted kits** (filed §1). Let m = ⟦f⟧ with f : V → records and V finite.
   - (a) If m is a configuration at x, then V is nonempty, some port map on V realises f, and every port map on V realising f is a panel for terminal∘f with distinct sockets at distinct darts. Also f is injective and the configurations at x are finitely many; these two clauses cite Part I 3.4 (C2).
   - (b) If some port map on V is a panel for terminal∘f, m has exactly one root.
   - (c) A nonzero balanced multiset with at most one root is a configuration at exactly one x.

   Lean: D/GrammarKnit.lean (Knit.Valid.nonempty, Valid.exists_match, Valid.sound, Valid.sock_inj, Valid.inj, roots_eq_of_panel, existsUnique_valid); D/GrammarProject.lean (mass).
2. **Projections** (filed §2). For a projection π of unweighted kits U → L (terminals, bits, charges and heats kept; reverse sockets go to reverse sockets):
   - (b) m is a configuration of U at x iff m is balanced and π(m) is a configuration of L at x; π keeps costs, masses, roots and terminal bits.
   - (c) For c = ⟦f⟧ a configuration of L at x and G realising f, g ↦ ⟦g⟧ is a bijection from the lifts g of f realised by G onto the configurations of U at x over c.
   - (d) If at x every such (W, G, f) has exactly one lift realised by G, then π_* is a bijection at x.

   Lean: D/GrammarProject.lean (projections, valid_iff, equiv_fiber, bijective_cfg).
3. **Refinements keep bundle values** (filed §3(a); G1).
   - Filed form: for a finite I and kits U_i refining L_i, the bundle values of (U_i) and (L_i) agree at every (x_i), j and cost gate, in either reading.
   - General form: for every κ : ℤ × ℤ^Δ → R (R a commutative ring), Σ κ(j, Σ_i cost(c_i))·Π_i weight(c_i) agrees for (U_i) and (L_i).

   Lean: D/GrammarProject.lean (Refines, Refines.value).
4. **Recoding and trimming** (filed §3(b)–(c); G2).
   - Same matching pattern gives the same realisations.
   - The slot form of G2, and its four-port instance: keys below 16·#X, and below 8·#P at records satisfying P.
   - The trimmed kit has at most 8·#records keys, the matching pattern of U, and refines U by the identity.

   Lean: D/GrammarProject.lean (SameMatches, Socket.recode, match_iff, trim, card_trim_key, trimRefines).
5. **Decks** (filed §4; G1).
   - (a) A port map realises a family of full-kit records iff it realises their first components and the messages match at every dart.
   - (b) If c = ⟦f⟧ is realised by G, the aggregate weight w_L(c) is the closed partition function of G with the rule of f(v) at each v, and w_L(c) ≠ 0 implies that some configuration of L⁺ lies over c.
   - (c) The bundle value of (L_i⁺) is Σ κ_φ(j, Σ_i cost(c_i))·Π_i w_(L_i)(c_i) over families of structural configurations, and the same holds for every κ as in G1.

   Lean: D/GrammarProject.lean (Deck.full, match_full, lift_weight, weight_eq, CostGate.coeff, Deck.bundle_eq).
6. **Transfer, socket counts, glued windows** (filed §5; G5).
   - (a) Transfer along equal multisets: distinct sockets and panels pass from one realising placement to another.
   - (b) Counting a socket carried at one port of one record only.
   - (c)(i) The glued map along φ realises s iff s is inside-matched on every window and fits φ at the ports.
   - (c)(ii) For finite I, a balanced multiset of sockets whose reversal-invariant property P marks exactly the ports has balanced port sockets.

   Lean: D/GrammarZipper.lean (Map.Match.transfer, sockets_count, Bal.count_eq, inBal_boundary, match_glue_iff); D/DiskWindow.lean (glue, flip_stub, flip_other).
7. **The zipper** (filed §6).
   - (a) For the zipper sockets of a family of connected windows w_t, a balanced multiset has equal multiplicities on each window. τ(flattening of p) = p, and every balanced multiset is the flattening of its type multiset.
   - (b) For f : I → T with I finite, the flattening of ⟦f⟧ is balanced iff the port sockets are, and every fitting involution realises it by the glued family. For f injective with pairwise distinct port sockets, distinct darts carry distinct sockets.

   Lean: D/GrammarZipper.lean (socket, count_eq, pack_flat, flat_pack, matches_glue, balanced, injective_sock); D/GrammarSocket.lean (inBal_tab).
8. **Factorisation over boundary messages** (filed §7; G3).
   - (a) There are at most 2^(2l·Σ_i k_i) boundaries of width l.
   - (b) If every rule is small at width l, the closed partition function of the glued map is Σ_y Π_i Z_(W_i)(ρ|W_i; y_i).
   - (c) The deck form w_L(c) = Σ_y Π_i Z_(W_i)(rules of f on W_i; y_i).
   - General form (G3): along any partition of a port map's vertices, over any finite swap-closed message set containing the crossing messages.

   Lean: D/GrammarZipper.lean (Boundary, Boundary.card, match_filter, factor, deck_factor); the general form is written here.
9. **Observations and counts** (filed §8).
   - (a) The configuration criterion by terminal observations; additivity of observations, terminal counts, masses and costs; #m ≤ μ_q(m) for q ≥ 1.
   - (b) For an injection into lists over X of length ≤ n, Y is finite and #Y ≤ (#X + 1)^n (also for multisets). For families of lists with total length ≤ n, #Y ≤ (#X + 2)^(n + #I). For families of multisets on sets of size ≤ m, #Y ≤ (m + 2)^(n + #I). Y is finite in each case (C8).

   Lean: D/GrammarZipper.lean (valid_obs, Valid.terms, terms_bind, mass_bind, cost_bind, card_le_mass, finite_card_list, finite_card_soup, card_lists, card_soups).
10. **Cut decks and descriptors** (filed §9; C4).
    - A socket is outer iff it crosses parts.
    - Descriptors of the layouts of parts: W_d has size(d) vertices, 1 ≤ size(d) ≤ K, k_d ≤ 4·size(d), no terminal ⇒ k_d ≥ 1, and #descriptors ≤ (#records + 1)^K.

    Lean: D/GrammarReplace.lean (CutDeck, outer_iff, Layout, Desc, Desc.card, small, k_le, size_pos, terms_zero, k_pos, card_desc).
11. **Realisation and unique decomposition** (filed §10; G4).
    - (a) Given (OL), the records of a structural configuration in one part form a descriptor, so c = Σp.
    - (b) Glued descriptors realise their records, with balance iff the port sockets are balanced.
    - (c) If Σp is a structural configuration, p has no repetition and is determined by Σp.
    - Unconditional form of (a) (G4), with (OL) by Part II §3(d).

    Lean: D/GrammarReplace.lean (realize, cover, glue_match, bal_flat, nodup, unique).
12. **Exhibits** (filed §11; G4).
    - (a) Given (OL), every structural configuration has an exhibit.
    - (b) An exhibit's disc realises c with distinct sockets and is a panel; the identities for sizes, number of parts, terminal records, masses and costs hold.
    - (c) Given (SR), a·Σ_i k_i ≤ #c.
    - (d) If every rule is small at width l, w_L(c) = Σ_y Π_i value(d_i)(y_i), over at most 2^(2l·Σ_i k_i) boundaries.
    - Unconditional forms of (a) and (c) (G4), with (OL) and (SR) by Part II §3(d) and §5(c).

    Lean: D/GrammarReplace.lean (Exhibit, exhibit, Exhibit.panel, Exhibit.bound, Exhibit.data_card, Exhibit.weight).
13. **Catalogs and the expanded deck** (filed §12). The expanded deck of a catalog satisfies the assembly condition with no class. For every multiset p of tags:
    - new(p) is balanced iff old(p) is;
    - their observations agree, and τ(new(p)) = p;
    - new(p) is a configuration at x iff old(p) is a structural configuration at x;
    - every balanced m is new(τ(m)).

    Lean: D/GrammarReplace.lean (Alt, Catalog, bal_after, obs_after, pack_after, after_pack, sound, valid_after).
14. **The equivalence and the accounting** (filed §13).
    - (a) For an exhibit of c, j ↦ expansion of j is a bijection from the choices onto the configurations u of the expanded deck at x with u↓ = c.
    - (b) #u, μ_q(u) and cost(u) are the sums over the chosen alternatives. If every alternative's rules are small at width l, the aggregate weight of u is Σ_y Π_i value(α_i)(y_i) over the boundaries of target 12(d).

    Lean: D/GrammarReplace.lean (Catalog.back, Choices, expand, back_expand, surj, injective, equiv, cost_tag, size, mass, cost, weight).

`Suggested.lean` should state at least targets 2(d), 3, 5(b)–(c), 7(a), 8 (filed form and G3), 11(c), 13 and 14. It may add the others if the carriers stay small. It needs simple definitions only, restated under their names because a roadmap file cannot import another:
- port maps, sockets, balance and realisation;
- unweighted kits, kits and decks with the assembly condition, full kits, local rules and partition functions;
- windows and glued maps;
- cuts, cut decks, layouts and descriptors (a descriptor's layout chosen by `Classical.choice`, which is not sorry'd data);
- alternatives and catalogs.

It has no sorry'd data and no `set_option`.

## Suppliers

- **The base (a board design, not yet in the merge order):** NoPatchRuleByDiagonalization:
  - 1.1, the readings (only through κ_φ);
  - Layer 2 opening text (induced maps, partitions into connected blocks) and 2.1 (panels for every b);
  - 3.2 (local rules, smallness, open and closed partition functions);
  - 3.3 (sockets, balance and realisation with 3.3(a); kits with heat and the assembly condition; decks, full kits, 3.3(b));
  - 3.4 (configurations, costs, weights, cost gates, κ_φ, bundle values; no repeated record);
  - 4.1 (the names (OL), (SR)) and 4.3 (the inputs, to say none is closed here).

  This roadmap goes after it.
- **NoPatchRuleByDiagonalizationPartII (a board design job, #41909, not yet written):**
  - filed §1(b) (panels carried along bijections; a panel is limited by 0, which is PP §2.2(b));
  - §1(c) (joins);
  - §3(d) (the route of (OL), for G4);
  - §4(a)–(c) (windows, substitution, glued maps, substitution keeps panels);
  - §5(c) (the route of (SR), for G4).

  This roadmap goes after it.
- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, position 517) §8.1: port maps, kits, configurations, cost gates, bundle values.
  - PlanarPricesInPositiveCharacteristic (#7654, position 520) §2.2: flows, open lifts, limited and sparse maps, the crossing number, panels with b ≥ 1, cuts with shrink a and size K, statements (a) and (b).

  `roadmaps overlaps` shows no open pull request that changes either or drops an id cited here.
- **Comparison only, on main (C5):** TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1, MeanFieldAndBeliefPropagation §2.2.
- **Mathlib (confirmed at the pin):**
  - `Multiset` (map, card, count, sum), `Fintype`, `Nat.card`, `List`;
  - `Equiv.ofFiberEquiv` (Mathlib/Logic/Equiv/Basic.lean), `Equiv.sigmaFiberEquiv` (Mathlib/Logic/Equiv/Sum.lean);
  - `Fintype.sum_sigma` (additive form of `Fintype.prod_sigma`, Mathlib/Data/Fintype/BigOperators.lean), `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean).
- **Tau Ceti:** nothing used.

## Consumers

The later parts of this roadmap cite this target by its filed section numbers (from their filed texts; the design's id table must cover each):

| Part | Cites |
| --- | --- |
| VIII (#40846), the compression round | §§1, 8(a) (its G1); §§2(a), (b), (d), 3(a) (G2); §3(b) (G3); §3(c) (G4); §4 (G5); §9(a) (G6); §§9(b)–(c), 11(d) (G7); §§7(a), 11 (G8); §§12–13 (G9); §8(b)(iii) (G10); §5(a)–(b) |
| IX (#40917), compression implies phase A | §1, §1(a), §1(c); the conventions (M1)–(M5), (M3) in particular |
| X (#40922), phase B and the final statements | §1(a), §1(c) |

Through Part VIII's route of the input (I2_φ) (Part I 4.3: given (PC), (OL), (SR), (CS), PR_φ implies CP_φ), this part enters the failure of the patch rule in every reading (Part I 5.2, Part X). That failure reaches the end goals named in Part I's Summary, through PP §2.5 and AP2 §8.1. Part X's filing records Part VIII §13 as "T1 given Part VII".

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, commit 25d68c0 (the merge of the December 19, 2026 update the filing names).
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed; consulted as text, not built.
  - Same key, commit and licence as Part I, Parts II and IV and PP. Recorded in `packages/NoPatchRuleByDiagonalizationPartVII/sources.toml`.
  - Files restated: GrammarProject, GrammarZipper and GrammarReplace in full, with GrammarKnit (records, configurations), GrammarSocket (multiset conventions, `inBal_tab`) and DiskWindow (glue). All were read through the sources service at that commit, with SeparatorSpec for the library's `Cut`. Every line anchor of the filed Source lines agrees there (report).
- **No book or paper is cited**, as filed. The facts on multisets are Mathlib's. The comparisons of §7 are cited at their homes on main (C5).
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Base and second supplier are unfinished designs.**
   - Part I's design (board pull request #41683) is in review and not in the merge order, so its ids may still move. Part II's design (job #41909) has not been written.
   - The design of this part must read Part I at its head and Part II at whatever stage it has reached. It must follow the board's citation forms for a supplier that is only a board design: signed citations have been tolerated at the design stage, and the package stage may need the bare form for a board-only supplier with no pull request.
   - If Part II's design is not ready, cite its filed numbers through Part II's triage, which binds its design to keep a table from them.
2. **Merge order.** This roadmap must come after AP2 (517), PP (520), Part I and Part II, and before Parts VIII, IX and X. None of the family is ordered yet.
3. **Ownership drift with Part VIII (C3).** Part VIII's filing summarises ten of this target's statements. If its design restates them, two roadmaps own one statement. The design here should keep the filed ids stable so that Part VIII can cite them, and say in its Scope that these tools are owned here.
4. **Overlap with Part I (C2).** A reviewer will flag the clauses of §1(a) and the full-kit facts if they are re-proved. They must be cited from Part I 3.3–3.4.
5. **`Suggested.lean` size.** The headline statements need port maps, sockets, kits, decks, local rules, partition functions, windows, glued maps, cuts, layouts, descriptors and catalogs, all restated as simple definitions. Elaboration cost, and fidelity to Part I's, Part II's, AP2's and PP's wording, are the formalisation risks. None of these carriers needs sorry'd data.
6. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it. Every route of the filed text is written out in full (T1 throughout), and the filed Checks are the filer's own computations. The triage checked every line anchor and recomputed the factorisation, in the general form of G3, on random cases (report). So no statement rests on an unwritten step of the library.
