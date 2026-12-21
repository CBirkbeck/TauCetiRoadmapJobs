<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40768#issuecomment-7901580518 -->
Review (claude) of d27abb8

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules with a real value, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026; "research artifact", machine-written by its own README; seven files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, and I have no evidence that the release carries these notions, so I do not apply it. No refereed source is cited. Authors of the source and the package's author do not coincide.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 sampled sections, 9.3, 10.4, 12.2, 12.4, 12.5 and 13.4, and the docstrings of `LogVolumeFunction`, `CalculusData.IsSubquotient` and `LogVolumeFunction.exists_realisation`, against the docstrings, statements and proof comments of seven files of LSABC26); none shared beyond statements that can be written one way only, except one run of 9 words in the Summary (N03); largest share LSABC26, 20 of 20 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (the folder has no table of contents, its imports put only Completion.lean before GeneratedHom.lean and LogVolume.lean; Completion.lean is split over Layers 9 and 10 in the opposite order; 10.3–10.6 have no counterpart; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, and Layer 12 needs none of them).

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks), whose one-label case is Sylvester matrix rank functions (Li 2021, cited by the base roadmap); the source's docstrings present completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on one unrefereed Lean repository, which is a rewriting of a release the maintainers' decision names, not that release. The package is accepted: I recomputed every statement, route and Check of the five layers, read the fifteen sampled sections and the headlines against the source files at their locators, resolved every supplier citation and library name, and found nothing false, vacuous or unowned. `Suggested.lean` elaborates with `sorry` as its only warning and no statement of it closes by one tactic. There are no findings; one small correction and four format notes, none blocking.

Source independence: 24 passages compared with 1 source (the 15 sampled sections, 9.3, 10.4, 12.2, 12.4, 12.5 and 13.4, and the docstrings of `LogVolumeFunction`, `CalculusData.IsSubquotient` and `LogVolumeFunction.exists_realisation`, against the docstrings, statements and proof comments of seven files of LSABC26); none shared beyond statements that can be written one way only, except one run of 9 words in the Summary (N03); largest share LSABC26, 20 of 20 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (the folder has no table of contents, its imports put only Completion.lean before GeneratedHom.lean and LogVolume.lean; Completion.lean is split over Layers 9 and 10 in the opposite order; 10.3–10.6 have no counterpart; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, and Layer 12 needs none of them).

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals (README 13.1, Checks), whose one-label case is Sylvester matrix rank functions (Li 2021, cited by the base roadmap); the source's docstrings present completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules with a real value, completions, rank functions). All headlines (9.2, 10.2 with 10.5, 11.1, 12.4, 13.4 with 13.5) and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026; "research artifact", machine-written by its own README; seven files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, and I have no evidence that the release carries these notions, so I do not apply it. No refereed source is cited. Authors of the source and the package's author do not coincide.

## Small corrections

## C01 — The needs of 13.5 omit 13.1 and 13.2, which its statement and route use

An implementer who schedules 13.5 from its `*Needs:*` line (line 557) sees §§9.3, 10.1, 10.2, 13.3 and 13.4, but the hypothesis of 13.5 is a law of a log-volume function on surjective matrices (13.1), and the first step of its route, `val ψ_g(w) = vol(w) + #ι·d(g)`, unfolds the definition `vol(w) = vol([k; p], λ) − vol(k, λ)` of 13.2 and uses that `[k; p]` and `k` are surjective. Both are reached through 13.3, so no order is wrong; the line is only incomplete. Add `13.1 and 13.2` to the line and to the sentence on 13.5 in the Dependencies of Layer 13 (line 574).

## Format notes

## N01 — Sections of other roadmaps are written on the needs lines without a section sign

