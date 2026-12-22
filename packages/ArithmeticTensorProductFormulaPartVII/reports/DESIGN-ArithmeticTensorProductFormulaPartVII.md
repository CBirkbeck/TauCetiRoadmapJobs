# Report: DESIGN-ArithmeticTensorProductFormulaPartVII

**Result.** I wrote `packages/ArithmeticTensorProductFormulaPartVII/design/README.md` and `packages/ArithmeticTensorProductFormulaPartVII/design/plan.json`, and kept `packages/ArithmeticTensorProductFormulaPartVII/sources.toml` (three certified sources, unchanged). The worker's plan validator returns no problems. Its summary line: "design of ArithmeticTensorProductFormulaPartVII: 12 layers, 45 targets, 32 tests, 1 gap (1 for suppliers)". No source is missing, so there is no `needs-references.toml`.

## What the design covers

The design restates the second half of the collection's press, as the filed text asks: protocols, query trees and validators, stocks and the seed, one layer of the press, the iteration, the last pass, and the instance of the feedback class. It has twelve layers, and Layer N holds the filed §N, as the family's accepted Part III design does. Each layer is divided into sections k.n:

| Layer | Sections | Filed |
| --- | --- | --- |
| 1 protocols | 1.1 tapes, 1.2 slots and reserved properties, 1.3 stages, drafts, soundness, Advance and Run, 1.4 composition | §1 |
| 2 query trees | 2.1 query trees and reading, 2.2 processors from trees, 2.3 scans, 2.4 reports, marks and validators | §2 |
| 3 formats and stocks | 3.1 formats, 3.2 gates, rows and eval, 3.3 lines and letters, 3.4 headers, stocks and stages, 3.5 the seed | §3 |
| 4 stamps | 4.1 tiles, tickets, sheets and panels, 4.2 quotes of a tile, 4.3 honest sellers | §4 |
| 5 regrouping and digits | 5.1 packed rows, exchanges and the raw row, 5.2 signed digits of a row, 5.3 digits of the raw row | §5 |
| 6 the auction | 6.1 the auction and its cut | §6 |
| 7 the turn | 7.1 turns, 7.2 protocols, 7.3 survey, vote and design, 7.4 the voted repacking, 7.5 the survey jobs | §7 |
| 8 one layer | 8.1 the draft of a layer, 8.2 correctness, 8.3 children of legal branches, 8.4 one layer, 8.5 one step | §8 |
| 9 iteration | 9.1 definitions, 9.2 the iteration, 9.3 Armed ⇒ Compressed (added), 9.4 the library's form, 9.5 under meshes | §9 |
| 10 last pass | 10.1 the indexed stage, 10.2 indexing, 10.3 tasks from a run, 10.4 feedback at one scale, 10.5 Armed ∧ Deploy ⇒ Feedback (added) | §10 |
| 11 the instance | 11.1 the library's form, 11.2 under meshes, 11.3 what each form gives (remark) | §11 |
| 12 manuscripts | 12.1 what ATG and OAI26 state, 12.2 the nine differences | §12 |

The filed addition to DecisionTreeComplexity is planned as a new section, DecisionTreeComplexity §1.5, at the end of that roadmap's Layer 1 (plan gap `dtc-decision-trees-with-values`). The README writes it out in full under "Exact supplier contracts". Sections 2.1 and 2.2 cite it.

The design has no `Suggested.lean` at this stage. For the package, the headline theorems whose definitions are light enough to state against the pins are:
- the fibre count of tapes (1.1);
- reservations in slots, with dictionaries as maps on keys (1.2);
- composition (1.4), over abstract stages;
- the scan theorem (2.3);
- the signed-digit expansion of rows (5.2).

The class forms (9.4, 11.1, 11.2) are stated in the vocabulary of Parts IV and VI, which no pinned library has. The package should explain this in its README rather than restate those parts' definitions.

## Suppliers and how they are cited

