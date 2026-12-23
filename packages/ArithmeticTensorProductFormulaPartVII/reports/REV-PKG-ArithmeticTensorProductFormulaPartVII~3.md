<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43220#issuecomment-7973808852 -->
Review (claude) of 906c8ef

Verdict: accepted

**Source independence:** 24 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings; six further docstrings and comments of the library: Tape, Reserved, Draft.Sound, Compressed, the legality of a branch and the head of Tune.lean; ATG Lemma 10.1 and display (15.2); OAI26 Lemma 13.3), none shared beyond names, formulas and constants (longest run 9 words, ATG line 1955, a formula in words); largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent.

**Research link:** 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the second round is repaired: the citations of Parts IV and VI now carry their section signs, all of them resolve at the heads of the two open roadmaps, and the sections they cite state what is used. The mathematics of the fifteen sampled sections agrees with the library files, the by-hand inequalities recompute, and both Lean files elaborate. There are two small corrections and no format note; neither blocks.

## The second round, remark by remark

- **F01 (P2), the citations of ArithmeticTensorProductFormulaPartVI without a section sign: repaired, and the same repair made for Part IV.** The lines now read, for example, "*Needs:* §3.1; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3." (3.2) and "*Needs:* §§1.1 and 1.2; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.1; …" (1.3). I compared the README before and after the repair with every `§` removed: the two texts differ in one line only, the scope paragraph that C01 rewrote. No bare id of Part IV or Part VI remains on a *Needs* line or in a Dependencies paragraph (0 occurrences), and the section check now reads both parts at their open heads and reports nothing. Part V is still neither on main nor an open roadmap, so its two citations (the *Needs* line of 11.2 and the Dependencies of Layer 11) keep the form the earlier repair gave them; the reason given then still holds for that part, and the point is with the maintainers (last section).
- **C01, "A tree on bits is not a comparison tree": repaired, in both places.** The scope now ends "On the variables Fin n × Fin n the correspondence is one to one on trees, and what differs is the inputs: an input of {0,1}^(Fin n × Fin n) that comes from no order of the items, such as one whose bits at (0, 1) and at (1, 0) are both 1 (n ≥ 2), is an input of the trees of DecisionTreeComplexity §1.5 and of no comparison tree; and a tree over other variables, such as the bits of an inbox, is no comparison tree", and the last bullet of the unit added to DecisionTreeComplexity says the same without the inbox, which that roadmap does not define. Both sentences are true (rows of the table below).

The repaired pattern in the rest of the package: every citation of another roadmap on a *Needs* line or in a Dependencies paragraph now carries the roadmap's full name and a sign, apart from the two of Part V.

## C01 — The route of 7.4 bounds one score, while the number reported and voted on is a bank, the sum of the scores over the new lanes

A reader who follows the route of 7.4 to the sentence "by hand both are below rad" has a bound for a port total and for the score of one pack, but 7.4(i) asserts that the banks are below rad, and a bank is a sum of scores: by ArithmeticTensorProductFormulaPartVI §2.7, bank(μ, b) is the sum over the lanes y ∈ 𝔽₂^h × 𝔽₂^lo of the scores of the packs, and the survey lap of 7.5 records one score per lane, so the statistic that a report must hold below rad is that sum. The library bounds the sum as well: its lemma that the survey sums fit (Pr/Protocol.lean, summary_eq) takes the bound of one score at every lane and then the sum over the lanes. The statement is true, with room: there are 2^(h + lo) ≤ H lanes, a score is at most (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)² ≤ 3M·M·M·M²·p^4004 ≤ p^4010, and p^4010 = 2^(4010·M·S) ≤ 2^(10·S²) = H because 401·M ≤ S; so a bank is at most H² < H⁸ = rad. Would the route say so: "a score is at most …, and a bank, the sum of at most 2^(h + lo) ≤ H scores, at most H times that; by hand a port total and a bank are below rad"? The Check of 7.4 on rad could then carry the bank beside the port total.

## C02 — The filed remark on what each form gives says of the flats of Part IX that they are proved in the collection's Lean development, and 11.3 leaves that clause out

