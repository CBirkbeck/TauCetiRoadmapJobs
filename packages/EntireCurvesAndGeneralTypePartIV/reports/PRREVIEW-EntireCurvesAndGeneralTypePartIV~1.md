# Review of EntireCurvesAndGeneralTypePartIV (pull request #7268 at 6aaa039)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns the supplier, not the mathematics. Every layer rests on EntireCurvesAndGeneralType, which is not on main, not an open roadmap pull request and not in the merge order; it exists only as a board design whose last review asked for changes. As a result, the README's 112 mentions of it, on 82 lines, resolve nowhere in the repository. The mathematics holds. I recomputed it against the source at commit 91ea0fd, and all fifteen sampled sections agree with their step statements there. Every Check and worked example recomputes, each cited section of the base design and of Parts II and III states what is used, and the four Lean theorems elaborate at the README's generality. There is one small correction (the description's dependency sentence) and one format note. Nothing is left for a human to decide.

## R01 (P1) — Every layer rests on EntireCurvesAndGeneralType, which is not in the repository, so its cited sections resolve nowhere

An implementer cannot open any of the base sections that Layers 17–21 cite, and the pull request cannot merge with those citations resolved. They cover the statement frame (§§1.1–1.4), models (§§2.1, 2.4(d)), cones and the Fubini–Study length (§§4.1–4.7), sections of a model (§§5.1–5.6) and framed maps (§§6.1–6.5), and the Conventions (lines 21–27), every *Needs:* line, the contract "From TauCetiRoadmap.EntireCurvesAndGeneralType" and the restated carriers of `Suggested.lean` all rest on them. Main at 1d4f76f has no folder of that name. None of the 412 open roadmap pull requests adds it, and the merge order lists Parts II, III and IV but not Part I. The board holds only its design (head 69b1681), on which the last review asked for changes. The dependency check reports no problem only because it drops an edge to a roadmap it does not know.

I checked each cited section against that design. Every one exists there under the cited label and states what is used (table under the evidence), so this README needs no edit once the base exists. The smallest change is outside this folder. Once the base design is repaired, open EntireCurvesAndGeneralType as a roadmap pull request, place it before Parts II–IV in the merge order, and name it first in this pull request's merge-order paragraph. Restating those sections here instead would re-plan Part I.

## C01 — The description says that everything the README names off main is a consumer, but its principal supplier is off main

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." EntireCurvesAndGeneralType is named on 82 lines of the README as a supplier and is not on main. The description's next claim, that the dependency check found no problem, holds only because that check (which confirms that every roadmap cited as a supplier comes earlier in the merge order) skips a citation of a roadmap that is not in the repository, so it never weighed this edge. Would the paragraph say instead: "Its principal supplier, EntireCurvesAndGeneralType (Part I of the family, §§1–6), is not yet a roadmap pull request; it must be opened and merged before Parts II, III and this part"?

## N01 — Δ carries three meanings

Δ is the discriminant of branched-cover data (Layers 19–21), the exceptional set in "hyperbolic modulo Δ" (18.3, 21.3), and the Laplacian (17.3). Theorem B's route uses the first two together. The Letters convention (line 28) could fix one meaning, for example a different letter for the exceptional set.

## Questions for the author

