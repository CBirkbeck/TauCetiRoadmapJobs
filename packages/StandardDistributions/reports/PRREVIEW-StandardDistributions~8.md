# Review of StandardDistributions (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `6ec999d`. Possibly out of scope: the added §1.13 cites no source, and no refereed text found states the hinge moments as such; its clauses are textbook inequalities. I recomputed every clause of §1.13, its Gaussian paragraph and its three Checks on a Gaussian and a Rademacher variable, opened the seven library names it cites at the pins, and read the consumer's uses of it. The verdict is accepted with no finding: §1.13 is true as stated, its route is complete from the cited inputs, and nothing else states it. There are two small corrections (one on untouched text) and two format notes, none blocking; whether §1.13 belongs in this roadmap is left to the human reviewers.

## C01 — The scope section's list of targets that the pinned libraries do not state leaves out §1.13

In `## Scope and ownership`, the sentence "The targets the pinned libraries do not state, and which this roadmap asks for, are:" (line 9828) opens a list that names §1.10 and §1.12 but not §1.13. Neither pinned library has hinge moments, one-sided `L^p` moments or stop-loss transforms of higher degree (a search of both for these objects finds only the mean-residual-life stop-loss inequality of `TauCeti/Probability/StochasticOrder/HazardRate.lean` and the Gaussian absolute moments §1.10 already names), so a reader who takes that list as the inventory of open work misses §1.13.

A bullet such as "the hinge moments of a real random variable and their Gaussian values (§1.13)" would make the list complete. A supplier addition does not change that section, so this is for the next revision of the folder.

## C02 — Untouched text: thirteen library names in code font, in §§0.4, 6.1, 7.2, 7.8, 7.12, 9.1, 9.9, 10.3 and 13.2, are declared nowhere at the pins

The README's conventions make a name in code font a pinned declaration, yet none of these occurs in the pinned Mathlib or Tau Ceti sources:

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

In a separate pull request, give each name as the pin has it or state the fact in words. This pull request did not write these lines and is not asked to change them.

## N01 — The roadmap's own lists do not record §1.13

Layer 1's Dependencies (line 925) says which sections of the layer use which, and does not say that §1.13 uses §1.10. `## Exact supplier contracts` does not list the Mathlib names §1.13 cites (`MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `Real.add_one_le_exp`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.mgf_gaussianReal`). `## Downstream consumers` does not name ExtractionOfGaussianFlags, which uses §§1.10 and 1.13. One added line in each list would do.

## N02 — In §1.13 the letter `t` stands for two things

At line 869 `t` is the stop-loss threshold (`a = −t`); at line 873 it is the scaling factor in `h_p(tσ, ta) = t·h_p(σ, a)`. Another letter for one of them, say `λ ≥ 0` for the factor, would remove the clash.

## Previous findings

