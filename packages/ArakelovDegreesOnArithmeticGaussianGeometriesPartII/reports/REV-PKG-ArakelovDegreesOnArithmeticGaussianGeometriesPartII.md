<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39189#issuecomment-7859775271 -->
Review (claude) of 04c41f3

Verdict: accepted

**Source independence:** 24 passages (the statements of 24 files) compared with 1 source, against the README's sections and the 19 own declarations of `Suggested.lean`; the source is Lean code without prose and no sentence is shared; largest share AAC26, 30 of 30 locator lines; contents compared with AAC26's folders: independent.

**Research link:** the four headlines are the filtration-height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups), where they bound heights of filtered binary forms; this rests on the source files read and on the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed, read in 24 files), which carries all four headlines with larger constants on the mixed alphabet. Field: mathematics. No cited author matches the package's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no unowned prerequisite in the eight layers, `Suggested.lean` elaborates at the pins with `sorry` as its only warning, and every cited supplier section exists and states what is used. All 15 sampled source locators support the statements as written; I read them in 20 files of the source, and 4 further files. There are two small corrections (four `*Needs:*` lines that omit sections their own text uses; an involution attributed to a supplier section that gives a permutation) and two format notes, none blocking.

There was no earlier review of this package and no maintainer note to check.

## C01 — The `*Needs:*` lines of 3.2, 3.4, 8.1 and 8.2 omit sections that their statements and routes use

An implementer who reads the needs line of 3.2 to see what must exist first will not find where the image defect ldef_r and the join defect jdef_r of a general saturated realisation are defined, although (b) and (c) are stated with them. They are the image defect of ArithmeticGaussianGeometriesPartII Layer 3 (its opening paragraph) and the join defect of ArakelovDegreesOnArithmeticGaussianGeometries §1.2(b); the Check of 3.2 cites the latter, and the supplier contracts list "1.1, 1.2 … used in 2.4 and 3.2", but the needs line of 3.2 (line 449) and the Dependencies paragraph of Layer 3 (line 524) name neither. Three more of the same kind, inside the roadmap. The bound of 3.4(a) is stated against δ(S, t), the integral degree defect of 2.1, and the needs line of 3.4 (line 508) lists 3.1–3.3 only. The quantities of 8.1 are defined with S₀(z, R) and t_R(x) "as in 2.7(c)" and with the box defects, bounded "by 6.3", and the needs line of 8.1 (line 903) lists 2.1–2.4 only. Step (vi) of the route of 8.2 (line 940) takes its approximate supermodularity "from 2.4 and 2.5", and neither is on the needs line of 8.2 (line 944). The Dependencies paragraphs of Layers 3 and 8 (lines 524 and 960) repeat the needs lines.

No order changes, between roadmaps or between layers: both suppliers are cited elsewhere in the roadmap, and Layers 3 and 8 already follow the layers they use. The smallest change: add `ArithmeticGaussianGeometriesPartII Layer 3 and ArakelovDegreesOnArithmeticGaussianGeometries §1.2` to the needs line of 3.2 and to the sentence on 3.2 in the Dependencies of Layer 3, `2.1` to those of 3.4, `2.7, 6.1, 6.3` to those of 8.1, and `2.4, 2.5` to those of 8.2.

## C02 — The route of 7.1(b) attributes an involution to EntropyProfilesAndGaussianModels §2.4(b), which gives a permutation

The conjugation step of 7.1(b) (line 767) takes "a size-preserving involution σ of the coordinates that carries I ∖ J onto coordinates outside I ∪ J ∪ S ∪ T and fixes every other coordinate (EntropyProfilesAndGaussianModels §2.4(b))". That section states: a size-preserving injection ι restricted to a finite I extends to a size-preserving permutation that fixes every coordinate outside I ∪ ι(I). It does not say the extension is an involution. The argument does not need one: it uses only that σ carries I ∖ J outside I ∪ J ∪ S ∪ T and moves no other coordinate than those of (I ∖ J) ∪ σ(I ∖ J), which the permutation of §2.4(b) does. The smallest change is "permutation" for "involution" (or one clause saying that the swap of I ∖ J with its image is such an involution).

## N01 — The locator line of 5.2 names BSF/DoubleFactorialLePow.lean without saying what it is cited for

Every other file on that line (line 629) carries its purpose. The file holds the even moments of the standard Gaussian law by double factorials, the source's route to E[Z⁴] = 3; saying so would let a reader see why it is there.

