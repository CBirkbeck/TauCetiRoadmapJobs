# FIX-RT-ArithmeticTensorProductFormulaPartVII~2

Repair of red-team round 2 at bda06a8. Both passes accepted the roadmap. Neither raises a finding (no F or R item). Pass a has three small corrections (C01–C03) and two format notes (N01, N02). Pass b has two small corrections (C01, C02) and three format notes (N01–N03). Each item has its own section below. Eight are applied, one of them differently, and one (b/N03) cannot be done before the port.

## RT-ArithmeticTensorProductFormulaPartVII~2a/C01 (small correction) — applied differently

6.1: "honest for (N, L, H, tax) (4.1), and N·mass ≤ cap and tax·mass ≤ cap" → "honest … at a capacity (4.1; in the press, the constant cap, as in 7.2), and N·mass and tax·mass at most that capacity"; tickets are "at that capacity". 8.3 applies 6.1 "at the capacity cap of the protocol's seller".

The capacity is named, as asked, but kept free: the library's auction holds at every capacity (`Auction … (cap : ℕ)`; `backed` takes `N * mass ≤ cap` and `T * mass ≤ cap`; OAI26lib Pr/Auction.lean, extraction lines 22 and 60–63). 4.1 and 4.3 already have a free capacity, and 5.1 states Layer 6 in full generality.

## RT-ArithmeticTensorProductFormulaPartVII~2a/C02 (small correction) — applied

- **ArithmeticTensorProductFormulaPartIV §10.3 (the stamp class).** Added to the *Needs* of 11.1 and 11.2 and to their Dependencies sentences.
- **ArithmeticTensorProductFormulaPartIV §1.1, the milder part.** Added to the *Needs* and Dependencies of every section whose route or Check uses a scale relation: 2.4, 3.3, 3.5, 7.4, 7.5, 8.3, 9.3, 10.3 and 10.4.
- **Contract lines.** The §§1.1/1.2 and §§10.1–10.3 lines of the Part IV contract now list these users.

## RT-ArithmeticTensorProductFormulaPartVII~2a/C03 (small correction) — applied

3.2: "A row is a frame on B × X" → "For a finite set B of bases and a finite abelian group X of lanes, a row is a frame on B × X …", plus "The row of a stock (3.4) has the bases and the lanes of its format (3.1); packed rows (5.1) have other lanes."

This matches OAI26lib Pr/Row.lean (`Row (D B X J : Type)`; `eval`, `abs_eval_le` under `[Fintype B] [Fintype X] [AddCommGroup X]`) and the frames of ArithmeticTensorProductFormulaPartVI §1.2 at 29c6cc1. The reviewer's "Layers 3 and 7–10" was not used: Layer 7 repacks rows onto the packed lanes Z, not the format's lanes.

## RT-ArithmeticTensorProductFormulaPartVII~2a/N01 (format note) — applied

The Conventions sentence and the contract line stay. Both now say where the heads and packets enter: "They enter here through the scores and banks of ArithmeticTensorProductFormulaPartVI §2.7, sums of squared packet sums over u ≤ k and r ∈ H_u (7.3–7.5)."

This was checked at ArithmeticTensorProductFormulaPartVI 29c6cc1. Its §2.7 defines score(q) = Σ_ρ Σ_(u≤k) Σ_(r∈H_u) (Σ_(i∈P_u(r)) q(i, ρ))².

## RT-ArithmeticTensorProductFormulaPartVII~2a/N02 (format note) — applied

The Locators line of 3.2 now ends "read by statement; proved in the library". `abs_eval_le` is a closed lemma (OAI26lib Row.lean extraction line 77).

I checked every other Locators line that lacks these words. Each belongs to a definition-only section (3.1, 3.3, 4.1, 7.1–7.3, 8.1, 9.1, 10.1), to a form written here and not in the library (9.3, 9.5, 10.5, 11.2), or to the manuscripts (12.1, 12.2).

