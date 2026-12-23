# Review of ArithmeticTensorProductFormulaPartVI (pull request #8020 at 29c6cc1)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The head is the one the previous review read, so its two small corrections and its format note on naming are still open; none blocks. I recomputed every layer's statements and Checks again (the potential, the packet errors, the Walsh identities, the greedy mixer and the deck, the bill estimate, the waist, cost tables, diffusion and spans, the phase weights), reread the 15 sampled sections against OAI26lib, and re-elaborated both Lean files. There are two small corrections and one format note, and one licence fact is left for the human reviewers.

## C01 — RegretMinimizationAndEquilibria still says that no roadmap on main consumes its targets

Its Downstream consumers section reads "No roadmap on main consumes these targets." Once this pull request merges, 2.5 here takes its short deck from the new §2.3 and compares it with §1.2, so a reader of the supplier who asks what a change to §2.3 would break finds no consumer. A sentence at the end of that section would repair it, for instance "ArithmeticTensorProductFormulaPartVI 2.5 uses §2.3 at ε = 1 for its short deck of mixers, and compares it with §1.2."

## C02 — The description understates the change to RegretMinimizationAndEquilibria

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes", and its validation line counts no path changed beyond the roadmap's own folder. The change outside the roadmap folder is two files: one section, §2.3 at the end of Layer 2 of that README (39 lines), and two theorems, `hedge_sum_le_mul_add` and `exists_rows_sum_le_of_bestResponse`, appended to that roadmap's `Suggested.lean` (24 lines). The text would be right as: "one new section, RegretMinimizationAndEquilibria §2.3 at the end of its Layer 2, with its two statements appended to its Suggested.lean; nothing else in that folder changes", with the validation line counting those two paths.

## N01 — `IsPseudometricClass` is ArithmeticTensorPricesPartII's `IsWireMetricClass` under another name

The structure (`Suggested.lean`, line 229) agrees field for field with `IsWireMetricClass` in ArithmeticTensorPricesPartII's `Suggested.lean`, and the two laws agree with that file's `IsBusemannConvex` and `SatisfiesCrossingInequality`. The docstring names the section it restates but not the structure; naming `IsWireMetricClass` there would let a reader match the two.

## Verified sound

