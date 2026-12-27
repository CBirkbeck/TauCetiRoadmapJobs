# FIX-RT-RestrictionToSynchronizedIntervalsPartV~2

This report answers red-team round 2, passes a and b. Both passes accepted the roadmap and raised no finding. Pass a raised C01 and N01; pass b raised C01, N01 and N02. Below, each correction and note has a section, including the ones applied without dispute. Files changed: `packages/RestrictionToSynchronizedIntervalsPartV/README.md` only. `Suggested.lean`, `additions.json`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-RestrictionToSynchronizedIntervalsPartV~2a/C01 (small correction) — applied

Change: route of 2.8(e), first claim. Old: "recentre at w = x + 1 + h (2.6(c)), …". New: "if a = b, both heats are 0 by (c), x and 1 being widths, and the right side is 0, as share(p, a, a) = log 1/log p = 0; otherwise a < b ≤ 2a, and recentre at w = x + 1 + h (2.6(c)), …".

Evidence: OAI26lib ER/Rebase/Balance.lean, Sync.small_heat. It first splits `r.2.1.eq_or_lt`, then closes the case a = b with `heat_zero` at the width x and at the width 1 (Balance extraction lines 39–42), and only then calls `recenter` with `lt` (line 44). The recentring of 2.6(c) takes a < b ≤ 2a.

## RT-RestrictionToSynchronizedIntervalsPartV~2a/N01 (format note) — not actionable in this package: it applies at the port, once the five suppliers named have a README the section check reads

Change: none.

Evidence: the note says so itself: "once HyperfiniteLengthCategories, its Parts II, III and VI and RestrictionToSynchronizedIntervalsPartIII have a README the section check reads". Those five roadmaps are still on the board only:
- this round's citation list (`roadmaps resolve`) reports each as "no roadmap … on main or in an open pull request";
- the signed form on a *Needs:* line gives `UNRESOLVED … no roadmap has that name` at the package stage.

The Dependencies paragraphs already carry every id, with its section sign. Both passes compared those ids with the routes and accepted them.

## RT-RestrictionToSynchronizedIntervalsPartV~2b/C01 (small correction) — applied

Change: route of 2.7(b), last claim. Old: "DigitPage (1) and (2) with the carrying of (a)". New: the first equality of the cut identity at the widths x, max(0, y − x) and y, with e = step(p, x). The route gives the three side conditions:
- max(0, y − x) is a width (RestrictionSpacesOfStationsPartII §1.1);
- x + max(0, y − x) = max(x, y) ≈ y;
- x ≈ fare(p, step(p, x)) (RestrictionSpacesOfStationsPartII §1.2(d)).

Evidence: OAI26lib ER/Rebase/Through.lean, Sync.cut (Through extraction lines 72–75), is `(u.cut_split … (show z.Width (max 0 (y-x)) …) … (e := z.step p x) …).1`. RestrictionSpacesOfStationsPartII §1.2(d), at the head of its open pull request, states that fare(p, step(p, x)) ≈ x for p in the menu and x ≥ 0. Its §1.1 defines a width as an x ≥ 0 that is moderate at d. The reviewer is right that DigitPage (1) and the carrying of (a) give only bind(U, p, x) ≤ cut(p, y, x)(bind(U, p, y)), and that DigitPage (2) does not bound the image from above. 2.7's *Needs:* line already lists RestrictionSpacesOfStationsPartII §§1.1 and 1.2. The supplier contract for §1.2 now names the fact used: "with fare(p, step(p, x)) ≈ x for p in the menu and x ≥ 0".

## RT-RestrictionToSynchronizedIntervalsPartV~2b/N01 (format note) — applied

Change: Comparison of 2.8. Old: "the library reads one free reservoir twice, the full bar at width x and the short bar at width one". New: "the library bounds together, through the twin bound (b), the heat of the binding at width x divided by B and the heat of ρ_(B−h)(bind(U, p, 1)) at width 1 divided by h".

Evidence: the new clause describes the statement of twin_heat (heat at width x of bind over B, plus heat at width 1 of the roll by B − h over h, bounded by one right side). It also describes small_heat's call of twin_bound (Balance extraction lines 29–33, 66 and 77–81). The longest run it shares with the docstrings of twin_heat (Balance line 75) and twin_bound (Heat line 35) is three words.

## RT-RestrictionToSynchronizedIntervalsPartV~2b/N02 (format note) — applied

