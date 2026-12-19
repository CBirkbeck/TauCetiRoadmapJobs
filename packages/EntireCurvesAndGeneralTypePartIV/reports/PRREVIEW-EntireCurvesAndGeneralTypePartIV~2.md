# Review of EntireCurvesAndGeneralTypePartIV (pull request #7268 at 16a381c)
**Verdict:** accepted

**Summary.** Accepted: this head has no finding of its own. The mathematics was recomputed in full: the fifteen sampled sections agree with the step statements of the source at commit 91ea0fd, every route, Check and worked example recomputes, the new remark on Lang's conjecture agrees with Demailly's survey at both locators, and the four Lean theorems elaborate at the README's generality. The earlier finding, that the base roadmap EntireCurvesAndGeneralType is not in the repository, is deferred and still stands; it is settled outside this folder. There is one small correction (the remark does not say that the implication it names is open in the literature) and no format note. One licence question is left for the human reviewers.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 (the description called everything off main a consumer) — repaired. The description now reads "That roadmap is not on main, is not an open roadmap pull request and is not in the merge order; it exists only as a design on the job board. It is a prerequisite of this pull request", and says that the dependency check "does not see the edge".
- N01 (Δ with three meanings) — repaired. The Letters convention (line 28) now reads "the exceptional set in "hyperbolic modulo a set" is written Θ, where EntireCurvesAndGeneralType §1.2(c) writes Δ"; 18.3, the Layer 18 opening and the docstring of `IsHyperbolicModulo` follow, and no Δ is left for the exceptional set.
- The question on placing Theorem A against Lang's conjecture — answered by the Remark after Theorem A (line 387) and the reference Dem20; see C01.

## Deferred findings

- D01 — stands

## C01 — The remark after Theorem A does not say that the implication it names is open in the literature

The Remark of 21.2 (line 387) says that Theorem A over ℂ "gives the half of Lang's conjecture that passes from hyperbolicity to general type", and cites Dem20, 4.7. A reader who opens Dem20 there finds that half derived only from a conjecture: Remark 4.8 obtains the "only if" part of 4.7 from the General Type Conjecture 4.6, and the sentence before 4.6 records the underlying implication as known for surfaces only. So the roadmap's Theorem A would settle, for projective varieties, a statement the cited survey treats as open in dimension at least 3, and the Remark leaves the reader to discover that. The Summary's sentence that Theorems A and B have one unrefereed source is true but does not say it either.

