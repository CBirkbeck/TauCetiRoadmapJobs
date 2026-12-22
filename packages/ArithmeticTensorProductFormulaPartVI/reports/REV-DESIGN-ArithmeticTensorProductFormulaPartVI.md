<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42397#issuecomment-7948514616 -->
Review (claude) of 231d097

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources, none shared; largest share OAI26lib, all 37 locator lines of Layers 1–7 (the two sections of Layer 8 cite ATG and OAI26 in their text); contents compared with OAI26lib's files of the folder Press: independent (a library has no chapter order beyond its imports; the layers regroup the files by subject, and the order within Layer 2 is forced by the dependency lines named above).

**Research link:** Layers 1–7 restate the geometric half of the compression ("press") of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headline targets. The field is mathematics (metric geometry of classes of pseudometrics, harmonic analysis on 𝔽₂-vector spaces, combinatorics).

1. **F01** (P2) The CN inequality is cited as "ArithmeticTensorProductFormulaPartII 4.5", without the section sign, and the section check does not read it as a supplier citation

   The waist 5.2 rests on this one citation, and the merge order is built from the `*Needs:*` lines, so a citation the tools do not read leaves 5.2 with no recorded supplier for its main step. The form was chosen while ArithmeticTensorProductFormulaPartII had no content pull request (the plan says so in its supplier entry: "cited on Needs lines without the sign while the roadmap has no content pull request"). That is no longer the case: the roadmap is an open pull request, and its head has the heading "4.5 The CN inequality for classes of pseudometrics" with clause (f) stating d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for a member of a class as in ArithmeticTensorPricesPartII §6.2.

   How I know the citation is dropped: the section check on the README as it stands reads the citations of roadmaps not on main against two open heads only, ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic. On a copy in which the five occurrences read `ArithmeticTensorProductFormulaPartII §4.5`, it reads three, the third being ArithmeticTensorProductFormulaPartII at its open head, and reports 0 findings. Both outputs are under "Verified sound".

   The smallest change: write `ArithmeticTensorProductFormulaPartII §4.5` in the `*Needs:*` line of 5.2 (line 612), in the Dependencies of Layer 5 (line 688), and with them in the route and the Check of 5.2 (lines 604, 609), the Status line (616), Scope and ownership (line 993, where "ArithmeticTensorProductFormulaPartIII 6.1" becomes `§6.1` too) and the heading entry of the supplier contract (line 1031). Drop the parenthesis from the plan's supplier entry. I tested exactly this change; it passes.

2. **F02** (P2) The convention "division of naturals rounds down" is false for the quotients the README writes without brackets

   A reader who applies the Counting convention (line 25) to mean(b, p) = total(b, p)/#X, to #s/4 and #s/8 in 5.1 and 5.3, or to 16·2^k/M in 6.3 gets other objects than the ones the routes use, and one stated result becomes false. The filed convention says only that ⌊a/0⌋ = 0 for naturals; the rewording widened it to every quotient of naturals.

   Two instances. (1) The Check of 1.4 (line 126) computes "the two port rates are 1/2" from total 2^(k−1) and #X = 2^k; rounded down the rate would be 0, the error of a loaded packet at a port would be 2^u in place of 2^(u−1), and the loss would not be (3/2)·2^k·(2^k − 1). So the README's own Check uses the real quotient. (2) 5.3(g) with (#s/8) rounded down fails: take D = {d}, #s = 4, the cost table c(d, ∗, ∗) = 1, c(d, d, ·) = 99/100, w(d) = 1/100 (it satisfies c + w(x) ≤ 1 and 1 ≤ 0.99992 + 0.01), and x = y = ∗ on s. The left side is 4·(1 − q₀) = 0.00004; the right side is ⌊4/8⌋·w(d) − 0 = 0 with rounding and (4/8)·0.01 = 0.005 without. The route of (g) proves the real form, and OAI26lib's statement has the real quotient (Geo/Motion.lean, Cost.segment).

   The smallest change, tested on both instances: in the Counting bullet write "⌊a/b⌋ is the quotient of naturals rounded down, with ⌊a/0⌋ = 0; a quotient written without the brackets is a real number". The level of 1.3 already carries the brackets.

