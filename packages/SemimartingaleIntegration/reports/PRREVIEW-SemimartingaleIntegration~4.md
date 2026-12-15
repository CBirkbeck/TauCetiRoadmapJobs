# Review of SemimartingaleIntegration (pull request #6410 at c0b3098)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one blocking point of the previous review (§2.2 resting on a Tau Ceti module that the pin does not contain) is repaired by the derivation from Mathlib's bilinear pull-out, and the mathematics of the fifteen sampled sections, of the five headline theorems and of every passage changed since the last review survived recomputation; `Suggested.lean` elaborates with `sorry` as its only warning and none of its 183 sorried theorems closes with one tactic. There are three small corrections and three format notes, none blocking. Three points are left to the human reviewers: the move of the general integration theory out of StochasticCalculus, the reuse of the brownian-motion project's code and definitions, and Métivier's book, which carries the largest share of the locators and could not be read.

## C01 — Target 1 of §6.7 is stated for an index without topology and with no hypothesis on `P` or `𝓕`, but its Lean form carries a Polish index, a finite measure and the usual conditions

A reader who takes the Lean statement as the target proves less than the README asks for. Target 1 of §6.7 (line 3067) says "Let `ι` be a conditionally complete linear order with `⊥` (no topology, no hypothesis on `P` or `𝓕`)". The declaration `IsElementaryIntegralExtension.isGoodIntegrator` stands in the section of §6.4 in `Suggested.lean`, and its elaborated type has `[TopologicalSpace ι] [OrderTopology ι] [MeasurableSpace ι] [BorelSpace ι] [PolishSpace ι] [IsFiniteMeasure P] [𝓕.IsRightContinuous] [𝓕.IsComplete P]` (printed by `#check` on a copy of the file). The two definitions it relates need none of these: `IsElementaryIntegralExtension` elaborates with `[ConditionallyCompleteLinearOrderBot ι]` alone and `IsGoodIntegrator` with `[LinearOrder ι] [OrderBot ι]`, so the README's generality can be written.

The smallest change: move the declaration out of that section (or give it its own `variable` line with `[ConditionallyCompleteLinearOrderBot ι]` and no instance on `P` or `𝓕`), so that the Lean statement is the README's.

## C02 — The Check of §5.6 cites "Émery 1980, §1", a section the paper does not have, for an example that is a variant of Émery's

The Check (line 2520) reads "Émery's example, Émery 1980, §1" and takes one exponential time `τ` and an independent sign `η`. The paper has no numbered sections; its example is on its first two pages (pp. 152–153), and it is built differently: two independent exponential times `S`, `T`, a compensated martingale of finite variation whose compensator moves between `S ∧ T` and `S ∨ T` with the sign of `T − S`, and the integrand `1/t`. The README's example is true (recomputed: `E|X_{σ∧t}| ≥ ∫_0^{s∧t} u⁻¹e^{−u} du = ∞`), so only the attribution needs a word: "a variant of the opening example of Émery 1980, pp. 152–153, with an independent sign in place of the second exponential time".

## C03 — Four sources are still cited by author alone, and Lenglart's paper contains only the predictable half of §4.5 target 4

The previous review asked for theorem numbers where the source has them; Jacod's and Émery's 1980 results now have theirs. Still without a number: "Mémin" and "Mémin 1980" (§§5.5, 7.2, 7.6), "Cherny–Shiryaev" (§7.4), "Chou–Meyer–Stricker" (§§5.3, 7.5) and "Émery 1979" (§§5.1, 7.2). For the two that could be read: in Chou–Meyer–Stricker the class `L(X)` of §5.3 is the Définition on p. 130 and the criterion through the decomposition after removing the large jumps is Théorème 1, p. 131; in Émery 1979 the distance is the Définition before Lemme 2 and completeness is Lemme 7.

In §4.5, target 4 gives "(Lenglart 1977; Jacod–Shiryaev I.3.30)" for both forms of the inequality. Lenglart's paper defines domination by a predictable increasing process only, and its Théorème I is the form without the jump term; the form with `E[sup ΔA]` is not in it. Cite Théorème I for the predictable form and Jacod–Shiryaev alone for the other.

