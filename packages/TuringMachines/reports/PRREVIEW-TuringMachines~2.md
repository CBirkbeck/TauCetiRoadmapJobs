# Review of TuringMachines (pull request #10158 at 8cd5231)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the step-system layer is now Mathlib's `StateTransition`, and no combinator is owned twice), every statement I recomputed is true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and one format note, none blocking. Three locators (Hartmanis–Stearns, Hopcroft–Ullman, Radó) are questions because the texts cannot be read legally, and one point is left for a human.

## C01 — The Summary attaches `marks ≤ space ≤ steps` to runs from arbitrary configurations, where it fails

The first headline bullet of the Summary (lines 20–22) speaks of machines "over arbitrary state and symbol types" on arbitrary tapes and adds "(satisfying `marks ≤ space ≤ steps`)". From a tape that already carries two marks, a machine that halts on its first step has marks 2 (or 3), space 1, steps 1. Section 0.1 states the bound correctly, for a machine "started on the **blank tape**". Add "from the blank tape" to the parenthesis.

## C02 — Symmetry invariance and the per-machine metric bound are statable at the pin, and the module docstring gives no reason for leaving them out

The docstring of `Suggested.lean` (lines 15–17) says these two items of the Summary's first headline bullet "are specified in `README.md`", without naming a missing carrier. Both elaborate with the definitions already in the file: the relabelled machine is `fun q a ↦ let r := M (σ.symm q) (τ.symm a); (τ r.1, r.2.1, r.2.2.map σ)`, and blank-tape halting invariance for it, as well as the bound `ncard {final non-blank cells} ≤ ncard {cells read before t} ≤ t` for a single machine, were accepted by Lean in a probe copy of the file. Either state them, or say in the docstring and the Summary that they are supporting lemmas for Layer 2 (whose ordering `busyBeaverMarks ≤ busyBeaverSpace ≤ busyBeaverSteps` is stated) and not headlines.

## C03 — Mathlib's compiler to `Turing.TM2` starts from `Turing.ToPartrec.Code`, not from `Nat.Partrec.Code`

The route for Turing completeness in 1.1 (line 217) opens with "Mathlib's built-in compilation chain `Nat.Partrec.Code → Turing.TM2`". At the pin `Turing.PartrecToTM2.tr_eval` (`Mathlib/Computability/TuringMachine/ToPartrec.lean`) evaluates a `Turing.ToPartrec.Code` on a `List ℕ`; the passage from a partial recursive function to such a code is `Turing.ToPartrec.Code.exists_code` (`Mathlib/Computability/TuringMachine/Config.lean`), which takes `Nat.Partrec'`, reached by `Nat.Partrec'.of_part` (`Mathlib/Computability/PartrecBasis.lean`). An implementer following the `*Needs:*` line would not find the first arrow. Name these two declarations in the route and on the `*Needs:*` line of 1.1.

## C04 — The initialization chain of 1.2 is one state short by the README's own argument in 2.2

Section 1.2 (lines 250–251) reduces blank-tape halting by "prepending a finite `|enc c x|`-state initialization chain to `U`". A chain that writes one cell per state and moves each time ends one cell beyond the word, never on its first cell when the word has three or more symbols; the route of 2.2 says exactly this ("Because `StdTM` has no stay-in-place move … appending `1` turnaround state"). Undecidability is unaffected; write "`|enc c x| + 1` states" or drop the count.

## N01 — A Check names a Lean binder

The Check of 2.2 refers to "`hsound`", a binder of `exists_bb_unprovable_upper_bound`; a reader of the README alone has no such name. "The soundness hypothesis" says the same.

## Questions for the author

- Section 1.1 and the Summary cite the quadratic one-tape simulation as "Hartmanis–Stearns 1965, Theorem 2, pp. 291–293" and "Hopcroft–Ullman 1979, Theorem 7.8, pp. 161–163". Is Theorem 2 of Hartmanis–Stearns the one-tape square law, or their speed-up theorem (the square law being a later-numbered theorem)? Is Theorem 7.8 of Hopcroft–Ullman the multitape theorem, or a theorem on counter machines (the multitape theorem being 7.2, and the quadratic time bound a theorem of Chapter 12)? The publisher's page for the article refuses the request and the book has no legal open copy, so neither number could be checked.
- Sections 2.1 and 2.2 and the Summary cite "Radó 1962, §3, pp. 879–882" for finiteness, the ordering, monotonicity and domination, the last also for `BB_space(n, 2)`. Does Radó's §3 treat a space function at all, or only `Σ` and `S`? If only those, the Summary's "Radó's theorem (1962, §3) proves that `Σ(n, 2)`, `BB_space(n, 2)`, and `BB(n, 2)` eventually dominate" should credit Radó for `Σ` and `S` and derive the space case from `Σ ≤ BB_space`. The article's host is in no licence class the reviewer may read from.
- The Conventions call counting only the cells read before halting "the `bbchallenge` read-cell convention" and no reference now carries it. Which published source fixes this convention?

