# Review of StandardDistributions (pull request #7877 at 06f62f9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 79 changed lines since `84f9f72`. The folder is the same at this head as at the head the previous review read (the new commit changes only the consumer's folder), so I recomputed every statement and Check of the two added sections, §3.11 (the Laplace law as a Gaussian variance mixture) and §11.6 (Gaussian scale mixtures with an s-finite mixing measure), reopened the declarations they cite at the pins, and reread the consumer's uses of them at its new head. Accepted, with no finding: both sections are true as stated and owned nowhere else. The five small corrections and the format note of the previous review still apply, none blocking, and one question of fit is left for the human reviewers.

## C01 — The *Needs:* lines of §3.11 and §11.6 omit library results their routes use

An implementer reading the needs lines does not see everything the routes assume.

- **§3.11 (line 1548).** Route (a) uses the characteristic function of the centred Gaussian (Mathlib `ProbabilityTheory.charFun_gaussianReal`) and the transform `E[e^(−sV)] = 1/(1 + s)` of the exponential law (Tau Ceti `TauCeti.Probability.mgf_id_expMeasure`, which §1.5 names). Route (b) uses the law of `⟪x, G⟫` (Mathlib `ProbabilityTheory.charFun_stdGaussian`).
- **§11.6 (line 8159).** (b) maps a product measure by a product map with an s-finite second factor (`MeasureTheory.Measure.map_prod_map`, which at the pin asks only `SFinite` of that factor). (c) needs that `γ_E` has a density (Tau Ceti `TauCeti.Probability.stdGaussian_eq_withDensity_norm`, which §12.1 names). (c) and (d) use Tonelli for an s-finite factor (`MeasureTheory.Measure.prod_apply`, `MeasureTheory.Measure.prod_apply_symm`).

Each of these exists at the pins, so no work is blocked. Adding them, and §1.5 on the §3.11 line, would make both lines complete.

## C02 — §3.11 states a relation between laws, which is Layer 4's subject rather than a new family of Layer 3

Every other section of Layer 3 introduces a family. Layer 4's opening (line 1585) says it relates the scalar families of Layers 1–3 by pushforwards of products and by mixtures, and §4.4 already gives the Laplace law as a difference of exponentials. §3.11 is an identity of exactly that kind, relating the exponential, Gaussian and Laplace laws.

It would sit beside §4.4 if it ended Layer 4 as §4.7, an id that is free; the consumer's citations, in the same pull request, would then follow it. If the author prefers Layer 3, nothing in it is wrong.

## C03 — The scope section's list of targets that the pinned libraries do not state omits §3.11 and §11.6

Line 9860 reads "The targets the pinned libraries do not state, and which this roadmap asks for, are:" and the list that follows names neither section. Neither the mixture form of the Laplace law nor a scale-mixture theory for an s-finite mixing measure is in the pinned Tau Ceti or Mathlib: a search of both for scale and variance mixtures finds only the multivariate t law. A reader who uses the list as the inventory of open work misses both sections.

The fix is a bullet such as "the Gaussian variance-mixture form of the Laplace law (§3.11) and Gaussian scale mixtures with an s-finite mixing measure (§11.6)". A supplier addition may not change that section, so this belongs in the next revision of the folder.

## C04 — The tail formula for the example mixing measure in §11.6 holds only for `x > 0`

Line 8137 says the measure "has the tails `ρ((x, ∞)) = √(2π)/x`". For `x ≤ 0` the ray `(x, ∞)` contains `(0, ∞)`, which carries infinite mass, while the formula is negative or undefined there. Adding "for `x > 0`", as the consumer's §1.1 has it, would fix this.

## C05 — Untouched text: thirteen library names in code font, in §§0.4, 6.1, 7.2, 7.8, 7.12, 9.1, 9.9, 10.3 and 13.2, are declared nowhere at the pins

Convention 10 says that a name in code font is a pinned declaration, but none of these is declared in the pinned Mathlib or Tau Ceti sources:

| Section | Line | Name |
| --- | --- | --- |
| §0.4 | 367 | `TauCeti.Probability.measurable_bernoulliMeasure` |
| §6.1 | 2524 | `TauCeti.isOpen_setOfPred_posDefMatrix` |
| §7.2 | 3283 | `MeasureTheory.Measure.measurable_quantile_probabilityMeasure` |
| §7.8 | 3828 | `TauCeti.measurable_tilted_mul` |
| §7.12 | 4063 | `MeasureTheory.Measure.isProbabilityMeasure_weighted` (the pin has `isProbabilityMeasure_weighted_iff`) |
| §7.12 | 4089 | `MeasureTheory.Measure.isProbabilityMeasure_powerBias` (the pin has `isProbabilityMeasure_powerBias_iff`) |
| §9.1 | 4552 | `TauCeti.Probability.uniformOn_univ_apply_singleton` |
| §9.1 | 4555 | `Finset.integrable_uniformOn_finset` |
| §9.1 | 4624 | `TauCeti.Probability.integrable_uniformOn_Icc_int` |
| §9.1 | 4628 | `TauCeti.Probability.integrableExpSet_intCast_uniformOn_Icc` |
| §9.9 | 5332 | `TauCeti.Probability.negativeMultinomialMeasure_eq_dirac_of_successWeight_eq_one` |
| §10.3 | 5744 | `TauCeti.Probability.hasLaw_generalizedParetoMeasure_of_hasLaw_expMeasure_of_shape_ne_zero` |
| §13.2 | 8784 | `TauCeti.Probability.quantile_bernoulliMeasure` (the pin has the `_of_ge` and `_of_le` forms) |

