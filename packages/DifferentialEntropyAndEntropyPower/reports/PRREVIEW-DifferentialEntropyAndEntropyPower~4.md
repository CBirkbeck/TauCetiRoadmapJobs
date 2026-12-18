# Review of DifferentialEntropyAndEntropyPower (pull request #6732 at 3dbcc81)

**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `a4a5da0`. Accepted: no finding. The change restricts four sentences about point masses and Gaussian laws to dimension `d ≥ 1` (the second Check of 1.4, the Examples of Layer 1, the last Check of 4.2, the Examples of Layer 4); each was recomputed in dimension zero and in positive dimension and is now true in both. One format note is carried from the previous review, not blocking; the licences of the outside libraries remain for the human reviewers.

## N01 — "Not in these libraries in December 2026" (`README.md`, line 666) still dates the text

The bullet is unchanged: it gives a date, which a reader a year on cannot check against anything, while the description says "at the commits below" and lists the five commits. Would the bullet read "At the commits named with each library, these libraries do not contain …", with each commit beside its repository's name in the paragraph's first sentences?

## Previous findings

The previous report had no finding (R) and no small correction; its one format note is accounted for here.

- N01 — not repaired: line 666 still reads "*Not in these libraries in December 2026.*"; the commits are in the description only (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.4 Check: `μ = δ_a` | `d = 1`, `ν` uniform on `[0, 1]`; `d = 0` | `d = 1`: `h(δ_a ∗ ν) = h(ν) = 0`, `h(δ_a) = −∞`; `d = 0`: `volume = δ`, the three entropies are `−∫ 1·log 1 = 0` | true in both; the old `≥ −∞ = h(μ)` was false for `d = 0` | none |
| Layer 1 Examples: point masses and finite mixtures | `(δ₋₁ + δ₁)/2`, `d = 1`; `δ₀`, `d = 0` | not absolutely continuous, `h = −∞`; `d = 0`: `h = 0` | the restriction to positive dimension is needed and stated | none |
| 4.2 Check: `δ₀` and any `ν` | `d = 1`; `d = 0` with `entropyPower` as declared | `d ≥ 1`: `EReal.exp((2/d)·⊥) = 0`, so `0 + N(ν) ≤ N(δ₀ ∗ ν) = N(ν)`; `d = 0`: `(2/0 : ℝ) = 0`, `N(δ₀) = 1/(2πe) ≠ 0` | agrees with Conventions ("for `d = 0` the formula gives `1/(2πe)`") and with the Check before it | none |
| Layer 4 Examples: `N` additive on proportional Gaussian laws | `S`, `cS`, `d = 2`, `S = diag(1, 2)`, `c = 2`; `d = 0` | `det(3S)^(1/2) = √18 = 4.2426 = √2 + √8`; `d = 0`: `1/(2πe) + 1/(2πe) ≠ 1/(2πe)` | additive exactly when `d ≥ 1`, as now stated | none |
| 4.2 `entropyPower_add_le` (cited by the changed Checks) | signature against the README | `(hd : 0 < d)`, probability measures, `‖x‖²` integrable for both; README: "for `d ≥ 1` and laws with finite second moments" | same generality; the statement is unchanged by the diff | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a4a5da0`.

The changed passages (two Checks, two Examples paragraphs) cite no other roadmap, so there is no table of supplier citations for this round.

- Previous points checked: 1 (the format note); not repaired.
- Changed passages recomputed: 4, each in `d = 0` and in `d ≥ 1`, against the definition of `entropyPower` in `TauCetiRoadmap/DifferentialEntropyAndEntropyPower/Suggested.lean` and the Conventions paragraph on entropy power.
- Source locators: the changed passages carry none; the equality case for Gaussian laws with proportional covariance matrices is in Rioul (Rioul2011 lines 39–42) and Madiman–Melbourne–Xu (MadimanMelbourneXu2017 line 411). The locators of 1.4 and 4.2 are untouched.
- Elaboration of `TauCetiRoadmap/DifferentialEntropyAndEntropyPower/Suggested.lean`: 10 `sorry` warnings, nothing else; the diff does not touch the file.
- Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Nothing changes outside the folder against `main`; a trial merge with `main` is clean. No layer, heading or item removed or renumbered.
- The pull request's text agrees with the head: its bullet "Dimension zero" describes the four changed sentences exactly; 10 warnings; no README line over 100 characters; the order with the pin bump, which edits the same `Suggested.lean`, is stated.

Overlap check: read GaussianChannelsAndWaterFilling, LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, EntropyAndSourceCoding, DiffusionReverseStepKLBound, ScoreBasedDiffusion, DenoisingDiffusion as the previous reviews did; the change adds no object, so nothing new is shared. The smoothed density and its score stay with DenoisingDiffusion, the parametric Fisher information with MathematicalStatisticsFoundations, both cited.

Source independence: changed passages only; 4 passages compared with 2 sources (Rioul2011, MadimanMelbourneXu2017), none shared; largest share Rioul2011; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The entropy power inequality in Lieb's form and Stam's Fisher information inequality are the starting point of Madiman–Barron (2007) on monotonicity of entropy and of the Rényi and reverse inequalities surveyed by Madiman–Melbourne–Xu (2017); rests on the README's references.

Scope: mainstream mathematics — information theory; headline targets (Stam's inequality, de Bruijn's identity, the entropy power inequality) are in Rioul, IEEE Transactions on Information Theory 57 (2011), 33–55, and Madiman–Barron, same journal 53 (2007), 2317–2329, both venues confirmed from Crossref; no cited author or repository owner matches the pull request's author; the definitions are in the pinned Tau Ceti.

## Not verifiable

- "Not in these libraries in December 2026" (`README.md`, line 666): a negative claim over outside repositories that were not searched in this review.
- The items the earlier reviews could not verify (two declarations of FujiHaruka/information-theory, the definition of `isotropicGaussianPDF`) are in untouched text and were not reopened.

## Source issues

- none

## For the human reviewers

- **Licence.** The "Prior formalization" paragraph of `README.md` says the five outside libraries are under the Apache-2.0 licence; their licence files were not read here. No declaration of `Suggested.lean` is taken from them: the statements are those of `main`.
