# Review of GeneralTheoryOfProcesses (pull request #10411 at a429505)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `84565d7`. The one finding of the previous review is repaired: both fingerprint entries for §4.2 and item 4.2.5 now record the changed hypothesis as strengthened, and the corrected statement (finite variation on a locally finite order for pseudometric values, with the infinite-distance counterexample) stands as verified. Two small corrections and two format notes remain, all on text this pull request did not write and none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: README §§1.6–3.2 still contain broad source pointers

`TauCetiRoadmap/GeneralTheoryOfProcesses/README.md` still cites “He–Wang–Yan, Chapter 1” (line 1107), “Chapter VIII §2” (line 2062) and “Chapter V” (line 2789), and the closed-martingale item at line 1928 names Diestel–Uhl with no numbered locator. A reader cannot check a statement against a whole chapter. Exact theorem or section numbers would repair it, in a separate pull request; this pull request leaves that text alone.

## C02 — Untouched text: README §2.4 lists a null-augmentation module its routes do not use

The needs line of §2.4 (line 2299) lists `TauCeti.Probability.Martingale.NullAugmentation`, but the routes of that section work with first crossings on finite grids and augment no filtration, so the line schedules a prerequisite nothing there uses. Dropping the module from that line belongs in a separate pull request; §2.6 has its own dependency on it.

## N01 — Untouched text: Suggested.lean and the README target lists keep their catalogue form

`TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` admits 144 theorems, API targets included, and the README puts many proposed names in code font that the Lean file does not declare. A separate cleanup could keep the headline signatures in Lean and write undeclared proposals in prose.

## N02 — Untouched text: the README's opening and the Lean file's provenance prose address implementers

“**Take code from it.**” (README line 58) and the directions in `Suggested.lean`, lines 39–44, say how to work rather than what is to be proved. For a separate cleanup.

## Previous findings

- R01 — repaired: `goals/fingerprint-changes/GeneralTheoryOfProcesses-0b5fa8e1.toml` now has `kind = "strengthened"` for both `GeneralTheoryOfProcesses.4.2` and `GeneralTheoryOfProcesses.4.2.5`, each with a note naming the withdrawn infinite-distance case. The repair touched no file of the folder.
- C01 (small correction, untouched text) — not repaired; written again above.
- C02 (small correction, untouched text) — not repaired; written again above.
- N01, N02 (format notes, untouched text) — not repaired; written again above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.2.5, finite variation on a locally finite order, pseudometric values (the statement the changed record classifies) | interval with `m` points; `m = 0, 1, 2`; ℝ-valued `X_n = n` on `[0,2]` | variation = sum of `m−1` finite distances: `0`, `0`, `dist(x₀,x₁) < ∞`; for `X_n = n`: `1+1 = 2` | holds; `BoundedVariationOn.of_finite` at the pin requires `PseudoMetricSpace` | none |
| §4.2.5, counterexample sentence | two points `a, b` with `edist a b = ∞`, path alternating on ℕ, interval `[0,1] = {0,1}` | `eVariationOn.pair`: variation = `edist a b = ∞`; bounded variation needs `≠ ∞`: fails | counterexample true; the pseudo-emetric claim of the base text is false | none |
| Fingerprint record against the two texts | base: “every process has finite variation” (`E` pseudo-emetric, definition at line 3191); head: “with values in a pseudometric space” | base claim covers the `∞`-distance path (false there); head excludes it: the hypothesis changed | `strengthened` is the right kind for both units | none |

The rows for the untouched statements stand as in the previous review, of `84565d7`.

- Change read: 0 lines in the folder since `84565d7`; the only change is 4 lines of the pull request's own fingerprint record (two `kind` values, two notes). No file outside the folder and that record changes against `main`.
- Pinned declarations opened: `BoundedVariationOn` (line 66), `LocallyBoundedVariationOn` (line 71), `eVariationOn.pair` (line 441), `BoundedVariationOn.of_finite` (line 493) in `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`; `HasFiniteVariation` in `TauCetiRoadmap/GeneralTheoryOfProcesses/Suggested.lean` (pseudo-emetric binder, right continuity and locally bounded variation).
- Elaboration: `Suggested.lean` elaborates with exit code 0, 144 `sorry` warnings and no other message.
- Dependency check: `depcheck: 162 roadmaps, 1123 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Targeted build and supplier-gap check: no failure reported.
- Fingerprints: 2 transitions (§4.2, item 4.2.5), both recorded and read as strengthened on the merge with `main`; 0 editorial, 0 unclassified.
- Cross-roadmap citations: the needs line of §4.2 (lines 3401–3405) cites 14 sections of this roadmap, Mathlib and Tau Ceti declarations, and no other roadmap; no citation table is owed. Sources: 0 literature locators in the changed passage; the seeded sample does not fall in it.
- Record and text: 5 layers, 0 headings and 0 Lean declarations removed or added against the merge base; `core = true` present. The title and description match the head (restriction to pseudometric values, the alternating counterexample); no sentence is contradicted.
- Filed text: none found.

Overlap check: read SemimartingaleIntegration, StochasticCalculus, BanachValuedMartingales, OptimalStopping and StochasticDifferentialEquationsWithJumps; nothing shared. GeneralTheoryOfProcesses owns finite variation and the general process theory, which SemimartingaleIntegration and StochasticCalculus consume; the two other open pull requests that touch this folder merge cleanly with this one and drop no id.

Source independence: changed passages only; 2 passages compared with 1 pinned source (Mathlib's bounded-variation definitions and finite-set result), none shared. The changed passages hold 0 literature locators; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: from the README's motivation and references, Dellacherie–Meyer (1978, 1982), He–Wang–Yan (1992) and Métivier (1982) supply the general theory of processes used by SemimartingaleIntegration for stochastic integration and Itô's formula. The correction preserves its discrete-time applications with Banach and Hilbert values.

Scope: mainstream mathematics — Dellacherie–Meyer, Probabilities and Potential B (North-Holland, 1982), He–Wang–Yan (Science Press and CRC Press, 1992), Métivier (de Gruyter, 1982) and Beiglböck–Schachermayer–Veliyev (Stochastic Processes and their Applications 122, 2012) state the headline targets; venues verified on journal, publisher and library catalogue pages.

## Not verifiable

- The Tau Ceti pull request linked from the description was not opened; the statement it is cited for was checked against the pinned Mathlib instead, and the proposed theorem name is absent from the pinned Tau Ceti.
- The book locators of C01 were not re-certified; no changed statement depends on them.

Automatic checks set aside as false positives: “the sections built so far” in §1.7 describes the successive measurable sections of a mathematical construction, not the state of the work; the seven hits on choice in definition bodies select witnesses of stated existence results or of nonempty types, and no data is admitted.

## Source issues

- none

## For the human reviewers

- none
