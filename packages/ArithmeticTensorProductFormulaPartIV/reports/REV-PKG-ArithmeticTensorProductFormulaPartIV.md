<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43189#issuecomment-7963865313 -->
Review (claude) of d6ef099

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources, none shared beyond five words; largest share OAI26lib, 28 of 40 locator lines; contents compared with the file list of OAI26lib HeckeWeil/Flats and with the sections of ATG: independent.

**Research link:** The four classes and the stamp and deployment statements are the inputs of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, Section 9), whose flats enter that collection's assemblies on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups; README Summary and ATG Sections 9–11.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for ATG and its library (openai/math, unrefereed, read at commit 25d68c0). Field: mathematics (circuits, sorting networks, prices in a number-theoretic induction). Fit: the two Lean statements use only ℚ, `Fin` and lists.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text, `Suggested.lean` elaborates with `sorry` as its only warning, and neither of its two theorems closes under a one-tactic probe. Every library locator of the fifteen sampled sections was opened and matches the README, constants included; every manuscript locator was read at its printed page. There are four small corrections (two roadmaps adding the same section to RegretMinimizationAndEquilibria, a need of 9.2 that is a comparison, two needs lines to sharpen at the port, one label in an addition) and two format notes, none blocking.

## C01 — This package and ArithmeticTensorProductFormulaPartVI both add RegretMinimizationAndEquilibria §2.3, and both state its part (a).

A reader of RegretMinimizationAndEquilibria would find multiplicative weights against best responses twice, once under §2.3 and once under §2.4, if both units are applied as they stand; the second to merge renumbers its addition and its citations. The accepted design of ArithmeticTensorProductFormulaPartVI lists, under "From TauCetiRoadmap.RegretMinimizationAndEquilibria", "§2.3, a section this roadmap adds at the end of Layer 2", with the statement that is part (a) and the short-deck corollary of `additions/rme-mw-balanced-splits.md`, and its 2.5 uses it at ε = 1. That roadmap stands before this one in the merge order and by this README's own account uses none of its sections. The smallest settlement keeps one statement of (a): whichever unit reaches the supplier first carries (a) and (a′), and the other is reduced to what the first lacks (for this package, part (b) alone, with the citation of (a) following the id it then has). The package author's report records the same; it is repeated here so that the port applies it.

## C02 — The needs line of 9.2 names RegretMinimizationAndEquilibria as a prerequisite, while by the section's own account its route uses nothing from it.

An implementer reading "*Needs:* RegretMinimizationAndEquilibria Layer 2" (line 627), and "9.2 needs RegretMinimizationAndEquilibria §2.3" in the layer's Dependencies (line 689), would wait for that layer before proving 9.2. The paragraph after the route (line 625) says the bound "is not an instance of RegretMinimizationAndEquilibria §2.3(b)" and that the route "carries its potential argument through for the rounded and capped weights, with its own constants"; the Conventions (line 31) say that §2.3 "is what 9.2 is compared with". I checked the route on its own: the two choices raise the total by 4 per σ together, so the chosen one by at most 2|Σ|; the total stays below 2^(10h), so no cell is capped; and h²·ln(1 + 1/h) ≥ h − 1/2, h²·ln(1 − 1/h) ≥ −(h + 1) for h ≥ 2 give the stated bound. It needs only `Real.log`. Either move the supplier out of the needs line and the Dependencies sentence into the comparison paragraph (the contracts already say "9.2 is compared with (b)"), or say which step of the route uses §2.3.

## C03 — The needs lines of 2.1 and 9.2 name a whole layer of the supplier where the sections used are §§3.1 and 3.6, and §2.3.

Read as written, 2.1 waits for all of ArithmeticTensorPrices Layer 3 (the determinant sections 3.2–3.5, which it does not use) and 9.2 for the minimax theorem. The Dependencies paragraphs already give the exact ids. I tried the section form on a copy: the section check does not resolve §3.6 and §2.3 while the two units are not yet in the suppliers, which is why the layer form stands in the package. Once the port has applied the units, write `ArithmeticTensorPrices §§3.1 and 3.6` on line 110 (and, if C02 keeps a need there, `RegretMinimizationAndEquilibria §2.3` on line 627).

