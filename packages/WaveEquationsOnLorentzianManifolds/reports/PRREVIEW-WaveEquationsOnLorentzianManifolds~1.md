# Review of WaveEquationsOnLorentzianManifolds (pull request #5808 at f6b079c)

**Verdict:** needs changes

**Summary.** Four findings, all repairable in the text. The symplectic formula of §8.2 and the Cauchy data of Layers 7–10 use a connection `∇` that those layers never fix, and the formula is false for a connection Layer 6 allows. The `Hᵏ` theory of §7.3 for `k ≥ 1` rests on an estimate of §6.1 whose norms contain time derivatives the data do not have. The support bound stated for spacelike compact sources does not give the spacelike compact solutions that §§8.2 and 10.2 use. The citations are by chapter, and several name a book that does not contain the statement. There are nine small corrections and one format note, none blocking; two points are left for the human reviewers.

## R01 (P2) — The symplectic formula of §8.2 holds only for the Weitzenböck connection of `P`, and Layers 7–10 never say which `∇` is meant

An implementer cannot state §8.2's third item, nor the Cauchy data `∇_νu|_Σ` of §§6.3, 7.2, 7.3, 8.2 and 9.2, without choosing a connection, and the one choice the text offers makes the formula false. Layer 6 fixes "a positive definite fibre metric and a compatible connection `∇`" with `P = ∇*∇ + A(∇·) + B′`, any such connection; Layers 7 and 8 fix none; only Layer 12 says "its Weitzenböck connection".

Take `E = M × ℂ` over `ℝ^{1,1}` with `(u, v) = ūv`, `P = □` (formally self-adjoint, Weitzenböck connection `d`), and `∇ = d + iθ dt`, `θ ≠ 0` real, which is compatible with the fibre metric and so is allowed by Layer 6. On `Σ = {t = 0}` the right side of the formula (line 951) is `∫(∂ₜū v − ū ∂ₜv) dx − 2iθ∫ū v dx`. The first integral is the correct value; the second term is not zero and is not independent of `Σ`. With the Weitzenböck connection the formula is right: `(Pu, v) − (u, Pv) = −∇^μ((∇_μu, v) − (u, ∇_μv))`, and the divergence theorem on the past of `Σ` gives the stated sign.

Smallest change: in the opening lines of Layers 7 and 8 (and in §§6.3, 9.2) say that `∇` in `∇_νu` is the Weitzenböck connection of `P` (§1.2), as Bär, Ginoux and Pfäffle do in Lemma 3.2.2 and Theorem 3.2.11 with their `P`-compatible connection; in §6.3, where another compatible connection is in play, say that the data for the two differ by an order-zero term. The example above would serve as a negative-control Check in §8.2.

## R02 (P2) — For `k ≥ 1` the solutions of §7.3 are not controlled by §6.1's estimate, whose norms contain time derivatives of the source

§7.3 claims that the solution "satisfies §6.1's estimate" and constructs it by "§6.1 makes the smooth solutions a Cauchy sequence on every slab". §6.1's energy is `E^k_s[u] = Σ_{j≤k+1}∫_{Σ_s}|∇^ju|²_h dA` and its right side is `Σ_{j≤k}∫|∇^jf|²_h dA`, with `∇^j` the spacetime covariant derivatives (the route commutes `∇^j` through `∇*∇`). So for `k ≥ 1` both sides contain `∂ₜf`, while §7.3 assumes only that `f` is continuous from `ℝ` into `Hᵏ_loc(Σ)`.

Instance: `ℝ^{1,1}`, `k = 1`, zero data, `f(t, x) = a(t)χ(x)` with `χ` a test function and `a` continuous and nowhere differentiable. Then `f ∈ C(ℝ, H¹)`, but `∫|∂ₜf|²` is not defined, and for smooth `a_j → a` uniformly `∫|a_j′|² dr → ∞`, so §6.1 gives no bound on the differences of the approximating solutions. For `k = 0` the two sections agree.

Smallest change: add to §6.1 the estimate in the norms §7.3 uses, `‖u(s)‖_{H^{k+1}(Σ_s)} + ‖∇_νu(s)‖_{H^k(Σ_s)} ≤ C(the same at s₀ + ∫‖Pu‖_{H^k(Σ_r)} dr)` with derivatives tangent to the slices (LinearHyperbolicCauchyProblems §7.1 states this form on `ℝ × ℝⁿ`), and have §7.3 and the `Hᵏ` item of §9.1 cite that estimate. Alternatively restrict the sentence "it satisfies §6.1's estimate" to `k = 0`.

