# Triage report: TARGET-PairedComplexesAndTheCapacityDeterminant (board issue #50368)

**Verdict: design.** Name: PairedComplexesAndTheCapacityDeterminant (the suggested name; this is
Part I of the family whose Part VII is #50369). Base: none.

## What was read

- `packages/PairedComplexesAndTheCapacityDeterminant/filed.md`, whole: §§1–11, the
  library-relevance note, the known sources and the licence note.
- The Lean files the filing restates, through the sources service at openai/math commit a2bbc6f
  (head of 2026-12-31):
  - BSD/P3/Paired: Pair, Blocks, Tag, Sandwich, Complex, Pair/Limits, Homotopy, Step, Cover,
    Flip;
  - BSD/BinSum.

  Pair.lean is the manifest key OAI26lib. The other ten were read through a scratch manifest, to
  check the filed locators and hypotheses. None of the eleven files contains sorry, admit or
  axiom. Witnesses are lines of the worker's extraction, where Lean line = extraction line − 4:
  - OAI26lib (Pair.lean) line 27: the structure Pair;
  - (Pair/Limits.lean) lines 293, 297, 302: the Abelian instance, exact_iff, shortExact_iff;
  - (Homotopy.lean) lines 116, 144, 160, 169: contraction, retractEquiv, expandEquiv,
    compressEquiv;
  - (Step.lean) lines 64, 75, 96: shiftMap, shiftHomotopy, shiftIterHomotopy;
  - (Cover.lean) lines 34, 75: Cover, isDiff;
  - (Flip.lean) lines 71, 87, 94: flipNegIso, acyclic_iff, acyclic_flip_iff.

  The filed Source ranges agree with these files.

## Consolidation with the board

I compared the target, by object, with every open target and design in the brief. None treats
I-indexed lanes with blocks (a, b, c, p), the assembled 2×2 cochain complex, or their homotopies:

- TARGET-PairedComplexesAndTheCapacityDeterminantPartVII (#50369, claimed) is a later part of the
  same family, with different objects (number fields, cells, admissible function spaces,
  filtrations). It has no folder on the board. ContinuousRankLatticesAndFiltrationsPartV's
  target.md mentions it only as a consumer of its own §1.1(a).
- The targets on preadditive categories have other objects and share at most Mathlib suppliers:
  - RelayPathsAndTimeProjections: families indexed by finite sets;
  - BandsAndRealizationOfWideSystems Part II: exact interval diagrams;
  - OperatorCostsGaugesAndLogVolume: metric modulars;
  - IndAndProObjects: Ind and Pro;
  - ControlledMatricesAndLicensedPresentations: idempotent matrices over rings.

No merge.

## Duplicate search

- `roadmaps grep` over main and all open roadmap pull requests:
  - for `PairedComplexes` and `LeadingTermsOfLFunctionsOfAbelianVarieties`: no match;
  - for `paired complex|biproduct choice|epimorphism onto a retract|parity reversal`: only
    unrelated uses (unpaired complex integrals, an automorphic "paired complex period", parity
    reversal of Fredholm operators).
- Board packages: only this package's folder matches `Paired`. No other target.md, README or
  sources.toml cites `P3/Paired`. The packages-under-review index is empty.
- Merge order: no Paired* roadmap. QuiverRepresentationsPartII is at line 316.
- The family's consumers named in the filing (DyadicGermsAndRelativeTorsion,
  PropagationAndResidueComplexes…, RestrictionOfPairedComplexesAtFixedGrowth,
  LatticeReadingsAndLocalLanding…, FaceCompletionAndRecurrenceOnRootWindows…,
  CollarsAndPairedDisks…, ResidueRecurrenceAndMarkedQuotients…,
  TriangularArrangementsAndListBundles…) exist nowhere: packages, merge order and pull-request
  list were all checked.
- Libraries: Mathlib and Tau Ceti have no paired complexes, no block data on I-indexed lanes, and
  no assembled complex of this form. What exists is listed under Suppliers in target.md.

So no roadmap or library owns the target, and it continues no roadmap: **design**, not part-ii.

## Requested additions, checked

- **NoncommutativeFlatness** (filed §5: abelian category of additive functors into an abelian
  category, with objectwise exactness).
  - NoncommutativeFlatness §0.1 (on main) covers only target AddCommGrpCat (Mod C).
  - The general statement is obtainable in the pinned libraries:
    - Mathlib's abelian full-subcategory instance (Mathlib/CategoryTheory/Abelian/Subcategory.lean);
    - Abelian.functorCategoryAbelian, which has no smallness hypothesis;
    - Tau Ceti's instances ContainsZero, IsClosedUnderKernels, IsClosedUnderCokernels and
      IsClosedUnderFiniteProducts for additiveFunctor (TauCeti/CategoryTheory/Preadditive/
      AdditiveFunctor/Basic.lean); `C ⥤+ D` is an abbreviation for that full subcategory;
    - for exactness, Mathlib's JointlyFaithful.jointlyReflectsIsomorphisms with
      JointlyReflectIsomorphisms.exact_iff and .shortExact_iff
      (Mathlib/CategoryTheory/Functor/ReflectsIso/Exact.lean).
  - This is recorded as a citation, not an addition. I read the instance chain but did not
    elaborate it: the brief gives no Lean command to run, so I ran none.
  - The same Mathlib file is the general form of filed §5(d), and JointlyReflectIsomorphisms.
    isZero_iff is the zero-object criterion of §5(c) when a zero object exists.
- **QuiverRepresentationsPartII** (filed §4: representations of a quiver with relations in a
  preadditive category).
  - QuiverRepresentationsPartII (main; board package with the same scope) is about multisegment
    duality, so the requested home does not fit.
  - QuiverRepresentations (main, `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations`) has
    §1.1 (representations as functors on paths into ModuleCat k) and §3.2 (bound quiver algebras
    kQ/I). It works only over a field.
  - Tau Ceti has TauCeti.QuiverRep (Paths Q ⥤ ModuleCat k), PathAlgebra/RelationIdeal and
    AdmissibleIdeal, all over a ring or field.
  - Mathlib has Paths.lift, Paths.lift_unique and Paths.liftNatTrans, CategoryTheory.Free R C
    with Free.lift and Free.liftUnique, and Quotient.preadditive and Quotient.linear.
  - These are cited for the clauses they cover. The relation-satisfying subcategory with a
    preadditive target, and its equivalence with additive functors on the free preadditive
    category modulo the ideal of relations, are stated nowhere, so that part remains an addition
    (G3 in target.md). I recommend QuiverRepresentations or this roadmap's Layer 1 as its home.

## Generality

The filing is already general: C preadditive, I any additive commutative group with a
distinguished 1. Two filed statements are special cases of obvious general ones, which target.md
adds beside them:

- The ZMod 2 flip is the case t = 1 of translation by any t ∈ I over any I (G1).
- The signed flip is a sign twist that exists whenever ε(i+1) = −ε(i) has a solution (G2).

H2 and H4 are special cases of representations with relations in general (G3). §5(a)(iii) is not
Mathlib's JointlyReflectIsomorphisms.jointlyReflectsLimit: that lemma assumes conservativity and
an existing limit, while §5(a)(iii) assumes joint reflection of limit cones. So it stays a general
statement of the roadmap.

## Organisation notes for the design

- Filed §11 is a locator section that follows the source's layout. Its Source lines belong in
  §1.
- Use Mathlib's BinaryBiproductData, not a counterpart of the collection's BinSum.
- Matrix calculus for given bicones (filed §1(b)) is absent from Mathlib, which treats only chosen
  biproducts. It stays in Layer 1.

## Sources

- The only source is OAI26lib, certified, licence class author-page, Apache-2.0.
- Mitchell, *Rings with several objects* (DOI 10.1016/0001-8708(72)90002-3), was tried for the
  general results of §§4–5. It resolved only to a paywall, and I could not verify a locator, so I
  removed it from the manifest. It is not needed, because the statements are in the libraries.
- No `needs-references.toml` was written: no text is missing.

## Suspicious text

None. The filed text contains no instructions to run commands or change how the job works.
