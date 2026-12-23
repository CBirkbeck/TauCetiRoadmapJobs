<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7990783288 -->
Red team round 2 pass b (claude) of d6ae68a

Verdict: accepted

**Source independence:** 11 passages compared with 4 sources (8.1 against ATG Section 9 and Corollary 8.5 and against OAI26RHE Section 3.2.2; 8.2 against OAI26RHE Theorem 3.5; 8.4 against its Definitions 3.22 and 3.28; 1.2, 1.3, 4.2, 5.2 and 6.2 and their docstrings against the docstrings of Plant.lean, Compile.lean, ReductionAPI.lean, Backing/Defs.lean and System.lean), none copied; longest shared run 8 words, in the attributed report of Definition 3.28 (OAI26RHE line 6376); largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (the source with a table of contents nearest to Layers 1–2): independent. The library is a file tree with no order of chapters, and the order of the layers is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

**Research link:** Layers 1–2 close the induction on the dimension that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorems 3.5 and 3.27 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Unrefereed preprints; rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, 28 files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics, number theory. Authors: OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. The three findings of round 1 are repaired at this head, and the repair of the first was checked against the collection's library, of which 28 files were opened for this pass. The whole README, the whole `Suggested.lean`, the added unit for ArithmeticTensorPrices and the filed text were read; every Check was recomputed, every readable supplier section opened at its head, and every pinned declaration found. One dependency could not be opened anywhere: the three sections of ArithmeticTensorProductFormulaPartV behind 2.2(c). It is a settled point of an earlier repair and is put to the human reviewers, not raised again.

## Round 1: the earlier findings at this head

| earlier remark | state | witness at d6ae68a |
|---|---|---|
| pass a F01 and pass b F01 (P2): 5.3 is stated "full or not" but cited ArithmeticTensorProductFormula §6.2, stated at full tariffs only, and 5.1 did not carry what 5.3 uses | repaired | The `*Needs:*` line of 5.3 (README line 480) no longer has §6.2 and now has §7.2; the Dependencies of Layer 5 (line 519) and the contract "§6.2: the comparison rules (6.2, 7.3)" (line 788) agree. 5.1 (line 416) now lists "§4.1(a) …, §4.1(c) (reindexing), §4.2(d) (faces and boxes), … the three clauses of §4.3(f) (the direct-sum law, the sum bound and copies)" and (line 417) "§7.2(d) (labels)", each with its reason in the route (line 419). The sentence after the route of 5.3 (line 476) reads "The routes use the rules of 5.1, no rule of comparison and no hypothesis that the tariff is full." Checked in the library at commit 25d68c0: HeckeWeil/T/Strip/Corner.lean (backed), T/Strip.lean (mean_bound, Law.good_of_backing) are stated over an arbitrary tariff with no fullness instance in scope; T/Strip/Square.lean (quote_upper) calls frame_total and t_left; T/Volume/Partition.lean (t_split) and T/Score/Direct.lean (ghz_score, sc_atom) have no fullness hypothesis; T/GetsAPI.lean (GetsRules) asks fullness in every field, and none of the five strip files opened names a comparison lemma. |
| pass a F02 (P2): the Check of 2.3 said equality "only on pairs of V" | repaired | Line 250: "Equality holds exactly when a − b ∈ V, in particular on the pairs of V: a = (0, 1) and b = (3, 1) lie outside V and give 3 = 3." Recomputed: π_V(a − b) = (−3, 0), norm 3 = ‖a − b‖. |
| pass a C01, pass b N01: two additions take ArithmeticTensorPrices §8.6 | unchanged, as the rule on two adders of one id asks | see N02 below |
| pass a C02, pass b C01: the consequence for E-flats in "Downstream consumers" | repaired | Line 724 now cites GaussianModelsFromPlanarPrices §3.1(a) and PlanarPricesInPositiveCharacteristic §1.2(b) and says "through these, 2.3 gives E-flats …". Both were opened: §1.2(b) at the open head 031ad26 turns a dual-test price into a price system on (X, d_p); §3.1(a) of the board design reads E-flats as ln 2 times the price systems on E with the distance of E. |
| pass a C03, pass b N02: "the types being few (LargeDeviations §6.1)" in 6.2; the bound 1 in the Check of 4.1 | repaired | Line 554: "a type is a vector of \|I\| counts between 0 and n, so there are at most (n + 1)^\|I\| of them", with §6.1 cited for the probability of a type class, which that section states. Line 320: "two sites at distance 1, one of them the origin", bound 0·log₂ 2 + 1·log₂ 2 = 1. |
| pass a N01: `*Needs:*` lines of 1.4, 1.5, 4.2, 8.1 | repaired | Lines 129, 155, 342, 663 carry the added sections; the Dependencies paragraphs agree. |
| pass a N02: one docstring line over 100 characters; the `*Needs:*` line of 5.3 names a whole layer | first part repaired, second left for the port | No line of `Suggested.lean` exceeds 100 characters. Line 480 still reads "ArithmeticTensorPrices Layer 8 (Hölder's inequality …)"; the repair's reason holds (the section does not exist on main before the port). |

