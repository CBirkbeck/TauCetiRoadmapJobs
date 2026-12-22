<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42239#issuecomment-7936734995 -->
Review (codex) of 8cafdb6

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source (OAI26lib, across its named files), with no non-mathematical prose copying found; largest share OAI26lib, 42 of 43 Locator lines (7.4 identifies a related case but supplies its own route). Contents compared with the formal files' section headings: mathematical dependencies explain the progression from projections to fibres, gluing to zipper factorisation, and descriptors to expansion; no source-chapter plan identified. The source is a library, without a book table of contents.

**Research link:** The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in the compression step of the diagonal no-patch argument, which the README connects through planar tensor prices to divisor classes and function-field BSD, and through the dyadic route to zeros, rank and Ш. This records the stated research connection, not independent certification of those end results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal library carrying these notions and headlines. The field is finite combinatorics. The source declarations above establish the coverage; the added generalisations are finite reindexing identities. The library connection starts with native multisets and finite sums. No refereed venue is claimed for OAI26lib.

1. **F01** (P2) Preserving the matching pattern does not require eight codes in the proposed sharpness example.

   The Check of 3.2, in `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`, line 318, and its description as a tight bound at line 341 confuse an injective encoding of keys with the weaker conclusion actually stated. Take the four sockets (0,1), (2,3), (4,5), (6,7), with P true. None of the sixteen ordered pairs of slots matches by reversal. Replacing every socket by (0,1) also gives zero matching ordered pairs and uses only two keys, both below 2. Thus the example cannot establish the necessity of eight codes. The same assertion occurs in the tests of target 3.2 in `packages/NoPatchRuleByDiagonalizationPartVII/design/plan.json`.

   Keep the example, but say: “An encoding injective on the eight occurring keys uses eight distinct codes; the construction can assign them 0 through 7.” Describe it as a Check of the injective construction, not sharpness of the matching-pattern bound. This wording holds for the original eight-key example and does not exclude the two-key matching-pattern encoding.

2. **F02** (P2) Gluing an arbitrary family requires a port-map carrier beyond the supplied finite maps.

   The definition and parts (a)–(b) of 0.3, at lines 87–94 of `packages/NoPatchRuleByDiagonalizationPartVII/design/README.md`, quantify over I without finiteness; only (c) imposes it. The inherited maps are finite: `packages/NoPatchRuleByDiagonalization/design/README.md`, line 22, says that vertex sets of maps are finite, and its Layer 2 opening, line 143, defines the involution on the darts of a finite set. For I = ℕ, take a one-vertex, terminal-free window with four stubs and no ports at each index. The family satisfies every stated input of 0.3, but its disjoint union has infinitely many vertices, outside that supplied carrier. The unrestricted family in 10.2 has the same interface issue. This is a carrier problem, not a failure of the involution formula.

   State explicitly the general port-map carrier on arbitrary vertex sets in 0.3, with its involution and finite-path connectivity, and identify its finite instances with the supplier's maps. Keep finiteness where total areas, panels and configurations require it. This preserves the source's generality: OAI26lib, D/Map.lean, `Map` (lines 35–37), has no finiteness field; D/DiskWindow.lean, `glue` and `glue_preconn_iff` (lines 103–131), also leave I unrestricted. For the witness above the enlarged carrier contains the identity involution on ℕ × Fin 4; both connectivity conditions are false, since indices 0 and 1 cannot be joined. Update target 0.3 of `design/plan.json` consistently.

**Summary.** Changes are needed to the claimed sharpness of the recoding bound and to the carrier used for gluing an arbitrary family of windows. The fifteen seeded source targets were compared with the formal source at the recorded commit; the dependency checks pass. There is one small correction and no format notes.

## C01 — “To” would avoid suggesting that the full-kit projection is surjective.

In 4.1(a), line 357, and the ownership list, line 996, write “to its deck” instead of “onto its deck.” Section 2.1 explicitly defines projections without surjectivity, so this is terminology rather than a new mathematical requirement. For the one-record structural deck with an empty state set, the full kit has zero records and the deck has one: its record projection is not onto. OAI26lib, D/GrammarProject.lean, `Deck.proj` (lines 340–346), likewise contains no surjectivity assertion.

