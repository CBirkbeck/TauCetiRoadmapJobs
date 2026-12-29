# Review of SchemeKTheoryOperations (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** An incremental re-review: accepted, with no finding, no small correction and no format note. Since the review of `5a4b330` the folder's `README.md` and `Suggested.lean` have not changed; the 69 changed lines are the generated `PROGRESS.md` and `STATUS.md`, brought in by a merge of `main`. The pull request's own change to this roadmap is still the one paragraph of §6.9 with its *Needs:* line, and the title and description still describe it truly. Nothing is left for a human to decide.

## Previous findings

The previous report had no finding (no R01), no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.9: the product from `ℤ×Gr` is Waldhausen's tensor pairing (Riou, Proposition 3.2.1, p. 13) | X = S = Spec k; (i,j) = (0,0) with ranks 1, 4; (1,0) with u ∈ k^× on a line, W of rank 3 | (0,0): rank of `V⊗W` is 1·4 = 4 on both sides; (1,0): `det(u⊗1_W) = u³` on both sides | holds; Riou states it for regular S, every X in Sm/S, every (i,j) (Riou lines 500–502) | none |
| §6.9 hypothesis: "regular Noetherian separated S of finite Krull dimension" | README at the merge base against the head | base: "regular Noetherian separated S … With finite-dimensional S compare"; head: finite Krull dimension from the first sentence | the head only adds a hypothesis; Riou needs regular S for 3.2.1 | none |
| Description: "the roadmap takes nothing from `UnstableMotivicHomotopyTheory`" | §6.9 *Needs:* line; every mention of that roadmap in this README | *Needs:* §§6.7, 6.6, 6.8, 2.5 only; the README does not name that roadmap (0 occurrences); dependency check: 0 problems | true | none |
| Fingerprint of §6.9, recorded `strengthened` | text at the merge base against the head | head adds the identification with Waldhausen's pairing and the finite-dimension hypothesis | `strengthened` is right; the check reads it so (`f6e9da322ac1` → `837b5cd42bda`) | none |

The rows of the previous review, of `5a4b330`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 (the pull request's paragraph; unchanged since `5a4b330`) | no other roadmap (§§2.5, 6.6–6.8 of this one) | — | — | §2.5 (line 624), §6.6 (2433), §6.7 (2458) and §6.8 (2586) are headings of this README |

- Change since `5a4b330`: `PROGRESS.md` (25 lines added) and `STATUS.md` (26 added, 18 removed), both from the merge of `main`; `README.md` and `Suggested.lean` have no changed line. The folder's whole change from the merge base `0e80dd5` is 2 lines replaced in §6.9 of the README; no heading, layer or Lean declaration is removed, renamed or added.
- Source locator checked against the text: Riou, Proposition 3.2.1 (printed p. 13; Riou lines 499–509).
- Cross-roadmap mentions resolved at this head: `TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md` lines 1488–1496 (§6.9 here owns `H•(S)` and `Gr` over a regular Noetherian separated base of finite Krull dimension and takes nothing from that roadmap), which agrees with §6.9; `TauCetiRoadmap/EllipticKTheory/README.md` still cites §§4.5, 6.8 and 6.9 of this roadmap, as the description says.
- Title and description against this head: the paragraph on `SchemeKTheoryOperations` and the sentence on the fingerprint record (§6.9 strengthened, Waldhausen's pairing) are true; no section, headline, declaration or supplier of this folder is removed, renumbered or added, so nothing is left unstated.
- Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0e80dd520642 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 74, 92, 110), no error. The automatic checks all passed. `metadata.toml` has `core = true`, right for a `math.KT` roadmap in algebra.
- No file is changed outside the roadmap folders the pull request owns and its fingerprint record (the diff against `main` with those excluded is empty).
- Overlap check: read KTheoryFiniteLocalFields, GeneralAlgebraicKTheory and KTheoryLowDegrees; nothing shared with the pull request's text. `H•(S)` and `ℤ×Gr` over a regular base: owner §6.9 here (on main); UnstableMotivicHomotopyTheory (this pull request) says so. Of the two other open pull requests that change this folder, #6810 merges cleanly with this head; #2772 conflicts with this head only in another roadmap's README, not in this folder, and the description names it for this folder with its rebase rule.
- Filed text: none found.

Source independence: changed passages only: no prose of the README or the Lean file changed since `5a4b330`; the pull request's one paragraph (§6.9) compared again with 1 source (Riou p. 13), none shared; largest share of locators Weibel, about 209 of 780 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §6.9's Morel–Voevodsky representability (1999, Theorem 3.13) and Riou's uniqueness (Riou 2010, Theorems 0.1–0.2) are how the λ- and Adams operations of Soulé (1985) and Gillet–Soulé (1999), built in §§6.7–6.8, extend uniquely to all higher K-groups. This rests on the README's §§6.8–6.9 and on Riou's introduction.

Scope: mainstream mathematics — the change adds no target or source. §6.9 rests on Riou, Journal of Topology (DOI 10.1112/jtopol/jtq005, read on the arXiv page). The roadmap's headlines rest on van der Kallen, Inventiones Mathematicae 60 (1980), which I verified on the Göttingen scan's header.

## Filed text

Filed text: none found.

## Not verifiable

- TT90, 2.1.2(d), p. 284, cited in §6.9: the README links only a third party's copy, and the Birkhäuser volume has no open copy; not read.

## Source issues

- none

## For the human reviewers

- none
