# DESIGN-GaussianModelsFromPlanarPricesPartII

## What the design covers

The design is in `packages/GaussianModelsFromPlanarPricesPartII/design/README.md`, and the same plan as data is in `design/plan.json`. It has 11 layers, 31 targets, 65 tests and no gaps. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "design of GaussianModelsFromPlanarPricesPartII: 11 layers, 31 targets, 65 tests, 0 gaps". The roadmap is a Part II with `parent` GaussianModelsFromPlanarPrices (the base, merge order 502, design accepted).

The layers come from the two final targets, the realisation theorem (8.2) and the existence of a binary model (11.3), worked backwards. Three statements involve no flat and come first, each in its own generality (G1).

- **Layer 1, Euclidean Gaussian functionals (1.1–1.4).** This layer holds over every commutative ring.
  - 1.1: steps of rays in a realisation.
  - 1.2: the definition, with pull-backs, transposition and the pair value with heights.
  - 1.3: the tail law, the two-ray law and the expectation identity.
  - 1.4: Gaussian charts and transport along them.
- **Layer 2, exponential transforms (2.1).** The logarithmic limit of V(1/L), for every bounded measurable f.
- **Layer 3, the sandwich theorem (3.1–3.2).** 3.1 covers subadditive doubling functionals, their homogeneity q(na) = n·q(a) and the calculus of ≤_(q,c). 3.2 is the theorem, on every commutative monoid.
- **Layer 4, the limit functional (4.1–4.4).** This layer holds over every field.
  - 4.1: the ultralimit existence lemma.
  - 4.2: Euclidean Gaussian functionals as limits of product families. This is a new section; see Decisions.
  - 4.3: limit functionals and their existence.
  - 4.4: (D) = (move), (chain), (add).
- **Layer 5, reading off filtrations (5.1–5.2).** Over every commutative ring: the interval system and the step map Θ (5.1); the model clauses (move), (normal), (add) and (prod), and the first three for Θ (5.2).
- **Layer 6, enlargements and independence (6.1–6.4).**
  - 6.1 and 6.2 define domination, step-label enlargements and product enlargements.
  - 6.3 proves existence for limit functionals of positively homogeneous flats over ℚ.
  - 6.4 proves (prod).
- **Layer 7, the layer cake and the link (7.1–7.3).** 7.1 is the layer-cake identity, 7.2 gives icr as a limit, and 7.3 is the finite-stage link.
- **Layer 8, realisations of flats (8.1–8.2).** 8.1 is the definition and 8.2 the theorem.
- **Layer 9, smoothed values (9.1–9.3).**
  - 9.1: definitions and their API (scalars, bounds, integer restrictions, products).
  - 9.2: finiteness, the bounds and the shift law.
  - 9.3: smoothed values form a leg valuation.
- **Layer 10, the product-formula inequality (10.1–10.3).** 10.1 covers copies and spreading. 10.2 shows that equality products lie below the regularised value (filed T20(b)). 10.3 is the inequality (filed T20(a)).
- **Layer 11, the binary model (11.1–11.3).** Prime functionals; the definition of a binary model and the binary model of a certificate; existence.

### Numbering used by the consumers (filed §§13–22 → sections)

The consumers ArithmeticGaussianGeometriesPartII, RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry cite the filed numbers. The base package keeps its table in its report, not in its README. This report follows that practice, so the README stays timeless.

| Filed | Section |
| --- | --- |
| §13, (a), (b) | 1.1–1.2 (definitions); 1.3 = (a); 1.4 = (b) and the definition of a Gaussian chart |
| §14(a) | 4.1 |
| §14(b) | 4.3 |
| §14(c) | 4.4. Its route uses 4.2, a new section stating the source's FE/TendstoBound.lean |
| §15(a), (b) | 5.1; 5.2 |
| §16, (a), (b) | 6.1, 6.2 (definitions); 6.3 = (a); 6.4 = (b) |
| §17(a), (b), (c), (d) | 7.1; 2.1; 7.2; 7.3 |
| §18 | 8.1 (definition), 8.2 (theorem) |
| §19, (a) | 9.1 (definitions); 9.2 = first three clauses of (a); 9.3 = the leg-valuation clause |
| §20(a), (b) | 10.3; 10.2. Spreading is 10.1 |
| §21 | 3.2. The relation ≤_(ℓ,c) and its calculus are in 3.1 |
| §22, (a), (b), (c) | Layer 11; 11.1; 11.2; 11.3 |

### Statuses

T1 means a complete route. T2 means an outlined route, with the source's steps named and located.

