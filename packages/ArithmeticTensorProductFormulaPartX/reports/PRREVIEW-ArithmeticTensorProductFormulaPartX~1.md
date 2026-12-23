# Review of ArithmeticTensorProductFormulaPartX (pull request #8408 at a9fe7aa)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement I tested holds at the degenerate cases I computed: one site, empty site sets, zero tensors, n = 0 in the cube inequality, the three tips, the four-ray star and the fold of the tripod. The fifteen sampled targets match their locators in the OpenAI library at commit 25d68c0, the supplier citations resolve at the suppliers' heads, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections: the description misstates which named roadmaps are prerequisites, and CATZeroSpaces §5.3 is also added, with a different statement, by another open pull request. There is one format note, and one licence fact is left for the human reviewers.

## C01 — Two sentences of the description do not match the head

The description says "everything else named in the README is a consumer, not a prerequisite." That is not true of three roadmaps:
- PressureLawsAndTaggedPacketsPartII is listed under Exact supplier contracts. Its §§1.1 and 1.13 hold the definitions recalled in 1.1, 1.2, 1.5(a), 2.1(b), 2.4 and 2.5. It comes before this roadmap in the merge order but is not yet a pull request.
- CATZeroSpacesPartII is named for comparison only (3.1, Comparisons).
- ContinuousRankLatticesAndFiltrationsPartII is named for comparison only (Scope and ownership).

The description also says the CATZeroSpaces addition is "new sections at the end of a layer". The addition is §5.3 at the end of Layer 5 and §§6.4–6.5 at the end of Layer 6, with three declarations appended to that roadmap's `Suggested.lean`.

Text that would be right: "PressureLawsAndTaggedPacketsPartII, whose §§1.1 and 1.13 hold the definitions recalled here, precedes this roadmap in the merge order and is not yet a pull request; CATZeroSpacesPartII and ContinuousRankLatticesAndFiltrationsPartII are named for comparison only; every other roadmap named outside the merge order is a consumer." And: "Supplier additions: CATZeroSpaces §5.3 (end of Layer 5) and §§6.4–6.5 (end of Layer 6), with their declarations appended to its Suggested.lean; nothing else in that folder changes."

## C02 — Two open pull requests both add a CATZeroSpaces §5.3

