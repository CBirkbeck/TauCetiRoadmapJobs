# Review of ChernoffBoundsForBoundedSums (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `d8f7601`. The change adds §5.3 at the end of Layer 5 and its two theorems at the end of `Suggested.lean`; it is the section ArithmeticTensorProductFormulaPartVIII 7.2 cites. Clause (1), the moment-generating-function form of Hoeffding's inequality for sampling without replacement, and clause (2), its union-bound consequence over permutations, are both true as stated in the README and in Lean; the route rests only on 5.1 and on declarations that exist at the pins; nothing in Mathlib, Tau Ceti or another roadmap states them; the file elaborates with `sorry` as its only warning. No findings; one small correction (clause (2) is weaker than its own route proves) and four format notes, none blocking. Nothing is left for a human to decide.

## C01 — Clause (2) of 5.3 bounds each deviation by `t²|I|(b − a)²/8`, where its own route gives `t²|z_k|(b − a)²/8`

A reader whose sets `z_k` are small gets a bound that does not shrink with the sample size, although the route (line 441) passes through the sharper one and then discards it by `|z_k| ≤ |I|`. The sharper form needs no more work: by (1) at sample size `|z_k|`, the mean over a uniform `σ` of `exp(t D_k − t²|z_k|(b − a)²/8)` is at most `1`, where `D_k = ∑_{i ∈ z_k} x_k(σ(i)) − |z_k|μ_k`; summing over `k`, the mean of the sum is at most `|K| ≤ eᵛ`, so some `σ` has every term at most `eᵛ`, that is `t D_k ≤ v + t²|z_k|(b − a)²/8` for every `k`. The stated form follows from it.

Clause (2) (line 437) and `exists_perm_forall_mul_sum_sub_le` could carry `|z_k|` (`(z k).card` in Lean), with a sentence that the `|I|` form, the one ArithmeticTensorProductFormulaPartVIII 7.2(b⁺) uses, follows. The statement as it stands is true, so keeping it is also correct.

## N01 — The paragraphs of 5.3 are single unwrapped lines

Lines 436–449 are one line per paragraph (the route is one line of over a thousand characters); the rest of the README wraps at 100 characters.

## N02 — Layer 5's Dependencies and the supplier contracts do not record what 5.3 needs

