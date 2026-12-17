# Review of DifferentialEntropyAndEntropyPower (pull request #6732 at 6703467)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 209 changed lines since `5f5a1c8`. Accepted: no finding. The three definitions now imported have the bodies the README states, the four Tau Ceti declarations named exist at the pin with the stated hypotheses, the relation `N₁ = 2πe · entropyPower` and the derivation of Lieb's form from 4.2 were recomputed, and fourteen of the credited outside declarations were read in their files and say what the README says of them. There are three small corrections and two format notes, none blocking; the licences of the outside libraries are left to the human reviewers.

## C01 — The affine change of variables 1.2 and the three lemmas of 2.1 are proved in the pinned Tau Ceti, and the new *In Tau Ceti:* lines name only the definitions

The revision imports `TauCeti/InformationTheory/DifferentialEntropy/Basic.lean` and records `TauCeti.differentialEntropy` under 1.1, but the same file proves 1.2: `TauCeti.differentialEntropy_map_affine` (a finite measure, an invertible continuous linear `A`, the map `x ↦ c + A x`, shift `μ(E) log |det A|`, infinite values kept) and `TauCeti.differentialEntropy_map_smul`. With the imported definition the `sorry` of `differentialEntropy_map_affine` in `Suggested.lean` closes in one line, `simpa [add_comm] using TauCeti.differentialEntropy_map_affine μ A b` (elaborated on a copy of the file), so it asks an implementer for nothing, and the module docstring's "Every headline theorem … is stated here" now counts a statement the library has. Likewise the three facts of 2.1 are `TauCeti.locationFisherInformation_smoothedDensity_eq_lintegral_conv` (score form), `TauCeti.locationFisherInformation_smoothedDensity_multivariateGaussian` with `TauCeti.locationFisherInformation_smoothedDensity_dirac` (Gaussian value and `d/t`), and `TauCeti.locationFisherInformation_smoothedDensity_map_smul` (scaling), all in `TauCeti/InformationTheory/FisherInformation/SmoothedDensity.lean`; the line added under 2.1 names the two definitions only.

The smallest change: add `` *In Tau Ceti:* `TauCeti.differentialEntropy_map_affine`, `TauCeti.differentialEntropy_map_smul`. `` under 1.2, add the four lemma names to the line under 2.1, list the two files' theorems in "From Tau Ceti", and take the sorried 1.2 out of `Suggested.lean` (the README keeps the statement), with the docstring's list of stated headlines adjusted.

## C02 — The description does not say how this revision is ordered against the open pin bump that edits the same import lines