## Questions for the author

The formal-statements paragraph at line 28 promises ten headlines by restating the whole chain from port maps to catalogs as simple definitions. Before the package stage, which headlines need only a few simple definitions at the pins, and which require the missing theory? In particular, `Catalog.output` constructs a deck using the assembly theorem. The eventual acceptance file must not rebuild that theory as a long encoding merely to make every headline appear. No Lean file exists here on which to decide that question by elaboration.

## Verified sound

Read all 43 numbered design sections, their routes and Checks, the plan, and the thirteen numbered sections of the filed specification. The verdict is based on the two findings above; source text was read, not executed. No prior review or maintainer review notes were supplied. The self-owned windows work in Layer 0 implements the ownership specified for this design; it is not an unresolved supplier request.

The following source comparison uses OAI26lib at commit 25d68c0. Line numbers identify the extraction of the named file, not pages; these are Lean sources without printed page numbers. All fifteen sampled locators exist. Source theorem directions that use an inverse equivalence were compared as equivalent statements, not mistaken for identical arrow conventions.

| Sampled target | Source file, declarations and extraction lines | Hypotheses and result |
|---|---|---|
| 0.1 | GrammarSocket, tab through tab_sigma, 36–132; inBal_tab, 236–242 | Finite domains, injectivity in M4, reversal involution; supports M1–M6. M2 uses the inverse of the source's equivalence. |
| 0.3 | DiskWindow, Window, glue, flip_stub, flip_other, flip_term, glue_preconn_iff, 21–33, 103–131 | Nonempty finite windows, distinct fixed ports and terminal separation agree; DiskBasic, join and totalArea_sigma (280–353), supplies the partner formulas and finite sum identity; arbitrary-family carrier issue R02. |
| 1.1 | GrammarKnit, Knit, Valid, Valid.sound, Valid.inj, Valid.nodup and configuration finiteness, 34–128 | Positive b, finite records and assembly condition agree. Mass is GrammarProject, 34–36. |
| 1.2 | GrammarKnit, roots_eq_of_panel, 130–134 | Terminal 0 uses positive b; panel supplies its unique vertex. |
| 2.1 | GrammarProject, Knit.Proj, 39–47 | All four preserved data and reversal compatibility agree; no surjectivity. |
| 2.3 | GrammarProject, Proj.equiv_fiber, 97–125 | Finite V, a configuration tabulated by f, matching G; exact fibre and lifting equation. |
| 3.3 | GrammarProject, trim, card_trim_key, same_trim, trimRefines, 260–297 | Restricts keys to their range, bounds by eight times record count, identity on records. |
| 4.1 | GrammarProject, pair_swap, Deck, full, proj, match_full, 302–356 | Cheap state weights and paired sockets agree, including stubs. |
| 5.1 | GrammarZipper, Map.Match.transfer, 44–59 | Equal multisets, matching maps, injective sockets and panel hypothesis all retained. |
| 5.3 | GrammarZipper, Inside, inBal_boundary, match_glue_iff, 93–165 | Reversal-invariant marker must hold exactly on ports; finiteness in boundary balance retained. |
| 8.2 | GrammarZipper, finite_card_list, finite_card_soup, card_lists, card_soups, 599–667 | First two explicitly prove finiteness; latter two state Nat.card bounds, and their injective encodings also establish finiteness. |
| 10.3 | GrammarReplace, id_injective through unique, 296–352 | Configuration hypothesis retained; descriptor nonemptiness and leaders establish uniqueness. |
| 11.2 | GrammarReplace, Exhibit.valid through cost, 378–418 | Exhibit contains finite indexing, flattening equation and fitting wiring; all identities agree. |
| 11.3 | GrammarReplace, Exhibit.bound, 420–432 | Source assumes SparseGenus; 11.3(a) retains it, and (b) separately invokes the supplier theorem. |
| 12.1 | GrammarReplace, Alt, Catalog, J, Tag, win, 463–499 | Substitution, observations, cheap weights, heat, exponent and finite alternative counts agree. One-based labels merely relabel Fin n. |

