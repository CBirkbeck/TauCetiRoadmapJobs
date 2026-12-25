<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44417#issuecomment-8058345752 -->
Review (claude) of ccc271d

Verdict: accepted

**Source independence:** 65 passages compared with 2 sources (the 61 docstrings of Shape, Sep, Excess, Play, Draft, Basket, Wallet, Marginal, Bounds and Blank in OAI26lib against the whole README; Section 9.2, Definition 9.8, H1–H3 and the hypotheses on successive tests of OAI26TSF against 1.1, 1.5 and 3.13), none shared beyond formulas and forced terms (longest common run 4 words, in the opening of Layer 4 against a one-line docstring of Play); Tao10 was not reopened, 5.20 being outside the sample; largest share OAI26lib, 416 declaration names in 56 files against some 30 locators of OAI26TSF and 4 of Tao10; contents compared with OAI26lib's folders: independent (the files directly under Inv are spread over Layers 1, 3 and 4, and the order of the layers is forced by the *Needs:* lines of 2.8, 3.11, 4.14 and 5.18).

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the second round (two owners for every object of the roadmap) is repaired in the way that review asked, and its three small corrections are applied. Every sampled section again agrees with the formal library at its locator, including the files the second round did not open (those behind 1.1, 2.8, 3.11, 4.16, 4.17 and 5.18), and both dependency checks are clean. There are two small corrections and no format note, none blocking.

## C01 — The first section of Part II's Layer 0 is not 1.1 "again": it lacks the two counting clauses and letters the others differently

Scope and ownership says that SimultaneousFeasibilityOfPricesPartII "states the sections 1.1–1.7, 1.21, … again in its Layer 0, under the same minor ids", and the Conventions say that a citation "§n(x)" means clause (x) here, "the clause letters [being] those the other parts cite". Section by section that is right, but a reader who passes from one text to the other by clause letter is misled at the first section. At the head of that roadmap's open pull request, its 0.1 has four clauses: (a) grids and shapes, (b) slot lists and contexts, (c) clocks, queries and tables, (d) catalogs. Here these are 1.1(a), (c), (d), (e). The counting statement 1.1(b) for an injective homomorphism appears there only in its consequence for isomorphisms (a bullet of its (a)), and 1.1(f) not at all. SimultaneousFeasibilityOfPricesPartIII, by contrast, cites "§§1.1(d) and 1.4(a)" for a block at a clock mode, which is clause (d) here; so the letters here are the ones the consumers use, and it is Part II's 0.1 that departs.

One clause in the Scope sentence would make it exact, for instance: "(of 1.1 it states clauses (a), (c), (d) and (e), lettered (a)–(d) there; 1.1(b) and 1.1(f) are stated here only)".

## C02 — The scope paragraph on stitching describes a text of ActivationOfProjectedProducts that does not exist

The last paragraph of Scope and ownership says that the activation-inequality family "treats stitching, in the section on stitching of its first part, for the contexts of the flow of a kit, … and ActivationOfProjectedProducts cites them as 1.21". ActivationOfProjectedProducts is neither on main nor an open pull request, and its folder on the board holds a triage only, no design. That triage plans, in its item on mixing convexity and the stitch inequality, the price inequality for stitched tests "with the closure laws of stitching"; nothing there cites 1.21 yet. The two present-tense verbs therefore describe an intention. Written as one ("is planned to treat …, and is to cite the definition and its closure laws as 1.21") the paragraph is true, and it tells the author of that design that the closure laws are not to be planned a second time.

## Questions for the author

- none

## Verified sound

**The finding and corrections of the second round, one by one.**

