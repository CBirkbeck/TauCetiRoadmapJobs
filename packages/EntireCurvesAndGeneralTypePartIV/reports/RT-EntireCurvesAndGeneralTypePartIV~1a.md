<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38953#issuecomment-7854150878 -->
Red team round 1 pass a (claude) of 68aeb86

Verdict: needs_changes

**Source independence:** 18 source locators (21 files of AAC26) and 7 further passages (Conventions on FS and discs, routes of 17.1(d), 17.2, 18.3 and 21.1, the Remark of 17.1, the docstring of `isOfGeneralType_of_localDerivativeBounds`) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent. The Lean carriers are a separate matter, reported to the human reviewers.

**Research link:** Theorems A and B are the statements "no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type" formalised by Alpöge–Anonymous–Claude (2026) in their project on Bombieri–Lang heights; (59) is Brody's lemma for compact subsets of projective space, read on the cone. Rests on the README (Summary, Remark of 17.1) and AAC26, AH/ModelsAndBlowups/Dominates.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A and B, 21.1 and the cone notions, carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub, read at the cited commit). Field: mathematics (complex and birational geometry). No author match with the pull request's author. Lowest rung (Layer 17) rests directly on pinned Mathlib and Tau Ceti. The README cites no refereed source for Brody's lemma.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Downstream consumers say that 17.1(d) is a statement about holomorphic discs in any subset of ℂ^N ∖ {0}; 17.1(d) needs a closed homogeneous set and fails without it

   A later roadmap that takes the last bullet of the Downstream consumers (line 423) at its word would apply the division of a disc by its zeros to an arbitrary set S, where it is false. Take N = 2 and S = {(w, w²) : w ≠ 0}: 0 ∉ S and S ∪ {0} is closed, but S is not stable under scalars. X(z) = (z, z²) is holomorphic on {|z| < 2}, has values in S ∪ {0} and one zero, at 0. A polynomial p whose only zero in 𝔻̄ is 0 and a holomorphic X̃ with X = p·X̃ and X̃(0) ≠ 0 force p = c·z near the unit disc and X̃ = (1/c, z/c), which lies in S only for z = 1/c. So no pair (p, X̃) as in 17.1(d) exists. The statement of 17.1(d) (line 56) is correct as written, with S a closed homogeneous set, and its route uses both the stability under scalars (X̃(z) is a multiple of X(z)) and the closedness (at the zeros). 17.2 and 17.3 do hold for every S with 0 ∉ S, as the sentence says.

   The smallest change: "17.2 and 17.3 are statements about holomorphic discs in any subset of ℂ^N ∖ {0}, and 17.1(d) about discs in any closed homogeneous set." On the example above the repaired sentence no longer applies, since S is not homogeneous.

**Summary.** One finding (P2) and three small corrections; no format note. The finding is a one-clause repair: a sentence of the Downstream consumers presents 17.1(d) as a statement about discs in an arbitrary subset of ℂ^N ∖ {0}, which is false for a set that is not stable under scalars. Everything else recomputed sound: the 17 targets with their routes, the 35 Checks, the four Lean theorems against their README statements and against the source development's statements of steps 59–63, 69, 81 and 83–85, every pinned declaration, and every cited section of the three earlier parts. The two theorems of Layer 21 have one source, an unrefereed Lean development; what that means for scope and licence is for the human reviewers (last section).

Source independence: 18 source locators (21 files of AAC26) and 7 further passages (Conventions on FS and discs, routes of 17.1(d), 17.2, 18.3 and 21.1, the Remark of 17.1, the docstring of `isOfGeneralType_of_localDerivativeBounds`) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps): independent. The Lean carriers are a separate matter, reported to the human reviewers.

