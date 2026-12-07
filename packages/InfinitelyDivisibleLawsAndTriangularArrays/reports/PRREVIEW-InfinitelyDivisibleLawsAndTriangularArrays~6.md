# Review of InfinitelyDivisibleLawsAndTriangularArrays (pull request #4395 at 92cf646)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `242b2d9`. Accepted: the new conversion in §7.2 between the form `exp (i b t - c |t|^α (1 + i β sgn t ω(t, α)))` and Tau Ceti's `stableMeasure` (scale, sign of the skewness for `α ≠ 1` and at `α = 1`, the `S₁` location, the cases `α = 2` and `c = 0`) and the new Layer 7 Check at `α = 1/2` were recomputed against the pinned Tau Ceti declarations and hold; no finding results. There is no small correction and one format note, not blocking. Left to the human reviewers: Petrov's book, whose formula the conversion starts from, could not be read.

## N01 — The cited Tau Ceti files and declarations are given in shortened form

In §7.2 (line 714) and the new Check (lines 777–780), `Stable/Exponent.lean`, `Stable/Levy.lean` and `Levy/Basic.lean` stand for files under `TauCeti/Probability/Distributions/`, and `stableS1Location`, `stableMeasure_one_half_one`, `ae_lt_levyMeasure`, `stableMeasure_one_half_neg_one` live in the namespace `TauCeti.Probability`. Would the full path once, or the namespace once, suit? StandardDistributions, Layer 15, writes them in full.

## Previous findings

- none to account for: the previous review, of another pull request for this roadmap, raised no finding. Its small correction concerns a section (§6.4) that this branch does not contain and this change does not touch.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.2 conversion, `α ≠ 1`, `α < 2` | general `t`; `α = 1/2`, `s = 1`, `m = 0`, `t = 1` | pin: `-s^α|t|^α(1 - iβ₁₅ sgn t tan) + i d t`; README: `1 + iβ`; so `c = s^α`, `β = -β₁₅`, `b = d`. Instance: both `-1` | true | none |
| §7.2 conversion, `α = 1` | `β₁₅ = 1`, `s = 2`, `m = 0`, `t = 3` | pin: `Ψ(6) = -6 - i(12/π) log 6`; README with `c = 2`, `β = 1`, `b = -(4/π) log 2`: `-6 - i(12/π)(log 2 + log 3)` | true, same sign | none |
| §7.2, `α = 2` | `stableMeasure 2 β s m` | pin: `gaussianReal m (2 s²)`, exponent `i m t - s² t²`; README: `tan π = 0`, `i b t - c t²`; `c = s²`; `stableS1Location 2 β s m = m` | true, no `β` | none |
| §7.2, `c = 0` | `s = 0`, valid `α`, `β` | image of `x ↦ m + 0·x`: `δ_m`; `stableS1Location α β 0 m = m`; README: `exp(i b t)` | true, no `β` | none |
| `s = c^{1/α}` | `c = 0`; `c = 4`, `α = 2` | `s = 0`; `s = 2`, `s^α = 4 = c`; `s : ℝ≥0` since `c ≥ 0` | true | none |
| Check, `α = 1/2`, right-supported | Lévy law location `μ`, scale `s`; `μ = -1`, `s = 1`, `t = 1` | `exp(iμt - |st|^{1/2}(1 - i sgn t))`: README form needs `β = -1`; at `t = 1`: `-i - (1 - i) = -1`; with `β = +1`: `-1 - 2i` | true: `β = -1`, `β₁₅ = 1` | none |
| Check, the supports | `stableMeasure_one_half_one`, `_neg_one` at the pin | `levyMeasure (m - s) s`, null on `(-∞, m - s]`; reflection of `levyMeasure (-m - s) s`: carried by `(-∞, m + s)` | true; the control separates the two signs | none |
| Check, Lévy measure on `(0, ∞)` | README §7.2 triplet form, `c₋ = 0`, `α = 1/2` | law bounded below with power density `c₊ x^{-3/2}` on `(0, ∞)`: the Lévy law, right-supported | consistent with §7.2 | none |

- Source locators checked against the text: 0. The change adds no source locator; the sampled sections that fall in Layer 7 (7.1, 7.3) are neither changed nor affected (they do not use the parametrised form), and no other sampled section is touched.
- Library declarations opened at the Tau Ceti pin `2fd255d`: 13 (`stableCharacteristicExponent`, `stableS1Location`, `stableS1Location_of_ne_one`, `stableS1Location_one`, `stableCharacteristicExponent_add_location_eq_s1_of_ne_one`, `stableCharacteristicExponent_add_location_eq_s1_one` in `TauCeti/Probability/Distributions/Stable/Exponent.lean`; `stableMeasure`, `charFun_stableMeasure` in `Stable/Basic.lean`; `stableMeasure_one_half_one`, `stableMeasure_one_half_neg_one` in `Stable/Levy.lean`; `levyMeasure`, `levyMeasure_Iic_self`, `ae_lt_levyMeasure` in `Levy/Basic.lean`). All exist with the statements the README uses.
- Cross-roadmap citations resolved: 1 (StandardDistributions, Layer 15, on main: §15.1 gives `stableMeasure α β s m` in the `S₀` convention with the exponent and `S₁` location used above). The untouched passages that cite Layer 15 (the overview, the example of Layer 3, Scope, the supplier list) say nothing about the parametrisation and are not contradicted.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Record: the README at the merge base and at the head have the same 8 layers; no heading, item or Lean declaration is removed or renamed.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 51 `sorry` warnings, no error and no other warning. No Lean statement is added or changed, so there was no new signature to compare and no one-tactic probe to run.
- Pull request text: title and description agree with the head (one file, two places, the displayed formula kept, the four conversion clauses, the Check and its control, no statement, Lean name or dependency changed; the quoted `S₁` form is that of `stableCharacteristicExponent_add_location_eq_s1_of_ne_one`).
- Another open pull request (the one adding §6.4 to this roadmap) changes other lines of this README and merges cleanly with this head; nothing to order.

Overlap check: read LevyProcesses, SkorokhodSpace, SeriesOfIndependentRandomVariables (main) and StableLocalLimitTheorems, SpectrallyPositiveLevyProcesses (open); nothing shared: the parametrised stable laws stay with StandardDistributions, Layer 15, which this text cites, and the two open roadmaps use `stableS1Location` in the same sense.

Source independence: changed passages only: 2 passages compared with 0 readable sources (the added text cites Tau Ceti declarations and no new source; Petrov not read), none shared; largest share Klenke, not read; the change adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 7 classifies the stable laws and their domains of attraction (Petrov 1995, Theorems IV.11–IV.12; Klenke, Theorem 16.22), the limit laws of normalised i.i.d. sums; the change ties that classification to the parametrised family of StandardDistributions, Layer 15 (Nolan 2020). Rests on the README's sources and the supplier's README.

## Not verifiable

- Petrov, Theorem IV.12, p. 90 (untouched locator; the book is not legally readable here): that its formula carries `1 + i β` with these `ω`. The conversion was verified from the README's displayed formula as written, which the change keeps.

## Source issues

- none

## For the human reviewers

- Not tested: Petrov 1995 (the README's source for the stable characteristic function, §7.2 line 709) could not be read; the sign conversion is correct for the formula as the README displays it.
- Not tested: Klenke, the source with the largest share of the locators, remains unread, as in the earlier reviews.
