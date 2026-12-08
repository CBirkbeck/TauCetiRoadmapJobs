# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `cdf5b6b` (0 lines), and this round read the pull request's title and description against the head. Both describe this folder's change correctly: seven one-word replacements of "moment" by "momentum" in the symplectic sense in the README, the moments of functions left alone, no heading, layer, supplier, locator or Lean declaration touched. There are no findings, no small corrections and no format notes. Two points are left for the human reviewers: the main source's text could not be opened on this machine, and the naming decision itself.

## Previous findings

- none: the previous report (of `cdf5b6b`) had no findings, small corrections or format notes to account for.

## Verified sound

Adversarial table (the change since `cdf5b6b` touches no statement; the rows are statements that the renamed sentences cite, recomputed).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.3 route: the momentum map sends `T*_{x₀}X` onto `(diag 𝔥)^⊥ = {(ξ, −ξ_H)}`, and restriction to 𝔟 is bijective | Annihilator equation; GL₂ ⊃ GL₁; GL_{n+1} ⊃ GL_n; SO(3) ⊃ SO(2) | `ξ(y)+η(y)=0` for all y gives `η=−ξ_H`, dimension dim 𝔤. Borel dimensions: `3+1=4`; `(n+1)(n+2)/2+n(n+1)/2=(n+1)²`; `2+1=3`. | holds | none |
| Supplier contract: under `ξ = iν` the source's form `[x,y]ξ / i` is HamiltonianReduction R2's `ν([x,y])` | Substitution | `iν([x,y])/i = ν([x,y])`; R2.2 at this head is titled "The Kirillov–Kostant–Souriau form and the orbit momentum map". | agrees, sign included | none |

The rows for the untouched statements stand as in the previous review, of `cdf5b6b`.

- Folder change since `cdf5b6b`: 0 lines. Against the merge base `109d9bc`: 14 lines (7 insertions, 7 deletions), all in `TauCetiRoadmap/QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups/README.md` (lines 809, 831, 958, 964, 1001, 1382, 1447), each the one word "moment" → "momentum"; 0 headings, layers or Lean declarations removed, added or retitled.
- Residual "moment" in the README: lines 237 and 249 (moment bounds of a function), 809 (the moments `⟨x^j e, e⟩`), 964 (moments of the narrow symbol); all moments of functions, as the description says. `Suggested.lean` has no occurrence.
- Cross-roadmap citations resolved at this head: 4 (HamiltonianReduction R1 "smooth actions, momentum maps and equivariance", R2, R3; ConvexityToric Layer 4 "Liouville and Duistermaat–Heckman").
- Source locators checked against the text: 0 (no changed passage; see Not verifiable). Library declarations opened: 0 new (no library name is touched).
- Changes outside the pull request's own roadmap folders, against `origin/main`: none (the diffstat is empty). The edit to a completed roadmap that the previous report noted is no longer in the pull request.
- Pull request text against the head: the list of roadmaps named equals the folders changed (twelve plus the SymplecticGeometry family); "The completed roadmaps are left alone" holds; "Only comments change in the Suggested.lean files" holds (three files, docstring and comment lines only, none in this folder); the moment bounds `∫ |x|^r |a^∨|` of this roadmap are indeed unchanged; ConvexityToric Layer 2 is titled "Morse–Bott and momentum map topology" as stated; no heading of this folder is renamed, so no anchor line is needed here. The description states the order against the two open pull requests that touch the same files (they go first).
- Dependency check: `depcheck: 45 roadmaps, 207 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` from the repository root: seven `declaration uses sorry` warnings and nothing else; the single `import Mathlib`, no `set_option`. The one-tactic probe and the `#check` comparison were not rerun (the Lean file is byte-identical to the one the previous review read).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, ExceptionalThetaCorrespondencesForG2; nothing shared (as in the previous review; the change adds no object). The two open pull requests that conflict with this one conflict in the READMEs of GaugeQuiltFieldTheory and GeometricQuantization, not in this folder.

Source independence: changed passages only; 0 passages changed since `cdf5b6b`, and the 7 renamed sentences differ from the accepted text on `main` by one word each (compared with 0 sources); largest share nv21, about 120 locators in the README; the arrangement was not compared (no layer added, removed or reordered); the nv21 text could not be read on this machine.

Research link: the roadmap formalizes the microlocal calculus on unitary representations and the asymptotic formula for averaged Gan–Gross–Prasad periods of Nelson and Venkatesh (2021, Acta Mathematica 226), resting on Rossmann's character formula (1978); from the README's summary and its references.

## Not verifiable

- NV21 Lemma 14.6 (pp. 99–100) and Lemma 19.5 with (19.18)–(19.23) (pp. 129–131), the locators inside two of the renamed paragraphs: the text extraction of nv21 is still empty (0 pages; no PDF text extractor on this machine). The rename alters neither locator nor the statements they support.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (about 120). Its text could not be opened here, so the renamed sentences that cite it were compared only with the accepted text on `main`.
- **Terminology.** Whether the project adopts "momentum map" tree-wide while Tau Ceti declarations keep `moment` in their names (the description says so) is a naming decision; this folder's Lean file names no such declaration.
