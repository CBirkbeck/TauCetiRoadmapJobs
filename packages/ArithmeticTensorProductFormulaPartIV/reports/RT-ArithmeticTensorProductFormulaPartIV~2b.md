<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43189#issuecomment-7970572231 -->
Red team round 2 pass b (claude) of 147dd21

Verdict: needs_changes

**Source independence:** 7 passages compared with 2 sources (OAI26lib: the docstrings of Balance, Tagged, Tasks, the stamp class and the ballot; ATG lines 577–582 and 1752–1756), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 28 Locators lines (ATG: 12 locators in 8 sections); contents compared with ATG's table of contents (its Sections 5 and 9–11 against Layers 1–10) and with the file list of OAI26lib's folder HeckeWeil/Flats: independent; the order of the layers is forced by the needs 2.2→2.1, 4.2→3.3, 6.4→2.1, 7.3→5.1, 8.1→6.4, 7.3 and 7.4, 9.4→4.2 and 6.2, 10.3→2.2.

**Research link:** the targets are the specification layer of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, unrefereed) and its Lean library; by the README's Summary that collection uses flats toward its statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README and on OAI26lib (Goal.lean, StampSpec.lean, TaskSpec.lean, opened).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for openai/math, which carries the four headlines (Balance.lean, Sort/Pass.lean, TaskSpec.lean, StampSpec.lean, opened at commit 25d68c0). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib filters and `TauCeti.ComparatorNetwork`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Parts (a) and (a′) of the unit added to RegretMinimizationAndEquilibria are already added, under the same section id and with the same Lean name, by the open pull request of ArithmeticTensorProductFormulaPartVI

   Two texts now write one section, and they cannot both merge as they stand. Pull request 8020 of the roadmap repository (ArithmeticTensorProductFormulaPartVI, head 29c6cc16, a roadmap earlier in the merge order than this one) adds to `TauCetiRoadmap/RegretMinimizationAndEquilibria/README.md`, after 2.2, a section "### 2.3 Multiplicative weights against best responses" with two statements: the multiplicative bound of Hedge, Σ_{t<T} u t a ≤ (1 + ε)·Σ ⟨p t, u t⟩ + (R/ε)·log n for payoffs in [0, R] and 0 < ε ≤ 1, and "rows against best responses", N rows of sum at most (1 + 2ε)·v·N in every column once R·log|κ| ≤ ε²·v·N. These are parts (a) and (a′) of `additions/rme-mw-balanced-splits.md`, with the same route (η = ε/R, exp y ≤ 1 + (1 + ε)·y on [0, ε]). That pull request also appends to the supplier's `Suggested.lean` the theorem `TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge_sum_le_mul_add`; `additions/rme-mw-balanced-splits.lean` declares the same fully qualified name with another signature (a matrix `M` and a sequence `row`, where the other has a payoff sequence `u`), so the supplier's file does not elaborate once both are appended. An addition is made only when no roadmap of the repository states the statement already; round 1 left this alone because Part VI then had a design and no text, which is no longer the case.

   The README's own account is out of date for the same reason: the Conventions bullet "Two general sections of other roadmaps" (line 31), Scope and ownership (line 821) and the contract (line 886) say that Part VI applies "§2.3(a′)" of this package's unit, while Part VI at its head applies the second statement of the section it adds itself (its 2.5, its needs line and its contract "From TauCetiRoadmap.RegretMinimizationAndEquilibria"), which has no part (a′).

   The smallest repair: reduce the unit to what nobody else states, part (b). That is: in `additions/rme-mw-balanced-splits.md` keep the statement of balanced splits with its route and its Check on 𝒮 = {{1, 2}}, and remove (a), (a′), the paragraph "(a) is not a corollary of 1.2" and the two Checks on (a); in `additions/rme-mw-balanced-splits.lean` keep `splitPotential` and `balancedSplit_le` and remove `hedge_sum_le_mul_add` and `exists_rows_mean_le`; give the unit and its record in `additions.json` a title for (b) alone, and a needs line that names what (b) rests on (Mathlib `Real.log`; it uses nothing of 1.2). In the README, lines 13, 31, 808, 817, 821 and 886 then describe the added section as balanced splits, and name multiplicative weights against best responses as the section ArithmeticTensorProductFormulaPartVI adds to the same layer, which this roadmap does not use. I checked that (b) stands alone: Φ_0 = 2|𝒮|, the two colours of j give values of sum 2Φ_(j−1), and the final division uses only (1/2 + ε)·ln(1 + ε) + (1/2 − ε)·ln(1 − ε) ≥ 0, whose derivative ln((1 + ε)/(1 − ε)) + ε/(1 − ε²) I recomputed; at 𝒮 = {{1, 2}}, ε = 1/2 it gives Φ_2 = 1.5 against 2.5. The filed text, §9, board issue 40862, files (a) with (b) as one addition; (a) is then carried as a citation of the section that already states it, which is no departure.

