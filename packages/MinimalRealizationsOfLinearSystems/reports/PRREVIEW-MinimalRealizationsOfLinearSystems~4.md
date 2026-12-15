# Review of MinimalRealizationsOfLinearSystems (pull request #3365 at 51712da)

**Verdict:** accepted

**Summary.** Accepted: no finding. On this head the roadmap takes controllability and observability from the pinned Tau Ceti library instead of copying them, and every statement, Check, source locator and library citation was recomputed or reopened; the eight targets are true on every instance tried, the two theorems proved in `Suggested.lean` elaborate without `sorry`, and the one supplier citation (LinearSystemsAndControl 1.6) states what the route of 2.1 uses. There are two small corrections (the pull request's title still omits the minimal-realization theorems; one Check of 2.2 describes its counterexample loosely) and one format note, none blocking. A licence question about the outside Lean repositories is left for the human reviewers.

## C01 — The title of the pull request does not name the minimal-realization theorems of 2.3

The title lists "realizability, Hankel rank and McMillan degree, Ho's construction, partial realization, Kronecker's theorem". The roadmap's name-giving results, that a realization has least dimension exactly when it is controllable and observable and that such realizations are related by exactly one change of coordinates (2.3, `isLeast_realizationDims_iff` and `existsUnique_similarity`), are a headline of the README's summary and a bullet of the description, but a reader of the title alone does not learn that they are here. This was raised on the previous head and the title is unchanged. Adding "minimal realizations (controllable and observable, unique up to similarity)" to the title's list would make it describe the change.

## C02 — The first Check of 2.2 says the construction "yields the empty triple", but for that instance the equation for `A` has no solution

In the Check that `Fintype.card n ≤ N` is needed (README line 257), `s = 0, 1, 0, 0, …` and `N = 1` give `H = [0]` of rank `0` and `H⁺ = [s₁] = [1]`. With `O` of size `1 × 0` and `R` of size `0 × 1`, the product `O A R` is the `1 × 1` zero matrix for the only (empty) `A`, so `O A R = H⁺` reads `0 = 1`: it is the existence half of the theorem's conclusion that fails, while the clause "every solution gives a realization" holds vacuously. The Check's sentences are true (the only triple available is the empty one, and it realizes `0`), and the instance does show that the hypothesis is needed, but a reader is led to look for the failure in the wrong clause. Adding "and `O A R = 0 ≠ [1] = H⁺`, so no `A` exists" would say which conclusion fails.

## N01 — Two theorems of `Suggested.lean` carry full proofs

`existsUnique_similarity` and `eq_of_forall_lt_add` are proved (about 110 lines) in a file otherwise made of statements; the README says so and marks both as not targets, so nothing is misleading. If the proofs are meant for the library, a sentence in the module docstring saying that they are to be moved there with the statements would tell an implementer what to do with them.

## Verified sound

Previous review (accepted at f2cdbb8, no findings). Its C01 (title) is not repaired: the title is unchanged, raised again as C01. Its N01 (LinearSystemsAndControl declarations without their namespace) is repaired: the only roadmap declaration still cited is written `TauCetiRoadmap.LinearSystemsAndControl.exists_kalmanDecomposition` (README lines 195 and 685), and the others are now Tau Ceti's `Matrix.…` names.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, conventions | Fibonacci triple; `s` or `t = 0`; order `0`; Sontag's indexing and series | `C Aᵏ B = 0,1,1,2`; empty matrix rank `0`; empty sum gives `M = 0`; Sontag's series is `X` times ours, rationality transfers with `n = max(deg Q, deg P + 1)` | sound | none |
| 1.2 forms | `d = 0`; `α = (−2, 3)` from `X² − 3X + 2`; transposed sequence | empty triple; controllability form `A = [[0,−2],[1,3]]`, `B = e₁`, `[B, AB] = I₂`; `Bᵀ(Aᵀ)ᵏCᵀ = (C AᵏB)ᵀ` | sound | none |
| 1.3 TFAE | `M = 0`; `p` or `m` empty; `2^{k²}`; coefficient of `X^{k+d}` in both series directions | all four hold with order `0`, `Q = 1`; entry clause vacuous and `M = 0`; Hankel matrix is diagonal·Vandermonde(4ⁱ)·diagonal, determinants `≠ 0`; `M(k+d) − ∑ α_j M(k+j)` | sound | none |
| 2.1 rank = McMillan degree | 1500 random triples over 𝔽₂, 𝔽₃, 𝔽₅, dimension `0`–`3`, `m, p ∈ {0,1,2}`, all `s, t ≤ n + 2`; 43 scalar sequences over 𝔽₂ by listing all triples of dimension `≤ 3`; `0,0,1,0,…` | violations of `≤ r` or of `= r` for `s, t ≥ r`: `0` of 1500; least dimension ≠ stable rank: `0` of 43; `1 × 1` rank `0 < 3` | sound | none |
| 2.2 Ho's construction | 788 factorizations with `r > 0` (`N = max(n,1)` and `n + 1`), solving for `A` by exhaustion; Fibonacci `N = 2`; `0,1,0,…` with `N = 1`; `M = 0`, `r = 1` | unique `A`, triple reproduces `2n + 8` terms, controllable and observable: 788 of 788; `H⁻¹H⁺ = [[0,1],[1,1]]`; `O A R = 0 ≠ [1]`, no `A`; every `A` solves | sound | C02 |
| 2.3 least ⇔ controllable and observable | the same 1500 triples; Check triple `A = [[0,0],[1,0]]`; `m` empty | equivalence 1500 of 1500; `[B, AB] = I₂`, `C A = 0`, sequence `1,0,0,…` also on one state; controllable only for `r = 0` | sound | none |
| 2.3 unique similarity | elaborated proof; `(1,1,0)` against `(0,1,0)`; `(0,0,0)` with itself | no `sorry` in the declaration; `T = 1` forced, `1·1 ≠ 0·1`; every nonzero `T` satisfies all three equations | sound (proved) | none |
| 3.1 finite determination | elaborated proof; 1500 random pairs; `1,1,1,…` against `1,2,4,…` | no `sorry`; 1085 pairs agree on `n₁ + n₂` terms, `0` of them differ later; agree on one term, differ at the second | sound (proved), sharp | none |
| 3.2 partial realization | all scalar data over 𝔽₂ and 𝔽₃, `n = 0, 1, 2`; `D = (0, 1)`; indices used by `H_{n+1,n}`, `H_{n,n+1}` | data meeting the rank condition: 1, 2, 8 and 1, 6, 54; exactly one dimension-`n` extension each; `c b = 0` forces `c a b = 0`; largest index `2n − 1` | sound | none |
| 3.3 minimal recursion | 600 triples over 𝔽₂, 𝔽₃ with `(p, m) ∈ {(1,1),(1,2),(2,1)}`; `I₂, 0, 0, …`; `r = 0` | least recursion order `= r` and one recursion of that order: 600 of 600; degree `2`, recursion of order `1`; `M = 0`, empty `α` | sound | none |
| 3.4 Kronecker | 1360 random coprime `(P, Q)` over 𝔽₂, 𝔽₃, 𝔽₅ and 164 non-coprime; `P = X²`, `Q = 1 + X²`; `P = 3`, `Q = 2 + X`; `P = 0` | Hankel rank at `N = d, d+1, d+2` equals `d`: 1360 of 1360; rank `< d`: 164 of 164; `3 × 3` determinant `−1`; `d = 1`; degree `0` against formula `1` | sound | none |
| 3.4 transfer-function remark | `q(z) = z^d Q(1/z)`, `p(z) = z^{d−1} P(1/z)` | `q(0) = Q_d`, `p(0) = P_{d−1}`; one of them is a leading coefficient by the choice of `d` | sound | none |
| Examples of Layers 1–3 | naturals; `0,1,0,0,…`; data `0,1,1,2` | `s_{k+2} = 2s_{k+1} − s_k`, series `1/(1−X)²`; series `X`; `H_{3,2}`, `H_{2,3}` of rank `2` | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (route, Needs) | LinearSystemsAndControl 1.6 | yes, on main (`exists_kalmanDecomposition`) | yes | gives `r = finrank` of the reachable subspace, `fromBlocks A₁₁ A₁₂ 0 A₂₂`, `fromRows B₁ 0`; its reachable subspace has the same body as Tau Ceti's |
| Conventions | LinearSystemsAndControl 1.1, 2.1 | yes, on main | yes | the four definitions agree with Tau Ceti's `Matrix.reachableSubspace`, `IsControllable`, `unobservableSubspace`, `IsObservable` |
| Scope (not a supplier) | ParametricApproximationAndModelReduction §§5.1–5.3 | yes, on main | yes | Gramians, Hankel singular values, balancing, error bound |
| Scope (not a supplier) | HankelFormsAndRealMomentProblems, `hankelSection` | yes, on main | yes | real, square, `Fin n`-indexed |
| Scope (not a supplier) | HiddenMarkovIdentifiabilityAndGrowthTransforms §4.1 | yes, on main | yes | "The Hankel rank" of word probabilities |

- Source locators checked against the text: 22 of Sontag1998 (lines 12282–12949 and 13519: Cor. 6.5.4, Lemma 6.5.5, Cor. 6.5.6, (6.20), Cor. 6.5.7, Thm 27 parts 1–3, Remark 6.5.10, Remark 6.5.12, Thm 28, Prop. 6.6.1, Cor. 6.6.2–6.6.3, Lemma 6.6.4, Remark 6.6.5, Cor. 6.6.6, Ex. 6.6.8, Lemma 6.6.9, §6.7, Prop. 6.7.1, Ex. 6.7.3, §6.9), all on the stated printed pages; 2 of DeSchutter2000 (lines 417–498, §3.3 and §3.3.2, printed pp. 9–11; the factorization form is given there without proof, as the README says).
- Library declarations resolved at the pins: 45 Mathlib names and 16 Tau Ceti names of the supplier contracts, each in the module the README gives; statements opened for `Matrix.exists_unit_eq_mul_of_rank_factorization` (`TauCeti/LinearAlgebra/Matrix/Rank/Factorization.lean`), `Matrix.isControllable_units_conj_iff` (`Control/Feedback.lean`), `Matrix.unobservableSubspace_eq_iInf_fin_card`, `Matrix.isObservable_iff_injective`, `Matrix.isObservable_iff_isControllable_transpose` (`Control/Observability.lean`), `Matrix.isControllable_iff_rank_ctrbMatrix`, `Matrix.ctrbMatrix` (`Control/Reachable.lean`), `Matrix.rank_mul_eq_right_of_rank_eq_card`, `Matrix.rank_eq_card_iff_mulVec_injective` (`Rank.lean`), `Matrix.mul_left_cancel_of_mulVec_injective` (`Range.lean`), `TauCeti.hankelMatrix` (`Hankel.lean`); none missing, none misdescribed.
- Cross-roadmap citations resolved: 5 (table above). Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `sorry` the only warning, on the 8 targets; the 2 proved theorems have none. Elaborated types of all 14 declarations compared with the README: the three definitions that omit `Fintype m`, `Fintype p` (and `blockHankel` the field) do not use them in their bodies; every theorem carries its binders; `eq_of_forall_lt_add` omits `Fintype p` deliberately; nothing to change.
- One-tactic probe (`simp` with the four definitions unfolded; `rfl`, `tauto`, `infer_instance`, `decide`): closes none of the 8 targets. Headline theorems of the README (realizability with the two forms, the rank theorem, Ho's construction, the two theorems of 2.3, Kronecker) are all stated, none through a stand-in.
- Duplication by object: the pinned Tau Ceti and Mathlib have no realization of a Markov sequence, block Hankel matrix, McMillan degree or Kalman decomposition; no roadmap on main and none of the open heads read states Markov parameters of linear systems, their Hankel ranks or minimal realizations (the hits for "minimal realization" and "Markov parameter" on main are Kac–Moody realizations and Markov traces).
- Automatic checks: all passed at this head.
- Downstream use: Sontag's Theorem 27 (from the Scope paragraph), 5 clauses: Markov sequence → 1.1; realization → `IsRealization`; minimal → `IsLeast (realizationDims M) r`; canonical → Tau Ceti `Matrix.IsControllable`, `Matrix.IsObservable`; unique similarity → `existsUnique_similarity` (proved). Downstream use: Hankel rank equals McMillan degree (README summary), 3 clauses: block Hankel matrix → `blockHankel`; rank → Mathlib `Matrix.rank`; degree → `IsLeast (realizationDims M) r`. Downstream use: Kronecker (README summary), 4 clauses: series `P/Q` → `Q * PowerSeries.mk s = P`; coprime → `IsCoprime`; `Q(0) ≠ 0` → `Q.coeff 0 ≠ 0`; degree → `max Q.natDegree (P.natDegree + 1)`. All three elaborate at the pins.

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl (main), ParametricApproximationAndModelReduction (main), HankelFormsAndRealMomentProblems and HiddenMarkovIdentifiabilityAndGrowthTransforms (main); controllability, observability and the Kalman decomposition are LinearSystemsAndControl's and Tau Ceti's (cited, not restated), Hankel singular values and balanced truncation are ParametricApproximationAndModelReduction's (excluded here), real Hankel sections and Hankel ranks of word probabilities are the other two's (excluded here); LinearSystemsAndControl's scope lists realization theory and minimality as not treated; nothing has two owners.

Source independence: 11 passages compared with 2 sources (the statement of Theorem 27 and the proofs of its parts 2 and 3, Remark 6.5.10, Remark 6.5.12, Lemma 6.6.4 with Remark 6.6.5, the proofs of Cor. 6.6.3, Cor. 6.6.6, Lemma 6.6.9 and Prop. 6.7.1, Ex. 6.7.3, De Schutter §3.3.2), none shared; largest share Sontag1998, 22 of 24 locators; contents compared with Sontag1998 §§6.5–6.7: independent (Layer 1 draws on all three sections, Layer 2 on §6.5 and De Schutter, Layer 3 on §§6.6–6.7; the order 1.2 → 1.3 → 2.1 → 2.2, 2.3 → 3.2, 3.4 is forced by the Needs lines).

Research link: Kalman's algebraic realization theory: Ho and Kalman (1966), Kalman and Tether's partial realization, Kronecker's finite-Hankel-rank theorem. Sontag's notes (Sontag1998 lines 13492–13523) tie partial realization to Padé approximation, rational interpolation and optimal approximation of Hankel operators. Rests on the README's references and Sontag1998 §6.9.

## Not verifiable

- The counts in the README's random-instance Checks (2.1, 2.2, 2.3, 3.1, 3.2) were not rerun as written; the statements they test were tested independently on the instances in the table.
- The outside Lean repositories described under *Prior formalization* (commits, file names, licences, what each proves) were not opened.

## Source issues

- **Misprint** in Sontag1998 at Corollary 6.5.6, p. 285: the source says the Hankel rank is at most the larger of the ranks of the observability and reachability matrices; it should be the smaller of the two (the printed bound is true but weaker); affects nothing.

## For the human reviewers

- **Licence.** README lines 574–586 describe powerlib-personal (no licence file) as proving the real, square case of 2.3. That repository was not opened, so the Lean statements and the proof of `existsUnique_similarity` were not compared with it.
- **Licence.** Both sources were read from their authors' own sites (Sontag's laboratory site, De Schutter's publication site); no manifest records them for this roadmap.
