# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`c6b93de`), and that review had no finding. This round read the pull request's title and description against this head: the sentences that bear on this roadmap hold, and the new section on the repairs at `c41f2cf` describes the three files that changed (two of BraidedFusionAndModularData and the fingerprint record) correctly. No finding, no small correction and no format note; two points are left for a human, as before.

## Previous findings

The previous review, of `c6b93de`, had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2), cited by the description's sentence on the Hopf trace criterion | `k[C_2]` in characteristic 2; `k[C_3]` in characteristic ≠ 3 | `S(g) = g⁻¹`, so `S² = id` and `tr(S²) = dim`: `2 = 0` in char 2, hypothesis fails, `k[C_2]` not semisimple (`(1+g)² = 0`). `3 ≠ 0`: `k[C_3]` and its dual `k^{C_3}` both semisimple | consistent in both instances | none |
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3), cited by the description's sentence on left-integral conventions | `k[C_2]`, `Λ = 1+g`, characteristic 2 and characteristic ≠ 2 | `gΛ = Λ = ε(g)Λ`, a nonzero left integral; `ε(Λ) = 2`. Char 2: `ε(Λ) = 0`, `Λ² = 2Λ = 0`, not semisimple. Char ≠ 2: `ε(Λ) ≠ 0`, semisimple (Maschke) | both sides agree in each characteristic; matches the Check of §2.3 | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `c6b93de`. No section changed, so no table of supplier citations is owed; the cited sections were resolved again (below).

- Change since `c6b93de`: none in this folder. Outside it, `TauCetiRoadmap/BraidedFusionAndModularData/README.md`, its `Suggested.lean` and the pull request's fingerprint-change record changed; this roadmap cites nothing of BraidedFusionAndModularData.
- Pull request text, read against this head. For this folder: the list of added roadmaps names it; "the six new algebra roadmaps … now set `core = true`" holds (all six added `metadata.toml` files carry the key); "retain left-integral/coproduct conventions and state the Hopf trace criterion through both semisimplicity and convolution-dual cosemisimplicity" matches §§2.2–2.3, 4.2 and the two declarations; "seven Suggested modules this pull request adds or changes" is the count of the diff against the base; the pins named (Lean `v4.37.0-rc1`, Tau Ceti `9843f4f`, Mathlib `9a422c5`) are those of the manifest. For the section on `c41f2cf`: "Only three files changed against `c6b93de`" holds; `GeneralField.twist_pow_eq_one` is declared for `tMatrix k C` with no added hypothesis and the block header reads "§§3.3 and 4.1" and "nine"; §0.3's `*Needs:*` names BasedRingsAndFusionGradings §§3.2 and 3.4; the Conventions line writes `L²(X)=ᘁ(ᘁX)`. None contradicted; no removal, renumbering or dropped supplier of this roadmap is left unstated (the pull request adds the roadmap whole). The quoted description shows no generated summary block.
- Cross-roadmap citations resolved again, one heading each: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2 and PivotalSpherical §§6.5–6.7 (at this head, both revised by this pull request and unchanged since `c6b93de`); TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3 (on main): 27 sections, 7 roadmaps, all found.
- Library declarations found at the pin: `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`), `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `TauCeti.doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`).
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates at this head; two `sorry` warnings and nothing else.
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The supplier-gap check and the other automatic checks passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.
- Filed text: none found.

Source independence: changed passages only: 0 passages of prose changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The description's reports of the author's own validation runs (counts of controls, builds in another environment, the repository's scripts, earlier CI results) describe work outside this review and were not rerun; only this roadmap's module was elaborated.
- The description is longer than the part quoted for this review; what follows the cut was not read.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

## Source issues

- none

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
