# Review of ExpanderGraphs (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `344f8b7` (0 lines), so this round reads the pull request's title and description against this head. What they say of this folder is now right: the E2 row states the edit to §7.1 and its *Needs:* line, the sizes (21 files, 18 READMEs, three `Suggested.lean` files) are those of the head, and no other open pull request changes this folder any more, which settles the deferred point on the merge-order block. No finding and no small correction; two format notes carried over, neither blocking. For the human reviewers: the main source, DSV, could not be read.

## N01 — The notation `PGL(n, R)` is scoped

Mathlib declares it with `scoped[MatrixGroups]` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`), and §7.1 and the "From Mathlib" bullet both use it (README lines 519 and 834); the bullet would say "with the notation `PGL(n, R)` of `open scoped MatrixGroups`".

## N02 — The closing `#check` list does not pin the two declarations §7.1 cites

The comment over the list (`Suggested.lean` line 630) says it pins the library declarations that the statements and the README rely on; `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`, both on the *Needs:* line of 7.1, would join it (both elaborate under `#check` at the pin).

## Deferred findings

- D01 — resolved: no other open pull request changes `ExpanderGraphs` now, and the merge-order block lists no shared-folder line for it; nothing is left to order.

## Previous findings

- The previous report (of `344f8b7`) had no finding (no R01); its small correction and format notes are accounted for below.
- C01 (previous) — repaired: the E2 row now ends "§7.1 names Mathlib's `PGL(2, ZMod q)` and the range of `Matrix.SpecialLinearGroup.toPGL` … and its *Needs:* line gains `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`"; the E2 bullet reads as proposed.
- N01 (previous) — not repaired: "`Matrix.ProjGenLinGroup`, with the notation `PGL(n, R)`, the quotient of `GL n R` by its centre"; written again as N01.
- N02 (previous) — not repaired: the `#check` list (lines 632–660) has neither `Matrix.ProjGenLinGroup` nor `Matrix.SpecialLinearGroup.toPGL`; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §7.1 (cited by the description's E2 row): `PGL₂ q` is Mathlib's `PGL(2, ZMod q)` | probe: `GL (Fin 2) (ZMod q) ⧸ center = PGL(2, ZMod q)` for every `q : ℕ` | closes by `rfl`; Mathlib body `GL n R ⧸ Subgroup.center (GL n R)` (Projective.lean line 41) | holds, also at `q = 0` |
| §7.1: `pslInPGL q` is the range of `Matrix.SpecialLinearGroup.toPGL` | probe: `((QuotientGroup.mk' _).comp toGL).range = toPGL.range` | closes by `rfl`; `toPGL := mk.comp toGL` (line 100) | holds |
| Description, E2 bullet: "definitionally Mathlib's" | the two `rfl` probes above; `#check` of both Mathlib names | both elaborate; `toPGL` needs `CommRing R` only | true at pin `1b1ccf4` |
| Description: sizes of the change | `git diff --stat` base…head | 21 files, 139 insertions, 153 deletions; 18 READMEs, 3 `Suggested.lean`; this folder 9 insertions, 6 deletions, one comment line of `Suggested.lean` | agrees with "18 roadmap READMEs", "three `Suggested.lean` files", "(21 files)" |
| Orders behind the 7.1 Check | `q = 2` | `Nat.card (GL (Fin 2) (ZMod 2)) = 6` by `decide` | agrees with index 1 at `q = 2` |

The rows for the untouched statements stand as in the previous review, of `344f8b7`.

- Record: against the merge base `e4921d5` the folder changes by 15 lines (9 insertions, 6 deletions); 0 headings and 0 Lean declarations removed, added or restated; the nine layers keep ids and titles. Outside this folder the pull request changes only its 17 other roadmap folders.
- Library declarations opened at the Mathlib pin `1b1ccf4`: Projective.lean lines 41 (`ProjGenLinGroup`), 46 and 49 (scoped notation), 100 (`SpecialLinearGroup.toPGL`).
- Source locators checked against the text: 0 (no passage changed; the seeded sample lies wholly in unchanged text).
- Cross-roadmap citations: none changed. The two names reported as found nowhere, `IsCovering.adjMatrix_mulVec_comp` and `IsCovering.exists_card_fiber_eq`, are this roadmap's own declarations in `Suggested.lean`.
- Automatic checks: every check passed at this head. Elaboration with `lake env lean` of `TauCetiRoadmap/ExpanderGraphs/Suggested.lean`: 26 `declaration uses sorry` warnings, no error; the probe elaborates without error.
- Dependency check output: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`.
- Pull request text: title and full description read against the head; every sentence about this folder (opening paragraph, the `Suggested.lean` paragraph, the E2 row, the E2 bullet, the Mathlib line of "What was verified") agrees with it; the merge-order block has no line for this folder and no other open pull request changes it.

Overlap check: read ExpanderWalksAndCodes, ExpanderCodes, QuasirandomGraphs (open) and RamanujanGraphs, SpectralGraphBounds, GraphSymmetryAndCayleyGraphs (main), as in the previous review; nothing shared: the folder is unchanged, and `PGL₂` belongs to Mathlib (`Matrix.ProjGenLinGroup`), cited in §7.1.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share DSV, 21 of 39 bracketed locators; contents not compared (DSV not readable; no layer added, removed or reordered).

Research link: Layer 7 states the expansion of the Lubotzky–Phillips–Sarnak graphs as in Davidoff–Sarnak–Valette 2003, Ch. 4; Layer 8 the Margulis graphs and property (T) (Lubotzky 1994); the README's summary places Layers 4–6 as inputs to Friedman's theorem. The line rests on the README's summary and references.

## Not verifiable

- DSV (Davidoff–Sarnak–Valette, Cambridge University Press, 2003), cited in the sampled 7.1, 7.2 and 7.3: no legal copy is available to this review, so its locators were not checked.
- The targets of the seeded sample (1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 4.2, 4.3, 5.1, 6.1, 6.3, 7.1, 7.2, 7.3, 8.1) lie in text unchanged since the previous review; their locators were not checked again in this re-review.

## Source issues

- none

## For the human reviewers

- Not tested: DSV, the source of 21 of the README's 39 bracketed locators, has no legal copy available to this review; neither the wording nor the arrangement was compared with it.