## R03 (P2) — The support bound for spacelike compact sources does not give a spacelike compact solution, which §§8.2 and 10.2 need

§8.2's last arrow rests on "Surjectivity of `P` on `C^∞_sc` follows from §7.2 with spacelike compact source", and §10.2 on "`χ` with `□_gχ = −δA` and spacelike compact support exists by §7.2". What §7.2 states for `f ∈ C^∞_sc` is `supp u ⊆ J(supp u₀ ∪ supp u₁) ∪ J(supp f)` (line 852; §6.3 and §7.3 have the same bound). When `supp f = J(B)` for a ball `B` in Minkowski space, `J(supp f) = J(J(B))` is all of `M`, so the bound says nothing.

The route of §6.3 proves more than its statement: `u` vanishes outside `J^+(K ∩ J^+(Σ)) ∪ J^−(K ∩ J^−(Σ))`. For `K ⊆ J(C)` with `C` compact, `K ∩ J^+(Σ) ⊆ J^+(C ∪ (J^−(C) ∩ J^+(Σ)))`, and `J^−(C) ∩ J^+(Σ)` is compact, so this set is spacelike compact. Smallest change: state that sharper bound in §6.3 and §7.2 (and §7.3), and add "so `u` is spacelike compact when `u₀`, `u₁` are compactly supported and `f` is spacelike compact".

Neither cited source has the final surjection: the sequence of Bär, Ginoux and Pfäffle, Theorem 3.4.7, and of Bär 2015, Theorem 3.22, ends at `C^∞_sc` with no `→ 0`. The claim is true, but it is this roadmap's, so its route has to stand on the sharper bound.

## R04 (P2) — The citations are by chapter, the README says they were never checked, and several name a book that does not contain the statement

The README says twice (lines 48 and 1639) that the sources "were not checked against their texts", and every target cites "Chapter 1", "Part I" or a whole book. A reader cannot find a statement from that, and where I could read the source the chapter is sometimes the wrong place. In the arXiv text of Bär, Ginoux and Pfäffle (arXiv:0806.1036):

- no energy estimate, Sobolev space or `Hᵏ` solution occurs anywhere in the book, so it does not support §6.1, §7.1's reduction in charts or §7.3, each of which cites its Chapter 3 (the book solves the Cauchy problem from local fundamental solutions, Proposition 3.2.5, as §7.2's route itself remarks);
- the tail and Huygens' principle do not occur in it, so Chapter 2 does not support §4.2;
- the uniqueness item of §4.1 is Theorem 3.1.1 and Corollary 3.1.2, in Chapter 3, and they need the causality hypotheses listed there (see C03);
- the other targets are there, at: Definition 1.2.1, Lemma 1.2.2 and Proposition 1.2.4 (§§2.1–2.2); Lemma 1.3.19 and Proposition 1.4.2 (§3.1); Lemmas 1.5.5 and 1.5.6 (§§1.2, 3.3); Definition 2.2.1, Lemma 2.2.2 and Proposition 2.3.1 (§3.2); Propositions 2.4.6, 2.4.11 and 2.5.1 (§4.1); Theorem 2.6.4 (§4.3); Lemma 3.2.2, Theorems 3.2.11 and 3.2.12 (§§7.2, 8.2); Corollary 3.4.3, Lemma 3.4.4 and Theorem 3.4.7 (§§8.1–8.2). Its `n` is the spacetime dimension, the README's `n + 1`.

For Bär 2015 (arXiv:1310.0738): Definitions 3.1–3.2, Theorem 3.8, Corollaries 3.9, 3.12 and 3.15, Lemma 3.17, Theorem 3.22 (§8.3); Example 3.5 (§10.3); Example 3.16 (§9.2); Definition 5.1, Theorems 5.3, 5.6 and 5.9 (§9.1). For Sbierski (arXiv:1311.2477): Theorems 2.1, 2.36, 2.44 and 2.50 (§§12.1–12.3); they are stated for the scalar wave equation (written in dimension `3 + 1`, with a remark before Theorem 2.1 that they extend to `n + 1`), so the form of Layer 12 for operators on bundles is this roadmap's. For §10: Pfenning, Propositions II.7, II.8 and II.12; Sanders, Dappiaggi and Hack, Lemma 2.17.

