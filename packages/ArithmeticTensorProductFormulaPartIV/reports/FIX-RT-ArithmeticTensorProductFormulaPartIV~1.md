# FIX-RT-ArithmeticTensorProductFormulaPartIV~1

Both red-team passes (RT-ArithmeticTensorProductFormulaPartIV~1a and ~1b) accepted the package and raised no finding (no F or R item). They raised small corrections (a: C01–C05; b: C01–C07) and format notes (a: N01–N03; b: N01–N03). Every one was checked against the README, the units, the supplier texts and the pinned libraries, and applied, except a/N01, which cannot be applied while the unit it waits for is not in the supplier (section below). Overlapping items were settled once.

## Small corrections and format notes applied

- **a/C01** (Part VI applies (a′), not (a)): Conventions "Two general sections" → "its part (a′), few rows of small mean, is applied by ArithmeticTensorProductFormulaPartVI …"; Scope → "applies RegretMinimizationAndEquilibria §2.3(a′) at ε = 1"; contract of §2.3 now lists (a), (a′) and (b) as separate clauses, (a′) noted as the statement Part VI applies at ε = 1.
- **a/C02 = b/C01** (9.2 names a supplier it does not use): 9.2 `*Needs:*` "RegretMinimizationAndEquilibria Layer 2; Mathlib `Real.log`" → "Mathlib `Real.log`"; Dependencies "9.2 needs RegretMinimizationAndEquilibria §2.3" → "9.2 needs only the libraries". The comparison paragraph of 9.2 is kept. Pattern: the Summary's clause "RegretMinimizationAndEquilibria [supplies] Hedge, with multiplicative weights …" read as a supply; now "RegretMinimizationAndEquilibria states, beside Hedge, multiplicative weights against best responses and balanced splits, with which the split of Layer 9 is compared."
- **a/C03 = b/N02** (needs missing a section): 9.4 needs and Dependencies gain 1.2 (Large_k in its definition, 1.2(i) in its Check; 1.2 needs only 1.1, so no cycle); 6.4 `*Needs:*` gains BooleanCircuitsAndBitArithmetic §5.3, and its Dependencies sentence says its Check needs it; 7.4 `*Needs:*` gains §1.1, and its Dependencies sentence says its Check needs 1.1. I checked every other section's text and Checks against its needs line: no other omission (7.3's Check uses sign sums through 7.1, which needs 3.2).
- **a/C04 and b/C05** (three boundary hypotheses): 1.2 Check "for M > max(B, g)" → "for M > max(B, g, k)"; 5.1 Check "A wire": "It is seen at no single point when p ≠ q" → "When p ≠ q and |Y| ≥ 2 it is seen at no single point …; for |Y| = 1 it is the constant 1, paid at 0"; 2.2 Remark "a certificate … gives a table" → "for nonempty I, a certificate … gives a table".
- **b/C02** (Parts V, VIII, IX cited by filed numbers): a sentence added to the Conventions bullet "Stated; proved in a later part": 5.2 and 8.1 cite those parts in the numbering of the target statements that specify them, §n(x) being clause (x) of their section n. The five citations (PartV §§8(b), 10; PartVIII §14(c); PartIX §§1, 2(a)) are the only ones of these parts in the README.
- **b/C06** (route (11) at a payload of width 0): the route now treats an option of a payload of width 0 apart (validity bit 1, or ¬f when the payload type is empty; all-zero bit ¬f; one gate, at most 4·1 − 2), and, for the same reason, says that a factor of width 0 in a product or family contributes constant bits that enter free (rule (3)), so the conjunction count runs over factors of positive width; the final two conjunctions are free when both bits are constants. Rule (11) as stated is unchanged.
- **b/C07** (sorting half of the Lean headline): docstring of `runLayers_mirrorLayers_sorts` gains "The monotonicity is the sorting theorem of the mirror form, BooleanCircuitsAndBitArithmetic 8.4, read through `κ`; the layers acting on records and the permutation of the records are this roadmap's." Statement unchanged.
- **a/N02 = b/N03** (shorthands): "which its 11.1 proves" → "which ArithmeticTensorProductFormulaPartVII §11.1 proves" (Downstream consumers); "(its 2.5)" → "(ArithmeticTensorProductFormulaPartVI §2.5)" (Scope). No other "its n.m" shorthand remains.
- **a/N03 = b/C04** ("Short decks" is a consumer's word): the label of (a′) in `additions/rme-mw-balanced-splits.md` → "*Few rows of small mean*"; the docstring of `exists_rows_mean_le` in `additions/rme-mw-balanced-splits.lean` → "2.3(a′): few rows of small mean." The Lean name and the statement are unchanged.
- **b/N01** ("the tree"): 5.1 "the tree bounds prices from above by restrictions and moved legs (ArithmeticTensorPricesPartII §8.4(a))" → "ArithmeticTensorPricesPartII §8.4(a) bounds prices from above by restrictions and moved legs". No other "the tree" in the README or the units.
- **a/C05 = b/C03** (Part VI's design plans the same RegretMinimizationAndEquilibria §2.3): no edit in this package. ArithmeticTensorProductFormulaPartVI has an accepted design and no package (its folder on the board holds no `additions.json`), so this package is the one that writes the unit; the remark "the second to merge renumbers its addition and its citations" is for the maintainer (below).

## RT-ArithmeticTensorProductFormulaPartIV~1a/N01 (note) — disputed

The note asks that the needs line of 2.1 name ArithmeticTensorPrices §§3.1 and 3.6 "once §3.6 stands in the supplier". It does not stand there yet: §3.6 is this package's unit, applied by the worker at the port. With the exact ids on the line, the section check refuses the README. Scratch copy with line 110 reading `*Needs:* ArithmeticTensorPrices §§3.1 and 3.6; …`:

    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md:110: ArithmeticTensorPrices §3.6: not in the README
    sections: 1 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

So the line keeps "ArithmeticTensorPrices Layer 3", and the exact ids stay where the check accepts them: the Dependencies of Layer 2 ("2.1 needs ArithmeticTensorPrices §§3.1 and 3.6"), the route of 2.1 and the contract. The note's second half (RegretMinimizationAndEquilibria Layer 2 on 9.2) has no object now that 9.2 does not name that roadmap among its needs.

## Checks

- **Suggested.lean** (`lake env lean` from the content checkout): two warnings `declaration uses 'sorry'` (lines 72 and 119: `HasBalance.cut`, `runLayers_mirrorLayers_sorts`), no error. Only a docstring changed.
- **Signatures.** `#check @name` for all nine declarations in one scratch file: `Close`, `HasBalance`, `HasBalance.cut`, `partner`, `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers`, `runLayers_mirrorLayers_sorts` elaborate to the same types as before (binders `[Fintype I]`, `[DecidableRel r]`, `[LinearOrder β]` present); nothing changed.
- **The RegretMinimizationAndEquilibria unit.** The supplier's `Suggested.lean` with `additions/rme-mw-balanced-splits.lean` appended elaborates with no error: 32 `sorry` warnings against the supplier's own 29, the three theorems of the unit (`splitPotential` has a body).
- **Additions.** `additions.package_problems` on the package: 0 problems.
- **Dependency check:**

      depcheck: 83 roadmaps, 330 edges, 0 problem(s)

- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
      sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failure was listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Check, order of eventualities | k = 5, g = 10^18, B = 10^20, M = 10^20 + 1 | scale needs k ≤ M: 5 ≤ M; R0 = g·M ≥ M > B; g·M < M² as M > g | holds with M > max(B, g, k); without k a scale of dimension k > M does not exist | M > max(B, g, k) |
| 2.2 Remark, tables | I = ∅; I = {i}, f = 1, lo = hi = 0, L = H = 1, m = 0 | ∅: no row or column, AP §6.1 asks nonempty sets; one term: |F_0| = 1 ≤ 2^(0 − 0), F_(0,0) = 1 ∈ 2^(0 − 0)·ℤ | holds for nonempty I | "for nonempty I" |
| 3.3 route (11), option of width-0 payload | payload type {∗}; payload type ∅ | {∗}: words (0), (1) both codes, valid = 1 (0 gates), zero = ¬f (1 gate); ∅: only (0) a code, valid = zero = ¬f (1 gate); bound 4·1 − 2 = 2 | 1 ≤ 2 | case written apart |
| 3.3 route (11), option of width w ≥ 1 | w = 1 (option of a bit) | base: valid 1, zero ¬u: 1 gate ≤ 4·1 − 2; option: +3 gates, 4 ≤ 4·2 − 2 = 6 | holds | none |
| 3.3 route (11), products | widths (1, 0); (1, 1); (0, 0) | (1, 0): bits of the first, constants absorbed: 2 ≤ 2; (1, 1): 2 + 2 + 2 = 6 = 4·2 − 2; (0, 0): constants | holds | factors of width 0 enter free |
| 3.3 rule (11) at width 0 | α = {∗} | (u, p, p′) ↦ (p ∧ 1, p′ ∧ 1) = (p, p′): output pins are input pins, Gates 0 = 1024·0 | holds | "none when the two bits are constants" |
| 5.1 Check, a wire | |Y| = 0, 1, 2, p ≠ q; p = q | |Y| = 1: constant 1, seen at every point, cost ‖p − q‖·⌈log₂ 1⌉ = 0; |Y| = 2: at p the class {(a, ∗)} takes 1 at (a, a) and 0 at (a, b); p = q: seen at p | "seen at no single point" needs p ≠ q and |Y| ≥ 2 | hypothesis added |
| 6.4 needs, BooleanCircuitsAndBitArithmetic §5.3 | Check's flag [j ≥ 10·r·E] on the offset code of ℤ(e_net) | comparison of n-bit words ≤ 4n − 3 gates; log₂ e_net = h + 10000·dp − 4S + dT + 400S ≤ 2h − 1, so n ≤ 2h and 4n − 3 < 8h ≤ h² | used by the Check | needs line, Dependencies |
| 7.4 needs §1.1 | Check: 2k·E/r^900 < E/r^500 | divisions exact as r, E are powers of two (1.1); 2k < r^400 since k ≤ M < R < r | used by the Check | needs line, Dependencies |
| 9.4 needs §1.2 | Large_0, Large_1 | Deploy at every scale with 1.2(i) gives Large_k(Deploy) for k ≥ 1; Large_0 vacuous (no scale of dimension 0) | definition and Check use 1.2 | needs line, Dependencies |
| 9.2 needs | route step by step | weights updated by w ± ⌊w/h⌋ + 1, cap 2^(10h); h = 2: 4·ln 1.5 = 1.62 ≥ 0, 4·ln 0.5 = −2.77 ≥ −4; no use of RegretMinimizationAndEquilibria | Mathlib `Real.log` only | supplier dropped from needs |
| Contract §2.3(a′) against the unit | ε = 1, v = 1, R = 2, |J| = 3 | unit: N ≥ max(1, R·ln|J|/(ε²·v)) = 2·1.099 = 2.197, so N ≥ 3, mean ≤ 3; contract same threshold, (1 + 2ε)·v = 3 | agree | split into (a), (a′) |
| Lean docstring of `runLayers_mirrorLayers_sorts` | BooleanCircuitsAndBitArithmetic §8.4 at the open head | §8.4 states that the mirror form sorts every linear order; 4.1(i) on κ ∘ x | consistent | clause added |
| Unit label (a′) | the statement | N rows, uniform mean ≤ (1 + 2ε)·v in every column: a uniform strategy on few rows | label describes it | renamed |

## For the maintainer

- **RegretMinimizationAndEquilibria §2.3.** ArithmeticTensorProductFormulaPartVI's accepted design plans the same section (its 2.5, its Dependencies of Layer 2, its contract). This package writes it with (a), (a′) and (b); Part VI applies (a′) at ε = 1. Whichever of the two reaches the supplier second renumbers its addition and its citations, or, better, drops its own unit and cites this one by (a′).
- **No Part IV section is renamed or renumbered.** The ids 1.1–10.4 that ArithmeticTensorProductFormulaPartVII's design cites are unchanged; the Lean names are unchanged. The only name another roadmap could meet that changed is the label of the RME unit's (a′), now "Few rows of small mean".
- **Supplier edges.** 9.2 no longer names RegretMinimizationAndEquilibria among its needs; the roadmap still cites that roadmap's §2.3 in prose, in Scope and in the contracts, and the depcheck still counts 330 edges. 6.4 gains BooleanCircuitsAndBitArithmetic §5.3, a roadmap 3.3 already needs.
- **Parts V, VIII and IX** have no text on the board beyond their targets; when they get one, the five citations named under b/C02 follow its numbering.
- Ownership against open pull requests: nothing new is owned in this round; the changes touch needs, Checks, a route and wording only.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement preamble (statuses; Parts V–IX cited by filed ids) | Conventions, "Stated; proved in a later part" | reworded: one sentence says how 5.2 and 8.1 number those parts (b/C02); the filed ids stay as filed |
| End goal (Why it matters) | Summary | reworded: only the RegretMinimizationAndEquilibria clause of the paragraph on neighbouring roadmaps (a/C02); the end goal is unchanged |
| §1 Scales and largeness | 1.2, Check on the order of the eventualities | reworded: the Check takes M > max(B, g, k) (a/C04) |
| §2 Two errors; balance certificates | 2.2, Remark on tables | reworded: "for nonempty I" (a/C04, b/C05) |
| §3 Circuits, sign sums and permutation calls | 3.3, route of rule (11) | reworded: width-0 payloads and factors (b/C06); rule (11) as filed |
| §5 Certificates of an upper price | 5.1, Check "A wire" and the remark on the tree | reworded (a/C04, b/N01) |
| §6 The objects at a scale; feedback | 6.4, needs | reworded: BooleanCircuitsAndBitArithmetic §5.3 for the Check (a/C03) |
| §7 Fast functions; speed and trips | 7.4, needs | reworded: §1.1 for the Check (a/C03) |
| §8 The four classes | 8.1 | same (only the Conventions sentence above concerns its citations) |
| §9 Tasks and their deployment; Needs "RME §§1.2, 2.2, with the addition to RME after §2.2" | 9.2 needs and Dependencies, 9.4 needs; the addition is RegretMinimizationAndEquilibria §2.3 | reworded: the addition is carried as before (units and contract, with (a) and (a′) listed apart and (a′) relabelled); 9.2 compares with §2.3(b) and needs only Mathlib, as its route uses nothing of the supplier (a/C02, b/C01); 9.4 needs 1.2 (a/C03) |

## Beyond the filed text

- The Conventions sentence on the numbering of Parts V, VIII and IX.
- The width-0 cases of route (11) of 3.3.
- The clause of the Lean docstring of `runLayers_mirrorLayers_sorts` naming BooleanCircuitsAndBitArithmetic §8.4.

## Doubts about the filed text

None.

## Untrusted text

Nothing in the reviews, the sibling texts or the supplier files asked for anything outside this job.