## C04 — The label "Short decks" of part (a′) of the addition to RegretMinimizationAndEquilibria is the vocabulary of one consumer.

A reader of RegretMinimizationAndEquilibria meets "deck" nowhere else: the word comes from the deck of mixers of ArithmeticTensorProductFormulaPartVI 2.5. The statement itself is in the supplier's generality (rows, columns, payoffs in [0, R]). A label in the supplier's terms would serve, for example "Few rows suffice" or "Sparse rows of small mean".

## N01 — The Check of 6.4 uses the comparison count of BooleanCircuitsAndBitArithmetic §5.3 and the offset code of 3.1, which the needs line of 6.4 does not list; mark them as used by the Check only.

## N02 — The new ArithmeticTensorPrices §3.6 cites OAI26lib at HeckeWeil/Flats/Near.lean, while the supplier's reference entry for OAI26lib lists other folders only; the port can append that folder to the entry.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartIV/Suggested.lean` from the content repository: two warnings, both "declaration uses `sorry`" (`HasBalance.cut`, `runLayers_mirrorLayers_sorts`), nothing else. No `set_option`, no sorry'd data, no `lemma`, imports are four Mathlib modules. The nine elaborated types were compared with README 2.1(a), 2.2(b), 2.2(i) and 4.1: same hypotheses, no section binder to lose (the file has no `variable`). The unit `additions/rme-mw-balanced-splits.lean`, appended to the supplier's `Suggested.lean` as it is on main, elaborates with `sorry` warnings only.

**Padding probe (both theorems).** On a scratch copy, `first | rfl | simp [Close, HasBalance] at * | infer_instance | exact hf.1 _ _ _` leaves the goal `∃ d, |∑ i, f i − ∑ i with lo i ≤ b ∧ hi i ≤ b, f i − 2^z·d| ≤ (2^z)⁻¹` for the cut; `first | rfl | simp [runLayers, mirrorLayers] | infer_instance` leaves both conjuncts for the network. Neither restates a definition, mirrors a Check or treats a boundary case. `mirrorLayers 2 = [(0,1),(1,3),(0,1)]`, `mirrorLayers 3 = [(0,1),(1,3),(0,1),(2,7),(1,2),(0,1)]` and `(mirrorLayers 4).length = 10` hold by `decide`.

**Headline theorems.** The Summary lists four. (1) the cut, stated (`HasBalance.cut`); (2) the mirror network, stated (`runLayers_mirrorLayers_sorts`); (3) exact deployment and (4) the stamp class, named in the module docstring as not statable, with the reason (gate counts by derivations over B₂; dual-test prices). I checked the reason at the pins: the pinned Tau Ceti has arithmetic circuits over polynomial semirings (`TauCeti.Circuit`, TauCeti/Computability/AlgebraicCircuit/Basic.lean) and comparator networks (`TauCeti.ComparatorNetwork`), no Boolean circuits or derivations and no dual-test prices; Mathlib has neither.

**Names at the pins.** `Nat.clog`, `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `SignType` (Mathlib/Basic/Sign/Defs.lean), `EuclideanSpace` (Mathlib/Analysis/InnerProductSpace/PiL2.lean), `Tuple.sort`, `Tuple.eq_sort_iff` (Mathlib/Data/Fin/Tuple/Sort.lean), `IsStable` (Mathlib/Order/Monotone/Defs.lean), `Filter.Eventually.and` (Mathlib/Order/Filter/Basic.lean), `GaussianInt` (Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean), `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `Nat.xor_lt_two_pow` (Lean core, Init/Data/Nat/Bitwise/Lemmas.lean), `TauCeti.ComparatorNetwork.apply_comp_of_monotone` and `sorts_of_sorts_bool` (TauCeti/Combinatorics/ComparatorNetwork/Basic.lean). The nine backticked names the README gives as its own are all declared in `Suggested.lean`.

**Sources: the seeded sample.** All fifteen sampled sections were read against the library files at commit 25d68c0 and, where cited, the manuscript:

- 1.1, 1.2: Scale.lean. The structure has the 21 numbers and the 27 conditions of (a), with gap 10^18 and h = p^10000, P = 2^h·h/s⁴, q = H/p^20; `Large` is four nested `∀ᶠ … in atTop` in the order M, R0, R, dS; `mono`, `and`, `exists_scale` (the last with 1 ≤ k). ATG 9.1 (p. 35) has V = 2^h, T = 2^((log h)^4), H = h^K, P = V/h^A.
- 2.2: Balance.lean. `Balance` has the low and high clauses as written; `cut`, `pair`, `unit`, `scalar`, `pi`, `sigma`, `sum`, `high_of_ent`, `mono`, `transfer`, `zero` exist. ATG Definition 5.1 (p. 12), 9.2 and Lemma 9.2 (p. 37), Corollary 5.11 (p. 17) read.
- 3.2: CheckSpec.lean. `Checks`, `Call`, `Call.Valid` (dst bijective and tgt(dst i) = src i), `eval`, `idle`, `Tagged` as written. ATG Section 11 (p. 50): the tagged permutation of its reference [32, Definition 8.1], with 2^g words and an address at each output.
- 3.3: the constants 1 (Wire/Basic.lean, `Gates.binary`, `Gates.unary`), 64·(1 + |α|)·(width β + width α) and 65536·|ι| (Sign.lean, `Gates.truth`, `Gates.prod_sign`), 16·max(span x, span y) (Wire/Nat.lean, `addNat`, `ltNat`, `subNat`), 2048 and 65536 (Wire/Arith.lean, `mulNat`, `qrNat`), 65536·(1 + clog m) (Wire/Int.lean, `svalue`), 1024·width (Wire/Bus.lean, `Ready`).
- 4.1: Sort/Pass.lean. `Pass` (bit, mask, the mask's bit set), `peer` by XOR, `step`, `network (h+1) = network h ++ pivot h true :: merge h`, `merge (h+1) = pivot h false :: merge h`, `length_network ≤ h²`, `perm`, `sorted` for a key into a linear order.
- 5.1, 5.2: Paid.lean has the eight rules with the costs written (wires: dist·clog; mix: 8·k·r·clog; place: r·a) and `const`, `congr`, `mul_left`, `weaker`, `prod`; Barrier/Sound.lean has `bound : Paid L.view f a → H.val L f ≤ bit a` with bit a = a·log 2 (Barrier/Bit.lean), proved by induction on the rules.
- 6.2, 7.1, 7.2, 7.4: FeedbackSpec.lean (shellExp = r³·E, planCost = E/J⁶, `Cmd.eval`, `Plan.eval`), SpeedSpec.lean (fastPublic = T^100000, fastExp = E·s^300, fastCost = fastExp/H, `Fast.eval`), TripSpec.lean (`pole`, `railView`, `returnRail`, `socketView`, `Trip` with r^900, s^500, r^500). ATG Sections 6–8 occupy pp. 18–33; Corollary 8.5 is the statement on opposite coordinate terminals.
- 8.1: Goal.lean (`SpeedAPI`, `DiagonalAPI`, `BarrierAPI` with 2 ≤ k), Press/FeedbackAPI.lean (1 ≤ k), Euc/Frame.lean (`Flat`), Press/Result.lean (the instance from `Technique`, `Stamp.API`, `DeployAPI`), Diag/Close.lean (`diagonalAPI`, which holds at every k and scale, as the README says), Proof.lean (`api`).
- 9.2: Deploy/Ballot.lean. `accrue` is w + w/h + 1 or (w − w/h) + 1, `step` caps at 2^(10h), `vote` is true exactly when the score for true is smaller, `posted`, `discrepancy : 2h·wins ≤ (h + 2)·visits + 10h³`.
- 9.4: TaskSpec.lean (`Processor`, `Job`, `Roster`, `Tasks` with the quota clause, `Deploy`, `DeployAPI`), Deploy/Result.lean (`schedule`, `schedule_eval`, `deploy`, `deployAPI` taking no class). ATG Section 9 (p. 36, the paragraph on checking a machine by sorting) and 10.6 (p. 47).

The printed page numbers of the manuscript agree with the running heads at pp. 12, 17, 18, 33, 35, 36, 37, 39, 47 and 50. Beyond the sample I read StampSpec.lean and Stamp.lean for the fourth headline: `Market`, `Request`, `Quote`, `Key`, `Form`, `Sound`, `Offers` and `API` match 10.1–10.3 clause by clause (hardware B·(1 + w + b)·(1 + clog(w + b))^100; N before D, L, H; B after).

**Adversarial table** (sampled targets, headlines, additions).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 free values determine a scale | the five derived inequalities; exponents of P, q, P/q/T | 2^dS ≥ dS² for dS ≥ 4; S ≥ g³·M; 2^23 = 8388608 > 23⁵ = 6436343; exponent of P/q/T = h + 10020·dp − 4S − 10S² − S⁴ > 0 as h ≥ g·S⁴ | true | none |
| 1.2 (i), (ii) and its Checks | k = 0; Q = [R0 ≥ M²] | no scale at k = 0, so Large_0(false); for M > max(B, g), R0 = g·M ≥ B and g·M < M² | true; (ii) needs k ≥ 1 as stated | none |
| 2.1 (ii)–(vi) and Checks | 3 × 1/4 at z = 2; 0, 1/2, 1 at z = 1; i < 0 in (iii); i of both signs in (vi) | 3/4: d = 0 leaves 3/4 > 1/4, d ≠ 0 leaves ≥ 13/4; ⌈log₂ 3⌉ = 2 gives z′ = 0, and |3/4 − 1| ≤ 1; |−1 − 2d| ≥ 1 > 1/2; error 2^(i−z) ≤ 2^(−z′) and multiple 2^(z+i), z + i ≥ z′ | true | none |
| 2.2 (i) cut (headline 1) | tests t(l) = [l > b] at c = −(z + m); t(l, u) = [l ≤ b < u] at c = z + L·m; empty I; f = 1, lo = 5, L = 1 | low tail ≤ 2^(−z); high part ∈ 2^z·ℤ; empty: 0 ≈ 0; m ≥ 5, b = 4 forces z = 0, 1 ≈_0 0 and 1 not 1-close to 0 | true | none |
| 2.2 (vii) and the Check on weights | f = (1, −1), lo = (0, 1) | Σ 2^l·|F_l| = 3, least mass 2; with mass 0 the cut at b = 0, z = 1 would give 0 ≈_1 1, false | true; the wrong model is excluded | none |
| 2.2 (iii), (iv), (v) | product, one term 1/2, sum over J | (Σ 2^(Ll)|F_l|)(Σ 2^(Ll′)|G_l′|) ≤ 2^(m+n); 1/2 ∈ 2^(−L·m)·ℤ iff L·m ≥ 1; |J|·2^m ≤ 2^n | true | none |
| 3.2 bullets and Checks | n = w = 1; n = 0; constants 2 and 1/2 | 4 triples, 2 valid = 1!·2¹; one empty call, valid; 2 = Σ over one guess of +1; 1/2 not an integer | true | none |
| 3.3 rules (5)–(11), routes | counts against BooleanCircuitsAndBitArithmetic | (5) |α|·w_α + w_β·(|α| − 1); (6) 2|t| − 1; signs (0, −1) ↦ code (0, 0), (−1, −1) ↦ (1, 0); (7) 6n − 3 ≤ 16n; x = 3, y = 5: 6 mod 8, truncated 0; (8) ab + (b − 1)(5a − 3) ≤ 6ab; (10) 12w − 6 with w ≤ clog m + 2; (11) 4w − 2 per type, +3 per option | each below the library's constant | none |
| 4.1 (i) (headline 2) | the Lean definitions simulated on all 0–1 inputs for h ≤ 4, one input for h = 5; the empty relation; 1, 0, 1, 0 | sorted in every case, with 0, 1, 3, 6, 10, 15 layers; (3, 1, 2, 0) ↦ (0, 2, 1, 3), a permutation; 0, 1, 0, 1 then 0, 0, 1, 1 | true | none |
| 4.2 (ii), (iv) | counts against BooleanCircuitsAndBitArithmetic §§9.2, 9.3, 10.1 | (k + 1) + 2w + 4h + 2 + 4(1 + w + h + w_d) = k + 7 + 6w + 8h + 4w_d; S ≤ n(1 + h)²/2; inverse: + S·(16h + 5); lookup: Z₁ + Z₂ = S·(8w_ι + 24h + 8w_α + 14) | below C_sort, 2^32·C_sort, 2^80·C_sort | none |
| 5.1 (i) and Checks | negative cost through each rule; the wire on Y | a + b < 0 forces a factor 0; [y = z]·[z = y′] paid at 0, summed over z at ‖p − q‖·clog|Y| | true | none |
| 5.2 Checks | |Y| = 3, 4; f = 0 | 2·ln 2 = 1.386 against ln 3 = 1.099; 2·ln 2 = ln 4; price −∞ | consistent with ArithmeticTensorProductFormula §2.3 | none |
| 6.2 Checks | b = 0 with none; exponents e, e + 1 | value 0; ratio 2 | true | none |
| 7.1, 7.2 | k = 0, 1; view of the wire pulled back to the rail view | ret ≡ 1 at k = 0; each wire costs 2·n, total 2k·n | true | none |
| 7.3 Check | w ≡ 1, a = b = 0, ℓ ≡ 1, d = 0 | f(y) = 1, Π w = 1 | the three clauses hold | none |
| 7.4 Check | d = ret | 2k·n ≥ 2k·(E − E/r^900) > 2k·E − E/r^500 as 2k < r^400 | true | none |
| 8.1 meeting and Checks | k ≥ 2 with (F_k), not (F_(k+1)); k = 0 | Large_k of F, S, F ⇒ (S ⇒ T), not T give Large_k(false), contradiction by 1.2(ii); Large_0(false) holds | true | none |
| 9.2 bound and Checks | h = 2: fresh cell; cell 4; one σ, one column, three jobs | 1 ↦ 2 either way; 4 ↦ 7 or 3; totals (4, 4), (6, 6), (9, 7), x = (0, 0, 1); h²·ln(1 + 1/h) ≥ h − 1/2, h²·ln(1 − 1/h) ≥ −(h + 1), end ≤ 10h³·ln 2 | true | none |
| 9.4 step 4 and Checks | the hypothesis of 9.2 at a scale | 2·m_in, T·n_pg + 1, C_t ≤ 2^(2h) give 2^(4h+1) < 2^(10h) | true | none |
| 10.3 Check (stamp class, headline 4) | D empty, μ = 0 | ticket 1; code of ≤ (|A| + 3)(1 + w + b) bits; 2 gates per bit ≤ hw(w, b, B) for B ≥ 2|A| + 6 | sound | none |
| ArithmeticTensorPrices §3.6 (a)–(e) | 3 × 1/4; 0, 1/2, 1 with Gaussian g; m = 0, P′ = 1, i = −1, 0 | as 2.1; Re(−1 − 2g) odd; 1/2 is 1-close to 0, 1 is not | true | none |
| RegretMinimizationAndEquilibria §2.3 (a), (a′), (b) | J = 2, R = 1, ε = 1/2, N = 5; 𝒮 = {{1, 2}}, ε = 1/2 | Σ q = 0.5 + 0.622 + 0.731 + 0.818 + 0.881 = 3.552; 5 − 3.552 = 1.448 > 2·ln 2 = 1.386; with 1 + ε: 6.714; Φ₁ = 2, Φ₂ = 1.5 or 2.5; derivative of (1/2 + ε)ln(1 + ε) + (1/2 − ε)ln(1 − ε) is ln((1 + ε)/(1 − ε)) + ε/(1 − ε²) | true | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices Layer 3 (§§3.1, 3.6) | §3.1 on main; §3.6 is the unit this package adds | yes | third bullet of §3.1 is the real case; C03 |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | at its open head | yes | derivations on any set of situations, the bridge to circuits, the offset code, the option code |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3 | at its open head | yes | 5n − 3, 5n − 3, 4n − 3; ab + (b − 1)(5a − 3); 8n² + 5n − 1 with Lean core's convention at 0 |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4 | at its open head | yes | §8.3 sorts every cyclic rotation of a nondecreasing-then-nonincreasing input; §8.4 states the mirror form and that it sorts |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes | comparators, monotone maps commute, zero–one principle |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | at its open head | yes | counts as in the table above |
| 5.1 | ArithmeticTensorProductFormula §3.1 | at its open head | yes | views with join, product, push-forward, pull-back, atoms |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | at its open head | yes | layouts; exact prices, law (1) gives −∞ at 0; the wire value ‖a − b‖·ln q in its Checks |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | at its open head | yes | flats, (F_E), (F_d) |
| 9.2 | RegretMinimizationAndEquilibria Layer 2 (§2.3) | §2.3 is the unit this package adds | compared, not used | C02 |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | at its open head | yes | its bullet "Without the tag" |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | at its open head | yes | dual-test prices, d_p |
| 10.4 | ArithmeticTensorPricesPartII §8.4 | at its open head | yes | (a) d_p(g_i, g_j) ≤ w_p(g) ≤ Σ d_p(a, g_i); (b) separation |
| 10.4 | ArithmeticTensorPrices §1.3 | main | yes | (a) sup-norm transference |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | at its open head | yes | (i) signed binary digits |

The later parts named in status lines resolve as far as texts exist: ArithmeticTensorProductFormulaPartVI §§2.5, 3.1, 3.8 and 7.1 and ArithmeticTensorProductFormulaPartVII §11.1 are headings of their accepted designs and say what is cited.

**Supplier additions.** ArithmeticTensorPrices §3.6 follows `### 3.5`, the layer's last unit, in its form (statement, source sentence, needs, routes, Checks); the supplier's `Suggested.lean` holds headline statements only, so no declaration is owed. RegretMinimizationAndEquilibria §2.3 follows `### 2.2` in its form, with four declarations that elaborate. Neither id is named elsewhere in its supplier. Neither statement is in the pinned libraries: TauCeti/GameTheory/Hedge.lean has `regret_hedge_le` with the additive term only, and no `IsPClose` calculus exists at the pins. CombinatorialDiscrepancy lists "algorithms that find colourings" among what it does not own, as the Scope says.

**Supplier order.** The dependency check gives `depcheck: 81 roadmaps, 304 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s)`, with the four suppliers that are not on main read at the heads of the pull requests that add them. No needs line cites a later roadmap; 5.2 and the four classes are stated here and used by no section here.

**Duplication.** The mirror form of the bitonic network and the statement that it sorts belong to BooleanCircuitsAndBitArithmetic §8.4; 4.1 cites it and states the form the family uses (layers given by a bit and a mask, records compared through a key, any relation giving a permutation), which §8.4 does not. The scales of NoPatchRuleByDiagonalization §1.3 are another object (two numbers f, T) under the same word. Markets of ArithmeticTensorProductFormulaPartVI §3.1 are compared in Scope: I read both definitions, and the comparison holds. A search of the open roadmaps and of main for balance certificates, permutation calls, tagged functions and paid functions found no other owner.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ComparisonSortingAndSelection, ArithmeticTensorPrices, ApproximationGuarantees; shared objects: the mirror bitonic network (owner BooleanCircuitsAndBitArithmetic §8.4, cited by 4.1), derivations and codes (owner BooleanCircuitsAndBitArithmetic, cited by 3.1), P-closeness (owner ArithmeticTensorPrices, 2.1 is its rational case); nothing else shared.

Downstream use: the feedback class (8.1 (F), which ArithmeticTensorProductFormulaPartVII proves), 5 clauses: k ≥ 1 → stated; failure of (F_(k+1)) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 1.2; taggable worker, unlaning, prepared network, plan → 6.1, 6.3, 6.2 with 3.1, 3.2; closeness at 10·r·E → 2.1.

Downstream use: the induction step (F_k) ⇒ (F_(k+1)) for k ≥ 2 (8.1, used by ArithmeticTensorProductFormulaPartIX), 6 clauses: the four classes → 8.1; conjunction and monotonicity → 1.2(i); a scale from largeness → 1.2(ii) with 1.1.

Downstream use: the stamp class (10.3, used by ArithmeticTensorProductFormulaPartVII), 7 clauses: market, request, quote → 10.1 with ArithmeticTensorPricesPartII §8.4; key, load, form, ticket → 10.2; balance → 2.2; gate bounds → 3.1; the order N, then D, L, H, then B → 10.3(f). None of the three is statable in Lean at the pins (gate counts), as the module docstring says of 9.4 and 10.3.

Filed text: 10 sections compared, with the preamble, the three additions named in the Needs and the end goal (board issue 40862); departures: none. The clause on cyclic rotations filed as an addition to ComparisonSortingAndSelection is carried as the citation of BooleanCircuitsAndBitArithmetic §8.3, where that text now stands; the filed "Part VII §11(i)" and "Part VI §1", "§10(iii)" follow those parts' designs to §11.1, §7.1 and 2.5; the status T2 of 3.3 is kept, with routes added beside it.

**Copyright.** Fourteen passages were set beside their sources: the docstrings of `Balance`, `Tagged`, `Plan`, `Prepared`, `Fast`, `Speed`, `Trip`, `Deploy`, `Job.uses`, `Dictionary` and `Sound` in the library, and ATG Definition 5.1, 9.1 (parameters), the paragraph on verification on p. 36, Section 11 and Lemma 5.10. The longest shared run is five words ("tails of an exact sum", OAI26lib Balance.lean line 15 of that file's text, against the opening of Layer 2). The layers do not map one to one onto the library's files (Layer 3 draws on seven files, Layer 9 on a folder, Layer 5 on three folders) nor onto the manuscript's sections; the orders 3 → 4, 6 → 7 → 8 and 6 → 9 are forced by the needs lines.

Source independence: 14 passages compared with 2 sources, none shared beyond five words; largest share OAI26lib, 28 of 40 locator lines; contents compared with the file list of OAI26lib HeckeWeil/Flats and with the sections of ATG: independent.

Research link: The four classes and the stamp and deployment statements are the inputs of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, Section 9), whose flats enter that collection's assemblies on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups; README Summary and ATG Sections 9–11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for ATG and its library (openai/math, unrefereed, read at commit 25d68c0). Field: mathematics (circuits, sorting networks, prices in a number-theoretic induction). Fit: the two Lean statements use only ℚ, `Fin` and lists.

## Not verifiable

- The proofs beneath the T2 sections (the counts of 3.3 closed by the library's tactics, 9.3's count, steps 1, 3 and 5 of 9.4, the six steps of 10.4): I checked that the named declarations exist and what they state, not their proofs. The library was read as text and not built.
- The library files Deploy/Blocks.lean, Script.lean, Divide.lean, Pack.lean, Layout.lean, Scan.lean, Code.lean and Oom.lean, named in 9.4 and 1.1, were not opened; no statement of the README rests on a detail of them that I relied on.
- ArithmeticTensorProductFormulaPartV §§8(b) and 10, ArithmeticTensorProductFormulaPartVIII §14(c) and ArithmeticTensorProductFormulaPartIX §§1 and 2(a): those parts have no text with layers yet, so the ids are the filed ones and cannot be resolved; they stand in status lines and consumer notes only.
- The licence text of the source repository was not opened; the manifest and the filed text give it as Apache 2.0.

Automatic checks set aside as false positives: the seven citations reported as found nowhere. ArithmeticTensorPrices §3.6 and RegretMinimizationAndEquilibria §2.3 are the two units this package adds; ArithmeticTensorProductFormulaPartV, PartVI, PartVII, PartVIII and PartIX are packages on the board (two with accepted designs), cited in status lines and consumer notes, never on a needs line.

## Source issues

- none

## For the human reviewers

- Licence: `HasBalance`, `HasBalance.cut`, `partner`, `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers_mirrorLayers_sorts` agree in statement and most binder names with `Balance`, `Balance.cut`, `Pass.peer`, `Pass.step`, `merge`, `network`, `sorted` of openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Balance.lean and Sort/Pass.lean.
- Licence: the manifest records one file of OAI26lib (Goal.lean); the other files of the same commit were read from texts the operator holds.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d6ef099b025ab40d3ef115882abd8f0c08f13018", "job": "REV-PKG-ArithmeticTensorProductFormulaPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