## RT-ArithmeticTensorProductFormulaPartVII~2b/C01 (small correction) — applied

The Conventions bullet "Constants" now ends with this sentence: "The counters of balance certificates and of tickets (ArithmeticTensorProductFormulaPartIV §§2.2 and 10.2) keep that roadmap's letters lo and hi in the notation Bal_(L,H,m)(f; lo, hi) and in 4.1, 6.1 and 8.1; everywhere else (3.1, 3.3, 3.5, Layer 7, 8.5 and Layer 9) lo and hi are the constants above."

I checked the lists against a grep of every occurrence of the two letters. The reuse of k and h is left as it is, as the reviewer allows.

## RT-ArithmeticTensorProductFormulaPartVII~2b/C02 (small correction) — applied

Route of 10.4: "a placement at fl(n) exists" now gives the count, done by hand:
- **Depths.** fl(n) + strip = (n + 1)·T²/p^13 ≤ T²/p^12 ≤ T²/r^2000 = n_sc.
- **Cells.** #B ≤ progress·(E·s^400/H) ≤ p·s^400·E/H ≤ 2·k·p^7·E/H = #pages·strip.

The *Needs* gains §§3.1 and 10.1, ArithmeticTensorProductFormulaPartIV §1.1 and Mathlib `Function.Embedding.nonempty_of_card_le`.

The two conditions are those of the library's `placement` (Table.lean extraction lines 46–47): `start + strip c ≤ c.innerFill` and `Nat.card B ≤ c.pageCount * strip c`. The library defines innerFill = T²/r^2000 and pageCount = 2k·(P/q/T) (FeedbackSpec.lean extraction lines 20–22).

## RT-ArithmeticTensorProductFormulaPartVII~2b/N01 (format note) — applied

- **2.4.** The *Needs* reads "§§1.2, 2.1 and 2.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §9.1". Reading in a number of queries is defined in 2.1. The Dependencies sentence matches.
- **12.1.** It now has the line "*Needs:* nothing beyond the manuscripts.", which matches its Dependencies sentence. The section check accepts it with 0 findings.

## RT-ArithmeticTensorProductFormulaPartVII~2b/N02 (format note) — applied

7.1 now reads "… (ArithmeticTensorProductFormulaPartVI §§1.5 and 2.5–2.7), numbered from 0 here where ArithmeticTensorProductFormulaPartVI §2.5 numbers its deck from 1."

Checked at 29c6cc1: §2.5(iii) has μ_1, …, μ_N with N = (n + l + 1)·2^k. 7.3 and 7.5 use t < N₀, so numbering from 0 is the one that fits them.

## RT-ArithmeticTensorProductFormulaPartVII~2b/N03 (format note) — not actionable in this package: the change is possible only after the port has applied the DecisionTreeComplexity §1.5 unit to the supplier

The note itself says the form is refused for now. I probed a scratch copy with "DecisionTreeComplexity §1.5" on the *Needs* lines of 2.1 and 2.2. The section check printed two blocking lines:
- `UNRESOLVED: …README.md:171: DecisionTreeComplexity §1.5: mentioned in the README, never defined`
- the same line for line 188.

