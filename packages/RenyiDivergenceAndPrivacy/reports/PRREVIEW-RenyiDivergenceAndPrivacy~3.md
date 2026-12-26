# Review of RenyiDivergenceAndPrivacy (pull request #9237 at 8d74452)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 441 changed lines since `ef0d3d9`. Accepted: no finding. The change extends the Rényi divergence to the orders `0` and `1` and normalizes its arguments; every statement it adds or widens was recomputed on finite spaces at the orders `0` and `1` (no violation in 3000 random instances), each new locator was read in van Erven–Harremoës, and the file elaborates with `sorry` as its only warning. There are six small corrections (two of them about untouched text) and one format note, none blocking. One question of licence is left to the human reviewers.

## C01 — `renyiDiv_one` and `renyiDiv_zero` hold by unfolding the definition

As targets they ask an implementer for nothing: on a copy of `Suggested.lean`, `simp [renyiDiv]` closes both (lines 53 and 58), because for probability measures the normalizations are the measures themselves and the two branches of the definition are the two right-hand sides. The same tactic does not close `renyiDiv_smul_smul` or `renyiDiv_eq_zero_iff`.

If they are sanity checks that the definition has the intended values at the two extended orders, would you say so in their docstrings? If a statement with content is meant, the form the consumer uses is for finite measures: `renyiDiv 1 μ ν = klDiv` of the normalizations and `renyiDiv 0 μ ν = -log (ν {dμ/dν > 0} / ν univ)`.

## C02 — The conditional sentence of 1.2 about Tau Ceti's `renyiDiv` describes what the pin already contains

"If Tau Ceti's `renyiDiv` is this bare formula, change it to the definition above" (README line 138) leaves the reader to find out whether the condition holds. It does at the pin: `TauCeti.renyiDiv` in `TauCeti/InformationTheory/RenyiDivergence/Basic.lean` is the formula with the Hellinger integral alone, with no branch at `0` or `1` and no normalization, and `TauCeti.renyiDiv_eq_zero_iff` in the same file carries `α ≠ 1`.

Suggested wording: "Tau Ceti's `TauCeti.renyiDiv` (`TauCeti/InformationTheory/RenyiDivergence/Basic.lean`) is the bare formula; the definition above replaces it, and the lemmas there that hold without `α ≠ 1` lose that hypothesis (1.2–1.4, 2.2, 3.1–3.3, 4.2)."

## C03 — The routes added for the orders `0` and `1` use library lemmas that the *Needs:* lines and the supplier contracts do not name

An implementer who schedules from the *Needs:* lines does not see four inputs of the new routes. All four exist at the pins, so nothing is unowned:

- 3.1, order `1`: `InformationTheory.klDiv_comp_right_le` (`Mathlib/InformationTheory/KullbackLeibler/DataProcessing.lean`), named in the route but not on the *Needs:* line (README line 339) nor under "From Mathlib".
- 3.3, order `1`: "the chain rule for the Kullback–Leibler divergence" (line 393) is `InformationTheory.klDiv_compProd_eq_add` (`Mathlib/InformationTheory/KullbackLeibler/ChainRule.lean`) with `TauCeti.klDiv_compProd_eq_add_lintegral` (`TauCeti/InformationTheory/KullbackLeibler/ChainRule.lean`, under the same countability hypothesis as 3.3); neither is named.
- 2.2, from order `0`: Hölder's inequality, `ENNReal.lintegral_mul_le_Lp_mul_Lq`, is on the *Needs:* line of 4.1 only.
- 3.2 and 1.3 name `TauCeti.klDiv_prod_prod_eq_add` and `InformationTheory.klDiv_eq_zero_iff` on their *Needs:* lines, but "From Tau Ceti" and "From Mathlib" have no entry for them. The first is stated for finite measures with `μ' univ = ν' univ` and carries the mass factors `μ' univ` and `μ univ`, which are `1` here.

Add the names to the three *Needs:* lines and one entry each to the two contract lists.

## C04 — The pull request's description does not say that the branch revises RenyiDivergenceAndPrivacy