- Would the README place Theorem A for the reader, saying that its implication "no entire curve on the cone ⇒ general type" is classically one direction of Lang's conjecture on hyperbolic varieties? I did not open Lang's paper, so I cannot give the locator.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a), (d) | unit sphere of ℂ²; {y_0 ≠ 0}; X = (z − ½)(1, z); S = {(w, w²)} | 2e_1 ∉ sphere; (ε, 1) → (0, 1); FS direct ((1/4)(5/4) − 1/4)·16 = 1 = FS((1,0);(0,1)); X̃ = (1/c, z/c) ∈ S only at z = 1/c | holds; scalar stability needed | none |
| 17.2 (b) | φ with z_0 = ½ at w = ½; X = (1, Mz), M > 2R | φ = 4/5, φ′ = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u = 2R(1−|z|²)/(1+4R²|z|²), λ = 2R, Y = (1, ζ) | holds; 16/9 from \|ζ\| < λ/2 ⊇ \|ζ\| < R | none |
| 17.3 (c) | Y = (1, z), Λ = 1; Y = e^z·v_0, Λ = 0 | \|e^θY\|² = (1+\|z\|²)/(1+r′²) ≥ e^(−2r²); FS ≡ 0, H = v, \|e^θY\|² ≡ 1 | holds; upper bound 1 is sharper than the source's N | none |
| (59) | N = 1; ℂ² ∖ {0} with (1, Rz); cubic discs f(Rz); punctured line | FS ≡ 0; R²; R²/4; 0. Cubic: f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = 4/16 | holds; max(D, 0) covers S = ∅ | none |
| 18.1 | C = ℂ²; cone y_1·y_2 = 0 | FS(x; Rv) = R²\|v\|²/\|x\|², unbounded; discs λ(z)·v, FS = 0, D = 0 | holds | none |
| 18.2 (a) | Veronese a, b = (w_0, w_1), h = y_0; x = (1,1) and (1,0), V = (0,1) | FS(x;V) = 1/4, FS(a;DaV) = (15−9)/9 = 2/3, κ = 3/2: 1/4 ≤ 1; at (1,0): 1 ≤ 1 | holds | none |
| 18.3 (b) | y = (1,0), x = (1,s); Δ = S; Δ = ∅ on ℂ² | ν = 1/(1+\|s\|²), \|Y\|² = \|s\|²; Cauchy: ε/((1−ε)r_k²) = k²/4 < k² | holds | none |
| 18.4 | (1,t); (1,t,t²); cusp (1,u²,u³) | S_x = ℂ²∖0; conic cone; ∇(y_0y_2² − y_1³) = 0 at (1,0,0), so T has dimension 3 ≠ 2 | holds; non-homogeneous variant fails at (2,2,2) | none |
| 18.5 (c) | V = (1,0), x = (1,t,t²) | a = (Y_0², Y_0Y_1), e′ = 2; T = X_0², e = 2; h = Y_0³ (degree 3 = ee′−1); b(a) − hY = (0,0,Y_0²(Y_1²−Y_0Y_2)) ∈ I_x | holds | none |
| 19.1 | y = (1,ξ), Q = ((1,ξ),(0,1)), c = 2, Λ = diag(1,3) | P_l = 1; P_l(2y; ΛQ) = 6 = 2·3·1; variant without y_i gives 3 | holds | none |
| 19.2 (a) | ℂ², trivial cover, u = (1,ξ), g = y_0^d; exponent bookkeeping | Gram = 1, B = 1; (ii) forces j ≥ 3m, so δ ≥ 2; (1,Rz): m(Φ) − Φ(0) = −(2−δ)log(1+R²); j + r = (1+δ)m | holds | none |
| 19.3 (b) | K = k(t), x = (1,t), presentation (t, T−X, 1) | H(3m, j) = polynomials of degree ≤ j − 3m, nonzero iff j ≥ 3m, so δ ≥ 2; f(S)·S_b^E = Δ^(e+1+E)·g(x)·s·x_b^E | holds | none |
| 20.1 (62) | ℂ², K = 0, δ = 2, u = (1,ξ) | every constant a supersolution (2 < 2 + e^γ), φ_min = −∞; (W2): w ≤ A + 3ℓ − 3ℓ = A, so constant, det ≥ c > 0 fails | holds; (H1) needed | none |
| 21.1 (a) | a = 1, τ = ½, E_1 = 3, m = 10; plane cubic; genus 2 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), 19 < 20; dim 9(j−m) ≤ 9i; a = 3d/(3d+2) < 1 | holds | none |
| 21.2 Theorem A | ℙ¹; plane cubic; plane quartic; (1, (X_1)) | (1,z) entire in ℂ²∖0; σ³(℘,℘′,1) in cubic cone; quartic genus 3; n = 0 trivial | holds; source states n ≥ 1, README adds n = 0 | none |
| 21.3 Theorem B | ℙ¹ with any G; cubic with G ∉ I | non-proportional points off G = 0 at d_S = 0 via f(z_1 + Rz(z_2−z_1)), length log((R+1)/(R−1)) → 0 | holds | none |
| 21.4 | T-status against the base design and Parts II, III | §§4.4(c), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.4(f) are T2 in the base design, as listed | consistent | none |
| Lean, four theorems | #check @ of all 22 declarations | hypotheses and generality equal the README's; IsOfGeneralType ≡ the source's regularity at every valuation ring ⊇ k; fsLength = π·Re(FS form) = FS | holds | none |
| Supplier EntireCurvesAndGeneralType | main 1d4f76f; 412 open heads; merge order; board | no folder; no pull request; not in order; board design 69b1681, changes requested | unowned in repository | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1(a) | EntireCurvesAndGeneralType §§1.1(a), 4.2(a) | board design only | yes: S(V) stable, S(V) ∪ {0} closed; FS(cy; cV+ay) = FS(y;V) | R01 |
| 17.2, 17.3 | EntireCurvesAndGeneralType §4.2(a) | board design only | yes: scaling of FS; Lev(log\|·\|²) = FS | R01 |
| (59) | EntireCurvesAndGeneralType §§1.2(b), 3.2(c)(iii), 4.2(a) | board design only | yes: normal families in eventual form | R01 |
| 18.1 | EntireCurvesAndGeneralType §4.1; EntireCurvesAndGeneralTypePartII §8.4(c) | base: board design only; Part II: yes | yes | R01 for base |
| 18.2 | EntireCurvesAndGeneralType §§4.1, 4.2(a); EntireCurvesAndGeneralTypePartII §8.4(c) | as above | yes: FS ≤ \|V\|²/\|y\|² | R01 for base |
| 18.3 | EntireCurvesAndGeneralType §§1.2(c), 4.2(a), 4.3(b)(i), (iii)–(vi); EntireCurvesAndGeneralTypePartII §8.4(c) | as above | yes: d_S invariance, symmetry, triangle; charts and local surjectivity | R01 for base |
| 18.4 | EntireCurvesAndGeneralType §§1.1(a), 2.1, 2.2 Remark, 4.7(g), 4.3(b)(iv), (vii) | board design only | yes: I_x homogeneous prime | R01 |
| 18.5 | EntireCurvesAndGeneralType §§1.1(a), 2.1 | board design only | yes: generation by X_i/X_b | R01 |
| 19.1 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), (iv), 6.5 | board design only | yes: P_l(p) and comparison of 6.5 | R01 |
| 19.2 | EntireCurvesAndGeneralType §§3.1(b)(i), 4.2(a), 4.3(b)(iii), (iv), 4.5, 6.1, 6.5; EntireCurvesAndGeneralTypePartII §8.4(d) | base: board design only; Part II: yes | yes: Green formula; envelope condition with frames on 𝔻̄ | R01 for base |
| 19.3 | EntireCurvesAndGeneralType §§5.1, 5.2, 6.1, 6.3, 6.4(e), 6.5; EntireCurvesAndGeneralTypePartII §8.4 (Checks) | as above | yes: domination invariance, 6.4(e) bound, presentation inverses | R01 for base |
| 20.1 (62) | EntireCurvesAndGeneralType §§4.1, 4.4, 4.5, 6.1, 6.2(a)(i), (iii), 6.5; EntireCurvesAndGeneralTypePartII §§8.2, 8.3, 8.4(c), (d), 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6, 16.1(b), 16.6 | base: board design only; Parts II, III: yes | yes: (43)(i), (ii), (53) with δ′ ≥ 0, (58) hypotheses per point, 16.1(b)(ii) | R01 for base |
| 21.1 | EntireCurvesAndGeneralType §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h), (i); EntireCurvesAndGeneralTypePartIII §16.6 | base: board design only; Part III: yes | yes: (29) with a ≥ 0, b = n+2, X_0 = Δ | R01 for base |
| 21.2, 21.3 | EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 1.2(c), 1.4(e), 2.1, 2.4(d), 4.7(g) | board design only | yes: smooth model in char 0; cone of a smooth model | R01 |

