# Review of MinimalRealizationsOfLinearSystems (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `cb36662`. Accepted with no finding: the rewritten first Check of 2.2 is true (recomputed exactly and checked in Lean on a copy of `Suggested.lean`: for `0, 1, 0, …` and `N = 1` no `A` through `Fin 0` satisfies `O A R = H⁺`), it repairs the last open small correction on this text, and Ho's construction and the other headline theorems hold on fresh instances. There are no small corrections and one format note on untouched text, carried over from the previous review and not blocking; nothing is left for a human to decide.

## N01 — Untouched text: `Suggested.lean`, module docstring: nothing says where the proofs of the two proved theorems are to go

This is the previous review's N01, not repaired and outside the change. `existsUnique_similarity` and `eq_of_forall_lt_add` carry full proofs (about 110 lines) in a file of `sorry` targets. The docstring and the README mark them "not targets" but do not say whether the proofs are meant to move into the library. One sentence saying so would tell an implementer what to do with them. Whether to add it is the maintainers' choice, as the description of this pull request says.

## Verified sound

Previous review (accepted at 51712da, no findings):
- C02 (the first Check of 2.2 put the failure in the wrong clause) is repaired. README lines 259–260 now read "the only (empty) `A` gives `O A R = 0 ≠ [1] = H⁺`, so no `A` exists".
- C01 concerned the title of a pull request that has since merged; it is no part of this folder.
- N01 is not repaired and lies in untouched text; it is carried over as N01 above.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed Check of 2.2 (`Fintype.card n ≤ N` needed) | the stated triple; `N = 1`; Lean probe on a copy | `C Aᵏ B = 0,1,0,0,…`; `H₁,₁ = [0]`, rank `0`; `H⁺ = [1]`; empty `A`: `O A R = [0]`; probe: realization, rank `0`, `¬∃ A` | true; the `∃!` clause fails, the `∀` clause holds vacuously, as the Check now says | none |
| Same instance, control `N = 2 ≥ card n` | `O = H`, `R = I₂` | `H = [[0,1],[1,0]]`, rank `2`; `A = [[0,0],[1,0]]`, `B = (1,0)ᵀ`, `C = (0,1)` give `0,1,0,…`; controllable, observable | consistent with 2.2 | none |
| 2.2 existence and realization | 524 random factorizations over 𝔽₃, ℚ; `n ≤ 3`, `m, p ∈ {1,2}`; `N = max(n,1), n+1`; random invertible `T` | `r > 0`: 376 of 376 solve `O A R = H⁺`, reproduce `2n+8` terms, controllable, observable; `r = 0`: `H⁺ = 0`, 148 of 148 | sound | none |
| 2.2 uniqueness of `A` | the 𝔽₃ instances with `0 < r ≤ 2` | solutions of `O X R = H⁺` by exhaustion: exactly one, 122 of 122 | sound | none |
| 2.2 uniqueness Check | `M = 0`, `N = 1`, `r = 1`, `O = R = 0` | `O A R = 0 = H⁺` for every `A`; hypothesis `rank H = r` fails (`0 ≠ 1`) | true | none |
| 2.1 Hankel rank = McMillan degree | all 33 033 scalar triples over 𝔽₂ of dimension `≤ 3`; `s = 0,0,1,0,…` | 43 sequences, least dimensions 0–3; rank `> r`, or `≠ r` with `s,t ≥ r` (`s,t ≤ 4`): 0 cases; ranks `0,1,3,3,3` for `N = 1..5` | sound | none |
| 2.3 least ⇔ controllable and observable | the same 33 033 triples | least dimension (by listing) equals own dimension exactly when both Kalman ranks are full: 0 disagreements | sound | none |
| 2.3 unique similarity | elaboration at the pins | no `sorry` warning on the declaration; all 8 warnings are on targets | sound (proved) | none |
| 1.2 forms | `A₀ = [[1,1],[0,2]]`, `B₀ = (0,1)ᵀ`, `C₀ = I₂`, `α = (−2,3)` | recursion holds for `k < 12`; controllability form reproduces `M 0 … M 11`; `[B, AB] = I₂` | sound | none |
| 1.3 realizability | `s_k = 2^{k²}` over ℚ | Hankel determinants for `N = 1..5` all nonzero, consistent with no recursion | sound | none |
| 3.2 and 3.3 | data `0,1,1,2`, `n = 2`; the triple of 1.2 (`p = 2`, `m = 1`) | `H₂,₂`, `H₃,₂`, `H₂,₃` of rank `2`; block Hankel rank `2`; recursion `(3, −2)` holds; none of order `1` (`c ∈ [−10,10]`) | sound | none |
| 3.4 Kronecker | the five Check pairs, two negative controls, over ℚ | ranks at `N ≥ d` equal `d` = 2, 2, 3, 4, 1; `(1+X)/(1+X)`: rank 1, formula 2; `0/1`: rank 0, formula 1 | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (changed Check) | no other roadmap | — | — | its *Needs* line cites 1.1, 2.1, Tau Ceti and Mathlib only |
| 2.1 (untouched; used by the route of 2.2) | LinearSystemsAndControl 1.6 | yes, on main | yes | `exists_kalmanDecomposition` gives `r = finrank (reachableSubspace A B)`, `fromBlocks A₁₁ A₁₂ 0 A₂₂`, `fromRows B₁ 0` |