**Summary.** One finding (P2), two small corrections and one format note. Every correction of round 1 is repaired at this head, and no repair introduced an error. The mathematics of the README, of the two Lean headlines and of both added units was recomputed and holds. The finding is new since round 1: ArithmeticTensorProductFormulaPartVI, earlier in the merge order, is now an open pull request of the roadmap repository, and it adds to RegretMinimizationAndEquilibria the statements that parts (a) and (a′) of this package's unit state again, one of them under the same Lean name.

Source independence: 7 passages compared with 2 sources (OAI26lib: the docstrings of Balance, Tagged, Tasks, the stamp class and the ballot; ATG lines 577–582 and 1752–1756), none shared beyond runs of five words that the mathematics forces; largest share OAI26lib, 28 of 28 Locators lines (ATG: 12 locators in 8 sections); contents compared with ATG's table of contents (its Sections 5 and 9–11 against Layers 1–10) and with the file list of OAI26lib's folder HeckeWeil/Flats: independent; the order of the layers is forced by the needs 2.2→2.1, 4.2→3.3, 6.4→2.1, 7.3→5.1, 8.1→6.4, 7.3 and 7.4, 9.4→4.2 and 6.2, 10.3→2.2.

Research link: the targets are the specification layer of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, unrefereed) and its Lean library; by the README's Summary that collection uses flats toward its statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README and on OAI26lib (Goal.lean, StampSpec.lean, TaskSpec.lean, opened).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for openai/math, which carries the four headlines (Balance.lean, Sort/Pass.lean, TaskSpec.lean, StampSpec.lean, opened at commit 25d68c0). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib filters and `TauCeti.ComparatorNetwork`.

## Round 1, correction by correction

Round 1 raised no finding. Its small corrections and format notes, at this head (line numbers of `packages/ArithmeticTensorProductFormulaPartIV/README.md`):

