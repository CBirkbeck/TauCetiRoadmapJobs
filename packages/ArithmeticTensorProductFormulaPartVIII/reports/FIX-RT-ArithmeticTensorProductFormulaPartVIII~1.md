# FIX-RT-ArithmeticTensorProductFormulaPartVIII~1

Repair of red-team round 1 (reviews `RT-ArithmeticTensorProductFormulaPartVIII~1a` and `~1b`, both of head a44ecbb). Two findings, eight small corrections, six format notes.

## RT-ArithmeticTensorProductFormulaPartVIII~1a/F01 (P2) — applied

Right. In `## Exact supplier contracts`, under ExpanderGraphsPartII §2.1, clause (2) stated peeling for every S with A > 0 and A ≥ 2r/3. The reviewer's instance holds: r = 3, A = 2, S = {i} with its three edges at one right vertex gives S′ = S forever, while ⌊log₂ 1⌋ + 1 = 1 round is claimed.

Old → new: "(2) for A > 0 and A ≥ 2r/3, the rounds … empty S …" → "(2) under expansion A up to size K with A > 0 and A ≥ 2r/3, and |S| ≤ K, the rounds … empty S …; and for every S whose rounds reach ∅, edges chosen … have distinct right ends". The matching clause needs no expansion hypothesis, as in the unit and `injOn_of_peel`.

Pattern: the unit (`additions/unique-neighbours-and-peeling.md` (2)), its Lean signature (`hE`, `hS`) and the uses in 5.1(b) and 5.2 already carried the hypothesis. No other paraphrase of clause (2) drops it.

## RT-ArithmeticTensorProductFormulaPartVIII~1b/F01 (P2) — applied differently

Right on the facts. I compared the texts at the open head 20ddbb3 of the pull request that adds ArithmeticTensorProductFormulaPartIV. Its §§1.1–1.2, 2.1, 2.2, 3.1–3.2, 5.1, 6.1, 7.1–7.3, 8.1(S) and 10.1–10.3 state the objects of 0.1–0.6, 0.8 and 0.9 with the same definitions and the same clause labels. Its Scope claims them, and its `## Downstream consumers` lists this roadmap as a consumer of its Layers 1–7, 8.1(S) and 10.3. Every other text of the family also takes Part IV as the owner: the PartVII package cites ArithmeticTensorProductFormulaPartIV §§1.2, 2.2, 3.1, 8.1, 9.4 and 10.3, and the PartIX design cites this roadmap only for 14.2. This roadmap's filed text says the same ("Owned elsewhere and not restated: Part IV §§1–3, 5–7, 8(S), 10").

Of the reviewer's two settlements I took the second, because it is the only one this package can carry out alone:
- The first would leave Part IV's text claiming the objects and listing this roadmap as its consumer.
- The second is in reach. A scratch test with a Needs line citing ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2 gave `moved:` with 0 problems in the dependency check (the worker places this roadmap right after Part IV) and 0 findings in the section check, which read Part IV at its open head. Part IV's Needs lines cite nothing of this roadmap (only its 8.1 Status line names 14.2(c)), so no cycle arises.

Old → new:
- 0.1–0.6, 0.8 and 0.9 no longer define or prove anything. Each opens by citing the Part IV section, recalls the definition briefly with this roadmap's notation, and keeps its clause labels under its own id ("Here 0.3(i)–(vii) are its 2.2(i)–(vii)"). Its Needs line cites the Part IV sections and its Status reads "notation for …".
- The routes of 0.1, 0.2, 0.3 and 0.5 and every "planned home" sentence are gone.
- Layers 1–14 are untouched: about 190 citations of §0.x still resolve, and no other roadmap cites §0.x.
- Every Check of Layer 0 is kept.
- 0.7 (frames, validity, the orientation class) stays owned here. Its sentence about ArithmeticTensorProductFormulaPartV no longer calls that part the "home".

