# Report: TARGET-ProjectionValuedMeasuresOnRankedRingsPartII (board issue #46053)

**Verdict:** `part-ii`, name ProjectionValuedMeasuresOnRankedRingsPartII, on the base ProjectionValuedMeasuresOnRankedRings
(Part I, board target #46052, claimed, no brief yet). The brief is `packages/ProjectionValuedMeasuresOnRankedRingsPartII/target.md`.

## What I read

- The whole filed text (`packages/ProjectionValuedMeasuresOnRankedRingsPartII/filed.md`), §§1–5 with routes, Checks,
  Needs, Source lines and the four other fields.
- The filed text of Part I, board issue #46052, read through `gh issue view` (read-only). I checked every Part I section
  this part cites: §1(a), (f) with (f)(2) and Check (1); §2(a)–(i); §3(c), (f), (g); §§4(d), (e), 5(b)–(d), 6(b),
  (c) (Part I's list of the completeness-dependent items); §5(c), (d); §7(a), (b), (f). All exist with the content the
  filing uses.
- The board briefs of the suppliers: AbelianCategoriesWithLength (`packages/AbelianCategoriesWithLength/target.md`, with
  its filed text for §§1–4), TensorAbelianEnvelopesPartVI, TensorAbelianEnvelopes and CoherentArithmeticCategoriesPartIV.
- Open pull-request heads, through `roadmaps show`:
  - ContinuousRankLatticesAndFiltrationsPartIII at #7443 (§3.3);
  - InterpolationAtRetainedPlacesPartIII at #9349 (§2.4);
  - DivisorClassesOnSurfacesOverFiniteFields at #8015 (§7.1);
  - ContinuousRankLatticesAndFiltrations at #6941 (§13.2).
- On main: OperatorTheory/SelfAdjointSpectralTheory (§B.2 at "### B.2 Projection-valued measures", SA-B17, SA-B25,
  §B.9 SA-B71) and VonNeumannAlgebras (Layer 2, the paragraph that asks for the measure algebra of a finite measure with
  metric μ(A△B), before the Layer 3 heading).

## Searches (duplicate, merge, consumers)

- **Board issues** (`gh issue list --search … in:body`, read-only):
  - "ProjectionValuedMeasuresOnRankedRings" matches 6 issues: #46052, #46053, ApproximateCommutationInRankedRings
    I–III (#46124, #46269, #46344) and RecordingOnMatchedPairsPartII (#46393). The three ApproximateCommutation targets
    cite Part I only (§§1(a), (b), (f), 2(a), Check (5)). #46393 cites "ProjectionValuedMeasuresOnRankedRings Part II
    §2(a)" in its §2 (2.1), for the rank on each End(P_ij).
  - "event cut" matches only #46052, #46053 and an unrelated use in GaussianFamiliesOfFlags (#46258).
  - "distance on arrows" matches the TensorAbelianEnvelopes family, RecordingOnMatchedPairsPartII and the two
    projection-valued-measure parts.
  - "projection-valued measure" matches the two parts, the ApproximateCommutation parts and
    StabilityOfCocyclesOnExchangeableArrays (#45984, unitaries of a finite von Neumann algebra; it does not cite this
    roadmap).
  - "C06/Label" matches #46052, #46053 and PositivePrimitiveCategoriesOfDiagrams (#46074). The last restates C06/PP, not
    the Label files.
- **The other family issues**, read for overlapping objects: RecordingOnMatchedPairs I and II, FunctorsOnRankUltraproducts
  I–V, TensorAbelianEnvelopesPartVIII, PositivePrimitiveCategoriesOfDiagrams, TensorCompatibleDegreeExtensions. None
  states the estimates, continuity or completeness of the distance on arrows, End(X) as a ranked ring, event cuts,
  invariance or intertwining of measures.
  - RecordingOnMatchedPairs Part I fixes in its notation the projector onto U along V. Its Lean form is OAI26lib
    Cat/Projector.lean `project`. Filed §2(c) here only notes that L(s) is that projector for U = cut(s), V = cut(sᶜ),
    so the brief keeps it as a prose comparison.
  - FunctorsOnRankUltraproducts Part I (H4) gives completeness of the length of a rank ultraproduct. That is a
    statement about L(C), not about Arr(C).
- **Roadmaps** (`roadmaps grep -i --readme-only`, main and all open heads):
  - "event cut", "pseudo-rank function", "categor(y|ies) with cuts" and "distance on arrows": no match anywhere.
  - "projection-valued measure": 83 lines on main and lines in a few broad pull requests. All of them are measures on
    Hilbert spaces: SelfAdjointSpectralTheory, SchrodingerOperatorsAndSpectralTypes, NoncompactQuantumSymmetry,
    VonNeumannAlgebras, UnboundedOperators, AutomorphicSpectralTheory and others. ContinuousRankLatticesAndFiltrationsPartIII
    says explicitly that it treats none.
  - "intertwin.*measure": automorphic intertwining operators, representation theory and Hilbert spaces only.
  - "Sylvester (matrix )?rank|rank function on|rank metric|ranked ring":
    - Sylvester rank functions (RealisationOfMatrixRankFunctionals #7014, DimensionModulesAndDefinableSubspaces #7645
      and Part II);
    - ranks of modules and matroids;
    - ContinuousRankLatticesAndFiltrations §13.2 (#6941), the rank metric on the coordinate algebra of a finite-mass
      system, with rd(graph f, graph g) = 2ρ(f − g) and completeness. This is the closest analogue of filed §1(f) and
      §2(a). It lives in another setting (one submodule system, no category, no non-parallel arrows), so it is a
      comparison only. TensorAbelianEnvelopesPartVI's brief reached the same conclusion.
- **The board's lists:**
  - `board-packages-index.txt` holds no package for either part, nor for ApproximateCommutation, RecordingOnMatchedPairs
    or FunctorsOnRankUltraproducts.
  - `open-pull-requests.md` holds none of AbelianCategoriesWithLength, TensorAbelianEnvelopes or
    CoherentArithmeticCategories. It does hold ContinuousRankLatticesAndFiltrations I–IV, InterpolationAtRetainedPlaces
    I–V and DivisorClassesOnSurfacesOverFiniteFields I–III.
  - `merge-order/ORDER.txt` places ContinuousRankLatticesAndFiltrationsPartIII at 7, DivisorClassesOnSurfacesOverFiniteFields
    at 549 and InterpolationAtRetainedPlacesPartIII at 657. The board designs and both parts are absent.

**Conclusion.** There is no owner and no overlapping open target or design. TensorAbelianEnvelopesPartVI's brief already
assigns the estimates, continuity and completeness of d to this part, and AbelianCategoriesWithLength's brief lists it as
a consumer. So the verdict is not `duplicate` and not `merge-into`. The part continues Part I in its own direction, and
Part I's own text calls it Part II, so the verdict is `part-ii`.

## Library checks (pinned Mathlib and Tau Ceti)

**Mathlib.** All verified at the pin:
- `IsTopologicalAddGroup` (Topology/Algebra/Group/Defs.lean) and `IsTopologicalRing` (Topology/Algebra/Ring/Basic.lean);
- `continuousAt_of_locally_lipschitz` (Topology/Algebra/MetricSpace/Lipschitz.lean);
- in LinearAlgebra/Projection.lean: `LinearMap.IsIdempotentElem.mem_range_iff`, `IsIdempotentElem.isCompl`,
  `IsIdempotentElem.ext_iff`, and, in namespace `LinearMap.IsIdempotentElem`, `commute_iff`,
  `range_mem_invtSubmodule_iff` and `ker_mem_invtSubmodule_iff`. `commute_iff` says that an idempotent commutes with T
  exactly when its range and kernel lie in `Module.End.invtSubmodule T`, which is the known form of filed §3(d);
- `Module.End.invtSubmodule` (Algebra/Module/Submodule/Invariant.lean);
- `Subrepresentation` (RepresentationTheory/Subrepresentation.lean) and `Representation.IntertwiningMap`
  (RepresentationTheory/Intertwining.lean);
- `MeasureTheory.VectorMeasure.ext_of_generateFrom`, which asks `T2Space` and `IsPiSystem` of the generating family, and
  `MeasureTheory.VectorMeasure.mapRange`;
- `MeasureTheory.MeasuredSets`;
- `GeneralizedBooleanAlgebra.toBooleanAlgebra`, which needs `OrderTop`.

**Tau Ceti.**
- `TauCeti.FiniteMeasuredSets` comes with `mk_eq_mk_iff_ae_eq`, `mk_le_mk_iff`, `dist_mk_mk` and
  `instGeneralizedBooleanAlgebraSeparationQuotient`. The separation quotient is a generalized Boolean algebra with no
  top instance. For filed §2(i) the top is the class of α, since law_L is finite (brief, R4).
- `TauCeti.ProjValMeasure` with `range_proj_mono` and `ProjValMeasure.map`; `Submodule.IsReducing` and
  `Submodule.isReducing_iff_commute_starProjection` (Analysis/InnerProductSpace/InvariantSubspace.lean). These are
  comparisons only.

Neither library has additive categories with cuts, lengths, a distance on arrows, ranked rings, or measures with values
in idempotents. The filing asks no supplier for an addition.

## Stale locators found

- "InterpolationAtRetainedPlacesPartIII §4(a), (c)": at #9349 the links f∘a = b∘f are §2.4(a), and stable subobjects
  with the pull-back along an injective arrow are §2.4(c). The roadmap works in hyperfinite length categories, so this
  is a comparison only.
- "DivisorClassesOnSurfacesOverFiniteFields §6(a)": at #8015 the rank fraction rk D/dim V is §7.1; §6 is "The planar
  input".
- Both appear in the filing only as comparisons. The brief (C4) asks the design to cite the current ids in prose.

## Locator checks of the sources

The OAI26lib files were read through the sources service at commit 25d68c0. In the service's extraction a file line N
is extraction line N + 4. The witnesses below are extraction lines, and each lands on the declaration the filed range
names.

**Cat/ArrCont.lean** (the manifest's key file). Filed 20–29, 31–71, 73–117, 119–124, 126–142, 144–172, 158–161,
174–178, 181–209, 211–219, 223–234, 236–253, 255–270 and 273–275 all match. Witnesses, all "OAI26lib line N":

| Declaration | Line |
|---|---|
| `dist_eq` | 24 |
| `dist_zero` | 28 |
| `dist_comp_right_le` | 35 |
| `dist_sub_le` | 72 |
| `gap_le_dist` (private) | 77 |
| `dist_comap_le_add` | 119 |
| `continuous_of_dist_bound` | 123 |
| `cont2` | 130 |
| `continuous_comp` | 145 |
| `contcut` | 148 |
| `continuous_of_par` | 162 |
| `ContinuousLen` instance | 176 |
| `continuous_src` | 178 |
| `cont_pairAux` | 185 |
| `continuous_plus` | 211 |
| `tendsto_iff` | 215 |
| `Ob.isClosed_isGraph` | 227 |
| `Ob.isComplete_isGraph` | 236 |
| `CompleteSpace` on Arr | 240 |
| `CompleteSpace` on Hom | 255 |
| `ContinuousAdd` on Hom | 259 |
| `IsTopologicalRing` on `X.Hom X` | 274 |
| `Ob.Hom.dist_zero` | 277 |

**C06/Label/SheetDefs.lean.** Matches filed 22–25 (definition), 28–35 (§3(a)), 49–68, 70–83 (§4(a)–(d)), 38–47 and
101–153 (transport along an equality) and 87–99. Witnesses:

| Declaration | Line |
|---|---|
| `proj` | 26 |
| `Stable` | 32 |
| `Intertwines` | 37 |
| `pull` | 54 |
| `tensor` | 86 |

**C06/Label/Sheet.lean.** Matches filed 24–31, 35–51, 66–91, 93–106, 108–121, 123–134, 148–165, 136–146, 167–181,
185–204, 206–213 and 215–259. Witnesses:

| Declaration | Line |
|---|---|
| `RankedRing (X.Hom X)` instance | 45 |
| `rr_one` | 41 |
| `mem_cut` | 81 |
| `cut_le_iff` | 140 |
| `dist_cut` | 198 |
| `ext_cut_le` | 210 |
| `cut_const` | 261 |

**C06/Label/Stable.lean.** Matches filed 25–31, 43–78, 67–72, 80–85, 92–130, 134–140, 145–163, 167–175, 179–193,
198–217, 222–242, 250–271, 277–293, 295–310, 312–338, 340–364 and 368–374. Witnesses:

| Declaration | Line |
|---|---|
| `stable_bot` | 29 |
| `commutes_iff_stable` | 149 |
| `stable_of_generateFrom` | 202 |
| `cancel_mono` | 281 |
| `law_le` | 344 |
| `law_add` | 359 |
| `isClosed_stable` | 372 |

**The other files:**
- Cat/Projector.lean, filed 60–140 and 140–181: `on_im` at line 64, `uniq` at line 140, `intertwine_iff` at line 172.
- Cat/Length/Arr.lean, filed 34–52: `len_neg` at line 38, `dist_graph` at line 56.
- C06/Label/Restrict.lean (for G1): `exists_pull` at line 33, `exists_push` at line 51, `Stable.incl` at line 131,
  `Stable.proj` at line 186, `Stable.cls` at line 225.

**M3 (OAI26RHE).**
- The page marker for p. 841 is OAI26RHE line 42704, and the running head on line 42705 prints 841.
- Definition 8.27 is at line 42729. The paragraphs on event cuts, completeness and the four joint pieces follow at
  42735–42747. The page-842 marker is line 42756, and the paragraph headed "Restriction" is at line 42774.
- Each of the six comparison bullets of filed §5 matches these passages (read for comparison only; nothing copied).

**AC19.** Definition 2.1 is at AC19 line 146, on page 3 (the page marker is at line 105).

**Manifest.** The manifest records OAI26lib, OAI26RHE and AC19, and `sources check` reports 0 problems. No text is
missing, and no `needs-references.toml` was written.

## Mathematical spot checks

- §1(b), image bound. rel(f(U), V) = rel(U_X, f⁻¹(V)) follows from rank–nullity on U and on U ∩ f⁻¹(V), using
  ker f ≤ f⁻¹(V). The constants in Check (2) are right. For f = (x, 0) and g = (0, x) on k², f − g has rank 1 and the
  two images are the axes, at rd = 1 + 1 = 2.
- §1(d)(3). Arrows at distance less than 1 are parallel, so a map that is constant on parallel arrows is locally
  constant, hence continuous.
- §2(a).
  - (R1)–(R3) hold without strictness; strictness only makes d a metric. That is the basis of G2.
  - id_X = 0 exactly when M(X) = 0, because M is faithful.
- §2(e)–(g).
  - rel(cut s, cut t) = law(s) − law(s ∩ t) = law(s ∖ t).
  - Determination: from cut_L ≤ cut_M on all measurable sets, the complements give ker L(s) ≤ ker M(s), and [P5] then
    gives L(s) = M(s).
- §2, Check (3). For L = δ₀ on {0, 1, 2} with the σ-algebra {∅, {0}, {1, 2}, α}, the set {0, 1} is not measurable,
  so its cut is 0. The larger set must therefore be measurable in §2(d).
- §3(c)(5). If f(x) ∈ cut_M(s), then f(x − L(s)x) = 0, so x lies in cut_L(s) + ker f; the converse is clear.
- §3(d). This is `LinearMap.IsIdempotentElem.commute_iff` applied with ker K(t) = cut_K(tᶜ). Cuts of non-measurable
  sets are 0 and invariant.
- §3(j). Take an exact pair f mono, g epi with im f = ker g. Rank–nullity for g at cut_M(s) uses g(cut_M(s)) = cut_N(s)
  and cut_M(s) ∩ im f = f(cut_L(s)), which has length law_L(s).
- **G1.** This is Part I §7(a) applied to {(a, b) : f∘b = a∘f} (the pull-back along a mono with invariant image) or
  {(a, b) : f∘a = b∘f} (the push-forward along an epi with invariant kernel).
  - (P1)–(P3) are filed §3(f).
  - (P4) is Part I §7(b) with c = 1, through len b = len(f∘b) ≤ len a for the mono and len b = len(b∘f) ≤ len a for
    the epi (AbelianCategoriesWithLength Part I §§2(f), 4(b), 4(e)).
  - (P5) is the factorisation of AbelianCategoriesWithLength Part I §3(d), whose hypotheses are exactly the invariance.
  - This is also what Part I §8 says the collection does, and it is the content of OAI26lib Restrict.lean
    `exists_pull` and `exists_push`.
- I found no error in the filed statements.

## Why the two general statements

- **G2 (§2(j)).** The filed §2(a) asks [ranked] only to make the rank positive. For every length, len on End(X) is a
  pseudo-rank function in the sense of Part I §1(a), by the filed routes of (R1)–(R3). This is the general statement,
  and §2(a) is its positive case.
- **G1 (§4(g)).** The filed §4 defines restrictions, quotients, cells and tensor factors with their uniqueness, and
  states no existence. Existence along a mono or an epi follows from Part I's headline (E) (§7(a), (b)) and the
  factorisation of AbelianCategoriesWithLength in a few lines. The filed "Why" presents these as the tools for
  restricting a measure and passing it to a quotient. So the library needs the existence. The filed §4 stays as filed.
- Existence of the cylinders and of the tensor measure needs ProductLength, rectangle structures, [complete] and standard
  Borel spaces. It stays a remark (brief, Scope "Boundaries").

## Suspicious text

None of the issue bodies, briefs, READMEs or fetched files contained instructions addressed to me.
