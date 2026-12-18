# Review of DifferentialEntropyAndEntropyPower (pull request #6732 at a4a5da0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 133 lines changed since `6703467`. Accepted: no finding. The three small corrections of the previous review are applied and introduce no new problem: the library's proofs of 1.2 and of the three facts of 2.1 are named with hypotheses that match the pinned declarations, the sorried 1.2 has left `Suggested.lean`, and the attribution in 3.3 now agrees with Rioul. The passages the author changed unasked (the Checks of 1.2, the positivity argument of 3.3, the comparison with the parametric Fisher information) were recomputed and hold. One format note, not blocking; the licences of the outside libraries remain for the human reviewers.

## N01 — "Not in these libraries in December 2026" (`README.md`, line 665) dates the text

The bullet replaces the report of a search by a date, which a reader a year on cannot check against anything, and the commits of the five repositories are still in the description only. Would the bullet read "At the commits named with each library, these libraries do not contain …", with each commit beside its repository's name in the paragraph's first sentences?

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: 1.2 carries `*In Tau Ceti:* TauCeti.differentialEntropy_map_affine, TauCeti.differentialEntropy_map_smul`; 2.1 names the four smoothed-density theorems; "From Tau Ceti" states each; `Suggested.lean` no longer restates 1.2.
- C02 — repaired: the description's paragraph "Order with the pin bump" says the later of the two is rebased and the imports and names rechecked at the new pin.
- C03 — repaired: 3.3 reads "Proposition 3, (17a), p. 8; the weighted form (17c) is credited there to Stam and its equivalence with (17a) to de Bruijn".
- N01 — partly repaired: the search report is gone; the bullet now carries a date and the commits are not in the README (N01 above).
- N02 — repaired: "For `d ≥ 1` a Dirac mass has `h = −∞`, and so does the law `(δ₋₁ + δ₁)/2` on the line".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 Check: Laplace law, `x ↦ 2x` | `h = 1 + log 2`; shift `log 2` | `1.693147`; `1.693147 + 0.693147 = 2.386294` | agrees (`1.6931`, `2.3863`) | none |
| 1.2 Check: `d = 2`, `A = 2 • 1` | standard Gaussian; `log det = log 4`; wrong rule `log 2` | `log(2πe) = 2.837877`; `+1.386294 = 4.224171`; `+0.693147 = 3.531024` | agrees; the Check separates `d log |a|` from `log |a|` | none |
| 1.2 Check: `A = diag(2, 3)` | `log 6 = 1.791759` | `2.837877 + 1.791759 = 4.629636` | `4.6296` is right (was `4.6297`) | none |
| 1.2 against `TauCeti.differentialEntropy_map_affine`, `…_map_smul` | probability `μ`; `a = 2`, `d = 2` | finite `μ`, `x ↦ c + A x`, shift `μ(E) log |det A|` = `log |det A|`; `finrank · log |a| = 2 log 2` | contract lines match the pin | none |
| 2.1 against the four smoothed-density theorems | `μ₀ = δ_x`, `s² = t`; `N(m, S)`, `S = 0`, `d = 1`; `a = 2` | `d/s²`; `trace (s² • 1)⁻¹ = 1/s²`, equal to the Dirac value; factor `(a²)⁻¹ = 1/4` | contract lines match the pin (`s ≠ 0`, finite `μ₀`, `S` positive semidefinite) | none |
| 1.1 Check: Dirac mass | `d = 1`; `d = 0` | no density, `h = ⊥`; `volume = δ`, `h = 0` | the restriction `d ≥ 1` is needed and stated | none |
| 3.3 route: `J(p) > 0` for `d ≥ 1` | `J(p) = 0` with `p` positive smooth; `d = 0`; a step density (old argument) | continuous `‖∇p‖²/p ≥ 0` with integral `0` vanishes everywhere, `p` constant, `∫ p = ∞`; `d = 0`: `J = 0`, both sides `∞`; indicator of `[0,1]`: gradient `0` almost everywhere | new argument holds; it uses smoothness, which 2.1 gives | none |
| Scope: location family against MathematicalStatisticsFoundations 4.3 | score `−p′/p` at `θ = 0`; `p ∝ q²`, `q = (2 + sin x³)/(1 + x²)` | `∫ (p′/p)² p = ∫ p′²/p`; `q′ = 3cos(x³) − 3cos(x³)/(1+x²) + O(x⁻³)`, `p′²/p ∝ 4q′²`, not integrable; `x² p ~ 9x⁻²` at most, integrable; Bochner integral gives `0`, `∫⁻` gives `∞` | the two values differ as stated | none |
| Scope: Cramér–Rao from 4.3 with `W(x) = x` | `∫ x f_θ = θ + m` | derivative `1`, so `1 ≤ Var · J`; hypotheses listed equal those of 4.3 (square-integrable `W`, two differentiation identities, `J > 0`) | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6703467`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 Fisher information of smoothed laws | DenoisingDiffusion §3.1 | yes, on main | yes | smoothed density, positivity, smoothness, `noisyScore` |
| 2.1 Fisher information of smoothed laws | DenoisingDiffusion §3.3 | yes, on main | yes | second moment of the score at most `d/s²` |
| Scope and ownership | MathematicalStatisticsFoundations 4.3 | yes, on main | yes (not consumed) | Bochner-integral Fisher information; information inequality with the hypotheses the README lists |

- Previous points checked: 5 (three small corrections, two format notes); 4 repaired, 1 partly.
- Library declarations opened at the pin: 7 (`TauCeti.differentialEntropy_map_affine`, `TauCeti.differentialEntropy_map_smul` in `TauCeti/InformationTheory/DifferentialEntropy/Basic.lean`; the four `TauCeti.locationFisherInformation_smoothedDensity_*` theorems in `TauCeti/InformationTheory/FisherInformation/SmoothedDensity.lean`; `TauCeti.Probability.multivariateGaussian_conv_multivariateGaussian`, which is in `TauCeti/Probability/Distributions/Gaussian/Sum/Multivariate.lean` as the corrected line says).
- Source locators checked in the changed passages: Rioul (17a), (17c) and the attribution sentence (Rioul2011 lines 372, 388, 392–393, printed p. 8); (5) on p. 6 (line 234). The Polyanskiy–Wu locators of 1.2 are unchanged from the previous review.
- Cross-roadmap citations resolved: 3 (table above).
- Elaboration of `TauCetiRoadmap/DifferentialEntropyAndEntropyPower/Suggested.lean`: 10 `sorry` warnings, nothing else; no `set_option`, no sorry'd data. The diff changes no Lean statement: it removes the sorried 1.2 and edits comments and the module docstring, which now says that 1.2 is proved in the pinned Tau Ceti.
- Dependency check: `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Record: no layer, heading or item removed or renumbered; 1.2 keeps its statement and gains its *In Tau Ceti:* line. Nothing changes outside the folder against `main`; a trial merge with `main` is clean.
- The pull request's text agrees with the head: 10 warnings, the removal of the sorried 1.2, the four removed Lean declarations, the corrected sentences, the order with the pin bump, no README line over 100 characters.

