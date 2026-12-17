# Review of ContinuousRankLatticesAndFiltrationsPartII (pull request #7002 at f9de014)

**Verdict:** accepted

**Summary.** No finding. I checked the 15 sampled sections against their AAC26 files and KL97 pp. 131–132, and every computed Check I redid holds. `Suggested.lean` elaborates with 18 sorried theorems; none of them closes with one tactic, and 7.3 follows in Lean from 7.2 and 4.2(b). Three small corrections remain: two concern the claim that LatticeSystemsWithRealScalingAndPlaces consumes this roadmap, and one a page locator. One format note concerns the form of the `*Needs:*` lines.

## C01 — README lists LatticeSystemsWithRealScalingAndPlaces as a downstream consumer, but that plan uses nothing here

Under Downstream consumers, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md` line 1182 names LatticeSystemsWithRealScalingAndPlaces and says that "the statements here that apply are 1.1, 3.1, 4.1, 7.1 and 7.2". That plan sits earlier in the merge order. Its scope paragraph (`packages/LatticeSystemsWithRealScalingAndPlaces/design/README.md` line 1256) says that nothing there depends on this roadmap. It states two of these results itself: 7.2(a) as its 2.2 for the shift lattice of its 2.4, and 3.1 as its 12.1.

Repair: drop the entry from Downstream consumers. Add to the neighbours list in Scope and ownership: "LatticeSystemsWithRealScalingAndPlaces treats shift lattices and their L² points; it states the Hadamard property of 𝔉(L) and squared Busemann limits itself, and uses nothing here."

## C02 — The pull request's description says LatticeSystemsWithRealScalingAndPlaces uses this roadmap

The "Why Tau Ceti wants it" paragraph says: "LatticeSystemsWithRealScalingAndPlaces uses its cone structures and cone of filtrations". For the reason given in C01, the head and the cited plan contradict this. Suggested text: "Later work on entropy profiles and heights of filtered binary forms rests on the cone of Layer 7 and the canonical filtration of 10.3."

## C03 — The KL97 locator gives p. 132 for material that starts on p. 131

README lines 711 and 1329 cite "§2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132)". Line 711 credits these locators with the treatment of nonprincipal ultrafilters on ℕ. The ultrafilter definition (Definition 2.4.1, §2.4.1) and the construction of the ultralimit at the start of §2.4.2 are on p. 131 (KL97 lines 641–658). Only the two lemmas are on p. 132 (KL97 lines 660–697). Repair: write "§§2.4.1–2.4.2 (pp. 131–132), Lemmas 2.4.2 and 2.4.4 (p. 132)".

## N01 — `*Needs:*` lines name the base roadmap as "base k.n"

11 of the 30 `*Needs:*` lines cite the base roadmap as "base k.n"; for example, 7.2 has "base 3.3, 4.4, 5.1, 5.3, 6.2, 6.4". The repository README asks that another roadmap be cited by its name and an id, so that tooling can read these lines. Write "ContinuousRankLatticesAndFiltrations 3.3, 4.4, …" in the `*Needs:*` lines. The prose can keep "base".

## Verified sound

| target | input | computed value | agrees |
|---|---|---|---|
| 1.1 geodesic points (sampled, headline) | uniqueness from 1.1(a) at z = p′; fold Check, d(x, y) = 2 ↦ 1 | d(p, p′)² ≤ 0; image of p_(1/4) is o, not the point at 1/4, so (d) needs d preserved | yes |
| 1.2 dense criterion | circle of length 4, antipodes, z = m + 2 | 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 fails; ℚ² not geodesic | yes |
| 2.1 projections (sampled) | discs of radius 1 + 1/n; segments [0, min(n, 5)] | projections (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) | yes |
| 2.2 barycentres | tripod, legs of length 1, weights 1/3 | G(s) = 1 + (2s + 3s²)/3 > 1 for s > 0, minimum at o | yes |
| 2.3 fixed sets (sampled) | reflection of ℝ; rotation of ℝ² | Fix = {0}; orbit barycentre = projection onto Fix = 0 | yes |
| 3.1 squared Busemann (sampled) | line, plane, tripod, γ(s) | b(n) = n; (c) equalities; tripod b = −s and s; b(γ(s)) = c²s | yes |
| 4.1 cone, pairing (headline) | sup-norm ℝ², x = (1, 0), y = (1, 1) | ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8 ≠ 1/4 without CAT(0) | yes |
| 4.2 box sum (sampled, headline) | tripod, ‖x‖ = 1, ‖y‖ = 2 | ⟨x, y⟩ = −2, ‖x ⊞ y‖² = 1, d(x, x ⊞ y) = 2; (b) −3 ≤ −1 | yes |
| 4.3 scaling-stable sets | tripod, x, y on legs 1, 2, v on leg 3 | d(x ⊞ tv, y ⊞ tv) = 2(1 − t), then 0; half-line ⟨z, p⟩ = 9 | yes |
| 4.4 flat sets | tripod, three legs | ⟨z, x ⊞ y⟩ − ⟨z, x⟩ − ⟨z, y⟩ = −2 ≠ 0 | yes |
| 4.5 opposite pairs (sampled, headline) | tripod, x, x′ at 1 on legs 1, 2 | ⟨x, x′⟩ = −1; E = legs 1 ∪ 2; g = −2s on leg 3 | yes |
| 4.6 compatible flat set (sampled, headline) | pairs on legs (1, 2) and (1, 3) | g(y′) = −2 so incompatible; one pair gives K ≅ ℝ | yes |
| 5.1 cube inequality (headline) | ℝ² square; ℓ¹; ultrametric | 8 = 8; ℓ¹ 16 > 8; ultrametric 2 ≤ 8 | yes |
| 5.2 inductive means (sampled, headline) | z = (0, 1), w = (½, ½); reflection y = 3 | V = 1/4, n = 1 average 1/8 = V/2; 9/2 = d(y, p)²/2 | yes |
| 5.3 three sets (headline) | equality Check | 10 = 1 + 9 | yes |
| 6.1 products, rescaling | midpoints in PiLp 2 | coordinatewise CN inequalities sum to the CN inequality | yes |
| 6.2 ultralimits (headline) | X_i = ℚ, nonprincipal 𝒰; principal 𝒰 | X_𝒰 ≅ ℝ complete; principal gives ℚ, so factor completeness needed | yes |
| 6.3 Hadamard, cones (headline) | X_i = ℝ, o_i = i | 2x_i at distance i from o_i, unbounded; X_𝒰 ≅ ℝ via x_i − i | yes |
| 7.1 convolution midpoints | x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃) | d(x, m)² = 1/4; CN 1/4 ≤ 3/4, gap 1/2 = m(z) | yes |
| 7.2 cone theorem (sampled, headline) | two lines in K² | ‖1_ℓ‖² = 1/2; 1_(ℓ₁) ⊞ 1_(ℓ₂) = const_1; ⟨1_(ℓ₃), const_1⟩ = 1/2 ≠ 0 + 0 | yes |
| 7.3 superadditivity (headline) | X = ω, Y = ω² on [0, 1], Z = X | 1/3 + 1/4 = E[X(X + Y)] | yes |
| 8.1 functional calculus | flat sector of two filtrations | isometric to {u ≤ v} scaled by 1/√2 | yes |
| 8.2 maps of lattices (sampled) | {1, 2, 3} → K³; doubling K² → K⁴ | d² 2/3 → 0, pairing 1/3 → 2/3; d² 2 → 4 = C·2 | yes |
| 9.1 opposite filtrations (sampled, headline) | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)) | ν = (δ_(1,−1) + δ_(0,0))/2; val(x_0 ⊓ x′_0) = 1/2 = μ_x({0}) | yes |
| 9.2 cancellation set (sampled, headline) | same, third line ℓ″ | D(ℓ) = D(ℓ′) = 0, D(ℓ″) = −1/2; 1_(ℓ′) ∗ 1_ℓ = const_1, const_1 ∗ x′ = 1_(ℓ′) | yes |
| 9.3 flat sets of filtrations (sampled) | same pair, const_(±1) | const_1 ∈ K; ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0 | yes |
| 10.1 slope maximisers | x = 1_ℓ, a = 1/2 and a = 1 | values 0, 1/4, −1/4, 0; at the atom, maximisers 0 and ℓ | yes |
| 10.2 closed supermodular maximisers | a < b, S, T maximisers | (b − a)(val T − val(S ⊓ T)) ≥ 0 gives monotone greatest maximisers | yes |
| 10.3 canonical filtration (sampled, headline) | rank-two example | h = K², ℓ₀, 0 at a ≤ −2, (−2, 2], > 2; m(h) = 0; ‖h‖ = 2; slopes ±1 | yes |
| 10.4 [−∞, ∞) degrees (sampled) | chain [0, 1], deg = −∞ on [1/2, 1) | sup F_0 = 1/2 on P, not attained without upper semicontinuity | yes |

- All 30 sections were read. The 15 sampled sections match their 16 AAC26 files (commit 91ea0fd) in theorem, hypotheses and generality, and so does 4.1's file. Where the README says so, the source bundles completeness (README line 50).
- KL97 pp. 131–132: Lemma 2.4.2 gives completeness for arbitrary pointed metric spaces along nonprincipal ultrafilters on ℕ, and Lemma 2.4.4 passes CAT(κ) to ultralimits. Both are as the README uses them.
- `Suggested.lean` elaborates at the pins with 18 sorried theorems and real-bodied definitions, and no other message. Every Mathlib and Tau Ceti name it cites resolves at the pin.
- One-tactic probe (`rfl`, `infer_instance`, `simp`) on a copy: 0 of 19 goals close. Every theorem is a README headline. No padding.
- Every headline in the overview is stated in Lean. The statements match the README, including the binders for P, B and the metric hypotheses.
- Merge order: suppliers ContinuousRankLatticesAndFiltrations (#6941) and LengthSpacesAndPointedLimitsDictionary (#6314) precede this roadmap; CATZeroSpaces is on main. All cross-roadmap needs point backwards.

Downstream use: 7.2 cone theorem (from the description's "Why Tau Ceti wants it" and README Downstream consumers), 9 clauses: continuous rank lattice → base 1.3, `IsContinuousRankLattice`; 𝔉(L) → base 3.1, `SquareIntegrableFiltration`; distance → base 5.1, 5.3, `filtrationDist`; completeness → base 6.2; CAT(0) → 1.2 with base 6.4(a) and 7.1(c), `TauCeti.IsCATZeroSpace`; cone point and dilation → base 3.2, 3.3, `constFiltration`, `filtrationDilation`; cone axioms → base 4.4, 5.1(b), `IsConeStructure`; x ⊞ y = x ∗ y → 1.1(b), 7.1(a), base 7.1, `IsBoxSum`, `supConv`; ⟨x, y⟩ = M(x, y) → base 4.2, 5.1(c), `basedPairing`, `IsJointRankMeasure`. A 13-line Lean probe derives 7.3's pairing form from `isCATZeroSpace_squareIntegrableFiltration`, `exists_isConeStructure_squareIntegrableFiltration` and `IsConeStructure.basedPairing_add_le`, with no extra hypothesis.

Downstream use: 10.3 canonical filtration (same sources), 9 clauses: P with ⊥, ⊤ → Mathlib `Sublattice`; deg supermodular, closed, deg(⊥) = 0 → 10.2, `IsClosedDegree`; ID_deg bound on finite-step y in P → base 8.1(b), `degreeIntegral`; h with values in P → 10.2(c), (d); deg(S) ≤ ⟨1_S, h⟩ → 10.1, 7.2(b), `oneStepFiltration`, `filtrationPairing`; equality at values → 10.1; deg(⊤) = m(h) → 10.3(b) route, base 4.3; uniqueness → 10.3(b) route; ‖h‖ ≤ max(B, 0) and its minimality → 10.3(c), base 8.1, `degreeIntegral_le_mul_of_canonical`.

Downstream use: 6.3 for X_i = 𝔉(L_i), the ultralimits of filtrations that the base leaves to this roadmap, 5 clauses: factors Hadamard with a cone structure → 7.2; base points const_0 → 7.2(b); admissible families → 6.2, `AdmissibleFamily`; pseudometric → 6.2(a), `exists_pseudoMetricSpace_admissibleFamily`; Hadamard limit with cone structure → 6.3(a), (b), `separationQuotient_admissibleFamily_hadamard`, `exists_isConeStructure_separationQuotient`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 6.3 | CATZeroSpaces 1.1 | main | yes | complete pseudometric with CN points for all pairs is CAT(0) |
| 4.1, 5.1 | CATZeroSpaces 1.3 | main | yes | quadrilateral inequality, ultrametric case in its Checks |
| 2.1, 4.2, 4.3, 6.3 | CATZeroSpaces 2.1 | main | yes | Tau Ceti `IsGeodesicSegment.dist_le_of_isCATZeroSpace` |
| throughout | CATZeroSpaces 3.1 | main | yes | restated as `IsGeodesicallyConvexSet` |
| 5.2 | CATZeroSpaces 3.2 | main | yes | variance inequality without completeness |
| 2.1–2.3, 4.3, 5.3 | CATZeroSpaces 3.3 | main | yes | nearest points, Pythagoras, 1-Lipschitz remark |
| 2.2, 2.3 | CATZeroSpaces 3.4, 4.1, 4.2 | main | yes | barycentre bound, circumcentres, fixed point |
| 6.1 | CATZeroSpaces 6.1 | main | yes | binary WithLp product, convex subsets |
| 6.1(b) | LengthSpacesAndPointedLimitsDictionary 2.1 | #6314, earlier | yes | rescaled space, complete iff X is |
| 8.2, 9.2, 10.2–10.3 | base 1.3(b), (c), 1.4(b) | #6941, earlier | yes | rd-limits, completeness, measure algebra |
| Layers 7–10 | base 3.1–3.4, 4.2–4.4 | #6941 | yes | filtrations, joint measures, slice measures, moments |
| 7.2, 7.1, 9.1 | base 5.1, 5.3, 6.2, 6.4, 7.1, 7.2(c) | #6941 | yes | distance, completeness, density, convolution identities |
| Layers 9–10, 7.1 | base 8.1, 8.3 | #6941 | yes | layer-cake, Hölder bound, finite-step superadditivity |
| 8.2, 6.2 Checks | base 10.3, 11.4, 12.1 | #6941 | yes | Sub(ι), ultraproducts; morphisms send ⊤ to ⊤ |
| 1.1, 3.1, 2.2, 4.1, 7.2, 10.3 | Tau Ceti, 17 names | pin | yes | CAT(0), Busemann, Fréchet barycentres, RankDegree |
| 1.2–10.3 | Mathlib, 22 names | pin | yes | each resolved at the pin |

Overlap check: I read the nearest open roadmaps: ContinuousRankLatticesAndFiltrations #6941, InjectiveMetricSpacesAndTightSpans #3911, ArithmeticTensorPricesPartII #6991, HigherTeichmullerTheoryDictionary #6376 and RealisationOfMatrixRankFunctionals #7014. #5417 is a metadata pull request. CATZeroSpaces on main was read too. None of these states a result of this roadmap. The only double statement found is in a plan that is not yet open (see For the human reviewers).

Source independence: 22 passages compared with 2 sources: the 15 sampled sections at their AAC26 files, the 6.2 and 6.3 Checks at KL97 pp. 131–132, and 5 further sections at their AAC26 files (5.3, 7.1, 7.3, 10.1, 10.2). None is shared: the AAC26 files hold Lean only, with no comments or docstrings, and the only words shared with KL97 are "pointed metric spaces". The largest share is AAC26, 30 of 32 locators. Contents compared with AAC26's folders (CAT0Geometry, L2Filtrations, FiniteMassSystems, MetricUltralimits): independent. Layers 4 and 9 draw on several folders, and the file names are machine-made.

Research link: 6.2–6.3 extend Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4 (ultralimits of CAT(κ) spaces), which serve their quasi-isometric rigidity of symmetric spaces and Euclidean buildings. The Checks of 7.2 identify 𝔉(L) for subspaces of Kⁿ with weighted flags in a vector-building apartment. 10.3 is a continuous Harder–Narasimhan filtration. Rests on the README and KL97.

## Not verifiable

- The KL97 text is a scanned extraction with garbled symbols. The lemma numbers, page headers and statements are readable; the symbols in the proofs are not.
- The LatticeSystemsWithRealScalingAndPlaces plan cited in C01 is a board package, not a pull request or a roadmap on main.

Automatic checks set aside as false positives: the automatic citation resolution listed `IsConeStructure.basedPairing_smul_smul`, `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite` and `IsConeStructure.exists_isFlatSet_of_compatible` as found nowhere, but all four are declared in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` (lines 127–153). The automatic library-match search stopped after 21 of 43 declarations. For the rest, I checked by hand that Mathlib and Tau Ceti at the pin have no cone structures, metric ultralimits or Enflo-type statements.

## Source issues

- none

## For the human reviewers

- Scope: every section's locator is AAC26, a machine-written, unrefereed Lean repository (README line 1328). KL97 is cited only as a comparison for 6.2–6.3. A search for a refereed source of 7.2 found only Cornut, arXiv:1411.5567, which is not cited.
- Licence: AAC26 is a public GitHub repository (commit 91ea0fd), and its licence is for you to read. No `Suggested.lean` declaration shares its name or binders with an AAC26 declaration.
- Double statement: the LatticeSystemsWithRealScalingAndPlaces plan (`packages/LatticeSystemsWithRealScalingAndPlaces/design/README.md` line 1256) is earlier in the merge order. It also states this roadmap's 7.2(a) (its 2.2 via 2.4) and 3.1 (its 12.1), and cites nothing here.
