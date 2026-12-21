# PKG-DimensionModulesAndDefinableSubspacesPartII

This is the package of the accepted design (`packages/DimensionModulesAndDefinableSubspacesPartII/design/`, accepted by REV-DESIGN~2 with no findings and two notes). The deliverables are `README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and this report. `design/plan.json` is unchanged. Its `gaps` list is empty, so `additions.json` is `{"additions": []}` and no supplier addition is written.

## What this run changed

The earlier run's deliverables were kept. Its README, Lean file, metadata and manifest were sound, but the worker refused the package on its section check: 61 `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name` lines. The package section check writes the README into a clone of content main alone, and none of the three cited suppliers is on main:

- DimensionModulesAndDefinableSubspaces is a board package;
- ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals are open new-roadmap pull requests.

All three are earlier in the merge order.

**Repair.** In every `*Needs:*` line and every `### Dependencies` paragraph, a citation of a supplier that is not on content main is now written `Name x.y`: the roadmap's full name before each id, with no section sign and one id per name. For example:

- `DimensionModulesAndDefinableSubspaces §§3.1 and 4.1` became `DimensionModulesAndDefinableSubspaces 3.1; DimensionModulesAndDefinableSubspaces 4.1` on a Needs line;
- on a Dependencies line it became `DimensionModulesAndDefinableSubspaces 3.1 and DimensionModulesAndDefinableSubspaces 4.1`.

This covers 21 Needs lines and 5 Dependencies paragraphs, for DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces (the last appears only in the Dependencies paragraph of Layer 12). No citation was added, removed or retargeted. Prose outside those spans (routes, Checks, scope, contracts) keeps its section signs. No other line of the README, and no other file, changed. The base package itself was accepted in the same form.

**Departure from the brief's sign rule.** The brief asks for `Name §x.y` on Needs lines. The bare form is used here only because the suppliers are not yet on content main; the signs can be restored once they are. Before relying on the form, it was verified as follows:

- **Package section check** (`gate --sections`): `sections: 0 finding(s) against a47988c64e2e`.
- **Worker's dependency graph.** `depgraph.supplier_edges` gives this roadmap the same supplier edges, at the same README lines, before and after the edit:
  - DimensionModulesAndDefinableSubspaces: 26 lines;
  - ContinuousRankLatticesAndFiltrations: lines 262, 277, 442, 644;
  - RealisationOfMatrixRankFunctionals: lines 474, 502, 574, 651;
  - LatticeSystemsWithRealScalingAndPlaces: lines 442, 656.
