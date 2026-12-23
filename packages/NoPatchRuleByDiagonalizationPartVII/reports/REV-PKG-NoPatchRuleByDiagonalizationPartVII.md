<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43478#issuecomment-7978971537 -->
Review (claude) of 6efbfc2

Verdict: accepted

**Source independence:** 24 passages compared with 1 source, none shared; largest share OAI26lib, 42 of 43 Locator lines (the 43rd, of 7.4, says the library has no counterpart); contents compared with the files and section comments of OAI26lib: independent, the order being the filed numbering and forced by the dependency lines except for Layer 3 against Layer 4 and the place of Layer 8, and the layers do not match the library's section comments one to one.

**Research link:** README and OAI26lib (OpenAI, 2026): these finite identities on records with sockets are the tools of the compression round in the diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. No refereed source; rests on the README and the library's text.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline except 7.4, an elementary regrouping of the library's factorisation written here. Field: finite combinatorics, in scope. No author name matches the pull request's. Lowest rung: Mathlib multisets and finite sums.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no finding. `Suggested.lean` elaborates with `sorry` as its only warning, all nine headline theorems are stated and none closes under the one-tactic probe, the fifteen sampled sections agree with the formal library at their locators, every supplier citation resolves at the suppliers' current heads, and the filed text is carried section by section. There are three small corrections (two Locator lines that do not say which half is written here, one half of a filed Check that was dropped, one unclear referent in a Check) and three format notes, none blocking.

## C01 — The Locator lines of 3.1 and 4.3 name library declarations that prove only part (b); part (a) has no counterpart in the library and the lines do not say so

A reader who opens the library at these locators to find the statement for an arbitrary function g of the total cost with values in a commutative ring will not find it. The Conventions say that a Locator line names the declarations that prove the statement of its section, and 3.2 and 7.4 say explicitly what is "written here". In the library, the refinement theorem (OAI26lib line 160–167 of D/GrammarProject.lean, `Refines.value`) and the regrouping theorem (the same file, line 440–455, `Deck.bundle_eq`) are stated for bundle values of a cost gate only, that is for g = κ_φ(j, ·) with real values.

The smallest change: add to the Locator line of 3.1 and of 4.3 a clause such as "the library states (b); (a) is written here, by the same route", as 3.2 does for its (b).

## C02 — The second half of the Check filed with the zipper is not carried, and it is the only test of two window types at once

The filed text, §6 (board issue 40785), has a Check in two halves: the exhaustive count on single two-vertex windows, which 6.1 carries, and a random test on families of one or two connected windows. The package's own report records the second half as not carried. It is a Check and not a statement, so nothing stated is lost; but the exhaustive half has one window type in every case, so nothing in 6.1 tests that balance forces whole windows when records of two types are mixed, which is the case 12.3 uses.

I recomputed it: on 600 random families of one or two window types (connected windows on one or two vertices, at most two ports, port sockets over two keys), all 12,510 multisets of records with multiplicities at most 2 satisfy "balanced if and only if every window occurs whole and the port sockets of the type multiset are balanced"; 2,486 of them are balanced. The smallest change: restore the filed sentence in the Check of 6.1 with the numbers of a run the author makes, or with a small explicit two-type instance.

## C03 — In the first Check of 12.3, "the proviso" has no stated referent

The sentence "The proviso matters for a cap K ≥ 2" follows three clauses, none of which is called a proviso. From the example that follows ({r, r} is a descriptor when K ≥ 2, and an alternative for it gives a tag whose old multiset has two roots), what is meant is the clause "and no alternative to any other descriptor". I checked the example: the two-vertex window with both vertices at the terminal 0, the ports 1 paired and no port satisfies every condition of a layout (the sockets (1, 1) at the paired darts are their own reverses, the open lift along the empty list is the zero flow), so the mathematics is right. The smallest change: "The clause that no other descriptor has an alternative matters for a cap K ≥ 2: …".

## N01 — "the planned roadmap", "a planned part"

The Summary, the Downstream consumers and the Scope call DivisorClassesOnSurfacesOverFiniteFields and NoPatchRuleByDiagonalizationPartVIII "planned". Both exist as roadmaps under review, and the word dates the text; naming them without it would stay true.

## N02 — One line of `Suggested.lean` is over 100 characters

Line 176, in `PortMap.induce` (106 characters).

## N03 — The `*Needs:*` line of 7.4 carries a remark

"(for the comparison only)" on the `*Needs:*` line of 7.4 is a remark, and the three sections it qualifies are not prerequisites of the route. The citations are the filed ones and all three roadmaps are on main, so nothing is held back; the author may prefer to keep them in the Comparison paragraph alone, where they already stand.

