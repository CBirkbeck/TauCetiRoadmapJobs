# PORT-HigherTeichmullerTheoryDictionary

## Result

- **Branch:** `roadmap/higher-teichmuller-theory-dictionary`. I created it from `2ebcca6`, which is the worker's commit applying the supplier addition AutomorphicBundles §0.11 on top of main `b7dda71`. The tree was clean when I branched.
- **Head commit:** `503f28b02d117901ac6b137864c89ba0d7430817`, "HigherTeichmullerTheoryDictionary: roadmap (README, Suggested.lean, metadata)", with the Co-Authored-By line.
  - It touches only `TauCetiRoadmap/HigherTeichmullerTheoryDictionary/{README.md,Suggested.lean,metadata.toml}` (README 1830 lines, Suggested.lean 240, metadata 1). Nothing outside the folder changed.
  - The branch also carries the worker's `2ebcca6`, which adds 52 lines to `TauCetiRoadmap/AutomorphicBundles/README.md`. I did not touch that commit.
  - I amended the commit once after the first gate run, to reflow seven overlong README lines (whitespace only, no change to the text). Gate and depcheck were re-run on the amended head; the results are below.
- **Build** (`lake build TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested`, final file):
  - `⚠ [5659/5660] Built TauCetiRoadmap.HigherTeichmullerTheoryDictionary.Suggested (11s)`
  - `Build completed successfully (5660 jobs).`
  - **Warnings: 8**, all `declaration uses 'sorry'`, one for each of the 8 headline theorems. There are no other warnings.
  - `Suggested.lean` has not changed since this build; the amend touched only the README.
- **Gate:** `gate HigherTeichmullerTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
  - The first gate run, before the commit, failed only on `dirty=1` (untracked folder).
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`.
  - There is no UPWARD, CYCLE or `moved:` line.
  - In the merge order, CoarseGeometryOfGroupsDictionary is at position 478 and this roadmap at 479.
- **Citation resolver** (`roadmaps resolve TauCetiRoadmap/HigherTeichmullerTheoryDictionary/README.md`): no unresolved cross-roadmap citation and no Lean name found nowhere.
  - A scratch resolver run had reported CoarseGeometryOfGroupsDictionary §4.3 as missing. That was a false positive: §4.3, "The boundary of a hyperbolic group", exists at the head of PR #6372.
- **Metadata:** `metadata.toml` is `topic = "math.GT"`, in the format of main's roadmap folders.

## Draft pull request body

This roadmap is a dictionary for higher Teichmüller theory. It gives research papers in the subject the definitions in which they state their main theorems, each with the basic facts and checks that show it is the intended notion, and it proves no classification or research theorem itself.

It has two strands.

- **Geometric strand.** It defines:
  - properly convex and strictly convex subsets of real projective space and of the sphere of rays, with their faces, extremal and exposed points, and automorphism groups;
  - transverse flags; singular-value gaps of matrices over ℝ, over ℂ and over the fraction field of a discrete valuation ring; and flow spaces of hyperbolic groups;
  - Anosov representations, in Cartan-projection form and in flow form, with their boundary maps;
  - limit sets and convex cocompactness on proper CAT(0) Gromov hyperbolic spaces and in projective space.
- **Algebraic strand.** It defines:
  - the isotropy datum of a real reductive group and its cocharacter filtrations;
  - `L`-twisted `(H, V)`-pairs on a curve, with real-group Higgs bundles as an instance, and degrees of reductions;
  - α-semistability, α-stability and α-polystability;
  - S-equivalence and a predicate for moduli spaces of semistable pairs.

The headline theorems are:

- a subset of `ℙ(V)` is properly convex exactly when it is the projectivisation of a convex cone whose closure is salient;
- the face of a boundary point is the smallest exposed face of the closure containing it, so extremal means exposed and strict convexity means a boundary with no segments;
- the `k`-Anosov condition does not depend on the finite generating set and is invariant under conjugation, over ℝ, over ℂ and over the fraction field of a discrete valuation ring, and for `GL_d(ℝ)` it is the Cartan-projection condition for `α_k`;
- testing α-stability on integral cocharacters agrees with testing it on real ones, and for `GL_n` the condition is slope stability of twisted Higgs bundles.