| Section | Status |
| --- | --- |
| 1.1, 1.2 | T1 |
| 1.3 | T2. The source's parts: the moment generating function on [0, ∞), the reflection, the two-ray identification and (c) (TF/MeasureIdentity.lean, TF/GaussianRealReal.lean) |
| 1.4 | T2. The source's part: transport of the moment arguments to a chart (TF/BelowKillAckMembershipKillData.lean) |
| 2.1, 3.1 | T1 |
| 3.2 | T2. The regularisation and homogeneity are complete; the source's part is the separation (UL/AddSubmonoid.lean). Filed: T3 |
| 4.1 | T2. The source's part: the two (block) inequalities with error factors |
| 4.2 | T1 given 4.1, base 8.6(a) and 9.5 |
| 4.3 | T2. The source's parts: the pair bound off common chains, and the comparison of J with I |
| 4.4 | T2. (move) and the hull comparison are complete; the source's parts are the base-leg comparison and (add) |
| 5.1 | T1 given 1.4. Filed: T2 with a T3 part (the filtration property), now complete |
| 5.2 | T2. (normal) and (add) are complete given 1.4; the source's part is (move) |
| 6.3 | T2. The source's parts: tilted families, kill and mass bounds, counting, (mul), change of coordinates |
| 6.4 | T2. The source's parts: the normal-form reduction and the four label lemmas |
| 7.1 | T2. The source's part: from layer cakes to the integral |
| 7.2 | T1 given 7.1 |
| 7.3 | T2. The source's part: the encoded tensor is equivalent to a contraction. Filed: T3 |
| 8.2 | T1 given 4.3–7.3 |
| 9.1, 9.2 | T1 |
| 9.3 | T2. (mono), (sub) and w_S are complete; the source's parts are (pow) for smoothed values, (sum), (eq) and (deg). Filed: T3 |
| 10.1 | T1 |
| 10.2 | T2. The source's part: the approximations and the contradiction. Filed: T3 |
| 10.3 | T2. The source's parts are the T3 parts of the filed G10 |
| 11.1 | T2. The source's parts: steps 1–2 and the hypotheses of 3.2. Filed: T3 |
| 11.2 | T1 given 11.1 and 8.2 |
| 11.3 | T1 given 11.2 and base 6.5 |

## Decisions beyond the triage brief

- **Binary models are stated here; EntropyProfilesAndGaussianModelsPartII is no longer a supplier.**
  - *Why.* The worker's checks refused the earlier design twice with "CYCLE among: EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII". The edge back to this roadmap comes from that roadmap's README at its open head, its Scope bullet on the existence of a binary model (line 1211 of `roadmaps show`), which contains the word "suppliers". That README is unchanged since the earlier attempt, and this job cannot edit it. The gate's own rule for the `depcheck` problem says that a cycle is broken by moving ownership, and that for a cycle through open pull requests the citation this README makes is withdrawn and the item stated here in this roadmap's own words, without asking the other pull request to change. The earlier simulation showed that the cycle also appears as "CYCLE through open pull requests".
  - *What moved.* The only section cited from that roadmap was its 3.1, the definition of seed and binary models. The clauses are now defined in 5.2 as the model clauses (move), (normal), (add) and (prod), and binary models in 11.2, with (prime defect). Their components stay cited from EntropyProfilesAndGaussianModels (8.1 column functionals, 8.4 prime-defect axioms, 9.1 integrated column ranks, 10.1 the Gaussian chain law), ContinuousRankLatticesAndFiltrations (13.3 independent families) and RealisationOfMatrixRankFunctionals (1.3 column spans). So nothing of those roadmaps is restated.
  - *Agreement.* The definition was checked clause by clause against that roadmap's 3.1 at its head and against the source's structure (AAC26, GM/BinaryGaussianModel.lean, lines 54–67 of the extraction: `M`, `mass`, `F`, `move`, `normal`, `add`, `prod`, `Δ`, `primeDefectAxioms`). The data and the five clauses are the same, so the consumers, which come after both roadmaps, identify the two definitions clause by clause. The README says this under Downstream consumers and in Scope ("Placed here, with a second statement elsewhere").
  - *Cost.* That roadmap states seed models for every countable alphabet. On the binary alphabet the definition now has two statements. This is the special case the gate's rule keeps here ("an acyclic merge order comes before citing the more general form"). If that roadmap's Scope bullet is reworded later (drop "nor its suppliers", or list this roadmap as a bullet under its Downstream consumers), a later revision can replace 5.2's clauses and 11.2's definition by a citation of its 3.1.
  - *Statements unchanged.* 5.2, 6.4, 8.1 and 11.2 assert the same mathematics as before. 8.1, 11.2 and 6.4 now cite 5.2 for the clauses. 11.3 and the consumers' table rows (filed §22, (a)–(c) → Layer 11, 11.1–11.3) are unchanged.
