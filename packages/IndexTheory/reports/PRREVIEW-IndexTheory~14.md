# Review of IndexTheory (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 75 lines changed since `d8eca89`. The change is the merge of `main` into the branch: eight *Needs:* lines of the README now cite four suppliers by the ids their headings carry (OperatorKTheory §4.1, HilbertModules Layer 5, ToeplitzOperators Layer 3, SpinGeometry Layers 2, 5 and 6), and the two generated progress files are refreshed. Every rewritten citation resolves to the same section as before and that section states what is used; no statement, layer or Lean declaration changes, and the description still describes this head. Accepted, with two format notes carried from the previous review, both about untouched text and neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: the From Mathlib contract omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line (lines 380–381) but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 (lines 350–356) carries no locator

The bijection above it cites Freed, display (3.13). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (at `d8eca89`) had no finding. Its remarks:

- N01, the From Mathlib contract — not repaired, untouched. Carried as N01.
- N02, the §1.6 isomorphism without a locator — not repaired, untouched. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| OperatorKTheory §4.1 (rectangular Atkinson), cited by §§1.1, 1.4, 4.4 | unilateral shift S on ℓ²(ℕ), parametrix S* | `S*S − 1 = 0`, `SS* − 1 = −e₀₀` (rank one): both compact; `ind S = 0 − 1 = −1`, as §1.4's Check says | holds | none |
| Same, negative control | T = 0 on infinite-dimensional H | `S·0 − 1 = −1` not compact for every S; kernel H infinite-dimensional: not Fredholm on both sides | holds | none |
| Same, rectangular degenerate case | `0 : ℂᵐ → ℂⁿ`, S = 0 | `−1` compact on both finite-dimensional spaces; index `m − n`; needs `H₀ ≠ H₁`, which §4.1 allows and §4.4 uses | hypotheses cover the use | none |
| ToeplitzOperators Layer 3 (§3.2), cited by §5.2 | symbol `a = e^(ix) = z` | `T_z` is the shift: `index = −1`; `−wind(z, 0) = −1`; §5.2's `ind A = −1` for `e^(ix)P_≥0 + (1 − P_≥0)` agrees (kernel 0, cokernel spanned by the constant mode) | signs agree | none |

The rows for the untouched statements (`normPath_iff_index_eq`, `exists_index_eq`, §3.4, §7.4) stand as in the previous review, of `d8eca89`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 *Needs:* (line 178) | OperatorKTheory §4.1 | yes, on `main` and at this head: "4.1 Atkinson's theorem in the Calkin algebra" under "K4. Fredholm indices and extensions" | yes: Atkinson's theorem for a bounded `T : H₀ → H₁` between two complex Hilbert spaces | same section as the former "K4.1"; the prose of lines 123, 261, 392, 952, 1552 and 1650 still writes "K4.1", which resolves to it too |
| §1.4 *Needs:* (line 277) | OperatorKTheory §4.1 | yes | yes: for `H₀ = H₁`, Fredholm exactly when the Calkin class is invertible | as above |
| §1.4 *Needs:* | CStarAlgebras C1.6; OperatorIdeals OI-A25–A30 | yes, as in the previous reviews | yes | unchanged items |
| §2.6 *Needs:* (line 597) | HilbertModules Layer 5 | yes: "Layer 5: continuous fields, continuous trace, and Dixmier–Douady theory" | yes: §5.3 has the section algebras of Hermitian endomorphism bundles, and HilbertModules' Downstream consumers names IndexTheory for §5.3 | same layer as the former "H5" |
| §2.6 *Needs:* | PseudodifferentialOperators P3–P6; CStarAlgebras C1.3 and C1.6; OperatorIdeals OI-A25–A30 | yes: Layers 3–6 carry the labels (P3)–(P6) | yes | unchanged items |
| §4.4 *Needs:* (line 941) | OperatorKTheory §4.1 | yes | yes: the rectangular form | as above |
| §4.4 *Needs:* | PseudodifferentialOperators P5 and P7; ComplexKahlerGeometry K5a; TopologicalKTheory T6.8; SmoothBundlesConnections Layers 3–4 | yes, as in the previous review | yes | unchanged items |
| §5.2 *Needs:* (line 1001) | ToeplitzOperators Layer 3 | yes, in the roadmap folder `TauCetiRoadmap/OperatorTheory/ToeplitzOperators` on `main`: "Layer 3: the shift algebra and Fredholm symbols", §3.2 "Winding, Fredholmness and index" | yes: `index(T_a) = −wind(a, 0)` for continuous nowhere-zero a, with compact perturbations | same layer as the former "T3" |
| §5.2 *Needs:* | PseudodifferentialOperators P4 | yes: "Layer 4: Composition, adjoints and global bundles (P4)" | yes | unchanged item |
| §6.3 *Needs:* (line 1159) | SpinGeometry Layer 5 | yes: "Layer 5: Spinor bundles, chiral products and rank-two roots" (G5.0–G5.3) | yes: G5.3's weights of the half-spinors under the spin covering of the plane rotation | same layer as the former "G5" |
| §6.3 *Needs:* | CharacteristicClasses C5 | yes at this head | yes | unchanged item |
| §7.2 *Needs:* (line 1233) | SpinGeometry Layer 2 | yes: "Layer 2: Volume, chirality and exterior-form comparisons", §2.2 "Hodge and exterior-module comparison (G2.2)" | yes: chirality on forms and its complex-linear star identity | same layer as the former "G2" |
| §7.2 *Needs:* | ComplexKahlerGeometry §§5.1, 5.5, 5.7; CharacteristicClasses C5 | yes, as in the previous reviews | yes | unchanged items |
| §7.5 *Needs:* (line 1386) | SpinGeometry Layer 2, Layer 5, Layer 6 and G6.7 | yes: Layers 2 and 5 as above, "Layer 6: Dirac operators and curvature formulas", "6.7 Quaternionic four-dimensional kernels (G6.7)" | yes: §6.3 Lichnerowicz formulas with the twisted version; G6.7's parity theorem, and SpinGeometry names IndexTheory I7.5 as its consumer | same sections as the former "G2, G5, G6 and G6.7" |
| §7.5 *Needs:* | CharacteristicClasses C5 | yes at this head | yes | unchanged item |

