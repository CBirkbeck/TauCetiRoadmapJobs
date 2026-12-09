# Review of UMDSpaces (pull request #4937 at d105864)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: two targets of §4.2, Helly's finite criterion and the triangular form of James's criterion, restate theorems the pinned Tau Ceti already proves, and the README plans their proofs instead of citing them. Every other statement I could test by computation held (degenerate cases, the kernel integrals and normalizing factors, the endpoint constants of the two-point projection, the dimension bounds for `ℓ∞ᴺ`), and the supplier citations all resolve on main. There is one small correction, two format notes and one question, none blocking. The main source, *Analysis in Banach Spaces I*, is paywalled, so its locators and wording could not be checked against the text; that is left to the human reviewers.

## R01 (P2) — Helly's criterion and the triangular James criterion of §4.2 are already theorems of the pinned Tau Ceti, and the roadmap plans them again instead of citing them

An implementer who follows §4.2 would prove two results a second time, and `Suggested.lean` would carry as open targets two statements the library closes. This is a new roadmap, so what Tau Ceti already has is cited, not planned.

`helly_finite` (`TauCetiRoadmap/UMDSpaces/Suggested.lean`, line 499) is `TauCeti.exists_norm_lt_and_forall_apply_eq_iff` in `TauCeti/Analysis/Normed/Module/Dual/Helly.lean` at the pin: the same equivalence between solvability with norm below `M+ε` for every `ε>0` and the bound `‖Σ aᵢcᵢ‖ ≤ M‖Σ aᵢfᵢ‖`. The only differences are `≤ M+ε` against `< M+ε` (equivalent, since `ε` is arbitrary), `Fin n` against a finite index type, and `M : ℝ≥0` against `0 ≤ M`. A short proof of the roadmap's statement from the library theorem (halve `ε` in one direction, weaken `<` to `≤` in the other) elaborates in six lines. `james_triangular` (line 504) is `TauCeti.not_surjective_inclusionInDoubleDual_iff_exists_seq_dual_triangular` in `TauCeti/Analysis/Normed/Module/Dual/Reflexive/James.lean`: the library statement, with `0<θ` and the two cases `i ≤ j` and `j < i` written separately, elaborates against it by `exact`; the roadmap adds only `θ < 1/2`, which rescaling the vectors gives. The README's fifth paragraph of §4.2 (line 106) describes the proof of both (the functional on the span, Hahn–Banach, local reflexivity) and cites only the local reflexivity file and BanachSpaceTheory.

The smallest change: in §4.2 replace the proof plan of these two statements by a citation of the two declarations, list them under "From BanachSpaceTheory, Mathlib and the Tau Ceti library", and drop `helly_finite` and `james_triangular` from `Suggested.lean`. The separated-hull form (`james_separated_hulls`) is not in the library at the pin and stays as the target, derived from the cited triangular criterion; if the bound `θ < 1/2` is needed later, say in one clause that it comes from rescaling.

## C01 — Ten declarations of `Suggested.lean` are proved in the file and ask an implementer for nothing

`beta_le_of_cubeBound` unfolds the infimum that defines `beta`; `TangentAt.symm` is the symmetry of an equality; `beta_scalar_three` evaluates the Hilbert formula at `p=3`; `burkholder_majorizes_ge_two` is `TauCeti.mul_burkholderPhi_le` after unfolding `burkholderU`; and `burkholder_majorizes`, `beta_subspace`, `lower_random_L1`, `superreflexive_of_upper_random`, `superreflexive_of_umd` and `tangent_terminal_comparison` are each one or two applications of other statements in the file. The module docstring calls them worked deductions, but a reader counting targets cannot tell them from the 67 open ones.

If they are kept as sanity checks that the statements compose, say so in each docstring (or group them under one section comment). The value `β₃(ℝ)=2` and the remark that the case `p ≥ 2` of the majorization is the library's inequality would also read well as Checks in §3.2 of the README.

## N01 — Form of the module docstring

