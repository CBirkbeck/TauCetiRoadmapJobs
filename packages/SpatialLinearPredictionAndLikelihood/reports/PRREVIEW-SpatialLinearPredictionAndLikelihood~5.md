# Review of SpatialLinearPredictionAndLikelihood (pull request #10468 at 631a74f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `93b9b6d`. Accepted: the change replaces the negative-control Check of 2.5, whose sentence "without a trend (`p = 0`) the only contrast is `0`" was false (with `p = 0` the constraint `𝐅ᵀc = 0` is empty, so every vector is a contrast), by a one-observation example whose five values I recomputed and found correct; no statement, heading or Lean declaration changes. There are no findings, no small corrections and no format notes. As in the earlier reviews, none of the cited works could be read legally, which is left to the human reviewers.

## Previous findings

The previous report on this folder (at another pull request) had no finding, no small correction and no format note, so there is nothing to check for repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New Check of 2.5, first sentence: with `p = 0` every coefficient vector is a contrast | `𝐅` the `ι × Fin 0` matrix; the Lean hypothesis `c₀ • f x₀ + 𝐅ᵀc = 0` | both sides lie in `Fin 0 → ℝ`, a one-point space, so the constraint holds for every `(c₀, c)` | true; the replaced sentence ("the only contrast is `0`") was false | none |
| New Check of 2.5: variance of the contrast `(0, 1)` | independent centred `ε₀, ε₁, Y` of variance 1; fields `ε` and `ε + Y` | `Var(ε₁) = 1`; `Var(ε₁ + Y) = 1 + 1 = 2` | agrees with `1` and `2`; `hvar` fails | none |
| New Check of 2.5: mean squared errors and best weights | predictor `w·(observation)`, `c = 0` forced by centring | before: `E(ε₀ − wε₁)² = 1 + w²`, minimum `1` at `w = 0`; after: `E(ε₀ + Y − w(ε₁ + Y))² = 1 + (1 − w)² + w² = 2 − 2w + 2w²`, derivative `−2 + 4w`, minimum `3/2` at `w = 1/2` | agrees; the conclusion of the theorem fails with its hypothesis | none |
| `isBLUP_iff_of_contrastVariance_eq` (2.5, unchanged) at `p = 0` | all `(c₀, c)` are contrasts | equal variances of all linear combinations give equal covariances by polarisation, so equal `𝐊`, `𝐤`, `k₀` and equal predictors | theorem true at `p = 0`; the new Check is consistent with it | none |
| First Check of 2.5 (unchanged) against the new one | `f ≡ 1`, one observation, contrast `(1, −1)` | `Var(ε₀ − ε₁) = 2` and `Var((ε₀ + Y) − (ε₁ + Y)) = 2` | equal, as that Check says; no contradiction with the new Check, where `(0, 1)` is a contrast only because `p = 0` | none |
| Checks of 2.1 and 2.2 on `p = 0` (untouched, affected) | `IsUnbiasedPredictor` at `p = 0`, centred `ε` | says `c = 0` only; `IsBLUP` is best affine prediction of `ε(x₀)`, so the best weights are `0` and `1/2` as above | consistent with the new Check | none |
| The record: README at `93b9b6d` against the head | layers, headings, Lean declarations | 7 layers at both; 0 headings and 0 declarations removed, added or restated; the diff is one bullet of the Checks of 2.5 | nothing removed from the record | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 (through the Dependencies of Layer 2; the section has no cross-roadmap need of its own) | GaussianLinearModels §2.4 | yes, on `main`: "2.4 Aitken's theorem and generalized least squares" | yes (used by 2.4 here, not by the changed Check) | untouched by the change |

