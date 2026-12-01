# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at 48a4148)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 6 lines changed since ce61a7b, two entries of the References; the previous report had no finding and no other remark. The new statement that the Ern–Guermond II pages are those of the Springer edition agrees with the publisher's chapter page ranges for all twenty page locators; the new details of the Augsburg preprint could not be checked, because the repository refused the connection. There are no small corrections and no format notes; three questions for the author are carried, and the unread sources are left to the human reviewers.

## Questions for the author

- The References now give the Augsburg preprint of Cascón–Kreuzer–Nochetto–Siebert as dated 22 May 2007, with 29 pages, in OPUS Augsburg. The page locators of 6.1 and 6.2 (up to p. 24) fit a text of 29 pages, but the repository refused every connection and the preprint was not read. Do its theorem numbers agree with the journal version (the question carried from the earlier reviews)?
- Carried: is the description in 6.2 (README lines 536–539) of (6.6) and of the proof of Lemma 6.8, p. 24, of that preprint, as leaving out the case of a tolerance far above the class seminorm, taken from the preprint's text at that locator? The mathematics of the sentence was computed in the previous review; the attribution is unread.
- Carried: is the description of the hypotheses of Boffi, Proposition 7.6, in 1.3 exact? Boffi could not be read.

## Previous findings

- The previous report (of ce61a7b) had no finding (R), no small correction and no format note.
- Its first question (the attribution to (6.6)) — not answered by this change; carried above.
- Its second question (preprint against journal numbering) — partly answered: "theorem numbers and pages are cited from the open preprint, Preprint 009/2007 … (22 May 2007, 29 pp., in the university's open-access repository OPUS Augsburg)" (README lines 791–794); the preprint remains unread.
- Its third question (Boffi, Proposition 7.6) — untouched; carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| References: Ern–Guermond II pages are the Springer edition's | publisher's chapter ranges: Ch. 34 pp. 141–156, Ch. 47 pp. 319–332, Ch. 48 pp. 333–344, Ch. 52 pp. 393–404; open-archive copy: 117–130, 265–276, 277–286, 327–336 | README pages 146–148, 151, 152, 153, 154–155; 328; 334, 334–335, 339; 400, 401, 402–403, 404: all 20 locators inside the Springer ranges, all outside the open-archive ranges | new sentence true to chapter-range precision | none |
| same, by position inside the chapter | Theorem 34.12 (open copy p. 121), Theorem 48.8 (p. 282), Theorem 52.6 (pp. 332–333), Example 47.13 (pp. 272–273) | linear interpolation gives Springer 146, 339, 399–400, 327–328; README has 146, 339, 400, 328 | consistent | none |
| 6.2 optimal rate, exponent `-s` against the `-1/s` of (34.28), cited by the changed entry | `u = x(1 - x)/2`, P1, uniform meshes, `s = 1/2`, `N = 1, 10, 100` added cells | error `0.28868/(N + 1)`; over `0.28868 N^{-1/2}`: 0.50, 0.29, 0.099 (bounded); over `0.28868 N^{-2}`: 0.5, 9.1, 99 (unbounded) | `-s` holds, `-1/s` fails; README's remark on the source stands | none |
| References: preprint "22 May 2007, 29 pp." | page locators into it: 7, 16, 17, 18, 21, 22, 24 | largest cited page 24 ≤ 29 | consistent; date, length and host unread | question |

The rows of the previous reviews for the untouched statements stand as in the previous review, of ce61a7b.

- Source locators checked against the text: 20 page locators of Ern–Guermond II against the chapter page ranges of the Springer edition (Crossref records of chapters 34, 47, 48, 52) and against the open-archive copy (ErnGuermondII lines 5485–6105, 12677–13201, 13201–13612, 15515–15960); (34.28) read again at ErnGuermondII line 6055.
- Library declarations opened at the pin: none; the diff changes no statement, no Lean and no library claim.
- Cross-roadmap citations resolved: none in the changed passage; the citation list computed for this head has no unresolved cross-roadmap citation.
- Automatic checks: all pass except the rule against a definition choosing its value, set aside below; no file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings, no error and no other warning. No statement changed, so the one-tactic probe and the comparison of section binders of the earlier reviews stand.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Pull-request text: nothing in the title or description is contradicted by this head (27 named headlines, 24 `sorry`, suppliers unchanged); the two bibliographic clarifications need no mention there.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, VariationalMethods, EigenvalueIterations, ApproximationSpaces; as in the previous review, Pietsch's approximation quasi-norms are ApproximationSpaces' (cited), otherwise nothing shared; the change touches no owned object.

Source independence: changed passages only: 2 passages (the two reference entries) compared with 1 source (ErnGuermondII, title page and chapter headings), none shared; largest share ErnGuermondII, 32 of 81 locators; contents not compared again (no layer added, removed or reordered). Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5962–6058, 13214–13270, 15763–15912.

## Not verifiable

- Cascón–Kreuzer–Nochetto–Siebert, Augsburg Preprint 009/2007 (its date, length and host as now stated, and every locator into it): the Augsburg repository refused the connection, the publisher's page for the journal version refuses access, and no other legal copy was found.
- The Springer edition of Ern–Guermond II page by page: paywalled; the printed pages were checked only against the publisher's chapter page ranges and by position inside each chapter.
- Verfürth 2013, Boffi 2010, Brenner–Scott 2008, Bartels 2015: as in the previous reviews.

Automatic checks set aside as false positives: the check that a definition must not pick its value by choice, raised for the neighbouring cell across a facet: in a conforming mesh that cell is unique, the docstring says why, and the definition is the supplier's, copied verbatim.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba; the README's section on prior formalization states Apache License 2.0; the repository was not opened.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3, could not be read; its sections 7, 9, 10 are cited in Layers 1, 2, 3 in that order, so the arrangement was not compared.
- **Sources.** Cascón–Kreuzer–Nochetto–Siebert is cited by the numbering of an Augsburg preprint (README lines 791–794) that could not be reached, and 6.2 says its proof of Lemma 6.8 omits a step; Verfürth, Brenner–Scott and Bartels are paywalled.
- **Sources.** Ern–Guermond II is cited by Springer's printed pages (README lines 780–781); the text read is the authors' open-archive copy, whose pages differ, so the pages are confirmed only to the chapter ranges.