- Pull request text against the head: the sentences on IndexTheory (the two gaps turned into citations of GeometricTopology §1.7 and CompactGroupsPartII §2.1, "IndexTheory now declares no supplier gap") agree with the head, and the description names the citation rewrites merged from `main` for IndexTheory. The folder's change against the base is still 49 README lines (23 insertions, 26 deletions), each turning one of the two tokens into its citation; no heading, layer or Lean declaration is removed or added.
- Source locators checked against the text: 0. The changed lines are *Needs:* lines and generated progress files; none cites a source, and the README flags no locator as unverified.
- Library declarations opened: none new; `Suggested.lean` is unchanged, and the elaborated types of its three declarations carry every binder of the README statements.
- Cross-roadmap citations resolved: the rows above (4 suppliers, 8 rewritten items). The one lead of the citation resolver, PseudodifferentialOperators P4.2 at line 431 (untouched), resolves to "4.2 Global quantization and symbol recovery" in Layer 4 (P4).
- Automatic checks: all pass on this head. Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64.
- Merge base against head: 8 layers on both sides, none removed, retitled or added. The diff outside the ten folders the pull request owns is empty.
- Generated files: `PROGRESS.md` gains one dated entry and `STATUS.md` is regenerated; both are tool output merged from `main` and identical to `main`'s.

Overlap check: read PseudodifferentialOperators, SeibergWittenTheory and SpectralManifolds (on `main`; their open copies are in a tree-wide pull request that merges cleanly with this one, and the list by results and headings is empty); nothing shared. No open pull request drops an id this README cites.

Source independence: changed passages only; 8 changed passages read, 0 compared with a source since none cites one (they cite roadmap sections); largest share of the README's locators Atiyah–Singer I; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968); the changed lines cite the suppliers of its Fredholm, symbol-algebra, Bott-index and spin Dirac sections. Rests on the README's overview and References.

## Not verifiable

- The fifteen sampled targets (1.4, 1.6, 2.1, 2.2, 2.5, 3.1, 3.2, 3.4, 4.2, 5.5, 7.2, 7.3, 7.5, 7.6, 8.2): the change touches only the *Needs:* lines of 1.4, 7.2 and 7.5, which carry no source locator; in this incremental round the locators of the fifteen were not opened.
- The description's statements about the nine other folders were read only where they bear on IndexTheory; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