## N01 — "orthogonality of quadratic sums of martingale increments" in "From Tau Ceti"

After the removal of the absent module the phrase (line 4564) no longer parses; the module `TauCeti.Probability.Martingale.QuadraticSums` gives the orthogonality of martingale increments in the form of quadratic sums (`MeasureTheory.Martingale.integral_sum_sq_sub`).

## N02 — `Suggested.lean` still imports the `Suggested` module of GeneralTheoryOfProcesses

Unchanged since the previous review, and stated in the docstring: the statements are checked against the other roadmap's prototypes, not against the pinned libraries alone. The import becomes `TauCeti.*` modules when GeneralTheoryOfProcesses is realised.

## N03 — The deterministic Checks of §§3.1, 6.1 and 6.4 presuppose `P(Ω) > 0`

For `P = 0` every process is a good integrator and, for a complete filtration, every adapted càdlàg process is a semimartingale, so "if and only if it has finite variation" fails there. "On a probability space" in the three Checks settles it.

## Questions for the author

- §4.2 says that Métivier's control `8(⟨M⟩ + [M]) + 2(2 ∨ |A|)` "is not a control process", and the Check shows it for the inequality of §4.1, whose inner integral runs over the open interval `(⊥, τ)`. Does Métivier's inequality (23.9, 23.13) integrate over `[0, τ)` with the initial value `A_0` as an atom at `0`? Then `2 ∨ |A|` has mass `2` at `0`, his process is a control process in his sense, and the difference is one of convention; "is not a control process in the sense of §4.1" would be the accurate wording, and "with corrected constants" in targets 5 and 6 would read "with the constants of this convention". I could not read the book to decide.
- The locators into Métivier's book (77, from §8 to 27.2) could not be checked. Are they all to the 1982 de Gruyter edition?

## Verified sound

### Earlier findings

