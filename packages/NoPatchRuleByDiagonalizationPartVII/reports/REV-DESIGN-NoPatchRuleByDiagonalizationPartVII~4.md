<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42239#issuecomment-7972273464 -->
Review (claude) of 795e3b0

Verdict: accepted

**Source independence:** 22 passages compared with 1 source, none shared; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the files and section comments of OAI26lib: independent, the order being the filed numbering and forced by the Needs lines except for Layers 3 against 4 and the place of Layer 8.

**Research link:** The README and OAI26lib (OpenAI, 2026) place these finite identities on records with sockets in the compression step of the diagonal no-patch argument, which the README connects, given named inputs, to divisor classes on surfaces, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

**Summary.** The design is accepted: both findings of the previous round are repaired, the fifteen sampled targets agree with the formal source at their locators, every supplier citation resolves at the present heads of the three supplier roadmaps, and the statements I computed hold. There is no finding. There are two small corrections (a filed citation of Part II that the route of 11.3 does not show, and a Check of 5.3 that needs a ≠ b) and two format notes, none blocking.

## C01 — The route of 11.3 cites only PlanarPricesInPositiveCharacteristic §2.2(b) for "a panel is limited by 0", where the filed text cites Part II for it.

A reader who compares the design with the filed text finds the citation of Part II missing in §11 and cannot tell whether it was dropped. The filed text (board issue 40785, §11, Route (c) and its Needs line) takes "the disc is a panel, limited by 0" from Part II §1(b). That text is now NoPatchRuleByDiagonalizationPartII §1.2(d), "every panel, with any number of terminals, is limited by 0", which adds that for panels with at least one terminal this is the statement of PlanarPricesInPositiveCharacteristic §2.2(b). The disc of an exhibit has b ≥ 1 terminals, so the citation the design gives is that of the statement's owner and the result is carried; I do not count it as a departure. The previous repair followed the other half of the filed Part II §1(b) (panels carried along bijections) to Part II §1.3 and left this half unmentioned.

The smallest change: in the route of 11.3 write "limited by 0 (PlanarPricesInPositiveCharacteristic §2.2(b); NoPatchRuleByDiagonalizationPartII §1.2(d) for any number of terminals)", in prose. If the author prefers it as a need, `NoPatchRuleByDiagonalizationPartII §1.2` resolves at that roadmap's open head.

## C02 — The Check of 5.3 is true only for a ≠ b, which it does not say.

The Check takes the sockets (a, b), (b, a), (c, c), (c, c) on the one-vertex window with the port (v, 0) and says that the port values {(a, b)} are not balanced. For a = b the multiset {(a, a)} is its own reverse and is balanced, so the sentence is false in that case. The Conventions, the Checks of 0.1 and the third Check of 3.2 state such inequalities ("a ≠ b", "c ≠ d") where they are used. Add "with a ≠ b" to the Check of 5.3 (line 445); with it, (a, b) occurs once among the port values and its reverse not at all, as claimed.

## N01 — In 1.1 (line 114) "a deck is an unweighted kit with a local rule at each record" leaves out that the rule has weights in {−1, 0, 1}, as NoPatchRuleByDiagonalization §3.3 asks of a deck; the Conventions already defer to that section, so one clause ("with weights in {−1, 0, 1}") makes the sentence agree with it.

## N02 — The Downstream consumers name NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX with "uses"; neither is on main, an open roadmap pull request or a package on the board. "is planned to use" would let a reader who searches for them know why nothing is found (NoPatchRuleByDiagonalizationPartVIII is a package on the board).

## Questions for the author

- The Conventions item "Formal statements" plans a Lean file that restates port maps, sockets, kits, decks, full kits, local rules, partition functions, windows, glued maps, cuts, cut decks, layouts, descriptors, alternatives and catalogs "as simple definitions" in order to state ten headlines. There is no Lean file at this stage, so I could not judge whether that block stays within "a few simple definitions". Which of the ten headlines does the author expect to state, and which will the module docstring name as not statable with the carrier each lacks?

