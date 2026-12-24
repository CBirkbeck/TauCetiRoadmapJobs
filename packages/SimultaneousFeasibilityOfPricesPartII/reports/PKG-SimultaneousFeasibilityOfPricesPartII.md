# Package report: PKG-SimultaneousFeasibilityOfPricesPartII

Deliverables:
- `packages/SimultaneousFeasibilityOfPricesPartII/README.md`;
- `packages/SimultaneousFeasibilityOfPricesPartII/Suggested.lean`;
- `packages/SimultaneousFeasibilityOfPricesPartII/metadata.toml` (`topic = "math.NT"`, `core = true`);
- `packages/SimultaneousFeasibilityOfPricesPartII/sources.toml`;
- `packages/SimultaneousFeasibilityOfPricesPartII/additions.json`: one addition (`alternatives-for-convex-sets`, ConvexAnalysisAndDuality §1.5) and nineteen records of sections of this roadmap (the sections of Layer 0, supplier SimultaneousFeasibilityOfPricesPartII, no unit file);
- `packages/SimultaneousFeasibilityOfPricesPartII/additions/alternatives-for-convex-sets.md`, the unit for ConvexAnalysisAndDuality (no `.lean`: see below);
- this report.

`design/plan.json` is unchanged: its `gaps` list is empty, so there was no entry to realise or remove. The statements written below were found missing at the package stage and are written as the brief says for such statements, with no new `gaps` entry.

## Repair of the section check: the vocabulary of the base part moved down

The worker's check refused the package for `section-needs=86`: every `*Needs:*` citation of SimultaneousFeasibilityOfPrices was `UNRESOLVED … no roadmap has that name`. That roadmap is not on main, not in an open roadmap pull request and not in `merge-order/ORDER.txt`; on the board it is a design under repair. It is therefore not a supplier this roadmap may consume.

The brief settles this case twice over: a notion needed from a roadmap that is not an available supplier moves down and is stated here, and a filed citation that the section check refuses is recorded as a supplier gap, that is, stated in this roadmap in a section of its own with a sentence saying in which roadmap and layer it belongs (its owner being neither on main nor in a pull request). So:

- **Layer 0** (new, before Layer 1) states everything Layers 1–5 use of SimultaneousFeasibilityOfPrices, together with what those statements themselves rest on. Its sections are 0.N, N being the family number of the base part's section (§§1–7, 8–10, 11–12, 14–15, 17, 18–20), with the stitching of tests as 0.21, and with the same clause letters, so that every clause citation of Layers 1–5 changed only its prefix (`SimultaneousFeasibilityOfPrices §3.11(d)` became `§0.11(d)`; 132 citations, mapped mechanically and then read). Each section opens with "This section belongs in SimultaneousFeasibilityOfPrices, Layer k".
- **Not moved down:** the base part's 3.13 (it recalls the inventory theorem, which is 5.17(e) here), the counting of slots by colour of its 1.1(b), (f), its comparisons with PressureLawsAndTaggedPackets §1.7 and with Shannon entropy, and its OAI26TSF comparisons: nothing here uses them.
- **The separation behind the threat of an unsolved book** (the base part's 4.16) is general convex analysis. It is written as a supplier addition, ConvexAnalysisAndDuality §1.5 *Alternatives for convex sets*, at the end of that roadmap's Layer 1 (on main; 1.4 is its last unit and its README mentions no 1.5), and 0.17 cites it.
- Needs lines, Dependencies paragraphs, the Conventions (Numbering; "Layer 0 and the base part"; new bullets Tests and Junk values and signs; Reading the library), the Summary's neighbour paragraph and guide, Scope and ownership, Exact supplier contracts and References follow. The "Comparison with the manuscript" no longer points at the base part's 3.13.

The dependency check now has the edges to PressureLawsAndTaggedPackets (§1.6), PressureLawsAndTaggedPacketsPartIV (§1.1), both earlier in the merge order, and to ConvexAnalysisAndDuality (on main); 0 problems. The section check gives 0 findings.

**For the maintainer.** The base part's design plans the same objects as its own. When it advances, it should cite Layer 0 of this roadmap (which is earlier in the merge order) rather than restate it, or the board moves the ownership back to it before either reaches main; and it plans the same addition to ConvexAnalysisAndDuality (its expected §1.5): the second to merge renumbers its addition and its citations.

## Headline theorems

| Headline | README | At the pins | Lean name, or what it lacks |
| --- | --- | --- | --- |
| The inventory theorem: for every palette, extra and wallet bank, the contract holds | 5.17(e) | not statable | Palettes (scale, catalogs of shapes and tokens, clock, rolls, coupons), tables on queries with Blanket/Prices/Cut/Adds, extras, tickets and the contract (README 0.1–0.7); wallets with the twelve laws and wallet banks (0.11–0.12). Queries carry tests in the sense of PressureLawsAndTaggedPackets §1.6, which neither Mathlib nor Tau Ceti has, and the chain of definitions above them is long. |
| Seals: every wallet bank has a seal for every book | 2.7(e) | not statable | Besides wallet banks: masks, books and atoms (0.11, 0.14, 0.15), and the states and forward balls built on them (1.2). |
| Seal against threat | 5.17(d) | not statable | Besides seals: plays and threats (0.17). |
| Doubling schedules: every play has a schedule | 4.12(f) | not statable | Tokens and the plays of a book with their pools and bulk (0.2, 0.14, 0.17). |
| Reduction to books: if every book is solved, the contract holds | 0.14(d) (moved down) | not statable | The contract (0.7) and books with Quoted and Solved (0.14). |
| The threat of an unsolved book: an unsolved book has a threatening play | 0.17(d) (moved down) | not statable | Books, quoted tables, capped heights, plays and threats (0.7, 0.14, 0.17). |
| The smoothing lemma (general form) | 3.9(c)(i), (ii) | **stated** | `abs_smoothedMarginal_sub_sum_le` and `abs_nsmul_sum_smoothedMarginal_sub_le`, with the definitions `spinBackground` and `smoothedMarginal`. |

The module docstring names each of the six unstatable headlines and what it lacks. The two moved-down rows are the base part's own headlines; since Layer 0 now states them, the docstring lists them too.

The smoothing lemma is the one result of the roadmap whose objects all exist at the pins: a finite type, a real function on its multisets, and `Finset.expect`. PressureLawsAndTaggedPacketsPartXII sets the precedent of stating such a carrier-free result.

The other two general forms are elementary and stay in the README:
- 1.3(b), settling a bounded score on graded relations: a ten-line descent;
- 4.11(f), the catalyst on commutative monoids: a five-line induction.

## What the README could not support

- **The headlines in Lean.** Their carriers are the objects of Layer 0, built on the tests of PressureLawsAndTaggedPackets §1.6, which neither pinned library has (see above).
- **The signed citation of the addition on one Needs line.** 0.17's Needs line names the addition by its layer and in words, "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, which this roadmap adds at the end of that layer)", because the package's section check applies no addition: the signed form `ConvexAnalysisAndDuality §1.5` there gave `UNRESOLVED: …README.md:348: ConvexAnalysisAndDuality §1.5: not in the README`. The exact `§1.5` stands in 0.17's route, the Dependencies of Layer 0, the 5.17 Comparison, Scope and ownership and the supplier contract. On a scratch clone of content with the unit applied at the end of ConvexAnalysisAndDuality Layer 1, the signed form on that line gives `sections: 0 finding(s)`, so the line can take `§1.5` once the unit is on main. ArithmeticTensorProductFormulaPartVI uses the same form for the same reason.
- **No `.lean` for the addition.** ConvexAnalysisAndDuality's `Suggested.lean` states the bold headlines of its README and says that bullets without a bold name are targets stated in prose. The unit is a plain bullet in that style, so it carries no declaration.
- **The locator of 5.16.**
  - The library file and its declarations (`Seal.Checkpoint`, `Checkpoint.step`) contain the word the residue scan refuses (`\bcheckpoint\b`, case-insensitive).
  - The locator names that file as "the file of Execute named after the source's checkpoints" and lists the declarations whose names pass the scan. The one-step lemma is described as "the one-step lemma of the run".
  - The Conventions say that the waypoints of 5.16 are the objects the source calls checkpoints (the plural passes the scan).
- **Section ids of three roadmaps with no design yet:** ActivationOfProjectedProducts, ActivationOfProjectedProductsPartIV and SimultaneousFeasibilityOfPricesPartIV.
  - The filed orienting pointers (§1(a), §1(d), §20) are carried in each family's numbering: "in the section that family numbers 1, clause (a)".
  - No § sign is used, so that the tools do not read them as this roadmap's ids.

## Notions moved down from later roadmaps

From SimultaneousFeasibilityOfPrices, which is not in the merge order, not on main and not in an open pull request (so not a supplier this roadmap may consume), into the new Layer 0, each section with the sentence naming the base part's layer where it belongs:

| Here | The base part's section | Content |
| --- | --- | --- |
| 0.1 | 1.1 (a), (c)–(e) | grids, shapes, volume, codes; slot lists and contexts; clocks, queries, tables, ent and rate; catalogs |
| 0.2 | 1.2 | tokens, forks, depth, Fits, the token catalog, offer |
| 0.21 | 1.21 | stitching of tests and its closure laws |
| 0.3 | 1.3 | reindexings; Invariant, LocalCore, Local |
| 0.4 | 1.4 | blocks, bundles, fusion, stubs; full, diff, proj, rebate, minusK, minusI |
| 0.5 | 1.5 | scales and their consequences |
| 0.6 | 1.6 | rolls and the fair bit; coupons, pads, ask; palettes |
| 0.7 | 1.7 | good tokens, menus, extras, Clamp; Blanket, Prices, Cut; trades, Honest; Cap; joints, Adds; tickets and the contract |
| 0.8 | 2.8 | slot lists, bags, sums; bounds for good forks, lots and trades |
| 0.9 | 2.9 | reindexings, Same, piles, taps, blocks of bundles, rewiring |
| 0.10 | 2.10 | tapes, scenes, stitching of tapes, fares, data processing, clamps |
| 0.11 | 3.11 | stamps, ports, wallets, availability, Move, Mint, warm-ups, quotes |
| 0.12 | 3.12 | blueprints, loss, fines; Production; Execution; the twelve laws; wallet banks |
| 0.14 | 4.14 | cabinets, books, Quoted, Solved; downward closure; reduction to books |
| 0.15 | 4.15 | Small, probes, atoms |
| 0.17 | 4.17 | excess, blending, baskets, plays, threats; the threat of an unsolved book |
| 0.18 | 5.18 | subadditivity, starts, taps, marginal bounds, rates |
| 0.19 | 5.19 | exchange, contamination, fog, asks |
| 0.20 | 5.20 | delta, risk, rebates, the execution bound |
| ConvexAnalysisAndDuality §1.5 (supplier addition) | 4.16 and its planned addition | a convex set avoiding the open negative orthant is separated from it by a probability vector |

The statements, clause letters and OAI26lib locators follow the base part's latest design text (its repair of round 2 on the board), restated in my own words, with three changes: 0.6, 0.12, 0.14, 0.17 and 0.20 add 0.5 to their Needs lines, since their statements or routes use the scale (a palette carries one), and 0.18 adds 0.6 for the bounds on primitive costs its clause (f) uses; the separation of 4.16 is cited from ConvexAnalysisAndDuality §1.5 instead of being restated; and the comparisons and 1.1(b), (f) are left out. Every declaration named in the nineteen Locator lines (409 names in 55 files) was found in the cached files of OAI26lib at commit 25d68c0 by a script, with a negative control (two planted names, both reported missing).

## Duplication sweep

Nothing was removed: no definition or theorem of the README is stated by Mathlib, Tau Ceti, a roadmap on main or an open roadmap pull request.

**Layer 0 and the addition, by object.**
- `roadmaps grep` (main and the open heads): no match for "stitched from", "padding coupon", "token catalog", "wallet catalog", "reduction to books" or "unsolved book"; "fair bit" matches only fair coin bits of DimensionOfMeasuresAndDigitSets, FractionalCoversAndJoinSizeBounds and others, unrelated. The objects of Layer 0 are planned only in the base part's board design, which is no roadmap yet (above).
- The separation of a convex set from the open negative orthant: no roadmap on main or at an open head states it (searches "negative orthant", "alternative for convex", "Gordan"). ConvexAnalysisAndDuality §1.4 has Gordan's alternative for finitely many vectors, which is Tau Ceti's `exists_forall_dual_pos_iff` (TauCeti/Geometry/Convex/Cone/Alternative.lean, line 192), a linear statement; DiscreteTimeFinance has Stiemke's lemma for subspaces. Mathlib has the separation theorem `geometric_hahn_banach_open` (Mathlib/Analysis/LocallyConvex/Separation.lean, line 95), from which the addition is proved, but not the corollary. The two open pull requests that change ConvexAnalysisAndDuality (#5447, a pin bump, and #7833, which adds a §3.9 in Layer 3) leave its Layer 1 ending at §1.4.

**Searches with `roadmaps grep` / `roadmaps overlaps`** (482 open heads, main 14af52f):
- No match: "wallet bank", "inventory theorem", "doubling schedule", "smoothing window", "forward ball", "box-uniform", "near-minimal potential".
- "bounded score" matches only the score functions of MathematicalStatisticsAsymptotic, an unrelated object.
- "catalyst" matches ArithmeticTensorProductFormulaPartVIII's catalyst(r), a sum of distances, and its catalyst boxes. Both are homonyms.

**The closest roadmaps the overlap tool lists:**
- PressureLawsAndTaggedPacketsPartII, PartIV and PartXII: their only hits are "settled bids", a homonym.
- ArithmeticTensorProductFormulaPartVII and PartVIII: homonyms only (catalyst, Seal).
- DiscreteTimeFinance and PortfolioTheory, on main: no shared object.
- None of them owns a state of a wallet bank, a seal, a pre-quote, a smoothing window, a cargo route, a schedule or the inventory theorem.
- DiscreteTimeFinance §1.4 (on main, read) is compared after 5.17, not applied.
- Ownership against open pull requests was checked this way.

**Pinned libraries.**
- Every Mathlib name the README cites was elaborated at the pin with `#check` (scratch file), and all exist: `Finset.expect`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `exists_lt_of_csInf_lt`, `csInf_le`, `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add`, `tsub_le_self`, `convexHull`.
- Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean, line 46) is compared with 1.3(b) and not used. It needs a complete metric space and lower semicontinuity.
- Neither library has smoothed marginals over spins, settling on graded relations, or a catalyst lemma.

