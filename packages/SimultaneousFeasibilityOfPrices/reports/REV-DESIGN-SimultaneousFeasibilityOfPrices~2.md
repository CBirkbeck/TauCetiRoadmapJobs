<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44417#issuecomment-8042302488 -->
Review (claude) of f0f96a5

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (the statement of Theorem 9.9, the constants of Section 9.2, Q6, H3–H5 and the padding demand of OAI26TSF against 3.13; the docstrings of Stitch, Laws, Contract, Bank, Atom and DPI in OAI26lib against 1.21, 1.3, 1.7, 3.12, 4.15 and the route of 2.10; (12) of Tao10 against 5.20), none shared beyond formulas and forced terms (longest common run 7 words); largest share OAI26lib, 66 file locators of about 100; contents compared with OAI26lib's folders: independent.

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Every object this roadmap owns is also owned by the Layer 0 of SimultaneousFeasibilityOfPricesPartII, and the design does not say which of the two is the owner

   A reader of the two texts cannot tell where grids, tokens, the contract, wallets, wallet banks, books, threats and the price lemmas are to be formalised, and the order of merging decides it by accident: the roadmap that reaches main first is the earlier owner, and the other must then cite it or shrink.

   How I know. Roadmap pull request 8496 adds `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md`. Its Layer 0 has the sections 0.1–0.12, 0.14, 0.15, 0.17–0.20 and 0.21, with the statements of 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20 of this design (I compared 0.6, 0.7, 0.15 and 0.21 with 1.6, 1.7, 4.15 and 1.21 clause by clause: the same definitions, constants and Checks). Each section there opens "This section belongs in SimultaneousFeasibilityOfPrices, Layer k" (for example line 78, on stitching), and its Scope and ownership begins "This roadmap owns, in Layer 0 (sections whose home is the base part SimultaneousFeasibilityOfPrices …): grids, shapes, slot lists, contexts, clocks, queries, tables and catalogs (0.1); …" (line 923). This design's Scope and ownership (line 649) begins "This roadmap owns: grids and shapes …" with the same list, and names Part II only as the owner of the inventory theorem and the seals. Three sentences here describe a Part II that cites this roadmap, which the text at that head does not: the Conventions (line 22, "The other parts of the family … cite the sections of this roadmap as §1–§20"), 4.16 (line 485, "recorded here under the number that the later parts cite": Part II's Conventions say its Layer 0 has no 0.16, and it cites ConvexAnalysisAndDuality §1.5 directly) and Downstream consumers (line 642, "proves the inventory theorem from 1.7, 3.12, 4.14 and 4.17": every *Needs:* line of Part II cites its own 0.7, 0.12, 0.14, 0.17).

   Smallest change a design can make. Part II's text already names this roadmap as the home of those sections, so the consistent settlement is that this roadmap is the owner. Say so in Scope and ownership, in one sentence: that SimultaneousFeasibilityOfPricesPartII states the sections 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17 and 5.18–5.20 again in its Layer 0, under the same minor ids, as belonging here; that they are owned here; and that Part II's Layer 0 is to be read as citations of them. Reword the three sentences above so that they hold of Part II as it is (in Downstream consumers, for instance: "through the sections its Layer 0 states with the ids of 1.7, 3.12, 4.14 and 4.17"). Tested on the instance: with that sentence the two Scope sections name one owner for 0.7 and 1.7. The other half of the settlement, Part II's Layer 0 becoming citations, is not this design's to make; see the question below.

**Summary.** Both findings of the first round are repaired, and so are its three small corrections and its format note; every sampled statement again agrees with the formal library at its locator, and both dependency checks are clean. Changes are needed for one new point: since the first round, the open pull request of SimultaneousFeasibilityOfPricesPartII states every section of this roadmap as its own Layer 0 and lists those objects as owned there, so each object of this design now has two owners and the design says nothing of it. There are three small corrections and no format note, none blocking.

## C01 — The planned section ConvexAnalysisAndDuality §1.5 is also added, with the same two statements, by the pull request of SimultaneousFeasibilityOfPricesPartII