- **G3 revised: generality follows the routes.**
  - Base Layers 7–9 hold over every field in the accepted base design. The brief's reason for keeping T14 over ℚ ("base Layers 6–9 are over ℚ") is therefore out of date. Layer 4 (T14) is stated over every field K: its routes use only base Layers 7–9 and RealisationOfMatrixRankFunctionals 7.4, which holds over every ring.
  - Layer 1, Layer 5, 6.1, 6.2, 6.4, 7.1 and 7.2 involve no flat, and their routes use only sections that hold over every commutative ring (RealisationOfMatrixRankFunctionals 4.1–4.2, 8.3; ContinuousRankLatticesAndFiltrations; EntropyProfilesAndGaussianModels 10.1). They are stated over every commutative ring.
  - 6.3, 7.3 and Layers 8–11 stay over ℚ. The routes of 6.3 and 7.3 count copies of tensors, and certificates read ℓ-adic divisibility.
- **4.2, a new section.** The comparison in T14(c) ends at "the families P_j of base 9.5, whose limits form a Euclidean Gaussian functional by (a), base 8.6 and 9.5". The source states this as FE/TendstoBound.lean (`tendstoBound_8`, AAC26 line 18 of that extraction).
  - The design gives it its own section, 4.2. Its route is complete: positions and constants of P_j(ξ) are affine in ξ, so base 8.6(a) gives log-convexity at every stage; base 9.5 gives the pair value; 4.1 gives the rest.
  - The 1×1 contraction with m = (1) is the pair contraction, because the blank letters of the assemblies lie outside the support.
- **G6 located; the hull comparison is complete.**
  - *Hull comparison* (family at stage j of a chain label vs the product family with legs at y·ξ_r·w_j). This is exact at every stage, by two steps:
    - copying a component letter into its segment costs nothing (base 8.5(b), W unchanged), and grouping legs at one position does not change values (base 7.4(a));
    - the reverse passage is a local restriction at each leg by the map from a tuple of components to one component (base 8.1).

    The source's statement is FE/HyperfilterLeAtTopFinSumFinEquiv.lean, `TagMatrixCondition_4.differentialEqAevalAeval`, lines 23–40 of that extraction, which uses the relation between `cMFieldProperties_2 I j (x·y)` and `hend (n j) j (y • ξ)` at line 37.
  - *Base-leg comparison* (base leg at 0 vs at (−w_j^(1/2), 0)). This stays the source's, in the same file.
  - *Tilted families.* Their copy count ⌊exp(Ξ²‖x‖²/2 − Ξb)/Ξ⌋ is `ackBound`, line 55. Their kill and mass bounds are `atTopLeLog` (line 136) and `elimDistinctLeZMod` (line 123), in PT/FlatEvaluationAsymptotics.lean. Their products of copies are in PT/CardLeN.lean (`cardLeN`, line 65; `tendstoGtProductSubmodules`, line 88). Both files were fetched through the sources service at 91ea0fd and are now named in the locator of 6.3.
- **5.1 complete.** The filed T3 part, "the filtration property of b ↦ read(St(…, b))", follows from 1.4(b): the ranks are tail(‖x‖, ·), which is continuous for ‖x‖ > 0, and ‖x‖ = 0 only for zero (EntropyProfilesAndGaussianModels 5.5). Strictness then gives left-continuity, and Gaussian tails give the integrability conditions.
- **5.2 (add) and (normal) complete.**
  - For (add), the pairings ⟨Θx, Θx′⟩ = 0, ⟨Θ(x + x′), Θx⟩ = α and ⟨Θ(x + x′), Θx′⟩ = β, with ‖Θ(x + x′)‖² = α + β, come from 1.4(c) and EntropyProfilesAndGaussianModels 10.2. They satisfy the criterion ContinuousRankLatticesAndFiltrationsPartII 4.2(f) at w = Θ(x + x′): ‖w‖² = α + β = ‖Θx ∗ Θx′‖², and ⟨w, Θx⟩ + ⟨w, Θx′⟩ = α + β.
  - (normal) is 1.4(c) read through RealisationOfMatrixRankFunctionals 4.2.
- **G7 kept.** The finite-test functionals are internal to the route of 11.1, and the README says so in Scope. The base's bullet "stated by neither part" stays correct, so no cross-roadmap change follows.
- **G8, partly.**
  - The homogeneity q(na) = n·q(a) (3.1(a)) is complete, by the 2^k bracket.
  - Step 1 of 3.2 is complete. It is the regularisation q̃_ℓ over X ⊆ B, as in the source's `sumBound_47`, lines 99–124 of UL/AddSubmonoid.lean. The lower bound is r, from q_ℓ(a + x) ≥ q_ℓ(d + x) = r + t/Σw.
  - The separation (Hahn–Banach on the span of L → GrothendieckAddGroup M, against the cone of the comparison relations) is outlined as the source's `sumBound_114`. A complete write-up needs the compatibility of the lower bounds with the sublinear majorant. The design did not reconstruct it, because the infinite-dimensional Farkas step is where the hypothesis (H2) is used.
