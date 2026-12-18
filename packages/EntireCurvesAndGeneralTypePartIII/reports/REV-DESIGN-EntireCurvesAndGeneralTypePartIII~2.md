<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38666#issuecomment-7846703602 -->
Review (claude) of 1ccf065

Verdict: needs_changes

**Source independence:** 43 locators and 6 further passages (Conventions; the routes of (9), (21), (25) and (26); the Checks of 12.1) compared with 2 sources, none shared (the cited AAC26 files are Lean code without prose and none of their identifiers is used as a name; the sentences at the DemaillyCADG locators share at most two consecutive words with the text); largest share AAC26, 41 of 43 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 before steps 4–29, Layer 13 orders steps 4, 6, 5, and no layer corresponds to a folder (steps 4–22 stand in one file); the order of Layers 12 → 13 → 14 → 15 → 16 is forced by the dependency lines (13.1(b) needs 12.2(d); (10) and (16) need 13.1(d); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25)).

**Research link:** Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15) and (16) are forms of Hörmander's L² estimate, taken from SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Step 3 of the route of (21) rescales by z = y_i + x/(σ√m) and asserts that m·w_s then has Levi form between σ²·l and σ²·Λ; with that rescaling the bounds are l/σ² and Λ/σ², and the scale and the count written with it contradict the normalisation of step 4

   An implementer who follows the outline of 15.4 as written sets up the peak functions at the wrong scale and cannot reach the normalisation k(0) ≥ −κ that step 4 claims. Step 3 (line 548) takes "a scale s comparable to R·(σ²m)^(−1/2)", rescales "by z = y_i + x/(σ√m)", and says that "the weight m·w_s has Levi form between σ²·l and σ²·Λ"; step 5 counts "about c_0·(σ²m)^n/R^(2n)" centres. By the chain rule the Levi form in x of x ↦ m·w_s(y_i + a·x) is m·a²·Lev(w_s), so for a = 1/(σ√m) the bounds of step 2 become l/σ² and Λ/σ². Take n = 1 and w = |z|² (so w_s = |z|² + s²·m_2, l = Λ = 1): the rescaled weight has Levi form 1/σ², which for σ = 1/2 is 4 and not 1/4. And with s comparable to R/(σ√m), step 4's bound m·(w_s(y_i) − w(y_i)) ≤ m·Λ·s² is of size Λ·R²/σ², which grows as σ → 0, while step 4 derives the normalisation from "σ ≤ κ/(Λ(1 + 64n))", that is from σ small.

   The source has the other scaling, and with it every clause of the outline is consistent. In AAC26, AH/PlurisubharmonicWeights/HlengthBall.lean, the proof of the main theorem sets σ = min(1, κ/(Λ(1 + 64n))), takes the mollification scale s = σ/√m (so m·s² = σ²), applies the packing statement at the scale R·s with ε = 1/(2R) (so the set G is s/2-dense in each polydisc B(y_i, R·s)), and takes the constant of step 19 for the pair (σ²·l, σ²·Λ).

   The smallest change, in step 3: "put s = σ/√m, so that m·s² = σ²; (20), at the scale R·s and with ε = 1/(2R), gives c_0 and at least c_0·(R·s)^(−2n) centres y_i ∈ G with disjoint polydiscs B(y_i, R·s) in which every point is within s/2 of G, so that the Levi bounds of step 2 for w_s hold on them. Rescaled by z = y_i + s·x = y_i + σx/√m, the weight m·w_s has Levi form between σ²·l and σ²·Λ …; a cut-off at radius R gives g_i, supported in B(y_i, R·s)"; and in step 5 the number of centres is "about c_0·m^n/(σR)^(2n)". On the instance above the rescaled weight then has Levi form m·s² = σ², inside [σ²·l, σ²·Λ], and m·(w_s(y_i) − w(y_i)) = σ²·m_2 ≤ Λ·σ² ≤ κ, as step 4 needs. The statement (21) is unaffected: it agrees with step 21 of the source (AAC26 lines 175–176).

**Summary.** The design needs one more change. All eleven remarks of the first round are repaired, and the repaired passages hold up under recomputation; but step 3 of the outline of the bump property (21), which the first round did not compute, rescales by the inverse of the factor its own Levi bounds require, and its scale and count of centres follow the same slip, so that the normalisation claimed in step 4 does not hold for the scale written. The fifteen sampled statements agree with the source development, every supplier section exists and states what is used, and the six new locators into Demailly's book are exact. There is one small correction and one format note, neither blocking.