| round 1 remark | repaired passage at this head | result |
| --- | --- | --- |
| a/C01, Part VI applies (a′) | line 31 "its part (a′), few rows of small mean, is applied by ArithmeticTensorProductFormulaPartVI"; line 821 "§2.3(a′) at ε = 1"; line 886 lists (a), (a′), (b) | repaired as asked; the passage is now overtaken by S01 |
| a/C02 = b/C01, 9.2 names a supplier it does not use | line 627 "*Needs:* Mathlib `Real.log`."; line 689 "9.2 needs only the libraries"; line 13 "with which the split of Layer 9 is compared" | repaired |
| a/C03 = b/N02, needs missing a section | line 672 lists §1.2; line 459 "BooleanCircuitsAndBitArithmetic §5.3"; line 541 "§§1.1, 2.1, 5.1 and 7.2"; lines 475 and 557 say which are for the Check | repaired |
| a/C04, b/C05, boundary hypotheses | line 81 "M > max(B, g, k)"; line 358 "When p ≠ q and \|Y\| ≥ 2 … for \|Y\| = 1 it is the constant 1, paid at 0"; line 138 "for nonempty I" | repaired |
| b/C02, numbering of Parts V, VIII, IX | line 23 "in the numbering of the target statements that specify those parts, §n(x) being clause (x) of their section n" | repaired |
| b/C06, route (11) at a payload of width 0 | line 243 "for an option of a payload of width 0 … one gate for its one pin"; recomputed: payload {∗}: validity 1, all-zero ¬f, 1 gate ≤ 4·1 − 2; payload ∅: both ¬f, 1 gate; products of widths (1, 1): 2 + 2 + 2 = 6 = 4·2 − 2; option of a bit: 1 + 3 = 4 ≤ 6 | repaired, no new error |
| b/C07, sorting half of the Lean headline | docstring of `runLayers_mirrorLayers_sorts`: "The monotonicity is the sorting theorem of the mirror form, BooleanCircuitsAndBitArithmetic 8.4, read through `κ`" | repaired |
| a/N02 = b/N03, shorthands | line 791 "ArithmeticTensorProductFormulaPartVII §11.1"; line 821 "ArithmeticTensorProductFormulaPartVI §2.5" | repaired |
| a/N03 = b/C04, "Short decks" | unit label "*Few rows of small mean*"; docstring of `exists_rows_mean_le` | repaired |
| b/N01, "the tree" | line 347 "ArithmeticTensorPricesPartII §8.4(a) bounds prices from above by restrictions and moved legs" | repaired |
| a/N01, needs of 2.1 name a layer | line 110 keeps "ArithmeticTensorPrices Layer 3"; the repair's reason (the section is added by this package, and the exact ids stand in the Dependencies line 160) holds | settled |
| a/C05 = b/C03, Part VI plans the same section | no edit, on the ground that Part VI had a design and no text in the supplier | the ground no longer holds: S01 |

## C01 — The unit's id 2.3 is the id the open pull request of ArithmeticTensorProductFormulaPartVI gives its own section

Both add a "### 2.3" at the end of Layer 2 of RegretMinimizationAndEquilibria (main has 2.1 and 2.2). The second to merge renumbers its addition and its citations; here that is this package, whose citations "RegretMinimizationAndEquilibria §2.3" and "§2.3(b)" (lines 31, 625, 808, 817, 821, 886) then follow the new id.

## C02 — The Check "Every k" of 9.4 derives the deployment class by 1.2(i), which is not the law it uses

Line 681 says that for k ≥ 1 the class "follows from Deploy at every scale by 1.2(i)". 1.2(i) passes from Large_k(Q) to Large_k(Q′); it needs a property already known at all large scales. What is used is that a property holding at every scale of dimension k holds at all large ones, directly from definition (b) of 1.2 (the four eventualities are of a true statement), and this covers k = 0 and k ≥ 1 alike, so the case distinction is not needed. Would read: "Deploy holds at every scale, so Large_k(Deploy) holds for every k by the definition of 1.2; at k = 0 it would hold for any property."

## N01 — In the unit for ArithmeticTensorPrices the letter z is a complex number in the opening sentence and in (d), while the consumer's 2.1 uses z for the precision; harmless inside the supplier, where the precision is P, but a reader comparing 2.1(v) with §3.6(d) meets the clash. A different letter in (d) (u, as in 2.1(v)) would avoid it.

## Verified sound