Research link: Theorems A and B are the statements "no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type" formalised by Alpöge–Anonymous–Claude (2026) in their project on Bombieri–Lang heights; (59) is Brody's lemma for compact subsets of projective space, read on the cone. Rests on the README (Summary, Remark of 17.1) and AAC26, AH/ModelsAndBlowups/Dominates.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A and B, 21.1 and the cone notions, carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub, read at the cited commit). Field: mathematics (complex and birational geometry). No author match with the pull request's author. Lowest rung (Layer 17) rests directly on pinned Mathlib and Tau Ceti. The README cites no refereed source for Brody's lemma.

## C01 — The first bullet of 18.4 derives again what the Remark of EntireCurvesAndGeneralType §2.2 states, without citing it

The bullet (line 187) introduces I_x as the kernel of k[Y] → K[T], Y_i ↦ x_i·T, and shows that (M, I_x) is a projective variety with function field K. The Remark after §2.2(a) of the base states exactly this (the same kernel, "the homogeneous prime ideal I_x of the G with G(x) = 0", and "(M, I_x) is a projective variety (1.1) with function field K"), and §4.7(g) of the base already describes the set that 18.4 names S_x. A reader cannot tell that I_x here is the base's I_x. Add the citation to the bullet ("as in the Remark of EntireCurvesAndGeneralType §2.2") and list §2.2 on the needs line; what is new in 18.4, the name S_x and the identity S_x = S(V_x), stays.

## C02 — The route of 18.3 takes the homogeneity of h from a Check of 18.2, and the needs line of 18.3 does not list 18.2

The opening of the route (line 167) uses h(cq) = c^(ee′−1)·h(q) on pts, with the reference "(18.2, Checks)", and "as in step 1 of 18.2"; step 2 then needs this identity to pass from the unit slice of Γ_ε to Γ_ε. The identity is proved only inside a Check, and 18.2 is absent from the needs line (line 176). The identity is true (h(cy)·cy = b(a(cy)) = c^(ee′)·h(y)·y on pts and y ≠ 0). Either state it as a bullet of 18.2 or in one clause of the route, and add 18.2 to the needs line.

## C03 — The source line of 18.1 calls the local bound "a condition that is empty at points off pts", which fails at the origin

In 18.1 (line 133) the definition is made for y ∈ pts, while `Cone.HasLocalDerivativeBound` is a predicate on every y. Off pts and away from 0 it holds vacuously, because pts ∪ {0} is closed. At y = 0 it is not empty: every neighbourhood of 0 meets pts when pts ≠ ∅, so for C = ℂ² it is false at 0 (18.1, first Check) and for the cone y_1·y_2 = 0 it is true with D = 0. No statement uses the predicate off pts. Would "empty at points y ≠ 0 off pts" do, or a clause saying that the Lean predicate is only used at points of pts?

## Suggested.lean: declarations and context

22 named declarations and one instance, read in full and compared with the elaborated signatures; no declaration has lost a binder. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; the four `sorry` are the four theorems.