## Verified sound

**The previous findings, one by one.**

- F01 (sections 0.2–0.4 stated what NoPatchRuleByDiagonalizationPartII owns): repaired. 0.2 now reads "This is the renamed map of NoPatchRuleByDiagonalizationPartII §1.3 along the bijection e⁻¹ : V → W, and that section carries flows exposed on a list of darts, with their total areas, connectedness, disks, open lifts and panels"; 0.3 reads "Windows with b terminals and k ports … the relation "W′ substitutes for W", and the glued map of windows … are those of NoPatchRuleByDiagonalizationPartII §3.3"; 0.4 is gone, and 12.3 takes the panel "by NoPatchRuleByDiagonalizationPartII §3.3(a)". Scope and ownership lists these under "Stated by other roadmaps", the supplier contracts have a subsection for that roadmap, and the plan has it as a supplier with no planned statement left for suppliers. What Layer 0 keeps (realisation under renaming; realisation on a port map on any set; the two facts on partners in a glued map) is stated nowhere in Part II, which has no sockets. I looked for the pattern in the rest of the design: the one other filed citation of Part II that the text does not show is C01.
- F02 (citations of the base without a section sign): repaired. No Needs line and no Dependencies paragraph has a roadmap's name followed by a bare number; every cited id carries its roadmap's name and `§` or `§§` (for example "NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3" at 0.3). The section check now reads all three suppliers (output below).
- C01, C02, N01 of that round: applied (the proviso in the first Check of 12.3; the clause on the complete routes in the Conventions item "Classes"; the pointer to the opening of NoPatchRuleByDiagonalization Layer 2 in 7.4). Each is recomputed or re-read in the table below.

**Sources: the seeded sample.** The author flags no locator as unverified. The eight files of OAI26lib were read at commit 25d68c0 as text; line numbers are those of each file's extraction.