**The pass, statement by statement** (values recomputed in this round).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 free values, powers of two | g = 10^18; S = 2^dS, dS ≥ g³·M | 2^23 = 8388608 ≥ 23⁵ = 6436343; S² ≥ g·M·S from S ≥ g³·M; exponent of P: h + 10000·dp − 4S; of q: 10·S² − 20·M·S ≥ 0; of P/q/T: h + 10020·dp − 4S − 10·S² − S⁴ > 0 | holds | none |
| 1.2 (ii) and Checks | k = 0; Q = [R0 ≥ M²], M > max(B, g, k), R0 = g·M | no scale at k = 0; R0 ≥ B and g·M < M² | holds | none |
| 1.2 against the library | Scale.Large | four `∀ᶠ … in atTop` in the order M, R0, R, dS, then every scale with these values | same | none |
| 2.1 (i)–(vii) | i ≥ 0 and i < 0 in (iii), (vi); I = ∅ | (iii) i < 0: multiple 2^(z−\|i\|)·d, z − \|i\| ≥ z′; (v) 2^(−m) + 2^(−n) ≤ 2^(−r); (vi) i ≥ n: multiple of 2^n; i < 0: 2^(m+i) ≤ 2^(−n); ⌈log₂ 0⌉ = 0 | holds | none |
| 2.1 Checks | 3 × 1/4 at z = 2; 0, 1/2, 1 at z = 1 | \|3/4 − 4d\| ≥ 13/4 for d ≠ 0, 3/4 > 1/4; \|−1 − 2d\| ≥ 1 > 1/2 | hold | none |
| 2.2 (i), README and Lean | t = [l > b], c = −(z + m); t = [l ≤ b < u], c = z + L·m | tail ≤ 2^(−z); middle part in 2^z·ℤ; library Balance.cut uses the same two tests | holds; same | none |
| 2.2 (ii)–(vii) | J = ∅ in (v); one term in (iv); both directions of (vii) | \|J\|·2^(c+m) ≤ 2^(c+n); x·t(0, 0) ∈ 2^(c−L·m)·ℤ; tests ±2^(L·l) and 2^(−H·u) at one pair | hold | none |
| 2.2 Checks | f = 1, lo = 5; f = (1, −1), lo = (0, 1); f = 1/2 | m ≥ 5, cut at b = 4 forces z = 0, 1 ≈_0 0, 1 not 1-close to 0; Σ 2^l·\|F_l\| = 3, least mass 2, at mass 0 the cut would give 0 ≈_1 1; L·m ≥ 1 | hold | none |
| 2.2 Remark, tables | nonempty I | \|F_l\| ≤ 2^(−(L·l − m)), F_(l,u) ∈ 2^(H·u − L·m)·ℤ, the two conditions of ArithmeticTensorPrices §6.1; converse Σ ≤ \|R\|·2^m | holds | none |
| 3.1, 3.2 Checks | {0, 3} on 2 bits; signs; n = w = 1; t = 0 | low bit; (1,1), (0,0), (1,0), (0,1) no code; 2 valid of 4 triples = 1!·2^1; one empty tuple | hold | none |
| 3.2 against the library | Checks, Call.Valid, Tagged | b ≤ g; bijective dst and tgt(dst i) = src i; t ≤ count, product of the values of the calls | same | none |
| 3.3 routes (5)–(8), (10), (11) | counts | (5) \|α\|·w_α + (\|α\| − 1)·w_β; (6) 2\|t\| − 1; (7) 6n − 3 ≤ 16n; (8) ab + (b − 1)(5a − 3) ≤ 6ab; (10) 2(6w − 3), w ≤ ⌈log₂ m⌉ + 2; (11) as in the table above | hold | none |
| 4.1, README and Lean as typed | simulation of `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers`: every 0–1 input for h ≤ 4; 300 random inputs of records with keys in {0, 1, 2} for each h ≤ 5; the empty relation | `mirrorLayers 2` = [(0, 1), (1, 3), (0, 1)]; lengths 0, 1, 3, 6, 10; every output sorted by key and a rearrangement of the input; the empty relation still permutes; every mask below 2^h, so `partner` never takes its second branch | holds | none |
| 4.1 Check, mirror against directed | positions 2, 3 in phase 1 | bit 1 of 2 is 1, so the directed form of BooleanCircuitsAndBitArithmetic §8.4 puts the minimum on 3 | holds | none |
| 4.2 (ii)–(iv) | the supplier's formulas | (k + 1) + 2w_α + 4h + 2 + 4(1 + w_α + h + w_β) = k + 7 + 6w_α + 8h + 4w_β ≤ 8(1 + h + k + w_α + w_β); S ≤ n(1 + h)²/2; 8(1 + 2h) − 3 = 16h + 5; (n − 1)(1 + 3w_α) | below the stated bounds | none |
| 5.1 against the library | the eight constructors of Paid | mono, zero, here, mul, pull (V.comap s ≤ W), wires (dist·clog of the cardinal), mix (8·k·r·clog), place (r·x + p, r·a) | same | none |
| 5.1 Checks | each rule at a negative cost; (mix) with I = ∅; the wire | every rule keeps "negative cost ⇒ zero function", the empty sum being 0; [y = z]·[z = y′] at cost 0, then (wires) | hold | none |
| 5.2 Checks | \|Y\| = 3, 4 | 2·ln 2 = 1.386 against ln 3 = 1.099; 2·ln 2 = ln 4; the supplier's Check gives ‖a − b‖·ln q for every Euclidean price | hold | none |
| 6.4 Check | a network needs a row | the injection of the n_pg·n_ex exterior pairs forces n ≥ 1, so the product over cells is not empty; 10·r·E ≤ E·s^400; coefficients are integers | holds | none |
| 7.2–7.4 Checks | k = 1; w ≡ 1 | 2k·n; f(y) = 1 with a = b = 0; 2k·E/r^900 < E/r^500 as 2k < r^400 | hold | none |
| 8.1 against the library | the three classes of Goal.lean | 2 ≤ k and ¬Flat (k + 1) for speed; 2 ≤ k for the diagonal, scale-wise implication; 2 ≤ k and Flat k for the barrier | same | none |
| 8.1 Check, scale-wise | F at even dS only, S always, T never | Large_k(F) fails, so the weaker form holds vacuously; Large_k(F ⇒ (S ⇒ T)) fails | the two forms differ | none |
| 9.1 against the library | TaskSpec | p^128, p^512, p^4096, E/J^9, T² − T²/r^1100; 8·arity·q steps, arity = size + 1; uses over i ≤ size; quota only for rosters of nonzero value | same | none |
| 9.2 bound and Checks | simulation of the rule for h = 2, 3, 5 and n = 10, 100, 1000 on one column; h = 2, three jobs | bound holds in every run; x = (0, 0, 1), weights (4, 2) after two jobs, totals 9 and 7 at the third; h²·ln(1 + 1/h) ≥ h − 1/2, h²·ln(1 − 1/h) ≥ −(h + 1) | holds | none |
| 9.2 against the library | accrue, step, vote | w + w/h + 1, w − w/h + 1, cap 2^(10h), vote 1 iff the score for 1 is strictly smaller | same | none |
| 9.3 | ι = {0, 1}, d = (5, 7), a = (1) | v = (5): records (1, 7) and (1, 5) share an address; v = (7): the identity call; padding records repeat a table record, so "equal values at equal addresses" still says v = d ∘ a | holds | none |
| 9.4 step 4 | sizes | 2·m_in, T·n_pg + 1, C_t ≤ 2^(2h); 2^(2h)·2^(2h+1) < 2^(10h) | holds | none |
| 10.1–10.3 against the library | Market, Quote, Key, Form, Sound, Offers, the class | connectedness by properties invariant along wires of positive cost; z ≥ 0; seven clauses; B·(1 + w + b)·(1 + clog(w + b))^100; ∃ N > 0, ∀ D, L, H > 0, ∃ B > 0 | same | none |
| 10.1, 10.3, 10.4 Checks | marked pair; D = ∅; path a–b–c | invariant property "first site"; code of at most (\|A\| + 3)(1 + w + b) bits, two gates each; d(a, c) ≤ 3 from d(g_i, g_j) ≤ w_p(g) ≤ Σ d(a, g_i) | hold | none |
| Scope, markets of Part VI | both directions, at that roadmap's head | a forward-closed property is invariant-closed; doubled wires make the two notions equal | holds | none |
| Unit, ArithmeticTensorPrices §3.6 | Gaussian g; (c), (e); the three Checks | \|a·e\| ≤ 2^(k−P); i ≥ P′: multiple of 2^(P′); real part of −1 − 2g odd; 1/2 is 1-close to 0 and 1 is not | holds | none |
| Unit, RegretMinimizationAndEquilibria (a), (a′) | J of two columns, R = 1, ε = 1/2, N = 5 | q_t(j₀) = 0.5, 0.6225, 0.7311, 0.8176, 0.8808, sum 3.552; 5 − 3.552 = 1.448 > 1.386; 1.5·3.552 + 1.386 = 6.714 | true, and stated elsewhere | S01 |
| Unit, (b), README and Lean | 𝒮 = {{1, 2}}, ε = 1/2 | Φ_1 = 2; Φ_2 = 1.5 or 2.5; 1 ≤ 2 + ln 2 | holds | none |

