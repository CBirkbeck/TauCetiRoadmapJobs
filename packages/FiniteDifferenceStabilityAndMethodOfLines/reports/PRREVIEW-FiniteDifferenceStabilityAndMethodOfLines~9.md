# Review of FiniteDifferenceStabilityAndMethodOfLines (pull request #10472 at 2e7c322)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `32a9a1c`. Accepted: no finding. The one changed passage, the first Check of §5.3, was recomputed in full: the six power norms it now gives, the eigenvalue formula and the rule for the largest positive power all agree with an independent computation (the eigenvalue formula and a direct evaluation of the matrix powers), and the three values at `1.05` times the threshold that `main` gives are indeed wrong. The statement of §5.3, its `Suggested.lean` signature, its *Needs:* line and the description were checked against this head. One small correction (the kind in the fingerprint record) and one format note in untouched text, neither blocking. Left to a human: the two books with the most locators could not be read.

## C01 — The record classifies the change of §5.3 as `strengthened`, although the statement to be proved is unchanged

A reader of the record is told that §5.3 now requires more, so the section is reopened and what depends on it waits. Between the merge base and this head the Stability item of §5.3 (hypotheses `d ≥ 0`, `h > 0`, `τ ≥ 0`, `θ ≥ 0`, the two cases, the conclusion `‖Rᵏ‖₂ ≤ 1`), its route, its *Needs:* line and `norm_thetaStep_pow_le_one` are identical; only the first Check changed, where three computed values were corrected (`12651`, `112`, `6.6` to `13266.1`, `115.102`, `6.67422`), three were given to more digits and the range `1 ≤ k ≤ 200` was made explicit. A Check has no Lean counterpart, so what must be proved is the same, which is the README's description of `editorial`.

The record's note ("Require the correctly evaluated finite-grid power norms") reads the Check as a requirement, and on that reading `strengthened` is the cautious choice; it loses nothing but the carried-over completion. If the section is meant to stay as completed as it was, the kind would be `editorial`; the entry is rewritten with `tauceti-roadmap fingerprints --pr 10472 --kinds FILE` before the record lands. Keeping `strengthened` is acceptable.

## N01 — Untouched text: README, References, the [BöS] entry gives no year

The other entries carry a year; [BöS] gives the arXiv identifier only (2014). For a separate pull request.

## Previous findings

- The previous review of this folder had no finding and no small correction. Its format note (the [BöS] entry has no year) lies in untouched text that this change does not affect; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.3 Check: step eigenvalues are `r(−4μ sin²(jπ/20))`, `j = 1..9` | `m = 9`; `R` built by elimination, 40 digits | `R` symmetric to `1e−39`; `‖R‖₂` equals `max_j abs r` to 12 digits in all six cases | true | none |
| §5.3 Check: at `μ = 1/(2 − 4θ)`, largest `‖R^k‖`, `1 ≤ k ≤ 200` | `θ = 0, 1/4, 2/5` | `0.9510565163`, `0.9752251159`, `0.9900158394` (at `k = 1`; `k = 200` gives `4.4e−5`, `6.6e−3`, `0.134`) | true (`0.951057`, `0.975225`, `0.990016`) | none |
| §5.3 Check: at `μ = 1.05/(2 − 4θ)` | `θ = 0, 1/4, 2/5` | radii `1.0486093421`, `1.0240128587`, `1.0095364443`; 200th powers `13266.138`, `115.10178`, `6.674217`; direct `‖R²⁰⁰‖₂` the same | true; `main`'s `12651`, `112`, `6.6` are wrong | none |
| §5.3 Check: "maximum at `k = 1` when at most `1`, its `200`th power otherwise" | symmetric `R`, `‖R^k‖₂ = ρ^k` | `ρ ≤ 1`: `ρ^k` decreasing, max at `k = 1`; `ρ > 1`: increasing, max at `k = 200` | true | none |
| §5.3 Check: "for explicit Euler the sufficient step condition is `dτ/h² ≤ 1/2`" | `θ = 0` in `dτ(2 − 4θ) ≤ h²` | `2dτ ≤ h²` | true | none |
| §5.3 Stability (affected, unchanged): `θ < 1/2` under the step condition | `m = 9`, threshold and `1.05 ×` threshold | threshold: `ρ < 1` for all three `θ`; above: `ρ > 1`, so the Check separates the two sides | consistent with the Check | none |
| §5.3 Check 2 (unchanged, same object) | `θ = 1/2, 3/4, 1`, `μ = 100`, `m = 9` | `‖R‖₂ = 0.98980`, `0.32879`, `0.09269` | true | none |
| §5.3 route: θ-method as Runge–Kutta, rows `(0, 0)`, `(1 − θ, θ)`, weights `(1 − θ, θ)` | `1 + z bᵀ(1 − zA)⁻¹𝟙` by hand | `k₂ = (1 + (1 − θ)z)/(1 − θz)`; `r = (1 + (1 − θ)z)/(1 − θz)` | agrees with the stated `r` | none |
| `norm_thetaStep_pow_le_one` against §5.3 | signature read | `0 ≤ d`, `0 < h`, `0 ≤ τ`, `0 ≤ θ`; `1/2 ≤ θ ∨ (θ < 1/2 ∧ dτ(2 − 4θ) ≤ h²)`; `IsUnit` and all `k` | same generality as the README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.3 | OneStepMethodsForODEs §5.1 | on main, "5.1 The stability function" | yes | defines `1 + z · bᵀ(1 − zA)⁻¹𝟙`; evaluated above on the θ-tableau |

