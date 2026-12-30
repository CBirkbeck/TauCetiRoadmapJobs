# Review of LowRankRandomizedAndTensorApproximation (pull request #10495 at e5cae17)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `a7a83c1`. The change rewrites one Check of 6.1 in `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md`; the three assertions of the new text were recomputed and hold (cut ranks `(2, 2, 2)` for `e₀⊗e₀⊗e₀⊗e₀ + e₁⊗e₁⊗e₁⊗e₁`, `(1, 2, 2)` for `e₀⊗e₀⊗e₀⊗e₀ + e₀⊗e₁⊗e₁⊗e₁`, at most `2` for every sum of two products), and the sentence it replaces was false for the second tensor. Accepted: no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 Check, first sentence (new) | `T = e₀⊗e₀⊗e₀⊗e₀ + e₁⊗e₁⊗e₁⊗e₁` in `(𝕜²)^{⊗4}`, cuts `k = 1, 2, 3` by exact elimination | ranks `[2, 2, 2]`; ones at (0…0, 0…0) and (1…1, 1…1); minimal bonds `(1, 2, 2, 2, 1)` by the headline | true | none |
| 6.1 Check, shared-factor instance (new) | `T = e₀⊗e₀⊗e₀⊗e₀ + e₀⊗e₁⊗e₁⊗e₁ = e₀ ⊗ (e₀^{⊗3} + e₁^{⊗3})`, cuts `1, 2, 3` | ranks `[1, 2, 2]`; cut 1: ones at (0; 000), (0; 111), one row; cut 2: ((0,0); (0,0)), ((0,1); (1,1)) | true | none |
| 6.1 Check, "cut ranks at most `2`" (new) | 100 random integer sums of two products in `(ℚ²)^{⊗4}`; argument: each product unfolds to rank ≤ 1 | largest cut rank found `2`; rank is subadditive, so ≤ 1 + 1 | true | none |
| 6.1 Check as on `main` (removed) | the shared-factor tensor above against "all cut ranks `2`" | cut 1 has rank `1`, not `2` | the old sentence was false; the change repairs it | none |
| TT ranks are cut ranks (`hasTensorTrain_iff_cutRank_le`), cited by the Check | `d = 4`, `n = 2`, `r = (1, 1, 2, 2, 1)` on the shared-factor tensor; `r = (1, 1, 2, 2, 1)` on the first | second tensor: cut ranks `(1, 2, 2) ≤ (1, 2, 2)`, train exists with `G₀ = e₀`; first tensor: cut 1 rank `2 > 1`, no train | the two Checks agree with the headline and with `cutUnfold` (rows = modes `< k`) in `Suggested.lean` | none |

No changed section cites another roadmap (the *Needs:* line of 6.1 is unchanged and names Tau Ceti and Mathlib inputs only), so the table of supplier citations has no row.

- The diff: one Check bullet of 6.1 (lines 687–691) replaces two lines; no statement, route, locator, *Needs:* line, heading, layer or Lean declaration changes; `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged. Affected untouched text read: the headline, closedness and best approximation of 6.1, 6.2 and 6.3 (they cite 6.1's statements, none altered), and the other two Checks of 6.1 (consistent).
- Record at the merge base against the head: 7 layers, none removed, retitled or added; no item removed or reduced.
- Fingerprint change: one unit, 6.1, recorded `strengthened` and read so by the check. The Check gains an instance and loses a false general claim, so it is not a pure rewording; no remark.
- The pull request's text: its three bullets and "No Lean file changes" agree with the head (minimal inner bonds `(1, 2, 2)` for the shared-factor tensor, `(2, 2, 2)` for the diagonal one, record `strengthened`). No remark.
- Seeded sample: none of the fifteen sampled targets lies in the changed or affected passages (6.2 is in the sample; the change alters no statement it depends on), and the change adds no locator, so no source locator was opened this round.
- Elaboration of `Suggested.lean`: exit 0, 42 `sorry` warnings, no other warning, no error.
- Automatic checks: all pass at this head. The dependency check ends `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check ends `sections: 0 finding(s) against a7a83c1bece9`. No file changes outside the folder besides the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read GaussianComparisonInequalities, CompressedSensingRecovery, RandomProjectionsAndSketching (and BilinearComplexityAndBorderRank); nothing shared: no other roadmap on main states tensor trains or cut unfoldings, and CompressedSensingRecovery cites this roadmap's §3.2 and §3.4 only, which the change does not touch. Three other open pull requests change this roadmap's folder and merge cleanly with this one; none changes 6.1's Check.

Source independence: changed passages only; 1 passage (the rewritten Check of 6.1) compared with 0 source texts, since it is a computation of the roadmap's own that cites no source and adds no locator; the largest share of the locators stays Hackbusch 2012's as the earlier reviews counted it; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020); Layer 3, Gordon's bounds through Gaussian widths; Layer 4, border rank after Lim's survey; Layers 5–7, Hackbusch's monographs (2012, 2015), the tensor-train characterization of 6.1 among them. Rests on the README and the texts of HMT and MT.

Scope: mainstream mathematics — the change corrects a Check and adds no section, target or source, so it passes without more. The roadmap's headlines are numerical analysis stated in Halko–Martinsson–Tropp (SIAM Review 53, 2011), Martinsson–Tropp (Acta Numerica 29, 2020) and Hackbusch (Springer, 2012); venues as the README gives them, not re-verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- [HT, Theorem 12.2, p. 373], the locator of the untouched headline of 6.1: the text of Hackbusch 2012 is not among the texts held for this roadmap; the change neither adds nor alters a locator, so nothing rests on it this round.

## Source issues

- none

## For the human reviewers

- none
