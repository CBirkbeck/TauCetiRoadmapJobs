# Review of SemimartingaleIntegration (pull request #6410 at 579fa0f)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: §2.2 rests the orthogonality of Hilbert-valued martingale increments on a Tau Ceti module and a declaration that the pinned Tau Ceti does not contain. The mathematics of the fifteen sampled sections and of the five headline theorems survived recomputation of their Checks and degenerate cases, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and three format notes, none blocking. Two points are left to the human reviewers: the move of the general integration theory out of StochasticCalculus, and the reuse of code and definitions from the brownian-motion project.

## R01 (P2) — §2.2 cites a Tau Ceti module and a declaration that do not exist at the pinned Tau Ceti

An implementer of §2.2 is told that the orthogonality of increments of a Hilbert-valued martingale is already in the library and only has to be imported; it is not there, so the step has no owner. The sentence after the `*Needs:*` paragraph of §2.2 (line 545) reads "Its `TauCeti.Probability.Martingale.Difference.Hilbert` proves the vanishing of `E⟪X_t − X_s, ξ⟫`" and names `Martingale.integrable_inner_increment_and_integral_eq_zero`; the same module is in the `*Needs:*` paragraph (line 543) and in "From Tau Ceti" (line 4553). At the pinned revision `f98bd9c` the directory `TauCeti/Probability/Martingale/Difference/` holds `Array.lean`, `Series.lean` and `SumSq.lean` only, the declaration name occurs in no file of the pinned Tau Ceti or Mathlib, and no file under `TauCeti/Probability/Martingale/` uses the inner-product notation. The neighbouring claims of the same kind do hold at the pin (`MeasureTheory.Martingale.integral_sum_sq_sub` in `TauCeti.Probability.Martingale.QuadraticSums`, cited in §2.6; `TauCeti.Probability.Process.ElementaryDensity`, cited in §1.2).

The smallest change: remove the module from the `*Needs:*` paragraph of §2.2 and from "From Tau Ceti", and replace the sentence by the derivation, which §2.2 already has the input for: for bounded `𝓕_s`-measurable `ξ`, `E⟪X_t − X_s, ξ⟫ = E⟪E[X_t − X_s | 𝓕_s], ξ⟫ = 0` by Mathlib's `MeasureTheory.condExp_bilin_of_stronglyMeasurable_left` (in the same `*Needs:*` paragraph) applied to `innerSL ℝ`. If the module exists at a later Tau Ceti revision, the statement still has to be a target here until the pin moves.

## C01 — LevyProcesses has no semimartingale statement, and FinancialMathematics uses StochasticCalculus, not this roadmap

"Scope and ownership" says of LevyProcesses "Its semimartingale statements use the definitions here", and the overview says that LevyProcesses and FinancialMathematics "use semimartingales and their integrals". The README of LevyProcesses, on main and at this head, does not contain the word semimartingale or a stochastic integral; FinancialMathematics takes its integral from StochasticCalculus §§3.2–3.4 and §5.1 and never cites this roadmap. A reader looking for the consumers finds none. Say what holds: StochasticCalculus is the consumer (its §§2.5 and 3.1–3.3 cite sections here at this head), FinancialMathematics reaches this roadmap through StochasticCalculus, and LevyProcesses states nothing about semimartingales.

## C02 — The σ-martingale results of §5.6 are credited to "Émery", but the only Émery paper in the References does not contain them

§5.6 credits the characterization of σ-martingales (target 5) and the example of the Checks to Émery, and the References list one paper of his, on the topology of semimartingales (Séminaire de Probabilités XIII). That paper has no such statement (its results are the metric on semimartingales, its completeness, and continuity of the integral and of `C²` maps). The characterization (`X = H·M` for a local martingale `M`) is Proposition 2, and the example with an exponential time is in the opening section, of M. Émery, Compensation de processus à variation finie non localement intégrables, Séminaire de Probabilités XIV, Lecture Notes in Mathematics 784, 1980. Add it to the References and cite it in §5.6.

