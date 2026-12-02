# Review of SpeciesAndHereditaryArtinianRings (pull request #3433 at a359ee9)
Folder: `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/`
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 11 lines changed since `7738e6d`; the previous report had no finding, and its one format note is repaired: the nine relation names of §2.2 now carry their namespace, and each resolves to a constructor of `Species.TensorRel` with the role the sentence gives it. There is no small correction and no format note. The questions left to the human reviewers are unchanged: Dowbor–Ringel–Simson and Oppermann could not be read, and the uniform I₂(m) realization for m ≥ 7 rests on two preprints of November 2026.

## Previous findings

The previous report (of `7738e6d`) had no finding (no R-numbered point). Its one format note at this head:

- N01 — repaired: §2.2 (lines 148–154) now reads "`Species.TensorRel.coefficient_add`, `Species.TensorRel.coefficient_mul`, `Species.TensorRel.orthogonal` and `Species.TensorRel.unit` present the vertex ring", and likewise for the other five constructors.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §2.2 the nine qualified constructor names | `#check @Species.TensorRel.c` for each of the nine, on a copy of `Suggested.lean`, inside the roadmap's namespace | all nine elaborate; `unit : S.TensorRel (∑ i, S.coefficient i 1) 1`; `orthogonal` needs i ≠ j; `left_zero` needs k ≠ j, `right_zero` k ≠ i | every name is a declared constructor; none is misspelt or misattributed |
| §2.2 "present the vertex ring" (first four relations) | eᵢ = coefficient i 1; n = 0; n = 1 | eᵢeⱼ = 0 for i ≠ j, Σeᵢ = 1, coefficient i additive and multiplicative, so eᵢ² = eᵢ; n = 0: empty sum 0 = 1, the zero ring = empty product | the four relations present ∏Dᵢ |
| §2.2 "endpoint actions" and "wrong vertex" | arrow i → j, m ∈ M i j, coefficients at i, j and a third vertex k | e·m ↦ e • m for e ∈ D j; m·d ↦ op d • m for d ∈ D i; products with k ≠ j on the left, k ≠ i on the right are 0 | agrees with the Dⱼ–Dᵢ bimodule convention of `Species` |
| §2.2 locator [Lemay, Definition 4.5] (seeded sample, in the changed paragraph) | arXiv v1 text with the README's stated shift of one section | tensor ring of a species is Definition 3.5 of the arXiv text (Lemay arXiv text line 554), defined as the graded sum of tensor powers | journal 4.5 = arXiv 3.5 under the shift; supports the sentence |

The rows for the statements the change does not touch stand as in the previous review, of `7738e6d`.

- Source locators checked against the text: 1 (Lemay, arXiv text, Definition 3.5 = journal Definition 4.5); the other sampled targets lie outside the changed passage.
- Library declarations: no library citation changed; the one `TauCeti` import is unchanged.
- Cross-roadmap citations: none added or changed; the citation resolver reports none unresolved (the nine Lean names it lists as found nowhere in the pinned libraries are this roadmap's own, declared in `Suggested.lean` lines 71–88).
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no upward or cyclic line. No change outside the folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 118, 158, 167, 180) and nothing else; the diff does not touch the file, so the elaborated signatures and the one-tactic probe stand as before.
- The automatic checks all passed on this head.
- The pull request's title and description were read against this head: no sentence is contradicted, and the change (qualified names in one README paragraph) needs no mention.
- Overlap check: read StratifiedAlgebras, BiserialAlgebras, QuiverRepresentations, ArtinAlgebras, ZigzagPreprojective; nothing shared.

Source independence: changed passages only; 1 changed passage compared with 1 source (Lemay, arXiv text), none shared (the change is Lean identifiers only); largest share DRS, 13 of 45 locators, whose text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's sources place it in the classification of hereditary artinian rings of finite type (Dlab–Ringel 1976; Dowbor–Ringel–Simson 1980), Schofield's 1987 I₂(5) example and the dimension-sequence problem behind the pure semisimplicity conjecture (Šaroch 2021; Ren 2026; Generalov–Tursunbaev 2026); rests on the README and the texts read.

## Not verifiable

- Lemay's journal numbering: the journal's host is in no licence class the sources service knows, so "Definition 4.5" was checked only as arXiv Definition 3.5 with the README's stated shift of one section.
- Dowbor–Ringel–Simson, Oppermann, Dlab–Ringel 1976 and 1978, Schofield 1985 and 1987: not readable, as in the previous review; the changed passage cites no locator in them.

## Source issues

- none

## For the human reviewers

- **Not tested.** DRS has the largest share of locators (13 of 45, README Layers 1, 3, 5, 6, 7.3); its text and contents could not be read, so wording and arrangement were not compared with it.
- **Not tested.** Oppermann (9 locators, README §§2.3, 3.1, 3.3, 5.1, 5.2, 6.2, 6.4, 7.3) could not be fetched from the linked page; an earlier review read it at an earlier head.
- **Scope.** §7.3 and `dihedral_exists` for m ≥ 7 rest on arXiv:2610.39883v2 (Ren, 12 November 2026, declares AI use) and arXiv:2611.11619v1 (8 November 2026); only the second has a journal record in the README.
- **Licence.** The README's supplier contracts name an external Lean repository on quantum chains as prior work; `Suggested.lean` has no quantum-chain declarations and was not compared with it.
- **Licence.** The README links DRS on a host the sources service could not classify (`noah.nrw`).
