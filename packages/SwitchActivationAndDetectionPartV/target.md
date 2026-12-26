Verdict: part-ii
Name: SwitchActivationAndDetectionPartV
Base: SwitchActivationAndDetection
Owner: none

# Switch activation and detection, Part V: the primer of a scene from prepared flags, the cost of printed flags, the tracking of realised shifts on the charged screen, and the activation theorem

Filed as board issue #45543. It is Part V of a six-part roadmap.
- Part I (SwitchActivationAndDetection) has a triage brief on board main (board pull request #46794).
- Parts II, III and IV have triage briefs on board main: `packages/SwitchActivationAndDetectionPartII/target.md`,
  `packages/SwitchActivationAndDetectionPartIII/target.md`, `packages/SwitchActivationAndDetectionPartIV/target.md`.
- Part VI (#45544) is an available target.

The design reads the whole filed text in `packages/SwitchActivationAndDetectionPartV/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C12, the general statements G1–G3 and the notes N1–N6 below. The
report (`reports/TARGET-SwitchActivationAndDetectionPartV.md`) records the searches and the checks.

The most important items:
- **Part V of SwitchActivationAndDetection.** It continues Parts I–IV in the one direction they point. Part IV states
  the primer, pulse and activation classes; this part proves the primer class from the class of prepared flags (H1)
  and the activation class from the primer and pulse classes and matrix kits (H2). No roadmap on main, no open pull
  request, no board package and no other open target restates its 21 library files, in either form.
- **No merge.** Every open target or design that names this part is a supplier or a consumer:
  - TateShafarevichFinitenessPartII (#45545) takes the abelian primer class (§1(i)) and the abelian activation class
    (§4) by full name. It is a consumer.
  - Parts II–IV, PreparationAtComplexPlaces I–III, EllipticJetMatrixKitsPartII and TorsionGridTransferMatrices name
    this part only among their consumers.
- **C1 (ids follow the dependencies, not the filed layers).** §2 uses no statement of §1, and §4 uses none of §1
  either: (H2) takes the primer class as an argument. So §1 and §2 are two leaves of one layer (1.1, 1.2), §3 is
  Layer 2 (2.3) and §4 is Layer 3 (3.4). The minor id stays the filed § number.
- **G1 (the two classes with only the background classes).** The collection's top theorems compose (H1) with the
  class of prepared flags, the quiet pulse and the existence of kits. Stated here, the primer class and the activation
  class hold under the tape, flag and price classes alone (1.1(j), 3.4(c)).
- **G2, G3.** The conditional mean of §3(f)(i) holds for every finite measure, without the filed b ≥ 0 (2.3(f)(iv)).
  The floor comparison of §1(a) holds for every C0 ≥ 0 and r0 ≥ 2·C0 (1.1(a)(vii)).
- **R1–R3.** The section check will read most suppliers as UNRESOLVED until they are packaged. That is sequencing.
  The objects of this part live in the board systems, which no roadmap owns yet. So `Suggested.lean` states only
  elementary cores (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development, in elliptic and abelian forms. All 42 files
  were read at commit 25d68c0 (report). None contains `sorry`, `admit` or an axiom. None defines anything by choice
  (C6).
  - Elliptic, `ShaFiniteness/Activation/`: §1 `{Ledge, LedgeSize, Pad, Railing, Path, Endgame, Display, Mount,
    Primed}`; §2 `{Compile, Exhibit, Launch, Canonical, FinishCost}`; §3 `{Recenter, Transit, Splice, Beacon, Shift,
    Follow}`; §4 `Proof`.
  - Abelian: the same 21 names under `ShaAV/SF/Activation/`.
  - Located for the forms taken, not restated: `ShaFiniteness/{Scale, Slots, Gauge/Tilt, Arch/Params,
    Arch/Interface}`, `ShaFiniteness/Activation/{Primer, Pulse, Quiet, Interface, Bandwidth, Voucher, Budget,
    Eligible}`, `ShaAV/SF/{Arch/Params, Arch/Interface, Activation/Primer, Activation/Interface, Activation/Voucher}`.
  - Read for the users of the two headlines: `ShaFiniteness.lean` (theorem `main`),
    `ShaFiniteness/Assembly/Win.lean`, `ShaAV/SF/Assembly/Win.lean`, `ShaAV/SF.lean`.
- It builds directly on Parts I–IV of the same roadmap:
  - Part I §3(a): routes of gate families, isometries, multiplicative, commuting with clip;
  - Part II: tallies, extraction, perturbation, balance and transfer, transport to the stock, the gauge and models
    (its 1.2, 1.3, 2.5, 3.8, 4.11, 2.12);
  - Part III: the eye, screens of routes, the inertia gain, turns of an eye (1.1(a), (g), (j), (k)), the activation
    slot, accounts, plans, vouchers, the mesh bound and the interest (1.2(a)–(g));
  - Part IV: scenes and their parts, pulses and white cuts, the three classes and the bandwidth, the quiet flags
    (1.1, 2.2(a)–(b), 3.3(a)–(c), 4.4(e)–(f)).

  Part IV states the classes and says that Part V proves the first two. The direction of supply is I → II → III →
  IV → V, as the filed scope says.
- The roadmap's headlines are in Parts I, V and VI (filed scope). This part's headlines are (H1), filed §1(i), and
  (H2), filed §4, the roadmap's activation theorem.
- The name is free. `roadmaps grep` finds "SwitchActivation" neither on main nor at any open head. The name is absent
  from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from `scratch/board-packages-index.txt`. On
  the board only this package and the family's issues name it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *Parts I–IV and VI of this roadmap* restate other files. Their issues name none of this part's 21 files. Part IV
  restates the classes (`Activation/{Primer, Pulse, Quiet, Interface}`) that this part proves; it is a supplier.
  Part VI takes the activation class from Part IV §3(a) as a class argument and cites this part only in the shared
  list of headlines; it has no supply edge with this part.
- *TateShafarevichFinitenessPartII* (#45545) names `SAV/SF/Activation/Proof.lean` and `SAV/SF/Activation/Primed.lean`
  only as the suppliers of the abelian classes it takes. It is a consumer.
- *PreparationAtComplexPlaces I–III*, *EllipticJetMatrixKitsPartII*, *TorsionGridTransferMatrices*,
  *TensorizationAndEdgeCollisions*, *EllipticCurveTorsorPoints*, *EllipticCurveTorsorPointsPartV*,
  *AbelianTorsorPointsPartV–VI*, *ExistenceOfInitialSquares* and *GaussianFamiliesOfFlags* own the inputs named in
  Suppliers. None restates a file of this part. Each brief that names this part lists it as a consumer.
- *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* (board package, merge order 174) leaves switches, tensor
  models and flags to "the later parts of this family" and states none of them.
- *Near words, other objects* (C8). "base flag" on main is the base point of a flag variety (AutomorphicBundles,
  GeometricSatakeAndFusionPartII, SpringerResolutionAndCharacteristicCycles). "Tracks" in
  PressureLawsAndTaggedPacketsPartVI, SimultaneousArithmeticRealizationPartII and ObstructionToMixingPartIII are
  other objects. None of them has scenes, primers, printed flags or splices.
- *Libraries.* Neither Mathlib nor Tau Ceti has tapes, scenes, flags of rank lattices, plates, eyes, vouchers or
  matrix kits. The routes apply only these library facts:
  - Mathlib `Finset.expect`, `Finset.expect_le_expect`, `Finset.expect_eq_sum_div_card`,
    `Finset.sum_le_sum_of_subset_of_nonneg` (2.3(f)(i));
  - Mathlib `MeasureTheory.setIntegral_le_integral`, `MeasureTheory.average`, `MeasureTheory.setAverage_eq` (G2);
  - Mathlib `MeasureTheory.integral_mono`, `MeasureTheory.setIntegral_const`, `Real.volume_real_Ioc` (1.2(c)).

**What this roadmap owns.** The four filed sections. Their order is forced by the dependencies, checked against the
imports of the 21 files (report):
- §1 uses no other section;
- §2 uses no statement of §1. It uses the Primer of Part IV 3.3(b) and Part III's voucher;
- §3 uses §2: (c) takes §2(a)'s unwarp of the load and its path bound, and (d) takes the work and printed flags;
- §4 uses §2(e), §3(d) and §3(f), and takes the primer class as an argument;
- G1 composes 1.1(i) with 3.4(b).

So §1 and §2 are leaves of Layer 1, and §§3, 4 follow. The filed layering (one branch §1(a)–(e); the slot §1(f)–(i)
with §2; tracking and activation §§3–4) groups by place, not by supply. Inside 1.1 the clauses keep the filed order,
(a)–(e) on one tape and (f)–(j) on the slot. Each layer is named by its mathematics:
1. *The primer from prepared flags, and the cost of printed flags* (1.1, 1.2):
   - 1.1: the floor and the rail; the floor is small; the padded flag; tests, steps and paths on one branch;
     endpoints; display on the slot; the mount; ends and paths on the slot; (H1); G1(a) as 1.1(j); G3 as 1.1(a)(vii);
   - 1.2: work flag, ramp, load and printed flags with their compilation; exhibition; the launch through a harness
     and a bridge; the canonical bound; tests of printed flags.
2. *Tracking of realised shifts on the charged screen* (2.3): recentering by translations; transit; legs and the
   splice; the base flag; the shift theorem; the tracking theorem; G2 as 2.3(f)(iv).
3. *The activation theorem* (3.4): the lemma for one scene and one voucher; (H2) in both forms; G1(b) as 3.4(c).

**Headlines.** (H1), filed §1(i) (1.1(i)), and (H2), filed §4 (3.4(b)), both as filed. Beside them stand G1(a) and
G1(b). The manuscript counterparts are compared only: M2 Lemma 26.6 "From half to full offset" (p. 567) for (H1) and
M2 Proposition 26.3 "Switches on one slot" (p. 564) for (H2).

**Imported by name and section, never restated.**
- SwitchActivationAndDetection 3.3(a); SwitchActivationAndDetectionPartII 1.2, 1.3, 2.5, 2.12, 3.8, 4.11;
  SwitchActivationAndDetectionPartIII 1.1(a), (g), (j), (k), 1.2(a)–(g); SwitchActivationAndDetectionPartIV 1.1(a),
  (b), (d)–(f), (h)–(n), 2.2(a)–(b), 3.3(a)–(c), 4.4(e)–(f).
- PreparationAtComplexPlaces 1.1(b)–(d), (f)–(h), 2.2(a)–(d); PreparationAtComplexPlacesPartII 1.1(a), 1.2(c);
  PreparationAtComplexPlacesPartIII 1.1(a)–(h), 1.2(g), 4.6(c) (G1 only).
- EllipticJetMatrixKitsPartII 3.4(e), 3.5; TorsionGridTransferMatrices (T-b), 3.4(c)–(e), (h) (its 3.5 in prose,
  C11).
- EllipticCurveTorsorPoints 1.1(a); EllipticCurveTorsorPointsPartV 1.1(a)–(b), 1.2, 1.3(a)–(b), 5.20;
  AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a)–(b).
- TensorizationAndEdgeCollisions 1.1(a), 1.2(d); ExistenceOfInitialSquares 1.1–1.3.
- GaussianFamiliesOfFlags §2(a), §2(c)(8), by filed number; ContinuousRankLatticesAndFiltrationsPartIII §1.1(a).
- In words (C3): the board systems (T-d), ArithmeticSystemsOnShiftedLattices (AS) and the unfiled parts of
  GaussianFamiliesOfFlags; TorsionGridTransferMatricesPartV §4(b), §5(e)(iii), a filed target, in prose only (C4).

**Not in this roadmap.**
- The classes themselves (Primer, Pulse, Quiet, AtEnds, AtPaths, Test, Tracks, Active and the three classes): Part IV
  3.3(a)–(b), 2.2(a), 4.4(e). The quiet pulse that proves the pulse class: Part IV 4.4(f).
- The class of prepared flags and its proof: PreparationAtComplexPlacesPartIII 1.1(h), 4.6(c).
- The existence of matrix kits: EllipticJetMatrixKitsPartII 3.5 (elliptic); TorsionGridTransferMatrices 3.5 and
  TorsionGridTransferMatricesPartV (abelian, under their hypotheses).
- The uses of the activation class in readiness and access: Part VI; the arena step and the top theorems:
  TateShafarevichFinitenessPartII and the collection's `main`.
- Tapes, scripts, squares, plates, bundles, gauges, ramps, fees and the stage calculus: the board systems (C3).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), 1.2 (§2); Layer 2 = 2.3 (§3); Layer 3 = 3.4
    (§4). Clause letters and roman items stay as filed. The Conventions say once that "§k(x)(y)" is clause (x),
    item (y) of the section whose minor id is k.
  - Filed §4 has no letters. The design letters it: 3.4(a) the lemma for one scene and one voucher, 3.4(b) the
    theorem with its abelian form. "§4" in the family's filings means 3.4(b).
  - New clauses: G1(a) is 1.1(j); G1(b) is 3.4(c); G2 is 2.3(f)(iv); G3 is 1.1(a)(vii).
  - If a check refuses ids that are not contiguous, number 1.1, 1.2, 2.1, 3.1 and give a table. If 1.1 must be
    split, split it by clause into (a)–(e) and (f)–(j). Each part keeps its letters, and the table maps every filed
    §k(x) to its place.
  - Consumers cite filed ids, and none may move:
    - TateShafarevichFinitenessPartII: §1(i), §4;
    - the family's shared scope paragraph: §4 (the activation theorem);
    - EllipticJetMatrixKitsPartII names §4 (H2) under its consumers.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages: running heads were
    read on pp. 563, 567, 569, 570, 571, 572, 577. The pages:
    - Proposition 26.3 "Switches on one slot", with (26.1)–(26.2) (p. 564);
    - Lemma 26.6 "From half to full offset" (p. 567);
    - Definition 26.7 "Floor on the coarse packet", with the boundary-strip remark after it (p. 569);
    - Lemma 26.8 "Varying the centers" (p. 569), its proof (pp. 570–572);
    - Lemma 26.9 "Degree before charging" (p. 572), its proof (pp. 572–576), with (26.8) on p. 574 and the step
      with r0 = 64C0, the first 1/64 of the columns and [−3C0, 2C0] on p. 575;
    - the proof of part (2) of Proposition 26.3, in §26.6 (p. 575);
    - §26.7 "Expanding the same path at two centers" (pp. 576–577), with (26.10) on p. 577.
  - The filed `l.` numbers are lines of the TeX source. For example, the filed l.27245 for Lemma 26.6 sits at line
    28381 of the service's text of the PDF. They are never README locators.
  - Every filed comparison with M2 was checked against the PDF (report): the floor's score and Z∗, W, Ω
    (Definition 26.7); the strip of fraction O_g(L^(−3)); the relative rank O(1/a) + O(1/J), the 2g axis arcs,
    P^(−8A∗) on Z∗ + R, O(P^(−4A∗)) and O((1 + r0)δ) (proof of Lemma 26.8); (26.5); the integrals ≪ sP^(.6−.18/g)
    of Lemma 26.9 and (26.1); (26.8) and O(µL² + µP^(−A∗)); (26.10) with relative rank O(L^(−2)); the four parts of
    Proposition 26.3.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line. Every filed
    `file:line` of the 21 elliptic and 21 abelian files lands on its declaration (extraction line = file line + 4;
    report). The filed `Act/Endgame.lean:21–24` names only the first lines of `warp_pool` and `endpoint`.
- **C3. Named inputs.**
  - *Parts I–IV of this roadmap.* Their triage briefs are on board main; cite them by those briefs' ids:
    - Part I 3.3(a) (its C1);
    - Part II by its table (its C1): filed §1(b) = 1.2, (c) = 1.3, (e) = 2.5, (h) = 3.8, (k) = 4.11, (l) = 2.12.
      Filed §1(d) "clip and Lipschitz rules" is not Part II's: see C4;
    - Part III 1.1(x) and 1.2(x) (its C1);
    - Part IV 1.1(x), 2.2(x), 3.3(x), 4.4(x) (its C1). The bandwidth items: 3.3(c)(ii) (rank 21/L² of the rows of
      probe index below the band) in 2.3(b), and 3.3(c)(iii) (the mesh against the band) in 2.3(a), per Part IV's N2.
  - *GaussianFamiliesOfFlags (T-a), filed Part I (#46258).* Cite it by filed number: Conventions (F), the flag class;
    §2(a), Push and Grade; §2(c)(8), the push of a clip is the clip of the push (the "clip rule").
  - *GaussianFamiliesOfFlags, unfiled parts (T-a in words).* Simple, SimpleOn, spread, levels; block decompositions
    with Fits, add_eq_cadd, Separates, ext_restr (`Direct/Metric.lean`, `Direct/Simple.lean`). Contract paragraphs
    headed "Taken, not restated", with library files as locators, never on *Needs:* lines.
  - *T-d (board systems) and AS (ArithmeticSystemsOnShiftedLattices).* Neither is on main, in an open pull request, in
    a board package or in a board issue (searched, report). Each is written as the filing writes it, in contract
    paragraphs, never on *Needs:* lines:
    - T-d: scripts, squares and tapes with registers and Valid, t.act, Stable, Cheap, the height and its
      submodularity, block rules for the cut of a block flag, offsets t.offset, folded squares with exposure and
      good cuts, views and masks of a slot, plates with branch actions, full plates, bundles with mass, balance,
      receipt and fee, fine cuts, bases and their shrinking, the gauge with OK, G(r), extra rows and triangularity,
      fees of a model and its ordinary slot, menus; the counting rule for a coordinate (rank = st(m/j));
    - AS: F(L), cut, anchor, InCap, ⊔, ⊓, cone sum, shift, clip, dist, gap, d₁, len, pair, size, rate; clip x a b =
      (x ⊓ anchor b) ⊔ anchor a; dist(clip x, clip y) ≤ dist(x, y) (`HeckeWeil/AR/WBT.lean`); the sorting inequality
      of exponent 2 for flags.
  - When a part of GaussianFamiliesOfFlags or of T-d is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Citation table.**

  | Filed (Part V's text) | README citation |
  | --- | --- |
  | Part I §3(a) (routes) | SwitchActivationAndDetection 3.3(a) (bare) |
  | Part II §1(b), (c), (e), (h), (k), (l) | SwitchActivationAndDetectionPartII 1.2, 1.3, 2.5, 3.8, 4.11, 2.12 (bare) |
  | Part II §1(d), the clip rule for pushes | GaussianFamiliesOfFlags §2(c)(8) (bare) |
  | Part II §1(d), the Lipschitz rule | ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) (signed), with clip = (x ⊓ anchor b) ⊔ anchor a and the sorting inequality for flags in words (AS) |
  | Part III §1(a), (g), (j), (k); §2(a)–(g) | SwitchActivationAndDetectionPartIII 1.1(a), (g), (j), (k); 1.2(a)–(g) (bare) |
  | (T-d), (T-e) Part IV §1(a), (b), (d)–(f), (h)–(n); §2(a), (b); §3(a)–(c); §4(e), (f) | SwitchActivationAndDetectionPartIV 1.1(a), (b), (d)–(f), (h)–(n); 2.2(a), (b); 3.3(a)–(c); 4.4(e), (f) (bare) |
  | (T-b) PCP I §1(b)–(d), (f)–(h); (T-c) §2(a)–(d), §2(b)(ii), (iv), §2(c)(i), (iii), §2(d)(ii) | PreparationAtComplexPlaces 1.1(b)–(d), (f)–(h); 2.2(a)–(d) |
  | "testO is Rat, Tri and fl-diagonal (PCP II §2(c))"; fog in the Conventions | PreparationAtComplexPlacesPartII 1.2(c); fog and the scales: 1.1(a) |
  | (T-c) PCP III §1(a)–(h); "R is fixed by Rat Tri operators (PCP III §2(g))" | PreparationAtComplexPlacesPartIII 1.1(a)–(h); 1.2(g) |
  | EJMK II §4(e), §5 | EllipticJetMatrixKitsPartII 3.4(e), 3.5 |
  | TGTM (T-b), §4(c)–(e), (h); §5 | TorsionGridTransferMatrices (T-b), 3.4(c)–(e), (h); 3.5 in prose only (C11) |
  | TGTM V §4(b), §5(e)(iii) | prose only (filed target, no brief; C11); not on *Needs* lines |
  | ECTP §1; ECTP V Notation, §§1–3, §3(a)–(b), §20 | EllipticCurveTorsorPoints 1.1(a); EllipticCurveTorsorPointsPartV 1.1(a)–(b), 1.2, 1.3(a)–(b); 5.20 (the class description, prose) |
  | ATP V §1; ATP VI §§2–3 | AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a)–(b) |
  | TEC Part I (tensor models); scale(q) = e^q (SF/Scale.lean) | TensorizationAndEdgeCollisions 1.2(d); 1.1(a) |
  | EIS §§1–3, §2 (integral at v) | ExistenceOfInitialSquares 1.1–1.3; 1.2 |
  | actSlot width 0.1·scale(q) (SF/Slots.lean) | SwitchActivationAndDetectionPartIII 1.2(a) |
  | TSF §4(b) ("Used by") | Downstream consumers only: TateShafarevichFinitenessPartII; TateShafarevichFiniteness in prose (C7) |

  - Every supplier clause in this table was found in its owner's brief or filing with the content taken (report).
  - The board-only suppliers follow the board's bare form on *Needs:* lines while their designs are not on main or in
    a content pull request. ContinuousRankLatticesAndFiltrationsPartIII is an open pull request (#7443, merge order 7):
    signed. Prose keeps "§".
  - Part II's brief already moves the clip rule to GaussianFamiliesOfFlags §2(c)(8) and the Lipschitz rule to
    ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) (its C2 and 1.4 route). This part cites the owners directly.
- **C5. Elliptic and abelian forms.**
  - One statement per twin, with the abelian differences named, as filed ("Twins"):
    - P = X^(100(1+n)), tiny and the mesh bound at that P; testO and Step with an axis; paths of 2n·(cap + 1) steps;
    - the exchange gate (the collection's `dummyGate`) gives 1.1(e)(iii) and a second case in AtEnds;
    - the pairing clause of a primer is 0.1·scale(q)/Y ≤ pair(route(permV, clip Y), ·), from the tensor structure
      and #Gal ≤ Y·#active (1.1(f));
    - bases use permV, with the bound scale(q)/Y³ (2.3(d)); inactive branches use SpecsV's field inactive (2.3(e));
    - the mass of events is 2P/X^60 (2.3(f)); the fringe and the interest of 1.2(c) are the abelian ones;
    - (H1) and (H2) are instances; the abelian kit is an argument of the class's field (3.4(b)), with no "for all
      large u".
  - A Relation line per record names the two Lean files. The design must not merge the two forms into one statement
    with a parameter the library does not have.
- **C6. Choice.**
  - The 42 restated files define nothing by choice. `choose` appears only inside proofs: `Exists.choose_spec` in
    `height_padded` (Pad), `he.choose` in the private `conditional` (Follow), the tactic `choose` in `Primer.shift`
    (Shift). `Classical.ofNonempty` picks the voucher family inside the proof of `activationTheory` (Proof).
  - Every statement is stated as filed: 3.4(a) for every voucher; 3.4(b) as an existential (some account). No
    definition takes a chosen family of vouchers (statement hygiene).
  - `Launch.lean` sets `synthInstance.maxSize`; that is the collection's, and `Suggested.lean` has no `set_option`.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named in a Scope
  sentence as a supplier. So TateShafarevichFinitenessPartII, TateShafarevichFiniteness (main), Part VI and the
  collection's top theorems are named only there. The filed "Used by" sentence moves there.
- **C8. One name per object.** A Notation table fixes these names against their homonyms:
  - *turn*: a turn of a tape (1.1(d), `Tape.Turn`) against a turn of an eye (Part III 1.1(k), used in 2.3(a)–(c)), as
    filed;
  - *ramp*: here the flag depth(N) + R_c (1.2), against the ramps of a plan and of the gauge (Part III 1.2(c), T-d);
    1.2(d) links them (the cut of the flag ramp at t is the web of the plan's ramp at t);
  - *bridge*: the Bridge of 1.2(c), against the seventh clause "bridge" of Specs (PreparationAtComplexPlaces 1.1(g));
    1.2(d) builds the first from the field ram of Specs;
  - *shift*: shift(x, a) of flags, l.shift(f) of a layout, and the shift theorem 2.3(e);
  - *Tracks*: the predicate of Part IV 3.3(a), against Part II's tracks (3.9) and Part III's bursts that give them;
  - *Test*: the predicate of Part IV 3.3(a), against the tests testF and testO of PreparationAtComplexPlaces;
  - *translation*: a family V with Translate (2.3(a)), against the predicate Translate itself;
  - *launch*: 1.2(c), against the collection's `Initial/Launch` (ExistenceOfInitialSquares' initial model);
  - *base flag*: 2.3(d), against the base point of a flag variety (main);
  - *path*: a chain of Close (1.1(d)(vi)), against M2's admissible paths;
  - *eligible*: kit-eligible (PreparationAtComplexPlaces 1.1(g)) only; ramp-eligibility (Part III's C8) does not
    occur here;
  - also *floor, rail, padded flag, work flag, load, printed flag, harness, mist, leg, splice, transit, mount,
    display, exhibition*, which are new here. The Lean name of the floor flag is `shelf`.

  `Suggested.lean` reuses no declaration name of the collection (`ledge`, `skid`, `shelf`, `rail`, `padded`,
  `padOffset`, `Turn`, `work`, `ramp`, `load`, `printFlag`, `Harness`, `Bridge`, `launch`, `mist`, `Translation`,
  `Transit`, `Leg`, `Splice`, `baseFlag`, `primerTheory`, `activationTheory`, …) and no Mathlib name.
- **C9. The acceptance test.** No headline is statable at the pins as filed: each needs the board systems (T-d), the
  flag class or the classes of Part IV. `Suggested.lean` states, over Mathlib only, with no `set_option` and no
  sorry'd data, the elementary cores that the routes reduce to:
  - (1) G3 (1.1(a)(vii)): the floor comparison and the two sending bounds for every C0 ≥ 0 and r0 ≥ 2·C0, with
    tilt_N(i) = −r0·i/N, bucket_(N,k)(p) = ⌊p·N/k⌋ (natural division), the floor score on `Option (Fin N)` and the
    bin. Its simple definitions are these four functions.
  - (2) 2.3(f)(i) as filed, with `Finset.expect`, and G2 for a finite measure with `MeasureTheory.average`.
  - (3) 1.2(b), the count: for 64 ∣ N, N ≤ 64·#{i < N/64}, and −r0/64 ≤ tilt_N(i) for 64·i ≤ N.
  - (4) 2.3(d), the constants: for h > 0 and B = 2·10^8, √h/√(200·B·h) = 5·10^(−6), and 5·10^(−6)·0.09 ≥ 10^(−8).
  - (5) 2.3(f)(iii), the closing arithmetic: for L ≥ 10^90, X ≥ L and s ≥ 0, 128·s·X^100/L^0.06 + 2·s·X^100/L^0.1 +
    4·s·X^50 ≤ s·X^100/L^0.01; and 3.4(a) step (1): 21·L³ ≤ L⁴ for L ≥ 21.

  The scenes, primers, printed flags, splices and both headlines are stated in the README and in the `Suggested.lean`
  module docstring, in prose only.
- **C10. Statuses as filed.**
  - Definitions and structures have no status: fl_N, skid, bin, the floor flag, the rail, Turn, Z∗, Z∗ + R, the work
    flag, ramp, load, printed flag, Masked, Harness, Bridge, mist, Translation, Transit, Leg, Splice, the base flag.
  - 1.1(a), (b) are T1 (the givens as filed). 1.1(c)–(h) are T2. 1.1(i) is T1 given (g), (h).
  - 1.2(a)–(e) are T2.
  - 2.3(a)–(e) are T2. 2.3(f) is T1 given (d), (e), Part III 1.1(g) and the clip facts (C4).
  - 3.4(a)–(b) are T1 given 1.2, 2.3 and the two classes.
  - G1–G3 are T1.
  - Triage recomputed the following against the library and found no error (report):
    - 1.1(a)(ii), (iv), (v): both cases of (ii) with the bucket bounds −r0·p/k ≤ tilt(bucket p) ≤ −r0·p/k + r0/N;
      the total and overflow bounds;
    - 1.1(b): 4C0²·2/L³ ≤ 1/L² once 8C0² ≤ L;
    - 1.1(h): 0.1·((L^(−0.1) + P^(−8A))² + 16/X) ≤ L^(−0.1);
    - 1.2(b): −3C0 ≤ −2C0 + tilt_N(i) for i < N/64, as r0/64 = C0;
    - 1.2(d)–(e): 64·(X + L⁴ + X^40) ≤ X^41 and X^41 + 4C0/P ≤ X^51;
    - 2.3(b): 0.1·scale·P·21/L² ≤ scale·P/L, and 2·(4C0 + r0)²·scale·P/L ≤ mist²;
    - 2.3(d): √(h/g) = (200B)^(−1/2) = 5·10^(−6); size(showFlag of the address reading)² = 0.1·scale·200B, so the size
      is below 10^6·√scale; 5·10^(−6)·0.09 ≥ 10^(−8);
    - 2.3(f)(iii) with k = 2X^40 and b = scale·X^10 (abelian k = 2P/X^60);
    - 3.4(a) step (1).
  - L is 100·log 2·t with t ≥ exp(10^100). The Notation records once that L ≥ 10^90 implies every closing inequality
    above that the collection's arithmetic tactic closes.
- **C11. Inputs the filing names that no route of this part uses.** Neither the README nor a *Needs* line cites:
  - TorsionGridTransferMatrices 3.5 and TorsionGridTransferMatricesPartV §4(b), §5(e)(iii): named in the filed
    Classes paragraph and on the filed *Needs* line of §4 for where an abelian kit comes from. The abelian (H2) takes
    the kit as an argument, so no route uses them. A Comparison line of 3.4(b) names them in prose;
  - EllipticCurveTorsorPointsPartV 5.20: it describes the classes. A Conventions sentence may name it in prose;
  - Part IV 1.1(g) (markers and the replica lemma), 1.1(c) (the charge) and 4.4(a)–(d): no route here uses them.
- **C12. Readings the design must keep.**
  - *Two cases of Step.* 1.1(d)(v) splits on the two cases of Step (PreparationAtComplexPlaces 1.1(g)): the
    Plain–testO–Plain case through (i)–(iii), the Overflow case through (iv) with skid(N) ≤ P^(−7A).
  - *Primer is Part IV's.* 1.2 and 2.3 use the fields of Part IV's Primer (correlation, AtEnds, closeness), not the
    theorems of 1.1. The README says so where 2.3(d)–(e) use them.
  - *Transit's rows.* The mask in Transit is onto the rows of probe index at least the band. The complementary rows,
    of probe index below the band, have rank at most 21/L² (Part IV 3.3(c)(ii)).
  - *Bridges at hot primes only.* The Bridge of 1.2(c) is asked at the finite places over hot primes. At the other
    places the route bounds the local error by 6·diffLog·scale(q) over the length 5C0. diffLog vanishes at unramified
    primes. This is not a good-primes restriction.
  - *ram ≥ 0.* The launch's route proves 0 ≤ ram from diffLog ≥ 0 before it applies the inertia gain. The design may
    cite Part III's G1 (1.1(m)) for it.

## Final targets

Each filed clause is a final target at the filed generality, with the filed hypotheses and status (C10). The
exceptions are what C3 takes in words, what C11 drops, and G1–G3, which are added. The filed text states the clauses;
they are not repeated here. Library locators are files and declarations under `lean/OAI/NumberTheory` at commit
25d68c0. E is `ShaFiniteness/Activation/`, A is `ShaAV/SF/Activation/`; each A file has the declarations of its E file
with the suffix V where the collection writes one.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a) | floor score, skid, bin, floor flag, rail; (i)–(vi) | T1 | E `Ledge.lean` (`ledge`, `ledge_bounds`, `skid`, `ledgeBin`, `Workshop.bins`, `Workshop.shelf`, `shelf_cap`, `Workshop.rail`, `rail_eq`, `send_rail`, `send_overflow`, `stable_shelf`, `warp_rail`; private `grade_approx`, `total_bound`, `overflow_bound`) |
| T2 | §1(b) | dist(H, anchor(−C0)) ≤ 1/L | T1 | E `LedgeSize.lean` (`dist_shelf`; private `count_tail`, `tail_rank`) |
| T3 | §1(c) | the padded flag Z∗ and its seven properties | T2 | E `Pad.lean` (`Blocks.Fits.add_sup`, `Prepared.padded`, `simple_padded`, `cap_padded`, `recipe_padded`, `fresh_padded`, `close_padded`, `height_padded`, `padOffset`, `padOffset_eq`, `padOffset_le`, `padOffset_cap`) |
| T4 | §1(d) | sides, tests, turns, the overflow step, Step, Close | T2 | E `Railing.lean` (`warp_sup`, `stable_cadd`, `warp_side`, `test_pad`, `send_total`, `step_overflow`), `Path.lean` (`Tape.Turn`, `turn_eligible`, `turn_gate`, `turn_plain`, `Tape.low`, `Turn.mul`, `Turn.warp_mul`, `Turn.near`, `Prepared.step`, `Prepared.path`) |
| T5 | §1(e) | pool operators fix Y; the endpoint bound; abelian exchange case | T2 | E `Endgame.lean` (`Seed.warp_pool`, `Seed.endpoint`); A also `endpoint_dummy` |
| T6 | §1(f) | display: exposure, pairing, transported distances, correlation, Pulse | T2 | E `Display.lean` (`exposes_raw`, `exposes_f`, `transported_route`, `slot_sum_le`, `correlation`, `pulse`), `Primed.lean` (private `transported_unwarp`) |
| T7 | §1(g) | the mount | T2 | E `Mount.lean` (`FS.Exposes.simple`, `FS.Exposes.cap`, `balance_view`, `tally_balance`, `exposes_offset`, `mount`) |
| T8 | §1(h) | ends and paths on the slot | T2 | E `Primed.lean` (private `sum_rare`, `ends`, `paths`) |
| T9 | §1(i) | (H1) | T1 | E `Primed.lean` (theorem `primerTheory`); A `Primed.lean` (instance `primerTheoryV`) |
| T10 | G1(a), 1.1(j) | the primer class under the tape, flag and price classes | T1 | composition; the collection's `main` (`ShaFiniteness.lean`) and `ShaAV/SF.lean` |
| T11 | G3, 1.1(a)(vii) | the floor comparison for every C0 ≥ 0, r0 ≥ 2C0 | T1 | — |
| T12 | §2 head, §2(a) | work, ramp, load, printed flags; compilation | T2 | E `Compile.lean` (`work`, `ramp`, `load`, `printFlag`, `Operator.unwarp_load`, `Masked`, `masked_offset`, `masked_depth`, `Masked.sum`, `Masked.push_act`, `masked_ramp`, `cap_ramp`, `fits_depth`, `uncolored_suffix`, `uncolored_depth`, `Primer.masked`, `masked_work`, `masked_load`, `masked_print`, `cap_work`, `cap_load`, `cap_print`, `fresh_work`, `clean_work`, `load_ramp`, `load_depth`, `path_load`) |
| T13 | §2(b) | exhibition | T2 | E `Exhibit.lean` (`gauge_stable`, `gauge_fix`, `separates_racks`, `rack_inf`, `equal_rack_fee`, `gauge_pres`, `exhibit`; private `many_small`) |
| T14 | §2(c) | harness, bridge, launch | T2 | E `Launch.lean` (`rows`, `Harness`, `Bridge`, `launch`; private `rr`, `local_tally`) |
| T15 | §2(d) | the canonical bound scale(q)·X^41 | T2 | E `Canonical.lean` (`Primer.canonical`; private `harness`, `ramp_web`, `uses_ticket`, `input`, `launch_bridge`, `output`) |
| T16 | §2(e) | dose cost on White masks; Test of printed flags | T2 | E `FinishCost.lean` (`White.cost`, `Primer.test`; private `White.paid`) |
| T17 | §3(a) | mist; translations; fixing and motion; iris_cancel | T2 | E `Recenter.lean` (`mist`, `day_rate`, `iris_cap`, `Translation`, `Translation.pure`, `Translation.turn`, `Translation.fixes`, `motion_offset`, `motion`, `iris_cancel`) |
| T18 | §3(b) | Transit; the rank and distance bounds | T2 | E `Transit.lean` (`Transit`, `Transit.dist_bound`; private `split`, `error_rank`) |
| T19 | §3(c) | Leg, Splice; leg and splice bounds | T2 | E `Splice.lean` (`Leg`, `Splice`, `Leg.turn`, `Primer.leg`, `Primer.splice`) |
| T20 | §3(d) | the base flag; idle switches; closeness; signal | T2 | E `Beacon.lean` (`baseFlag`, `idle`, `work_move`, `Primer.close_work`, `Primer.signal_base`) |
| T21 | §3(e) | the shift theorem | T2 | E `Shift.lean` (`iris_small`, `Primer.shift`; private `raw`, `branch`) |
| T22 | §3(f) | (i) conditional mean; (ii) one event; (iii) Tracks | T1 | E `Follow.lean` (`Primer.tracks`; private `conditional`, `follow`) |
| T23 | G2, 2.3(f)(iv) | conditional averages for finite measures | T1 | — |
| T24 | §4 | 3.4(a) the lemma; 3.4(b) (H2) | T1 | E `Proof.lean` (private `active`; theorem `activationTheory`); A `Proof.lean` (private `activeV`; instance `activationTheoryV`) |
| T25 | G1(b), 3.4(c) | the activation class under the tape, flag and price classes | T1 | composition; the collection's `main` and `ShaAV/SF.lean` |

**What a reader takes away.**
- *(H1), 1.1(i).* Given the tape, flag and price classes and the class of prepared flags, every scene c, workshop w
  at scale(q), ArchKit J of the arena, mesh N ≥ P^(100A), tensor structure on c with critical.mass ≤ scale(q)·L⁴ has
  slot flags Y, Z forming a primer for (w, J, N). Comparison: M2 Lemma 26.6 (p. 567).
- *(H2), 3.4(b).* Given the tape, flag, price, primer and pulse classes: if for every metrized theta model, for all
  large u, every action datum has a matrix kit, then for every model, for all large u, every action datum has an
  account for which every scene with a tensor structure and bill at most 21 is active. Abelian: for every u, abelian
  action datum and kit, such an account exists, with scale(q)/Y³ in the pairing clause. Comparison: M2
  Proposition 26.3 (p. 564), whose clause (2) is the Uncolored clause of a primer (proof in §26.6, p. 575).
- *The canonical and test bounds, 1.2(d)–(e).* For a voucher with ticket at most scale(q)·L⁴, a primer at the
  voucher's workshop and mesh, and Specs: the tally of the critical balance over the printed flag on (−2C0, 2C0] is
  at most scale(q)·X^41, and the printed flag passes Test (cost at most scale(q)·X^51). Comparison: M2 Lemma 26.9
  (p. 572) with (26.1).
- *Tracking, 2.3(f).* For a primer at a fine mesh, Specs and a quiet Y, the printed flag tracks the base flag for
  the switch: on every realised event the mean squared screen distance is at most scale(q)·P/L^0.01. Comparison:
  M2 §26.7 (pp. 576–577) and (26.2).

### General statements beside the filed ones (principle 3)

- **G1. The two classes under the background classes alone.** The filed (H1) and (H2) take the class of prepared
  flags, the primer class and the pulse class as arguments. Three suppliers prove those classes, so the sources
  support stronger statements. The collection's top theorems compose exactly these terms: `main` in
  `ShaFiniteness.lean` takes `archTheory`, `primerTheory` and `activationTheory Jets.nonempty_matrixKit`, and the
  pulse class comes from the instance of `Chi/Quiet`; `ShaAV/SF.lean` imports the abelian instances.
  - (a) 1.1(j). Under the tape, flag and price classes, the primer class holds, in both forms. Route:
    PreparationAtComplexPlacesPartIII 4.6(c) gives the class of prepared flags under the flag class; then 1.1(i).
  - (b) 3.4(c). Under the tape, flag and price classes:
    - elliptic: the activation class holds;
    - abelian: for every abelian parameter u, abelian action datum D and matrix kit of D, there is an account as in
      3.4(b).

    Route: (a) gives the primer class. SwitchActivationAndDetectionPartIV 4.4(f) gives the pulse class under the tape
    and flag classes. EllipticJetMatrixKitsPartII 3.5 gives the kits: for every metrized theta model, for all large
    u, every action datum has one. Then 3.4(b).
  - The filed (H1) and (H2) stay final targets as filed. 1.1(j) cites 1.1(i); 3.4(c) cites 1.1(j) and 3.4(b). Both are
    forward in the merge order: PreparationAtComplexPlacesPartIII, Part IV and EllipticJetMatrixKitsPartII precede
    this part, and each lists it as a consumer. The abelian kit stays an argument: TorsionGridTransferMatrices 3.5
    gives one only under its two hypotheses.
- **G2. Conditional averages on a finite measure** (2.3(f)(iv)). Let µ be a finite measure, E a measurable set with
  0 < µ(E), k a real with µ(Ω) ≤ k·µ(E), and f ≥ 0 integrable. Then the average of f over E is at most k times the
  average of f over Ω.
  - Route: ∫_E f ≤ ∫ f, as f ≥ 0 (Mathlib `MeasureTheory.setIntegral_le_integral`). ∫ f = µ(Ω)·avg(f), and avg(f) ≥ 0,
    so ∫ f ≤ k·µ(E)·avg(f). Divide by µ(E) (`MeasureTheory.setAverage_eq`, `MeasureTheory.average_eq`).
  - 2.3(f)(i) is its case of the counting measure on a finite set. Its hypothesis b ≥ 0 is not needed: e is nonempty
    and f ≥ 0, so the mean over ι is at least 0. The filed clause stays as filed.
- **G3. The floor comparison at every pair of constants** (1.1(a)(vii)). The arithmetic of 1.1(a)(ii), (iv), (v)
  uses only the bucket bounds and 2C0 ≤ r0.
  - For naturals N, k ≥ 1 and j, reals C0 ≥ 0 and r0 ≥ 2·C0: with tilt, bucket, the floor score and the bin defined
    from C0 and r0 as in 1.1(a), the statements (ii), and the bounds behind (iv) and (v) (`total_bound`,
    `overflow_bound`: score(y) ≤ score(x) + 2r0/N under the Tri–Total and the Overflow index conditions), hold for
    all i, i′ < j and p, p′ < k.
  - The bucket bounds −r0·p/k ≤ tilt(bucket p) ≤ −r0·p/k + r0/N hold for r0 ≥ 0, from k·⌊pN/k⌋ ≤ pN < k·(⌊pN/k⌋ + 1).
    The case j − i ≥ k uses r0 ≥ 2·C0.
  - The filed clauses are the case C0 = 10^20, r0 = 64·C0 and stay as filed.

No other filed statement is a special case of a more general one that the sources support:
- the tape statements of 1.1(a)–(e) hold for every action datum, tape with a register, workshop at every scale s > 0
  and every N ≥ 1; the slot statements for every scene, workshop, ArchKit and mesh;
- the mesh N ≥ P^(100A), the factor 64, the band (−4C0, 2C0] and the bill 21 are the construction's parameters,
  fixed by the gauge and the voucher (Part II 2.12, Part III 1.2(e)–(f)), not restrictions of a theorem. In
  particular the exhibition at a ratio other than r0 = 64·C0 is Part II's G3 (1.3(b)) applied at another index set,
  and no consumer needs it;
- 2.3(e)–(f) are stated at the arena's prime p, which is unramified (EllipticCurveTorsorPointsPartV 1.1(b)), because
  realisation is defined there; this is the scope of the objects, not a good-primes restriction.

## Suppliers

**Same roadmap, triage briefs on board main** (bare form; C3, C4).
- SwitchActivationAndDetection (Part I): 3.3(a), routes of gate families.
- SwitchActivationAndDetectionPartII: 1.2 tallies; 1.3 extraction; 2.5 perturbation; 2.12 the gauge and models
  (Calibrated from a tensor structure; recipes are fine); 3.8 balance, receipt and transfer of tallies; 4.11
  transport to the stock.
- SwitchActivationAndDetectionPartIII: 1.1(a) the eye; 1.1(g) screens of routes by safe gates are warps; 1.1(j) the
  inertia gain; 1.1(k) turns of an eye; 1.2(a) the activation slot (width 0.1·scale(q), ν ≤ 0.1); 1.2(b) accounts;
  1.2(c)–(d) plans, ticket and bill, pieces_le; 1.2(e) mesh_large; 1.2(f) vouchers; 1.2(g) fringe and interest sums.
- SwitchActivationAndDetectionPartIV: 1.1(a), (b) scenes and tensor structures; (d) the dose; (e) screens; (f)
  showing states; (h) uncolored cuts; (i) the canvas; (j) the critical bundle; (k) the offset R_c; (l) suffix steps
  and depth(N); (m) Operator; (n) day eyes; 2.2(a) Pulse; 2.2(b) White cuts; 3.3(a) Test, Tracks, Active and the
  activation class; 3.3(b) AtEnds, AtPaths, Primer and the primer class; 3.3(c) bandwidth; 4.4(e) Quiet and the
  pulse class; 4.4(f) the quiet pulse (G1(b) only).

**On the board, designs with a brief** (signed `layer.section` citations; UNRESOLVED until packaged, C4).
- PreparationAtComplexPlaces (Part I, design #45826): 1.1(b) ArchKit, (c) action data, (d) layouts, (f) workshops,
  (g) the predicates and Specs, (h) matrix kits; 2.2(a) block flags, (b) containment ((ii), (iv)), (c) warps ((i),
  (iii)), (d) leakage ((ii)). With the abelian forms (C5).
- PreparationAtComplexPlacesPartII (design #45823): 1.1(a) fog and the scales; 1.2(c) testO is Rat, Tri and
  fl-diagonal.
- PreparationAtComplexPlacesPartIII (design #46451): 1.1(a)–(h) Fresh, recipes, Calibrated, label and offset, Seed,
  Prepared, the class; 1.2(g) offsets fixed by Rat Tri operators; 4.6(c) the class of prepared flags holds (G1 only).
- EllipticJetMatrixKitsPartII (design #46544): 3.4(e) the trivial Step, Close and Translate; 3.5 kits exist (the
  hypothesis of (H2); G1(b)).
- TorsionGridTransferMatrices (design #46539): (T-b) abelian forms; 3.4(c)–(e), (h) testO with an axis, the chain of
  CloseV, permV, SpecsV; 3.4(d) the trivial cases. Its 3.5 (a kit under two hypotheses) is named in prose only
  (C11).
- EllipticCurveTorsorPoints (design #43338): 1.1(a), the parameter and its numbers.
- EllipticCurveTorsorPointsPartV (design #43348): 1.1(a) cap and the index set; 1.1(b) arenas; 1.2 switches and
  hits; 1.3(a)–(b) mk(v) and realisation.
- AbelianTorsorPointsPartV (design #45465): 1.1, abelian parameters.
- AbelianTorsorPointsPartVI (design #45463): 1.2(b)–(c) abelian arenas and active branches; 1.3(a)–(b) abelian
  switches and realisation.
- TensorizationAndEdgeCollisions (design #45786): 1.1(a) scale; 1.2(d) tensor models.
- ExistenceOfInitialSquares (design #45324): 1.1–1.3 operators over a script, Rat, Pure, integrality at v (1.2),
  scripts.

**Open pull requests and the merge order.**
- ContinuousRankLatticesAndFiltrationsPartIII (#7443, merge order 7): §1.1(a), meet and join with a fixed element are
  1-Lipschitz (the Lipschitz rule).

**On the board, filed targets with no brief** (bare form; C3).
- GaussianFamiliesOfFlags (#46258): Conventions (F); §2(a); §2(c)(8).

**Named inputs described in words** (C3; not in the merge order):
- T-d (board systems) and AS, which exist nowhere;
- the unfiled parts of GaussianFamiliesOfFlags (finite-step flags, block decompositions).

**Cycle check.** None of these suppliers names this part on a *Needs* line:
- Parts I–IV name it only as a later part or under their consumers;
- PreparationAtComplexPlaces I–III, EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices and
  TensorizationAndEdgeCollisions list it among their consumers;
- GaussianFamiliesOfFlags names the family's Parts I–IV and VI as appliers, not this part.

**Libraries** (all present at the pins, report).
- Mathlib: `Finset.expect`, `Finset.expect_le_expect`, `Finset.expect_eq_sum_div_card`,
  `Finset.sum_le_sum_of_subset_of_nonneg` (`Algebra/BigOperators/Expect.lean`, `Algebra/Order/BigOperators/Expect.lean`);
  `MeasureTheory.setIntegral_le_integral` (`MeasureTheory/Integral/Bochner/Set.lean`); `MeasureTheory.average`,
  `MeasureTheory.average_eq`, `MeasureTheory.setAverage_eq` (`MeasureTheory/Integral/Average.lean`);
  `MeasureTheory.integral_mono`, `MeasureTheory.setIntegral_const`, `Real.volume_real_Ioc`.
- Tau Ceti: nothing this part applies.

**Additions.** None. The filing asks no supplier for an addition ("no addition is written"). Every statement it takes
from a supplier was found there (report), except what C3 keeps in words because its owner is not filed. The two
"known facts" of the filing are owned: the clip rule by GaussianFamiliesOfFlags §2(c)(8), the Lipschitz rule by
ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) with AS; the mean over a subset is G2 here.

**Notes for other designs.**
- **N1 (for GaussianFamiliesOfFlags' later parts and their triage).** This part takes from the unfiled parts:
  Simple, SimpleOn, spread with `Simple.spread_eq`, integrability on simple flags; block decompositions with Fits,
  `Blocks.Fits.add_eq_cadd`, `ext_restr`, `restr_sup`, `fits_add`, Separates (`Direct/Metric.lean`,
  `Direct/Simple.lean`). When those parts are filed, these become signed citations. `Blocks.Fits.add_sup` (1.1(c))
  is general flag theory; if GaussianFamiliesOfFlags states it, this part cites it.
- **N2 (for SwitchActivationAndDetectionPartII).** The filing cites "the Lipschitz rule and the clip rule of Part II
  §1(d)". Part II's brief assigns both to their owners. This part cites the owners, so Part II's consumer line for
  this part can drop §1(d).
- **N3 (for SwitchActivationAndDetectionPartIV).** This part cites 3.3(c)(ii) and (iii) by item (its N2 asked for
  that) and 4.4(f) only in G1(b). Keep those items.
- **N4 (for PreparationAtComplexPlacesPartII).** Its N2 is taken: fog and the scales are cited from its 1.1(a).
- **N5 (for PreparationAtComplexPlacesPartIII, EllipticJetMatrixKitsPartII and SwitchActivationAndDetectionPartIV).**
  G1 cites 4.6(c), 3.5 and 4.4(f). Their consumer lines can add "G1 (1.1(j), 3.4(c))".
- **N6 (for TateShafarevichFinitenessPartII).** It may cite G1 (1.1(j), 3.4(c)) in place of the three class
  arguments PrimerTheoryV, PulseTheoryV and ArchTheoryV, for the abelian activation class.

## Consumers

Name these only under Downstream consumers (C7).
- **TateShafarevichFinitenessPartII** (#45545): §1(i) (PrimerTheoryV) and §4 (ActivationTheoryV), as class arguments
  of its arena step; G1 if its design prefers (N6).
- **SwitchActivationAndDetectionPartVI** (#45544): no supply edge. Its §4(k) takes the activation class from Part IV
  3.3(a) as an argument; this part's 3.4(b) and G1(b) are what discharge it.
- **TateShafarevichFiniteness** (main), the family's end goal. The filed "arena step of TateShafarevichFiniteness
  §4(b)" does not exist: that roadmap ends at 3.5 on main. Its open revision #9248 names the arena step in prose only,
  in its unnumbered subsection on the period bound, item (b). Name it in prose under Downstream consumers, with the
  collection's elliptic `main` and abelian `ShaAV/SF.lean`.

Merge order:
- after Parts I–IV, GaussianFamiliesOfFlags (Part I and the parts C3 takes in words), PreparationAtComplexPlaces I–III,
  EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices, EllipticCurveTorsorPoints (and Part V),
  AbelianTorsorPointsPartV–VI, TensorizationAndEdgeCollisions, ExistenceOfInitialSquares and
  ContinuousRankLatticesAndFiltrationsPartIII (7);
- before TateShafarevichFinitenessPartII. Part VI does not depend on it (above).

## Sources

Both sources are in `packages/SwitchActivationAndDetectionPartV/sources.toml`, under the keys of the family's other
briefs. The service fetched each from the authors' repository at commit 25d68c0 (licence class `author-page`,
Apache-2.0; machine-written, not refereed) and certified it. No text is missing, and `needs-references.toml` is not
written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Proposition 26.3 with (26.1)–(26.2) p. 564; Lemma 26.6 p. 567; Definition 26.7 p. 569; Lemma 26.8 p. 569, proof pp. 570–572; Lemma 26.9 p. 572, proof pp. 572–576, (26.8) p. 574; §26.6 p. 575; §26.7 pp. 576–577, (26.10) p. 577 | the comparisons (Manuscript lines) of 1.1(a)–(e), (i), 1.2(a)–(c), (e), 2.3(a), (c), (f), 3.4 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the 42 files and the declarations of the Final targets; located, not restated: the files listed in Scope | the routes, read as text |

- No book or paper is cited, and none is needed. The facts the routes apply are the libraries' (Suppliers) or the
  suppliers'.

## Risks

- **R1. Named inputs without an owner (C3).**
  - T-d and AS exist nowhere. Every section rests on their notions: tapes, block flags of a tape, folded squares and
    exposure (1.1); plates, bundles, gauges and fees (1.2); eyes over plates (2.3); flags and the cut calculus
    throughout.
  - The parts of GaussianFamiliesOfFlags on finite-step flags and block decompositions are announced but not filed.
    1.1(c), 1.2(a), (b) and 2.3(a) rest on them.
  - The design can be written now with these in words, as the filing does. A reviewer may ask for owners. A later
    filing may rename what C3 takes (N1).
- **R2. Board-only suppliers (C4).**
  - Parts I–IV have triage briefs but no designs, so their numbering may move. GaussianFamiliesOfFlags is a filed
    target with no brief.
  - PreparationAtComplexPlaces I–III, EllipticJetMatrixKitsPartII, TorsionGridTransferMatrices,
    TensorizationAndEdgeCollisions, the elliptic and abelian torsor-point parts and ExistenceOfInitialSquares are board
    designs with briefs but no content pull request.
  - The section check reports UNRESOLVED, and the merge order cannot place this part until they are packaged. This is
    sequencing, settled by waiting, not by restating their sections here.
- **R3. The acceptance test is partial (C9).** Only the arithmetic and measure cores of 1.1(a), 1.2(b), 2.3(d), (f),
  3.4(a) and G2–G3 are statable at the pins. The headlines need the carriers of the board systems and of the flag
  class.
- **R4. Size.** Twenty-four clauses over 42 files in two forms, with T2 routes that name the collection's steps in
  order. C1 allows a split of 1.1. C5 forbids a merged parametrised form. Triage recomputed the main arithmetic (C10),
  but a reviewer may ask for more.
- **R5. Class arguments.** The flag class is at universe 1 throughout; the tape class in every statement on scenes;
  the price class only where the filed Classes paragraph lists it. The design must keep these as filed and state no
  deep term as a hypothesis (none is). G1 removes three class arguments by citation, not by a new argument.
- **R6. Words (C8).** turn, ramp, bridge, shift, Tracks, Test, translation, launch, base flag and path collide with
  other objects. The Notation table fixes them.
- **R7. Unrefereed sources.** The library and the manuscript are machine-written and unrefereed. The manuscript is a
  comparison only. The 42 library files read contain no `sorry` and no axiom. Triage checked the restated statements
  against the Lean and recomputed the T1 routes and the main arithmetic (C10). It did not check the Lean against the
  mathematics beyond that.