- **G9.** The filed comparisons with ArithmeticTensorPrices 12.1 and ArithmeticTensorPricesPartII 2.2 assert nothing, so the README does not cite them. In their place it carries a Check, in 10.3, that the inequality on integers is the product formula. That Check ties the convention to the arithmetic content without a dependency.
- **An unused hypothesis dropped from the filed T19(a).** δ(y) ≤ G is needed only for the leg-valuation clause, to get w_S ≤ w. So 9.2 (finiteness, bounds, shift law) assumes only the hypothesis on equality products, and 9.3 assumes both. The lower bound smoothed_ℓ(T) ≥ −ν_ℓ(T) is new in 9.2(a) (route: an integer restriction to the entry of least valuation).
- **The route of 4.3 no longer cites 4.4.**
  - Step 1 of 4.3 needs bounded pair contractions. For labels on a common chain, the design gets this from the hull comparison and the exact value base 9.4, which use only base 7.4(a), 8.1, 8.5(b) and 9.4.
  - For pairs that are not on a common chain, the bound is the source's. A crude bound fails there: base 3.2's bound grows like w_j·2^j·2^(card I), that is like 2^(j/2), because the alphabets of the legs are huge.

## Adversarial pass

Each row gives the statement, the instances tried, the values computed on each side, and the result.

