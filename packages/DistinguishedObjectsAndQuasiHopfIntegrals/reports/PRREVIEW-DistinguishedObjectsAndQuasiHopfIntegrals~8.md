# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: the folder is byte-identical to the head the previous review read (0 changed lines), and that review had no finding, so there was nothing to repair. This round read the title and the description as they stand after the integration with main: every sentence that bears on this roadmap agrees with the head, and the pins, the count of Suggested modules and the 42 classified fingerprint changes it reports were confirmed. One small correction (the `core` key of `metadata.toml`) and no format note, none blocking; two points are left for a human, as before.

## C01 — `metadata.toml` does not say that the roadmap is core

A roadmap in a core area that omits the key is passed over by workers that choose a roadmap for themselves, so this one would get no work unless someone is pointed at it. The file holds the single line `topic = "math.QA"`. What the roadmap builds is algebra (distinguished objects of finite tensor categories, integrals of quasi-Hopf algebras, Radford duality), and each of its suppliers on main with a `metadata.toml` carries the key: FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, QuasiHopfAlgebrasAndTwists, PivotalSpherical, HopfBraidingAndDoubles (all `math.QA`) and HopfologicalAlgebra. Add the line `core = true` after the topic.

## Previous findings

The previous review, of `831061e`, had no finding, no small correction and no format note; the folder is unchanged at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2; the description's "Hopf trace criterion through both semisimplicity and convolution-dual cosemisimplicity") | `k[C_2]` in characteristic 2 and in characteristic ≠ 2 | `S = id`, so `tr(S²) = 2`. Char 2: `tr = 0`, hypothesis fails, `k[C_2] ≅ k[x]/(x²)` not semisimple. Char ≠ 2: `tr = 2 ≠ 0`; `k[C_2] ≅ k×k` and the dual `k^{C_2} ≅ k×k` both semisimple | consistent; no characteristic hypothesis is needed, as the docstring says | none |
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3; the description's "left-integral conventions") | `k[C_2]`, `Λ = 1+g`, characteristic 2 and ≠ 2 | `gΛ = Λ`. Char 2: `ε(Λ) = 0`, `Λ² = 2Λ = 0`, not semisimple. Char ≠ 2: `ε(Λ) = 2 ≠ 0`, semisimple | both sides agree in each case | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `831061e`.

No section of this folder changed, so the table of supplier citations of the earlier reviews stands; the cited sections were resolved again at this head (below).

- Pull request text: the title and the sentences of the description that bear on this folder read against the head and the folder's change against the base (a roadmap the pull request adds; 196 added lines, 26 headings, 2 Lean declarations, none removed): the list of added roadmaps names it; "left-integral/coproduct conventions" and the trace criterion with both conclusions match §§2.2–2.3, 4.2 and the two declarations; "No roadmap text of this branch changed in the merge" holds for this folder (empty diff from `831061e`); "No dependency pins change" holds (no diff of the manifest or toolchain against the base). None contradicted; no unstated removal, renumbering or dropped supplier.
- Description's facts confirmed at the head: Lean `v4.37.0-rc1`, Tau Ceti `f98bd9c`, Mathlib `9a422c5` in the manifest; seven Suggested modules added or changed by the pull request; 42 fingerprint changes classified (40 editorial, 2 strengthened), none of them of a unit of this folder.
- Cross-roadmap citations resolved again after the merge of main, one heading each: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2; TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; PivotalSpherical §§6.5–6.7; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3 (27 sections, 7 roadmaps).
- Library declarations found at the pin: `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`), `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `TauCeti.doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`).
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates; two `sorry` warnings and nothing else. Elaborated types unchanged: `Field k`, `Ring H`, `HopfAlgebra k H`, `FiniteDimensional k H` present in both.
- Dependency check: `depcheck: 167 roadmaps, 1133 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Automatic checks: all passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders and its fingerprint-change record.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.
- Filed text: none found.

Source independence: changed passages only: 0 passages changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The description's reports of the author's own validation runs (counts of controls, the 19,984-job build, earlier CI results) describe work outside this review and were not rerun; only this roadmap's module was elaborated.
- The description is quoted to this review up to a cut; anything after its last quoted section was not read.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

## Source issues

- none

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
