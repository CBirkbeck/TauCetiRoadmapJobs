Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartVII
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part VII: the rebased trial on the interval between two synchronised cuts, its nine pages and totality, grid actions, good cuts and ranks after rebasing, the prices of rebasing (bills, nets and the mesh law, the gain law, mesh sales, the upgrade), and the rolling family

Filed as board issue #42333. The filed text (`packages/RestrictionToSynchronizedIntervalsPartVII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general targets G1–G2 below. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartVII.md`) records the searches, the checks of
the filed mathematics against the formal library and the manuscripts, and the citation census.

## Scope

The family has eight parts. Part I is this roadmap's Base; it has a triage file (verdict `design`)
and no README yet. Parts II–VI and VIII are board targets with no triage file:

| Part | Roadmap | Board issue | State | Subject (filed) |
| --- | --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | #42327 | triaged, design | losses, proximal points, minting, stations, portals, renders, the rendering contract, albums |
| II | RestrictionToSynchronizedIntervalsPartII | #42328 | submitted | named sizes, packets, filings, the sound scan (§12), the arrangement stated (§14(b)) |
| III | RestrictionToSynchronizedIntervalsPartIII | #42329 | submitted | rank sums of pencils, readings, stability of a cut, full cuts |
| IV | RestrictionToSynchronizedIntervalsPartIV | #42330 | claimed | slot evaluations, the masks MM, peers (§§7–8), slot meshes (§9), the guard theorem, the probe law |
| V | RestrictionToSynchronizedIntervalsPartV | #42331 | claimed | traces and frames (§§1–5), bindings of a synchronized cut (§§6–10) |
| VI | RestrictionToSynchronizedIntervalsPartVI | #42332 | claimed | rows and shadows, the sky, suffix saturation, spreads, joints, lens bindings, the crop gap |
| VII | this roadmap | #42333 | — | the rebased trial, its pages and totality, good cuts, prices, the rolling family |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | #42334 | available | chutes, the flux request, the headlines (§§19–21) |

**Why `part-ii`.** The target continues the family in its own direction: Parts V and VI build the
bindings of one synchronised cut and their behaviour under every operation of the plates; this part
takes two such cuts L ≤ U and descends the whole printing, with its laws, to U/L. It rests on Parts
II, IV, V and VI and on the family's outside suppliers, and Part VIII consumes it. By the board's
convention for the later parts of a family (as for RestrictionSpacesOfStationsPartIII and
VerticalFluxReductionPartIII), Part I is the Base. Part I is not a mathematical supplier here: the
filing names its rendering contract (Part I §17) in the Scope only, and no statement of this part
takes it as a hypothesis.

