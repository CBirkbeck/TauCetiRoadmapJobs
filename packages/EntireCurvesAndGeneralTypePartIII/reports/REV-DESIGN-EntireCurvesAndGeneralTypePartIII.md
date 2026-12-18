<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38666#issuecomment-7845274845 -->
Review (claude) of fa3f752

Verdict: needs_changes

**Source independence:** 41 locators and 6 further passages (Conventions; the routes of 12.2(d), (55), (4), (20) and (26)) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name); largest share AAC26, 41 of 41 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 before steps 4–29, Layer 13 reorders steps 4, 6, 5, and no layer corresponds to a folder; the order of Layers 12 → 13 → 14 → 15 → 16 is forced by the dependency lines (13.1(b) needs 12.2(d); (10) and (16) need 13.1(d); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25)).

**Research link:** Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15) and (16) are forms of Hörmander's L² estimate, taken from SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of (54) chooses the constant c outside the critical values, but the argument needs −c outside them

   An implementer who follows the route of 12.4 as written proves nothing for some of the constants it allows, and the Check directly below it contradicts the rule the route states. The route (line 96) says: the critical values of the maps f∘χ_(y_i) form a null set; "choose c ∈ [−η, η] outside the union of these q null sets and put g = c"; then for y′ ∈ pts with f(y′) = −c, "f(χ_(y_i)(t)) = −c …, so t is not critical". The conclusion uses that −c is not a critical value; the choice made only says that c is not one.

   Take the README's own example, C = ℂ², f(y) = |y_1|²/|y|², with η = 1. The critical values are 0 and 1 (first Check of 12.4). The constant c = −1 lies in [−η, η] and outside {0, 1}, so the route allows g = −1; but f − 1 vanishes on the line y_2 = 0, where Df(y) = 0 on T_y = ℂ², so the conclusion of (54) fails for it. The Check states the right set, "every constant c ∈ [−η, η] ∖ {0, −1} works", which is the set of c with −c ∉ {0, 1}.

   The statement (54) is true and agrees with the source (AAC26, AH/HyperbolicCones/Brody.lean, the statement of step 54). The smallest change is in the route: "choose c ∈ [−η, η] with −c outside the union of these q null sets" (the null sets are sent to null sets by x ↦ −x). On the instance above this excludes c = −1 and c = 0 and admits c = 1, as the Check says.

2. **F02** (P2) Step 2 of the route of (21) asserts l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|² at every z with B̄(z, s) ⊆ B(y_0, r); it holds only for z ∈ B(y, 10s) with y in the good set G

   The outline of 15.4 (line 547) fixes Λ from (9) and then says "By (7) and (8), at points z with B̄(z, s) ⊆ B(y_0, r), l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|² with l = c/Λ^(n−1)". Statement (8) gives both bounds only for Λ ≥ tr Lev w_s(z), and (9) provides that inequality only on the polydiscs B(y, 10s) about points y ∈ G. An implementer who takes the sentence as written sets out to prove a bound, uniform in s, that is false.

   Take n = 1, w(z) = |z| + |z|² on B(0, r) ⊆ ℂ. It is of class P and bounded, and it satisfies det ≥ 1 in the viscosity sense: off 0, Lev(w; z; 1) = 1/(4|z|) + 1 ≥ 1, and at 0 no test function touches it from above (first Check of 12.1). For a circled mollifier ρ, Lev(w_s; 0; 1) = 1 + (1/(4s))·∫ρ(ζ)/|ζ| dλ(ζ), which tends to +∞ as s → 0 although B̄(0, s) ⊆ B(0, r). So no Λ serves at z = 0 for all small s; this is the same phenomenon as in the second Check of (9), where 0 lies in the good set for no Λ.

   The smallest change: "By (7) and (8), for y ∈ G, s < r/100 and z ∈ B(y, 10s), l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|² with l = c/Λ^(n−1)" (for such z, B̄(z, s) ⊆ B(y_0, r), because |y − y_0| < r/2 and 11s < r). On the instance above, 0 ∉ G and the repaired sentence asserts nothing at 0. Steps 3 and 4 use the bound only on the polydiscs about the centres y_i ∈ G, so nothing else changes.

