# Review of ExpanderGraphs (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change removes the supplier-contract sentence "Mathlib has no `PGL₂` of a field", which was false at the Mathlib pin. In its place is a bullet citing `Matrix.ProjGenLinGroup` and `Matrix.SpecialLinearGroup.toPGL`, and that bullet is correct: `PGL₂ q` and `pslInPGL q` agree with Mathlib's objects by `rfl`. Besides the bullet, the review checked §7.1–7.3, which use these objects, the layer record, the dependency direction and the build. Accepted, with two small corrections and one format note, none blocking: §7.1 still presents the two objects as its own definitions, and no order is stated against the other open pull request that rewrites this folder. The previous review's one finding (a second copy) was about that other pull request's text and does not arise here. One point is left for the human reviewers: the main source, DSV, could not be read, although the changed text cites none of it.

## C01 — §7.1 still lists `PGL₂ q` and `pslInPGL q` as this roadmap's own definitions, though the new bullet says they are Mathlib's

A reader of §7.1 (README lines 518–519) finds `PGL₂ q`, "the quotient of `GL₂(𝔽_q)` by its centre", and `pslInPGL q` among the definitions this roadmap makes. Its *Needs:* line (539–540) does not name the Mathlib group. So an implementer who starts from the layer is not sent to `PGL(2, ZMod q)`, and `Suggested.lean` (lines 493–501) keeps its own `abbrev PGL₂` and `def pslInPGL`. The sentence the change removed was the reason for defining them locally.

At the pin, `Matrix.ProjGenLinGroup n R` is `GL n R ⧸ Subgroup.center (GL n R)` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`, line 41), and `Matrix.SpecialLinearGroup.toPGL` is `mk.comp toGL` (line 100). A test file with copies of the two definitions elaborates `PGL₂ q = PGL(2, ZMod q)`, the equality of the two `Group` instances, and `pslInPGL q = Matrix.SpecialLinearGroup.toPGL.range`, all by `rfl`.

The smallest repair touches only the README and needs no build. §7.1 would read "`PGL₂ q`, Mathlib's `PGL(2, ZMod q)`; `pslInPGL q`, the range of `Matrix.SpecialLinearGroup.toPGL`", and the two names would join its *Needs:* line. When `Suggested.lean` is next revised, `abbrev PGL₂ (q : ℕ) := PGL(2, ZMod q)` and `pslInPGL q := Matrix.SpecialLinearGroup.toPGL.range` are definitionally the present ones, so no statement changes. The two names could then join the `#check` pins at the end of the file.

## C02 — Another open pull request rewrites this folder and conflicts with this one, and no merge order between them is stated

#3311 replaces `TauCetiRoadmap/ExpanderGraphs/README.md` and `Suggested.lean` with a different text. At its head `a3c83ad` that text has three layers on multidigraphs, vertex expansion and random regular graphs. The two heads conflict in both files. The merge-order paragraph of this description lists #3311 under "Also changed by" and says that no order is fixed against it.

The order is in effect forced. This pull request's change to the folder is the five-line bullet, and it merges cleanly, because `main` has not touched the folder since `e4921d5`. The other text has to become a revision of `main`'s README before it can merge at all. One sentence in the description would say so: this pull request merges first, and #3311 is rebased onto `main` afterwards and keeps the new bullet under "From Mathlib".

## N01 — The notation `PGL(n, R)` is scoped, so the bullet would say that it needs `open scoped MatrixGroups`

Mathlib declares it with `scoped[MatrixGroups]` (Projective.lean, lines 46 and 49). `Suggested.lean` does not open that scope, so `PGL(2, ZMod q)` would not parse there as written.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Removed: "Mathlib has no `PGL₂` of a field" | Mathlib `1b1ccf4`, the same pin at the merge base and the head | `Matrix.ProjGenLinGroup n R` is defined for every commutative ring (Projective.lean line 41) | false at the pin; removing it is right |
| `Matrix.ProjGenLinGroup` is `GL n R` modulo its centre | `n = Fin 0`; `n = Fin 2` over `𝔽₅` | `Fin 0`: trivial group, trivial quotient; `𝔽₅`: `|GL₂| = 480`, centre of order 4, quotient of order `120 = 5·24` | holds |
| `PGL₂ q` is `PGL(2, ZMod q)` | every `q : ℕ`, including `q = 0` (`ZMod 0 = ℤ`) | type equality and equality of the `Group` instances both close by `rfl`; no primality used | holds |
| `pslInPGL q` is the range of `SpecialLinearGroup.toPGL` | `rfl`; brute force at `q = 2, 3, 5, 7` | range orders 6, 12, 60, 168 inside PGL₂ of orders 6, 24, 120, 336; in all four, the range is the set of classes with square determinant | holds; at `q = 2` the index is 1, not 2 |
| §7.1 `lpsGroup`: `PSL₂` when `p` is a square mod `q` | `(p, q) = (5, 11)`, `(5, 13)` | `4² ≡ 5` mod 11, order `660 = 11·120/2`; squares mod 13 are `1, 3, 4, 9, 10, 12`, so PGL₂, order `2184 = 13·168` | agrees with the Checks of 7.1 and 7.2 |
| 7.2 `lpsGraph_spec`, group orders | `q = 2, 5, 7` | `q(q²−1)/2` = 3, 60, 168 and `q(q²−1)` = 6, 120, 336, against brute force; at `q = 2` the image has order 6, not 3 | holds under `q ≠ 2`, which the statement assumes |
| 7.3 `lpsGraph_connected_and_spectral_bound`, the bound | `p = 5`, `ε = 0.01` and `ε = 1/6` | `5^{0.8433} + 5^{0.1567} = 5.172 < 6`; at `ε = 1/6`: `5 + 1 = 6 = p + 1` | holds; `ε < 1/6` is needed, as stated |
| `pslInPGL` without a `[Fact q.Prime]` binder | its elaborated type `(q : ℕ) → Subgroup (PGL₂ q)` | the range of Mathlib's `toPGL` needs no primality and is meaningful for every `q` | the dropped binder is harmless |