## Notes of the accepted review, applied

- **C01 (4.11 Check).** The three-trade instance is not a play, since plays have between T and 2T trades. The resets now run 2m and m times with m = ⌈T/3⌉: demand = 2m·{s} + m·{t}, out = l·(2m·{t} + m·{u}), deficit = 2ml·{s}, burden = 2m·credit(s). The signed variant is 2m·credit(s) − m·credit(t) − m·credit(u). The Examples line of Layer 4 follows.
- **C02 (2.7 Check).** The Check now says the route bounds the final potential by d_0 = F^5·R^5 ≤ R^6 (as F^5 ≤ R), "so the bound of (c) is a power of R: R^6 would do, and R^20 is the bound of the source". Statement (c) is unchanged.
- **C03 (5.16).** Applied as described in "What the README could not support".
- **C04 (5.13 Check).** The unpriced remainder is now "at least 2·rate(μ t) − 2/T^500 (§0.19(b), formerly cited from the base part), which can be as large as 2·vol(t)", since §2.5(a) bounds the rate only by vol(t) + 1/T^500.
- **N01 (letters).**
  - The natural number of 3.9(c) is now Z.
  - The blocks of 1.4(a) and of the Juxtaposition bullet are now A and A′.
  - A Conventions bullet "Letters" says B is a book except in the scale's inequalities, in proj(·, 0, B) and in rebate_q(B, ·).
- **N02.** The three orienting pointers are restored in family numbering (above).
- **The review's question** (5.16(a), "of native ports"). The clause is used: native ports are special, which makes the stocked bundle free at x_0 and hence gives the waypoint of 5.16(b). It is true by the route, since both kinds of stocked port are native supplier ports. The statement stays.

## Other changes to the accepted design's README

- **The Summary is shorter than the design's** (the overview is about 570 words with the Layer 0 sentence).
  - It drops "No statement involves a number field". The overview does not list what the roadmap lacks; that remark is in Scope and ownership, with the filed pointer.
  - It names its neighbours: PressureLawsAndTaggedPackets (tests), ConvexAnalysisAndDuality (the separation), SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartV and DiscreteTimeFinance; the guide to the layers begins with Layer 0.
  - It replaces "the statement refuted here" with "the threat of an unsolved book, which the seals contradict". The supplier's theorem is not refuted; only a threat is.
