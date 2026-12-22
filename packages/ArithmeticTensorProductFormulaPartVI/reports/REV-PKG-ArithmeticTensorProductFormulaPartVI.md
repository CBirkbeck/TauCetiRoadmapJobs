<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43142#issuecomment-7963364850 -->
Review (claude) of c2423ce

Verdict: accepted

**Source independence:** 34 passages compared with 3 sources (the 15 sampled sections against the files of OAI26lib at their locators; 8.1 and the 17 lines of 8.2 against ATG Lemma 10.1 and Sections 10.3–10.4; line 2 of 8.2 against OAI26 Lemma 12.2), none shared beyond what the mathematics forces (the longest common run is the eight words naming a network of tasks with the same open bits, ATG Lemma 10.1); largest share OAI26lib, all 37 locator lines of Layers 1–7; contents compared with OAI26lib's folder Press: independent (a library has no chapter order; the layers regroup its files by subject, the mixers stand in Layer 2 because they need Layer 1 only, and the order inside Layers 2, 4, 5 and 6 is forced by the dependency lines named under Completeness).

**Research link:** Layers 1–7 restate, for classes of pseudometrics, the geometric half of the compression argument of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read as text at commit 25d68c0), which carries all four headline targets and the central notions. The field is mathematics (combinatorics of port graphs, harmonic analysis on 𝔽₂-vector spaces, metric geometry of classes of pseudometrics).

**Summary.** The package is accepted: I found no false statement, no unsupported citation, no departure from the filed text and no defect of the Lean file, which elaborates with `sorry` as its only warning. The fifteen sampled sections agree with the formal library at their locators, every supplier section cited exists where it is cited and states what is used, and the unit added to RegretMinimizationAndEquilibria is true, general and elaborates on top of that roadmap's file. There are three small corrections and one format note, none blocking; the port applies them.

**Source independence:** 34 passages compared with 3 sources (the 15 sampled sections against the files of OAI26lib at their locators; 8.1 and the 17 lines of 8.2 against ATG Lemma 10.1 and Sections 10.3–10.4; line 2 of 8.2 against OAI26 Lemma 12.2), none shared beyond what the mathematics forces (the longest common run is the eight words naming a network of tasks with the same open bits, ATG Lemma 10.1); largest share OAI26lib, all 37 locator lines of Layers 1–7; contents compared with OAI26lib's folder Press: independent (a library has no chapter order; the layers regroup its files by subject, the mixers stand in Layer 2 because they need Layer 1 only, and the order inside Layers 2, 4, 5 and 6 is forced by the dependency lines named under Completeness).

**Research link:** Layers 1–7 restate, for classes of pseudometrics, the geometric half of the compression argument of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read as text at commit 25d68c0), which carries all four headline targets and the central notions. The field is mathematics (combinatorics of port graphs, harmonic analysis on 𝔽₂-vector spaces, metric geometry of classes of pseudometrics).

## C01 — The `*Needs:*` line of 2.5 names a whole layer and a description where one section is used

A reader who schedules from the line sees all of Layer 2 of RegretMinimizationAndEquilibria as the prerequisite of the short deck, while the route, the Status line, the Dependencies paragraph of Layer 2 and the supplier contract of the same README all cite §2.3. I checked the reason given for the wording: on main, Layer 2 of RegretMinimizationAndEquilibria ends at `### 2.2 No-regret self-play` and its README mentions no 2.3, so the section exists only once this package's unit is applied, and the section check, which reads the supplier as it is on main, passes with the layer form (output below).

Once the unit is on main, the line reads `RegretMinimizationAndEquilibria §2.3`, as every other place of the README already does.

## C02 — Three `*Needs:*` lines leave out a section that the statement or the route of their own section uses by name

The line of 2.7 lists §§1.3, 1.4, 1.5, 2.6, and the statement (v) is about a mixer (2.3) and a deck (2.5); the line of 6.4 lists §§1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.3, and the route of (v) takes "the subpack with c = 2^k, by (ii)", which is 6.2(ii), while the pattern is built on span(b) of 6.2; the line of 7.4 lists §§3.8, 7.1, 7.2, 7.3, and its route says "5.5(j) and 6.5(vii) give the series". In each case the missing section is needed by a listed one (2.6 needs 2.3 and 2.5, 6.3 needs 6.2, 7.3 needs 5.5 and 6.5), so nothing is scheduled too early; but an implementer who reads the line as the list of what the section rests on is one step short.

