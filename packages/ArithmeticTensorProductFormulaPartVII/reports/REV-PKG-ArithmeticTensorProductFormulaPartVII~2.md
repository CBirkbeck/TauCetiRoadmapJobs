<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7971167624 -->
Review (claude) of fa67883

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings; the docstrings of Draft.Sound, of scan, of gate_bound and of risk; the header comment of Tune.lean; ATG Lemma 10.1 and display (15.2); OAI26 Lemma 13.3), none shared beyond names, formulas and constants (longest run 9 words, ATG line 1955, a formula in words); largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent.

**Research link:** 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The 122 citations of ArithmeticTensorProductFormulaPartVI on the *Needs* lines and in the Dependencies paragraphs carry no section sign, and now that Part VI is an open roadmap they are the one thing that keeps these supplier edges from being read

   Re-raised: F01

   A scheduler that takes the supplier edges from these lines gets no edge from this roadmap to the roadmap it stands on most, and the clean section check says nothing about whether any of the 122 citations resolves. The form is `ArithmeticTensorProductFormulaPartVI 1.2` (the *Needs* line of 3.2, line 267), through 28 lines: the *Needs* lines of 3.2, 3.4, 3.5, 4.1–4.3, 5.1, 6.1, 7.1–7.5, 8.3, 8.5, 9.1, 9.4, 9.5, 11.1 and 11.2 and the Dependencies paragraphs of Layers 3–9 and 11. This roadmap has sections 1.2, 1.3, 1.4, 2.3, 3.1–3.5, 6.1 and 7.1–7.4 of its own, which is exactly the case in which a bare id after another roadmap's name is taken for one of this roadmap's or dropped.

   Why the repair's reason fails. The repair left the form alone because "ArithmeticTensorProductFormulaPartIV, PartV and PartVI are neither on main nor open roadmap pull requests", so that the signed form would be reported as unresolved. That was so when it was written. It is not so now for Part VI: the list of open roadmaps has ArithmeticTensorProductFormulaPartVI as a new roadmap, and the section check reads it. I ran the check three ways. On the README as it stands it names three roadmaps read at their open heads (BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII) and not Part VI: its citations are not read. On a copy in which the only change is a `§` before each of the 122 ids of Part VI, it names four, "ArithmeticTensorProductFormulaPartVI (… at 29c6cc1)" first, and ends `sections: 0 finding(s)`: every one of the 122 resolves to a heading of Part VI at that head, and the dependency check on the same copy still gives `0 problem(s)`. On a copy with the sign before the ids of Parts IV and V as well, it gives 60 lines `UNRESOLVED … no roadmap has that name`, 59 for Part IV and 1 for Part V, and none for Part VI. So for Part VI the signed form passes today, and the repair report itself says that the signs go back once a part is a roadmap pull request.

   The smallest change: put the sign before each id of Part VI on those 28 lines, `ArithmeticTensorProductFormulaPartVI §1.2`, or as lists `ArithmeticTensorProductFormulaPartVI §§1.2 and 1.3`. Nothing else changes; I tested it on the copy described above. The citations of Parts IV and V stay as they are: for them the repair's reason still holds, and the question is with the maintainers (last section).

**Summary.** Changes are needed on one point, and it is a mechanical one. ArithmeticTensorProductFormulaPartVI has become an open roadmap pull request since the repair, so the reason the repair gave for leaving its citations without a section sign no longer holds for that part: written with their signs, all 122 of them resolve at Part VI's head and the section check stays clean, while as written none of them is read. The other finding of the first round and its three small corrections and three format notes are repaired, the mathematics of the fifteen sampled sections agrees with the library files, and both Lean files elaborate. There is one small correction and no format note.

## The first round, finding by finding