## Earlier findings

- R01 (step-system layer restates Mathlib): repaired. The Conventions now read "No separate generic step-system layer is introduced", halting is `(StateTransition.eval step x).Dom`, and 0.2 is stated as what it adds to `StateTransition.tr_eval_dom`.
- R02 (combinators owned twice): repaired. Neither this README nor CounterMachinesAndTagSystems at its open head defines a fuel-indexed combinator; both say the shared layer is Mathlib's.
- C01 (no locators): partly. Every result now has a section or theorem number and pages; the general threshold form of 2.2 is said to be "derived directly from Radó domination by dovetailing". Three of the numbers are questions above.
- C02 (GeneralizedCollatzMaps): repaired ("a planned roadmap on generalized Collatz maps").
- C03 (Lean and README forms differ): repaired; the `m`-clause is in the Lean conjunction, the README starts `U` in state `0`, and `zipHalts_iff_intHalts` is called the blank-tape specialization in both.
- C04 (headlines absent from the docstring): partly; the docstring names them, see C02 above.
- C05 (two-symbol reduction unowned): repaired; `Turing.TM1to1`, `Turing.TM1to1.exists_enc_dec` and `Turing.TM1to1.tr_respects` are in the route and the `*Needs:*` line.
- C06 (Standard Text Format as a target): repaired; it is notation in the Conventions only.
- N01, N02: repaired (no undeclared name in code font, no `letI`, pages 297–328).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: bounded halting | `step x = none`; `k = 0` | iterate at `k = 1` is `none`; at `k = 0` is `some x`; `none` absorbing | equivalence true; halting step counts 1 | none |
| 0.1 bisimulation, `zipHalts_iff_intHalts` | `1RZ---`; move right | both halt at `k = 1`; `Tape.move right` gives `nth (i+1)`, `intStep` gives `head + 1` | true, conventions agree | none |
| 0.1 `marks ≤ space ≤ t` | `1RZ---`; tape with two marks, halt at step 1 | blank: 1, 1, 1; marked tape: marks ≥ 2 > space 1 | true from blank tape only | C01 |
| 0.2 symmetry invariance | `τ` swapping 0 and 1; `σ 0 ≠ 0` | blank and start change; Check true; statement elaborates | true | C02 |
| 0.2 `halts_iff_of_macroBisim` | `α = β = Unit`, `step₂ = some`, `step₁ = none` with `Reaches` | left true, right false; with `Reaches₁` both directions proved by hand (determinism, infinite path) | true; `Reaches₁` needed | none |
| 1.1 `StdTM` → `TM0` | `inl q ↦ write`, `inr (d, q') ↦ move` | 2 steps per step; halts iff `M q a` has `none` | true | none |
| 1.1 `TM0` → `StdTM` | `move d`; `write b`; `none` | 1 step; 2 steps (`b`,R then same,L); halt | true | none |
| 1.1 multi-tape simulation | `k = 1`; `t = 0`; larger `t` after halting; `w` with blanks | projection; hypothesis false; bound weaker, still true; raw cells project by `proj₀ ∘ embed = id` | true; sweep cost `O(t + |w|)` per step | question on locator |
| 1.1 Turing completeness | `y = 0`; route through Mathlib | zero `true` cells; compiler takes `ToPartrec.Code` | true; route misnames first arrow | C03 |
| 1.2 universal machine | universal code, `enc c x = replicate (encode (c, x)) true` | computable; halting iff `(c.eval x).Dom` | true, not one tactic | C04 |
| 2.1 definitions and Checks | `n = 0` or `m = 0`; `m = 1`; `(1, 2)` | 0; marks 0, steps `n`, space `n`; all three 1 | Checks true | none |
| 2.1 ordering and monotonicity | fresh halting state; unused state; unused symbol | steps `t + 1`; same values in `n + 1`, `m + 1` | true | none |
| 2.2 Radó domination | route arithmetic; head position | `n + c + 1 ≤ 2n` iff `n ≥ c + 1`; prefix ends on cell `-n`, turnaround lands on `-(n-1)`, the first `1` | true | none |
| 2.2 uncomputability | `f = BB(·, 2)` and the other two | `f n < f n` for large `n` | true | none |
| 2.2 theory independence | `provesBound n B := (B = 0)`; `False` | sound fails and conclusion fails; trivial; search over `(m, B)`, `m ≥ n`, is total | true; soundness needed | none |