- Source locators checked against the text: 0. The changed bullet cites no source; the two locators of 2.5 (Stein §1.5, pp. 8–9; Handbook ch. 6, p. 82) stand on untouched lines and could not be read (below).
- Library declarations opened at the pins: none needed; the Lean file is unchanged. `IsBLUP`, `IsUnbiasedPredictor`, `ukMSE` and the two theorems of 2.5 were read in `TauCetiRoadmap/SpatialLinearPredictionAndLikelihood/Suggested.lean` and agree with the README's 2.5.
- Cross-roadmap citations resolved: 1 (the table above). No other roadmap on `main` cites §2.5; EquivalenceOfGaussianMeasuresAndInfillAsymptotics cites §§1.1, 1.2, 2.1 and 2.2, all untouched. The two Lean names the resolver lists as found nowhere (`IsBLUP.error_contrast`, `IsBestAffinePredictor.affineMSE_le_comp`) are this roadmap's own theorems.
- Elaboration: `lake env lean` on `Suggested.lean` gives 51 `sorry` warnings, no error and no other warning. No declaration changed, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints and outside the folder: one unit changes, 2.5, recorded `strengthened` in `goals/fingerprint-changes/SpatialLinearPredictionAndLikelihood-fx1.toml`, and read so by the check. The change replaces the content of a Check and is not a pure rewording, so the cautious kind stands. Nothing else changes outside the folder.
- Pull request text against this head: the title names the section; the description's values (`1`, `2`, `1 + w²`, `2 − 2w + 2w²`, `0`, `1/2`) are those of the head; "No Lean file changes" holds. `metadata.toml` (`topic = "math.ST"`, no `core` key, right for spatial statistics) is unchanged.
- Filed text: none found.

Overlap check: read EquivalenceOfGaussianMeasuresAndInfillAsymptotics, SecondOrderRandomFields, GaussianMarkovRandomFieldsAndTheSPDELink; kriging and its contrasts are owned here (the first consumes §§1.1, 1.2, 2.1, 2.2; the other two name kriging as a neighbour's subject); nothing shared. No other open pull request changes this folder.

Source independence: changed passages only: 1 passage compared with 0 sources, since the new Check cites none and is a computation of the roadmap's own; largest share Stein 1999 and Gaetan–Guyon 2010, 16 of about 70 locators each (not read: no legal copy); contents not compared (no layer added, removed or reordered).

Research link: Layers 1, 2 and 5 are prerequisites of prediction under a misspecified covariance and fixed-domain asymptotics (Stein, 1999), consumed by EquivalenceOfGaussianMeasuresAndInfillAsymptotics; Layer 7 states the increasing-domain asymptotics of Gaussian maximum likelihood of Mardia and Marshall (1984). Rests on the README's summary and its Downstream consumers section.

Scope: mainstream mathematics — the change is a correction that adds no section, target or source. Headline sources: Stein, Interpolation of Spatial Data (Springer, 1999); Gaetan–Guyon, Spatial Statistics and Modeling (Springer, 2010); Mardia–Marshall, Biometrika 71 (1984), 135–146; venues as verified in the earlier reviews from the Crossref records of their DOIs.

## Filed text

Filed text: none found.

## Not verifiable

- Stein 1999, §1.5, pp. 8–9, and the Handbook of Spatial Statistics 2010, ch. 6, p. 82, cited for the two theorems of 2.5 on untouched lines: no legal copy was found in the earlier reviews, and they were not looked for again, since the change touches no cited statement.
- The other targets of the sample (1.1, 1.3, 2.1, 2.3, 2.4, 2.6, 3.2, 3.3, 4.2, 5.1, 5.2, 6.1, 6.2, 7.1) lie in untouched text the change does not affect; their sources are unreadable for the same reason.

Automatic checks set aside as false positives: the section comment over the block of `#check` lines that pin library declarations in `Suggested.lean` was reported as a header with no declaration under it; the `#check` lines are its content, and the file is untouched by this change.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally (seven books and one Biometrika paper); wording and arrangement were compared with none. The changed Check cites no source and is a direct computation.
- **Scope.** Untouched by this change: `mardia_marshall` and `mardia_marshall_lattice` carry hypotheses the roadmap strengthened itself (README, 7.1); no source was read that states the theorem in that form.
- **Licence.** Untouched by this change: the README's "Prior formalization" section says the Lean statements follow `github.com/bjbraams/lean-MSSS` (Apache-2.0); its owner is not this pull request's author.
