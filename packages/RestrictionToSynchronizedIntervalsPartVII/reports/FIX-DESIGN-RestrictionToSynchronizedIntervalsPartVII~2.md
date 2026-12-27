# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVII~2

Repair of the design after the review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVII (three findings, three small corrections, no format note). Files changed: `packages/RestrictionToSynchronizedIntervalsPartVII/design/README.md`, `packages/RestrictionToSynchronizedIntervalsPartVII/design/plan.json`, `packages/RestrictionToSynchronizedIntervalsPartVII/sources.toml`.

## F01 (P2) — applied differently

Part V entered the merge order after the review, so, as its gap entries foresaw, its citations stand: the three Part V gaps left the plan and Part V is a supplier. Layer 0 now states the other four planned statements (0.26–0.29), each saying where it belongs; every citation of Parts II, IV and VI (56) points there.

## Evidence for F01

**Why differently.** The review asked for seven Layer 0 sections. Each of the seven `gaps` entries said its section is "written only if that part has not entered the merge order before this roadmap …; otherwise the citation … stands". Since the review, board main has `da26b5185` "Board: REV-DESIGN-RestrictionToSynchronizedIntervalsPartV (accepted)" and `091ca2d29` "Merge order: insert RestrictionToSynchronizedIntervalsPartV after its last supplier" (board-main `merge-order/ORDER.txt` line 650, after RestrictionToSynchronizedIntervalsPartIII at 649). A statement an earlier roadmap in the merge order states is cited, not restated, and its entry leaves the plan. Parts II, IV and VI have open `[Design]` board pull requests (#47350 at f617a27, #47398 at a35fed9, #47399 at adcd916). None of them is in any merge order, so the four entries that name them keep their supplier, this roadmap, and are now written as sections 0.26–0.29.

**What changed in the README.**
- A new `## Layer 0` holds 0.26 (graph masks and peers; belongs in Part IV Layer 3), 0.27 (tolls, rows, row₂, shadows, winding, the flight calculus, the sky, local covariance; Part VI Layer 1), 0.28 (saturation, spreads, arc and joint images, lens bindings, half powers, the power cost, the wind gap; Part VI Layer 2) and 0.29 (rays, fluency, the sound scan; Part II Layer 4).
- Each section states the lettered rules that Layers 1–5 use, at the owner's generality. Each has a Locator in OAI26lib, a T2 route, *Needs:*, a Status and Checks. Layer 0 also has Examples and Dependencies.
- Every route, *Needs:* line and Dependencies paragraph now cites 0.26–0.29 instead of Parts II, IV and VI. That is 56 citations across 1.1, 1.3, 1.5, 2.8–2.10, 2.12–2.15, 3.18, 4.19, 4.23, 4.24, 5.25 and the Conventions; the section check had reported 29 of them.
- The supplier table rows and the three `### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartII/IV/VI` subsections are gone. The Summary, How to read the build, Numbering, Scope and Downstream consumers say where the Layer 0 statements belong.
- Two new suppliers serve the route of 0.27(g): RestrictionToSynchronizedIntervalsPartIII §1.2(d) (accepted design, board-main merge order line 649) and PressureLawsAndTaggedPacketsPartIII §3.6(c) (merge order line 559). Each has its own contracts subsection.

**What changed in the plan.**
- The three `rtsi5-*` gaps are removed. Every target's prerequisites are regenerated from its *Needs:* line. A parser reproduced the original plan exactly, except for the family citations that the plan held as gaps.
- The four remaining gaps keep their slugs. Their `section` names §0.26–§0.29 of this roadmap, and their `detail`, `needs` and `neededBy` are updated.
- A Layer 0 of four targets with 11 tests is added. The suppliers list gains RestrictionToSynchronizedIntervalsPartV, RestrictionToSynchronizedIntervalsPartIII and PressureLawsAndTaggedPacketsPartIII.

**The Part V citations, checked at its accepted design** (board main, `packages/RestrictionToSynchronizedIntervalsPartV/design/README.md`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.6, 3.17 | RestrictionToSynchronizedIntervalsPartV §1.3(d) | yes | yes | stitches, Anchor and its criterion, zone of a descent along an anchor; the sector projection (the library's stone) presents hi/lo |
| 2.6, 2.9, 3.17, 3.18, 4.23 | RestrictionToSynchronizedIntervalsPartV §1.1(c) | yes | yes | dim r(D) = dim(D ⊓ U) − dim(D ⊓ L), r(U) = ⊤, the leak form |
| 2.6–2.16, 3.17, 3.18, 4.23 | RestrictionToSynchronizedIntervalsPartV §1.2(a)–(d) | yes | yes | uniqueness, sums, composites; image, kernel (f(U) ⊓ K ≤ f(L)), preimage, surjectivity and bijectivity rules; projectors; desc |
| 2.6, 2.13 | RestrictionToSynchronizedIntervalsPartV §1.3(b) | yes | yes | products of presentations (the library's couple) |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.3(c) | yes | yes | many targets |
| 2.6, 2.8–2.12, 2.15 | RestrictionToSynchronizedIntervalsPartV §1.4(a)–(b) | yes | yes | mounts and drips under ports; rolls, free quotients, wraps under descent |
| 2.7, 2.11, 2.13, 4.19 | RestrictionToSynchronizedIntervalsPartV §1.5(a)–(b) | yes | yes | joins of reductions (hem rule); cold balance |
| 1.2, 1.4, 1.5, 2.15, Conventions | RestrictionToSynchronizedIntervalsPartV §2.6(c)–(d) | yes | yes | Slim; Near, Hatch, ListB, Board, Sit and their implications for the rebased sheets |
| 1.2, 2.6, 2.15, 4.19, 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 (Preliminaries, Definition, (a)–(b)) | yes | yes | the README wrote "its opening statements"; Part V names that paragraph "Preliminaries" (its Numbering table maps "§7, opening statements" to it): renamed in 2.6 and the contracts |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.8(f) | yes | yes | arc(p, x, a)(b) keeps bind(U, p, x) |
| 1.1, 1.3–1.5, 2.8, 2.10, 2.11, 2.15, 3.17, 4.19 | RestrictionToSynchronizedIntervalsPartV §2.9 (Definition, (a)–(e)) | yes | yes | knot₂, knot, monotone in U; kernel identity (b); freeness and images (c); res₂, resY, ver₂, drips at Seats (d); prefix split (e) |
| 1.5, 2.7, 2.10 | RestrictionToSynchronizedIntervalsPartV §2.10(c)–(d) | yes | yes | reeds; resX and resY of the bindings; tightness on cells |

**The Layer 0 statements, checked at the owners' design heads and in the library.** Part IV #47398 §§3.7(a), (b), (d) and 3.8(b), (c), the last with CheapB(A) (OAI26lib `EllipticRank/Rebase/MM.lean` mem_MM, MM_zero under `[Pages z]`, MM_width_le, MM_width; `Rebase/Peer.lean` Peer, Plates.MM_peer). Part VI #47399 §§1.1(a)–(d), 1.2, 1.3(b), 1.6(c), 1.10(d), 1.11(a)–(d), 2.12(b), 2.13(b), 2.14(c)–(d), 2.15(a), (e), 2.16(b), (d), 2.17(b) (Toll.lean Sync.row, Sync.row_sync, Sync.fly₂_branch; Shadow.lean shadow_push; Wind.lean air_vertical; Global.lean Sync.ver₂; Sky.lean Sky as a structure with fields flies and keeps, seat_liftBill, sky_pow, climb, Sync.fly_sky, Sync.twist_pow, Sync.fly; RankCircuits/Rectangle/Fly.lean verY_twist, sub_twist, range_powY, dim_powY under `[HotPage z]` and `[FlightPage z]`; RankCircuits/HX/BarSaturation.lean saturation; Spread.lean empty_sync, Span.spread; Joint.lean Sync.arc_free, Sync.joint; Glaze.lean glaze_mono, Sync.hi, Sync.dim_glaze; Layer.lean Sync.res_lo; Ratio.lean pow_half, change_half, Sync.pow_cost; CropGap.lean Span.wind_gap). Part II #47350 §4.12(a)–(b) (EllipticRank/Down/Fluency.lean fluency; Down/SoundScan.lean SoundScan). The hypotheses of each clause were compared with the declaration's binders and `variable` blocks. Examples: `Sync.row` takes a width x, a wide y and CheapB A (Toll.lean line 81). `Sync.pow_cost` takes a Seat and a valid mode (Ratio.lean lines 112–117). `MM_peer` takes Pages, Peer, two widths and CheapB (Peer.lean lines 107–108).

## F02 (P2) — applied

The second Check of 1.2 said "ledge is moderate at basic" (false). Now: ledge = v(mid(basic, mid(basic, bigger))) is the value of a scale below bigger, so ledge and 2·ledge are moderate at bigger, which is d for roomy z (RestrictionSpacesOfStationsPartII §1.1(a), (b); HyperfiniteLengthCategoriesPartII §1.2). Layer 1's Dependencies list these inputs.

## Evidence for F02

RestrictionSpacesOfStationsPartII §1.1 (at its open head #9230) defines ledge = v(mid(basic, mid(basic, bigger))) and states 1 ≺_v(basic) ledge in (b). Its Check "roomy moves only d" makes the same argument for loft (the value of a scale below bigger is moderate at bigger). The README's own 2.6(b)(2) uses 1 ≺_v(basic) ledge. The Check's computation is unchanged and true: dim V′(2·ledge) = a·res(ledge), while a·res(2·ledge) = 2a·res(ledge); these differ for a > 0, since res(ledge) ≥ res(1) = 1. Pattern search: no other sentence calls ledge or loft moderate at basic.

## F03 (P2) — applied

The route of 1.2(a) restores the filed citation: zone restrict(T, x) = T ⊓ v(x) because restrict(T, x) is the hull (T ⊓ v(x)) ⊔ den with den = ⊥ (RestrictionSpacesOfStationsPartIII §2.10), not "RestrictionToSynchronizedIntervalsPartV §2.7, its opening statements". The same fact in the routes of 3.17(c) and 4.19(d) now cites the same section.

## Evidence for F03

The filed §2 route (a) reads "zone restrict(T, x) = T ⊓ v(x) (RSS-III §10)" (`filed.md`, §2). RestrictionSpacesOfStationsPartIII §2.10, Definition (open head #9112), defines restrict(U, x) as the hull (U ⊓ v(x)) ⊔ den, and its Check "The zero cut" states den = ⊥ for plain plates. 1.2, 3.17 and 4.19 already had RestrictionSpacesOfStationsPartIII §2.10 on their *Needs:* lines. RestrictionToSynchronizedIntervalsPartV §2.7 stays on them for bind₂, bind and Sync's identities. Pattern search: the zone fact was cited to Part V in exactly these three routes.

## Small corrections

C01, C02 and C03 were applied; none is disputed.
- C01: the route of 4.24(d) now derives CheapB(A) ("A is bought at the client c′ and c′.y is wide", RestrictionSpacesOfStationsPartIII §2.9(e)) before the peer step 0.26(e). It then moves the widths at c′.s (0.26(c)).
- C02: "Formal statements" now says that no headline theorem is statable at the pins, names the missing carriers, and keeps 2.16(c), 4.21(f)–(h) and 4.24(e) as README targets.
- C03: the route of 4.21(d) takes ℓ_s > 0 from RestrictionSpacesOfStations §1.6(b) and ℓ_s ≤ log 2 from b ≤ 2a in the definition of a stamp (§1.6(a)).

The review's question for the author (whether the claim "for every air ω" rests on the air being a parameter) is answered in the text. 0.27 defines row₂ and the sky for every air ω with AirPage(ω), and says that the library fixes one air and that the routes use the air only through AirPage(ω). The Conventions bullet "The air" now says the same. Part VI's design head (#47399, Conventions "Standing data") makes the same choice.

## Checks

**Dependency check** (the brief's command, with the branch's merge order):

    candidate: RestrictionToSynchronizedIntervalsPartVII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 156 roadmaps, 895 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The edge count drifts with the corpus between runs: the unedited README gave "156 roadmaps, 894 edges", an earlier run of the edited one 887, and a run before the edits 165/949, all with 0 problems. With board main's merge order (scratch copy of `merge-order/ORDER.txt` at origin/main) the same check reads "checked as if placed after RestrictionToSynchronizedIntervalsPartV … depcheck: 156 roadmaps, 897 edges, 0 problem(s)".

**Section check** (the brief's command):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 130 finding(s) against dc0acd21af1c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 130 lines are `UNRESOLVED: … no roadmap has that name`. They cite HyperfiniteLengthCategories (5), HyperfiniteLengthCategoriesPartII (16), HyperfiniteLengthCategoriesPartIII (31), HyperfiniteLengthCategoriesPartVI (1), VerticalFluxReduction (2), RestrictionToSynchronizedIntervalsPartIII (1) and RestrictionToSynchronizedIntervalsPartV (74). There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.

Before the repair the same check gave 130 lines: 33 of accepted designs, 68 of Part V, 25 of Part VI, 2 of Part II and 2 of Part IV. The lines for Parts II, IV and VI are gone. Every remaining line cites an accepted design on board main that is earlier in board main's merge order (lines 527–533, 627, 649 and 650) and is not yet a roadmap pull request. This is the class the review set aside as false positives. I believe these lines are not defects of the README: the check reads only the content repository and its open roadmap pull requests, where these designs do not exist yet.

**Plan.** `design.validate_plan(plan, "RestrictionToSynchronizedIntervalsPartVII")` returns `[]`. `design_summary` reads "design of RestrictionToSynchronizedIntervalsPartVII: 6 layers, 29 targets, 53 tests, 4 gaps (4 for suppliers)". A DFS over the `target:` prerequisites finds no cycle and no forward edge. Every target's prerequisites equal those parsed from its *Needs:* line, plus the `gap:` slug of each Layer 0 section it uses.

**Lean.** This is the design stage: there is no `Suggested.lean`, so nothing was elaborated and no `#check @` comparison applies.

## Adversarial pass (new and changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.26(a)–(b) | A = 0; y = μ_s | equation reads ev(s, y)(view a₂) = 0; ev(s, μ_s) = id, kernel ⊥ with zone den of height 0, so height MM(s, x, μ_s, 0) = 0 | holds | none |
| 0.26(c) | x = x′; x ≤ x′ | MM(s, x, y, A) = itself; v(x) ≤ v(x′) | holds (inclusion direction right) | none |
| 0.26(d) | bands (1, 2), (1 + ε, 2), thickness 1 | μ: log 2 vs log 2 − log(1 + ε), gap ≤ ε; ν: 1/2 vs 1/(1 + ε) − 1/2, gap ε/(1 + ε) | peers | Check |
| 0.26(d) | bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | max a = 1 + 2ε > 1 + ε = min b; μ_s = log(1 + ε) tiny | no common lower slot, excluded by 1 ≼ μ_s | Check |
| 0.26(e) | s = t | both sides MM(s, x, y, A) | holds; CheapB needed for the branch action to pass resX (ColdPage (9)) | none |
| 0.27(a) | ℤ/3, f = x = y = id | v − u = 0 on the diagonal; v + u = 0 on the antidiagonal, (1, 1) ↦ 2 ≠ 0 | sign fixed by the graph | Check |
| 0.27(c) | U = ⊥; U = top | restrict(⊥) = ⊥ ↦ ⊥ = restrict(⊥, μ_s); row(V(x) × V(y)) = X(s) (ev(s, y) onto, y wide) = restrict(top, μ_s) | holds at both ends | none |
| 0.27(c), reductions | dimensions | codim of red₂ zone = 2B·mass(U)·res μ_s = dim knot₂(U); dim row₂(T₂) ≥ dim knot₂(U) | inclusion is equality | none |
| 0.27(e) | A = 1; A = 0 | ver₂(1) = id, ver₂(0) = 0 | both keep knot₂ | none |
| 0.27(f) | e = 0 | verY(m, m, 1) = id; Sub(m, m); range powY = Y = range changeY(m, m); dim = unit·B·res μ_s = dim Y | holds; + sign would exceed dim Y | Check |
| 0.27(g), (h) | m = m′; e = 0 | liftBill(m, m) = sepBill + gapBill(m, m) ≥ 0; verY(m, m, 1)(knot_m) = knot_m | holds | none |
| 0.28(a) | (ℤ/4)², f = second projection, U first factor, V second, c = β = 2 | f(U) = 0, V ⊓ range f = V of length 2; with c = 1, Im_1(Y) = (2ℤ/4)² ⊄ 0 ⊕ ℤ/4 | c < β needed | Check |
| 0.28(a) | U = V = ⊥; U = X, V = Y | ⊥ = ⊥; range f = Y ⊓ range f | holds | none |
| 0.28(b) | b = (U, U); b = (⊥, U) | spread 0, amount 0; knot(⊥) = ⊥, spread = D(knot(U), E) | direction right | Check |
| 0.28(c) | share 0 (b = a); share 1 (b = a·num p) | arc(a)(a) = 0, mass 0; arc = id, mass mass(U)·res x (Part V 2.7(a)) | holds | none |
| 0.28(c), joint | masses | x·share = (s.t + t.t)·log p·share = μ_s + μ_t (Part V 2.6(a), shares equal under Pairing); range arc mass unit·res(μ_s + μ_t) = mass of Y(s) × Y(t) | hypotheses of (a) met | none |
| 0.28(d) | U = ⊥; U = top | glaze = ⊥, 0 = 0; glaze = range lo = Lens, unit·res(s.t·ν_t·log p) = LensPage (3) | holds | none |
| 0.28(e) | e = 0; full cut | D(knot, Y) = 0 = mass·res 0; dim Y − rank powY = unit·res(fare·ν) = 0.27(f) | holds | Check |
| 0.28(f) | b = (U, U); e = 0 | 0 ≤ D(…); wind₂(0) = id, D(knot₂(U₁), Y₂) = 0 and left side 0 | holds | none |
| 0.29 | I empty; I two points with identity rays | all fluencies 0, 0 ≤ 0; rank of x ↦ (x, x) is 1, sum of ranks 2 | fluency is a joint rank | Check |
| 1.2, Check "The clamp" (F02) | x = 2·ledge, a > 0 | dim V′ = a·res(ledge); a·res x = 2a·res(ledge); res(ledge) ≥ 1 | true; reason corrected | F02 |
| 1.2(a), 3.17(c), 4.19(d) (F03) | plain z, den = ⊥ | hull (T ⊓ v(x)) ⊔ ⊥ has zone T ⊓ v(x) | holds | citation |
| 4.21(d) (C03) | band (1, 2) | ℓ = log 2 ≈ 0.6931 = log 2, the bound attained; b ≤ 2a gives ℓ ≤ log 2 < 1 | holds | citation |
| 4.24(d) (C01) | A = 0; A booked | 0 is CheapB; booked A bought at c′ with c′.y wide gives CheapB (RSS-III §2.9(e)) | peer step legitimate | route |

## Beyond the filed text

- Layer 0 (0.26–0.29) restates, in this roadmap's words, what the filed text cites from Parts IV, VI and II. The air-general form of 0.27 (every air with the air page) is this roadmap's. The new Checks are those of 0.26–0.29.
- The route of 0.27(g) also cites RestrictionToSynchronizedIntervalsPartIII §1.2(d) and PressureLawsAndTaggedPacketsPartIII §3.6(c), the inputs of the cleared action.
- Every source cited is already in `sources.toml` (OAI26lib, with the seventeen Layer 0 files added to its locator and 0.26–0.29 to `cited_for`); no fetch was needed.

## For the maintainers

- **Merge order.** This branch's `merge-order/ORDER.txt` predates the insertion of RestrictionToSynchronizedIntervalsPartV and RestrictionToSynchronizedIntervalsPartIII (board main, lines 649–650). The roadmap now names Part V (as before) and Part III as suppliers; with board main's order it is placed right after Part V.
- **Layer 0 is conditional, as the plan says.** If RestrictionToSynchronizedIntervalsPartIV, PartVI or PartII enters the merge order before this roadmap's package is written, the package cites that part instead of writing the corresponding section 0.26–0.29 and drops its gap. The ids their open designs use are those the sections name (Part IV §§3.7–3.8, Part VI §§1.1–1.3, 1.6, 1.10–1.11, 2.12–2.17, Part II §4.12).
- **Ids.** 0.26–0.29 are new; no existing id changed meaning. RestrictionToSynchronizedIntervalsPartVIII's filed citations of this part (§§21(e), 22(b), 24(d), 25) are unaffected.
- **Naming.** Part V's accepted design calls traces "relations" and frames "presents U/L". The Conventions now state the correspondence; the README keeps the library's names.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §1 | 1.1 | same; the filed citation of Part VI §15 is carried as the planned section 0.28(d) (gap rtsi6-lengths), the section check refusing it |
| §2 | 1.2 | same; the route of (a) again cites RSS-III §10 (= RestrictionSpacesOfStationsPartIII §2.10) as filed (F03); the second Check corrected (F02) |
| §3 | 1.3 | same; Part VI §11(d) carried as 0.27(h) (gap rtsi6-rows-flights-sky); the glaze of the route is 0.28(d) |
| §5 | 1.5 | same; Part VI §§6, 11, 15(e) carried as 0.27(e), (h) and 0.28(d) |
| §6 | 2.6 | same; "Part V §7, opening statements" follows that paragraph to the name Part V's accepted design gives it, §2.7 "Preliminaries" |
| §§8–10, 12–15 | 2.8–2.10, 2.12–2.15 | same; their Part VI citations (§§1(c), 1(d), 2, 10(d), 10–11, 12(b), 14–15, 14(c), 16(b), 16(d)) carried as 0.27 and 0.28 |
| §17 | 3.17 | same; the zone fact in the route of (c), uncited in the filed text, now cites RestrictionSpacesOfStationsPartIII §2.10 (F03 pattern) |
| §18 | 3.18 | same; Part VI §13(b) carried as 0.28(b); the fluency that (b) bounds is defined in 0.29 |
| §19 | 4.19 | same; route of (d) cites RestrictionSpacesOfStationsPartIII §2.10 (F03 pattern); Part VI §17(b) carried as 0.28(f), whose wind₂ is 0.27 |
| §21 | 4.21 | same; route of (d) cites the stamp definition for ℓ ≤ log 2 (C03) |
| §23 | 4.23 | same; Part VI §1 carried as 0.27(b)–(c) |
| §24 | 4.24 | same; Part IV §§7–8 carried as 0.26 (gap rtsi4-peers-and-masks); route of (d) adds CheapB from RSS-III §9(e) (C01) |
| §25 | 5.25 | same; Part II §12 carried as 0.29 (gap rtsi2-fluency) |
| Part V citations in §§1–20 | throughout | cited as filed: RestrictionToSynchronizedIntervalsPartV entered the merge order |

No filed statement changed; the rows record citations only.

## Doubts about the filed text

None.