## N02 — Four docstring lines of `Suggested.lean` are longer than 100 characters

Lines 82, 908, 931 and 988 (101, 120, 138 and 102 characters), all inside docstrings.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/Suggested.lean` from the content repository: exit 0, four warnings, all "declaration uses `sorry`" (lines 1100, 1148, 1205, 1281), no error. No `set_option`, no `lemma`, no sorried data, no `variable` line (so no declaration can have lost a section binder; I read each of the 19 own signatures against its README statement and nothing differs), every declaration has a docstring, 1329 lines.

**Restated supplier definitions.** The file restates 68 declarations of supplier roadmaps. I compared each, body and binders, with the companion files of ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations and its Part II, EntropyProfilesAndGaussianModels and its Part II and RealisationOfMatrixRankFunctionals: all 68 agree character for character (after whitespace) with a declaration of the same name there. The 19 declarations of this roadmap occur in none of them. `filtrationLattice` is the infimum of the closed upper bounds, which is the least closed upper bound because LatticeSystemsWithRealScalingAndPlaces §11.2(a) gives one; `placePairing` is (d(o, γ_t)² − d(n, γ_t)²)/(2t) along γ_t = n(t·y°), the normalisation of §12.3(d) there.

**Headline theorems and padding.** Headlines of the README: the Gaussian step estimate 5.2, the box-sum inequality 6.3 with its lattice core 1.1, the invariance estimate 7.4, the asymptotic place 8.2. The first four are stated in `Suggested.lean`; 8.2 is named in the module docstring as not statable, for want of a carrier for places (closed convex B ⊆ X with Λ) in the pinned libraries and in the suppliers' companion files, which I confirmed (LatticeSystemsWithRealScalingAndPlaces and ArithmeticGaussianGeometriesPartII carry the pairing by a predicate for the least closed upper bound and never a place as data). One-tactic probe on a copy: each of the four `sorry` bodies replaced by `first | rfl | (simp; done) | infer_instance | exact le_rfl | (simp_all; done) | trivial`; all four fail. No statement restates a definition, mirrors a Check or treats a boundary case. All 19 backticked names the README gives as this roadmap's own are declared in the file, and they are its 19 own declarations.

**Library names at the pin (Mathlib and Tau Ceti of the content repository's manifest).** `IsModularLattice` (`Mathlib/Order/ModularLattice.lean`), `MeasureTheory.exists_le_setAverage` (`Mathlib/MeasureTheory/Integral/Average.lean`), `Real.le_sqrt_of_sq_le` (`Mathlib/Analysis/Real/Sqrt.lean`), `MonotoneOn.sum_le_integral` and `AntitoneOn.sum_le_integral` (`Mathlib/Analysis/SumIntegralComparisons.lean`), `Real.binEntropy`, `Real.binEntropy_strictMonoOn` (on [0, 1/2]), `Real.binEntropy_strictAntiOn` (on [1/2, 1]), `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`), `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`), `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`), `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`), `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`, value 3·v²): all present, with the statements the README uses. Searched by object: neither library has a submodule system, a box defect, a filtration height or an Arakelov degree in this sense; Tau Ceti has the degree of a hermitian bundle over a number field (`TauCeti/Examples/NumberTheory/NumberField/HermitianBundle/Degree/Basic.lean`), the classical notion that the README's Conventions set apart.

**Dependency check.** Output: `depcheck: 47 roadmaps, 163 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier is on main (CATZeroSpaces; SlopesOfHermitianVectorBundles and ArakelovGeometryAndAbelianHeights, cited for comparison only) or earlier in the merge order. No `*Needs:*` line or Dependencies paragraph lists another roadmap's sections after a singular sign: all 30 needs lines and 8 Dependencies paragraphs write `§§` for lists and the roadmap's full name. No gap token and no "must provide" line anywhere. The five statements the design planned for suppliers are sections 1.1–1.5 of this roadmap, each with its sentence saying where it belongs, as the rule for suppliers that are still pull requests requires; `additions.json` records them so, and there is no unit file to review.

