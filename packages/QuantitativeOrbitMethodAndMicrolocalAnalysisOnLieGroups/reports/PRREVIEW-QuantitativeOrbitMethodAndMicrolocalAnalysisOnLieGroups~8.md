# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5bf1356`. The change replaces "moment map" by "momentum map" (and "moment equation" by "momentum equation") in seven lines of the README, all in the symplectic sense; no statement, hypothesis, locator, heading, layer id, supplier or Lean declaration changes, and the mathematics of each sentence that carries the new word was recomputed and is correct. There are no findings, no small corrections and no format notes. Two points are left for the human reviewers: a one-word edit the pull request makes in a completed roadmap, and the fact that the text of the main source could not be opened on this machine.

## Verified sound

Adversarial table (the diff changes no statement; the rows are the statements the changed sentences make or cite).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.3 route: the momentum map sends `T*_{x₀}X` onto `(diag 𝔥)^⊥ = {(ξ, −ξ_H)}`, and restriction to 𝔟 is bijective | Annihilator equation; GL_{n+1} ⊃ GL_n; SO(3) ⊃ SO(2) | `(ξ,η)(y,y) = ξ(y)+η(y) = 0` gives `η = −ξ_H`, dimension dim 𝔤. Borel sums: `(n+1)(n+2)/2 + n(n+1)/2 = (n+1)²`; `2 + 1 = 3`. | holds | none |
| §5.3 Check: for SL₂ on ℙ¹ the momentum map of `T*ℙ¹` lands in the nilpotent cone, so `det` is 0 | Base point `[e₁]`, Borel B of dimension 2 | Open B-orbit is 𝔸¹ of dimension 1, stabilizer of dimension 1 (a torus). Fibre image `(𝔤/𝔟)^* ≅ 𝔫 = {[[0,t],[0,0]]}`, `det = 0`. | holds; the negative control separates trivial from nontrivial stabilizer | none |
| §6.1 Check: second factor of `O_τ` is `−O_σ`; momentum equation `ξ|_𝔥 + η = 0` | M = G × H, S = diag H, τ = π ⊗ σ̄ | Conjugating a character `e^{⟨ξ,x⟩}`, ξ imaginary, gives `e^{⟨−ξ,x⟩}`. `𝔰^⊥ = {(ξ,η) : ξ(y)+η(y) = 0}`, the stated equation. | holds | none |
| §6.2 route: disintegration along the momentum map, narrow symbol of mass `h^{dim S}` | Exponent bookkeeping | `δ + (1−δ′) < 1` iff `δ < δ′`. `h^{dim S} · h^{−d_M} = 1` when `d_M = dim S`, as the statement says. | consistent | none |
| Layer 6 example: SO(3) ⊃ SO(2), spin l, `h = 1/(l+1/2)`, circle of latitude `m h` | l = 0, 1; m = ±l | Orbit radius `l + 1/2`, rescaled to 1. Heights `m h`: l = 0 gives 0; l = 1 gives 0, ±2/3; always `|m h| ≤ l/(l+1/2) < 1`. Height is the momentum map of the axial rotation. | holds | none |
| Supplier contract: the source's form under `ξ = iν` is HamiltonianReduction R2's `ν([x,y])` | Substitution | `[x,y]ξ / i = iν([x,y]) / i = ν([x,y])`, equal to `ω_ν(ξ_O, η_O) = ν([ξ,η])` as R2.2 states it at this head. | agrees, sign included | none |
| Scope sentence: momentum maps, the KKS form and reduction from HamiltonianReduction R1–R3; Liouville measure from ConvexityToric T4 | Headings at this head | R1 "smooth actions, momentum maps and equivariance", R2.2 "The Kirillov–Kostant–Souriau form and the orbit momentum map", R3 "regular reduction and its universal property", ConvexityToric Layer 4 "Liouville and Duistermaat–Heckman". | citations resolve; terminology matches the supplier at this head | none |

- Source locators checked against the text: 0 (the two locators in the changed passages, NV21 Lemma 14.6 and Lemma 19.5 with (19.18)–(19.23), are unchanged by the diff; see Not verifiable). None of the fifteen sampled targets lies in a changed or affected passage.
- Library declarations opened: 0 new; the diff touches no library name. `Suggested.lean` is byte-identical to the merge base and contains no occurrence of "moment".
- Cross-roadmap citations resolved: 4 (HamiltonianReduction R1, R2, R3; ConvexityToric T4), each at this head.
- Residual uses of "moment" in the README: lines 234 and 249 (moment bounds of a function), 809 (the moments `⟨x^j e, e⟩`), 964 (moments of the narrow symbol). All four are moments of functions, correctly left alone; no symplectic use remains.
- Record of the roadmap: 0 headings, 0 layers, 0 items removed or retitled between the merge base and the head.
- Dependency check: `depcheck: 51 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` from the repository root: seven `declaration uses sorry` warnings and nothing else; one `import Mathlib`, no `set_option`. The one-tactic probe and the `#check` comparison were not rerun, since the Lean file is unchanged.
- Pull request text: the title and the description agree with this folder's change (a pure rename, lines not rewrapped, "momentum equation" among the derived terms, the moment bounds `∫ |x|^r |a^∨|` left unchanged, no Lean change here).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, ExceptionalThetaCorrespondencesForG2; nothing shared (none of the three mentions coadjoint orbits, momentum maps or the microlocal calculus, and the change adds no object). The two open pull requests that conflict with this one do so in files of other folders, not in this one.

Source independence: changed passages only; 7 passages compared with 0 sources, each differing from the accepted text on `main` by the one word "momentum"; largest share nv21, about 120 locators in the README; the arrangement was not compared (the diff adds, removes and reorders no layer); the nv21 text could not be read on this machine.

Research link: the roadmap formalizes the microlocal calculus on unitary representations and the asymptotic formula for averaged Gan–Gross–Prasad periods of Nelson and Venkatesh (2021, Acta Mathematica 226), resting on Rossmann's character formula (1978); from the README's summary and its references.

## Not verifiable

- NV21 Lemma 14.6 (pp. 99–100) and Lemma 19.5 with (19.18)–(19.23) (pp. 129–131), the locators inside two changed paragraphs: the operator's copy of nv21 is present as a PDF, but its text extraction is empty (no PDF text extractor on this machine) and the pages could not be rendered. The diff alters neither locator nor the statements they support.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the completed roadmap AnalyticToricGeometry; that file is a roadmap README under the completed folder, the edit is the same one-word rename, and the description names it, but the check counts only active roadmap folders as the pull request's own.

## Source issues

- none

## For the human reviewers

- **Scope of the change.** The pull request also edits `Completed/AnalyticToricGeometry/README.md` (one line, "symplectic moment maps" to "symplectic momentum maps"); the description names it. No review of an active folder covers that file.
- **Not tested.** nv21 holds the largest share of the README's locators (about 120). Its text could not be opened here, so the wording of the two changed paragraphs that cite it was compared only with the accepted text on `main`.
- **Terminology.** Whether the project adopts "momentum map" tree-wide while the Tau Ceti declarations keep `moment` in their names (the description says so) is a naming decision; this folder's Lean file names no such declaration.
