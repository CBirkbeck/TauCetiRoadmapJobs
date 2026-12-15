# Review of HeegaardFloer (pull request #6212 at f370337)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d311ad4` (0 lines), so this round checks the pull request's title and description against this head, and the supplier sections of GeometricCurrents that this roadmap cites, which did change. The description's two sentences about HeegaardFloer agree with the folder's change against `main`, and the cited GeometricCurrents sections still state what 1.4 uses. No finding, no small correction, no format note, and nothing left for the human reviewers to decide.

## Previous findings

- The previous review, of `d311ad4`, had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Citation set "GeometricCurrents G1–G3a and G4a" of 1.4 and Layer 1 Dependencies (README lines 506, 563, 1445) | GeometricCurrents headings at this head | head order: G1, G2, G3, G3a, G3b, G3c, G4 (no text of its own), G4a, G4b–G4k; cited = {G1, G2, G3, G3a, G4a} | same five sections as "G1–G4a" on `main`; G3b, G3c, G4b–G4k excluded | none |
| GeometricCurrents G3 integral comparison, used by 1.4 for integral coefficients | Klein bottle, cells 1, 2, 1; d₂ = (0, 2), d₁ = 0 | over ℤ: H₂ = 0, H₁ = ℤ ⊕ ℤ/2, H₀ = ℤ; over ℝ: H₁ = ℝ, torsion lost | integral coefficients needed, as 1.4 says; G3's route (line 479) names G4a's deformation, so G4a belongs in the list | none |
| Description: "Three range citations in HeegaardFloer … now name exactly the sections they named before" | folder diff against `main` | 3 lines changed "G1–G4a" → "G1–G3a and G4a"; other citations (G3, G2–G3 at lines 45, 906, 1052, 1115) untouched | sentence true | none |
| Description: "HeegaardFloer also no longer names HamiltonianSystems … (its scope and ownership, §4.1 and its downstream consumers)" | folder diff against `main`; search of the README at this head; folders on `main` | 3 removals (lines 56, 2559, 4962 of the head's neighbourhood); 0 occurrences left; no HamiltonianSystems folder on `main` | sentence true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `d311ad4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (M.4) | GeometricCurrents G1 | yes | yes: currents, boundary, mass | section unchanged since `d311ad4` apart from the overview sentence on `Suggested.lean` |
| 1.4 (M.4) | GeometricCurrents G2 | yes | yes: integral carriers, pushforward, transverse pullback, rank drop | since `d311ad4` gains only a sentence naming Tau Ceti's Euclidean integral currents |
| 1.4 (M.4) | GeometricCurrents G3 | yes | yes: integral-current homology compared with singular homology over ℤ | since `d311ad4` gains only a sentence naming Tau Ceti's chain complexes |
| 1.4 (M.4) | GeometricCurrents G3a | yes | yes: Lipschitz chains used by G3's comparison | unchanged since `d311ad4` |
| 1.4 (M.4) | GeometricCurrents G4a | yes | yes: deformation, approximation and local fillings | unchanged since `d311ad4` |
| 1.4 (M.4) | MorseTheory M2 | yes | yes: homotopy CW tower, on `main` | untouched |
| Layer 1 Dependencies | GeometricCurrents G1–G3a, G4a | yes | as the rows above | — |

- Changed passages since `d311ad4`: none in the folder (0 lines); `Suggested.lean` is identical to the merge base. Against `main` the folder changes by 14 lines (5 insertions, 9 deletions): three citations and three removals, no heading, statement, Check or declaration.
- Seeded sample: none of the fifteen targets lies in a changed passage, so no source locator was re-read this round; the README flags no locator as unverified.
- Cross-roadmap citations resolved: 6 (five GeometricCurrents sections at this head, MorseTheory M2 on `main`). The GeometricCurrents changes since `d311ad4` inside the cited sections are three added sentences naming Tau Ceti declarations; they remove nothing 1.4 uses.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. The automatic checks all passed at this head.
- Dependency check: `depcheck: 33 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every file the pull request changes lies in one of its own roadmap folders.
- Pull-request text against this head: the title's "34 sections in five roadmaps" equals the table's 13 + 6 + 5 + 5 + 5; "the eight READMEs changed here" equals the eight READMEs of the diff; the two sentences on HeegaardFloer are the rows above; the description says the roadmap is revised, not added, and the folder loses no section, headline or declaration and gains or drops no supplier. No sentence contradicted, no change of this folder left unstated.
- The two other open pull requests that change this folder merge cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops no id.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis; nothing shared. Integral currents and their homology comparison are GeometricCurrents' (G2–G3); the comparison of 1.4 and the contraction inverse of 4.1 are this roadmap's.

Source independence: changed passages only: 0 passages changed since `d311ad4`, so none compared; the 6 passages changed against `main` replace a list of supplier sections and delete consumer mentions, and carry no source wording. No share or arrangement computed: no layer is added, removed or reordered.

Research link: the roadmap builds integral Morse homology and the Fredholm and holomorphic-curve foundations for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008); 1.4 is the Morse/singular comparison of Hutchings' lecture notes. Rests on the README's summary and references.

## Not verifiable

- 4.1's locator into Lee, *Introduction to Smooth Manifolds*, second edition (Theorem 9.48 and Lemma 9.19): the book is not among the texts held for this roadmap and has no open copy; the locator is untouched text and no change bears on it.
- The description's tree-wide counts ("7 groups of mutually dependent sections", "810 references that do not resolve") were not recomputed: they concern the whole tree, not this folder.

## Source issues

- **Gap** in Hutchings, *Lecture notes on Morse homology*, at Proposition 3.2, footnote 13, printed p. 14: the source says the evaluation map on the compactified descending manifold is smooth, and its footnote records that this was not checked; it should be proved, for instance under local-model hypotheses on the metric near critical points; affects the proof.

## For the human reviewers

- none