**Supplier citations, resolved now.** ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, its Part II, ArithmeticGaussianGeometriesPartII and RealisationOfMatrixRankFunctionals at the heads of their open pull requests; CATZeroSpaces on main; ArakelovDegreesOnArithmeticGaussianGeometries and ArithmeticGaussianGeometries on the board branches of their packages; RealisationOfMatrixRankFunctionalsPartII in its accepted board design.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | yes | yes | staircase identity, modular lattice with ⊥ |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation, discretisation with value x_(θ+δ⌈(a−θ)/δ⌉) |
| 1.2 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | joint rank measure, m and M |
| 1.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, I(x, y, r), M(x, x) = second moment |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | (x ∗ y)_c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)) |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c x, (b) m additive, (d) centring |
| 1.3 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation, discretisation with value x_(θ+δ⌈(a−θ)/δ⌉) |
| 1.3 | ContinuousRankLatticesAndFiltrations §4.4 | yes | yes | measures of reparametrised filtrations |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, I(x, y, r), M(x, x) = second moment |
| 1.3 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c x, (b) m additive, (d) centring |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | yes | yes | (c) (1/2)·(x ∗ y) is a CN point for finite-step x, y |
| 1.5 | CATZeroSpaces §1.1 | yes | yes | CAT(0) by the CN inequality; on main |
| 1.5 | CATZeroSpaces §3.3 | yes | yes | nearest-point projections; on main |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | yes | yes | d(y, C)² ≤ d(y, A)² + d(y, B)² for C ⊇ proj_A(B) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef and their calculus; Checks give jdef = log ℓ and gdef(pr, v·W) = log abs(q) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a) product formula, determinant law for tS = W^κ |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action of 𝒢 on L² filtrations, mixed alphabet |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, powers |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families |
| 2.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity of rank |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family, stable under 𝒢 on every coordinate alphabet |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity of rank |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.1 | yes | yes | (a) restriction, (b) cocycle identity of ldef_r |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | yes | yes | (a) split maps, (b) jdef_r |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef and their calculus; Checks give jdef = log ℓ and gdef(pr, v·W) = log abs(q) |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | (c) direct sums of ldef_r |
| 2.4 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), (a) kernel and meet laws, (d) r(W^ι) = o^ι; read on its board package branch |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity of rank |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef and their calculus; Checks give jdef = log ℓ and gdef(pr, v·W) = log abs(q) |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 2.6 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 2.7 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 2.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | layer-cake M(1_⊤, x) = m(x); ID_deg defined in the layer opening |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 3.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action of 𝒢 on L² filtrations, mixed alphabet |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (c), (d) action by isometries fixing const_0, commuting with dilations and ∗ |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation, discretisation with value x_(θ+δ⌈(a−θ)/δ⌉) |
| 3.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | layer-cake M(1_⊤, x) = m(x); ID_deg defined in the layer opening |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family, stable under 𝒢 on every coordinate alphabet |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a) a system over R′ read over R |
| 3.2 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), (a) kernel and meet laws, (d) r(W^ι) = o^ι; read on its board package branch |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions preserve rel, ind, purity, scale |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.1 | yes | yes | bracket and local height |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (a) h(S, o) = 0, h(o^ι, n) = card ι·ind n, (c) direct sums |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.3 | yes | yes | (a), (b) with finite defect, (c); routes of (a), (b) outlined there |
| 3.3 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), fsg filtrations, actions |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries of X fixing o |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (a) h(S, o) = 0, h(o^ι, n) = card ι·ind n, (c) direct sums |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y, ind n = 0; route outlined there |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), fsg filtrations, actions |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.2 | yes | yes | (a) equivariance of b^ℓ, (b) invariant filtrations constant on the mixed alphabet |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | (a) b_y(o) = 0, (b) ‖y°‖-Lipschitz, (c) the four-point bound |
| 4.2 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5), (a) |
| 4.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a) product formula, determinant law for tS = W^κ |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity of rank |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), fsg filtrations, actions |
| 5.2 | EntropyProfilesAndGaussianModels §4.1 | yes | yes | filtrations on I |
| 5.2 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | supports |
| 5.2 | EntropyProfilesAndGaussianModels §5.4 | yes | yes | ‖x‖² = ⟨x, x⟩_I |
| 5.2 | EntropyProfilesAndGaussianModels §8.5 | yes | yes | closure conditions hold for finitely supported filtrations |
| 5.2 | EntropyProfilesAndGaussianModels §10.3 | yes | yes | F(zero) = const_0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | (a) the Gaussian law of steps, mixed alphabet |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation, discretisation with value x_(θ+δ⌈(a−θ)/δ⌉) |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | yes | yes | (a) split maps, (b) jdef_r |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef and their calculus; Checks give jdef = log ℓ and gdef(pr, v·W) = log abs(q) |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) as used |
| 6.1 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), (a) kernel and meet laws, (d) r(W^ι) = o^ι; read on its board package branch |
| 6.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), fsg filtrations, actions |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | (a) rank–nullity for nested subspaces |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §4.1 | yes | yes | (C1) closed subspaces form a sublattice |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c x, (b) m additive, (d) centring |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems, closed under ∩ and + |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | measured systems, axioms (i)–(iv) |
| 6.2 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), (a) kernel and meet laws, (d) r(W^ι) = o^ι; read on its board package branch |
| 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −log 2 ≤ deg U ≤ 0 |
| 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A1)–(A21), fsg filtrations, actions |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; (a) B = X for every realisation |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y, ind n = 0; route outlined there |
| 7.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | alphabets; every size occurs infinitely often on the mixed one |
| 7.1 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renamings on I depend on the I-part only, so those on disjoint sets commute |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a), (d) |
| 7.1 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a) renamings of coordinate permutations, (b) extension of a size-preserving injection |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.1 | yes | yes | (a) equivariance of projections, (b) decreasing directed families |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.3 | yes | yes | (a) fixed sets closed convex, (b) fixed point within r of an orbit of diameter r |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action of 𝒢 on L² filtrations, mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (c), (d) action by isometries fixing const_0, commuting with dilations and ∗ |
| 7.2 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family, stable under 𝒢 on every coordinate alphabet |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.2 | yes | yes | L² points form a Hadamard space |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | L² filtrations as L² points, same distance |
| 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action of 𝒢 on L² filtrations, mixed alphabet |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (c), (d) action by isometries fixing const_0, commuting with dilations and ∗ |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d, I(x, y, r), M(x, x) = second moment |
| 7.3 | ArakelovDegreesOnArithmeticGaussianGeometries, Conventions | yes | yes | step family, stable under 𝒢 on every coordinate alphabet |
| 7.4 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries of X fixing o |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | yes | yes | the twelve axioms; model example max(0, φ + x₀) |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2; gives ±2·log 2 at (q, 1) |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | yes | yes | closed-system realisation, (1)–(5) |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.4 | yes | yes | ultraproducts of lattices, total ranks bounded |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.5 | yes | yes | ultraproducts of finite-mass systems; needs 𝒰 not closed under countable intersections, which 8.2 has |
| 8.2 | ContinuousRankLatticesAndFiltrationsPartII §6.2 | yes | yes | rescaled ultralimits |
| 8.2 | ContinuousRankLatticesAndFiltrationsPartII §6.3 | yes | yes | ultralimits of Hadamard spaces and cones |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries of X fixing o |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | the map Λ |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; (a) B = X for every realisation |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.4 | yes | yes | equivariance of ev and b |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y, ind n = 0; route outlined there |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §4.2 | yes | yes | actions from dense generation; accepted board design only |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §5.3 | yes | yes | symmetries of closed realisations; accepted board design only |

