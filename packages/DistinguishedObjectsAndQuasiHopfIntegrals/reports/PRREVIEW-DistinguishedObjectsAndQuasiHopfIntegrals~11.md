# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at b49b31c)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`c41f2cf`), and that review had no finding. This round read the pull request's title and description against this head: the new section on the integration with main describes the change correctly, and the sentences that bear on this roadmap still hold. No finding, no small correction and no format note; two points are left for a human, as before.

## Previous findings

The previous review, of `c41f2cf`, had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3), cited by the description's sentence on left-integral conventions | `k[C_3]`, `Λ = 1+g+g²`, characteristic 3 and characteristic ≠ 3 | `gΛ = Λ = ε(g)Λ`, nonzero left integral; `ε(Λ) = 3`. Char 3: `ε(Λ) = 0`, `Λ² = 3Λ = 0`, central nilpotent, not semisimple. Char ≠ 3: `ε(Λ) ≠ 0`, semisimple | both sides agree in each characteristic | none |
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2), cited by the description's sentence on the Hopf trace criterion | Sweedler's `H₄` (basis `1, g, x, gx`), characteristic ≠ 2 | `S²` fixes `1, g` and sends `x ↦ −x`, `gx ↦ −gx`: `tr(S²) = 1+1−1−1 = 0`; hypothesis fails; `H₄` is not semisimple (`x² = 0`, `Hx` nilpotent ideal) | consistent: no instance with nonzero trace and a non-semisimple algebra | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `c41f2cf`. No section changed, so no table of supplier citations is owed; the cited sections were resolved again (below).

- Change since `c41f2cf`: none in this folder (README.md, Suggested.lean and metadata.toml identical). The branch merged main at `c6754b4`; in the pull request's other folders only the BraidedFusionAndModularData README and `Suggested.lean` and the fingerprint-change record changed by its own work, the rest being progress and status reports that came from main. This roadmap cites nothing of BraidedFusionAndModularData.
- Pull request text, read against this head. Title: holds (the pull request adds six roadmaps, this one among them, and extends four). New section on `b49b31c`: the merge base with main is `c6754b4`; BraidedFusionAndModularData has §1.5 under the title quoted, and the `*Needs:*` line of its §4.6 names §1.5; its `Suggested.lean` has the `Invertible`, `GeneralField` and `CategoricalCharacters` namespaces apart; the fingerprint record has one `[[roadmap]]` entry (`editorial`, 18 sections) and 28 `[[section]]` entries, two of them `strengthened`; "the other nine folders' files are unchanged since `c41f2cf`" holds for this folder. Earlier sections, for this folder: the list of added roadmaps names it; `core = true` is set; "retain left-integral/coproduct conventions and state the Hopf trace criterion through both semisimplicity and convolution-dual cosemisimplicity" matches §§2.2–2.3, 4.2 and the two declarations. Nothing contradicted; no removal, renumbering or dropped supplier of this roadmap is left unstated (the pull request adds the roadmap whole). The quoted description shows no generated summary block.
- Cross-roadmap citations resolved again by heading: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2 and PivotalSpherical §§6.5–6.7 (at this head); TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3: 27 sections, 7 roadmaps, all found.
- Library declarations: `TauCeti.leftIntegral` reopened at the pin (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`); the elaborated types of both declarations compared with §§2.3 and 4.2 (all binders explicit, none lost).
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates at this head; two `sorry` warnings and nothing else. Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The supplier-gap check and the other automatic checks passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.
- Filed text: none found.

Source independence: changed passages only: 0 passages of prose changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The description's reports of CI results and of the author's own validation runs describe work outside this review and were not rerun; only this roadmap's module was elaborated.
- The description is longer than the part quoted for this review; what follows the cut was not read.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

## Source issues

- none

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