- **F01 (P2), unsigned citations of Parts IV, V and VI: not repaired; settled for Parts IV and V, re-raised for Part VI (R01).** The lines still read, for example, "*Needs:* §3.1; ArithmeticTensorProductFormulaPartVI 1.2; ArithmeticTensorProductFormulaPartVI 1.3." (3.2). The repair's reason, that the three parts are neither on main nor open roadmap pull requests, is still true of Parts IV and V and no longer true of Part VI.
- **F02 (P2), comparison trees: repaired.** The scope now reads "A comparison tree of ComparisonSortingAndSelection is such a tree over the pairs (i, j) of items, run on the input whose bit at (i, j) says whether item i is smaller than item j; its value, its cost and its grafting are those of DecisionTreeComplexity §1.5 at that input", and `### From Tau Ceti` has the line for `TauCeti.CompTree` with its five declarations and the map "t₀ = r and t₁ = l". I opened the six declarations at the pin (TauCeti/Combinatorics/ComparisonTree/Basic.lean): `eval` and `cost` follow `l` when `x i < x j`, as the line says. One sentence the repair kept is C01.
- **C01, the heading of 9.1: repaired.** "### 9.1 Rates, tuned strategies and the property Compressed", and the scope bullet of Layer 9 says the same.
- **C02, sections listed and not used: repaired, with the pattern.** 6.1 no longer lists Part VI 1.4, 3.4 and 3.8; 7.1 no longer lists 2.4; 3.2, 3.4 and 3.5 list 1.2 and 1.3 only. 7.2 and 7.4 keep 1.4, which they use (the clause (bound) and mixedness).
- **C03, the topic: repaired.** `metadata.toml` is `topic = "math.NT"`, `core = true`, the family's pair.
- **N01, N02, N03: repaired.** The *Needs* lines of 2.1 and 2.2 read "DecisionTreeComplexity Layer 1; …"; "AP2" is gone; no line of `Suggested.lean` or of the two addition files exceeds 100 characters.

## C01 — "A tree on bits is not a comparison tree" does not say what it denies, and on the variables (i, j) the two kinds of tree are the same trees

The sentence closes the scope paragraph on decision trees (line 970) and the last bullet of the unit added to DecisionTreeComplexity. A reader of the sentence before it, which says that a comparison tree is the case V = Fin n × Fin n, cannot tell whether the last sentence takes that back. It does not: the map of the `### From Tau Ceti` line, a node (i, j) with subtrees l, r to the node querying (i, j) with t₀ = r and t₁ = l, is a bijection between comparison trees on n items and the trees of §1.5 over Fin n × Fin n (for values in a one-element set and depth at most 1 there are 1 + n² trees on each side). What differs is the inputs. A tree of §1.5 is run on every y ∈ {0,1}^(Fin n × Fin n), and the input with y(0, 1) = y(1, 0) = 1 comes from no linear order, since x 0 < x 1 and x 1 < x 0 cannot both hold; and a tree over variables that are not pairs of items, such as the bits (σ, j) of an inbox, is the image of no comparison tree. Would the sentence say that, in both places: "The inputs of {0,1}^(Fin n × Fin n) that come from no order are inputs of the tree of §1.5 and of no comparison tree, and a tree over other variables, such as the bits of an inbox, is no comparison tree"?

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, from the content repository: exit 0, no message; the file declares nothing and its one import exists at the pin. The supplier's `TauCetiRoadmap/DecisionTreeComplexity/Suggested.lean` on main followed by `additions/dtc-decision-trees-with-values.lean`: elaborates, `sorry` the only warning. `#check @name` on the four added theorems gives the README's statements, with `V α β : Type*` and no section variable lost: `(T.bind k).eval x = (k (T.eval x)).eval x`, `(T.bind k).cost x = T.cost x + (k (T.eval x)).cost x`, `(subtreesBelow n T).length < 2 ^ n`, `T.cost x ≤ t → (step x)^[t] T = leaf (T.eval x)`. No `set_option`, no sorry'd data, no machine path, no gap wording and no HTML comment in any file of the folder.

**One-tactic probe.** The package's file has no theorem. On the four theorems of the addition: `simp` fails on each ("made no progress"), `rfl` fails on `eval_bind` and on `step_iterate_of_cost_le`. None is padding.

**Headline theorems.** From the Summary: composition (1.4), one step of a strategy (8.5), the press at one scale (9.3, 10.5), the feedback class (11.1, 11.2). None is statable at the pins: the library's `Stage`, `Draft`, `Scale`, `Processor`, `Dictionary`, `Fabric`, `Prepared` have no counterpart in the pinned Mathlib or Tau Ceti, and no roadmap on main declares them. The module docstring names each headline with the carriers it lacks, and nothing stands in its place. With Part VI open, its `Suggested.lean` declares fabrics and mixers, but a roadmap's module may not be imported, so the docstring's reason stands.

