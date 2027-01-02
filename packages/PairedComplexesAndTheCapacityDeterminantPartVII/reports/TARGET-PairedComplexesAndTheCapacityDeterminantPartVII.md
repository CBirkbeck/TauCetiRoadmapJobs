# Triage report: TARGET-PairedComplexesAndTheCapacityDeterminantPartVII (board issue #50369)

## Verdict

`design`, name PairedComplexesAndTheCapacityDeterminantPartVII (kept as filed), no base, no owner.
The brief is `packages/PairedComplexesAndTheCapacityDeterminantPartVII/target.md`, and the
manifest is `packages/PairedComplexesAndTheCapacityDeterminantPartVII/sources.toml` (two entries, 0
problems under `sources check`). No text is missing, so no `needs-references.toml` was written.

In short:
- Not `part-ii`: the base named by the suffix, Part I (#50368), is an unrelated claimed target, and
  this part uses nothing of it.
- Not `duplicate`: nothing owns the stock, survey or scope vocabulary.
- Not `merge-into`: only §§20–21 overlap EntropyTopologiesAndProbes (#50364), which becomes a
  supplier.
- Several filed items, including two requested additions, turn out to be already stated, so the
  brief records them as citations.

## Inputs read

- The whole filed text, `packages/PairedComplexesAndTheCapacityDeterminantPartVII/filed.md` (235
  lines, §§1–23), and the issue title of #50369 ("part VII: defines elementary functions of cells,
  finite-level admissible function spaces, weights, stocks, surveys, test sites and scopes").
- The full texts of the board issues #50364 (EntropyTopologiesAndProbes), #50366 (IndAndProObjects)
  and #50368 (PairedComplexesAndTheCapacityDeterminant, Part I), read with `gh issue view`. The
  triage files of ContinuousRankLatticesAndFiltrationsPartV, BandsAndRealizationOfWideSystems,
  AbelianCategoriesWithLength, TensorAbelianEnvelopes and SimultaneousArithmeticRealization on the
  board.
- The merge order, the open-pull-request list (162 names) and the board packages index (empty: no
  package under review). A board issue search for "Paired Complexes Capacity Determinant" found
  only #50368 and #50369, so Parts II–VI are filed nowhere.

## Board (consolidation)

Every open target and design in the job's list was compared by object. The relevant ones:

- **EntropyTopologiesAndProbes (#50364, claimed, filed first).**
  - Its §§1–3 define probe kits (K1)–(K6), the loss (L1)–(L3) and saturation (S1), (S2).
  - Its §4 defines the cost, §6 the entropy topology J_P, §7(b) the reduced sheaves, §14
    ent(X) = H(⊤, 0), and §16 the real dimensions (D1)–(D5) with λ(f) = δY − δX + δZ(f) and the
    probe P_δ.
  - Its Scope says Part II treats weighted ultrapowers and shows them saturated (Part II §3 (2)).
  - LAU/Site.lean `TestSite` (OAI26lib, Laurent/Site.lean lines 35–98) has exactly these fields:
    nonempty Homs, terminal, products with pairing, the silent ideal, fibers with monic ι, lifting
    and `quiet_unitFiber`, loss with `loss_iso`, `loss_comp`, `loss_pair`, `tails` and `cone`, J
    with `cover`. It adds the functor X to nonempty compact Hausdorff totally disconnected spaces
    (lines 89–98).
  - `TestSite.cost`, `Reduced` and `entropy` (lines 108–118) are ET §4, §7(b) and §14.
  - LAU/Dimensioned.lean `QuietSource` (lines 14–40) is a probe kit presented by a coreflection
    (ET §1(e)) with an ET §16 real dimension, and `Builds` (lines 47–61) is an ultrapower.
  - So §§20(a), (b) and 21 overlap ET, and ET is the owner. The other 21 sections share nothing with
    ET, so the target is not narrower than ET and a merge would be wrong. Recorded as a supplier
    (brief C6).
- **PairedComplexesAndTheCapacityDeterminant (#50368, claimed).** Paired complexes over a
  preadditive category (collection folder BSD/P3/Paired), their cochain complexes, contractibility,
  expansion and compression, the flip over ℤ/2. None of its objects occurs in §§1–23, and the filing
  names none of its sections. Its "Why it matters" lists 107 consumers, and this part is not among
  the most cited. So this part does not continue it: no `part-ii`, no supplier edge.
- **ContinuousRankLatticesAndFiltrationsPartV (#50362, submitted).**
  - Real filtrations ℛ(K) of a complete lattice (filed §1), levelwise operations (§2), and
    x ∗ y = ⨅_(a+b<c) (x_a ⊔ y_b) (§8, design id 3.8).
  - Filed §12(b)'s sum, the infimum over r + s < t of weak(e)(r) ⊔ weak(f)(s), is that formula, and
    its shifts, rescalings, meets and strict levels are CRLF V's reindexing, levelwise meet and right
    limits.
  - Its brief already names this target as a consumer of its §1(a). It owns a theory that this
    target uses, so it is a supplier, not a merge (brief C5).
- **IndAndProObjects (#50366, claimed).** Its §4(b), (c) state that Ind C, Pro A and IP(A) =
  Ind(Pro A) are abelian. It uses the notation IP. Its §6 holds the ind- and constant embeddings and
  their composites: a supplier for §22 (brief C7).
- **AbelianCategoriesWithLength and TensorAbelianEnvelopes (board designs, blocked).** They treat
  lengths, the rank distance, and strict and complete lengths on additive categories with cuts
  (ACWL §4, with the comparison to Mathlib's abelian categories in §3(g), (h)). TAE Part I treats
  lengths multiplicative on products and products of subobjects as rectangle structures. These are
  near §6 and §5(b), but on another carrier. Recorded as comparisons, not suppliers or merges.
- **Homonyms checked and set aside.**
  - SimultaneousArithmeticRealization (design): "cells, bricks, stocks" are rectangles in another
    geometry.
  - ObstructionToMixing (open PR #9253): §1.2 "hues, shapes", §2.10 "drops and the joint kernel"
    are counts and rides in hyperfinite length categories.
  - The ArithmeticTensorProductFormula family's "Pr/Survey.lean" is HeckeWeil/Flats/Press/Survey.lean,
    another file and object.
  - HeightBoundedTensorPrices and TensorizationAndEdgeCollisions: "sites" there are geometries of
    prices.
  - OperatorCostsGaugesAndLogVolume: gauges on reduced sheaves; it uses ET, not this target.

## Searches (duplicates and owners)

`roadmaps grep` over main and all open roadmap pull requests, case-insensitive. Each pattern is
followed by its result:
- "sensor closure", "plaza", "dimensioned site", "entropy law", "sections conditions", "reach\(S\)",
  "BSDSpec", "SAC/", "StatementsSAC": no match.
- "test site", "certif.*scope", "time cylinder", "admissible function", "survey", "survey of",
  "world over", "\bhues?\b": only unrelated uses (QFT cylinder events, tight spans, bibliography
  "surveys", Belyi certificates).
- "positive dimension function", "dimension function": only BasedRingsAndFusionGradings (FP
  modules, unrelated) and MultitensorFusionGraphs §2.3 (semisimple multifusion categories).
- "base-point-free pencil": CanonicalModelsAndGonality (the classical trick, unrelated).
- "frame torsor": SchemeAndStackFoundations (the library's frame torsor; this target cites
  `AlgebraicGeometry.Scheme.Modules.frameTorsor`).
- "joint kernel", "vanishing conditions", "test labels?", "stock": homonyms only (see Board).
- "valuation distance|metric lattice|lattice valuation|x ⊔ y) − …(x ⊓ y)": found
  ContinuousRankLatticesAndFiltrationsPartIII (#7443). Its Conventions define
  rd(a, b) = val(a ⊔ b) − val(a ⊓ b) for any val, and §2.2(b) proves that rd is a pseudometric for
  an isotone valuation. The nearest owner of §4 and the source of §6's metric facts (brief C4).
- "Poles.lean", "Survey.lean", "Site.lean": only other folders of the collection.

Names of the family: none of LeadingTermsOfLFunctionsOfAbelianVarieties or the eight filed
consumers is on main, in the open-PR list, in the merge order or on the board.
EntropyTopologiesAndProbes and PairedComplexesAndTheCapacityDeterminant are board targets only.

## Library checks

No Lean command is permitted by this brief, so names were checked by grepping the pinned Mathlib and
Tau Ceti for their declarations, with the enclosing namespace read at each hit.

- All 60 nontrivial names in the filing's General inputs exist at the pins. Among them:
  - `AbsoluteValue.Place` (TauCeti/Analysis/AbsoluteValue/Place.lean, the ℚ-standard absolute values,
    matching SAC `Place`);
  - `TauCeti.ExactK0.liftRingHom` (TauCeti/CategoryTheory/GrothendieckGroup/Monoidal/Exact.lean);
  - `Rat.AbsoluteValue.real` (Mathlib/NumberTheory/Ostrowski.lean);
  - `CategoryTheory.Subfunctor.sheafify` (Mathlib/CategoryTheory/Sites/Subsheaf.lean);
  - `CategoryTheory.Ind.yoneda` (Mathlib/CategoryTheory/Limits/Indization/Category.lean);
  - `CategoryTheory.FreeMonoidalCategory.projectObj_listTensor_of` (TauCeti/CategoryTheory/Monoidal/Free/Word.lean);
  - `CategoryTheory.imageSubobject_eq_top_iff_epi` (TauCeti/CategoryTheory/Subobject/Image.lean);
  - `TauCeti.Pro`, `TauCeti.FiniteAddCommGrp` and `Module.Invertible` (Mathlib/RingTheory/PicardGroup.lean);
  - `Module.Grassmannian.map` (Mathlib/RingTheory/Grassmannian.lean).

  The remaining names are basic Mathlib structures (IntermediateField, IsGalois, ShortComplex,
  GrothendieckTopology and so on).
- **§5(a).** The filing says that no owner gives a tensor product of morphisms, but Tau Ceti has
  `TauCeti.listTensor` and `TauCeti.listTensorMap` (TauCeti/CategoryTheory/Monoidal/ListTensor.lean),
  with the same recursion as the collection's `tensorList` and `tensorListMap` (OAI26lib,
  SAC/StatementsSACSections.lean lines 155–162). Recorded as a citation (brief C3).
- **§10, second addition** ("the degree of L as a vector bundle of rank one equals the Euler degree of
  its class"). Stated in Tau Ceti as
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj`
  (TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean, no curve hypothesis), together with
  `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk` (TauCeti/AlgebraicGeometry/LineBundle/Degree.lean).
  Dropped as an addition (A2).
- **§10, first addition.** `Ring.ord` is defined as `Module.length R (R ⧸ span {x})`
  (Mathlib/RingTheory/OrderOfVanishing/Basic.lean), and `Ring.ord_eq_addVal` holds on a discrete
  valuation ring (Mathlib/RingTheory/OrderOfVanishing/Noetherian.lean). With
  `IsLocalRing.length_restrictScalars` (Mathlib/RingTheory/LocalRing/Length.lean) and
  `Module.length_eq_finrank` (Mathlib/RingTheory/Length.lean) these give ord = dim_k at a k-rational
  point. Mathlib's scheme `AlgebraicGeometry.Scheme.ord` is built from `Ring.ordFrac` of the stalk.
  AlgebraicCurves §9.2 states that the completed valuation ring at a rational place is k[[T]].
  Only the arc characterisation and the sum over a finite zero scheme remain as the addition (A2).
- **§1 addition.** Stated in Tau Ceti:
  - the action on absolute values and on places, and preservation of the place below
    (`AbsoluteValue.instMulAction`, `AbsoluteValue.under_smul` in TauCeti/Analysis/AbsoluteValue/Action.lean;
    `AbsoluteValue.Place.instMulAction`, `AbsoluteValue.Place.under_smul` in …/Place.lean);
  - transitivity for a possibly infinite Galois extension in characteristic 0, and existence of
    extensions for L algebraic over ℚ (`AbsoluteValue.Place.exists_smul_eq_of_under_eq`,
    `AbsoluteValue.Place.exists_under_eq` in TauCeti/NumberTheory/NumberField/PlacesOver/ValuationSubring.lean);
  - conjugacy of valuation subrings for any possibly infinite Galois extension
    (`ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois`, TauCeti/RingTheory/Valuation/InfiniteGalois.lean).

  At finite places of number fields: `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`
  (Mathlib/NumberTheory/RamificationInertia/Galois.lean) and `NumberField.FinitePlace.localDegree_def`
  (TauCeti/NumberTheory/NumberField/PlacesOver/Ramification.lean). No topology on places was found
  (grep for a TopologicalSpace instance on places, in TauCeti and Mathlib). The function-field owner
  `TauCeti.Place.ncard_mul_ramificationIdx_mul_relativeDegree_eq_finrank`, named by the filing,
  exists but is for function-field places only. The addition keeps the local-degree formula at every
  place and the profinite topology (A1).
- **§14(a) chain rule.** Only the two-label forms exist
  (`TauCeti.labelEntropy_pair_eq_add`, `TauCeti.conditionalLabelEntropy_pair_eq_add`; grep over
  TauCeti/InformationTheory for chain or sum lemmas). EntropyAndSourceCoding §1.1 and
  ProbabilisticAndMetricNumberTheory §5.1a cite the two-label form. The n-fold form is FT11, derived
  here.

## Locator checks (witness lines of the worker's extractions)

The filed file:line locators were compared with the files read at the head a2bbc6f. Extraction line
= file line + 4. All match:
- **SAC/Poles.lean**: `Level` at OAI26lib line 21 (file 17), `placeMass` line 49, `restrict` line 52,
  `Band`, `Cell`, `Cell.mass` lines 66–86, `poleSpace`, `H`, `Pin` lines 90–103, `Regular` line 109,
  `Admissible` line 115, `Presents`, `lift` lines 130–136, `Weights` lines 144–159.
- **SAC/StatementsSACSections.lean**: `Length` line 26, `size` and `gap` lines 50–52, `Sections` line 96,
  `jointKernel` and `Vanishing` lines 133–148, `tensorList` to `transition` lines 155–180.
- **SAC/StatementsSACSensors.lean**: `Jets` line 26, `Expr` line 36, `probe` line 75, `box` line 82,
  `cylinder` and `Sensor` lines 86–93, `EntropyIneq` line 121, `EntropyLaw` line 133.
- **SAC/StatementsSACStock.lean**: `Stock` line 21, `SensorClosure` line 39.
- **SAC/Pencil.lean**: `Curve` line 26, `ProjectivePoint` line 62, `Pencil` line 83, `zeros` and `deg`
  lines 129–132, `Slot` line 190.
- **Laurent/Survey.lean**: `Trivial` line 34, `Zone` line 50, `World` line 63, `Shape` line 127,
  `reach` line 170, `Survey` line 181, `Nation` lines 201–220 (the standard model of FT15 meets
  every field).
- **Laurent/Site.lean**: see Board.
- **Laurent/Dimensioned.lean**: see Board.
- **Laurent/Plaza.lean**: `Pro` abbreviation at line 40, the formula of `TauCeti.Pro`; `Plaza`
  line 44.
- **Laurent/Rig.lean**: `Chart` line 18, `Rig` line 24.
- **Laurent/Scope.lean**: `Alphabet` line 18, `Scope` line 65, `Scope.Certifies` line 92.

Facts found while checking the mathematics:
- The SAC `Level` asks `IsEmpty (K →+* ℝ)`, which is equivalent to `NumberField.IsTotallyComplex`.
- `placeMass` uses `Nat.card`, so it is 0 on an infinite set, as filed.
- The `Weights.integrals` condition is quantified over every presentation, regular or not, as
  filed §3(ii).
- The categories of §6 and §15 are `C : Type 1` with `SmallCategory` (brief C9).
- Non-vacuity of weights (brief G1): the width as the integral against the cell measure is well
  defined, since the place masses are additive under refinement by transitivity, and H has mass 1
  (ℚ(i) has one infinite place).
- μ and ν exist, because a regular family has p = O(e^(−t/2 − a|t|)) with a > 1/2, so both p and
  e^t·p are integrable.

## Sources

- **OAI26lib** (the same key as in the other packages of this collection): fetched through the
  service from raw.githubusercontent.com/openai/math at a2bbc6f, licence class author-page (authors
  "OpenAI"), certified. Keyed by SAC/Poles.lean. The other ten files were read at the same commit
  into scratch manifests, so the work keeps a single key.
- **Milne-ANT**: J. S. Milne, *Algebraic Number Theory* v3.08, from jmilne.org (the author's page),
  recorded by the service as open-repository, certified. Locators, with printed pages read from the
  running heads:
  - Theorem 3.34 (p. 59; Milne-ANT line 2623, page head "Factorization in extensions 59" at line 2603);
  - Proposition 8.2 (p. 136; line 5929, head "136 8. Global Fields" at line 5922);
  - the paragraph "Decomposition groups" and Proposition 8.10 with its proof (p. 139; lines
    6051–6078, head "Decomposition groups 139" at line 6050), which gives [L_w : K_v] = |G_w| and
    #{w | v} = (G : G_w).
- No manuscript of the collection is needed: the filing cites none, and ET's filing holds the
  manuscript comparisons for probes.

## Suspicious text

None. The filed text and the issues read contain no instruction addressed to the worker.

## What the design must still do

Read the brief's C1–C9, G1–G3, A1, A2 and R1–R8. In particular, §§20–21 are written as imports of
ET, §12(b) as imports of CRLF V, and §22 as imports of IndAndProObjects. The requested additions
shrink to A1(a), (b) at GlobalFields and to the arc characterisation and zero-scheme sum at
AlgebraicCurves.