## C03 — Three declarations of `Suggested.lean` ask an implementer for nothing

`IsSquareIntegrable.isAESquareIntegrable` is proved in the file by the anonymous constructor `⟨X, hX, .rfl⟩` (it unfolds the definition two lines above it); `norm_indicator_one_smul_le` closes with `by_cases h : ω ∈ A <;> simp [h, hx]`; `le_gridNext` closes by unfolding `gridNext` and `Finset.min'_mem`. Both probes elaborate against the file as it stands. If they are kept as helper statements for the definitions next to them, a word in their docstrings would say so; as targets they add nothing to the README's §2.1 and §6.2.

## C04 — Several theorems are cited by author alone where the source has a number

Target 4 of §7.1 is cited as "Jacod 1980": it is Théorème 7 of that paper, and the remark after the route (strictness of the inclusion) is the counterexample of Jeulin that Jacod reports just before it. Target 6 of §7.4 ("Jacod") is his Proposition 2. Target 1 of §6.4 already has its number (Beiglböck–Siorpaes Theorem 2.1), as do the lemmas of §6.2. The citations "Mémin", "Mémin 1980", "Cherny–Shiryaev", "Chou–Meyer–Stricker" and "Émery 1979" in §§5.1, 5.5, 7.2, 7.4, 7.5 and 7.6 carry no theorem number either; a reader holding the papers cannot find the statement without reading them through.

## N01 — TeX-style subscripts outside code in the overview

Lines 13, 18 and 65 write `X_{k−1}`, `1_{‖V‖ ≤ n}` and `Σ_{s ≤ t}` in running text; elsewhere such expressions are in code spans. Put these three in code spans too.

## N02 — About five hundred names in code font are declared nowhere in this repository

The README gives, after most facts, the name the result has in the brownian-motion project (for example the stability lemmas of §3.1 or the Taylor estimates of §9.1). `Suggested.lean` declares about 280 names; the rest are found neither there nor at the pins, and a reader cannot tell which are which. One sentence in the Conventions saying that a name in parentheses after a fact is its name in brownian-motion, and is a proposed name unless `Suggested.lean` declares it, would settle it.

## N03 — `Suggested.lean` imports the `Suggested` module of GeneralTheoryOfProcesses

The file builds only on top of the other roadmap's prototype file, added by the same pull request, so its statements are checked against prototypes and not against the pinned libraries. This is stated in its docstring and other roadmaps on main do the same; it is noted for the day GeneralTheoryOfProcesses is realised in Tau Ceti, when the import should become the `TauCeti.*` modules.

## Questions for the author

- Target 7 of §8.5 (`[∫ V dX]_t = ∫ V² d[X]` for every real `V ∈ L(X)`) is cited as Protter II.29. As far as I recall, Theorem 29 of Chapter II is stated for left-continuous adapted integrands, the predictable case being in Chapter IV. Is II.29 the intended locator for the unbounded predictable case? I could not read Protter's book to check.
- The locators into Métivier's book (77 of them, from §8 to 27.2) could not be read. Are they to the 1982 de Gruyter edition throughout, including "Métivier 26.11" for the bracket of integrals and "27.2" for the Hilbert Itô formula with no hypothesis on `D²f` beyond continuity?

