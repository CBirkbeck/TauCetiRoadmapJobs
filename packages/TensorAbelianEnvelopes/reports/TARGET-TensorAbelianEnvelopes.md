# Triage report: TARGET-TensorAbelianEnvelopes (board issue #45601)

**Verdict: `design`, name TensorAbelianEnvelopes, no base.**
- This is Part I of an eight-part family. Parts II–VIII are the available targets #45602–#45607 and #46113, which become
  Part II–VIII roadmaps on this base.
- No roadmap, pull request, board package or library owns the objects.
- About twenty-five open board targets cite this Part I by its filed item numbers, and none restates it. So there is
  nothing to merge into.

The brief is `packages/TensorAbelianEnvelopes/target.md`. It binds the design to C1–C10 and adds the general statements
G1–G3.

## Consolidation with the board (step 0)

I compared the target with every open target and design listed in the job, by mathematical object. Truncated board
statements were completed from the issue bodies, saved as data in the job's scratch `issues/`: #45546–#45549,
#45602–#45607, #45683, #45712–#45716, #45870, #45871, #46053, #46074, #46113, #46191, #46266, #46285, #46329, #46373,
#46392, #46393, #46789, #47031.

- **The family.** Parts II–VIII cite "Part I §n(n.m)" for every use of the tensor product, rectangles, the classes, product
  lengths and symmetric monoidal maps. Part I is their base. A merge would fold eight filed parts into one, against the
  board's convention for families.
