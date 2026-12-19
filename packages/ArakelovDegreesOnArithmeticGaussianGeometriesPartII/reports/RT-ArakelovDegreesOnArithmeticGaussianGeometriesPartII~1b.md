<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39189#issuecomment-7860329534 -->
Red team round 1 pass b (claude) of 04c41f3

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (read in its files), which maintainers' decision 1 covers for what it carries: degree defects, filtration heights, the three estimates and the asymptotic place, on the mixed alphabet with constants (3 + 4·√3)·π, 96, 5 and 1761. The headline forms stated here (κ, 24·log 24, factor 3 with 18·24·log 24 + 33, rich alphabets) are the roadmap's own; no refereed source found. No cited author is the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 files of 1 source set beside the README's statements and routes (AAC26 is Lean code with no prose, so no sentence can be shared; none of its identifiers occurs in the README or the Lean file); largest share AAC26, 30 of 30 locator lines; contents compared with AAC26's folders (MDD, FH, BSF, PP, CG, LDP; no table of contents): independent, every layer draws on two to four folders and no layer follows a folder.

**Research link:** Layers 2–8 restate, sharpen and extend the degree-defect calculus, filtration heights, the three height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean proofs (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, where they feed the heights of filtered binary forms; rests on 17 AAC26 files read and the README's Downstream consumers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 8.2 reads an ultralimit of cones as an L² filtration of the ultraproduct lattice, and no cited section states that comparison

   An implementer of 8.2 is stuck at its fourth route step. The statement puts cls y among the L² filtrations of 𝔏, and (i)–(iii) equate limits of pairings, first moments, box sums and distances with the pairing, first moment, convolution and distance of the cone of filtrations of 𝔏. The route obtains cls y as "the ultralimit of the rescaled filtrations lam_J⁻¹·y_J in the ultralimit of cones (ContinuousRankLatticesAndFiltrationsPartII §§6.2, 6.3), read as an L² filtration of 𝔏" (README line 937). The cited sections give a cone structure on the rescaled ultralimit of the spaces of filtrations, with coordinatewise norm, pairing and box sum (§6.3(b)), and ContinuousRankLatticesAndFiltrations §§11.4 and 11.5 give the ultraproduct lattice; neither says that a class of the ultralimit is, or maps isometrically to, a filtration of that lattice. ContinuousRankLatticesAndFiltrationsPartII says so itself: its "Not in this roadmap" list (Scope and ownership) has the item "a comparison of the ultralimit of the cones 𝔉(L_i) with the cone 𝔉 of the ultraproduct lattice of base 11.4, which neither this roadmap nor the base states". So the step is written as if supplied. AAC26 does not go through the ultralimit of cones here: it builds the map on sequences directly (LDP/FinrankAndSaturationBounds/IdealInclusionBound.lean, the map applied to y and z in lines 52–55 of that file).

   The smallest repair is to state the comparison as a target of this roadmap, in a section of its own before 8.2 (it belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 6, which is still an open pull request), and to cite it in the route and the *Needs:* line of 8.2. For instance: for continuous rank lattices L_J of total rank 1 with ultraproduct 𝔏, lam_J → ∞ along 𝒰, and sequences y with y_J finite-step on the grid (1, c·lam_J), the levels (cls y)_a = ⨅_(a′<a) [((y_J)_⌈lam_J·a′⌉)_J] form an L² filtration of 𝔏 on [−c, c], val((cls y)_a ⊓ (cls z)_b) is the 𝒰-limit of the joint ranks at the continuity points, and hence pairings, first moments, distances after dilation and ∗ pass to the limit. Tested on the instances of the layer's Examples: y_J = const_0 gives const_0, and y_J = 1_(S_J) gives levels ⊤ for a ≤ 0 and ⊥ for a > 0 (since ⌈lam_J·a′⌉ ≥ 2 eventually for a′ > 0), again const_0, in agreement with ⟨y_J, y_J⟩/lam_J² = rank(S_J)/lam_J² → 0.

2. **F02** (P2) The route of 3.1(e) applies 1.2(d) to χ = deg, which gives the opposite inequality

   3.1(e) claims that some θ ∈ [0, δ) has D(disc_(δ,θ)(y)) ≤ D(y). Its route (README line 420) reads "1.2(d) with χ = deg". But 1.2(d) gives ∫ χ(disc_(δ,θ)(y)_a) da ≤ ∫ χ(y_a) da, and with χ = deg and D = −∫ deg this is −D(disc_(δ,θ)(y)) ≤ −D(y), that is D(disc_(δ,θ)(y)) ≥ D(y): the reverse of the claim. The statement itself is true: 1.2(d) has no sign condition, so it applies to χ = −deg, which also vanishes at ⊤ and ⊥, and then gives D(disc_(δ,θ)(y)) ≤ D(y). This agrees with the remark after 1.2 that the source states (d) for χ ≥ 0 on the values of y, which is −deg by (D2). Repair: in the route of 3.1(e) write "1.2(d) with χ = −deg". Instance: y = 1_U with deg U < 0 and δ = 2; for θ = 0 the discretisation takes the value y_2 = ⊥ on (0, 2], so D = 0 ≤ −deg U, while θ = 1 gives the value U on (−1, 1] and D = −2·deg U > D(y); the good offset is the one that lowers ∫(−deg), as the corrected route selects.

**Summary.** Possibly out of scope: the sharper constants and wider alphabets of three headline theorems are the roadmap's own; AAC26, unrefereed, carries weaker forms. Two findings (both P2), three small corrections and one format note. Layers 1–7 were recomputed line by line and their statements, routes and Checks hold, apart from one sign in the route of 3.1(e). The route of 8.2 rests on a comparison that its cited suppliers explicitly do not state. `Suggested.lean` states the four statable headlines at the README's generality, restates supplier definitions verbatim, and carries no padding.

## C01 — The Check "A jump" of 4.2 names the module of M where the module of N_P is meant

In the second Check of 4.2 (README line 568), "t̄⁻¹ red_P(0) = W": the preimage under t̄ = 0 lies in the one-coordinate space of N_P, a module over F̄_P, not in W, the module of M over ℚ. The value 1 of the left side is right, since ranks there are taken in N_P and N_P has mass 1. Say "the whole one-coordinate space of N_P, of rank 1".

## C02 — The order on words in 8.1 leaves the order of its quantifiers open

"there are rational m_J × m′_J matrices g_J with … entries at most exp(η·s_J) for 𝒰-almost all J, for every η > 0" (README line 888) can be read with g chosen after η. The source fixes one family g that serves every η (AAC26, LDP/WordMatrices/WordDiag.lean, the definition of the order, lines 36–39 of that file). Transitivity and (s2)–(s4) hold in either reading, but the two give different preorders, and the realisation of 8.2 is built on this one. Say "there is one family (g_J) such that, for every η > 0, the entries of g_J are at most exp(η·s_J) for 𝒰-almost all J".

## C03 — The *Needs:* line of 8.2 does not list 2.1–2.4, which its realisation step uses

The route of 8.2 says that r "carries rank to local rank by EntropyProfilesAndGaussianModelsPartII §6.3(5)". That section gives lr(U(l)) = r_1((1), (l)); the equality with lim_𝒰 rank(S_J) for the word l = (1, S_J, (1)) is a computation in this roadmap. I get it as follows: with E = ⌈exp(s_J)⌉, δ_ℚ(S_J ⊕ W, [1 | 1/E]) = δ(W ⊕ S_J, [1 | E]) − log E after exchanging the blocks; 2.4(a) and the cocycle identity give δ(W ⊕ S_J, [1 | E]) = δ(S_J, (−E, 1)ᵀ); and 2.3(a), (b) (or 2.6 at e = 1 and p = (E, 1)) give δ(S_J, (−E, 1)ᵀ) = rank(S_J)·log E up to 2λ(3). So r_1 = 1 + lim (rank(S_J) − 1) = lim rank(S_J). This uses 2.1, 2.3 and 2.4, which 8.1 lists and 8.2 does not. Add them (or 2.6) to the *Needs:* line of 8.2, or state the identity in 8.1 next to (r8).

## N01 — Four lines of `Suggested.lean` exceed 100 characters

Lines 82, 908, 931 and 988, all inside docstrings.

## Questions for the author

- 8.2 (v) and (vi): the routes are two sentences each. For (vi), in what sense is χ(U) = δ_ℚ(S₀ ∩ t⁻¹U, t) + deg U supermodular up to an error "from 2.4 and 2.5", and with which weights does 6.2(a) apply? I could not reconstruct the hypothesis of 6.2 for this χ from the cited sections, so I neither confirm nor dispute the step; the README declares the route of Layer 8 an outline.
- 8.2, the place: that B, "the closure of the points U(l) above some shifted base word", is geodesically convex is asserted without a section. Which statement gives it?

## The adversarial pass

One row per statement; "=" means both sides were computed and agree.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, λ | m = 0, 1, 2 | λ = 0, log 2, 4·log 2; m·log(1+m) ≤ λ(m) at m = 1: log 2 = log 2 | holds | none |
| Conventions, den | t = (1/2 1/3); (1/2 1/2) | 6 and (3 2); 4 and (2 2) | holds | none |
| Conventions, disc and trunc witnesses | disc_(1,0)(const_(1/2)), disc_(1,1/2)(const_(1/2)), trunc_1(const_5) | ⊤ iff ⌈a⌉ ≤ 1/2 iff a ≤ 0; ⊤ iff a ≤ 1/2; const_1 | holds | none |
| Conventions, grids | 1_S on (1, 1); const_0 within 0; const_(1/2) | y_(−1) = ⊤, ⊥ for a > 1; y_(1/2) = ⊤ ≠ y_1 = ⊥ | holds | none |
| Conventions, κ | numerical integral | ∫_0^∞ h(P(Z ≥ u)) du = 0.90320, κ = 1.80639 | holds | none |
| 1.1 grid lemma | r = 0; chain in [0, 1] (r = q = 1); K² with χ = −val²; q = 0 base; induction step | −2^q(q+1)e ≤ 0; 1.1 = 1.1 (convolution 0.5, 0.4, 0.2, 0); −1/2 > −1 without error, −5/2 ≤ −1 with error 2; c_1 = S_1 ⊔ S′_1, c_2 = S_1 ⊓ S′_1; index sums 2i and 2i + 2 in the join and meet identities, leftover terms c^odd_1 = c_1 and c^even_(2^q) = c_(2^(q+1)), error 2^q·q·e + (2^q − 1)·e | holds | none |
| 1.2(a)–(c) | δ⌈−R/δ⌉ = −rδ; i ≤ −2r and i > 2r; χ ≡ 1 off ⊥ | y_(−rδ) = ⊤; term j = −r is ⊤ ⊓ ⊤, every term ⊥; integral diverges, sum finite | holds | none |
| 1.2(b) | 1_(ℓ₁) ∗ 1_(ℓ₂) | value K² at 1, 0 at 2: const_1 | holds | none |
| 1.2(d) | average over θ of δ·Σ_k χ(y_(θ+kδ)) | equals ∫ χ(y_a) da | holds | none |
| 1.2(e) | 1_ℓ in K² | variance 1/4, ‖y°‖ = 1/2 ≤ 1 | holds | none |
| 1.3(a) | w = const_0; const_1; 1_S (r = 1) | halves const_0, const_0; const_0, const_1; const_0, 1_S; even and odd k in (−2r, 2r] | holds | none |
| 1.3(b), (c) | image of the rank measure under s ↦ δ⌊s/δ⌋ and s ↦ δ⌊(s + δ/2)/δ⌋; two lines | displacement < δ and ≤ δ/2; d(y°, z°)² = 1/2 + 1/2 − 0 = 1, 0 ≤ 0 + 3 | holds | none |
| 1.4(a)–(c) | Ψ = −Λy²/2; Ψ ≡ 0 with Λ = 0 | midpoint identity −Λ(y + z)²/8 on both sides; 2·abs(y) ≤ 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2); t² ≤ 2(a/Λ)t + 16ε/Λ gives t ≤ 2a/Λ + 4(ε/Λ)^(1/2) | holds | none |
| 1.5(a), (b) | coordinate subspaces of ℝ³, m = 2, 3; two lines at angle θ | 2 = 1 + 1; 3 = 1 + 1 + 1; abs(p)² > 2·abs(p)²·sin²(θ/2) for θ < π/2 | holds | none |
| 2.1 definitions and laws | (q); (1/2); column (q, 1)ᵀ; cocycle at s = (1 0); p = diag(2, 1) | log abs(q); −log 2; −deg L_q; log abs(q) + 0 = −deg L_q + (deg L_q + log abs(q)); log 2; degree terms of the cocycle cancel term by term | holds | none |
| 2.2(a)–(c) | g = (q); X = W ⊕ W; X = L_q; t = (1/2), N = 1/2 | log abs(q) ≤ log abs(q) + log 2; 0 ≤ 2·log 2; deg L_q ≤ −log abs(q) + 2·log 2; −log 2 ≤ 0; cost(t) ≤ card κ·log(1 + card ι) ≤ λ | holds | none |
| 2.3(a), (b) | constants; t = (q), s = (1); t = (1/q), s = (q) | κ·log(1+ι) + ι·log 2 + (ι+κ)·log 2 ≤ 2λ(ι+κ); wrong variant fails iff q > 16 | holds | none |
| 2.4(a)–(c) | S′ = 0; lines with t = t′ = (1); maps G and E | K = (S ∩ ker t) ⊕ 0; K_c = (−c, 1)·W, both bounds meet at log abs(q) + 2·log 2; G(K₀) = K, E(K_1) = K_x, cost(G) ≤ λ, cost(E) = (ι+ι′)·log 2 | holds | none |
| 2.5 | S = S′; W ⊕ 0 and (1, ℓ)·W | log 6 + 2·log 2 = log 24 = 3.178 < 4; deg((1, ℓ)·W) + log ℓ − 2·log 24 ≤ 2·log 2 − 2·log 24 < 0 | holds | none |
| 2.6 | e = 0; e = 1, p = (0, 1), (q, 1); 2p; division matrix | both sides 0; 0 = 0; within 2·log 2 ≤ 2λ(3); both sides move by rank S·log 2; entries p₁^i·p₂^(e−1−i), s·m_p = p₂^e·1 | holds | none |
| 2.7(a)–(c) | R = 0; z = 1_U; constants | 0 = 0; (1 + rank U) − 1 = rank U; λ(ι+ι′) + 2λ(2ι+ι′) ≤ 3λ(2ι+ι′); Σ_(k<n) λ(2k+3) ≤ n·λ(2n+1); 6R·λ(4R+1) ≤ 120R²·log(2R) at R = 1: 6·5·log 10 = 69.1 ≤ 83.2 | holds | none |
| 3.1(a)–(d), (f) | const_c; 1_U; trunc_(1/2)(1_U); 0·y | 0; −deg U; −deg(U)/2; 0 | holds | none |
| 3.1(e) | χ = deg and χ = −deg in 1.2(d); 1_U with δ = 2, θ = 0, 1 | D(disc) ≥ D(y) and D(disc) ≤ D(y); D = 0 and −2·deg U | statement holds, route step gives the reverse | R02 |
| 3.2(a)–(d) | S = W; t = 1, t = 0; S ⊆ S′ | ind n; 0 ≤ 0; equality | holds | none |
| 3.3, 3.4 | trivial change; n = shift_c(o); constants; shifts | deg and D; deg_ν(W) = c·log ℓ ≠ 0; 0 = 0; both sides of 3.4(d) vanish | holds | none |
| 4.1 | Λ = W^κ; t = 0; constants | −card κ·log N − 3λ ≤ 0 twice; 2λ(ι+2κ) + (ι+κ)·log 2 ≤ 3λ(ι+2κ) | holds | none |
| 4.2 | t = 0; t = (q), P dividing q | 0 ≤ ldef; 1 ≤ v_P(q) | holds | C01 |
| 5.1 | tent of width η, δ = 1; indicator of [−1/2, 1/2], θ = 1/2 | 1 ≤ η/2 + 1; 2 = 1 + 1; two-point bound (a+δ−m)·f(a) + (m−a)·f(a+δ) ≤ δ·f(m) | holds | none |
| 5.2(a)–(c) | x = zero, θ = 1/2, δ = A = 1; A = 0; bounds on κ | T = const_(−1/2), D = 0; const_0; 2·h(P(Z ≥ 1)) = 0.8749 ≥ log 2 = 0.6931; 2·log 2 + 4·3^(1/2) = 8.3145; (3 + 4·3^(1/2))·π = 31.190; s·(1 − 2·log s) ≤ 2·e^(−1/2) = 1.213 ≤ 2 | holds | none |
| 6.1(a)–(d) | i ≤ −2r, i > 2r; vector spaces with r the identity; nested pairs | 0; dimension formula on both sides of (b); 0 | holds | none |
| 6.2 | constants; χ ≡ 1 off 0; valued-pair inequality | δ·2^q·(q+1) ≤ 4R·(3 + log₂(R/δ)) ≤ 24·R·log(2R/δ), at R = δ: 12 ≤ 16.6; (a) holds and (b) diverges; χ̃ inequality equals the hypothesis after 6.1(b) | holds | none |
| 6.3, 6.4 | R = δ; exact realisation; const_0 | 24·log 24 = 76.273 < 96; sci = 0; b_z − sci ≤ b_z | holds | none |
| 7.1(a)–(c) | I ∩ J = ∅; trivial action; conjugation by s | X_I ∩ X_J = X_∅; 0 ≤ 0; σ(T) ∩ (I ∖ J) = ∅, s ∈ Fix(J) ∩ Fix(I ∩ J), d(g·q, q) ≤ 4·d(q_S, q) | holds | none |
| 7.2 | y = z = const_0; Λ = 0 | −ε₀ ≤ 0; (‖m°‖ + δ)² ≤ ‖m°‖² + 3Rδ | holds | none |
| 7.3 | trivial change; B = 1; B ≥ 2 | −D(z) ≤ 0; I_∅ = ∅; the sets I_(s̄∖{i}) have empty intersection; d(y°, const_γ)² = ‖y°‖² + γ² | holds | none |
| 7.4 | B = 0; a ≤ 1; R = 0; main case | vacuous; B·R ≤ C·B^(3/2)·R·log 2; 0 ≤ 0; 8β^(3/2)·(aϱε/2)^(1/2) = 2·((βaϱ)·(8β²ε))^(1/2); 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴; 3β + (27/2)β²R ≤ 33β²R·log 3; 18·24·log 24 + 33 = 1405.92; 3·B^(3/4) < B iff B > 81 | holds | none |
| 8.1 | base word, φ ≤ 0 and φ > 0; κ empty; (r8); lower bound | 0 and φ, so max(0, φ), the value max(0, φ + x₀) of the supplier's Check at x₀ = 0; 0; φ + (−φ) = 0; card ρ·log e_J(−φ) − (M_J + card ρ)·log 2 | holds | C02 |
| 8.2 | constant sequences; ξ = 1, z = y; y_J = const_0 in (v) | 0 → 0; 0 → 0; a ≤ R′·120R²·log(2R) = o(lam_J²·log u_J) since lam_J² ≤ c₀·log u_J | Checks hold; route not supported at one step | R01, C03 |
| Lean `sum_sub_le_sum_gridConvolution` | r = q = 0; binders against 1.1 | −e ≤ 0 with e ≥ 0 from `hsup` at ⊥; `Finset.Ioc`, `Finset.Icc` ranges as in 1.1 | equals 1.1 | none |
| Lean `filtrationHeight_trunc_disc_le` | τ = 0; left-continuity of trunc and disc | T = const_0, 0 ≤ κ·‖x‖ + δ·log 2; `eq_iInf_lt` holds on cells (θ + (k−1)δ, θ + kδ] | equals 5.2(a), (b) | none |
| Lean `filtrationHeight_supConv_add_le` | y = z = const_0, δ = R | 0 + 0 ≤ 0 + 0 + C′·R·log 2 | equals 6.3 with its finiteness | none |
| Lean `neg_changedFiltrationHeight_le` | B = 0; supp = ∅ | no `c : Nat.Primes → Fin 0`; −D(y) ≤ 0 ≤ right side | equals 7.4 | none |
| Lean `centredNorm`, `firstMoment` | 1_ℓ in K² | m = 1/2; 2·∫_0^(1/2) (1/2 − r) dr = 1/4, norm 1/2 | agree with the README | none |
| Lean `placePairing`, `filtrationLattice` | Hilbert model γ_t = t·v; the ray of the supplier | (abs(tv)² − abs(n − tv)²)/(2t) → ⟨n, v⟩; (t·y°)_a = y_(a/t + m(y)); same f_t as LatticeSystemsWithRealScalingAndPlaces §12.1 | agree with the supplier's sign | none |
| Lean `boxDefect`, `IsOnGrid`, `filtrationTrunc`, `filtrationDisc`, `gaussianStepConstant`, `IsFinitelyStepGenerated`, `filtrationHeight`, `changedFiltrationHeight`, `Alphabet.IsRich`, `Alphabet.HasConstantInvariantFiltrations`, `Alphabet.fixingRenamings` | bodies against 6.1, Conventions, 3.1, 3.3, Layer 7, 7.1 | the same formulas; no section variable in the file, so no binder can be lost | agree | none |
| Lean, 68 restated supplier declarations | each compared with the companion file of its supplier | identical bodies in every case | agree | none |

