# Review of BiserialAlgebras (pull request #3435 at 5644918)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 10 lines changed since `605a7d6`, and both remarks of the previous review are repaired. The sentence of Layer 10 that seemed to extend the dimension counts of Λ(1,1,b) to every algebra now names the symmetry proofs, socle quotients and family constructions, which do hold for all three families; the module docstring of `Suggested.lean` now says that the dihedral group-algebra presentation is an example whose carriers exist in Mathlib. There is no finding, no small correction and no format note; the humans who approve have the same links to classify as before.

## Previous findings

- C01 — repaired: "The symmetry proofs, full socle quotients and tame-family constructions above apply to all three displayed families of algebras" (README line 312), in a paragraph of its own after the dimension counts of Λ(1,1,b).
- N01 — repaired: "The dihedral group-algebra presentation in Layer 10 is left in the README as a worked example. Its carriers `DihedralGroup`, `MonoidAlgebra`, `FreeAlgebra` and `RingQuot` are available in the pinned Mathlib" (`Suggested.lean` lines 35–37).

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 10.3 "apply to all three displayed families" (line 312) | Λ(2,1,b), Γ(1,1,1), Ω(1,1,1) | dimensions r+9s=11, r+16s+t=18, 4(m₁+m₂+m₃)=12; socle quotients 9, 15, 9; each symmetric, socle one cycle per vertex, quotient monomial | the three constructions apply; the dimensions 10 and 8 are no longer extended | none |
| 10.3 Λ(1,1,b) dimension counts (line 310) | b=0, b≠0 | 1·1²+1·3²=10; two vertices, so socle of dimension 2 and quotient of dimension 8 | agrees | none |
| Module docstring: carriers of the dihedral presentation | the four names at the pin | `DihedralGroup` (Mathlib `GroupTheory/SpecificGroups/Dihedral.lean`), `MonoidAlgebra` (`Algebra/MonoidAlgebra/Defs.lean` line 76), `FreeAlgebra` (`Algebra/FreeAlgebra.lean` line 167), `RingQuot` (`Algebra/RingQuot.lean` line 128) | all four exist | none |
| Docstring "worked example" against the README | README summary and Layer 10 item 2 | the summary says dihedral group algebras "supply further examples"; no headline of the summary is the presentation | consistent; no statable headline is absent | none |

The rows for the statements the change does not touch stand as in the previous review, of `605a7d6`.

- Source locators checked against the text this round: 3 in ES20 (Examples 8.2–8.4, for the orbit lengths behind the dimension formulas: ES20 lines 1154–1162 and 1189–1197).
- Seeded sample: the diff changes no sampled section and no locator.
- Library declarations opened: 4 (the table's third row). The diff changes only the module docstring of `Suggested.lean`; its 29 declarations are unchanged, so no signature or one-tactic probe was run again.
- Cross-roadmap citations: none added or changed.
- Dependency check output: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: nine `sorry` warnings, no error, no `set_option`, no sorry'd definition.
- Pull request text read against the head: the title and description agree with it; the description's statement that the last change touches only README prose and the module docstring is what the diff shows.

Overlap check: read QuiverRepresentations, ZigzagPreprojective, ArtinAlgebras (main and their open revisions), SpeciesAndHereditaryArtinianRings, StratifiedAlgebras, as in the previous review; the change adds no object; nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (ES20: the new sentence of item 3 and the docstring paragraph against Examples 8.2–8.4 and §8), none shared; largest share as in the previous review (CB18 and BR87 tied); the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The targets are Nakayama's theorem in Eisenbud–Griffith's form (1971), the string and band classification (Butler–Ringel 1987, Crawley-Boevey 2018), the structure of biserial algebras (Vila-Freyer–Crawley-Boevey 1998), tameness of special biserial algebras (Wald–Waschbüsch 1985), Brauer graph and gentle algebras (Schroll 2015) and derived classification (Bekkert–Merklen 2003, Burban–Drozd 2017); rests on the README's references and the texts read.

## Not verifiable

- [AKO] Part IV, §5.2, Theorem 5.12 (Layer 10, block-theoretic context): not read; the paragraph is background, unchanged, and no target depends on it.
- [E90] and Erdmann's 1987 article: behind a paywall; checked in earlier rounds only through their restatement in ES20 §8.
- [M22], [ABL11], [VFCB98], [Kr91], [F06], [H21] and the other texts listed in the previous reviews were not read again; the change does not touch them.

## Source issues

- **Error** in ES20 at Theorem 8.1, p. 23 of the arXiv text: the source says every block with dihedral defect groups in characteristic two is of strict dihedral type; it should be restricted to blocks with at least two simple modules, as its condition (4) requires; affects nothing.

## For the human reviewers

- Scope: the roadmap states neither tameness of general biserial algebras ([CB95]) nor tameness or recognition of dihedral-defect blocks; README line 368 names them as outside or background. No other roadmap states them.
- Licence: [AKO] links a manuscript on one co-author's university page beside the book DOI (README references); the text was not read.
- Licence: [BR87] links a Bielefeld University Library deposit and a German National Library scan; the scan was read by OCR at pp.156–161 in an earlier review.
- Licence: both links for [F06] are pages of the Bielefeld department, not of the author; the text was not read.
- Licence: [H21] links the Bielefeld repository PDF and its institutional DOI; [Kr91] has a Paderborn University Library record. Neither host could be classified.
- Scope: [CB25] is unpublished lecture notes; each locator into it stands beside a published source ([EG71]).
- Scope: the arbitrary-field form of the homomorphism description in 4.2 is the roadmap's own deduction, as the README says there; the cited article is stated over an algebraically closed field.
