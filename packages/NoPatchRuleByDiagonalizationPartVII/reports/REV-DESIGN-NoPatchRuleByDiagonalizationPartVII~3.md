<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42239#issuecomment-7952605617 -->
Review (claude) of be706bc

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, none shared; largest share OAI26lib, 42 of 43 Locator lines; contents compared with the files and section comments of OAI26lib: independent, the order being forced by the Needs lines except for the place of Layer 8, which is the filed numbering.

**Research link:** The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in compression for the diagonal no-patch argument. The README connects that argument through planar tensor prices to divisor classes and function-field BSD, and through its dyadic route to zeros, rank and Ш. This records the stated research chain, not independent certification of its end results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

1. **F01** (P2) Sections 0.2–0.4 state renaming, windows, glued maps and the substitution theorem, which NoPatchRuleByDiagonalizationPartII owns at the head of its open pull request and which the filed text cites there.

   Two roadmaps now own the same objects, so an implementer does not know which statement of "window", "glued map" and "substitutes" is the one to formalise, and the later parts cannot cite one owner. The design says itself why it states them (0.2, line 68, and Scope and ownership, line 1006): Part II was then only a design on the board and could not be cited. That reason no longer holds. NoPatchRuleByDiagonalizationPartII is an open roadmap pull request (7944, head 43e69c7) that adds the folder `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/`. Its README states, in §1.3 "Renaming and joining port maps" (about line 82), renaming along a bijection with flows, total areas, connectedness, disks, open lifts and panels carried over, and joins of any family of port maps along stubs with (a) components, (b) connectedness for nonempty pieces and (c) additivity of total areas for finite families; and in §3.3 "Windows and substitution in panels" (about line 310), windows with b terminals and k ports, the relation "substitutes", the glued map as the join along the ports, and (a) the substitution theorem for a finite family, with the same hypotheses as 0.4 here and the same locator (D/DiskWindow.lean, `Subs`, `glue`, `glue_subs`). Its Scope and ownership (about line 510) lists "renaming, and joins of port maps along stubs" and "windows and substitution in panels" as owned, and its Downstream consumers name this roadmap as a user of 1.2, 1.3 and Layer 3. Here, Scope and ownership (line 995) lists the same objects as owned by this roadmap. The filed text (board issue 40785, "Notions of earlier parts" and the Needs lines of §§5, 6, 7, 9, 10, 11, 12) cites them as Part II §1(b)–(c) and §4(a)–(c); the design recorded that citation as refused, which was true when it was written.

   I checked that the citation now holds mechanically: on a copy of the README whose Needs line of 0.4 also names `NoPatchRuleByDiagonalizationPartII §3.3`, the section check reads the citation against the head of that pull request and reports nothing, and the dependency check reports no problem, with the note that Part II must be inserted in the merge order before this roadmap. Part II cites this roadmap only as a consumer, so no cycle arises.

   The smallest change: replace the statements of 0.2, 0.3 and 0.4 by citations of NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3 (the filed Part II §1(b)–(c) and §4(a)–(c), followed to their present numbers), and keep in Layer 0 only what Part II does not state and this roadmap uses: the reading of realisation of sockets on a port map on any set (first bullet of 0.3), and the two facts of 0.3(a) on partners of darts that are not ports and on the stub (v, 0) of a terminal vertex, if the author wants them as statements (Part II has them inside the definition of the join and the route of its 3.3). The Needs lines that now read 0.2, 0.3 or 0.4 then cite the Part II sections, Part II joins the supplier contracts, the supplier list of the plan and the Summary's sentence on suppliers, and the plan's entry for windows and substitution is dropped. The two sentences saying that this roadmap "rests on NoPatchRuleByDiagonalization alone" (lines 68 and 1006) go with the change; they were already inexact, since 7.4, 10.1, 11.1 and 11.3 need PlanarPricesInPositiveCharacteristic §2.2. Tested on the instance: with 0.4 cited from Part II §3.3(a), the Check "The open lift is needed" (total area 0 with W, 2 with W′) still discriminates and can stay as a Check of the use in 12.3.