| target | instances tried | README side (computed) | other side (computed) | result |
| --- | --- | --- | --- | --- |
| 1.3 potential | two-lane loop on ℤ/2; empty fabric | W = 2, Σ load = 4, n = 2, level = 3, energy = 8, V = 4, potential 6; empty: level 1 | Net.lean: level = (Σ total)/n + 1 in ℕ, V = √(n·energy): same values | holds |
| 1.4 mixedness (sample) | half-loaded pack, k = 6, 7 | per level 2^(k+u) + 2·2^(k+u−2); loss (3/2)·2^k(2^k − 1): 6048 ≤ 7168; 24384 > 16384 | Net.lean err, loss, Mixed: same sums, bound 8(k + 1)·energy | holds |
| 2.1, 2.2 Walsh sums | h = 1, f = (3, 1); Γ = 𝔽₂², H = {0, e₀} | f̂ = (4, 2); 16 + 4 = 2·10; 2·6 = 16 − 4; (c): 4·4 = 16 | 2·(4 + 4) = 16 over H^⊥; 8 over H; `TauCeti.walsh` = ∏ (−1)^(x i) on the support | holds |
| 2.4 greedy mixer | k = 2, six mixers; shear S | S∘S = id since (e_j + b)_j = 0; ℓ_(j+1)(μ′) = ℓ_j(μ)(1 + χ_w(μ(b))); Σ_w L = 3 + 2 = 5 ≤ 9 | sum of χ_w∘μ over b_j = 1 is ≤ 0 (total 0, subgroup part ≥ 0) | holds |
| 2.5 short deck (headline, sample) | k = 0; n = k = 10; n + l = 0 | N ≤ 4N; N = 11264 vs T ≥ 1024²·ln 1023/8 ≈ 9.08·10⁵; R·ln(2^(n+l) − 1) ≤ (k + 1)(n + l + 1)2^k | Deck.lean: rate 1/(2(k + 1)2^k), exp x ≤ 1 + 2x on [0, 1/2], bound rounds·4(k + 1) | holds |
| 2.6 dispersion (sample) | n = k = 1, f = (3, 1) | 26; 2·26 = 52 = 3·16 + 1·4; centred 2; 26 − 2 = 24 = 3·16/2 | Discrepancy.lean dispersion_eq, variance, best_variance: same identities, constant 4(k + 1) | holds |
| 2.7 mixed repacking (headline, sample) | k = 7 pack, coordinate 6 moved to 0 | loss 128 + 2·32 = 192 ≤ 16384, energy 256; Σ_ρ vol² ≤ 2·load² gives 8(k + 1)·energy | Score.lean score, bank, mixed_pack use only the deck bound; elaborated type has no n = h + k | holds |
| 3.5 quotes (sample) | two sites, caps 1 and 1/2; zero demand | quote iff x ≥ 1, x ≥ 1/2; all x ≥ 0 | Technique.lean Quote: 0 ≤ x and every price within caps; Fair with ε·mass + A·counter + B | holds |
| 3.8 soundness, strategies (sample) | clause by clause | valid on every good fabric; C·Σκ + C(tax + 1)·#(B × Y × 𝔽₂^k); #D_0 ≥ 6; 1/4 at last | Technique.lean Sound, ratio, nextPhase, Strategy, Technique (n > 0, no flat): same | holds |
| 4.1 bills (sample) | δ(0), δ(10), δ(20); α at #S = 4, A = 2 | 8.485, 0.8795, 0.0380; α = 20; nine fields | Bill.lean rate 99999/100000, epsilon 10⁻⁶, power, drift, Busy, Bill (nine fields), packet_vol | holds |
| 4.2, 4.3(ii) certificates (headline) | r = 0, 1 | Σ drift² ≤ 9(k + 1)·energy; N·Σ drift² ≤ (δV)²; √2·8(2W + n) + √2·δV ≤ 16(2W + n) + 2δV; 100·8 = 800 | c_W = a(q₀ + 1601r + 2ε₀) + 32bαr, c_V, c_n reassembled from steps 4 and 6: equal to 4.1 | holds |
| 5.1 fair motions (sample) | #s = 16, μ = (3, 1); caps of o, (∗, e), (e, ∗) | labels 2 + 1 = 3 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; four 1-labels: 2 > 0; caps 1/2, 1/2, 1 | Shrink.lean place, cap; Motion.lean FairMotion (few, enough), exists_motion under 8·#D ≤ #s | holds |
| 5.2(e) waist (headline, sample) | Euclidean lens; ℓ∞ square; zero class | 0.00049975 ≤ 0.0025, 0.75049975 ≤ 0.81, 1/20 + 9/10 = 0.95; lens 0.8663; ℓ∞: d(c, y) = 1 | Discount.lean waist: same constants, d_mid, 1/20, 9/10; CN from PartII §4.5(f) at t = 1/2 | holds |
| 5.3 cost tables | far and not far | 0.999 ≤ 0.99992; 1 ≤ 0.99992 + 0.01; 0.99 + 0.01 = 1; (#s/2)ϱ ≥ (#s/8)ϱ ≥ #s(1 − q₀) − (#s/8)w(d) | Motion.lean Cost: bonus, stationary 1 − 8(1 − rate) + w; Discount.lean discount | holds |
| 5.4, 5.5 shrink (sample 5.4) | #D = 1, 6 | G = 16, 16 directions, α = 8(1 + 2c); G = 384, 2401, 343(1 + 2c); N·2^k = n | ShrinkMove.lean quoted (rate·ow + #D·#H_u·drift), exists_series (size #D·2^b, u = k − b) | holds |
| 6.1 meshes | 𝔽₂^e; path on 25 points | (M − 1)/M < 3; (M − 1)² > M; 2·(1 + … + 12)/25 = 6.24 > 3 | Mesh.lean Mesh (involutive steps, walk, centre ≤ 3), Bundle.lean Batch (2 ≤ M), Room 16g² ≤ M | holds |
| 6.2, 6.3 spans | k = 3; one base | cut 3, 3, 1, 0; P_j = 2s(1 − 2^−(j+1)); P_k(ν) ≤ 2g(P_k + 1/2); count ≤ 5·#live ≤ 8·#live; 8g² + M/4 ≤ 3M/4 | maximality gives 2^(k−span) < 2P_k and 2^(−c) < Mπ/(8·2^k) | holds |
| 6.5 refresh series (sample) | #D = 6 | 16·13² = 2704; 2^11 = 2048 < 2704 ≤ 4096; (16Ξ/M + drift)·3M = 48Ξ + 3M·drift | RefreshMove.lean billing (surcharge 3·M, cost 1 + 1 ≤ 2·1), exists_series for every k | holds |
| 7.1 mesh hypothesis (sample) | zero class; translation meshes | zero class: path on 2^r points, d = 2, 2^r = max(2, 2)^r; translation meshes fail at r ≥ 2 | Mesh.lean MeshAPI: d^r ≤ 2^e with e ≥ start; with start = r this gives max(2, d)^r ≤ M | holds |
| 7.2 sizes (sample) | d = 2 | #D₀ = 8, size₀ = 144 ≤ 1024; #D₁ = 6561, size₁ = 104992 ≤ 144⁴ = 429981696 | Strategy.lean dirs, size, growth, size_le, batch_exists at r = 20·4^i | holds |
| 7.3 phase weights (sample) | shrink and refresh phases | 1.000001·0.999992 = 0.999992999992; 1.00001 gives 1.00000199992; 1601.999992 + 32 ≤ 1634 ≤ 2500; 3β_(i+1)α_i < β_i | Strategy.lean rise, coeff (1/(amp + 1), /(3·amp + 1)), weight, step under 10000 ≤ rise^last | holds |
| 7.4(iv) strategies (headline, sample) | zero class; order of choices | last > 9.2103/9.999995·10⁻⁷ ≈ 9.21·10⁶; #D₀ = 6 + d ≥ 6 | Strategy.lean instance: last, batch, series, weights, one k by eventually_all | holds |
| RME §2.3 (supplier addition; C01) | ε = 1, 2; n = 1; N = 0 | e ≤ 3; e² ≈ 7.389 > 7; (1 + ε)vN + εvN = (1 + 2ε)vN; 1024·ln 1023 ≈ 7097 | W_(t+1) ≤ W_t(1 + (1 + ε)η⟨p, u⟩); RME §1.2 weights exp(+ηS); N = 0 forces one column, 0 ≤ 0 | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes (open head 571f6d5) | yes | the two laws; the four class properties; step 2 of its route gives CN |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head 571f6d5) | yes | (a) laws, (c) compactness and insertion with two left inverses |
| Conventions, 3.5, 5.2, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head 031ad26) | yes | (a) d_p a pseudometric; API: pull-backs and multiples |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head 031ad26) | yes | route step 1: 𝒞_K is a class, for every field K |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head 06f62f9) | yes | clause (f), CN at fraction t for classes, cited there from PartIII §6.1(a), which states it at 23a8442 |
| 5.2 | CATZeroSpaces §1.1 | yes (main) | yes | the CN inequality at a midpoint |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | characters, expansion, Plancherel, normalised convolution with product coefficients |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: transform of the indicator of U is #U times that of U^⊥ |
| 2.5 | RegretMinimizationAndEquilibria §2.3 | yes (this branch) | yes | rows against best responses, used at ε = 1 |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | additive bound, comparison only |
| RME 2.3 | RegretMinimizationAndEquilibria §§1.1, 1.2 | yes (main) | yes | `hedge` with weights exp(η·S), payoff convention |