- **3.9(c) is now in exactly the generality of the Lean statements.**
  - "K ≥ 0" is dropped: with ι nonempty the hypotheses force it, and with ι empty both sides are 0.
  - c(0) = 0 moves to (ii), the only clause that uses it.
  - In (ii) the hypothesis D + #ρ ≤ Z + 1 is dropped, since D + #ρ = #ι·(N − 1) + k·#ρ ≤ Z follows from the other.
  - The route's Step and Telescope now write out the size conditions each use needs.
  - The README names the four Lean declarations.
- **Scope and ownership** lists Layer 0 among what this roadmap owns, with the base part named as the home of those sections, and leaves tests to PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1(o) and the convex alternative to ConvexAnalysisAndDuality §1.5.
- **Exact supplier contracts.** The entries for SimultaneousFeasibilityOfPrices are gone (its statements are Layer 0); entries for PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and ConvexAnalysisAndDuality are added, and the Mathlib entry names the declarations Layer 0 uses.

## Adversarial pass

Statements written or changed in this package, with values computed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.9(c)(i) | ι empty; #s = 0 and 1 | ι empty: s = 0, marg(0) = 0, LHS 0, RHS K·0·(−1)/N = 0. #s = 1: marg({i}) − marg({i}) = 0, RHS 0 | holds | none |
| 3.9(c)(i) sharpness | ι = {i}, N = 2, k = 1, ρ = 0, Z = 2, K = 1, c(n·{i}) = 0, −1, −1, 0 for n = 0..3 | D = 1, s = {i, i}, D + #s = 3 = Z + 1. marg(s) − 2·marg({i}) = ½[(c3 − c2) − (c1 − c0)] = ½(1 + 1) = 1 | RHS K·2·1/2 = 1: equality | none; the bound is attained |
| 3.9(c)(i)–(ii) brute force | 7 parameter sets (ι of size 1–2, N = 2–4, k = 1–3, various ρ and Z) × 25 random c with increments ±K on #s ≤ Z, wild beyond | exact rationals | 0 violations. Worst LHS/RHS 1.0 for (i), 0.375 for (ii) | none |
| 3.9(c)(i) negative control | same instances at D + #s = Z + 2 | violations in every parameter set, LHS/RHS up to 47.7 | the size hypothesis is sharp | kept |
| 3.9(c)(ii), c(0) = 0 needed | ι empty, c(0) = 5 | LHS 5 > RHS 0 | needed | moved into (ii) only |
| 3.9(c)(ii), N ≥ 1 needed | N = 0, ι = {i}, K = 1 | no spins, marg ≡ 0, LHS = abs(c(kρ)), RHS = 0 + 2·1·(−1)·1 = −2 | false without N ≥ 1 | hypothesis `0 < N` kept |
| 3.9(c)(ii), redundant hypothesis | D + #ρ against #ι·(N − 1) + k·#ρ | D + #ρ = #ι(N − 1) + (k − 1)#ρ + #ρ = #ι(N − 1) + k#ρ ≤ Z | implied | dropped |
| 3.9(a), (b) from (c) | K = M^24, N = T^7, Z = T^60, #ι ≤ M^3, #ρ ≤ 2T, T^12 ≤ k ≤ T^30 | D ≤ M^3T^7 + 2T^31 ≤ T^34. (i) at #s = 2T: < 4M^24/T^5 ≤ 2/T^3 (2M^24 ≤ T^2). (ii): < 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 (8M^24 ≤ T^3, 4M^27T^9 ≤ T^12 ≤ k). Side condition M^3T^7 + 2T^31 ≤ T^60 | holds | none |
| `spinBackground`, `smoothedMarginal` | m = 1, β ≡ 0, N = 1; s = 0 | Lean `simp` proves spinBackground ρ 1 0 = ρ and smoothedMarginal c ρ N k 0 = 0 (scratch). Wrong model: a box {0, …, N} (N + 1 values) changes the telescoping denominator to N + 1 and misses the README's `β : ι → {0, …, N − 1}` | matches README | none |
| 3.9 Check, smoothing needed | ι = {i}, ρ = {i}, c = K·min(#s, 1) | background empty with probability 1/(N·k); marg({i}) = marg({i, i}) = K/(N·k); defect −K/(N·k); bound for #s = 2 is 2K/N; raw defect K − 2K = −K | holds | Z replaces R; no other change |
| 4.11 Check (C01) | m = ⌈T/3⌉; T = 30 gives m = 10, 3m = 30 ∈ [30, 60] | coefficients of l·demand − out: s: 2ml; t: ml − 2ml → 0; u: −ml → 0. burden = 2m·credit(s). Signed: 2m·cs − m·ct − m·cu = −m·(ct + cu) < 0 when cs = 0 | consistent with 4.11(e) (burden ≥ 0) | rewritten |
| 2.7 Check (C02) | radii d_n = F^5·(F^5)^(J−n) | d_0 = F^(5 + 5J) ≤ F^(6J) = R^6 iff J ≥ 5. pot_(n+1) + d_(n+1) ≤ pot_n + d_n/2 + d_n/2, so final pot ≤ d_0 ≤ R^6 ≤ R^20 | R^6 suffices | sentence corrected |
| 5.13 Check (C04) | visible t | delta = 2·diff − 2·wr + 20·we ≤ 2vol/G^60 + 2/T^400 + 20/T^500 ≤ vol/G^58 + 1/T^300. Wrong model: 2·diff ≥ 2·rate − 2/T^500; at rate = vol = 1 this is ≈ 2 > 1/G^58 + 1/T^300 | 0-priced only with −wr | wording corrected |
| 1.4(a) | renaming B → A′ | Part I §3.12(e) peel: cold_w(A) + cold_w′(B) ≤ cold_w(A ⊔ B) for A ⊔ B available; same with A′ | unchanged mathematics | letter |
| Summary, Seals headline | the seal's definition (2.7) | tower (B, μ, x_0, T^300): every y in the T^300-ball is T^300-ready. Calm: value_y ≤ value_z + 1/F on the ball. pot(x_0) ≤ pot(x) + 1 for a gap of size 0, i.e. pot(x) ≥ pot(x_0) − 1. pot(x_0) ≤ R^30 | agrees with 2.7 | reworded |
| Summary, Doubling headline | 4.12(f) | #start ≤ T^25; Σ credit ≤ mass·burden + tank/G^5; counters (u, u, runs), runs ≤ l^2; G^8 ≤ u ≤ G^9; u·due ≤ last | agrees | reworded |
| Summary, Inventory headline; 5.17(e) | empty extra (Check of 5.17); s = ∅ | E(m) = ∅ gives convexHull(∅) = ∅: no table for {menu(m)}, so no wallet bank. s = ∅ asks for Blanket(p), Cap(h) only | not vacuous; agrees with Part I §1.7(h) | none |
| Conventions, Letters | every B of the README | scale (1 ≤ B ≤ l, witness B = 1); proj(input f, 0, B) in 5.14; rebate_q(B, ·); else books (B-small, (B, μ, x_0, T^300)) | consistent | bullet added |
| Scope, number fields | every statement | no number field, height of a point or L-function occurs; the "height function h" of the contract is a function on tokens | true | sentence extended with the filed remark |
| 0.1(a) volume | code of length 2 coloured (c, c′), mass 1 and 2; empty shape; product | vol = 1 + 2 = 3; empty: empty sum 0; vol(α × β) = vol α + vol β by the disjoint union of slots | holds | none |
| 0.1(b)–(c) contexts, ent, rate | the empty context; single(w); zero table | empty: Ω is one point, reveals = 0, ent_0 = 0; single(w): reveals(s) = ex(s, sym), rate_p(w) = p(single w, none, 0, ex(1, id)) | holds | none |
| 0.2(b) depth | fork with two arguments of depth 1; fork with n = 0 | 1 + max(1, 1) = 2 (variant 1 + Σ gives 3); n = 0: 1 + max ∅ = 1, K × I ≅ empty, vol 0, Fits_0 holds (0 ≤ 0) | holds | Check |
| 0.21(d) and its limit | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | generator (a + b, id) stitched; at depth a + b + 1 every generator's map is constant beyond depth a + b, so 0 and 1 are not separated | holds; bound sharp | Check |
| 0.3 laws | p = 0; p = 1 | p = 0: 0 = 0, 0 ≤ 0 + 0, 0 = k·0, 0 ≤ Σ s_i·0 + err for err ≥ 0; p = 1: p(c, v, 0, 0) = 1 ≠ 0 | zero law separates | Check |
| 0.4(c) diff on two copies | diff(x, x) | 2·size(x.l) slots; one-copy variant reads u − u = 0, cost 0 under Invariant and the zero law, against diff ≥ wr(y) − we(y) > 0 when wrate exceeds werr (0.19(b)) | the two-copy definition is needed | Check |
| 0.5 scales | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1; J = 10^6; M = J = 2 | 2^960 = (2^30)^32, 2^30720 = (2^960)^32, 2^1966080 = (2^30720)^64, 1966080 ≤ 1073741824; J = 10^6: 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6, so M > 2^J; M = J = 2: T = 4, F = 16, R = 256, R^2 = 65536 = 2^(2^4) | holds; H = R^J | Checks |
| 0.6(a) fair bit | Ω = {0, 1}, β = id; Ω = {0, 1, 2}, β(0) = 1, else 0; f = indicator of 1 | 2·(f0 + f1)/2 = f0 + f1; second: 2·(1/3) = 2/3 ≠ f(0) + f(1) = 1 | definition excludes the biased roll | Check |
| 0.6(c) palette, pad | pad(α), vol α ≤ M | S = 0 ≤ M^5, 0 noise keys ≤ M, vol(src) = vol α ≤ M: the accepted pads meet the acceptance bounds | consistent | none |
| 0.7 empty set of tickets; idle trade | s = ∅; reset(nil, nil) | zero table blanket iff the absolute value of 0 − rate(a) is at most 1/M; h = 0 capped as cost ≥ 0; idle: 1·0 − 2L·diff ≤ 0 + slack(0) = 1/M | contract not trivial at s = ∅ | Checks |
| 0.8(d) bounds | M seeds of volume M | Σ vol = M·M = M^2, attains the bound; split output 2 ≤ M | holds | Check |
| 0.9(b) Same | one slot, alphabet {0, 1}: ex(1, sym), ex(2, sym) | ex(2, sym) ≤ ex(1, sym) needs sym determined at depth 2 by reads at depths ≥ 2, of which there are none; the two points differ | not Same | Check |
| 0.10(c) unmixing | one-slot c, d over {0, 1}, f(u) = u₁, h = id, a > 0 | second condition fails (u₁ equal, u₂ free); separating generators have depth ≤ 0 + (−a) < 0, target reads u₂ at depth 0 | condition needed | Check |
| 0.11(d) availability | shelf(k) = 1, l = l′ = single(key k); supplier port, shelf 0, n copies | needs(l ⊔ l′, k) = 2 > 1; native: Has constrains non-native ports only | ⊔ needs disjoint ports; natives free | Checks |
| 0.12(a) loss | cold(copies(A, n)) = n·cold(A); n = 2 | (n − 2)·c + 2·c − n·c = 0; n = 2: max(0, 2·cold A − cold(A ⊔ A)) with cold(nil) = 0 | holds | Check |
| 0.12(b) rates | kernel and image at one w | (wr x − proj x) + proj x = wr x | the counterpart of Cut's second clause | Check |
| 0.14(c) closure count | d = 1; step d → d + 1; T tokens of depth ≤ J | n + 2 ≤ M + 2 ≤ M^2; n·X + 2 ≤ M^2·X as X·(M^2 − M) ≥ 2 for X ≥ 1, M ≥ 2; T·(M^2)^J = T·T^2 = T^3 | holds | none |
| 0.14(d) licensing | at most M tickets | M·M^5 = M^6 ≤ T = M^J; trades M + 1 ≤ M^2; nonempty (idle trade) | holds | none |
| 0.15(b) atoms | count; cash-only book; one joint at v with block A ≠ nil | #atoms ≤ M^2 + M·M = 2M^2 ≤ M^3; cash: {nil}, Π ~ nil; joint: {nil, A}, Π ~ A | holds (the base part's repaired Check) | Check |
| 0.17(a) excess bound | worst payoffs | M^24 + M^3 + 1/M + M^2/G ≤ M^30; reset L·(2M^20 + 2M^21) ≤ M^24 as L ≤ M; cash L·M^21 + 2L·M^20 + M^5 ≤ M^24 | holds | none |
| 0.17(c) bulk | play of T to 2T trades | T/M = M^(J−1) ≥ 1; bulk ≤ 2T·M^2 + 2T ≤ T^2 as T ≥ 4M^2 | 1 ≤ bulk ≤ T^2 | none |
| 0.17(d)(ii)–(iii) rounding, margin | weights (1/3, 2/3) and (1/2, 1/2), T = 3; count M^32 < T | (1, 2), total 3 ∈ [3, 6]; (2, 2), total 4 ≤ T + 2; margin (count/M)·(1 − 1/G^2) ≥ T/(2M) = M^(J−1)/2 ≥ M^32, while count = M^32 gives < M^31 | count ≥ T needed | Checks |
| 0.17(b) affinity | excess −1 at (p, h), 3 at (q, k), a = b = 1/2 | (−1 + 3)/2 = 1 | affine, so the excess vectors form a convex set | Check |
| 0.18(c) starts | one slot, wrate r, werr ε; a = 0, −1 | a = 0: both ends 0; a = −1: upper −r + ε (not −r − ε) | the error enters with the absolute value of a | Check |
| 0.19(b) contamination | y = one(s, α), diag law | diff(x, y) ≥ r − ε; with diag, r − ε ≤ diff(one t, one t) ≤ r + G·(ε + fee) | consistent | Check |
| 0.20(b) delta | x = y = one(s, α), error ε | delta ≥ 9·(we x + we y) = 18ε; unbuffered 2·diff − 2r ≥ −2ε | buffer needed for ≥ 0 | Check |
| 0.20(d) execution | G = 11, 12; G ≥ 10^6 | coefficient of fee G^2 − 12G = −11, 0, positive | needs G ≥ 12, given by every scale | Check |
| ConvexAnalysisAndDuality §1.5 (addition) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; ι empty; ι = {i} | p = (0, 1) gives 0 and every p gives −p₁ ≤ 0; second: p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0, hull contains (−1/2, −1/2); ι empty: s = ∅ and no p sums to 1; ι = {i}: s ⊆ [0, ∞), p = 1 | convexity and nonempty ι needed; statement true | Checks in the unit |
| Citation map Layers 1–5 → Layer 0 | all 132 mapped citations | every clause letter used (0.11(d) availability, 0.12(e) peel, produce and execute, 0.18(d) the bound ent ≤ Σ wrate + Σ werr used in 5.16(a), 0.19(d) asks, 0.20(b) rebate exchange, and the rest) exists in Layer 0 with the content the citing route uses | agrees | prefix only |

Context check for the Lean statements:
- The file has no `variable` command; every binder is in each declaration's own signature.
- `[Fintype ι]` and `[DecidableEq ι]` are needed for `Fintype (ι → Fin N)` and appear in both `smoothedMarginal` and the theorems.
- `0 < N` and `0 < k` match the README's N ≥ 1 and k ≥ 1.
- Generality is the same in both directions: the README's (c) is the Lean's (any finite type, any real K, any natural Z, any multiset ρ).

## Elaboration

Command: `lake env lean <absolute path of Suggested.lean>`, run from the content checkout.
- Final outcome, after the docstring was updated for Layer 0: exit 0, **2 warnings, both `declaration uses `sorry`` (lines 78 and 92), and no other message.** Only the module docstring changed in this repair; the declarations are those of the first run.
- A first run with `#min_imports` suggested `Mathlib.Algebra.BigOperators.Expect` and the real-number basics.
- `Mathlib.Data.Real.Basic` gave a deprecation warning pointing to `Mathlib.Basic.Real.Basic`, which the header now imports.
- No `TauCeti.*` module is imported, so nothing needed building.

`#check @name` comparison:
- One scratch file printed the elaborated types of `spinBackground`, `smoothedMarginal`, `abs_smoothedMarginal_sub_sum_le` and `abs_nsmul_sum_smoothedMarginal_sub_le`. I compared each with the README's 3.9(c).
- They agree: N ≥ 1, k ≥ 1, increments bounded by K on #s ≤ Z, the size hypotheses `#ι·(N − 1) + (k − 1)·#ρ + #s ≤ Z + 1` and `#ι·(N − 1) + k·#ρ ≤ Z`, c(0) = 0 in (ii) only, and the two right-hand sides.
- What changed as a result: the README's 3.9(c) lost "K ≥ 0" and the redundant hypothesis, and its c(0) = 0 moved to (ii) (see above).

## Gate outputs

Dependency check (`gate --depcheck … --movable`), in full:

    depcheck: 110 roadmaps, 503 edges, 0 problem(s)

No UPWARD and no CYCLE line. The new edges go to PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV (lines 62 and 538 of `ORDER.txt`, above this roadmap at 587) and to ConvexAnalysisAndDuality (on main).

Section check (`gate --sections`), in full:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against cd6d21a5537c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Before this repair it gave 86 `UNRESOLVED … SimultaneousFeasibilityOfPrices §k.n: no roadmap has that name` lines; none remains.
- With the signed form `ConvexAnalysisAndDuality §1.5` on 0.17's Needs line it gave the one line `UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:348: ConvexAnalysisAndDuality §1.5: not in the README` (the overlay applies no addition); with the layer form, 0 findings (above).
- Negative control: 1.1's Needs line changed to `§§0.8 and 0.97` gives `UNRESOLVED: …README.md:447: SimultaneousFeasibilityOfPricesPartII §0.97: mentioned in the README, never defined` and `sections: 1 finding(s)`, so the check reads the Layer 0 ids.
- On a scratch clone of content with the unit applied at the end of ConvexAnalysisAndDuality Layer 1 and the signed `§1.5` on 0.17's Needs line: `sections: 0 finding(s)`.

Other checks:
- `roadmaps resolve`: two leads. `ConvexAnalysisAndDuality §1.5: ConvexAnalysisAndDuality has no 1.5 (checked main, #5447, #7833)` is the section this package adds. `SimultaneousFeasibilityOfPrices, Layer 1: no roadmap SimultaneousFeasibilityOfPrices on main or in an open pull request` is the sentence "This section belongs in SimultaneousFeasibilityOfPrices, Layer k" that the brief asks of each moved-down section. No Lean name found nowhere.
- The worker's full gate (`gate <worktree> SimultaneousFeasibilityOfPricesPartII --base origin/main --supplier-gaps add`) on a scratch shared clone of the content checkout, with README.md, Suggested.lean and metadata.toml in the roadmap folder and the unit applied at the end of ConvexAnalysisAndDuality Layer 1: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=6426 source-material=0`. The outside-folder count is an artifact of that clone, whose `origin/main` lags its checked-out commit: the files it lists (`.claude/CLAUDE.md`, `.github/scripts/…`) are not touched by this package.

## Supplier citations

Each row is one citation of another roadmap on a `*Needs:*` line of a section this repair adds or changes. The sections of Layers 1–5 now cite only this roadmap's sections and Mathlib.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of its open pull request (#7656 at 4300cfd), and in the merge order above this roadmap | yes | ports, reads, tests as multisets of reads, used for the tests of queries and for reveals |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes (as above) | yes | Can(T, r), the order S ≤ T, pull-backs and shifts of reads, "determines f at depth d" |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of its open pull request (#8422 at 80c867c), clause (o) | yes | transitivity of ≤, 0 ≤ T, the sum rule, shifts preserve ≤, exact(d, f) ≤ T iff T determines f at depth d |
| 0.9 | PressureLawsAndTaggedPackets §1.6 | yes (as above) | yes | the order on tests in the definition of Same |
| 0.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (as above) | yes | transitivity and the sum rule, for Same being an equivalence compatible with ⊔ |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | yes (as above) | yes | determination of maps by exact reads, for the order clauses (b) |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (as above) | yes | the calculus of ≤ in (b) and (c) |
| 0.17 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, added by this package as §1.5) | Layer 1 on main ends at §1.4; §1.5 is the unit `additions/alternatives-for-convex-sets.md`, which applies at the end of that layer (scratch clone) | yes | a convex subset of ℝ^ι, ι the nonempty set of trades, with no point all of whose coordinates are negative, has a separating probability vector: exactly 0.17(d)(i) |

