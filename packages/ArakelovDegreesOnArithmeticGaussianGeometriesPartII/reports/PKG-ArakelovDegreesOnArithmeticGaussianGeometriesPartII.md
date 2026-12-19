# Package of ArakelovDegreesOnArithmeticGaussianGeometriesPartII

The accepted design (8 layers, 30 sections) is written out as `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/README.md`, with the acceptance test `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, as the base roadmap), `additions.json` and the updated `sources.toml`. No section, Check or worked example of the design was dropped, and no section id changed. `design/plan.json` is unchanged.

## Headline theorems

From the Summary, the four results a reader names the roadmap by, and the lattice core of the second:

| headline | README | status | Lean name |
|---|---|---|---|
| the grid lemma (lattice core of the box-sum inequality) | 1.1 | stated | `sum_sub_le_sum_gridConvolution` |
| the Gaussian step estimate D(T) ≤ κ·‖x‖ + δ·log 2, with T fsg | 5.2(a), (b) | stated | `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_trunc_disc_le` |
| the box-sum inequality, C ≥ 24·log 24, with finiteness of Σ_ℓ log ℓ·sci_ℓ | 6.3 | stated | `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_supConv_add_le` |
| the invariance estimate, factor 3, C ≥ 18·24·log 24 + 33 | 7.4 | stated | `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.neg_changedFiltrationHeight_le` |
| the asymptotic place | 8.2 | not statable at the pins | — |

8.2 lacks a carrier for places (LatticeSystemsWithRealScalingAndPlaces §12.2: the closed convex B ⊆ X, the map Λ and their axioms); neither the pinned Mathlib and Tau Ceti nor any supplier's companion file has one, and its six properties also need the limits of the word functional of 8.1. Stating it would take a long ad hoc encoding of places. The module docstring says this.

Definitions added to make the four statements statable, each with a real body: `filtrationHeight` (3.1), `changedFiltrationHeight` (3.3), `boxDefect` (6.1), `Alphabet.IsRich` and `Alphabet.HasConstantInvariantFiltrations` (Layer 7), `Alphabet.fixingRenamings` (7.1), and from the Conventions `IsFinitelyStepGenerated`, `IsOnGrid`, `filtrationTrunc`, `filtrationDisc`, `gaussianStepConstant`. The supplier notions the statements need are restated with their bodies: the 62 carriers of the base roadmap's companion file (each compared, after its docstring, with the companion file of ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModels, its Part II or RealisationOfMatrixRankFunctionals at their open heads: 62 of 62 identical), the base's `imageDefect`, `totalImageDefect` and `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree`, and `latticeLogIndex`, `IsSquareIntegrableLattice`, `latticeDist` from the heads of LatticeSystemsWithRealScalingAndPlaces and ArithmeticGaussianGeometriesPartII. `filtrationLattice`, `placePairing`, `firstMoment` and `centredNorm` are written from LatticeSystemsWithRealScalingAndPlaces §§11.2, 12.2, 12.3 and ContinuousRankLatticesAndFiltrations §§4.3, 7.2; `placePairing` is the squared Busemann limit of the ray t ↦ n(t·y°), with the ray, the starting point o and the normalisation of that roadmap's 12.3 statement in its companion file.

## What the README could not support

Nothing of the design was left out. Layer 8 keeps its outlined routes, as accepted. 8.2 is in the README only (above).

## Notions moved down from later roadmaps

None. No citation names a roadmap later in the merge order.

## Duplication sweep

Swept by object (`roadmaps grep` on main and at the 410 open heads; the pinned Mathlib and Tau Ceti by grep and by `#check`): the grid lemma with an error ("supermodular up to", "grid convolution"), box defects, filtration heights, changes of integral structure, controlled left inverses, row towers, near-maximisers of approximately midpoint-concave functions, compatible projections, coordinate subgroups, rich alphabets, Riemann sums of unimodal functions, the Gaussian step and invariance estimates and the asymptotic place. Hits examined and set aside: ContinuousRankLatticesAndFiltrationsPartII §10.2 (maximisers of a closed supermodular degree, another statement), UMDSpaces (zigzag concavity), VectorBundlesAndIsocrystals (degree defect of a bundle map), Tau Ceti `TauCeti.Order.HarderNarasimhan` (supermodular degrees without error) and `TauCeti/Topology/MetricSpace/CATZero` (no projections). Tau Ceti has no Busemann functions, nearest-point projections or midpoint-concavity statements.

Removals: none in this package. The design's own removal stays: the two-set projection inequality is cited from ContinuousRankLatticesAndFiltrationsPartII §5.3 (in 1.5), not restated.