The filed text (board issue 40869, its §11, the paragraph "What each form gives") says that Part IX §2(c) states that every ℝ^n carries a flat over ℚ, adds in a parenthesis that this is proved in the collection's Lean development and is T2 in that part, and points to the Remarks of that section for the use of 11.1 inside the proof by contradiction. The first paragraph of 11.3 carries the statement as a citation of its owner ("ArithmeticTensorProductFormulaPartIX §2.2(c) states that every ℝ^n carries a flat over ℚ") and the conclusion drawn from it, word for word in substance, but not the parenthesis or the pointer. Nothing false results, and the status belongs to Part IX's section, so I do not count it as a departure; but a reader of 11.3 cannot tell from it whether the vacuity of 11.1 is a hypothetical or the family's actual conclusion. Would the sentence carry the filed clause, as the status that ArithmeticTensorProductFormulaPartIX §2.2(c) has there? I could not open that part (see Not verifiable), so the wording of the status is the filed text's, not one I checked.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, run from the content repository: exit 0, no message. The file declares nothing; its one import exists at the pin. No `set_option`, no sorry'd data, no machine path, no gap wording and no HTML comment in any file of the folder. The supplier's `TauCetiRoadmap/DecisionTreeComplexity/Suggested.lean` on main followed by `additions/dtc-decision-trees-with-values.lean` elaborates with `sorry` the only warning, and `#check @name` on the four added theorems gives the statements of the unit, with `V α β : Type*` explicit in each signature and no section variable to lose: `(T.bind k).eval x = (k (T.eval x)).eval x`; `(T.bind k).cost x = T.cost x + (k (T.eval x)).cost x`; `(subtreesBelow n T).length < 2 ^ n`; `T.cost x ≤ t → (step x)^[t] T = leaf (T.eval x)`.

**One-tactic probe.** The package's file has no theorem. Each of the four theorems of the addition, with its body replaced by `first | rfl | simp | infer_instance | decide | omega`, fails to elaborate: none is padding.

**Headline theorems.** From the Summary: composition (1.4), one step of a strategy (8.5), the press at one scale (9.3, 10.5), the feedback class (11.1, 11.2). None is statable at the pins: stages, drafts, scales, processors, dictionaries, fabrics and prepared networks have no counterpart in the pinned Mathlib or Tau Ceti, and the roadmaps that state them (Parts IV and VI) are open pull requests whose modules may not be imported. The module docstring names each headline with the carriers it lacks; nothing stands in for one.

