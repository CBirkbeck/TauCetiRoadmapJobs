# Review of TweedieDistributions (pull request #9954 at 2fd68c9)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The mathematics of the plan is sound where I could compute it (the canonical coordinates, the fourth-moment exclusion of `0 < p < 1`, the compound Gamma and stable parameters, scaling and weighted averaging all check), with one false Check (the Gamma cumulant function at `p = 2` lacks its factor `1/φ`). The folder has no `Suggested.lean` although the headline statements are statable today, no statement carries a source locator, and §0.1 plans again a tilt calculus that StandardDistributions §7.8, Mathlib and Tau Ceti already have. There are one small correction and three format notes; two questions are left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, although the headline statements are statable against the pinned libraries

A roadmap's acceptance test is its `Suggested.lean`; the folder holds only `README.md` and `metadata.toml`, so nothing was built and the two names the README writes in code font as declarations (`IsPowerLawAt` in §1.1 and §4.1, `tweedieMeasure` in §4.1) are declared nowhere.

The headlines are statable now. I put the README's own code block (lines 42–51) in a probe file with `import Mathlib.Probability.Moments.Basic`, `Mathlib.Probability.Distributions.Gamma`, `Mathlib.Analysis.SpecialFunctions.Pow.Real` and `Mathlib.Analysis.Calculus.Deriv.Basic`; both definitions elaborate unchanged, and so do three `sorry` statements on them: uniqueness (`IsPowerLawAt P p μ φ → IsPowerLawAt Q p μ φ → P = Q`), exclusion (`0 < p → p < 1 → 2 / (p * (1 - p)) < φ → ¬ IsPowerLawAt P p 1 φ`), and existence for every `μ, φ > 0` iff `IsTweediePower p`.

The smallest change: add `TauCetiRoadmap/TweedieDistributions/Suggested.lean`, namespace `TauCetiRoadmap.TweedieDistributions`, with the two definitions and the headline theorems of §§1.1, 1.2 and 4.1 (and, if wanted, the model of §0.2 as a structure with a real body, for the classification as §4.1 states it), each with `sorry` and a docstring; name in the module docstring any headline left out and what it lacks. `tweedieMeasure` is a five-branch construction and can stay a README target written in prose.

## R02 (P2) — The Check of §1.1 gives the cumulant function at `p = 2` without its factor `1/φ`

Line 121 says that at `p = 2` the CGF is `−log(1−φμt)`. From the table of §1.1, `θ = −1/μ` and `κ(θ) = −log(−θ)`, so the formula of §0.2 gives `K(t) = (κ(θ+φt) − κ(θ))/φ = −log(1 − φμt)/φ`. The law of §2.1 agrees: Gamma with shape `1/φ` and rate `1/(φμ)` has `M(t) = (1 − φμt)^(−1/φ)`. As written, the Check has variance `K″(0) = φ²μ²`, not `φμ²`, and is right only at `φ = 1`. Write `−log(1−φμt)/φ`.

## R03 (P2) — No statement carries a source locator

The twelve sections state the classification, the canonical coordinates, the exclusion of `0 < p < 1`, the compound Poisson and stable constructions and the density series with no theorem, section or page of any source; the References list gives five works and what each is about, nothing more. A reader cannot tell which statement each source supports, and the sample of locators this review is meant to check is empty.

Give each section the locator of its main statement in Jørgensen 1987 or Jørgensen 1997 (the reproductive model and its transform in §0.2; the power variance functions and admissible powers in §§1.1 and 4.1; the stable construction in §§3.1–3.2; scaling and convolution in §4.2), in Dunn and Smyth 2005 for the series of §5.1, and in Nolan for §3.1. Two I could confirm in Nolan's chapter 1 (the author's text): the relation `δ₁ = δ₀ − βγ tan(πα/2)` between the two parameterizations for `α ≠ 1` is in §1.3, printed p. 9, and the supports are Lemma 1.10. If the fourth-moment argument of §1.2 is not the source's proof of the exclusion, say so in one clause and give the locator of the source's statement of the result.

## R04 (P2) — §0.1 plans again the tilt calculus that StandardDistributions §7.8 and the pinned libraries already state, and credits Mathlib with a uniqueness theorem it does not have

