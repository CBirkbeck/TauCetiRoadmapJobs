Verdict: design
Name: SwitchActivationAndDetection
Base: none
Owner: none

# Switch activation and detection, Part I: meshes and scans, sweeps over a weighted curve, the propagation of a mask (the class CrossTheory and its proof), and the switching inequality

Filed as board issue #45539. It is Part I of a six-part roadmap. Parts II–VI are the open targets
SwitchActivationAndDetectionPartII–PartVI (#45540–#45544). The design reads the whole filed text in
`packages/SwitchActivationAndDetection/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C10, the general statements G1–G4 and the notes N1–N7 below. The report
(`reports/TARGET-SwitchActivationAndDetection.md`) records the searches and the checks.

The most important items:
- **Design, Part I of a new roadmap, as filed.** No roadmap on main, no open roadmap pull request and
  no board package restates any of the 35 library files of this part. Every other filing on the board
  either supplies it or cites it (report).
- **C3 (named inputs).** Of the filing's suppliers described in words or not yet packaged:
  - ArithmeticSystemsOnShiftedLattices ("ASL") exists nowhere;
  - "the roadmap of board systems" ("T-b") exists nowhere, except that its gates, operators and scripts
    are ExistenceOfInitialSquares 1.1–3.3 (N5);
  - "the roadmap of flags and Gaussian families" ("T-a") now has two filed parts,
    GaussianFamiliesOfFlags (#46258) and GaussianFamiliesOfFlagsPartIII (#46259). What they state is
    cited by filed number; what its unfiled second group will own stays a named input.
  - T-c is PreparationAtComplexPlaces 2.2(c) and T-d is TensorizationAndEdgeCollisions 1.1(c), both
    board designs.
- **C4 (owners of what the filing restates or re-proves).** Among them: the rank-lattice calculus and
  the sorting inequality of exponent 1 are ContinuousRankLatticesAndFiltrationsPartIII 2.1–2.3 (N3,
  N6). The lattice form of Lovász's theorem for step maps is MatroidOptimization §4.7, the addition of
  HyperfiniteLengthCategoriesPartIV (N2).
- **G1–G4 (general statements, principle 3).**
  - G1: the switching inequality at every cutoff, every radius and every weight of good leaves. The
    bound is (2·avg − 1)·v ≤ gain(H) + 2(1 + ρ)·n·k·τ + (1 + ρ)·√n. It asks conditions only at bad
    leaves and no tail field.
  - G2: the fallback for v < n·⟨H, S⟩.
  - G3: the sorting loss and the link of a probe over lattices with an isotone valuation.
  - G4: the report at every depth P ≥ 0.
  - Each is a final target beside the filed one.
- **R1.** The headlines rest on ASL's cone F(L) and on T-b's folded squares, which exist nowhere. So
  `Suggested.lean` can state only the lattice-level and real-analysis statements (C9). The headlines
  are stated in prose.

## Scope

**Why `design`.**
- The target restates one block of the collection's Lean development at commit 25d68c0. All 35 files
  were read (report):
  - §§1–3: `ShaFiniteness/Cross/{Mesh, Scan, Bar, Sweep, Rebate, Stability, Budget, Comparison, Dose,
    Cost, Run, Path, Section, Flag, Reference, Readout, Signal, Estimates, Ready, Accounting, Gate,
    Transport, Theory, Proof}` and `ShaFiniteness/Activation/Route`;
  - §4: `ShaFiniteness/Terminal/{Link, Stage, Loss, Short, Winnable, Renew, Interpolate, Probe,
    Switch}` and `ShaAV/SF/Terminal/Tail`.

  The thirteen files consulted for the forms taken were read as well: `Flags/{Basic, Maps, Push,
  Lives, Simple, Convex, Levels, Meter, Ch}`, `FS/{BranchAPI, BAction}`, `Op/Script` and `Tensor/Tree`.
  None of the 48 files contains `sorry`, `admit` or an axiom. No restated file defines anything by
  choice.
- No roadmap on main, no open roadmap pull request and no board package restates these files.
  `roadmaps grep` finds none of the following on main or at any open head: "SwitchActivationAndDetection",
  "CrossTheory", "switching inequality", "ShaFiniteness/Cross", "ShaFiniteness/Terminal", "folded
  square", "sliding mask", "sorting loss". No board package other than this one names a restated file.
- It continues no existing roadmap in one direction, so it is not a Part II. It is Part I of a new
  roadmap, as filed. Its Parts II–VI are open targets that build on it.
- The name is used nowhere. It is on no main folder, no open head and no `merge-order/ORDER.txt` line.
  On the board only this package and the five later parts carry it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report, "Searches").
- *SwitchActivationAndDetection II–VI* (#45540–#45544) restate other files. Each lists this part's
  files only among those "read for the form of taken objects". Their citations of this part:
  - Part II cites the Conventions;
  - Part III cites the Conventions and §3(a);
  - Part IV cites the Conventions (M), (Q), (S), §2 (traces), §3(a) (routes) and §3(b) (doses);
  - Part V cites §3(a);
  - Part VI cites §3(e) (readout), §3(g) (the class and clause (3) of a report), §4(c) (the probe,
    its free criterion (ii) and its cost formula (iii)) and §4(h). It reads `Terminal/{Stage, Winnable,
    Switch, Probe, Link}`, so it uses §4(a), (d) and (g) too.

  All five are consumers, so there is no merge. Part II's "sorting inequality of exponent 2" for flags
  and its "trimming maps of windows" are other objects (C8).
- *TateShafarevichFinitenessPartII* (#45545) takes CrossTheory as a class argument, with its term
  §3(h). It is a consumer.
- *GaussianFamiliesOfFlags I and III* (#46258, #46259) state the calculus of flags beyond ASL. Each
  names this part among the roadmaps that apply it:
  - Part I names this part's (T-a) with its §§1(e), 2(a)–(c), (f)(3), 3(b), 3(e);
  - Part III names the action and the chambers, with its §§2, 3.

  They are suppliers.
- *TensorizationAndEdgeCollisions I* (design #45786) owns blends (its 1.1(c)) and names this part as
  their consumer. *PreparationAtComplexPlaces I* (design #45826) owns the warp (its 2.2(c)). Both are
  suppliers (N1).
- *ExistenceOfInitialSquares* (design #45324) owns gates (cited from ControlledPermutationNetworks
  1.1–1.2), operators over K[G] and scripts (its 1.1–3.3). It is a supplier (N5).
- *ContinuousRankLatticesAndFiltrations I–III* (open pull requests) own continuous rank lattices,
  isotone valuations, the rank pseudometric and the sorting inequalities (III 1.1, 2.1–2.3, 3.1–3.2).
  They also own square-integrable filtrations and their CAT(0) cone (I Layers 3–8, II Layer 7). The
  first group are suppliers (N3, N6). The second is a comparison for ASL's cone, not the same
  presentation (C3).
- *HyperfiniteLengthCategoriesPartIV* (design) adds the Lovász extension along chains of a lattice to
  MatroidOptimization as §4.7, and its 3.10 compares it. It is a supplier through that addition (N2).
- *Near words, other objects* (C8): HyperfiniteLengthCategoriesPartIV 2.5 (the mesh measure);
  PreparationAtComplexPlacesPartIII (the charge of a step, near-minimisers); Part III of this roadmap
  ("the budget of fees"); Part IV ("the charge of the markers"); Part VI ("schedules" of rounds and
  batches).
- *Libraries.* Neither Mathlib nor Tau Ceti has rank lattices, flags of a rank lattice, stages,
  weighted curves, folded squares, links, probes or schedules. They have what some routes apply:
  - Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak, the core of (Q));
  - Tau Ceti `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Busemann, (B));
  - Tau Ceti `TauCeti.IsSubmodular`;
  - Mathlib `IsSublattice`, `MeasureTheory.tendsto_setIntegral_of_monotone` (§4(e)(i)) and
    `Filter.cofinite`.

