# Review of TuringMachines (pull request #10158 at 8d4faf5)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both about ownership of the step-system layer and none about the truth of a headline. Section 0.1's fuel-indexed execution and section 0.2's macro-bisimulation restate what the pinned Mathlib already has in `Mathlib/Computability/StateTransition.lean` (R01), and the same combinators are owned a second time by the open roadmap CounterMachinesAndTagSystems (R02). Every stated theorem I recomputed is true and `Suggested.lean` elaborates with `sorry` as its only warning. There are six small corrections and two format notes, none blocking; two attributions (Turing 1936, Hartmanis–Stearns 1965) are questions because the texts could not be read legally, and one point is left for a human.

## R01 (P2) — The step-system layer of 0.1 and the macro-bisimulation of 0.2 restate Mathlib's `StateTransition` API, which the README neither cites nor compares with

An implementer of Layer 0 would build a second copy of a framework Mathlib already has, and every later halting statement (`Halts (Turing.TM0.step M₀) …`, `Halts M.zipStep …`) would be stated in a notion that Mathlib's own Turing-machine theorems (`Turing.TM0.eval`, `Turing.TM1to0.tr_eval`, `Turing.PartrecToTM2.tr_eval`, all phrased with `StateTransition.eval` and `Respects`) cannot be applied to without a bridge that no section plans. The Summary says the model is built "from first principles", and the `*Needs:*` lines of 0.1 and 0.2 and the Mathlib contracts name nothing from that file.

At the pin, `Mathlib/Computability/StateTransition.lean` has, for `f : σ → Option σ` with `none` as halting: `StateTransition.eval`, `Reaches`, `Reaches₁`, `EvalsTo` (a step count `steps` with `(flip bind f)^[steps] a = b`), `EvalsToInTime` (the same with `steps ≤ m`), `Respects f₁ f₂ tr` (each step of `f₁` is matched by one or more steps of `f₂`, and halting by halting) and `tr_eval_dom` (under `Respects`, `(eval f₂ a₂).Dom ↔ (eval f₁ a₁).Dom`). I checked the identification in a scratch copy of `Suggested.lean`: `evalN step k x = (flip bind step)^[k] (some x)` is proved by induction in three lines, so `HaltsIn step k x` is exactly inhabitedness of `EvalsToInTime step x none k`, and `Halts step x` is `(StateTransition.eval step x).Dom`. With `tr y x := x = enc y`, `halts_iff_of_macroBisim` is `tr_eval_dom` except in one clause: the roadmap lets the micro-system halt after several steps when the macro-system halts, where `Respects` asks for `f₂ a₂ = none` at once.

The smallest change: cite `StateTransition.eval`, `EvalsTo`, `EvalsToInTime`, `Reaches₁`, `Respects` and `tr_eval_dom` in the `*Needs:*` lines of 0.1 and 0.2 and under "From Mathlib"; either define `Halts` and `HaltsIn` through them or add to 0.1 the comparison as a target (`Halts step x ↔ (StateTransition.eval step x).Dom`, and the iterate identity above); and state 0.2 as what it adds to `tr_eval_dom`, namely the delayed-halting clause. The identities `evalN_add`, `haltsIn_le_mono` and the divergence criterion stay only where Mathlib lacks them.

## R02 (P2) — The combinators `evalN`, `HaltsIn`, `Halts`, `Diverges` and their API are owned both here and by the open roadmap CounterMachinesAndTagSystems