- Source locators checked against the text: 1 (Yedidia–Aaronson, arXiv:1605.04343v1, §1.3, YedidiaAaronson2016 lines 100–157: the `ZFC` instance for one explicit `k`, and that `BB` outgrows computable functions); the general threshold form is the README's own derivation, as it says.
- Library declarations opened at the pin: `StateTransition.eval`, `Reaches`, `Reaches₁`, `Respects`, `tr_eval_dom`, `EvalsTo`, `EvalsToInTime` (`Mathlib/Computability/StateTransition.lean`); `Turing.TM0.Machine`, `Turing.TM0.step`, `Turing.TM1to0`, `Turing.TM1to1.exists_enc_dec`, `Turing.TM1to1.tr_respects` (`PostTuringMachine.lean`); `Turing.TM2to1`, `Turing.PartrecToTM2.tr_eval`, `Turing.ToPartrec.Code.exists_code`; `REPred`, `Computable₂`, `ComputablePred.halting_problem`, `Primcodable`; the Tau Ceti folder `TauCeti/Computability/TuringMachine/` uses `FinTM2`; no Busy Beaver or 5-tuple machine in either library.
- Cross-roadmap citations: no `*Needs:*` line cites another roadmap, so there is no table of supplier citations. No change outside the folder; `metadata.toml` has `math.LO` and `core = true`.
- Dependency check: `depcheck: 160 roadmaps, 1129 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No fingerprint changes.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and no other; `#check` types of the 24 declarations agree with the README (no lost binder); none of the 11 theorems closes with `rfl`, `simp`, `simp_all`, `infer_instance` or `exact?`.
- Downstream use: Radó domination, 4 clauses: computable `f` → Mathlib `Computable`; `Σ`, `BB_space`, `BB` → 2.1; unary machine for `g` → 1.1 Turing completeness; monotonicity in `n` → 2.1.
- Downstream use: the model handed to later reductions, 3 clauses: `StdTM` and its step → 0.1; halting → Mathlib `StateTransition.eval`; macro-step transfer → 0.2. Theory independence, 3 clauses: c.e. predicate → Mathlib `REPred`; soundness → 2.1 `busyBeaverSteps`; contradiction → 2.2 domination.
- Filed text: none found.

Overlap check: read CounterMachinesAndTagSystems, ComputabilityTheory, SatisfiabilityComplexity; nothing shared (CounterMachinesAndTagSystems states no Turing machine and no step-system layer; ComputabilityTheory has oracle programs and no machine model; SatisfiabilityComplexity uses Mathlib's `Turing.FinTM2`).

Source independence: 6 passages compared with 1 source (Yedidia–Aaronson §§1.2–1.3), none shared; largest share Hopcroft–Ullman 1979, 5 of 25 locators; its contents were not compared (no legal copy read); Radó, Turing, Shannon, Hartmanis–Stearns and Ben-Amram–Petersen could not be read.

Research link: the headline targets are Radó's non-computability of the Busy Beaver functions (Radó 1962), the universal machine (Turing 1936) and unprovability of Busy Beaver values in set theory (Yedidia–Aaronson 2016); rests on the README's references and on Yedidia–Aaronson §1.3 as read.

Scope: mainstream mathematics — Radó, Bell System Tech. J. 41 (1962); Turing, Proc. London Math. Soc. (2) 42 (1937); Hartmanis–Stearns, Trans. AMS 117 (1965); Yedidia–Aaronson, Complex Systems 25 (2016); venues verified by DOI resolution to the publishers' pages; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Radó 1962: the DOI resolves to a host in no licence class; not read.
- Turing 1936: the publisher's page refuses the request; §§6–7, pp. 241–246 not checked.
- Hartmanis–Stearns 1965: the publisher's page refuses the request; Theorem 2, pp. 291–293 not checked.
- Hopcroft–Ullman 1979 and Shannon 1956: books with no legal open copy; Theorem 7.8, §7.5, §8.3 and pp. 157–165 not checked.
- Ben-Amram–Petersen 2002: paywalled; §2, pp. 2–3 cited by locator only.
- Yedidia–Aaronson 2016, printed pages 301–304: only the arXiv version was read (§1.3 is on its pages 3–4); the journal's page numbers were not checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators is Hopcroft–Ullman 1979 (5 of 25 in `TauCetiRoadmap/TuringMachines/README.md`); no legal copy was read, so wording and arrangement were not compared with it.