Adversarial computations follow. Write r for the one-record kit of 1.1, d = {r} for its descriptor, and choose charge 3 and heat 1 when a numerical cost or mass is needed. Empty families and empty multisets are distinguished from configurations, which require one root. These tests supplement the inspection of hypotheses and routes; they are not proofs by testing.

| Statement | Instances tried | Values computed on both sides | Result / change |
|---|---|---|---|
| 0.1 M1–M3, M5 | Empty domain; f=(x,y), g=(y,x); p(y₁)=x,p(y₂)=y | Empty tabulation = 0, card = 0; both nonempty multisets {x,y}; e=(2,1); lifted g=(y₁,y₂), image (x,y), fibre sizes (1,1) | Pass |
| 0.1 M4 | f constant, g=(y₁,y₂), g′=(y₂,y₁) | Images equal; both multisets {y₁,y₂}; g(1)=y₁ ≠ y₂=g′(1) | Injectivity necessary |
| 0.1 M6 | ((a,b),(b,a),(c,c)), a≠b; replace last by (a,b) | Reverse multiplicities (1,1,1) agree, one fitting involution; second multiplicities 2 versus 1, zero fitting involutions | Pass |
| 0.2 | e(1)=v,e(2)=u; pair (u,1),(v,3) | Renamed pair (2,1),(1,3); inverse renaming recovers original pair | Pass |
| 0.3 | Empty family; singleton without ports; countably many singletons | Empty connectivity predicates both true; singleton both true; countable case both false but vertex cardinality infinite | R02 |
| 0.4 | Two-vertex Check with a=(1,0),b=(0,1),c=(−1,−1) | area(a,b,c)=1; reversed area=−1; old total 0=terminal area; new total 2≠0 | Open lift condition necessary |
| 1.1–1.3 | {r}, {r,r}, 0 | Roots 1,2,0; valid at x=1 only for {r}; μ₁({r})=1, μ₀({r})=0 for heat 1; terminal count 1 | Pass |
| 2.1 | Sockets (7,7),(5,6),(6,5),(8,8) sent to r | Reverse test at ports 1,2: true upstairs, false downstairs; wedge(a,−a)=0 | Incompatible map correctly rejected |
| 2.2–2.4 | Full kit with two identical message states | Lift set size 2 = fibre size 2; image set size 1; costs 3=3 and μ₂=2=2 per lift | Fibre bijection true; unique-lift premise fails |
| 3.1 | Identity refinement; two-to-one projection, g=1 | Identity sums 1=1; non-bijective sums 2≠1; empty-family sums g(0)=g(0) | Pass |
| 3.2 | Four disjoint non-self-reverse sockets; constant recoding (0,1) | 0 of 16 matching ordered pairs before and after; eight original keys, two recoded keys | R01 |
| 3.3 | r with key set ℕ | Used keys {0,1,2,3}: cardinality 4≤8; one configuration before and after | Pass |
| 4.1 | Empty state set; one state with non-self-reverse message at stub 2 | 0 full records versus 1 structural record; stub test false before and after pairing sockets | C01 |
| 4.2 | Two states of weights 1,−1; then one invalid stub state | Aggregate 1−1=0=closed sum; second example aggregate 1=closed sum, versus 2 unmatched states | Pass |
| 4.3 | Cancellation deck; empty family | Left 1+(−1)=0, right 0; empty left=right=g(0) | Pass |
| 5.1 | Repeated self-reverse socket at ports 0,1 | Same multiset {r}; all-stub map panel=true, map pairing 0,1 panel=false | Distinctness necessary |
| 5.2 | Socket appears at two ports; two copies of record | Socket multiplicity 4 versus record multiplicity 2 | Unique-slot premise necessary |
| 5.3 | One window, sole port 0; sockets (a,b),(b,a),(c,c),(c,c), a≠b | Full counts (1,1,2) balanced; boundary reverse counts 1 versus 0 | Exact marker premise necessary |
| 6.1 | Exhaustive two-vertex windows, ≤2 ports, two external keys, multiplicities 0–2 | 664 connected maps; 32,920 socket cases; 59,976 balanced multisets; in each, multiplicity at vertex 0 = at vertex 1 | Independently recomputed; agrees |
| 6.1–6.2 | Two disconnected vertices, no ports; repeated type | Multiplicities (1,0) balanced but not whole; repeated type gives identical internal socket at two distinct copy darts | Connectedness and injectivity needed |
| 7.1 | One fixed port, one paired orbit, l=1; empty boundary | 2·4=8 boundaries =2³, upper bound 2⁶=64; empty count 1=2⁰; 132 small involution/width cases | Pass |
| 7.2 | One no-port window, valid state weight −1; empty family | Closed −1 = single boundary contribution −1; empty left=right=1 | Pass |
| 7.3, 11.4 | One-part deck with weights 1,−1 | Aggregate 0 = sole-boundary value 0 | Pass |
| 7.4 | Two vertices joined at port 0, message (1,1), weight 1, separate blocks | With M={(1,1)}, 1=1; with M={(0,0)}, closed 1 versus boundary sum 0; empty V gives 1=1 | Message containment necessary |
| 8.1 | {r} heat 1; empty multiset | obs({r})={(0,1)}, terminal count 1=b; μ₀=0<1, μ₁=1; empty observations and all additive statistics 0 | q≥1 necessary |
| 8.2 | Alphabet size 2, n=2; alphabet empty; n=0 | Lists 1+2+4=7≤9; multisets 1+2+3=6≤9; empty alphabet/n=0 counts 1=bound 1 | Pass |
| 8.2(ii)–(iii) | Two singleton alphabets, total size ≤1 | Families 3≤3³=27; n=0 gives 1≤3²=9 | Pass |
| 9.1–9.3 | One part, K=1; cap 0 | size 1, ports 0≤4, descriptor count 1≤2; K=0 gives 0 descriptors≤1 and 0 configurations | Pass |
| 10.1–10.3 | One-part configuration | Σ{d}={r}; part count 1; only q with Σq={r} is {d}; q=0 flattens to 0 | Pass |
| 11.1–11.2 | Exhibit of {r}, no ports | size sum 1=1; parts 1≤1; terminals 1=b; μ₂ sum 2=2; cost sum 3=3; boundary size 0 | Pass |
| 11.3 | One part, rate 2; formal two one-port parts | 2·0=0≤1; second crossing count 2=port sum 2, bound reads 2a≤#c | Counts darts, not edges |
| 12.1 | Alternative of d with heat 1, exponent 7 and terminal bit 1 | obs={(0,1)} on both sides; size 1; μ₂=2; bit 0 gives unequal observations | Pass |
| 12.2–12.3 | n=2 alternatives of d; zero and two tags | Two output records; each singleton new/old has one root; empty has 0 roots, two tags have 2; τ(new(p))=p for all three sizes | Pass |
| 13.1–13.2 | n=0,1,2 alternatives; singleton chosen charge 3, heat 1 | Choice/fibre sizes 0=0,1=1,2=2; size 1=1, μ₂=2=2, cost 3=3; single matched state weight −1 gives −1=−1 | Pass |

