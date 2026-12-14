# Review of ComplexComparisonPartII (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `9b33c79`: all of them lie in the generated `PROGRESS.md` and `STATUS.md`, which the merge of `main` brought in and which are now identical to `main`'s; `README.md`, `Suggested.lean` and `metadata.toml` are unchanged. Accepted: no statement, Check, citation or Lean declaration changed, the file elaborates, and the one target the new progress text speaks of (the completed-stalk comparison of C-1.2) is not yet in the pinned Tau Ceti, so the README owes no declaration name for it. There is no finding and no small correction; the two format notes of the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — "Given the continuity of evaluation, both are Hilbert-space theory" (C7.9, line 5541)

Separability does not come from the continuity of evaluation: it is inherited from the ambient `L²(B, e^{−φ}dλ)`. The sentence could read "separability is inherited from `L²`; the kernel identity is Parseval for the evaluation functional".

## N02 — C3.2d.5 names one ModularCurves section in two ways

The `*Needs:*` line of C3.2d.5 (line 1823) cites "ModularCurves §0.2", while the proof paragraph above it (line 1821), the scope entry (line 6223) and the supplier contracts (lines 6580 and 6741) still write "§0B". Both resolve, since ModularCurves maps Layer 0B to Layer 0.2; the four older places would read more easily as "§0.2".

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 (C7.9, "both are Hilbert-space theory") — not repaired: the sentence stands at line 5541; written again as N01.
- N02 (ModularCurves §0.2 against §0B) — not repaired: lines 1821, 6223, 6580 and 6741 still write "§0B" beside "§0.2" at line 1823; written again as N02.

## Verified sound

The diff changes no statement; the row is for the statement the changed progress text cites.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| C-1.2 `completedAnalyticStalkComparison` (local homomorphism, isomorphism on completions, flatness), which the new `STATUS.md` reports proved on affine charts | `I = 0`, `n = 1`, point 0; `I = (x²)`, point 0; `I = (xy)`, point 0; the unit ideal | `ℂ[x]_(x) → ℂ{x}`: both completions `ℂ⟦x⟧`, map not surjective (`e^x` is not rational), flat and local, so faithfully flat; `ℂ[x]/(x²)`: both sides `ℂ[ε]`, nilpotent kept; `(xy)`: both completions `ℂ⟦x,y⟧/(xy)`; unit ideal: no point, vacuous | the README's statement (isomorphism on completions, not of the rings; flatness; nilpotent equations included) agrees with what the progress text reports; no change |

The rows of the previous reviews stand for every other statement, as in the previous review, of `9b33c79`: no statement, Check or Lean declaration changed.

No changed section cites another roadmap (the README is unchanged), so the table of supplier citations has no new row; the eight rows of the previous review, for C5.5 and C5.6, stand.

- Changed passages: 2 generated files, `PROGRESS.md` (9 lines added) and `STATUS.md` (23 added, 33 removed); both equal `main`'s copies (empty diff against `main`). Against `main` the folder's change is as before: `README.md` and `Suggested.lean` only, 1583 insertions, 39 deletions, 0 layers or headings removed.
- Library declarations checked at the pin: the Tau Ceti pin `9a422c5` has `Geometry/ComplexAnalyticSpace/Affine/` with `BasicOpen.lean`, `ClosedImmersion.lean` and `Scheme.lean` only; the file `Completion.lean` and the declarations `Ideal.adicCompletionStalkMapEquiv` and `Ideal.faithfullyFlat_stalkMap_toSpecQuotient` that the progress text links are not in it. So C-1.2 owes no `*In Tau Ceti:*` line at this pin, and the module docstring's sentence that the carriers of C-1 are missing at the pins stands.
- Cross-roadmap citations: none in the changed lines.
- Source locators: none in the changed lines; the seeded sample's targets fall in no changed passage, and their locators stand as read in the earlier full review.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; the file is unchanged since `9b33c79`.
- Dependency check: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Files outside the pull request's roadmap folders: none changed against `main` (the three-dot diff outside `TauCetiRoadmap/` is empty); those changed since `9b33c79` are `main`'s, brought in by the merge.
- Pull request text: read against this head; the folder's change against `main` is the one the description describes, and nothing it says of this folder is contradicted.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry and RealAnalyticGeometry in the earlier full review; the change touches no owned object, so nothing shared beyond what that review records (plurisubharmonic functions, multiplier ideals and the `L²` theorems owned here). No open pull request drops an id cited here, and the one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 passages compared (the new paragraphs of the generated progress and status files, which cite library declarations and no source), none shared; largest share Demailly's two books (demailly-agbook and demailly-analytic-methods), as in the previous review; arrangement not compared again: no layer added, removed or reordered.

Research link: Layer C7 states the `L²` theory that current work on multiplier ideals and positivity uses: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's constant (2013), Nadel 1990, Demailly 1992, Siu 1974, Guan–Zhou 2015. Rests on the README's references and on *Analytic Methods*.

## Not verifiable

- Nothing in the changed passages. The sources the earlier reviews could not read (Błocki 2013, Fornæss–Narasimhan 1980, Hörmander's *Introduction*, Lazarsfeld I–II, Guan–Zhou 2015 in print, and those cited by locator only) remain as listed there.

## Source issues

- none

## For the human reviewers

- none