Repaired with it:
- Summary, second and third paragraphs: Part IV is named as the supplier of the shared objects.
- Conventions: "The other parts", "Clause labels", and a new status word "Notation for".
- Layer 0 intro and Dependencies.
- Scope: the owned bullet now covers 0.7 only. The shared objects are listed under "Left to other roadmaps" with Part IV's section ids. The stamp-class proof is ArithmeticTensorProductFormulaPartIV §10.4, and the cost rules, sorting bounds, trips and deployment are its §§3.3, 4.2, 7.4 and its Layer 9.
- A new `### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV` in the supplier contracts.
- The second bullet of `## Downstream consumers` is deleted. It named Part IV as a consumer, which is no longer true, and named Parts V, VII and IX as users of Layer 0, which their texts do not bear out.
- The `Suggested.lean` docstring names Part IV as the owner of the carriers of 0.1–0.6, 0.8 and 0.9.

The reviewer also asked to compare 0.2 with ArithmeticTensorPrices §3.6. That section exists only in Part IV's pull request, which revises ArithmeticTensorPrices, so this roadmap cannot cite it. 0.2 now cites Part IV §2.1, which itself rests on §3.6.

## Small corrections and format notes

All applied unless marked otherwise.
- **~1a/C01** — applied differently. Section ids of the additions on Needs lines are refused by the section check. A scratch run of 5.1 with `ExpanderGraphsPartII §§2.1 and 3.3` gave two `UNRESOLVED` lines. So the layer form stays on the Needs lines of 5.1, 5.2 and 7.2, and the words "which this roadmap adds" are removed. Routes, Status lines and Dependencies keep the § ids.
- **~1b/N01** — applied: the same removal, and "in sections stated there for this use" is cut from the Summary.
- **~1a/C02** — applied. The Check of 0.3 now fixes b = 4, z = 0 and asks H ≥ 1. It adds that at H = 0 the certificate holds by (vii) (2^5·1 ≤ 2^5, and 1 ∈ 2^(−5)·ℤ) but the cut's second condition z + 5 ≤ 0 fails.
- **~1a/C03** — applied. "Words" now separates the markets and quotes of 0.9 and the frames of 0.7 from the markets, quotes and port frames of ArithmeticTensorProductFormulaPartVI §§3.1, 3.5 and 1.2. I checked those sections at Part VI's open head: there, supplies of positive cost connect in the direction of each supply, quotes are taken against a pseudometric family, and frames are frames of bases and lanes.
- **~1a/C04** — applied. 7.5 now reads "from a stable sorter of N records … they build a stable sorter of every list of length L ≥ N, using the short sorter as a black box between rearrangements fixed in advance, with at most a constant times L times a fixed power of 1 + log L/log N positions" (ATG Lemma 10.3, ATG line 2534–2537).
- **~1a/C05, ~1b/C03, ~1b/N02** — applied in `additions/unique-neighbours-and-peeling.md`:
  - The clause leaning on 3.1 is gone. The unit's multigraph is now "the multidigraph of Layer 1 on [n] ⊔ [m]".
  - A comparison is added: at m = n, expansion A up to size K holds if and only if the multidigraph with left part [n] is a bipartite vertex expander with K and A. I checked this against `isBipartiteVertexExpander` on main: 2n vertices, left out-degree r, and `neighbourhoodOfSet` equal to E(S × [r]).
  - A Check is added: n = m = 2, r = 1, both edges at 0. It passes at K = 1 and fails at K = 2, where a count of neighbours with multiplicity would wrongly accept it.
