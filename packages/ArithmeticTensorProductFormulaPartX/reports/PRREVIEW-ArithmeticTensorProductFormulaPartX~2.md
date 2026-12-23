# Review of ArithmeticTensorProductFormulaPartX (pull request #8408 at a9fe7aa)
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, and that review had no finding to repair; this full review recomputed every statement at its degenerate cases, reread the fifteen sampled targets in the OpenAI library at commit 25d68c0, and resolved every supplier citation at the suppliers' heads, all without a defect in a stated result. There are five small corrections (two carried over: the description's prose, and the CATZeroSpaces §5.3 that another open pull request also adds; three new: *Needs:* lines that omit the roadmap whose definitions the sections recall, a remark argued in two roadmaps, and lists of CATZeroSpaces that the three new sections leave untouched) and two format notes. One question goes to the author, and one licence fact is left to the human reviewers.

Earlier findings: the previous review of this head had none. Its two small corrections and its format note are not repaired (the folder and the description are unchanged) and are carried below as C01, C02 and N01.

## C01 — Three sentences of the description do not match the head

"The open pull requests that must merge first are in the merge order below" leaves out PressureLawsAndTaggedPacketsPartII, which the README lists under Exact supplier contracts (its §§1.1 and 1.13 hold the definitions recalled in 1.1, 1.2, 1.5(a), 2.1(b), 2.4 and 2.5) and which is now an open pull request that adds that roadmap. "Everything else named in the README is a consumer, not a prerequisite" is not true of it, nor of CATZeroSpacesPartII (3.1, Comparisons) and ContinuousRankLatticesAndFiltrationsPartII (Scope and ownership), which are named for comparison only. "New sections at the end of a layer" understates the CATZeroSpaces addition: §5.3 at the end of Layer 5, §§6.4–6.5 at the end of Layer 6, and three declarations appended to that roadmap's `Suggested.lean`.

Text that would be right: "PressureLawsAndTaggedPacketsPartII, whose §§1.1 and 1.13 hold the definitions recalled here, is an open pull request that merges first; CATZeroSpacesPartII and ContinuousRankLatticesAndFiltrationsPartII are named for comparison only; every other roadmap named outside the merge order is a consumer." And: "Supplier additions: CATZeroSpaces §5.3 (end of Layer 5) and §§6.4–6.5 (end of Layer 6), with their declarations appended to its Suggested.lean; nothing else in that folder changes."

## C02 — Two open pull requests both add a CATZeroSpaces §5.3

Here CATZeroSpaces §5.3 is rigidity across two half-spaces. The open pull request that adds ArithmeticTensorProductFormulaPartV adds a different §5.3, the flat strip for two flats (its CATZeroSpaces README, line 622). The second to merge renumbers its addition and its citations; for this pull request those are section 3.10 (statement, route, *Needs:* line, Status), the Layer 3 Dependencies paragraph, the CATZeroSpaces entry under Exact supplier contracts, and the docstring of `dist_eq_norm_of_halfSpaces`.

## C03 — Six sections recall their definitions from PressureLawsAndTaggedPacketsPartII, and no *Needs:* line names it

Sections 1.1, 1.2, 1.5, 2.1, 2.4 and 2.5 each say that their definitions are those of PressureLawsAndTaggedPacketsPartII §1.13 or §1.1, "recalled here", and Scope and ownership says they are owned there; that roadmap's §1.13 in turn says this one "is to cite this section". The *Needs:* lines of the six sections (lines 63, 82, 165, 245, 305, 321) and the Dependencies paragraphs of Layers 1 and 2 name only the other suppliers. The work is scheduled from those lines, so a reader of them sees no edge to the roadmap that owns `⪯`, respecting prices, modular tables, sites, Step and Mix, and the two roadmaps could each be implemented with definitions of their own.

No stated result changes: the definitions are written out in full here and agree with §1.13 there (I compared them clause by clause, including the triple `(cn, kn, ⌊n/c⌋)`). The repair is to add `PressureLawsAndTaggedPacketsPartII §1.13` to the *Needs:* lines of 1.1, 1.2, 1.5, 2.1 and 2.5 and `PressureLawsAndTaggedPacketsPartII §1.1` to that of 2.4, with the same in the two Dependencies paragraphs. That roadmap's own *Needs:* lines do not cite this one, so no cycle arises.