| declaration | context | README | compared | result |
|---|---|---|---|---|
| `ProjectiveVariety` | `[Field k]` | base §1.1(a) | prime, homogeneous components, some X_b ∉ I | agrees |
| `ProjectiveVariety.functionField` | `[Field k]` | base §1.1(a) | adjoin of X_i/X_j, X_j ∉ I, in Frac(k[X]/I) | agrees |
| `ProjectiveVariety.complexCone` | `[Field k] [Algebra k ℂ]` | base §1.1(a) | y ≠ 0, P^ι(y) = 0 for P ∈ I | agrees |
| `HasNoEntireCurve` | N | base §1.2(b) | f_i(z)f_j(w) = f_j(z)f_i(w); (1, z) in ℂ² ∖ {0} refutes, e^z·v passes | agrees |
| `HasChain`, `chainDist`, `IsHyperbolicModulo` | N | base §1.2(c) | least relation; infimum in [0, ∞]; "q multiple of p or both in Δ" | agrees |
| `PluricanonicalForm`, `IsRegularForm` | `[Algebra k K]`, n, m | base §1.3(d) | ⨂^m ⋀^n Ω; additive closure of c·(dz ∧ ⋯) ⊗ ⋯ with c, z ∈ O; m = 0 gives O | agrees |
| `IsOfGeneralType` | k, K, n | base §1.4(e) | trdeg n, ω ≠ 0, g independent, ω and g_i·ω regular on every valuation ring ⊇ k; n = 0: m = 0, ω = 1 | agrees |
| `IsModel` | k, K, M | base §2.1 | x_0 = 1, entries nonzero, generates | agrees |
| `Cone`, `Cone.pts` | N, n | base §4.1 | n + 1 + c = N, c independent gradients, local ideal condition; ℂ² is the cone with r = 0, c = 0 | agrees |
| `fsLength` | N | Conventions | π·Re of the pinned form = (‖y‖²‖V‖² − |⟪V, y⟫|²)/‖y‖⁴; e_1, e_2 gives 1 | agrees |
| `Cone.HasDerivativeBound` | C, x, D | PartII §8.4(c) | discs on the open unit disc with X(0) = x | agrees |
| `IsClosedHomogeneous` | N | 17.1(a) | ℂ² ∖ {0} passes; unit sphere fails (scalars); {y_0 ≠ 0} fails (closure) | agrees |
| `exists_fs_deriv_le_of_hasNoEntireCurve` | N, S | (59) | ∃ D ≥ 0; N = 1 gives D = 0; S = ∅ any D; ℂ² ∖ {0} excluded by hypothesis (R² unbounded) | agrees |
| `Cone.HasLocalDerivativeBound` | C, y | 18.1 | ∃ D, eventually near y on pts; see C03 for y = 0 | agrees on pts |
| `modelPoints` | k, K, `[Algebra k ℂ]`, x | 18.4 | (1, t): ℂ² ∖ {0}; (1, t, t²): conic cone; homogeneity needed ((1,1,1) and (2,2,2)) | agrees |
| `isOfGeneralType_of_localDerivativeBounds` | all binders explicit | 21.1(a) | trdeg n, model, pts = S_x, h(x) ≠ 0, bound where h^ι ≠ 0; (1, t) with ℂ²: hypothesis fails at every point, as it must | agrees |
| `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve` | `[Field k] [Algebra k ℂ]` | Theorem A | ℙ¹ and the cubic excluded by the hypothesis; (1, (X_1)), n = 0, true | agrees |
| `ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo` | same | Theorem B | G homogeneous, G ∉ I, Δ = {G^ι = 0}; ℙ¹ excluded for every G | agrees |