2. **F02** (P2) The citations of NoPatchRuleByDiagonalization on the Needs lines and in the Dependencies paragraphs have no section sign, and the section check reads none of them.

   The work is scheduled section by section from the Needs lines. A citation the tools do not read is a supplier edge nobody checks: if the base renumbers or drops a section, nothing reports it. All 35 citations of the base on the 28 Needs lines that have one are written `NoPatchRuleByDiagonalization 2.1`, `NoPatchRuleByDiagonalization 3.3` and so on (first at 0.2, line 72), and the Dependencies paragraphs repeat them in the same form; only PlanarPricesInPositiveCharacteristic §2.2 carries its sign.

   How I know. On a copy of the README I changed the Needs line of 0.2 to cite `NoPatchRuleByDiagonalization 2.99`, a section that does not exist: the section check reported no finding, and its summary named PlanarPricesInPositiveCharacteristic as the only roadmap read at an open head. On a second copy I wrote `NoPatchRuleByDiagonalization §2.1; NoPatchRuleByDiagonalization §3.99`: the check then read the base at the head of its open pull request (7807, head 665c444), accepted §2.1 and reported §3.99 as not in that README. So the signed form resolves today, and the bare form is not checked at all. The design chose the bare form when the base had no roadmap pull request and the signed form could not resolve; that has changed.

   The smallest change: write the sign on every such citation, on the Needs lines and in the Dependencies paragraphs (`NoPatchRuleByDiagonalization §2.1`; `NoPatchRuleByDiagonalization §§2.1 and 3.3` where one line cites several). I resolved all seven cited sections by hand at that head (table under Verified sound), so the signed lines will pass.

**Summary.** The finding of the previous round is repaired, and the mathematics of the fifteen sampled targets and of the headlines checks out against the formal source and by computation. Changes are still needed, for two reasons that come from the state of the suppliers and not from the mathematics: sections 0.2–0.4 state renaming, windows, glued maps and substitution in panels, which the roadmap NoPatchRuleByDiagonalizationPartII, now an open roadmap pull request, owns and which the filed text cites there (R01); and the 35 citations of NoPatchRuleByDiagonalization on the Needs lines carry no section sign, so the section check reads none of them, although the signed form now resolves (R02). There are two small corrections and one format note, none blocking.

## C01 — The Check of 12.3 holds only if the catalog gives alternatives to no descriptor other than {r}, and for cap K ≥ 2 the one-part deck has other descriptors.

The Check says that the expanded deck "has the n records ((d, j), v)" and that new(p) is a configuration exactly when p is a single tag. The cut deck of 9.1 is taken with any cap K ≥ 1. For K ≥ 2 the multiset {r, r} is a descriptor too: lay it out on two vertices with the ports 1 paired and every other dart a stub; both vertices carry the terminal 0 (a window need not carry a terminal once), the paired darts carry (1, 1) and (1, 1), which are reverses, no socket is outer, there is no port, and the window lifts openly along the empty list. A catalog that gave this descriptor an alternative would add records, and its single tag t has old({t}) = {r, r}, with two roots, so new({t}) is not a configuration. Add "and no alternative to any other descriptor" (or take K = 1) in the Check; the Checks of 13.1 and 13.2 that refer to it then need no change.

## C02 — The Conventions on the classes do not say where the routes of (OL) and (SR) are written, which the filed text does.

The filed text (board issue 40785, Scope paragraph) says of (OL) and (SR) that they are proved in Part II §3 and §5. The design cites PlanarPricesInPositiveCharacteristic §2.2(a) and (b) for the statements, which is right, and was silent on Part II because it could not be cited. Its README at the open head has these as §3.2 "The routing theorem and the class (OL)" and §4.3 "The class (SR)". One clause in the "Classes" item of the Conventions ("their routes are written in NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3") carries the filed sentence; it is prose, not a Needs item, since the unconditional forms need only the statements.