| Statement | Instances | Values | Result |
| --- | --- | --- | --- |
| Conventions: pair normalisation | ‖ξ − ζ‖ = 1 | exp(1/2) ≈ 1.6487. The MGF of N(0, σ²) at 1 is e^(σ²/2), giving variance ‖ξ‖²; with exp(‖ξ−ζ‖²) the variance is 2‖ξ‖² | Pinned as a witness in the Conventions and a Check in 1.2 |
| Conventions: exponent units | T = (ℓ) | smoothed_ℓ = −1, not −log ℓ; the (prime) axiom raises the shift by 1 | Consistent (Check in 11.1) |
| 1.1 step, bounds | C, D points, N = ∫∫ rank·e^(x−y) | members rel e^(c−y·b); b > 0: inf 0 ⇒ St = K by strictness; b ≤ 0: St = Y_0, rel e^c | Holds; Check added |
| 1.1 existence | infinite-mass M | rel(Y_0, K) = N value < ∞; interval = sub-quotient of finite mass ⇒ complete | Holds; the route avoids completeness of Sub(1) of an infinite-mass system |
| 1.2 pair with heights | (0,0),(0,1) and (0,1),(0,0) | e ≈ 2.718; e^(−1) ≈ 0.368 | Holds |
| 1.2 transpose | N′(b,a,m) = N(−a,−b,mᵀ) | pair: N′(((ζ,0)),((ξ,0)),(1)) = N(((ξ,0)),((ζ,0)),(1)) = exp(‖ζ−ξ‖²/2); log-convex column of N′ = row of N with heights negated (affine) | Holds (source: TF/TagMatrixIccData.lean, `matrixGeneralLinearGroup`) |
| 1.2 E = 0 | zero space | (iii) reads N(((0,0)),((0,0)),(1)) = 1 | Holds |
| 1.3(a) | ξ = 0 | St = A for b ≤ 0 (rel 1), B for b > 0 (rel 0) = tail(0, b) | Holds; Check |
| 1.3(a) vs 1.1(c) | ‖ξ‖ = 1, b = 1 | tail ≈ 0.1587 ≤ e^(−1/2) ≈ 0.6065 | Consistent; Check |
| 1.3(b) | orthonormal; η = −ξ; η = ξ | 1/4; P(Z ≥ 0, −Z ≥ 0) = 0; 1/2 | Holds; Check |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | exp(max(β,β′)) = rel(U(0,max), B); 0.5 + 1.6487·0.8413 ≈ 1.887 ≥ e^(1/2) | Holds; Check |
| 1.3 route step 3 | inclusions | St_b ⊆ U(yξ, −yb) + B ⊆ U(yξ, h) + B iff h ≥ −y·b | Wording fixed: U(yξ, h) + B is not inside [B, A], since its rel e^(h + y²‖ξ‖²/2) can exceed 1. The earlier draft's "join of steps" was false and was removed |
| 1.4(a) | y = 0 | e^(c−d) | Holds; Check |
| 1.4 chart of one ray | Γ_11 = ‖ξ‖² | (b) at c = 0 is 1.3(a) | Holds |
| 2.1 | f = m·[β < c], c = ±1 | V = m·e^(ac); m·L·(c/L) = m·c; ∫ (m[β<c] − m[β<0]) = m·c for c of either sign | Holds; Check |
| 2.1 hypothesis | f = (m/2)[β < 0] | m − f = m/2 not integrable on (−∞,0); expression −m·L·log 2 → −∞ | Hypothesis needed; negative control |
| 2.1 V > 0 | f = 0 a.e. | m − f = m not integrable ⇒ excluded | Holds |
| 3.1(a) | q = min(n, 1) on ℕ | subadditive, q(2) = 1 ≠ 2 | Doubling needed; negative control |
| 3.1 | q = max on ℕ² | q(1,0) + q(0,1) = 2 > 1 = q(1,1); (1,1) ≤_(q,1) 0, minimal c = 1 | Holds |
| 3.2 | ℕ, linear q | 1 ≤_(q(1)) 0 and 0 ≤_(−q(1)) 1 force Δ = q | Holds; Check |
| 3.2 | ℕ², max, B = {((a₁,a₂),(a₁+a₂)/2)} | (H1): (a₁+a₂)/2 ≤ max ✓; (H2) with d = 0, r = 0 ✓; B forces Δ(e_i) ≥ 1/2; (1,1) ≤_1 0 forces Δ(1,1) ≤ 1; so Δ = (a₁+a₂)/2. First conclusion: u = (n,0), (0,n) give a_i − b_i ≤ c | Holds; unique solution; Check |
| 3.2 (H1) | ℕ, q(n) = n, B generated by (1, 2) | (H2) ✓ via (0,0); (H1) fails at (1,2); forced Δ = q gives 2 ≤ 1 | Hypothesis needed; negative control |
| 3.2 route step 1 | lower bound on q̃ | q(a + x) ≥ q(d + x) = r + t/Σw ⇒ q̃(a) ≥ r | The earlier draft wrote −r; fixed |
| 4.1 | trivial families, one point, s = 1 | Φ = h − h′, so N((h′),(h),(1)) = e^(h − h′); pair e_1 = 1 | Holds; Check |
| 4.1 boundedness | constants → ∞ | e_1 unbounded, no limit | Hypothesis needed |
| 4.2 | ξ = ζ; q = 1, ξ − ζ = 1, n = 2^(2^j) | 1; base 9.5 values 1.6149, 1.6397, 1.6481, 1.6487 → e^(1/2) | Holds |
| 4.3 | zero labels | trivial family over the samples, cost 0, pair value 0 ⇒ r = 1; heights e^(c−d) | Holds; Check |
| 4.4 (chain) | x = F(π_({0})), ‖x‖² = log 2 | r(((zero,0)),((x,0)),(1)) = 2^(1/2) ≈ 1.414 | Holds; Check |
| 4.4 hull comparison | x₀ = x₁ = x at stage j | base 9.4: W_r = a_r + 1 for a rectangle; Σ(W_r − 1)·log n_r = w_j·Σ ξ_r·log n_r = 2·c_j(x); total Φ = 0, e_1 = 1 = exp(0) | Exact; Check |
| 4.4 hull, general pair | ξ_r, ξ′_r ≥ 0 | Φ = Σ_r ((1 + Δ_r²·w_j²)^(1/2) − 1)/2·log n_r → Σ_r Δ_r²·e_r/2 = d_I²/2, with w_j²·2^j = 2 | Consistent with the Gaussian pair value via the Gram formula |
| 4.4 (add) | x′ = zero | β = 0, x + zero = x | Holds |
| 5.1 | x = F(π_({0})) | rank 1/2 at level 0; rank P(Z ≥ 1) ≈ 0.1587 at level (log 2)^(1/2) ≈ 0.833 | Holds; Check |
| 5.1 | x = zero | St = A (b ≤ 0), B (b > 0) ⇒ Θ(zero) = const_0 | Holds |
| 5.2 (normal) | nonnegative on a common chain | ⟨x, x′⟩_I = Σ ξ_i·ξ′_i·e_i ≥ 0 ⇒ quadrant rank ≥ 1/4 (r ≥ 0 WLOG) | Holds; Check |
| 5.2 (add) | x′ = zero | Θx ∗ const_0 = shift_0 Θx = Θx (ContinuousRankLatticesAndFiltrations 7.2(a)) | Holds |
| 5.2 model clauses, a plausible wrong model | Θ = const_0 on every path; x = F(π_({0})), ‖x‖² = log 2 | (move): both sides the rank of a column span of whole spaces and zeros, the same for every label; (add): const_0 ∗ const_0 = const_0; (normal): asks rank (Θx)_0 = tail(‖x‖, 0) = 1/2, const_0 gives 1 | (normal) excludes it; non-example Check added |
| 5.2 model clauses vs the source | AAC26 GM/BinaryGaussianModel.lean, lines 58–65 | `move` over integer matrices and renamings; `normal` = `HasGaussianChainLaw` on nonnegative filtrations; `add` with `IsFiltrationOn I`, `I'`, `Disjoint`; `prod` = `IndependentRanksMultiply` (ranks of rectangle products multiply on generated families) = ContinuousRankLatticesAndFiltrations 13.3 | Same clauses |
| 5.2 (prod) vs 6.4 | one coordinate, a = b = 0 | 13.3(b): rank(S ∩ T) = 1/2·1/2 = 1/4 | Consistent with the Check of 6.4 |
| 6.1 | I = ∅, ι = ∅ | the column layer cake gives card ρ = card ρ via (agree), the block law and the value 1 | Holds; Check |
| 6.1 (source) at b ≤ 0 | y = 0 | value ∈ [tail(‖x‖, b), 1] ⊆ [1/2, 1] | Consistent |
| 6.2 | I′ = ∅; 1 × 1 | x + zero = x recovers 𝔄; (mul) gives 1·1 at zero labels | Holds |
| 6.3 | count | ⌊e^8/4⌋ = ⌊745.24⌋ = 745 | Matches `ackBound` |
| 6.3 | degenerate enlargement with r″ = r⊗r | r⊗r is not known to be a two-sided functional on all tags | Check dropped |
| 6.4 | one coordinate | rank(S ∩ T) = 1/2·1/2 = 1/4; mass forced 0 or 1, N has mass 1 | Holds |
| 7.1 | Id(zero,(β)); ρ empty | ∫ a·e^(aβ′)·[β′ ≤ β] = e^(aβ) = r(((zero,0)),((zero,aβ)),(1)); 0 = 0 | Holds; Check |
| 7.2 | Id(zero,(β)) | icr = β; card ρ·L·(β/L − 0) = β | Holds; Check |
| 7.2 | T(x, x, 0) | f = tail(‖x‖, ·); ∫ (tail − [β<0]) = E(‖x‖Z) = 0 = ϑ + G(0, ϑ) at ϑ = 0 | Holds; consistent with EntropyProfilesAndGaussianModels 10.3 |
| 7.2 hypotheses of 2.1 | column filtration | f decreasing ⇒ measurable; 0 ≤ f ≤ card ρ; card ρ − f integrable on (−∞,0) by ContinuousRankLatticesAndFiltrations 3.1(6) on (−∞,−1) and boundedness on [−1,0] | Holds |
| 7.3 | Id(zero,(β)), I = ∅ | one sample; single-entry tensor, val 0, weight β ⇒ Ψ = β; L·log e^(β/L) = β | Exact; Check |
| 7.3 | I = {0}, j = 1 | 2 samples | Holds |
| 8.1 filter | curry vs product | `Filter.curry_le_prod`: the curried filter is finer, so a product-filter limit is stronger | The draft said "coarser"; fixed |
| 8.1 | ρ empty | both sides 0 | Holds |
| 8.2 | mass | r(((zero,0)),((zero,0)),(1)) = 1 | Holds |
| 9.1(b) | T = (n) | −v_ℓ(n) ≤ soft ≤ 0 − v_ℓ(n) ⇒ soft = −v_ℓ(n) | Holds; Check |
| 9.1 | T = (2), ℓ = 2, 2 = 1 + 1 | G·log 2 > −1 | Holds |
| 9.1(a) | c = ℓ | each m_j shifts by 1 | Holds |
| 9.2 | n = 12, ℓ = 2; 24 | −2; −3 | Holds; Check |
| 9.2(b) | T = (1/ℓ) | smoothed = 1 > 0 = val | Integrality needed; negative control |
| 9.2 lower bound | T(x)·Z an integer restriction of T ⊗ Z | reg(T ⊗ Z) ≥ reg(Z) − ν ≥ val(Z) − ν | Holds |
| 9.3 | two points at distance 1, a flat | δ = W = 1 ⇒ G ≥ 1 for w_S ≤ w | Hypothesis needed |
| 9.3 (eq) | one point, T = (n), Δ = all-ones | both sides −v_ℓ(n) | Holds |
| 10.1 | one-leg all-ones tensor with q letters | copy = equality tensor, value W(k)·log q; spreads at rate ≤ log q | Holds; ties to rate log card A − j |
| 10.1 | T vs its copy | T is a restriction of the copy (sum out the other copies) plus translation (base 4.2) | Rate 0 always |
| 10.2 | y constant; Δ_V(2) at distance 1 | 0 ≤ reg (ν = 0); F = log 2, attained by the one-term decomposition | Consistent |
| 10.3 | T = (n), one leg, one letter | F = 0, smoothed = −v_ℓ(n), rate −j holds, least h = log abs(n); Σ_(ℓ∈S) v_ℓ(n)·log ℓ ≤ log abs(n) + j, with equality for S ⊇ primes of n and j = 0 | Product formula; h sharp; Check |
| 10.3 | S = ∅ | 0 ≤ h + j, since h ≥ 0 for an integral nonzero T | Holds |
| 11.1 (prime) | one-column system × ℓ, shift + 1 | smoothed −1, weight +1 (base 7.2(c)) | Consistent with EntropyProfilesAndGaussianModels 8.4 |
| 11.2 | paths that are not nonnegative | Θ = const_0 there; the clauses constrain only nonnegative filtrations, as the source's structure does | Holds |
| 11.2 definition, a plausible wrong Δ | Δ_ℓ = icr_Θ; s = ((1 1), (zero, zero), (0, 0)); s′ = ((ℓ 1), (zero, zero), (1, 0)) | (le): equality. s: column rank 1 for β ≤ 0, 0 after; icr = ∫(rank − [β<0]) = 0. s′: over ℚ, ℓ·U + U′ = U + U′, column rank 1 for β ≤ 1, 0 after; icr = 1. (prime) asks 0 = 1. Both systems are admissible: zero is a nonnegative filtration and (1) is a column | (prime) excludes it; non-example Check added |
| 11.2 definition, Δ = 0 | Id(zero, (1)) | (diag) of CA (EntropyProfilesAndGaussianModels 8.3) asks Δ_ℓ(Id(zero, (1))) = 1; 0 ≠ 1 | Excluded by CA, which PD contains |
| 11.2 definition vs EntropyProfilesAndGaussianModelsPartII 3.1 | its seed model on the binary alphabet | M mass-one over ℚ; F from paths to L² filtrations; Δ indexed by ℕ, constrained at primes; (move), (normal), (add), (prod), (prime defect) as there | Same data and clauses |
| 11.2 Θ(zero) in any binary model | x = x′ = zero in (normal) | p = q = r = 0, rank((Θ zero)_a) = [a ≤ 0]; strictness makes the steps W or 0, so Θ(zero) = const_0 | Consistent with the icr values of the row "a plausible wrong Δ" |
| 11.3 | — | base 6.5 + 11.2 | Composition |

