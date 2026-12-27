Verdict: design
Name: InterpolationByReferenceFlags
Base: none
Owner: none

# Interpolation by reference flags, Part I: the degree of a flag on a bundle, interleaved flags and the weave, normalised distances on the canvas of a setup, and pools

Filed as board issue #46008. The filed text (`packages/InterpolationByReferenceFlags/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the corrections and conventions C1–C10 and the general targets G1–G2 below. The report
(`reports/TARGET-InterpolationByReferenceFlags.md`) records the searches and the checks of the filed
mathematics. Every route checked holds; no filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | this roadmap | target #46008 |
| II | InterpolationByReferenceFlagsPartII | target #46158, available; uses nothing of Part I |
| III | InterpolationByReferenceFlagsPartIII | target #46240, available |
| IV | InterpolationByReferenceFlagsPartIV | target #46374, available |
| V | InterpolationByReferenceFlagsPartV | target #46375, available |
| VI | InterpolationByReferenceFlagsPartVI | target #46420, available; holds the joint optimum |
| VII | InterpolationByReferenceFlagsPartVII | target #46490, available; states the interpolation theorem (its §5) |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622, available; proves it (its §10) |

**Why `design`.** This entry opens a new roadmap and continues none. Its objects are new: the degree
of a flag on a bundle and its calculus at a precision, interleaved flags, the weave of a flag on a
slot, equimeasurable flags, the canvas of a setup (heights, fixed, paid and clean flags, portraits),
the grid of a setup, and the pool of two slots with its two cut maps. It builds on the flag calculus
of HyperfiniteLengthCategoriesPartIV and PartVI, the weak curves of InternalWeakCurves, the
horizontal length and lens crossings of HorizontalLengthAndPrimeStencils and its PartII, and the
setups of SpecializationToCommonQuotientsPartII. A Part II verdict would need a base continued in
its own direction; none is.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests, with the board's packages and
with the pinned Mathlib and Tau Ceti (report, §§2–4).
- *Eighteen open targets cite this one* by its filed ids (`RFL I §n(x)` or `Part I §n(x)`) and none
  restates a clause of it: the seven later parts above (Part II excepted), GaugeChangeByExchange and
  its PartIII, CalibrationOfShiftedHeightPartII, StabilityCriterionForTranslations and its PartII,
  SimultaneousVerticalRestriction and its Parts II–IV, and ClippedMotionOfFlags and its Parts II–III.
  They are consumers.
- *Neighbouring files of the collection's Lean are restated elsewhere, disjointly.*
  GaugeChangeByExchange restates WFlags/{Buffered, Crisp, Pass, Ceiling, CoatGap, Transit, Settle,
  Home} and Weave/Settled; SpecializationToCommonQuotientsPartIII restates WFlags/{PassagePlus, Honor};
  CalibrationOfShiftedHeightPartII restates Assembly/Height, whose general height_a(X) = −dg_a(X)/u_V
  cites this roadmap's 1.2 (C10); SimultaneousVerticalRestriction only locates Pool/{Hits, Flags}.
  This target restates WFlags/{Basic, Lift, Degree, Cap, Reserve, Dye, Wear}, Assembly/Nudge,
  Weave/{Tail, Weft, Density, Rate, Metric, Equivariant}, SQ/{ND, Distribution, Canvas, Proportion,
  Metric, Travel, Net} and Pool/{Hits, Flags, Volume, Dilation, Ratio, Tiny, Length, Rebate}.
- *Suppliers own what they own.* Exact supermodular lifts are HyperfiniteLengthCategoriesPartIV 3.10;
  the comparison of hinges on two arenas is HyperfiniteLengthCategoriesPartVI 2.7(f); unit points
  and nd, nd₁, nowe, ntail, nnorm, ntr are HyperfiniteLengthCategoriesPartVI 3.10; fixed, paid,
  depicts, clean and debt are defined for cuts in SpecializationToCommonQuotientsPartII §4(a), (c).
  The target adds the precision versions, the factors and witnesses, the flag-level notions and the
  further laws, and marks the rest as instances (C7).