The previous review of this folder read this same head and raised no finding. Its two small corrections and two format notes are not repaired, the head being unchanged, and are repeated above as C01, C02, N01 and N02; none blocks.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.13 definition and finiteness | Rademacher, `p = 2`, `(1, 0)`; Gaussian `p = 3`, `(0, −1)` | `E max(X,0)² = 1/2`, `h_2 = 0.70711`; `h_3(0, −1) = 0` | well defined | none |
| `h_p ≥ 0`, `h_p(0, a) = max(a, 0)` | Gaussian `p = 2`, `a = 2`; `p = 3`, `a = −1` | `2.0 = 2`; `0.0 = 0` (needs total mass 1, which is assumed) | true | none |
| positive homogeneity | Gaussian and Rademacher, `p ∈ {1, 1.5, 2, 3.5}`, 80 random `(σ, a, t)`, `t ∈ [0, 3]` | largest `|h(tσ, ta) − t·h(σ, a)|` is `1.8e−15` | true | none |
| subadditivity | same 80 samples, pairs in `[−3, 3]⁴` | largest `h(σ+τ, a+b) − h(σ, a) − h(τ, b)` is `0.0` (equality cases), never positive | true | none |
| nondecreasing in `a` | same samples | largest `h(σ, a) − h(σ, a + |b|)` is `0.0` | true | none |
| `h_p ≤ |σ|‖X‖_p + |a|` | same samples, `‖X‖_p` by quadrature | largest excess `−0.0983`; equality at `σ = 0`, `a ≥ 0` | true, attained | none |
| Lipschitz bound | same samples | largest excess over `|σ−τ|‖X‖_p + |a−b|` is `−0.0981` | true | none |
| `h_1 ≤ h_p` | same samples; Gaussian `(1, 0)`; Rademacher `(1, 0)` | largest `h_1 − h_p` is `0.0`; `0.39894 ≤ 0.70711`; `0.5 ≤ 0.70711` | true | none |
| exponential bound, general `p` | Gaussian (`E e^(pσX) = e^(p²σ²/2)`) and Rademacher (`cosh(pσ)`), `σ ∈ [−1, 1]` | largest `h_p − e^a (E e^(pσX))^(1/p)` is `−0.0678`; pointwise `max(y,0)^p ≤ e^(py)` | true | none |
| Gaussian `‖X‖_1`, `‖X‖_2`, `E e^(2σX)` | quadrature; `σ = 0.7` | `0.797885 = √(2/π)`; `1.0`; `2.664456 = e^(0.98)` | true | none |
| Gaussian paragraph: `h_1 ≤ h_2 ≤ |σ| + |a|`, 1-Lipschitz, `h_2 ≤ e^(a+σ²)` | Gaussian samples | follows from the general clauses with `‖X‖_1 ≤ 1 = ‖X‖_2`; largest `h_2 − e^(a+σ²)` is `−0.0876` | true | none |
| Check 1 | standard Gaussian at `(1, 0)` | `0.3989423 = 1/√(2π)`; `0.7071068 = 1/√2`; `≤ 1`; `≤ e = 2.71828` | true | none |
| Check 2 | Rademacher at `(1, 0)` | `h_1 = 0.5`, `h_2 = 0.7071068` | true | none |
| Check 3 | `p = 2`, `σ = 0`, `a = 2` | unrooted `4.0`; `h_2(0, 2) = 2.0` | true, separates the two | none |
| §1.10 at `n = 1` (cited by §1.13) | `m = 0`, `v = 1` | `(2v)^(1/2) Γ(1)/√π = 0.797885`; pinned `integral_abs_gaussianReal` states `√(2v/π)` | agrees | none |
| Scope list (C01) | list at line 9828 against §1.13 | names §§1.10, 1.12; not 1.13; no library declaration of the object | out of date | C01 |
| The 13 names (C02) | each searched in both pinned libraries | 0 occurrences each | undeclared | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.13 | StandardDistributions §1.10 (this roadmap) | yes | yes: `E|X − m|ⁿ = (2v)^(n/2) Γ((n+1)/2)/√π`, giving `√(2/π)` at `n = 1`, `m = 0`, `v = 1` | §1.13 cites no other roadmap |

Downstream use: ExtractionOfGaussianFlags 1.2(d), real form (its `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous`, `gaussTail_le_exp`), 6 clauses: owe and tail for `X ∼ γ` → §1.13 definition at `p = 1, 2` with Mathlib `ProbabilityTheory.gaussianReal`; `0 ≤ owe ≤ tail` → §1.13 first and sixth bullets; `tail ≤ |σ| + |a|` → Gaussian paragraph; both 1-Lipschitz → Gaussian paragraph; homogeneity for `t ≥ 0` → second bullet; `tail ≤ e^(a+σ²)` → Gaussian paragraph. The values at `a = 0` and the scaled bound are derived in the consumer from Mathlib, Tau Ceti and these clauses.

