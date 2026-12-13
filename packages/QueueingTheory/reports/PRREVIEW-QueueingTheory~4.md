# Review of QueueingTheory (pull request #3913 at d097e0a)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the `set_option` line in `Suggested.lean`, is removed, the file elaborates with `sorry` as its only warning, and the repairs changed no statement and introduced no mathematical error. There are two small corrections (the pull request's description now says nothing about the change, and one repaired paragraph cites the supplier's sections by bare numbers that read as this roadmap's own) and four format notes, none blocking. The human reviewers have three questions carried from the previous review (the origin of the proofs in the Lean file, the unread main source, and scope).

## C01 — The description no longer says what the pull request does

The description consists of two validation commands only. A reader must be told that the pull request adds a new roadmap, QueueingTheory (Little's law, the FIFO single-server queue, the M/M/1 sojourn law), and what it consumes. Text that would be right: "Adds the roadmap QueueingTheory. LindleyRecursionAndQueueRuinDuality (on main) supplies the recursion (§1.1) and, with RuinTheory §4.2, the M/M/1 waiting-tail limit used in §6.3; Tau Ceti's renewal library supplies arrival times and counts."

## C02 — In the paragraph after the comparison table, the supplier's sections are now cited by bare numbers

With the pull-request number removed, README line 242 reads "Layers 0–5 consume only §1.1. Layer 6 additionally consumes its kernel-free waiting-tail limit from Layer 4 Examples, through §2.3 and RuinTheory §4.2." This roadmap has its own §1.1 (traces and arrival counts), §2.3 (integrability) and Layer 4 (Little's theorem), so the sentence reads as a citation of them, and "its" has no antecedent. What is meant is the supplier: "Layers 0–5 consume only LindleyRecursionAndQueueRuinDuality §1.1. Layer 6 additionally consumes that roadmap's waiting-tail limit (its Layer 4 Examples, through its §2.3 and RuinTheory §4.2)."

## N01 — TeX delimiters in Layers 5 and 6

Lines 124–208 still write mathematics with `$…$` and `$$…$$` (the displays of §5.2, §5.3, §6.2, §6.3, `\Pr`, `\tfrac`, `\operatorname`), and line 102 has `V_{A(T)}`. Layers 0–4 use Unicode and code spans; the same form is wanted here.

## N02 — Wording left by the repairs

In §2.3 (line 68), "its probability-measure instance is an unconditional Mathlib sanity check for the image of a probability measure" would read more plainly as "its probability-measure instance is Mathlib's, which holds for every image of a probability measure". The heading "Distinct contribution relative to LindleyRecursionAndQueueRuinDuality", "Layer 6 retains" (line 9) and "unfinished targets" (line 248) still describe the contribution's history, not the mathematics.

## N03 — The sanity-check marks are plain comments, and the file still carries a proof development

The nine marks added in `Suggested.lean` ("recorded as a sanity check") are `/- … -/` comments, so the eight declarations that had no docstring still have none; `/-- … -/` would make each mark the docstring. About twenty-five declarations remain proved in full, with undocumented helper lemmas (`tendsto_shift_div`, `prefix_bounds`, `count_mono`, `totalSojourn_div`, `area_eq_sum`, `population_eq_sum`); the statements suffice for an acceptance file.

## N04 — Needs lines and locators

As before: each layer has one `*Needs:*` line for all its sections, and §§1.1–1.2, 2.1, 2.3, 3.1–3.2, 5.1, 5.3, 6.1–6.2 carry no locator; where a statement is proved from the definitions with no source, saying so would tell a reader not to look for one.

## Previous findings

- R01 — repaired: the line `set_option autoImplicit false` is gone; the file has no `set_option`, and elaborates with 65 `sorry` warnings and nothing else.
- C01 — repaired: "Since roadmap files do not import one another, `SharedLindley.lindley` is a concrete local mirror of the supplier equation used to elaborate the interfaces; it is not a second recursion." The docstring says the same.
- C02 — repaired: the instance is proved by `unfold waitingTimeLaw; infer_instance`; §2.3 no longer says "once measurability is known" (wording: N02).
- C03 — repaired: the eight statements and `sojournTime_zero_hasLaw_mm1` each carry a comment marking them as sanity checks (form: N03).
- C04 — not repaired: the sentence is gone, and so is every other sentence of the description (C01).
- C05 — repaired: "*Little's Law as Viewed on Its 50th Anniversary*, Operations Research **59** (2011), no. 3, 536–549", linked to its DOI.
- N01 — not repaired (N01).
- N02 — mostly repaired: no pull-request number or link remains in either file, and the namespace is `SharedLindley`; some process words remain (N02).
- N03 — not repaired (N03).
- N04 — not repaired (N04).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `SharedLindley.lindley` (renamed mirror, §0.1) | supplier's definition on main, n = 0, n + 1 | both: `0 ↦ w`, `n+1 ↦ max (lindley w ξ n + ξ n) 0`; u=(1), s=(2), c=0: `max(0+2−1,0)=1` both sides | same function | none |
| `waitingTimeLaw_isProbabilityMeasure` (§2.3, now proved) | Mathlib instance at the pin; non-measurable map | instance has no hypothesis: total mass 1 in all three branches of `Measure.map_def` (the last a Dirac mass); proof elaborates | true, proved | N02 (wording) |
| §2.3 sentence "unconditional Mathlib … instance" | same declaration | `instance {f : α → β} : IsProbabilityMeasure (map f μ)`, no measurability argument | true at the pin | N02 |
| §6.3 supplier contract as now cited (README lines 248, 277, 288) | λ=1, μ=2; general λ<μ | supplier example `(λ/μ)e^{−(μ−λ)u}` = `½e^{−u}`; RuinTheory 4.2 at c=1, δ=μ: condition `1<2`, value `(1/2)e^{−(2−1)u}`; mean of ξ `½−1=−½<0` | hypotheses covered | none |
| Nine statements marked as sanity checks | diff of the file | statements unchanged character for character; only comments added | unchanged | N03 |

The rows for all other statements stand as in the previous review, of `e919d70`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LindleyRecursionAndQueueRuinDuality §1.1 | yes, on main | yes: the recursion, nonnegativity (n ≥ 1, or w ≥ 0), monotone in w | now cited by name |
| 6.1 | LindleyRecursionAndQueueRuinDuality §3.3 | yes, on main | boundary only: uniqueness of the invariant law stays there | not used |
| scope, "Required supplier" paragraph | LindleyRecursionAndQueueRuinDuality §1.1, §2.3, Layer 4 Examples | yes, on main | yes: `tendsto_measure_lt_lindley_of_integral_neg` for i.i.d. increments of negative mean and measurable W₀ ≥ 0; Examples give the M/M/1 tail for u ≥ 0 | bare numbers at line 242 (C02) |
| supplier contracts | RuinTheory §4.2 | yes, on main | yes: `ruinProb_eq_of_exponential_claims_and_waiting_times`, condition `λ < cδ` | c = 1, δ = μ |

- Source locators checked against the text: none new; the diff changes no locator except the bibliographic data of Little (2011), which now agree with the publisher's record read in the previous review. The sampled sections §2.3 and §6.1, the two the diff touches, carry no source locator.
- Library declarations opened at the pin: Mathlib's pushforward probability instance in `Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`.
- Cross-roadmap citations resolved: 5 (table above), all on main; LindleyRecursionAndQueueRuinDuality's own scope paragraph names QueueingTheory as owner of the comparison, the FIFO queue, traces and Little's law.
- Elaboration: `lake env lean` on `Suggested.lean` gives 65 `sorry` warnings and nothing else (one fewer than before: the instance is proved). No `set_option`, no sorry'd definition or instance.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Automatic checks: the TeX delimiters and TeX-only syntax are N01; nothing else failed.
- No remaining pull-request number, link or the name `Dependency3277` in the README or the Lean file.

Overlap check: read LindleyRecursionAndQueueRuinDuality, QueueingModels, QueueingNetworksAndReversibility (main; the last two as in the previous review, the diff not bearing on them); the Lindley recursion is shared with LindleyRecursionAndQueueRuinDuality, which owns it and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 4 changed passages (the last sentence of §2.3, the "Required supplier" paragraph, the module docstring's dependency section, the References entry for Little 2011) compared with 1 source: none restates a source; the References entry is bibliographic data. Largest share: Sigman's notes, 7 of 15 locators; its text and contents could not be read, as before. The arrangement was not compared again: the diff adds, removes and reorders no layer.

Research link: Layer 4 is the sample-path `L = λW` attributed to Stidham (1974), in the form of Sigman (2009) and Little (2011), by the README's References (texts not read); Layer 6 reaches the M/M/1 sojourn law of Adan–Resing (2015), (4.13), read. LindleyRecursionAndQueueRuinDuality on main supplies the waiting law.

## Not verifiable

- Sigman, *Notes on Little's Law*; Weiss, excerpt of *Scheduling and Control of Queueing Networks*; Little 2011; Stidham 1974; Lindley 1952: not readable, as in the previous review. The diff changes no locator into them.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` contains about twenty-five complete proofs. An earlier description said they come from the proposer's unpublished local Lean project, with the proposer's authorization; the description and docstring no longer mention it. No repository or licence is stated.
- **Not tested.** Sigman's lecture notes hold 7 of the 15 locators and state the main theorem; they could not be read, so wording and arrangement were not compared with them. They are unpublished course notes; the published attribution is Stidham (1974).
- **Scope.** Classical queueing theory with refereed sources (Stidham 1974, Little 2011, Lindley 1952). The main theorem of Layer 4 is already proved inside `Suggested.lean` in about 300 lines.
