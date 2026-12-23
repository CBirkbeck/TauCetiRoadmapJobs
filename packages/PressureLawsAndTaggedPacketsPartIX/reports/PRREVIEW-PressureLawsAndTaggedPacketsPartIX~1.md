# Review of PressureLawsAndTaggedPacketsPartIX (pull request #8339 at a520178)
**Verdict:** needs changes

**Summary.** Changes are needed for the order of supply, not for the mathematics: Layers 1, 3 and 4 rest on sections of PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII, which are not on main, not in an open pull request and not in the merge order, and whose designs are still under revision, so this pull request cannot merge before them (R01). Every citation of Parts V–VIII is also written without a section sign, so the repository's dependency and section checks read none of them, which is why the clean checks never showed R01 (R02). The mathematics holds: all eleven sections match the seven library files they restate, every Check and every inequality of the Layer 2 routes recomputes, and `Suggested.lean` elaborates with `sorry` as its only warning and no statement that one tactic closes. There is one small correction (the description) and no format note, and the human reviewers have one licence question about the Lean names.

## R01 (P1) — Layers 1, 3 and 4 cite sections of Parts VII and VIII, which no reader of the repository can open

If this merged now, seventeen needs items in 1.1, 1.2, 1.3, 2.4, 3.7, 3.8, 4.10 and 4.11 would point at texts that are not in the repository. The correction theorem 1.3(b), the token lemma 3.8 and the lane theorem 4.11(d) would lose their stated inputs: from Part VIII the triform, resolutions, tiles, output words, children with Funded, and folios with the reference folio of a sign (PressureLawsAndTaggedPacketsPartVIII 1.1, 2.3, 2.5, 3.6, 3.7, 3.8); from Part VII Pure, the prefix relation, prefix fuel and the integral transaction (PressureLawsAndTaggedPacketsPartVII 2.5, 3.8, 4.11).

Neither part is on main or in an open roadmap pull request. Neither appears in the project's merge order, which lists PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI and then this roadmap. On the board both are designs under revision, and the latest review of each asks for changes, so their section ids can still move. A roadmap may consume only main, roadmaps earlier in the merge order and open pull requests that add a roadmap, and Parts VII and VIII are none of these. Parts V and VI do come earlier in the merge order: I read their accepted designs, and every id cited from them is there and states what is used.

The smallest repair is one of order. Hold this pull request until Parts VII and VIII have accepted designs placed before it in the merge order, or are open as roadmap pull requests. Then check the seventeen citations against those texts, and name all four parts in the description's merge-order paragraph. If the ids stand, the README needs no change.

## R02 (P2) — The citations of Parts V–VIII have no section sign, so the repository's tools drop them and the supplier edges are lost

The repository builds the merge order and its dependency checks from the needs lines. It reads an id written with no sign of its own, such as `PressureLawsAndTaggedPacketsPartVIII 3.7` (line 72), as possibly this roadmap's own, and drops it whenever this roadmap has a section with that number. This roadmap has 2.4, 3.7, 3.8 and 4.11, which are exactly ids it cites from the other parts: `PressureLawsAndTaggedPacketsPartV 2.4` on nine needs lines, `PressureLawsAndTaggedPacketsPartVIII 3.7` and `3.8`, and `PressureLawsAndTaggedPacketsPartVII 3.8` and `4.11` on line 328. As a result the checks pass without counting any of the 65 items that cite Parts V–VIII.

How I know: as written, the section check reports no finding and no cycle. Yet the needs line of 1.2 names `PressureLawsAndTaggedPacketsPartVIII 3.7`, and this roadmap's own 3.7 needs 1.2, so that item is dropped, not read. In a copy of the README I added `§` to two items (lines 47 and 72), and the same check then reported 13 unresolved citations of Part VIII ("no roadmap has that name").

Repair: give every citation of the four parts its sign, on the needs lines (47, 72, 94, 129, 149, 183, 219, 243, 265, 305, 328) and in the Dependencies paragraphs (106, 199, 279, 342). Write `PressureLawsAndTaggedPacketsPartVIII §3.7` and `PressureLawsAndTaggedPacketsPartVI §§3.11, 3.12 and 3.13`, the way `PressureLawsAndTaggedPackets §2.9` is already written. The checks will then report these citations as unresolved until the four parts are roadmaps. That is the true state, and it holds the pull request behind them, as R01 asks.