Would the Remark add one clause, for instance "which Dem20 derives only from the General Type Conjecture (4.6, 4.8) and records as known for surfaces"? Nothing in the Remark is false as it stands: Brody's theorem is in Dem20 §0, 4.7 is stated as an equivalence so "the 'only if' part" is well defined, and EntireCurvesAndGeneralType §§1.4(g) and 1.5(h) give the comparison with the Kodaira dimension that the Remark uses.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a), (d) | sphere of ℂ²; {y_0 ≠ 0}; X = (z − ½)(1, z); S = {(w, w²)} | 2e_1 ∉ sphere; (ε,1) → (0,1); FS = ((1/4)(5/4) − 1/4)·16 = 1; X̃ = (1/c, z/c) ∈ S only at z = 1/c | holds | none |
| 17.2 (b) | z_0 = ½, w = ½; X = (1, Mz) | φ = 4/5, φ′ = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u(0) = 2R, λ = 2R, bound (3/4)^(−2) = 16/9 on \|ζ\| < λ/2 | holds | none |
| 17.3 (c) | Y = (1, z), Λ = 1; Y = e^z·v_0 | v − H ∈ [−Λr′², 0]; (1+\|z\|²)/(1+r′²) ≥ e^(−2r²); Λ = 0 gives ≡ 1 | holds; source has upper bound N | none |
| (59) | N = 0, 1; ℂ² ∖ {0}; cubic cone; punctured line | S = ∅; FS ≡ 0; R²; f(0) = (0,−2,0), f′(0) = (1,0,0), FS = 4/16; 0. \|Re ψ\| ≤ (Λ+1)(m+2)²/2 | holds | none |
| 18.1 | C = ℂ²; y_1·y_2 = 0 | FS(x; Rv) = R²\|v\|²/\|x\|² unbounded; discs λ(z)v give 0 | holds | none |
| 18.2 (a) | Veronese, x = (1,1) and (1,0), V = (0,1) | 1/4 ≤ (3/2)(2/3) = 1; FS(a; DaV) = (15 − 9)/9; at (1,0) both sides 1 | holds | none |
| 18.3 (b) | chart y = (1,0), x = (1,s); Θ = S; Θ = ∅ | \|Y\|² = \|y\|²(1/ν − 1); Cauchy bound ε/((1−ε)r_k²) = k²/4 < k²; h(q)q = c^e·h(y)y | holds | none |
| 18.4 | (1,t); (1,t,t²); cusp (1,u²,u³) | ℂ²∖0; conic cone; gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1,0,0); (1,1,1) in, (2,2,2) out for the inhomogeneous variant | holds | none |
| 18.5 (c) | V = (1,0), x = (1,t,t²) | a = (Y_0², Y_0Y_1), e′ = 2, e = 2, h = Y_0³, degree 3 = ee′ − 1; b(a) − hY = (0,0,Y_0²(Y_1² − Y_0Y_2)) | holds | none |
| 19.1 | y = (1,ξ), c = 2, Λ = diag(1,3) | P_l = 1; P_l(2y; ΛQ) = 6; without y_i: 3 | holds | none |
| 19.2 (a) | exponent bookkeeping; trivial cover of ℂ² | (n+1−δ)m = E − j − r; m·Φ = j·logGram + (j−E)·log\|X\|² + r(…); j ≥ 3m forces δ ≥ 2 | holds | none |
| 19.3 (b) | K = k(t), x = (1,t) | sections at (3m, j): degree ≤ j − 3m; nonzero iff j ≥ 3m; δ ≥ 2 | holds | none |
| (62) | ℂ², K = 0, δ = 2 | constants are supersolutions, φ_min = −∞; (W2) gives w ≤ A, incompatible with det ≥ c > 0 | holds; (H1) needed | none |
| 21.1 (a) | a = 1, τ = ½, E_1 = 3, m = 10; cubic; genus 2 | j_0 = 9, j_1 = 18, i = 9 < 10, 19 < 20; ν_m ≤ 2C′(a+2)^(n−1)τm^n < C_1τm^n; 9(j − m); 3d/(3d+2) < 1 | holds | none |
| 21.2 Theorem A | ℙ¹; cubic; quartic; n = 0; S(V) = ∅ | (1,z) entire; σ³(℘,℘′,1); genus 3; m = 0, ω = 1; X_b^N ∉ I·ℂ[X] so S(V) ≠ ∅ | holds; source has n ≥ 1 | none |
| 21.2 Remark | Dem20 §0, 4.5–4.8; base §§1.2 Remark, 1.4(g), 1.5(h) | Brody at Dem20 line 59; 4.7 at line 985; "only if" from 4.6 at line 987; "known for surfaces" at line 977 | true; status unstated | C01 |
| 21.3 Theorem B | ℙ¹; cubic; G = 1; C × ℙ¹ | length log((R+1)/(R−1)) → 0; G = 1 gives Θ = ∅; fibres give non-proportional pairs at distance 0 | holds | none |
| 21.4 | T-labels against the base design, Parts II, III | §§4.4(c), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii), 6.4(f) T2 as listed | consistent | none |
| Lean, four theorems | #check @ of 22 declarations; source carriers | chainDist = 0 ⇔ ∀ε ∃ chain of length < ε (lengths ≥ 0); IsOfGeneralType ≡ source's regularity at every valuation ring ⊇ k | README generality | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1(a) | EntireCurvesAndGeneralType §§1.1(a), 4.2(a) | board design only | yes | D01 |
| 17.2, 17.3 | EntireCurvesAndGeneralType §4.2(a) | board design only | yes: scaling of FS; Levi form of log\|·\|² | D01 |
| (59) | EntireCurvesAndGeneralType §§1.2(b), 3.2(c)(iii), 4.2(a) | board design only | yes | D01 |
| 18.1 | EntireCurvesAndGeneralType §4.1; EntireCurvesAndGeneralTypePartII §8.4(c) | base: board design only; Part II: open head | yes | D01 for base |
| 18.2 | EntireCurvesAndGeneralType §§4.1, 4.2(a); EntireCurvesAndGeneralTypePartII §8.4(c) | as above | yes: FS ≤ \|V\|²/\|y\|² | D01 for base |
| 18.3 | EntireCurvesAndGeneralType §§1.2(c), 4.2(a), 4.3(b)(i), (iii)–(vi); EntireCurvesAndGeneralTypePartII §8.4(c) | as above | yes: scalars, symmetry, triangle inequality of d_S | D01 for base |
| 18.4 | EntireCurvesAndGeneralType §§1.1(a), 2.1, 2.2, 4.7(g), 4.3(b)(iv), (vii) | board design only | yes | D01 |
| 18.5 | EntireCurvesAndGeneralType §§1.1(a), 2.1 | board design only | yes | D01 |
| 19.1 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), (iv), 6.5 | board design only | yes | D01 |
| 19.2 | EntireCurvesAndGeneralType §§3.1(b)(i), 4.2(a), 4.3(b)(iii), (iv), 4.5, 6.1, 6.5; EntireCurvesAndGeneralTypePartII §8.4(d) | base: board design only; Part II: open head | yes | D01 for base |
| 19.3 | EntireCurvesAndGeneralType §§5.1, 5.2, 6.1, 6.3, 6.4(e), 6.5; EntireCurvesAndGeneralTypePartII §8.4 | as above | yes | D01 for base |
| 20.1 | EntireCurvesAndGeneralType §§4.1, 4.4, 4.5, 6.1, 6.2(a)(i), (iii), 6.5; EntireCurvesAndGeneralTypePartII §§8.2, 8.3, 8.4(c), (d), 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6, 16.1(b), 16.6 | base: board design only; Parts II, III: open heads | yes: (43) for n ≥ 1, (53) for δ ≥ 0, (58), 16.1(b)(ii) | D01 for base |
| 21.1 | EntireCurvesAndGeneralType §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h), (i); EntireCurvesAndGeneralTypePartIII §16.6 | base: board design only; Part III: open head | yes | D01 for base |
| 21.2, 21.3 | EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 1.2(c), 1.4(e), 2.1, 2.4(d), 4.7(g) | board design only | yes | D01 |
| 21.2 Remark | EntireCurvesAndGeneralType §1.2 (Remark), §§1.4(g), 1.5(h) | board design only | yes: lifting of maps ℂ → ℙ^M; general type ⇔ κ = n for n ≥ 1; R_m = H⁰ of a smooth proper model | D01 |

