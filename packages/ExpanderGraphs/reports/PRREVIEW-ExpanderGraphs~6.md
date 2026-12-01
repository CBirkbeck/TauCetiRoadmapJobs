# Review of ExpanderGraphs (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change replaces the supplier-contract sentence "Mathlib has no `PGL₂` of a field", false at the Mathlib pin, by a bullet citing `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`; the bullet is correct, since `PGL₂ q` and `pslInPGL q` are Mathlib's objects by `rfl`. The bullet, §7.1–7.3 which use these objects, the layer record, the dependency direction, the build and the pull request's text were checked. Accepted, with three small corrections and one format note, none blocking: §7.1 does not yet point to the Mathlib group, no order is stated against the other open pull request that rewrites this folder, and the description's line count is that of an earlier head. The folder is unchanged since the previous review, which had no finding. For the human reviewers: the main source, DSV, could not be read, although the changed text cites none of it.

## C01 — §7.1 still introduces `PGL₂ q` and `pslInPGL q` without naming the Mathlib objects that the new bullet says they are

A reader who starts from the layer (README lines 518–519: "`PGL₂ q`, the quotient of `GL₂(𝔽_q)` by its centre; `pslInPGL q`") is not sent to `PGL(2, ZMod q)`: the *Needs:* line of 7.1 (lines 539–540) names `Quaternion.normSq`, `Matrix.GeneralLinearGroup.mkOfDetNeZero` and `SimpleGraph.mulCayley` only, and `Suggested.lean` (lines 493–501) keeps its own `abbrev PGL₂` and `def pslInPGL`. The description says so itself and leaves it to a human decision; it is recorded here so that it is not lost.

At the pin, `Matrix.ProjGenLinGroup n R` is `GL n R ⧸ Subgroup.center (GL n R)` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`, line 41) and `Matrix.SpecialLinearGroup.toPGL` is `mk.comp toGL` (line 100). A test file with copies of the two definitions elaborates `PGL₂ q = PGL(2, ZMod q)`, the equality of the two `Group` instances and `pslInPGL q = Matrix.SpecialLinearGroup.toPGL.range`, each by `rfl`.

The smallest repair is in the README alone: §7.1 would read "`PGL₂ q`, Mathlib's `PGL(2, ZMod q)`; `pslInPGL q`, the range of `Matrix.SpecialLinearGroup.toPGL`", and the two names would join its *Needs:* line. When `Suggested.lean` is next revised, `abbrev PGL₂ (q : ℕ) := PGL(2, ZMod q)` and `pslInPGL q := Matrix.SpecialLinearGroup.toPGL.range` are definitionally the present ones, so no statement changes.

## C02 — Another open pull request rewrites this folder and conflicts with this one, and no order between them is stated

#3311 replaces `TauCetiRoadmap/ExpanderGraphs/README.md` and `Suggested.lean` by a different text (at its head: three layers, on finite multidigraphs, expansion theory and random regular graphs), and the two heads conflict in both files. The merge-order paragraph of this description lists it under "Also changed by" and fixes no order.

The order is in effect forced: this pull request changes one bullet of `main`'s text and merges cleanly, while the other text must first become a revision of `main`'s README. One sentence would say it: this pull request merges first; #3311 is rebased onto `main` afterwards and keeps the new bullet under "From Mathlib".

## C03 — The description's diff size is that of an earlier head

The description says "a human should read the diff (61 insertions, 38 deletions)"; at this head the pull request is 64 insertions and 40 deletions in 18 files. The share of this folder (4 insertions, 2 deletions) is as described. The sentence would read "(64 insertions, 40 deletions)".

## N01 — The notation `PGL(n, R)` is scoped

Mathlib declares it with `scoped[MatrixGroups]` (Projective.lean, lines 46 and 49), and `Suggested.lean` does not open that scope; the bullet would say "with the notation `PGL(n, R)` of `open scoped MatrixGroups`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Removed: "Mathlib has no `PGL₂` of a field" | Mathlib at the pin `1b1ccf4` | `Matrix.ProjGenLinGroup n R` defined for every commutative ring `R` (Projective.lean line 41) | false at the pin; removal is right |
| `Matrix.ProjGenLinGroup` is `GL n R` modulo its centre | `n = Fin 0`; `Fin 2` over `𝔽_q`, `q = 2, 3, 5, 7, 11` by brute force | `Fin 0`: trivial group; `|GL₂| = 6, 48, 480, 2016, 13200`, quotient orders `6, 24, 120, 336, 1320 = q(q²−1)` | holds |
| `PGL₂ q` is `PGL(2, ZMod q)` | every `q : ℕ`, including `q = 0` (`ZMod 0 = ℤ`) | type equality and equality of `Group` instances both close by `rfl`; no primality used | holds |
| `pslInPGL q` is the range of `SpecialLinearGroup.toPGL` | `rfl`; brute force `q = 2, 3, 5, 7, 11` | range orders `6, 12, 60, 168, 660` in groups of orders `6, 24, 120, 336, 1320` | holds; index 1 at `q = 2`, index 2 for odd `q` |
| 7.1 Check: `lpsGroup 5 11` is `PSL₂(𝔽₁₁)` of order 660 | squares mod 11 and mod 13 | `4² = 16 ≡ 5` mod 11; image order 660; squares mod 13: `1, 3, 4, 9, 10, 12`, so 5 is a non-square | agrees |
| 7.2 `lpsGraph_spec`, group orders | `q = 5, 7, 11, 13` | `q(q²−1)/2 = 60, 168, 660, 1092`; `q(q²−1) = 120, 336, 1320, 2184 = 13·168`; README Checks give 120, 336, 1320, 2184, 660 | agrees; at `q = 2` the image has order 6, not 3, and `q` is assumed odd |
| 7.3 spectral bound below the degree | `p = 5`, `ε = 0.01`; `ε = 1/6`; `p = 7`, `ε = 0.01` | `5.1724 < 6`; `5 + 1 = 6 = p + 1`; `6.517 < 8` | holds; `ε < 1/6` is needed, as the Check says |
| `pslInPGL` elaborated without `[Fact q.Prime]` | type `(q : ℕ) → Subgroup (PGL₂ q)` | Mathlib's `toPGL` needs only `CommRing`; meaningful for every `q` | the dropped binder is harmless |

- Record: the README at `e4921d5` and at the head have the same nine layers, ids and titles; 0 headings and 0 Lean declarations changed; the diff touches only "From Mathlib". Outside this folder the pull request changes only the READMEs of its 17 other roadmap folders.
- Library declarations opened at the Mathlib pin: Projective.lean lines 41 (`ProjGenLinGroup`), 46 and 49 (notation), 55 (`mk`), 100 (`SpecialLinearGroup.toPGL`); `#check` of both names elaborates.
- Source locators checked against the text: 0. The changed passage cites no source; §7.1–7.3 cite DSV, which could not be read.
- Cross-roadmap citations: the changed text makes none. The two backticked names reported as found nowhere, `IsCovering.adjMatrix_mulVec_comp` and `IsCovering.exists_card_fiber_eq`, are declared in `Suggested.lean` (lines 395 and 410).
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExpanderGraphs/Suggested.lean`: 26 warnings, all `declaration uses sorry`, no error. The probe file with the three `rfl` identities elaborates without error.
- Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`.
- Previous review (at `7e07ecc`): no finding. The folder is unchanged since that head, so its two small corrections and its format note stand and are C01, C02 and N01 above.

