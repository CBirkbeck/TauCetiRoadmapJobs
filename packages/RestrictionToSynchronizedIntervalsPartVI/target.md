Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartVI
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part VI: branch, vertical and local actions keep the slot bindings; suffix saturation of free bars, spreads, joints, lens bindings and power costs

Filed as board issue #42332. The design reads the whole filed text in
`packages/RestrictionToSynchronizedIntervalsPartVI/filed.md`. This brief records the verdict and
binds the design to the conventions C1–C8 and the general statements G1–G2 below. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartVI.md`) records the searches and the checks.

The most important items:
- **C1.** Part VII (#42333) cites this part by its filed numbers, 19 ids in all (Consumers). Keep
  every section number and clause letter readable: the minor id is the filed number.
- **G1 (C3).** The Lean fixes one air by choice (`air := (Rooted.has_air).choose`). Every clause
  of §§1–11 that names fly₂ uses only AirPage of that air. So the design states those clauses for
  **every air a of z with AirPage(a)**. The filed forms are the instance at the chosen air. The
  gate refuses `.choose` in a definition, and the general form costs nothing. Part VII uses the
  air that Rooted provides, an instance, so its citations stay valid.
- **G2.** §4(a) (a finite commutative ring in which 2 is a unit: every element is a sum of two
  units) is the finite case of a classical statement. In a commutative ring with finitely many
  maximal ideals, none with residue field of two elements, every element is a sum of two units.
  It is a final target beside the filed one, and it can be stated at the pins.
- **C6.** The filing reuses several letters and words for two objects each (depth and degree of
  the tree against depth of a roll; D as leakage and as a subobject; p as a prime and as a family
  of endomorphisms; k as a kit and as the station field; spread, shadow and table against other
  parts). The design gives each its own name.
- **R1.** Everything rests on board designs not yet written: HyperfiniteLengthCategories I–III,
  RestrictionSpacesOfStations I–III, PressureLawsAndTaggedPacketsPartIII and Parts I, III, IV and V
  of this family. Parts IV and V have no triage yet. At the pins `Suggested.lean` can state only
  G2 and the standard forms of C8.

| Part | Roadmap | State on the board | Relation to this part |
| --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | triaged (design), on board main | supplier (§11(b)) |
| II | RestrictionToSynchronizedIntervalsPartII | triage on board PR #43234 (part-ii) | none |
| III | RestrictionToSynchronizedIntervalsPartIII | triage on board PR #43235 (part-ii) | supplier (§2, §2(d)) |
| IV | RestrictionToSynchronizedIntervalsPartIV | target #42330, claimed | supplier (§7(a)) |
| V | RestrictionToSynchronizedIntervalsPartV | target #42331, claimed | supplier (§§4(c), 6–10) |
| VI | this roadmap | target #42332 | |
| VII | RestrictionToSynchronizedIntervalsPartVII | target #42333, available | consumer |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | target #42334, available | consumer through Part VII |

## Scope

**Why `part-ii`.**
- The target is Part VI of the eight-part family whose Part I, RestrictionToSynchronizedIntervals,
  was triaged `design`. It continues the family in the same direction.
- Part V builds the bindings of a synchronized cut. This part proves that they are kept by the
  actions the later parts apply, and computes the lengths the later parts need. Part VII uses
  both.
- The family's other triages take Part I as the Base of every later part (Parts II and III), as
  do RestrictionSpacesOfStations, HyperfiniteLengthCategories and InterpolationAtRetainedPlaces.
- The filed name fits and is used nowhere: not on main, not in an open roadmap pull request,
  not on the board.

**No merge, not a duplicate.** I compared the target, object by object and file by file, with
every open target and design on the board, with main, with the open roadmap pull requests and
with the pinned Mathlib and Tau Ceti (report, "Searches").
- *Library files.* The 21 files this part restates are named by no other filing on the board:
  - 18 files under `EllipticRank/Rebase` (Toll to CropGap);
  - `RankCircuits/SQ/Units`, `RankCircuits/Rectangle/Fly` and `RankCircuits/HX/BarSaturation`.

  The other parts restate disjoint files. Part IV has `Dense`, `Rebase/{MM, Peer}` and
  ScaleOracle. Part V has 23 other `Rebase` files and `VF/{Spiral, ArcSlot}`. Part VII has thirty
  other `Rebase` files, among them `Suffix.lean`, which is not §12's suffix saturation: Part VII cites
  §12(b) here. Part VIII has `Desk`, `Arrow`, `Shuttle` and `Production`.
  - HyperfiniteLengthCategoriesPartIII's brief leaves `BarSaturation` to this part by name.
  - RestrictionSpacesOfStations restates `RC/HX/{Roll, RollOps, Bar, BarDepth, BarExact}`.
  - RestrictionSpacesOfStationsPartII–III restate the pages and the flight and gap calculus
    (`Rectangle/{FlightPage, HotPage, Gap, …}`). They do not restate `Rectangle/Fly`, whose
    composition laws §10 states.
- *Objects.* No roadmap, filing or library states any of these: a toll or row of a branch
  relation; a shadow; the double-bar winding map; peeling of branch families; winding down; a
  counting map; an interpolation tree with its tree bound; a cleared action; the sky; suffix
  saturation of free bars; a spread between cuts; a joint image; a lens binding; the power cost;
  the crop gap.
- *Neighbours, not overlaps.*
  - EllipticCurveTorsorPointsPartII (#42644) rounds in number fields with an adelic cost
    (`A/Round.lean`). §4(b) here lifts residue classes modulo N with a house bound from a kit
    (RestrictionSpacesOfStations §4). These are different statements.
  - LocalDifferentsThroughEmbeddings (#42586, #42587) and EllipticCurveTorsorPoints (#42643) cite
    the same integral weak approximation (PressureLawsAndTaggedPacketsPartIII §6(c)) as §9(c).
  - "Sum of two units" appears on main only inside a route (HodgeTateLatticesAndLubinTateLogarithms,
    for one ring). No roadmap and neither library states the general fact (G2).

**What this part owns.** The two filed layers. Each is named by its mathematics.
1. *Branch, vertical and local actions keep the slot bindings* (filed §§1–11):
   - tolls and rows of a branch relation, and stability of the double-bar slot binding K₂(U) under
     a cheap branch action that flies canonically (§1);
   - shadows of masks and their push along tracks (§2);
   - the winding map wind₂ and its vanishing at a G-moderate multiple of n (§3);
   - units and lifts modulo N in a number field (§4), and peeling of a branch family into
     p-adic digits (§5);
   - winding down, and stability of K₂(U) under integral branch families and vertical matrices
     (§6);
   - counting maps (§7);
   - interpolation trees and the tree bound (§8);
   - cleared actions, approximation at p, and stability of K₂(U) under every local family
     integral at p (§9);
   - the composition laws of flights on hot slots (§10);
   - the sky, and local covariance of the single-bar slot bindings under every permitted flight
     (§11).
2. *Lengths: saturation, spreads, joints, lenses and power costs* (filed §§12–17):
   - suffix saturation and tiling for maps between free bars (§12);
   - spreads between two synchronized cuts and the exactness criterion (§13);
   - the joint image of a binding under a lens pairing (§14);
   - lens layers, the layer gap, slopes, and the exact length of the lens binding (§15);
   - the tilt, and the power cost D(K_m(U), range powY) = mass(U)·res(fare(p, e)·ν_s) (§16);
   - the crop gap and the wind gap (§17).

§18 compares with the manuscripts. It is the README's comparison section, not a target.

**Order.** Layer 2 comes after Layer 1 because §16(b)–(d) use §§10(c)–(d) and 11(d), and §17(b)
uses §3. Inside Layer 1:
- §6 needs §§1, 3 and 5;
- §7 needs §§3 and 6;
- §9 needs §§3 and 6–8;
- §11 needs §§3, 6, 9 and 10.

Inside Layer 2, §14 needs §12, and §15 needs §§13–14.

**Headlines of this part** (none is a headline of the family):
- the stability of K₂(U) under every local family integral at p (§9(d));
- local covariance (§11(d));
- the lens binding's exact length (§15(e));
- the power cost (§16(d));
- the wind gap (§17(b)).

Part VII takes all five.

**Imported by name and section, never restated** (filed ids; once a supplier is designed, use
its README id, C5). The vocabulary is that of Part V's preamble, as filed.
- HyperfiniteLengthCategories (HLC) I §5. HLC II §§1, 2, 6, 7(d), 8(e), 12, 13(e), 14.
  HLC III §§6–9, 12–14.
- RestrictionSpacesOfStations (RSS) §§1, 4, 5, 7–11, 17–18.
- RSS II §§1, 2, 4, 6, 7, the pages §§8–15 by clause number, §§19, 20.
- RSS III §§2–4, 6, 10, 12.
- PressureLawsAndTaggedPacketsPartIII §6(c), its second sentence.
- This family: Part I §11(b); Part III §2 with §2(d); Part IV §7(a); Part V §§4(c), 6, 7, 8(f),
  9, 10.

**Not in this part** (as filed):
- the three headlines of the family and the rendering contract (Part I §17), which is named in
  the family's Scope only;
- the rebased trial and everything after it (Parts VII–VIII);
- every page of the plates and Rooted(z): they are hypotheses wherever they occur, named in each
  statement;
- the degree increments of cuts on a common interval (M2 §18, M1 §3.7), which §18 only compares.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 =
    1.1–1.11, Layer 2 = 2.12–2.17.
  - If a check refuses ids that are not contiguous, use 2.1–2.6 for Layer 2.
  - Either way, Conventions carries a table from every filed `§k(x)` to its README id, together
    with the clauses that G1–G2 add.
  - Clause letters stay. So do the page clause numbers of RestrictionSpacesOfStationsPartII,
    written as filed, for example "HotPage (19)".
  - Part VII cites these ids (I read each in its filing; each exists in the filed text):
    §§1, 1(c), 1(d), 2, 6, 10, 10(d), 11, 11(d), 12(b), 13, 13(b), 14, 14(c), 15, 15(e), 16,
    16(b), 16(d), 17(b).
- **C2. Locators.**
  - The manuscripts are cited by printed number and printed page (Sources), never by
    `build/main.tex` line. The filed "l." numbers do not appear in the README.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The
    filed `file:line` ranges are correct (report) but are not README locators.
- **C3. The air is a parameter (G1).**
  - Do not define "the chosen air". The Lean's `air` is a `.choose`, which the gate refuses in a
    definition.
  - Each statement that names fly₂ takes an air a of z with AirPage(a) as a hypothesis:
    - row₂ (§1(b)) and §1(d);
    - §3(b)–(d), wind₂ and its use of the air;
    - §6(c) (branch₂);
    - §7 (count₂);
    - §9 (cleared);
    - §11 (the sky Sky_a and §11(a)–(d)).
  - Rooted(z)(2) (RSS III §12(b)) supplies one such air. That instance is the filed form.
- **C4. Direction inside the family.**
  - This part cites Parts I, III, IV and V only.
  - Parts VII and VIII are consumers. Nothing here may cite them, not even in prose on a Needs
    line.
  - §18 compares with the manuscripts only.
- **C5. Supplier ids.**
  - Every supplier is a board design or target not yet written. Each family brief keeps the
    filed number as the minor id: HLC I–III, RSS I–III, PL III (§6 → 3.6), Part I (§11 → 4.11)
    and Part III (§2 → 1.2).
  - Write `Supplier L.k(x)` once the supplier's README exists. Until then, write the filed `§k(x)`
    with the roadmap's name.
  - Parts IV and V have no triage yet. Recheck their ids when their briefs land.
- **C6. One name per object.** The Conventions table fixes each meaning. The clashes are:
  - *Inside this part.*
    - depth = SlackN_4 and degree = SlackN_3 (§8(d)) against depth_X(t) of a roll (RSS §9, used in
      §12). Rename the tree's (for example treeDepth, fanOut).
    - p : ℕˢ → End(Y) in §6(b) against the prime p. Rename the family.
    - D as the leakage against D as a subobject (§13(b)–(d): spread_b(D); §14(a)). Rename the
      subobject.
    - k as a kit of K (§4(b)–(c)) against the station field k (RSS §5) and the k of Pairing.
      Rename the kit.
    - b as a span (standing data) against b as a local family (§9(a)–(b)) and the band s.b.
    - M as the menu against M = cleared(m) (§9(b) route); A as a branch family against
      A = cleared(b) (§9(b)) and A = B/2 (§3(c)).
    - B = res(bar) (standing data) against the free bar length B ∈ R_G of §§12, 13(a), 14(a),
      16(a), 17(a). Those sections are stated for every B.
    - l, r ∈ ℕ (§8) against the slots l, r of SplitCell (§13(c)) and the scale r (RSS §7); w the
      weight (§8(c)) against the lane wire w.
    - The toll of §1(a) against toll(s, p) of RSS III §6(d). The filing says so; give them two
      names.
  - *Against other parts and suppliers.*
    - spread_b (§13) against the spread of Part III §16 (marquees) and of Part IV (radix
      synchronization of the spread).
    - shadow (§2) against Part VIII's shadow(a).
    - table (§8(a)) against table(A) of InterpolationAtRetainedPlacesPartIII §1(b), which Part III
      uses.
    - row (§1) against the rows of Part III §5(b) and rowHt (RSS §1).
    - "lens layers" (§15) against the roadmap's Layers.
  - *house.* RestrictionSpacesOfStations' brief (its C6) renames its house = log⁺ max_σ |σx|
    (for example logHouse), because Mathlib's `NumberField.house` is the maximum itself. §§4–5
    here use RSS's name.
- **C7. Statuses and classifications as filed.**
  - Every statement of §§1–17 is T1. Structures and predicates are definitions.
  - Keep the filed Classification lines:
    - §4: elementary, inline, now with G2;
    - §8: interpolation along a binary tree of affine pencils, and a maximum principle on a
      graded tree; both elementary, inline;
    - §9(c): the integral form of weak approximation, cited at PL III §6(c);
    - §12: the classical half for modules of type (B^k) over a truncated discrete valuation ring.
      See C8, item 7.
  - The routes write out every inequality they use, as filed. Triage checked some of them by hand
    (report).
- **C8. The acceptance test.** No headline of this part is statable at the pins: R_G, length
  categories, plates and pages are board definitions. `Suggested.lean` states G2 and the
  standard forms below. Each is a check of a filed statement at the standard level, over Mathlib
  alone. None is a separate target, and none uses `set_option`.
  1. §4(a) as filed: `[CommRing R] [Finite R]`, `IsUnit (2 : R)` ⊢ every a is u + v with
     u, v : Rˣ.
  2. G2 (below), with `[Finite (MaximalSpectrum R)]`.
  3. §4(b) without a kit. Take K a number field, (b_τ) a ℤ-basis of 𝓞 K, N ≥ 1 and a ∈ 𝓞 K. Some
     c ∈ 𝓞 K has c − a ∈ N·𝓞 K and ‖σ c‖ ≤ N·Σ_τ ‖σ b_τ‖ for every σ : K →+* ℂ.
  4. §8(a), interpolation trees, for an additive commutative group X with a predicate closed under
     x − y and x + k·y.
  5. §8(c) on a finite type over a linearly ordered field K. Hypotheses: N ∈ ℕ, w, f : ι → K with
     0 < w, w + 1 < N, and for each i either f(i) ≤ 0 or some c : Fin N → ι raises w by 1 with
     (N − 1)·f(i) ≤ Σ_t f(c t). Then f ≤ 0. The route is the filed one: take i maximising w·f.
  6. §6(a) and §13(a) for submodules of a finite-dimensional vector space, with
     D(U, V) = finrank U − finrank(U ⊓ V).
  7. Optional: §12(a) for modules of type (B^k) over a discrete valuation ring R. If X, Y are
     free of rank k over R/π^B, c ≤ B and π^c·Y ≤ range f, then ker f ≤ π^(B−c)·X.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and
status (C7). The filed text states them; they are not repeated here. The locator `filed §k(x)` is
the section and clause of the filed text. Library locators are files and declarations of OAI26lib
at commit 25d68c0, under `lean/OAI/NumberTheory` (ER = EllipticRank, RC = RankCircuits). Every
filed Source range was matched to its declarations, and none of the 21 files contains `sorry` or
an axiom (report).

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | tolls, their kernel and image, codimension of a kernel; rows and double-bar rows (C3); the row identity under Sync; reduction of row kernels and stability of K₂(U) under a cheap branch action flying canonically | T1 | `ER/Rebase/Toll.lean` (`codim_ker`, `toll`, `toll_ker`, `toll_image`, `row`, `row_ker`, `row₂`, `Sync.row`, `Sync.row_sync`, `Sync.fly₂_branch`; `air`, `breeze` replaced by C3) |
| T2 | §2 | shadows; MM pushed along tracks; shadows pushed by ver₂ | T1 | `ER/Rebase/Shadow.lean` (`shadow`, `MM_push`, `shadow_push`) |
| T3 | §3(a)–(d) | wind₂; flights cleared by the separation bill; air on vertical matrices; wind₂(0) = id, additivity, vanishing at e + e when bar² ≤ fare, and at a G-moderate multiple of n | T1 | `ER/Rebase/Wind.lean` (`wind₂`, `flies_cleared`, `air_vertical`, `air_power`, `wind₂_zero`, `wind₂_add`, `wind₂_deep`, `exists_stop`) |
| T4 | §4(a)–(c) | sums of two units in a finite ring with 2 a unit (and G2); O_K/N finite, lifts with bounded house, congruence as divisibility; the digit split x = a + pⁿ(p^d b) | T1 | `RC/SQ/Units.lean` (`two_units`, `Trunc`, `finite_trunc`, `trunc_lift`, `Agrees`, `agrees_quo`), `ER/Rebase/SplitKit.lean` (`trunc_entry`) |
| T5 | §5(a)–(b) | fieldCost, peelCost, liftPow, Peels; a peeling step and an internal peeling chain; cheapness from the peel cost | T1 | `ER/Rebase/SplitKit.lean` (`fieldCost`, `peelCost`, `liftPow`, `ok_liftPow`, `Peels`, `peel_step`, `peel_chain`, `cheap_peel`) |
| T6 | §6(a)–(c) | leak padding; winding down; branch₂ and ver₂ keep K₂(U) | T1 | `ER/Rebase/Global.lean` (`leak_pad`, `winddown`, `branch₂`, `Sync.branch₂`, `Sync.ver₂`) |
| T7 | §7(a)–(b) | masks and natMat fly; count₂: count₂(1) = id, additive, keeps every subobject; injectivity of count₂(i) and of differences | T1 | `ER/Rebase/Count.lean` (`flies_mask`, `count₂`, `flies_nat`, `count₂_one`, `count₂_add`, `count₂_stable`, `count₂_inj`, `count₂_sub_inj`) |
| T8 | §8(a)–(d) | interpolation trees on Card(l, r) and their internal form on Leaf(l, r), with OKs; the tree bound; the tree at the collection's slack numbers (C6 renames) | T1 | `ER/Rebase/Arbor.lean` (`Card`, `table`, `grow`, `Leaf`, `level`, `size_leaf`, `OKs`, `OKs.okLocal`, `Params.grow`), `ER/Rebase/TreeZero.lean` (`tree_zero`, `depth`, `degree`, `Nodes`, `Fork`, `degree_pos`, `room`, `modest`, `small`, `level_bounds`, `Arbor.zero`) |
| T9 | §9(a)–(d) | cleared actions and their line rule; stability under integral branch families and OKs local families; integral approximation at p; stability under every OkLocal family | T1 | `ER/Rebase/Worlds.lean` (`cleared`, `cleared_line`, `Sync.cleared_branch`, `Sync.cleared_worlds`), `ER/Rebase/Approx.lean` (`approximate_digit`, `Params.approximate`, `Sync.cleared`) |
| T10 | §10(a)–(d) | changeY, fly, brY, verY and powY: identities, composition, additivity, oddness, commuting with radY and resY; verY bijective at twists, Sub at twists, range and dimension of powY | T1 | `RC/Rectangle/Fly.lean` (`changeY_self` … `dim_powY`, 29 declarations) |
| T11 | §11(a)–(d) | liftBill and its seat; the sky; climbing; flights carry slot bindings; twists carry them exactly; local covariance | T1 | `ER/Rebase/Sky.lean` (`liftBill`, `seat_liftBill`, `Sky`, `sky_cleared`, `sky_pow`, `sky_res`, `climb`, `Sync.fly_sky`, `Sync.twist_pow`, `Sync.fly`) |
| T12 | §12(a)–(b) | the suffix index formula; kernels in suffixes; preimages; tiling; saturation | T1 | `RC/HX/BarSaturation.lean` (`suffix_index`, `ker_suffix`, `proj_rollIm`, `preimage_suffix`, `saturation`, `saturated_preimage`, `tiling`) |
| T13 | §13(a)–(d) | the spread inequality and its roll form; the empty cut; spreads, superadditivity over a split cell; the exactness criterion | T1 | `ER/Rebase/Spread.lean` (`spread_anti`, `spread_roll`, `restrict_bot`, `mass_bottom`, `empty_sync`, `Span.spread`, `amount_nonneg`, `split_spread`, `Sync.exact_if_spread`) |
| T14 | §14(a)–(d) | projected free bars and saturation inside a free bar; Pairing gives equal ratios and the half-bar kernel; freeness of arc images; the joint image | T1 | `ER/Rebase/Joint.lean` (`free_projected`, `sub_saturation`, `Pairing.ratioBands`, `Pairing.bands`, `half_joint`, `Sync.arc_free`, `Sync.joint`) |
| T15 | §15(a)–(e) | restriction of lens kernels and the leak identity; the layer gap; slopes on an interval; the two lower bounds of the angle; hi(K_t) = glaze and dim glaze | T1 | `ER/Rebase/Layer.lean` (`res_lo_ker`, `Sync.res_lo`, `Sync.layer`, `Sync.free_layer`, `Span.angle`, `Span.layer_gap`), `ER/Rebase/Slope.lean` (`slope_interval`, `Span.low_slope`), `ER/Rebase/Glaze.lean` (`Span.angle_bound`, `glaze`, `glaze_mono`, `Sync.hi`, `Sync.dim_glaze`) |
| T16 | §16(a)–(d) | the tilt; half-bar inclusions for powY and changeY; the ratio bound; the power cost | T1 | `ER/Rebase/Ratio.lean` (`tilt`, `pow_half`, `res_pow`, `change_half`, `Span.ratio_bound`, `Sync.pow_cost`) |
| T17 | §17(a)–(b) | the crop gap; the wind gap | T1 | `ER/Rebase/CropGap.lean` (`crop_gap`, `Span.wind_gap`) |

### General statements beside the filed ones (principle 3)

- **G1. Every air with AirPage.** Let z be plain plates with Rooted(z) and a an air of z with
  AirPage(a) (RSS II §19(c)). Then every clause of §§1(b), 1(d), 3(b)–(d), 6(c), 7, 9 and 11
  holds with fly₂ the family of a.
  - *Route.* The filed routes use the chosen air only through `breeze`, that is AirPage(air z).
    Replace it by the hypothesis.
  - *Instance.* The filed statements are the case a = the air that Rooted(z)(2) provides.
  - *Use.* Part VII takes the air that Rooted provides on z and descends its maps to the rebased
    plates (its §§12(b), 13). It cites §§1(d), 2, 11 and 11(d) for that air, an instance of G1.
    Any other air with AirPage, for example one built by a later part, is covered too.
  - Status T1. C3 fixes how the design writes it.
- **G2. Sums of two units in semilocal rings** (a new clause of §4, at the design's choice of
  letter or prime).
  - *Statement.* Let R be a commutative ring with finitely many maximal ideals, none of whose
    residue fields has exactly two elements. Then every a ∈ R is u + v with u, v units.
  - *Route.* Take the maximal ideals m_1, …, m_r. In each residue field k_i (|k_i| ≥ 3) choose
    u_i ∉ {0, a mod m_i}. The maximal ideals are pairwise comaximal, so the Chinese remainder
    theorem (Mathlib `Ideal.quotientInfRingEquivPiQuotient`) gives u ∈ R with u ≡ u_i mod m_i
    for all i. Then u and a − u lie in no maximal ideal, so both are units.
  - *The filed §4(a) is a case.* A finite ring is Artinian, so it has finitely many maximal
    ideals (Mathlib's instance `Finite (MaximalSpectrum R)` for Artinian rings). If 2 is a unit,
    no residue field has characteristic 2, so none has two elements.
  - *Sharpness.* The hypothesis on residue fields is needed: in 𝔽₂, 1 is not a sum of two units.
  - The filed route (powers of a − 1 in a finite ring) stays the route of §4(a). Status T1.
    Statable at the pins (C8).

No other filed statement is a special case of a more general one that the sources support:
- §§6(a)–(b), 12, 13(a), 14(a), 15(c), 16(a) and 17(a) are stated for every length category (with
  rolls where needed) and every bar length.
- §8(a) is stated for every additive group with a closed predicate. §8(c) is stated for every
  testable index type; its finite form is a check (C8), not a generalisation.
- §§1–3, 5–7, 9–11, 13(b)–(d) and 14(b)–17(b) are stated for all rooted plates and all live slots,
  menu primes, modes and synchronized cuts.
- §9 has no unramified hypothesis. §18(1) records that the manuscript needs one and the Lean does
  not.

## Suppliers

**On the board** (designs or targets, not yet in `merge-order/ORDER.txt`; this part follows all
of them). I read each cited section in its filed text (report).
- **HyperfiniteLengthCategories** (design #42849): §5 (transfer).
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - §§1, 2 (orders of magnitude, scales, testability §2(e));
  - §6 (R_G, val, res) and §7(d) (small types);
  - §8(e) (maxima of legal families on testable types) and §12 (residue sums);
  - §13(e) (monotone legal families on [0, n]);
  - §14 (Slack_i, SlackN_i, Ej_i, Cloud_i, with (a), (d), (e)).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§6–9 (zones, leakage rules §8(a)–(c),
  objects, §9(c)), §12(b)–(d) (D(f U, V) = D(U, f⁻¹V), rank–nullity), §13(a), §14(a)–(b).
- **RestrictionSpacesOfStations** (design #42910):
  - §1 (house, rowHt), §4 (kits, cost, the coordinate bounds (a)), §5 (dg, kitCost, rd, log p ≥ 1/2);
  - §7 (the scales, lanes, n, bar, the menu, the fits (c)–(d));
  - §§8–11 (rolls, free bars, Nakayama §9(c), exactness §10(c)–(e), projectors §11(a), (c));
  - §17(a) and §18(c) (red_p, products of reductions).
- **RestrictionSpacesOfStationsPartII** (design #42933):
  - §§1, 2 (basic, slotCap, families, OK, OkB, OkLocal, CheapB, Pass);
  - §§4, 6, 7 (sheets, modes, printings, Lens, lo, hi, fly, ver, verY, brY, changeY, powY, mask,
    Pairing, FliesB, FliesV);
  - the pages §§8–15, cited by clause: SectionPage (2), ColdPage (5) and (7), FlightPage (1)–(11),
    HotPage (1), (6), (12)–(16), (19), (20), (22) and (23), TrayPage (1), (2), (4), (9) and (12),
    DigitPage (3) and (6), LensPage (1), (3)–(6), (10) and (11);
  - Seat and Mounts (§12) and MM (§13);
  - §19 (air, AirPage (2)–(9)) and §20 (drips, §20(a)).

  Its brief lists this part as a consumer of §§1, 1(b)–(c), 2, 2(b)–(c), 4, 6, 6(b), 7–13, 15,
  19, 20 and 20(a). The filing also cites DigitPage (§14). Its design should add §14 to its
  consumer list.
- **RestrictionSpacesOfStationsPartIII** (design #42932): §2(a), §3(a), (e), §4(a), §6(a)–(f),
  §10 (restrict, mass, Sync), §12(a), (b) with clauses (1)–(10), and §12(d) (spans, amount). Its
  brief lists this part's ids, except §6(c), which the route of §6(c) here uses.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): §6(c), second sentence (the integral
  form of weak approximation). Its brief does not yet list this part as a consumer.
- **This family:**
  - RestrictionToSynchronizedIntervals (Part I, the Base): §11(b) (free bars on products).
  - RestrictionToSynchronizedIntervalsPartIII (#42329, brief on board PR #43235): §2 with §2(d)
    (pencils in leakage form, the noise form). Its brief lists this part as the consumer of
    §§2, 2(d).
  - RestrictionToSynchronizedIntervalsPartIV (#42330): §7(a) (membership in MM).
  - RestrictionToSynchronizedIntervalsPartV (#42331): §4(c) (drips under mounts, crop form), §6
    (SliceOK, share, Slim), §7 (bind₂, bind, §7(a)), §8(f) (exact balance), §9 (knot₂, knot,
    §9(c)–(d)), §10 (carving, SplitCell, §10(a)–(d)).

No filed text of these suppliers cites this part or a later part of the family, so there is no
cycle. Part V's Scope names this part in prose only.

**Libraries.** Each name was found at the pin.
- Mathlib:
  - `Ideal.finiteQuotientOfFreeOfNeBot`: §4(b).
  - `NumberField.Embeddings.card`: §8(d).
  - `exists_max_ideal_of_mem_nonunits`: §4(a).
  - `Ideal.quotientInfRingEquivPiQuotient` and the instance `Finite (MaximalSpectrum R)` for
    Artinian rings: G2.
  - `NumberField.house`: the comparison of C6.
- Tau Ceti supplies nothing here.

**Roadmaps on main.** ClassicalArithmeticCompletion §3.41, through RestrictionSpacesOfStations'
addition A3 after it (modules of type (B^m)): the comparison of §12's Classification only.

**Additions.** The filing asks no supplier for an addition. §12's classical kernel statement is
not in RSS's A3, whose clauses (i)–(iv) I read. It stays a comparison here, and an optional check
in `Suggested.lean` (C8, item 7).

## Consumers

- **RestrictionToSynchronizedIntervalsPartVII** (#42333) cites:
  - §§1, 1(c), 1(d), 2: tolls, rows and shadows;
  - §§6, 11, 11(d): branch₂, ver₂, the sky, liftBill and local covariance;
  - §§10, 10(d): Sub at twists, range changeY = range powY, injectivity of verY;
  - §12(b): saturation;
  - §§13, 13(b): spreads and the empty cut;
  - §§14, 14(c), 15, 15(e): the joint, arc freeness and glaze;
  - §§16, 16(b), 16(d): the half-power inclusion and the power cost;
  - §17(b): the wind gap.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334) cites no section here. It consumes this
  part through Part VII.
- Parts I–V do not cite this part. Neither does any other target or design on the board: the only
  other mentions are suppliers' consumer lists.
- Through Parts VII and VIII, this part serves the family's headlines (Part VIII §§19–21). The
  family's end goals are ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull
  requests) and TateShafarevichFiniteness (on main), as the filed "Why it matters" says. They
  are not direct consumers.

## Sources

All three are in `packages/RestrictionToSynchronizedIntervalsPartVI/sources.toml`. The service
fetched each from the authors' repository at commit 25d68c0 (licence class author-page,
Apache-2.0; machine-written, not refereed) and certified it. The keys are those of the family's
other briefs. No text is missing, and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages; positions equal printed numbers) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Theorem 16.13 "Slicing", p. 443; §16.4 from p. 451: §16.4.2 pp. 451–452 (twists and their inverses, p. 452), §16.4.3 pp. 452–453 (lifting basis matrices and local vertical matrices, p. 453), §16.4.4 p. 453, §16.4.5 p. 455; §17.3.2 and Theorem 17.15 "Matrix invariance, Dense", p. 467, with the q + 1 interpolation points, pp. 468–469; §18 from p. 476 | §18 (1)–(5) |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | §3.7, from p. 86; Theorem 3.80 "Final restriction theorem", p. 102; §3.7.5 with its proof, from p. 103 | §18 (last sentences) |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI` at commit 25d68c0 | the files and declarations of the Final targets | the routes, read as text |

