# Triage report: TARGET-InterpolationByReferenceFlagsPartVII (#46490)

**Verdict:** `part-ii`. Name InterpolationByReferenceFlagsPartVII, Base InterpolationByReferenceFlags.
The brief is `packages/InterpolationByReferenceFlagsPartVII/target.md`. Its conventions are C1–C10
and its general targets are G1–G3.

## 1. What was read

- The whole filed text (`filed.md`, 12 sections plus Notation, why and sources). I compared it word
  for word with the issue body of #46490, as another worker's scratch copy of the issue list holds
  it: the two statements are identical (8467 words each, no difference).
- The briefs of Parts I–IV on the board's main, and Part V's brief, which another worker has
  submitted (not yet merged).
- The issue texts of Part VI (#46420, being triaged in parallel by another worker; no brief yet) and
  Part VIII (#46622).
- The designs and briefs of the suppliers:
  - HLC I, II, IV, V, VI: board designs;
  - SCQ II, III, IV, HPS I, II, InternalWeakCurves: board briefs and filings;
  - RestrictionToSynchronizedIntervals (#9486), RestrictionSpacesOfStations (#9131),
    RestrictionSpacesOfStationsPartII (#9230), RankAndOrderOfVanishing (#7620) and
    ValuationsOfOrderedFields (#8690): at their pull-request heads, via `roadmaps show --pr`;
  - CATZeroSpaces, OptimalTransport, TopologicalDataAnalysis, MathematicalStatisticsFoundations and
    ConvexAnalysisAndDuality on main.
- M1 (OAI26BSD) and fourteen library files (OAI26lib), all through the sources service.

## 2. Consolidation (step 0)

- **Part VIII (#46622).** Its scope says it holds the proof of the statement of this part's §5, and
  it takes "everything of its §§1–12" as owned here. Its own sections are estimates on a study, the
  stability bound, the pair term, the cash-out, invoices, tightening at the references, arbitrary
  tests, one slot, rewards, and the headlines (§10). It restates no item of this part, so the two
  are complementary, not overlapping. No merge.
- **Part VI (#46420).** Its sections (whole and tall cards, round trip, tolerance of a link, ridges,
  values, outputs for families of targets, rounding, deep links, tethers, trios, the joint optimum)
  are supplied to this part. None of them is restated here.
- **Other open targets and designs.** I scanned the issue texts of all open targets and designs (the
  parallel Part VI job's scratch copy of the board's issue list, read-only).
  - "SQ/Eng", "Eng/Board", "En/Board", "Eg/" and "Endgame" matched only #46490 (this), #46622
    (Part VIII) and #46885 (SwitchActivationAndDetectionPartV, whose
    ShaAV/SF/Activation/Endgame.lean is another object).
  - Only #46622 cites InterpolationByReferenceFlagsPartVII.
  - The other targets that cite the family cite a single earlier part each:
    - SimultaneousVerticalRestriction III and IV: Part VI;
    - CalibrationOfShiftedHeight II: Part III;
    - StabilityCriterionForTranslations I: Part V;
    - PresentationsOfRampStates II and PointInsertionForFlagsPartIV's design: Part II.

  No overlap.

## 3. Ownership searches (step 1)

- `roadmaps grep -i --fixed`, one phrase per call, over main and the 558 open roadmap pull
  requests:
  - "SQ/Eng", "SQ/Endgame", "anchor allowance", "proximal minimiser", "reward_dg": no match.
  - "Endgame/": only Endgame/{PlaneRemovalConfiguration, OrthogonalDecomposition, EigenKilling,
    CuspidalAverages} of other collections.
  - "reference flag": only AutomorphicBundles (a parabolic reference flag), on main and in #6376.
  - "proximal minimizer": only RestrictionToSynchronizedIntervals' comparison sentence on the
    proximal point (its 2.6). That is a proximal point of a loss on arena objects, while 1.2(b) is a
    hypothesis on flags on space against prox_λ. Not the same object.
  - "local stability" (22 lines): IncompressibleFlows, MultilevelAndDomainDecompositionMethods,
    ScatteringDiagrams, GeometricSatakeAndFusionPartII, AutomorphicLFunctionsAndLocalFactorsPartII;
    unrelated.
  - "interpolation theorem" (126 lines): p-adic interpolation (DirichletPadicLFunctions, PadicFamilies,
    AutomorphicCongruences, SmoothRepresentationsOfLocalGroups), ExponentialRieszBasesAndKadec,
    ComplexKahlerGeometry; none about flags.
  - "tableau" (202 lines): RepresentationTheory and its neighbours (Young tableaux); unrelated.
  - "polar(" (33 lines): GeometricTopology, RepresentationTheory and others; unrelated.
- The board's packages (`git grep` on the board's main): "SQ/Endgame", "SQ/Eng/", "Eng/Contract",
  "Endgame/Reference" occur only in the InterpolationByReferenceFlags packages. "award" occurs in
  InterpolationAtRetainedPlaces and SimultaneousArithmeticRealization II–V in other senses (award(j)
  of a request; piles). "reward_dg" and "WFlags/Rich" occur in no package other than this filing's
  Source line.
- Libraries: the pinned Mathlib and Tau Ceti have none of ℝˢ, R_G, setups, flags of this kind,
  boards, awards. ValuationsOfOrderedFields (#8690) has the relations at a scale but no precision
  relation x ≲_ω y at an element ω; neither has HyperfiniteLengthCategoriesPartII's design (grep for
  "≲", "precision", "Leeway", "Nearby": no match).
- **Not a duplicate.** Nothing owns the interpolation problem, the statement, or the opening objects of
  its proof.

## 4. Supplier ids (C2), read at their owners

- HLC I design: 2.4 germs and internal types (c); 2.5 transfer (d), (e); 3.6 internal maps, finiteness;
  3.7 hyper arithmetic, (c) the ceilings ⌈·⌉ on ℝˢ; 3.8 testable types (b).
- HLC II design: 1.1 laws of orders of magnitude, for any ordered field and any g; 1.2(b)–(d) scales,
  moderate and tiny; 2.6, 2.7; 3.8 extrema of legal families; 4.12 residue sums.
- HLC IV design: 1.1 grains, 1.2 flags, 1.3 cutwise operations, 1.4 cone operations and moves, 3.11
  cone identities, 4.12 charts.
- HLC V design: 2.5 rewards, 2.8 arithmetic of rewards, 3.11 petit families, 3.12 rich families,
  3.13 optimisation over stocked families, 3.14 wealth and full stock; (c) full stock includes
  wealth. 4.16 rich flags, (c) lifts of rewards along rich flags are rewards. The collection's
  `reward_lift` is cited there.
- HLC VI design: 1.1, 1.2 arenas; 2.5–2.7, 2.6 the four-point estimate; 3.9(a) projection of
  (rich) flags; 3.10 fine and unit points.
- RestrictionToSynchronizedIntervals at #9486:
  - 1.1(c): boxes and two-way families of rich points, located at RC/Rich/Plots.lean, the file named
    in the filed §10 Source line;
  - 3.7(a): "compact" is full stock; 3.7(b) repair;
  - 3.9(c): minted flags on a grain and their minima, located at RC/Rich/Stock.lean min_on_stock,
    the filed Source line;
  - 4.12: stations.
- RestrictionSpacesOfStations at #9131: 1.5 station fields and internal primes; 1.6 stamps, slots and
  cells.
- RestrictionSpacesOfStationsPartII at #9230: 1.1 widths and live slots; 1.4 motors, chassis and
  sheets (X(s)); 2.7 printings and plates, with Lens(s, t, p) and Pairing(s, t, p, k).
- HPS I filing §1(c): sides, hits, radial sub-slots, the stencil error (brief: minor = filed). HPS II
  filing §1(a): lens crossings (its brief's letter scheme: §1(a) = 1.1).
- InternalWeakCurves filing §6(b), (c): clip, d, vol; d a reward for petit families and speeds and
  rich U, C compact. Its brief's C1 puts §6 at 2.6. The design is held by the operator.
- SCQ II brief C1 (§N(x) = N.m): 1.1 fixtures and setups, 1.4 coat, 1.5 tax′, 1.6 two tools, 2.2
  correction and roof(k), 2.6 the corrected slot bundle (body), 3.1 Passage, 4.1–4.4. SCQ III brief:
  §4(b) = 4.2 (Soundness). SCQ IV brief: §6(b) = 6.2 and its G2 (soundness at one bare setup).
- RankAndOrderOfVanishing at #7620: 4.1 is the prime count P(σ); §5 is the rank bound and joint
  statements (C3, as in the sibling briefs).
- Family suppliers:
  - Part I: Layers 1.1–1.5, 2.6–2.8, 3.9–3.14, 4.15–4.18;
  - Part II: 3.6, groups, sides and draws;
  - Part III: 1.1, 3.4, 3.5, 4.6;
  - Part IV: Layers 1.1–1.2, 2.3–2.6, 3.7–3.10, 4.11–4.13;
  - Part V (submitted brief): 1.1, 1.2 / 2.3, 2.4 / 3.5, 3.6 / 4.7, 4.8 / 5.9, 5.10.

  Every cited clause has the content the filing uses.
- Part VI has no brief. Its filed sections §1–§11 have the content cited (whole and tall in §1, rate
  in §3, ridges in §4, act and stip in §5, outputs for families of targets in §6, rounding in §7,
  deep links in §8). Its minor ids are therefore fixed by the convention, and its layers are left to
  its brief (C2, R2).

## 5. Library locators

All fourteen files were fetched at commit 25d68c0. The worker's extraction lines are offset by 4
from file lines. File lines are quoted here.
- *Locators.* Every filed file:line pair lands on the declaration it names:
  - Board 21 Board, 29 Weather, 36 Anchor, 46–51 α…j, 54 Fair, 63 Clear, 70 prox, 74 price, 77 Prox,
    81 AnchorRecovery, 87 AnchorPay, 102 score, 106 Alignment, 119 Valid, 131 Ideal, 138 hd,
    141 echoCost, 145 Echo;
  - Routes 21 polar, 30 Edge, 56 small_G, 61–63 node, 66 readLow, 69 readHigh, 76 rate,
    81 legal_rate, 83 reward, 90 Routes, 101 Routes.reward;
  - Contract 21 Award, 40 Engine; Close 20 (the class variables), 27 award, 46 engine;
  - Money 19 Leeway, 24 Nearby, 29–31, 36 ascendSum, 57–77 the sum lemmas, 81–89 recover_mod;
  - Tableau 22 Tableau, 47–81, 84–128, 138–142, 145–164; Targets 93–94;
  - Game 24–54, 56 game, 112 ridge, 117 whole, 120 tall, 131–177;
  - Targets 24–63, 89 Target, 98 Pose.paid, 107–128;
  - Reference 28 rangeRail, 31–50 ladder, 53 objective, 59–74, 77 Reference, 83 reference, 91–131,
    135–150;
  - Canals 23–101;
  - Study 24 Study, 37–95, 99 Sharp, 106 study;
  - WFlags/Rich 20 reward_dg; Rich/Stock 46–70; Rich/Plots 67–76.
- *Soundness of the files.* No file contains sorry, axiom, admit or native_decide. None names
  `PNT.Effective` (P(1/2)).
- *Class placements* match the filing (C4):
  - Targets: `[Soundness]` only from Pose.paid on, with `omit` for Target.box, Target.fits, afford
    and link;
  - Reference: from cost, price_mod and target on;
  - Study and Close: `[Soundness] [Tight]`.
- *Mathlib steps.* The library uses `Finset.induction_on` and `Finset.add_sum_erase` (Money),
  `Fintype.sum_sum_type` and `Fintype.sum_bool` (Game). `Set.exists_min_image` is not used by any
  file: the filed route of §10(b) says finite minimisation does not give the step (C10).
- *The statement.* Engine is a class with one field (`award`), quantified over all stations, setups,
  finite index types, boards, parameters, slots and flags, with no class premise. Close.lean's
  `engine` discharges it given Soundness and Tight, which is Part VIII's content.

## 6. M1 locators (C5)

Printed pages equal page positions: the running head "432 On the Birch and Swinnerton-Dyer
Conjecture …" sits at OAI26BSD line 21505, under the marker of page 432. Witnesses:
- §7.3.2 at OAI26BSD line 21462, Definition 7.10 at line 21471, the inner and outer limits at lines
  21482–21485, Definition 7.11 at line 21492 (p. 431).
- Theorem 7.12 at line 21506: cap 10A and ρ(R_i, Y′_i) = O(ε/b′), chosen before the sublist; tests of
  cap 12A with R_i − r_i/2 ≤ F_i ≤ R_i + r_i/2 at lines 21508–21510; the single-slot bound at line
  21516; conditions (1), (2) at lines 21518–21527; the rule for crossings at lines 21528–21549;
  (7.4) at line 21552 (p. 432).
- §7.4 at line 21591 and Definition 7.14 at line 21601 (p. 433); the anchor (M ≪ 1/a ≪ g, log length
  a^(1/20), thickness √a) at line 21633, and the three properties at lines 21644–21658 (p. 434).
- Definitions 7.16 at line 21681 and 7.17 at line 21705, continued on p. 436 at line 21715 (pp.
  435–436).
- §7.4.2 at line 21808, the anchor rule r_a = 50M, α_a = (b + λ)/ν_a at line 21811, Definition 7.19
  at line 21846 (p. 438).
- §7.4.4 at lines 21983–22017 (pp. 441–442).

The filed "l." numbers run 864–880 below these extraction lines, the offset growing by one per page
marker. So they are the filer's own text, as for the sibling parts. Every Relation and
Classification paragraph checked agrees with this edition, including the layout's (H₁, V₁) and J₀
(lines 21466–21469).

## 7. Mathematical checks of the routes

- **§6.** For ω ≠ 0, "x ≤ y or x − y ≺ ω" is "(x − y)₊ ≺ ω": the disjunct x ≤ y gives (x − y)₊ = 0,
  and 0 ≺ ω for ω ≠ 0. At ω = 0 nothing is ≺ 0, since 0 ≼ x always. Transitivity uses
  (u + w)₊ ≤ u₊ + w₊ and the closure of ≺_g ω under sums and under smaller absolute values. (d) is
  right: f_i = S − U with U the sum over j ≠ i, and (c) bounds U₋.
- **§7.**
  - hw_i·d_i = p_i·ν_i/2 and vw_i·d_i = p_i·μ_i/2.
  - H = ε·h(ε), V = ε·v(ε), J = ε²·j(ε).
  - (hw_i·d_i)(vw_i·d_i) = p_i²·μ_i·ν_i/4 ≤ p_i²·tax′/2 ≤ p_i·tax′. The filed route cites
    p_i ≤ 1/4, but p_i ≤ 2 suffices (Checks in C10). The statement is right.
  - (5): d_i ≤ r_i < d_i + η from `Nat.le_ceil` and `Nat.ceil_lt_add_one` at d_i/η ≥ 0.
- **§8.**
  - 2·α_i·r_i = p_i·r_i/d_i ≤ 1/4 + p_i·(r_i − d_i)/d_i ≤ 1/3, since (r_i − d_i)/d_i < η/d_i is tiny
    at m (d_i ≍ ε, 1/ε moderate at m, η tiny at g ≥ m).
  - At an anchor: 40·v(m)·peg_j/ν_a, tiny at m.
  - Σ alpha·ν·bias = (λ + b)·v(m) − Σ_i hw_i·r_i ≥ 2 − (something ≺ 1) > 0.
  - rate(main i, main i′) = α_i·μ_i·α_i′·ν_i′ = vw_i·hw_i′; rate(main i, anchor j) = vw_i·peg_j.
- **§10.** top(l_i) = n·r_i/2 ≥ 50·v(m) ≥ 11·v(m), with n = ⌈100·v(m)/r_i⌉; the Lean's `cap` is
  Part III's top(l).
- **§11(a).** dp agrees with Part V 1.2's dp(p; L, H) = 4·res((t_H + t_L)·log p/a_H).
- **§4 Relation.** Reshetnyak's inequality (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) at
  (x₁, x₂, x₃, x₄) = (A, W, U, B) gives d(A, U)² + d(B, W)² ≤ d(W, U)² + d(B, A)² + 2·d(A, W)·d(U, B),
  which is the stated bound of the half-difference.
- **§2 Classification.** At step τ = 1/λ the Moreau–Yosida cost φ(Z) + d(X, Z)²/(2τ) is
  prox_λ(X; Z) (`TauCeti.moreauYosida`).

## 8. Generality (step 3)

- **G1, bare setups and the statement at one setup.** No file uses P(1/2), and Engine quantifies over
  all setups. A per-setup Interp(k) is the form a proof at one sound setup (SCQ IV's G2) reaches.
  The filed form is its closure. This follows SCQ II's G1 and Parts II–IV.
- **G2, precision comparisons in an ordered field.**
  - The filed §6 is stated on ℝˢ at the scale 2 and moderation at v(m), but nothing uses either.
  - For ω ≠ 0, ≲_ω is HyperfiniteLengthCategoriesPartII's ≤ₐ_g after division by |ω|, by
    ValuationsOfOrderedFields 2.3(d).
  - It is the only statement of this part that can be written at the pins, so it is the content of
    Suggested.lean (C8), as Part IV's G2 is for that part.
  - The archimedean case (≲_ω is ≤) is a check.
- **G3, the degree of flags is a reward family.** The filed route of §10(b) derives it inline for one
  constant bundle at the fastest speed; the library states it separately (`reward_dg`) for petit
  data, rich flags and any compact cold category. Its home is Part I 1.2, the degree's item; Part I's
  design is blocked, so it is stated here with a home note, never twice.
- **Considered and not added.**
  - The existence of references (3.10(b)) is, in general form, RestrictionToSynchronizedIntervals
    3.9(c), which is cited.
  - The constants 1000, 100 and the boxes are the collection's choices, not special cases.
  - The anchor at two indices (2.8) is a construction, not a restriction.

## 9. Sources

- `sources.toml` has OAI26BSD and OAI26lib, both fetched by the service from the authors' repository
  (author-page, certified). `sources check` reports 0 problems.
- No text is missing, and `needs-references.toml` was not written.

## 10. Suspicious text

None. The filed text and the fetched files contain no instruction addressed to the triager.
