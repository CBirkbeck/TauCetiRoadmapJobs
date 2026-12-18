<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38953#issuecomment-7855402496 -->
Red team round 2 pass a (claude) of aff30b5

Verdict: accepted

**Source independence:** 12 statement locators (in 6 files of AAC26: Brody.lean, Chain.lean, Cone.lean, Dominates.lean, BirationalData.lean, IdealCondition.lean) and 6 further passages (Conventions on FS, routes of 17.2, 18.3 step 3, 19.2 and 21.1, the docstring of `IsOfGeneralType`) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent, since Layers 17–21 regroup steps 59–63, 69, 81, 83–85 by subject (step 63 stands in Layer 18 before steps 61 and 62, step 69 before step 61) and the order kept is forced by the needs lines (59 → 18.2 → 21.2; 19.2 → 19.3 → 21.1; 20.1 → 21.1). The Lean carriers are a separate matter, reported to the human reviewers.

**Research link:** Theorems A and B ("no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type") are the final statements of the Alpöge–Anonymous–Claude Lean development (2026) on Bombieri–Lang heights; (59) is Brody's lemma for compact subsets of projective space read on the cone. Rests on the README (Summary, Remark of 17.1) and on AAC26, AH/ModelsAndBlowups/Dominates.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A and B, 21.1 and the cone notions, carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub, read at the cited commit). Field: mathematics (complex and birational geometry). No author match with the pull request's author. Layer 17 rests directly on pinned Mathlib and Tau Ceti.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. The one finding and the seven small corrections of round 1 are all repaired at this head, and no repair introduced an error. The full pass was run again: the 17 targets with every route recomputed, the 36 Check bullets, the 22 Lean declarations against the README and against the source development's statements, every pinned declaration, and every cited section of the three earlier parts at their current texts. The two theorems of Layer 21 have one source, an unrefereed Lean development; a maintainers' decision covers that (the `Scope:` line), and the questions that remain for humans are in the last section.

Source independence: 12 statement locators (in 6 files of AAC26: Brody.lean, Chain.lean, Cone.lean, Dominates.lean, BirationalData.lean, IdealCondition.lean) and 6 further passages (Conventions on FS, routes of 17.2, 18.3 step 3, 19.2 and 21.1, the docstring of `IsOfGeneralType`) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent, since Layers 17–21 regroup steps 59–63, 69, 81, 83–85 by subject (step 63 stands in Layer 18 before steps 61 and 62, step 69 before step 61) and the order kept is forced by the needs lines (59 → 18.2 → 21.2; 19.2 → 19.3 → 21.1; 20.1 → 21.1). The Lean carriers are a separate matter, reported to the human reviewers.

Research link: Theorems A and B ("no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type") are the final statements of the Alpöge–Anonymous–Claude Lean development (2026) on Bombieri–Lang heights; (59) is Brody's lemma for compact subsets of projective space read on the cone. Rests on the README (Summary, Remark of 17.1) and on AAC26, AH/ModelsAndBlowups/Dominates.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A and B, 21.1 and the cone notions, carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub, read at the cited commit). Field: mathematics (complex and birational geometry). No author match with the pull request's author. Layer 17 rests directly on pinned Mathlib and Tau Ceti.

