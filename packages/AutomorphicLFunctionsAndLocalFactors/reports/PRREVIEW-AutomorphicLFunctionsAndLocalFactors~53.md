# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7ca2867` (0 lines), so this round read the pull request's title and description, as far as they are quoted to the review, against this head. Every sentence they make about this roadmap agrees with the head, including the new sentence on the suppliers of GanGrossPrasadUnitaryGroups §3.1. No finding and no small correction; one carried format note. One deferred point is now settled by the change in GanGrossPrasadUnitaryGroups; one question stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## Deferred findings

- D01 — resolved: GanGrossPrasadUnitaryGroups §3.1 now states the epsilon identities itself, citing ArtinRepresentations §§2.4 and 6.3 on main; AL.4.2.5 states none and is cited for Asai factors only.
- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `7ca2867`, had no finding and no small correction. Its format note N01 and its question are carried above; the folder is unchanged, so nothing bears on either.

## Verified sound

No section of the folder changed since `7ca2867`, so there is no changed section citing another roadmap and no new row for the table of supplier citations (`| section | cites | found | states what is used? | note |`); the rows of the earlier reviews stand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2^{2·1} = 60`; exponent `s` for `ns`: `3·5·2 = 30`; source has `|a|^{ns}` in integral and section (CogdellColumbia lines 264–267, 279–282) | true; §1.1.3 on printed pp. 4–5, `Re(s)>1`, η unitary idele class character, as stated | none |
| AL.1.3.1 (3.29) with AL.1.4.3 at `F=ℂ`, as GanGrossPrasadUnitaryGroups §3.1 now cites them | angular character of weight `κ=1`, `ψ_β` with `β=i` (trivial on `ℝ`), `s=1/2` | AL.1.4.3: `i^{|κ|}=i`; (3.29): `|i|^0·ω(i)·i = i·i = −1`; square `(−1)² = 1`; with `β=1`: `i² = −1` | consistent: the cited sections give the product 1 exactly for the `ψ_E` trivial on `F` that §3.1 fixes | none |
| AL.4.2.5, second Check (the unit GanGrossPrasadUnitaryGroups cites under its new label) | `m=1`, `μ|F^×=1` | `As⁺(μ)=1`, `L=ζ_F(s)`; `As⁻(μ)=η`; adjoint of `U(1)` is `L(s,η)`, sign `(−1)^1` selects `As⁻` | true; the unit states Asai factors and no epsilon identity, as the new label says | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `7ca2867`.

- The folder at `94f6fb5` is identical to the folder at `7ca2867` (0 insertions, 0 deletions). The files changed outside it since then are the READMEs of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups, each with a review of its own; the pull request changes 51 `README.md` and 8 `Suggested.lean` files and nothing else.
- The pull request's text against this head (merge base `66d1f26`), for the sentences that name this roadmap:
  - "the exception of the new §§AL.3.1.4, AL.3.3.9, AL.3.3.11 and, in the Summary, AL.4.2.5–AL.4.2.6, stated in characteristic zero": the Conventions sentence names the first three, the Summary sentence all five subjects;
  - the MetaplecticAutomorphicForms row "names §§AL.0.3.1, AL.0.5 and AL.0.6.1": all three are headings here, and that row cites them;
  - AutomorphicSpectralTheory cites "AL.0.6.1 … in place of AL.3.10.1, which that roadmap maps there; it maps AL.1.5.3 to AnalyticNumberTheoryPartI §2.3a": Scope and ownership here has both mappings; AutomorphicSpectralTheory at this head has no `AL.3.10.1` and five `AL.0.6.1`;
  - GanGrossPrasadUnitaryGroups cites "on main … AL.3.1.1" and "AL.3.3.11's genericity clause with AL.3.1.1", and for its §3.1 "ArtinRepresentations §§2.4, 6.3 and NonordinaryCMSpecialValues §1.3": AL.3.1.1 is a heading at the merge base; AL.3.3.11 says of tempered representations "they are generic"; the three cited sections are headings on main; the *Needs:* line of §3.1 names them;
  - "51 README files and eight Lean files": 51 and 8; none of the eight is this folder's, and the folder's change adds 15 headings, removes none and touches no Lean declaration.
  No sentence about this folder is contradicted. The quoted description carries no generated summary block.
- Cross-roadmap ids resolved: 9 (AL.0.3.1, AL.0.5, AL.0.6.1, AL.1.3.1, AL.1.4.3, AL.3.1.1, AL.3.3.11, AL.4.2.5 here; ArtinRepresentations §2.4 read on main, with its extension to Weil–Deligne pairs).
- Source locators read against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5).
- Dependency check: `depcheck: 24 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: no sentence of this README speaks of epsilon identities of AL.4.2.5, and the eleven citations of AL.4.2.5 in GanGrossPrasadUnitaryGroups now read "conjugate-dual parameters and signed Asai factors"; the prefix range "§§F.0–F.6" still stands in the old lines D02 names.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review; nothing shared beyond what that review records (no line of the folder changed). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.

Source independence: changed passages only; the folder has no changed passage; the 1 sampled passage (the Check of AL.3.5.1) compared with 1 source (CogdellColumbia), nothing shared beyond the formula; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The description is longer than the part quoted to this review: the list of new units by supplier, the sentence on the roadmaps this README cites for the first time and the paragraph on the order with #3027, which the previous review read, lie after the cut and were not read again.
- The description's sentences about the other folders of the pull request were read only where they name this roadmap's sections; each folder has its own review. Whether GanGrossPrasadUnitaryGroups §3.1 derives its identities correctly from the sections it cites belongs to that folder's review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
