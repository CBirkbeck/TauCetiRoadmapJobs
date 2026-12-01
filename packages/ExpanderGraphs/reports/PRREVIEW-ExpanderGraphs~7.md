# Review of ExpanderGraphs (pull request #3391 at 344f8b7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `673e3d9`, and of the pull request's title and description against this head. The change makes §7.1 name Mathlib's `PGL(2, ZMod q)` and `Matrix.SpecialLinearGroup.toPGL` for `PGL₂ q` and `pslInPGL q`, adds both to the *Needs:* line of 7.1, and turns the heading over the closing `#check` lines of `Suggested.lean` into a plain comment; all three are correct, the identifications holding by `rfl` at the Mathlib pin. No finding; one small correction (the description's E2 entries do not state the edit to §7.1) and two format notes, none blocking. For the human reviewers: the main source, DSV, could not be read, although the changed text adds no claim taken from it.

## C01 — The description's account of E2 leaves out the edit to §7.1 and describes §7.1 as it was before it

The E2 row of "Finding by finding" lists one edit to this folder, in "From Mathlib", and the E2 bullet of "Left for a human decision" says "§7.1 still introduces `PGL₂ q`". At this head §7.1 (README lines 518–520) reads "`PGL₂ q`, Mathlib's `PGL(2, ZMod q)`, the quotient of `GL₂(𝔽_q)` by its centre; `pslInPGL q`, the range of `Matrix.SpecialLinearGroup.toPGL`", and its *Needs:* line (line 541) names `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`. A reader of the description expects one changed bullet and finds three changed passages, and is told that a pointer is missing which is now there.

The E2 row would add: "§7.1 names Mathlib's `PGL(2, ZMod q)` and the range of `Matrix.SpecialLinearGroup.toPGL` for `PGL₂ q` and `pslInPGL q`, and its *Needs:* line gains `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`." The bullet under "Left for a human decision" would read: "`ExpanderGraphs/Suggested.lean` still declares `abbrev PGL₂` and `def pslInPGL`, definitionally Mathlib's; replacing their bodies by Mathlib's declarations is left open." The rest of the description that bears on this folder agrees with the head: 20 files, 94 insertions, 69 deletions; 18 READMEs; two `Suggested.lean` files, of which this folder's changes one comment line; no target added, removed or restated.

## N01 — The notation `PGL(n, R)` is scoped

Mathlib declares it with `scoped[MatrixGroups]` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`, lines 45 and 48), and §7.1 now uses it as well as the supplier bullet (README lines 519 and 834); the bullet would say "with the notation `PGL(n, R)` of `open scoped MatrixGroups`".

## N02 — The closing `#check` list does not pin the two declarations the change cites

The comment over the list now says it pins the library declarations that the statements and the README rely on; `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`, which the *Needs:* line of 7.1 now names, would join it (both elaborate under `#check` at the pin).

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `673e3d9`) had no finding (no R01); its small corrections and format note are accounted for below.
- C01 (previous) — repaired: "`PGL₂ q`, Mathlib's `PGL(2, ZMod q)`, the quotient of `GL₂(𝔽_q)` by its centre; `pslInPGL q`, the range of `Matrix.SpecialLinearGroup.toPGL`"; both names are on the *Needs:* line of 7.1. The repair left the description behind: C01 above.
- C02 (previous) — not repaired: deferred (D01)
- C03 (previous) — repaired: the description says "(20 files, 94 insertions, 69 deletions)", which is the pull request's size at this head.
- N01 (previous) — not repaired: "`Matrix.ProjGenLinGroup`, with the notation `PGL(n, R)`, the quotient of `GL n R` by its centre"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.1: `PGL₂ q` is Mathlib's `PGL(2, ZMod q)` | probe copy of the `abbrev` against `Matrix.ProjGenLinGroup (Fin 2) (ZMod q)`, every `q : ℕ` | type equality closes by `rfl`; Mathlib body is `GL n R ⧸ Subgroup.center (GL n R)` (Projective.lean line 41) | holds, also at `q = 0` (`ZMod 0 = ℤ`) |
| §7.1: `pslInPGL q` is the range of `Matrix.SpecialLinearGroup.toPGL` | probe copy of the `def` against `toPGL.range` | closes by `rfl`; `toPGL := mk.comp toGL` (line 100), `mk := QuotientGroup.mk'` of the centre (line 55) | holds |
| Orders of the two groups | `q = 2, 3, 11` | `q = 2`: `|GL₂| = |SL₂| = 6`, index 1; `q = 3`: `48/2 = 24` and `24/2 = 12`, index 2; `q = 11`: `13200/10 = 1320` and `1320/2 = 660` | agrees with the Checks of 7.1 and 7.2 (660, 1320) |
| 7.1 Check: `lpsGroup 5 11` is `PSL₂(𝔽₁₁)` | squares modulo 11 | `4² = 16 ≡ 5`, so 5 is a square; image order 660 | agrees |
| *Needs:* line of 7.1 | `#check` of the five names at the pin | `Quaternion.normSq`, `Matrix.GeneralLinearGroup.mkOfDetNeZero` (needs `Field K`), `Matrix.ProjGenLinGroup`, `Matrix.SpecialLinearGroup.toPGL` (needs `CommRing R` only), `SimpleGraph.mulCayley` all elaborate | every name exists |
| `Suggested.lean` line 630, comment over the `#check` lines | elaboration of the file | `/-! … -/` without a `##` heading; 26 warnings, each `declaration uses sorry`, 0 errors | no statement changed |