Source independence: 43 locators and 6 further passages (Conventions; the routes of (9), (21), (25) and (26); the Checks of 12.1) compared with 2 sources, none shared (the cited AAC26 files are Lean code without prose and none of their identifiers is used as a name; the sentences at the DemaillyCADG locators share at most two consecutive words with the text); largest share AAC26, 41 of 43 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 before steps 4–29, Layer 13 orders steps 4, 6, 5, and no layer corresponds to a folder (steps 4–22 stand in one file); the order of Layers 12 → 13 → 14 → 15 → 16 is forced by the dependency lines (13.1(b) needs 12.2(d); (10) and (16) need 13.1(d); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25)).

Research link: Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15) and (16) are forms of Hörmander's L² estimate, taken from SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

## C01 — In step 5 of the route of (21), R is chosen in terms of τ and τ in terms of R

Step 5 (line 550) says "choose R so large that C·C′·e^(−σ²lR²/C′) < τ, and τ ≤ 1 so small that the support condition … holds and the number of centres … is at least C·τ·m^n". The conditions on τ (τ·(σR)² ≤ 1 for the supports, and τ ≤ c_0/(C·(σR)^(2n)) for the count, in the scaling of R01) depend on R, so the two choices cannot be made in either order as written. They are made together: put τ(R) = min(1, (σR)^(−2), c_0/((C + 1)·(σR)^(2n))) and choose R with C·C′·e^(−σ²lR²/C′) < τ(R), which is possible because the left side decays exponentially in R² and τ(R) only polynomially (C′ does not depend on R, as step 4 says). Would the step say so.

## N01 — In step 3 of the route of (9) the bound 3^(2n)·C_2·b/Λ is written with the factor 3, while the covering lemma cited, `Vitali.exists_disjoint_subfamily_covering_enlargement_ball`, enlarges by a factor τ > 3; the bound holds (let τ → 3), and a clause saying so would spare the reader the question.

## Verified sound

**The first round's remarks, one by one.**

- F01 (the constant of (54)): repaired. "Choose c ∈ [−η, η] with −c outside the union of these q null sets (x ↦ −x sends null sets to null sets)". On f = |y_1|²/|y|², η = 1: critical values {0, 1}, so c ∉ {0, −1}, the set of the first Check of 12.4.
- F02 (step 2 of (21)): repaired. "for y ∈ G, s < r/100 and z ∈ B(y, 10s), l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|² …; such z have B̄(z, s) ⊆ B(y_0, r), because ‖y − y_0‖_∞ < r/2 and 11s < r/2". The new Check under (21) (w = |z| + |z|²) is true: recomputed in the table.
- C01 (the count in (20)): repaired. "The cubes that meet A cover A and each has measure (3s)^(2n), so at least λ(A)/(3s)^(2n) ≥ μ_0/(2·9^n·s^(2n)) of them meet A".
- C02 (dimension 0 in (6)): repaired. "and, when dim E ≥ 1, w(x) is at most the mean of w over the sphere", with the route's last sentence restricted to the ball mean.
- C03 (φ_min,δ < +∞): repaired. "by (43)(i) of EntireCurvesAndGeneralTypePartII §8.3, φ_min,δ < +∞", in 12.3(e), its route, the route of (58)(i) ("by (e)") and the contract.
- C04 (missing contract entries): repaired. The contract reads "§4.3(b)(i)–(vi), §4.4", the scope list has "§4.4 (curvature fields)", the needs line of (54) has 4.3(b)(iv) and that of (55) has §8.2(a).
- C05 (the fourth part): repaired. "is planned to consume", "is planned to use", "the planned fourth part, is planned to apply … and to prove the family's two theorems, which are outside this roadmap".
- C06 (classical references): repaired, by one book in place of the primary papers. The six locators were read in the text: DemaillyCADG Chapter VII, Theorem 1.2 (line 16274, printed p. 330) and (2.1) (line 16380, p. 332); Chapter VIII, Theorem 1.2 (line 17803, p. 364), (4.2) (line 18102, p. 370), Theorem 4.5 (line 18125, p. 371) and the opening of §6 (line 18363, p. 376), which attributes the idea to Hörmander and says that the three-weight technique is not the one used there, as the README reports.
- N01, N02, N03: repaired. No "filed" remains; the needs line of (7) lists 12.1(a), 13.4(c) and `HasCompactSupport.contDiff_convolution_left` and no longer (5); that of (16) lists SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8 and no longer (15); the second Check of 15.2 names n = 1 and treats n ≥ 2.