**Library names opened at the pin.** Tau Ceti: `TauCeti.CompTree`, `.eval`, `.cost`, `.bind`, `.eval_bind`, `.cost_bind` (TauCeti/Combinatorics/ComparisonTree/Basic.lean); `TauCeti.DecisionTree.eval`, `.depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean; the depth is `max t₀.depth t₁.depth + 1`, the longest branch, followed or not, as the added unit says). Mathlib: `Nat.card_fun`, `Finset.prod_univ_sum`, `Fintype.prod_sum_type`, `Fintype.sum_prod_type`, `Function.Injective.extend_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.clog_zero_right`, `SignType`. All exist as cited.

**Sources: the seeded sample.** Each row was read in the library file named, at commit 25d68c0 (line numbers are those of the declarations in each file).

| target | library declarations read | agrees? |
| --- | --- | --- |
| 1.1 Tapes | Press/Tape.lean: Tape (30: an embedding of I into the scratch bits and a bijection of I → Bool with X), get, fee, card (50), Before, After, fee_le (60: `fee ≤ pageCount * d * q`), fiber (91), join (107), fee_join, Tape.uniform (134) | yes: (i) is fiber and uniform, with X finite; (ii) is fee_le |
| 1.4 Composition | Press/Run.lean: Draft.append (28), pay_next, next_near (52), append_sound (74), Run.trans (130: `Run s t n`, `Advance t u n l`, `0 < l`, `n + l ≤ p`); Press/Stage.lean: serialTest, audit_serial, rent_serial | yes: the two hypotheses l > 0 and n + l ≤ p are the library's; the count aim = 2·(32·r·E) with the two logarithms ≤ E is next_near |
| 2.1 Query trees | Press/Tree.lean: Tree (22), eval, time, bind, eval_bind, time_bind, Read (56), const, bit, le, bind (73: `n x + m (f x) x`), pair, pi | yes |
| 2.3 Scans | Press/Scan.lean: hull, card_hull (49: `< 2 ^ n`), bind_stays, processor (84), scan (136: `(1 + card I * 2 ^ limit) * card B ≤ 2 ^ stateBits`, each time ≤ limit, total ≤ `8 * ar * q`) | yes; stateBits = p^4096 |
| 3.1 Formats | Press/Format.lean: Format (18: n ≤ hi, 1 ≤ progress ≤ p, card B ≤ progress·graphSize, width B ≤ progress·h², card D ≤ M, card J ≤ progress), loadCap = progress·p^2001, X = Lane n lo | yes; graphSize = E·s^400/H |
| 3.2 Rows | Press/Row.lean: Gate (19), Row (24), Gate.Small, Frame.feed (37: out reads (z, d), in reads (send (d, in) z, d)), eval (66), abs_eval_le (77) | yes |
| 3.5 The seed | Press/Start.lean: origin (32), big = E·s^500 (35), fmt (40: n = hi, progress 1, one socket name), start (123: weight.a ≤ M, weight.b ≤ M, big ≤ limit, an embedding of the prepared directions into D; `Advance origin (s.stage weight limit) 0 1`); Press/Block.lean: hi, block, lo, grid, unlane, blockEquiv with zero | yes |
| 5.1 Raw row | Press/Cell.lean: Node.pile = mass + 2·Σ widths (40), Batch.gate (107), gate_bound (131: `≤ 2 ^ (pile + pile)`); Press/Exchange.lean: Exchange (31), mode, plan, raw (63), raw_good (172), W_eq (175), outcome (201); Press/Transfer.lean: Pattern.advance (23), exchange (60, under OK) | yes: (i) is raw_good, W_eq, outcome; (ii) is exchange |
| 6.1 The auction | Press/Auction.lean: risk (32), accepts, Wins (81), change, cash, total (113), balance (121), rewrite (168: `pile * 2 < n`), cut (185) | yes: the two hypotheses of the cut are `low` and `high` as written |
| 7.3 Survey, vote, design | Press/Protocol.lean: Point.tell, summary = fill (92), summary_eq (104); Press/File.lean: fill reduces modulo rad, fill_eq; Press/Survey.lean: record (28), vote (37), wins_vote; Press/Design.lean: level (clipped at rad), data (batched lookup), rules, assemble, design (74), design_eq (99) | yes: "reduced modulo rad" is fill, and "already below rad" is summary_eq |
| 7.5 Survey jobs | Press/Survey.lean: census (71: one lap per new lane, all mixers and all pack slots), surveyor (75: reserved in [n, n + 1) for n < p), survey, survey_uses (90: ≤ rent); Press/Protocol.lean: Point.verified (114) | yes |
| 8.4 One layer | Press/Layer.lean: draft (111), sound (128: `Sound n 3 aim`), layer (159: `n + 3 ≤ p` gives a stock of `t.next`) | yes |
| 10.3 Tasks | Press/Finale.lean: weight (26: fee + total − volume + exponent), order (44), order_gates (55), uses (77: `n * rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000`), sum_eval (95), tasks (116: `Near (10 * r * E)`, n < p); Press/Order.lean: budget = toll at 2·10⁹ | yes |
| 11.3 What each form gives | Press/Result.lean (the instance: `feedback k _ fail`, the bound unused); Press/FeedbackAPI.lean (17); Press/Tune.lean: armed (63: the strategy from `Technique.exists_strategy` at k + 1, rates and taxes from the stamp class); Press/Technique.lean (81); Part V as its design on the board: 1.3(vi), 2.3(e), 6.1, 6.4(e); Part VI at its open head: 7.1, 7.4 with its Remark | yes for all of these; Part IX is under Not verifiable |
| 12.1 The manuscripts | ATG: Section 9.1 on printed pp. 35–36, Lemma 9.2 and Section 9.2 on p. 37, Section 10.1 on p. 38, Lemma 10.1 on p. 39 (a modular k-flat and no modular (k + 1)-flat; X₀ = C_S·S, X* = 2^(−N)·X₀, N ≤ a·log h), Section 10.6 on p. 47, Section 10.7 on p. 50, Lemma 11.1 on p. 51, Section 15.3 on p. 71, display (15.2) and Section 15.4 on p. 72; OAI26: Theorem 13.1 on p. 63, Lemma 13.3 on pp. 68–69 (the running heads) | yes |

No locator is flagged by the author as unverified.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i) | I = ∅; one bit for both coordinates of {0,1}² | fee 0, all 2^vol scratches read the one element; the word 01 read by 0 scratches against 2^(vol − 2) | holds; distinct bits needed | none |
| 1.1(ii) | d = 0 | fee ≤ (#pages)·0·q = 0: only the empty tape lies before depth 0 | holds | none |
| 1.4(i), Check | l = 0 | (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1; qual(n + 0) = qual(n), not below it; aim − 2E = 64·r·E − 2E ≥ 32·r·E | l > 0 needed, as in the library | none |
| 2.1, Check | parity of two bits | time ≤ 1 at every inbox forces both subtrees of the root to be leaves (each answer is taken by some inbox), so the value depends on one bit | Check true | none |
| 2.3(i), Check | I = ∅; A = C = 𝔽₂, laps 1, 0, 1 | I = ∅: bound #C ≤ 2^(p^4096), pool the #C leaves, output finish(code 0); parity: (1 + 2·3)·2 = 14, sum 0 in 𝔽₂, output 1 − 2·0 = 1 | holds | none |
| 3.1 | the initial format | progress 1: #B ≤ E·s^400/H, loadCap = p^2001, #J = 1 ≤ 1 | a format | none |
| 3.2(i), Check | one self-looped position of width 1 | sign [y_out = y_in]: 1 + 1 = 2 = 2^W; sign (−1)^(y_out): 1 − 1 = 0 | bound attained | none |
| 3.5, Check | the unlaning | hi + lo + bl = dH; q = H/p^20 and p^20 = 2^(20·dp) = 2^hi, so H/q = 2^hi slices | bijection | none |
| 5.1(i), 5.3 | a cell | sign ≤ 2^(Σ mass)·2^(internal width) ≤ 2^(pile + pile); 2·pile < m gives < 2^m | holds | none |
| 6.1 | W = 0; N = 0, W = 1, L = 1, ζ = 0 | risk 0; risk = 1 + 1·2 = 3, budget + 1 ≥ 3, H·(budget + 1) ≥ 3 | Checks true | none |
| 7.3 | the reduction modulo rad | port total ≤ #X·loadCap ≤ 2^(hi + lo)·p^2002 ≤ H·H < H⁸, since 2002·dp ≤ dH | reduction changes nothing | none |
| 7.5 | the by-hand bounds | laps 2^(h + lo) ≤ 2^(lo + 20·dp) ≤ 2^(lo + 1700·dp) = q/p^300; words per lap N₀·2^k = (n + lo + 1)·4^k ≤ (dH + 1)·τ² ≤ p³, queries ≤ p^131 ≤ p^256; statistics 2·#D + N₀ | hold | none |
| 8.4 | the slots | three validators in n, n + 1, n + 2, all below p when n + 3 ≤ p; gate budget 3·charge − 1 | holds | none |
| 8.5, Check | x = E/r^4000; r = 128, 129 | goal = 128·r·E + x against r²·E: 128² = 16384 < 128·128 + 1 = 16385; 129² = 16641 ≥ 128·129 + 1 = 16513 | Check true and sharp | none |
| 9.2, Check | last = 0 | x = 2·base(j): x/4 + x/r⁶ ≤ x/2 exactly when r⁶ ≥ 4 | holds for r ≥ 2 | none |
| 10.3, Checks | n < p | n·rent < p·T²/p⁵ = T²/p⁴; 32·r·E − n ≥ 31·r·E ≥ 10·r·E for n < p ≤ r·E | hold | none |
| 11.1, 11.2 | k = 0 | no scale has dimension 0, so Large_0 of anything holds; the library's instance binds `1 ≤ k` and does not use it | hold | none |
| 11.3 | Part V 6.4(e) against (M) | d^r ≤ 2^e and e ≥ s₀; at s₀ = r, 2^e ≥ max(2, d)^r, the size (M) asks for | a class that excludes a cube satisfies (M_𝒞) | none |
| Conventions, 𝒞_ℚ | a smaller family | Part VI 3.5: every 𝒞-quote is a 𝒞′-quote; 3.6: fair for 𝒞′ gives fair for 𝒞; 3.8: sound for 𝒞 gives sound for 𝒞′ | "more quotes, fewer fair fees, weaker soundness" true | none |
| Scope, From Tau Ceti (changed) | t = node 0 1 (leaf a) (leaf b); x = (3, 5), (5, 3) | x = (3, 5): 3 < 5, comparison tree gives a, cost 1; image at y(0, 1) = 1 takes t₁ = l = leaf a, cost 1. x = (5, 3): b and 1 on both sides. With t₀ = l instead: a ≠ b at (5, 3) | orientation right | none |
| Scope and the added unit, last sentence (changed) | trees of depth ≤ 1 over Fin n × Fin n, one value; y(0, 1) = y(1, 0) = 1 | 1 + n² trees on each side, in bijection; the input comes from no order | sentence unclear | C01 |
| Addition 1.5(a), Check | T = leaf a; a leaf counted as 1 | cost (k a) = 0 + cost (k a); with the other count 1 + cost (k a) ≠ cost (k a) | holds | none |
| Addition 1.5(b), Check | n = 0, 1, 2 | lists of length 0 < 1, 1 < 2, 1 + 2 = 3 < 4; bound 1 + 2·(2^n − 1) = 2^(n+1) − 1 | holds | none |
| Addition 1.5(c), Check | v, then v again on false, then w on true | depth 3; costs 1 (x v true) and 2 (x v false); after 2 steps the run is at a leaf | holds; depth > largest cost here | none |
| The *Needs* lines of Part VI (R01) | the README; a copy with § before the 122 ids | three roadmaps read and Part VI absent; four read with Part VI, 0 findings | citations unread as written | R01 |

**Supplier citations of the sections the repair changed.** Part VI was read at the head of its open pull request, Part IV as its accepted design on the board, DecisionTreeComplexity on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 | yes | yes | on main the layer ends at 1.4; §1.5 is this package's unit, which takes the next free id ("1.5" occurs there only as "Huang, Theorem 1.5") |
| 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV 9.1 | yes (board design) | yes | processors, jobs, rosters and tasks |
| 3.2, 3.4, 3.5, 6.1 | ArithmeticTensorProductFormulaPartVI 1.2 | yes | yes | ports, frames, fabrics, goodness; R01 for the form |
| 3.2, 3.4, 3.5, 6.1 | ArithmeticTensorProductFormulaPartVI 1.3 | yes | yes | (i) Σ load = 2W on a good fabric, (ii) W ≤ potential; R01 |
| 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV 2.1, 3.1 | yes (board design) | yes | 2.1(vi): an integer coefficient of m bits and abs i ≥ n + m give 2^i·a ≈_n 0; encodings and gate counts |
| 3.5 | ArithmeticTensorProductFormulaPartIV 6.3 | yes (board design) | yes | prepared networks and unlanings |
| 6.1 | ArithmeticTensorProductFormulaPartIV 2.2 | yes (board design) | yes | balance certificates; (i) the cut |
| 6.1 | ArithmeticTensorProductFormulaPartVI 3.1, 3.2, 3.3 | yes | yes | markets with costs > 0 and shapes; layouts, plans, patterns; validity; R01 |
| 6.1 | ArithmeticTensorProductFormulaPartVI 3.5, 3.6, 3.7 | yes | yes | 𝒞-quotes; fair fees (Σ φ ≤ A·mass); kept widths, best mode, piles, outcomes; R01 |
| 7.1 | ArithmeticTensorProductFormulaPartVI 1.5, 2.3 | yes | yes | repacking along an additive bijection; mixers of type (n, h, k, l); R01 |
| 7.1 | ArithmeticTensorProductFormulaPartVI 2.5, 2.6, 2.7 | yes | yes | 2.5(iii): a deck of N = (n + l + 1)·2^k mixers; dispersion; scores, banks, 2.7(v); R01 |
| 7.1 | ArithmeticTensorProductFormulaPartVI 3.1, 3.4 | yes | yes | shapes with S, A, R, L, C, T; stencils and moves; R01 |
| Scope | ComparisonSortingAndSelection (no section) | on main | yes | owner of comparison trees; nothing restated |

The other citations of Part VI (3.8, 6.1, 7.1, 7.4, in 8.5, 9.1, 9.4, 9.5, 11.1, 11.2) I read at the same head as well: 3.8(d)–(f) are soundness with the constants C and tax and the count #(B × Y × 𝔽₂^k), strategies with factors 1 and 1/4 and #D_0 ≥ 6, and the strategy class; 6.1(a) is the 𝒞-mesh with the centre property at mean distance 3; 7.1 is (M_𝒞) with max(2, d)^r and (M) at 𝒞_ℚ; 7.4(iv′) gives every cost a strategy under (M). Part VI's own list of consumers names this roadmap for the conclusion under (M), and its table of labels gives the ids used here. For the citations of Part IV in the sections no repair touched I rely on the first round's table, whose rows say what each section states; every cited id is a heading of the accepted design (1.1, 1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 6.1–6.4, 8.1, 9.1, 9.4, 10.1–10.3).

**Supplier order.** Dependency check: `depcheck: 84 roadmaps, 333 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check, on the README as it stands: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. R01 says what the second line does not cover. In the merge order Part VI and Part IV both stand before this roadmap. No gap and no "must provide" line anywhere.