**Adversarial pass.** Values computed by hand, numerics by a short script (κ by a midpoint rule on [−40, 40]).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 grid lemma | chain [0,1], χ = id, r = q = 1, Y = (1, .5, .2), Z = (1, .4, 0); K², χ = −(dim/2)², two lines; r = 0; Y = Z = (T, T, ⊥) with χ(T) ≠ 0 | left 1.1, convolution (.5, .4, .2, 0), sum 1.1; left −1/2, right −1, error 2·2·(1/2) = 2; −2^q(q+1)e ≤ 0 with e ≥ 0 from a = b = ⊥; both sides 2χ(T) | holds; equality for modular χ; error needed | none |
| 1.1 induction | join and meet identities at general i; error count | c^odd_(i+1) ⊔ c^even_i = c_(2i), meet = c_(2i+1); leftovers c^odd_1 = c_1, c^even_(2^q) = c_(2^(q+1)); 2·2^(q−1)·q + 2^q − 1 ≤ 2^q(q+1) | route closes | none |
| 1.1 Lean | r = 0; ranges | `Ioc (−r) r`, `Ioc (−2r) 2r`, `Icc (−r) r` as in the README; hypotheses the same | agrees | none |
| 1.3 halving | w = const_0; w = const_1, δ = 1, r = 1; w = 1_S on (1, 2) | halves const_0, const_0; const_0 and const_1; const_0 and 1_S | (a) holds; both halves needed | none |
| 1.3(c) | y = 1_ℓ₁, z = 1_ℓ₂ in K², δ = R = 1 | d(y, z)² = 2·(1/4 + 1/4) = 1 from the integral formula; right side 1/4 − 1/4 + 3; (m + δ)² ≤ m² + 2Rδ + δ² ≤ m² + 3Rδ needs δ ≤ R | holds | none |
| 1.4 (context for 7.3) | Ψ = −Λy²/2 on ℝ; Ψ ≡ 0 | midpoint identity exact; near-maximiser has Λy²/2 ≤ ε, distance 2·abs(y) ≤ 2(2ε/Λ)^(1/2) ≤ 4(ε/Λ)^(1/2); (c): t² ≤ 2(a/Λ)t + 16ε/Λ | holds; Λ > 0 needed | none |
| 1.5 projections | ℝ³ coordinate subspaces, p = (1,1,1), m = 2, 3; two lines at angle θ, p on the bisector | 2 ≤ 1 + 1; 3 ≤ 1 + 1 + 1; abs(p)² against 2·abs(p)²·sin²(θ/2), fails for θ < π/2 | holds; compatibility needed | none |
| 2.1 defects | scalar q; 1/2; line (q, 1); cocycle at s = (1 0), t = (q, 1)ᵀ; p = diag(2, 1); t = (1/2 1/2) with q = 2 against den = 4 | log abs(q); −log 2; −deg L_q; log abs(q) + 0 = −deg L_q + (deg L_q + log abs(q)); log 2 = log abs(det p); δ(S, 4t) − rank·log 4 = δ(S, 2t) − rank·log 2 | laws consistent; den as a product of denominators is harmless | none |
| 2.1 cocycle, degree side | general S, s, t | both sides deg S − deg(S ∩ ker t) − deg(tS ∩ ker s) − deg(stS) | identity | none |
| 2.3 | t = (q), s = (1); t = (1/q), s = (q), M = q against the wrong M = 1/q; constants at card ι + card κ = 1, 2 | both bounds within 2λ(2) = 8·log 2; wrong version needs q ≤ 16; card κ·log(1 + card ι) + (2·card ι + card κ)·log 2 ≤ 2λ(card ι + card κ) | holds | none |
| 2.4 | S′ = 0; t = t′ = (1) on W²; (c) at lines | restriction; −deg K + deg K = 0 = δ(W, (1)); log abs(q) + 2·log 2 on both sides; cost(G) ≤ card ι·log(2 + card ι′) + card ι′·log 2 ≤ λ | holds | none |
| 2.5 join inequality | S = S′; S = W ⊕ 0, S′ = (1, ℓ)·W; constant | 0 lost; deg S′ + log ℓ − 2·log 24 ≤ 2·log 2 − 2·log 24 < 0; cost(g) = card ι·log 6, plus 2·card ι·log 2, total log 24 = 3.178 < 4 | holds | none |
| 2.6 linear form | p = (0, 1), e = 1; p = (q, 1); p ↦ 2p; division matrix | 0 = 0; within 2·log 2 of log abs(q); both sides move by rank S·log 2; entries p₁^i·p₂^(e−1−i), s·m_p = p₂^e·1 | holds without coprimality | none |
| 2.7 row towers | (a) from 2.4(c) and 2.4(b); z = 1_U; R = 0; R = 1 | λ(card ι + card ι′) + 2λ(2·card ι + card ι′) ≤ 3λ; Σ rank − R = rank U = m(1_U); 0 = 0; 6·λ(5) = 30·log 10 = 69.1 ≤ 120·log 2 = 83.2 | holds | none |
| 3.1 filtration heights | 1_U; trunc_(1/2)(1_U); 0·y; const_c | −deg U ∈ [0, h(rank U)]; −deg(U)/2; 0; 0 | holds | none |
| 5.1 Riemann sums | tent of width η, δ = 1, θ = 0; indicator of [−1/2, 1/2], θ = 1/2; the two-point step | 1 ≤ η/2 + 1; 2 = 1 + 1; (δ − (m − a))·f(a) + (m − a)·f(a + δ) ≤ δ·f(m) | holds; constant attained | none |
| 5.2 step estimate | κ; bounds; x = zero with δ = A = 1, θ = 1/2; A = 0 | κ = 1.80639; 2h(P(Z ≥ 1)) = 0.8749 ≥ log 2; 2·log 2 + 4·3^(1/2) = 8.3145; (3 + 4·3^(1/2))π = 31.190; T = const_(−1/2), D = 0; T = const_0 | holds | none |
| 5.2 Lean | hypotheses and norm | `IsPartitionFiltration I x`, `Real.sqrt (profilePairing I x x)`, δ > 0, τ ≥ 0, every alphabet | agrees with README | none |
| 6.3 box-sum | constant; r = 1; χ ≡ 1 off 0 | 24·log 24 = 76.273 < 96; δ·2^q(q+1) = 4δ ≤ 24·δ·log 2 = 16.6δ; 3 + log₂ρ ≤ 6·log(2ρ) for ρ ≥ 1; (b) diverges without χ(W) = 0 | holds | none |
| 6.2 valued pairs | identity 6.1(b) by lengths | len(r(S+S′)/(K+K′)) + len(r(S∩S′)/(K∩K′)) = len(rS/K) + len(rS′/K′) + jdef | χ̃ supermodular up to e exactly when χ is | none |
| 6.3 Lean | finiteness clause, sum | `∑' … ≠ ∞ ∧ …`, `.toReal` of the [0, ∞] sum, `Real.log (2 * R / δ)`, C′ ≥ 24·log 24 | agrees | none |
| 7.1 fixed sets | binary alphabet; I ∩ J = ∅; trivial action; conjugation step | flip of coordinate 1 in Fix({0}); X_I ∩ X_J = X_∅; 0 ≤ 0; d(gq, q) ≤ 2d(sq, q) ≤ 4d(q_S, q) | holds on rich alphabets | C02 (wording) |
| 7.2 midpoint concavity | y = z = const_0; general | −ε₀ ≤ 0; Ψ(u) ≥ (Ψ(y) + Ψ(z))/2 + Λd²/8 − C·R·log(2r)/2 − (3/2)ΛRδ | holds | none |
| 7.3 core | trivial change; B = 1; bound on Ψ_s | D ≥ 0; I_∅ = ∅; sup of B·a·ρ − Λρ²/2 is (B·a)²/(2Λ); d(y°, const_γ)² = ‖y°‖² + γ² | holds | none |
| 7.4 invariance | arithmetic of the main case; B = 81, 625; constants | B·a·t ≤ βaϱ + 8β^(3/2)(aϱε/2)^(1/2) ≤ 2βaϱ + 8β²ε; (3/2)ΛRδ ≤ (3/2)R; 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 16.5·β²R ≤ 33·β²R·log 3; 3B^(3/4) < B iff B > 81; 18·24·log 24 + 33 = 1405.92 < 1761 | holds | none |
| 7.4 Lean | B = 0; a < 0; hypotheses | `c : Nat.Primes → Fin 0` is empty; empty sum forces a ≥ 0; rich, constant invariant filtrations, index 0 at the support, (g h g⁻¹) | agrees | none |
| 8.1 word functional | base word; κ empty; (r2) at 0 ≤ φ ≤ φ′ | max(0, φ), the model value of RealisationOfMatrixRankFunctionals §9.1 at the tag 0; 0; δ_ℚ(W², [1/E, 1/E′]) = −log E + O(1), so φ′ − φ | consistent with (r1), (r2), (r8) | none |
| 8.2 asymptotic place | constant sequences; ξ = 1, z = y | 0 → 0 in (i) and (iii) | consistent; route outlined | C01 (needs line) |
| 3.2 local heights | t = 1, t = 0; S ⊆ S′; n = shift_c(o) | equalities; jdef = 0 and equality; h(W, n) = c | holds | C01 (needs line) |
| 4.1, 4.2 preimages (downstream) | Λ = W^κ; t = 0; t = (q), P dividing q | −card κ·log N − 3λ ≤ 0; ldef = 0; jump 1 ≤ v_P(q) | holds | none |