Downstream use: Theorem A (21.2; Summary and Downstream consumers), 7 clauses: k with ι → Mathlib `Algebra k ℂ`; V → EntireCurvesAndGeneralType §1.1(a) (`ProjectiveVariety`); dimension n → `IsTranscendenceBasis`; S(V) → §1.1(a) (`ProjectiveVariety.complexCone`); no entire curve → §1.2(b) (`HasNoEntireCurve`); k(V) → §1.1(a) (`ProjectiveVariety.functionField`); general type → §§1.3(d), 1.4(e) (`IsOfGeneralType`). The base clauses rest on the board design (D01).

Downstream use: Theorem B (21.3), 3 further clauses: G homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; G ∉ I → §1.1(a); hyperbolic modulo {G^ι = 0} → §1.2(c) (`HasChain`, `chainDist`, `IsHyperbolicModulo`). The base clauses rest on the board design (D01).

Downstream use: (59), 4 clauses: closed homogeneous S → 17.1(a) (`IsClosedHomogeneous`); no entire curve → §1.2(b); disc → Mathlib `DifferentiableOn` on `ball 0 1`; FS → Tau Ceti `TauCeti.fubiniStudyHermitian` (`fsLength`).

- Source locators: the statements of steps 59–63, 69, 81, 83–85 read in Brody.lean, Chain.lean and Dominates.lean at commit 91ea0fd (step k is field k of BirationalData.lean); SpaceEqBall.lean (64R², bound 16), DifferentiableOnEqBall.lean (upper bound N), RelevantCoord.lean, CharZeroRingHom.lean and IntegralFilter.lean read; the final theorems there are unconditional and the 90 cached project files contain no `sorry` and no `axiom`. Dem20 read at §0 and 4.5–4.8.
- Library: 28 cited Mathlib and Tau Ceti names found in the files the README gives at the pins; `Complex.borelCaratheodory` (needs M > 0, met by A_m), `MvPolynomial.funext_set` and `TauCeti.fubiniStudyHermitian` (factor 1/π) opened.
- Cross-roadmap citations: Part II §§8.2, 8.3, 8.4, 11.2 at its open head dee4234 and Part III §§12.1, 12.6, 16.1, 16.6 at f522cb6; the base design read at board head 69b1681, including §§1.4(g) and 1.5(h), which this head newly cites.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 153 edges, 0 problem(s)`; it does not see the edge to EntireCurvesAndGeneralType (D01).
- Elaboration: four `declaration uses sorry` warnings and nothing else; `#check @` of all 22 declarations compared with the README, no binder lost; the one-tactic probe (rfl, simp, infer_instance, trivial, simp_all) closes none of the four theorems.
- The pull request's text: read against the head; it states that the roadmap is new, names the missing base as a prerequisite, and mentions the remark and Dem20. Nothing to correct.
- No change outside the folder; `metadata.toml` has `topic = "math.CV"` and `core = true`.

