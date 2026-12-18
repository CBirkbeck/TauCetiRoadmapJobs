<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7843782579 -->
Red team round 1 pass a (claude) of 9435b88

Verdict: accepted

**Source independence:** 20 passages compared with 1 source (15 statements at their locators and 5 docstrings of the Lean file, against Lean code that has no docstring and no comment line in any of the 57 cited files), none shared; largest share AAC26, 31 of 31 locators; contents compared with the folder structure of AAC26: independent (11 layers against 8 folders, no one-to-one run: Layer 1 draws on TF and GM, Layer 6 on GM, PT, TF and CH, Layer 11 on UL, PV, GM and GGE).

**Research link:** the headline targets are the realisation, product-formula and binary-model steps of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, and supply the first hypothesis of the existence chain for Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README (Summary, Downstream consumers) and on the AAC26 files read. No refereed article states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, each opened in its file. Field: pure mathematics. Personal: the source's authors are Alpöge and Sutherland; neither is the pull request's author. Fit: built on Mathlib's Gaussian laws and Hahn–Banach through five open roadmaps.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Four small corrections and one format note, none blocking. All 31 sections and all 60 declarations of `Suggested.lean` were read in full and recomputed; every supplier citation resolves to a section that states what is used; the five headline statements agree, hypothesis for hypothesis, with the theorems of the source development that carry them. The base roadmap GaussianModelsFromPlanarPrices is on the board as an accepted design only, and its citations were checked against that design (`packages/GaussianModelsFromPlanarPrices/design/README.md`).

No findings (R).

## C01 — The sentence that Euclidean Gaussian functionals exist on every ℝ^q does not say over which ring, and over some rings there are none

In 1.2, after (d) (line 74), the README says that Euclidean Gaussian functionals on every Euclidean space ℝ^q exist and that 4.2 obtains them. The layer opens with "R is a commutative ring, tag functionals are over R", so a reader takes the sentence at that generality and looks in 4.2 for a construction over R. 4.2 gives one for q ≥ 1 over a field K that carries a flat, and the base roadmap gives a flat over ℚ only (its 3.5 and 6.5). Over the zero ring no Euclidean Gaussian functional exists: the 1 × 1 matrices (1) and 0 coincide there, so (zero) of a two-sided functional gives N(((ζ, 0)), ((ξ, 0)), (1)) = 0, against the pair value exp(‖ξ − ζ‖²/2) ≥ 1. The smallest change is to name the ring, for instance: "Over ℚ, and over every field that carries a flat, Euclidean Gaussian functionals on ℝ^q exist for every q ≥ 1 (4.2), and on ℝ^0 by the pull-back (b)." No stated result uses the sentence: 1.3 and the two Lean theorems take N as a hypothesis, and are vacuous over the zero ring.

## C02 — The locator of 1.1 gives GM/Step.lean for the step of a ray, whose definition is in a file the README does not cite