- R01 (§2.2, absent Tau Ceti module): repaired. The `*Needs:*` paragraph now ends "Mathlib `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left`, `innerSL`, `StieltjesFunction.measure`" and the sentence after it derives `E⟪X_t − X_s, ξ⟫ = E⟪E[X_t − X_s | 𝓕_s], ξ⟫ = 0`; "From Tau Ceti" no longer names the module (its phrase is N01).
- C01 (consumers): repaired ("FinancialMathematics reaches this roadmap through StochasticCalculus"; LevyProcesses "states nothing about semimartingales or stochastic integrals").
- C02 (Émery 1980): repaired (reference added, Proposition 2 cited in §5.6 target 5); the new locator of the example is C02 above.
- C03 (three declarations asking for nothing): repaired, each now carries "Helper statement for the definitions next to it, not a target of the README."
- C04 (citations by author alone): partly repaired (Jacod 1980 Théorème 7 and Proposition 2, Jeulin's counterexample, Protter's Theorem II.29 qualified); the rest is C03 above.
- N01 (TeX in the overview): repaired. N02 (proposed names): repaired by the sentence closing the Conventions. N03 (import): unchanged, N02 above.

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 t4, martingale iff centered integrals | `V = 1_{(s,t]×A}`, `u = t`; Checks on `ℝ≥0` | `E[(V●X)_t] = ∫_A (X_t − X_s)`; `V = 1_{(1,2]}`, `X = 1_{[1,∞)}`: `X_{t∧2} − X_{t∧1} = 0` | holds | none |
| §1.2 t4, density | `ℕ`, `ν = (Σ_{n≤N} δ_n) ⊗ P` | predictable σ-algebra gives `V_0 ∈ L²(𝓕_0)`, `V_n ∈ L²(𝓕_{n−1})`; density of bounded variables | Check true | none |
| §2.1 t2, t6 | index with top; `ℕ` | `atTop = pure ⊤`, so `X_∞ = X_⊤`; `‖X‖² = lim E‖X_n‖²` | consistent | none |
| §2.2 t9, Checks | `M − M^τ`; `ℕ`, i.i.d. centered `ξ_k` | `‖M−M^τ‖² = ‖M‖² − 2⟪M−M^τ, M^τ⟫ − ‖M^τ‖²`; `⟨X⟩_n = n` vs `Σ ξ_k²` random | holds | none |
| §2.5 t1, Check 3 | general stopping time `S`; `ξ = η ∈ 𝓕_0` | `A ∩ {s < S ≤ t} ∈ 𝓕_{S−}` gives the martingale property; `E[M_1 ∣ 𝓕_0] = η ≠ 0` | t1 true for all stopping times; Check true | none |
| §3.1 Checks | trivial filtration, `f(t) = t sin(1/t)`; `ℕ` | local martingale null at `⊥` is a.s. `0`; variation of `f` on `[0,1]` infinite | true for `P ≠ 0` | N03 |
| §3.2 Check | `ℕ`, `𝓕_0` trivial, `E∣ξ∣ = ∞` | `{τ = 0} ∈ 𝓕_0`: `τ_n ≥ 1` a.s. eventually; `E sup_{s≤τ_n} ∣X_s∣ ≥ E∣ξ∣ = ∞` | not special, as claimed | none |
| §4.3 t2, t3 route | constants | `ν_k(ι×Ω) ≤ k²P(Ω)`, `Σ_k 2^{−k}k²P/(k²P+1) < ∞`; `E x ≤ 2^{−n}(P(Ω) + C)` summable | hold | none |
| §4.5 t2, t4 Check, t5 | `η = 0, ∞`; exponential `τ`, `T = ε < log 2` | LHS `e^{−ε}`; without jump term `η/ε + 1 − e^{−ε}`; with it `+(1 − e^{−ε})/ε ≥ e^{−ε}` | Check true | C03 (locator) |
| §4.6 definition, t2 | trivial `E`; dominating `Φ e`, `‖e‖ = 1` | limit of dominated elements of `S` is predictable with `‖V‖ ≤ ‖Φ‖`; ucp limits unique | consistent | none |
| §6.2 t9–t12 | constants | `2K + 2K = 4K`; `4ε + ε/2 + Σ_j ε2^{−j−1} = 5.5ε ≤ 6ε`; `2/3 − 1/12 > 1/2`; source Lemma 4.2: `3ε` | hold | none |
| §6.7 t1–t3 | `V_n/(n+1)`; `H = 0`; `B = 0` | sup norm `1/(n+1) → 0` dominated by `‖Φ‖ ≥ 1`; value at `t` has norm `≥ 1` with probability `> ε` | contradiction as claimed; README wider than Lean | C01 |
| §7.4 t6, Checks | `C = 0`; real `X = A` | Jacod Proposition 2: special iff integrable against both parts; variation of truncations `↑ ∫∣V∣ d∣A∣` | matches source | none |
| §8.4 t1, t4, Checks | `a = P_W z`, `b = P_V z`; `F = ℝ`; `X = (Z, 0)` | `∣β(a,a) − β(b,b)∣ ≤ 2C‖z‖‖P_{V⊥}z‖`; `2√(ab) ≤ εa + b/ε`; `β(1,1)[X]`; `x₂y₂` gives `0` | hold | none |
| §9.4 t1 | `f = ‖·‖²`; `ℕ` | `‖X‖² = ‖X_⊥‖² + 2∫⟪X₋, dX⟫ + [X]`; compact path closure gives the uniform Taylor bound | holds | none |
| Headline: the integral (§5.3) | `X = (t, −t)`, `c = (1−t)⁻¹`; `ℓ²` example | inner product: `0`; coordinatewise: `log(n/√2) → ∞`; Émery–Cauchy bound `Σ_{k>m} k⁻²`, limit variation `Σ k⁻¹ = ∞` | Checks true | none |
| Headline: maximality (§7.5) | `X = (W, −W)`, `c = t^{−1/2}` | `c(1,1)`: integrand `0`; `(√2c, 0)`: `∫_0^1 2c² dt = ∞` | Check true | none |
| Headline: Bichteler–Dellacherie (§6.4, §6.6 t5) | `X_t = Σ_{1/(n+1)≤t} (n+1)⁻¹e_n` | real integrands: `‖V●X‖² = ∫V² dA`, `A = Σ(n+1)⁻²`; dual integrands: harmonic sums `Σ_{n<N}(n+1)⁻¹` | counterexample true on every probability space | none |
| Headline: brackets (§8.3 t8, §8.5 t9) | norm-multiplicative `B`; compensated Poisson | `β(v,v)(x,y) = ‖v‖²⟪x,y⟫`, so `[Y] = ∫‖V‖² d[N]`; `⟨∫V dM⟩_t = λ∫V² ds` | hold | none |
| Headline: Itô (§§9.1–9.3) | `ℕ`; `f = x²`; term at `s = ⊥` | telescoping sum gives `f(X_n)`; `r_f = 0`; term at `⊥` is `0` (`ΔX_⊥ = 0`) | README = Lean | none |
| §2.6 t3 (changed) | `u = ⊥`, `g_⊥ > 0` | empty supremum `0 < g_⊥`: the added hypothesis `g_⊥ = 0` is needed | true as now stated | none |
| §4.2 Check (question) | `X_t = t`, `V = 1_{(0,1]}`, `τ = 1` | LHS `P(Ω)`; `C = 4` on `[0,1]`: `dC((0,1)) = 0`; with an atom `C_0` at `0` the RHS is `16P(Ω)` | true for §4.1's inequality | question |
| §5.6 Check (C02) | stopping time `σ`, `P(σ>0)>0` | `E∣X_{σ∧t}∣ ≥ ∫_0^{s∧t} u⁻¹e^{−u}du = ∞`; source example uses two exponential times | true; locator wrong | C02 |
| §7.3 remark (changed) | `σ_k² = f/N` on `N(t)` indices | dual: `⟨φ●X⟩ ≤ ∫‖φ‖² f/N dt`, Doob gives `4∫f/N`; real: `∫V²f dt` | `1 + 4∫f/N dt` is a control | none |
| §8.3 route t6 (changed) | predictable `S`, `ξ = ΔR_S` | `⟪R, ξ1_{[[S,∞[[}⟫ = E‖ΔR_S‖²`; covering by predictable and totally inaccessible graphs is the supplier's §1.11 t6 | consistent | none |

