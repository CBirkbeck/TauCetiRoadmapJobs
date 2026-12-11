# Review of HermitianKTheoryOfPoincareCategories (pull request #5314 at 9189cff)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `4b6d70e` (0 lines), so this round read the pull request's title and description against the head. Every sentence of the description that concerns this roadmap agrees with the head, and its counts (19 new units in 5 suppliers, 15 gap declarations turned into citations in 5 consumers, 10 README files and one docstring sentence) match the diff against `main`. Accepted, with one small correction and no format notes, not blocking: the previous review's remark on two library commits named side by side in untouched text is still open. Nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, *From Mathlib and Tau Ceti*, and the module docstring of `Suggested.lean` name library commits that are not the pinned ones

A reader cannot tell which library state a statement refers to. The paragraph this pull request adds (README line 1314) places the Arf declarations "at the repository's pin `f98bd9c`", which is the commit `lake-manifest.json` pins. The two paragraphs above it still open "At Mathlib `6b7abb3`" (line 1310) and "At Tau Ceti `a91d3aa`" (line 1312), and the docstring of `Suggested.lean` (lines 10–11) says that Mathlib `6b7abb3` and Tau Ceti `a91d3aa` lack the Poincaré carriers; the manifest pins Mathlib `9a422c5`. Nothing stated is false, and these lines are not the pull request's. For a separate change: write "at the pinned Mathlib and Tau Ceti" in the three places, or name `9a422c5` and `f98bd9c`.

## Previous findings

- The previous report (at `4b6d70e`) had no finding (no R item); its two small corrections are accounted for here.
- C01 of the previous report — not repaired: README lines 1310 and 1312 and `Suggested.lean` lines 10–11 still name Mathlib `6b7abb3` and Tau Ceti `a91d3aa`; carried as C01 above (untouched text, not blocking).
- C02 of the previous report — repaired: the description now says "the subsection *From GeometricTopology* of the supplier contracts is deleted: GeometricTopology is no longer a supplier there and is named only in Scope and ownership".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §7.9, `W^q(𝔽₂) ≃ ℤ/2` through `QuadraticMap.arf` (cited by the text the pull request changed; unchanged since `4b6d70e`) | anisotropic plane `x²+xy+y²`; hyperbolic plane `xy`; sum of two anisotropic planes | values 0,1,1,1: Z−O=1−3=−2=(−1)¹·2¹, Arf 1·1=1; 3−1=2, Arf 0; Z=1·1+3·3=10, O=6, 10−6=4=2², Arf 1+1=0 | Holds; generator of order two, as the README says |
| Description: "15 gap declarations become ordinary citations: 12 … 1 … 2" | gap tokens at the merge base and at the head, per README | ChromaticHomotopyTheory 2 of 4 gone by new units, GeneralAlgebraicKTheoryPartII 6, InverseGalois…PartII 4: 12; this roadmap 1; IndexTheory 2; total 15 | Agrees with title and description |
| Description: "19 new units in 5 supplier roadmaps" | the table of new units | 7 + 2 + 6 + 2 + 2 = 19 over AlgebraicTopology, GeneralizedCohomology, EllipticCohomology, CharacteristicClasses, GeometricTopology | Agrees |
| Description: "Of the 33 requests in this area, 10 are not closed" | closed, token kept, not closed | 14 closed against topology roadmaps (15 less the CompactGroups one) + 9 + 10 = 33; the table of unclosed declarations has 10 rows | Consistent |
| Description: "README files (10) and one docstring sentence in `HermitianKTheoryOfPoincareCategories/Suggested.lean` … no declaration changed" | diff against `main` | 10 README files changed; this folder: README 16 lines, `Suggested.lean` 1 docstring line, 0 declarations | Agrees |
| Description: GeometricTopology "named only in Scope and ownership" | every occurrence of the name in this README | one occurrence, line 1296, in *Scope and ownership*; none in the summary, §7.9 or the supplier contracts | Agrees |

The rows of the previous review for the untouched statements stand as in the previous review, of `4b6d70e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes, on main | yes: derived duality and Poincaré spectra, quadratic forms on projectives in degree zero | unchanged since `4b6d70e`; resolved again on main `eb02585` |
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes, on main | yes: Grothendieck–Witt and Witt groups in degree zero | unchanged |
| Scope and ownership | QuadraticFormInvariants Layer 4 | yes, on main | yes: the Witt ring and the fundamental ideal | unchanged |
| Scope and ownership | GeometricTopology §4.3.1 | yes, at this head | yes: quadratic refinements and proper links | named as owner, not as a supplier |

- Change since `4b6d70e`: 0 lines in the folder; `lake-manifest.json` unchanged, so the pins are those of the previous review (Tau Ceti `f98bd9c`, Mathlib `9a422c5`). `main` has not changed this folder since the merge base `8671a3a`.
- Record kept: 9 layers at the merge base, none removed, retitled or added; the one heading removed is the supplier subsection *From GeometricTopology*; no `gap:` token and no "must provide" remains in the README.
- 13 library declarations confirmed present at the pin by name and file (`CharTwo.lean`, `Arf/Basic.lean`, `Arf/Classification.lean`); the signatures of `QuadraticMap.IsometryEquiv.arf_eq`, `QuadraticMap.arf_prod` (both polar forms nondegenerate) and `TauCeti.arf_binaryQuadraticForm` (`= a * b`) read again.
- 4 cross-roadmap citations resolved on main `eb02585` or at this head.
- No source locator falls in changed text (there is none); none of the 15 seeded targets was re-read.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no warning. The file has no declaration, so no `#check @` comparison and no one-tactic probe applies.
- No change outside the pull request's own ten folders. Overlaps: two other open pull requests change this folder and merge cleanly with this one; the conflicts listed against other open pull requests are all in other folders of this pull request; no cited id dropped, none defined only by an open revision, none added twice.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.4, 6.8a on main), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields as in the previous review, and GeometricTopology §4.3.1; shared object: the finite `𝔽₂` Arf algebra, owner Tau Ceti at the pin, cited here; `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9).

Source independence: changed passages only; 0 passages changed since `4b6d70e`, so none compared; largest share paper-iii, 95 of the README's named source references; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §7.9's Arf isomorphism enters their Corollary 2.3.10. Rests on the README summary and paper-iii.

## Not verifiable

- The description as quoted for this review is cut after its note on library declarations; what follows the cut was not read.
- "9 more declarations … keep their token here": the visible table names eight new units for consumers that keep tokens; the ninth declaration and the five pull requests that edit those consumers lie in other folders and were not counted here.
- Paper IV (the multiplicative L-to-Tate comparison of §§7.10–7.11) is not in the sources cache; no change touches those sections.

## Source issues

- none

## For the human reviewers

- none