Smallest change: replace the chapter citations by these numbers, drop Bär, Ginoux and Pfäffle from §§4.2, 6.1, 7.1 and 7.3 (or say what of theirs is used), give section or theorem numbers for the other books and papers, and remove the two sentences saying the sources were not checked.

## C01 — The pinned Tau Ceti already defines the dual form that `Suggested.lean` defines again

`dualForm` (`Suggested.lean`, line 58) is `LinearMap.BilinForm.dualForm` of `TauCeti/LinearAlgebra/BilinearForm/Dual/Form.lean`, over any field: the two agree by `ext; simp [LinearMap.BilinForm.dualForm_apply]`, and `isLorentzian_dualForm` elaborates when stated with Tau Ceti's form. That file also has nondegeneracy and symmetry of the dual form, which the Lorentzian statement needs. Use the Tau Ceti definition in the theorem, import its module, list it under "From Tau Ceti", and drop the local definition. LorentzianGeometry §1.3 already writes `b⁻¹(ξ, ξ) = b(ξ^♯, ξ^♯)`; the first clause of the "Dual form" item of §1.1 could cite it.

## C02 — The constant `e^{|s−s₀|}` in the Check of §6.1 is right only when `Pu = 0`

The estimate of §6.1 is for every `u`, with a source term. For `Pu = f` the argument given yields `dE⁰/ds ≤ 2E⁰ + ‖f‖²`, and `e^{|s−s₀|}` fails: on Minkowski space with `u = ∂ₜu = χ(x/L)` and `f = χ(x/L)` at `s₀`, `L` large, `dE⁰/ds = 4A` while the derivative of `e^{s−s₀}(E⁰_{s₀} + ∫‖f‖²)` is `3A + B`, with `A = ‖χ(·/L)‖²` and `B = ‖∇χ(·/L)‖² < A`. Say "for `Pu = 0`" in the Check (line 744).

## C03 — §4.1 lists two properties of `Ω′`, and uniqueness fails on a set with both