**Summary.** The design needs changes, but only two one-clause repairs inside proof routes: the route of (54) picks the constant on the wrong side of a sign, so that it admits a constant the README's own Check excludes, and step 2 of the route of (21) asserts a two-sided Levi bound at points where it fails. Every definition and theorem of the five layers was recomputed and found sound, all fifteen sampled statements agree with the source development, every supplier section exists and states what is used, and every library name resolves at the pins. There are six small corrections and three format notes, none blocking.

Source independence: 41 locators and 6 further passages (Conventions; the routes of 12.2(d), (55), (4), (20) and (26)) compared with 1 source, none shared (the cited files are Lean code without prose, and none of their identifiers is used as a name); largest share AAC26, 41 of 41 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. Layer 12 holds steps 54–58 before steps 4–29, Layer 13 reorders steps 4, 6, 5, and no layer corresponds to a folder; the order of Layers 12 → 13 → 14 → 15 → 16 is forced by the dependency lines (13.1(b) needs 12.2(d); (10) and (16) need 13.1(d); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25)).

Research link: Layers 12–16 are the pluripotential and L² steps (steps 4–29 and 54–58) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (15) and (16) are forms of Hörmander's L² estimate, taken from SingularHermitianMetricsAndL2Methods §3.8. Rests on the README's Summary and on AAC26, AH/AnalyticStepProofs/BirationalData.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: all four headlines and the central notions are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (several complex variables). No author match. Fit: the lowest rung rests on the pinned Tau Ceti Levi form, Weyl's lemma and Morse–Sard theorem.

## C01 — In the route of (20), "at most λ(A)/(3s)^(2n) cubes are needed to cover A" should read "at least"

The sentence (line 515) draws from it "so there are at least μ_0/(2·9^n·s^(2n)) good points", which needs the lower bound: the cubes that meet A cover A and each has measure (3s)^(2n), so at least λ(A)/(3s)^(2n) of them meet A. With "at most" the inference does not follow. I recomputed the rest of the route (the inclusions B(q, 3s) ⊆ B_e(x, 6√n·s) and B(y_q, s) ⊆ B(q, 3s/2), and the choice of θ, which gives θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n); it holds.

## C02 — The sphere-mean clause of (6) has no meaning in dimension 0, and the route's remark on that case covers only the ball mean

Statement (6) (line 230) allows every finite-dimensional E and asserts both w(c) ≤ ⨍_(B_e(c,r)) w and w(x) ≤ the mean of w over ∂B_e(x, t). For dim E = 0 the route says "the ball is a point and both sides are w(c)", which is right for the ball mean; but the sphere ∂B_e(x, t), t > 0, is empty there, and a formalisation that gives the mean over an empty sphere the value 0 would make the clause read w(c) ≤ 0, false for w ≡ 1 (whose hypothesis holds, the Laplacian being 0). The source states the ball mean only (AAC26 line 96, for the unit ball of ℝ^d, every d). Would the statement say that the sphere clause is for dim E ≥ 1 (the Conventions on partial objects then cover it explicitly), and the route that its last sentence concerns the ball mean.

## C03 — The bound φ_min,δ < +∞ is attributed to EntireCurvesAndGeneralTypePartII §8.2(b), which does not state it

12.3(e) (line 82), the route of (58) (line 152) and the contract for Part II (line 768, "(b) their infimum …, invariant under nonzero scalars and < +∞ for n ≥ 1") give §8.2(b) as the place of φ_min,δ < +∞. At the head of that package, 8.2(b) defines the infimum with values in [−∞, +∞] and states its invariance and φ_min,δ ≤ ψ; the bound < +∞ for n ≥ 1 is a sentence in the route of (43)(i) in §8.3 ("In particular the infimum … is < +∞ everywhere when n ≥ 1"). The fact is supplied (some constant is a supersolution, (43)(i)), and the needs line of (e) lists §8.3; only the attribution is off. Cite (43)(i) of §8.3 for it, and in the contract move "< +∞ for n ≥ 1" to the §8.3 entry.

## C04 — The contract for EntireCurvesAndGeneralType omits §4.4 and §4.3(b)(ii) and (iv), which the layers use