**Suggested.lean** (9 declarations read, with their elaborated types; no Lean was run in this pass).

| declaration | binders in its own signature | README | result |
| --- | --- | --- | --- |
| `Close` | none needed | 2.1(a) | same, 2^(−z) as an inverse |
| `HasBalance` | `{I : Type*} [Fintype I]` | 2.2(b) | same two clauses, integer exponents |
| `HasBalance.cut` | all explicit | 2.2(i) | same; true by the two tests |
| `partner`, `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers` | `[DecidableRel r]` explicit | 4.1(a) | real bodies; simulated as above |
| `runLayers_mirrorLayers_sorts` | `[LinearOrder β]` explicit | 4.1(i) for the relation through κ | same; true on the simulation |

Headlines of the README: the cut (stated), the mirror network (stated), exact deployment and the stamp class (not statable; the module docstring names both and the missing carriers, gate counts on encoded types and dual-test prices, neither of which the pinned Mathlib or Tau Ceti has: the pinned `TauCeti.ComparatorNetwork` is the only neighbouring carrier). No padding, no `set_option`, no sorry'd data, `theorem` throughout, four import lines, each an existing Mathlib module at the pin. `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp`, `Tuple.eq_sort_iff`, `IsStable`, `Nat.le_pow_clog` and `SignType` exist at the pin in the files the README names.