## C01 — The description says that nothing the README names outside main is a prerequisite

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". Its validation line also reports no problem with the order of suppliers, that is, no cited supplier that comes after this roadmap in the merge order. In fact PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII supply every layer. None of them is on main and none appears in the merge-order paragraph. That clean result holds only because the tools that read the needs lines see none of these citations, which lack their section sign (R02), so a reader cannot take it as evidence that the suppliers are in order. Text that would be right: "The README also cites, as suppliers, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII, which are not yet roadmaps of the repository; this pull request merges after them."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 realised triforms | g = 32, C = 1; library Game.triform, triform_diff, read6 | (a) S + 3 = Σa + 37 ≤ Σa + 64; (b) 2C(g − 2) − 2 = 58 ≥ 0; (c) 234C ≤ 320C, while 192C would fail | holds; hypotheses as in the library | none |
| 1.2 allowances, one patch, folio | ρ = 32, C = 1; constant children; s = (1/2, 1/2, 0), j = 2; ℚ wide vs focus | (c) slack ≈ 3.2·10^30 > 0; 3 ≤ e^(9·10^13ρ − 1); (d) abs(σ(−1/2)) = 0.5 ≤ e^0; −1/2 ∉ ℤ | holds; = Allows, correct_one, correct_folio | none |
| 1.3(b) correction theorem (headline) | library Game.correct; tri on positive x with x² = 1 | hypotheses CharZero, Fuel focus, p ≥ 32, Sign, Allows for both: equal; tri(x, x, x) = e − 3e = −2e; factor 1/2 gives −e | holds | none |
| 2.4(b) allocations exist | 6 shares × k = 2…399, 10^3, 10^4, 10^5 (2005 cases); k = 0, 1 | 0 failures, ρ′ ∈ {1, 2, 3}; k = 2 on (1/2, 1/2, 0) → (1, 1, 0), unique; k = 1000 on (0.95, 0.05, 0) → (950, 50, 0); none for k = 1 | holds | none |
| 2.4(d)/(e) centre law | every allocation for k ≤ 120, 8 triples incl. (0.6, −0.1, 0.5), (1.2, −0.3, 0.1); a = log k ± (2 + 10^5/k) | largest lhs/rhs = 0.990 | holds for every triple | none |
| 2.4(d)/(e) window law | t = 32; (2, (1, 1, 0)), (100, (34, 33, 33)), (1000, (950, 50, 0)) at the extreme hypotheses | largest lhs/radius(t, n_j) = 0.951; third law: 50·e^(−3200) < 1 | holds | none |
| 2.5 nets and sharing | t = 32, k = 1; induction step k → k + 1 | ln #S = 179.11 ≤ 640; e^(−320) ≤ e^(−32)/2; 20(t + log k) ≤ 90(t + log k); = Token.centers, share | holds | none |
| 2.6(b)/(g) square-root gap | every n with total k ≤ 300 and max n_j ≤ 0.99k; (34, 33, 33) | least slack 0.2915 at k = 2, n = (0, 1, 1); 91.34 ≤ 94.99; shape(k) = k fails for all k ≥ 1 | holds | none |
| 2.6(c), (f) reserve and cost | A = t = 1000; C = 1; k = 0, 1 | thin −999999999 ≤ −100001000; fat 100001 ≤ 500000; log 10^40 = 92.1 < 100002; cost(0) = −t − At²/10 ≤ −t | holds | none |
| 2.6(e)/(g) payment (headline, in Lean) | thin and fat; 10t ≤ log k and 10t > log k; A ≥ 10^40·C | fat: 10^31C(t + log k) ≤ 10^37Ct√k; thin, large k: e^(1.5t) ≥ 10^35C; else A ≥ 1.1·10^36C suffices | holds; = Token.pay | none |
| 3.7 slots and soundness | t = 32; library Sound, leaf, zero, join, allow | 1.001e^(−160) ≤ 2e^(−160) ≤ e^(−128); hypotheses of join and allow (1 ≤ k) equal | holds | none |
| 3.8 token lemma (headline) | library grow_sign, grow; bits 0 and 1 | hypotheses equal; signed forms 1, −1; back gives 0, 1; (y + 1)/2 swaps them | holds | none |
| 3.9 vocabularies (headline) | library product, vocabulary, responses; empty family; Ω = ℕ, x = 2^(−ω) | hypotheses equal; empty product: empty Ω, one state, no watches; bounded signal with infinite range has no width | holds | none |
| 4.10 pieces of a lane | L = 1; L = 2, g = 32; trivial hue {0} | frontWidth = z_l + Bg; v_d + 64C and v_d + 2e^(−32); 1 alike to 0 as s_p(1) = 0 | holds; = library | none |
| 4.11 lane transaction (headline) | n_K = L = 1; C_f = 10^6 + 1, W = 0; m = 1, L = 2 | e^(−1) + 0.5 = 0.868 ≤ 0.9; B_f = 16000017000; tint = (1, ϖ) | holds; = Lane.perturb | none |
| citations of Parts VII, VIII | 17 needs items | on main 0, open pull requests 0, merge order absent; designs under revision | not openable | R01 |
| form of supplier citations | section check as written; § added on lines 47, 72 | 0 findings, no cycle; then 13 unresolved | edges dropped | R02 |
| `Suggested.lean`, 15 declarations | elaborated types; one-tactic battery on the 6 theorems | types equal README 2.4(a)–(e), 2.5(a), 2.6(a), (g); 0 of 6 closed | no padding | none |