**Names at the pin.** Tau Ceti: `TauCeti.CompTree`, `.eval`, `.cost`, `.bind`, `.eval_bind`, `.cost_bind` (TauCeti/Combinatorics/ComparisonTree/Basic.lean; `eval` and `cost` follow `l` when `x i < x j`); `TauCeti.DecisionTree`, `.eval`, `.depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean). Mathlib: `Nat.card_fun` (SetTheory/Cardinal/Finite.lean), `Finset.prod_univ_sum` (Algebra/BigOperators/Ring/Finset.lean), `Fintype.prod_sum_type` and `Fintype.sum_prod_type` (Data/Fintype/BigOperators.lean), `Function.extend` and `Function.Injective.extend_apply` (Logic/Function/Basic.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `Nat.clog` and `Nat.clog_zero_right` (Data/Nat/Log.lean), `SignType` (Data/Sign/Defs.lean). All exist as cited. The README attributes no backticked name to this roadmap.

**Sources: the seeded sample.** Each section was read against the library file named, at commit 25d68c0. No locator is flagged by the author as unverified.

| target | library declarations read | agrees? |
| --- | --- | --- |
| 1.1 Tapes | Pr/Tape.lean: Tape (an embedding of I into the scratch bits, a bijection of I → Bool with X), get, fee, card, Before, After, fee_le (`fee ≤ pageCount * d * q`), fiber, join, get_join, fee_join, Tape.uniform | yes |
| 1.2 Slots and reserved properties | Pr/Keys.lean: keyspace = p^500, slots (an embedding of Fin p × the words of p^500 bits into the keys), part (0 off the image), Reserved (`l ≤ h` and a dictionary d such that agreement at every size and every key of slot in [l, h) gives P), exists_dict, and, dedicate (`Nat.clog 2 (Nat.card A) ≤ keyspace`, `n < p`) | yes |
| 1.3 Stages, drafts, soundness | Pr/Stage.lean: charge, rent = T²/p⁵, floorAt, aim = 64·r·E, quality = 32·r·E − n, Stage, audit, Draft, plan, pay, Sound (eleven fields, in the README's order), Advance, Run (`0 < n`) | yes |
| 2.2 Processors from trees | Pr/Scan.lean: Stays, next, hull, card_hull (`< 2 ^ n`), processor (pool of at most 2^stateBits trees; `time ≤ 8 * ar * q` and Stays) | yes; n_st = p^4096 in ArithmeticTensorProductFormulaPartIV §9.1 |
| 3.4 Headers, stocks, stages | Pr/Stock.lean: Stock, radius = E·H^20, Header, row, Valid (thin, good, small, load ≤ loadCap, potential ≤ limit), value, stage, Valid.W, far (`aim + limit ≤ natAbs exponent`); Pr/Table.lean: word = p^128, strip = T²/p^13, Offset, Placement | yes |
| 3.5 The seed | Pr/Start.lean: origin, big = E·s^500, fmt (n = hi, progress 1), start (weight.a ≤ M, weight.b ≤ M, big ≤ limit, an embedding of the prepared directions into D; `Advance origin (stage weight limit) 0 1`) | yes |
| 4.3 Honest sellers | Pr/Offer.lean: Seller, Honest (`N * mass ≤ cap → B * mass ≤ cap → Good`), seller (from Offers at the bounds cap, cap) | yes |
| 5.2 Signed digits | Pr/Digit.lean: digits_exist (`abs z < 2 ^ n`), Gate.digit, Row.digit, Row.digit_small, Row.digits, next (`pile * 2 < n`) | yes |
| 7.5 The survey jobs | Pr/Survey.lean: record (port widths of the pack of mixer 0, the score of the pack of each mixer), vote, wins_vote, census, surveyor (reserved in [n, n + 1), n < p), survey, survey_uses (≤ rent); Pr/Protocol.lean: tell, summary = fill, summary_eq, verified; Pr/File.lean: fill (modulo rad), fill_eq, claims_iff | yes; C01 for the route of 7.4 |
| 8.1 The draft of a layer | Pr/Branch.lean: change, exponent (with a fallback), header, update, Memory.decode, seed, branch, legal; Pr/Layer.lean: staff (reserved in [n, n + 3)), jobs, draft | yes |
| 8.3 Children of legal branches | Pr/Protocol.lean: shift, ext, term, near (the cut at goal with the clauses low and high through risk(N, W) ≤ risk(N, limit), then the shift by the exponent inside the window) | yes |
| 9.2 The iteration | Pr/Iteration.lean: cycles = 501·S, steps, base, drift = x/r³, bar, At (Run on 1 + 3·l slots), Tuned.room, first, advance, cycle (`z * drift x + 4 * slack ≤ base j`), finish, compressed; Pr/Tune.lean: low = r^10000, high = r^30000, size, complexity, Fits, Tuned, Armed, armed | yes |
| 10.3 Tasks from a run | Pr/Finale.lean: weight, order, cheap (fee ≤ E), order_gates, uses (`n * rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000`), sum_eval, tasks (`n < p`, Near at 10·r·E) | yes; quota = T² − T²/r^1100 and n_ex = T² − T²/r^1000 in ArithmeticTensorProductFormulaPartIV |
| 11.1 The library's form | Pr/FeedbackAPI.lean (`1 ≤ k`, no flat at k + 1, Large k Feedback); Pr/Result.lean (the instance from the three classes; the bound on k unused) | yes |
| 11.3 What each form gives | Pr/Tune.lean: armed (the strategy from the strategy class at k + 1, rates and taxes from the stamp class, M ≥ complexity⁸, then dS beyond the taxes); Pr/Compressed.lean; ArithmeticTensorProductFormulaPartVI §§7.1 and 7.4 with their Remarks | yes for these; Part V and Part IX under Not verifiable |
| 12.1 (manuscript locators) | ATG: Section 10.1 on p. 38, Lemma 10.1 on p. 39, Section 15.3 on p. 71, display (15.2) on p. 72; OAI26: Theorem 13.1 on p. 63, Lemma 13.3 on pp. 68–69 (running heads) | yes |

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i), Checks | I = ∅; one bit for both coordinates of {0,1}² | fee 0 and 2^vol scratches read the one element; 01 read by 0 scratches against 2^(vol − 2) | holds; distinct bits needed | none |
| 1.2, Checks | [l, l); l > h; A = ∅ | agreement on no key constrains nothing; `l ≤ h` fails; clog 2 0 = 0 ≤ p^500 | hold | none |
| 1.3(i) | n > 0 | qual(n) = 32·r·E − n ≤ 64·r·E = aim, and closeness passes to a smaller precision (Part IV §2.1(i)) | holds | none |
| 1.4(i) | l = 0; the precision count | (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1; width ≤ p·(E/H)·2^(10⁹·dp) ≤ E as (10⁹ + 1)·dp ≤ dH = 10·S²; fee ≤ 2k·(P/q/T)·n·(T²/p^13)·q ≤ 2k·n·E/p^13 ≤ E; aim − 2E ≥ 32·r·E iff r ≥ 1; qual(n + l) < qual(n) strictly, as Part IV §2.1(v) asks | holds; l > 0 needed | none |
| 2.2, Checks | n = 0, 1, 2; Q = {T} | 0 < 1, 1 < 2, 3 < 4; the subtrees of a node T are not T | hold | none |
| 2.4(i), by hand | the two bounds | (q/p^300)·p^256 ≤ q; log₂ of the pool bound ≤ dH + p^256 + (p^32 + 1)·(8·dH + 1) ≤ p^4096; p^400 + p^32·8·dH ≤ p^500 | hold | none |
| 3.4(i), Check | limit 0, exponent −aim and aim − 1 | 2^(−aim) ≤ 2^(−aim) with d = 0; abs(2^(aim − 1) − 2^aim·d) ≥ 2^(aim − 1) > 2^(−aim) for every integer d, by the definition of ≈_z in Part IV §2.1 | sharp | none |
| 3.5, Check | the unlaning | hi + lo + bl = dH; H/q = 2^(20·dp) = 2^hi (Part IV §1.1) | bijection | none |
| 4.1, Check | the empty tile | value 1; a one-term family 1 with counters 0 has mass 0 (Part IV §2.2(iv): abs 1 ≤ 2^0, 1 ∈ 2^0·ℤ); fair: 0 ≤ N·0 and 0 ≤ x + ε·0 + N·0 + tax (Part VI §3.6) | good panel | none |
| 4.2(i) | a market of a shape | costs > 0 (Part VI §3.1), so no marked wire and μ = 0: the right side of Part IV §10.1(c) is x; directed connectedness of Part VI implies the connectedness of Part IV §10.1 | implication holds | none |
| 5.2, Checks | m = 0, 1, 2 | m = 0: the sign 0 only; m = 1: −1, 0, 1 and not 2; 1 = 1 + 2·0 = −1 + 2·1; BooleanCircuitsAndBitArithmetic §4.4(ii) at m − 1 gives abs z ≤ 2^m − 1 | hold | none |
| 6.1 | W = 0; N = 0, W = 1 | risk 0; risk = 1 + 1·2 = 3; masses (N + 1)·Σ load = (N + 1)·2W, plus W = ⌈log₂ 2^W⌉ for the sum over assignments; the cut is Part IV §2.2(i) at m = risk | holds | none |
| 7.4, route | the bank | score ≤ (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)² ≤ p^4010; bank ≤ H·p^4010 ≤ H² < H⁸; port total ≤ H·p^2002 ≤ H² | statement true; route one step short | C01 |
| 7.5, by hand | the hypotheses of 2.4 | 2^(h + lo) ≤ 2^(lo + 20·dp) ≤ 2^(lo + 1700·dp) = q/p^300; N₀·2^k ≤ (dH + 1)·M² ≤ p³ words of p^128 bits, p^131 ≤ p^256 queries; 2·#D + N₀ ≤ p^32 | hold | none |
| 8.3, by hand | the sizes | mass ≤ 2^k·loadCap ≤ τ·p^2002 ≤ p^2003; N·mass, tax·mass ≤ p^2004 ≤ cap = p^2040; pile of a box ≤ (2N + 1)·mass ≤ 3τ²·loadCap; of a cell ≤ 3τ³·loadCap ≤ τ^100·progress·p^2001; 2·pile ≤ 2·p^2002 < cap; precision goal − (aim + limit) = aim | holds | none |
| 8.5 | x = E/r^4000; r = 128, 129 | goal ≤ (256·r^4001 + 1)·x ≤ r^4002·x for r ≥ 257; risk(N, x) = (2N + 3)·x; L·(budget + 1) > r^9991·x; H·(budget + 1) > r^29991·x; C·2·x/r⁹ + C·(p + 1)·progress·E·s^400/p^2000 ≤ x/r⁶; Check: 128² = 16384 < 16385, 129² = 16641 ≥ 16513 | holds; the next format is a format (#J′ ≤ τ²·progress, #B′ ≤ τ·#B) | none |
| 9.2 | Cycle at the last phase; First | bar(x, last)/4 + bar/r⁶ ≤ x/2 iff last·x/r³ + 4·bar/r⁶ ≤ x, and the README's bound by base(j) = x/2 is stronger and holds as last < M < r; target·s ≥ 2E − s ≥ E as s ≥ 2·r^4000; 100·τ·steps ≤ 50100·τ²·S ≤ M·S = dp | holds | none |
| 9.3, 10.4 | the slots | n = 1 + 3·steps, n + 2 ≤ p; the run to the indexed stage has n + 1 < p slots, as 10.3 asks | holds | none |
| 10.3, Checks | n < p | n·rent < T²/p⁴; n·rent + (T² − T²/r^1000) + T²/r^1500 ≤ T² − T²/r^1100, the quota of Part IV §9.1; 32·r·E − n ≥ 31·r·E ≥ 10·r·E | hold | none |
| 11.1, 11.2 | k = 0; k = 1 | no scale has dimension 0, so Large_0 holds of anything; at k = 1 the hypothesis of 11.1 is false, since ℝ² carries a flat (Part III §2.1, its Remark), so 11.1 is vacuous there, as 11.3 says of every k | hold | none |
| Conventions, 𝒞_ℚ | a smaller family | Part VI §3.5: a 𝒞-quote is a 𝒞′-quote; §3.6: fair for 𝒞′ is fair for 𝒞; §3.8: sound for 𝒞 is sound for 𝒞′ | "more quotes, fewer fair fees, weaker soundness" true | none |
| Scope, comparison trees (changed) | trees of depth ≤ 1 over Fin 2 × Fin 2, one value; y(0, 1) = y(1, 0) = 1; t = node 0 1 (leaf a) (leaf b) at x = (3, 5), (5, 3) | 1 + n² = 5 trees on each side; x 0 < x 1 and x 1 < x 0 cannot both hold; a and b on both sides with t₀ = r, t₁ = l, cost 1 | true | none |
| Addition 1.5(a)–(c), Checks | T = leaf a; n = 0, 1, 2; v, v again on false, then w | cost (k a) = 0 + cost (k a); list lengths 0 < 1, 1 < 2, 3 < 4, bound 2^(n+1) − 1; depth 3, costs 1 and 2 | hold | none |
| 11.3, first paragraph | the filed text beside it | the citation and the conclusion are carried; the status clause of Part IX's statement is not | carried as a citation | C02 |

**Supplier citations of the sections the repair changed.** The repair changed the form of every citation of Parts IV and VI, so every section that cites them is in the table. Parts IV and VI, BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartIII and ArithmeticTensorPricesPartII were read at the heads of their open pull requests, DecisionTreeComplexity on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4, 3.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | pages, exteriors, scratches, fetch; 2k·(P/q/T) pages by §1.1 |
| 1.2, 1.3, 2.1, 2.2, 2.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §9.1 | yes | yes | processors with states of p^4096 bits and output after 8·m·q steps; keys of p^512 bits; jobs, uses, rosters, tasks with the quota clause |
| 1.3, 1.4, 3.4, 3.5, 8.3, 10.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (i) monotone in z, (ii) sums at ⌈log₂ #I⌉, (iii) shifts, (v) transitivity strictly below both, (vi) far terms at abs i ≥ n + m |
| 1.3, 3.1, 3.4, 3.5 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, width, Gates(f, k) |
| 1.3, 1.4, 8.4, 10.3 | ArithmeticTensorProductFormulaPartIV §3.3 | yes | yes | rules 1–4 and rule 11 (ready encodings, 1024·width) |
| 1.4, 3.1, 8.5, 9.1, 9.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | the free and derived values; R ≥ 10^36·M, S = 2^dS, dp = M·S, dH = 10·S² |
| 9.4, 9.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §1.2 and §1.2(i) | yes | yes | four nested eventualities; conjunction and monotonicity; no scale of dimension 0 |
| 4.1, 4.3, 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | Bal; (i) the cut, (ii) transfer, (iii) products, (iv) one term, (v) sums |
| 7.3, 8.1 | ArithmeticTensorProductFormulaPartIV §4.2(iv) | yes | yes | batched lookup |
| 3.5, 9.1, 10.3, 10.4 | ArithmeticTensorProductFormulaPartIV §6.3 | yes | yes | prepared networks, coeff_g, g(υ, x), unlanings |
| 10.4 | ArithmeticTensorProductFormulaPartIV §§6.2 and 6.4 | yes | yes | plans; Feedback at precision 10·r·E with one worker and one unlaning |
| 11.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (F): for k ≥ 1, if (F_(k+1)) fails then Large_k(Feedback); its status names this roadmap's 11.1 |
| 10.4, 10.5, 11.1, 11.2 | ArithmeticTensorProductFormulaPartIV §9.4 | yes | yes | Deploy with exact equality, at every scale; the deployment class |
| 4.1, 4.2, 4.3, 8.5, 9.1, 9.2, 9.4, 9.5 | ArithmeticTensorProductFormulaPartIV §§10.1–10.3 | yes | yes | quotes with clause (c); keys with bounds w, b; sound forms; Offers; the stamp class, N before D, L, H and B after |
| 3.2, 3.4, 3.5, 6.1, 7.4 | ArithmeticTensorProductFormulaPartVI §§1.2 and 1.3 | yes | yes | frames, fabrics, goodness; (i) Σ load = 2W, (ii) W ≤ potential; weights a ≥ 1, b ≥ 0 |
| 7.2, 7.4 | ArithmeticTensorProductFormulaPartVI §1.4 | yes | yes | mixed: loss ≤ 8(k + 1)·energy |
| 7.1, 7.3, 7.4, 7.5 | ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7 | yes | yes | repacking keeps goodness, W, potentials; scores and banks; 2.7(v) |
| 7.1 | ArithmeticTensorProductFormulaPartVI §§2.3, 2.5, 3.1 and 3.4 | yes | yes | mixers; a deck of (n + l + 1)·2^k; shapes with S, A, R, L, C, T; stencils and moves |
| 4.1–4.3, 5.1, 6.1, 7.2, 8.3 | ArithmeticTensorProductFormulaPartVI §§3.1–3.7, as listed in each section | yes | yes | layouts, plans, patterns, validity; quotes for 𝒞; fees fair with (A, B); kept widths, best mode, piles, outcomes |
| 8.5, 9.1, 9.4, 9.5, 11.1 | ArithmeticTensorProductFormulaPartVI §3.8 | yes | yes | (d) soundness with C, tax and #(B × Y × 𝔽₂^k); (e) strategies, #D_0 ≥ 6, factors 1 and 1/4; (f) the strategy class at n > 0 |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | 𝒞-meshes with the centre property at mean distance 3 |
| 9.5, 11.2 | ArithmeticTensorProductFormulaPartVI §§7.1 and 7.4 | yes | yes | (M_𝒞) with max(2, d)^r and (M) at 𝒞_ℚ; (iv′) every cost has a strategy under (M) |
| 5.2 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes | (ii): strings of length m + 1 represent exactly abs z ≤ 2^(m+1) − 1 |
| 9.4 | ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4 | yes | yes | flats and (F_d); dual-test prices and their wire pseudometric |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 | yes | yes | on main the layer ends at 1.4; §1.5 is the unit this package adds, the next free id |
| 11.2 | ArithmeticTensorProductFormulaPartV 6.1 | no roadmap of that name yet | not checked | see Not verifiable; ArithmeticTensorProductFormulaPartVI §6.1 states the notion 11.2 uses |

No statement or *Needs* line relies on something named only in prose: the "cost rules", the "correctness of the design" and the classes are each cited by section or located in the library.

**Supplier order.** Dependency check: `depcheck: 85 roadmaps, 341 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)` and `sections: 0 finding(s) against 1707d8fc3336 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Parts III, IV and VI, ArithmeticTensorPricesPartII and BooleanCircuitsAndBitArithmetic all stand before this roadmap in the merge order. No gap and no "must provide" line anywhere. Part IV's and Part VI's lists of consumers name this roadmap for exactly the sections cited here, and Part VI's scope leaves the conclusion under (M) to it.

