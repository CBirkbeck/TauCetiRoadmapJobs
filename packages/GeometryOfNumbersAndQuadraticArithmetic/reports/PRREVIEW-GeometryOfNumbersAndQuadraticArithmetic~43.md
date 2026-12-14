# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 lines changed since `1fc077c`: all of them lie in the generated `STATUS.md` and `PROGRESS.md`, which arrived by merging `main` and are identical to `main`'s copies; `README.md` and `Suggested.lean` are unchanged, so the pull request's change to this folder is still the 12 README lines that narrow citations of EnhancedDerivedSheaves E5:spectra-comparison to its sections .1 and .2. Those citations were resolved again at this head, where the supplier's two sections keep their statements. There are no findings; the one small correction and the one format note of the previous review (both in untouched text) remain, neither blocking, and one licence fact is left for the human reviewers.

## C01 — Untouched text: README overview (line 64), §6.8 *Needs:* (line 2618) and the supplier contracts (lines 3141 and 3176) still carry `gap:finite-quadratic-arf`, although GeometricTopology states the algebra

A reader is told that GeometricTopology has yet to provide the finite quadratic Arf algebra over `𝔽₂`. GeometricTopology §4.3.1, paragraph **Finite quadratic Arf algebra** (README line 2555 at this head, also on `main`), states every clause of the "What GeometricTopology must provide" sentence at line 3141: the Arf invariant on a symplectic basis with its invariance and additivity, the plane decomposition and classification by dimension and Arf, the zero count `2^(2m−1) + (−1)^Arf·2^(m−1)`, and the Lagrangian criterion.

The repair is to drop the token at the four places and to open the sentence at line 3141 with "GeometricTopology §4.3.1 (**Finite quadratic Arf algebra**) states: …", keeping the list. The text is on `main` as it stands; the repair can go in a separate pull request and does not block this one.

## N01 — The *Needs:* line of **Spectra and stable equivalences** in §6.1a (line 1923) still cites the whole layer E5:spectra-comparison

Its text names only E5:spectra-comparison.1's Eilenberg–Mac Lane objects, so the line could read "E5:spectra-comparison.1". The *Needs:* of **C₂ actions** (line 1934) names one object of each section and would be clearer as ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`", though the layer citation reaches both.

## Previous findings

- The previous review (of this pull request at `1fc077c`) had no finding (no R item).
- Its C01 (the inherited `gap:finite-quadratic-arf`): not repaired; untouched text at lines 64, 2618, 3141, 3176; C01 above.
- Its N01 (two *Needs:* lines citing the whole layer): not changed; lines 1923 and 1934; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.2.4 `gram_det_biorthogonal`, which the new status text reports as closing Layer 0 | n = 1: b = (2), d = (1/2); n = 2: b = (1,0),(1,1), d = (1,−1),(0,1); b = (2,0),(0,3) | 4·¼ = 1; Gram(b) = [[1,1],[1,2]], det 1; Gram(d) = [[2,−1],[−1,1]], det 1; 36·(1/36) = 1; n = 0: 1·1 | README statement holds on each | none |
| §6.8 zero count `Q^(2m−1) ± (Q−1)Q^(m−1)`, quoted in the new status text | Q = 2, m = 1: xy, x²+xy+y²; Q = 4, m = 1: xy, anisotropic plane; m = 0 | 3 = 2+1, 1 = 2−1; 7 = 4+3 (2·4−1 zeros of xy), 1 = 4−3; m = 0 is outside the formula (Q^(−1)) | README and status agree; at Q = 2 it is `2^(2m−1) + (−1)^Arf 2^(m−1)` of line 3141 | none |
| 3.1.3 `finite_hermitian_isometry_formula`, quoted in the new status text | n = m = 1, a = 0; n = 0 | q·(1 − (−q)^(−1)) = q + 1 = number of x ∈ F_{q²} with x^(q+1) = 1; n = 0: empty product, 1 | agrees | none |
| §6.1a derived two-adic completion, citation E5:spectra-comparison.2 (changed by this pull request) | Hℤ; H(ℤ/3) | lim ℤ/2^a = ℤ₂, lim¹ = 0; 2^a invertible on ℤ/3, cofibres 0, completion 0 | .2's tower statement unchanged since `1fc077c` | none |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes, README line 1947 at this head | yes | section text unchanged since `1fc077c` |
| §6.1a two-adic completion (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes | yes | as above |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, README line 1931 at this head | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | since `1fc077c` only .1's *Needs:* line gained items; its statement is unchanged |
| §6.8a perfect derived enhancement (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes | yes | as above |
| Supplier contracts (lines 3115, 3117, 3162–3165) | E5:spectra-comparison.1 and .2 with the names above | yes | yes | |
| 6.1.6, §6.1a (*Needs:*) | GeneralizedCohomology G2.8, G3.8–G3.9; BordismFormalGroups F6.5 | yes | yes | those READMEs are unchanged since `1fc077c` |

- Lines changed since `1fc077c` in the folder: 56, all in `STATUS.md` and `PROGRESS.md`, both identical to `main`'s copies; `README.md` and `Suggested.lean`: 0. Against the merge base the folder still differs by the same 12 README lines; 0 headings, layers, items or declarations changed or removed.
- Supplier text changed since `1fc077c` among the roadmaps the changed lines cite: EnhancedDerivedSheaves only (a new E5:abstract.6, and added items on the *Needs:* line of E5:spectra-comparison.1 and in the layer's Dependencies); neither cited section's statement changed, and the pins are unchanged.
- Cross-roadmap citations resolved at this head: 7 (E5:spectra-comparison.1, .2, E5:presentability.2, G2.8, G3.8–G3.9, F6.5, GeometricTopology §4.3.1); source locators checked: 0 (the changed lines carry none).
- Elaboration: `lake env lean` on `Suggested.lean`: 21 `sorry` warnings, no error, no other warning.
- Automatic checks: all passed; one supplier gap inherited from `main` (C01).
- Dependency check: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's own folders: none (92 changed files, all under roadmap folders the pull request owns).
- The pull request's text agrees with the head for this folder: its change falls under "Citations elsewhere that name a single section's title or object now name that section"; "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier; the shared-folders block lists this folder with #3027, #5417 and #2772 and states the rule (whichever merges second is rebased onto the first). #2772 and #5417 merge cleanly with this head; #3027's conflict lies in another folder.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, HermitianFormsAndLattices as listed closest; the change adds no object, so nothing new is shared. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Source independence: changed passages only; the lines changed since `1fc077c` are generated status text and the pull request's 12 README lines carry ids only, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture via Ratner-type rigidity (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988); Layer 6 is Schlichting's hermitian K-theory of exact categories (Schlichting 2010), used by Berrick–Karoubi–Schlichting–Østvær 2015. Rests on the README's Summary and References.

## Not verifiable

- None of the fifteen seeded sample targets has a statement or locator in the changed or affected text, and the changed lines hold no source locator; no source text was read this round.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.