Ownership against open work: checked at the heads of the open pull requests of ContinuousRankLatticesAndFiltrations, its Part II, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, its Part II, ArithmeticGaussianGeometriesPartII and RealisationOfMatrixRankFunctionals, and on the board for ArakelovDegreesOnArithmeticGaussianGeometries (latest package, its red-team repair), ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII. No object owned here is owned elsewhere; the overlap report lists no other open pull request that changes this roadmap and no dropped id. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a readable roadmap (all are under `TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII`).

## Supplier additions

The five `gaps` of the plan are sections 1.1–1.5 of this roadmap, because their homes (ContinuousRankLatticesAndFiltrations Layers 3, 7, 8 and ContinuousRankLatticesAndFiltrationsPartII Layers 2, 5, 7) are roadmaps still in pull requests; each section carries the sentence naming its home, and the Scope lists them. `additions.json` has one record per slug with this roadmap as `supplier`, `layer` "Layer 1: Lattice and metric lemmas" and ids 1.1–1.5; there are no unit files. The worker's `additions.package_problems` returns `[]`.

## Review notes of the accepting review, applied

- **C01** (source of 1.5 and of the sum bound of 7.1(b)): 1.5 now cites AAC26 FH/MetricSpaceMemElimFixData.lean, which has (a) and the m-set bound for the coordinate subgroups on the mixed alphabet, and says the statement for every compatible family in a Hadamard space is this roadmap's; 7.1 cites the same file for the sum bound. Checked: AAC26 lines 72–73 (the inequality d(p, Pp) ≤ d(p, q) + d(q, Pq)) and 78–79 (the bound for a nonempty finite family) of that file. The manifest's note says the same.
- **C02** (8.1, boundedness): "plus 2λ(M_J + 2·card ρ), since T_J has card ρ rows and M_J + card ρ columns".
- **C03** (origin of 2.4(b)): "The source has (b) for N = 1 with the constant 2λ, and for every N > 0, with the term rank(tS)·log N, with the constant 3λ; the constant 2λ for every N is this roadmap's." Checked: AAC26 MDD/FromColsHS.lean lines 46–49 (N = 1, 2λ) and 69–73 (every N > 0, 3λ). The manifest's note lists the constant among the roadmap's own.
- **N01** (Summary): the invariance estimate is stated "for every filtration y of Sub(1) with finitely many step-generated values and integer steps within R", and the paragraph on the asymptotic place names the ultrafilter finer than the cofinite filter and the growth hypotheses lam_J → ∞, lam_J² ≤ c₀·log u_J.

## Other corrections made here

- **5.2 Check, degenerate data** (adversarial pass): the design said that for x = zero, T = const_0. With an offset θ that is not a multiple of δ this is false: disc_(δ,θ)(const_0) = const_c with c = θ − δ⌈θ/δ⌉ ∈ (−δ, 0], and T = const_(max(c, −A)). At δ = A = 1, θ = 1/2: T = const_(−1/2), not const_0. D(T) = 0 holds either way. The Check now says so, and the Layer 5 example follows.
- **Grids** (Conventions): the grid (δ, R) is defined for every δ > 0 and R ≥ 0 (the statements keep δ ≤ R), so that "integer steps within R" is the grid (1, R) for every R ∈ ℕ, including R = 0, for decreasing y. This is the form the Lean statement of 7.4 uses (`IsOnGrid 1 R` in the file).
- **Conventions, routes**: the sentence on the three outlined statements of LatticeSystemsWithRealScalingAndPlaces names this roadmap's 3.2–3.4 and 6.4 before that roadmap, so no reader takes them for its ids.
- **Scope**: "1.4 … Layer 2, and 1.5 with … Layer 5" split into two bullets; the content repository's reader had read "1.5" there as a section of ContinuousRankLatticesAndFiltrationsPartII (unresolved).
- **Conventions, formal statements**: a bullet that names the Lean declarations, says what each formal convention is, and says that 8.2 is not stated in Lean. It cites LatticeSystemsWithRealScalingAndPlaces §11.2 (least closed upper bounds), now also listed in that supplier's contract.

## Elaboration

`lake env lean` on `Suggested.lean`, run from the content checkout, at the pinned Mathlib and Tau Ceti: exactly **4** warnings `declaration uses 'sorry'` (the four headline theorems), no other message. The file has 1329 lines, starts with `module`, imports 23 Mathlib modules and `TauCeti.InformationTheory.LabelEntropy`, has no `set_option`, no sorry'd data and no `example`.

