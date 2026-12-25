# Review of SchemeKTheoryOperations (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** An incremental re-review: accepted, with no finding, no small correction and no format note. The roadmap folder has not changed since the review of `ef89d56`, which accepted it; this round read the pull request's title and description against this head and against the folder's whole change from the base (the paragraph of §6.9 and its *Needs:* line), and they agree. Nothing is left for a human to decide.

## Previous findings

The previous report had no finding (no R01), no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.9 (cited by the description): the product from `ℤ×Gr` is Waldhausen's tensor pairing (Riou, Proposition 3.2.1, p. 13) | X = S = Spec k; (i,j) = (0,0) and (0,1) with dim V = 2 | (0,0): rank of `V⊗W` is 2·3 = 6 on both sides for ranks 2, 3; (0,1): `det(1_V⊗u) = u²` on both sides | holds; Riou states it for regular S, every X in Sm/S, every (i,j) (Riou line 500) | none |
| Description: "over a regular Noetherian separated base of finite Krull dimension … already assumed a finite-dimensional base" | README at the merge base against the head, §6.9 | base: "For regular Noetherian separated S … With finite-dimensional S compare"; head: "For regular Noetherian separated S of finite Krull dimension" | the description's sentence is true of both | none |
| Description: "the roadmap takes nothing from `UnstableMotivicHomotopyTheory`" | §6.9 *Needs:* line; every mention of that roadmap in this README | *Needs:* §§6.7, 6.6, 6.8, 2.5 only; "No later motivic roadmap is a prerequisite"; dependency check: 0 problems | true | none |
| Fingerprint of §6.9, recorded `strengthened` | text at the merge base against the head | head adds the identification with Waldhausen's pairing and the finite-dimension hypothesis on the base | `strengthened` is right; the check reads it so | none |

The rows of the previous review, of `ef89d56`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 (the pull request's paragraph; unchanged since `ef89d56`) | no other roadmap (§§2.5, 6.6–6.8 of this one) | — | — | §2.5 (line 624) and §6.8 (line 2586) are headings of this README |

- Change since `ef89d56`: 0 lines in the folder (`git diff --stat` empty); the folder's whole change from the merge base is 2 lines replaced in §6.9 of the README (4 changed lines), no heading, layer or Lean declaration removed, renamed or added.
- Source locator checked against the text: Riou, Proposition 3.2.1 (printed p. 13; Riou lines 499–509) and Remark 3.2.2.
- Cross-roadmap mentions resolved at this head: `TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md` lines 1487–1495 (§6.9 here owns `H•(S)` and `Gr` over a regular base and takes nothing from that roadmap); `TauCetiRoadmap/EllipticKTheory/README.md`, whose citations of §§4.5, 6.8 and 6.9 of this roadmap are unchanged by the pull request, as the description says.
- Title and description against this head: the paragraph on `SchemeKTheoryOperations` and the sentence on the fingerprint record (§6.9 strengthened, Waldhausen's pairing) are true; no section, headline, declaration or supplier of this folder is removed, renumbered or added, so nothing is left unstated.
- Dependency check: `depcheck: 138 roadmaps, 682 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 74, 92, 110), no error. The automatic checks all passed. `metadata.toml` has `core = true`, right for a `math.KT` roadmap in algebra.
- No file is changed outside the roadmap folders the pull request owns and its fingerprint record.
- Overlap check: read KTheoryFiniteLocalFields, GeneralAlgebraicKTheory and KTheoryLowDegrees; nothing shared with the pull request's text. `H•(S)` and `ℤ×Gr` over a regular base: owner §6.9 here (on main); UnstableMotivicHomotopyTheory (this pull request) says so. The two other open pull requests that change this folder merge cleanly with this head.
- Filed text: none found.

Source independence: changed passages only: none changed since `ef89d56`; the pull request's one paragraph (§6.9) compared again with 1 source (Riou p. 13), none shared; largest share of locators Weibel, about 209 of 780 bracketed locators; contents not compared (no layer added, removed or reordered).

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
