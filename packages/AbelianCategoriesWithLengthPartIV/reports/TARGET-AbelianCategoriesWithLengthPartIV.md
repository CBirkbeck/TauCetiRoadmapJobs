# Report: TARGET-AbelianCategoriesWithLengthPartIV (board issue #45549)

**Verdict: `part-ii`.** Name: AbelianCategoriesWithLengthPartIV. Base: AbelianCategoriesWithLength.

The target is the last part of a four-part filed family. Parts I–III have merged triage briefs and open design jobs, with
no design yet:
- Part I: verdict `design`, design job #46901;
- Part II: verdict `part-ii`, design job #46900;
- Part III: verdict `part-ii`, design job #46934.

Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries defines a rank ultraproduct
of categories with a length. Seven board targets cite this part by section. Two general statements are added (G1, G2 of
`target.md`). No references request was made.

## What I read

- **The filing.** The whole filed text (`packages/AbelianCategoriesWithLengthPartIV/filed.md`, 152 lines).
- **The family.**
  - The merged sibling briefs: `packages/AbelianCategoriesWithLength/target.md`,
    `packages/AbelianCategoriesWithLengthPartII/target.md` and `packages/AbelianCategoriesWithLengthPartIII/target.md`,
    with the Part III report.
  - The filed texts of Parts I and III, for every citation this filing makes of them ("Supplier contracts").
- **Board issues that name the family or the object.** I searched the board's open issues for "rank ultraproduct",
  "AbelianCategoriesWithLength" and "ultraproduct". I saved 23 issue bodies to scratch and read them as data: #46266,
  #46329, #46789, #46392, #46393, #46373, #46191, #45607, #46808, #45558, #39298, #46285, #45561, #46053, #45683, #45716,
  #45606, #46074, #45712, #45713, #45870, #45601 and #45604.