**Supplier citations.** BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartVI were read at the heads of their open pull requests, the others on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices Layer 3 (§§3.1 and 3.6) | §3.1 on main; §3.6 is this package's unit, the next free id after 3.5 | yes: P-closeness with a Gaussian multiple, real case in its third bullet | |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes | yes: derivations on any set of situations with constants free and the bridge to circuits; offset code on ⌈log₂(2m + 1)⌉ bits; encodings on w bits; option code (1, e(y)), (0, 0^w) | |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3 | yes | yes: laws and pullback of derivations; numeral test with at most w gates; option test | the counts of §§5 and 6 as the contract quotes them |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4 | yes | yes: the merge sorts every rotation of a nondecreasing-then-nonincreasing input; the mirror form sorts every linear order, depth h(h + 1)/2 | |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | yes (main) | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | yes | yes: S·(k + 2w_k + 4h + 2 + 4(L + w_d)), S·(8L + 4w_d − 3), Z₁ + Z₂ + 3w(M + Q) | |
| 5.1 | ArithmeticTensorProductFormula §3.1 | yes | yes: views of finite support, product, push-forward, pull-back, atoms | |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | yes | yes: layouts; exact prices, −∞ exactly at 0; the wire value in its Checks | |
| 6.4 | BooleanCircuitsAndBitArithmetic §5.3 | yes | yes, for the Check | |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes: flats, (F_E), (F_d) | |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | yes | yes: its bullet "Without the tag" | |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes: p ≥ 0, p(0) = 0, d_p(a, b) = p(E_ab(2)), values in bits | |
| 10.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes: (a) and (b), (b) for S finite and nonempty | |
| 10.4 | ArithmeticTensorPrices §1.3 | yes (main) | yes: (a) | |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes | |
| unit §3.6 | ArithmeticTensorPrices §3.1 (its own roadmap) | yes | yes | |
| unit §2.3 | RegretMinimizationAndEquilibria §1.2 (its own roadmap) | yes | yes: `hedge`, the payoff convention, log n/η + ηΔ²T/8 | (a), (a′): S01 |

Named outside the needs lines: ArithmeticTensorProductFormulaPartVI §§2.5, 3.1, 3.8 and 7.1 exist at that roadmap's open head and say what the README says of them (the short deck, markets with positive costs and directed connectedness, the strategy class in 3.8(f), the use of the failure of a flat in the Remark of 7.1); that roadmap names this one in prose only and on no needs line, so there is no cycle. Parts V, VII, VIII and IX are packages on the board. CombinatorialDiscrepancy on main lists "algorithms that find colourings" as out of its scope.