§0.1 says "prove" for the domain of a tilt, `K_tilt(t) = K_P(a+t) − K_P(a)`, composition of tilts, the first two derivatives of `K_P` as mean and variance, integrability of polynomial moments under the tilt, and equality of laws from equal CGFs near zero; "Scope and ownership" then says this roadmap owns "its local cumulant calculus" while the supplier contracts say §7.8 "supplies the tilt calculus". An implementer cannot tell which of the two holds, and the items would be built twice.

At the pin: `TauCeti.integrableExpSet_tilted_mul`, `TauCeti.mgf_tilted_mul` and `TauCeti.cgf_tilted_mul` (`TauCeti/Probability/Moments/Tilted/Basic.lean`), Mathlib `MeasureTheory.tilted_tilted`, `ProbabilityTheory.integral_tilted_mul_self`, `ProbabilityTheory.variance_tilted_mul` and `ProbabilityTheory.memLp_tilted_mul` (`Mathlib/Probability/Moments/Tilted.lean`), all listed in StandardDistributions §7.8. Uniqueness from the MGF near zero is `TauCeti.Measure.ext_of_mgf` (`TauCeti/Probability/Moments/Determinacy.lean`), whose docstring records it as an open item of Mathlib's `ComplexMGF.lean`; the *Needs* line of §0.1 and "From Mathlib" call it Mathlib's. MathematicalStatisticsFoundations §3.3 owns the first and second derivative of the log partition function in general. The same holds in §5.1, which derives the convolution of equal-rate Gamma laws "by MGF uniqueness": StandardDistributions §1.6 has it as `TauCeti.Probability.gammaMeasure_conv_gammaMeasure`.

The smallest change: in §0.1 say "use" for those items and name the declarations; keep as this roadmap's targets what is new (the inverse-tilt identity if wanted, the third derivative as third central moment, the fourth as fourth central moment minus `3v²`); move MGF uniqueness from "Mathlib" to Tau Ceti on the *Needs* line and in the supplier contracts; in the scope paragraph claim the third and fourth cumulant identities and the model of §0.2 only; in §5.1 cite §1.6 for the Gamma convolution and keep the induction to `n` folds.

## C01 — The description does not say that the pull request adds no `Suggested.lean`

The description says an assistant helped draft "the suggested Lean signatures"; the only Lean in the change is the code block in the README's Conventions. Until R01 is repaired, say "the two definitions in the README's Conventions; the folder has no `Suggested.lean` yet"; after it, the sentence is right as it stands.

## N01 — Supplier lists on *Needs* lines

`StandardDistributions §1.4, §1.6, §1.10, §7.1` (§2.1) and the like in §§0.2, 2.2, 3.1, 3.2, 4.2 and 5.1 are safer as `StandardDistributions §§1.4, 1.6, 1.10 and 7.1`: the project's tools read a later `§1.6` standing alone as possibly this roadmap's own.

## N02 — Namespace of the proposed declarations

The Conventions place `IsTweediePower` and `IsPowerLawAt` in `TauCeti.Probability`, the library's namespace; a roadmap's declarations live in `TauCetiRoadmap.TweedieDistributions`. Library names on *Needs* lines (`ProbabilityTheory.mgf`, `ProbabilityTheory.HasLaw`, `lintegral_tsum`) would read better in code font, and `stableS1Location` with its namespace.

## N03 — A Check that would pin the stable normalisation of §3.1