The open pull request that bumps the Tau Ceti pin (#5447) changes the import `TauCeti.Probability.Moments.Covariance` to `TauCeti.Probability.Moments.Covariance.Basic` in this folder's `Suggested.lean`, next to the import lines this revision replaces; a trial merge of the two heads reports a content conflict in that file (and none in the README, where the pin bump changes the path of `TauCeti.covMatrix` in "From Tau Ceti"). Whichever merges second must be rebased, and after the pin bump the three new imports and the four new names have to be checked again at the new pin. A sentence in the description saying which of the two is rebased on the other would do.

## C03 — Untouched text: `README.md`, 3.3 (line 420): Rioul credits (17c), not (17a), to Stam

"(Rioul, Proposition 3, (17a), p. 8, attributed there to Stam)": at that place the source credits the weighted form (17c) to Stam and says that its equivalence with (17a) was pointed out to Stam by de Bruijn (Rioul2011 line 392–393). The new credits paragraph leans on the same attribution. For a separate pull request: "(Rioul, Proposition 3, (17a), p. 8; the weighted form (17c) is credited there to Stam and its equivalence with (17a) to de Bruijn)".

## N01 — The credits name files of outside repositories without a commit, and the last bullet reports a search

The files and declaration names in "Prior formalization" (lines 573–649) are those of five moving repositories; the commits are in the description only, so a reader of the README a year on may find the files moved. "Not found in these libraries, nor in a search of other public Lean repositories" (line 647) describes a search made at one time. Would the commits go beside each repository's name, and the bullet read "At those commits these libraries do not contain …"?

## N02 — Untouched text: `README.md`, Check of 1.1 (line 112): "A Dirac mass has `h = −∞`" holds for `d ≥ 1`; the next bullet gives `0` for `d = 0`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, 1.1: `differentialEntropy` is `TauCeti.differentialEntropy` | body at the pin; uniform `[0,2]`; Dirac | `-boltzmannEntropy volume μ` on any `MeasureSpace`; `log 2`; `⊥` | agrees | none |
| Conventions, 2.1: `fisherInformation` is `TauCeti.locationFisherInformation` | body at the pin; density of `N(0,2)` | `∫⁻ ofReal(‖∇p‖²/p)`; `∫ (x/2)² p = 1/2` | agrees | none |
| Conventions: `smoothedDensity` is `TauCeti.Probability.smoothedDensity` | body at the pin, `ι = Fin d` | `∫ multivariateGaussianPDFReal 0 (s² • 1) (y − c • x) ∂μ₀`, the removed body | agrees | none |
| Scope: heat equation from `hasDerivAt_smoothedDensity_noise` | `s = √t`, `c = 1` | `s Δp · 1/(2√t) = (1/2) Δp`; hypotheses finite `μ₀`, `s ≠ 0` as the contract says | agrees | none |
| 1.2 against `TauCeti.differentialEntropy_map_affine` | probability `μ`; `x ↦ A x + b` | mass `1`, shift `1 · log|det A|`; `c + A x = A x + b`; one-line proof elaborates | library proves it | C01 |
| 2.1 scaling against `…_smoothedDensity_map_smul` | `c = 1`, noise `a·s` | `ofReal (a²)⁻¹ · J`; statement elaborates as an `example` | library proves it | C01 |
| Credits: `N₁ = 2πe · entropyPower` for `d ≥ 1` | uniform `[0,1]`; `h = ⊥`; `h = ⊤`; `d = 0` | `1 = 2πe · 0.0585`; `0 = 0`; `⊤ = ⊤`; `0 ≠ 2πe/(2πe)` (excluded) | holds | none |
| Credits: 4.1 from 4.2, `λ ∈ (0,1)`, `d ≥ 1` | uniforms, `λ = 1/2`; `a = 1, b = 4`; `h(μ) = ⊥` | `N(μ') = N(ν') = 0.0293`, sum `0.0585`, so `h ≥ 0 = λh + (1−λ)h` (true value `0.1534`); `2.5 ≥ 2`; right side `⊥` | holds | none |
| Credits: 4.1 at `λ ∈ {0,1}` | `λ = 0` | `μ' = δ₀`, `δ₀ ∗ ν = ν`; `0 · h(μ) + h(ν) = h(ν)`, with `0 · ⊥ = 0` in `EReal` | equal | none |
| Credits: Lieb's form without rescaling (`linear_diffEntropy_le_conv`) | 4.1 on `X/√a`, `Y/√(1−a)`, `d = 1` | `a(h(X) − ½ log a) + (1−a)(h(Y) − ½ log(1−a)) ≤ h(X+Y)`, the term stated | agrees | none |
| Credits: `isotropicGaussianPDF t` as `heatKernel (t/2)` | kernel formula | `(4π·t/2)^(−d/2) exp(−‖x‖²/(4·t/2))` = density of `N(0, t • 1)`; their apply lemma has `exp(−(2t)⁻¹‖·‖²)` | agrees | none |
| Credits: `awgnMutualInfo → 0` is the large-time limit of 2.3 | `μ = N(0,1)`, `d = 1` | `½ log(2πe(1+t)) − ½ log(2πe t) = ½ log(1 + 1/t) → 0` | agrees | none |
| Credits: heat-semigroup de Bruijn, "whole Fisher information" | variance `2t` | `d/dt h(X + √(2t) Z) = 2 · J/2 = J` | agrees | none |
| Credits: weighted form with defect gives 3.2 | defect `≥ 0` | `J(μ∗ν) + ∫(…)² = w²J(μ) + (1−w)²J(ν)` so `J(μ∗ν) ≤ …` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (smoothed densities) | DenoisingDiffusion 3.1 | yes, on main | yes | same formula; realised by `TauCeti.Probability.smoothedDensity` |
| Scope and ownership | ScoreBasedDiffusion 1.2 | yes, on main | yes | noise derivative `s Δp`, `s > 0`; the library has `s ≠ 0` |
| Scope and ownership | ScoreBasedDiffusion 2.1 | yes, on main | yes (not consumed) | untouched clause |
| From DenoisingDiffusion | DenoisingDiffusion 3.1 | yes, on main | yes | |

- Earlier review: it read another pull request of this roadmap and had no finding; of its remarks, the two long-line and trace-identity points are met on `main`, C01 and N01 remain in untouched text (C03, N02 above), and the optional remark on `λ ∈ [0, 1]` stands as the author left it.
- Library declarations opened at the pin: 9 (`TauCeti.differentialEntropy`, `differentialEntropy_map_affine`, `differentialEntropy_map_smul`, `locationFisherInformation`, the four `locationFisherInformation_smoothedDensity_*` theorems and `…_eq_lintegral_conv`, `TauCeti.Probability.smoothedDensity`, `hasDerivAt_smoothedDensity_noise`), each in the file the README or C01 names.
- Outside declarations read in their files at the description's commits: 14 (`diffRenyiEntropyPowerMeasure_one_add_le_conv`, `diffRenyiEntropyPowerMeasure`, `diffRenyiEntropyMeasure`, `linear_diffEntropy_le_conv`, `tendsto_toReal_diffEntropy_conv_gaussianReal`, `inv_add_inv_le_inv_locationFisherInfo_conv`, `HasLocationScore.toReal_locationFisherInfo_conv_add_integral_sq`, `hasDerivAt_awgnDiffEntropy`, `tendsto_awgnMutualInfo_atTop`, `shannonDiffEntropy_awgnNoisePDF`, `hasDerivAt_shannonDiffEntropy_heatFlow`, `tendsto_diffEntropy_conv_gaussianReal_nhdsWithin_zero`, `entropyPowerExt_add_ge`, the three `InfoTheory.Bridge` theorems counted once); hypotheses and carriers as the README states.
- Source locators checked in the changed passages: Polyanskiy–Wu Definition 2.6 and (2.16), p. 27, and Theorem 2.7 (b), p. 27 (finite entropies assumed there, as the README says); the Rioul locators of the rewrapped lines are unchanged.
- Elaboration of `TauCetiRoadmap/DifferentialEntropyAndEntropyPower/Suggested.lean`: 11 `sorry` warnings, nothing else; no `set_option`, no sorry'd data; one definition (`entropyPower`) with a real body. The elaborated types of the 12 declarations carry `d` and their own binders and agree with the README; 2.2, 3.2 and 3.3 differ from `main` only in the constant's name.
- One-tactic probe: 1.2 closes from the library (C01); the other ten statements are those of `main` with the same bodies behind the names.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. ScoreBasedDiffusion and DenoisingDiffusion are on `main`.
- Record: no layer, heading or item removed or renumbered; the three removed Lean definitions are replaced by the pinned ones. The description agrees with the head (six rewrapped lines, four new Tau Ceti names, 11 warnings, every README line at most 100 characters); nothing changes outside the folder; the automatic checks all passed.

Overlap check: read GaussianChannelsAndWaterFilling, LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, EntropyAndSourceCoding, DiffusionReverseStepKLBound, ScoreBasedDiffusion, DenoisingDiffusion; the smoothed density and its score are owned by DenoisingDiffusion and its time derivatives by ScoreBasedDiffusion, both cited; the change adds no object, so nothing else is shared.

Source independence: changed passages only; 6 passages compared with 2 sources (Polyanskiy–Wu, Rioul2011) and with the docstrings of the two Tau Ceti files, none shared; largest share Rioul2011, 21 of 38 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The entropy power inequality in Lieb's form and Stam's Fisher information inequality are the starting point of Madiman–Barron (2007) on monotonicity of entropy and of the Rényi and reverse inequalities surveyed by Madiman–Melbourne–Xu (2017); rests on the README's references.

## Not verifiable

- `InformationTheory.Shannon.FisherInfo.debruijn_identity_per_time` and `InformationTheory.Shannon.StamInequality.stam_inequality_smoothed_density` (FujiHaruka/information-theory): not opened.
- The definition of `isotropicGaussianPDF` (in a module `HeatFlow` of formal-papers): only its evaluation lemma was seen, which agrees with the density of `N(0, t • 1)`.
- "Not found … in a search of other public Lean repositories": a negative claim over repositories I did not search.
- The absence of `sorry`, `admit` and `axiom` was read in each opened file only, not in the modules those files import.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` line 574 says the five outside libraries are under the Apache-2.0 licence; their licence files were not read here. No declaration of `Suggested.lean` is taken from them: the statements are those of `main`.
