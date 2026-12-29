# Review of TweedieDistributions (pull request #9954 at fa68c02)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding. The four findings of the previous review are repaired (the Lean file is there and elaborates, the Gamma Check has its factor `1/φ`, every section has a source line, the tilt calculus is cited), and every formula recomputed here holds. The one finding: §0.1 still plans, and the scope paragraph claims, the inverse-tilt identity, which is Mathlib's `MeasureTheory.tilted_neg_same`; the previous review wrongly offered it as a target that could stay. There are one small correction and two format notes; one question for the author and two points for the human reviewers.

## R01 (P2) — The inverse-tilt identity of §0.1 is Mathlib's `MeasureTheory.tilted_neg_same`, so it is neither a target nor something this roadmap owns

§0.1 (line 58) says "Prove the inverse identity tilt(tilt(P,a),−a) = P", and "Scope and ownership" (line 330) lists "the inverse-tilt identity" among what the roadmap owns. An implementer would prove again a lemma of the pinned library.

In `Mathlib/MeasureTheory/Measure/Tilted.lean` at the pin, `MeasureTheory.tilted_neg_same` states, for a probability measure `μ` and `f` with `exp ∘ f` integrable, `(μ.tilted f).tilted (-f) = μ`; with `f = fun x ↦ a * x` that is the identity of §0.1 under exactly its hypothesis (`a` in the finite domain of `M_P`). The previous review listed this identity among the targets that could be kept; that was an error of the review, since it had not looked for the declaration.

The smallest change: in §0.1 replace "Prove the inverse identity tilt(tilt(P,a),−a) = P." by a clause that uses `MeasureTheory.tilted_neg_same` for it, name that declaration on the *Needs* line and under "From Mathlib", and remove "the inverse-tilt identity" from the first sentence of "Scope and ownership". The third and fourth cumulant identities stay: nothing at the pins states them.

## C01 — §0.1 credits StandardDistributions §7.8 with the polynomial moments of the tilt, which that section does not state

§0.1 (lines 51–54) uses "StandardDistributions §7.8 for … all polynomial moments of the tilt". §7.8 states the composition of tilts, the mean and variance as derivatives of the cumulant function, and the transform, domain and cumulant function of a tilt; it has no moment statement. The statement used is Mathlib's `ProbabilityTheory.memLp_tilted_mul` (`Mathlib/Probability/Moments/Tilted.lean`), which the README does name under "From Mathlib". Say in §0.1 that the moments come from that declaration, and name it on the *Needs* line.

## N01 — The reference to Nisa et al. has no year and no venue

The entry gives authors, title and a link only; a reader cannot tell what kind of publication carries Table 1. Add the year and where it appeared.

## N02 — Two named-law identifications are statable with the definitions the Lean file already has

If wanted as acceptance tests of Layers 2 and 5: `IsPowerLawAt (TauCeti.Probability.inverseGaussianMeasure μ (1/φ)) 3 μ φ` for `μ, φ > 0`, and the same predicate for the compound Poisson law of §2.2 with its three parameters. Neither needs the five-branch measure. This is an offer, not a request.

## Questions for the author

- Jørgensen (1999) is cited at "p. 91" and "pp. 91–92", and the link ends in `#page=91`. Is 91 the number printed on the page, or the position of the page in the file of the whole volume? I could not open the file to see (its host is not one this review may read from).

## Verified sound

