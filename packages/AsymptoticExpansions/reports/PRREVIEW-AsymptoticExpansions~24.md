# Review of AsymptoticExpansions (pull request #3508 at e2b381d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `8925c8a`. The previous review had no finding; its small correction (the title and the "Both parts" heading) and its format note (no source locator for Borel–Ritt in a complete normed space) are both repaired, and the repair asserts nothing that could be shown false: the sentence that relates the cited theorem to the statement of 1.6 was recomputed, and the file elaborates with `sorry` as the only warning. Accepted, with no small correction and no format note. The new locator (Wasow, Theorem 3.1-1, p. 38) is in a paywalled book and was not read; the two points left for the human reviewers stand.

## Previous findings

- C01 — repaired: the title opens "AsymptoticExpansions: Borel–Ritt in a complete normed space (§1.6), Lerch's theorem (§4.4a), …", and the description's closing section is headed "All parts".
- N01 — repaired: 1.6 now reads "Locator: Wasow, *Linear Turning Point Theory*, Theorem 3.1-1, p. 38, states the case of coefficients holomorphic and bounded on a parameter region … The statement for every complete normed space is an adaptation", and References lists the book.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.6 Borel–Ritt in a complete `E`, `exists_hasAsymptoticExpansion_sector_of_complete` (route beside the new locator) | `s`-th term for `|z| ≥ 1`, `s ≥ 1`; `a_s = s!`, `s = 3`, `z = 1` | `‖a_s‖ b_s |z|^{1/4−s} ≤ ‖a_s‖/((1 + ‖a_s‖) 2^s) < 2^{−s}`; `6/(7·8) = 0.107 < 0.125` | holds | none |
| 1.6, "the statement for every complete normed space is an adaptation" of the parameter case | `E` = bounded holomorphic functions on a region `D`, sup norm; `ε = 1/z`, sector `0 < |ε| ≤ ε₀` | `E` complete (uniform limits of holomorphic functions); `‖R_N(z)‖_E = o(|z|^{−N})` is uniform on all of `D`, hence on compact subregions; `|z| ≥ 1/ε₀` is a neighbourhood for `cobounded ℂ` | the general statement covers the case the sentence describes | none |

The rows for the untouched statements stand as in the previous review, of `8925c8a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | IrregularSingularitiesOfLinearSystems §2.3 | yes, at the head of its open pull request | yes | a consumer, named in prose; its §2.3 applies AsymptoticExpansions §1.6 with `E` a complete space of bounded holomorphic functions |

- Source locators checked against the text: 0 in this round; the one locator the change adds is under "Not verifiable". Of the seeded sample only 1.6 falls in the changed passage, and its other locators are untouched.
- Library declarations opened at the pins: none new; the change names no declaration. `Asymptotics.exists_hasAsymptoticExpansion_sector` and `TendstoLocallyUniformlyOn.differentiableOn`, named beside the changed sentence, stand as opened in the previous review.
- Cross-roadmap citations resolved: 1 row above; the search for citations and Lean names found nowhere returns none. The dependency check prints `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Change since `8925c8a`: `README.md` only, 7 lines added and 1 changed (the locator sentence in 1.6 and one entry in References); no heading, layer, id or Lean declaration added, removed or renamed. Against `main`, nothing is changed outside the folder.
- Elaboration: `lake env lean TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 48 `sorry` warnings, no error and no other warning; `Suggested.lean` is unchanged since the previous review.
- Pull request text: the title and Part C of the description state the Wasow locator, the adaptation and the new reference; the counts (9 headlines, 39 → 48 `sorry`, 3 definitions) agree with the head. No sentence contradicts the head.
- Overlaps: the two other open pull requests that change this README merge cleanly with this branch; no cited id is dropped by an open pull request and this pull request drops none.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, TurningPointsAndUniformAiryExpansions, SpecialFunctionsAiry, and, by object, DispersiveHarmonicAnalysis and IrregularSingularitiesOfLinearSystems, as in the previous review; the change adds no object. The quadratic phase and the leading term of stationary phase are DispersiveHarmonicAnalysis §§10.1–10.2's; conditionally convergent Laplace forms are LaplaceTransformConditionalConvergenceAndAbscissae's; turning points are TurningPointsAndUniformAiryExpansions's; Borel–Ritt has no other owner.

Source independence: changed passages only; 1 passage (the locator sentence of 1.6) with 1 source (Wasow 1985), which could not be read, so not compared; the sentence describes the source's hypotheses in under 40 words and quotes nothing; largest share in the pull request's passages Hörmander (19 mentions, as counted in the previous review), not readable; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: 5.9 and 6.3–6.5 are the Laplace and stationary-phase theorems of Wong 1989 (Ch. IX) and Hörmander 1983 (Theorems 7.7.1–7.7.6), in the form Zworski 2012 uses in semiclassical analysis; 1.6 with Banach coefficients serves sectorial solutions at irregular singularities (IrregularSingularitiesOfLinearSystems §2.3). Rests on the README's references and those roadmaps' text.

## Not verifiable

- Wasow, *Linear Turning Point Theory* (Theorem 3.1-1, p. 38), the locator this change adds to 1.6: a Springer book behind a paywall, no legal copy found; the theorem number, the page and the README's description of its hypotheses were not checked against the text. The statement of 1.6 does not rest on it (the README gives a complete route).
- Hörmander, *The Analysis of Linear Partial Differential Operators I*; Zworski, *Semiclassical Analysis*; Wong; Grigis–Sjöstrand; Arendt–Batty–Hieber–Neubrander; Cohen: as in the previous review, not readable legally; untouched by this change.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported 19 hits on README lines 946–947, 1147–1148 and 1163–1164; all are inside fenced `text` blocks indented under a list item, where `^{…}` and `_{…}` are code.

## Source issues

- none

## For the human reviewers

- Scope: AsymptoticExpansions lists DispersiveHarmonicAnalysis as a supplier (6.3–6.4 need its §10.1) while that roadmap lists AsymptoticExpansions as a supplier (its §5.2 needs 6.1). No section needs a section that needs it; whether two roadmaps may supply each other is yours to decide.
- Not tested: Hörmander's volume has the largest share of the locators in this pull request's passages and could not be read; the wording of 5.6–5.9 and 6.3–6.5 was not compared with it. Wasow 1985 (1.6, README line 279) was not read either.
