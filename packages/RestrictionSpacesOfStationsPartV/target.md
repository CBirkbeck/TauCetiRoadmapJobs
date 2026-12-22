Verdict: part-ii
Name: RestrictionSpacesOfStationsPartV
Base: RestrictionSpacesOfStations
Owner: none

# Restriction spaces of stations, Part V: lands, volumes and berths

Filed as board issue #41564. The filed text (`packages/RestrictionSpacesOfStationsPartV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C8 and to the general targets G1–G2 below. The report
(`reports/TARGET-RestrictionSpacesOfStationsPartV.md`) records the searches and the checks of the
filed mathematics.

## Scope

This is Part V of a six-part family whose Part I is RestrictionSpacesOfStations. Part I has a
triage (`packages/RestrictionSpacesOfStations/target.md`) and an open design (#42910). Parts II–VI
are board targets, each becoming a Part roadmap on the same base:

| Part | Roadmap | Subject (filed) | Board |
| --- | --- | --- | --- |
| I | RestrictionSpacesOfStations | station parameters, bars, radial views, gauges | design #42910 |
| II | RestrictionSpacesOfStationsPartII | station plates and their pages | target #41561 (claimed) |
| III | RestrictionSpacesOfStationsPartIII | consequences of the pages; rebasing | target #41562 (claimed) |
| IV | RestrictionSpacesOfStationsPartIV | lattices in the localised ring of one prism | target #41563 (claimed) |
| V | this roadmap | lands, volumes and berths over an atlas of prisms | this target |
| VI | RestrictionSpacesOfStationsPartVI | boats, the hot operations, the pages on a fair boat (headline, Part VI §§4, 31) | target #41565 |

**What this part is.** Part IV holds the lattices of one prism ring. This part spreads them over
the station's atlas at each internal prime: one prism per embedding at p, one cell per piece of a
mesh of the shell (1, p), so a family of lattices indexed by the chips. It integrates their lengths
against the mesh measure, and it proves the estimates that Part VI turns into the hot operations of
a printing. Part VI's permit is the visa of §16 here, and its cost is unit times the depth of §13
(Part VI §23). Every statement is T1 or a definition, closed modulo one instance argument,
PrismAPI.

**Why `part-ii`.**

- **Not a duplicate.** No roadmap on main or in an open roadmap pull request, no board package and
  neither pinned library states atlases of prisms, lands, volumes as weighted sums of
  relative-index lengths, berths of a slot, visas, or joint lattices of a pairing. The searches are
  in the report.
- **Not a merge.** No other open target or design restates any of the thirty library files this
  part restates. Every other target that names lands, the floor, berths, ghosts, Note or the volume
  cites this part by its filed ids (Consumers). The closest neighbours, compared by object:
  - **Part IV** (#41563) owns the single-prism objects: ind, len, gap, F, κ, lat, cut, forks and the
    focus, crates, sep, cl, ratio, cabins, power lattices, letters, lock, slit, trims, the whirl and
    the boost. This part lifts them chipwise and integrates. It restates none of their laws.
  - **PressureLawsAndTaggedPacketsPartIV** §7 owns meshes, panes, len_P and scanners;
    **PressureLawsAndTaggedPacketsPartIII** §7 owns prisms and PrismAPI. Both are cited.
  - **HyperfiniteLengthCategoriesPartII** §§10–11 owns internal measures and their integrals. It is
    cited; §4(a) here is the case it does not state (C5).
  - The grids of Part III §7, the locks and rafts of InterpolationAtRetainedPlacesPartV §§13, 16 and
    the volumes of InternalWeakCurves §6 are other objects with the same words (C6).
- **A Part roadmap, not a new design.** It continues the family in its direction of supply
  (I → II → III → IV → V → VI) and starts where Part IV stops. As for the family's other parts, its
  base is Part I's name.

**What this part owns.** The four filed layers, in the filed order, which the dependencies force:

- **Layer 1, atlases, lands, integrals, pulses, volume (filed §§1–6).**
  - Atlases at (K, p, n, b), chips, existence under PrismAPI, the ceiling depth and the scanner of
    an atlas; the station's atlas at each internal prime with lo, freq, tick, dust, height, K_p, runs
    (§1).
  - Lands, the integral land O^I, the floor Fl and the crates; the modular lattice of lands (§2).
  - The mesh measure; clipping a band by the cells of a mesh; fogs (§3).
  - Integrals of native integrands against internal measures that need not be slim; the cloud
    (§4).
  - Pulses, heights, beats, plays and rhythms (§5).
  - Density and volume of a pair of lands (§6).
- **Layer 2, pens, winds, walls (filed §§7–9).**
  - Rods and pens, pull-back and push-forward (§7).
  - Winds: gusts, ballasts, strokes, jibs; nibs of matrices (§8).
  - Walls, the raise, Strip and Digits, prunings and bows, the twin (§9).
- **Layer 3, the berths of a slot (filed §§10–16).**
  - Rooms, ghosts and berths (§10); clearing exponents (§11).
  - Gaps of berths and the altitude (§12); debt, drag and the depth of a mode (§13).
  - Exchanging p against U on a berth (§14); grids (§15).
  - Notes, taxes and visas (§16).
- **Layer 4, joint lattices of a pairing (filed §§17–20).**
  - Lens matches, joint and slit lattices (§17); the polar selector (§18).
  - Bounds for a pairing (§19); the trim pen and the gauge boost (§20).
- **Comparisons (filed §21).** What only the manuscripts state, one line each; not a target.

**Boundaries.** Imported by name and section, never restated:

- RestrictionSpacesOfStations Parts I–IV, at the filed ids of the Owned line, and from Part III
  only §§2(a), 2(d), 6(d).
- PressureLawsAndTaggedPacketsPartIII (Notation, §7) and PressureLawsAndTaggedPacketsPartIV
  (§7(1)–(2)).
- HyperfiniteLengthCategories (§§4–7, 9–11) and HyperfiniteLengthCategoriesPartII (§§1, 2, 4(b), 6,
  10, 11).
- Mathlib (Suppliers).

Not in this part, as filed:

- **The family's headline and the fairness hypothesis** (Part VI §§1–4, 23, 31), and the pages of
  Part II §§8–19. No statement here takes a page as a hypothesis.
- **The proof of PrismAPI** (PressureLawsAndTaggedPacketsPartIII §8). Here it is an instance
  argument of every statement that uses an atlas.
- **M2 Theorem 16.10 and M1 Theorem 3.34.** §21 records that the manuscripts state them; no part
  of this roadmap proves them.

### Corrections and conventions (binding on the design)

- **C1, section ids.** Part VI and four parts of InterpolationAtRetainedPlaces cite this part by the
  filed numbers and clause letters (Consumers). The design keeps the numbers and letters.
  - Recommended scheme: the minor id is the filed number. Layer 1 gives 1.1–1.6, Layer 2 gives
    2.7–2.9, Layer 3 gives 3.10–3.16 and Layer 4 gives 4.17–4.20. The comparisons of §21 close the
    README and carry no target id.
  - If a check refuses ids that are not contiguous, use 1.1–1.6, 2.1–2.3, 3.1–3.7 and 4.1–4.4,
    with a table in the Conventions from every filed `§k(x)` to its place.
  - This is the arrangement of Part I's triage (its C1).
  - New clauses take the next free letter of their section.
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and page, never by lines of `build/main.tex`, which
    the filing gives throughout. Printed pages equal page positions in both PDFs (checked against
    the running heads).
    - OAI26TSF (M2):
      - §16.1, p. 436;
      - Definitions 16.5 and 16.6, the text after Definition 16.5, and Example 16.7, p. 439;
      - Definition 16.9 and Theorem 16.10, p. 441.
    - OAI26BSD (M1):
      - Definition 3.33, p. 52;
      - Theorem 3.34, p. 53;
      - Definition 3.81, p. 104, and the inequality for killing a station bar after it, p. 105.
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line numbers. Abbreviations: R = `lean/OAI/NumberTheory/RankCircuits/Rectangle`,
    B = `lean/OAI/NumberTheory/EllipticRank/Ambient/Basin`. The filed Source lines become
    declaration names. Those read for this triage include:
    - §1: `Atlas`, `Atlas.k`, `Atlas.Chip`, `Chip.beat`, `Chip.D`, `Chip.fits`, `Atlas.scanner`,
      `Params.atlas` (R/Engine/Atlas.lean);
    - §§4–5: `cloud`, `dust` (R/Engine/Measure.lean); `Native`, `density`, `vol`, `multiple`
      (R/Engine/Mass.lean); `Pulse`, `Beats`, `pulse`, `rhythm`, `runs`, `height`
      (R/Engine/Pulse.lean); `Plays`, `plays_of_beats`, `Plays.low`, `Plays.high` (B/Basin.lean);
    - §6: `Link`, `vol_add`, `vol_inf`, `vol_sup`, `vol_zero`, `Link.mono`, `link_ground`,
      `vol_le`, `mod_vol`, `vol_trim` (R/Engine/Volume.lean);
    - §§7–9: `Rod`, `Pen`, `Sends`, `time` (R/Engine/Rod.lean); `Wind`, `jib`, `nib`
      (R/Deck/Wind.lean, R/Deck/Nib.lean); `prune`, `placeFlag`, `Strip`, `twin`, `zip`
      (B/Basin.lean);
    - §§10–16: `room`, `Lit`, `pitch`, `panes`; `ghost`, `berth`, `plain`; `fullBill`; `debt`;
      `buoy`, `Light`, `stow`, `drag`, `wharf` (the depth dep); `tax`; `grid`; `Msg`, `Note`,
      `poem`; `Tax`; `Visa`, `permits` (R/Dock);
    - §§17–20: `LensMatch`, `SplitJoint`, `joint`, `slit`, `freejoint`, `polaris`,
      `vol_joint_exact`, `vol_joint` (R/Lens); `trim`, `antiskew`, `trim_cancel`,
      `trim_preserves`, `whirl_ok`, `boost_ghost` (R/Compass/Trim.lean).
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs.
- **C3, citations of the suppliers.** The filing cites its suppliers by the numbers of their filed
  issues. Where the supplier's triage recommends a README id, the design uses it, with this table in
  its Conventions, and rechecks every id at the supplier's README when it writes.

  | Filed citation here | README id (recommended by the supplier's triage) |
  | --- | --- |
  | PL-III Notation; §7 (prisms at (v, J), PrismAPI with *fine*); §8 | Conventions; 3.7; 3.8 (PL-III G1) |
  | PL-IV §7(1)–(2) (meshes, panes, len_P, scanners) | 3.7(1)–(2) (PL-IV G1) |
  | HLC §§4–7, 9–11 | the filed numbers (HLC C1) |
  | HLC-II §§1, 2, 4(b), 6, 10, 11 | `k.n` with k the filed number (HLC-II G1); the relations ≼, ≺, ≤ₐ, =ₐ of HLC-II §1(a) are ValuationsOfOrderedFields §5(d)'s (HLC-II G2) |
  | Part I §§5(a)–(b), 6(a)–(b), 7, 7(c)–(d) | 1.5–1.7, with the filed letters (Part I C1) |
  | PressureLawsAndTaggedPackets, Conventions (bands, μ_b) | Conventions of its README at the head of #7656 (Part I C3) |
  | Parts II–IV | no triage yet: the filed ids, mapped when their READMEs exist |

- **C4, direction of supply.**
  - Needs lines cite only Parts I–IV, PL-III, PL-IV, HLC, HLC-II, earlier sections and Mathlib.
  - The mentions of Part VI §§1–4, 23, 31 in the Scope stay prose pointers.
  - From Part III only §§2(a), 2(d) and 6(d) are cited. Each holds for station parameters without
    any page: Part III states §2 for station parameters, and says that station parameters suffice
    for §6(d).
  - PrismAPI is written as an instance argument (a class hypothesis) of every statement that uses
    an atlas. It is never a sorry, and nothing here uses its proof.
- **C5, definitions a supplier may already own (cite, never restate).**
  - *Active cells and laps* (§3(b)–(c)). PL-IV §7's filed route, steps (5)–(6), uses the active
    cells and laps of a band. If PL-IV's README defines them, §3 cites that definition and keeps the
    clipping estimate. Otherwise §3 defines them, once for the family.
  - *The fit of a scanner* (§1(c)). PL-IV §7(2) defines scanners. If its README defines their fit,
    §1(c) cites it. Otherwise the filed sentence ("the preceding inequality at every cell") is the
    definition.
  - *§4(a)*. HLC-II §§10(d) and 11(b) state the laws of ∫ for slim measures and legal integrands.
    §4(a) is the case of native integrands against any internal finite-support measure, by transfer
    of HLC-II §10(a). If HLC-II's README states that case, §4(a) cites it. Otherwise it is stated
    here, as filed. This is a check at write time, not an addition requested of HLC-II.
  - *Part IV's objects* (one prism, listed under "Why"). This part uses Part IV's README names for
    them and restates none of their laws.
- **C6, names.**
  - `tax(a)` (§14(b), a natural number of a cabin and a mode) and `Tax(a, b, A)` (§16(b), a
    predicate on local families) differ only by case, as in the library (`tax` in
    R/Dock/Exchange.lean, `Tax` in R/Dock/Tax.lean). The README gives them names that differ
    otherwise, for example "the tax exponent" for the first.
  - "Depth" names three objects in the family: Part I §9's depth of a free bar; §1(c)'s ceiling
    depth(P, h, i); and §13(d)'s depth dep(s, p, a) of a mode (library `wharf`). The README keeps
    the symbols distinct and says once which is which.
  - These homonyms are said once in the Conventions:
    - *atlas*: not Tau Ceti's `MapFiber.Atlas` (Topology/FiberBundle) nor the atlas files of
      EllipticCurveEnvironments and VerticalFluxReductionPartII;
    - *prism*: PL-III §7's, not a prism of PrismaticCohomologyPartIII §7.12 nor Tau Ceti's
      `Prism` (RingTheory/Prismatic/Prism.lean);
    - *ghost(s)*: the ghost lattice of Part IV §16, not the ghost maps ghost_j of PL-III §7;
    - *grid*: not Part III §7's grid actions;
    - *stock*: not the stocks of ObstructionToMixing or SimultaneousArithmeticRealization;
    - *volume*: not InternalWeakCurves' volume of a bundle;
    - *lens*: not ActivationOfProjectedProductsPartIV's lens.
  - Lean identifiers appear only on Library lines, as filed. The library's name PrismAPI is kept
    for citation.
- **C7, statuses.**
  - As filed, every section is T1, or "definitions" with T1 clauses. All are closed modulo PrismAPI.
  - T1 means the route is complete from Mathlib, the cited sections and earlier sections. The
    design keeps the filed numerical inequalities written out, the filing's rule for routes the Lean
    closes by tactics.
  - Triage checked by hand the clauses listed in the report's "Checks of the filed mathematics".
    The design checks the rest.
- **C8, the acceptance test.**
  - These are statable at the pins from Mathlib alone and should be in `Suggested.lean`:
    - G1 and G2;
    - §1(c)'s ceiling inequalities;
    - §3(a)–(d) for the mesh of the shell (1, p), its cells and fogs written as simple definitions;
    - through G1, the standard counterparts of §6(a)–(c), (e), of §7(b)'s volume clause, of
      §8(a)'s volume clause and of §13(a).
  - Everything else needs prisms (PL-III), meshes and panes (PL-IV), cabins (Part IV), internal
    types and scales (HLC, HLC-II), and slots and modes (Parts I–II). `Suggested.lean` imports
    those roadmaps' `Suggested` modules if they are on main when the design writes. Otherwise these
    sections are recorded as not statable, as the family's other parts do.
  - When statable, the headline statements are §§6(h), 11, 12(c), 13(d), 14(f), 16(c) and
    19(e)–(f).
  - No sorried data (PrismAPI is a class hypothesis) and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text. The library locators are files of
OAI26lib at commit 25d68c0 (abbreviations of C2). Triage checked the mathematics of the clauses
listed in the report. The statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | atlases at (K, p, n, b), chips; existence under PrismAPI; depth(P, h, i) and its bounds, beat, the panes D_c and the scanner of fit 2bn; the station's atlas A_p with lo, freq, tick, dust, height, K_p = step(p, bar²), runs | definitions; (b)–(d) T1 | R/Engine/{Atlas, Pulse, Measure}; Probe/{Mesh, Depth} located |
| T2 | §2(a)–(b) | lands on I, O^I, the floor Fl, crates_j; the modular lattice of lands; membership; Fl ≤ O^I, crates_(K_p) = Fl | definitions; T1 | R/Engine/Land, R/Deck/{Ink, Planes} |
| T3 | §3(a)–(d) | the mesh measure and its mass; active cells, laps and the clipping estimate for nondecreasing f; fogs and their laws; the measure of a fog | T1 | R/Engine/Measure, R/Deck/{Fog, Drizzle}; Probe/{Active, Clip} located |
| T4 | §4(a)–(c) | integrals of native integrands against internal finite-support measures, slim or not; the cloud, mass ≈ log p; integrals of shades of fogs | T1 | R/Engine/{Mass, Measure}, R/Deck/Drizzle |
| T5 | §5(a)–(e) | pulses, beats, plays; pulse(h); rhythms; moderate representatives of a play; pulses below or above a bound | T1 | R/Engine/Pulse, B/Basin.lean, R/Dock/{Moored, Slack} |
| T6 | §6(a)–(i) | density and volume; linked lands; additivity, ⊓/⊔ invariance, monotonicity; the floor bound; trimming by O^I; the density of the floor; vol ≈ log p·a; vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² (headline); tab and req | T1 | R/Engine/{Mass, Volume}, R/Deck/Ink; Local/{Rix, Gap}, Probe/Crate located |
| T7 | §7(a)–(d) | rods and pens; r^*, r_*, "sends"; the Galois connection; vol(r^*Y, X) = vol(Y, r_*X); time(d); the monoid of pens | definitions; T1 | R/Engine/Rod, R/Deck/Ink |
| T8 | §8(a)–(c) | winds and their action; gusts, ballasts, strokes, jibs; nibs of matrices; integral matrices keep O^L, Fl and every X^L | definitions; T1 | R/Deck/{Wind, Gust, Nib} |
| T9 | §9(a)–(d) | walls W(j, r); the raise, stock, tailstock, rim; Strip and Digits with vol(W(j, 8), O^L) ≈ 2·bar·x; prunings, place flags, bows; the twin, grounds, zip | T1 | R/Deck/{Planes, Box, Digits, BowGrid}, B/Basin.lean |
| T10 | §10(a)–(b) | lit chips, rooms, panes, pitch; ghosts, berths B_s(a), plain(s) and their laws | definitions; T1 | R/Dock/{Room, Berth}, R/Lens/Match |
| T11 | §11 | clearing exponents: separation by sepBill, ratio by ratioBill, b_full; p^(a.shift)·plain(s) ≤ B_s(a) ≤ p^(a.shift − b_full)·plain(s) (headline) | T1 | R/Dock/Clear |
| T12 | §12(a)–(c) | linked berths; Δ and debt; exact densities of gusts, ballasts and separation; the altitude; vol(U^d·B_s(a), B_s(a)) ≈ h·μ_s, debt(p^e·B_s(a), B_s(a)) ≈ fare(p, e)·ν_s, debt(plain(s), B_s(sep)) ≈ s.t·ν_s·diff(p)/2 (headline) | T1 | R/Dock/{Totals, Altitude, Fares, Debt} |
| T13 | §13(a)–(d) | the debt calculus; buoy, light modes, stow; drag; the depth dep(s, p, a) ∈ R with dep(canon) = 0, dep(sep) and the twist rule (headline, Part VI's cost) | definitions; T1 | R/Dock/{Debt, Keel} |
| T14 | §14(a)–(g) | tempo, score, ask; clearing of p^x·U^y on power lattices; exchange of p against U on berths; pulses that realise it; the bounds for light modes and the floor (headline (f)) | T1 | R/Dock/{Score, Exchange, Moored, Slack} |
| T15 | §15(a)–(d) | ghost ∩ O inside a crate; grids; bows into grids; the raise of a grid | T1 | R/Dock/Grid |
| T16 | §16(a)–(c) | messages, Note, poem; Tax; Visa and the permit predicate, with the visa clauses that Part VI's flight page needs (headline, Part VI's permit) | definitions; T1 | R/Dock/{Post, Tax, Visa} |
| T17 | §17(a)–(c) | lens matches; joint, slit, freejoint; splitting | definitions; T1 | R/Lens/{Match, Twin} |
| T18 | §18 | the polar selector and its laws | T1 | R/Lens/Polaris |
| T19 | §19(a)–(f) | bounds for a pairing: p against U on the joint lattice; U^d against slits; digits; the node volume vol(joint, freejoint) ≈ s.t·ν_t·log p; the floor and stroke bounds (headline (e)–(f)) | T1 | R/Lens/{Rule, Columns, Measure, Depth} |
| T20 | §20 | the trim pen, its inverse and stability; the whirl is OkLocal; the boost of a notch ghost | T1 | R/Compass/Trim |

The design keeps every filed comparison of §21 with M1 and M2 (C2 for the locators). Triage checked
each line against the text (report).

### General statements beside the filed ones (principle 3)

- **G1, volumes of weighted families of submodules.** The filed §6 and its uses are stated at the
  cloud of an atlas, but their routes use only relative indices of submodules, chip by chip, and a
  nonnegative weight per chip.
  - The general statement: let C be a finite type, and for c ∈ C let R_c be a ring, M_c an
    R_c-module and w_c ≥ 0. For families X = (X_c), Y = (Y_c) of submodules put
    vol_w(X, Y) = Σ_c w_c·log[Y_c : X_c ⊓ Y_c] (Mathlib's relative index; log 0 = 0) and
    debt_w(X, Y) = vol_w(X, Y) − vol_w(Y, X). X ⇄ Y means that both indices are finite at every c.
  - Then:
    - (a) X ⇄ Z and X ≤ Y ≤ Z give vol_w(X, Y) + vol_w(Y, Z) = vol_w(X, Z);
    - (b) vol_w(X ⊓ Y, Y) = vol_w(X, Y) = vol_w(X, X ⊔ Y), and vol_w(X, Y) = 0 if Y ≤ X;
    - (c) W ⇄ Z, W ≤ X and Y ≤ Z give vol_w(X, Y) ≤ vol_w(W, Z);
    - (d) for every family E, X ≤ Y ≤ X ⊔ E gives vol_w(X ⊓ E, Y ⊓ E) = vol_w(X, Y);
    - (e) for families of linear maps r_c : M_c → N_c, vol_w(r^*Y, X) = vol_w(Y, r_*X); for
      families of linear automorphisms u_c, vol_w(uX, uY) = vol_w(X, Y);
    - (f) ⇄ is an equivalence relation; debt_w is antisymmetric, vanishes on (K, K), is additive
      along K ⇄ L ⇄ M, and equals vol_w(K, L) when K ≤ L.
  - Route: termwise, by Mathlib's `AddSubgroup.relIndex` laws (those Part IV §1 states for one
    module), the modular law for (d), `AddSubgroup.relIndex_comap` and
    `AddSubgroup.relIndex_map_map_of_injective` for (e), then finite sums. T1.
  - At an atlas, C is the set of chips, M_c = (I → F_c) and
    w_c = (1/a_i − 1/b_i)·μ_c/([k:ℚ]·area·log q_c). Then filed §6(a)–(c), (e), the volume clauses
    of §7(b) and §8(a), and §13(a) are G1's instance, transferred. They stay as filed.
  - Statable from Mathlib alone (C8).
- **G2, telescoping over a geometric mesh.** §3(b) is stated for the mesh of the shell (1, p) and
  a band with β ≤ p·α, through cells and laps. Its route uses only the mesh points.
  - The general statement: let δ > 0 and pt(z) = e^(zδ) (z ∈ ℤ). Let 0 < α ≤ β, let f be
    nondecreasing on (0, ∞), and let e ≥ f(pt(z + 1)) − f(pt(z)) for every z with pt(z + 1) ≥ α.
    Then f(β) − f(α) − Σ (f(pt(z + 1)) − f(pt(z))) lies in [0, 2e], where the sum runs over the z
    with α < pt(z) and pt(z + 1) < β.
  - Instances: f = log with e = δ, and f = −1/x with e = (e^δ − 1)/α.
  - The filed §3(b) is its reindexing by active cells and laps when δ = log p/N and β ≤ p·α (each
    mesh interval inside the band then belongs to exactly one active cell). Route: the filed one.
    T1, statable from Mathlib alone (C8). §3(b) stays as filed.

No other filed statement is a special case of a more general one that the sources support:

- §§7–20 are stated for every slot, internal prime, mode, local family and land of the framework.
- No statement is restricted to unramified or good primes. Ramified primes enter through diff(p),
  coherence and the separation exponent sepBill.
- §1 asks K to be Galois. That is where atlases exist: PrismAPI's clause *fine* (PL-III §7) gives
  prisms for Galois K, and station fields are Galois (Part I §5(a)).

## Suppliers

These are on the board and must precede this roadmap in the merge order:

- **RestrictionSpacesOfStations** (Part I; design #42910):
  - §5(a)–(b): station fields, internal primes;
  - §6(a)–(b): stamps, slots, order m_s, μ_s, ν_s, t ≤ s;
  - §7, §7(c)–(d): stations, scales, bar, the menu, area.
- **RestrictionSpacesOfStationsPartII** (target #41561). These ids exist in its issue text:
  - §1(a)–(c): live slots, widths, d, the slot cap;
  - §2(a), (b), (d): mat, local families, vertical, atPrime, fare, load; OK, OkLocal,
    diff(p) = diffLog; step;
  - §6(a)–(c): modes, twists, flag, valid modes; notches;
  - §7: permit, Pairing;
  - §10: Coherent, sepBill, ratioBill;
  - §18(a)–(b): tensor units, universal orders, spin.
- **RestrictionSpacesOfStationsPartIII** (target #41562): §§2(a), 2(d), 6(d) only, each free of
  pages (C4).
- **RestrictionSpacesOfStationsPartIV** (target #41563), this part's main supplier. These ids exist
  in its issue text with the content cited:
  - §1: ind, len, gap and their laws;
  - §4: F, ι, κ, lattices, steps;
  - §5: clean elements, I(x);
  - §6: lat, cut;
  - §7: forks and the focus;
  - §8(a): the cut through the focus;
  - §9(a)–(c): crates, with len(C(k, d), O) = k·d·n_K·μ;
  - §§12–13: sep, cl, p^(2m·cl)·sep ⊆ lat, the gap of separation;
  - §14: ratio and the clearing of p^a·U^b;
  - §15: matrix maps, M(ℓ, e);
  - §16: cabins, power lattices, divisors, steps of U and p;
  - §17: letters, realisations, portraits;
  - §18: lock, slit, the polar, the bounds for two shifts;
  - §21: trims, the whirl, the boost.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514):
  - Notation (embeddings v : K → ℂ_p);
  - §7: prisms at (v, J), with e_j·μ = p^(−j)·log p, Ξ_j = pa − u^(e_j)b, q = #R/m_R, T, U;
    PrismAPI and its clause *fine*. The proof (§8) is not used.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520): §7(1)–(2), meshes of the shell (1, p),
  panes, len_P, scanners. Its consumer table lists this part (§7).
- **HyperfiniteLengthCategories** (design #42849): §§4–7, 9–11 (internal types, transfer, internal
  maps, hyperfinite types and #, legal families).
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - §1(b): the laws of ≼, ≺, ≤ₐ, =ₐ;
  - §2(c)–(d): scales, moderate, tiny;
  - §4(b): mid;
  - §6(a)–(b): R_G, val, res;
  - §10(a)–(b): internal finite-support measures, ∫;
  - §11(b): bounds and approximation of integrals.

None of these cites this part as a supplier. The only sibling that cites Part V is Part VI, so
there is no cycle. PL-III, PL-IV and HLC-II name this part only as a consumer.

These are on main or in an open pull request:

- **PressureLawsAndTaggedPackets** (open pull request #7656; `merge-order/ORDER.txt` line 61): its
  Conventions (bands, μ_b), through Part I.

From Mathlib at the pin (each name checked):

- relative indices, through `to_additive` from `GroupTheory/Index.lean`:
  - `AddSubgroup.relIndex`, `AddSubgroup.relIndex_mul_relIndex`, `AddSubgroup.inf_relIndex_right`;
  - `AddSubgroup.relIndex_sup_left`, `AddSubgroup.relIndex_eq_one`;
  - `AddSubgroup.relIndex_le_of_le_left`, `AddSubgroup.relIndex_le_of_le_right`;
  - `AddSubgroup.relIndex_comap`, `AddSubgroup.relIndex_map_map_of_injective`,
    `AddSubgroup.relIndex_ne_zero_trans`;
- lattices of submodules:
  - `Submodule.gc_map_comap` (`Algebra/Module/Submodule/Map.lean`);
  - `Submodule.mem_sup` (`LinearAlgebra/Span/Defs.lean`);
  - `IsModularLattice` with its instance on `Submodule R M` (`LinearAlgebra/Span/Basic.lean`);
- `IsLocalization.linearMap_compatibleSMul` (`RingTheory/Localization/Basic.lean`);
- `Real.one_sub_inv_le_log_of_pos`, `Real.add_one_le_exp`.

Tau Ceti supplies nothing here. Its `Prism` and `MapFiber.Atlas` are other objects (C6). It has no
lengths of lattices by relative index.

Merge order: after PressureLawsAndTaggedPackets (line 61), and after the designs and targets above,
none of which is in `merge-order/ORDER.txt` yet: RestrictionSpacesOfStations I–IV, PL-III, PL-IV,
HLC and HLC-II. It goes before every consumer below.

## Consumers

These board targets cite this part by its filed ids. I read the ids in their issue texts (data).
Every id they cite exists in the filed text.

- **RestrictionSpacesOfStationsPartVI** (#41565) cites §§1(d), 2(b), 3(c), 4(c), 5(c)–(d), 6(a),
  (b), (d), (e), (g), 7(a)–(c), 8(a)–(c), 9(a)–(c), 10, 10(a)–(b), 12(c), 13, 13(a)–(d), 14(a),
  (c), (e), (f), (g), 15(b), (d), 16(a), (c), 17, 17(b)–(c), 18, 19(a), (c)–(f) and 20. Its §23 takes
  the visa of §16 as its permit and unit times the depth of §13 as its cost.
- **InterpolationAtRetainedPlaces**:
  - I (#41808): §§1–2, 1(a), 1(c) (the ceiling depth), 6–8, 6(i), 10, 16, 16(a);
  - II (#41809): §§5, 10–14, 11, 14(f);
  - IV (#41811): §9(b);
  - V (#41812): §§1, 2, 3, 5, 5(d), 6, 10(b), 14(f), and the names of lands, floor, grounds,
    crates, pulses, pens, strokes, nib, prune, place flags, zip, ghost, plain and Note.

Through these, the family's top statements consume it: TateShafarevichFiniteness (open pull request
#7619), RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). None of them
cites this part directly.

Not consumers:

- HyperfiniteLengthCategoriesPartIII's triage lists this part among its citers, but the filing cites
  no HLC III section. That is a stale entry, and there is no edge.
- InterpolationAtRetainedPlacesPartIII (#41810) does not cite this part.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0, licence
    class author-page, certified in `sources.toml`. Same key and file as in Part I's manifest.
  - Locators: those of C2. I checked them against the text, and every filed comparison of §21
    agrees with it:
    - the local length of Definition 16.5;
    - hμ for a single tag after it;
    - the node and the long bar of Definition 16.6;
    - the node length of Example 16.7;
    - the depth bounds 2tR_p/a and tℓ/a and the slack of Definition 16.9.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the same repository and commit, `paper.pdf`; author-page, certified. Same key as in
    Part I's manifest.
  - Locators: those of C2. The filed differences agree with the text: the node of Definition 3.33,
    Theorem 3.34 as M2 Theorem 16.10 for these data, and the bar-killing inequality
    (h − nt)ℓp^(−j) ≥ lnρ after Definition 3.81.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; author-page, certified, keyed by R/Engine/Volume.lean.
  - I read thirty further files at the same commit through the same service, at least one for each
    of §§1–20.
  - Every filed line range I checked encloses the declarations it names, and the definitions agree
    with the filed statements (report).
- **Mathlib and Tau Ceti** at the pins, as listed under Suppliers.
- No book or paper beyond these. The routes are elementary: relative indices, the modular law, the
  Chinese remainder theorem through Part IV, and telescoping sums.
- No text is missing, so there is no `needs-references.toml` request.

## Risks

- **Suppliers not yet written.**
  - Part IV carries most of the weight: thirteen of its sections are cited. It and Parts II–III are
    claimed targets with no triage yet. If their triages renumber, re-scope or rename (for example
    the ghost lattice against PL-III's ghost maps), this part follows their README names (C3, C5,
    C6).
  - Part I, PL-III, PL-IV, HLC and HLC-II are available designs.
  - The design rechecks each cited id at the supplier's README when it writes. The merge order must
    put all of them first.
- **PrismAPI.** Every statement that uses an atlas takes it as an instance argument. Its proof is
  PL-III §8 (T2 there). Nothing here depends on that proof, but the family's headline does.
- **The acceptance test** (C8). Without the suppliers' `Suggested` modules, only G1, G2, §1(c) and
  §3 are statable. `Suggested.lean` must not fill the gap with sorried data.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed library, consulted as
  text; nothing was built.
  - I checked by hand the clauses listed in the report, the definitions of `Atlas`, `vol`, `Visa`,
    `permits`, `buoy`, `stow`, `drag`, `wharf`, `tax`, `fullBill`, `vol_joint` and `boost_ghost`,
    and the §21 comparisons.
  - The design checks the rest.
- **Size and names.** There are twenty sections with long clause lists (§§9, 10, 14 and 19 above
  all) and many collection words. C1 keeps the filed ids. C6 separates the two taxes and the three
  depths and states each homonym once.