- **Sources.** §1.13 cites no source; its statement follows from the pointwise inequalities and the library lemmas its route names, each step visible in the route. No locator is flagged unverified, and none of the fifteen sampled targets lies in changed or affected text. §1.10 was recomputed at `n = 1`, not reread against its book.
- **Library declarations opened at the pins (7):** Mathlib `MeasureTheory.eLpNorm` (MeasureTheory/Function/LpSeminorm/Defs.lean), `MeasureTheory.eLpNorm_add_le` (…/LpSeminorm/TriangleInequality.lean; hypothesis `1 ≤ p` only), `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le` (…/LpSeminorm/CompareExp.lean; probability measure), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `ProbabilityTheory.mgf_gaussianReal` and `ProbabilityTheory.variance_id_gaussianReal` (Probability/Distributions/Gaussian/Real.lean; `exp(μt + vt²/2)` and `Var = v`); Tau Ceti `TauCeti.Probability.integral_abs_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean).
- **Cross-roadmap citations.** §1.13 cites none. The consumer's eight citations of §1.13 (its Summary, 1.2, Dependencies, scope and supplier contracts, and four docstrings) stay within §1.13's hypotheses. StochasticOrders §4.6 uses "stop-loss transform of degree n" in the sense §1.13 gives it.
- **Duplication.** A search of every roadmap on main and at the open heads for hinge, partial and one-sided moments and higher-degree stop-loss transforms finds only this pull request's three folders; neither pinned library has the object.
- **Automatic checks.** All passed. Dependency check: `depcheck: 168 roadmaps, 948 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 6ec999dcf20b`. The diff outside this folder touches only ExtractionOfGaussianFlags and StochasticOrders, the pull request's own.
- **Elaboration.** `Suggested.lean` is unchanged; `lake env lean` on it gives 13 "declaration uses `sorry`" warnings and nothing else; no `set_option`. §1.13 is not a headline and needs no Lean statement.
- **Ids and record.** §1.13 is the next free id of Layer 1, after §1.12 and before the layer's Examples; the README on main mentions no `1.13` of its own (only a proposition number of Nolan's). 47 insertions, 0 deletions: no layer or item of the record changes, no fingerprint changes; `metadata.toml` keeps `core = true`.
- Filed text: none found.

Overlap check: read the scope of IdentifiabilityOfFiniteMixtures, GaussianLinearModels, MathematicalStatisticsAsymptotic, CharacterizationsOfTheNormalLaw and StochasticOrders (open) and CircularDataInference, ConjugatePriorsAndPosteriorUpdates and QuadraticFormsAndMultivariateTests (main) for the objects of §1.13; nothing shared. StochasticOrders §4.1 owns the degree-one stop-loss characterisation of the increasing convex order and its §4.6 the determination of a law by transforms of one degree; neither states §1.13's properties.

Source independence: changed passages only; 0 passages compared with 0 sources, since §1.13 cites no source and its statement, route and Checks are the roadmap's own derivations. Largest share of the locators: Johnson–Kotz–Balakrishnan, whose text could not be read. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: At σ = 1 the p-th power of §1.13 is the degree-p stop-loss transform (an upper partial moment), the object behind higher-degree stop-loss and s-convex orders (Denuit, Lefèvre and Shaked 1998). Its Gaussian case at p = 1, 2 feeds ExtractionOfGaussianFlags 1.2. Rests on the consumer README and a bibliographic search.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics, for the added §1.13 alone: it cites no source, and no refereed text I found states h_p(σ, a) or these properties as such. They are Minkowski's and Lyapunov's inequalities and y + 1 ≤ e^y applied to (σX + a)⁺, and at σ = 1 the p-th power is the degree-p stop-loss transform (Denuit–Lefèvre–Shaked, Math. Inequal. Appl. 1 (1998)). The consumer says §1.13 is not the OpenAI collection's, so decision 1 does not reach it. The rest of the folder is accepted standard probability.

## Filed text

Filed text: none found.

## Not verifiable

- Johnson–Kotz–Balakrishnan, vol. 1, ch. 13, the locator of §1.10 that §1.13 relies on: a paywalled book not among the texts held; the `n = 1` value was recomputed and compared with the pinned declaration instead.
- Denuit–Lefèvre–Shaked 1998: text not opened; it supports only the Scope and Research link lines, which are carried from the previous review of this head.

## Source issues

- none

## For the human reviewers

- Scope: §1.13 (README lines 864–909) cites no source; its clauses apply Minkowski's and Lyapunov's inequalities to `(σX + a)⁺`, and were written for ExtractionOfGaussianFlags, whose README (line 50) says §1.13 is not the OpenAI collection's.
- Fit: Layer 1's opening (line 436) describes moments of Mathlib's named families and generating functions of ℕ-valued variables; §1.13 treats an arbitrary real variable in `L^p`.
- Not tested: Johnson–Kotz–Balakrishnan, the source with the most locators, could not be read; §1.13 cites no source, so no wording could be compared.