- F01 (two owners, this roadmap and Layer 0 of SimultaneousFeasibilityOfPricesPartII): repaired. Scope and ownership (line 649) now ends "SimultaneousFeasibilityOfPricesPartII states the sections 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20 again in its Layer 0, under the same minor ids, each as a section that belongs here; they are owned here, and the sections of that Layer 0 stand for citations of them." Checked at the head of that pull request: its Layer 0 has the headings 0.1–0.12, 0.14, 0.15 and 0.17–0.21; 19 sections open with "This section belongs in SimultaneousFeasibilityOfPrices, Layer k"; its Conventions say that Layer 0 has no 0.13 and no 0.16. The three sentences the finding named are reworded and now hold of that text: Conventions, Numbering (line 22: "states the same sections, 3.13 and 4.16 excepted, again in its Layer 0 as 0.N … (0.21 for 1.21 …)"); 4.16 (line 485: "recorded here under the number 16 of the family's numbering"); Downstream consumers (line 642: "through the sections its Layer 0 states with the ids of 1.7, 3.12, 4.14 and 4.17 and of the price lemmas of Layer 5 (its 0.7, 0.12, 0.14, 0.17 and 0.18–0.20)", which is the *Needs:* line of its 5.17, "§§0.6, 0.7, 0.12, 0.14, 0.17, 0.18, 0.19, 0.20, …"). The other half of the settlement, that Layer 0 of Part II becomes citations, is not this design's to make: see the section for the human reviewers.
- C01 (the same section of ConvexAnalysisAndDuality added twice): applied. Exact supplier contracts (line 685): "SimultaneousFeasibilityOfPricesPartII adds the same section, with the same two statements and routes from the same two Mathlib theorems: the two additions are one section of ConvexAnalysisAndDuality." Read at that head: `### 1.5 Alternatives for convex sets` after 1.4, with the two statements for a finite nonempty index type. Two adders of one id: the second to merge renumbers its addition and its citations; since the statements coincide, the package cites the section once it is on main and the plan's entry then leaves the plan.
- C02 (missing edges): applied. 1.6 *Needs:* "§§1.1, 1.4 and 1.5" (line 202), 2.10 *Needs:* "§§1.21, 1.3, 1.4, 1.7 and 2.9" (line 322), the two Dependencies paragraphs (lines 248 and 337) and the plan's targets 1.6 and 2.10 agree. No cycle: 1.5 needs only the libraries and 1.7 needs 1.1–1.6.
- C03 (the Shannon pointer): applied. Line 655: "PressureLawsAndTaggedPacketsPartV states the Shannon inequalities with a homomorphism in the section it adds at the end of EntropyAndSourceCoding Layer 1, which it numbers 1.4 there". At the head of that roadmap's pull request its README cites EntropyAndSourceCoding §1.4 three times; main's Layer 1 of EntropyAndSourceCoding ends with 1.3.
- The repaired patterns elsewhere. Sentences about what another text says: I read every sentence of the README that names SimultaneousFeasibilityOfPricesPartII or PartIII against the two open texts (Part III cites this roadmap as §1.1, §1.2(c), §1.21, §1.3–§1.7, §2.9, §3.11, §3.12(d)–(e), with the clause letters used here); the two that are not exact are C01 and C02. Missing edges: the plan's prerequisites of all 36 targets were compared with the *Needs:* lines; they agree.

**Checks run.** Dependency check, in full:

    candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 128 roadmaps, 597 edges, 0 problem(s)

Section check, in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
    sections: 0 finding(s) against 2e0561a9a0db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Elaboration: not available (this lane does not elaborate); a design has no Lean file.

**Principles.** No route-specific shortcut, no algorithm, no copied passage, no upward or cyclic supply, no `set_option` (no Lean file). The layers are named by their mathematics; Layers 3 and 4 do not depend on each other, Layer 5 needs Layers 2 and 3.

**Sources: the seeded sample.** All 416 declaration names of the Locators lines were looked up in the 56 files of OAI26lib they name, at the commit of the manifest: every one is declared in its file, and no file contains `sorry`, `admit` or an axiom. For the fifteen sampled sections I compared statements, not names. Read in full or statement by statement this round, because the second round had not opened them:

- 1.1: Gems/Shape.lean (Grid with finite colours, masses ≥ 0, `1 < m`, finite Rep; Shape with finite slots, `coord` an additive equivalence and `coord_smul`; `Hom`, `Iso` as linear maps and equivalences over C → ℤ; `vol` a `finsum`; `vol_prod`, `vol_pi`, `vol_eq`, `iso`, `Code`, `codeIso`; `card_le` for an injective Hom, colour by colour; `relabel_of_iso`; `vol_eq_of_iso`).
- 2.8: Inv/API/Slots.lean (size and total over nil, single, prod, pi and map; `bag`, `card_bag`, `bag_eq_iff`, `ofBag`, `All.sub`, `size_mono`, `total_bound`), Spine.lean, Dot.lean (`dot` additive, `dot_const` = card • a, `dot_le`, `dot_nn`, `dot_mono` for f ≥ 0), Sums.lean (the four bounds with `Fintype.card ι * r`, and over a slot list), Good.lean (`good_child` an iff, `GoodFork.n`, `GoodLot.vol` ≤ M², `out_good`, `vol_le`, `idle`, `size_slot` ≤ M^5).
- 3.11: Inv/Wallet.lean, whole (Stamp with `0 ≤ err`; `tag k` = (0, some k, false, rate, dust); `Native` = a supplier; `wrate`, `werr`, `toll`; `Mask` with the tag of k on seeds; `Wallet` with shelf, ink, spent, q, wire; `Bill.fee`; `needs`; `Has` over non-native ports; the five fields of `Move`; the four of `Mint`; `back`; `quotes`) and Inv/API/WalletSlots.lean (`needs_prod`, `needs_count`, `Has.sub`, `Has.combine` with its separation hypothesis, `has_native`, `Has.fresh`, `Has.slot`, `Move.survive`, `Port.Native.hero`, `Port.not_native_of_source`, `Mask.port_seed`).
- 4.16: Inv/Game/Sep.lean, whole (`frequencies`: finite nonempty ι, convex s, no point with all coordinates negative; the route through `geometric_hahn_banach_open`, the closure of the orthant, `u ≥ 0`, `g i ≥ 0` by a = (u + 1)/g i, positivity of the sum by the point (−1, …, −1)): the README's route, step for step, in its own words.
- 4.17: Inv/Game/Excess.lean, Play.lean and Draft.lean, whole, and Basket.lean, Quote/Expect.lean by statement (`weighted_bound` with l·r; M^20 for ent, rkey, diff, ask; M^21 for a good lot; M^24 for rebate and payoff; `Cap.bound` M^4; `excess_low` −M^30; `excess_blend`; Job, Sale, Basket, `partition`, `bulk` = total(vol) + count/M; Play with T ≤ count ≤ 2T; `bulk_low`, `bulk_one`, `bulk_high` ≤ T²; `Threat` with bulk/G²; `dual`; `round_dual` with ⌈T·w⌉ and −M^32; `excess_eq`; `threat`).
- 5.18: Inv/Price/Bounds.lean, Blank.lean, Marginal.lean, Rate.lean by statement (`cost_nil`, `cold_same` and `sum_compare`, `sum_lower` without availability; `cold_sub`, `cold_pi`; `blank_bound` for |s_i| ≤ 1; `step_upper` and `step_range` for every real a with |a|; `tap_nn`, `tap_cool` for every real a, `tap_upper` for a ≥ 0; `ent_nn`, `ent_upper`, `ent_full`, `full_range`, `rate_range`, `rate_nn`; `marginal` and `bound` with a ≥ 0 and Clamp(B, a); `toll_le` M^4, `bill_le`, additivity of wr and we).

For 1.2, 1.21, 1.3, 1.6, 2.10, 3.12, 3.13, 4.14 and 5.19 the second round read the files definition by definition and its table carries computed values; I re-read the README's statements and recomputed the rows below. OAI26TSF, by printed page: Section 9.2 with its constants (OAI26TSF line 11803, p. 237), Definition 9.8 with a finite module over a finite commutative ring (11814–11818, p. 237), Theorem 9.9 (11824, p. 238), Definition 9.11 (11835, p. 238), the range [−M^10, M^10] (11854), H1–H3 (11893–11897, p. 239), the hypotheses on successive tests (11918, p. 240), the score bound for several demands on one input (11984, p. 241), Definitions 9.17 and 9.18 with minimax and Farkas (12055, 12078, 12085–12089, pp. 242–243), Definition 9.20 with (9.1) (12227, 12237, p. 246), Definition 9.21 (12263, p. 246), (9.2) and Definition 9.22 (12284, 12301, p. 247), Definition 9.23 and the proof of (9.2) (12333, 12347, p. 248), Definition 8.3 (8296, p. 168): each supports the Locators line or the bullet of 3.13 that cites it. No locator was flagged as unverified by the author.

