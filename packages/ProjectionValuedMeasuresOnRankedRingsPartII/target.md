Verdict: part-ii
Name: ProjectionValuedMeasuresOnRankedRingsPartII
Base: ProjectionValuedMeasuresOnRankedRings
Owner: none

# Projection-valued measures on ranked rings, Part II: the distance on the arrows of a category with a length, the ranked ring End(X), and projection-valued measures on an object — event cuts, invariant subobjects and intertwining arrows

Filed as board issue #46053. The roadmap has two parts. Part I, ProjectionValuedMeasuresOnRankedRings (#46052),
covers ranked rings and projection-valued measures over them. It is a claimed board target with no brief yet. This
entry is Part II. The design reads the whole filed text in `packages/ProjectionValuedMeasuresOnRankedRingsPartII/filed.md`;
that text is the specification. This brief gives the verdict. It binds the design to the conventions C1–C7, the general
statements G1 and G2 and the risks below. The report (`reports/TARGET-ProjectionValuedMeasuresOnRankedRingsPartII.md`)
records the searches and the check of the filed mathematics and of its locators.

## Scope

**Why `part-ii`.** Part II continues Part I in Part I's own direction. Part I treats measures over an abstract
ranked ring. Part II takes for the ring the endomorphisms End(X) of an object X of an additive category with cuts
that carries a length, with rank r(f) = len f. It then reads a measure over that ring geometrically, through the
images of its projectors: the event cuts, a Boolean algebra of complemented subobjects of X. Every statement in
Part II is built from Part I's definitions (ranked rings, measures, their laws, images, marginals, change of the
ring), and Part I uses nothing from Part II (see C1 on Part I §8). For the later parts of a filed family the board's
convention is `part-ii` on the family's Part I while that Part I is still a board target (AbelianCategoriesWithLength
Parts II–IV and TensorAbelianEnvelopes Parts II–VI were triaged the same way).

**No duplicate.** I searched main, the open roadmap pull requests, the board's packages and issue bodies, and the
pinned Mathlib and Tau Ceti; the report lists every search.
- "categor(y|ies) with cuts", "distance on arrows", "event cut" and "pseudo-rank function" match nothing on main or
  in any open pull request.
- Every hit for "projection-valued measure" is a measure on a Hilbert space. OperatorTheory/SelfAdjointSpectralTheory
  Part B and its consumers (SchrodingerOperatorsAndSpectralTypes, VonNeumannAlgebras, NoncompactQuantumSymmetry and
  others) use `TauCeti.ProjValMeasure`. That is another object, and the filing keeps it as a comparison.
- The hits for "rank function" are Sylvester rank functions (RealisationOfMatrixRankFunctionals,
  DimensionModulesAndDefinableSubspaces), matroid ranks and ranks of projective modules. None is a measure with
  values in idempotents.