## C04 — The Remark of 1.2 is argued a second time in the roadmap that owns the definition

The Remark of 1.2 (on dyadic tensors with one leg per site, `⪯` is `⪯₂`) is listed under "Owned here". PressureLawsAndTaggedPacketsPartII §1.13(b) states and argues the same equivalence in its own text, with `ε = 1/(2c)` where 1.2 takes `ε < 1/c`. Both arguments are correct, so nothing is false; a reader cannot tell which roadmap an implementer should prove it in. Either cite §1.13(b) for it and keep the consequence used in 1.7, or say in one clause that §1.13(b) explains it and the statement with its status T1 is this roadmap's.

## C05 — The three sections added to CATZeroSpaces leave its own lists as they were

The new CATZeroSpaces §6.4 has "ContinuumRandomTrees §§1.1 and 1.3" on its *Needs:* line, but Exact supplier contracts of that roadmap has no entry for ContinuumRandomTrees, and its Layer 6 Dependencies paragraph still reads "6.1 and 6.2 need only Tau Ceti and Mathlib; 6.3 needs …", silent on 6.4 and 6.5; Layer 5's ("5.1 needs 1.3. 5.2 needs …") is likewise silent on 5.3. A reader of those lists does not learn that CATZeroSpaces now rests on ContinuumRandomTrees. The repair is one sentence at the end of each of those lists naming the new sections and what they need (6.4: ContinuumRandomTrees §§1.1 and 1.3; 6.5: 6.1; 5.3: Tau Ceti and Mathlib only).

The three statements themselves hold as written: I recomputed the route of §5.3 (the Euclidean identity, both `≥` steps), its `ℓ¹` counterexample (`d(f 2, f(−3)) = 1` against `5`, cross pair `(1, −1)` at `ℓ¹` distance `2`), the CN inequality from the four-point condition in §6.4, and the Checks of §§6.4–6.5; the three declarations elaborate.

## N01 — The Check of 3.10 rests on a later section

"The cross pair is needed" (line 632) applies 3.10 to the tripod's tree distance, which is the pair distance of a modular price only by 4.1. It could be stated as an instance of CATZeroSpaces §5.3 for the tree distance, or keep its place and say that the price is the one 4.1 gives.

## N02 — The "Clause labels" convention speaks of roadmaps that are not yet written

"The roadmaps that use this one … cite it in a numbering of their own, §1–§13" (line 19) describes the texts filed for the consumers; no roadmap on main or in an open pull request cites this one by section. Would "The consumers named below were planned against a numbering §1–§13; its sections are these: …" read better a year from now?

## Questions for the author

