# FIX-PKG-ArithmeticTensorProductFormulaPartVII~2

Repair of the review REV-PKG-ArithmeticTensorProductFormulaPartVII (head 505176d): two findings (F01, F02), three small corrections (C01–C03), three format notes (N01–N03).

## F01 (P2) — not actionable in this package: the signed form is refused by the section check while ArithmeticTensorProductFormulaPartIV, PartV and PartVI are neither on main nor open roadmap pull requests, and only submitting those parts (a decision outside this package) settles it

What the finding gets right: the bare form `ArithmeticTensorProductFormulaPartIV 6.1` departs from the house style, and the clean section check does not test these edges.

Why no edit of this package settles it:
- `roadmaps list` (index of 2026-12-22T19:42Z) has roadmap pull requests for ArithmeticTensorProductFormula (#7719), PartII (#7877) and PartIII (#7833), and none for Parts IV, V or VI. the brief's list of open roadmap pull requests names none of them either. On the board, Parts IV and VI exist only as designs (`packages/ArithmeticTensorProductFormulaPartIV/design`, `packages/ArithmeticTensorProductFormulaPartVI/design`), and Part V has a triage only.
- I re-ran the reviewer's experiment on a scratch copy, with `§` before each of the 256 bare ids of Parts IV–VI. The section check then prints `sections: 128 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. All 128 are `UNRESOLVED … no roadmap has that name`: 59 for Part IV, 68 for Part VI and 1 for Part V. The brief calls each such line a defect of the README, the line itself says they block, and the worker's gate refuses the package with them.
- The edges are not lost in the meantime. The reviewer's own second run shows that once the tool knows a part's name, the bare ids are read as that part's citations (58 untouched bare Part IV ids then became Part IV citations). Once Parts IV, V and VI are roadmap pull requests, the signs go back on the *Needs* lines and in the Dependencies paragraphs: a mechanical change of the 256 ids, as was done for ArithmeticTensorProductFormulaPartII once it became a pull request. The dependency check already reads these supplier names: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`.
- Whether this package waits for those parts, or is accepted with signed citations and a section check that blocks, is a decision for the maintainers. The review's own "For the human reviewers" says so ("Whether it waits is yours to decide").

## F02 (P2) — applied

Old (Scope and ownership): "The comparison trees of ComparisonSortingAndSelection query comparisons, not bits, and neither kind of tree is a case of the other."

New: a comparison tree is a DecisionTreeComplexity §1.5 tree over the pairs (i, j), run on the input [item i is smaller than item j]. Its value, cost and grafting are those of §1.5 at that input, and the Tau Ceti declarations are the case of §1.5(a) that the library has. That roadmap's statements concern those inputs only and are not restated. A tree on bits is not a comparison tree.

Also:
- `### From Tau Ceti` gains a line for `TauCeti.CompTree` with `.eval`, `.cost`, `.bind`, `.eval_bind` and `.cost_bind`, stating the map (node (i, j) with l, r ↦ the node querying (i, j) with t₀ = r and t₁ = l).
- The "Already in the libraries" line names comparison trees.
- The addition unit gains the same comparison as its last bullet (offered by the review).

Evidence, at the pin: a scratch file `#check`s the six declarations (TauCeti/Combinatorics/ComparisonTree/Basic.lean) and elaborates with exit 0. `eval` and `cost` take `x : Fin n → β` with `[LinearOrder β]`; `cost` adds 1 per node and 0 at a leaf, as §1.5 does. `eval_bind : (t.bind f).eval x = (f (t.eval x)).eval x` and `cost_bind : (t.bind f).cost x = t.cost x + (f (t.eval x)).cost x` are §1.5(a) at that input. Clauses (b) and (c) of §1.5 have no counterpart there, so the added section stays.

## Small corrections and format notes (all applied)

- **C01.** The heading of 9.1 now reads "Rates, tuned strategies and the property Compressed", and so does the scope bullet of Layer 9. Only this package's own README and design named the old heading.
- **C02, with the pattern repaired.**
  - 6.1 drops ArithmeticTensorProductFormulaPartVI 1.4, 3.4 and 3.8, on its *Needs* line and in its Dependencies.
  - 7.1 drops PartVI 2.4, on both.
  - The same over-listing from expanding "1.2–1.4" was on 3.2, 3.4 and 3.5, which listed PartVI 1.4 (packet errors and mixedness) without using it. They now list 1.2 and 1.3, on the *Needs* lines and in the Layer 3 Dependencies.
  - The PartVI contract line "§§2.3–2.7" now reads "§§2.3 and 2.5–2.7", since no section uses the greedy mixer.
  - Evidence of non-use: the library files of these sections (Pr/Auction.lean, Row.lean, Stock.lean, Start.lean, Seed.lean) contain no occurrence of Mixed, Stencil, Sound, strategy or Move (0 hits each). The same search finds `Mixed` in Pr/Protocol.lean, which 7.2 and 7.4 use, and both keep 1.4.
  - Kept: 7.1's PartVI 1.5, 2.6 and 2.7 and its in-text "§§1.5 and 2.5–2.7". The filed text cites "Part VI §§10(iii), 11" for the turn's deck, and Part VI's own id table maps these to 2.5 and to 2.6, 1.5, 2.7.
- **C03.** `metadata.toml` is now `topic = "math.NT"` and `core = true`. This is the family's topic (ArithmeticTensorProductFormula and Part III are `math.NT` with the key). The main result, the feedback class toward flats over ℚ, is proved in the family's arithmetic manuscript ATG, so a paper proving it would be listed there. The roadmap is a construction inside a number-theoretic induction, not theoretical computer science, so the key stays.
- **N01.** The *Needs* lines of 2.1 and 2.2 now read "DecisionTreeComplexity Layer 1". The exact §1.5 stays in the Layer 2 Dependencies and the contracts. With §1.5 on the *Needs* line, the section check reports UNRESOLVED, since the unit is not on main.
- **N02.** "AP2 is ArithmeticTensorPricesPartII." is removed from Conventions. No other use of AP2 is in the README or the Lean file.
- **N03.** The two long docstring lines of `Suggested.lean` and the long line of the addition unit are rewrapped. No line of `Suggested.lean`, `additions/*.md` or `additions/*.lean` now exceeds 100 characters.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scope / Tau Ceti line: a comparison tree is §1.5 over Fin n × Fin n at y(i, j) = [x i < x j] | t = node 0 1 (leaf a) (leaf b); x = (5, 3) and x = (3, 5) | x = (5, 3): CompTree eval b, cost 1; image node (0,1) with t₀ = leaf b, t₁ = leaf a at y(0,1) = [5 < 3] = false: value b, cost 1. x = (3, 5): a and 1 on both sides | agree | none |
| same, grafting | f a = node 1 0 (leaf c) (leaf d), f b = leaf e | x = (5, 3): value e, cost 1 = 1 + 0 on both sides; x = (3, 5): node 1 0 at [5 < 3] = false gives d, cost 2 = 1 + 1 on both sides | eval_bind, cost_bind = §1.5(a) | none |
| same, degenerate | n = 0; node (i, i) | Fin 0 empty: both kinds are leaves, cost 0; x i < x i is false, so CompTree takes r, and the image reads y(i, i) = false at every input from an order and takes t₀ = r | agree | none |
| orientation (wrong variant) | t₀ = l, t₁ = r | at x = (5, 3) the image would give a ≠ b | excluded: the line and the unit fix t₁ as the subtree for the answer yes | none |
| "a tree on bits is not a comparison tree" | input y(0,1) = y(1,0) = true | no x with x 0 < x 1 and x 1 < x 0, so a tree run on all of {0,1}^V is not a comparison tree | true | none |
| C02: 6.1 without PartVI 1.4, 3.4, 3.8 | the objects of 6.1: good packed row, valid pattern, tiles, honest seller, loads, W, piles | Auction.lean: 0 hits for Mixed/Stencil/Sound/strategy/Move; Σ load = 2W is PartVI 1.3(i), kept | needs exact | lines changed |
| C02: 3.2, 3.4, 3.5 without PartVI 1.4 | validity: thin lines, good fabric, ternary, loads ≤ loadCap, potential ≤ limit | Row/Stock/Start/Seed.lean: 0 hits for Mixed; W ≤ potential is PartVI 1.3(ii), kept | needs exact | lines changed |
| C02: 7.1 without PartVI 2.4 | the deck of type (n, h, k, lo) | Pr/Format.lean `Turn.mix := Mix.deck`, `Mix.rounds`: no greedy mixer; 2.5 (the deck) kept | needs exact | lines changed |

No statement of a target changed. No Check or worked example uses an object that changed, so none needed recomputing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1, 2.2 | DecisionTreeComplexity Layer 1 (§1.5 in Dependencies) | §1.1 on main; §1.5 as this package's unit | yes | the unit applies at the end of Layer 1 with id 1.5 (`additions.package_problems` gives `[]`) |
| 3.2, 3.4, 3.5, 6.1 | ArithmeticTensorProductFormulaPartVI 1.2, 1.3 | board design | yes | frames, good fabrics; load, W, potential with 1.3(i), (ii) |
| 6.1 | ArithmeticTensorProductFormulaPartVI 3.1–3.3, 3.5–3.7 | board design | yes | markets, layouts and patterns, validity, quotes, fees, piles |
| 7.1 | ArithmeticTensorProductFormulaPartVI 1.5, 2.3, 2.5–2.7, 3.1, 3.4 | board design | yes | mixers of type (n, h, k, l), the deck 2.5(iii), shapes, stencils |

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean` from the content checkout: exit 0, no output. The file declares nothing, so there is no `#check @name` to compare. A scratch `#check` file for the six `TauCeti.CompTree` names elaborates with exit 0, with the types quoted under F02. `additions/dtc-decision-trees-with-values.lean` is unchanged.
- **Dependency check:** `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)`
  - `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Supplier additions:** `additions.package_problems` against main gives `[]`.
- **Signs:** `signs: 0 problem(s)`.
- **Citations (`roadmaps resolve`):** four leads, the same as before: ArithmeticTensorProductFormulaPartIV §2.2, PartVI §7.1, PartV §6.1 and PartIX §2.2. All exist in the board designs. No Lean name is found nowhere.

## For the maintainer

- F01 waits on a decision. Once Parts IV, V and VI are roadmap pull requests, `§`/`§§` goes back before their ids on the *Needs* lines and in the Dependencies paragraphs.
- No name or id that another roadmap cites changed. The heading words of 9.1 changed (id kept), and the package is not on main.
- The unit added to DecisionTreeComplexity (§1.5) has one more bullet, the comparison-tree case. Its declarations are unchanged.
- `metadata.toml` changed topic from `math.CO` to `math.NT`, keeping `core = true`.
- Ownership: comparison trees are ComparisonSortingAndSelection's (on main) and Tau Ceti's at the pin. They are cited, not restated. Nothing else new was introduced.

## Beyond the filed text

- The comparison-tree sentence of the scope, the `TauCeti.CompTree` line under From Tau Ceti, and the comparison-tree bullet of the DecisionTreeComplexity §1.5 unit. The filed text says nothing about comparison trees.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 (Needs: "DTC §1.1, with the addition to DTC §1.1") | 2.1, 2.2 *Needs* | reworded: "DecisionTreeComplexity Layer 1", which holds §1.1 and the added §1.5; the Dependencies name §1.5 |
| §3 (Needs: "Part VI §2") | 3.2, 3.4, 3.5 | reworded: Part VI §2 is PartVI 1.2, 1.3, 1.4 by Part VI's id table; narrowed to §2(a), (b) = 1.2, 1.3, which these sections use (C02 pattern) |
| §6 (Needs: "Part VI §§3–4") | 6.1 | reworded: = PartVI 3.1–3.8; narrowed to 3.1–3.3 and 3.5–3.7, dropping 3.4 and 3.8 (§4(d)–(f)), which the auction does not use (C02); 1.4 was a design addition, not filed |
| §7 (Needs: "Part VI §§3, 4, 10, 11"; the turn: "§§10(iii), 11") | 7.1 | reworded: 2.4 (§10(ii)) dropped from 7.1 (C02); §§10(iii), 11 kept as 2.5 and 1.5, 2.6, 2.7 |
| §9 (Compressed(c)) | 9.1 | same statement; heading words now "the property Compressed" (C01) |
