# FIX-DESIGN-InterpolationAtRetainedPlacesPartV~3

This round repairs the design after the review REV-DESIGN-InterpolationAtRetainedPlacesPartV~2 of f589797. The review raised three findings (F01–F03, all P2), one small correction (C01) and one format note (N01). Its body also calls them R01–R03. Changed files:
- `packages/InterpolationAtRetainedPlacesPartV/design/README.md`;
- `packages/InterpolationAtRetainedPlacesPartV/design/plan.json`: the 4.21 statement, locator and prerequisites, and the two rewritten Checks.

`sources.toml` is unchanged. No layer, section number, target or proposed name changed.

## F01 (P2) — applied

Old → new. In 4.21(a), "a vector in X whose chip is off f lies in widen(X, f)" now reads "a vector u at a chip c lies in widen(X, f) whenever c ∉ f implies u ∈ X". Three further edits:
- the route of 4.21(a) gains the case split that proves the rule;
- the route of 4.22(a) now names the rule where it uses it;
- the locator names `holds_widen`.

Evidence. The finding holds.
- OAI26lib, Amb/Lighthouse/Shallows.lean, extraction lines 57–63: `holds_widen` has the hypothesis `c ∉ f → u ∈ₗ X` and concludes `u ∈ₗ z.widen X f`.
- OAI26lib, Amb/Lighthouse/DeepChart.lean, extraction line 55 (`seen.mono (fun _ => z.cfg.holds_widen)`): the library uses exactly this implication to pass from "eventually, cell ∉ f ⟹ color(i) ∈ X" to "eventually color(i) ∈ widen(X, f)". That passage is the backward step of 4.22(a).
- The old conjunctive clause gives nothing at a pixel on the flag. So the route of 4.22(a) had no input for that case. It now has one: the land is everything on the flag.

Pattern. I searched the README and the plan for every use of widen:
- 4.21(b) and its route: a volume bound, unaffected.
- The route of 4.22(a): repaired as above.
- The plan's 4.21 statement: it said only "widen" and now states the rule.

The route's case split uses transfer, so `HyperfiniteLengthCategories 2.5` joins the Needs line of 4.21, its Dependencies sentence and the plan's prerequisites. The filed §21(a) is carried again (Filed text, below).

## F02 (P2) — not actionable in this package: the five suppliers without an accepted design have open board design pull requests whose ids match every citation here, and ObstructionToMixingPartIII's design is accepted and in the board's merge order; accepting the other designs and ordering them before this one is the board's sequencing, and planning their statements here would re-plan filed sibling roadmaps

What changed here. The Conventions now cite ObstructionToMixingPartIII at the ids of its accepted design, beside HyperfiniteLengthCategories and RestrictionSpacesOfStationsPartII. Its layer scheme left the filed-text sentence, and its contract line says the same. A new Conventions bullet names three library names that the design of InterpolationAtRetainedPlacesPartIII writes otherwise:
- plain → bare (its 5.22(a));
- roof → top(v, r) (its 2.10(c));
- Hall → Ledger (its 5.26(c)).

Evidence. The review checked only this branch's board checkout, which predates the suppliers' designs.
- ObstructionToMixingPartIII. Board main (2c2e969, 2026-12-26) has `packages/ObstructionToMixingPartIII/design/` with `review.json` status "accepted", and `merge-order/ORDER.txt` line 636 lists it. Its §6.21 "The veto" has (b) the veto and (d) the goal.
- The other five each have an open `[Design]` board pull request with a README:
  - InterpolationAtRetainedPlaces: #46294 at 9069861;
  - InterpolationAtRetainedPlacesPartII: #46303 at 3a28fc4;
  - InterpolationAtRetainedPlacesPartIII: #46351 at 2d89fa8;
  - InterpolationAtRetainedPlacesPartIV: #46328 at 9a4306b;
  - SimultaneousArithmeticRealization: #45010 at 82ffd1f, #45034 at d96a925 and #45053 at 0a2018a, identical at the cited ids.
- A scratch script read every cited id and its clause letter from this README and checked both against those heads:
  - all 44 sections exist;
  - all 45 distinct cited clause letters exist (table below);
  - each design lists this roadmap among its consumers.