- **Source locators:** none in the changed lines. The seeded sample (1.1–3.4) lies outside the change; its locators were verified against Sontag1998 and DeSchutter2000 in the previous round and not re-read in this one.
- **Library declarations opened at the pins (the inputs of the route of 2.2):** all present.
  - Tau Ceti: `Matrix.exists_unit_eq_mul_of_rank_factorization` (`Rank/Factorization.lean`), `Matrix.isControllable_units_conj_iff` (`Control/Feedback.lean`), `Matrix.isObservable_iff_isControllable_transpose` (`Control/Observability.lean`).
  - Mathlib: `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`, `Matrix.rank_le_card_width` (`LinearAlgebra/Matrix/Rank.lean`), `Matrix.ker_mulVecLin_eq_bot_iff` (`ToLin.lean`), `Nat.sInf_mem` (`Order/Lattice/Nat.lean`).
- **Record:** the README at `cb36662` against the head has the same 3 layers and 10 sections, with the same ids and subjects. No heading or Lean declaration is added, removed or restated, and nothing changes outside the pull request's own folders.
- **Elaboration:** `Suggested.lean` (unchanged by the change) gives 8 `sorry` warnings, one on each target, and no other output. I compared the elaborated types of all 14 declarations with the README. The three definitions that drop `[Fintype m]` and `[Fintype p]` (and `blockHankel`, which also drops `[Field K]`) do not use them. The signature of 2.2 carries every hypothesis of its README statement.
- **Dependency check:** `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks:** all passed at this head.
- **One-tactic probe:** not rerun, because `Suggested.lean` is unchanged; the previous round's probe closed none of the 8 targets.
- **Pull request text:** the description's row for this roadmap matches the diff, and its sentence that nothing changes what a target states holds for this folder.

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl (main and its open revision), ParametricApproximationAndModelReduction (main and its open revision), KalmanLQGAndSeparation, HiddenStateElimination and MatrixFunctionsAndMatrixEquations (open). Who owns the shared objects:
- Controllability, observability and the Kalman decomposition belong to Tau Ceti and LinearSystemsAndControl; this roadmap cites them and does not restate them.
- Hankel singular values and balancing belong to ParametricApproximationAndModelReduction §§5.1–5.3; this roadmap excludes them.
- HiddenStateElimination's Markov-parameter kernel leaves realization theory to this roadmap.
- Nothing has two owners.

Source independence: changed passages only. 1 passage compared (the first Check of 2.2): it cites no source and is a computation in the roadmap's own words, so nothing is shared. Largest share Sontag1998, 22 of 24 locators (unchanged). Contents not compared, because no layer is added, removed or reordered.

Research link: the headline targets are Kalman's algebraic realization theory: Ho and Kalman's Hankel-matrix construction (1966), Tether and Kalman's partial realization (around 1970) and Kronecker's finite-Hankel-rank theorem, as recorded by De Schutter (2000) and Sontag (1998, §6.9). This rests on the README's references.

Scope: mainstream mathematics — Sontag, *Mathematical Control Theory*, 2nd ed., Springer, Texts in Applied Mathematics 6 (1998), §§6.5–6.7 (venue read from the author's copy in the previous round); De Schutter, J. Comput. Appl. Math. 121 (2000) 331–354 (this round, the DOI resolved to the publisher's page).

## Not verifiable

- I did not re-read the seeded sample's locators (Sontag1998 §§6.5–6.7, DeSchutter2000 §3.3). The De Schutter DOI resolves only to the publisher's paywalled page, the author-site address I tried gave no file, and the copy on Sontag's laboratory site was not accepted as a recognised legal host this round. None of these locators lies in the changed lines, and all were verified in the previous round.
- I did not rerun the counts in the README's random-instance Checks as written; I tested the statements behind them on the instances in the table.

## Source issues

- none

## For the human reviewers

- none
