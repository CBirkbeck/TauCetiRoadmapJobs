# Review of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (pull request #7271 at c6640fa)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The folder is unchanged since the previous review, so its two small corrections and its format note are raised again: none has been applied. A second full pass, on a different sample of fifteen sections, recomputed every route and constant it touched (κ = 1.8064, log 24, 24·log 24, 18·24·log 24 + 33, the factor 3, 3λ, 120·R²) and found them correct; every supplier citation resolves to a section that states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking. Three points are left for the human reviewers: the constants and the alphabets of the Lean acceptance tests go beyond AAC26, and the Lean of 1.1 is close to AAC26's code.

## C01 — The locator of 3.4(c) names a file that does not state the pairing bound

Raised in the previous review; the sentence is unchanged. A reader who follows the locator of the bound −D_ν(y) ≤ (Σ_ℓ log ℓ·d(n_ℓ, o_ℓ))·‖y°‖ will not find it. The closing paragraph of 3.4 (line 553) cites "FH/BoundedDegree.lean for (c)". That file defines the local height as a limit of brackets and proves its normalisations and a comparison of distances with relative sizes; it mentions neither the pairing b, nor D_ν, nor a centred norm. The bound is in FH/PsiLeSupp.lean, which the same paragraph already cites for (b) and (d): its statement on the changed height (AAC26 FH/PsiLeSupp.lean line 62) gives the class-summed form B·a·‖y°‖, and its first step is the form with Σ_ℓ log ℓ·d(n_ℓ, o_ℓ). The fix is "FH/PsiLeSupp.lean for (b)–(d)". The route of 3.4(c), through LatticeSystemsWithRealScalingAndPlaces §12.3(a), (b) and 3.1(a), is complete and is not affected.

## C02 — The description calls every roadmap the README names, other than those on main, a consumer, but two of its suppliers are neither on main nor open pull requests

Raised in the previous review; the description is unchanged. It says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README cites two suppliers that are neither on main nor in an open pull request, and the merge-order paragraph cannot list them:

- ArithmeticGaussianGeometries §2.1, for saturated realisations, in 2.4, 3.2, 6.1 and 6.2;
- RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3, in the route of 8.2.

Both are accepted designs on the board and both precede this roadmap in the merge order, so the citations are sound; I read the three sections in the designs and they state what is used. But this roadmap can merge only after they reach main, and a reader of the description cannot know it. Text that would be right: "ArithmeticGaussianGeometries (§2.1) and RealisationOfMatrixRankFunctionalsPartII (§§4.2, 5.3) are suppliers that are not yet on main or in open pull requests, and must merge first. SlopesOfHermitianVectorBundles and ArakelovGeometryAndAbelianHeights are named only for comparison."

## N01 — "The grid lemma" already names an unrelated result elsewhere in the repository

Raised in the previous review. On main, SubspaceTheorem and NilpotentLieHeightsAndFiltrations use "grid lemma" for the block grid lemma of DiophantineApproximationAndTranscendence §2.6, on vanishing of polynomials. A reader who searches the repository for 1.1 lands on those first. A distinguishing name would help, for instance "the dyadic grid inequality".

## N02 — The locator of 6.2 omits the file that states the grid form with its constant