The module docstring of `Suggested.lean` does not say which README results are not stated in Lean (for example the two-sided integer-time transforms of §§3.2 and 5.1, the strong, weak and Hardy forms of Stein's inequality in §6.1, and the constants `c(p,q) ≤ 2^(1/q−1/p)`), and 18 lines exceed 100 characters.

## N02 — Four statements name none of the roadmap's objects

`continuous_of_midpoint_concave`, `derivative_at_contact`, `unconditional_series` and `scalar_lower_from_concave` are lemmas of convex analysis and summability on free variables. They would sit more naturally in the README as steps of §§2.1 and 3.1 than in the acceptance test; this is offered, not required.

## Questions for the author

- In §4.2 (line 100) Osękowski's Theorem 1.1 is described as an inequality "with coordinatewise signs", while Theorem 1.4 is used as a lower bound for the deterministic constant `βₚ(ℓ∞ᴺ)`, where one sign multiplies all coordinates of a difference. Is Theorem 1.4 stated for a common sign sequence? If its transforms may use a different sign in each coordinate, its constant does not bound `βₚ(ℓ∞ᴺ)` from below. I could not read the article (the publisher's site refused automated access). The claimed values are at least consistent with the README's upper bound `N^(1/p)(p★−1)`: at `p=2` it gives `√N`, equal to the claimed lower bound for `N ≤ 4`, and `√5 ≈ 2.236 ≥ 2+ln(5/4) ≈ 2.223` at `N=5`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CubeBound`, `beta`, `signed_sum_le` | zero space; one step in a nonzero space; coefficient 0 | zero space: C=0 admissible, β=0; one step: ratio 1, so β ≥ 1; 0=(1+(−1))/2, convexity keeps C | holds | none |
| 1.2 `change_exponent`, `randomized_iff` | p=q; Hilbert q=2, p large; the coefficient | 8(3e+1)=73.24<74; p=q factor 146.5 ≥ 1; p−1 ≤ 73.2(p/2+p′/2); BanachValuedMartingales §6.3 states 8(3e+1) | holds | none |
| 2.1 projection criteria, `unconditional_series` | empty index set; span set; converse direction | ι=∅: both sides say E=0; `Σ_s Dᵢxᵢ = P_s(Σ_s Dᵢxᵢ)`; `‖P_t x‖ ≤ C‖x‖` on the dense set | holds | none |
| 2.2 Haar projections | f = indicator of [0,1/2); root average; p=1 on the line | v=1/2, mean 1/2, sum 1 on left and 0 on right; norm `|J|^(1/p−1)‖f‖₁` → 0 iff p>1 | holds | none |
| 3.1 `scalar_lower_from_concave` | t₀=(b−1)/(b+1); b=0; 1<p<2 | obstacle 0 at t₀; one-sided slopes at 1 sum to p·w(1); secant gives (b+1)w(1) ≥ p·w(1) | holds for all p>1 | none |
| 3.2 `osekowski_integral`, `osekFactor` | p<2 and p>2, x,y ≥ 0; x=y=0 | p<2: integral 2(x+y)^(p−1)(y−x/(p−1))/(p(2−p)), α=p^(2−p); p>2: 2(x+y)^(p−1)(y−(p−1)x)/(p(p−1)(p−2)) | factors match | none |
| 3.2 `osekowski_support`, majorization | 300 000 random points in ℝ² per p∈{1.5,3}, interface and zero radii included; p∈{1.1,1.5,1.9} | worst lhs−rhs: −1.1e−12 and 0; min of U−V: 8.6e−10, 6.5e−11, 9.5e−16 | holds | none |
| 3.2 `burkholderU`, p ≥ 2 | pinned `burkholderPhi`; p=2, 3 | Φ=(x+y)^(p−1)((p−1)x−y); (p−1)^(p−1)/p^(p−2)=p(1−1/p)^(p−1); α(2)=1, α(3)=4/3 | agrees with README α | none |
| 3.2 `hilbert_square_function` | Burkholder Theorem 3.1; p=2 | printed pp. 87–88: both bounds with p★−1; left sharp 1<p≤2, right sharp p ≥ 2; b(2)=1 gives equality | matches source | none |
| 3.2 `beta_hilbert` (headline) | p=3, 1.5, 2; zero space | p★−1 = 2, 2, 1; zero space has β=0, so `Nontrivial` is needed and present | holds | none |
| 4.1 duals, Bochner, interpolation | X₀=0 with β₁=∞; second mean exponents | RHS 0·∞=0 and the interpolation space is 0; Hölder exponents p₀/(p(1−θ)), p₁/(pθ) conjugate, coefficient β₀^(1−θ)β₁^θ | holds | none |
| 4.2 `linfty_growth` | N=1; p=2 with N=4, 5; N=2ⁿ | N=1: both sides p★−1; upper 2=√4; 2.236 ≥ 2.223; 146.5p★(n−1) ≤ 200p★n | consistent | none |
| 4.2 `helly_finite`, `james_triangular` | M=0; n=0; short proofs from the pinned library | M=0: both sides say v=0; n=0: both true; both statements elaborate from the Tau Ceti theorems | duplicates | R01 |
| 4.2 reflexivity (headline) | James tree in `ℓ∞ᴺ` embedding | θ‖a‖∞ ≤ ‖Σ aⱼrⱼdⱼ‖ ≤ A‖a‖∞, so β⁺(ℓ∞ᴺ) ≤ A²/θ against growth c√(log₂N) | holds given the growth | none |
| 5.1 tangent transforms | s=(d+e)/2, a=(d−e)/2; marginal case | exchangeability gives E[a·1_{s∈B}1_A]=−itself=0; coefficients c and −c predictable; common copy gives C·C | holds | none |
| 5.2 decoupling | product space; atom tree with phases | pair (vξ(w₁), vξ(w₂)) i.i.d. given joint past; children of s and of the sample have one law; phases constant on cells | holds | none |
| 6.1 Stein, type and cotype | dual type to cotype; a_m bound | Σ⟨xᵢ,aᵢxᵢ*⟩=E⟨Σrx,Σrax*⟩ ≤ T‖Σrx‖_{s′}; a_m ≤ √m by Cauchy–Schwarz, γ<1 | holds | none |
| 6.2 Qiu's projection | c(∞,1); c(∞,q), q∈{1.2,1.5,2,3,5}; c(2,2); c(1.5,2), c(3,2) | rows (1,0),(0,1) give 3/2; search 1.352463, 1.238298, 1.154701, 1.091146, 1.050118 = formula; 1; 1.0139 both, ≤ 1.1225 | holds | none |
| 6.2 `steinFamily_tensor`, `qiu_growth` | Qiu Definition 3.1, Theorems 3.5, 3.10, Proposition 3.11; k=0 | distinct indices, L∞ to L¹; S(E(F)) ≥ S(E)S(F); c(p,q)ⁿ; k=0: 1 ≤ β⁺ of the scalars | matches source | none |

