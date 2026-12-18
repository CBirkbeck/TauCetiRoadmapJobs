# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 8f5d515)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review (0 changed lines), which had no finding, and nothing it left open needed repair. This round read the pull request's title and description against this head: every sentence about this roadmap agrees with it (a new roadmap; left-integral conventions; the Hopf trace criterion stated with both semisimplicity and convolution-dual cosemisimplicity; no pin changed). No small correction and no format note; two points are left for a human, as before.

## Previous findings

The previous review, of `840b998`, had no finding, no small correction and no format note; the six points of the review before it (C01–C04, N01, N02) were recorded there as repaired and the passages are unchanged at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3; cited by the description's "left-integral conventions") | `k[C_3]`, characteristic 3 and 2 | `Λ=1+g+g²`, `ε(Λ)=3`. Char 3: `ε(Λ)=0`, `Λ²=3Λ=0`, `kΛ` a nilpotent ideal, not semisimple. Char 2: `ε(Λ)=1≠0`, semisimple by Maschke | both sides agree in each case | none |
| Check of §1.2 (Taft algebra, `g³=1`, `x³=0`, `gx=q xg`) | `Λ=(1+g+g²)x²` | `gΛ=Λ=ε(g)Λ`; `xΛ=(1+q⁻¹g+q⁻²g²)x³=0=ε(x)Λ`; `x²g=q⁻²gx²=q gx²`, so `Λg=qΛ` | left integral with `α(g)=q`, as stated | none |
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2; the description's "both semisimplicity and convolution-dual cosemisimplicity") | `k[C_2]`, characteristic 0 and 2 | `S²=id`, trace `2`. Char 0: `2≠0`; `k[C_2]≅k×k` and dual `k×k` semisimple. Char 2: trace `0`, hypothesis fails, no conclusion claimed (`k[C_2]` not semisimple) | true; conclusion is the conjunction the description names | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `840b998`.

No changed section cites another roadmap, so the table of supplier citations of the previous review stands; its cited sections were resolved again at this head (below).

- Pull request text: title and 9 sentences of the description that bear on this folder read against the head and the folder's change (new roadmap, 196 added lines, 26 headings, 2 Lean declarations, none removed); none contradicted, no unstated removal, renumbering or dropped supplier.
- Cross-roadmap citations resolved again: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2 (§0.6 is added by this pull request in that folder); TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; PivotalSpherical §§6.5–6.7; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3: all headings present.
- Library declarations found at the pin: `TauCeti.doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Module/Injective/Frobenius.lean`); the others as in the previous review.
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates; two `sorry` warnings and nothing else. Elaborated types unchanged: `Field k`, `Ring H`, `HopfAlgebra k H`, `FiniteDimensional k H` all present.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Automatic checks: all passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders; no pin file changed.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.

Source independence: changed passages only: 0 passages changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Not verifiable

- The AMS's own page for the book refused automated reading; its venue was taken from the citation in the AMS Bulletin's review of it.
- Ownership against the open pull request DrinfeldAssociatorsAndQuantization was not checked beyond its name.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

Automatic checks set aside as false positives: a standalone rerun of the checks reported the pull request's other roadmap folders as changes outside this folder and the roadmap as absent from the merge order; the first are the pull request's own folders, each with its own review, and the second is expected for a roadmap not yet inserted.

## Source issues

- **Gap** in EGNO at §7.20 (opening paragraph and Proposition 7.20.1, p. 178): the source assumes a unimodular multitensor category and refers to Definition 6.5.7, which defines unimodularity for finite tensor categories only; it should define the multitensor notion or restrict to tensor categories; affects a stated result.
- **Misprint** in EGNO at Remark 7.18.16, p. 176: the source refers to "Theorem 7.18.15"; it should be Proposition 7.18.15; affects nothing.

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