Downstream use: Itô's formula in a Hilbert space (overview, §9.3), 7 clauses: time set → GeneralTheoryOfProcesses §0.1; semimartingale → §3.1; `C²` → Mathlib `ContDiff`; `X₋` → GeneralTheoryOfProcesses §0.2 and §1.2; `∫ Df(X₋) dX` → §5.3 with §9.1 t2; `∫⟨D²f(X₋), d[[X]]⟩` → §8.4 and GeneralTheoryOfProcesses §4.1; jump series → GeneralTheoryOfProcesses §0.2. In Lean: `IsSemimartingale.ae_itoFormula_hilbert_forall`, elaborates; `#check` shows a Polish index, finite `P` and the usual conditions, as the README's standing assumptions say.

Downstream use: Bichteler–Dellacherie in a separable Hilbert space (overview, §6.4 t3), 5 clauses: adapted càdlàg → Mathlib and the supplier's conventions; semimartingale → §3.1; dual simple integrands and the elementary integral → GeneralTheoryOfProcesses §1.12; bounded in probability → §6.1; usual conditions, finite `P` → instance arguments. In Lean: `isSemimartingale_iff_isGoodIntegrator_eval`, elaborates.

Downstream use: the integral that StochasticCalculus cites (its README at this head cites §5.3 ten times and §§3.1, 5.4, 8.2, 8.3, 9.1–9.3), 4 clauses: predictable `V` → Mathlib `IsStronglyPredictable`; integrals of truncations → §4.3, §4.7; Émery convergence → §5.1; semimartingale limit → §3.1. In Lean: `IsSemimartIntegrable`, `semimartIntegral`; no hypothesis on `𝓕` or `P` in either, as the Conventions say.