## Verified sound

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.5 t4, jumps of `⟨M⟩` at predictable times | ℕ, `S = n` | LHS `Δ⟨M⟩_n`; RHS `E[‖M_n − M_{n−1}‖² ∣ 𝓕_{n−1}]`: the discrete predictable bracket increment | agree | none |
| §2.5 Check 3, centering | `ξ = η` centered, `𝓕_0`-measurable, nonzero | process `(0, η, η, …)`: `E[M_1 ∣ 𝓕_0] = η ≠ 0 = M_0` | not a martingale, as claimed | none |
| §2.6 t5, maximal inequality before `τ` | ℕ, `τ = n`, `M_0 = 0` | LHS `E max_{k<n} ‖M_k‖²`; RHS ≥ `4E⟨M⟩_{n−1} = 4E‖M_{n−1}‖²`; Doob gives LHS ≤ that | holds | none |
| §2.6 t6, Bessel for jumps | ℕ | `E Σ_{k≤n} ‖ΔM_k‖² = E‖M_n − M_0‖²` by orthogonality | equality | none |
| §3.1 def and Checks | trivial filtration; `f(t) = t sin(1/t)`; ℕ | variation of `f` on `[0,1]` infinite; local martingale null at `⊥` is a.s. 0; on ℕ `A = X − X_0` | Check true | none |
| §3.3 t1–t3, stopping before `τ` | `X = 1_{[1,∞)}`, `τ = 1`; `τ = ⊥`; ℕ | `X^τ = X`, `X^{τ−} = X − 1·1_{[1,∞)} = 0`; at `⊥`: `X_⊥ − 0`; `sup` over empty set `0 = ‖f_⊥‖` | consistent | none |
| §4.4 t1, t6 | ℕ; finite-variation control `‖B‖(1 + ∣X∣)` | increment `B(V_n, X_n − X_{n−1})`; left value of control at `τ > ⊥` ≥ `‖B‖` | consistent | none |
| §5.3 def, Check "dependence on B" | `W_t = t`, `X = (W, −W)`, `c = (1 − t)⁻¹` | inner product: integrals 0; coordinatewise: `∫_0^{1−√2/n} (1−t)⁻¹ dt = log(n/√2) → ∞` | Check true | none |
| §5.3 Check "semimartingale clause" | `X_t = Σ_{t_k ≤ t} k⁻²`, `V_{t_k} = k e_k` in `ℓ²` | truncated integrals `Σ_{k≤n} k⁻¹ e_k 1_{t≥t_k}`; Émery–Cauchy bound `Σ_{k>m} k⁻²`; limit variation `Σ k⁻¹ = ∞` | Check true; clause needed | none |
| §6.2 t7, t9, t10–t12 | constants recomputed | t9: `2K + 2K = 4K`; t11: `4ε + ε/2 + Σ_j ε2^{−j−1} = 5.5ε ≤ 6ε`, `2/3 − 1/12 > 1/2`; submartingale Check: telescopes to `E Y_{max} − E Y_{min}` | hold | none |
| §6.4 t1–t4, Bichteler–Dellacherie | route constants; `P = 0`; ℕ | `(C₀ + 2K) + 4K = C₀ + 6K`; source has `2C + 6‖S‖∞`; `P = 0`: both sides hold; ℕ: both sides hold for all adapted `X` | consistent with source Thm 2.1 | none |
| §6.7 t1 | `V_n/(n+1)` | sup norm `≤ 1/(n+1) → 0`, dominated by `‖Φ‖ ≥ 1`; value at `t` of norm ≥ 1 with probability > ε | contradiction as claimed | none |
| §7.1 t4 | source | Jacod Théorème 7: `𝓖`-predictable `H ∈ L(X, 𝓕)` is in `L(X, 𝓖)`, same integral; converse false (Jeulin) | matches | C04 |
| §7.3 remarks after route | `X = Σ a_k 1_{t≥t_k} e_k`; Brownian example | `∫ V dX` has variation `Σ ∣c_k a_k∣ = ∞`; dual integrand variance `≤ f/N`, real integrand `∫ V² f` | consistent | none |
| §7.4 t6 and Check | source; `X = A` real | Jacod Proposition 2: special iff `H ∈ L¹_loc(M)` and Stieltjes-integrable for `A`; variation of `∫ V1_{∣V∣≤n} dA ↑ ∫ ∣V∣ d∣A∣` | matches | C04 |
| §8.1 t1 | càdlàg `f`, `s ∉ (a, b]` near `s` | increments `< ε`, else `< ‖Δf(s)‖ + ε` | standard | none |
| §8.2 def, Checks | ℕ | `[X]_n = Σ ‖ΔX_k‖²`; with `X` in place of `X₋`: `−Σ ‖ΔX_k‖²`; right-endpoint sums add `[X]_t` | Checks true | none |
| §8.5 t4, t9, Checks | ℕ; `X = (Z, 0)`, constant `v`; compensated Poisson | `Σ β(V_k, V'_k)(ΔX_k, ΔX_k)`; `v₁²[Z] ≠ ‖v‖²[Z]`; `⟨∫V dM⟩_t = λ∫V² ds`; bound with factor 2 weaker than factor 1, true | hold | none |
| Headline: the integral (`semimartIntegral`, §5.3) | `V ∉ L(X)`; value at `⊥` | Lean: `Z − Z_⊥` or `0`; semimartingale in both cases with no hypothesis | README = Lean | none |
| Headline: maximality (§7.5 t1–t3) | `X = (W, −W)`, `c = t^{−1/2}` | `∫_0^1 c² dt = ∞`: `(√2c, 0) ∉ L(X)`, `c(1,1) ∈ L(X)` | Check true; Lean iff matches | none |
| Headline: Mémin (§5.5) | signature | Lean: `F` Hilbert, `V` real, `P` finite, usual conditions; README the same | equal generality | none |
| Headline: brackets (§8.3) | signature | Lean: `[X]_t = ⟨Xᶜ⟩_t + (jumpSqSum X t).toReal` a.s. for all `t` | README = Lean | none |
| Headline: Itô (§§9.1–9.3) | ℕ; `f = x²`; `f` affine; `f = ‖·‖²` | telescoping; `r_f = 0` gives the definition of `[X]`; `[X] = Σ_i [X^i]`; uniform Taylor bound on compacts holds in infinite dimension | README = Lean | none |
| §2.2 t6 (touched by R01) | pin | module and declaration absent; derivation from the bilinear pull-out gives `E⟪X_t − X_s, ξ⟫ = 0` | statement true, citation false | R01 |
| §5.6 Check (touched by C02) | Émery's example | `X = ητ⁻¹1_{t≥τ}`; `E∣X_{σ∧t}∣ = ∞`; source: 1980 paper, opening example | true, wrong reference | C02 |