| Target | Declarations opened | Result |
|---|---|---|
| 0.2 | D/Map.lean `rename` 145, `rename_flip` 149; D/GrammarSocket.lean `Map.Match.rename` 259–263 | For e : V ≃ W the renamed map matches s ∘ (e⁻¹ on darts). The design's G^e for e : W → V is the library's map along e⁻¹; the converse is the same statement applied back, as the route says. |
| 1.1 | D/GrammarKnit.lean `Knit` 34–52, `roots` 61, `Valid` 69–72, `Cfg` 75, `cost` 80, `Valid.nonempty` 89, `sound` 97, `exists_match` 103, `sock_inj` 108, `inj` 113, `nodup` 119, the `Fintype` instance 123; D/GrammarProject.lean `mass` 35 | Assembly condition for a nonempty assembly with at most one root; validity is balance, exactly one root, exposed bits; mass is Σ base^heat in ℕ, so 0⁰ = 1. As stated. |
| 3.1 | D/GrammarProject.lean `Kit.Refines` 148–150, `weight_map` 154, `value` 160–167 | Weights kept and bijective at every x; bundle values agree for a finite family, by `Fintype.sum_equiv`. (a) for every g is the same reindexing. |
| 3.2 | D/GrammarProject.lean `code_one` 175, `code_two` 191–194, `SameMatches` 220, `Socket.recode` 226–229, `match_iff` 251 | Keys below 16·#X and below 8·#P on P; `code_two` gives #X′ + #Y′ on index sets, which is (b) with D the slots. The Locator line says correctly that (b) is written here. |
| 4.1 | D/GrammarProject.lean `Socket.pair` 302, `pair_swap` 305, `Deck` 312–314, `full` 320–338, `proj` 340, `match_full` 350 | Paired sockets are reverses exactly when both components are; a deck's rule has weights of absolute value at most 1. As stated. |
| 4.2 | D/GrammarProject.lean `Deck.weight` 361, `lift_weight` 364, `weight_eq` 379–385 | Sum over the fibre of the projection; nonzero weight gives a lift; equality with the sum over matched states of the product of weights, for any realisation. |
| 5.1 | D/GrammarZipper.lean `Map.Match.transfer` 44–49 | Two realisations, equal multisets, injective sockets and a panel on one side give both on the other. |
| 5.3 | D/GrammarZipper.lean `Fits` 86, `Inside` 93, `flip_out` 104, `embedStub_injective` 119, `stub_bijective` 128, `inBal_boundary` 138–142, `match_glue_iff` 150–153 | (i) has no finiteness; (ii) has I finite, a reversal-invariant property holding exactly at the ports, and balance of all sockets. |
| 8.1 | D/GrammarZipper.lean `observations` 473, `valid_obs` 545–548, `terms_zero` 552, `Valid.terms` 556, `terms_bind` 569, `mass_bind` 574, `cost_bind` 579, `card_le_mass` 584 (0 < q) | As stated, (d) with q ≥ 1. |
| 9.2 | D/GrammarReplace.lean `Layout` 76–88, `Desc` 90–92, `layout` 100 (by choice), `edge` 109, `size`, `terms`, `mass`, `cost` 113–116 | The eight conditions of a layout, in the design's order of mathematics; `lift` is the open lift along the list of ports; `pos` is k > 0 without terminals. |
| 10.1 | D/GrammarReplace.lean `realize` 147–150, `flat` 220, `cover` 222, both under the class `HasOpenLift` | The part of a valid tabulation is a descriptor; every configuration is a flattening. The class is carried in (a). |
| 10.3 | D/GrammarReplace.lean `id_injective` 296, `desc_injective` 307, `filter_flat` 311, `mem_flat` 328, `nodup` 343, `unique` 347 | Validity of the flattening of p gives distinct part names, no repetition and p = q from equal flattenings; no class. |
| 11.1 | D/GrammarReplace.lean `Exhibit` 357, `exhibit` 368 (class `HasOpenLift`) | As stated. |
| 11.4 | D/GrammarReplace.lean `Desc.value` 442, `Exhibit.Data` 434, `data_card` 436–437, `Exhibit.weight` 445–447 | Every rule of the deck small at l; sum over the boundaries of the exhibit; at most 2^(2l·Σk) of them. |
| 12.3 | D/GrammarReplace.lean `bal_after` 520, `obs_after` 525, `pack_after` 534, `after_pack` 537, `sound_valid` 543, `sound` 563–566, `output` 589, `valid_after` 602 | `sound` carries no class; nonempty V and at most one root. As stated. |