Headline theorems: the four of the Summary, all statable at the pins and all stated. Padding: none (no declaration follows from the library in one step; the unnamed instance is needed for the fraction field). The carriers restated from the earlier parts are what the four statements need and nothing more.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a) bullets and Checks | ℂ^N ∖ {0}; punctured line; unit sphere; {y_0 ≠ 0}; empty family; ∅ | sphere: e_1 in, 2e_1 out; (0,1) in the closure of {y_0 ≠ 0} ∪ {0}; ⋂ of empty family = ℂ^N ∋ 0 | sound | none |
| 17.1, cubic Check | σ³·(℘, ℘′, 1) at 0 | σ³℘ = z + O(z⁵), σ³℘′ = −2 + O(z⁴), σ³ = z³ + …: f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = (4·1 − 0)/16 = 1/4 | sound | none |
| 17.1(d) | (z, z²); (z − 1/2)(1, z); non-homogeneous S = {(w, w²)} | p = z, X̃ = (1, z); FS = ((1/4)(5/4) − 1/4)/(1/16) = 1 on both sides; fails on the curve S | statement sound; R01 for the Downstream sentence | R01 |
| 17.2(b) | z_0 = 1/2, w = 1/2; X = (1, Mz) | φ = 4/5, φ′ = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u = 2R(1 − |z|²)/(1 + 4R²|z|²), λ = 2R, Y = (1, ζ); bound (1 − 1/4)^(−2) = 16/9 on |ζ| < λ/2 ⊇ {|ζ| < R} | sound; implies the source's form (64R², 16) | none |
| 17.3(c) | Y = (1, z), Λ = 1; Y = e^z·v_0, Λ = 0 | v − H ∈ [−Λr′², 0] from Δ(v − H) ≥ 0 and Δ(H − v − Λ(r′² − |z|²)) = 4Λ − Δv ≥ 0; (1 + |z|²)/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²); ≡ 1 | sound; upper bound 1 is sharper than the source's N | none |
| (59) | N = 1; ℂ² ∖ {0}; punctured line; cubic cone; S = ∅ | 0; R²; 0; R²/4; any D. Steps: |Re ψ| ≤ (Λ+1)(m+2)²/2; θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m; FS(f(0); f′(0)) = 1 against 0 for proportional values | sound | none |
| 18.1 | ℂ²; y_1y_2 = 0 | R²|v|²/|x|² unbounded; D = 0 | sound | C03 |
| 18.2(a) | Veronese a, b = (w_0, w_1), h = y_0 at (1,1) and (1,0) | 1/4 ≤ (3/2)(2/3) = 1; 1 ≤ 1·1; degree of h = ee′ − 1 = 1 | sound | none |
| 18.3(b) | Δ = S; Δ = ∅ on ℂ² ∖ {0}; e′ = 0 | vacuous; not hyperbolic; e′ = 0 forces h = 0 on pts (h(cy) = c^(−1)h(y) for a polynomial), vacuous. Step 3: ε/((1 − ε)r_k²) = k²/4 < k²; |Y|² = |y|²(1/ν − 1) | sound | C02 |
| 18.4 | (1, t); (1, t, t²); (1, u², u³) | ℂ² ∖ {0}; conic cone; gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0), tangent space of dimension 3 ≠ 2 | sound | C01 |
| 18.5(c) | V = ℙ¹, x = (1, t, t²); x = v | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)); deg h = (e − 1) + ed = ee′ − 1 = 3 | sound | none |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | 2·det((1, ξ), (0, 3)) = 6 = 2·3·1; frame-free comparison: all four quantities scale by |c|²|det Λ|² | sound | none |
| 19.2(a) | ℂ², trivial cover, g = y_0^d | exponents: −m(n + 1 − δ) = j + r − E with E = (n+2)m, r = (1+δ)m − j; (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; m(Φ) − Φ(0) = −(2 − δ)·log(1 + R²) | sound | none |
| 19.3(b) | K = k(t), x = (1, t) | f(S)·S_b^E ≼ ξ̂_i^j·g(S)·Δ^E after multiplying by g(x)Δ^(e+1+E); sections at (3m, j): degree ≤ j − 3m, so j ≥ 3m, δ ≥ 2 | sound | none |
| (62) | ℂ², δ = 2, trivial cover | (1+δ) + (n+1−δ) = n + 2 in (W2); φ_min,2 = −∞ (2 < 2 + e^γ for all γ); (W2) reads w ≤ A; w = −(2 − δ)ℓ + φ_min | sound | none |
| 21.1(a) | a = 1, τ = 1/2, E_1 = 3, m = 10; cubic; genus 2 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), 19 < 20; i < mτ + E_1 + 2 ≤ 2mτ and ν_m ≤ 2C′(a+2)^(n−1)τm^n < C_1τm^n; cubic: 9(j − m), a = 1; genus 2: a = 3d/(3d + 2) < 1 | sound | none |
| Theorem A | ℙ¹; cubic; quartic; n = 0 | excluded; excluded; applies (genus 3); true by the algebraic case | sound as a deduction from 18.2, 18.5, 21.1 | none |
| Theorem B | ℙ¹ with any G; G = 1 | d_S ≡ 0 and two non-proportional points off finitely many lines; G = 1 gives Δ = ∅ | sound as a deduction from 18.3, 18.5, 21.1; h′ = h·G(a) has h′(x) ≠ 0 | none |