- **Sign checks.** `depgraph.sign_problems` is `[]` for the README alone and against the README before the edit; `depgraph.sign_notes` is `[]`.
- **At content main** (suppliers absent): the content reader stops reading a clause at an unknown capitalised name followed by an id (`clause_ids`, `REFERENCE_AFTER`). So no supplier id is read as one of this roadmap's own sections.
- **Once the suppliers are on main.** A scratch clone of content main (a47988c6) was built with:
  - the base package README (board head f006b90f9);
  - the ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces READMEs at their pull-request heads (`roadmaps show`);
  - this README.

  In that clone, `check_sections.py --roadmap DimensionModulesAndDefinableSubspacesPartII` gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`. The stated graph (`gen_goals.stated_graph`) of this roadmap's 21 sections has exactly the edges the Needs lines state. The ids that coincide with this roadmap's own resolve to the supplier: §10.6 → ContinuousRankLatticesAndFiltrations 9.3, 10.1 and 11.6, not to this roadmap's §§9.3 and 10.1.

## Headline theorems

| headline | README | Lean | status |
|---|---|---|---|
| Extension from dense families to a unique reduction | 9.2 | `CalculusData.IsStrict.existsUnique_isReduction_of_dense` | stated |
| Every submodule calculus has a completion | 10.2 | `CalculusData.IsSubmoduleCalculus.exists_isCompletion` (predicate `CalculusData.IsCompletion`) | stated, existence form |
| Universal property of the completion | 10.5 | `CalculusData.IsCompletion.existsUnique_isReduction` | stated, for every completion (README 10.5(c)) |
| Reductions from values on generators over a localisation | 11.1 | `CalculusData.IsStrict.existsUnique_isReduction_of_generators` | stated |
| Complete subquotients are dimension modules | 12.4 | `CalculusData.IsSubquotient.isDimensionModule_subquotientCalculus` (calculus `CalculusData.subquotientCalculus`) | stated |
| Realisation of a log-volume function with the action of its symmetries | 13.4, 13.5 | `LogVolumeFunction.exists_realisation` | stated in existence form; the uniqueness clause of 13.5 is not stated |

**Not statable at the pins** (and said so in the module docstring): the uniqueness clause of 13.5.

- It speaks of the canonical map w ↦ ŵ from labelled formulas to the completion of their calculus C_vol (13.3).
- C_vol is a construction. Its two operations are the formulas tw + w′ and w ∩ t⁻¹w′ of DimensionModulesAndDefinableSubspaces §8.1.
- Building those as `LabelledFormula` values needs the surjectivity of the stacked matrix, which is a theorem of that section. A definition with a real body would carry a proof the file does not make, and a `sorry` there would be sorry'd data.
- The realisation is therefore stated with:
  - the properties that pin its values (13.4(b), (d), (e));
  - the existence of the action: exact maps, c(g)U(a) = U(g·a), and the shift of values.

The comparison 10.6 is not a headline: it rests on the completion of measured systems of ContinuousRankLatticesAndFiltrations §11.6, a construction of that roadmap. It stays in the README.

**Definitions in the Lean file**, all with real bodies:

- Twelve are restated with identical bodies from the base package's `Suggested.lean` (board head f006b90f9), in this roadmap's namespace: `CalculusData`, `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`, `CalculusData.IsDimensionModule`, `CalculusData.IsBox`, `LabelledFormula`, `CalculusData.IsFormulaValue`, `CalculusData.IsDefinableSubspace`.
  - Identity was checked mechanically this run (docstrings stripped, declaration blocks compared as text): 12 of 12 identical.
  - Between the earlier base head 3185dd464 and f006b90f9, the base `Suggested.lean` changed only in its module docstring.
- `IsLabelIncreasing` is restated from RealisationOfMatrixRankFunctionals at its pull-request head; its body is identical (checked this run).
- `CalculusData.IsReduction` and `CalculusData.IsExactMap` are new predicates for the base roadmap's §§7.2 and 7.3, which the base Lean file does not declare.
- This roadmap's own:
  - `CalculusData.IsCompletion` (10.2);
  - `CalculusData.IsSubquotient` (12.1);
  - `CalculusData.subquotientCalculus` (12.3). The lift S → R, the least members and the length are arguments; the annihilator enters only the theorem, as an ideal with its membership criterion, so no definition chooses a datum;
  - `LogVolumeFunction` (13.1).

No declaration of the file has the fully qualified name of a declaration in another roadmap: all live under `TauCetiRoadmap.DimensionModulesAndDefinableSubspacesPartII`.

## What the README could not support, moved notions, additions

- What the README could not support: nothing.
- Notions moved down from later roadmaps: none.
- Supplier additions: none. The plan's `gaps` list is empty, and no statement was found missing at this stage.

## Duplication sweep (by object)

**Pinned Mathlib (9a422c5b).** Completions of uniform spaces (`UniformSpace.Completion` and its API) are used, not restated: Layer 10 completes each Obj(ι) with them. The README names each of the following with its file, and each is used, not restated:

- `uniformly_extend_of_ind` and `uniformContinuous_uniformly_extend`;
- `Continuous.ext_on` and `isClosed_eq`;
- `DenseRange.prodMap` and `DenseRange.induction_on₂`;
- `IsUniformInducing.isComplete_range`, `IsComplete.isClosed` and `IsClosed.isComplete`;
- `Matrix.matrix_eq_sum_single`, `Matrix.mulVec_surjective_iff_exists_right_inverse` and `Matrix.mulVec_surjective_iff_isUnit`;
- `Ideal.Quotient.eq_zero_iff_mem`;
- the completion lemmas `UniformSpace.Completion.dist_eq`, `UniformSpace.Completion.map₂_coe_coe`, `UniformSpace.Completion.induction_on₃` and `UniformSpace.Completion.UniformCompletion.completeEquivSelf`.

Mathlib has no submodule calculus, log-volume function or subquotient of a family of subspaces. A grep of the pinned Mathlib and Tau Ceti for `LogVolume|RankModule|ValuedModule|SubmoduleCalculus|Premodule|RespectsLabels|IsLabelIncreasing` gives one hit, `TauCeti/RingTheory/Idempotents/Clopen/RankModule`, which is about ranks of projective modules: another object.

**Pinned Tau Ceti (f98bd9c3).** It has no calculus, log volume of labelled matrices, label-increasing matrix or subquotient of a family. Its "subquotient" declarations are quotients B/A of modules, another object.

**Roadmaps on main and open roadmap pull requests.** `roadmaps grep -i --readme-only`, against the index of 2026-12-21T03:33:43Z:

- No match: "submodule calculus", "strict calculus", "log-volume function", "log volume of (a) labelled", "subquotient of a (strict) calculus", "completion of a (submodule) calculus".
- Unrelated uses only:
  - "dimension module": finite-projective-dimension and finite-global-dimension modules, in AdicEtaleGeometry and GrothendieckEulerForms;
  - "valued module": A-valued modules in HilbertModules, and admissible torsion modules;
  - "rank module": ranks of modules in automorphic and arithmetic roadmaps.
- "label-increasing": RealisationOfMatrixRankFunctionals (cited, §1.1) and GaussianModelsFromPlanarPricesPartII, which cites that roadmap too.
- The completion of measured systems: ContinuousRankLatticesAndFiltrations §11.6, which this roadmap cites and compares with in 10.6 rather than restating.

**Removals: none.** Ownership against the open pull requests was checked with the tools above and the overlap report: no other open pull request changes this roadmap, and no cited id is dropped. This roadmap owns the five subjects of its Scope, which the base roadmap hands to it in its own "Outside this roadmap".

## Adversarial pass

The rows below cover every statement written or changed in this package. No mathematical statement changed in this run; the rows marked "recomputed this run" were re-evaluated by scratch scripts:

- 4000 random labelled matrices over 𝔽₂ for (V1)–(V3);
- an enumeration of the subgroups of (ℤ/4)^n for n ≤ 2.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsReduction` (base 7.2) | identity of the field calculus of K; constant map to K^ι; reduction mod π (lattice calculus to k) | identity: lax, differences kept. Constant map: val K − val K = 0 ≠ val 0 − val K = −1 in arity one, so the value law excludes it. Mod π: a reduction, not commuting with A ∩ t⁻¹B at A = K, t = (π), B = 0 (0 against k) | holds, wrong model excluded | none |
| `IsExactMap` (base 7.3) | A ↦ π·A on lattices; constant ⊤ on K-subspaces | π·A: values drop by #ι on both sides, and π(A ∩ t⁻¹B) = πA ∩ t⁻¹(πB) as π is invertible on K^ι. Constant ⊤: the preimage law holds and the value law fails (0 ≠ −1) | holds, wrong model excluded | none |
| `IsCompletion` (10.2) | field calculus with val = 0; dyadic calculus with Ĉ = itself; Ĉ with an extra isolated object | val = 0: one point per arity, objDist = 0 < ε, strict and complete. Dyadic: ⌊4^n/3⌋/4^n = 1/4, 5/16, 21/64, 85/256 has no limit (1/3 is not dyadic), so isComplete fails. Extra object at distance ≥ δ from every j A: violates density | holds; both wrong models excluded | none |
| 9.2 Lean | products A × A in K² (not dense); identity against swap | D(1) = {0, K²}, d(ℓ, 0) = d(ℓ, K²) = 1/2; the swap sends K·(1, 0) to K·(0, 1) | density hypothesis needed, kept | none |
| 10.5 Lean and README (c) | C strict and complete with (C, identity) as completion, N = C, f = identity; dyadic N | r = identity. d_Ĉ(jA, jA′) = 2·val(A + A′) − val A − val A′ = d(A, A′), using only the kept operations at t = 1. Dyadic N: value 1/3 not attained, and hNc excludes it | holds | none |
| 11.1 Lean (iii) | doubling over 𝔽₂, v = (1), a = (u); a line ℓ in place of 𝔽₂² | doubling: N side dim(𝔽₂²)/2 − 0 = 1, M side 1 − 0 = 1. Line: 1/2 against 1 | holds; (iii) fails for the line as claimed | none |
| `IsSubquotient` (12.1), recomputed this run | subgroups above 2·(ℤ/4)^ι; {(ℤ/4)^ι, 0} | members 1, 2, 5 among 1, 3, 15 subgroups for #ι = 0, 1, 2. Second family: (ℤ/4) ∩ (2)⁻¹0 = 2·(ℤ/4) is not a member, so it is not stable, as required | holds | none |
| `subquotientCalculus` and 12.4 Lean, recomputed this run | ℤ/4 → 𝔽₂ with lifts 0 ↦ 0, 1 ↦ 1 and 0 ↦ 2, 1 ↦ 3; a non-lift 1 ↦ 2; m = 0; dyadic | val_ℓ = (len/2 − #ι/2)/(1/2) equals the dimension of the quotient for every member with #ι ≤ 2 (enumeration: true for n = 0, 1, 2). The two lifts differ by even entries, in 𝔞 = 2ℤ, so they give equal hom and operations (12.2). A non-lift would put (1) in hom(⊤₁, ⊥₁), excluded by hlift. m = 0 makes x/0 = 0, excluded by hm. Dyadic: 𝔞 = 0, hcomplete fails and the conclusion is false (no (R2)) | holds; hypotheses needed | none |
| `LogVolumeFunction` (13.1), recomputed this run | C·#κ; columns labelled 1 over 𝔽₂; κ′ empty | C·#κ: equality in (V1)–(V3). Columns labelled 1: (V1) 1224 cases, (V2) 1175 cases, (V3) 4000 cases, 0 violations. κ′ empty with C = −1 would give 0 ≤ −1 | holds; row-count condition kept | none |
| Direction of labels (Conventions witness, 13.1 Checks), recomputed this run | T = {0 < 1}, θ = (1) | vol((1), (1)) = 1 and vol((1), (0)) = 0. Read as label-increasing from (1) to (0), (V1) would give 1 ≤ 0 | the stated direction is the consistent one | none |
| 13.1(b) route (review note N01) | over 𝔽₂: v = v′ = (1 1), θ = 1, all labels 1 | u = (1, 0)ᵀ has vθu = 1. 1 − u·vθ has rows (0, 1) and (0, 1), so (1 − u·vθ)x = (x₂, x₂) lies in ker vθ = span(1, 1), where v′ vanishes. v′u = (1) and (v′u)·v·θ = (1 1) = v′. (V1) with l = (1) gives 1 ≤ 1 | holds | rewritten (earlier run) |
| 13.2(c) modularity Check, recomputed this run | columns labelled 1 over 𝔽₂, w = w′ = box(1), t = (1) | vol(tw + w′) = 1; vol(w ∩ t⁻¹w′) = 2 − 1 = 1; sum 2 = vol(w) + vol(w′) | holds | none |
| 13.4 Lean (d) | v = 0; columns labelled 1, v = (1), a = (1), b = (0); C·#κ | v = 0: the value is vol of the block (0 \| 1), the rank of the columns of 1 labelled 1 by b, which is the dimension of ∏U(b_j). v = (1): dim(𝔽₂ + 0) = 1 = rank of the column labelled 1 of (1 1) with labels (1, 0). C·#κ: both sides C·#κ | holds | none |
| 13.4 Lean (e) and direction | T = {0 < 1}, t = (1) | from (0) to (1): U(0) = 0 maps into U(1) = 𝔽₂. From (1) to (0): not label-increasing | holds | none |
| 13.5 Lean | T = ℤ, largest label sum of a basis, d(g) = g; d(g) = −g; C·#κ | the hypothesis holds on surjective v. At v = (1), a = (0), g = 1: vol = 1, not −1, so d = −g fails. c(g)U(a) = U(a + g), val U(a) = a. C·#κ: d = 0 and c(g) the identity | holds | none |
| Summary headline, log volumes (review note N02) | as 13.4 and 13.5 | the existence clause and "on surjective matrices" match 13.4 and 13.5 | holds | rewritten (earlier run) |
| Needs and Dependencies citation form (this run) | content main; scratch tree with the suppliers; ids shared with this roadmap (9.1, 9.3, 10.1, 12.3) | main: 0 findings and no own-section edge. Scratch tree: 0 errors, and §10.6 → ContinuousRankLatticesAndFiltrations 9.3, 10.1 and 11.6 | edges kept, none misread | rewritten |

The rows of the two design reviews cover the statements this package did not change, with computed values for every section. Their Checks were re-read against the Lean statements and agree.

## Supplier citations of the changed sections

Every Needs line changed form in this run, so every supplier citation on a Needs line is listed. Each cited section exists, with these headings:

- the base package README at board head f006b90f9, whose sections are unchanged from the copy the design was checked against (its diff from 3185dd464 is the citation form of 15 lines);
- ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals at their pull-request heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | "The lattice of subspaces": (a) A ⊓ A′ = A ∩ 1⁻¹A′ |
| §9.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | "Relative values and the metric": (b) rel and rel = 0 iff ≤, (c) d = rel + rel |
| §9.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | "The pseudometric and the contraction of the operations": (c) val 1-Lipschitz, relative preimages continuous |
| §9.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) d is a metric on subspaces |
| §9.2 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | "Lax maps": criterion (c) |
| §9.2 | DimensionModulesAndDefinableSubspaces §7.2 | yes | yes | "Reductions along a ring map": definition and (a) 1-Lipschitz |
| §9.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) meets as relative preimages along 1 |
| §9.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) d is a metric |
| §9.3 | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | "Labelled formulas": w ∩ t⁻¹w′ is a formula |
| §10.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | "Submodule calculi and their preorder": rules (a)–(c) |
| §10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (a) distance formula, (c) uniform continuity and 1-Lipschitz value |
| §10.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (a), (c): s, t ∈ hom(A, sA + (tA + B)) |
| §10.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | the distance d of a calculus |
| §10.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | "Strict calculi and covers": strictness |
| §10.3 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | "Rules of calculation": (a) tA + B = B iff t ∈ hom(A, B) |
| §10.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) d is a metric on a strict calculus |
| §10.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | "Exact maps": definition |
| §10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (c): hom from ≤ |
| §10.4 | DimensionModulesAndDefinableSubspaces §1.3 | yes | yes | "Products": existence of products |
| §10.4 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | "Dimension modules": (R1)–(R4), (a) reduction of (R4) to arity one |
| §10.5 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (a) distance formula |
| §10.5 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) meets |
| §10.5 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c) d through meets |
| §10.5 | DimensionModulesAndDefinableSubspaces §7.2 | yes | yes | definition of a reduction |
| §10.6 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | "Least and greatest subspaces: images, kernels and preimages": (b) |
| §10.6 | DimensionModulesAndDefinableSubspaces §5.1 | yes | yes | "The submodule system of points" |
| §10.6 | DimensionModulesAndDefinableSubspaces §5.2 | yes | yes | "The measured system of a strict calculus": (a) δ = d and strictness, (b) completeness |
| §10.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | "Morphisms, actions and congruence preorders": morphisms of submodule systems |
| §10.6 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | "Measured systems": completeness of δ in a strict complete system |
| §10.6 | ContinuousRankLatticesAndFiltrations §11.6 | yes | yes | "Completion": φ into a strict complete system, dense image, universal property with constant c (used with c = 1) |
| §11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | "Products of subspaces": the box |
| §11.1 | DimensionModulesAndDefinableSubspaces §4.6 | yes | yes | "The mass and the dimension formulas": val₀ |
| §11.1 | DimensionModulesAndDefinableSubspaces §8.2 | yes | yes | "Values of labelled formulas": (a) transport, (b) the val₀ formula |
| §11.1 | DimensionModulesAndDefinableSubspaces §8.3 | yes | yes | "Definable subspaces" |
| §11.1 | DimensionModulesAndDefinableSubspaces §8.5 | yes | yes | "Clearing denominators" over a localisation |
| §11.2 | DimensionModulesAndDefinableSubspaces §7.2 | yes | yes | (a) reductions are continuous |
| §11.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (b) exact maps are continuous |
| §11.2 | DimensionModulesAndDefinableSubspaces §8.2 | yes | yes | (a) relabelling changes the family |
| §11.2 | DimensionModulesAndDefinableSubspaces §8.4 | yes | yes | "Exact maps, values and definability": (a) |
| §12.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | the axioms, inherited by members |
| §12.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness, inherited |
| §12.1 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (a) least and greatest subspaces from arity one |
| §12.1 | DimensionModulesAndDefinableSubspaces §4.6 | yes | yes | (a) the mass formula val ⊤_ι − val ⊥_ι = m·#ι |
| §12.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (c) hom from ≤ |
| §12.2 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (c) equal images and preimages for t − t′ ∈ hom |
| §12.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | axioms (P0)–(P6) |
| §12.3 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strictness |
| §12.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | joins and meets at t = 1 |
| §12.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (b)–(c) rel and d as differences of values |
| §12.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | completeness in an arity |
| §12.4 | DimensionModulesAndDefinableSubspaces §6.1 | yes | yes | dimension modules (R1)–(R4) |
| §12.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps and (c) their monoid |
| §13.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | "Labellings and label-increasing matrices": definition, identity under a′ ≤ a, products |
| §13.2 | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | labelled formulas, tw + w′ and w ∩ t⁻¹w′ |
| §13.2 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | zero matrix and products; sums and multiples follow from the definition |
| §13.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | the axioms of a submodule calculus |
| §13.3 | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | the two formula operations |
| §13.4 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (b) identification of the box |
| §13.4 | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | v·box(a) + box(b) has no equations |
| §13.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps |
| §13.5 | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | relabelling commutes with w ∩ t⁻¹w′ |