**The repaired patterns in the rest of the text.** A bound asserted on too large a region (the pattern of F02): (7), (8) are pointwise, (9) is on B(y, 10s) for y in its set, the regularisations of step 1 of (9) are used on B̄(y_0, 9r/10) with ε_k < r/10; none found, apart from R01, which is a different slip. Dimension 0 (the pattern of C02): (5), (10), (13), (20), (26), (28) were evaluated at n = 0 and hold (for (20), k = 1 and c = 1/2). A fact attributed to a supplier clause that does not state it (the pattern of C03): every clause cited in Layers 12 and 16 was read again; none found.

**Sources (the seeded sample).** All fifteen sampled targets were read against the text of the source. 12.1: AAC26 lines 26–27, 48–49, 51–52. 12.3: the infimum is `sInf` in ℝ in AH/HyperbolicCones/Cone.lean. 12.4, 12.5, 12.6: steps 54, 55, 56, 58 in AH/HyperbolicCones/Brody.lean, clause by clause (step 56 with "for every η some supersolution is below ψ + η near y"; step 58 without (i) and without B(t, r) ⊆ U, as the README says). 13.6: AAC26 lines 109–111. 14.2: lines 116–119, and DemaillyCADG as above. 14.5: lines 146–152 (constant 2 in the source, 1 here, from SingularHermitianMetricsAndL2Methods §3.8). 15.2: lines 158–161. 15.4: lines 168–176, and the proof file HlengthBall.lean for the scales (R01). 16.2–16.6: steps 25–29 in AH/HyperbolicCones/EqnRoot.lean (quantifier order ∃a ∀ branch ∀ polydisc ∃C ∀ w, l, g for (25); ∀C ∃τ ∃E ∀ large m and the exponent ⌈m(a+τ)⌉ + E for (29)). Step numbers are positions of fields of the structure in AH/AnalyticStepProofs/BirationalData.lean (fields 4, 6 and 11 checked again).