Previous findings at this head: R01 (no `Suggested.lean`) repaired, the file has two definitions, the model structure, its power-variance predicate and four `sorry` theorems, and elaborates; R02 repaired, line 125 reads "−log(1−φμt)/φ for t < 1/(φμ)"; R03 repaired, each of the twelve sections has a *Source* line; R04 repaired except for the inverse identity (R01 above): §0.1 now says "Use StandardDistributions §7.8 for …" and "apply `TauCeti.Measure.ext_of_mgf`", §5.1 cites `TauCeti.Probability.gammaMeasure_conv_gammaMeasure`, the scope paragraph claims the cumulant identities and the model only. C01 no longer applies; N01–N03 taken up.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 inverse tilt | probability `P`, `a` in the domain | Mathlib `tilted_neg_same`: `(μ.tilted f).tilted (-f) = μ`, same hypothesis | already in Mathlib | R01 |
| 0.1 cumulants | Gaussian; series of centred MGF | `log(1 + vt²/2 + μ₃t³/6 + μ₄t⁴/24)`: `t³` coeff `μ₃/6`, `t⁴` coeff `μ₄/24 − v²/8 = (μ₄−3v²)/24`; Gaussian `3v²−3v² = 0` | true | C01 (moments) |
| 0.2 model | tilt by `a`; mean of `n` copies | `K(a+t)−K(a) = (κ(θ+φa+φt)−κ(θ+φa))/φ`; `nK(t/n) = (κ(θ+(φ/n)t)−κ(θ))/(φ/n)` | `P(θ+φa,φ)`, `P(θ,φ/n)` | none |
| 1.1 table and Check | `p = 0, 1, 2, 3` | `dθ/dμ = μ^(−p)`, `dκ/dμ = μ^(1−p)` in each row; `p=2`: `(−log(−θ−φt)+log(−θ))/φ = −log(1−φμt)/φ`; `p=0`: `μt+φt²/2` | true | none |
| 1.2 inequality | square of `Y²−v−(κ₃/v)Y` | `μ₄−v²−κ₃²/v = κ₄+2v²−κ₃²/v`; `κ₃ = pφ²μ^(2p−1)`, `κ₄ = p(2p−1)φ³μ^(3p−2)`; `p=1/2, μ=1, φ=10`: `200−250 = −50` | true | none |
| 2.1 three powers | `p=1`, `φ=2`; `p=2` | `(μ/φ)(e^(φt)−1)` both sides, atoms `{0,2,4,…}`, mass `e^(−μ/2)` at 0; Gamma mean `μ`, variance `(1/φ)(φμ)² = φμ²` | true | none |
| 2.2 compound Gamma | general; `p=3/2` | `κ(θ+φt)/κ(θ) = (1−t/r)^(−a)`, `λ = κ(θ)/φ`, `λa/r = μ`; `a=1`, `r=2/(φ√μ)`, `λ=2√μ/φ` | true | none |
| 3.1 carrier | `p=3, φ=1`; `p=−1`; signs | `α=1/2, C=−√2, s=1, b=1`; `α=3/2`, `C>0`, `cos(3π/4)<0`; `−s^α/cos(πα/2) = C`; S₁ location `b−βs·tan = 0`; S₀ support `[b−s·tan, ∞) = [0,∞)` | agrees with supplier's `dt−(s\|t\|)^α/cos(πα/2)` | none |
| 3.2 tilt | sign of `a`; endpoint | `p>2`: `θ<0, β=1`; `p<0`: `θ>0, β=−1`; `K_Q(a+t)−K_Q(a) = (κ(θ+φt)−κ(θ))/φ`; at `t=−a`: `−K_Q(a)` | true | none |
| 4.1 classification, identifiability | `p=0` on `(0,∞)`; `0<p<1`; `μ=φ=1` | `κ=θ²/2`: `(2θφt+φ²t²)/(2φ) = θt+φt²/2`; excluded at `μ=1`, `φ>2/(p(1−p))`; `μκ₃/v² = p` | true | none |
| 4.2 scaling, weights, roots | `c>0`; `wᵢ=1/φᵢ`; `n` | `c²φμ^p = φ′(cμ)^p ⇒ φ′ = c^(2−p)φ`; `Σwᵢ(κ(θ+t/W)−κ(θ))`; `X/n` with dispersion `nφ` → `n^(p−2)·nφ = n^(p−1)φ` | true | none |
| 5.1 series | against the source's series | `λr^a = φ^(−(1+a))(2−p)^(−1)(p−1)^(−a)`, the source's coefficient with `−α = a`; total mass `e^(−λ)+(1−e^(−λ)) = 1` | true | none |
| 5.2 inverse Gaussian | `p=3` | `κ=−√(−2θ)`: `(1−√(1−2φμ²t))/(φμ)`; supplier's `(λ/μ)(1−√(1−2μ²t/λ))` at `λ=1/φ`; endpoint `1/(2φμ²)` | true | none |
| `unique_powerLawAt` | two laws, same `(p,μ,φ)` | `K″=φ(K′)^p`, `K′(0)=μ>0`: right side locally Lipschitz where `K′>0`, so `K_P=K_Q` near 0; `TauCeti.Measure.ext_of_mgf` | true; no one-tactic proof | none |
| `no_powerLawAt_one` | `p=1/2`, `φ=10` | `2φ²+p(p−1)φ³ ≥ 0 ⇔ φ ≤ 2/(p(1−p)) = 8` | true; no one-tactic proof | none |
| `exists_powerLawAt_iff` | `p=0`; `p=1/2` | Gaussian `N(μ,φ)`: `K′=μ+φt>0` near 0, `K″=φ=φ(K′)⁰`; fails at `μ=1`, `φ=10` | true | none |
| `exists_reproductiveModel_iff` | `p=0`; `0<p<1` | model `κ=θ²/2` on `(0,∞)`, range of `κ′` is `(0,∞)`; for `0<p<1` the law at `κ′(θ)=1` satisfies the pointwise predicate for every `φ` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | StandardDistributions §7.8 | yes | partly | tilt domain, transform, composition, mean and variance yes; polynomial moments no (C01) |
| 0.2 | StandardDistributions §§7.1 and 7.5 | yes | yes | affine transport; convolution powers |
| 2.1 | StandardDistributions §§1.4, 1.6, 1.10 and 7.1 | yes | yes | Poisson, Gamma (rate), Gaussian, affine image |
| 2.2 | StandardDistributions §§1.6 and 7.5 | yes | yes | compound Poisson domain and cumulant function |
| 3.1 | StandardDistributions §§15.1, 15.2, 15.4 and 15.6 | yes | yes | S₀ law, S₁ location, support, one-sided domain and cumulant function |
| 3.2 | StandardDistributions §§7.8 and 15.4 | yes | yes | tilt density; stable density |
| 4.2 | StandardDistributions §§7.1 and 7.5 | yes | yes | |
| 5.1 | StandardDistributions §§1.6 and 7.5 | yes | yes | equal-rate Gamma convolution is in §1.6 |
| 5.2 | StandardDistributions §10.8 | yes | yes | mean `μ`, shape `λ`, variance `μ³/λ`, transform |