**Adversarial pass.** For the text no repair touched I rely on the computed rows of the earlier rounds. The rows below are my own, on the passages the last repair changed, the sampled targets, the headlines and the targets the remarks touch. r is the one-record kit of 1.1; w is wedge and area is that of NoPatchRuleByDiagonalization §2.1.

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| 0.1 (M3), route | f on V, m = ⟦g₀⟧ on W₀ | (M2) applied to p ∘ g₀ and f gives e : V → W₀ with f = p ∘ g₀ ∘ e; ⟦g₀ ∘ e⟧ = m | true |
| 0.1 (M6) Check | s = ((a, b), (b, a), (c, c)), a ≠ b; s = ((a, b), (b, a), (a, b)) | first: partner of 1 must carry (b, a), only 2; 3 fixed: one involution; second: counts 2 against 1 | true |
| 0.2 (repaired) | G on {u, v}, (u, 1)↔(v, 3), e(1) = v, e(2) = u | G^e pairs (2, 1) with (1, 3); partner of (w, i) is e⁻¹ of the partner of (e(w), i), which is the library's map along e⁻¹ | true |
| 0.3 partner facts (repaired) | window on v₁, v₂ with (v₁, 1)↔(v₂, 1), port (v₁, 2), ψ fixing it | (v₁, 1) ↦ (v₂, 1), in the window, not a port; the port stays a stub | true; uses "ports are stubs" of Part II §3.3 |
| 0.3 infinite family | I = ℕ, one-vertex windows, no ports | infinite vertex set, every dart fixed, no chain from index 0 to 1, not connected | agrees with Part II §1.3(b) |
| 1.1 | r; {r, r}; μ_0 | {r}: 4 distinct self-reverse sockets, one realisation, exposed flow 0, area 0 = 0; {r, r}: 2 roots, 2 darts carry (0, 0), not connected; μ_0 of a heat-0 record = 0⁰ = 1 | true |
| 2.1 Check | u with (7, 7), (5, 6), (6, 5), (8, 8) | flows exposed on ((v, 0)): (0, a, −a, 0), total area w(a, −a) = 0 = area((0)); (5, 6), (6, 5) reverses, images (1, 1), (2, 2) not | true |
| 2.4 / 3.1 (headline) | two-state deck over r, weights 1, 1, g ≡ 1 | 2 lifts of one realisation; sums 2 against 1 | bijectivity needed |
| 3.2(b), (c) | 3,000 random systems, at most 8 slots, 6 keys, random D_P; one record (0, 1), (2, 3), (4, 5), (6, 7) | pattern kept and both bounds met in all; eight codes 0, …, 7 < 8 = 2·#D_P, bound 16 = 16·#X | true |
| 4.1(b), 4.2 | r with states of weight 1: messages (0, 0) everywhere; (0, 1) at port 2 | second full-kit record has socket ((2, 0), (2, 1)) at port 2, whose reverse is absent: 1 configuration over {r}; w = 1 = closed partition function | true |
| 4.2 Check | weights 1, −1 | w = 1 − 1 = 0 with 2 configurations above | converse of (a) fails, as said |
| 4.3 | I empty | g(0) = g(0) | true |
| 5.1 | (a, a), (a, a), (c, c), (d, d), terminal 0 | four stubs: panel; ports 0, 1 paired: realises, (v, 0) not a stub | hypothesis needed |
| 5.3 Check | a ≠ b; a = b | a ≠ b: {(a, b)} not balanced; a = b: {(a, a)} balanced | C02 |
| 6.1 (headline) | involutions of the 8 darts of two vertices | 764 in all, 100 with no dart crossing: 664 connected | count confirmed |
| 6.1, 6.2(a) | one-vertex type with one port e = (k₁, k₂), k₁ ≠ k₂, multiplicity α | α copies of (k₁, k₂) and no (k₂, k₁): balanced iff α = 0 | true |
| 7.1 | all 44 involutions of at most 5 ports, l = 0, 1, 2 | 132 cases, each count equal to 2^(l·s₁ + 2l·s₂) and ≤ 2^(2l·n) | true |
| 7.2, 7.4 (headline) | 3,000 random pairs of rules on two vertices with ports 0 paired, messages in {0, 1}², weights in {−1, 0, 1} | closed partition function equals Σ_y Z(y)·Z(swap y) in all; 24 nonzero | true |
| 7.4 Check | messages (1, 1) at the paired ports, M = {(0, 0)} | left 1, right 0 | true |
| 7.4 pointer (repaired) | block {v} of the two-vertex map | (v, 0) becomes a stub of the induced map, in the base's opening of Layer 2 and in PlanarPricesInPositiveCharacteristic §2.2 alike | same map |
| 8.1(d) | heat 1, q = 0 | μ_0 = 0 < 1 = #m | q ≥ 1 needed |
| 8.2 | a ≤ 5, n ≤ 6, #I ≤ 3 | Σ_(j≤n) a^j ≤ (a + 1)^n, C(a + n, n) ≤ (a + 1)^n, families ≤ (a + 2)^(n + #I); equality in (i) exactly for n ≤ 1 or a = 0 | true |
| 9.2, 10.1 | one-part deck, {r} | one vertex, no port, zero flow of area 0 lifts the empty list, no outer socket | descriptor |
| 10.3 | {r} = Σq | q = {{r}} only | true |
| 11.3 | a port fixed by ψ | its socket would be self-reverse, hence not outer, against the layout: no fixed port, so the cut size is Σk | route sound |
| 11.4 | one-part exhibit | one empty boundary; w = value at the empty list | true |
| 12.3 route | hypotheses of Part II §3.3(a) | I finite (p = ⟦f⟧), same b and k_i, substitution (12.1), old disc a panel (11.2(b)): all met; f injective from 11.2(a) | route valid, no class |
| 12.3 Check 1 (repaired) | K ≥ 2, descriptor {r, r} with one tag t | {r, r}: two vertices, ports 1 paired with (1, 1) against (1, 1), no port, no outer socket, zero flow: a descriptor; old({t}) has 2 roots | proviso needed and present |
| 12.3 Check 2 (moved) | T with W and with W′; a = (1, 0), b = (0, 1), c = −a − b | with W: area(a, b, c) + area(c, b, a) = w(a, b) − w(a, b) = 0; W alone: total area −area(l); with W′: 2·w(a, b) = 2 ≠ 0 | true |
| 13.1, 13.2 (headline) | {r} with n alternatives; n = 0 | n choices, n configurations over {r}, each of size 1 and cost χ(d, j); 0 and 0 | true |

