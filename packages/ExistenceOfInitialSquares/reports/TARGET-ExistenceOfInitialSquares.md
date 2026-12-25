# TARGET-ExistenceOfInitialSquares: triage report

Board issue #45308. Verdict **design**, name ExistenceOfInitialSquares, base none. The brief is
`packages/ExistenceOfInitialSquares/target.md`. I read the whole filed text
(`packages/ExistenceOfInitialSquares/filed.md`, §§1–24 with Scope, Why, Sources and Licence).

## Why this verdict

- **Not a merge.** No open target or design plans the same theory. The one section owned elsewhere
  is §1 (gates), which ControlledPermutationNetworks 1.1–1.2 owns. That is an open roadmap pull
  request, not a board job, and the overlap is one section of each, so it is settled by citation
  (brief C4). Several sections strengthen a supplier's route (IRP III §12(c), IRP V §§24(b), 27(a),
  RSI VII §§20–24, RSI VIII §§18–20). Those are consumers that strengthen a route, in other Lean
  files, and are settled by C9.
- **Not a duplicate.** Nothing on main, in an open roadmap pull request, on the board or in the
  pinned libraries states seats, colored plants, venues with the venue law, rows of n + 1 branch
  columns with their prices, plays or Plans.
- **Not a Part II.** The target assembles statements of about fifteen families into a new theorem.
  It continues none of them in one direction, and the filer asks for one part.

## Searches

### Board (open targets and designs)

- I grepped every `packages/*/filed.md`, `target.md`, `design/README.md` and `README.md` on the
  board for:
  - the library paths `SF/Initial`, `ShaFiniteness/Initial`, `Seating/`, `Flags/Gate`, `Op/Basic`,
    `Op/Script`, `Initial/Theory`, `Initial/Launch`;
  - the objects "initial square", "Theorem 7.2", "Definition 5.28", `qExponent|qpow|qScalar`,
    venue, palette, seated, `MeshSale_n|Price_n|row price`, `MonoidAlgebra|logHouse|spectator ring`;
  - the class names TapeTheory, FlagTheory, RCPortalTheory, WearTheory, ShowTheory, PodTheory, and
    the name ExistenceOfInitialSquares.