- Downstream use: classification "a reproductive model with mean range `(0,∞)` and `V(μ)=μ^p` exists iff `p ≤ 0 ∨ 1 ≤ p`", 4 clauses: model → §0.2 and `ReproductiveModel`; mean range and variance function → `ReproductiveModel.HasPowerVariance`; existence → §§2.1, 2.2, 3.2, 4.1; exclusion → §1.2. In Lean as `exists_reproductiveModel_iff`.
- Downstream use: uniqueness of the law at `(p,μ,φ)`, 2 clauses: local predicate → `IsPowerLawAt`; uniqueness → §1.1 with `TauCeti.Measure.ext_of_mgf`. In Lean as `unique_powerLawAt`.
- Source locators checked against the text: 11 of 17 (Dunn–Smyth preprint §1, §2, §3: nine, at DunnSmyth2005 lines 52–55, 124–135, 140–145, 150–164, 168–191; Nolan §1.3 printed p. 9 at Nolan2020 lines 563–573, Lemma 1.10 at line 698). Six not checked (Jørgensen 1999, Nisa et al.).
- Library declarations opened at the pin: Mathlib `tilted_neg_same`, `tilted_tilted` (`MeasureTheory/Measure/Tilted.lean`), `integral_tilted_mul_self`, `memLp_tilted_mul`, `variance_tilted_mul` (`Probability/Moments/Tilted.lean`), `analyticOn_mgf`; Tau Ceti `Measure.ext_of_mgf`, `mgf_tilted_mul`, `integrableExpSet_tilted_mul`, `cgf_tilted_mul`, `gammaMeasure_conv_gammaMeasure`, `inverseGaussianMeasure`, `compoundPoissonMeasure`, `stableMeasure`, `stableS1Location`, `mgf_id_stableMeasure_of_ne_one`, `integrableExpSet_id_stableMeasure`: 17, all present.
- Cross-roadmap citations resolved: 11 sections of StandardDistributions and MathematicalStatisticsFoundations §3.3, all on main.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (four). One-tactic probe (`simp` with the definitions unfolded, `rfl`, `constructor <;> simp_all`): none of the four theorems closes. Elaborated types of the 8 declarations compared with the README: no binder lost, same generality.
- Overlap check: read CharacterizationsOfTheNormalLaw, ShotNoiseAndCampbellTheorem, StandardDistributions, IdentifiabilityOfFiniteMixtures (by search), MathematicalStatisticsFoundations §3.3 and DenoisingDiffusion; tilt calculus — owner StandardDistributions §7.8 and Mathlib (R01, C01); first two derivatives of the log partition function — owner MathematicalStatisticsFoundations §3.3, cited; Tweedie's denoising formula — owner DenoisingDiffusion, excluded by this roadmap's scope. No other roadmap, on main or open, plans dispersion models or power variance functions.
- Filed text: none found.

