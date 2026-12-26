Verdict: part-ii
Name: SwitchActivationAndDetectionPartIII
Base: SwitchActivationAndDetection
Owner: none

# Switch activation and detection, Part III: the eye that specialises operators at one finite place, and the budget of fees

Filed as board issue #45541. It is Part III of a six-part roadmap. Part I (SwitchActivationAndDetection, #45539) and
Part II (#45540) are claimed targets with no brief yet. Parts IV–VI (#45542–#45544) are available targets.

The design reads the whole filed text in `packages/SwitchActivationAndDetectionPartIII/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C12, the general statement G1 and the notes N1–N4 below. The report
(`reports/TARGET-SwitchActivationAndDetectionPartIII.md`) records the searches and the checks.

The most important items:
- **Part III of SwitchActivationAndDetection.** It continues Parts I and II in the one direction they point. It takes
  Part I's gates and routes and Part II's safe and valid operators, local approximation, tracks, systems of folded
  squares and gauges. It supplies Parts IV–VI. No roadmap on main, no open pull request, no board package and no other
  open target restates its 23 library files.
- **No merge.** Every open target that names this part is a consumer:
  - SwitchActivationAndDetection IV (#45542) cites §1(a), (e), (g), (l) and §2(a), (c);
  - SwitchActivationAndDetection V (#45543) cites §1(a), (g), (j), (k) and §2(a)–(g);
  - SwitchActivationAndDetection VI (#45544) cites §2(a)–(b);
  - TateShafarevichFinitenessPartII (#45545) cites §2(a)–(b), the target menu and the account in both forms.

  GaussianFamiliesOfFlags (#46258, #46259), filed today, is the filing's "roadmap of flags and Gaussian families". It
  is a supplier and names no file of this part.
- **G1 (no hypothesis on ram).** The stamp's number ram = 6·t·diffLog/a is never negative, so §1(i)–(j) hold without
  the filed hypothesis ram ≥ 0. The collection proves diffLog ≥ 0 but still carries the hypothesis.
- **C11 (unused inputs).** The filing takes five inputs that no route of this part uses: Part I's superadditivity
  (S), PreparationAtComplexPlaces Part I §2(d)(ii), PreparationAtComplexPlaces Part III §1(c)–(d), the centre of an
  embedding (LocalDifferentsThroughEmbeddings §9), and finite-step flags with spreads. They are not *Needs* edges.
- **R1–R3.** The section check will read most suppliers as UNRESOLVED until they are packaged. That is sequencing.
  The objects of this part live in the board systems, which no roadmap owns yet. So `Suggested.lean` states only
  elementary cores (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development, in elliptic and abelian forms. All files were
  read at commit 25d68c0 (report). None contains `sorry`, `admit`, an axiom or a definition by choice.
  - §1: `ShaFiniteness/Activation/{Eye, EyeMore, Negative, Iris, Parallax, Night, Inertia, Rental}` and
    `ShaFiniteness/Chi/Burst`.
  - §2, elliptic: `ShaFiniteness/Slots` and `ShaFiniteness/Activation/{Account, Budget, Eligible, Voucher, Interest}`.
  - §2, abelian: `ShaAV/SF/Activation/{Account, Voucher, Interest}`.
  - Located for the forms taken, not restated: `ShaFiniteness/{Scale, Gauge/Basic, Gauge/Ramp, Gauge/Tilt,
    Gauge/Proof, FS/Board, FS/Plate, FS/Full, FS/Menu, Jets/Arena, Jets/MatrixKit, Activation/Fresh, Activation/Safe,
    Activation/Route, Chi/Track}`, `RankCircuits/Square/Stamp`, `RankCircuits/DeskTheory/Band`,
    `RankCircuits/Place/{Frobenius, API}`.
- It builds directly on Parts I and II of the same roadmap:
  - Part I §3(a): gates and routes;
  - Part II §1(f): the spectral action of the vertical action;
  - Part II §1(g): safe and valid operators, divisibility, local approximation, block-constancy;
  - Part II §1(i): tracks; §1(k): systems of folded squares; §1(l): the gauge, G(r), B, extra r and g.OK.

  Both parts name Part III as the next part, and Parts IV–VI take what it adds. The direction of supply is
  I → II → III → IV–VI, as the filed scope says.
- The roadmap's headlines are in Parts I, V and VI (filed scope). This part has no headline of its own. Its final
  targets are its sections, which the consumers above use.
- The name is free. `roadmaps grep` finds "SwitchActivation" neither on main nor at any open head. The name is absent
  from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from `scratch/board-packages-index.txt`
  (empty today). On the board only this package and the issues above name it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *Parts I, II, IV, V, VI of this roadmap* restate other files (their issues list them). Their file sets are disjoint
  from this part's. Part V names `Voucher`, `Budget`, `Eligible:224`, `Slots` and `Interest` only "for the forms
  taken". Part IV defines its own "dawn eye" as an instance of the eye of §1(a). So they are consumers.
- *GaussianFamiliesOfFlags* (#46258 Part I, #46259 Part III) restates `Flags/*` and `HeckeWeil/AR/*`. It plans the
  maps of flags that the iris uses (Push, Grade, Embed, induced maps). It plans no file of this part. It is a
  supplier.
- *PreparationAtComplexPlaces I–III*, *TensorizationAndEdgeCollisions I–II*, *EllipticCurveTorsorPointsPartV*,
  *AbelianTorsorPointsPartV–VI*, *ExistenceOfInitialSquares* and *LocalDifferentsThroughEmbeddings* own the inputs
  named in Suppliers. None restates a file of this part. PreparationAtComplexPlaces III lists this part among its
  consumers.
- *TateShafarevichFinitenessPartII* (#45545) takes the target menu and the account, in both forms, from §2(a)–(b),
  as named inputs of its access step. It is a consumer.
- *Near words, other objects* (C8):
  - PlacesAndFreshTiltsPartII (#45871) specialises generic cuts at a place of a strict coherent category (folder
    `BSD/RADCOM`);
  - MinimalCostLifts (#45556) has bars between views of a length category (folder `RankCircuits`);
  - SpecializationToCommonQuotients II–III (#45915, #46087) transfer cuts at nodes (folder `RankCircuits`).

  None has boards, eyes, plans or vouchers.
- *Libraries.* Neither Mathlib nor Tau Ceti has boards, plates, local towers, branch operators, eyes, ramps, fee
  coordinates or vouchers. Mathlib has the module-theoretic shadow of §1(b)–(d): `Submodule.mapQ` with `mapQ_comp`,
  `mapQ_id`, `mapQ_zero` and `mapQ_pow`. The bar here is an object of a stage, not a quotient module, so that is a
  comparison, not a route. The routes apply only these library facts:
  - Mathlib `Real.add_one_le_exp`, for §2(a);
  - Mathlib `NumberField.Embeddings.card` with `PadicComplex.isAlgClosed`, for the weights of §2(g);
  - Mathlib `Finset.expect`, `MeasureTheory.integral_map` and `MeasureTheory.integral_fintype`, for §2(d), (g).

**What this roadmap owns.** The two filed sections, in the filed order. Neither uses the other: §2 takes from §1
only the convention of a finite place, which is PressureLawsAndTaggedPacketsPartIII's (T-f). Both are leaves that
Parts IV–VI need, so they form one layer of two sections (C1).
- *1.1, the eye: specialisation of operators at one finite place* (§1(a)–(l)):
  - the eye, its bar and its specialisation map, with the ring laws, vanishing and congruence at the precision;
  - traces, film and gain with the transfer of gain;
  - the iris of a flag and its behaviour under warps and routes;
  - parallax, masks and block offsets;
  - the night eye of a full plate;
  - the left inverse and the gain along inertia;
  - turns, bijectivity, low rank and fees of matrix actions on a full plate;
  - bursts, which give tracks;
  - G1 as the new clause 1.1(m).
- *1.2, the budget of fees* (§2(a)–(g)):
  - the activation and thin slots and the target menu;
  - the account in its two forms;
  - the plan with its marks, requests, ramps, ticket and bill;
  - eligibility of the plan's ramps and the opening bound;
  - vouchers, their existence, and the account they give;
  - the patch of a finite set of primes and the interest bound.

**Imported by name and section, never restated.**
- SwitchActivationAndDetection (Part I) §3(a), and SwitchActivationAndDetectionPartII §1(f), (g), (i), (k), (l): by
  filed number (C3).
- GaussianFamiliesOfFlags (#46258), filed parts, by filed number (C3).
- PreparationAtComplexPlaces 1.1(c), (f), (g), 2.2(a)–(c), 4.4(d).
- TensorizationAndEdgeCollisions 1.1(a)–(b).
- EllipticCurveTorsorPoints 1.1(a); EllipticCurveTorsorPointsPartV 1.1(b)–(c), 1.2.
- AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a).
- ExistenceOfInitialSquares 1.3(a)–(c).
- LocalDifferentsThroughEmbeddings 3.8(c).
- PressureLawsAndTaggedPacketsPartIII, Conventions; PressureLawsAndTaggedPackets, Conventions (R_K).
- NonstandardExtensionsAndTransfer 5.10 (merge order 528).
- In words (C3): the board systems (T-d), ArithmeticSystemsOnShiftedLattices (AS) and the unfiled parts of
  GaussianFamiliesOfFlags.

**Not in this roadmap.**
- The specialisation of the manuscript's charged tower. The eye's bar is lat/tail for a given family of bases. Neither
  the library nor this part compares it with the charged bar of M2 Lemma 26.5 (as filed, §1(e) Manuscript).
- Boards, plates, local towers, fee coordinates, ramps, gauges with their eligibility and openings, and the stage
  calculus. They are taken from the board systems in words (C3).
- The dawn eye and the activation itself (Parts IV–V), and the uses of the account in readiness (Part VI).
- Superadditivity of the pairing, recipes and calibration, and the leakage bound of PreparationAtComplexPlaces 2.2(d)
  (C11).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), 1.2 (§2). Clause letters and roman items stay
    as filed. The Conventions say once that "§k(x)" is clause (x) of the section whose minor id is k.
  - The layer is named by its mathematics, for example "Local specialisation at one finite place, and the budget of
    fees". The README says that 1.2 uses nothing of 1.1, so neither order is forced. The filed order is kept.
  - If the design prefers one layer per topic, number 1.1 and 2.2 (minor id still the filed §) and give a table.
  - New clause: G1 is 1.1(m).
  - Consumers cite filed ids, and none may move:
    - SwitchActivationAndDetection IV: §1(a), (e), (g), (l), §2(a), (c);
    - SwitchActivationAndDetection V: §1(a), (g), (j), (k), §2(a), (b)–(f), (e), (g);
    - SwitchActivationAndDetection VI: §2(a)–(b);
    - TateShafarevichFinitenessPartII: §2(a)–(b).
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages: running heads were
    read on pp. 516, 533, 563, 566, 572, 573 and 574. The pages:
    - Definition 21.2 "Grids of scales" (p. 516);
    - Definition 23.3 "Degree bounds at a grid position", with (23.2)–(23.3) (p. 533);
    - Definition 26.2 "Switch" (pp. 563–564); its lightness condition is on p. 564;
    - the unnumbered paragraphs of Section 26 before Lemma 26.5, which are those of §26.2 "The degree of a flag under
      transport and specialization" after Definition 26.4 (pp. 565–566);
    - Lemma 26.5 "Specialization through the charge" (p. 566);
    - §26.5 "The degree loss at ramified primes" and Lemma 26.9 "Degree before charging" (p. 572), with the proof on
      pp. 573–575. The 2R_q-Lipschitz local index gain is on p. 573, and the bound O(µL² + µP^(−A*)) on p. 574.
  - The filed `l.` numbers are lines of the TeX source. For example, the filed l.27184 for Lemma 26.5 sits at line
    28318 of the service's text of the PDF. They are never README locators.
  - Every filed comparison with M2 was checked against the PDF (report):
    - H_p = ⌈4ns⌉ and the depth of p^(H_p) in Lemma 26.5;
    - the integral of (23.2) over [−r0, 2C0] and its third term at −4C0, against the Lean's band (−4C0, 2C0];
    - "good" meaning u_s ≤ 21 in Definition 21.2;
    - the lightness Σ_q R_q·Pr(u involved) ≤ P^(A*) in Definition 26.2;
    - the two terms of the total gain difference in the proof of Lemma 26.9.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line. Every filed
    `file:line` of the 23 restated files lands on its declaration (extraction line = file line + 4; report).
- **C3. Named inputs.**
  - *SwitchActivationAndDetection Parts I and II.* These are claimed targets with no brief. Cite them by filed number
    in the bare form, as PreparationAtComplexPlacesPartII's brief cited its Part I before that part had a brief:
    - Part I §3(a): gates g is multiplicative, good and rational; route g x is the warp by its bijective action;
    - Part II §1(f): `BAction.specAction`, the vertical action as a spectral action (used in §1(h));
    - Part II §1(g): Safe, Valid, DivAt and Valid.scale; closure of valid operators under +, ·, −, 0, 1 and finite
      sums; Local, BlockConst and the local approximation (`Local.crt`, `Local.approx`);
    - Part II §1(i): Matches, Track and the track criterion (used in §1(l));
    - Part II §1(k): systems of folded squares, menus, slots, views (used in §1(l));
    - Part II §1(l): gauges, g.J, G(r), B, extra r, g.OK (used in §1(j) and §2).

    When their briefs land, follow their tables. If they renumber, this design follows.
  - *GaussianFamiliesOfFlags (T-a), filed Part I (#46258).* Cite it by filed number:
    - Conventions (F): the flag class [FlagTheory] and F(L);
    - §1(c): basis lattices (bounded sublattices);
    - §2(a)(1)–(3), (5): maps contracting gaps (Push), graded maps (Grade), graded embeddings (Embed), the induced map
      of flags;
    - §2(c)(1), (12): the cuts of the induced map and dist² ≤ c·dist²;
    - §2(e)(3): an induced map that multiplies dist² exactly by its factor commutes with ∔ (used in iris_block);
    - §2(f)(3): a graded map contracts gaps, that is, every Grade is a Push.
  - *GaussianFamiliesOfFlags, unfiled parts (T-a in words).* Its Part I announces them. They stay contract paragraphs
    headed "Taken, not restated", with library files as locators, never on *Needs:* lines:
    - block decompositions with flag z of scores on the blocks, b.add x z, Fits, fits_add, add_eq_cadd and add_add
      (direct decompositions, `Direct/Metric.lean`), used in §1(h).
  - *T-d (board systems) and AS (ArithmeticSystemsOnShiftedLattices).* Neither is on main, in an open pull request, in
    a board package or in a board issue (searched, report). Each is written as the filing writes it, in contract
    paragraphs, never on *Needs:* lines:
    - T-d: stages and full stages, objects, arrows, len, gap, images and ranges, Stable; weighted curves with Sound and
      unit 1; boards and plates over a stamp with families of bases, local towers (lattices, down, cut, windows, idx),
      the reduction P.red, the hot action P.hot, power, enf and base, the carrying of reductions, the plate's Fee
      relation, capacity and the separated bundle; Full plates; the stamp's numbers ram, err and lo (`FS/Plate.lean`,
      `FS/Board.lean`); branch operators, branch actions, branches and their projectors; menus generated by a set of
      stamps; the budget coordinates Fee D with Valid for a menu; ramps, their order, thresholds and eligibility,
      openings, slack, the tilt, C0, r0 and buckets (`Gauge/*`); tapes with views and guards, histories and rush
      (TapeTheory); the plate's flow.
    - AS: flags of a flags presentation with cut, len, dist, gap, ∔ and the cut calculus.
  - When a part of GaussianFamiliesOfFlags or of T-d is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Citation table.**

  | Filed (Part III's text) | README citation |
  | --- | --- |
  | Part I §3(a); Part I Conventions (S) | SwitchActivationAndDetection §3(a) (bare); (S) not cited (C11) |
  | Part II §1(f), (g), (i), (k), (l) | SwitchActivationAndDetectionPartII §1(f), (g), (i), (k), (l) (bare) |
  | (T-a) Push, Grade, Embed, basis lattices, flag class | GaussianFamiliesOfFlags (F), §§1(c), 2(a), (c), (e)(3), (f)(3) (bare) |
  | (T-a) block decompositions, Fits, b.add | in words (C3) |
  | (T-a) Simple, SimpleOn, spread, levels; clip of a Gaussian flag | not cited (C11) |
  | (T-b) PCP I §1(c), (f), (g); §2(a)–(c); "operators on ports (§4)" | PreparationAtComplexPlaces 1.1(c), (f), (g); 2.2(a)–(c); 4.4(d) |
  | (T-b) PCP I §2(d)(ii) at s = 0; PCP III §1(c)–(d) | not cited (C11) |
  | (T-b) ECTP V §§1–2 (arenas, hot primes, switches, lightness) | EllipticCurveTorsorPointsPartV 1.1(b)–(c), 1.2 |
  | abelian arenas, switches, parameters (filing silent, C5) | AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a); AbelianTorsorPointsPartV 1.1 |
  | (T-c) TEC I §1(a)–(b) | TensorizationAndEdgeCollisions 1.1(a)–(b) |
  | (T-f) LDTE §9, §9(c) | not cited (C11) |
  | (T-f) PLTP III Notation (finite places, Unram, diffLog) | PressureLawsAndTaggedPacketsPartIII, Conventions; diffLog ≥ 0 and its vanishing: LocalDifferentsThroughEmbeddings 3.8(c) |
  | ρ = rdLog D.K ≥ 0 in slack (T-d) | R_K of PressureLawsAndTaggedPackets, Conventions; R_K = Σ diffLog ≥ 0: LocalDifferentsThroughEmbeddings 3.8(c) |
  | scripts, D.lift, the scalar q^e, per-branch DivAt (T-d) | ExistenceOfInitialSquares 1.3(a)–(c) (for every exponent, its G1(a)) |
  | u, t, X, P, h, L, A (ECTP I §1(a)) | EllipticCurveTorsorPoints 1.1(a) |
  | std, st (T-d) | NonstandardExtensionsAndTransfer 5.10 |
  | ASL §§2, 9, 11, 12 | in words (AS) |

  - Every supplier clause in this table was found in its owner's brief or filing with the content taken (report).
  - The board-only suppliers follow the board's bare form on *Needs:* lines while their designs are not on main or in
    a content pull request: `PreparationAtComplexPlaces 2.2; TensorizationAndEdgeCollisions 1.1`. Prose keeps "§".
  - PressureLawsAndTaggedPacketsPartIII (#8415) and PressureLawsAndTaggedPackets (#7656) are open pull requests, in
    the merge order at 559 and 62. NonstandardExtensionsAndTransfer is in the merge order at 528.
- **C5. Elliptic and abelian forms.**
  - One statement per twin, with the abelian differences named, as filed:
    - AccountV over ParamV and ActDataV;
    - VoucherV over WorkshopV, whose plan is a Plan over u.base, its field fine obtained by the collection's tactic
      lemmas, with mesh_large stated separately;
    - interestV and interest_sumV over the abelian arena and SwitchV.
  - The filing names no abelian supplier. The design adds them on the *Needs* lines of 1.2(b), (f), (g):
    AbelianTorsorPointsPartV 1.1 (ParamV and u.base), AbelianTorsorPointsPartVI 1.2(b)–(c) and 1.3(a) (abelian
    arenas, hot primes, light families, switches), and the abelian forms of PreparationAtComplexPlaces 1.1(c), (f)
    (ActDataV, WorkshopV).
  - Slots, the plan and its eligibility are one file each, used by both forms (`Slots`, `Budget`, `Eligible`).
  - A Relation line per record names the two Lean files. The design must not merge the two forms into one statement
    with a parameter the library does not have.
- **C6. Choice.**
  - The 23 restated files define nothing by choice. `choose` appears only as a tactic inside the proofs of
    `left_inverse` (Inertia) and `clears` (Rental). `open Classical` serves the decidability of `see`'s case split
    and of the ifs of `interest`.
  - `account` takes a family of vouchers, one for every q, as an argument. The existence of a voucher is the separate
    instance `Nonempty (Voucher d q)`. The design states both as filed: "for every family v of vouchers, account v is
    an account" and "a voucher exists". It defines no chosen family (statement hygiene: no `.choose` in a definition).
  - `see` is defined by cases with value 0 when the hot action does not preserve the lattice (filed "junk value").
    The README states it so, and every theorem about `see` assumes Valid, as filed.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named in a Scope
  sentence as a supplier. The following are named only there: SwitchActivationAndDetection IV–VI,
  TateShafarevichFinitenessPartII, and TateShafarevichFiniteness (main), the family's end goal.
- **C8. One name per object.** A Notation table fixes these names against their homonyms:
  - *eligible*: two different predicates meet in this part. The matrix-kit predicate Eligible of
    PreparationAtComplexPlaces 1.1(g) is used in §1(k). The eligibility of a ramp (six fields, T-d) is used in §2.
    Write "kit-eligible" and "ramp-eligible", or one sentence fixing them;
  - *turn*: the turn of an eye (§1(k)), against the turn of a tape in Part I (Part V's issue makes the same point);
  - *bar*: lat/tail of an eye, against the charged bar [0, P] of M2 and the bars between views of MinimalCostLifts;
  - *slot*: a stamp (§2(a)), against the slot of a folded square (§1(l), Part II §1(k));
  - *band*: the band of a stamp, against the interval (−4C0, 2C0] of §2(c);
  - *fee*: a fee functional (TensorizationAndEdgeCollisions 1.1(b)), against the budget coordinates Fee D (T-d), the
    fee of a ramp, and the Fee relation of bundles in §1(k);
  - *bill*: the bill of a plan or an account, against the bounded bills of TensorizationAndEdgeCollisions;
  - *opening*: Opening C f (§2, head), against the openings of ramps (T-d);
  - *gain*: idx of the tower restricted to a cut, against the manuscript's local index gain g_L;
  - *track*: Part II's tracks, which §1(l) produces;
  - *trace*: the cut of the bar cut out by a reduction, against Mathlib's `LinearMap.trace`;
  - *safe*, *Valid*, *Local*, *BlockConst*: Part II §1(g)'s, not new;
  - also *eye, iris, film, night, parallax, burst, plan, account, voucher, ticket, mark, request, thinner, patch,
    fringe, interest*, which are new here.

  `Suggested.lean` reuses no declaration name of the collection (`Eye`, `see`, `trace`, `film`, `gain`, `iris`,
  `night`, `Turn`, `Plan`, `Account`, `Voucher`, `bill`, `ticket`, `interest`, `actSlot`, `targetMenu`, …) and no
  Mathlib name.
- **C9. The acceptance test.** No statement of this part is statable at the pins as filed. Each needs the board
  systems (T-d), the flag class (GaussianFamiliesOfFlags) or the nonstandard universe. `Suggested.lean` states, over
  Mathlib only, with no `set_option` and no sorry'd data, the elementary cores that the routes reduce to:
  - (1) 1.2(a), the width bounds: 0.05 ≤ 1 − exp(−0.1) ≤ 0.1.
  - (2) 1.2(e), the mark bound: for N ∈ ℕ, L > 0 and x ≤ y,
    min(N, ⌈N·L·y⌉₊) − min(N, ⌈N·L·x⌉₊) ≤ N·L·(y − x) + 1, in ℝ.
  - (3) 1.2(g), the weights of a patch: for a number field K, a finite set I of primes and f : (Σ r ∈ I, K →+* ℂ_[r])
    → ℝ, the sum of f(r, w)/[K : ℚ] over the patch equals Σ_(r∈I) of the mean of f(r, ·) over the embeddings
    K →+* ℂ_[r]. (Mathlib `NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`, `Finset.expect`.)
  - (4) 1.2(g), the closing arithmetic: for L ≥ 10^90 and Q ≥ 6, 30·10^20·L² + 6/Q ≤ L³.
  - (5) G1, its core: for every number field K, prime q and reals t, a > 0,
    0 ≤ 6·t·(−log‖(disc K : ℂ_[q])‖)/(a·[K : ℚ]).

  The eye, the plan and the voucher are stated in the README and in the `Suggested.lean` module docstring, in prose
  only.
- **C10. Statuses as filed.**
  - Definitions and structures have no status: the eye, see, film, gain, iris, night, Turn, actSlot, thinSlot,
    targetMenu, Account, Plan with mark, request, thinner, band, ramp, fee, ticket and bill, Voucher, patch, fringe,
    interest.
  - 1.1(a)–(e), (g), (j) are T1. (f) is T1 with idx_gap T2. (h) is T2 with Grade.dist_push_sq_of_inf T1. (i), (k),
    (l) are T2.
  - 1.2(a), (g) are T1. (d) is T2 with pieces_le T1. (e) is T2 with Plan.opening T1. (f) is T2.
  - G1 is T1.
  - Triage recomputed the following against the library and found no error (report):
    - 1.1(d), the factorisation hot A = power·hot Q with Q = lift(q^(−precision))·A;
    - 1.1(e)–(f), the length identities of map_trace, gap_trace and gain_transfer;
    - 1.1(i), lo(k) = k/b − err for k ≥ 0 and the precision (d + max(ram, 0) + err)·b, so lo ≥ d + ram;
    - 1.1(j), A = G(0)·X·B with (Σ C_r·extra r)·A = 1 from B·G(0) = 1 and G(0)·B = 1;
    - 1.2(a), both bounds;
    - 1.2(d), 21·L³ ≤ L⁴ for L ≥ 21;
    - 1.2(e): the six eligibility conditions with 4C0 + 1 ≤ r0/4 = 16·C0, N ≥ 4, n·scale·L·r0 ≤ g.J and
      2(L·r0 + 1) ≤ P^(100A); the opening, with 6·10^20·(L/10^30)·2·L² = 1.2·10^(−9)·L³;
    - 1.2(g), 30C0·L² + 6/P^A ≤ L³.
  - The filed route of 1.2(a) uses e^(−s) ≤ 1 − s + s²/2 for the lower bound. That is true. The route can also use
    Mathlib `Real.add_one_le_exp` twice: 1 − e^(−0.1) ≥ 1 − 1/1.1 ≥ 0.05. The collection uses b ≤ 2a instead.
- **C11. Inputs the filing takes that no route uses.** Neither the README nor a *Needs* line cites these:
  - Part I's superadditivity (S) (filed (T-e));
  - PreparationAtComplexPlaces 2.2(d)(ii), the bound for capped flags with close cuts (filed (T-b));
  - PreparationAtComplexPlacesPartIII §1(c)–(d), recipes and calibration (filed (T-b));
  - LocalDifferentsThroughEmbeddings 3.9, the centre of an embedding and the comparison of absolute values (filed
    (T-f)). Only Part II §1(g)'s proximity applies it, and this part takes §1(g)'s conclusions;
  - finite-step flags, Simple, SimpleOn, spreads, levels and the clip of a Gaussian flag (filed (T-a)).

  The filing's "Taken" paragraph is shared with the family's other parts, so it lists them. Leaving them out keeps
  the supply edges to those that sequencing needs. PreparationAtComplexPlacesPartIII's brief lists this part as a
  consumer of its §1(c)–(d). That consumer line is now spurious, and harmless (N3).
- **C12. Readings the design must keep.**
  - *Internal hypotheses.* map_iris_flag's hypothesis on the coefficients is the internal (transferred) form of
    a(b y) ≤ a(b x) + d, b being an internal map of the rows. The README says so once. The filed text drops the ★.
  - *The target menu.* targetMenu is generated by thinSlot q f for every rational q and every rational f > 0,
    f > 1 included, which is not thin relative to actSlot q. "All thin slots" in the filed (a) means these
    stamps. Countability and membership do not depend on it.
  - *Side conditions.* Those closed by the collection's arithmetic tactic are not written (T2, as filed). The Notation
    records once that L ≥ 10^90, r0 = 6.4·10^21 ≤ L and P^(100A) = 2^(100t·100A) with L = 100·t·log 2 imply each.
  - *Bursts at unramified primes.* §1(l) assumes Unram(D.K, p). The route needs it: at an unramified prime the
    plate's enlarged lattice is its base, which splits at w. The consumers apply it at the prime of an arena, which
    is unramified by EllipticCurveTorsorPointsPartV 1.1(b). This is not a good-primes restriction of a general
    statement, and the design keeps it as filed.

## Final targets

Each filed clause is a final target at the filed generality, with the filed hypotheses and status (C10). The
exceptions are what C3 takes in words, what C11 drops and what G1 adds. The filed text states them; they are not
repeated here. Library locators are files and declarations under `lean/OAI/NumberTheory` at commit 25d68c0. E is
`ShaFiniteness/`, A is `ShaAV/SF/`.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | the eye (nine fields), lat, tail, bar, cls, trace, Valid; see with its junk value; see_cls, ext_cls; see of products, differences, sums, 1, 0, finite sums, commuting pairs; vanishing and congruence at the precision | T1 | E `Activation/Eye.lean` (`Board.Eye`, `see`, `see_cls`, `ext_cls`, `see_mul`, `see_sub`, `see_add`, `see_one`, `see_zero`, `see_sum`, `see_commute`, `see_eq_zero`, `see_congr`) |
| T2 | §1(e) | len_trace, trace ⊤ = ⊤, trace ⊥ = ⊥, monotonicity; map_trace_le, map_trace, len_range_le; projectors; bijectivity from a left inverse and from a local safe inverse | T1 | E `Activation/Eye.lean` (`len_trace`, `trace_top`, `map_trace_le`, `map_trace`, `len_range_le`), `Activation/EyeMore.lean` (`trace_bot`, `trace_mono`, `map_trace_projector`, `range_projector`, `see_bijective_of_left_inverse`, `see_bijective`) |
| T3 | §1(f) | the index as a gap; film, gain; gain_eq, gain_le, map_film_le, gap_trace, gain_transfer | T1 (idx_gap T2) | E `Activation/Negative.lean` (`Tower.Sub.idx_gap`, `film`, `gain`, `gain_eq`, `gain_le`, `map_film_le`, `gap_trace`, `gain_transfer`) |
| T4 | §1(g) | safe gates are valid and seen bijectively; trace is a Grade of factor depth; iris, its cuts, the distance bound, warps, unwarps and routes | T1 | E `Activation/Iris.lean` (`valid_gates`, `sees_gates`, `grade`, `iris`, `cut_iris`, `dist_sq`, `iris_warp`, `iris_unwarp`, `iris_route`) |
| T5 | §1(h) | parallax for a Grade preserving the meets of two flags; traces of ranges of projectors and masks; map_trace_mask; map_iris_flag; iris_block; dist_iris_block | T2 (first statement T1) | E `Activation/Parallax.lean` (`Grade.dist_push_sq_of_inf`, `trace_inf_range`, `valid_mask`, `trace_mask`, `map_trace_mask`, `map_iris_flag`, `iris_block`, `dist_iris_block`) |
| T6 | §1(i) | enf_deep; the night eye of a full plate | T2 | E `Activation/Night.lean` (`Plate.enf_deep`, `Plate.night`) |
| T7 | §1(j) | the left inverse; gainAt; gainAt_can_le; gain along inertia | T1 | E `Activation/Inertia.lean` (`Board.Eye.left_inverse`, `Plate.gainAt`, `gainAt_can_le`, `gainAt_inertia`) |
| T8 | §1(k) | bijectivity on a full stage; on a full plate: eligible and pure bijectivity, low rank by branch, in sum and uniformly, the fee of a clearing action; turns of an eye, turn, eligible_turn | T2 | E `Activation/Rental.lean` (`BAction.act_bijective`, `Plate.Full.eligible_bijective`, `pure_bijective`, `branch_low`, `low`, `low_uniform`, `clears`, `Board.Eye.Turn`, `turn`, `eligible_turn`) |
| T9 | §1(l) | bursts give a track of the flow of the slot at w | T2 | E `Chi/Burst.lean` (`FS.track`) |
| T10 | §2 head, §2(a) | ramps, order, thresholds, ramp-eligibility, Fee D, fee functionals, Opening (taken, T-d, written out); actSlot with its width and nu, the bounds 0.05 ≤ nu ≤ 0.1, thinSlot, thinness, targetMenu, countability, membership | (a) T1; head definitions | E `Slots.lean` (`actSlot`, `actSlot_ell`, `actSlot_width`, `actSlot_nu`, `actSlot_nu_bounds`, `thinSlot`, `thinSlot_thin`, `targetMenu`, `targetMenu_countable`, `thinSlot_mem`, `actSlot_mem`); located: E `Gauge/Ramp.lean` (`CoreStamp`, `Gauge.Ramp`, `Ramp.Eligible`, `slack`, `Opening`) |
| T11 | §2(b) | the account, elliptic and abelian | definitions | E `Activation/Account.lean` (`Account`); A `Activation/Account.lean` (`AccountV`) |
| T12 | §2(c)–(d) | the plan (nine fields); mark, request, thinner, band, ramp, fee, ticket, bill; bill_congr, monotonicity, measurability, integrability, ticket_isFee, bill_isFee, pieces_le | (d) T2, pieces_le T1 | E `Activation/Budget.lean` (`Budget.Plan`, `mark`, `request`, `thinner`, `thinner_spec`, `band`, `Plan.ramp`, `Plan.fee`, `Plan.valid`, `Plan.ticket`, `Plan.bill`, `bill_congr`, `monotone_mark`, `measurable_request`, `integrable_request`, `Plan.integrable`, `ticket_isFee`, `bill_isFee`, `pieces_le`) |
| T13 | §2(e) | eligibility of the ramp at x > −4C0; ratio_bounds; mesh_large, mesh_small; the opening bound | T2 (opening T1) | E `Activation/Eligible.lean` (`mark_diff_bound`, `col`, `col_mono`, `col_edge`, `mark_diff_div`, `col_ramp`, `padding`, `Plan.l_eq`, `Plan.eligible`, `Plan.ratio_bounds`, `Plan.opening`, `Plan.mesh_large`, `Plan.mesh_small`) |
| T14 | §2(f) | vouchers and their existence; plan; account; abelian: VoucherV, existence, mesh_large, plan over u.base, accountV | T2 | E `Activation/Voucher.lean` (`Activation.Voucher`, the `Nonempty` instance, `Voucher.plan`, `Activation.account`); A `Activation/Voucher.lean` (`VoucherV`, the `Nonempty` instance, `VoucherV.mesh_large`, `VoucherV.plan`, `accountV`) |
| T15 | §2(g) | patch, patch_sum, patch_adequate; fringe, interest, interestA, interestB, expect_interest, interest_sum; abelian interestV, interest_sumV | T1 | E `Activation/Interest.lean` (`Script.patch`, `patch_sum`, `patch_adequate`, `fringe`, `interest`, `interestA`, `interestB`, `expect_interest`, `interest_sum`); A `Activation/Interest.lean` (`fringeV`, `interestV`, `interest_sumV`) |

**What a reader takes away** (no headline; the consumers' anchors):
- *The specialisation is a ring map on valid operators* (1.1(b)–(d)). For an eye E of a board P at a finite place v,
  see is additive and multiplicative on operators valid at v for E's safe subgroup, with see 1 = id. It vanishes on
  a valid operator divisible at v to E's precision, so two valid operators congruent to the precision are seen
  alike. Comparison: M2 Lemma 26.5 (p. 566), first assertion.
- *Gain along inertia* (1.1(j), with G1). On a full plate, for a gauge with g.OK and the hypotheses filed, the
  canonical gain of every cut V exceeds the gain of the gauged input by at most ram·gap(V, G(0)Z). Comparison: M2
  Lemma 26.9 (p. 572), the 2R_q-Lipschitz local index gain in its proof (p. 573).
- *The account* (1.2(b), (f)). Every family of vouchers gives an account whose bill at q is a fee functional, depends
  only on the coordinates valid for the target menu, and is at most 1 on every opening of constant C with
  10^30·C ≤ L. A voucher exists at every q.
- *The interest bound* (1.2(g)). For every finite set I of primes, the weighted sum of the interest over the patch of
  I is at most scale q·L³. Comparison: M2 Definition 26.2 (pp. 563–564) and the proof of Lemma 26.9 (p. 574).

### General statements beside the filed ones (principle 3)

- **G1. ram is never negative** (1.1(m)). For a stamp s (thickness t > 0, band 0 < a < b), a script D and a prime q,
  ram(s, D, q) = 6·t·diffLog(D.K, q)/a ≥ 0.
  - Consequences, each a primed form of a filed clause:
    - (i′) the night eye of 1.1(i) has precision (d + ram + err)·b;
    - (j′) gainAt_can_le holds for every full plate P and finite place v, with no hypothesis on ram;
    - (j″) gainAt_inertia holds with the same hypotheses as filed except ram ≥ 0.
  - Route: diffLog(D.K, q) ≥ 0 (LocalDifferentsThroughEmbeddings 3.8(c); the collection's `diffLog_nonneg` in
    `RankCircuits/Place/API.lean`), with t > 0 and a > 0 (the stamp's fields). Then max(ram, 0) = ram, and
    the filed clauses apply with their hypothesis discharged.
  - The filed clauses stay final targets as filed. The collection's `gainAt_can_le` and `gainAt_inertia` take
    `0 ≤ s.ram D v.1` as an argument, and its `night` writes max(ram, 0). The filed text itself already notes
    "ram ≥ 0".

No other filed statement is a special case of a more general one that the sources support:
- the eye, traces, gain and the iris are stated for every board, every eye, every family of bases and every finite
  place; the left inverse for every finite index set; parallax for every Grade;
- §1(l) is at unramified primes because its route needs it (C12);
- the plan's constants (64 divides N, P^(100A) ≤ N·slack, the band (−4C0, 2C0], 10^30·C ≤ L) are the construction's
  parameters, not restrictions of a theorem;
- interest_sum holds for every finite set of primes, and patch_sum for every function on finite places;
- the module-theoretic shadow of 1.1(b)–(d) is Mathlib's (`Submodule.mapQ`); the bar is not a quotient module (Scope).

## Suppliers

**Same roadmap, claimed targets with no brief** (bare form; C3).
- SwitchActivationAndDetection (Part I, #45539): §3(a), gates and routes.
- SwitchActivationAndDetectionPartII (#45540): §1(f), (g), (i), (k), (l).

**On the board, designs with a brief** (signed `layer.section` citations; UNRESOLVED until packaged, C4).
- PreparationAtComplexPlaces (Part I, design #45826): 1.1(c) action data, 1.1(f) workshops and their existence,
  1.1(g) the matrix-kit predicates (Eligible, Low, Clears, At, Involved); 2.2(a) spectral blocks and block flags,
  2.2(b) containment, 2.2(c) warps; 4.4(d) bijectivity of kit-eligible operators. With the abelian forms (C5).
- TensorizationAndEdgeCollisions (Part I, design #45786): 1.1(a) scale, 1.1(b) fees on ℝ^B and their closure.
- EllipticCurveTorsorPoints (design #43338): 1.1(a), the parameter and its numbers.
- EllipticCurveTorsorPointsPartV (design #43348): 1.1(b) arenas (exc with Σ diffLog ≤ L²), 1.1(c) hot primes and
  light families, 1.2 switches (the field light).
- AbelianTorsorPointsPartV (design #45465): 1.1, abelian parameters and u.base.
- AbelianTorsorPointsPartVI (design #45463): 1.2(b)–(c) abelian arenas, hot primes and light families; 1.3(a)
  abelian switches.
- ExistenceOfInitialSquares (design #45324): 1.3(a)–(c), scripts, the scalar powers and DivAt at an embedding.
- LocalDifferentsThroughEmbeddings (design #43302): 3.8(c), diffLog ≥ 0, vanishing at unramified primes and
  R_K = Σ diffLog (used in 1.2(g) and G1). Its 3.9 is not cited (C11).

**Open pull requests and the merge order.**
- PressureLawsAndTaggedPacketsPartIII (#8415, merge order 559): Conventions, finite places (p, v), Unram, diffLog.
- PressureLawsAndTaggedPackets (#7656, merge order 62): Conventions, R_K (= rdLog in slack).
- NonstandardExtensionsAndTransfer (merge order 528): 5.10, standard part (st) and std.

**On the board, filed targets with no brief** (bare form; C3).
- GaussianFamiliesOfFlags (#46258): Conventions (F); §1(c); §2(a)(1)–(3), (5), (c)(1), (12), (e)(3), (f)(3).

**Named inputs described in words** (C3; not in the merge order):
- T-d (board systems) and AS, which exist nowhere;
- the unfiled part of GaussianFamiliesOfFlags on direct decompositions (block flags, b.add, Fits).

**Cycle check.** None of these suppliers names this part on a *Needs* line:
- PreparationAtComplexPlaces I and TensorizationAndEdgeCollisions I name it only among their consumers;
- PreparationAtComplexPlacesPartIII also lists it as a consumer (of §1(c)–(d), which C11 drops), and this part takes
  nothing from Part III;
- Parts I and II of this roadmap name it only by title as a later part.

**Libraries** (all present at the pins, report).
- Mathlib:
  - `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`), for 1.2(a) and C9 (1);
  - `NumberField.Embeddings.card` (`NumberTheory/NumberField/InfinitePlace/Embeddings.lean`) and
    `PadicComplex.isAlgClosed` (`NumberTheory/Padics/Complex.lean`), for the weights of 1.2(g) and C9 (3);
  - `Finset.expect`, `MeasureTheory.integral_map`, `MeasureTheory.integral_fintype`, `MeasureTheory.setIntegral_mono_on`,
    for 1.2(d)–(e), (g);
  - `Submodule.mapQ`, `Submodule.mapQ_comp`, `Submodule.mapQ_id`, `Submodule.mapQ_zero`
    (`LinearAlgebra/Quotient/Basic.lean`), as a comparison for 1.1(b)–(d) only.
- Tau Ceti: nothing this part applies. It has no boards, flags of rank lattices, or nonstandard objects.

**Additions.** None. The filing asks no supplier for an addition ("no addition is written"), and every statement it
takes from a supplier was found there (report), except what C3 keeps in words because its owner is not filed.

**Notes for other designs.**
- **N1 (for GaussianFamiliesOfFlags' later parts and their triage).** This part takes from the unfiled part on direct
  decompositions: block flags flag z, b.add x z, Fits, fits_add, add_eq_cadd and add_add, at the blocks of a
  spectral action (`Direct/Metric.lean`). When that part is filed, these become signed citations.
  Grade.dist_push_sq_of_inf (1.1(h), first statement) is general flag theory: it extends Part I §2(g)(8) from graded
  embeddings to graded maps that preserve the meets of the cuts of two given flags. It stays here because only this
  part uses it. If GaussianFamiliesOfFlags states it first, this part cites it.
- **N2 (for SwitchActivationAndDetection Parts I and II).** This part cites Part I §3(a) and Part II §1(f), (g), (i),
  (k), (l) by filed number. Their designs should keep those as minor ids (1.3(a) and 1.1(f)–(l) under the family's
  convention), or give a table. Part I's (S) is not used here.
- **N3 (for PreparationAtComplexPlacesPartIII's design).** Its consumer line "SwitchActivationAndDetectionPartIII:
  §1(c)–(d)" comes from the shared (T-b) paragraph. No route of this part uses recipes or calibration (C11). The line
  can be dropped.
- **N4 (for SwitchActivationAndDetection IV–VI and TateShafarevichFinitenessPartII).** Cite §1(x) as 1.1(x) and
  §2(x) as 1.2(x). G1 is 1.1(m). Part V's
  gain along inertia may use G1's (j″) without the hypothesis ram ≥ 0.

## Consumers

Name these only under Downstream consumers (C7).
- **SwitchActivationAndDetectionPartIV** (#45542): §1(a) (its dawn eye is an eye), §1(e) (traces), §1(g) (iris,
  routes as isometries of the bar), §1(l) (bursts), §2(a) (actSlot, the target menu), §2(c) (thinner slots and the
  suffix steps).
- **SwitchActivationAndDetectionPartV** (#45543): §1(a) (the eye day(m)), §1(g) (screens of routes as warps), §1(j)
  (the inertia gain at hot primes), §1(k) (turns), §2(a) (nu ≤ 0.1), §2(b)–(f) (the budget, its (f) taken as T-f
  there), §2(e) (mesh_large), §2(g) (fringe, the interest and its sum).
- **SwitchActivationAndDetectionPartVI** (#45544): §2(a)–(b), accounts with bill and congruence.
- **TateShafarevichFinitenessPartII** (#45545): §2(a)–(b), the target menu and the account in both forms (its (T-d)),
  which its access class takes.
- Through TSF-II: TateShafarevichFiniteness (main), the family's end goal. It does not cite this part.

Merge order:
- after Parts I and II, GaussianFamiliesOfFlags (Part I and the part C3 takes in words), PreparationAtComplexPlaces,
  TensorizationAndEdgeCollisions, EllipticCurveTorsorPoints (and Part V), AbelianTorsorPointsPartV–VI,
  ExistenceOfInitialSquares, LocalDifferentsThroughEmbeddings, PressureLawsAndTaggedPackets (62),
  PressureLawsAndTaggedPacketsPartIII (559) and NonstandardExtensionsAndTransfer (528);
- before SwitchActivationAndDetection IV–VI and TateShafarevichFinitenessPartII.

## Sources

Both sources are in `packages/SwitchActivationAndDetectionPartIII/sources.toml`, under the keys of the family's other
briefs. The service fetched each from the authors' repository at commit 25d68c0 (licence class `author-page`,
Apache-2.0; machine-written, not refereed) and certified it. No text is missing, and `needs-references.toml` is not
written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Definition 21.2 p. 516; Definition 23.3 with (23.2)–(23.3) p. 533; Definition 26.2 pp. 563–564; the paragraphs before Lemma 26.5 pp. 565–566; Lemma 26.5 p. 566; §26.5 and Lemma 26.9 p. 572, proof pp. 573–575 | the comparisons (Manuscript lines) of 1.1(a)–(h), (j) and 1.2(c)–(d), (g) |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the 23 files and the declarations of the Final targets; located, not restated: the files listed in Scope | the routes, read as text |

- No book or paper is cited, and none is needed. The facts the routes apply are the libraries' (Suppliers) or the
  suppliers'.

## Risks

- **R1. Named inputs without an owner (C3).**
  - T-d and AS exist nowhere. Every section rests on their notions: boards, plates, local towers, reductions and hot
    actions (all of 1.1); fee coordinates, ramps, gauges and openings (all of 1.2); flags and the cut calculus (1.1(g)–
    (h)).
  - The part of GaussianFamiliesOfFlags that would own block decompositions is announced but not filed. 1.1(h) rests on
    it.
  - The design can be written now with these in words, as the filing does. A reviewer may ask for owners. A later
    filing may rename what C3 takes (N1).
- **R2. Board-only suppliers (C4).**
  - Parts I and II are claimed targets with no brief, so their numbering may move (N2). GaussianFamiliesOfFlags is a
    filed target with no brief.
  - PreparationAtComplexPlaces, TensorizationAndEdgeCollisions, the elliptic and abelian torsor-point parts,
    ExistenceOfInitialSquares and LocalDifferentsThroughEmbeddings are board designs with briefs but no content pull
    request.
  - The section check reports UNRESOLVED, and the merge order cannot place this part until they are packaged. This is
    sequencing, settled by waiting, not by restating their sections here.
- **R3. The acceptance test is partial (C9).** Only the arithmetic and measure-free cores of 1.2(a), (e), (g) and G1
  are statable at the pins. The eye and the budget need the carriers of the board systems and of the flag class.
- **R4. Size.** Nineteen clauses over 23 files in two forms, with T2 routes that name the collection's steps in order.
  C1 allows a split into two layers. C5 forbids a merged parametrised form. Triage recomputed the main arithmetic
  (C10), but a reviewer may ask for more.
- **R5. Class arguments and universes.** The iris and parallax statements are under [FlagTheory] in universe 1 and
  [Flags X], [Flags Y]; act_bijective under [C.Full]; bursts under [TapeTheory]; most of 1.1 under [W.Sound]. The
  design must keep these as filed and state no deep term as a hypothesis (none is).
- **R6. Words (C8).** eligible (two predicates), turn, bar, slot, band, fee, bill, opening, gain, track and trace
  collide with other objects. The Notation table fixes them.
- **R7. Unrefereed sources.** The library and the manuscript are machine-written and unrefereed. The manuscript is a
  comparison only, and the filed text states that its bar and the Lean's bar are not compared. The 37 library files
  read contain no `sorry` and no axiom. Triage checked the restated statements against the Lean and recomputed the
  T1 routes and the main arithmetic (C10). It did not check the Lean against the mathematics beyond that.
