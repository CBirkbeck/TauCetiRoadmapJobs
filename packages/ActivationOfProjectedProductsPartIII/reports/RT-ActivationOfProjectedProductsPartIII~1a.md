<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44553#issuecomment-8025153799 -->
Red team round 1 pass a (claude) of 42ba11c

Verdict: needs_changes

**Source independence:** 37 passages compared with 3 sources (28 docstrings and declarations of OAI26lib in 8 files against 1.1, 1.3, 1.4, 1.5, 2.6, 2.10, 3.14 and 3.15; 7 passages of OAI26TSF against the seven differences of 3.17; 2 of Sep09 against 2.8 and the unit), none shared beyond identifiers and formulas; largest share OAI26lib, about 208 of about 226 locators; contents compared with OAI26lib (its files in import order): independent, since the sixteen sections gather between one and five files each, and the order is the one the `*Needs:*` lines force (1.4 on 1.1–1.3, 2.7 on 1.1 and 2.6, 2.10 on 2.8 and 2.9, 2.11 on 2.10, 2.12 on 2.11, 3.13 on 1.4, 3.14 on 2.12 and 3.13, 3.16 on 1.5 and 3.13–3.15); a roadmap of one development's theorem cites that development most.

**Research link:** 3.16 is the engine bound behind the activation inequality that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 8.45 with Sections 8.6.2–8.6.3, uses; 2.8 is the Burke property of last passage with geometric weights (Seppäläinen 2009, Lemma 2.3). Rests on the README's Summary and 3.17 and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read at commit 25d68c0 (`hydro`, `two`, `eventually_loss`, `storm`); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, combinatorics, discrete probability). No cited author matches the pull request's author. The lowest sections rest on Mathlib alone.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Five sections state their results with chunks, fleets, Wet(R, q) and payoffs "of ActivationOfProjectedProductsPartII §4.14(d)", a section that no text has, and their `*Needs:*` lines do not show the dependency

   An implementer of 2.7, 2.11(b), 2.12(d), 3.14(f) or 3.15 (and so of the headline 3.16, whose class of hydro engines is defined by Wet and payoff) is sent to a section he cannot open, and the merge order, which is built from the `*Needs:*` lines, will not place this roadmap after the one it says owns these notions. I looked for ActivationOfProjectedProductsPartII in every place a supplier may be: it is not under `TauCetiRoadmap/` or `Completed/` on main, it is not among the open roadmap pull requests, it is not in `merge-order/ORDER.txt`, and on the board `packages/ActivationOfProjectedProductsPartII/` holds a filed text, a triage and a design review whose verdict is that the design needs changes; there is no README. The id 4.14 is therefore the numbering of a design that was not accepted. The citation stands in a sentence after the `*Needs:*` lines of 2.7 (line 259), 2.11 (line 361), 2.12 (line 391), 3.14 (line 490) and 3.15 (line 525), in the Dependencies paragraphs (lines 408 and 591), in the Scope list (line 613) and as a supplier contract (lines 643–645), while the five `*Needs:*` lines themselves (lines 257, 359, 389, 488, 523) name only this roadmap's sections and the other suppliers; the dependency and section checks report nothing for that reason alone. The design review recorded this as a note to be settled "once that roadmap is in the merge order"; from the package on, a statement that a roadmap needs from a supplier which does not state it is a gap, and the filed citation (board issue 41537, "Owned elsewhere and not restated: Part II §14(d)") is one the section check refuses on a `*Needs:*` line, so it is recorded as a gap and repaired as one.

   The smallest repair uses what the README already has. The Conventions bullet "Chunks and fleets" (line 35) writes out the whole of what is used: chunks (l, m, n) with their slots and entries, Wet(R, q) with its scalar and matrix cases, payoff(R, q) and payoff(R, q, h). I compared it with §14(d) of the filed text of ActivationOfProjectedProductsPartII (board issue 41536), which defines these notions from nothing but the index sets, and with the uses in 2.11(b) (the three cases n = 0, scalar, matrix), 2.12(d), 3.14(f) and the earn clause of 3.15, and it covers each. So: state these definitions in a section of this roadmap of its own, with a sentence that they belong to ActivationOfProjectedProductsPartII, Layer 4 (the family's §14(d)), exactly as 3.13(f) is stated here with the sentence that it belongs to ArithmeticTensorProductFormulaPartII Layer 5; put that section on the five `*Needs:*` lines and in the two Dependencies paragraphs; and turn the contract "From TauCetiRoadmap.ActivationOfProjectedProductsPartII" and the Scope line into the statement that the notions are stated here and are to be owned there. The section would take a minor id the family does not use (the numbering table keeps §§1–17, so for instance 2.18), so that no citation "§n" of the other parts moves. The mention of the activation inequality as ActivationOfProjectedProductsPartII §4.15(c) in the Downstream consumers (line 597) and in the Boundaries (line 623) is a consumer note, not a need: there it is enough to say that the roadmap is planned and to drop the section number, which nothing fixes yet. The alternative, to hold the package until ActivationOfProjectedProductsPartII has an accepted design and then cite its section on the five lines, keeps the filed ownership but cannot be done in a repair round.

One finding (P2), five small corrections and two format notes. The mathematics of all seventeen sections, of the three units added to suppliers and of the three Lean statements was recomputed and no stated result was found false.

## C01 — The unit added to PadicFunctionalAnalysis takes the id 1.5, which the open pull request of ArithmeticTensorProductFormulaPartIII also adds to that layer, for a statement this unit contains

PadicFunctionalAnalysis on main ends its Layer 1 at 1.4, so 1.5 is the next free id and the unit is numbered correctly against main. The open pull request that adds ArithmeticTensorProductFormulaPartIII (earlier in the merge order) adds `### 1.5 Descent of max-norm distances` to the same layer; I read it at that head. The second to merge renumbers its addition and its citations (here: lines 137, 202, 599, 610 and 680 of the README, and `additions.json`).

One thing follows for the text of the unit. Its second statement (the infimum over the F-points of an affine subspace defined over K is attained at a K-point) is, for c ≡ 1 and the subspace T + span(U_i), the statement of that other section, and the unit says so in words (lines 9–11 of `additions/weighted-max-norm-distance-attainment.md`) without naming it. Once that section is on main, the sentence would cite it ("for c ≡ 1 this is §1.5") instead of describing it, so that the layer does not state one result twice.

## C02 — 2.8 and the supplier contract cite "clauses (ii)–(iv)" of QueueingNetworksAndReversibility §3.5, and the unit has no clause labels

The route of 2.8 (line 290: "clauses (ii)–(iv)", "clause (iii) of that section", "its clause (iv)") and the contract (line 688: "(clause (ii))", "(clause (iii))", "(clause (iv))") point to labels that `additions/geometric-exchanges-and-sweeps.md` does not carry: the unit is a paragraph on the exchange followed by two bullets, *Sweeps* and *Heights*. The labels are those of the filed wording of the addition (board issue 41537, §8), which the unit rearranged. All four filed clauses are in the unit; only the pointers miss. Either label the unit's three statements, or cite them as "the exchange", "the bullet *Sweeps*" and "the bullet *Heights*".

## C03 — The `*Needs:*` lines of 2.10 and 3.14 omit sections their statements use

2.10 defines win_P by the bonus of 2.6 and its line (336) lists §§2.8 and 2.9 only. 3.14 defines gross by taps, products and bills and proves (e) from "the centre taps give a fuel" and "the stock bound", which are the definitions of ArithmeticTensorProductFormulaPartII §§6.1 and 6.2 and the tap and stock rules of its §6.3(b), (c) (I read them at that roadmap's open head); its line (488) lists of that roadmap only §§5.1 and 5.3. Both needs are reached through 2.9 and 3.13, so no order changes; the lines would list them (2.10: §§2.6, 2.8 and 2.9; 3.14: add ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.3), and the Dependencies paragraphs with them.

## C04 — 1.3(b) applies a statement about normed rings to a field with an absolute value

CompactOperators §1.8, as the unit states it, is for an ultrametric normed commutative ring with ‖1‖ = 1. In 1.3 (and in `exists_le_of_two_spins`) K is a field with `v : AbsoluteValue K ℝ` and `IsNonarchimedean v`; it carries no norm. The route (line 138) says "over the field K" and does not say how K becomes such a ring. It does, through Mathlib's `WithAbs v` (`Mathlib/Analysis/Normed/Field/WithAbs.lean`, the instance `WithAbs.normedField`), and the unit's own route (Leibniz and the ultrametric inequality) proves the absolute-value form word for word, as its sentence on `Matrix.abv_det_le_prod_of_le` already says for the two one-sided forms. One sentence in the route of 1.3(b), or in the contract (line 684), naming `WithAbs v` or saying that the same proof gives the form for a nonarchimedean absolute value, closes it.

## C05 — The unit added to QueueingNetworksAndReversibility attributes to Seppäläinen's Lemma 2.3 more than the lemma states

Lemma 2.3 (Sep09 line 555, printed p. 11) takes 0 < r < p < 1, so all three ratios lie strictly between 0 and 1, and it proves equality in law of the two triples by Laplace transforms. The unit cites it for 0 ≤ ρ < 1 (line 4 with lines 12–16), and the docstring of `geometricExchange_involutive_map_pi` reads as if the lemma also gave the involution and the statement on a finite index set. The unit proves all of this itself by its route, and its third Check treats ρ = 0, so nothing is unsupported; the citation would say "for ratios in (0, 1)", and the docstring would cite the lemma for the equality in law of three variables only.

## N01 — "the discrete output theorem" names two things in one layer

The unit says "This is the discrete output theorem of a geometric queue in the form of sweeps" (`additions/geometric-exchanges-and-sweeps.md`, line 33), and §3.2 of that roadmap is titled "The discrete output theorem" and states something else (`markovChainLaw_marks_eq`), which the unit does not use. "The output (Burke) property of a geometric queue" would avoid the clash.

## N02 — Two `*Needs:*` lines cite a layer and "its last section" where the routes cite the section

Lines 142 and 292 cite PadicFunctionalAnalysis Layer 1, CompactOperators Layer 1 and QueueingNetworksAndReversibility Layer 3 by a description, because the three sections are not on main yet; the routes, the Dependencies paragraphs and the contracts give the ids. When the units are applied, these two lines take the ids the units then carry (see C01 for the first).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis Layer 1, its last section (§1.5, the unit of this package) | unit read; main ends at 1.4 | yes: attainment on every nonempty affine subspace, any nonarchimedean valued field | id shared with another adder (C01) |
| 1.3 | CompactOperators Layer 1, its last section (§1.8, the unit of this package) | unit read; main ends at 1.7 | yes, for a normed ring; 1.3 uses an absolute value | C04 |
| 2.8 | QueueingNetworksAndReversibility Layer 3, its last section (§3.5, the unit of this package) | unit read; main ends at 3.4 | yes: exchange, sweeps, heights | clause labels (C02) |
| 2.12 | StochasticOrders §2.1 | main | yes: the usual order and its test by bounded monotone functions | second route of (a) only |
| 2.12 | StochasticOrders §2.3 | main | yes: products; increasing functions of independent variables | second route of (a) only |
| 3.13 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes: (b), prices at a width for a nonarchimedean absolute value | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes: histograms, scores, trials, sector price | the supremum there is over flat trials |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.2 | open head | yes: (d), the two degeneration rules; route names sector_le_of_hist | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, books, devices, pure, taps, products, bundles | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: prices, readers, bills, ≤ and ≡, stocks | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: (a) last rule with finite sums, (c) taps, (d) bundles | |
| 3.13 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: assets, sum, coin, ledgers | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.3 | open head | yes: (e), products and n-th powers, for scores | §§6.1–6.3 used and not listed (C03) |
| 3.15 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes, frames, M_F, site_F, cells, the cut with c ≠ 0 when 0 ∈ U | |
| 3.15 | PressureLawsAndTaggedPackets §1.2 | open head | yes: Λ as an image of Gaussian × Lebesgue, Λ({⟨x,·⟩ > c}) = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.1 | open head | yes: sites, core | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes: configurations | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes: signals, tap, split, tapes, used, splits, engines, tapBill | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes: (a), windows | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes: the row names, an infinite set | |
| 3.15 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: books and their profiles | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §2.6 | open head | yes: states, representatives, modes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: inner data, fin(v), "charge 1 and the norm of L are exactly fin(v)", E_r and its value at the empty tape in (a) | |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.7 | open head | yes: billed pairs, thermal values | |
| 2.7, 2.11, 2.12, 3.14, 3.15 (sentence after the line) | ActivationOfProjectedProductsPartII §4.14(d) | nowhere | cannot be opened | R01 |

Cited outside the `*Needs:*` lines and opened: PressureLawsAndTaggedPackets §2.1 (WAPI is defined there), ArithmeticTensorProductFormulaPartX §2.5 (scenes with modular prices; a consumer chain, no need), GroebnerGeometry §1.9 (weight-initial forms, maximal-weight convention), SubspaceTheorem §9.2 (the row bound `v (det A) ≤ ∏_i max_j v (A i j)` for nonarchimedean `v` is part of that target), KPZUniversalityClassDictionary §3.2 (last passage values), CompactOperators §§1.1 and 4.4 (§1.1 asks for "the two-sided bound used in §4.4" without stating one; the Check of §4.4 uses it with w_i = 2i, w′_j = j).

## The pass: Suggested.lean

All eighteen declarations of `Suggested.lean` and the two of `additions/geometric-exchanges-and-sweeps.lean` were read; each type, with its section variables and instance arguments, was compared with the README.

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `IsBoundedAtDepth` | `{K} [Field K]`, explicit `v p t x` | 1.3 Depth | x = (0, 1), p = (0, 2 log 2): bounded at depth t iff 1 ≤ exp(2 log 2 − t), so t ≤ 2 log 2 | agrees |
| `Spin` | `v`, `ι` finite with decidable equality, `O` linear order | 1.3 Spins | A = [[1,1],[0,1]], B = [[1,−1],[0,1]]: AB = 1, entries of absolute value ≤ 1 | agrees; no nonarchimedean field, the theorem carries `hv` |
| `Spin.Leads` | as above | 1.3 Leading | A = 1, wt(0) < wt(1): leads at 1 iff x = e_1; at 0 iff x_0 = 1 | agrees |
| `Spin.IsPivotStep` | as above | 1.3 Pivot steps | the exchange step below satisfies the three clauses | agrees; columns are `fun j ↦ C j i` |
| `Spin.IsStable` | as above | 1.3 Stability | u = {(0, 2 log 2), (2 log 2, 0)} for the exchange spin: the first point steps to the second, the second to itself, so u is stable; u = {(0, 2 log 2)} is not | agrees |
| `exists_le_of_two_spins` | all binders in the signature; ι nonempty through `o` | 1.3(d) | ι = {o}: A = (1) by `hrow`, so B = (1) and r = p; bound p_o − e ≤ p_o needs e ≥ 0, which `hcol` gives (exp(−e) ≤ v(B) ≤ 1) | true as typed; equals the README |
| `register` | `I` finite | 1.2 | I = {0,1}, D = 2: (2,0), (1,1), (0,2); I empty: only D = 0, one member | agrees |
| `registerMult` | `σ`, `I` finite | 1.2 mult | (1,1): 2!/(1!1!) = 2; (1,2): 3; I empty: empty product 1 | agrees (`Nat.multinomial univ (m s)`) |
| `eventually_exp_neg_le_registerMult` | `[CharZero K]`, `hv`, `hk`, `I : Type u` inside the statement | 1.5(b) | I empty: D = 0 forced, 1 ≥ exp(0); k = 0: w trivial on integers, 1 ≥ exp(−ε#I); ℚ_3, t = 2, m = (1,2): w(3) = 3^(−1/2), needs 2ε ≥ 0.549306, false for small ε at t = 2 and true for large t | true as typed; the hypothesis is asked for x ≠ 0 only, as in the README |
| `Route` | `l m n : ℕ` | 2.6 | (2,2,1): nodes (0,0), (1,1), mark (1,0) satisfies the four fields; nodes (0,1), (1,0) fails `nodes_eq` | agrees |
| `Packs`, `bonus` | capacities on `Fin l × Fin n`, `Fin l × Fin m` | 2.6 | l = m = 1, x = (1,2): y = 3 gives 3, y = 1 gives 1; set bounded by Σx and contains 0, so `sSup` is a maximum | agrees |
| `Patch`, `Patch.win` | `I` any type | 2.10 | — | agrees |
| `geomRatio`, `iidMass` | `I` finite | Conventions | ρ(1) = 1/2, ρ(3) = 3/4, ρ(−1) = 0; masses of geom(1): 1/2, 1/4, 1/8; 0^0 = 1 gives the point mass at 0 | agrees |
| `StormCondition` | — | 2.10 | q = 1/10, a = 10, b = 1 needs l ≥ 100n and 11l ≤ m | agrees |
| `storm_estimate` | all binders in the signature | 2.10(b) | q = 1/10: left side −l·n·a ≤ 0 ≤ p; q = 1/100: factor 4/5 | true as typed; equals the README |
| `geometricExchange` (addition) | `[DecidableEq ι]` | unit | (2,0,1) ↦ (3,1,0) ↦ (2,0,1) | agrees |
| `geometricExchange_involutive_map_pi` (addition) | `p : ι → unitInterval`, `p l ≠ 0`, distinct i, j, k | unit | ρ = (1/2,1/2,1/4): masses 3/256 and 3/256; ρ = (1/2,1/2,1/2): 1/64 and 1/128; p_i = p_k = 1: states of positive mass fixed | true as typed |

Headline theorems of the README (Summary): the hydro theorem 3.16, averaging under two spins 1.3(d), the storm estimate 2.10(b), the multinomial loss 1.5(b). The last three are stated; the first, and the yield estimate 3.14(f), are named in the module docstring as not statable with the carriers they lack, and I found none of those carriers (scenes, engines, fleets, sector prices) in the pinned Mathlib or Tau Ceti. No declaration is padding: every definition is used by one of the three theorems, and none of the three follows from the library in a step.

## The pass: README statements

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1(a)–(d) | ℤ/4, p = 1 + 2x; zero weight on {x, y}; zero ring | p² = 1 + 4x + 4x² = 1 leads with 0; under the definition x + y leads with neither x nor y; in the zero ring 1 = 0 and every clause holds | holds; the route of (c) uses only x < y ⇒ x + z < y + z |
| 1.2(a) | I empty, n = 0, 1, 2; I = {0,1}, n = 2 | C(0,0) = 1, C(0,1) = 0, C(1,2) = 0; C(3,2) = 3 | holds with truncated subtraction |
| 1.2(b)–(d) | I = {0,1}, one slot, D = 2; I = {o} | expanding twice: X_0 ↦ X_0 + X_1 − X_1; folding X_0^a(X_0 − X_1)^b has coefficient 1 at X_0²; expanding X_0² ↦ X_0² + 2X_0X_1 + X_1² | holds |
| 1.3(a) | the affine set of vectors leading at i contains column i of B and not 0 | minimum of the weighted max-norm is positive, depth finite | holds, by the unit of PadicFunctionalAnalysis |
| 1.3(b) | A = [[1,1],[0,1]], p = (0, 2 log 2); p = (2 log 2, 0); p = (log 2, log 2) | q = (2 log 2, 0), C = [[0,−1],[1,1]], det A·det C = 1, Σq = Σp; the other two go to themselves | holds; reverse bound, both inequalities of the total, lower bound and truncation rederived |
| 1.3(c), (d) | energy argument with m = (r + q)/2; ι = {o} | strict at t = m_k: m_k < (max(r_k, m_k) + max(q_k, m_k))/2; in (d) r_o = max r ≥ average and exp(−e) ≤ |B_t(j,o)| ≤ exp(r_j − r_o) | holds |
| 1.4 | I = {o} | Reg = {pure_o}, mult = 1, e ≥ 0, q = p | holds; the spin (entry_t, entry_t, w∘expo) checked against 1.2(b)–(d) |
| 1.5(a) | (p, j) = (2,4), (2,7), (3,9) | defects 1, 3, 1/2 = digit sums over p − 1; induction step 1 < εj/2 for j > 2/ε | holds |
| 1.5(b) | 𝔽_p(T), D = p, m = (1, p − 1); M with ΣM ≤ 0 | mult = p = 0 in characteristic p; with ΣM ≤ 0 any δ works | holds; characteristic 0 needed |
| 2.6(a), (b) | l = m = 1; n = 0 | bonus = min(Σx, y); 0 | holds |
| 2.7(a) | chunk (2,2,1), nodes (0,0), (1,1), mark (1,0) | det = X_(y_00)X_(x_10)X_(y_11) − X_(y_10)X_(x_10)X_(y_01); weights 11 and 101 with β = 10 | holds |
| 2.7(b), (c) | empty route; a with no packing room | ok(0, 1); p = X^a, income term 0 | holds |
| 2.8(a) | a = 1; a ≤ 0 | mean 1, variance 2; 2(a+1)² − (3+2a)a + a² − 2 = a(a+1); ρ = 0 gives the point mass | holds |
| 2.8(b)–(d) | exchange above; l = m = 1 rain and drain | rain: L(1,1) = P − z(v_0) + min(z(v_0), z(b_00)); drain: L(1,1) = P − max(z(v_0), z(h_0)) − z(b_00); the two recursions rederived for general (l, m) by induction along a round | holds |
| 2.9 | l = m = n = 1, x = y = 1 | after(1,1) = −1; 1 ≤ 1 + 1 | holds; route checked (positive levels are routes, at most max(−after(n,l), 0) nonpositive levels, at most n marks each) |
| 2.10(a) | q = 1/10, a = 10, b = 1 | C = 11, D = 11/13, U = 120; 11/24 = 11/24; 10/11 = 10/11 | holds |
| 2.10(b) | the chain of inequalities at q ≤ 1/10 | (1+q)(2+q)/(1+2q) = 1.925 ≤ 4; nU, (C+1)/q, (D+1)/q ≤ 2qla each; total 14qla ≤ 20qla | holds |
| 2.11(a) | J = {0}, A(x_0) = 1, A(y) = 20 and 2 | means 105/121 ≈ 0.867769 and 3/8; bounds 6/7 and 0 | holds |
| 2.11(b) | scalar case | (2M+1)/(A(y)+1) ≤ 8q + q = 9q ≤ 20q | holds |
| 2.12(a) | one index, Y = {y}, v = 5, q = 1/2, p = (1/2)δ_5 | both sides f(5)/2 | holds |
| 2.12(b) | I = {0,1}, i = 0, a = 1, k = 1, d = 3 | 1/2 ≤ 3/4; ρ(a) ≤ (d−j)/(#I+d−j−1) from #I·a ≤ d − j | holds |
| 2.12(c), (d) | — | (a) with uniform laws on Parts(J, D(s)) and tails by (b) | holds |
| 3.13(a)–(f) | monomials; I = {o} | (a) is an equality; (e) reduces to the monotonicity of (d) | consistent with the cited rules; (f) for any real w because the outer trial is flat |
| 3.14(a)–(f) | signs of η; a fleet with n = 0 everywhere | η < 0 gives D(s) > #I·z; the hypotheses force M(s) > 0 and e ≥ 0, so x − e ≤ gross follows | consistent |
| 3.15(a), (b) | E = 0, D = (1, 2), ϱ = 1; γ = 0 | profile max(0, n(k−2), n(1−k), A_n(1−k)); limit a·(1 − 1/2); {k₁ > 0} has infinite mass | holds; both facts on Λ rederived from the definition in PressureLawsAndTaggedPackets §1.2 (on ℝ: Λ(|k| > ε) = 2/ε = √(2π)·√(2/π)/ε) |
| 3.15 Definition | the constant engines +∞ and 0 | +∞ is a hydro engine; 0 is not (earn fails when the masses are positive) | the class is not empty and not everything |
| 3.16 | p = 3, t_i = 2, m = (1,2) | w(3) = 3^(−1/2) ≈ 0.577350; 2e ≥ (1/2) log 3 ≈ 0.549306 | consistent; the statement compared with the library's `hydro` (OAI26lib line 82) |
| unit PadicFunctionalAnalysis §1.5 | ℚ trivial, line x₀ + x₁ = 1, c = (1,2); ℝ ⊇ ℚ, c = (1, √2) | norms 1, 2, 2; minimum at 2 − √2 ≈ 0.585786, irrational | holds; elimination step: c_i|λ||y_i − z_i| ≤ |x_k|c_k ≤ ‖x‖_c |
| unit CompactOperators §1.8 | ℚ_p, [[1,1],[p,2p]], a = (1, 1/p); ℝ, [[1,1],[−1,1]] | det p, norm 1/p = ∏ a_i b_i, also at p = 2; det 2 > 1 | holds |
| unit QueueingNetworksAndReversibility §3.5 | as 2.8 | as 2.8 | holds |

## Verified sound

- Declarations read: 20 (18 of `Suggested.lean`, 2 of the Lean addition). Targets read: 17 sections with 49 lettered clauses and the Definition of 3.15, and the three units under `additions/`. Checks recomputed: 31 of the README, the 5 witnesses of the Conventions and the 7 of the units; none false, none vacuous. Sibling citations checked: 29 on `*Needs:*` lines (table above) and 7 outside them.
- Locators verified: all 14 of OAI26TSF (Definition 8.44, Theorem 8.45 and the Wishart estimate on p. 204; Section 8.6.2 on p. 207 with Definitions 8.46–8.50 on pp. 207–210; Section 8.6.3 on p. 213 with Definitions 8.51, 8.52 on p. 213 and 8.53 on p. 215), with the seven differences of 3.17 read against the text (the scalar bound hM(1 − M/B), the Wishart expression, linear programming duality in the paragraph after Definition 8.48, Chernoff, stars and bars and Stirling and the unramified extension just before Definition 8.53, the Smith form after it); all 4 of Sep09 (Section 2.2 and (2.19) on p. 10, (2.20), (2.21) and Lemma 2.3 on p. 11); and 75 declaration names of OAI26lib in 14 files opened at the commit (Lead, Pivot, Rotate, Loss, Burke/Route, Burke/Sky, Burke/Storm, Burke/Single, Burke/Draw, Burke/Survey, Gas/Yield, Burn/Cage, Burn/Hydro, Burn/Hot), each name found, and the statements of `two`, `eventually_loss`, `storm`, `geom_le`, `survey`, `Hydro` and `hydro` compared with 1.3(d), 1.5(b), 2.10(b), 2.12(b), (c), the Definition of 3.15 and 3.16(a).
- Library names at the pins: every Mathlib name on a `*Needs:*` line or in the contracts exists (`Finsupp.weight`, `MvPolynomial.coeff_mul`, `Sym.card_sym_eq_choose`, `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `Nat.sSup_mem`, `IsCompact.exists_isMinOn`, `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`, `one_add_mul_le_pow`, `MonomialOrder.degree_mul`, `ProbabilityTheory.geometricMeasure`, `MeasureTheory.tendsto_integral_of_dominated_convergence`), and the three Tau Ceti determinant lemmas are in `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean` with the hypotheses the README gives. No pinned declaration states the weighted determinant bound, the attainment for weighted max-norms or the exchange of geometric variables.
- Ownership: searched the roadmaps on main and the open roadmap pull requests for weighted max-norms, the weighted determinant bound, exchanges of geometric variables, last passage with geometric weights, hydro engines, tail domination and pivot steps; no second owner. `IsStable` exists in Mathlib's root namespace; the declaration here is `Spin.IsStable` in the roadmap's namespace and does not clash.
- Policy: the pull request changes only the package folder (README, Suggested.lean, the three units, `additions.json`, metadata, sources and the package report); no `set_option`, no `lemma`, no sorry'd data, no pull-request number, process narrative, machine path or line-number locator in the README, the Lean file or the units; every section has a Locators line.
- Units: each is appended at the end of its layer in the form of the layer's last unit (a `###` heading, prose with an inline `*Needs:*` for PadicFunctionalAnalysis and CompactOperators; "Prove …", Checks, then `*Needs:*` for QueueingNetworksAndReversibility), with the next free id on main (1.5, 1.8, 3.5); none carries a record line or a gap; the one that cites a source (Sep09) uses the locators the README gives.
- Dependency check: `depcheck: 110 roadmaps, 505 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the edge of R01.
- Section check: citations of roadmaps not on main were read against the open heads of ArithmeticTensorProductFormulaPartII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).
- Filed text: 17 sections compared, with the Scope, statuses, notation, "Why it matters" and sources paragraphs; departures: none. The filed citation of Part II §14(d) is carried and is the subject of R01. Reworded and explained in the Conventions: step → pivot step, Wet(l, m, n, a, b, q) → the storm condition, scene(p, b) → gbill(p, b), bank of a bundle → bundle asset, shift(β, s, η) → β + η·1_s. The three filed additions "to CompactOperators §1.1", "to PadicFunctionalAnalysis §1.3" and "to QueueingNetworksAndReversibility Layer 3" are the units 1.8, 1.5 and 3.5 at the ends of those layers. Statuses T1 and T2 are as filed in every section. Added beyond the filed text and checked: 1.1(d), 3.16(b), the Checks and witnesses, the source Sep09, `Suggested.lean`.

Source independence: 37 passages compared with 3 sources (28 docstrings and declarations of OAI26lib in 8 files against 1.1, 1.3, 1.4, 1.5, 2.6, 2.10, 3.14 and 3.15; 7 passages of OAI26TSF against the seven differences of 3.17; 2 of Sep09 against 2.8 and the unit), none shared beyond identifiers and formulas; largest share OAI26lib, about 208 of about 226 locators; contents compared with OAI26lib (its files in import order): independent, since the sixteen sections gather between one and five files each, and the order is the one the `*Needs:*` lines force (1.4 on 1.1–1.3, 2.7 on 1.1 and 2.6, 2.10 on 2.8 and 2.9, 2.11 on 2.10, 2.12 on 2.11, 3.13 on 1.4, 3.14 on 2.12 and 3.13, 3.16 on 1.5 and 3.13–3.15); a roadmap of one development's theorem cites that development most.

Research link: 3.16 is the engine bound behind the activation inequality that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 8.45 with Sections 8.6.2–8.6.3, uses; 2.8 is the Burke property of last passage with geometric weights (Seppäläinen 2009, Lemma 2.3). Rests on the README's Summary and 3.17 and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read at commit 25d68c0 (`hydro`, `two`, `eventually_loss`, `storm`); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, combinatorics, discrete probability). No cited author matches the pull request's author. The lowest sections rest on Mathlib alone.

## Not verifiable

- ActivationOfProjectedProductsPartII §4.14(d) and §4.15(c): no text to open (R01). I compared the Conventions' recall with §14(d) of that roadmap's filed text only.
- The routes of 3.13, 3.14 and 3.16 are outlines (status T2) whose detailed proofs are in library files I did not open (Gas/Vapor, Batch, Furnace, Element, Flash, Long, Cylinder, Winder; Burn/Board, Vent; the RankCircuits files). I checked the statements against the cited supplier rules and, for 3.14(f) and 3.16(a), against `yield_est` and `hydro`; the intermediate steps are taken on the library's word, as the status says.
- The declaration names of the library files not opened (Register, Twist, Valuation, the other Burke files, the files of the previous item): not checked.
- Nothing was built in this pass: the Lean statements were read, with their binders and instance arguments, not elaborated anew.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_le_of_two_spins`, `eventually_exp_neg_le_registerMult` and `storm_estimate` restate `two` (Pivot.lean), `eventually_loss` (Loss.lean) and `storm` (Burke/Sky.lean) of openai/math under other names and binder names; that repository is Apache-2.0 with the copyright placeholder unfilled.
- **Scope.** The Summary (README line 3) names as end goals zeros of elliptic L-functions on the central line, rank equal to order of vanishing and finiteness of Ш, each "from named inputs" in the source collection; no statement of this roadmap involves them.
- **Licence.** Sep09 is a set of lecture notes on its author's page, not a refereed text; it is cited for one lemma, in 2.8 and in the unit added to QueueingNetworksAndReversibility, which proves the lemma by its own route.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "42ba11cbbbfb5901ac7aae5f75c9c29ff424497d", "job": "RT-ActivationOfProjectedProductsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