## N01 — 7.4 cites PlanarPricesInPositiveCharacteristic §2.2 for induced maps, which that section describes only inside its definition of a connected partition; the opening of NoPatchRuleByDiagonalization Layer 2 defines the induced map on a subset in a sentence of its own and would be the clearer pointer in the statement.

## Verified sound

**The previous finding.** F01 (the overview included the empty assembly and the empty multiset): repaired. The Summary now reads "finite sets of records whose nonempty assemblies with at most one root are panels with distinct sockets at distinct darts" (line 5), and the opening of Layer 1 reads "a nonzero balanced multiset with at most one root is a configuration at exactly one input" (line 140). Both agree with the assembly condition of NoPatchRuleByDiagonalization §3.3 ("at least one record, and at most one record at terminal 0 … distinct darts carry distinct sockets and G is a panel") and with 1.3. I looked for the pattern in the other overview sentences: "their configurations are the balanced multisets with one root" is true (one root gives a nonzero multiset, 1.3 gives an x); the zipper headline includes the empty sum correctly (empty multiset balanced, empty port sockets balanced); the Scope item of Layer 1 already has "nonzero". No other sentence drops the hypothesis.

**Sources: the seeded sample.** All files of OAI26lib were read in the worker's cache at commit 25d68c0. No locator is flagged unverified by the author.