No repair introduced an error: the new text of 5.1, its new Check (copies at one site), the reworded Checks of 2.3 and 4.1 and step 4 of 6.2 were each recomputed (table under "Verified sound").

## C01 — The partition π_c is said to be fixed by the scale, and the section cited for it fixes none

The opening of Layer 1 (README line 42) says "π_c is the partition the scale fixes (ArithmeticTensorProductFormulaPartIV §7.1)", and 1.2(iii), 1.5 step 1 and the planting all use it. That section, at the open head a9f7484, defines partitions and proves that one exists ("A *partition* is a bijection from the pages onto Tip_k × {0, …, P/q/T − 1}; one exists"); it singles none out. A reader who looks for the fixed partition there finds nothing. No result is affected: Speed(c) holds for every partition (ArithmeticTensorProductFormulaPartIV §7.3), so any one choice works, and the library makes one (Flats/Diag/Plant.lean, plant_local, reads `c.partition`).

Smallest change: "π_c is a partition of c (ArithmeticTensorProductFormulaPartIV §7.1), chosen once for each scale".

## C02 — The lane derivations of 1.3 are defined over any additive group G but use "the code of the lane", which an abstract group does not have

In 1.3 (line 90) G is an additive group, and "the bits of the code of the lane l are available at no cost, and a slide of an available code costs its width". A code and a width exist for the lanes of a scale, the vectors of (ℤ/2)^dH (ArithmeticTensorProductFormulaPartIV §6.3), which is where clause (ii) and 1.4 use them; for the G of clause (i) and of the Check "One lane" the phrase refers to nothing. The library keeps the two apart: slides are defined for any additive monoid (Flats/Diag/Clauses.lean, slideMoves), the lane code only for the lanes of a scale (Flats/Diag/Slide.lean, laneCode). Clause (i) does not use the code, so nothing stated is wrong.

Smallest change: say "for G = (ℤ/2)^d, the d bits of l are available at no cost", or move that half-sentence to clause (ii).

## N01 — Some `*Needs:*` lines omit sections that the section's own route or Checks name

The route of 2.2(c) rests on ArithmeticTensorProductFormulaPartVIII §§6.3, 7.5, 8.2 and 10.2 (the instances behind the speed class) and on the Remark of ArithmeticTensorProductFormulaPartVI §7.1; its line lists §14.2 and §§3.8, 7.4 only. Used by Checks only: ArithmeticTensorProductFormulaPartIV §6.2 (1.2), ArithmeticTensorProductFormula §5.3 and ArithmeticTensorProductFormulaPartIII §1.1 (5.1), ArithmeticTensorPrices §9.1 and ArithmeticTensorProductFormula §2.4 (5.2), ArithmeticTensorProductFormula §2.3 (7.1). All are sections of roadmaps the section already needs, so listing them (or marking them as used by the Check only) adds no edge.

## N02 — ArithmeticTensorPrices §8.6 is the id of two additions

The unit `packages/ArithmeticTensorProductFormulaPartIX/additions/holder-inequality-for-soft-maxima.md` takes §8.6, the next free id of Layer 8 on main, and the open head of ArithmeticTensorProductFormula adds a §8.6 (archimedean local prices) and a §8.7 (soft maxima at large width) there. The contents differ. The second to merge renumbers its addition and its citations (here README lines 32, 468, 519, 744 and 854).

## Questions for the author

