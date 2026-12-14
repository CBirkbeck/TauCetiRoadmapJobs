# Review of HyperellipticCurves (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `1fc077c`. Accepted, with no finding, no small correction and no format note: the 41 lines are the generated `STATUS.md` and `PROGRESS.md`, which arrived through the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to the folder is still the one clause of 3.4 that cites EllipticCurves §4.5b.2, which exists at this head and states the patching 3.4 takes as its model. Nothing is left for a human to decide.

## Previous findings

- The previous review (at `1fc077c`) had no finding, small correction or format note. Since the head it read, the folder's `README.md` and `Suggested.lean` are unchanged; EllipticCurves, the one roadmap the changed clause cites, also changed only in its generated status files.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4, the clause this pull request changes (line 915) | EllipticCurves §4.5b.2 | yes, at this head (line 1651): "Patching local minimal changes of variables" | yes: a principal defect ideal gives the global scale `u`, finite approximation one global `(r, s, t)` | Cited as the model of the argument; 3.4's own input over a PID is Mathlib's Chinese remainder theorem, in its *Needs:* |
| 3.4, *Needs:* (line 944, unchanged) | EllipticCurves Layers 4.5a–4.5b | yes (§§4.5a.x, 4.5b.1–4.5b.6 at this head) | yes: global minimality, defect ideal, patching | A layer citation reaches the sections |

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 3.4: a global minimal model exists over a PID by patching, as EllipticCurves §4.5b.2 does | `ℤ`, `y² = x³ − 5⁴x` | `Δ = −64·(−625)³ = 2⁶·5¹²`; `M = diag(25, 1)`, `e = 125`: factor `5⁻³⁶⁺²⁴ = 5⁻¹²`; `Δ' = 64`, `v₂ = 6 < 12` | Holds |
| 1.5 (line 525), which the regenerated status text reports as realised: `Δ(W_{t,n}) = D^{2(2g+1)} Δ(W)` | `g = 1`, `W: y² = x³ − x`, `(t, n) = (0, −3)`, `D = 12` | `Δ(W) = 2⁻⁸·4⁶·4 = 64`. Twist `y² = 12(x³ − x)`: `Δ = 12⁶·64 = 191102976`. Independently `x = X/12, y = Y/12` gives `Y² = X³ − 144X`, `Δ = 64·144³ = 191102976`, law factor `e⁻¹²det(M)¹² = 12¹²·12⁻¹² = 1` | Agree |
| 1.5, exponent in general | scaling `4f + h²` by `D`; `g = 2` | the discriminant of a degree-`2g+2` form has degree `2(2g+2) − 2 = 4g + 2` in its coefficients: `D¹⁰` for `g = 2`, equal to `D^{2(2g+1)}` | Agree |
| 1.2, completing the square (named in the status text as open): `(1, 1/2, −h/2) • W` has discriminant `2^{4(2g+1)} Δ(W)` | transformation law `e^{−4(2g+1)} det(M)^{(2g+1)(2g+2)}` at `e = 1/2`, `M = 1` | `(1/2)^{−4(2g+1)} = 2^{4(2g+1)}`; `g = 1`: `2¹²`, as for `u = 1/2` on a Weierstrass curve (`u⁻¹²`) | Agree |

The rows for the untouched statements stand as in the previous review, of `1fc077c`.

- Change since `1fc077c`, recomputed: `PROGRESS.md` (+7) and `STATUS.md` (17 lines replaced), both generated and equal to `main`'s; against `main` the folder differs in one line of `README.md`. No layer, heading or Lean declaration is removed, added or renamed.
- Source locators checked against the text: 0 in this round (no source-bearing passage changed; the seeded sample does not fall in the changed text).
- Library at the pins: the pinned Tau Ceti (`f98bd9c`) has `TauCeti/AlgebraicGeometry/HyperellipticCurve/` with `Model.lean`, `CoordChange.lean`, `Point.lean`, `FrobeniusMoments.lean` and no quadratic-twist file; the twist declarations the status text links are newer than the pin, so no README item is to be given a declaration name at this pin.
- Cross-roadmap citations resolved: the 6 citations of EllipticCurves in the README (lines 322, 882, 915, 944, 1130, 2565); every cited layer or section exists at this head.
- Dependency check, my run: `depcheck: 24 roadmaps, 109 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; I did not run the whole gate again. Changes outside the pull request's own roadmap folders: none (the diff against `main` restricted to everything else is empty).
- Elaboration of `TauCetiRoadmap/HyperellipticCurves/Suggested.lean` with `lake env lean`: 16 `declaration uses sorry` warnings and nothing else.
- Title and description: no sentence names this roadmap beyond the generated list; its change falls under the sentence that citations naming a single section's object now name that section. Nothing is contradicted or left unstated for this folder.

Overlap check: read CurvesOverFiniteFields, CyclicCoverDescent, CanonicalModelsAndGonality (as in the previous review; the list by results is empty) and EllipticCurves §4.5b.2. EllipticCurves owns the patching for Weierstrass curves over `𝓞_K`; 3.4 owns it for `𝒢_g` over a PID and cites it. Nothing shared. #5417, the other open pull request changing this folder, is reported to merge cleanly with this one.

Source independence: changed passages only; the lines changed since `1fc077c` are generated status text with no source locator, and the pull request's one changed clause is a pointer of a few words, compared with 2 texts in the previous review (Liu, arXiv:2109.07318v3, p. 5; EllipticCurves §4.5b.2), none shared. Largest share as counted earlier, not recounted: DDMM (arXiv:1808.02936v2), about 27 of about 229 locator lines. The arrangement was not compared: no layer is added, removed or reordered.

Research link: Layers 2–5 hold the genus-two theory behind the LMFDB's genus-2 data: Igusa's invariants (Igusa 1960), Liu's minimal models and conductor (1993–1994) and global Weierstrass equations (arXiv 2021, v3 2022), the cluster pictures of Dokchitser–Dokchitser–Maistret–Morgan (2018), and 2-descent after Poonen–Schaefer (1997). Rests on the README's summary and References.

## Not verifiable

- The seeded sample (0.1, 0.5, 1.1, 1.2, 1.5, 2.4, 2.5, 2.6, 3.4, 4.2, 4.6, 4.8, 4.11, 5.2, 5.5): none of its source locators falls in the changed text, so this re-review did not read them against their sources; 1.2, 1.5 and 3.4 were recomputed as in the table.
- The description's tree-wide counts from its sectioning script: they concern the whole tree, not this folder.
- The head of #5417: not available to this review; its clean merge is taken from the computed overlap.
- The pull request's head on GitHub has moved past `279a23c` since this review started; this report reads `279a23c` only.

## Source issues

- none

## For the human reviewers

- none
