<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7987618576 -->
Red team round 1 pass b (claude) of 5c29795

Verdict: needs_changes

**Source independence:** independent — the largest share of locators is to OAI26lib, a directory of Lean files with no table of contents; the layers follow the dependency order of the statements (1 → 2 → 3, 4 → 5, 6 → 7, 8 the comparisons), and the statements of 8.1 and 8.2 are compressed restatements in the roadmap's own words (the longest run shared with OAI26RHE line 5738 ff. is a forced phrase of about eight words).

**Research link:** The headline targets are statements of the OpenAI Math Release (OpenAI, 2026): *Arithmetic tensor geometry*, Theorem 5.8; the manuscript on the Riemann hypothesis for elliptic curves over ℚ, Theorems 3.5 and 3.27; ACT Theorem A.1. They are inputs to that collection's proofs on zeros of elliptic L-functions and the Birch and Swinnerton-Dyer formula; checked against the sources cached.

**Scope:** in scope by a maintainers' decision — decision 1: the headline targets and central notions are carried by the OpenAI mathematics collection (OAI26lib, with ATG, OAI26RHE and ACT), unrefereed preprints and a Lean development; field: mathematics, number theory; the pull request's author is not an author of the sources; the published-mathematics, personal-work and importance tests are met only through that decision.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 5.3 is stated at every tariff, "full or not", but takes the comparison rules of ArithmeticTensorProductFormula §6.2, which their owner states at full tariffs only, and 5.1 does not carry them (nor the boxes its own route uses) to an arbitrary tariff.

   Consequence: at a tariff that is not full — the README's own example in the Checks of 5.1 is ℝ with its absolute value and the flag on — the strip for one price (5.3), clause (d) of 5.4 and the two Lean theorems `satisfiesStrip_totalVolume_of_hasBacking` and `Law.isGood_of_hasBacking` (both typed over an arbitrary `Tariff`) rest on statements no roadmap supplies there. How I know: `packages/ArithmeticTensorProductFormulaPartIX/README.md` line 461 says "full or not" and line 476 says "The routes use the rules of 5.1 and no hypothesis that the tariff is full"; the `*Needs:*` line of 5.3 (line 480) lists ArithmeticTensorProductFormula §6.2, and that section, at the head of #7719 read for this pass, opens "For every field K, full tariff C" (its README line 863), with `*Needs:* §§4.1–4.5` there, §4.1 being where the atom formula lives. Section 5.1 lists the rules it restates at every tariff (§4.1(b) constants and single entries, §4.2(e), two clauses of §4.3(f), §4.4(g), §4.5(i),(j), §7.1(a)–(c)); §6.2 is not among them. The route of 5.1 itself derives boundedness "from single entries through boxes (§4.2(d))", and §4.2(d) is not in the list either, while the owner's Layer 4 opens "C a full tariff" (its line 491). The owner's Conventions do say that fullness is used in one place only, the lower bound of the atom formula, so I expect the missing statements to be true; the defect is that they are written as if supplied. Layers 6 and 7 are not affected: the extended family is ℂ at infinite places (ArithmeticTensorProductFormulaPartIII §1.1), so every tariff there is full; and (e)(i) of 5.4 is at nonarchimedean tariffs, which are full.

   Smallest repair: add to the list of 5.1 the further rules of ArithmeticTensorProductFormula that 5.1 and 5.3 take at a tariff that need not be full — boxes (§4.2(d)) and the clauses of §6.2 that the route of 5.3 uses — each with the one-line reason its route avoids the lower bound of the atom formula (as the section already does for single entries), and let the `*Needs:*` line and status of 5.1 say so. Alternatively restrict 5.3, 5.4(d) and the two Lean theorems to full tariffs, which costs nothing downstream (5.4(e)(i), 7.2 and 7.3 only use them there); then the phrase "full or not" and the sentence at line 476 go.

One blocking finding (R01, P2), one small correction, two format notes. Everything else that could be opened was read and recomputed and is listed under "Verified sound"; what could not be opened is under "Not verifiable".

## C01 — The Downstream-consumers sentence on GaussianModelsFromPlanarPrices states a consequence that no target of this roadmap carries.