Definitions against a wrong model: `IsClosedHomogeneous` excludes the sphere and {y_0 ≠ 0}; `HasNoEntireCurve` is "proportional", not "constant" (the punctured line passes with e^z·v); `modelPoints` needs "homogeneous" (Check of 18.4); P_l needs the factor y_i (a variant without it scales by det Λ alone: 3 against 6); `fsLength` carries no 1/π (e_1, e_2 gives 1).

## Supplier citations

Read at: EntireCurvesAndGeneralType, the design on the board (not on main, no open roadmap pull request, not in the merge order); EntireCurvesAndGeneralTypePartII, its open roadmap pull request; EntireCurvesAndGeneralTypePartIII, its package on the board. "Base" is EntireCurvesAndGeneralType.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1 | Base §1.1(a) | yes | yes | second bullet: S(V) stable under scalars, S(V) ∪ {0} closed |
| 17.1, 17.2, 17.3, 17.4 | Base §4.2(a) | yes | yes | FS scaling and invariance, Levi form of log|·|² is FS, FS ≤ |V|²/|y|² |
| 17.4 | Base §1.2(b) | yes | yes | no entire curve: pairwise proportional values |
| 17.4 | Base §3.2(c)(iii) | yes | yes | normal families "for all large k", which the sequences defined for k > m need |
| 18.1, 18.2 | Base §4.1 | yes | yes | cones, pts |
| 18.1 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound at a point, as the definition uses it |
| 18.2 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound |
| 18.3 | EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | derivative bound; invariance under scalars is its bullet |
| 18.3 | Base §1.2(c) | yes | yes | chains, d_S, scalars, symmetry, triangle inequality, hyperbolic modulo Δ |
| 18.3 | Base §4.3(b)(i), (iii), (iv), (v), (vi) | yes | yes | compact unit slice, scalars, frames, charts and their local surjectivity |
| 18.4 | Base §1.1(a), §2.1 | yes | yes | |
| 18.4 | Base §4.7(g) | yes | yes | the set of §4.7(g) is S_x; see C01 |
| 18.4 | Base §4.3(b)(iv), (vii) | yes | yes | Check only |
| 18.5 | Base §1.1(a), §2.1 | yes | yes | third bullet of §1.1(a): generation by the X_i/X_b |
| 19.1 | Base §4.1, §4.2(a), §4.3(b)(iii), (iv), §6.5 | yes | yes | P_l(p) and the two-sided comparison are in the definition of a framed map |
| 19.2 | Base §3.1(b)(i) | yes | yes | m(u) − u(0) = ∫ G·Lev |
| 19.2 | Base §4.2(a), §4.3(b)(iii), (iv), §4.5, §6.1, §6.5 | yes | yes | the route of §4.5(d)(iv) gives the persistence near the closed disc that step 2 invokes |
| 19.2 | EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | envelope condition with X, B holomorphic near the closed disc |
| 19.3 | Base §5.1, §5.2, §6.1, §6.3, §6.4(e), §6.5 | yes | yes | common-factor invariance; sections; presentations with inverses R/q_0; bounds on the cover; adapted maps with e = 1 |
| 19.3 | EntireCurvesAndGeneralTypePartII §8.4 | yes | yes | Checks only |
| 20.1 | Base §4.4, §6.1, §6.2(a)(i), (iii), §6.5 | yes | yes | |
| 20.1 | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3, 8.4(c), 8.4(d) and 11.2 | yes | yes | (43)(i) needs n ≥ 1, (53) needs δ ≥ 0: both in (62) |
| 20.1 | PartIII §12.1, §12.6, §16.1(b) | yes | yes | (58) asks n ≥ 1 and the uniform lower bound of step 2 |
| 20.1 | PartIII §16.6 | yes | not opened at its Checks | Checks only |
| 21.1 | Base §1.4(e), §5.2, §5.3(b), §5.4(c), §5.6(e), §6.5(h), (i) | yes | yes | §6.5(h) asks pts as in §4.7(g) and h(x) ≠ 0, not smoothness |
| 21.1 | PartIII §16.6 | yes | yes | (29): n ≥ 1, a ≥ 0, X_0 = Δ^e, E ∈ ℕ, every C ≥ 0 |
| 21.2, 21.3 | Base §1.1(a), §1.2(b), §1.2(c), §1.4(e), §2.1, §2.4(d), §4.7(g) | yes | yes | |