Overlap check: read GaussianChannelsAndWaterFilling, LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, EntropyAndSourceCoding, DiffusionReverseStepKLBound, ScoreBasedDiffusion, DenoisingDiffusion as the previous review did; the change adds no object, so nothing new is shared. The smoothed density and its score stay with DenoisingDiffusion, the parametric Fisher information with MathematicalStatisticsFoundations, both cited.

Source independence: changed passages only; 5 passages compared with 1 source (Rioul2011) and with the docstrings of the two Tau Ceti files, none shared; largest share Rioul2011; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The entropy power inequality in Lieb's form and Stam's Fisher information inequality are the starting point of Madiman–Barron (2007) on monotonicity of entropy and of the Rényi and reverse inequalities surveyed by Madiman–Melbourne–Xu (2017); rests on the README's references.

Scope: mainstream mathematics — information theory; headline targets (Stam's inequality, de Bruijn's identity, the entropy power inequality) are in Rioul, IEEE Transactions on Information Theory 57 (2011), 33–55, and Madiman–Barron, same journal 53 (2007), 2317–2329, both venues confirmed from Crossref; no cited author or repository owner matches the pull request's author; the definitions are in the pinned Tau Ceti.

## Not verifiable

- "Not in these libraries in December 2026" (`README.md`, line 665): a negative claim over outside repositories that were not searched in this review.
- The items the previous review could not verify (two declarations of FujiHaruka/information-theory, the definition of `isotropicGaussianPDF`) are in untouched text and were not reopened.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` line 592 says the five outside libraries are under the Apache-2.0 licence; their licence files were not read here. No declaration of `Suggested.lean` is taken from them: the statements are those of `main`.