The paragraph closing 6.2 (line 735) cites MDD/WordSupInfLeAssocOfLe.lean for the grid form and MDD/MulLeLog.lean for the constant 24. The first has the inequality with the error 2^q·(q + 1)·e; the statement as 6.2(a) writes it, with 24·R·log(2R/δ)·e, is in MDD/DivRightStep.lean (AAC26 MDD/DivRightStep.lean line 153). Adding that file to the locator would let a reader find the statement in one step.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 grid lemma (sample, headline) | chain [0, 1], χ = id, r = q = 1; K² with χ = −val², two lines | chain: 1.1 = 0.5 + 0.4 + 0.2 + 0; K²: left −1/2, right −1, error 2·2·(1/2) = 2 | holds; error needed; staircase indices match supplier §2.1 with m = n + 1 | none |
| 1.2 grid filtrations (sample) | 1_(ℓ₁), 1_(ℓ₂) on grid (1, 1); a = −R in (a) | (b): value K² at 1, 0 at 2, so const_1; ⌈−R/δ⌉ = −r gives y_(−rδ) = ⊤; (e): variance 1/4, 1/2 ≤ 1 | holds; (d) without sign condition follows by Fubini | none |
| 1.3 halving (sample) | w = 1_S, r = 1; y = 1_(ℓ₁), z = 1_(ℓ₂), δ = R = 1 | u₁ = const_0, u₂ = 1_S; d(y, z)² = 1/2 + 1/2 − 0 = 1; (c): 0 ≤ 1/4 − 1/4 + 3 | holds; (m + δ)² ≤ m² + 3Rδ uses m ≤ R, δ ≤ R | none |
| 1.6 ultraproduct limits (sample) | y_J = const_(−1/(J+1)); y_J = const_J; y_J = const_(lam_J) | cls = const_0 with m → 0; ⊤ at every level; const_1 | holds; both portmanteau lemmas exist at the pin with the hypotheses the square meets | none |
| 2.3 arbitrary matrices (sample) | t = (q), s = (1); t = (1/q), M = q; constants for card ι, card κ < 60 | (b): rank S·log q − 8·log 2 ≤ rank S·log q; wrong variant fails iff q > 16; κ·log(1+ι) + (2ι+κ)·log 2 ≤ 2λ(ι+κ) | holds | none |
| 2.4 joins, comparison, raising (sample) | ι = ι′ = 1, S = S′ = W, x = q; G maps K₀ onto K; cost(G) for sizes < 60 | left ≤ log q + 2·log 2, right ≥ log q + 4·log 2; ι·log(2+ι′) + ι′·log 2 ≤ λ(ι+ι′) | holds; general N from N = 1 by x·t, x⁻¹·g | none |
| 2.5 join inequality (sample) | g = [[1, 1], [0, 1]]; S = W ⊕ 0, S′ = (1, ℓ)·W | cost(g) = card ι·(log 3 + log 2); log 6 + 2·log 2 = log 24 = 3.178 < 4 | holds; source states 4·card ι | none |
| 2.7 row towers (sample) | R = 0; z = 1_U; R = 1 … 9999 | 6R·λ(4R+1) ≤ 120·R²·log(2R) for all tried R (10 ≤ 16 at R = 1); Σ_(k<n) λ(2k+3) ≤ n·λ(2n+1) for n < 200 | holds | none |
| 3.4 image inequality, pairing bound (sample) | trivial change; const_c; z = shift_c(y) | (c): −D(y) ≤ 0; both sides 0; both sides of (d) 0; b_y(o) = 0 and ‖y°‖-Lipschitz give (c) | holds; locator of (c) wrong | C01 |
| 4.1 degree of a preimage (sample) | Λ = W^κ; t = 0; sizes < 60 | every deg_ν term 0, claim −card κ·log N − 3λ ≤ 0; (ι+κ)·log 2 ≤ λ(ι+2κ) | holds; source has the same 3λ(m + 2n) and N ≥ 1 | none |
| 4.2 rank jump | Λ = 0, t = (q), P divides q | left 1 − 0; right rel(o_P, q·o_P) = v_P(q) ≥ 1 | holds | none |
| 5.1 Riemann sums | tent of width η < 1, δ = 1; indicator of [−1/2, 1/2], θ = 1/2 | 1 ≤ η/2 + 1; 2 = 1 + 1 | holds, sharp | none |
| 5.2 Gaussian step estimate (headline) | x = zero, δ = A = 1, θ = 1/2; numerical κ; bounds of (c) | T = const_(−1/2), D = 0; ∫_0^∞ = 0.90320, κ = 1.80639; 2·h(P(Z ≥ 1)) = 0.8749 ≥ 0.6931; 2·log 2 + 4√3 = 8.3145 | holds | none |
| 6.1 box defects (sample) | y = z = const_0; nested S ⊆ S′ with K = r(S), K′ = r(S′) | integrand 0; every term of (b) 0; (b) matches the source identity term by term | holds | none |
| 6.2 general and grid forms (sample) | r = 1 … 4999, q least with 2r ≤ 2^q; χ̃ on valued pairs | max of 2^q·(q+1)/(24·r·log 2r) is 0.311; hypothesis for χ̃ equals hypothesis for χ by 6.1(b) | holds | N02 |
| 6.3 box-sum inequality (sample, headline) | χ = deg, w_ℓ = log ℓ, e = log 24 | 24·log 24 = 76.273 < 96; signs: −D(y) − D(z) + Σ − 24·log 24·R·log(2R/δ) ≤ −D(y ⊞ z) | holds | none |
| 6.4 local and changed forms (sample) | exact realisation; y = const_0; subtraction from 6.3 | sci_r = 0; b_z − sci ≤ b_z; dropped terms log ℓ·sci_ℓ ≥ 0 off supp ν | holds; supplier's local height is real at points of X | none |
| 7.1 coordinate subgroups | conjugation by the swap s on a rich alphabet | σ(T) ∩ (I ∖ J) = ∅; d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q) → 0 | holds on every rich alphabet | none |
| 7.2 midpoint concavity (sample) | y = z = const_0; Λ = 0 with trivial change | −ε₀ ≤ 0; −(Λ/2)·3Rδ = −(3/2)·Λ·R·δ and −C·R·log(2r)/2 add to −ε₀ | holds; source has the same ε₀ | none |
| 7.3 core statement | B = 1; trivial change; assembly | I_(s̄∖{0}) = ∅; ⋂_i I_(s̄∖{i}) = ∅; d(y°, const_γ)² = ‖y°‖² + γ² | holds | none |
| 7.4 invariance estimate (headline) | a ≤ 1 or R = 0; main case arithmetic; B = 0 | B·R ≤ C·B^(3/2)·R·log 2; B·a·t ≤ 2βaϱ + 8β²ε; 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 16.5 ≤ 33·log 3; 1405.92 | holds with factor 3 in all cases | none |
| 8.1 word functional | base word, φ ≤ 0 and φ > 0; κ empty | r_φ((1), (o)) = max(0, φ); r_φ = 0 | holds | none |
| 8.2 asymptotic place (headline) | lattice step with E = ⌈exp(s_J)⌉ | δ(W ⊕ S_J, [1 | E]) = δ(S_J, (−E, 1)ᵀ), within 2λ(3) of rank(S_J)·log E, so r_1 = lim rank(S_J) | consistent; route outlined, as the README says | none |
| Conventions witnesses | disc_(1,0), disc_(1,1/2) of const_(1/2); λ; den | const_0 and const_(1/2); λ(2) = 4·log 2; den(1/2, 1/3) = 6 | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | yes | yes | u decreasing, w increasing, u_(m+1) = w_0 = ⊥ |
| 1.2 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1, 7.2 | yes | yes | disc and trunc of 3.3(b) as in the Conventions; 7.2(d) centring |
| 1.3 | ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1, 7.2 | yes | yes | (t·x)_a = x_(a/t) |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | yes | yes | 7.1(c) for finite-step |
| 1.5 | CATZeroSpaces §§1.1, 3.3 | yes, on main | yes | nearest points |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | yes | yes | C ⊇ proj_A(B) |
| 1.6 | ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 4.4, 5.1, 7.1, 11.4 | yes | yes | 1.1(ii) strictness; 1.3(b), (d); 11.4 val = lim_𝒰 |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1, 2.2, Conventions | yes | yes | (D1)–(D8); 1.4(a), (b) |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | 5.3(a) product formula, determinant law |
| 2.1, 3.1, 7.2, 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action, on the mixed alphabet |
| 2.1, 2.3, 2.4, 4.2 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 10.2 | yes | yes | rank–nullity |
| 2.1–2.6, 8.1 (Checks) | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | v = (q, 1): within 2·log 2 of −log abs(q) |
| 2.2, 2.5, 3.1, 3.3, 3.4, 5.2, 6.1, 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 | yes | yes | 2.2(a), (b), (c) |
| 2.4, 3.2, 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2, 1.4 | yes | yes | cocycle; split maps; jdef = ldef([1 | 1], ·) |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | 3.2(c) |
| 2.4, 3.2, 6.1, 6.2 | ArithmeticGaussianGeometries §2.1 | accepted board design | yes | (R1)–(R4), (a), (d); see C02 |
| 2.7, 3.1 | ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 8.1 | yes | yes | 8.1(b): M(1_⊤, x) = m(x) |
| 3.1, 7.2, 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | 8.2(d) |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | 1.1(a) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1, 13.2, 13.3 | yes | yes | 13.3(a), (b) with finite rel |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2, 13.5 | yes | yes | 13.5 asks ind n = 0, which 3.3 imposes |
| 3.3, 3.4, 5.2, 6.1, 6.4 | ArithmeticGaussianGeometriesPartII §§5.1, 5.2 | yes | yes | (A3), (A5), (A7), (A12), (A13); 5.2(a) |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | (a), (b), (c) |
| 4.2 | ArithmeticGaussianGeometriesPartII §§4.1, 5.3 | yes | yes | (N1), (N4), (N5), 4.1(a) |
| 5.2 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5, 10.3 | yes | yes | 10.3 from the chain law alone |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | (a) |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | — |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1 | yes | yes | 3.3(a) |
| 6.1 | ContinuousRankLatticesAndFiltrations §§7.2, 9.1, 10.1 | yes | yes | 10.1(iii) |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations §8.2 | yes | yes | — |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5 | yes | yes | 12.2(a): B = X |
| 7.1 | EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2, 2.4 | yes | yes | 2.2(b), (d); 2.4(a) |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §§2.1, 2.3 | yes | yes | 2.1(b) for directed families; 2.3(b) |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §§2.2, 2.4 | yes | yes | 2.4(b) |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | 5.1(c) |
| 7.4, 8.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | isometries fixing o |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | yes | yes | (s1)–(s4), (r1)–(r8) |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | yes | yes | (2), (3), (5) |
| 8.2 | ContinuousRankLatticesAndFiltrations §§6.4, 11.4, 11.5 | yes | yes | 6.4(a) |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1, 2.2, 11.4, 12.2, 12.4, 13.5 | yes | yes | 11.4(c) |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 | accepted board design | yes | see C02 |
| 8.2 | CATZeroSpaces §2.1 | yes, on main | yes | Busemann convexity |