**The addition to DecisionTreeComplexity.** One unit, for a roadmap on main, at the end of Layer 1 with the next free id, in the form of the layer's units (a `###` heading, prose with backticked names, Checks, `*Needs:* 1.1.`), with no record line and no source line; clauses (a)–(c) follow by the inductions its Route names. The bullet the repair added (comparison trees) states a true correspondence, names what the unit covers, and asks nothing of the supplier; its last sentence is C01. The declarations are unchanged since the first round and elaborate. No open pull request and no other package adds a unit to that layer; the open DecisionTreeComplexityPartII (degree, composition, monotone and symmetric functions, separations) has no tree with values and no cost on an input.

**Duplication.** Searched by object at the open heads and on main: query trees, decision trees with values, the feedback class, honest sellers, reserved properties of dictionaries: stated nowhere else. Signed digits are BooleanCircuitsAndBitArithmetic §4.4, cited and not restated. Fabrics, mixers, patterns, fees and strategies are Part VI's and are cited. In the pinned libraries the one neighbour is the comparison tree, now cited.

Overlap check: read ArithmeticTensorProductFormulaPartVI, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalization, ArithmeticTensorProductFormulaPartIII, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices; 𝒞-meshes, the hypothesis (M), strategies from meshes, fabrics, mixers and the deck: ArithmeticTensorProductFormulaPartVI (its §§6.1, 7.1, 7.4, Layers 1–3), which leaves the conclusion under (M) to this roadmap in its scope; signed digits: BooleanCircuitsAndBitArithmetic; flats: ArithmeticTensorProductFormulaPartIII; comparison trees: ComparisonSortingAndSelection; nothing owned twice.