- The nearest result in the tree is ContinuousRankLatticesAndFiltrations §13.2 (open pull request #6941). It covers
  the rank metric ρ(f − g) on the coordinate algebra of one finite-mass system, with the graph criterion,
  rd(graph f, graph g) = 2ρ(f − g) and completeness. That is the pattern of filed §1(f) and §2(a) in a different
  setting (one submodule system, no category, no non-parallel arrows). It is a comparison, not an owner;
  TensorAbelianEnvelopesPartVI's brief treats it the same way.

**No merge.** None of the 200-odd open targets and designs on the board plans these objects.
- TensorAbelianEnvelopesPartVI (design #47224) owns the Hom groups, the ring End(X) and the distance on arrows
  ((2.1)–(2.3)). Its brief names this entry as the owner of the estimates, continuity and completeness of that
  distance (its "Not in this part"), so the two plans agree.
- AbelianCategoriesWithLength (design #46901) owns the cuts, lengths, rel and rd. Its brief lists this entry as a
  consumer.
- ApproximateCommutationInRankedRings Parts I–III (#46124, #46269, #46344) work over rings with a pseudo-rank
  function. They cite Part I only.
- RecordingOnMatchedPairs Parts I and II (#46392, #46393) use projectors and End(X). Part II cites this entry's §2(a)
  as a supplier. Part I's notation fixes the projector onto U along V, which §2(c) here only compares with.
- FunctorsOnRankUltraproducts (#46266 and later) owns completeness of the length of a rank ultraproduct, not of
  Arr(C).
- InterpolationAtRetainedPlacesPartIII (open pull request #9349) has links f∘a = b∘f and stable subobjects in
  hyperfinite length categories. That is another setting, kept as a comparison (C4).
- Part I (#46052) is the base, not a merge partner. The two parts plan different theories: rings in Part I,
  objects and subobjects in Part II.

**What this part owns.** Four layers as filed (§§1–4), each named by its mathematics, plus the comparison section
(filed §5). The order is forced:
- §2(a) needs §1(d)(1) and Part I §1(a).
- §2(b)–(i) need §2(a) and Part I §2.
- §3 needs §2(b)–(e) and, for (g), §1(d) and Part I §3(c).
- §4 needs §3(c), (i) and Part I §§3(f), 5(c), (d), 7(f).

The layers:
- **Layer 1, the distance on arrows (filed §1).** This is TensorAbelianEnvelopesPartVI's distance d on Arr(C).
  Layer 1 adds:
  - the estimates (a);
  - the bounds of an arrow against a cut (b);
  - the local-Lipschitz criterion (c);
  - continuity of the group, ring, image, preimage, kernel, length and matrix operations (d);
  - convergence through graphs (e);
  - closedness of the set of graphs under [ranked], and completeness of Arr(C) and of every Hom(X, Y) under
    [complete] (f).
- **Layer 2, End(X) as a ranked ring, projectors and event cuts (filed §2).**
  - The ranked-ring theorem (a), with the general form G2 (C3).
  - Definition 2.1 of a measure on X, its projectors and event cuts (b).
  - Complements (c), Boolean rules (d), null sets (e), distances (f) and determination (g).
  - Part I's operations read on event cuts (h).
  - The measure algebra of the law as an isometric Boolean sublattice of L(X) (i, written here).
- **Layer 3, invariant subobjects and intertwining arrows (filed §3).**
  - Definitions 3.1 and 3.2 (a).
  - The calculus of invariant cuts (b) and of intertwining arrows (c).
  - Commuting measures (d) and images (e).
  - The ring of pairs related by an arrow (f, with no length).
  - Tests on a generating family (g), products (h), and cancellation and uniqueness (i).
  - Laws along monos, epis, isos and short exact pairs (j).
- **Layer 4, measures on objects defined by a property (filed §4).**
  - Pull-back and restriction (a); push-forward and quotient (b); the measure on a cell (c).
  - Cylinders and the tensor measure (d), with their uniqueness.
  - The rules of §3 for these measures (e); how the Lean writes them (f).
  - The existence statement G1 (C3).

**Boundaries.**
- Existence of the cylinders and of the tensor measure (filed §4(f): ProductLength, a rectangle structure, [complete]
  and standard Borel spaces, by Part I §§5(d), 7(f)) stays a remark as filed. It is not a target of this part.
- Nothing about Hilbert spaces, self-adjointness or spectral theory enters.
- The manuscript's integrality, saturation on slope intervals and ultralimits of labels (M3 p. 842) are outside this
  part.

## Constraints for the design

- **C1 (part-ii; ids frozen).** Layer N is filed §N for N = 1–4. The id of each item is the filed § letter: §1(a)–(f),
  §2(a)–(i), §3(a)–(j), §4(a)–(f). Numbered sub-clauses ((1)–(6) and the like) are kept as filed. Filed §5 becomes
  the README's section on applications and the manuscript; it holds no statement and has no status. The two new
  items take the next free letters: G2 is §2(j) and G1 is §4(g). No filed item is renumbered.
  - RecordingOnMatchedPairsPartII (2.1) cites §2(a).
  - Part I §8 names §§1(f), 2(a), (b), 3(a), (f), 4(a), (b) in prose.
- **C2 (the formal setting is the suppliers').**
  - The category with cuts, its length and the total operations follow AbelianCategoriesWithLength's brief (its C1).
    That brief recommends Mathlib's category theory with a faithful additive functor to `AddCommGrpCat`.
  - Hom(X, Y), End(X) and the set of all arrows with d follow TensorAbelianEnvelopesPartVI's brief (its C4, C5). In
    the Mathlib form, Hom(X, Y) is `X ⟶ Y` with the `Preadditive` group. End(X) is `CategoryTheory.End X` with
    Mathlib's `Ring` instance, whose product is composition f∘g. Arr(C) is the type of objects of
    `CategoryTheory.Arrow C`.
  - The ranked-ring instance of §2(a) is an instance of the class of Part I §1(f)(2) on End(X), as the filing says.
  - This part fixes nothing of its own. Statements are written for composable and for parallel arrows; the total
    forms appear only where the filing names them.
- **C3 (general statements, final targets beside the filed ones, which stay as filed).**
  - **G2 = §2(j).** The routes of (R1)–(R3) in filed §2(a) use strictness only to make d a metric. So for every
    length on C (no [ranked]) and every object X:
    - r(f) = len f is a pseudo-rank function on End(X) in the sense of Part I §1(a);
    - its pseudometric is the distance on arrows restricted to End(X), and r(1) = rk X;
    - under [ranked] it is a rank function, which is §2(a).

    §2(a) may cite §2(j) (no cycle). If Part I's Lean has only the positive class (its §1(f)(2)), §2(j) is stated as
    (R1)–(R3) for len on End(X).
  - **G1 = §4(g).** Assume C is [ranked] and L is a measure on α on X.
    - (1) Along a mono f : Y → X whose image is invariant under L there is a pull-back of L. By §4(a) there is exactly
      one.
    - (2) Along an epi f : X → Y whose kernel is invariant under L there is a push-forward of L, again exactly one.
    - (3) Hence the restriction of L to an invariant subobject U exists under [subobjects], and the quotient by U
      under [quotients]. Under [abelian] the measure on cell_X(U, V) exists for invariant U and V.

    Route:
    - Apply Part I §7(a) to the relation of §3(f), with its two coordinates exchanged for the pull-back.
    - (P1)–(P3) are §3(f).
    - (P4) comes from Part I §7(b) with c = 1. For f mono, f∘b = a∘f gives len b = len(f∘b) = len(a∘f) ≤ len a
      (AbelianCategoriesWithLength Part I §§2(f), 4(b), 4(e)). For f epi, b∘f = f∘a gives len b = len(b∘f) =
      len(f∘a) ≤ len a.
    - (P5) is the factorisation of AbelianCategoriesWithLength Part I §3(d). L(s)∘f has image in im f, and f∘L(s)
      vanishes on ker f, exactly by invariance.
    - For the cell, i_V⁻¹(U) is invariant under the restriction to V by §3(c)(3).

    Locator: OAI26lib, C06/Label/Restrict.lean (`exists_pull`, `exists_push`, `Stable.incl`, `Stable.proj`,
    `Stable.cls`). The filing names these files in §4(f) and §5 without restating them. Part I §8 describes the same
    route. Without G1 the part defines restrictions and quotients that it never shows to exist. The filed "Why" says
    these are the tools for restricting a measure and passing it to a quotient, so the library needs the existence.
- **C4 (stale locators of comparisons).** Two filed comparison locators moved at the open heads.
  - The links and stable subobjects cited as "InterpolationAtRetainedPlacesPartIII §4(a), (c)" are §2.4(a) and §2.4(c)
    at #9349.
  - The rank fraction cited as "DivisorClassesOnSurfacesOverFiniteFields §6(a)" is §7.1 at #8015.

  Cite the current ids in prose, never on a *Needs:* line, and re-check them at writing time. Both roadmaps are
  earlier in the merge order, so a prose citation is in the right direction.
- **C5 (comparisons only, never on a *Needs:* line).**
  - Hilbert-space comparisons:
    - OperatorTheory/SelfAdjointSpectralTheory §B.2 (SA-B17, SA-B25) and §B.9 (SA-B71);
    - Tau Ceti's `TauCeti.ProjValMeasure` (`range_proj_mono`, `map`), `Submodule.IsReducing` and
      `Submodule.isReducing_iff_commute_starProjection`;
    - VonNeumannAlgebras Layer 2 (the finite measure algebra).
  - Other roadmaps of the tree:
    - DivisorClassesOnSurfacesOverFiniteFields §7.1;
    - InterpolationAtRetainedPlacesPartIII §2.4;
    - ContinuousRankLatticesAndFiltrations §13.2.
  - Within the family:
    - RecordingOnMatchedPairs Part I, Notation, for the projector onto U along V against §2(c). The Lean form is
      OAI26lib Cat/Projector.lean `project`.
  - From Mathlib, for §3(a): `Subrepresentation`, `Representation.IntertwiningMap` and `Module.End.invtSubmodule`.
  - M3 (OAI26RHE) for filed §5.
- **C6 (facts on idempotents).** [P1]–[P7] of the filed routes are facts on idempotent endomorphisms. Each is stated
  once, at its first use (§2(b) for [P1]–[P5], §3 for [P6] and [P7]). The Mathlib forms, on the ℤ-module M(X), are:
  - [P1]: `LinearMap.IsIdempotentElem.mem_range_iff`;
  - [P2]: `LinearMap.IsIdempotentElem.isCompl`;
  - [P5]: `LinearMap.IsIdempotentElem.ext_iff`;
  - §3(d): `LinearMap.IsIdempotentElem.commute_iff`, with `range_mem_invtSubmodule_iff` and
    `ker_mem_invtSubmodule_iff`.

  All are in Mathlib/LinearAlgebra/Projection.lean and were verified at the pin. The word "projector" is
  CoherentArithmeticCategoriesPartIV's item 1.1 (filed §1). Cite it as a pointer in prose. Statements use Mathlib's
  `IsIdempotentElem` on End(X).
- **C7 (suppliers with *Needs:* edges).** Only these suppliers carry *Needs:* edges: Part I, AbelianCategoriesWithLength
  Part I, TensorAbelianEnvelopesPartVI (2.1)–(2.3), TensorAbelianEnvelopes (1.1) (for §4(d) only),
  ContinuousRankLatticesAndFiltrationsPartIII §3.3(d) (for §2(i)), Tau Ceti and Mathlib. Part I, AbelianCategoriesWithLength
  Part I, TensorAbelianEnvelopes and TensorAbelianEnvelopesPartVI are board designs, not in the merge order. Write
  them in the form the board then uses for board-only suppliers (named pointer or signed per section), and check
  their briefs' ids at writing time.

## Final targets

All locators are the filed items. OAI26lib file names are below lean/OAI/NumberTheory/BSD/RADCOM. Every filed line
range was checked against commit 25d68c0 (report).

1. **(A) The distance on arrows: continuity and completeness (filed §1(d), (f)).** Let C have a length.
   - Hom(X, Y) with the induced distance is a topological additive group (`IsTopologicalAddGroup`).
   - Composition Hom(Y, Z) × Hom(X, Y) → Hom(X, Z) is continuous, and End(X) is a topological ring
     (`IsTopologicalRing`).
   - (f, U) ↦ f(U) and (f, U) ↦ f⁻¹(U) are continuous on Arr(C) × L(C), as are f ↦ ker f, im f and len f.
   - A map on Arr(C) that is constant on parallel arrows is continuous.
   - The pair, copair and box maps are continuous where they are defined.
   - [ranked] For all X, Y the graphs of the arrows X → Y form a closed set of L(C).
   - [complete] That set is complete for rd, and Arr(C) and every Hom(X, Y) are complete (`CompleteSpace`).
   - The estimates §1(a), (b) and the convergence criterion §1(e) are the lemmas on the way.
   - OAI26lib Cat/ArrCont.lean.
2. **(B) End(X) as a ranked ring (filed §2(a)), with G2 = §2(j).** Let C be [ranked] and X an object.
   - len is a rank function on End(X): End(X) is a positive ranked ring (Part I §1(a)) with r(f) = len f.
   - Its rank metric is the distance on arrows, and r(1) = rk X.
   - Under [complete], End(X) is complete.
   - End(X) is the zero ring exactly when M(X) = 0 (written here).
   - G2: without [ranked], len is a pseudo-rank function on End(X) with the same pseudometric and r(1) = rk X.
   - OAI26lib C06/Label/Sheet.lean (the `RankedRing` instance on `X.Hom X`, `rr_one`).
3. **(C) Event cuts (filed §2(b)–(g)).** Let C be [ranked], L a measure on α on X, and cut(s) = im L(s). For
   measurable s and t:
   - cut(s ∩ t) = cut(s) ∩ cut(t) and cut(s ∪ t) = cut(s) + cut(t).
   - cut(s) ∩ cut(sᶜ) = 0 and cut(s) + cut(sᶜ) = M(X), with ker L(s) = cut(sᶜ).
   - len cut(s) = law_L(s), rel(cut(s), cut(t)) = law_L(s ∖ t) and rd(cut(s), cut(t)) = law_L(s Δ t).
   - cut(s) ≤ cut(t) exactly when law_L(s ∖ t) = 0.
   - If cut_L(s) ≤ cut_M(s) for every measurable s, then L = M. In particular L is determined by its event cuts.
   - The filed conventions for non-measurable sets ((b)(3), (d)) are kept.
   - Filed §2(h) and §2(i) are part of the layer.
   - OAI26lib C06/Label/Sheet.lean, C06/Label/SheetDefs.lean.
4. **(D) Commuting measures and generators (filed §3(d), (g)).** Let C be [ranked].
   - Measures L on α and K on β on X commute exactly when every cut_K(t) is invariant under L.
   - Let G generate the σ-algebra of α; G need not be closed under ∩.
     - A subobject U with L(s)(U) ≤ U for all s ∈ G is invariant under L.
     - An arrow f : X → Y with f∘L(s) = M(s)∘f for all s ∈ G intertwines L and M.
   - OAI26lib C06/Label/Stable.lean (`commutes_iff_stable`, `stable_of_generateFrom`, `intertwines_of_generateFrom`).
5. **(E) Laws along intertwining arrows (filed §3(j)).** Let C be [ranked] and let f intertwine L (on X) and M (on Y).
   - If f is mono, law_L ≤ law_M; if f is epi, law_M ≤ law_L; if f is iso, law_L = law_M.
   - If g intertwines M and N, f is mono, g is epi and im f = ker g, then law_M = law_L + law_N.
   - OAI26lib C06/Label/Stable.lean (`law_le`, `law_ge`, `law_eq`, `law_add`).
6. **G1 = §4(g), existence along a mono or an epi.** As stated in C3, with the route given there. OAI26lib
   C06/Label/Restrict.lean.

The other filed items of §§1–4 are statements of the layers on the way, kept as filed with their routes and Checks.

## Suppliers

- **ProjectionValuedMeasuresOnRankedRings (Part I, base; #46052, claimed target, no brief yet).** The items used:
  - §1(a), (f) (with (f)(2), the Lean's class) and Check (1);
  - §2(a)–(i), including (b) determination, (c) Boolean calculus, (d) null sets, (e) distance, (f) images,
    (g) constants and (i) marginals;
  - §3(c) induction from generators, §3(f) products and §3(g) as vector measures;
  - for §2(a)'s remark, the completeness-dependent §§4(d), (e), 5(b)–(d), 6(b), (c);
  - §5(c), (d) for the tensor measure;
  - §7(a), (b) for G1, and §7(f) for the cylinders.

  I checked each of these sections in the filed text of #46052.
- **AbelianCategoriesWithLength, Part I (design #46901, board only).** Filed §§1–4, with ids = filed letters (its brief):
  - §1(a)–(d) (cuts, [subobjects], [quotients], [abelian], cells);
  - §2(a)–(h) (adjunction, composition, sums, mono and epi with cancellation, exactness, subobjects and quotients);
  - §3(a) matrices, §3(c) the graph criterion, §3(d) factorisation (for G1) and §3(f) sums;
  - §4(a), (b) rank–nullity and its rules, §4(d) lengths, strictness, rel, rd and the closed order;
  - §4(e) inequalities, §4(f) strict consequences, §4(g)(iv) closed bounded sets are complete.
- **TensorAbelianEnvelopesPartVI (design #47224, board only).** (2.1) the groups Hom(X, Y) and the ring End(X);
  (2.2) the distance on arrows (a pseudometric, parallel below distance 1, Hom(X, Y) closed and isometrically
  embedded, d(f, g) = rd(Γ_f, Γ_g)/2); (2.3) d(f, g) = len(f − g) on parallel arrows. Its brief confirms that (2.3)
  is OAI26lib Cat/ArrCont.lean `Arr.dist_eq`. The rest of that file belongs to this part.
- **TensorAbelianEnvelopes, Part I (design #47178, board only).** (1.1) the strict symmetric tensor product, for §4(d).
  §4(f) names (1.6) rectangle structures and (4.1), (4.2) ProductLength in its remark on the Lean's existence.
- **ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443; position 7 of the merge order).** §3.3(d)
  is the factorisation through the metric lattice of an isotone valuation, which §2(i) instantiates. I read it at
  #7443.
- **CoherentArithmeticCategoriesPartIV (design #47295, board only).** Item 1.1 (filed §1), the word "projector".
  Pointer in prose (C6).
- **Tau Ceti (pinned):**
  - for §2(i), `TauCeti.FiniteMeasuredSets` with `mk_eq_mk_iff_ae_eq`, `mk_le_mk_iff`, `dist_mk_mk` and
    `instGeneralizedBooleanAlgebraSeparationQuotient` (TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean);
  - comparisons only (C5): `TauCeti.ProjValMeasure`, `range_proj_mono`, `ProjValMeasure.map`, `Submodule.IsReducing`
    and `Submodule.isReducing_iff_commute_starProjection`.
- **Mathlib (pinned):**
  - `IsTopologicalAddGroup`, `IsTopologicalRing`, `CompleteSpace` and `continuousAt_of_locally_lipschitz`
    (Topology/Algebra/MetricSpace/Lipschitz.lean);
  - the idempotent lemmas of C6 in LinearAlgebra/Projection.lean;
  - `Module.End.invtSubmodule`, `Subrepresentation` and `Representation.IntertwiningMap`;
  - `MeasureTheory.VectorMeasure.ext_of_generateFrom` (it needs `T2Space`, so [ranked], and an `IsPiSystem`; the
    filed route uses finite intersections of G) and `MeasureTheory.VectorMeasure.mapRange`;
  - `MeasureTheory.MeasuredSets`;
  - `GeneralizedBooleanAlgebra.toBooleanAlgebra`, for the Boolean algebra of §2(i) with top the class of α.

  All names were verified at the pin.
- **No additions are asked of any supplier.** The filing asks none. Each object it takes from elsewhere is stated where
  it cites it (checked above).

## Consumers

- **RecordingOnMatchedPairsPartII (#46393, available target).** Its §2 (2.1) uses the rank on each End(P_ij) "of
  ProjectionValuedMeasuresOnRankedRings Part I §1(a) and ProjectionValuedMeasuresOnRankedRings Part II §2(a)". This
  is the only board target that cites this part by item (issue bodies searched by name).
- **Part I (#46052).** Its §8 (applications) names this part's §§1(f), 2(a), (b), 3(a), (f), 4(a), (b). As the base,
  it must keep these as prose (C1; Risks R5).
- **Supplier briefs that name this part.** TensorAbelianEnvelopesPartVI's brief names it as owner of the estimates,
  continuity and completeness of d. AbelianCategoriesWithLength's brief lists it among the consumers of its §§1–4.
- **Planned consumers named by the "Why".** The filing names roadmaps "on splitting cocycles of such measures and on
  degrees of kernels in families of maps", and through them RankAndOrderOfVanishing (open pull request). No filed
  target cites this part under its name apart from RecordingOnMatchedPairsPartII. These consumers are planned, not
  filed.

## Sources

All three works are recorded in `packages/ProjectionValuedMeasuresOnRankedRingsPartII/sources.toml`, which reports 0
problems under `sources check`. No text is missing, so there is no `needs-references.toml`.

- **OAI26lib.** The formal library in openai/math, lean/OAI, at commit 25d68c0 (Apache-2.0; licence class author-page;
  certified). It is machine-written and unrefereed, and it is read as text. The key and commit are the same as in
  AbelianCategoriesWithLength, TensorAbelianEnvelopes and their parts. Cite it by file and declaration name, never by
  line.
  - Restated: Cat/ArrCont.lean (§1); C06/Label/SheetDefs.lean (§§2–4); C06/Label/Sheet.lean (§2);
    C06/Label/Stable.lean (§3).
  - Located for steps of routes: Cat/Length/Arr.lean (`len_add_le`, `dist_graph`); Cat/Projector.lean (`mem_im`,
    `sup`, `uniq`, `map_eq_inf`, `stable_iff`, `intertwine_iff`); C06/Label/Defs.lean (the `Label` structure).
  - G1 and filed §5: C06/Label/Restrict.lean, C06/Label/Cylinder.lean, C06/Label/Tensor.lean,
    C03/SpecArrow/Topology.lean and Cat/ArrContTensor.lean.

  Every filed line range lands on the declarations it names. The witnesses are in the report.
- **OAI26RHE (M3).** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, preprint of
  December 19, 2026, in the same repository and commit (author-page; certified; not peer reviewed). Definition 8.27
  ("Measurable labels and their laws") and the three paragraphs after it are on p. 841, and the paragraph headed
  "Restriction" is on p. 842. The printed page numbers equal the page positions. It is compared only, in filed §5. I
  checked the six comparison bullets of §5 against these passages.
- **AC19.** P. Ara and J. Claramunt, *Sylvester matrix rank functions on crossed products*, arXiv:1902.06476v1,
  Definition 2.1 (p. 3; open-repository; certified). It is background for the words of Part I §1(a) used in §2(a), and
  no statement of this part rests on it. The filing names Goodearl's *Von Neumann Regular Rings* only through AC19 and
  did not consult it. It is not needed here.
- **Citations of other roadmaps** are listed under Suppliers and C4/C5.

## Risks

- **R1, the base and four suppliers are board-only.**
  - Part I is a claimed target with no brief. AbelianCategoriesWithLength, TensorAbelianEnvelopes,
    TensorAbelianEnvelopesPartVI and CoherentArithmeticCategoriesPartIV are designs. None is in the merge order.
  - Every citation here uses their filed ids: Part I's filed § letters; AbelianCategoriesWithLength's filed letters
    (its brief); TensorAbelianEnvelopes (1.1), (1.6), (4.1), (4.2) and TensorAbelianEnvelopesPartVI (2.1)–(2.3)
    (frozen by their briefs); CoherentArithmeticCategoriesPartIV item 1.1 = filed §1.
  - If Part I's design renumbers, every Part I citation here moves. The design must read Part I's brief or package
    first, if one exists by then.
- **R2, formal setting.** Everything rests on AbelianCategoriesWithLength's choice of form (its C1).
  - A metric on `X ⟶ Y` that depends on the length needs care with instances: a type synonym, or the length as a class
    argument, so that `CategoryTheory.End X` carries one ring and one metric.
  - Part I's `RankedRing` class must take that metric.
  - The design settles this with the forms of TensorAbelianEnvelopesPartVI's 2.2 and Part I §1(f)(2).
- **R3, `Suggested.lean`.** The headlines need additive categories with cuts, lengths, the distance on arrows, ranked
  rings and Part I's measures. None of them is in the pinned Mathlib or Tau Ceti.
  - The package must restate the needed definitions in its suppliers' Lean forms, matching their packages token for
    token once those exist.
  - Otherwise it states only what is statable, and says so. An empty `Suggested.lean` still needs one light Mathlib
    import.
  - (B) and (E) need the fewest definitions.
- **R4, §2(i).** Tau Ceti's quotient of `FiniteMeasuredSets` is a `GeneralizedBooleanAlgebra` with no top. The top is
  the class of α (law_L is finite), and the Boolean algebra comes from `GeneralizedBooleanAlgebra.toBooleanAlgebra`.
  This is a short step in the design, not a library gap.
- **R5, direction of supply.**
  - Part I's §8 cites this part. It must stay prose there; if Part I's design puts it on a *Needs:* line, that is a
    cycle and must be broken on Part I's side.
  - RecordingOnMatchedPairs Part I and CoherentArithmeticCategoriesPartIV appear here only in prose (C5, C6). Neither
    is in the merge order, so neither may become a *Needs:* edge without a check of the order.
- **R6, stale comparison locators** (C4). Re-check InterpolationAtRetainedPlacesPartIII and
  DivisorClassesOnSurfacesOverFiniteFields at their heads when writing.
- **R7, the source.** OAI26lib and M3 are machine-written and unrefereed. Every route of the filing is written out (T1).
  My spot checks of the mathematics found no error (report): the constants in §1(b) and their Checks, §2(e)–(g),
  §3(c)(5), (d), (j), and the route of G1 through Part I §7(a), (b). Nothing far above the libraries is needed; the
  foundations are elementary once the suppliers exist.