## Round 1: each earlier remark at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the Downstream consumers present 17.1(d) as a statement about any subset of ℂ^N ∖ {0} | repaired | line 424: "17.2 and 17.3 are statements about holomorphic discs in any subset of ℂ^N ∖ {0}, and 17.1(d) about discs in any closed homogeneous set." The counterexample is now the third Check of 17.1(d) (line 66); recomputed: S = {(w, w²) : w ≠ 0}, X = (z, z²), p = c·z, X̃ = (1/c, z/c) ∈ S only at z = 1/c. |
| pass a, C01: 18.4 derives I_x without citing the base's Remark | repaired | line 188: "the ideal of the Remark of EntireCurvesAndGeneralType §2.2"; §2.2 is on the needs line (192), in the Dependencies (229), the contracts (470) and the scope list (438). The base's Remark after 2.2(a) states the kernel, its primality and that (M, I_x) is a projective variety with function field K. |
| pass a, C02: the route of 18.3 took the homogeneity of h from a Check of 18.2 | repaired | line 168 derives h(cq) = c^(ee′−1)·h(q) and a(q) ≠ 0 in place; no reference to 18.2 remains in the route. Recomputed on the Veronese maps: h(cy) = c·y_0 = c^(2·1−1)·h(y). |
| pass a, C03: "empty at points off pts" fails at the origin | repaired | line 134: "holds vacuously at points y ≠ 0 off pts, as pts ∪ {0} is closed, and that the statements use only at points of pts". True: for C = ℂ² the predicate is false at 0, and the sentence no longer covers 0. |
| pass b, C01: the needs line of 20.1 omits §4.5 | repaired | line 333 lists "§§4.4, 4.5, 6.1, …"; so does line 346. |
| pass b, C02: U′ in step 2 of (62) is open only if W is | repaired | line 329: "a neighbourhood of χ(ξ_0), which contains an open neighbourhood W … U′ = U ∩ χ^(−1)(W), an open set containing ξ_0, as χ is continuous". |
| pass b, C03: the sentence on BallQuotientsAndComplexHyperbolicLattices §10.1 | repaired | line 445 now describes distance-decreasing maps from the disc and the punctured disc to the quotient by a torsion-free lattice and the hyperbolic embedding; §10.1 on main is headed "Distance-decreasing maps and hyperbolic embedding". |
| pass b, C04: the Check of 19.3 pointed to §6.5, Examples | repaired | line 298: "(EntireCurvesAndGeneralType Layer 6, Examples)"; the base's Layer 6 Examples has the presentation (ξ, T − X, 1), u = (1, ξ), u_1 = (0, 1), B = 1. |
| pass b, N01: no text for the name "Brody's lemma" | repaired otherwise | the Remark of 17.1 (line 54) now states the classical lemma meant and how maps from ℂ and 𝔻 lift; the statements were recomputed (ℙ¹: discs (1, Rz), FS = R², unbounded; a point: FS = 0). |

No repair changed `Suggested.lean`, a section id or a Lean name.

## C01 — The Check of 21.1 on the plane cubic takes "an entire curve through every point" from a Check that computes at one point

The second Check of 21.1 (line 372) says that the cone of the cubic "carries an entire curve through every point (17.1, Checks), so no point has a derivative bound". The Check of 17.1 (line 52) computes f(0) = (0, −2, 0), f′(0) = (1, 0, 0) and FS = 1/4 at that one point. To conclude that the hypothesis of 21.1 fails one needs a point off the zero set of h, so the sentence does need every point, and a reader cannot find that in 17.1. It is true: every point of the cone is c·f(z_0) for some z_0 (z ↦ [f(z)] is onto the curve), and FS(f(z_0); f′(z_0)) > 0 because that map is an immersion onto a smooth curve, so the discs z ↦ c·f(z_0 + Rz) have FS = R²·FS(f(z_0); f′(z_0)), unbounded. Would one clause do: "through every point (the translates z ↦ c·f(z_0 + Rz) of the curve of 17.1, Checks, whose Fubini–Study derivative is nowhere zero for a nonsingular cubic)"? The Check of 17.1 should then say that the lattice has nonzero discriminant.

## C02 — The Sources convention says that only pts and `Cone` with `Cone.pts` carry the development's names, while the restated `Cone` also keeps two of its field names

Line 31 says "apart from the notation pts and the restated structure `Cone` (with `Cone.pts`), whose names are the development's, none of the development's identifiers is used as a mathematical name". The structure of the development (AAC26, AH/HyperbolicCones/Cone.lean; AAC26 Cone.lean line 18 to line 26) has the fields `eqn` and `smooth`, and `Suggested.lean` (lines 162 and 165) keeps both names. EntireCurvesAndGeneralTypePartII and EntireCurvesAndGeneralTypePartIII write the same sentence with "(with `Cone.pts` and its fields for the equations and the smoothness condition)". Use their wording here, so that the three parts say the same thing about the same structure.

## N01 — The needs line of 20.1 does not list EntireCurvesAndGeneralType §4.1

Step 3 of the route of (62) uses F_χ and "a frame through χ(ξ)", both defined in §4.1 of the base; it reaches 20.1 only through 18.1. One id on lines 333 and 346 would close it.

## N02 — A suggestion for step 3 of the route of 19.2

The inequality log|Ψ(0)| ≤ m(log|Ψ|) that the route extracts from Jensen's formula is stated as such in the pinned Tau Ceti: `log_norm_le_circleAverage_log_norm` (in the namespace `AnalyticOnNhd`, file `TauCeti/Analysis/Complex/JensenFormula.lean`), for f analytic near the closed disc with f(c) ≠ 0. The route could cite it beside, or instead of, Mathlib `AnalyticOnNhd.circleAverage_log_norm`.

