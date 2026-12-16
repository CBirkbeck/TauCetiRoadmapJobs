# Review of FourManifolds (pull request #6636 at 56bcacd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `b8ec3cd`: one apostrophe in the last sentence of the Layer 2 Dependencies. The previous report had no finding; its format note on that apostrophe is repaired and the repair changes no statement, citation or name. No finding, so the folder is accepted; one small correction (the supplier gaps inherited from `main`) and two format notes remain, none blocking, and two points about the generated lists under `goals/` are left for the human reviewers.

## C01 — Untouched text: nine supplier gaps stand in `TauCetiRoadmap/FourManifolds/README.md` as on `main`

The README names nine statements as gaps of its suppliers (the CW type of a topological manifold, the controlled K- and Whitehead spectrum, the Laurent splitting of L-groups, the torus-trick immersion, relative PL in dimension five, low-codimension normal bundles, Marin's stable transversality, the stable classifier of the tangent microbundle, and the spherical classifier G/TOP); for instance the Layer 2 Dependencies cite "gap:top-manifold-cw-type" (line 544). None is introduced by this pull request, and none is asked of it. In a separate pull request each would be stated as a new section at the end of the layer of the supplier whose subject it is and cited by that section, or stated in this roadmap where it is special to four-manifolds.

## N01 — Untouched text: seven further typographic apostrophes

The repaired line 547 now reads "Tau Ceti's" with the straight apostrophe. Seven other lines, all as on `main`, still carry the curly one (lines 209, 218, 458, 469, 3188, 3360, 3599; for example "GeometricTopology §1.4’s"), so a text search for "§1.4's" misses them. They could be made uniform when the README is next revised.

## N02 — Untouched text: one locator in §2.3 is a line range of a text extraction

Line 458, as on `main`, cites "koschorke lines 143–159", which a reader holding the article cannot find. The article's own section or theorem number would serve.

## Previous findings

- none: the previous report (of `b8ec3cd`) had no finding (no R01). Its format note N01 is repaired: line 547 reads "Tau Ceti's `TauCeti.IntegralLattice.orthogonalSplittingIsometry` supplies the splitting." Its C01 stands as C01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies (changed sentence) | IntegralLattices §6A | yes, bold label "6A. Indefinite classification" in Layer 6 on `main` | yes | indefinite unimodular normal forms: even `U^{t₋} ⊕ E₈^k` or `U^{t₊} ⊕ E₈(−1)^k`, odd diagonal; "supplies the normal forms" |
| Layer 2 Dependencies (same sentence, unchanged part) | TangentialBordism 5.2 | yes, on `main` | yes | unchanged since the previous review |

| Statement | Instances tried | Values computed | Result; change |
|---|---|---|---|
| Layer 2 Dependencies, changed sentence: `TauCeti.IntegralLattice.orthogonalSplittingIsometry` "supplies the splitting" | S = span(v,w), v²=0, v·w=1, w²=a; control L = ℤ with xy, S = 2ℤ | Gram `[[0,1],[1,a]]`, det 0·a−1 = −1: restricted form bijective, the declaration's hypothesis. Control: Gram (4), det 4 ≠ ±1, S^⊥ = 0, S ⊕ S^⊥ = 2ℤ ≠ L | pass; none |
| Same sentence against §2.4 `*Needs:*` (line 529) | the two names and the two sections | both give IntegralLattices §6A and the same fully qualified declaration; the diff changes one character (U+2019 → U+0027) and no other | pass; none |

The rows of the previous review for untouched statements stand as in that review, of `b8ec3cd`.

- Source locators checked against the text: 0 (the diff adds or changes none; no seeded-sample target lies in the Layer 2 Dependencies).
- Library declarations opened at the pin: 1, `TauCeti.IntegralLattice.orthogonalSplittingIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isometry.lean`, line 139), present under that name.
- Cross-roadmap citations resolved: 2 rows above, on `main`.
- Record: layers and items at the merge base against the head: 0 layers removed, retitled or added; 0 headings and 0 Lean declarations changed; the folder differs from `main` by 10 lines (5 insertions, 5 deletions), all in §2.4 and the Layer 2 Dependencies.
- Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/FourManifolds/Suggested.lean`: no error, `sorry` the only warning (14 declarations); the file is unchanged since `b8ec3cd`, so the one-tactic probe and the signature comparison were not repeated.
- Pull request text against the head: "20 roadmaps" equals the 20 roadmap folders changed against `main`; "replace retired citations with native declarations" describes this folder's change; "adds no roadmap targets" holds here (0 headings, 0 declarations). Nothing contradicted.
- Automatic checks: all passed except the outside-folder rule (below); a bare `import Mathlib` was noted and is not raised.

Overlap check: read HomotopySpheres, GeometricTopology, TangentialBordism; nothing shared by the change (it alters one punctuation character; the lattice algebra stays with IntegralLattices).

Source independence: changed passages only; 1 passage compared (the Layer 2 Dependencies sentence, which cites no source), none shared; arrangement not compared since no layer is added, removed or reordered.

Research link: The roadmap states Freedman's classification of closed simply connected topological four-manifolds by intersection form and Kirby–Siebenmann invariant (Freedman–Quinn 1990) and Donaldson's gauge-theoretic restrictions on smooth forms, with the disc embedding theorem (Powell–Ray–Teichner 2020) as a prerequisite; from the README's summary and sources.

## Not verifiable

- none (the change cites no source text).

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are lists generated from the READMEs, their changed lines record the citations repaired in other folders of this pull request, the description says so, and none mentions FourManifolds.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/`; `goals/README.md` says the author of a roadmap change does not regenerate them and `main` does so after a merge.
- A trial merge of this head with `main` (at `79390ee`) conflicts in `goals/DIAGNOSTICS.md` and `goals/GRH-items.md` only; every roadmap folder, FourManifolds included, merges cleanly.
