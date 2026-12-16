# FIX-DESIGN-ArithmeticTensorPrices~2

Repair of the review REV-DESIGN-ArithmeticTensorPrices (5 findings, 5 small corrections, 3 format notes). Files changed:
`packages/ArithmeticTensorPrices/design/README.md`, `packages/ArithmeticTensorPrices/design/plan.json`,
`packages/ArithmeticTensorPrices/sources.toml`. No source was fetched and no `needs-references.toml` was written.

## F01 (P2) — applied

Summary bullet "Adelic covering" now adds the two hypotheses of 2.5: 2^(ρ_v) a value of |·|_v at every finite v, and the ball equal to the ring of integers of K_v at almost all finite v. The family B_p = 1/p + ℤ_p is excluded. plan.json 2.5 already had both.

## F02 (P2) — applied

8.1 now says that on nonempty real families, w > 0, soft_w is `TauCeti.softMaximum` at β = (ln 2)/w. Its two bounds and shift law are cited from `TauCeti.sup'_le_softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div` and `Finset.log_sum_exp_eq_add_log_sum_exp_sub` (Needs, From Tau Ceti). Own: entries −∞, w = 0, monotonicity, homogeneity, associativity, mean bound. The Scope paragraph on nearby objects names it.

## F03 (P2) — applied differently

