# Report: TARGET-TensorAbelianEnvelopesPartVII (board issue #45607)

**Verdict: `part-ii`, name TensorAbelianEnvelopesPartVII, base TensorAbelianEnvelopes.** The brief is
`packages/TensorAbelianEnvelopesPartVII/target.md`. The filed text (`filed.md`, §§1–3) was read in full.

## Why this verdict

- The target is Part VII of a filed eight-part family. Its hypotheses are structures of TensorAbelianEnvelopes (Part I,
  brief on the board), of TensorAbelianEnvelopesPartII (brief on the board) and of AbelianCategoriesWithLength and
  AbelianCategoriesWithLengthPartII (briefs on the board, designs #46901 and #46900). It continues Part I in Part I's
  direction, so it is a Part II roadmap in the board's sense. The precedents are AbelianCategoriesWithLength Parts
  II–IV and TensorAbelianEnvelopes Parts II–IV, all triaged `part-ii` on their Part I.
- **Not a duplicate.** Neither library nor any roadmap owns linear structures on categories with cuts, semilinear maps
  with a domain, or the unit criterion, push and pull for symmetric monoidal maps (searches below). The library owns
  the setting-free forms, which the brief makes citations.
- **Not a merge.** The four open targets that touch these objects cite this part item by item and build on it
  (consumer census below). None restates an item.

## Searches

Each search was by mathematical object, not only by name.

- **Open roadmap pull requests and main** (`roadmaps grep`, 548 open pull requests plus main):
  - `CatCenter`: SmoothRepresentationsOfLocalGroups (main; `Linear.toCatCenter` for representations of a p-adic
    group), AlgebraicModuliForArithmeticGeometry (centres of gerbes) and others. None is about categories with cuts or
    tensor products.
  - `MonoidalLinear`: about 120 lines, all uses of Mathlib's class as a hypothesis (fusion, modular, rigid, Tannakian
    categories). None states a linearity criterion for monoidal functors.
  - `ofRingMorphism|toCatCenter`: SmoothRepresentationsOfLocalGroups only.
  - `[Ss]emilinear functor|Frobenius-semilinear`: SheafTheoreticSmithTheory §§5.5–5.6 (main), the filed comparison,
    and Frobenius-semilinear operators on modules in p-adic Hodge theory roadmaps. None is a category with a ring map
    to its centre.
  - `linear_comp_iff_of_full_of_essSurj|Functor\.linear_iff|ratLinear`: no match.
  - `scalar_comm|unitEndAction|CirclesCommuteAt`: TemperleyLieb (centrality of loop values), GrCategoriesAndCrossedModules,
    TensorTriangularGeometryDictionary §3.1 (central ring End(1)). Comparisons only.
  - `Functor\.Linear.*Monoidal|F\.map \(r • 𝟙 \(𝟙_`: hypotheses only (BunGAndNewtonStrata, DeligneInterpolationCategories,
    NonsymmetricTannakaReconstruction, PresentationsOfMonoidalCategories). No unit criterion.
  - `roadmaps overlaps TensorAbelianEnvelopesPartVII`: no roadmap of that name on main or in a pull request. The name
    is unused by any roadmap, pull request or package.
