<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38666#issuecomment-7848400349 -->
Review (claude) of 5b44437

Verdict: accepted

**Source independence:** 26 statements at their AAC26 locators, 3 passages of DemaillyCADG and 6 further passages (Conventions; the routes of (19), (20), (21) steps 3–5 and (26); the new Check of (21)) compared with 2 sources, none shared (the AAC26 files are Lean code without prose and none of their identifiers is used as a name; the README's sentences at the DemaillyCADG locators share at most two consecutive words with the text); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 ahead of steps 4–29, Layer 13 orders its steps 4, 6, 5, 7, 8, 9, and no layer is a folder of the development; the order 12 → 13 → 14 → 15 → 16 is forced by the needs lines (13.1(b) and (7) need 12.1 and 12.2(d); (10) and (16) need 13.1(d); (19) needs (13) and (21) needs (10); (25) needs (16) and (27) needs (21), (22)).

**Research link:** Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15), (16) and (19) rest on Hörmander's L² estimate in the form of SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding and the two minor remarks of the second round are repaired, and the rewritten steps 3–5 of the route of the bump property (21) hold up when recomputed independently and agree with the scaling of the source development. The fifteen sampled statements agree with the source files clause by clause, every cited supplier section exists and states what is used, and every library name resolves at the pins. There is one small correction and two format notes, none blocking.

Source independence: 26 statements at their AAC26 locators, 3 passages of DemaillyCADG and 6 further passages (Conventions; the routes of (19), (20), (21) steps 3–5 and (26); the new Check of (21)) compared with 2 sources, none shared (the AAC26 files are Lean code without prose and none of their identifiers is used as a name; the README's sentences at the DemaillyCADG locators share at most two consecutive words with the text); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 ahead of steps 4–29, Layer 13 orders its steps 4, 6, 5, 7, 8, 9, and no layer is a folder of the development; the order 12 → 13 → 14 → 15 → 16 is forced by the needs lines (13.1(b) and (7) need 12.1 and 12.2(d); (10) and (16) need 13.1(d); (19) needs (13) and (21) needs (10); (25) needs (16) and (27) needs (21), (22)).

Research link: Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15), (16) and (19) rest on Hörmander's L² estimate in the form of SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

## C01 — The Examples of Layer 14 say that (15) and (16) are used in Layer 15, but Layer 15 uses neither

A reader who follows this pointer looks in Layer 15 for an application of the two existence theorems on the polydisc and finds none, and an implementer may conclude that (19) waits for (15) and (16). The second bullet of the Examples of Layer 14 (line 456) reads "The polydisc B(0, R) … on which (15) and (16) are used in Layer 15". The only L² existence step of Layer 15 is step 2 of the route of (19), which applies SingularHermitianMetricsAndL2Methods §3.8 directly to the weight Ψ_ε on B(0, R); the needs lines of (17), (19), (20), (21) and (22) list neither (15) nor (16), and the Dependencies of Layer 15 list "(4), (5), (7)–(10), (13)" from Layers 13–14. Within this roadmap (16) is used once, in step 4 of the route of (25), on the open set Ω ⊆ ℂ × ℂ^n of EntireCurvesAndGeneralType §6.2(b), and (15) is used by no route.

The smallest change is in that bullet: "The polydisc B(0, R), pseudoconvex by the exhaustion Σ_i −log(R² − |z_i|²) (EntireCurvesAndGeneralType §3.3, Checks), on which the route of (19) applies the estimate of SingularHermitianMetricsAndL2Methods §3.8; (16) is used in (25)."

## N01 — The route of (10) covers n ≥ 1 only (SingularHermitianMetricsAndL2Methods §1.2 is stated for n ≥ 1), while (10) is stated for every n; for n = 0 the statement is the bound e^(−k(0)) ≤ e^κ, and a clause saying so would close the case.

## N02 — The boundary paragraph on subharmonic functions names PDE §3.2a only; the pinned Tau Ceti also has `TauCeti.SubharmonicOn` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`), for continuous functions with the local ball sub-mean-value inequality. A clause saying that (6) concerns upper semicontinuous functions, which that notion does not cover, would spare the implementer the search.

