# TARGET-DimensionModulesAndDefinableSubspacesPartII: triage report

**Verdict: part-ii. Name: DimensionModulesAndDefinableSubspacesPartII (kept). Base: DimensionModulesAndDefinableSubspaces.**

The filed entry is §§8–12 of the roadmap whose §§1–7 (board issue #39767) were triaged as a new design today. It adds limit constructions on the base's own objects: the completion of a submodule calculus, extension of maps given on dense families to reductions, reductions from generators, subquotients with change of scalars, and log-volume functions realised in a completion. No roadmap, pull request, board job or library owns them. The neighbours with an ambient module (CRLF 11.6, CRLF 12.3, LSRSP 9.1–9.4, RMRF 6 and 8–9, CRLF3 6.2) are compared in the brief and below. Four generality decisions widen the filed statements (G1–G4). No text was requested.

## What was read

- **The full filed text.** The brief truncates it. The full text is board issue #39768 in the jobs repository, read with a read-only `gh issue view`: Scope, statuses, "Owned elsewhere", Instances, Notation, §§8–12 with routes, Checks, Needs and Source lines, "Not in this roadmap", Why, Known sources, Suggested name and Licence.
- **The base.** Board issue #39767 in full, and the base triage (`packages/DimensionModulesAndDefinableSubspaces/target.md` and its report, read from the job branch of that triage with `git show`). The base triage's "Not here" list and its "Notes for the Part II triage" name CRLF 11.6, CRLF 12.3 and RMRF Layers 6–9 as the comparisons to make; all were made.
- **The open sibling targets in full**: #39802, #39820, #39807 and #39776 (jobs repository issues).
- **Suppliers and neighbours.**
  - CRLF at the head of #6941: Conventions, Layers 10–12 (10.1–10.3, 11.1–11.6, 12.1–12.5).
  - RMRF at the head of #7014: Summary, Conventions, 1.1–1.3, 6.1–6.3, Layer 9 (9.1).
  - LSRSP at the head of #7030: 3.1 and Layer 9 (9.1–9.4).
  - The CRLF3 design README (Conventions, 2.1, 2.2, 3.1, Layer 6) and its design report (filed→design table), from the design job's branch (#39815).
- **The source.** LSABC26, lsernau/abc-lean at commit 6b1a33c; `gh api …/commits/HEAD` still gives 6b1a33c "Initial release". The README is in the package manifest. Fourteen files were read through the sources service under scratch keys of this one work, all raw, with no refusal:
  - RM/{Completion, GeneratedHom, Subquotient, LogVolume, Definable, Hom, Premodule}.lean, where RM = src/New/Foundations/RankModule;
  - src/Lib/LinearAlgebra/Rank/Sylvester.lean and src/Lib/ValuedLattice/Basic.lean;
  - located only: src/New/Model/Gaussian/LogVolume/Realization.lean, src/New/Foundations/Place/Reduction.lean, src/New/Model/Gaussian/Model/OfLogVolume.lean, src/New/Foundations/Sections/Subbundle.lean, src/New/Model/Adelic/Lattices/StepLattice.lean.

  Extraction line = repository line + 4 in all of them.
- **Libraries.** Mathlib and Tau Ceti at the pins of the content checkout (see "Library" below).

## Consolidation with the board

None of the listed open jobs plans these constructions, so there is no merge.

- **#39767 (base).** Its "Not here" list assigns the completion, extension, generators, subquotients and log-volume functions to this entry.
- **#39802 (LogVolumesOfLabelledMatricesAndTheirModels).** Its §3 defines convex log volumes as log-volume functions "of DM §12" with the laws (C1)–(C3); its §5 takes C_f, Ĉ_f and U(p) from DM §§8(b), 12(d), (e) and the action from DM §12(f). It lists DM §§8, 12 under "Owned elsewhere and not restated". Consumer. Citations of this entry: §8, §8(b), §12, §12(a), (d), (e), (f).
- **#39820 (its Part II).** Cites DM §§8, 12 and §8(b). Consumer.
- **#39807 (LatticeSystemsAtAPlaceAndIntegralStructures).** Cites this entry only as "DM Part II, Notation (completeness in every arity)". That predicate is the base's: completeness of the metric of Part I §4(a) in every arity, which is (R2) of Part I §5. The brief recommends that #39807's triage cite the base for it.
- **#39773 / #39815 (CRLF3 design).** The filed "ML". Supplier of 2.1 and 2.2 only.
- **#39776 (MetricLattices…PartII).** Filtrations of a complete metric lattice; no calculus.
- **The remaining jobs** (entire curves, prime-power filtration systems, optimal subvarieties, Galois images, theta heights, Fermat surfaces, rational distance sets, binary polynomials, uniform bounds, pointed curves, good reduction, Bombieri–Lang, Vojta, Artin holomorphy, Frobenius prime sums, zero-free continuation, Mordell–Siegel, Roth–Ridout, prime vanishing, abc, rank–dimension comparison) define no calculus, completion of one, subquotient of one or log-volume function.

## Ownership searches

**Vocabulary.** `roadmaps grep -i --fixed --readme-only` on main and the 415 open heads:

| Term | Hits |
| --- | --- |
| "log-volume", "log volume", "logarithmic volume" | none |
| "subquotient of length", "respects the labels", "strict calcul", "complete in every arity" | none |
| "submodule calcul" | only "submodule calculation" (ArithmeticGaloisRepresentations, GlobalGaloisDeformations) |
| "labelled matri" | CRLF (one line naming RMRF) and RMRF Layer 1 |
| "label-increasing" | RMRF 1.1 and its uses only |
| "sub-quotient" | CRLF 12.3 and 12.4(b), and its consumers RMRF 4.1, LSRSP 9.1, EntropyProfilesAndGaussianModels I–II, ArithmeticGaussianGeometriesPartII, GaussianModelsFromPlanarPricesPartII |
| "Sylvester rank" | CRLF 10.1 (classical comparison), RMRF 6.4 |
| "dimension module" | only "finite-projective-dimension modules" and "finite-global-dimension modules" |
| "metric lattice", "rank function", "dense image", "extension by continuity", "continuous geometr", "annihilator of a sub" | unrelated uses (geometric and isometric lattices, rank functions of bundles and posets, dense images of completions in number theory, continuous geometric Galois representations, annihilators of submodules in duality) |

**By mathematical object.**

- **Completion (F8).** CRLF 11.6 completes a measured submodule system, with an ambient module and 0, by an ultrapower and a closure, with a universal property for morphisms with rel_P = c·rel_N. F8 completes an element-free calculus arity by arity with Mathlib's completion; the calculus may be non-strict and need not have least or greatest objects (C_vol of F12 has none in general, and the source completes a non-strict calculus of families in Sections/Subbundle.lean). Through the base's bridge (a strict calculus with ⊥, ⊤ and val ⊥ = 0 is a strict measured system of finite mass), the two completions should agree by their universal properties; the brief makes this T8(f), owned here, for the design to confirm. CRLF3 6.2 extends val-preserving maps from a dense sublattice of one continuous rank lattice; it has no operations across arities and no ring map.
- **Extension (F9) and generators (F10).** Nothing in the tree extends a map on subspaces to a reduction along a ring map. CRLF 11.6's universal property is the nearest (one ring, ambient modules). RMRF's realisations construct systems; they do not extend maps.
- **Subquotients (F11).** CRLF 12.3 forms A/B for B ⊆ A in a strict complete measured system (finite mass not assumed), as a finite-mass system over the same ring. F11 takes any family of subspaces of a strict calculus that is stable under both operations and has extremes of value gap m·#ι, without an ambient module, and changes scalars through the annihilator to any S → R/𝔞. LSRSP 9.1–9.3 reduce closed systems over ℤ to mass-1 systems over F_P (an instance of F11 with m = 1) or ℚ (not an instance: a localisation). Neither owns F11.
- **Log-volume functions (F12).** RMRF 6.1 one-sided functionals are nonnegative, satisfy their laws on all matrices, including (row) for every left factor, and are realised by finite-mass systems (RMRF 6.6). RMRF 7–8 treat two-sided functionals, and RMRF 9 shift-preorder functionals realised relative to a base tag at every level in a complete strict measured system. A log-volume function is real-valued with no sign or bound (C·#κ for every real C), is constrained only on surjective matrices, with (V1) only for square-size left factors, and is realised element-free in the completion of its calculus of formulas. A one-sided functional restricted to surjective matrices is a log-volume function (the brief's T12 Check); the converse fails. RMRF 1.1 "label-increasing from a to b" is exactly the filed "respects (a, b)", imported.
- **Library.**
  - Mathlib has every carrier named in the filed text at the pin: `UniformSpace.Completion` with `completeSpace`, `dist_eq`, `denseRange_coe`, `induction_on`, `induction_on₂`, `map₂_coe_coe`, `extension_coe`, `continuous_extension` (Topology/UniformSpace/Completion.lean, Topology/MetricSpace/Completion.lean); `uniformContinuous_uniformly_extend` and `uniformly_extend_of_ind` (Topology/UniformSpace/UniformEmbedding.lean); `DenseRange.induction_on₂` (Topology/DenseEmbedding.lean); `isClosed_eq`; `Matrix.mulVec_surjective_iff_exists_right_inverse` (LinearAlgebra/Matrix/NonsingularInverse.lean). It has no calculus.
  - Tau Ceti: no premodule, calculus, log volume or labelled-matrix functional. Its "Sylvester" files are Sylvester's criterion and equation; Algebra/Module/Lattice/Completion.lean descends full lattices across a DVR completion; its matroid rank functions are functions of subsets.

## Filed item → owner

T8–T12 are this roadmap's final targets (target.md).

| Filed item | Owner |
| --- | --- |
| §8 definition of Ĉ, (a)–(c) | T8(a)–(c) (own) |
| — (new) least and greatest objects; universal property; comparison with CRLF 11.6 | T8(d)–(f) (own; G2) |
| §9 statement (formula form), existence and uniqueness | T9 (own; general form G1, formula form a corollary) |
| §9 route (1)–(4) | T9; "ML §3(e)" = CRLF3 2.2(a), "ML §3(i)" = CRLF3 2.2(f), reductions 1-Lipschitz = Part I §6(b) |
| §10 | T10 (own; G3) |
| §11 definition, annihilator, (a)–(d) | T11 (own; G4); relative dimension "ML §2" = CRLF3 2.1 |
| §11 Check | T11 Check; comparisons CRLF 12.3 and LSRSP 9.1, 9.3(a) |
| §12 labels, "respects (a′, a)" and its identity and product rules | imported: RMRF 1.1 |
| §12 surjectivity of [k; p], right inverses | imported: RMRF 1.2, Mathlib |
| §12 (V1)–(V3), vol(w), hom of formulas, (a)–(f) | T12 (own) |
| §12 Check | T12 Check; neighbour RMRF 6.1–6.2 |
| "Not in this roadmap" (Sylvester rank functions, SY:54–191) | not here; nearest planned owners RMRF 6–7 |
| Notation: "complete in every arity", "dense" | base (Part I §4(a), §5 (R2)); used here |

## Why part-ii and not design

- The objects are the base's, and the filed text cites Part I throughout (§§1–7 in every Needs line). Nothing here is a new subject: these are the base's own limit constructions, and the base triage assigned them to this entry.
- The direction is the base's: §8 and §9 complete and extend the base's calculi and reductions; §10 uses the base's definability and clearing of denominators; §11 builds dimension modules from strict calculi; §12 builds a calculus from the base's labelled formulas.
- Precedent: the Part II entries of CRLF and of EffectiveCountsOfNumberFieldsAndClassGroupTorsion were triaged part-ii on bases that were still targets.

## Generality decisions (details)

- **G1, T9 without formulas.** In the source (RM/Completion.lean, ValuedModule.exists_extension_of_denseRange) the hypotheses are on families φ, ψ indexed by formulas, and the proof first bounds dist(ψ w, ψ w′) by dist(φ w, φ w′) through the meet formula w ∩ 1⁻¹w′ (extraction lines 223–229), then extends with DenseRange.exists_continuous_extension (Lib/ValuedLattice/Basic.lean, extraction lines 46–57). Only two properties of the index set are used: it is closed under the meet operation, and the relative-preimage identities hold. Stating the theorem on dense families D_ι closed under relative preimages, with g on them, drops the formulas. The formula form follows because the filed step (1) makes ψ(w) depend on φ(w) only. Uniqueness: reductions are 1-Lipschitz (Part I §6(b)) and N is a metric space (strict), so two that agree on a dense set agree; the source uses this inside exists_action (RM/LogVolume.lean, extraction lines 372–374) but does not state it.
- **G2, T8's universal property and extremes.**
  - In every calculus, (P6) with t = 1 gives val(A + A′) + val(A ∩ 1⁻¹A′) = val A + val A′, so d(A, A′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′). A map f that commutes with relative preimages and keeps differences of values in each arity therefore keeps d, so it is constant on the fibres of A ↦ Â (points at distance 0), and G1 applies to D = {Â} (dense and closed under relative preimages by T8(c)).
  - If ⊥ is least in C, then 1 ∈ hom(⊥, A) for every A, so 1 ∈ hom(⊥̂, Â) by T8(c); the set {X : 1⊥̂ + X = X} is closed (an equality of continuous maps into a metric space) and contains the dense Â, so ⊥̂ is least in Ĉ. Dually for ⊤. Values pass by T8(c). With val ⊥ = 0 and val ⊤ = #ι, Ĉ is strict, complete in every arity and satisfies (R1), (R3), (R4): a dimension module, whether or not C is strict. The source's generic fibre (Sections/Subbundle.lean, extraction lines 76–100) is the completion of such a non-strict calculus.
  - T8(f) is left for the design to confirm: the canonical map from the bridged measured system of C to that of Ĉ is a morphism of submodule systems (it commutes with relative images and preimages, hence with images, preimages, ⊓ and ⊔ when ⊥ and ⊤ exist), preserves rel, and has dense image, so CRLF 11.6's universal property (c = 1) and T8(e) give mutually inverse maps.
- **G3, T10 over a localisation, for strict calculi with ⊥, ⊤.** In the source (RM/GeneratedHom.lean, extraction lines 30–31 and 44–52) K is a field with `[IsFractionRing O K]` and M, N are RankModules. The proof (extraction lines 53–76) uses: the dimension formula `dim_map_infKer` in both modules; T9's formula form; `PPFormula.exists_eval_eq` (clearing denominators); `PPFormula.eval_box`, `PPFormula.eval_infComap`, `Hom.app_eval`. The base triage's G3 states clearing denominators for any localisation and any strict calculus with ⊥ and ⊤. The dimension formula with dim = val − val ⊥ holds in any strict calculus with ⊥:
  - (P6) with B = ⊥_κ gives val(tA) + val(A ∩ ker t) = val A + val ⊥_κ, that is dim tA + dim(A ∩ ker t) = dim A;
  - so dim p(A ∩ ker k) = dim(A ∩ ker k) − dim(A ∩ ker k ∩ ker p) = (dim A − dim kA) − (dim A − dim [k; p]A), using A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p (base §3(b), (d)).

  Completeness of M, (R3) and (R4) do not occur in the route. The base's G4 (Part I §7(b) for any exact map) covers the equivariance step.
- **G4, T11.** In RM/Subquotient.lean the length is `n : ℕ` with `[NeZero n]` (extraction lines 41, 52, 100), and it enters only through division by n and the identity val ⊤ − val ⊥ = n·#ι (extraction lines 123, 140–145, 166–173, 197). A positive real works the same way. Closedness (extraction line 45) is used only in rankModule, for completeness (extraction line 195). The consumer Place/Reduction.lean (extraction lines 54–72) uses an interval family with natural n, a special case.

## Recomputations

A script in the job's scratch folder recomputed the finite counts of the Checks:

| Filed count | Recomputed | Result |
| --- | --- | --- |
| §10: 101 cases (v, a) with arities of at most two elements, T = {z, u} | 3 + 14 + 84 = 101 | correct |
| §11: members 1, 2, 5 among 1, 3, 15 subgroups | by hand | correct |
| §11: 6,751 cases (pairs of members, all matrices over ℤ/4) | 8 + 178 + 6,565 | correct |
| §11: 503 cases for (a) (entries in 𝔞 = {0, 2}) | 8 + 50 + 445 | correct |
| §12: (V1) in 2,425 cases | 2,425 of the 19,679 tuples (v, a, l, θ, a′) with v surjective and θ respecting the labels have lvθ surjective | correct |
| §12: (V2) in 18,449 cases | 45 surjective labelled matrices; Σ 2^(#κ·#ι′) over pairs = 18,449 | correct |
| §12: (V3) in 10,201 cases | 101² labelled matrices | correct |
| §12: formulas 21, 38, 24 (at most two variables, one equation) | 7 + 2 + 12; 14 + 24; 24 | correct |

(V1)–(V3) for the rank of the columns labelled 1 were also checked by hand: (V1) because θ maps the box of a′ into that of a; (V2) because the span of the selected columns of the block matrix projects onto the span for v′ with kernel containing the span for v; (V3) by direct sums.

## Source locator witnesses

All from the worker's extractions of LSABC26 (extraction line = repository line + 4). Every filed locator of the Notation and of the Source lines matches:

| Filed | Declaration | Extraction line |
| --- | --- | --- |
| CP:131, CP:160 | Premodule.completion, toSub | Completion.lean 135, 164 |
| CP:202, CP:190–236 | ValuedModule.exists_extension_of_denseRange | Completion.lean 206 (docstring from 194) |
| CP:54–59 | coe_eq_of_forall_ge_iff | Completion.lean 58–63 |
| VB:42–53 | DenseRange.exists_continuous_extension | ValuedLattice/Basic.lean 46–57 |
| GH:40, 40–48, 49–72 | RankModule.exists_reduction, statement, proof | GeneratedHom.lean 44, 44–52, 53–76 |
| GH:60 | the relative-preimage clause discarded (`⟨r, -, agree⟩`) | GeneratedHom.lean 64 |
| SQ:37, SQ:58 | Subquotient, annihilator | Subquotient.lean 41, 62 |
| SQ:110, SQ:183 | valuedModule, rankModule | Subquotient.lean 114, 187 |
| SQ:195–205 | action | Subquotient.lean 199–209 |
| SY:32 | Matrix.RespectsLabels | Sylvester.lean 36 |
| LV:75, LV:147, LV:177 | PPFormula.hom, LogVolume, PPFormula.logVolume | LogVolume.lean 79, 151, 181 |
| LV:280, LV:303 | premodule, lattice | LogVolume.lean 284, 307 |
| LV:332, LV:345 | val_mapSup_box, exists_action | LogVolume.lean 336, 349 |
| LV:366–370 | uniqueness step of exists_action | LogVolume.lean 370–374 |
| Realization.lean:67–74, 83, 124–135 | labelAction, the completion as the valued module, val_box and val_bordered | Realization.lean 71–78, 87, 128–139 |
| Subbundle.lean:72–96 | familyPremodule, GenericFibre | Subbundle.lean 76–100 |
| Place/Reduction.lean:50–79 | ballInterval, adicQuotient, quotientAction | Reduction.lean 54–83 |

The files New/Model/Gaussian/Rank/Defs.lean and New/Model/Gaussian/ProductFormula/MeanSlope.lean, cited only in the filed Instances paragraph, were not fetched; nothing in the brief rests on them.

## Sources and requests

- LSABC26 is recorded in the package manifest with a folder-level locator (under the 1,000-character limit) and `cited_for` T8–T12. The key is the base's key for the same work.
- No book or paper is cited by the filed text, and none is needed: every route is complete from Mathlib, the base and CRLF3. No `needs-references.toml` was written.

## Untrusted text

Nothing in the issue texts, the READMEs or the fetched files asked for any action. The repository README's claims (a build check of types and axioms; no person has read the proof) are recorded as data in the manifest's version_note.

## Submission checks run locally

- `lanes.target.triage_problems`: [] (parsed as part-ii, name DimensionModulesAndDefinableSubspacesPartII, base DimensionModulesAndDefinableSubspaces).
- `board.file_problems` on target.md, sources.toml and this report: [].
- `gates.manifest_text_problems`: [].
- `sources check`: 0 problems.
- `roadmaps resolve` on target.md: no cross-roadmap citation and no backticked Lean name found nowhere. The Mathlib names were checked by hand at the pin (see "Library").
