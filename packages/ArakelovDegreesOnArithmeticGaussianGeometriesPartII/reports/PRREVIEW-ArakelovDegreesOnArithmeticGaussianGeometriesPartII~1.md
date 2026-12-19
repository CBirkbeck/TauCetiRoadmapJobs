# Review of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (pull request #7271 at c6640fa)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I recomputed the routes of the three estimates, including the constants that are the roadmap's own (κ ≈ 1.806, 24·log 24, 18·24·log 24 + 33, 3λ, 120·R²), and they hold. The fifteen sampled locators match AAC26, every supplier citation resolves to a section that states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections, none blocking: the locator for 3.4(c) points at a file that does not contain the bound, and one sentence of the description leaves out two suppliers that are not yet in the repository. There is also one format note. Two questions are left for the human reviewers: the constants in the Lean acceptance tests are sharper than AAC26's, and the Lean of 1.1 is close to AAC26's code.

## C01 — The locator of 3.4(c) names a file that does not state the pairing bound

A reader who follows the locator of the pairing bound −D_ν(y) ≤ (Σ_ℓ log ℓ·d(n_ℓ, o_ℓ))·‖y°‖ will not find it. The closing paragraph of 3.4 (line 553) cites "FH/BoundedDegree.lean for (c)". That file (AAC26 at commit 91ea0fd) defines the local height through brackets and proves its normalisations and `distLeRel`. It never mentions the pairing b, D or the changed height. The bound is in FH/PsiLeSupp.lean, the file this paragraph already cites for (b) and (d). There, `suppLogLeMul` (line 62) states it in the class-summed form B·a·‖y°‖, and its intermediate step proves the form with Σ_ℓ log ℓ·d(n_ℓ, o_ℓ). The fix is to write "FH/PsiLeSupp.lean for (b)–(d)". The statement's own route, through LatticeSystemsWithRealScalingAndPlaces §12.3(a), (b) and 3.1(a), is complete and is not affected.

## C02 — The description says every roadmap the README names, other than those on main, is a consumer, but two of its suppliers are neither on main nor open pull requests

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README cites two roadmaps that are neither on main nor in an open pull request, and the merge-order paragraph does not list them:

- ArithmeticGaussianGeometries §2.1, for saturated realisations, in 2.4, 3.2, 6.1 and 6.2;
- RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3, in the route of 8.2.

Both are accepted designs on the board, and both come before this roadmap in the merge order. This roadmap can therefore merge only after they reach main. Text that would be right: "ArithmeticGaussianGeometries (§2.1) and RealisationOfMatrixRankFunctionalsPartII (§§4.2, 5.3) are suppliers that are not yet on main or in open pull requests, and must merge first. SlopesOfHermitianVectorBundles and ArakelovGeometryAndAbelianHeights are named only for comparison."

## N01 — "The grid lemma" already names an unrelated result elsewhere in the repository

