<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44916#issuecomment-8047855730 -->
Red team round 1 pass a (claude) of 3dedf3c

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for one headline no decision covers: the reverse estimate for every working machine (4.13(f)) is written here; OAI26lib (openai/math, unrefereed) carries only its ready form (IPC/Reverse.lean) and no refereed source states it. The other three headlines and all central notions are carried by OAI26lib (maintainers' decision 1). Field: mathematics. Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 3 sources (the docstrings and field comments of the eleven library files against 1.3, 2.4–2.7, 3.8, 5.14; OAI26TSF pp. 240–242, 246, 248, 249 against the comparison lines of 2.6, 2.7, 3.8, 4.13; Tao10 p. 5 and p. 8 against the Classification), none shared beyond formulas and forced terms; largest share OAI26lib, 55 of about 90 locators; contents compared with OAI26lib's list of files as the manifest gives it: independent (six files feed two or three sections each, 4.12 draws on nine; the order is forced by the needs lines 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 4.12 → 5.14 → 5.15). The folder's own listing was not read.

**Research link:** The twelve laws feed the family's counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; 4.13(c) is the price counterpart of Ruzsa's triangle inequality in entropy form (Tao, 2010). Rests on the README (Summary, 2.6, 4.13) and on OAI26TSF pp. 238–248, Tao10 p. 5.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Clause 5.14(e) lets the hero flag of a mint be chosen freely, and for the wrong flag no mint exists

   In 5.14(e) (README line 541) the clause reads "for a port t without source, a hero flag h and 0 < n ≤ stock(give, key t), the wallet of S mints n copies at t with flag h". As worded, t, h and n are three independent data, so an implementer states it for every h. But a mint, in the section the clause cites (SimultaneousFeasibilityOfPrices §3.11(c), read in that roadmap's board design), is "the port t has no source and the given hero flag, shelf(t) = 0 before and at least n after": the flag is a property of t's stamp, not a parameter. Instance: t a port without source whose stamp is not a hero, give one ticket at the key of t, n = 1, h = hero. Every hypothesis of the clause holds and Mint(w, w′, t, hero, 1) fails on its second condition. The formal library has the hypothesis: IPC/Deal.lean, `mint`, takes `t.stamp.hero = hero` beside `t.stamp.source = none`. The filed text (§14(e), board issue 41542) writes "a port t without source, hero flag h", which reads as a port with that flag; the article added in the rewording changed the quantifier. Smallest repair: "for a port t without source whose hero flag is h, and 0 < n ≤ stock(give, key t), …". On the instance above the repaired clause has a false hypothesis and says nothing, as it should; for h = not hero it gives the mint.

**Summary.** Possibly out of scope: the headline 4.13(f), the reverse estimate for every working machine, is the roadmap's own generalisation, in neither formal development nor any refereed source. One finding (R01, a clause of 5.14(e) that is false as worded); two small corrections and two format notes, none blocking. Every statement I could set beside the formal library (eleven of its forty files) agrees with it; the two base roadmaps exist only as board designs, which I read by hand.

## C01 — The Check "The ink of composed receipts" calls its bound the ink clause of the move, which is a weaker bound

The Check of 5.14 (line 562) ends "… = w.ink + blanks(l ⊔ m), the ink clause of the move in (f)". The move of SimultaneousFeasibilityOfPrices §3.11(c) asks ink′ ≤ ink + size(l ⊔ m); the bound with blanks is the extra clause of a receipt (5.14, definitions), and (f) concludes a move, not a receipt. The computation is right and gives more than the move needs, since blanks ≤ size (the library's `blanks_le`, IPC/Receipt.lean); only the label is off. Would read true as "…, which is at most w.ink + size(l ⊔ m), the ink clause of the move in (f)".

## C02 — The comparison in 4.13 points to a section that no tree on main has, added by a roadmap that merges later

The Classification of 4.13 (line 493), the scope paragraph (line 636) and the "Compared only" entry (line 680) cite the section *Entropy of products of independent labels in groups* of EntropyAndSourceCoding. EntropyAndSourceCoding on main has Layer 1 sections 1.1–1.3 only; the section exists at the open head of PressureLawsAndTaggedPacketsPartV (there as §1.4, with the particular case H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹) for Y independent of (X, Z), as the README says), and that roadmap stands after this one in the merge order. The citation is for comparison only, carries no route, and the filed text has it (§13, board issue 41542), so it stays; but a reader on main finds no such section until the later roadmap merges. The README already says who adds it; it would help to say also that it is not on main yet, the comparison resting meanwhile on Tao10 alone, which states the same inequality for independent X, Y, Z.

## N01 — The citations of the two base roadmaps carry no section sign, so the section check's clean result does not cover them

All 212 citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices on the fifteen needs lines and in the five Dependencies paragraphs read `ActivationOfProjectedProducts 3.8`, not `ActivationOfProjectedProducts §3.8`. With the sign restored on a copy of the README, the section check answers "no roadmap has that name" for each of the 212; without it, it reports nothing about them. So "0 findings" is a statement about the two citations of the PressureLaws roadmaps only. I checked the 106 needs-line citations of the bases by hand instead (table below). Put the sign back when the bases have a text in the roadmap repository, as the package's own report says.

## N02 — Three needs lines omit sections their statements use directly

4.11 and 4.12 use readiness (2.6: "If D is ready", "S Model T") and 4.12 and 5.14 use spent, fresh lots and labels (2.5), but their needs lines list neither; both are reached through 3.8. One line each: add §2.5 and §2.6 where used.

## Supplier citations of the needs lines

"Board design only" means: the roadmap is neither on main, nor in an open pull request of the roadmap repository, nor in the merge order; I read its design README in the history of the board repository (ActivationOfProjectedProducts as first submitted, SimultaneousFeasibilityOfPrices after its second repair; both reviews ask for changes, so ids and clause letters can still move). The two PressureLaws roadmaps were read at their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 1.1 | ActivationOfProjectedProducts 2.5 | in no tree: board design only | yes | leads, taxes, the extended increment |
| 1.1 | ActivationOfProjectedProducts 3.6 | in no tree: board design only | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.1 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.1 | ActivationOfProjectedProducts 4.10 | in no tree: board design only | yes | ready pairs, steps, gap and gain (b), the secant bound and publication (d) |
| 1.1 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.1 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 1.2 | ActivationOfProjectedProducts 3.6 | in no tree: board design only | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.2 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.2 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.2 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.2 | ActivationOfProjectedProducts 4.10 | in no tree: board design only | yes | ready pairs, steps, gap and gain (b), the secant bound and publication (d) |
| 1.2 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 1.3 | ActivationOfProjectedProducts 2.3 | in no tree: board design only | yes | (d): the stitched class and the stitch inequality |
| 1.3 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.3 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 1.3 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 1.3 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 1.3 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 1.3 | ActivationOfProjectedProducts 5.13 | in no tree: board design only | yes | (c): a fresh seat at depth t adds t·rate |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.4 | ActivationOfProjectedProducts 1.2 | in no tree: board design only | yes | charts, rate(d) = e(d)·D/Z, ht(root) = ht(station)/Z |
| 2.4 | ActivationOfProjectedProducts 3.6 | in no tree: board design only | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.4 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 2.4 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.4 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 2.4 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.4 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.4 | SimultaneousFeasibilityOfPrices 1.1 | in no tree: board design only | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.5 | ActivationOfProjectedProducts 1.1 | in no tree: board design only | yes | environments with a number field, units D and Z, roots, the symbol space |
| 2.5 | ActivationOfProjectedProducts 2.3 | in no tree: board design only | yes | (d): the stitched class and the stitch inequality |
| 2.5 | ActivationOfProjectedProducts 3.6 | in no tree: board design only | yes | (b): rows, traces, start(s), τ + s, bills |
| 2.5 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.5 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.5 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.5 | SimultaneousFeasibilityOfPrices 1.1 | in no tree: board design only | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables |
| 2.5 | SimultaneousFeasibilityOfPrices 1.4 | in no tree: board design only | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 2.5 | SimultaneousFeasibilityOfPrices 1.5 | in no tree: board design only | yes | the scale, H, dust, fee |
| 2.5 | SimultaneousFeasibilityOfPrices 1.6 | in no tree: board design only | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 2.6 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 2.6 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 2.6 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | in no tree: board design only | yes | the scale, H, dust, fee |
| 2.6 | SimultaneousFeasibilityOfPrices 1.6 | in no tree: board design only | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 2.7 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 2.7 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | in no tree: board design only | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables |
| 2.7 | SimultaneousFeasibilityOfPrices 1.2 | in no tree: board design only | yes | (c): the token catalog and offer |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | in no tree: board design only | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 2.7 | SimultaneousFeasibilityOfPrices 1.5 | in no tree: board design only | yes | the scale, H, dust, fee |
| 2.7 | SimultaneousFeasibilityOfPrices 1.7 | in no tree: board design only | yes | menus, fits, extras; Prices with the convex hull (c) |
| 3.8 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 3.8 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 3.8 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 3.8 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 3.8 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | in no tree: board design only | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | in no tree: board design only | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 3.8 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 3.9 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 3.9 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 3.9 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 3.9 | ActivationOfProjectedProducts 4.10 | in no tree: board design only | yes | ready pairs, steps, gap and gain (b), the secant bound and publication (d) |
| 3.9 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 3.9 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.9 | ActivationOfProjectedProducts 5.13 | in no tree: board design only | yes | (c): a fresh seat at depth t adds t·rate |
| 3.9 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 3.10 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 3.10 | ActivationOfProjectedProducts 5.13 | in no tree: board design only | yes | (c): a fresh seat at depth t adds t·rate |
| 3.10 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 4.11 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 4.11 | SimultaneousFeasibilityOfPrices 2.9 | in no tree: board design only | yes | (a): reindexings preserve bags of slots |
| 4.11 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 4.12 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 4.12 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 4.12 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 4.12 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 4.12 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 4.12 | SimultaneousFeasibilityOfPrices 1.1 | in no tree: board design only | yes | grids, shapes, labels, Hom, vol; contexts and reveals; clocks, queries, tables |
| 4.12 | SimultaneousFeasibilityOfPrices 1.3 | in no tree: board design only | yes | reindexings, Invariant, LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices 1.4 | in no tree: board design only | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 4.12 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head, §1.6 | yes | reads, tests, determines, Can, ≤, pull-backs |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 4.13 | ActivationOfProjectedProducts 2.3 | in no tree: board design only | yes | (d): the stitched class and the stitch inequality |
| 4.13 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 4.13 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 4.13 | ActivationOfProjectedProducts 5.13 | in no tree: board design only | yes | (c): a fresh seat at depth t adds t·rate |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head, §1.1 | yes | (o): transitivity, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d, constants |
| 5.14 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 5.14 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 5.14 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 5.14 | ActivationOfProjectedProducts 4.10 | in no tree: board design only | yes | ready pairs, steps, gap and gain (b), the secant bound and publication (d) |
| 5.14 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 5.14 | ActivationOfProjectedProducts 5.12 | in no tree: board design only | yes | permutations and their action (a), image charts (b), codes, seats, batches (c), extension off a finite set (d) |
| 5.14 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 5.15 | ActivationOfProjectedProducts 2.3 | in no tree: board design only | yes | (d): the stitched class and the stitch inequality |
| 5.15 | ActivationOfProjectedProducts 3.7 | in no tree: board design only | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 5.15 | ActivationOfProjectedProducts 3.8 | in no tree: board design only | yes | bids with the stitch rule (a), appending (c), knowledge and liveness (d), validity (e) |
| 5.15 | ActivationOfProjectedProducts 4.9 | in no tree: board design only | yes | (b) values of ρ(s, d), (c) knowledge of based tests, (d) independent parts and spectators |
| 5.15 | ActivationOfProjectedProducts 4.11 | in no tree: board design only | yes | H at a foot: bids (a), furnishing (b), comparison, constants and subadditivity (c), independent parts (d) |
| 5.15 | SimultaneousFeasibilityOfPrices 1.21 | in no tree: board design only | yes | stitching on the symbols of a context, with pull-backs |
| 5.15 | SimultaneousFeasibilityOfPrices 1.3 | in no tree: board design only | yes | reindexings, Invariant, LocalCore |
| 5.15 | SimultaneousFeasibilityOfPrices 1.4 | in no tree: board design only | yes | blocks (a), bundles (b), full, diff, proj, minusK, minusI (c) |
| 5.15 | SimultaneousFeasibilityOfPrices 1.5 | in no tree: board design only | yes | the scale, H, dust, fee |
| 5.15 | SimultaneousFeasibilityOfPrices 1.6 | in no tree: board design only | yes | rolls, coupons with S and products (b), palettes with rate, cost, accept (c) |
| 5.15 | SimultaneousFeasibilityOfPrices 2.9 | in no tree: board design only | yes | (a): reindexings preserve bags of slots |
| 5.15 | SimultaneousFeasibilityOfPrices 3.11 | in no tree: board design only | yes | stamps, ports, W, suppliers and native ports, wrate, werr, toll, needs, Has, Move, Mint, warm-ups, quotes |
| 5.15 | SimultaneousFeasibilityOfPrices 3.12 | in no tree: board design only | yes | (d) the twelve laws, (e) the wallet bank |

## The adversarial pass

`Suggested.lean` declares nothing, so the table of declarations is empty (context: one `namespace`, no `variable`, no instance). Rows are the README's statements and Checks; "lib" marks a comparison with the formal library's text.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, action of π | 3-cycle r ↦ r′ ↦ r″ | π·start{r} = start{r′}; r∘π = r′; r∘π⁻¹ = r″, not supported on {r′} | as stated | none |
| Conventions, entropy of a root | start{r}, e(r) = log 2 | value of r@0 + r@1 = e(r) = 0.693147 | as stated | none |
| Conventions, depth −1 | start{y} | p(y@(−1)) = (−1)·e(y) | as stated | none |
| Conventions, scale | G ≥ L³² ≥ l¹⁰²⁴ ≥ 10⁶¹⁴⁴ | > 7; dust = 1/H ≤ fee(u) for u ≥ 0; M ≥ 1 so M ≤ M^(J⁴) | as stated | none |
| 1.1(a)–(d) | π = 1; transposition inside s; π moving a root out of s | start(s); start(s) though r, r′ move; start(πs) ≠ start(s) | Checks true | none |
| 1.1(a), step | charge p_τ(A + B@0) under π | p_(π·τ)(π*A + π*B@0) = same by (b) | consistent | none |
| 1.2(b) | step of start{r} at (r@1, 0), e(r) = log 2 | left 0 (r@1 appended to 0 at fee 0, and H ≥ 0); right 0.693147 | strict; converse false | none |
| 1.3(a) first stitch | reads of L and R | f: m ≤ m + 0; z: 1 ≤ 0 + 1; x + z: 1 ≤ 1 + 0; y_z: 2 + b ≤ (1 + b) + 1; x@1 ≤ (x + z)@1 + z@1 | bid u + c + ε + v + ε | none |
| 1.3(b) | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 + (−1.0) = 2.7 = 2 + 1 + 0.3 − 0.6; with H ≥ c − ℓ: err = ℓ + 3ε | as stated; lib: Trampoline, Bounce (LEX/Trampoline.lean) agree clause by clause, down at −(1 + b) and f@(−m) | none |
| 1.3(b), m = 0, b = 0 | the case 4.13 uses | p_τ(A + x@1) ≤ p_(τ+f)(A + x + f + y@1) + ℓ + 3ε | as used in 4.13(f)(ii) | none |
| 2.4, T ≡ 0 | Active(α, c) | H(z + f; 0) = 0, so vol α ≤ c | fails for c < vol α | none |
| 2.4, T = id | Forward at t = 0, b = 1, x = z | bid delay·rate(fuel) + c against value vol α + delay·rate(fuel) | fails for c < vol α; at vol α = 1, dust < 1 and fee(1) < 1 exclude both | none |
| 2.4 (1)–(11), Forward, Active | lib: IPC/Machine.lean | typed_pi, typed_map, capacity (s ≤ t, fee (t − s)·vol), dummy_rate, dummy_ht, dummy_typed, fuel_ht, translate, symmetry (every π), known, linearity; fee (|t| + |b|)·c; distinct roots | one to one | none |
| 2.5, Pay at the empty product | x constant, no noise, S = 0, c = 0 | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | ⇔ spent(τ) ≥ 0 | none |
| 2.5, 2.7 | lib: OAI26lib lines 22–70, 109–142 | place an embedding with ports equal; spent; Pay with disjoint roots; Reads; Quote fresh (cold: G@0 = G, good y + G, bound −e(y) + H·leak) and realization | agree | none |
| 2.6 (1)–(16) | lib: OAI26lib lines 72–106 | sixteen fields in the README's order; (7) is `E.ht (raw s) ≤ cost s` with `E.ht d` = height/Z (LEX/Seat.lean, `ht`) | agree, the /Z included | none |
| 2.6, scale Check | err = 0.1, fee = 0.01; vol = 0 | 0.37 ≤ 0.77 ≤ G·0.11; fee(0) + 6·dust = 7·dust | true | none |
| 2.7, cold bound | τ = start{y}, G = 0 | −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | true under (6) | none |
| 3.8, definitions | lib: IPC/Stage.lean | owned (key at a non-native port; aux never), buy (serial 0, location the seat's root), Supply, plus (ink + #a), Symmetric, Linear (|t| ≤ 1), Absorbs, Sound (distinct tickets, non-hero port, leak clause), State | agree | none |
| 3.8, empty stage | (start{y}, ∅, 0), any D | foot y@0 good; −e(y) ≤ −e(y) + 0·leak | a state without readiness; lib: `empty_state` takes no `Ready` | none |
| 3.9(a), reflexivity | supply ∅ | S.plus(∅) = (τ + ∅, box, ink + 0) = S | true | none |
| 3.9(a), availability | one ticket at a non-native t, two copies asked; n copies of a supplier slot | needs 2 > stock 1, fresh tickets are at native ports; no condition at native ports | both directions hold; lib: `Enough`, `Enough.draw`, `Opens.enough` (IPC/Stock.lean) | none |
| 3.9(c) | S = (start{y}, ∅, 0), one fresh ticket | p(y + issue_s(x)) = p(y@0) = 0 | true though rate(s) > 0 | none |
| 3.10, fresh linearity | t = 1, −1, 1/2, 2; rate r | t·r + |t|·dust against t·r + dust: equal, equal, slack dust/2, excess dust | |t| ≤ 1 needed by the route | none |
| 4.11, coherence | w = #T.box, empty lot | n at S.plus(∅), n + 1 at S.plus({x}) | (c) fails without coherence | none |
| 4.11, junk value | the twelve laws of the base design read one by one | rate, cap, diag, noop, core, cash, honors read available contexts only; invariant reads 0 ≤ 0 or 0 = 0 (same bag) | Check true | none |
| 4.12, noop | starts 0, test 0 | base(box x) + tray(box x) = foot; value 0 at depth 0 | true | none |
| 4.13(c) | start{root w}, rate log 2, A = 0, z = w; (x, x′) = (0, w) and (0, 0) | first: left 0.693147, right 0.693147 + 0 − 0.693147 = 0, and w is not live at 0 (else 0.693147 ≤ 0); second: 0 ≤ 0.693147 | "live at A" needed; route rechecked stitch by stitch (1 ≤ 1 + 0, 0 ≤ 1 − 1); lib: `triangle` (IPC/Triangle.lean) has exactly A@0 = A, G = A + z, good G, x, y live at A, and no hypothesis on D | none |
| 4.13(f)(i) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), |b| ≤ 1 | fees (1 + |b|)φ, φ, (1 + |b|)φ, each ≤ 2φ iff φ ≥ 0; down reads f at delay·(−b) = −m | a trampoline with c = vol α, ℓ = ψ, ε = 2φ | none |
| 4.13(f)(ii)–(iv) | b = 0; φ = dust, ψ = fee(vol α); vol α = 0 | err = ψ + 6φ; fee + 6·dust ≤ 7·fee; 7·dust = 7·dust | (b), (d) follow; lib: `Ready.reverse`, `Ready.reverse_diff` state the ready forms with 7·fee(vol α) | none |
| 5.14, definitions | lib: IPC/Cut.lean, IPC/Deal.lean, IPC/Receipt.lean | Feasible (nine clauses), Sound (linear, absorb, stable, swaps), Deal (draft, take = box x, sound), Receipt (move and ink ≤ ink + blanks) | agree; the library's swaps asks distinct tickets, and for equal ones the identity serves | none |
| 5.14(e), mint | t not a hero, no source, one give ticket at key t, n = 1, h = hero | source none: yes; flag of t = h: no; so no mint | false as worded | R01 |
| 5.14(f) | shelves at k = t and k ≠ t; spent; cold | k = t: shelf_w(t) = 0 by the mint; toll(t) = 0; Has_u(t ⊔ m ⊔ n) needs 1 ≤ shelf_u(t), the mint of one copy | a move by l ⊔ m | none |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = tape = foot; charge 0; gap(s∗foot) = gap(foot) = 0; spent unchanged | true | none |
| 5.14, ink Check | blanks(t) = 0 | w.ink + blanks(l) + blanks(m) | true; mislabelled | C01 |
| 5.15, diag | rate 1, err 0.1, fee 0.01; A = base({x₂}), z = x₂ | A + z = foot; p(slide(x₂, −1)) ≤ −1 + 0.1; 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77 | matches the law (three copies available, non-hero, vol ≤ M) | none |
| 5.15, rate, cap, spent, honors | block (σ, start t, no test); ticket x; empty coupon list; cold v | slide(x, t); H(foot; x) ≤ vol by 2.4(3); 0 ≤ spent; ink ≤ H is used at the cold mode only, where T = S | supported | none |
| 5.15(a)–(c) | lib: IPC/Stationary.lean | `Stage.State.sound` (twelve fields, from `Ready`), `empty_state` (no `Ready`), `Ready.start` (ink 0, spent 0 by y_ht) | agree | none |
| 4.13, comparison with the realization roadmap | X = −x, X′ = y in (c), τ = start(s ∪ t), A = ρ(t, 0) | H(x + y) ≤ H(z + x) + H(z − y) + p(ρ(t, 0) + z@(−1)), the last −Σ_(r∈s) e(r) | the stated instance, by that roadmap's filed §1(e) | none |

## Automatic checks

The dependency check:

    depcheck: 122 roadmaps, 553 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against 6e450ba1bd84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both are silent on the two base roadmaps (N01).

## Verified sound

- Declarations read: 0 (the Lean file is a module docstring, one import and an empty namespace; no `sorry`, no `set_option`, no `lemma`). Its docstring names the four headlines and the missing carriers of each. I searched the pinned Tau Ceti for an expedition, a trampoline and a trace with prices: none; no headline is statable at the pins, and nothing in the file is padding.
- Headlines: the twelve laws at a state with the empty state (5.15), soundness under every supply (3.10), the reverse estimate (4.13(f)(ii), ready form 4.13(b)), the triangle (4.13(c)). Each is named in the docstring as not statable.
- Targets read: 15 sections (1.1–5.15), every clause, route, Check and comparison; 33 Checks and convention witnesses recomputed, all true (one mislabelled, C01).
- Locators verified: OAI26TSF 12 of 12 (Theorem 9.9, OAI26TSF line 11824, printed p. 238; Q7, line 11889, p. 239; the hypotheses, "Realizing expressions", Definition 9.16 with the capacity requirement, lines 11918–11959, p. 240; "Linearity and repeated translation" with items (1)–(3) and the reverse estimate as a requirement, lines 11960–11983, pp. 240–241; the score bound, line 11984, p. 241; the paragraph on Q7, lines 12017–12030, p. 242; Definitions 9.21, 9.23 with the triangle inequality, 9.24, lines 12263, 12333–12342, 12391, pp. 246, 248, 249). Tao10 2 of 2 (Theorem 1.10, (16), Tao10 lines 218–221, printed p. 5; the entropy form at the head of its proof, lines 374–382, pp. 8–9). OAI26lib: 11 of the 40 files named, every declaration name the Locators lines give for them found (IPC: Expedition, Machine, Stage, Stock, Triangle, Reverse, Stationary, Cut, Deal, Receipt; LEX: Trampoline), and LEX/Seat.lean for the height of a seat's root.
- Sibling citations checked: 118 needs-line citations (table above), each cited section opened and its clause letters matched to the use; the prose citations with clause letters of the Conventions, the routes and the contract list against the same texts; EntropyAndSourceCoding §1.1 on main; the addition by PressureLawsAndTaggedPacketsPartV at its open head (C02); the triangle of the realization roadmap in its filed text.
- Library declarations at the pin: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean; finite α, injective f, g, a permutation σ with σ(f a) = g a, as the contract says) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean).
- Ownership: nothing this roadmap owns is stated by a roadmap on main or at an open head (searched for expedition, trampoline, relabelled trace, thaw); SimultaneousFeasibilityOfPricesPartII leaves expeditions, stages and readiness to this roadmap. The change touches only the package folder and its report.
- Filed text: 15 sections and the scope and conventions paragraphs of board issue 41542 compared; departures: R01. The rest is carried with its hypotheses, constants and statuses; 4.13(f), 5.15(c), the sentence that 4.13(c) needs nothing of D, and the added needs entries are additions, each recomputed above.