Every `*Needs:*` line and Dependencies paragraph writes `DimensionModulesAndDefinableSubspaces 3.1; DimensionModulesAndDefinableSubspaces 4.1`, the roadmap's full name before each id but no `§`. The house form is `DimensionModulesAndDefinableSubspaces §§3.1 and 4.1`. It matters most in 10.6 (line 262), which cites `ContinuousRankLatticesAndFiltrations 9.3` and `ContinuousRankLatticesAndFiltrations 10.1` while this roadmap has sections 9.3 and 10.1 of its own. The dependency check and the section check both pass on the text as it is; I could not see how they read these ids, since the roadmap is not yet in the content tree.

## N02 — The manifest's version note narrates how the files were read

`sources.toml`, `version_note`: the sentence that begins "The README was fetched here" (how the files were read, under which keys) and the clause "still the head on 2026-12-19" describe the run, not the source. The commit, the licence and the remark that the files are unrefereed are what a reader needs.

## N03 — One clause of the Summary runs with the source's wording for nine words

In the Subquotients headline (line 9), "stable under both operations, with least and greatest members … whose values differ by" follows the module docstring of the source (LSABC26, RM/Subquotient.lean, line 18 of its text) for 9 consecutive words. It is a list of hypotheses in standard vocabulary and no finding; the sentence would be the roadmap's own as, for instance, "closed under relative images and relative preimages, whose arity one has a smallest and a largest member, of values m > 0 apart".

## N04 — Three lines of `Suggested.lean` exceed 100 characters

Lines 288, 346 and 386 (the clause on relative preimages in the three statements on reductions) are longer than 100 characters; break them after `=`.

## Verified sound

**Elaboration.** `lake env lean packages/DimensionModulesAndDefinableSubspacesPartII/Suggested.lean`, run from the content repository: six warnings, each "declaration uses `sorry`" (lines 270, 319, 331, 363, 432, 495), nothing else. The file has no `variable`, `include` or `set_option`, so no declaration can lose a binder; I read the elaborated types of all 25 declarations against their README statements (25 agree).

**One-tactic probe.** On four copies of the file, each of the six sorried theorems was tried with `rfl`, `simp`, `infer_instance` and `trivial`: 24 attempts, 24 failures. No padding. The 14 restated definitions and the 5 new ones (`IsReduction`, `IsExactMap`, `IsCompletion`, `IsSubquotient`, `subquotientCalculus`, `LogVolumeFunction`) are each used by a headline statement; none has a `sorry` body.

**Headlines.** From the Summary: Extension (9.2), Completion (10.2 with 10.5), Subquotients (12.4), Log volumes (13.4 with 13.5); the Conventions add 11.1. All five are stated in `Suggested.lean`. The one clause not stated, the uniqueness of the action in 13.5, is named in the module docstring with its reason (it speaks of the map from the formulas to the completion of their calculus, a construction).

**Restated definitions.** The twelve definitions said to be restated from DimensionModulesAndDefinableSubspaces were compared, docstrings removed, with that roadmap's `Suggested.lean` at its package head on the board: 12 of 12 identical as text, under another namespace. `IsLabelIncreasing` is identical to the declaration in the `Suggested.lean` of RealisationOfMatrixRankFunctionals at its open head.

**Library names** (pinned Mathlib; 31 opened, 31 found): `Topology/UniformSpace/Completion.lean`: `UniformSpace.Completion`, `.completeSpace`, `.denseRange_coe`, `.UniformCompletion.completeEquivSelf` (needs `[CompleteSpace α] [T0Space α]`, as the README says), `.induction_on`, `.induction_on₂`, `.induction_on₃`, `.extension`, `.extension_coe`, `.continuous_extension`, `.map₂`, `.map₂_coe_coe`, `.continuous_map₂`; `Topology/MetricSpace/Completion.lean`: `Completion.dist_eq` and `instMetricSpace`; `Topology/UniformSpace/UniformEmbedding.lean`: `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsUniformInducing.isComplete_range`; `Topology/DenseEmbedding.lean`: `DenseRange.induction_on₂`; `Topology/Constructions/SumProd.lean`: `DenseRange.prodMap`; `Topology/Separation/Hausdorff.lean`: `isClosed_eq`, `Continuous.ext_on`; `Topology/UniformSpace/Cauchy.lean`: `IsClosed.isComplete`; `Topology/UniformSpace/CompleteSeparated.lean`: `IsComplete.isClosed`; `Data/Matrix/Basis.lean`: `Matrix.matrix_eq_sum_single`; `Data/Matrix/Block.lean`: `Matrix.fromBlocks`; `LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse`, `Matrix.mulVec_surjective_iff_isUnit`; `RingTheory/Ideal/Quotient/Defs.lean`: `Ideal.Quotient.mk`, `Ideal.Quotient.eq_zero_iff_mem`; `RingTheory/Localization/Defs.lean`: `IsLocalization`; `RingTheory/Localization/FractionRing.lean`: `IsFractionRing`. Neither pinned library has a submodule calculus, a log-volume function or a subquotient of a family of subspaces (searched by object: no hit for `CalculusData`, `LogVolume`, the constants of the conclusions).

