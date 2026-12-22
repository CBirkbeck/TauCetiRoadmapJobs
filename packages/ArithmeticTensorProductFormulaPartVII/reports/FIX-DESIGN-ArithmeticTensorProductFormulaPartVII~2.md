# FIX-DESIGN-ArithmeticTensorProductFormulaPartVII~2

Repair of the review REV-DESIGN-ArithmeticTensorProductFormulaPartVII (design at b0b320d). One finding (F01), four small corrections (C01–C04) and two format notes (N01, N02). Files changed: `packages/ArithmeticTensorProductFormulaPartVII/design/README.md`, `design/plan.json` and `sources.toml`. A design has no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies.

## F01 (P2) — applied

4.2(i) was an equivalence ("exactly when"). It is now the filed implication: every quote of a tile's layout and demand (ArithmeticTensorProductFormulaPartVI §3.5) is a quote (ArithmeticTensorProductFormulaPartIV §10.1) for the request. The status stays T2, with the locator OAI26lib Pr/Sale.lean `quote`. The route proves only this direction. plan.json 4.2 changed with it. The converse was not added: it is true at y = 0, but the filed text does not ask for it and no section uses it.

Evidence. In Pr/Sale.lean, `Tile.quote` takes `Quote t.layout t.req z` and returns `Stamp.Quote g.market.listing t.order z` (OAI26lib Pr/Sale.lean, line 152 at commit 25d68c0). Its proof discharges the y-term because `t.order.mark = 0`, and gets the tile's price hypothesis from `ok a (g.market.pos a)`. The library has only this direction. The one user is 4.3's fairness step. It needs only this direction, because the form's price clause holds for every stamp quote and so for every quote of the tile.

Pattern search: "exactly when" and "4.2" across the README and plan.json. 4.3's route cites 4.2 in the right direction. The supplier-contract lines on quotes (Part IV §§10.1–10.3, Part VI §§3.1–3.8) claim no equivalence. plan.json 4.2 had "iff" and now says "every quote … is a quote".

## Small corrections and format notes

C01 (Part IV labels):
- Conventions: "of its §2(b)" → "of ArithmeticTensorProductFormulaPartIV §2.2".
- Route of 6.1: "§2(b)(v)" → "ArithmeticTensorProductFormulaPartIV §2.2(v)".
- No other Part IV or Part VI filed-style label (`§n(x)`) is left in the README or plan.json.

C01 (Part IX labels), applied differently: Part IX now has a design submission on the board (`[Design] ArithmeticTensorProductFormulaPartIX`, head f36aa42). So its labels follow that design's headings rather than being called labels of the filed text:
- §2(c) → §2.2(c) (flats over ℚ on every ℝ^k).
- §2(a) → §2.1(a) (the induction step given (F), (S), (D), (B)).
- "class (L) of … §2" → §2.1.
- Downstream "its §2" → ArithmeticTensorProductFormulaPartIX §2.1.
- The Family convention now names Parts IV, V, VI and IX.
- The 11.3 entry and the consumer in plan.json changed the same way.
- Part IX's design cites this roadmap as "ArithmeticTensorProductFormulaPartVII 11.1(i)". That clause exists here.

C02: applied.
- 8.1: the digit of a cell word is an index below cap, and the digit gates of 5.2 are taken with m = cap. The Conventions now gloss cap = p^2040 as also the number of digit planes. That is the library's `cap`, "Stamp capacity and digit count", with `Digit c := Fin (cap c)` (Pr/Protocol.lean lines 23–33).
- 8.3's route gains one by-hand sentence, recomputed from the library's `Format.loadCap = progress·p^2001`, `mass_le`, `backed`, `pile` and `digits` (Pr/Format.lean line 44; Pr/Protocol.lean lines 175–212):
  - a box has mass ≤ 2^k·loadCap ≤ τ·p^2002 ≤ p^2003;
  - N·mass and tax·mass are ≤ p^2004 ≤ cap;
  - by fairness, a box has pile ≤ (2N + 1)·mass ≤ 3τ²·loadCap;
  - a cell has pile ≤ 3τ³·loadCap ≤ the next loadCap;
  - 2·pile ≤ 2·p^2002 < cap.