The description presents the branch as adding EValues and carrying "the commit of #9236", and its title names EValues alone. A reader of this pull request is not told that the carried commit changes a roadmap on `main`: the definition of `renyiDiv` (orders `0` and `1`, normalized arguments), eight sections whose requirements grow (1.2–1.4, 2.2, 3.1–3.3, 4.2), three new declarations (`renyiDiv_one`, `renyiDiv_zero`, `renyiDiv_smul_smul`) and the hypothesis `α ≠ 1` dropped from six theorems of `Suggested.lean`.

One sentence would do: "The commit of #9236 also revises RenyiDivergenceAndPrivacy on `main`: the Rényi divergence is defined at the orders `0` and `1` and on normalized finite measures, and 1.2–1.4, 2.2, 3.1–3.3 and 4.2 are strengthened accordingly."

## C05 — Untouched text: Scope and ownership (README line 561) calls StatisticalLearningTheory "an open roadmap, not on main"

StatisticalLearningTheory is on `main`, with its Layer 7 on differential privacy. "StatisticalLearningTheory, Layer 7, defines …" says what is meant without a status. For a separate pull request.

## C06 — Untouched text: the References (README line 655) place the Laplace–Gaussian example in 2.2

The example is the fourth Check of 2.1 and the Examples of Layer 2; 2.2 does not mention it. Change "2.2" to "2.1". For a separate pull request.

## N01 — Three locators still point at the simple-order statements