Source independence: 24 passages compared with 3 sources (the docstrings and field comments of the eleven library files against 1.3, 2.4–2.7, 3.8, 5.14; OAI26TSF pp. 240–242, 246, 248, 249 against the comparison lines of 2.6, 2.7, 3.8, 4.13; Tao10 p. 5 and p. 8 against the Classification), none shared beyond formulas and forced terms; largest share OAI26lib, 55 of about 90 locators; contents compared with OAI26lib's list of files as the manifest gives it: independent (six files feed two or three sections each, 4.12 draws on nine; the order is forced by the needs lines 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 4.12 → 5.14 → 5.15). The folder's own listing was not read.

Research link: The twelve laws feed the family's counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups; 4.13(c) is the price counterpart of Ruzsa's triangle inequality in entropy form (Tao, 2010). Rests on the README (Summary, 2.6, 4.13) and on OAI26TSF pp. 238–248, Tao10 p. 5.

Scope: POSSIBLY OUT OF SCOPE — The published-mathematics test fails for one headline no decision covers: the reverse estimate for every working machine (4.13(f)) is written here; OAI26lib (openai/math, unrefereed) carries only its ready form (IPC/Reverse.lean) and no refereed source states it. The other three headlines and all central notions are carried by OAI26lib (maintainers' decision 1). Field: mathematics. Tao10 verified: Combin. Probab. Comput. 19 (2010). No cited author matches the pull request's author.

## Not verifiable

- The two base roadmaps have no accepted text. I read their designs as last submitted to the board; a later repair of either can renumber a section or a clause letter that this README cites.
- 29 of the 40 library files named in the Locators lines were not opened (among them LEX/Relabel, Thaw, Bounce and IPC/Opens, Spectate, Cargo, Symmetry, Orbit, Value, Observe, Beam, Wire, Entropy, Mist, Split, Diagonal, Through, Reflect, Sides, Draft, Honor, Mask); their sections were recomputed from the README's definitions and the base designs.
- "Proved in the collection's Lean development" was checked by reading declarations with proof terms as text; nothing was built.
- lean/OAI/NumberTheory/RankCircuits/DeskTheory/API.lean (the weight of 2.6(1)) and the core file of Hilbert's choice were not opened.
- The consumer sentences on SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartII and PartV rest on those roadmaps' filed texts, which have no design yet.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.13(f), a Summary headline, generalises the library's `Ready.reverse` from (dust, fee(vol α)) to arbitrary (φ ≥ 0, ψ); it is proved by the route written in the README and stated in no source (README lines 10, 475–479, 499).
- **Order.** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited 212 times, are board designs whose reviews ask for changes; neither is in the merge order or the roadmap repository. This roadmap belongs after both (README needs lines; N01).
- **Licence.** openai/math is Apache-2.0 with the copyright placeholder unfilled; the README restates the library's definitions in prose and lists its declaration names in the Locators lines (sources manifest, OAI26lib).
- **Not tested.** OAI26lib has the largest share of the locators; 11 of its 40 named files were read, and its folder listing was not, so wording and arrangement were compared with those 11 and the manifest's list only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dedf3ccce7fd19e56a2e559587a819733a47991", "job": "RT-SimultaneousFeasibilityOfPricesPartIII~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