The current wording passes with 0 findings. The Dependencies of Layer 2 and the contracts already cite §1.5.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.1 at a free capacity | capacity 0, N ≥ 1; capacity cap = p^2040 | capacity 0: N·mass ≤ 0 forces mass 0 at every box, so every tile is empty and gets the good panel of the Check of 4.1 (tickets with w = b = 0). capacity cap: box mass ≤ τ·p^2002, so N·mass and tax·mass ≤ p^2004 ≤ p^2040 (8.3) | holds at both; library `backed` takes exactly these two bounds | statement reworded |
| 3.2 rows on any (B, X) | B = ∅; B = {z}, X = 0 with a self-loop of width 1 | B = ∅: one empty assignment, eval = 1 ≤ 2^0. Self-loop: [y_out = y_in] gives 2 = 2^1; (−1)^(y_out) gives 0 | (i) holds; the Check is now a row in the stated sense | definition widened |
| 10.4: depth condition | n = 0; n = p − 2 | n = 0: strip = T²/p^13 ≤ T²/r^2000. n = p − 2: (p − 1)·T²/p^13 < T²/p^12. r^2000 ≤ p^12 because 2000·R ≤ 12·M·S, as S ≥ dS ≥ g·R. Divisions are exact: 2·S⁴ ≥ 13·M·S | holds | route completed |
| 10.4: cell count | k = 1; progress = p; B = ∅ | #pages·strip = 2k·(P/q/T)·T²/p^13 = 2k·E/(q·p^13) = 2k·p^7·E/H, since q = H/p^20. #B ≤ p·s^400·E/H ≤ p²·E/H ≤ 2·p^7·E/H, as s^400 ≤ p (400·S ≤ M·S). B = ∅: an empty injection | holds; this is stronger than the library's `place` bound (E/H)·p^4 | route completed |
| Conventions, lo/hi | every occurrence (grep) | counters: line 21 (Bal), 4.1 (twice), 6.1 (three times), 8.1 (twice). constants: 3.1, 3.3, 3.5, 7.1, 7.4, 7.5, 8.5, 9.1, 9.2 | the sentence's lists are exact | sentence added |
| Conventions, H_u/P_u | Part VI §2.7 score at k = 0 | u = 0 only, H_0 = P_0(0) = {0}: score = Σ_ρ q(0, ρ)², the sum of squared packet sums of level 0 | agrees with "sums of squared packet sums over u ≤ k, r ∈ H_u" | sentence added |
| 7.1: numbering | k = 0; n = lo = 0 | N₀ = 1: one mixer μ_0, which is Part VI's μ_1. In 7.3, t < N₀ ranges over {0} | agrees | phrase added |
| PartIV §1.1 on the new *Needs* | the relation each one uses | 2.4: dH ≤ p. 3.3: q = 2^(dH − 20·dp), so lo + bl = log₂ q. 3.5: 18·M ≤ s^100 and H/q = 2^(20·dp). 7.4: 2^bl = p^2000 and 2010·M·S ≤ 10·S². 7.5: q = 2^(lo + bl) and N₀·2^k ≤ p³. 8.3: p = 2^dp ≥ 2, so 2·p^2002 < p^2040. 9.3: 1 + 1503·S·M + 2 ≤ 2^(M·S). 10.3: r^1000 ≪ p. 10.4: as above | each line cites what its route uses | lines extended |
| 11.1, 11.2: §10.3 | statement against *Needs* | both assume the stamp class, which Part IV states in §10.3 (head a9f7484); the filed §11 Needs lists "Part IV §§1, 8–10" | restored | lines extended |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, #8033 at a9f7484 | yes | the tower; dH = 10·S² ≤ p = 2^(M·S) |
| 3.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | the "Powers of two" bullet: q = 2^(dH − 20·dp) |
| 3.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | H/q = 2^(20·dp); S ≥ g·dS |
| 7.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | dp = M·S, dH = 10·S², S ≥ g³·M |
| 7.5 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | q and dH; k ≤ M |
| 8.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | p = 2^dp |
| 9.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | p = 2^(M·S) |
| 10.3 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | R ≪ dS ≤ S ≤ M·S |
| 10.4 | ArithmeticTensorProductFormulaPartIV §1.1 | yes, a9f7484 | yes | E = T·P, q = H/p^20, all powers of two |
| 10.4 | ArithmeticTensorProductFormulaPartIV §6.1 | yes, a9f7484 | yes | n_pg = 2k·(P/q/T), n_sc = T²/r^2000 (opening of its Layer 6) |
| 11.1 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, a9f7484 | yes | the stamp class |
| 11.2 | ArithmeticTensorProductFormulaPartIV §10.3 | yes, a9f7484 | yes | the stamp class |
| 3.2 (prose) | ArithmeticTensorProductFormulaPartVI §1.2 | yes, #8020 at 29c6cc1 | yes | frames on B × X, with B finite and X a finite abelian group |
| 7.1 (prose) | ArithmeticTensorProductFormulaPartVI §2.5 | yes, 29c6cc1 | yes | deck μ_1, …, μ_N |

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so there is no `#check @name` to compare.
- **Dependency check:**

      depcheck: 86 roadmaps, 345 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
      sections: 0 finding(s) against 50296bc5508d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Signs and additions.** `depgraph.sign_problems` against the README at bda06a8 gives 0 problems. `additions.package_problems` gives []. `additions.json` and `additions/` are unchanged.