- Every filed manuscript title matches the PDF. The filed descriptions of §16.4.2–§16.4.5 and of
  the (q + 1)/q factor in the proof of Theorem 17.15 match the text (report).
- No book or paper is cited, and none is needed. The routes and G1–G2 are written in full from
  the cited sections and Mathlib.

## Risks

- **R1. Foundations on the board.**
  - Every object rests on board designs not yet written:
    - HyperfiniteLengthCategories I–III (the framework);
    - RestrictionSpacesOfStations I–III (plates, pages, rolls, kits, Rooted, Sync);
    - PressureLawsAndTaggedPacketsPartIII (weak approximation);
    - Parts I, III, IV and V of this family.
  - The design can be written now against the filed numbers (C5). It merges after all of them.
  - At the pins, `Suggested.lean` holds only G2 and the checks of C8.
- **R2. Parts IV and V have no triage yet.**
  - This part leans on Part V more than on any other supplier: bindings, knots, carving and the
    crop form.
  - If Part V's brief renumbers or renames (for example knot₂, bind₂, SplitCell), the
    Conventions table here follows it.
  - Part IV is used for one clause only, §7(a).
- **R3. A section with no citer.**
  - §4(a) is used by no route here, by Part VII, or by any filing on the board. §4(b)–(c) feed §5,
    and §8 feeds §9.
  - The filing scopes §4(a) in, and it stays as filed, with G2 beside it. It is the clause most
    useful outside this family.
- **R4. G1 and the consumers.**
  - Part VII's filing speaks of "the chosen air", the air that Rooted provides. It is an instance
    of G1, so every citation stays valid. Part VII states the instance when it cites.
  - If the design kept a chosen air as a definition, the gate would refuse it (`.choose` in a
    definition). The fallback would be to restate each clause with "the air that Rooted provides"
    as an existential hypothesis, which is G1 again.
- **R5. Size and names.**
  - The part has seventeen target sections with many clauses and long chains of scale
    inequalities (§§3(c), 5(b), 8(d), 16(b)).
  - The filed layers and numbering stay (C1). The design writes each inequality, as filed, and
    resolves the clashes of C6 in one table.
- **R6. Unrefereed sources.**
  - Everything rests on a machine-written, unrefereed library and manuscripts. The manuscripts
    are comparisons only (§18).
  - Every filed Source range matches its declarations, and the 21 files contain no `sorry` and
    no axiom.
  - Triage checked by hand the routes of §§4(a), 4(c), 6(b), 7(b), 8(c), 12(b) (tiling),
    13(a), 16(a) and 3(d) (arithmetic), and G2. It found no error (report).