**Summary.** The design is mathematically sound as far as I could compute: every route inequality, every Check and every sampled locator that I recomputed or opened holds, and the supplier sections it cites exist and state what is used. Two findings block. The citation of the CN inequality is written without the section sign, so the section check does not read it as a citation of ArithmeticTensorProductFormulaPartII, which now has an open pull request. And the Conventions say that division of naturals rounds down, which contradicts the README's own Check of 1.4 and makes 5.3(g) false as written at #s = 4. There are six small corrections and one format note.

## C01 — The status "T2 there" of the cited CN clause is out of date

5.2's Status line (line 616) and the supplier contract (line 1031) say that ArithmeticTensorProductFormulaPartII 4.5 has status T2. At that roadmap's open head, §4.5 reads "Status: cited: the statement from ArithmeticTensorProductFormulaPartIII §6.1(a), its proof from step 2 of the route of ArithmeticTensorPricesPartII §6.2", and it is ArithmeticTensorProductFormulaPartIII §6.1 that carries T2. The Scope sentence "ArithmeticTensorProductFormulaPartIII 6.1 states the same clause" is then better said as: Part III §6.1(a) states and proves it, and Part II §4.5(f) cites it under the label the family uses. The waist's status becomes "T1 given ArithmeticTensorProductFormulaPartII §4.5 (cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), T2)".

## C02 — The locator of 2.6(ii) is in another file than the ones listed

2.6 lists Pr/Discrepancy.lean (dispersion_eq; deck; best_variance). Statement (ii), the equality of differences of dispersions and of centred dispersions, is the lemma `diff` of Pr/Score.lean (OAI26lib, Score.lean line 57 of the extraction), which 2.6 does not list. Add "Pr/Score.lean (diff)" to the locators of 2.6.

## C03 — Parts IV, V and VII are described in the present tense as stating and proving things

