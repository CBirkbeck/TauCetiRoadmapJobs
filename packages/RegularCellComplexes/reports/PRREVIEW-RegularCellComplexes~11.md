# Review of RegularCellComplexes (pull request #7637 at ecd7b81)
**Verdict:** accepted

**Summary.** Accepted: this folder has no finding. The change since the previous review replaces the book-version numbers of Dorn–Douglas by those of arXiv:2112.14700v1 in four README passages and one docstring; all five cited results were read in that text at the numbers now given, and each supports the sentence that cites it. No statement changed, and there is no small correction and no format note. The compiled Python files outside the roadmap folders are still on the branch and are on the board's record as a deferred point; two earlier notes remain for the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (small correction) — repaired: "C. Dorn and C. L. Douglas, *Framed combinatorial topology*, arXiv:2112.14700v1, §1.3 with Definition 1.204 and Proposition 1.206 … Lemma 3.27 with Proposition 3.28 and Terminology 3.29". The earlier question to the author, on which text the book numbers came from, lapses with it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 reconstruction, now cited to Proposition 1.206(3) | disc with two vertices `v, w`, two edges `e, f`, one 2-cell `D` | `Δ(P_<D)` is the 4-cycle v–e–w–f, a circle = frontier of `D`; `Δ(P_≤D)` is its cone, 4 triangles, a disc = closed cell; support-max `D` = cone minus base = open disc. | three clauses hold; 1.206(3) gives the stratified homeomorphism `X ≅ CStr Entr X` | none (locator only) |
| §2.2 recognition, now cited to Proposition 1.206(1)–(2) | same disc; chain `a < b < c` | Disc: `P_<v` = ∅ (S⁻¹), `P_<e` = {v, w} (S⁰), `P_<D` = 4-cycle (S¹). Chain: `P_<c` = edge a–b, contractible. | disc poset passes, 3-chain fails; Definition 1.204 is the same condition on strict upper closures, i.e. the dual order, as "in the entrance order" says | none (locator only) |
| Conventions and `IsThinInterior` docstring: unaugmented thinness, now cited to Terminology 3.29, Proposition 3.28, Lemma 3.27 | chain `a < b`; Boolean diamond | Chain: no rank-two interval in `P`, so internal thinness holds; in `P̂`, `[⊥, b]` = {⊥, a, b}, 3 ≠ 4, not thin; `Δ(P)` is an edge, not S¹. Diamond: 4 = 4. | internal thinness strictly weaker, as the text says; Terminology 3.29 states the condition on `X` alone | none (locator only) |

The rows for untouched statements stand as in the previous review, of accf2d5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GeometricTopology §11.1 | yes | yes: realization, closed-cover quotient description, cone on a realization | Needs line unchanged by the diff |
| 2.2 | GeometricTopology §1.6 | yes | yes: PL homeomorphisms and PL structures | Needs line unchanged |
| 2.2 | GeometricTopology §11.1 | yes | yes: realizations and the PL comparison of combinatorial spheres | Needs line unchanged |

- Source locators: 5 results read in DouglasDorn2021 (arXiv v1): Definition 1.204 (line 2430, printed p. 60), Proposition 1.206 (lines 2442–2452, printed p. 61), Lemma 3.27 (line 5915), Proposition 3.28 (line 5919), Terminology 3.29 (lines 5922–5933). Each supports its citation; none of the sampled sections' other locators changed.
- Changed text: both files searched for the book numbers (1.3.13, 1.3.15, 3.3.19–3.3.23), "book version" and "fundamental poset"; none remains. README lines 63, 154, 184, 391–395 and `Suggested.lean` lines 31, 227–228, 261 agree on the v1 numbers.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds: 14 `sorry` warnings and no other message. The diff touches one docstring, so no signature changed.
- Dependency check: `depcheck: 139 roadmaps, 683 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Outside the folder: the four compiled files of D01 and nothing else beyond FiniteStratifications, which is this pull request's own; its three citations of RegularCellComplexes §2.1 resolve to the section at this head. No fingerprint classification is required (the roadmap is new). `metadata.toml` keeps `core = true`.
- Pull request text: read against this head and the head of #7635. The **Citations** paragraph (both READMEs cite arXiv:2112.14700v1) now holds for this folder; the listed differences from #7635 (Definition 1.219 and Remark 1.220 in its §2.2, the Lickorish route, declaration names) hold at both heads. Nothing to correct.
- Overlap check: earlier readings of CombinatorialConvexPolytopes, PlanarTopology, PolyhedralAndCubicalComplexesDictionary, InverseGaloisAndArithmeticFundamentalGroupsPartII, IncidenceAlgebrasAndBinomialPosets and GeometricTopology stand, the diff adding no object; nothing shared. #7635 carries the other text of this folder, and the description states the order (#7635 first, this branch then drops its copy).
- Filed text: none found.

Source independence: changed passages only; 4 changed passages compared with 1 source (DouglasDorn2021 at Proposition 1.206 and Terminology 3.29), none shared beyond standard terms; largest shares remain Wachs2006 and DouglasDorn2021, 4 of 13 locators each; no layer added, removed or reordered, so the earlier comparison of contents stands: independent. Björner 1984 could not be read.

Research link: §3.2 is Björner's thin-and-shellable criterion (1984, Prop. 4.5; Wachs 2006, Theorem 3.1.12), which Dorn–Douglas (arXiv v1, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular; §2.1 is their Proposition 1.206(3). Rests on the README and both texts read.

Scope: mainstream mathematics — Björner, European J. Combin. 5 (1984) and Trans. Amer. Math. Soc. 260 (1980); Danaraj–Klee, Duke Math. J. 41 (1974), venues verified through Crossref metadata in the earlier round of this review; Wachs, IAS/Park City lecture notes (arXiv copy read); no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Björner 1984, Propositions 3.1 and 4.5: settled as uncertified. The earlier limits for Lundell–Weingram, Rourke–Sanderson Chapter 3 and Danaraj–Klee 1974 concern unchanged passages and stand.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28, p. 147: the source says a pure shellable poset that is thin on its own rank-two intervals realizes to a PL sphere; it should require thinness after adjoining least and greatest elements; affects a stated result.

## For the human reviewers

- Prior formalisation: CombinatorialConvexPolytopes' README names PaperLib's `AlgebraicTopology/SimplicialComplex/Shellability.lean`. An earlier round found `IsShellable (K) (d)` there, matching the name and binders in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean`. Licence not read.
- Not tested: Björner 1984 carries two headline locators and neither its text nor its contents could be read legally; wording and arrangement were not compared with it.