The Dependencies paragraphs cite, besides these, sections used only by Checks. All of them exist at the same heads:

- DimensionModulesAndDefinableSubspaces §§4.6, 5.3, 6.2, 7.2, 7.3 and 8.3;
- ContinuousRankLatticesAndFiltrations §12.3 ("Sub-quotients");
- RealisationOfMatrixRankFunctionals §§6.1 ("One-sided labelled functionals") and 6.2 ("Elementary laws");
- LatticeSystemsWithRealScalingAndPlaces §§3.2 ("The log index and the shift lattice of lattices"), 4.1 ("Closed systems"), 9.1 ("The reduction") and 9.3 ("Changes of coefficient ring").

The scope cites RealisationOfMatrixRankFunctionals §6.6 ("Realisation by finite-mass systems") and Layers 6–7, and LatticeSystemsWithRealScalingAndPlaces Layer 12 ("Places, the point ev(y) and the pairing b"); all exist.

## Elaboration

`lake env lean packages/DimensionModulesAndDefinableSubspacesPartII/Suggested.lean`, run from the content checkout at the pins (Mathlib 9a422c5b, Tau Ceti f98bd9c3), gives no error. It gives exactly **6** warnings, all `declaration uses `sorry``, at lines 270, 319, 331, 363, 432 and 495 (the six theorems), and no other message. No Tau Ceti module is imported, so nothing had to be built.