Downstream use: Itô's formula in a Hilbert space (overview, §9.3), 7 clauses: time set → GeneralTheoryOfProcesses §0.1; semimartingale → §3.1; `C²` → Mathlib `ContDiff`; `X₋` → GeneralTheoryOfProcesses §1.2; `∫ Df(X₋) dX` → §5.3; `∫⟨D²f(X₋), d[[X]]⟩` → §8.4 and GeneralTheoryOfProcesses §4.1; jump series → GeneralTheoryOfProcesses §0.2. In Lean: `IsSemimartingale.ae_itoFormula_hilbert_forall`, elaborates.

Downstream use: Bichteler–Dellacherie in a separable Hilbert space (overview, §6.4 target 3), 5 clauses: adapted càdlàg → Mathlib and GeneralTheoryOfProcesses conventions; semimartingale → §3.1; dual simple integrands and elementary integral → GeneralTheoryOfProcesses §1.12; bounded in probability → §6.1; usual conditions, finite `P` → instance arguments. In Lean: `isSemimartingale_iff_isGoodIntegrator_eval`, elaborates.

Downstream use: the integral used by StochasticCalculus (its conventions cite §5.3 and §3.1), 4 clauses: predictable `V` → Mathlib `IsStronglyPredictable`; truncations and their integrals → §4.3, §4.7; Émery convergence → §5.1; limit a semimartingale → §3.1. In Lean: `IsSemimartIntegrable`, `semimartIntegral`.