The locator of 1.1 (line 47) says that GM/Step.lean holds "the step of a ray, its two bounds and its relative size at ξ = 0". A reader who opens that file finds the two bounds (AAC26, GM/Step.lean lines 41–47) and the value of the tail at σ = 0 (line 51), but not the definition: the step is defined in TF/TagPreorder.lean (AAC26, TF/TagPreorder.lean lines 167–168), as a greatest lower bound of the subspaces U(γ(y), c − y·b) ⊔ K(k₀) over y ≥ 0, with a junk value when none exists. Add TF/TagPreorder.lean to the locator of 1.1 for the definition (and to the list of files in the manifest's note), and keep GM/Step.lean for the bounds.

## C03 — The route of 4.3 uses the profile distance, common chains and the Gram chain, which neither its needs line nor the Conventions name

Step 1 of the route of 4.3 (line 300) gives the limit exp(d_I(x, x′)²/2) "for x, x′ on a common chain over I" and rests on "the hull comparison of step 3 of 4.4, which uses only base 7.4(a), 8.1 and 8.5(b)". The symbol d_I is defined nowhere in this README: the Conventions list the profile pairing and the norm, not the profile distance (EntropyProfilesAndGaussianModels §5.3). Step 3 of 4.4 starts from the product decomposition of its step 2, which takes the strict chain and its times from EntropyProfilesAndGaussianModels §5.6 and the integers n_r(j) from base 9.3; so "uses only" understates it. The needs line of 4.3 (line 296) cites EntropyProfilesAndGaussianModels §4.3 alone. Add EntropyProfilesAndGaussianModels §§4.1, 5.3 and 5.6 to the needs line and the Dependencies paragraph of Layer 4, name d_I in the Conventions ("Paths"), and say in step 1 that the comparison is steps 2–3 of 4.4. No cycle arises: those steps do not use 4.3.

## C04 — The value 0 of the tensor 1 is attributed to (const), which does not give it at distinct labels

The route of 9.2(a) (line 660) writes "Z = 1, of value 0 (base 2.1, (const))". In the base roadmap (const) says that val(T; y) = 0 when all labels are equal or there is no leg; at two legs with distinct labels, the case the third Check of 9.1 computes, it does not apply. What gives val(1; y) = 0 for every y is the first item of the API of base 2.1, from (mul) and 1 ≈ 1 ⊗ 1. Replace "(const)" by "the API of base 2.1" there. The first Check of 10.2, where y is constant, uses (const) correctly.

## N01 — Two definitions are listed under the wrong supplier in the Conventions

In "Formal statements" (line 32) `IsSquareIntegrableFiltration` and `supConv` open the list of definitions "of EntropyProfilesAndGaussianModels"; they are ContinuousRankLatticesAndFiltrations 3.1 and 7.1, as their docstrings in the Lean file say. Move the two names to the first list.

## Supplier citations

The base roadmap was read from its accepted design on the board; the other four at the heads of their open pull requests. "Found" means that the heading exists there under that number.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | realisation over every commutative ring, M complete and strict |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3, 12.3 | yes | yes | 1.3(d) complete lattice; axiom (iv); sub-quotient of a strict complete system with rel(A, B) < ∞ |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6, 8.3 | yes | yes | pull-back along monotone maps; N′(b, a, m) = N(−a, −b, mᵀ) keeps the shift law |
| 1.3 | RealisationOfMatrixRankFunctionals §§8.2, 8.3 | yes | yes | one-coordinate form is the first Check of 8.2 |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | survival functions, joint rank measure |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes | yes | γ_(p,q,r) with the same three conditions on p, q, r |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4, 8.1–8.6 | yes (design) | yes | 7.4(b), (c); 8.4(a); 8.5(a) needs W(y) ≤ G, met at G = s + 4ρ since W ≤ s + πρ |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4, 7.6 | yes | yes | entry bound; ultralimit under a bound on pair values |
| 4.2 | GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a), 9.5 | yes (design) | yes | positions and constant of P_j(ξ) affine in ξ, as 9.5 writes them |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.5(b), 9.1–9.4 | yes (design) | yes | |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes | yes | |
| 4.3 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | a filtration on I is one on every J ⊇ I; see C03 for §§4.1, 5.3, 5.6 |
| 4.4 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | yes (design) | yes | 9.3 needs Y_0 ≤ π_I, met by Y_0 = π_I |
| 4.4 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | Gram formula with times ξ_i and gaps e_i > 0 |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1, 4.2 | yes | yes | read preserves rel, sums and meets on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3, 12.3 | yes | yes | conditions (1)–(6) of an L² filtration |
| 5.1 | EntropyProfilesAndGaussianModels §§4.3, 5.4, 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 10.1, 13.3 | yes | yes | independence is of the generated families |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f), 7.2 | yes | yes | criterion: ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩ |
| 5.2 | EntropyProfilesAndGaussianModels §§10.1, 10.2 | yes | yes | |
| 6.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.6 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModels §§4.1, 5.4 | yes | yes | |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6, 9.2–9.5 | yes (design) | yes | mirror flat; homogeneity is 8.6(b) |
| 6.4 | RealisationOfMatrixRankFunctionals §§4.2, 8.3 | yes | yes | |
| 6.4 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 13.3 | yes | yes | normal form 9.4(a) |
| 7.1 | RealisationOfMatrixRankFunctionals §§1.3, 4.2, 8.3 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank(W^ρ) = card ρ·mass; rank–nullity |
| 7.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1, 9.2 | yes | yes | |
| 7.2 | EntropyProfilesAndGaussianModels §§9.1, 9.2 | yes | yes | column filtration of total rank card ρ under the unit-column condition |
| 7.2 | ContinuousRankLatticesAndFiltrations §§3.1, 10.2 | yes | yes | condition (6) |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes (design) | yes | |
| 8.1 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1, 9.2 | yes (design) | yes | |
| 8.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1 | yes | yes | |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes (design) | yes | val ≥ 0 and val(c·T) = val(T) are the API of 2.1; see C04 |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes (design) | yes | |
| 9.3 | GaussianModelsFromPlanarPrices §§2.3, 7.1 | yes (design) | yes | the six laws of a leg valuation |
| 10.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2, 4.3 | yes (design) | yes | translation invariance of flats |
| 10.2 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes (design) | yes | 6.3 does not use clause (v) |
| 10.3 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes (design) | yes | |
| 11.1 | GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1, 7.2 | yes (design) | yes | (ii) and (iii) of 6.2 give homogeneity of F |
| 11.1 | EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6, 10.3 | yes | yes | (prime), (le), (star) as used |
| 11.2 | GaussianModelsFromPlanarPrices §6.2 | yes (design) | yes | |
| 11.2 | EntropyProfilesAndGaussianModels §§8.1, 8.4, 9.1 | yes | yes | |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | yes (design) | yes | "a Liouville flat certificate exists" |