12.1 adds "Cut samples": for a cut price across Y (g ≥ 0; the review's (i) is g = 0) and every u extending |·|_v^t, soft_g of log₂ u of the flattening's elementary divisors is a sample. The route bounds divisors termwise by 10.1's perturbation clause, not by majorization. Checks added in 12.1–12.3; Summary and Scope rest on them.

## F04 (P2) — applied

9.3(b) now says that H_S, equal to F on nonzero tensors and 0 at zero tensors, is the price, and these H_S form the price system; the route's junk-value sentence became that normalisation. Pattern: the Conventions ("Junk values") state it wherever a price of Layers 8–12 is read in the sense of SpectralPointsOfPlacedTensors 4.1 or 5.1.

## F05 (P2) — applied

Second Check of 1.2: "gives 1/2, which is 3/8 from ℤ" → "gives 1/2, which is 1/2 from ℤ, more than 1/8". The plan.json test is mirrored. I recomputed the other distance-to-ℤ Checks (1.3: 1/2; 1.4: 1/2 > 1/4; 1.5: 1/3 > 1/8) and they are correct.

## Small corrections and format notes

All were applied and none is disputed:

- **C01.** GlobalFields 3.3 is dropped from the Needs of 2.3 and 2.5, from the Dependencies of Layer 2, from "Stated elsewhere and used here", from the supplier contracts (the whole `### From TauCetiRoadmap.GlobalFields` subsection) and from plan.json (prerequisites and the `suppliers` entry). It stays as a comparison in 2.3's locator and in the Scope paragraph on nearby objects. The overview sentence on suppliers no longer names it. plan.json `consumers` now maps the planned continuation's §3(d) to GlobalNumberFields Layer 6.
- **C02.** In 1.1–1.5, 3.1, 5.1–5.3, 6.1, 6.2, 7.1, 7.3, 11.1, 12.1 and 12.3, and also in 9.2 (same pattern), the specific content claims about OAI26lib folders that were not fetched now read "treats the topic, as context only". 9.2 is included because the fetched `Price/Defs.lean` holds only definitions (`FlexPrice`, `Price`, `ColdPrice`, `soft`, `IsBlock`) and no sum or movement bounds. The four citations of `Defs.lean` (8.2–8.5) were checked against the file and kept. plan.json locators are mirrored.
- **C03.** ACT's `cited_for` no longer lists 10.1, 11.2 and 11.3. A script compared every `cited_for` of `sources.toml` with the sections that name each key, and all six keys now agree.
- **C04.** The Summary bullet on ranks now opens "For integers p ≥ 2, N ≥ 1, b ≥ 0 and q ≥ 1".
- **C05.** The route of 5.3(c) now reads "0 < q′_l ≤ 2^M … (q′_l = 1 when M = 0)". The table bound 2^(C₀w)·2^(C₀w)·2^((A+C₀)w) = 2^((3C₀+A)w) still holds.
- **N01.** The label levels in 3.4 are now k (Δ_S(k), I_k, E_ab(k)); q is kept for the exponent of p^q.
- **N02.** The locator of 8.2 now reads "whose summands occupy disjoint coordinate blocks at each point of S". The plan.json locator, which shared the same eight words, was changed too.
- **N03.** In 3.2, Mathlib `Matrix.det_succ_row` is replaced by `Matrix.detRowAlternating` and `AlternatingMap.map_add_univ`. The same pattern was repaired in 11.2 (the expansion in step 4). The names were added to the Dependencies of Layers 3 and 11, to "From Mathlib" and to the plan.json prerequisites.

## Questions for the author

- **7.1 and SpectralPointsOfPlacedTensors 6.4.** It is not a need: the route uses only the exact supply of 6.1, and the first Check uses (R4) of 6.2. It was removed from 7.1's Needs, from the Dependencies of Layer 7 and from the plan.json prerequisites. 6.4 stays a supplier section through 7.2.
- **The weak form of the obstruction in 11.1.** Not changed. The predicate is a definition choice. 11.2 and 11.3 already state the stronger "decompositions exist for only finitely many n" in every case the roadmap proves, and no statement here relies on the weak form beyond them. This is left to the author.

## Checks run

- **Dependency check** (run after the last edit):

      candidate: ArithmeticTensorPrices is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
      depcheck: 38 roadmaps, 147 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The unedited README, gated as a scratch copy, gives the same 38 roadmaps and 147 edges, so the change from the review's 37/143 comes from the corpus.
- **Plan validator** (`validate_plan`): `[]`. Summary: 12 layers, 41 targets, 101 tests (was 98), 0 gaps.
- **Citation resolver** (`roadmaps resolve` on the edited README): no cross-roadmap citation and no Lean name was found missing. The resolver did not check names outside TauCetiRoadmap on this host, so I checked every new library name at the pins by hand:
  - `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div` are in `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`, namespace `TauCeti`; the lower bound needs β > 0, the upper β ≠ 0, both a nonempty index type.
  - `Finset.log_sum_exp_eq_add_log_sum_exp_sub` is in `TauCeti/Analysis/SpecialFunctions/Log/SumExp.lean` and needs a nonempty index set.
  - `Matrix.detRowAlternating` is in Mathlib `LinearAlgebra/Matrix/Determinant/Basic.lean`.
  - `AlternatingMap.map_add_univ` is in Mathlib `LinearAlgebra/Alternating/Basic.lean`.
- **`Suggested.lean`**: there is none at the design stage, so no elaboration, `#check` comparison or `#min_imports` step applies.
- **Gate failures listed in the brief**: none.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: adelic covering | K = ℚ with B_p = 1/p + ℤ_p at every p; K = ℚ with unit balls at almost all p | first family: Σ n_vρ_v = ρ_∞ ≥ 0 = log₂ 1, but no rational has a pole at every p; under the new hypotheses it is excluded (infinitely many non-unit balls); second: threshold 0, interval of half-length m meets every class mod m | true with the added hypotheses | F01 |
| Summary: ranks | q = b = 0; p = 2, N = 2, q = b = 1 | denominator q + b = 0 is now excluded by q ≥ 1; (2 − 0.7213)/2 = 0.639 ≤ 1 | true | C04 |
| 8.1 identification with the library | c = (2, 0), w = 2; c = (2, −∞), w = 2; w = 0 | ln(e^(ln 2) + e^0)/((ln 2)/2) = 2·ln 3/ln 2 = 3.170 = 2·log₂ 3; upper bound 2 + 2·log₂ 2 = 4 ≥ 3.170; with −∞ dropped soft = 2 ≤ 2 + 2·log₂ 2; w = 0: max = 2 | agree | F02 |
| 8.1 shift law from the library identity | f_i = β(c_i + t), shift βt | ln Σ e^(β(c_i+t)) = βt + ln Σ e^(βc_i), divided by β gives soft_w(c) + t | true | F02 |
| 9.3(b) normalised price system | two sites at distance ℓ; zero tensor | H_S = ℓ·log₂ rank on nonzero tensors, H_S(0) = 0, the unique system of SpectralPointsOfPlacedTensors 5.1, first Check; F(0) = −∞ ≠ 0 shows why the normalisation is needed; δ(S) = F(Δ_S(2)) = W(S) by 9.2(b) | true | F04 |
| 12.1 cut sample, value | ℚ, Y = {a}, g = 1, u = \|·\|₃, M = diag(1, 3) | u-values 1, 1/3; P_u = log₂(4/3) = 0.415 ≤ H = log₂ 2 = 1; 10.2(a) forces the same value | true | F03 |
| 12.1 cut sample, ⊗ | diag(1, 3) ⊗ diag(1, 3) = diag(1, 3, 3, 9), g = 1 | Σ u^(1/g) = 1 + 1/3 + 1/3 + 1/9 = 16/9 = (4/3)², so P_u doubles to 0.830 | additive | F03 |
| 12.1 cut sample, O_u-restriction (step 1) | diag(1, 3) with its first row scaled by 3; summed against the row (1, 1) | diag(3, 3): u-values (1/3, 1/3) ≤ (1, 1/3) termwise, P_u = log₂(2/3) = −0.585 ≤ 0.415; (1, 3): u-value 1 ≤ 1, P_u = 0 ≤ 0.415 | monotone | F03 |
| 12.1 cut sample, direct-sum law | block family e_0⊗e_0, 3·e_1⊗e_1 on {a, b} across {a}; the same members on S ⊆ Y as vectors (1, 0), (0, 3) | soft₁(0, −1.585) = log₂(4/3) = P_u(diag(1, 3)); vector (1, 3): one divisor, value max(0, −1.585) = 0 = soft₀ | true | F03 |
| 12.1 cut sample, g = 0 | any T | soft₀ = log₂ u(d₁) = log₂ of the largest entry (10.1) = entry size for u; H = 0 on nonzero T | the review's (i) | F03 |
| 12.1 non-example | ((1, 1), (1, 1)), g = 1 | entries variant: soft₁(0, 0, 0, 0) = log₂ 4 = 2 > H = 0; divisors: one divisor of u-value 1, P_u = 0 ≤ 0 | the variant is excluded | F03 |
| 12.2 Check, cut prices satisfy the product formula | T = 30 over ℚ (r = 1); diag(1, 3), t = 1, s = {3} | Σ_(p∈s) log₂\|30\|_p + log₂ 30 ≥ −log₂ 30 + log₂ 30 = 0; −0.585 + 1.661 = 1.076 ≥ 0.5 | true | F03 |
| 12.3 Check with named H and samples | T = 30, t = ε = 1, cut price | log₂\|30\|_p at 2, 3, 5: −1, −1.585, −2.322, sum −4.907 = −log₂ 30; 2 far places < 4.907 | true | F03 |
| 1.2 second Check | x = (1/2, …), test e₁ | dist(1/2, ℤ) = 1/2 > 1/8; H < 1 gives √n/2 ≤ n² < n²/H | true | F05 |
| 5.3(c) route | A = 0, all e_l ≥ 0 | M = 0, q′_l = 1 ≤ 2^0; table bound 2^((3C₀+A)w) | true | C05 |
| 7.1 without 6.4 | route for δ ≤ 0 | UP(V) ≤ cost(𝒱) from the exact supply (6.1); price k·cost ≤ (cost − δ)·k | true | question |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes (newest board text of its design) | yes | grouping into two parties gives the flattening matrix; its first Check |
| 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | real-valued prices constrained on nonzero tensors |
| 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | the value 0 at zero tensors is now supplied by H_S |
| 7.1 | SpectralPointsOfPlacedTensors 6.1, 6.2 | yes | yes | exact supply; (R1), (R3), and (R4) in the first Check |
| 2.3, 2.5 | GlobalFields 3.3 (comparison only) | yes (main) | not used | removed from Needs and contracts |

## For the maintainer

- **GlobalFields is no longer a supplier.** No other roadmap's text changes. The dependency count is unchanged (38/147, as for the unedited README).
- **New uses of existing suppliers.** 12.1 now cites SpectralPointsOfPlacedTensors 1.1 (already a supplier), and 8.1 cites four pinned Tau Ceti declarations.
- **No names other roadmaps cite changed.** This roadmap is a design that is not on main.
- **New mathematics.** The cut samples (12.1) and the 12.2 Check derived from them are new. They show that cut prices satisfy the product formula at the identity, so Layer 12 is not vacuous. The Summary sentence "no sample is constructed" and the Scope sentence were changed to match.
- **Ownership.** I checked by object with the roadmap search, on main and at the open heads:
  - The real soft maximum belongs to the library. HopfieldNetworks (main) and the open SoftmaxCrossEntropyAndAttention also cite it.
  - No roadmap has samples, or prices built from the elementary divisors of flattenings. The 39 open pull requests listed for this job were covered by the same search.
- **Untrusted text.** Nothing in the review or the sources was suspicious.
