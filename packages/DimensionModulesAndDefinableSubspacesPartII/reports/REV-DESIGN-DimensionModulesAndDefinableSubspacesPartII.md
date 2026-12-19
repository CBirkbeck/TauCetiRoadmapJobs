<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39862#issuecomment-7875175214 -->
Review (claude) of 0c95bef

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed, six files read at its commit); it is a rewriting of the Alpöge et al. release, not that repository, so I do not apply the maintainers' decision 1. No refereed source is cited. The same line was written for the base roadmap.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 1 source (the 15 sampled sections and 9.2, 10.4, 10.5, 13.1, 13.2 and 13.4, against the docstrings and statements of six files of LSABC26); none shared beyond statements of a dozen words that can be written one way only; largest share LSABC26, 21 of 21 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (Completion.lean is split over Layers 9 and 10 in the opposite order, 10.3–10.6 have no counterpart, and the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5; Layer 12 depends on none of them).

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester matrix rank functions (Li 2021); the source presents completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated; this rests on the Check of 13.1 and the source's docstrings.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Members must be kept" of 12.5 says that (π·O)^ι lies outside the lattices between (π^n·O)^ι and O^ι, which is false for every n ≥ 1

   The Check (12.5, second bullet, line 411) is the only negative control of the hypothesis "φ maps members to members", and an implementer who tests a formal statement against it finds that the witness does not fail. For n ≥ 1 we have π^n·O ⊆ π·O ⊆ O, so (π·O)^ι is a member of the subquotient of 12.1 (third Check); the image of O^ι under A ↦ π·A stays inside. For n = 0 the family is {O^ι}, the length is 0, and 12.3 and 12.5 (which assume m > 0) do not apply. So the sentence is false in every case in which 𝒲_ℓ exists. The conclusion "it does not restrict" is true, for another member: A ↦ π·A sends the least member (π^n·O)^ι to (π^(n+1)·O)^ι, which does not contain (π^n·O)^ι.

   The smallest change: replace "sends O^ι to (π·O)^ι, outside the lattices between (π^n·O)^ι and O^ι" by "sends the least member (π^n·O)^ι to (π^(n+1)·O)^ι, which is not among the lattices between (π^n·O)^ι and O^ι". Tested on n = 1: π·(π·O) = π²·O ⊉ π·O. The corresponding test of 12.5 in `design/plan.json` ("moves O^ι out of [(π^nO)^ι, O^ι]") needs the same change.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. The design needs one change: a Check of 12.5 gives a witness that is false for every length for which the section is defined (R01, P2). Apart from that sentence I recomputed every statement, route and Check of the five layers and found nothing false, vacuous or unowned; every sampled locator, supplier citation and library name resolves. There are two small corrections and two format notes, none blocking.

Source independence: 21 passages compared with 1 source (the 15 sampled sections and 9.2, 10.4, 10.5, 13.1, 13.2 and 13.4, against the docstrings and statements of six files of LSABC26); none shared beyond statements of a dozen words that can be written one way only; largest share LSABC26, 21 of 21 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (Completion.lean is split over Layers 9 and 10 in the opposite order, 10.3–10.6 have no counterpart, and the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5; Layer 12 depends on none of them).

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester matrix rank functions (Li 2021); the source presents completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated; this rests on the Check of 13.1 and the source's docstrings.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed, six files read at its commit); it is a rewriting of the Alpöge et al. release, not that repository, so I do not apply the maintainers' decision 1. No refereed source is cited. The same line was written for the base roadmap.

## C01 — The Scope sentence "Its reduction over ℚ (§9.3(b)) is a localisation, not a subquotient" misdescribes the family

LatticeSystemsWithRealScalingAndPlaces §9.3(b) puts a ℚ-structure on the same system M of its §9.1, whose distinguished subspaces are the closed subspaces between scale_1(o^ι) and o^ι: the very family that the third Check of 12.4 shows to be a subquotient. What fails is the change of scalars of 12.3: under the trivial scalar condition q·o = o for every nonzero integer q, so no nonzero q maps o into scale_1(o) (their values differ by 1), the annihilator is 0, and there is no ring map ℚ → ℤ/0 = ℤ. Would the sentence read "Its coefficients ℚ (§9.3(b)) are not a change of scalars of 12.3: there the annihilator is 0 and ℚ does not map to ℤ; the ℚ-structure comes from inverting the integers"?

## C02 — The Check "Length zero" of 12.1 names the field calculus of K for a family that lives in the field calculus of K^n