Downstream use: Theorem A (21.2; Summary and Downstream consumers), 7 clauses: k with ι → Mathlib `Algebra k ℂ`; V projective → EntireCurvesAndGeneralType §1.1(a) (`ProjectiveVariety`); dimension n → `IsTranscendenceBasis`; S(V) → §1.1(a) (`ProjectiveVariety.complexCone`); no entire curve → §1.2(b) (`HasNoEntireCurve`); k(V) → §1.1(a) (`ProjectiveVariety.functionField`); general type → §§1.3(d), 1.4(e) (`IsOfGeneralType`). Every base clause rests on a board design only (R01).

Downstream use: Theorem B (21.3), 3 further clauses: G homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; G ∉ I → §1.1(a); hyperbolic modulo {G^ι = 0} → §1.2(c) (`HasChain`, `chainDist`, `IsHyperbolicModulo`). Every base clause rests on a board design only (R01).

Downstream use: (59), 4 clauses: closed homogeneous S → 17.1(a) (`IsClosedHomogeneous`); no entire curve → §1.2(b); disc → Mathlib `DifferentiableOn` on `ball 0 1`; FS → Tau Ceti `TauCeti.fubiniStudyHermitian` (`fsLength`).

- Source locators: all 18 parenthesised AAC26 locators read at commit 91ea0fd, in 22 files. Step numbers come from the field order of BirationalData.lean: 59 = brodyCondition, 60 = towerConstantsSize_3, 61 = birationalInProof_26, 62 = birationalInProof_23, 63 = birationalInProof_64, 69 = birational, 81 = birationalInProof_27, 83 = birationalInProof_67, 84 = integralFilter_3, 85 = integralFilter; each statement matches.
- Library: 26 cited Mathlib and Tau Ceti names elaborate at the pins, and 16 Mathlib and 8 Tau Ceti file paths are confirmed. `TauCeti.fubiniStudyHermitian` is (\|z\|²⟪v,w⟫ − ⟪v,z⟫⟪z,w⟫)/(π\|z\|⁴) in TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean.
- Cross-roadmap citations: Part II §§8.2, 8.3, 8.4, 11.2 and Part III §§12.1, 12.6, 16.1, 16.6 were resolved at their open heads. The base design's §§1.1–6.5 were read at its board head, and every cited label (1.1(a) through 6.5(i), including 3.2(c)(ii), 4.5(d)(iv), 4.6(e), 4.6(f) and 6.2(b) in 21.4) is there.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`, which does not see the edge to EntireCurvesAndGeneralType. The five names of README line 32 that no pinned library has are declarations of `Suggested.lean`.
- Elaboration: `lake env lean` gives four `declaration uses sorry` warnings and nothing else. `#check @` of all 22 declarations agrees with the README, and no binder is lost. The one-tactic probe (rfl, simp, infer_instance, trivial, aesop) closes none of the four theorems.
- No change outside the folder. metadata: math.CV, `core = true` (complex analysis and geometry: core).