On main, SubspaceTheorem and NilpotentLieHeightsAndFiltrations use "grid lemma" for vanishing of polynomials on integer grids (DiophantineApproximationAndTranscendence §2.6). A reader who searches the repository for 1.1 lands on those first. A distinguishing name would help, for instance "the dyadic grid inequality" or "grid supermodularity".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| Conventions witnesses | disc_(1,0), disc_(1,1/2) of const_(1/2); trunc_1(const_5); λ; den | const_0 and const_(1/2); const_1; λ(1) = log 2, λ(2) = 4·log 2 = 2.7726; den(1/2, 1/3) = 6 | all true | none |
| 1.1 grid lemma | K² with χ = −val², Y = (K², ℓ₁, 0), Z = (K², ℓ₂, 0), r = q = 1; chain [0, 1] with χ = id | left −1/2, convolution sum −1, error 2: −2.5 ≤ −1, fails with no error; chain 1.1 = 1.1 | holds, error needed | none |
| 1.3 halving | w = 1_S on grid (1, 2); y = 1_ℓ₁, z = 1_ℓ₂, δ = R = 1 | u₁ = const_0, u₂ = 1_S; (c): 0 ≤ (1/4 + 1/4)/2 − 1/4 + 3 = 3; d(y, z)² = 1/2 + 1/2 = 1 | holds | none |
| 1.5 projections | ℝ³ coordinate spans, p = (1, 1, 1); two lines at angle θ < π/2 | 2 ≤ 1 + 1 and 3 ≤ 1 + 1 + 1, equalities; |p|² > 2|p|²·sin²(θ/2) | holds; compatibility needed | none |
| 1.6 ultraproduct limits | y_J = const_(−1/(J+1)) in [0, 1]; y_J = const_J; constant families | cls y = const_0 and m(y_J) → 0; unbounded family gives ⊤ at every level; const_(lam_J) gives const_1 | holds; meet over b < a and radius needed | none |
| 2.4 joins, comparison, raising | ι = ι′ = 1, S = S′ = W, t = t′ = (1), x = q; general N by x·t, x⁻¹·g | left ≤ log|q| + 2·log 2, right ≥ log|q| + 4·log 2; 2λ for every N follows from the N = 1 case | holds | none |
| 2.5 join inequality | S = W ⊕ 0, S′ = (1, ℓ)·W; cost of [[1, 1], [0, 1]] | card ι·(log 3 + log 2) + 2·card ι·log 2 = card ι·log 24 ≈ 3.178·card ι < 4·card ι | holds; AAC26's proof reaches log 24 before weakening | none |
| 2.7 row towers | R = 0; z = 1_U; ι = ι′ = 1, x = q | 6R·λ(4R + 1) ≤ 6R·5R·4·log(2R) = 120R²·log(2R); Σ rank − R = rank U = m(1_U) | holds | none |
| 3.4 image inequality, pairing bound | trivial change; const_c; z = shift_c(y) | (c): −D(y) ≤ 0; b_(const_c) = 0; (d): both sides 0 | holds; locator of (c) wrong | C01 |
| 4.2 rank jump | Λ = 0, t = (q), P divides q | left 1 − 0 = 1; right ldef_P = v_P(q) ≥ 1 by (A5) | holds | none |
| 5.1 Riemann sums | tent of width η < 1, δ = 1, θ = 0; indicator of [−1/2, 1/2], θ = 1/2 | 1 ≤ η/2 + 1, false without δ·f(m); 2 = 1 + 1, sharp | holds | none |
| 5.2 Gaussian step estimate | x = zero, δ = A = 1, θ = 1/2; numerical κ; bounds | T = const_(−1/2), D = 0; κ = 1.80639 ∈ [0.693, 8.314]; (3 + 4√3)π = 31.19 | holds | none |
| 6.3 box-sum inequality | q least with 2^q ≥ 2r, x = R/δ ≥ 1; constants | 4(3 + log₂ x) ≤ 24·log(2x) (12 + 5.77·log x vs 16.64 + 24·log x); 24·log 24 = 76.27 < 96 | holds | none |
| 6.4 local and changed forms | exact realisation; y = const_0; subtraction from 6.3 | sci_r = 0 gives superadditivity; b_z − sci ≤ b_z; signs of the dropped terms ≥ 0 | holds | none |
| 7.1 coordinate subgroups | binary alphabet Fix({0}); trivial action; conjugation on a rich alphabet | flip at 1 ∈ Fix({0}), flip at 0 ∉; σ(T) ∩ (I ∖ J) = ∅ because σ(I ∖ J) ∩ T = ∅ | holds on every rich alphabet | none |
| 7.2 midpoint concavity | y = z = const_0; trivial change with Λ = 0 | Ψ(const_0) = 0, so −ε₀ ≤ 0; better half gives −D(u) ≥ (−D(y) − D(z))/2 − C·R·log(2r)/2 | holds | none |
| 7.4 invariance estimate | B = 0, 1; a ≤ 1 or R = 0; main-case arithmetic | B·a·t ≤ 2βaϱ + 8β²ε by AM–GM (equal cross terms); 16.5 ≤ 33·log 3 = 36.3; 3B^(3/4) < B iff B > 81 | holds, factor 3 in all cases | none |
| 8.1 word functional | base word, φ ≤ 0 and φ > 0; κ empty; e_J against AAC26 | r_φ((1), (o)) = max(0, φ); r_φ = 0 for empty κ; e_J(ϑ) as in ExpNonnegHalfPos line 23 | holds | none |
| 8.2 asymptotic place | constant sequences; normalisation against AAC26 | s_J = lam_J·log u_J gives AAC26's lam·σ.u; lam² ≤ c₀·log u gives lam³ ≤ c₀·s | consistent (route outlined) | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | yes | yes | staircase identity, modular, u decreasing, w increasing |
| 1.2 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | yes | yes | disc and trunc of 3.3(b) match the Conventions |
| 1.3 | ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2 | yes | yes | 7.2(a), (b) |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | yes | yes | 7.1(c): CN point for finite-step |
| 1.5 | CATZeroSpaces §§1.1, 3.3 | yes, on main | yes | nearest-point projection |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | yes | yes | C ⊇ proj_A(B) |
| 1.6 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1–3.3, 4.2–4.4, 5.1, 7.1, 11.4 | yes | yes | 11.4: val = lim_𝒰, bounded total ranks; 1.3(d) complete |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, 2.2, Conventions | yes | yes | step family closed under rational images and 𝒢 |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | product formula, determinant law |
| 2.1, 3.1, 7.2, 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action, mixed alphabet |
| 2.1, 2.3, 2.4, 4.2 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 10.2 | yes | yes | rank–nullity |
| 2.1–2.6, 8.1 (Checks) | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines within 2·log 2 of −log abs(q) |
| 2.2, 2.5, 3.4, 5.2, 6.1, 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 | yes | yes | (D1)–(D8); deg 0 = deg W^ι = 0 |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2, Conventions | yes, at its open head | yes | (D2) deg ≤ 0; 2.2(a) deg 0 = deg W = 0; 2.2(c) deg U ∈ [−h(rank U), 0]; step family stable under 𝒢 |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes, at its open head | yes | 2.2(a) deg_ν vanishes at 0, W^ι; 2.2(b) products of step-generated U_j; (D3) of §2.1 reached through 3.1 |
| 2.4, 3.2 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2 | yes | yes | cocycle, unimodular factor |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | direct-sum law |
| 2.4, 3.2, 6.1, 6.2 | ArithmeticGaussianGeometries §2.1 | accepted board design | yes | (R1)–(R4), (a) meets and kernels, (d) r(W^ι) = o^ι; see C02 |
| 2.7, 3.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 8.1 | yes | yes | 8.1(b): M(1_⊤, x) = m(x) |
| 3.1, 7.2, 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | 8.2(d): isometries fixing const_0 |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | read over A |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1–13.3 | yes | yes | 13.3(a), (b) as used |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2, 13.5 | yes | yes | 13.5 needs ind n = 0, which 3.3 imposes |
| 3.3, 5.2, 6.1, 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A13), fsg |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.2 | yes | yes | (a) on every alphabet |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | (a), (b), (c) |
| 4.2 | ArithmeticGaussianGeometriesPartII §§4.1, 5.3 | yes | yes | (N1), (N4), (N5) |
| 5.2 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5, 10.3 | yes | yes | 10.3: rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | (a), mixed alphabet |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | — |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.2, 1.4 | yes | yes | jdef = gdef([1 | 1], ·) |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1 | yes | yes | 3.3(a) nested rank–nullity |
| 6.1 | ContinuousRankLatticesAndFiltrations §§7.2, 9.1, 10.1 | yes | yes | — |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations §8.2 | yes | yes | — |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5 | yes | yes | 12.2(a): B = X |
| 7.1 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2, 2.4 | yes | yes | headings and statements match |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §§2.1, 2.3 | yes | yes | 2.1(b) for directed families; 2.3(b) bound r |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 | yes | yes | 2.4(b) |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | — |
| 7.4, 8.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries fixing o, preserving ind |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | yes | yes | (s1)–(s4), (r1)–(r8) present |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | yes | yes | (2), (3), (5) |
| 8.2 | ContinuousRankLatticesAndFiltrations §§6.4, 11.4, 11.5 | yes | yes | — |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1, 2.2, 11.4, 12.2, 12.4, 13.5 | yes | yes | — |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 | accepted board design | yes | actions on X fixing o; see C02 |
| 8.2 | CATZeroSpaces §2.1 | yes, on main | yes | Busemann convexity |

