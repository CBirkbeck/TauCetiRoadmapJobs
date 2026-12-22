# Review of ArithmeticTensorProductFormulaPartVI (pull request #8020 at 29c6cc1)
**Verdict:** accepted

**Summary.** Accepted, with no finding. I recomputed the seeded sample, the four headline theorems (certificates, the waist, strategies from meshes, the mixer deck with the mixed repacking) and the supplier section RegretMinimizationAndEquilibria §2.3, and they hold. Every sampled OAI26lib, ATG and OAI26 locator is where the README puts it, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (the supplier's list of consumers, and how the description accounts for the supplier change) and two format notes; none of them blocks. One licence fact is left for the human reviewers.

## C01 — RegretMinimizationAndEquilibria still says that no roadmap on main consumes its targets

Its Downstream consumers section opens "No roadmap on main consumes these targets." That becomes false when this pull request merges: 2.5 here takes its short deck from the new §2.3 and compares it with the additive bound of §1.2. A reader of the supplier who wants to know what a change to §2.3 would break finds no consumer listed. The supplier's own lists may take a sentence at their end. Append one, for instance "ArithmeticTensorProductFormulaPartVI 2.5 uses §2.3 at ε = 1 for its short deck of mixers, and compares it with §1.2."

## C02 — The description understates the change to RegretMinimizationAndEquilibria

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". The change is one section, §2.3 at the end of Layer 2 of that README. The supplier's `Suggested.lean` also gains two theorems, `hedge_sum_le_mul_add` and `exists_rows_sum_le_of_bestResponse`, appended after its namespace. The text would be right as: "one new section, RegretMinimizationAndEquilibria §2.3 at the end of its Layer 2, with its two statements appended to its Suggested.lean; nothing else in that folder changes."

## N01 — `IsPseudometricClass` is ArithmeticTensorPricesPartII's `IsWireMetricClass` under another name

The structure (`Suggested.lean`, line 229) matches `IsWireMetricClass` in ArithmeticTensorPricesPartII's `Suggested.lean` field for field, and `IsBusemannConvex` and `SatisfiesCrossingInequality` match that file's definitions word for word. A reader could match the two more easily if this file used the supplier's name, or if the docstring said which structure it restates.

## N02 — RegretMinimizationAndEquilibria's Layer 2 Dependencies paragraph does not mention 2.3

It covers 2.1 and 2.2 only. One sentence at its end would complete it: "2.3 uses 1.1 and 1.2."

## Verified sound

| target | instances tried | README side (computed) | other side (computed) | result |
| --- | --- | --- | --- | --- |
| 1.3 potential | two-lane loop on ℤ/2, widths 1; empty fabric | W = 2, Σ load = 4, n = 2, level = 3, energy = 8, V = 4, potential(1, 1) = 6; empty: level = 1 | OAI26lib Net.lean (ℕ division, ⌊a/0⌋ = 0, V = √(n·energy)): same values | holds |
| 1.4 mixedness | half-loaded pack, Y = 0, k = 6 and 7 | loss = (3/2)·2^k(2^k − 1): 6048 ≤ 7168; 24384 > 16384; energy 2^(k+1) | Net.lean err, loss, Mixed: per level 2^(k+u) for ∗, 2^(k+u−2) per port | holds |
| 2.2 coset sums | Γ = 𝔽₂², H = {0, e₀}, f = 1_H; H = 0 and H = Γ | left side 4·(4 + 0) = 16; H = 0 gives Plancherel, H = Γ gives (Σf)² = f̂(0)² | right side 2·(4 + 4) = 16 over H^⊥ = {0, e₁}; 8 if summed over H | holds |
| 2.3 mixers | n = k = 1; n ≠ h + k | only the identity; L(·, 1) = 1 + 0 = 1, L(·, 0) = 3; none when 2^(h+l+k) ≠ 2^(n+l) | Lane.lean Mix, Mix.nonempty; Greedy.lean bounds ℓ_u by 2^k, README's 2^u sharper and true | holds |
| 2.5 short deck (headline) | k = 0; n = k = 10; RME §2.3 at ε = 1 | N ≤ 4N; N = 11264; Hedge needs T ≥ 1024²·ln 1023/8 ≈ 9.08·10⁵ | R·ln #cols ≤ vN iff ln(2^(n+l) − 1) ≤ n + l + 1; Deck.lean short_deck: same bound | holds |
| 2.6 dispersion | n = k = 1, μ = id, f = (3, 1) | dispersion 26; 2·26 = 52 = 3·16 + 1·4; centred 2; 26 − 2 = 24 = 3·16/2 | Discrepancy.lean dispersion_eq, best_variance; Score.lean diff: same identities | holds |
| 2.7 mixed repacking (headline) | k = 7 pack repacked by a coordinate swap; n ≠ h + k | loss 128 + 2·32 = 192 ≤ 16384, energy 256; Lean statement vacuous only when no mixer exists | Score.lean mixed_pack uses only the deck's penalty bound, so every deck serves | holds |
| 3.3 validity | clause by clause | partition; good frames; bijective pulls; hosting with in/out shift, supply shift, distinct sources | Pattern.lean Valid and Hosted: the same four fields | holds |
| 3.4 stencils | clause by clause | window (means, pack shifts, level); local data; walks; index h read as b_h with shift y_h | Stencil.lean Window, Local, loc, window, assemble, pattern; Technique.lean Move | holds |
| 5.1 fair motions | caps of 𝔐_D; #s = 16, μ = (3, 1) | caps 1/2, 1/2, 1; labels ⌈1.5⌉ + ⌈0.5⌉ = 3 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; four 1-labels: 2 > 0 | Shrink.lean place, cap; Motion.lean FairMotion, exists_motion under 8·#D ≤ #s | holds |
| 5.3 cost tables | the constants | 8(1 − q₀) = 8·10⁻⁵; not far: c < 0.999 ≤ 0.99992; far: 0.99 + 0.01 = 1 | Motion.lean Cost (stationary bound 1 − 8(1 − rate) + w), segment, match_price; Discount.lean discount | holds |
| 6.2 diffusion and cuts | k = 3; a single base | cut(0) = 3, cut(1) = 3, cut(3) = 1, cut(9) = 0; P_j = 2s(1 − 2^−(j+1)), steps s/2^(j+1) | Diffuse.lean cut = findGreatest, tail, nearby, total_P, span_ratio (8g), span_count (8) | holds |
| 6.4 refresh pattern | the constant 100 | (16Ξ/M + drift)·3M = 48Ξ + 3M·drift ≤ q₀·out + 3M·drift + 100Ξ | RefreshMove.lean cap, hub (16·2^k·level/M + drift), quoted (100·xscale) | holds |
| 7.2 sizes and room | d = 2 | #D₀ = 8, size₀ = 144 ≤ 2^10; #D₁ = 6561, size₁ = 104992 ≤ 144⁴ = 429981696 ≤ 2^40 | Strategy.lean dirs, size_le, batch_exists at r = 20·4^i; 16(2x + 1)² ≤ 256(x + 1)² | holds |
| 8.1 manuscript locators | printed pages | ATG Lemma 10.1 p. 39, §10.3 p. 41, cube exclusion p. 42, §10.4 p. 44, Lemma 11.1 p. 51, §15.3 p. 71 | OAI26 Def. 11.1 p. 54, Prop. 11.2 p. 55, Thm 12.1 p. 59, Lemma 12.2 p. 61, 13.1–13.2 p. 63, 13.3 p. 68 | holds |
| 4.3(ii) certificates (headline) | r = 0 and 1; k = 0, 10, 20 | c_W = 0.999992a; refresh c_W = 1601.999992a + 32bα; δ ≈ 8.485, 0.8795, 0.0380 | Rates.lean wRate, vRate, nRate, Quality.sound; Bill.lean: nine fields as in 4.1 | holds |
| 5.2(e) waist (headline) | Euclidean lens; ℓ∞ square; arithmetic | lens radius √(1 − 0.4995²) ≈ 0.8663; ℓ∞ gives d(c, y) = 1 > 0.99; 0.00049975 ≤ 0.0025, 0.75049975 ≤ 0.81 | Discount.lean waist for prices; CN from ArithmeticTensorProductFormulaPartII §4.5(f); class fields as ArithmeticTensorPricesPartII's | holds |
| 7.4(iv) strategies (headline) | rise; refresh phase; zero class | last > 9.21·10⁶; 1.000001·0.999992 = 0.999992999992 < 1; 1633.999992 ≤ 2500; zero class: path on 2^r points, d = 2 | Strategy.lean rise, weight, step (10000 ≤ rise^last), the instance's order of choices | holds |
| RME §2.3 (supplier addition; C01, N02) | ε = 1 and 2; n = 1; \|κ\| = 1023 | e ≤ 3; e² ≈ 7.389 > 7; S ≤ (1 + ε)S; N ≥ 1024·ln 1023 ≈ 7097 | W_(t+1) ≤ W_t·exp((1 + ε)η⟨p, u⟩), weights exp(+ηS) as RME's `hedge`; (R/ε)ln\|κ\| ≤ εvN | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes (open head) | yes | the two laws; the class hypotheses, which the zero class meets |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | (a) laws, (c) compactness and insertion |
| Conventions, 3.5, 5.2, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) pseudometric; API: pull-backs and multiples |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes | route step 1: 𝒞_K is a class |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head) | yes | clause (f): CN for classes at fraction t, cited from PartIII §6.1(a), T2 |
| 5.2 | CATZeroSpaces §1.1 | yes (main) | yes | CN at a midpoint; names the inequality |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | Walsh characters, coefficients, Plancherel, convolution coefficients as products |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | transform of 1_U is #U·1_(U^⊥); ψ(1) − 1 = −2 is a unit of ℝ |
| 2.5 | RegretMinimizationAndEquilibria §2.3 | yes (this branch) | yes | rows against best responses at ε = 1 |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | additive regret Δ·√(T·log n/2), comparison only |
| RME 2.3 | RegretMinimizationAndEquilibria §§1.1, 1.2 | yes (main) | yes | `hedge` with weights exp(+η·S) |