`#check @name` for all 22 declarations added or restated beyond the base's carriers, in one scratch file (with `pp.deepTerms` for the long ones), compared with the README statements: every binder the statements need is in each declaration's own signature (the file uses no `variable`). Nothing changed after the comparison. `#min_imports` proposes a shorter header; the explicit header is kept.

Library names of the README checked at the pins by `#check` (21, all found): `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`, `MeasureTheory.exists_le_setAverage`, `Real.le_sqrt_of_sq_le`, `Real.binEntropy` and four lemmas on it, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `tsum_eq_iSup_sum`, `ProbabilityTheory.gaussianReal`, `TauCeti.Probability.integral_sub_pow_four_gaussianReal`, `IsModularLattice`, `Rat.den`, `Matrix.det`, `Matrix.fromRows`, `Matrix.fromCols`, `Subgroup`, `Ultrafilter`, `Filter.Tendsto`; the files named in the Mathlib contract exist.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, Lean grid lemma | r = 0; chain [0, 1] with χ(a) = a, r = q = 1; subspaces of K² with χ = −val², r = q = 1; q = 2 at r = 1 | r = 0: −2^q(q+1)e ≤ 0 and e ≥ 0 from the hypothesis at (⊥, ⊥); chain: Y⋆Z = 0.5, 0.4, 0.2, 0 at i = −1..2 (Z_(−2) = Z_(−1) by Z_j ≤ Z_(−1)), both sides 1.1; K²: left −1/2 − 4e, right −1, fails at e = 0, holds at e = 1/2 (−2.5 ≤ −1); q = 2 gives error 12e | holds; e needed | none |
| `filtrationHeight` (3.1) | const_c; 1_S; 1_W | deg(W^1) = deg(0) = 0 so D(const_c) = 0; D(1_S) = −deg S from (0, 1]; 1_W = const_1, D = 0 | agrees with 3.1(a), (c) | none |
| `IsFinitelyStepGenerated` | const_c; 1_S, S step-generated; 1_ℓ with ℓ outside the generated family | ⊤^1 = preimage of 0 under the zero matrix, so W^1 and 0 lie in every generated family; 1_ℓ fails the third clause | agrees with Conventions | none |
| `IsOnGrid`, integer steps (Conventions changed) | const_(1/2) at δ = 1; R = 0; R < δ; 1_S on (1, 1) | value ⊤ at 1/2, ⊥ at ⌈1/2⌉ = 1: not on a grid; R = 0 forces y_0 = ⊤, y_a = ⊥ for a > 0, so y = const_0; R < δ forces y = const_0; 1_S: y_(−1) = ⊤, ⊥ after 1 | holds; R ≥ 0 harmless | Grids now for every R ≥ 0 |
| `filtrationTrunc`, `filtrationDisc` | τ = 0; trunc_1(const_5); disc_(1,0), disc_(1,1/2) of const_(1/2); disc_(1,1/2)(const_0) | const_0; const_1; const_0 and const_(1/2); ⊤ iff ⌈a − 1/2⌉ ≤ −1 iff a ≤ −1/2, so const_(−1/2) | witnesses hold; the design's 5.2 Check was false | 5.2 Check corrected |
| `gaussianStepConstant` | numerical integration on [−12, 12], 200000 cells | ∫_0^∞ h(P(Z ≥ u)) du = 0.90320, κ = 1.80639; 2·h(P(Z ≥ 1)) = 0.87487 ≥ log 2 = 0.69315; 2·log 2 + 4·3^(1/2) = 8.31450 | in [log 2, 8.31] | none |
| `firstMoment` | const_2; const_(−1); 1_S | 2 − 0 = 2; 0 − ∫_(−1)^0 1 = −1; rank S − 0 | m(const_c) = c, m(1_S) = rank S, as 2.7 Checks | none |
| `centredNorm` | 1_ℓ in K²; const_c | rank measure (δ₀ + δ₁)/2 has variance 1/4, so 1/2 (1.2 Check); const_c° = const_0, norm 0 | agrees with 1.2(e) and 3.4 Checks | none |
| `placePairing`, `filtrationLattice` (sign) | n = o; n = ray(s) on a ray of speed c = ‖y°‖; y = const_c | n = o: numerator 0, so b(o) = 0; (c²t² − c²(t − s)²)/(2t) → c²s, so b_y(ev y) = ‖y°‖² > 0 (the opposite convention gives −c²s); const_c: d(n(const_0), o) = d(const_0, const_0) = 0 by LatticeSystemsWithRealScalingAndPlaces 11.4(a), so b ≡ 0 | matches that roadmap's 12.3 and the 3.4 Checks | none |
| `changedFiltrationHeight` (3.3) | empty support | D_ν = D | 3.3(c) | none |
| `boxDefect` (6.1) | y = z = const_0 | c ≤ 0: s = {0} gives rel(o, o) = 0; c > 0: first argument r(0) = 0, rel = 0; sci = 0 | 6.1 Check | none |
| 5.2, Lean | x = zero on I = ∅; τ = 0; binary x with ‖x‖² = log 2, δ = 1, θ = 0, large τ | norm 0, T = const_(max(c, −τ)), D(T) = 0 ≤ δ·log 2; T = const_0; step ranks P(σZ ≥ k), σ = 0.83255: h-values 0.0473, 0.3565, 0.6931, 0.3565, 0.0473 at k = −2..2, Σ_k = 1.50392 ≤ κσ + log 2 = 2.19707 | holds | none |
| 6.3, Lean | y = z = const_0, δ = R = 1; constant check | 0 + 0 ≤ 0 + 0 + C′·log 2; 24·log 24 = 76.2733 < 96 | holds | none |
| 7.4, Lean | supp = ∅; B = 0; B = 81; constants | −D(y) ≤ 0 ≤ right side (a ≥ 0 from (ii), B ≥ 1); no map from the primes to Fin 0, vacuous; 3·81^(3/4) = 81 = B, main term equal to the trivial bound; 18·24·log 24 + 33 = 1405.92 < 1761 | holds | none |
| `Alphabet.IsRich` | mixed alphabet; ℕ coordinates with one coordinate of size 3, all others 2 | size a + 2 at every (a, b), b ∈ ℕ: infinite; size 3 occurs once: not rich | as Layer 7 | none |
| `Alphabet.HasConstantInvariantFiltrations` | const_c; a geometry where 𝒢 acts trivially | const_c is fixed and equals const_(m(const_c)) = const_c; trivial action fixes 1_S, which is not constant, so the property fails there | separates | none |
| `Alphabet.fixingRenamings` (7.1) | binary alphabet, I = {0} | the flip of coordinate 1 is a renaming on {1} and keeps coordinate 0; the flip of coordinate 0 does not | 7.1 Check | none |
| Summary (N01) | compare with 7.4 and 8.2 | hypotheses: fsg y with integer steps within R; 𝒰 finer than cofinite, lam_J → ∞, lam_J² ≤ c₀·log u_J along 𝒰 | same as the sections | N01 |
| 8.1 boundedness (C02) | one word with M_J = 1, card ρ = 1 | T_J is 1 × 2, 2.3(a) constant 2λ(1 + 2) = 6·log 6 = 10.751, the old text gave 2λ(2) = 5.545 | corrected | C02 |
| 2.4(b) attribution (C03) | g = (1/2), N = 1; source lines | rational x = max abs(g_ij) = 1/2 ≤ N, x⁻¹·g = (1), so the N = 1 case applies with 2λ; AAC26 FromColsHS.lean lines 46–49 (2λ, N = 1), 69–73 (3λ, every N) | 2λ for every N is the roadmap's | C03 |
| 1.5 and 7.1 attribution (C01) | source lines | AAC26 MetricSpaceMemElimFixData.lean lines 72–73 and 78–79 on the mixed alphabet's coordinate subgroups | source has them for that family | C01 |

