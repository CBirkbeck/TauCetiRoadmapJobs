# Review of LowRankRandomizedAndTensorApproximation (pull request #10494 at 91262a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a7a83c1`. The change rewrites the second Check of 5.2 (the matrix case of the HOSVD); both of its claims were recomputed and hold: with frames paired from one SVD the projection is that SVD's rank-`k` truncation, and for `T = I₂`, `k = 1` with frames `e₀` and `e₁` the projection is `0`, the squared error is `2`, and the bound `2` is attained. Accepted: no finding, no small correction and one format note, not blocking; nothing is left for a human to decide.

## N01 — The paired frames of the matrix case could be named
In the second Check of 5.2 of `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` (line 642), "the two frames come from the same matrix SVD" leaves the mode-1 frame implicit. With `T = U Σ Vᴴ` the mode-1 unfolding is `Tᵀ`, whose leading left singular vectors are the columns of `conj(V_k)`, not `V_k`; over `ℂ` the Check holds for `U 0 = U_k`, `U 1 = conj(V_k)`. A clause saying so would let a reader test it against `hosvd_projection_error_sq_le` without working out the conjugate.

## Previous findings

The previous report read another pull request's head of this folder (one that adds a section 3.6); it had no finding. Its remarks:
- C01 (the completion list and the Layer 3 guides omit 3.6) and N01 (the *Needs:* line of 3.6): not applicable, this head has no 3.6.
- C02 (Prior formalization: "No Lean library known to us formalizes Gaussian widths"): the sentence stands, in text this change neither touches nor affects; not raised again here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 Check, paired frames (`d = 2`, `r = (k, k)`) | `T = U Σ Vᴴ`, `U 0 = U_k`, `U 1 = conj(V_k)`; `T = diag(3, 1)`, `k = 1`; `T = I₂` with `U = V` a rotation, `k = 1` | `P₀ T P₁ᵀ = U_k U_kᴴ U Σ Vᴴ V_k V_kᴴ = U_k Σ_k V_kᴴ`; `diag(3, 0)`, error `1` = tail; rank-one projector `P`, `‖I − P‖² = 1` = tail | holds | none (N01) |
| 5.2 Check, independent frames at a tie | `T = I₂`, `k = 1`, `U 0 = e₀`, `U 1 = e₁` | both Gram matrices `I₂`, eigen-equation `I₂ e = e · 1` holds; entry `(x₀, x₁)` of the projection is `δ_{x₀0} δ_{x₁1} T(x₀, x₁) = 0`; error `‖I₂‖² = 2`; SVD rank-one error `1` | holds | none |
| 5.2 Check, "bound is twice the tail and is attained" | same instance; general `d = 2` | `T` and `Tᵀ` share singular values, so bound `= 2 · tail`; here `1 + 1 = 2 =` error | holds | none |
| "can fail when the cutoff splits a tied singular value" | strict gap `σ_{k−1} > σ_k`; tie at `0` | gap: leading subspaces unique, projection is the truncation; tie at `0`: both frames contain the range and co-range, projection is `T` | consistent ("can") | none |
| 5.2 HOSVD error (`hosvd_projection_error_sq_le`), on the new instance | `T = I₂`, `r = (1, 1)`, frames `e₀`, `e₁` | `hU`: `eᴴ e = 1`; `hmode`: `I₂ e = e · σ₀²`, `σ₀ = 1`; left `2`, right `tailSq + tailSq = 2` | holds, with equality | none |
| 5.2 simultaneous projections (`sqDist_kronApply_le`), same instance | same | left `2`; right `‖I₂ − diag(1,0)‖² + ‖I₂ − diag(0,1)‖² = 2` | holds | none |
| 5.3 quasi-optimality, same instance (it cites 5.2's hypotheses) | same, `w` a best rank-one matrix | modes with `r j < rank`: `2`; `‖T − w‖² = 1`; `2 ≤ 2 · 1` | holds | none |

- Merge base against head: the diff is 2 lines removed and 6 added, all inside the second Check of 5.2; no heading, layer, unit, *Needs:* line, locator or Lean declaration added, removed or changed; `Suggested.lean` is unchanged. The removed sentence ("the HOSVD projection is `truncSVD T k`") is false on the tied instance above, so the change is a correction.
- Fingerprints: one unit, 5.2, `a9046ba4d6e9` → `688b0c33095a`, recorded and read as `strengthened`. The Check's assertion changed (a hypothesis added, a new instance asserted), so it is no pure rewording; no remark.
- Declarations opened: `sqDist`, `modeUnfold`, `modeApply`, `kronApply`, `sqDist_kronApply_le`, `hosvd_projection_error_sq_le`, `hosvd_quasi_optimal` in `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/Suggested.lean`, instantiated by hand on `I₂`.
- Cross-roadmap citations: the changed passage cites none, so no citation table is owed; the README's citations all resolve on main and at the open heads.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings, no other warning, no error.
- Automatic checks: all pass at this head. The dependency check ends `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check ends `sections: 0 finding(s) against a7a83c1bece9 (CYCLE, UNRESOLVED and HELD block)`. No file changes outside the folder other than the pull request's own fingerprint record. `metadata.toml` has `core = true`, unchanged.
- The pull request's text: the title and the three bullets of the description describe the head (paired frames required; the `I₂` instance with squared errors `2` and `1`; the record `strengthened`; no Lean change). No remark.
- Overlap check: read GaussianComparisonInequalities, CompressedSensingRecovery, RandomProjectionsAndSketching; nothing shared (no other roadmap, on main or open, states the HOSVD or the Tucker format). The four other open pull requests that change this roadmap merge cleanly with this one.
- Downstream use: not repeated (a review of a change that alters no statement); the changed Check is consistent with 5.2 and 5.3 on its instance, rows above.
- Filed text: none found.

Source independence: changed passages only; 1 passage (the rewritten Check) compared with 0 sources: it cites none and its instance is the roadmap's own; largest share HT, 22 of 53 locators, whose text could not be read; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020); Layer 3, Gordon's bounds through Gaussian widths; Layer 4, border rank after Lim (2021); Layers 5–7, Hackbusch (2012, 2015), the HOSVD bound of 5.2 among them. Rests on the README and the texts of MT and HMT.

Scope: mainstream mathematics — the change is a correction that adds no section, target or source. Headline sources: HMT, SIAM Review 53 (2011); MT, Acta Numerica 29 (2020); Lim, Acta Numerica 30 (2021); Hackbusch, Springer 2012 and 2015. Venues as the README's reference list gives them; HMT and MT read in their arXiv versions.

## Filed text

Filed text: none found.

## Not verifiable

- 5.2's two locators (HT, Lemma 4.123(b), p. 141, and Theorem 10.3 with (10.4b), p. 283), the one sampled target the change touches: HT is a Springer monograph that is not among the texts held for this roadmap (only HMT and MT are), so they were not read. The change alters neither the locators nor the statements they support.
- The other sampled targets (1.1, 2.1, 2.4, 3.5, 4.1–4.5, 5.1, 6.2, 7.1–7.3) lie in text the change neither touches nor affects and were not read again.
- The description's sentence that the fingerprint, goals and section checks pass in a linked run: the run was not opened; the worker's own runs of the fingerprint and section checks pass.

## Source issues

- none

## For the human reviewers

- none