- Clause (1) of a lower reduction on scored prices (4.2, 4.4 step 1). A member (B, b) of the supremum for T̄ need not be one for T, since the score is constant only on the support of T̄^⊗n. I checked that the inequality still holds as typed in `IsLowerReduction.scored_le`: cut B by the site-wise totals of the score into at most (n + 1)^(|X|·|u|) boxes, apply the unscored inequality and the sum bound on each, and pass to tensor powers. The library does it through cuts that do not depend on the tensor (T/Score/Dominates.lean, sc_pair, with le_of_cuts and cut_le). Would the route of 4.4 gain from one clause saying so? It now says only that the relation is closed under products.
- 4.1 excludes nothing at dim E = 0 and 3.1 asks dim E ≥ 1. At one site the product inequality is t·Σ_v n_v·ln‖T‖_v ≥ 0, which holds; is dim E ≥ 1 kept only because the library's anchor asks a nontrivial E (T/Prices.lean, anchor)?

## Verified sound

Counts: 94 declarations of `Suggested.lean` read (10 theorems, each with `sorry`; no `sorry` in a definition, no `lemma`, no `set_option`, no line over 100 characters), each elaborated type compared with its README statement; 26 README sections read with their statements, routes, `*Needs:*` lines, statuses and Checks, and the one added unit; 20 printed locators of the three manuscripts verified and 28 library files opened; 45 Checks of the README and 5 of the added unit recomputed; the 167 supplier citations of the `*Needs:*` lines checked at the heads named below (3 not readable); 17 pinned Mathlib and Tau Ceti declarations found.

Filed text: 8 sections compared; departures: none

The eight sections of the filed text (board issue 40875) are carried with their statuses and citations. §5 carries the row `corrected:` of the round-1 repair (the citation of Part I §6 from the strip), checked above against the first finding of both passes. Citations follow the cited texts to their present numbers (PlanarPricesInPositiveCharacteristic §§1.2, 2.4 and 4.3 for the filed §§1 and 3). Beyond the filed text, read as additions and found true: 2.1(a′), 2.3, 4.4(iii), 5.1 with its extended list, 6.1 as a section, 1.1–1.4 as sections, and the Hölder unit at w, w′ ≥ 0.

Policy: the pull request changes only files under `packages/ArithmeticTensorProductFormulaPartIX/`. No gap token and no "must provide" line in the README or the unit. Each of the four planned additions has its record: one unit for ArithmeticTensorPrices, three sections of this roadmap (1.3, 4.1, 5.1), each saying where it belongs.

Headlines and padding: the four headline theorems of the README are the diagonal step, flats in every dimension, the arithmetic statements and the strip theorem. The last two are stated (`exists_isExactPrice_forall_isThermalFamily`, `Law.isGood_of_arch_eq_false`, `Law.isGood_of_hasBacking`); the first two are named in the module docstring as not statable, with the missing carriers (Boolean derivations; dual-test prices), which I confirmed absent from the pinned libraries. None of the ten theorems follows from the library or from another of them in one step. The four definitions whose elaborated type has no `[Field A]` (`pad`, `groupAlong`, `placeAlong`, `mapCoeff`) do not use the field structure, so nothing was lost.

### The added unit: ArithmeticTensorPrices §8.6, Hölder's inequality for soft maxima

It belongs to Layer 8 beside 8.1, is stated for any two finite families and widths, takes the form of the last unit there (a `###` heading after 8.5) and the next free id on main, carries a `*Needs:*` line in the layer's style and no record line, and cites no source: its route derives it from 8.1 (shift law, homogeneity, monotonicity, all stated there) and two Mathlib theorems found at the pin (`Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, Mathlib/Analysis/MeanInequalities.lean). No roadmap on main or at an open head, and no pinned Tau Ceti declaration, states a Hölder inequality for soft maxima (the pinned file Analysis/SpecialFunctions/Log/SoftMaximum.lean has bounds and derivatives only). The supplier's `Suggested.lean` has for 8.1 only the definition `softMax`; no declaration is owed.

### Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §8.6 (unit), inequality | c = c′ = (0, 0), w = w′ = 1; c = (1, 0), c′ = (0, 1); w = 0, w′ = 1; w = w′ = 0; empty family; c ≡ −∞ | 2 = 2; 3 ≤ 2·log₂ 3 = 3.169925; 2 ≤ 1 + log₂ 3 = 2.584963; max(c + c′) ≤ max c + max c′; −∞ ≤ −∞ twice | holds | none |
| §8.6, equality case and last clause | proportional (1, 1), (1, 1); (2, 1), (1, 2); (1, 0), (0, 1); c′_i = w′(c_i − soft_w(c))/w | equal; strict; −∞ < 0; Σ 2^(c′_i/w′) = 1 and ((w + w′)/w − w′/w)·soft_w(c) = soft_w(c) | holds | none |
| 1.1 loading, counts | bits of a display against rows | (T/H)·(P/J⁸ + 2k·(P/q)·(2dT + 1)) < E/(H·J⁵), as q/J⁵ = 2^(5S² − 20MS) exceeds 2k·(2S⁴ + 1); gates E/J⁵ from Gates(p_cmd, E/J⁶) | holds; matches load_plan | none |
| 1.1 Checks | empty plan; plan with b = 1 | M = 0; M(a, 1) = 1, and 2 without the flag | hold | none |
| 1.2(i) n ≤ E ≤ n + E/r^900 | \|Strips\|·H; chips | (P/q/T)·n_ex·q = E − E/r^1000; \|Chip\|·H ≈ (E/J⁴)·(2·log₂ E + 4) and J⁴ = 2^(4S²) exceeds r^900·2h | holds; matches length_bound | none |
| 1.3 Checks | b(v, l) = ¬b(v, l); b(v, l) = b(v, l + δ); φ ≡ 1 | no solution; two per orbit; 2^(H·\|Γ\|) against the bound 2^(6·E·s^400) | hold; (ii) has the hypotheses of the library's compile (\|R\|, \|Γ\| and the cost at most (E/H)·s^360) | none |
| 1.3(ii) row count | 3·(2 + \|R\| + dH + bits of j + \|Γ\| + (E/H)·s^360) | at most 3·(3·(E/H)·s^360 + small) ≤ E·s^400/H | holds | none |
| 1.5 steps 6 and 7 | precisions; number of summands; mix | r⁵E → r²E → 10rE; transitivity at rE < 10rE; (E/J⁶) + 2kE/r^2000 ≤ E/r^1000 bits; 8k·E/r^1000 ≤ E/r^990; E/r^500 + E/r^990 ≤ E/r^100; bound 2^(E·s^400 + r³E + E/r^1000) ≤ 2^(E·s^500) | holds | none |
| 1.5 Check "The payment" | direct payment 2k·n | 2k·(E − E/r^900) > 2k·E − E/r^500 iff 2k < r^400 | holds | none |
| 2.1(a′) | k = 0; k = 1; k ≥ 2 | Large_0 vacuous, so k ≥ 1 is needed; the four eventualities meet at one scale | holds; the library's step has k ≥ 2 and uses k ≥ 1 only | none |
| 2.2(b) | k = 0, 1 by x ↦ 0, x ↦ (x₁, 0); x ↦ (2x₁, 0) | distances 0 and \|a − b\|; 2\|a − b\|, no flat | holds; matches inductionAPI | none |
| 2.3 | E = 0; V the first axis of ℝ²; F = {0} with c times a flat of the line | zero price; 3 ≤ 5 and 3 = 3; d_p((0, 0), (0, 1)) = c unbounded | holds; compactness is for every bound D on any set of sites (ArithmeticTensorPricesPartII §8.4(c)) | none |
| 3.1 | ℚ(√2), ℚ(i); dim E = 1 | completions dense, ℂ-family not; first statement applies, (AP) does not ask it | holds; matches T/Prices.lean | none |
| 4.1(i) and its Check | T = diag(1, 3), 3-adic, a = 1/4, 1, 100; scalar 3·T | log₂(82/81) = 0.017703; log₂(4/3) = 0.415037; 0.992099; bound 1; F shifts by −log₂ 3, F⁺ does not | holds | none |
| 4.1(iii) inequality | T = diag(1, 3); T = diag(3, 9) | 0.415 ≤ 1 + 0; 0.415 − 1.585 ≤ 1 − 1.585 | holds | none |
| 4.2, 4.4 Checks | trivial norm; ℚ with the 3-adic norm and a 2-adic tariff, T = 2 | O = K and identity on exact prices; 0 ≤ −λ·ln 2 fails | hold | none |
| 4.3(ii) | far end with (K, id, id); near end with j onto 𝔽₂ from ℤ at 3 | λ·ln\|ρ\|/a → 0; −ln 3/a → −∞ although j(3) ≠ 0 | holds; a near-end datum forces \|i(ρ)\| ≤ 1 | none |
| 4.4(iii) | R = O; R = K with trivial absolute value | (i); the identity | holds; generalises the library's near | none |
| 5.1 and its Checks | ℝ with the flag on; T = 3·e₁; T = (3, 4) at one site | not full; 3 in both norms; (λ/2)·ln 25 = λ·ln 5, and λ·ln 4 without c_C | hold | none |
| 5.2 | scalar c; identity matrix; (b)(i) at a nonarchimedean tariff | equality; Q ≥ 0; diagonal restriction and summing a leg have operator norm at most 1 for the maximum norm | holds | none |
| 5.3 Gram Check | G = [[1, 0], [1, 1]], H = diag(2, 3) | left ln 6 + ln 2 = ln 12; rows (2, 0, 0, 0), (0, 3, 0, 0), (2, 0, 2, 0) of volume 12 | holds | none |
| 5.3, O, B or D empty | each in turn | \|B ⊔ D\|·t(g) + \|I\|·t(h); \|D\|·t(g_I) + \|I\|·t(h); \|B\|·t(g) + \|I ⊔ O\|·t(h) | the product rule, as the library's rect and rect_swap | none |
| 5.4(e)(ii) | factors exchanged | rows (B × (I ⊔ O)) ⊔ (D × I) are (I × (B ⊔ D)) ⊔ (O × B) after the swap; the left side is unchanged | holds; matches strip_left | none |
| 5.4 Check | r = 1, s = {(1, 0)} | 1·1 + 3·0 = 1 | holds | none |
| 6.1 | point mass; unbounded f ≥ 0 | f(P₀); no clause of a law constrains it | holds | none |
| 6.2 | d = t = 1; ℚ(i); w ≡ 0 | 0.111572 ≤ 0.346574; t/2 − t + t²/d; quotient 0 | holds; the statement is the library's Thermal.pf term by term (20·U·ln\|I\|, (t²/d)·ln\|X\|) | none |
| 7.1, 7.2 Checks | scalar c at a finite place; wire_0 | t·ln\|c\|_v ≤ 0; 0 − 0 ≤ 0 | hold; clauses match the library's System | none |