## Dependency check

    depcheck: 47 roadmaps, 163 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The merge order now lists this roadmap right after ArakelovDegreesOnArithmeticGaussianGeometries.

## Other checks

- The full gate on a scratch copy of the three files: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. `git=1` is the scratch copy, which is not a repository.
- The worker's checks: `additions.package_problems` `[]`; `board.file_problems` `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json; `gates.manifest_text_problems` `[]`. The manifest's `version_note` has 971 characters.
- `roadmaps resolve` lists the same three leads as for the design: ArakelovDegreesOnArithmeticGaussianGeometries §2.1, ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2, all board packages earlier in the merge order, where the sections exist with the subjects cited.
- Every cross-roadmap section id of the README was checked against the supplier's headings (heads of the open pull requests, the board packages, CATZeroSpaces on main): all exist.
- The content repository's reader (`gen_umbrella` `Tree.refs`) on a scratch tree: the README has the design's 78 own edges and its cross-roadmap edges, plus LatticeSystemsWithRealScalingAndPlaces §11.2 from the formal-statements bullet; no unresolved reference remains.

## Sources

AAC26 only, the manifest's one key. Its `version_note` now credits the source with 1.5(a) and the m-set bound for coordinate subgroups, and lists the constant 2λ of 2.4(b) for every N among the roadmap's own. No text was requested; `needs-references.toml` was not written.

## Suspicious text

None found in the reviews, supplier texts or source files read.