| Target | Declarations opened (OAI26lib line N of the file's extraction) | Result |
|---|---|---|
| 0.4 | D/DiskWindow.lean: `Subs` 45–51, `Subs.exists_iff` 87, `Subs.unique` 93, `glue_subs` 189–222 | Old window lifts openly, new one is a disk, both without terminals, or equal; finite I; panel of the old glue gives panel of the new. Direction and hypotheses as stated. |
| 2.4 | D/GrammarProject.lean: `equiv_fiber` 97–101, `bijective_cfg` 127–131 | For every finite W, map G, f with ⟦f⟧ valid at x and G matching: unique matched lift; conclusion bijective at that x. As stated. |
| 3.1 | D/GrammarProject.lean: `Kit.Refines` 148–150, `weight_map` 154, `value` 160–162 | Weights kept, bijective at every x; bundle values agree for a finite family. (a) for any g is the same reindexing, stated here. |
| 5.1 | D/GrammarZipper.lean: `Map.Match.transfer` 44–49 | Both realisations, equal multisets, injective sockets and panel for f give both for g. |
| 5.2 | D/GrammarZipper.lean: `sockets_count` 63–66, `Bal.count_eq` 76–81 | Uniqueness over all pairs (record, port); both uniqueness hypotheses in the consequence. |
| 6.1 | D/GrammarZipper.lean: `rows` 180, `Key` 182, `socket` 190–194, `socket_unique` 208, `count_eq` 218, `leader` 228, `pack` 232, `pack_flat` 270, `flat_pack` 276 | Keys are darts or external keys kept apart; internal socket is (dart, partner dart); the two identities as stated, the second for balanced m only. |
| 7.2 | D/GrammarZipper.lean: `Boundary` 367–370, `Boundary.card` 390, `part` 429, `factor` 434–441 | Finite I, every rule small at l, any b; sum over boundaries of products of window partition functions. |
| 8.2 | D/GrammarZipper.lean: `finite_card_list` 599, `finite_card_soup` 613, `card_lists` 636, `card_soups` 656 | Bounds as stated; (ii) and (iii) bound `Nat.card` only, as the Locator line says, and the encodings give finiteness. |
| 9.3 | D/GrammarReplace.lean: `Desc.card` 118, `small` 121, `k_le` 123, `size_pos` 127, `terms_zero` 129, `k_pos` 133, `card_desc` 139, the `Finite` instance 142 | As stated. |
| 11.2 | D/GrammarReplace.lean: `Exhibit` 357–364, `inj` 380, `tab_unique` 385, `realized` 391, `panel` 394, `stubs_inj` 398, `size`, `parts`, `terms`, `mass`, `cost` 401–418 | As stated; the terminal count is b from the validity of c. |
| 11.3 | D/GrammarReplace.lean: `Exhibit.bound` 420 (class `SparseGenus`) | rate · Σ k ≤ #c; cut size identified with the number of ports through `outer_iff` and `cross`. |
| 12.1 | D/GrammarReplace.lean: `Alt` 463–471, `Alt.size`, `mass`, `value` 477–482, `Catalog` 486–489 | New window substitutes for the descriptor's; observations equal; weights of absolute value at most 1; integer exponent; count in ℕ. |
| 12.2 | D/GrammarReplace.lean: `Tag` 497, `win` 499, `R` 503, `bit`, `terminal`, `sock` 505–509, `before` 512, `after` 515, `pack` 518, `cost_tag` 682 | Records are pairs (tag, vertex); zipper sockets with the descriptor's port sockets; charge at one chosen vertex. |
| 13.1 | D/GrammarReplace.lean: `back` 612, `Choices` 619, `expand` 630, `back_expand` 635, `surj` 648, `injective` 654, `equiv` 664 | As stated. |
| 13.2 | D/GrammarReplace.lean: `size` 694, `mass` 702, `cost` 710, `weight` 716–719 | As stated; smallness is asked of the rules of all alternatives. |

**Adversarial pass.** For the text no repair touched I rely on the computed rows of the earlier round's table; the rows below are my own computations on the repaired sentences, the sampled targets, the headlines and the targets the remarks touch. Here r is the one-record kit of 1.1 (b = 1, sockets (0, 0), (1, 1), (2, 2), (3, 3)); wedge and area are those of NoPatchRuleByDiagonalization §2.1.

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Summary, kits (repaired) | empty placement; r at one vertex | empty: 0 vertices at terminal 0 against 1 required, excluded by "nonempty"; {r}: 4 distinct self-reverse sockets, one realisation, exposed flow 0, area 0 = 0 | true |
| Layer 1 opening (repaired), 1.3 | 0; {r}; {r, r} | 0: 0 inputs, excluded; {r}: exactly x = 1; {r, r}: 2 roots, excluded | true |
| 0.4 (and R01) | T with ports (r,1),(r,2),(r,3); W ports (v,2),(v,1),(v,0); W′ ports (v′,0),(v′,1),(v′,2); a = (1,0), b = (0,1), c = −a−b | with W: area(0,a,b,c) + area(−c,−b,−a,0) = wedge(a,b) − wedge(a,b) = 0 = area of the terminal list; W alone: total area = −area(l), no open lift; with W′: wedge(a,b) + wedge(a,b) = 2 ≠ 0 | theorem and Check hold; the same statement is Part II §3.3(a) |
| 0.4, degenerate | I empty, b = 0; I empty, b = 1 | b = 0: empty map connected, disk along (): panel on both sides; b = 1: hypothesis false | true |
| 2.4 | identity projection of r; two-state deck of its Check; x = 0 | identity: 1 lift, 1 = 1 configurations; two states: 2 lifts, π_* 2 to 1; x = 0: no configuration below, none above by 2.2(c), bijection of empty sets | true |
| 3.1 | two-state full kit, weights 1, 1, over r with weight 1, g ≡ 1; I empty | 2 against 1 (no refinement); empty family: g(0) = g(0) | true |
| 3.2(b),(c) | one record (0,1),(2,3),(4,5),(6,7), P true; D_P empty | #D = #D_P = 4: codes 0…7 < 8 = 2·#D_P, bound 2·4 + 2·4 = 16 = 16·#X; D_P empty: codes below 2·#D | true |
| 5.1 | record (a,a),(a,a),(c,c),(d,d), terminal 0 | four stubs: exposed flow 0, panel; ports 0,1 paired: realises, (v,0) not a stub, no panel | hypothesis needed |
| 5.2 | (a,b) at ports 0 and 1, m = {r, r} | 4 occurrences against multiplicity 2 | uniqueness needed |
| 6.1 | type t on two vertices v, w with ports 0 paired, no port, m = α(t,v) + β(t,w); one-vertex type with one port, e = (k₁,k₂), k₁ ≠ k₂ | first: α copies of (d_v,d_w), β of (d_w,d_v), balanced iff α = β, and then flattening of τ(m) is m; second: α copies of (k₁,k₂), balanced iff α = 0, as 6.2(a) says | true |
| 6.1 Check, counts | involutions of 8 darts; disconnected ones | 764 − 10·10 = 664 | count confirmed |
| 7.1 | identity on one port, l = 1; involutions of at most 5 ports | 2 boundaries = 2^(1·1) ≤ 2² ; 1+1+2+4+10+26 = 44 involutions, 44·3 = 132 cases | true |
| 7.2 | two one-vertex windows with one port each, wired; A: states (0,1) weight 1, (1,0) weight −1; B: (1,0) weight 1, (0,1) weight 1; l = 1 | closed: 1 − 1 = 0; boundaries: (0,1)|(1,0) gives 1·1, (1,0)|(0,1) gives −1·1, the other two 0: sum 0. With B's second weight 0: 1 = 1. With messages (2,3),(3,2) at l = 1: 1 against 0 | true; smallness needed |
| 7.4 | same two vertices as blocks; one block; a block with no vertex | 0 = 0 (and 1 = 1); one block: one empty y, 0 = 0; empty block contributes the factor 1 | true |
| 4.2(b), 7.3 headline | two-state deck with weights 1, −1 | w_L({r}) = 0 = closed partition function of the one-vertex map | true |
| 8.2 | X of 2, n = 2; I one index, X of 1, n = 1; X empty, I of 2, n = 0; m = 0 | 7 ≤ 9 and 6 ≤ 9; 2 ≤ 9; 1 ≤ 4; 1 ≤ 2^(n+#I); (a+1)^n = Σ a^j only for n ≤ 1 or a = 0 | true |
| 9.3 | one-part deck, cap K | descriptors are j copies of r, 1 ≤ j ≤ K, on a connected window pairing equal ports: K ≤ 2^K; K = 0: none ≤ 1 | true (and C01) |
| 11.2 | one-part exhibit of {r} | sizes 1 = #c; #I = 1 ≤ 1; terminal records 1 = b; mass q⁰ = 1 = μ_q(c) | true |
| 11.3 | two parts with one port each, wired | cut size 2 = Σ k; bound 2a ≤ #c at k = 0 | true |
| 12.1 | descriptor {r} with terminal 0 | only substitute is the window itself; bit forced by obs = {(0,1)} | true |
| 12.3 Check | K ≥ 2, descriptor {r, r} with one alternative t | old({t}) = {r, r}: 2 roots; new({t}) not a configuration though p is a single tag | C01 |
| 13.1, 13.2 | {r} with n_d = 2; n_d = 0 | 2 choices, 2 configurations over {r}, each of size 1 and cost χ(d, j); 0 and 0 | true |

**Library declarations opened at the pin** (Mathlib 9a422c5, file and declaration): `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `Multiset.count_map` (`Mathlib/Data/Multiset/Filter.lean`), `Multiset.nodup_map_iff_inj_on` (`Mathlib/Data/Multiset/MapFold.lean`), `Equiv.ofFiberEquiv` (`Mathlib/Logic/Equiv/Basic.lean`), `Equiv.sigmaFiberEquiv` (`Mathlib/Logic/Equiv/Sum.lean`), `Fintype.prod_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`): these were opened by the earlier round with their lines, and the source's own proofs use the last and `Finset.sum_comm`, `Fintype.sum_equiv` as the routes say (OAI26lib, D/GrammarZipper.lean lines 447–452, D/GrammarProject.lean line 165). I did not reopen them this round.

**Supplier citations, resolved now** at the heads of the open pull requests (NoPatchRuleByDiagonalization at 665c444, PlanarPricesInPositiveCharacteristic at 36ed10d, NoPatchRuleByDiagonalizationPartII at 43e69c7). No Needs line changed in this round; the table groups the citing sections by the section cited.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.3, 0.4, 1.1, 1.2, 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on any list, disks, open lifts, panels for every b ∈ ℕ, (a) boundary sums along distinct stubs; connectedness in the opening of its Layer 2 |
| 9.1, 10.1, 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names that need not be distinct, K = 0 allowed, the bound a·c(κ) ≤ #V + K·k |
| 4.2, 7.1, 7.2, 7.4, 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules with integer weights, smallness (states, messages, weights), partition functions with legs and closed |
| 0.2, 1.1, 1.3, 2.2, 2.3, 3.2, 4.1, 5.1, 5.2, 6.2, 9.1, 10.2, 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i)–(ii), assembly condition for at least one record, kits with heat, decks, full kits and (b) |
| 1.1, 3.1, 4.2, 4.3, 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, costs, weights, cost gates, κ_φ, bundle values, no repeated record, at most 2^k configurations |
| 10.1, 11.1, 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) and (SR) named as PlanarPricesInPositiveCharacteristic §2.2(a), (b) |
| 7.4, 10.1, 11.1, 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions with leaving darts made stubs, sparseness, crossing number; (a) and (b) are under "Prove", and (b) includes that a panel is limited by 0 (N01 on the pointer for induced maps) |
| 0.2–0.4 (after R01) | NoPatchRuleByDiagonalizationPartII §§1.3, 3.3 | yes | yes | renaming, joins on any family with (a)–(c), windows, substitution, glued maps, the substitution theorem |

Dependency check, on the design as it stands:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 293 edges, 0 problem(s)
```

Section check, on the design as it stands:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 531f49aeef84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The second output is the witness of R02: the base is not among the roadmaps read.

**Duplication audit.** A search of the open heads and of main for the zipper, unweighted kits, matching patterns, aggregate weights, the expanded deck and cut decks finds them in no other roadmap. The pinned Tau Ceti and Mathlib have no port maps, sockets or kits. The one shared block is R01. The plan's entry for windows and substitution names this roadmap as the place of the statements; with R01 it is no longer needed. The package adds nothing to a supplier.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and RankTestsAndBlockApproximation (the lists of roadmaps on main and by results are empty); renaming, joins, windows, glued maps and substitution in panels are shared with NoPatchRuleByDiagonalizationPartII, which owns them (R01); port maps, flows, panels, cuts, local rules, sockets, kits and decks are owned by NoPatchRuleByDiagonalization, and the classes with sparse minors by PlanarPricesInPositiveCharacteristic §2.2, and are cited; nothing else is shared.

**Completeness.** 14 layers, 43 numbered sections, each with a Needs line, a Locator line (42 into OAI26lib, 7.4 written here) and a route or "definitions only"; every layer has Examples and Dependencies. The Checks I evaluated are true and each can fail for a wrong variant, C01 apart. The organisation: layers are named by their mathematics, and the Needs lines force the order (2 on 1, 3 and 4 on 2, 6 and 7 on 5, 9 on 5 and 8, 10 on 9, 11 on 7 and 10, 12 on 6 and 11, 13 on 12); Layer 8 could stand earlier, and stands where the filed numbering puts it. This is a design: there is no Lean file, so nothing was elaborated and the one-tactic probe does not apply; this lane does not elaborate.

**Headline theorems.** Unique lifts and refinement invariance (2.4, 3.1); aggregate weights and regrouping (4.2, 4.3); the zipper (6.1, 6.2); factorisation (7.2–7.4); unique decomposition (10.1–10.3); the expanded deck, the bijection of choices and the accounting (12.3, 13.1, 13.2). Each is a statement of the layers with the hypotheses the Summary gives.

Downstream use: refinements keep bundle values (filed "Why it matters", and what NoPatchRuleByDiagonalizationPartVIII takes from §§2–3), 5 clauses: projection → 2.1; induced map on configurations → 2.2(c); unique realised lift → 2.3, 2.4; weights kept and bijection at every x → 3.1 (definition); the sum for every g and bundle values → 3.1(a), (b) with NoPatchRuleByDiagonalization §3.4.

Downstream use: the factorised weight of a structural configuration (filed §11(d)), 6 clauses: cut deck and guarantee → 9.1 with NoPatchRuleByDiagonalization §2.3; descriptors and their windows → 9.2, with windows from 0.3 (R01: owner NoPatchRuleByDiagonalizationPartII §3.3); exhibit → 11.1; disc realising c → 11.2(b); smallness and boundaries → NoPatchRuleByDiagonalization §3.2 and 7.1; the identity → 7.3, 11.4.

Downstream use: the bijection of choices with its accounting (filed §13), 7 clauses: alternatives substituting for windows → 12.1 with 0.4 (R01: owner NoPatchRuleByDiagonalizationPartII §3.3(a)); catalog and tags → 12.1; expanded deck is a deck → 12.2, 12.3; u↓ → 13.1 with 6.1; choices and expansion → 13.1; bijection → 13.1 with 11.2(a) and (M3), (M4); sizes, masses, costs and weights → 13.2 with 8.1(c), 7.3.

**Copyright and arrangement.** I put 20 passages beside the source at their locators: the fifteen sampled targets and 1.3, 7.1, 9.1, 9.2 and 11.1. The source is Lean with one-line comments; the README states the mathematics in prose and shares no run of words with those comments beyond single terms. The source has no table of contents; its three main files give the three groups of layers the filed text already has, and inside each the order is the order of dependencies. No table, figure or list is taken over.

Source independence: 20 passages compared with 1 source, none shared; largest share OAI26lib, 42 of 43 Locator lines; contents compared with the files and section comments of OAI26lib: independent, the order being forced by the Needs lines except for the place of Layer 8, which is the filed numbering.

Research link: The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in compression for the diagonal no-patch argument. The README connects that argument through planar tensor prices to divisor classes and function-field BSD, and through its dyadic route to zeros, rank and Ш. This records the stated research chain, not independent certification of its end results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

Filed text: 13 sections compared; departures: R01.

## Filed text

Compared with the filed text of board issue 40785, section by section. Statuses are carried ("Route detail: in full" for T1; "given (OL)", "given (SR)" where filed). The citations of Part I follow that text to its present numbering. The citations of Part II are the departure of R01: they were recorded as refused when the design was written, and the cited roadmap can now be cited.

| Filed section | Design | Result |
|---|---|---|
| Conventions (M1)–(M5) | 0.1 | carried; (M6) added |
| Notions of earlier parts, Part II §§1(b)–(c), 4(a)–(c) | 0.2–0.4 | stated here instead of cited: R01 |
| §1 | 1.1–1.3 | carried; finiteness as the bound 2^n of the base |
| §2 | 2.1–2.4 | carried |
| §3 | 3.1(b), 3.2(a),(c), 3.3 | carried; general forms beside them |
| §4 | 4.1–4.3(b) | carried |
| §5 | 5.1–5.3 | carried |
| §6 | 6.1, 6.2 | carried |
| §7 | 7.1–7.3, comparison in 7.4 | carried |
| §8 | 8.1, 8.2 | carried |
| §9 | 9.1–9.3 | carried |
| §10 | 10.1(a), 10.2, 10.3 | carried |
| §11 | 11.1(a), 11.2, 11.3(a), 11.4 | carried |
| §12 | 12.1–12.3 | carried |
| §13 | 13.1, 13.2 | carried |
| End goal ("Why it matters") | Summary, first paragraph | carried in the README's own words |

## Beyond the filed text

(M6); the carrier of port maps on any set; the general forms 3.1(a), 3.2(b), 4.3(a) and 7.4; the unconditional forms 10.1(b), 11.1(b), 11.3(b); the exact count of boundaries in 7.1; the Checks. Each is true by the computations above or the earlier round's, and each leaves the filed form in place beside it.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- The random trials of 3.2, 7.2 and 7.4 (2,000, 400 and 2,100 cases) and the counts 32,920 and 59,976 of 6.1 cannot be rerun from the design; the statements they illustrate were checked on the instances in the table, and the counts 664 and 132 were recomputed.
- OAI26lib was read as text, not built.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "be706bcdd386275e5202fe65c9ab437cd33b1fc4", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