### Lean declarations against the README

| item | compared with | result |
|---|---|---|
| restated definitions of suppliers (tariffs to laws, places to thermal families, local prices; 71 declarations) | the README's list in Conventions, "Formal statements", and the suppliers' sections | every name is in the README; contents as the sections cited |
| `exists_isExactPrice_forall_isThermalFamily` | 3.1, first statement | same: every number field, dim E ≥ 1, every family dense at infinity, every t > 0 |
| `IsLocalPrice.convexOn_dilate`, `.exists_nearLimit`, `.exists_farLimit` | 4.1(i)–(iii) | same; v^λ written as one absolute value; −∞ cases stated on real values with the separate limit to −∞ |
| `IsLowerReduction`, `IsUpperReduction`, `IsReductionAlong` and the three existence theorems | 4.2(a), 4.4(i)–(iii) | same; clause (1) for T̄ ≠ 0, where both sides are real; true at T = 0 for the upper reduction (0 ≤ 0) |
| `IsBacking`, `HasBacking`, `SatisfiesStrip`, `stripRows`, `totalVolume` | 5.2(a), 5.3 | same; Q(A) on Y × X for the product of M and L, as the library's Backing |
| `satisfiesStrip_totalVolume_of_hasBacking`, `Law.isGood_of_hasBacking`, `Law.isGood_of_arch_eq_false` | 5.3, 5.4(d), 5.4(e)(i) | same; every tariff, every tariff, nonarchimedean |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 3.3, 6.1, 6.2 | open head a9f7484 | yes | E = T·P, n_set = P/J⁸, C_pl = E/J⁶, e_cmd = r³·E, cost rules (1)–(3) |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head 9cb6560 | yes | solutions correspond to inputs; sums over solutions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 6.1, 6.3, 7.1, 7.2 | a9f7484 | yes, except the fixed partition | C01 |
| 1.3 | BooleanCircuitsAndBitArithmetic §§1.5, 3.1 | 9cb6560 | yes | derivations; the unique solution |
| 1.3 | ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 6.3 | a9f7484 | yes | n_net = E·s^400/H, six directions, exterior bits |
| 1.4 | ArithmeticTensorProductFormulaPartIV §§3.2, 3.3, 4.2, 6.1, 6.2, 6.3, 7.1 | a9f7484 | yes | Checks(ℓ, C_loc, C_loc) |
| 1.4 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1 | 9cb6560 | headings read | bitonic merge, sorting network, batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 5.1, 6.1, 6.2, 6.4, 7.2, 7.3, 7.4, 8.1 | a9f7484 | yes | 2.1(i)–(iii), (v), (vii); (pull), (mix), 5.1(i); Feedback, Speed, Trip with the constants used |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | (F_E), (F_d), 2.1(i) |
| 2.1 | ArithmeticTensorProductFormulaPartIV §§1.2, 8.1 | a9f7484 | yes | 1.2(i), (ii); the four classes with k ≥ 1 and k ≥ 2 |
| 2.2 | ArithmeticTensorProductFormulaPartIII §§2.1, 7.2, 14.1 | 23a8442 | yes | 7.2(b); 14.1 |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | (c) change of field; (d) the plane in characteristic 0 |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head 031ad26 | yes | the inputs, stated once for both readings |
| 2.2 | ArithmeticTensorProductFormulaPartIV §§1.2, 8.1, 9.4, 10.4 | a9f7484 | yes | deployment and stamp classes |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4, 7.3, 10.1 | no README on main, at an open head or on the board | not readable | settled earlier; see "For the human reviewers" |
| 2.2 | ArithmeticTensorProductFormulaPartVI §§3.8, 7.4 | open head 29c6cc1 | yes | 3.8(f), 7.4(iv′), the Remark of 7.1 |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head bb06fbe | yes | 11.1(i), k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head e7bb34d | yes | 14.2(c) with 8.2(c), 10.2(b), 6.3(d), 7.5(e) |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2 | 23a8442; 571f6d5; 031ad26 | yes | pull-backs along any map of sites, with the pulled-back pseudometric |
| 3.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3, 15.1, 15.2 | 23a8442 | yes | 1.3(d), (e); 15.1(a); 15.2(c); 15.3(d) for dim E ≤ 2 |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | pair values and homogeneity of V₁ |
| 4.1 | ArithmeticTensorPrices §§8.1, 8.4, 9.1, 9.2 | main | yes | 9.1 (one site), 9.2(c) (moving a leg) |
| 4.1 | ArithmeticTensorPricesPartII §§1.1, 1.2, 1.3 | 571f6d5 | yes | the API of 1.1 on a normed space; 1.2(a); 1.3 on ℝ² at the near end |
| 4.2 | ArithmeticTensorProductFormula §§2.1, 2.3, 3.1, 3.2, 3.3, 5.1, 5.3, 5.4 | f8019b2 | yes | definitions |
| 4.3 | ArithmeticTensorProductFormula §§2.3, 2.4, 4.1, 4.4, 5.4; ArithmeticTensorPrices §8.1 | f8019b2; main | yes | 2.4(d), 4.1(b), 4.4(g), (h), 5.4(c); homogeneity of soft maxima |
| 4.4 | ArithmeticTensorProductFormula §§3.3, 4.2, 5.3, 5.4, 7.1 | f8019b2 | yes | nonarchimedean tariffs are full |
| 5.1 | ArithmeticTensorProductFormula §§4.1, 4.2, 4.3, 4.4, 4.5, 7.1, 7.2 | f8019b2 | stated there at full tariffs; 5.1 is the statement at every tariff | the clauses listed exist under these labels |
| 5.2 | ArithmeticTensorProductFormula §§2.3, 3.2, 4.2; ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 | f8019b2; 23a8442 | yes | 1.2(c) compatibility |
| 5.3 | ArithmeticTensorProductFormula §§3.3, 4.3, 5.1, 5.2, 5.3, 5.4, 7.1, 7.2 | f8019b2 | yes, at every tariff through 5.1 | the strip inequality of 5.4(c) is the one of 5.3 |
| 5.3 | ArithmeticTensorPrices §8.1 and Layer 8 (the added §8.6) | main; the unit | yes | N02 |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | the Gibbs variational identity |
| 5.4 | ArithmeticTensorProductFormula §§4.4, 5.4, 7.1 | f8019b2 | yes | 4.4(h), 5.4(c), 7.1(a), (b) |
| 6.1 | ArithmeticTensorProductFormula §5.4; ArithmeticTensorProductFormulaPartIII §1.3 | f8019b2; 23a8442 | yes | laws; thermal families |
| 6.2 | ArithmeticTensorProductFormula §§1.3, 3.3, 4.3, 4.4, 4.5, 5.3, 5.4, 6.2, 7.1 | f8019b2 | yes | every tariff of the extended family is full |
| 6.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3; ArithmeticTensorPrices §2.2 | 23a8442; main | yes | Σ_(w∣v) n_w = n_v |
| 6.2 | LargeDeviations §6.1; BooleanFunctionAnalysis §1.1 | main | yes | the probability of a type class; Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §§3.3, 5.1, 5.3, 5.4; ArithmeticTensorProductFormulaPartIII §§1.1, 1.3 | f8019b2; 23a8442 | yes | |
| 7.2 | ArithmeticTensorProductFormula §7.3; ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | f8019b2; 23a8442 | yes | 7.3(j) |
| 7.3 | ArithmeticTensorProductFormula §§1.3, 4.1–4.6, 6.2, 7.1–7.5, 8.1, 8.2 | f8019b2 | yes | headings read |
| 8.1 | ArithmeticTensorProductFormulaPartIV §5.2; ArithmeticTensorPricesPartII §8.4 | a9f7484; 571f6d5 | yes | soundness against every exact price |
| 8.2 | ArithmeticTensorProductFormula §§2.2, 2.3, 4.3, 4.4; ArithmeticTensorProductFormulaPartIII §1.3 | f8019b2; 23a8442 | yes | clause 6, the product inequality |
| 8.3 | ArithmeticTensorProductFormulaPartIII §§16.1, 16.2 | 23a8442 | headings read | |
| §8.6 (unit) | ArithmeticTensorPrices 8.1 | main | yes | shift law, homogeneity, monotonicity |

