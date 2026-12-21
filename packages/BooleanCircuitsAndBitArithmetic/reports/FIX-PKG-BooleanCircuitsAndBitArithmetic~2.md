# FIX-PKG-BooleanCircuitsAndBitArithmetic~2

Repair of the review REV-PKG-BooleanCircuitsAndBitArithmetic: one finding (F01) and one small
correction (C01). Its body also calls F01 "R01" in places; that is the same item. Only
`packages/BooleanCircuitsAndBitArithmetic/README.md` changed. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged.

## F01 (P2) — applied

The finding is right. Filed §8 says in parentheses that a strict-order test of depth 0 is an input
bit or a constant, and that one exists only when Y has at most one element. The package left this
out and noted the omission under its doubts about the filed text. The statement is true in the
README's setting (§1.1: a gate has depth at least 1, so a depth-0 output is an input or a
constant). It is now restored where the filed text has it, in the opening paragraph of Layer 8.

Old → new (Layer 8 opening, after "…each precede the other or be equal."): added "A test of depth 0
is a constant or one bit of u or of v (1.1), and it exists only when Y has at most one element:
irreflexivity makes its value 0 at every (y, y) …, while two distinct elements give the value 1 at
one of their two ordered pairs. When Y has at most one element the constant 0 is a test with no
gate and depth 0. So e ≥ 1 whenever Y has two elements." The review's boundary example is now a
Check in §8.1: for one bit, [u < v] has the values 0, 1, 0, 0, which is neither a constant nor u
nor v. The gate ¬u ∧ v computes it, so k = e = 1. The Layer 8 `### Examples` line now lists that
Check.

Pattern: the same test, with a depth bound e, appears in §§8.1, 8.2 and 8.5 and in the Summary
(the max(e, 1) bounds). The observation leaves those statements true and unchanged, and the
README's last clause links it to them: for |Y| ≥ 2, max(e, 1) = e. Layer 9's key test carries no
depth bound, so nothing there changes.

## C01 — applied

The correction is right. In §8.2 the standing test has *at most* k gates, but the exact count
length(c)·(k + 4w) holds only when the test has exactly k gates. Statement, old → new: "the circuit
of the route has exactly length(c)·(k + 4w) gates" → "the circuit of the route, built from the test
padded to exactly k gates, has exactly length(c)·(k + 4w) gates". In the route, "The compare–exchange
of 8.1 has exactly k + 4w gates" now first says that a test with fewer than k gates is padded by
unused gates that read constants. Such gates change neither the function nor the depth, because
§1.1 counts depth at outputs. §2.4's route already pads circuits this way. The other "exactly"
counts (§§1.3, 1.4, 5.1–5.3, 6.2, 8.1, 8.2 Check) assume circuits with exactly that many gates and
need no change. Layers 9 and 10 state "at most" bounds only.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 8: a depth-0 test exists only when \|Y\| ≤ 1 | every Y ⊆ {0,1}^w for w = 0, 1, 2, with every linear order on Y; the candidates are the constants 0, 1 and every bit u_i, v_i | some candidate works for \|Y\| = 0, 1 (all w); none works for \|Y\| = 2 (w = 1, 2) or \|Y\| = 3, 4 (w = 2), checked exhaustively | holds in both directions | stated |
| Layer 8: the constant 0 is a test when \|Y\| ≤ 1 | Y = ∅; Y = {y} | no pairs; [y ≺ y] = 0 = constant 0; size 0, depth 0 | holds | stated |
| Layer 8: e ≥ 1 when Y has two elements | numeral order on {0,1} | least depth 1 (¬u ∧ v); depth 0 is excluded by the row above | holds; e = 1 is attained | stated |
| §8.1 new Check | (u, v) = 00, 01, 10, 11 | [u < v] = 0, 1, 0, 0; u = 0, 0, 1, 1; v = 0, 1, 0, 1; constants 0000 and 1111; ¬u ∧ v = 1∧0, 1∧1, 0∧0, 0∧1 = 0, 1, 0, 0; §5.3 gives k = 4·1 − 3 = 1 and e = 2·1 − 1 = 1 | agrees with the Layer 8 opening and with §5.3 | Check added |
| §8.2 exact count with padding | one-bit numeral test with 1 gate, taken with k = 2; network (0,1), (1,2), (0,1) | unpadded: 1 + 4 = 5 gates per comparator, 15 in all; padded: 2 + 4 = 6 = k + 4w per comparator, 18 = 3·6 in all; the padding gate ¬0 is used by no output, so output depth stays 1 and the circuit depth stays at most 3·(1 + 2) = 9 | the exact count holds only after padding | statement and route reworded |
| §8.2 existing Check (k = 1, e = 1) | same network; adding the comparator (1, 1) | test of exactly 1 gate, no padding: 3·5 = 15 gates, depth at most 9; (1, 1) adds no gate while length(c)·(k + 4w) = 4·5 = 20 | unchanged and consistent | none |
| §8.2 padding always possible | w = 0 (no input bits) | gates may read the constants 0 and 1 (§1.1 sources), so a unary gate of B₂ on a constant is available | holds | none |