**Sources, the seeded sample.** The manifest's one source is AAC26, Lean files at commit 91ea0fd; the author flagged no locator as unverified. I read the cited file for each sampled target; none contains `sorry` or an axiom.

- 1.1: MDD/InfLeOfRightLeInfLeOfLeftLe.lean has the dyadic statement with 2^q·(q + 1)·e, for a predicate closed under ⊔ and ⊓, and the grid form on ℤ with the three hypotheses of the README.
- 1.3 and 7.2: FH/MaxLeRange.lean has the two halves with their step formulas, the grid (δ, rδ), the additivity of integrals for χ(⊥) = χ(⊤) = 0, the bound +δ, the bound with 3·R·δ under δ ≤ R, and the midpoint statement with exactly ε₀ = C·R·log(2R/δ)/2 + (3/2)·Λ·R·δ for Λ ≥ 0.
- 1.5 and 7.1: CG/DistLePow.lean has the two-set bound and the lemma behind it; FH/MetricSpaceMemElimFixData.lean has 1.4 for every set, metric space and π, 1.5(a) and the m-set bound for coordinate subgroups; PP/AIdentity.lean has P_I = P_(I∩I′) on points fixed by Fix(I′); PP/MvPolynomialIffMatrix.lean the commutation and conjugation of renamings; PP/RenamingGroup.lean the groups. All on the mixed alphabet, as the README says.
- 2.1: MDD/ScalarColumnImage.lean has both defects with the denominator as the product of the denominators; MDD/AddBound.lean has the denominator law and all nine laws of (b); MDD/LogSum.lean the local side.
- 2.3, 2.5, 2.6: MDD/AddBound.lean has 2.3(a) with 2λ, the join inequality with 4·card ι, and the lower bound of 2.6 at coprime p; MDD/DegBound2.lean the integer case; MDD/Matrix.lean both division matrices with products α^e·1 and β^e·1.
- 2.4, 2.7: MDD/AddBound.lean has (a); MDD/FromColsHS.lean has (b) at N = 1 with 2λ, at every N with 3λ, and (c); MDD/Row.lean has the step with 4λ, the tower, the moment identity and 160·R².
- 3.1: MDD/ScalarColumnImage.lean defines D; FH/MvPolynomialLog.lean has (a)–(e); FH/StepBound.lean the offset average for χ ≥ 0.
- 5.1, 6.3: LDP/PrimeWeightedDegrees/HpSumLeSum2.lean has the step estimate for C ≥ (3 + 4·3^(1/2))·π and the box-sum inequality for C ≥ 96.
- 7.3: FH/PsiLeSupp.lean has the core statement with t² ≤ B·(2a/Λ + 8·(ε/Λ)^(1/2))².
- Beyond the sample: LDP/PrimeWeightedDegrees/ArithmeticBox2.lean (18·C₀ + 33, factor 5), FH/GaussianReal.lean, BSF/DoubleFactorialLePow.lean, FH/PowLeAdd.lean and the statement of the asymptotic place in MDD/ScalarColumnImage.lean, whose six properties are those of 8.2.

