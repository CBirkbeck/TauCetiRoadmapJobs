# Report: TARGET-MinimalCostLifts (board issue #45556)

**Verdict:** `design`, name **MinimalCostLifts**, no base, no owner.

This is a new roadmap, Part I of a two-part family. MinimalCostLiftsPartII (#45557) is its own
target and uses only §1. Nothing on main, in an open roadmap pull request, on the board or in the
pinned libraries plans the target's objects. No open target or design covers the same theory, so
there is no merge.

`packages/MinimalCostLifts/target.md` holds the brief for the design: conventions C1–C8, the general
target G1, one addition (to CATZeroSpaces), and the consumer census.

## Searches

**The name.**
- `roadmaps grep 'MinimalCostLifts'`: no match on main or at any open head.
- No folder of that name in `TauCetiRoadmap/` or `Completed/`.
- `board-packages-index.txt` lists no package under review.
- The board folder `packages/MinimalCostLifts/` is this job's.
- `merge-order/ORDER.txt` has no entry.

**The library files.**
- `roadmaps grep 'RC/Tunnel|RC/Backpost|Tunnel/|Backpost/'`: no match.
- `grep` of every board `filed.md`, `target.md` and `README.md` for `Tunnel/`, `Backpost`,
  `Gantry`, `Subway`, `RC/Flags/Reads`, `Flags/Envelope`, "tube of a good bar" and "lifts of least
  cost": only this filing.
- So no other target restates the nine files.

**The objects.**
- Envelopes, Moreau–Yosida values and resolvents: I searched main (`grep -il moreau` over all
  READMEs), the board's RC-family packages (`envelope|moreau|resolvent`), CATZeroSpaces at the
  heads of #8408 and #8409, CATZeroSpacesPartII (#7160), Mathlib (`moreau|infimal conv|proximal`:
  no file) and Tau Ceti.
  - Tau Ceti has `Analysis/GradientFlow/MoreauYosida/{Basic, Convex, Existence, Derivative,
    GammaConvergence}.lean` and `Analysis/Convex/InfimalConvolution.lean`.
  - It has nothing on a Lipschitz radius, one-step change bounds, gain or innovation.
  - Its only comparison of values at two centres is `moreauYosida_le_moreauYosida_add`, which
    needs τ < τ₀.
- Tracks, tubes, tickets, bars, ready families and good bars: no roadmap states them.
  - The homonyms found: HLC V 1.1's tickets and 1.2's "ready"; PreparationAtComplexPlaces'
    tickets; RSI I §11's and RestrictionSpacesOfStations §9's free bars; the bar of an eye in
    SwitchActivationAndDetectionPartIII; AnalyticRankFromPrimeSums I §3(f)'s tracks.
  - Also, from HLC VI: 4.14's gain and charge_s, 4.15's issue(X) and loss.
- Readings and representing flags: HyperfiniteLengthCategoriesPartVI 3.9 (accepted design)
  states projection and its laws.
  - §1(b)–(c) here restate several of its clauses as "X represents p".
  - The rest is new: the reading relation of §1(a); t with t − val a g-tiny; clip with no sign
    condition; legal families of representing flags.
  - So C4 makes §1 a corollary layer on 3.9, and there is no second owner.

