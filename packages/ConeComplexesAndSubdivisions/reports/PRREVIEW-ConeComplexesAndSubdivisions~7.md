# Review of ConeComplexesAndSubdivisions (pull request #9040 at 11dfe34)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d2650db` (0 lines), and this round read the pull request's title and description against the folder's change, the one added section §2.5 (stacky fans). Accepted: there is no finding. There are two small corrections, both on the description (it does not name the section it adds to this roadmap, and its validation line counts no path outside the new roadmap's folder), and the four format notes of the previous review, which still hold; none blocks. Nothing is left for a human to decide.

## C01 — The description does not say which section it adds to this roadmap

A reader who follows ConeComplexesAndSubdivisions learns from the description only that it gains "new sections at the end of a layer", and has to open the diff to see what its roadmap now states. The change is one section, §2.5 "Stacky fans", 42 lines at the end of Layer 2 (stacky fans in the strict and non-strict senses of Geraschenko–Satriano, their morphisms, the cokernel criterion, multiplication by ℓ, and the lattice alteration of an injective β with finite cokernel); nothing else in the folder changes. The sentence would be right as: "Supplier addition: `TauCetiRoadmap/ConeComplexesAndSubdivisions` §2.5 Stacky fans (a new section at the end of Layer 2, cited from this roadmap's §§1.1–1.3; nothing else in that folder changes)."

## C02 — The validation line says the diff outside the folder has no path, while the pull request changes this roadmap's README

The description's validation paragraph ends by saying that the diff outside the roadmap's folder has 0 paths, two paragraphs after it declares the supplier addition. A reader takes that sentence to mean that the pull request touches no other roadmap, which matters because a change to another roadmap's folder is allowed only as a declared supplier addition. Against the base the pull request changes four files, one of them `TauCetiRoadmap/ConeComplexesAndSubdivisions/README.md`. The count is right once it says what it leaves out: "outside the folder the diff has 0 paths besides the supplier addition".

## N01 — The new section is not reflected in the README's own lists

References (line 1722) has no entry for Geraschenko–Satriano, whose full citation stands only inside 2.5; an entry in the form the README uses for other sources read as preprints would add "numbering of arXiv:1107.1906v4", the version the locators of 2.5 match. Downstream consumers (line 1539) does not name ToricLogarithmicAndTropicalGeometryDictionary, and From Tau Ceti does not list `TauCeti.Toric.Fan.nsmulHom`, which the needs line of 2.5 cites.

## N02 — In the third bullet of 2.5 (line 458) ℓ is a natural number, while the Conventions and 2.4 directly above use ℓ for a slicing function. Another letter (q, as in `TauCeti.Toric.Fan.nsmulHom`, or m, as in the Checks of 2.5) would avoid the clash.

## N03 — Untouched text: in 2.1 (README line 335), `Fan.ofCone σ_a` is written without the `TauCeti.Toric` namespace that the same declaration carries in 1.4 and in the supplier contracts.

## N04 — Untouched text: 10.4 (README line 1379) has no source locator of its own. One clause saying which parts are Haase–Paffenholz–Piechnik–Santos (as cited in 10.1) and that the form without the intersection property is derived here by the route given would tell a reader what is cited.

## Previous findings

The previous review, of `d2650db`, had no finding (no R01) and no small correction. Its four format notes N01–N04 were checked again at this head: the folder is unchanged, each still holds, and they are written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (roadmap ↔ check) | Result | Change |
|---|---|---|---|---|
| 2.5 definition and strictness, as cited by the changed Summary of ToricLogarithmicAndTropicalGeometryDictionary ("stacky fans `(Σ, β : L → N)`") | ray fan on ℤ with β = ·m, m = 2, 1, 0; β: 1 ↦ (1,1) into ℤ⊕ℤ/2 | ·2: coker ℤ/2, N free, strict; ·1: coker 0, strict; ·0: coker ℤ, not strict; ℤ⊕ℤ/2: kernel of (a,b) ↦ b−a mod 2 is ℤ(1,1), coker ℤ/2, N has 2-torsion, not strict; all as Checks 2 and 3 say | holds | none |

The diff since `d2650db` changes no statement of this folder; the rows for the other statements of 2.5 stand as in the previous review, of `d2650db`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | this roadmap's 1.4 and 2.4 | yes | yes: complex of a fan with its cell lattices; finite-index sublattices compatible on faces | own sections; 2.5 cites no other roadmap; unchanged since `d2650db` |

- Change since `d2650db`: 0 lines in the folder. Outside it, only the Summary of `TauCetiRoadmap/ToricLogarithmicAndTropicalGeometryDictionary/README.md` (7 lines added, 3 removed), which names this roadmap once, "for stacky fans and cone complexes": true of §§1.1, 2.5 and 6.1.
- Cross-roadmap citations resolved: the 13 lines of the consumer's README that cite this roadmap by section (§§1.1, 2.4, 2.5, 4.1, 6.1, 7.1, 7.3, 9.1) are unchanged since `d2650db`, and each cited heading exists at this head.
- Pull request text: title and every prose sentence of the description read against the folder's change (42 insertions, one heading added, no Lean declaration changed) and against the head. Two sentences bear on this folder: the supplier-addition sentence (true, unspecific: C01) and the validation count (C02). The title names the new roadmap only; the description states the addition to this one.
- Automatic checks: the worker's run passed every check. Rerun here: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line); `sections: 0 finding(s) against 8a9057bb5f84`; supplier gaps 0. The rerun's list of changes outside the folder holds only the three files of ToricLogarithmicAndTropicalGeometryDictionary, the pull request's own new roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConeComplexesAndSubdivisions/Suggested.lean` gives four `sorry` warnings (lines 215, 238, 266, 278) and nothing else; the file is the merge base's.
- Record: no layer or item removed, renumbered or retitled; no fingerprint changes; `metadata.toml` unchanged (`core = true`). The other open pull request that touches this folder merges cleanly with this one.
- Seeded sample: 2.5 is the one sampled target in the pull request's own text; its four locators were read at the previous review of this same text and nothing changed. The other sampled targets lie in text the pull request neither changes nor affects.
- Filed text: none found.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, AnalyticToricGeometry; nothing shared.

Source independence: changed passages only: the diff since `d2650db` adds or changes no passage of this folder, so 0 passages were compared with 0 sources; largest share of locators hpps2021, unchanged; contents not compared again, since no layer is added, removed or reordered.

Research link: Layers 9–11 state the Kempf–Knudsen–Mumford–Saint-Donat (1973) theorem in the complex forms of Karu (2000) and Adiprasito–Liu–Temkin (2019); the added 2.5 is the combinatorial datum of the toric stacks of Geraschenko–Satriano (2015), used by ToricLogarithmicAndTropicalGeometryDictionary Layer 1. Rests on the README and on Geraschenko–Satriano as read.

Scope: mainstream mathematics — headline targets as accepted on main (Kempf–Knudsen–Mumford–Saint-Donat, Springer LNM 339, 1973; Haase–Paffenholz–Piechnik–Santos, Mem. AMS 2021; Abramovich–Karu, Invent. Math. 139, 2000); added §2.5 is stated in Geraschenko–Satriano, Trans. Amer. Math. Soc. 367 (2015), venue from its DOI record; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Whether the numbering of the published Geraschenko–Satriano article agrees with arXiv:1107.1906v4, the version read at the previous review: the publisher's text is behind a paywall.

## Source issues

- none

## For the human reviewers

- none
