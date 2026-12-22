<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42397#issuecomment-7958928723 -->
Review (claude) of 9604269

Verdict: accepted

**Source independence:** 21 passages compared with 1 source this round (OAI26lib; Layer 8 against ATG and OAI26 in the first round, text unchanged), none shared; largest share OAI26lib, all 37 locator lines of Layers 1–7; contents compared with OAI26lib's files of the folder Press: independent (a library has no chapter order beyond its imports; the layers regroup the files by subject, and the order within the layers is forced by the dependency lines named above).

**Research link:** Layers 1–7 restate the geometric half of the compression ("press") of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headline targets. The field is mathematics (metric geometry of classes of pseudometrics, harmonic analysis on 𝔽₂-vector spaces, combinatorics).

**Summary.** The design is accepted: both findings of the first round are repaired, and a second pass over the repaired passages, the fifteen sampled targets, the headline theorems and the two Remarks the first round left unchecked found no false statement, no unsupported citation and no departure from the filed text. Every supplier section it cites exists at main or at the open head and states what is used, and every library name exists at the pins. There are four small corrections and two format notes, none blocking; the package stage applies them.

## The findings of the first round

- **F01 (P2), the CN inequality cited without the section sign: repaired.** The `*Needs:*` line of 5.2 now reads "ArithmeticTensorPricesPartII §§6.2, 8.4; ArithmeticTensorProductFormulaPartII §4.5; PlanarPricesInPositiveCharacteristic §4.2", and the Dependencies of Layer 5 "5.2 needs ArithmeticTensorPricesPartII §§6.2 and 8.4, ArithmeticTensorProductFormulaPartII §4.5, and …". No unsigned "PartII 4.5" or "PartIII 6.1" is left in the README or the plan. The section check now reads ArithmeticTensorProductFormulaPartII at its open head (output below). At that head §4.5 is "The CN inequality for classes of pseudometrics", and its clause (f) states the inequality for a member of a class as in ArithmeticTensorPricesPartII §6.2 with o at fraction t; at t = 1/2, times 4, it is the route's 4d(m, z)² + d(a, b)² ≤ 2(d(a, z)² + d(b, z)²).
- **F02 (P2), "division of naturals rounds down": repaired.** The Counting bullet now reads "for naturals a and b, ⌊a/b⌋ is their quotient rounded down, with ⌊a/0⌋ = 0, and a quotient written without these brackets is a quotient of real numbers". I reread every quotient: the brackets occur only in the level of 1.3 and its two Checks; total/#X, #s/4, #s/8, 2^k/2^(j+1), M·π/16, 16·2^k/M and M/4 are real, as OAI26lib has them (Press/Net.lean, mean; Press/Geo/Motion.lean, FairMotion and Cost.segment). The two instances of the first round now hold: the port rates of 1.4 are 1/2, and 5.3(g) at #s = 4 reads 0.00004 ≤ 0.005.
- **C01, the status of the cited CN clause: repaired.** "T1 given ArithmeticTensorProductFormulaPartII §4.5 (cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), T2)". At the open heads, Part II §4.5 has "Status: cited: the statement from ArithmeticTensorProductFormulaPartIII §6.1(a) …" and Part III §6.1 has "Status: T2". (C02 below is what remains.)
- **C02, the locator of 2.6(ii): repaired.** "Pr/Score.lean (diff)" is added.
- **C03, later parts in the present tense: repaired.** Parts IV, V, VII and IX are "to state", "to build", "to construct", "to name" throughout, and Scope and ownership has the separate list "Left to later parts of the family, which are to state them". One sentence of 3.6 still speaks of a later part's objects without naming it (C03 below).
- **C04, the `*Needs:*` line of 2.5: partly repaired, for a reason that holds.** The remark is gone; the line reads "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)". The signed id cannot stand on that line before the unit exists (C01 below).
- **C05, two plans of one addition: nothing to change at this stage** (C04 below).
- **C06, the Check of 3.7: repaired.** The new Check ("With kept_0 = 3 and kept_1 = 5 an outcome needs W′ ≤ 3, and its cell loads are bounded by the piles in mode 0 …") is true against OAI26lib's Outcome (both modes bound W′; the piles are taken at the best mode, which is 1 only if kept_1 < kept_0) and separates both wrong variants.
- **N01, the table under Downstream consumers: repaired.** The sentence above it says that the left column holds no id of this roadmap.

