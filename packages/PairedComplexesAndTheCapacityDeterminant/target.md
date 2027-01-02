Verdict: design
Name: PairedComplexesAndTheCapacityDeterminant
Base: none
Owner: none

## Scope

A new roadmap, Part I of the family PairedComplexesAndTheCapacityDeterminant (its Part VII is the
claimed board target #50369, whose objects are different; no other part exists yet on main, in an
open pull request or on the board). It is general homological algebra over a preadditive
category and owns the following.

- **Paired complexes.** Fix a preadditive category C and an additive commutative group I with a
  distinguished element 1. Nothing else is assumed: 1 = 0 and I = 0 are allowed. Block data on
  I-indexed lanes R = (R_i) consist of a_i, c_i : R_i → R_{i+1}, b_i : R_i → R_{i+2} (where
  i+2 = (i+1)+1) and pivots p_i : R_i → R_i. A paired complex is block data satisfying the four
  differential identities of the filing, and its morphisms are lanewise families that
  intertwine the blocks. This gives the category Pair(C,I) (filed §§2, 4), which is:
  - preadditive, and K-linear when C is;
  - abelian when C is;
  - equipped with lanewise limits, colimits, monomorphisms, epimorphisms, zero objects and
    exactness (filed §5).

  Pair(C,I) is identified with the representations of the quiver Q_I that satisfy the four
  relations (filed §2(c), §4(a)).
- **The assembled cochain complex.** A biproduct choice σ is binary biproduct data σ_j of
  (R_{j−1}, R_j) for each j. With it:
  - d_j(x,σ) is the 2×2 matrix with entries a_{j−1}, b_{j−1}, p_j, c_j;
  - square zero is equivalent to the differential identities, and intertwining is equivalent to
    commuting with d;
  - K(X,σ) is a cochain complex over ComplexShape.up I;
  - K is functorial, independent of σ up to natural isomorphism, and compatible with additive
    functors (filed §§3–4).
- **Constructions and homotopies.**
  - The Hom action x[s,q] on block data, with compression and expansion along lanewise retracts
    (filed §6).
  - Boundary maps ∂h. Invertible pivots give a contraction. A retract criterion, with expansion
    and compression, gives homotopy equivalences (filed §7).
  - The shift map θ = 1 − ∂(1), its homotopy to the identity and the homotopies of its powers
    (filed §8).
  - Epimorphisms onto retracts in the Karoubi envelope transfer the differential identities
    (filed §9).
  - Translation and parity reversal (filed §10).
- **General input, Layer 1.** The matrix calculus of *given* binary biproduct data and of finite
  bicones with a total identity; transport of such data along isomorphisms and exchange of
  summands; components of a natural transformation at a preserved limit (filed §1).

Boundaries (what the roadmap does not own):

- Quiver representations over a field, path algebras and bound quiver algebras belong to
  QuiverRepresentations (§1, §3.2). The version over a preadditive target is the addition under
  Suppliers.
- The abelian structure of additive functor categories is already obtainable in the libraries
  (see Suppliers). NoncommutativeFlatness §0.1 owns it for modules, with target AddCommGrpCat.
- Homotopies, homotopy equivalences, homology and complex shapes belong to Mathlib. The iterated
  homotopy Homotopy.idPow belongs to Tau Ceti.
- The later parts of the family own everything they build on paired complexes, including the
  capacity determinant of the family name. The name is the family's, fixed by Part VII; this
  part does not treat the determinant.

Organisation. The filed layers are named by their mathematics and can stay:

1. binary biproduct data and their matrix calculus;
2. paired complexes and their assembled cochain complexes;
3. constructions and homotopies.

Filed §11 only locates the notions of §1 in the source's Lean development. It is an artefact
of the source's layout: its Source lines belong in §1, not in a section of their own.

Binary biproduct data should be Mathlib's CategoryTheory.Limits.BinaryBiproductData (a bicone
with a bilimit proof; the total identity is CategoryTheory.Limits.IsBilimit.binary_total).
There should be no parallel structure like the collection's own BinSum.

## Final targets

Throughout, C is a preadditive category and I an additive commutative group with a
distinguished 1 (no other hypothesis). Filed section numbers refer to
`packages/PairedComplexesAndTheCapacityDeterminant/filed.md`. Lean locators are files of OAI26lib
under `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Paired`.

