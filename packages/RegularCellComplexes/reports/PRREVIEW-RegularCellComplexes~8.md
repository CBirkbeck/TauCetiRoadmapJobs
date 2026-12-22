# Review of RegularCellComplexes (pull request #7637 at accf2d5)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason that is not mathematical: the commit that renumbers the Dorn–Douglas citations also commits four compiled Python files under `.github/scripts/__pycache__/`. The renumbered citations change no statement, and every cited result was found in arXiv v1 under its old number; the book's own numbers could not be checked, since no legal copy of the book was found (one question to the author). There is one small correction and no format note. The earlier licence and unread-source notes remain for the human reviewers, with the book version added.

## R01 (P2) — The pull request commits four compiled Python files outside the roadmap folders

Commit d6f631a ("cite the book version of Framed combinatorial topology") adds `.github/scripts/__pycache__/gen_goals.cpython-312.pyc`, `gen_umbrella.cpython-312.pyc`, `roadmap_ids.cpython-312.pyc` and `section_fingerprints.cpython-312.pyc` (about 470 kB of bytecode). They are build artefacts of running the repository's scripts, not part of either roadmap; main has no `__pycache__` directory, and once merged they would shadow nothing but would go stale with the next change to those scripts and sit in every checkout. `git diff --stat origin/main...HEAD`, with the two roadmap folders excluded, lists exactly these four files and nothing else.

The smallest change: `git rm -r --cached .github/scripts/__pycache__` and commit. The description needs no change for it.

## C01 — The reference to the book version of Dorn–Douglas names no publisher and no year