## Headline theorems and padding

Headlines of the README (Summary): Theorem A (21.2), Theorem B (21.3), Brody's lemma on a cone ((59)), general type from local derivative bounds (21.1). All four are stated in `Suggested.lean`, each on the roadmap's carriers; none is forced through a stand-in, and the module docstring says that all four are statable. The other 18 declarations are the definitions those four need (one structure for projective varieties, one for cones, one inductive relation, the predicates and the instance that makes `FractionRing` of the quotient available). No declaration follows in one tactic, restates a definition, mirrors a Check or computes a value: no padding. No `set_option`, no sorry'd data, no `lemma`, no `example`.

## Suggested.lean: declarations and context

Every declaration carries its binders in its own signature except the three `variable` lines (`{k} [Field k]` at line 70, `{N n : ℕ}` at line 179, `{k} [Field k] [Algebra k ℂ]` at line 241), each mentioned by every declaration under it. Compared with the elaborated signatures: no binder lost.

| declaration | section and context | README | compared, with values |
|---|---|---|---|
| `ProjectiveVariety` | top; `(k) [Field k]` | base §1.1(a) | M = 1, I = (X_1): prime, homogeneous components in I, X_0 ∉ I: admitted. I = (X_1 − X_0 − X_0²): component X_0² ∉ I: excluded. |
| instance `V.I.IsPrime` | `ProjectiveVariety`; `{k}` | — | needed for `FractionRing` of the quotient |
| `ProjectiveVariety.functionField` | same | base §1.1(a) | (1, (X_1)): generators X_0/X_0 = 1 and X_1/X_0 = 0, field k. (1, 0): k(X_1/X_0). |
| `ProjectiveVariety.complexCone` | same, `[Algebra k ℂ]` in the signature | base §1.1(a) | (1, 0): ℂ² ∖ {0}; (1, (X_1)): {(y_0, 0) : y_0 ≠ 0} |
| `HasNoEntireCurve` | top | base §1.2(b) | f = (1, z): f(0)_0·f(1)_1 = 1 ≠ 0 = f(0)_1·f(1)_0, fails; punctured line: holds although e^z·v is not constant |
| `HasChain`, `chainDist` | top | base §1.2(c) | lengths are sums of logs ≥ 0, so `ENNReal.ofReal` loses nothing; no chain gives ⊤; ℂ² ∖ {0}: lines p + Rz(q − p), length log((R+1)/(R−1)) → 0, distance 0 |
| `IsHyperbolicModulo` | top | base §1.2(c) | ℂ² ∖ {0} modulo ∅: fails (distance 0, not proportional); punctured line: holds. Same as the development's form "for every ε a chain of length < ε" (AAC26 Chain.lean line 21). |
| `PluricanonicalForm`, `IsRegularForm` | top | base §1.3(d) | n = 0, m = 0: the form is a scalar, regular on O exactly for sums of elements of O |
| `IsOfGeneralType` | top | base §1.4(e) | n = 0, K algebraic over k: m = 0, ω = 1, empty g: holds. Same quantifier over valuation subrings containing k as AAC26 IdealCondition.lean line 24 to line 26. |
| `IsModel` | top | base §2.1 | (1, t) for k(t): holds; (1, 0): excluded by nonvanishing |
| `Cone`, `Cone.pts` | top; `{N n}` | base §4.1 | c = 0: span of the empty family is 0, so every equation is 0 or pts = ∅, as the base says; G = y_1·y_2 in ℂ², n = 0, c = 1: gradient (0, a) ≠ 0 at (a, 0): a cone. Identical to the restatement in EntireCurvesAndGeneralTypePartII. |
| `fsLength` | top | Conventions | π·Re of (‖y‖²⟪V, V⟫ − ⟪V, y⟫⟪y, V⟫)/(π‖y‖⁴): e_1, e_2 give 1; y = 2e_1, V = e_2 give 1/4; y = 0 gives 0 (junk, unused) |
| `Cone.HasDerivativeBound` | `Cone` | Part II §8.4(c) | ℂ²: X = x + Rzv, v ⊥ x: FS = R²|v|²/|x|², no bound. x ∉ pts: vacuous. Identical to Part II's Lean. |
| `IsClosedHomogeneous` | Layer 17 | 17.1(a) | ℂ^N ∖ {0}: yes; unit sphere: e_1 in, 2e_1 out: no; {y_0 ≠ 0}: (0, 1) in the closure: no; ∅: yes |
| `exists_fs_deriv_le_of_hasNoEntireCurve` | Layer 17 | (59) | N = 1: FS ≡ 0, D = 0; S = ∅: D = 0; ℂ² ∖ {0}: hypothesis fails ((1, z)), and the discs (1, Rz) have FS = R²: the hypothesis is needed. D ≥ 0 added to the development's ∃ D, by max(D, 0). |
| `Cone.HasLocalDerivativeBound` | Layer 18 | 18.1 | ℂ²: nowhere on pts, false at 0; y_1y_2 = 0: D = 0 everywhere, true at 0; y ≠ 0 off pts: vacuous |
| `modelPoints` | Layer 18 | 18.4 | (1, t): ℂ² ∖ {0}; (1, t, t²): y_0y_2 = y_1²; without homogeneity (1, 1, 1) in and (2, 2, 2) out |
| `isOfGeneralType_of_localDerivativeBounds` | Layer 21 | 21.1(a) | n = 0: conclusion holds outright; K = k(t), x = (1, t), C = ℂ²: hypothesis fails at every point (no derivative bound), and k(t) is not of general type: consistent |
| `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve` | Layer 21 | Theorem A | (1, (X_1)), n = 0: holds; (1, 0): hypothesis fails ((1, z)); plane cubic: hypothesis fails (σ³·(℘, ℘′, 1)), κ = 0 |
| `ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo` | Layer 21 | Theorem B | (1, 0) and any G ≠ 0: two non-proportional points off the lines of G have distance 0: hypothesis fails; G a nonzero constant: zero set ∅, the same |

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a), bullets | empty family; ∅; cubic curve | ⋂ of the empty family is ℂ^N ∋ 0; f(0) = (0, −2, 0), f′(0) = (1, 0, 0) from σ³℘ = z + O(z⁵), σ³℘′ = −2 + O(z⁴), σ³ = O(z³); FS = (4·1 − 0)/16 = 1/4 | true | none |
| 17.1(d) | X = (z, z²); X = (z − 1/2)(1, z); non-homogeneous S | p = z, X̃ = (1, z); X(0) = (−1/2, 0), X′(0) = (1, −1/2), FS = (5/16 − 4/16)/(1/16) = 1 = FS((1, 0); (0, 1)); S = {(w, w²)}: no pair | true; R′ ≤ (1 + R)/2 keeps the zeros finite | none |
| 17.2 (b) | X = (1, Mz), M > 2R; z_0 = 1/2 | ρ = 2R/M, u = 2R(1 − |z|²)/(1 + 4R²|z|²), λ = 2R, Y = (1, ζ), FS = (1 + |ζ|²)^(−2) ≤ 1; φ(1/2) = 4/5, φ′(1/2) = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; bound (1 − 1/4)^(−2) = 16/9 on |ζ| < λ/2 ⊇ {|ζ| < R} | true; the source's form (64R², bound 16) follows | none |
| 17.3 (c) | Y = (1, z), Λ = 1; Y = e^z·v_0, Λ = 0 | Δ(H − v − Λ(r′² − |z|²)) = 4Λ − Δv ≥ 0; |e^θY|² = (1 + |z|²)/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²); Λ = 0 gives modulus 1 | true | none |
| (59), route | steps 3 and 5 | 2·Re ψ ∈ [−(Λ+1)(m+2)², (Λ+1)(m+1)²], so |Re ψ| ≤ A_m; θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m; e^(−θ_(m+1))G_(m+1) = e^(−θ_m)G_m | true | none |
| 18.1 | ℂ²; y_1y_2 = 0 | as in the table above | true | none |
| 18.2 (a) | Veronese a, b = (w_0, w_1), h = y_0, at x = (1, 1), V = (0, 1), and at x = (1, 0) | FS(x; V) = 1/4; a(x) = (1, 1, 1), Da(x)V = (0, 1, 2), FS = (15 − 9)/9 = 2/3; κ = 3/2; 1/4 ≤ 1. At (1, 0): 1 = 1·1 | true; the development's step 60 has the same hypotheses (0 < e, b homogeneous, a arbitrary; AAC26 line 54 to line 58) | none |
| 18.3 (b) | Δ = S; Δ = ∅ on ℂ²; e′ = 0; step 3 with y = (1, 0), x = (1, s) | ν = 1/(1 + |s|²), Y = (0, s), |Y|² = |y|²(1/ν − 1); Cauchy: FS ≤ ε/((1 − ε)r_k²) = k²/4 < k²; chain length log((1 + 2|z_k|)/(1 − 2|z_k|)) → 0; b applied to a(q) = c·a(y): h(q)·q = c^e·h(y)·y | true; step 63 of the development also asks a homogeneous (AAC26 Chain.lean line 24 to line 30) | none |
| 18.4 | (1, t); (1, t, t²); cusp (1, u², u³) | gradient of y_0y_2² − y_1³ is (y_2², −3y_1², 2y_0y_2), zero at (1, 0, 0): tangent space of dimension 3 ≠ 2 | true | none |
| 18.5 (c) | V = (1, 0), x = (1, t, t²); identity case | a = (Y_0², Y_0Y_1), e′ = 2; b = (X_0², X_0X_1, X_1²), e = 2; h = Y_0³, degree ee′ − 1 = 3; b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)) ∈ I_x | true; equals step 69 (AAC26 Dominates.lean line 68 to line 75) | none |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | P_l = 1; P_l(2y; ΛQ) = 2·3 = 6 = c·det Λ·P_l | true | none |
| 19.2 (a) | ℂ², trivial cover, g = y_0^d | step 4: (j + r)(log Gram + log|X|²) − E·log|X|² = m·Φ_(δ,0) with j + r = (1 + δ)m, E = (n + 2)m; (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; directly m(Φ) − Φ(centre) = −(2 − δ)·log(1 + R²) | true; equals step 61 (AAC26 line 80 to line 85) | none |
| 19.3 (b) | K = k(t), x = (1, t) | H(3m, j) = polynomials of degree ≤ j − 3m; nonzero iff j ≥ 3m; δ ≥ 2; step 3: Σ_b|u_b|^(2E) ≥ |u|^(2E)/(M + 1)^(E−1), Σ_i|ξ̂_i|^(2j) ≤ (n + 1)(1 + |ξ|²)^j | true; equals step 81 (AAC26 Dominates.lean line 166 to line 170) | none |
| (62) | ℂ², K = 0, δ = 2; (1, ξ) | (W2): A = (1 + δ)·log B + γ, exponent (1 + δ) + (n + 1 − δ) = n + 2; δ = 2: every constant is a supersolution (2 < 2 + e^γ), φ_min = −∞, (W2) reads w ≤ A, impossible with (W1) | true; equals step 62 (AAC26 line 87 to line 92) | none |
| 21.1 (a) | a = 1, τ = 1/2, E_1 = 3, m = 10 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), j_1 + 1 = 19 < 20; in general i < mτ + E_1 + 2 ≤ 2mτ and ν_m ≤ 2C′(a + 2)^(n−1)τm^n < C_1τm^n; E_1 ∈ ℕ in (29), so i ≥ 1 | true; equals step 83 with n = 0 added (AAC26 Dominates.lean line 179 to line 182) | none |
| Theorems A, B | (1, (X_1)); (1, 0); cubic; G constant | as in the table above; h′ = h·G(a): h′(x) = h(x)·G(a(x)) ≠ 0 | true; steps 84, 85 (AAC26 Dominates.lean line 22 to line 29) | none |
| 21.4 | the T2 marks | base: 4.4(c), 4.6(e), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.2(b), 6.4(f), 3.2(c)(ii) carry "Route (T2)"; Part II: (41) for k ≥ 2, (44), (45), (46), (48), (50) | as stated | none |

