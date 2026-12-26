# Review of StandardDistributions (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `6ec999d`. Possibly out of scope: the added §1.13 cites no source, and no refereed text I found states the hinge moments as such; their clauses are textbook inequalities. I recomputed every clause of §1.13, its Gaussian specialisation and its three Checks, opened the seven library names it cites at the pins, and checked the consumer's uses of it. The verdict is accepted with no finding: §1.13 is true as stated and nothing else states it. There are two small corrections (one on untouched text) and two format notes, none blocking, and whether §1.13 belongs in this roadmap is left to the human reviewers.

## C01 — The scope section's list of targets that the pinned libraries do not state leaves out §1.13

At line 9828, "The targets the pinned libraries do not state, and which this roadmap asks for, are:" opens a list that does not name §1.13. Neither the pinned Mathlib nor the pinned Tau Ceti has hinge moments, higher-degree stop-loss transforms or one-sided `L^p` moments: a search of both for these objects finds only the Gaussian absolute moments that §1.10 already names. So a reader who treats that list as the inventory of open work will miss §1.13.

A bullet such as "the hinge moments of a real random variable and their Gaussian values (§1.13)" would fix this. A supplier addition may not change that section, so this belongs in the next revision of the folder.

## C02 — Untouched text: thirteen library names in code font, in §§0.4, 6.1, 7.2, 7.8, 7.12, 9.1, 9.9, 10.3 and 13.2, are declared nowhere at the pins

Convention 10 says that a name in code font is a pinned declaration. None of the following is declared in the pinned Mathlib or Tau Ceti sources (I searched each one as a `theorem`, `lemma`, `def`, `abbrev` or `instance`):

| Section | Line | Name |
| --- | --- | --- |
| §0.4 | 367 | `TauCeti.Probability.measurable_bernoulliMeasure` |
| §6.1 | 2536 | `TauCeti.isOpen_setOfPred_posDefMatrix` |
| §7.2 | 3295 | `MeasureTheory.Measure.measurable_quantile_probabilityMeasure` |
| §7.8 | 3840 | `TauCeti.measurable_tilted_mul` |
| §7.12 | 4075 | `MeasureTheory.Measure.isProbabilityMeasure_weighted` |
| §7.12 | 4101 | `MeasureTheory.Measure.isProbabilityMeasure_powerBias` |
| §9.1 | 4564 | `TauCeti.Probability.uniformOn_univ_apply_singleton` |
| §9.1 | 4567 | `Finset.integrable_uniformOn_finset` |
| §9.1 | 4636 | `TauCeti.Probability.integrable_uniformOn_Icc_int` |
| §9.1 | 4640 | `TauCeti.Probability.integrableExpSet_intCast_uniformOn_Icc` |
| §9.9 | 5344 | `TauCeti.Probability.negativeMultinomialMeasure_eq_dirac_of_successWeight_eq_one` |
| §10.3 | 5756 | `TauCeti.Probability.hasLaw_generalizedParetoMeasure_of_hasLaw_expMeasure_of_shape_ne_zero` |
| §13.2 | 8752 | `TauCeti.Probability.quantile_bernoulliMeasure` |

In a separate pull request, either give each name as the pin has it or state the fact in words.

## N01 — The bookkeeping lists do not record §1.13

- Layer 1's Dependencies (line 925) lists which sections use which within the layer, but does not say that §1.13 uses §1.10.
- `## Exact supplier contracts` does not list the names §1.13 cites: `MeasureTheory.eLpNorm`, `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `Real.add_one_le_exp`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.mgf_gaussianReal`, and Tau Ceti's `TauCeti.Probability.integral_abs_gaussianReal`. The last one also appears in §1.13's *Needs:* line only through §1.10.
- `## Downstream consumers` does not name ExtractionOfGaussianFlags, which uses §§1.10 and 1.13.

A supplier addition may add one line to each of these lists.