- Source locators: the seeded sample's OAI26lib locators against 26 files of openai/math at 25d68c0 (Net, Facts, Lane, Greedy, Deck, Discrepancy, Score, Pack, Pattern, Stencil, Technique, Fee, Walsh, Geo/Shrink, Motion, Discount, Diffuse, Refresh, RefreshMove, Strategy, Bill, Rates, ShrinkMove, Bundle, Euc/Mesh, Euc/Tools); 6 ATG and 7 OAI26 locators at printed pages, ATG [32] being OAI26. All found as stated.
- Library declarations opened at the pins: `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` (BooleanCube/Walsh.lean), `TauCeti.expect_mul_eq_sum_walshCoeff` and `TauCeti.variance` (Plancherel.lean), `Submodule.sum_addChar_dotProduct` (Coding/CharacterSum.lean), `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean); 14 more Mathlib names of the README pass `#check`.
- Cross-roadmap citations resolved: 11 (table above). The resolver's single lead, `LaneFabric.packetError`, is declared in `Suggested.lean`.
- Automatic checks: all passed at this head. I reran the dependency check ("83 roadmaps, 328 edges, 0 problem(s)") and the section check (0 findings, against the heads #6991, #7654, #7877). Nothing changes outside the folder except the supplier addition.
- Elaboration: `Suggested.lean`: three `sorry` warnings (lines 172, 192, 252), nothing else. `#check` of the three theorems from the built module matches the README statements, with no lost binders. The supplier's `Suggested.lean` with the addition: `sorry` warnings only.
- Filed text: 13 sections compared (scope, statuses, owned-elsewhere and notation paragraphs and §§1–12 of board issue 40867); departures: none. §1's statement is carried as the citation the filed status names (route in Part VII, whose form (ii) it is), in the Remark of 7.1, with (M) at 7.1. Stating it here would need Part IV, which is later in the merge order. The filed "variance" is the centred dispersion of 2.6.
- Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII (open) and ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy (main). Nothing is shared; the class of pseudometrics is ArithmeticTensorPricesPartII §6.2's and is cited. ArithmeticTensorProductFormulaPartIV's board design also plans a RegretMinimizationAndEquilibria §2.3; the second to merge renumbers its addition and its citations.
- Ownership against open pull requests: searched the open heads and main for fabrics, mixers, packet errors, the waist, meshes, fair motions and multiplicative weights. No other roadmap owns them; §2.3 of RegretMinimizationAndEquilibria is new on this branch.

Downstream use: 7.4(iv′), under (M) every cost has a strategy for 𝒞_ℚ (cited by ArithmeticTensorProductFormulaPartVII's board design at §§3.8, 7.1, 7.4), 8 clauses: 𝒞_ℚ a class → PlanarPricesInPositiveCharacteristic §4.2 step 1; (M) → 7.1 with 6.1; cost → 3.1; strategy and soundness → 3.8(d), (e) on 1.3, 1.4, 3.3–3.7; room → 7.2(ii); series → 5.5(j), 6.5(vii); phase soundness → 7.3(iii) through 4.3(iii); one pack size → Mathlib `Filter.eventually_all`.

Downstream use: 2.7(v) with 2.5(iii), 7 clauses: fabric → 1.2 `LaneFabric`; mixer → 2.3 `LaneMixer`; deck → 2.5 `IsMixerDeck`; its existence → RegretMinimizationAndEquilibria §2.3 `exists_rows_sum_le_of_bestResponse` (rows the mixers, columns the nonzero characters) with 2.4; bank → 2.7 `LaneMixer.bank`; repacking → 1.5 `LaneFabric.repack`; mixed → 1.4 `LaneFabric.IsMixed`. Stated in Lean; elaborates.

Downstream use: 4.3(ii), a move with a bill on every good fabric is sound, 6 clauses: move → 3.4; bill → 4.1 on 3.3, 3.5, 3.7; rates, δ and α → 4.1; quality → 4.3; soundness → 3.8(d); the constant → Mathlib `exists_nat_ge`. Not statable at the pins (some forty carriers); the module docstring names it.

Source independence: 9 passages compared with 3 sources (OAI26lib docstrings of Net, Pattern, Stencil, Motion, Diffuse and Deck; ATG Lemma 10.1 and Section 10.4; OAI26 Lemma 12.2). None is shared beyond one technical phrase: README 8.1 and ATG line 1953 share "network(s) of tasks with the same open bits", 7 words. The largest share is OAI26lib, about 75 of about 97 locators. Contents compared with OAI26lib's Press folder: independent. A library has no expository order; the layer order is the one the Needs lines force (3.8 on 1.3–1.4, 4.1 on Layer 3, 5.5 and 6.5 on 4.3, 7.3 on 5.5 and 6.5), and the mixers sit in Layer 2, not last as in the filed text.

Research link: Layers 4–7 restate, for every class of pseudometrics, the geometric half of the compression lemma of OpenAI's 2026 manuscripts (ATG Lemma 10.1, on OAI26 Theorems 12.1 and 13.1), used in ATG Section 11 toward flats over ℚ. Layer 2 combines Walsh analysis (O'Donnell 2014) with multiplicative weights (Freund–Schapire 1999). This rests on README Layer 8 and ATG Section 10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): certificates, waist, strategies and mixers are OAI26lib's (openai/math, unrefereed Lean: Rates, Discount, Strategy, Deck, Score), which meets the published, personal and importance tests. Field: mathematics (Fourier analysis over 𝔽₂, metric geometry). Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- The OAI26lib files of the locators outside the seeded sample (Sale, Protocol, Result, Tune, Iteration, Compressed, Finale, FeedbackAPI, Euc/Frame, Euc/MeshProof, T/Exact/Laws, Flats/Proof, TensorPrice/Basic, Cube/Geodesic, Energy, Probe, ShrinkRoutes, RefreshRoutes) were not opened.
- The CN inequality for classes, which the waist uses, is T2 in ArithmeticTensorProductFormulaPartIII §6.1(a). Its proof (step 2 of ArithmeticTensorPricesPartII §6.2) was read, not re-derived.

## Source issues

- none

## For the human reviewers

- Licence: the definitions in `Suggested.lean` (`LaneFabric.vol`, `rate`, `energy`, `packetError`, `loss`, `IsMixed`, `repack`, `LaneMixer`, `packScore`, `LaneMixer.bank`) follow OAI26lib's Press/Net, Pack, Lane and Score files (openai/math at 25d68c0, Apache-2.0) in structure, with renamed declarations and binders.