The Conventions (line 23) take cones "with a curvature field (EntireCurvesAndGeneralType §§4.1 and 4.4)", the needs line of (55) cites §4.3(b)(ii) (the spanning polynomial fields σ_i), and the route of (54) begins "choose a frame through y", which is §4.3(b)(iv). The entry of the contract (line 763) lists §4.1, §4.2(a), §4.3(b)(i), (iii), (v), (vi), §4.5 and §4.6(f), the scope list (line 722) has no §4.4, and the needs line of (54) has no (iv). All three sections exist and state what is used (curvature fields; fields σ_1, …, σ_R of homogeneous polynomial maps spanning every T_y; a frame through every point). Add §4.4 and §4.3(b)(ii), (iv) to the contract and the scope list, and (iv) to the needs line of (54). In the same way the needs line of (55) uses supersolutions at a point without listing EntireCurvesAndGeneralTypePartII §8.2(a).

## C05 — EntireCurvesAndGeneralTypePartIV is described in the present tense as using and proving things, but it is neither on main, nor an open pull request, nor a package on the board

The Summary ("The fourth part consumes …"), Downstream consumers (line 705, "uses 12.1(a)–(c) …") and the last boundary paragraph (line 736, "applies (58) … and proves the family's two theorems") speak of a roadmap that does not exist yet in any form a reader can open. Say that it is planned ("is planned to use", as EntireCurvesAndGeneralType writes of its later parts), and that the family's two theorems are outside this roadmap.

## C06 — Classical theorems are named in the routes without a reference, and the References list one work

The routes name the Morrey–Kohn–Hörmander identity ((11)), Hörmander's three-weight method ((14)), the Vitali maximal estimate ((9)) and a Liouville theorem for subharmonic functions (second Check of (29)); the only reference is the Lean development, which has no prose. Where the fact comes from a supplier it is cited ((15), (16), (10)); for (11) and (14), which this roadmap owns, a reader who wants the classical statement has nothing to open. Would the References carry a standard text with locators for these two (the locators are the author's to supply; I opened none).

## N01 — "the definition of filed §14" in the locator of 14.4(a) (line 394) is a process word; the Conventions already say which labels are the family's.

## N02 — Two needs lines do not match their routes: (7) applies (5), whose hypothesis (the disc form) comes from (4) and 12.2(d), neither listed (or say that the smoothness of w_s is that of a convolution alone); (16) lists (15), which its route does not use.

## N03 — The second Check of 15.2 writes the bound C·e^((l−β)|y|²), which is the case n = 1 (‖y‖_∞ = |y|); say so, as the first Check does. (For n ≥ 2 the conclusion still holds, by Liouville's theorem in one coordinate with the others fixed.)

## Verified sound

**Sources (the seeded sample).** All fifteen sampled targets were read against the text. Step numbers were checked as positions of fields in AAC26, AH/AnalyticStepProofs/BirationalData.lean (fields 4–22, 25–29, 54–58 carry the statements the README attaches to those steps).

- 12.1: class P, det ≥ c at a point (rows of M) and the viscosity form are AAC26 lines 26–27, 48–49, 51–52.
- 12.3: the infimum is taken in ℝ with `sInf` in AH/HyperbolicCones/Cone.lean, as the README says.
- 12.4, 12.5, 12.6: steps 54, 55, 56, 58 in AH/HyperbolicCones/Brody.lean agree clause by clause (step 56 is stated there with "for every η some supersolution is below ψ + η near y", equivalent to φ_min,δ ≤ ψ for n ≥ 1; step 58 without (i), without B(t, r) ⊆ U and without the explicit c, as the README says).
- 13.3: AAC26 line 96 (ball mean only, unit ball of ℝ^d). 13.4: lines 54–57 and 91. 13.5: lines 102 and 105 (the source has no n ≥ 1 in step 8). 14.1: line 113. 14.2: lines 116 and 121. 15.2: line 158. 15.3: line 163.
- 16.1, 16.4, 16.6: AH/HyperbolicCones/EqnRoot.lean, the three branch conditions and steps 27 and 29 (quantifier order ∀C ∃τ ∃E ∀ large m; exponent ⌈m(a+τ)⌉ + E).
- Outside the sample I also read steps 4, 5, 7, 9–17, 20–22, 25, 26, 28 and the bump property: all agree, with the differences the README declares ((15) and (16) with constant 1 where the source has 2; (17) with an explicit P).
- Fourteen proof files named in locators were opened; each exists, contains no `sorry`, `admit` or `axiom`, and ends in the theorem of the cited step (Shift, FormHeightToCone, FormHeightPts, SpaceField, VolumeBall, ExistsSpaceHball, EqZeroOrPosBBound, HdetMatrix, BallBoundToNNReal, ContDiffHasCompactSupport, ExpENNReal, EqZeroOrPosNonemptyOfMeasureNeZero, ArithmeticHyperbolic2, TotalDegr).