- Downstream use: box-sum inequality 6.3 (the Summary; HeightsOfFilteredBinaryFormsPartII cites it), 8 clauses: arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1; degree → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; fsg → Conventions and §5.1 there; grid (δ, R) with δ ≤ R → Conventions; y ⊞ z → ContinuousRankLatticesAndFiltrations §7.1 and Part II §7.2; D → 3.1; sci_ℓ → 6.1 with r_ℓ, rel_ℓ of §5.1; finiteness → 6.1(c), the first Lean conjunct.
- Downstream use: invariance estimate 7.4 (the Summary; HeightsOfFilteredBinaryFormsPartII cites it), 11 clauses: rich alphabet → Layer 7; constant invariant filtrations → Layer 7 and ArithmeticGaussianGeometriesPartII §5.2(b); Fix(I) → 7.1; points n_ℓ of index 0 → 3.3 and LatticeSystemsWithRealScalingAndPlaces §§3.2, 3.4; action on X_ℓ → (A12) and §8.2 there; d(n_ℓ, o_ℓ) → §1.4 there; class sizes → (ii); D_ν → 3.3; b^ℓ → §12.3 there; ‖y°‖ → ContinuousRankLatticesAndFiltrations §§5.1, 7.2(d); integer steps → Conventions.
- Downstream use: Gaussian step estimate 5.2, 7 clauses: x finitely supported → EntropyProfilesAndGaussianModels §§4.1, 4.3; ‖x‖ → §5.4 there; F → the Gaussian geometry of ArithmeticGaussianGeometriesPartII §5.1; disc, trunc → ContinuousRankLatticesAndFiltrations §3.3; κ → Conventions; D → 3.1; fsg conclusion → Conventions. In Lean all three are written against the file's carriers and elaborate.
- Overlap check: I read the scope sections of ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces and EntropyProfilesAndGaussianModels. Nothing is shared: the first two, and LatticeSystemsWithRealScalingAndPlaces, hand the degree calculus, filtration heights, changes of integral structure and the asymptotic place to this roadmap. A search of the open heads, main and the board packages finds no other owner; HeightsOfFilteredBinaryForms and its Part II only consume these sections.
- Source locators checked against the text: the 15 sampled sections and the 7.4 locator, in 22 AAC26 files; all 34 file locators of the README exist at commit 91ea0fd. One is wrong (C01).
- Library declarations opened at the pin: 24 Mathlib declarations, in the 14 files the supplier contracts name, and Tau Ceti `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (TauCeti/Probability/Distributions/Gaussian/Moments.lean). All exist with the hypotheses the README states, including the normal-space and inner-regularity hypotheses of `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen`.
- Cross-roadmap citations: 44 citation items across 11 roadmaps resolved: at open heads, on main (CATZeroSpaces, ArakelovGeometryAndAbelianHeights), and in accepted board designs (ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII). SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4 exist at its open head and are cited for comparison only.
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings and nothing else. The file has no `variable` block, so no section binder can be lost; the elaborated types match the README statements. The one-tactic probe does not apply to the four theorems, each of which needs its whole route; none is padding.
- Dependency check: `depcheck: 48 roadmaps, 170 edges, 0 problem(s)`.

Source independence: 21 passages compared with 1 source (the 15 sampled sections, plus 1.4, 2.6, 3.1, 4.1, 6.2 and 7.3 against their AAC26 files). None is shared beyond forced formulas and one-line definitions. Largest share AAC26, 72 of 72 file locators. Contents compared with AAC26's folder layout (MDD, FH, BSF, PP, CG, LDP): independent; each layer draws on several folders, and the layer order is the one the Dependencies lines force.

Research link: Layers 5–7 are the three filtration-height estimates that AAC26 (Alpöge, Anonymous and Claude, 2026, project 11-abc-roth-subspace-class-groups) proves and combines toward height bounds for filtered binary forms, and Layer 8 is its asymptotic place. This rests on the README (Downstream consumers) and on AAC26 MDD/ScalarColumnImage.lean and LDP/PrimeWeightedDegrees/ArithmeticBox2.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit for AAC26 (unrefereed Lean, commit 91ea0fd), which carries every headline: grid lemma, Gaussian step, box-sum and invariance estimates, asymptotic place. Field: mathematics. No AAC26 author matches CBirkbeck. The lowest rung is Mathlib's modular lattices; the arithmetic layers rest on five open roadmaps.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope fact. The three arithmetic headlines in `Suggested.lean` use the roadmap's own constants: κ in 5.2, C ≥ 24·log 24 in 6.3, and factor 3 with C ≥ 18·24·log 24 + 33 in 7.4. AAC26 states the same theorems with (3 + 4√3)·π, 96, and factor 5 with 18·96 + 33. The README derives the sharper constants by the same routes and keeps AAC26's as consequences.
- Licence. The manifest records AAC26 as Apache-2.0. The conclusion of `sum_sub_le_sum_gridConvolution` agrees token for token with that of `iocBound` in AAC26 MDD/InfLeOfRightLeInfLeOfLeftLe.lean (line 246); the name and the hypotheses are packaged differently. The body of `IsOnGrid` equals that of `StepLogCondition` in MDD/ScalarColumnImage.lean (line 22).