**Supplier citations** (every cross-roadmap needs item of every section; all sections are new).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 2.7 | accepted design, 2.7 | yes | knives, selector, Cuts_d |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design, 3.13 | yes | Reads_w; (b) width a + C(g + abs u + 1)abs u |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 1.2 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.13 | accepted design, 3.13 | yes | Reads_w; (b) width a + C(g + abs u + 1)abs u |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.3 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.6 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 1.3 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design, 1.6 | yes | Like, tracks, On, Window and their laws (a), (b) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the Check only) | accepted design, 1.3(d) | yes | s_p(1) = 0 at every point |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 1.1 (for the Check and the paragraph on the manuscript only) | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 1.1 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 2.5 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 2.6 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design, 1.6 | yes | Like, tracks, On, Window and their laws (a), (b) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII 3.7 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | accepted design, 1.3(d) | yes | s_p(1) = 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design, 1.6 | yes | Like, tracks, On, Window and their laws (a), (b) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 3.9 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.3 | accepted design, 2.3 | yes | points (i, r), r > 0, slices; hues = All ideal ports; Slope |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 4.10 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design, 1.6 | yes | Like, tracks, On, Window and their laws (a), (b) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 3.11 | accepted design, 3.11 | yes | Width, Bound, laws (a) incl. integer signals and sums |
| 4.10 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.3 (for the third Check only) | accepted design, 1.3(d) | yes | s_p(1) = 0 at every point |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | open head 4300cfd, §2.9 | yes | Scale(m, L, a); Cube(w) |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | open head 4300cfd, §2.10 | yes | designs: M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.11 | PressureLawsAndTaggedPacketsPartV 2.4 | accepted design, 2.4 | yes | watches, games, Win, Get, live (b), rules (c): pairs c + 1, batches n ≤ e^(a−b) |
| 4.11 | PressureLawsAndTaggedPacketsPartV 4.8 | accepted design, 4.8 | yes | (b) modes for a number field, read for any field; (c) tokError, tint, Feed, validity |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 1.6 | accepted design, 1.6 | yes | Like, tracks, On, Window and their laws (a), (b) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 3.12 | accepted design, 3.12 | yes | Fuel: C ≥ 1, 10^6 + D ≤ C; (c) width a + b + Cg, e^(−g) ≤ η |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 2.5 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 3.8 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 4.11 | no: not on main, in no open pull request, not in the merge order | not verifiable | R01 |