- **~1a/N01** — applied. The unit's Needs line now reads "Layer 1 (multidigraphs and outgoing neighbourhoods) and the bipartite vertex expansion of this layer".
- **~1a/N02** — applied. The bullet "Laws" of BooleanCircuitsAndBitArithmetic §1.5 is cited beside §§1.3–1.4 in the routes of 1.1(d), 3.2(c′) and 4.2 and in the remark of 0.4. §1.5 is added to the Needs lines and Dependencies of 1.1, 3.2 and 4.2, and its contract line says what the bullet gives.
- **~1a/N03** — settled by F01b. The route of 0.1 is gone, and Part IV 1.2 uses max(k, g).
- **~1b/C01** — applied. 0.1 now cites "ATG Section 9.1, p. 35" (ATG lines 1740–1754, after page marker 35). The References line and the ATG locator in `sources.toml` add "Section 9.1". Section 9 (p. 34) stays, because 14.2 cites it.
- **~1b/C02** — applied. The route of 9.2(ii) now says that each (row j, row j + 1) is a pair (moves and links). The step clause holds with distance 0, because the second row of a pair is the first row of the next and d_p vanishes on the diagonal (ArithmeticTensorPricesPartII §8.4(a)). The closing links give the last clause.
- **~1b/N03** — no change. The mixing permutation is not a headline, as the note says.

## Adversarial pass on the changed text

| statement | instances | values | result | change |
| --- | --- | --- | --- | --- |
| contract line, ExpanderGraphsPartII §2.1 (2) | r = 3, A = 2, K = 1, S = {i}, three edges at y; the same S with three distinct ends | 1st: |N(S)| = 1 < 2·1, hypothesis fails, clause silent; 2nd: |N| = 3 ≥ 2, S′ = ∅ after ⌊log₂ 1⌋ + 1 = 1 round | holds | F01a |
| contract line, matching clause | S = {1, 2}, r = 1, ends a ≠ b; S = {i} with ends all at y | S′ = ∅, chosen ends a, b distinct; S_j = S never ∅, clause vacuous | holds | none |
| 0.3 Check | f = 1, lo = 5, hi = 0, L = 1, m = 5; H = 1 and H = 0 | low 2^5 ≤ 2^5; cut at b = 4: 0 + 5 ≤ 5 and 5 ≤ 5H; H = 0: 5 ≤ 0 fails, certificate holds by (vii) | holds | C02 |
| 9.2(ii) chain | m = 1 and m = 3 | m = 1: step clause empty, last clause d((0,x),(1,x)) ≤ 1 by a link; m = 3: d((j+1,x),(j+1,x)) = 0 ≤ ς | holds | C02 (b) |
| unit 2.1 comparison at m = n | n = 0; n = m = 2, r = 1, E ≡ 0, K = 1, 2 | n = 0 both true; K = 1: 1 ≤ 1 both; K = 2: |N([2])| = 1 < 2 both fail; with multiplicity 2 ≥ 2 | holds | C05 |
| 7.5 comparison | ATG Lemma 10.3 | bound C·L·(1 + log L/log N)^(C0) | matches | C04 |
| 0.1–0.6, 0.8, 0.9 recalls against Part IV at 20ddbb3 | tower, Large_k, 2.1(i)–(vii), 2.2(b), (i)–(vii), 3.1(a), 3.2(b), eight rules of 5.1, 6.1(a)–(b), 7.1(a), 7.2(b), 7.3(c), 8.1(S), 10.1(a)–10.3(f) | same constants (g = 10^18, 8·k·r, hw = B·(1 + w + b)·(1 + ⌈log₂(w + b)⌉)^100, C_f = T^100000, e_f = E·s^300, w_top = h·s^104), same quantifier order (N before D, L, H; B after) | agree | F01b |
| Part IV clause labels used by Layers 1–14 | 0.1(i), 0.2(i), (v), (vi), (vii), 0.3(i), (iv), 0.9(a), (d), (e), (f) | 1.2(i), 2.1(i)/(v)/(vi)/(vii), 2.2(i)/(iv), 10.1(a), 10.2(d), 10.3(e)/(f) exist there with the same content | agree | none |
| "Words" sentence on Part VI | Part VI §3.1 Check: one supply s → t | not connected there; connected in 0.9(a)'s two-direction sense only with a paid wire | distinct notions | C03 |

## Checks

