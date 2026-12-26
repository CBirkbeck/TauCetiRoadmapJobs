# Repair report: FIX-DESIGN-InterpolationAtRetainedPlacesPartIV~2

Review settled: REV-DESIGN-InterpolationAtRetainedPlacesPartIV, of `9687052`. It raises one finding (F01), six small corrections (C01–C06) and two format notes (N01, N02). Files changed: `packages/InterpolationAtRetainedPlacesPartIV/design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new source is cited, and every library file named here was already on the locator lines.

## F01 (P2) — not actionable in this package: it asks for the order of admission (accept the designs of InterpolationAtRetainedPlaces and its Parts II and III and place them in the merge order before this roadmap), which no edit of this roadmap's files can make

The finding's facts are true, and the review itself says that "no statement of this design should change" and that "the smallest change is in the order of admission". I did not move the notions down. Restating runs, cables, axes, Span, Guard, OffBook, NilSale and the adverts here would plan Parts II and III a second time, which the principles forbid; the review agrees the ownership is right.

What has changed since the review, and what I checked:

- **The three suppliers now have submitted designs, but none is accepted.** InterpolationAtRetainedPlaces has its design at board commit `f39c9e7` (reviewed needs_changes). Part II has its round-2 repair at `3f5083c` (branch `chris-x23/DESIGN-InterpolationAtRetainedPlacesPartII`, reviewed needs_changes at `a6d7182`). Part III has its design at `b3fb535` (reviewed needs_changes). None of the three is in `merge-order/ORDER.txt`, has an open roadmap pull request, or is on content main.
- **Every id this roadmap cites exists in those designs, in the layer the Conventions assign it.**
  - Their layers match the Conventions' table: Part I 1 = §§1–4, 2 = §§5–11, …, 6 = §§20–21; Part II 1 = §§1–9, …, 5 = §§28–36; Part III 1 = §§1–2, …, 5 = §§20–26 (plus a 4.28).
  - Cited ids, all found: Part I 1.1, 1.2, 1.4, 2.6, 2.8, 4.15, 5.17, 6.21; Part II 1.1, 1.9, 2.11, 3.17, 5.28, 5.29, 5.32, 5.33, 5.34; Part III 1.1, 3.11, 4.15–4.19, 5.20–5.22, 5.24, 5.25, 5.26.
  - Content checked clause by clause for the load-bearing ones:
    - Part III: 5.24(a) axis, (b) Starry, (c) Span, (d) cable floor and height of an axis; 5.25(b) Colored, (c) Guard, (d) cart floor and price; 5.21(a) strings, unit, vol; (b) paths; (d) feeds and combine; 5.22(b) the size–image law; 1.1 the integer table.
    - Part II: 5.28 (OffBook, bar = v(R), master = bar², rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold); 5.32 (NilSale and its theorem under OffBook and PrismAPI); 5.33 (Size, Spot, Handy); 1.9 (logUnit, base, slide, Canopy).
    - Part I: 1.4 (spectrum wires); 2.6(a) (subadditivity); 4.15 (wise restriction systems and the dial).
  - So no citation needs to move today.
- **The order cannot be fixed from inside this package. Two probes show it.**
  - On a scratch copy with the three family names signed on every line, the section check gives `sections: 87 finding(s)`, all "no roadmap has that name": 4 for InterpolationAtRetainedPlaces, 37 for Part II and 46 for Part III. The review counted 36 for Part II; the extra one is Part II 1.1, newly cited by 2.5(c).
  - The dependency check cannot see a supplier that exists only on the board, in either form. It still places this roadmap "after RestrictionSpacesOfStationsPartV".
- Since the supplier designs exist, the human decision the review puts to the reviewers is now concrete: accept and place InterpolationAtRetainedPlaces, Part II and Part III first. After that, the family citations take the section sign (the Conventions sentence on the bare form says so already), and the ids follow those designs as accepted.

## Small corrections and format notes

All are applied; none is disputed.

- **C01, applied.**
  - Change: 2.8(b), route of the meet clause. "≤ dim v x + dim v y − dim v w = 0" → "≤ dim v x + dim v y − dim(v x ⊔ track(natMat m)(v y)), which is ≤ 0 by (6); so the meet is ⊥ (HyperfiniteLengthCategoriesPartIII 2.7(b))", introduced by "For the meet, which needs no w".
  - Pattern search: no other route uses a w that its clause lacks. The Check "A radix join splits the bar" works at w = bar, where the join is v(bar) by the second clause, and stays true.
- **C02, applied in the second form the review offers, strengthened.**
  - Why "2·master ≤ widthTape" alone was not enough: the three routes need three comparisons, and 2·master ≤ widthTape gives neither 2·master + 1 ≤ widthTape (for 2.6(g)) nor 6·master + 2/n ≤ widthTape (for 4.16(b)).
  - New clause 2.5(c): "For every run with OffBook, PrismAPI not being used: 6·master + 2 ≤ widthTape. In particular 2·master ≤ widthTape and 2·master + 1 ≤ widthTape." It has a route of its own (T1 given the cited):
    - from InterpolationAtRetainedPlacesPartII 5.28: bar = v(R), master = bar², rolls/2 ≤ widthTape;
    - from InterpolationAtRetainedPlacesPartII 1.1(a): R = QS_(3·10^8), rolls = Q_(5·10^8);
    - from HyperfiniteLengthCategoriesPartII 1.2(b), (d): moderate elements;
    - from HyperfiniteLengthCategoriesPartII 5.14(b)–(c): 1 ≺_(Q_i) Q_j for i < j, and v(QS_i) is equivalent to Q_i.
  - Each route now cites 2.5(c):
    - 2.5(a): x ≤ master ≤ widthTape. Its 10 ≤ n·fold is now derived from tix + fader^10 ≤ n·fold, tix > 0 and fader = Ej_75 ≥ 2 (Part II 5.28; HyperfiniteLengthCategoriesPartII 5.14(e)).
    - 2.6(g): y + logSize m ≤ widthTape + 1/n, from y, x ≤ master, logSize m ≤ x + 1 (≈, HyperfiniteLengthCategoriesPartII 1.1(a)–(b)) and 2·master + 1 ≤ widthTape. This answers the review's last sentence.
    - 4.16(b): w ≤ 6·master·n and 6·master + 2 ≤ widthTape give w + 2 ≤ widthTape·n, since n ≥ 1.
  - Needs, Dependencies and plan prerequisites follow: 2.5 adds Part II 1.1 and HyperfiniteLengthCategoriesPartII 1.2 and 5.14; 4.16 adds §2.5. No cycle results, since 2.5 needs nothing from Layers 3–5.
  - Contracts: Part II §5.28 now lists bar = v(R) and fader = Ej_75, and says the three comparisons are not among its clauses but are 2.5(c). Part II §1.1 lists R. HyperfiniteLengthCategoriesPartII gains §1.2 and §5.14.
  - The library agrees: Sec/ThroughSlot.lean `masterFits : 2 * z.master ≤ z.widthTape` under OffBook only, before `variable [PrismAPI]` (extraction line 69). Bl/Amplifier.lean `loud_fits` closes `w + 2 ≤ z.widthTape * z.n` by `trop only [z.tape, z.facts, small]` (line 29). Sec/NightSky.lean `axis_pair` closes the 2.6(g) inequality by `trop only [z.facts, z.tape, hx, hy, e]` (line 106).
  - Other master comparisons: 2.6(d) (bar ≤ bar² as bar ≥ 2), 2.7(c) (master ≥ 2) and 4.18(a) (master ≤ fader). None is attributed to Part II 5.28 as a clause it lacks, and 4.18 is T2, so I left them as they are.
- **C03, applied.**
  - Change: 3.12(a). "Grading (PressureLawsAndTaggedPackets §2.3(b)) applied to the merged desk…" → "Grading (PressureLawsAndTaggedPackets §2.3): its clause (merge) gives the merged desk of the floor, and its clause (kernel), applied to that desk and hear f, gives the kernel of hear f on it." The contract entry for §2.3 now names the two clauses.
  - Checked at the head of PressureLawsAndTaggedPackets (#7656, 4300cfd): §2.3 lists (merge), (image) and (kernel), and (kernel) gives Dom(k, id; x, id), Carries(x, id; k, id), e_k = e_x − H_x(f), H_k(f) = 0 and Vanish_k(f), which is what the route uses.
- **C04, applied for RestrictionSpacesOfStationsPartII. HyperfiniteLengthCategories and its Parts II and III have no readable text yet, so their form is unchanged.**
  - Since the review, RestrictionSpacesOfStationsPartII has an open roadmap pull request: #9230 at 8a7fff1, listed in the job's open-pull-request list.
  - Every cited id exists there with the cited content: 1.1 (with d and 1 ≺_v(d) bar), 1.2(a)–(d), 1.3(a)–(c), 1.4(b), 1.5(a), 2.7, 3.8, 3.9, 3.13, 4.17 and 5.19(a).
  - All 85 citations of it now carry the section sign. The one resulting list reads "§§3.8, 3.9 and 5.19(a)", in 5.23(c).
  - The Conventions sentence on the bare form now excepts RestrictionSpacesOfStationsPartII.
  - The section check reads it at #9230 with 0 findings. A probe with a bogus "RestrictionSpacesOfStationsPartII §1.99" on the Needs line of 2.5 was refused ("not in the README"), so the signed citations really are checked.
- **C05, applied.** The Notation bullet gains: "d is the section scale of the sheets, the scale bigger or basic according as the flag roomy is set or not (RestrictionSpacesOfStationsPartII §1.1)". This is checked against that section at #9230 and in the board design.
- **C06, applied in three places.**
  - Summary: "under the instance arguments PrismAPI and WAPI" → "under the instance argument PrismAPI, and the cold-slot theorem also under WAPI; PressureLawsAndTaggedPacketsPartIII proves both".
  - 5.28: "under the instance arguments PrismAPI and WAPI" → "under the instance argument PrismAPI, and for 5.26 also WAPI".
  - 5.28 Locators (the same pattern): "The library states 2.11 and 5.26 under the two instance arguments" → "2.11 under PrismAPI (… span) and 5.26 under PrismAPI and WAPI (… blues)". plan.json's summary and its 5.28 statement and locator follow.
  - Library check: Sec/Sections.lean has `variable [PrismAPI] [z.toPlayhouse.OffBook]` before `theorem span` (lines 24, 51); Bl/Guard.lean has `variable [PrismAPI] [Spectrum.WAPI] [z.toPlayhouse.OffBook]` before `theorem blues` (lines 20, 49).
- **N01, applied.** "The filed statements 2.11 and 5.26" → "The statements 2.11 and 5.26". plan.json's "The filed 2.11 and 5.26" is changed the same way.
- **N02, applied.** 5.28's status "(a) and (b) T1" → "(a) and (b) T1 given the cited".

## Checks

Dependency check (gate `--candidate`, final README):

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 151 roadmaps, 783 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. An earlier run in this round, before the last list edit, gave 148 roadmaps and 780 edges. The review saw 153 and 801 against an older state; this run used content ef0d3d9.

Section check (gate `--sections`, final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); GlobalAndLocalRegisters (#9167 at 7c69287); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Probes, on scratch copies only:
- the three family names signed: 87 findings, all "no roadmap has that name" (F01);
- a bogus signed RestrictionSpacesOfStationsPartII id: 1 finding (C04).

No gate failures were listed for this round.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.5(c) 6·master + 2 ≤ widthTape | smallest bar = v(R) = 2 (HyperfiniteLengthCategoriesPartII 1.2(b) gives v ≥ 2); general bar ≥ 2 | bar = 2: master = 4, 12·4 + 4 = 52 ≤ 16·4 = 64 ≤ 2⁶ = 64. Generally 12·bar² + 4 ≤ 16·bar² ≤ bar⁶, since bar⁴ ≥ 16; bar⁶ ≤ Q_(3·10^8)^(6i) < Q_(5·10^8) = rolls ≤ 2·widthTape | holds; standard j = 6 suffices | new clause |
| 2.5(c), weaker variant | widthTape = 2·master exactly, y = x = master, logSize m = x + ε with 1/n < ε tiny | 2·master ≤ widthTape holds, but y + logSize m = 2·master + ε > widthTape + 1/n | 2·master ≤ widthTape alone cannot feed 2.6(g); 2·master + 1 ≤ widthTape can | stronger form stated |
| 2.5(a) route, hypotheses of 1.3(f) | x = master; fader = Ej_75 ≥ 2; tix = (n + 1)^(−2) | x = master ≤ 2·master ≤ widthTape; fader^10 ≥ 2^10 = 1024 ≥ 10, so n·fold ≥ tix + 1024 > 10 | all six hypotheses of 1.3(f) met | route rewritten |
| 2.6(g) route | x = y = master (Size boundary); logSize m = x + ε, 0 ≤ ε < 1 | y + logSize m < 2·master + 1 ≤ 6·master + 2 ≤ widthTape < widthTape + 1/n | holds | route rewritten |
| 4.16(b) route | n = 1 and n = 3; w = 6·loud | n = 1: w + 2 = 6·master + 2 ≤ widthTape = widthTape·n. n = 3: w + 2 = 18·master + 2 ≤ 18·master + 6 = 3(6·master + 2) ≤ 3·widthTape; log 2 + w ≈ w + 0.693 < w + 2 | holds; n ≥ 1 used | route rewritten |
| 2.8(b), third clause, route | K² with U = ⟨e₁⟩, W = ⟨e₂⟩; U = W = ⟨e₁⟩; x = y = bar | distinct lines: dim meet ≤ 1 + 1 − 2 = 0. U = W: dim U + dim W = 2 > 1 = dim(U ⊔ W), so (6) excludes it. At x = y = bar no w ∈ [0, bar] has x + y ≈ w, and the new route uses none | the meet bound now covers the clause as stated | route rewritten |
| 3.12(a) route, Grading clauses | PressureLawsAndTaggedPackets §2.3 at 4300cfd | (kernel) at (merged desk, hear f) gives Carries, Vanish_k(hear f), H_k(hear f) = 0, Dom(k, id; x, id), e_k = e_x − H_x(hear f): the four properties the route lists | matches | citation corrected |
| Notation: d | roomy set and not set (RestrictionSpacesOfStationsPartII §1.1) | d = bigger, resp. basic; 1 ≺_v(d) bar in both cases (its 1.1(b)); 2.7(a) "1 ≺ rolls at v(d)" and 2.8(c) "moderate at d" read at that d | consistent | clause added |
| Summary and 5.28 on instance arguments | OAI26lib Sec/Sections.lean, Bl/Guard.lean | span: [PrismAPI] [OffBook]; blues: [PrismAPI] [WAPI] [OffBook]; 2.11 as stated assumes PrismAPI and OffBook, 5.26 also WAPI | text now agrees | C06 |
| 5.28 status | its route's inputs | PressureLawsAndTaggedPacketsPartIII §3.8 has status T2, §4.9(d) T1 from (c) and §3.8 | "T1 given the cited" matches | N02 |
| Signed RestrictionSpacesOfStationsPartII citations | each cited id at #9230 | 1.1–1.5, 2.7, 3.8, 3.9, 3.13, 4.17 and 5.19 headings present with the cited clauses; probe §1.99 refused | resolved | C04 |

## For the maintainer

- **Supplier order.** InterpolationAtRetainedPlaces, Part II and Part III now have submitted designs, none accepted. Once they are accepted and in ORDER, sign their citations here. The ids already match those designs.
- **A name in Part III's design differs from this README.** Part III's submitted design names the coordinate bound of its 4.17(b) Within. Its filed text and the library call it Range, and this README says Range at 1.1. The id is unaffected. If Part III's design is accepted with "Within", the word in 1.1 should follow.
- **The review's question for the author.** RestrictionSpacesOfStationsPartIII §2.9(b), at #9112 cd41dea, defines a cart f as filled at c when every f(i) is bought at c, and makes A bought at c when A = 0 (or a booked family). So the zero cart is filled at every quote, and nothing else is asked. The Check of 5.25 is right.
- **Names other roadmaps cite.** No section id changed. 2.5 gains a clause (c). InterpolationAtRetainedPlacesPartV cites 2.6(d), 4.16(c), (d), (g) and others, none renumbered.
- **Ownership against open pull requests.** It was checked through the open-pull-request list and the board for the suppliers named above. Nothing new is owned here: 2.5(c) is a comparison special to this roadmap's runs.

## Beyond the filed text

- 2.5(c): the comparison 6·master + 2 ≤ widthTape and its two consequences, with a route. The library has 2·master ≤ widthTape as masterFits.
- New supplier citations: InterpolationAtRetainedPlacesPartII 1.1(a), HyperfiniteLengthCategoriesPartII 1.2(b), (d) and 5.14(b), (c), (e).
- The Notation clause for the scale d.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §5 (the radix floor) | 2.5 | same (statement (a), (b) as filed); clause (c) added beside it; route reworded, with the filed route's "2·master ≤ widthTape" now derived as 2.5(c) |
| §6 (the width rule) | 2.6 | same; route of (g) reworded to name the comparison (C02) |
| §8 (the strip package) | 2.8 | same statement; route of the meet clause corrected back to a form without w, as the filed route has it (C01) |
| §12 (steps and the doubling bound) | 3.12 | same; the citation of Grading follows it to PressureLawsAndTaggedPackets §2.3 and names its clauses (merge) and (kernel). "(b)" belonged to the family's numbering "PL I §5(b)" (C03) |
| §16 (colours on a bench) | 4.16 | same; route of (b) cites 2.5(c) (C02) |
| §§2, 6, 7, 8, 10, 11, 16, 17, 19, 21, 23, 24 and the scope conventions | 1.2, 2.6–2.8, 2.10, 2.11, 4.16, 4.17, 5.19, 5.21, 5.23, 5.24, Conventions | same; citations of RestrictionSpacesOfStationsPartII now carry the section sign (form only, C04) |