- Earlier remarks: the previous review had no finding. Its C01, C02 and N01 are not applied (the folder and the description are unchanged) and are raised again above.
- Downstream use: box-sum inequality 6.3 (the Summary and "Downstream consumers"), 8 clauses: arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1; degree → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; fsg → Conventions; grid (δ, R), δ ≤ R → Conventions; y ⊞ z → ContinuousRankLatticesAndFiltrations §7.1; D → 3.1; sci_ℓ → 6.1; finiteness → 6.1(c), the first Lean conjunct.
- Downstream use: invariance estimate 7.4 (the Summary and "Downstream consumers"), 11 clauses: rich alphabet → Layer 7; constant invariant filtrations → Layer 7 and ArithmeticGaussianGeometriesPartII §5.2(b); Fix(I) → 7.1; points of index 0 → 3.3; action on X_ℓ → (A12) and LatticeSystemsWithRealScalingAndPlaces §8.2; d(n_ℓ, o_ℓ) → §1.4 there; class sizes → (ii); D_ν → 3.3; b^ℓ → §12.3 there; ‖y°‖ → ContinuousRankLatticesAndFiltrations §§5.1, 7.2(d); integer steps → Conventions.
- Downstream use: Gaussian step estimate 5.2, 7 clauses: x finitely supported → EntropyProfilesAndGaussianModels §§4.1, 4.3; ‖x‖ → §5.4 there; F → ArithmeticGaussianGeometriesPartII §5.1; disc, trunc → ContinuousRankLatticesAndFiltrations §3.3; κ → Conventions; D → 3.1; fsg conclusion → Conventions. All three are written in Lean against the file's carriers and elaborate; the asymptotic place 8.2 is named in the module docstring as not statable, and no supplier file declares a carrier for places.
- Overlap check: read ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels; nothing shared. By their sections, ContinuousRankLatticesAndFiltrationsPartII Layers 2, 5, 6 and 7 state none of 1.3–1.6 (Layer 6 treats ultralimits of metric spaces, not levelwise limits of filtrations). Ownership was also searched in the open heads and on main for grid convolutions, box defects, filtration heights and changes of integral structure: no other owner.
- Source locators: the 15 sampled sections read in 19 AAC26 files at commit 91ea0fd; all 34 files behind the README's 72 file locators exist there. One locator is wrong (C01) and one incomplete (N02).
- Library declarations opened at the pin: 20, in the 14 Mathlib files the supplier contracts name and in Tau Ceti `TauCeti/Probability/Distributions/Gaussian/Moments.lean`; all exist under the names given (`IsCompact.ultrafilter_le_nhds` as an alias in `Mathlib/Topology/Compactness/Compact.lean`).
- Lean: `lake env lean` gives four `sorry` warnings and nothing else. The file has no `variable` block; the elaborated types of the four theorems match 1.1, 5.2(a)–(b), 6.3 and 7.4. The 67 restated supplier definitions are textually identical to those in the suppliers' own files. None of the four theorems closes with `rfl`, `simp`, `infer_instance` or `trivial`; none is padding.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 48 roadmaps, 170 edges, 0 problem(s)`. No change outside the folder.