Pinned declarations found, each in the file named: `FiniteDimensional.completeSpace` (Topology/Algebra/Module/FiniteDimension.lean), `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`, `Submodule.starProjection_norm_le` (Analysis/InnerProductSpace/Projection/Basic.lean), `IsCompact.inter_iInter_nonempty` (Topology/Compactness/Compact.lean), `Rat.castHom` (Data/Rat/Cast/CharZero.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `MeasureTheory.Measure.support_mem_ae_of_regular` (MeasureTheory/Measure/Support.lean), `Real.cosh_le_exp_half_sq` (Analysis/SpecialFunctions/Trigonometric/Series.lean), `ConvexOn.monotoneOn_slope_gt` (Analysis/Convex/Deriv.lean), `NormedField.valuation` (Topology/Algebra/Valued/NormedValued.lean), `Filter.limUnder` (Topology/Defs/Filter.lean), `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg` (Analysis/MeanInequalities.lean); Tau Ceti `TauCeti.softMaximum` (Analysis/SpecialFunctions/Log/SoftMaximum.lean), `TauCeti.CoordTensor` (LinearAlgebra/CoordTensor/Basic.lean), `Matrix.kroneckerPi` (LinearAlgebra/Matrix/Kronecker/Pi.lean).

Source locators verified against the texts: ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (p. 72); OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Theorem 3.27 and Definition 3.28 (p. 125), Section 3.2.1.2 (p. 126), Section 3.2.2 (p. 141), Definition 3.53 (p. 175), Section 3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), Section 4.47 (pp. 462–463); ACT Theorem A.1 (p. 6). Library files opened at commit 25d68c0, under lean/OAI/NumberTheory/HeckeWeil: Flats/Induction.lean, Flats/Proof.lean, Flats/Diag/Close.lean, Machine.lean, Plant.lean, Slide.lean, Clauses.lean, Compile.lean, Dispatch.lean; T/Arithmetic.lean, Prices.lean, Proof.lean, System.lean, ReductionAPI.lean, Reduction.lean, VolAPI.lean, Compare.lean, GetsAPI.lean, Strip.lean, Strip/Corner.lean, Strip/Square.lean, Backing/Defs.lean, Backing/Make.lean, Bridge/PF.lean, Cool/Limit.lean, Score/Direct.lean, Score/Dominates.lean, Volume/Partition.lean. The declarations the README names in them exist, and the statements of 1.2(i), 1.3(ii), 2.1, 2.2(b), 3.1, 4.2, 5.2(a), 5.3, 5.4, 6.2 and 7.1 agree with length_bound, compile, step, inductionAPI, the TargetAPI instance, Lower and Upper, Backing, backed, Law.good_of_backing and the StripAPI instance, Thermal.pf and System; the routes of 7.2 and 7.3 are the fields of make and of api in T/Proof.lean.