**Not a duplicate, no merge.** I compared the target, object by object, with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti (report, "Searches").
- *RestrictionSpacesOfStationsPartIII* (design #42932) states the contracts of rebasing as
  definitions (its §§12–13: Rooted, spans, the rebased sheets, rolling families, soundness, the gain
  law, the mesh law, the upgrade) and proves none of them; its brief names this part as the one
  that proves them. This part proves them. Consumer and supplier, no overlap.
- *RestrictionSpacesOfStationsPartII* (#42933) owns the nine page classes; *RestrictionSpacesOfStationsPartVI*
  (#42956) proves them for plates on a fair boat; *InterpolationAtRetainedPlacesPartIII–IV*
  (#43091, #43089) prove SectionPage, ColdPage and PlusPage for the plain raw plates of their runs.
  This part proves them for the rebased plates z_b, which are not plain. These are other instances
  of the same classes, by other routes. The filing says it uses none of the IARP classes.
- *RestrictionToSynchronizedIntervalsPartV* (#42331) owns traces, frames, descent of maps, stitches,
  anchors, ports, the guards of rebasing and the bindings bind, bind₂, knot, knot₂ with their
  consequences of Sync. This part cites them (C3) and states, beside them, six general rules of
  descent and products that Part V's filing does not state (C4). *Part VI* (#42332) owns rows, shadows, Sky,
  liftBill, spreads and glaze; its filing says "Part VII uses §§1–3, 6 and 10–17". *Part IV*
  (#42330) owns Peer and the MM identities. *Part II* (#42328) owns ray, fluency and SoundScan.
- *RestrictionToSynchronizedIntervalsPartVIII* (#42334) takes §§21(e), 22(b), 24(d) and 25 and
  restates no file of this part.
- No roadmap on main or in an open pull request mentions rebased sheets, rolling families, mesh
  sales, the gain law or any of the thirty `EllipticRank/Rebase` files restated here. Neither pinned
  library has plates, pages, traces or synchronised cuts.

**What this part owns.** Five layers, in the filed order, which the dependencies force (§5 needs
§§1–4; every page of §§6–16 descends along §§1–5; §17 needs §2; §18 needs §§1(d), 5(b); §22 needs
§§19–21; §23(f)–(g) need §5 and §§20–21; §25 needs all):

1. *The rebased system* (§§1–5): sector quotients tab(L, U) and empty quotients; the rebased hot
   objects Y′, Y₂′, Lens′ and their frames; the section relations rx, rf₂, rf and their anchors;
   Sight and Shines; allot, tray′, pour′, cost′; the twenty descended maps and the rebased printing.
2. *The nine pages and totality on U/L* (§§6–16): SectionPage, ColdPage, FlightPage (with the mount
   dimension rule and the ledger), the calibration of the cost, HotPage, TrayPage, EdgePage,
   MaskPage, LensPage, DigitPage, and Total(z_b).
3. *Grids, good cuts and ranks* (§§17–18): grid actions on the rebased sheets, Bounded and GoodCut
   for z_b; the rank bound after rebasing and the three complementary spans.
4. *Prices* (§§19–24): the guard zone; height rules for bills; nets of quotes and the mesh law; the
   gain law; helms and the mesh sale; the upgrade.
5. *The rolling family* (§25): roll(z), its soundness and SoundScan.

**Headlines of this part:** §25 (every rooted z has a sound rolling family with SoundScan, which
Part VIII §19 packages as RebaseDone), the mesh law §21(e), the gain law §22(b), the mesh sale
§23(g), the upgrade §24(d), and the nine pages with totality for z_b (§§6–16).

**Imported by name and section, never restated** (filed ids until each supplier's design maps
them, C1): see Suppliers.

**Not in this part** (as filed): the definitions of the contracts (RestrictionSpacesOfStationsPartIII
§§12–13); traces, frames and bindings (Part V); the rendering contract and its proof (Part I §17
and its R1); RebaseDone and the headlines (Part VIII §§19–21); the manuscripts' module proofs of M2
Theorem 16.13 and M1 Theorem 3.40, which are comparisons only.

### Conventions (binding on the design)

- **C1. Section ids.** Part VIII cites §§21(e), 22(b), 24(d) and 25; no other target cites this
  part by number. Keep the filed numbers readable anyway (Part VIII's design will be written from
  its filing).
  - Recommended: the minor id is the filed number. Layer 1 gives 1.1–1.5, Layer 2 gives 2.6–2.16,
    Layer 3 gives 3.17–3.18, Layer 4 gives 4.19–4.24, and §25, which the filing leaves outside the
    four layers, is Layer 5, 5.25.
  - If a check refuses ids that are not contiguous, use 1.1–1.5, 2.1–2.11, 3.1–3.2, 4.1–4.6, 5.1.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. This is the
    arrangement of the family's other briefs (Part I C1, RSS III G1, HLC VI G1).
  - Cite suppliers by the ids their designs adopt, through their Conventions tables, and recheck
    them when a supplier design renumbers.
- **C2. Locators.**
  - M2 (`OAI26TSF`) and M1 (`OAI26BSD`) are cited by printed number and printed page (Sources).
    The filed "l." lines of `build/main.tex` never appear in the README.
  - The formal library (`OAI26lib`, commit 25d68c0) is cited by file path and declaration name.
    The filed `file:line` ranges are all correct (report) but are not README locators.
  - The library's names differ from the filing's in places: tab is `tablet`/`emptyTablet`, tray′,
    pour′ and cost′ are `basin`, `spill` and `flood`, the descended maps are `etch_*`, the rebased
    plates are `paper`. Name them once, in the Source lines.
- **C3. One name per notion: Part V's vocabulary.** The filing paraphrases Part V's notions in
  other words. The design uses Part V's names (or those its design adopts), never a second set:
  - a "relation r : X ⇀ X′" is a *trace* (Part V §1); "r(D)" is down_r(D);
  - "f descends to f′ along (r, s)" is Sends(r, s, f, f′), and "f respects (r, s)" is
    Preserves(r, s, f) (Part V §2);
  - the descended map "desc(r, s, f; P)" is Part V's etch(r, s, f, P, h) (Part V §2(d));
  - "stitch relations", "anchors" and "the sector projection relation" are stitch, Anchor and
    stone(σ) (Part V §3(d)); "port" is Ported (Part V §4).

  tab(L, U) of §1(a) is the pair (obj(σ), stone(σ)) for the sector σ = (L, U) of HLC VI §14; state
  it that way. pixel(x) of §21(c) is the index in the axis [N² + 1] of Part IV §9 (with step(i) =
  i/N); §21(b) is the separation half of rounding to that axis, Part IV §9(a) its existence half.
  Prefer citing Part IV §9's axis to defining a second one (the library defines its own `Raster`;
  name it in the Source line).
- **C4. Six general rules in a length category.** §§7(a) (radial views under descent), 8(a) (the
  mount dimension rule), 14(a) (kernels within an image), 18(a) (the rank bound by frames), 23(a)
  (unplugging a coordinate of a product) and 23(e) (the kernel of a descended map) hold in every
  length category, for all traces, frames, mounts and products. Part V's filing states none of
  them (report, "Ownership of the general rules"). Its neighbours differ: §23(e) is not Part V
  §2(b), which asks f(L) = K or f(U) ⊓ K ≤ f(L), while §23(e) asks only that s frames Y′ as V/K;
  §14(a) is a relative form of Part V §2(b)'s kernel clause; §18(a) follows from Part V §1(c).
  - The design states each at that generality, in its filed section, as its own clause named by its
    mathematics, with the filed Classification line.
  - If Part V's design (or HLC III's, for §23(a)) states one of them first, cite it there and do not
    prove it twice. Exactly one roadmap proves each; no Needs line of Part V may point here.
  - Module counterparts, for the Classification lines: Mathlib `Submodule.ker_mapQ` (the module
    form of §23(e)), `Submodule.range_mapQ`, `LinearMap.finrank_range_add_finrank_ker` (§18(a)),
    `Module.length_eq_add_of_exact`; abelian counterparts: Tau Ceti `TauCeti.SubquotientPresentation`
    (with `mapInduced`, `MapsTo`) and `CategoryTheory.length_eq_add_of_shortExact`. These are
    comparisons, not inputs: the length-category statements use HLC III's framework, as filed.
- **C5. Corollaries of supplier clauses.** Three filed clauses are one-line consequences of a
  supplier's clause. Keep them under their ids, as corollaries that cite it, not as new theory:
  §13(a) (−f descends to −f′) from Part V §2(a) (0 and differences descend; library `Sends.neg`);
  §19(c) (powMat(p, e) is Full) from RSS II §2 (powMat(p, e) = scalar(p^e)) and RSS III §1(a)
  (scalar(x) Full for x ≠ 0); §19(a) is Part V §5(a) transported to onDouble (RSS II §19(b)).
- **C6. Homonyms and renamings.** The filing reuses letters and words. Fix one meaning each in
  Notation:
  - **B** is res(bar) only. Rename the subobject B of §20(b)–(c) and §23(c), the local families
    A, B of Shines (§3) and the branch family B of booked(B) (§24(a)).
  - **D** is the leak D(·, ·) only. Rename the subobjects D of §§14(a), 18, 19(b) (where both
    meanings occur in one formula).
  - **d** is the moderation scale (d = basic for z_b) only. Rename the roll length d ∈ R of §10,
    the span d of §§18(c), 25(c) and the quote d = ask(j) in §24(c).
  - **c, e, m, q**: the span c (§18(c)) is not a quote c; the span e (§25(c)) is not a Seat e;
    m = quoteMesh (§24(b)–(c)) is not a mode m; a quote sheet q (§§23(g), 24) is not a Seat q nor
    the prime z.q (RSS II's brief already separates the last two).
  - **a, b**: amount(b) and the span b, against the slot's band ends s.a, s.b (field notation keeps
    them apart; say so once).
  - **Wraps(s, t, p)** (§1(b), "Pairing for some k") is not a wrap of length B (RSS II §20). Give
    the predicate another name, and record the library's `Params.Wraps`.
  - **seat(c)** (§21(c), the pixel tuple; library `seatOf`) is not a Seat; **floor(c)** (RSS III
    §9(a)) is not the floor function of §21(b).
  - **row**(s, x, y, A) (Part VI §1) is not Row(n) of Part IV §9; **toll** is Part VI's, not
    RSS III §6(d)'s toll(s, p); **gain**(c, f) (RSS III §12(d)) is not HLC VI §14's gain;
    **guard_b** (§19(e)) is neither Part I's guards and guarded spaces nor Part V §6(d)'s guards;
    **pixel** is not RSS VI's pixels; **net** (a covering quote sheet) is not a topological net;
    **δ = rate(z)** is neither Part I's mass floor δ nor Part I's tariff rate; **cut′(p, x, y)** is
    a printed operation, not a cut L, U or a good cut.
- **C7. Statuses and classification as filed.** T1 and T2 as filed (Final targets). Every theorem
  has a closed term at its Source line (no `sorry`, `axiom` or `native_decide` in the thirty files;
  report). The design keeps the filed Classification paragraph and the filed manuscript paragraph
  (M2 Definitions 16.12, 18.2, 18.9, Theorem 16.13, Proposition 18.3, Theorem 18.10; M1 Definitions
  3.39, 3.81, Theorems 3.40, 3.80), as comparisons with printed pages (C2).
- **C8. The constants are RSS III's interface.** RSS III's brief (its G6) fixes Quota, quoteMesh =
  Slack_590000000, the sheet bound Slack_580000000, the accuracies Slack_600000000 and Ej_12,
  K0 ≥ 10^9, the factors 1/100, 1/10^8, 50, 10^4 and the scales EjS_17, EjS_54, SlackS_600000000,
  and says this part proves the laws with exactly these constants. Do so; the further constants of
  this part (Ej_30 in Near, Part V §6(d); Ej_0 in §24(b); 64 and the eleventh power in §21(c)) are
  stated where they occur. No parametric form is a target.
- **C9. The acceptance test** (Risks R2). `Suggested.lean` states G1 and the elementary cores listed
  in R2; nothing else is statable at the pins.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text. Library locators are files and
declarations of OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory/EllipticRank/Rebase`
(RB). Every filed Source range was matched to its declarations (report). The statements are the
filed ones and are not repeated here. z is plain plates with Rooted(z), b = (L, U) a span,
a = amount(b), z_b the rebased plates.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | sector and empty quotients; Wraps; Y′, Y₂′, Lens′ with ry, ry₂, rl; their frames | definitions; (d) T1 | `RB/Tablet.lean` (`tablet`, `emptyTablet`, `tablet_frames`, `dim_empty`, `Params.Wraps`, `yTab`, `y₂Tab`, `lensTab`, `ry`, `ry₂`, `rl`, `fy`, `fy₂`, `fl`) |
| T2 | §2(a)–(c) | rx, rf₂, rf; anchors and frames at slim x; the ported slices | definitions; (a)–(c) T1 | `RB/Slit.lean` (`rx`, `rf₂`, `rf`, `ax`, `fx`, `af₂`, `ff₂`, `slice`, `ff`) |
| T3 | §3 | Sight, Shines; focus and beam keep glaze(U′) | definitions; statement T1 | `RB/Sight.lean` (`Sight`, `Shines`, `focus`, `beam`) |
| T4 | §4(a)–(d) | allot; tray′, pour′, cost′; Seat, drip and port | definitions; (a)–(d) T1 | `RB/Basin.lean` (`allot`, `allot_seat`, `allot_eq`, `drip_allot`, `basin`, `spill`, `flood`, `pour_port`) |
| T5 | §5(a)–(c) | the twenty descended maps, the rebased printing, respect, descent, the ported pours | definitions; (a)–(c) T1 | `RB/Etch.lean` (`fx_mu`, `etch_vx` … `etch_beam`), `RB/Print.lean` (`printing`, `paper`, `sends_*`, `port`) |
| T6 | §6(a)–(b) | dim V′(x) = a·res x; SectionPage(z_b) | T1 | `RB/Sections.lean` (`dim_slim`, instance `sections`) |
| T7 | §7(a)–(d) | radial views under descent (C4); surjectivity at total width; res′ and vx′ identities; ColdPage(z_b) | T2 | `RB/Frost.lean` (`fan`, `Frames.shade`, `evap`, `band`, `swing`, instance `cold`) |
| T8 | §8(a)–(e) | the mount dimension rule (C4); FlightPage(z_b); freeness, wraps, the ledger, changeY′ | (a), (b) T1; (c)–(e) T2 | `RB/Invoice.lean` (`Mounts.cost`, instance `flight`, `double_free`, `wraps`, `ledger`, `short_free`, `sends_change`, `spills`, `fee`, `invoice`, `change_range`, `tray_diff`) |
| T9 | §9(a)–(d) | oddness of load and fare, unwind; calibration of cost′ under twists; trays at unwind | (a) T1; (b)–(d) T2 | `RB/Calibration.lean` (`mod_load_neg`, `neg_fare`, `safe_unwind`, `positive`, `negative`, `twist_rate`, `loose`, `loose_dim`, `cost_zero`, `basin_dim`) |
| T10 | §10(a)–(e) | roll images and powers under descent; HotPage(z_b) | T2 | `RB/Suffix.lean` (`rollY`, `sends_pow`, `strict_pow`, `pow_down`, `into_roll`, `suffix`), `RB/Ember.lean` (instance `ember`) |
| T11 | §11(a)–(b) | ey₂′ onto with its kernel zone; TrayPage(z_b) | T2 | `RB/Spout.lean` (`scope`, instance `spout`) |
| T12 | §12(a)–(e) | the climb to the sky, the descended air and its mounts, dim edge′, EdgePage(z_b) | T2 | `RB/Tide.lean` (`raise`, `sends_air`, `pour_air`, `coast`, `edge_air`, `edge_all`, instance `tide`) |
| T13 | §13(a)–(e) | negation descends (C5); row′, MM′, shadows′; MaskPage(z_b) | (a) T1; (b)–(e) T2 | `RB/Shade.lean` (`Sends.neg`, `sends_row`, `lay`, `lift_MM`, `clear_shadow`), `RB/Emits.lean` (`muted`, `emits`, instance `masks`) |
| T14 | §14(a)–(d) | kernels within an image (C4); ker lo′, ker hi′, the layer and joint cases; Seat from a fare bound; LensPage(z_b) | (a) T1; (b)–(d) T2 | `RB/Glass.lean` (`Sends.kernel_within`, `lo_ker`, `hi_ker`, `layer_kernel`, `paired`, `hi_safe`, instance `glass`) |
| T15 | §15(a)–(d) | cut′ identities; preimages of roll images; the full read; DigitPage(z_b) | (a) T1; (b)–(d) T2 | `RB/FullRead.lean` (`cut_vy`, `cut_comp`, `down_read`, `suffix_rolls`, `full_read`), `RB/Datum.lean` (instance `digit`) |
| T16 | §16(a)–(b) | \|cost′\| ≤ a·B²; Total(z_b) | T1 | `RB/Total.lean` (`fee_bound`, `total`) |
| T17 | §17(a)–(d) | the grid action g_b; Bounded(z_b, g_b, W, U); restrict′, mass′ and bindings of a middle cut; GoodCut(z_b, g_b, T) | T1 | `RB/Strata.lean` (`grid`, `bounded`, `zone_stripe`, `stripe`, `stripe_dim`, `stripe_mass`, `stripe₂`, `stripe_vy`, `cuts`) |
| T18 | §18(a)–(c) | the rank bound by frames (C4); fluency of z_b ≤ spread; three complementary spans | T1 | `RB/Current.lean` (`Frames.rank_stripe`, `current`, `fill`) |
| T19 | §19(a)–(f) | onDouble of joins (C5); the rebate bound; powMat Full (C5); restrict(U′) flat and its onDouble; the guard zone and its height bound | (a), (c), first claim of (d) T1; rest T2 | `RB/BillBase.lean` (`onDouble_sup`, `vx_rebate`, `Params.full_powMat`, `flat_restrict`, `ev_red`, `guard`, `guard_gen`, `guard_floor`) |
| T20 | §20(a)–(e) | height rules along spelled maps; emitCart; the guard bounded by a bill difference | T1 | `RB/Segment.lean` (`spell_rule`, `segment_rule`, `columns_rule`, `emitCart`, `emitCart_last`, `emitCart_surj`, `guard_cart`) |
| T21 | §21(a)–(e) | a client; separation by floor indices; a net exists; μν ≤ 2·self; the mesh law | (a)–(d) T1; (e) T2 | `RB/Mesh.lean` (`mk`, `client_exists`, `pixel`, `prox_std`, `prox`, `seatOf`, `roster_size`, `net_exists`, `slot_waste`, `MeshParameters.law`) |
| T22 | §22(a)–(b) | a ≤ unit; watered plates have the gain law | T1 | `RB/Gain.lean` (`Span.amount_le`, `Watered.gainLaw`) |
| T23 | §23(a)–(g) | unplug and plugOff (C4); replace and emitCart; helms and their height; paid helms; kernels of descended maps (C4); MM′ below helms; minted spans give MeshSale(z_b, q) | T1 | `RB/Replace.lean` (`unplug`, `plugOff`, `plugSpell`, `off_eq`, `Params.replace_self`, `emitCart_one`, `emitCart_replace`, `helm`, `helm_cart`, `helm_paid`), `RB/Value.lean` (`Sends.porthole`, `value`, `sale`) |
| T24 | §24(a)–(d) | Wants; the buying gap; nets fill wants by peers; Upgrade(z) | T1 | `RB/Upgrade.lean` (`Wants`, `buy_gap`, `Net.fills`, `upgrade`) |
| T25 | §25(a)–(c) | roll(z); soundness; SoundScan | T1 | `RB/Roll.lean` (`roll`, `roll_sound`, `roll_soundScan`) |

### General statements beside the filed ones (principle 3)

- **G1. Separation by floor indices, for every modulus.** For n ∈ ℕ with n > 0, every M ∈ ℕ with
  n² < M, and reals 0 ≤ x, y ≤ n: if ⌊x·n⌋ ≡ ⌊y·n⌋ modulo M, then |x − y| < 1/n.
  - Route (T1): ⌊x·n⌋ ≤ x·n ≤ n² < M, so the residues are the floors (Mathlib `Nat.mod_eq_of_lt`);
    equal floors give |x·n − y·n| < 1 (Mathlib `Int.abs_sub_lt_one_of_floor_eq_floor` with
    `Int.natCast_floor_eq_floor`); divide by n.
  - The filed §21(b) is the instance M = n² + 1 with ≤, and stays as filed; its internal form,
    used in §21(c), is the transfer (HLC I §5). It is a final target beside §21(b).
- **G2. The height rules of §20(a)–(c) for every weight.** RSS I's brief (its G1) has its design
  state the plain grading inequality w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V) for every weight
  w of a length category (HLC III §17), not only for the height of a gauge. §20(a) is that
  inequality transported along a spelling (VerticalFluxReduction §3), and the filed routes of
  §20(b) and (c) use only (a) and lattice identities (checked; report).
  - So the design states §20(a)–(c) for every such weight w of the cold category, with height the
    instance. Status T1, routes as filed with w for height.
  - The filed clauses stay as filed, and §20(d)–(e) and §23(c) keep using the height.
  - If RSS I's design does not adopt its G1, G2 lapses and the filed forms stand alone.

No other filed statement is a special case of a more general one that the sources support:
- §§1–18 and 25 are about the interval between two synchronised cuts of rooted plates; the general
  descent rules they rest on are already stated for every trace and length category (C4). Neither
  M1 Theorem 3.40 nor M2 Theorem 16.13 goes further than one interval between a natural pair of cuts.
- §§21–24 carry RSS III's constants, which are the interface (C8).

## Suppliers

All are on the board and must precede this roadmap in the merge order. None of the family or its
suppliers is in `merge-order/ORDER.txt` yet.

- **RestrictionToSynchronizedIntervals** (Part I, the Base; triaged #42327): named in the Scope only
  (§17). Not a mathematical supplier.
- **RestrictionToSynchronizedIntervalsPartII** (#42328): §12(a)–(b) (ray, fluency, SoundScan).
- **RestrictionToSynchronizedIntervalsPartIV** (#42330): §7(b) (height(MM(s, x, y, 0))), §7(d)
  (moves ≈ 0), §8(b)–(c) (peers and MM under peers); §9 (the axis, C3).
- **RestrictionToSynchronizedIntervalsPartV** (#42331): §1(a)–(c) (traces, frames, down_r and its
  dimensions), §2(a)–(d) (Sends, Preserves, etch and the rules), §3(a)–(d) (restriction, couples,
  many targets, stitches, anchors, stone), §4(a)–(b) (ports, rolls, wraps), §5(a)–(b) (joins of
  reductions, cold balance), §6(c)–(d) (Slim and the guards), §7 (opening, Definition, (a)–(b)),
  §8(f), §9 (opening, Definition, (a)–(e)), §10(c)–(d).
- **RestrictionToSynchronizedIntervalsPartVI** (#42332): §1(a)–(d) (toll, row, row₂, the row
  identities), §2 (shadows), §3 (wind₂), §6(c), §10(d), §11 (Sky, liftBill, (a)–(d)), §12(b), §13(b)
  (spreads, Sync(⊥)), §14(b)–(d), §15(a), (e) (glaze), §16(b), (d) (the power cost), §17(b).
- **RestrictionSpacesOfStations** (design #42910): §§9–10 (free bars), §17(a)–(b), §19(a)–(c)
  (heights; the plain form of §19(b), its G1, for G2).
- **RestrictionSpacesOfStationsPartII** (design #42933): §1(b)–(c) (widths, floorWide, ledge, bar),
  §2 (powMat, fare, load), §4(c), §7 (the printing), §10 (OkLocal, Coherent), §12 (Seat, unwind,
  Mounts, TrayPage, EdgePage), §13 (booked, MM, PricePage), §16(a) (the nine classes, Pages,
  trials), §19(a)–(c) (onDouble, onMiddle, air, AirPage), §20 (drips, wraps; (b)).
- **RestrictionSpacesOfStationsPartIII** (design #42932): §1(a), §4, §5, §6(e)–(f), §7 (grid
  actions), §8 (emitCols), §9 (quotes, clients, carts, costCart, sheets, nets; (c), (e)), §10
  (restrict, mass, Sync, RadixSync), §11 (GoodCut, Total, Bounded, limit, MeshSale), §12 (mesh
  parameters, Rooted with (b)(2), (3), (8), watered, spans, gain, pays, mints, the rebased sheets
  (e)), §13(a)–(e) (rolling families, trial, soundness, the three laws).
- **HyperfiniteLengthCategories** (design #42849): §5 (transfer), §§9–12 (legality).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §§1–2, 6, 7(d), 12, 14(d)–(e).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§4–15 (length categories, zones, the leak
  D, maps, ker, range, rank–nullity, quotients, Π; §7 modularity, §8 the leak's monotonicity), §17
  (weights, for G2).
- **HyperfiniteLengthCategoriesPartVI** (design #42895): §14 (sectors).
- **VerticalFluxReduction** (design #43217): §3 (spellings of maps).

Libraries:
- Mathlib `Nat.mod_eq_of_lt`, `Int.abs_sub_lt_one_of_floor_eq_floor`, `Int.natCast_floor_eq_floor`
  (G1).
- Comparisons only (C4): Mathlib `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`,
  `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`; Tau Ceti
  `TauCeti.SubquotientPresentation` (`mapInduced`, `MapsTo`), `CategoryTheory.length_eq_add_of_shortExact`,
  `CategoryTheory.isIso_of_mono_of_length_eq`.

**Additions to suppliers.** The filing asks none, and none is needed. The six general rules of C4
were searched for in Part V's filing, in RSS II §§12, 20, HLC III's brief, Mathlib and Tau Ceti
(report): Part V states their neighbours, not them, and the libraries state only module or abelian
counterparts. They stay here (C4).

## Consumers

| Target | Ids cited |
| --- | --- |
| RestrictionToSynchronizedIntervalsPartVIII (#42334) | §21(e) (its §10, the mesh law), §22(b) (its §12, the gain law), §24(d) (its §18, the upgrade), §25 (its §19, RebaseDone: "sound and with SoundScan by the two theorems there", i.e. §25(b)–(c)) |

In prose only, no ids: RestrictionSpacesOfStationsPartIII §§12–13 (contracts proved here);
RestrictionSpacesOfStationsPartII and Part VI, InterpolationAtRetainedPlacesPartIII–IV (other
instances of the page classes); RestrictionToSynchronizedIntervals Part I (lists this part as naming
§17 in its Scope) and Part VI ("Part VII uses §§1–3, 6 and 10–17"). None asks this part for an
addition. Every id Part VIII cites exists in the filed text (checked). Through Part VIII the family's
end goals are the collection's statements on zeros and ranks (ZerosOfEllipticLFunctions and
RankAndOrderOfVanishing, open pull requests) and on Ш (TateShafarevichFiniteness, on main), as the
filed "Why it matters" names them.

## Sources

All three are in `packages/RestrictionToSynchronizedIntervalsPartVII/sources.toml`, fetched
through the sources service from the authors' repository (licence class author-page, Apache-2.0)
and certified, under the keys the family's other manifests use. No text is missing, and
`needs-references.toml` is not needed.

- **OAI26TSF = M2**, OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields", OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf` at commit 25d68c0.
  Machine-written, not refereed; comparisons only. Printed pages equal page positions (running heads
  read). Definition 16.12 "Natural pair of cuts" and Theorem 16.13 "Slicing", p. 443; Definition
  18.2 "Normalized degree increment" and Proposition 18.3 "Choice of the intervals", p. 477;
  Definition 18.9 "Enclosing mesh slot", p. 489; Theorem 18.10 "Passage to real parameters", p. 490.
- **OAI26BSD = M1**, OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q", same edition, repository and licence. Definition 3.39 "Natural pair of cuts" and Theorem 3.40
  "Slicing with the dyadic estimate", p. 56 (the rank rule on the interval by block elimination in
  its proof, p. 57); Theorem 3.80 "Final restriction theorem", p. 102 (the restriction of a
  predicate to an interval in its proof, p. 103); Definition 3.81 "Station and digit quotients",
  p. 104. Every filed title and every filed comparison agrees with the text (report).
- **OAI26lib**, the formal library in the same repository (`lean/OAI/NumberTheory`, commit
  25d68c0), keyed by `EllipticRank/Rebase/Roll.lean`; the 29 other restated files and the supplier
  files `Rebase/{Contract, Sync, Offer, Result}` were read at the same commit. Consulted as text;
  nothing was built.
- No book or paper beyond these is needed: the routes are written in full in the filing.

## Risks

- **R1. Sequencing and names.** Every supplier is a design or target with no README yet. Parts IV,
  V and VI are claimed and untriaged; their ids and names may change. The Conventions table (C1)
  absorbs renumbering, and C3 binds the names to Part V's whatever they become. The design waits
  for Parts V and VI in particular: nearly every route cites them.
- **R2. The acceptance test.** Plates, pages, traces, length categories, R_G and legality are
  definitions of HLC I–III, VI, RSS I–III and Parts II–VI, and are in neither pinned library. At the
  pins `Suggested.lean` can state:
  - G1;
  - the core of §16(a): for a linearly ordered field K and a, μ, B, T ∈ K with 0 ≤ a, 0 ≤ μ,
    2μ ≤ B and 0 ≤ T ≤ 2B·a·μ, |T − (3/4)·(2B·a·μ)| ≤ a·B²;
  - the core of §21(d): for reals t, ν ≥ 0 and 0 < ℓ ≤ log 2, (t·ℓ)·ν ≤ 2·(t·ν·log(2/ℓ));
  - the core of §21(c)'s count: 2·(N² + 1)⁵ ≤ N¹¹ for natural N ≥ 64;
  - the core of §24(b): for reals with m > 0, |u − x| ≤ 1/m, |v − (y + 8/m)| ≤ 1/m,
    x + α + γ − y ≤ 1/m and 0 ≤ ε ≤ 1/m, u + α + γ + ε ≤ v.

  Everything else is recorded as not statable until the suppliers exist, as the sibling parts
  record theirs. No `set_option`, no sorry'd data.
- **R3. Size.** Twenty-five sections and thirty library files; §5 lists twenty descended maps, and
  the nine pages have 98 clauses, each with its own route line (§§6(b), 7(d), 10(e), 11(b), 13(e),
  14(d), 15(d)). The design may split a section into several `k.n` inside its layer, keeping the
  filed number findable (C1), and may state the clause-by-clause routes of the pages as a table.
- **R4. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text. Triage checked by hand the routes of §§1(d), 2(a), 6(a), 8(a), 16(a),
  17(b)–(d), 18(a), 18(c), 20(b)–(c), 21(b)–(d), 22(b) and 24(b), every Source range against its
  declarations, and every manuscript locator (report, "Checks"). It found no error. The design
  rechecks what it rewrites.
- **R5. Ownership of the general rules** (C4). Part V precedes this part, so it can never cite
  this part (a cycle). If Part V's routes need one of the six rules, Part V's design states it and
  this part cites it there; otherwise they stay here. This brief lists the six so that Part V's
  author can see them.
- **R6. Homonyms** (C6). The filing reuses B, D, d, c, e, m, q and several words with meanings
  fixed elsewhere in the family; a README that keeps them unrenamed would state false formulas
  (§19(b) uses D in both senses).
- **R7. The family's headlines stay conditional on Part I §17** (Part I's R1: the proof of the
  rendering contract is owned by no target). This part is unaffected: its statements are
  unconditional and closed in the library.
- No foundation far above the library is needed. Every route uses the named supplier sections,
  modular-lattice algebra, rank–nullity in length categories and elementary real inequalities.
