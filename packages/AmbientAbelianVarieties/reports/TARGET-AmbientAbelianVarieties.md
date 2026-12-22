# Triage report: TARGET-AmbientAbelianVarieties (board issue #42677)

**Verdict: design.** Name: AmbientAbelianVarieties. Base: none.

The target is Part I of a new four-part family. Parts II–IV are the open targets #42678–#42680.
It restates the collection's ShaAV development: projective sets over ℂ, ambient abelian varieties
with conjugation, points and Ш_loc, and the projective-model class. No roadmap, open pull request,
board package or library owns these objects, and TateShafarevichFiniteness on main explicitly
leaves this formulation to another roadmap. Three general final targets are added (G1–G3), and ten
conventions are binding on the design (C1–C10, in target.md).

## What was searched

**Open targets and designs on the board.** All of them were checked by object: by statement and
by the suppliers they name. The bodies of the targets with no board file were read read-only with
`gh issue view`:
- AmbientAbelianVarietiesPartII–IV (#42678–#42680);
- ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719);
- SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741);
- EllipticCurveTorsorPoints II–V (#42644–#42647).

The board files read were those of LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints,
EllipticCurveTorsorPointsPartIII and EllipticCurveEnvironmentsPartII.

What the search found:
- None of them plans projective sets, regular maps on point sets, ambient abelian varieties, the
  chart bridge or the projective model.
- AAV II–IV are later parts of this family. ArcsAndDiscs and SmallSections are consumers.
- The ECTP and ECE families mention only AAV II–III, and only to delimit their own scope.
- SmallSections I §3 (base-point-free families generate, with the bound c·d) is an effective
  refinement of this part's §4(a) consequence. It is not a second owner; this is recorded as C9.
- No sibling restates the collection's Statement/ files, so §9 has a single owner.

**Roadmaps on main and in open pull requests.** I used `roadmaps grep` for these patterns:
- `AmbientAbelianVarieties|ambient abelian`: only unrelated "ambient abelian category" hits.
- `projective set`: GroebnerEliminationAndBezout §4.4–4.5 and AffineMorseLefschetz prose.
- `Segre`: DeligneWeightsAndPurityPartII §4.7, AnalyticToricGeometryPartII and Checks elsewhere.
- `projective Nullstellensatz`: GroebnerEliminationAndBezout §4.4 and CanonicalModelsAndGonality.
- `classical (projective |quasi-projective )?variet`: no match.
- `regular map`: Popescu-type "regular maps", a homonym.
- `main theorem of elimination`: no match.
- `closed points of … projective`: no match.

`roadmaps overlaps AmbientAbelianVarieties` reports that there is no such roadmap on main or in an
open pull request. The board-packages index lists no package under review, and the merge order has
no family entry.

**TateShafarevichFiniteness (on main).** I read its README: Conventions, Layers 1–2, Scope and
ownership, and the supplier contracts. Under "Not planned here" it names "the collection's
formulation of the period bound on 'ambient' complex abelian varieties … a second model of complex
projective abelian varieties beside Tau Ceti's". Its 2.1 Check compares the collection's abelian
statement with predicate (i) in the lowest universe. Its carrier, Tau Ceti `AbelianVariety`, has
the same four fields as the collection's `SAV.AbVar`; C3 makes it the only carrier.

**The suppliers the filed text names.** Each was read where it stands on main:
- AbelianSchemesAndArithmeticModuli §A0.1 (the field adapter `ofAbelianVariety`) and §A2.8(1)
  (projectivity of an abelian scheme over a Noetherian normal base);
- HeightsRationalPointsAndObstructions §1.9 (`abelianHom_primaryExtension` with its
  subvariety-descent API) and §1.0a (native points over field extensions);
- SchemeAndStackFoundations §0.3 (Proj, base change, relative Proj; it says nothing on point
  sets);
- GroebnerEliminationAndBezout §4.4 (`projectiveZeroLocus` and the projective weak
  Nullstellensatz, whose route uses Tau Ceti's coordinate certificate);
- DeligneWeightsAndPurityPartII §4.7, GroupSchemesOverABase §4.6 and SelmerIwasawaCohomology
  §2.12a, all present.

LocalDifferentsThroughEmbeddings is a board design (#43302). Its triage binds the ids 1.1–1.2 to
the filed §§1–2, and it already lists AAV I–IV among its consumers.

**Pinned Mathlib and Tau Ceti.** I searched by object, not only by name.

Named in the filed text and present:
- Mathlib `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `AlgebraicGeometry.pointEquivClosedPoint`
  (AlgClosed/Basic.lean), `closure_closedPoints` (JacobsonSpace.lean) and
  `AlgebraicGeometry.GeometricallyIrreducible`;
- Tau Ceti `TauCeti.exists_eq_projChartEval` (ProjectiveSpectrum/HomogeneousCoordinates.lean);
- Tau Ceti `AlgebraicGeometry.Scheme.baseRingToGlobalSections_bijective_of_geometricallyIntegral`
  (Geometrically/GlobalSections.lean). The filed text omits the namespace `AlgebraicGeometry`.

Found by object search and cited in target.md instead of restated:
- Tau Ceti `AlgebraicGeometry.Proj.segre` and `isClosedImmersion_segre` (ProjectiveSpectrum/Segre.lean):
  the Segre closed immersion over any ring.
- Tau Ceti `AlgebraicGeometry.Proj.isBasis_basicOpen_pos` (FiniteSet.lean).
- Tau Ceti `ProjectiveSpectrum.exists_ne_zero_forall_mem_symmetricAlgebra_iff_of_isClosed`
  (ClosedPoints.lean): closed points of projective space over an algebraically closed field are
  rational.
- Tau Ceti `TauCeti.SchemePointTopology.projPoint`, `exists_projPoint_eq` and
  `projPoint_eq_projPoint_iff` (PointTopology/Scheme/Projective/Space.lean): coordinates of
  K-points of projective space. That file's topology is the analytic chart topology, a homonym
  (C10).
- Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate`
  (RingTheory/MvPolynomial/Homogeneous/ProjectiveNullstellensatz.lean).
- Tau Ceti `Matrix.linearIndependent_row_iff_exists_det_submatrix_ne_zero`
  (LinearAlgebra/Matrix/Rank.lean): the minor test for a finite column set. SmallSections II §11
  uses the infinite case, which stays this roadmap's.
- Tau Ceti `TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology` with `_res`/`_map`
  (ContCohomology/CohomologyComparison.lean): the cocycle model of H¹ in degree one. This makes G3
  reachable.
- Tau Ceti `TauCeti.GlobalNumberFields.Place`, which is finite ⊕ infinite places, as in the
  collection's `SAV.Place`.
- Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, which is LDTE 1.1(d).
- Mathlib `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
  `AlgebraicGeometry.algSpec.fullyFaithful`, `AlgebraicGeometry.IsOpenImmersion.lift` and
  `ContinuousCohomology.tateShafarevich`. The docstring of `tateShafarevich` fixes the module
  A(K̄); the passage to A(K̄_v) is SelmerIwasawaCohomology §2.12a's local comparison (G3).

Not found anywhere:
- a point-set calculus of projective sets with the Zariski topology on points;
- regular maps in the presentation sense;
- the base-point lemma for graded systems of function spaces, and saturation;
- closed projections on point sets;
- identity components of groups with a Noetherian topology (the only identity-component results
  are for group schemes: GroupSchemesOverABase §4.6 and Tau Ceti's Hopf-algebra identity
  component);
- Galois descent of points for general schemes (Tau Ceti has it for Weierstrass curves only,
  EllipticCurve/GaloisDescent.lean).

**(A1) clause by clause** (target.md, Suppliers):
- (i): coordinates of K-points of projective space are cited from Tau Ceti. Equivariance under
  Aut(Ω/k) and normalisation are the addition.
- (ii): nowhere.
- (iii): the basis of Proj and closed points are cited. The statement on X(Ω) is the addition.
- (iv): the closed immersion is Tau Ceti's. The normalised coordinate formula is the addition.
- (v): nowhere.

## Sources

Two keys were added to packages/AmbientAbelianVarieties/sources.toml, both certified
(author-page) and with the same keys and files as in the family's other manifests:
- **OAI26TSF:** paper.pdf at 25d68c0, sha 37b8295c….
  - Lemma 1.3: OAI26TSF line 102, page 3, whose running head is "… 3".
  - The heading of §2: OAI26TSF line 749, on page 16.
  - The sentence fixing projectively normal embeddings: OAI26TSF line 819, on printed p. 17 (the
    running head at line 795).
- **OAI26lib:** keyed by ShaAV/PV/Basic.lean, sha b4f50024….

41 further files were fetched into a scratch manifest, not the package's, so the package keeps
one OAI26lib key:
- all of PV/*, Polar/{Minor, FormsDet}, Poincare/Irreducible;
- AV/*, Smooth/{Tangent, Basic};
- Statement/*;
- Projectivize/{Chart, Coordinates, ChartBridge, Interface, Projectivize};
- Comparator.

None was refused.

Spot checks: file line = extraction line − 4. Each filed locator below agrees.
- PV/Basic.lean: `PV` at file lines 25–36, `forms` 60–61, `top` 68–69, `RegAt` 84–85, `Reg`
  88–89 (filed :21–36, :56–57, :64–65, :80–81, :84–85; the filed ranges start at the docstrings).
- PV/Regular.lean: `regAt_of_fraction` at 120.
- PV/Morphisms.lean: `Presents` at 38, `pull` at 44.
- PV/Basepoint.lean: `eventually_pow_mem` 98, `eventually_forms_le` 111, `eventually_mul_forms_eq`
  133, `Saturated` 274, `eventually_saturated` 281.
- Polar/Minor.lean: `minor_test` 42, `eval_minor_test` 67.
- PV/Proper.lean: `isClosedMap_snd` 75.
- AV/Basic.lean: `act` 43, `Stable` 47 and 64, `Algebraic` 70, `rat_iff` 139, `Defined.up` 224.
- AV/Pivot.lean: `exists_pivots` 23, `exists_fixed_basis` 46.
- AV/Poly.lean: `poly` 64, `poly_gal` 116, `poly_fixed` 123, `poly_coeff` 128.
- AV/Equations.lean: `equations` 64, `cut_equations` 86, `coeff_equations` 100,
  `defined_of_equations` 106, `defined_of_dense` 117, `exists_numberField` 154.
- Statement/Points.lean: `spec_injective` 28, `spec_descent_of_fixed` 50.
- Statement/Restrict.lean: `resZ_conjugate` 46, `resZ_difference` 58, `res_eq` 69, `mem_Sha_iff`
  88, `local_eq_zero_iff` 95.
- Projectivize/Interface.lean: `HasProjectiveModel` 17–20.
- Projectivize/ChartBridge.lean: `ChartBridge` 19–22.

The instance of `HasProjectiveModel` (Projectivize.lean) uses `ChartBridge.exists_chart` with the
global instance, so it takes no class argument, as filed.

Comparator.lean opens with a header from The Formal Conjectures Authors (Apache-2.0) and an
attribution of copied Mathlib source. As filed, it is located only.

No `needs-references.toml` was written: no text is missing.

## Why this verdict

- **Not a duplicate.** Nothing owns the objects, and TateShafarevichFiniteness hands them off
  explicitly.
- **Not a merge.** The family's other parts and its consumers are distinct theories with a single
  direction of supply into them.
- **Not a Part II.** It continues no roadmap; it is the first part of its family.

## Generality

- **G1, Layer 1 over every algebraically closed Ω.** Nothing in §§1–5 uses ℂ beyond algebraic
  closure, and the Nullstellensatz enters only in §4, §5(d) and §5(g). The minor tests are needed
  over arbitrary fields by SmallSections II §11.
- **G2, the projective model over every algebraically closed Ω.** (A1) is already filed in that
  generality.
- **G3, Ш_loc identified with the library's Ш.** The Lean proves only an injection.

The filed ℂ-forms stay final targets under their ids.

## Findings on the filed text for the design

These are recorded as conventions in target.md:
- **Three references to later sections (C4).**
  - §1(e)'s last clause uses §2(a).
  - §2(c) needs §5(a).
  - "Classical forms" (§5) cites (A1) of §10.

  The consumer census shows no citation of §1(e) or §2(c), so they can move without breaking ids.
- **"Abelian subvarieties" (§7)** restates no declaration. Its content is HeightsRationalPointsAndObstructions
  §1.9 plus spreading out (SchemeAndStackFoundations §0.9). It becomes a remark (C7).
- **Two presentations of the same subsets (C3).** A projective set and
  GroebnerEliminationAndBezout's `projectiveZeroLocus` present the same subsets of projective
  space. The design writes the comparison and adds no second notion of zero set.
- **Topology homonym (C10).** Tau Ceti's `SchemePointTopology` is the analytic topology; the
  topology here is Zariski.

The filed Checks were verified by hand:
- ℙ¹: forms_d has dimension d + 1.
- coord_1/coord_0 is regular except at ∞.
- The two points of ℙ¹ are saturated in degrees d ≥ 1 and not in degree 0: the indicator of [1 : 0]
  satisfies the hypothesis with g = coord_0 and g = coord_1, and is not constant.
- ℤ with the cofinite topology.
- {[1 : √2], [1 : −√2]} is cut out by x_1² − 2x_0².
- T([1 : 0], 0) has dimension 1.

No suspicious instructions were found in the filed text or in the fetched files.