**Adversarial table** (repaired passages, sampled targets, headlines, and the target of the finding).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| route of (54), choice of c | f = \|y_1\|²/\|y\|², η = 1; n = 0 cone y_1·y_2 | critical values {0, 1}: c = −1 excluded (f − 1 = 0 on y_2 = 0 with Df = 0), c = −1/2 gives zeros on \|y_1\| = \|y_2\| with Df ≠ 0; n = 0: −c ∉ {a_1, a_2} | repaired rule equals both Checks | none |
| (21), step 2 and its Check | w = \|z\| + \|z\|², n = 1 | Δ\|z\| = 1/\|z\| on ℝ², so Lev(w_s; 0; 1) = 1 + (1/(4s))·∫ρ/\|ζ\| ≥ 1 + 1/(4s) → ∞; w_s(0) − w(0) = s·m_1 + s²·m_2 > Λs² for s < m_1/Λ; containment: s + 10s + r/2 < 0.61r | holds on B(y, 10s), y ∈ G only | none |
| (21), step 3 | w = \|z\|², l = Λ = 1, σ = 1/2 | z = y_i + x/(σ√m): Levi form m·(σ²m)^(−1) = 1/σ² = 4 ∉ [1/4, 1/4]; z = y_i + σx/√m: σ² = 1/4; m·Λ·s² is ΛR²/σ² for the scale written, Λσ² for s = σ/√m | step false as written | R01 |
| (21), step 5 | τ(R) = min(1, (σR)^(−2), c_0/((C+1)(σR)^(2n))) | C·C′·e^(−σ²lR²/C′)/τ(R) → 0 as R → ∞ | choices exist, made together | C01 |
| 15.4(a) Check | w = 0, n = 1, C = 1 | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j²/4)·τm·∫\|g\|², j² ≈ 5.783, so C < 4/j² ≈ 0.692 | w = 0 excluded | none |
| route of (20), count | cubes of side 3s; n = 1, G the unit disc; n = 0 | number meeting A ≥ λ(A)/(9^n s^(2n)); \|z − x\| < 5.2√n·s < 6√n·s; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n; n = 0: k = 1 ≥ 1/2 | holds | none |
| (6) | dim E = 0, w ≡ 1; E = ℝ, ±\|x\| | ball mean 1 = w(c), sphere empty; 0 ≤ 1/2; −\|x\| fails by ψ = −Kx² | holds with the new clause | none |
| 12.3(e) | ℂ², K = 0, δ = 3 and δ = 0 | δ = 3: constants γ > 0, so φ_min ≤ 0; δ = 0: φ_min ≡ −∞ | values in [−∞, ∞), usc | none |
| (55) | λ ≤ ε, λ ≥ 1 − ε, between; φ = 2, ψ = 1 | χ ≥ φ − w·log 2 ≥ φ − ε_1 and Lev χ ≤ Lev φ + 2εB·FS < Lev φ + ε_1·FS; χ ≥ ψ − ε_2/2 − ε_2/4; ε(1 − ε) ≥ 3ε/4, Σ_i ω ≤ B·F_0 − (ε/(2w))·m_0 < 0; χ = 1 − w·log(1 + e^(−1/w)) | holds | none |
| (56) | y = e_1 in ℂ²; the three regions of d | d = \|z_2\|²/\|z\|²; d < r_1: ψ′ ≥ ψ − 4ε ≥ ψ − η_0, Lev ≤ Lev ψ + σb_d·FS; r_1 ≤ d ≤ r_2: ψ′ ≥ ψ + 8ε − 4ε > χ_0 + 2ε; at y: φ(y) ≤ ψ(y) − 3ε | holds | none |
| (58) (headline) | n = 1, χ(t) = (1, t), g = 1; M = (m) | Gram(F_χ) = 1, c = 1/(2e^D(1 + \|t\|²)²); witness frame ((1, s), (0, m)) has Gram \|m\|² > 1/c > e^D·(1 + \|s\|²)² ≥ e^(−φ′(y))·\|y\|⁴ for s near t; Lev(ψ′ + (1+δ)·log\|g\|²; s; M_j) = Lev(ψ; s; M_j) = ω(y; V_j) | holds | none |
| (9) | steps 3, 4; n = 0; w = \|z\|, \|z\|² | disjoint polydiscs inside B(y_0, 0.61r) ⊆ B(y_0, 4r/5); ∫_(B(0,1)) tr Lev v_k(y + ξsζ) dλ(ζ) ≤ π^n·Λ_0; tr Lev (v_k)_s ≤ ‖ρ‖_∞·(121π)^n·Λ_0; n = 0: Λ = 0 works; \|z\|²: Λ = 1 | holds | N01 |
| (11) | n = 1, φ = a\|z\|², α = e^((a−c)\|z\|²) | left a·π/(2c − a), right c²·π/(2c − a)²; commutator δ_j∂̄_k − ∂̄_kδ_j = ∂_j∂̄_kφ recomputed | holds, sign pinned | none |
| (14) | T* for the weights φ − 2ψ, φ − ψ, φ; Ω = ℂ, g = conj(z) | T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j), ‖T*f‖² = ∫\|…\|²e^(−φ); ∫Lev(φ_0; f)e^(−φ) ≤ 2‖T*f‖² + ‖Sf‖²; π ≤ 2π | holds | none |
| (15), (16) | Ω = ℂ, φ = \|z\|², g = conj(z); Ω_c = B_e(0, √c) | least solution conj(z) with norm² π = ∫F·e^(−φ); Lev of \|z\|² − log(c − \|z\|²) is 1 + c/(c − \|z\|²)² > 0 | holds, constant 1 sharp | none |
| (19) | steps 2–4; n = 2, β = 1.5l | A finite since \|z\|^(2−2n) is integrable; on B_e(y, 1/4), ‖y‖_∞ ≥ 1: \|z\| ≥ 3/4, Lev Ψ_0 ≤ Λ + 16n/9; exponents (l − β)t² along (t, 0) and (2l − β)t² along (t, t) | holds; one-coordinate Liouville needed | none |
| (25) | ξ = (1, 0), v = e_1, e_2; steps 5, 6 | Lev ℓ = 1/4, 1/2; π·ρ_a(ξ)·\|h∘β′(ξ)\|² ≤ ∫_(D_ξ)\|h̃\|²; ρ_min·∫\|g − h∘β\|² ≤ π^(−1)·π·(c_1/l)·∫\|∂̄g\|² | holds, C = c_1/ρ_min | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ | (2t − ξ)² = 4P + ξ²; h = 0, 1 on the sheets; s_1 = 1/ξ not a polynomial; Δ·h = ξt; Δ^d = N(b)·Π_i ∂_tP(ξ, t_i) = ±N(b)·D_0 | holds, e = d | none |
| (27) | C′ = max(C, 4C_25), l = τm | ‖g − h_g∘β‖² < (C_25/C′)‖g‖² ≤ ‖g‖²/4 for g ≠ 0 in the span | holds | none |
| (28) | trivial cover, h = ξ^q, w = jℓ; the exponents | L² iff j > q + 1; 1 + \|ξ\|² ≤ (2n + 2)(1 + \|ξ_0\|²) on B(ξ_0, 1); E′ = a² + 2na″² + E·deg Δ | holds | none |
| (29) (headline) | trivial cover, w = aℓ; a = b = 0 | W_m ≤ mA + ⌈m(a+τ)⌉ℓ − bm·log\|X/Δ^e\|²; E = E′_28 + e_26·deg Δ; binom(D + n, n) ≥ (ma)^n/n!; a constant has det ≥ c > 0 nowhere | holds | none |
| (4) (headline) | ψ_K = −ε\|z_1\|² + K\|z_2\|²; w = \|z_1\|² − ½\|z_2\|² | Levi matrix diag(−ε, K); circle mean along e_2 is w(y) − ½ | both directions hold | none |
| 16.1(b), scaling | w ↦ m·w | M′ = √m·M has \|det M′\|² = m^n\|det M\|², so c becomes m^n·c | holds | none |