- Downstream use: "X is UMD" as used by NoncommutativeIntegration §8.3 (probability space, filtration, martingale, scalar signs, one constant), 5 clauses: space and filtration → Mathlib `Filtration`; differences → `LpDifferences`; signs → `CubeBound`; bound on any σ-finite filtration → `signed_sum_le`; initial value → `predictable_scalar_transform`.
- Downstream use: Stein's inequality, 4 clauses: conditional expectations → Tau Ceti `IsRelativeCondExp`; randomization → `randomNorm`; constant → `RandomBound … true`; statement → `stein`.
- Downstream use: the Hilbert-space constant, 3 clauses: Hilbert space over ℝ or ℂ → Mathlib `InnerProductSpace`; constant → `beta`, `pStar`; statement → `beta_hilbert`.
- Source locators checked against the text: 9 (Burkholder 1988: Theorem 3.1 and the sharpness sentence; Qiu arXiv v2: Proposition 2.3, Remark 2.4, Definition 3.1, inequality (10), Theorems 3.5 and 3.10, Proposition 3.11).
- Library declarations opened at the pin: `TauCeti.burkholderPhi`, `TauCeti.mul_burkholderPhi_le`, `TauCeti.FinitelyRepresentable`, `CompatibleCouple.ComplexMethodSpace`, `CompatibleCouple.secondMean`, `secondMean_eq_iInf_mul`, `ComplexMethodSpace.norm_map_le`, `IsRelativeCondExp`, `SigmaIntegrable.exists_isRelativeCondExp`, `HasType`, `HasCotype`, `haarUnconditionalBasis`, `convexOn_of_midpoint`, Helly's criterion and the triangular criterion (15).
- Cross-roadmap citations resolved on main: BanachValuedMartingales §§3.1–3.3, 4.1, 6.1–6.3, 7.1–7.2; BochnerSpaces §§2.4, 3.2, 4.1, 4.2, 8.1; OperatorsOnBochnerSpaces §§1.2–1.4, 3.2–3.3; BanachSpaceTheory §§2.2–2.3, 3.1–3.5, B6.Cotype2; NoncommutativeIntegration §§2.2–2.4, 8.3. All five roadmaps are on main.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: exit 0, 67 warnings, all `declaration uses 'sorry'`; no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 67 open statements: none closed. Elaborated types compared with the README statements: no lost binder.
- Automatic checks: all passed at this head.
- Overlap check: read BanachValuedMartingales, OperatorsOnBochnerSpaces, NoncommutativeIntegration; nothing shared. Martingale type and cotype stay with BanachValuedMartingales §7.1 and second-moment Rademacher type with BanachSpaceTheory B6.Cotype2, both cited; NoncommutativeIntegration §8.3 owns UMD of noncommutative Lᵖ and uses the one-exponent implication only as a step. A search of the open roadmap pull requests for UMD constants, superreflexivity, K-convexity and tangent sequences found no other owner.

