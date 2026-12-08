# Review of IdentifiabilityOfFiniteMixtures (pull request #4769 at e6352d1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Each of the nine statements was recomputed by hand, including its degenerate cases (empty and non-injective families, `k = 0`, `n = 0`, variance `0`, zero measures, empty parameter sets), and every route closes with declarations that exist at the pins; `Suggested.lean` elaborates with `sorry` as the only warning and no statement closes with one tactic. There are two small corrections and two format notes, none blocking. Left for a human: the survey that carries seven of the eight source locators could not be read through the project's source service, so those locators, the wording and the arrangement were not compared with it; and the README itself names outside Lean libraries that already prove parts of 1.1, 3.2 and 5.1.

## C01 — 5.1 and 5.2 carry no source locator, although both are classical published results

A reader of 5.1 and 5.2 sees only "Proved here" and cannot tell that these are known theorems or where the literature states them. For 5.1 a source already in the References suffices: Ye and Bickel, Appendix A, record that arbitrary mixtures of Poisson laws are identifiable (as a case of infinitely divisible power-series families, attributed there to Lüxmann-Ellinghaus, 1987; `YeBickel2021` lines 1524–1528). For 5.2 none of the texts I could read states the result: Holzmann, Munk and Gneiting, §4, writes the characteristic generator of a normal scale mixture as a Laplace transform of the mixing measure (their equation (9)) but does not state that the mixture determines it.

The smallest change: after "Proved here" in 5.1 add the Ye–Bickel locator, and in 5.2 name a published statement of the result with its locator (the routes stay as they are).

## C02 — The README does not say which later statements these theorems are for

