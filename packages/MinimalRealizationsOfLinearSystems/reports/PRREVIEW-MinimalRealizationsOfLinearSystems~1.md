# Review of MinimalRealizationsOfLinearSystems (pull request #3365 at 7763d3d)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason of scope: the theorem that a realization is minimal exactly when it is controllable and observable, and that minimal realizations are unique up to a unique change of coordinates, is declared "not a target" because repositories outside Mathlib and Tau Ceti prove a special case, so at this roadmap's generality nobody owns it. Every statement that is in the roadmap survived the adversarial pass: the eight theorems, their Checks and all sixteen Sontag locators and the De Schutter locator were recomputed or read at the source, and none is wrong. There are no small corrections and two format notes; two points are left for the human reviewers (the licence of an outside repository the text invites implementers to reuse, and the hosts of the two source PDFs).

## R01 (P2) — The characterisation and uniqueness of minimal realizations (Sontag, Theorem 27) are excluded as "not targets" on the strength of outside repositories, and so are owned by nobody at this roadmap's generality

A reader of a roadmap called "minimal realizations of linear systems" expects the two theorems that describe them: a realization has least dimension if and only if it is controllable and observable, and two controllable and observable realizations of the same sequence are similar. The scope section (README lines 424–432) sets them aside with "Not targets, because public Lean developments prove them", and then says of the same statements that "over a general field and with different numbers of inputs and outputs these remain statements an implementer of 2.1 and 2.2 will want as lemmas". By the README's own description (lines 448–460) the cited development treats real plants with equally many inputs and outputs; it is neither Mathlib nor Tau Ceti, and no roadmap on main or in an open pull request states these results (searched all open heads and main for minimal realizations, McMillan degree and Markov parameters: only this roadmap). The repository's checklist asks a roadmap to cite existing work and still build the mathematics here; it does not let an outside repository stand in for a target. As it is, the routes of 2.1 and 2.2 each prove a piece inline (minimal ⇒ controllable and observable; the change of coordinates `T` with `O = O*_N T`), and the general statements, which later roadmaps on balanced or canonical forms will cite, have no home.

Both are statable at the pins with the definitions already in `Suggested.lean`, and both are true for empty `m`, `p` and `r = 0` (checked: with `m` empty the sequence is trivial, the least dimension is `0`, and a pair on `Fin r` is controllable only for `r = 0`). The smallest change: add a section to Layer 2 (a new number, say 2.3, so nothing is renumbered) with (a) for a realization `(A, B, C)` of `M` on `Fin r`: `IsLeast (realizationDims M) r ↔ IsControllable A B ∧ IsObservable A C`; (b) for two controllable and observable realizations of `M` on `Fin r`, exactly one invertible `T` has `T A₁ = A₂ T`, `T B₁ = B₂`, `C₁ = C₂ T` (uniqueness of `T` holds because the reachability matrix of the first triple is onto); locator Sontag, Theorem 27, p. 286, with Corollary 6.5.4, p. 284, for the reduction to a controllable and observable realization. State both in `Suggested.lean`, replace the paragraph "Not targets, because …" by an ownership sentence, and keep *Prior formalization* as the citation of the outside work. The routes of 2.1 and 2.2 may then cite the new section or stay as they are.

## N01 — The module docstring of `Suggested.lean` does not say whether every headline is stated

It says the file "states the roadmap's theorems"; one clause that every headline theorem of the README is statable at the pins and stated (or which is not) would let a reader match the file against the README without counting.

## N02 — "as recorded by De Schutter" in the last References bullet reads as covering all three attributions

De Schutter's report records Ho and Kalman (1966) and Tether and Kalman, but does not mention Kronecker (no occurrence in the text); Sontag does. Attach the clause to the Tether–Kalman item, or name the source of the 1881 attribution.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, conventions | Fibonacci triple; `A = 0, B = C = I₂`; `s, t = 0` | `C Aᵏ B = 0,1,1,2`; ranks `2` for `s,t ≥ 1`; empty matrix rank `0`; `IsSolution` at pin has the same shape | sound | none |
| 1.1 copied definitions | compared with LinearSystemsAndControl `Suggested.lean` lines 33–39, 124–130 on main | four bodies identical; namespaces differ, so no shared qualified name | sound | none |
| 1.2 forms | `d = 0`; `m` empty; `A₀ = [[1,1],[0,2]]`, `α = (−2, 3)` | empty triple, `M = 0`; controllability form `A = [[0,−2],[1,3]]`, `[B, AB] = I₂`; recursion `M(k+2) = 3M(k+1) − 2M(k)` holds for `k < 8` | sound | none |
| 1.3 TFAE | `M = 0`; `p` or `m` empty; `2^{k²}`; `0,1,0,…`; naturals | all four hold with order `0`, `Q = 1`; Hankel ranks of `2^{k²}`: `1,2,3,4,5` (unbounded); `Q = 1`, `P = X`; `(1−X)²·∑(k+1)Xᵏ = 1` | sound | none |
| 1.3 route (ii ⇒ iii, iii ⇔ iv) | coefficient of `X^{k+d}` with `Q = 1 − ∑ α_j X^{d−j}`; `d = max q (e+1)` | `M(k+d) − ∑ α_j M(k+j)`; indices `k+d−j ≥ k`, `k+d > e` | sound | none |
| 2.1 rank = McMillan degree | `r = 0`; `0,0,1,0,…`; `p = 2, m = 1` triple | ranks `0`; `N = 1,2,3,4`: `0,1,3,3`, `r = 3`; block ranks `1,2,2` for sizes `1,2,3`, `r = 2` | sound | none |
| 2.2 Ho's construction | Fibonacci `N = 2`; `0,1,0,…` with `N = 1`; `M = 0`, `r` forced `1`; `r = 0` | `H⁻¹H⁺ = [[0,1],[1,1]]`, `C Aᵏ B = 0,1,1,2,3`; `H = [0]` gives empty triple ≠ `s`; every `A` solves `0·A·0 = 0`; unique empty `A` | sound | none |
| 3.1 finite determination | `n₁ = n₂ = 1` (`1,1,…` vs `1,2,4,…`); `n₁ = n₂ = 0` | agree on `1 < 2` terms, differ; both zero | sound, sharp | none |
| 3.2 partial realization | `n = 0`; `D = (0,1)`, `n = 1`; `0,1,1,2`, `n = 2`; induction step of the route | unique `M = 0`; rank `H₁,₁ = 0 ≠ 1`, no `1×1` triple with `cb = 0`, `cab = 1`; ranks `2,2,2`; row relation used at index `j−n+l ≥ n` | sound | none |
| 3.3 minimal recursion | `I₂,0,0,…`; `r = 0`; `p = 2, m = 1` triple | degree `2`, recursion of order `1`; unique empty `α`; `charpoly = X² − 3X + 2` | sound | none |
| 3.4 Kronecker | five Checks; `P = Q = 1+X`; `P = 0` | formula / stable rank: `2/2`, `2/2`, `3/3`, `4/4`, `1/1`; `2/1` (not coprime); `1/0` | sound | none |
| 3.4 transfer-function remark | `q(z) = z^d Q(1/z)`, `p(z) = z^{d−1}P(1/z)` | `deg q = d` (`Q₀ ≠ 0`); `q(0) = Q_d`, `p(0) = P_{d−1}`, not both `0` | sound | none |
| R01 proposed targets | `m` empty; `r = 0`; uniqueness of `T` | least dimension `0`; controllable on `Fin r` iff `r = 0`; `T R₁ = R₂` with `R₁` onto | true | add as targets |