## N02 — In §1.13 the letter `t` is used for two different things

At line 869 `t` is the stop-loss threshold (`a = −t`). At line 873 it is the scaling factor (`h_p(tσ, ta) = t·h_p(σ, a)`). Using another letter for one of them, for example `λ ≥ 0` for the scaling factor, would remove the clash.

## Previous findings

The previous review of this folder read a different pull request's change, §§3.11 and 11.6, and raised no finding. Its remarks on those two sections do not apply here, because this head does not contain them. Its remark on the thirteen undeclared names in untouched text still holds and is repeated as C02.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.13 definition, finiteness | Rademacher `X`, `p = 2`, `(σ, a) = (1, 0)`; dominating `|σ||X| + |a|` | `E max(X, 0)² = 1/2`, `h_2 = 0.70711`; dominating variable `≡ 1`, finite | true | none |
| `h_p ≥ 0`, `h_p(0, a) = max(a, 0)` | standard Gaussian, `p = 2`, `a = 2`; `a = −1` | `2.0 = 2`; `0.0 = 0` (probability measure, constant variable) | true | none |
| positive homogeneity | Gaussian `p = 2`, 60 random `(σ, a)`, `t ∈ [0, 3]`; `t = 0` | `max |h(tσ, ta) − t·h(σ, a)| = 0.000000`; `h(0, 0) = 0 = 0·h` | true | none |
| subadditivity | Gaussian, `p = 1, 2, 3.5`, 60 random pairs in `[−3, 3]⁴` | largest `h(σ+τ, a+b) − h(σ, a) − h(τ, b)` is `0.000000` (equality on collinear pairs), never positive | true | none |
| nondecreasing in `a` | Gaussian `p = 2`, 60 random `(σ, a, b)` | largest `h(σ, a) − h(σ, a + |b|)` is `−0.0008` | true | none |
| `h_p ≤ |σ|‖X‖_p + |a|` | Gaussian `p = 2`, 60 samples; `(0, 1.3)` | largest excess `−0.0814`; `1.3 = 1.3`, so the bound is attained | true, sharp | none |
| Lipschitz bound | Gaussian `p = 1` (`‖X‖_1 = 0.79788`) and `p = 2`, 60 pairs | largest excess over `|σ−τ| + |a−b|`: `−0.0344` (`h_1`), `−0.0526` (`h_2`) | true | none |
| `h_1 ≤ h_p` | Gaussian `(1, 0)`; Rademacher `(1, 0)`; constant `X` | `0.39894 ≤ 0.70711`; `0.5 ≤ 0.70711`; equality for a constant | true | none |
| exponential bound, general `p` | Gaussian `(p, σ, a) = (3, 0.7, −0.5)`, `(1.5, −2, 1)`, `(1, 1, 0)` | `0.395526 ≤ 1.264909`; `1.758486 ≤ 54.598`; `0.398942 ≤ 1.648721` (`E e^(pσX) = e^(p²σ²/2)`) | true | none |
| Gaussian `‖X‖_1`, `‖X‖_2`, `E e^(2σX)` | quadrature; pinned `mgf_gaussianReal` at `t = 2σ`, `μ = 0`, `v = 1` | `0.7978846 = √(2/π)`; `‖X‖_2 = 1` from `variance_id_gaussianReal`; `exp(0 + 4σ²/2) = e^(2σ²)` | true | none |
| Gaussian: `h_1 ≤ h_2 ≤ |σ| + |a|`, 1-Lipschitz, `h_2 ≤ e^(a+σ²)` | 60 samples; `(σ, a) = (1, −3)` | excesses as above, all negative; `h_2(1, −3) = 0.014263 ≤ e^(−2) = 0.135335`; largest `h_2 − e^(a+σ²)` is `−0.1663` | true | none |
| Check 1 | standard Gaussian at `(1, 0)` | `E X⁺ = 0.3989423 = 1/√(2π)`, half of `0.7978846`; `h_2 = 0.7071068 = 1/√2`; `≤ 1 ≤ e = 2.71828` | true | none |
| Check 2 | Rademacher at `(1, 0)` | `h_1 = 0.5`, `h_2 = 0.7071068`, strict | true | none |
| Check 3 | `p = 2`, `σ = 0`, `a = 2` | without the root `4.0`; `h_2(0, 2) = 2.0`; the unrooted variant fails `h_p(0, a) = max(a, 0)` | true, tells the two apart | none |
| §1.10 at `n = 1` (cited by §1.13) | `m = 0`, `v = 1` | `(2v)^(1/2)·Γ(1)/√π = 0.797885`; pinned `integral_abs_gaussianReal` gives `√(2v/π)`, the same | true | none |
| Consumer: ExtractionOfGaussianFlags 1.2(d) | its `gaussOwe` (Bochner integral) and `gaussTail` (`Real.sqrt` of the integral) | integrand `≥ 0` and integrable, so `gaussOwe = h_1` and `gaussTail = h_2` for `X ∼ γ` | §1.13 at `p = 1, 2` gives each clause it cites | none |
| Scope list, line 9828 (C01) | the list against §1.13; pinned Mathlib and Tau Ceti `Probability` searched for hinge and stop-loss objects | the list names §§1.10, 1.12 and others but not 1.13; no declaration found in either library | list out of date | C01 |
| The 13 names (C02) | each name searched as a declaration in both pinned libraries | 0 hits for each of the 13 | undeclared | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.13 | StandardDistributions §1.10 (this roadmap) | yes | yes: `E|X − m|ⁿ = (2v)^(n/2) Γ((n+1)/2)/√π`, which gives `√(2/π)` at `n = 1`, `m = 0`, `v = 1` | §1.13 cites no other roadmap |

