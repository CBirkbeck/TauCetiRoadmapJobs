<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38953#issuecomment-7854281126 -->
Red team round 1 pass b (claude) of 68aeb86

Verdict: accepted

**Source independence:** 18 locators and 7 further passages (Conventions on sources and formal statements; the Remark of 17.1; the routes of 17.3, 18.3, 18.5, 20.1 and 21.1) compared with 1 source, none shared in the README (the eleven files read are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (the order of its steps 59, 60, 61, 62, 63, 69, 81, 83, 84, 85 against Layers 17–21, which take them as 59 | 60, 63, 69 | 61, 81 | 62 | 83, 84, 85, and its folders): independent. Several definitions of `Suggested.lean` coincide in statement with the source's: reported to the human reviewers below.

**Research link:** Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean and AH/ModelsAndBlowups/Dominates.lean, read); (59) is the cone form of Brody's reparametrisation lemma; the source uses Theorem A for finiteness of rational points (Dominates.lean, read). Rests on the README and on AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd). Field: mathematics. No author match. Fit: the lowest rung uses 21 pinned declarations, all found.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections and one format note, none blocking. Every route of Layers 17–21 was recomputed step by step, all 35 Checks were recomputed, the ten step statements were compared with the source development, and every supplier citation was resolved. Two facts for the humans stand outside the package's control: the base roadmap exists only as a board design whose review asked for changes, and the two theorems are, outside the unrefereed source, an open conjecture.

