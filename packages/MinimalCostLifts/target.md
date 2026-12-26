Verdict: design
Name: MinimalCostLifts
Base: none
Owner: none

# Minimal cost lifts, Part I: readings of views, envelopes of tariffs and losses, tracks and tubes between arena objects, bars between views of two length categories, and lifts of least cost

Filed as board issue #45556. The filed text (`packages/MinimalCostLifts/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C8 and the general target G1 below. The report
(`reports/TARGET-MinimalCostLifts.md`) records the searches, the checks of the filed mathematics
against the formal library and the manuscript, and the consumer census.

## Scope

This is a new roadmap, Part I of a two-part family. Part II, MinimalCostLiftsPartII (board issue
#45557, target available, no triage file yet), is its own board target and becomes a Part II roadmap
on this base. It uses only §1 here (Consumers).

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states envelopes on arena objects, tracks, tubes, coupled automorphisms, bars between
views with their tickets, or the theorem on lifts of least cost (report, "Searches"). This is the
family's first part, so it is a design, not a Part II. There is no merge:

- **HyperfiniteLengthCategoriesPartVI** (accepted design, merge order 533) owns arenas, the arena
  of views and projection (its 3.9). Filed §1(b)–(c) restate several clauses of 3.9(a)–(c) in the
  language of "representing flags". §1 is a thin corollary layer on 3.9, not a second owner (C4).
- **RestrictionToSynchronizedIntervals** (Part I, triaged, design available as #43245) owns
  tariffs, best pairs, stable updates, box stock and proximal points (its §§3–6), and the views'
  box stock (§10). §2 here builds the *envelope* (the resolvent with its Moreau–Yosida value) on
  top of them. That object is stated nowhere else. RSI I's triage lists §§3–6 as having no filed
  citer; this roadmap is one.
- **ExtractionOfGaussianFlags** (open roadmap pull request #9330) owns picks, rounding, fine
  grains and meshes (its 3.10). §5(d) uses them.
- **CalibrationOfShiftedHeight** (#46787), **PointInsertionForFlagsPartVI** (#46660) and
  **QuadraticDistanceLattices** (#45720) name Moreau envelopes or squared-distance lattices only as
  comparisons, or state other objects (report). They share an area, not a theory.
- **SimultaneousVerticalRestrictionPartII** (#46287) and **SimultaneousTranslatedFlagsPartV**
  (#46648) cite this part by section. They are consumers.

**What this part owns.** Four layers in the filed order, which the dependencies force: §1 is used by
§§5–7; §2 by §§3–4 and 7; §§3–4 by §7; §5 by §§6–7; §6 by §7.

1. Readings and representing flags (§1): "x reads a in V" for the elements of R_G and a view V
   at g; flags representing points of views; the laws of both.
2. Envelopes (§2): envelopes of a tariff on an object of an arena, with their value D; (gap),
   (movement), (change), (radius), (gain), (innovation); submodularity and the loss law of D; the
   envelope env(L) of a loss over box stock; the penalty clause for petit families.
3. Tracks and tubes between objects of arbitrary arenas (§§3–4): tracks, links and their laws;
   best tickets, running, open and payable tracks; tubes with issue and ship; coupled
   automorphisms.
4. Bars between views and lifts of least cost (§§5–7): bars, charges, good bars and their
   tickets, rounding; ready families; the theorem on lifts of least cost (§6(c)); the track of a
   good bar and the tube of a good bar (§7(c), (d)).

**Boundaries.** These are imported by name and section, never restated (ids per C1 of each
supplier's brief or design):

- HyperfiniteLengthCategories I–VI: the universe, testable types and probes, legality and plots,
  scales, R_G, val, res, legal extrema, length categories and subobjects, flags, cut maps, layer
  lifts, charts and points, rewards, penalties, petit, rich, minted, stocked and penalty-like
  families, wealth and full stock, rich flags and chart points, arenas and the arena of views.
- RestrictionToSynchronizedIntervals §§1–6, 8–10: common boxes, guarded spaces and the penalty
  club; embeddings, isomorphisms and automorphisms of arena objects; weights, losses, fid, tariffs,
  best pairs, stable updates, box stock, prox; mass floors; minted flags on a grain; box stock of
  views.
- ExtractionOfGaussianFlags 3.10: picks, rounding, fine grains, meshes.

**Not in this part** (as filed): MinimalCostLiftsPartII's leakage, descent, moves, drops and
refinement; M1's pools, heights, score and list bounds, specializations and cheap automorphisms
(M1 Proposition 5.14(4), (6)), and the agreement of minima on two spaces (M1 Proposition 5.16,
last paragraph). These stay manuscript comparisons.

### Conventions (binding on the design)

- **C1. Section ids.** The consumers cite this part by the filed numbers §1–§7 and the filed
  clause letters (Consumers). The design keeps them, with the family's scheme: the minor id is the
  filed number. Layer 1 holds 1.1, Layer 2 holds 2.2, Layer 3 holds 3.3–3.4 and Layer 4 holds
  4.5–4.7. G1, if adopted as its own section, is 0.8 in a Layer 0 (the pattern of
  HyperfiniteLengthCategoriesPartVI 0.17–0.20). Conventions carries one table from every filed
  `§k(x)` to its place.
- **C2. Locators.**
  - M1 (`OAI26BSD`) is cited by printed number and printed page: Definition 5.13 on p. 317;
    Proposition 5.14, Definition 5.15 and Proposition 5.16 on p. 318 (running heads read). The
    filed "l." numbers come from another text extraction and never appear in the README.
  - The formal library (`OAI26lib`, commit 25d68c0) is cited by file path and declaration name.
    The filed `file:line` locators are all correct (report) but are not README locators.
- **C3. Names and homonyms** (each meaning fixed in Notation).
  - **D twice in the filing.** The filed text writes D(u, v) = dim u − dim(u ⊓ v) (HLC III, used
    in §5(a)(G7) and §5(e)) and D(X) for the value of an envelope (§§2–4). Both meet in Layer 4.
    The design gives one of them another symbol and records the filed one.
  - "payable" (§3(c)) is the library's `Track.Ready`. "ready" (§6(b)) is the library's
    `Bar.Ready`. Keep the filed words; the filing already separates them.
  - The capped charge (§6(a)) is the library's `perch`; the planks of §6's route are flags on
    a grain.
  - Homonyms elsewhere:
    - ticket (§§3, 5) is not HLC V 1.1's tickets, nor PreparationAtComplexPlaces' tickets;
    - ready (§6(b)) is not HLC V 1.2's ready;
    - bar (§5) is not the free bars of RSI I §11 or RestrictionSpacesOfStations §9, nor the bar
      of an eye (SwitchActivationAndDetectionPartIII);
    - track (§3) is not the tracks of AnalyticRankFromPrimeSums I §3(f);
    - issue (§3(d)) is not HLC VI 4.15's graded flag issue(X);
    - gain (§2(b)) is not HLC VI 4.14's gain, nor RSI VII's gain law;
    - charge (§5(a)) is not HLC VI 4.14's charge_s;
    - loss (§2(b), RSI I §4) is not HLC VI 4.15's loss of a grading;
    - envelope (§2) is not M1's degree envelope (RSI I §17), nor the Lipschitz envelope of
      InternalWeakCurves;
    - fee (§5(a)) is not TensorizationAndEdgeCollisions §1(b)'s fee;
    - "reads" (§1(a)) is not QuadraticDistanceLattices' "reads Π_c".
- **C4. §1 on HLC VI 3.9.** "X represents p" is "X fits g and project(X) = p". Each clause of
  §1(b)–(c) that is a clause of HyperfiniteLengthCategoriesPartVI 3.9(a)–(c) is cited there, not
  re-proved. What §1 adds is stated as its own:
  - the reading relation of §1(a) with its laws;
  - t ∈ ℝˢ with t − val a g-tiny in place of a = res_g t;
  - clip(X, t) with no sign condition on t;
  - the legal family of representing flags over a testable type (§1(c)).
  The library's lemmas (`RC/Flags/Reads.lean`) are this reading.
- **C5. Statuses as filed.**
  - §§1–5 are T1, and the addition is T1.
  - §6(c) is T1 given HLC V §16(b), (c), axiom (R) and the rich clauses of HLC VI §9(a). These are
    T2 or outlines where they stand: HLC V 4.16 says its routes are outlines, and HLC VI 3.9
    takes HLC V 4.17(a)–(b) as T2.
  - §7(a) is T1. §7(b)–(d) are T1 given §6(c), axiom (B) (HLC IV 4.13(c), T2 there) and axiom (R).
  - The design keeps every filed Manuscript comparison and Classification line.
- **C6. The addition.** The filing writes one addition, to CATZeroSpaces, "Envelope of a
  penalised point, values in an ordered field". It is the whole statement, items (1)–(6) with
  their routes (Suppliers).
  - It goes in as a new section at the end of CATZeroSpaces Layer 3. It comes after RSI I's
    addition A1 ("Penalised barycentres, values in an ordered field"), which it continues. Its
    item (1) is A1(i) at one point of weight 1, cited, not re-proved.
  - It uses HyperfiniteLengthCategoriesPartVI's addition to CATZeroSpaces Layer 1 (clause (ii),
    Reshetnyak's inequality, and clause (iii), the gap form, for K-valued pseudometrics). That
    addition's plan gives it id 1.5, because open revision #8409 adds a 1.4. The filed "addition
    made to §1.3" means that section.
  - §2's (gap), (movement), (change), (radius), (gain) and (innovation), for the envelope of a
    loss, are its instances at K = R_g with p_t = seg.
  - Fallback: if the host does not accept it, the filed routes of §2 stand, and the addition is
    named in a Classification line only.
- **C7. The acceptance test** (Risks R3).
  - `Suggested.lean` states G1 if the design adopts it. That needs a pair-law cone over a
    linearly ordered field with a hypothesised √ and the tariff relation of RSI I's G1, restated
    as plain structures, as HLC VI's test does (no sorry'd data, no `set_option`).
  - The headlines §6(c) and §7(c)–(d) are recorded as not statable at the pins. Their carriers
    (views, flags, bars, legality, rich families) exist in neither pinned library. The module
    docstring says so.
  - The addition belongs to CATZeroSpaces' test, not this one.
- **C8. Citation forms and order.**
  - HLC I–VI are accepted board designs with no content pull request yet. Cite them by their
    designs' ids (L.k(x), their Conventions tables). Use one citation form that the section check
    accepts for board-only suppliers, and keep it throughout the README.
  - RSI I has no design yet. Cite its filed ids through the table its C1 recommends (minor id =
    filed number), and recheck when its design lands.
  - ExtractionOfGaussianFlags is cited by its pull request's ids (3.10).
  - This roadmap must follow HLC VI, ExtractionOfGaussianFlags and RSI I in the merge order.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (C5). The
locator `filed §k(x)` is the section and clause of the filed text. Library locators are files and
declarations of OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory/RankCircuits` (RC). Every
filed Source line matches its declarations (report). The statements are the filed ones and are not
repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(c) | readings in a view and their laws; representing flags, their laws and the transport of the arena operations; G-moderacy of val on R_g, legal families of representing flags, representing flags with a box | T1 | `RC/Flags/Reads.lean` (`Projects`, `Reads`, `reads_iff`, `Reads.shrink`, `Projects.le_iff`, `clip`, `projects_choose`) |
| T2 | §2(a)–(d) and the addition | envelopes of a tariff; the laws of P and rent; D a loss with (gain); legality of envelopes and of families; (gap), (movement), (change), (radius), (innovation); env(L) over box stock, its gap, the prox identities, the penalty clause, transport along isomorphisms | T1; the addition T1 | `RC/Flags/Envelope.lean` (`Envelope`, `stable`, `D`, `plot`, `gain`, `gap`, `D_bound`, `change_upper`, `change_lower_move`, `change_lower_d`, `radius`, `abs_D_sub`, `innovation_gap`, `prox_innovation`, `penalty_envelope`, `envelope`, `envelope_gap`, `envelope_map`) |
| T3 | §3(a)–(e) | tracks, links, reversal; the laws of tickets and links; the tariff of a track, best tickets and their uniqueness, running, open and payable tracks; tubes, issue, their law and legality; the envelope and ship of a tube and their laws | T1 | `RC/Backpost/Track.lean` (`Track`, `Link`, `symm`, the ticket and link laws, `mass`); `RC/Backpost/Tube.lean` (`tariff`, `Best`, `Runs`, `Open`, `Pays`, `Ready` = payable, `Tube`, `issue`, `plot`, `envelope`, `ship`, `gap`, `link_iff`, `ship_d`) |
| T4 | §4 | coupled automorphisms; products, inverses, reversal; links and best tickets; P, ship, rent and D equivariant; owe bounds | T1 | `RC/Backpost/Couples.lean` (`Couples`, `mul`, `inv`, `best`, `map_P`, `map_ship`, `map_D`, `owe_P`, `owe_ship`) |
| T5 | §5(a)–(e) | bars, charges, good bars (G1)–(G7); tickets of a bar; the laws for a good bar; rounding of witnesses, clipped and fee-bounded witnesses; equalities of owe, d, π, norm, tr between the two sides, sums and sortings of tickets | T1 | `RC/Tunnel/Bar.lean` (`Bar`, `charge`, `Good`, `Ticket`, `distant`, `Good.floor`, `shift`, `scale`, `clip_le`, `clipped`); `RC/Tunnel/Margin.lean` (`round`, `Good.grid`, `brisk`, `owe0`, `dist`, `add_eq`, `sup_eq`, `ticket_add`, `ticket_sort`) |
| T6 (headline H1) | §6(a)–(c) | minimising tickets, the capped charge; ready families and their pullback; **the theorem on lifts of least cost** | (a), (b) T1; (c) T1 given C5 | `RC/Tunnel/Gantry.lean` (`perch`, `Minimized`, `Ready`, `Ready.pull`, `Optimum`, `optimize`) |
| T7 (headline H2) | §7(a)–(d) | the track of a good bar; running and paying of ready families; **the tube of a good bar** and the legal family of tubes | (a) T1; (b)–(d) T1 given C5 | `RC/Tunnel/Subway.lean` (`Bar.track`, `forward`, `backward`, `tube`, `plot_tube`) |

The headlines, in the filed words' sense:

- **H1 (§6(c)).** Let C have full stock, D have wealth and g < G. Let b be a ready family, over an
  internal type I of the probes' level, of good bars b_i from views v_i of C to views w_i of D at
  g. Let f_i : Pt(v_i) × Pt(w_i) → R_g satisfy:
  - (i) f_i ≥ 0;
  - (ii) for some a ≥ 0 in R_g, f_i(clip(x, a), clip(y, a)) ≤ f_i(x, y);
  - (iii) f is two-way on rich families along every internal r : J → I.

  Then, over testable I, there are legal families (x, y, c) with (x_i, y_i, c_i) minimising
  c + f_i over the tickets of b_i. Over I of the probes' level, the minimal values
  i ↦ c_i + f_i(x_i, y_i) of any minimising families, legal or not, form a penalty.
- **H2 (§7(c)–(d)).** Under the same hypotheses on C, D, g, G, a good bar whose constant family
  over the one-point probe is ready has as its track a tube from V to W. So every point has a
  unique best triple (P x, ship x, rent x), and §§2–4 apply to it. A ready family of good bars,
  each ready over the one-point probe, gives a legal family of tubes.

### General statement beside the filed ones (principle 3)

- **G1. The envelope of a tariff on every pair-law cone.**
  - HyperfiniteLengthCategoriesPartVI states the arena geometry for every pair-law cone over a
    linearly ordered field K with square roots (its 0.17–0.20). RSI I's triage (its G1) has its
    design state tariffs, best pairs and stable updates there, for finite weights.
  - The following filed clauses use only that geometry and field arithmetic, with no legality:
    - the consequences of clause (i) of §2(a): rent ≥ 0, P(0) = 0, rent(0) = 0, shift, constants,
      trace, monotonicity, contraction, boxes, norm, owe, tail, d₁, and that X ↦ P(X_a) is a stable
      update;
    - (gain) and the submodularity of D in §2(b);
    - (gap), (movement), (change), (radius) and the first two clauses of (innovation) in §2(c).
  - The design states them as final targets for every pair-law cone P over K and every tariff on P
    in the sense of RSI I's G1, for a pair (P, rent) satisfying clause (i).
  - The filed forms follow by instantiation at K = R_g. The routes are the filed ones. Status T1.
  - The legality clauses stay with the arena: clause (ii), the legality of envelopes and of their
    families, the penalty clause of §2(d), and the clause of (innovation) that uses box stock.
  - If RSI I's design does not adopt G1, this G1 lapses and the filed forms stand alone. The
    consumers cite only filed ids, so their citations stay valid.

No other filed statement is a special case of a more general one that the sources support:

- **The addition (C6)** is already stated at the general level: an ordered field, a pseudometric,
  points p_t with the CAT(0)-type inequality, and existence of minimisers as a hypothesis. Its real
  CAT(0) counterparts in Tau Ceti are comparisons (Suppliers).
- **§§3–4** are stated for objects of arbitrary arenas. Their routes are not pure geometry: the
  distance clause of §3(b) runs through HLC VI 2.7(f), which uses legality, and §3(c)–(d) are
  stated through legal families and the guarded space. So they stay at arena generality.
- **§§5–7** are stated for every pair of length categories, every pair of views and every good
  bar. Full stock, wealth and g < G are the collection's compactness and are kept as hypotheses,
  named where they enter. Over ℝ there is no counterpart to generalise to.
- **§1** is stated for every view of every length category.

## Suppliers

These suppliers are on the board or in an open pull request, and each must precede this roadmap in
the merge order.

- **HyperfiniteLengthCategories** (accepted design; merge order 529): §8 (testable types,
  probes, the probes' level), §§9–12 (laws, plots, legality). Design ids 3.8 and 4.9–4.12.
- **HyperfiniteLengthCategoriesPartII** (accepted design; 527): §1 (≼, ≺, ≤ₐ, =ₐ), §2 (scales,
  v(G), moderate, tiny), §6 (R_G, val, res), §8 (legal extrema). Design ids 1.1, 1.2, 2.6 and 3.8.
- **HyperfiniteLengthCategoriesPartIII** (accepted design; 530): §4 (length categories), §9
  (objects, subobjects, dim, D(u, v)). Design ids 2.4 and 3.9.
- **HyperfiniteLengthCategoriesPartIV** (accepted design; 531): §§1–2 (grains, flags, "on s",
  "within"), §3 (cut maps), §4 (+, shift, scale, seg, clip, and cut maps commuting with them), §5
  (layer integrals, the levelwise comparison (f)), §6 (lift), §7 (over), §10(a) (lifts of scaled
  and shifted flags), §12 (charts, fitting), §13 (points; (c) is axiom (B)). Design ids 1.1–1.4,
  2.5–2.7, 3.10, 4.12 and 4.13.
- **HyperfiniteLengthCategoriesPartV** (accepted design; 532): §5 (rewards, penalties), §§7–8
  (two-way and global families; (b) closure under min; (c) coarsening), §10(b) (rewards bounded
  above), §11 (petit; (a)), §12 (rich families; (c) maps sending rich to rich), §13(a)–(d) (token
  racks and mints, stocked, penalty-like, minimisers and attained bounds), §14 (wealth, full
  stock), §16(b)–(c) (rich flags, lifts), §17(a)–(b) (rich chart points). Design ids 2.5,
  2.7–2.8, 2.10, 3.11–3.14, 4.16 and 4.17.
- **HyperfiniteLengthCategoriesPartVI** (accepted design; 533): §1 (arenas, axioms (B), (R)), §2,
  §5(d)–(e), §6(a), (b), (d), (e) (identities, four-point estimate, the CAT(0) inequality with its
  gap clause, sorting), §7(f) (owe dominates d), §9 (the arena of views; projection). Design ids
  1.1, 1.2, 2.5–2.7 and 3.9. Also its addition to CATZeroSpaces Layer 1 (planned id 1.5, for C6)
  and its pair-law cones 0.17–0.20 (for G1).
- **RestrictionToSynchronizedIntervals** (Part I; triaged, design #43245 available; not yet in
  the merge order): §1(c), (d) (common boxes, guarded spaces, the penalty club); §2(b), (c)
  (isomorphisms keep d; automorphisms); §3(a) (weights, E_w, unary); §4(a) (losses); §5(a)–(c)
  (fid, tariffs, best pairs with gap, uniqueness, trace, contraction, order, shift; stable
  updates); §6(a), (c) (box stock, prox); §8(b) (the mass floor); §9(c) (minted flags on a grain);
  §10(a), (c) (rounded projections; box stock of views below G). Also its A1 (for C6) and its G1
  (for G1 here).
- **ExtractionOfGaussianFlags** (open roadmap pull request #9330; merge order 626): 3.10(b)–(d)
  (cells, step flags, picks and rounding with the minimising inequality, fineness bounds,
  commutation with cut maps, meshes); the filed §10 is its 3.10.

Roadmaps on main:

- **CATZeroSpaces**: the home of the addition (C6), a new section at the end of Layer 3. §§3.2
  and 3.4 are comparisons. Two open pull requests change it: #8408 adds 5.3, 6.4 and 6.5, and
  #8409 adds 1.4 and its own 5.3. Neither touches Layer 3's end, and neither states an envelope.
- **OptimalTransport** §10.4 (Moreau–Yosida resolvents and implicit Euler steps): comparison.
- **VariationalAnalysisAndMetricRegularity** §2.4 (its bullet "Envelopes and proximal points"):
  comparison.
- **FirstOrderOptimization** §3.2 (the proximal map on Hilbert spaces, firmly nonexpansive):
  comparison for the contraction clause of §2(a).

Libraries (comparisons named in the addition; each was read where it stands):

- Tau Ceti `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`: the real form of
  item (1), at time step τ and parameter m, for v of finite energy.
- Tau Ceti `TauCeti.GeodesicallyConvex.existsUnique_mem_moreauYosidaResolvent`: existence and
  uniqueness of the resolvent point. It needs complete CAT(0) metric spaces and a lower
  semicontinuous, geodesically convex φ that is finite at one point.
- Tau Ceti `TauCeti.moreauYosida_le`: the real form of the upper bound in item (2), taken at a
  resolvent point.
- Tau Ceti `TauCeti.convex_epigraph_infConv`: the real-vector-space form of item (4) without its
  two extra terms.
- Tau Ceti `TauCeti.moreauYosida_le_moreauYosida_add` and
  `TauCeti.moreauYosida_add_le_of_mem_moreauYosidaResolvent` compare values at two centres only
  for two different time steps (τ < τ₀). This confirms the filed "Why": nothing in Tau Ceti or
  Mathlib gives the one-step change bounds, the Lipschitz radius, the gain or the innovation
  inequality.

**Additions to suppliers.** Each was searched for by mathematical object (report, "Searches").

1. **To CATZeroSpaces, new section at the end of Layer 3, "Envelope of a penalised point, values
   in an ordered field".** As filed, items (1)–(6) with their routes. The whole statement is the
   addition.
   - Setting:
     - K is an ordered field and d a K-valued pseudometric on X;
     - points p_t(x, y) satisfy d(z, p_t)² ≤ (1 − t)d(z, x)² + t·d(z, y)² − t(1 − t)d(x, y)²;
     - L is convex along the p_t; L ≥ 0 only in (3) and (6);
     - every x has a minimiser P x of L + d(·, x)²/2 (hypothesis), and
       D(x) = L(P x) + d(P x, x)²/2.
   - Stated elsewhere only in other generality: real values in all the Tau Ceti lemmas above;
     CATZeroSpaces §3.4 has barycentres only (L = 0, real values); OptimalTransport §10.4 has
     resolvents, energy and slope estimates only.
   - Its item (1) is RSI I's A1(i) at one point and is cited. It uses HLC VI's Layer 1 addition.
   - Triage checked every route of (1)–(6) by hand (report, "Checks").

## Consumers

Filed targets that cite this part by section (C1), with the ids each cites:

| Target | Ids cited |
| --- | --- |
| MinimalCostLiftsPartII (#45557) | §1, §1(a), §1(b), §1(c) |
| SimultaneousVerticalRestrictionPartII (#46287) | §§2, 2(a), 5(a), 6, 6(a), 6(b), 7(b), 7(c)–(d) |
| SimultaneousTranslatedFlagsPartV (#46648) | §§2, 2(a), 2(b), 2(c), 2(d), and the addition (as "the addition to CATZeroSpaces §3.4 in MinimalCostLifts I §2") |
| PointInsertionForFlagsPartVI (#46660) | §2(a), (d) and the addition, as comparisons only |

- None of them asks this part for an addition. Every id they cite exists in the filed text
  (checked).
- §§3–4 and 5(b)–(e) have no outside citer. They are inputs of §7, whose tube SVR II takes (§7(c)–(d)).
- Through SVR II and STF V, the family's end goals are the collection's statements on zeros and
  ranks: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, as the filed "Why" names them.
  The filed "visibility" is in no filed target yet.

## Sources

Both works are in `packages/MinimalCostLifts/sources.toml`. They were fetched through the sources
service from the authors' repository (licence class author-page, Apache-2.0) and certified, under
the keys the sibling packages use. No text is missing, and `needs-references.toml` is not needed.

- **OAI26BSD = M1**, OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q", OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf` at commit 25d68c0.
  - Machine-written, not refereed, and used for comparisons only.
  - Printed pages equal page positions (running heads read on pp. 317–318).
  - Definition 5.13 "Cost of a lift", p. 317 (§6).
  - Proposition 5.14 "Minimization of the cost of a lift", p. 318 (§§2, 4, 6, 7; items (1)–(6)).
  - Definition 5.15 "Penalized displacement at time τ" and Proposition 5.16 "Moreau envelope of
    the displacement", p. 318 (§2).
  - Every filed title and every filed difference matches the text. One example: M1 has the gain
    at the midpoint with constants 1/8 and 1/2, which is §2(b) at t = 1/2.
- **OAI26lib**, the formal library in the same repository (`lean/OAI/NumberTheory/RankCircuits`,
  commit 25d68c0).
  - Machine-written, not refereed, and consulted as text; nothing was built.
  - The manifest key is `Tunnel/Gantry.lean`. The eight other restated files (`Flags/Reads`,
    `Flags/Envelope`, `Backpost/Track`, `Backpost/Tube`, `Backpost/Couples`, `Tunnel/Bar`,
    `Tunnel/Margin`, `Tunnel/Subway`) were read at the same commit.
  - Every filed declaration and line locator matches (report).
- No book or paper beyond these is needed. The routes and the addition are written in full in the
  filing.

## Risks

- **R1. RSI I has no design yet.**
  - §2 rests on RSI I §§3–6 throughout, and §§5–7 on its §§1, 8–10.
  - RSI I is a triaged target whose design job (#43245) is available. Its ids may differ from the
    filed ones, and it is not yet in the merge order.
  - The design cites RSI I's filed ids through its recommended table (C8), and its Conventions
    table absorbs a renumbering. G1 here depends on RSI I's G1 and lapses with it.
- **R2. The addition depends on two unwritten additions.**
  - RSI I's A1 (Layer 3 of CATZeroSpaces) and HLC VI's Layer 1 addition must be applied first.
  - If either is refused, the fallback of C6 keeps §2's filed routes, and the addition is named in
    a Classification line only.
- **R3. The acceptance test.**
  - Arenas, R_g, legality, flags, length categories, views and bars are definitions of HLC I–VI
    and RSI I, and are in neither pinned library. At the pins `Suggested.lean` can state G1 only.
    That needs restated structures for pair-law cones and tariffs.
  - H1 and H2 are recorded as not statable, as the sibling packages record theirs.
  - If G1 lapses, there is no headline statable at the pins. The design then says so in the module
    docstring, and the package must still satisfy the gate's import rule.
- **R4. Conditional statuses.** H1 and H2 are T1 relative to sections that are T2 or outlines
  where they stand: HLC IV 4.13(c) (axiom (B)), HLC V 4.16(b)–(c) and 4.17(a)–(b) (axiom (R) and
  the rich clauses). The design carries these statuses as filed (C5).
- **R5. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library. Triage checked by hand, and found no error (report, "Checks"):
  - all six items of the addition;
  - (movement) and (radius) of §2(c);
  - steps 4–7 of the route of H1;
  - the reduction of §7(b) to H1;
  - the agreement of `optimize` with the filed hypotheses of H1.
- **R6. One symbol for two objects.** D(u, v) and D(X) meet in Layer 4 (C3). A design that keeps
  both unrenamed would make §5(e) and §7 ambiguous.