- **AbelianCategoriesWithLength I–IV** (#45546–#45549; triage briefs on the board, `design` and `part-ii`). This is the
  supplier family. Its briefs list this roadmap as a consumer:
  - `packages/AbelianCategoriesWithLength/target.md`, Consumers;
  - `packages/AbelianCategoriesWithLengthPartII/target.md`, "Boundary with the consumers": "Tensor products, symmetric
    monoidal maps, their composites and links, and the symmetric extension theorem are TensorAbelianEnvelopes'".

  This target uses AbelianCategoriesWithLength §§1–4 and AbelianCategoriesWithLengthPartII §1 and restates none of them.
  It is not a Part II of that family: that family has its own four filed parts, and this one continues a different
  direction (tensor structure).
- **Consumers.** I counted the citations of Part I items in each issue body with a script over the saved issues. The
  script matched "TensorAbelianEnvelopes (Part I) §n(n.m)" and, inside the family, "Part I §n(n.m)". Citing targets and
  ids:
  - TensorAbelianEnvelopes II–VIII (all seven).
  - CoherentArithmeticCategories I–V (#45712–#45716).
  - OppositeLengthCategories (#45683).
  - PlacesAndFreshTilts I, II (#45870, #45871).
  - ProjectionValuedMeasuresOnRankedRingsPartII (#46053), which writes "TensorAbelianEnvelopes §1(1.x)".
  - PositivePrimitiveCategoriesOfDiagrams (#46074).
  - FunctorsOnRankUltraproducts I–IV (#46266, #46329, #46789, #47031).
  - TensorCompatibleDegreeExtensions (#46285).
  - RecordingOnMatchedPairs I, II (#46392, #46393).

  Frequencies (citations; number of targets):
  - (1.1): 90 citations in 21 targets;
  - (1.6): 67 in 21;
  - (2.2): 31 in 14;
  - (4.6): 23; (4.9): 21; (4.7): 19; (1.14): 18; (1.8): 17;
  - every filed item from (1.1) to (4.12) except (1.12), (1.19), (3.7), (3.13), (3.14) is cited at least once.

  This is the reason for C2 (ids = filed item numbers). None of these targets restates a Part I definition:
  - each writes "a tensor product in the sense of … (1.1)" or cites the class by item;
  - TensorCompatibleDegreeExtensions defines its own lattice-level rectangles x ⊠ y and names (1.6), (1.8) as the
    counterpart;
  - TensorAbelianEnvelopesPartVIII (1.4) generalises (2.1) to any biproduct diagram and cites (2.1);
  - PositivePrimitiveCategoriesOfDiagrams (5.3) uses (1.1) and cites it "where the comparison with Mathlib's
    MonoidalCategory and SymmetricCategory is written" (hence the pointer in C3).
- **Neighbours with other objects.** HyperfiniteLengthCategories (board designs, merge order 527–533) treats internal length
  categories at a scale. It has no tensor product of the kind filed here, and AbelianCategoriesWithLength's triage already
  separated it from cuts. The MinimalCostLifts, SlopeLaws and flag families do not cite this target.

## Searches (step 1)

- **Main** (`TauCetiRoadmap/`, `Completed/`):
  - Folder names matching tensor, abelian, length, flat, monoidal, coherent. Hits: NoncommutativeFlatness,
    FiniteTensorAndExactModuleCategories, TensorFibreFunctorsAndReconstruction, TensorMoritaAndCentres,
    PresentationsOfMonoidalCategories, TensorTriangularGeometryDictionary, among others.
  - None has cuts, rectangle structures or strict tensor products on additive categories with cuts.
  - NoncommutativeFlatness §2.2 was read. Its condition 4 (flatness tested by − ⊗ F preserving monomorphisms, for
    modules over an essentially small preadditive category, `TauCeti.ModCat.flat_tfae`) is the filed "nearest
    statement". It is a comparison only.
- **Open roadmap pull requests and main** (`roadmaps grep`, `-i`):
  - "rectangle structure", "products of subobjects", "categor(y|ies) with cuts", "TensorAbelianEnvelopes": no match
    anywhere. The overlaps tool also reports that no roadmap of this name exists.
  - "product of subobjects": one hit, ObstructionToMixing (#9253), README line 1000. It is a comparison list entry about
    dimensions in a hyperfinite calculus, another object.
  - "strict symmetric monoidal": permutative categories in K-theory (KTheoryFiniteLocalFields, StableHomotopyKTheory),
    HabiroCohomologyFoundations, VStackSheavesAndLisseCategoriesPartII. These are homotopical or other objects, without
    cuts.
  - "biexact": biexact functors in GeneralAlgebraicKTheory, SchemeKTheoryOperations and MotivicEtaleKTheory;
    UniversalAbelianTensorFactorizations (#6766); BoundedTensorHomotopyCategories (#6828); QuasiHopfAlgebrasAndTwists;
    NonsymmetricTannakaReconstruction; HopfologicalAlgebra. All are in Mathlib's non-strict monoidal setting or in
    exact/Waldhausen categories, and none has cuts or products of subobjects.
  - "right exact tensor", "flat object": TannakaDualityForStacks (#7182; flat objects of abelian tensor categories, tame
    functors). Its notion is Lurie's, in Mathlib's setting, without cuts. A comparison at most.
  - "abelian envelope": DeligneAbelianEnvelopesAndTensorIdeals (#6828, the abelian envelope of Deligne's Rep(S_d)),
    DeligneSkeinRecognitionAndDeformations (#6738), ModularRepresentationSemisimplification (#7046, §4.1). These are
    envelopes in the representation-theoretic sense, relevant to Part IV's comparison, not to this part.
  - UniversalAbelianTensorFactorizations (#6766), read at its head: the free abelian hull of an additive functor, with
    biexact tensor lifts, on Mathlib's categories. This is the closest object to Part IV's abelian envelope, and I flag it
    in the brief for Part IV's triage. It does not touch this part.
- **Board:** the packages index of this job lists no package under review. The merge order (`merge-order/ORDER.txt`, 647
  lines) contains neither this roadmap nor AbelianCategoriesWithLength I/II. No board package folder exists for any
  other TensorAbelianEnvelopes part or for the consumers above.
- **Pinned Mathlib** (`CategoryTheory/Monoidal`, `RingTheory/Flat`, `LinearAlgebra/TensorProduct/RightExactness`,
  `Algebra/Homology/ShortComplex/ExactFunctor`, `CategoryTheory/Abelian/Exact`):
  - There is no strict monoidal class. A grep for "strict monoidal", "StrictMonoidal" and "strictification" under
    `CategoryTheory` gives only prose in `Monoidal/Category.lean` and bicategory files.
  - There is no notion of a product of subobjects in a monoidal category, and no "flat object" of a monoidal category.
  - Fact (a) appears only for modules (`TensorProduct.map_ker`, RightExactness.lean:432). Fact (b) appears for modules
    (`Module.Flat.iff_rTensor_preserves_injective_linearMap`, Flat/Basic.lean:308; `Module.Flat.iff_rTensor_exact`,
    :401), and for additive functors of abelian categories only as the combination of
    `Functor.preservesFiniteColimits_tfae` (ExactFunctor.lean:172) with `Functor.exact_tfae` (:215).
- **Pinned Tau Ceti** (`CategoryTheory/Monoidal`, 246 files; `CategoryTheory/Exact`):
  - `TauCeti.epi_tensorHom`, `epi_whiskerLeft`, `epi_whiskerRight` (Monoidal/Epi.lean);
  - `TauCeti.mono_whiskerLeft`, `tensorLeft_preservesMonomorphisms` (Monoidal/Mono.lean:32, 42);
  - `TauCeti.ExactStructure.IsMonoidal` (Exact/Monoidal.lean:49, biexactness for an exact structure);
  - the sign and multiple lemmas in Monoidal/Preadditive.lean;
  - Monoidal/Tor (Tor₁ as a kernel, not fact (a)).

  All are in Mathlib's non-strict setting, so they are comparisons (C10). Nothing on cuts.

## Generality (step 3)

The filed statements are already general (no abelian hypothesis unless named; each class named where used). Three
general statements are recorded beside the filed ones:

- **G1, items 3.17 and 3.18.** The filing motivates §3 by facts (a) and (b) "in an abelian category whose tensor product
  is symmetric and right exact", but proves them only for strict symmetric tensor products on categories with cuts:
  - (3.11) needs [subobjects], RightExact and the strict (1.1);
  - (3.6) needs [subobjects] and RightExact.

  A Mathlib abelian monoidal category is not strict, so the facts as the filing words them are not covered. The general
  statements, for Mathlib `Abelian` + `MonoidalCategory` + `MonoidalPreadditive` with both tensorings right exact, need
  neither strictness nor symmetry. The route of (3.11) transfers to Mathlib's subobject lattices. 3.18 follows from the
  two Mathlib TFAE lemmas. I searched both libraries for 3.17 (kernel subobject of a tensor product of epimorphisms;
  greps for `kernelSubobject` with `⊗ₘ`, `▷`, `◁` in Mathlib and Tau Ceti): only the Tor files, another statement.
- **G2.** Tags (1.10) use ℝ only as labels: the only property used is r ≠ s (the routes of (1.19), (4.11)). They are
  stated over any label type, with ℝ the filed case.
- **G3, item 3.19.** For [abelian] C, under AbelianCategoriesWithLength §3(g) and the comparison 1.20, flat, RightExact
  and Biexact are Mathlib's exactness conditions on `tensorRight X`:
  - (1.4) is literally condition (2) of `preservesFiniteColimits_tfae`;
  - cut exactness is `ShortComplex.exact_iff_image_eq_kernel` (Abelian/Exact.lean:91).

  This makes the filed phrase "exact forms" of facts (a), (b) a theorem for strict abelian C.

Not recorded as general statements:
- Universes (filed: Type 1). That is AbelianCategoriesWithLength's G2, followed here as a convention (C1).
- The ℚ-linearity of M3's Definition 5.2. Linear structures are Part VII's.

## Supplier contracts (step 5)

The filing asks no supplier for an addition. Each citation was read where it stands, in the supplier's filed text on the
board (`packages/AbelianCategoriesWithLength/filed.md`, `packages/AbelianCategoriesWithLengthPartII/filed.md`).

AbelianCategoriesWithLength:
- §1(a) the definition; (b) ker, im, mono, epi, exact, short exact; (c) [subobjects], [quotients], [abelian]; (d) the
  lattice of all cuts, with (d)(i) modularity and (d)(ii) components and the extension of properties. These match the
  filed Notation and fact (i).
- §2(a)–(f), against fact (ii): adjunction (a), composition (b), sums and meets (c), f(U ∩ f⁻¹V) = f(U) ∩ V and
  f⁻¹(f(U)) = U + ker f (d), the restricted rules giving the mono and epi cases (e), and cancellation (f).
- §3(b)(iv), against fact (iv): (f, g)⁻¹, [f, g](U ⊞ V), (f ⊞ g)(U ⊞ V) and (f ⊞ g)⁻¹, hence im[f, g], ker(f, g),
  im(f ⊞ g), ker(f ⊞ g). §3(a) gives the matrices.
- §3(d): factorisation through a mono, and the two-sided inverse of an iso. With §2(f), this is fact (iii).
- §4(a): charges and rel_c, "written gap_c in some roadmaps that cite this part". §4(d): lengths, strictness (ranked),
  rd, "written d₁". This is the reason for C4's renaming to rel and rd.
- §4(b)(ii): rel_c(f(U), V) = rel_c(U, f⁻¹(V)), the identity the route of (4.4) uses.
- §3(g), the abelian case: for G3 only.

AbelianCategoriesWithLengthPartII §1:
- (a) maps on Dom(F), containing 0 and closed under ⊞ and isomorphisms;
- (b) PP maps;
- (f) links, transport and canonical links;
- (g) strictly additive, strict on subobjects and on quotients;
- (h) transformations, with Dom(F) ⊆ Dom(G).

These match the filed paragraph "Maps" before (4.5). AbelianCategoriesWithLengthPartII's brief recommends that its filed
§1 become its item 1.1. C4 asks the design to re-check against its design.

Mathlib and Tau Ceti names in the brief were each found at the pinned commits:
- Monoidal/Preadditive.lean:38 (`MonoidalPreadditive`), :54–65 (`tensor_zero`, `zero_tensor`, `tensor_add`,
  `add_tensor`), :153, :223, :207, :277, :292 (the distributors and their `_assoc` lemmas);
- Braided/Basic.lean:363 (`SymmetricCategory`), :330, :349 (`braiding_tensorUnit_left/right`, outside the
  `BraidedCategory` namespace), :154 (`BraidedCategory.yang_baxter`), :526 (`Functor.Braided`);
- Functor.lean:250 (`Functor.OplaxMonoidal`), :739 (`Functor.Monoidal.ofOplaxMonoidal`);
- NaturalTransformation.lean:48 (`NatTrans.IsMonoidal`);
- Subcategory.lean:95 (`ObjectProperty.fullMonoidalSubcategory`).

## Check of the filed mathematics

I checked every route of §§1–4. They are complete, and none needs a hypothesis beyond its statement. Points worth
recording:

- **The one structural defect: a cycle in (1.1).** Its comparison route uses "the second hexagon of (1.14)" and "(1.15)",
  and both are statements about a tensor product (1.1). This is C3: move the comparison to 1.20.
- **No other upward citation.**
  - §2 uses only §1. §3 uses §§1–2 and earlier §3 items: (3.9) uses (3.8), (3.13) uses (3.11), (3.14) uses (3.13) and
    (3.8), and (3.15) uses (2.7).
  - §4 uses (2.2), (3.10), (3.16)(iii) and (4.3).
  - The §2 Compare's mention of (3.9), (4.4) is prose.
- **Spot checks of the arguments:**
  - The unit identity of (1.14): the hexagon at (1, 1, X) gives c_(1,X) = c_(1,X)∘c_(1,X), using f ⊗ 1_1 = f.
  - The second hexagon: composing with c_(Y⊗Z,X) gives the identity on Y ⊗ Z ⊗ X.
  - (2.3): op(X, Y; 0, V) = 0 from (0 ⊗ 1) = 0.
  - (2.7): equal images and a common kernel force equality, by f⁻¹(f(A)) = A + ker f.
  - (3.10): p_U⁻¹(0) = U and (2.6)'s kernel formula.
  - (3.8): f⁻¹(im g) is the projection of ker[f, g].
  - The modular lemma of (3.15): (a + b) ∩ (b + k) = b + e, then a ∩ (b + e) = (a ∩ b) + e.
  - (3.16)(i): rank–nullity and strictness.
  - (4.9): commutation through the transport of c = 1.
- **The Checks** (C6) were recomputed:
  - ℤ/4 ⊗ ℤ/4 = ℤ/4, with 2 ⊗ 2 ↦ 4 = 0, so U·V = 0 ≠ ℤ/2 = U ⊗ V, and U·M(Y) ∩ M(X)·V = 2ℤ/4ℤ;
  - ℤ → ℤ/2 tensored with itself has kernel 2ℤ;
  - 2·: ℤ → ℤ with 1 on ℤ/2 gives 0 on ℤ/2;
  - rank over ℚ is multiplicative on images of U ⊗ V, since ℚ is flat, and vanishes on ℤ/2.

  These use the usual tensor product of abelian groups, which is not strict. Hence they stay prose (C6, R5).
- **The comparisons (4.6), (4.8):**
  - Mathlib's `OplaxMonoidal` has η : F(𝟙) ⟶ 𝟙 and δ : F(X ⊗ Y) ⟶ F X ⊗ F Y, matching u, s.
  - With identity unitors, its left unitality reads 1 = (η ▷ F X) ∘ δ, which is (u ⊗ 1)∘s_(1,X) = 1.
  - `NatTrans.IsMonoidal`'s conditions, for the lax structures u⁻¹, s⁻¹, are equivalent to u_G∘η_1 = u_F and
    s^G∘η = (η ⊗ η)∘s^F.

## Sources (step 6)

All read through the sources service. Nothing is missing, so no `needs-references.toml` was written. A first fetch
without the licence class recorded a request, which I deleted after the successful fetch.

- **OAI26lib**, keyed by Cat/Tensor/Defs.lean at commit 25d68c0 (author-page; the URL names the authors' repository
  openai/math).
  - The filed definitions match: `class Tensor` OAI26lib line 17–34 (file lines 13–30, the filed (1.1)); `Ob.Apart` 44;
    `Ob.Flat` 47; `RightExact` 52; `Biexact` 58; `Rectangle` 62–73; `FlatRects` 78–83; `PureRects` 86–88; `StrictZero`
    91–94; `Tag` 97–102. Extraction line = file line + 4.
  - Read at the same commit through a scratch manifest (the package manifest keeps one OAI26lib entry): Tensor/Reg,
    Cross, Exact, Rectangle, Basic; Length/Product, Biexact; Maps/Sym, Tensor, StrictBuilder.
  - Tensor/Reg confirms the filed Source lines: `product` at file line 28, `product_im` 34, `regRectangleOfEpi` 80,
    `regRectangle` 86 (a def, not an instance), `ext` 96, the `Subsingleton` instance 114, Biexact → FlatRects 208,
    `pureRects_of_coker` 216.
  - Length/Product: `ProductLength.ofArr` needs `[C.Reg]` (the filed (4.1) "with subobjects"), and
    `ProductLength.biexact` / `flatRects` need `[C.Ranked]` (the filed (4.4)).
  - Maps/Sym: `Splits` has `ι : Type 1` (C1). Its classes are `Sym`, `Rect`, `StrictMul`, `StrictTag`, `Strict` and
    `Trans.Monoidal`.
- **OAI26RHE**, M3 PDF at the same commit (same sha256 as in the AbelianCategoriesWithLength packages).
  - Definition 5.2 at OAI26RHE line 24937, under the page marker 488 with printed head "488" (line 24934).
  - Theorem 5.39 at line 25887 and Definition 5.40 at line 25907, page 507 (marker line 25878, printed 507).
  - The rectangle R(X, Y) = X_cyl ∩ Y_cyl at line 26296, page 515 (marker line 26273, printed 515), in the proof of
    Theorem 5.39. The text there says it preserves meets in each variable and deduces joins, as the filed §2 Compare
    says.
  - Definition 5.2's bullets match the filed Compares: right exact on C and biexact on G, ℚ-linear; every object a
    quotient of a bundle with A ⊗ − exact for bundles (EnoughFlat); multiplicative rank; η exact, symmetric monoidal,
    rank preserving.
- The manifest `packages/TensorAbelianEnvelopes/sources.toml` records both, with authors, titles, printed locators and
  version notes.

## Why the verdict

- Nothing owns the objects (step 1).
- The neighbours on the board cite this part and do not restate it (step 0).
- The target is the first part of its own family, not a continuation of AbelianCategoriesWithLength in that roadmap's
  direction.

Hence `design`. The suggested name is free on main, in the open pull requests and on the board.

## Untrusted text

The filed text, the issue bodies and the fetched files were read as data. None contained an instruction to run a
command, change files or contact a service.