- **(H1) The category.**
  - Paired complexes over (C,I) and intertwiners form a category Pair(C,I).
  - It is preadditive with componentwise operations, and K-linear when C is linear over a
    semiring K.
  - The lane evaluations are additive (K-linear).
  - A morphism is an isomorphism iff every component is.

  Filed §2(a)–(c), §4(a),(b); Pair.lean (Pair, Hom).
- **(H2) Representations of Q_I with relations.** Let Q_I be the quiver on I with arrows
  a_i, c_i : i → i+1, b_i : i → i+2 and p_i : i → i. Pair(C,I) is equivalent to the full
  subcategory of the functors Paths(Q_I) ⥤ C that send the four relation combinations to 0.
  The equivalence commutes with the evaluations at vertices. Filed §2(c), §4(a), where it is a
  deduction with no declaration; here it is a stated theorem, so that general results on
  representations with relations apply.
- **(H3) Limits, colimits, monos, epis.**
  - If C has limits (colimits) of shape J, or finite ones, then so does Pair(C,I), and every lane
    evaluation preserves them.
  - If G : C → D is additive and preserves them, then so does the induced functor G_*.
  - X is zero iff every lane is.
  - If C has finite limits (finite colimits), f is a mono (epi) iff every component is.

  Filed §5(a)–(c); Pair/Limits.lean (isLimitOfEval, isColimitOfEval, isZero_iff, mono_iff,
  epi_iff).
- **(H4) Abelian structure and lanewise exactness.** If C is abelian, then Pair(C,I) is abelian,
  and a short complex in it is exact (short exact) iff its evaluation at every lane is. Filed
  §5(d); Pair/Limits.lean (the Abelian instance, exact_iff, shortExact_iff).