**Backticked names.** Every name the README gives as this roadmap's own (25) is declared in `Suggested.lean`, and every declaration of the file is named in the README.

**Source locators** (LSABC26 at its commit; files Completion.lean, GeneratedHom.lean, Subquotient.lean, LogVolume.lean, Lib/LinearAlgebra/Rank/Sylvester.lean, Lib/ValuedLattice/Basic.lean, and the "located only" Sections/Subbundle.lean, all read). All 15 sampled sections and the 5 others have their cited declarations in the cited file, with the hypotheses the README attributes to them: I looked up every declaration name that the 20 source notes cite (more than fifty), and each is in the file named. Where the README is more general than the source it says so, and I checked each such claim by its route: sets D_ι instead of formula-indexed families and the uniqueness (9.1–9.3); a localisation and val₀ instead of a fraction field and dimension modules (11.1; source: `[Field K] [IsFractionRing O K]`, `RankModule`); real length, arity one only and no closedness in the definition (12.1; source: `n : ℕ`, `BoundedOrder` and `val_top` in every arity, `isClosed`); completeness of the families instead of closedness in a complete N (12.4). Subbundle.lean does complete a calculus and take the images of constant least and greatest families as bounds (LSABC26, Sections/Subbundle.lean, lines 100 and 131–138 of its text), as 10.4 says.