## Supplier citations

EntireCurvesAndGeneralType was read at its design on the board (commit 69b1681), EntireCurvesAndGeneralTypePartII at the head of its open pull request, EntireCurvesAndGeneralTypePartIII at its package on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | second bullet: S(V) stable under scalars, S(V) ∪ {0} closed |
| 17.1, 17.2, 17.3, 17.4, 18.2, 19.1, 19.2 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | FS(cy; cV + ay) = FS(y; V), FS ≤ |V|²/|y|², Lev(log|·|²) = FS, Gram(MB) = |det M|²·Gram(B) |
| 17.4, 21.2 | EntireCurvesAndGeneralType §1.2(b) | yes | yes | pairwise proportional values |
| 17.4 | EntireCurvesAndGeneralType §3.2(c)(iii) | yes | yes | eventual form, as step 4 needs (G_(m,k) exists only for k > m) |
| 18.1, 18.2, 19.1 | EntireCurvesAndGeneralType §4.1 | yes | yes | cones, pts, T_y, frames |
| 18.1, 18.2, 18.3, 20.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | definition; bullet "x has derivative bound D exactly when cx does" |
| 18.3, 21.3 | EntireCurvesAndGeneralType §1.2(c) | yes | yes | chains, scalar invariance, symmetry, triangle inequality, hyperbolicity modulo Δ |
| 18.3 | EntireCurvesAndGeneralType §4.3(b)(i), (iii), (iv), (v), (vi) | yes | yes | compact unit slice; cy ∈ pts; frames through every point; chart χ with F_χ a frame; points near y are c·χ(t) |
| 18.4, 18.5, 21.2, 21.3 | EntireCurvesAndGeneralType §2.1 | yes | yes | models: x_0 = 1, nonzero entries, generation |
| 18.4 | EntireCurvesAndGeneralType §2.2 | yes | yes | Remark after (a) |
| 18.4, 21.2, 21.3 | EntireCurvesAndGeneralType §4.7(g) | yes | yes | smooth model of transcendence degree n; "any such C is called a cone of x" |
| 18.4 (Checks only) | EntireCurvesAndGeneralType §4.3(b)(iv), (vii) | yes | yes | dim T_y = n + 1; T_y from the vanishing ideal |
| 18.5, 21.2, 21.3 | EntireCurvesAndGeneralType §1.1(a) | yes | yes | third bullet: generation by the X_i/X_b |
| 19.1, 19.2 | EntireCurvesAndGeneralType §4.3(b)(iii), (iv) | yes | yes | T_(cy) = T_y; every frame spans T_y |
| 19.1, 19.2, 19.3, 20.1 | EntireCurvesAndGeneralType §6.5 | yes | yes | framed maps, the two-sided comparison with B, P_l(p), adapted maps (e = 1, U_(0,i) = S_i^ι) |
| 19.2 | EntireCurvesAndGeneralType §3.1(b)(i) | yes | yes | Green formula for u of class C² near the closed disc |
| 19.2, 20.1 | EntireCurvesAndGeneralType §4.5 | yes | yes | Φ_(δ,φ); the route of (d)(iv) for the persistence of frames |
| 19.2, 19.3, 20.1 | EntireCurvesAndGeneralType §6.1 | yes | yes | Z = (P, Δ), Z.pts, branches |
| 19.2, 20.1 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | envelope condition with A; monotone in δ |
| 19.3 | EntireCurvesAndGeneralType §5.1, §5.2 | yes | yes | domination unchanged by a common factor; sections at (E, j) |
| 19.3 | EntireCurvesAndGeneralType §6.3, §6.4(e) | yes | yes | presentations (relations are the multiples of P; elements S(ξ, t)/h(ξ)); domination gives bounds on Z.pts |
| 19.3 (Checks only) | EntireCurvesAndGeneralTypePartII §8.4 | yes | yes | Checks: level 2 on ℂ² |
| 20.1 | EntireCurvesAndGeneralType §4.4 | yes | yes | (c): every cone has a curvature field |
| 20.1 | EntireCurvesAndGeneralType §6.2(a)(i), (a)(iii) | yes | yes | Z.pts ≠ ∅; a branch through every point |
| 20.1 | EntireCurvesAndGeneralTypePartII §8.2(b), §8.3 | yes | yes | φ_min,δ ≤ ψ; (43)(i) for n ≥ 1, (43)(ii) |
| 20.1 | EntireCurvesAndGeneralTypePartII §11.2 | yes | yes | (53): δ ≥ 0, used at the level δ′ > δ ≥ 0 |
| 20.1 | EntireCurvesAndGeneralTypePartIII §12.1, §12.6, §16.1(b) | yes | yes | class P, det ≥ c; (58) with n ≥ 1, χ and g holomorphic on U, a bound −D near each t; (b)(ii) with B(ξ, r) ⊆ U |
| 20.1 (Checks only) | EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | second Check: a weight bounded above with local determinant bounds on the trivial cover is constant |
| 21.1, 21.2, 21.3 | EntireCurvesAndGeneralType §1.4(e) | yes | yes | definition; second bullet for dimension 0 |
| 21.1 | EntireCurvesAndGeneralType §5.2, §5.3(b), §5.4(c), §5.6(e) | yes | yes | data in characteristic 0; m > j ≥ 0; (i) and (ii) with n ≥ 1 and an integer C ≥ 0 |
| 21.1 | EntireCurvesAndGeneralType §6.5(h), §6.5(i) | yes | yes | (h) asks only a cone with the points of 4.7(g), not smoothness; (i) with deg_t S_i < deg_t P |
| 21.1 | EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | (29): X_0 = Δ^e, a ≥ 0, b ∈ ℕ, τ ∈ (0, 1] and E ∈ ℕ after C and before m |
| 21.2, 21.3 | EntireCurvesAndGeneralType §2.4(d) | yes | yes | characteristic 0, K has a model |