Roadmap pull request 8496 adds `### 1.5 Alternatives for convex sets` at the end of Layer 1 of ConvexAnalysisAndDuality, with statement (1) (a convex set avoiding the open negative orthant), statement (2) (the strict form for a compact convex set) and both routes from `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`; main does not have the section. The plan's entry `convex-set-alternatives` and the README's contract (line 683) plan the same unit under the same id. Two adders of one id: the second to merge renumbers its addition and its citations. Here the statements coincide, so no second unit is wanted: once that pull request is on main, the package cites ConvexAnalysisAndDuality §1.5 as stated there and the entry leaves the plan with its `gap:` prerequisite. At the design stage the entry is a planned addition and is otherwise in order (reviewed under Verified sound); the README would do well to say, where it lists the section, that SimultaneousFeasibilityOfPricesPartII adds the same section.

## C02 — The palette of 1.6 contains a scale, and neither the Needs line of 1.6 nor the plan lists 1.5

1.6(c) (line 200) defines a palette as "a grid, a catalog C, a clock K, a scale, …" and bounds everything by M and l of that scale; its *Needs:* line (202) reads "§§1.1 and 1.4; Mathlib `Finset.expect`", the Dependencies of Layer 1 (248) "1.6 needs 1.1 and 1.4", and the plan's target 1.6 has the prerequisites 1.1e, 1.4 and `Finset.expect`. No chain from 1.1 or 1.4 reaches 1.5 (1.4 needs 1.1, 1.2, 1.3), so a schedule read from these lines places 1.6 before the scale exists. Part II's copy of the section has the edge ("§§0.1, 0.4 and 0.5"). Add 1.5 in the three places. (The filed text has the same slip in its §6; adding the edge is no departure.) Of the same kind, and harmless because 2.8 and 1.7 supply it transitively: 2.10(f) uses Clamp, defined in 1.7(a), without listing 1.7.

## C03 — The scope sentence on the Shannon inequalities describes PressureLawsAndTaggedPacketsPartV as planning a section that its text now cites by number

Scope and ownership (line 655) says that PressureLawsAndTaggedPacketsPartV "plans the Shannon inequalities with a homomorphism as a section of EntropyAndSourceCoding Layer 1". At the head of that roadmap's pull request its README (line 123) cites "the Shannon form in EntropyAndSourceCoding §1.4", a section main's EntropyAndSourceCoding does not have (its Layer 1 ends with 1.3). The sentence would be exact as "… states them in the section its pull request adds to EntropyAndSourceCoding Layer 1, cited there as §1.4". Nothing in 5.20 depends on it: the comparison there carries its own route from Tao10, Lemma 2.1.

## Questions for the author

- Which of the two texts is meant to reach main first? If SimultaneousFeasibilityOfPricesPartII merges with its Layer 0 before this roadmap, main owns these objects and this roadmap can only cite them; if this roadmap goes first, Part II's Layer 0 becomes citations of 1.1–5.20. I could not tell from either text, and the merge order lists neither roadmap yet.

## Verified sound

