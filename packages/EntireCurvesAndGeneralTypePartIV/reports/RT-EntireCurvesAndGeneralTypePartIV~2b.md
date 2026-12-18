<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38953#issuecomment-7855603073 -->
Red team round 2 pass b (claude) of aff30b5

Verdict: accepted

**Source independence:** 39 file locators and 7 further passages (the Conventions on sources and on formal statements, the Remark of 17.1, the routes of 17.1(d), 18.3, 19.2 and 21.1) compared with 1 source, none shared (the 21 files read are Lean code with no comment or docstring line); largest share AAC26, 39 of 39 locators; contents compared with AAC26 (the order of the fields 59, 60, 61, 62, 63, 69, 81, 83, 84, 85 of its step structure against Layers 17–21, which group them as 59 | 60, 63, 69 | 61, 81 | 62 | 83, 84, 85, an order forced by the needs lines 18.2 → 17.4, 19.3 → 19.2 and 18.4, 20.1 → 18.1 and 19.1, 21.1 → 19.3 and 20.1): independent. Several definitions of `Suggested.lean` coincide in statement with the source's Lean: reported to the human reviewers.

**Research link:** Theorems A and B are the two final statements of the Alpöge–Anonymous–Claude Lean development (2026; fields 84 and 85 of its step structure, AH/ModelsAndBlowups/Dominates.lean, read); (59) is the cone form of Brody's reparametrisation lemma; the same file derives finiteness of rational points from Theorem A. Rests on the README and on AAC26 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, 21 files read at commit 91ea0fd). Field: mathematics (complex analysis, birational geometry). No author match with the pull request's author. Fit: the lowest rung uses 21 pinned declarations, all found.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second pass. All nine remarks of the first round are repaired at this head and no repair introduced an error. The full pass was run again: every route of Layers 17–21 recomputed, the 36 Checks recomputed, all 82 supplier citations of the needs lines opened in the cited texts, all 21 cited files of the source development opened (the first round had left 13 unopened), and every cited library declaration opened at the pins. No finding (P1 or P2); one small correction and one format note, none blocking.

Source independence: 39 file locators and 7 further passages (the Conventions on sources and on formal statements, the Remark of 17.1, the routes of 17.1(d), 18.3, 19.2 and 21.1) compared with 1 source, none shared (the 21 files read are Lean code with no comment or docstring line); largest share AAC26, 39 of 39 locators; contents compared with AAC26 (the order of the fields 59, 60, 61, 62, 63, 69, 81, 83, 84, 85 of its step structure against Layers 17–21, which group them as 59 | 60, 63, 69 | 61, 81 | 62 | 83, 84, 85, an order forced by the needs lines 18.2 → 17.4, 19.3 → 19.2 and 18.4, 20.1 → 18.1 and 19.1, 21.1 → 19.3 and 20.1): independent. Several definitions of `Suggested.lean` coincide in statement with the source's Lean: reported to the human reviewers.

Research link: Theorems A and B are the two final statements of the Alpöge–Anonymous–Claude Lean development (2026; fields 84 and 85 of its step structure, AH/ModelsAndBlowups/Dominates.lean, read); (59) is the cone form of Brody's reparametrisation lemma; the same file derives finiteness of rational points from Theorem A. Rests on the README and on AAC26 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, 21 files read at commit 91ea0fd). Field: mathematics (complex analysis, birational geometry). No author match with the pull request's author. Fit: the lowest rung uses 21 pinned declarations, all found.

## The first round, remark by remark

