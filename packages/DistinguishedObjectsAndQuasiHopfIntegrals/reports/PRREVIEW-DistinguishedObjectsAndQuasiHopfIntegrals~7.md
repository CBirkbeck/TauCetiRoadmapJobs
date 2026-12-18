# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review (0 changed lines), which had no finding, so there was nothing to repair. This round read the pull request's title and description as they stand now, including the new closing section on the arithmetic and braided-cover repairs, against this head: every sentence that bears on this roadmap agrees with it, and the two README files that section names are the only files changed since `8f5d515`. No small correction and no format note; two points are left for a human, as before.

## Previous findings

The previous review, of `8f5d515`, had no finding, no small correction and no format note; the folder is byte-identical at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2; the description's "Hopf trace criterion through both semisimplicity and convolution-dual cosemisimplicity") | Sweedler's `H₄` (`g²=1`, `x²=0`, `xg=−gx`), char ≠ 2, basis `1,g,x,gx` | `S(x)=−gx`, `S(gx)=x`, so `S²=diag(1,1,−1,−1)`, trace `0`. Hypothesis fails; `H₄` is not semisimple; nothing claimed | consistent; conclusion is the conjunction the description names | none |
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3; the description's "left-integral conventions") | `H₄` with `Λ=(1+g)x`; `k[C_2]`, char 0 | `H₄`: `gΛ=Λ`, `xΛ=(1−g)x²=0`, `ε(Λ)=0`, `Λ²=0`: not semisimple. `k[C_2]`: `Λ=1+g`, `ε(Λ)=2≠0`, `k×k` semisimple | both sides agree in each case | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `8f5d515`.

No section of this folder changed, so the table of supplier citations of the earlier reviews stands; the cited sections were resolved again at this head (below).

- Pull request text: the title and the 10 sentences of the description that bear on this folder (a new roadmap among those added; left-integral and coproduct conventions; the trace criterion with both conclusions; no pin changed; "Only these two README files changed in this follow-up") read against the head and the folder's change (196 added lines, 26 headings, 2 Lean declarations, none removed). None contradicted; no unstated removal, renumbering or dropped supplier.
- Change since `8f5d515`: `TauCetiRoadmap/FusionArithmeticAndLifting/README.md` (two lines) and `TauCetiRoadmap/PivotalSpherical/README.md` (§6.8's braided paragraph, its needs line, the Layer 6 Dependencies, one reference entry). PivotalSpherical §§6.5–6.7, which this roadmap cites, are untouched and keep their headings; §6.8 is not cited here.
- Cross-roadmap citations resolved again, headings present: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2; TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; PivotalSpherical §§6.5–6.7; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3 (16 section groups, 7 roadmaps).
- Library declarations found at the pin: `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`), `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`).
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates; two `sorry` warnings and nothing else. Elaborated types unchanged: `Field k`, `Ring H`, `HopfAlgebra k H`, `FiniteDimensional k H` present in both.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.

Source independence: changed passages only: 0 passages changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Not verifiable

- The description's reports of the author's own validation runs (counts of controls, earlier CI results) describe work outside the repository and were not checked.
- The description is quoted to this review up to a cut; anything after its last quoted section was not read.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

## Source issues

- none

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