**Adversarial table** (sampled targets, headlines, and the targets the findings touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.1(b) det ≥ c at a point | n = 1; c ≤ 0; n = 0, c = 2 | n = 1: inf over \|m\|² > 1/c of \|m\|²·Lev is Lev/c, so Lev ≥ c; c ≤ 0: no M; n = 0: det = 1, empty sum 0 ≥ 0 | holds | none |
| 12.1(c) side of contact | w = \|z\| on ℂ | Lev = 1/(4\|z\|) ≥ c iff \|z\| ≤ 1/(4c); at 0 no ψ from above; from below ψ = 0 gives Lev 0 < c | Check true, separates the two sides | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; c = 0, W = −I | μ² = (0.4, 3.2): det 1.28 > 1, trace 0.8 + 0.8 = 1.6 < 2; c = 0: left side vacuous | holds; c > 0 needed and stated | none |
| 12.3(e) | ℂ², K = 0, δ = 0 | γ is a supersolution iff 0 < 2 + e^γ: always; φ_min ≡ −∞ | u.s.c. in [−∞, ∞) holds | C03 |
| (54) | f = \|y_1\|²/\|y\|², η = 1, c = −1; n = 0 cone y_1·y_2 | critical values {0, 1}; c = −1 is "outside" them, yet f − 1 = 0 on y_2 = 0 with Df = 0; needed set is −c ∉ {0, 1} | statement true, route false for c = −1 | R01 |
| (55) | ℂ², K = 0, δ = 3, φ = 2, ψ = 1; the three ranges of λ | χ = 2 − w·log(1 + e^(1/w)) = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1); λ ≤ ε: Lev χ ≤ Lev φ + 2εB·FS ≤ Lev φ + ε_1·FS; middle: λ(1−λ) ≥ ε/2, Σ ω ≤ B·F_0 − (ε/2w)·m_0 < 0 | holds | none |
| (56) | y = e_1 in ℂ²; region r_1 ≤ d ≤ r_2; at y | d = \|z_2\|²/\|z\|²; ψ′ ≥ ψ + σr_1 − 4ε ≥ ψ + 4ε > χ_0 + ε; φ(y) ≤ ψ(y) − 4ε + ε | holds | none |
| (58) (headline) | n = 1, χ(t) = (1, t), g = 1 | Gram(F_χ) = (1 + \|t\|²) − \|t\|² = 1; c = 1/(2e^D(1 + \|t\|²)²); witness frame Gram = \|det M\|²·Gram(F_χ) > e^D·\|y\|^(2(n+1)) | holds; hypothesis ties D to χ(t) | none |
| (4) (headline) | ψ_K = −ε\|z_1\|² + K\|z_2\|²; w = \|z_1\|; w = \|z_1\|² − ½\|z_2\|² | Levi matrix diag(−ε, K), real Laplacian 4(K − ε) > 0; second: both forms hold; third: circle mean along e_2 is w(y) − ½ | both directions hold | none |
| (6) | E = ℝ: \|x\| and −\|x\|; \|x\|² on ℝ^d; dim E = 0, w ≡ 1 | 0 ≤ 1/2; −\|x\| fails via ψ = −Kx²; 0 ≤ d/(d + 2); dim 0: ball mean 1, sphere empty | ball clause holds in every dimension; sphere clause needs dim ≥ 1 | C02 |
| 13.4(c), (5) | w = \|z\|²; ρ with first moment a ≠ 0 | w_s = \|y\|² + s²m_2; uncircled: w_s − w = −2s\|a\|² + s²m_2 < 0 at y = −a | holds; circling tested | none |
| (7) | w = c^(1/n)\|z\|²; change of variable L | Lev(ψ; ·; M_j) = Lev(φ; ξ_0; e_j) + 1; ΔQ = 4n; Σ Lev(w_s; y; M_j) = ΔU(0)/4 + n | holds | N02 |
| (8) | H = diag(t, 1/t), c = 1 | Λ = t + 1/t, λ_1 = 1/t ≥ t/(t² + 1); exponent 0 fails for t > 1 | holds | none |
| (10) | k = max(log(\|z\|²/16), −κ); scaling of the route | ∫ = 16π + 16π(κ − 2 log 4); ∫_(B_e(0,2)) (−u_y) ≤ 4^n(9π)^n κ/α ≤ 1 with κ = α/(36π)^n | holds | none |
| (11) | n = 1, φ = a\|z\|², α = e^((a−c)\|z\|²); wrong sign | left aπ/(2c − a), right c²π/(2c − a)², (c − a)² ≥ 0; identity: a(2c − a) + (a − c)² = c²; with +: 0 at c = 2a against π/3 | holds; sign pinned | none |
| (15), (16) | Ω = ℂ, φ = \|z\|², g = z̄, F = 1 | \|∂̄g\|² in the norm of the Levi form is 1; least solution z̄, ∫\|z\|²e^(−\|z\|²) = π = ∫F·e^(−φ) | constant 1 sharp, agrees with the supplier's §3.8 | none |
| (17) | v = \|z\|², v = (Re z)² | P = \|y\|², ∂̄P(u) = y·ū; P = y·Re y, \|∂̄P\| = \|y\|\|u\|/2 with Λ = 1/2 | holds | none |
| (19) | v = l\|z\|², n = 1; step 4 for ‖y‖_∞ ≥ 1 | c² = l/(π(1 − e^(−l))); on B_e(y, 1/4), \|z\| ≥ 3/4 > 1/2 so θ = 0 and Lev Ψ_0 ≤ Λ + 16n/9 | holds | N03 |
| (20) | G the closed unit disc; G a point; the count | k·s² ≈ π/36; a point gives k·s² → 0; number of cubes meeting A is ≥ λ(A)/(3s)^(2n) | holds | C01 |
| 15.4(a), (21) (headline) | w = 0, n = 1, C = 1; w = \|z\| + \|z\|² | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j²/4)τm∫\|g\|², C < 4/j² ≈ 0.69; Lev(w_s; 0; 1) = 1 + m_(−1)/(4s) → ∞ | definition excludes w = 0; step 2 of the route false at z = 0 | R02 |
| (22) | ψ = Re(a·z) | remainder 0; factor e^(mτDψ(y_i)(z−y_i)) cancels the change of weight exactly | holds, loss at most e^(nK) | none |
| 16.1 | P = t, Δ = 1; P = t² − ξ, Δ = 4ξ | ρ_a = (2 + \|ξ\|²)^(−a²); h = t holomorphic on Z, not a function of ξ | holds | none |
| (25) | ξ = (1, 0) ∈ ℂ², v = e_1, e_2 | Lev ℓ = 1/4 and 1/2, lower bound \|v\|²/(1 + \|ξ\|²)² = 1/4 attained; C = c_1/ρ_min | holds | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ | (2t − ξ)² = 4P + ξ²; h = 0, 1 on the sheets; Δ·h = ξt; Δ^d = ±N(b)·disc | holds; e = 0 fails | none |
| (27) | l = τm, C′ = max(C, 4C_25) | ‖g − h_g∘β‖² ≤ (C_25/C′)‖g‖² ≤ ‖g‖²/4 | holds | none |
| (28) | trivial cover, h = ξ^q, w = jℓ | L² iff j > q + 1; E′ = a² + 2na″² + E·deg Δ | holds | none |
| (29) (headline) | trivial cover, w = aℓ; a = b = 0 | det Lev = a^n(1 + \|ξ\|²)^(−(n+1)); count binom(D + n, n) ≥ (ma)^n/n!; a = 0: bounded psh on ℂ^n is constant, det 0 | holds; hypothesis empty for a = b = 0 as the Check says | none |