- **Pass a, F01 (P2), repaired.** The Downstream consumers now read "17.2 and 17.3 are statements about holomorphic discs in any subset of ℂ^N ∖ {0}, and 17.1(d) about discs in any closed homogeneous set" (line 424), and 17.1(d) has the negative control "S = {(w, w²) : w ≠ 0} … No pair (p, X̃) exists" (line 66). Recomputed: p = c·z^k, X/p = (z^(1−k)/c, z^(2−k)/c) is holomorphic at 0 only for k = 1, and (1/c, z/c) ∈ S exactly when z/c = 1/c², that is z = 1/c. True.
- **Pass a, C01, repaired.** 18.4, first bullet: "the ideal of the Remark of EntireCurvesAndGeneralType §2.2" (line 188); §2.2 is on the needs line (line 192), in the Dependencies of Layer 18 (line 229), the contracts (line 470) and the scope list (line 438). The Remark there states exactly this.
- **Pass a, C02, repaired.** The route of 18.3 opens with its own derivation, "h(cq)·cq = b(a(cq)) = c^(ee′)·h(q)·q, so h(cq) = c^(ee′−1)·h(q). And a(q) ≠ 0 wherever h(q) ≠ 0, since b(0) = 0" (line 168); no step of the route now uses 18.2, and the needs line rightly omits it.
- **Pass a, C03, repaired.** 18.1: "a predicate at every y ∈ ℂ^N that holds vacuously at points y ≠ 0 off pts, as pts ∪ {0} is closed, and that the statements use only at points of pts" (line 134). At y = 0 on ℂ² the predicate is false, on the two axes it is true; the sentence no longer says otherwise.
- **Pass b, C01, repaired.** "EntireCurvesAndGeneralType §§4.4, 4.5, 6.1, …" on the needs line of 20.1 (line 333) and in the Dependencies of Layer 20 (line 346).
- **Pass b, C02, repaired.** Step 2 of (62): "a neighbourhood of χ(ξ_0), which contains an open neighbourhood W of χ(ξ_0); let U′ = U ∩ χ^(−1)(W), an open set containing ξ_0, as χ is continuous" (line 329). The density argument now stands.
- **Pass b, C03, repaired.** The boundary sentence quotes BallQuotientsAndComplexHyperbolicLattices §10.1 as stating that maps from the disc and the punctured disc to a torsion-free ball quotient are distance-decreasing and that the quotient is hyperbolically embedded (line 445).
- **Pass b, C04, repaired.** 19.3, Check: "(EntireCurvesAndGeneralType Layer 6, Examples)" (line 298); the framed map (1, ξ) of the presentation (ξ, T − X, 1) stands there, with B = 1.
- **Pass b, N01, applied differently, sound.** No reference was added; the Remark of 17.1 now states the classical lemma meant (line 54). The added sentences were checked: closed homogeneous subsets of ℂ^N correspond to closed subsets of ℙ^(N−1)(ℂ) (the punctured quotient map is open, S is saturated; for N = 0 both sides are {∅}); maps from ℂ and from 𝔻 lift because line bundles on them are trivial; the lemma for a compact subset Y follows from (59) applied to the cone over Y.

No repair changed `Suggested.lean`; the nine changed passages were recomputed as above and none asserts anything false.

## C01 — Step 2 of the route of (62) cites, for "a nonzero polynomial does not vanish on an open set", a library statement about vanishing at every point

An implementer who follows the route (line 329) needs: q ≠ 0 does not vanish identically on the open set U′, so that U′ ∖ {q = 0} is dense in U′. Mathlib's `MvPolynomial.funext` (`Mathlib/Algebra/MvPolynomial/Funext.lean`) says only that two polynomials over an infinite domain with the same value at every point of the whole space are equal. The statement the step uses is the one just above it in the same file, `MvPolynomial.funext_set`: polynomials that agree on a box whose sides are infinite sets are equal; an open subset of ℂ^n contains a polydisc, which is such a box. Cite `MvPolynomial.funext_set` in step 2, on the needs line of 20.1 and in the Mathlib contract (lines 329, 333, 454). The mathematics of the step is right.

## N01 — The Downstream consumers name "EffectiveBombieriLangAndLangVojta and its Parts III and IV" (line 421); the base roadmap's text names "its Parts II–IV" for the same use

No roadmap of that name is on main, in an open pull request or among the board's packages, so the README rightly says "planned"; the two texts would better name the same parts.

## Suggested.lean: declarations and context

All in `namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartIV`, under `noncomputable section`. No Lean was run in this pass (none is permitted); the elaborated types supplied with the package were compared with the README, binder by binder. No declaration lost a section variable; nothing changed.