Context and generality:
- **Generality.** Each layer's ring or field is stated once in its preamble, and the README and the plan agree on it. Layer 4 is over a field K. 6.3 and 7.3 restate "over ℚ" in their hypotheses.
- **Vacuity.** Every theorem mentions the objects it defines: steps, charts, limit functionals, Θ, enlargements, smoothed values, spreading.
- **Duplication by object.**
  - Mathlib has Hahn–Banach (`exists_extension_of_le_sublinear`, `Analysis/Convex/Cone/Extension.lean` line 158) and the Grothendieck group (`Algebra.GrothendieckAddGroup`, the additive version of `GroupTheory/MonoidLocalization/GrothendieckGroup.lean` line 36). It has no sandwich theorem for subadditive doubling functionals.
  - Tau Ceti's uses of GrothendieckAddGroup are about K₀ (`Algebra/Category/ModuleCat/FiniteProjective/KZero`).
  - No Gaussian tag functional exists in Mathlib or Tau Ceti.

## Notions moved down from later roadmaps

None from a later roadmap. One ownership move from an earlier one: the binary-model clauses on the binary alphabet (5.2, 11.2), stated by EntropyProfilesAndGaussianModelsPartII 3.1 for every countable alphabet, are stated here to break the dependency cycle (Decisions, first item).