The family {(K^n)^ι} (line 345) consists of the greatest subspaces of the field calculus of K^n; in the field calculus of K, as the Conventions of the base roadmap define it (n = 1), (K^n)^ι is not a subspace of arity ι unless n = 1. Write "In the field calculus of K^n". The computed values (m = 0, 𝔞 = K) are right: t⊤ + ⊤ = ⊤, ⊤ ∩ t⁻¹⊤ = ⊤, and every scalar maps ⊤ into ⊥ = ⊤.

## N01 — Two bullets of "Downstream consumers" name no consumer

The second bullet names planned roadmaps that use "nothing of this roadmap", and the third describes what the source development does; neither is a roadmap that uses a section here. They would sit better as a sentence of the Scope, or go.

## N02 — The names proposed in the plan sit in a namespace the base roadmap also uses

`design/plan.json` proposes `SubmoduleCalculus.…` names, and the Conventions say the Lean file restates definitions of the base roadmap "with identical bodies". At the package stage the restated definitions need this roadmap's own namespace, so that no declaration has the fully qualified name of one in the base roadmap's file.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 (a), (b) isometry | normalised field calculus of K, g ≡ ⊤; identity into val = dim + 5·#ι | (i): ⊤ ∩ t⁻¹⊤ = ⊤ holds, (ii) fails, d(⊤, ⊤) = 0 ≠ 1 = d(0, K); second: values +5·#ι, d = val A + val A′ − 2·val(A ⊓ A′) unchanged | holds; (ii) needed | none |
| 9.2 existence, uniqueness | K² normalised, D = {A × A}; reduction mod π with A = K, t = (π), B = 0 | D(1) = {0, K²}, d(ℓ, 0) = d(ℓ, K²) = 1/2, so not dense; identity and swap agree on D, differ at K·(1, 0); r(A ∩ t⁻¹B) = 0, rA ∩ σ(t)⁻¹rB = k | holds; density needed | none |
| 9.3 formulas | trivial calculus, T ≠ ∅; T = ∅ over O ≠ 0 | all ψ(w) of one arity at distance 0; [k; p] : O^∅ → O^(E ⊔ ι) onto forces E = ι = ∅, so (a) fails in nonempty arity | holds | none |
| 10.1 (a)–(d) | field calculus with val = 0; lattice calculus; associativity at objects | d ≡ 0, K̂ = 0̂ with 1 ∉ hom(K, 0); d(π^a·O, π^b·O) = abs(a − b); E ≥ s(tA + B) + D ⇔ st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E ⇔ E ≥ (st)A + (sB + D) | holds | none |
| 10.2 strict calculus | (P2)–(P4) by the identities; strictness; dyadic sequence | (st)X + Z = s(tX + Y) + Z = sY + Z = Z; d(X, X′) = v(X′) − v(X) when 1X + X′ = X′; values ⌊4^n/3⌋/4^n → 1/3, not dyadic | holds | none |
| 10.3 strict, complete | finite strict calculi; lattice calculus | tÂ + B̂ = B̂ ⇒ tA + B = B by injectivity; integer distances, complete, no ⊥ or ⊤ | holds | none |
| 10.4 least and greatest | empty arity; val + c_ι on K; val = 0 | identity = Σ i_j p_j, zero matrix in arity ∅; val ⊥ = 1 in arity two, so (R3) fails; one point per arity, value 0 | holds | none |
| 10.5 universal property | f = identity of the dyadic calculus | d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = d(A, A′) by (P6); r would need a subspace of value 1/3 | holds; completeness of N needed | none |
| 10.6 comparison | dimension module; dyadic calculus | χ isometry of strict systems, image complete hence closed, contains the dense image; both completions of mass 1 | holds | none |
| 11.1 generators | doubling over 𝔽₂; V_u a line | val₀(A × A) = dim(A × A)/2 = dim A; line: 1/2 against 1 | holds; (iii) needed | none |
| 11.2 equivariance | swap of 𝔽₂² | c fixes 0, 𝔽₂² and every A × A, so r = c∘r | holds | none |
| 12.1 subquotients | ℤ/4 above 2·(ℤ/4); all subgroups; lattices; length 0 | m = 1 − 1/2 = 1/2, 𝔞 = 2ℤ, 1, 2, 5 members among 1, 3, 15 subgroups; m = 1, 𝔞 = 4ℤ; m = 0 − (−n) = n, 𝔞 = π^n·O; m = 0 ⇔ 1 ∈ 𝔞 | holds | C02 |
| 12.2 annihilator matrices | even matrices on ℤ/4; (2) on a non-member | t = Σ e_k·(t_ki)·e_iᵀ with e_iᵀ ∈ hom(A, ⊤₁), e_k ∈ hom(⊥₁, B); (2)·ℤ/4 ≠ 0 | holds; members needed | none |
| 12.3 change of scalars | ℤ/4 → 𝔽₂; lattices → O/π^n; S = R | (length/2 − #ι/2)/(1/2) = length − #ι = dim_(𝔽₂); (val A + n·#ι)/n = length(A/(π^n·O)^ι)/n; (P6) loses val ⊥_ι + val ⊥_κ on both sides | holds | none |
| 12.4 dimension module | dyadic; finite-mass sub-quotient; closed system mod P | (R2) fails for the dyadic family; val_ℓ S = rel(S, B^ι)/rel(A, B); ind(o) − ind(scale_1 o) = 0 − (−1) = 1, 𝔞 proper and contains P, so 𝔞 = Pℤ | holds; completeness needed | none |
| 12.5 restriction | stabiliser of a line L of K²; A ↦ π·A | m = 1 − 1/2, val_ℓ A = dim A − #ι = dim(A/L^ι), scalars fix every subspace of (K²/L)^ι; π·O^ι = (π·O)^ι ⊇ (π^n·O)^ι for n ≥ 1, a member | statement holds; second Check false | R01 |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; rows dropped; columns labelled 1; zero ring; no rows | equality throughout; 0 ≤ −1 fails without #κ′ = #κ; (1) from (1) to (0) would give 1 ≤ 0; vol depends on #κ only and is additive; vol(diag(v, v)) = vol(v) = 2·vol(v) | holds | none |
| 13.2 (b), (c) | box(1), t = (1) over 𝔽₂; DQ(x, x′) = 0 | vol(tw + w′) = 1, vol(w ∩ t⁻¹w′) = 2 − 1, 1 + 1 = 1 + 1; kx = 0, k′x′ = 0, px + p′x′ = 0, so Δ(x, x′) = 0; rows #E + #ι + #E′ on both sides | holds | none |
| 13.3 calculus | (P3), (P4) by blocks; box(a) against box(a) ∩ 1⁻¹box(a) | (θ | θ′) on (x, 0) and (0, x′); [θ; θ′] gives tpθx″ + p′θ′x″ = tsp″x″ − tsp″x″ = 0; one and two variables, equal value | holds; never strict | none |
| 13.4 realisation | columns labelled 1 over 𝔽₂; C·#κ | v·box(a) + box(b) has output (v | 1) and no equation, value vol((v | 1), (a, b)); completion is the field calculus of 𝔽₂; both sides C·#κ | holds | none |
| 13.5 symmetries | T = ℤ, largest label sum of a basis; d(g) = −g | val ψ_g(w) = vol(w) + (#E + #ι)·d − #E·d; N′(s) ≤ N(s) for all s with #B′ = #B gives (V1); vol((1), (a + g)) = a + g ≠ a − g | holds | none |
| Headline: extension | as 9.2 | as above | holds | none |
| Headline: completion | as 10.2 and 10.5 | as above | holds | none |
| Headline: subquotients | as 12.3 and 12.4 | as above | holds | none |
| Headline: log volumes | as 13.4 and 13.5 | as above | holds | none |

## Supplier citations

The base roadmap is read in its accepted design (`packages/DimensionModulesAndDefinableSubspaces/design/README.md`), the other three at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | DimensionModulesAndDefinableSubspaces §§3.1, 4.1 | yes | yes | A ⊓ A′ = A ∩ 1⁻¹A′; rel, d = rel + rel, metric |
| 9.2 | DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 7.1, 7.2 | yes | yes | 1.2(c) continuity; 7.1(c) laxness criterion; 7.2(a) 1-Lipschitz |
| 9.3 | DimensionModulesAndDefinableSubspaces §§3.1, 4.1, 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula |
| 10.1 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2 | yes | yes | rules (a)–(c); pseudometric, uniform continuity |
| 10.2 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1 | yes | yes | strictness as defined in 2.1 |
| 10.3 | DimensionModulesAndDefinableSubspaces §§3.3, 4.1, 7.3 | yes | yes | 3.3(a); exact maps |
| 10.4 | DimensionModulesAndDefinableSubspaces §§1.1, 1.3, 6.1 | yes | yes | products exist in every calculus; 6.1(a) |
| 10.5 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 4.1, 7.2 | yes | yes | |
| 10.6 | DimensionModulesAndDefinableSubspaces §§3.4, 5.1, 5.2 | yes | yes | 5.2(a), (b): δ = d, completeness |
| 10.6 | ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.6 | yes | yes | morphisms are bounded-lattice maps commuting with images and preimages; universal property with a constant c ≥ 0 |
| 11.1 | DimensionModulesAndDefinableSubspaces §§3.2, 4.6, 8.2, 8.3, 8.5 | yes | yes | 8.2(b) needs only ⊥; 8.5 over a localisation |
| 11.2 | DimensionModulesAndDefinableSubspaces §§7.2, 7.3, 8.2, 8.4 | yes | yes | 8.4(a) needs no condition on φ⊥ |
| 12.1 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.4, 4.6 | yes | yes | 3.4(a), 4.6(a) from arity one |
| 12.2 | DimensionModulesAndDefinableSubspaces §§1.1, 3.3 | yes | yes | 3.3(c) |
| 12.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.1, 4.1 | yes | yes | |
| 12.4 | DimensionModulesAndDefinableSubspaces §§1.2, 6.1 | yes | yes | (R1)–(R4) |
| 12.4, Checks | DimensionModulesAndDefinableSubspaces §§2.1, 4.1, 5.3, 6.2 | yes | yes | |
| 12.4, Checks | ContinuousRankLatticesAndFiltrations §12.3 | yes | yes | rank(S) = rel(S, B^ι), mass rel(A, B) |
| 12.4, Checks | LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.1, 9.1, 9.3 | yes | yes | (C4) makes the closed subspaces above scale_1(o^ι) lattices; 9.3(a) P·o = scale_1(o) |
| 12.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |
| 13.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | same direction: t_ki ≠ 0 implies a_i ≤ b_k; identity and product rules |
| 13.1, Checks | RealisationOfMatrixRankFunctionals §§6.1, 6.2 | yes | yes | (col), (row), (tri); equality in (diag) |
| 13.2 | DimensionModulesAndDefinableSubspaces §8.1; RealisationOfMatrixRankFunctionals §1.1 | yes | yes | |
| 13.3 | DimensionModulesAndDefinableSubspaces §§1.1, 8.1 | yes | yes | |
| 13.4 | DimensionModulesAndDefinableSubspaces §§3.2, 8.1 | yes | yes | 3.2(b) product criterion |
| 13.5 | DimensionModulesAndDefinableSubspaces §§7.3, 8.1 | yes | yes | relabelling |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap (the base roadmap's Scope hands exactly these five subjects to a Part II; ContinuousRankLatticesAndFiltrations keeps the completion and sub-quotients of measured systems, which 10.6 and a Check of 12.4 compare and do not restate), no algorithm, no gap, no supplier addition.
- **Sampled sources (15 of 15 read at their locators).** 9.1, 9.3: the distance step and `ValuedModule.exists_extension_of_denseRange` in RM/Completion.lean, with the hypotheses (dense range, both relative-preimage laws, equal differences of values, complete target) as restated. 10.1, 10.2, 10.3: `coe_eq_of_forall_ge_iff`, `coe_mapSup`, `completion_dist`, `mapSup_assoc`, `completionHom` to `val_toSub`, all present. 10.6: marked as the roadmap's own; route checked. 11.1, 11.2: `RankModule.exists_reduction` in RM/GeneratedHom.lean, there for a fraction field and rank modules, as the README says. 12.1–12.5: `Subquotient` (natural n, closed, bounds and value formula in every arity), `annihilator`, `mem_hom_of_map_eq_zero`, `mem_hom_congr`, `valuedModule` to `isUniformInducing_coe`, `rankModule`, `action` in RM/Subquotient.lean. 13.3, 13.5: `mem_mapSup_hom`, `mem_hom_infComap`, `premodule`, `exists_action` in RM/LogVolume.lean. Also read: `LogVolume` and its three laws, `vol_le_of_ker_mul_le_ker`, `eq_of_ker`, `of_isEmpty`, `Matrix.RespectsLabels` with `.one` and `.mul` (Lib/LinearAlgebra/Rank/Sylvester.lean), `DenseRange.exists_continuous_extension` (Lib/ValuedLattice/Basic.lean), and the use of the completion in New/Foundations/Sections/Subbundle.lean.
- **Library names (33 opened at the pinned Mathlib).** In `Topology/UniformSpace/Completion.lean`: `UniformSpace.Completion.completeSpace`, `denseRange_coe`, `UniformCompletion.completeEquivSelf` (complete T0 space), `induction_on`, `induction_on₂`, `induction_on₃`, `extension`, `extension_coe`, `continuous_extension`, `map₂`, `map₂_coe_coe`, `continuous_map₂`. `Topology/MetricSpace/Completion.lean`: `UniformSpace.Completion.dist_eq`, the metric-space instance. `Topology/UniformSpace/UniformEmbedding.lean`: `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsUniformInducing.isComplete_range`. `DenseRange.induction_on₂`, `DenseRange.prodMap`, `isClosed_eq`, `Continuous.ext_on`, `IsClosed.isComplete`, `IsComplete.isClosed`, `Matrix.matrix_eq_sum_single`, `Matrix.fromBlocks`, `Matrix.mulVec_surjective_iff_exists_right_inverse`, `Matrix.mulVec_surjective_iff_isUnit`, `Ideal.Quotient.mk`, `Ideal.Quotient.eq_zero_iff_mem`, `IsLocalization`, `IsFractionRing`: each in the file the README names.
- **Duplication.** The pinned Tau Ceti has no submodule calculus, log-volume function or subquotient of a family of subspaces (its subquotient files are homological). No roadmap on main or open states log-volume functions, the completion of a calculus, or subquotients of a calculus.
- Overlap check: read RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModelsPartII, ArithmeticGaussianGeometriesPartII, GaussianModelsFromPlanarPricesPartII; nothing shared (label-increasing matrices and one-sided functionals: RealisationOfMatrixRankFunctionals, cited; completion and sub-quotients of measured systems: ContinuousRankLatticesAndFiltrations, cited and compared; reduction modulo a prime: LatticeSystemsWithRealScalingAndPlaces, cited).
- **Supplier order.** The dependency check reports: "DimensionModulesAndDefinableSubspacesPartII is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals" and "depcheck: 52 roadmaps, 181 edges, 0 problem(s)": no UPWARD or CYCLE line. The board's merge order now lists the base roadmap right after RealisationOfMatrixRankFunctionals; this roadmap goes after it.
- **Needs.** All 21 sections have a `*Needs:*` line that lists what the statement and route use; citations of other roadmaps carry the full name and a sign; no cycle (9 → 10.5, 11, 13.5; 10 → 13.4; 12 on the base alone).
- **Organisation.** The layers are named by their mathematics and no sentence says the roadmap follows the source.
- Downstream use: realisation with symmetries (13.4(d), 13.5; the plan's consumers), 9 clauses: commutative ring → Mathlib; nonempty preorder of labels → Conventions; log-volume function → 13.1; strict calculus complete in every arity → base §§1.2, 2.1 and 10.2; U(a) → 13.4; boxes → base §3.2; relative image → base §1.1; (v | 1) with labelling (a, b) → Mathlib `Matrix.fromCols` and Conventions; monoid action by exact maps → Mathlib `MulAction`, base §7.3.
- Downstream use: extension theorem (9.2; first headline), 6 clauses: ring map and O-algebra → Conventions; strict calculi → base §2.1; completeness → base §1.2; dense families → Conventions with base §4.1(c); relative preimages along σ(t) → base §1.1 and Conventions; reductions → base §7.2.
- Downstream use: dimension module of a complete subquotient (12.4; third headline), 5 clauses: subquotient → 12.1; annihilator → 12.1; ℓ : S → R/𝔞 → Mathlib `Ideal.Quotient.mk`; 𝒲_ℓ → 12.3; dimension module → base §6.1.

## Not verifiable

- Elaboration: there is no Lean file at the design stage, and this lane does not elaborate.
- The base roadmap exists as an accepted design on the board, not yet as a package or a pull request; every citation of it was resolved against that design, and its section ids may still move before it is ported.
- The source's proofs were read, not compiled.
- Automatic checks set aside as false positives: the section check prints 61 lines of the form "DimensionModulesAndDefinableSubspaces §8.2: no roadmap has that name" (and the same for RealisationOfMatrixRankFunctionals §1.1, ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces), and the citation search lists the base roadmap as found nowhere. The four roadmaps are not on main: three are open pull requests and the base is an accepted design; each cited section was opened there (table above). The check prints no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline (9.2, 10.2 with 10.5, 12.4, 13.4 with 13.5) cites only LSABC26, the repository lsernau/abc-lean (unrefereed, machine-written by its own description). Decision 1 names the Alpöge release, of which this is a rewriting: does it extend to it?
- **Scope.** Marked as the design's own, with no source: 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, and real lengths in Layer 12. I checked their routes in full.
- **Licence.** LSABC26 states Apache-2.0 (NOTICE: Anthropic, PBC); the manifest classes it as an author's page. The design takes statements and examples, no code.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0c95bef3380d071c5788ef01e61a52e5a39aad5f", "job": "REV-DESIGN-DimensionModulesAndDefinableSubspacesPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