No citation is a list after a singular or bare opener: every list of sections stands after "§§" or repeats the sign. `additions.json` is empty, and nothing is left to be provided.

Dependency check, as run:

    depcheck: 45 roadmaps, 152 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Ownership against open work: searched, by object, the roadmaps on main and the open roadmap pull requests for a Brody lemma, Zalcman's lemma and Kobayashi hyperbolicity. Brody's lemma is stated nowhere else (the other hits for the name are the lens-space paper in GeometricTopology); BlochLandauAndSchottky excludes Zalcman's lemma and Kobayashi hyperbolicity in its scope, as line 445 says. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (the namespace is this roadmap's).

## Verified sound

- Declarations read: 22 of 22 (and the instance), each against its elaborated signature and its README statement.
- Targets read: 17 of 17, every route recomputed (table above).
- Checks tested: 36 of 36 bullets recomputed; none false, none vacuous, none a restatement of its definition.
- Locators verified: 12 statement locators in 6 files of AAC26 at the cited commit: steps 59, 60, 61, 62 and the form P_l (Brody.lean), step 63 with the chain relation (Chain.lean), steps 69, 81, 83, 84, 85 and the condition defining S_x (Dominates.lean), the derivative bound and the cone structure (Cone.lean), the conclusion at all valuation rings containing k (IdealCondition.lean). Steps 59–63, 68, 69, 81, 83, 84, 85 are the fields of those numbers of the structure in BirationalData.lean, counted from its first field.
- Pinned declarations opened: 16 of Mathlib and 6 of Tau Ceti, with the names and files the README gives; `AnalyticOnNhd.circleAverage_log_norm` has only nonnegative zero terms on the unit disc; `TauCeti.fubiniStudyHermitian` has the factor 1/π.
- Sibling citations checked: 32 rows above; three boundary claims (BlochLandauAndSchottky, BallQuotientsAndComplexHyperbolicLattices §10.1, the absence of another Brody lemma).
- The pull request changes only the package's folder (README, `Suggested.lean`, `additions.json`, `metadata.toml`, two reports). No pull-request number, process word or machine path in the README or the Lean file.