At `p = 3`, `φ = 1`: `α = 1/2`, `C = −√2`, `s = (√2 cos(π/4))² = 1`, `b = tan(π/4) = 1`, so `Q = S₀(1/2, 1, 1, 1)`, the Lévy law with location `0` and scale `1` (StandardDistributions Layer 15, Examples), with `K_Q(u) = −√(2|u|)` for `u ≤ 0`. The `S₁` reading of the same four numbers would shift the support to `[1, ∞)`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 cumulants | Gaussian `N(m, v)` | `K⁗ = 0`; `μ₄ − 3v² = 3v² − 3v² = 0`, `μ₄ = 3v² > 0` | Check true | R04 (ownership) |
| 0.2 model transform | tilt by `a`; average of `n` | `K(a+t) − K(a) = (κ(θ+φa+φt) − κ(θ+φa))/φ`; `nK(t/n) = (κ(θ+(φ/n)t) − κ(θ))/(φ/n)` | both give `P(θ+φa, φ)`, `P(θ, φ/n)` | none |
| 1.1 table | `p = 1, 2, 0, 3` | `dθ/dμ = μ^(−p)`, `dκ/dμ = μ^(1−p)`: `log μ / μ`; `−1/μ / log μ`; `μ / μ²/2`; `−1/(2μ²) / −1/μ` | table true | none |
| 1.1 Check | `p = 0`; `p = 2` | `μt + φt²/2` ✓; README `−log(1−φμt)`, computed `−log(1−φμt)/φ` | second false | R02 |
| 1.2 inequality | `E(Y² − v − (κ₃/v)Y)²` | `μ₄ − v² − κ₃²/v = κ₄ + 2v² − κ₃²/v` | true | none |
| 1.2 power law | `K″ = φK′^p` twice | `κ₃ = pφ²μ^(2p−1)`, `κ₄ = p(2p−1)φ³μ^(3p−2)`; sum `2φ²μ^(2p) + p(p−1)φ³μ^(3p−2)` | true | none |
| 1.2 Check | `p = 1/2, μ = 1, φ = 10` | `200 − 250 = −50`; threshold `2/(p(1−p)) = 8 < 10`; small `μ`: `2 + p(p−1)φμ^(p−2) → −∞` | true | none |
| 2.1 three powers | `p = 1`; `p = 2` | `(μ/φ)(e^(φt) − 1)` both sides; Gamma mean `μ`, variance `φμ²`; `φ = 2`: atoms `{0,2,4,…}`, mass `e^(−μ/2)` at 0 | true | none |
| 2.2 compound Gamma | general; `p = 3/2` | `κ(θ+φt)/κ(θ) = (1 − t/r)^(−a)`, `λ = κ(θ)/φ`; `a = 1`, `r = 2/(φ√μ)`, `λ = 2√μ/φ`, `λa/r = μ` | true | none |
| 3.1 carrier | `p = 3` (`φ = 1`); `p = −1` | `α = 1/2`, `C = −√2`, `s = 1`, `b = 1`; `α = 3/2`, `C = 2^(3/2)φ^(1/2)/3`, `s^α = 2φ^(1/2)/3 > 0`; `−s^α/cos(πα/2) = C` | agrees with supplier's `K = dt − (s\|t\|)^α/cos(πα/2)`, `d = 0` | N03 |
| 3.2 tilt | sign of `a`; endpoint | `p > 2`: `θ < 0, β = 1`; `p < 0`: `θ > 0, β = −1`; `K(0) − K_Q(a) = −K_Q(a)` | true | none |
| 4.1 identifiability | `μ = φ = 1` | `μκ₃/v² = p`; `v = 1`, `κ₃ = p` | true | none |
| 4.1 classification | `0 < p < 1`; `p ≤ 0`, `p ≥ 1` | excluded at `μ = 1`, `φ > 2/(p(1−p))`; constructed in §§2.1, 2.2, 3.2 | true | R01 (not in Lean) |
| 4.2 scaling, averaging, roots | `c > 0`; weights `1/φᵢ`; `n` | `κ(c^(1−p)x) = c^(2−p)κ(x)`; `Σ wᵢ(κ(θ+t/W) − κ(θ))`; root dispersion `n^(p−1)φ`, at `p = 1` spacing `φ` | true | none |
| 5.1 series | total mass | `e^(−λ) + Σ_(n≥1) e^(−λ)λⁿ/n! = 1`; density mass `1 − e^(−λ)` | true | R04 (Gamma convolution) |
| 5.2 inverse Gaussian | `p = 3` | `(1 − √(1−2φμ²t))/(φμ)` from `κ = −√(−2θ)` and from supplier's `(λ/μ)(1 − √(1−2μ²t/λ))`, `λ = 1/φ`; endpoint `1/(2φμ²)`; variance `φμ³` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | StandardDistributions §7.8 | yes | yes | states more than §0.1 credits it with (R04) |
| 0.2 | StandardDistributions §7.1, §7.5 | yes | yes | affine transport; convolution powers and independent sums |
| 2.1 | StandardDistributions §1.4, §1.6, §1.10, §7.1 | yes | yes | Poisson, Gamma (rate), Gaussian, affine image |
| 2.2 | StandardDistributions §1.6, §7.5 | yes | yes | domain and CGF `r(M_μ(t) − 1)`; random-sum law |
| 3.1 | StandardDistributions §15.1, §15.2, §15.4, §15.6 | yes | yes | `S₀`/`S₁` location, existence, support, half-line domain and CGF |
| 3.2 | StandardDistributions §7.8, §15.4 | yes | yes | tilt density; stable density |
| 4.2 | StandardDistributions §7.1, §7.5 | yes | yes | |
| 5.1 | StandardDistributions §1.6, §7.5 | yes | yes | §1.6 already has the Gamma convolution (R04) |
| 5.2 | StandardDistributions §10.8 | yes | yes | mean `μ`, shape `λ`, closed domain, CGF |