- Adding §5.3 and §§6.4–6.5 changes Layers 5 and 6 of CATZeroSpaces, a roadmap on main, and the pull request adds no file under `goals/fingerprint-changes/`. Does the repository's fingerprint check ask for a record here (a layer that gains a section would be `strengthened`)? I could not settle it: run on this branch the script stops on an unrelated record file that main gained after the branch point.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 heights, closeness, pure kernels | 3/4, 5, 1/3; `1.5·2^(−b)`; infinitely many constant factors | 4·3/4 = 3, 2·3/4 = 3/2; 5 ≤ 8, 5 > 4; `2^b − 1.5·2^(−b) > 2^(−b)` iff `4^b > 2.5`; `finprod` with infinite support is 1 at every point | holds | none (C03) |
| 1.2 `⪯` and its Remark | entry 1 against 0; `ε < 1/c`; `c′ = max(c, ⌈1/ε⌉)` | `min(1, 2ⁿ − 1) > 2⁻ⁿ`; `εn ≤ ⌊n/c⌋` once `n(1/c − ε) ≥ 1`; `⌊n/c′⌋ ≤ εn`; missing sites give all-ones matrices of height 0 | holds | none (C03, C04) |
| 1.3(ii) in Lean | signature | `[Fintype ι] [Nonempty ι]`, three `IsLayout`; `simp_all` leaves the goal | holds | none |
| 1.4(v)–(viii) | `e₀⊗e₀ + e₁⊗e₁`; `p`-th powers at `c″ = c′p` | sum is `I₂ = Δ_{a,b}(2) = u ⊗ β`; `⌊n/(c′p)⌋ ≤ ⌊pn/c′⌋` | holds | none |
| 1.5(i), (i′) zero-width price | laws at `c = 0`, empty family, `S = ∅` | `P(0·T) = −∞ = ln 0 + P(T)`; empty sum 0 and `sup ∅ = ⊥`; law (5) vacuous on `∅` | holds | none |
| 1.6(ii) duality (headline) | `X = ∅`; `Y = ∅`, `t ≠ 0`; one site; step 2 | both sides true; both false (`\|t\|ⁿ ≤ 2^(−cn)` for all `c` forces `t = 0`); both "t = 0 or u ≠ 0"; `P(u) = P(w) − W(S)·ln 2 < ln 2` | holds | none |
| 1.7(a), (b) | `I₂` against `⟨1⟩` on two sites | flattening ranks 2 > 1, so `log₂` separates: 1 > 0; (b) follows from 1.6(ii), (a) and the Remark | holds | none |
| 2.1(i) | `f = id`; `I = ∅`; `S = ∅` | `mapData id L = L`; transport to a point then 1.4(vi); no factors on `∅`, same integer mixture works | holds | none (C03) |
| 2.2(ii), (iii) | ℓ∞ square; `f(a) = f(b)`, `a ≠ b` | `4 ≤ 1/2 + 1/2 − 1 = 0` false; label on one site costs `W({f a})·ln 2 = 0`, so `d(a, b) = 0` | holds | none |
| 2.4 laws | `0·x`; `t·shift_r` | `0·a(v) = a(0) = 0`; `(t(x₁ + r), t·x₂)` on both sides | holds | none (C03) |
| 2.5 scenes with modular prices | `Y = ℝ²`, apartments `c·ι`, `c ∈ {1, 2}` | `2·ι(1/2) = e`: steps `r = 1` and `r = 1/2` on one pair | holds | none (C03) |
| 2.6 dual-test prices | two sites at wire distance `g` | `P(wire_ab(2)) = g·ln 2`; route steps match `buy_comparison`, `bursa_mono`, `mprice`, `dist` | holds | none |
| 2.8 | `E = 0` | zero flat, price of 1.5(i) on a point, distance 0 | holds | none |
| 3.1 stars | tripod points; `line_(1,1)`; ℓ¹ model in Lean | 1 + 2 = 3, \|1 − 2\| = 1; `±1 ↦ (1,1)`; `dist(e₁, 2e₂) = 3` proved in a scratch file | holds | none |
| 3.3(iii) | three tips; `I = ∅` | pairwise `D = 2`; `⟨v_r, v_s⟩ = −1` gives `v₁ = v₂` against distance 2; gap 0 ≠ 1 | holds | none |
| 3.4 | charts through (1,1) | `‖v‖ = ‖w‖ = ‖v − w‖ = 2`, both midpoints the origin, 0 against 1 | holds | none |
| 3.5(iv), (v) | `D < 0`; `A = u`, `B = s ∪ v` | `a = 0`, `v = e₀`: `0 + bD·ln 2 < 0`, so Hit always holds and (iv) is vacuous; `W(s) ≤ W(A ∩ B)` gives the displayed form | holds | none |
| 3.6 | `n = 0`; `c = 0`; `I = ∅` | gain = `a` (`E ξ⁺ = 1/√(2π)`); 1.9 ≤ 2 but 3.61 > 2; hypothesis false since gain > 0; `sup cⁿ·gain(c, a) = a^(n+1)·M` | holds | none |
| 3.7(iii), (ii) | `ι = ∅`, one apex; step 4; step 5 | Loft is ℝ, `d(g(0), w) = a ≤ ρA`; `D′ ≤ ρ(r² + A²)^(1/2)`; `D′² − ρ²r² ≤ ρ²A²` | holds | none |
| 3.9 clones | `a`, `b` together (`b` on the wall) | take `f ∋ b`: moving the leg costs 0, so `P(cv) ≤ P(λ)` and Hit fails at `D = 0`; "ready" is then unsatisfiable, no clash of 0 with 2 | holds | none |
| 3.10 rigidity; CATZeroSpaces §5.3 | fold; ℓ¹ path; `y = x + s(a − x)` | 0 against 2; 1 against 5; `(1 − t)x + ty = a` at `t = 1/s` | holds | none (N01, C02) |
| 3.11 the step | readiness at `z = (o, −H)` | `(d² + H²)^(1/2) < H + 1 − D` for large `H` since `D < 1`; tips lie in the chart's image because `j(0) = o` | holds | none |
| 3.12 induction | `A = ∅` | `P = ℝ`, `e = 0`, both sides 0; matches `growAxes` | holds | none |
| 4.1 (headline) | `m = 0`, `A = ∅`; four-ray star | point, table 0; speeds agree per factor, 4 rays into ≤ 3 directions | holds | none |
| 4.2(a′) (headline) | `I = ∅`; three tips; core line | groves `{0}`, reduces to ℝ; table 2; \|x₁ − y₁\| | holds | none |
| 4.3(b′) | `e(i) = e(j)` | `G(x) = G(y)` forces `x = y`, then tip(1) = tip(2) | holds | none |
| CATZeroSpaces §6.4 | four points on four rays; tripod | pairing sums all 4; `1 ≤ (4 + 4)/2 − 1 = 3`; `p² − q² ≤ 4pδ − 4δ²` from `q ≥ \|p − 2δ\|` | holds | none (C05) |