- The review's "2·2^k·loadCap" is replaced by the library's 2^k·loadCap (the demand at a slot, summed over its ports, is at most the load at that position).
- 8.3's *Needs* and Layer 8's Dependencies gain 7.1 (τ^100·progress ≤ p, #C ≤ τ) and ArithmeticTensorProductFormulaPartVI §3.6 (Σ_a φ(a) ≤ A·mass). plan.json 8.3 changed with them.

C03: applied. The contract line now gives the supplier's form: strings of length m + 1 represent exactly |z| ≤ 2^(m+1) − 1. It then says the line is used for m ≥ 1 with m − 1 in place of its m. Checked against BooleanCircuitsAndBitArithmetic §4.4(ii) at its open head 9cb6560.

C04: no edit, as the correction itself says. The Summary keeps the filed names. Note for the maintainers: the designs of Parts III and VI use the merge-order names (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, …) for the same three goals.

N01: applied. "a section the package adds" → "the section this roadmap adds".

N02: applied.
- The `OAI26lib` locator in `sources.toml` now lists Press/Geo/Strategy.lean, Flats/Stamp.lean, Flats/Deploy/Result.lean, Scan.lean and Code.lean, Flats/Euc/Mesh.lean and MeshProof.lean, Transcendence/Schanuel/TensorPrice/Basic.lean and HeckeWeil/T/Exact/Laws.lean. It is still one key.
- The README's References entry lists the same files.

## Checks

Dependency check (`gate --candidate … --only ArithmeticTensorProductFormulaPartVII`):

```
candidate: ArithmeticTensorProductFormulaPartVII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 290 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections`): exit 1, with 112 findings against main be860fc9a9fe.
- 110 are `UNRESOLVED … no roadmap has that name`: 57 for ArithmeticTensorProductFormulaPartIV, 52 for …PartVI and 1 for …PartV. These three are board designs not on main and with no open roadmap pull request. The 110 includes the new citation of Part VI §3.6 in 8.3. That id exists in Part VI's design at its board head 231d097 ("3.6 Fees and fairness").
- 2 are `UNRESOLVED: … DecisionTreeComplexity §1.5: mentioned in the README, never defined` (README lines 169 and 186). This is the planned supplier addition, which the package writes.
- There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.
- The check read BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560), ArithmeticTensorPricesPartII (#6991 at 571f6d5) and ArithmeticTensorProductFormulaPartIII (#7833 at 28e3d98) at their heads.
- No edit of this README clears the 112 lines. They clear when Parts IV–VI exist as roadmaps and the addition is written.

Plan validation: `design.validate_plan` returns `[]`. The summary is "12 layers, 45 targets, 32 tests, 1 gap (1 for suppliers)".

## Supplier citations of the changed sections

The board designs were read at their heads: Part IV 8454ed2, Part VI 231d097, Part IX f36aa42.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | ArithmeticTensorProductFormulaPartIV §10.1 | yes (board design) | yes: (c), quotes with y ≥ 0 and mark allowance μ | design in review |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.5 | yes (board design) | yes: the quote of a layout and a demand against prices | design in review |
| 4.2 | ArithmeticTensorProductFormulaPartVI §3.1 | yes (board design) | yes: the market of a shape | unchanged |
| 6.1 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes: (iii) products, (v) sums | label corrected |
| 8.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes: (iii) | unchanged |
| 8.3 | ArithmeticTensorProductFormulaPartVI §3.6 | yes | yes: Σ_a φ(a) ≤ A·mass | added |
| Conventions | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes: Bal_(L,H,m) | label corrected |
| 11.3 (prose) | ArithmeticTensorProductFormulaPartIX §§2.1, 2.2 | yes (board design) | yes: 2.1(a) the step, 2.2(c) flats on every ℝ^k, (L) in 2.1 | consumer, prose only |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.2(i) | one slot, one port, demand 1 from s to t, one supply s–t of cost γ > 0 | tile quotes are x ≥ γ; for such x, any p with d_p(s, t) ≤ γ and any y ≥ 0 give 1·d_p ≤ γ ≤ x + 0·y, so x is a stamp quote | holds | — |
| 4.2(i) | zero demand | tile quotes are all x ≥ 0; stamp side Σ = 0 ≤ x + 0·y | holds | — |
| 4.2(i), converse (not stated) | y = 0, μ = 0, no marked supplies | the stamp condition at y = 0 is the tile's condition | true, not used, not stated | — |
| 8.1 digit range | m = cap | 5.2 needs |sign| < 2^m; 5.3 gives |sign| ≤ 2^(2·pile) and 2·pile < cap | consistent | — |
| 8.3 box bounds | τ = 10⁶, progress = 1, dp = 1994 (τ^100 ≤ p) | loadCap = p^2001; mass ≤ 10⁶·p^2001 ≤ p^2002; N·mass ≤ p^2003 and tax·mass ≤ p^2003, both ≤ p^2040 | holds | — |
| 8.3 box bounds | general | τ ≤ τ^100 ≤ p/progress ≤ p; mass ≤ τ·p^2002 ≤ p^2003; N, tax ≤ p give ≤ p^2004 | holds | — |
| 8.3 piles | general, at τ = 10⁶ | box pile ≤ (2τ + 1)·τ·loadCap ≤ 3τ²·loadCap; cell pile ≤ τ·3τ²·loadCap; 3τ³ = 3·10^18 ≤ τ^100 = 10^600; next loadCap = τ^100·progress·p^2001 ≤ p^2002; 2·pile ≤ 2·p^2002 < p^2040 | holds | — |
| 8.3 piles, empty fees | Σ_a φ(a) = 0 | pile = mass ≤ τ·loadCap ≤ next loadCap | holds | — |
| C03 contract | m = 1, 2 | m = 1: BCBA at m = 0 gives length 1, |z| ≤ 1 = 2^1 − 1; m = 2: length 2, |z| ≤ 3 (3 = 1 + 2·1) | holds | m = 0 is excluded and handled in 5.2's route |
| 11.3 Part IX ids | Part IX design 2.1, 2.2 | 2.2(c): a flat over ℚ on ℝ^k for every k ≥ 0; 2.1(a): the step given (F), (S), (D), (B), by contradiction from the failure of (F_(k+1)) | holds | — |

## Notes for the maintainer

- Part VI's design at its board head (231d097) lists "the conclusion of the press under (M), the stamp class and the deployment class, with the parameters, the iteration and the last pass" as ArithmeticTensorProductFormulaPartVII's in its scope. That answers the review's first question for the author: 11.2 has a single owner here.
- Part IX is cited only in prose (11.3, Downstream consumers), never on a *Needs* line, so it draws no supplier edge. If Part IX's review renumbers 2.1 or 2.2, these citations need the same translation.
- No name another roadmap cites changed. 4.2 is narrowed to the filed direction. Part IX's design cites only 11.1(i) from this roadmap.
- Ownership against open pull requests was checked for the objects the repair touched (quotes, fairness, digit planes) in the designs of Parts IV, VI and IX at their board heads. Nothing new is owned here.

## Beyond the filed text

This round adds three things, all taken from the library's proofs at commit 25d68c0 (Pr/Format.lean `loadCap`; Pr/Protocol.lean `cap`, `Digit`, `mass_le`, `backed`, `pile`, `digits`):
- the digit range m = cap in 8.1;
- the capacity and pile inequalities in 8.3's route;
- the needs 7.1 and ArithmeticTensorProductFormulaPartVI §3.6 of 8.3.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4, statement (i) and its route | 4.2(i) | reworded: back to the filed implication (the design had an equivalence, F01). The filed route sentence "the two universal statements over prices coincide" is written as the one direction that the statement and the library (`Tile.quote`) have. |
| §6, route (sums over assignments) | 6.1 route | same; the label follows Part IV's design (§2(b)(v) → ArithmeticTensorProductFormulaPartIV §2.2(v)) |
| §8, definitions and (ii) | 8.1, 8.3 | same statements; 8.1 fixes the digit range m = cap and 8.3's route writes out the capacity and pile inequalities (C02) |
| §11, Route/remarks on Part IX | 11.3 | same; the citations of Part IX follow its board design (§2(c) → §2.2(c), §2(a) → §2.1(a), §2 → §2.1) |