**What this roadmap owns.** The four filed layers, in the filed order. §2 needs §1 and §3 needs
§§1–2. §4 needs none of §§1–3, but consumers cite its ids, so it stays Layer 4. Each layer is named by
its mathematics.
1. *Meshes and scans* (§1):
   - meshes of step d and flags with data on a mesh, with the integral formulas (a);
   - the sliding mask and its first moment (b);
   - scans in a stage: stability, the ideal, outputs, defects, the penalty, and the counting
     statements (i)–(vi) (c).
2. *Sweeps over a weighted curve* (§2): bar arrows; sweeps and schedules with their charge at a
   place; the rebate with shortfall; stability on bars; the budget of a schedule; symmetries.
3. *The run of a dose and the class* (§3): routes of gate families; doses with price, quote and cost;
   facts and runs; the propagated flag; the readout; the estimates of a run; the report and the class
   CrossTheory with its corollary; and the proof of the class.
4. *Links, probes, schedules and the switching inequality* (§4): links and matching; the sorting
   loss; probes of twenty fields; schedules of twelve fields and projections; short steps; the bound
   for one projection; families and winning; the switching inequality.

**Headlines.**
- H1, the class CrossTheory (§3(g)), with its corollary.
- H1′, the theorem that the class holds (§3(h)).
- H2, the switching inequality (§4(h)), in its two Lean forms.
- With them stand G1–G4.

**Imported by name and section, never restated.**
- CATZeroSpaces 1.3, 2.1 (main), through Tau Ceti's two declarations above.
- MatroidOptimization 4.4 (main) and §4.7 (the addition of HyperfiniteLengthCategoriesPartIV).
- ContinuousRankLatticesAndFiltrationsPartIII 2.1–2.3 (with 2.2(a), (e), (f)), 3.1–3.2.
- GaussianFamiliesOfFlags §§1(e), 2(a)–(g), 3(b), 3(e) and GaussianFamiliesOfFlagsPartIII §§2(a)–(b),
  3(c)–(d), by filed number.