Two roadmaps that each say they stand independently of the other would put the same four definitions and the same three lemmas into the library twice. Section 0.1 here defines the four combinators and proves `evalN_add`, `haltsIn_le_mono` and `diverges_iff_not_halts`; section 0.1 of CounterMachinesAndTagSystems (open pull request #10160, README lines 55–60 and 90–94) defines the same four, with the same bodies, as "shared total fuel-indexed combinators" and proves the same three lemmas, and its `Suggested.lean` declares them again (lines 22–35). Each README's Summary says the roadmap "sits independently alongside" the other, and neither Scope section assigns the combinators.

The smallest change, after R01: what remains beyond Mathlib's `StateTransition` has one owner. This roadmap is the one of the two that the merge order lists, so say under "Scope and ownership" that 0.1 owns the fuel-indexed combinators and their identities, and drop "independently" for CounterMachinesAndTagSystems in the Summary, which then cites TuringMachines §0.1; or, if the two are to stay independent, state in both that the only shared layer is Mathlib's and keep no combinator of one's own in either.

## C01 — No statement carries a locator, and the one source that could be read supports less than it is cited for

Every result is cited by author and year alone ("Radó 1962", "Hartmanis–Stearns 1965", "Turing 1936", "Ben-Amram–Petersen 2002"), so a reader cannot find the theorem or check its hypotheses. Give each a theorem or section number and a printed page. For the theory-independence theorem of 2.2, cited to "Radó 1962; Yedidia–Aaronson 2016": Yedidia–Aaronson (arXiv:1605.04343v1, §1.3) argue only that the value of `BB(k)` is unprovable in ZFC for the `k` of their machine, not that every `Π⁰₁`-sound r.e. theory proves no upper bound from some threshold on. The general statement and its dovetailing route are correct as the README gives them; cite §1.3 for the ZFC instance and either say the general form is derived here or add a source that states it.

## C02 — GeneralizedCollatzMaps, named as the consumer of Layer 0 and as an owner, is not a roadmap anywhere

The Summary says the model is "consumed by GeneralizedCollatzMaps (for the Antihydra TM reduction)" and the Scope section says generalized Collatz maps "belong to GeneralizedCollatzMaps (which consumes Layer 0 here)". No roadmap of that name is on main or in an open pull request (the only texts that name it are this README and CounterMachinesAndTagSystems). Say that the reduction is outside this roadmap and planned, without assigning it to a named owner.

## C03 — Three Lean statements say less, or something slightly different, than the README items of the same name

`zipHalts_iff_intHalts` in the README (0.1) is the bisimulation for every finitely supported configuration, preserving step count, marks and read cells; the Lean theorem is the blank-tape equivalence of `HaltsIn` only, although `busyBeaverMarks` is defined on zipper tapes and `busyBeaverSpace` on `ℤ`-tapes, so `Σ ≤ BB_space` needs the full form. `busyBeaver_ordering_and_mono` in the README includes `busyBeaverSteps n m ≤ busyBeaverSteps n (m + 1)`; the Lean conjunction has no clause in `m`. `exists_universal_stdTM` in the README has a start state `q_U`; the Lean statement starts in state `0`. Either state the Lean forms in the README items, or say in each docstring that it is the blank-tape (respectively `n`-only) part.

## C04 — Headlines of the Summary that are absent from `Suggested.lean` are not named in its module docstring

The Summary lists as headlines the undecidability of halting, symmetry invariance and the per-machine bound `marks ≤ space ≤ steps`; the Lean file states none of them, and its docstring says only that every other target is in the README. Undecidability needs the coding `StdTMCode` with its `Primcodable` instance, which is itself a target of 1.2, so it is not statable yet: the docstring should say so. The per-machine bound is statable with the definitions already in the file. In 1.2 the clause on `encTM : StdTMCode → List ℕ → List Bool` ("and analogously") has no conclusion: say which machine halts on which tape, or cut it.

## C05 — The reduction to two symbols is used by three routes and is no target

The first route for Turing completeness passes through Mathlib's chain to `Turing.TM0` and `exists_stdTM_simulating_tm0`, which keeps the alphabet `Γ`, yet concludes with a machine over `Bool`; the second route and the route of 1.2 invoke "fixed-width binary symbol coding", and 1.2 cites §1.1 for it, where no such statement stands. At the pin Mathlib has the alphabet reduction for `TM1` (`Turing.TM1to1`, with `Turing.TM1to1.exists_enc_dec` and `tr_respects`, in `Mathlib/Computability/TuringMachine/PostTuringMachine.lean`). Add `Turing.TM1to1` to the `*Needs:*` line of 1.1 and name it in the route, or state the binary recoding of a `StdTM` as an item of 1.1.

## C06 — Standard Text Format is a target whose only source is a wiki

Section 0.2 asks for an encoder and decoder of a character format (letters `A`–`Y`, digits, bounds `n ≤ 25`, `m ≤ 10`) with a round-trip theorem, cited only to `wiki.bbchallenge.org`. No theorem of the roadmap uses it; it serves to write examples such as `1RB1LB_1LA1RZ`. It would read more safely as notation in the Conventions (where it already stands) than as a target, unless a published source for the format is cited.

## N01 — Eight names in code font are declared nowhere

`evalN_add`, `haltsIn_le_mono`, `diverges_iff_not_halts`, `marks_le_space_le_steps`, `StdTM.intStepWithTape`, `stdTM_symmetry_invariance`, `StdTMCode` and `not_computable_stdTM_halts` appear as if declared; `Suggested.lean` has none of them. State these facts in prose, or say the names are proposed.

## N02 — Two points of form

`exists_tm0_simulating_stdTM` and `exists_stdTM_simulating_multiTape` carry `letI` inside their statements (lines 100, 145, 147 of `Suggested.lean`); an instance binder or a named instance reads more robustly. Crossref gives Yedidia–Aaronson as *Complex Systems* 25, pages 297–328, where the References say 297–327.

## Questions for the author

- Section 1.2 and the Summary attribute a fixed 2-symbol universal machine to Turing 1936. Is the restriction to two symbols in that paper, or only the universal machine, with the two-symbol reduction due to a later source? I could not read the paper legally (the publisher's page refuses the request).
- Section 1.1 attributes to Hartmanis–Stearns 1965 the simulation of a `k`-tape machine on input `w` with bound `C (t + |w| + 1)²` and equal final tape. Which theorem of that paper is meant, and is it stated there for machines with input, or for sequence generators? The publisher's page refuses the request.
- The Conventions say that not counting the landing cell of the halting step for `BB_space` matches Ben-Amram. Where do Ben-Amram and Petersen define the space function? The article is behind a paywall.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `evalN`, `HaltsIn`, `Halts` | compare with Mathlib iterate | `evalN step k x = (flip bind step)^[k] (some x)` proved in scratch; `HaltsIn` gives `EvalsToInTime … none k` | duplicates Mathlib | R01, R02 |
| 0.1 bisimulation, Lean blank-tape form | `1RZ---`; shift by `k` | zip and int both halt at `t = 1`; `tape'(head+k) = tape(head)` | true; Lean is a special case | C03 |
| 0.1 `marks ≤ space ≤ steps` | `1RZ---`; landing-cell variant | marks 1, space 1, steps 1; with landing cell space would be 2 > 1 | true as stated | none |
| 0.2 symmetry invariance | `σ 0 ≠ 0`, `τ` swapping 0 and 1 | start state and blank change, run differs | Check true | N01 |
| 0.2 `halts_iff_of_macroBisim` | `α = β = Unit`, `step₂ = some`, `step₁ = none`, `k = 0` | left side true, right false when `0 < k` dropped; with `0 < k` both directions proved by hand | true; positivity needed | R01 |
| 1.1 `StdTM` → `TM0` | witness `inl q ↦ write`, `inr (d,q') ↦ move` | 2 `TM0` steps per step; halting iff `M q a` halts | true | N02 |
| 1.1 `TM0` → `StdTM` | `move`, `write b`, `none` | 1 step; 2 steps (`b,R` then unchanged,`L`); halt | true | none |
| 1.1 multi-tape simulation | `k = 1`; `m = 1`; `t = 0`; `w` with inner blanks | direct projection; trivial alphabet; hypothesis false at `t = 0`; raw cells read as `embed` tuples | true; `Tape.nth` is head-relative, covered by final alignment | question on source |
| 1.1 Turing completeness | route via Mathlib chain | chain ends over alphabet `Γ`, target over `Bool` | statement true; route lacks recoding | C05 |
| 1.2 universal machine | derive from 1.1 with a universal code | `enc c x = replicate (encode (c, x)) true` is computable | true; not a one-tactic consequence | C03, C04 |
| 2.1 definitions | `n = 0`, `m = 0`; `m = 1`; `(1, 2)` | 0; marks 0, steps `n`, space `n`; all three equal 1 | Checks true | none |
| 2.1 ordering and growth | redirect halts to a fresh state | steps `t + 1`; `m = 1`: `n < n + 1` | true | C03 |
| 2.2 Radó domination | route arithmetic | `n + c + 1 ≤ 2n` iff `n ≥ c + 1`; covers all `m ≥ 2(c + 1)` | true | C01 |
| 2.2 uncomputability | `f = BB(·, 2)` | `f n < f n` for large `n` | true | none |
| 2.2 theory independence | `provesBound n B := (B = 0)`; `False` | sound fails, conclusion fails; trivial | true; soundness needed; `BB(n) ≤ B` is `Π⁰₁` | C01 |

- Source locators checked against the text: 1 source read (Yedidia–Aaronson, arXiv v1, §§1.2–1.3); known values `1, 6, 21, 107` and `47,176,870` agree with the Scope section.
- Library declarations opened at the pin: `StateTransition.eval`, `Reaches`, `Reaches₁`, `Respects`, `tr_eval_dom`, `EvalsTo`, `EvalsToInTime` (`Mathlib/Computability/StateTransition.lean`); `Turing.TM0.Machine`, `Turing.TM0.step`, `Turing.TM1to1.exists_enc_dec` (`PostTuringMachine.lean`); `ComputablePred.halting_problem` (`Halting.lean`); `Sum.inhabitedLeft` is a definition, not an instance.
- Cross-roadmap citations: no `*Needs:*` line cites another roadmap, so there is no table of supplier citations; CounterMachinesAndTagSystems and ComputabilityTheory read at their heads.
- Dependency check: `depcheck: 166 roadmaps, 1151 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. No fingerprint changes.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and no other; one-tactic probes (`simp`) on `zipHalts_iff_intHalts` and on the first ordering clause do not close.
- Downstream use: Radó domination, 4 clauses: computable `f` → Mathlib `Computable`; `Σ`, `BB_space`, `BB` → 2.1; unary machine for `g` → 1.1 Turing completeness; monotonicity → 2.1.
- Downstream use: the model handed to later reductions, 3 clauses: `StdTM` and step → 0.1; halting → 0.1 (Mathlib `StateTransition.eval`, R01); macro-step transfer → 0.2 (Mathlib `tr_eval_dom`, R01).
- Filed text: none found.

Overlap check: read CounterMachinesAndTagSystems, ComputabilityTheory, SatisfiabilityComplexity; the fuel-indexed combinators are shared with CounterMachinesAndTagSystems (owner to be this roadmap, R02); nothing shared with the other two (ComputabilityTheory cites Mathlib's halting problem and has no machine model; SatisfiabilityComplexity uses `Turing.FinTM2`).

Source independence: 5 passages compared with 1 source (Yedidia–Aaronson), none shared; largest share the BusyBeaverWiki, 4 of 12 named citations; contents not compared with it (not read); Radó, Turing, Hartmanis–Stearns and Ben-Amram–Petersen could not be read.

Research link: the headline targets are Radó's non-computability of the Busy Beaver functions (Radó 1962), the universal machine (Turing 1936) and unprovability of Busy Beaver values in set theory (Yedidia–Aaronson 2016); rests on the README's references and on Yedidia–Aaronson §1.3 as read.

Scope: mainstream mathematics — Radó, Bell System Tech. J. 41 (1962); Turing, Proc. London Math. Soc. (2) 42 (1937); Hartmanis–Stearns, Trans. AMS 117 (1965); Yedidia–Aaronson, Complex Systems 25 (2016); venues verified in Crossref metadata; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Radó 1962: the DOI resolves to a host in no licence class; not read.
- Turing 1936: the publisher's page refuses the request; not read.
- Hartmanis–Stearns 1965: the publisher's page refuses the request; not read.
- Ben-Amram–Petersen 2002: paywalled; cited by locator only.
- The BusyBeaverWiki conventions for Standard Text Format and `BB_space`: not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source named most often is the BusyBeaverWiki (4 of 12 named citations in `TauCetiRoadmap/TuringMachines/README.md`); its text was not read, so wording and arrangement were not compared with it.