3.1 now covers every order but cites Theorem 1 (simple orders); the source's statement for all orders in `[0, ∞]` is Theorem 9, p. 8. In 1.3 the parenthetical "for `α ∈ (0, 1)`" (line 195) stands beside a statement for `0 ≤ α < 1`; Theorem 24 (iii) is for `α ∈ [0, 1)`. In 1.2, "p. 4, the sentence before (11)" covers `α > 1`; for `α = 1` the sentence is on p. 6, after the definition of the Kullback–Leibler divergence.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `hellingerIntegral` (text: "simple order") | `Ber(1/2)`, `Ber(1/4)` at `1/2`, `2`; `δ₀`, `δ₁` at `α = 0` | `0.96593`, `4/3`; integral `1`, bare formula `0`, order-0 value `∞` | as README | none |
| 1.2 `renyiDiv`, orders `0`, `1` | `Ber(1/2)`, `Ber(1/4)` at `0, 1/2, 1, 2, 3`; `Ber(1/2)` vs `δ₀`; `δ₀` vs `δ₁` | `0, 0.06934, 0.14384, 0.28768, 0.39925`; `0, 0.693147, ∞, ∞`; `∞` at all four orders | as README | none |
| 1.2 `renyiDiv_one`, `renyiDiv_zero` | `simp [renyiDiv]` on a copy | both close; `rfl` does not close the first | true by unfolding | C01 |
| 1.2 `renyiDiv_smul_smul` | `3·Ber(1/2)`, `0.2·Ber(1/4)` at 14 orders; `P univ ∈ {0, ∞}`; `Q univ ∈ {0, ∞}` | equal at all 14; `(c·∞)⁻¹ = 0 = ∞⁻¹`, both normalizations `0`; `{0 < d(cP)/d(dQ)}` and `{0 < dP/dQ}` agree `Q`-a.e. | holds for all measures | none |
| 1.2 normalization Check | `P = 2δ₀`, `Q = δ₀` at `0, 1/2, 1, 2` | `0, 0, 0, 0`; `klDiv P Q = 2 log 2 - 1 = 0.386294` | as README | none |
| 1.2 conditioning | `(0.4, 0.6, 0)` vs `(0.2, 0.3, 0.5)` at `0, 0.05, 0.5, 0.99, 1, 1.01, 2, 7` | `0.693147` eight times | as README | none |
| 1.3 `renyiDiv_eq_zero_iff`, `α > 0` | 3000 random pairs with zero masses, 13 positive orders incl. `1`, both directions | `D = 0` exactly when `P = Q`, 0 exceptions; at `α = 0`: `0` for `Ber(1/2)`, `Ber(1/4)` | holds; `0 < α` needed | none |
| 1.3 order `0`: `D₀ = 0 ↔ Q ≪ P` | same 3000 pairs, both directions | 0 exceptions | holds | none |
| 1.3 `renyiDiv_eq_top_iff_mutuallySingular`, `0 ≤ α < 1` | same pairs at `0, 0.05, 0.2, 0.5, 0.7, 0.9, 0.99`; `Ber(1/2)` vs `δ₀` | `∞` iff disjoint supports, 0 exceptions; `D₁ = D₂ = ∞`, `D_{1/2} = 0.693147` | holds; fails at `α ≥ 1` as README says | N01 |
| 1.4 `renyiDiv_gaussianReal`, `α ≥ 0` | `α = 0`; `α = 1`; `v = 0`, `m₀ ≠ m₁` | `Q(p > 0) = 1`, so `0 = ofReal 0`; KL `(m₀ - m₁)²/(2v)` = right side at `α = 1`; `∞` against `0` | holds; `v ≠ 0` needed | none |
| 2.1 limits (statement unchanged) | `Ber(1/2)` vs `δ₀` below `1`; value at `1` | `α log 2/(1 - α)`: `6.238, 68.622, 692.454`; `renyiDiv 1 = klDiv = ∞` | consistent with new 1.2 | none |
| 2.2 `renyiDiv_le_renyiDiv_of_le`, `0 ≤ α ≤ β` | 3000 pairs, orders `0, 0.05, …, 0.99, 1, 1.01, …, 7`; Hölder step | nondecreasing, 0 violations; `H_α ≤ Q(p > 0)^(1-α)` gives `D_α ≥ D₀` | holds | C03 |
| 3.1 `renyiDiv_comp_le`, `α ≥ 0` | 3000 pairs with random stochastic matrices, 14 orders | 0 violations, orders `0` and `1` included | holds | C03, N01 |
| 3.2 `renyiDiv_prod`, `α ≥ 0` | 3000 pairs of pairs with zero masses, 14 orders | both sides equal or both `∞`, 0 exceptions | holds | C03 |
| 3.3 `renyiDiv_compProd_le`, `α ≥ 0` | 3000 instances, 14 orders, `c = max_x D_α(κ x ‖ η x)`; order-0 route | 0 violations; `(ν ⊗ η)(density > 0) ≥ e^(-c) ν(m > 0)` | holds | C03 |
| 4.1 conversion (unchanged) | `δ = 0`, `Ber(1/2)`, `Ber(1/4)`, `α = 2` | `1/2 > e^0.28768 · 1/4 = 1/3` | `δ > 0` needed, as README | none |
| 4.2 `IsRenyiDP`, `α ≥ 0` | constant mechanism; `M D = δ_D` on `Bool` at `0, 1/2, 1, 2` | `0 ≤ 0`; `∞` at each order | definition separates the two | none |
| 4.3, 4.4 (unchanged, `α > 1`) | two Gaussian mechanisms `v = 1`; `d = 1`, `Δ = v = 1` | `α/2 + α/2 = α = α/(2 · 1/2)`; `α/2` | as README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.4, 2.1 (remark and Checks; no *Needs:* line of a changed section cites another roadmap) | MathematicalStatisticsNonparametric 1.1–1.3 | on main | yes: affinity `0.96593`, `chiSqDiv = 1/3`, `e - 1`, `klDiv = 1/2` | values compared, nothing consumed |

