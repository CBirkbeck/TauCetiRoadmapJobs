# Review of SoftmaxCrossEntropyAndAttention (pull request #3419 at b63601c)

**Verdict:** accepted

**Summary.** Accepted: every statement of both layers was recomputed at its degenerate cases and against its Checks, and the locators into Nair, Gao–Pavel, Kim–Papamakarios–Mnih and Vaswani et al. were read in the texts; no stated result or sentence was found false. There are three small corrections (a missing citation of StatisticalLearningTheory 1.3 for the entropy-plus-divergence identity, a helper definition that restates Mathlib's sup-norm operator norm of a matrix, and an open neighbour missing from Scope) and two format notes, none blocking. For a human: the Goodfellow–Bengio–Courville locators could not be read through a classified source, the credited outside Lean repositories were not opened, and the sharp constant of 1.3 rests on a 2025 preprint.

## C01 — The identity and the lower bound in the route of 1.5 are StatisticalLearningTheory 1.3, which is on main and is not cited

A reader of 1.5 and of Scope is told that the decomposition of the cross-entropy into entropy plus divergence, and the bound by the entropy, come from Tau Ceti's tilted change-of-reference identity and its Donsker–Varadhan formula. The finite statement itself is already a target of a roadmap on main: StatisticalLearningTheory 1.3 (`crossEntropy_eq_entropy_add_relEntropy`, README line 218) states, for probability vectors `p`, `q` on `Fin K` with `q_j > 0` wherever `p_j > 0`, that `−Σ p_j log q_j = −Σ p_j log p_j + Σ p_j log(p_j / q_j)` and that the left side is at least the entropy. With `q = softmax z` (all coordinates positive) this is the first display of the route of 1.5 (line 221) and the inequality at line 226.

The smallest change: in the paragraph after the route (lines 234–239) and in the Tau Ceti bullet of Scope (lines 477–484), name StatisticalLearningTheory 1.3 as the owner of the finite identity and of the inequality, keeping the Tau Ceti declarations as the measure-theoretic form; 1.5 then adds the equality case and the non-attainment. The `*Needs:*` line can stay as it is, since the route reproves the step from `klFun`.

## C02 — `maxAbsRowSum` restates Mathlib's sup-norm operator norm of a matrix

Conventions (line 46) and 2.5 introduce the largest absolute row sum as a new definition, and the supplier contracts do not mention that Mathlib has it. At the pin, `Mathlib/Analysis/Matrix/Normed.lean` provides the norm `Matrix.linftyOpNormedAddCommGroup` under `open scoped Matrix.Norms.Operator`, and `Matrix.linfty_opNNNorm_def` (line 294) says `‖A‖₊ = Finset.univ.sup fun i ↦ ∑ j, ‖A i j‖₊`, which is the body of `maxAbsRowSum` word for word. An implementer would otherwise rebuild its API (submultiplicativity, the bound on `mulVec`) that Mathlib already proves for that norm.

Either state 2.5 with Mathlib's norm under the scoped instance, or keep the definition (it avoids a scoped instance in the statement) and say in Conventions and under "From Mathlib" that it equals `‖W‖₊` for `Matrix.linftyOpNormedAddCommGroup` by `Matrix.linfty_opNNNorm_def`.

## C03 — Scope does not draw the boundary with StructuredBlockOperators, whose Layer 5 plans row-wise softmax and its stability

Scope goes through the neighbours "item by item" but omits the open roadmap StructuredBlockOperators (pull request #260, a draft). Its ownership list claims "stable row normalization/softmax adapters under explicit analytic hypotheses" (its README, line 29), and its Layer 5 (lines 166–177) plans row-wise softmax on finite matrices, a stability bound "under a specified norm and bounded logits", and segment-uniform attention as an instance of its block application. The row-wise softmax map and its perturbation bound are 1.1 and 1.3 here (1.3 gives the global constant `1/2` with no bound on the logits), so two open texts name the same map without either citing the other.

One bullet in Scope would settle it: this roadmap owns the softmax map, its Jacobian and its Lipschitz constants; block-constant structure under row-wise softmax, operation counts and certified approximate attention are StructuredBlockOperators', which would take the stability bound from 1.3.

## N01 — "the open roadmap …" is a statement about the state of pull requests

Scope, lines 493–501, calls HopfieldNetworks, ReinforcementLearningConvergence, EquivariantLayersAndConvolutionalNetworks and NewtonTypeMethodsAndAlgorithmicDifferentiation "the open roadmap"; the phrase goes out of date when they merge. The roadmap's name alone is enough.

## N02 — "at most `log N` for `N ≥ 3`" in 2.4 holds for every `N ≥ 1`

`φ(log N) = e N log N ≥ N − 1` already for `N = 1` (`0 = 0`) and `N = 2` (`3.77 ≥ 1`; indeed `φ⁻¹(1) ≈ 0.278 < log 2`). The restriction is the source's and is harmless; it can be dropped.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Jacobian `diag p − ppᵀ` | `ι` empty; one coordinate; `z = 0` on `Fin 4` | zero map both sides; `1 − 1 = 0`; diagonal `3/16`, off-diagonal `−1/16` | holds; matches Gao–Pavel Prop. 2 (`λ = 1`) |
| 1.2 kernel, range, rank | `card ι = 0, 1`; `p = (1/6, 1/3, 1/2)` | kernel whole space = span of `1`; range `{0}`; ranks `0, 0`; rows `(5/36, −1/18, −1/12)` etc. sum `0`, rank `2` | holds; natural subtraction gives the right rank at `0` and `1` |
| 1.3 sup-norm bound and attainment | `n = 2`, `n = 3` at `(log 2, 0, 0)`; general `n ≥ 2` | row sums `2p_i(1 − p_i)`: `1/2, 3/8, 3/8`; `p_i = (n−1)/(2(n−1)) = 1/2` | holds; Nair Thm 1, Prop. 2(a) |
| 1.3 Euclidean equality case | `n = 2` at `(0,0)` and `(0,1)`; `n = 3`, `p = (1/2,1/4,1/4)` | eigenvalue `1/2`; `2e/(1+e)² ≈ 0.393`; minors of `I/2 − J`: `1/4`, `1/16`, `1/64` | holds; equality forces `n = 2`, `p = (1/2, 1/2)` |
| 1.3 `lipschitzWith_softmax` lower bound | `card ι = 1`; `x_T = T(e_a + e_b)`, `v = e_a − e_b` | constant map, `0`-Lipschitz; `vᵀJv/‖v‖² = e^T/(2e^T + n − 2) → 1/2` | holds; hypothesis `card ι ≥ 2` needed and present |
| 1.4 gradient and convexity | `y = (−1, 0)` at `(0,0),(2,0),(4,0)`; `y = (2, −1)`; `y = (1,1)`, `z = 0` | `−0.693, −0.127, −0.018`, midpoint above chord; `lse − 2z₀ + z₁`; gradient `0` | holds; `Σ y ≥ 0` is needed |
| 1.5 minimizers | `ι` empty; one class; `e_0` on three classes, `z = (T,0,0)`; `y` with a zero | hypothesis false; value `0` for all `z`; `log(1 + 2e^{−T}) > 0`; gap `log(1 + k e^{−T}) → 0` | holds in both directions of both equivalences |
| 2.1 derivative and transpose | `M = 1`; `d = 0`; general regrouping of `Σ dP ⊙ dO Vᵀ` | weights `1`, back-scores `0`; scores `0/0 = 0`; `Σ dS_ij P_ij(G_ij − Σ_l P_il G_il)` | holds; Lean defs match the formulas entry by entry |
| 2.2 identification and covariance form | `k = 0`; `N = 1`; general `H` | both sides scores `0`; `Cov = 0`, derivative `HB`; `Σ_j P_ij x_j(x_j − x̄_i)ᵀ = Cov_i` | holds; transpose convention against KPM (12) confirmed |
| 2.3 not Lipschitz | `X_r = (0, ru, 0, …)`, `h_0 = Au`; `N = 1`; `W_Q = (1,0)`, `W_K = (0,1)` | row 0: `(1/N)(Au)ᵀB + r²(N−1)/N² ‖Au‖² uᵀB`; linear; `W_Q W_Kᵀ = 0` | holds; `A ≠ 0`, `B ≠ 0`, `N ≥ 2` each needed |
| 2.4 variance bound and attainment | `N = 1`; `N = 2`; `m = 0`; extremal configuration | `0 ≤ c`; `0.27846·e^{1.27846} = 1.0000`; sum `0`; `c(1+c)/(1+c) = c` | holds; `max (t−c)e^{−t} = e^{−1−c}` at `t = c + 1` |
| 2.5 Lipschitz constant | `N = 0`; `N = 1`, `D=E=H=m=1`, weights `1`; `m = 0`; `H = 0` | constant `toNNReal` of negative is `0`, one-point domain; map `x ↦ x`, bound `1`; map `0` | holds; blocks (25), (26) rederived, bound `(4c + 1/√m)‖W‖∞‖Wᵀ‖∞` rederived for free `m`, `E` |
| Scope: Tau Ceti tilted identity applies | `f = max z − z` | `f ≥ 0`, as `klDiv_tilted_neg_add_ofReal_neg_log` requires | consistent |

- Source locators checked against the text: 21 (Nair: Section 1, Lemma 2, Theorem 1, Proposition 2; Gao–Pavel: Propositions 1, 2, 4, Lemma 4; Kim–Papamakarios–Mnih: (7), Theorems 3.1, 3.2, Appendices A, C with (12), (13), Lemmas F.1–F.4, (25), (26), (33); Vaswani et al. §3.2.1 (1)).
- Library declarations opened at the pin: 25 (19 Mathlib names of the supplier contracts by `#check`; `Matrix.linfty_opNNNorm_def`, `Mathlib/Analysis/Matrix/Normed.lean:294`; five Tau Ceti declarations, among them `LogisticNormal/PDF.lean:108`, `KullbackLeibler/Tilted.lean:72`, `KullbackLeibler/Variational.lean:378`).
- Cross-roadmap citations resolved: 11 (PolicyGradientMethods 3.1, StatisticalLearningTheory, StandardDistributions, GaussianComparisonInequalities, DiscriminantAnalysisAndLogisticRegression Layer 3, RobustnessCertificates, FirstOrderOptimization on main; HopfieldNetworks, ReinforcementLearningConvergence, EquivariantLayersAndConvolutionalNetworks, NewtonTypeMethodsAndAlgorithmicDifferentiation Layers 7–8 at their open heads).
- Elaboration: a scratch copy with `#check @name` for all 31 declarations elaborates; each type agrees with its README statement. `softmaxJacobian` does not carry `[Fintype ι]`, correctly: its body does not use it.
- One-tactic probe: none of the 12 theorems closes by `simp`, with or without unfolding the definitions.
- Automatic checks: all passed at this head; dependency check `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.
- Pull-request text: title and description agree with the head (new roadmap, 12 theorems, 19 definitions, Mathlib only).
- Overlap check: read NormalizationLayersAndScaleInvariance, PolicyGradientMethods, StructuredBlockOperators, HopfieldNetworks, StatisticalLearningTheory; tabular softmax: PolicyGradientMethods 3.1 (cited); finite entropy-plus-divergence identity: StatisticalLearningTheory 1.3 (C01); the softmax map and its Lipschitz constants: this roadmap, StructuredBlockOperators Layer 5 being a draft outside the merge order with no stated softmax theorem (C03).

Source independence: 14 passages compared with 4 sources, none shared; largest share Kim–Papamakarios–Mnih, 9 of 19 citations in the layers; contents compared with Kim–Papamakarios–Mnih (§3.1, §3.2, Appendices A–F): independent, 2.1 and all of Layer 1 come from elsewhere and 2.4 before 2.5 is forced by the `*Needs:*` line of 2.5. Goodfellow–Bengio–Courville could not be read.

Research link: 1.3 is Nair (2025), Theorem 1 and Proposition 2, sharpening Gao–Pavel (2018), Proposition 4; 2.3–2.5 are Theorems 3.1 and 3.2 of Kim–Papamakarios–Mnih (ICML 2021), which that paper uses for invertible residual self-attention. Rests on the sources read.

## Not verifiable

- Goodfellow–Bengio–Courville, §3.13 (3.51) pp. 72–73, §6.2.1.1 p. 175, §6.2.2.3 (6.30) p. 181: the book's own site is in no licence class of the sources service and its address names no author, so the fetch was refused; no cached copy. The facts cited (entropy plus divergence, `log softmax(z)_i = z_i − lse(z)`) are elementary and were checked by computation, the page numbers were not.
- The credited outside Lean repositories (lean4-mlir, atlas-lean, math-proof/lemma, SpinGlass, cslib-frontier): not opened; the declaration names and what each proves are as the README gives them.

## Source issues

- **Error** in Kim–Papamakarios–Mnih 2021 (arXiv:2006.04710v2) at Theorem 3.1 with its standing assumption in §3.1, p. 3, and Appendix C, p. 11: the source says dot-product multihead attention is not Lipschitz whenever the four weight matrices are nonzero; it should be that the product of the key and query matrices is nonzero (and the output projection does not kill the values), since `D = 2`, `H = 1`, `W_K = e₁e₁ᵀ`, `W_Q = e₁e₂ᵀ` gives uniform weights and a linear map; affects a stated result.
- **Error** in Nair 2025 (arXiv:2510.23012v1) at Appendix A.4, p. 17: the source says a matrix and its transpose have the same induced `ℓ^p` norm for every `p`; it should be the transpose has the norm of the conjugate exponent (the row `(1, 1)` has sup-norm `2`, its transpose `1`); affects a stated result (the contraction factor of its Theorem 4).
- **Misprint** in Nair 2025 (arXiv:2510.23012v1) at Appendix A.4, heading, p. 17: the source says the section proves Theorem 3; it should be Theorem 4, the convergence of the double-softmax iteration; affects nothing.
- **Misprint** in Nair 2025 (arXiv:2510.23012v1) at Appendix A.3, proof of Lemma 4, p. 15: the source says the off-diagonal entries of `Diag(s) − ssᵀ` at `s = (1/2, 1/2, 0, …)` are `1/4`; it should be `−1/4`; affects nothing.

## For the human reviewers

- Scope: the subject is the analysis of machine-learning layers; the sharp constant of 1.3 rests on Nair, arXiv:2510.23012v1 (October 2025), an unrefereed preprint; Layer 2 rests on Kim–Papamakarios–Mnih (ICML 2021). The mathematics of 1.3 was rederived here independently.
- Licence: Scope credits five public Lean repositories (lean4-mlir, BSD-3-Clause, by the pull request's author; atlas-lean; math-proof/lemma; SpinGlass; cslib-frontier) at README lines 509–559. None was opened, so `Suggested.lean` was not compared with them.
- Not tested: Goodfellow–Bengio–Courville (2 of 19 layer citations) could not be read; its wording was not compared with README 1.4 and 1.5.