## Proposed Part IIs

None.

## Gaps

None. Every prerequisite is one of: a section of the base or of a supplier earlier in the merge order, a Mathlib declaration checked at the pin, or an earlier section of this roadmap.

## Suppliers and the merge order

The suppliers are GaussianModelsFromPlanarPrices (502), RealisationOfMatrixRankFunctionals (8), ContinuousRankLatticesAndFiltrations (6), ContinuousRankLatticesAndFiltrationsPartII (500) and EntropyProfilesAndGaussianModels (501).

- All are earlier in the merge order. The last of them is GaussianModelsFromPlanarPrices, and the gate places this roadmap right after it.
- EntropyProfilesAndGaussianModelsPartII (503) is no longer a supplier. The README names it only in the opening overview, under Downstream consumers, in Scope and in no `*Needs:*` line, Dependencies sentence, supplier contract or line with the words of a supplier statement. `depgraph.supplier_edges` on the README gives no edge to it.
- The base is in the merge order but has no open roadmap pull request. Its design is accepted on the board; its package is unsubmitted work on its own branch, with the same section numbers. The design cites the base by the numbers of that README.
- `roadmaps overlaps` on each supplier at its head reports no other pull request that changes it, and no dropped id. The supplier READMEs at their heads (RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations and its Part II, EntropyProfilesAndGaussianModels) and the base package README on its branch are byte-identical to the copies the design was written from.
- No citation depends on an open revision.

## Ownership against open work

- **Searches.** `roadmaps grep` on main and at the heads of the open roadmap pull requests found:
  - one hit for "Gaussian chart", in RealisationOfMatrixRankFunctionals' scope, which leaves the topic to this roadmap;
  - no hit for "Euclidean Gaussian functional", "exponential transform", "subadditive … doubling" or "step-label/product enlargement";
  - hits for "limit functional" and "sandwich theorem" only in unrelated senses (FreeProbability, NoncommutativeIntegration; squeeze lemmas);
  - for "binary model" in this sense, only EntropyProfilesAndGaussianModels and its Part II, which place its existence here. The other hits (ArithmeticStatisticsPartVI, BanachValuedMartingales, MarkovBranchingTrees, McKaySkewGroup, NeronModelsAndSemistableAbelianVarietiesPartII, ExactPenalties) use the words in other senses.