## Verified sound

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean` from the content repository: exit 0, nine warnings, all "declaration uses `sorry`" (lines 284, 321, 412, 470, 491, 546, 629, 710, 727). No `set_option`, no sorried `def`, `instance` or structure field; the one proved term is the involution of `PortMap.induce`. 70 declarations; each of the 70 names occurs in the README in code font, and every code-font name in the README that is this roadmap's own is declared (the field `CutDeck.LayoutChoice.layout` included). I compared the elaborated types with the README statements: no declaration has lost a binder; the finiteness of records is carried explicitly as `[Fintype R]` where a statement needs it.

**Padding probe.** Each of the nine sorried theorems tried with `rfl`, `simp`, `infer_instance` and `exact?` on a scratch copy: nine failures each time. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (README Summary) against `Suggested.lean`: unique lifts, 2.4 (`UnweightedKit.Proj.existsUnique_config_map_eq`) and 3.1(a) (`KitWithHeat.finsum_eq_of_refines`); factorisation, 7.2 (`IsGluedMap.closedPartitionFunction_eq_sum_boundaries`), 7.4 (`PortMap.closedPartitionFunction_eq_sum_blocks`) and 4.2(b) (`Deck.aggregateWeight_eq_closedPartitionFunction`); the zipper, 6.1 with 6.2(a) (`Zipper.balanced_iff`); catalogs, 10.1(b) with 10.3 (`CutDeck.existsUnique_sum_descriptors`), 12.3 (`CutDeck.Catalog.assemblyCondition`) and 13.1 (`CutDeck.Catalog.bijOn_expansion`). All statable, all stated, none through a stand-in.

**Sampled sources.** Read in the library's text at commit 25d68c0 and found to state what the section states:

- 0.3: D/DiskWindow.lean (`Window`, `Subs`, `glue`, `terminals`, `flip_stub`, `flip_other`, `flip_term`), OAI26lib (DiskWindow) line 28–127.
- 1.1: D/GrammarKnit.lean line 34–128 (`Knit`, `roots`, `Valid`, `Cfg`, `cost`, `Valid.nonempty`, `Valid.sound`, `Valid.exists_match`, `Valid.sock_inj`, `Valid.inj`, `Valid.nodup`, the `Fintype` instance); mass at D/GrammarProject.lean line 35.
- 2.1, 2.2: D/GrammarProject.lean line 39–93 (`Proj`, `matches_of`, `bal_of`, `cost_map`, `mass_map`, `roots_map`, `exposes_map`, `valid_iff`, `cfg`).
- 3.2: line 175–255 (`code_one`, `code_two`, `SameMatches`, `Socket.recode` with the bounds 16·#X and 8·#P, `match_iff`); 3.2(b) follows from `code_two` with 2·#D and 2·#D_P values, as the section says.
- 3.3: line 260–297 (`trim`, `card_trim_key` with 8·#R, `same_trim`, `trimRefines`).
- 4.2: line 361–410 (`weight`, `lift_weight`, `weight_eq`).
- 5.3: D/GrammarZipper.lean line 86–160 (`Fits`, `Inside`, `flip_out`, `embedStub_injective`, `stub_bijective`, `inBal_boundary` for finite I, `match_glue_iff` for any I).
- 6.1: line 180–281 (`rows`, `Key`, `external`, `socket`, `sock`, `socket_stub`, `inside`, `socket_unique`, `count_eq`, `leader`, `pack`, `pack_flat`, `flat_pack`).
- 7.3: line 456–464 (`deck_factor`), with `Boundary`, `card` and `factor` at line 367–453.
- 8.1, 8.2: line 473–590 and 599–662 (`valid_obs`, `terms_zero`, `Valid.terms`, the three `_bind` lemmas, `card_le_mass` with 0 < q; `finite_card_list`, `finite_card_soup`, `card_lists`, `card_soups`).
- 9.3: D/GrammarReplace.lean line 118–142 (`card`, `small`, `k_le`, `size_pos`, `terms_zero`, `k_pos`, `card_desc`).
- 11.2, 11.4: line 357–448 (`Exhibit`, `inj`, `tab`, `tab_unique`, `disk`, `realized`, `panel`, `stubs_inj`, `size`, `parts`, `terms`, `mass`, `cost`, `data_card`, `Desc.value`, `Exhibit.weight`).

No locator was flagged by the author as unverified.

**Adversarial table** (sampled targets, headlines and the targets a correction touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 (M6) | P = {1,2,3}, s = ((a,b),(b,a),(c,c)), a ≠ b; s = ((a,b),(b,a),(a,b)) | first: (a,b), (b,a), (c,c) once each, swap-invariant, only 1↔2 with 3 fixed fits; second: (a,b) twice, (b,a) once, no involution | true both directions | none |
| 0.3 | one window without ports; a port fixed by ψ; I = ℕ of one-vertex windows | glued map equals the window; fixed port stays a stub; disjoint union infinite, not connected, no chain 0→1 | true | none |
| 1.1 | one-record kit (sockets (0,0),(1,1),(2,2),(3,3), terminal 0, bit 1); {r, r}; μ_0 | flow exposed on ((v,0)) is 0, both areas 0, panel; {r} configuration at x = 1 only; {r,r}: two roots, two darts with (0,0), not connected; μ_0 of heat-0 record = 0⁰ = 1 | true | none |
| 2.1 | u with sockets (7,7),(5,6),(6,5),(8,8) mapped to r | flow 0, a, −a, 0 with total area wedge(a, −a) = 0; (5,6) = swap(6,5) but (1,1) ≠ swap(2,2) | incompatible, as the Check says | none |
| 2.2, 2.4 | two-state deck over the one-record kit | two configurations of the full kit at x = 1, both mapped to {r}; two lifts on the one-vertex map | π_* onto, not injective; hypothesis fails | none |
| 3.1(a) | the same, weights 1, g ≡ 1 | 2 over the full kit, 1 over L | bijectivity needed | C01 (locator only) |
| 3.2 | D = 4·#X slots, D_P = 4·#P; one record with keys 0…7; merge of c and d | 2·4#X + 2·4#P ≤ 16#X; 2·4#P = 8#P; eight codes 0…7; after the merge the map pairing the ports 2, 3 realises | true; bounds are those of `Socket.recode` | none |
| 3.3 | one-record kit with keys ℕ | trimmed keys {0,1,2,3}, 4 ≤ 8 | true | none |
| 4.2 | state weights 1, −1; second state with (0,1) at the stub port 2 | 1 − 1 = 0 with two configurations above; (0,1) ≠ swap(0,1) at a stub, so the sum is 1 and not 2 | true; converse of (a) fails as said | none |
| 4.3 | I empty; the cancelling deck | both sides g(0); 0 = 0 | true | C01 (locator only) |
| 5.3 | one-vertex window, port (v,0), sockets (a,b),(b,a),(c,c),(c,c) | multiset swap-invariant; port values {(a,b)} not; "a is a key" holds at (v,0) and (v,1) | (ii) needs P to mark exactly the ports | none |
| 6.1 with 6.2(a), `Zipper.balanced_iff` | all 664 connected port maps on two labelled vertices (764 involutions of 8 darts minus 10² without a cross pair), ≤ 2 stubs as an unordered set of ports, 4 sockets per port; then 600 random two-type families | 32,920 cases, 59,976 balanced multisets, 0 with unequal multiplicities; two types: 12,510 multisets, 2,486 balanced, the equivalence holds in both directions in all | true; the README's three numbers reproduce exactly | C02 |
| 7.1 | involutions of ≤ 5 ports, l ≤ 2 | 1 + 1 + 2 + 4 + 10 + 26 = 44 involutions, × 3 = 132 cases; fixed port 2^l values (h, h), two-orbit 2^(2l) | true | none |
| 7.2 | random glued families of ≤ 3 windows on 1–2 vertices, messages in {0,1}², weights in {−1,0,1}, wirings with fixed points, l = 1 (the Lean form, legs at the ports); I empty | both sides equal in every case of 400 trials, 102 nonzero; empty family 1 = 1 | true | none |
| 7.3 | composition of 4.2(b) and 7.2 | `deck_factor` is `weight_eq` then `factor` | true | none |
| 7.4 | 3,714 random maps on ≤ 4 vertices with ≤ 3 blocks, connected or not, ≤ 6 crossing darts (the Lean form with the induced maps and their crossing darts as legs); two vertices with (1,1) across and M = {(0,0)} | both sides equal in all, 66 nonzero; 1 against 0 when M omits (1,1); an empty block contributes the empty product 1 | true; M must contain the crossing messages | none |
| 8.1 | heat-1 record at q = 0; one-record kit | μ_0 = 0 < 1 = #m; obs = {(0,1)} | (d) needs q ≥ 1 | none |
| 8.2 | a = 2, n = 2; n ≤ 1; a = 0 | lists 1 + 2 + 4 = 7, multisets C(4,2) = 6, bound 9; Σ_(j≤n) a^j = (a+1)^n exactly for n ≤ 1 or a = 0 | true | none |
| 9.3 | K = 0 | size ≥ 1 > 0, no descriptor, bound (#R + 1)⁰ = 1 | true | none |
| 10.1(b) with 10.3 | one-part cut deck; K ≥ 2 with {r, r} | {r} = Σ{d} only; {r, r} is a descriptor but Σ{{r,r}} has two roots, no configuration | consistent with uniqueness | none |
| 11.2, 11.4 | one-part exhibit; two parts with one port each | no port, one boundary, w = closed partition function of the one-vertex map; Σk = 2, bound 2a ≤ #c | true | none |
| 12.3 | terminal window T glued to W (ports 2,1,0) and to W′ (ports 0,1,2) | with W: area(a,b,c) + area(c,b,a) = 0, a panel; W: total area −area(l), no open lift; with W′ and a = (1,0), b = (0,1), c = (−1,−1): area(a,b,c) = 1 − 1 + 1 = 1, total 2 ≠ 0 | the open lift of a layout is needed, as said | C03 |
| 13.1 | one-part catalog with n alternatives; n = 0 | n choices, n configurations over {r}; empty to empty | bijection | none |

**Library declarations opened at the pin.** `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `Multiset.count_map` (`Mathlib/Data/Multiset/Filter.lean`), `Multiset.nodup_map_iff_inj_on` (`Mathlib/Data/Multiset/MapFold.lean`), `Equiv.ofFiberEquiv` (`Mathlib/Logic/Equiv/Basic.lean`), `Equiv.sigmaFiberEquiv` (`Mathlib/Logic/Equiv/Sum.lean`), `Fintype.prod_sigma` with its additive form (`Mathlib/Data/Fintype/BigOperators.lean`), `Fintype.prod_equiv` with its additive form (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`), `Fintype.prod_sum` (`Mathlib/Algebra/BigOperators/Ring/Finset.lean`), `Finset.sum_comm` (additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`), `Multiset.toList` (`Mathlib/Data/Multiset/Basic.lean`), `Nat.card` (`Mathlib/SetTheory/Cardinal/Finite.lean`), `finsum`, `Set.BijOn`, `Relation.ReflTransGen`: all present. Duplication by object: the pinned Mathlib and Tau Ceti have no port maps, sockets, local rules of this kind or zippers; the three same-name leads (`Balanced` of locally convex spaces, `Small`, `Alternative`) are other objects. The partition functions in Tau Ceti's Gibbs files are those of lattice specifications, not of port maps.