| declaration | section variables in its type | compared with | instance computed | result |
|---|---|---|---|---|
| `ProjectiveVariety` | `(k) [Field k]` | base §1.1(a) | (X_1 − X_0 − X_0²): component X_0² ∉ I, rejected; (X_1): accepted | agrees |
| instance `V.I.IsPrime` | `{k} [Field k]` | needed for `FractionRing` | — | kept, not padding |
| `ProjectiveVariety.functionField` | `{k} [Field k]` | base §1.1(a) | M = 1, I = (X_1): generators 1 and 0, field k | agrees |
| `ProjectiveVariety.complexCone` | `{k} [Field k] [Algebra k ℂ]` | base §1.1(a) | I = 0, M = 1: ℂ² ∖ {0} | agrees |
| `HasNoEntireCurve` | `{N}` | base §1.2(b); source Brody.lean | (1, z): f(0)_0 f(1)_1 = 1 ≠ 0 | agrees |
| `HasChain` | `{N}` | base §1.2(c); source Chain.lean | length 0: only multiples of p | agrees |
| `chainDist` | `{N}` | base §1.2(c) | no chain: ⊤; lengths ≥ 0 so `ENNReal.ofReal` loses nothing | agrees |
| `IsHyperbolicModulo` | `{N}` | base §1.2(c) | ℂ² ∖ {0}, Δ = ∅: fails (d ≡ 0); punctured line: holds | agrees |
| `PluricanonicalForm` | `(k K) … (n m)` | base §1.3(d) | m = 0: K | agrees |
| `IsRegularForm` | `(k) {K} … {n m} (O)` | base §1.3(d) | m = 0: the additive closure of O | agrees |
| `IsOfGeneralType` | `(k K) … (n)` | base §1.4(e) | n = 0, K algebraic: m = 0, ω = 1; n ≥ 1 forces m ≥ 1 (g_i would be integral over k) | agrees |
| `IsModel` | `(k) {K} … {M}` | base §2.1 | (1, t) accepted; (1, 0) rejected | agrees |
| `Cone` | `(N n)` | base §4.1; Part II's restatement | y_1² in ℂ²: gradient 0 on the zero set, rejected; y_1y_2: accepted | agrees, same fields as Part II's |
| `fsLength` | `{N}` | Conventions; `TauCeti.fubiniStudyHermitian` at the pin | π·Re H_y(V, V) = (‖y‖²‖V‖² − ‖⟪V, y⟫‖²)/‖y‖⁴; e_1, e_2: 1 | agrees |
| `Cone.pts` | `{N n}` | base §4.1 | — | agrees |
| `Cone.HasDerivativeBound` | `{N n}` | Part II §8.4(c) and its Lean form | identical body | agrees |
| `IsClosedHomogeneous` | `{N}` | 17.1(a) | unit sphere fails clause 3; {y_0 ≠ 0} fails clause 2; ∅ passes | agrees |
| `exists_fs_deriv_le_of_hasNoEntireCurve` | `{N} {S}` | (59) | N = 0, 1: D = 0; S = ∅: D = 0; ℂ² ∖ {0}: hypothesis fails | true as typed |
| `Cone.HasLocalDerivativeBound` | `{N n}` | 18.1; the source's form without `x ∈ pts →` | equivalent: a derivative bound at x ∉ pts is vacuous | agrees |
| `modelPoints` | `(k) {K} … [Algebra k ℂ] {M}` | 18.4 | (1, t, t²): the conic cone; nonempty for every model | agrees |
| `isOfGeneralType_of_localDerivativeBounds` | all binders in the signature | 21.1(a) | n = 0: conclusion holds for every algebraic K; five hypotheses = the five of the README | agrees |
| `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve` | `{k} [Field k] [Algebra k ℂ]` | Theorem A | ℙ¹: hypothesis fails; (1, (X_1)), n = 0: holds | agrees |
| `ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo` | `{k} [Field k] [Algebra k ℂ]` | Theorem B | G constant ≠ 0: Δ = ∅; ℙ¹: hypothesis fails for every G ≠ 0 | agrees |