Dependency check: `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`; no UPWARD and no CYCLE line. No supplier addition is made (`additions.json` is empty) and no gap is declared. The needs lines and Dependencies paragraphs all write the supplier's full name with a section sign.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 step of a ray | points, b ≤ 0 and b > 0 | members of size e^(c − y·b); b > 0: infimum 0, step = K by strictness; b ≤ 0: step = Y_0 of size e^c | holds | none |
| 1.2 definition, (a)–(d) | E = 0; heights (0, 1) and (1, 0); zero ring | N = e and e^(−1) by the shift law; over the zero ring (zero) gives 0 against pair value ≥ 1 | holds; no functional over the zero ring | C01 |
| 1.3(a) and Lean `exists_isRayStep_rel_eq` | ξ = 0 at b ≤ 0 and b > 0; ‖ξ‖ = 1, b = 1; model {t ≤ e^(h + ⟨ξ, z⟩)} under the Gaussian law | 1 and 0 = tail(0, b); 0.1587 < e^(−1/2) = 0.6065 (the bound of 1.1(c)); model gives e^c·P(⟨ξ, z⟩ ≥ b) | holds | none |
| 1.3(b) and Lean `rel_inf_eq_of_isRayStep` | orthonormal; η = −ξ; η = ξ; ξ = 0; p = −‖ξ‖ | 1/4; 0; 1/2; tail(‖η‖, b) for a ≤ 0 and 0 for a > 0; same law after Z₁ ↦ −Z₁ | holds, independent of the choice of p, q, r | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | e^(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 1.887 | holds | none |
| 1.4 charts | y = 0; one ray; two descriptions of one tag (x₁ = D₂x₀; x′ = zero in (add)) | e^(c − d); Γ₁₁ = ‖ξ‖²; ξ₁ = 2ξ₀ and ξ₃ = ξ₁, ξ₂ = 0, consistent | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V(a) = m·e^(ac), both sides m·c; left side −m·L·log 2 → −∞ | holds; hypothesis needed | none |
| 3.1 | ℕ; max on ℕ²; min(n, 1) | q(n) = n·q(1); (1, 1) ≤ 0 within 1 exactly; q(2) = 1 ≠ 2 | holds | none |
| 3.2 and Lean `exists_addMonoidHom_of_sandwich` | L = ∅; M = 0; ℕ with B from (1, 2); ℕ² with max and two choices of B; ℕ ∪ {∞} with q(∞) = 0 | t ≤ 0 on both sides; Δ = q forced, 2 ≤ 1 fails with (H1) false; Δ = (a₁ + a₂)/2 and Δ = a₁; (H2) fails at a = ∞ and the conclusion would be false | holds; (H1) and (H2) both needed | none |
| 4.1 | trivial family, s = 1; constants → ∞ | e^(h − h′); e^(c(σ)) unbounded | holds | none |
| 4.2 | ζ = ξ; q = 1, ξ − ζ = 1 | 1; e^(1/2) = 1.6487 | holds | none |
| 4.3 | zero path; heights | value 0, r = 1; e^(c − d) | holds | C03 |
| 4.4 (D) | x₀ = x₁ one-step; x′ = zero | exp(log 2/2) = 1.414; Γ = ((α, 0, α), (0, 0, 0), (α, 0, α)) | holds | none |
| 5.1 | one-step path; zero | ranks 1/2 at 0 and 0.1587 at (log 2)^(1/2) = 0.833; const_0 | holds | none |
| 5.2 clauses and Lean `SatisfiesModelClauses` | Θ = const_0; x′ = zero; I = I′ = ∅; x on two disjoint sets | (move), (add) hold and (normal) fails (rank 1 against 1/2); const_0 ∗ const_0 = const_0; W ⊠ W of rank card ι·card κ; forces x = zero | holds; (add) criterion: ‖Θx ∗ Θx′‖² = α + β = ⟨w, Θx⟩ + ⟨w, Θx′⟩ | none |
| 6.1 | I = ∅; c = 0; ρ = ι = one point, a = c₀ | card ρ; card ρ; e^c = (e^c − 1)·1 + 1 | consistent | none |
| 6.2 | I′ = ∅; 1 × 1 matrices | 𝔄 recovered; product of pair values 1·1 | consistent | none |
| 6.3 | ‖x‖ = 1, b = 0, Ξ = 4 | ⌊e^8/4⌋ = 745 | holds as outlined | none |
| 6.4 | one coordinate | tail·tail; 1/4 at a = b = 0 | holds | none |
| 7.1 | identity system; one column (x, β₁); ρ empty | e^(aβ) on both sides; e^(aβ₁ + a²‖x‖²/2) on both sides; 0 | holds | none |
| 7.2 | identity system; T(x, x, 0) | β; E(‖x‖Z) = 0 | holds | none |
| 7.3 | I = ∅, one row; I = {0}, j = 1 | value β = L·(β/L); 2 samples | holds | none |
| 8.1, 8.2 | ρ empty; filter | 0 = 0; curry ≤ product, so the product limit is stronger; (link) equals 7.3 followed by 7.2 term by term | holds | none |
| 9.1 | T = (n); 2 = 1 + 1; Z_M at δ = 1, G = 1/2 | −v_ℓ(n); G·log 2 > −1; ≤ −(log M)/2, so −∞ | holds | C04 |
| 9.2 | T = (12), ℓ = 2; T = (1/ℓ); Δ_V(M) at two points at distance 1 | −2 and −3 for (24); 1 > 0; log M both as lower and upper bound | holds | none |
| 9.3 | all labels equal; n = 0 in (pow); S = ∅ in (eq) | both sides −v_ℓ(n); smoothed(1) = 0; w_∅ = 0 | holds | none |
| 10.1 | one-leg all-ones tensor; one-point B | rate log q exactly; every rate | holds | none |
| 10.2 | constant y; Δ_V(2) at distance 1; G < W(y) | 0 ≤ 0; log 2 attained; fails, soft ≤ G·log M < W·log M | holds; W(y) ≤ G needed | none |
| 10.3 | T = (n); T = n·Δ_V(q) at distance 1; one-leg all-ones; S = ∅; A larger than the support | Σ v_ℓ(n)·log ℓ ≤ log abs(n) with equality; defect v_ℓ(n), spreading by W(y + k) = W(y) + W(k); 0 ≤ 0; 0 ≤ h + j; forces j ≥ log q | holds; h cannot be lowered | none |
| 11.1 | (prime) on ((1 1), (0, 0)) and ((ℓ 1), (1, 0)) | −1 from 9.2(c), +1 from the weight | consistent | none |
| 11.2 and Lean `IsBinaryModel` | Δ_ℓ = icr; star at ((ℓ 1), (1, 0)) | icr = 0 and 1, so (prime) fails; log ℓ ≤ E = log ℓ at w = (1, 0) | holds; identical to the seed model of EntropyProfilesAndGaussianModelsPartII 3.1 on the binary alphabet | none |
| 11.3 and Lean `exists_isBinaryModel` | universes | paths, ℚ and the realising module in the lowest universe | holds | none |

## Declarations of Suggested.lean

The file has no `variable` or `include` line; every binder is in the declaration's own signature, so no section hypothesis can be lost. I did not elaborate the file (no Lean command is given for this pass); the comparison below is of the written signatures with the README.

| declarations | section | context | README |
| --- | --- | --- | --- |
| `IsSquareIntegrableFiltration`, `supConv`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`, `IsFiniteMassSystem`, `IsLabelIncreasing`, `colSpan`, `IsTwoSidedFunctional` | supplier definitions | `[CommRing R] [AddCommGroup W] [Module R W]`, or `[CompleteLattice L]` | bodies identical, token for token, to the companion files of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals |
| `Alphabet`, the `NeZero` instance, `Alphabet.Space`, `.Block`, `.zeroExtend`, `.agreeOn`, `.agreeOff`, `.fullEntropy`, `.traceEntropy`, `.IsPartitionFiltration`, `.IsOnCommonChain`, `.pathSum`, `.IsRenamingOn`, `.profileQuantile`, `.profilePairing`, `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral`, `Alphabet.IsGaussianOnChains` | supplier definitions | explicit | identical to the companion file of EntropyProfilesAndGaussianModels |
| `Alphabet.binary`, `.pathTransport`, `.IsFiniteRenaming`, `.IsFinitelySupported`, `.IsNonnegFiltration`, `.ColumnMap`, `.IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `Alphabet.SatisfiesColumnAxioms`, `IsRowAllocationOf`, `allocationEntropy`, `Alphabet.SatisfiesPrimeDefect`, `Alphabet.colRankMap`, `generatedFamily`, `Alphabet.stepSet` | from the suppliers' prose | explicit | agree with EntropyProfilesAndGaussianModels 1.1, 2.1, 4.1, 8.1–8.4, 9.1 and ContinuousRankLatticesAndFiltrations 9.4; identical to the bodies in the companion file of EntropyProfilesAndGaussianModelsPartII |
| `HeightTag`, its `Preorder` instance, `IsTwoSidedRealisation` | Layer 1 | `[CommRing R] [Preorder P] [Preorder Q]` | Conventions; the conclusion of RealisationOfMatrixRankFunctionals 8.3, clause for clause |
| `IsEuclideanGaussianFunctional`, `gaussianTail`, `IsRayStep` | 1.2, Conventions, 1.1 | `[NormedAddCommGroup E] [InnerProductSpace ℝ E]`; `IsRayStep` on `[AddCommGroup E] [Module ℝ E]` | (i)–(iii) and the shift law; tail(σ, b); the step at c = 0, r₀ = 0 |
| `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `.rel_inf_eq_of_isRayStep` | 1.3(a), (b) | every commutative ring, every real inner product space, every realisation | same generality as 1.3 |
| `IsSubadditiveDoubling`, `LeWithin`, `exists_addMonoidHom_of_sandwich` | 3.1, 3.2 | `[AddCommMonoid M] [Fintype L]` | (H1), (H2) and both conclusions as in 3.2 |
| `SatisfiesModelClauses`, `IsBinaryModel`, `exists_isBinaryModel` | 5.2, 11.2, 11.3 | `R` commutative in 5.2, `ℚ` in 11.2; `L ≃o DistOneCoord D` | the four clauses, mass one, L² filtrations for every path; prime defect |

Headline theorems: the Gaussian functionals (1.3), stated; the realisation theorem (8.2), not statable and named in the module docstring with what is missing; the product-formula inequality (10.3), likewise; the sandwich theorem (3.2), stated; the binary model of a certificate (11.1, 11.2), not statable and named; existence of a binary model (11.3), stated. The pinned Tau Ceti has `TauCeti.CoordTensor` with sums, Kronecker products and restriction on a fixed leg type (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`) and neither grouping of legs nor type classes of powers, as the docstring says. No declaration is padding: each definition is used by one of the four theorems.

