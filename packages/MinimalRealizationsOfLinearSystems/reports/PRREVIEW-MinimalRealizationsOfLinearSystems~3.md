# Review of MinimalRealizationsOfLinearSystems (pull request #3365 at f2cdbb8)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired by the new section 2.3, which states Sontag's Theorem 27 (minimal if and only if controllable and observable; uniqueness of the change of coordinates) at the roadmap's generality, and both format notes are repaired. All ten theorems, their Checks and every source locator were recomputed or read at the source again on this head, and nothing false was found. There is one small correction (the pull request's title omits the headline added in 2.3) and one format note, neither blocking; one licence question is left for the human reviewers.

## C01 — The title of the pull request does not name the minimal-realization theorems that 2.3 now adds

The title lists "realizability, Hankel rank and McMillan degree, Ho's construction, partial realization, Kronecker's theorem". Since this head, the roadmap also owns the characterization of minimal realizations and their uniqueness up to a unique change of coordinates (2.3, `isLeast_realizationDims_iff` and `existsUnique_similarity`), which the README's summary lists as a headline and the description's bullets do state. A reader of the title alone does not learn that the roadmap's name-giving theorem is in it. Adding "minimal realizations (controllable and observable, unique up to similarity)" to the title's list would make it describe the change.

## N01 — The six LinearSystemsAndControl declarations are written without their full namespace

The routes and the supplier contracts write, for example, `LinearSystemsAndControl.isControllable_iff_rank_ctrbMatrix` (README lines 109, 188, 196, 199, 244, 287, 633–640); the declarations are `TauCetiRoadmap.LinearSystemsAndControl.…` in that roadmap's `Suggested.lean`, so a search for the name as written finds nothing. Writing the full name once in the supplier contracts would settle it.

## Verified sound

Previous findings: R01 (Theorem 27 excluded as "not a target") is repaired: README lines 264–359 add 2.3 with both theorems, routes and Checks, `Suggested.lean` lines 134–152 state them, and the Scope now reads "Sontag's Theorem 27 is owned here, over an arbitrary field and for arbitrary finite numbers of inputs and outputs, as 2.3". N01 is repaired ("Every headline theorem of the README is statable at the pins and is stated here", `Suggested.lean` line 8). N02 is repaired (the Kronecker attribution now cites Sontag, Section 6.9, p. 312, which is where it stands: Sontag1998 line 13519).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions and conventions | Fibonacci triple; `s` or `t = 0`; Sontag's indexing | `C Aᵏ B = 0,1,1,2,3`; empty matrix, rank `0`; Sontag's `A_i = M(i−1)`, series is `X` times ours | sound | none |
| 1.2 forms | `d = 0`; `m` empty with `d > 0`; `A₀ = [[1,1],[0,2]]`, `α = (−2,3)` | empty triple, `M = 0`; state type empty, `⊤ = ⊥`; `A = [[0,−2],[1,3]]`, `B = e₁`, `[B, AB] = I₂` | sound | none |
| 1.3 TFAE | `M = 0`; `p` or `m` empty; `2^{k²}` | all four hold with order `0`, `Q = 1`; Hankel matrix `= D V D`, `V` Vandermonde in nodes `4^i`, so every `N × N` determinant `≠ 0` | sound | none |
| 2.1 rank = McMillan degree | 2100 random triples over 𝔽₂, 𝔽₃, 𝔽₅, dimensions `0`–`3`, `m, p ∈ {0,1,2}`, all `s, t ≤ n+1`; `0,0,1,0,…` | rank `≤ r` always, `= r` when `s, t ≥ r`: 2100 of 2100; `1 × 1` rank `0 < r = 3` | sound | none |
| 2.2 Ho's construction | Fibonacci `N = 2`, `O = H`, `R = I₂`; `0,1,0,…` with `N = 1`; `M = 0`, `r = 1` | `H⁻¹H⁺ = [[0,1],[1,1]]`, `C Aᵏ B = 0,1,1,2`; rank `0`, empty triple realizes `0 ≠ s`; every `A` solves `0·A·0 = 0` | sound | none |
| 2.3 minimal ⇔ controllable and observable | the same 2100 triples (least dimension = stable Hankel rank); Check 1 triple; `m` empty | equivalence holds 2100 of 2100; `[B, AB] = I₂`, `C A = 0`, sequence `1,0,0,…` also on `Fin 1`; controllable on `Fin r` only for `r = 0` | sound | none |
| 2.3 unique similarity | 300 controllable and observable triples against a random similar triple; `(1,1,0)` vs `(0,1,0)`; `(0,0,0)` twice over 𝔽₅; `r = 0` | linear system for `T`: exactly one solution, the given one, 300 of 300; `0` solutions; `5` solutions (4 invertible); empty `T`, `det = 1` | sound | none |
| 3.1 finite determination | all scalar triples of dimension `≤ 2` over 𝔽₂ and 𝔽₃, 12 terms; `n₁ = n₂ = 1` with one term | pairs agreeing on `n₁+n₂` terms: 25 and 87, unequal `0`; agreeing on one term but unequal: 2 and 12 pairs | sound, sharp | none |
| 3.2 partial realization | all scalar data, `n = 1, 2`, over 𝔽₂ and 𝔽₃; `n = 0`; `D = (0,1)` | rank condition holds for 2, 8, 6, 54 data; exactly one dimension-`n` sequence each, `0` violations; unique `M = 0`; rank `0 ≠ 1`, no extension | sound | none |
| 3.3 minimal recursion | `I₂,0,0,…`; `r = 0`; `p = 2`, `m = 1` triple | degree `2`, recursion of order `1`; `M = 0`, unique empty `α`; `charpoly = X² − 3X + 2`, `α = (−2, 3)` | sound | none |
| 3.4 Kronecker | 897 random coprime `(P, Q)`, `Q(0) ≠ 0`, `P ≠ 0`, over 𝔽₂, 𝔽₃, 𝔽₅; 123 non-coprime; `P = 1, Q = 1`; `P = 0` | Hankel ranks at `N = d, d+1, d+2` all `d`: 897 of 897; rank `< d`: 123 of 123; `d = 1`, `s = 1,0,…`; degree `0`, formula `1` | sound | none |
| 3.4 transfer-function remark | `q(z) = z^d Q(1/z)`, `p(z) = z^{d−1} P(1/z)` | `q(0) = Q_d`, `p(0) = P_{d−1}`; one is a leading coefficient, so not both `0` | sound | none |