Downstream use: ExtractionOfGaussianFlags 1.2(d), the real Gaussian hinge bounds (its `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous`, `gaussTail_le_exp`), 6 clauses: `owe`, `tail` for `X ∼ γ` → §1.13 definition at `p = 1, 2` with Mathlib `ProbabilityTheory.gaussianReal`; `0 ≤ owe ≤ tail` → §1.13 (nonnegativity and `h_1 ≤ h_p`); `tail ≤ |σ| + |a|` → §1.13 Gaussian paragraph; 1-Lipschitz for both → §1.13 Gaussian paragraph; homogeneity for `t ≥ 0` → §1.13 second bullet; `tail ≤ e^(a+σ²)` → §1.13 Gaussian paragraph. The values at `a = 0` are derived in the consumer itself from Mathlib and Tau Ceti, with homogeneity from §1.13.

- **Sources.** §1.13 cites no source, and the README marks no locator as unverified. None of the fifteen sampled targets is in changed or affected text. §1.10, which §1.13 cites, was recomputed at `n = 1` but not reread against its book source.
- **Library declarations opened at the pins (7):** Mathlib `MeasureTheory.eLpNorm_add_le` (MeasureTheory/Function/LpSeminorm/TriangleInequality.lean; needs `1 ≤ p` only), `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le` (…/LpSeminorm/CompareExp.lean; probability measure), `MeasureTheory.eLpNorm`, `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `ProbabilityTheory.mgf_gaussianReal` (takes a `HasLaw` hypothesis) and `ProbabilityTheory.variance_id_gaussianReal` (both in Probability/Distributions/Gaussian/Real.lean); Tau Ceti `TauCeti.Probability.integral_abs_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean, `√(2v/π)`). In addition, the 13 names of C02 were searched.
- **Cross-roadmap citations.** §1.13 cites no other roadmap. All of the consumer's citations of §1.13, in its 1.2 and in four docstrings of its Lean file, stay within §1.13's hypotheses. StochasticOrders §4.6 uses "stop-loss transform of degree n" for `∫ max(x − t, 0)ⁿ dμ`, the same convention as §1.13.
- **Duplication.** Neither pinned library has hinge moments or higher-degree stop-loss transforms. No roadmap on main or at an open head states them, apart from this pull request.
- **Automatic checks.** All passed. The dependency check prints `depcheck: 162 roadmaps, 854 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check prints `sections: 0 finding(s) against 6ec999dcf20b`. The diff outside this folder touches only the pull request's own folders, ExtractionOfGaussianFlags and StochasticOrders.
- **Elaboration.** The diff does not change `Suggested.lean`. `lake env lean` gives 13 "declaration uses `sorry`" warnings and nothing else, and the file has no `set_option`. §1.13 is not a headline, so it needs no Lean statement.
- **Ids and record.** §1.13 is the next free id at the end of Layer 1, placed before its Examples. The change is 47 insertions and 0 deletions, so no layer or item of the README on main changes and no fingerprint changes. `metadata.toml` (`core = true`) is unchanged.
- Filed text: none found.

Overlap check: read the openings of IdentifiabilityOfFiniteMixtures and CharacterizationsOfTheNormalLaw, and searched the READMEs of GaussianLinearModels, MathematicalStatisticsAsymptotic and StochasticOrders (open) and CircularDataInference, ConjugatePriorsAndPosteriorUpdates and QuadraticFormsAndMultivariateTests (main). Also searched every roadmap on main and at the open heads for hinge, partial and one-sided moments and higher-degree stop-loss transforms. Nothing is shared. StochasticOrders §4.6 (added in this pull request) uses degree-n stop-loss transforms without stating §1.13's properties, and StochasticOrders §4.1 owns the degree-one stop-loss characterisation of the increasing convex order.

Source independence: changed passages only; 0 passages compared with 0 sources, since §1.13 cites no source and its statement, route and Checks are the roadmap's own derivations. The source with the largest share of the locators is Johnson–Kotz–Balakrishnan, which could not be read. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: At σ = 1 the p-th power of §1.13 is the degree-p stop-loss transform, an upper partial moment, which underlies higher-degree stop-loss and s-convex orders (Denuit, Lefèvre and Shaked 1998). Its Gaussian case at p = 1, 2 feeds ExtractionOfGaussianFlags 1.2. This rests on the consumer README and a bibliographic search.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics, for the added §1.13 alone: it cites no source, and no refereed text I found states h_p(σ, a) or these properties as such. They are Minkowski's and Lyapunov's inequalities and y + 1 ≤ e^y applied to (σX + a)⁺, and at σ = 1 the p-th power is the degree-p stop-loss transform (Denuit–Lefèvre–Shaked, Math. Inequal. Appl. 1 (1998)). The consumer says §1.13 is not the OpenAI collection's, so decision 1 does not reach it. The rest of the folder is accepted standard probability.

## Filed text

Filed text: none found.

## Not verifiable

- Johnson–Kotz–Balakrishnan, vol. 1, ch. 13, the locator of §1.10, which §1.13 cites: not in the sources cache (a paywalled book), so the `n = 1` value was recomputed instead.
- Denuit–Lefèvre–Shaked 1998: venue from the publisher's article page; text not opened. It supports only the Scope and Research link lines.

## Source issues

- none

## For the human reviewers

- Scope: §1.13 (README lines 864–909) cites no source. Its clauses apply Minkowski's and Lyapunov's inequalities to `(σX + a)⁺`, written for ExtractionOfGaussianFlags, whose README (line 50) says §1.13 is not the OpenAI collection's.
- Fit: Layer 1's opening (line 436) describes moments of Mathlib's named families and generating functions of ℕ-valued variables, while §1.13 treats an arbitrary real variable.
- Not tested: Johnson–Kotz–Balakrishnan, the source with the most locators, could not be read. §1.13 cites no source, so no wording could be compared.