The References entry (line 391) reads "C. Dorn and C. L. Douglas, *Framed combinatorial topology*, book version, cited by its chapter.section.item numbering (arXiv:2112.14700 is an earlier version, numbered differently)". A reader holding the arXiv text finds none of the numbers 1.3.13, 1.3.15, 3.3.19–3.3.23 in it, and the entry does not say which text carries them: no publisher, series, year or address. Add them (and, if the authors' page hosts the text, that address), so that the locators of §§2.1, 2.2 and 3.1 and of the docstring of `IsThinInterior` can be followed. Giving the arXiv v1 number beside each book number (Proposition 1.206, Lemma 3.27, Proposition 3.28, Terminology 3.29) would also help while the book is not openly readable; that is an offer, not a requirement.

## Questions for the author

- Which text of the book do the numbers come from? In arXiv v1 the cited results are Definition 1.204, Proposition 1.206, Lemma 3.27, Proposition 3.28 and Terminology 3.29, in that order; the new text gives Definition 1.3.13, Proposition 1.3.15, Lemma 3.3.23, Proposition 3.3.19 and Terminologies 3.3.20–3.3.22, with the proposition now before the lemma and thinness as Terminology 3.3.22. No legal copy of the book was found to confirm any of these, nor that the book says "fundamental poset" where v1 says "entrance path poset".

## Previous findings

- none: the previous report, of d317311, raised no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 reconstruction, cited to Proposition 1.3.15(3) (v1: 1.206(3)) | interval `v, w < e` | `Δ(P)` is the path v–e–w; `Δ(P_≤e)` = whole path = closed edge; `Δ(P_<e)` = {v, w} = frontier; support-max e = path minus ends = open edge. | three clauses hold; v1 1.206(3) states the stratified homeomorphism | none (locator only) |
| §2.2 recognition, cited to Proposition 1.3.15(1)–(2) (v1: 1.206(1)–(2)) | interval; chain `a < b < c` | Interval: `P_<v` = ∅ (S⁻¹), `P_<e` = two points (S⁰). Chain: `P_<c` = edge a–b, contractible, not a sphere. | interval a face poset, 3-chain not; agrees with v1 Definition 1.204 in the dual order | none (locator only) |
| Conventions and `IsThinInterior` docstring: unaugmented thinness, cited to Terminology 3.3.22 and Proposition 3.3.19 (v1: 3.29, 3.28) | chain `a < b`; diamond | Chain: no rank-two interval, internal thinness true; `[⊥, b]` in `P̂` has 3 ≠ 4 elements, `P̂` not thin; `Δ(P)` is an edge, not S¹. Diamond: 4 = 4. | internal thinness strictly weaker, as the text says; v1 3.29 is the unaugmented condition | none (locator only) |

The rows for untouched statements stand as in the previous review, of d317311.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GeometricTopology §11.1 | yes, "The realization and its CW structure" | yes: weak-topology realization, closed-cover quotient description, cone on a realization (`coneContraction`) | Needs line unchanged by the diff |
| 2.2 | GeometricTopology §1.6 | yes, "PL manifolds through charts" | yes: PL homeomorphisms and PL structures | Needs line unchanged |
| 2.2 | GeometricTopology §11.1 | yes | yes: realizations and the pinned PL comparison of combinatorial spheres | Needs line unchanged |

- Source locators: 5 results read in DouglasDorn2021 (arXiv v1) under their old numbers: Definition 1.204 and Proposition 1.206 (lines 2430–2452, printed p. 61), Lemma 3.27, Proposition 3.28, Terminology 3.29 (lines 5915–5933). Each supports the sentence that cites it. The 7 book numbers were not checked.
- Changed text: both files searched for the old attribution and old numbers; none remains. README lines 63, 154, 184, 391–396 and `Suggested.lean` lines 31, 227, 261 agree with one another on the new numbers.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds; 14 `sorry` warnings and no other message. The diff touches docstrings only, so no signature changed.
- Dependency check: `depcheck: 79 roadmaps, 287 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Citation-form check of the Needs lines: 0 problems.
- Outside the folder: the four files of R01; nothing else beyond FiniteStratifications, which is this pull request's own. No fingerprint classification is required (the roadmap is new). `metadata.toml` keeps `core = true`.
- Pull request text: title and description read against the head and against #7635's head. The paragraph on the book version is accurate for this folder; the listed differences from #7635 (declaration names, purity hypotheses, `IsThinInterior` by copy of body there, Lickorish route, Definition 1.3.18 and Remark 1.3.19 there) hold at both heads.
- Overlap check: earlier readings of CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, PolyhedralAndCubicalComplexesDictionary, InverseGaloisAndArithmeticFundamentalGroupsPartII and ConnectedLayerFamilies stand; read again GeometricTopology, whose new §11.1b (merged from main) owns dual cells of order complexes by least vertex and their PL comparisons, while face-poset reconstruction and recognition stay here; nothing shared. #7635 carries the other text of this folder, with the order stated in the description.
- Filed text: none found.

Source independence: changed passages only; 4 changed passages compared with 1 source (DouglasDorn2021, arXiv v1, at Proposition 1.206 and Terminology 3.29), none shared beyond standard terms; largest shares remain Wachs2006 and DouglasDorn2021, 4 of 13 locators each; no layer added, removed or reordered, so the earlier comparison of contents stands: independent. The book version of Dorn–Douglas and Björner 1984 could not be read.

Research link: §3.2 is Björner's thin-and-shellable criterion (1984, Prop. 4.5; Wachs 2006, Theorem 3.1.12), which Dorn–Douglas (arXiv v1, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular; §2.1 is their Proposition 1.206(3). Rests on the README and both texts read.

Scope: mainstream mathematics — Björner, European J. Combin. 5 (1984) and Trans. Amer. Math. Soc. 260 (1980); Danaraj–Klee, Duke Math. J. 41 (1974), venues verified through Crossref metadata in the earlier round of this review; Wachs, IAS/Park City lecture notes (arXiv copy read); no cited work is the pull request author's.

## Not verifiable

- Dorn–Douglas, book version: Definition 1.3.13, Proposition 1.3.15, Proposition 3.3.19, Terminologies 3.3.20–3.3.22, Lemma 3.3.23, and the term "fundamental poset". arXiv has v1 only, with other numbers; the authors' page for the book links no file. The statements were checked in v1.
- Björner 1984, Propositions 3.1 and 4.5: settled as uncertified. The earlier limits for Lundell–Weingram, Rourke–Sanderson Chapter 3 and Danaraj–Klee 1974 concern unchanged passages and stand.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28, p. 147 (arXiv v1): the source says a pure shellable poset that is thin on its own rank-two intervals realizes to a PL sphere; it should require thinness after adjoining least and greatest elements; affects a stated result.

## For the human reviewers

- Prior formalisation: CombinatorialConvexPolytopes' README names PaperLib's `AlgebraicTopology/SimplicialComplex/Shellability.lean`. An earlier round found `IsShellable (K) (d)` there, matching the name and binders in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean`. Licence not read.
- Not tested: Björner 1984 carries two headline locators and neither its text nor its contents could be read legally; wording and arrangement were not compared with it.
- Not tested: the README now cites Dorn–Douglas by the numbering of a book version (README line 391) of which no legal copy was found; its seven locators were checked only against arXiv v1, under other numbers.