- Source locators checked against the text: 16 of Sontag1998 (lines 12271–12949: Lemma 6.5.5, Cor. 6.5.6, (6.20), Cor. 6.5.7, Thm 27, Remark 6.5.12, Thm 28, Prop. 6.6.1, Cor. 6.6.2–6.6.3, Lemma 6.6.4, Remark 6.6.5, Cor. 6.6.6, Ex. 6.6.8, Lemma 6.6.9, Prop. 6.7.1, Ex. 6.7.3), all on the stated printed pages; 1 of DeSchutter2000 (lines 466–498, printed pp. 10–11).
- Library declarations opened at the pin: 38 Mathlib names of the supplier contracts, each in the file the README names (for example `Matrix.rank_submatrix_le`, `Mathlib/LinearAlgebra/Matrix/Rank.lean` line 298, arbitrary row and column maps; `LinearRecurrence.IsSolution`, `Mathlib/Algebra/LinearRecurrence.lean` line 69); none missing.
- Cross-roadmap citations resolved: 6 declarations of LinearSystemsAndControl on main (1.2, 1.4, 1.6, 2.2 twice, and the definitions of 1.1 and 2.1), each with the statement the routes use.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `sorry` the only warning (8). `#check` types compared with the README: three definitions drop `[Fintype m] [Fintype p]` (and `blockHankel` `[Field K]`), which their bodies do not need; every theorem carries its binders.
- One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `tauto`, `aesop`): closes none of the 8 theorems.
- Duplication by object: pinned Mathlib and Tau Ceti have no controllability, Markov parameters, block Hankel matrices or McMillan degree; Tau Ceti's two Hankel files concern Hardy-space operators and positive semidefinite sequences.
- Automatic checks: all passed at this head.

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl, ParametricApproximationAndModelReduction, KalmanLQGAndSeparation, and also HankelFormsAndRealMomentProblems and FastAndNonequispacedFourierTransforms §7.2; controllability and observability are owned by LinearSystemsAndControl (copied here, as the two open roadmaps also do), Hankel singular values and balanced truncation by ParametricApproximationAndModelReduction (excluded here), real scalar Hankel sections by HankelFormsAndRealMomentProblems, Hankel ranks of exponential sums over ℂ by FastAndNonequispacedFourierTransforms; nothing has two owners.

Source independence: 9 passages compared with 2 sources (the definition of realization, the block Hankel matrix, the proofs of Prop. 6.6.1, Cor. 6.6.3, Cor. 6.6.6, Lemma 6.6.9 and Prop. 6.7.1, Exercise 6.7.3, De Schutter §3.3.2), none shared; largest share Sontag1998, 16 of 17 locators; contents compared with Sontag1998 §§6.5–6.7: independent (Layer 1 draws on all three sections, Layer 2 on §6.5 and De Schutter, Layer 3 on §§6.6–6.7; the order is forced by 1.2 → 1.3 → 2.1 → 2.2, 3.2, 3.4).

Research link: Kalman's realization theory: Ho and Kalman (1966), Tether and Kalman's partial realization (around 1970), Kronecker (1881), as given in the README's references and in De Schutter (2000), whose survey places them under model reduction and subspace identification; rests on the README and DeSchutter2000 §§1, 3.

## Not verifiable

- The counts of the random-instance Checks (60 triples per field in 2.1, 381 instances in 2.2, 450 pairs with 83 agreeing in 3.1, 530 instances in 3.2): not rerun; the statements they test were checked on the instances in the table.
- The contents of the outside Lean repositories described under *Prior formalization* (commits, file names, what each proves): not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The README (lines 448–460) says powerlib-personal has no licence file and that "an implementer may reuse these arguments" from it; whether that invitation should stand is yours to decide.
- **Licence.** Both sources were read from the authors' own sites (Sontag's laboratory site; De Schutter's publication site), hosts the sources service does not classify; I vouched for them as author pages.