The repaired pattern of F01 (an unsigned id after a roadmap's name) and of F02 (a convention wider than its uses) occur nowhere else: every cross-roadmap citation on a `*Needs:*` line or in a Dependencies paragraph carries the full name and `§` or `§§`.

## C01 — The `*Needs:*` line of 2.5 names a layer and a description where one section is used

A scheduler that reads the line sees all of Layer 2 of RegretMinimizationAndEquilibria as the prerequisite of the short deck, while the route, the Status line and the Dependencies paragraph of the same section cite §2.3. The reason given for leaving it is right: on main, Layer 2 of RegretMinimizationAndEquilibria ends at §2.2 (the minimax theorem, no-regret self-play), and its README mentions no 2.3, so the id is free but the section does not exist until the package writes the unit.

When the package writes the addition, the line becomes `RegretMinimizationAndEquilibria §2.3`, and the full statement with its route moves from Exact supplier contracts into the unit; the contract keeps what 2.5 uses, part (a) at ε = 1. I rechecked the planned statement: with η = ε/R and y = η·M ∈ [0, ε], e^y ≤ 1 + y + y² ≤ 1 + (1 + ε)y (at y = 1, 2.718 ≤ 3), so Σ_t M(i_t, j) ≤ (1 + ε)·Σ_t ⟨q_t, M(i_t, ·)⟩ + (R/ε)·ln #J, and N ≥ R·ln #J/(ε²v) turns the last term into at most ε·v·N. The weights exp(+η·cumulative payoff) are those of §1.2 there.

## C02 — "T2" is used in 5.2 and in the supplier contract, and the Conventions define only T1

The Status line of 5.2 ("… §6.1(a), T2") and the contract of ArithmeticTensorProductFormulaPartII ("status T2 there") use a status the reader of this README has no definition for: the Conventions bullet "Sources and status" defines T1 and "T1 given X" only. One clause there would do, in the sense the cited roadmap uses (the statement is exact and the route is the library's, its main steps named), or the two places could say "an outline there".

## C03 — The sentence of 3.6 on wire templates names neither the part that is to state them nor a locator

"Fees abstract the widths and the price clause of the wire templates of the family, where a counter is the sum of two error counters" is the only place where the README speaks of wire templates before Scope and ownership, and a reader cannot tell from it that they belong to ArithmeticTensorProductFormulaPartIV, which has no text yet. The second half is true of the library: the fee of a stamp ticket has counter lo + hi (OAI26lib, Press/Sale.lean, fee, line 43 of its extraction), a file the References do not list for this section. Would say "… of the wire templates that ArithmeticTensorProductFormulaPartIV is to state; in OAI26lib the counter is the sum of the two error counters of a ticket (Pr/Sale.lean, fee)".

## C04 — Two parts of the family plan the same unit of RegretMinimizationAndEquilibria

The filed text of ArithmeticTensorProductFormulaPartIV carries multiplicative weights against best responses as an addition after §2.2 as well, with balanced splits as a second part; it has no design yet. The second to merge renumbers its addition and its citations. The plan's entry for the addition already says that whichever reaches the supplier first writes part (a) and the other cites it.

## N01 — A 𝒞-mesh is defined "on a finite set P", and a pseudometric family has no members on the empty set

In 6.1 the centre property quantifies over the members of 𝒞 on P, and the Conventions define 𝒞(S) for nonempty S only. Every use has M ≥ 2 (a batch) or M ≥ max(2, d)^r, so nothing depends on it; "a nonempty finite set P" would close the case.

## N02 — The locator line of 2.2 says that OAI26lib "uses these sums" in dispersion_eq

OAI26lib proves its form of 2.6(i) through the correlation identity (Press/Discrepancy.lean, mass_corr and dispersion_eq, with corr of Press/Walsh.lean); the sum of a character over the packet subgroup, 2.2(a), is there as the penalty (Press/Greedy.lean, loss), and the coset identity 2.2(c) is this roadmap's own, as "deduced here" says. Would word the second half "OAI26lib reaches 2.6(i) through the correlation identity (Pr/Discrepancy.lean, mass_corr, dispersion_eq)".

## Verified sound

Notes of a maintainer for this review: none.

Supplier-order check, on the README as it stands:

```text
candidate: ArithmeticTensorProductFormulaPartVI is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 296 edges, 0 problem(s)
```

Section check, on the README as it stands:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at c4face1); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against f2816f450a66 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The one citation found nowhere, RegretMinimizationAndEquilibria §2.3 in the route of 2.5, is the planned addition (C01).

**Principles.** Statements are for pseudometric families and classes, with 𝒞_ℚ beside them; nothing is stated under the failure of a flat; no roadmap is planned again; Parts IV, V, VII and IX appear in prose only, as planned; no algorithm; no Lean file at this stage; no machine path in the README, the plan or the manifest. The planned supplier statement is a new §2.3 at the end of Layer 2 of a roadmap on main, and the README holds no gap token and no contract of the "must provide" kind.

**Supplier citations, each opened at main or at the open head (PlanarPricesInPositiveCharacteristic has a new head since the first round and was reread).**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four properties; insertion as d(a, ∗) = t·d(a, b), d(∗, b) = (1 − t)·d(a, b); the laws of its §6.1 are Busemann convexity and the crossing inequality, both 0 ≤ 0 for the zero pseudometric |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | d_p(a, b) = p(E_ab(2)); (a) laws; (c) compactness and insertion with q(x) ≤ (1 − t)·p(x by f) + t·p(x by g) |
| Conventions, 3.5, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: pull-backs and multiples |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes, as step 1 of its route | "Let 𝒞_K be the class of the wire pseudometrics of dual-test prices over K on nonempty finite sets of sites", with the four properties derived |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head) | yes, clause (f) | any t, used at t = 1/2; status "cited" |
| 5.2 (Status, Scope, contract) | ArithmeticTensorProductFormulaPartIII §6.1(a) | yes (open head) | yes | the same inequality with d(o, x) = t·d(x, y); status T2; earlier in the merge order than Part II |
| 5.2 (route) | CATZeroSpaces §1.1 | yes (main) | yes | "Midpoints with the CN inequality" |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | walsh; walshCoeff as an average; expansion; Plancherel; normalised convolution with product coefficients |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: the transform of the indicator of U is #U times the indicator of U^⊥ |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | Hedge, weights exp(η·S), regret ≤ Δ·(T·log n/2)^(1/2) |
| 2.5 | RegretMinimizationAndEquilibria Layer 2, planned §2.3 | Layer 2 yes; §2.3 planned | planned addition | C01, C04 |