In a separate pull request, give each its current name or state the fact in words. The open pin-bump revision of this folder may be the natural place.

## N01 — The bookkeeping lists do not record the new sections

- Layer 3's Dependencies (line 1579) say "Within the layer, §3.3 uses §3.2" but not that §3.11 uses §3.1.
- `## Exact supplier contracts` lacks `ProbabilityTheory.stdGaussian_map`, `MeasureTheory.Measure.prod_sum_right` and `MeasureTheory.Measure.addHaar_smul`, all named in §11.6.
- `## Downstream consumers` does not name ArithmeticTensorProductFormulaPartII, which uses §§3.1, 3.11 and 11.6.

A supplier addition may add one line to each of these lists.

## Previous findings

The previous review raised no finding. Its five small corrections and its format note concern text that is unchanged at this head, and are repeated above.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.11(a), tail (Check 1) | `b = 1`; `a = 1, 1/2, 2` | mixture integral `0.18393972`, `0.30326533`, `0.06766764`; `e^(−a)/2` the same to 1e−12 | true | none |
| 3.11(a), characteristic function | `b = 1.5`, `ξ = 0.7` | `E[e^(−b²ξ²V)] = 0.4756243`; `1/(1 + b²ξ²) = 0.4756243`; pinned `charFun_laplaceMeasure` at `μ = 0` gives `1/(1 + b²t²)` | true | none |
| 3.11(b) | `E = ℝ²`, `x = (3, 4)`, `b = −2` | `⟪x, G⟫ ∼ N(0, 25)`; variable `(−10)√(2V)Z`, scale `10 = |b|‖x‖` | true | none |
| 3.11(c) and Check 2 | `b = 0`; `x = 0` | law `δ_0`, mass `1`; `laplaceMeasure 0 0 = 0` by pinned `laplaceMeasure_of_nonpos`, mass `0` | true; boundary rightly excluded | none |
| 11.6, tail of example ρ | `x = 1.7`; `x = −1` | `Leb{r > 0 : √(2π)/r > 1.7} = 1.47449 = √(2π)/1.7`; at `−1`: `∞` against `−2.507` | true for `x > 0` only | C04 |
| 11.6(a) | `E = ℝ`, `ρ = δ_1 + δ_2`; `c = 0`; `ρ = Σₙ δ_1` | `N(0,1) + N(0,4)` both sides; `0 = 0`; `∞·γ` off `0` both sides | true | none |
| 11.6(b) | `ρ = δ_1`, `a = −2`; `a = 0` | image `N(0,4) = M(δ_2)`; `a = 0`: image `δ_0` against `M(δ_0) = 0`, so `a ≠ 0` needed | true | none |
| 11.6(c) | `dim E = 0`; `ρ = Σₙ δ_1`; `ρ = δ_c` | `M = 0` (`E ∖ {0}` empty); `∞·γ(N) = 0` on null `N`; `N(0, c²)` has a density | true | none |
| 11.6(d), Check 1 | `E = ℝ`, `ρ = δ_2`, `f = |·|`, `a = 1`; `f(0)` | `N(0,4)(|x| > 1) = 0.617075 = γ(|g| > 1/2)`; `f(0) = r f(0)` forces `f(0) = 0` | true | none |
| 11.6 Check 2 | unit `x`, `f = ⟪x, ·⟫⁺`, `a = 1`; Lebesgue on `(0, ∞)` | `E[Z⁺] = 0.3989423 = 1/√(2π)`; mass `√(2π)·0.3989423/1 = 1`; Lebesgue: `∞·γ(f > 0) = ∞` | true | none |
| 11.6 Check 3 | `a = −1`, `ρ = δ_1` | image of `N(0,1)` under `x ↦ −x` is `N(0,1) = M(δ_1)`; `r ↦ ar` gives `δ_(−1)`, excluded | true | none |
| Consumer use of 3.11(b) | consumer §1.5: `b = t/n`, `x ≠ 0`, `a > 0` | scale `(t/n)‖x‖ > 0`; mass above `a`: `e^(−an/(t‖x‖))/2 = qⁿ/2` | hypotheses of (b) met | none |
| Placement of 3.11 | Layer 3 against Layer 4 opening | 3.11 is a mixture identity among three laws; Layer 4 states such identities | fits Layer 4 better | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.11 | StandardDistributions §3.1 (this roadmap) | yes | yes: the Laplace law, its characteristic function at `b > 0`, the zero law at `b ≤ 0` | neither added section cites another roadmap |
| §11.6 | none | — | — | Mathlib only |