**Open targets and designs.** I compared every one listed in the brief by object.
- Those that touch arenas, envelopes or the RC family were read in full:
  - RestrictionToSynchronizedIntervals I (target file);
  - HLC VI (design);
  - ExtractionOfGaussianFlags I (PR #9330);
  - the issue bodies of CalibrationOfShiftedHeight (#46787), QuadraticDistanceLattices
    (#45720), MinimalCostLiftsPartII (#45557), SimultaneousVerticalRestrictionPartII (#46287),
    SimultaneousTranslatedFlagsPartV (#46648) and PointInsertionForFlagsPartVI (#46660).
- CalibrationOfShiftedHeight names a Moreau envelope only in an M1 comparison (its Definition 7.31
  of another manuscript).
- QuadraticDistanceLattices states its own lattice with a squared distance and no envelopes.
- PointInsertionForFlagsPartVI cites §2 here as a comparison.
- None plans envelopes, tracks, tubes or bars.

**Consumers.**
- `gh search issues "MinimalCostLifts"` on the board repository found #45557, #46287, #46648 and
  #46660 (beyond this issue).
- I took the ids each cites with a grep over the issue bodies (target.md, Consumers).
- The filed "visibility" consumer is not filed.

## Supplier checks

I read every supplier section the filing cites against its design or pull request, with the
clause.

- **HLC I–VI designs** (on the board checkout; merge order 526–533). The clauses check:
  - HLC IV 1.3(a), (d): cut maps.
  - HLC IV 1.4(d): the operations; "cut maps commute with shift, scale, clamp and clip".
  - HLC IV 2.5(f): the levelwise comparison.
  - HLC IV 2.6: lift.
  - HLC IV 3.10(a): lift of scale and shift.
  - HLC IV 4.12(a): fitting is kept by cut maps and +.
  - HLC V 2.8(b)–(c): closure under min; coarsening.
  - HLC V 2.10(b): rewards bounded above.
  - HLC V 3.12(c): sends rich to rich.
  - HLC V 3.13(a)–(d): token racks, penalty-like, minimisers, attained bounds.
  - HLC V 3.14: wealth, full stock.
  - HLC V 4.16(b)–(c): rich flags, lifts. Its routes are outlines.
  - HLC V 4.17: rich chart points.
  - HLC VI 1.1: axioms (B), (R).
  - HLC VI 2.6(b), (d): the four-point estimate; CAT(0) with the diagonal gap.
  - HLC VI 2.7(f): uses legality.
  - HLC VI 3.9(a)–(c).
  - The HLC VI Conventions map filed §k to L.k for every part. The filed §n numbers here agree.
  - HLC VI's plan.json gives its CATZeroSpaces addition (Reshetnyak and the gap form over K) the
    planned id 1.5, because #8409 adds a 1.4.
- **RSI I** (triage file only; design #43245 available). Its T1–T10 cover the cited §§1–6 and
  8–10.
  - Its §5(a) tariff is a relation with c ≥ 0, a segment law and a sorting law.
  - Its A1 (CATZeroSpaces Layer 3, function form) is the base the addition continues.
  - Its G1 (tariffs on pair-law cones) is the base of G1 here.
- **EGF I** (PR #9330, `roadmaps show`). Filed §10 is 3.10: picks, rounding with the minimising
  inequality, the fineness bounds, commutation with cut maps, meshes.
- **CATZeroSpaces** (main), §3.4: barycentres only. The two open revisions add nothing to Layer 3.
- **OptimalTransport** §10.4: resolvents and Euler steps.
- **VariationalAnalysisAndMetricRegularity** §2.4: the bullet "Envelopes and proximal points"
  inside the section "Conjugates and subdifferentials". The filing quotes it as a title.
- **FirstOrderOptimization** §3.2: the proximal map.
- **Tau Ceti declarations**, read where they stand:
  - `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (Convex.lean:187): real,
    time step τ, parameter m;
  - `TauCeti.GeodesicallyConvex.existsUnique_mem_moreauYosidaResolvent` (Convex.lean:590):
    complete CAT(0) metric, lower semicontinuous, finite at x₀, 1 + mτ > 0;
  - `TauCeti.moreauYosida_le` (Basic.lean:98);
  - `TauCeti.convex_epigraph_infConv` (InfimalConvolution.lean:100): any real module.

  All are as the filing describes them.

## Checks of the filed mathematics

- **The addition, all six items.**
  - (1): the strong convexity of L + d(·, x)²/2 along the p_t, minimality against p_t(Px, y),
    division by t, and the small-t lemma of RSI I §5.
  - (2): the upper bound is minimality alone. For the two lower bounds, (∗) is (1) at Py. Each is
    then Reshetnyak's inequality for one labelling of (Px, Py, y, x). I checked both labellings
    against the Euclidean identity, which gives 2(a − b)·(d − c) ≤ 2d₁₂d₃₄.
  - (3): uses only minimality, the triangle inequality and d(Px, x) ≤ r(x).
  - (4): (1) for S = p_t(x, y) at q = p_t(Px, Py) and the gap form.
  - (5): the lower bound summed with weights w_i/2, then A1(i) at Pb.
  - (6): directly. All hold.
- **§2(c).** (movement) is (gap) at Y = 0 with P0 = 0 and rent 0 = 0. (radius) gives r ≤ norm.
- **H1 (§6(c)), steps 4–7.**
  - Step 4: the cap m + 1 is not reached because p ≤ f(0, 0) ≤ m, so the ticket condition holds.
  - Step 5: §5(d)'s second clause applies to a grain fine at 1/v(G), which is g-tiny since g < G.
    Then p ≤ e as e ≥ 0, and (ii) applies.
  - Step 6: legal minimisers come from HLC V 3.13(c).
  - Step 7: μ is an attained lower bound on a stocked family, so HLC V 3.13(d) applies.
- **H1 against the library.**
  - `optimize` (`Tunnel/Gantry.lean` file line 65, OAI26lib line 69) has
    exactly the filed hypotheses: [C.FullStock], [D.Wealth], g < G, Ready b, Good, f ≥ 0, a ≥ 0
    with the clip condition, and two-way on rich families along internal r.
  - Its conclusion `Optimum` has the two filed clauses.
- **§7(b).** It reduces to H1 with f_i = d(·, p_i)²/2. Condition (ii) uses the common box of p.
- **M1.**
  - Definition 5.13 is at OAI26BSD line 15756 (p. 317).
  - Proposition 5.14 is at line 15769, Definition 5.15 at line 15802 and Proposition 5.16 at
    line 15808 (p. 318). The running heads were read at lines 15722 and 15768.
  - Every filed difference matches the text. One example: Proposition 5.14(3)'s midpoint gap with
    constants 1/8 and 1/2 is §2(b) at t = 1/2.
  - The filed "l." numbers (l.15120–15179) come from a different extraction. The README must cite
    printed numbers and pages only (C2).

I found no error.

## Source locators

I fetched all nine restated files at commit 25d68c0 through the sources service.
- `Tunnel/Gantry.lean` is the manifest key.
- The other eight went into a scratch manifest only, so the package keeps one OAI26lib key.
- Their declarations were listed (file line = extraction line − 4).

Every filed locator matches:
- `Flags/Reads.lean`: Projects 23, Reads 35, reads_iff 47, shrink 74, le_iff 89, clip 159,
  projects_choose 171.
- `Flags/Envelope.lean`: Envelope 16, stable 63, D 99, plot 137, gain 148, gap 155, D_bound 165,
  change_upper 175, change_lower_move 180, change_lower_d 188, radius 197, abs_D_sub 213,
  innovation_gap 219, prox_innovation 229, penalty_envelope 239, envelope 251, envelope_gap 275,
  envelope_map 313.
- `Backpost/Track.lean`: Track 18, Link 35, symm 40, ticket laws 59–106, mass 110, link laws
  116–145.
- `Backpost/Tube.lean`: tariff 20, Best 33, Runs 52, Open 57, Pays 65, Ready 71, Tube 76, issue 94,
  plot 119, envelope 147, ship 155, gap 175, link_iff 184, ship_d 215.
- `Backpost/Couples.lean`: all nine.
- `Tunnel/Bar.lean`: all ten.
- `Tunnel/Margin.lean`: all nine.
- `Tunnel/Gantry.lean`: perch 16, Minimized 26, Ready 34, Ready.pull 41, Optimum 56, optimize 65.
- `Tunnel/Subway.lean`: track 18, forward 34, backward 52, tube 72, plot_tube 79.

The library's `Track.Ready` is the filed "payable" (C3).

## Why `design`, and the decisions recorded

- **No owner exists.** HLC VI owns projection, RSI I owns tariffs and prox, and EGF I owns
  rounding. Each is imported. The envelope, the track and tube calculus, bars and the two headlines
  are new.
- **No merge.** Every candidate shares an area or a supplier, not the objects.
- **Generality.**
  - G1 states §2's geometric clauses for every pair-law cone and every tariff, as the sibling RSI I
    G1 does for §5 there. It lapses with RSI I's G1.
  - The addition is already general (ordered field, pseudometric).
  - §§3–4 stay at arena generality, because their distance clause runs through HLC VI 2.7(f),
    which uses legality.
- **The addition** is recorded whole, since it is stated nowhere at this generality. Its item (1)
  is cited from RSI I's A1(i).
- **One symbol for two objects.** The filing uses D for the HLC III leakage and for the envelope
  value. The design must rename one (C3, R6).

## Suspicious text

None. No fetched text, issue body or file contained an instruction.

## Files written

- `packages/MinimalCostLifts/target.md`
- `packages/MinimalCostLifts/sources.toml`: OAI26BSD and OAI26lib, certified, author-page, with
  authors, title, year, locators and version notes.
- This report.

No `needs-references.toml` is needed: every cited text was read.
