# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at c6b93de)

**Verdict:** accepted

**Summary.** Accepted: since the head the previous review read, the folder changed by one line, `core = true` in `metadata.toml`, which is the small correction that review asked for; the README and `Suggested.lean` are unchanged and that review had no finding. The title and the description agree with this head where they bear on this roadmap. No finding, no small correction and no format note; two points are left for a human, as before.

## Previous findings

The previous review, of `158e1d9`, had no finding. Its one small correction is settled:

- C01 — repaired: `metadata.toml` now reads `topic = "math.QA"` followed by `core = true`; the key is right for a roadmap that builds algebra (distinguished objects of finite tensor categories, integrals of quasi-Hopf algebras), and no `core = false` is written.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` (§4.2), cited by the description's sentence on the Hopf trace criterion | Sweedler's algebra `H_4` (basis `1, g, x, gx`; `g² = 1`, `x² = 0`, `xg = −gx`), characteristic ≠ 2 | `S(x) = −gx`, `S(gx) = x`, so `S²` is `1, 1, −1, −1` on the basis: `tr(S²) = 0`. Hypothesis fails; `H_4` is not semisimple (`x` spans a nilpotent ideal with `gx`) | consistent: the criterion does not apply to a non-semisimple example | none |
| `isSemisimpleRing_iff_counit_ne_zero` (§2.3), cited by the description's sentence on left-integral conventions | `H_4`, `Λ = (1+g)x` | `gΛ = (g+1)x = Λ = ε(g)Λ`; `xΛ = x² + xgx = 0 = ε(x)Λ`, so `Λ` is a nonzero left integral; `ε(Λ) = 2·0 = 0`; `H_4` not semisimple | both sides false, the equivalence holds | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `158e1d9`. No section changed, so no table of supplier citations is owed; the cited sections were resolved again (below).

- Change since `158e1d9`: one line, in `metadata.toml`; the diff of `README.md` and `Suggested.lean` is empty. The six `metadata.toml` files the pull request adds all carry `core = true`, as the description says.
- Pull request text: the title and the sentences of the description that bear on this folder read against the head: the list of added roadmaps names it; "now set `core = true`" holds; the left-integral conventions and the trace criterion with both conclusions match §§2.2–2.3, 4.2 and the two declarations; the pins it names (Lean `v4.37.0-rc1`, Tau Ceti `9843f4f`, Mathlib `9a422c5`) are those of the manifest, and the manifest and toolchain do not differ from the base. None contradicted; no unstated removal, renumbering or dropped supplier.
- Cross-roadmap citations resolved again after the merge of main, one heading each: FiniteTensorAndExactModuleCategories §§0.1–0.6, 2.1, 3.1–3.2; TensorMoritaAndCentres §§0.1–0.2, 3.1; QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1; HopfologicalAlgebra §§1.1–1.4; PivotalSpherical §§6.5–6.7; HopfBraidingAndDoubles §§3.1–3.2; ArtinAlgebras §2.3 (27 sections, 7 roadmaps). Of these suppliers' READMEs only PivotalSpherical changed since `158e1d9`, and not in §§6.5–6.7.
- Library declarations found at the new Tau Ceti pin: `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`), `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `TauCeti.doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`).
- Source locators: none new; the seeded sample falls in no changed passage.
- Elaboration: `Suggested.lean` elaborates at this head; two `sorry` warnings and nothing else.
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Supplier-gap check and the other automatic checks: all passed at this head. Changes outside the folder: only the pull request's nine other roadmap folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, PivotalSpherical (no overlap fact changed since the previous review); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, while this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.
- Filed text: none found.

Source independence: changed passages only: 0 passages of prose changed, so none compared; largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the earlier comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015; venue read from the AMS Bulletin review's citation) and Etingof–Nikshych–Ostrik, IMRN 54 (2004), 2915–2933 (arXiv journal reference); neither author list includes the pull request's author; lowest rung uses Hopf integrals already in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The description's reports of the author's own validation runs (counts of controls, builds in another environment, earlier CI results) describe work outside this review and were not rerun; only this roadmap's module was elaborated.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; the README links the arXiv version.

## Source issues

- none

## For the human reviewers

- Credit: the pull request's description carries the contributor's e-mail address and the names of the AI tools used; the README does not. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
