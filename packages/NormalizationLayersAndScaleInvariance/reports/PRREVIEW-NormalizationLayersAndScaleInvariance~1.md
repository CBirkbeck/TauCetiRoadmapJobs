# Review of NormalizationLayersAndScaleInvariance (pull request #3418 at d2382c1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every formula, rank count, equality case and numerical Check was recomputed (including `n = 0, 1, 2`, constant inputs, `ε = 0`, `ε < 0` and `x̂ = 0`) and agrees with the README and with the ten Lean statements; all seven cited papers were read at their locators and support the statements as written. There are two small corrections (the empirical mean is already Tau Ceti's `TauCeti.finiteMean`; Sharma's page number is off by one) and two format notes, none blocking. Whether closed-form calculus of normalization layers is in the project's scope is left to the human reviewers.

## C01 — The empirical mean of 1.1 is the pinned Tau Ceti's `TauCeti.finiteMean`, which the roadmap neither uses nor cites

An implementer would build the mean and its first identities a second time. The pinned Tau Ceti defines `TauCeti.finiteMean R z = (card ι)⁻¹ • ∑ i, z i` for a finite family, with value `0` on the empty family (`TauCeti/Analysis/Convex/FiniteMean.lean`, line 50), and proves `TauCeti.sum_sub_finiteMean : ∑ i, (z i - finiteMean R z) = 0` (line 76), which is the step "the centred vector has coordinate sum `0`" used in 1.2 and 1.3. A scratch elaboration against the pins confirms `(∑ i, x i) / n = TauCeti.finiteMean ℝ (fun i => x i)` by `simp [TauCeti.finiteMean_eq_inv_smul_sum, div_eq_inv_mul]`. The sentence "Nothing in Mathlib or Tau Ceti defines these maps" (Scope and ownership, line 388) stays true of `N_ε` and `R_ε`, but the supplier contracts list Mathlib only.

Smallest change: add a `### From Tau Ceti` contract naming `TauCeti.finiteMean`, `TauCeti.finiteMean_of_isEmpty` and `TauCeti.sum_sub_finiteMean`, and either define `empiricalMean x` as `TauCeti.finiteMean ℝ (fun i => x i)` (importing `TauCeti.Analysis.Convex.FiniteMean`) or say in 1.1 that the two agree and keep the one-line body.

## C02 — Sharma's Eqs. (1.2) and (1.3) are on page 2 of the cited arXiv version, not page 1

A reader who opens page 1 finds only the title and abstract. In arXiv:1704.06292v1 the Introduction, with (1.1)–(1.3), is the second page and carries the printed number 2 (its text, lines 17–49). The locator "§1, p. 1" stands in 1.3 (line 111) and in the References (line 487); write "p. 2" in both. The equations and the identity as restated are correct.

## N01 — "the open roadmap" in Scope and ownership (lines 398 and 402) dates the text

Once NewtonTypeMethodsAndAlgorithmicDifferentiation and EquivariantLayersAndConvolutionalNetworks merge, "open" is false; name the roadmaps without it.

## N02 — "(Proved here for `ε ≠ 0`.)" in 2.2 and 2.3 can be read as restricting the theorem