- Downstream use: classification "a reproductive model with `m(I) = (0,∞)`, `V(μ) = μ^p` exists iff `p ≤ 0 ∨ 1 ≤ p`", 4 clauses: model → §0.2; mean interval and variance function → §0.2; existence → §§2.1, 2.2, 3.2, 4.1; exclusion → §1.2. Uniqueness of the law at `(p, μ, φ)`, 2 clauses: local predicate → Conventions; uniqueness → §1.1 with `TauCeti.Measure.ext_of_mgf`. Neither is in Lean (R01).
- Source locators checked against the text: 0 in the README (R03); read in Nolan chapter 1: the `S₀`/`S₁` relation (text line 568–573, printed p. 9) and Lemma 1.10 (line 698).
- Library declarations opened at the pin: 11 (`stableMeasure`, `stableS1Location`, `mgf_id_stableMeasure_of_ne_one`, `cgf_id_stableMeasure_of_ne_one`, `integrableExpSet_id_stableMeasure`, `support_stableMeasure_one_of_lt_one`, `support_stableMeasure_of_one_le`, `Measure.ext_of_mgf`, `cgf_tilted_mul`, `integrableExpSet_tilted_mul`, `compoundPoissonMeasure`); Mathlib `mgf`, `cgf`, `integrableExpSet`, `gammaMeasure`, `HasLaw`, `variance_tilted_mul` located.
- Cross-roadmap citations resolved: 11 sections of StandardDistributions on main, all present.
- Dependency check: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: no `Suggested.lean` to elaborate; a probe of the README's code block and three headline statements elaborates with `sorry` as the only warning.
- Overlap check: read CharacterizationsOfTheNormalLaw, ShotNoiseAndCampbellTheorem, StandardDistributions, and MathematicalStatisticsFoundations Layer 3; tilt calculus — owner StandardDistributions §7.8; first two derivatives of the log partition function — owner MathematicalStatisticsFoundations §3.3 (R04); Tweedie's denoising formula — owner DenoisingDiffusion, excluded by this roadmap's scope. No other roadmap, on main or open, plans exponential dispersion models or power variance functions.
- Filed text: none found.

Source independence: 3 passages compared with 1 source (Nolan, chapter 1), none shared; the README has no locators, so no source has a share; contents not compared: Jørgensen 1987, Jørgensen 1997 and Dunn–Smyth 2005 could not be read.
Research link: The Tweedie exponential dispersion models of Jørgensen (1987) and their compound Poisson density series (Dunn and Smyth, 2005), used as response laws in generalized linear models and aggregate loss models; rests on the README's references and the publishers' records, not on the texts.
Scope: mainstream mathematics — Jørgensen, J. R. Stat. Soc. B 49(2) (1987) 127–145, and Dunn–Smyth, Statistics and Computing 15(4) (2005) 267–280, both confirmed in the Crossref record of the DOI; Nolan, Springer 2020 (author's chapter read); Jørgensen, Chapman & Hall 1997, venue not verified. Field: probability. The author's own repository is cited for comparison only.

## Filed text

Filed text: none found.

## Not verifiable

- Jørgensen 1987: the publisher's page refuses automated reading and no open copy was found; the statements of §§0.2, 1.1, 4.1 and 4.2 were checked by computation only.
- Jørgensen 1997 (book): no legal copy read; the stable construction of §§3.1–3.2 was checked against StandardDistributions §15.6 and by computation.
- Dunn and Smyth 2005: paywalled; the series of §5.1 was checked by computation only.

## Source issues

- none

## For the human reviewers

- Licence: the README cites the pull request author's own repository `bjoernkjoshanssen/actlib` (`Actlib/Tweedie`, eleven Lean files) "for comparison"; its directory page shows no licence. The folder has no Lean file to compare with it yet.
- Not tested: wording and arrangement against Jørgensen 1987, Jørgensen 1997 and Dunn–Smyth 2005, none of which could be read; the README gives no locators into them.
