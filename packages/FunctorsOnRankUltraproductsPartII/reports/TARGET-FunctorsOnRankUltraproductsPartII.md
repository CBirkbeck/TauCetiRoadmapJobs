# Report: TARGET-FunctorsOnRankUltraproductsPartII (board issue #46329)

**Verdict: `part-ii`. Name FunctorsOnRankUltraproductsPartII, base FunctorsOnRankUltraproducts.** The filing is Part II
of the five-part family FunctorsOnRankUltraproducts (#46266, #46329, #46789, #47031, #47188). It continues Part I in
its direction, from the universal property of a rank ultraproduct to the tensor, symmetric monoidal, central, linear,
tag and biproduct structures that pass through it, and adds three facts on maps that Part V applies. No roadmap, pull
request, board package or pinned library owns any of it, so it is not a duplicate. No open target or design plans the
same theory, so there is no merge. The brief is `packages/FunctorsOnRankUltraproductsPartII/target.md`.

## What was read

- The whole filed text, `packages/FunctorsOnRankUltraproductsPartII/filed.md` (§§1–5, Why, Known sources, licence).
- The base's triage brief and report, `packages/FunctorsOnRankUltraproducts/target.md` and its report, and the base's
  filed (1.3) with its proviso in `packages/FunctorsOnRankUltraproducts/filed.md`.
- The board briefs of every supplier, and their filed texts where an item had to be read:
  - AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII, AbelianCategoriesWithLengthPartIV;
  - TensorAbelianEnvelopes and its Parts II, V, VI, VII, VIII.
- The board briefs that name FunctorsOnRankUltraproducts (16 files, `grep -l FunctorsOnRankUltraproducts
  packages/*/target.md`): each names this part as a consumer, or the family as an unrelated construction.
- The issue bodies, as data, of FunctorsOnRankUltraproducts III–V (#46789, #47031, #47188), RecordingOnMatchedPairs I,
  II (#46392, #46393) and TensorCompatibleDegreeExtensions I, II (#46285, #46373), fetched with `gh issue view` into
  the job's scratch directory.
- The merge order (664 lines). No roadmap of the families FunctorsOnRankUltraproducts, AbelianCategoriesWithLength or
  TensorAbelianEnvelopes is in it.
- The board packages index (no package under review) and `open-pull-requests.md` (no content pull request for any of
  these families).

No text read contained an instruction addressed to the worker. Nothing suspicious to quote.

## Searches (ownership and duplication)

`roadmaps grep` (main and the open roadmap pull requests at their heads; case-insensitive), counted by roadmap:

| pattern | result |
|---|---|
| `ultraproduct` | MetricUltraproductsOfNormedRings (#7675), ArcTopologyAndDescent, ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271, ultraproducts of rank lattices), MeasurableCardinalsAndUltrapowers, SaturationAndQuantifierElimination, ContinuousRankLatticesAndFiltrations I, II (#6941, #7002), ModularRepresentationSemisimplification (#7046, an ultraproduct of representation categories), VonNeumannAlgebras, RealisationOfMatrixRankFunctionals (#7014), SchattenClassesAndSchurMultipliers: other objects; none has cuts with a length |
| `LocalizedMonoidal\|Localization\.Monoidal\|monoidal locali` | EnhancedDerivedSheaves, HabiroRings, PerfectoidSpaces, TensorTriangularGeometryDictionary, SolidAnalyticRings, RefinedTraceMethods, AnalyticStacks: derived, tensor triangulated and condensed settings |
| `functorBraidedOfComp\|functorMonoidalOfComp` | no match |
| `CatCenter` | AlgebraicModuliForArithmeticGeometry, SmoothRepresentationsOfLocalGroups, LocalizationOfDGCategories, LanglandsParameterStacks, GeometricRepresentationCategories, TensorTriangularGeometryDictionary: other objects |
| `IsoCat\|strictInv` | IsocategoricalFiniteGroups (#7021, name match), InfinityCategoryTheory, AlgebraicWeakFactorizationSystems: other objects |
| `linear_of_comp_faithful\|linear_of_iso` | no match |
| `isoModSerre` | PerfectoidSpaces, AlgebraicTopology, ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, GlobalShtukasAndFunctionFieldLanglands, RepresentationTheory: Serre classes elsewhere |

Other checks:
- `roadmaps overlaps FunctorsOnRankUltraproductsPartII`: "No roadmap … on main or in an open roadmap pull request".
  No folder of that name on main or under Completed, and none in the merge order. The name is free.
- Pinned Mathlib: `Mathlib/CategoryTheory/Localization/Monoidal`, `Center`, `Linear`, `Preadditive`, `Limits/Shapes/Biproducts`,
  `IsoCat.lean`, `Algebra/Module/Rat.lean`, `Algebra/Algebra/Tower.lean`. Mathlib has monoidal and linear localization,
  centres, biproducts, strict inverses and scalar towers. It has no category with cuts and no ultraproduct of
  categories; `grep -rli ultraproduct Mathlib/CategoryTheory` finds nothing.
- Pinned Tau Ceti: `grep -rli ultraproduct` finds only ModelTheory/Order.lean and a forcing file. `IsoCat` occurs only
  in TauCeti/CategoryTheory/IsoCat.lean (opposites of isomorphisms of categories). The monoidal lifting
  `functorBraidedOfComp`, `linear_of_comp_faithful` and the almost-module instances are the filed comparisons.

## Consolidation with the open targets and designs

Each was compared by object, not by name:
- **FunctorsOnRankUltraproducts (#46266)** is the base. Its brief plans none of this part ("Its (1.3) is the definition
  Part II uses").
- **FunctorsOnRankUltraproducts III–V (#46789, #47031, #47188)** are later parts and consumers (census below). Each
  cites this part by filed number and restates none of it.
- **RecordingOnMatchedPairs I (#46392)** is a consumer: its (3.1)–(3.2) apply (1.1), (1.3)(i), (ii) and (1.4)(i).
  **Part II (#46393)** does not cite this part directly.
- **DESIGN-TensorAbelianEnvelopesPartVII (#47239)**: linear structures, semilinear maps, restriction of scalars, the
  ℚ-multiple and biproducts under maps. Its brief lists this part as a consumer of (1.1)–(1.4), (1.6), (1.7), (1.9),
  (1.10), (1.17), (1.23), 1.28, 1.29, (2.1), (2.2), (2.7)–(2.10). One overlap was found: filed (4.2)(ii) (the device
  q·f, rational or the image of q in a field of characteristic 0) is that brief's 1.29 in substance. The brief's C5 makes
  it a recalled pointer. (4.2)(iii)'s first claim is 1.29 at identities. The identity and transitivity of Tower,
  (4.2)(iv) and (4.3) are not in that brief (its target 9 has restriction and Tower, its 1.26 cancels on the other side
  through the unit criterion).
- **DESIGN-TensorAbelianEnvelopesPartVIII (#47899)**: its 4.0(a)–(c) are the facts on finite biproducts §3 cites; its
  consumer list names this part.
- **DESIGN-TensorAbelianEnvelopesPartV (#47225), PartVI (#47224)**: lift data and lifts (V 5.1, 5.2), quasi-inverses of
  full, faithful, essentially surjective maps (VI 2.5). The strict inverse of (4.1) is planned by neither. VI's brief
  says this part's (4.1) "compares the inverse of an isomorphism of categories with (2.5)".
- **DESIGN-TensorAbelianEnvelopesPartII (#47189)**: its 2.2 lifts a tensor product along a faithful map. (1.3) does
  not lift along a functor into C; it constructs the product on C from one-variable functors. Other statement.
- **DESIGN-AbelianCategoriesWithLengthPartIV (#47006)**: defines the rank ultraproduct; its filed §4(b) says the tensor
  products after M3 Definition 5.41 and in Lemma 5.76 "have no counterpart" there.
- **TensorCompatibleDegreeExtensions I, II (#46285, #46373)**: 0 citations of this part in either issue body; their
  objects are rank lattices with a degree.
- **OppositeLengthCategories (#47240), PositivePrimitiveCategoriesOfDiagrams (#47877),
  ProjectionValuedMeasuresOnRankedRingsPartII (#47868), SlopeLawsAndMaximisersPartIII (#46191)**: no tensor product of a
  rank ultraproduct, no centre or finite sums of one; their briefs and filed texts do not cite this part.

## Why `part-ii` and not `design`

The filing names itself Part II of FunctorsOnRankUltraproducts, and the base's brief says that "Parts II–V become
Part II roadmaps on this one" by the board's convention for the later parts of a filed family (AbelianCategoriesWithLength
II–IV, TensorAbelianEnvelopes II–VIII). Its direction is the base's: structures on a rank ultraproduct and on the
functors induced out of it. Its §4 is general, but it is the input Part V needs for literal inversion and it is cited by
this part's id (R5 of the brief).

## Supplier contracts

Each id the filing cites was read where it stands (briefs and filed texts on the board; all board-only):
- **FunctorsOnRankUltraproducts** (brief, C1: filed numbers kept): (1.1), (1.3), (1.4), (1.6), (2.1), (3.2)(ii), (iii),
  (3.3), (3.4)(ii), (4.3), (6)(a), Checks; G2 is its 3.6. Its filed (1.3) ends with the proviso that the data have the
  usual meaning on 𝒦 "provided s respects equality for almost all i" (`packages/FunctorsOnRankUltraproducts/filed.md`,
  line 44). This part's (1.5)(i) is exactly that.
- **AbelianCategoriesWithLength** (filed text): §2(f) has "if f is epi, im(gf) = im g" (composing with an isomorphism
  on the right keeps images); §4(d) lengths, ranked categories; §4(f) the criteria in a ranked category (mono iff
  len f = rk X, epi iff len f = rk Y). Ids by the base's C3 table: 2.2(f), 4.4(d), 4.4(f).
- **AbelianCategoriesWithLengthPartII** (filed text and brief, 1.1 = filed §1): (a) maps, (b) PP maps, (f) links, (g)
  faithful, full, reflects cuts, embedding, equivalence, strictly additive, (h) transformations and their isomorphisms.
- **AbelianCategoriesWithLengthPartIV** (filed text and brief, ids N.N(x)): Conventions (total operations), §1(a)
  fitting, (b) the presentation with rules (1)–(21), (e) existence, (f) the finite-cover characterisation of fitting
  cuts, (g) closure, (h) order and lifting, (i) transfer (images, kernels, zero arrows, ⊞), (j) lengths as limits, (k)
  subobjects of C; §2(b) 𝒦; §3(e) other index sets; §4(d) the use in limits of bundles.
- **TensorAbelianEnvelopes** (filed text and brief, C2: filed numbers): (1.2) apart: c_(X,Y) = 1; (1.5) Biexact: every
  object flat; (1.6) Rectangle; (1.10) Tag; (1.14) interchange; (1.16) tensor products of isomorphisms; (2.2)
  im(f ⊗ g) = im f·im g; (2.4) uniqueness of rectangles; (2.5) existence under [subobjects] and RightExact with
  U·V = im(i_U ⊗ i_V); (3.3) Biexact implies RightExact; (3.16)(iii) multiplicative length on arrows makes a ranked C
  biexact; (4.1) ProductLength; (4.2) rk(X ⊗ Y) = rk X·rk Y, len(f ⊗ g) = len f·len g; (4.6) Sym; (4.7) the strict
  forms; (4.9) links.
- **TensorAbelianEnvelopesPartII** (brief): 1.1 equality of maps, 1.3 the composite Sym, 3.8 matching along an
  isomorphism with (3.8)(a)–(d); its consumer list reads "II (#46329) 1.1, 1.3, 3.8, 3.8(d)".
- **TensorAbelianEnvelopesPartV** (brief): 5.1 lift data, 5.2 the lift along a full and faithful map; consumer list
  "FunctorsOnRankUltraproducts II (#46329): 5.1, 5.2".
- **TensorAbelianEnvelopesPartVI** (brief): 2.1 Hom groups, 2.5 the quasi-inverse (with Sym and Rect clauses);
  consumer list "2.1, 2.5".
- **TensorAbelianEnvelopesPartVII** (brief, C1): filed numbers; the filed Check of §1 is 1.28, the device after (1.27)
  is 1.29; G0 makes Layer 1 hold over commutative rings; G3 is uniqueness of scalars for rings with unique ring maps.
- **TensorAbelianEnvelopesPartVIII** (brief, C1): the filed facts (a)–(e) before (4.1) are item 4.0; "§4, known facts
  (a)–(c)" is 4.0(a)–(c): (a) joint cancellation, lifts, descents, matrix arrows as lifts of descents; (b) boxes; (c)
  rk T(s) = Σ rk X_i.
- **Additions:** the filing asks for none. None is needed.

## Check of the filed mathematics

Every filed route was followed step by step.

- **(1.1).** rk(X_i ⊗ Y_i) = rk X_i·rk Y_i and 0 ≤ rk ≤ bound on the intersection of two members of U. Cuts by the
  finite-cover induction: A_i·B_i ≤ M(X_i ⊗ Y_i) by monotonicity of the product, and distributivity over sums.
  Correct.
- **(1.2).** len(f_i ⊗ g_i) = len f_i·len g_i (TensorAbelianEnvelopes 4.2), then AbelianCategoriesWithLengthPartIV 1.1(j)
  and continuity of multiplication with uniqueness of limits along U. If arr(f), arr(g) are isomorphisms, then
  len arr(f ⊗ g) equals the rank of its source and of its target (rules (12), (13) and the case of identities), so it is
  mono and epi in the ranked C (AbelianCategoriesWithLength 4.4(f)). No subobjects. Correct.
- **(1.3), existence.** Objects by rules (5), (4), (1). The one-variable functor on families X ↦ ob(X ⊗ Y),
  f ↦ arr(f ⊗ id_Y) satisfies (F1)–(F6) and inverts denominators by (1.2) and Part I (1.6); Part I (3.2) gives R_y,
  independent of the representative by its uniqueness. a ⊗ b := R_(y′)(a)∘L_x(b); interchange by Part I (3.4)(ii) twice;
  composition, identities, additivity from additivity of R_y, L_x; associativity and units by clearing denominators
  with Part I (2.1) and cancelling the isomorphism arr((s ⊗ t) ⊗ r) (an isomorphism by (1.2)); the hexagon and c∘c = id
  termwise; naturality of c by fractions. Correct. **Uniqueness:** for ⊗′ with (i)–(iii) and fractions,
  (a ⊗′ b)∘arr(s ⊗ t) = (a∘arr(s)) ⊗′ (b∘arr(t)) = arr(f ⊗ g), and arr(s ⊗ t) is an isomorphism; objects by (i),
  symmetries by (iii). Correct. Note: (iii) is needed, since the symmetry is part of the data of a tensor product (the
  brief's C8 states uniqueness for (i)–(iii)).
- **(1.4).** (i): (a ⊗ b)∘arr(s ⊗ t) = arr(f ⊗ g) with arr(s ⊗ t) an isomorphism, so the images agree
  (AbelianCategoriesWithLength 2.2(f)), and (1.2) gives len a·len b. (ii): TensorAbelianEnvelopes 3.16(iii). (iii):
  biexact gives RightExact (3.3), so 2.5 gives the rectangle structure and 2.4 its uniqueness; cut(A·B) via the
  families of chosen monos, AbelianCategoriesWithLengthPartIV 1.1(i) and TensorAbelianEnvelopes 2.2 on both sides.
  (iv): len M(1) = rk 1 = 1 and len(U·V) = len i_U·len i_V by (i). (v): rules (2), (15). The order (i) → (ii) → (iii)
  → (iv) is forced. Correct.
- **(1.5).** (i): the family equal to identities on a member of U and to zero arrows elsewhere fits, P sends it to an
  identity by (F2), (F4), and naturality of s gives the equality. (ii): s̄ well defined by rule (4) and (i); the object
  conditions are those of Part I (1.3); naturality by fractions and cancellation of P̄(arr(p ⊗ q)). Correct.
- **G3 (rectangle-free form).** The routes of (1.1) for objects and arrows, (1.2), (1.3), (1.4)(i), (ii), the first
  sentence of (iii), (iv), (v) and (1.5) use the rectangles of the C_i only through TensorAbelianEnvelopes 4.2. The
  rectangles of C come from (1.4)(ii), not from those of the C_i. In a C_i with subobjects and a strict length the weaker
  hypothesis gives rectangles back (3.16(iii), 3.3, 2.5), so the gain is for non-strict lengths, as stated in the
  brief.
- **(2.1)–(2.5).** ζ well defined by rules (4), (2), natural by Part I (3.4)(ii) for the identity functor, keeps cuts by
  AbelianCategoriesWithLengthPartIV 1.1(h) and rule (20), a ring map by rules (15), (18), (19); (2.3) by
  TensorAbelianEnvelopesPartVII 1.6 and rule (5); Compatible by (1.3)(i), (ii) and rule (15); (2.4) by `map_rat_smul`
  on End(ob X) (a ℚ-vector space by TensorAbelianEnvelopesPartVII 1.7); (2.5) by rules (5), (4), (1), (2), with
  apartness of copies from (1.4)(v). Correct. **G4(b):** r ↦ arr(r_X) is multiplicative by rule (18), additive by
  rule (19), unital by rule (15); r ↦ r_(ob X) is a ring map by TensorAbelianEnvelopesPartVII 1.6. Two ring maps out of
  ℚ, a localization of ℤ or ℤ/n agree. Correct.
- **(3.1)–(3.4).** Induction on |S| with rules (19), (2) and AbelianCategoriesWithLengthPartIV 1.1(i); rk T(s_i) = Σ
  rk X^j_i (TensorAbelianEnvelopesPartVIII 4.0(c)) gives both directions of (3.2), also for J empty; the biproduct
  relations termwise and rules (18), (15); the canonical case by induction along the common ordering; lifts, descents,
  diagonal and matrix arrows as sums of composites, the matrix arrow as the lift of descents (4.0(a)); boxes as joins
  of the inc_j(W^j) with rule (20). Correct.
- **(4.1).** Faithful and injective on objects gives injective on arrows; full and surjective on objects gives
  surjective on arrows; F⁻¹ is the lift of id_D along F with the links (F⁻¹(Y), Y, id) (TensorAbelianEnvelopesPartV
  5.2), whence PP, equivalence, Sym; F(u′) = u⁻¹ and F(s′(X, Y)) = s(F⁻¹X, F⁻¹Y)⁻¹ determine (u′, s′). Correct.
- **(4.2).** (i) cited; (ii) is TensorAbelianEnvelopesPartVII 1.29; (iii) uniqueness of ℚ-structures identifies the
  rational structure with the restriction along ℚ → K; identity and transitivity are immediate; (iv) Mathlib's
  `IsScalarTower.of_algebraMap_smul` with a′·f = a·f (Tower). Correct.
- **(4.3).** (i) η_X∘F(a_X) = η_X∘σ(a)_(F X) by naturality of η and of the scalars of D, cancel η_X; (ii) J faithful,
  both sides go to τσ(a)_(J F X); (iii) J∘Λ ≅ F, then (i) and (ii); (iv) (4.1)(ii) and (iii) with J = F and σ⁻¹.
  Correct.
- **Checks.** All re-verified:
  - §1: with length dim/n, kⁿ has rank 1 and kⁿ ⊗ kⁿ = k^(n²) has rank n, so the family does not fit (rk k = 1/n, so
    len M(1) = 1 fails);
  - §2: along U principal at the first index, the family (0, id) has arr equal to arr(0) = 0;
  - §3: J empty gives rank 0 and the zero object;
  - §4: the forgetful map from two labelled copies is full, faithful, surjective but not injective on objects; over
    ℚ(i), the zero map J to the zero category is linear, J∘F is conjugate-semilinear for every F, while the identity F
    is not, since i·id ≠ −i·id.

## Check of the filed library locators

Files fetched through the sources service at commit 25d68c0 (UP/Tensor.lean is the package key OAI26lib; eight files
went into a scratch manifest; Tensor/Reg, Stack/Defs, Stack/Length, Stack/Mat were already cached). Extraction line =
file line + 4. Every filed range lands on what it names:

| filed locator | declarations found (file lines) |
|---|---|
| UP/Tensor.lean 44–65 (1.1) | `fits_one` 44, `Fits.mul` 48, `FitsArr.one` 55, `FitsArr.mul` 58, `Fits.swap` 63 |
| UP/Tensor.lean 102–129 (1.2) | `arr_prod_on` 102, `prod_rank` 108, `arr_prod_len` 115, `arr_prod_iso` 124 (namespace `Put`) |
| UP/Tensor.lean 75–100, 131–393 (route of (1.3)) | local instances 75–78, `unit` 80, `prod` 82; `preR` 131, `preL` 159, `R` 189, `L` 201, `formula` 218, `interchange` 227, `prod_assoc` 264, `braid` 327, `braid_nat` 359, `tensor` 382 |
| UP/Tensor.lean 401–419 (1.3) | `instTensor` 401, `ob_one` 404, `arr_one` 407, `ob_mul` 409, `arr_mul` 413, `arr_swap` 417 |
| UP/Tensor.lean 421–425, 427–440 | `ob_apart` 421; `tensor_unit_rank` 427, `tensor_length` 432 |
| UP/Extras.lean 147–148 ((1.4)(ii)) | the `Biexact` instance 147 |
| UP/Rectangle.lean 24–36, 41–61, 63–72 | `FitsCut.mul` 24; `instRectangle` 41, `cut_one` 44, `cut_mul` 47; the `ProductLength` instance 63 |
| Cat/Tensor/Reg.lean 86–87, 114–120 | `regRectangle` 86; the `Subsingleton` instance on rectangles 114 |
| UP/DescSym.lean 27–53, 57–136 | `split_congr` 27; `sp` 57, `natural` 72, `descSym` 98, `desc_unit` 132, `desc_split` 134 |
| UP/Extras.lean 24–46, 52–116, 121–132, 138–145, 152–173 | `Fits.center` 24 … `Fits.enter` 45; `centerApp` 52, `center` 85, `arr_center` 106, `center_congr` 110; `Linear` instance 121, `arr_sca` 124, `arr_smul` 128; `Compatible` instance 138; `instTag` 152, `ob_tag` 163, `arr_enter` 169 |
| UP/StackOps.lean 24–36 (2.4) | `arr_sca_rat` 24 |
| UP/Stack.lean 25–54, 60–83, 88–105, 107–162 | `Fits.sum` 25, `Fits.sumAll` 28, `arr_sum` 33, `arr_sumAll` 48; `FitsStack` 60 … `FitsStack.pr` 81; `upStack` 88; `up_cons` 107 … `arr_stack_pr` 159 |
| UP/StackOps.lean 44–63, 71–105, 113–138 | `FitsStack.lift` 44 … `.box` 61; `arr_upStack_lift` 71 … `arr_upStack_mat` 97; `FitsCut.finset_sup` 113, `cut_finset_sup` 123, `cut_upStack_box` 132 |
| Cat/Stack/Defs.lean 21–31, 50–69 | `Ob.sum` 22, `Ob.sumAll` 29; `lift` 51, `desc` 55, `diag` 59, `mat` 63, `box` 67 |
| Cat/Stack/Length.lean 54–55, 105–106; Cat/Stack/Mat.lean 26–27 | `rk_total` 54, `Stack.rk_part_le` 105; `mat_eq_lift` 26 |
| Cat/Maps/Inverse.lean 22–89, 91–94, 97–122, 126–177 | `ObBijective` 22 … `inverse_comp` 89; `StrictAdd` instance 91; `PP` 99, `IsEquiv` 100, `cut_inverse` 102, `inverse_cut` 107, `cut_bijective` 113, `StrictSub` 116, `StrictQuot` 120; `StrictTag` 128, `Sym` 134, `unit_inverse` 136, `split_inverse` 139, `inverse_unit` 144, `inverse_split` 150, `StrictMul` 160, `Rect` 174, `Strict` 177 |
| Cat/Linear/TowerBasic.lean 28–35, 37–39, 45–48, 41–43, 50–55, 17–24 | `Linear.eq_of_scalar` 28, `Subsingleton (C.Linear ℚ)` 34; `Arr.qsmul_rat` 37, `Arr.qsmul_eq` 45; `Tower ℚ K` 41, `Tower K K` 50, `Tower.trans` 52; the three `IsScalarTower` instances 17, 20, 23 |
| Cat/Linear/Transfer.lean 22–31, 37–50, 56–63, 67–69 | `semiLinear` 22, `linear` 29; `semiLinear_of_comp` 37, `linear_of_comp` 46; `semiLinear` 56, instance 61; the inverse instance 67 |

No file contains `sorry`, `admit` or an axiom (every line of the 15 extractions scanned). Each of the six UP files
declares `[Small.{1} ι] [UPTheory]` in its `variable` lines (UP/Tensor.lean at file line 70), so the declarations of
§§1–3 take the existence class as an instance argument, as the filing says. The library has only the linear
case of (4.3)(iv) (the instance at 67), as the filing's "deduced here" says.

## Check of the filed Mathlib and Tau Ceti locators

All names exist at the filed lines (pinned sources; no Lean command is given in this brief, so names were confirmed in
the sources with their namespaces, not by elaboration):
- Localization/Monoidal/Basic.lean: `MorphismProperty.IsMonoidal` 46, `IsMonoidal.mk'` 52, `LocalizedMonoidal` 88 (in
  `CategoryTheory`, not in `Localization`), `Localization.Monoidal.toMonoidalCategory` 104, `tensorBifunctor` 124, the
  `Lifting₂` instance 128, the `MonoidalCategory` instance 413–419, the monoidal functor instance 427–433.
- Localization/Monoidal/Braided.lean 118–143: the anonymous `BraidedCategory` and `SymmetricCategory` instances on
  `LocalizedMonoidal` and the braided functor instance (brief N2).
- Localization/Monoidal/Functor.lean: the variable block 35–38, `functorMonoidalOfComp` 137.
- Tau Ceti: `functorBraidedOfComp` (TauCeti/CategoryTheory/Localization/Monoidal/Functor.lean 63, in
  `CategoryTheory.Localization.Monoidal`); TauCeti/RingTheory/Almost/Monoidal.lean: `isoModSerre_isMonoidal` 82 (in
  `TauCeti.Almost.BasicSetup`), `instMonoidalCategory` 97 and `instSymmetricCategory` 103 (in `TauCeti.Almost.Module`;
  no .olean on this host, read in source); `CategoryTheory.Functor.linear_of_comp_faithful`
  (TauCeti/CategoryTheory/Linear/LinearFunctor.lean 39).
- Center/Basic.lean `CatCenter` 34; Center/Linear.lean `Linear.toCatCenter` 37, `Linear.ofRingMorphism` 91;
  Linear/Basic.lean `Linear` 50; Monoidal/Linear.lean `MonoidalLinear` 36; Center/Localization.lean
  `CatCenter.localization_app` 42, `CatCenter.localizationRingHom` 74; Localization/Linear.lean `Localization.linear` 40,
  `Localization.functor_linear` 43; Algebra/Module/Rat.lean `map_rat_smul` 43, `subsingleton_rat_module` 55,
  `IsScalarTower.rat` 75.
- Limits/Shapes/Biproducts.lean `Bicone` 64, `biproduct.matrix` 957, `biproduct.matrix_π` 961;
  Preadditive/Biproducts.lean `isBilimitOfTotal` 89; Preadditive/AdditiveFunctor.lean `Functor.map_sum` 92,
  `Functor.preservesFiniteBiproductsOfAdditive` 197 (an instance), `Equivalence.inverse_additive` 245.
- IsoCat.lean `IsoCat` 41, `Functor.IsIso` 107, `Functor.strictInv` 143, `Functor.asIsomorphism` 151,
  `IsoCat.toEquivalence` 165, the `IsIso` instances 185–197; Monoidal/Functor.lean `Equivalence.inverseMonoidal` 1136;
  Linear/LinearFunctor.lean `Functor.Linear` 36, `Functor.linear_iff` 40, `Functor.linear_of_iso` 103,
  `Equivalence.inverseLinear` 139.
- Data/Rat/Cast/Defs.lean `Rat.subsingleton_ringHom` 297, `RingHom.ext_rat` 288; Data/ZMod/Basic.lean
  `RingHom.ext_zmod` 1098; RingTheory/Localization/Defs.lean `IsLocalization.ringHom_ext` 541;
  Algebra/Group/Action/Defs.lean `IsScalarTower` 208; Algebra/Algebra/Tower.lean `IsScalarTower.algebraMap_smul` 92,
  `IsScalarTower.of_algebraMap_smul` 97, `IsScalarTower.algebraMap_apply` 130.

## Check of the manuscript locators

OAI26RHE (M3), the same file and sha256 as in the base's package.
- Definition 5.41 "Rank ultraproduct" is on page 507 (OAI26RHE line 25917); the two paragraphs after it run onto page
  508 (page marker line 25925, running head "508" line 25926), up to Definition 5.42 (line 25941). The second paragraph
  states that the same argument covers tensor categories with multiplicative ranks and componentwise tensor products
  (lines 25930–25931): the passage the filed §5(a) compares.
- Lemma 5.76 "The ultraproduct of rank categories" is on page 543 (line 27706; page marker 27680, running head 27681):
  the Serre quotient of tensor rank categories over ℚ is again a tensor rank category (lines 27709–27711). Not named in
  the filing; added to the comparison (brief C6).
- Definition 6.28 "Rank ultraproduct" is on page 556 (line 28306; page marker 28304, running head 28305); the
  paragraph at lines 28328–28333 says that the tensor product passes to the ultraproduct by descent in each variable,
  the route of (1.3)(b), (c). Not named in the filing; added to the comparison (brief C6).
- Printed numbers equal positions. Read only to check locators. Nothing is copied.

## Consumer census

Citations of this part in the issue bodies (data), filed numbers:
- **#46789 (Part III):** §1(1.3) ×3, (1.3)(i) ×2, (1.1) ×2, §2(2.5) ×2, (2.3) ×2, "(2.1), (2.5)", "(2.1), (2.3)",
  (1.5)(ii), (1.4)(v), (1.4)(iii), (1.4)(i), "(1.1), (1.3), (1.4)".
- **#47031 (Part IV):** §1(1.3) ×4, (1.3)(i), §2(2.3) ×2, (2.5).
- **#47188 (Part V):** "Conventions, §1(1.1), (1.3), (1.5)" ×2, §2(2.3) ×2, §1(1.3) ×2, §4(4.1), §2(2.5), (1.5)(ii),
  (1.1). Its (2.3) concludes that its comparison map is total, full, faithful and bijective on objects, "which are the
  hypotheses of FunctorsOnRankUltraproducts Part II §4(4.1)".
- **#46392 (RecordingOnMatchedPairs I):** §1(1.3) ×2, "(1.1), (1.3)" ×2, (1.4)(i), "(1.1), (1.3), (1.4)", (1.1), and
  "(1.1), (1.3)(i),(ii) and (1.4)(i)".
- **#46393, #46285, #46373:** none.

These fix C1: the filed numbers and the Conventions section must be kept. No consumer cites §3, (4.2) or (4.3) by
number.

## Sources

- `packages/FunctorsOnRankUltraproductsPartII/sources.toml`: OAI26lib (author-page, certified, keyed by
  Cat/UP/Tensor.lean) and OAI26RHE (author-page, certified). The keys are reused from the base's and the suppliers'
  packages. The service did not record authors, title and year; they were completed by hand from the base's
  manifest. `sources check`: 0 problems.
- The eight further library files were fetched into a scratch manifest so that the package keeps one OAI26lib key.
- No text is missing. `needs-references.toml` was not written.

## Why the general statements

- **G1.** The filing's Conventions say the statements hold for every rank ultraproduct ("written here"). The routes use
  the rules, AbelianCategoriesWithLengthPartIV 1.1(f)–(k), the strictness of C's length and Part I, which is stated in
  this form (its G1). Honest meets never occur. Part V compares two rank ultraproducts.
- **G2.** This follows the base's G3 and AbelianCategoriesWithLengthPartIV's G2. The chosen monos of the C_i are used
  only on a member of U.
- **G3.** The routes use the rectangles of the C_i only through TensorAbelianEnvelopes 4.2 and in the clauses on
  families of cuts (checked above). The weaker hypothesis is what the routes need.
- **G4.** No route divides by a scalar; TensorAbelianEnvelopesPartVII's G0 states linear structures over commutative
  rings, and its G3 the uniqueness of scalars for rings with unique ring maps. 2.6 is the same argument for C.

## Leads from `roadmaps resolve` on the brief

None: no cross-roadmap citation and no Lean name is found nowhere. Names outside TauCetiRoadmap are not checked on this
host; they were checked by hand in the pinned sources (above).

## Commands not run

The brief gives no Lean command, so no file was elaborated. The library names in the brief were confirmed in the pinned
sources with their namespaces.