Supplier citations of the changed sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | layouts, factors seen at a site |
| 1.1 | ArithmeticTensorPrices §3.1 | yes | yes | heights, closeness with `g ∈ ℤ` |
| 1.2 | ArithmeticTensorPrices §3.1 | yes | yes | real form of closeness |
| 1.2 | ArithmeticTensorPrices §4.1 | yes | yes | `⪯₂`, one matrix per party |
| 1.2 | ArithmeticTensorPrices §4.2 | yes | yes | flattening ranks (Check) |
| 1.3 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | pure kernels with a scalar |
| 1.3 | ArithmeticTensorPrices §3.1 | yes | yes | heights |
| 1.4 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | labels |
| 1.5 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | laws (1)–(5) |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | label value |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude prices |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | clause (v) |
| 1.6 | ArithmeticTensorProductFormulaPartIII §8.1 | yes | yes | dominated homomorphism, rate clause |
| 1.6 | ArithmeticTensorProductFormulaPartIII §10.1 | yes | yes | monoid of objects, route step 2 |
| 1.6 | ArithmeticTensorPricesPartII §8.4 | yes | yes | objects |
| 1.6 | ArithmeticTensorPrices §9.3 | yes | yes | clause (a) |
| 1.7 | ArithmeticTensorPrices §4.1 | yes | yes | `⪯₂` |
| 1.7 | ArithmeticTensorPrices §4.2 | yes | yes | modular prices |
| 1.7 | ArithmeticTensorPrices §9.3 | yes | yes | clause (b), two or more points |
| 1.7 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary with local prices |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | transport |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | prices |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | yes | yes | clause (a), `r·P` at `v^r` |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | yes | yes | clause (b) |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.6 | yes | yes | clause (c) |
| 2.3 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | clause (e), with the bound |
| 2.4 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, `site_F` |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude price |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | clauses (v), (vi) |
| 2.6 | ArithmeticTensorPricesPartII §8.4 | yes | yes | transaction law, clause (a) |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | "Pull-backs and multiples", any map |
| 2.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats |
| 2.7 | ArithmeticTensorPricesPartII §8.4 | yes | yes | clause (d) (Example, Check) |
| 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | clause (i) |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | yes | yes | clause (c) |
| 3.1 | CATZeroSpaces §6.4 | yes (this pull request) | yes | metric, lines through the vertex |
| 3.2 | CATZeroSpaces §6.5 | yes (this pull request) | yes | metric when the factors are metric |
| 3.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scene axioms |
| 3.4 | CATZeroSpaces §6.5 | yes (this pull request) | yes | charts on products |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | clause (v) |
| 3.5 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | limit over finite sets |
| 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | yes | yes | extension |
| 3.5 | ArithmeticTensorPrices §9.3 | yes | yes | shared-bit price `W` |
| 3.5 | SpectralPointsOfPlacedTensors §7.1 | yes | yes | definition, diminishing increments |
| 3.5 | SpectralPointsOfPlacedTensors §7.2 | yes | yes | clause (a) |
| 3.5 | SpectralPointsOfPlacedTensors §7.3 | yes | yes | `δ` intersecting submodular |
| 3.6 | ArithmeticTensorProductFormula §1.1 | yes | yes | `√(2π)` normalisation |
| 3.7 | ArithmeticTensorProductFormula §1.1 | yes | yes | Gaussian width |
| 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | limit price |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | yes | yes | clause (d) |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | yes | yes | clause (c) |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.1 | yes | yes | clause (a) |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.2 | yes | yes | clause (b) |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity |
| 3.9 | ArithmeticTensorPrices §9.2 | yes | yes | clause (c) |
| 3.10 | CATZeroSpaces §5.3 | yes (this pull request) | yes | same hypotheses; id shared (C02) |
| 4.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames |

- Source locators checked: the 15 sampled targets against OAI26lib at 25d68c0, 45 files read (`Comparison`, `Respects`, `Distances`, `Preserves`, `ModularPrices`, `Rich`, `Flats`, `Rich.fire`, `Rich.step`, `Ready`, `Ready.clone`, `Together`, `Cut`, `Hit`, `dual`, `screen`, `test`, `Pillar`, `Hub`, `ray`, `line`, `isometry_line`, `pair_line`, `corners`, `gain`, `bursa_mono`, `mprice`, `dist`, `tip`, `Goal`, `tripodsOn`, `tripods`, `Tripods`, `growAxes`, `prices`, `star_done` read in full; every other named declaration found in its file). ATG Definition 5.1 and Lemma 5.2 (ATG lines 577–603, printed p. 12); OAI26RHE Definition 3.41, Example 3.42, Theorem 3.43 (lines 8011–8029, p. 156), Definitions 3.44, 3.45, 3.48 (pp. 157, 158, 166).
- Library declarations opened at the pin: Mathlib `Finsupp.dist_def` (Analysis/Normed/Lp/Finsupp.lean, `p : ℝ≥0`, `Fact (1 ≤ p)`), `WithLp.prod_dist_eq_add` (Analysis/Normed/Lp/ProdLp.lean), `AbsoluteValue.trivial` (Algebra/Order/AbsoluteValue/Basic.lean). No tripod, wedge of rays, Gaussian width, layout or modular comparison in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 59 rows above, plus PressureLawsAndTaggedPacketsPartII §§1.1, 1.13 and 2.9 at its open head, ArithmeticTensorPricesPartII §5.2 ("Not claimed" paragraph), CATZeroSpacesPartII §3.4, ContinuousRankLatticesAndFiltrationsPartII §6.1(a), AsymptoticSpectra §1.2, ContinuumRandomTrees §§1.1 and 1.3.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 101 roadmaps, 442 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, citations read at the open heads of the eight suppliers not on main. No change outside the two folders.
- Elaboration: `Suggested.lean` gives 8 warnings, all "declaration uses `sorry`", and no error; the CATZeroSpaces file likewise elaborates. `#check @name` on the 8 theorems matches the README statements, no binder lost. One-tactic probes (`simp_all`, `simp`) close none of 1.3(ii), 2.8, 4.2(a′). Headlines 1.6(ii), 4.1, 4.2(a′) are stated; 2.6 is named in the docstring as not statable, and the Lean file of ArithmeticTensorPricesPartII, which owns dual-test prices, declares none.
- Filed text: 13 sections (§§1–13, board issue 40876) and "Why it matters" compared; departures: none. §§1, 5 carried as recalled from PressureLawsAndTaggedPacketsPartII §§1.13, 1.1, where the board placed those definitions; §7, §8(iv), §12 generalised from ℕ to any set of axes with the filed case kept beside ((a), (b) beside (a′), (b′)); the two additions to CATZeroSpaces written as §5.3 and §§6.4–6.5.
- Downstream use: 4.2(a), 6 clauses: finite set of sites of ℝ × groves → 3.2 (`StarSceneSite`); width function on its subsets → Conventions; price at it for the trivial absolute value → ArithmeticTensorProductFormulaPartII §3.2(b) (`IsPrice`); respects `⪯` → 1.5(a) (`RespectsComparison`); `⪯` → 1.2 (`ModularLE`); `W({x, y}) = r` on steps → 2.4, 3.3(iii), `D` of 3.2 (`dist`, checked against `WithLp.prod_dist_eq_add` and `Finsupp.dist_def`).
- Downstream use: 1.6(ii), 5 clauses: `S` finite nonempty → `[Fintype ι] [Nonempty ι]`; tensors on layouts → ArithmeticTensorProductFormulaPartII §3.1; `⪯` → 1.2; every `W` and price at `W` → ArithmeticTensorProductFormulaPartII §3.2(b); respecting → 1.5(a). Downstream use: 4.3(b), 4 clauses: star scene → 3.3; `ray(i, r) = tipᵢ(r)` → 3.2; apartments of ℝ → charts of 3.2; frames → PressureLawsAndTaggedPackets §1.1.