Source independence: 18 locators and 7 further passages (Conventions on sources and formal statements; the Remark of 17.1; the routes of 17.3, 18.3, 18.5, 20.1 and 21.1) compared with 1 source, none shared in the README (the eleven files read are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (the order of its steps 59, 60, 61, 62, 63, 69, 81, 83, 84, 85 against Layers 17–21, which take them as 59 | 60, 63, 69 | 61, 81 | 62 | 83, 84, 85, and its folders): independent. Several definitions of `Suggested.lean` coincide in statement with the source's: reported to the human reviewers below.

Research link: Theorems A and B are the final theorems of the Alpöge–Anonymous–Claude Lean development (2026; AH/AnalyticStepProofs/IntegralFilter.lean and AH/ModelsAndBlowups/Dominates.lean, read); (59) is the cone form of Brody's reparametrisation lemma; the source uses Theorem A for finiteness of rational points (Dominates.lean, read). Rests on the README and on AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd). Field: mathematics. No author match. Fit: the lowest rung uses 21 pinned declarations, all found.

## C01 — The needs line of 20.1 omits the section that defines the function Φ in the statement of (62)

The statement of (62) gives the weight as Φ_(δ, φ_min,δ)(u(p), F(p)) − (1 + δ)·log|P_l|² (line 323), and the Conventions (line 25) place Φ_(δ,φ) in EntireCurvesAndGeneralType §4.5; the needs line of 20.1 (line 332) and the Dependencies of Layer 20 (line 345) list §§4.4, 6.1, 6.2(a)(i), 6.2(a)(iii) and 6.5 of that roadmap and not §4.5. A reader who builds 20.1 from its needs line does not find the potential. The roadmap is already a listed supplier, so no order changes: add `4.5` to the two lists (`EntireCurvesAndGeneralType §§4.4, 4.5, 6.1, …`).

## C02 — In step 2 of the route of (62) the set U′ is used as an open set, and it is one only if W is

Step 2 (line 328) puts U′ = U ∩ χ^(−1)(W) for "a neighbourhood W" from (H1), and then passes from the points of U′ off the zero set of q to all of U′ because a nonzero polynomial does not vanish on an open set. With W a neighbourhood that is not open, U′ need not be open and may have points that are not limits of points of U′ ∖ {q = 0}. Take W open (a neighbourhood contains an open one, and the bound D holds on it): "an open neighbourhood W of χ(ξ_0)".

## C03 — The boundary sentence on BallQuotientsAndComplexHyperbolicLattices §10.1 describes other maps than that section has

Line 444 says that §10.1 "has distance-decreasing maps between balls and ball quotients". On main, `TauCetiRoadmap/BallQuotientsAndComplexHyperbolicLattices/README.md` §10.1 (line 645) states that holomorphic maps from the disc, and from the punctured disc, to a ball quotient decrease distances, and that the quotient is hyperbolically embedded in its compactification. Say "holomorphic maps from the disc and the punctured disc to ball quotients are distance-decreasing". The conclusion of the sentence (no Brody lemma there) is right: a search of the open roadmaps and of main for a Brody lemma found none outside this family.

## C04 — The Check of 19.3 points to an example that is not in the section it names

Line 297 takes the adapted framed map u(p) = (1, ξ), u_1 = (0, 1) from "EntireCurvesAndGeneralType §6.5, Examples". In the design of that roadmap the framed map of the model (1, ξ) stands in the Examples of Layer 6 (the closing subsection of the layer), and §6.5 has a Checks list with only the case n = 0. Write "EntireCurvesAndGeneralType Layer 6, Examples".

## N01 — (59) is called Brody's lemma, on lines 9, 36, 54 and 444, and the References list no text for the name

A reader cannot tell from the README which classical statement is meant by the name; the Remark of 17.1 explains the comparison in words. A reference for the classical lemma in the References would settle it; none is required for the statement, whose source is given.

## Verified sound

Counts: 22 declarations of `Suggested.lean` read (all); 17 targets read (17.1(a), 17.1(d), (b), (c), (59), 18.1, 18.2(a), 18.3(b), 18.4, 18.5(c), 19.1, 19.2(a), 19.3(b), (62), 21.1(a), Theorems A and B); 16 of 18 source locators verified at the statement they name (the other two under Not verifiable); 35 Checks recomputed, all correct; 80 supplier citations checked (table below); 21 pinned declarations found at the pins with the hypotheses the routes use.

Dependency check, as run on the package:

    depcheck: 45 roadmaps, 152 edges, 0 problem(s)

No UPWARD or CYCLE line. The package adds nothing to a supplier (`additions.json` is empty), states no gap, changes nothing outside its folder, has no `set_option`, no `lemma`, no pull-request number, no machine path, no sorry'd data; the four headline theorems are all stated in `Suggested.lean` and nothing in it is padding (every definition is used by a headline statement). The elaborated types of the 22 declarations (as produced for this review; no Lean was run in this pass) were compared with the README statements: binders, instances and generality agree, and no declaration lost a section variable.

### The adversarial pass: statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a) closed homogeneous sets | ℂ² ∖ {0}; unit sphere; {y_0 ≠ 0}; empty family; ∅; N = 0 | sphere: e_1 ∈ S, 2e_1 ∉ S; {y_0 ≠ 0}: (0, 1) ∈ closure of S ∪ {0}; ⋂ ∅ = ℂ^N ∋ 0; N = 0 forces S = ∅ | definition excludes each wrong model | none |
| 17.1(a) cubic Check | f = σ³·(℘, ℘′, 1) | σ³℘ = z + O(z⁵), σ³℘′ = −2 + O(z⁴), σ³ = O(z³): f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = (4·1 − 0)/16 = 1/4 | as stated | none |
| 17.1(d) division by zeros | X = (z, z²); X = (z − 1/2)(1, z) | p = z, X̃ = (1, z); X(0) = (−1/2, 0), X′(0) = (1, −1/2), FS = (5/16 − 1/4)/(1/16) = 1 = FS((1, 0); (0, 1)) | true; limit point of S lies in S by closedness, nonzero by the order | none |
| (b) 17.2 | z_0 = w = 1/2; X = (1, Mz) | φ(1/2) = 4/5, φ′(1/2) = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u(0) = ρ·FS^(1/2) = 2R; u(z) = 2R(1 − \|z\|²)/(1 + 4R²\|z\|²); Y = (1, ζ); bound (1 − 1/4)^(−2) = 16/9 on \|ζ\| < λ/2 ⊇ {\|ζ\| < R} | true | none |
| (c) 17.3 | Y = (1, z), Λ = 1; Λ = 0, Y = e^z·v_0; N = 1 | Δ(v − H) = Δv ≥ 0, Δ(H − v − Λ(r′² − \|z\|²)) = 4Λ − Δv ≥ 0, so −Λr′² ≤ v − H ≤ 0; (1 + \|z\|²)/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²); N = 1: θ = −log Y gives 1 | true | none |
| (59) | N = 1; ℂ² ∖ {0}; punctured line; S = ∅ | N = 1: FS ≡ 0, D = 0; (1, Rz): FS = R², unbounded, and (1, z) is an entire curve; line: FS = 0; ∅: any D. Route: \|Re ψ\| ≤ (Λ + 1)(m + 2)²/2 from the two-sided bounds; θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m; FS(f(0); f′(0)) = 1 ≠ 0 | true | none |
| 18.1 local derivative bound | ℂ²; y_1y_2 = 0 | x + Rz·v, v ⊥ x: FS = R²\|v\|²/\|x\|²; axes: FS = 0, D = 0 | consistent | none |
| 18.2(a) | Veronese a, b, h = y_0 at (1, 1) and (1, 0); S = ∅; S a punctured line | FS(x; V) = 1/4, FS(a(x); Da·V) = (15 − 9)/9 = 2/3, κ = 3/2, 1/4 ≤ 1; at (1, 0): 1 ≤ 1·1; S = ∅ or a line forces h = 0 on pts (vacuous) | true; D_S ≥ 0 is used in step 4 and (59) gives it | none |
| 18.3(b) | Δ = S; Δ = ∅ with S = ℂ² ∖ {0}; chart at y = (1, 0), x = (1, s) | Δ = S: empty conclusion; ℂ² ∖ {0} is not hyperbolic modulo ∅; ν = 1/(1 + \|s\|²), Y = (0, s), \|Y\|² = \|y\|²(1/ν − 1); Cauchy bound ε/((1 − ε)r_k²) = k²/4 < k²; chain length log((1 + 2\|z_k\|)/(1 − 2\|z_k\|)) → 0; step 6: h(q)·q = c^e·h(y)·y | true | none |
| 18.4 S_x | (1, t); (1, t, t²); (1, u², u³); non-homogeneous variant | ℂ² ∖ {0}; conic cone; gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0); variant contains (1, 1, 1), not (2, 2, 2) | definition excludes the wrong variant | none |
| 18.5(c) | identity case; ℙ¹ with the model (1, t, t²); dimension 0, V = (1, (X_1)), x = (1) | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³, b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)); degrees ee′ − 1 = 3; dimension 0: a = (Y_0^(e′), 0), b_0 = X_0^e works | true | none |
| 19.1 P_l | y = (1, ξ), Q = ((1, ξ), (0, 1)), c = 2, Λ = diag(1, 3) | P_l = 1; P_l(2y; ΛQ) = 2·3 = 6 | scaling law holds; all four quantities of the comparison scale by \|c\|²\|det Λ\|² | none |
| 19.2(a) | ℂ², trivial cover, g = y_0^d; r < 0 | (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; m(Φ_(δ,0)) − Φ_(δ,0)(centre) = −(2 − δ)·log(1 + R²) along (1, Rz); steps 4–6: m·Φ = j(log Gram + log\|X\|²) − E·log\|X\|² + r(log Gram + log\|X\|²) | true; constant depends on p only | none |
| 19.3(b) | K = k(t), x = (1, t) | sections at (3m, j): degree ≤ j − 3m; step 3: both sides multiplied by g(x)·Δ^(e+1+E), \|u\|^(2E) ≤ (M + 1)^(E−1)·Σ\|u_b\|^(2E) | true | none |
| (62) | ℂ², K = 0, δ = 2 (negative control); framed map (1, ξ) | constants are supersolutions iff δ < 2 + e^γ, so φ_min,2 = −∞; (W2) reads w ≤ A; w = −(2 − δ)ℓ + φ_min,δ; A = (1 + δ)·log B + γ needs 1 + δ ≥ 0 | true as stated; see C02 for the route | C02 |
| 21.1(a) | a = 1, τ = 1/2, E_1 = 3, m = 10; plane cubic; genus 2; K = k(t); h not homogeneous | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), 19 < 20; general: i ∈ [E_1 + 1, mτ + E_1 + 2), j_1 + 1 < m(a + 2τ), ν_m ≤ 2C′(a + 2)^(n−1)·τ·m^n < C_1·τ·m^n; cubic: dim H(3m, j) = 9(j − m) ≤ 9i; genus 2: a = 3d/(3d + 2); a non-homogeneous h with h(x) ≠ 0 cannot vanish on all of S_x (its components would lie in I_x) | true given the cited statements; hypothesis not vacuous | none |
| Theorem A | ℙ¹; plane cubic; n = 0, V = (1, (X_1)); smooth quartic | (1, z) is an entire curve; cubic cone has one; n = 0: m = 0, ω_0 = 1; quartic: genus 3 | consistent in every instance | none |
| Theorem B | ℙ¹ with any G ≠ 0; G = 1 | d_S ≡ 0 on ℂ² ∖ {0}, two non-proportional points off finitely many lines; G = 1: Δ = ∅ | consistent | none |