- TensorizationAndEdgeCollisions 1.1(c); PreparationAtComplexPlaces 2.2(c).
- ExistenceOfInitialSquares 1.1–3.3, with ControlledPermutationNetworks 1.1–1.2 for the gates.
- In words (C3): ASL, T-b and the unfiled group of the flags roadmap.

**Not in this roadmap.**
- The flag cone F(L) of a rank lattice, its operations, the cut calculus, the layer formula and the
  facts (C), (M). They are ASL's (named input). The flag class's closed instance belongs to
  GaussianFamiliesOfFlags (Part I (F)).
- Simple flags, SimpleOn, the layer extension spread and its convexity, the comparison principle for
  layered pairings, grids, step flags, rounding and refinement. They belong to the flags roadmap's
  unfiled second group (named input).
- Stages, weighted curves and their bundles, prices, bars, traces, specialisations and rebates;
  branches and branch actions; folded squares, tapes, menus, slots, histories, charges, motions, and
  the classes TapeTheory and BasicPriceTheory. They are T-b's (named input).
- The manuscript's limit form T → ∞ of the propagation (M2 Theorem 27.6) and its free-cutoff lower
  bound (M2 Theorem 28.4). They are compared, not restated (C2). G1 is this roadmap's own general form
  of H2.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 = 1.1
    (§1), Layer 2 = 2.2 (§2), Layer 3 = 3.3 (§3), Layer 4 = 4.4 (§4). Clause letters and roman items
    stay as filed. The Conventions say once that "§k(x)(y)" is clause (x), item (y) of the section
    whose minor id is k.
  - The filed Conventions' labelled facts (C), (M), (S), (Q), (B) keep their labels (C5).
  - New clauses take the next free letter or item:
    - G1 is 4.4(i);
    - G2 is 4.4(g)(vi);
    - G3 is 4.4(b)(v) and 4.4(c)(iv);
    - G4 is 3.3(h)(ii), the filed statement becoming 3.3(h)(i).
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 3.1, 4.1 and give a table.
  - If a section must be split, split it by clause: 1.1 into (a)–(b) and (c); 3.3 into (a)–(e),
    (f) and (g)–(h); 4.4 into (a)–(c), (d)–(f) and (g)–(i). Each part keeps its clause letters, and
    the table maps every filed §k(x) to its place.
  - Consumers cite filed ids, and none may move:
    - Part II: the Conventions;
    - Part III: the Conventions, §3(a);
    - Part IV: the Conventions (M), (Q), (S), §2, §3(a), §3(b);
    - Part V: §3(a);
    - Part VI: §3(e), §3(g), §4(a), (c), (d), (g), (h);
    - TateShafarevichFinitenessPartII: §3(g), §3(h).
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Page positions equal
    printed pages; running heads were read on every page from 580 to 595. The pages:
    - §27 "Counting common sections to bound the pairing" (pp. 580–589): Lemma 27.2 (p. 580);
      Definitions 27.3, 27.5, Lemma 27.4 and (27.2) (p. 581); Theorem 27.6 with (27.3)–(27.5)
      (p. 582); Lemma 27.8 with (27.6)–(27.7) (p. 583); Definition 27.10 and §27.4 (p. 584);
      Lemma 27.11 (p. 585); (27.10)–(27.11) (p. 586); (27.12) (p. 588);
    - §28 "The gain in the pairing from repeated translations" (pp. 589–595): Definition 28.1 and
      (28.1) (p. 589); Definition 28.3 (p. 590); (28.5) and Theorem 28.4 (p. 591); Lemma 28.5 with
      (28.6)–(28.8) (p. 592); the joint convexity of the cost (p. 593); the superadditivity and the
      four-point bound in the proof of Theorem 28.4 (p. 594).
  - The filed "l.N" numbers are not lines of the service's text of the PDF (§27 is filed at l.27862).
    They are never README locators.
  - The filed comparisons were checked against the PDF (report). Theorem 27.6 is a statement for each
    mask and all large T, with (27.4) h_T(F_M) + ½·E_u p_M(u) ≤ C(M) + o_T(1). Theorem 28.4 has a free
    R ≥ 0, the error k*(Rε + 2τ₂(R)) and the loss (1 + δ)/√N, and (28.5) has 4ht(X) + 4ht(Y).
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. Every filed
    `file:line` lands on its declaration (report), but these numbers are not README locators.