- Changed passages reviewed: one, the first Check of §5.3 (README lines 615–620). No heading, layer, item or Lean declaration added, removed or restated; 8 layers with the ids and titles of the merge base. Nothing changed outside the folder but the pull request's own fingerprint record.
- Seeded sample: of the sampled targets only §5.3 falls in changed or affected text; its locator [HV, (6.20), Table 6.1, p. 105; (6.19), p. 104] is unchanged and could not be read (below). Source locators checked against the text: 0.
- Library declarations opened: none needed; the changed Check names no declaration. `Suggested.lean` is unchanged from `main`; the automatic targeted build passed at this head.
- Cross-roadmap citations resolved: 1 (table above).
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 32a9a1ce1cb7 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint changes: one unit, `FiniteDifferenceStabilityAndMethodOfLines.5.3`, recorded and read as `strengthened`; no unit is called `editorial`, so no completion is carried to an unproved statement (C01).
- Description against the head: the title, the eigenvalue formula, the three magnitudes `1.048609342`, `1.024012859`, `1.009536444`, their 200th powers, "the fingerprint record is strengthened" and "no Lean file changes" agree with the head and with the computation. Downstream-use check not run (review of a change); no headline changed.
- Filed text: none found.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, NonlinearStabilityOfTimeSteppingSchemes, ConditioningAndPerturbation (on main; the open list names the same roadmaps and FiniteVolumeSchemesAndHyperbolicSystems); nothing shared: the change adds no object. The other open pull request that touches this folder merges cleanly with this one; no order is needed.

Source independence: changed passages only; 1 passage compared (the first Check of §5.3) with 0 sources: it is a computation of this roadmap's own, with no source wording behind it. Largest share TE, 19 of 61 locators (HV 16). Contents not compared (no layer added, removed or reordered); the texts of TE and HV could not be read.

Research link: §5.3 is the classical stability bound for the θ-method applied to the semi-discrete heat equation, as in Hundsdorfer and Verwer (2003); the roadmap's other layers are the Kreiss matrix theorem, pseudospectra after Trefethen and Embree (2005) and the Barles–Souganidis (1991) theorem. Rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source, only corrected values in a Check. Headlines are carried by Trefethen–Embree (Princeton University Press, 2005; verified on the publisher's page), Hundsdorfer–Verwer (Springer, 2003) and Barles–Souganidis (Asymptotic Analysis 4, 1991), the last two as the README lists them.

## Filed text

Filed text: none found.

## Not verifiable

- [HV, (6.19), p. 104; (6.20) and Table 6.1, p. 105], cited in §5.3: the book has no legal open copy and is not held; the locator is unchanged from `main`.
- The description's sentence that the fingerprint, goals and section checks pass in an external run: the run was not opened; the same checks passed here at this head.

## Source issues

- none

## For the human reviewers

- **Not tested.** [TE] (19 of 61 locators) and [HV] (16), the latter the source of §5.3, could not be read: wording and arrangement were not compared with them. The change adds no prose from a source.
