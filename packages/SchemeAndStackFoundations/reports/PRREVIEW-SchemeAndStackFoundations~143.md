# Review of SchemeAndStackFoundations (pull request #2450 at 7b34289)

**Verdict:** accepted

**Summary.** An incremental re-review of the 76 lines changed since `3c18bfc`. The change is the merge of `main` into the branch: in this folder it touches only the generated `STATUS.md` and `PROGRESS.md`, which are now identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so §1.28 and §1.29 stand as reviewed, and the pull request's change to the folder against `main` is still the same 169 README lines. Accepted, with no finding and no small correction; the one format note of the previous review is carried, not blocking, and nothing is left for a human to decide.

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.28 (line 4397) uses Riemann–Roch in genus zero from §3.3, a later layer, and the `GLₙ` Check of §1.29 (line 4489) uses the relative Proj of §0.3; neither *Needs:* line (lines 4383, 4466) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `3c18bfc`) had no finding and no small correction.
- Its format note N01 is not repaired: the two *Needs:* lines (lines 4383 and 4466) are unchanged. It is N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §3.3 degree of a tensor product, `deg(E ⊗ V) = r·deg V + s·deg E` (README line 6853), which the changed status text cites | `E = O(a)^r`, `V = O(b)^s` on `ℙ¹`; `r = s = 1`; `V = O^s` | `E ⊗ V = O(a+b)^{rs}`: left `rs(a+b)`; right `r·sb + s·ra = rs(a+b)`. `r = s = 1`: `a+b` both sides. `b = 0`: `s·ra` both sides | agrees; `vectorBundleDegree_tensor_of_isCurveOver` exists at the pin (`VectorBundle/Degree.lean`) | none |
| §1.28 and §1.29, numbering against open work | main's Layer 1; WeightedBlowUps head | this head: 1.25, 1.28, 1.29, 1.31, 1.32; WeightedBlowUps head: 1.25, 1.26, 1.27, 1.31, 1.32: no id shared, none removed | sound | none |

The change alters no statement; the rows of the previous review for §§1.28–1.29 stand as in that review, of `3c18bfc`.

- Change since `3c18bfc` in the folder: `PROGRESS.md` (+9) and `STATUS.md` (+48, −19), both generated and both byte-identical to `main`'s; `README.md` and `Suggested.lean`: 0 lines. The pinned libraries (`lake-manifest.json`) are unchanged since `3c18bfc`.
- Library declarations checked again at the pins: 9 (the eight Tau Ceti names of the §§1.28–1.29 contract paragraph in `Descent/Ample.lean`, `Descent/Fpqc.lean`, `LineBundle/RelativelyAmple.lean`, `Sites/Big/Representability.lean`, `Morphisms/Flat/Descent.lean`, and Mathlib's `UniversallyOpen.of_flat` in `Morphisms/UniversallyOpen.lean`); all present.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 at this head still cites §1.29 (`contractedProduct_quasiProjective` in its contracts), and this README's consumer line (line 9973) names §8.4. The seeded sample's 15 targets lie in untouched text the change neither cites nor affects; no locator is flagged as unverified.
- Record: no layer or item removed, renumbered or retitled against the merge base `5dc81d1`; headings 0 removed, 2 added (§1.28, §1.29).
- Changes outside the folder: none beyond the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups (the three-dot diff against `main` excluding the three folders is empty).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, no error. No Lean statement changed, so no signature comparison or padding probe applies.
- The pull request's text: its paragraph on this folder (§§1.28–1.29, their numbering after WeightedBlowUps, the SGA 1 reference, the contracts, the scope sentence, the consumer line) agrees with this head; the merge of `main` changes nothing it describes.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and StackPointsAndResidualGerbes (main) and the WeightedBlowUps pull request's change to this folder (open); nothing shared with the first three. Ample-sheaf descent: §1.28 owns the general statement; StableReduction §2.8, ModularCurves 0E and AlgebraicModuliForArithmeticGeometry §3.5 state special cases, as the scope records. Twists by torsors with a linearized relatively ample module: this roadmap alone. WeightedBlowUps changes the same README (other subjects, §§1.26–1.27) and its head conflicts textually with this one; the description states the order (WeightedBlowUps first) and the numbering that follows from it. The tree-wide pull request marking the core roadmaps merges cleanly with this one.

Source independence: changed passages only; the change adds no roadmap prose (two generated files, identical to `main`'s), so 0 passages compared with 0 sources; largest share of the locators the change adds: none; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.28 is Grothendieck–Raynaud's effective descent theorem (SGA1, 1971, Exposé VIII, 7.8); §1.29 is the input QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of quotient stacks `[X/G]` in characteristic zero. Rests on README §§1.28–1.29, its consumer line and the SGA1 text.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the five files of QuasicoherentSheavesOnPrestacks and ReductiveGroups, which are this pull request's own other roadmap folders.

## Source issues

- none

## For the human reviewers

- none