- **Citations.** `roadmaps resolve` (index of 2026-12-23T03:38Z) lists the same two leads as round 1. Both are prose names of board-only parts: ArithmeticTensorProductFormulaPartIX §2.2 and ArithmeticTensorProductFormulaPartV §6.4. It finds no missing Lean name.

## For the maintainer

- No name or id that another roadmap cites has changed, and no heading has changed.
- After the port has applied the unit, the *Needs* lines of 2.1 and 2.2 can be sharpened to `DecisionTreeComplexity §1.5` (b/N03).
- `design/plan.json` still lists the old prerequisites of the sections whose *Needs* lines gained ArithmeticTensorProductFormulaPartIV §§1.1 and 10.3. Only its `gaps` may change in a repair, so it is left as it is.

## Beyond the filed text

- The by-hand placement count in the route of 10.4.
- The Conventions sentences on the counters lo and hi and on where heads and packets enter.
- The numbering remark in 7.1.
- The added *Needs* items: Part IV §1.1 in nine sections, and §2.1 in 2.4.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 (Needs: "§1; Part IV §9(a)–(b)") | 2.4 *Needs* | reworded: adds §2.1 (reading in a number of queries) and ArithmeticTensorProductFormulaPartIV §1.1 (the scale relations of its route) |
| §3(b) ("A row is a frame on B × X (Part VI §2(a))") | 3.2 | reworded: B is a finite set and X a finite abelian group, as in the frames the filed text cites; the statement is as filed. 3.3 and 3.5 *Needs* gain ArithmeticTensorProductFormulaPartIV §1.1 |
| §6 (Auction: "a seller honest for (N, L, H, T) and N·mass, T·mass ≤ cap") | 6.1 | reworded: cap is read as the capacity of filed §4(a), which §4(ii) quantifies ("for every J and cap"); the press's constant cap is named as its instance, and 8.3 applies 6.1 there |
| §7 (turn, protocol, survey) | 7.1, 7.4, 7.5 | same statements; 7.1 says how the deck is numbered, and the *Needs* of 7.4 and 7.5 gain ArithmeticTensorProductFormulaPartIV §1.1 |
| §8 | 8.3 | same statement; it applies 6.1 at the capacity cap, and its *Needs* gains ArithmeticTensorProductFormulaPartIV §1.1 |
| §9 (Needs: "Part IV §§1, 10") | 9.3 *Needs* | same: ArithmeticTensorProductFormulaPartIV §1.1, as filed for the layer |
| §10 (route: "a placement at fl(n) exists") | 10.3, 10.4 | reworded: the route of 10.4 gives the count (a route, not a statement); *Needs* gains §§3.1 and 10.1 and ArithmeticTensorProductFormulaPartIV §1.1 |
| §11 (Needs: "Part IV §§1, 8–10") | 11.1, 11.2 *Needs* | same: ArithmeticTensorProductFormulaPartIV §10.3 restored as filed. The corrected rows of round 1 (11.2 mesh, RT-ArithmeticTensorProductFormulaPartVII~1b/F01) are untouched |
| §12 | 12.1 | same: the *Needs* line states what its Dependencies already said |