Downstream use: ArithmeticTensorProductFormulaPartII §1.5, the half-space mass of ν_t, 5 clauses: V exponential of mean one → its §1.1; G with law γ_E independent of V → Mathlib `ProbabilityTheory.stdGaussian`; the Laplace law of `⟪x, (t/n)√(2V)G⟫` → §3.11(b); its mass above `a` → §3.1; the sum over `n` → §11.6(a).

Downstream use: ArithmeticTensorProductFormulaPartII §§1.3, 1.4 and 9.1, dilations, tails and absolute continuity of ν_t and Λ, 4 clauses: additivity in ρ → §11.6(a); image under dilation → §11.6(b); `Λ({ρ > a})` for homogeneous `ρ ≥ 0` → §11.6(d); absolute continuity → §11.6(c).

- **Sources.** The added sections cite no source and the README flags no locator as unverified; none of the fifteen sampled targets lies in changed or affected text, so the sample was not re-read.
- **Library declarations opened at the pins (13):** Mathlib `stdGaussian`, `charFun_stdGaussian`, `stdGaussian_map` (Probability/Distributions/Gaussian/Multivariate.lean; the last takes a linear isometry equivalence), `expMeasure` (Probability/Distributions/Exponential.lean), `charFun_gaussianReal` (Probability/Distributions/Gaussian/Real.lean), `prod_sum_right`, `prod_apply_symm`, `map_prod_map` (MeasureTheory/Measure/Prod.lean; s-finite second factor), `addHaar_smul` (MeasureTheory/Measure/Lebesgue/EqHaar.lean); Tau Ceti `laplaceMeasure`, `laplaceMeasure_of_nonpos`, `charFun_laplaceMeasure` (Probability/Distributions/Laplace/Basic.lean), `mgf_id_expMeasure` (Probability/Distributions/Exponential/Basic.lean).
- **Cross-roadmap citations.** The added sections cite none. The consumer's 13 citations of §§3.1, 3.11 and 11.6 at this head stay inside the stated hypotheses.
- **Duplication.** Neither library at the pins has the Laplace mixture form or scale mixtures with an s-finite mixing measure; no other roadmap owns either (overlap line below).
- **Automatic checks.** All passed. The dependency check prints `depcheck: 105 roadmaps, 472 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the section check prints `sections: 0 finding(s) against 84f9f722394b`; the check of citation signs prints `signs: 0 problem(s)`. Outside this folder the pull request changes only the consumer's own folder.
- **Elaboration.** `Suggested.lean` is unchanged by the diff; it elaborates with 13 "declaration uses `sorry`" warnings and nothing else, and has no `set_option`.
- **Ids and record.** §3.11 and §11.6 are the next free ids at the ends of Layers 3 and 11, before their Examples; 79 insertions and 0 deletions, so no layer or item of the README on main changes and no fingerprint changes.
- Filed text: none found.

Overlap check: read IdentifiabilityOfFiniteMixtures §5.2 (open), KernelsAndSpectralMethods §8.2 and ConjugatePriorsAndPosteriorUpdates (main), and PressureLawsAndTaggedPackets §1.2 (open); searched every roadmap on main and at the open heads for scale and variance mixtures; nothing shared. IdentifiabilityOfFiniteMixtures §5.2 states identifiability of normal variance mixtures with a finite mixing measure; KernelsAndSpectralMethods §8.2 treats kernels; PressureLawsAndTaggedPackets §1.2 owns the single measure Λ_E, of which §11.6 is the general construction.

Source independence: changed passages only; 0 passages compared with 0 sources, since the two added sections cite no source and their statements, routes and Checks are the roadmap's own computations; largest share of the locators Johnson–Kotz–Balakrishnan, which could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: §3.11 is the normal variance-mixture form of the Laplace law (Andrews and Mallows 1974). §11.6 covers Gaussian scale mixtures with infinite mixing measure, as arise for Lévy measures of subordinated Brownian motion (Sato 1999, Thm 30.1). ArithmeticTensorProductFormulaPartII builds its measures ν_t and Λ on them. Rests on the consumer README and a bibliographic search.

Scope: mainstream mathematics — added §3.11 is in Andrews and Mallows, J. R. Stat. Soc. B 36 (1974) 99–102 (venue from search metadata); §11.6's object is the Lévy measure of subordinated Brownian motion, Sato 1999, Cambridge UP, Thm 30.1 (not opened); the folder on main was accepted as standard probability.

## Filed text

Filed text: none found.

## Not verifiable

- Sato 1999, Theorem 30.1: not opened (a paywalled book). It supports only the Scope and Research link lines.
- Andrews and Mallows 1974: the venue comes from bibliographic metadata; the text was not opened. It supports only the Scope line.
- Whether the open pin-bump revision of this folder already renames the names listed in C05: its head was not read.

## Source issues

- none

## For the human reviewers

- Fit: in §11.6 (README line 8136) the mixing measure may have infinite mass, so `M_E(ρ)` need not be a probability law, while the roadmap's Summary describes probability laws. The consumer needs the infinite case for its Λ (its §1.1).
- Not tested: Johnson–Kotz–Balakrishnan, the source with the most locators, could not be read. The added sections cite no source, so no wording could be compared.