The statements hold, and are stated, for every `ε` with the positivity hypothesis; the tag means that the cited paper covers only `ε = 0`. "The case `ε ≠ 0` is not in the cited source; its route is given here" would say so.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions | `(0,2)`, `(3,4)`, constant `c1`, `n = 0` | `μ=1, σ²=1, N_0=(−1,1)`; unbiased gives `σ²=2`; `‖R_0(3,4)‖² = 25/(25/2) = 2`; constant: `0/√ε = 0`, `0/0 = 0` | Checks true; divisor `n` pinned | none |
| 1.2 derivative of `N_ε` | general `n ≥ 1`; `n = 0`; `x=(0,1,2), ε=1, g=e₁` | product rule gives `r⁻¹(g − ḡ1) − r⁻³⟨z,g⟩z/n`; with `z = r x̂` equals display; instance `s·(7,−5,−2)/15` | agrees with Lean term (`innerSL … smulRight`) | none |
| 1.3 sum, norm, Samuelson | `(0,0,3)`, `(0,1,3)`, `n=1`, `n=2`, constant with `ε>0` | `x̂₃² = 2 = n−1`; `25/14 < 2`; `n=1`: `0 ≤ 0`, iff vacuous-true both sides; `n=2`: always equality, one other index; identity `n((n−1)σ² − zᵢ²) = (n−1)Σ(zⱼ+zᵢ/(n−1))²` expands to `(n−1)Σ_{j≠i}zⱼ² − zᵢ²` both sides | true, both directions of iff | none |
| 1.4 rescaling | `x=(0,2)`, `ε=1`, `a=2`; `a=−1`; root `≤ 0` | `N_1(2x) = (−2,2)/√5 = N_{1/4}(x)`; `N_1(x) = (−1,1)/√2 ≠`; `N_0(−x) = −N_0(x)`; `√(a²t) = a√t` also for `t ≤ 0` (both `0`) | true; `a > 0` needed | none |
| 2.1 projection form and rank | `(0,1,2), ε=0`; `n=2, ε=0`; `n=1, ε>0`; `n=0`; `ε<0`; `x̂=0` | `s·(1/6)[[1,−2,1],…]`, rank `1 = 3−2`; `DN_0 = 0`, rank `0 = 2−2`; `K = everything`, rank `0 = 1−1`; `0 = 0−1` in ℕ; coefficient `ε/(σ²+ε) < 0`, still rank `n−1`; `K = ℝ1`, rank `n−1` | Lean `if ε = 0 then n − 2 else n − 1` correct in all cases | none |
| 2.2 derivative of `R_ε` | `n=1, ε>0`; `x=0`; `n=0` | `d/dt t/√(t²+ε) = ε/(t²+ε)^{3/2} = q⁻¹·ε/q²`; `DR(0) = ε^{−1/2} id`; `1 − ‖x‖²/(nq²) = ε/q²` | true | none |
| 2.3 gradient identity | `n=2,(0,2),ε=0,g=e₁`; `n=3,(0,1,2),ε=1,g=e₁`; `n=0`; `γ=0` | RHS `1 − 1/2 − 1/2 = 0`, LHS `0`; RHS `(3/5)(26/75) = 26/125`, direct `(3/5)·78/225 = 26/125`; `0 = 0`; `0 = 0` | true; equality case `γ=0 ∨ ε=0 ∨ ⟨x̂,g⟩=0` correct | none |
| 2.4 Lipschitz, standardization | `n=2,(0,1),ε=3/10`; `n ≤ 1`; `y−x ∈ ℝ1`; `ε=0` | `σ²=1/4`, `ε/(σ²+ε) = 6/11`; `N ≡ 0`, `0 < ε^{−1/2}‖x−y‖`; `N(x)=N(y)`; `N_0(t,−t) = (1,−1)`, no constant | true; `‖DN(0)‖ = ε^{−1/2}` needs `n ≥ 2`, as stated | none |
| 2.5 Lipschitz, RMS | `n=0`, `n=1`, segment through `0` | no distinct points, `IsLeast` guarded by `1 ≤ n`; `q⁻¹ < ε^{−1/2}` iff `z ≠ 0`; one parameter at most | true | none |
| 3.1 orthogonality, degree −1 | `F = w₁²/‖w‖²`, `w=(1,1)`, `c=2`; `w=0` | `∇F = (1/2,−1/2) ⊥ w`; at `2w`: `(1/4,−1/4) = ½∇F(w)`; `⟨·,0⟩ = 0` | true; library lemma with `w ≡ 1`, `w' = 0` gives `DF(w)w = 0` | none |
| 3.2 gradient descent | generic step; `η_t < 0`; `η_t = 0` | `‖w−η∇‖² = ‖w‖² + η²‖∇‖²` (cross term 0); `‖w‖·(η/‖w‖²)·‖w‖∇F(w) = η∇F(w)`; norms nondecreasing for any sign | true; all four Lean conjuncts follow | none |
| Layer 3 example (smoothed normalization) | `c > 0`, `w = 0` | `N_{ε‖cw‖²}(cAw) = N_{ε c²‖w‖²/c²}(Aw)`; `w=0` trivial | scale-invariant | none |
| C01 mean | `n = 0`, general | `(∑ x i)/n = finiteMean ℝ x` elaborated | same object | cite it |

