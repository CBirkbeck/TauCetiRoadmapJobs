# Report: TARGET-VerticalFluxReduction (board issue #42191)

**Verdict:** design. **Name:** VerticalFluxReduction. **Base:** none. **Owner:** none.

This is Part I of a new three-part family. Parts II and III are #42192 and #42193. The brief is
`packages/VerticalFluxReduction/target.md`. Below are what I searched, what I found, the checks I
made of the filed mathematics, and why each decision was taken.

## Inputs read

- **The filed text.** All of `packages/VerticalFluxReduction/filed.md`: §§1–13, Statuses, Owned
  elsewhere, Notation, Why it matters, Known sources, Licence.
- **Issue texts of later parts and of possible citers** (board repository issues, read-only):
  - VerticalFluxReductionPartII and PartIII (#42192, #42193);
  - ExtractionOfGaussianFlagsPartIV (#42166) and PartVI (#42168);
  - RestrictionToSynchronizedIntervals I–VIII (#42327–#42334);
  - InternalWeakCurves I–II (#42777, #42778);
  - and, to look for citations, the other open targets with no board file:
    SmallSectionsOnAmbientAbelianVarieties, ArcsAndDiscs, AmbientAbelianVarieties,
    EllipticCurveTorsorPoints, EllipticCurveEnvironments II–III, LocalDifferentsThroughEmbeddings.
- **Triage briefs and filed texts on the board** for the suppliers and neighbours:
  - HyperfiniteLengthCategories I–VI;
  - GlobalAndLocalRegisters I–V;
  - ExtractionOfGaussianFlags I–III;
  - ExtractionOfGaussianFlagsPartIV's brief at its board PR #43194 (head 35de752);
  - DimensionModulesAndDefinableSubspaces I–II and ContinuousRankLatticesAndFiltrations I–IV;
  - RestrictionSpacesOfStations, InterpolationAtRetainedPlaces, ObstructionToMixing,
    SimultaneousNearMinimizers.
- **Roadmap READMEs at their pull-request heads**, through `roadmaps show`:
  - DimensionModulesAndDefinableSubspaces (#7645, 0d7b62c);
  - its Part II (#7646, da570eb);
  - ContinuousRankLatticesAndFiltrationsPartIII (#7443, 941929c).
- **The merge order:** CRLF-III is at position 7, DM at 11, DM-II at 13. No HLC, GLR or EGF part
  is in the order yet.

## Searches (consolidation, duplication)

**By library file.** I compared the 34 files the filing restates with every filed text on the board
and with the issue texts above. I used /usr/bin/grep on the file names Integer, Scalar, MatrixZ,
ActZ, Little*, Spell*, Travel, Splice, Tail, SectorOps, Envelope, Viewlift, Pavilion, Fares, Shine,
IncGraph, Plate and PlateBuild.
- Only VerticalFluxReductionPartII and PartIII name them, as Part I's.
- I listed the folder `EllipticRank/HX` at commit 25d68c0 through the GitHub contents API (30 files).
  The 9 files this part does not restate are owned elsewhere:
  - Tel, HSum, Peel, Advance and Journey: HyperfiniteLengthCategoriesPartIII's brief;
  - Matrix and Biprod: ExtractionOfGaussianFlags §1;
  - Lucid and ZoneImage: RestrictionSpacesOfStations §13 (its filed text).
- No file is restated twice.

**By mathematical object.**
- *Strictification.* /usr/bin/grep over all board `target.md` and `filed.md`.
  - HyperfiniteLengthCategoriesPartIII's filed §4 cites M2 Lemma 7.16 only as a difference: the
    Lean has no quotient category. It states no strictification.
  - GlobalAndLocalRegistersPartII's brief says "the strictification motor is VerticalFluxReduction
    Part I's".
  - `roadmaps grep -i strictif` (main and 452 open pull requests): hits only in bicategory,
    ∞-category and DG contexts (DiagrammaticCoherence, DGAInfinity, AccessibleInfinityCategories,
    AdelicAlgebraicGroups, AdicEtaleGeometry, AlgebraicModuliForArithmeticGeometry). These are
    strictification of coherence data, another object.
- *Serre quotients and length categories.* `roadmaps grep` for "Serre quotient" and "length
  category": abelian-category Serre quotients and Gabriel's length categories (AdicEtaleGeometry,
  AInfCohomology, RealizationAndSimpleMindedCollections, …). These are not length categories at a
  scale and not plates.
- *Hyperintegers, hyperfinite sums.* "hyperinteger": no match. "hyperfinite": hyperfinite von
  Neumann algebras only. The moderate hyperintegers are HyperfiniteLengthCategoriesPartII's (board).
- *Isotone valuations, rank–nullity, length functions.*
  - `roadmaps grep` hits: ContinuousRankLatticesAndFiltrationsPartIII, PartIV,
    LogVolumesOfLabelledMatricesAndTheirModelsPartII, DimensionModulesAndDefinableSubspaces,
    ArakelovDegrees…, LatticeSystems…, RealisationOfMatrixRankFunctionals, and the Lyndon length
    functions of FreeGroupsAndLimitGroups (another object).
  - None states a monotone function with the rank–nullity split on a strict calculus (G1 below).
- *Subquotient presentations (§5(c)).* "correspondence theorem" hits are about spectral sequences,
  groups and Hall algebras. HyperfiniteLengthCategoriesPartVI §14(a) is the case of one sector,
  handled by citation (brief, C3).
- *Integer matrices and scalars.*
  - ExtractionOfGaussianFlags §1 (filed text and brief) has powers and matrices of maps, but no
    moderate integers or scalars.
  - InterpolationAtRetainedPlacesPartIII's integer tables act on its hall, another object (its
    brief, C6(c): `Matrix.compAlgEquiv`).
- *Libraries.* Neither pinned library has length categories, plates, markets or motors.
  - Mathlib has the finite-dimensional facts used by the standard forms (names in the brief, each
    found by grep in the pinned tree with its namespace).
  - Tau Ceti has `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean), a single inequality.

**Conclusion.** No open target or design plans the same theory, so there is no merge. No roadmap or
library owns it, so it is not a duplicate. It applies GlobalAndLocalRegistersPartII to a new
object rather than continuing it, so the verdict is `design`, as for the first parts of the
sibling families (ExtractionOfGaussianFlags, GlobalAndLocalRegisters, ObstructionToMixing).

## Who cites this part (C1)

Extracted from the issue texts with /usr/bin/grep for "Part I §", "VFR-I §" and
"VerticalFluxReduction §":
- VerticalFluxReductionPartII: §§1, 1(c)–(d), 3, 4, 4(a), 4(b), 4(b)–(c), 4(c), 5(a), 6(a)–(b),
  7(c), 13.
- VerticalFluxReductionPartIII: §§1–2, 1(c)–(d), 2(a), 2(c), 5, 5(a), 5(b)–(c), 5(d), 7,
  7(a)–(c), 13.
- RestrictionToSynchronizedIntervalsPartIII (#42329):
  - §§1, 1(b), 3;
  - its own addition (g) to DimensionModulesAndDefinableSubspaces §4.6, written "after the clause
    (f) on length functions that VFR-I §10 adds there".

  So the letter (f) of G1 is fixed.
- RestrictionToSynchronizedIntervalsPartVII (#42333): §3.
- RestrictionToSynchronizedIntervalsPartVIII (#42334): §§3, 13.
- No board `filed.md` other than this one names VerticalFluxReduction. The supplier briefs
  (HLC I–III, VI; GLR-II; EGF-I) list this part as a consumer.

## Checks of the filed text against the library (OAI26lib, commit 25d68c0)

**Fetches.** I fetched 38 files through the sources service: Plate.lean into the package manifest
(key OAI26lib), and the other 37 into scratch manifests, one per file. A file line L is extraction
line L + 4.
- I read the line of every filed declaration locator, 97 in all. Each holds the declaration the
  filing names, for example:
  - `HX/Plate`: structure Plate at line 20, structure Strict at 58, def Theorem at 73;
  - `HX/Scalar`: integer_constant at 25, scalar at 71, scalar_mul at 109;
  - `HX/Tail`: before at 25, sum_before at 35, tail at 58, fragment at 62, tail_plus at 84,
    fragment_pi at 98;
  - `PlateBuild/Head`: price at 75, scope at 78, price_merge at 116;
  - `PlateBuild/Currency`: motor at 71;
  - `PlateBuild/Distance`: zone_le at 82, zone_inf at 107;
  - `PlateBuild/Done`: strict at 69, build at 94;
  - `Flux/Main`: reduction at 16, whose hypotheses are Plate.Theorem and Solver;
  - `Flux/Predict`: prediction at 36;
  - `Flux/Target`: Theorem at 54;
  - `Flux/Solver`: Solver at 12.
- No file contains `sorry` or an `axiom`.
- **§7(a)–(c) against `HX/Plate`.** The fields of Plate are exactly the filed axioms. Tight is closed
  under ⊓, ⊔, images, preimages and ψ_W⁻¹ of products. The length is legal, ℓ(⊥) = 0, monotone,
  modular and split. Browse is legal, with the enumeration property. The fields of Strict are
  exactly the filed (b): K at D with sig(D), pass, legal, dim, meets, images, onto. Theorem is "∀ p,
  Nonempty p.Strict".
- `PlateBuild/Done` defines exportZone with `.choose` and a default for non-tight input. The brief's
  C5 keeps that choice inside the existence proof.

## Checks of the mathematics

Each was done by hand. The routes are the filing's unless noted.
- **§7(d) and G2.** If φ keeps ⊓, then a ≤ b gives φ(a) = φ(a ⊓ b) ≤ φ(b), so φ is monotone.
  - If φ(a) ≤ φ(b), then φ(a ⊓ b) = φ(a) ⊓ φ(b) = φ(a), so ℓ(a ⊓ b) = ℓ(a). Conversely, if
    ℓ(a ⊓ b) = ℓ(a), then φ(a ⊓ b) ≤ φ(a) with equal w, so they are equal by strictness.
  - Joins: φ(a) ⊔ φ(b) ≤ φ(a ⊔ b), and w(φ(a) ⊔ φ(b)) = ℓ(a) + ℓ(b) − ℓ(a ⊓ b) = ℓ(a ⊔ b) by
    modularity of w and ℓ; so they are equal by strictness.
  - 2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = (ℓ(a) − ℓ(a ⊓ b)) + (ℓ(b) − ℓ(a ⊓ b)), a sum of two terms ≥ 0, and Γ
    is torsion-free.

  Nothing in the route uses the length category, so G2 holds for lattices, as stated.
- **G1, the addition (length functions).** All checked:
  - t = 1 gives ℓ(A ∩ ker 1) = 0 with A ∩ ker 1 = ⊥;
  - direct sums: two splits along the projections;
  - modularity: (1 | 1) maps A ⊕ A′ onto A ⊔ A′ with kernel the antidiagonal of A ⊓ A′, which the
    first projection maps injectively onto A ⊓ A′;
  - (P6): split of A ∩ t⁻¹B with t(A ∩ t⁻¹B) = tA ⊓ B, then modularity;
  - contraction: ℓ(B′) − ℓ(B) − (ℓ(tA ⊔ B′) − ℓ(tA ⊔ B)), and monotonicity;
  - codimension: ℓ(A ⊔ A′) ≤ ℓ(⊤).

  I read DM §§1.1, 2.1, 2.4, 3.1–3.4, 4.1–4.6 at the head 0d7b62c. §3.4(b)–(c) gives the images,
  kernels, tA ∩ s⁻¹C = t(A ∩ (st)⁻¹C) and tA + B = tA ⊔ B that the route uses, and §4.6 has
  clauses (a)–(e).
- **Comparisons of the Dictionary.**
  - DM §1.1 (P0)–(P6) read as filed; the (P6) route of the Dictionary checked.
  - DM-II §10.1(a): Â = Â′ exactly when d(A, A′) = 0.
  - DM-II §13.2: vol(w) = vol([k; p]) − vol(k), as the filing says.
- **The Classification of §7(d).**
  - CRLF-III §3.3 (at #7443) is the separation quotient for real val.
  - ExtractionOfGaussianFlagsPartIV §12's addition A2 (CRLF-III new §3.4 in that brief) is the
    Γ-valued quotient modulo a convex subgroup.
  - HyperfiniteLengthCategoriesPartIII's C4 reads CRLF-III §§2.1, 2.2(a)–(f), (h), (i), 2.3,
    3.1(a)–(b), 3.2 in Γ, but not §3.3; the filing says so.
  - Neither CRLF-III §3.3(d) (φ monotone, real values) nor A2 states G2.
- **§4(a)–(b).**
  - Travel is the rank distance, and sorting is CRLF-III §2.2(e).
  - The splice formula holds: dim(U ⊓ f⁻¹V) = dim ker(f|U) + dim(f(U) ⊓ V), then modularity.
  - The first clause of §10(a) is CRLF-III §2.2(f) at V ≤ W, read in R_D (the brief's optional
    citation).
- **§5(a)–(c).**
  - tl(a, b) = mass(a) − mass(a ⊓ b) = mass(a ⊔ b) − mass(b).
  - dim obj(through(a, b)) = D(b.lo, a.hi) ≤ D(b.lo, a.lo) ≤ tl(b, a).
  - The envelope Galois insertion holds, with env(x ⊔ y) = env(x) ⊔ env(y) because sums of product
    subobjects are componentwise.
  - up(down W) = up(⊥) ⊔ (up(⊤) ⊓ W).
  - Both commuting-square rules hold, the first through q′⁻¹(q′S) = S ⊔ ker q′, the second through
    the injectivity of i′.
- **§4(c) and G3.** HyperfiniteLengthCategoriesPartII §13(a) (filed text) states the telescoping for
  any legal predecessor map of an internal strict total order. So sum_before and the tail
  identities hold for every such order, not only the transferred `WellOrderingRel`.
- **§10(d).** sol(l, g ⊔ {c}) = sol ⊓ ker scan(l, x), and split along scan gives
  height(g ⊔ {c}) = height(g) + ℓ(reach).
- **§13(a), the toll.** With F′ on range R and E′ on its complement:
  - the cross is c(F.g) + c(E.g) + ℓ(flag F ⊔ flag E), by §10(d), the separation of §11(b) and the
    invariance under plug;
  - c(full(F, eye A)) = c(F.g) + ℓ(flag F);
  - so toll = ℓ(flag E ⊔ flag F) − ℓ(flag F), which is ℓ(E) − ℓ(E ⊓ F) by modularity, as filed.
- **The Check of §7.** If every cut is tight and ℓ = dim, the length axioms are modularity and
  rank–nullity. The enumeration axiom is not claimed by the Check, and the brief does not add it.

No mathematical error found. Found: the homonyms of C6, among them "flag" for a tight cut against
the family's flags, and D for both a scale and the leakage. Also the `build/main.tex` locators,
replaced in C2.

## Sources

- I fetched OAI26TSF (M2) and OAI26BSD (M1) through the sources service from the authors'
  repository openai/math at commit 25d68c0 (`author-page`, certified), with the same sha256 as the
  sibling packages. OAI26lib is keyed by `EllipticRank/HX/Plate.lean`.
- Printed numbers and pages, from the extractions (page marker N carries the running head N in
  both PDFs):
  - M2 Definition 7.15 and Lemma 7.16 "Strictification": OAI26TSF lines 6777, 6780, page 137;
  - M2 §12.2: line 16454, p. 330;
  - M2 Definition 12.6 "Tight cuts and flux": line 16577, p. 333;
  - M2 Definition 12.7 "The interval category": line 16615, p. 334;
  - M2, the paragraph "The quotient by objects of flux zero": line 16675, p. 335;
  - M1 Definition 3.66 "Coarsening and strictification": OAI26BSD line 4475, p. 91.

  In these places the filed main.tex labels agree with the printed numbers.
- The manifest check (`manifest_text_problems`) returns no problem.
- No text is missing, so `needs-references.toml` is not written.

## Decisions and reasons (summary)

- **design, Part I of a new family.** Reasons are under Searches above.
- **C1.** Keep the filed ids. Five targets cite them, and the letter (f) of G1 is fixed by
  RestrictionToSynchronizedIntervalsPartIII.
- **C3.** Two filed citations reach consumers or comparisons:
  - the Classification of §7(d) cites ExtractionOfGaussianFlagsPartIV §12;
  - §5(c) restates the sector case of HyperfiniteLengthCategoriesPartVI §14(a).

  The first becomes a comparison citing CRLF-III §3.4 (A2), and the second a citation, so no Needs
  edge points to a later roadmap.
- **G1.** It stays the filed addition to DM §4.6(f). It is general and correct, and it is used only
  as a comparison.
- **G2.** The lattice form of §7(d) is general, correct, and not stated in CRLF-III or in A2. It
  gives the acceptance test something statable at the pins.
- **G3.** The library's choices are made parameters, as the gate requires for `.choose`.

## Suspicious text

None. The issue texts and fetched files contain no instruction addressed to the reader.
