# Review of CounterMachinesAndTagSystems (pull request #10160 at b204cc0)
**Verdict:** accepted

**Summary.** Accepted: the five changed lines introduce no new finding, and the previous correction to the pull request's description is repaired. There are no small corrections or format notes. The revised Hopcroft–Ullman locator remains unverified because no legal text was available; the previous human-review questions remain.

## Previous findings

- C01 — repaired: the description now says “Barzdin–Schroeppel obstruction” and names `exists_twoTag_undecidable`, `exists_cyclicTag_undecidable`, and `not_computable_cyclicTag_halts`.
- Previous locator question — revised but not verifiable: §0.3, line 151, now cites Chapters 6–7; References, lines 407–408, assigns decision algorithms to Chapter 6 and counter machines to Chapter 7. No legal text was available to confirm these locations.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 `minsky1_halting_decidable`, cited by the changed locator | `S=1`, instruction `decJump 0 0`, `c=0,1,2` | Horizons `7,8,9`; each run reaches `(0,0)` and repeats forever. Halting: false; bounded halting: false. | Both sides agree in all three cases. | Citation only. |
| §0.3 `minsky1_halting_decidable`, cited by the changed locator | `S=2`, instructions `decJump 1 0`, `halt`; `c=0,1,2` | First `none` at steps `2,3,4`; horizons `25,27,29`. Halting: true; bounded halting: true. | Both sides agree in all three cases. | Citation only. |

The rows for untouched statements stand as in the previous review, of `4acd995`.

- Source locators: 1 revised locator attempted, 0 verified against source text; Hopcroft–Ullman 1979, Chapters 6–7, could not be obtained legally. No source, section, or target was added.
- Library declarations opened: `StateTransition.eval`, `Mathlib/Computability/StateTransition.lean:36`, and `StateTransition.EvalsToInTime`, same file, line 269; the latter means at most the stated horizon.
- Signatures: the supplied elaborated types of `minsky1HaltingBound` and `minsky1_halting_decidable` agree with §0.3; all four binders `S`, `M`, `q`, `c` remain. No Lean declaration changed.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; independent dependency and section reruns produced the outputs below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CounterMachinesAndTagSystems/Suggested.lean` passed, with only 12 `sorry` warnings.
- Cross-roadmap citations: none in the changed section's needs; no supplier changed. No file outside the roadmap folder changes; the worktree remains unmodified.
- Overlap check: TuringMachines, ComputabilityTheory, DegreeTheory, HigherRecursionTheory; their scope audit stands as in the previous review, with no shared ownership found. This change adds no object.
- Filed text: none found.

```text
depcheck: 169 roadmaps, 1166 edges, 0 problem(s)
sections: 0 finding(s) against df7d3363b19f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: changed passages only: 2 citation passages inspected, 0 compared with source text because Hopcroft–Ullman 1979 was unavailable. The previous review's largest-share source, Minsky 1961/1967, remains unread. No layer was added, removed, or reordered, so the arrangement comparison was not repeated. No source material was introduced beyond the revised locators and description of their subject matter.

Research link: Layer 0 is Minsky's two-counter universality (Minsky 1961); Layer 1 is the `2`-tag universality of Cocke–Minsky 1964 and the cyclic tag systems Cook 2004 uses for Rule 110; Layer 2 is Conway 1987. Rests on the README's references and on Cook 2004 §2 as read.

Scope: mainstream mathematics — computability theory (logic). Minsky, Ann. of Math. 74 (1961), Cocke–Minsky, J. ACM 11 (1964), Conway, Springer (1987): DOIs resolve to JSTOR, ACM, Springer; Cook, Complex Systems 15 (2004) 1–40, read in the publisher's copy. No cited author matches the pull request's author. Lowest rung sits on Mathlib's `Nat.Partrec.Code`.

## Filed text

Filed text: none found.

## Not verifiable

- Hopcroft–Ullman 1979, Chapters 6–7: the sources service's bibliographic lookup found no legal source; neither the revised locator nor the chapter descriptions could be checked against the book or its contents.
- Minsky 1961/1967, Cocke–Minsky 1964, Conway 1972/1987, Barzdin 1963, and Schroeppel 1972 remain unread as recorded in the previous review; their citations were unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Minsky 1961/1967, could not be read, so wording and arrangement were compared only with Cook 2004 and, for the changed passages, Wang 1963 in the previous review.
- Scope: the horizon `c₀ S + S³ + 3 S² + 2 S + 1` of §0.3 and the three-pass tag encoding of §1.1 are the roadmap's own; README §§0.3 and 1.1 say so. The classical results they prove are refereed; these forms are not.
