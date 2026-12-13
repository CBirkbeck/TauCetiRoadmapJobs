# Review of RandomMatrices (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `ea59dc2`. Both changed lines arrive with the merge of main into the branch: the *Needs:* lines of §1.3 and §2.6 now cite the Hermitian dilation and its perturbation identity as SpectralSubspacePerturbation §D.6 and §D.13, and those sections exist under these ids and state what the two sections use. The pull request's own change to this folder is line for line what the previous review read, and the description now states the `Suggested.lean` addition, so the earlier small correction is repaired. There is no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review (of `ea59dc2`) raised no finding; its one small correction is accounted for here.

- C01 — repaired: the RandomMatrices bullet of the description now reads "`Suggested.lean` states the density as `ginibreComplex_eigenvalue_density`, with the locator Khoruzhenko–Sommers (18.2.3), which gains a reference entry"; the "second commit" sentence is gone.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3 *Needs:* (Hermitian dilation, SpectralSubspacePerturbation §D.6) | `A = (a) : ℂ → ℂ`; `A = 0`; `A : E → F` with `dim E ≠ dim F` | `D(A) = [[0, ā],[a, 0]]`, eigenvalues `±|a|`, the singular value with both signs; `A = 0` gives `D = 0`; §D.6 is stated for any finite-dimensional `E`, `F` | §D.6 covers the rectangular case §1.3 uses | none |
| §2.6 *Needs:* (rectangular Bernstein through §D.6 and §D.13) | `A = (a)`, `Â = (b)`; `Â = A` | `‖D(Â) − D(A)‖ = ‖[[0, conj(b−a)],[b−a, 0]]‖ = |b − a| = ‖Â − A‖`; equal maps give `0 = 0` | §D.13 states the norm identity the dilation argument needs | none |
| §5.4 / `ginibreComplex_eigenvalue_density` (the pull request's own change) | diff of the folder against main at `ea59dc2` and at this head | README 27 lines, `Suggested.lean` 21 lines at both heads | unchanged since the previous review | none |

The rows for the untouched statements stand as in the previous review, of `ea59dc2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | SpectralSubspacePerturbation §D.6 | yes, `TauCetiRoadmap/OperatorTheory/SpectralSubspacePerturbation/README.md`, heading "D.6 The Hermitian dilation" | yes: `D(A) = [[0, A†],[A, 0]]` on `E ⊕ F` for `A : E → F` finite-dimensional, symmetric | on main; names `LinearMap.hermitianDilation` |
| 2.6 | SpectralSubspacePerturbation §D.6 | yes, same heading | yes | on main |
| 2.6 | SpectralSubspacePerturbation §D.13 | yes, heading "D.13 The Hermitian-dilation perturbation identity" | yes: `‖D(Â) − D(A)‖ = ‖Â − A‖` in operator norm | on main; names `LinearMap.norm_toContinuousLinearMap_hermitianDilation_sub` |

- Source locators checked against the text: 0; the change touches no source locator. Seeded sample: the change falls in §1.3 and §2.6, where it alters only the supplier ids of the *Needs:* lines; no sampled statement or locator changed.
- Cross-roadmap citations resolved: 3 (the table above). The older spelling `SSP-D06`, `SSP-D13` that the prose of §1.3, §2.6 and the supplier contracts keeps is mapped to §D.6, §D.13 by SpectralSubspacePerturbation's own list of consumers, so both spellings resolve.
- Library declarations opened: none new; the change touches no Lean statement.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no heading removed or added; one Lean declaration added (as in the previous reviews), none removed.
- Overlap facts: no cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none; the one other open pull request that changes this roadmap merges cleanly with this one.
- Automatic checks at this head: the worker's all pass. Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: exit 0, 19 `declaration uses sorry` warnings and nothing else, as at `ea59dc2`.
- Pull request text: the title and the RandomMatrices bullet agree with the head; against main the pull request changes nothing outside its own seven roadmap folders and this one.

Overlap check: read FreeProbability, DysonBrownianMotion, MathematicalStatisticsHighDimensional; nothing shared with the changed passages. The Hermitian dilation is owned by SpectralSubspacePerturbation (§D.6, §D.13) and cited here. With CoulombAndRieszGases (same pull request): RandomMatrices owns the Ginibre eigenvalue density (§5.4); CoulombAndRieszGases cites it.

Source independence: changed passages only; the 2 changed lines alter supplier section ids and carry no prose from a source, so 0 passages were compared with 0 sources; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws as in Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010); the §5.4 density is Ginibre's (1965), used by Serfaty's Coulomb-gas theory. Rests on the README's sources and the texts read in the previous reviews.

## Not verifiable

- The printed Oxford Handbook chapter: not opened (paywalled); (18.2.3) was read, in an earlier review, in arXiv:0911.5645v1, which the reference entry names.
- Ginibre (1965), the original source of the density: not opened; the formula was computed and read in Khoruzhenko–Sommers in an earlier review.

## Source issues

- none

## For the human reviewers

- none