For the targets outside the sample and untouched by the repairs I relied on the first round's rows, which carry computed values ((6), (7), (8), (10), (17), (22), 12.1, 12.2(d), 13.4), and recomputed (7), (10), (13) and the example of Layer 15.

**Supplier citations** (resolved now: EntireCurvesAndGeneralType as its design on the board, EntireCurvesAndGeneralTypePartII as its package on the board, the others on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.3(e) | EntireCurvesAndGeneralTypePartII §8.2(b) | yes | yes | invariance; at most every supersolution |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §8.3, (43)(i) | yes | yes | constant supersolutions for n ≥ 1; its route states < +∞ |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (iv), (v), (vi), 4.5 | yes | yes | (iv): T_y has dimension n + 1 and contains y; §4.5: scale-invariant includes smooth off 0 |
| (55) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.3 | yes | yes | (43)(iii), (iv) |
| (55) | EntireCurvesAndGeneralType §§4.3(b)(i), (ii), (iii), 4.5(d)(ii) | yes | yes | |
| (56) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3; EntireCurvesAndGeneralType §§4.3(b)(i), (iii), 4.5(d)(ii) | yes | yes | |
| (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) | yes | yes | the witness of step 2 is the definition of 8.2(a) |
| (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f) | yes | yes | |
| Conventions, Layer 12 | EntireCurvesAndGeneralType §4.4 | yes | yes | curvature fields, existence in (c) |
| 13.1(d), (6) | SingularHermitianMetricsAndL2Methods §0.1; PDE §3.2a | yes | yes | lines; sphere means on closed balls in Ω |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b)(i) | yes | yes | |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | yes | yes | the uniform statement |
| (15), (16) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 3.1, 3.8 | yes | yes | §3.8's norm is sup \|Σv_kξ̄_k\|²/Σθ_jk̄ξ_jξ̄_k, the least F of 14.4(a) |
| (19) | EntireCurvesAndGeneralType §§3.3(d), 3.2(c)(iii); SingularHermitianMetricsAndL2Methods §§3.7(a), 3.8 | yes | yes | |
| (25) | EntireCurvesAndGeneralType §§3.2(c)(ii), 4.2(a), 6.1, 6.2(a), 6.2(b) | yes | yes | |
| (26), (27), (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1, 6.2(a)(i)–(iii) | yes | yes | |
| Scope | SingularHermitianMetricsAndL2Methods §§0.3a, 3.2, 9.1 and its exclusion of Monge–Ampère operators on singular weights; ComplexHessianEquations; PDE; HamiltonJacobiAndConservationLaws; OptimalTransport | yes | yes | each read on main |

**Library declarations.** `HasCompactSupport.contDiff_convolution_left` (`Mathlib/Analysis/Calculus/ContDiff/Convolution.lean`) and `Vitali.exists_disjoint_subfamily_covering_enlargement_ball` (`Mathlib/MeasureTheory/Covering/Vitali.lean`, enlargement τ > 3) were opened at the pin; the other names were opened in the first round and are unchanged. The pinned Tau Ceti has strict plurisubharmonicity of smooth functions at a point (`TauCeti.IsStrictlyPlurisubharmonicAt`) and the real Monge–Ampère viscosity notion, and neither a plurisubharmonic function without smoothness nor a viscosity notion for the complex determinant.

**Duplication and ownership.** A search by object of the roadmaps on main and at the open heads (the determinant bound in the viscosity sense, circled mollifiers, the bump property, the three-weight estimate, Weyl's lemma for ∂̄ in several variables, plurisubharmonicity in disc or viscosity form) finds no other owner.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, OptimalControlAndHamiltonJacobi, HamiltonJacobiAndConservationLaws, PDE; nothing shared (plurisubharmonic functions with values in [−∞, ∞), Skoda's and Hörmander's estimates: SingularHermitianMetricsAndL2Methods, cited; subharmonic functions: PDE, cited; first-order viscosity solutions: HamiltonJacobiAndConservationLaws and OptimalControlAndHamiltonJacobi; the viscosity determinant bound and the real-valued disc and viscosity forms: this roadmap).

**Supplier order.** The dependency check printed:

    candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

No upward or cyclic citation; every needs line writes other roadmaps with their full name and a sign; no gap and no supplier addition.

**Completeness.** Every theorem has its hypotheses, a locator and a needs line; every layer ends with its dependencies; the Checks evaluated are true and test something; both cited works are in the manifest. There is no Lean file at this stage: this lane does not elaborate, and nothing was elaborated.

Downstream use: (58), the viscosity bound of the envelope, 9 clauses: cone with curvature field → EntireCurvesAndGeneralType §§4.1, 4.4; frame F_χ(t) through χ(t) → §4.1; χ, g holomorphic → Mathlib; supersolutions at level δ → EntireCurvesAndGeneralTypePartII §8.2(a); their infimum → §8.2(b); the lower bound −D → hypothesis; Φ_(δ,φ) for a real φ → EntireCurvesAndGeneralType §4.5 with the Conventions; class P → 12.1(a); det ≥ c in the viscosity sense on a polydisc inside U → 12.1(c), in the form 16.1(b)(ii) asks for.

Downstream use: (29), polynomials with growth bounds, 8 clauses: branched-cover data and Z.pts → EntireCurvesAndGeneralType §6.1; X with X_0 = Δ^e and the values X/Δ^e → §6.1; local determinant bounds along the branches → 16.1(b)(ii); ℓ → Conventions; the upper bound on w → hypothesis (the shape the source's consumer supplies, with a = 1 + δ and b = n + 2); the count C·τ·m^n with τ, E before m → statement; S ∈ ℂ[ξ][t], deg_t S < deg_t P, linear independence → Mathlib `Polynomial`, `LinearIndependent`; the growth bound on Z.pts → statement.

## Not verifiable

- EntireCurvesAndGeneralType is a design under repair on the board, neither on main nor in the merge order; its cited sections were read in that design and may move when it is repaired (the remarks of its review touch none of them).
- In HlengthBall.lean I read the choice of σ, s, the packing scale and the constants of step 19; the rest of that proof (the cut-off and the covering of the supports in step 4) was not followed line by line.
- AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean and NormIdentityKey.lean are not readable through the sources service, as the manifest records; the statements of steps 14 and 26 were read and agree.
- Hörmander's own papers for the three-weight method were not read (no legal copy); the README attributes the method through DemaillyCADG only, which is what that text supports.
- Ownership against open pull requests was checked only for those whose files this review was given.

## Source issues

- none

## For the human reviewers

- Licence: AAC26, the source of every statement, is an unrefereed machine-written Lean development (GitHub, Apache-2.0 per `sources.toml`); the README reuses none of its identifiers and there is no Lean file yet.
- Licence: DemaillyCADG is the author's unpublished book manuscript, read from the author's page at the Institut Fourier; it is cited for two classical statements only and carries no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1ccf065df8976223956ed7a478b27c43f261cb59", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
