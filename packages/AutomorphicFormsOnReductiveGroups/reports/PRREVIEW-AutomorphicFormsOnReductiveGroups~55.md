# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at d6ad8f0)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `70f8b4d`, and this round reads the pull request's title and description against the folder's change and this head. What the description says of this roadmap (its list entry and its paragraph on the two closed supplier gaps) agrees with the 47 changed lines clause by clause. Accepted with one small correction, to the description: two other open pull requests now conflict with this head in this roadmap's files and the description states no order for them. No format note; nothing is left for a human to decide.

## C01 — The description states no order against the two open pull requests whose heads conflict with this roadmap's files

A maintainer who merges this pull request, or either of the other two, cannot tell from the description that the next one must be rebased, nor where. For this folder the description says only "Also changed by #4856 (CBirkbeck), #3027 (CBirkbeck), #5417 (roed-math)", while for PadicHodgeTheory and HermitianKTheoryOfPoincareCategories it does say whether the changes clash.

Trial merges of this head with the live heads, each from the common base `05dde72`: with #3027 at `5181fd7`, eight conflicts in `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md` (§2.1's table and prose and its *Needs:* paragraph, §2.2, Layer 2's Dependencies, and the two supplier-contract paragraphs for CompactGroupsPartII §2.1 and LieHighestWeight §9.2) and one in the module docstring of `Suggested.lean`; both pull requests replace the two gaps, #3027 also naming the Tau Ceti declarations that realise CompactGroupsPartII §2.1. With #4856 at `e8feaff`, one conflict, in Layer 2's Dependencies (line 510 here): this pull request replaces the gap citation in the paragraph's first sentence and #4856 appends sentences to the same paragraph. #5417 merges cleanly.

A sentence in the entry for this roadmap would settle it, for example: "#3027 and #4856 also change this README: #3027 rewrites the same gap citations in §§2.1 and 2.2, Layer 2's Dependencies, the two supplier-contract paragraphs and the `Suggested.lean` docstring, and #4856 adds sentences to the Layer 2 Dependencies paragraph whose first sentence changes here; whichever merges second is rebased on the other."

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `70f8b4d`) had no finding; its small correction is accounted for here.

- C01 — not repaired: deferred (D01)

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1 *Needs:* (cited by the description): in characteristic zero the algebraic subgroups of `𝔾_a` are trivial or `𝔾_a` | `k=ℚ`; control `k=𝔽_p` | A subgroup is the zero set of an additive polynomial; char 0: only `cX`, so `0` or `𝔾_a`. Char `p`: `X^p` additive, kernel `α_p`, neither | true as stated, and the characteristic hypothesis is needed |
| Same sentence: a unipotent group has a central normal series with quotients subgroups of `𝔾_a` | `U₃` (Heisenberg) | centre `≅𝔾_a`, quotient `𝔾_a²` with series `𝔾_a ⊂ 𝔾_a²`: three quotients, each `𝔾_a` | agrees with ReductiveGroups §5.1 as it reads at this head |
| Headline `compactFinite_dense_locallyConvex` (unchanged) | elaboration at this head; `K=1` | one warning, `sorry` at 47:8; for trivial `K` every orbit span is `ℂv`, the set is all of `E`, dense | unchanged |

The rows of the previous reports for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 *Needs:* (named in the description) | ReductiveGroups §5.1 | yes, at this head ("5.1 Unipotent groups"; Layer 5 is divided into three sections by this pull request) | yes | states the central normal series with quotients subgroups of `𝔾_a` (Milne, Proposition 14.21) |
| Downstream consumers (named in the description) | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes, on `main` ("AG2.0.9 Rationality of the good Hecke polynomials") | yes | the consumer of §5.7's rationality field |
| §2.1 and its contract (named in the description) | CompactGroupsPartII §2.1 | yes, on `main` ("2.1 G-finite vectors in Banach representations") | yes | as in the previous review |
| §2.2 and its contract (named in the description) | LieHighestWeight §9.2 | yes, at this head ("9.2 Reductive enveloping centers and the actual invariant maps") | yes | as in the previous review |

- Pull request text: the live description was read in full (three passages name this roadmap). Against the folder's change from the merge base (README 39 lines, `Suggested.lean` 8 lines, 0 headings and 0 declarations added or removed, 8 layers on both sides): "no layer is divided" holds; the §4.1 *Needs:* change, the new Milne reference and the consumer citation of §AG2.0.9 are as described; the places listed for the two gap replacements (How to read the build, §§2.1 and 2.2, Layer 2's Dependencies, Downstream consumers, Scope and ownership, the contract for Tau Ceti, the docstring) are the hunks of the diff; CompactGroupsPartII does not occur in the README on `main`, so "a new supplier" is true. The title describes the pull request as a whole.
- Source locators opened: 2 (`milne` line 11884, Remark 14.24(a); `milne` line 12417, 14.63, which recalls 14.21 and 14.24). No target of the seeded sample lies in a changed passage, since the folder did not change.
- Venues verified from the publishers' records for the scope check: 4 (Bernstein–Krötz, Vogan, Lapid, Kostant).
- Cross-roadmap citations resolved: 4 (the table).
- Changes outside the folder: every path the pull request changes lies in a roadmap folder or family index it owns.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8).
- D01 checked at this head: CompactGroupsPartII's consumer entry (lines 1351–1357 of its README) still has the sentence on the supplier gap; that folder is not among this pull request's.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, GL2AutomorphicRepresentationsAndTransfer as in the previous review; nothing shared. No id cited here is dropped by an open pull request and this pull request drops none here; #3027 and #4856 conflict with this head in this folder (C01), #5417 merges cleanly.

Source independence: changed passages only; the folder did not change since `70f8b4d`, so 0 passages compared; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

Scope: mainstream mathematics — automorphic forms and real reductive groups: Bernstein–Krötz, Israel J. Math. 199 (2014); Vogan, Ann. of Math. 120 (1984); Kostant, Ann. of Math. 74 (1961); Lapid, Israel J. Math. 112 (1999), venues verified in Crossref's records; Borel–Jacquet and Flath, Proc. Sympos. Pure Math. 33 (1979), as the README gives them. No cited author is the pull request's author.

## Not verifiable

- Borel–Jacquet, §1.1, p. 189 and §4.1, p. 194 (untouched text): no readable copy, as in the previous reviews.
- The printed page numbers 285 and 299 of the Milne locators: the theorem numbers were read in the text, the printed pages were not read from the pages themselves.
- The description's totals for the whole pull request (the section-check counts) were not recounted.

## Source issues

- none

## For the human reviewers

- none