## Verified sound

- Declarations read: 60 of 60. The 47 restated or prose-derived definitions agree with the siblings' companion files after whitespace normalisation (47 of 47); `IsBinaryModel` has the fields of `Alphabet.IsSeedModel` of EntropyProfilesAndGaussianModelsPartII at the binary alphabet, field for field.
- Targets read: 31 of 31 sections, and the five bullets of the Summary against their sections.
- Locators: 31 locator lines naming 57 files of AAC26; all 57 are present at the cited commit. Statements opened and compared in 24 of them: the definition and laws of 1.2 and the three identities of 1.3 (TF/TagMatrixIccData.lean, TF/GaussianRealReal.lean), charts and the clauses (source), (target) (TF/BelowKillAckMembershipKillData.lean), 2.1 (GM/TendstoGtLog.lean), 3.1 and 3.2 (UL/GrothendieckAddGroupAddSubmonoid.lean, UL/AddSubmonoid.lean, with the same hypotheses as 3.2), (D) and the two enlargements (GM/AevalIff.lean, FE/TagMove.lean, FE/HyperfilterLeAtTopFinSumFinEquiv.lean), reading data (GM/GramRead.lean, GM/Step.lean), 6.4 (GM/InfiniteExistsNotMemFinset.lean, GM/SubSumMatrixCases.lean, GM/SingleIdentityCondition.lean), 7.2 (GM/TendstoGtCard.lean), realisations and (link) (FE/Local.lean, FE/MoveHcolsMatrix.lean, FE/TendstoBound.lean, PT/HFExistsFlat.lean), 9.1 (PV/SInfIntegral.lean), spreading (CH/EquivPermRangeChainData.lean), 10.2 and 10.3 (PV/VleftIdentityLeRfl.lean, with the hypotheses of 10.3 one for one), 11.1–11.3 (UL/ExistsPrimeFunctionalsOfFlatRealization.lean, GM/BinaryGaussianModel.lean, GGE/Diophantine/BinaryGaussianModel.lean).
- Checks tested: 65 of 65 recomputed; none false, none vacuous.
- Sibling citations checked: 47 rows above, covering every needs line that cites another roadmap. The claim that RealisationOfMatrixRankFunctionals leaves Euclidean tag functionals, Gaussian charts and the reading off of filtrations to this roadmap agrees with its Scope section.
- Library names: every Mathlib and Tau Ceti declaration of the needs lines and the supplier contracts exists at the pins in the file named (`Nat.hyperfilter_le_atTop`, `Filter.curry` in `Order/Filter/Defs.lean`, `MeasureTheory.Measure.ext_of_complexMGF_eq`, `Algebra.GrothendieckAddGroup` by `to_additive`, `exists_extension_of_le_sublinear`, `Subadditive.tendsto_lim`, `padicValRat.mul`, `TauCeti.softMaximum` with value log Σ exp(β·x_i)/β, `TauCeti.sup'_le_softMaximum`, `TauCeti.labelEntropy`). Neither library has the sandwich theorem, Euclidean Gaussian functionals or smoothed values; no other roadmap, open or on main, states them.
- Generality beyond the source: the statements over a commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) rest on lattice arguments in the realisation; the eleven files I searched for it (TF/MeasureIdentity.lean, TF/GaussianRealReal.lean, TF/TagMatrixIccData.lean, TF/BelowKillAckMembershipKillData.lean, GM/Step.lean, GM/GramRead.lean, GM/AevalIff2.lean, GM/TendstoGtCard.lean, GM/SubSumMatrixCases.lean, GM/SingleIdentityCondition.lean, GM/InfiniteExistsNotMemFinset.lean) invert no rational scalar and no matrix, and GM/SingleIdentityCondition.lean is written over a general ring.
- Policy: `theorem` throughout, no `set_option`, no `#` command, no sorry'd data, every target with a locator, no process words or pull-request numbers in the README or the docstrings, nothing changed outside the folder.