**Supplier citations** (every `*Needs:*` item citing another roadmap; NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII and PlanarPricesInPositiveCharacteristic read at the heads of the open pull requests that add them, the three comparison roadmaps on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2, 0.3, 1.1, 1.3, 2.2, 2.3, 3.2, 4.1, 5.1, 5.2, 6.2, 9.1, 10.2, 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i), (a)(ii), kits with heat, the assembly condition, decks, full kits, (b) |
| 1.1, 1.2, 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows, disks, open lifts along any list, panels with b terminals for every b |
| 1.1, 3.1, 4.2, 4.3, 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, costs, weights, κ_φ, bundle values, no repeated record, at most 2^k configurations |
| 4.2, 7.1, 7.2, 7.4, 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition functions with legs and closed |
| 9.1, 10.1, 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K, K = 0 allowed, names not injective |
| 10.1, 11.1, 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) and (SR) as named statements |
| 0.2, 0.3, 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renaming with transfer of flows, areas, disks, open lifts, panels; joins, (b), (c) |
| 0.3, 12.1, 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued maps, (a) for a finite family |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d): every panel is limited by 0 |
| 7.4, 10.1, 11.1, 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | induced maps, connected partitions, sparseness, (a) open lifts, (b) sparse minors |
| 7.4 | TemperleyLiebOperatorAlgebras §1.6 | yes | yes | the ice-model comparison; comparison only |
| 7.4 | LowRankRandomizedAndTensorApproximation §6.1 | yes | yes | tensor trains and cut ranks; comparison only |
| 7.4 | MeanFieldAndBeliefPropagation §2.2 | yes | yes | belief propagation exact on trees; comparison only |