**The addition to DecisionTreeComplexity.** One unit for a roadmap on main, at the end of Layer 1 after 1.4, with the next free id (the only "1.5" in that README is a theorem number of a cited paper), in the form of the layer's units, with `*Needs:* 1.1.`, no record line and no source line; its record in `additions.json` gives the layer's heading as the supplier writes it. Clauses (a)–(c) follow by the inductions the Route names, and its three Checks are true (table). It is stated for any set of variables and any set of values, not for inboxes. The repair changed one sentence of its last bullet, which is true and asks nothing of the supplier. No open pull request and no other package adds a unit to that layer.

**Duplication.** Searched by object at the open heads and on main: "query tree" and decision trees with values in a set occur in no roadmap; the feedback class is stated once, in Part IV §8.1, which names this roadmap for its proof. Signed digits, fabrics, mixers, patterns, fees, strategies, meshes, scales, closeness and balance certificates are cited from their owners and not restated. In the pinned libraries the one neighbour of the added unit is the comparison tree, which the README cites with the map between the two.

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalization, CommunicationComplexity, ComparisonSortingAndSelection, ArithmeticTensorPrices; the statement of the feedback class, scales, closeness, balance certificates, tasks, deployment and the stamp class: ArithmeticTensorProductFormulaPartIV; fabrics, mixers, patterns, fees, strategies, 𝒞-meshes and the hypothesis (M): ArithmeticTensorProductFormulaPartVI, which leaves the conclusion under (M) to this roadmap; signed digits: BooleanCircuitsAndBitArithmetic; comparison trees: ComparisonSortingAndSelection; the protocols of CommunicationComplexity are two-party trees, another object; nothing owned twice.