**Earlier findings, one by one.**
- F01 (the Check of 4.15): repaired. Line 479 now reads "A book with no joint whose only trade is cash(d, x) has atoms(v) = {nil} at every mode v … The parts of joints count: with one joint of mode v whose single block A is not nil (a tap at depth 1 on the context of one seed of the cabinet, clamped by 1 ≤ M), atoms(v) = {nil, A} and Π over its atoms ~ A." Recomputed against OAI26lib Inv/Atom.lean (`atoms` is the image of the trades under `Trade.atom` united with the parts of the joints; `joint_atom`): first row of the table.
- F02 (statuses of six sections): repaired. The Locators lines of 1.5 (186), 2.8 (268), 2.9 (293), 2.10 (324), 3.11 (357) and 4.15 (474) each end their OAI26lib list with "proved in the collection's Lean development". In the 37 library files I read this round no `sorry`, `admit` or `axiom` occurs.
- C01 (stitching and ActivationOfProjectedProducts): applied, last paragraph of Scope and ownership (line 658). C02 (pointers to the later parts): applied in 3.13 (lines 408, 410) and 5.20 (line 619). C03 (the Summary's counting headline): applied, line 11 now asks for "a finite abelian group with at least two elements", the hypothesis of 1.1(f). N01: applied, Conventions "Names used elsewhere" (line 40); I confirmed tapes, menus, tolls, stamps and Has in PressureLawsAndTaggedPacketsPartII, tapes, stamps and tickets in PartXI, tickets and tolls in the base roadmap.
- The repaired pattern (a Check that forgets a constituent of a definition) in the rest of the design: the Checks of 1.7, 4.14 and 4.17 were recomputed with every clause of their definitions (rows below); none has it.

**Checks run.** Dependency check, in full:

    candidate: SimultaneousFeasibilityOfPrices is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 119 roadmaps, 535 edges, 0 problem(s)

Section check, in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 35142669f7ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Elaboration: not available (this lane does not elaborate); a design has no Lean file.

**Principles.** No route-specific shortcut, no algorithm, no copied passage, no upward or cyclic supply. Two plans of the same objects: R01.

**Sources: the seeded sample.** I read 37 files of OAI26lib at the commit of the manifest and compared each sampled section with them, definition by definition:
- 1.2: Gems/Token.lean (`Fork` with n, arguments, codes K, I and the isomorphism; `child`; `unroll`; `induction`; `fold`; `depth` = sup + 1; `Fits`; `Fork.vol`; `vol_child_le`; `Tok.Fits.vol`; `tokens`; `offer`; `proj`; `inc`).
- 1.21: LEX/Stitch.lean (`Stitch` with its four constructors; `up`, `pull`, `shift`, `tap`, `sum`, `of_mem`, `left` are (a)–(f) with the same hypotheses).
- 1.3: Gems/Laws.lean (`Ctx.Reindex`, `Invariant`, `LocalCore` with scaling for 0 ≤ k on a dry test, `Local`).
- 1.4: Inv/Block.lean, Inv/Bundle.lean, Inv/Bank.lean (`fuse`, `copies`), Inv/Contract.lean (`Fork.input`): every definition and the six prices.
- 1.5: Inv/Scale.lean (the eight inequalities, disc, slack, H, dust, fee), Inv/Spacing.lean (T, F, R, `H_eq`, `grain`, positivity).
- 1.6: Inv/Palette.lean (`Roll.fair`, `Coupon`, `pi`, `pad`, `ask`, the twelve conditions of `Palette`).
- 1.7: Inv/Contract.lean (Clamp, Good, GoodFork, GoodLot, Menu, Extra, fits, Blanket, Prices, Cut, Trade with input, output, payout, payoff, vol, Honest, Cap, Joint, Ticket, Adds, Holds, Contract), constant by constant.
- 2.9: Inv/API/Same.lean, Tap.lean, Wiring.lean (`Same`, `cost`, `tap` with its iff condition, `tap_fst`, `tap_snd`, `tap_noop`, `tap_prod`, `tap_pi`, `rewire`, `relocate`).
- 2.10: Inv/API/Tape.lean, Scene.lean, DPI.lean, Clamp.lean (`step_stitch`, `stitch_zero`, `zero_stitch` on dry ports, `tap_stitch`, `tap_pair`, `unmix`, `merge`, `fare_step`, `fare_tap`, `LocalCore.dpi`, the clamp lemmas).
- 3.12: Inv/Bank.lean (blueprint, loss, fines, the seven fields of Production, the seven of Execution, the twelve of Sound, the five of Bank).
- 3.13: Inv/Theorem.lean (`inventory`: a bank gives the contract, by `of_books`, a seal and `Book.threat`).
- 4.14: Inv/Book.lean, Filing.lean, BookReduction.lean (Cabinet with at most T³ tokens and closed downward, Book, Knows, Visible, Fits, Quoted, Solved, `one` with (M²)^d, `cabinet` for at most T tokens, `of_books`).
- 4.15: Inv/Probe.lean, Inv/Atom.lean (all listed declarations).
- 5.19: Inv/Price/Exchange.lean, Fog.lean, BatchAsk.lean (`exchange`, `contaminate`, `diff_lower`, `fog`, `ask`, `ask_pi`), Discrepancy.lean (`proj_exchange`).
- 5.20: Inv/Price/Discrepancy.lean, Risk.lean (`delta`, `delta_nn`, `delta_ge`, `delta_comm` without availability, `rebate_nn`, `rebate_exchange` with l², `risk`, `Execution.delta` with G², `proj_empty`, `risk_stub` with availability of a only, `delta_pi`, `risk_pi`).

Each agrees with the README. OAI26TSF, by printed page: Section 9.2 with its constants (OAI26TSF lines 11795–11803, p. 237), Definition 9.8 (line 11814, p. 237), Theorem 9.9 (11824, p. 238), Definition 9.11 (11835, p. 238), the range of the variables (11854), Q1–Q7 and H1–H5 (11863–11915, pp. 238–239), hypotheses on successive tests (11918, p. 240), Definitions 9.17 (12055, p. 242), 9.18 (12078, p. 243), 9.20 and 9.21 (12227, 12263, p. 246), 9.22 (12301, p. 247), 9.23 (12333, p. 248): each supports the bullet of 3.13 or the Locators line that cites it. Tao10: (12), p. 4 (line 179); Theorem 1.10 with (16), p. 5 (lines 218–221); Lemma 2.1, p. 8 (line 361). No locator was flagged as unverified by the author.

**Adversarial table** (the passages the repairs changed, the sampled targets, the headlines, the two sections the first round's table lacked, and the targets the remarks touch).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.15 Check, repaired | trades {cash}, no joint; then one joint (v, [A]), A a tap at depth 1 on key(seed k), seed k in the cabinet | atoms(v) = {nil}; then {nil, A}, A ≠ nil (one slot against none), joint legal: 1 ≤ M blocks, 1 ≤ M^5 slots, clamp 1 ≤ M, vol(shape k) ≤ M; Π ~ nil ⊔ A ~ A; at v′ ≠ v the part is nil | true | none |
| Summary, counting | A_c trivial, 2 slots → 1 | unique map injective, 2 > 1; excluded by "at least two elements" | agrees with 1.1(f) | none |
| 1.2 depth, Fits | no argument; two arguments of depth 1 | sup over ∅ = 0, depth 1, bundle volume 0; 1 + max(1, 1) = 2 | as the library | none |
| 1.21 Check | X = ex(a, id), Y = ex(b, id) on {0, 1}, dry | generator depth d + e with d ≤ a, e ≤ b for a non-constant map; at depth a + b + 1 only constant maps | ex(a + b + 1, id) not stitched | none |
| 1.3 Check, k = 0 | cold t retimed by 0 | all reads at depth 0, determined by reveals(0); 0·p = 0 | scaling at 0 adds nothing | none |
| 1.5 witness | J = l = 2^30 | 32·30 = 960, 32·960 = 30720, 64·30720 = 1966080 ≤ 2^30; J = 10^6: 65536·19.93 ≈ 1.306·10^6 > 10^6 | scale exists; none at J = 10^6 | none |
| 1.6(c) | needs of the definition | scale (1.5) used; absent from the Needs line | missing edge | C02 |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table: \|0 − rate(a)\| ≤ 1/M; payoff −2L·diff, slack(0) = 1/M | true | none |
| 2.8(c), (d) | ι = ∅; good lot of M seeds of volume M (mass 1, M slots) | 0 ≤ 0; Σ vol = M·M | holds; bound attained when such a key exists | none |
| 2.9 Check | one slot, ex(1, sym) against ex(2, sym) | the only reindexing has b = id; ex(1, sym) determines sym at depths ≤ 1 only | not Same | none |
| 2.10 unmixing Check | f = pr₁, h = id, a > 0 | a generator separating u₂ needs d ≤ 0 and e ≤ −a, depth ≤ −a < 0 | does not stitch | none |
| 3.12 Checks | cold of k copies of A equal to k·c; kernel | (n − 2)·c + 2·c − n·c = 0; s.rate + proj = wr(x) | true | none |
| 4.14(c), (d) | M·X + 2 ≤ M²·X at M = 2, X = 1; tickets | 4 ≤ 4; T·(M²)^J = T³; M·M^5 = M^6 ≤ T; M + 1 ≤ M² | holds | none |
| 4.16, planned §1.5 (1), (2) | s = {(−1, 0)}; {(−2, 1), (1, −2)}; route (2) | p = (0, 1) gives 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; g > −u > −v > 0 on K, g < −v on Q | holds; convexity needed | none |
| 4.17(a) | Blanket, Cap, good lots | rebate ≤ l·2M^21 ≤ M^23; reset ≤ L(2M^20 + 2M^21); cash ≤ L·M^21 + 2L·M^20 + M^5; debt ≤ M³; excess ≥ −M^24 − M³ − 1/M − M²/G | ≥ −M^30 | none |
| 4.17(d)(ii), (iii), headline | weights (1/3, 2/3), (1/2, 1/2), T = 3 | (1, 2) total 3; (2, 2) total 4 ≤ 5; loss ≤ M²·M^30; margin (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^32 | threat with bulk/G² | none |
| 5.18(c)–(e) | a = 0, a = −1; B = nil | 0 ≤ fare ≤ 0; upper bound −r + ε, lower −r − ε from step(a), step(−a) stitching to step(0); \|cost(A ⊔ nil) − cost(A)\| ≤ 0 | holds | none |
| 5.19 Check | y = one(s, α) | r − ε ≤ diff ≤ r + G(ε + fee) with three copies | consistent with diag | none |
| 5.20(b) | route | delta − (diff − wr y + we y) ≥ 9(we x + we y); rebate difference ≤ Σ wt·B·delta ≤ l²·delta | holds | none |
| 5.20(d), headline | coefficients of we a, we b, we k and we i, fee | G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G; at G = 11: 99, 109, 89, −11; at G = 12: 120, 130, 110, 0; at G = 4 the third is −2 | holds for G ≥ 12 | none |
| 5.20 Shannon comparison | φ = id, φ = 0; X = Y a fair bit | H(X − Y) ≥ H(X), ≥ H(Y); 0 < log 2 | holds; independence needed | none |
| Ownership of 1.1–5.20 | Part II at its head, Layer 0 | same statements under 0.N; both Scope sections say "owns" | two owners | R01 |

**The planned addition** (`convex-set-alternatives`, ConvexAnalysisAndDuality Layer 1). General (a convex subset of ℝ^ι, nothing of this roadmap in it); the supplier is on main and its Layer 1, "convex sets and cones", ends with §1.4 Linear alternatives, so §1.5 is the next id; Mathlib has the two Hahn–Banach forms and no orthant form (`geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed`, Mathlib/Analysis/LocallyConvex/Separation.lean), Tau Ceti has Gordan for a finite family (`TauCeti.exists_forall_dual_pos_iff`, TauCeti/Geometry/Convex/Cone/Alternative.lean); main states it nowhere. The README lists it under its supplier as a section the package adds. The open pull request that adds the same section: C01.

**Library names at the pins** (Mathlib 9a422c5): `Nat.card_fun` (Mathlib/SetTheory/Cardinal/Finite.lean), `Equiv.ofFiberEquiv` and `Equiv.ofFiberEquiv_map` (Mathlib/Logic/Equiv/Basic.lean), `pow_le_pow_right₀` (Mathlib/Algebra/Order/GroupWithZero/Basic.lean), `Finset.abs_sum_le_sum_abs` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `Finset.abs_expect_le` (Mathlib/Algebra/Order/BigOperators/Expect.lean), `Finset.expect_product` (Mathlib/Algebra/BigOperators/Expect.lean), `Finset.card_biUnion_le` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean), `Convex.sum_mem` (Mathlib/Analysis/Convex/Combination.lean), `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean, for a nonnegative argument, as T·w_t is).

**Supplier citations resolved.** PressureLawsAndTaggedPackets §1.6 (at the head of its pull request) defines ports, reads, tests, pull-back, retiming, shifting, determination, Can and ≤, with T ≤ T, S ≤ S + T, pull-backs and lower depths: what 1.1, 1.21, 2.9 and 2.10 use. PressureLawsAndTaggedPacketsPartIV §1.1, clause (o), states transitivity, 0 ≤ T, T ≤ S + T, the sum rule, shifts and ex(d, f) ≤ T if and only if T determines f at depth d. EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 exist on main (compared only). ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are in the merge order, TateShafarevichFiniteness is on main, and the later parts, SimultaneousArithmeticRealization with its parts and SimultaneousNearMinimizers are packages on the board.

**Duplication and ownership.** By object over main and the open heads ("stitched from", wallet bank, inventory contract): the only other text that states them is SimultaneousFeasibilityOfPricesPartII (R01).

Overlap check: read SimultaneousFeasibilityOfPricesPartII, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartXI (the list on main is empty; ActivationOfProjectedProductsPartV was searched for stitching, wallet banks and the contract only, with no hit); shared with SimultaneousFeasibilityOfPricesPartII: every object of 1.1–1.7, 1.21, 2.8–2.10, 3.11–3.12, 4.14–4.15, 4.17 and 5.18–5.20, owner to be this roadmap (R01), and ConvexAnalysisAndDuality §1.5, owner ConvexAnalysisAndDuality (C01); reads, tests and their order: owner PressureLawsAndTaggedPackets and its Part IV, cited here; the like-named objects of Parts II and XI are different objects.

**Completeness.** Every section has hypotheses, a Needs line, Locators and a status; every layer its Dependencies (the one missing edge: C02). Layers 3 and 4 do not depend on each other and Layer 5 needs Layers 2 and 3; no layer is named after a source's chapter, and the five layers do not map onto the library's folders (Gems, LEX, Inv, Inv/API, Inv/Game, Inv/Quote, Inv/Price) one to one.

**Downstream use.**
- Downstream use: the inventory theorem (stated in 3.13; headline of SimultaneousFeasibilityOfPricesPartII), 4 clauses: palette → 1.6(c), with the scale of 1.5; extra → 1.7(a); wallet bank for (P, E) → 3.12(e) on 3.11 and 3.12(a)–(d); the contract of (P, E) → 1.7(h).
- Downstream use: the threat of an unsolved book (4.17(d)(iii)), 6 clauses: book → 4.14(a); not Solved(E) → 4.14(b); play → 4.17(c); debts, earnings, bulk → 4.17(c) on 1.7(e); every Quoted p and capped h → 4.14(b), 1.7(f); the separating weights → 4.16, provided by the planned addition to ConvexAnalysisAndDuality Layer 1.
- Downstream use: discrepancy through an execution (5.20(d)), 5 clauses: wallets and stamp → 3.11; Execution → 3.12(c); delta and risk → 5.20(a); proj at alt → 1.4(c); we, fee, G → 3.11(a), 1.5.

Source independence: 14 passages compared with 3 sources (the statement of Theorem 9.9, the constants of Section 9.2, Q6, H3–H5 and the padding demand of OAI26TSF against 3.13; the docstrings of Stitch, Laws, Contract, Bank, Atom and DPI in OAI26lib against 1.21, 1.3, 1.7, 3.12, 4.15 and the route of 2.10; (12) of Tao10 against 5.20), none shared beyond formulas and forced terms (longest common run 7 words); largest share OAI26lib, 66 file locators of about 100; contents compared with OAI26lib's folders: independent.

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; its discrepancy adapts the Ruzsa distance of Tao (2010); the separation step is the convex-set form of Gordan's alternative. Rests on the README (3.13, 4.16, 5.20) and on OAI26TSF pp. 238 and 248, Tao10 p. 4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, unrefereed), which carries every headline but the elementary 1.1(f). Field: mathematics (convex separation, finite combinatorics of price tables). Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

Filed text: 20 sections and the scope paragraphs of board issue 41540 compared; departures: none. Carried: §§1–15 and 17–20 reworded with every hypothesis and constant, statuses as filed (the six restored in the last repair included); §16 cited: the planned addition to ConvexAnalysisAndDuality Layer 1, statement (1); PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to their present ids, §1.6 and §1.1(o); ActivationOfProjectedProducts Part I §3(d) has no text to cite and its statement is carried as 1.21; the pointer of §20 to PressureLawsAndTaggedPacketsPartV §2 is carried in Scope and ownership, with the compared inequality stated and routed in 5.20 (C03 on its wording).

## Not verifiable

- Nothing was built: "proved in the collection's Lean development" was checked by reading the files as text (a declaration with a proof term, no `sorry`), not by compiling the library.
- The library files of 1.1, 2.8, 4.17 and 5.18 (Gems/Shape, Inv/API/Slots, Spine, Dot, Sums and Good, Inv/Game other than Sep, Inv/Quote, Inv/Price/Bounds, Blank and Rate) were not read this round; 2.8, 4.17 and 5.18 were recomputed from the README's own definitions (rows above), and the first round read all of them but Slots, Spine, Dot, Sums and Rate.
- The filed texts of the later parts (the section numbers 17(e), 7(e), 17(d), 20, 6 and 13(c)–(d) named in 3.13 and 5.20) were not opened; for Part II they agree with its open text (5.17(e), 2.7, 5.17).
- No source was added to the manifest: the three recorded entries cover every citation.

## Source issues

- none

## For the human reviewers

- **Scope.** 1.1(f) (counting for a finite abelian alphabet per colour, a headline clause of the Summary) has no counterpart in OAI26lib and no cited source; the README proves it by counting (design README, 1.1, Route (f)).
- **Licence.** Both OpenAI sources are machine-written, unrefereed, Apache-2.0 at commit 25d68c0, recorded as author-page copies; the design restates their definitions with the library's declaration names in its Locators (sources manifest, entries OAI26TSF and OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f0f96a54a15a47867455e060c022f72254891fe6", "job": "REV-DESIGN-SimultaneousFeasibilityOfPrices~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