These are the definitions in which several groups of papers state their results:

- GGKW17, BPS19, KLP17 and Tso26 their results on Anosov representations;
- DGK24 and BV25 their results on convex projective structures;
- GGM09 and BCGGO24 the Cayley correspondence and Θ-positivity.

No roadmap on main owns these objects, and CoarseGeometryOfGroupsDictionary defers Anosov representations and convex cocompactness to this one.

`Suggested.lean` states the first three headlines, in eight theorems, with the twelve predicates they mention. Two headlines cannot yet be stated, and its docstring says what each lacks:

- the Cartan-projection comparison of 4.1 needs the Cartan projection of a real reductive Lie group (a Cartan involution datum, an Iwasawa datum and the `KAK` decomposition);
- the stability statements of 8.1 need the associated vector bundle as a locally free sheaf, the line bundle of a reduction and a character with its degree, and the rational characters of the dynamic parabolic subgroup `P(λ)`.

Five neighbours supply the inputs:

- RealSemisimpleLieGroups: parabolic subgroups, flag manifolds and the vector-valued distance;
- CoarseGeometryOfGroupsDictionary: word metrics, Gromov hyperbolic spaces, hyperbolic groups and their boundaries;
- SurfaceGroupCharacterVarieties: real reductive data and representation spaces;
- SchemeAndStackFoundations: torsors, contracted products, stacks, degrees on curves and moduli-space predicates;
- AutomorphicBundles: the vector bundle associated with a torsor and a representation.

LieGroups, CATZeroSpaces, ConvexAnalysisAndDuality, ReductiveGroups and SmoothBundlesConnections supply single sections. Tau Ceti supplies the projectivisation API and the topology of `PGL_d`, the `KAK` and non-archimedean Cartan decompositions of `GL_n`, CAT(0) spaces, the dynamic subgroups of a cocharacter, contracted products of torsors with schemes affine over the base, and line-bundle degrees.

This pull request also adds §0.11 to AutomorphicBundles, a separate commit that edits only that roadmap's README. §0.11 supplies the change of structure group for the associated vector bundle, `E ×^H V′ ≅ (E ×^H H′) ×^{H′} V′`, which 7.1 and 9.1 use to send a pair along a homomorphism `H → H′` and to restrict it to a reduction.