## Headline theorems and padding

Headlines of the README: the grid lemma 1.1 (as the lattice core), the Gaussian step estimate 5.2, the box-sum inequality 6.3, the invariance estimate 7.4 and the asymptotic place 8.2. The first four are stated in `Suggested.lean`; 8.2 is named in the module docstring as not statable, for want of a carrier for places with a set B and a map Λ, which I confirm: the supplier's companion file has realisations and the least closed upper bound as predicates and states its pairing theorems for B = X only. No declaration is padding: the file has four theorems, eleven definitions of this roadmap that the four need, four written from supplier statements, and 68 supplier definitions restated verbatim. Elaborated types: the file has no `variable` or `include` line, every binder is in each signature, and the recorded elaborated types of the 87 declarations show none lost; I ran no Lean.

## Supplier citations

Suppliers were read at the heads of their open pull requests where they have one (ArithmeticGaussianGeometriesPartII, ContinuousRankLatticesAndFiltrations and its Part II, EntropyProfilesAndGaussianModels and its Part II, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals), on main (CATZeroSpaces), and as board packages at their latest submitted text (ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometries, RealisationOfMatrixRankFunctionalsPartII; the last is a package whose latest text is marked as work in progress, so its two citations rest on a text that may still change).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §2.1 | yes | yes | staircase identity; the substitution u_k = S_(k−1), w_k = S′_(n+1−k) recomputed |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation and discretisation with the formulas used |
| 1.2 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | joint rank measure, m and M |
| 1.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = M(x,x) + M(y,y) − 2M(x,y); second moment |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | the convolution formula; Check 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1 |
| 1.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a)–(d): shifts, additivity of first moments, centring at total rank 1 |
| 1.3 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation and discretisation with the formulas used |
| 1.3 | ContinuousRankLatticesAndFiltrations §4.4 | yes | yes | measures of reparametrised filtrations |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = M(x,x) + M(y,y) − 2M(x,y); second moment |
| 1.3 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a)–(d): shifts, additivity of first moments, centring at total rank 1 |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartII §7.1 | yes | yes | (c): the midpoint (1/2)·(x ∗ y) of finite-step x, y is a CN point |
| 1.5 | CATZeroSpaces §1.1 | yes | yes | CN characterisation of CAT(0); "Hadamard space" is defined in its Conventions |
| 1.5 | CATZeroSpaces §3.3 | yes | yes | nearest-point projections and the Pythagoras inequality |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | yes | yes | d(y, C)² ≤ d(y, A)² + d(y, B)² when C ⊇ proj_A(B) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef, their calculus, 𝒢-invariance; Checks give log ℓ and log abs(q) |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a) product formula and determinant law at every prime; (b) residue laws |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | yes | yes | step family, its closure under ∩, +, images, preimages, and stability under 𝒢 on every coordinate alphabet |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | the action of 𝒢 on L² filtrations on the mixed alphabet |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, powers, column images |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families |
| 2.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 2.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 2.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.1 | yes | yes | restriction and the cocycle identity for ldef_r |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | yes | yes | split maps with left inverses over A; jdef_r, its symmetry and vanishing for nested pairs |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef, their calculus, 𝒢-invariance; Checks give log ℓ and log abs(q) |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 2.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | (c) direct sums, (a) left inverses, (f) determinants |
| 2.4 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law, r(W^ι) = o^ι at mass 1 |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 2.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef, their calculus, 𝒢-invariance; Checks give log ℓ and log abs(q) |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 2.5 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 2.6 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 2.7 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 2.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) M(1_⊤, x) = m(x) and its layer-cake form; ID_deg |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (d): a group of rank-preserving automorphisms acts on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 3.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | the action of 𝒢 on L² filtrations on the mixed alphabet |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 3.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation and discretisation with the formulas used |
| 3.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) M(1_⊤, x) = m(x) and its layer-cake form; ID_deg |
| 3.2 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a): a system over an algebra read over the base ring |
| 3.2 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law, r(W^ι) = o^ι at mass 1 |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | actions preserve rel, ind, purity, scale_t |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.1 | yes | yes | the bracket and h(S, n) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (a) normalisations, (c) direct sums |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §13.3 | yes | yes | (a) sums, (b) maps, (c) split images, with the signs used in 3.2 |
| 3.3 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A21), fsg filtrations, the actions on X_ℓ and on L² filtrations |
| 3.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | the induced action on X by isometries fixing o |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.2 | yes | yes | (a) normalisations, (c) direct sums |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0 |
| 3.4 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A21), fsg filtrations, the actions on X_ℓ and on L² filtrations |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.2 | yes | yes | (a) equivariance of ev_ℓ and b^ℓ; (b) fixed filtrations constant on the mixed alphabet |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §12.3 | yes | yes | (a) b_y(o) = 0 and shift invariance, (b) ‖y°‖-Lipschitz, (c) the mixed Lipschitz bound |
| 4.2 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5) and red(W^ι) = W^ι |
| 4.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a) product formula and determinant law at every prime; (b) residue laws |
| 4.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 5.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 5.2 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A21), fsg filtrations, the actions on X_ℓ and on L² filtrations |
| 5.2 | EntropyProfilesAndGaussianModels §4.1 | yes | yes | filtrations on I |
| 5.2 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | supports |
| 5.2 | EntropyProfilesAndGaussianModels §5.4 | yes | yes | the norm, independent of the support |
| 5.2 | EntropyProfilesAndGaussianModels §8.5 | yes | yes | closure conditions; finitely supported filtrations satisfy them |
| 5.2 | EntropyProfilesAndGaussianModels §10.3 | yes | yes | F(zero) = const_0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) |
| 5.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | (a) on the mixed alphabet |
| 5.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | dilation, truncation and discretisation with the formulas used |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.2 | yes | yes | split maps with left inverses over A; jdef_r, its symmetry and vanishing for nested pairs |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | yes | yes | gdef, jdef, their calculus, 𝒢-invariance; Checks give log ℓ and log abs(q) |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | (D1)–(D8) with the signs used here |
| 6.1 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law, r(W^ι) = o^ι at mass 1 |
| 6.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A21), fsg filtrations, the actions on X_ℓ and on L² filtrations |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | (a) rank–nullity for nested subspaces |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §4.1 | yes | yes | closed systems, C(ι) a sublattice |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a)–(d): shifts, additivity of first moments, centring at total rank 1 |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems; Sub(ι) a sublattice of the submodules |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv) of rel |
| 6.2 | ArithmeticGaussianGeometries §2.1 | yes | yes | (R1)–(R4), r(0) = 0, r(S ∩ S′) = r(S) ∩ r(S′), kernel law, r(W^ι) = o^ι at mass 1 |
| 6.3 | ArakelovDegreesOnArithmeticGaussianGeometries §2.2 | yes | yes | deg 0 = deg W^ι = 0, products, −h(rank U) ≤ deg U ≤ 0 |
| 6.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A3)–(A21), fsg filtrations, the actions on X_ℓ and on L² filtrations |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0 |
| 7.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | coordinate alphabets; every size occurs infinitely often on the mixed alphabet |
| 7.1 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renamings and 𝒢 |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (d) renamings on I fix what is supported off I |
| 7.1 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a) renamings r_σ, (b) extension of a size-preserving injection to a permutation |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.1 | yes | yes | (a) equivariance of projections, (b) decreasing directed families |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §2.3 | yes | yes | (a) fixed sets closed and convex, (b) a fixed point within r of the orbit |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (d): a group of rank-preserving automorphisms acts on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | the action of 𝒢 on L² filtrations on the mixed alphabet |
| 7.2 | ArakelovDegreesOnArithmeticGaussianGeometries (Conventions) | yes | yes | step family, its closure under ∩, +, images, preimages, and stability under 𝒢 on every coordinate alphabet |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.2 | yes | yes | L² points form a Hadamard space |
| 7.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | yes | yes | (b): the L² filtrations are the L² points, with the distance of CRLF §5.1 |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (d): a group of rank-preserving automorphisms acts on 𝔉(Sub(ι)) by isometries fixing const_0, commuting with dilations and ∗ |
| 7.3 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | the action of 𝒢 on L² filtrations on the mixed alphabet |
| 7.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = M(x,x) + M(y,y) − 2M(x,y); second moment |
| 7.4 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | the induced action on X by isometries fixing o |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | yes | yes | the twelve axioms; Check r_φ((1), (x₀)) = max(0, φ + x₀) |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | yes | yes | lines: within 2·log 2 of −log abs(q) for (q, 1); used in Checks only |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | yes | yes | closed-system realisation (C, U) with (1)–(5) |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.4 | yes | yes | ultraproducts of continuous rank lattices (the lattice only; see R01) |
| 8.2 | ContinuousRankLatticesAndFiltrations §11.5 | yes | yes | ultraproducts of finite-mass systems (the lattice only; see R01) |
| 8.2 | ContinuousRankLatticesAndFiltrationsPartII §6.2 | yes | yes | rescaled ultralimits |
| 8.2 | ContinuousRankLatticesAndFiltrationsPartII §6.3 | yes | no (R01) | gives the cone structure of the ultralimit; the reading of its classes as L² filtrations of the ultraproduct lattice is not stated there or anywhere |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §8.2 | yes | yes | the induced action on X by isometries fixing o |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §11.4 | yes | yes | the map Λ |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.2 | yes | yes | places; (a) every closed system with a realisation is a place with B = X |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §12.4 | yes | yes | equivariance of ev and b |
| 8.2 | LatticeSystemsWithRealScalingAndPlaces §13.5 | yes | yes | b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0 |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §4.2 | yes | yes | actions from dense generation |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §5.3 | yes | yes | symmetries of a closed realisation |

