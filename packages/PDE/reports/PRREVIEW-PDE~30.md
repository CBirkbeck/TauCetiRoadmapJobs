# Review of PDE (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 86 lines changed since `7a67de5`: the five places that called the pinned Hölder theorem and oscillation estimates `n ≥ 3` results now say "every dimension `n ≥ 1`", which is what the pinned declarations state, and the `n = 1, 2` arguments of §5.4 are now described as alternative routes. No finding: accepted, with one format note carried from the previous review, not blocking. Nothing is left for a human to decide.

## N01 — Two line numbers in the Mathlib contract bullet are one off at the pin

In the bullet under "From Mathlib" (lines 242–243), `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean` and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean` at the pinned Mathlib, not 317 and 35. The name and the file alone would stay true.

## Previous findings

- No finding (P1 or P2) was open: the previous review accepted.
- C01 of the previous review (pinned Hölder theorem and oscillation estimates described as `n ≥ 3` results) — repaired: lines 472, 503–504, 2403–2406, 2437–2447 and 2484–2492 now read "in every dimension `n ≥ 1`" and call the `n = 1, 2` arguments "alternative routes, with their own constants".
- N01 of the previous review (two line numbers one off) — not repaired: lines 242–243 still read `Defs.lean:317` and `Basic.lean:35`; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Pinned Hölder theorem, `TauCeti.PDE.exists_holderOnWith_preciseRepresentative` (contract bullet, §5.4 opening and `*Needs:*`) | signature at the pin; `ι` empty; `n = 1`; `n = 3` | binders `[Fintype ι] [DecidableEq ι]`, Haar `mu`; no exponent or dimension hypothesis; constant `C R^(−α) R^(−card ι/2) √∫u²`; empty `ι` closed by subsingleton case | "every dimension `n ≥ 1`" and the constant `C R^(−α) R^(−n/2)‖u‖_{L²(Ω)}` agree with the pin | none |
| Five oscillation estimates of `Analysis/PDE/Regularity/Oscillation.lean` (contract bullet) | the five named declarations at the pin | each carries `[Nonempty ι]` only, i.e. `card ι ≥ 1`; no Sobolev-exponent hypothesis | "all in every dimension `n ≥ 1`" is the pin's range | none |
| §5.4 route paragraph: pinned chain in every dimension, `n = 1, 2` alternatives | proof of the pinned Hölder theorem; the Sobolev-hypothesis form of local boundedness | Hölder proof calls the oscillation estimate and the local bound, both `[Nonempty ι]`; `…_of_forall_eLpNorm_le` takes any `2 < q`, factor exponent `−n(1/2 − 1/q)/(1 − 2/q) = −n/2` | route as described; the retained sentence on a supplied `q > 2` inequality matches the pinned form | none |

The rows for the untouched statements stand as in the previous review, of `7a67de5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract bullets and §5.4 (changed lines) | no other roadmap: only pinned Tau Ceti declarations and §§1.1, 1.4, 1.5, 4.1 of this roadmap | — | — | the change adds, drops or alters no cross-roadmap citation |

- Source locators checked against the text: 0. No target of the seeded sample (1.7, 2.3, 3.1, 3.2a, 3.4a, 4.1, 4.3, 4.6, 5.1, 5.7, 6.1, 6.2, 6.9, 7.1, 8.2) lies in a changed passage; the changed sentences carry no locator.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): `exists_holderOnWith_preciseRepresentative`, its `_drift` form and `_of_isCompact` in `Analysis/PDE/Regularity/HolderContinuity.lean`; the five oscillation estimates in `Analysis/PDE/Regularity/Oscillation.lean`. At the pinned Mathlib: `UpperSemicontinuous`, `EReal`.
- Cross-roadmap citations resolved: 0 in the changed lines; the tools report no cross-roadmap citation of the README that is found nowhere. `CalderonZygmundOperator.weakType_one` is declared in `TauCetiRoadmap/PDE/Suggested.lean`.
- Record of the README at the merge base (`72435ad`): no layer or item removed, retitled or added; against main the folder's change is §§3.2a and 3.4a with their list lines, the library-name and dimension corrections, and one tactic in `Suggested.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean`: no error, `declaration uses sorry` the only warning (26). `Suggested.lean` is unchanged since `7a67de5`, so the `#check @name` comparison and the one-tactic probe were not run again.
- The description's text on PDE ("PDE gains §3.2a … and §3.4a"; "None of PDE, … loses or renumbers a section or gains a supplier") agrees with this head. Every path the pull request changes against main lies in a folder that is the pull request's own; `PROGRESS.md` and `STATUS.md` of this folder equal main's.
- Overlaps: the one other open pull request touching this folder merges cleanly with this one; no cited id is dropped by an open pull request.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis; nothing shared by the changed passages, which describe pinned library declarations.

Source independence: changed passages only; 5 passages (the two contract bullets, the §5.4 opening, route paragraph and `*Needs:*` line) compared with 0 sources, since they describe library declarations and carry no source wording; none shared; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the classical elliptic theory of Gilbarg–Trudinger (1983). The added §§3.2a and 3.4a supply the subharmonic-function input (Demailly's book, Ch. I §4; Hörmander 1990, Theorem 4.1.9) to the pluripotential theory of ComplexComparisonPartII and to CapacityAndFinePotentialTheory. Rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (§3.4a (b)): no legal open copy and no text in the sources cache; not opened, as in the previous review.
- The seeded sample targets have no changed statement or locator and are outside an incremental re-review.

## Source issues

- none

## For the human reviewers

- none