- **C3. Named inputs from roadmaps that exist nowhere or are not yet filed.**
  - ASL, T-b and the unfiled second group of the flags roadmap are named inputs, written as the filing
    writes them. They go in contract paragraphs headed "Taken, not restated", with the library files
    as locators (`HeckeWeil/AR/*` for ASL; `Flags/{Simple, Convex, Levels}` for the flags group;
    `FS/*`, `Tape/*`, `Ops/*`, `Op/*` for T-b).
  - They are never cited on *Needs:* lines. The section check reads a supplier that is on neither main
    nor a content pull request as UNRESOLVED.
  - What each provides, so that the design states it once:
    - *ASL*: F(L) for a rank lattice L under FlagTheory, with cut, ind, ≤, ⊓, ⊔, 0, shift, dilation, ∔,
      clip, chord, anchor, InCap, len, rate, dist, ‖·‖ and ⟨·,·⟩ (§§1–3, 9); the CAT(0) property of
      F(L) (§1(c)), which gives (Q) and (B) through CATZeroSpaces 1.3, 2.1; the cut calculus (§11(a));
      the layer formula (§12(c)(iv)); (C) and (M) (§13(b), (c)); and the statement FlagTheory (§9(d)).
    - *The flags roadmap's unfiled group*: simple flags and SimpleOn; spread and its convexity along
      chords for submodular h vanishing at ⊥; the comparison principle for layered pairings; grids,
      step flags, rounding and refinement.
    - *T-b*: everything the filing lists under (T-b), except what N5 assigns to ExistenceOfInitialSquares.
  - When a named input is filed, its paragraph becomes a *Needs:* citation.
  - ContinuousRankLatticesAndFiltrations I Layers 3–8 and II Layers 4, 7 (L² filtrations of a
    continuous rank lattice, their metric cone with norm and pairing, and the cone theorem) plan
    objects of the same kind as ASL's cone. The design names them in a Comparison paragraph of the
    Conventions and does not identify them with F(L). The identification would be a theorem about
    FlagTheory, which belongs to the flags roadmap.
- **C4. Owners of what the filing restates, re-proves or takes.**
  - The rank-lattice calculus used throughout (len, gap, d₁, the modular law, |len a − len b| ≤ d₁,
    d₁ of comparable elements) is ContinuousRankLatticesAndFiltrationsPartIII 2.1–2.3, 3.1–3.2. This
    follows the dictionary of GaussianFamiliesOfFlags (its (R)).
  - The last step of the filed route of §4(b)(iv), the sorting inequality of a valued lattice, is
    ContinuousRankLatticesAndFiltrationsPartIII 2.2(e). The design cites it and does not re-prove it.
  - (Q) is CATZeroSpaces 1.3 (Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) at the points
    (y, x, z, w), read through ⟨a, b⟩ = (‖a‖² + ‖b‖² − d(a, b)²)/2. (B) is CATZeroSpaces 2.1 (Tau Ceti
    `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`). Both apply once F(L) is CAT(0) (ASL).
  - The lattice form of Lovász's theorem for step maps is MatroidOptimization §4.7 (N2), with
    MatroidOptimization 4.4.
  - Push, Grade and Embed, the induced map, its limits, the chord defect and graded pushes are
    GaussianFamiliesOfFlags §2(a)–(g). Lives is its §3(b); weighted products and their flags are its
    §§1(e), 3(e).
  - Meters (Gaussian families with their gate action and dial), chambers and Ch are
    GaussianFamiliesOfFlagsPartIII §§2(a)–(b), 3(c)–(d).
  - The warp is PreparationAtComplexPlaces 2.2(c). Blend trees with eval and avg are
    TensorizationAndEdgeCollisions 1.1(c).
- **C5. The labelled facts of the Conventions.** (C), (M), (S), (Q) and (B) stay labelled paragraphs of
  the Conventions, each with its owner (C4) and, for (S), its one-line deduction from (C) at u = 1/2.
  Part IV cites (M), (Q) and (S) by these labels.
- **C6. The two Lean forms of H2.** State one theorem with the tail bound τ, as the abelian file has it
  (`switching_of_tail`). The elliptic file's form (`switching`) is the case τ = tail = 10^(−80), with
  hypothesis field (9). Keep the filed sentence that no sign is asked of τ. G1 is stated beside both.
- **C7. Statuses.** As filed:
  - T1 means a complete route from Mathlib, the cited sections and the named laws;
  - T2 means an exact statement with the Lean's steps named in order;
  - definitions have no status.

  Every theorem of this part has a closed Lean term under the class arguments its statement lists
  (FlagTheory, TapeTheory, BasicPriceTheory). None is a deep term. G1–G4 are T1 given the statements
  they generalise and the cited sections; their routes are written in full (Final targets).
- **C8. Homonyms.** The Conventions say once which object each word names here, and which it does not:
  - mesh: here a grid of equal jumps, not HyperfiniteLengthCategoriesPartIV 2.5's mesh measure;
  - schedule: here two things, the schedule of cuts of a sweep (§2(b)) and the schedule of flags
    (§4(d)), both distinct from Part VI's schedules of rounds;
  - charge: here the penalty of a sweep at a place, not Part IV's charge of the markers nor
    PreparationAtComplexPlacesPartIII's charge of a step;
  - budget: here §2(e) and clause (9) of a report, not Part III's budget of fees;
  - trim: here relative clipping of flags, not Part II's trimming maps of windows;
  - probe and link: here §4(a), (c), nowhere else on the board.