**Adversarial table** (values computed here).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.1 isometry | normalised field calculus of K, g ≡ ⊤; identity into val = dim + 5·#ι | g ≡ ⊤: (i) ⊤ ∩ t⁻¹⊤ = ⊤ holds, (ii) 0 ≠ 1, d(g0, gK) = 0 against d(0, K) = 1. Shifted identity: both differences equal, d unchanged, values +5·#ι | (ii) needed; only differences matter | none |
| 9.2 extension (headline) | K² normalised, D = {A × A}; reduction mod π; zero ring; empty arity | arity one D = {0, K²}, d(ℓ, 0) = d(ℓ, K²) = 1/2, so not dense; identity and swap agree on D, differ at K·(1,0). Mod π: r(K ∩ (π)⁻¹0) = 0 against rK ∩ (π̄)⁻¹r0 = k. Zero ring: one object per arity, statement trivial. Lean: `(1).map (algebraMap O R) = 1`, so t = 1 is available over O | density needed for uniqueness; (b) is not automatic for reductions | none |
| 9.3 formula families | trivial M, T ≠ ∅; T = ∅, O ≠ 0 | trivial M: d(φw, φw′) = 0 forces ψ(w) = ψ(w′). T = ∅: V = ∅, so [k; p] onto forces E ⊔ ι = ∅; no formula in nonempty arity, (a) fails | sound | none |
| 10.1 extended operations | field calculus with val = 0; lattice calculus; associativity at objects | val = 0: d ≡ 0, K̂ = 0̂ although 1 ∉ hom(K, 0). d(π^a·O, π^b·O) = −2·min(a,b) + a + b = abs(a − b). E ≥ s(tA + B) + D iff st ∈ hom(A,E), s ∈ hom(B,E), D ≤ E iff E ≥ (st)A + (sB + D) | sound | none |
| 10.2 completion (headline) | (P5)/strictness; (P4) converse; dyadic calculus; universe of the Lean statement | 1X + X′ = X′ gives d = 2v(X′) − v(X) − v(X′) = v(X′) − v(X) ≥ 0, and 0 forces X = X′. Dyadic: values ⌊4^n/3⌋/4^n = 1/4, 5/16, 21/64 → 1/3, increasing since 4⌊4^n/3⌋ ≤ ⌊4^(n+1)/3⌋; 1/3 is not dyadic. `Completion (C.Object ι)` lies in the universe of `C.Object ι`, so `Ĉ : CalculusData.{u, w} R` exists | sound | none |
| 10.3 strict and complete | finite field calculus, ℤ/4, lattice calculus | tÂ + B̂ = B̂ gives (tA + B)^ = B̂, d(tA + B, B) = 0, tA + B = B; integer or finitely many distances, so complete | sound | none |
| 10.4 bounds (unsampled, used by 10.6) | shifted calculus c_ι; val = 0 | c: val ⊥₁ = 0, val ⊤₁ = 1, val ⊥ = 1 in arity two; (P6) gains c_ι + c_κ on both sides; not a dimension module. Empty arity: 1 = 0 lies in every hom | sound | none |
| 10.5 universal property (headline) | f = identity on the dyadic calculus; an arbitrary completion (Lean form) | d(fA, fA′) = val fA + val fA′ − 2·val f(A ∩ 1⁻¹A′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = d(A, A′) by (P6) at t = 1; so jA = jA′ forces fA = fA′ in a strict N. Dyadic N: r would give a subspace of value 0 + 1/3 | completeness of N needed; (c) holds for every completion | none |
| 10.6 comparison | complete input; dyadic calculus; infinite distances in the supplier's N | rel(Â, B̂) = v(Â) − v((A ∩ 1⁻¹B)^) = rel(A, B). The image of φ has finite pairwise δ, hence so has its closure; χ isometric, range complete, closed, dense, so onto | sound | none |
| 11.1 generators (headline) | doubling over 𝔽₂; V_u a line; T = ∅ | doubling: σ(v)(∏V) = A × A with halved dimension dim A, (iii) holds. Line: 1/2 against 1 at v = (1), a = (u). T = ∅: (ii) fails. val ψ(w) − val ψ(w′) = val₀ψ(w) − val₀ψ(w′) in one arity, since val ⊥_ι cancels | sound; (iii) needed | none |
| 11.2 equivariance | f = id, c the swap of 𝔽₂² | b(w(U)) = w(U∘f) = w_f(U); c(w(V)) = w_f(V); swap fixes every A × A, so r = c∘r | sound | none |
| 12.1 subquotients | ℤ/4 above 2·(ℤ/4)^ι; all subgroups; lattices between π^n and 1; {(K^n)^ι} | m = 1 − 1/2 = 1/2, 𝔞 = 2ℤ; members 1, 2, 5 (subgroups of (ℤ/2)^ι) among 1, 3, 15 subgroups. m = 1, 𝔞 = 4ℤ. m = 0 − (−n) = n, 𝔞 = π^n·O, and t(π^n·O)^ι ⊆ (π^n·O)^κ gives stability. m = 0, 𝔞 = K | sound | none |
| 12.3 change of scalars | ℤ/4 → 𝔽₂; lifts of sums and products | val_ℓ A = (length(A)/2 − #ι/2)/(1/2) = length(A) − #ι = dim_𝔽₂(A/2·(ℤ/4)^ι). lift(s + t) − lift(s) − lift(t), lift(st) − lift(s)·lift(t), lift(1) − 1, lift(0) all have entries in 𝔞 | sound | none |
| 12.4 dimension module (headline) | Lean form field by field; dyadic calculus; K²/L; zero ring | zero, add, smul, one, mul, (P3), (P4) by 12.2 on lifted matrices; (P5), strictness by m > 0; value of `bot ι` is 0; greatest member has (val ⊤_ι − val ⊥_ι)/m = #ι by 12.1(b); `objDist` of 𝒲_ℓ is d_N/m since (1).map lift ≡ 1. Dyadic: 𝔞 = 0, 𝒲_ℓ fails (R2). Zero ring: one object per arity, m = 0, excluded by `hm` | true as stated | none |
| 12.5 restriction (unsampled) | stabiliser of a line L in GL₂(K); A ↦ π·A | length 1 − 1/2 = 1/2; val_ℓ A = dim A − #ι = dim(A/L^ι); scalars fix every subspace of (K²/L)^ι. π·(π^n·O)^ι = (π^(n+1)·O)^ι, value −n − 1 < −n | sound | none |
| 13.1 log-volume functions | C·#κ; κ′ = ∅ without the row count; rank of columns labelled 1; zero ring; N(a, v) | C·#κ: equality in (V1)–(V3). Without #κ′ = #κ: 0 ≤ −1. Columns labelled 1: column i′ of vθ with a′ = 1 lies in the span of columns of v labelled 1; wrong direction gives 1 ≤ 0. Zero ring: l·v·θ is any zero matrix with #κ rows, so vol = f(#κ), f additive, f = C·#κ. N: (col) then (row) give (V1), N(a, 0) = 0 excludes C ≠ 0. (d): vol(diag(v, v)) = vol(v) and = 2·vol(v) | sound | none |
| 13.2 vol of formulas | box(1) twice, t = (1), over 𝔽₂; box(0) → box(1); route of (b) | tw + w′: output (1 1), vol 1; w ∩ t⁻¹w′: rows [[1,1],[1,0]], vol 2 − 1 = 1; 1 + 1 = 1 + 1. θ serves t between boxes iff θ = t. DQ(x, x′) = (kx, k′(θx + x′), p′(θx + x′)) = 0 gives kx = 0, k′x′ = 0, px + p′x′ = 0 = Δ(x, x′); Q has θ in rows V′, columns V, label-increasing from (λ, λ′) to itself | sound | none |
| 13.3 calculus C_vol | box(a) and box(a) ∩ 1⁻¹box(a); C·#κ; T = ∅; (P4) | one and two variables, each below the other, equal value: not strict. vol(w) = C(#E + #ι) − C·#E = C·#ι, d ≡ 0. (0 \| 1) serves −t: p′x′ = −tpx on the solutions; [θ; θ′] with θ′ serving −ts gives tpθx″ + p′θ′x″ = 0 | sound | none |
| 13.4 realisation (headline) | columns labelled 1 over 𝔽₂; C·#κ; universe | w ↦ w(U) is onto the subspaces of 𝔽₂^ι and keeps values and both operations, so Ĉ is the field calculus; (d): dim = rank of the columns of (v \| 1) labelled 1. C·#κ: one subspace per arity, both sides C·#κ. `LabelledFormula R T ι` lies in `Type (max u v 1)`, as the Lean statement asks | sound | none |
| 13.5 symmetries (headline) | translations on T = ℤ; d = −g; T = ∅ in the Lean form; R = 0 | greatest label sum of a basis: #(B′ ∩ {≥ s}) ≤ rank of the columns of v labelled ≥ s = #(B ∩ {≥ s}), summed over s with #B = #B′; d(g) = g; val U(a) = a. d = −g: a + g ≠ a − g. T = ∅, R ≠ 0: the hypothesis is void, d need not be additive, the conclusion would fail, so `[Nonempty T]` is needed; with T ≠ ∅ the hypothesis at v = (1) gives d(gh) = d(g) + d(h). R = 0: d = 0, c = id | sound | none |

**Supplier citations.** DMDS = DimensionModulesAndDefinableSubspaces (a package on the board, earlier in the merge order; read as its accepted design and at its package head, whose section ids are the same), CRLF = ContinuousRankLatticesAndFiltrations, RMRF = RealisationOfMatrixRankFunctionals, LSRSP = LatticeSystemsWithRealScalingAndPlaces (each at its open head).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DMDS §3.1 | yes | yes | A ⊓ A′ = A ∩ 1⁻¹A′, part (a) |
| 9.1 | DMDS §4.1 | yes | yes | rel, d = rel + rel, rel = 0 iff ≤ |
| 9.2 | DMDS §1.2 | yes | yes | uniform continuity of the operations, val 1-Lipschitz, (c) |
| 9.2 | DMDS §4.1 | yes | yes | d a metric, (c) |
| 9.2 | DMDS §7.1 | yes | yes | criterion (c) for laxness |
| 9.2 | DMDS §7.2 | yes | yes | reductions, 1-Lipschitz (a) |
| 9.3 | DMDS §3.1 | yes | yes | meets |
| 9.3 | DMDS §4.1 | yes | yes | metric |
| 9.3 | DMDS §8.1 | yes | yes | formulas, w ∩ t⁻¹w′ |
| 10.1 | DMDS §1.1 | yes | yes | rules (a)–(c), (P3), (P5) |
| 10.1 | DMDS §1.2 | yes | yes | (a) distance formula, (c) |
| 10.2 | DMDS §1.1 | yes | yes | (a), (c) |
| 10.2 | DMDS §1.2 | yes | yes | distance, completeness in an arity |
| 10.2 | DMDS §2.1 | yes | yes | strict calculi |
| 10.3 | DMDS §3.3 | yes | yes | (a) |
| 10.3 | DMDS §4.1 | yes | yes | (c) |
| 10.3 | DMDS §7.3 | yes | yes | exact maps |
| 10.4 | DMDS §1.1 | yes | yes | (c) |
| 10.4 | DMDS §1.3 | yes | yes | products exist in every calculus |
| 10.4 | DMDS §6.1 | yes | yes | (R1)–(R4), (a) |
| 10.5 | DMDS §1.2 | yes | yes | (a) |
| 10.5 | DMDS §3.1 | yes | yes | (a) |
| 10.5 | DMDS §4.1 | yes | yes | (c) |
| 10.5 | DMDS §7.2 | yes | yes | definition of a reduction |
| 10.6 | DMDS §3.4 | yes | yes | images and preimages against ⊥, ⊤, (b) |
| 10.6 | DMDS §5.1 | yes | yes | the submodule system of points |
| 10.6 | DMDS §5.2 | yes | yes | measured system, δ = d, completeness, (a)–(b) |
| 10.6 | CRLF §9.3 | yes | yes | morphisms: bounded-lattice maps commuting with images and preimages |
| 10.6 | CRLF §10.1 | yes | yes | δ complete in a strict complete measured system |
| 10.6 | CRLF §11.6 | yes | yes | completion, universal property with a constant c ≥ 0 (used with c = 1) |
| 11.1 | DMDS §3.2 | yes | yes | boxes, (b) |
| 11.1 | DMDS §4.6 | yes | yes | val₀; (b), (d) need only ⊥ |
| 11.1 | DMDS §8.2 | yes | yes | (a), (b); N needs only a least subspace |
| 11.1 | DMDS §8.3 | yes | yes | definable subspaces |
| 11.1 | DMDS §8.5 | yes | yes | clearing denominators over a localisation |
| 11.2 | DMDS §7.2 | yes | yes | (a) |
| 11.2 | DMDS §7.3 | yes | yes | (b), equivariance |
| 11.2 | DMDS §8.2 | yes | yes | relabelling, (a) |
| 11.2 | DMDS §8.4 | yes | yes | (a), for every exact map |
| 12.1 | DMDS §1.1 | yes | yes | axioms |
| 12.1 | DMDS §2.1 | yes | yes | strictness |
| 12.1 | DMDS §3.4 | yes | yes | (a) |
| 12.1 | DMDS §4.6 | yes | yes | (a) mass formula |
| 12.2 | DMDS §1.1 | yes | yes | (c) |
| 12.2 | DMDS §3.3 | yes | yes | (c) |
| 12.3 | DMDS §1.1 | yes | yes | axioms |
| 12.3 | DMDS §2.1 | yes | yes | strictness |
| 12.3 | DMDS §3.1 | yes | yes | joins and meets as t = 1 |
| 12.3 | DMDS §4.1 | yes | yes | (b)–(c) |
| 12.4 | DMDS §1.2 | yes | yes | completeness |
| 12.4 | DMDS §6.1 | yes | yes | (R1)–(R4) |
| 12.5 | DMDS §7.3 | yes | yes | exact maps and their monoid, (c) |
| 13.1 | RMRF §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k; identity from a′ to a when a′ ≤ a |
| 13.2 | DMDS §8.1 | yes | yes | formulas and the two operations on them |
| 13.2 | RMRF §1.1 | yes | yes | products of label-increasing matrices |
| 13.3 | DMDS §1.1 | yes | yes | (P0)–(P6) |
| 13.3 | DMDS §8.1 | yes | yes | box formulas |
| 13.4 | DMDS §3.2 | yes | yes | (b) |
| 13.4 | DMDS §8.1 | yes | yes | tw + w′ |
| 13.5 | DMDS §7.3 | yes | yes | exact maps |
| 13.5 | DMDS §8.1 | yes | yes | relabelling |
| Checks of Layers 9–11 | DMDS §§4.1, 4.6, 5.2, 6.1, 7.2, 7.3, 8.3 | yes | yes | each cited Check is there: val = dim + 5·#ι, reduction modulo π, the dyadic sequence, doubling, definability from ∅ |
| Checks of 12.4 | DMDS §§2.1, 4.1, 5.3, 6.2 | yes | yes | lattice systems as strict calculi; 4.1(e); 5.3(c); 6.2(b) |
| Checks of 12.4 | CRLF §12.3 | yes | yes | sub-quotients; the case κ = 1 is the one used |
| Checks of 12.4 | LSRSP §§3.2, 4.1, 9.1, 9.3 | yes | yes | ind(scale_t o) = −t, so length 1; (C1) and (C4) make the closed subspaces between scale_1(o^ι) and o^ι the lattices between them; 9.3(a) gives 𝔞 = Pℤ |
| Checks of 13.1 | RMRF §§6.1, 6.2 | yes | yes | (zero), (row), (col), (tri); N ≥ 0 and equality in (diag) |
| Checks of 13.2 | DMDS §8.2 | yes | yes | (b) |

**Direction of supply.** The dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. The section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. All four suppliers are earlier in the merge order; LogVolumesOfLabelledMatricesAndTheirModels is named as a consumer and as the owner of convex log volumes, never as a supplier, and it exists as a package on the board whose design cites §§10 and 13 here. No gap, no "must provide" line; `additions.json` is empty and nothing is added to a supplier.

**Duplication and ownership.** Searched by object over main and the open roadmap pull requests: log-volume functions, submodule calculi, subquotients of a family of subspaces, dimension modules: no other owner. The base roadmap hands exactly these five subjects to this one in its scope, and keeps the completion and sub-quotients of measured systems with ContinuousRankLatticesAndFiltrations §§11.6 and 12.3, which 10.6 and a Check of 12.4 compare with and do not restate. ContinuousRankLatticesAndFiltrationsPartIII §6.2 extends val-preserving maps from a dense sublattice of one continuous rank lattice with ⊤; 9.2 extends families over all arities that commute with relative preimages along a ring map, between calculi without ⊥ or ⊤: another object, and 9.2 does not need it.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, RealisationOfMatrixRankFunctionals, ArithmeticGaussianGeometriesPartII (and EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main, unrelated); nothing shared.

**Organisation.** The layers are named by their mathematics and no sentence says the roadmap follows the source. The order is forced except for Layer 12, which needs only the base roadmap.

**Metadata.** `topic = "math.RA"`, `core = true`: algebra, correct. The manifest records the one cited work, with no local path.

Downstream use: the realisation theorem (13.4 with 13.5; taken from the consumer named in the README), 12 clauses: commutative ring → Mathlib `CommRing`; nonempty preorder of labels → Mathlib; log-volume function → 13.1 `LogVolumeFunction`; strict calculus → DMDS §2.1, restated `CalculusData.IsStrict`; complete in every arity → DMDS §1.2, `CalculusData.IsComplete`; subspaces U(a) increasing in a → 13.4(b); boxes → DMDS §3.2, `CalculusData.IsBox`; label-increasing matrices → RMRF §1.1, `IsLabelIncreasing`; value of v(∏U(a_i)) + ∏U(b_j) → 13.4(d) with Mathlib `Matrix.fromCols` and `Sum.elim`; monoid action on labels → Mathlib `MulAction`; exact maps → DMDS §7.3, `CalculusData.IsExactMap`; shift of values by #ι·d(g) → 13.5. Stated in Lean and elaborated.

Downstream use: the extension theorem (9.2; the tool the other layers and the source's later constructions call), 8 clauses: ring map σ → Mathlib `RingHom`; O-algebra R → Mathlib `Algebra`; strict M, strict complete N → DMDS §§1.2, 2.1; dense stable sets D_ι → the distance of DMDS §1.2, `CalculusData.objDist`; relative preimages along σ(t) → `CalculusData.relPreimage` with Mathlib `Matrix.map`; differences of values → `CalculusData.value`; reduction along σ → DMDS §7.2, `CalculusData.IsReduction`; uniqueness → 9.2(c). Stated in Lean and elaborated.

Downstream use: complete subquotients are dimension modules (12.4; what the Scope names for reduction modulo prime powers), 7 clauses: subquotient → 12.1 `CalculusData.IsSubquotient`; least members and positive length → 12.1(b); annihilator → 12.1, Mathlib `Ideal`; ring map to R/𝔞 with a lift → Mathlib `Ideal.Quotient.mk`; the calculus 𝒲_ℓ → 12.3 `CalculusData.subquotientCalculus`; completeness of the families → `CalculusData.objDist`; dimension module → DMDS §6.1, `CalculusData.IsDimensionModule`. Stated in Lean and elaborated.

## Not verifiable

- How the content repository's tools read a section id that follows a roadmap's name without a section sign (N01): the roadmap is not in the content tree, and the section check does not report the edges it reads.
- Whether the release of Alpöge et al. itself carries the notions of this roadmap: I read only the rewriting that the manifest records, not that release.
- The base roadmap is neither on main nor in an open pull request; it was read as its accepted design in this checkout and at its package head on the board. Its section ids are the same in both, but they are fixed only when it reaches main.

Automatic checks set aside as false positives: the citation lead "DimensionModulesAndDefinableSubspaces §8.1: no roadmap on main or in an open pull request" (the roadmap is a package on the board, earlier in the merge order, and its §8.1 states labelled formulas); the 18 "Lean names found nowhere" (each is a declaration of this package's own `Suggested.lean`); the same-name library hit for `IsComplete` (Mathlib's `IsComplete` is a predicate on a set of a uniform space; `CalculusData.IsComplete` is completeness of a calculus in every arity, in another namespace).

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline (9.2, 10.2 with 10.5, 11.1, 12.4, 13.4 with 13.5) cites only LSABC26, the repository lsernau/abc-lean, unrefereed and machine-written by its own README. Decision 1 names the Alpöge release, of which it is a rewriting: does the decision extend to it?
- **Scope.** Marked as the roadmap's own, with no source: 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, and real lengths in Layer 12. Their routes were checked in full.
- **Licence.** LSABC26 states Apache-2.0 (copyright Anthropic PBC); `sources.toml` classes it as an author's page. `LogVolumeFunction` in `Suggested.lean` has the three laws, the field name `vol` and the binder names of the structure `LogVolume` in src/New/Foundations/RankModule/LogVolume.lean; declaration names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d27abb8be9693a2d58aed0b276e6719f8a735e07", "job": "REV-PKG-DimensionModulesAndDefinableSubspacesPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