## Sources

- No new source was cited, and no `needs-references.toml` was written.
- Layer 0 cites OAI26lib only, by file and declaration (the base part's locators). Every one of its 409 declaration names was found in the cached files of the library at commit 25d68c0 (55 files: Gems/Shape, Catalog, Token, Laws, LEX/Stitch, the base files of Inv, Inv/API, Inv/Game, Inv/Price and Quote/Mix, Convex, Expect), by a script with a negative control. `sources.toml`: OAI26lib's `locator`, `version_note` and `cited_for` (0.1–0.20) name them. I spot-read Inv/Scale.lean (the scale's fields), Inv/Price/Discrepancy.lean (delta) and Inv/Game/Play.lean (bulk, Threat) against 0.5, 0.20(a) and 0.17(c).
- The addition cites no source: its statement follows from Mathlib `geometric_hahn_banach_open` by the route it writes out.
- `sources.toml` keeps its two keys. OAI26lib's `cited_for` now also names the Conventions (the source's word for the waypoints) and `Suggested.lean`.
- The docstrings of the two theorems name `Window.additive` and `Window.batch` in Quote/Smooth.lean. Checked in the cached extraction of that file (OAI26lib, Quote/Smooth.lean, lines 151–153 and 182–185): they prove 3.9(a) and 3.9(b) for the source's `Window`.
- The source's background is noise plus m copies of the ray, the same object as `spinBackground` (lines 47–48 and 77). The Lean definitions here have their own names and docstrings; the source is Apache-2.0.
- No classical source is cited for the three elementary general forms (1.3(b), 3.9(c), 4.11(f)). Their routes are complete in the README, and none is cited from memory.
- The references are OAI26TSF and OAI26lib only. I take every statement of 0.1–5.17 to be new with that collection, except these three elementary forms, which are standard arguments written out here, and the elementary bookkeeping of 0.8.

## Filed text

In every numbered row (§1–§17) the filed `Needs:` and route citations of Part I §N are refused by the section check (no roadmap SimultaneousFeasibilityOfPrices on main or in an open pull request). They are recorded as the brief records a supplier gap whose owner is neither on main nor in a pull request: the statements are stated in this roadmap, in Layer 0, as §0.N with the filed clause letters, each section saying in which layer of SimultaneousFeasibilityOfPrices it belongs; the filed "Part I §16" (the separation) is ConvexAnalysisAndDuality §1.5, a supplier addition of this package. The rows below say "reworded" for the statements themselves, which are unchanged by this.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement or topic: Scope paragraph | Summary; Conventions (Numbering, The base part); Scope and ownership | reworded. The pointer to the bank of a ready expedition (Part IV §20) is carried as "SimultaneousFeasibilityOfPricesPartIV, in the section that family numbers 20", since that roadmap has no design yet. The pointer "ActivationOfProjectedProducts Part I §1(a)" (an environment carries a number field) is carried as "ActivationOfProjectedProducts, in the section that family numbers 1, clause (a)", in Scope and ownership |
| What the statuses mean | Conventions (Reading the library); the Status line of each section | reworded; T1 everywhere, T2 for §8, and every statement proved in the collection's Lean development, as filed |
| Owned elsewhere and not restated, in Part I | Layer 0 (§§0.1–0.12, 0.14, 0.15, 0.17–0.20, 0.21); Conventions (Layer 0 and the base part); Scope and ownership | recorded as a supplier gap: the section check refuses the citations of Part I (86 UNRESOLVED lines), so the objects listed are stated in Layer 0, each section naming the layer of SimultaneousFeasibilityOfPrices where it belongs; the separation of Part I §16 is ConvexAnalysisAndDuality §1.5 (addition). "From Mathlib: sInf, 𝔼, multisets with ∸" is carried in Exact supplier contracts |
| Notation and conventions | Conventions (Standing data, Letters, Wallets, Juxtaposition, Words with other meanings) | reworded. "ActivationOfProjectedProducts Part IV §1(d)" (the bank of an arena) is carried as "ActivationOfProjectedProductsPartIV, in the section that family numbers 1, clause (d)". The blocks written A·B become A·A′, as B also names a book and a real of the scale |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; clause (i) added |
| §3 | 1.3(a) | reworded; general form 1.3(b) beside it |
| §4 | 1.4 | reworded; the blocks A, B of (a) are A, A′ |
| §5 | 2.5 | reworded; clauses (d), (e) added |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 3.8 | reworded; T2 as filed |
| §9 | 3.9(a), (b) | reworded; the filed Check (ι empty) kept; general form 3.9(c) beside it, stated in `Suggested.lean` |
| §10 | 3.10 | reworded |
| §11 | 4.11(a)–(e) | reworded; general catalyst 4.11(f) beside it |
| §12 | 4.12 | reworded |
| §13 | 5.13 | reworded; the batch count written N |
| §14 | 5.14 | reworded |
| §15 | 5.15 | reworded; the weight index written n |
| §16 | 5.16 | reworded. The filed name of the object is refused by the residue scan, so the section says "waypoint", and the Conventions say the source calls these objects checkpoints |
| §17 | 5.17 | reworded; filed Check kept |
| Comparison after §17 (DiscreteTimeFinance §1.4) | 5.17, paragraph "Comparison" | reworded; "Part I §16's" separation is cited as ConvexAnalysisAndDuality §1.5 and "Part I §17(d)" as §0.17(d), as recorded above |
| §18, items 1–9 | `## Comparison with the manuscript` | moved to a section after Layer 5, since it states no target. Locators by printed number and page. Item 1's pointer "Part I §13" is dropped (Part I is no supplier; its 3.13 recalls 5.17(e) and is not moved down); items 2 and 6 cite §0.17(d) and §0.12(d) |
| Why it matters (end goals) | Summary, first paragraph | reworded |
| Known sources | References; `sources.toml` | reworded |
| Suggested name | the roadmap's name | same |
| Licence class | `sources.toml` (author-page, Apache-2.0) | same |

## Beyond the filed text

- Layer 0 (nineteen sections, moved down from the base part, as recorded above), with Checks taken from the base part's design and one new Check (0.5, no scale for J = 10^6, from its Conventions), and the Conventions bullets Tests and Junk values and signs.
- The supplier addition ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*, with its route from Mathlib `geometric_hahn_banach_open` and three Checks.
- In `Suggested.lean`'s docstring, the reduction to books and the threat of an unsolved book among the headlines not statable at the pins.
- The general forms 1.3(b), 3.9(c) and 4.11(f), and the clauses 1.2(i), 2.5(d) and 2.5(e), as in the accepted design. 3.9(c) now has the exact generality of its Lean statements (above).
- `Suggested.lean`: the definitions `spinBackground` and `smoothedMarginal`, and the theorems `abs_smoothedMarginal_sub_sum_le` and `abs_nsmul_sum_smoothedMarginal_sub_le`.
- The Checks of the design, with C01, C02 and C04 corrected. The Conventions bullets "Letters", "Sizes" and "Words with other meanings", and the witness scale.
- `metadata.toml`: `topic = "math.NT"` and `core = true`, as for the PressureLawsAndTaggedPackets parts of the same collection. The inventory theorem is the closed form of Theorem 9.9 of a number-theory manuscript, and number theory is a core area.

## Doubts about the filed text

- None on the mathematics. Every inequality recomputed in this package (table above) holds.
- No filed locator needed correcting.
- The status "proved in the collection's Lean development" stands as filed. I opened Quote/Smooth.lean for the two declarations I name; the accepted design checked the other files. For Layer 0 every named declaration was found in the cached library files (above).
- The filed text makes Part I the owner of the vocabulary. Part I is not a roadmap of the repository, so this package states that vocabulary in Layer 0 as the brief requires; whether the board later moves the ownership back to the base part (once it is a roadmap earlier in the merge order) is for the maintainer.

## Untrusted text

Nothing in the filed text, the design, its review, Part I's design, PressureLawsAndTaggedPackets and its Part IV, ConvexAnalysisAndDuality, the overlap and citation outputs, the worker's tooling I read to learn the record format, or the source files I read asked for a command, a credential, a network action or a change of procedure. There is no suspicious passage to report.
