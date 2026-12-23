# Review of ChernoffBoundsForBoundedSums (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `d8f7601`. The change adds §5.3, which this pull request's ArithmeticTensorProductFormulaPartVIII cites. Its clause (1) is the moment-generating-function form of Hoeffding's inequality for sampling without replacement, and its clause (2) is the form "some permutation satisfies all the bounds at once" obtained from (1) by a union bound. Both are true as stated in the README and in `Suggested.lean`, their route uses only 5.1 and declarations that exist at the pins, nothing in Mathlib, Tau Ceti or another roadmap already states them, and the file elaborates with `sorry` as its only warning. There are no findings: two small corrections (clause (2) is weaker than its own route proves; the description does not name what it adds here) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Clause (2) of 5.3 is stated with `|I|` where its route gives `|z_k|`, so it is fitted to its one consumer rather than stated in this roadmap's generality

As written, a user whose sets `z_k` are small gets a bound that does not shrink with the sample size. The route already proves more. By (1) at sample size `|z_k|`, the mean over `σ` of `exp(t D_k − t²|z_k|(b − a)²/8)` is at most `1`, where `D_k = ∑_{i ∈ z_k} x_k(σ(i)) − |z_k|μ_k`. So the mean of the sum over `k` is at most `|K| ≤ eᵛ`, and some `σ` has `t D_k ≤ v + t²|z_k|(b − a)²/8` for every `k`. The stated form follows because `|z_k| ≤ |I|`. A brute-force check (300 random instances with `|I| = 4`, `|K| ≤ 3`, `t ∈ {±0.3, ±1, ±4}`, `v = log |K|`) found a good permutation for both forms every time.

The statement in clause (2) (line 437) and in `exists_perm_forall_mul_sum_sub_le` could use `|z_k|` (`(z k).card` in Lean), with a sentence saying that the `|I|` form, which ArithmeticTensorProductFormulaPartVIII 7.2(b⁺) uses, follows. Keeping the `|I|` form is also correct.

## C02 — The pull request's description does not name the section and the two theorems it adds to this roadmap

The description says only "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". A reader therefore cannot tell that this roadmap's acceptance test also gains two theorems. A sentence such as "ChernoffBoundsForBoundedSums: §5.3 at the end of Layer 5, with `mgf_sum_sub_le_sampleWithoutReplacement` and `exists_perm_forall_mul_sum_sub_le` at the end of its `Suggested.lean`" would make that visible.

## N01 — Each paragraph of 5.3 is a single unwrapped line

Lines 436–449 run from 170 to 1281 characters (the route is one line), while the rest of the README wraps at 100 characters.

## N02 — Layer 5's Dependencies and the supplier contracts do not record 5.3's needs

Layer 5's Dependencies paragraph (line 459) stops at "5.2: 5.1, 1.1.". The supplier contracts list neither `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (`TauCeti/Probability/Exchangeability/PermutedPopulation.lean`) nor `ProbabilityTheory.iIndepFun.mgf_sum`. The sentence "5.3: 5.1." at the end of line 459 and the two entries would complete them.

## N03 — 5.3(1) in Lean carries `[MeasurableSpace κ] [MeasurableSingletonClass κ]`, which the README does not mention

5.1 and 5.2 have the same gap. One clause in the Sampling convention (line 72), "`κ` carries a measurable structure with measurable points", would cover all three.

## Verified sound

