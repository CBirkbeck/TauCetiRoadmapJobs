# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at f4346a3)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 0 changed lines since `f4346a3`: the folder is unchanged and no finding remains, and this round read the pull request's title and description against the head. The previous small correction (a stale "current head" sentence) is repaired, and the supplier list, the follow-up paragraph and the stated hash of `Suggested.lean` agree with the head. There is one small correction, about a sentence of the description on which files the pull request changes, and no format note; one point is left for the human reviewers.

## C01 — The description says the change is to two files, and does not say that the pull request adds the roadmap

The fourth paragraph of the description reads "This revision changes only README.md and Suggested.lean in `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/`". Against the base the pull request adds the whole folder, three files and 329 lines: `README.md` (313), `Suggested.lean` (15) and `metadata.toml` (1, `topic = "math.QA"`); the roadmap is not on main. A reader of that sentence takes the pull request for a revision of an existing roadmap and misses the third file. A sentence that would be right: "This pull request adds the new roadmap folder `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/` (README.md, Suggested.lean, metadata.toml) and changes nothing outside it."

## Previous findings

- C01 — repaired: the description now reads "historical head `d9ef8771…` [CI] passed", and its last paragraphs give `f4346a3` as the current head; the two no longer disagree.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `FPdim(C^G) = |G| FPdim(C)` (description: "equivariantization") | `C = Vec`, trivial action, `G = ℤ/2`; `G = 1` | `Vec^G = Rep(ℤ/2)`: 1 + 1 = 2 = 2·1; `G = 1`: `C^G = C`, 1·FPdim(C) | holds | none |
| Worked example, translation (description: "translation … examples") | `r_g(f)(x) = f(xg)` on `Fun(G,k)`, `G` non-abelian | `(r_g r_h f)(x) = (r_h f)(xg) = f(xgh) = (r_{gh} f)(x)`; with `f(gx)` instead one gets `r_{hg}` | as stated; the example separates the two | none |
| Conventions, central-structure orientation (description: "central-structure orientation examples") | `HalfBraiding` at the pin | field `β : ∀ U, X ⊗ U ≅ U ⊗ X`; for `X = A`: `A ⊗ U ≅ U ⊗ A`, so `(β X).inv : X ⊗ A → A ⊗ X`, the README's `γ_X` | consistent | none |
| Worked example: de-equivariantizing `Rep(G)` gives `Vec` | `A = Fun(G,k)`, FP dimensions | `FPdim(Rep(G)_G) = |G| / FPdim(A) = |G|/|G| = 1`; `G = 1`: `Vec` | holds | none |
| 0.2 equivariant module functors (description: "0.2 explicitly constructs … structures and composition") | text of 0.2 beside the contract from FiniteTensorAndExactModuleCategories | 0.2: "Supply their transformations, composition and identity"; contract: "Equivariant module functors are owned here" | description agrees with the head | none |

The rows for untouched statements stand as in the previous review, of `f4346a3`.

- Source locators checked against the text: none added or changed (no change in the folder); the seeded sample falls in no changed passage, and its locators stand as verified in the earlier reviews.
- Library declarations opened at the pin: `CategoryTheory.HalfBraiding` (`Mathlib/CategoryTheory/Monoidal/Center.lean`).
- Cross-roadmap citations resolved (the description's supplier list against the README and the suppliers as they are now): on main, SheafTheoreticSmithTheory §7.3 "Continuous equivariantization of the parity category", CohomologyOfGroups Layer 6 "group extensions", RepresentationTheory/InductionRestriction Layer 7 "projective representations, factor sets, and the Schur multiplier", PivotalSpherical; as open new roadmaps, FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, BraidedFusionAndModularData, ConcreteFusionCategories. The list matches the seven `### From …` contracts.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet in the merge order and is checked as placed after its last supplier.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`); nothing to `#check` against the README and nothing to probe for padding.
- Headlines: unchanged; each lacks the tensor category `C^G` or `D_G` at the pins, as the module docstring says. No change outside the folder.
- Pull request text: the SHA-256 the description gives for the Lean file equals that of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean` at the head; the paragraph on the two earlier corrections agrees with lines 190–194 and 299–301 of the README; one inexact sentence (C01).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main) as placed by the earlier reviews; nothing changed in the folder, and the owners stand as there: module functors with FiniteTensorAndExactModuleCategories §1.1 (cited), equivariant module functors and the G-graded and crossed-braiding carriers with this roadmap.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share EGNO, 21 of 32 locators; no layer added, removed or reordered, so the earlier contents comparison stands (independent).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 is the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3; [DGNO] Theorem 4.44, Proposition 4.56), consumed by the extension theory planned in FusionExtensionsAndBrauerPicard. Rests on [EGNO] §8.24 and [DGNO] §4, both read.

## Not verifiable

- The description's statements that hosted CI passed at `0c42869`, `d9ef877` and `f4346a3`: the linked runs were not opened; the worker's targeted build of this head passed.
- Agreement of the numbering of the author's final version of [EGNO] with the printed book: the copy read is marked as the author's final version; the corrections list cites the same numbers and pages for the two entries compared.

## Source issues

- **Misprint** in EGNO at Definition 8.24.1, diagram (8.105), p. 254: the source says the tensorator on the bottom arrow has index `T_g(Y), X`; it should be index `T_h(Y), X`; affects nothing; corrected in print at the authors' corrections list, entry for p. 254.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 23–26) says the draft was developed with "sol 6.1".
