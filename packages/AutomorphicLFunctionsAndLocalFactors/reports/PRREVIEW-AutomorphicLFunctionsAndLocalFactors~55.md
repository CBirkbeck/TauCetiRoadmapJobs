# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `94f6fb5` (0 lines), so this round read the pull request's title and description, as far as they are quoted to the review, against this head. Every sentence they make about this roadmap agrees with the head, and the count "51 README files and twelve Lean files" is exact. No finding and no small correction; one carried format note. One deferred point stands, and one question stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 of its own. The second to merge renumbers its addition and its citations. The same holds for SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). The two pull requests also conflict in this README, so one is rebased on the other before either merges. (Carried.)

## Deferred findings

- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `94f6fb5`, had no finding and no small correction. Its format note N01 and its question are carried above; the folder is unchanged, so nothing bears on either.

## Verified sound

No section of the folder changed since `94f6fb5`, so there is no changed section citing another roadmap and no new row for the table of supplier citations (`| section | cites | found | states what is used? | note |`); the rows of the earlier reviews stand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2^{2·1} = 60`; exponent `s` for `ns`: `3·5·2 = 30`; source has `|a|^{ns}` in integral and section (CogdellColumbia lines 264–267, 279–282) | true; §1.1.3 on printed pp. 4–5, `Re(s)>1`, η unitary idele class character, as stated | none |
| AL.3.3.11, the unit the description cites for its genericity clause | `St×St` on `GL₂`: `a=a′=2`, `h=1,2`; `n=1`, η unitary unramified; complementary series `β=1/4` | poles on `Re(s)=h−(a+a′)/2 = −1, 0`; `(1−η(ϖ)q^{−s})^{−1}` pole needs `|q^{−s}|=1`, `Re(s)=0`; nontempered: pole at `2β=1/2>0` | true on `Re(s)>0`; temperedness needed; `χ∘det` on `GL₂` (non-generic) has coefficients of modulus 1, not tempered, so the genericity clause is consistent | none |
| AL.3.3.11, archimedean shifts | `ℝ`: trivial character, `I₁`; `ℂ`: `κ=1` | `Γ_ℝ(s)` pole at 0; `Γ_ℂ(s+1/2)` poles at `−1/2−k`; shift `|κ|/2 = 1/2 ≥ 0` | all poles on `Re(s)≤0`, as stated | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `94f6fb5`.

- The folder at `05a3627` is identical to the folder at `94f6fb5` (0 insertions, 0 deletions). The commits since then merge main and repair other folders of the pull request, each with a review of its own; against the merge base `72435ad` the pull request changes 51 `README.md` and 12 `Suggested.lean` files and nothing else, none outside `TauCetiRoadmap/`.
- The pull request's text against this head, for the sentences that name this roadmap:
  - "the exception of the new §§AL.3.1.4, AL.3.3.9, AL.3.3.11 and, in the Summary, AL.4.2.5–AL.4.2.6, stated in characteristic zero": the Conventions sentence names the first three, the Summary sentence all five subjects;
  - "No existing statement of a supplier is moved or renumbered", the other changes being "entries added to their own lists": the 11 old lines this folder changes are the Summary and Conventions sentences, two *Needs:* lines, four Dependencies paragraphs, the Downstream consumers paragraph and one supplier-contract line, each extended; 15 headings added, none removed, no Lean declaration touched;
  - the MetaplecticAutomorphicForms row "names §§AL.0.3.1, AL.0.5 and AL.0.6.1": all three are headings here, and that row cites them;
  - AutomorphicSpectralTheory cites "AL.0.6.1 … in place of AL.3.10.1, which that roadmap maps there; it maps AL.1.5.3 to AnalyticNumberTheoryPartI §2.3a": Scope and ownership here has both mappings; AutomorphicSpectralTheory at this head has no `AL.3.10.1` and five `AL.0.6.1`;
  - GanGrossPrasadUnitaryGroups cites "on main … AL.3.1.1" and "AL.3.3.11's genericity clause with AL.3.1.1": AL.3.1.1 is a heading at the merge base; AL.3.3.11 says of tempered representations "they are generic"; the README of GanGrossPrasadUnitaryGroups cites the two together ("use AutomorphicLFunctionsAndLocalFactors AL.3.3.11 and AL.3.1.1 at finite places");
  - "51 README files and twelve Lean files": 51 and 12; none of the twelve is this folder's.
  No sentence about this folder is contradicted, and the title names no count this folder can contradict. The quoted description carries no generated summary block.
- Cross-roadmap ids resolved: 8 (AL.0.3.1, AL.0.5, AL.0.6.1, AL.3.1.1, AL.3.3.9, AL.3.3.11, AL.3.9.7 here; the mapping lines AL.3.10.1 → AL.0.6.1 and AL.1.5.3 → AnalyticNumberTheoryPartI §2.3a).
- Source locators read against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5).
- Dependency check: `depcheck: 27 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: the prefix range "§§F.0–F.6" still stands in the old lines D02 names (the folder is unchanged).
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review; nothing shared beyond what that review records (no line of the folder changed). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.

Source independence: changed passages only; the folder has no changed passage; the 1 sampled passage (the Check of AL.3.5.1) compared with 1 source (CogdellColumbia), nothing shared beyond the formula; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The description is longer than the part quoted to this review: what follows the cut (it breaks off in the paragraph on ArithmeticLocallySymmetricSpaces), including the list of new units by supplier and any paragraph on the order with #3027, was not read.
- The totals of the title and description for the whole pull request (154 declarations, 106 new units in 27 suppliers, 28 consumers) were not recounted; this folder's share (15 new units) agrees with them. The sentences about the other folders were read only where they name this roadmap's sections; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