- **Parts IV, V and VI.** When the job started, each had only a triage file on the board: no README, not in the merge order, no open pull request. Their DESIGN jobs ran at the same time as this one. By the time this design was written, each had a design README in progress on the board, not yet submitted. All three keep the filed clause labels inside their sections:
  - Part IV and Part V: Layer k is the filed §k.
  - Part VI has its own layout and a label table under its "Downstream consumers".

  So I cite them at the ids of those designs, not at the filed numbers. A filed id such as "Part VI §4(b)" would be read as Part VI's Layer 4 (bills), which is the wrong layer. The translation:

| Filed | Cited as |
| --- | --- |
| Part IV §1(a), §1(b), §1(i) | ArithmeticTensorProductFormulaPartIV §1.1, §1.2, §1.2(i) |
| Part IV §2(a)(x), §2(b)(x) | §2.1(x), §2.2(x) |
| Part IV §3(a), §3(c), §4(iv) | §3.1, §3.3, §4.2(iv) |
| Part IV §6(a)–(b), (c), (d), (e) | §6.1, §6.2, §6.3, §6.4 |
| Part IV §8(F) | §8.1 |
| Part IV §9(a)–(c), §9(d) and its statement | §9.1, §9.4 |
| Part IV §10(a)–(c), (d), (e)–(f) | §10.1, §10.2, §10.3 |
| Part V §6, §6(e), §1(vi), §2(e) | ArithmeticTensorProductFormulaPartV §6.1, §6.4(e), §1.3(vi), §2.3(e) |
| Part VI §1 (the hypothesis (M)), §8(iv) | ArithmeticTensorProductFormulaPartVI §7.1, §7.4 |
| Part VI §2(a), (b), (c), (i), (ii); the notation (packets) | §1.2, §1.3, §1.4, §1.3(i), §1.3(ii); §1.1 |
| Part VI §3(a)–(d); §4(a), (b), (c), (d)–(f) | §§3.1–3.4; §3.5, §3.6, §3.7, §3.8 |
| Part VI §10(iii); §11; §11(iv); §11(v) | §2.5; §§1.5, 2.6, 2.7; §1.5; §2.7 |
| Part VI §8 (its paragraph on (M)); §12 | §7.4 (its Remark on (M)); Layer 8 |

  - Checked mechanically. I copied the three drafts as they stood at 05:41 UTC and built a scratch clone of the content repository with them, Part III's accepted design, the BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII heads, a stub DecisionTreeComplexity §1.5, and this README. The content repository's `check_sections.py` gave "0 CYCLE, 0 UNRESOLVED, …; 0 errors".
  - Negative control: renaming Part IV's heading 9.4 brought back 4 UNRESOLVED lines. The clone was deleted.
  - Each draft's own consumer list names the sections this design cites. Part IV's lists "2.1(i)–(iii), (v), (vi), 2.2(i)–(v), 3.1, 3.3 and 4.2(iv)), 6.1, 6.3 and 6.4, … 8.1 …, Layer 9 and Layer 10". Part V's lists "1.3(vi), 2.3(e), and 6.1 and 6.4(e)". Part VI's lists Layers 1 and 3, 2.5, 2.7, 7.1 and 7.4.
  - These are drafts. If a review renumbers them, the citations must follow. The translation is one table, kept with the job's scratch tools.
