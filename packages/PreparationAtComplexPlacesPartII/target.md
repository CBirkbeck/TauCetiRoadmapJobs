Verdict: part-ii
Name: PreparationAtComplexPlacesPartII
Base: PreparationAtComplexPlaces
Owner: none

# Preparation at complex places, Part II: frames and bends, matching of cuts, the coarse and formal tests, snaps, bins and the binary schedule, and localisation of the frames

This was filed as board issue #45486. It is Part II of a three-part roadmap.
- Part I is the open target PreparationAtComplexPlaces (#45485, claimed, no brief yet).
- Part III is the open target PreparationAtComplexPlacesPartIII (#45487, no brief yet).

The design reads the whole filed text in `packages/PreparationAtComplexPlacesPartII/filed.md`. This
brief records the verdict and binds the design to the conventions C1–C11, the general statements
G1–G5 and the notes N1–N4 below. The report
(`reports/TARGET-PreparationAtComplexPlacesPartII.md`) records the searches and the checks.

The most important items:
- **Part II of PreparationAtComplexPlaces.** It continues Part I in one direction:
  - it takes Part I's kits, layouts, workshops, paints, canvases, tapers, prisms and controls;
  - it builds on them the frames of the kit matrices, the two tests, bins and localisation;
  - Part III consumes it.

  No roadmap on main, no open pull request and no board package restates the 23 library files it
  restates.
- **No merge.** Four open targets cite this part by filed number, and none of them restates its
  files:
  - Part III, EllipticJetMatrixKitsPartII and TorsionGridTransferMatrices (Part I);
  - SwitchActivationAndDetectionPartV.

  All four are consumers.
- **C3 (three suppliers exist nowhere).** The filing takes named inputs from three roadmaps that are
  on main nowhere, in no pull request, in no board package and in no board issue of their own:
  - "the roadmap of board systems" (T-b);
  - "the roadmap of flags and Gaussian families" (T-a);
  - ArithmeticSystemsOnShiftedLattices (AS), reached through Part I's convention (C3).

  The design keeps them in prose and in contract paragraphs only, as the family's other briefs do.
- **G1 (no choice in the lens).** The library defines the elliptic lens through a chosen extension
  `extC`, taken by `.choose` (`Arch/Lens.lean`). Localisation holds for every family of
  automorphisms of ℂ that extend the embeddings of the places. The design states it in that form.
  The existence of such a family is DeligneWeightsAndPurity 0.5(ii).
- **G3 (bins on any probability space).** The bound 18·n·m·(r + 3/d) on the probability that two
  bins differ, and the balance of bins, hold on every probability space with a group of
  measure-preserving bijections. Bit words with their gates are one case.
- **R1–R2.** Most suppliers are board designs or filed targets, so the section check reads them as
  UNRESOLVED until they are packaged (sequencing). The acceptance test can state only the elementary
  sections (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development, in its elliptic and abelian
  forms. All files below were read at commit 25d68c0 (report). None contains `sorry` or an axiom.
  - Elliptic: `ShaFiniteness/Arch/{Params, Frame, Bend, Match, TestOp, Snap, Pattern, Bin,
    Schedule, Lens, Flow}`.
  - Abelian: `ShaAV/SF/Arch/{Params, Frame, Bend, Match, TestOp, Snap, Pattern, Bin, Schedule,
    Lens, Flow}`.
  - Also `RankCircuits/Glaze/Ruler`.
- It builds directly on Part I's objects and continues them in the same direction:
  - the archimedean kit with its localisation, records and twisted tests (Part I §1(a)–(b), (e));
  - action data and dyadic sizes (§1(c)), layouts (§1(d)), workshops (§1(f));
  - TwoWay, Tri and Eligible (§1(g)); paints, canvases, tapers, prisms, meshes and Sharp
    (§3(a), (d), (g)–(i));
  - inflations and controls (§4(a), (c)).

  Part I restates `Jets/ArchKit`, `Arch/Test`, `Arch/{Paint, Canvas, Taper, Prism, Mesh, Holes,
  Control, …}`. This part restates none of them.
- Part III cites this part's §1(a)–(e), §2(a)–(c), §3(c)–(e) and §4(b)–(c). So the three parts form
  one line of supply, I → II → III.
- The name is free: `roadmaps grep` finds no "PreparationAtComplexPlaces" on main or at any open
  head; it is absent from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from
  `scratch/board-packages-index.txt`.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report, "Searches").
- *PreparationAtComplexPlaces* (#45485, Part I) restates the Part I files listed above. It cites
  Parts II and III only in its scope and its source list, and on no Needs line. Part I is a
  supplier.
- *PreparationAtComplexPlacesPartIII* (#45487) restates recipes, descent and the seed:
  `Tape/Blocks` and `Arch/{Interface, Recipe, Fresh, …, Gaussian, …, Seed, Descent, Proof}`. It cites
  `Arch/Params` only for the scales, through this part's §1(a). It cites this part 34 times by
  filed number. It is a consumer.
- *EllipticJetMatrixKitsPartII* (#45533) cites §1(c) and §2(b)–(c). It uses the bend of a frame at
  a station with raw part 1. It is a consumer.
- *TorsionGridTransferMatrices* (Part I, #45534) cites §1(b), §1(c), §2(b) and §2(c). It is a
  consumer.
- *SwitchActivationAndDetectionPartV* (#45543) cites §2(c): testO is Rat, Tri and fl-diagonal. It
  restates fog (N2). It is a consumer.
- *IndexBoundsOnSubquotients* (design #45379) §14(b) has "frames" and a "probe" coordinate. These
  are other objects (C8).
- *Libraries.* Neither Mathlib nor Tau Ceti has operators over a group algebra of gates, frames,
  snaps of torus grids with an exceptional edge, bins, the binary schedule, or localisation of
  matrices at complex places.
  - Mathlib has the one-coordinate circle norm of a grid point, `AddCircle.norm_div_natCast`. Tau
    Ceti has the torsion of `AddCircle`: `AddCircle.natCard_torsionBy`, `isAddCyclic_torsionBy`.
    Both are comparisons for 2.3(a)–(b).
  - Mathlib has the total complexity of a number field with a primitive root of unity of order
    above 2: `IsPrimitiveRoot.nrRealPlaces_eq_zero_of_two_lt` with
    `NumberField.nrRealPlaces_eq_zero_iff`. It is cited in 2.4(a).

**What this roadmap owns.** These are the filed layers, in the filed order, which the dependencies
force. §2 is the kit frames of §1(c). §3(d) needs the snaps of §3(b) and the orbits of §3(c). §4
needs §1(b)–(c) and §2(b)–(c).
1. *Parameters, frames and the two tests* (§§1–2):
   - scales and fitting predicates;
   - frames, their bends and tests, validity and eligibility;
   - kit frames; bends of cuts and of meshes; matching of cuts;
   - validity and band bounds of the kit frames; the workshop frames;
   - goodness, eligibility, diagonality, triangularity and the ports of testF and testO.
2. *Grids, bins and localisation* (§§3–4):
   - strips and rulers on ℤ/m;
   - snaps of torus grids with the edge count 18·n·m·(r + 1/d);
   - orbits and patterns;
   - balanced bins with the bound 18·n·m·(r + 3/d), and the rounded shift;
   - the binary schedule of 2n·k pattern steps;
   - total complexity and the lenses; localisation of every kit frame at every complex place;
   - the flow of the formal test on coarse probe blocks.

**Headlines.** The part has no headline of its own, as filed. Everything is used by Part III, and
§§1(c), 2(b)–(c) by the matrix-kit roadmaps. The statements of general interest are:
- the edge count of snaps (2.3(b));
- the bin bound in the form of G3 (2.3(d′));
- the binary expansion of G5 (2.3(e));
- localisation for every extension family (G1, 2.4(b)).

The roadmap's headline is Part III §6(c). Its manuscript counterpart is M2 Theorem 25.5
"Measurement and preparation" (p. 547), a comparison.

**Imported by name and section, never restated.**
- Part I, by filed number (C4): Conventions (C1)–(C3), §1(a)–(g), §3(a), (d), (g)–(i), §4(a), (c).
- ExistenceOfInitialSquares 1.1–1.3 (design #45324): gates, operators, Pure, Integral, Bdd,
  logHouse, cost, Good, Rat, rank, scripts.
- IndexBoundsOnSubquotients 3.14(a) (design #45379): ports.
- The elliptic data:
  - EllipticCurveEnvironments 1.1, 3.10(c), 4.11 (design #43078);
  - EllipticCurveTorsorPoints 1.1(a) (design #43338);
  - EllipticCurveTorsorPointsPartV 1.1(a)–(b) (design #43348).
- The abelian data: AbelianTorsorPointsPartV 1.1 (design #45465) and AbelianTorsorPointsPartVI 1.1,
  1.2(a)–(b) (design #45463).
- DeligneWeightsAndPurity 0.5(ii) (main).
- In words (C3): T-a, T-b, and AS through Part I (C3).

**Not in this roadmap.**
- The localisation clause `loc` of the kits. It is a field of the kit, proved where the kits are
  built: in EllipticJetMatrixKits for the elliptic form, and from the localisation of the interface
  in TorsionGridTransferMatrices for the abelian form. Those roadmaps consume this part, so they are
  named only under Downstream consumers (C7).
- Recipes, descent and the prepared flag (Part III).
- The archimedean kit, layouts, tests and workshops themselves (Part I).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), 1.2 (§2); Layer 2 = 2.3
    (§3), 2.4 (§4). If a check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.2, with a
    table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
    whose minor id is n, and give a table from every filed §k(x) to its place.
  - New clauses:
    - G3 is 2.3(c′) and 2.3(d′), read before (d), whose (i), (iii) and (iv) become its cases;
    - G5 is the first statement of 2.3(e), before the schedule;
    - G1, G2 and G4 are conventions or clauses of 2.4(a)–(b), 1.1(c) and 2.4(a), with no new letter.
  - Consumers cite filed ids:
    - Part III: §1(a)–(e), §2(a)–(c), §3(c)–(e), §4(b)–(c);
    - EllipticJetMatrixKitsPartII: §1(c), §2(b)–(c);
    - TorsionGridTransferMatrices: §1(b)–(c), §2(b)–(c);
    - SwitchActivationAndDetectionPartV: §2(c).
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages
    (running heads read on pp. 546, 552, 558). The pages:
    - §25 begins p. 545; Definitions 25.1 and 25.3, p. 546;
    - Definition 25.4 and Theorem 25.5, p. 547;
    - §25.2, p. 548, with (25.5) on p. 549;
    - §25.3, p. 550, with (25.8) on p. 552;
    - §25.5 and Definition 25.12, p. 558; §25.6, p. 559.
  - The filed `l.` numbers are lines of the manuscript's TeX source. They are never README locators.
  - Every filed comparison with M2 that the brief relies on was checked against the PDF (report):
    - the coarse test at d ≍ P^(.05/g), J ≍ n·s·L^5;
    - the formal test at d = D, J ≍ n·s·P^C/D², k ≍ n·s·L², with a fixed finite list of arcs;
    - the score r0·i/k with r0 = 64·C0;
    - the controlled transfer S⁻¹VU⁻¹S.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line.
    Every filed `file:line` lands on its declaration (report).
- **C3. Named inputs from roadmaps that exist nowhere.**
  - T-b, T-a and AS are named inputs, written as the filing writes them: contract paragraphs headed
    "Taken, not restated", with the library files as locators. They are never cited on *Needs:*
    lines. The sections whose filed Needs line names them say so in prose.
  - What each provides here:
    - *T-b (board systems):*
      - inflation along a port, with its laws (products, ofMatrix, subports; unit, integral and
        bounded when the matrix is);
      - block(b, i) and the coefficients of products with blocks;
      - products of Good operators are Good, with cost at most the sum;
      - tapes with their cuts, the action t.act (multiplicative on Rat), motion(g), Cheap, Sp and the
        register structure;
      - the gauge (r0, tilt, bucket and the bucket inequality, `Gauge/Tilt.lean`);
      - standardness of a hyperfinite element of a standard finite set (N1).
    - *T-a (flags and Gaussian families):*
      - the uniform probability on bit words and its invariance under gates;
      - local maps and DependsOn;
      - registers with their gate map;
      - balanced maps: kept by gates, products on disjoint bits, and the constant-probability
        criterion (`Flags/Balanced.lean`).
    - *AS:* gap and dist of a rank lattice (its §2(a)), taken through Part I's convention (C3) with
      the stage vocabulary.
  - Two filed "named inputs" are not named inputs and are written out:
    - "An integral operator of finite support with Bdd(ν·c), c ≥ 0 standard, is Good(ν) of cost at
      most c" follows from the definitions of ExistenceOfInitialSquares 1.2(b): Good is finite
      support, integral and logHouse ≼ ν; cost is st(logHouse/ν). It is a one-line T1 step citing
      1.2(b).
    - "A square matrix over a field is a unit iff its rank is full" is Mathlib:
      `Matrix.rank_of_isUnit`, `Matrix.mulVec_surjective_iff_isUnit`,
      `Matrix.mulVec_surjective_iff_rank_eq_card`.
- **C4. Part I and the other board suppliers are cited by filed number.**
  - Part I (#45485) has no brief yet. Every Part I clause this part cites was found in Part I's
    filing with the content taken here (report):
    - (C1) the nonstandard universe;
    - (C2) gates and operators;
    - (C3) ports, named inputs and the stage vocabulary, with "a bijective map induces a
      len-preserving lattice isomorphism of cuts";
    - §1(a) LocParams and Localizes; §1(b) TorGood, FormalGood and ArchKit; §1(c) action data,
      upDy and Sized; §1(d) layouts; §1(e) the tests; §1(f) workshops; §1(g) safe, TwoWay, Tri
      and Eligible;
    - §3(a) paints; §3(d) canvases; §3(g)(ii)–(iv), (vi) tapers; §3(h)(i), (iv) prism and mesh;
      §3(i)(ii), (iv) Sharp;
    - §4(a) coefficients of inflations; §4(c) controls.
  - Under the family convention these are Part I 1.1(a)–(g), 3.3(…), 4.4(a), (c). If Part I's
    design renumbers, this design follows it (N3).
  - The elliptic and abelian suppliers and ExistenceOfInitialSquares / IndexBoundsOnSubquotients
    are board designs with the same convention (their briefs' C1). Cite them signed, in
    `layer.section` form.
  - The section check reports them UNRESOLVED until they are content pull requests. That is
    sequencing, not a defect. Never cite them bare to pass.
- **C5. Total complexity is a hypothesis of 1.1(d)–(e).**
  - The Lean takes `[IsTotallyComplex K]` as a class argument in `Arch/Bend` and `Arch/Match`.
    2.4(a) proves it for action data.
  - 1.1(d)–(e) state "K totally complex" as a hypothesis, and 1.1's *Needs:* line does not cite
    2.4(a) (no forward edge). A prose pointer says that 2.4(a) discharges it.
- **C6. Choice.**
  - The one choice site in the restated files is `extC` (`Arch/Lens.lean`, `.choose` of the
    collection's `extend_pair`). It is replaced by G1.
  - upDy is Part I's (opaque in the Lean). This part uses only its specification: x ≤ upDy(x) ≤
    2·max(1, x), a power of 2.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named
  in a Scope sentence as a supplier. So the following are named only there:
  - Part III, EllipticJetMatrixKits(PartII), TorsionGridTransferMatrices;
  - SwitchActivationAndDetectionPartV, TateShafarevichFinitenessPartII and TateShafarevichFiniteness;
  - the filed "roadmap that builds the elliptic / abelian matrix kits".

  EllipticJetMatrixKitsPartII and TorsionGridTransferMatrices cite this part, so naming them as
  suppliers would close a cycle.
- **C8. One name per object.** A Notation table fixes the following names against their homonyms:
  - *frame* (1.1(c)), against:
    - IndexBoundsOnSubquotients 3.14(b), an internal factor onto Λ(n, T);
    - M2's frame [D]*b_ref^(Jd²/D²) (§25.1, p. 546), a section of a line bundle;
    - the frames of GeometryOfPositiveForms and of QuadraticDistanceLattices.
  - *probe*: Part I's port, the same object, against IndexBoundsOnSubquotients 3.14(b) and
    HyperfiniteLengthCategories' probes.
  - *edge* (2.3(b)), against EllipticCurveTorsorPoints 1.1(c), maps into {−1, 0, 1}.
  - *orbit* (2.3(c)), against Mathlib `MulAction.orbit`.
  - *flow* (2.4(c)), against Mathlib `Flow` (`Dynamics/Flow.lean`).
  - *bin*: two in this part, the ruler bins of 2.3(a)(v) and the bins of 2.3(d). Name them apart.
  - *lens*: the abelian lens is AbelianTorsorPointsPartVI 1.2(b)'s; the elliptic one is defined
    in 2.4(a).
  - *match*, against graph matchings.

  `Suggested.lean` reuses no declaration name of the collection (`Frame`, `Flow`, `snap`, `edge`,
  `Orbit`, `Pattern`, `bin`, `schedule`, `Localized`, …) and no Mathlib name.
- **C9. The acceptance test.** The part has no headline, and frames, tests, matching and
  localisation are not statable at the pins:
  - operators over K[Gate] are ExistenceOfInitialSquares';
  - the hyperreals are HyperfiniteLengthCategories';
  - action data and kits are Part I's;
  - tapes are T-b's.

  `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd data:
  - (1) 2.3(a)(i)–(iii): strips in `ZMod m` (a `Finset` image), their count, and the two
    floor-quotient lemmas;
  - (2) 2.3(a)(iv): m·‖`ZMod.toAddCircle` x‖ = |x.valMinAbs| for x : ZMod m, m ≥ 1, and its
    2n-coordinate sup form;
  - (3) 2.3(b): snaps of `Fin (2n) → ZMod d` to level m | d, the edge set, agreement off the edge
    for the sup circle distance, and #edge(r) ≤ d^(2n)·18·n·m·(r + 1/d) for r ≥ 0;
  - (4) 2.3(d′) (G3): on a probability space with measure-preserving bijections, the bin bound
    18·n·m·(r + 3/d). The design may take e = id and note the projected case;
  - (5) 2.3(e) (G5): the binary expansion in an additive commutative group, and its grid form P(0,
    0) ⟹ P(2n·k, id) for D ≤ 2^k;
  - (6) 2.4(a) (G4): a number field containing a square root of −1 is
    `NumberField.IsTotallyComplex`;
  - (7) 1.1(b): the standard core of the fitting theorem, an inequality of reals (L ≥ 1, ν > 0,
    ν·a ≤ j ≤ 2ν·a, k ≤ 2ν·w and the LocFits clauses give L·(10νw + (j + k)L) ≤ ε³R²·j·d²).
- **C10. Statuses as filed.**
  - Definitions have no status. §1(a), (c)–(e) are T2; §1(b) is T1 for the theorem and the lemma
    and T2 for the three fitting statements; §2(a)–(c) are T1 given their named inputs; §3 is T1;
    §4(a) is T1 given DeligneWeightsAndPurity 0.5; §4(b)–(c) are T2.
  - G1–G5 are T1, by the filed routes.
  - Triage re-derived the following routes against the library and found no error (report):
    - §1(b), the fitting chain to 14νL²w ≤ 20νL²w;
    - §3(b), the edge count 2n·d^(2n−1)·9m(dr + 1);
    - §3(d)(iii), via edge(r + 2/d);
    - §3(e), the binary induction and 2n·k steps;
    - §4(c), the price inequality, with 4P^(C+44A) ≤ D²L², r0/rows ≤ blur/2 and r0 ≥ 2;
    - §1(a), the variance gap, asymptotically in both forms.
- **C11. Filed wording to align.**
  - "ι : Γ → G_D". EllipticCurveTorsorPointsPartV 1.1(b) writes ι : Γ → E[D], the D-torsion, which
    is G_D on T² through the theta model.
  - "the arena has i ∈ K with i² = −1" is EllipticCurveTorsorPointsPartV 1.1(b) as written. In the
    abelian form, AbelianTorsorPointsPartVI 1.2(b) asks that −1 be a square in K.
  - "TateShafarevichFiniteness", the end goal, is named in Downstream consumers prose only (C7).

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C10). The exceptions are what C3 takes in words and what G1–G5 generalise. The filed text states
them; they are not repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory` at commit 25d68c0. E is `ShaFiniteness/`, A is `ShaAV/SF/`.

| Target | Filed | Content | Status | Library (E; A the same file names, V-suffixed declarations) |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(e) | scales and their bounds; LocFits / LocFitsV and fitting; frames, gates, bend, test, validity, eligibility, kit frames; bends of blocks, cuts and meshes; matching and the two gap bounds | (a), (c)–(e) T2; (b) T1/T2 | `Arch/Params.lean` (`rows_bounds`, `cells_bounds`, `seedGrid_dvd`, `variance_gap`, `LocFits`, `seed_fits`, `fek_fits`, `formal_fits`, `LocFits.loc`, `LocFits.loc_one`; A: `LocFitsV`, `Sized.dyadic_atTop`); `Arch/Frame.lean` (`Frame`, `Valid`, `bend`, `test`, `coeff_test`, `Valid.eligible`, `tor_eq`, `formal_eq`); `Arch/Bend.lean` (`bend_block`, `bend_bijective`, `twist_block`, `gap_twist`, `bend_mesh`, `bend_glue`); `Arch/Match.lean` (`Match`, `Match.gap_taper`, `Match.gap_raw`) |
| T2 | §2(a)–(c) | validity and band of the kit frames; workshop frames; testF, testO: Good, Eligible(l.safe), diagonality, Tri, on the pool / port | T1 given named inputs | `Arch/TestOp.lean` (`tor_valid`, `formal_valid`, `formal_band`, `frameF_valid`, `frameO_valid`, `frameO_band`, `testF_eligible`, `testF_diag`, `testO_eligible`, `testO_diag`, `testO_tri`, `testO_onPort`) |
| T3 | §3(a)–(e) | strips and rulers; snaps, edges and their count; orbits, patterns, layout patterns; bins, balance, the bin bounds, rounded shifts; the binary schedule | T1 | `RankCircuits/Glaze/Ruler.lean` (`strip_count`, `peel`, `span_div`, `grid_distance`, `rim_count`, `rim_near`); `Arch/Snap.lean` (`snap_add`, `snap_eq`, `snap_dist`, `agree_off_edge`, `edge_card`, `agree_via_snap`); `Arch/Pattern.lean` (`Orbit`, `project`, `Pattern`, `pos_dist`, `layout_pos`); `Arch/Bin.lean` (`Orbit.bin_balanced`, `Orbit.prob_ne_bin`, `Pattern.prob_ne_bin`, `rounded_bin`, `rounded_joint_iff`); `Arch/Schedule.lean` (`schedule`, `coarse_orbit`; A `scheduleV`) |
| T4 | §4(a)–(c) | total complexity and the lenses; localised frames, inflation, the kit frames localised; flow of frameO.raw and testO on coarse probe blocks | (a) T1; (b), (c) T2 | `Arch/Lens.lean` (the `IsTotallyComplex` instance, `lens`, `Localizes.inflate`, `Nearby`, `Localized`, `localized_tor`, `localized_formal`; A: `LocalizesV.weaken`); `RankCircuits/EC/Extend.lean` (`extend_pair`); `Arch/Flow.lean` (`Flow`, `fund`, `depth`, `frameO_flow`, `testO_flow`) |

### General statements beside the filed ones (principle 3)

- **G1. Lenses and localisation for every extension family** (a convention of 2.4(a)–(b)).
  - For an elliptic action datum, an *extension family* e = (e_v) assigns to each infinite place v
    of K an automorphism e_v of ℂ that agrees on K with v's embedding (Mathlib
    `NumberField.InfinitePlace.embedding`). lens_e(v) is the action of e_v on T² through the theta
    model (EllipticCurveEnvironments 3.10(c)).
  - Statement: 2.4(b)(ii) holds for every extension family, with Nearby and localised read through
    lens_e.
  - A separate clause states that an extension family exists, by DeligneWeightsAndPurity 0.5(ii)
    with E = ℂ and k = K, countable as a number field. It is not a definition.
  - Route: the filed one. Part I's Localizes holds at every automorphism of ℂ (Part I §1(a)). The
    matrix of wet(raw) at v (Part I §3(a)) is the image of raw under v's embedding, which e_v
    extends. So the passage of the filed route applies at e = e_v.
  - The filed form is e = `extC`, a choice. The abelian lens is a field of the arena and needs
    nothing.
- **G2. Frames over any script and any finite point type** (a convention of 1.1(c)).
  - A frame over a script (K, S, ν) (ExistenceOfInitialSquares 1.3(a)) with points in a standard
    finite type X is an internal map point : S → X together with an operator raw.
  - 1.1(c)(i)–(ii) and the identities of 1.1(d) for blocks and for t.act hold verbatim, for g :
    X → Gate.
  - Route: the filed one. G(d) enters only through the finiteness of the range of g (Good of the
    bend) and Part I §4(c).
  - The filed frames of level d for D are X = G(d) over D's script. EllipticJetMatrixKitsPartII's
    bends at stations with raw part 1 are instances.
- **G3. Orbits and bins on any probability space** (2.3(c′), (d′)).
  - Let (Ω, μ) be a probability space and Γ a group of measurable μ-preserving bijections of Ω. A
    measurable x : Ω → G(D) is a Γ-orbit at level m | D if for every q ∈ G(m) some γ ∈ Γ has
    x∘γ = x + inc(q).
  - (c′) Then snap_m∘x is uniformly distributed on G(m). So is snap_m∘project(e)∘x, for every
    additive automorphism e of Tor (filed (c): e keeps G(D) and commutes with inc).
  - (d′) If x is a Γ-orbit at level d, m | d, and y : Ω → G(D) is measurable with |e(x w) − e(y w)|
    ≤ r for every w, then μ{bin_m(x) ≠ bin_m(y)} ≤ 18·n·m·(r + 3/d).
  - Route: the filed one. Of words it uses only two facts, and both hold on (Ω, μ) by measure
    preservation and finite additivity:
    - gates preserve prob;
    - a map into a finite set all of whose values have the same probability is uniform.

    Locality enters the filed (i) only because T-a's notion "balanced" includes it. The uniform
    distribution of (c′) and the bound of (d′) do not use it.
  - The filed (d)(i), (iii) and (iv) are the case of bit words, prob and gates (T-a). The joint
    balance of (d)(v) uses disjoint bit sets and stays as filed.
- **G4. Total complexity** (2.4(a), first sentence).
  - Every number field containing an element i with i² = −1 is totally complex.
  - Route: i is a primitive fourth root of unity, since i² = −1 ≠ 1. Then
    `IsPrimitiveRoot.nrRealPlaces_eq_zero_of_two_lt` with `NumberField.nrRealPlaces_eq_zero_iff`.
  - The filed statement is the case K = D.K, with the arena's i (EllipticCurveTorsorPointsPartV
    1.1(b); AbelianTorsorPointsPartVI 1.2(b)).
- **G5. Binary expansion** (2.3(e), first statement).
  - Let A be an additive commutative group, α a type and P a property of pairs (n′, f) with n′ ∈ ℕ
    and f : α → A. Suppose P(n′, f) gives P(n′ + 1, f + b·t) for every t ∈ A and every b : α → ℤ
    with |b| ≤ 1.
  - Then P(n′, f) gives P(n′ + k, f + m·t) for every m : α → ℕ with m < 2^k.
  - Grid form: P(0, 0) gives P(2n·k, id) on G(D) = (ℤ/D)^(2n) when D ≤ 2^k.
  - Route: the filed one, by induction on k with m = 2⌊m/2⌋ + (m mod 2).
  - The library's lemmas are private (`binary`, `binary_grid`, A `binary_gridV`). Mathlib's
    `Nat.binaryRec` is a comparison.

No other filed statement is a special case of a more general one that the sources support:
- the constants 18, 3/d, 14 ≤ 20 and 2n·k are route outputs;
- the scales of 1.1(a) and 2.4(c) (fog, width, blur, rows, cells, fund, depth) are the
  construction's parameters, not restrictions of a theorem;
- the strips, snaps and edges are already stated for every m | d and every dimension n.

## Suppliers

**On main.**
- DeligneWeightsAndPurity 0.5(ii): an embedding of a countable subfield of an algebraically closed
  field of cardinality 𝔠 extends to an isomorphism onto ℂ. It is used for 2.4(a) and G1, with E = ℂ.

**On the board** (signed `layer.section` citations; UNRESOLVED until packaged, C4).
- PreparationAtComplexPlaces (Part I, target #45485): (C1)–(C3), 1.1(a)–(g), 3.3(a), (d),
  (g)–(i), 4.4(a), (c).
- ExistenceOfInitialSquares (design #45324): 1.1–1.3.
- IndexBoundsOnSubquotients (design #45379): 3.14(a).
- EllipticCurveEnvironments (design #43078): 1.1, 3.10(c), 4.11.
- EllipticCurveTorsorPoints (design #43338): 1.1(a), where D = 2^(100Bt) = P^B.
- EllipticCurveTorsorPointsPartV (design #43348): 1.1(a)–(b).
- AbelianTorsorPointsPartV (design #45465): 1.1, where D = 2^(stride·t) = P^B.
- AbelianTorsorPointsPartVI (design #45463): 1.1, 1.2(a)–(b).
- None of them cites this part, so there is no cycle. Part I names Parts II and III only in its
  scope and source list.

**Through Part I** (not cited directly): HyperfiniteLengthCategories (merge order 528), for the
nonstandard universe.

**Named inputs described in words** (C3; not in the merge order; filed nowhere): T-b, T-a, AS.

**Libraries** (all present at the pins, report).
- Mathlib:
  - `Matrix.rank_of_isUnit`, `Matrix.mulVec_surjective_iff_isUnit`,
    `Matrix.mulVec_surjective_iff_rank_eq_card` (2.2(a), C3);
  - `NumberField.IsTotallyComplex`, `NumberField.nrRealPlaces_eq_zero_iff`,
    `IsPrimitiveRoot.nrRealPlaces_eq_zero_of_two_lt` (2.4(a), G4);
  - `ZMod.valMinAbs`, `ZMod.toAddCircle`, `AddCircle.norm_div_natCast`, `AddCircle` (2.3(a)–(b));
  - `MeasureTheory.MeasurePreserving`, `MeasureTheory.IsProbabilityMeasure` (G3).
- Tau Ceti: comparisons only, `AddCircle.natCard_torsionBy` and `AddCircle.isAddCyclic_torsionBy`.

**Additions.** None. The filing asks no supplier for an addition. N1 records a fact that
HyperfiniteLengthCategories' design does not state.

**Notes for other designs.**
- **N1 (for HyperfiniteLengthCategories' package and the eventual triage of T-b).**
  - The named input "a hyperfinite element of a standard finite set is standard" is the collection's
    `RankCircuits/MW/StdFinite.lean` (`surj`: std is onto the standard internal type of a finite
    type).
  - NonstandardExtensionsAndTransfer 1.2 (PR #8484, merge order 527) states the ultrapower form,
    "finite sets are not enlarged".
  - HyperfiniteLengthCategories 3.6(c) states internal finiteness but not this, so a clause there
    would give it an owner.
  - Until then it stays a named input of T-b, as filed.
- **N2 (for SwitchActivationAndDetectionPartV's design).** Its Notation restates fog = L^(−1/10)
  from `Arch/Params.lean`. It should cite this part's 1.1(a) for fog and the other scales.
- **N3 (for Part I's design).** This part cites Part I by filed number, including the convention
  (C3) (stage vocabulary; bijective maps keep gaps), §3(h)(iv) (prism, mesh and the stability of
  Cheap Sp cuts) and §4(c) (controls with their coefficient formulas). If Part I renumbers, it should
  give a table.
- **N4 (for EllipticJetMatrixKitsPartII and TorsionGridTransferMatrices).** Under G2 the frames are
  defined over any script, with points in a standard finite type. The bends at stations they use are
  instances.

## Consumers

Name these only under Downstream consumers (C7).
- **PreparationAtComplexPlacesPartIII** (#45487): §1(a)–(e), §2(a)–(c), §3(c)–(e), §4(b)–(c).
- **EllipticJetMatrixKitsPartII** (#45533): frames and validity (§1(c)), the workshop frames
  (§2(b)), testF and testO (§2(c)).
- **TorsionGridTransferMatrices** (Part I, #45534): §1(c), §2(b)–(c), and LocFitsV at lvl(∗)
  (§1(b)) for d_F < D.
- **SwitchActivationAndDetectionPartV** (#45543): testO is Rat, Tri and fl-diagonal (§2(c)).
- Through Part III's class (Part III §6(c)): TateShafarevichFinitenessPartII (#45545), and
  TateShafarevichFiniteness (main), the family's end goal.

Merge order: after Part I, ExistenceOfInitialSquares, IndexBoundsOnSubquotients,
EllipticCurveEnvironments, EllipticCurveTorsorPoints(PartV) and AbelianTorsorPointsPartV–VI. It goes
before Part III, EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices and
SwitchActivationAndDetectionPartV.

## Sources

Both sources are in `packages/PreparationAtComplexPlacesPartII/sources.toml`, under the keys of the
family's other briefs. The service fetched each from the authors' repository at commit 25d68c0
(licence class author-page, Apache-2.0; machine-written, not refereed) and certified it. No text is
missing, and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §25 from p. 545; Definitions 25.1, 25.3 p. 546; Definition 25.4, Theorem 25.5 p. 547; §25.2 p. 548, (25.5) p. 549; §25.3 p. 550, (25.8) p. 552; §25.5, Definition 25.12 p. 558; §25.6 p. 559 | the comparisons opening §§1–4 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the files and declarations of the Final targets. Located, read, not restated: `ShaFiniteness/{ActData, Jets/ArchKit, Gauge/Tilt, Flags/Balanced, Op/Inverse}`, `ShaAV/SF/Jets/ArchKit`, `RankCircuits/MW/StdFinite` | the routes, read as text |

- No book or paper is cited, and none is needed.
- DeligneWeightsAndPurity 0.5 is a roadmap on main. It is not a source.

## Risks

- **R1. Three suppliers exist nowhere (C3).**
  - T-b, T-a and AS are not filed. The following rest on their notions:
    - the operator facts behind 1.1(c)–(e) and 1.2;
    - tapes and cuts in 1.1(d)–(e);
    - balanced maps and registers in 2.3(c)–(e);
    - the gauge in 2.4(c).
  - The design can be written now with them in words, as the filing does. A reviewer may ask for
    owners. A later filing may rename what C3 takes (N1).
- **R2. Board-only suppliers (C4).**
  - Part I is a filed target with no brief. Its numbering is the filing's, and a renumbering by its
    design moves this part's citations (N3).
  - The other eight suppliers are board designs, several of them blocked. The section check
    reports UNRESOLVED and the merge order cannot place the part until they are packaged.
  - This is sequencing, and it is settled by waiting, not by restating their sections here.
- **R3. The acceptance test is partial (C9).** Only the elementary sections and G3–G5 are statable at
  the pins. The rest needs four roadmaps' carriers: operators over K[Gate], hyperreals, action
  data and kits, and tapes.
- **R4. Choice (C6).** `extC` is a choice definition. G1 states localisation for every extension
  family, with existence as a separate clause. Consumers that fix a lens must fix a family.
- **R5. Words (C8).** frame, probe, edge, orbit, flow, bin, lens and match collide with other
  objects. The Notation table fixes them, and `Suggested.lean` must avoid Mathlib's `Flow`.
- **R6. Unrefereed sources.**
  - The library and the manuscript are machine-written and unrefereed. The manuscript is a
    comparison only.
  - The 31 library files read contain no `sorry` and no axiom.
  - Located but not read: `Op/{PortCoeff, Block}`, `Jets/Pool` and `Arch/{Control, Mesh, Prism,
    Taper, Transport}`, which are Part I's, and `HeckeWeil/AR`, which is AS's. They are not restated
    here.