Overlap check: read EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII, BlochLandauAndSchottky, ComplexHessianEquations. The only objects shared are those of Parts II and III, which own them and are cited here. BlochLandauAndSchottky excludes Zalcman's lemma, the spherical derivative and Kobayashi hyperbolicity, as the README says, and owns no Brody lemma. The restated carriers in `Suggested.lean` live in this roadmap's namespace, so no fully qualified name collides with the other parts.

Source independence: 18 passages compared with 1 source (17.1(a), 17.2–17.4, 18.1–18.5, 19.1–19.3, (62), 21.1–21.3 and the four theorem docstrings against the Lean statements at their locators), none shared: the source is Lean code without prose. Largest share AAC26, 18 of 18 locators. Contents compared with AAC26's step order and directory layout: independent. The layers regroup steps 59–85 by dependency (63 and 69 before 61, 81 after 61).

Research link: AAC26 (Alpöge–Anonymous–Claude, 2026) combines Theorem A with its Bombieri–Lang statement to prove that homogeneous forms over a number field whose punctured complex cone carries no entire curve have finitely many common zeros over every number field (Dominates.lean, HyperbolicFiniteCondition.lean); (59) is Brody's lemma read on cones (README Remark of 17.1). Rests on AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and importance tests by source: (59), 21.1 and Theorems A and B are steps 59, 83, 84, 85 of project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd). Field: mathematics (complex and birational geometry). No author match. Lowest rung: pinned Mathlib and Tau Ceti.

## Not verifiable

- none: every cited file of AAC26 was read at commit 91ea0fd.

## Source issues

- none

## For the human reviewers

- none