The overview and the scope section say what is owned and what is left out, but name no consumer: no later roadmap, library area or published result that takes one of 1.1–6.1 as a hypothesis or uses the definitions of Layer 1. An implementer choosing between equivalent shapes (for instance whether `FiniteMixtureIdentifiable` should also be stated against Tau Ceti's simplex-indexed finite mixture, which Conventions relates to `finiteMixture` only in a sentence) has nothing to decide by. I took the statements the roadmap is for from the overview (1.1, 4.1, 5.1) and each is fully provided for; the remark is only that the README should say so itself.

One or two sentences in the overview would do: which results consume identifiability (consistency of mixture estimators, the hidden Markov roadmap's linear-independence hypothesis, or none planned), and whether the comparison with the simplex-indexed mixture is meant to be a target.

## N01 — Three library names are written without the namespace they have at the pin

`StdSimplex ℝ≥0 Θ` in Conventions is `Convexity.StdSimplex` (the name does not resolve without it); "Tau Ceti `Measure.charFun_bind`" in the Needs line of 5.2 and in the Dependencies of Layer 5 is `MeasureTheory.Measure.charFun_bind`, as the supplier contract already writes it; `LinearOrder.lift'` is an `abbrev` taking the injectivity proof, which the contract could say.

## N02 — The module docstring's list of headlines omits three statements the file makes

The docstring of `Suggested.lean` lists 1.1, 2.2, 4.1, 5.1, 5.2 and 6.1 as the headlines, while the file also states 2.1, 3.1 and 3.2. Statement 2.1 mentions none of the roadmap's objects (it is about real functions on an arbitrary type); a clause saying that 2.1 is the analytic step of 2.2 and that 3.1 and 3.2 are its two applications would tell a reader why they are there.

## Questions for the author

- Do Theorems 2.11, 2.16, 2.19, 2.20 and Lemmas 2.12, 2.13 of the survey carry the hypotheses the routes attribute to them ("distribution functions with an injective linear transform", "positive variance", "products of members of one family")? I could not open the survey: the source service does not recognise the journal's host.
- The three primary papers (Teicher 1963, Teicher 1967, Yakowitz–Spragins 1968) are cited without locators. They are open on Project Euclid for a human reader; would you add their theorem numbers once read? I could not open them either (the landing pages served no PDF to the service), so this is a question, not a request.
- Teicher's binomial result is, as far as I recall, stated for `0 < p < 1`; the README's proof covers `p ∈ [0, 1]` and I checked it, but the attribution sentence in 4.1 could say that the closed interval is the roadmap's own extension if that is so. Not verified against the 1963 text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Definitions (Layer 1) | `Θ` empty; `w = 0`; `k = 0`; `F θ = F θ'` | no `w` with sum 1 on empty `Θ`: both notions hold vacuously; `IdentifiableUpTo F 0` vacuous; equal components: `δ_θ`, `δ_θ'` same mixture, fails for `k ≥ 1` | agrees with Conventions | none |
| 1.1 Yakowitz–Spragins | empty `Θ`; `F 0 = F 1`; `F 0 = δ₀`, `F 1 = 2δ₀`; uniform laws | empty: true ↔ true; equal: false ↔ false; non-probability: mixture mass `1 + w 1` fixes `w`, yet `2F 0 − F 1 = 0`; `2U[0,2]` and `U[0,1] + U[1,2]` both Lebesgue on `[0,2]` | both directions hold; Checks true | none |
| 2.1 dominance | `c = 0`; one-point support; `φ θ₀ = 0`; `Exp(1)`, `Exp(3)` | intersection over support is `S θ₀` by monotonicity; `c θ₀ = −∑ c θ φ θ/φ θ₀ → 0`; with `φ θ₀ = 0` ratio is `x/0 = 0` and `c = δ_θ₀` is a relation; ratio `3(1−t)/(3−t) → 0` at `1⁻` | true; non-vanishing needed | none |
| 2.2 Teicher | `F θ = 0`; `F θ = F θ'`; non-probability finite measures | zero measure: transform `0`, excluded by non-vanishing along a filter that is not `⊥`; equal laws: ratio `1`; cancellation of `min w w'` needs only finiteness; mgf of `½Exp(1) + ½Exp(3)` at `½` is `½·2 + ½·6/5 = 8/5` | true as stated for finite measures | none |
| 3.1 gamma | `r < r'`; `r = r'`, `a > a'` | numerator `→ (1 − r/r')^(−a')` finite, denominator `(1 − t/r)^(−a) → ∞`; equal rates: `(1 − t/r)^(a − a') → 0`; `Iio r ⊆ Iio r'` | hypotheses of 2.2 hold in the stated order | none |
| 3.2 normal | `v' < v`; `v' = v`, `m' < m`; `v = 0` | exponent `(m'−m)t + (v'−v)t²/2 → −∞` in both cases; `δ₀` against `N(0,1)`: ratio `exp(−t²/2) → 0` with `N(0,1)` the smaller parameter | holds, variance `0` included | none |
| 4.1 binomial threshold | `(n,k) = (0,1), (1,1), (1,2), (2,2), (3,2)`, `k = 0` | `(2,2)`: `v = (−9/2, 27/2, −27/2, 9/2)`, both mixtures `(1/3,1/3,1/3)`; `(3,2)`: `(5/18,1/6,1/3,2/9)` against `(2/9,1/3,1/6,5/18)`; `(1,2)`: both Bernoulli `½`; `(0,1)`: `Bin(0,p) = δ₀`; positive nodes `⌈(n+2)/2⌉ ≤ k` | iff holds at every instance; Checks true | none |
| 5.1 mixed Poisson | `ρ = 2δ₁`; `ρ = 0`; rate `0` | mass at `0` is `2e⁻¹`; `∫ e^{x/2} e^{−x} dρ ≤ ρ(ℝ≥0)`; moments of `e^{−x}ρ` are `k!` times the masses | true for finite `ρ` of any mass | none |
| 5.2 normal variance mixture | `ρ = δ₀`, `δ₁`; `t = 0` | charFun `e^{itm}` against `e^{itm − t²/2}`; `t = 0` gives equal masses; `u = t²/2` covers `[0, ∞)` | true | none |
| 6.1 product | `Θ` empty; two-point `G` with equal laws; weights of mass `≠ 1` | empty `Θ`: product family vacuous while `G` fails; first step: masses `∑w = ∑w'`, normalise; `c_A(θ') = ∑_θ W(θ,θ') F θ A` finite | iff holds with both nonempty hypotheses | none |
| Layer 5 Examples | finitely supported `ρ` | `∑ w r δ_r` determines `w` (distinct point masses independent) | true | none |


Downstream use: 1.1 (overview), 4 clauses: family of probability measures → Mathlib `IsProbabilityMeasure`; mixing weights and mixture → `finiteMixture`, `IsMixingWeights`; identifiability → `FiniteMixtureIdentifiable`; independence on measurable sets → Mathlib `LinearIndependent`, `Measure.real`.

Downstream use: 4.1 (overview), 3 clauses: `Bin(n, p)` on `unitInterval` → Mathlib `ProbabilityTheory.binomial`; at most `k` components → `IdentifiableUpTo`; threshold → natural-number inequality without subtraction.

Downstream use: 5.1 (overview), 3 clauses: finite `ρ` on `ℝ≥0` → Mathlib `IsFiniteMeasure`; mixed Poisson law → `TauCeti.Probability.mixedPoissonMeasure`; conclusion `ρ = ρ'`. Probe statements (the comparison of `finiteMixture` with `TauCeti.Probability.finiteMixtureMeasure` over `Convexity.StdSimplex`, a mixture of probability measures being a probability measure, finite Poisson mixtures as a corollary) all elaborate with no hypothesis beyond the README's.
- Source locators checked against the text: 4 (Ye–Bickel Appendix A, `YeBickel2021` lines 1539–1541; Green §3.1, `Green2017` lines 367–392; Holzmann–Munk–Gneiting §2.2 and §4, `HolzmannMunkGneiting2006` lines 152 and 277); 7 into the survey not checked.
- Library declarations opened at the pins: 42 in Mathlib and 10 in Tau Ceti, every name in the supplier contracts, each found in the file the contract gives with the hypotheses the routes use (`Measure.add_left_inj` σ-finite, `Measure.prod_eq` σ-finite factors, `charFun_bind` finite mixture, `mgf_id_gammaMeasure` for `t < r`, `Lagrange.coeff_eq_sum` degree below the number of nodes).
- Cross-roadmap citations resolved: 4 (HankelFormsAndRealMomentProblems 2.1 and StandardDistributions on main; KMeansAndHierarchicalClustering and HiddenMarkovIdentifiabilityAndGrowthTransforms at their open heads), all as neighbours, none as supplier.
- Duplication by object: no identifiability statement for finite mixtures, mixed Poisson laws or normal variance mixtures in the pinned Mathlib or Tau Ceti (searched for the word and for injectivity statements on `mixedPoissonMeasure`); the nearest is `TauCeti.MeasureTheory.Measure.ext_of_bind_infinitePi_eq`, a different mixture, as the README says.
- Dependency check output: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings, nothing else. The thirteen elaborated types were compared with the README statements: same generality, no lost binder. One-tactic probe (`simp` with the four definitions unfolded, `rfl`, `infer_instance`, `exact?`, `aesop`) closes none of the nine theorems.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, CharacterizationsOfTheNormalLaw, AgeingClassesAndCoherentSystems, StandardDistributions, LocalLimitTheorems, PopulationDynamics; the mixed Poisson law and the simplex-indexed finite mixture are owned by StandardDistributions (§7.6 and its mixture section) and realised in Tau Ceti, and this roadmap consumes them and adds only injectivity statements; nothing else shared.

Source independence: 6 passages compared with 3 sources (Ye–Bickel, Green, Holzmann–Munk–Gneiting), none shared; largest share Setiawaty, 7 of 8 locators in the layers; contents compared with Setiawaty: not possible, its text could not be read. By the theorem numbers alone the layers (2.16, 2.11, 2.13, 2.12, own, own, 2.19) are not in the survey's order.

Research link: The headline targets are the theorems of Teicher (1963, 1967) and Yakowitz–Spragins (1968); Holzmann, Munk and Gneiting (2006) extend them to elliptical families and Ye and Bickel (2021) take the binomial threshold as their identifiability constraint. Rests on the sources read (`HolzmannMunkGneiting2006` lines 74–76, `YeBickel2021` Appendix A), not on the README, which names no consumer.

## Not verifiable

- Setiawaty, Theorems 2.11, 2.16, 2.19, 2.20 and Lemmas 2.12, 2.13 (cited for 1.1, 2.1, 2.2, 3.1, 3.2, 6.1): the source service refuses the journal's host as unclassified; no other legal copy sought.
- Teicher 1963, Teicher 1967, Yakowitz–Spragins 1968: the Project Euclid landing pages gave the service no PDF; the README cites them without locators, for attribution.
- The outside Lean repositories named under "Prior formalization" (their commits, file paths, declaration names and licences): not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the survey of Setiawaty (JMA IPB 3(2), 2004) carries 7 of the 8 locators in the layers; its text and contents page could not be read through the source service, so wording and arrangement were not compared with it.
- Licence: `TauCetiRoadmap/IdentifiabilityOfFiniteMixtures/README.md`, "Prior formalization", says google-deepmind/formal-papers (Apache-2.0) and formal-papers-2021 and -2022 (no licence given) already prove parts of 1.1, 3.2 and 5.1; the declaration names here differ from those quoted; the repositories were not opened.
- Scope: the only source with theorem locators is a survey in a university journal; the theorems themselves are from Ann. Math. Statist. (1963, 1967, 1968), cited without locators because the texts could not be opened.