- Source locators checked against the text: 13 (Beiglböck–Siorpaes Theorem 2.1, Lemmas 3.2, 4.1, 4.2: BS line 98, 184, 215, 252; Lenglart Théorème I; Jacod Proposition 2, Théorème 7 and the report of Jeulin's counterexample; Émery 1980 Proposition 2 and opening example; Chou–Meyer–Stricker Définition and Théorème 1; Émery 1979 Lemme 7).
- Library declarations opened at the pins: 11 Tau Ceti modules and 17 Tau Ceti declarations named in the README, all found (among them `MeasureTheory.Martingale.integral_sq_sum_mul_sub`, `MeasureTheory.Filtration.predictableMeasure`, `TauCeti.ElementaryIntegrand`, `TauCeti.Finance.simpleHolding`, `TauCeti.Finance.simpleGains`, `TauCeti.HasRNP`, `TauCeti.OperatorIdealFamily.traceClass`, `MeasureTheory.Martingale.integral_sum_sq_sub`); 16 Mathlib declarations of the `*Needs:*` paragraphs, all found; Mathlib's `Filtration.IsComplete` read (every null set, measurable or not, lies in each `𝓕_t`), which is what makes a real local submartingale adapted in `IsLocalSubmartingale.isSpecialSemimartingale`.
- Cross-roadmap citations resolved: 200 items in 46 `*Needs:*` paragraphs, all to GeneralTheoryOfProcesses at this head, all found (table below); §1.11 and §4.5 of the supplier read in full for the uses of §§2.5 and 8.3; the 23 sections of this roadmap that StochasticCalculus cites at this head all exist.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no change outside the pull request's four folders.
- Elaboration of `Suggested.lean`: exit 0, 198 `sorry` warnings, no other message. `#check @name` on 25 declarations (the headline theorems and definitions, and those of the sections changed since the last review) compared with the README: one difference, C01.
- One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, with and without `intros`) on all 183 sorried theorems of a copy of the file: none closes.
- Overlap check: read StochasticCalculus (main and this head), BanachValuedMartingales, LevyProcesses, UMDSpaces, FinancialMathematics; StochasticCalculus on main states the integral against càdlàg martingales, the brackets and the semimartingale Itô rules, and at this head hands them to this roadmap as their time-`ℝ≥0` case, so this roadmap is their single owner once the pull request merges (see the human reviewers' section); nothing shared with the others. No other open pull request states the Bichteler–Dellacherie theorem, the Émery topology or σ-martingales.

Source independence: 12 passages compared with 6 sources (Beiglböck–Siorpaes, Jacod 1980, Émery 1979, Émery 1980, Chou–Meyer–Stricker, Lenglart 1977), none shared; largest share Métivier 1982, 77 of about 180 locators; its text and table of contents could not be read, so the contents were compared only through the README's own locators (Layers 2, 3, 4, 8, 9 cite §§16–23, 23, 24, 25–26, 27 in increasing order, with Layers 1, 5, 6, 7 from other sources between them): not one to one, order forced by the `*Needs:*` lines of §4.2, §8.2 and §9.1.

Research link: the README's sources: the integral on `L(X)` and its maximality are Jacod (1980), Chou–Meyer–Stricker (1980) and Mémin (1980); the Émery topology is Émery (1979); the Bichteler–Dellacherie proof follows Beiglböck–Siorpaes (2014); the vector criteria are Cherny–Shiryaev (2002), used in asset pricing.

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §1.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §1.1 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §1.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §1.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §1.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §1.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §2.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.1 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §2.1 | GeneralTheoryOfProcesses §2.2 | yes | yes | Martingales in spaces with the Radon–Nikodym property |
| §2.1 | GeneralTheoryOfProcesses §2.3 | yes | yes | Uniform integrability |
| §2.1 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §2.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.2 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §2.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §2.2 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §2.2 | GeneralTheoryOfProcesses §3.2 | yes | yes | Doob–Meyer for class D |
| §2.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.2 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §2.2 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §2.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §2.3 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.3 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §2.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.3 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.4 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §2.4 | GeneralTheoryOfProcesses §2.2 | yes | yes | Martingales in spaces with the Radon–Nikodym property |
| §2.4 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.4 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.5 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.5 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.5 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §2.5 | GeneralTheoryOfProcesses §1.4 | yes | yes | The optional σ-algebra |
| §2.5 | GeneralTheoryOfProcesses §1.10 | yes | yes | Accessible and totally inaccessible times |
| §2.5 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §2.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.5 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §2.6 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.6 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.6 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.6 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.6 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §2.6 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §2.6 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.6 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §3.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §3.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §3.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §3.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §3.1 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §3.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §3.1 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §3.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §3.2 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §3.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §3.2 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §3.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §3.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §3.2 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §3.3 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §3.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §3.3 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §4.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.1 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §4.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.1 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §4.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §4.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.2 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §4.3 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.3 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §4.3 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §4.3 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §4.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.4 | GeneralTheoryOfProcesses §1.4 | yes | yes | The optional σ-algebra |
| §4.4 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.4 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §4.4 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.4 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.5 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.5 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §4.5 | GeneralTheoryOfProcesses §1.5 | yes | yes | Announcing sequences |
| §4.5 | GeneralTheoryOfProcesses §1.9 | yes | yes | Foretellability of predictable times |
| §4.5 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §4.5 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.7 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.7 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §4.7 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.7 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.7 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §5.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §5.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.2 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §5.4 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.5 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §5.5 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §5.5 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §5.6 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.6 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §5.6 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.6 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.6 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §5.6 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §6.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §6.2 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §6.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §6.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §6.2 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §6.2 | GeneralTheoryOfProcesses §3.1 | yes | yes | Komlós lemmas |
| §6.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §6.3 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §6.3 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §6.3 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §6.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §6.3 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §6.3 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §6.3 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §6.3 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §6.4 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §6.6 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §7.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §7.2 | GeneralTheoryOfProcesses §0.4 | yes | yes | Restating Tau Ceti's processes at the general index |
| §7.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §7.4 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §7.4 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §7.4 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §7.4 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §7.6 | GeneralTheoryOfProcesses §1.7 | yes | yes | The début theorem and measurable sections |
| §7.6 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §7.6 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §7.6 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §8.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.1 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.1 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.2 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.2 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.2 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.3 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §8.3 | GeneralTheoryOfProcesses §1.10 | yes | yes | Accessible and totally inaccessible times |
| §8.3 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §8.3 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §8.3 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.3 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §8.3 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §8.3 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.3 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §8.3 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §8.3 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §8.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.4 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.4 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.4 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.5 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.5 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.5 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §8.5 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.5 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.5 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.5 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §9.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §9.1 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §9.1 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §9.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |

## Not verifiable

- M. Métivier, *Semimartingales* (1982): no legal open copy; its 77 locators (§8 to 27.2), which cover twelve of the fifteen sampled sections, were not checked.
- He–Wang–Yan, Jacod–Shiryaev, Protter, Dellacherie–Meyer, Métivier–Pellaumail: books with no legal open copy; their locators were not checked.
- Mémin (1980) and Stricker (1977): the journal's pages are behind a paywall.
- Bichteler (1981), Kunita–Watanabe (1967), Cherny–Shiryaev (2002): not fetched from a legal place.

Automatic checks set aside as false positives: the report of `sorry` inside definitions and instances (in all fifteen places the data are given and `sorry` stands only in proof fields, or the instance is of a proposition such as completeness or closedness); the report of definitions that pick their datum by choice (the README states each choice, "chosen once and for all", with the uniqueness up to indistinguishability that makes it harmless); the reports of TeX-style subscripts, which are inside code spans that run over a line break; the report of names in code font that `Suggested.lean` does not declare (the Conventions now say that the names of the target lists are proposed names).

## Source issues

- none

## For the human reviewers

- **Scope.** The pull request moves the general integration theory (integral against càdlàg martingales, brackets, semimartingale Itô rules) from StochasticCalculus, a roadmap on main, into this new roadmap, and makes StochasticCalculus cite it (`TauCetiRoadmap/StochasticCalculus/README.md`, 107 mentions).
- **Licence.** `Suggested.lean` takes its definitions, by its own comments, from the brownian-motion repository (github.com/RemyDegenne/brownian-motion, commit `3d15729`, Apache 2.0), including files by Etienne Marion and Yongxi Lin; the README's provenance section tells implementers which files to copy.
- **Not tested.** Métivier's *Semimartingales* (1982) has the largest share of the locators (77) and could not be read: neither the wording nor the arrangement was compared with it.