Pinned library declarations opened: `Multiset.map_univ_coe`, `Mathlib/Data/Multiset/Fintype.lean:194`; `Multiset.count_map`, `Mathlib/Data/Multiset/Filter.lean:328`; `Multiset.nodup_map_iff_inj_on`, `Mathlib/Data/Multiset/MapFold.lean:456`; `Equiv.ofFiberEquiv`, `Mathlib/Logic/Equiv/Basic.lean:195`; `Equiv.sigmaFiberEquiv`, `Mathlib/Logic/Equiv/Sum.lean:236`; `Fintype.sum_sigma` via the additive declaration at `Mathlib/Data/Fintype/BigOperators.lean:151`; `Fintype.sum_equiv` via `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:731`; and `Fintype.prod_sum`, `Mathlib/Algebra/BigOperators/Ring/Finset.lean:308`. Also resolved `Finset.sum_comm` via the additive declaration at `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean:120`, `Multiset.toList` at `Mathlib/Data/Multiset/Basic.lean:32`, and `Nat.card` at `Mathlib/SetTheory/Cardinal/Finite.lean:42` (infinite types have value zero). These are cited inputs, not new ownership. In particular the multiset multiplicity lemma counts a filtered multiset, and the nodup lemma requires the original multiset to be nodup; the univ application supplies that premise.