Source independence: 8 passages compared with 2 sources (Qiu, Burkholder 1988), none shared; largest share AiB I, 38 of 51 in-text locators; its text and table of contents could not be read. By the README's own locator numbers the layers do not follow its section order (Layer 3 uses 4.5, Layers 1, 2, 4, 5, 6 each draw on 4.2).

Research link: The headline constants are Burkholder's (1984, 1988) sharp martingale transform and square function bounds; Layer 5 is McConnell's (1989) decoupling; Layer 6 is Qiu's (2012) iterated Lᵖ(Lᑫ) example. NoncommutativeIntegration §8.3 uses the classical UMD property. Rests on the README's references and the two sources read.

## Not verifiable

- AiB I, Chapter 4: every locator (38 in the text, covering all twelve sampled sections) and the errata pages 305, 307, 345; the chapter is paywalled and the authors' errata page timed out.
- AiB II, Theorem 7.3.8: paywalled.
- Osękowski 2013, Theorems 1.1 and 1.4: the publisher's site refused automated access.
- Osękowski 2012 (book) and Garling 1990: paywalled.
- Veraar, §1, pp. 3–4: the author's page timed out.
- McConnell 1989, Theorem 2.2, and Maurey–Pisier 1976: the journals' hosts are not classified as legal sources by the sources service.
- Burkholder 1984, §§2–4 and 14–15: no PDF link on the landing page.

## Source issues

- none

## For the human reviewers

- Not tested: AiB I (Springer, paywalled) carries 38 of 51 in-text locators; neither its text nor its table of contents was read, so wording and arrangement were not compared with it. The pull request description says the roadmap covers Chapter 4 of Volume I.
- Licence: the README links McConnell's article on the journal's own host (math.uni.wroc.pl) and Osękowski's on an EMIS mirror (maths.tcd.ie); the sources service classifies neither host.
- Licence: the README links three files of `github.com/elorist/UMD_Hilberttransform` (Apache-2.0, the pull request author's repository). In the two files opened (`UMD.lean`, `DyadicLower.lean`) no declaration name coincides with one in `Suggested.lean`.