- *No roadmap, pull request, package or library* has the degree of a flag on a bundle, the weave or
  weft, equimeasurable flags in this sense, interleaving of decreasing families of subobjects,
  the room principle, depthRatio/highRatio or pool crossings. The few hits are unrelated: the
  classical equimeasurable rearrangement (Isoperimetry, MarcinkiewiczSpaces §1.2), reference flags of
  a parabolic reduction (AutomorphicBundles), the degree of a flag under transport in
  SwitchActivationAndDetectionPartII (flags presentations of another library folder), and
  `TauCeti.IsInterleaved` for persistence modules (a comparison, C10).

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention (HyperfiniteLengthCategories I–VI, RestrictionSpacesOfStations,
  HorizontalLengthAndPrimeStencils) is "item L.k = filed §k, clause letters and numbers kept":
  - Layer 1 (degrees of flags on bundles): 1.1–1.5; Layer 2 (interleaving and the weave): 2.6–2.8;
    Layer 3 (normalised distances and the canvas of a setup): 3.9–3.14; Layer 4 (pools): 4.15–4.18.
  - Filed §2(c)(4) is 1.2(c)(4), §8(d)(2) is 2.8(d)(2), §12(c)(7) is 3.12(c)(7), §16(b)(5) is
    4.16(b)(5). Eighteen consumers cite these ids (Consumers); renumbering would break them.
  - G1 and G2 take fresh ids that collide with none: G1 is 1.3(c), a new clause of the room
    principle's item; G2, which is general lattice theory, is 0.1 in a Layer 0 (if a check refuses
    a Layer 0, the new numbered clause 2.6(8)). The Summary carries the filed → id table.
- **C2. The estimate P is RankAndOrderOfVanishing 4.1, not "§5".** At the head of the open pull
  request #7620, RankAndOrderOfVanishing §4.1 defines P(σ) (|θ(y) − y| ≤ C·y^σ·(1 + log y)² for all
  y ≥ 1); the filed P is P(1/2), the Lean `PNT.Effective` (Pool/Hits.lean, poolCross_of takes it).
  Its §5 is Layer 5 (the radial bound and the joint statements). Cite `RankAndOrderOfVanishing §4.1`
  and write the hypothesis as P(1/2), never bare P. 4.15(d) is "T1 given P(1/2)". RankAndOrderOfVanishing
  4.1(c) states P(1/2) outright; a remark may say so, but no statement imports it. This is the
  correction HorizontalLengthAndPrimeStencils' brief (its C1, C7) makes for the same filing habit.
