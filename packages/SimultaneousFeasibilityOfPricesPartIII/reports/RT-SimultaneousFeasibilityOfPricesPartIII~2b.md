<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44916#issuecomment-8050446343 -->
Red team round 2 pass b (claude) of 8537b63

Verdict: accepted

**Source independence:** 15 passages compared with 3 sources (the docstrings of nine library declarations in IPC/Cut, Deal, Draft, Value, Wire, Stationary and LEX/Trampoline beside 1.3, 4.11, 4.12, 5.14 and 5.15; four passages of OAI26TSF pp. 240–241 beside the comparison lines of 2.6; two of Tao10, pp. 5 and 8, beside the Classification of 4.13), none shared beyond five consecutive words and formulas; largest share OAI26lib, 40 files named on 15 Locators lines against 12 locators of OAI26TSF and 1 of Tao10; contents compared with OAI26lib (a folder of modules without a table of contents): independent, one file feeding up to three sections and 4.12 drawing on nine, the order of the layers being forced by the needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 3.10 → 3.9, 4.11 → 3.10, 4.12 → 4.11, 5.14 → 4.12, 5.15 → 5.14.

**Research link:** The README and OAI26TSF: readiness and the twelve laws are the hypotheses and wallet laws behind Theorem 9.9 ("Simultaneous feasibility") of the OpenAI manuscript (2026), used by that collection's formal proofs on Ш and on ranks; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, whose files carry 3.10, 4.13(b), (c) and 5.15 (opened at commit 25d68c0); 4.13(f) restates the library's ready form with two parameters. Field: mathematics. No source author matches the pull request's. Tao10 (Combin. Probab. Comput. 19, 2010, venue from the manifest) is compared only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 (the free hero flag in the mint clause of 5.14(e)) is repaired, and the repair agrees with the formal library's statement, which I opened. The small corrections of round 1 are applied or were declined with reasons that hold. The second full pass found no new finding (no S-numbered remark): every statement, route step and Check I recomputed holds, and this round I opened 31 files of the formal library at its commit (15 read for their statements, 16 searched for the declaration names the README gives), against 12 in round 1. Accepted; two format notes, neither blocking.

## Earlier findings at this head

- **Round 1, pass a, F01 and pass b, F01 (P2), the hero flag of the mint in 5.14(e): repaired.** The clause now reads "for a port t without source whose stamp has hero flag h, and for 0 < n ≤ stock(give, key t), the wallet of S mints n copies at t with flag h to the wallet of post" (5.14(e), line 541). The library's statement has exactly these hypotheses (OAI26lib IPC/Deal.lean, `mint`: `0 < n`, `t.stamp.source = none`, `t.stamp.hero = hero`, `n ≤ stock C.give (.key t)`), and the mint of SimultaneousFeasibilityOfPrices §3.11(c) asks "no source and the given hero flag, shelf 0 before, at least n after". On the refuting instance (t without source and not a hero, one give ticket at its key, n = 1, h = hero) the hypothesis is now false and nothing is claimed; at h = not hero the four conditions hold: source none; flag equal; shelf_S(t) = 0, since no give ticket shares a slot with a ticket of T.box ⊇ S.box; and the box of post contains give, so shelf_post(t) ≥ 1. The added sentence of the route (line 550) and the new Check "The flag of a mint is the flag of the port" (line 563) say the same and are true. The repair introduced no error: 5.14(f), the only other place with mints, takes the mint as a hypothesis with any flag, as the library's `with_mint` and `then_mint` do (IPC/Receipt.lean).
- **Round 1, pass a, C01, the label of the ink Check of 5.14: repaired.** Line 562 now ends "= w.ink + blanks(l ⊔ m), which is at most w.ink + size(l ⊔ m) (blanks never exceed size), the ink clause of the move in (f)". The move of SimultaneousFeasibilityOfPrices §3.11(c) bounds the ink by size, and blanks ≤ size is `blanks_le` (IPC/Receipt.lean); `then_mint` proves the ink clause this way.
- **Round 1, pass a, N02 and pass b, C01, sections missing from three needs lines: repaired.** 4.11 now lists §2.6 (line 409), 4.12 lists §§2.5 and 2.6 (line 448), 5.14 lists §§2.4 and 2.5 (line 553), and the Dependencies paragraphs of Layers 4 and 5 agree with them (lines 515, 609). No cycle arises: 2.4, 2.5 and 2.6 need only 2.4, 2.5 and suppliers; the section check reports nothing (below).
- **Round 1, pass b, C02, the junk-value Check of 4.11: repaired.** Line 418 now reads "only at contexts that are available under its hypotheses", with the cash law named: it reads its ask at the target juxtaposed with the supplied noise context, which is available because supplied lists are always available and may be adjoined to an available list (SimultaneousFeasibilityOfPrices §3.11(d)).
- **Round 1, pass a, C02 (the comparison section of EntropyAndSourceCoding is not on main): not changed, and the reason given holds.** The README names the section by its title and says which roadmap adds it (lines 493, 637, 681); it is on no needs line; and the Shannon inequality is stated in the Classification itself with Tao10. I opened the section at the open head of PressureLawsAndTaggedPacketsPartV (there §1.4 of EntropyAndSourceCoding): its first statement and its particular case H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹), Y independent of (X, Z), are as the README describes them.
- **Round 1, pass b, C03 (present tense for consumers without a text): not changed, and the reason given holds in part.** SimultaneousFeasibilityOfPricesPartIV has a design on the board; the three realization parts have filed texts only. The sentences name what those roadmaps are filed to state; nothing in a route depends on them.
- **Round 1, N01 of both passes (no section sign on the citations of the two base roadmaps): settled as not actionable in this package, and the reason is still true.** Neither ActivationOfProjectedProducts nor SimultaneousFeasibilityOfPrices is on main, at an open head or in the merge order, so the signed form cannot be resolved by the section check. Not raised again; the fact is repeated for the human reviewers.