Citations outside the *Needs:* lines were checked as well: ArakelovGeometryAndAbelianHeights §1.3 (on main, the Arakelov degree of a hermitian bundle), SlopesOfHermitianVectorBundles §§1.4, 1.5 and 2.4 (an open roadmap; the three sections exist and are named as a comparison only), and the Conventions' pointers to ContinuousRankLatticesAndFiltrations §10.3 and EntropyProfilesAndGaussianModels §1.1.

## Dependency check

    depcheck: 47 roadmaps, 163 edges, 0 problem(s)

No UPWARD or CYCLE line. The roadmap stands at position 510 of the merge order, after its last supplier, ArakelovDegreesOnArithmeticGaussianGeometries (509).

## Verified sound

- Declarations read: 87 of 87 in `Suggested.lean`. The 68 restated supplier declarations were compared mechanically with the companion files of their suppliers and agree in every case; the 19 of this roadmap were read against the README (table above).
- Targets read: all 30 sections (1.1–1.5, 2.1–2.7, 3.1–3.4, 4.1, 4.2, 5.1, 5.2, 6.1–6.4, 7.1–7.4, 8.1, 8.2), the Conventions and the supplier contracts. Routes of Layers 1–7 were recomputed step by step, including every constant (λ-terms, 3λ, 120·R², log 24, 24·log 24, κ and its bounds, 18·C₀ + 33).
- Checks tested: 81 of 81 read; all those of Layers 1–7 and 8.1 recomputed, none false, none vacuous. The three Checks of 8.2 are consistency statements (0 → 0) and test little, which the layer's outline status explains.
- Locators verified: all 34 files of AAC26 that the README cites exist at the recorded commit, and none contains `sorry` or an axiom. Statements were opened in 17 of them and agree with what the README attributes to the source: the definitions of δ, δ_ℚ, D, deg_ν, D_ν, the box defect and the grid condition (MDD/ScalarColumnImage.lean lines 22–23, 29–31, 61–76); the constants 4λ and 160 (MDD/Row.lean lines 21–24, 122, 139); 2λ at N = 1 and 3λ for general N (MDD/FromColsHS.lean lines 46–49, 69–73); 4·card ι (MDD/DegBound2.lean lines 113–114); 24 (MDD/MulLeLog.lean lines 104–105); 96 and (3 + 4·√·)·π (LDP/PrimeWeightedDegrees/HpSumLeSum2.lean lines 25–27, 56–57); the factor 3 for a, R ≥ 1, the factor 5 in general and 18·C₀ + 33 (LDP/PrimeWeightedDegrees/ArithmeticBox2.lean lines 82, 143, 179–197); 1.4 for every set, metric space and map π, and 1.5(a) with the m-set bound for coordinate subgroups (FH/MetricSpaceMemElimFixData.lean lines 17–48, 72–84); the two-set bound (CG/DistLePow.lean lines 37–40); the hypotheses of Layer 8 (LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean lines 20–36); the words, their order and the functional (LDP/WordMatrices/WordDiag.lean lines 24–39, 106–115); the six properties of 8.2 (MDD/ScalarColumnImage.lean lines 166–193).
- Sibling citations checked: 122 citations on the 30 *Needs:* lines, all resolved (table above); one states less than is used (R01).
- Library declarations checked at the pins: `MeasureTheory.exists_le_setAverage`, `Real.le_sqrt_of_sq_le`, `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `tsum_eq_iSup_sum`, `IsModularLattice`, `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (value 3·v²), each in the file the README names; the imports `Mathlib.Order.Sublattice` and `TauCeti.InformationTheory.LabelEntropy` exist.
- Ownership: no roadmap on main or at an open head states filtration heights, degree defects of matrices in this sense, box defects, changes of integral structure, the three estimates or the asymptotic place; the two that name the asymptotic place (LatticeSystemsWithRealScalingAndPlaces, ArithmeticGaussianGeometriesPartII) leave it to this roadmap. ContinuousRankLatticesAndFiltrations §8.2 (exact superadditivity) and ContinuousRankLatticesAndFiltrationsPartII §5.3 (two sets) are cited, not restated. No pinned declaration states a target.
- Additions: the five planned supplier statements are sections 1.1–1.5 of this roadmap, each with the sentence saying where it belongs; no unit is added to another roadmap, and no gap is left in the text.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers, no machine paths, every section has a locator.