Object searches in pinned Mathlib and Tau Ceti found no socket/kit/cut-deck/zipper carriers of this theory. The main-roadmap comparisons at TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2 were opened: they concern Potts/ice models, tensor-train cut ranks and tree belief propagation respectively, not arbitrary signed local rules on glued port maps. Their comparison-only role is appropriate.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation, EdgeSeparatorsOfMinorSparseGraphs and RankGapsOnThickCrossesPartII; shared local certificates, open lifts and sparse maps belong to PlanarPricesInPositiveCharacteristic §2.2; original finite port maps and local rules belong to ArithmeticTensorPricesPartII §8.1, with the wider interfaces in NoPatchRuleByDiagonalization §§2.1, 3.2–3.4; projections, zipper configurations and catalogs belong here. The other three scopes do not own those objects. No competing copy or dropped supplier id was identified. The base supplier is present as a board design, not missing altogether.

Supplier statements were read in `packages/NoPatchRuleByDiagonalization/design/README.md` and in `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md` at its open head 36ed10d (pull request 7654). The following rows cover each cross-roadmap Needs citation. “Yes” means that the mathematical input is present at that location; R02 concerns the additional infinite carrier, not existence of the cited section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 0.3 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 0.4 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, finite sums and coefficients. |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, finite sums and coefficients. |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Rules, smallness and partition functions. |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, finite sums and coefficients. |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, finite sums and coefficients. |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Rules, smallness and partition functions. |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Rules, smallness and partition functions. |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Rules, smallness and partition functions. |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps and theorems (a), (b). |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | Configurations, finite sums and coefficients. |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts, including cap zero. |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | Flows, panels; finite maps (R02 where applicable). |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts, including cap zero. |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR named hypotheses. |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps and theorems (a), (b). |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR named hypotheses. |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps and theorems (a), (b). |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | Cuts, including cap zero. |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | OL and SR named hypotheses. |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | Induced maps and theorems (a), (b). |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | Rules, smallness and partition functions. |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | Sockets, realisations, assembly and full kits. |

Dependency-check output:

```text
candidate: NoPatchRuleByDiagonalizationPartVII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalization (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 263 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against a2a5a2901b42 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline inventory: unique lifts and refinement invariance (2.4, 3.1), aggregate weights and regrouping (4.2–4.3), whole-window zipper (6.1–6.2), factorisation (7.2–7.4), unique descriptors (10.3), expanded-deck assembly and choices (12.3–13.2). There is no `Suggested.lean` at this design stage, so there are no sorried declarations on which to run a padding probe or a binder check. Elaboration: not available (this lane does not elaborate; no claim of a passing build).

Downstream use: unique-lift refinement, 5 clauses: projection and compatibility → 2.1; realised fibres → 2.3; unique lifts → 2.4; preservation of cost and weight → 2.2 and 3.1; arbitrary cost functional and bundle specialisation → 3.1(a)–(b).

Downstream use: factorisation, 5 clauses: windows and wiring → 0.3; finite boundary set → 7.1; small rules and open partition sums → NoPatchRuleByDiagonalization §3.2; product/sum identity → 7.2; arbitrary vertex partition and adequate message set → 7.4.

Downstream use: catalog replacement with accounting, 7 clauses: cut-deck guarantee → 9.1; descriptors and unique parts → 9.2–9.3, 10.1–10.3; finite exhibit and fitting ports → 11.1–11.2; substituting alternatives → 0.4 and 12.1; output assembly → 12.3; choice/fibre bijection → 13.1; sizes, masses, charges and boundary-summed weights → 13.2. The conditional OL/SR forms remain alongside their separately supplied unconditional forms. These clauses provide the mathematical interface requested by Part VIII; no claim is made that the entire interface is already present in Lean at the pins.

Filed text: 13 sections compared; departures: none.

## Filed text

Compared the filed text of board issue 40785 section by section. Status T1 is rendered as “Route detail: in full”; conditional claims keep their hypotheses. The changes of Part I numbering follow the base design's actual section contents. The Part II window material is supplied locally under the ownership instruction for this design, rather than treated as an upward dependency.

| Filed section | Design location | Disposition |
|---|---|---|
| §1 | 1.1–1.3 | reworded; finiteness strengthened by the cited base bound, original finiteness retained |
| §2 | 2.1–2.4 | reworded |
| §3 | 3.1(b), 3.2(a),(c), 3.3 | reworded; original forms retained beside generalisations |
| §4 | 4.1–4.3(b) | reworded |
| §5 | 5.1–5.3; window inputs 0.2–0.3 | reworded; supplier material moved down as instructed |
| §6 | 6.1–6.2 | reworded |
| §7 | 7.1–7.3 | reworded; comparisons retained at 7.4 |
| §8 | 8.1–8.2 | reworded |
| §9 | 9.1–9.3 | reworded |
| §10 | 10.1(a), 10.2–10.3 | reworded; conditional original retained |
| §11 | 11.1(a), 11.2, 11.3(a), 11.4 | reworded; conditional originals retained |
| §12 | 12.1–12.3 | reworded |
| §13 | 13.1–13.2 | reworded |

## Beyond the filed text

Layer 0 makes the multiset and window inputs explicit, including the involution form M6. Added generalisations are recoding on arbitrary slots (3.2(b)), arbitrary commutative-ring cost functionals (3.1(a), 4.3(a)), factorisation along any vertex partition (7.4), and the separately supplied unconditional forms in 10.1(b), 11.1(b), 11.3(b). Additional Checks include the false sharpness claim R01. These additions do not replace the filed theorem forms.

The five further wording comparisons were the substitution route (0.4 against DiskWindow, Subs.pull), the unique-lift route (2.4 against GrammarProject, bijective_cfg), refinement invariance (3.1 against Refines.value), aggregate weights (4.2 against weight_eq), and expanded-deck soundness (12.3 against GrammarReplace, sound_valid and sound). Their prose states the mathematical steps without copying the source docstrings.

Source independence: 20 passages compared with 1 source (OAI26lib, across its named files), with no non-mathematical prose copying found; largest share OAI26lib, 42 of 43 Locator lines (7.4 identifies a related case but supplies its own route). Contents compared with the formal files' section headings: mathematical dependencies explain the progression from projections to fibres, gluing to zipper factorisation, and descriptors to expansion; no source-chapter plan identified. The source is a library, without a book table of contents.

Research link: The README and OAI26lib (OpenAI, 2026) place these finite combinatorial identities in the compression step of the diagonal no-patch argument, which the README connects through planar tensor prices to divisor classes and function-field BSD, and through the dyadic route to zeros, rank and Ш. This records the stated research connection, not independent certification of those end results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal library carrying these notions and headlines. The field is finite combinatorics. The source declarations above establish the coverage; the added generalisations are finite reindexing identities. The library connection starts with native multisets and finite sums. No refereed venue is claimed for OAI26lib.

## Not verifiable

- Lean elaboration, inferred binder checks and one-tactic padding probes: not available in this lane; the reviewed design has no companion Lean file.
- The reported random trials in 3.2, 7.2 and 7.4 lack the seeds and full inputs needed to reproduce those particular counts. Their mathematical claims were inspected separately; the exhaustive zipper count and boundary-case count were recomputed above.
- The formal source was read at its named declarations, not built. Reading a proof term is not a claim that its complete imported development has been independently rebuilt.
- The base supplier was resolved against its board design. Its absence from the main/open-roadmap resolver is not absence from the board and is not a supplier-missing finding.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8cafdb647df8e57454171702d39ea25a4629de19", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