- Source locators checked against the text: 20 of Sontag1998 (lines 12282–12949 and 13519: Cor. 6.5.4, Lemma 6.5.5, Cor. 6.5.6, (6.20), Cor. 6.5.7, Thm 27 parts 1–3, Remark 6.5.10, Remark 6.5.12, Thm 28, Prop. 6.6.1, Cor. 6.6.2–6.6.3, Lemma 6.6.4, Remark 6.6.5, Cor. 6.6.6, Ex. 6.6.8, Lemma 6.6.9, Prop. 6.7.1, Ex. 6.7.3, Section 6.9), all on the stated printed pages; 1 of DeSchutter2000 (lines 466–498, printed pp. 10–11).
- Library declarations checked at the pin with `#check` or opened: 46 Mathlib names of the supplier contracts, including the ten that 2.3 adds (for example `Matrix.isUnit_det_of_left_inverse`, `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean` line 140; `Matrix.ext_of_mulVec_single`, `Mathlib/Data/Matrix/Mul.lean` line 993; `IsLeast.unique`, `Mathlib/Order/Bounds/Basic.lean` line 851); none missing.
- Cross-roadmap citations resolved: 6 declarations and `ctrbMatrix` of LinearSystemsAndControl on main (`Suggested.lean` lines 33–51, 84, 105, 121–138), each with the statement the routes use; the four copied definitions are identical to the originals.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `sorry` the only warning (10). `#check` types compared with the README: `realizationDims`, `blockHankel`, `IsRecursion` and `unobservableSubspace` omit `Fintype` binders their bodies do not use; every theorem carries its binders; nothing changed.
- One-tactic probe (`simp` with the definitions unfolded, `rfl`, `tauto`, `infer_instance`): closes none of the 10 theorems. All headline theorems of the README (realizability with the two forms, rank theorem, Ho's construction, the two theorems of 2.3, Kronecker) and 3.1–3.3 are stated.
- Duplication by object: pinned Mathlib and Tau Ceti have no controllability, Markov parameters, block Hankel matrices or McMillan degree; no roadmap on main or at an open head states realizations of Markov sequences, Hankel ranks of them, or minimal realizations of linear systems.
- Automatic checks: all passed at this head.

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl, ParametricApproximationAndModelReduction, KalmanLQGAndSeparation, MatrixFunctionsAndMatrixEquations and HankelFormsAndRealMomentProblems (main); controllability and observability are owned by LinearSystemsAndControl (copied here and cited), Hankel singular values and balanced truncation by ParametricApproximationAndModelReduction (excluded here), real scalar Hankel sections by HankelFormsAndRealMomentProblems; nothing has two owners.

Source independence: 10 passages compared with 2 sources (Theorem 27 and the proofs of its parts 2 and 3, Remark 6.5.10, Lemma 6.6.4 with Remark 6.6.5, the proofs of Cor. 6.6.3, Cor. 6.6.6, Lemma 6.6.9 and Prop. 6.7.1, De Schutter §3.3.2), none shared; largest share Sontag1998, 20 of 21 locators; contents compared with Sontag1998 §§6.5–6.7: independent (Layer 1 draws on all three sections, Layer 2 on §6.5 and De Schutter, Layer 3 on §§6.6–6.7; the order is forced by 1.2 → 1.3 → 2.1 → 2.2, 2.3 and 3.2, 3.4).

Research link: Kalman's algebraic realization theory: Ho and Kalman (1966), Tether and Kalman's partial realization, Kronecker's finite-Hankel-rank theorem; Sontag's notes (Sontag1998 lines 13492–13523) tie partial realization to Padé approximation and to optimal approximation of Hankel operators; rests on the README's references and Sontag1998 §6.9.

## Not verifiable

- The counts of the README's random-instance Checks (2.1, 2.2, 2.3, 3.1, 3.2) were not rerun as written; the statements they test were tested independently on the instances in the table.
- The contents of the outside Lean repositories described under *Prior formalization* (commits, file names, licences, what each proves) were not opened.

## Source issues

- **Misprint** in Sontag1998 at Corollary 6.5.6, p. 285: the source says the Hankel rank is at most the larger of the ranks of the observability and reachability matrices; it should be the smaller of the two (both are at most `n`, so the printed bound is true but weaker); affects nothing.

## For the human reviewers

- **Licence.** README lines 549–561 describe powerlib-personal (no licence file) as proving the real, square case of 2.3. I did not open that repository, so the two Lean statements of 2.3 were not compared with its declarations.
- **Licence.** Both sources were read from the authors' own sites (Sontag's laboratory site, De Schutter's publication site); no manifest records them for this roadmap.