**Library declarations opened at the pin** (Mathlib, by file and name): `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `Multiset.count_map` (`Mathlib/Data/Multiset/Filter.lean`), `Multiset.nodup_map_iff_inj_on` (`Mathlib/Data/Multiset/MapFold.lean`), `Equiv.ofFiberEquiv` (`Mathlib/Logic/Equiv/Basic.lean`), `Equiv.sigmaFiberEquiv` (`Mathlib/Logic/Equiv/Sum.lean`), `Fintype.prod_sigma` with its additive form (`Mathlib/Data/Fintype/BigOperators.lean`), `Fintype.prod_equiv` with its additive form (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`), `Fintype.prod_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`), `Finset.prod_comm` with its additive form (`Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`), `Multiset.toList` (`Mathlib/Data/Multiset/Basic.lean`), `Nat.card` (`Mathlib/SetTheory/Cardinal/Finite.lean`). All exist. The pinned Tau Ceti has no port maps, sockets or kits, as the contracts say.

**Supplier citations, resolved now** at the open heads: NoPatchRuleByDiagonalization at 665c444, NoPatchRuleByDiagonalizationPartII at 43e69c7, PlanarPricesInPositiveCharacteristic at 031ad26 (it has moved since the last round; its §2.2 still has what is used).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets and realisation on a finite set |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | the renamed map; flows with boundary a list (the base's exposed flows for ℚ and ℚ², its §1.2), total areas, connectedness, disks, open lifts, panels |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation, read dart by dart |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins of any family; (b) for connected nonempty pieces, no finiteness of I; (c) for finite I and pieces |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows (nonempty, connected, ports distinct stubs, port 0 of a terminal vertex a stub and no port), substitution, the glued map |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels carried by renaming, terminals transported |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, partition functions with legs and closed |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | parts with the leaving darts made stubs |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | rules with weights, partition functions with legs |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | "substitutes": equal, or neither with a terminal, open lift of the old and disk of the new |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), the assembly condition |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a), for a finite family |
| 1.1, 1.2, 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | exposed flows, disks, open lifts along any list, panels for every b ∈ ℕ with each terminal at exactly one vertex |
| 9.1, 10.1, 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names that need not be injective, K = 0 allowed, a·c(κ) ≤ #V + K·k |
| 4.2, 7.1, 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | smallness: at most 2^w states, messages below 2^w, weights in {−1, 0, 1} |
| 1.1, 1.3, 2.2, 2.3, 3.2, 4.1, 5.2, 6.2, 9.1, 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i)–(ii), kits with heat, decks, full kits and (b) |
| 1.1, 3.1, 4.2, 4.3, 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, costs, weights, cost gates, κ_φ, bundle values, no repeated record, at most 2^k configurations |
| 10.1, 11.1, 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL), (SR) as the statements (a), (b) of PlanarPricesInPositiveCharacteristic §2.2 |
| 10.1, 11.1, 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) an ordering of any set of stubs of a finite connected map with open lifts; (b) limited by k gives sparse up to k, and a panel is limited by 0 (C01 on the second citation the filed text has) |