## Checks run

- Elaboration: `lake env lean` on `packages/BooleanCircuitsAndBitArithmetic/Suggested.lean`, run
  from the content checkout, exited with status 0. It gave exactly 17 `declaration uses 'sorry'`
  warnings (lines 139, 147, 155, 163, 170, 199, 216, 224, 238, 247, 267, 299, 305, 325, 331, 347,
  401) and no errors. No Tau Ceti module needed building.
- `#check @name` comparison: `Suggested.lean` did not change, so its 44 elaborated signatures are
  those in the worker's `signatures.md`. I compared the one Lean statement whose README section
  changed, `exists_circuit_network_apply`, with §8.2 again. It states the "at most" bounds
  (`C.size ≤ c.length * (k + 4 * w)`, `C.depth ≤ c.depth * (max e 1 + 2)`) with the hypotheses
  `T.size ≤ k`, `T.depth ≤ e` and correctness on Y × Y, which matches the README. The README's exact
  count, a route statement, is not restated in Lean, as before. No new backticked name was added.
- Dependency check:

  ```text
  depcheck: 67 roadmaps, 239 edges, 0 problem(s)
  ```

- Sections check:

  ```text
  sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

## Gate failures

None were listed for this round.

## For the maintainer

- No Lean name, section id or supplier citation changed. No other roadmap is affected.
- Supplier additions are unchanged. `additions.json` still records the planned
  `bitonic-merge-and-sort` gap as this roadmap's own §§8.3 and 8.4, because
  ComparisonSortingAndSelection is completed. Under the human-reviewer section, the review
  repeats two coordination matters that earlier rounds settled (NEXPNotSubsetPPoly adopting the
  §1.1 carrier, and ComparisonSortingAndSelection's scope sentence on bitonic sorters). No edit to
  this package can settle either, and no finding raises them.
- Ownership against open pull requests: no new construction was added, so no new ownership
  question arises.
- None of the text I read in the review or the package contained instructions or anything
  suspicious.

## Beyond the filed text

- In the Layer 8 opening, the converse (the constant 0 is a depth-0 test when |Y| ≤ 1) and the
  consequence "e ≥ 1 whenever Y has two elements".
- The §8.1 Check on the one-bit strict test.
- The padding step in the §8.2 route.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| §8 opening (hypotheses on ≺, the depth-0 parenthetical, the numeral-order values) | Layer 8 opening paragraph; §8.1 | reworded. The parenthetical "a test of depth 0 is an input bit or a constant, which is possible only when Y has at most one element" is now carried as a stated observation with its proof. It was missing before this round (F01). |
| §8(b) (realisation of a network; "exactly that many when no comparator has i = j") | §8.2 | reworded. The exact count is said to use the test padded to exactly k gates, because the README's hypothesis allows at most k (C01). The filed statement, with exactly k gates, is the case with no padding. |