- Source locators checked against the text: 12 of van Erven–Harremoës (arXiv:1206.2459v2: Definitions 1–3 with the remark on Rényi's order `0` on p. 6, Example 1, Theorems 1, 3, 4, 5, 8, 9, 24, 28) and 6 of Mironov (arXiv:1702.07476v3: Definition 4, Propositions 1, 3, 7, 10, Corollary 3); all agree in number, page and content (vanErvenHarremoes lines 87, 392, 629, 697, 708, 951, 968, 1893, 1990; Mironov lines 304, 404, 492, 804, 824, 1245).
- Library declarations opened at the pin: `InformationTheory.klDiv_eq_zero_iff` (`Mathlib/InformationTheory/KullbackLeibler/Basic.lean`), `klDiv_comp_right_le` (`…/DataProcessing.lean`), `klDiv_compProd_eq_add` (`…/ChainRule.lean`), `TauCeti.klDiv_prod_prod_eq_add` and `TauCeti.klDiv_compProd_eq_add_lintegral` (`TauCeti/InformationTheory/KullbackLeibler/ChainRule.lean`), `TauCeti.renyiDiv` (`TauCeti/InformationTheory/RenyiDivergence/Basic.lean`), `TauCeti.hellingerIntegral` (`TauCeti/InformationTheory/Hellinger/Integral.lean`).
- Cross-roadmap citations resolved: FDivergencesAndStatisticalInformation (this pull request) has the section *Implementation provenance: Statlib* that 1.2 points to, and its contract "From RenyiDivergenceAndPrivacy" matches 1.1–1.3, 2.1–2.2, 3.1–3.2 here; HypothesisTestingExponents (open) cites §§1.1–3.2, all kept, with hypotheses the new statements imply.
- Record: the README at `ef0d3d9` and at the head have the same 4 layers and 13 sections; no layer, section or item is removed or renumbered. Fingerprint record: 11 editorial units read on both sides (1.1, the remark of 1.2, 2.1, 4.1, 4.3, 4.4 and the layer openings: no hypothesis or conclusion changed); 8 strengthened, each rightly.
- Dependency check: `depcheck: 163 roadmaps, 879 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef0d3d9e98b3`. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else. The elaborated types of the 18 declarations were compared with the README; none lost a binder and the generality agrees (`0 ≤ α` in 1.4, 2.2, 3.1–3.3; `0 < α` in 1.3).
- Headline theorems of the README: the values at orders `0` and `1`, positivity, the mutual-singularity criterion, the Gaussian formula, the two limits, monotonicity, data processing, additivity, the chain bound, the conversion, adaptive composition, the Gaussian mechanism; all statable at the pins and stated.
- Filed text: none found.

Overlap check: read FDivergencesAndStatisticalInformation, HypothesisTestingExponents, StatisticalLearningTheory, MathematicalStatisticsNonparametric; nothing shared. FDivergencesAndStatisticalInformation owns the limit at order `0`, continuity on `[0, 1]`, the variational formula, the exact chain rule and countable products, and this roadmap's scope hands exactly those to it; HypothesisTestingExponents consumes 1.1–3.2.

Source independence: 18 passages compared with 2 sources (12 locators of van Erven–Harremoës, 6 of Mironov, and the new routes of 1.3, 2.2, 3.1, 3.2 and 3.3 at the orders `0` and `1`), changed passages only, none shared beyond formulas; largest share van Erven–Harremoës; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The orders `0` and `1`, positivity, monotonicity, data processing and additivity on `[0, ∞)` are Theorems 3, 4, 5, 8, 9, 24 and 28 of van Erven and Harremoës (2014); Layer 4 is Mironov (2017). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — the added statements are Theorems 3–5, 8, 9, 24, 28 of van Erven–Harremoës, IEEE Transactions on Information Theory 60 (2014), DOI 10.1109/TIT.2014.2320500 as the arXiv listing gives it; the normalization of finite measures is a convention of the definition, not a new result.

## Filed text

Filed text: none found.

## Not verifiable

- That Statlib's `renyiDiv` has "the same values, for all finite measures" (README line 141): its definition was read at the cited commit; the branches at `0` and `1` agree literally, the branch for simple orders is written with another expression and was not compared on the zero measure.

## Source issues

- none

## For the human reviewers

- **Licence.** `renyiDiv_smul_smul`, `renyiDiv_one`, `renyiDiv_zero` and the branches of `renyiDiv` at `0` and `1` (`Suggested.lean` lines 44–66) agree in name and statement with `Statlib/Divergence/Renyi/Basic.lean` (Apache 2.0, © 2024 Rémy Degenne); README 1.2 says it may be copied with attribution.