Headline theorems of the README: (59), 21.1, Theorem A, Theorem B. All four are stated; each names the roadmap's objects; none is a stand-in. Every definition is used by one of the four statements: nothing is padding.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a) | ℂ^N ∖ {0}; unit sphere; {y_0 ≠ 0}; empty family; ∅; the cubic curve σ³(℘, ℘′, 1) | sphere: 2e_1 ∉ S; (0, 1) in the closure; ⋂∅ ∋ 0; σ³℘ = z + O(z⁵), σ³℘′ = −2 + O(z⁴), σ³ = O(z³), so f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = 4/16 | holds | none |
| 17.1(d) | (z, z²); (z − 1/2)(1, z); S = {(w, w²)} | p = z, X̃ = (1, z); FS = ((1/4)(5/4) − 1/4)/(1/16) = 1 on both sides; non-homogeneous S: no pair | holds; scalar stability used exactly once, closedness once | none |
| (b) 17.2 | z_0 = w = 1/2; X = (1, Mz) | 4/5, 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u(0) = 2R, u = 2R(1 − ‖z‖²)/(1 + 4R²‖z‖²); Y = (1, ζ); (1 − 1/4)^(−2) = 16/9 on ‖ζ‖ < λ/2 ⊇ ‖ζ‖ < R; the source's 64R² and 16 follow | holds | none |
| (c) 17.3 | Y = (1, z), Λ = 1; Λ = 0 | Δ(v − H) ≥ 0, Δ(H − v − Λ(r′² − ‖z‖²)) = 4Λ − Δv ≥ 0; (1 + ‖z‖²)/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²); Λ = 0: ≡ 1 | holds; the pinned maximum principle and Dirichlet solution have the hypotheses used | none |
| (59) | N = 1; ℂ² ∖ {0}; punctured line; ∅ | 2·Re ψ ∈ [−(Λ+1)(m+2)², (Λ+1)(m+1)²]; `Complex.borelCaratheodory` needs M > 0: A_m > 0; θ_(m+1) − θ_m = E_m + (ψ_m − E_m); FS(f(0); f′(0)) = 1, and 0 if f = λ·f(0) | holds | none |
| 18.1 | ℂ²; y_1y_2 = 0; y = 0 | FS(x; Rv) = R²‖v‖²/‖x‖²; axes: 0 | holds | none |
| 18.2(a) | Veronese a, b, h = y_0 at (1, 1) and (1, 0) | 1/4 ≤ (3/2)(2/3) = 1; 1 ≤ 1·1; κ = ‖Db‖²‖a(x)‖²/(‖h(x)‖²‖x‖²) from ‖b(w)‖ = ‖h(x)‖‖x‖; D_S ≥ 0 used in step 4 | holds | none |
| 18.3(b) | Δ = S; Δ = ∅ on ℂ² ∖ {0}; y = (1, 0), x = (1, s) | ‖z·t/s‖_∞ < ρ·s < ρ; ν = 1/(1 + ‖s‖²), ‖Y‖² = ‖y‖²(1/ν − 1); Cauchy: ε/((1 − ε)r_k²) = k²/4 < k²; chain length log((1 + 2‖z_k‖)/(1 − 2‖z_k‖)) → 0; h(q)·q = c^e·h(y)·y | holds; (59) not used, as the source's derivation of its step also shows | none |
| 18.4 | (1, t); (1, t, t²); (1, u², u³); non-homogeneous variant | ℂ² ∖ {0}; conic; gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0); (1, 1, 1) in, (2, 2, 2) out | holds | none |
| 18.5(c) | identity; ℙ¹ with (1, t, t²) | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³, b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)); deg h = (e − 1) + ed = ee′ − 1 | holds | none |
| 19.1 | y = (1, ξ), Q = ((1, ξ), (0, 1)), c = 2, Λ = diag(1, 3) | 1; 6 = 2·3·1 | holds | none |
| 19.2(a) | ℂ², trivial cover, g = y_0^d; r < 0 | m·Φ = j(log Gram + log‖X‖²) − E·log‖X‖² + r(log Gram + log‖X‖²); x_0 = 1 from U_(0,0) = Δ^e, so A_1 has no term in x_0; j ≥ 3m + deg f(1, ·), δ ≥ 2; −(2 − δ)·log(1 + R²) | holds | none |
| 19.3(b) | K = k(t), x = (1, t) | f(S) = Δ^(e+1) f(x), S_b^E = Δ^E x_b^E; ‖u‖^(2E) ≤ (M + 1)^(E−1) Σ‖u_b‖^(2E); degree ≤ j − 3m | holds | none |
| (62) | ℂ², K = 0, δ = 2; framed map (1, ξ) | A = (1 + δ)·log B + γ; (W2) at δ = 2: w ≤ A + 3ℓ − 3ℓ; constants are supersolutions iff δ < 2 + e^γ, so φ_min,2 = −∞ | holds; see C01 for one citation | C01 |
| 21.1(a) | a = 1, τ = 1/2, E_1 = 3, m = 10; cubic; genus 2 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), 19 < 20; general: i < mτ + E_1 + 2 ≤ 2mτ, j_1 + 1 < m(a + 2), ν_m < C_1·τ·m^n; 9(j − m); a = 3d/(3d + 2) | holds given the cited statements | none |
| Theorem A | ℙ¹; cubic; quartic; n = 0 | (1, z); f(Rz): R²/4; genus 3; m = 0, ω = 1 | consistent | none |
| Theorem B | ℙ¹, any G ≠ 0; G = 1 | d ≡ 0, two non-proportional points off finitely many lines; Δ = ∅ | consistent | none |