- Record: the README at `e4921d5` and at the head have the same nine layers, ids and titles; 0 headings removed or added; 0 Lean declarations changed. The diff touches only "From Mathlib". Outside this folder, the pull request changes only the 17 roadmap folders that are its own.
- Library declarations opened at Mathlib `1b1ccf4`: Projective.lean lines 41, 46, 49, 55, 100, 102. The other names on the changed line: `GeneralLinearGroup/Defs.lean` 148 (`mkOfDetNeZero`), `NumberTheory/SumFourSquares.lean` 202, `Algebra/Quaternion.lean` 1008 (`normSq`). A probe file elaborated the `rfl` identities above.
- Source locators checked against the text: 0. The changed passage cites no source, and §7.1–7.3 cite DSV, which could not be read.
- Cross-roadmap citations: the changed text cites none. Two backticked names reported as found nowhere, `IsCovering.adjMatrix_mulVec_comp` and `IsCovering.exists_card_fiber_eq` (README 397, 402), are declared in `Suggested.lean` at lines 395 and 410.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExpanderGraphs/Suggested.lean` gives 26 warnings, all `declaration uses sorry`, and no errors.
- Dependency check output: `depcheck: 41 roadmaps, 334 edges, 0 problem(s)`.
- Previous review: its R01 (a second copy of the roadmap on `main`) concerned the text of #3311 at `a3c83ad`. This head is `main`'s text with the bullet changed, so the finding does not arise.

Overlap check: read ExpanderWalksAndCodes, ExpanderConstructions, ExpanderCodes, QuasirandomGraphs and PaleyGraphsAndCharacterSums (open), and RamanujanGraphs, SpectralGraphBounds and GraphSymmetryAndCayleyGraphs (main), for `PGL₂`, the Lubotzky–Phillips–Sarnak graphs and the objects of 7.1. Nothing is shared. RamanujanGraphs and ExpanderConstructions exclude the LPS graphs, and `PGL₂` belongs to Mathlib (`Matrix.ProjGenLinGroup`).

Source independence: changed passages only. 1 passage was compared with 1 source, the module docstring of Mathlib's Projective.lean; they share only the defining phrase "quotient of `GL n R` by its centre", which the mathematics forces. The largest share is DSV, 22 of 43 citations; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 3 and 7 give the expansion of Ramanujan families (Marcus–Spielman–Srivastava) and of the Lubotzky–Phillips–Sarnak graphs (DSV, Ch. 4). Layers 4–6 are the inputs the README names for Friedman's theorem (Friedman 2008; Bordenave 2020), and Layer 9 follows Füredi–Komlós 1981 and Vu 2007. This line rests on the README's summary and references.

## Not verifiable

- DSV (Davidoff–Sarnak–Valette, Cambridge University Press, 2003), cited in §7.1–7.3: the sources service found only the publisher's landing page and no open copy, so its locators in §7.1 and in the sampled 7.2 and 7.3 were not checked.
- The other targets of the seeded sample (1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2, 5.1, 5.2, 6.2, 8.2, 9.1) lie in text this change neither alters nor affects; their locators were not checked again.

Automatic checks set aside as false positives: the flag on the section comment "Library declarations consumed" in `Suggested.lean` (line 630) for having no declaration under it. It heads the block of `#check` lines that pin library declarations, a use the rules for that file allow.

## Source issues

- none

## For the human reviewers

- Not tested: DSV, the source of 22 of the README's 43 citations, has no legal copy available to this review. Only the changed bullet, which cites no source, was compared for wording, so neither wording nor arrangement was checked against DSV this round.