- Source locators: the 15 sampled sections against 14 OAI26lib files at 25d68c0 (Net, Deck, Discrepancy, Score, Technique, Bill, Shrink, Motion, Discount, ShrinkMove, RefreshMove, Bundle, Strategy, Euc/Mesh); ATG Lemma 10.1 at printed p. 39. All found as stated.
- Library declarations read at the pins: `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` (BooleanCube/Walsh.lean), `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance` (Plancherel.lean), `Submodule.sum_addChar_dotProduct` (Coding/CharacterSum.lean); 14 Mathlib names of the two READMEs pass `#check`.
- Cross-roadmap citations resolved: 11 (table above). The dependency check reports "83 roadmaps, 330 edges, 0 problem(s)"; the section check reports 0 findings, reading ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII at their open heads.
- Elaboration: `Suggested.lean` gives three `sorry` warnings (lines 172, 192, 252) and nothing else; the supplier's `Suggested.lean` with the addition gives `sorry` warnings only. `#check` of the three theorems matches the README statements, no binder lost. None of the three closes with `simp`, `rfl` or `infer_instance`.
- Vacuity probe: the family of zero functions satisfies `IsPseudometricClass` (proved in a scratch file, seven fields), so the waist's hypothesis is inhabited, as 7.1 says.
- Filed text: 13 sections compared (the scope, status, owned-elsewhere and notation paragraphs and §§1–12 of board issue 40867); departures: none. §1 is carried as (M) in 7.1 with its route in the Remark there and its statement named as ArithmeticTensorProductFormulaPartVII's, the status as filed; the mesh, filed as Part V's, is defined here in 6.1 because Part V is later in the merge order; §6(e), (f), (h), (j), §7 and §8 keep the filed price case beside the form for every class.
- Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII (open) and ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy (main); nothing shared. The class of pseudometrics is ArithmeticTensorPricesPartII §6.2's and is cited. A search of the open heads and main for fabrics, mixers, packet errors, the centre property, fair motions and best responses finds no other owner. The board package of ArithmeticTensorProductFormulaPartIV also adds a RegretMinimizationAndEquilibria §2.3 (balanced splits); the second to merge renumbers its addition and its citations.
- Earlier review at this head: no findings; its C01 and C02 are raised again above, its note on the naming is N01, and its note on the supplier's Layer 2 Dependencies paragraph is withdrawn (a line there changes the fingerprint of every section of that layer).