- Source locators checked against the text: 21 (Ioffe–Szegedy 2, Ba–Kiros–Hinton 3, Zhang–Sennrich 3, Santurkar et al. 3, Kim et al. 1, Arora–Li–Lyu 5, Sharma 2 equations and its page, which is C02; the rest agree).
- Library declarations opened at the pin: the 24 Mathlib names of the supplier contracts, all present with the cited behaviour (for example `HasFDerivAt.apply_self_eq_smul_of_eventuallyEq`, `Mathlib/Analysis/Calculus/LineDeriv/Basic.lean` line 285; `Submodule.norm_starProjection`, `Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean` line 437; `lipschitzWith_of_nnnorm_fderiv_le`, `Mathlib/Analysis/Calculus/MeanValue.lean` line 515); Tau Ceti `TauCeti/Analysis/Convex/FiniteMean.lean` lines 50 and 76.
- Cross-roadmap citations resolved: 4 (RobustnessCertificates and FirstOrderOptimization on main; NewtonTypeMethodsAndAlgorithmicDifferentiation Layers 7–8 and EquivariantLayersAndConvolutionalNetworks at their open heads); none is a supplier.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10). The 16 elaborated signatures were compared with the README statements: no binder lost, `(n − 1)` in 1.3 is real subtraction, the rank in 2.1 is natural subtraction, as the README says.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `simp` with the definitions unfolded): none of the 10 theorems closes. No padding.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Headline theorems (projection form and rank; gradient identity; two Lipschitz theorems; gradient descent on scale-invariant functions) are all stated in `Suggested.lean`; none is declared not statable.
- Duplication by object: searched the pinned Mathlib and Tau Ceti, the roadmaps on main and the open heads for batch/layer/RMS normalization, Samuelson's inequality, scale-invariant functions, empirical variance. Only the mean (C01) exists. KMeansAndHierarchicalClustering declares a different `ScaleInvariant` in its own namespace (clustering functions); no clash of fully qualified names.

Overlap check: read SoftmaxCrossEntropyAndAttention, RobustnessCertificates, FirstOrderOptimization (and NewtonTypeMethodsAndAlgorithmicDifferentiation, EquivariantLayersAndConvolutionalNetworks); nothing shared. SoftmaxCrossEntropyAndAttention lists layer normalization as not treated; RobustnessCertificates has no normalization layer; FirstOrderOptimization has no scale-invariant losses.

Source independence: 11 passages compared with 7 sources, none shared beyond formulas and standard names; largest share Arora–Li–Lyu, Ioffe–Szegedy and Santurkar et al., 5 each of 26 citations; contents compared with Arora–Li–Lyu (§§2.1–2.5 against Layer 3, two sections whose order 3.1 → 3.2 the dependency forces): independent.

Research link: Layer 2 sharpens Santurkar–Tsipras–Ilyas–Madry (2018), Theorem 4.1, to an identity and extends Kim–Papamakarios–Mnih (2021), Appendix N; Layer 3 is the mechanism of Arora–Li–Lyu (2018), Lemma 2.4 and Theorem 2.5, whose convergence rates build on it. Rests on the README and on the papers read.

## Not verifiable

- The credited formalizations (brettkoonce/lean4-mlir at 855ff2a5, PerAlexandersson/RealRooted at 2691f2e, TUMcps/CORALean at 3df90e5) were not opened: the declaration names, their statements and the licences given in the README are taken on the author's word.
- Samuelson (1968) was not read; the README cites it only through Sharma's attribution.

## Source issues

- **Misprint** in Sharma, arXiv:1704.06292v1, at §1, p. 2, before Eq. (1.2): the source says the mean of the remaining sample is one n-th of the sum over the other indices, summing the fixed term; it should be the sum of the other `n − 1` values divided by `n − 1`; affects nothing.
- **Error** in Ioffe–Szegedy, arXiv:1502.03167v3, at §3.3, p. 5: the source says the batch-normalized output is unchanged when the weights are multiplied by any scalar; it should be any positive scalar (a negative one flips the sign, zero gives a constant batch); affects a stated result.
- **Gap** in Kim–Papamakarios–Mnih, arXiv:2006.04710v2, at Appendix N, p. 24: the source says that at inputs with all coordinates equal the Lipschitz constant is zero and discards them; it should treat them, since for `D ≥ 2` the Jacobian there is nonzero, of the largest scale `ε^(−1/2)`; affects the proof.

## For the human reviewers

- **Scope.** The headline results are closed-form calculus for two explicit maps on `ℝⁿ` and a Pythagoras identity for gradient descent; the sources are machine-learning conference papers (ICML, NeurIPS, ICLR) and arXiv texts. Whether this is in scope is yours to decide.
- **Scope.** Sharma (arXiv:1704.06292v1, stat.OT) is an unrefereed note; it is used only for the classical Samuelson inequality (J. Amer. Statist. Assoc. 1968), which the README also names.
- **Licence.** The README credits the author's own Lean project (lean4-mlir, stated BSD-3-Clause) and RealRooted (stated Apache-2.0); neither repository was opened here, so reuse and licences were not checked. The Lean statements are on different carriers and under different names than the credited declarations, per the README.