Overlap check: read PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartIX and ArithmeticTensorPrices. Shared objects and owners: heights, pure kernels of height `k`, mixtures, `⪯`, respecting prices, modular tables, scenes with modular prices, sites, Step and Mix: PressureLawsAndTaggedPacketsPartII §§1.1, 1.13, recalled here, their theory here (both texts say so; C03, C04); layouts and prices at a width: ArithmeticTensorProductFormulaPartII §§3.1–3.2; flats: ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorProductFormulaPartIX §2.2; `⪯₂`: ArithmeticTensorPrices §4.1; ArithmeticTensorProductFormulaPartV shares only the id CATZeroSpaces §5.3 (C02).

Source independence: 9 passages compared with 3 sources (OAI26lib docstrings of `Comparison`, `Flats`, `ModularPrices`, `Tripods`, `Hit`, `Preserves`; ATG Definition 5.1; OAI26RHE Example 3.42 and Theorem 3.43), none shared; largest share OAI26lib, 30 of 31 locator lines; contents compared with OAI26lib's folders (RankCircuits/Modular, ModGeo, Scene; EllipticRank/Star): independent, sections cut across files and the layer order is forced by the *Needs:* lines (2.1 needs 1.3–1.5; 3.4 needs 2.8; 4.1 needs 3.12).

Research link: 4.2 is the scene hypothesis of the product formula in OpenAI's 2026 formal assemblies for zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; OAI26RHE Theorem 3.43 (§3.3) states the manuscript's form on products of stars. Rests on the README's Summary and on OAI26RHE and OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): modular comparison, modular prices and the star-scene theorem (1.6, 4.1, 4.2) are carried by openai/math lean/OAI/NumberTheory (RankCircuits/Modular, EllipticRank/Star), meeting published mathematics, personal mathematics and fit; field: mathematics (number theory, metric geometry); author CBirkbeck matches no source author (OpenAI).

## Not verifiable

- The library's proofs behind the T2 routes (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7, 3.9, 3.11) were read at their statements and main steps, not line by line; nothing was built from the library.
- The Twist, Power, Rates and Trim files cited without declarations in 2.6 and 3.9 were fetched and found, not read.
- Whether the fingerprint check asks for a record file for the CATZeroSpaces additions (see the question to the author).

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `HasEuclideanCharts`, `IsRichSpace`, `HasHeight`, `IsCloseToMultiple` and `ModularLE` follow nearly clause for clause `Flats`, `Rich` (EllipticRank/Star/Growth/Fire.lean) and `Small`, `Error`, `Comparison` (RankCircuits/Modular/Comparison.lean) of openai/math, Apache-2.0; the names differ.