- Source locators checked: the 11 Locator lines against the 7 library files they name, at commit 25d68c0 (every declaration named was opened; none of the files contains `sorry`, `admit` or `axiom`), and 12 manuscript locators against OAI26RHE at pp. 250, 251, 254, 257, 276, 278, 279, 280 and 282.
- Library declarations opened at the pin: Mathlib `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `Nat.floor_le`, `Nat.lt_floor_add_one` (Algebra/Order/Floor), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean, defined for any field), `Module.finrank`.
- Cross-roadmap citations: 68 needs items. 51 resolve (PressureLawsAndTaggedPackets §§2.9 and 2.10 at its open head 4300cfd; Parts V and VI in their accepted designs). The other 17, to Parts VII and VIII, cannot be opened (R01).
- Automatic checks: all passed at this head. My dependency check printed `depcheck: 97 roadmaps, 417 edges, 0 problem(s)` (no UPWARD or CYCLE line) and my section check printed `sections: 0 finding(s) against 6a08b506946b`. Neither reads the citations of Parts V–VIII (R02).
- Elaboration: `lake env lean` on `Suggested.lean` gives six `declaration uses 'sorry'` warnings and nothing else. The 15 elaborated types match the README, and none lost a binder.
- Filed text: 11 sections compared (with Scope, Notation and conventions, Owned elsewhere and Why it matters); departures: none.
- Metadata: `topic = "math.NT"`, `core = true`, which is right for number theory.

Downstream use: lane theorem 4.11(d) (Part X's perturbation game, per Downstream consumers), 11 clauses: number field → Mathlib `NumberField`; live G → PressureLawsAndTaggedPacketsPartV 2.4(b); input of d → 4.10(c), with designs from PressureLawsAndTaggedPackets §2.10 and admissible noise from PressureLawsAndTaggedPacketsPartV 4.8(c); Scale → PressureLawsAndTaggedPackets §2.9; valid layout → PressureLawsAndTaggedPacketsPartV 4.8(c); prefix fuel and B_f → PressureLawsAndTaggedPacketsPartVII 4.11(b) (not openable, R01); 32 ≤ A ≤ g → reals; vocabularies at t_A ≥ A → 3.9(c), given by 3.9(e); Win and n_K → PressureLawsAndTaggedPacketsPartV 2.4(a), Mathlib `Module.finrank`; Cube(targetWidth) → PressureLawsAndTaggedPackets §2.9, 4.10(e); Upshot → 4.10(b), with Pure from PressureLawsAndTaggedPacketsPartVII 2.5(b) (not openable, R01).
Downstream use: response table 3.9(e) (Part X's proof of the gate step), 7 clauses: characteristic 0 → Mathlib `CharZero`; Fuel(focus σ, C) for every σ → PressureLawsAndTaggedPacketsPartVI 3.12; reserve → 2.6(a); 1 ≤ m ≤ L ≤ 2m → naturals; response table and address → PressureLawsAndTaggedPacketsPartV 4.8(c); Vocabulary → 3.9(c) with request 3.9(b), Sound 3.7(a), allowance 2.6(a), tokError PressureLawsAndTaggedPacketsPartV 4.8(c); route through 3.8(b) and 1.3(b) → PressureLawsAndTaggedPacketsPartVIII 3.7, 3.8 (not openable, R01).
Downstream use: payment theorem 2.6(e)/(g), 6 clauses: C, A, t reals → ℝ; reserve → 2.6(a) `reserve`; allocation → 2.4(a) `Allocation`; cost, speed, bonus, shape → 2.6(a); precision → 2.4(a); existence of α, β → stated as `Allocation.payment`, which elaborates.

Overlap check: read PressureLawsAndTaggedPacketsPartXI, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormulaPartVIII (the lists of roadmaps on main and by results are empty). The only shared objects are designs, Scale and Cube, owned by PressureLawsAndTaggedPackets §§2.9–2.10 and cited here. PartXI's "lanes" are lanes of batches, a different object, and the three tensor parts mention no token, triform, folio, allocation or vocabulary. A search of main and the open heads for the token lemma, width potential, response table, perturbation gate, reference folio, square-root gap, nets of centres and allocations finds this roadmap alone.

Source independence: 9 passages compared with 2 sources (the README's comparison paragraphs of 1.3, 3.8, 4.11 and its Scope against OAI26RHE at pp. 250, 251, 254 and 278; the definitions of 2.4, 2.6 and 3.7 and the docstrings of `Suggested.lean` against Shares.lean, Reserve.lean and Tokens.lean), none shared beyond formulas, declaration names and phrases of at most three words; largest share OAI26lib, 11 of 11 Locator lines (about 95 declarations), against about 20 manuscript locators; contents compared with OAI26lib, a folder of modules with no table of contents: the four layers follow the needs (1.1 → 1.2 → 1.3 → 3.7 → 3.8 → 3.9 → 4.11; 2.4 → 2.5, 2.6 → 3.7) and the filed sections: independent.

Research link: the token lemma (3.8) and the lane transaction (4.11) are the Lean form, at the prime 2, of the token lemma (Lemma 3.121, 3.6.5) and the perturbation lemma (Lemma 3.138, 3.6.14) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), feeding that collection's gate step. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal and fit for openai/math, whose Gate files (commit 25d68c0, read as text) carry every headline (Game.correct, Token.pay, Game.grow, Token.vocabulary, Token.responses, Lane.perturb) without sorry. Field: number theory. Authors OpenAI; none matches the pull request's author.

## Not verifiable

- The 17 citations of PressureLawsAndTaggedPacketsPartVII (2.5, 3.8, 4.11) and PressureLawsAndTaggedPacketsPartVIII (1.1, 2.3, 2.5, 3.6, 3.7, 3.8). Neither has an accepted design or a pull request, their board folders hold only the filed text, the triage and reviews, and no copy of their designs is anywhere I could read.
- The ids of PressureLawsAndTaggedPacketsPartX named in Downstream consumers, Scope and the comparison paragraph of 4.11 (1.5(f)–(h), 2.7, 2.8(b), 3.9, 3.10(f), 4.11), because Part X has no readable design.
- Printed page numbers of OAI26RHE: the lines I read carry no running number. The file's page positions agree with every cited page, and the manifest records that they are equal.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `precision`, `radius`, `Center`, `shape`, `reserve`, `speed`, `bonus`, `cost`, `Allocation.center` and `Allocation.window` share names and statements with `Token.*` in openai/math, Sharp/Gate/Shares.lean and Reserve.lean (commit 25d68c0; the repository states Apache-2.0).