- **C9. `Suggested.lean`.**
  - The headlines quantify over F(L) (ASL) and over folded squares (T-b). Neither is in the pinned
    libraries, and defining them is not a simple definition. Stating them would need sorry'd data, so
    `Suggested.lean` does not state H1, H1′ or H2. Its module docstring states them in prose.
  - It states, with sorry, the statements that need only lattices and reals:
    - G3: the sorting loss (i)–(iv) and the link of a probe (c)(i)–(ii), for lattices with ⊥, ⊤ and a
      modular monotone function len, with d₁(a, b) = 2·len(a ⊔ b) − len a − len b. Its simple
      definitions are Grade, loss and the link axioms.
    - §4(a): free pairs of a link are closed under ⊓ and ⊔, and (⊤, ⊤), (⊥, ⊥) are free.
    - §4(e)(i): for R ≥ 0, a monotone ω with 0 ≤ ω ≤ B and an integrable f with
      |f(t)| ≤ ω(t) − ω(t − R), |∫f| ≤ R·B.
  - It imports only the Mathlib modules these need (order, sublattices, the Bochner integral), not
    all of Mathlib, and no `set_option`.
- **C10. Choice and declaration names.**
  - No restated file defines a datum by choice (grep for `.choose`, `Classical.choice`, `epsilon`,
    `opaque` in the 35 files finds nothing).
  - The choices in the consulted files belong to their owners: `reading` in `Flags/Meter.lean` is
    GaussianFamiliesOfFlagsPartIII's, and `qExponent` in `Op/Script.lean` is ExistenceOfInitialSquares'
    G1(a).
  - The design reuses no declaration name of the collection (`Report`, `CrossTheory`, `Schedule`,
    `Projection`, `Probe`, `Link`, `Family`, `Mesh`, `Scan`, `Sweep`) without its own namespace.

### Notes for the design

- **N1 (PreparationAtComplexPlaces 2.2(c)).** That brief's C1 lists Parts II, III and V of this
  roadmap as citing its §2(c). This part cites it too (§3(a), the route of a gate family is the warp
  of a bijective arrow). The supplier's consumer list should add SwitchActivationAndDetection Part I.
  TensorizationAndEdgeCollisions' brief already names this part for 1.1(c).