- **Board packages.** The board package index lists no package under review.
- **Declarations.** No declaration name of the plan is a name in a roadmap that can be read.

## Sources

- **AAC26 only.**
  - All files the README names were read through the sources service at 91ea0fd: the 53 of the target, and in addition PT/FlatEvaluationAsymptotics.lean, PT/CardLeN.lean and FE/FlatEvaluationComparison.lean.
  - Five further files were fetched to locate G6 and are not cited: PT/FamBox.lean, PT/CardBound.lean, PT/ElimBlankElim.lean, PT/Bound.lean and PT/CardLeSubmodule.lean. Each was fetched into its own scratch manifest; the package manifest keeps the one key AAC26.
- **Manifest.** `sources.toml` updates the locator to folder level, the version note and `cited_for` (the 31 sections). `manifest_text_problems` returns [].
- **Requests.** No text was missing, and nothing was requested; there is no `needs-references.toml`.
- **Statements checked in the source.**
  - TF/TagMatrixIccData.lean, lines 19–29: the three conditions.
  - TF/GaussianRealReal.lean, lines 29–49: the three identities, with `expMax` and the tail at lines 21–23.
  - FE/Local.lean, lines 24–67: the encoding, the weights, the curried filter at line 48, and the realisation structure.
  - GM/AevalIff.lean, lines 23–61: (D), step-label and product enlargements, and the reading data.
  - UL/AddSubmonoid.lean, lines 99–103: the sandwich theorem as filed.
  - PV/SInfIntegral.lean, lines 16–36: soft, reg, equality products, smoothed, and the hypothesis.
  - GM/TendstoGtLog.lean, lines 105–109: T17(b) with the hypotheses as filed.
  - UL/ExistsPrimeFunctionalsOfFlatRealization.lean, lines 20–36: T22(a), (b).
  - GGE/Diophantine/BinaryGaussianModel.lean, lines 12–14: existence through the source's certificate.

## Dependency check

The brief's gate command, run on `design/README.md`:

    candidate: GaussianModelsFromPlanarPricesPartII is not in the merge order yet; checked as if placed after GaussianModelsFromPlanarPrices (the intake inserts it when its design is accepted)
    depcheck: 42 roadmaps, 141 edges, 0 problem(s)

No UPWARD and no CYCLE line.

- **The whole check, with the open pull requests.** `depcheck_lines` was run with the gate's inputs: 41 board snapshots, the 3424 README copies on main and at the heads of the open roadmap pull requests, the merge order and the roadmaps on main. It reports only "NOT IN ORDER: GaussianModelsFromPlanarPricesPartII (insert it after its last supplier)", which is expected at the design stage (it is not in the merge order until its design is accepted). There is no "CYCLE through open pull requests" line.
- **Edges of this README.** `depgraph.supplier_edges` gives edges to ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, EntropyProfilesAndGaussianModels, GaussianModelsFromPlanarPrices and RealisationOfMatrixRankFunctionals, and none to EntropyProfilesAndGaussianModelsPartII.
- **How the cycle went.** The earlier design cited EntropyProfilesAndGaussianModelsPartII 3.1, and the gate reported "CYCLE: GaussianModelsFromPlanarPricesPartII consumes EntropyProfilesAndGaussianModelsPartII (#503) and is consumed by EntropyProfilesAndGaussianModelsPartII (#503)". The edge back to this roadmap is built from that roadmap's README at its open head:
  - It comes from its Scope bullet "the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII; …" (line 1211 of `roadmaps show`).
  - The check reads every line with the word "suppliers" as a supplier statement.
  - That README was byte-identical in this run to the copy tested in the earlier attempt.
- **How it was broken.** Mathematically, that roadmap uses nothing of this one, so the edge back is not a real dependency. But the worker refuses a submission with the cycle. The gate's rule for `depcheck` is to break a cycle by moving ownership, or, through open pull requests, to withdraw this README's citation and state the item here. This design does that (Decisions, first item).
  - Two one-line rewordings of that roadmap's README would also clear the edge, as the earlier simulation showed: drop "nor its suppliers" from the bullet, or make its Downstream-consumers paragraph on this roadmap a bullet. Either would allow a later revision to cite its 3.1 again. No request to that pull request is made from here.

`roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name missing. Mathlib names were checked by hand at the pin, since the tool reports no pinned Lake packages: each declaration in "From Mathlib" was found in the named file, for example `Filter.curry_le_prod` (Order/Filter/Curry.lean line 72), `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean line 108), `MeasureTheory.Measure.ext_of_complexMGF_eq` (Probability/Moments/ComplexMGF.lean line 320), `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean line 492) and `Subadditive.lim` (Analysis/Subadditive.lean line 109).

## Suspicious text

None found in the inputs read.