Add §§2.3 and 2.5 to the line of 2.7, §6.2 to the line of 6.4, and §§5.5 and 6.5 to the line of 7.4, with the same additions in the three Dependencies paragraphs.

## C03 — A second part of the family plans the same new section of RegretMinimizationAndEquilibria

The design of ArithmeticTensorProductFormulaPartIV on the board plans "multiplicative weights against best responses with balanced splits, RegretMinimizationAndEquilibria §2.3", with the rule of its 9.2 as part (b), while this package adds §2.3 with the multiplicative bound of Hedge and the rows against best responses. The second to merge renumbers its addition and its citations.

## N01 — In the routes of 6.3, 6.4 and 6.5 the bare labels (i), (ii), (iii) are clauses of 6.2 and 6.3, not of the section they stand in

6.4 has its own (iv)–(vi) and cites "(ii)" and "(iii)" without a section; a reader finds them only by knowing that the labels run on through Layer 6. Would write 6.2(ii) and 6.3(iii) there, as the later parts are asked to do.

## Verified sound

Notes of a maintainer for this review: none. Previous review of the package: none (the two reviews of the design are in the folder; their small corrections are applied: the Conventions define T2, 3.6 names the part that is to state wire templates, 6.1 and 5.2 say "nonempty", the locator line of 2.2 is reworded).

**Principles.** Statements are for pseudometric families and classes, with the case of dual-test prices over ℚ beside each; no statement has a flat or its absence among its hypotheses; no roadmap is planned again; Parts IV, V, VII and IX of the family, which are on the board without an accepted text earlier in the merge order, are named in prose only, as planned ("is to state"); no algorithm; no sorry'd data, no `set_option`, no `lemma`; no machine path, pull-request number, HTML anchor or LaTeX delimiter in the README, the Lean file, the manifest or the addition.

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVI/Suggested.lean` from the content checkout: exit 0, three warnings `declaration uses 'sorry'` (`exists_laneMixer_deck`, `isMixed_repack_of_bank_le`, `dist_le_of_far_pair`), no other message. The supplier's file, `TauCetiRoadmap/RegretMinimizationAndEquilibria/Suggested.lean` at main with `additions/multiplicative-weights-against-best-responses.lean` appended, elaborates: 31 `sorry` warnings (29 old, 2 new) and no other message.

**Supplier-order check.**

```text
depcheck: 81 roadmaps, 302 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The roadmap stands in the merge order after ArithmeticTensorProductFormulaPartII, its last supplier; Parts IV and VII stand after it.

**Supplier citations, each opened at main (d6212b7) or at the open head named in the section check.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four properties: closed, pull-backs and positive multiples, insertion with d(a, ∗) = t·d(a, b) and d(∗, b) = (1 − t)·d(a, b), the two laws of its §6.1; step 2 of its route derives the CN inequality for every member |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | d_p(a, b) = p(E_ab(2)); (a) the laws, with the two laws of §6.1 for d_p; (c) compactness and insertion along a map with two left inverses |
| Conventions, 3.5, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: pull-backs and multiples of dual-test prices |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes, as step 1 of its route | the four properties are derived there for 𝒞_K, K any field; ArithmeticTensorProductFormulaPartIII §6.1(a) says the same in one sentence |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head) | yes, clause (f) | for o at fraction t between x and y, d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)²; status "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a) |
| 5.2 (Status, Scope, contract) | ArithmeticTensorProductFormulaPartIII §6.1(a) | yes (open head) | yes | the same inequality for every class; earlier in the merge order than Part II |
| 5.2 (route, contract) | CATZeroSpaces §1.1 | yes (main) | yes | "Midpoints with the CN inequality"; names the inequality, no step rests on it |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | Walsh characters; coefficients and the expansion; Plancherel; the normalised convolution with product coefficients |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: the transform of the indicator of a subspace U is the cardinal of U times the indicator of U^⊥ |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | Hedge with weights exp(η·S) and regret at most Δ·(T·log n/2)^(1/2); used for the comparison only |
| 2.5 | RegretMinimizationAndEquilibria §2.3 | added by this package; Layer 2 on main ends at §2.2 | yes | rows against best responses at ε = 1: entries in [0, R], nonempty finite columns, v > 0, N ≥ 1 with R·log(number of columns) ≤ v·N (C01, C03) |
| §2.3 (the addition) | RegretMinimizationAndEquilibria 1.1, 1.2 | yes (main) | yes | `simplex`, `OnlineAlgorithm.play`, `hedge`, the potential W_t of 1.2 |

