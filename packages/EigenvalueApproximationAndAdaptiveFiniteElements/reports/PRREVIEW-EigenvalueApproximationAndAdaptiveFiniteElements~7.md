# Review of EigenvalueApproximationAndAdaptiveFiniteElements (pull request #3253 at 1bf553b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 69 lines changed since 48a4148: the parentheses added to the residual indicator of Layer 4 in `Suggested.lean`, and links to the two finite element suppliers in the README. The parentheses are a real correction: before them the cell integral extended over the facet term, and the definition now elaborates as the formula the README states, with the README's one-dimensional Check reproduced to four digits. The supplier links and every section they cite resolve on main. There are no small corrections and no format notes; three questions for the author are carried, and the unread sources are left to the human reviewers.

## Questions for the author

- Carried: do the theorem numbers of the Augsburg preprint of Cascón–Kreuzer–Nochetto–Siebert (Preprint 009/2007) agree with the journal version? The preprint was not reached in the earlier reviews and was not tried again here, since the change does not touch it.
- Carried: is the description in 6.2 of (6.6) and of the proof of Lemma 6.8, p. 24, of that preprint, as leaving out the case of a tolerance far above the class seminorm, taken from the preprint's text at that locator? The mathematics of the sentence was computed in an earlier review; the attribution is unread.
- Carried: is the description of the hypotheses of Boffi, Proposition 7.6, in 1.3 exact? Boffi could not be read.

## Previous findings

- The previous report (of 48a4148) had no finding (R), no small correction and no format note.
- Its three questions are untouched by this change and are carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `residualIndicatorSq` (Layer 4), elaborated shape | printed the elaborated body; `∃ a b, η² = cellSize² * a + cellSize * b` by `rfl` | body is `(cellSize² * ∫_K (f + div)²) + cellSize * ∑ₐ ∫_F jump² ∂μHE[d-1]`; the `rfl` example elaborates | equals the README formula `|K|^{2/d}‖·‖²_K + |K|^{1/d} Σ_F ‖·‖²_F` | none |
| same, against the Check of 4.2 (`(0,1)`, `u = sin πx`, P1, `N = 4, 8, 16, 32, 64`) | `Σ η_K² = h²π⁴/2 + h Σ` (each interior jump twice); error by quadrature | ratios 0.029119, 0.028112, 0.027861, 0.027799, 0.027783; README: 0.02912, 0.02811, 0.02786, 0.02780, 0.02778 | agree | none |
| same, the form before the change (facet term inside the cell integral, so weighted `h³` in `d = 1`) | `N = 4`, `N = 64` | `Σ η² = 3.3872`, `0.011897` against `8.5344`, `0.035663`; ratios 0.0734, 0.0833, not the README's | the old form was not the README's object; the change repairs it | none |
| `residualIndicatorSq`, `d = 1` Check of 4.2 | interval of length `h`, P1, `D = 1` | `cellSize = h`, `div(∇q) = 0`, `μHE[0]` counting: `h²‖f‖²_K + h(|[u_h']|²_left + |[u_h']|²_right)` | agrees with the Check | none |
| Other set integrals followed by `+` or `*` in `Suggested.lean` (efficiency of 4.2, both statements of 5.2) | read each of the 9 integrals with its context | each is parenthesised before `+`, or ends at `=` or `≤` (lower precedence than the integrand) | no second instance of the scope slip | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of 48a4148.

- Source locators checked against the text: none; the diff changes no locator and no statement of a source.
- Library declarations opened at the pin: none new; the changed definition uses only `MeasureTheory.Measure.euclideanHausdorffMeasure` and the set integral, as before.
- Cross-roadmap citations resolved: the links to GalerkinMethodsAndLagrangeFiniteElements and MixedAndNonconformingFiniteElements resolve to folders on main (a650241); on main the first has Conventions and §§1.3, 2.1, 2.2, 4.1, 4.2, 5.1, 5.2, 5.3, 6.1, 6.3, the second Conventions, §§4.1, 4.2, Layer 5 and §6.1; `SimplicialMesh.neighbor` is the same definition as in the second's `Suggested.lean`, lines 577–580.
- Automatic checks: all pass except the rule against a definition choosing its value, set aside below; no file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings, no error and no other warning. No theorem statement changed textually; the four theorems that mention the indicator (reliability and efficiency of 4.2, contraction and optimality of Layer 6) now read with the README's indicator.
- Dependency check: `depcheck: 1 roadmaps, 0 edges, 0 problem(s)`.
- Pull-request text: nothing in the title or description is contradicted by this head ("Suppliers, on main" holds for all four; 24 `sorry`; Mathlib 1b1ccf4, Tau Ceti 2fd255d); the corrected parentheses change no declaration name and need no mention.
- Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, VariationalMethods; nothing shared beyond the definitions cited as copied, whose owners are those roadmaps; the change touches no owned object.

Source independence: changed passages only: 3 passages (the overview paragraph, the scope paragraph, the docstring of the indicator) compared with 1 source (ErnGuermondII, §34.3), none shared; largest share ErnGuermondII, 32 of 81 locators; contents not compared again (no layer added, removed or reordered). Boffi, Cascón–Kreuzer–Nochetto–Siebert, Verfürth, Brenner–Scott and Bartels could not be read.

Research link: Layers 2–3 state the Babuška–Osborn (1991) spectral approximation theory as surveyed by Boffi (2010); Layer 5 the Prager–Synge and equilibrated-flux estimates; Layer 6 the contraction and optimal rate of Cascón–Kreuzer–Nochetto–Siebert (2008). Rests on the README's references and ErnGuermondII lines 5962–6058, 13214–13270, 15763–15912.

## Not verifiable

- Cascón–Kreuzer–Nochetto–Siebert, Augsburg Preprint 009/2007, Verfürth 2013, Boffi 2010, Brenner–Scott 2008, Bartels 2015, and the Springer edition of Ern–Guermond II page by page: as in the previous reviews; the change touches none of their locators.

Automatic checks set aside as false positives: the check that a definition must not pick its value by choice, raised for the neighbouring cell across a facet: in a conforming mesh that cell is unique, the docstring says why, and the definition is the supplier's, copied verbatim.

## Source issues

- **Misprint** in ErnGuermondII at (34.28), §34.4 (open-archive version, page 128): the source says the error is bounded by a constant times the class seminorm times the cardinality difference to the power minus one over s; it should be to the power minus s; affects a stated result.

## For the human reviewers

- **Licence.** Five proved declarations carry the names of `NASC/VariationalEigenproblems.lean` in the pull request author's own repository `bjbraams/lean-NASC` at commit 92a6dba; the README's section on prior formalization states Apache License 2.0; the repository was not opened.
- **Not tested.** Boffi 2010, the only source of most locators of Layers 1–3, could not be read; its sections 7, 9, 10 are cited in Layers 1, 2, 3 in that order, so the arrangement was not compared.
- **Sources.** Cascón–Kreuzer–Nochetto–Siebert is cited by the numbering of an Augsburg preprint that could not be reached, and 6.2 says its proof of Lemma 6.8 omits a step; Verfürth, Brenner–Scott and Bartels are paywalled.
- **Sources.** Ern–Guermond II is cited by Springer's printed pages; the text read is the authors' open-archive copy, whose pages differ, so the pages are confirmed only to the chapter ranges.