**The additions.** The unit for ArithmeticTensorPrices stands at the end of Layer 3 with the next free id, in the form of the layer's units, with no record line, no gap and no hidden text; its statement is new (no roadmap on main or open states the calculus), its routes are in the unit, and it cites OAI26lib only at a locator the README's 2.1 gives. The supplier's `Suggested.lean` states headline theorems only (none of the bullets of 3.1), so the unit rightly carries no declaration. The unit for RegretMinimizationAndEquilibria is placed and formed by the rule and its four declarations use `hedge`, `OnlineAlgorithm.play` and `simplex` as the supplier declares them; its parts (a) and (a′) are the subject of S01.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, metadata, the additions and their record, two reports). No pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the Lean file or the units; every section has a locator and a needs line; no citation list in a form the tools misread.

**Direction of supply.**

    depcheck: 84 roadmaps, 334 edges, 0 problem(s)

**Needs of the sections.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Ownership.** Searched by object on main and at the open heads: balance certificates, permutation calls and tagged functions, paid functions, scales and markets with marked wires have no other owner, and no other `Suggested.lean` declares a name of this file. The one object with two writers is the section of S01.

**Counts.** Declarations read: 9, and 4 in the unit. Targets read: 28 sections and 2 units. Locators verified: ATG 8 of 12 opened in this round (Definition 5.1 p. 12; Lemma 5.10 and Corollary 5.11 p. 17; Section 9.1 and Theorem 9.1 p. 35; Lemma 9.2 p. 37; Lemma 10.1 p. 39; Section 11 p. 50; printed pages from the running heads); OAI26lib 11 files opened (Scale, Balance, Paid, CheckSpec, TaskSpec, StampSpec, Goal, Deploy/Ballot, and by declaration Near, Sort/Pass, Deploy/LoadTag), every declaration name sought in them present. Checks tested: 57 in the README and 6 in the units read, those with numbers recomputed. Sibling citations checked: 18 rows above and 4 sections of Part VI.

Filed text: 10 sections compared, with the preamble, the three filed additions and the end goal; departures: none. The clause on cyclic rotations filed for ComparisonSortingAndSelection is carried as the citation of BooleanCircuitsAndBitArithmetic §8.3, which states it; the filed needs of §9, board issue 40862, name RegretMinimizationAndEquilibria for an addition that 9.2 compares with and does not use, and the roadmap carries that addition and the comparison; after the repair of S01 its part (a) is carried as a citation.

## Not verifiable

- ArithmeticTensorProductFormulaPartV §§8(b) and 10, ArithmeticTensorProductFormulaPartVIII §14(c) and ArithmeticTensorProductFormulaPartIX §§1 and 2(a): those parts have a filed text and no README, so the ids are the filed ones, as the Conventions say.
- The T2 routes of 9.4 and 10.4, rule (9) of 3.3 beyond span(y) ≤ span(x), and the library's own gate constants (rules (5)–(11), 2^50 in 9.3, the bounds of 4.2): I read the library's statements, not the proofs beneath them.
- Elaboration: no Lean was run in this pass; the nine elaborated types are those given to it, and the repair's report says the file and the supplier's file with the unit appended elaborate.
- The semantic search of the library was unavailable; the search by constants found no declaration of the two theorems at the pins.

## Source issues

- none

## For the human reviewers

- **Licence.** `Close`, `HasBalance`, `partner`, `layerStep`, `mergeLayers`, `mirrorLayers` of `packages/ArithmeticTensorProductFormulaPartIV/Suggested.lean` restate, under other names, Near, Balance, Pass.peer, Pass.step, merge and network of openai/math (HeckeWeil/Flats/Near.lean, Balance.lean, Sort/Pass.lean; Apache-2.0).
- **Arrangement.** Each layer restates one group of the library's specification files (1 Scale; 2 Near, Balance; 3 Wire, Sign, CheckSpec; 4 Sort; 5 Paid; 6 FeedbackSpec; 7 SpeedSpec, TripSpec; 8 Goal; 9 TaskSpec, Deploy; 10 StampSpec, Stamp), as the filed text asks.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "147dd21b875abfeb3c4e54ca1be75c1a79d384e0", "job": "RT-ArithmeticTensorProductFormulaPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