## Verified sound

**The second round's remarks, one by one.**

- The finding on step 3 of the route of (21) (the rescaling): repaired. The step now reads "put s = σ/√m, so that m·s² = σ². (20), applied to G at the scale R·s with ε = 1/(2R), gives c_0 and, for large m, at least c_0·(R·s)^(−2n) centres y_i ∈ G with disjoint polydiscs B(y_i, R·s) in which every point is within s/2 of G … Rescaled by z = y_i + s·x = y_i + σx/√m, the weight x ↦ m·w_s(y_i + s·x) has Levi form m·s²·Lev(w_s) between σ²·l and σ²·Λ on B(0, R)". This is the scaling of the source: in AH/PlurisubharmonicWeights/HlengthBall.lean, σ = min(1, κ/(Λ(1 + 64n))), the constant of step 19 is taken for (σ²l, σ²Λ), s = σ/√m with m·s² = σ², and the packing is applied at R·s with ε = 1/(2R).
- The small correction on step 5 (R and τ chosen in terms of each other): repaired. "put τ(R) = min(1, (σR)^(−2), c_0/((C + 1)·(σR)^(2n))) and choose R ≥ 4 with C·C′·e^(−σ²lR²/C′) < τ(R) … put τ = τ(R)".
- The format note on the Vitali factor in step 3 of (9): repaired. "at most t^(2n)·C_2·b/Λ for every factor t > 3 by which the lemma enlarges the disjoint subfamily, hence, letting t decrease to 3, at most 3^(2n)·C_2·b/Λ".

**The passages the repair changed or added, recomputed.** Step 4 of (21) was rewritten with the repair (the factor m, the normalisation at a point a ∈ G, the covering by N polydiscs) and a Check was added; the needs line of (21) and the Dependencies of Layer 15 gained 13.1(a), 13.1(b), 13.1(e). Each clause is in the table below. The repaired pattern (a power of the scale on the wrong side) was looked for in every other place that rescales: step 4 of (9) (Lev(v_k; ·; sζ) ≤ n·s²·tr Lev v_k and the substitution ζ′ = ξζ, giving π^n·Λ_0), the route of (10) (u_y(x) = k(y + x/2)/α, Jacobian 4^n), step 2 of (7) (the constant t²/(4n + 4)), the scaling m^n·c of 16.1(b), and the Example of Layer 15; none found.

**Sources (the seeded sample).** Each sampled statement was read against the source file at its locator.