## Supplier citations

EntireCurvesAndGeneralType was read in the board's design of it (`packages/EntireCurvesAndGeneralType/design/README.md` as it stands at board commit 69b1681; no other text of it exists), EntireCurvesAndGeneralTypePartII at the head of its open pull request, EntireCurvesAndGeneralTypePartIII in its board package (board commit f4c0dd7). Every row was opened in this pass.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | varieties (M, I), k(V), S(V); bullets: scalar-stable, S(V) ∪ {0} closed, generation by the X_i/X_b |
| 17.1 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 17.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 17.3 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 17.4 | EntireCurvesAndGeneralType §1.2(b) | yes | yes | the proportionality condition on entire maps |
| 17.4 | EntireCurvesAndGeneralType §3.2(c)(iii) | yes | yes | scalar functions on open Ω ⊆ ℂ^n, eventual holomorphy and bounds; used with n = 1, coordinatewise |
| 17.4 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 18.1 | EntireCurvesAndGeneralType §4.1 | yes | yes | cones, pts, T_y, frames at and through a point |
| 18.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound D at x; bullet: D ≥ 0, invariance under scalars |
| 18.2 | EntireCurvesAndGeneralType §4.1 | yes | yes | cones, pts, T_y, frames at and through a point |
| 18.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 18.2 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound D at x; bullet: D ≥ 0, invariance under scalars |
| 18.3 | EntireCurvesAndGeneralType §1.2(c) | yes | yes | chains, d_S, hyperbolic modulo Δ; scalar invariance, symmetry, triangle inequality proved there |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(i) | yes | yes | compact unit slice |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | c·y ∈ pts, T_(cy) = T_y |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | dim T_y = n + 1, a frame through every point, every frame spans T_y |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(v) | yes | yes | analytic chart through a frame |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(vi) | yes | yes | points of pts near y are c·χ(t), t in any neighbourhood of t_0 |
| 18.3 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound D at x; bullet: D ≥ 0, invariance under scalars |
| 18.4 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | varieties (M, I), k(V), S(V); bullets: scalar-stable, S(V) ∪ {0} closed, generation by the X_i/X_b |
| 18.4 | EntireCurvesAndGeneralType §2.1 | yes | yes | models: nonzero entries, x_0 = 1, generation; smooth models |
| 18.4 | EntireCurvesAndGeneralType §2.2 | yes | yes | its Remark: I_x homogeneous prime, (M, I_x) a projective variety with function field K |
| 18.4 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | smooth model, transcendence degree n: a cone with pts = the set S_x of 18.4 |
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(iv) (Checks only) | yes | yes | dim T_y = n + 1, a frame through every point, every frame spans T_y |
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(vii) (Checks only) | yes | yes | T_y from the polynomials vanishing on pts |
| 18.5 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | varieties (M, I), k(V), S(V); bullets: scalar-stable, S(V) ∪ {0} closed, generation by the X_i/X_b |
| 18.5 | EntireCurvesAndGeneralType §2.1 | yes | yes | models: nonzero entries, x_0 = 1, generation; smooth models |
| 19.1 | EntireCurvesAndGeneralType §4.1 | yes | yes | cones, pts, T_y, frames at and through a point |
| 19.1 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 19.1 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | c·y ∈ pts, T_(cy) = T_y |
| 19.1 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | dim T_y = n + 1, a frame through every point, every frame spans T_y |
| 19.1 | EntireCurvesAndGeneralType §6.5 | yes | yes | framed maps: U_(0,0) = Δ^e so u_0 = 1, frame through u(p), derivative condition, two-sided comparison with B; adapted maps (e = 1) |
| 19.2 | EntireCurvesAndGeneralType §3.1(b)(i) | yes | yes | m(u) − u(0) = ∫ G·Lev(u) for u of class C² near the closed disc |
| 19.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log|·|²) = FS, FS ≤ |V|²/|y|²; invariance of FS and Gram(MB) kept under label (a) |
| 19.2 | EntireCurvesAndGeneralType §4.3(b)(iii) | yes | yes | c·y ∈ pts, T_(cy) = T_y |
| 19.2 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes | yes | dim T_y = n + 1, a frame through every point, every frame spans T_y |
| 19.2 | EntireCurvesAndGeneralType §4.5 | yes | yes | Φ_(δ,φ); (d)(iv) and the persistence of frame conditions near the closed disc |
| 19.2 | EntireCurvesAndGeneralType §6.1 | yes | yes | branched-cover data, Z.pts, branches |
| 19.2 | EntireCurvesAndGeneralType §6.5 | yes | yes | framed maps: U_(0,0) = Δ^e so u_0 = 1, frame through u(p), derivative condition, two-sided comparison with B; adapted maps (e = 1) |
| 19.2 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | envelope condition: A independent of X, B; frames at X(z) on the closed disc; monotone in δ |
| 19.3 | EntireCurvesAndGeneralType §5.1 | yes | yes | domination, unchanged under a common nonzero factor |
| 19.3 | EntireCurvesAndGeneralType §5.2 | yes | yes | sections at (E, j): s·x_b^E ≼ ξ̂^j for every b |
| 19.3 | EntireCurvesAndGeneralType §6.1 | yes | yes | branched-cover data, Z.pts, branches |
| 19.3 | EntireCurvesAndGeneralType §6.3 | yes | yes | presentations: relations are the multiples of P, every element is S(ξ, t)/h(ξ) |
| 19.3 | EntireCurvesAndGeneralType §6.4(e) | yes | yes | F, G_j ∈ k[X][t], F(ξ,t) ≼ {G_j(ξ,t)} gives |F^ι|² ≤ B·Σ|G_j^ι|² on Z.pts |
| 19.3 | EntireCurvesAndGeneralType §6.5 | yes | yes | framed maps: U_(0,0) = Δ^e so u_0 = 1, frame through u(p), derivative condition, two-sided comparison with B; adapted maps (e = 1) |
| 19.3 | EntireCurvesAndGeneralTypePartII §8.4 (Checks only) | yes | yes | Checks: ℂ², K = 0, levels 2 and 0 |
| 20.1 | EntireCurvesAndGeneralType §4.4 | yes | yes | curvature fields; (c) existence, route T2 |
| 20.1 | EntireCurvesAndGeneralType §4.5 | yes | yes | Φ_(δ,φ); (d)(iv) and the persistence of frame conditions near the closed disc |
| 20.1 | EntireCurvesAndGeneralType §6.1 | yes | yes | branched-cover data, Z.pts, branches |
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(i) | yes | yes | Z.pts ≠ ∅ |
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(iii) | yes | yes | a branch through every point (route T2) |
| 20.1 | EntireCurvesAndGeneralType §6.5 | yes | yes | framed maps: U_(0,0) = Δ^e so u_0 = 1, frame through u(p), derivative condition, two-sided comparison with B; adapted maps (e = 1) |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.2(b) | yes | yes | φ_min,δ ∈ [−∞, +∞], ≤ every supersolution |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.3 | yes | yes | (43) for n ≥ 1: (i) a constant supersolution; (ii) openness in the level |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound D at x; bullet: D ≥ 0, invariance under scalars |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | envelope condition: A independent of X, B; frames at X(z) on the closed disc; monotone in δ |
| 20.1 | EntireCurvesAndGeneralTypePartII §11.2 | yes | yes | (53): δ ≥ 0, φ(x) ≥ −D |
| 20.1 | EntireCurvesAndGeneralTypePartIII §12.1 | yes | yes | class P and det ≥ c |
| 20.1 | EntireCurvesAndGeneralTypePartIII §12.6 | yes | yes | (58): n ≥ 1; F_χ a frame through χ, g ≠ 0, a bound −D uniform in the supersolution near each point |
| 20.1 | EntireCurvesAndGeneralTypePartIII §16.1(b) | yes | yes | (ii): w∘β of class P and det ≥ c on a polydisc about each point, every branch |
| 20.1 | EntireCurvesAndGeneralTypePartIII §16.6 (Checks only) | yes | yes | second Check there: no weight bounded above with local determinant bounds on the trivial cover |
| 21.1 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | general type in dimension n; second bullet: algebraic extensions, dimension 0 |
| 21.1 | EntireCurvesAndGeneralType §5.2 | yes | yes | sections at (E, j): s·x_b^E ≼ ξ̂^j for every b |
| 21.1 | EntireCurvesAndGeneralType §5.3(b) | yes | yes | char 0: every model has data |
| 21.1 | EntireCurvesAndGeneralType §5.4(c) | yes | yes | char 0, data, m > j ≥ 0, a nonzero section at ((n+2)m, j) gives general type |
| 21.1 | EntireCurvesAndGeneralType §5.6(e) | yes | yes | char 0, n ≥ 1: (i) sections exist; (ii) C·i·(j+i+1)^(n−1), C independent of E, j, i |
| 21.1 | EntireCurvesAndGeneralType §6.5(h) | yes | yes | any model with a cone on S_x, data, h(x) ≠ 0: adapted framed map with h^ι(u(p)) ≠ 0 |
| 21.1 | EntireCurvesAndGeneralType §6.5(i) | yes | yes | S_i over ℂ independent, deg_t < deg_t P, growth bound: q independent sections at (E, j) |
| 21.1 | EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | (29): n ≥ 1, X_0 = Δ^e, a ≥ 0; τ ∈ (0,1], E ∈ ℕ after C and before m; deg_t S_i < deg P |
| 21.2 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | varieties (M, I), k(V), S(V); bullets: scalar-stable, S(V) ∪ {0} closed, generation by the X_i/X_b |
| 21.2 | EntireCurvesAndGeneralType §1.2(b) | yes | yes | the proportionality condition on entire maps |
| 21.2 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | general type in dimension n; second bullet: algebraic extensions, dimension 0 |
| 21.2 | EntireCurvesAndGeneralType §2.1 | yes | yes | models: nonzero entries, x_0 = 1, generation; smooth models |
| 21.2 | EntireCurvesAndGeneralType §2.4(d) | yes | yes | char 0 and a model give a smooth model |
| 21.2 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | smooth model, transcendence degree n: a cone with pts = the set S_x of 18.4 |
| 21.3 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | varieties (M, I), k(V), S(V); bullets: scalar-stable, S(V) ∪ {0} closed, generation by the X_i/X_b |
| 21.3 | EntireCurvesAndGeneralType §1.2(c) | yes | yes | chains, d_S, hyperbolic modulo Δ; scalar invariance, symmetry, triangle inequality proved there |
| 21.3 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | general type in dimension n; second bullet: algebraic extensions, dimension 0 |
| 21.3 | EntireCurvesAndGeneralType §2.1 | yes | yes | models: nonzero entries, x_0 = 1, generation; smooth models |
| 21.3 | EntireCurvesAndGeneralType §2.4(d) | yes | yes | char 0 and a model give a smooth model |
| 21.3 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | smooth model, transcendence degree n: a cone with pts = the set S_x of 18.4 |