**The supplier addition.** `additions/multiplicative-weights-against-best-responses.md` is a `### 2.3` heading in the form of the layer's last unit (`### 2.2`), the next free id (the supplier's README names no 2.3), with a statement, a route, Checks and a needs line in the supplier's own style (`*Needs:* 1.1, 1.2; Mathlib …`), no record line and no gap. Its subject is the supplier's (regret of Hedge and a consequence for matrix games) and its generality is the supplier's (every payoff sequence in [0, R], every matrix with rows of any type, every 0 < ε ≤ 1, every v > 0), not this roadmap's deck. No roadmap on main or open, and neither pinned library, states a multiplicative regret bound ("multiplicative weights" occurs on main only in a reference of RegretMinimizationAndEquilibria and in PolicyGradientMethods, which states no regret bound). It cites no source and its derivation from 1.2 is in its route; I recomputed it (rows of the table below). `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp` are in Mathlib/Analysis/Complex/Exponential.lean at the pin. `additions.json` names the layer as the supplier writes it.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.walsh` (the product over S of (−1)^(x i), so `laneCharacter w x` is (−1)^(w·x)), `TauCeti.walshCoeff` (an average, so f̂ is 2^(h+l) times it), `TauCeti.sum_walshCoeff_mul_walsh` (Analysis/Fourier/BooleanCube/Walsh.lean); `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance` (the mean square deviation, a different object from the centred dispersion of 2.6, as the README says) (Plancherel.lean); `Submodule.sum_addChar_dotProduct` (InformationTheory/Coding/CharacterSum.lean; it asks a primitive character and gives the cardinal of the code on the Euclidean dual and 0 elsewhere). Mathlib: `ZMod.card`, `Fintype.card_fun`, `AddChar.sum_eq_ite`, `AddSubgroup.toZModSubmodule`, `Equiv.sumArrowEquivProdArrow`, `Real.add_one_le_exp`, `Finset.sum_mul_sq_le_sq_mul_sq`, `exists_nat_ge`, `tendsto_pow_const_div_const_pow_of_one_lt`, `Nat.findGreatest`, `Nat.ceil`, `Filter.eventually_all`: all found. Every one of the 24 backticked names the README gives as this roadmap's own is declared in `Suggested.lean`, and every Lean name is in the README.

**Sources: the seeded sample, 15 targets, all read at the locator** (OAI26lib at commit 25d68c0, each file as text; ATG and OAI26 from the PDFs' text).

- 1.3: Press/Net.lean has load, W (out-ports only), total, mean (a real quotient), live, n, level (natural division plus 1), energy, V, potential with a ≥ 1 and b ≥ 0, vol and rate with the role `none` for ∗. Agrees.
- 1.5: Press/Pack.lean has Frame.pack (the lane read through σ⁻¹), Fabric.pack (widths read through σ), good_pack, total_pack, rate_pack, W_pack, energy_pack, n_pack, potential_pack. Agrees; level and V follow.
- 2.3: Press/Lane.lean has Mix (an additive equivalence with the condition on the low part) and Mix.nonempty for n = h + k; Press/Greedy.lean has loss (the sum over the packet of 0), total, loss_nn, loss_le, total_le. Agrees; "exactly when" is a count of elements.
- 2.4: Press/Greedy.lean, greedy, with the shear x ↦ x + a on the half x_i ≠ 0, a = e_i + b, the product formula for the next level (modify) and the sum over the half b_i ≠ 0 at most 0 (half). Agrees step by step.
- 2.5: Press/Deck.lean has rounds = (n + l + 1)·2^k, the step (2(k + 1)·2^k)⁻¹ with exp x ≤ 1 + 2x, and short_deck with the bound rounds·4(k + 1) at every w ≠ 0. Agrees.
- 2.6: Press/Discrepancy.lean has mass, dispersion, center, variance (the README's centred dispersion), mass_corr, dispersion_eq, deck, best_variance with 4(k + 1). Agrees.
- 2.7: Press/Score.lean (score, bank, mixed_pack) and Press/Protocol.lean for the sentence on the least bank. Agrees.
- 3.4: Press/Stencil.lean has Window (μ, shift, level), Local (layout, owner, and for each mode dart, pull, routes), Stencil (H, path, rule), loc, assemble, window, pattern; Press/Technique.lean has Move. Agrees clause by clause.
- 3.6: Press/Fee.lean has Fee (widths and a counter); Press/Technique.lean has Fair (the sum of the widths at most A·mass; the cost bound x + ε·mass + A·counter + B for every quote x); Press/Sale.lean has fee with counter lo + hi. Agrees.
- 5.4: Press/Geo/Shrink.lean has the sites, place, cap, the market, the shape, path (undo, then place), label through the head of level u, own, dest, emit and rule (every slot active, the in-exit at the body, old pins internal with the tags stated); Press/Geo/ShrinkMove.lean has quoted with the bound rate·out + card D·card heads·drift under 8·card D ≤ card heads. Agrees.
- 5.5: Press/Geo/ShrinkMove.lean, exists_series: b with 8·card D < 2^b, surcharge card D·2^b, the level k − b, the nine fields as the route lists them. Agrees.
- 6.2: Press/Geo/Diffuse.lean has seed, P with the factor 1/(2g), tail, nearby, total_P, cut by `Nat.findGreatest`, span, span_low, span_ratio (8g), span_count (8). Agrees.
- 6.4: Press/Geo/Refresh.lean has the layout, link (a chosen exit, else a self-link), step, route (old cables along the first connector copy, supplies along their mesh direction), the pull and walks of length k + 2; Press/Geo/RefreshMove.lean has cap, hub, quoted (3M·drift + 100·Ξ), billing, exists_series. Agrees.
- 7.2: Press/Geo/Strategy.lean has dirs, size, growth, size_le, batch_exists at r = 20·4^i. Agrees.
- 8.2: all 17 lines read against ATG Section 10.3 (pp. 41–43) and Section 10.4 (pp. 44–45): the energy with the factor nd; the six-point substitution with J = 31/16 from OAI26 Lemma 12.2 (p. 61); the factor ρ < 1; thin positions moving to A or to B; the slot assignment of OAI26 Lemma 13.2 (p. 63); a large power-of-two degree; port graphs of one fixed degree with a bound on mean squared distances; log D₀ lane bits as a port number; the maximum over the component with rate 4d₀; the coefficient d₀ + 2J′_f; exceptional bases cut and set aside; a random list with a union bound; one grouping factor and two statistics; Markov's inequality; an affine map of the high coordinate with a shear of the low one. Each agrees. The printed pages of 8.1 (Lemma 10.1 on p. 39, cube exclusion named on p. 42, Section 10.4 on p. 44) are those of the running heads.

The author flagged no locator as unverified.

**Adversarial pass** (sampled targets, headline theorems, the addition, the Lean definitions).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3(i), (ii), API | loop on ℤ/2 with widths 1; all widths 0 | load 2, W = 2, Σ load = 4 = 2W; n = 2, level = ⌊4/2⌋ + 1 = 3, V = (2·8)^(1/2) = 4, potential 6; n·level = 6 = 2W + n; Σ rate = 2 < 3·1; empty: level 1, all 0, equality | holds | none |
| 1.4 Check | k = 6, 7 | loss (3/2)·2^k·(2^k − 1) = 6048 ≤ 7168; 24384 > 16384; energy 2^(k+1) | holds | none |
| 1.5(iv) | swap of 1 and 2 on ℤ/4 | 0 ↦ 2, 1 ↦ 3, 2 ↦ 1, 3 ↦ 0, not a translation | Check true | none |
| 2.1(i), (ii) | f = (3, 1); s = {1} in ℤ/2; s empty | 16 + 4 = 20 = 2·10; 2·6 = 12 = 16 − 4; −1 with s + 1 ≠ s; 0 | holds | none |
| 2.2(c) | Γ = 𝔽₂², H = {00, 10}, f = 1_H | 4·(4 + 0) = 16 = 2·(4 + 4); over H instead: 8 | holds | none |
| 2.3 | n = k = 1; type (2, 0, 1, 0) | L(id, 1) = 1 + 0, L(id, 0) = 3 = 2² − 1; 2 ≠ 4 elements, no mixer | holds | none |
| 2.4(ii) | the shear at e_j; k = 2, p = 1 and p a point mass | e_j + e_j + b = b; ℓ_(j+1)(μ′) = ℓ_j(μ)·(1 + χ_w(μ(b))); 3 + 2 = 5 ≤ 9; L = 1 ≤ 3 | holds | none |
| 2.5(iii), `exists_laneMixer_deck` | n = k = 10; k = 0; n + l = 0; n ≠ h + k | R/v = 1024, ln 1023 ≈ 6.93, N = 11264 ≥ 7097; Σ = N ≤ 4N; no column; no mixer, so the hypothesis is needed | holds | none |
| 2.6(i), (ii) | n = k = 1, f = (3, 1) | 2·26 = 52 = 3·16 + 1·4; 26 − 2 = 24 = 3·16/2 | holds | none |
| 2.7(v), `isMixed_repack_of_bank_le` | the pack of 1.4 at k = 7; B empty; k = 0 | 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² = 4 + 1 + 1 ≤ 2·4; loss 0 ≤ 0; loss ≤ 2·energy ≤ 8·energy | holds | none |
| 3.4, 3.6 | 𝒞′ ⊆ 𝒞; zero demand | every 𝒞-quote is a 𝒞′-quote, so fair for 𝒞′ gives fair for 𝒞; Σφ ≤ A·0 forces φ = 0, then 0 ≤ x + A·κ + B | holds | none |
| 4.2(i), 4.3(ii) (certificates) | steps 1–7 at r = 0 and 1 | Σ drift² = energy + loss ≤ 9(k + 1)·energy; N·Σ drift² ≤ (8n/2^k)·9(k + 1)·energy = δ²V²; 8V² ≤ 9V²; 2^(1/2)·8 ≤ 16; c_W = a(q₀ + r + 1600r + 2ε₀) + 32bαr: 0.999992a and 1601.999992a + 32bα | holds; the Summary's two inequalities are those of 4.3(ii) | none |
| 5.2(e), `dist_le_of_far_pair` | CN at t = 1/2, z = c and y; ℓ∞ four points; zero class; a = b | d(m, c)² ≤ 0.00049975, so ≤ 0.0224 ≤ 1/20; d(m, y)² ≤ 0.75049975, so ≤ 0.8664 ≤ 9/10; 0.95 ≤ 0.99; ℓ∞: d(c, y) = 1 and CN at o = c reads 1 ≤ 0; hypotheses fail (0 < 0.999) | holds | none |
| 5.4(h), 5.5(j) | one direction, 8 heads; cardinal of D = 1 and 6 | ⌈8/8⌉ = 1 ≤ 2; b = 4: G = 16, 2⁴ = 16 edges, α = 8(1 + 2c); b = 6: G = 384, 7⁴ = 2401, α = 343(1 + 2c); N·2^k = n | holds | none |
| 6.2 | k = 3; one base; the count | cut(0) = cut(1) = 3, cut(3) = 1, cut(9) = 0; P_j = 2s(1 − 2^(−(j+1))); Σ over live bases ≤ (1 + 2·2)·live ≤ 8·live | holds | none |
| 6.3(iii), 6.4(v), (vi) | reservations; the cost at a centre | 8g² + M/4 ≤ 3M/4 with room; (16·Ξ/M + drift)·3M = 48·Ξ + 3M·drift ≤ 100·Ξ + 3M·drift | holds | none |
| 6.1, 7.1 | translation mesh; path on 25 points; zero class | mean distance ≤ (M − 1)/M; 156/25 = 6.24 > 3; (M − 1)² > M for M ≥ 4; zero class: all four properties with 0 ≤ 0, mesh with d = 2 and M = 2^r | holds | none |
| 7.2 | d = 0, 2 | size_0 = 112 and 144 ≤ 1024; 9⁴ = 6561, size_1 = 104992 ≤ 144⁴ = 429981696 ≤ 2^40; 16(2x + 1)² ≤ 256(x + 1)² | holds | none |
| 7.3(iii), 7.4(iv) (strategies) | shrink and refresh phases; the least length | 1.000001·0.999992 = 0.999992999992 < 1; 1633.999992 ≤ 2500; β_(i+1)·3α_i < β_i; ln 10⁴/ln 1.000001 ≈ 9.21·10⁶; zero class: a strategy exists | holds, not vacuous | none |
| §2.3, the multiplicative bound | y ∈ [0, ε]; n = 1; ε = 2 | exp y ≤ 1 + y + y² ≤ 1 + (1 + ε)y as y² ≤ εy; W_(t+1) ≤ W_t·(1 + (1 + ε)η⟨p, u⟩); S ≤ (1 + ε)S; at y = 2: 7.389 > 7 | holds for 0 < ε ≤ 1 | none |
| §2.3, rows against best responses | ε = 1; one column; no row; R/v = 1024 | (1 + ε)vN + (R/ε)·log ≤ (1 + 2ε)vN; log 1 = 0; hypothesis false; 1024·6.9305 ≈ 7097 against 1024²·6.9305/8 ≈ 9.08·10⁵ | holds | none |
| `IsPseudometricClass` | field by field against ArithmeticTensorPricesPartII §6.2 and its Lean form | the same seven clauses, insertion as the passage from I to `Option I` | agrees | none |

**Duplication audit.** By object: no roadmap on main or open, and neither library, has fabrics on lane groups, packet errors, linear mixers or decks, sound moves, bills or meshes with a centre property (searched in the READMEs and Lean files at the open heads and on main). What exists is cited and not restated: the Walsh calculus and the code orthogonality (Tau Ceti), `AddChar.sum_eq_ite` (Mathlib), classes of pseudometrics, dual-test prices and the CN inequality (the roadmaps of the table above). The Lean file restates the hypotheses of ArithmeticTensorPricesPartII §6.2 under names of its own namespace, because that roadmap's file cannot be imported; no fully qualified name repeats one of another roadmap. No open pull request changes this roadmap, drops an id it cites or defines one only in a revision.

Overlap check: read ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy; shared: the CN inequality for classes, owner ArithmeticTensorProductFormulaPartIII §6.1(a), cited here through ArithmeticTensorProductFormulaPartII §4.5 as the filed text does; classes of pseudometrics, owner ArithmeticTensorPricesPartII §6.2; nothing else shared.

**Completeness.** All 39 sections have a `*Needs:*` line, a locator and their hypotheses in the sentence; every layer its Dependencies. The organisation is the roadmap's own: no sentence says it follows a source, no layer is named after a file, and the orders are forced (2.3 needs 2.1 and 2.2, 2.4 needs 2.3, 2.5 needs 2.4, 2.6 needs 2.5, 2.7 needs 2.6; 4.2 needs 4.1, 4.3 needs 4.2; 5.3 needs 5.2, 5.4 needs 5.3, 5.5 needs 5.4; 6.3 needs 6.2, 6.4 needs 6.3, 6.5 needs 6.4). Every Check I recomputed is true and separates a named wrong variant. `metadata.toml` has `topic = "math.CO"` and `core = true`, which fits what the roadmap builds.

**Headline theorems and padding.** The Summary names four: certificates (4.2(i), 4.3(ii)), the waist (5.2(e)), strategies from meshes (7.4(iv)) and mixers (2.5(iii), 2.7(v)). The waist and the two mixer statements are in `Suggested.lean`; certificates and strategies, and the case of dual-test prices, are named in the module docstring as not statable, with the reason (moves, patterns with validity, quotes, fees and outcomes are some twenty structures that neither library has; a dual-test price needs asymptotic spans). I agree with the reason: the 21 definitions the file already carries serve three theorems, and the missing carriers are not a few simple definitions. One-tactic probe on a copy of the file, each of the three theorems tried with `rfl`, `simp`, `infer_instance`, `decide`, `trivial` and `simp_all`: none closes. No declaration restates a definition, mirrors a Check or treats a boundary case. The elaborated types of the 24 declarations were compared with the README: every binder is in the declaration's own signature, and the one difference of form, no hypothesis n = h + k in `isMixed_repack_of_bank_le`, is said in 2.7.

Downstream use: strategies from meshes (7.4(iv), named by the Downstream consumers for ArithmeticTensorProductFormulaPartVII), 6 clauses: a class 𝒞 → ArithmeticTensorPricesPartII §6.2 through the Conventions; a cost → 3.1; a batch with max(2, d)^(20·4^last) ≤ M → 6.1; rise^last > 10⁴ → 7.3; a strategy → 3.8(e); sound phases with factors 1 and 1/4 → 3.8(d) with 7.3(iii). Not in Lean, for the reason the docstring gives.

Downstream use: the mixed repacking (2.7(v)), 6 clauses: a fabric on lanes 𝔽₂^n × 𝔽₂^l → 1.2, `LaneFabric`; a mixer → 2.3, `LaneMixer`; a deck → 2.5, `IsMixerDeck`; total banks compared → 2.7, `LaneMixer.bank`; the repacked fabric → 1.5, `LaneFabric.repack`; mixed → 1.4, `LaneFabric.IsMixed`. Stated in Lean; the statement needed `Fintype` on D and B and nothing the README does not say.

Downstream use: the waist (5.2(e)), 5 clauses: a class → `IsPseudometricClass`; a member on a nonempty finite set → `hd`; d ≤ 1 → `hd₁`; the three distances → `hab`, `hac`, `hbc`; the conclusion for every y. Stated in Lean.

The Summary opens with the three end goals and the chain to them (Part VII, Part IX, Part III of the family), as the filed text gives them, under the names the board gave those three roadmaps.

Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none. Every constant, hypothesis and order of quantifiers of §§2–11 is in the layers as filed, the statements about prices as the case 𝒞_ℚ of the forms for families and classes (3.5, 5.2(e′), 5.3(f), 5.5(j), 6.5(vii), 7.4(iv′)). The statement of §1 is carried as the citation of its owner: the filed status gives its route as Part VII of the family, and the Remark of 7.1 states it in prose under that name with the steps of the library; the hypothesis (M) of §1 is 7.1. The filed "variance" of §11 is the centred dispersion of 2.6, renamed because Tau Ceti has another `variance`. The filed citations of Parts IV and V of the family, which are later in the merge order or have no accepted text, are carried in the form the supply order allows: the mesh is defined here (6.1, moved down), the class 𝒞_ℚ is cited at ArithmeticTensorPricesPartII §6.2 and PlanarPricesInPositiveCharacteristic §4.2, and the addition to RegretMinimizationAndEquilibria that the filed text reads in Part IV's needs is written by this package as §2.3. The statuses are as filed: "T1 given X" is the filed T1, whose definition already counts the cited roadmap sections as given.

## Not verifiable

- The statuses "proved in OAI26lib" rest on reading the files as text at commit 25d68c0; nothing of that library was built here.
- OAI26 Lemmas 13.2 and 13.3 and Theorem 13.1 were located at their printed pages (pp. 63 and 68) and not read in full; line 5 of 8.2 names Lemma 13.2 only as what ATG uses, which ATG Section 10.3 says.
- The sentences about what Parts IV, V, VII and IX of the family are to contain were compared with their filed texts and designs on the board only; none has an accepted package.
- Freund and Schapire's article in the supplier's reference list was not opened; the new §2.3 cites no source and is derived in its route.
- Ownership against the open pull requests was checked through the search of their READMEs and Lean files at the heads of the index, not by reading each roadmap.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c2423ce69bc83c4b6ca37f17d2cdb049402cd1cc", "job": "REV-PKG-ArithmeticTensorProductFormulaPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