**Duplication audit.** Searched main and the open roadmap pull requests for: filtration height, box defect, degree defect, change of integral structure, midpoint-concave, grid lemma, unimodal, coordinate subgroup, asymptotic place, word functional, join inequality, near-maximiser, supermodular up to. No owner of any object of this roadmap: the hits are the classical notions (degree of a hermitian bundle, vector bundles) or the scope lists of LatticeSystemsWithRealScalingAndPlaces and ArithmeticGaussianGeometriesPartII, which leave Arakelov degrees and the asymptotic place to later roadmaps. ArakelovDegreesOnArithmeticGaussianGeometries hands exactly this material to its Part II in its scope section. ContinuousRankLatticesAndFiltrations §8.2 is the exact case e = 0 of 1.1 and 6.2 and is cited, not restated; ContinuousRankLatticesAndFiltrationsPartII §5.3 is the case m = 2 of 1.5(b) and is used, not restated. No open pull request changes this roadmap, drops an id it cites or adds the same ids.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, GaussianModelsFromPlanarPricesPartII; nothing shared.

**Organisation, wording, completeness.** The layers are named by their mathematics and ordered by their dependency lines (2 needs nothing of 3–8; 3 needs 1 and 2.1; 4 needs 2 and 3; 5 needs 3; 6 needs 1–3; 7 needs 1, 3, 6; 8 needs 2 and 6); the source's folders (MDD, FH, BSF, PP, CG, LDP) cut across them, each of Layers 1, 5, 6 and 7 drawing on three or more. All 30 sections carry hypotheses, a needs line and a locator; every Check I evaluated is true and separates the statement from a named wrong variant. No process words, pull-request numbers, dates, LaTeX delimiters, HTML or machine paths in the README, the Lean file or the manifest.