Change: 2.8's *Needs:* line and its sentence in the Dependencies of Layer 2 now list "RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.14 and 5.19" (the old list was §§1.1, 3.14 and 5.19). This adds §1.2 for powMat and step in the route of (d). It also adds §1.4, by the pattern below.

Evidence: the route of 2.8(d) writes vy(p, 1, x + 1, powMat(p, step(p, x))). powMat and step are defined in RestrictionSpacesOfStationsPartII §1.2(a) and (d) at its open head.

Pattern search: I scanned 1.1–2.10 for supplier operations and facts that a statement or route names but that are missing from that section's *Needs:* line (a scan script, then each hit read by hand). Two more cases are of the same kind and are repaired:
- **2.8, RestrictionSpacesOfStationsPartII §1.4(c).** The route of (e) uses that Vy(x, p) is a free bar of length B, and B > 0 ("Im_B(Vy(x, p)) = ⊥", "Im_(res h)(Vy(x + 1, p)) = Ker_(B−res h)(Vy(x + 1, p))"). The library's small_heat takes this from `free_Vy_dim` (Balance lines 58 and 64), which RestrictionSpacesOfStationsPartII §1.4 locates in Rect/Film.lean.
- **2.9, RestrictionSpacesOfStationsPartII §5.19.** Statement (b) and its route name onDouble(p, restrict(U, x) ⊓ ker ev(s, x)), and onDouble is defined in RestrictionSpacesOfStationsPartII §5.19(b). 2.9's *Needs:* line and Dependencies sentence now read "§§1.1, 1.2, 1.6, 2.7, 3.11, 3.12, 3.14, 3.16, 5.19 and 5.20".

The other hits are not added. Each is either a false match, or standing vocabulary that the Conventions fix together with its section:
- slots and primes (RestrictionSpacesOfStations §§1.5, 1.6);
- free bars (RestrictionSpacesOfStations §2.9);
- plates and their printing (RestrictionSpacesOfStationsPartII §2.7);
- Mounts (RestrictionSpacesOfStationsPartII §3.12);
- valid modes (RestrictionSpacesOfStationsPartII §1.6);
- Rooted (RestrictionSpacesOfStationsPartIII §2.12(b));
- legality, ≲ and moderacy, and res (HyperfiniteLengthCategories and its Part II).

The false matches were "moderate" matched as "mode" in 1.5, the arc "shift" in 2.8, and "crop" in 2.9, which cites this roadmap's own 1.4(c).

## Checks

Elaboration: `lake env lean` on `packages/RestrictionToSynchronizedIntervalsPartV/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so there is no `#check @name` comparison to make, and no binder changed.

Dependency check:

```
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head of the roadmap | yes | (d): step(p, x) = ⌈x·n/log p⌉ and, for p in the menu and x ≥ 0, fare(p, step(p, x)) ≈ x (already on the needs line) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head of the roadmap | yes | a width is an x ≥ 0 moderate at d, so 0 ≤ max(0, y − x) ≤ y gives a width (already on the needs line) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head of the roadmap | yes | (a) powMat(p, e) = scalar(p^e); (d) step(p, x) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head of the roadmap | yes | (c) B > 0; Vy(x, p) is a free bar of length B and mass dim V(x) for p in the menu |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head of the roadmap | yes | DigitPage (3), (4), (5), (9) as used; (3) with RestrictionSpacesOfStations §3.11(c) gives arc(p, x, a)(a) = 0, the case a = b (already on the needs line) |
| 2.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head of the roadmap | yes | (b) onDouble(p, U) is the hull of red₂(p, zone of U) in V₂(x, p) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.7(b), last claim via the cut identity at (x, max(0, y − x), y) | x = y = 0; x = 0, y = 1; x = y + ε with ε tiny at v(sharp); x = y | step(p, 0) = 0, fare 0 ≈ 0, cut(p, 0, 0)(bind) = bind; B·mass·1 = B·mass·0 + B·mass·1 (the whole binding in the kernel); max(0, y − x) = 0, x + 0 = x ≈ y, res x = res y, so B·mass·res y = B·mass·res x + 0; max(0, 0) = 0 and x + 0 ≈ x | holds; the three side conditions are met in each case | route replaced |
| side condition: max(0, y − x) is a width | x, y widths (≥ 0, moderate at d) | 0 ≤ max(0, y − x) ≤ max(0, y) = y, so moderate at d | holds; uses x ≥ 0 | stated in the route |
| side condition: x ≈ fare(p, step(p, x)) | x = 0; x = log p/(2n) | fare(p, 0) = 0; step = 1 and fare = log p/n, with x ≤ fare ≤ x + log p/n, log p/n tiny at v(sharp) | holds for p ∈ M, x ≥ 0 (RestrictionSpacesOfStationsPartII §1.2(d)) | cited |
| 2.8(e), first claim at a = b | a = b = 1, p = 3; a = b = √3 | heat(p, x, bind, a, a) = dim 0 = 0, heat(p, 1, ρ_(B−res h)(bind), a, a) = 0; right side mass·res(x + 1 + h)·res(log 1/log 3) = 0 | 0 + 0 ≤ 0, holds | split added to the route |
| 2.8(e), second claim at a = b | same | left side 0; right side mass·(res x + 1 + h)·0 = 0 | holds (the residue form of 2.6(b) uses the first claim on the arcs with b ≤ 2a, a = b included) | none |
| Comparison of 2.8 | twin_heat statement; small_heat proof | heat_x/B + heat_1(roll by B − h)/h on the left of one bound; twin_bound called with D, T = bind(U, p, w) | the description matches both | reworded |
| Supplier contract §1.2 | RestrictionSpacesOfStationsPartII §1.2(d) at its head | "for p in the menu and x ≥ 0, fare(p, step(p, x)) ≈ x" | matches | clause added |

## Pattern search

- Uses of 2.7(b)'s last claim elsewhere: the route of 2.8(e) uses cut(p, w, x)(bind(U, p, w)) = bind(U, p, x) for x ≤ w, and the route of 2.9(e) uses cut(p, x, b)(v) ∈ bind(U, p, b) for b ≲ x. Both read correctly with the repaired route and need no change. No other route cites "DigitPage (1) and (2)".
- Recentring and strict inequalities: 2.6(c) is used only in the route of 2.8(e). The other strict-inequality steps already treat the equal case: the route of 2.10(c) says "for x = y the slice is 0", and 2.10(a) defines u as 0 off x < y. The hypothesis of 2.6(b) on short arcs includes a = b.
- Library wording in Comparisons: the only clause flagged is the one in 2.8 (N01). The other Comparison paragraphs (1.1, 1.2, 2.6, 2.9, 2.10) describe the manuscripts or Mathlib, and were compared with their sources in both passes.
- *Needs:* completeness: see N02 above.

## Beyond the filed text

- The case split a = b in the route of 2.8(e) (the library's own first step).
- The route of the last claim of 2.7(b) (the library's own step through Sync.cut_split), with RestrictionSpacesOfStationsPartII §§1.1 and 1.2(d).
- RestrictionSpacesOfStationsPartII §§1.2 and 1.4 on the needs line of 2.8, and §5.19 on the needs line of 2.9, with the matching Dependencies sentences; the clause "fare(p, step(p, x)) ≈ x" in the supplier contract for §1.2.

## Maintainer notes

- No name or id that another roadmap cites changed. No section was added, removed or renumbered, and no statement changed.
- The new supplier edges (2.8 → RestrictionSpacesOfStationsPartII §§1.2, 1.4; 2.9 → RestrictionSpacesOfStationsPartII §5.19) point to a roadmap earlier in the merge order. The section check reads them against that roadmap's open head.
- At the port, the five board-only suppliers named in the N01 section still need their ids moved onto the *Needs:* lines.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §7 (route of (b)) | 2.7(b), route | reworded: the route of the last claim follows the library's Sync.cut; statement unchanged |
| §8 (route of (e)) | 2.8(e), route | reworded: the case a = b is split off before recentring; statement unchanged |
| §8 (Manuscript comparison, "reads one free reservoir twice") | 2.8, Comparison | reworded: the filed clause followed a docstring of the library and is now in the roadmap's own words |
| §8 (Needs) | 2.8, *Needs:* and Dependencies | reworded: RestrictionSpacesOfStationsPartII §§1.2 and 1.4 added to the filed RSS-II §§14, 19 (with §1.1 as before) |
| §9 (Needs) | 2.9, *Needs:* and Dependencies | reworded: RestrictionSpacesOfStationsPartII §5.19 added |
| §6(a), §6(b) | 2.6(a), 2.6(b) | not touched this round; carried as corrected: RT-RestrictionToSynchronizedIntervalsPartV~1b/F01 and RT-RestrictionToSynchronizedIntervalsPartV~1a/C01 |