### The adversarial pass: declarations of `Suggested.lean`

All in `namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartIV`; `noncomputable section`.

| declaration | context (section variables in its type) | compared with | value / check | result |
|---|---|---|---|---|
| `ProjectiveVariety` (structure) | `(k) [Field k]` | base §1.1(a) | M = 1, I = (X_1 − X_0 − X_0²) fails `homogeneousComponent_mem` | agrees |
| instance `V.I.IsPrime` | `{k} [Field k]` | needed for `FractionRing` | — | needed, not padding |
| `ProjectiveVariety.functionField` | `{k} [Field k]` | base §1.1(a) | M = 1, I = (X_1): generators X_0/X_0 = 1, X_1/X_0 = 0 | agrees |
| `ProjectiveVariety.complexCone` | `{k} [Field k] [Algebra k ℂ]` | base §1.1(a) | I = 0, M = 1: ℂ² ∖ {0} | agrees |
| `HasNoEntireCurve` | `{N}` | base §1.2(b) | (1, z): 1·1 ≠ 0·1 | agrees |
| `HasChain` (inductive) | `{N}` | base §1.2(c) | length-0 chains end at multiples of p | agrees |
| `chainDist` | `{N}` | base §1.2(c) | lengths are ≥ 0, so `ENNReal.ofReal` loses nothing; no chain gives ⊤ | agrees |
| `IsHyperbolicModulo` | `{N}` | base §1.2(c); source's "for every ε a chain of length < ε" | equal to `chainDist = 0` | agrees |
| `PluricanonicalForm` | `(k K) [Field k] [Field K] [Algebra k K] (n m)` | base §1.3(d) | m = 0: K | agrees |
| `IsRegularForm` | same, `{n m}` | base §1.3(d); source's finite sums | closure of the generators = finite sums; empty sum 0 | agrees |
| `IsOfGeneralType` | `(k K) … (n)` | base §1.4(e) | n = 0, K algebraic: m = 0, ω = tprod of the empty family ≠ 0 | agrees |
| `IsModel` | `(k) {K} … {M}` | base §2.1 | (1, t) | agrees |
| `Cone` (structure) | `(N n)` | base §4.1 | y_1² in ℂ² fails `smooth` | agrees |
| `fsLength` | `{N}` | Conventions | π·Re H_y(V, V) = (\|y\|²\|V\|² − \|⟪V, y⟫\|²)/\|y\|⁴; e_1, e_2: 1; junk 0 at y = 0, never used | agrees |
| `Cone.pts` | `{N n}` | base §4.1 | — | agrees |
| `Cone.HasDerivativeBound` | `{N n}` | PartII §8.4(c) and its Lean form | same body as PartII's | agrees |
| `IsClosedHomogeneous` | `{N}` | 17.1(a) | unit sphere fails the third clause | agrees |
| `exists_fs_deriv_le_of_hasNoEntireCurve` | `{N} {S}` explicit | (59) | N = 0, 1; S = ∅ | true as typed |
| `Cone.HasLocalDerivativeBound` | `{N n}` | 18.1 | at y ∉ pts ∪ {0} it holds vacuously; used only at y ∈ pts | agrees |
| `modelPoints` | `(k) {K} [Field k] [Field K] [Algebra k K] [Algebra k ℂ] {M}` | 18.4 | (1, t, t²): conic cone | agrees |
| `isOfGeneralType_of_localDerivativeBounds` | all binders explicit | 21.1(a) | `hK`, `hx`, `hC`, `hh`, `hbd` = the five hypotheses | agrees |
| `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve`, `…_of_isHyperbolicModulo` | `{k} [Field k] [Algebra k ℂ]` (both occur in the types) | Theorems A, B | n = 0 allowed, as in the README | agree |