CoarseGeometryOfGroupsDictionary is still a pull request (#6372). It comes directly before this roadmap in the merge order, and every section cited here (§§1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1, 4.3, 5.1) exists at its current head.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

## Roadmaps this one depends on that are still pull requests

- **CoarseGeometryOfGroupsDictionary**, open as PR #6372. It is at merge-order position 478; this roadmap is at 479.
  - This roadmap cites §§1.2, 1.4, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.3 and 5.1. I checked each at the PR head; all exist with the cited content.
  - That answers the accepted review's question for the author: the numbering survived the repair.
  - Its Scope defers "Anosov representations and convex cocompactness" to this roadmap.

Every other supplier is on main:

- RealSemisimpleLieGroups, RepresentationTheory/LieGroups, SurfaceGroupCharacterVarieties, SchemeAndStackFoundations, AutomorphicBundles, ConvexAnalysisAndDuality, CATZeroSpaces, ReductiveGroups and SmoothBundlesConnections;
- the comparison-only citations: ProbabilisticAndMetricNumberTheoryPartII, FuchsianOrbifoldsPartII, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, CountingBundlesAndHallAlgebrasOfCurves and TopologicalMirrorSymmetryForHitchinSystems.

AutomorphicBundles §0.11 is on this branch, in the worker's commit `2ebcca6`, not on main.

No forbidden roadmap is cited.

## What moved from the Lean to the README

Nothing moved; no mathematics was lost.

The package's `Suggested.lean` already met the acceptance-test rule:

- the 8 headline theorems of README 1.2, 2.3 and 4.1, with `sorry`;
- the 12 predicates and functions they mention, each with a real body;
- no padding, no sorry'd data and no `set_option`.

I kept all 20 declarations unchanged. The changes to the file are these:

- **Imports.** I removed `TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Cartan.DiscreteValuationRing`, which `#min_imports` reported as unneeded (the file uses only `TauCeti.diagGL` from the Diagonal module). The header now imports:
  - seven specific Mathlib modules: `Analysis.Convex.Cone.Closure`, `Analysis.Convex.Exposed`, `Analysis.InnerProductSpace.SingularValues`, `Geometry.Group.WordMetric`, `GroupTheory.DoubleCoset`, `RingTheory.DiscreteValuationRing.Basic` and `Topology.Algebra.Projectivization`;
  - two Tau Ceti modules: `LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Basic` and `LinearAlgebra.Projectivization.Basic`.
- **Docstring, 4.1 comparison.** "Tau Ceti has Cartan involutions …" now says exactly what exists: Cartan involutions of Lie algebras and the matrix decompositions of `GL_n`, but no Cartan involution datum, Iwasawa datum or `KAK` decomposition of a Lie group.
- **Docstring, 8.1.** It now names the missing objects precisely: the locally free sheaf of sections of `E ×^H V` (AutomorphicBundles §0.4 constructs it), the invertible sheaf `E_σ ×^P k_χ` with its degree, and the rational characters of `P(λ)`. It also says that Tau Ceti has torsors under group schemes and their contracted products with schemes affine over the base.

**Signature check.**

- **Method.** I appended `#check @…` for all 20 declarations and `#min_imports` to the file, ran one build, then restored the file. The final build above is of the restored file. The elaborated signatures are recorded in the job scratch.
- **Binders.** No declaration has a dropped section binder: every instance and every named hypothesis occurs in its elaborated type.
  - The three Layer 2 theorems carry `FiniteDimensional ℝ V`, `IsProperlyConvex K`, `(interior K).Nonempty`, the chart hypothesis `closure K ⊆ linearProjectionDomain f` and `ξ ∈ frontier K`. The last is absent from the strict-convexity statement, which has no `ξ`.
  - `isProperlyConvex_iff_exists_convexCone` carries `FiniteDimensional ℝ V` and `Nontrivial V`.
  - `isKAnosov_iff_of_generators` and `isIntegralKAnosov_iff_of_generators` carry `Finite ι` and `Finite κ`.
  - The two conjugation theorems need no finiteness and carry none.
  - The two integral theorems carry `IsDomain R`, `IsDiscreteValuationRing R`, `IsFractionRing R K`, `Irreducible ϖ₀` and `algebraMap R K ϖ₀ = ϖ`.
- **Match with the README.** Each statement matches its README item (1.2, 2.3, 4.1) in hypotheses and generality.
- **What changed:** nothing in any signature.

## Supplier replacements and duplication removals

### Supplier replacements

I verified every library name the README cites at the pinned Mathlib and Tau Ceti by grepping the source.

- **Torsors under group schemes now cite Tau Ceti.** Tau Ceti has `CategoryTheory.Sheaf.Torsor.contractedProductScheme` (the contracted product with a scheme affine over the base, as a scheme affine over the base) and `TauCeti.GroupScheme.pushforwardTorsor` (extension of structure group along a homomorphism to an affine group scheme). The package cited only the SchemeAndStackFoundations contracts for these. Now:
  - the Conventions name both declarations;
  - 7.1 functoriality cites `TauCeti.GroupScheme.pushforwardTorsor` next to SchemeAndStackFoundations §1.16;
  - Scope lists "contracted products of torsors with schemes affine over the base" among what comes from Tau Ceti;
  - "Exact supplier contracts → From Tau Ceti" has a new bullet "Torsors under group schemes" with both names.
- **Contract heading fixed.** `### From TauCetiRoadmap.RepresentationTheory/LieGroups` is now `### From TauCetiRoadmap.RepresentationTheory.LieGroups`, matching the other headings and the module path.
- **README targets confirmed as targets.** I checked that the pins still lack each of these:
  - a group-level Cartan involution datum, Iwasawa datum, `KAK` decomposition and Cartan projection of a real reductive Lie group (Tau Ceti has the Lie-algebra Cartan involution and the matrix decompositions of `GL_n` only);
  - a topology on `Module.Ray`;
  - a `ContinuousSMul` instance for `PGL_d` on projective space (Tau Ceti has only `Projectivization.instContinuousSMulPSL`).
- **Supplier sections confirmed.** I checked that each cited section exists and states what is used:
  - RealSemisimpleLieGroups: Conventions and §§3.3, 4.2, 4.3, 4.4, 5.3, 5.4, 5.5;
  - LieGroups: §§7.6, 7.7, 9.2, 9.4, 9.5;
  - SurfaceGroupCharacterVarieties: §§4.2, 5.1, 5.3;
  - ConvexAnalysisAndDuality: §1.1;
  - CATZeroSpaces: §§3.1, 6.1, 6.3;
  - SchemeAndStackFoundations: §§1.1, 1.1a, 1.15, 1.16, 1.18, 1.23, Layer 3, 3.3, 3.7;
  - AutomorphicBundles: §§0.4, 0.11;
  - ReductiveGroups: §§6.1, 7.3;
  - SmoothBundlesConnections: B1.4;
  - the comparison sections: ProbabilisticAndMetricNumberTheoryPartII §3.3, FuchsianOrbifoldsPartII §§0.1–0.2, EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7, 3.18a, AutomorphicSpectralTheory §6.22b, CountingBundlesAndHallAlgebrasOfCurves §7.3 and TopologicalMirrorSymmetryForHitchinSystems §3.1;
  - CoarseGeometryOfGroupsDictionary at the PR #6372 head, as above.

### Duplication removals

None. The sweep found no duplicate.

**Method.** I searched by object, with `roadmaps grep` over every roadmap on main and the heads of the open roadmap pull requests, and also over the board packages. The objects searched were properly convex sets, Anosov representations, convex cocompactness, flow spaces, Cartan projections, singular-value gaps, the Hilbert metric, limit sets, Higgs bundles, twisted pairs, S-equivalence, polystability, the isotropy representation, transverse flags and dominated splittings.

**The hits are different objects or consumer-level uses:**

- Anosov diffeomorphisms, in the dynamics roadmaps;
- "Cartan projections" of Springer resolutions;
- polystable formal models;
- parabolic polystable Higgs bundles, in MappingClassGroups;
- S-equivalence of Seifert matrices.

**Objects already recorded as comparisons, not duplicates:**

- the Fuchsian limit sets of Tau Ceti and FuchsianOrbifoldsPartII;
- CoarseGeometryOfGroupsDictionary §5.1's limit set of an action by homeomorphisms. It is a different object with the same name, and the README gives a separating example.
- the Hilbert distance of ProbabilisticAndMetricNumberTheoryPartII §3.3;
- the Higgs-stack and Higgs-moduli objects of EndoscopicTransferAndUnitaryTraceComparison, CountingBundlesAndHallAlgebrasOfCurves and TopologicalMirrorSymmetryForHitchinSystems;
- the isotropy representation of RealSemisimpleLieGroups §5.3.

**Ownership against open work.** I checked against the open roadmap pull requests listed in the brief, which are the 30 heads from AdjointFunctorsAndLocalizations to WeightedResolutionCharacteristicZero, and against the overlap index of 320 open pull requests.

- No open pull request changes this roadmap.
- No open pull request drops an id cited here.
- No cited id is defined only in an open revision.
- No id added here is added elsewhere.
- The nearest in vocabulary are #5417 (a multi-roadmap edit touching RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices and CATZeroSpaces) and #4629 (SurfaceGroupCharacterVarieties). Neither changes a section cited here.

## Review remarks and README fixes

**From the accepted review (`REV-PKG-HigherTeichmullerTheoryDictionary~2`):**

- **N01, applied.** The Summary said "Four neighbours", named five and omitted AutomorphicBundles. It now reads "Five neighbours place it" and names:
  - RealSemisimpleLieGroups;
  - CoarseGeometryOfGroupsDictionary;
  - SurfaceGroupCharacterVarieties;
  - SchemeAndStackFoundations;
  - AutomorphicBundles, for the vector bundle associated with a torsor and a representation, in which the field of a pair lives, with its change of structure group.

  LieGroups is no longer in the Summary but stays in the contracts. With the strand paragraph and the layer guide each condensed to one sentence, the Summary is 531 words.
- **C01, not applied: it is outside this folder.** See Unresolved.
- **Question for the author (CoarseGeometryOfGroupsDictionary numbering).** Answered above: every cited section exists at the PR head.

**Timeless wording:**

- 1.1: "What remains here is the joint continuity …" now reads "The target of this item is …".
- Downstream consumers: I removed "No roadmap on main consumes these definitions yet."

**Layout.** I reflowed seven overlong lines (whitespace only) in the Conventions, 7.1, the 7.2 Checks, Downstream consumers and the From Tau Ceti contract.

**Suspicious instructions.** I found no instructions embedded in the data I read.

## Unresolved

1. **C01 in AutomorphicBundles §0.11.** It is in `TauCetiRoadmap/AutomorphicBundles/README.md`, in the worker's commit `2ebcca6`, outside this port's folder.
   - **The defect.** The first Check says that `ι` identifies `P` with `P ×^G G` "(SchemeAndStackFoundations §1.16, `contractedProduct_trivial`)". But that declaration states `G ×^G X ≅ X`: the trivial torsor contracted with an arbitrary `G`-space.
   - **The fix the reviewer gave.** Drop the name and give the map: "`ι` identifies `P` with `P ×^G G`, with inverse `[t, g] ↦ t·g`".
   - **What it needs.** A one-line edit by whoever may change that folder, before or with the pull request. The statement is true; only the citation is wrong.
2. **Scope questions for the human reviewers** (from the accepted review; neither blocks):
   - For disconnected `H`, the stability notions of 8.1 are the roadmap's own extension, since GGM09 §2.7 assumes a connected group. The `O(2)` Check of 8.1 shows that `M ⊕ M⁻¹` with `deg M = 0` is then α-stable.
   - Three main sources, GGM09, DGK24 and KLP17, are cited as arXiv preprints only. GGM09 is the source of Layers 6–8.
3. **Source misprint, recorded in the README.** In BCGGO24 Definition 6.1 (p. 39, arXiv v2), the stable clause quantifies over all `s`, including `s = 0`, where it reads `0 > 0`. The 8.1 Checks say so and follow GGM09 Definition 2.9.
4. **Not tested** (from the review): the page locators of the consumer papers GLW26, LWW26, KLM24, LR24, S16, GWZ20 and Yu23 were not opened.

## Adversarial mathematics pass

The values were computed by hand on both sides of each statement. ϖ is a uniformiser, σ_k is the `k`-th singular value, and `gap_k = log(σ_k/σ_{k+1})`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: rays vs points | `V = ℝ²`, rays `[±e₁]₊`, `[±e₂]₊` | four rays, two points of `ℙ¹` (`π` is 2-to-1) | holds | none |
| Conventions: `ProperCone` need not be salient | closed half-plane `{x₁ ≥ 0}` | contains `e₂` and `−e₂` | witness correct | none |
| Conventions: parabolic indexing | `SL₃(ℝ)` | `P_{α₁} = Q_{α₂}` = stabiliser of the line, `P_{α₂} = Q_{α₁}` = stabiliser of the plane | matches GGKW17 | none |
| Conventions: dynamic parabolic sign | `SL₂`, `λ(z) = diag(z, z⁻¹)`; `s = diag(1, −1)` | `λ(z)·[[a,b],[c,d]]·λ(z)⁻¹ = [[a, z²b],[z⁻²c, d]]`: limit as `z → 0` exists iff `c = 0`, so upper triangular; `P_s` is lower triangular, `= P(−λ)` | holds | none |
| Conventions: singular-value indexing | `diag(3, 1/3)` | Mathlib value at 0 is `3 = σ₁`; gap₁ = `log 9` | holds | none |
| 3.2 junk values | `k = 0`; `k = d`; `d = 0` | `k = 0`: `log(σ₁/σ₁) = 0`; `k = d`: `σ_d/0 = 0`, `log 0 = 0`; `d = 0`: `0/0 = 0` | `0` outside `1 ≤ k ≤ d−1` | none |
| 3.2 gaps | unipotent `[[1,n],[0,1]]`; `diag(2,½)ⁿ`; realification | `σ₁σ₂ = 1`, `(σ₁−σ₂)² = n²`, gap ≈ `2 log\|n\|`; `2\|n\| log 2`; `gap^ℝ_{2k} = gap^ℂ_k`, odd gaps `0` | holds | none |
| 3.2 Cartan exponents | `diag(ϖ, ϖ⁻¹)`; non-monotone reading | `(−1, 1)`, `ν₁ = 2`; the reading `(1, −1)` would give `−2` | monotonicity needed | none |
| 4.1 conjugation (integral) | `h = [[1, ϖ⁻¹],[0,1]]`, `g = diag(ϖ, ϖ⁻¹)` | `hgh⁻¹ = [[ϖ, ϖ⁻² − 1],[0, ϖ⁻¹]]`, least valuation `−2`, det 1, exponents `(−2, 2)`, `ν₁ = 4` vs `2`; change bounded (≤ 2 in `a₀`, ≤ 4 in `ν₁`) | bounded change, so conjugation invariant | none |
| 3.2 Cartan projection | `SL₃(ℝ)`, `diag(e², 1, e⁻²)` | `μ = diag(2, 0, −2)`, `α₁ = α₂ = 2`, `ι(μ) = −w₀μ = μ` | holds | none |
| 3.3 flow space of ℤ | `ℝ × {±}`, `φ_t(s, ε) = (s + εt, ε)`, `ι̂(s, ε) = (s, −ε)` | `ι̂φ_t(s,+) = (s+t, −) = φ_{−t}ι̂(s,+)`; `τ(s,+) = (+∞, −∞)` | holds | none |
| 4.3 flow contraction | `ρ(1) = diag(2, ½)` on the ℤ flow space | norms `4^s\|e\|` and `4^{−s}\|e\|` on the two sheets contract by `4^{−t}` on both | holds, sign convention of GW12 | none |
| 4.3 non-example | trivial representation | constant maps; no contraction | not Anosov, as stated | none |
| 1.2 cone description | `V = 0`; `dim V = 1`; lexicographic half-plane cone `C` in `ℝ²` | `V = 0`: no nonzero form, so ∅ is `ℙ(C)` but not convex (positive dimension needed); `dim V = 1`: a point; `C` salient with `ℙ(C) = ℙ¹`, `C̄` = closed half-plane not salient | hypotheses necessary; closure salience needed | none |
| 2.2 supporting hyperplanes | triangle `Δ`, edge point and vertex | edge: unique `ℙ(ker x₂)`; vertex: `ℙ(ker(a x₁ + b x₂))`, `a, b ≥ 0`, a one-parameter family | holds | none |
| 2.3 faces | stadium junction `(1, 1)` | C¹, face = top side `[(−1,1),(1,1)]`, so not extremal; but an extreme point | extremal ≠ extreme; exposed agrees | none |
| 5.3 lattice of translations | `Γ_λ` in the diagonal | vectors `(2n₁ + n₂, n₁ + 2n₂)`, `det [[2,1],[1,2]] = 3` | index 3 | none |
| 5.1 Gromov products in `ℍ²` | `⟨z ↦ 2z⟩`; `⟨z ↦ z + 1⟩` | `(2ⁿi \| 2ᵐi)_i = min(n,m) log 2`, `(2ⁿi \| 2^{−m}i)_i = 0`; `cosh d(i, i+n) = 1 + n²/2` | holds | none |
| 5.1 equivariant embedding | `ℍ² → SL₂(ℝ)/SO(2)` (PD cone) | `d(1, diag(eˢ, e^{−s})) = ‖diag(s, −s)‖_F = √2·s` vs `d(i, eˢi) = s`; equivariance on generators | scaling `√2` | none |
| 5.3 limit sets in `ℙ(ℝ³)` | boost; `Γ₂` orbit | `diag(2ⁿ, 2ⁿ, 2^{−2n})·[p:q:1] = [p:q:2^{−3n}] → [p:q:0]`; `[1:3:0]` not hit (3 not a power of 2) | holds | none |
| 5.1 two limit sets | rotations of `ℍ²` about `i` | CoarseGeometry §5.1 set = all of `∂X`; 5.1 set = ∅ (bounded orbit) | different objects, as recorded | none |
| 6.1 isotropy | `SL₂(ℝ)`, `PSL₂(ℝ)`, `U(p,q)` | `𝔭^ℂ` weights `±2`; `±1`; standard | holds | none |
| 6.1 morphisms | the example map | differential `[[1, −2],[0, −1]]` not symmetric | `K → K′` alone is not enough | none |
| 6.2 filtrations | weights of `λ` on `V` | `V(λ)` = nonnegative weights, `V(λ)⁰` = weight 0 | holds | none |
| 7.1 real Higgs pairs | `SL₂(ℝ)` | `E = M ⊕ M⁻¹`, `φ = [[0, β],[γ, 0]]` | holds | none |
| 7.2 reflection identity | invariant `B`, root `β` | `B(s_βλ, β^∨) = B(λ, −β^∨)` gives `2B(λ, β^∨) = ⟨β, λ⟩·B(β^∨, β^∨)` | holds | none |
| 7.2 degree | `GL_n`, `λ = diag(z·1_r, 1)` and `diag(1_r, z⁻¹·1)` | `χ_λ = det` on the sub-block: `deg F`; on the quotient, inverted: `−deg(W/F)` | holds | none |
| 7.2 `O(2)` | reflection `r`, `λ = id` | `λ(z) r λ(z)⁻¹ = [[0, z²],[z⁻², 0]] = λ(z²) r`, no limit, so `P(λ) = SO(2) = L(λ) ≠ H` | holds | none |
| 8.1 vortices | `𝔾_m`, weight 1, `φ ≠ 0`; `φ = 0` | `φ` has weight `n` under `λ = n`, so `φ ∈ V(n)` only for `n ≥ 0`: only `n > 0` tests, with `n·deg M ≤ nα`; for `φ = 0` both signs test | `φ ≠ 0`: semistable iff `deg M ≤ α`, stable iff `deg M < α`, not polystable at `deg M = α` (`V(λ)⁰ = 0`); `φ = 0`: semistable iff `deg M = α`, then polystable, not stable | none |
| 8.1 `GL_n` slope | Abel summation over the jumps of `a` | integral test ⇔ slope test; rescaling `a·tr + b·tr` gives the same condition | holds | none |
| 8.1 `λ = 0` | every pair | `0 ≤ 0`; stability makes no demand at `0 ∈ Z_V` | BCGGO24 literal reading fails (misprint recorded) | none |
| 8.1 `O(2)` stability | `M ⊕ M⁻¹`, `deg M = 0` | α-stable under the extension to disconnected `H` | scope question for humans | none |
| 9.1 S-equivalence | non-split extension `W` of `O` by `O`, `φ = 0`, genus ≥ 1 | semistable, not polystable, S-equivalent to `O ⊕ O` | holds | none |
| 9.1 uniformising pair | `SL₂(ℝ)`, `L = ω_X`, `M² ≅ ω_X` | `deg M = g − 1`; `n·(g − 1) < 0` for `n < 0` | stable; meets a second component | none |
| 9.2 moduli predicate | `H = GL₁` | stack = degree-`α` Picard stack × `H⁰(L)`, coarse space `Pic^α × H⁰(L)`; nonempty only for `α ∈ ℤ` | holds | none |

Generality: each README headline and its Lean signature have the same hypotheses.

- 1.2: finite positive dimension.
- 2.3: properly convex, nonempty interior, chart containing the closure.
- 4.1: finite generating families for independence, any family for conjugation; over the fraction field of a discrete valuation ring, the image of a uniformiser.

I found no needless hypothesis and no missing one.


Pull request: #6376 (roadmap/higher-teichmuller-theory-dictionary at 503f28b)
