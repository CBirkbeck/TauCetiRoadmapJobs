# Review of FourierTransformPositivityInversionAndClassicalPairs (pull request #7134 at 78f175a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `5cf9e1b`. Accepted: the change removes one sentence of *Scope and ownership* that named ScalarDiffractionAndFourierOptics §4.3, a roadmap that is neither on main nor in an open pull request; no statement, target, citation of a supplier or Lean declaration changes, the bullet it stood in still reads correctly, and nothing else in the folder names that roadmap. One small correction and one format note, both about untouched text and neither blocking; nothing new is left for a human to decide beyond the standing questions on the unread sources.

## C01 — Untouched text (README, *Scope and ownership*, the bullets on the one-dimensional cases, lines 577 and 594): "cited there" points at sections that do not cite the modules

The Scope bullets say of Tau Ceti's transform of the upper half-plane Poisson kernel that it is "the case `n = 1` of `fourier_poissonKernel`, which is cited there, not reproved", and the same of the entire extension on `ℝ` for 3.3. A reader who follows "there" to 2.2 or 3.3 finds neither module: `TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.lean` and `TauCeti/Analysis/Fourier/PaleyWiener.lean` are named only in *Scope and ownership* and under "From Tau Ceti", and the routes of 2.2 and 3.3 prove every dimension at once without using the case `n = 1`.

This pull request did not write these sentences and is not asked to repair them. For a separate pull request: either name the module in one clause of the bullets of 2.2 and 3.3, or reword the two Scope sentences, for instance "which Tau Ceti already has; the route of 2.2 covers every `n` and does not use it".

## N01 — Untouched text (`Suggested.lean`, module docstring, line 29): the line is 138 characters long; break it at 100. Not part of this change.

## Previous findings

The previous review of this folder read another revision of it (pull request #5743 at `2788164`), accepted with no finding. Its two remaining remarks concern text this head carries unchanged from `main`:

- C01 (Scope says "cited there") — not repaired; the sentences are at lines 577 and 594 of the README, untouched by this change: C01 above.
- N01 (line 29 of `Suggested.lean`, 138 characters) — not repaired; untouched: N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, the ball at `n = 2` (the statement the removed sentence referred to) | `‖ξ‖ = 0.5`; `ξ → 0` | radial formula `2π ∫₀¹ J₀(πr) r dr = 0.5692307`; `J₁(2π·0.5)/0.5 = 0.5692307`; limit `J₁(2π·10⁻⁶)/10⁻⁶ = 3.1415927 = π`, the disc's area | agrees; 2.1 unchanged and does not depend on the removed sentence | none |
| Scope bullet on the radial transform, after the removal | Tau Ceti module and SpecialFunctionsMotionGroupsBessel §5.3 opened; `n = 2` | §5.3: `𝓕f(ξ) = 2π‖ξ‖^{1−n/2} ∫₀^∞ φ(r) J_{n/2−1}(2π‖ξ‖r) r^{n/2} dr`; at `n = 2`, `φ = 1_{[0,1]}`: `2π ∫₀¹ J₀ r dr`, as used in 2.1's route | bullet true as it stands | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (the changed bullet) | SpecialFunctionsMotionGroupsBessel §5.3 | yes (main) | yes | "The Fourier transform of radial functions on `ℝⁿ`", for `n ≥ 1`, `∫₀^∞ ‖φ(r)‖ r^{n−1} dr < ∞`, `ξ ≠ 0` |

- Source locators checked against the text: 0; the change adds, alters and removes no locator, and no target of the seeded sample (1.1–4.2) lies in changed or affected text.
- Library declarations opened at the pin: `TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Fourier.lean` (`fourier_radial_eq_integral_besselZonal`, `fourier_radial_finrank`, `fourier_radial`), the module the changed bullet names.
- Cross-roadmap citations resolved: 1 in the changed bullet (table). The removed citation: ScalarDiffractionAndFourierOptics is on neither main nor any open roadmap pull request (searched by name), so the removal deletes a pointer to nothing; no other line of the folder, and no README under `TauCetiRoadmap/`, names it at this head.
- Record against the merge base: 4 layers, none removed, retitled or added; 0 headings and 0 Lean declarations removed or added; the removed sentence was commentary in *Not owned here*, not a layer item.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and no other warning or error; the file is unchanged, so the elaborated types stand as compared in the earlier reviews.
- Dependency check output: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The other nine folders the pull request changes are its own and have reviews of their own; nothing else changes.
- Pull request text against this head: the row for this roadmap ("the sentence on ScalarDiffractionAndFourierOptics §4.3 (disc indicator) is removed") is exactly the diff; "none was a supplier, a *Needs:* entry or a Lean declaration" and "No Lean file changes" hold for this folder.

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, FourierCosineSineAndHankelTransforms, HilbertTransformOnTheLine (main) for what they take from or share with this roadmap; nothing shared. The first two consume §§1.1, 1.3, 2.1, 2.2, 3.3 by citation; the third does not cite it. The open roadmaps of the vocabulary list were not re-read: the change adds no object that one of them could own.

Source independence: changed passages only; 0 passages compared with 0 sources (the change adds no text); largest share Grafakos, 15 of 27 locators, as counted in the previous review; contents not compared (no layer added, removed or reordered).

Research link: 2.2 supplies the Poisson-kernel transform used in the Fefferman–Stein maximal-function equivalences of RealVariableHarmonicAnalysis §3.1, and 1.2 the integrability step in the characterisation of integrable positive definite functions in ScatteredDataKernelInterpolation §1.2; rests on the README's Downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more; the headline targets are cited to Grafakos (Springer GTM 249, 2014), Stein–Shakarchi (Princeton University Press, 2003), Serov (Springer, 2017), Oberhettinger (Springer, 1990), venues as the README's References give them, not opened.

## Not verifiable

- The locators of the seeded sample (1.1–4.2; Grafakos, Stein–Shakarchi, Serov, Oberhettinger): none lies in changed or affected text, and no legal copy of the four books was readable in the earlier reviews; not re-checked.
- That the pull request of ScalarDiffractionAndFourierOptics is closed, as the description says: only that the roadmap is absent from main and from the open roadmap pull requests was checked.

## Source issues

- none

## For the human reviewers

- Not tested: Grafakos has the largest share of the locators (15 of 27); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it. This change adds no text.