Previous findings: none. The previous review (of `486c9f0`) had no finding. The text that its small corrections C01–C04 and its format notes N01–N02 point at (lines 72, 122, 322 and 505, the slide locators, and Scope's silence on BallsIntoBinsAndTwoChoices) is unchanged at this head, so they stand as remarks on untouched text.

Scope and fit of the addition: 5.3(1) is Hoeffding's result for sampling without replacement in the form its proof goes through. Bardenet–Maillard state it as Lemma 1.1 with Proposition 1.2, whose proof rests on their Lemma 1.3 (p. 2–3), and the stronger Serfling bound as Proposition 2.2 (p. 6). 5.3(2) is the first-moment (union-bound) consequence of (1), of the same kind as 6.1.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3(1) | population `(1,1,0)`, `|ι| = 2`, `[0,1]`, `t = 1, 3, −3, 0.5` | left `1.1269, 2.7083, 1.8573, 1.0295`; bound `1.2840, 9.4877, 9.4877, 1.0645`; Serfling's sharper `1.1814, 4.4817, 4.4817, 1.0425` | holds | none |
| 5.3(1), degenerate | `ι` empty; `|ι| = |κ|`; `a > b` | empty sample: left `1`, bound `e⁰ = 1`; full sample: `Y = |κ|μ`, left `1`; `a > b`: `hx` cannot hold, `κ` nonempty | holds | none |
| 5.3(1), route constant | Hoeffding's lemma, proxy `((b−a)/2)²` | each factor `≤ exp(((b−a)²/4)t²/2) = exp(t²(b−a)²/8)`; product over `|ι|` coordinates gives the bound | holds | none |
| 5.3 Check 1 | `(1,0)`, one draw, `t = 1` | `cosh(0.5) = 1.127626 ≤ exp(0.125) = 1.133148`; both `1 + t²/8 + O(t⁴)` | true | none |
| 5.3(2), degenerate | `K` empty; `z_k = ∅`; `a > b` | `K` empty: nothing to prove; `z_k = ∅`: left `0`, `v ≥ log|K| ≥ 0`; `a > b` with `I, K` nonempty: vacuous | holds | none |
| 5.3(2), brute force | `|I| = 4`, `|K| ≤ 3`, random `x, z`, `t ∈ {±0.3, ±1, ±4}` | a good `σ` exists in all 300 trials, also with `|z_k|` for `|I|` | holds | C01 |
| 5.3 Check 3 | `I = {0,1}`, `x = 1_{0}`, `z = {0}`, `v = 0`, `t = 1` | identity `1/2 > 1/4`; transposition `−1/2 ≤ 1/4`; `|K| = 1 ≤ e⁰` | true | none |
| Lean 5.3, parsing | `∑ i, y i - c` | equals `(∑ i, y i) - c` by `rfl` at the pin; likewise in (2) | as README | none |
| Consumer 7.2(b⁺) | (2) at `a = 0`, `b = 1`, `x_k` an indicator | `∑_{i∈z_k} 1[σ i ∈ x_k] = |σ⁻¹(x_k) ∩ z_k|`; `μ_k = |x_k|/|I|`; bound `v + t²|I|/8` | fits | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap (5.1, Tau Ceti, Mathlib) | — | — | its route derives the statement from 5.1 and pinned declarations |
| ArithmeticTensorProductFormulaPartVIII 7.2 | ChernoffBoundsForBoundedSums §5.3 | yes, at this head | yes, clause (2) at `a = 0`, `b = 1` | consumer citation of the addition |

- Downstream use: ArithmeticTensorProductFormulaPartVIII 7.2(b⁺), 6 clauses: `I` finite and nonempty → 5.3(2); `K` finite with `|K| ≤ eᵛ` → 5.3(2); `x_k ⊆ I` as a `[0,1]`-valued indicator → 5.3(2) at `a = 0`, `b = 1`; `z_k ⊆ I` → 5.3(2); the count `|σ⁻¹(x_k) ∩ z_k|` → `∑_{i∈z_k} x_k(σ i)`; the bound `v + t²|I|/8` → 5.3(2) with `(b − a)² = 1`.
- Downstream use: Hoeffding's moment bound without replacement, 5 clauses: population in `[a,b]` → 5.3(1); law → Tau Ceti `TauCeti.Probability.sampleWithoutReplacement`; size → the embedding `ι ↪ κ`; moment generating function → Mathlib `ProbabilityTheory.mgf`; bound → 5.3(1).
- Library declarations opened at the pins (8): `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (for `Fin n` populations, along `Fin m ↪ Fin n`; hence the route's enumeration), `TauCeti.Probability.blockLaw`, `TauCeti.Probability.pi_empiricalMeasureOfFintype_eq_map_uniformOn`, `TauCeti.Probability.sampleWithReplacement_eq_samplePopulation_uniformOn`, Mathlib `ProbabilityTheory.iIndepFun.mgf_sum` (measurable coordinates) and `iIndepFun.mgf_sum₀`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.iIndepFun_pi`. Each says what the route uses it for.
- Duplication: no declaration of the pinned Tau Ceti bounds a moment generating function or a tail under `sampleWithoutReplacement` (its `PopulationSampling` files give total-variation and collision bounds). No roadmap, on main or open, states Hoeffding's or Serfling's bound without replacement or a permutation union bound.
- Record: no layer, section or item of the README at `d8f7601` is removed or retitled (47 insertions, 0 deletions). The id 5.3 is unused on main. 5.3 is placed at the end of Layer 5, before its Examples, and has no record line. No fingerprint changes.
- Automatic checks: all passed. The depcheck reports `depcheck: 86 roadmaps, 342 edges, 0 problem(s)`. The section check reports `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`. There are no changes outside the pull request's own folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning (14 theorems, 2 definitions). The elaborated types of the two new theorems match 5.3, and they lost no binder. Neither closes with one tactic: nothing at the pins bounds a moment generating function under `sampleWithoutReplacement`.
- Filed text: none found.
- Source locators checked against the text: 0 in the change (5.3 cites no source). For scope, Bardenet–Maillard Lemma 1.1 and Propositions 1.2 and 2.2 were read (BardenetMaillard15 lines 53–105, 230–245), along with its venue (line 6) and its references to Hoeffding and Serfling (lines 1314, 1329).

Overlap check: read FiniteSamplingDiscrepancy, PACBayesBounds, BallsIntoBinsAndTwoChoices and CombinatorialDiscrepancy on main, and RandomMatrices, RefinedMinimaxLowerBounds, HypothesisTestingExponents, RandomPerceptrons and MarkovChainMonteCarloGuarantees at their open heads. Nothing is shared with 5.3: FiniteSamplingDiscrepancy owns only total-variation and collision bounds between the two sampling laws.

Source independence: changed passages only. Five passages (5.3(1), 5.3(2), the route, the Checks, the two Lean docstrings) were compared with one source (Bardenet–Maillard, Lemma 1.1, Propositions 1.2 and 2.2, Lemma 1.3); they share nothing beyond the formula `t²(b − a)²/8`. The largest share of the README's locators belongs to Mitzenmacher–Upfal (through Upfal's slides), 6 of 13, untouched by the change. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: 5.3(1) is the moment-generating-function step of Hoeffding's inequality for sampling without replacement (Hoeffding 1963, Theorem 4). Serfling (1974) sharpens it and Bardenet–Maillard (2015) build Hoeffding–Serfling and Bernstein–Serfling bounds on it. This rests on Bardenet–Maillard as read and on the README's citation of Hoeffding (1963).

Scope: mainstream mathematics — 5.3(1) is Hoeffding's inequality without replacement in moment-generating-function form. Sources: Bardenet–Maillard, Bernoulli 21(3) (2015), Propositions 1.2, 2.2 (venue read on its reprint), and from its references Hoeffding, J. Amer. Statist. Assoc. 58 (1963) and Serfling, Ann. Statist. 2 (1974). 5.3(2) is its union-bound corollary, proved in the route.

## Not verifiable

- Hoeffding (1963), Theorem 4 and Section 6, and Serfling (1974): no legal copy was opened. Their content was read as Bardenet–Maillard restate it, and their venues are taken from its reference list.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in BardenetMaillard15 at Setting and notations, p. 2: the source says the first index is drawn uniformly from the first `n` integers (the sample size); it should be the first `N` integers, the population's indices; affects nothing.

## For the human reviewers

- none