- **Part III.** §2.1 (flats) is cited where the statements say "no flat over ℚ on ℝ^(k+1)" (9.4). That is the failure of (F_(k+1)). Part III is in the merge order, with an accepted design.
- **ArithmeticTensorPricesPartII §8.4** (open pull request #6991, head 571f6d5): dual-test prices and their laws.
- **BooleanCircuitsAndBitArithmetic §4.4** (open pull request #7729, head 9cb6560). The filed "BCBA §4(d)(ii)" is 4.4(ii) there. Its strings of length m + 1 represent exactly |z| ≤ 2^(m+1) − 1, so m digits represent |z| ≤ 2^m − 1, as 5.2(i) needs.
- **DecisionTreeComplexity** (on main): §1.1, and the planned §1.5. `roadmaps overlaps DecisionTreeComplexity` finds no open pull request that changes it, and no id it cites that a pull request drops. DecisionTreeComplexityPartII (#3330) plans full degree, sensitivity and separating functions, not general trees.
- **Part I** (the base) is not cited directly. Its vocabulary reaches this part through Parts IV–VI.

## Ownership, by object

I searched main and the open roadmap pull requests with `roadmaps grep -i --readme-only`:
- "query tree", "prepared network", "signed sum…verif", "subtrees at depth" and "cost on an input": no match anywhere.
- "feedback class": only the feedback classification of LinearSystemsAndControl, which is unrelated.
- "branching program": only algebraic branching programs (AlgebraicCircuitsAndValiantsClasses).
- "values in any set": only a first integral in MathematicalBilliards.
- "reserved in": generic phrases only.

The triage's comparison with the board's open targets stands: Part VI is adjacent, and the other families with "advance", "stock" or "press" in their vocabulary restate other folders.

Two ownership points were settled with the in-progress designs:
- *The press under meshes* (11.2) is stated here. Part VI's draft moved its filed §1 statement to this part and keeps the hypothesis (M) (its 7.1) and strategies from meshes (its 7.4). Part VII cites those, and Part VI's draft cites nothing of Part VII on a Needs line, so there is no cycle.
- *Meshes* are defined both in Part V's draft (6.1, for classes of pseudometrics) and in Part VI's draft (6.1, for pseudometric families, "this roadmap uses only the definition"). This roadmap cites Part V §6.1, as filed, and Part VI §7.1 for (M). The double definition is between Parts V and VI. Their designs should settle it, and the citation here should follow whichever owner they keep (maintainer note below).

No declaration name of another roadmap is used: the design has no Lean file.

## Adversarial pass

One row per statement, with the instances tried and the values computed. "Holds" means that the statement is true on the instances and that the route's arithmetic checks.

| Statement | Instances | Values | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: lanes and chunks | dH, hi = 20·dp, bl = 2000·dp, lo = dH − hi − bl; q = H/p^20 | lo + bl = dH − 20·dp = log₂ q; hi + lo + bl = dH; H/q = 2^hi slices | holds | witness written in Conventions and Checks of 3.3, 3.5 |
| Conventions: notation clash | filed uses B and T for the stamp constant and H for the high rate | B = bases, T = 2^dT, H = 2^dH elsewhere | ambiguous | renamed the constant "tax"; convention line on L and H |
| 1.1(i) fibres | I = ∅; one bit; a repeated bit | 2^vol; 2^(vol−1) each; with a repeated bit, 01 read by 0 scratches instead of 2^(vol−2) | holds for distinct bits | Checks |
| 1.1(ii) fee bound | d = 0; d = 1 | fee ≤ 0, so the empty tape; at most #pages·q bits at depth 0 | holds | added (library Tape.fee_le), used in 1.4 |
| 1.2(i)–(iii) | [l, l); l > h; A = ∅; #A = 2^(p^500) and 2^(p^500) + 1 | reserved iff every dictionary has 𝒫; never; Nat.clog 2 0 = 0; clog = p^500 (allowed), p^500 + 1 (refused, as codes have p^500 bits) | holds | Checks |
| 1.3 soundness, (i) | identity draft at λ = 0 and every z; Run(s, s; 0) | all 11 clauses hold: width 0, 0 tests, projection costs 0 gates, empty audit 1 = [true]; Run(s,s;0) false by n > 0 | holds | Check |
| 1.4 composition | l = 0; n = l = 1; seed and fee bounds | l = 0: (n·charge − 1) + 0 + 1 = n·charge > n·charge − 1, and qual(n+0) is not below qual(n); n·charge ≤ E since (10⁹+1)·dp ≤ dH ⟸ (10⁹+1)·M ≤ 10·S, with S ≥ g⁴·M; fee ≤ 2k·n·E/p^13 ≤ E; aim − 2E = 64rE − 2E ≥ 32rE ≥ qual(n); qual(n+l) < qual(n) since l > 0 and n + l ≤ p < 32rE | holds | route arithmetic written out; Checks |
| 2.1 reading | parity of two bits; bind | read in 2; not in 1 (a depth-1 tree depends on one bit); times add | holds | Check |
| 2.2 trees to processors | n = 0, 1, 2; Q = {T} | 0 < 1; 1 < 2; 3 < 4; the run leaves Q after one step | holds | Checks |
| 2.3 scans | parity scan, #C = 2, ℓ = 1 | bits 1, 0, 1: sum 0 in 𝔽₂, output 1 − 0 = 1; pool ≤ (1 + 2·#I)·2 | holds | Check |
| 2.4 validators | statistics 3, 3; sums ≥ rad; budgets | claim 6, not 5; no claim, and the clipped accumulator stops at rad; laps·probe ≤ (q/p^300)·p^256 ≤ q; log₂ #states ≤ 1 + dH + p^256 + (p^32+1)(8dH+1) ≪ p^4096; log₂(#A·rad^#K) ≤ p^400 + p^32·8dH ≤ p^500 | holds | route arithmetic written; Checks |
| 3.1 formats | the next format of 7.1 | #(B × L) ≤ τ·progress·(E·s^400/H) ≤ progress′·(…); #J′ = #C·2^k·#J ≤ τ²·progress ≤ τ^100·progress | holds | — |
| 3.2 eval | one self-looped position of width 1 | sign [y_out = y_in]: eval 2 = 2^W; sign (−1)^(y_out): 1 − 1 = 0; ternary bound 2^W | holds | Check |
| 3.3 letters | the zero exterior | every letter 0 (zero block ↦ 0) | holds | Check |
| 3.4(i) far exponents | limit 0, eval 1, exponents −aim and aim − 1 | 2^(−aim) ≤ 2^(−aim): close; abs(2^(aim−1) − 2^aim·d) ≥ 2^(aim−1) > 2^(−aim): not close | holds, sharp | Check |
| 3.5 the seed | the unlaning; Σ_j 2^j·coeff | hi + lo + bl = dH; children sum to g(υ₀, x) exactly | holds (T2) | Check |
| 4.1 panels | the empty tile | mass 0, tv = 1; ticket of exponent 0, sheet 1: Σ cash = 1; Bal at mass 0 (low: abs(t(0)) ≤ 2^c; high: multiples of 2^c); fee fair: 0 ≤ N·0 and 0 ≤ x + tax | holds | Check |
| 4.2 quotes | a market of a shape (all costs > 0), μ = 0 | the clause on marked wires is empty; the two universal statements coincide | holds | stated as "exactly when" |
| 4.3 sellers | the masses | N·mass + mass = (N + 1)·mass, as 4.1 asks | consistent (T2) | — |
| 5.1 raw row | Σ over boxes of masses | = Σ loads = 2W on a good fabric | consistent with 6.1 | — |
| 5.2 digits | m = 0, 1, 2; BCBA 4.4(ii) | m = 1: {−1, 0, 1}, 2 not representable; m = 2: 1 = (1, 0) = (−1, 1); m = 0: all signs 0; length m ↔ abs(z) ≤ 2^m − 1 | holds | Checks |
| 5.3 cell signs | bound | abs(sign) ≤ 2^(Σ mass)·2^(width) ≤ 2^(2·pile) < 2^m when 2·pile < m | holds | route written out |
| 6.1 auction and cut | risk(N, 0), risk(0, 1); W = 1, N = 0, L = 1 | 0; 1 + 2 = 3; budget ≥ 2 and H·(budget + 1) ≥ 3 | holds | Checks |
| 7.1 turns | 2^k ≤ τ | k ≤ τ; N₀ = (n + lo + 1)·2^k | — | — |
| 7.2 protocols | goal | aim + (aim + limit) = 128rE + limit | — | — |
| 7.3 survey | — | definitions | — | — |
| 7.4 voted repacking | totals and banks | port total ≤ #X·loadCap ≤ H·p^2002 ≤ H² < H⁸ = rad; score ≤ (2M+1)(M+1)·M·(M·p^2002)² and bank ≤ H·score < H⁸ | holds | Check |
| 7.5 survey jobs | hypotheses of 2.4 | laps 2^(h+lo) ≤ 2^(lo+20dp) ≤ 2^(lo+1700dp) = q/p^300; queries N₀·2^k·p^128 ≤ p^131 ≤ p^256; statistics 2·#D + N₀ ≤ p^32 | holds | route arithmetic added (the filed route has none) |
| 8.1 the draft of a layer | window ≤ aim + limit against 3.4's ≥ aim + limit | the filter keeps abs(exp) ≤ aim + limit, and 3.4 discards abs(exp) ≥ aim + limit: consistent | holds | — |
| 8.2 correctness | — | T2 | — | — |
| 8.3 children | precision; risk | goal − (aim + limit) = aim; risk(N, W) ≤ risk(N, limit) since W ≤ limit | holds | sentence added to the route |
| 8.4 one layer | gates; tapes | 3·charge − 1; box file at slot n, cell file at slot n + 1, inside [fl(n), fl(n+3)) | holds | — |
| 8.5 one step | x = E/r^4000 with r^4000 dividing E; the bounds | goal = 128rE + x < r²E = r^4002·x for r ≥ 129; risk ≤ (2τ+3)x; L(budget+1) > r^9991·x; C·(tax+1)·#(B×Z) ≤ τ(p+1)·E·s^400/p^1999 ≤ x/(2r⁶) ⟸ 400S + 4006R + 1 ≤ 1997·M·S; C·2·budget ≤ 2τx/r⁹ ≤ x/(2r⁶) | holds | Checks |
| 9.1 definitions | last = 0 | the only phase has factor 1/4; steps = cycles | holds | Check |
| 9.2 iteration | First; Advance; Cycle | target·s^501 ≥ (E/r^4000 − 1)·s^501 ≥ E·s^500, as s ≥ 2r^4000 and s ≤ E; 50100·τ² ≤ τ⁸ at τ = 10⁶ (5.01·10^16 ≤ 10^48); (l+1)·k₀ ≤ 501·S·τ² ≤ 20·M·S; x ≤ 2·target·s^501 ≤ E·p; i < last: bar ≤ 2x and 2x/r⁶ ≤ x/r³; last: last·x/r³ + 4·bar/r⁶ ≤ x/2; last = 0: x/4 + x/r⁶ ≤ x/2 | holds | Checks |
| 9.3 Armed ⇒ Compressed | n = 1 + 3·steps | n + 2 = 3 + 3·501·S·(last + 1) ≤ 2^(M·S) = p | holds | added (G1) |
| 9.4 the library's form | k = 0 | no scale has dimension 0, so the statement is empty there | holds | — |
| 9.5 under meshes | — | the route of 9.4 with the strategy as data | — | — |
| 10.1 indexed stage | fit < against 3.4's ≥ | consistent | — | — |
| 10.2 indexing | — | T2 | — | — |
| 10.3 tasks | quota; precision | n·rent ≤ T²/p⁴ and r^1000·(p^(−4) + r^(−1500) + r^(−1100)) ≤ 1; qual(n) ≥ 31rE ≥ 10rE for n < p ≤ rE | holds | Checks |
| 10.4 feedback at one scale | — | T1 given 10.2, 10.3 | — | — |
| 10.5 Armed ∧ Deploy ⇒ Feedback | Deploy at every scale | ArithmeticTensorProductFormulaPartIV §9.4 states it (T2 there) | holds | added (G1) |
| 11.1 the class | k = 0; the bound k ≥ 1 | Large_0 holds vacuously; the bound is unused (Pr/Result.lean binds it as `_`) | holds | Check |
| 11.2 under meshes | k = 0; is (M) satisfiable? | vacuous at k = 0; (M) is not shown satisfiable (stated as an implication, as filed) | holds as an implication | — |
| 11.3 remark | Part IX §2(c) | 11.1 vacuous given it | — | prose only |
| 12.1–12.2 manuscripts | locators | ATG §9.1 p. 35, Lemma 9.2 p. 37, §10.1 p. 38, Lemma 10.1 p. 39, §10.6 p. 47, §10.7 p. 50, Lemma 11.1 p. 51, §15.3 p. 71, (15.2) and §15.4 p. 72; OAI26 Theorem 13.1 p. 63, Lemma 13.3 pp. 68–69 (running heads read) | holds | — |
| DTC §1.5 (addition) | depth against cost; n = 0, 1, 2 | the tree querying v, then v again and then w on the impossible branch: depth 3, largest cost 2; 3 < 4 subtrees below depth 2 | holds | Checks in the contract |

Witnesses in the extractions:
- ATG: line 1740 (§9.1, p. 35), 1837 (Lemma 9.2), 1930 (Lemma 10.1, p. 39), 1933 (X₀ = C_S·S, N ≤ a log h), 1955 (the two errors), 2403 (§10.6, p. 47), 2520 (§10.7, p. 50), 2578 (Lemma 11.1, p. 51), 3567 (§15.3, p. 71), 3609 ((15.2), p. 72), 3647 (§15.4, p. 72).
- OAI26: line 2918 (Theorem 13.1, p. 63), 3177 (Lemma 13.3, which runs onto p. 69 at line 3179).
- The library files: Pr/Stage.lean, Run.lean, Tape.lean, Keys.lean, Tree.lean, Scan.lean, Check.lean, Validator.lean, Digit.lean, Auction.lean, Tune.lean, Iteration.lean, Compressed.lean, Finale.lean, FeedbackAPI.lean, Result.lean, Technique.lean and Format.lean were read at commit 25d68c0. I fetched 31 further Press modules into scratch manifests (author page, same commit), so that their declaration names could be read.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

One planned addition:
- `dtc-decision-trees-with-values` → DecisionTreeComplexity §1.5, a new section at the end of its Layer 1, "Decision trees with values in any set": grafting with costs, the count of subtrees at bounded depth, and the run of a tree through a coded pool. It is the filed addition, stated at the generality of that roadmap (any set V of variables, any set α of values). It defines no measure of a function, so it stays inside DecisionTreeComplexity's scope note on the size of trees.
- Its full text is under "Exact supplier contracts" in the README and in the plan's `gaps[].detail`.

## Sources

ATG, OAI26 and OAI26lib were all read from the authors' repository at commit 25d68c0. They were already certified in the manifest, which I left unchanged. No text was unreadable, and there is no needs-references file. The 31 extra library modules were fetched into scratch manifests only. The package manifest keeps its one library key.

## Dependency check

    candidate: ArithmeticTensorProductFormulaPartVII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
    depcheck: 75 roadmaps, 266 edges, 0 problem(s)

It shows no UPWARD or CYCLE line. Parts IV, V and VI are not in the merge order, so the depcheck does not see them as roadmaps and draws no edge to them.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 112 finding(s) against 431d14bac6db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 112 lines are UNRESOLVED; there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line:
- 110 read "no roadmap has that name": 57 for ArithmeticTensorProductFormulaPartIV, 51 for …PartVI, 1 for …PartV and 1 for …PartIII. None of these has a folder on main or an open pull request.
- 2 read "DecisionTreeComplexity §1.5: mentioned in the README, never defined": the planned addition.

No edit of this README can clear them. The scratch-clone run described under "Suppliers" (the drafts, Part III's design, the two pull-request heads and a stub §1.5) gives 0 findings. Without the drafts, the run with the stub §1.5 and the two heads alone leaves only the lines of Parts III–VI.

## Checks run locally

- The design lane's README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids): 0 each; 45 targets read as `### k.n`.
- The package lane's citation-sign check (`depgraph.sign_problems`, with Parts IV, V, VI and IX as known names): 0 problems.
- `design.validate_plan`: `[]`.

## Filed text

| Filed section | Where in the roadmap | How |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation and constants | Summary, Conventions, Scope and ownership | reworded. The constant of the stamp offers is written "tax" (the filed B and T clash with bases and with the scale's T), and the rates L and H get a convention line. Parts IV–VI are cited at their designs' ids. |
| §1 (a)–(d), (i)–(iv) | 1.1 (a), (i); 1.2 (b), (ii); 1.3 (c), (d), (iii); 1.4 (iv) | reworded, statuses as filed (T1 given Part IV's cost rules); (ii) of 1.1 is added from the library |
| §2 (a), (b), (i)–(iv), with the addition in its Needs | 2.1 (a), (i); 2.2 (ii); 2.3 (iii); 2.4 (b), (iv); the addition is DecisionTreeComplexity §1.5 | reworded; the addition is moved to its supplier as the planned §1.5 (filed as "the addition to DTC §1.1") |
| §3 (a)–(d), (i), (ii) | 3.1 (a); 3.2 (b); 3.3 (c); 3.4 (d), (i); 3.5 (ii) | reworded, statuses as filed |
| §4 (a), (i), (ii) | 4.1 (a); 4.2 (i), stated as "exactly when"; 4.3 (ii) | reworded; constant B written tax |
| §5 definitions, (i)–(iv) | 5.1 (definitions, (i), (ii)); 5.2 (iii); 5.3 (iv) | reworded; "BCBA §4(d)(ii)" follows the board's renumbering to BooleanCircuitsAndBitArithmetic §4.4(ii) |
| §6 | 6.1 (i) total and balance, (ii) the cut | reworded; constant T written tax |
| §7 definitions, (i), (ii) | 7.1 turn; 7.2 protocol; 7.3 survey, vote, design; 7.4 (i); 7.5 (ii) | reworded; the by-hand bounds of 7.5's validator are written out |
| §8 definitions, (i)–(iv) | 8.1; 8.2 (i); 8.3 (ii); 8.4 (iii); 8.5 (iv) | reworded, statuses as filed |
| §9 definitions, (i)–(iii), the order of the choices | 9.1; 9.2 (iii) and the order; 9.4 (i); 9.5 (ii) | reworded; 9.3 is added (see below) |
| §10 (a), (b), (i)–(iii) | 10.1 (a); 10.2 (i); 10.3 (b), (ii); 10.4 (iii) | reworded; 10.5 is added |
| §11 (i), (ii), "What each form gives", the term and its inputs | 11.1 (i); 11.2 (ii); 11.3 the remark and the list of inputs | reworded. The filed Needs line lists Part IX §2 "for the paragraph and the law-class line only". It is carried in the remark's prose, not on a Needs line or in Dependencies: Part IX consumes 11.1, so an edge would be a cycle. |
| §12 | 12.1 what the manuscripts state; 12.2 the nine differences | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded: the three end goals with the roadmaps the filed text names, and the chain through Part IX |

## Beyond the filed text

- 9.3 and 10.5, the press at one scale (Armed(c) ⇒ Compressed(c); Armed(c) ∧ Deploy(c) ⇒ Feedback(c)). These are the general forms the triage asked for, and the filed class forms follow from them.
- 1.1(ii), the fee bound of a tape before a depth (library Tape.fee_le), which the composition route uses.
- ArithmeticTensorProductFormulaPartIII §2.1 as the owner of "flat" in 9.4.
- The Checks of every layer, the by-hand inequalities written out in 1.4, 2.4, 7.5, 8.5, 9.2 and 10.3, and the supplier contracts with Mathlib (`Finset.prod_univ_sum`, `Fintype.sum_prod_type`, `Fintype.prod_sum_type`, `Function.extend`, `Function.Injective.extend_apply`, `Function.Embedding.nonempty_of_card_le`, `Classical.choice`, `Nat.clog`, `Nat.card_fun`, `SignType`) and Tau Ceti (`TauCeti.DecisionTree`, `.eval`, `.depth`). All were read at the pins.

## Doubts about the filed text

- None on the mathematics. Every by-hand inequality I recomputed holds (table above).
- The filed cycle step bounds last·x/r³ + 4·bar(x, last)/r⁶ by base(j). That is stronger than needed (x = 2·base(j) suffices), and it is still true. It is kept as filed.
- No plain slips were found.

## For the maintainers

- Parts IV, V and VI are cited at the ids of their designs in progress, as they stood at 05:41 UTC; at 05:46 the drafts of Parts IV and VI were unchanged, and Part V's had changed only outside its section headings. If their reviews renumber, this README's citations need the same translation. This design should not be ordered before those three.
- Parts V and VI both define meshes (each in a section 6.1). This design cites Part V for meshes, as filed, and Part VI for (M). Which of the two owns the definition is for those designs to settle.
- The design-stage section check cannot be cleared before Parts IV, V and VI exist as roadmaps.

## Suspicious text

None. The filed text, the triage and the library files contain no instruction aimed at the worker.