## Not verifiable

- The steps that the routes mark as outlined and as the source's (in 1.3, 1.4, 3.2, 4.1, 4.3, 4.4, 5.2, 6.3, 6.4, 7.1, 7.3, 9.3, 10.2, 10.3, 11.1): I compared the statements they lead to with the source's theorems, not the proofs line by line; the source files carry machine-made names and no prose.
- The bound of 4.3 for pairs of paths that are not on a common chain is the source's, over ℚ, and is used here over every field K; I found no step in FE/TagKroneckerMap.lean that I could identify as special to ℚ, and did not read its 194 lines in full.
- The base roadmap exists on the board as an accepted design, not yet as a package: its section numbers and statements may still change before it is ported, and the 16 rows marked "design" above would then need to be resolved again.
- Elaboration of `Suggested.lean` was not run in this pass.

## Source issues

- none

Source independence: 20 passages compared with 1 source (15 statements at their locators and 5 docstrings of the Lean file, against Lean code that has no docstring and no comment line in any of the 57 cited files), none shared; largest share AAC26, 31 of 31 locators; contents compared with the folder structure of AAC26: independent (11 layers against 8 folders, no one-to-one run: Layer 1 draws on TF and GM, Layer 6 on GM, PT, TF and CH, Layer 11 on UL, PV, GM and GGE).