Downstream use: the feedback class (11.1), which ArithmeticTensorProductFormulaPartIV §8.1 states and ArithmeticTensorProductFormulaPartIX consumes, 7 clauses: k ≥ 1 and scales → PartIV §1.1; no flat over ℚ on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 on ArithmeticTensorPricesPartII §8.4; Large_k → PartIV §1.2; Feedback → PartIV §6.4; the strategy class → PartVI §3.8(f), with PartVI §7.4(iv′) under meshes; the stamp class → PartIV §10.3; the deployment class → PartIV §9.4. In Lean: not statable, for the docstring's reason; no trial statement can be written against carriers no importable file has.

Downstream use: one step of a strategy (8.5), 6 clauses: a sound move → PartVI §3.8(d); the size bound τ → 9.1 (complexity) and 7.1; fitting offers → PartIV §10.3; a stock at (weight, limit) → 3.4; Advance on three slots → 1.3 and 8.4; the inequality on y → 8.5 itself.

Filed text: 12 sections compared (board issue 40869); departures: none. §§1–12 are carried in 1.1–1.4, 2.1–2.4, 3.1–3.5, 4.1–4.3, 5.1–5.3, 6.1, 7.1–7.5, 8.1–8.5, 9.1–9.5, 10.1–10.5, 11.1–11.3 and 12.1–12.2 with their statuses; the filed addition to DecisionTreeComplexity §1.1 is the unit 1.5; the end goals of the filed "Why it matters" are the first sentence of the Summary. The narrowed *Needs* lines of the repair cite the sections used out of the filed ranges, which is no departure. Beyond the filed text: 1.1(ii), the per-scale forms 9.3 and 10.5, the convention on 𝒞_ℚ, the Checks, and the comparison-tree sentences; the rows above cover them.