Scope and ownership heads its list "Left to other roadmaps, and stated there" and includes ArithmeticTensorProductFormulaPartIV and PartVII; the Remark of 7.1 says Part VII "states and proves the conclusion", and the Remark of 7.4 that Part V "builds 𝒞-meshes for every class that excludes a cube". These three are targets on the board with a filed text and no design, so a reader who looks for the sections finds none. Say that they are planned ("is to state", as ArithmeticTensorProductFormulaPartII's README does for Parts V and VI), and keep the list "stated there" for the roadmaps that exist as texts.

## C04 — The `*Needs:*` line of 2.5 carries a remark and cites a whole layer

"RegretMinimizationAndEquilibria Layer 2 (multiplicative weights against best responses, the section this roadmap adds at the end of that layer)" is a prerequisite with a remark inside the paragraph, and it names a layer where one section is used. On main, Layer 2 of RegretMinimizationAndEquilibria ends at §2.2 and nothing there mentions §2.3, so the planned id is free. When the package writes the addition, the line becomes `RegretMinimizationAndEquilibria §2.3`, and the full statement with its route, now under Exact supplier contracts, moves into the added unit; the contract keeps what 2.5 uses (part (a) at ε = 1).

I checked the planned statement: e^y ≤ 1 + y + y² on [0, 1] (at y = 1: 2.718 ≤ 3) and 1 + y + y² ≤ 1 + (1 + ε)y exactly for y ≤ ε, so Σ_t M(i_t, j) ≤ (1 + ε)·vN + (R/ε)·ln #J ≤ (1 + 2ε)·vN once N ≥ R·ln #J/(ε²·v). Its sign convention agrees with §1.2 there (weights proportional to exp(η·cumulative payoff)).

## C05 — Two packages plan the same addition to RegretMinimizationAndEquilibria

The filed text of ArithmeticTensorProductFormulaPartIV carries the same unit after §2.2 (multiplicative weights against best responses, with balanced splits as a second part). The second to merge renumbers its addition and its citations.

## C06 — The Check of 3.7 restates the definition

"When kept_0 = kept_1 the best mode is 0" is the "otherwise" clause of the definition two lines above, so it cannot tell this definition from another. One that could fail: with kept_0 = 3 and kept_1 = 5 an outcome needs W′ ≤ 3, and the cell loads are bounded by the piles in mode 0, the mode of the smaller kept width.

## N01 — The table under Downstream consumers lists labels that no heading carries

Its left column (§1, §2(a), …, §12(b)) is the numbering of the filed text. The clause letters inside the sections ((e), (iii), (j)) are in the README and can be cited as 5.2(e), 6.3(iii), 5.5(j); the bare "§6" or "§10" of the table are ids of no section here, and a later part that writes them on a `*Needs:*` line cites nothing. Would say in the sentence above the table that the later parts cite the right-hand column.

## Verified sound

Supplier-order check, on the README as it stands:

```text
candidate: ArithmeticTensorProductFormulaPartVI is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 295 edges, 0 problem(s)
```

Section check, on the README as it stands:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 8321726d2cf8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Section check, on a copy with `ArithmeticTensorProductFormulaPartII §4.5` (R01):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormulaPartII (#7877 at b5ce270)
sections: 0 finding(s) against 8321726d2cf8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The one citation the tools found nowhere, RegretMinimizationAndEquilibria §2.3, is the planned addition (C04).

**Principles.** No route-specific shortcut (statements are for pseudometric families and classes, with 𝒞_ℚ beside them); no re-planned roadmap; no upward supply (Parts IV, V, VII, IX appear in prose only); no algorithm; no Lean file at this stage. No machine path in the README or the plan.

**Supplier citations, each opened at main or at the open head.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four properties of a class; insertion as d(a, ∗) = t·d(a, b), d(∗, b) = (1 − t)·d(a, b) |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | d_p; (a) laws; (c) compactness and insertion with the bound q(x) ≤ (1 − t)·p(x by f) + t·p(x by g) |
| Conventions, 3.5, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: pull-backs and multiples |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes, as step 1 of its route, written in full | ArithmeticTensorProductFormulaPartIII §6.1(a) also states the clause in its statement |
| 5.2 | ArithmeticTensorProductFormulaPartII 4.5 | yes (open head, §4.5(f)) | yes | R01 (form), C01 (status) |
| 5.2 (prose) | CATZeroSpaces §1.1 | yes (main) | yes | CN inequality at a midpoint |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | walsh, walshCoeff as an average, expansion, Plancherel, normalised convolution |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: the transform of 1_U is #U·1_(U^⊥); nondegenerate means ψ(1) − 1 a unit (§0.1), here −2 |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | Hedge, regret ≤ Δ·(T·log n/2)^(1/2) |
| 2.5 | RegretMinimizationAndEquilibria Layer 2, planned §2.3 | Layer 2 yes; §2.3 planned | planned addition | C04, C05 |

**Library declarations opened at the pins.** Tau Ceti: `Submodule.sum_addChar_dotProduct` (InformationTheory/Coding/CharacterSum.lean; it asks `[IsDomain S]` and `ψ.IsPrimitive`, both met at R = ZMod 2, S = ℝ, ψ(1) = −1); `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` (Analysis/Fourier/BooleanCube/Walsh.lean); `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance` (Plancherel.lean). No `walshCoeff_convolution` at the pin, as the design report says. Mathlib: `ZMod.card`, `Fintype.card_fun`, `AddChar.sum_eq_ite`, `AddSubgroup.toZModSubmodule`, `Equiv.sumArrowEquivProdArrow`, `Real.add_one_le_exp`, `Finset.sum_mul_sq_le_sq_mul_sq`, `exists_nat_ge`, `tendsto_pow_const_div_const_pow_of_one_lt`, `Nat.findGreatest`, `Filter.eventually_all`: all found.

**Sources: the seeded sample, 15 targets, all read at the locator.** OAI26lib at commit 25d68c0 (the file Lane.lean fetched through the sources service; the manifest entry is unchanged).

- 1.2: Net.lean has Port, rev, Frame (dart : B → Port D → B × X), Fabric, send (lane added on the left), Good for frames and fabrics, walk. Agrees.
- 1.5: Pack.lean has Frame.pack, Fabric.pack through σ : Y ≃+ X, good_pack, total_pack, rate_pack, W_pack, energy_pack, n_pack, potential_pack. Agrees; level and V follow from these.
- 2.3: Lane.lean has Mix (get : Lane h l × Vec k ≃+ Lane n l, stripe) and Mix.nonempty for n = h + k; Greedy.lean has loss (sum over packet u 0) and total. Agrees; the converse of existence is the README's own count.
- 2.4: Greedy.lean greedy, with the bound (Σ p)·(k + 1) over the nonzero characters and the induction on levels. Agrees.
- 2.5: Deck.lean rounds = (n + l + 1)·2^k, rate = (2(k + 1)·2^k)⁻¹ with e^x ≤ 1 + 2x on [0, 1/2], short_deck with the bound rounds·4(k + 1). Agrees.
- 2.6: Discrepancy.lean dispersion, center, variance, dispersion_eq, deck, best_variance. Agrees; (ii) is in Score.lean (C02).
- 2.7: Score.lean score, bank, sum_bank, loss_pack, stream_energy (≤ 2·energy), mixed_pack. Agrees.
- 3.1: Pattern.lean Market (cost in ℚ, positive; 2 ≤ #S; connected as an induction principle along supplies; ε > 0) and Shape (R, L, C, T). Agrees.
- 3.5: Fee.lean Pattern.ask, mass; Technique.lean Quote (0 ≤ x and the bound for every Price ℚ on the sites within the caps). Agrees with the 𝒞_ℚ case.
- 3.8: Technique.lean Sound (valid; bound with one C for all B, Y), ratio, nextPhase, Strategy (6 ≤ #D_0), Technique (0 < n, ¬ Flat n). Agrees.
- 5.3: Motion.lean Cost (interval, wn, wnone, bonus, stationary with 1 − 8(1 − rate)), Cost.segment, match_price; Discount.lean discount with w = 1/100 at far directions and the waist at (o, (e, ∗), (∗, e)). Agrees.
- 6.3: Bundle.lean Batch (2 ≤ M), encoder (injective on the reservations when they are at most M), spot, schedule (t = span, u = min of the two spans and cut(M·rel/16)), u_back, u_low, role_card, Room (16g² ≤ M), schedule_ok. Agrees.
- 6.5: RefreshMove.lean quoted (3M·drift + 100·Ξ, from 48·Ξ), billing (Bill … 1 (3M)), exists_series for every k. Agrees.
- 8.1: ATG Section 10.1 begins on p. 38 and Lemma 10.1 is on p. 39 (ATG lines 1892, 1930); Section 10.3 on p. 41 (line 2061), cube exclusion on p. 42 (line 2123); Section 10.4 on p. 44 (line 2217); Section 11 on p. 50, Lemma 11.1 on p. 51 (lines 2540, 2578); Section 15.3 on p. 71 (line 3567). OAI26: Definition 11.1 p. 54, Proposition 11.2 p. 55, Theorem 12.1 p. 59, Lemma 12.2 p. 61, Theorem 13.1 and Lemma 13.2 p. 63, Lemma 13.3 p. 68 (OAI26 lines 2480, 2504, 2695, 2825, 2918, 2944, 3177). The hypotheses of Lemma 10.1 (a modular k-flat and no modular (k + 1)-flat) and its clauses are as 8.1 says.
- 8.2: items 1, 2, 3, 4, 8, 9, 10, 12, 13, 14, 15, 16, 17 read against ATG Sections 10.3–10.4 (energy Y² = nd·Σ w²; J = 31/16; ρ < 1; thin positions to A or B; port graphs of fixed degree with a squared-distance inequality; log D₀ lane bits as a port number; maximum over the component with (4d₀)^(−dist); d₀ + 2J′_f; exceptional bases cut and set aside; random maps and a union bound; two statistics; Markov; high coordinate Ag + B with a shear of the low one). Agree.

The author flagged no locator as unverified.

**Adversarial pass (sampled targets, headline theorems, targets of the findings).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(iii) | k = 2, u = 1; k = 0 | H_1 = {00, 01}, P_1(01) = {01, 11}, 2·2 = 4; 1·1 = 1 | holds | none |
| 1.2 goodness | ℤ/3 with lanes (1, 2), (1, 1); widths (1, 0) | 1 + 2 ≡ 0; 1 + 1 = 2 ≠ 0; in-width 0 ≠ 1 | Checks true | none |
| 1.3 | loop on ℤ/2; empty fabric | load 2, W = 2, Σ load = 4, n = 2, level 3, energy 8, V = 4, potential 6; n·level = 6 = 2W + n; level 1 at n = 0 | holds | none |
| 1.3 mean, 1.4 Check | half-loaded pack, k = 6, 7 | port rate 2^(k−1)/2^k = 1/2 (0 if rounded down); loss (3/2)·2^k·(2^k − 1) = 6048 ≤ 7168, 24384 > 16384 | Check true with real quotients only | R02 |
| 1.5(iv) | swap of 1, 2 on ℤ/4 | conjugate of +1 is 0↦2, 1↦3, 2↦1, 3↦0 | additivity needed, stated | none |
| 2.1(i), (ii) | f = (3, 1); s = {1} ⊂ ℤ/2; c ≡ 0; ℤ | f̂ = (4, 2); 20 = 20; 12 = 12; sum −1; 0; c(0) ∈ {0, 1} | holds | none |
| 2.2(c) | Γ = 𝔽₂², H = {00, 10}, f = 1_H | 4·4 = 16 = 2·(4 + 4); over H: 8 | holds | none |
| 2.3 | (n, h, k, l) = (1, 0, 1, 0); (2, 0, 1, 0) | L(id, 1) = 1 + 0, L(id, 0) = 3 ≤ 4; 2 ≠ 4 elements, no mixer | holds | none |
| 2.4(ii) | k = 2, six mixers; shear with b_j = 1 | Σ_w L = 3 + 2 = 5 ≤ 9; (e_j + b)_j = 0 so the shear is an involution fixing P_j(0); Σ_(b_j = 1) χ = −Σ_(b_j = 0) χ ≤ 0 | holds | none |
| 2.5(iii) | n = k = 10; k = 0; n + l = 0 | R/v = 2^k, ln #J ≤ n + l, N = 11264 ≥ 1024·ln 1023 ≈ 7097; Hedge needs 1024²·6.93/8 ≈ 9.08·10⁵; Σ = N ≤ 4N; no column | holds | none |
| planned RME §2.3 | y = 1; y = ε; ε = 1 | 2.718 ≤ 3; equality of the two bounds at y = ε; 2vN + vN = 3vN | holds for 0 < ε ≤ 1 | C04 |
| 2.6(i)–(iii) | f = (3, 1), μ = id | dispersion 26, 2·26 = 52 = 3·16 + 4; centred 2; 26 − 2 = 24 = 3·16/2; deck mean ≤ 4(k + 1)·Σ f² | holds | none |
| 2.7(v) | k = 7 pack repaired by moving coordinate 6 to 0 | loss 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² = 4 + 1 + 1 = 6 ≤ 8 | holds | none |
| 3.1 | two sites, one supply; two supplies | "equals t" passes vacuously: not connected; connected | Check true | none |
| 3.5 | two sites, caps 1 and 1/2; zero demand; 𝒞(S) empty | least quote 1, 1/2; all x ≥ 0; all x ≥ 0 | holds; half-line never empty | none |
| 3.8 API | 𝒞′ ⊆ 𝒞 | 𝒞-quotes ⊆ 𝒞′-quotes, fair for 𝒞′ ⇒ fair for 𝒞, sound for 𝒞 ⇒ sound for 𝒞′ | direction right | none |
| 4.2(i) (certificates) | each step | N·Ξ ≤ 8(2W + n); (8n/2^k)·9(k + 1)·energy = δ²V²; √2·8 ≤ 16, √2 ≤ 2; 8V² ≤ 9V²; 100·8 = 800; W-coefficient a(q₀ + r + 1600r + 2ε₀) + 32bαr | holds; the Summary's two inequalities are c_W and c_V | none |
| 4.3(ii), (iii) | r = 0, r = 1 | c_W = 0.999992a; 1601.999992a + 32bα; c_V(0) = 3bα(1 − r) | holds | none |
| 5.1(d) | #s = 16, μ = (3, 1) | 2 + 1 = 3 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; four labels 1 only: 2 > 0 | holds | none |
| 5.2(e) (waist) | arithmetic; ℓ∞ four points; zero class | 4d(m, c)² ≤ 0.001999, d(m, c) ≤ 0.0224 ≤ 1/20; 4d(m, y)² ≤ 3.001999, d(m, y) ≤ 0.8664 ≤ 9/10; 0.95 ≤ 0.99; ℓ∞: d(c, y) = 1 with d(a, c) = d(b, c) = 1/2, CN would give d(c, y)² ≤ 0 | holds for classes | R01 (citation form) |
| 5.3(f) | far and not far labels | 0.99 + 0.01 = 1; 0.999 ≤ 0.99992; 1 ≤ 1.00992 | holds | none |
| 5.3(g) | four pointwise cases; #s = 4, c(d, ∗, ∗) = 1, w(d) = 1/100 | equality at (∗, ∗); 0.00004 ≤ 0.005 real, 0.00004 > 0 rounded down | holds with real #s/8 only | R02 |
| 5.5(j) | #D = 1, 6 | b = 4, G = 16, α = 8(1 + 2c); b = 6, G = 384, 2401 directions, α = 343(1 + 2c) | holds | none |
| 6.1 | translation mesh; path on 25 points | mean (M − 1)/M < 3; Σ abs(x − 12) = 156, 156/25 = 6.24 > 3 | Checks true | none |
| 6.2 | k = 3; one base | cut(0) = cut(1) = 3, cut(3) = 1, cut(9) = 0; P_j = 2s(1 − 2^(−(j+1))); P_k(ν) ≤ 2g·(P_k + 1/2); Σ #H_span ≤ 5·#live ≤ 8·#live | holds | none |
| 6.3(iii) | room; span 0; u = cut < span | 8g² + M/4 ≤ 3M/4; g ≤ M; 2^(−u) < M·π/(8·2^k) | holds | none |
| 6.5(vii) | #D = 6 | 16·13² = 2704 ≤ 4096, > 2048; (16Ξ/M + drift)·3M = 48Ξ + 3M·drift | holds | none |
| 7.2 | d = 0, 1, 2 | 112, 128, 144 ≤ 1024; size_1 = 104992 ≤ 144⁴ = 429981696 | holds | none |
| 7.3(iii) | shrink and refresh phases | 1.000001·0.999992 = 0.999992999992 < 1; 1633.999992 ≤ 2500; β_(i+1)·3α_i < β_i | holds | none |
| 7.4(iv) (strategies) | least last; zero class | ln 10⁴/ln 1.000001 ≈ 9.21·10⁶; path on 2^r points, d = 2, 2^r ≥ 2^r | holds, not vacuous | none |

**Duplication audit.** By object, on main and at every open head: no roadmap has fabrics on lane groups, linear mixers or decks, meshes with a centre property, or packet errors. "Multiplicative weights" occurs only in RegretMinimizationAndEquilibria's reference list and in PolicyGradientMethods' identification of natural policy gradient, which states no regret bound. What the libraries have is cited, not restated: the Walsh calculus (Tau Ceti), the code orthogonality (Tau Ceti), `AddChar.sum_eq_ite` (Mathlib).

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII (open), ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy (main); shared objects: the CN inequality for classes, owner ArithmeticTensorProductFormulaPartIII §6.1(a), cited by ArithmeticTensorProductFormulaPartII §4.5 and from there here; the class 𝒞_K, owner PlanarPricesInPositiveCharacteristic §4.2 (route step 1); nothing else shared.

**Completeness.** Every section has a `*Needs:*` line, a locator and its hypotheses in the sentence; every layer its Dependencies. The layers are the roadmap's own: the mixers (filed last) stand before the patterns because they need only Layer 1, and the order inside Layer 2 is forced (2.3 needs 2.1 and 2.2, 2.4 needs 2.3, 2.5 needs 2.4, 2.6 needs 2.5, 2.7 needs 2.6). Elaboration: not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** Certificates (4.3(ii) with 4.2(i)), the waist (5.2(e)), strategies from meshes (7.4(iv)), mixers (2.5(iii) with 2.7(v)); each is stated in the layers with the Summary's hypotheses. There is no `Suggested.lean` at this stage.

Downstream use: 7.4(iv′), strategies for 𝒞_ℚ under (M) (the consumer ArithmeticTensorProductFormulaPartVII, from the README's Downstream consumers), 6 clauses: class → ArithmeticTensorPricesPartII §6.2; 𝒞_ℚ → ArithmeticTensorPricesPartII §8.4 with PlanarPricesInPositiveCharacteristic §4.2; mesh, batch → 6.1; (M) → 7.1; cost → 3.1; strategy, sound move → 3.8(d), (e) with 3.3–3.7 and 1.3, 1.4.

Downstream use: 2.7(v), the mixed repacking (same consumer), 6 clauses: fabric → 1.2; mixer → 2.3; deck → 2.5; bank → 2.7; repacking → 1.5; mixed → 1.4.

Downstream use: 4.3(ii), certificates (used by 5.5, 6.5 and 7.3), 5 clauses: bill → 4.1; quality → 4.3; rates → 4.1; weights → 1.3; soundness → 3.8(d).

**Copyright.** Wording compared at the 15 sampled locators and at six further passages (the docstrings of Net.lean, Technique.lean and Motion.lean against 1.3, 3.8 and 5.3; the comment in the proof of discount against the route of 5.3(f); ATG's statement of Lemma 10.1 against 8.1; ATG Section 10.4 against items 10, 14 and 17 of 8.2): no shared run of words beyond what a formula forces.

Source independence: 21 passages compared with 3 sources, none shared; largest share OAI26lib, all 37 locator lines of Layers 1–7 (the two sections of Layer 8 cite ATG and OAI26 in their text); contents compared with OAI26lib's files of the folder Press: independent (a library has no chapter order beyond its imports; the layers regroup the files by subject, and the order within Layer 2 is forced by the dependency lines named above).

Research link: Layers 1–7 restate the geometric half of the compression ("press") of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headline targets. The field is mathematics (metric geometry of classes of pseudometrics, harmonic analysis on 𝔽₂-vector spaces, combinatorics).

Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none. The statement of the filed §1 is carried as the citation of its owner: the filed text itself gives its route as Part VII §§9–11 and says that form (ii) of Part VII's §11 is this statement, and the Remark of 7.1 states it in prose under that name (C03 on its tense). The filed citations of Part IV and Part V, which name no roadmap the checks can resolve, are carried as the design report's table says: the mesh is defined here (6.1), the class 𝒞_ℚ and the CN clause are cited at the owners the filed text also names (ArithmeticTensorPricesPartII §§6.2, 8.4; Part II §4), and the addition to RegretMinimizationAndEquilibria is planned here. The filed "variance" is "centred dispersion", a rewording that avoids `TauCeti.variance`. The filed Check of §7 ("mean distance at most 1") is carried as (M − 1)/M < 3, which is sharper and true.

## Not verifiable

- Elaboration: this lane does not elaborate, and the design has no Lean file.
- OAI26lib was read as text. Whether a `sorry` or an added axiom lies beneath the declarations named is not something I could check; the statuses "proved in OAI26lib" rest on reading.
- Outside the sample I did not open the OAI26lib files of 1.1 (beyond Lane.lean's definitions), 1.3 (Facts.lean), 2.1 (Walsh.lean), 3.2–3.4, 3.6–3.7 (beyond Fee.lean), 4.1–4.2 (Bill.lean, Energy.lean), 5.1, 5.4–5.5, 6.1–6.2, 6.4, 7.1–7.4, nor the files behind the Remarks of 7.1 and 7.4 (Result, Tune, Iteration, Compressed, Finale, FeedbackAPI, Mesh, MeshProof). The mathematics of those sections was recomputed from the README (table above); the claims of the two Remarks about where the hypothesis on flats occurs in the library were not checked.
- The sentences about what Parts IV, V and VII contain were compared only with their filed texts on the board, which have no design yet.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "231d097ab3f24b8a641b79ac7d6573e316036eb6", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