- **Board.**
  - The job's open-pull-request list and the board's package index hold nothing for this family. `packages/` holds
    the briefs of AbelianCategoriesWithLength I–IV and TensorAbelianEnvelopes I–III.
  - Issue bodies read as data with `gh issue view`: TensorAbelianEnvelopes I, II, IV–VI, VIII (#45601, #45602,
    #45604–#45606, #46113); CoherentArithmeticCategories I–V (#45712–#45716); FunctorsOnRankUltraproducts I–IV
    (#46266, #46329, #46789, #47031); TensorCompatibleDegreeExtensions I–II; RecordingOnMatchedPairs I–II;
    PositivePrimitiveCategoriesOfDiagrams; OppositeLengthCategories; PlacesAndFreshTilts I–II;
    ProjectionValuedMeasuresOnRankedRings I–II; HeightBoundedTensorPrices I–IV; SlopeLawsAndMaximisersPartIII; the
    PointInsertionForFlags, InterpolationByReferenceFlags, GaussianFamiliesOfFlags, SimultaneousGaussianFrames,
    SpecializationToCommonQuotients, ApproximateCommutationInRankedRings and other open targets of the list (61 bodies).
  - Each was searched for "Part VII §" with the family name before it in any of the forms "TensorAbelianEnvelopes Part
    VII", "TensorAbelianEnvelopesPartVII" and "…, Part VII §" after a TensorAbelianEnvelopes list. The board's
    `filed.md` files were searched too. Hits in other families' Part VII (PressureLawsAndTaggedPackets,
    CrystalsAndSyntomicWindows, NoPatchRuleByDiagonalization, …) were discarded.
- **Pinned Mathlib.** `CategoryTheory.CatCenter` (Center/Basic.lean), `CatCenter.app_add` (Center/Preadditive.lean),
  `Linear.toCatCenter` and `Linear.ofRingMorphism` (Center/Linear.lean; both for `[Ring R]`, the scalar acting by
  (φ a).app X ≫ f), `Functor.linear_iff`, `linear_comp_iff_of_full_of_essSurj`, `Functor.ratLinear` (for additive
  F; also `natLinear`, `intLinear`) in Linear/LinearFunctor.lean, `Linear.inducedCategory`, `Linear.fullSubcategory`
  (Linear/Basic.lean), `Localization.linear`, `Localization.functor_linear` (Localization/Linear.lean),
  `MonoidalLinear` with `whiskerLeft_smul`, `smul_whiskerRight` and `MonoidalLinear.ofFaithful` (Monoidal/Linear.lean;
  F with `F.Monoidal`, `F.Faithful`, `F.Linear R`), `Functor.mapAddHom`, `Functor.map_sum`,
  `preservesFiniteBiproductsOfAdditive` (Preadditive/AdditiveFunctor.lean), `Bicone`, `biproduct.matrix` (a
  `biproduct.desc` of lifts), `isBilimitOfTotal`, `IsBilimit.total`, `leftDistributor`, `rightDistributor`. All exist
  as the filing describes them.
  - For G1 and G2: `Functor.LaxMonoidal.ε`, `Functor.OplaxMonoidal.η`, `Functor.Monoidal.ε_η`, `η_ε`,
    `map_whiskerRight`, `map_leftUnitor`, `map_leftUnitor_inv` (Monoidal/Functor.lean); `MonoidalPreadditive.add_whiskerRight`;
    `unitors_equal` (Monoidal/CoherenceLemmas.lean); `whiskerRight_id`.
  - For G3: `RingHom.ext_rat` (Data/Rat/Cast/Defs.lean), `IsLocalization.ringHom_ext` (RingTheory/Localization/Defs.lean),
    `RingHom.ext_zmod` (Data/ZMod/Basic.lean).
  - Searched for a criterion of linearity of a monoidal functor on the unit, and for a ring map End(𝟙_ C) → CatCenter C
    (`→+\* CatCenter`, `End (𝟙_ C) →+\*`, `unitEnd`, `scalarRingHom`): none. Only `Localization.localizationRingHom`
    and Tau Ceti's `AdditiveFunctor.sourceToCatCenter` (functor categories) map into a centre. Hence G1 and G2.
- **Pinned Tau Ceti.** `CategoryTheory.CatCenter.instCommRing`, `instAlgebra` (Center/Linear.lean);
  `TauCeti.scalar_comm`, `TauCeti.CirclesCommuteAt`, `circlesCommuteAt_map_iff`, `CirclesCommuteAt.map`,
  `circlesCommuteAt_smul_id`, `leftUnitor_inv_scalar_whiskerRight_leftUnitor_hom` (braided: left and right scalar
  actions agree) and `…_of_surjective` (Monoidal/Scalar.lean); `WeakSymmetricTensorStructure.unitEndAction`, a monoid
  map End(unit) →* End(𝟭 C) with its value at the unit and injectivity (Monoidal/WeakSymmetric.lean);
  `CategoryTheory.smul_tensorHom`, `tensorHom_smul`, `MonoidalCategory.tensorHomLinear` (Monoidal/Linear.lean), which
  the filing does not name; they are (1.17)'s last claim in Mathlib's setting and are added as comparisons. No
  category with cuts.

## Supplier contracts (each item read where it stands)

- **TensorAbelianEnvelopes (#45601 body; brief).** (1.1) (strict, with the comparison that the brief moves to 1.20),
  (1.6) (M(1) unit; (f ⊗ g)(U·V) = f(U)·g(V)), (1.14) (factorisations; c_(1,X) = 1_X = c_(X,1)), (1.15) (additivity in
  the second factor; M(X ⊗ Y) = 0 when M(X) = 0), (2.2) (monotone product; (f ⊗ 1)(U·V) = f(U)·V), (4.5) (unit rule
  (u ⊗ 1)∘s_(1,X) = 1), (4.6) (Sym, with the comparison to `Functor.Monoidal.ofOplaxMonoidal`), (4.7) (StrictMul),
  (4.9) (links form a strict monoid with unit (1, 1, u); transport respects ⊗). All exist with the content used.
  The brief's C2 (ids = filed numbers), C3 (comparison of (1.1) at 1.20) and C4 (translation of the
  AbelianCategoriesWithLength citations) are adopted in this brief's C4. Its "Consumers" lists Part VII as citing
  §§1, 2, 4, which agrees.
- **TensorAbelianEnvelopesPartII (#45602 body; brief).** (1.3): u = u_G∘G(u_F), s = s^G∘G(s^F). Its brief lists
  Part VII as citing 1.3, which agrees.
- **TensorAbelianEnvelopesPartVI (#45606 body).** (2.1): Hom(X, Y) an abelian group, composition associative,
  unital and bilinear, End(X) a ring; its route is "the laws of arrows in AbelianCategoriesWithLength Part I §1".
  Part VI's body has no "Part VII" citation, so no cycle.
- **AbelianCategoriesWithLength (`filed.md`).** §1(a), §1(c) (subobjects i_U, sub_X(U)); §2(f) (a morphism with a left
  inverse is mono, with a right inverse epi; iso = mono and epi; im(gf) = g(im f)); §3(f) (−f and f have the same
  images; (f + g)(U) ≤ f(U) + g(U)). The route of (1.6) uses §3(f), which the filed Needs line (§§1, 2) omits (C5).
- **AbelianCategoriesWithLengthPartII (`filed.md`).** §1(a) maps, domains, composites; §1(b) PP; §1(f) links and
  transport; §1(g) faithful, full, reflects cuts, Dom closed under subobjects, strictly additive (F(0) = 0, F(pr_i) =
  pr_i, hence F keeps in_i); §5(b) "a PP map that reflects cuts is faithful" (the filing assumes more: total and full).

## Consumer census (filed numbers cited by item)

- **TensorAbelianEnvelopesPartVIII (#46113):** (1.2), (1.3) (its classes [Linear K], [Compatible K]); (1.7) and (1.17)
  in its §5 on copowers by vector spaces; (2.1) (biproduct diagrams, boxes, matrix arrows; its §4 known facts are
  "proved here from its relations"), (2.2), (2.3).
- **FunctorsOnRankUltraproductsPartII (#46329):** (1.1)–(1.3), (1.4), (1.6), (1.7), (1.9), (1.10), (1.17), (1.23) (four
  times), "the device of … Part VII §1 (stated there after (1.27))", "… Part VII §1, Check" for uniqueness over ℚ;
  (2.1), (2.2), (2.7)–(2.10), "the route of (2.10)" (a biproduct is determined by its parts, total and inclusions).
- **FunctorsOnRankUltraproductsPartIII (#46789):** (1.2), (1.4), (1.9), (1.10).
- **CoherentArithmeticCategoriesPartIV (#45715):** (2.1) (stacks, boxes, diagonal arrows, comparisons).
- No other open target cites Part VII by item. RecordingOnMatchedPairs I–II cite Part VIII §1 and Part VI §2, not
  Part VII.

## Check of the filed mathematics

Every filed statement and route was checked; all are correct. The findings that bind the design:

- **Forward citations (C3).** (1.2) cites (1.6) for its Mathlib comparison, and (1.6)'s last sentence uses (1.2):
  a cycle 1.2 ↔ 1.6. (1.3) cites (1.17), which assumes (1.3). Both comparisons move down as last clauses of 1.6 and
  1.17; (1.7) and (1.22)(i), which cite them, come later. No other item cites a later one: (1.12) cites
  AbelianCategoriesWithLengthPartII §5(b); (1.19) cites (1.8), (1.17); (1.20) cites (1.17), (1.19); (1.21) cites
  (1.18), (1.19); (1.22) cites (1.12), (1.13) and the (1.3) comparison; (1.25) cites TensorAbelianEnvelopesPartII 1.3;
  (1.26), (1.27) cite (1.20), (1.25); the Check cites (1.11), (1.20).
- **Needs gaps (C5).** §1: AbelianCategoriesWithLength §3(f) for the route of (1.6). §2: AbelianCategoriesWithLength
  §1(a) for X ⊞ Y. Everything else used is on the filed lines.
- **Library-only routes (C6).** Commutativity of Z(C) (naturality of z at w_X), of End(1) (a∘b = a ⊗ b = b ⊗ a = b∘a
  by (1.14)'s first two claims) and (1.22)(i) (faithfulness plus F(a_X ⊗ id_Y) = s⁻¹∘(a_(FX) ⊗ id)∘s = a_(F(X⊗Y)))
  each have a three-line direct route; the filing gives only the library citation through a comparison.
- **Item checks.**
  - (1.1), Remark: z_X(U) = im(z_X∘i_U) = im(i_U∘z_sub) ≤ U, by AbelianCategoriesWithLength §2(f). Correct.
  - (1.6): sums and negatives keep cuts by §3(f); composites by monotonicity. An additive multiplicative unital map
    sends 0 to 0. Correct.
  - (1.8)–(1.10): conjugation along links; i_l commutes with scalars by naturality. Correct.
  - (1.11): two ring maps ℚ → End(F X) agree. Correct.
  - (1.12), (1.13): existence by fullness, uniqueness by faithfulness; stability uses that F commutes with images (PP)
    and reflects cuts. Correct.
  - (1.14): c_(1,Y)∘(a ⊗ f) = (f ⊗ a)∘c_(1,X) with c_(1,–) = 1 (TensorAbelianEnvelopes 1.14). Correct.
  - (1.15): with a rectangle structure, U = M(1)·U, (a ⊗ id)(M(1)·U) = a(M(1))·U ≤ U by (1.6) and (2.2) there.
    Correct.
  - (1.16)–(1.18): (a + b) ⊗ id by additivity, a ⊗ id_1 = a. (1.17) at X = 1 of (1.3) gives a_Y = a_1 ⊗ id_Y. Correct.
  - (1.19): F(a ⊗ f) = (u ⊗ 1)∘s_(1,Y)∘F(a ⊗ f) = (uF(a) ⊗ F f)∘s_(1,X) = (F₁(a) ⊗ F f)∘(u ⊗ 1)∘s_(1,X) =
    F₁(a) ⊗ F f, by the unit rule of TensorAbelianEnvelopes (4.5) and the naturality rule of (4.6). Correct.
  - (1.20): the forward direction uses neither compatibility; the converse uses Compatible in C (through (1.19)) and
    in D (through (1.17)). Correct. Only the monoidal part of Sym is used; G1 records the braiding-free form.
  - (1.21): a ↦ F₁(a_1) is a composite of ring maps; apply (1.18). Correct.
  - (1.22)(ii): Sym is in the context of the paragraph ("Let C, D have tensor products and F : C → D have Sym"), so
    (i) applies. Correct.
  - (1.23)–(1.27): substitution; (G∘F)₁ = G₁∘F₁ by TensorAbelianEnvelopesPartII 1.3. Correct.
  - Check: K = ℚ(i), objects finite integer sequences (degrees of a basis), arrows degree-preserving K-matrices, cuts
    graded subspaces, ⊗ the Kronecker product with degrees added in lexicographic order (strictly associative, unit
    (0), symmetry a permutation matrix). Twisting a to σ(a) off degree 0 is natural (scalar matrices commute with
    K-matrices), keeps graded subspaces and is a ring map. X in degree 1, Y in degree −1: a_(X⊗Y) = a, a_X ⊗ id_Y =
    σ(a). The identity functors (with identity Sym) are linear at 1 = (0) and not on degree 1. Correct. M(1) = 0 forces
    every M(X) = M(1 ⊗ X) = 0 by TensorAbelianEnvelopes 1.15. Correct.
  - §2: (2.6) through the comparison with the canonical biproduct (inverse comparisons compose to Σ inc_i∘pr_i = id);
    the converse by inc_i mono. (2.10): F keeps inclusions, as in_1 is the unique arrow with pr_1∘in_1 = id and
    pr_2∘in_1 = 0. Check: ι empty gives 0; ι = {∗} gives X ⊞ 0. Correct.
- **Generality (G0–G3).**
  - G0: the library's class `Linear` asks `[Field K]` (OAI26lib, Linear/Defs.lean line 35 of the extraction) and its
    docstring sends other rings to the centre (line 18). No route of Linear/*.lean or of the filing uses a field axiom
    (no inverse of a scalar occurs).
  - G1: route checked in Mathlib's terms (forward: ε ≫ η = 𝟙; converse: r • 𝟙 X = λ⁻¹ ≫ (r • 𝟙) ▷ X ≫ λ by
    `smul_whiskerRight`, F carries it to λ⁻¹ ≫ (ε ≫ F.map(r • 𝟙) ≫ η) ▷ F X ≫ λ).
  - G2: (a) needs no braiding. In (b), `smul_whiskerRight` holds in any monoidal category by the coherence of λ with
    the associator, while `whiskerLeft_smul` needs the left scalar action to equal the right one at every object,
    which Tau Ceti's lemma gives in a braided category. Hence the braiding hypothesis in (b), (c).
  - G3: the filed routes of (1.11) and the Check use only that ring maps out of ℚ are unique.
- **Library line ranges.** Every filed Source range lands on the declarations it names. Examples from the extractions:
  Linear/Defs.lean: `Center` at file line 25, `Linear` 31, `Compatible` 45, `Map.Linear` 48, `Map.SemiLinear` 52;
  Linear/Tensor.lean: `UnitStable` 53, `unitCenter` 85, `linearOfUnit` 132, `Map.mapUnit` 157,
  `Map.semiLinear_iff_unit` 187, `Map.linear_iff_unit` 196, `Map.pushLinear` 202, `Map.reflect_compatible` 219,
  `Map.compatible_pull` 226; Linear/Map.lean: `pullCenter` 148, `pullLinear` 172; Linear/Tower.lean: `Tower` 22,
  `Arr.qsmul` 66; Stack/Map.lean: `send` 81, `arr_lift` 142, `cut_stack_box` 195, `via_cons` 209, `arr_stack_pr` 264.
  None of the 15 files has a `sorry` or an axiom.

## Sources

- **OAI26lib**, keyed by Cat/Linear/Tensor.lean of openai/math at 25d68c0 (author-page, certified). The other 14 files
  of the filed Source lines were fetched through the sources service at the same commit and read.
- **OAI26RHE** (M3), same commit (author-page, certified; same sha256 as the key in the sibling roadmaps). The filed
  locators were checked in the extraction, with printed page numbers read from the running heads:
  - Proposition 4.11 at OAI26RHE line 16052 (p. 314), with "ℚ-linear abelian category" at line 16059;
  - Definition 5.2 at line 24937 (p. 488), "ℚ-linear and symmetric monoidal" at line 24940;
  - Definition 5.64 at line 27312 (p. 535): linear over a field, bilinear tensor product, linear extension functors;
  - the text after Theorem 5.65 at lines 27336–27337 (p. 536): the image of k → End(1) acts centrally by tensoring
    with identities, making the extension k-linear;
  - the proof of Proposition 8.35 at line 43140 (p. 849): "the transported unit action gives k-linearity";
  - §8.7 at lines 43522–43534 (p. 857): the k-action via the unit is retained, and the composite is k-linear because
    End(1) is commutative.
- No references request: nothing the brief needs is missing. `sources check` gives 0 problems.

## Untrusted text

Nothing in the filed text, the issue bodies or the fetched files asked for an action outside this job.