The definitions restated in `Suggested.lean` agree with those the suppliers' own Lean files give for the same notions (`PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `IsPanel`, `IsConnectedPartition`, `arcs`, `LocalRule`, `LocalRule.Small`, `partitionFunction`, `sockets`, `Balanced`, `Realises`), each in its own namespace, so no fully qualified name is declared twice.

**Dependency check.** Output: `depcheck: 87 roadmaps, 352 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The three suppliers that are not on main stand before this roadmap in the merge order; the three comparison roadmaps are on main.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization; NoPatchRuleByDiagonalizationPartII; PlanarPricesInPositiveCharacteristic` and `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all clear).

**Completeness.** Every section has a `*Needs:*` line and a Locator; every layer ends with its dependencies; the Checks I evaluated (all those in the table, and those of 0.2, 5.1, 5.2, 6.2, 9.1, 9.2, 12.1) are true and each separates the statement from a named wrong variant. No machine path, pull-request number, date or hand-off note in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.CO"` and `core = true`, which fits. `additions.json` is empty and no supplier addition is made; no gap is left.

**Duplication and overlap.** The audit closes with the line below.

Overlap check: read NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI and NoPatchRuleByDiagonalizationPartIV (the lists of roadmaps on main and by results are empty); port maps, flows, panels, cuts, local rules, sockets, kits and decks are owned by NoPatchRuleByDiagonalization, renaming, joins, windows, glued maps and substitution by NoPatchRuleByDiagonalizationPartII, and both are cited; unweighted kits, projections, refinements, cut decks, descriptors, exhibits and catalogs are owned here, and NoPatchRuleByDiagonalizationPartVIII cites them from here by section; nothing is owned twice.

