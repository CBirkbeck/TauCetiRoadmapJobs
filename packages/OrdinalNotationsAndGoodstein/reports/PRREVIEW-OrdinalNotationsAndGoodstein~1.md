# Review of OrdinalNotationsAndGoodstein (pull request #3407 at 738ef0d)

**Verdict:** accepted

**Summary.** Accepted: no finding. All twelve statements, every Check and every counterexample were recomputed in an independent transcription of the definitions and of Mathlib's fundamental sequences, and a sample was evaluated in Lean at the pin, with no discrepancy; the locators into Rathjen, Wilken (v2) and Abrial hold. There is one small correction and one format note, neither blocking. Caicedo's article, which carries the largest share of the locators, could not be read from a legal copy, so its locators (and the README's claim that its Corollary 1.15 fails as printed) are unverified and are left to the human reviewers.

## C01 — The route of 3.4 does not say what the one step from a base at most 1 to a base at least 2 does, and it is not `x ↦ x − 1`

A reader who carries over 3.1(ii), where every step out of a base `≤ 1` is `x ↦ x − 1`, will expect the same in the weak sequence and be stuck: in 3.4 (README lines 336–339) the route treats only steps with `f (j + 1) ≤ 1` and steps with `2 ≤ f j ≤ f (j + 1)`. With `f j = 1`, `f (j + 1) = 2` the step reads `x` ones in base 2 and gives `2 ^ x − 2`; from `5` it gives `30`. The statement is unaffected, since a non-decreasing schedule has at most one such step and it lies before the index `i₀` of 3.1(iv). One clause would settle it, for example: "the single step with `f j ≤ 1 < f (j + 1)` may increase the term (from `x` to `2 ^ x − 2` when `f j = 1`, `f (j + 1) = 2`), and it precedes `i₀`".

## N01 — The example `34 = 3 ^ 3 + 3 * 2 + 1` is inside Rathjen's Definition 2.1, not after it

In the Check of 1.1 (line 94), "Rathjen's example after Definition 2.1": the example with `ω ^ ω + ω * 2 + 1` is in the text of Definition 2.1, p. 5.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `nf_hereditaryNote`, `noteEval_hereditaryNote` | `b = 0..6`, `n < 600`; Checks `(3,34)`, `(2,266)`, `(1,5)` | 0 failures of 4200; `ω^ω + ω·2 + 1`; `ω^ω^(ω+1) + ω^(ω+1) + ω`, value at 3 = `3^81 + 84` = 4434…887; `5`, `5` | holds |
| 1.2 `hereditaryNote_noteEval_of_le` | `2 ≤ b ≤ c ≤ 8`, `n < 300` (size-capped); `(b,c,n) = (1,2,2)`, `(3,2,2)` | 0 failures of 6964; both controls: left `ω`, right finite `2`; with `b ≤ 1`: 102 failures of 200 | holds; both hypotheses needed |
| 1.3 `hereditaryNote_lt_hereditaryNote_iff` | `b = 0..6`, consecutive `n < 600` | strict increase at every step, 0 failures | holds for every `b` |
| 2.1 `hardy_add` | 35 notations below `ω^ω^ω`, all pairs, `n = 0,1,2` (step-capped) | hypothesis holds: 221 computed, 0 differ; hypothesis fails: 346 computed, 346 differ; `H_(ω·2) 0 = 3`, `H_(ω+1)(H_ω 0) = 5` | holds; divisibility needed |
| 2.1 Checks | `H_ω`, `H_(ω^2)` at `n = 0..3` | `1,3,5,7`; `1,7,23,63` (Lean evaluation agrees) | true |
| 2.2 `hardy_strictMono` | same notations, `n = 0..3` | 19 computed, 0 non-increasing; Bachmann step of the route: 41 of 41 | holds |
| 2.3 `hardy_omega_opow_natCast` | `k = 0..3`, `n = 0..2` | `2,3,4 / 2,4,6 / 2,8,24 / 2,2048` on both sides; `k = ω`, `n = 1`: `8` against `F_ω 2 = 2048` | holds at finite `k`, fails at `ω` as the Check says |
| 2.3 `fastGrowing_le_hardy` | same notations, `n = 0..3` | 45 computed, 0 violations; `α = 0`: `n + 1` both sides | holds |
| 3.1 `goodstein_eventually_zero` | schedules constant 0, 1, 2, 3, `j`, `j+1`, `⌊j/3⌋`, `0…0,5…`, `j²`; `m = 0..3`; Checks | first zero found in every case; `3,3,3,2,1,0`; `4,26,41,60,83,109,139,173`; `19, 3^27+3, 4^256+3`; non-monotone `2,2,4,2,4…`: `3,2,3,2,…` | holds without `f 0 ≥ 2`; monotonicity needed |
| 3.2 `hardy_goodstein_step` | `b = 2..7`, `n = 1..149` (step-capped); `(b,n) = (1,3)`, `(3,0)`; route lemma `c = 2..6`, `N < 800` | 0 failures of 142; controls `4 ≠ 5`, `3 ≠ 4`; predecessor lemma 0 failures of 3995 | holds; both hypotheses needed |
| 3.3 `goodstein_eq_zero_iff` | `k = 2..6`, `m < 40` (step-capped), every `i` up to the length + 3; `k = 1, m = 3`; `k = 0, m = 5` | 0 failures of 99; `k = 2`: lengths `0,1,3,5` both sides; controls: first zero `4` against `3`, `7` against `5` | holds; `k ≥ 2` needed |
| Example `m = 4` | `H_(ω^3) 2` by three iterations of `x ↦ 2^(x+1)(x+1) − 1` | `2 → 23 → 3·2^27 − 1 → 3·2^402653211 − 1`; minus `2` gives `3·2^402653211 − 3` | true |
| 3.4 `weakGoodstein_eventually_zero` | classical schedule `m = 0..7`; the nine schedules above, `m ≤ 4` | `25,108,319,717,1423,2569`; first zeros `0,1,3,5,21,61,381,2045`; schedule `j`, `m = 4`: 383; step `1 → 2` from `5`: `30` | holds (see C01 for the route) |
| Conventions | `ω[n]`, `H_ω`, `(ω^ω)[1]`, `(ω^ω)[2]` | `n + 1`; `2n + 1`; `ω^2`; `ω^3`, as `ONote.fundamentalSequence` at Notation.lean:925 gives | true |

- Source locators checked against the text: 13 (Rathjen Definition 2.1, Lemmas 2.2 and 2.3(i), (iv), Definition 2.4, Theorem 2.5 and its proof, pp. 5–7; Wilken v2 §1 p. 1, footnote 2, Lemma 1.1, (2), (4), (5), (6), p. 2; Abrial §2). Wilken was read in the cited version v2; a later version exists and its numbering was not compared.
- Library declarations opened at the pin: `ONote.fundamentalSequence` (Mathlib/SetTheory/Ordinal/Notation.lean:925), `FundamentalSequenceProp` (:967), `fastGrowing` (:1057), `fastGrowing_succ`, `_limit`, `_two` (:1086–1104), `ofNat` (:125), `oadd_lt_oadd_1/2/3` (:267–278), `NF.below_of_lt'` (:252), `repr_add` (:426), `repr_inj` (:320), `addAux`/`add` (:365–377); `Nat.lt_pow_succ_log_self` (Data/Nat/Log.lean:195), `Nat.digits_ofDigits` (Data/Nat/Digits/Defs.lean:214), `digits_zero_succ` (:89), `digits_one` (:97), `digits_lt_base` (:361), `Nat.getLast_digit_ne_zero` (Digits/Lemmas.lean:86), `Ordinal.opow_dvd_opow` (Ordinal/Exponential.lean:238); the note on the Kirby–Paris hydra at Mathlib/Logic/Hydra.lean:31.
- Duplication by object: no Hardy hierarchy, hereditary notation or Goodstein sequence in the pinned Mathlib (including Archive and Counterexamples) or Tau Ceti; none in any roadmap on main or at an open head.
- Cross-roadmap citations: none in the README. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 12 `sorry` warnings and nothing else; `#check @name` types agree with the README statements (hypotheses `2 ≤ b`, `b ≤ c`, `[α.NF]`, `[β.NF]`, `Monotone f`, `2 ≤ k`, `1 ≤ n` present); no section variables are used. One-tactic probe (`rfl`, `simp`, `infer_instance`, `omega`, `trivial`) closes none of the 12 theorems.
- Automatic checks: all passed; none set aside.
- Overlap check: the three closest-roadmap lists are empty; searched every open head and main by object (Goodstein, Hardy, fast-growing, `ONote`, hydra, hereditary base); the only hit, WellQuasiOrdersAndKruskal, cites Mathlib's `Relation.CutExpand`, which this roadmap does not use; nothing shared.
- Source independence: 8 passages compared with 3 sources (Rathjen, Wilken v2, Abrial), none shared; largest share Caicedo, about 10 of 25 locators, text and contents page not read; by the README's own locators its layers do not follow Caicedo's order (Layer 1 cites p. 389, Layer 2 p. 385–387, Layer 3 p. 384 and 387); contents compared with Rathjen §2 and Wilken §1: independent.
- Research link: Layer 3 is Cichoń's 1983 recursion-theoretic computation of the Goodstein length by Hardy functions, behind the Kirby–Paris (1982) independence result; Wilken (2025) extends the same mechanism (collapse and predecessor commute, length equals a Hardy value) to `Π¹₁-CA₀`. Rests on Wilken v2 §1 and the README.

## Not verifiable

- Caicedo, *Goodstein's function* (2007): no legal copy reached (the sources service found none; the journal archive did not answer). Unverified: Lemma 2.4 and `R_2(266)` (1.1), Definition 1.13 and Corollary 1.15 (2.1), Definition 1.7 and Theorem 1.14(1) (2.3), Theorem 1.6 and the terms from `3` (3.1), Corollary 1.16 (3.3), `G(4)` on p. 384 and the counting from `1`.
- The README's claim in 2.1 that Corollary 1.15 of Caicedo, as printed with `α ≥ β`, fails at `α = ω + 1`, `β = ω`: it depends on Caicedo's Definition 1.13, not read. With Mathlib's sequences the values `3` and `5` are confirmed.
- The descriptions of outside formal work in "Scope and ownership" (the Lean repository of T. Morris, the Isabelle and Rocq developments): not opened.
- Cichoń (1983), Goodstein (1944), Kirby–Paris (1982): cited without locators, not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Caicedo (2007) has the largest share of the locators (about 10 of 25) and was not read; wording and arrangement were not compared with it, and the README says its Corollary 1.15 is false as printed.
- **Licence.** `Suggested.lean` was not compared with the Lean repository `gotrevor/lean-gallery` (Apache-2.0 per the README, lines 377–384), which proves the classical Goodstein theorem; the description says `hereditaryNote` was restated after a diff against it.
- **Scope.** 3.4 rests on one unrefereed note (Abrial, arXiv cs.SE), and the extensions to every non-decreasing schedule (3.4, and 3.1 without `f 0 ≥ 2`) and the comparison 2.3 with Mathlib's hierarchy have no source: the README marks them as proved in the roadmap.