The three sections compared in 7.4 exist on main under the titles the Comparison describes (TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1, MeanFieldAndBeliefPropagation §2.2). The end-goal roadmaps of the Summary exist: DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmap pull requests, TateShafarevichFiniteness on main.

Dependency check:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
note: supplier NoPatchRuleByDiagonalizationPartII of NoPatchRuleByDiagonalizationPartVII is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartVII
depcheck: 84 roadmaps, 333 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. NoPatchRuleByDiagonalizationPartII is an open pull request that adds its folder, so it may be a supplier; it cites this roadmap only among its consumers.

**Duplication audit.** A search of main and of the open heads for the zipper, unweighted kits, projections and refinements of kits, matching patterns, trimmed kits, boundaries of a width, terminal observations, cut decks, aggregate weights and the expanded deck finds them in no other roadmap; the base's Scope leaves "grammars" to its later parts. No roadmap cites a section of this one. The package adds nothing to a supplier and declares no statement for one. The overlap facts list no pull request that changes this roadmap, no cited id that a pull request drops and no id that only a revision defines.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI, NoPatchRuleByDiagonalizationPartIV and PlanarPricesInPositiveCharacteristic (the lists of roadmaps on main and by results are empty); port maps, flows, panels, cuts, local rules, sockets, kits and decks are owned by NoPatchRuleByDiagonalization, renaming, joins, windows, glued maps and substitution by NoPatchRuleByDiagonalizationPartII, the classes and sparse minors by PlanarPricesInPositiveCharacteristic §2.2, and all are cited; nothing else is shared.

**Completeness.** 14 layers and 42 numbered sections, each with a Needs line and a Locator line (41 into OAI26lib; 7.4 is written here), a route or "definitions only", and every layer with Examples and Dependencies. The plan has the same 42 targets with 51 tests and no planned statement for a supplier. The Checks I evaluated are true and can each fail for a wrong variant, C02 apart. The README has no machine path, no pull-request number and no LaTeX. This is a design: there is no Lean file, so the one-tactic probe does not apply; elaboration is not available (this lane does not elaborate).

**Headline theorems** (from the Summary): unique lifts and the invariance under refinements (2.4, 3.1); the factorisation (7.2, 7.4) with aggregate weights as closed partition functions (4.2(b), 4.3); the zipper (6.1, 6.2(a)); catalogs (10.1–10.3, 12.3, 13.1, 13.2). Each is a statement of the layers with the hypotheses the Summary gives.

Downstream use: refinements keep bundle values (what NoPatchRuleByDiagonalizationPartVIII takes from 2–3), 5 clauses: projection → 2.1; induced map on configurations → 2.2(c); one realised lift → 2.3, 2.4; weights kept and a bijection at every x → 3.1; the sum for every g and bundle values → 3.1(a), (b) with NoPatchRuleByDiagonalization §3.4.

Downstream use: the factorised weight of a structural configuration (11.4), 6 clauses: cut deck and guarantee → 9.1 with NoPatchRuleByDiagonalization §2.3; descriptors and their windows → 9.2 with NoPatchRuleByDiagonalizationPartII §3.3; exhibit → 11.1; disc realising c → 11.2(b); smallness and boundaries → NoPatchRuleByDiagonalization §3.2 and 7.1; the identity → 7.3.

Downstream use: the bijection of choices with its accounting (13.1, 13.2), 7 clauses: alternatives substituting for windows → 12.1 with NoPatchRuleByDiagonalizationPartII §3.3; catalog and tags → 12.1; the expanded deck is a deck → 12.2, 12.3; u↓ → 13.1 with 6.1; choices and expansion → 13.1; bijection → 13.1 with 11.2(a), (M3), (M4); sizes, masses, costs, weights → 13.2 with 8.1(c), 7.3.