Downstream use: the route of the input (I2_φ) in NoPatchRuleByDiagonalizationPartVIII, 26 distinct citations of this roadmap: configurations and masses → 1.1; projections and unique lifts → 2.1, 2.2(b), 2.4; refinement of bundle values → 3.1(b); recoding → 3.2(a), 3.2(c); trimming → 3.3; full kit, aggregate weight, regrouping → 4.1, 4.2(a), 4.3(b); transfer and counts → 5.1, 5.2; boundaries → 7.1; observations and counts → 8.1(d), 8.2(iii); cut decks and descriptors → 9.1, 9.2, 9.3; exhibits → 11.1(a), 11.4; catalogs → 12.1, 12.2; choices → 13.1. Every cited label exists here with the statement cited.

Downstream use: the failure of the patch rule (NoPatchRuleByDiagonalization §5.2) through (I2_φ) of its §4.3, 2 clauses: the named input → NoPatchRuleByDiagonalization §4.3; its route → NoPatchRuleByDiagonalizationPartVIII, on the sections above.

Filed text: 13 numbered sections and the Conventions (M1)–(M5) compared with board issue 40785; departures: none. Statuses are carried ("Route detail: in full"; "Given (OL)" and "Given (SR)" where filed, with the unconditional forms added beside them); the citations of Parts I and II follow those texts to the sections they have now. One half of a filed Check is not carried (C02).

## Not verifiable

- The counts of the random Checks of 3.2 (2,000 systems), 7.2 (400 families, 95 nonzero) and 7.4 (2,100 maps, 111 nonzero) depend on the author's random draws and cannot be reproduced to the digit. I ran my own draws for 7.2 and 7.4 (table above) and the identities held in every case; the bounds of 3.2 are those of the library's `Socket.recode`.
- The library was read as text and not built; that its declarations have closed terms is the filed status and is not something this review can certify.
- The unconditional forms 10.1(b), 11.1(b) and 11.3(b) rest on PlanarPricesInPositiveCharacteristic §2.2(a) and (b), which that roadmap states with an outline of the library's route; I checked the statements, not their proofs.

Source independence: 24 passages compared with 1 source, none shared; largest share OAI26lib, 42 of 43 Locator lines (the 43rd, of 7.4, says the library has no counterpart); contents compared with the files and section comments of OAI26lib: independent, the order being the filed numbering and forced by the dependency lines except for Layer 3 against Layer 4 and the place of Layer 8, and the layers do not match the library's section comments one to one.

Research link: README and OAI26lib (OpenAI, 2026): these finite identities on records with sockets are the tools of the compression round in the diagonal argument against the patch rule, which the README connects, given named inputs, to divisor classes on surfaces over finite fields, function-field BSD, and zeros, rank and Ш. No refereed source; rests on the README and the library's text.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline except 7.4, an elementary regrouping of the library's factorisation written here. Field: finite combinatorics, in scope. No author name matches the pull request's. Lowest rung: Mathlib multisets and finite sums.

## Source issues

- none

## For the human reviewers

- Licence: the structures `CutDeck`, `Layout`, `Exhibit`, `Catalog` and `Deck` of `packages/NoPatchRuleByDiagonalizationPartVII/Suggested.lean` share their names and several field names (`name`, `part`, `peer`, `guarantee`, `rule`) with D/GrammarReplace.lean and D/GrammarProject.lean of openai/math, which is Apache-2.0; statements and binders are rewritten.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6efbfc2989fbe5472e224dbd06a21e5191098d45", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