Source independence: 9 passages compared with 2 sources (Dunn–Smyth preprint, Nolan chapter 1), none shared; largest share Dunn–Smyth 2005, 9 of 17 locators; contents compared with Dunn–Smyth (ten sections, on series summation and estimation): independent. Jørgensen 1999 and Nisa et al. could not be read.
Research link: The Tweedie exponential dispersion models of Jørgensen (1987), with the compound Poisson and stable representations used by Dunn and Smyth (2005) for response laws of generalized linear models and aggregate loss models; rests on the Dunn–Smyth preprint §§1–3, read.
Scope: mainstream mathematics — Dunn–Smyth, Statistics and Computing 15 (2005) 267–280 (venue read on the authors' preprint), which states the classification and attributes it to Jørgensen, J. R. Stat. Soc. B 49 (1987) 127–145 (Crossref record, previous round); Nolan, Springer 2020. Field: probability. The author's own repository is background only; no statement rests on it.

## Filed text

Filed text: none found.

## Not verifiable

- Jørgensen (1999), pp. 91–92 (cited in §§2.1, 3.1, 3.2, 4.2): the linked host is not one the sources service may read from, and no other legal copy was looked for; the four statements were checked by computation and against StandardDistributions §15.6.
- Nisa et al., Table 1 (cited in §§1.2, 4.1): same, an institutional repository the service does not know; the excluded range was checked against Dunn–Smyth §§1–2 instead.
- Jørgensen 1987 and Jørgensen 1997 are listed in the references but carry no locator in the layers; neither was read.

## Source issues

- none

## For the human reviewers

- Licence: the README links two texts on hosts this review could not classify: Jørgensen (1999) on `www.maphysto.dk` and Nisa et al. on `repository.lppm.unila.ac.id` (README References, lines 373–376). Neither was read.
- Licence: the pull request author's repository `bjoernkjoshanssen/actlib` (cited as background) shows no licence. Its `Actlib/Tweedie/ExponentialDispersion.lean`, `Tweedie.lean` and `TweedieGeneral.lean` share no declaration name with `Suggested.lean`.