Source independence: 22 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings; the docstrings of Draft.Sound, of scan, of gate_bound and of risk; the header comment of Tune.lean; ATG Lemma 10.1 and display (15.2); OAI26 Lemma 13.3), none shared beyond names, formulas and constants (longest run 9 words, ATG line 1955, a formula in words); largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent.

Research link: 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

## Not verifiable

- ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c), named in 11.3 and in the list of consumers (on no *Needs* line): the board holds that part's filed text and the review of its design, not the design itself, so I could not open the two clauses. The review of that design speaks of its 2.1 and 2.2(c) with the content 11.3 gives them.
- ArithmeticTensorProductFormulaPartV §6.1, on the *Needs* line of 11.2: Part V is a design on the board that is not yet accepted and is not in the merge order, so the dependency check tests no edge to it. I read the design: its 6.1 defines the mesh as 11.2 says, and its 1.3(vi), 2.3(e) and 6.4(e) state what 11.3 says of them.
- OAI26lib was read as text and not built. "Proved in the library" was checked as the presence of a closed term at the declarations of the sample table, not for the files outside the sample.
- The by-hand inequalities of 2.4, 7.4, 7.5 and 8.5 were recomputed in orders of magnitude from the relations of a scale that the README quotes, not derived line by line.

Automatic checks set aside as false positives: the three citations reported as found nowhere (PartIV §2.2, PartV §6.1, PartIX §2.2) are of parts that exist on the board; the first two I opened in their designs, the third is the first item above.

## Source issues

- none

## For the human reviewers

- Process: R01 re-raises the first round's F01 for Part VI only; its repair is now a mechanical change of 28 lines that passes the section check, so a fix round can apply it without waiting for anything.
- Process: Parts IV and V are still board designs, so their 120 citations (118 and 2) cannot carry signs and pass the section check until those parts are submitted. Whether this package waits for them is yours to decide.
- Licence: the addition's `ValuedDecisionTree` with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind` has the shape and one name of `Tree`, `eval`, `time`, `bind`, `eval_bind`, `time_bind` in openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press/Tree.lean (Apache-2.0).
- Scope of the result: README 11.3 says that 11.1 holds vacuously once ArithmeticTensorProductFormulaPartIX §2.2(c) is proved, and that the hypothesis (M) of 11.2 is not known to hold.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fa67883d64ab5f547056fa197f1b061b6c27ebf9", "job": "REV-PKG-ArithmeticTensorProductFormulaPartVII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
