# Review of ShoenfieldAbsoluteness (pull request #10161 at f512af8)
**Verdict:** accepted

**Summary.** Accepted: the nine-line import change introduces no mathematical defect, and both the targeted build and direct elaboration succeed. There are no findings, one small correction and two format notes, none blocking. The previous limitation on comparing the text with its sources remains for human review.

## C01 — The verification claim omits the new deprecation warning

The description's Local verification bullet claims “0 errors and 0 non-`sorry` warnings”, but this head produces one deprecation warning at `TauCetiRoadmap/ShoenfieldAbsoluteness/Suggested.lean`, line 4. Say “0 errors, 17 `sorry` warnings and one deprecated-import warning”, or rerun verification after the import correction in N02.

## N01 — Two roadmap-module imports remain

In `TauCetiRoadmap/ShoenfieldAbsoluteness/Suggested.lean`, lines 18–19 still import the `Suggested` modules of TransitiveModelsAndAbsoluteness and SecondOrderArithmetic. The permitted header uses Mathlib and individual Tau Ceti modules; this is the unrepaired part of the previous format note.

## N02 — The new countability import uses a deprecated module name

Replace `Mathlib.Data.Countable.Defs` at `TauCetiRoadmap/ShoenfieldAbsoluteness/Suggested.lean`, line 4, by `Mathlib.Basic.Countable.Defs`: the pinned former module re-exports the latter and marks itself deprecated at `Mathlib/Data/Countable/Defs.lean`, lines 3–5.

## Previous findings

- C01 — repaired: the description still cites “Jech Theorem 25.4; Mostowski 1959”, matching §2.1 and the reference list. This is the earlier correction, not this report's C01.
- N01 — partly repaired: the broad Mathlib import is replaced by eight individual modules; the two roadmap-module imports remain at lines 18–19.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 `Term.eval` pairing, supplied by the new explicit `Mathlib.Data.Nat.Pairing` import | Closed terms `pair one zero` and `pair zero one` | Evaluation: 2 and 1; native `Nat.pair 1 0 = 2`, `Nat.pair 0 1 = 1` | Both equalities elaborate with `rfl`; ordered arguments preserved | Import only |

The rows for untouched statements stand as in the previous review, of `47b5ba0`. No section, target, source or supplier citation changes, so no changed-section supplier table is required.

- Change and PR text: eight imports replace one; all 49 declarations and all README text are unchanged; no change outside the folder; `math.LO` and `core = true` remain. The title and description match except C01.
- Source locators newly checked: 0; no changed source-dependent passage or seeded target. The earlier source-access limitation is retained.
- Pinned library text opened: `Nat.pair` and `Nat.unpair`, `Mathlib/Data/Nat/Pairing.lean`, lines 38–45; the countability compatibility module, `Mathlib/Data/Countable/Defs.lean`, lines 1–5.
- Elaboration: targeted build and direct `lake env lean` both exit 0; this module emits 17 `sorry` warnings and one deprecation warning. A scratch copy prints all 49 explicit signatures with `#check @name`; required model, countability and parameter hypotheses remain, and both pairing probes pass.
- Automatic checks: `depcheck: 169 roadmaps, 1163 edges, 0 problem(s)`; `sections: 0 finding(s) against df7d3363b19f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no reported supplier-gap failure or fingerprint transition. Import form remains N01; the warning is N02.
- Filed text: none found.

Overlap check: TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets and FineStructureOfL were read in the previous review; that audit stands. The import-only change adds no object or ownership claim, and the current overlap report identifies no conflicting change or dropped citation.

Source independence: changed passages only; 0 prose passages compared with 0 sources, since only module imports changed. Largest share remains Jech 2003, 13 of 29 locators, as recorded previously; no layer was added, removed or reordered, so arrangement was not compared again. The previous inability to compare source wording and contents remains.

Research link: Mostowski (1959), Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965); Mostowski, Bull. Acad. Polon. Sci. 7 (1959), verified on the Journal of Symbolic Logic's review record. Texts not read. No source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Jech 2003, Kunen 1980, Lévy 1965, Mostowski 1959 and Kanamori 2009: the previous review could not obtain legal readable texts; no changed passage requires reopening their locators.

Automatic checks set aside as false positives: the targeted build — its reported failure is a deprecated-import warning, not an elaboration failure; the targeted build and direct elaboration both exit 0. The warning is real and retained as format note N02, rather than a blocking build finding.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (13 of 29) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.
