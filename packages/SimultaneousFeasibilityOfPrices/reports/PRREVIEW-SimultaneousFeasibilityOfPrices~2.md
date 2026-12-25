# Review of SimultaneousFeasibilityOfPrices (pull request #8975 at 4c3750b)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the stitching of tests is no longer claimed as owned here; 1.21 says that it belongs in ActivationOfProjectedProducts Layer 2), and the full re-read found no mathematical error in the sampled sections, the four headline theorems, the two Lean statements or the ConvexAnalysisAndDuality §1.5 addition. There are two small corrections and no format note, none blocking. One licence question is left for a human, the same as before.

## C01 — The Downstream consumers call SimultaneousArithmeticRealizationPartIII planned, but it is now an open roadmap that uses this vocabulary

In Downstream consumers, under *Realization* (line 651), the sentence "the planned roadmaps SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartV are to use shapes, tokens, scales, coupons, palettes and the contract" puts Part III among roadmaps with no text. Part III has a text in an open pull request (#8995); its README takes the objects of this roadmap through SimultaneousFeasibilityOfPricesPartII Layer 0, as SimultaneousArithmeticRealizationPartII does. A reader who looks for a consumer to check 1.1–1.7 against is told there is none yet.

It would be enough to move Part III into the first clause: "SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartIV use …, Parts II and III through the Layer 0 of SimultaneousFeasibilityOfPricesPartII".

## C02 — The new opening of 1.21 says that every second test with which 2.10 stitches has exact reads only, but 2.10(a) is stated for any second tape

The opening paragraph of 1.21 (line 116) says "every second test with which 1.3, 2.10 and Layer 5 stitch has exact reads only, so that section covers every use in this roadmap". That holds for 1.3(c), 2.10(c)–(e) and Layer 5: the second tests there are cold tests, zero tapes, steps and taps. It does not hold for the last clause of 2.10(a) (line 310), "stitching passes to ⊔ componentwise", which is stated for tapes at any ports, so its second tapes may carry probe reads; the library states it at that generality too (OAI26lib AP/Scene.lean, prod_stitch, with the second tapes at arbitrary ports). No stated result is affected, since every application of 2.10(a) below has a cold second tape; but a reader who later replaces 1.21 by a citation of a section stated for an exact second test would lose 2.10(a) as written.

Either write "1.3, 2.10(c)–(e) and Layer 5" in that sentence and add that 2.10(a) is used with cold second tapes only, or keep the sentence and state 2.10(a) for a second tape with exact reads.

## Earlier findings

- R01 — repaired. 1.21 now opens "This section belongs in ActivationOfProjectedProducts Layer 2: that planned roadmap … states stitching in its 2.3(d) for an exact second test, together with the stitch inequality for the costs of a kit"; Scope and ownership no longer lists 1.21 among what is owned ("these sections are stated here, all but 1.21 are owned here") and its last paragraph says the same. The design of ActivationOfProjectedProducts on the board has the statement at its 2.3(d), in its Layer 2, for an exact second test, as 1.21 says (C02 is about one clause of that paragraph).
- C01 — not repaired: deferred (D01).
- C02 — repaired. The description now reads "every other roadmap the README names is a consumer (among them the three results the family serves), or is named only for ownership, for a comparison, or because it uses the same words for other objects".
- N01 — repaired. ConvexAnalysisAndDuality's Downstream consumers now ends with "**SimultaneousFeasibilityOfPrices** uses the first headline of 1.5, separation from the open negative orthant, in its 4.16 and in its threat of an unsolved book (4.17(d)(i))", which is true of 4.16 and 4.17(d)(i) and says nothing else.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), `Shape.card_cell_le_of_injective` (headline) | m = 2, α two slots of colour c, β one; m = 1 | 4 signals against 2, no injection; m = 1: zero map injective and 2 > 0 | true under `1 < m`, which the Lean carries | none |
| 1.1(f), `card_colour_le_of_injective` (headline) | A_c = {0}; ℤ/2 across colours c ≠ c′; \|A_c\| = 3, a = 2, b = 3 | 1 = 1 yet 2 > 1; F∘e_c = id, e_c∘F = 0; 9 ≤ 27 | `Nontrivial` and commutation both needed, both in Lean | none |
| 1.2 tokens and forks | fork with n = 0; two arguments of depth 1 | depth 1 + sup ∅ = 1, volume 0; 1 + max(1, 1) = 2, sum variant 3 | matches Token.lean: depth, Fits, unroll, vol | none |
| 1.21 stitching, Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | non-constant generators have depth ≤ a + b; ex(a + b, id) stitched, ex(a + b + 1, id) not | (a)–(f) are Stitch.up, pull, shift, tap, sum/of_mem, left | C02 on its opening |
| 1.3 laws, Checks | p = 0; p = 1; cold scaling at k = 0 | 0 passes all laws for err ≥ 0; p(c, v, 0, 0) = 1 ≠ 0; both sides 0 | Laws.lean fields match (b)–(d) | none |
| 1.4 prices, Check | diff(x, x) with one occurrence | reads u − u = 0, cost 0; two occurrences give ≥ wr − we by 5.19(b) | Bundle.lean: full, diff, proj, rebate, minusK, minusI match; Check true | none |
| 1.5 scale, witness | J = l = 2^30; J = 10^6; M = J = 2 | 1966080 ≤ 1073741824; 65536·19.93 ≈ 1306247 > 10^6; R^J = 65536 = 2^16 | Scale.lean, Spacing.lean match | none |
| 1.6 fair bit, palette | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, f indicator of 1 | 2·(1/2) = 1 = 0 + 1; 2·(1/3) = 2/3 ≠ 1 | Palette.lean fields match (a)–(c) | none |
| 1.7 contract, Checks | s = ∅; reset(nil, nil) | zero table blanket iff every rate(a) ≤ 1/M; honest iff −2L·diff(nil, nil) ≤ slack(0) = 1/M | Contract.lean matches (a)–(h) field by field | none |
| 2.10 unmixing, Check | f = u₁, h = id, a > 0 | separating generators need d ≤ 0 and e ≤ −a, so depth ≤ −a < 0; target reads u₂ at 0 | not stitched; unmix matches DPI.lean | C02 on 2.10(a) |
| 3.11 wallets, Checks | shelf(k) = 1, l = l′ = single(key k); n copies of a supplier | needs 2 > 1; needs counted only at non-native ports, so 0 ≤ shelf | Wallet.lean matches (a)–(c) | none |
| 3.13 against Theorem 9.9 | OAI26TSF pp. 237–241 read | M = exp(d^.001), L = e_16, δ = 1/e_15; variables in [−M^10, M^10]; "at most M instances" | every bullet of the comparison found at its page | none |
| 4.14(d) reduction to books (headline) | M = 2, X = 1, n = 2; M tickets | 2·1 + 2 = 4 ≤ 4; T·(M²)^J = T³; M·M^5 = M^6 ≤ T; M + 1 ≤ M² | route true; Theorem.lean uses of_books | none |
| 4.15 atoms, Check | M = 2; one cash trade; one joint at v | M² + M·M = 8 ≤ M³ = 8; atoms {nil}; {nil, A} | Atom.lean: atoms a Finset, bound M³ | none |
| 4.16, ConvexAnalysisAndDuality §1.5 | {(−1, 0)}; {(−2, 1), (1, −2)}; segment (2, −1)–(−1, 2); ray example | −p₁ ≤ 0, p = (0, 1) gives 0; p₂ ≥ 2p₁ ≥ 4p₂ forces 0; 3a − 1, 2 − 3a; a < 1 and a = 1 | both routes checked against the two Mathlib theorems; agrees with Sep.lean | none |
| 4.17(d) threat (headline) | weights (1/3, 2/3), (1/2, 1/2), T = 3; count T; count M^32 | (1, 2) total 3; (2, 2) total 4 ≤ 5; T/(2M) = M^(J−1)/2 ≥ M^32; < M^31 | excess ≥ −M^24 − M³ − 1/M − M²/G ≥ −M^30; Draft.lean, Play.lean match | none |
| 5.18 starts, Checks | one slot, a = −1, 0, 1 | −r − ε ≤ fare ≤ −r + ε; 0 ≤ fare ≤ 0; r − ε ≤ fare ≤ r + ε | Blank.lean: step_upper, step_range match | none |
| 5.19 substitution, Check | f constant, a = 1; x = y = one(t) | 0 ≤ 0 + diff − r + ε; diag gives ≤ r + G(ε + fee) | Exchange.lean: exchange, contaminate, diff_lower match | none |
| 5.20(d) discrepancy through an execution (headline) | G = 12, 11, 5, 4 | coefficients G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G: fee 0, −11; third 5, −2 | recomputed from 3.12(c); true for G ≥ 12; Risk.lean matches | none |
| 5.20 Shannon comparison | X, Y independent fair bits, φ = id; X = Y; φ = 0 | 1 + 1 ≤ 1 + 1 (in bits); H(X − Y) = 0 < log 2; gives H(X − Y) ≥ H(Y) | route checked; Tao10 Lemma 2.1 has the conditional form | none |
| Downstream consumers (C01) | SimultaneousArithmeticRealizationPartIII at its open head | README present; names this roadmap's objects through SimultaneousFeasibilityOfPricesPartII Layer 0 | "planned" out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes: ports, reads, tests, pull-back, retiming, Can, ≤ | |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes: Can, ≤, pull-backs preserve ≤ | |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes: clause (o), transitivity, shifts, exact(d, f) ≤ exact(e, f) for d ≤ e | |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: (o) | |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes: lower depths | |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: exact(d, f) ≤ T iff T determines f at d; sum rule | |
| 4.16 | ConvexAnalysisAndDuality §1.5 | yes, added by this pull request | yes: first headline, same hypotheses | added also by #8496 and #8982 (D01) |

- Locators: 61 OAI26lib file locators with 418 declaration names, each name found in its file at 25d68c0; statements read in 22 files (Stitch, Laws, Scale, Spacing, Palette, Token, Bundle, Contract, Wallet, Bank, Theorem, Atom, Sep, Play, Draft, Excess, Blank, Exchange, Risk, Discrepancy, Scene, DPI); 16 OAI26TSF locators (pp. 168, 237–243, 246–248); 4 Tao10 locators (pp. 4, 5, 8, 9).
- Library at the pins: 18 Mathlib names of the README confirmed by `#check`, the two Hahn–Banach forms with their hypotheses; Tau Ceti has no separation of a convex set from the orthant as a statement (it occurs inside a proof in TauCeti/Statistics/Decision/CompleteClass.lean; TauCeti/Geometry/Convex/Cone/Alternative.lean treats finite families).
- Citations: the 8 supplier citations above resolve; every id of this roadmap cited by SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIV at their heads exists here.
- Automatic checks: all passed; dependency check "133 roadmaps, 643 edges, 0 problem(s)"; section check "0 finding(s)"; no change outside the two folders.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only; six one-tactic probes (`simp`, `rfl`, `infer_instance`, `aesop`, `exact?`, `exact Nat.card_le_card_of_injective _ hf`) close neither theorem; elaborated types match 1.1(b) and 1.1(f), no binder lost; ConvexAnalysisAndDuality's `Suggested.lean` with the two added theorems elaborates with `sorry` warnings only.
- Supplier addition: §1.5 is the next free id after 1.4, placed before Layer 1's Examples; no old line of the supplier changes; its only added list line is the consumer entry quoted above.
- Filed text: 20 sections compared, with the opening paragraphs, statuses and end goal (board issue 41540); departures: none. Citations carried to their present ids: PressureLawsAndTaggedPackets §2(a) as §1.6; PressureLawsAndTaggedPacketsPartIV §1 as §1.1(o); the addition to ConvexAnalysisAndDuality §1.4 as its §1.5; ActivationOfProjectedProducts Part I §3(d) stated in 1.21 with the sentence saying that it belongs in that roadmap's Layer 2 (its 2.3(d)), that roadmap having no text in the repository.
- Beyond the filed text, all checked above: 1.1(f) with the four Lean declarations, the Checks, the comparisons of 1.1, 1.4 and 5.20 with their routes, clauses (d)–(f) of 1.21.

Downstream use: the contract of (P, E) (1.7(h)), the conclusion of the inventory theorem of SimultaneousFeasibilityOfPricesPartII, 8 clauses: palette → 1.6(c); extra → 1.7(a); at most M tickets → 1.7(a), (e), (g), (h); table on C^tok → 1.1(d), 1.2(c), PressureLawsAndTaggedPackets §1.6; Blanket → 1.7(b), 1.3(b), 1.4(a); Cap → 1.7(f); Prices, Cut → 1.7(c)–(d), 1.3(d), 1.4(c), 1.5, Mathlib `convexHull`; Honest, Adds → 1.7(e), (g), 1.6(b).

Downstream use: a wallet bank for (P, E) (3.12(e)), which SimultaneousFeasibilityOfPricesPartIV builds, 5 clauses: start → 3.11(b); Sound → 3.12(d) with 1.3(c), 1.21, 3.11(a)–(c), 1.4(c), 1.5, 1.6(b); peel → 3.11(b)–(c); produce → 3.12(a)–(b); execute → 3.12(c).

Downstream use: the reduction to books and the threat (4.14(d), 4.17(d)(iii)), the route of SimultaneousFeasibilityOfPricesPartII, 5 clauses: book → 4.14(a); Quoted, Solved → 4.14(b); separation → ConvexAnalysisAndDuality §1.5; plays, debts, earnings, bulk → 4.17(c); excess → 4.17(a).

None of the three is statable in Lean at the pins, tests being in neither library; the module docstring says so, and no roadmap on main declares them.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartII (the list on main is empty). Part II's Layer 0: owner this roadmap, Part II says so. Stitching: owner ActivationOfProjectedProducts (its 2.3(d)), stated here in 1.21 until that roadmap has a text. ConvexAnalysisAndDuality §1.5: that roadmap, added by this pull request, #8496 and #8982 (D01). Grids, shapes, scales, rolls, coupons: owner this roadmap, cited by SimultaneousArithmeticRealizationPartIV. PressureLawsAndTaggedPacketsPartII: nothing shared.

Source independence: 22 passages compared with 3 sources (OAI26lib statements and docstrings of 22 files; OAI26TSF Definitions 9.8, 9.11, Theorem 9.9, Q1–Q7, H1–H5 and the hypotheses on successive tests; Tao10 (12), Theorem 1.10, Lemma 2.1), none shared beyond what a statement forces; largest share OAI26lib, 61 of about 80 locators; contents compared with OAI26lib's module tree and OAI26TSF §§9.2–9.3: independent (Layer 1 draws on Gems, six files of Inv and LEX; Layer 4 on Inv, Inv/Game and Inv/Quote; the order is forced by the needs of 3.11 on 2.8, of 4.15 on 2.9–2.10 and of 5.18 on 3.11–3.12).

Research link: the headlines are steps of the inventory theorem, the formal counterpart of OAI26TSF Theorem 9.9 (simultaneous feasibility, p. 238), which that manuscript uses toward the finiteness of Tate–Shafarevich groups. The discrepancy of 5.20 is modelled on the Ruzsa distance and its triangle inequality (Tao 2010, (12), (16)). Rests on the README and on OAI26TSF §§9.2–9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math at 25d68c0, unrefereed), which carries the four headlines (Palette.of_books, Book.threat, Execution.delta, Shape.card_le); 1.1(f) generalises the last by elementary counting. Field: mathematics. No cited author or owner is the pull request's author.

## Not verifiable

- The pagination of the published Tao10 (Combin. Probab. Comput. 19, 2010) was not read; the README cites arXiv v5, whose numbers and pages were checked.
- ActivationOfProjectedProducts has no text in the repository; what 1.21 says of its 2.3(d) was read in its design on the board, which may still change.

## Source issues

- **Misprint** in Tao10 at (12), p. 4 (arXiv v5): the source spells the distance's name "Rusza" in the sentence introducing (12); it should be "Ruzsa", as on p. 5; affects nothing.

## For the human reviewers

- Licence: in `Suggested.lean`, `Shape` follows OAI26lib EllipticRank/Gems/Shape.lean `Shape` (openai/math at 25d68c0, Apache-2.0, no copyright line in the file): same name and fields `cell`, `Sig`, `coord`, `coord_smul`; `Shape.card_cell_le_of_injective` has the statement and binders of its `Shape.card_le`.