Research link: the headline targets are the realisation, product-formula and binary-model steps of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, and supply the first hypothesis of the existence chain for Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README (Summary, Downstream consumers) and on the AAC26 files read. No refereed article states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, each opened in its file. Field: pure mathematics. Personal: the source's authors are Alpöge and Sutherland; neither is the pull request's author. Fit: built on Mathlib's Gaussian laws and Hahn–Banach through five open roadmaps.

## For the human reviewers

- **Licence.** Three statements of `Suggested.lean` agree with AAC26 (Apache-2.0) up to identifiers: the sandwich theorem (UL/AddSubmonoid.lean), the two log-convexity fields (TF/TagMatrixIccData.lean), `gaussianTail` (TF/GaussianRealReal.lean); four short lines coincide. `sources.toml` says no line is reused.
- **Ownership.** Binary models are stated twice with identical Lean bodies: here in 11.2 and in EntropyProfilesAndGaussianModelsPartII 3.1 (open, later in the merge order), which says this roadmap "is planned to use" its definition.
- **Not tested.** The base GaussianModelsFromPlanarPrices is an accepted design on the board, with no package README yet; every citation of it was checked against `packages/GaussianModelsFromPlanarPrices/design/README.md`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9435b88f85ca86c002b015d93884e3c1812aa123", "job": "RT-GaussianModelsFromPlanarPricesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