## Not verifiable

- 8.1 and 8.2 beyond their Checks: the routes are outlines by the README's own account. I confirmed the boundedness step, (r8), the base-word values and the growth bookkeeping (m_J³ ≤ c·s_J for the row towers follows from lam_J² ≤ c₀·log u_J), and found R01; the laws (r2)–(r7) and the properties (iv)–(vi) were not reconstructed.
- The three supplier statements whose routes are outlined in their own roadmap (LatticeSystemsWithRealScalingAndPlaces §§13.3(a), 13.3(b), 13.5), on which 3.2–3.4 and 6.4 rest: the README says so; their statements were read, not their proofs.
- RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3: read in a package text marked as work in progress.
- Elaboration: no Lean was run in this pass.

## Source issues

- none

Source independence: 17 files of 1 source set beside the README's statements and routes (AAC26 is Lean code with no prose, so no sentence can be shared; none of its identifiers occurs in the README or the Lean file); largest share AAC26, 30 of 30 locator lines; contents compared with AAC26's folders (MDD, FH, BSF, PP, CG, LDP; no table of contents): independent, every layer draws on two to four folders and no layer follows a folder.
Research link: Layers 2–8 restate, sharpen and extend the degree-defect calculus, filtration heights, the three height estimates and the asymptotic place of the Alpöge–Anonymous–Claude Lean proofs (2026, readable edition by Sutherland), project 11 on abc, Roth, the subspace theorem and class groups, where they feed the heights of filtered binary forms; rests on 17 AAC26 files read and the README's Downstream consumers.
Scope: POSSIBLY OUT OF SCOPE — field: mathematics (number theory). Sole source AAC26, an unrefereed GitHub Lean development (read in its files), which maintainers' decision 1 covers for what it carries: degree defects, filtration heights, the three estimates and the asymptotic place, on the mixed alphabet with constants (3 + 4·√3)·π, 96, 5 and 1761. The headline forms stated here (κ, 24·log 24, factor 3 with 18·24·log 24 + 33, rich alphabets) are the roadmap's own; no refereed source found. No cited author is the pull request's author.

## For the human reviewers

- Scope: three headline theorems carry constants and generality the README calls "this roadmap's" (5.2 with κ, 6.3 with 24·log 24, 7.4 with factor 3 on rich alphabets); AAC26 has weaker forms, kept as consequences. Does decision 1 cover them?
- Licence: `IsOnGrid`, the integrand of `boxDefect` and the hypotheses of `neg_changedFiltrationHeight_le` have the expressions of AAC26 MDD/ScalarColumnImage.lean lines 22–23, 29–31 and 86–92 under other names; `sources.toml` says no line is reused and records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04c41f30005553ac60a79ef11708ad4b1d2808c4", "job": "RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