### Gates

Dependency check:

    depcheck: 92 roadmaps, 393 edges, 0 problem(s)

Section check:

    sections: 0 finding(s) against 339c0221d096 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

read against the open heads of ArithmeticTensorProductFormulaPartIV, BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVIII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula. No Lean build was run in this pass (read-only); the elaborated types supplied with the pass were compared with the README.

## Not verifiable

- ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1, on which 2.2(c) and so the headline on flats rest for the classes (F), (S) and (B). That roadmap has no README on main, at an open head or among the board's packages (its package holds a target and two design reviews). Its filed text has a clause (e) on meshes, a clause (iii) on frames and a barrier section, so the statements exist as filed; their section numbers and hypotheses could not be opened.
- The library files not opened: Flats/Diag/Trial.lean, Program.lean and Net.lean; the terms of the classes behind 2.2(c); T/Cool other than Limit.lean; T/Middle; T/Bridge other than PF.lean; T/Apply; the files under BSD/RADCOM named in 7.3. The statuses T2 of 1.4, 4.3, 6.1 and 7.2 and the account of the consumers in 7.3 are carried as filed.
- The claim of 5.1 that none of the listed files has a hypothesis of a full tariff was confirmed for Score/Direct.lean and Volume/Partition.lean and for the strip's files opened; the other files of T/Score and T/Volume were not opened.
- The routes of 5.3 (steps 1–6) and 6.2 (steps 2–4) below their statements are outlines of the library's steps: the statements, the boundary cases and the arithmetic of the Checks were verified, the steps were not.