- **N2 (Lovász's theorem for step maps).** The filing cites "MatroidOptimization §4.4 written in
  HyperfiniteLengthCategories Part IV §10". In that design §10 is 3.10, whose Comparison refers the
  general form to MatroidOptimization §4.7, "the Lovász extension along chains of a lattice". That
  section is the addition written in HyperfiniteLengthCategoriesPartIV's Exact supplier contracts. It
  holds for any lattice with ⊥ and ⊤ and values in a linearly ordered field. The convexity used in
  §4(a)(iii) is its submodular case on the sublattice D × D of L × L, with the chord of flags read as
  the step-map combination (the flags group, named input). Cite MatroidOptimization §4.7 and keep 4.4
  as the classical case.
- **N3 (sorting inequality).** See C4. The identities (b)(i), (iii) use only the modular law in L and in
  M and the monotonicity of f; (b)(iv) adds the triangle inequality and
  ContinuousRankLatticesAndFiltrationsPartIII 2.2(e). This is G3.
- **N4 (GaussianFamiliesOfFlags in §4(g)).**
  - The first limit of (g)(iv) uses π_q 0 = 0 and the definition of the pairing (GFF §2(c)(3), §2(d)(3)).
  - The second limit is GFF §2(e)(1) with c = d, followed by §2(d)(3).
  - The inequality d·⟨x, y⟩ ≤ ⟨πx, πy⟩ in (g)(iii) is GFF §2(f)(9).
  - "π is √d-Lipschitz" is GFF §2(c)(14).

  Cite them by these numbers.
- **N5 (gates, operators and scripts).** ExistenceOfInitialSquares owns these (C4 of its brief):
  - gates are ControlledPermutationNetworks 1.1–1.2;
  - operators over K[G] with Good, Rat, cost and the operator gate(k) are its 1.1–2.2;
  - scripts with their Galois number field K and the scalar powers qpow (the filing's pow(q, e)) are
    its 3.3.

  Branches, g(𝔇), branch operators and branch actions (`FS/Branch*`, `FS/BAction`) stay with T-b.
- **N6 (rank lattices).** A rank lattice of ASL §2(a) is, in ContinuousRankLatticesAndFiltrationsPartIII's
  terms, a bounded metric lattice with positive valuation vanishing at ⊥ and complete metric. This is
  GaussianFamiliesOfFlags' dictionary (R). The design writes the dictionary once in its Conventions.
- **N7 (unramified primes).** A dose at p asks p unramified in K (§3(b)). The restriction comes from
  T-b: its charges and valid histories are defined at unramified primes (`Cross/Dose.lean` uses
  `stored_charges` with the dose's `active` field). This roadmap does not own those objects. The
  sources state nothing at ramified primes, so no general statement is made here. A Checks paragraph
  of 3.3 says so and names T-b as the place where a ramified version would go. q ≠ p is needed by fact
  (5) and is not a restriction of this kind.

## Final targets

Notation as in the filed Conventions; F(L) is ASL's cone (named input).

**H1. The class CrossTheory (§3(g)).** Assume TapeTheory and FlagTheory at level 1. Let 𝔇 be a script,
S a folded square over 𝔇, p a prime, R a dose of S at p, s an entry of the menu, q a prime, and d, P
reals. A *report* of (R, s, q, d, P) is a pair of maps

- flag : Cut(Sl_s) → F(Cut V(d)),
- penalty : Cut(Sl_s) × {embeddings u of K over p} → ℝ,

with the following, for all cuts M, N of the slot with Mask_s(M), Mask_s(N):
- (3) flag(M) is simple;
- (4) every cut(flag M, t) is Good in V(d);
- (5) d(flag M, (readout_(q,d))_* price) ≤ √d·(w_s + d);
- (6) len flag(M) = d·(len price − (w_s − len M));
- (7) for every A ∈ State(S) living in the cheap lattice with len A = 0:
  d·(Σ_v weight(v)·⟨Q_v, A⟩ + ⟨ind M, (realize_s)_* A⟩) ≤ ⟨flag M, (readout_(q,d))_* A⟩;
- (8) penalty(M, u) ≥ 0 for every u;
- (9) (∫ −price_(V(d))(cut(flag M, t)) dt)/d + (Σ_u penalty(M, u))/(2·g(𝔇)) ≤ cost_s(M) + ν_s·d;
- (10) for every gate k fixed by R and every u, with tr = tr_((p,u),P) on V(d):
  ∫ d₁(tr(sendMotion_(d,k)(cut(flag M, t))), tr(cut(flag N, t))) dt ≤
  d·(d₁(bar_s(u, P)(vert_s(gate k)(M)), bar_s(u, P)(N)) + penalty(M, u) + penalty(N, u)).

CrossTheory says: for all 𝔇, S, p, R, s, every prime q ≠ p and all d > 0, P > 0, a report of
(R, s, q, d, P) exists. Locator: `ShaFiniteness/Cross/Theory.lean`, `FS.Dose.Report` and
`CrossTheory`. Comparison: M2 Theorem 27.6 (p. 582).

**Corollary (§3(g)).** Under CrossTheory, cost_s(M) ≥ 0 for every dose R, entry s and mask M of s.
Locator: `FS.Dose.cost_nonneg`. Status T1 given the laws of T-b that its route names.

**H1′. The class holds (§3(h)).** Under TapeTheory, FlagTheory at level 1 and BasicPriceTheory,
CrossTheory holds. It is a theorem, not an instance. Locator: `ShaFiniteness/Cross/Proof.lean`,
`crossTheory`.

**H2. The switching inequality (§4(h)).** Assume FlagTheory at one universe. Let L, M be rank lattices of
it, m a meter on F(L), n, k ≥ 0, moves an assignment of gate sets to steps and sides, S ∈ F(L), and s a
schedule for (m, moves, S) (the twelve fields of §4(d)). Let τ be a real with
d(D_(j,i), trim(A_j, D_(j,i))) ≤ τ for all j < n and i ≤ k. Let α be a set, leaf : α → F(L) and good a
decidable predicate on α, with leaf(a) invariant and ⟨leaf(a), S⟩ = 0 for every a. Let H ∈ F(L) be
invariant. Let Θ be a blend tree over α with d(eval(Θ, leaf), H) ≤ 1 and avg(Θ, 1_good) ≥ 9/10, and let
v > 0 with Winnable(S, leaf, good, v). Then

  0.8·v ≤ gain(H) + n·k·(6·τ) + 3·√n,

where gain(H) = ⟨H, T_n⟩ − ⟨H, T_0⟩. Locators: `ShaAV/SF/Terminal/Tail.lean`,
`Terminal.Schedule.switching_of_tail`. The case τ = tail is `ShaFiniteness/Terminal/Switch.lean`,
`Terminal.Schedule.switching` (C6). Comparison: M2 Theorem 28.4 (p. 591).

**G1. The switching inequality at every cutoff, radius and weight (4.4(i)).** Fix a real c ≥ 0. Write
trim_c(a, x) = (x ⊓ (a + c)) ⊔ (a − c), and read merit, Carries, Won and Winnable with width 2c in
place of width. Let s satisfy the fields (1)–(8) and (10)–(12) of a schedule (field (9) is not asked).
Let τ be a real with d(D_(j,i), trim_c(A_j, D_(j,i))) ≤ τ for all j < n and i ≤ k. Let leaf and good be
such that, for every a with good(a) false, leaf(a) is invariant and ⟨leaf(a), S⟩ ≥ 0. Let H be
invariant, Θ a blend tree over α, ρ ≥ 0 with d(eval(Θ, leaf), H) ≤ ρ, and v > 0 with
Winnable_c(S, leaf, good, v). Then

  (2·avg(Θ, 1_good) − 1)·v ≤ gain(H) + 2(1 + ρ)·n·k·τ + (1 + ρ)·√n.

- *Route.* The filed Steps 1–3 with three changes:
  - in Step 1, Carries.change with r + d(π_q N, π_q H) ≤ (1 + ρ)·√d + ε, then (f)(iv) at
    r = (1 + ρ)·√d + ε, then q → ∞ ((g)(iv)), division by d, and ε → 0;
  - in Step 2, a good leaf uses only Winnable, and a bad leaf uses G2 at −v < 0 ≤ n·⟨leaf a, S⟩;
  - (f) uses field (9) nowhere once τ is given (the abelian file's route), and Short holds with width
    2c for every c ≥ 0.
- *H2 is a case.* Take c = 10^90 and ρ = 1, so the bound is 4nkτ + 2√n. If n ≥ 1, τ ≥ 0, since the
  index set is nonempty; if n = 0, nkτ = 0. Hence 4nkτ + 2√n ≤ 6nkτ + 3√n. And 0.8·v ≤ (2·avg − 1)·v
  when avg ≥ 9/10 and v > 0.
- The Lean's own comment on the constants (`Terminal/Stage.lean`) says they need not vary, "since we
  are targeting a contradiction". M2 Theorem 28.4 has a free cutoff R.

**G2. The fallback at a nonnegative signal (4.4(g)(vi)).** For a projection with scale d > 0, an
invariant H and a real v < n·⟨H, S⟩: Won_p(S, H, v). The filed (g)(iii) is the case ⟨H, S⟩ = 0,
v < 0. Route: the filed one, with v·d < n·d·⟨H, S⟩ ≤ n·⟨πH, πS⟩ (GaussianFamiliesOfFlags §2(f)(9), n ≥ 0).

**G3. Sorting loss and probe links over valued lattices (4.4(b)(v), 4.4(c)(iv)).** Let L, M and the M_i
be lattices with ⊥ and ⊤, each with an isotone valuation len (ContinuousRankLatticesAndFiltrationsPartIII
2.1), and let d₁ be its rank pseudometric (2.2). Then:
- §4(b)(i)–(iv) hold for maps f, g with Grade(p, f), Grade(p, g);
- §4(c)(i)–(ii) hold for a probe whose fields [1]–[20] are read in these lattices.

No completeness, no strictness of len and no universe condition is used. The routes use the modular
law in each lattice, monotonicity of graded maps, |len a − len b| ≤ d₁(a, b) (2.2(f)) and the sorting
inequality (2.2(e)). The filed statements are the case of rank lattices.

**G4. The report at every depth (3.3(h)(ii)).** Under TapeTheory, FlagTheory at level 1 and
BasicPriceTheory, for every dose R at p, entry s, prime q ≠ p, d > 0 and P ≥ 0, a report of
(R, s, q, d, P) exists. Route: the filed route of (h). Its Lean steps use only 0 ≤ P (the charge, the
budget (f)(vi) and the comparison (f)(viii) take `hP.le`). The class keeps P > 0 as filed.

**Other statements of the part** (not headlines, all with closed Lean terms; ids as filed):
- §1(a)–(c): the mesh formulas, the first moment and the six scan statements;
- §2(a)–(f): bar arrows, the charge, the rebate with shortfall, stability, the budget and symmetries;
- §3(a)–(f): routes, doses, facts and runs, the propagated flag, the readout and the estimates;
- §4(a)–(g): links and joint convexity, the sorting loss, probes and their cost formula, schedules
  and projections, short steps, the bound for one projection, and families with interpolation.

## Suppliers

On main:
- **CATZeroSpaces** 1.3 (Reshetnyak; Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) and 2.1
  (Busemann; Tau Ceti `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`). The core of (Q) and of
  (B), applied in §4(f)(iii)–(iv) and §4(g)(ii). They apply to F(L) through ASL's CAT(0) property.
- **MatroidOptimization** 4.4 (Lovász's theorem) and §4.7 (N2), for §4(a)(iii) through the flags group's
  convexity.

Open roadmap pull requests:
- **ContinuousRankLatticesAndFiltrationsPartIII** 2.1–2.3 (with 2.2(a), (e), (f)), 3.1–3.2 (merge
  order 7). Used for the rank-lattice calculus throughout (N6), and for §4(b) and G3.
- **ContinuousRankLatticesAndFiltrations**, **…PartII**: comparison only (C3).

Board designs (briefs written):
- **TensorizationAndEdgeCollisions** 1.1(c): blend trees, eval and avg (§4(h)).
- **PreparationAtComplexPlaces** 2.2(c): the warp (§3(a)).
- **ExistenceOfInitialSquares** 1.1–3.3, with ControlledPermutationNetworks 1.1–1.2 (open pull request,
  merge order 590): gates, operators and scripts (N5).
- **HyperfiniteLengthCategoriesPartIV** (merge order 531): its addition MatroidOptimization §4.7; its
  3.10 as comparison.

Board targets (no brief yet):
- **GaussianFamiliesOfFlags** (#46258) §§1(e), 2(a)–(g), 3(b), 3(e): weighted products, the three
  classes of maps, the induced map, limits, chord defect, graded maps and embeddings, flags living on a
  sublattice, flags on a weighted product (C4, N4).
- **GaussianFamiliesOfFlagsPartIII** (#46259) §§2(a)–(b), 3(c)–(d): meters, the gate action, chambers
  and Ch (§4(d), §3(e)).

Named inputs (C3), searched and absent from main, the open pull requests, the board packages and the
board issues:
- **ArithmeticSystemsOnShiftedLattices** §§1–3, 9, 11–13.
- **The flags roadmap's unfiled group**: simple flags, the layer extension and its convexity, the
  comparison principle, grids, rounding.
- **The roadmap of board systems**, all of it except N5.

The filing asks no supplier for an addition ("Nothing is added to another roadmap"), and this brief
records none.

Merge order: after ContinuousRankLatticesAndFiltrationsPartIII, HyperfiniteLengthCategoriesPartIV,
ControlledPermutationNetworks, ExistenceOfInitialSquares, GaussianFamiliesOfFlags (I, III),
TensorizationAndEdgeCollisions and PreparationAtComplexPlaces once they are ordered. Before Parts II–VI
of this roadmap and TateShafarevichFinitenessPartII. No supplier names this part on a *Needs* line or
as anything but a consumer, so there is no cycle.

## Consumers

Name these only under Downstream consumers.
- **SwitchActivationAndDetectionPartII** (#45540): the Conventions.
- **SwitchActivationAndDetectionPartIII** (#45541): the Conventions, §3(a).
- **SwitchActivationAndDetectionPartIV** (#45542): the Conventions (M), (Q), (S); §2 (traces); §3(a);
  §3(b).
- **SwitchActivationAndDetectionPartV** (#45543): §3(a).
- **SwitchActivationAndDetectionPartVI** (#45544): §3(e) (the readout as a projection), §3(g)
  (CrossTheory as a class argument, clause (3) of a report), §4(a), (c) (probes, the free criterion and
  the cost formula), §4(d), (g), (h).
- **TateShafarevichFinitenessPartII** (#45545): CrossTheory with its term §3(h), one of the class
  terms it assembles (its access class AccessV takes CrossTheory as an argument).
- Through these, the family's end goal: TateShafarevichFiniteness (main), not a direct consumer.

## Sources

Both sources are in `packages/SwitchActivationAndDetection/sources.toml`, under the keys of the family's
other briefs. The service fetched each from the authors' repository at commit 25d68c0, licence class
`author-page` (Apache-2.0), status certified. `sources check` reports 0 problems.
- **OAI26TSF**: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*,
  OpenAI Math Release preprint, December 19, 2026 edition. Not peer reviewed. Comparisons only, by
  printed number and page (C2).
- **OAI26lib**: the formal library in the same repository, `lean/OAI/NumberTheory`. Machine-written,
  not refereed. Read as text, cited by file and declaration (C2).

No book or paper is cited by the filing. The roadmaps it cites are internal. No text is missing, and
`needs-references.toml` was not written.

## Risks

- **R1. Suppliers that exist nowhere.**
  - ASL, T-b (beyond N5) and the flags roadmap's unfiled group carry the cone F(L), the folded squares
    and the simple-flag calculus. Every headline needs them.
  - The section check will read these as UNRESOLVED until they are packaged. That is sequencing, not a
    defect of this roadmap.
  - `Suggested.lean` cannot state the headlines without sorry'd data (C9).
- **R2. Supplier designs not yet written.** GaussianFamiliesOfFlags I and III have no brief.
  TensorizationAndEdgeCollisions, PreparationAtComplexPlaces, ExistenceOfInitialSquares and
  HyperfiniteLengthCategoriesPartIV have briefs or designs but are not merged. Their section ids may
  still move. The ids cited here are those of their briefs and filings (C4).
- **R3. The weight of T-b in §§1–3.** Twenty-four of the twenty-five files of §§1–3 (all but
  `Cross/Mesh`) speak of stages, weighted curves or folded squares. The design must write T-b's objects once, in contract
  paragraphs, without restating T-b's laws. Otherwise this roadmap would plan T-b a second time.
- **R4. Machine-written, unrefereed sources.** The manuscript and the library are raw research data by
  their publisher's own account. Every theorem here has a closed Lean term, but the terms rest on the
  class arguments named, which are T-b's and ASL's.
- **R5. Unramified primes (N7).** The restriction is T-b's and is not lifted here. A reviewer may ask
  for the general statement, which this roadmap cannot give without owning T-b's charges.