### Supplier citations

EntireCurvesAndGeneralType was read in the board's design of it (`packages/EntireCurvesAndGeneralType/design/README.md` at board commit 69b1681; there is no other text of it), EntireCurvesAndGeneralTypePartII at the head of its open pull request, EntireCurvesAndGeneralTypePartIII in its board package (board commit fce2b69). "Base" abbreviates EntireCurvesAndGeneralType in this table only.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1(a) | EntireCurvesAndGeneralType §1.1(a) | yes | yes | second bullet: scalar-stable, S(V) ∪ {0} closed |
| 17.1(a) | EntireCurvesAndGeneralType §4.2(a) | yes | yes | FS(cy; cV + ay) = FS(y; V) kept under label (a) |
| 17.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | FS(y; cV) = \|c\|²FS from the formula |
| 17.3 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log\|·\|²; y; V) = FS(y; V) |
| 17.4 | EntireCurvesAndGeneralType §1.2(b) | yes | yes | no entire curve |
| 17.4 | EntireCurvesAndGeneralType §3.2(c)(iii) | yes | yes | eventual form, as step 4 needs |
| 17.4 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | |
| 18.1 | EntireCurvesAndGeneralType §4.1 | yes | yes | cones, pts |
| 18.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound; invariance under scalars in its bullet |
| 18.2 | EntireCurvesAndGeneralType §4.1 | yes | yes | |
| 18.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | FS ≤ \|V\|²/\|y\|² |
| 18.2 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | |
| 18.3 | EntireCurvesAndGeneralType §1.2(c) | yes | yes | symmetry, triangle inequality, invariance under scalars |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(i) | yes | yes | compact unit slice |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | c·y ∈ pts |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | a frame through every point |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(v) | yes | yes | chart through a frame |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(vi) | yes | yes | local surjectivity up to scalars |
| 18.3 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | |
| 18.4 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | |
| 18.4 | EntireCurvesAndGeneralType §2.1 | yes | yes | models |
| 18.4 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | same point set |
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(iv) (Checks only) | yes | yes | dim T_y = n + 1 |
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(vii) (Checks only) | yes | yes | tangent space from the vanishing ideal |
| 18.5 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | third bullet |
| 18.5 | EntireCurvesAndGeneralType §2.1 | yes | yes | |
| 19.1 | EntireCurvesAndGeneralType §4.1 | yes | yes | frames |
| 19.1 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Gram(MB) = \|det M\|²Gram(B) |
| 19.1 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | T_(cy) = T_y |
| 19.1 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | every frame spans T_y |
| 19.1 | EntireCurvesAndGeneralType §6.5 | yes | yes | P_l(p), comparison constant |
| 19.2 | EntireCurvesAndGeneralType §3.1(b)(i) | yes | yes | Green formula |
| 19.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | |
| 19.2 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | |
| 19.2 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | |
| 19.2 | EntireCurvesAndGeneralType §4.5 | yes | yes | Φ; persistence near the closed disc in the route of (d)(iv) |
| 19.2 | EntireCurvesAndGeneralType §6.1 | yes | yes | |
| 19.2 | EntireCurvesAndGeneralType §6.5 | yes | yes | |
| 19.2 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | constant A independent of X, B: the route's constant depends on p only |
| 19.3 | EntireCurvesAndGeneralType §5.1 | yes | yes | common factor |
| 19.3 | EntireCurvesAndGeneralType §5.2 | yes | yes | sections at (E, j) |
| 19.3 | EntireCurvesAndGeneralType §6.1 | yes | yes | |
| 19.3 | EntireCurvesAndGeneralType §6.3 | yes | yes | every element is S(ξ, t)/h(ξ); relations are multiples of P |
| 19.3 | EntireCurvesAndGeneralType §6.4(e) | yes | yes | |
| 19.3 | EntireCurvesAndGeneralType §6.5 | yes | yes | adapted framed maps; see C04 for the example |
| 19.3 | EntireCurvesAndGeneralTypePartII §8.4 (Checks only) | yes | yes | levels 2 and 0 there; the other levels by the monotonicity bullet of §8.4(d) and the computation of 19.2 |
| 20.1 | EntireCurvesAndGeneralType §4.4 | yes | yes | (c): existence |
| 20.1 | EntireCurvesAndGeneralType §6.1 | yes | yes | branches |
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(i) | yes | yes | Z.pts ≠ ∅ |
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(iii) | yes | yes | a branch through every point |
| 20.1 | EntireCurvesAndGeneralType §6.5 | yes | yes | derivative condition along branches |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.2(b) | yes | yes | φ_min,δ |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.3 | yes | yes | (43)(i), (ii), n ≥ 1 |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | |
| 20.1 | EntireCurvesAndGeneralTypePartII §11.2 | yes | yes | (53) with δ ≥ 0, applied at δ′ > δ ≥ 0 |
| 20.1 | EntireCurvesAndGeneralTypePartIII §12.1 | yes | yes | class P, det ≥ c |
| 20.1 | EntireCurvesAndGeneralTypePartIII §12.6 | yes | yes | (58): n ≥ 1, D independent of the supersolution |
| 20.1 | EntireCurvesAndGeneralTypePartIII §16.1(b) | yes | yes | (ii) |
| 20.1 | EntireCurvesAndGeneralTypePartIII §16.6 (Checks only) | yes | yes | second Check there |
| 21.1 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | second bullet for n = 0 |
| 21.1 | EntireCurvesAndGeneralType §5.2 | yes | yes | |
| 21.1 | EntireCurvesAndGeneralType §5.3(b) | yes | yes | characteristic 0 |
| 21.1 | EntireCurvesAndGeneralType §5.4(c) | yes | yes | m > j ≥ 0 |
| 21.1 | EntireCurvesAndGeneralType §5.6(e) | yes | yes | n ≥ 1; (i) and (ii) |
| 21.1 | EntireCurvesAndGeneralType §6.5(h) | yes | yes | a model, not assumed smooth, with a cone on S_x |
| 21.1 | EntireCurvesAndGeneralType §6.5(i) | yes | yes | deg_t S_i < deg_t P, as (29) provides |
| 21.1 | EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | X_0 = Δ^e with e = 1; a ≥ 0; E ∈ ℕ; τ, E before m |
| 21.2 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | |
| 21.2 | EntireCurvesAndGeneralType §1.2(b) | yes | yes | |
| 21.2 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | |
| 21.2 | EntireCurvesAndGeneralType §2.1 | yes | yes | |
| 21.2 | EntireCurvesAndGeneralType §2.4(d) | yes | yes | characteristic 0 |
| 21.2 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | needs a smooth model and transcendence degree n |
| 21.3 | EntireCurvesAndGeneralType §1.2(c) | yes | yes | |
| 21.3 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | G ∉ I |
| 21.3 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | |
| 21.3 | EntireCurvesAndGeneralType §2.1 | yes | yes | |
| 21.3 | EntireCurvesAndGeneralType §2.4(d) | yes | yes | |
| 21.3 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | |

The Remark 21.4 was compared with the route labels of the three texts: the statements it marks T2 are T2 there (PartII (44), (45), (46), (48), (50) and (41) for k ≥ 2; the base's §§4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f), 3.2(c)(ii)).

### Source locators

Verified at the statement: 17.1(a), (59), 18.1 (step 60 conclusion), 18.2(a), 19.1, 19.2(a), (62) in AH/HyperbolicCones/Brody.lean (AAC26, that file's extraction lines 45–52, 54–58, 60–61, 80–85, 87–92; step 59 there has no clause D ≥ 0, which the README adds with a reason); 18.3(b) and the chain relation in Chain.lean (lines 15–30); 18.4, 18.5(c), 19.3(b), 21.1(a), Theorems A and B in Dominates.lean (lines 62–63, 68–75, 166–170, 179–182, 22–29; the theorems there have 0 < n, as the README says); the step numbers 59–63, 69, 81–85 as the fields of the structure in BirationalData.lean; the inputs of steps 81, 83, 84, 85 in HyperbolicFiniteCondition.lean (they are the statements the routes of 19.3, 21.1, 21.2, 21.3 use); the final theorems in IntegralFilter.lean (lines 185, 187); general type at all valuation rings containing k in P/BombieriLangHeights/GeneralTypeModels/IdealCondition.lean (line 24); 17.2's "64R² and 16" in SpaceEqBall.lean (lines 48–52) and 17.3's "upper bound N" in DifferentiableOnEqBall.lean (lines 77–82).

## Not verifiable

- The proof files named after the statements (BrodyCondition.lean, SpaceNeDeriv.lean, both SpaceMvPolynomial.lean files, MvPolynomialIsHomogeneousCondition.lean, HboundCompare.lean, HbmaxHcons.lean, FrameSpace.lean, EqnRoot.lean, AddSubOfLe.lean, CharZeroRingHom.lean, RelevantCoord.lean) were not opened: the routes of the README are its own and were checked as mathematics; that these files prove the steps was not checked.
- Two locators were not opened: the division by zeros "inside the proof of step 60" (17.1(d), which the README calls its own clause) and AH/LogGeneralType/IsLogGeneralType.lean (the scope sentence on the logarithmic variant).
- EntireCurvesAndGeneralType was read as a design under review, not as a roadmap; its section numbers and statements can still change. Citations were confirmed against that text only.
- The statements cited from Parts II and III ((53), (58), (29)) and from the base (§§5.4(c), 5.6(e), 6.5(h), 6.5(i), 4.7(g)) were taken as stated; their proofs are those roadmaps' and were not re-examined here.
- No Lean was elaborated in this pass; the comparison of types used the elaborated signatures supplied with the package.
- The sentence on BlochLandauAndSchottky was checked for its exclusions (Zalcman's lemma, the spherical derivative, Kobayashi hyperbolicity: its README lines 381–384); the description of its Ahlfors lemma and the sentence on GeometricFreyMazur were checked only by search (the Kobayashi metric occurs there inside one route, line 329).

## Source issues

- none

## For the human reviewers

- EntireCurvesAndGeneralType, cited by all 16 sections, is not on main, not an open pull request and not in the merge order: only its board design exists (commit 69b1681), whose review asked for changes.
- EntireCurvesAndGeneralTypePartIII is a board package under red team (not on main, no open pull request); (58) and (29) are cited from it.
- Theorems A and B (no entire curve, or hyperbolicity modulo a hypersurface section, implies general type) are, to my knowledge, an open conjecture of Lang in the refereed literature (no refereed text opened); their only source is AAC26.
- I found no error in this package's routes; they rest on the outlined (T2) statements of Parts I–III listed in the Remark 21.4, which this pass did not re-prove.
- Decision 1 was applied by source (the Alpöge–Anonymous–Claude repository, project 04, complex-analytic); a maintainer may confirm that it covers this project and not only arithmetic Gaussian geometry.
- Licence: seven declarations of `Suggested.lean` (`HasNoEntireCurve`, `IsClosedHomogeneous`, `HasChain`, `ProjectiveVariety`, `functionField`, `IsModel`, (59)) agree in body and binders with AAC26 (Brody.lean, Chain.lean, ProjVariety.lean), renamed. The manifest records Apache-2.0; its licence file was not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68aeb86c32f3c625b0045652d1fdd5323319a1c6", "job": "RT-EntireCurvesAndGeneralTypePartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