Downstream use: the invariance estimate 7.4 (README summary; stated in Lean), 9 clauses: arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1; Arakelov degree → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; rich alphabet, constant invariant filtrations → Layer 7 opening; Fix(I) → 7.1; change of integral structure, index 0 → 3.3; d(n_ℓ, o_ℓ) → LatticeSystemsWithRealScalingAndPlaces §§2.2, 8.2; fsg with integer steps → Conventions; D_ν → 3.3 with the pairing of §12.3 there; ‖y°‖ → ContinuousRankLatticesAndFiltrations §7.2(d).

Downstream use: the box-sum inequality 6.3 (README summary; stated in Lean), 5 clauses: fsg filtrations on a grid → Conventions, 1.2; y ⊞ z → ContinuousRankLatticesAndFiltrations §7.1; box defect at ℓ → 6.1; finiteness of the sum over primes → 6.1(c); D → 3.1.

Downstream use: the degree of a preimage 4.1 with the rank jump 4.2 (named by the target of HeightsOfFilteredBinaryForms on the board, which applies it with N = (2H)^(e−1)), 6 clauses: step-generated Λ → Conventions; integer t with entries at most N ≥ 1 → statement; deg_ν → 3.3; ldef_ℓ(E, X) at primes off supp ν → 3.4(a); the constant card κ·log N + 3λ(card ι + 2·card κ) → 2.3(a), 2.2(b); red_P and N_P → ArithmeticGaussianGeometriesPartII §§4.1, 5.3.