**Adversarial table** (the passages the repair changed, the sampled targets and the headlines).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Scope sentence on Part II's Layer 0 | the 19 sections there; clauses of its 0.1 | 19 of 19 "belongs in … Layer k"; 0.1 has (a)–(d) = 1.1(a), (c), (d), (e); no 1.1(b) for injections, no 1.1(f) | true by section; clause letters differ at 0.1 | C01 |
| Conventions, "3.13 and 4.16 excepted … 0.21 for 1.21" | headings of that Layer 0 | minor ids {1–12, 14, 15, 17–21}; here {1–21} | true | none |
| 1.6 needs 1.5; 2.10 needs 1.7 | clauses 1.6(c), 2.10(f) | M, l of the scale in the palette; Clamp defined in 1.7(a); 1.5 needs nothing, 1.7 needs 1.1–1.6 | edges right, no cycle | none |
| 1.1(b), Check | two slots of colour c into one | m² > m for m > 1; `card_le` | no injective Hom | none |
| 1.1(f) and its two Checks | A_c trivial, 2 → 1; A_c = A_c′ = ℤ/2, one slot of c against one of c′ | 1² ≤ 1¹ yet 2 > 1; F∘e_c = F ≠ 0 = e_c∘F | both hypotheses needed; \|A_c\|^a ≤ \|A_c\|^b gives a ≤ b for \|A_c\| ≥ 2 | none |
| 1.2 Checks | n = 0; two arguments of depth 1 | sup over ∅ = 0, depth 1, K and I of length 0 by 1.1(b), volume 0; 1 + max(1, 1) = 2 against 1 + 1 + 1 = 3 | true | none |
| 1.21 Check | X = ex(a, id), Y = ex(b, id) on {0, 1} | generators of non-constant maps have depth ≤ a + b; none at a + b + 1 | true | none |
| 1.3 Check, k = 0 | cold t retimed by 0; a context without slots | all reads at depth 0, determined by reveals(0); with no slot Ω is a point | true | none |
| 1.6, fairness witness | Ω = {0, 1, 2}, β = 1 at 0 only, f the indicator of 1 | 2·(1/3) = 2/3 against f(0) + f(1) = 1 | not fair | none |
| 2.8(c), (d) | ι = ∅; M seeds of volume M | 0 ≤ 0; M·M = M² | holds; bound attained when such keys exist | none |
| 2.10(b), (c) | a context with no slot; step(a), step(b) | ex(a, id) ≤ the empty test, Ω a point; each sym_i at depth a + b by 1.21(d) | holds | none |
| 3.11 Checks | shelf(k) = 1, l = l′ = single(key k); n copies of a supplier | needs 2 > 1; Has quantifies over non-native ports only | true | none |
| 3.12 Checks | cold additive on copies; n = 1 | (n − 2)c + 2c − nc = 0 for n ≥ 2; at n = 1 the natural subtraction gives 0 + 2c − c = c, excluded by "n ≥ 2 only" | true | none |
| 4.14(c), (d), Check | M = 2, X = 1; d = 1; the tickets | 2 + 2 ≤ 4; n + 2 ≤ M + 2 ≤ M²; T·(M²)^J = T³; M·M^5 = M^6 ≤ M^J; M + 1 ≤ M² | holds | none |
| 4.16 and the planned (1), (2) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; K = {(1, −1)} | p = (0, 1) gives 0, −p₁ ≤ 0 for all p; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; p = (1, 0) gives 1 > 0 | holds; convexity needed | none |
| 4.17(a) | the route's chain | rebate ≤ l·2M^21 ≤ M^23 ≤ M^24; Σ_l h ≤ M·M² = M³ ≤ M^4; excess ≥ −M^24 − M³ − 1/M − M²/G ≥ −M^30 | holds, as `excess_low` | none |
| 4.17(d)(ii), (iii), Checks | weights (1/3, 2/3), (1/2, 1/2), T = 3; count = M^32 | (1, 2), total 3; (2, 2), total 4 ≤ 5; (m − T·w)·excess ≥ −M^30; (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^32; M^31 < M^32 | headline holds | none |
| 4.17(b), telescoping average | n = 0 | 0·(empty average 0) = 0 = f(0) − f(0) | holds at the junk value | none |
| 5.18(c), Checks | a = 0; a = −1 | both ends 0; upper bound −r + ε | holds | none |
| 5.19 Check | f constant, a = 1 | 0 ≤ 0 + diff − wr(y) + we(y) | the lower bound on diff | none |
| 5.20(d), headline | the coefficients, recomputed | (G² − 2G), (G² − 2G + 10), (G² − 2G − 10), (G² − 12G); at G = 12: 120, 130, 110, 0; at G = 4 the third is −2 | holds for G ≥ 12 | none |
| Summary, counting headline | A_c trivial | excluded by "at least two elements" | agrees with 1.1(f) | none |
| Scope, stitching paragraph | the board's folder of ActivationOfProjectedProducts | a triage only; no text cites 1.21 | present tense not supported | C02 |

**The planned addition** (`convex-set-alternatives`, ConvexAnalysisAndDuality Layer 1). General: a convex subset of ℝ^ι, nothing of this roadmap in it. The supplier is on main; its "Layer 1: convex sets and cones" ends with 1.4, Linear alternatives, and no sentence of it uses the number 1.5 for a section, so 1.5 is the id the unit takes. Not stated already: main has no orthant form (searched by object over main and the open heads; the only hits are the copy of the same section in the open pull request of Part II); Mathlib has the two Hahn–Banach forms `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` (Mathlib/Analysis/LocallyConvex/Separation.lean) and nothing for the orthant; the pinned Tau Ceti has Gordan for a finite family (`TauCeti.exists_forall_dual_pos_iff`, TauCeti/Geometry/Convex/Cone/Alternative.lean) and, in TauCeti/Statistics/Decision/CompleteClass.lean, a private lemma that separates the strictly lower orthant at an admissible point of a convex risk set, which is not statement (1) (it needs a point of the set) and is not public. The README lists the section under its supplier as one the package adds, and 4.16 cites it by its layer and in words. Statement (2): the route's chain g > −u > −v > 0 on K and g < −v on Q was recomputed.

**Library names at the pins.** `Nat.card_fun` (Mathlib/SetTheory/Cardinal/Finite.lean), `Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map` (Mathlib/Logic/Equiv/Basic.lean), `pow_le_pow_right₀` (Mathlib/Algebra/Order/GroupWithZero/Basic.lean), `Finset.sum_le_card_nsmul` (made by `to_additive` from `prod_le_pow_card`, Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `Finset.abs_sum_le_sum_abs` (same file), `Finset.abs_expect_le` (Mathlib/Algebra/Order/BigOperators/Expect.lean), `Finset.expect_product` (Mathlib/Algebra/BigOperators/Expect.lean), `Finset.sum_range_sub` (made by `to_additive` from `prod_range_div`, Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean), `Convex.sum_mem` (Mathlib/Analysis/Convex/Combination.lean), `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Finset.card_biUnion_le`, the two Hahn–Banach theorems and the Tau Ceti declaration above.

**Supplier citations resolved.** PressureLawsAndTaggedPackets §1.6 (at the head of its pull request): ports, reads, tests, pull-back, retiming, shifting, determination, Can and ≤, with T ≤ T, S ≤ S + T, pull-backs and lower depths. PressureLawsAndTaggedPacketsPartIV §1.1, clause (o) (at its present head): transitivity, 0 ≤ T, T ≤ S + T, the sum rule, shifts, exact(d, f) ≤ T if and only if T determines f at depth d. PressureLawsAndTaggedPackets §§1.7 and 1.8, EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 exist where cited (compared only). The README cites ConvexAnalysisAndDuality §1.5 by number in two places outside the *Needs:* lines; only the open pull request of Part II defines that id today, and the README names that roadmap as its second adder in both places.

**Duplication and ownership.** By object over main and the open heads ("stitched from", the open negative orthant, wallet banks): the only other text that states this roadmap's objects is Layer 0 of SimultaneousFeasibilityOfPricesPartII, now recorded in Scope and ownership with this roadmap as the owner.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPacketsPartIV (the list on main is empty; SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartII were not reopened, the second round having found their like-named objects different); shared with SimultaneousFeasibilityOfPricesPartII: the objects of 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20, owner this roadmap, as both texts now say of their home; ConvexAnalysisAndDuality §1.5, owner ConvexAnalysisAndDuality; with SimultaneousFeasibilityOfPricesPartIII nothing is shared (it cites these sections); reads, tests and their order: owner PressureLawsAndTaggedPackets and its Part IV, cited here.

**Completeness.** Every section has its hypotheses, a *Needs:* line, Locators and a status; every layer its Dependencies. No Check was found false or vacuous. No process word, pull-request number or machine path in the README or the manifest.

**Downstream use.**
- Downstream use: the inventory theorem (stated in 3.13; headline of SimultaneousFeasibilityOfPricesPartII), 4 clauses: palette → 1.6(c) with the scale of 1.5; extra → 1.7(a); wallet bank for (P, E) → 3.12(e) on 3.11 and 3.12(a)–(d); the contract of (P, E) → 1.7(h).
- Downstream use: the threat of an unsolved book (4.17(d)(iii)), 6 clauses: book → 4.14(a); not Solved(E) → 4.14(b); play → 4.17(c); debts, earnings, bulk → 4.17(c) on 1.7(e); every Quoted p and capped h → 4.14(b), 1.7(f); the separating weights → 4.16, provided by the planned addition to ConvexAnalysisAndDuality Layer 1.
- Downstream use: discrepancy through an execution (5.20(d)), 5 clauses: wallets and stamp → 3.11; Execution → 3.12(c); delta and risk → 5.20(a); proj at alt → 1.4(c); we, fee, G → 3.11(a), 1.5.

Source independence: 65 passages compared with 2 sources (the 61 docstrings of Shape, Sep, Excess, Play, Draft, Basket, Wallet, Marginal, Bounds and Blank in OAI26lib against the whole README; Section 9.2, Definition 9.8, H1–H3 and the hypotheses on successive tests of OAI26TSF against 1.1, 1.5 and 3.13), none shared beyond formulas and forced terms (longest common run 4 words, in the opening of Layer 4 against a one-line docstring of Play); Tao10 was not reopened, 5.20 being outside the sample; largest share OAI26lib, 416 declaration names in 56 files against some 30 locators of OAI26TSF and 4 of Tao10; contents compared with OAI26lib's folders: independent (the files directly under Inv are spread over Layers 1, 3 and 4, and the order of the layers is forced by the *Needs:* lines of 2.8, 3.11, 4.14 and 5.18).

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

Filed text: 20 sections and the scope paragraphs of board issue 41540 compared; departures: none. §§1–15 and 17–20 are carried with every hypothesis and constant and with the clause letters as filed (§1(b) counting is 1.1(b), §1(c)–(e) are 1.1(c)–(e)), statuses as filed; §16 is carried as the citation of the planned addition to ConvexAnalysisAndDuality Layer 1, statement (1), after §1.4 as filed; the filed *Needs:* of §6 and §10 gain the edges 1.5 and 1.7, which their own clauses use; PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to their present ids, §1.6 and §1.1(o); the stitching of ActivationOfProjectedProducts Part I §3(d), a roadmap with no text, is carried as 1.21 with the filed definition; the filed pointer to PressureLawsAndTaggedPacketsPartV §2 is carried in Scope and ownership.

## Not verifiable

- Nothing was built: "proved in the collection's Lean development" was checked by reading the files as text (a declaration with a proof term in each named file, no `sorry`), not by compiling the library.
- The filed texts of the later parts (the clause numbers 17(e), 7(e), 17(d), 20, 6 and 13(c)–(d) named in 3.13 and 5.20) were not opened; for Part II they agree with its open text (5.17, 2.7).
- Tao10 was not reopened this round; the second round read (12), Theorem 1.10 and Lemma 2.1 at their pages.
- No source was added to the manifest: the three recorded entries cover every citation.

## Source issues

- none

## For the human reviewers

- **Ownership across two texts.** Layer 0 of SimultaneousFeasibilityOfPricesPartII (open pull request) still states 19 sections of this roadmap and lists them under "This roadmap owns"; both texts name this roadmap as their home. Which merges first, and when that Layer 0 becomes citations, is a maintainer's decision.
- **A statement without a source.** 1.1(f), counting for a finite abelian alphabet per colour (a clause of the Summary's fourth headline), is in neither OpenAI source; the README proves it by counting (design README, 1.1, Route (f)).
- **Licence.** Both OpenAI sources are machine-written, unrefereed, Apache-2.0 at commit 25d68c0, recorded as author-page copies; the design restates their definitions and names the library's declarations in its Locators (sources manifest, entries OAI26TSF and OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ccc271d3cf38c8332d048c0e74d5d1ebdf0147f7", "job": "REV-DESIGN-SimultaneousFeasibilityOfPrices~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
