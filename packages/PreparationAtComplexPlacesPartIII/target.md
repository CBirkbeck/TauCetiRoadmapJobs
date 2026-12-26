Verdict: part-ii
Name: PreparationAtComplexPlacesPartIII
Base: PreparationAtComplexPlaces
Owner: none

# Preparation at complex places, Part III: recipes, freshness and offsets, the charge of a descent step, the Gaussian picture, the tapered comparator and the seed, and the descent to a prepared flag

Filed as board issue #45487. It is Part III, the closing part, of a three-part roadmap.
- Part I is the design PreparationAtComplexPlaces (#45826; brief `packages/PreparationAtComplexPlaces/target.md`).
- Part II is the design PreparationAtComplexPlacesPartII (#45823; brief
  `packages/PreparationAtComplexPlacesPartII/target.md`).

The design reads the whole filed text in `packages/PreparationAtComplexPlacesPartIII/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C12, the general statements G1–G2 and the notes N1–N4 below. The
report (`reports/TARGET-PreparationAtComplexPlacesPartIII.md`) records the searches and the checks.

The most important items:
- **Part III of PreparationAtComplexPlaces.** It continues Parts I and II in the one direction they point. It takes
  their kits, workshops, layouts, tests, canvases, tapers, frames, bins, the schedule and localisation, and it proves
  the roadmap's headline (§6(c)): prepared flags exist at the complex places, a theorem in the elliptic form and an
  instance of the class of §1(h) in the abelian form. No roadmap on main, no open pull request and no board package
  restates the 41 library files it restates.
- **No merge.** Five open targets cite this part, and all five are consumers:
  - SwitchActivationAndDetection Parts II–V (#45540–#45543) cite §1(a)–(h);
  - TateShafarevichFinitenessPartII (#45545) takes the class of §6(c).

  GaussianFamiliesOfFlags (#46258, #46259), filed today, is the "roadmap of flags and Gaussian families" of the filing.
  It is a supplier: it names this part only among the roadmaps that apply it.
- **C3 (named inputs).** Of the filing's three roadmaps "described in words":
  - the roadmap of flags and Gaussian families now has two filed parts (GaussianFamiliesOfFlags Parts I and III).
    What those parts state is cited by filed number. What its unfiled parts will own stays a named input, among it the
    step inequality (S);
  - the roadmap of board systems (T-b) and ArithmeticSystemsOnShiftedLattices (AS) still exist nowhere.
- **C11 (no second owner of the spectral blocks).** The filing restates `Tape/Blocks`. That file is Part I 2.2(a)
  applied to the tape's spectral action, so the design cites Part I and does not restate it.
- **G1 (cuts of flags whose law has bounded density).** The filed §4(a) is the case v ≥ 1 of a statement that holds for
  every density bound c > 0 and every rate.
- **R1–R3.** The section check will read most suppliers as UNRESOLVED until they are packaged. That is sequencing. The
  acceptance test can state the headline only in prose; `Suggested.lean` states its elementary sections (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development, in its elliptic and abelian forms. All files
  were read at commit 25d68c0 (report). None contains `sorry`, `admit`, an axiom or a choice definition.
  - Elliptic: `ShaFiniteness/Tape/Blocks` and `ShaFiniteness/Arch/{Interface, Recipe, Fresh, Readdress, Exchange,
    Candidate, Offset, Mold, Surcharge, ChargeStep, DescentData, DescentStep, Charge, Gaussian, Image, ImageMatch,
    ImageTor, Focus, Enlarge, Foil, FoilMove, Seed, Descent, Proof}`.
  - Abelian: `ShaAV/SF/Arch/{Interface, Offset, DescentData, DescentStep, Charge, Image, ImageMatch, ImageTor, Focus,
    Enlarge, Clip, Foil, FoilMove, Seed, Descent, Proof}`.
  - Located for the forms taken, not restated: `ShaFiniteness/Arch/Params`, `ShaAV/SF/Arch/Params`,
    `ShaFiniteness/Gauge/Tilt`, `ShaFiniteness/Direct/Step`.
- It builds directly on the objects of Parts I and II and finishes their line of supply I → II → III:
  - Part I: action data and dyadic sizes, layouts, the two tests, workshops, Tri and Eligible (1.1(c)–(g)); spectral
    blocks, containment, warps and leakage (2.2(a)–(d)); canvases, tapers, gluing of tiles and Sharp (3.3(d), (g)–(i));
    bijectivity of eligible operators (4.4(d));
  - Part II: scales and fitting, frames and their validity, matching (1.1(a)–(e)); the kit and workshop frames and the
    properties of testF and testO (1.2(a)–(c)); orbits, bins and the binary schedule (2.3(c)–(e)); localisation and the
    flow of the formal test (2.4(b)–(c)).
- The headline of the whole roadmap is here. Part I and Part II have no headline of their own (their briefs).
- The name is free. `roadmaps grep` finds "PreparationAtComplexPlaces" neither on main nor at any open head. The name
  is absent from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from
  `scratch/board-packages-index.txt` (empty today). On the board only this package and the issues above name it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *Parts I and II* restate other files (their briefs list them): no file of this part appears there. They name this part
  only under their downstream consumers.
- *GaussianFamiliesOfFlags* (#46258 Part I, #46259 Part III) restates `Flags/*` and `HeckeWeil/AR/*`. It plans
  lattices, maps and sums of flags, the tail bound, registers, Gaussian families, chambers, balanced readings and
  reading flags. Its unfiled parts will hold finite-step flags, rounding, and the direct decompositions with the descent
  step. It plans none of this part's files. Its Part III §7 lists what this part takes from it ("its Part III (F)").
  It is a supplier.
- *SwitchActivationAndDetection II–V* cite §1 ("Part III §1", §1(c)–(d), §1(a), (c), (e), §1(a)–(h)) and read
  `Arch/Interface.lean` "for the forms taken". SAD IV states its own induction over recipes. They are consumers.
- *TateShafarevichFinitenessPartII* takes ArchTheoryV (§6(c)) as a class argument. It is a consumer.
- *TensorizationAndEdgeCollisionsPartII* (design #45804) owns mixers, the rare-differences bound and meters that split
  along blocks (its 1.1(a)–(c)). It names this part as a consumer.
- *Other near words* name other objects (C8): SimultaneousVerticalRestrictionPartII (#46287), near-minimisers of a
  penalised cost; ObstructionToMixingPartIII, recipes of signed phase shifts; Poincare3D (main), ε-near-minimizers of
  disks; RestrictionSpacesOfStationsPartII and ArithmeticTensorProductFormulaPartVI (open pull requests), surcharges.
- *Libraries.* Neither Mathlib nor Tau Ceti has tapes, operators over a group algebra of gates, flags of a rank lattice,
  recipes, ports or workshops. They have what §4(a) applies:
  - Tau Ceti `TauCeti.Probability.gaussianReal_apply_le`, `gaussianReal_Icc_le` and `gaussianPDFReal_le`;
  - Mathlib `ProbabilityTheory.gaussianReal_apply`.

**What this roadmap owns.** The filed sections in the filed order, which the dependencies force:
- §2 needs §1's vocabulary;
- §3 needs §2's competitors and offsets;
- §4(f) needs §3(f)(i) (the tests are automorphisms on bits);
- §5 needs §4's picture, focus and enlargement;
- §6 needs all of them.

Each layer is named by its mathematics:
1. *The class and the calculus of recipe cuts* (§§1–2):
   - fresh cuts, automorphisms on bits, recipes, calibration;
   - the workshop label and offset; seeds and prepared pairs; the class;
   - laws of recipes and freshness; readdressing and exchange of ports;
   - competitors and the near-minimiser theorem; offsets and their stability under triangular operators.
2. *One descent step and its charge* (§3): molds and surcharges; limits of spreads; the height of one step; descent data;
   one step of the formal test; the charge.
3. *The Gaussian picture, the comparator and the seed* (§§4–5):
   - cuts of Gaussian flags (G1);
   - the picture and its matching; torsion transmission; focus and absorption; enlargement;
   - clipped nested readings; the foil; the movement of the foil and the comparator; the seed and the start.
4. *Descent to a prepared flag* (§6): the descent theorem and the headline in both forms.

**Headline** (§6(c), final target H below). It is the roadmap's headline. Its manuscript counterpart is M2 Theorem 25.5
"Measurement and preparation" (p. 547) with Lemma 26.6 "From half to full offset" (p. 567), as a comparison.

**Imported by name and section, never restated.**
- Part I by its brief's ids: 1.1(c)–(g), 2.2(a)–(d), 3.3(d), (g)(iii), (h)(ii), (i), 4.4(d) (table in C4).
- Part II by its brief's ids: Conventions (the gauge and the scales), 1.1(a)–(e), 1.2(a)–(c), 2.3(c)–(e), 2.4(b)–(c).
- GaussianFamiliesOfFlags (#46258) and GaussianFamiliesOfFlagsPartIII (#46259) by filed number (C3).
- TensorizationAndEdgeCollisionsPartII 1.1(a)–(c).
- ExistenceOfInitialSquares 1.1–1.3; IndexBoundsOnSubquotients 3.14(a); HyperfiniteLengthCategories 3.7(d).
- EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPointsPartV 1.1(a), AbelianTorsorPointsPartV 1.1(b)–(c).
- CATZeroSpaces 1.1 (main), the core of (S).
- In words (C3): T-b, AS and the unfiled parts of GaussianFamiliesOfFlags.

**Not in this roadmap.**
- The step inequality (S). It is a named input of the unfiled part of GaussianFamiliesOfFlags on direct decompositions
  and the descent step (C3).
- The tape's spectral blocks, their masks, the splitting criterion and the cut formula of the offset flag (C11): Part I
  2.2(a).
- The scales of `Arch/Params.lean` (Part II 1.1(a)) and the gauge with its bucket bounds (Part II's Conventions,
  T-b). This part defines only torStep (§4(d)), mist and tol (§3(e)), bevel and the ribbon (§5(b)) (C12).
- The primer and the activation of switches that consume the class: SwitchActivationAndDetection.
- The flag class's closed instance (`Flags/Canonical.lean`). It belongs to GaussianFamiliesOfFlags, Part I (F), and a
  Classification line names it.

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), 1.2 (§2); Layer 2 = 2.3 (§3); Layer 3 = 3.4
    (§4), 3.5 (§5); Layer 4 = 4.6 (§6). Clause letters and roman items stay as filed. The Conventions say once that
    "§k(x)(y)" is clause (x), item (y) of the section whose minor id is k.
  - If a check refuses ids that are not contiguous, number 1.1–1.2, 2.1, 3.1–3.2, 4.1 and give a table.
  - New clauses: G1 is 3.4(a′), read before (a), whose (i)–(v) become its cases. G2 is 1.2(g′), read before (g).
  - Consumers cite filed ids, and none may move:
    - SwitchActivationAndDetection II: §1;
    - SwitchActivationAndDetection III: §1(c)–(d);
    - SwitchActivationAndDetection IV: §1(a), (c), (e);
    - SwitchActivationAndDetection V: §1(a)–(h), §1(h);
    - TateShafarevichFinitenessPartII: §6(c);
    - GaussianFamiliesOfFlagsPartIII §7: the conventions (F) of this part.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages: running heads were
    read on pp. 547, 557, 558, 560, 561 and 567. The pages:
    - Theorem 25.5 "Measurement and preparation" (p. 547);
    - Definition 25.11 "Modification at the ends of the colors" (p. 557);
    - Definition 25.12 "Bin reading" (p. 558);
    - §25.7 "An almost invariant flag for formal translations" (p. 560), with Lemma 25.13 "Descent inequality" and
      (25.14) (p. 560);
    - the comparison flag W′ and the end of the proof of Theorem 25.5 (pp. 561–562);
    - §26.3 and Lemma 26.6 "From half to full offset" (p. 567).
  - The filed `l.` numbers are lines of the TeX source. For example, the filed l.26243 for Theorem 25.5 sits at line
    27339 of the service's text of the PDF. They are never README locators.
  - Every filed comparison with M2 was checked against the PDF (report):
    - the o(1) of (25.2)–(25.3);
    - P^(−20A*) at half the offset in (25.4) and at most P^(43A*) moves;
    - the start from ray cuts, 0 and the whole object;
    - 0 ≤ η ≤ 1 and the error O(H₀ε) in (25.14);
    - P^(−8A*) and D(Z) ≥ −O(sL⁴) in Lemma 26.6.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line. Every filed
    `file:line` of the 41 restated files lands on its declaration (report).
- **C3. Named inputs.**
  - *GaussianFamiliesOfFlags (T-a), filed parts.* These are filed targets with no brief yet. Cite them by filed number
    in the bare form (C4), as Part II's brief cited Part I before Part I had a brief:
    - Part I (#46258), Conventions (F): the flag class and F(L);
    - Part III (#46259):
      - Gaussian families with action and dial (§2);
      - chamber points Ch(I, ·) (§3(d));
      - the tensor law (§3(e)), which is `Calibrated`'s field `tensor`;
      - the product rule for levels at rate 1 (§3(g)(3));
      - balanced readings, their gate equivalence and products (§5(c)(5), (8)–(9));
      - reading flags and scaled readings: law, norm, orthogonal sums and nested readings (§6(c)(7), (9), (10),
        §6(d)(3)–(5)).
    - These serve §4(b)(ii) (law N_2), §4(e)(i) and §5(d)(i) (nested readings), and §5(a) (gate equivalence,
      independence of levels, orthogonality).
  - *GaussianFamiliesOfFlags, unfiled parts (T-a in words).* Their scope is announced in its Part I. These items stay
    contract paragraphs headed "Taken, not restated", with the library files as locators, never on *Needs:* lines:
    - Simple, SimpleOn, levels and round, flagF, Supports (finite-step flags and rounding);
    - the pairing product rule ⟨x, y⟩ = len x · len y from independent levels (`Flags/LayeredEq.lean`, the layer
      extension), used in §5(a);
    - block systems with Fits, mix, glue, add, grade and step_s(T), with the step inequality (S)
      (`Direct/Step.lean`, `step_energy`; direct decompositions and the descent step);
    - spread_f, as filed.
  - *T-b (board systems) and AS (ArithmeticSystemsOnShiftedLattices).* Neither is on main, in an open pull request, in
    a board package or in a board issue (searched, report). Each is written as the filing writes it, in contract
    paragraphs, never on *Needs:* lines:
    - T-b: scripts and operators with block projectors, tapes with Register and Valid, t.act, Cheap, Sp, Small, ht,
      sat and sends, chambers and gates On/Addr, SpecAction, SmallPort and Room, and the gauge.
    - AS: flags with cut, len, order, clip, d₁, dist, pair, size, cadd, displ, rate, InCap, the cut calculus, and the
      flags presentation of a rank lattice.
  - *(S) and its core.* The paragraph that takes (S) names its core as a Relation: the CN inequality at a midpoint,
    CATZeroSpaces 1.1(ii) (main). It also records the filed differences from M2 (25.14): every real η, and the error
    written out.
  - When a part of GaussianFamiliesOfFlags or of T-b is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Parts I and II and the board suppliers are cited by their briefs' ids.**

  | Filed (Part III's text) | README citation |
  | --- | --- |
  | Part I §1(c)–(g) | PreparationAtComplexPlaces 1.1(c)–(g) |
  | Part I §2(b)(iii)–(v), §2(c), (c)(iii), §2(d)(i)–(iv); `Tape/Blocks` (C11) | PreparationAtComplexPlaces 2.2(b)–(d); 2.2(a) |
  | Part I §3(d), (g)(iii), (h)(ii), §3(i) | PreparationAtComplexPlaces 3.3(d), (g)(iii), (h)(ii), (i) |
  | Part I §4(d) | PreparationAtComplexPlaces 4.4(d) |
  | Part II §1(a)–(e); §2(a)–(c) | PreparationAtComplexPlacesPartII 1.1(a)–(e); 1.2(a)–(c) |
  | Part II §3(c)–(e); §4(b)–(c) | PreparationAtComplexPlacesPartII 2.3(c)–(e); 2.4(b)–(c) |
  | "the preamble of Part II" (tilts, buckets, bucket bounds) | PreparationAtComplexPlacesPartII, Conventions (the gauge, T-b) |
  | HyperfiniteLengthCategories §7(d) | HyperfiniteLengthCategories 3.7(d) (index data) |
  | ExistenceOfInitialSquares §§1–3; IndexBoundsOnSubquotients §14(a) | ExistenceOfInitialSquares 1.1–1.3; IndexBoundsOnSubquotients 3.14(a) |
  | EllipticCurveTorsorPoints §1; …PartV §1(a); AbelianTorsorPointsPartV §1(b)–(c) | 1.1; 1.1(a); 1.1(b)–(c) |
  | TensorizationAndEdgeCollisionsPartII §1(a), (c) | TensorizationAndEdgeCollisionsPartII 1.1(a), (c) |

  - Every Part I and Part II clause that this part cites was found in their filings with the content taken (report).
    Their briefs' C1 already list these ids as Part III's. If either design renumbers, this design follows its table.
  - The board-only suppliers follow the board's bare form on *Needs:* lines while their designs are not on main or in a
    content pull request: `PreparationAtComplexPlaces 2.2; PreparationAtComplexPlacesPartII 2.4`. Prose keeps "§".
  - HyperfiniteLengthCategories is in the merge order (529). The others are board designs or targets (Suppliers).
- **C5. Elliptic and abelian forms.**
  - One statement per twin, with the abelian differences named, as filed:
    - u.base in the readings; the axis argument of testO;
    - Grid of dimension dim; 18·dim in the bin and fracture bounds;
    - the V-scales; the fitting hypotheses LocFitsV;
    - dim·stride in place of 100·B; u.Y in §5(d)(ii).
  - §5(a) has only the abelian file (`ShaAV/SF/Arch/Clip.lean`). The elliptic §5(d)(ii) uses the tail bound instead
    (PreparationAtComplexPlaces 2.2(d)(iii)). Both routes are written.
  - §4(a) is one file used by both forms.
  - A Relation line per record names the two Lean files. The design must not merge the two forms into one statement
    with a parameter the library does not have (filed: "the Lean has no map between them").
- **C6. Choice.**
  - The 41 restated files define nothing by choice. The two `choose` in `ShaAV/SF/Arch/Clip.lean` are tactic steps
    inside the proof of `clip_mix_f`.
  - upDy (seedGrid, rows, cells) is Part I's, which that brief's C6 defines without choice. This part uses only its
    specification and Sized.
  - The headline is an existence statement and needs no chosen witness.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named in a Scope
  sentence as a supplier. The following are named only there:
  - SwitchActivationAndDetection (Parts II–V and its primer);
  - TateShafarevichFinitenessPartII;
  - TateShafarevichFiniteness, the end goal, which installs the abelian instance through those.
- **C8. One name per object.** A Notation table fixes these names against their homonyms:
  - *recipe*, against ObstructionToMixingPartIII's recipes;
  - *fresh*, against PlacesAndFreshTilts' freshness;
  - *surcharge*, against RestrictionSpacesOfStationsPartII's surcharge(k) and ArithmeticTensorProductFormulaPartVI;
  - *prepared*, against the prepared offsets of EllipticCurveTorsorPointsPartV 3(c), AbelianTorsorPointsPartVI 3(c)
    and TateShafarevichFinitenessPartII;
  - *seed*, against the seed points of EllipticCurveEnvironments;
  - *offset*, against M2 Definition 25.4 "Degree offset" and the systems of offsets just named;
  - *charge*, against SAD IV's charge of the markers and SimultaneousGaussianFrames' charges;
  - *near-minimiser*, against SimultaneousVerticalRestrictionPartII and Poincare3D;
  - *image*, the picture of §4(b), against Mathlib `Set.image`;
  - *cap*: u.cap against InCap;
  - *Source*: the predicate of §4(f), against the sources of the roadmap;
  - *blocks*: Part I's blocks of a spectral action against T-b's `Blocks` of a block system;
  - *mix*: the block-system mix (T-a), the same object as TensorizationAndEdgeCollisionsPartII 1.1(c)'s mixer of a
    split meter, which the design says once;
  - also *focus, photo, foil, ribbon, Start, Comparator*, which are new here.

  `Suggested.lean` reuses no declaration name of the collection (`Recipe`, `Fresh`, `Auto`, `Calibrated`, `Seed`,
  `Prepared`, `ArchTheory`, `Candidate`, `Clean`, `Symmetric`, `objective`, `surcharge`, `mold`, `foil`, `ribbon`,
  `focus`, `photo`, `image`, `twitch`, `Start`, `Comparator`, `StepCharge`, …) and no Mathlib name.
- **C9. The acceptance test.** The headline H is not statable at the pins. It needs:
  - tapes and operators over K[Gate] (T-b, ExistenceOfInitialSquares);
  - the nonstandard universe (HyperfiniteLengthCategories);
  - flags of a rank lattice (AS, GaussianFamiliesOfFlags);
  - action data, kits and workshops (Part I).

  `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd data:
  - (1) 3.4(a)(i) in G1's form: for 1/(2π) ≤ v, `gaussianReal 0 v s ≤ volume s` for every `s : Set ℝ`, and so for
    1 ≤ v. It is a corollary of Tau Ceti `TauCeti.Probability.gaussianReal_apply_le`.
  - (2) G1(ii): a finite measure μ on ℝ with μ ≤ c • volume (c ≥ 0) has μ[a, ∞) − μ[b, ∞) ≤ c·(b − a) for a ≤ b, in
    real form.
  - (3) G1(iv), metric core: let c > 0 and φ, ψ : ℝ → M be c-Lipschitz maps into a metric space with
    u ↦ dist(φ u, ψ u) integrable. Then dist(φ t, ψ t)² ≤ 8c·∫ dist(φ u, ψ u) du for every t.
  - (4) 1.2(d), combinatorial core: for finite I, B, J ⊆ ℕ with J ∩ B = ∅ there is a permutation p of ℕ that moves
    only finitely many points, none in J, with p(I) ∩ B = ∅.

  The headline and the class are stated in the README and in the `Suggested.lean` module docstring, in prose only.
- **C10. Statuses as filed.**
  - Definitions have no status (§1, §3(e)).
  - §2(a)–(g) are T1 given their named inputs.
  - §3(a)–(d) and (g) are T2; (f) is T1 given (S), Part I 4.4(d) and Part II 1.1(c)(ii), 1.2(c).
  - §4(a) and (c) are T1; (b), (d)–(f) are T2.
  - §5(a)–(d) are T2, with the inequalities of §5(d)(i)–(iii) T1.
  - §6(a) is T2, with its chain (4) T1. §6(c) is T1 given §§3–5 and §6(a).
  - G1–G2 are T1, by the routes in Final targets.
  - Triage recomputed the following against the library and found no error (report):
    - §3(g), the remainder 33·C0 ≤ P^(24A);
    - §4(a)(iv)–(v);
    - §4(e)(ii)–(iii), the constants 19·L^(−1000), 42·L^(−249) and 11·L^(−1/3) ≤ L^(−1/10);
    - §4(f), the two end comparisons;
    - §5(b), 2C0·(2·L^(−70))^(1/2) ≤ L^(−1/3);
    - §5(c), the taper payment and 4r0·(24r0 + 1)·P^(−44A) ≤ P^(−40A) = tol²;
    - §5(d)(ii), the elliptic numbers 4·10^(−57), (200B)^(1/2) ≤ 10^6, 2 − 10^(−4) ≥ 1; and §5(d)(iv);
    - §6(a)(2), (4), (6): 5·mist² + tol ≤ (fog/2)², the sum of the three inequalities giving
      mov² ≤ 4·(tol·(dist + r0 + tol/2) + 2·tol), and (1 + 4r0)·P^(−9A) ≤ P^(−8A).
- **C11. The tape's blocks and the workshop label are not restated.**
  - `Tape/Blocks.lean` defines t.blocks(b) as the blocks of the tape's spectral action (T-b's `t.specAction`) and
    proves the mask, splitting and cut-of-offset lemmas by the general lemmas of `Direct/Spec.lean`. Those general
    lemmas are Part I 2.2(a), "for a spectral action on an object of a full stage".
  - So 1.1 defines t.blocks(b) and t.offset(b, s) as abbreviations, the instance of Part I 2.2(a) at the tape's spectral
    action. It cites 2.2(a) for the masks, the splitting criterion and the cut formula, with no clause of its own. The
    filed status "lemmas from the spectral action (T2)" becomes a citation.
  - W.label(N) of §1(e) at N = rows is Part II 2.4(c)'s coarse probe. 1.1(e) says so in one line, and 2.3(e) uses the
    coarse probe under Part II's name.
- **C12. Scales and constants.**
  - Cite Part II 1.1(a) for fog, seedErr, blur, rows, cells, flux, radius, torFlux, width, seedGrid, seedScale,
    seedBits and fund. Cite Part II's Conventions (the gauge, T-b) for C0, r0, tilt and the bucket bounds.
  - Cite EllipticCurveTorsorPoints 1.1, EllipticCurveTorsorPointsPartV 1.1(a) and AbelianTorsorPointsPartV 1.1 for
    the parameter, cap and the abelian kind.
  - Define only torStep (§4(d)), mist and tol (§3(e)), bevel and the ribbon (§5(b)), and grain and fracture (§4(b)–(c)).
  - Side conditions closed by the collection's arithmetic tactic are not written (T2, as filed). The Notation records
    once that L ≥ 69·exp(10^100) implies each, with the reduction the filing writes beside it.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status (C10). The
exceptions are what C3 takes in words, what C11 cites, and what G1–G2 generalise. The filed text states them; they are
not repeated here. Library locators are files and declarations under `lean/OAI/NumberTheory` at commit 25d68c0. E is
`ShaFiniteness/`, A is `ShaAV/SF/`.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(h) | Fresh, Auto, Recipe, Calibrated; W.label, W.offset (with C11); Seed; Prepared at N; the classes ArchTheory, ArchTheoryV | definitions | E `Arch/Interface.lean` (`Tape.Fresh`, `Tape.Auto`, `Tape.Recipe`, `Tape.Calibrated`, `Workshop.label`, `Workshop.offset`, `Arch.Seed`, `Arch.Prepared`, `ArchTheory`); A `Arch/Interface.lean` (`SeedV`, `PreparedV`, `ArchTheoryV`); E `Tape/Blocks.lean` (C11) |
| T2 | §2(a)–(g) | Auto laws; recipe laws (i)–(vi); freshness laws; readdressing; exchange of ports; candidates, clean flags, the objective, the near-minimiser theorem; offsets | T1 given named inputs | E `Arch/Recipe.lean` (`Recipe.small`, `Recipe.stable_gate`, …), `Arch/Fresh.lean`, `Arch/Readdress.lean` (`Gate.avoid`, `Auto.rename`, `Recipe.rename`), `Arch/Exchange.lean` (`swap`, `auto_swap`, `Fresh.swap`), `Arch/Candidate.lean` (`Candidate`, `Clean`, `objective`, `Candidate.near_min`), `Arch/Offset.lean` (`dist_offset_le`, `Workshop.dist_offset`, `Tri.offset`); A `Arch/Offset.lean` |
| T3 | §3(a)–(g) | molds; surcharges; limits and comparisons of spreads; the height of one step; descent data (Start, Comparator, StepCharge); one step; the charge | (a)–(d), (g) T2; (e) definitions; (f) T1 | E `Arch/{Mold, Surcharge, ChargeStep, DescentData, DescentStep, Charge}.lean` (`send_mold`, `surcharge_map`, `surcharge_diff`, `tendsto_spread_surcharge`, `spread_ht_step`, `Candidate.after_step`, `charge`); A `Arch/{DescentData, DescentStep, Charge}.lean` |
| T4 | §4(a)–(f) | Gaussian cuts (with G1); the picture; matching; torsion transmission and the photo; focus and absorption; Source and enlargement | (a), (c) T1; (b), (d)–(f) T2 | E `Arch/Gaussian.lean` (`gaussian_set_le`, `gaussian_tail_diff`, `gaussian_cut_lip`, `gaussian_cut_sq`, `gaussian_cut_le`), `Arch/{Image, ImageMatch, ImageTor, Focus, Enlarge}.lean` (`law_image`, `image_match`, `dist_tor`, `testF_photo`, `absorb`, `enlarge`); A the same with V |
| T5 | §5(a)–(d) | clipped nested readings; the foil; the taper payment, the movement of the foil and the comparator; correlation, the seed and the start | T2 (inequalities of (d) T1) | A `Arch/Clip.lean` (`clip_mix_f`); E `Arch/{Foil, FoilMove, Seed}.lean` (`dist_foil`, `taper_payment`, `movement_foil`, `comparator_foil`, `pair_photo`, `correlation`, `seed`, `start_round`); A the same with V |
| T6 | §6(a)–(c) | the descent theorem; the headline H | (a) T2; (c) T1 | E `Arch/Descent.lean` (`descent`), `Arch/Proof.lean` (`archTheory`); A `Arch/Descent.lean` (`descentV`), `Arch/Proof.lean` (instance `archTheoryV`) |

**H. The headline** (4.6(c); filed §6(c)). Under the flag class in universe 1 and no other class argument. The flag
class is GaussianFamiliesOfFlags Part I (F), which takes it from EllipticCurveTorsorPointsPartV's section on deep terms.
- *Elliptic form* (a theorem proving the class ArchTheory). Take:
  - a metrized theta model E, a parameter u of the elliptic kind, and an action datum D over E and u;
  - a square S on D's script and a tape t on S with [t.Valid];
  - a meter m on F(t.Cut), an archimedean kit J of D's arena, a real s and a workshop W of width s;
  - a marker type M, a layout l of u with marker set M, and N ≥ 1 with P(u)^(100A) ≤ N.

  If Calibrated(m), there are flags Y and Z of F(t.Cut) such that (Y, Z) is prepared at N (1.1(g)): Y is a seed
  (1.1(f)), and Z is a recipe flag off the markers, fresh, simple, capped in [−C0, C0], within fog of clip(Y, −C0, C0),
  of spread height at most s·L⁴, and moved by at most 1/P^(8A) by every formal test of W at the offset W.offset(t, N).
- *Abelian form* (the instance archTheoryV of ArchTheoryV). The same over the abelian kind (no theta model), with the
  differences of C5.
- Comparison: M2 Theorem 25.5 (p. 547) and Lemma 26.6 (p. 567). The differences are filed in §1 and §6, one line each.

### General statements beside the filed ones (principle 3)

- **G1. Cuts of flags whose law has bounded density** (3.4(a′)). Let c > 0. For a flags presentation X of rate ρ, write
  "x has density at most c" if its displacement law from 0 satisfies displ(0, x) ≤ c·Lebesgue as measures on ℝ.
  - (i) For v > 0, N_v ≤ (2πv)^(−1/2)·Lebesgue on every subset of ℝ (Tau Ceti `gaussianReal_apply_le`, cited, not
    planned). So for v ≥ 1/(2π), N_v(s) ≤ Lebesgue(s), and a flag of law N_v has density at most (2πv)^(−1/2).
  - (ii) A finite measure μ ≤ c·Lebesgue on ℝ has μ[a, ∞) − μ[b, ∞) ≤ c·(b − a) for a ≤ b.
  - (iii) If x has density at most c, then dist(cut x a, cut x b) ≤ c·(b − a) for a ≤ b.
  - (iv) If x and y have density at most c, then dist(cut x t, cut y t)² ≤ 8c·d₁(x, y) for every t.
  - (v) d₁(x, y) ≤ √ρ·dist(x, y). Hence 8c·√ρ·dist(x, y) ≤ ε² gives dist(cut x t, cut y t) ≤ ε for every t.
  - Route:
    - (ii) is the measure of [a, b).
    - (iii) is the filed route, with (ii) for displ(0, x).
    - (iv): put d = dist(cut x t, cut y t). For u ∈ [t, t + d/(4c)], (iii) twice gives
      d ≤ 2c(u − t) + dist(cut x u, cut y u), so dist(cut x u, cut y u) ≥ d/2. Integrating over that interval, against
      d₁(x, y) = ∫ dist(cut x u, cut y u) du (AS §11(a), in words), gives d²/(8c) ≤ d₁.
    - (v) is Cauchy–Schwarz for displ(x, y), of mass ρ.
  - The filed (i)–(v) are v ≥ 1, c = 1 and ρ = 1. The collection proves the filed case from the density
    (`Arch/Gaussian.lean`). The filed "Known side" already points to the general Lebesgue domination.
  - Every use in §§4–5 is at law N_2 and rate 1, so the filed forms serve them unchanged.
- **G2. Comparison of block flags for every spectral action** (1.2(g′)). Let a spectral action be given on an object V
  of a full stage (Part I 2.2(a)), with colorings b : S → ι and b′ : S → κ, scores a and a′, and c ≥ 0 such that
  |a(b x) − a′(b′ x)| ≤ c at every row x. Then the block flags satisfy dist(flag_b(a), flag_b′(a′)) ≤ √rate·c.
  - Route: the filed one. Each block flag lies below the other shifted by c (the cut formula of 2.2(a) and nested row
    sets), and two flags each below the other shifted by c are within √rate·c (Part I 2.2(b)(iii), (v), stated for
    flags of any rate).
  - The filed first clause of §2(g) is the tape case under [t.Register], at rate 1 (`Arch/Offset.lean`, `rate_cut`).
  - The workshop and triangular clauses stay as filed.

No other filed statement is a special case of a more general one that the sources support:
- the near-minimiser theorem, the height of one step and the spread comparisons are already stated for every port,
  coloring, score and simple flag;
- §5(a) needs rate 1, since the product rule of GaussianFamiliesOfFlagsPartIII §3(g) holds only there;
- the constants (C0, r0, A, B, the exponents of the scales, 18·dim, 11·seedErr ≤ fog) are the construction's
  parameters, not restrictions of a theorem;
- the two forms are kept apart (C5).

## Suppliers

**On main.**
- CATZeroSpaces 1.1(ii): the CN inequality at a midpoint, the core of (S). It is cited in the paragraph that takes (S)
  (C3).

**On the board, designs with a brief** (signed `layer.section` citations; UNRESOLVED until packaged, C4).
- PreparationAtComplexPlaces (Part I, design #45826): 1.1(c)–(g), 2.2(a)–(d), 3.3(d), (g)(iii), (h)(ii), (i), 4.4(d).
- PreparationAtComplexPlacesPartII (design #45823): Conventions (the gauge), 1.1(a)–(e), 1.2(a)–(c), 2.3(c)–(e),
  2.4(b)–(c).
- TensorizationAndEdgeCollisionsPartII (design #45804): 1.1(a)–(c), mixers, rare differences and split meters.
- ExistenceOfInitialSquares (design #45324): 1.1–1.3, gates and operators with Good, Rat, Pure and cost.
- IndexBoundsOnSubquotients (design #45379): 3.14(a), ports and their orthogonality.
- EllipticCurveTorsorPoints (design #43338): 1.1. EllipticCurveTorsorPointsPartV (design #43348): 1.1(a).
- AbelianTorsorPointsPartV (design #45465): 1.1(b)–(c), steps ≤ u.Y.
- In the merge order: HyperfiniteLengthCategories (529): 3.7(d), index data.

**On the board, filed targets with no brief** (bare form; C3).
- GaussianFamiliesOfFlags (#46258): Conventions (F).
- GaussianFamiliesOfFlagsPartIII (#46259): §§2, 3(d), (e), (g)(3), 5(c)(5), (8)–(9), 6(c)(7), (9), (10), 6(d)(3)–(5).

**Named inputs described in words** (C3; not in the merge order):
- T-b and AS, which exist nowhere;
- the unfiled parts of GaussianFamiliesOfFlags: finite-step flags and rounding, the layer extension, and direct
  decompositions with the descent step and (S).

**Cycle check.** None of these suppliers names this part on a *Needs* line:
- Parts I and II and TensorizationAndEdgeCollisionsPartII name it only among their consumers;
- GaussianFamiliesOfFlags names it only in "what applies this part".

**Libraries** (all present at the pins, report).
- Tau Ceti:
  - `TauCeti.Probability.gaussianReal_apply_le` (`Probability/Distributions/Gaussian/SmallBall.lean`);
  - `TauCeti.Probability.gaussianReal_Icc_le` (same file);
  - `TauCeti.Probability.gaussianPDFReal_le` (`Probability/Distributions/Gaussian/Basic.lean`).
- Mathlib:
  - `ProbabilityTheory.gaussianReal_apply` and `ProbabilityTheory.gaussianReal` (`Probability/Distributions/Gaussian/Real.lean`);
  - `MeasureTheory.Measure` order and `MeasureTheory.integral`, `MeasureTheory.Integrable`, `LipschitzWith` (C9 (2)–(3));
  - `Equiv.Perm` (C9 (4)).

**Additions.** None. The filing asks no supplier for an addition. Every statement it takes from a supplier was found
stated there (report), except what C3 keeps in words because its owner is not filed.

**Notes for other designs.**
- **N1 (for GaussianFamiliesOfFlags' later parts and their triage).** This part takes from the unfiled parts:
  - Simple, SimpleOn, round, flagF, Supports;
  - the pairing product rule of `Flags/LayeredEq.lean` (⟨x, y⟩ = len x · len y at total length 1 when the levels
    multiply);
  - block systems with Fits, mix, glue, add, grade and step_s(T);
  - the step inequality (S) in the collection's form, `Direct/Step.lean` `step_energy`: every real η, and the error
    ε·(dist(add(x, s), add(y, η·s)) + ε/2) written out.

  When those parts are filed, these become signed citations, and their designs should state (S) in that form.
- **N2 (for Part I's design).** `Tape/Blocks.lean` is 2.2(a) at the tape's spectral action (C11). This part relies on
  2.2(a) holding for every spectral action on an object of a full stage, with the cut formula of the block flag as
  filed. G2 uses 2.2(b)(iii), (v) at any rate.
- **N3 (for Part II's design).** This part identifies W.label(rows) with the coarse probe of 2.4(c) and takes the bucket
  bounds from Part II's Conventions. If Part II names the probe's coloring differently, it should say that the two
  agree.
- **N4 (for SwitchActivationAndDetection II–V and TateShafarevichFinitenessPartII).** Cite §1(a)–(h) as 1.1(a)–(h)
  and §6(c) as 4.6(c). The class is stated in 1.1(h), and its term is 4.6(c).

## Consumers

Name these only under Downstream consumers (C7).
- **SwitchActivationAndDetectionPartII** (#45540): §1.
- **SwitchActivationAndDetectionPartIII** (#45541): §1(c)–(d), recipes and calibration.
- **SwitchActivationAndDetectionPartIV** (#45542): §1(a), (c), (e), freshness, recipes, the label and the offset of a
  workshop.
- **SwitchActivationAndDetectionPartV** (#45543): §1(a)–(h). Its primer takes the class ArchTheory(V) as an argument.
- **TateShafarevichFinitenessPartII** (#45545): ArchTheoryV, the instance of §6(c). Through it the top,
  TateShafarevichFiniteness (main), the family's end goal.

Merge order:
- after Parts I and II, GaussianFamiliesOfFlags (Parts I, III and the parts C3 takes in words),
  TensorizationAndEdgeCollisionsPartII, ExistenceOfInitialSquares, IndexBoundsOnSubquotients, EllipticCurveTorsorPoints
  (Part V) and AbelianTorsorPointsPartV, and HyperfiniteLengthCategories (529);
- before SwitchActivationAndDetection II–V and TateShafarevichFinitenessPartII.

## Sources

Both sources are in `packages/PreparationAtComplexPlacesPartIII/sources.toml`, under the keys of the family's other
briefs. The service fetched each from the authors' repository at commit 25d68c0 (licence class `author-page`,
Apache-2.0; machine-written, not refereed) and certified it. No text is missing, and `needs-references.toml` is not
written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Theorem 25.5 p. 547; Definition 25.11 p. 557; Definition 25.12 p. 558; §25.7, Lemma 25.13 and (25.14) p. 560; W′ and the end of the proof of Theorem 25.5 pp. 561–562; §26.3, Lemma 26.6 p. 567 | the comparisons opening §§1, 3–6 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the 41 files and the declarations of the Final targets; located, not restated: `ShaFiniteness/Arch/Params`, `ShaAV/SF/Arch/Params`, `ShaFiniteness/Gauge/Tilt`, `ShaFiniteness/Direct/Step` | the routes, read as text |

- No book or paper is cited, and none is needed. The facts the routes apply are the libraries' (Suppliers) or the
  suppliers'.
- CATZeroSpaces is a roadmap on main. It is not a source.

## Risks

- **R1. Named inputs without an owner (C3).**
  - T-b and AS exist nowhere. The following rest on their notions:
    - tapes, operators and their action (all of §§1–3);
    - flags, cuts and pairings (all sections).
  - The parts of GaussianFamiliesOfFlags that would own Simple, rounding, block systems, the descent step and (S) are
    announced but not filed. §3(f)–(g), §5(a) and §6(a) rest on them.
  - The design can be written now with these in words, as the filing does. A reviewer may ask for owners. A later
    filing may rename what C3 takes (N1).
- **R2. Board-only suppliers (C4).**
  - Parts I and II, TensorizationAndEdgeCollisionsPartII and the elliptic and abelian suppliers are board designs with
    briefs but no content pull request. GaussianFamiliesOfFlags is two filed targets with no brief, so its numbering
    may move.
  - The section check reports UNRESOLVED, and the merge order cannot place this part until they are packaged. This is
    sequencing, settled by waiting, not by restating their sections here.
- **R3. The acceptance test is partial (C9).** Only G1's measure and metric cores and the combinatorial core of
  readdressing are statable at the pins. The headline needs the carriers of four roadmaps.
- **R4. Size.**
  - Six sections in two forms over 41 files, with T2 routes that name the collection's steps in order.
  - C1 allows a split by layer. C5 forbids a merged parametrised form.
  - The arithmetic side conditions are not written (C12). Triage recomputed the main ones (C10), but a reviewer may
    ask for more.
- **R5. Universes and class arguments.** Every statement is under [FlagTheory] in universe 1, with ports over objects
  of universe 0. §4(a)(i)–(ii) take no class, and §5(a) holds in every universe. The design must keep these as filed
  and state no deep term as a hypothesis (none is).
- **R6. Words (C8).** recipe, fresh, surcharge, prepared, seed, offset, charge, near-minimiser, image, cap, Source,
  blocks and mix collide with other objects. The Notation table fixes them.
- **R7. Unrefereed sources.** The library and the manuscript are machine-written and unrefereed. The manuscript is a
  comparison only. The 45 library files read contain no `sorry` and no axiom. Triage checked the restated statements
  against the Lean and recomputed the T1 routes and the main arithmetic (C10). It did not check the Lean against the
  mathematics beyond that.