## Not verifiable

- The proof-file locators (BrodyCondition.lean, SpaceNeDeriv.lean, SpaceEqBall.lean, DifferentiableOnEqBall.lean, the two SpaceMvPolynomial.lean, HboundCompare.lean, HbmaxHcons.lean, FrameSpace.lean, EqnRoot.lean, AddSubOfLe.lean, HyperbolicFiniteCondition.lean, IntegralFilter.lean, CharZeroRingHom.lean, RelevantCoord.lean, MvPolynomialIsHomogeneousCondition.lean, IsLogGeneralType.lean) were not opened again in this round; pass a of round 1 opened them.
- EntireCurvesAndGeneralType is a design on the board whose review asked for changes; none of the changes asked for renumbers a section cited here, but the 60-odd citations rest on that text.
- The T2 statements of the earlier parts listed in 21.4 were not re-derived.
- Refereed sources: none is cited, so no venue was checked.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` restates carriers of AAC26 (Apache-2.0) with the same statements: `Cone` (fields `eqn`, `smooth` keep the development's names), `HasNoEntireCurve`, `IsClosedHomogeneous`, `HasChain`, and (59). `sources.toml` says no identifier is reused.
- **Not tested.** The README cites no refereed source; whether Theorems A and B (21.2, 21.3) or the cone form of Brody's lemma appear in refereed literature was not established.
- **Not tested.** The supplier EntireCurvesAndGeneralType is a board design under review: not on main, not an open roadmap pull request, not in the merge order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aff30b59d6129181af0e113bb274cdb3e1b56d7a", "job": "RT-EntireCurvesAndGeneralTypePartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
