# Review of GlNLinkHomologyFunctoriality (pull request #3771 at f08d9bc)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 2 lines changed since `2d80dcc` finds the edit correct. The only change in the folder is one import of `Suggested.lean`, which now names the module `TauCeti.KnotTheory.Cobordism.Basic` where the pinned Tau Ceti keeps the knot cobordisms and the cobordism distance after the pin bump; the file elaborates at the new pins with the same four declarations and the same statements. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- none: the previous report, of `2d80dcc`, had no finding (R), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (README / Lean / library at the pin) | Result | Change |
| --- | --- | --- | --- | --- |
| `IsSliceTorusBound.abs_sub_le` (§9.3), which uses `TauCeti.cobordismDistance` from the re-pointed import | `K₀ = K₁`; `K₁` the reverse of `K₀`; unknot and `T(2,3)`; distance `⊤` | Library: infimum in `ℕ∞` of genera of knot cobordisms, images only. Equal or reversed: distance `0`, so `ν(K^r) = ν(K)`. Unknot, `T(2,3)`: `|0 − 2| ≤ 2g` forces `g ≥ 1`. `⊤ ≤ g` never holds: no constraint | holds; definition unchanged in meaning at the new pin | none |
| `sliceGenus_torusKnot_of_isSliceTorusBound` (§9.3) at the new pins | `(p,q)` = `(2,3)`, `(2,5)`, `(3,4)`; `(2,2)` | `((p−1)(q−1)/2).toNat` = `1`, `2`, `3`; `(p−1)(q−1)` is even for coprime `p, q`, so the integer division is exact; `(2,2)` excluded by `IsCoprime` | holds; elaborated type as before | none |

The rows for untouched statements stand as in the previous review, of `2d80dcc`.

- Source locators checked against the text: none; the diff changes no prose and no statement, and the seeded sample does not fall in the changed line.
- Library declarations opened at the new pin: `TauCeti.cobordismDistance` (`TauCeti/KnotTheory/Cobordism/Basic.lean`), `TauCeti.sliceGenus` (`TauCeti/KnotTheory/Slice/Genus.lean`), `TauCeti.torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`), `TauCeti.unknot` (`TauCeti/KnotTheory/SmoothCircle.lean`), `TauCeti.Diffeotopy` and `TauCeti.Diffeotopy.final` (`TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean`): all present with the shapes the statements use.
- Duplication at the new pin: the library's Milnor conjecture for grid knots (`TauCeti/KnotTheory/Grid/TorusLink/Milnor.lean`) is about the unknotting number of grid links and claims no identification with smooth knots; it is not the slice-genus statement of §9.3. No library statement matches `exists_diffeotopy_final_eq`.
- Cross-roadmap citations: the README is unchanged; none is unresolved on main or at the open heads. EquivariantGlNLinkHomology and KnottedSurfaceMovies are still open new roadmaps, as the description says.
- Dependency check on this head: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. The pull request changes nothing outside the folder against its merge base (the other files in the change since `2d80dcc` come from merging main).
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. The elaborated types of the four declarations are as in the previous review; no binder lost.
- The pull request's title and description agree with this head: the change adds no supplier, removes no section and touches no declaration, and the description does not name the import. The README names the library declarations without their modules, so the module move makes no sentence of it wrong.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main); the change moves no ownership, and the owners stand as in the previous review. Nothing has two owners.

Source independence: changed passages only; the diff changes one import line and no prose, so 0 passages compared; largest share etw, about 69 of about 124 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- The sign with which the comparison isomorphisms of EquivariantGlNLinkHomology §3.3 fail to commute with renumbering (untouched text, carried from the previous reviews): recomputed from the Koszul rule under the reading that they are shift isomorphisms taken in the crossing order.

## Source issues

- **Error** in etw at Definition 3.3, display (3-2), printed page 19: the source says the term `k` of the positive crossing complex carries the quantum shift `q^(k−x)`, `x = b(N−b)`; it should be `q^(k+x)`, the sign for which a positive `1`-labelled curl has no shift under Definition 2.13; affects a stated result.

## For the human reviewers

- none