- 12.2: the determinant condition at a point is AAC26 lines 48–49 (the sum over the rows of M, the threshold 1 < c·|det M|²); (d)(i) is the README's own lemma, as it says.
- 12.3: the infimum is taken in ℝ (an `sInf` of the values) in AH/HyperbolicCones/Cone.lean, and the supersolution condition there is "Σ_j ω < n and e^(−φ(y))·|y|^(2(n+1)) < Gram", the definition of EntireCurvesAndGeneralTypePartII §8.2(a).
- 12.4, 12.5, 12.6: steps 54, 55, 56, 58 in AH/HyperbolicCones/Brody.lean. Step 54 is stated for every cone and every n, with |g| ≤ η and |Lev g| ≤ η·FS off 0; step 55 has 0 < n and the hypothesis "ψ is a supersolution wherever ψ ≤ φ + η"; step 56 has "for z in pts near y and every η > 0 some supersolution is below ψ(z) + η", which is φ_min,δ ≤ ψ near y; step 58 has the frame condition, g ≠ 0, the local lower bound −D, and concludes class P and a local viscosity bound, without (i) and without B(t, r) ⊆ U, as the README says.
- 13.2, 13.3, 13.6: AAC26 lines 88–89 (step 4: open Ω, class P, the equivalence), 96–100 (step 6: the unit ball of ℝ^d, the ball mean only; the sphere clause and the general ball are the README's, with their route), 109–111 (step 9: B(y_0, r/2), s ∈ (0, r/100), B(y, 10s), measure ≠ 0).
- 14.1, 14.3, 14.4: AAC26 lines 113–114 (step 10), 130–132 (step 13), 134–136 (admissible data) and 138–144 (step 14: the hypothesis with 2·|∂ψ|²·|v|², the cut-offs with ‖Dη_k‖² ≤ b·e^ψ, the two finiteness hypotheses, the constant 2). DemaillyCADG, Chapter VIII, Theorem 1.2 (line 17803, printed p. 364), Theorem 4.5 (line 18125, p. 371) and the opening of §6 (line 18363, p. 376) say what the route of (14) reports of them.
- 15.2, 15.3: AAC26 lines 158–161 (step 19: C after n, l, Λ and before R ≥ 3; the rate l/8 in ‖·‖_∞; the region B(0, R − 1)) and 163–166 (step 20: c before ε; the distance ε·s).
- 16.3, 16.4: steps 26 and 27 in AH/HyperbolicCones/EqnRoot.lean (step 26: ∃ e for each Z, S of t-degree below that of P with S = Δ^e·h on the points; step 27: 0 < n, ∃ a ∀ C ∃ τ, eventually in m, independence on the points).
- Step numbers: fields 6, 11, 20, 22, 23 and 57 of the structure in AH/AnalyticStepProofs/BirationalData.lean carry the statements the README attaches to those numbers.

**Adversarial table** (the changed passages, the sampled targets, the headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (21) step 3, scale | n = 1, w = \|z\|², l = Λ = 1, σ = 1/2 | Levi form of x ↦ m·w_s(y + s·x) is m·s² = σ² = 1/4 ∈ [σ²l, σ²Λ]; ε·(R·s) = s/2 < 10s, so the bounds of step 2 hold on B(y_i, R·s) | holds | none |
| (21) step 3, cut-off | R = 4 and R ≥ 4 | θ(x/R) = 1 on B(0, R/4) ⊇ B(0, 1); ∂̄ lives on R/4 ≤ ‖x‖_∞ ≤ R/2 ≤ R − 1; decay exponent (σ²l/8)·(R/4)² = σ²lR²/128 | holds | none |
| (21) step 4, denominator | change of variables z = y_i + s·x | ∫\|g_i\|²e^(−mw) ≥ ∫\|g_i\|²e^(−mw_s) = s^(2n)·∫θ(x/R)²\|h\|²e^(−V) ≥ s^(2n) | holds | none |
| (21) step 4, the function k | a ∈ G, z ∈ B(a, 8s); n = 1, w = \|z\|² | Lev k = m·Lev w + m(Λ\|v\|² − Lev w_s) ≥ 0 on B(a, 10s); \|z − a\|² < 64n·s², so mΛ\|z − a\|² < 64nΛσ² and k ≤ 0; k(a) ≥ −mΛ_0s² − 64nΛσ² ≥ −(1 + 64n)Λσ² ≥ −κ since σ² ≤ σ; for w = \|z\|²: k(a) = −σ²(m_2 + 64) | holds | none |
| (21) step 4, numerator | covering by polydiscs B(p, s/2), p ∈ B(y_i, R·s) | p within s/2 of some a ∈ G gives B(p, s/2) ⊆ B(a, s); ∫_(B(a,2s)) e^(m(w_s−w)) ≤ ∫ e^(−k) = (2s)^(2n)·∫_(B(0,1)) e^(−k(a+2sζ)) ≤ C_10·(2s)^(2n); ratio ≤ (m/σ²)·R^(−2)·‖∂̄θ‖²·C_1·C_10·4^n·N(R)·e^(−σ²lR²/128), N(R) ≤ (4R + 2)^(2n) | m·C′·e^(−σ²lR²/C′) with C′ free of m, R, i | none |
| (21) step 5 | τ(R) as written; C = 0 | support: τm(R·s/2)² = τσ²R²/4 ≤ 1/4; count: c_0·m^n/(σR)^(2n) ≥ (C + 1)τm^n; ratio: C·m·C′·e^(…) < τm; C = 0: 0 < τm·∫\|g_i\|²e^(−mw), the integral being ≥ s^(2n) > 0 | holds | none |
| (21), new Check | n = 1, c = 1, w = \|z\|² | Λ_0 = 1 works in (9) (w_s − w = m_2s² ≤ s², tr Lev w_s = 1); m(w_s(y) − w(y)) = σ²m_2 ≤ σ²; the other rescaling gives 1/σ² = 4 at σ = 1/2 | true, separates the scalings | none |
| (9) step 3 | t = 3.01, t → 3 | the disjoint polydiscs B(y_j, τ_j) lie in B(y_0, 0.61r) ⊆ B(y_0, 4r/5), so Σ_j λ(B(y_j, τ_j)) < C_2·b/Λ and λ(S_k) ≤ t^(2n)·C_2·b/Λ = 9.06·C_2·b/Λ at n = 1, t = 3.01; infimum 9 | holds | none |
| 12.2(d)(i) | n = 2, c = 1, W = diag(2, 1/4); W = 0, n = 1; c = 0 | μ² = (0.4, 3.2): \|det M\|² = 1.28, trace 1.6 < 2; W = 0: trace 0 < 1 with \|m\|² large; c = 0: no M | both directions hold; c > 0 needed | none |
| 12.3(e) | ℂ², K = 0, δ = 0 and δ = 3 | δ = 0: every constant is a supersolution, φ_min ≡ −∞; δ = 3: constants γ > 0, φ_min ≤ 0 | values in [−∞, ∞) | none |
| (54) | f = \|y_1\|²/\|y\|² on ℂ²; n = 0, G = y_1y_2 | critical values {0, 1}, so c ∉ {0, −1}; n = 0: f + c ≠ 0 needs c ∉ {−a_1, −a_2} | holds | none |
| (55) | the three regions of λ; φ = 2, ψ = 1 | λ ≤ ε: χ ≥ φ − w·log 2 > φ − ε_1, Lev χ ≤ Lev φ + 2εB·FS < Lev φ + ε_1·FS; λ ≥ 1 − ε: χ ≥ ψ − ε_2/2 − ε_2/4; middle: λ(1 − λ) ≥ 3ε/4, Σ_i ω ≤ B·F_0 − (ε/(2w))·m_0 < 0; χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1) | holds | none |
| (56) | y = e_1 in ℂ²; the three regions of d | d = \|z_2\|²/\|z\|²; d < r_1: ψ′ ≥ ψ − 4ε ≥ ψ − η_0, Lev ψ′ ≤ Lev ψ + σb_d·FS; r_1 ≤ d ≤ r_2: ψ′ ≥ ψ + 8ε − 4ε > χ_0 + 2ε; d > r_2: ψ′ ≥ ψ + M − 4ε > χ_0 + ε; φ(y) ≤ ψ(y) − 3ε | holds | none |
| (58) (headline) | n = 1, χ(t) = (1, t), g = 1 | Gram(F_χ) = (1 + \|t\|²) − \|t\|² = 1, c = 1/(2e^D(1 + \|t\|²)²); Gram of the witness frame = \|det M\|²·Gram(F_χ(s)) > Gram/c > e^D\|y\|^(2(n+1)) ≥ e^(−φ′(y))\|y\|^(2(n+1)); ω(y; V_j) = Lev(ψ; s; M_j) | holds | none |
| (4) (headline) | ψ_K = −ε\|z_1\|² + K\|z_2\|²; w = \|z_1\|² − ½\|z_2\|²; n = 1 | Lev(ψ_K; ·; e_1) = −ε; circle mean of w along e_2 is w(y) − ½; for n = 1 the tube is the closed disc and its boundary the circle | both directions hold | none |
| (6) | E = ℝ, ±\|x\|; \|x\|² on ℝ^d; dim E = 0 | 0 ≤ 1/2; −\|x\| is touched by −Kx² with Δ = −2K; 0 ≤ d/(d + 2); dim 0: w(c) ≤ w(c) | holds | none |
| (9) | steps 4, 5; w = \|z\|², \|z\| | ∫_(B(0,1)) tr Lev v_k(y + sξζ) dλ(ζ) = (s\|ξ\|)^(−2n)·∫_(B(y,s\|ξ\|)) ≤ π^n·Λ_0; tr Lev (v_k)_s(z) ≤ ‖ρ‖_∞·(121π)^n·Λ_0; \|z\|: w_s(0) − w(0) = s·m_1 | holds | none |
| (10) | k = κ(\|z\|²/16 − 1); k_κ = max(log(\|z\|²/16), −κ); n = 0 | ∫ ≤ π·e^κ; 16π + 32π(κ/2 − log 4) = 16π(1 + κ − 2 log 4); ∫_(B_e(0,2)) (−u_y) ≤ 4^n(9π)^n·κ/α; n = 0: e^(−k(0)) ≤ e^κ | holds | N01 |
| (13) | u = conj(z_2) on ℂ² | ∂̄_1u = 0, ∂̄_2u = 1; Δφ = 4·Σ_j ∂̄_j∂_jφ | holds | none |
| 14.4(a), (14) | g = conj(z), φ = \|z\|²; T* for the three weights | \|∂̄g(v)\|² = \|v\|² = Lev φ, so F = 1 and not 1/2; T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j), ‖T*f‖² = ∫\|…\|²e^(−φ); π ≤ 2π | holds | none |
| (19) | v = l\|z\|²; steps 2–4 | c² = l/(π(1 − e^(−l))); Lev Ψ_ε ≥ (l/2)\|·\|²; \|z\|^(2−2n) integrable at 0 in ℝ^(2n); on B_e(y, 1/4), ‖y‖_∞ ≥ 1: \|z\| ≥ 3/4 and Lev Ψ_0 ≤ Λ + 16n/9 ≤ Λ + 2n; e^(−(l/2)\|y\|²)\|y\|^(2n) ≤ C·e^(−(l/4)\|y\|²) | holds | none |
| (20) | n = 1, the unit disc; a point; the constants | cubes of side 3s lie in polydiscs of radius 3s/√2; \|z − x\| < (3 + 3/√2)√n·s < 6√n·s; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n; k·s^(2n) ≥ μ_0/(2·9^n); a point: k·s² → 0 | holds | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ | (2t − ξ)² = 4P + ξ²; h = 0, 1 on the two sheets; s_1 = 1/ξ is no polynomial; Δ·h = ξt; Δ^d = N(b)·Π_i ∂_tP(ξ, t_i) = ±N(b)·D_0 | holds, e = d | none |
| (27) | C′ = max(C, 4C_25), l = τm | ‖g − h_g∘β‖² < (C_25/C′)‖g‖² ≤ ‖g‖²/4; a g orthogonal to the restrictions would have distance ≥ ‖g‖ | holds | none |
| (29) (headline) | trivial cover, w = aℓ; a = b = 0 | det Lev ℓ = (1 + \|ξ\|²)^(−(n+1)); W_m ≤ mA + ⌈m(a + τ)⌉ℓ − bm·log\|X/Δ^e\|²; E = E′_28 + e_26·deg Δ; binom(D + n, n) ≥ (ma)^n/n!; a = b = 0 forces w constant, which has det ≥ c > 0 nowhere | holds | none |
| (21) (headline), 15.4(a) | w = 0, n = 1, C = 1 | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j²/4)·τm·∫\|g\|², j² ≈ 5.783, so C < 0.692 | w = 0 excluded | none |