The route uses that `J^+_{Ω′}(x) ∩ J^−_{Ω′}(y)` is compact, which is not among the listed properties (compact closure in `Ω`, `J^±_{Ω′}(x) = J^±_Ω(x) ∩ Ω′`). The unit disc of `ℝ^{1,1}` has both, but for `x = (−0.7, 0.7)` and `g` a bump supported in `[0.3, 0.4]`, `u = g(t + x₁)` solves `□u = 0` on the disc, is not zero, and is supported in `J^+(x)`: on the chord `t + x₁ = c` one has `t − x₁ ≥ −√(2 − c²) ≥ −1.4` for `c ≥ 0.2`. Adding `u` to a fundamental solution gives another one. The statement is existential and so not false, but §§4.2–4.3 and §8.1 say "`Ω′` as in §4.1"; add the compactness of `J^+_{Ω′}(x) ∩ J^−_{Ω′}(y)` to the list (the source's "relatively compact causal domain", Proposition 2.4.11).

## C04 — Seven statements of `Suggested.lean` are algebra or calculus on free variables and ask an implementer for nothing about waves

`stressForm_self_of_eq_neg_one` closes by `simp only [stressForm, hX]; ring`; `proca_mul_factor` and `factor_mul_proca` are identities in an arbitrary `ℝ`-algebra and close by `simp` with the distributive laws and `abel`; `sin_penrose_snd` closes by `simp [penrose, sin_sub, sin_arctan, cos_arctan]`; `penrose_pullback`, `penroseFactorSq_eq` and `bijOn_penrose` are statements about `arctan` on `ℝ²`. None names an operator, a solution or a spacetime. If they are kept as sanity checks of the conventions, say so in their docstrings and in the file header; otherwise they belong in the README as the Checks they already are (§§5.1, 10.3, 11.2).

## C05 — The Summary says the roadmap follows two books

"This roadmap builds the theory of such operators on Lorentzian manifolds, following Bär, Ginoux and Pfäffle and Friedlander" (line 5). The layers are not arranged as either book is (the global theory here goes through energy estimates, which the first book does not use), so the sentence is also inaccurate. Drop the clause; the references carry the credit.

## C06 — The description names a Check the head does not have, and credits Mathlib alone for the dual form

"the Maxwell stress tensor against LocalVariationalFieldTheory §6.1 and the Reissner–Nordström charge": the README has no Reissner–Nordström Check; §10.1 has the magnetic monopole on the Schwarzschild exterior. Write "and the magnetic charge of the monopole on the Schwarzschild exterior". After C01, "the musical isomorphism of a nondegenerate bilinear form" under Mathlib would become Tau Ceti's `LinearMap.BilinForm.dualForm`.

## C07 — The future unit normal and the induced measure of a spacelike hypersurface are used from §5.3 on and cited nowhere

LorentzianGeometry §4.1 states the unique future-directed unit normal `ν` and the induced Riemannian metric of a spacelike hypersurface. §§5.3, 6.1–6.3 and Layers 7–10 use both, and neither their `*Needs:*` lines nor the contract list names §4.1. Add it.

## C08 — Layer 10 does not say how it meets RelativisticQuantumFieldTheory §1.4

That section owns, on Minkowski space, the Maxwell operator, gauge transformations, the Lorenz-gauge normally hyperbolic operator and the source constraint. Layer 10 states the same on every globally hyperbolic spacetime, and the README compares its Klein–Gordon and Dirac statements with §§1.1 and 1.3 but is silent on §1.4. One sentence in §10.1 and in the Scope list ("on Minkowski space these are RelativisticQuantumFieldTheory §1.4's") would settle the boundary.

## C09 — §9.1 asks for a positive definite fibre metric where the source does not

Bär 2015, Definition 5.1, allows a nondegenerate, possibly indefinite `⟨ , ⟩` and asks only that `⟨σ(τ)·, ·⟩` be positive definite for future timelike covectors `τ`. That generality is what makes the Dirac operator with its indefinite pairing a symmetric hyperbolic system. The README's definition is strictly narrower. Would you state the source's form, or say in one clause why the narrower one is chosen?

## N01 — "Weitzenböck connection" is this roadmap's name

Bär, Ginoux and Pfäffle call it the `P`-compatible connection (after Lemma 1.5.5). A parenthesis at the definition in §1.2 would let a reader match the two.

## Questions for the author

- §12.1 and §12.3 cite Ralston 1969 for Gaussian beams. Sbierski (footnote 12 and Appendix B) describes that paper as using the geometric optics approximation for the obstacle problem, not Gaussian beams. Is Ralston 1982 the intended source for the construction? I could not read either Ralston paper.
- §4.2, odd `N`: the route needs the remainder `F_±(x) − Σ_{k<K}V^kR(2 + 2k, x)` bounded uniformly as `Ω′` shrinks, so that the leading term `C(2, n)V⁰Γ^{(1−n)/2}` dominates. Which statement of §4.1 gives that uniformity? The description says this argument follows no source, and I found none to check it against.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 Weitzenböck connection | `∂ₜ² − ∂ₓ² + a∂ₜ` | first-order part of `∇*∇` is `(g^{αβ}Γ^ρ_{αβ} − 2g^{ρμ}ω_μ)∂_ρ`; `ω_t = a/2`, `B = −a²/4`; BGP08 line 1575 | agrees | N01 |
| §2.1 Riesz functions, Laplace transform | `n = 1, α = 2`; `α = n + 1`; `n = 2` | constant times `½|S^{n−1}|B(n/2, (α−n+1)/2)Γ(α)` is `1` by duplication; `C(4,3) = 1/(8π)`; `C(2,2) = 1/(2π)` | agrees; BGP08 line 566 with `n → n + 1` | none |
| §2.2 recursion, supports | `α = 0, −2, n − 1` | `C(α)/C(α+2) = α(α−n+1)`; both sides `0` at poles with `Γ⁻¹ = 0`; `□γ^a = 2a(2a+n−1)γ^{a−1}` | agrees; BGP08 line 663 | none |
| §2.3 Klein–Gordon series | `n = 1` | `C(2+2k,1) = 2^{−1−2k}/(k!)²`, sum `½J₀(m√γ)`; telescoping gives `R(0)`; `κ_d = C(2, n)` in SemilinearWaveEquations §10.1 | agrees | none |
| §3.2 Hadamard coefficients | `□ + m²`; `∂ₜ² − ∂ₓ² + a∂ₜ` | `V^k = (−m²)^k`; `V^k = (a²/4)^kV⁰`, consistent with `P = e^{−at/2}(□ − a²/4)e^{at/2}`; BGP08 lines 1795, 1933 | agrees | none |
| §3.3 formal fundamental solution | general `k`, `α = 2k` | bracket `A_k = 2kV^k + 2kPV^{k−1}`; terms cancel to `δ_p + (PV^K)R(2K+2)` | agrees | none |
| §4.1 local fundamental solutions | unit disc in `ℝ^{1,1}`, `x = (−0.7, 0.7)` | `g(t + x₁)`, support `[0.3, 0.4]`, lies in `J^+(x)`: uniqueness fails without compact diamonds | existence and expansion at BGP08 lines 2502, 2554 | C03, R04 |
| §4.2 tail on the cone | `□ + m²`, `N = 4` | `C(4,3)V¹ = −m²/(8π)`; limit of `−(m/4π)J₁(mτ)/τ` is `−m²/(8π)` | agrees | none |
| §5.1 dominant energy; `stressForm_*` | `dim V = 1`; `b X X = −1` | `T = ½XY(w² + s²)`; `T(X,X) = b(w,X)² + ½(b w w + s²)` | agrees | C04 |
| §5.2 divergence and commutator | `Y = ∂ₜ`; scaling field | `div J = −(□u)∂ₜu`; `[□, S] = 2□` with `π = 2g` | agrees | none |
| §6.1 energy estimate | Minkowski, data `χ(x/L)`, source `χ(x/L)` | `dE/ds = 4A` against `3A + B` for the bound with `e^{s−s₀}` | Check true only for `Pu = 0` | C02; R02 |
| §7.1 reduced form | Minkowski; de Sitter | `βP = ∂ₜ² − βh^{jk}∂ⱼ∂ₖ + …`; `a^{jk} = cosh^{−2}t g^{jk}`; matches LinearHyperbolicCauchyProblems Layer 7 with matrix lower-order terms | agrees | R04 |
| §7.2, §6.3 supports | `supp f = J(B)` in Minkowski | `J(J(B)) = M`; route gives `J^+(K_+) ∪ J^−(K_−)` | bound too weak for sc sources | R03 |
| §7.3 `Hᵏ` solutions | `k = 1`, `f = a(t)χ(x)`, `a` nowhere differentiable | `∫|a_j′|² → ∞` for smooth `a_j → a` | §6.1 does not apply | R02 |
| §8.1 Green operators | `ℝ^{1,1}` | `G_+f = ½∫∫_{|y−x|≤t−s}f`; BGP08 lines 3840, 3844 | agrees | none |
| §8.2 symplectic form | `E = ℂ`, `∇ = d + iθdt` | extra term `−2iθ∫ūv`; with Weitzenböck `∇`, sign `∫_Σ(∇_νu, v) − (u, ∇_νv)` | false for an allowed `∇` | R01 |
| §8.3 Green-hyperbolic operators | `∂ₜ`; `∂ₜ − 2∂ₓ`; factorization | `w = QG^{PQ}Pf − f`, `QPw = 0`, past compact; Bae13 lines 529–537, 607, 725, 855 | agrees | none |
| §9.2 Dirac-type operators | `σ_x∂ₜ + iσ_y∂ₓ`; Cauchy data | `D² = □`; `σ(D)(−ν^♭)² = Id`; `(iD−m)(iD+m) = −(D²+m²)`; Bae13 line 735 | agrees | none |
| §10.2 gauge classes, Maxwell energy | Minkowski | `∇^μT_{μν} = −F_{να}j^α`; `T_{00} = ½(|E|²+|B|²)`; sign matches LocalVariationalFieldTheory §6.1 under `η = −g` | agrees; Pfe09 line 542, SDH line 831 | R03 |
| §10.3 Proca | free algebra | `δd·dδ = 0` from `dd = 0`; `dδ·δd = 0` from `δδ = 0` | agrees; Bae13 line 575 | C04 |
| §11.1 conformal covariance | `n = 1`; Einstein cylinder | exponents `0, −2`; `(n−1)/(4n)·n(n−1) = (n−1)²/4`; star scales by `Ω^{N−2k}` | agrees | none |
| §11.2 Penrose map; `penrose_*` | origin, `t = r`, `t = 0` | `−dT²+dR² = −4dp dq`; `sin R = 2r cos p cos q`; `|T|+|R| = 2max(|p|,|q|) < π` | agrees | C04 |
| §11.3 decay, radiation field | `n = 2`, `n = 3` | `Ω ∼ r^{−1}(1+q₀²)^{−1/2}`; `L^l` rate needs `l(n−1) > 2`; `ũ(T+π, −ω) = −ũ` | agrees | none |
| §12.1 construction | exact beam `φ = x₁ − t + |x′|²/w` | eikonal `0`; `□φ = −2(n−1)/w`; `‖Pu_λ‖ ∼ λ^{−1/2}`; cross term `−8iε(x₁−t)|x′|²/w²` | agrees; Sbi13 line 383 | R04 |
| §12.2 energy of a beam | exact beam, `Y = ∂ₜ` | energy per length `λ²(π/(4λ))^{(n−1)/2}` | agrees; Sbi13 lines 918, 1068 | none |
| §12.3 trapping | Schwarzschild `r = 3m` | `dφ/dt = 1/(3√3 m)`; left side `≥ T·½c`, right `≤ 2c` | agrees; Sbi13 line 1120 | none |
| `isLorentzian_dualForm` | Tau Ceti's `dualForm` | equal to the local definition by `ext; simp` | statable on the library carrier | C01 |
| `integral_rieszFunction_mul_exp` | sign of the pairing | `minkowskiForm (σ, ξ) p = −σt + ⟨ξ, x⟩` (`TauCeti.minkowskiForm_apply`) | matches §2.1 | none |
| `exists_entire_rieszPairing*`, `integral_*_dAlembertian`, `waveSolution_zero_eq_integral_rieszFunction`, `integral_kleinGordonRiesz_mul` | `n = 1, 2`; odd `n ≥ 3` | `F(0) = φ(0)`; `½∫_{|y|<t}g(x−y)`; Poisson kernel; `waveSolution f g` has `f` the value, `g` the velocity | agree with §§2.2–2.3 | none |

- Source locators checked against the text: 44, in 5 sources (BGP08 22, Bae13 14, Sbi13 4, Pfe09 3, SDH 1).
- Library declarations opened at the pin: `LinearMap.BilinForm.dualForm`, `dualForm_apply` (`TauCeti/LinearAlgebra/BilinearForm/Dual/Form.lean`); `LinearMap.BilinForm.IsCausal` (`.../CausalCharacter.lean`); `TauCeti.minkowskiForm_apply`; `TauCeti.waveSolution_time_zero`, `deriv_waveSolution_time_zero`, `deriv_deriv_waveSolution`; the five Mathlib names pinned by `#check`.
- Cross-roadmap citations resolved: 59, all found on main; table below.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (20 theorems); every declaration's elaborated type was compared with its README statement; the four definitions that lose section instances (`rieszFunction`, `dAlembertian`, `kleinGordonRiesz`, `stressForm`) do not use them, and every theorem carries them.
- One-tactic probes on a copy: `stressForm_self_of_eq_neg_one`, `proca_mul_factor`, `sin_penrose_snd` close as in C04.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; all ten suppliers are on main.
- No change outside the roadmap folder; no `set_option`, no sorried data, no machine paths.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LorentzianGeometry §§2.1, 3.1, 3.3 | yes | yes | |
| §1.1 | LorentzianGeometry §1.3 | yes | yes | hyperplane trichotomy for covectors |
| §1.1 | LorentzianGeometry §4.2 | yes | yes | eikonal form of null hypersurfaces |
| §1.1 | LorentzianGeometry §4.3 | yes | yes | `∇_LL = 0` for `L = −grad u` |
| §1.1 | SemiRiemannianFoundations §3.2 | yes | yes | |
| §1.1 | PseudodifferentialOperators P1.0 | yes | yes | geometric symbol |
| §1.2 | PseudodifferentialOperators P1.0 | yes | yes | geometric symbol, chart and frame independence |
| §1.3 | PseudodifferentialOperators P1.0 | yes | yes | density transpose |
| §9.1 | PseudodifferentialOperators P1.0 | yes | yes | geometric symbol |
| §9.2 | PseudodifferentialOperators P1.0 | yes | yes | geometric symbol, density transpose |
| §§1.2, 1.3, 3.1, 5.2, 5.3 | LocalVariationalFieldTheory §6.3 | yes | yes | density, divergence, every signature |
| §§1.2, 3.2, 5.1 | SmoothBundlesConnections B3.1–B3.3 | yes | yes | |
| §§1.2, 5.2, 11.1 | SemiRiemannianFoundations §2.4 | yes | yes | conformal connection formula there |
| §§1.3, 5.2, 11.1 | SemiRiemannianFoundations §2.5 | yes | yes | conformal-change law at every signature |
| §2.1 | LorentzianGeometry §1.2 | yes | yes | orthochronous isometries |
| §2.3 | SemilinearWaveEquations §2.4 | yes | yes | Kirchhoff, `δ(t−|x|)/(4π|x|)` |
| §2.3 | SemilinearWaveEquations §10.1 | yes | yes | `κ_d = π^{(1−d)/2}/(2Γ((3−d)/2))` |
| §§2.3, 8.1 | RelativisticQuantumFieldTheory §1.1 | yes | yes | `E_R`, `E_A`, the `ℝ^{1,1}` Check |
| §2.3 | RelativisticQuantumFieldTheory §1.8 | yes | yes | `d = 4` and `d = 3` kernels |
| §§3.1, 3.2, 12.1 | SemiRiemannianFoundations §§3.3–3.4 | yes | yes | convex neighbourhoods, `dq = 2g(P, ·)` |
| §§3.1, 4.1 | LorentzianGeometry §5.1 | yes | yes | |
| §§3.1, 3.3, 4.1, 4.3, 7.2, 7.3 | ComplexKahlerGeometry §5.1 | yes | yes | |
| §§3.1, 3.3, 4.1, 4.3, 7.3 | ComplexKahlerGeometry §5.11 | yes | yes | |
| §3.2 | SmoothBundlesConnections B5.0 | yes | yes | transport along curves |
| §4.1 | LorentzianGeometry §7.2 | yes | yes | |
| §5.1 | LorentzianGeometry §§1.1–1.2 | yes | yes | |
| §5.1 | SmoothBundlesConnections B2.2 | yes | yes | |
| §§5.1, 9.2, 10.2 | LocalVariationalFieldTheory §6.1 | yes | yes | `29/2`, `13/2`, Dirac bundle in dimension four |
| §5.1 | RelativisticQuantumFieldTheory §1.2 | yes | yes | energy density `e` |
| §5.2 | SmoothBundlesConnections B4.1 | yes | yes | |
| §5.3 | LorentzianGeometry §4.2 | yes | yes | null normals |
| §5.3 | DifferentialGeometry Layer 5, item 5.5b | yes | yes | face structure and Stokes |
| §6.1 | LorentzianGeometry §§6.3, 7.3 | yes | yes | |
| §§6.2, 6.3 | LorentzianGeometry §§7.2, 7.3, 7.6 | yes | yes | `D^+_D(S)` in subsets |
| §7.1 | LinearHyperbolicCauchyProblems §7.1 | yes | yes | `V`-valued, matrix lower-order terms, `C_b^∞` |
| §7.1 | LinearHyperbolicCauchyProblems §7.3 | yes | yes | |
| §§7.1, 7.2, 10.1 | LorentzianGeometry §7.3 | yes | yes | splitting `−β dt² + h_t` |
| §9.1 | LinearHyperbolicCauchyProblems §§6.4–6.5 | yes | yes | |
| §9.2 | RelativisticQuantumFieldTheory §§1.3, 2.14 | yes | yes | `S_R = −(iγ·∂ + m)E_R` |
| §10.1 | DifferentialGeometry Layer 6, items 6.1, 6.3 | yes | yes | |
| §11.1 | LorentzianGeometry §§3.4, 7.5 | yes | yes | |
| §11.2 | LorentzianGeometry §2.2 | yes | yes | |
| §11.3 | SemilinearWaveEquations §9.2 | yes | yes | rate for `2 ≤ l ≤ 2*` |
| §§12.1 | SemiRiemannianFoundations §§3.2–3.4 | yes | yes | |
| §§5.3–10 (unit normal) | LorentzianGeometry §4.1 | yes | yes | used, not cited: C07 |

Downstream use: the Cauchy problem of §7.2, 6 clauses: globally hyperbolic `M` → LorentzianGeometry §7.3; spacelike Cauchy surface → LorentzianGeometry §7.2; unit normal `ν` → LorentzianGeometry §4.1 (uncited, C07); normally hyperbolic `P` → §1.1 with PseudodifferentialOperators P1.0; the connection in `∇_νu` → no provider (R01); supports → §6.3 (R03).

Downstream use: Green operators and the exact sequence of §§8.1–8.2, 5 clauses: `G_±` → §7.2 and §6.3; `C^∞_sc` → Conventions; exactness in the middle → §8.1; the final surjection → §7.2's bound, insufficient (R03); the symplectic form → `∇` unspecified (R01).

Downstream use: the trapping obstruction of §12.3, 5 clauses: Killing `Y` and `E^Y` → §5.3; Cauchy temporal function → LorentzianGeometry §7.3; beams and exact solutions → §12.1 with §6.1 at `k = 0`; energy limit → §12.2; the null geodesic → SemiRiemannianFoundations §3.2.

In Lean: none of the three is statable at the pins (no differential operators on manifolds), and the module docstring says so; the probe of `isLorentzian_dualForm` against Tau Ceti's carrier is in C01.

Overlap check: read LorentzianGeometry, SemiRiemannianFoundations, CompressibleEulerEquations, CompressibleEulerEquationsPartII and EinsteinConstraintEquations (open); nothing shared. LorentzianGeometry's Scope places wave equations, normally hyperbolic operators, Green operators and characteristic hypersurfaces outside itself; EinsteinConstraintEquations owns the dominant energy condition for initial data only; the Euler roadmaps own energy estimates for quasilinear systems on `E/Λ`. Flat Maxwell theory is RelativisticQuantumFieldTheory §1.4's (C08). The open RieszDistributionsAndFractionalIntegralsOnMatrixCones treats cones of positive definite matrices; only its `2 × 2` real case is a Lorentz cone.

Source independence: 9 passages compared with 3 sources (Bär–Ginoux–Pfäffle Lemma 1.5.5, Propositions 1.2.4, 1.4.2, 2.3.1 and 2.4.11, Theorem 3.2.11; Bär 2015 Definitions 3.2 and 5.1; Sbierski Theorem 2.50), none shared beyond formulas and lists of hypotheses; largest share Bär–Ginoux–Pfäffle, 19 of 69 source citations; contents compared with it (Layer 1 ↔ §1.5, Layer 2 ↔ §1.2, Layer 3 ↔ §§1.4, 2.1–2.3, Layer 4 ↔ §§2.4–2.6, Layer 8 ↔ §§3.3–3.4, Layers 5–7 and 9–12 ↔ nothing): independent, the order of Layers 2–4 being forced by their `*Needs:*` lines. The texts of Friedlander, Günther, Ringström, Alinhac, Christodoulou, Hawking–Ellis, Riesz, Dimock, Penrose and Ralston could not be read.

Research link: the layers state the local and global theory of Bär, Ginoux and Pfäffle (2007), the Green-hyperbolic operators of Bär (2015), the Maxwell theory used by Pfenning (2009) and Sanders, Dappiaggi and Hack (2014), and the Gaussian-beam obstruction of Sbierski (2015) to local energy decay on black-hole spacetimes; from those texts as read.

## Not verifiable

- Friedlander 1975, Günther 1988, Ringström 2009, Alinhac 2010, Christodoulou 2000, Hawking–Ellis 1973: books with no legal open copy; not searched further.
- Riesz 1949 (Acta Math. 81): the DOI resolves to a paywalled publisher.
- Dimock 1982, Christodoulou 1986, Ralston 1969, Penrose 1965: the publishers' pages refused the fetch; Ralston 1982 has no DOI.
- So the sampled targets §6.1 and §7.1 (Ringström, Hawking–Ellis), §11.3 (Christodoulou 1986, Penrose, Alinhac), the Laplace transform of §2.1 (Riesz) and the Maxwell energy of §10.2 (Hawking–Ellis) were checked by computation only.
- Bär–Ginoux–Pfäffle was read in its arXiv version; the printed book's page numbers were not compared.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a heading with no declaration under it; it heads the `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Eleven of the sixteen cited works could not be read, among them every source given for §§5.1–5.3, 6.2 and 11.1–11.3; the README says its author did not check any source either (`TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`, lines 48 and 1639).
- **Scope.** The description states that four proof routes follow no cited source (§§1.2, 4.2, 6.3, 9.2); the statements are standard, the routes are the drafting model's.
