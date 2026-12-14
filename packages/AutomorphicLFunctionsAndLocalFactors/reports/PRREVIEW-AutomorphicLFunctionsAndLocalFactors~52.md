# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35` (0 lines), so this round read the pull request's title and description against this head. Every sentence they make about this roadmap agrees with the head: the 15 new units, the characteristic-zero exception added to the Summary and the Conventions, the two newly cited roadmaps, the source locators and the order with #3027. No finding and no small correction; one carried format note. One point stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). The description already states the order with #3027. (Carried.)

## Deferred findings

- D01 — stands
- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `a3c0f35`, had no finding and no small correction. Its format note N01 and its question are carried above; the folder is unchanged, so nothing bears on either.

## Verified sound

No section of the folder changed since `a3c0f35`, so there is no changed section citing another roadmap and no new row for the table of supplier citations; the rows of the previous review stand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2^{2·1} = 60`; exponent `s` instead of `ns`: `3·5·2 = 30`; source has `|a|^{ns}` in the Mellin integral and in the section (CogdellColumbia lines 264–267, 279–282) | true; §1.1.3 runs over printed pp. 4–5, `Re(s)>1`, η a unitary idele class character, as the README states | none |
| AL.3.5.1, central character (same unit) | `g ↦ zg`, substitute `a ↦ az⁻¹` | `|det zg|^s = |z|^{ns}|det g|^s`; the integral gains `|z|^{−ns}η(z)^{−1}`; product `η(z)^{−1}` | true, as the API bullet states | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `a3c0f35`.

- The folder at `7ca2867` is identical to the folder at `a3c0f35` (0 insertions, 0 deletions). The files changed outside it since then lie in 11 other roadmap folders of this pull request, each with a review of its own; the pull request changes no file other than a `README.md` or `Suggested.lean` of the 51 folders it names.
- The pull request's text against this head, computed against `main` (merge base `66d1f26`):
  - title "149" equals the description's 128 citations plus 21 statements of the consumer;
  - "106 new units in 27 supplier roadmaps": the list under "New units" has 27 roadmaps and sums to 106, with 15 for this roadmap, which are the 15 headings this folder adds (none removed, no layer retitled);
  - "51 README files and eight Lean files": 51 and 8 files changed; none of the eight is this folder's;
  - the exception "stated in characteristic zero" for AL.3.1.4, AL.3.3.9 and AL.3.3.11, and in the Summary also AL.4.2.5–AL.4.2.6: the Conventions sentence names the first three, the Summary sentence all five subjects;
  - "ZerosOfLFunctions and LFunctions" as roadmaps this README cites for the first time: neither is named in the README on `main`; the Layer AL.3 dependencies now cite LFunctions §0.1 and ZerosOfLFunctions §§0.2–0.3 and 1.2, with AdelicAlgebraicGroups §§2.2–2.4;
  - the source sentence (AL.3.3.9 Zelevinsky and Tadić, AL.3.3.10 Jacquet–Piatetski-Shapiro–Shalika through Cogdell, AL.3.8.3 Leslie §1.5.4; the first three works added to the references): Zelevinsky 1980, Tadić and Jacquet–Piatetski-Shapiro–Shalika are among the reference entries the head adds, and Cogdell's Fields lectures and Leslie are on `main` already;
  - the sentences of other folders that name this roadmap's ids (AL.0.3.1, AL.0.5, AL.0.6.1, AL.3.1.1, the genericity clause of AL.3.3.11): each id is a heading at this head, and Scope and ownership maps AL.3.10.1 to AL.0.6.1;
  - the paragraph on #3027: its head has "AL.3.3.8a The exponent bound for unitary generic representations", "AL.3.9.7 The local converse theorem for `GL(n)`" and a Zelevinsky (1980) reference entry, as the paragraph says, and the order is stated (#3027 is rebased on this one).
  No sentence about this folder is contradicted and no change of the folder is left unstated.
- Source locators read against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5).
- Dependency check: `depcheck: 29 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: ArtinRepresentations §2.4 (*Higher-rank local constants and local root numbers*) is still the only owner of the higher-rank constants on `main`; the prefix range "§§F.0–F.6" still stands in the old lines D02 names.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous review; nothing shared beyond what that review records (no line of the folder changed). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.

Source independence: changed passages only; the folder has no changed passage; the 1 sampled passage (the Check of AL.3.5.1) compared with 1 source (CogdellColumbia), nothing shared beyond the formula; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the head of #3027 were not trial-merged again; the description's account of where the two heads meet was checked against the headings and references of #3027's head only.
- The description's sentences about the other folders of the pull request were read only where they name this roadmap's sections; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