For the targets outside the sample and untouched by the repair I recomputed (5), (7), (8), (11), (17), (22), (25) and (28) as well; each agrees with the rows of the earlier rounds, which carry computed values.

**Supplier citations** (resolved now: SingularHermitianMetricsAndL2Methods, PDE and the neighbours on main; EntireCurvesAndGeneralTypePartII as its accepted design on the board; EntireCurvesAndGeneralType as its design at the head 69b1681 of its board pull request).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 15 Dependencies, (19) | SingularHermitianMetricsAndL2Methods §3.7 | yes | yes | (a): the constant n!/(π^n r^(2n))·e^(Ar²) when A\|z − a\|² − φ is plurisubharmonic, A ≥ 0 |
| Layer 15 Dependencies, (19) | SingularHermitianMetricsAndL2Methods §3.8 | yes | yes | C² plurisubharmonic weight, datum measured by sup \|Σv_kξ̄_k\|²/Σθ_jk̄ξ_jξ̄_k, constant 1 |
| Layer 15 Dependencies, (19) | EntireCurvesAndGeneralType §3.2(c) | yes | yes | (ii) the polydisc sub-mean-value inequality, (iii) normal families in eventual form |
| Layer 15 Dependencies, (19) | EntireCurvesAndGeneralType §3.3(d) | yes | yes | the definition, and the exhaustion of the polydisc in the Checks of §3.3 |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | yes | yes | invariance, "at most every supersolution"; (43)(i) for n ≥ 1 |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (iv), (v), (vi), 4.5 | yes | yes | scale-invariant functions are smooth off 0 by the definition of §4.5 |
| (55), (56) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b), 8.3; EntireCurvesAndGeneralType §§4.3(b)(i)–(iii), 4.5(d)(ii) | yes | yes | (43)(iii) both parts, (43)(iv) with U ∩ pts and the bound on T_y |
| (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f); EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) | yes | yes | Gram(MB) = \|det M\|²·Gram(B) keeps the label (a); the witness of step 2 is the definition of §8.2(a) |
| 13.1(d), (6), (10) | SingularHermitianMetricsAndL2Methods §§0.1, 1.2; PDE §3.2a | yes | yes | the line criterion; the uniform statement (Euclidean balls, n ≥ 1); sphere means on closed balls in Ω |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | yes | yes | (i), for u of class C² near the closed disc |
| (15), (16) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1, 3.8 | yes | yes | §0.3(a) asks u ≢ −∞, which a real-valued w satisfies |
| (25)–(28) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a), 6.2(b) | yes | yes | ρ_a = (\|Δ\|/(2 + \|ξ\|²)^a)^a; (a)(iii) gives \|t_0\| ≤ (2 + \|ξ_0\|²)^a and \|Δ(ξ_0)\| ≤ 2\|Δ(ξ)\| |
| Scope | ComplexHessianEquations, HamiltonJacobiAndConservationLaws, OptimalTransport, PDE (their exclusions of viscosity solutions); PseudoholomorphicCurveAnalysis §3.2; ComplexKahlerGeometry §3.5; SingularHermitianMetricsAndL2Methods §§0.3a, 3.2, 9.1 | yes | yes | each sentence read on main |