The rows for the untouched statements stand as in the previous review, of `673e3d9`.

- Record: against the merge base `e4921d5` the folder changes by 15 lines (9 insertions, 6 deletions); 0 headings and 0 Lean declarations removed, added or restated; the nine layers keep ids and titles. Outside this folder the pull request changes only its 17 other roadmap folders.
- Library declarations opened at the Mathlib pin: Projective.lean lines 41 (`ProjGenLinGroup`), 45 and 48 (scoped notation), 55 (`mk`), 100 (`SpecialLinearGroup.toPGL`).
- Source locators checked against the text: 0. The changed passages add no locator; the DSV locators beside them in §7.1 are unchanged and DSV could not be read.
- Cross-roadmap citations: the changed text makes none. The two names reported as found nowhere, `IsCovering.adjMatrix_mulVec_comp` and `IsCovering.exists_card_fiber_eq`, are this roadmap's own declarations in `Suggested.lean`.
- Automatic checks: every check passed at this head. Elaboration with `lake env lean` of `TauCetiRoadmap/ExpanderGraphs/Suggested.lean`: 26 `sorry` warnings, no error; the probe with the two `rfl` identities elaborates without error.
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`.
- Pull request text: title and description read against the head; sizes recomputed (20 files, 94 insertions, 69 deletions; 18 READMEs, 2 `Suggested.lean`); one omission, C01.

Overlap check: read ExpanderWalksAndCodes, ExpanderConstructions, ExpanderCodes, QuasirandomGraphs, PaleyGraphsAndCharacterSums (open) and RamanujanGraphs, SpectralGraphBounds, GraphSymmetryAndCayleyGraphs (main), as in the previous review, for `PGL₂` and the objects of 7.1; nothing shared: `PGL₂` belongs to Mathlib (`Matrix.ProjGenLinGroup`), which the change now cites in the layer itself.

Source independence: changed passages only; 2 passages compared with 1 source (the docstrings of Mathlib's Projective.lean), sharing only the phrase "quotient of … by its centre", which the mathematics forces; largest share DSV, 21 of 39 bracketed locators; contents not compared (DSV not readable; no layer added, removed or reordered).

Research link: Layer 7 states the expansion of the Lubotzky–Phillips–Sarnak graphs as in Davidoff–Sarnak–Valette 2003, Ch. 4; Layer 8 the Margulis graphs and property (T) (Lubotzky 1994); the README's summary places Layers 4–6 as inputs to Friedman's theorem. The line rests on the README's summary and references.

## Not verifiable

- DSV (Davidoff–Sarnak–Valette, Cambridge University Press, 2003), cited in §7.1 beside the changed sentence and in the sampled 7.2 and 7.3: no legal copy is available to this review (the previous review reached only the publisher's landing page), so its locators were not checked.
- The other targets of the seeded sample (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 4.2, 4.3, 5.1, 8.1, 8.3, 9.1) lie in text the change neither alters nor affects; their locators were not checked in this re-review.

## Source issues

- none

## For the human reviewers

- Not tested: DSV, the source of 21 of the README's 39 bracketed locators, has no legal copy available to this review; only the changed passages, which add no claim from it, were compared for wording, and the arrangement was not compared with DSV.
