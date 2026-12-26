# Review of SpatialLinearPredictionAndLikelihood (pull request #7134 at 82b40e5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `d6212b7`. Accepted: the change deletes one bullet of the "Neighbouring roadmaps" list, the remark on StationaryTimeSeriesAndLinearPrediction, a roadmap that is neither on `main` nor in an open pull request; the bullet was no supplier, no `*Needs:*` entry and no statement of a target, nothing else in the folder names that roadmap, and the surrounding list reads correctly without it. There are no findings, no small corrections and no format notes. As in the earlier reviews, none of the cited works could be read legally, which is left to the human reviewers.

## Previous findings

The previous report (of this folder at an earlier pull request) had no finding, no small correction and no format note, so there is nothing to check for repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Simple kriging (the statement the deleted bullet cited): `𝐊w = 𝐤`, variance `k₀ − 𝐤ᵀ𝐊⁻¹𝐤` | stationary series, sites `t − 1` (n = 1), autocovariance `γ` | `w = γ(1)/γ(0)`; error `γ(0) − γ(1)²/γ(0) = γ(0)(1 − ρ(1)²) ≤ γ(0)`; the system is the Yule–Walker system | holds; the deleted sentence was true, and no statement depended on it | none |
| Check of 1.1: exponential covariance, sites `0, 0.3, 0.7, 1.2`, `x₀ = 0.5` | Markov reduction to the neighbours `0.3, 0.7`: `a = e^{−0.2}`, `r = e^{−0.4}` | `2a²/(1 + r) = 1.340640/1.670320 = 0.802624`; variance `0.197376`; README: `0.19738` | agrees | none |
| "Neighbouring roadmaps" list after the deletion (README lines 1025–1047) | each roadmap the remaining bullets name | KalmanFiltering, MathematicalStatisticsFoundations, MathematicalStatisticsAsymptotic, ScatteredDataKernelInterpolation, SplinesAndMultiresolution: all on `main`; StationaryTimeSeriesAndLinearPrediction: 0 occurrences in the folder at the head | consistent | none |
| The record: README at `d6212b7` against the head | layers, headings, Lean declarations | 7 layers at both; 0 headings and 0 declarations removed, added or restated; the diff is the 5 deleted lines of one bullet | nothing removed from the record | none |

- Source locators checked against the text: 0. The changed passage cites no source, and no target of the seeded sample lies in changed or affected text.
- Library declarations opened at the pins: none needed; the Lean file is unchanged.
- Cross-roadmap citations resolved: the deleted bullet was the only mention of StationaryTimeSeriesAndLinearPrediction; its pull request (#3198) is closed and unmerged, and the roadmap is absent from `main`. The consumer EquivalenceOfGaussianMeasuresAndInfillAsymptotics cites §§1.1, 1.2, 2.1 and 2.2 here, all untouched. The three Lean names the resolver lists as found nowhere are this roadmap's own theorems, declared in `Suggested.lean`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpatialLinearPredictionAndLikelihood/Suggested.lean` gives 51 `sorry` warnings, no error and no other warning. No declaration changed, so the signature comparison and the one-tactic probe of the previous review stand.
- Dependency check: `depcheck: 154 roadmaps, 794 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: nothing beyond the ten other roadmap folders of this pull request and its fingerprint-change record; no unit of this folder changes fingerprint, so the record has no entry for it and needs none.
- Pull request text against this head: the row for this roadmap ("the neighbour bullet on StationaryTimeSeriesAndLinearPrediction (#3198, closed; Yule–Walker prediction, not used) is removed") is what the diff does; "nothing changes what a target states" and "No Lean file changes" hold for this folder; `metadata.toml` (`topic = "math.ST"`, no `core` key, right for spatial statistics) is unchanged.
- Filed text: none found.

Overlap check: read EquivalenceOfGaussianMeasuresAndInfillAsymptotics, SecondOrderRandomFields, GaussianMarkovRandomFieldsAndTheSPDELink, GaussianLinearModels, MathematicalStatisticsAsymptotic, GaussianFieldsSupremaAndExcursions, GibbsSpecificationsGeneralSpinAndPseudolikelihood; kriging, spatial likelihood and variogram estimation are owned here (the first consumes §§1.1, 1.2, 2.1, 2.2; the second and third name them as a neighbour's subject; the others do not mention them); nothing shared. The one other open pull request that changes this folder (the Tau Ceti pin bump) merges cleanly with this head.

Source independence: changed passages only: 0 passages compared with 0 sources, since the change adds no text and only deletes a bullet that cited no source; largest share Stein 1999 and Gaetan–Guyon 2010, 16 of about 70 locators each (not read: no legal copy); contents not compared (no layer added, removed or reordered).

Research link: Layers 1, 2 and 5 are prerequisites of prediction under a misspecified covariance and fixed-domain asymptotics (Stein, 1999), consumed by EquivalenceOfGaussianMeasuresAndInfillAsymptotics; Layer 7 states the increasing-domain asymptotics of Gaussian maximum likelihood of Mardia and Marshall (1984). Rests on the README's summary and its Downstream consumers section.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Stein, Interpolation of Spatial Data (Springer, 1999); Gaetan–Guyon, Spatial Statistics and Modeling (Springer, 2010); Mardia–Marshall, Biometrika 71 (1984), 135–146; venues verified from the Crossref records of their DOIs.

## Filed text

Filed text: none found.

## Not verifiable

- The eight cited works (Stein 1999, Gaetan–Guyon 2010, Mardia–Marshall 1984, Diggle–Ribeiro 2007, Cressie 1993, Chilès–Delfiner 2012, van Lieshout 2019, the Handbook of Spatial Statistics 2010): no legal copy, as in the earlier reviews; not looked for again, since the change touches no cited statement.

Automatic checks set aside as false positives: the section comment over the block of `#check` lines that pin library declarations in `Suggested.lean` was reported as a header with no declaration under it; the `#check` lines are its content, and the file is untouched by this change.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally (seven books and one Biometrika paper); wording and arrangement were compared with none. The change itself adds no text.
- **Scope.** Untouched by this change: `mardia_marshall` and `mardia_marshall_lattice` carry hypotheses the roadmap strengthened itself (README, 7.1); no source was read that states the theorem in that form.
- **Licence.** Untouched by this change: the README's "Prior formalization" section says the Lean statements follow `github.com/bjbraams/lean-MSSS` (commit `6826ba2`, Apache-2.0); its owner is not this pull request's author.