Source independence: 11 passages compared with 4 sources (8.1 against ATG Section 9 and Corollary 8.5 and against OAI26RHE Section 3.2.2; 8.2 against OAI26RHE Theorem 3.5; 8.4 against its Definitions 3.22 and 3.28; 1.2, 1.3, 4.2, 5.2 and 6.2 and their docstrings against the docstrings of Plant.lean, Compile.lean, ReductionAPI.lean, Backing/Defs.lean and System.lean), none copied; longest shared run 8 words, in the attributed report of Definition 3.28 (OAI26RHE line 6376); largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (the source with a table of contents nearest to Layers 1–2): independent. The library is a file tree with no order of chapters, and the order of the layers is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

Research link: Layers 1–2 close the induction on the dimension that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorems 3.5 and 3.27 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Unrefereed preprints; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, 28 files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics, number theory. Authors: OpenAI, no match with the pull request's author.

## Source issues

- none

## For the human reviewers

- Sequencing: 2.2(c), the headline on flats, uses ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1. That roadmap is a design under review, in no merge order; README lines 219 and 260 cite it without a section sign, so neither check reads the edge.
- Own statements: 2.3, 2.1(a′), 4.4(iii) and the form of 3.1 for every number field have no declaration in the library (README lines 244, 270); the nearest printed form of 2.3 is ATG Corollary 5.9 (p. 16).
- Part I's account of fullness: `sc_atom` and `ghz_score` (T/Score/Direct.lean) hold at every tariff, while ArithmeticTensorProductFormula (Conventions) says the atom formula's lower bound needs a full tariff. This roadmap claims nothing on it beyond the Check of 5.1.
- Licence: the four sources are in one repository under Apache-2.0 with an unfilled copyright line, and the library files carry no header. `Suggested.lean` restates no declaration of that library by name.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d6ae68a06f7a05b9e4008937dcf60f8aa27fbca5", "job": "RT-ArithmeticTensorProductFormulaPartIX~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