- Results:
  - `Flags/Gate`: only ControlledPermutationNetworks (README 1.1–1.2, target, design). Read: its 1.1
    is the filed §1(a) for any set W, and its 1.2 is §1(b). It cites `ShaFiniteness/Flags/Gate.lean`
    for W = ℕ (README of #8661, sections 1.1–1.2).
  - `Initial` paths:
    - InterpolationAtRetainedPlacesPartV filed text (its Sources) locates `Initial/{Produce,
      Seating/Raw}.lean` as users;
    - ObstructionToMixingPartIII filed text (its Sources) locates `Produce.lean:36`;
    - EllipticCurveTorsorPointsPartV filed text (§20) names `Initial/Theory.lean` and `Launch.lean`
      for (H2) and "ExistenceOfInitialSquares §23" for (H2)'s status. Its brief (C3) says the
      roadmap exists nowhere, which was true then (N2).
  - "palette": SFP, SAR (Part I §13(d), Part V §24(a)), GLR I/III/V (through SFP §6), IRP I §4,
    IRP V, ATPF V. I read each hit: all are other objects (brief C7).
  - "seated": ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealizationPartIII. I
    read both hits: other uses of the word.
  - `MeshSale_n|Price_n`: one hit in PressureLawsAndTaggedPacketsPartXII README line 1259 ("price
    p = 1/3"), which is unrelated.
  - "Theorem 7.2", "initial square": other manuscripts' Theorem 7.2 (LocalCertification, several
    dictionaries); no hit on M2's.
  - Assembler classes: only EllipticCurveTorsorPointsPartV.
- Sibling targets without a board file: I read their issues (#45305–#45307, #45309) with
  `gh issue view` (read only).
  - OptimizationAlongIncreasingPaths I §18 defines lag and delay (`ER/Low/Lag.lean`), and §20
    defines playbills with seats.
  - OIP II and III have the booth, facets and the outcome (III §§2, 20–22).
  - None mentions palettes, painted films, behind or soon, banks or shining portals.
  - SlotBundlesOfStations restates `RC/Square/STA`, and its seat is a ticket's seat.
- Closest owners, read section by section:
  - IRP III §12(c) (`packages/InterpolationAtRetainedPlacesPartIII/filed.md` line 73);
  - IRP V §§24, 27 (`packages/InterpolationAtRetainedPlacesPartV/filed.md` lines 130, 142);
  - RSI VIII §§16–21 (`packages/RestrictionToSynchronizedIntervalsPartVIII/filed.md` lines 98–121);
  - RSI VII §§20–24 (`packages/RestrictionToSynchronizedIntervalsPartVII/filed.md` lines 107–123);
  - SAR §§15–17 (`packages/SimultaneousArithmeticRealization/filed.md` lines 108–131).

  Each states the one-column or unseated form, and none mentions seats, venues or n columns.

### Roadmaps (main and open heads)

`roadmaps grep` with `--limit 100000`, filtered to roadmap paths:
- `initial square` (-i): Subfactors only (squares of a commuting square), which is unrelated.
- `ExistenceOfInitialSquares`, `existence of plans`, `ShaFiniteness/Initial|SF/Initial`,
  `venue law`, `seated`: no hit.
- `palette`: ExchangeableHypergraphs (an enriched palette, which is unrelated).
- `diminishing (returns|marginal)|marginal (value|gain|return)s? .{0,40}submodular|submodular.{0,60}lattice`
  (README only): GraphConnectivityAndFlows 4.1, MatroidOptimization 5.1, CooperativeGames,
  SpectralPointsOfPlacedTensors (#6836) and ContinuousRankLatticesAndFiltrationsPartIII (#7443).
  None states A1's (i) or (ii).
- `logHouse|house of (an|the) (algebraic|matrix)|spectator ring|matrices over (a|the) group (ring|algebra)`:
  CyclotomicPolynomialsAndMahlerMeasure and LinearFormsInLogarithms (the house of an algebraic
  integer). No operator over a group algebra with a cost.
- Main has no folder of that name, and the name is absent from the open-pull-request list and from
  `merge-order/ORDER.txt`.

### Libraries

- Mathlib (at the pin):
  - `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean, theorem
    at line 61; it needs `IsAlgClosed` and characteristic 0);
  - `PadicComplex.isAlgClosed` (NumberTheory/Padics/Complex.lean, instance at line 252);
  - `Submodule.projection` (LinearAlgebra/Projection.lean, def at line 137, in namespace
    Submodule);
  - `NumberField.house` (NumberTheory/NumberField/House.lean).
  - "ubmodular" occurs only in Combinatorics/Matroid/Rank/{ENat, Cardinal} (matroid ranks) and a
    private lemma of Additive/VerySmallDoubling. There is no submodularity on a general lattice.
- Tau Ceti: `Order/Lattice/Submodular.lean`, 15 declarations:
  - `IsSubmodular`, `IsSymmSubmodular`, `isSubmodular_def`, `isSubmodular_const`,
    `isSubmodular_finsetSum`, `apply`, `add`, `comp_latticeHom`, `isMinOn_sup_inf`;
  - `isSublattice_minimizers`, `sub_le_sum_insert_sub`, `union_le_of_insert_le`,
    `eq_card_of_subset`, `nsmul_le_sum_of_le_card_filter_mem`, `sdiff_add_sdiff_le`.

  None states A1(i) or (ii) on a general lattice. `sub_le_sum_insert_sub` (read in full) is the
  finite-set iteration of (ii).
- Neither library has length categories, internal types, stations or weak curves.

## Supplier checks

For each cited supplier section I found its heading in the filed text (board designs) or its README
id (open pull requests), and read the content used.

| Supplier | Sections | Found |
| --- | --- | --- |
| HyperfiniteLengthCategories I, II, III, V | I §§4–7; II §§1–2, 6, 14 (with (f), QN, Cloud, Slack, Ej); III §§2, 4, 7, 9, 10, 12–14, 17 (copair at §10); V §2(d) | yes; V §2(d) defines ready |
| RestrictionSpacesOfStations I, II, III, VI | I §§1, 4–7, 19; II §§1, 2, 4, 6, 7 (mask(f), fly), 13 (MM, booked, bookingNum), 16; III §§9–12 (limit(c), MeshSale, mints); VI §§3, 23, 31 | yes |
| RestrictionToSynchronizedIntervals I, II, IV, VII, VIII | I §§12–18; II §§11, 14; IV §§7–8; VII §§5, 20–24; VIII §§4, 16–21 | yes |
| InternalWeakCurves I, II | I §§3–5; II §§1–4, 7, 9, 12 | yes |
| GlobalAndLocalRegisters I, IV, V | I §14 (marks, groups, wt); IV §§4, 9, 11; V §§10, 16(d) | yes |
| InterpolationAtRetainedPlaces II, III, V | II §§1, 13–15, 19, 28; III §§11, 12, 21, 24–25; V §§15, 19–24, 27 | yes |
| SimultaneousArithmeticRealization I, V | I §§15–17 (17(c): fees and P from Hospitality); V §24 | yes |
| EGF I, VI; VFR I–III; OTM III; SEN II; SNM | EGF §9 (SheetMusic), §14; EGF VI §17; VFR §13, II §3(b), III §18; OTM III §21; SEN II §19; SNM §21 | yes |
| OptimizationAlongIncreasingPaths I–III (issues) | I §§5–6, 11–12, 16–18, 24; II §§4, 6–7, 12–13, 15–18; III §§2, 20–22 | headings read in the issues |
| PressureLawsAndTaggedPackets (#7656) | Conventions (wt_K = 1/n_K, places as ring maps to ℂ_p); 2.1 (WAPI defined there) | yes |
| PressureLawsAndTaggedPacketsPartIII (#8415) | 3.7 (PrismAPI defined there); 3.8; 4.9; its numbering table in Conventions | yes |
| RankAndOrderOfVanishing (#7620) | 4.1 (P(σ); (b) given RH; (c) states P(1/2), not cited) | yes |
| NonstandardExtensionsAndTransfer (#8484) | 5.10(a) (st = 0 exactly at infinitesimal or infinite elements); its map "§n → k.n" (Downstream consumers) | yes |
| ValuationsOfOrderedFields (#8690) | 1.2 (Mathlib's standard part; st(x) = 0 exactly when v(x) ≠ 0) | yes |
| ArithmeticTensorProductFormulaPartX (#8408) | its map "§12(a) is 4.2" (Conventions) | yes |
| ControlledPermutationNetworks (#8661) | 1.1–1.2 | yes (C4) |
| GraphConnectivityAndFlows (main) | 4.1 | yes; A1 absent |

SAR's brief (its G2 table) maps the PL citations of this family to README ids. I reused that map
(brief C5).

## The family's rule on P(1/2) (brief C3)

- `packages/SimultaneousArithmeticRealization/target.md`, G8: no section states `P(1/2)` without
  hypotheses; do not cite RAOV 4.1(c).
- `packages/PressureLawsAndTaggedPacketsPartXII/target.md`, G3 and R4: no unconditional corollary,
  because it would assert the Riemann hypothesis.
- `packages/InterpolationAtRetainedPlacesPartV/target.md`, G3: the six hypotheses stay hypotheses.
- `packages/RestrictionToSynchronizedIntervalsPartVIII/target.md`, C3: the closing statement is
  stated under PrismAPI and WAPI.

The filed §23 is the ShaFiniteness counterpart of RSI VIII §21 with no hypothesis at all, so the
same rule binds it. In the library, `Initial/Seating/Raw.lean` takes `[PrismAPI] [Spectrum.WAPI]`
as variables (OAI26lib, Raw.lean, file line 27), `Initial/Thread.lean`'s `planned` takes the flux
theorem and sheet music (file lines 55–56, 67), and `produce` installs `prismAPI` and
`wapi_of_prism` (Produce.lean, file lines 32–33).

## Sources

### OAI26TSF (M2, paper.pdf at 25d68c0, certified, author-page)

Page markers equal printed pages: the running heads read 84, 128, 500 and 501 at OAI26TSF lines
4137, 6308, 25000 and 25048.
- Definition 5.28 "Operators and their costs": OAI26TSF line 4138, p. 84. A gate permutes the words
  on finitely many addresses, extended by the identity. The cost is st of (1/n)·log⁺ of the largest
  conjugate of an entry. The vertical ring is the group algebra of the gates over the spectator
  ring. This matches the filed §§1–2.
- Theorem 7.2 "Initial square": OAI26TSF line 6330, p. 128. It fixes a Galois field, an integral
  basis and an unramified prime, and its sentence on the weight 1/n_K of each horizontal embedding
  is at OAI26TSF line 6337. This matches the filed Scope, §§5, 14 and 24.
- §20.1 "The arithmetic square over a fixed number field" is at OAI26TSF line 25034 and Construction
  20.1 at line 25035, both p. 500. Lemma 20.2 "The real basic square" is at line 25053, p. 501. In
  its proof:
  - the paragraph "Equal weights for the embeddings above a prime" (OAI26TSF lines 25067–25069)
    divides the weight of each place v above q equally among the [K_v : ℚ_q] embeddings inducing it,
    each getting 1/n_K. This matches the filed §§9, 11 and 24.
  - the paragraph "Rectangular matrices by padding with zeros" (OAI26TSF line 25088) pads to an
    h × h array with h a standard power of two. This matches the filed §§7, 18 and 24.
- The filed main.tex line numbers (l.7237, l.10957, …) are not used. The brief cites printed numbers
  and pages only.

### OAI26lib (openai/math lean/OAI/NumberTheory at 25d68c0, certified, author-page)

- The package key is `ShaFiniteness/Initial/Produce.lean`. I fetched the 39 other files into
  scratch manifests through the sources service, one per file; no per-module key is in the package
  manifest.
- Cart/Cool.lean and Seating/Roll.lean were refused as raw files ("unrecognised file") and read
  through their GitHub blob pages. That extraction does not keep file line numbers, so their filed
  ranges were checked by the declarations named (`bank`, `bank_stripe`, `Shines.prod`,
  `Shines.bank`, `mmn_soon`, `ht_MMN`, `meshSaleN`; `seated`).
- For the other 38 files, file line L is extraction line L + 4. Every filed range lies within its
  file. File lengths: Gate 114, Op/Basic 112, Script 47, Invite 19, Hall 30, Setup 65, Venue 36,
  Play 46, Plans 25, Thread 81, Produce 41, Launch 13, Premiere 38, Tuple 80, Price 57, Charge 128,
  Helm 167, Value 74, Merge 129, Lag 97, Upgrade 65, Palette 210, Filter 79, Forge 115, Plant 36,
  Delivery 28, Paint 43, Tags 57, Seated 38, Signal 87, Boat 45, Roster 23, Raw 76, Film 115,
  Seating/Cool 111, Room 105, Schedule 48, NSA/StdPart 274.
- No file contains `sorry` or an `axiom` declaration (grep of every extraction).
- Spot checks of named lines (file lines):
  - Palette.lean: `proj` at 97, `natural_apply` at 154, `proj_fin` at 192, `panels` at 200, as
    filed;
  - Charge.lean: `charge` at 30; Value.lean: the join rule at 60, as filed;
  - Plans.lean: `Play.Paid` and `Plans` at 19–23. The quantifier order is ∃κ, 10^12 ≤ κ, ∀ setup
    with that κ, ∀ concert, ∃ play over that setup, paid, with an album;
  - Venue.lean: `Panels` and `Venue` at 22–34, with the law
    dim(proj_v image of red)·finrank ℚ K = res(bar)·dim U;
  - Play.lean: `Play` with dock, history, venue and the mask match at 22–31;
  - Invite.lean: `Invites` with i² = −1, n = QN 10^9 and the bound Cloud 6.5·10^8, at 14–17;
  - Roster.lean: `Roster` at 17–21;
  - Raw.lean: `roster` at 48 with the five inputs;
  - Produce.lean: `produce : PNT.Effective ∧ Plans` at 31–39, with the nine steps as filed;
  - Gate.lean: `Gate` is a permutation with some finite I on which it is `Based` (lines 63–65), and
    has a group structure (91);
  - Tags.lean: uses `Embeddings.card` (file line 38).
- Choice sites (brief C6, G1):
  - Script.lean, file lines 31–33: `qExponent := Classical.epsilon …`;
  - Forge.lean, file lines 25–31: `pickMask` with `.choose` and `pick_eq`;
  - Schedule.lean, file lines 19–25, 29, 34, 46: `order`, `allocation`, the panels by `.choose`.

  No file among the 40 uses `qExponent`, `qScalar`, `qpow` or `DivAt` outside Script.lean.

## Routes checked by hand

- §6(b)–(d):
  - pick_s U ⊓ V = pick_s V for V ≤ U by the modular law, since pick_{I∖s} V ⊓ pick_s U ≤
    pick_{I∖s} U ⊓ pick_s U = ⊥;
  - the dimension identity from the union and disjointness clauses;
  - existence and uniqueness of the projection.
- §9(a): the summed set is the single embedding e(i); #I = [K : ℚ] by `Embeddings.card`; and
  wt_K·[K : ℚ] = 1.
- §15(c):
  - K ⊓ j⁻¹(L) = ⊥ × f⁻¹(S) and j(K) ⊔ L = [a, g]⁻¹(S), both inclusions as filed;
  - the spell rule gives height([a, g]⁻¹S) − height(g⁻¹S) ≤ height([a, f]⁻¹S) − height(f⁻¹S);
  - charges subtract height(num A) on both sides.
- §15(d): the copair inequality as the filed chain.
- §18(a): both inclusions (choose c with k(c) = −f(a), d = w − c).
- A1:
  - (i) is submodularity at a ⊔ b and c (join a ⊔ c, meet b);
  - (ii) is (i) at c = a′ ⊔ b;
  - (iii) is the modular law;
  - the check on {∅, {x}, {y}, {x, y}} with f = 0, 1, 1, 1 gives 0 ≤ 1.

I found no error. I did not recheck the T2 routes (§§8(a), 8(c), 11, 13(c), 14(a)–(c), 19, 20), whose
filed status already says the route names the Lean's steps.

## Generality (brief G1–G2)

- G1(a)–(c) come from the three choice sites above. Each is the filed statement for every
  admissible datum, and the library's choice is one instance.
- G2 (§9(a) over every algebraically closed field of characteristic 0) follows from the hypotheses
  of `NumberField.Embeddings.card`.
- I checked why there is no general form without √−1. In `packages/SimultaneousArithmeticRealization/target.md`,
  G4, Uniform needs fields over ℚ(i) (PL XII 4.15(b)). IRP II §1(b)'s stage limits ask a totally
  complex field.

## Suspicious text

None. The filed text holds no instruction to run commands, contact services or change how the job
works. The fetched files are Lean code and a PDF, read as data.

## Open items for the design

- Map supplier ids to README ids as each supplier's README lands (C5, R2). OIP I–III have no brief.
- N1 (to IRP V) and N2 (to ECTP V) are notes for those designs, not commitments of theirs.
- The design checks whether helm_0 equals RSI VII §23's helm (C9).