Overlap check: read ExpanderWalksAndCodes, ExpanderConstructions, ExpanderCodes, QuasirandomGraphs, PaleyGraphsAndCharacterSums (open) and RamanujanGraphs, SpectralGraphBounds, GraphSymmetryAndCayleyGraphs (main) for `PGL₂`, the Lubotzky–Phillips–Sarnak graphs and the objects of 7.1; nothing shared. RamanujanGraphs says it contains no explicit construction, none of the others names these objects, and `PGL₂` belongs to Mathlib (`Matrix.ProjGenLinGroup`).

Source independence: changed passages only; 1 passage compared with 1 source (the docstring of Mathlib's Projective.lean), sharing only the defining phrase "quotient of `GL n R` by its centre", which the mathematics forces; largest share DSV, 21 of 39 bracketed locators; contents not compared (DSV not readable; no layer added, removed or reordered).

Research link: Layer 7 states the expansion of the Lubotzky–Phillips–Sarnak graphs as in Davidoff–Sarnak–Valette 2003, Ch. 4; Layer 8 the Margulis graphs and property (T) (Lubotzky 1994); the README's summary places Layers 4–6 as inputs to Friedman's theorem. The line rests on the README's summary and references.

## Not verifiable

- DSV (Davidoff–Sarnak–Valette, Cambridge University Press, 2003), cited in §7.1 and in the sampled 7.2 and 7.3: the sources service reached only the publisher's landing page (arXiv search answered HTTP 429; no open copy), so these locators were not checked.
- The other targets of the seeded sample (2.2, 2.3, 4.1, 4.2, 4.3, 5.2, 6.1, 6.2, 6.3, 8.1, 8.2, 8.3, 9.1) lie in text the change neither alters nor affects; their locators were not checked in this review.

Automatic checks set aside as false positives: the flag on the section comment "Library declarations consumed" in `Suggested.lean` (line 630) for having no declaration under it; it heads the `#check` lines that pin library declarations, a use the rules for that file allow.

## Source issues

- none

## For the human reviewers

- Not tested: DSV, the source of 21 of the README's 39 bracketed locators, has no legal copy available to this review; only the changed bullet, which cites no source, was compared for wording, and the arrangement was not compared with DSV.