## N01 — The entropy inequality quoted in the Classification of 4.13 is the form in which Tao's Section 2 rewrites (16), not the wording of Theorem 1.10

A reader who opens Tao10 at Theorem 1.10, inequality (16), p. 5 finds the triangle inequality for the Ruzsa distance of arbitrary G-random variables; the entropy form H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) for independent X, Y, Z, which line 493 quotes, is the rewriting at the head of the proof in Section 2 (Tao10 line 374, printed p. 8). The two are equivalent by the definition of the distance, so nothing is wrong; "(Tao10, Theorem 1.10, inequality (16), p. 5, in the form given at the start of its proof in Section 2, p. 8)" would send the reader to the sentence quoted.

## N02 — The scale inequalities of the Conventions are attributed to clause (b) of SimultaneousFeasibilityOfPrices §1.5, and two of them are in clause (a)

Line 36 cites §1.5(b) for "G ≥ L^32 ≥ l^1024"; in the base's design these are the defining inequalities of a scale, §1.5(a), and (b) holds the consequences (M ≥ 2, the positivity of H, dust ≥ 0, fee(v) ≥ 0). "§1.5(a)–(b)" would be exact.

## Supplier citations of the needs lines

All fifteen sections are new, so every needs-line citation of another roadmap is listed: 118 rows. "Board design only" means that the roadmap has no text on main, at an open head or in the merge order; I read its design in the history of the board repository (ActivationOfProjectedProducts as first submitted, SimultaneousFeasibilityOfPrices after its second repair) and opened every cited section and clause letter there. The two PressureLaws sections were read at their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 1.1 | ActivationOfProjectedProducts 2.5 | board design only (no text on main or at an open head) | yes | leads, taxes, the extended increment |
| 1.1 | ActivationOfProjectedProducts 3.6 | board design only (no text on main or at an open head) | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.1 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.1 | ActivationOfProjectedProducts 4.10 | board design only (no text on main or at an open head) | yes | savings, ready pairs, steps; (b) gaps, (d) the secant bound and publication |
| 1.1 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.1 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 1.2 | ActivationOfProjectedProducts 3.6 | board design only (no text on main or at an open head) | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.2 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.2 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.2 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.2 | ActivationOfProjectedProducts 4.10 | board design only (no text on main or at an open head) | yes | savings, ready pairs, steps; (b) gaps, (d) the secant bound and publication |
| 1.2 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 1.3 | ActivationOfProjectedProducts 2.3 | board design only (no text on main or at an open head) | yes | (d): the stitched class and the stitch inequality |
| 1.3 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.3 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.3 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.3 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.3 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 1.3 | ActivationOfProjectedProducts 5.13 | board design only (no text on main or at an open head) | yes | (c): a fresh seat at depth t adds t·rate |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 2.4 | ActivationOfProjectedProducts 1.2 | board design only (no text on main or at an open head) | yes | charts, rate(d) = e(d)·D/Z, ht(r) = ht(station)/Z |
| 2.4 | ActivationOfProjectedProducts 3.6 | board design only (no text on main or at an open head) | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.4 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 2.4 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.4 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 2.4 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.4 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.4 | SimultaneousFeasibilityOfPrices 1.1 | board design only (no text on main or at an open head) | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables; catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 2.5 | ActivationOfProjectedProducts 1.1 | board design only (no text on main or at an open head) | yes | environments with a number field, units D and Z, roots, the symbol space Ω |
| 2.5 | ActivationOfProjectedProducts 2.3 | board design only (no text on main or at an open head) | yes | (d): the stitched class and the stitch inequality |
| 2.5 | ActivationOfProjectedProducts 3.6 | board design only (no text on main or at an open head) | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.5 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.5 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.5 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.5 | SimultaneousFeasibilityOfPrices 1.1 | board design only (no text on main or at an open head) | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables; catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices 1.4 | board design only (no text on main or at an open head) | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 2.5 | SimultaneousFeasibilityOfPrices 1.5 | board design only (no text on main or at an open head) | yes | the scale, H, dust, fee; M ≥ 2 |
| 2.5 | SimultaneousFeasibilityOfPrices 1.6 | board design only (no text on main or at an open head) | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 2.6 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.6 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.6 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | board design only (no text on main or at an open head) | yes | the scale, H, dust, fee; M ≥ 2 |
| 2.6 | SimultaneousFeasibilityOfPrices 1.6 | board design only (no text on main or at an open head) | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 2.7 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 2.7 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | board design only (no text on main or at an open head) | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables; catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices 1.2 | board design only (no text on main or at an open head) | yes | (c): the token catalog and offer |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | board design only (no text on main or at an open head) | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 2.7 | SimultaneousFeasibilityOfPrices 1.5 | board design only (no text on main or at an open head) | yes | the scale, H, dust, fee; M ≥ 2 |
| 2.7 | SimultaneousFeasibilityOfPrices 1.7 | board design only (no text on main or at an open head) | yes | menus, fits, extras; Prices with the convex hull (c) |
| 3.8 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 3.8 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 3.8 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 3.8 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 3.8 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | board design only (no text on main or at an open head) | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables; catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | board design only (no text on main or at an open head) | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 3.8 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 3.9 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 3.9 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 3.9 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 3.9 | ActivationOfProjectedProducts 4.10 | board design only (no text on main or at an open head) | yes | savings, ready pairs, steps; (b) gaps, (d) the secant bound and publication |
| 3.9 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 3.9 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.9 | ActivationOfProjectedProducts 5.13 | board design only (no text on main or at an open head) | yes | (c): a fresh seat at depth t adds t·rate |
| 3.9 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 3.10 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.10 | ActivationOfProjectedProducts 5.13 | board design only (no text on main or at an open head) | yes | (c): a fresh seat at depth t adds t·rate |
| 3.10 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 4.11 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 4.11 | SimultaneousFeasibilityOfPrices 2.9 | board design only (no text on main or at an open head) | yes | (a): reindexings preserve bags of slots |
| 4.11 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 4.12 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 4.12 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 4.12 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 4.12 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 4.12 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 4.12 | SimultaneousFeasibilityOfPrices 1.1 | board design only (no text on main or at an open head) | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables; catalogs |
| 4.12 | SimultaneousFeasibilityOfPrices 1.3 | board design only (no text on main or at an open head) | yes | reindexings, Invariant, LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices 1.4 | board design only (no text on main or at an open head) | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 4.12 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs, lower depths |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 4.13 | ActivationOfProjectedProducts 2.3 | board design only (no text on main or at an open head) | yes | (d): the stitched class and the stitch inequality |
| 4.13 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 4.13 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 4.13 | ActivationOfProjectedProducts 5.13 | board design only (no text on main or at an open head) | yes | (c): a fresh seat at depth t adds t·rate |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 5.14 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 5.14 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 5.14 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 5.14 | ActivationOfProjectedProducts 4.10 | board design only (no text on main or at an open head) | yes | savings, ready pairs, steps; (b) gaps, (d) the secant bound and publication |
| 5.14 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 5.14 | ActivationOfProjectedProducts 5.12 | board design only (no text on main or at an open head) | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 5.14 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 5.15 | ActivationOfProjectedProducts 2.3 | board design only (no text on main or at an open head) | yes | (d): the stitched class and the stitch inequality |
| 5.15 | ActivationOfProjectedProducts 3.7 | board design only (no text on main or at an open head) | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 5.15 | ActivationOfProjectedProducts 3.8 | board design only (no text on main or at an open head) | yes | bids and their stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 5.15 | ActivationOfProjectedProducts 4.9 | board design only (no text on main or at an open head) | yes | (b) values of roots(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 5.15 | ActivationOfProjectedProducts 4.11 | board design only (no text on main or at an open head) | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 5.15 | SimultaneousFeasibilityOfPrices 1.21 | board design only (no text on main or at an open head) | yes | stitching on the symbols of a context; (b) pull-backs |
| 5.15 | SimultaneousFeasibilityOfPrices 1.3 | board design only (no text on main or at an open head) | yes | reindexings, Invariant, LocalCore |
| 5.15 | SimultaneousFeasibilityOfPrices 1.4 | board design only (no text on main or at an open head) | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 5.15 | SimultaneousFeasibilityOfPrices 1.5 | board design only (no text on main or at an open head) | yes | the scale, H, dust, fee; M ≥ 2 |
| 5.15 | SimultaneousFeasibilityOfPrices 1.6 | board design only (no text on main or at an open head) | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 5.15 | SimultaneousFeasibilityOfPrices 2.9 | board design only (no text on main or at an open head) | yes | (a): reindexings preserve bags of slots |
| 5.15 | SimultaneousFeasibilityOfPrices 3.11 | board design only (no text on main or at an open head) | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint (flag of the port), warm-ups, quotes |
| 5.15 | SimultaneousFeasibilityOfPrices 3.12 | board design only (no text on main or at an open head) | yes | (d) the twelve laws, (e) the wallet bank |

The clause letters cited in the prose (Conventions, routes, Checks, contracts) were checked against the same texts: ActivationOfProjectedProducts §§1.1(a)–(c), 1.2(a), 2.3(d), 3.6(b), 3.7(b)–(d), 3.8(a), (c)–(e), 4.9(b)–(d), 4.10(b), (d), 4.11(a)–(d), 4.15, 5.12(a)–(d), 5.13(c); SimultaneousFeasibilityOfPrices §§1.1(a), (d), 1.2(c), 1.21(b), 1.3(c), 1.4(a)–(b), 1.5, 1.6(b)–(c), 1.7(c), (d), (h), 2.9(a), 3.11(a)–(d), 3.12(d)–(e). Each exists and states what the README takes from it (the one imprecise letter is N02).

## The adversarial pass

`Suggested.lean` declares nothing (one `import`, one module docstring, an empty namespace; no `variable`, no instance), so the table of declarations has no row. The rows are the README's statements, conventions and Checks; "lib" names the library declaration I set beside the statement this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, scale | M ≥ G^64, G ≥ L^32 ≥ l^1024, l ≥ 10^6 | G ≥ 10^6144 > 7; M ≥ 2, so H = M^(J^4) ≥ M and dust = 1/H ≤ 1/2; fee(1) = dust + G^(−64) < 1 | as stated | N02 (clause letter) |
| Conventions, action of π | 3-cycle r ↦ r′ ↦ r″ | sym_r∘act_π = sym_(πr) = r′; π·start{r} = start{r′}; r∘π⁻¹ = r″, not based on {r′} | as stated | none |
| Conventions, depth −1 | start{y}, d = −1 | q(roots({y}, −1)) = −e(y) | as stated | none |
| 1.1(a)–(d) | π = 1; transposition inside s; π moving a root out of s | start(s); start(s) with r, r′ exchanged; start(πs) ≠ start(s) | Checks true | none |
| 1.2(a)–(c) | step of start{r} at (r@1, 0), e(r) = log 2 | left: r@1 ≤ s∗(r@1) for s ≥ 1, appended to 0 at fee 0, so H = 0; right 0.693147 | strict, converse false; lib: `Good.thaw`, `Good.H_start`, `Good.H_origin` (LEX/Thaw.lean) have the three hypotheses of (a)–(c) | none |
| 1.3, trampoline | the seven fields of `Trampoline` (LEX/Trampoline.lean) | live at x + f and at z + f; copy at fee cap; forward (1 + b, m); up; down at −(1 + b), f at −m; activation when roots differ | one to one, in the README's order (f, p, x, y, y_z, m, b, c, ℓ, ε) | none |
| 1.3(b) | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 + (−1.0) = 2.7 = 2 + 1 + 0.3 − 0.6; second stitch (2 + b) + (−1 − b) = 1, m − m = 0, 1 − 1 = 0 | err = ℓ + 3ε | none |
| 2.4 Checks | T ≡ 0; T = identity at t = 0, b = 1 | Active: vol α ≤ 0 + c; Forward: bid delay·rate(fuel) + c against value vol α + delay·rate(fuel) | each fails for c < vol α; dust, fee(1) < 1 | none |
| 2.4 (9) against 1.1(b) | wire at f and at π·f | (y − T(f, I, x))∘π = y∘π − T(π·f, I, x∘π) | the direction 4.12 needs; lib: `Motion.wireAt` (IPC/Wire.lean) | none |
| 2.5, Pay | empty product coupon, x constant, empty lot | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | ⇔ spent(τ) ≥ 0 | none |
| 2.6 Checks | err = 0.1, fee = 0.01; t = 0 | 0.37 ≤ 0.77 ≤ G·0.11; (13) at t = 0 has fee 0 and follows from (12) | true | none |
| 2.6, consistency of (3), (4) with 2.4(3), (4) | x a dummy seat z on start{z, f} | vol α − fee(vol α) ≤ H(z + f; Tz) ≤ vol α (capacity for the typed Tz) | no contradiction | none |
| 2.7 Check | τ = start{y}, G = 0 | −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 (H > 0) | true | none |
| 3.8, empty stage | (start{y}, ∅, 0) | foot y@0 good; −e(y) ≤ −e(y) + 0·leak; no ticket | a state for every D; lib: `empty_state` takes no readiness (IPC/Stationary.lean) | none |
| 3.9(a), transitivity | S.plus(a).plus(b), also for an unsafe S | b lies off roots τ ∪ sites(a), so a ∩ b = ∅ and ink + #a + #b = ink + #(a ∪ b) | holds | none |
| 3.9(a), availability | one ticket at a non-native t, two copies asked; n copies of a supplier slot; an auxiliary slot | 2 > 1 and supplies add native tickets only; fresh tickets buy(s, x) exist at supplier and auxiliary slots | both directions; lib: `availability`, `Opens.bridge` (IPC/Stock.lean), with Enough ⇔ "owned s → wanted ≤ stock" | none |
| 3.9(c)–(d) | S = (start{y}, ∅, 0), one fresh ticket | p(y + issue_s(x)) = p(y@0) = 0; stress bid p_τ(stress) + #a·leak | true; lib: `good`, `q`, `p`, `gain`, `step`, `H` (IPC/Spectate.lean) have y ≤ X and, for q, the validity hypothesis | none |
| 3.10, symmetry of two fresh tickets | π exchanging two locations in sites(c), fixing roots τ | π(roots T.τ) = roots T.τ; rows based on roots τ; issue_s(x)∘π = issue_s(π·x) by (10) | the permutation fixes T.τ and exchanges the tickets | none |
| 3.10, fresh linearity | t = 1, −1, 1/2, 2 | t·r + \|t\|·dust against t·r + dust: equal, equal, slack dust/2, excess dust | \|t\| ≤ 1 needed | none |
| 4.11 | w = #T.box, empty lot | n at S.plus(∅), n + 1 at S.plus({x}) with x off sites(box) | not coherent; lib: `value`, `Coherent`, `State.value` (IPC/Value.lean) match (b), (c) | none |
| 4.11, junk value | the twelve laws of SimultaneousFeasibilityOfPrices §3.12(d), one by one | invariant: 0 ≤ 0 or 0 = 0 (same bag); core, noop, rate, cap, diag, wire laws, cash, honors read available contexts; wire_pi: Has passes to the smaller bags b_j ⊔ i_j | Check true | none |
| 4.12(a)–(c) | noop block; empty shape | film = tray(box x), watch = foot, value 0; labels = (Rep → one element), H(constant) = 0 | true; lib: `wallet`, `Model`, `Model.cost`, `Model.cold`, `Model.wire_two` (IPC/Wire.lean) | none |
| 4.13(c) | start{root w}, rate log 2, A = 0, z = w; (x, x′) = (0, w), then (0, 0) | 0.693147 against 0.693147 + 0 − 0.693147 = 0; 0 ≤ 0.693147 | "live at A" needed; lib: `triangle` (IPC/Triangle.lean): A@0 = A, G = A + z, good G, x, y live at A, nothing on D | none |
| 4.13(f)(i) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1 | fees (1 + \|b\|)φ, φ, (1 + \|b\|)φ, each ≤ 2φ iff φ ≥ 0; fuel at delay·(−b) = −m | a trampoline with c = vol α, ℓ = ψ, ε = 2φ; lib: `Ready.trampoline` (IPC/Reverse.lean) uses of readiness only `works`, `forward α h` and `active α h` | none |
| 4.13(f)(ii)–(iv) | b = 0; φ = dust, ψ = fee(vol α); empty shape; x = z a dummy | err = ψ + 6φ; fee + 6·dust ≤ 7·fee; at vol 0 Active forces ψ ≥ 0, so 0 ≤ 0 + ψ + 6φ; vol α ≤ H(Tz) + ψ + 6φ follows from Active | (b), (d) are the case; lib: `Ready.reverse`, `Ready.reverse_diff`, `Ready.triangle` | none |
| 4.13, Classification | Tao10 (16) as rewritten in its Section 2; the open head's particular case | H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y); README's Z ↔ the section's Y | signs and roles agree | N01 (locator wording) |
| 5.14, definitions | lib: `Cut`, `keep`, `hold`, `foyer`, `tape`, `charge`, `rebate`, `post`, `Feasible` (9 fields), `Sound` (4 fields), `Draft`, `Deal`, `Receipt` | tape = order(freeze, hold) since hold@0 = hold; stable: π fixing take signals and prop pointwise | agree | none |
| 5.14(a) | idle cut (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge 0; gap(s∗foot) = gap(foot) = 0; spent unchanged | true; lib: `through`, `through_more`, `burn`, `linear`, `absorb` (IPC/Through.lean) have tray(take) ≤ X, Y ≤ X + tray(give) and readiness only in `absorb` | none |
| 5.14(d) | a draft with supply a | a ⊆ box(x) because T.box \ box(x) ⊆ S.box and a is disjoint from S.box; Σ_a toll ≤ bill(l); #a ≤ blanks(l) | holds; lib: `precise`, `spent`, `papers` (IPC/Draft.lean) | none |
| 5.14(e), mint | t not a hero, no source, one give ticket, n = 1; h = hero, h = not hero; n = 0 | hypothesis false; four conditions hold; excluded by 0 < n | repaired; lib: `mint` (IPC/Deal.lean) | none |
| 5.14(f) and the ink Check | blanks(t) = 0 for a port without source | v.ink ≤ w.ink + blanks(l) + blanks(m) ≤ w.ink + size(l ⊔ m) | holds; lib: `then_mint` | none |
| 5.15(a), rate, cap, diag | an available native or auxiliary slot; a supplier port with three copies | the draw lies in an opening T, sound by 3.10; fresh tickets are linear with (rate(s), dust), typed by (9), and absorb pairwise by (15) | the laws hold at native slots too | none |
| 5.15(a), diag | rate 1, err 0.1, fee 0.01; A = base({x₂}), z = x₂ | A + z = foot; 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77 ≤ 1 + G·0.11 | matches the law; lib: `Sound.diagonal`, `State.diag` | none |
| 5.15(a), cash | target with owned ports only, empty and nonempty coupon lists | the draw lies in S.box; (16) at side = tray(box); x = beam, typed and live | the law, with "at most H coupons" as in (16); lib: `State.sound` discards ink ≤ H for cash and the bound on warm-ups for honors | none |
| 5.15(b), (c) | every D; D ready | spent = ht(y); 0 under (5) | lib: `empty_state`, `Ready.start` | none |

## Automatic checks

The dependency check:

    depcheck: 124 roadmaps, 563 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against e4e2b118e155 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both are silent on the two base roadmaps, whose citations carry no section sign (settled in round 1; see the human reviewers' section).

## Verified sound

- Read: every line of `packages/SimultaneousFeasibilityOfPricesPartIII/README.md` (687 lines) and of `Suggested.lean` (48 lines), and the filed text whole. Declarations read: 0. Targets read: 15 sections (1.1–5.15), every clause, route, comparison and Check. Checks tested: 31 Checks and 3 convention witnesses, all true.
- `Suggested.lean`: no declaration, no `sorry`, no `set_option`, no `lemma`, no padding. Headlines of the README: the twelve laws at a state with the empty state (5.15), soundness under every supply (3.10), the reverse estimate (4.13(f)(ii), ready form 4.13(b)), the triangle (4.13(c)). Each is named in the module docstring with the carriers it lacks. The pinned Mathlib and Tau Ceti have no expedition, trampoline or palette (searched by object), so none is statable and nothing stands in for one. No Lean was run; with no declaration there is no elaborated signature to compare.
- Pins: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean) exist as the contract describes them.
- Locators verified: OAI26TSF 8 opened again (Theorem 9.9, OAI26TSF line 11824, printed p. 238; "Realizing expressions on the chosen inputs", line 11939, and Definition 9.16 with the capacity requirement, lines 11953–11959, p. 240; "Linearity and repeated translation", items (1)–(3) with the reverse estimate as a requirement, lines 11960–11983, pp. 240–241; the score bound, line 11984, p. 241; Definitions 9.21, 9.23 and 9.24, lines 12263, 12333, 12391, pp. 246, 248, 249). Tao10 2 (Theorem 1.10 with (16), Tao10 lines 218–221, printed p. 5; the entropy form, lines 374–379, p. 8). OAI26lib: 31 of the 40 files named on the Locators lines opened at commit 25d68c0. Read for their statements, and compared hypothesis by hypothesis in the table above: IPC/Deal, Cut, Draft, Receipt, Stock, Value, Wire, Stationary, Spectate, Through, Reverse, Triangle, Diagonal and LEX/Thaw, Trampoline. Searched for the declaration names only: IPC/Cargo, Stage, Sides, Orbit, Opens, Redeem, Honor, Mist, Machine, Symmetry, Observe, Entropy, Core, Reflect and LEX/Relabel, Bounce. Every declaration name the Locators lines give for these 31 files was found in its file (312 name occurrences, none missing).
- Sibling citations checked: 118 needs-line citations (table above); the clause letters of the prose; EntropyAndSourceCoding §1.1 on main and the section its Layer 1 gains at the open head of PressureLawsAndTaggedPacketsPartV; the homonyms of the Conventions at the open heads of PressureLawsAndTaggedPacketsPartIV (§2.2), PartV, PartXI and PartXII; the Boundaries' ActivationOfProjectedProducts §4.15; the Summary's three end-goal roadmaps (one on main, two in the merge order).
- Ownership: nothing this roadmap owns is stated on main or at an open head (searched for expedition, trampoline, relabelled trace, thawing, stage of tickets); SimultaneousFeasibilityOfPricesPartII and the design of SimultaneousFeasibilityOfPrices both leave expeditions, stages and readiness to this roadmap. `additions.json` is empty, the README has no gap, and the pull request changes only the package folder and its reports.
- Policy: no pull-request number, process word, machine path or line number of a source or library file in the README or the Lean file; every section has a needs line, a locator line and a status.
- Filed text: 15 sections compared (and the scope and conventions paragraphs); departures: none. §14(e) of board issue 41542 reads "for a port t without source, hero flag h", the flag being the port's; the head says this explicitly, as the round-1 finding asked. Beyond the filed text and checked above: 4.13(f), 5.15(c), the sentence that 4.13(c) needs nothing of D, the Tao10 comparison, the Checks, and the needs entries added in round 1.

Source independence: 15 passages compared with 3 sources (the docstrings of nine library declarations in IPC/Cut, Deal, Draft, Value, Wire, Stationary and LEX/Trampoline beside 1.3, 4.11, 4.12, 5.14 and 5.15; four passages of OAI26TSF pp. 240–241 beside the comparison lines of 2.6; two of Tao10, pp. 5 and 8, beside the Classification of 4.13), none shared beyond five consecutive words and formulas; largest share OAI26lib, 40 files named on 15 Locators lines against 12 locators of OAI26TSF and 1 of Tao10; contents compared with OAI26lib (a folder of modules without a table of contents): independent, one file feeding up to three sections and 4.12 drawing on nine, the order of the layers being forced by the needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 3.10 → 3.9, 4.11 → 3.10, 4.12 → 4.11, 5.14 → 4.12, 5.15 → 5.14.

Research link: The README and OAI26TSF: readiness and the twelve laws are the hypotheses and wallet laws behind Theorem 9.9 ("Simultaneous feasibility") of the OpenAI manuscript (2026), used by that collection's formal proofs on Ш and on ranks; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, whose files carry 3.10, 4.13(b), (c) and 5.15 (opened at commit 25d68c0); 4.13(f) restates the library's ready form with two parameters. Field: mathematics. No source author matches the pull request's. Tao10 (Combin. Probab. Comput. 19, 2010, venue from the manifest) is compared only.

## Not verifiable

- The two base roadmaps have no accepted text. I read their designs as last submitted to the board; a later repair of either can move a section id or a clause letter this README cites.
- Whether a ready expedition exists is not a statement of this roadmap (the Boundaries give the instance to SimultaneousArithmeticRealizationPartV, which has a filed text only), so I could not test the twelve laws for vacuity on an instance; the empty state of 5.15(c) exists for every expedition.
- Nine of the 40 library files named on the Locators lines were not opened this round (IPC/Expedition, which round 1 read whole, and IPC/TestCast, Box, Draw, Beam, Fresh, Play, Split, Mask), and sixteen were searched for names only (listed above); their sections were recomputed from the README's definitions and the base designs. The library was read as text; nothing was built.
- lean/OAI/NumberTheory/RankCircuits/DeskTheory/API.lean (the weight of 2.6(1)) was not opened this round.
- The venue of Tao10 was taken from the manifest, not from the publisher's page.

## Source issues

- none

## For the human reviewers

- Order: ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited by 106 of the 118 needs items, are board designs, in neither the merge order nor the roadmap repository; this roadmap stands at line 547 of the merge order and belongs after both.
- Ownership: SimultaneousFeasibilityOfPricesPartII (open, later in the merge order) restates the base's wallets and twelve laws as its own Layer 0; this README cites them as SimultaneousFeasibilityOfPrices §§3.11–3.12.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled (filed text); the README restates the library's definitions in prose and lists its file and declaration names; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8537b63b4a6b777ec96d3a0c9b91f4ce3f50a762", "job": "RT-SimultaneousFeasibilityOfPricesPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
