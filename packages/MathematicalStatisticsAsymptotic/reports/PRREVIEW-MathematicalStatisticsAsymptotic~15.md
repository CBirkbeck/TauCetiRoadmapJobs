# Review of MathematicalStatisticsAsymptotic (pull request #10863 at 46e49dc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `ab18e07`. The change restates the `L²`-continuity hypothesis of 9.6 (`regression_mEstimator_asymptotically_linear`) with the lower integral and says in the README that the expectation is taken in `[0, ∞]`; the new hypothesis was checked to imply the old one (proved in a scratch file), to agree with the README and with Hjort–Pollard Thm 2.2, and the file elaborates. There is no finding and no small correction; one format note on untouched text, not blocking. The questions left for a human are the classification of the fingerprint change and the standing ones on source access.

## N01 — Untouched text: `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean`, `outerLIntegral_iSup_sub_le_packingEntropyIntegral` (line 442) uses a deprecated name

The pinned Mathlib reports `NNDist.nndist` as deprecated in favour of `NNDist.nnDist`, so the file elaborates with one warning that is not a `sorry`. Writing `nnDist s t ^ 2` there removes it. This pull request did not write the line; it is a remark for a separate change.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
|---|---|---|---|---|
| 9.6 `hψcont`, new form against old | a `t` where `(ψ(e−t)−ψ e)²` is not `F`-integrable; any measurable `ψ` | Bochner integral `= 0` (`integral_undef`): old hypothesis sees nothing | lower integral `= ∞`; new hypothesis excludes it near `0` | new ⇒ old proved in scratch (`integral_eq_lintegral_of_nonneg_ae`, `ENNReal.tendsto_toReal`), exit 0; statement requires less |
| 9.6 hypothesis on the README's two examples | least squares `ψ(u) = u`; least absolute deviations `ψ = sign`, Laplace errors, `t = 0.1` | `E(ψ(ε−t)−ψ(ε))² = t²`; `= 4·P(ε between 0 and t) = 2(1−e^{−0.1}) ≈ 0.1903` | both finite and `→ 0`; Bochner and lower integrals agree | both forms hold; no change |
| 9.6 README against Lean | README lines 2220–2225 against the elaborated type | "`E(ψ(ε−t)−ψ(ε))² → 0` … taken in `[0, ∞]`" | `Tendsto (fun t ↦ ∫⁻ e, ENNReal.ofReal ((ψ (e − t) − ψ e) ^ 2) ∂F) (𝓝 0) (𝓝 0)`; the square is `≥ 0`, so `ofReal` truncates nothing | same generality |
| 9.6 proof route's variance step | design point `x`, step `u = xᵀs/√n` | convexity: `|ρ(ε−u)−ρ(ε)+uψ(ε)| ≤ |u|·|ψ(ε−u)−ψ(ε)|`, so the remainder's second moment is `≤ u²·E(ψ(ε−u)−ψ(ε))²` | sum over `i ≤ n`: `≤ (n⁻¹∑(xᵢᵀs)²)·sup_{|u| ≤ δₙ} E(…)² → sᵀQs·0`, which needs the expectation finite near `0` | the `[0, ∞]` reading is the one the route uses |
| 9.6 against Hjort–Pollard Thm 2.2 | Thm 2.2 (printed p. 4), §3D (pp. 7–9) | source assumes `∑ vᵢ(s/√n) → 0`, `vᵢ` a variance of the remainder: finite and tending to `0` | README/Lean: the second moment tends to `0` in `[0, ∞]`, so finite near `0` | locators and hypothesis agree |
| 9.6 degenerate `p = 0`, `n = 0` | `EuclideanSpace ℝ (Fin 0)`; `Fin 0` | `⨆ i : Fin 0, ‖xd i‖ = sSup ∅ = 0`, `0/√0 = 0` | both sides of the conclusion are `0` in the zero space | holds; unchanged by the diff |