`packages/ArithmeticTensorProductFormulaPartIX/README.md` line 724 ends "E-flats exist on every real inner product space over every field of characteristic 0". No section proves this, and the consumer's text is not among the readable inputs (see "Not verifiable"). Reword it as what this roadmap supplies ("2.3 supplies the flats that its section on flats asks for, through the passage … ArithmeticTensorProductFormulaPartIII Conventions describe"), without asserting the consumer's conclusion.

## N01 — ArithmeticTensorPrices §8.6 is the id of two additions.

The addition `packages/ArithmeticTensorProductFormulaPartIX/additions/holder-inequality-for-soft-maxima.md` takes §8.6 in Layer 8 of ArithmeticTensorPrices; ArithmeticTensorProductFormula (#7719) also adds a §8.6 there ("Archimedean local prices", with a §8.7 on soft maxima at large width). The contents differ, so nothing is duplicated; the second to merge renumbers its addition and its citations. The README already cites the layer and not the number on the `*Needs:*` line of 5.3, so only the route sentence of 5.3 step 1 and the supplier-contract entry carry the number.

## N02 — Two route phrases cite a supplier section for slightly more than its statement.

In 6.2 step 4, "the types being few (LargeDeviations §6.1)": that section states the probability bound for a type class; the polynomial count of types is used there and is one line (at most (n + 1)^|alphabet|), so say "by the count of types, at most (n + 1)^|I|" in the route. In the Checks of 4.1 the bound "at most 1" for a·log₂(1 + 3^(−1/a)) is the pair value with one site at the origin; say so. Neither affects a statement.

## Questions for the author

- In 5.3, which clauses of ArithmeticTensorProductFormula §6.2 does the route use (I count at least the preorder rules and (5), the passage to hub prices)? The answer fixes the size of the repair of R01.
- Is the sentence of line 724 meant as a statement of GaussianModelsFromPlanarPrices or of this roadmap?

## Verified sound

Counts: 92 Lean declarations read (89 named, 3 instances; 10 theorems, each `sorry`, no sorried data, no `lemma`, no `set_option`); 26 README targets read with their routes, Needs lines, statuses and Checks; 23 printed locators verified and the 11 declarations named in the one cached file of OAI26lib; 24 Checks recomputed; 58 sibling citations checked at the heads listed below; 22 pinned Mathlib and Tau Ceti declarations found.

Filed text: 8 sections compared; departures: none

(The statements, statuses and citations of the filed text, §§1–8, board issue 40875, are carried. Beyond it, and consistent with it: 2.1(a′), 2.3, 4.4(iii), 5.1, 6.1 as a section of its own, and the Hölder addition at w, w′ ≥ 0. The filed text's remark on a "T3" status in PlanarPricesInPositiveCharacteristic §2.4 is out of date against that roadmap's current head; the package follows the current head.)

No change outside the package folder: the diff against main touches `packages/ArithmeticTensorProductFormulaPartIX/` only. No Suggested.lean padding found: every definition is used by a headline statement, and the docstring names the diagonal step, the induction and flats as not statable against the present suppliers.

### Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Hölder for soft maxima (addition, ArithmeticTensorPrices Layer 8) | the five Checks; w or w′ = 0; one index; empty family; all values −∞ | 2 = 2; 3 ≤ 3.169925; 2 ≤ 2.584963; strictness example 2 vs 1; −∞ vs 0 with the convention stated; equality iff proportional exponentials, zero vectors included | holds | none |
| 4.1 convexity and limits of a ↦ P(a·x) | pair value a·log₂(1 + 3^(−1/a)) at a = 0.1, 1, 10; a → 0, a → ∞ | 0.0177, 0.4150, 0.9921; limits 0 and 1 | holds; near limit well defined by the sum bound | N02 |
| 4.4 lower and upper reductions, (i)–(iii) | junk values in the Lean statements: T = 0, empty rows, S = ∅, k = 0 | both sides −∞ or 0 as the conventions fix | true as typed | none |
| 5.1 single entries at any tariff | T = 3·e₁; T = (3, 4) | ‖T‖ = 3 in both norms; 5 against 4 | Check correct | R01 (list incomplete) |
| 5.2(b)(i) backing at a nonarchimedean tariff; Checks | scalar c; identity matrix | charge|e(c)| on both sides; P ≤ P + Q + 0 with Q ≥ 0 | holds | none |
| 5.3 strip, Gram Check | G = [[1,0],[1,1]], H = diag(2, 3); O, B or D empty | left ln 6 + ln 2 = ln 12, right volume 2·3·2 = 12; empty cases are the product rule | holds with equality in the model | R01 (tariff) |
| 5.4 unit | r = 1, s = {(1, 0)}, nonarchimedean | w = 1, 3·c_C = 0, unit 1 | correct | none |
| 6.2 Walsh gate bound and coupons | soft_(d/2)(0, −t ln 2) against (d − t + t²/d)(ln 2)/2 at d = 1, t = 1/2 and in general via cosh z ≤ e^(z²/2) | 0.111572 ≤ 0.346574; coupon sum t/2 − t + t²/d = −t/2 + t²/d | holds | N02 |
| 7.1 (finite places) at one element | |c|_v ≤ 1 and |c|_v > 1 | t·ln|c|_v ≤ 0 holds, fails for |c|_v > 1 | the hypothesis is needed and present | none |
| 1.1 loading, row count | grid E/(H·J⁴) rows by H lanes | exact divisions as ArithmeticTensorProductFormulaPartIV §1.1 gives | consistent | none |
| 1.2(i) rails | |Strips|·H against E − E/r^1000; chips against E/r^900 | equality; J⁴ ≫ h·r^900 at large scales | holds | none |
| 1.5 diagonal step, precisions and payment | 10·r·E, r·E, E/r^1000, mix 8·k·clog, 2^(E·s^500); 8k ≤ r^10, 2k < r^400 | payment below 2k·E − E/r^500 with the margins of the scale | matches OAI26lib Close.lean (`diagonal`, a closed theorem) | none |
| 2.3 flats on any E over characteristic 0 | infinite-dimensional and incomplete E; K′ = ℚ; K′ uncountable | pull-back along finite-dimensional subspaces (complete, orthogonal projection of norm ≤ 1), compactness over finite subfamilies, change of field from ℚ | route closes with the cited clauses | none |
| 3.1 arithmetic statements | dim E = 1, 2, ≥ 3; K = ℚ(√2), ℚ(i) | dim ≤ 2 by ArithmeticTensorProductFormulaPartIII §15.3(d); (AP), (BAP) only for totally complex K | hypotheses necessary and present | none |

### Lean declarations and README targets

| item | compared with | result |
| --- | --- | --- |
| `Tariff` … `scoredPriceReal` (37 declarations: tariffs, layouts, data, prices, exact prices, scores, boxes) | Suggested.lean of ArithmeticTensorProductFormula (#7719) | identical up to binder names |
| `CoeffField` … `IsThermalFamily`, `placeAbv`, `weight`, `tensorNorm` (29 in common) | Suggested.lean of ArithmeticTensorProductFormulaPartIII (#7833) | identical up to binder names; `IsPrice` factored differently there, same content |
| `soft`, `width`, flexible and local prices (6 in common) | Suggested.lean of ArithmeticTensorPrices (main) | identical up to binder names |
| `Generator`, `TiledBy`, `unit`, `stripRows`, `SatisfiesStrip`, `Law`, `Law.IsGood` | ArithmeticTensorProductFormula §§5.1, 5.3, 5.4(c), by hand | match (rows I ⊔ O and B ⊔ D; error 1000·unit·ln(k + 2)·|I ⊔ O|·|B ⊔ D|) |
| `exists_isExactPrice_forall_isThermalFamily` | 3.1, first statement | matches; dim E ≥ 1, every family of coefficient fields dense at infinity |
| `IsLocalPrice.convexOn_dilate`, `.exists_nearLimit`, `.exists_farLimit` | 4.1 | match; limits stated as existence with the value |
| `exists_isLowerReduction`, `exists_isUpperReduction`, `exists_isReductionAlong` | 4.4(i)–(iii) with the definitions of 4.2 | match |
| `satisfiesStrip_totalVolume_of_hasBacking`, `Law.isGood_of_hasBacking` | 5.3, 5.4(d) | match the README; both at an arbitrary tariff — R01 |
| `Law.isGood_of_arch_eq_false` | 5.4(e)(i) | matches; nonarchimedean, hence full |
| README 1.1–1.5 (five targets, T2) | OAI26lib Close.lean; ArithmeticTensorProductFormulaPartIV §§1.1, 3.3, 4.2, 5.1, 5.2, 6.3, 7.2, 7.4 | definitions used as their owners state them; 1.5 numbers as in the source |
| README 2.1(a′), (a), 2.2(b), (c), 2.3 | suppliers in the citation table | T1 routes close given the classes cited; Part V inputs not readable |
| README 3.1 | ArithmeticTensorProductFormulaPartIII §§1.3, 15.1–15.3 | as stated |
| README 4.1, 4.3, 4.4 | ArithmeticTensorPrices §§8.1, 8.4, 9.1, 9.2; ArithmeticTensorPricesPartII §§1.1–1.3 | as stated |
| README 5.1–5.4 | ArithmeticTensorProductFormula §§4.1–4.5, 5.4, 6.2, 7.1 | R01; otherwise as stated |
| README 6.1, 6.2, 7.2, 7.3 | ArithmeticTensorProductFormulaPartIII §§1.1–1.3; Mathlib | as stated; all tariffs full |
| README 8.1–8.4 (comparisons, T1) | ATG, OAI26RHE, ACT at the locators below | as stated; own words |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 3.3, 6.1, 6.2 | #8033 a9f7484 | yes | scales, encodings, cost rules (1)–(3) of §3.3, pages and workers, commands and plans |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | #7729 9cb6560 | yes | solutions biject with inputs, and sums over solutions are sums over inputs; one equation of two arguments per step |
| 1.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 6.1, 6.3, 7.1, 7.2 | #8033 a9f7484 | yes | fast functions, rail view, return rail |
| 1.3 | BooleanCircuitsAndBitArithmetic §§1.5, 3.1 | #7729 9cb6560 | yes | derivations; the gate equations have exactly one solution |
| 1.3 | ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 6.3 | #8033 a9f7484 | yes | prepared networks, six directions |
| 1.4 | ArithmeticTensorProductFormulaPartIV §§3.2, 3.3, 4.2, 6.3, 7.1 | #8033 a9f7484 | yes | sorting, forward fill and batched lookup are §4.2 |
| 1.4 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1 | #7729 9cb6560 | by heading only | bitonic merge, bitonic sorting network, batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 5.1, 6.4, 7.2, 7.3, 7.4, 8.1 | #8033 a9f7484 | yes | Feedback(c) is §6.4(e), Speed(c) §7.3(c), Trip(c) §7.4(d) |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | #7833 23a8442 | yes | flats, §2.1(i) |
| 2.1 | ArithmeticTensorProductFormulaPartIV §§1.2, 8.1 | #8033 a9f7484 | yes | §1.2(i),(ii) largeness; the four classes |
| 2.2 | ArithmeticTensorProductFormulaPartIII §§2.1, 7.2, 14.1 | #7833 23a8442 | yes for §§2.1(i), 7.2(b); §14.1 read at its statement | anchors from flats, thermal families from an anchor |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | #6991 571f6d5 | yes | §8.4(a)–(d): compactness, change of field, plane in characteristic 0 |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | #7654 031ad26 | yes | the inputs (a_m), (c_m), (d_m), (e_m), stated once for both readings |
| 2.2 | ArithmeticTensorProductFormulaPartIV §§1.2, 8.1, 9.4, 10.4 | #8033 a9f7484 | yes | the stamp class is stated in §10.3 and proved to hold in §10.4 |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4, 7.3, 10.1 (unsigned) | not found: no roadmap of that name on main, in the merge order or in an open pull request | not readable | settled in the last repair as not actionable in this package; see "For the human reviewers" |
| 2.2 | ArithmeticTensorProductFormulaPartVI §§3.8, 7.4 | #8020 29c6cc1 | yes | §§3.8(f), 7.4(iv′) |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | #8104 bb06fbe | yes | §11.1(i), k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | #8092 e7bb34d | yes | §14.2(c), k ≥ 2, given the failure of (F_(k+1)) |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | #7833 23a8442 | yes | pull-backs of flats |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | #6991 571f6d5 | yes | compactness and change of field |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | #7654 031ad26 | yes | pull-backs and multiples |
| 3.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3, 15.1, 15.2 | #7833 23a8442 | yes | §§1.3(d),(e), 15.1(a), 15.2(c); §15.3(d) read for the dimension bound |
| 4.1 | ArithmeticTensorProductFormula §1.3 | #7719 f8019b2 | yes | laws of the Gaussian width |
| 4.1 | ArithmeticTensorPrices §§8.1, 8.4, 9.1, 9.2 | main | yes | §9.2(c) |
| 4.1 | ArithmeticTensorPricesPartII §§1.1, 1.2, 1.3 | #6991 571f6d5 | yes | joint convexity, §1.2(a), the near-end limit on ℝ² of §1.3 |
| 4.2 | ArithmeticTensorProductFormula §§2.1, 2.3, 3.3, 5.1, 5.3, 5.4 | #7719 f8019b2 | yes | nonarchimedean tariffs are full |
| 4.3 | ArithmeticTensorProductFormula §§2.3, 2.4, 4.1, 4.4, 5.4 | #7719 f8019b2 | yes | §2.4(d): prices at a nonarchimedean tariff are local prices |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima |
| 4.4 | ArithmeticTensorProductFormula §§3.3, 4.2, 5.3, 5.4, 7.1 | #7719 f8019b2 | yes | nonarchimedean tariffs are full |
| 5.1 | ArithmeticTensorProductFormula §§4.1, 4.2, 4.3, 4.4, 4.5, 7.1 | #7719 f8019b2 | stated there at full tariffs | §§4.1(b), 4.2(e), 4.3(f), 4.4(g), 4.5(i),(j), 7.1(a)–(c) restated here at every tariff; §4.2(d) used and not listed — R01 |
| 5.2 | ArithmeticTensorProductFormula §§2.3, 3.2, 4.2 | #7719 f8019b2 | yes |  |
| 5.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 | #7833 23a8442 | yes |  |
| 5.3 | ArithmeticTensorProductFormula §§3.3, 4.3, 5.1, 5.2, 5.3, 5.4, 6.2, 7.1 | #7719 f8019b2 | no for §6.2: stated at full tariffs, used at every tariff; yes for the others | R01 |
| 5.3 | ArithmeticTensorPrices §8.1 and Layer 8 (the Hölder addition) | main; this package | yes |  |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | Gibbs variational principle on the simplex |
| 5.4 | ArithmeticTensorProductFormula §§4.4, 5.4, 7.1 | #7719 f8019b2 | yes | §§4.4(h), 5.4(c), 7.1(a),(b) |
| 6.1 | ArithmeticTensorProductFormula §5.4 | #7719 f8019b2 | yes | laws |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | #7833 23a8442 | yes | thermal families |
| 6.2 | ArithmeticTensorProductFormula §§1.3, 3.3, 4.3, 4.4, 4.5, 5.3, 5.4, 6.2, 7.1 | #7719 f8019b2 | yes | every tariff of the extended family is full |
| 6.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | #7833 23a8442 | yes |  |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | independence of the field |
| 6.2 | LargeDeviations §6.1 | main | yes | N02 |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | by heading | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §§3.3, 5.1, 5.3, 5.4 | #7719 f8019b2 | yes | full tariffs |
| 7.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3 | #7833 23a8442 | yes |  |
| 7.2 | ArithmeticTensorProductFormula §7.3 | #7719 f8019b2 | yes | §7.3(j) |
| 7.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | #7833 23a8442 | yes |  |
| 7.3 | ArithmeticTensorProductFormula §§1.3, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 6.2, 7.1, 7.2, 7.3, 7.4, 7.5, 8.1, 8.2 | #7719 f8019b2 | yes | full tariffs throughout |
| 8.2 | ArithmeticTensorProductFormula §§2.2, 2.3, 4.3, 4.4 | #7719 f8019b2 | yes | layouts, prices at a tariff |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | #7833 23a8442 | yes |  |
| 8.3 | ArithmeticTensorProductFormulaPartIII §§16.1, 16.2 | #7833 23a8442 | by heading |  |

Mathlib and Tau Ceti names found in the pinned libraries: `FiniteDimensional.completeSpace`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `Rat.castHom`, `riesz_extension`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `Real.cosh_le_exp_half_sq`, `ConvexOn.monotoneOn_slope_gt`, `NormedField.valuation`, `IsLocalRing.ResidueField`, `IsLocalRing.residue`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `NumberField.InfinitePlace.mult`, `Filter.limUnder`, `Tuple.sort`, `Nat.clog`, `TauCeti.softMaximum`. Tau Ceti has no Hölder inequality for `softMaximum`, and no roadmap on main or in an open pull request states one, so the addition duplicates nothing.

Source locators verified: ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), §15.4 (pp. 72–73); OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Theorem 3.27 and Definition 3.28 (p. 125), §3.2.1.2 (p. 126), §3.2.2 (p. 141), Definition 3.53 (p. 175), §3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), §4.47 (pp. 462–463); ACT Theorem A.1 (p. 6); OAI26lib Close.lean (echo_plant, rail_radius, reads, observe, observe_eq, samples, observe_price, observe_bound, observe_two, diagonal, diagonalAPI).

### Gates

`tauceti-roadmap gate --depcheck packages/ArithmeticTensorProductFormulaPartIX/README.md --name ArithmeticTensorProductFormulaPartIX --order merge-order/ORDER.txt --movable --pr 43518`:

    depcheck: 91 roadmaps, 382 edges, 0 problem(s)

`tauceti-roadmap gate --sections packages/ArithmeticTensorProductFormulaPartIX/README.md --name ArithmeticTensorProductFormulaPartIX`:

    sections: 0 finding(s) against 45ea228d0393

The sections gate read the siblings at #8033 a9f7484, #7729 9cb6560, #7833 23a8442, #6991 571f6d5, #8020 29c6cc1, #8104 bb06fbe, #8092 e7bb34d, #7654 031ad26 and #7719 f8019b2. Merge order: ArithmeticTensorProductFormulaPartIX stands after every supplier that is in the order (the last is ArithmeticTensorProductFormulaPartVII); ArithmeticTensorProductFormulaPartV is not in the order.

## Not verifiable

- ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1: there is no README of that roadmap on main or in an open pull request; 2.2 and its status "given" these classes could not be checked against a supplier's text.
- OAI26lib beyond Close.lean: only that file is in the sources cache. Every "read", "by statement" and "searched for the hypothesis" claim in the statuses of 1.1–1.4, 4.3, 4.4, 5.1–5.3, 6.1, 6.2, 7.2 and 7.3 about other files of the collection, including the claim of 5.1 that none of the files named has a hypothesis that the tariff is full, was not checked.
- GaussianModelsFromPlanarPrices: no README was readable; the sentence of C01 could not be checked.
- BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1, BooleanFunctionAnalysis §1.1 and ArithmeticTensorProductFormulaPartIII §§5.2(a), 7.2(b), 16.1, 16.2: checked to exist with the cited clause labels, not read for content.
- `Matrix.kroneckerPi`, `relativeAbsValue` and `localDegree` were not re-located by my search of the pinned libraries; the last repair report locates the first.
- Nothing was compiled: Suggested.lean was read, not elaborated.

## Source issues

- none

Source independence: independent — the largest share of locators is to OAI26lib, a directory of Lean files with no table of contents; the layers follow the dependency order of the statements (1 → 2 → 3, 4 → 5, 6 → 7, 8 the comparisons), and the statements of 8.1 and 8.2 are compressed restatements in the roadmap's own words (the longest run shared with OAI26RHE line 5738 ff. is a forced phrase of about eight words).

Research link: The headline targets are statements of the OpenAI Math Release (OpenAI, 2026): *Arithmetic tensor geometry*, Theorem 5.8; the manuscript on the Riemann hypothesis for elliptic curves over ℚ, Theorems 3.5 and 3.27; ACT Theorem A.1. They are inputs to that collection's proofs on zeros of elliptic L-functions and the Birch and Swinnerton-Dyer formula; checked against the sources cached.

Scope: in scope by a maintainers' decision — decision 1: the headline targets and central notions are carried by the OpenAI mathematics collection (OAI26lib, with ATG, OAI26RHE and ACT), unrefereed preprints and a Lean development; field: mathematics, number theory; the pull request's author is not an author of the sources; the published-mathematics, personal-work and importance tests are met only through that decision.

## For the human reviewers

- Section 2.2 cites `ArithmeticTensorProductFormulaPartV 6.4`, `7.3`, `10.1` unsigned; that roadmap is in no merge order. The last repair marked this not actionable here, correctly; placing Part V is a maintainers' decision.
- Flats in every dimension (2.2), hence 3.1 and Layer 7, are T1 or T2 only given the Part V classes; no reader of this package can check them until Part V has a text.
- Sections 2.1(a′), 2.3, 4.4(iii), 5.1 and the every-number-field form of 3.1 are stated beyond the filed text and have, by the README's own account, no single declaration in the collection; each is derived from carried statements.
- All four sources are unrefereed (author pages, Apache-2.0); only one file of the Lean collection was available to this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c297953349127de96492542e9b119955aec4e0e", "job": "RT-ArithmeticTensorProductFormulaPartIX~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