Direction of supply, the mechanical check: `depcheck: 45 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Ownership: no roadmap on main or open states a Brody lemma, closed homogeneous sets, or the transport statements (searched by object: "Brody", "entire curve", "general type", "Kobayashi"). The three boundary claims hold as written: BlochLandauAndSchottky lists Zalcman's lemma, the spherical derivative and Kobayashi hyperbolicity as excluded; BallQuotientsAndComplexHyperbolicLattices §10.1 is "Distance-decreasing maps and hyperbolic embedding"; GeometricFreyMazur uses the Kobayashi metric in one route.

## Verified sound

- Declarations read: 22 of 22 (and the instance), each against its elaborated signature and its README statement.
- Targets read: 17 of 17, with every route recomputed step by step (table above).
- Checks tested: 35 of 35 bullets recomputed; none false, none vacuous.
- Source locators verified: 18 of 18, in 21 files of AAC26 at the cited commit. Steps 59–63, 69, 81, 83, 84, 85 are the fields of those numbers of the structure in AH/AnalyticStepProofs/BirationalData.lean; their statements (Brody.lean, Chain.lean, Dominates.lean) carry the hypotheses the README states, including 0 < n in steps 62, 83, 84, 85, 0 < e, the homogeneity of a in step 63 only, and regularity at every valuation ring containing k in the conclusion. The proof files named are the ones that prove those fields, and none contains `sorry`, `admit` or `axiom` as a word. The source's weaker forms are as the README says: 64R² and 16 in SpaceEqBall.lean, the upper bound N in DifferentiableOnEqBall.lean, ∃ D without D ≥ 0 in step 59.
- Pinned declarations opened: 16 of Mathlib and 6 of Tau Ceti, all present with the cited names and files; the statement quoted for `Complex.borelCaratheodory` matches, `AnalyticOnNhd.circleAverage_log_norm` has nonnegative zero terms on the unit disc, `TauCeti.fubiniStudyHermitian` carries the factor 1/π.
- Sibling citations checked: every row of the table above; three boundary claims.
- The package changes only its folder; `additions.json` is empty and no supplier gap is declared or implied. No pull-request number, process word or machine path in the README or the Lean file.

## Not verifiable

- EntireCurvesAndGeneralType is a design on the board whose review asked for changes; its section ids may still move, and the 60-odd citations of it rest on that text. EntireCurvesAndGeneralTypePartIII was read at its board package, not on main.
- The statements of the earlier parts marked T2 there, on which 21.4 says the two theorems rest, were not re-derived; this pass checked that this roadmap uses them with their hypotheses.
- The Check of EntireCurvesAndGeneralTypePartIII §16.6 cited in the first Check of 20.1 was not opened; the argument written in the Check (subharmonic and bounded above on ℂ, hence constant) stands on its own.
- Refereed sources: none is cited, so no venue was checked.

## Source issues

- none

## For the human reviewers

- **Licence.** Several carriers of `Suggested.lean` agree with AAC26 (Apache-2.0) in binders and statement, under other or the same names: `Cone`, `HasNoEntireCurve`, `IsClosedHomogeneous`, `HasChain`, `ProjectiveVariety`. `sources.toml` says no identifier or line is reused.
- **Not tested.** The README cites no refereed source for any target, so no venue was checked; whether Theorems A and B (21.2, 21.3) are proved in the refereed literature was not established by this pass.
- **Not tested.** The supplier EntireCurvesAndGeneralType is a board design under review: not on main, not an open roadmap pull request, not in the merge order. Its section ids may move.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68aeb86c32f3c625b0045652d1fdd5323319a1c6", "job": "RT-EntireCurvesAndGeneralTypePartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