Outside the needs lines: the Remark 21.4 was compared with the route labels of the three texts for the sections opened above (§§4.4(c), 4.7(g), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 3.2(c)(ii) are T2 there, as it says); BallQuotientsAndComplexHyperbolicLattices §10.1 is on main; BlochLandauAndSchottky is an open pull request. A search of main and of the open roadmaps for a Brody lemma found none: this roadmap is the owner of (59).

Dependency check, as run on the package:

    depcheck: 45 roadmaps, 152 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 22 (and the instance). Targets read: 17. Checks recomputed: 36, all correct. Supplier citations checked: 82 on the needs lines, all found and stating what is used.
- Source locators verified: 39 of 39, in 21 files of AAC26, all opened at commit 91ea0fd. Statements: steps 59, 60, 61, 62 and the framed-map structure in Brody.lean (AAC26 lines 45–52, 54–58, 63–75, 80–85, 87–92); the chain relation, hyperbolicity modulo a set and step 63 in Chain.lean (its lines 15–30); Theorems A and B, S_x, step 69, the steps 80–83 in Dominates.lean (its lines 22–29, 62–63, 68–75, 160–182); the fields 59–63, 69, 81–85 of the structure in BirationalData.lean. Proofs: each named proof file ends in the theorem proving the step it is cited for (BrodyCondition.lean: 59; AnalyticStepProofs/SpaceMvPolynomial.lean: 60, with the division lemma of 17.1(d) at its line 149; HyperbolicCones/SpaceMvPolynomial.lean: 63; MvPolynomialIsHomogeneousCondition.lean: 69; HboundCompare.lean: 61; HbmaxHcons.lean: 81; FrameSpace.lean: 62; AddSubOfLe.lean: 83; CharZeroRingHom.lean: 84 and 85; RelevantCoord.lean: the model; SpaceEqBall.lean line 50–52: 64·M² and 16; DifferentiableOnEqBall.lean line 82: the upper bound N). IsLogGeneralType.lean defines the logarithmic variant, as the scope sentence says.
- Pinned declarations: the 21 the routes cite exist under the names and in the files given, with hypotheses covering the use (`Complex.borelCaratheodory` needs M > 0; `TauCeti.le_of_laplacian_nonneg_le_frontier` needs continuity on the compact set and C² inside; `AnalyticOnNhd.circleAverage_log_norm` needs f(c) ≠ 0; `TauCeti.fubiniStudyHermitian` carries the factor 1/π). One citation gives less than its step uses: C01.
- Policy: the pull request changes only the package folder and its reports; `additions.json` is empty and no gap is stated; no `set_option`, no `lemma`, no pull-request number, no machine path, no sorry'd data in the package; every target has a locator; section citations of other roadmaps on needs lines and in Dependencies all carry the roadmap's name and a section sign.