Source independence: 24 passages (the statements of 24 files) compared with 1 source, against the README's sections and the 19 own declarations of `Suggested.lean`; the source is Lean code without prose and no sentence is shared; largest share AAC26, 30 of 30 locator lines; contents compared with AAC26's folders: independent.

Research link: the four headlines are the filtration-height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups), where they bound heights of filtered binary forms; this rests on the source files read and on the README's Downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed, read in 24 files), which carries all four headlines with larger constants on the mixed alphabet. Field: mathematics. No cited author matches the package's author.

## Not verifiable

- The proofs inside the source's files were not replayed; I read statements and hypotheses, and searched each file read for `sorry` and axioms (none). Of the 34 files the README cites I read 24; the other 10 (cited for 1.2, 3.2, 3.4, 6.1, 6.2, 6.4, 8.1 and 8.2: MDD/DivRightStep.lean, MDD/WordSupInfLeAssocOfLe.lean, MDD/MulLeLog.lean, FH/BoundedDegree.lean and the six files of LDP/WordMatrices and LDP/FinrankAndSaturationBounds) I only confirmed to exist at the commit.
- The route of Layer 8 is an outline by the README's own account. I checked its statement, its three Checks, the boundedness step and (r8) by computation, and that each supplier section it names exists with the stated subject; I did not replay the construction of the place or the limits (v) and (vi).
- RealisationOfMatrixRankFunctionalsPartII has no package and no pull request yet: §§4.2 and 5.3 were read in its accepted board design, where they are "Actions from dense generation" and "Symmetries". Their numbers may move when that roadmap is packaged, and the two citations of 8.2 must be resolved again then.
- The automatic library search covered 20 of the 87 declarations; for the rest I relied on my own search of the pinned libraries by object.

Automatic checks set aside as false positives: the three roadmaps reported as found nowhere (ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII) are earlier in the merge order and live on the board, the first two as packages, the third as an accepted design; the six Lean names reported as found nowhere in the pinned libraries are this roadmap's own declarations and are declared in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Licence: the sole source is an unrefereed GitHub Lean repository; `sources.toml` records Apache-2.0 and the class author-page. `boxDefect`, `IsOnGrid` and the hypotheses of the 7.4 statement in `Suggested.lean` follow the expressions of MDD/ScalarColumnImage.lean (same shape, same binder letters); no declaration name is shared.
- Licence: the manifest records one fetched file of AAC26 (MDD/ScalarColumnImage.lean); the README cites 34 files of the same repository and commit under the one key.
- Not tested: 10 of the 34 cited source files were not read (listed under Not verifiable); none belongs to a sampled target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04c41f30005553ac60a79ef11708ad4b1d2808c4", "job": "REV-PKG-ArakelovDegreesOnArithmeticGaussianGeometriesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
