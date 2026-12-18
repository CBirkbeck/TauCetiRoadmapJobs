# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at a9a8991)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `1fc8d0f`: the folder is unchanged, and this round read the pull request's title and description against this head. The title's 186 is the description's 139 + 47, its "51 README files and fifteen Lean files" is exact, and every sentence that names this roadmap's sections agrees with the README. No finding and no small correction; one carried format note. One deferred point stands, and one question stays with the human reviewers (Rudnick–Sarnak 1996 could not be read).

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 of its own. The second to merge renumbers its addition and its citations. The two pull requests also conflict in this README, so one is rebased on the other before either merges. (Carried.)

## Deferred findings

- D02 — stands

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

- none: the previous report, of `1fc8d0f`, had no finding and no small correction. Its format note N01 and its question are carried above.

## Verified sound

No section of the folder changed, so there is no changed *Needs:* citation to tabulate; the table of the previous review stands:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no changed section) | — | — | — | the folder is identical to `1fc8d0f` (`git diff 1fc8d0f HEAD` on the folder is empty) |

The diff changes no statement; the row below is for the statement the description cites by a clause ("AL.3.3.11's genericity clause with AL.3.1.1").

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.3.3.11, tempered `L(s,π)`, `L(s,π×π′)` holomorphic and nonzero on `Re(s)>0` (characteristic zero) | unitary unramified η; `St` of `GL₂`; `St×St`; `Γ_ℝ(s+μ)`, `Re μ≥0`; control `η‖·‖^(−1/2)` | `(1−η(ϖ)q^(−s))^(−1)`: poles on `Re s=0`; `(1−q^(−s−1/2))^(−1)`: `Re s=−1/2`; `(1−q^(−s))^(−1)(1−q^(−s−1))^(−1)`: `Re s=0,−1`; Γ poles at `−μ−2k`; control pole at `Re s=1/2` | holds on tempered inputs; the non-tempered control fails, so the hypothesis is needed | none |

The rows for the untouched statements stand as in the previous review, of `1fc8d0f`. The seeded sample (the Check for the theta-Mellin formula) does not fall in a changed passage.

- The folder since `1fc8d0f`: 0 lines changed. Against main it differs by 356 insertions and 11 deletions in `README.md` alone, 15 headings added, none removed, no layer removed, retitled or added, no Lean declaration touched.
- The title and description against this head: 139 gap declarations made citations (107 + 32) plus 47 closed by the consumers give the title's 186; the pull request changes 66 files against the merge base, 51 `README.md` and 15 `Suggested.lean`, none outside `TauCetiRoadmap/`, as the description says.
- The description's sentences on this roadmap, each read against the README: the characteristic-zero exception for AL.3.1.4, AL.3.3.9, AL.3.3.11 (Conventions, line 37) and AL.4.2.5–AL.4.2.6 (Summary) is there; the headings AL.0.3.1, AL.0.5, AL.0.6.1, AL.3.1.1 and AL.3.3.11 exist; Scope and ownership maps AL.3.10.1 → AL.0.6.1 and AL.1.5.3 → AnalyticNumberTheoryPartI §2.3a; AL.3.3.11 states that tempered representations of `GL_n(F)` are generic. The other changes to this README are list entries (*Needs:* and Dependencies lines, the downstream consumers), which the description covers as "entries added to their own lists".
- Cross-roadmap citations resolved for the description's claims: 3 (MetaplecticAutomorphicForms §§0.14–0.15 cite §AL.0.3.1; AutomorphicSpectralTheory cites §AL.0.6.1 and no longer AL.3.10.1; GanGrossPrasadUnitaryGroups cites AL.3.3.11 with AL.3.1.1), each at this head.
- Overlap leads: no cited id dropped by an open pull request, none defined only by an open revision, none dropped by this pull request; §AL.3.9.7 has two adders (N01).
- Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Deferred findings: the prefix range "§§F.0–F.6" still stands in the old lines D02 names.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII as in the previous reviews; nothing shared beyond what they record.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared with 0 sources this round; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity and prime-twist functional equation are the inputs Luo–Rudnick–Sarnak (1995) use toward Selberg's eigenvalue conjecture; AL.4.2.5–AL.5.3.3 are the Asai factors and Whittaker norms in which Beuzart-Plessis–Chaudouard–Zydor (2020, Theorems 1.1.5.1, 1.1.6.1) state Gan–Gross–Prasad and Ichino–Ikeda for unitary groups. Rests on the sources as read.

Scope: mainstream mathematics — automorphic L-functions of `GL_n`: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), read in the journal's scan; Jacquet, Contemporary Mathematics (AMS), from its running head; Mok's (2.5.9), read in arXiv v5; its Memoirs AMS 235 (2015) venue is from the reference entry, not verified here.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The description is longer than the part quoted to this review: what follows the cut (its tables among it) was not read. Its counts of units and roadmaps (106 new units in 27 suppliers, 28 consumers, 107 + 32, 3 contracts kept) were not recounted beyond the sum of the title and the file counts; the sentences about the other folders were read only where they name this roadmap's sections.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