Here CATZeroSpaces §5.3 is rigidity across two half-spaces. The open pull request that adds ArithmeticTensorProductFormulaPartV (#8409) adds a different §5.3, the flat strip for two flats. Whichever merges second renumbers its addition and its citations.

For this pull request, the places to change would be:
- section 3.10 (its statement, route, *Needs:* line and Status);
- the Layer 3 Dependencies paragraph;
- the CATZeroSpaces entry under Exact supplier contracts;
- the docstring of `dist_eq_norm_of_halfSpaces` in CATZeroSpaces' `Suggested.lean`.

## N01 — The Check of 3.10 rests on a later section that its *Needs:* line cannot list

The Check "The cross pair is needed" (line 632) applies 3.10 to the tripod with its tree distance. That distance is the pair distance of a modular price only by 4.1, or by the Check of 3.11, and listing either on the *Needs:* line would create a cycle. One option is to state the Check for the tree distance as an instance of CATZeroSpaces §5.3 (the tripod has the CN inequality at every fraction by CATZeroSpaces §6.4). Another is to keep it and say that the price is the one 4.1 gives.

## Verified sound

Adversarial pass (sampled targets, headline theorems, and targets a remark touches):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 ⪯ (and its Checks) | entry 1 against u = 0; I₂ against ⟨1⟩ | needs \|1 − 2ⁿz\| ≤ 2⁻ⁿ but min(1, 2ⁿ − 1) > 2⁻ⁿ for n ≥ 1; flattening ranks 2 > 1 rule out I₂ ⪯ ⟨1⟩ | holds | none |
| 1.3(ii) in Lean | signature against the README | `[Fintype ι] [Nonempty ι]`, three layouts; matches "S finite and nonempty" | holds | none |
| 1.6(ii) duality (headline) | \|S\| = 1; t = 0; I₂ against ⟨1⟩ on two sites | one site: both sides "t = 0 or u ≠ 0"; t = 0: −∞ ≤ anything; a flat price at distance g > 0 gives g·ln 2 > 0 | holds | none |
| 1.7(b) duality on 0/1 tensors | I₂ against ⟨1⟩; ⟨1⟩ against I₂ | log₂ of the flattening rank: 1 > 0 separates; restriction gives ⟨1⟩ ⪯₂ I₂ and 0 ≤ 1 | holds; follows from 1.6 and 1.7(a) | none |
| 2.1(i) preserving = respecting | S = ∅; I = ∅ | S = ∅: only f = id; I = ∅: transport to one point (1.3(iii)) then 1.4(vi) | holds | none |
| 2.2(ii) CN at a fraction | ℓ∞ square; Euclidean (0,0), (2,0), m = (1,0), z = (1,1) | ℓ∞: 4 ≤ 0 is false, so not a table; Euclidean: 1 = 1/2·2 + 1/2·2 − 1/4·4 = 1 | holds | none |
| 2.3(iv) limits | P_i = i·P on ℝ² | d_i = i‖a − b‖ is unbounded; P_i(wire) = i‖a − b‖·ln 2 → +∞, so the bound is needed | holds | none |
| 2.4 laws | 0·x; Mix at 1/2 | 0·(x₁, a(v)) = (0, a(0)) = (0, 0) = core(0); Step to the midpoint has length ‖p − q‖/2 | holds | none |
| 2.5 modular prices of a scene | Y = ℝ², apartments c·ι, c ∈ {1, 2} | Step((0,0),(0,e), r) with r = 1 and with r = 1/2, so no table | holds | none |
| 2.7 flats give modular prices | E = 0; E = ℝ² | zero dual-test price gives the price of 1.5(i); ATP-II §8.4(d) gives the plane | holds | none |
| 2.8 Euclidean modular prices | dim 0; dim 1 inside ℝ² | zero price, distance 0; pull-back along x ↦ (x, 0): wire 0–3 costs 3·log₂ q | holds | none |
| 3.2 groves and charts | r = s = 1 on one axis; tips on axes 0 and 1 | gap 0 against ‖1 − (−1)‖² = 4, so not an apartment; gap(tip₀(1), tip₁(2)) = 1 + 1 = 2 = (√2)² | holds | none |
| 3.3(iii) steps of the star scene | three tips on one axis; I = ∅ | pairwise D = 2; ⟨v_r, v_s⟩ = −1 forces v₁ = v₂, contradiction; I = ∅: gap 0 ≠ 1, not a scene | holds | none |
| 3.4 Euclidean charts | tripod through (1,1) with (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints map to the origin, 0 against ‖v/2 − w/2‖ = 1 | holds | none |
| 3.5(iv), (v) capacity | width-0 price; s = ∅, u = {x}, v = {y} | 0 + bD·ln 2 < P(cv) ≤ 0 is impossible; empty s would give d(x,y) ≤ −W(∅) = 0, so s ≠ ∅ is needed | holds | none |
| 3.6 cube inequality | n = 0; c = 0 only; I = ∅ | n = 0: gain = a, so D ≤ Σaᵢ; c = 0, n = 1: 1.9 ≤ 2 but 3.61 > 2; I = ∅: gain > 0, hypothesis false | holds | none |
| 3.7(iii) pillars | ι = ∅, \|I\| = 1, height a ≤ A | W({w, z}) ≤ 0 gives d(w, z) = 0, so d(g(0), z) = a ≤ ρA; route step 5 gives D′² − ρ²r² ≤ ρ²A² | holds | none |
| 3.9 clones | tripod cut: left ray 1, right ray 2 | root together with all points; (ray 1, ray 2) not together; matches library `Together` and `Ready` | holds | none |
| 3.10 rigidity | fold ray₁(\|τ\|); CATZeroSpaces §5.3 route | d(f(1), f(−1)) = 0 against 2; cross pair a > 0 > b gives \|a − \|b\|\| ≠ a + \|b\|; the identity ‖a − b‖² checks out | holds; N01, C02 | none |
| 3.11 the step | P a point; P = ℝ | point × T = T, rich (3.11 Check); ready: fold(tip1) = fold(tip2) = (o, 1), d(tip0, root) = 1 | holds | none |
| 4.1 lines and tripods (headline) | m = 0, A = ∅; star with four rays | a point, table 0; 4 rays into at most 3 directions forces backtracking, so no isometric map | holds | none |
| 4.2(a′) star scene (headline) | three tips; core line; I = ∅ | table 2 on the three pairs; \|x₁ − y₁\| on (x₁, 0); I = ∅ reduces to 2.8 on ℝ | holds | none |
| 4.3(b′) tripods datum | e(i) = e(j) | G(x) = G(y) forces x = y, then tip(1) = tip(2), which is false | holds | none |

Supplier citations of the changed sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartII §3.1 | yes (#7877 head) | yes | layouts, local factors |
| 1.1 | ArithmeticTensorPrices §3.1 | yes (main) | yes | heights, closeness |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.13(a) (recalled) | board package | yes | same definitions; finprod form |
| 1.2 | ArithmeticTensorPrices §3.1 | yes | yes | real form of closeness |
| 1.2 | ArithmeticTensorPrices §4.1 | yes | yes | ⪯₂ |
| 1.2 | ArithmeticTensorPrices §4.2 | yes | yes | flattening ranks (Check) |
| 1.3 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | pure kernels |
| 1.3 | ArithmeticTensorPrices §3.1 | yes | yes | heights |
| 1.4 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | labels |
| 1.5 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | five laws |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | label value W(S)·ln 2 |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude prices |
| 1.6 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | (v) crude price with the flag on is a price |
| 1.6 | ArithmeticTensorProductFormulaPartIII §8.1 | yes (#7833 head) | yes | dominated homomorphism |
| 1.6 | ArithmeticTensorProductFormulaPartIII §10.1 | yes | yes | monoid of objects, step 2 |
| 1.6 | ArithmeticTensorPricesPartII §8.4 | yes (#6991 head) | yes | objects |
| 1.6 | ArithmeticTensorPrices §9.3 | yes | yes | (a) rank bound |
| 1.7 | ArithmeticTensorPrices §4.1 | yes | yes | ⪯₂ |
| 1.7 | ArithmeticTensorPrices §4.2 | yes | yes | modular prices |
| 1.7 | ArithmeticTensorPrices §9.3 | yes | yes | (b), two or more points |
| 1.7 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | local-price dictionary |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | transport |
| 2.1 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | prices |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | yes | yes | (a) pull-backs, r·P at v^r |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | yes | yes | (b) Busemann, crossing |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.6 | yes | yes | (c) CN at a fraction |
| 2.3 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | (e) with the bound |
| 2.4 | PressureLawsAndTaggedPackets §1.1 | yes (#7656 head) | yes | scenes, frames |
| 2.4 | PressureLawsAndTaggedPacketsPartII §1.1 (recalled) | board package | yes | laws (i), (ii) |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | yes | yes | crude price |
| 2.6 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | (v), (vi) |
| 2.6 | ArithmeticTensorPricesPartII §8.4 | yes | yes | transaction law, (a) |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | yes (#7654 head) | yes | API "Pull-backs and multiples", any map |
| 2.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats |
| 2.7 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d) the plane (Example) |
| 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (i) along an orthonormal basis |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | yes (#8262 head) | yes | (c), T2 there |
| 3.1 | CATZeroSpaces §6.4 | yes (this PR) | yes | metric; lines through the vertex |
| 3.2 | CATZeroSpaces §6.5 | yes (this PR) | yes | metric for factors that are metric spaces |
| 3.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scene axioms |
| 3.4 | CATZeroSpaces §6.5 | yes (this PR) | yes | charts on products |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary |
| 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | yes | yes | (v) |
| 3.5 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | limit over finite sets |
| 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | yes | yes | extension |
| 3.5 | ArithmeticTensorPrices §9.3 | yes | yes | (b) shared-bit price W |
| 3.5 | SpectralPointsOfPlacedTensors §7.1 | yes (#6836 head) | yes | intersecting submodularity |
| 3.5 | SpectralPointsOfPlacedTensors §7.2 | yes | yes | (a) monotone |
| 3.5 | SpectralPointsOfPlacedTensors §7.3 | yes | yes | δ intersecting submodular |
| 3.6 | ArithmeticTensorProductFormula §1.1 | yes (#7719 head) | yes | √(2π) normalisation |
| 3.7 | ArithmeticTensorProductFormula §1.1 | yes | yes | Gaussian width |
| 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | limit price |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | yes | yes | (d) insertion |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | yes | yes | (c) CN |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.1 | yes | yes | (a) width along an air |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.2 | yes | yes | (b) width on a flat |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity (homotheties) |
| 3.9 | ArithmeticTensorPrices §9.2 | yes | yes | (c) moving a leg |
| 3.10 | CATZeroSpaces §5.3 | yes (this PR) | yes | same hypotheses; id shared (C02) |
| 4.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames |

- Source locators checked: 15 sampled targets against OAI26lib at 25d68c0 (the files under RankCircuits/{Modular/Preserves, MNP, ModGeo/Basic, PriceGeometry/Interface, Scene, Scene/Prices} and under EllipticRank/Star/{Base/Euclidean, Grove, Scene, Spec, Hub, CV, Capacity/{Sample, Cone, Contract, Dual}, Screen/{Margin, Cube, Test, Tangent, Chart}, Twist/{Cut, Transfer, Match, Shift, Route, Wire, Stage, Batch}, Clone/{Money, Pay, Compact}, Growth/{Fire, Rigid, Step}, Main}, plus HeckeWeil/Flats/{Spec, Proof}): every named declaration found and matching. Also checked: OAI26RHE §3.3, Definitions 3.41 and 3.44–3.48, Example 3.42 and Theorem 3.43 (pp. 156–172), Theorem 3.27 (the four clauses of 4.4(a)), and ATG Definition 5.1 and Lemma 5.2 (p. 12).
- Library declarations opened at the pin: Mathlib `Finsupp.dist_def` (Analysis/Normed/Lp/Finsupp.lean, ℓ^p metric on `WithLp p (ι →₀ X)`, p : ℝ≥0 with `Fact (1 ≤ p)`), `WithLp.prod_dist_eq_add` (ProdLp.lean), `PiLp.dist_eq_sum` (PiLp.lean), `isClosed_iff_ultrafilter` (Topology/Ultrafilter.lean), `ProbabilityTheory.stdGaussian` (Probability/Distributions/Gaussian/Multivariate.lean), `AbsoluteValue.trivial` (Algebra/Order/AbsoluteValue/Basic.lean). The restated `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn`, `softMax`, `logCharge` and `IsPrice` are character-for-character those of ArithmeticTensorProductFormulaPartII's `Suggested.lean` at its head.
- Cross-roadmap citations resolved: 61 rows above. Also resolved: AsymptoticSpectra §1.2, ContinuumRandomTrees §§1.1 and 1.3 (main), CATZeroSpacesPartII §3.4, ContinuousRankLatticesAndFiltrationsPartII §6.1(a), ATP-II §§5.1–5.2 ("not claimed" paragraph), and the consumer claims against the board filings of ActivationOfProjectedProducts, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealization and InterpolationAtRetainedPlacesPartV.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 100 roadmaps, 439 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with citations of roadmaps not on main read at heads #7877, #6991, #7833, #7656, #7654, #8262, #6836 and #7719.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 warnings, all "declaration uses `sorry`" (the 8 theorems), and no errors. A scratch file with `#check @name` for the 8 theorems and 7 key definitions gives signatures that match the README statements, with no lost binder. Probing `pow_card_add_one_le_sum_of_apexGain_le` with `simp` makes no progress, and no theorem is closable in one tactic by reading. The headlines 1.6(ii), 4.1 and 4.2(a′) are stated; 2.6 is named in the docstring as not statable (dual-test prices).
- Filed text: 13 sections (§§1–13, board issue 40876) and the "Why it matters" paragraph compared; departures: none. Generalisations keep the filed case beside them: 4.2(a) and 4.3(b) beside (a′) and (b′); ℕ named in 3.3 and 3.12. Additions beyond the filed text: 1.5(i′), 2.2(iii′), 2.7, 3.6 as its own section, 4.1, and the Lean file.
- Downstream use: 4.2(a), 6 clauses: finite set s of sites of ℝ × groves → 3.2 (`StarSceneSite`); width function on subsets of s → Conventions, ArithmeticTensorProductFormulaPartII §3.2; price at W for the trivial absolute value → ArithmeticTensorProductFormulaPartII §3.2(b) (`IsPrice`); respects ⪯ → 1.5(a) (`RespectsComparison`); ⪯ → 1.2 (`ModularLE`); W({x,y}) = r for every Step(x,y,r) → 2.4, 3.3(iii), D of 3.2 (`dist`).
- Downstream use: 1.6(ii), 5 clauses: S finite nonempty → `[Fintype ι] [Nonempty ι]`; tensors on layouts → ArithmeticTensorProductFormulaPartII §3.1 (`IsLayout`); ⪯ → 1.2; every W and price at W → ArithmeticTensorProductFormulaPartII §3.2(b); respecting → 1.5(a). Downstream use: 4.3(b), 4 clauses: star scene → 3.3; ray(i, r) = tipᵢ(r) → 3.2; apartments of ℝ → 3.2 charts; frames → PressureLawsAndTaggedPackets §1.1.

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormula (open, by vocabulary) and ArithmeticTensorPrices (main); the list by results was empty. Shared objects and their owners:
- layouts and prices at a width: ArithmeticTensorProductFormulaPartII §§3.1–3.2, cited and restated only in Lean;
- flats over ℚ: ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorProductFormulaPartIX §2.2, cited;
- ⪯₂: ArithmeticTensorPrices §4.1, cited;
- ArithmeticTensorProductFormulaPartV shares only the id CATZeroSpaces §5.3 (C02);
- ContinuousRankLatticesAndFiltrationsPartII §6.1(a) states the finite case of the CATZeroSpaces §6.5 addition, which this roadmap uses only for the metric and the charts. The README says so in Scope and ownership.

No `Suggested.lean` elsewhere declares the namespace `TauCetiRoadmap.ArithmeticTensorProductFormulaPartX`.

Source independence: 9 passages compared with 3 sources (OAI26lib, OAI26RHE, ATG), none shared. The passages were 1.2 against ATG Definition 5.1; the Check of 3.3 against OAI26RHE Example 3.42; 4.4(a) against OAI26RHE Definition 3.41 and Theorem 3.43; and the definitions or docstrings of 2.3(iv), 2.5, 3.4, 3.6, 3.9 and 4.2 against the library's docstrings. Largest share: OAI26lib, 32 of 43 locators. Contents compared with OAI26lib's folder structure (RankCircuits/Modular, ModGeo, Scene; EllipticRank/Star): independent. The layer order is the one the Needs lines force (Layer 2 needs 1.3–1.5, Layer 3 needs 2.2 and 2.8, Layer 4 needs 3.12).

Research link: 4.2 is the scene hypothesis of the product formula in OpenAI's 2026 formal assemblies for zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups. OAI26RHE Theorem 3.43 (§3.3) states the manuscript's form on products of stars. This rests on the README's Summary and on OAI26RHE, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): modular comparison, modular prices and the star-scene theorem (1.6, 4.1, 4.2) are carried by openai/math lean/OAI/NumberTheory (RankCircuits/Modular, EllipticRank/Star), meeting published mathematics, personal mathematics and fit; field: mathematics (number theory, metric geometry); author CBirkbeck matches no source author (OpenAI).

## Not verifiable

- I read the library's proofs behind the T2 routes (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7–3.9, 3.11) at their statements and main steps, not line by line. The README rests no statement on the library being free of `sorry`.
- I opened the Twist files cited in 3.9 (Transfer, Match, Shift, Route, Wire, Stage, Batch), which the README names without declarations, but did not read them.

## Source issues

- none

## For the human reviewers

- Licence: `HasEuclideanCharts` and `IsRichSpace` in `Suggested.lean` follow, nearly clause for clause, `Flats` and `Rich` in openai/math, file lean/OAI/NumberTheory/EllipticRank/Star/Growth/Fire.lean (Apache-2.0); the names differ.