Downstream use: the feedback class (11.1), stated in ArithmeticTensorProductFormulaPartIV §8.1 and consumed by ArithmeticTensorProductFormulaPartIX, 7 clauses: k ≥ 1 and scales → Part IV §1.1; no flat over ℚ on ℝ^(k+1) → ArithmeticTensorProductFormulaPartIII §2.1 on ArithmeticTensorPricesPartII §8.4; Large_k → Part IV §1.2; Feedback → Part IV §6.4; the strategy class → Part VI §3.8(f); the stamp class → Part IV §10.3; the deployment class → Part IV §9.4. In Lean: not statable, for the docstring's reason; no importable file has the carriers, so no trial statement can be written.

Downstream use: one step of a strategy (8.5), 6 clauses: a sound move → Part VI §3.8(d); the size bound τ → 8.5 and 7.1; fitting offers → Part IV §10.3; a stock at (weight, limit) → 3.4; Advance on three slots → 1.3 and 8.4; the bound on y → 8.5 with Part VI §3.8(d).

Filed text: 12 sections compared (board issue 40869); departures: none. §§1–12 are carried in 1.1–12.2 with their statements, statuses and citations, the filed addition to DecisionTreeComplexity §1.1 as the unit 1.5 at the end of that layer, and the citations of Parts IV, VI and IX at the ids those texts now have (Part VI's own table of labels gives §1 → 7.1, §4(d)–(f) → 3.8, §8(iv) → 7.4, §11 → 2.6, 1.5, 2.7). The end goals of the filed "Why it matters" open the Summary. C02 concerns a clause on the status of another part's statement, carried as a citation of its owner. Beyond the filed text: 1.1(ii), the per-scale forms 9.3 and 10.5, the convention on 𝒞_ℚ, the Checks, and the sentences on comparison trees; each is covered by a row above.

Source independence: 24 passages compared with 3 sources (the 15 sampled sections against the library's declarations and docstrings; six further docstrings and comments of the library: Tape, Reserved, Draft.Sound, Compressed, the legality of a branch and the head of Tune.lean; ATG Lemma 10.1 and display (15.2); OAI26 Lemma 13.3), none shared beyond names, formulas and constants (longest run 9 words, ATG line 1955, a formula in words); largest share OAI26lib, 42 of the 44 Locators lines; contents compared with OAI26lib: a folder of files with no table of contents, and the order of the layers is forced by their dependency lines (2.4 needs 1.2; 3.4 needs 1.3; 4.1 needs 3.2; 5.1 needs 4.1; 6.1 needs 5.3; 7.2 needs 6.1; 8.1 needs 7.5; 9.1 needs 8.5; 10.4 needs 9.1; 11.1 needs 10.4): independent.

Research link: 11.1 is the feedback class of the induction on the dimension by which the OpenAI collection obtains flats over ℚ on every ℝ^n, the input of its arithmetic statements toward order ≤ rank for elliptic curves; its manuscript counterpart is ATG (OpenAI, 2026), Lemma 10.1 and Section 15.3, unrefereed. Rests on the README's Summary and Layer 12, and on ATG as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by OAI26lib (openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance and fit; no refereed source states them. Field: mathematics, combinatorial constructions inside a number-theoretic induction.

## Not verifiable

- ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c), named in 11.3 and in the list of consumers (on no *Needs* line): the board holds that part's filed text and the review of its design, not the design, so I could not open the two clauses or the status that C02 speaks of.
- ArithmeticTensorProductFormulaPartV §6.1, on the *Needs* line of 11.2, and its §§1.3(vi), 2.3(e) and 6.4(e), named in 11.3: Part V is on the board only, with its filed text and reports and no design I could open this round, and it is not in the merge order, so the dependency check tests no edge to it. What 11.2 uses of a mesh is stated in ArithmeticTensorProductFormulaPartVI §6.1, which I read.
- OAI26lib was read as text and not built. "Proved in the library" was checked as the presence of a closed term at the declarations of the sample table, not for the files outside the sample.
- The inequalities between the numbers of a scale were recomputed by hand from the relations of ArithmeticTensorProductFormulaPartIV §1.1, in exponents, not derived line by line with floors.

Automatic checks set aside as false positives: the two citations reported as found nowhere (ArithmeticTensorProductFormulaPartV §6.1 and ArithmeticTensorProductFormulaPartIX §2.2) are of parts that exist on the board and are not yet roadmaps; they are the first two items above.

## Source issues

- none

## For the human reviewers

- Process: ArithmeticTensorProductFormulaPartV is not yet a roadmap, so its two citations (the *Needs* line of 11.2, the Dependencies of Layer 11) are unsigned and unchecked. Once it is submitted they take `§6.1`; whether the port waits for it is yours to decide.
- Process: the section citations make this package depend on two open pull requests, ArithmeticTensorProductFormulaPartIV and ArithmeticTensorProductFormulaPartVI, both earlier in the merge order.
- Licence: the addition's `ValuedDecisionTree` with `eval`, `cost`, `bind`, `eval_bind`, `cost_bind` has the shape and one name of `Tree`, `eval`, `time`, `bind`, `eval_bind`, `time_bind` in openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press/Tree.lean (Apache-2.0).
- Scope of the result: README 11.3 says that 11.1 holds vacuously once ArithmeticTensorProductFormulaPartIX §2.2(c) is proved, and that the hypothesis (M) of 11.2 is not known to hold.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "906c8efddab6b4930d407583df600fb9685f014b", "job": "REV-PKG-ArithmeticTensorProductFormulaPartVII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