- **Suggested.lean.** `lake env lean packages/ArithmeticTensorProductFormulaPartVIII/Suggested.lean`, run from the content checkout, exits 0 with no output. The file declares nothing, so there is no `#check` comparison to make; only the docstring changed. The three `additions/*.lean` files are unchanged.
- **Dependency check.** Output:
  ```
  moved: ArithmeticTensorProductFormulaPartVIII moved in the merge order from #551 to #552, right after its last supplier ArithmeticTensorProductFormulaPartIV; checked as moved (the worker moves it there when it submits)
  depcheck: 86 roadmaps, 347 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line. The `moved:` line is expected (see F01b).
- **Section check.** Output:
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at 20ddbb3); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
  sections: 0 finding(s) against 8ff351a70993 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Supplier additions.** `additions.package_problems` gives 0 problems. The `specification-*` records still point at 0.1–0.9, which keep their ids and titles.
- **Citation resolver.** It lists only ExpanderGraphsPartII §§2.1, 3.3 and ChernoffBoundsForBoundedSums §5.3, which are this package's three additions. Every ArithmeticTensorProductFormulaPartIV and ArithmeticTensorProductFormulaPartVI citation resolves.

## For the maintainer

- **Merge order.** This roadmap now consumes ArithmeticTensorProductFormulaPartIV, which is open and stands at 552, right after this roadmap at 551. The worker moves this roadmap right after Part IV. Part IV must merge first.
- **Shared objects have one owner.** Part IV now owns them. Its texts already agree: its `## Downstream consumers` lists this roadmap's use of its Layers 1–7, 8.1(S) and 10.3, and its 8.1 Status names 14.2(c). Two notes on Part IV's description of this roadmap:
  - Part IV says this roadmap uses its Layer 9 and 4.2(ii). This roadmap cites neither: 4.2(ii) is carried as BooleanCircuitsAndBitArithmetic §§9.1–9.2, as filed, and Layer 9 only in Scope.
  - This roadmap uses Part IV §§10.1 and 10.2 besides 10.3.
- **Ids.** No id of this roadmap changed. 0.1–0.9 keep their ids and titles, and nothing outside this package cites them.
- **Plan records.** The plan's gap records `specification-*` still name this roadmap's §0.x. Those sections now cite Part IV instead of stating the objects. The plan's `gaps` list is unchanged.
- **Ownership against open pull requests** was checked for the objects touched: Part IV (open head 20ddbb3), Part VI (open head), the PartVII package and the PartIX design on the board.

## Beyond the filed text

- A Conventions status "Notation for".
- The supplier subsection `From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV`.
- The "Words" sentence on Part VI.
- The unit 2.1 comparison and its Check.
- BooleanCircuitsAndBitArithmetic §1.5 on the Needs lines of 1.1, 3.2 and 4.2.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Preamble: owned elsewhere, Part IV Notation and §§1–3, 5–7, 8(S), 10 | 0.1–0.6, 0.8, 0.9 | cited: ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1 and 10.1–10.3, now that Part IV is citable. This is the filed ownership; until this round the design had moved these objects into this roadmap. Part IV's §4 stays cited as BooleanCircuitsAndBitArithmetic §§9.1–9.2. |
| Preamble: owned elsewhere, Part V §§1(b), 1(vi), 2(e), 7(b), 7(iii) | 0.7 | moved, unchanged: Part V is neither on main nor in a pull request |
| §1, §3, §4 | 1.1, 3.2, 4.2 | same; BooleanCircuitsAndBitArithmetic §1.5 added beside §§1.3–1.4 |
| §5, with its two additions | 5.1, 5.2; ExpanderGraphsPartII §2.1 | same. The unit's description and Needs line are reworded, with a comparison and a Check added. The contract line is corrected to carry the expansion hypothesis already in the filed (2). |
| §7 | 7.2, 7.5 | same; the Needs wording and the 7.5 comparison are reworded |
| §9 | 9.2 | same; the route of (ii) is reworded |
| §14 | 14.2 | same |

## Doubts about the filed text

- None new.