**Library declarations.** All 57 names in code font resolve at the pins. Opened for what they state: `TauCeti.addHaar_image_criticalPoints_eq_zero` (`TauCeti/Analysis/Calculus/Sard/OutermostStratum.lean`: regularity dim E − dim F + 1 at each point of U), `Matrix.det_gram_sum_smul` (`TauCeti/Analysis/InnerProductSpace/Gram/ChangeOfFamily.lean`), `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (`TauCeti/Analysis/Complex/RiemannExtension.lean`: local boundedness near every point of U), `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`), `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn` (`TauCeti/Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean`), `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean`), `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto` (`Mathlib/MeasureTheory/Function/Egorov.lean`), `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div` (`Mathlib/MeasureTheory/Covering/DensityTheorem.lean`), `upperSemicontinuousOn_iInf` and `UpperSemicontinuousOn.exists_isMaxOn` (`Mathlib/Topology/Semicontinuity/Basic.lean`), `Algebra.norm` (`Mathlib/RingTheory/Norm/Defs.lean`), `InnerProductSpace.toDual` (`Mathlib/Analysis/InnerProductSpace/Dual.lean`). The pinned Tau Ceti has strict plurisubharmonicity of smooth functions at a point, subharmonicity of continuous functions (N02) and the real Monge–Ampère viscosity notion; it has no plurisubharmonic function without smoothness and no viscosity notion for the complex determinant.

**Duplication and ownership.** A search by object of the roadmaps on main and at the open heads (the bump property, circled mollifiers, the determinant bound in the viscosity sense, plurisubharmonicity in viscosity form, the three-weight estimate, peak functions) finds no other owner: the first four have no match at all, and the last two occur only as Hörmander's estimates and peak sections on Kähler manifolds in SingularHermitianMetricsAndL2Methods, which the README cites and delimits. No supplier addition, no gap.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, OptimalControlAndHamiltonJacobi, HamiltonJacobiAndConservationLaws, PDE; nothing shared (plurisubharmonic functions with values in [−∞, ∞), Skoda's and Hörmander's estimates, peak sections: SingularHermitianMetricsAndL2Methods, cited; upper semicontinuous subharmonic functions: PDE, cited; first-order viscosity solutions: HamiltonJacobiAndConservationLaws and OptimalControlAndHamiltonJacobi; the viscosity determinant bound and the real-valued disc and viscosity forms: this roadmap).

**Supplier order.** The dependency check printed:

    candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

No upward or cyclic citation. Every needs line and Dependencies paragraph writes another roadmap with its full name and a sign.

**Completeness.** Every theorem has its hypotheses, a locator and a needs line; every layer ends with its dependencies; the Checks evaluated are true and test something; both cited works are in the manifest, and `plan.json` agrees with the README on (21) (the added prerequisites and the test on the scale). The text has no process residue, no machine path, no LaTeX delimiter. There is no Lean file at the design stage: this lane does not elaborate, and nothing was elaborated.

Downstream use: (58), the viscosity bound of the envelope, 9 clauses: cone with a curvature field → EntireCurvesAndGeneralType §§4.1, 4.4; the frame F_χ(t) through χ(t) → §4.1; χ and g holomorphic, g ≠ 0 → Mathlib; supersolutions at level δ → EntireCurvesAndGeneralTypePartII §8.2(a); their infimum → §8.2(b); the local lower bound −D → hypothesis; Φ_(δ,φ) for a real φ → EntireCurvesAndGeneralType §4.5 with the Conventions; class P → 12.1(a); det ≥ c in the viscosity sense on a polydisc inside U → 12.1(c), the shape 16.1(b)(ii) asks for.

Downstream use: (29), polynomials with growth bounds, 8 clauses: branched-cover data and its points → EntireCurvesAndGeneralType §6.1; X with X_0 = Δ^e and the values X/Δ^e → §6.1; local determinant bounds along the branches → 16.1(b)(ii); ℓ → Conventions; the upper bound on w → hypothesis; the count C·τ·m^n with τ and E before m → statement; S ∈ ℂ[ξ][t] of t-degree below that of P, linear independence over ℂ → Mathlib `Polynomial`, `LinearIndependent`; the growth bound on the points → statement.

## Not verifiable

- EntireCurvesAndGeneralType, the base of the family, is a design under repair on the board: it is neither on main, nor an open roadmap pull request, nor in the merge order (which already lists EntireCurvesAndGeneralTypePartII). Its cited sections were read in that design; the open remarks of its review touch none of them, but the sections may move when it is repaired.
- In AH/PlurisubharmonicWeights/HlengthBall.lean I read the choice of σ and s, the packing scale, the constant of step 19 and the normalisation at a point of G; the rest of that proof was not followed line by line.
- The fields of the step structure other than 3, 6, 11, 20, 22, 23 and 57 name their statements through aliases defined in a file I did not open; for them I relied on the position of the field.
- AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean and NormIdentityKey.lean (the proofs of steps 14 and 26) are not readable through the sources service, as the manifest records; the two statements were read and agree.
- Hörmander's own papers on the three-weight method were not read; the README attributes the method through DemaillyCADG only, which that text supports.
- The Remark after (58) (the classical reading on a smooth projective variety) is used in no statement and was not checked.
- Ownership against open pull requests was checked only for those whose files this review was given.

## Source issues

- none

## For the human reviewers

- Licence: AAC26, the source of every statement, is an unrefereed machine-written Lean development (GitHub, Apache-2.0 per `sources.toml`); the README reuses none of its identifiers and there is no Lean file yet.
- Licence: DemaillyCADG is the author's book manuscript, read from the author's page at the Institut Fourier; it is cited for two classical statements only and carries no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5b444379da2ca64310fd0b42fe6c9da711c1bed8", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