- **Roadmaps at their pull-request heads**, with `roadmaps show`:
  - ContinuousRankLatticesAndFiltrations (#6941): Conventions, §§1.1–1.3, 11.3–11.5;
  - ContinuousRankLatticesAndFiltrationsPartII (#7002): §6.2;
  - ContinuousRankLatticesAndFiltrationsPartIII (#7443): Conventions, Layers 2–3, and its `Suggested.lean`;
  - SaturationAndQuantifierElimination (main): §0.4.

No text read contained an instruction addressed to me. Nothing suspicious to report.

## Searches (ownership and duplication)

`roadmaps grep` over main and every open roadmap pull request (case-insensitive):
- **`ultraproduct`** (400-line limit reached; the hits grouped by file). The relevant hits:
  - ContinuousRankLatticesAndFiltrations §§11.4, 11.5: ultraproducts of continuous rank lattices and of measured
    systems;
  - ContinuousRankLatticesAndFiltrationsPartII §6.2: rescaled ultralimits;
  - ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.6: limits of filtrations in an ultraproduct of continuous rank
    lattices;
  - RealisationOfMatrixRankFunctionals §5.4: universes of those ultraproducts;
  - MetricUltraproductsOfNormedRings, NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields and
    SaturationAndQuantifierElimination: first-order and metric ultraproducts of structures, rings and fields;
  - ModularRepresentationSemisimplification: an ultraproduct of 𝔽̄_p in a proof about Deligne categories;
  - set theory (MeasurableCardinalsAndUltrapowers), operator algebras and perfectoid spaces: other objects.

  None defines an ultraproduct of categories with a length, or of lattices with a non-strict valuation.
- **`serre (quotient|class|subcategor)`** and **`isoModSerre|IsSerreClass|SerreClassLocalization`**: no roadmap states a
  comparison of an ultraproduct of categories with a Serre quotient.
- **`isotone valuation`**: ContinuousRankLatticesAndFiltrationsPartIII (the supplier) and the family's own briefs.
- **`ArithmeticSystemsOnShiftedLattices|valued lattice`**: no roadmap of that name. The phrase "real-valued lattice" is
  ContinuousRankLatticesAndFiltrations §1.1 and its users. `roadmaps resolve` on `target.md` confirms that the name is
  found nowhere. The briefs of Parts I and II, SwitchActivationAndDetectionPartII and PreparationAtComplexPlaces record
  the same.

`roadmaps overlaps`, run on the filed text, found the closest open roadmaps in vocabulary at scores of 0.11 or less:
MetricUltraproductsOfNormedRings, NonstandardExtensionsAndTransfer, ObstructionToMixing and ArithmeticTensorProductFormula
III, VII. On main the closest was MeasurableCardinalsAndUltrapowers at 0.08. No roadmap is close in the results it names.

Board packages: 25 `target.md` files mention "ultraproduct". The ones near this object are:
- the three family briefs;
- HyperfiniteLengthCategories I, II and V: internal ultrapowers, "length categories at a scale", Mathlib's one-sorted
  `FirstOrder.Language.Ultraproduct`;
- ContinuousRankLatticesAndFiltrations I and II, ArakelovDegreesOnArithmeticGaussianGeometriesPartII and
  ArithmeticGaussianGeometriesPartII: continuous rank lattices.

None plans this target. The board packages index lists no package under review.

**Pinned Mathlib** (each name read in its file):
- `isCompact_iff_ultrafilter_le_nhds` with its alias `IsCompact.ultrafilter_le_nhds` (Topology/Compactness/Compact.lean);
- `tendsto_nhds_unique` (Topology/Separation/Hausdorff.lean);
- `FirstOrder.Language.Ultraproduct.sentence_realize` (ModelTheory/Ultraproducts.lean);
- `Sublattice` (Order/Sublattice.lean);
- in namespace `CategoryTheory.ObjectProperty`:
  - `IsSerreClass` (Abelian/SerreClass/Basic.lean);
  - `isoModSerre` (Abelian/SerreClass/MorphismProperty.lean);
  - in Abelian/SerreClass/Localization.lean: `SerreClassLocalization.abelian` (attribute stacks 02MS),
    `SerreClassLocalization.map_eq_zero_iff`, and the instances `HasLeftCalculusOfFractions` and
    `HasRightCalculusOfFractions` for `isoModSerre`;
- `CategoryTheory.Functor.IsLocalization` (Localization/Predicate.lean, a Prop class);
- `CategoryTheory.Functor.IsEquivalence` (Equivalence.lean, a Prop class).

I found no `Abelian` or `Preadditive` instance on a product of categories: Mathlib/CategoryTheory/Pi has Basic and
Monoidal only, and a search for such instances found none. That is why C8 keeps 4.4(e) out of `Suggested.lean`. Mathlib
has no ultraproduct of categories.

**Pinned Tau Ceti:**
- Serre-class utilities under TauCeti/CategoryTheory/Abelian/SerreClass, among them
  `CategoryTheory.ObjectProperty.isoModSerre_isZero_iff`;
- `SeparationQuotient.instLattice` (TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean);
- uses of `Ultrafilter` in topology and model theory (TauCeti/ModelTheory/Order.lean).

None of these is an ultraproduct of categories.

Nothing owns the target.

## Consolidation

- **Parts I–III** are separate targets by the filing's own division, with disjoint scopes (their briefs' "What it does
  not own"). No merge.
- **FunctorsOnRankUltraproducts I–III** (#46266, #46329, #46789) are filed later and are broader in another direction:
  universal property, tensor products, induced functors. They cite this part for the definition, the existence theorem,
  the consequences of a presentation, 𝒦 and §4(e), and restate none of them. One real point of contact:
  - their Part I's H3 (3.2), with (1.4), is the general universal property whose abelian case is filed §4(e);
  - their (2.1) repeats the graph step of filed §4(c).

  That is one T2 statement and one route step, not two plans of the same theory. The direction is fixed: this part is
  earlier and never cites them (`target.md` C7, R6). No merge.
- **ContinuousRankLatticesAndFiltrations §11.4** is an open roadmap pull request, not a board target or design, so
  `merge-into` does not apply. It is not a duplicate either:
  - filed §2(a) is strictly more general in its hypotheses (isotone, non-strict, no limit conditions, any sublattice of
    bounded families);
  - §11.4 adds completeness, which §2(a) does not claim;
  - §2(a) cannot be imported from §11.4, since the lengths of filed §2(c) need not be strict or complete.
- **RecordingOnMatchedPairs, SlopeLawsAndMaximisers Part III, TensorCompatibleDegreeExtensions Part II and
  PositivePrimitiveCategoriesOfDiagrams** cite this part and build their own objects on it. They are consumers.

## Consumer census (citations of "AbelianCategoriesWithLength Part IV §…", read in each issue)

- **#46266 (FunctorsOnRankUltraproducts I):**
  - its "Owned elsewhere" paragraph: §1(a), (b), (d), (e), (g)–(k), §2(b), §4(e);
  - Needs lines: §1(a), (b), (g)–(j), §2(a), (b), §4(e);
  - its Conventions: §3(e);
  - scope sentence: "§4(d) leaves completeness to this roadmap";
  - §1, Check (1);
  - declarations take §1(e) as an instance argument.
- **#46329 (FunctorsOnRankUltraproducts II):** §1, §1(a), (b), (e), (f), (h), (i), (j), §2(b), Conventions.
- **#46789 (FunctorsOnRankUltraproducts III):** §1(a), (e), (f), (g)–(j), §2(b), §3(e).
- **#46392 (RecordingOnMatchedPairs I):**
  - §§1, 3, and §1 under "Owned elsewhere";
  - §1(a), (b), (d), (e), (g), (h), (j), §3(e);
  - its Conventions take the total composition and addition "of Part IV (Conventions)".
- **#46393 (RecordingOnMatchedPairs II):** through its Part I only.
- **#46191 (SlopeLawsAndMaximisers III):** §§1(e), 2(a), 4(e). It applies §2(a) "in its case L = ∏ L_i" to
  val_i = |r_i|·len_i.
- **#46373 (TensorCompatibleDegreeExtensions II):** §2(a), five times. One use claims completeness ("a rank lattice
  because U is countably incomplete"), which §2(a) does not state (`target.md` R7).
- **#46074 (PositivePrimitiveCategoriesOfDiagrams):** §4(e), as a comparison.
- **#45716 (CoherentArithmeticCategories V):** its "Part IV" is its own Part IV, not this one.
- **#45607 (TensorAbelianEnvelopes VII):** names "functors on rank ultraproducts" in prose only.

No consumer cites a filed item that this part lacks. The filed numbering is cited throughout, hence C1.

## Supplier contracts (filed citations checked against the supplier texts)

**Part I (#45546; filed text read):**
- (P1): §1(d) with (d)(ii), and §4(c), the charge from components.
- (P2): §2(a), (b), (d) and §3(f), sums.
- (P3): §4(b)(ii) and (v), and §4(e), with "rk X ≤ rk Y if f is mono".
- §1(c) (subobjects, quotients, abelian), §2(g) (exactness), §3(c) (the graph criterion), §3(d) (factorisation), §3(g),
  (h) (the abelian comparison), §4(b)(iv) (short exact pairs), §4(c)(iii) (strict from positive objects) and §4(f) (the
  criteria in a ranked category).

All exist as cited. The total composition and addition that the Conventions take "as in the Lean" are not in Part I's
filed text as definitions. Part I's triage C1 asks its design to define them in §1(d) (`target.md` C3, R3).

**Part II (#45547):** §4(b)(i), its brief's final target 4, "Charges from short exact sequences": exactly one charge with
q(X) = d(X), q(U) = d(sub_X(U)), a length when d ≥ 0. Strictness iff ℓ vanishes only on zero objects is derived here
from Part I §4(c)(iii), as the filing does.

**Part III (#45548; filed text read).** Filed §3(a) recalls Part III item by item, and each matches:
- seeds with (S1)–(S4): Part III §1(b);
- weak pullbacks: §1(c);
- (R1): §1(i), with Λ = ℝ;
- displays, strict displays, exact copies, simulations and the intersection property: §3(b);
- (R2): §3(e), with the universe clause "objects, arrows and lattices in the universe of the additive categories with
  cuts";
- values: §4(b);
- (R3): §4(d);
- the combination: §4(e).

**ContinuousRankLatticesAndFiltrationsPartIII (#7443).**
- Conventions: (V1), (V2), isotone and positive valuations, rel, rd.
- §2.1(b), (c), (d), (h): exactly the four rules that the filed §2(a) route lists as the library's Gap lemmas.
- §2.2(a), (b): rd = rel + rel, and the pseudometric.
- §3.1: rd is a metric iff val is strictly increasing.
- §3.3(a)–(c): the separation quotient is a lattice, q(a) ≤ q(b) iff rel(a, b) = 0, and val descends to a positive
  valuation (`IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`).

So filed §2(a)(1), (2) are §3.3(a)–(c) applied to the limit valuation, as the route says.

**SaturationAndQuantifierElimination §0.4 (main):** Keisler's ℵ₁-saturation theorem, with Łoś's theorem as Mathlib's
`Ultraproduct.sentence_realize`. It is the filing's "nearest section" for transfer, a comparison only.

## Check of the filed mathematics

Each route below was read and checked; every status stands.

- **§1(f).**
  - The induction over the three generating rules gives the finite cover. The converse follows from the sum and ≤ rules,
    with M(0) = 0 for n = 0. The support form is (P1).
  - The induction principle handles families, not classes: the repair family E (zero where Q_i = A_i) lies below the
    zero object for almost all i, and Q_i + E_i = A_i for every i. Repetitions among the X_i are harmless, since the sum
    of subgroups is idempotent. Correct.
- **§1(g).** Each closure clause follows from (P3), the definitions, and images or preimages lying in full cuts. "Has a
  limit along U" implies bounded on a member of U. Correct.
- **§1(h)–(j).**
  - Every step is a rule of §1(b): (12) with (4) and (1) for sources; (3) with (9) for monotonicity; (6) with (9) for
    lifting; (20) with (11), (12) for images; (21) with (8) for kernels.
  - z + z = z gives z = 0 for zero arrows. arr(f) + arr(−f) = arr(0) gives negatives.
  - The inclusions follow from (15)–(18) and the zero-arrow fact.
  - (j) is (7) with (11) and with (i).
- **§1(k).**
  - The chosen monos into X_i with image A_i form a fitting family whose arr is a mono with image cut(A). The lifting of
    (h) gives A_i ≤ M(X_i) for every i.
  - Corollary (ii): Part II §4(b)(i) gives the length. Strictness in both directions uses Part I §4(c)(iii) and
    len M(X) = ℓ(X).
  - G2 (almost all i) is the same argument with zero arrows off a member of U.
- **Checks of §1.**
  - (1): rk ob(k¹) = lim 1/n = 0, so M(ob(k¹)) = 0, and ob(k¹) ≠ ob(k⁰) = 0 by (4), (14). The arrows k¹ → 0 have arr
    mono with ker = 0, and no termwise arrow is mono.
  - (2): ⌊rn⌋/n → r, and n²/n is unbounded.
  - (3): under a principal U every family fits, and strictness identifies cuts of equal length.
- **§2(a).**
  - The limits exist by compactness of [m, m′], and val is monotone and modular on L, an isotone valuation. Then (1),
    (2) are ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c), and (3) is termwise.
  - The second case is a sublattice by the two displayed inequalities.
  - Checks: the two-point chain with 1/n collapses; val_n(1) = n has no limit; ℤ² with x + y has (n, −n) ⊓ (−n, n) of
    value −2n.
- **§2(b)–(d).**
  - 𝒦 is preadditive, with chosen biproducts, since every identity holds termwise for almost all i. z₀ is a zero object,
    since M is faithful and M(0) = 0.
  - (★) is (P3) termwise, passed to limits. Well-definedness of u_* and u^* follows from (★) by upper and lower bounds.
    (S2)–(S4) hold termwise.
  - Rank–nullity passes to limits, and L(z₀) is a point.
- **§3.**
  - (c)(2) uses that distinct classes differ for almost all i, with (P1), and that F is injective on objects.
  - (c)(4) is the §1(f) induction with P = "is presented by some cut"; uniqueness is (c)(1). (c)(5)–(7) are correct; in
    (7) the x_i for x ∈ S are distinct for almost all i, a finite intersection of members of U.
  - (d): (18) and (19) in the non-composable and non-parallel cases agree on both sides by the total conventions of C_i
    and D and injectivity of F on objects.
  - Honest meets is the intersection property for S′ = F⁻¹(S), using that F is an order isomorphism onto the cuts of
    Fx.
- **§4(c).**
  - First statement: (j), then strictness.
  - Second statement: the graph criterion (Part I §3(c)) with (7), (9), (16), (20) and (g), (i), (j). Correct.
- **§4(e), T2.**
  - 𝒦 is abelian: monos of 𝒦 are monos for almost all i (else the kernel inclusions give a nonzero g with u∘g = 0),
    and kernels and cokernels are termwise.
  - 𝒩 is a Serre class: lengths are ≥ 0 and additive on short exact pairs.
  - The functor is exact, and it inverts 𝒩-isomorphisms, by strictness.
  - Faithfulness comes from `map_eq_zero_iff` after reduction to a common denominator by the calculus of fractions.
  - Fullness comes from the graph families.
  - The outline is adequate for T2. The design should write out the common-denominator step, which the filing leaves
    implicit.

**M3 comparison claims** (OAI26RHE; extraction lines are the worker's):
- Definition 5.41: OAI26RHE line 25917, printed p. 507, continuing on p. 508.
  - It covers abelian categories with positive additive ranks, the full subcategory of families bounded on a member of
    U, and the Serre quotient by limiting rank zero.
  - The remarks after it (lines 25921–25938) cover countably incomplete ultrafilters, completeness with the diagonal
    choice, and tensor categories.
- Lemma 5.76: line 27706, p. 543. Rank categories over ℚ, and the text before it says the properties "hold for an
  arbitrary ultrafilter".
- Definition 6.27: line 28297, p. 555. Abelian over a field, length positive on nonzero objects.
- Definition 6.28: line 28306, p. 556.
  - It allows rescaling of length.
  - The text after it cites [Gab, Chapter III] at line 28313, and discusses iterated ultraproducts and tensor products.
- The running heads "508 The Riemann hypothesis …" (line 25926) and "556 …" (line 28305) confirm that printed pages equal
  page positions.
- Every comparison bullet of filed §4(b) matches.

## Check of the filed library locators (OAI26lib, commit 25d68c0)

Extraction line = file line + 4 for these plain-text files. Every filed range lands on the declaration it names:
- **UP/Spec.lean.** `HonestMeets` at 13–17; `Fits`, `FitsArr` and the inductive `FitsCut` at 26–38. The structure `Data`
  at 43–87 has 3 maps and 21 rule fields, 24 in all, as filed. `Model` (with `Ranked` and `HonestMeets`) is at 90–95,
  and the class `UPTheory`, for `ι : Type 1`, at 102–104.
- **UP/FitsCut.lean.** `FitsCut.cover` at 21 and `FitsCut.induction_sup` at 46.
- **UP/Basic.lean.** `Fits.of_le` at 23, `arr_on_iff` at 199, `cut_im` at 232, `ob_rk` at 278 and `arr_len` at 284.
- **UP/Algebra.lean.** `Fits.of_mono` at 23, `arr_zero` at 110, and `im_arr_incl` at 197, through the `toCoker`
  instance at 246.
- **UP/Seed.lean.**
  - `aeSetoid` at 35 and `CutFam` at 266.
  - `exists_length` at 271, `v` at 279, `tendsto_gap` at 294, `piece_le` at 308, `piece_lub` at 320 and `piece_glb` at
    333.
  - `value_strict` at 404, `piece_gc` at 417, `push` at 428, `seed` at 449, `modular` at 478, `nullity` at 485 and
    `top_zero` at 500.
- **UP/Existence.lean.**
  - `Presents` at 30.
  - `spec` at 303, which assigns all 24 fields of `Data`.
  - `honest` at 351.
  - `upTheory : UPTheory` at 370–377, a closed term built from `weakPB_of_rank`, `exists_simulation` and
    `exists_length`.
  - The variables fix `ι : Type 1`.
- **UP/Defs.lean.** `exists_model` at 93 for `{ι : Type*} [Small.{1} ι] [UPTheory]`, the transport of filed §3(e), and
  `UP.model` at 110.
- **HeckeWeil/AR/Gap.lean.** `gap_nonneg` at 20, `gap_triangle` at 61 and `gap_sort` at 69.
- **Cat/Defs.lean.**
  - `Arr.comp` at 131–152 is total: zero when the middle objects differ.
  - The `Add` instance returns f + id∘g∘id, which is f for a non-parallel g.
  - `Reg` and `Coker` are at 195–207.
- **Hub/Spine.lean.** `lowerShort` at 97–109 takes `[UPTheory]` as the first of 26 instance arguments; I counted them.
- **HasOrder.lean.** `HasOrder` and `LowerShort` at 18–25.
- **C03/Limit/Ultra.lean and C03/Limit/Defs.lean.** `[Small.{1} ι] [UPTheory]` variables at 20 and 111, a witness
  structure at 42–57, and the limit statement ending at 155.

No file read has a `sorry`, an `admit` or an axiom. That covers the nine UP and AR files counted, Spine, Ultra and C03
Defs.

## Sources

`packages/AbelianCategoriesWithLengthPartIV/sources.toml`, three keys, `sources check`: 0 problems.
- **OAI26lib.** Fetched through the service and keyed by Cat/UP/Existence.lean (author-page, certified). It is the same
  key as in Parts I–III.
  - Fifteen more files were fetched at the same commit into a scratch manifest, not the roadmap's: UP/Spec, Defs, Basic,
    Algebra, FitsCut, Seed, Service; HeckeWeil/AR/Gap; Hub/Spine; C03/Limit/Ultra, Defs; Cat/Defs; Builder/Seed,
    SeedPullback, DisplayAPI.
  - Builder/Display, HasOrder, Builder/Simulation, Builder/Charge and LocLen/SES were already in the cache.
  - The roadmap's manifest names them all in the locator.
- **OAI26RHE.** M3, the same cached PDF (same sha256) as in Parts I–III; author-page, certified.
- **Stacks02MS.** The Stacks project, Tag 02MS, Lemma 10.6 of the chapter Homological Algebra: the Serre quotient
  (background; Mathlib's `SerreClassLocalization.abelian` carries the tag). Open repository,
  certified.

Gabriel (1962) is named only through M3's citation, as filed, and is not needed. No text is missing, and
`needs-references.toml` was not written.

## Why the verdict

- **Not a duplicate:** nothing owns rank ultraproducts, the presentation, the lattice ultraproduct in this generality, or
  the existence theorem ("Searches").
- **Not a merge:** the nearest board targets are consumers, and the nearest roadmaps share a method or a special case
  only ("Consolidation").
- **A Part II:** every object is Part I's, and the routes apply Parts II and III. The family's convention, applied by the
  briefs of Parts II and III, makes the later parts Part II roadmaps on Part I.
- **Generality:** the filing is already general. No condition is put on U, the lengths need not be strict, and §2(a) is
  stated for any isotone valuations on any sublattice of bounded families. The two remaining special cases are the
  library's single universe (G1) and "for all i" where "for almost all i" suffices (G2).