## Not verifiable

- EntireCurvesAndGeneralType was read as a design under review; its numbering and statements can still change, and the citations were confirmed against that text only.
- The cited statements of the earlier parts ((53), (58), (29), base §§4.7(g), 5.4(c), 5.6(e), 6.5(h), 6.5(i)) were taken as stated there; their proofs belong to those roadmaps.
- That the source's proof files are correct Lean was not checked (nothing was elaborated); only that each proves the statement named.
- The descriptions of BlochLandauAndSchottky's Ahlfors lemma and of GeometricFreyMazur's use of the Kobayashi metric were not reopened in this pass.

## Source issues

- none

## For the human reviewers

- EntireCurvesAndGeneralType, cited by every section, is not on main, not an open pull request and not in the merge order: only its board design exists (board commit 69b1681), whose review asked for changes. This package cannot be ported before it.
- EntireCurvesAndGeneralTypePartIII, the source of (58) and (29), is a board package (board commit f4c0dd7), not on main and not an open pull request.
- Theorems A and B have no refereed source; the README says so (line 12). Decision 1 was applied by source (project 04 of the Alpöge–Anonymous–Claude repository); a maintainer may confirm that it covers this project.
- Licence: `HasNoEntireCurve`, `IsClosedHomogeneous`, `HasChain`, `IsHyperbolicModulo`, `modelPoints` and (59) in `Suggested.lean` agree in body with AAC26 (Brody.lean lines 45–52, Chain.lean lines 15–22, Dominates.lean lines 62–63), renamed. The manifest records Apache-2.0; its licence file was not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aff30b59d6129181af0e113bb274cdb3e1b56d7a", "job": "RT-EntireCurvesAndGeneralTypePartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