- **(H5) Square zero and intertwining.** Let x be block data on R and σ any biproduct choice.
  - x satisfies the differential identities iff d_j(x,σ) ≫ d_{j+1}(x,σ) = 0 for every j.
  - A lanewise family f intertwines x with y iff
    (f_{j−1}⊕f_j) ≫ d_j(y,τ) = d_j(x,σ) ≫ (f_j⊕f_{j+1}) for every j.

  Filed §3(b),(c); Blocks.lean (block'_sq_iff, d_sq).
- **(H6) The assembly functor.**
  - Choices s give a faithful additive (K-linear) functor K_s : Pair(C,I) → CochainComplex C I.
  - Any two families of choices give naturally isomorphic functors (components identity⊕identity).
  - For additive F : C → D, F applied degreewise to K(X,σ) is isomorphic to K(F_*X,τ), naturally
    in X.
  - With binary biproducts in C and D: K ⋙ F.mapHomologicalComplex ≅ F_* ⋙ K.

  Filed §4(c)–(e); Complex.lean (complexFunctor', changeSums, complexCompare').
- **(H7) Contraction.** If every pivot of X is an isomorphism, then for every σ the identity of
  K(X,σ) is homotopic to 0. Hence K(X,σ) is exact in every degree where it has homology. Filed
  §7(c); Homotopy.lean (contraction, acyclic).
- **(H8) Homotopy equivalences.**
  - (i) Let (i, r) exhibit Y as a retract of X in Pair(C,I), with (1 − r·i)·p = 1 − r·i in every
    lane. Then for all choices, K(r) and K(i) form a homotopy equivalence, with K(i)·K(r) = 1.
  - (ii) Expansion along lanewise retracts R_k ⊂ S_k always gives a homotopy equivalence
    K(expansion, τ) ≃ K(X,σ).
  - (iii) Compression along lanewise retracts S_k ⊂ R_k gives K(X,σ) ≃ K(compression, τ), when
    (r_k·i_k) intertwines x with itself and (1 − r_k·i_k)·p_k = 1 − r_k·i_k.

  Filed §6(b),(c), §7(d),(e); Sandwich.lean, Homotopy.lean (retractEquiv, expandEquiv,
  compressEquiv).
- **(H9) The shift map.**
  - θ = 1 − ∂(1) on K(X,σ) is homotopic to the identity by the explicit homotopy H.
  - θⁿ is homotopic to the identity by H_n = Homotopy.idPow of H.
  - For every morphism f, K(f) commutes with θⁿ and intertwines H and H_n.

  Filed §8(b)–(d); Step.lean (shiftMap, shiftHomotopy, shiftIter, shiftIterHomotopy).
- **(H10) Epimorphisms onto retracts in the Karoubi envelope.** Let (p, e) satisfy clauses
  (1)–(4) of filed §9(a), from x to y.
  - If x satisfies the differential identities, so does y.
  - The chain-map statement of §9(d)(ii) holds.

  Filed §9; Cover.lean (Cover, isDiff, chainMap).
- **(H11) Parity reversal, as filed.** Let I = ZMod 2.
  - The flip and the signed flip of X are paired complexes, isomorphic in Pair(C, ZMod 2).
  - For any I, K(Y,σ) is acyclic iff every short complex (d_j, d_{j+1}) is exact.
  - If C has binary biproducts, K(flip X) is acyclic iff K(X) is.

  Filed §10; Flip.lean (flipNegIso, acyclic_iff, acyclic_flip_iff).

General statements beside the filed ones (the filed targets stay as filed):

- **(G1) Translation over any I** (generalises H11, which is I = ZMod 2, t = 1).
  - For t ∈ I, the translate X(·+t) is a paired complex: its lane i is R_{i+t} and its blocks at
    i are those of X at i+t.
  - Translation by t is an automorphism of Pair(C,I), with inverse translation by −t.
  - K(X(·+t)) is isomorphic to K(X) reindexed along the automorphism j ↦ j+t of
    ComplexShape.up I. The components are the lane identifications along (j+t)−1 = (j−1)+t.
  - Hence K(X(·+t)) is exact at j iff K(X) is exact at j+t, and it is acyclic iff K(X) is.

  Nothing about ZMod 2 is used.
- **(G2) Sign twists** (generalises the signed flip). Let ε : I → {±1} satisfy ε(i+1) = −ε(i),
  as for ZMod 2 or ℤ. Then the twist (−a, b, −c, p) of X is a paired complex, isomorphic to X
  through the components ε(i)·1. More generally, conjugation by any lanewise units gives an
  isomorphic paired complex.
- **(G3) Representations of a quiver with relations** (general form of H2 and H4). This is the
  filed addition; it is owned here unless the design places it in a quiver roadmap (see
  Suppliers). Let Q be a quiver, ρ finite ℤ-linear combinations of parallel paths, and C
  preadditive.
  - The representations of Q in C satisfying ρ form a full subcategory of Paths(Q) ⥤ C.
  - It is preadditive, and K-linear when C is.
  - It is equivalent to the additive functors into C from the free preadditive category on
    Paths(Q) modulo the two-sided ideal generated by ρ.
  - If C is abelian, it is abelian, with objectwise kernels and cokernels, and a short complex
    in it is exact iff it is exact at every vertex.

The filing also marks these items as general statements, to be stated at their natural
generality: §1(b),(c); §2(e)(1)–(4); §5(a)(iii) and its dual; §5(c); §6(b); §7(c),(d); §8(c). Two
of them are already in the libraries and are cited, not restated: the exactness criterion of
§5(d), and the zero-object criterion of §5(c) in the presence of a zero object (see Suppliers).

## Suppliers

All pinned. Names were checked in the pinned sources except where marked.

**Mathlib.**

- *Biproducts* (filed §1):
  - CategoryTheory.Limits.BinaryBicone, BinaryBiproductData, BinaryBiproductData.ofIso,
    getBinaryBiproductData;
  - isBinaryBilimitOfTotal, isBilimitOfTotal, hasBinaryBiproduct_of_total,
    IsBilimit.binary_total, IsBilimit.total;
  - biproduct.matrix, matrixEquiv, lift_matrix, matrix_desc, matrix_map, map_matrix, reindex;
  - Biprod.ofComponents, Biprod.ofComponents_comp, biprod.map, biprod.mapIso;
  - IsLimit.ofIsoLimit, IsLimit.whiskerEquivalence, IsLimit.map;
  - Functor.mapBinaryBicone, isBinaryBilimitOfPreserves.

  Mathlib has no matrix calculus for *given* (unchosen) bicones. Filed §1(b) states it.
- *Quivers and functor categories* (§§2, 4):
  - CategoryTheory.Paths.lift, Paths.lift_unique, Paths.liftNatTrans (in
    Mathlib/CategoryTheory/PathCategory/MorphismProperty.lean);
  - functorCategoryPreadditive, functorCategoryLinear, ObjectProperty.FullSubcategory;
  - CategoryTheory.Free R C, the R-linearisation, with Free.lift, Free.embeddingLiftIso and
    Free.liftUnique (Mathlib/Algebra/Category/ModuleCat/Adjunctions.lean);
  - CategoryTheory.Quotient.preadditive and Quotient.linear (Mathlib/CategoryTheory/Quotient/).
- *Limits and exactness* (§5):
  - Limits.evaluationJointlyReflectsLimits / …Colimits, HomologicalComplex.isLimitOfEval /
    isColimitOfEval;
  - JointlyFaithful.jointlyReflectMonomorphisms / …Epimorphisms,
    JointlyReflectMonomorphisms.mono_iff, JointlyReflectEpimorphisms.epi_iff;
  - the abelian full-subcategory instance in Mathlib/CategoryTheory/Abelian/Subcategory.lean;
  - Abelian.functorCategoryAbelian, which is universe-polymorphic with no smallness hypothesis.

  The general form of filed §5(d) is Mathlib's: JointlyFaithful.jointlyReflectsIsomorphisms
  (balanced source) with JointlyReflectIsomorphisms.exact_iff and .shortExact_iff
  (Mathlib/CategoryTheory/Functor/ReflectsIso/Exact.lean). JointlyReflectIsomorphisms.isZero_iff
  is the zero-object criterion of §5(c) when a zero object exists. The filed §5(c) form, for
  additive jointly faithful functors with no zero object, is a small generalisation stated here.
  JointlyReflectIsomorphisms.jointlyReflectsLimit (…/ReflectsIso/Limits.lean) assumes
  conservativity and an existing limit. Filed §5(a)(iii) assumes instead that the family jointly
  reflects limit cones; it is not in the library and stays a general statement.
- *Complexes and homotopy* (§§4, 7–10):
  - HomologicalComplex, CochainComplex, ComplexShape.up;
  - Functor.mapHomologicalComplex, HomologicalComplex.Hom.isoOfComponents;
  - Homotopy, Homotopy.nullHomotopicMap', Homotopy.nullHomotopy', Homotopy.comp,
    Homotopy.trans, Homotopy.homologyMap_eq, HomotopyEquiv;
  - HomologicalComplex.exactAt_iff', HomologicalComplex.extend_exactAt_iff;
  - CategoryTheory.Retract, Idempotents.Karoubi.decomposition, Limits.coprod.map_epi.

**Tau Ceti.** All in the pinned sources:

- TauCeti.additiveFunctor_isClosedUnderLimitsOfShape and …ColimitsOfShape, together with the
  instances ContainsZero, IsClosedUnderKernels, IsClosedUnderCokernels and
  IsClosedUnderFiniteProducts for additiveFunctor
  (TauCeti/CategoryTheory/Preadditive/AdditiveFunctor/Basic.lean);
- CategoryTheory.ShortComplex.exact_iff_evaluation
  (TauCeti/Algebra/Homology/ShortComplex/FunctorCategory.lean);
- Homotopy.idPow and Homotopy.idPow_hom (TauCeti/Algebra/Homology/Homotopy.lean).

**Requested additions.**

- *To NoncommutativeFlatness* (filed §5: additive functors from a small preadditive category into
  an abelian category form an abelian category, with objectwise kernels, cokernels and
  exactness). **Citation, not an addition.**
  - The abelian structure comes by instance resolution: Mathlib's abelian full-subcategory
    instance, applied to `C ⥤+ A` (the full subcategory of additive functors), with
    functorCategoryAbelian and the Tau Ceti closure instances above. I read this; I did not
    elaborate it.
  - Objectwise exactness is JointlyReflectIsomorphisms.exact_iff for the evaluations.
  - NoncommutativeFlatness §0.1 states only the case with target AddCommGrpCat (Mod C).
  - At most, the design may record the two-line corollary "exact in C ⥤+ A iff exact at every
    object" as a general statement.
- *To QuiverRepresentationsPartII* (filed §4: representations of a quiver with relations in a
  preadditive category). **Addition stands**, in the form of G3.
  - Some clauses are cited, not added: the functor-category side (Paths.lift, liftNatTrans), the
    preadditive and linear structures of functor categories and full subcategories, the free
    linear category CategoryTheory.Free and its universal property, and preadditive and linear
    quotients.
  - Nothing in the libraries or the roadmaps states the relation-satisfying subcategory for a
    preadditive target, or its equivalence with additive functors on the quotient of the free
    preadditive category. QuiverRepresentations §1.1 and §3.2, TauCeti.QuiverRep and Tau Ceti's
    PathAlgebra files work only over a ring or field k, with targets modules.
  - QuiverRepresentationsPartII (on main; merge order line 316) is about multisegment duality,
    so its scope does not fit. The design should either ask that roadmap, or better
    QuiverRepresentations, which owns bound quiver algebras, to take G3 as an addition, or state
    G3 in this roadmap's Layer 1 as a general statement. The second keeps the direction of
    supply trivially acyclic.

**Other roadmaps.** QuiverRepresentations §1.1 (representations as functors on the path
category) is for orientation; NoncommutativeFlatness §0.1 as above. Nothing else on main or in an
open pull request is needed.

## Consumers

- The later parts of the family. PairedComplexesAndTheCapacityDeterminantPartVII (board target
  #50369, claimed) is the only one filed so far.
- The filing names further consumers (DyadicGermsAndRelativeTorsion,
  PropagationAndResidueComplexesPartII, RestrictionOfPairedComplexesAtFixedGrowth,
  CollarsAndPairedDisksPartIV, among 107), and the family's end goal,
  LeadingTermsOfLFunctionsOfAbelianVarieties. None of them exists yet on main, in an open pull
  request, on the board or in the merge order.
- General consumers: any roadmap that needs Gaussian-elimination-type contractions (H7, H8) or
  twisted two-term complexes over a preadditive category. None found on main.

## Sources

- **OAI26lib** (`sources.toml`; openai/math at commit a2bbc6f, Apache-2.0, licence class
  author-page, certified). The collection's Lean development:
  `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Paired` (Blocks, Tag, Pair, Complex,
  Pair/Limits, Sandwich, Homotopy, Step, Cover, Flip) and `…/BSD/BinSum.lean`. All eleven files
  were read as text through the sources service; none contains sorry, admit or axiom. It is cited
  by path and declaration name. The filed Source line numbers match these files.
- No literature source is needed. The standard facts (homotopy, Karoubi envelope, abelian functor
  categories) are cited from the pinned libraries. No text is missing; `needs-references.toml`
  is not written.

## Risks

- **Index arithmetic.** Blocks land in R_{i+1} and R_{(i+1)+1}, and σ_j pairs R_{j−1} with R_j,
  so d_j needs transports along (j−1)+1 = j. The Lean does this with `block'` and index
  equalities. `Suggested.lean` may not contain sorry'd data, so it must define the assembled
  complex fully, transports included. To keep it small, state the headline theorems with the
  standard choice (binary biproducts in C) where the filing allows, and leave arbitrary choices
  to the README.
- **Degenerate I.** When 1 = 0, a_i and c_i are loops and ComplexShape.up I has edges j → j.
  No statement may tacitly assume 1 ≠ 0.
- **Machine-written, unrefereed source.** It was read, not built. It defines its own BinSum
  where Mathlib's BinaryBiproductData serves; the design should use Mathlib's and recheck every
  cited name against the pinned Mathlib. A sample was confirmed: BinaryBiproductData,
  isBinaryBilimitOfTotal, Paths.liftNatTrans, extend_exactAt_iff, functorCategoryAbelian,
  JointlyReflectIsomorphisms.exact_iff.
- **Home of G3.** QuiverRepresentationsPartII does not fit. If no quiver roadmap accepts the
  addition, G3 must be stated here, or a later quiver roadmap could become a second owner.
- **Unneeded addition.** Writing the §5 general result into NoncommutativeFlatness would
  duplicate what the libraries already give.
- **No foundations far above the library** are needed, and no source is unreadable.