- Source locators checked against the text: 11 (Beiglböck–Siorpaes Theorem 2.1, Lemmas 3.2, 4.1, 4.2; Jacod Théorème 7, Proposition 2; Émery 1979 definition of the topology; Émery 1980 Proposition 2 and example; Lenglart Théorème I; Jacod–Shiryaev I.4.25 through Beiglböck–Siorpaes' own citation).
- Library declarations opened at the pins: 18 Tau Ceti modules and declarations named in the README (16 found; 1 module and 1 declaration absent: R01); 10 Mathlib declarations of the `*Needs:*` paragraphs, all found.
- Cross-roadmap citations resolved: 200 items in 46 `*Needs:*` paragraphs, all to GeneralTheoryOfProcesses at this head, all found (table below); no citation of a later section of this roadmap from an earlier one.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 198 `sorry` warnings, no other warning. `#check @name` run on the ten headline declarations and compared with the README statements: no binder lost, nothing changed.
- One-tactic probes: 2 run, both close (C03).
- Overlap check: read StochasticCalculus, LevyProcesses, BanachValuedMartingales, FinancialMathematics; StochasticCalculus shares the integral against càdlàg martingales, the brackets and the semimartingale Itô rules, and at this head hands them to this roadmap as their time-`ℝ≥0` case, so this roadmap is the single owner once the pull request merges (see the human reviewers' section); nothing shared with the others. No other open pull request states the Bichteler–Dellacherie theorem, the Émery topology, σ-martingales or a tensor quadratic variation.

Source independence: 10 passages compared with 5 sources (Beiglböck–Siorpaes, Jacod 1980, Émery 1979, Émery 1980, Lenglart 1977), none shared; largest share Métivier 1982, 77 of about 180 locators; its text and table of contents could not be read, so the contents were compared only through the README's own locators (Layers 2, 3, 4, 8, 9 cite §§16–23, 23, 24, 25–26, 27 in increasing order, with Layers 1, 5, 6, 7 from other sources between them): not one to one, order forced by the `*Needs:*` lines of §4.2, §8.2 and §9.1.

Research link: the README's sources: the integral on `L(X)` and its maximality are Jacod (1980), Chou–Meyer–Stricker (1980) and Mémin (1980); the Émery topology is Émery (1979); the Bichteler–Dellacherie theorem follows Beiglböck–Siorpaes (2014); the vector integral criteria are Cherny–Shiryaev (2002), used in asset pricing.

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

- M. Métivier, *Semimartingales* (1982): a book with no legal open copy; its 77 locators (15.7 to 27.2) were not checked.
- He–Wang–Yan, Jacod–Shiryaev, Protter, Dellacherie–Meyer, Métivier–Pellaumail: books with no legal open copy; their locators were not checked, except Jacod–Shiryaev I.4.25, which Beiglböck–Siorpaes cite for the same statement.
- Mémin (1980) and Stricker (1977): the journal's pages are behind a paywall.
- Bichteler (1981), Kunita–Watanabe (1967), Cherny–Shiryaev (2002): no copy could be fetched from a legal place.

Automatic checks set aside as false positives: the report of `sorry` inside definitions and instances (in all fifteen places the data are given and `sorry` stands only in proof fields, or the instance is of a proposition such as completeness or closedness); the report of definitions that pick their datum by choice (the README states each choice, "chosen once and for all", and gives the uniqueness up to indistinguishability that makes it harmless); most of the reports of TeX-style subscripts, which are inside code spans that run over a line break (the three real ones are N01).

## Source issues

- none

## For the human reviewers

- **Scope.** The pull request moves the general integration theory (integral against càdlàg martingales, brackets, semimartingale Itô rules) from StochasticCalculus, a roadmap on main, into this new roadmap, and makes StochasticCalculus cite it (`TauCetiRoadmap/StochasticCalculus/README.md` conventions and §§2.5, 3.1–3.3).
- **Licence.** `Suggested.lean` takes its definitions, by its own comments, from the brownian-motion repository (github.com/RemyDegenne/brownian-motion, commit `3d15729`, Apache 2.0), including files by Etienne Marion and Yongxi Lin; the README's provenance section tells implementers which files to copy.
- **Not tested.** Métivier's *Semimartingales* (1982) has the largest share of the locators (77) and could not be read: neither the wording nor the arrangement was compared with it.