Downstream use: 7.4(iv′), under (M) every cost has a strategy for 𝒞_ℚ, 8 clauses: 𝒞_ℚ a class → PlanarPricesInPositiveCharacteristic §4.2 step 1; (M) → 7.1 with 6.1; cost → 3.1; strategy and soundness → 3.8(d), (e) on 1.3, 1.4, 3.3–3.7; room → 7.2(ii); series → 5.5(j), 6.5(vii); phase soundness → 7.3(iii) through 4.3(iii); one pack size → Mathlib `Filter.eventually_all`. Not statable at the pins (dual-test prices); the module docstring says so.

Downstream use: 2.7(v) with 2.5(iii), 7 clauses: fabric → 1.2 `LaneFabric`; mixer → 2.3 `LaneMixer`; deck → 2.5 `IsMixerDeck`; its existence → RegretMinimizationAndEquilibria §2.3 with 2.4; bank → 2.7 `LaneMixer.bank`; repacking → 1.5 `LaneFabric.repack`; mixed → 1.4 `LaneFabric.IsMixed`. Stated in Lean; elaborates.

Downstream use: 4.3(ii), a move with a bill on every good fabric is sound, 6 clauses: move → 3.4; bill → 4.1 on 3.3, 3.5, 3.7; rates, δ and α → 4.1; quality → 4.3; soundness → 3.8(d); the constant → Mathlib `exists_nat_ge`. Not statable at the pins (the carriers of Layer 3); the module docstring names it.

Source independence: 10 passages compared with 2 sources (OAI26lib docstrings of Net, Technique, Deck, Discrepancy, Score, Bill, Motion, Discount and Strategy; ATG Lemma 10.1), none shared: the longest common run is four words, in the order of choices of 7.4 against Strategy.lean, a list the argument forces. OAI26 was not compared again this round. Largest share OAI26lib, about 75 of about 97 locators; contents compared with OAI26lib's Press folder: independent, a library having no expository order, and the layer order being the one the Needs lines force (3.8 on 1.3–1.4, 4.1 on Layer 3, 5.5 and 6.5 on 4.3, 7.3 on 5.5 and 6.5).

Research link: Layers 4–7 restate, for every class of pseudometrics, the geometric half of the compression lemma of OpenAI's 2026 manuscripts (ATG Lemma 10.1, on OAI26 Theorems 12.1 and 13.1), used in ATG Section 11 toward flats over ℚ. Layer 2 combines Walsh analysis with multiplicative weights (Freund–Schapire 1997). This rests on README Layer 8 and ATG Section 10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): certificates, waist, strategies and mixers are OAI26lib's (openai/math, unrefereed Lean: Rates, Discount, Strategy, Deck, Score), which meets the published, personal and importance tests. Field: mathematics (Fourier analysis over 𝔽₂, metric geometry). Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- The OAI26lib files of the locators outside the seeded sample (Lane, Facts, Pack, Walsh, Greedy, Pattern, Stencil, Fee, Energy, Rates, ShrinkRoutes, Diffuse, Probe, Refresh, RefreshRoutes, Sale, Protocol, Result, Tune, Iteration, Compressed, Finale, FeedbackAPI, Euc/Frame, Euc/MeshProof, Euc/Tools, T/Exact/Laws, Flats/Proof, TensorPrice/Basic, Cube/Geodesic) were not opened this round; the statements they carry were recomputed from the README's routes.
- The printed pages of the OAI26 locators of 8.1 and of the ATG locators other than Lemma 10.1 were not reread this round.
- The CN inequality for classes, which the waist uses, is step 2 of the route of ArithmeticTensorPricesPartII §6.2, stated in ArithmeticTensorProductFormulaPartIII §6.1(a). The route was read, not re-derived.
- `TauCeti.expect_mul_eq_sum_walshCoeff` and `Submodule.sum_addChar_dotProduct` were read in the pinned sources; their modules are not built on this machine, so they were not passed through `#check`.

## Source issues

- none

## For the human reviewers

- Licence: the definitions in `Suggested.lean` (`LaneFabric.vol`, `rate`, `energy`, `packetError`, `loss`, `IsMixed`, `LaneMixer`, `packScore`, `LaneMixer.bank`) follow OAI26lib's Press/Net, Lane and Score files (openai/math at 25d68c0, Apache-2.0) in structure, with renamed declarations and binders.
