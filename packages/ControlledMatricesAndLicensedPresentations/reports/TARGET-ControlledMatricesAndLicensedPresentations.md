# Triage report: TARGET-ControlledMatricesAndLicensedPresentations (#50376)

**Verdict: `design`**, name kept (`ControlledMatricesAndLicensedPresentations`), no base, no owner.
The brief for the design is `packages/ControlledMatricesAndLicensedPresentations/target.md`.

## 1. Consolidation with the open board items

I compared the target with every open target and design on the board by the objects it works with:
- size controls and their ideals, and idempotents modulo an ideal;
- Karoubi envelopes of quotients, and Kronecker external products;
- budgets, tame structures on rings, and matrix functions;
- local nets of subrings, and licensed families of dual bases.

I read the board files or issue texts of the nearest items.

| Board item | Relation | Merge? |
|---|---|---|
| TARGET-…PartII (#50381) | This target's Part II. It cites Part I by filed §n(x): §§2, 2(d), 3(a), 4(c), 5(b)–(d), 6(a)–(c), 7(b)–(d), 8(a),(b), 9(a)–(c), 10(a),(c), 11(d), 12(a),(b), 13(a)–(d), 14(b), 15(b), 16. | no (consumer) |
| DESIGN-GrowthBounds… (#50401; design PR #50421, head d9bbf43) | Supplier of filed §§9–10. Its design renumbers filed §§1–3 as 1.1–1.3. Its triage says the ring-level tame structures with budgets belong to this target (§10), and its design's "Neighbours" paragraph says the same. Its 1.6 tame systems are category-level, with one parameter u. | no (supplier) |
| TARGET-GrowthBounds…PartII (#50377) | Mentions a "tame idempotent of moderate format". Does not cite this target. | no |
| DESIGN-OperatorCostsGaugesAndLogVolume (#50409) | Metric modulars on preadditive categories and tame morphisms of weight ≤ 0. A different object from ν of §11(a). The two share only the growth supplier. | no |
| TARGET-RelayPathsAndTimeProjections (#50380) | Karoubi envelope of a path category over ℕ[C₂]; a biadditive composition. | no |
| TARGET-RadialInterpolation… (#50384), TARGET-IndAndProObjectsPartII/III (#50378, #50382), TARGET-SpectralGates… (#50385) | Use idempotents and idempotent completeness, or subrings of endomorphisms. | no |
| board packages RealisationOfMatrixRankFunctionals, LogVolumesOfLabelledMatricesAndTheirModels | Sylvester-type rank functionals (block-additive); log volumes of labelled matrices. | no |

None of the other listed designs (the BSD-family blocked designs and the rest) treats these objects.

## 2. Is it planned already?

**Roadmaps on main and at the open roadmap pull requests.** I used `roadmaps grep`, plus grep over
`TauCetiRoadmap/*/README.md` of the main checkout. Searches and results:
- `semifunctor`, `Synthetic arithmetic cohomology`, `idempotents? modulo`, `local net of` and
  `Karoubi envelope of (the|a) quotient`: no match anywhere.
- `biadditive functor`, `biadditive bifunctor`: no match.
- `tame famil`: only unrelated senses (symplectic tame families of almost complex structures,
  tame Eisenstein measures, tame algebras in BiserialAlgebras (#9357) and Modality (#5800)).
- `log ring`: only log structures (CrystallineCohomology, PrismaticCohomologyPartIV,
  ComplexComparisonPartII).
- `licensed`: only software licences.
- `Karoubi envelope`: subject-specific uses (TemperleyLieb, SoergelBimodules, TwoKacMoodyAlgebras,
  GeneralAlgebraicKTheory, MonoidalSupercategories #9587, G2TensorCategoryReconstruction #6762).
  None plans a Karoubi envelope of an ideal quotient, a bifunctor extension to envelopes, or
  idempotent matrices with size controls.
- `additive in each variable`: UniversalAbelianTensorFactorizations (#6766) and others, about
  monoidal tensor products. None states the biadditive interface of §5(d).
- `idempotent matri`, `finite dual bas`, `MorphismIdeal`, `Sylvester`: K-theory and
  representation-theory uses, none with budgets or supports.

**Merge order and board.** Neither this target nor its supplier GrowthBounds is in
`merge-order/ORDER.txt`. `ControlledPermutationNetworks` (ORDER l. 608) is unrelated (Boolean
networks). The board-packages index lists AnnularKhovanovHomology, LogVolumes… (Parts I, II),
RealisationOfMatrixRankFunctionals (Parts I, II) and SymplecticContactAndFloerTopologyDictionary.
None is an owner.

**Name.** `ControlledMatricesAndLicensedPresentations` is used by no roadmap on main, in Completed/,
in `roadmaps list` or among the board packages, except this target's own folder.

**Libraries.** The pinned Mathlib and Tau Ceti own some pieces, all of them infrastructure that the
filing already uses. Neither owns size controls, idempotents modulo an ideal of matrix families,
budgets, tame structures or licensed families. So the verdict is not `duplicate`.

**Not part-ii.** No existing roadmap is continued. The supplier GrowthBounds is general growth
calculus, not a base.

## 3. Library search behind the Suppliers section

The brief's only Lean commands are none, so I ran no Lean. Every name was checked in the pinned
sources by grep, including its namespace.

- **Filed Tau Ceti names.** All found:
  - `TauCeti.MorphismIdeal` (CategoryTheory/Preadditive/MorphismIdeal/Basic, structure at l. 89),
    with `.Quotient` and `.quotientFunctor_map_eq_zero_iff` (l. 258);
  - `TauCeti.ModCat` (ModCat/Basic l. 80) and `TauCeti.ModCat.nonempty_projEquivKaroubiMat`
    (ModCat/Proj l. 403);
  - `CategoryTheory.Functor.additive_of_flip_obj` and `additive_flip_obj` (Preadditive/FunctorCategory);
  - `Matrix.IdempotentEquivalent` and root `IsIdempotentElem.matrix_map` (LinearAlgebra/Matrix/Idempotent/Basic);
  - `Matrix.map_kronecker` (Kronecker/Basic l. 108);
  - `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts` (Limits/Shapes/Biproduct/Basic l. 216);
  - `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso` (KZero/Idempotent l. 252);
  - `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free` (FiniteProjective/Free l. 122).
- **Filed Mathlib names.** All found. The additive form of `GroupNorm.toNormedCommGroup` is generated
  by `to_additive` as `AddGroupNorm.toNormedAddCommGroup`. `CategoryTheory.bifunctorComp₁₂` and
  `bifunctorComp₂₃` are in CategoryTheory/Functor/Trifunctor (l. 44, l. 118). `Function.graph` is in
  Mathlib/Basic/Rel.lean (namespace Function).
- **The filing's "short general facts without an owner"**, searched one by one:
  - §5(a), the mixed product under commuting entries: **owned**. Tau Ceti
    `Matrix.mul_kronecker_mul_of_commute` (Kronecker/Basic l. 116) states
    (A·B) ⊗ (C·D) = (A ⊗ C)·(B ⊗ D) over a non-unital semiring when the entries of B commute with
    those of C. This is the filed (a ⊗ b)(c ⊗ d) = (ac) ⊗ (bd) under "entries of c commute with
    entries of b". The filing said no owner. Now a citation.
  - §5(c), the quotient half: **owned**. `TauCeti.MorphismIdeal.map₂` (MorphismIdeal/Bifunctor l. 70)
    descends a curried bifunctor, additive in each variable and carrying the ideals into each
    other, to the quotients. It comes with additive and linear instances and uniqueness
    (`map₂_unique`, l. 149).
  - §5(c), the Karoubi half: **not owned** for three categories. Nearest:
    `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory` (Tau Ceti,
    Monoidal/Envelope/Karoubi/Basic l. 124; the one-category monoidal case) and Mathlib
    `CategoryTheory.Idempotents.functorExtension₂` (one variable). Stays a general statement.
  - §7(a): Tau Ceti Idempotents/MatSingleObj already gives the matrix form of
    Karoubi(Mat_ (SingleObj R)):
    - `CategoryTheory.Idempotents.Karoubi.matrix` and `.homOfMatrix` (arrows are matrices x with
      q·x·p = x, rows indexed by the target);
    - `.nonempty_iso_iff_idempotentEquivalent`;
    - `CategoryTheory.Mat_.singleObjHomEquiv` (Preadditive/Mat l. 1093: the transpose, composition
      in function-composition order).

    So the filed "a ↦ its transpose" comparison is a citation.
  - §7(b), lifts: the iso clause is Mathlib `CategoryTheory.WideSubcategory.isoMk`, and Idem_S(R) is
    an `InducedWideCategory`. The lift of a functor into a non-full subcategory has no Mathlib
    declaration. Only the full case (`ObjectProperty.lift`) and the inclusion exist, so it stays a
    general statement.
  - §6(c), the Kronecker swap: special cases only (Tau Ceti Kronecker/Fin
    `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap` for Fin-indexed matrices,
    `Matrix.reindex_finProdFinEquiv_kronecker_comm` for commutative entries).
  - §4(b), semifunctors: no "semifunctor" anywhere in either library. Mathlib has
    `functorExtension₁`, `functorExtension₂` for functors.
  - §3(c), corner idempotents: Tau Ceti Idempotents/Corner (`endAlgEquivCorner`) is the
    endomorphism-algebra case only.
  - §12(a), corner description; §12(c), uniqueness of splittings: no declaration found (searched
    `split`, `unique`, `isoOfSplit` in Mathlib and Tau Ceti Idempotents and Retract). Tau Ceti
    Idempotents/Split has sums of orthogonal split idempotents, a neighbour.
  - §6(b), Karoubi isomorphisms from intertwining isomorphisms: no declaration found.
  - §11(a), domination by inner rank: no declaration for this axiom set. RealisationOfMatrixRankFunctionals
    treats Sylvester rank functionals, which are block-additive: a different generality.
- **Neighbour not needed by the routes:** `TauCeti.MorphismIdeal.karoubi` (an ideal extended to
  the Karoubi envelope).

## 4. Checks against the collection's Lean and the manuscripts

I fetched 18 files at openai/math commit a2bbc6f into scratch manifests, and recorded VP.lean as the
key file of OAI26lib. Extraction line = file line + 4.

- No file contains sorry, admit or an axiom.
- **§14.** OAI26lib (Log/Virtual.lean) lines 36–49 are the trivializing size control; line 56 is the
  `Trivialization` criterion (file l. 52); lines 74–102 are the functor Φ with Additive, Faithful and
  Full (file ll. 70–98); lines 188–205 are essential surjectivity, the equivalence and the additive
  quasi-inverse (file ll. 184–201); lines 213–220 are finite biproducts and idempotent completeness
  (file ll. 209–216). This matches the filed :63–98, :155–201, :209–216.
- **§13.** OAI26lib (Log/VP.lean) line 99 is the `VP` structure, with fields matching (L1)–(L4)
  (file l. 95). The docstring just above it says there is no saturation.
- **§§5, 6.** Log/Kronecker.lean line 78 is the `Kronecker` condition, with commute, good and the
  two smallness clauses (file l. 74). Log/Relabel.lean lines 160–219 are braid, assoc, runit and
  lunit with their naturality (file ll. 156–215). **There is no pentagon declaration**
  (grep "pentagon" in Relabel.lean: nothing). The filed pentagon is derived by the §6(b) square
  criterion, and target.md says so.
- **§11.** Log/Support.lean lines 15–18 are the monotone commuting assignment of subrings (file
  ll. 11–14). Log/LogDefs.lean lines 64–74 give the matrix function axioms (the collection calls it
  a rank, without Sylvester identities); lines 87–103 the tame structure rules; lines 112–116
  completeness. These agree with filed §§10(a), 11(a), 11(c).
- **§15.** Log/VPTensor.lean line 204 is the biadditive `tensor` on licensed families; line 253 is
  pullback compatibility (file l. 249).
- **§16**, the manuscripts:
  - OAI26SAC1 Definition 9.1 is at line 2711 (p. 54), 9.2 at line 2721 (p. 54, rules on p. 55),
    9.3 at line 2734, 9.4 at line 2749 and 9.5 at line 2762 (all p. 55). Lemma 10.6 is at line 2911
    (p. 58, proof onto p. 59).
  - OAI26SAC2 Definition 8.12 is at line 2283 (p. 46); Corollary 8.13 at line 2296 and Definition
    8.14 at line 2339 (p. 47).
  - OAI26SAC3 Definition 7.8 is at line 1740 (p. 37).
  - Printed numbers equal page positions (running heads read at the page markers).
  - The filed comparison claims (a)–(f) agree with these definitions: the rank from a jointly
    faithful family of tests; one parameter u_i ≥ 1 with sizes exp(O(u_i)); supports for nonempty
    finite coordinate sets, closed under limits; the quotient by small ranks, then idempotent
    completion.
- **Witnesses.** The witnesses in target.md's "Checks" were worked by hand:
  - moderate-size integers at scale T form a tame structure on ℤ, complete for ν = rank over ℚ;
  - rule (v) fails if the count n_i is only of moderate size;
  - the quaternion counterexample to the mixed product without commutation (ij = k, ji = −k).

## 5. Decisions recorded in target.md

- **Ids.** Filed §n becomes the minor id (1.1–1.3, 2.4–2.6, 3.7–3.8, 4.9–4.11, 5.12–5.15). Clause
  letters are kept, and §16 becomes the comparison section. Part II's citations stay valid.
- **G1.** Owners found for §5(a), §7(a) and the iso clause of §7(b): citations, not general
  statements.
- **G2.** §5(c) is split. The quotient half cites `TauCeti.MorphismIdeal.map₂`; the Karoubi half is
  a general statement, with a suggested route through `functorExtension₂`.
- **G3.** The universe of index sets is a parameter, as in GrowthBounds' G1. The lowest universe is
  the filed instance.
- **G4.** One ring with support subrings in Layers 4–5, as filed.
- **Vocabulary for Part II.** Part II uses "projectors for an ideal" for P(C), "support systems"
  for local nets of subrings, and enc_(α,β) for mat_(α,β). The design should index both names.
- **GrowthBounds citations.** Use its design numbers 1.1(a),(b), 1.2(a)–(c), 1.3(a),(d) and
  Conventions (ℓ, sc), in the bare form for a board-only supplier. Re-check them once that design
  merges.

## 6. Sources

OAI26lib, OAI26SAC1, OAI26SAC2 and OAI26SAC3 are recorded in
`packages/ControlledMatricesAndLicensedPresentations/sources.toml`. All are author-page (the
authors' repository openai/math, Apache-2.0) and certified, and `sources check` reports 0 problems.
The SAC2 and SAC3 files at a2bbc6f have the same sha256 as the 0364b3e copies the GrowthBounds
manifest records. Key names follow the collection's other manifests. No text is missing, and
`needs-references.toml` was not written.

## 7. Suspicious text

None. The filed text and the issue texts read contained no instructions addressed to the worker.