- Source locators checked against the text: 2 of the 3 the changed item cites (Hjort–Pollard Thm 2.2 at HP11 line 176, printed p. 4; §3D at HP11 lines 313–400, printed pp. 7–9: least squares p. 8, least absolute deviations p. 9). None of the fifteen sampled sections lies in or is affected by the changed passage; they were not re-read.
- Library declarations opened at the pin: `MeasureTheory.integral_undef`, `MeasureTheory.integral_eq_lintegral_of_nonneg_ae`, `ENNReal.tendsto_toReal` (used in the scratch proof, which elaborates); the pinned Tau Ceti has `isBoundedInProbability_rate_mEstimator` (`TauCeti/Statistics/Asymptotic/MEstimation/Rate.lean`, the rate theorem of 5.6) and nothing on regression M-estimators.
- Cross-roadmap citations: the `*Needs:*` line of 9.6 (1.1, 1.2; Mathlib `ConvexOn`) cites no other roadmap, so no citation table is owed; no roadmap on main cites 9.6 or the declaration.
- Dependency check: `depcheck: 150 roadmaps, 1056 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ab18e07f724e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` with `lake env lean`: exit 0; 87 warnings "declaration uses `sorry`" and the one deprecation warning of N01; no error, no `set_option`. The elaborated type of the changed theorem was compared with the README item; no binder lost. The changed theorem is not padding (no one-tactic close: its conclusion is a limit theorem).
- Record against the merge base: 9 layers, none removed, retitled or added; no heading or Lean declaration removed or added; no file changed outside the folder other than the pull request's own fingerprint record.
- Fingerprint change: 9.6, recorded `editorial`. The README's mathematics is unchanged (the expectation is named as extended-valued); the Lean hypothesis is strengthened, so the new statement follows from the old one (scratch proof above) and no recorded completion could carry over to an unproved statement; 9.6 has none recorded (the roadmap's status lists it as missing). Not raised.
- Pull-request text against the head: title and each sentence of the description agree with the diff (Bochner integral `0` when not integrable: confirmed; lower integral in Lean and `[0, ∞]` in the README: confirmed; "elaborates": confirmed). The claims that the earlier statement was false and that a Lean proof exists in a draft were not checked and the change does not depend on them.
- Filed text: none found.

Overlap check: read MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric, MathematicalStatisticsFoundations, MathematicalStatisticsHigherOrderAndResampling (main) for regression M-estimators and for citations of 9.6; nothing shared. The open roadmaps closest in vocabulary (RandomPerceptrons, GaussianFieldsSupremaAndExcursions, BayesianInverseProblemsAndGaussianPriors, LargeDeviations, LawOfTheIteratedLogarithm) were searched for the object and cite neither 9.6 nor Hjort–Pollard.

Source independence: changed passages only; 1 passage compared with 1 source (Hjort–Pollard, Thm 2.2 and §3D), none shared (the added clause is nine words of the roadmap's own); largest share vdv, 82 of 120 locators as counted by an earlier review, no locator changed; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap develops the first-order asymptotic and robust theory of van der Vaart (1998), van der Vaart–Wellner (2023), Jurečková–Sen (1996) and Huber: Donsker classes, Z-estimators, local asymptotic normality, minimax robustness; 9.6 is the convexity argument of Hjort–Pollard (1993). Rests on the README overview and References, and on the Hjort–Pollard text.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's References give them: van der Vaart, Cambridge University Press 1998; van der Vaart–Wellner, Springer, 2nd ed.; Jurečková–Sen, Wiley 1996; venues not re-verified this round. Hjort–Pollard read on arXiv (1107.3806).

## Filed text

Filed text: none found.

## Not verifiable

- Jurečková–Sen §5.5, p. 215 and Thm 5.5.1, p. 218 (the first locator of the changed item): no legal copy was readable; the locator is unchanged by the diff and the hypothesis was checked against Hjort–Pollard instead.
- The description's statements that the earlier Lean statement was false and that the new one is proved in an unsubmitted draft: neither the construction nor the draft is in the pull request.

Automatic checks set aside as false positives: the targeted build — the build succeeds (exit 0, no error, every declaration elaborates); its one reported line is a deprecation warning for `nndist` at line 442 of `Suggested.lean`, in text this pull request does not touch, which is a matter of form and is raised as N01, not a build failure.

## Source issues

- none

## For the human reviewers

- Fingerprint kind: 9.6 is recorded `editorial` although a Lean hypothesis changed. It was strengthened (the statement asks for less, and follows from the earlier one); 9.6 has no completion recorded. Whether `editorial` is the right kind for such a change is yours to confirm.
- Not tested: vdv has the largest share of the locators and was not readable beyond its Chapter 20 in earlier reviews; Jurečková–Sen, cited by the changed item, was not readable. The changed passage was compared with Hjort–Pollard only.