Overlap check: read EntireCurvesAndGeneralTypePartII, EntireCurvesAndGeneralTypePartIII, BlochLandauAndSchottky, ComplexHessianEquations, SingularHermitianMetricsAndL2Methods; the only shared objects are those of Parts II and III, which own them and are cited here. No roadmap on main or open states a Brody lemma; BlochLandauAndSchottky excludes Zalcman's lemma and Kobayashi hyperbolicity, as the boundary paragraph says.

Source independence: 20 passages compared with 2 sources (the 18 AAC26 locators against Lean statements, which carry no prose; the Remark of 21.2 against Dem20 §0 and 4.7, at most three consecutive words shared), none copied; largest share AAC26, 18 of 20 locators; contents compared with AAC26's step order: independent (63 and 69 precede 61, 81 follows 61).

Research link: Theorem A over ℂ is the implication from hyperbolicity to general type in Lang's conjecture (Demailly 2020, 4.7), which that survey derives only from the General Type Conjecture of Green–Griffiths; AAC26 (Alpöge–Anonymous–Claude, 2026) uses it with Bombieri–Lang for finiteness of rational points. Rests on Dem20 and AAC26 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and importance tests by source: (59), 21.1 and Theorems A and B are steps 59, 83, 84, 85 of project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd). Field: mathematics (complex and birational geometry). No author match. Lowest rung: pinned Mathlib and Tau Ceti.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/EntireCurvesAndGeneralTypePartIV/Suggested.lean`, `Cone` (fields `eqn`, `smooth`), `Cone.pts`, `HasNoEntireCurve`, `IsClosedHomogeneous` and `HasChain` have the bodies of AAC26's HyperbolicCones/Cone.lean, Brody.lean and Chain.lean; the README states Apache-2.0 for that repository.