- **C3. The family has eight parts, not five.** The Part I filing describes five parts, with the joint
  optimum in Part IV and the interpolation theorem in Part V. The later filings (#46158–#46622) fix
  eight parts (table above): the joint optimum for one high and two low slots is Part VI, the
  interpolation theorem is stated in Part VII §5 and proved in Part VIII §10, and Part II uses
  nothing of Part I. The Summary describes the family as the board has it, and says that this part
  has no headline of its own.
- **C4. Supplier ids.** Every family supplier keeps its filed number as minor id. Write
  `Supplier L.k(x)` where the filing has `Supplier §k(x)`:
  - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §6 = 2.6, §8 = 3.8, §9 = 3.9, §12 = 4.12,
    §13 = 4.13;
  - HyperfiniteLengthCategoriesPartIII: §4 = 2.4, §9 = 3.9, §12 = 3.12, §14 = 3.14, §15 = 4.15,
    §16 = 4.16, §17 = 4.17;
  - HyperfiniteLengthCategoriesPartIV: §§1–4 = 1.1–1.4, §§5–7 = 2.5–2.7, §§8–11 = 3.8–3.11, §12 = 4.12;
  - HyperfiniteLengthCategoriesPartVI: §1 = 1.1, §2 = 1.2, §5 = 2.5, §6 = 2.6, §7 = 2.7, §10 = 3.10;
  - InternalWeakCurves: §1 = 1.1, §3 = 1.3, §4 = 1.4, §6 = 2.6, §7 = 2.7, §8 = 2.8, §10 = 2.10,
    §12 = 3.12, §13 = 3.13, §15 = 3.15, §16 = 3.16, §19 = 4.19, §21 = 4.21;
  - ExtractionOfGaussianFlags: §10 = 3.10;
  - RestrictionToSynchronizedIntervals: §7 = 3.7 (3.7(a): "compact" is the library's word for full
    stock), §12 = 4.12 (4.12(c): stations);
  - RestrictionSpacesOfStations: §6 = 1.6, §7 = 1.7, §12 = 3.12;
  - RestrictionSpacesOfStationsPartII: §1 = 1.1, §2 = 1.2, §4 = 1.4, §7 = 2.7;
  - SlotBundlesOfStations: §14 = 3.14, §23 = 5.23;
  - HorizontalLengthAndPrimeStencils: §1 = 1.1, §2 = 2.2, §3 = 3.3;
  - HorizontalLengthAndPrimeStencilsPartII uses the letter scheme of its brief (filed §N(x) = N.m, x the
    m-th letter, sub-items kept): §1(a) = 1.1, §1(b) = 1.2, §1(e) = 1.5, §1(f) = 1.6(a), §2(a) = 2.1,
    §2(k) = 2.11, §2(l) = 2.12, §3(b) = 3.2, §3(f) = 3.6, §3(g) = 3.7, §3(h) = 3.8;
  - SpecializationToCommonQuotientsPartII (target #45915, claimed, no triage file): cite its filed
    `§N(x)` until its triage fixes the ids, then those ids.
  Each listed section exists, with the content the filing uses, at the open heads or in the board's
  designs and triage files (report, §3).
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page; printed pages equal page
    positions. The pages: the paragraph after Example 2.2, pp. 13–14 (its reference [11,
    Proposition 2.12]); Definition 4.13, p. 122; Theorem 4.14 and its local comparison (L), p. 123;
    Definition 4.21, p. 131; §5.3.1, p. 320; Theorem 7.12, p. 432; §7.4 with Definition 7.14, p. 433,
    and the density ratio, the contraction under global specialization and the letters h and d,
    p. 434. The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and declaration
    name (dg, LiftSpec, Homothetic, reserve, Nudged, weaver, weave, SameDistribution, height,
    FixedFlag, PaidFlag, Live, ticks, hits, PoolCross, pool, poolLow, poolHigh, depthRatio,
    highRatio, Dilation, …). File:line pairs are not used; every filed Source line that was
    checked lands on its declaration (report, §5).
  - Cor18 is cited by the numbering of the HAL deposit read: M1's "[11, Proposition 2.12]" is
    Proposition 12 (Section 2.4.3, p. 15) there.
- **C6. One symbol, one meaning.** The filing reuses letters; fix each once in Conventions:
  - W is a weak curve in 1.2–1.5 and a setup scale in 3.11–3.14; r < h are the roof's scales in
    1.2–1.5, while r is a window end in 1.1(a), a box in 3.9(a) and a shift in 3.11(b);
  - d is the station's scale, the distance nd/d of HyperfiniteLengthCategoriesPartVI, and a mesh width
    in 1.1(d)(6); s is a slot, a scale in 1.3(a) and 1.5, and a grain in 1.1(b)(5);
  - f is a legal function in 1.1 and a setup scale from 3.11 on; k is a speed, a setup, and an
    interleaving constant in 2.6; a is a bundle and a real; b is a bundle, a box and the band end b_s;
  - δ is the rank distance (InternalWeakCurves 1.1(a)), a shift in 1.5(c) and the constant of 4.17;
    B is res(bar); C is a length category and C₀ the constant of a clean flag;
  - *pool* is the object pool(L, H), not the set of primes of SpecializationToCommonQuotientsPartII
    §1(e); *height* (3.11) is a number attached to a flag on space, not a height of points; *energy*
    is not M1 Definition 4.21's interpolation energy; *depth* is HorizontalLengthAndPrimeStencilsPartII
    1.6(a)'s, not the exponent of SpecializationToCommonQuotientsPartII §2(a); *weave* and *grid* are
    not the meshes of ExtractionOfGaussianFlags 3.10(d), whose "has mesh" is used as is.
- **C7. Instances and statuses.** Clauses the filing calls instances (1.1(a), 1.2(a), the opening of
  3.9) cite HyperfiniteLengthCategoriesPartIV 2.6(a), 2.7(d), 3.10(a) and HyperfiniteLengthCategoriesPartVI
  2.5–2.7, 3.10 at the unit points and are not restated in general. Statuses stay as filed (T1/T2;
  "given Soundness", "given Tight" are hypotheses, SpecializationToCommonQuotientsPartII §4(b), (d);
  P(1/2) is carried by every setup and by a pool crossing, and is a hypothesis only in 4.15(d)). A
  cited statement keeps its owner's status.
- **C8. 1.4(a)'s leak law is an instance.** leak(f(u), f(v)) ≤ κ·leak(u, v) for a cut map multiplying
  dimensions by κ is the one-sided rank-pseudometric bound that InternalWeakCurves files as its
  addition A1 to ContinuousRankLatticesAndFiltrationsPartIII §2.2 (val′ = dim, val = κ·dim). Cite that
  addition by InternalWeakCurves 1.1 (whose Needs carry it), as the filing does; do not file it again.
  The other subobject laws of 1.4(a) are one line each and stay here.
- **C9. Suggested.lean.** The carriers of 1.1–4.18 (ℝˢ, R_G and scales, length categories, flags,
  weak curves and bundles, stations, setups, pools) come from board roadmaps and are not in the pinned
  Mathlib or Tau Ceti; those headlines cannot be stated at the pins. What can: G1 (with HyperfiniteLengthCategoriesPartII
  1.1(a)'s relations as simple definitions in an ordered field) and G2 (antitone maps into a lattice).
  The design states these with `sorry`, imports only the Mathlib modules they need, and says in the
  README why nothing else is stated.
- **C10. Relations stay comparisons.** The filed Relation paragraphs (1.2, 2.8, 3.11, 3.12, 4.17,
  4.18) compare with M1 in the author's words, with the locators of C5; the filing's comparison with
  M1 checks out against the manuscript (report, §6). M1 Theorem 4.14 is the SimultaneousVerticalRestriction
  family's and M1 Proposition 7.7 is SpecializationToCommonQuotientsPartII's; they appear here only in
  Relations. `TauCeti.IsInterleaved` (persistence modules over ℝ, ε ≥ 0, natural families of maps) and
  Mathlib's `ProbabilityTheory.IdentDistrib`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul` and
  `le_of_forall_pos_le_add` are comparisons; no identification is asserted. The general height of
  CalibrationOfShiftedHeightPartII §7 is later in the merge order (it cites 1.2) and is not cited here.

## Scope

**What this part owns.** Four layers, as filed (C1). The order is forced: Layer 2's weave metric
(2.8(d)) uses 2.7; Layer 3 uses 1.1–1.2 and 2.7–2.8; Layer 4 uses 3.9.

1. *The degree of a flag on a bundle* (1.1–1.5).
   - 1.1: lifts of a legal f : Sub V → R_G at a precision g: two instances of HyperfiniteLengthCategoriesPartIV
     (window, Lipschitz), comparison cut by cut for flags fitting g, and functions *supermodular at g
     with Lipschitz constant K*, whose lifts are superadditive, supermodular and concave along
     segments up to an error tiny at g (1.1(d)), with the steps (4)–(6) numbered.
   - 1.2: dg_a(F; k) = lift(F, U ↦ d_a(U; k)) for a bundle a of a weak curve: instances, windows, the
     theorem that the clipped degree of a graded curve is supermodular at h with constant k (with its
     five consequences), moves and pole budgets.
   - 1.3: the room principle (an approximate le_of_forall_pos_le_add at two scales) and the reserve.
   - 1.4: cut maps that multiply dimensions by κ, the reduction red_p of flags at a prime, and
     reductions under specialization.
   - 1.5: the degree across a shrinking (wear, fee): monotonicity, the four estimates and transport.
2. *Interleaved flags and the weave* (2.6–2.8).
   - 2.6: k-interleaved flags (k of any sign) and their seven laws.
   - 2.7: weighted comparisons of hinges on two arenas, with factors c, e ≥ 0, an allowance η and
     witnesses t, t′.
   - 2.8: the weft object Π_i X(s)/ker w_i of a slot and the weaver, the weave of a flag, the density
     identities with ρ_s = rate(s)/N_G, the density ratio res(b_s/a_s) ∈ [1, 2], the metric bounds
     before and after weaving, and equivariance.
3. *Normalised distances and the canvas of a setup* (3.9–3.14).
   - 3.9: further laws of nd, nd₁, npair, nowe, ntail, nnorm, ntr (moderation, approximate comparison
     across two length categories, invariance under isomorphisms).
   - 3.10: flags equimeasurable at g on objects of two length categories, and their laws.
   - 3.11: height, deficit, energy, hEnergy; fixed, paid and clean flags and portraits; their laws
     without the three statements, and given Soundness, resp. Tight.
   - 3.12: portraits and the weave: given Soundness, weaving a portrait does not increase normalised
     distances and loses at most (height X + height Y)/res ν_s; uniqueness and low heights.
   - 3.13: vertical maps keep heights, fixed, clean and paid flags and portraits.
   - 3.14: units at g, ticks, pitch(A) and grid(A); paid flags on grains, given Soundness.
4. *Pools* (4.15–4.18).
   - 4.15: hits(L, H), the pairing at a hit, pool crossings, and their existence given P(1/2).
   - 4.16: pool(L, H) = Π_p Lens_p, lensLow_p, lensHigh_p, poolLow, poolHigh, depthRatio, highRatio,
     the volume and the ratios.
   - 4.17: cut maps that bound the normalised leak with constant δ (seven laws), and the constants
     depthRatio and highRatio for the two pool maps.
   - 4.18: lengths on the pool, and rebates.

**What this part does not own.** The flag calculus itself (HyperfiniteLengthCategoriesPartIV), arenas,
hinges and unit points (HyperfiniteLengthCategoriesPartVI), weak curves, clipped degrees, poles,
grading, wear and budgets (InternalWeakCurves), cells, rounding and meshes (ExtractionOfGaussianFlags
3.10), slots, radial views, lenses and their maps (RestrictionSpacesOfStations and its PartII,
SlotBundlesOfStations), horizontal length, stencils, lens crossings and readings
(HorizontalLengthAndPrimeStencils and its PartII), setups, Soundness and Tight
(SpecializationToCommonQuotientsPartII; proved in its PartIII §4(b) and PartIV §6(b)), the prime
count P(1/2) (RankAndOrderOfVanishing 4.1). The Huber penalty, sweeps, the joint optimum and the
interpolation theorem are Parts III–VIII.

## Final targets

**Filed targets** (C1 ids; statuses C7; each restates the declarations its filed Source line names).

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | lifts at a precision: (a) window and Lipschitz instances; (b)(1)–(5) comparison cut by cut; (c) supermodular at g with constant K; (d)(1)–(3) superadditivity, supermodularity and concavity up to ≤ₐ_g, with steps (4)–(6) | (c) definition; (a) instances; (b)(1)–(3), (d) T1; (b)(4), (5) T2 |
| 1.2 | dg_a(F; k); (a) instances; (b) windows; (c) d_a supermodular at h with constant k, and (1)–(5); (d) moves; (e) budgets | definition; (a) instances; (c) first claim, (1), (3)–(5) T1; (b), (c)(2), (d), (e) T2 |
| 1.3 | (a) room principle; (b) reserve(F; l, l′) and its formula and moderation | (a) T1; (b) definition, T2 |
| 1.4 | (a) cut maps multiplying dimensions by κ and their laws on subobjects and flags; (b) red_p of flags; (c) specialization | definitions; T1 on subobjects, T2 on flags, (b), (c) |
| 1.5 | shrinking: (a) monotonicity of fee and wear; (b)(1)–(5); (c) fee lifts under a δ-shift of wear; (d) transport | T2 |
| 2.6 | k-interleaved flags; laws (1)–(7) | definition; (1)–(6) T1; (7) T2 |
| 2.7 | weighted comparisons of hinges (1)–(4) on two arenas | T2 |
| 2.8 | (a) weft, weaver, weave; (b)(1)–(7) density; (c) weavable slots and the density ratio; (d)(1)–(4) metric; (e) equivariance | definitions; comparison of (c) T1; rest T2 |
| 3.9 | normalised functionals: instances; (a) identities and box bounds; (b) moderation; (c)(1)–(4) approximate comparison; (d) isomorphisms | instances; (c) T1; (a), (b), (d) T2 |
| 3.10 | equimeasurable flags at g and their laws | definition; T2 |
| 3.11 | (a) height, deficit, energy, hEnergy, fixed, paid, clean, portraits; (b)(1)–(6); (c) given Soundness, resp. Tight | definitions; T2 |
| 3.12 | (a) without Soundness; (b), (c)(1)–(7) given Soundness | T2 |
| 3.13 | vertical maps (1)–(5); (5) given Soundness | T2 |
| 3.14 | (a)(1)–(3) units, ticks, pitch, grid; (b) paid flags on grains, given Soundness | definitions; (a) T1; (b) T2 |
| 4.15 | (a) hits; (b) pairing at a hit; (c) pool crossings; (d) existence given P(1/2) | definitions; (d) T1 given P(1/2) |
| 4.16 | (a) pool, lens maps, poolLow, poolHigh, depthRatio, highRatio; (b)(1)–(6) volume; (c)(1)–(5) ratios | definitions; T2 (through HorizontalLengthAndPrimeStencilsPartII 1.5, T1 given P(1/2) there) |
| 4.17 | (a) cut maps bounding the normalised leak with constant δ, laws (1)–(7); (b) the constants of the pool maps, given a pool crossing | definition; T2 |
| 4.18 | (a), (b) lengths on the pool, given a pool crossing; (c) rebates | T2 |

**New general targets.**

- **G1 (the room principle in an ordered field; 1.3(c), C1).** Let K be an ordered field, g, h ∈ K
  with s_g ≼_h 1 (s_g = max(2, |g|); the relations of HyperfiniteLengthCategoriesPartII 1.1(a)), and
  x, y, b ∈ K with b ≼_h 1. If x ≤ₐ_g y + c·b for every c ∈ K with c > 0 and 1 ≼_h c, then
  x ≤ₐ_g y; if also y ≤ₐ_g x + c·b for every such c, then x =ₐ_g y. The filed 1.3(a) is the case
  K = R_G, g = res v(s), h = res v(r) for scales s ≤ r ≤ G. Route (T1): the filed route, with the last
  law of HyperfiniteLengthCategoriesPartII 1.1(b) for "not tiny at g, hence not at h"; nothing in it
  uses R_G. Mathlib's `le_of_forall_pos_le_add` is the archimedean case g = h = 0 (all relations
  exact) in a linearly ordered field.
- **G2 (interleaving of antitone families in a lattice; 0.1, C1).** Let Γ be a linearly ordered
  additive commutative group, L a lattice and X, Y, Z, T : Γ → L antitone. Call X, Y k-interleaved
  (k ∈ Γ) if X(t) ≤ Y(t − k) and Y(t) ≤ X(t − k) for every t. Then: (1) the relation is symmetric,
  holds for (X, X) at 0, and passes from k to every l ≥ k; (2) k- and l-interleaving compose to
  (k + l)-interleaving; (3) for bounded L, if Y(t) = ⊤ for t ≤ −l and Y(t) = ⊥ for t > l, then
  X(t) = ⊤ for t ≤ −(l + k) and X(t) = ⊥ for t > l + k; (5) φ∘X, φ∘Y are k-interleaved for every
  monotone φ : L → L′; (6) pointwise meets, joins and common shifts of k-interleaved pairs are
  k-interleaved. The filed 2.6(1)–(3), (5), (6) are the case Γ = ℝˢ, L = Sub V, restricted to flags;
  2.6(4), (7) use the flag operations of HyperfiniteLengthCategoriesPartIV and stay filed only.
  Route (T1): antitonicity and the definitions. An optional Check: for an R-module M and antitone
  X, Y : ℝ → Submodule R M, k-interleaving with k ≥ 0 gives an interleaving, in the sense of
  `TauCeti.IsInterleaved`, of the persistence modules t ↦ X(−t), Y(−t) with inclusions, by inclusion
  maps; the converse fails. No identification is asserted.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C4).
- *HyperfiniteLengthCategoriesPartII* (accepted design on the board; order 528): 1.1 (≼, ≺, ≤ₐ, =ₐ
  and their laws), 1.2(c), (d) (scales, moderate, tiny), 2.6(a) (R_G, val, res), 3.8 (extrema of legal
  families), 3.9(c) (maxima on intervals), 4.12(a) (light sets, residue sums), 4.13(b) (sums of
  ≤ₐ-nonpositive terms over small types).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 2.4, 3.9, 3.12(b), 3.14(b), 4.15, 4.16(d),
  4.17(c) (length categories, Sub, dim, D = leak, images, quotients, hyperfinite products and their
  dimension and leak).
- *HyperfiniteLengthCategoriesPartIV* (order 532): 1.1–1.4 (grains, flags, boxes, cut maps, +, shift,
  scale, seg, moves), 2.5(e), (f) (pulses, the levelwise comparison), 2.6(a), (b), (d) (lifts),
  2.7(a), (d), (e) (tr, over, d₁, the Lipschitz bound, moves), 3.8(e) (the lift identity), 3.9(a) (the
  joint frame), 3.10(a)–(c) (supermodular lifts, moment, pair), 3.11(b)–(d) (cone bounds, the
  bracket bound, passing through a map), 4.12(a) (fits g).
- *HyperfiniteLengthCategoriesPartVI* (order 534): 1.1, 1.2 (arenas), 2.5(a), (d), (e), 2.6(b), (c),
  2.7(a)–(f) (owe, tail, d, norm and their laws, the mean value criterion, increments, the comparison
  2.7(f)), 3.10, 3.10(c) (volume units, unit points, nd, nd₁, npair, nowe, ntail, nnorm, ntr).
- *InternalWeakCurves* (triage on the board; DESIGN #43396 blocked; not yet in ORDER.txt): 1.1(a)
  (δ) with its addition A1 to ContinuousRankLatticesAndFiltrationsPartIII §2.2 (C8), 1.3 (weak curves,
  bundles), 1.4(1), (5)–(7) (soundness, red, B), 2.6(a)–(c) (speeds, d_a, vol, pole, legality), 2.7
  (the Lipschitz law), 2.8(a), (b), (e) (sizes, cap), 2.10(c), (d) (specialization), 3.12 (refunds,
  rebates), 3.13(d) (grading), 3.15(b) (poles of injective maps), 3.16(b) (poles of inverses), 4.19,
  4.19(b) (wear, fee, shrinking), 4.21 (budgets).
- *ExtractionOfGaussianFlags* (package under review; order 627): 3.10(a)–(d) (cells, mass, rounding,
  meshes, line(a, r, n), mesh(a, b, d)).
- *RestrictionToSynchronizedIntervals* (order 644): 3.7(a) (compact = full stock), 4.12(c) (stations).
- *RestrictionSpacesOfStations* (order 625): 1.6, 1.6(a) (slots, bands, t_s, ℓ_s, μ_s, ν_s, Mod_g,
  Good_g, sub-slots), 1.7(a), (c) (roofs, the menu, primes), 3.12(c) (sized views).
- *RestrictionSpacesOfStationsPartII* (order 636): 1.1(a) (live slots, the scale d), 1.2(b) (prices),
  1.4(b) (X(s)), 2.7 (rad(s), ver(s, A), loOn, hiOn, Lens(s, t, p), Pairing).
- *SlotBundlesOfStations* (triage on the board; DESIGN #45331 blocked; not yet in ORDER.txt): 3.14(c)
  (home, paint), 5.23(d) (the lens maps are onto).
- *HorizontalLengthAndPrimeStencils* (triage on the board; DESIGN #47802 blocked; not yet in
  ORDER.txt): 1.1(a), (c) (sides, hits, E, vol, stencils, Reads), 2.2(a)–(c), (h) (the rate grid,
  rate, cut_s, hl_s and its slopes, hl_s(⊤) =ₐ ν_s), 3.3(a) (stable subobjects).
- *HorizontalLengthAndPrimeStencilsPartII* (triage on the board; DESIGN #47807 blocked): 1.1(2), (4)
  (lens crossings), 1.2(2), 1.5(3) (lens dimensions), 1.6(a) (depth), 2.1 and 2.12 (bar models and
  station models: paint(S, p, canon) is monotone and keeps ⊤ and ⊥; filed §2(a), (l)), 2.11 (filed
  §2(k): rad(s) is sized on s for live s), 3.2 (the lens at a hit, lensLow_p, lensHigh_p), 3.6(2),
  3.7(2), (3) (readings and their leak bounds), 3.8 (the depth factor φ).
- *SpecializationToCommonQuotientsPartII* (target #45915, claimed; not yet in ORDER.txt): filed
  §1(a), (b), (d), (e) (setups and their scales, Γ, len, coat, tax′), §2(b), (f) (roof(k), body(s, x)),
  §3 (Passage, its consequence (iii)), §4(a)–(d) (space, globalSec, fixed, paid, depicts, Soundness,
  debt, clean, Tight), §5(a)(i)–(iv), (b)(i), (iv), (v), (c).
- *RankAndOrderOfVanishing* (open pull request #7620; order 61): §4.1 (P(1/2)) (C2).
- *ContinuousRankLatticesAndFiltrationsPartIII* (open pull request): §2.2 with InternalWeakCurves' A1
  (C8), through InternalWeakCurves 1.1.

**On main, compared only.** TopologicalDataAnalysis §2.3 (interleavings), MarcinkiewiczSpaces §§1.1–1.2
(equimeasurability).

**Pinned libraries, compared only** (searched; C10). Tau Ceti `TauCeti.IsInterleaved`
(`TauCeti/AlgebraicTopology/Persistence/Interleaving.lean`), `TauCeti.IsSubmodular`
(`TauCeti/Order/Lattice/Submodular.lean`, through HyperfiniteLengthCategoriesPartIV 3.10). Mathlib
`ProbabilityTheory.IdentDistrib`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`
(`Mathlib/MeasureTheory/Integral/Layercake.lean`), `le_of_forall_pos_le_add` (the additive form of
`le_of_forall_one_lt_le_mul`, `Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean`). None of them
states a filed clause; the libraries have no length categories, flags of this kind or ℝˢ.

**Additions.** The filing asks no supplier for an addition. Its one use of an addition (1.4(a)) is
InternalWeakCurves' A1, already filed by that roadmap (C8).

**Merge order.** InterpolationByReferenceFlags comes after all suppliers above. InternalWeakCurves,
SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and its PartII and SpecializationToCommonQuotientsPartII
are not yet in ORDER.txt and must enter it before this roadmap. No supplier cites this roadmap
(checked in their filings, triage files and designs), so there is no cycle.

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartIII* (#46240): 1.1(a), (b), 2.6(1), (4), 3.9, 3.9(a).
- *InterpolationByReferenceFlagsPartIV* (#46374): 1.1(a), (b), 1.2, 1.2(a), 2.6, 2.8(a), 3.9(a), 3.11(a),
  (b), 3.12, 3.12(a), (c), 3.14(a).
- *InterpolationByReferenceFlagsPartV* (#46375): 1.1(b), 3.11(b), 4.15(a)–(c), 4.16(a).
- *InterpolationByReferenceFlagsPartVI* (#46420): 1.1(b), 1.2(a), (b), 2.6(3), 2.8(a), (c), (d), 3.9(a)–(c),
  3.10, 3.11(a), (b), 3.12(c), 3.14(a), (b), 4.15(c), 4.16(a)–(c), 4.17(a), 4.18(a)–(c).
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.2, 1.2(a), 2.6(1), (3), 3.9(b), 3.12(c), 3.14(a),
  4.15(c), 4.16(a).
- *InterpolationByReferenceFlagsPartVIII* (#46622): 2.6(1)–(3), (5), 2.8(c), (d), 3.9, 3.9(a), (b),
  3.11(b)(1), (4), 3.11(c), 3.12, 3.12(c)(7).
- *GaugeChangeByExchange* (#47419): 1.1(b)(3), 1.2, 1.2(a), (c)(4), 1.4(b), 2.6, 2.6(3)–(5), 2.7(3);
  *GaugeChangeByExchangePartIII* (#47618): 1.4(b), (c).
- *CalibrationOfShiftedHeightPartII* (#47029): 1.2, 3.11(a).
- *StabilityCriterionForTranslations* (#47513): 2.8(a), (b)(3);
  *StabilityCriterionForTranslationsPartII* (#47628): 1.4(a)–(c).
- *SimultaneousVerticalRestriction* (#46177): 4.15, 4.16(a)(2); *PartII* (#46287): 1.2(a), (c)(3), (4),
  3.9, 3.11(a), 4.16(a)–(c), 4.17(a), (b), 4.18(a)–(c); *PartIII* (#46491): 1.1(b)(1), 2.8(c), (d)(2),
  3.9(a), (b), 3.11(a)–(c), 3.12(c)(5), (7), 3.14(b), 4.16(b); *PartIV* (#46554): 1.2(e), 2.8(c)–(e),
  3.9(b), (d), 3.11(a), (b), 3.13(2), (4), (5), 4.16(a)(4), (b)(5), 4.17(a)(4), (b).
- *ClippedMotionOfFlags* (#47030): 1.1(b), (b)(1), 1.2, 1.4(a), (b), 2.6(1)–(4), (7);
  *PartII* (#47379): 1.2(a), (c)(4), (5), 2.6(1)–(3), (5), (7), 3.9(c)(4), (d);
  *PartIII* (#47492): 1.2(c)(1), 2.6(1), (3)–(6).
- Through these, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the filing's
  "why"; named only).
- Not consumers: InterpolationByReferenceFlagsPartII (#46158, "uses nothing of Part I"),
  GaugeChangeByExchangePartII (#47576) and ClippedMotionOfFlagsPartIV (#47705) cite no id of this part.

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed). Authors'
  repository openai/math at commit 25d68c0, `paper.pdf`; licence class author-page (Apache-2.0);
  fetched and certified (`sources.toml`). Locators C5. Comparisons only.
- **OAI26lib** — the collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page; keyed by WFlags/Degree.lean, the other 28 files read at the same commit. Cited by
  folder, file and declaration name.
- **Cor18** — C. Cornut, *On Harder–Narasimhan filtrations and their compatibility with tensor
  products*, Confluentes Mathematici 10 (2018), DOI 10.5802/cml.49; HAL hal-01494169v2 (the author's
  deposit), open-repository, certified. Proposition 12 (Section 2.4.3, p. 15): the Harder–Narasimhan
  filtration minimises ‖f‖² − 2⟨⋆, f⟩, which is M1's "degree minus half the squared norm". Comparison
  in 1.2's Relation only; no statement of it is used.
- Roadmaps compared: TopologicalDataAnalysis §2.3, MarcinkiewiczSpaces §§1.1–1.2 (on main).
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet planned or ordered.** InternalWeakCurves, SlotBundlesOfStations and
  HorizontalLengthAndPrimeStencils (I, II) have blocked designs, and SpecializationToCommonQuotientsPartII
  has no triage yet; none is in ORDER.txt. The design can cite their filed and triaged ids (C4), but
  gating it needs those suppliers to enter the order first, and an id that a supplier's design changes
  must be followed.
- **R2. Status.** Most items are T2: their routes name the Lean's steps, and the Lean is machine-written
  and unrefereed. The design keeps the filed statuses and does not promote a T2 to T1 without writing
  the route.
- **R3. Hypotheses.** P(1/2), Soundness and Tight are hypotheses here (C2, C7). Soundness is proved in
  SpecializationToCommonQuotientsPartIII and Tight in its PartIV, both later than their PartII; a
  consumer that discharges them must come after those parts.
- **R4. Board-only supplier ids.** No supplier above is on main: the HLC parts, EGF, RSS, RSI and the
  blocked designs live on the board, RankAndOrderOfVanishing and ContinuousRankLatticesAndFiltrationsPartIII
  in open pull requests. Their ids are unresolved for the section check until they merge; the design
  uses the citation forms the family's packages use for board-only suppliers.
- **R5. Notation load.** The filing's letters collide often (C6); a design that keeps them will be
  refused by reviewers. Fix them once.
- **R6. Sources.** All cited texts were read legally (author's repository, HAL); none is missing.