**Library declarations opened at the pins.** Every Mathlib and Tau Ceti name the README cites resolves (about forty Mathlib declarations and sixteen of Tau Ceti). Among them: `UpperSemicontinuousOn.exists_isMaxOn`, `upperSemicontinuousOn_iInf` (`Mathlib/Topology/Semicontinuity/Basic.lean`); `IsCompact.elim_nhds_subcover` (`Mathlib/Topology/Compactness/Compact.lean`); `Vitali.exists_disjoint_subfamily_covering_enlargement_ball` (`Mathlib/MeasureTheory/Covering/Vitali.lean`, enlargement τ > 3); `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div` (`Mathlib/MeasureTheory/Covering/DensityTheorem.lean`); `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` (`Mathlib/Analysis/Complex/Liouville.lean`); `AddCircle.span_fourier_closure_eq_top`; `MeasureTheory.Measure.measure_toMeasurable_inter_of_sfinite`; `InnerProductSpace.toDual`; `Algebra.norm`; `TauCeti.leviForm`, `TauCeti.re_leviForm_apply`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_re_eq_zero` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`); `TauCeti.toMatrix₂_leviForm` (entry (k, j) is ∂_j∂̄_k f, as the Conventions say); `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`; `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (one complex variable only, so (13) is not in the library); `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`; `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn`; `TauCeti.addHaar_image_criticalPoints_eq_zero` (C^n at each point of a set, n > dim E − dim F); `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`; `Matrix.det_gram_sum_smul`; `TauCeti.IsMongeAmpereViscositySolution`. The pinned Tau Ceti has no plurisubharmonic function without smoothness and no viscosity notion for a complex equation (searched by object).

**Supplier citations.** EntireCurvesAndGeneralType was read as the design on the board (it is at the design stage, with a review that asks for two changes, neither in a section cited here); EntireCurvesAndGeneralTypePartII as its package on the board; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EntireCurvesAndGeneralType §§4.1, 4.2, 4.4, 4.5, 6.1 | yes | yes | §4.4 missing from the contract (C04) |
| Conventions, 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b)(i) | yes | yes | Green formula for u of class C² near the closed disc |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §8.2(b) | yes | invariance yes; < +∞ no | < +∞ is in (43)(i) of §8.3 (C03) |
| 12.3(e), (55), (56) | EntireCurvesAndGeneralTypePartII §8.3 | yes | yes | (43)(i), (iii), (iv) |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (v), (vi), 4.5 | yes | yes | route also uses (iv) (C04) |
| (55) | EntireCurvesAndGeneralType §§4.3(b)(i), (ii), (iii), 4.5(d)(ii) | yes | yes | |
| (56) | EntireCurvesAndGeneralTypePartII §8.2(b); EntireCurvesAndGeneralType §§4.3(b)(i), (iii), 4.5(d)(ii) | yes | yes | |
| (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b); EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f) | yes | yes | Gram(MB) = \|det M\|²·Gram(B) is a clause of §4.2(a) |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1; PDE §3.2a | yes | yes | §0.1 has the characterisation on complex lines; §3.2a defines subharmonicity by sphere means |
| (6) | PDE §3.2a | yes | yes | |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | yes | yes | the uniform statement, Euclidean balls, n ≥ 1 |
| (15) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 3.1, 3.8 | yes | yes | §3.8's norm is the least F of 14.4(a) |
| (16) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.3, 3.8 | yes | yes | §0.3(a): radial mollifications decrease |
| (19) | EntireCurvesAndGeneralType §3.3(d), §3.2(c) (Check only); SingularHermitianMetricsAndL2Methods §§3.7, 3.8 | yes | yes | §3.7(a) with A = Λ on Euclidean balls |
| (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a), 6.2(b) | yes | yes | |
| (26), (27), (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1, 6.2(a) | yes | yes | (a)(i), (ii), (iii) |
| Scope, boundaries | ComplexHessianEquations, OptimalTransport, HamiltonJacobiAndConservationLaws, PDE, PseudoholomorphicCurveAnalysis §3.2, ComplexKahlerGeometry §3.5, SingularHermitianMetricsAndL2Methods §§0.3a, 3.2, 9.1 | yes | yes | each exclusion or section read on main |

**Duplication and ownership.** No roadmap on main, no open pull request among those whose files I had, and no board package states the bound det ≥ c in the viscosity sense for the complex Monge–Ampère determinant, the two forms of plurisubharmonicity and their equivalence, circled mollifiers, the three-weight estimate (14), the several-variable Weyl lemma for ∂̄, the bump property, or functions on branched-cover data. SingularHermitianMetricsAndL2Methods §3.8a (a second weight of bounded gradient) and §9.1 (peak sections on Kähler manifolds) are different statements from (14) and (19).

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi, PDE; nothing shared (plurisubharmonic functions with values in [−∞, ∞), Skoda's and Hörmander's estimates: SingularHermitianMetricsAndL2Methods, cited; subharmonic functions: PDE, cited; first-order viscosity solutions: HamiltonJacobiAndConservationLaws; the viscosity determinant bound and the real-valued disc and viscosity forms: this roadmap).

**Supplier order.** The dependency check printed:

    candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

No upward or cyclic citation; every needs line writes other roadmaps with their full name and a sign; the design declares no gap and plans no supplier addition.

**Completeness.** Every theorem has its hypotheses, a locator and a needs line; every layer ends with its dependencies; every Check I evaluated is true and tests something. No Lean file exists at this stage: this lane does not elaborate, and nothing was elaborated.

Downstream use: (58), the viscosity bound of the envelope, 9 clauses: cone with curvature field → EntireCurvesAndGeneralType §§4.1, 4.4; frame F_χ(t) through χ(t) → §4.1; χ, g holomorphic → Mathlib; supersolutions at level δ → EntireCurvesAndGeneralTypePartII §8.2(a); their infimum → §8.2(b); the lower bound −D → hypothesis; Φ_(δ,φ) for a real φ → EntireCurvesAndGeneralType §4.5 with the Conventions; class P → 12.1(a); det ≥ c in the viscosity sense on a polydisc → 12.1(c).

Downstream use: (29), polynomials with growth bounds, 8 clauses: branched-cover data and Z.pts → EntireCurvesAndGeneralType §6.1; X with X_0 = Δ^e and the values X/Δ^e → §6.1; local determinant bounds along the branches → 16.1(b)(ii); ℓ → Conventions; the upper bound on w → hypothesis; the count C·τ·m^n with τ, E before m → statement; S ∈ ℂ[ξ][t], deg_t S < deg_t P, linear independence → Mathlib `Polynomial`, `LinearIndependent`; the growth bound on Z.pts → statement.

Downstream use: (4), the two forms agree, 3 clauses: class P → 12.1(a); disc form → 13.1(a) with Mathlib `Real.circleAverage`; viscosity form → 13.1(b) with `TauCeti.leviForm`.

## Not verifiable

- The remaining proof files named in locators (13 of 27) were not opened; their statements were read in the files that state the steps.
- AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean and NormIdentityKey.lean (proofs of steps 14 and 26) are not readable through the sources service, as the manifest records; the statements of both steps were read and agree.
- EntireCurvesAndGeneralType is a design under repair: its cited sections were read at the design reviewed on the board and may move when it is repaired.
- Ownership against open pull requests was checked only for those whose files this review was given.
- The T2 routes of (9), (19) and (21) defer their constants to the source's proofs; I checked the steps written here, not the source's proofs line by line.

## Source issues

- none

## For the human reviewers

- Licence: the only source, AAC26, is an unrefereed machine-written Lean development (GitHub, Apache-2.0 per `sources.toml`); the README reuses none of its identifiers and no Lean file exists yet.
- Not tested: the classical literature for (11), (14), (15), (19) (Hörmander's estimates, peak sections) is not cited in the README, so no wording was compared with it (C06).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fa3f75294a232f1c68e80ea1545a8b3070b0d65a", "job": "REV-DESIGN-EntireCurvesAndGeneralTypePartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