The Dependencies paragraph of Layer 5 (line 459) ends at "5.2: 5.1, 1.1.", and the supplier contracts name neither `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (`TauCeti/Probability/Exchangeability/PermutedPopulation.lean`) nor `ProbabilityTheory.iIndepFun.mgf_sum` (they have `mgf_sum₀`). A sentence "5.3: 5.1." at the end of line 459 and the two entries would complete them.

## N03 — 5.3(1) in Lean carries `[MeasurableSpace κ] [MeasurableSingletonClass κ]`, which the README statement does not mention

5.1 and 5.2 are the same; one clause in the Sampling convention (line 72) would cover all three.

## N04 — The two `Nonempty` hypotheses are needed by the prose mean, not by the Lean statements

With `κ` (hence `ι`) empty, the Lean form of (1) reads `1 ≤ 1`, and with `I` empty that of (2) reads `0 ≤ v`, which `|K| ≤ eᵛ` gives when `K` is nonempty; 5.2's Lean statement has no such hypothesis. They could be dropped from the two signatures; keeping them, to match the README, is fine.

## Verified sound

Previous review (same head, accepted, no finding): its C01 (the `|I|` in clause (2)) is not repaired, "`≤ v + t²|I|(b - a)²/8` for every `k`" stands, and is C01 above; its C02 (the description) is not carried: the description at this head says of this folder "new sections at the end of a layer, cited from this roadmap, with their declarations appended to each supplier's `Suggested.lean`", which states the change; its N01–N03 are N01–N03 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3(1) README | population `(1,1,0)`, 2 draws, `[0,1]`, `t = 1` | sum − 4/3 is `2/3` w.p. 1/3, `−1/3` w.p. 2/3: left `(e^{2/3} + 2e^{−1/3})/3 = 1.1269`; right `e^{1/4} = 1.2840` | holds | none |
| 5.3(1) route constant | Hoeffding's lemma at the pin, proxy `((b−a)/2)²` | per factor `exp(((b−a)²/4)·t²/2) = exp(t²(b−a)²/8)`; `|ι|` factors give the bound | holds | none |
| 5.3(1) Lean, degenerate | `κ = ι = ∅`; `ι = ∅`; `|ι| = |κ|`; `a > b` | `1 ≤ e⁰`; `1 ≤ 1`; sum constant `|κ|μ`, left `1`; `hx` unsatisfiable with `κ` nonempty | holds | N04 |
| 5.3(1) Lean, no embedding | zero measure (`|ι| > |κ|`) | `mgf = 0 ≤` bound; the embedding makes it the README's mean | holds | none |
| 5.3(2) | first-moment argument, any sign of `t` | mean over `σ` of `∑_k exp(tD_k) ≤ |K|·exp(t²|I|c/8) ≤ exp(v + t²|I|c/8)`, `c = (b−a)²`; terms positive, so each `≤` the sum | holds; `|z_k|` form holds too | C01 |
| 5.3(2) degenerate | `K = ∅`; `z_k = ∅`; `I = ∅` (Lean) | vacuous; `0 ≤ v` since `1 ≤ |K| ≤ eᵛ`; `t·(0 − 0·(0/0)) = 0 ≤ v` | holds | N04 |
| 5.3 Check 1 | `(1,0)`, one draw, `t = 1` | `cosh(1/2) = 1.12763 ≤ e^{1/8} = 1.13315`; both `1 + t²/8 + O(t⁴)` | true | none |
| 5.3 Check 2 | `|ι| = |κ|` | sum `= ∑ₖ xₖ = |κ|μ`, left side `e⁰ = 1 ≤` bound | true | none |
| 5.3 Check 3 | `I = {0,1}`, `x = 1_{0}`, `z = {0}`, `v = 0`, `t = 1` | identity: `1 − 1/2 = 1/2 > 0 + 2/8 = 1/4`; transposition: `0 − 1/2 ≤ 1/4`; `|K| = 1 ≤ e⁰` | true, tests "some" | none |
| Consumer 7.2(b⁺) of ArithmeticTensorProductFormulaPartVIII | (2) at `a = 0`, `b = 1`, `x_k` an indicator | `∑_{i∈z_k} 1[σ i ∈ x_k] = |σ⁻¹(x_k) ∩ z_k|`, `μ_k = |x_k|/|I|`, bound `v + t²|I|/8` | fits | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap (5.1 of this roadmap, Tau Ceti, Mathlib) | — | — | the statement is derived in its route from 5.1 and pinned declarations |
| ArithmeticTensorProductFormulaPartVIII 7.2 | ChernoffBoundsForBoundedSums §5.3 | yes, at this head | yes: clause (2) at `a = 0`, `b = 1` | the consumer's citation of the addition |

- Downstream use: ArithmeticTensorProductFormulaPartVIII 7.2(b⁺), 5 clauses: `I` finite nonempty → 5.3(2); `K` finite, `|K| ≤ eᵛ` → 5.3(2); sets `x_k`, `z_k ⊆ I` → indicator populations and `z_k` of 5.3(2); the count `|σ⁻¹(x_k) ∩ z_k|` → `∑_{i∈z_k} x_k(σ i)`; the bound → 5.3(2) with `(b − a)² = 1`.
- Supplier addition: 5.3 stands after 5.2 and before Layer 5's Examples, as a `###` heading with the next free id; 47 insertions, 0 deletions, no old line changed; no record line, no gap wording, no added list line; its subject (bounds for sample sums without replacement) is Layer 5's; general `[a, b]` and arbitrary populations, not the consumer's indicators.
- Library declarations opened at the pins (7): `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (`Exchangeability/PermutedPopulation.lean`; populations on `Fin n`, hence the route's enumeration), `sampleWithoutReplacement`, `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn` (`PopulationSampling/Finite.lean`); Mathlib `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (`Probability/Moments/SubGaussian.lean`), `iIndepFun.mgf_sum` (`Probability/Moments/Basic.lean`, measurable coordinates), `iIndepFun_pi` (`Probability/Independence/Basic.lean`).
- Duplication: no line of the pinned Tau Ceti that mentions `sampleWithoutReplacement` bounds a moment generating function or an exponential; Mathlib has no sampling without replacement; a search of the roadmaps on main and at the open heads for Hoeffding, Serfling, sub-Gaussian or permutation statements without replacement found none outside this roadmap.
- Record: no layer, section or item of the README at the merge base is removed or retitled; no fingerprint changes; nothing changes outside the pull request's own three folders.
- Automatic checks: all passed. `depcheck: 113 roadmaps, 509 edges, 0 problem(s)`. `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates, 14 `sorry` warnings and nothing else. The elaborated types of the two new theorems match 5.3. One-tactic probe (`simp`, `rfl`, `simp_all`, `exact?`) closes neither.
- Source locators checked: 0 in the change (5.3 cites no source; of the seeded sample only 5.3 lies in the change). For scope and wording, Bardenet–Maillard Lemma 1.1, Proposition 1.2 and Lemma 1.3 were read (BardenetMaillard15 lines 54–102), its venue (line 6) and its references to Hoeffding and Serfling (lines 1313, 1328).
- Filed text: none found.

Overlap check: read FiniteSamplingDiscrepancy, PACBayesBounds and BallsIntoBinsAndTwoChoices on main and searched EntropyMethodAndProductConcentration, RefinedMinimaxLowerBounds, HypothesisTestingExponents and RandomMatrices at their open heads for the objects of 5.3; nothing shared. The open pull request that also changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 5 passages (5.3(1), 5.3(2), the route, the Checks, the two docstrings) compared with 1 source (Bardenet–Maillard, Lemma 1.1, Proposition 1.2, Lemma 1.3), none shared beyond the formula `t²(b − a)²/8`; largest share of the README's locators Mitzenmacher–Upfal (through Upfal's slides), untouched by the change; no layer added, removed or reordered, so contents not compared.

Research link: 5.3(1) is the moment-generating-function step of Hoeffding's inequality for sampling without replacement (Hoeffding 1963, Theorem 4, as Bardenet–Maillard 2015 restate it in Lemma 1.1 and Proposition 1.2), on which Bardenet–Maillard build their Hoeffding–Serfling and Bernstein–Serfling bounds. Rests on Bardenet–Maillard as read and on the README's citation of Hoeffding (1963).

Scope: mainstream mathematics — 5.3(1) is Hoeffding's inequality without replacement in moment-generating-function form. Sources: Bardenet–Maillard, Bernoulli 21(3) (2015), Propositions 1.2, 2.2 (venue read on its reprint), and from its references Hoeffding, J. Amer. Statist. Assoc. 58 (1963) and Serfling, Ann. Statist. 2 (1974). 5.3(2) is its union-bound corollary, proved in the route.

## Not verifiable

- Hoeffding (1963), Theorem 4: no legal copy was opened; its content was read as Bardenet–Maillard restate it.
- The remarks of earlier reviews on untouched text (lines 72, 122, 322, 505 and the lean names of the Scope section found in no pinned library) were not checked again: the change does not affect them.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in BardenetMaillard15 at Setting and notations, p. 2: the source says the first index is drawn uniformly from the first `n` integers, the sample size; it should be the first `N` integers, the indices of the population; affects nothing.

## For the human reviewers

- none