**Library declarations opened at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c). Tau Ceti: `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` (Analysis/Fourier/BooleanCube/Walsh.lean); `TauCeti.expect_mul_eq_sum_walshCoeff`, `TauCeti.variance` (Plancherel.lean); `Submodule.sum_addChar_dotProduct` (InformationTheory/Coding/CharacterSum.lean: it asks `[IsDomain S]` and `ψ.IsPrimitive` and gives #C on the Euclidean dual and 0 elsewhere, which at R = ZMod 2, S = ℝ is 2.2(a)). Mathlib: `ZMod.card` (Data/ZMod/Defs.lean), `Fintype.card_fun`, `AddChar.sum_eq_ite`, `AddSubgroup.toZModSubmodule`, `Equiv.sumArrowEquivProdArrow`, `Real.add_one_le_exp`, `Finset.sum_mul_sq_le_sq_mul_sq`, `exists_nat_ge`, `tendsto_pow_const_div_const_pow_of_one_lt`, `Nat.findGreatest`, `Nat.ceil`, `Filter.eventually_all`: all found.

**Sources: the seeded sample, 15 targets, all read at the locator** (OAI26lib at commit 25d68c0, each file as text).

- 1.1: Press/Lane.lean has top (clears the coordinates below u), heads, packet, card_packet (2^u), card_heads (#heads·2^u = 2^k), sum_packet_succ, sum_packets, sum_packet_translate, packet_zero, top_top and top_minor. Agrees, API included.
- 1.2: Press/Net.lean has Port, rev, Frame (a base and a lane for each base and port), Fabric, send (the lane added on the left), Good for frames and for fabrics, walk (sends applied in order). Agrees.
- 1.5: Press/Pack.lean has Frame.pack and Fabric.pack through an additive equivalence, good_pack, total_pack, rate_pack, W_pack, energy_pack, n_pack, potential_pack. Agrees; the level and V follow from these.
- 2.2: no declaration of OAI26lib states it, as the locator line says; (a) is the Tau Ceti lemma above (N02 on the wording of the line).
- 2.3: Press/Lane.lean has Mix (an additive equivalence with the stripe condition) and Mix.nonempty for n = h + k; Press/Greedy.lean has loss (the sum over packet u 0), total, loss_nn, loss_le, total_le. Agrees; the converse of existence is a count of elements.
- 2.5: Press/Deck.lean has rounds = (n + l + 1)·2^k, the step 1/(2(k + 1)·2^k) with e^x ≤ 1 + 2x on [0, 1/2], and short_deck with the bound rounds·4(k + 1). Agrees.
- 3.1: Press/Pattern.lean has Market (cost in ℚ and positive, 2 ≤ #S, connectedness as an induction along supplies, ε > 0) and Shape (R, L, C, T). Agrees.
- 3.2: Press/Pattern.lean has Layout, Trace, Routes, Plan, Pattern, pullNode (lane shift added to the cell's lane), box. Agrees.
- 3.3: Press/Pattern.lean has shift (one step along the out-port of the trace's direction, none if internal), oldAt, supplyAt, Hosted (place, old, supply, inject over old out-pins and (box, supply) pairs), Valid (partition, graph, bij, hosted). Agrees clause by clause.
- 3.7: Press/Fee.lean has Routes.kept, kept, best (1 exactly when kept_1 < kept_0), pile (mass plus twice the fee widths), Outcome (loads against the piles in the best mode; W′ against both modes). Agrees.
- 4.3: Press/Geo/Rates.lean has wRate, vRate, nRate with the constants of 4.1, weighted, Quality, Quality.sound (the constant at least a·cost, c_n and a·#R), delta_tends, Series, Series.eventually_sound (strict inequality at δ = 0). Agrees.
- 5.3: Press/Geo/Motion.lean has Cost (interval, bonus, stationary with 1 − 8(1 − rate)), Cost.segment, match_price; Press/Geo/Discount.lean has waist with the constants 999/1000, 1/2, 99/100, 1/20, 9/10 and discount with w = 1/100 at far directions. Agrees.
- 6.4: Press/Geo/Refresh.lean has the layout (active on the subpack, body and exits at the points of their bundles), link (a chosen exit, self-link otherwise), route (old cables along the first connector copy, supplies along their mesh direction, the tags as stated), the pull, and the stencil over walks of length up to k + 2; Press/Geo/RefreshMove.lean has cap, hub, quoted (3M·drift + 100·Ξ from 48·Ξ) and billing. Agrees.
- 7.2: Press/Geo/Strategy.lean has dirs, size, growth, size_le, batch_exists (r = 20·4^i). Agrees.
- 7.4: Press/Geo/Strategy.lean, the instance of the strategy class, with the order of choices as stated. Agrees.

Also read, to close what the first round listed as not opened: Press/Stencil.lean against 3.4, the structure Bill of Press/Geo/Bill.lean against 4.1, Quote and Fair of Press/Technique.lean against 3.5 and 3.6, the sites, placement walks, caps and shape of Press/Geo/Shrink.lean against 5.1, Euc/Mesh.lean against 6.1 and 7.1: all agree. The two Remarks: the failure of a flat occurs in the folder Press only in FeedbackAPI.lean (the class), Technique.lean (the strategy class), Geo/Strategy.lean (batch_exists and the instance), Result.lean (the instance, which ignores 1 ≤ k), Iteration.lean (compressed) and Tune.lean (armed, where the strategy is taken for the rates the stamp class gives); the cycles are 501·S and the target is E/r^4000 (Iteration.lean, Compressed.lean); Finale.lean ends with feedback from a compressed scale and a deployment; the only meshes constructed are those of Euc/MeshProof.lean, under the failure of a flat. All as the Remarks of 7.1 and 7.4 say.

The author flagged no locator as unverified.

**Adversarial pass (sampled targets, headline theorems, repaired passages).** Rows of the first round with computed values were relied on for the sections neither sampled nor changed (2.1, 2.4, 2.6, 2.7, 3.5, 3.8, 4.2, 5.1, 5.5, 6.1–6.3, 6.5, 7.3); I recomputed each of them once more while reading and found the same values.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Counting convention (repaired) | level on the loop of 1.3; empty fabric; port rate of 1.4; 5.3(g) at #s = 4 | ⌊4/2⌋ + 1 = 3; ⌊0/0⌋ + 1 = 1; 2^(k−1)/2^k = 1/2; 0.00004 ≤ (4/8)·0.01 | holds | none |
| 1.1(iii) | k = 2, u = 1; k = 0; u = k | H_1 = {00, 01}, P_1(01) = {01, 11}, 2·2 = 4; 1·1 = 1; τ_k = 0, one packet of 2^k | holds | none |
| 1.2 | ℤ/3 with lanes (1, 2) and (1, 1); widths (1, 0) | 1 + 2 ≡ 0; 1 + 1 = 2; in-width 0 ≠ 1 | Checks true | none |
| 1.3 API | loop on ℤ/2; all bases dead | n·level = 6 = 2W + n; Σ rate = 2 < 3·1; 0 = 1·0 | holds | none |
| 1.4 Check | k = 6, 7 | 1.5·64·63 = 6048 ≤ 7168; 1.5·128·127 = 24384 > 16384 | holds | none |
| 1.5(iv) | swap of 1 and 2 on ℤ/4; σ then σ′ | 0↦2, 1↦3, 2↦1, 3↦0, not a translation; composite lanes X″ → X is σ∘σ′ | holds | none |
| 2.1(ii) | s = {1} ⊂ ℤ/2; s = {0} ⊂ ℤ; s empty | −1 (s + 1 ≠ s); c(0) ∈ {0, 1}; 0 | holds | none |
| 2.2(b), (c) | general; Γ = 𝔽₂², H = {00, 10}, f = 1_H | ĝ(w) = f̂(w)·Σ_H χ_w; 4·(4 + 0) = 16 = 2·(4 + 4); over H: 8 | holds | none |
| 2.3 | (1, 0, 1, 0); (2, 0, 1, 0); L(μ, 0) | L(id, 1) = 1 + 0; 2 ≠ 4 elements, no mixer; 2^(k+1) − 1 ≤ (k + 1)·2^k | holds | none |
| 2.4(ii) | the shear; k = 2 | (e_j + b)_j = 0, so an additive involution fixing P_j(0); ℓ_(j+1)(μ′) = ℓ_j(μ)·(1 + χ_w(μ(b))); 3 + 2 = 5 ≤ 9 | holds | none |
| 2.5(iii) (mixers) | n = k = 10; k = 0; n + l = 0 | R/v = 1024, ln 1023 = 6.93, N = 11264 ≥ 7097; Hedge needs 1024²·6.93/8 ≈ 9.08·10⁵; Σ = N ≤ 4N; no column | holds | none |
| 2.7(v) (mixers) | the pack of 1.4 at k = 7 | loss 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² = 4 + 1 + 1 ≤ 2·4 | holds | none |
| 3.1 | two sites, one supply; two supplies | "equals t" passes vacuously, not connected; connected | Check true | none |
| 3.3 | against Hosted and Valid | four clauses of hosting = place, old, supply, inject | agrees | none |
| 3.6, 3.8 API | 𝒞′ ⊆ 𝒞; zero demand | 𝒞-quotes ⊆ 𝒞′-quotes, so fair for 𝒞′ ⇒ fair for 𝒞 and sound for 𝒞 ⇒ sound for 𝒞′; Σφ ≤ A·0 forces φ = 0 | holds | none |
| 3.7 (repaired Check) | kept = (3, 5); (3, 3) | 5 < 3 false, mode 0; W′ ≤ 3; tie gives mode 0 | holds | none |
| 4.2(i), 4.3(ii) (certificates) | each step; r = 0, 1 | N·Ξ ≤ 8(2W + n); N·Σdrift² ≤ (8n/2^k)·9(k + 1)·energy = δ²V²; √2·8 ≤ 16; 8V² ≤ 9V²; W-rate a(q₀ + r + 1600r + 2ε₀) + 32bαr; 0.999992a; 1601.999992a + 32bα | holds; the Summary's two inequalities are c_W ≤ ρa and c_V(δ(k)) ≤ ρb | none |
| 4.3(iii) | r = 0, 1; δ(k) | c_V(0) = 3bα(1 − r); δ(0) = 8.485, δ(10) = 0.8795, δ(20) = 0.0380 | holds | none |
| 5.2(e) (waist, repaired citation) | t = 1/2 at z = c, y; ℓ∞ four points; zero class | 4d(m, c)² ≤ 0.001999, d(m, c) ≤ 0.0224 ≤ 0.05; 4d(m, y)² ≤ 3.001999, d(m, y) ≤ 0.8664 ≤ 0.9; 0.95 ≤ 0.99; ℓ∞: CN at o = c, z = y would read 1 ≤ 0; 0 ≤ 0.99 | holds | none |
| 5.3(f) | far label; not far; far direction | 0.99 + 0.01 = 1; 0.999 ≤ 0.99992; 1 ≤ 1.00992 | holds | none |
| 5.3(g) | pointwise at (∗, ∗); the sum; second claim | equality; #s(1 − q₀) − (#s/2)ϱ ≤ #s(1 − q₀) − (#s/8)ϱ ≤ (#s/8)w(d), as ϱ ≥ 0; Σ_d μ_d·((#s/8)w(d) − Σ_i w(x_i)) ≤ 0 by (enough) | holds | none |
| 6.2 | k = 3; one base; the count | cut(0) = cut(1) = 3, cut(3) = 1, cut(9) = 0; P_j = 2s(1 − 2^(−(j+1))); Σ #H_span ≤ (1 + 2·2)·#live = 5·#live ≤ 8·#live | holds | none |
| 6.4(v), (vi) | the cost of a demand at a centre c | Σ_i Σ_ρ vol·q(c, point) ≤ (16·Ξ/M + drift)·3M = 48·Ξ + 3M·drift ≤ 100·Ξ + 3M·drift | holds | none |
| 7.1 | zero class; path on 2^r points | closed, pull-backs and multiples of 0 are 0, insertion at distance 0, both laws 0 ≤ 0; d = 2, M = 2^r = max(2, 2)^r | a class with (M_𝒞) | none |
| 7.2 | d = 0, 1, 2; i = 1 | size_0 = 112, 128, 144 ≤ 1024; #D_1 = 9⁴ = 6561, size_1 = 104992 ≤ 144⁴ = 429981696 ≤ 2^40; 16(2x + 1)² ≤ 256(x + 1)² | holds | none |
| 7.3(iii) | shrink and refresh phases | 1.000001·0.999992 = 0.999992999992 < 1; 1.00001·0.999992 = 1.00000199992 > 1; 1633.999992 ≤ 2500; β_(i+1)·3α_i = β_i·3α_i/(3α_i + 1) < β_i | holds | none |
| 7.4(iv) (strategies) | least last; M ≥ 2; zero class | ln 10⁴/ln 1.000001 ≈ 9.21·10⁶; max(2, d)^r ≥ 2; every x ≥ 0 is a quote, a strategy exists | holds, not vacuous | none |
| planned supplier §2.3 | y = 1; y = ε; ε = 1 | 2.718 ≤ 3; 1 + ε + ε² = 1 + (1 + ε)ε; (1 + 1)vN + vN = 3vN | holds for 0 < ε ≤ 1 | C01 |

**Duplication audit.** By object, on main and at the open heads: no roadmap has fabrics on lane groups, packet errors, linear mixers or decks, meshes with a centre property, sound moves or a strategy class. "Multiplicative weights" occurs on main only in the reference list of RegretMinimizationAndEquilibria and in PolicyGradientMethods' identification of natural policy gradient, which states no regret bound. What the libraries have is cited, not restated: the Walsh calculus and the code orthogonality (Tau Ceti), `AddChar.sum_eq_ite` (Mathlib). No open pull request changes this roadmap, drops an id it cites, or defines one it cites in a revision only.

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII (open), ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy (main); shared objects: the CN inequality for classes, owner ArithmeticTensorProductFormulaPartIII §6.1(a), cited by ArithmeticTensorProductFormulaPartII §4.5 and from there here; the class 𝒞_K, owner PlanarPricesInPositiveCharacteristic §4.2 (route step 1); nothing else shared.

**Completeness.** Every section has a `*Needs:*` line, its hypotheses in the sentence and a locator; every layer its Dependencies. The organisation is the roadmap's own: the README does not say that it follows a source, no layer is named after a file or a chapter, the mixers (filed last) stand in Layer 2 because they need only Layer 1, and the order inside Layers 2, 4, 5 and 6 is forced by the dependency lines (2.3 needs 2.1 and 2.2, 2.4 needs 2.3, 2.5 needs 2.4, 2.6 needs 2.5, 2.7 needs 2.6; 5.3 needs 5.2, 5.4 needs 5.3, 5.5 needs 5.4). Elaboration: not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** Certificates (4.3(ii) with 4.2(i)), the waist (5.2(e)), strategies from meshes (7.4(iv)), mixers (2.5(iii) with 2.7(v)); each is stated in the layers with the Summary's hypotheses and constants. There is no `Suggested.lean` at this stage, so no padding probe applies.

Downstream use: 7.4(iv′), strategies for 𝒞_ℚ under (M) (the consumer ArithmeticTensorProductFormulaPartVII, from Downstream consumers), 6 clauses: class → ArithmeticTensorPricesPartII §6.2; 𝒞_ℚ → ArithmeticTensorPricesPartII §8.4 with PlanarPricesInPositiveCharacteristic §4.2; mesh, batch → 6.1; (M) → 7.1; cost → 3.1; strategy, sound move → 3.8(d), (e) with 3.3–3.7, 1.3 and 1.4.

Downstream use: 2.7(v), the mixed repacking (same consumer), 6 clauses: fabric → 1.2; mixer → 2.3; deck → 2.5; bank → 2.7; repacking → 1.5; mixed → 1.4.

Downstream use: 4.3(ii), certificates (used by 5.5, 6.5 and 7.3), 5 clauses: bill → 4.1; quality → 4.3; rates → 4.1; weights → 1.3; soundness → 3.8(d).

The Summary names the three end goals and the chain to them (Part VII, Part IX, Part III) in its first two sentences. The roadmap names are those under which the board placed the three texts the filed text calls ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; ArithmeticTensorProductFormulaPartII's open README uses the same three names.

**Copyright.** Wording compared at the 15 sampled locators and at six further passages (the docstring of packet in Press/Lane.lean against 1.1; those of load and level in Press/Net.lean against 1.3; that of Valid in Press/Pattern.lean against 3.3; those of FairMotion and Cost in Press/Geo/Motion.lean against 5.1 and 5.3; the comment on the order of choices in Press/Geo/Strategy.lean, line 154 of its extraction, against 7.4; the docstring of quoted in Press/Geo/RefreshMove.lean against the route of 6.4(vi)). The longest shared run is four words ("series with fixed amplification"), in a list of five choices whose order is the content. Layer 8 was compared with ATG and OAI26 in the first round; its text has changed by one sentence's tense. Nothing is taken over as it stands: no table, figure or list of a source.

Source independence: 21 passages compared with 1 source this round (OAI26lib; Layer 8 against ATG and OAI26 in the first round, text unchanged), none shared; largest share OAI26lib, all 37 locator lines of Layers 1–7; contents compared with OAI26lib's files of the folder Press: independent (a library has no chapter order beyond its imports; the layers regroup the files by subject, and the order within the layers is forced by the dependency lines named above).

Research link: Layers 1–7 restate the geometric half of the compression ("press") of the OpenAI mathematics collection's Lean library (OpenAI, 2026), whose manuscript form is Lemma 10.1 of *Arithmetic tensor geometry* (OpenAI, 2026) and Theorem 13.1 of *Euclidean geometry in the asymptotic spectrum of tensors* (OpenAI, 2026); README Layer 8 and those texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries all four headline targets. The field is mathematics (metric geometry of classes of pseudometrics, harmonic analysis on 𝔽₂-vector spaces, combinatorics).

Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none. Every constant, hypothesis and quantifier order of §§2–11 is in the layers as filed, the statements about prices as the case 𝒞 = 𝒞_ℚ of the forms for families and classes (the Conventions say so, and 3.5, 5.2(e′), 5.3(f), 5.5(j), 6.5(vii) and 7.4(iv′) state the case). The statement of §1 is in the Remark of 7.1 with its owner, as the filed status gives it (route: Part VII). The filed citations of Parts IV and V, which the checks cannot resolve, are carried as the rules for a supplier that is not on main ask: the mesh is defined here (6.1) with the sentence that Part V is to construct it, and the multiplicative-weights unit is planned for RegretMinimizationAndEquilibria. The Counting bullet is the filed line with one sentence added (corrected: F02 of the first round). The filed Check of §7 ("mean distance at most 1") is carried as (M − 1)/M < 3, which is true and sharper than what the mesh needs.

## Not verifiable

- Elaboration: this lane does not elaborate, and the design has no Lean file.
- OAI26lib was read as text. Whether a `sorry` or an added axiom lies beneath the declarations named is not something I could check; the statuses "proved in OAI26lib" rest on reading.
- The sentences about what Parts IV, V and VII are to contain (among them, in the Remark of 7.4, that for 𝒞_ℚ excluding the n-cube amounts to having no flat over ℚ in dimension n) were compared only with the filed texts of those parts on the board, which have no design yet.
- Not opened this round: Press/Facts.lean, Press/Walsh.lean, Press/Score.lean, and of Press/Geo the files Energy, ShrinkRoutes, ShrinkMove, Bundle, Probe, Diffuse and RefreshRoutes beyond its declaration list. The mathematics of the sections they stand behind was recomputed from the README (table above).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "96042692c42f89ddc19ecec9b19f0a0ba3ea1756", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