**Copyright and arrangement.** I put 22 passages beside the source: the fifteen sampled targets and the source's comments at D/GrammarKnit.lean 30–33, D/GrammarProject.lean 15–20, 95–96 and 224–225, and D/GrammarReplace.lean 30–38, 541–542 and 663. The source is Lean with short comments; the longest run of words shared with the README is four ("at most one root"). The source has no table of contents. Its three main files give the three groups of layers that the filed text already numbers §1–13; inside the groups the Needs lines force the order except for Layers 3 and 4 against each other and the place of Layer 8, which stand in the filed numbering that later parts cite. No table, figure or list is taken over.

Source independence: 22 passages compared with 1 source, none shared; largest share OAI26lib, 41 of 42 Locator lines; contents compared with the files and section comments of OAI26lib: independent, the order being the filed numbering and forced by the Needs lines except for Layers 3 against 4 and the place of Layer 8.

Research link: The README and OAI26lib (OpenAI, 2026) place these finite identities on records with sockets in the compression step of the diagonal no-patch argument, which the README connects, given named inputs, to divisor classes on surfaces, function-field BSD, and zeros, rank and Ш. This rests on the README and the library's text, not on a refereed source.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these objects and headlines. The field is finite combinatorics. The added generalisations are finite reindexing identities; the bottom layer uses native multisets and finite sums. The decision covers publication, personal-mathematics and fit tests for this source; no refereed venue is claimed.

Filed text: 13 sections compared; departures: none.

## Filed text

Compared with the filed text of board issue 40785. The statuses are carried ("Route detail: in full"; "given (OL)", "given (SR)" where filed). The citations of Part I follow that text to its present numbering, and those of Part II to NoPatchRuleByDiagonalizationPartII §§1.3, 3.3, 3.2 and 4.3.

| Filed section | Design | Result |
|---|---|---|
| Conventions (M1)–(M5) | 0.1 | same; (M6) added |
| Notions of earlier parts, Part II §§1(b)–(c), 4(a)–(c) | 0.2, 0.3, 5.1, 12.1, 12.3 | cited: NoPatchRuleByDiagonalizationPartII §§1.3 and 3.3 |
| Scope: (OL), (SR) proved in Part II §3, §5 | Conventions, "Classes" | cited: NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 |
| §1 | 1.1–1.3 | reworded; finiteness as the bound 2^n |
| §2 | 2.1–2.4 | same |
| §3 | 3.1(b), 3.2(a), (c), 3.3 | same; 3.1(a), 3.2(b) beside them |
| §4 | 4.1, 4.2, 4.3(b) | same; 4.3(a) beside it |
| §5 | 5.1–5.3 | same |
| §6 | 6.1, 6.2 | same |
| §7 | 7.1–7.3; Comparison in 7.4 | same; 7.4 added |
| §8 | 8.1, 8.2 | same |
| §9 | 9.1–9.3 | same |
| §10 | 10.1(a), 10.2, 10.3 | same; 10.1(b) beside it |
| §11 | 11.1(a), 11.2, 11.3(a), 11.4 | same; the citation of Part II §1(b) in the route of (c) is carried as that of the statement's owner (C01) |
| §12 | 12.1–12.3 | same |
| §13 | 13.1, 13.2 | same |
| End goal ("Why it matters") | Summary, first paragraph | carried in the README's own words |

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- The random trials quoted in the Checks of 3.2, 7.2 and 7.4 and the counts 32,920 and 59,976 of 6.1 cannot be rerun from the design; I checked the statements on my own instances (table above) and recomputed the counts 664 and 132.
- OAI26lib was read as text, not built.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "795e3b076e4defa7f121c6c54da7e3f0b8b8c3e9", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVII~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