Why no edit settles the rest:
- What is missing is the five designs' acceptance and their place in the merge order. That is decided by their own reviews and the intake.
- Moving their statements here would contradict the filed text. Its "Owned elsewhere" paragraph gives runs, cables, axes, Starry, Colored and Hall to Part III, and OffBook, NilSale and the keys to Part II. It would also break the principle that another roadmap's plan is imported by name and section.
- No planned addition is needed, because each statement is in its owner's design. So `gaps` stays empty.
- The review itself says it does not ask for a supplier addition.
- The sibling InterpolationAtRetainedPlacesPartII settled the same finding the same way in its repair FIX-DESIGN-InterpolationAtRetainedPlacesPartII~2.

The citation form already carries the edges once the suppliers are ordered:
- A scratch merge order (this board's, with the six names appended) gives "checked as if placed after InterpolationAtRetainedPlacesPartIV", with 820 edges against 810 and 0 problems.
- The unsigned "Name k.n" ids are therefore read as supplier edges.

| supplier (head) | section | heading found | states what is used? |
| --- | --- | --- | --- |
| InterpolationAtRetainedPlaces (#46294) | 2.7 | Boxes of integers | yes: side(x), X(x); (a) log side(x) ≥ x; (b) the count of boxes |
| | 3.14 | Common denominators and twists | yes: Denom, twist |
| | 5.16 | Hearing, coefficient modules and blends | yes: panes, floor_D, dual, rays, hearing; (a), (b), (d) |
| | 5.17 | Posted tags; dispatch, solo and duo | yes: the duo law (d) |
| InterpolationAtRetainedPlacesPartII (#46303) | 1.1 | Views, stage data and soundstages | yes: (a) views; (b) soundstages, K0 ∈ ℝˢ with 10^12 ≤ K0 ≼ 1 |
| | 1.2 | Sceneries | yes |
| | 1.3 | Programs and productions | yes |
| | 1.9 | The canopy | yes: Canopy |
| | 2.15 | Provisions | yes |
| | 3.17 | Flyers | yes: flyers, fold, trim, tix |
| | 3.18 | Retail | yes |
| | 3.19 | Finite menus | yes: (c) Choreography |
| | 5.28 | Working hypotheses | yes: Provisions and ★Retail give OffBook; fold, master |
| | 5.32 | Nil sales | yes: NilSale |
| | 5.33 | Cards, cubes and carts | yes: Spot, Size, Handy |
| | 5.34 | Keys | yes: cubeKey, cardKey, cartKey |
| InterpolationAtRetainedPlacesPartIII (#46351) | 2.10 | The concert, the recital and the home objects | yes: (c) top(v, r), the library's roof |
| | 3.11 | Showpieces and the target | yes: (a) scope laws, (b) showpieces, (c) souvenirs, traceMask, (e) Premiere, (f) Delivered |
| | 3.12 | The premiere | yes: (b) Virtuosity, (c) the premiere theorem |
| | 4.15 | Cores, reach and the still bound | yes: (a) cores, for Safe |
| | 4.16 | Seats and quiet songs | yes: seats, aperture |
| | 4.18 | Released albums, the shortfall and the peak | yes: (a) Curtained |
| | 4.19 | Sharp masks | yes: (c) |
| | 5.20 | Panels and cues | yes: (a) panels, (b) the tuner |
| | 5.21 | Runs, cables and feeds | yes: runs, (d) Feed |
| | 5.22 | Bare reads and the size of images | yes: (a) Bare (the library's plain), (b) the image law |
| | 5.23 | Tapped reads | yes: (b) the tapped-map identity |
| | 5.24 | Axes and the section contract | yes: (a) axes, (b) Starry, (e) pairzones |
| | 5.25 | The cold contract | yes: (b) Colored, Guard |
| | 5.26 | The hot contract and the record of the contracts | yes: (a) boats, (b) Launch, (c) Ledger (the library's Hall) |
| InterpolationAtRetainedPlacesPartIV (#46328) | 1.3 | Radix packing and the entropy of a zip | yes: (c) the released blend |
| | 2.6 | The width rule and the scope law | yes: (d) Strip x gives Size x |
| | 2.11 | The sections theorem | yes |
| | 3.13 | Benches and late desks | yes |
| | 4.15 | Colours at a desk | yes: (c) Tight monotone in w |
| | 4.16 | Colours on a bench | yes: Short, Mild; (c), (d), (g) |
| | 4.17 | Readings along benches | yes: (a), (d) CardSound |
| | 5.26 | The cold-slot theorem | yes: Guard under PrismAPI, WAPI, OffBook |
| SimultaneousArithmeticRealization (#45010; same at #45034, #45053) | 2.8 | Stages and the register | yes |
| | 2.9 | Theaters and spaces | yes: theaters, units E and Z |
| | 3.15 | Voices, shows, houses and Audience | yes: (e) Audience |
| | 4.16 | Hosts and hospitality | yes: (a) Hospitality |
| | 4.17 | Scores and uniform fees | yes: (a) Uniform(K0) |
| ObstructionToMixingPartIII (accepted design) | 6.21 | The veto | yes: (b) the veto, (d) the goal |

## F03 (P2) — applied

Old → new. The Check "The order of the quantifiers" of 5.27, in the README and the plan, said the swapped form would let K0 be chosen from s. It now says three things:
- s.K0 is internal and need not be ★ of a real, e.g. ★(10^12) + ε;
- with ∀s ∃K0, injectivity of ★ lets K0 ∈ {10^12, 10^12 + 1} with ★K0 ≠ s.K0;
- so the hypothesis is false and the swapped form asserts nothing.

Evidence. The finding holds.
- OAI26lib, Amb/Budget.lean, extraction lines 45–61: `StageData.K0 : ℝˢ`, and `StageLimits.bound_K0 : 10^12 ≤ z.K0 ∧ z.K0 ≼ 1`.
- OAI26lib, Amb/Delivered.lean, extraction lines 18–20: the order is `∃ K0 : ℝ, 10^12 ≤ K0 ∧ ∀ s : Soundstage, s.K0 = ★(K0) → …`.
- InterpolationAtRetainedPlacesPartII 1.1(b) at its design head has K0 ∈ ℝˢ with K0 ≼ 1.
- If ★(10^12) + ε = ★K, then ★(K − 10^12) = ε is infinitesimal and nonzero, which a nonzero real's image is not.
- Injectivity of ★ on ℝ is the transfer of equality (HyperfiniteLengthCategories 2.5(a), accepted design).

No headline or filed statement changed. Pattern: no other Check or route of the README claims that an internal parameter is ★ of a real.

## C01 (small correction) — applied

Old → new. The first Check of 5.23 ("The germ is not trivial") now tests a nonzero pin i of fleet(p), at X = Fl:
- field (10) makes "i ∈ raft(Fl)" false;
- along ⊥, "eventually color(i) ∈ Fl" is true;
- so Fair excludes ⊥, and 4.22(a) gives deep(p, o) ≠ ⊥.

The zero-pin computation stays as one sentence saying that it tests nothing.

Evidence. The fields were read at RestrictionSpacesOfStationsPartVI §1.2 (#9166 at befb4d3): field (10) is hot(Fl) = ⊥ and field (12) is the colour equivalence. The nonzero pin comes from the next Check (val(dim fleet(p)/unit) ≈ 2·bar³). Pattern: the 4.20 Check "The zero pin" claims consistency only, not a test against ⊥, and stays.

## N01 (format note) — disputed

The note asks for `§` before each id of the board-only suppliers. That is right once the suppliers have texts that the section check reads; it is wrong today. These suppliers are HyperfiniteLengthCategories and its Parts, Parts I–IV of the family, SimultaneousArithmeticRealization and ObstructionToMixingPartIII. None of them has a roadmap pull request or a folder on main: `roadmaps resolve` lists all ten such names as found nowhere.

Probe. A scratch copy signed three ids on two Needs lines:
- `HyperfiniteLengthCategories §2.5` (4.21);
- `InterpolationAtRetainedPlacesPartIII §3.12` and `ObstructionToMixingPartIII §6.21` (5.27).

The section check then gave 48 blocking lines `UNRESOLVED: … no roadmap has that name`, across every Needs line that names those roadmaps. The real README gives 0 findings. The Conventions sentence on the citation form says which suppliers are signed. The package signs the others when their texts become readable, as the previous round's report records.

## Checks

Dependency check, after the edits:

    candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 810 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

Section check, after the edits:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
    sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

GlobalAndLocalRegisters is now read at e7d3cee (it was 7c69287 last round); its cited sections still resolve.

Probes:
- The scratch merge order of F02: 820 edges, 0 problems, placed after InterpolationAtRetainedPlacesPartIV.
- The signed scratch copy of N01: 48 UNRESOLVED.

Plan validator (`validate_plan`): `[]`. Summary: "design of InterpolationAtRetainedPlacesPartV: 5 layers, 27 targets, 46 tests, 0 gaps".

Elaboration: none. A design has no `Suggested.lean`, so there were no `#check` types to compare.

## Supplier citations of the changed sections

The changed sections are:
- 4.21: statement, route, Needs, locator;
- 4.22: one route clause;
- 5.23 and 5.27: one Check each;
- the Conventions and the contract line of ObstructionToMixingPartIII.

The table covers the roadmap citations on the Needs lines of 4.21 (the only Needs line changed) and the citations the new text makes. The rows of F02 above cover the family's ids.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes (open roadmap head #9131) | yes: stamps and ell | unchanged; section check reads it |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | yes (#9182) | yes: the mesh measure, fogs (d) | unchanged |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | yes (#9182) | yes: native integrals, the cloud, flags, shades | unchanged |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | yes (#9182) | yes: density and volume, (f) | unchanged |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | yes (#9182) | yes: lit chips | unchanged |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes: "Transfer and the quotation" (accepted design) | yes: (a) transfer of equality, (b) of connectives, (e) the quotation ★ | added (F01 route) |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design) | yes: ≲ closed under sums | unchanged |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | yes (accepted design) | yes: finite-support measures | unchanged |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | yes: "Cores, reach and the still bound" (#46351) | yes: (a) cores | unchanged |
| 4.22 | 4.21(a) | own section | yes: the widening rule | route clause added |
| 5.23 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2 | yes (#9166) | yes: §1.1 allows germ ⊥; §1.2 fields (10), (12) | Check only; Needs unchanged |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1(b) | yes (#46303) | yes: K0 ∈ ℝˢ, 10^12 ≤ K0 ≼ 1 | Check only; Needs unchanged |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes (accepted design) | yes: transfer of equality | named in the Check only |
| Conventions | ObstructionToMixingPartIII §6.21 | yes: "The veto" (accepted design, board main) | yes: (b) veto, (d) goal | now "accepted design" |
| Conventions | InterpolationAtRetainedPlacesPartIII §§2.6, 2.10(c), 5.22(a), 5.26(c) | yes (#46351) | yes: hall object; top(v, r); Bare; Ledger | names compared |

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.21(a), the widening rule | (i) c ∈ f, X_c = 0, u = 1; (ii) c ∉ f, X_c = 2·O (a proper lattice), u = 1; (iii) c ∉ f, u ∈ X_c; (iv) f = ∅; (v) f = every chip | (i) premise "c ∉ f ⟹ u ∈ X_c" is True (antecedent False); widen_c = ⊤ ∋ 1: True. (ii) premise False, no claim; widen_c = X_c ∌ 1, so dropping the premise would be false. (iii) premise True, widen_c = X_c ∋ u. (iv) widen(X, ∅) = X; the rule is u ∈ X_c ⟹ u ∈ X_c. (v) widen = ⊤ everywhere; the rule holds for every u | true in both cases of c ∈ f; the premise is needed (ii) | F01 |
| 4.21(a), X ≤ widen(X, f) | u ∈ X_c with c ∈ f, and with c ∉ f | the premise holds, so the rule gives u ∈ widen_c in both cases | the first clause follows from the rule; both kept as filed | none |
| 4.22(a), backward step | pixel with cell ∈ f and color(i) ∉ X; pixel with cell ∉ f and color(i) ∈ X | on f: color(i) ∈ ⊤ = Y_cell; off f: color(i) ∈ X_cell = Y_cell. Under the old conjunctive clause, the first pixel gives nothing | eventual membership in Y follows by `Filter.Eventually.mono` | F01 |
| 5.23, Check "The germ is not trivial" | p in the menu, i ≠ 0 in fleet(p), X = Fl, germ ⊥ and germ deep; i = 0 | i ∈ raft(Fl) = ⊥ (= {0}): False. Along ⊥ "eventually color(i) ∈ Fl": True, so (12) reads False ⟺ True and fails. Along deep, (12) holds, so the right side is False, hence deep ≠ ⊥. At i = 0: True ⟺ True for both filters | ⊥ excluded only through a nonzero pin | C01 |
| 5.27, Check "The order of the quantifiers" | s.K0 = ★(10^12) + ε, ε > 0 infinitesimal; swapped order with s.K0 = ★(10^12), ★(10^12 + 1), ★(10^12) + ε | ★(10^12) + ε ≤ ★(10^13), so ≼ 1 holds; = ★K would give ★(K − 10^12) = ε ≠ 0 infinitesimal, impossible. Swapped: K0 = 10^12 + 1, 10^12, and either, respectively; each has 10^12 ≤ K0 and s.K0 ≠ ★K0, so the implication is True | the ∀s ∃K0 form is provable outright; the ∃K0 ∀s form is the content | F03 |
| Conventions, the three Part III names | Part III design head, Conventions and §§2.6, 2.10, 5.22, 5.26 | its Conventions: "the top top(v, r) … of 2.10(c) (the library's roof …)"; "the record of the contracts of 5.26(c), which the library calls Hall, is written Ledger"; §5.22(a) defines Bare(x); §2.6 is "The hall and the booth" | each of this README's uses (2.7(b), 5.25(a), 5.24(b), 5.27) is the library's name of that object | F02 alignment |
| Conventions, ObstructionToMixingPartIII ids | accepted design §6.21 | (a) Active, (b) Veto, (c) Can, (d) the goal, (e) NeedsSampling; the theorem NeedsSampling ⟹ goal | 5.27(c)(i) and the Premiere veto cite (d) and (b) correctly | F02 alignment |

## Ownership against open work

No construction was added, so no new ownership question arises. Ownership is the same as last round:
- RestrictionSpacesOfStationsPartVI keeps Fair and boats;
- InterpolationAtRetainedPlacesPartIII keeps Launch, the record of contracts, Delivered and Premiere;
- ObstructionToMixingPartIII keeps the veto and the goal.

The only change is that ObstructionToMixingPartIII is now an accepted design. The text this round adds states no new object, so no new search against the open roadmap pull requests was needed. The section check read the twelve open heads above.

## For the maintainer

- **F02 is for a human if re-raised.** The six suppliers' designs exist:
  - ObstructionToMixingPartIII is accepted and in the board's merge order (line 636);
  - Parts I–IV of the family and SimultaneousArithmeticRealization are open board design pull requests, the latter with three competing submissions that agree at every id cited here.

  Once those designs are accepted, the intake places them. This roadmap then lands after InterpolationAtRetainedPlacesPartIV, as the probe shows.
- **The board checkout's merge order** on this branch lacks ObstructionToMixingPartIII (board main has it). The dependency check above used the branch's file, as the brief says.
- **Names.** The design of InterpolationAtRetainedPlacesPartIII writes three library names otherwise: bare (plain), top(v, r) (roof) and Ledger (Hall). The new Conventions bullet records this. If that design changes these names again, the package should follow.
- **No id or name that another roadmap cites changed.** The design heads of Parts I–IV cite this roadmap only in prose: Summary, Downstream consumers and Scope.

## Beyond the filed text

- 4.21: a route sentence proving the two widening clauses by cases on c ∈ f, and the Needs entry `HyperfiniteLengthCategories 2.5` that this route uses.
- 4.22(a): a route clause naming the widening rule at the step that uses it.
- 4.21: declaration names on the locator line (`widen`, `le_widen`, `holds_widen`, `dry_widen`).
- The rewritten Checks of 5.23 and 5.27.
- A Conventions bullet on three library names that InterpolationAtRetainedPlacesPartIII writes otherwise.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §21 | 4.21(a) | reworded; the membership rule is again the filed implication ("a vector in X whenever its cell is off f lies in widen(X, f)"), which the previous wording had narrowed to a conjunction (F01) |
| §22 | 4.22(a), one route clause | same |
| §23 | 5.23, one Check | same |
| §27 | 5.27, one Check | same |
| Owned elsewhere (unnumbered) | Conventions: ObstructionToMixingPartIII §6.21 now at its accepted design's id; three Part III names compared | same (citations as filed: ObstructionToMixingPartIII §21(b), (d) = 6.21(b), (d)) |