Source independence: 21 passages compared with 1 source (the 15 sampled sections, and the routes of 1.1, 2.5, 6.2 and 7.2 and two docstrings against the AAC26 files); none shared: AAC26 is Lean code without prose, and only forced formulas agree. Largest share AAC26, 72 of 72 file locators. Contents compared with AAC26's folder layout (MDD, FH, BSF, PP, CG, LDP): independent; each layer draws on several folders, and the layer order is the one the Dependencies lines force.

Research link: Layers 5–7 are the three filtration-height estimates that AAC26 (Alpöge, Anonymous and Claude, 2026, project 11-abc-roth-subspace-class-groups) proves and combines toward height bounds for filtered binary forms, and Layer 8 is its asymptotic place. This rests on the README (Downstream consumers) and on AAC26 MDD/ScalarColumnImage.lean and LDP/PrimeWeightedDegrees/ArithmeticBox2.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit for AAC26 (unrefereed Lean, commit 91ea0fd), which carries every headline: grid lemma, Gaussian step, box-sum and invariance estimates, asymptotic place. Field: mathematics. No AAC26 author matches CBirkbeck. The lowest rung is Mathlib's modular lattices; the arithmetic layers rest on five open roadmaps.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope fact. The Lean acceptance tests use the roadmap's own constants: κ in 5.2, C ≥ 24·log 24 in 6.3, factor 3 with C ≥ 18·24·log 24 + 33 in 7.4. AAC26 has (3 + 4√3)·π, 96, and factor 5 with 18·96 + 33.
- Scope fact. AAC26 works on the mixed alphabet. The README states 5.2, 6.3 and 8.2 on every coordinate alphabet and 7.4 on every rich alphabet with constant invariant filtrations; the route of 8.2 is an outline (Conventions, "Routes").
- Licence. The manifest records AAC26 as Apache-2.0. The conclusion of `sum_sub_le_sum_gridConvolution` agrees with that of AAC26 MDD/InfLeOfRightLeInfLeOfLeftLe.lean line 246; the body of `IsOnGrid` equals the definition at MDD/ScalarColumnImage.lean line 22.