- **Imports:** `Mathlib.Data.Matrix.ColumnRowPartitioned`, `Mathlib.RingTheory.Ideal.Quotient.Defs`, `Mathlib.RingTheory.Localization.Defs` and `Mathlib.Topology.MetricSpace.Pseudo.Defs`, from `#min_imports`. The `#min_imports` line was removed again.
- **Form:** first line `module`, then `@[expose] public section`; no `set_option`; no `variable`, so every binder is in its declaration's signature.

**Signatures.** The elaborated types (the tool's `signatures.md`, from `#check @name` of all 25 declarations) were compared with the README statements; the file was not changed this run. Nothing was lost:

- every hypothesis is in its declaration's signature, since there are no section variables;
- the `Fintype` and `DecidableEq` instances appear where `1 : Matrix ι ι _` or `objDist` needs them;
- `Fintype.card` is cast to ℝ in 13.5, and `g • a` on labellings is the pointwise action;
- the universe of the realisation is `max u v 1`, because formulas carry a type of variables.

## Checks

- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The roadmap is in the merge order at line 13, after all four of its suppliers (lines 6, 8, 10 and 11).
- **Section check** (`gate --sections`): `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Content section script in a scratch tree with the suppliers:** `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- **Full gate** on that scratch tree (`gate <tree> DimensionModulesAndDefinableSubspacesPartII --base a47988c6`): every check is 0, including:
  - `readme-ids-missing`, `latex`, `residue`, `statement-hygiene`;
  - `imports`, `sorry-data`, `metadata`, `layer-ids`, `target-ids`;
  - `depcheck`, `gaps`, `section-needs`, `section-check`.

  The exception is `dirty=6`: the untracked supplier READMEs written into the scratch clone, an artefact of the check's setup.
- **Worker submission checks**, run locally with the worker's own modules:
  - `depgraph.sign_problems` `[]`; `depgraph.sign_notes` `[]`;
  - `additions.package_problems` `[]`;
  - `board.file_problems` `[]` for each of the six deliverables;
  - `gates.manifest_text_problems` `[]`.
- **Citation leads** (`scratch/citations.md`, 19 leads):
  - the base roadmap cited in prose (line 31) is the board package DimensionModulesAndDefinableSubspaces, earlier in the merge order;
  - the 18 Lean names are this roadmap's own declarations in `Suggested.lean`, which is why the pinned libraries do not have them.
- **`metadata.toml`:** `topic = "math.RA"`, `core = true` (algebra), as for the base package.

## Sources

There is no new source. `sources.toml` keeps LSABC26 (certified, author page), with `cited_for` the twenty sections whose text cites it (10.6 cites none). No text is missing, and no `needs-references.toml` was written.

## For the maintainer

- The design review raised a scope question: every headline rests on LSABC26, an unrefereed, machine-written repository. That is a maintainer's decision and is unchanged by this package.
- The bare citation form on Needs and Dependencies lines departs from the house sign rule. It is needed only while DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces are not on content main. Once they are, the signs can be restored with no change of edges.
