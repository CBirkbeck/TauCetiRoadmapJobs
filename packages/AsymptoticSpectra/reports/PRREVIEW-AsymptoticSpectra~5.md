# Review of AsymptoticSpectra (pull request #10399 at c32de37)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `258f334` found no finding. The one small correction of the previous review is repaired: the list of what the roadmap takes from Tau Ceti now names `SimpleGraph.fractionalChromaticNumber`, with the file that holds it at the pin and a description that agrees with the pinned definition. Three format notes are carried, two of them on text this pull request does not touch; none blocks. One survey locator is still unverified, for the human reviewers.

## N01 — `fracCliqueCover G` is in code font but is not a declaration

§2.3 says the name “stands for” `Gᶜ.fractionalChromaticNumber`, which is clear; the remaining uses in code font (§2.4, the Examples, the ownership paragraph) could still be read as a declared name. Writing it there without backticks, or as `χ_f(Gᶜ)`, would remove the doubt. A matter of taste.

## N02 — Untouched text: README.md's Checks and references retain drafting commentary

Not this pull request's text, and for a separate change: “checked on 17³ sampled triples” (§1.1, line 187), “no source read proves it” (§2.4) and “Not consulted” (References) describe how the text was written and not the mathematics. The other open pull request on this roadmap by the same author addresses the sampled Checks.

## N03 — Untouched text: README.md's Conventions derive `φ n = n` without naming the unit law

Not this pull request's text, and for a separate change: “From additivity and monotonicity” (Conventions) also uses `φ 1 = 1`; “From the defining laws” would be exact. In the same category, the ownership paragraph (lines 818–819) cites LovaszThetaFunction 5.3 for `ϑ(C₅) = √5`, where 4.1 gives the theta value; the other open pull request on this roadmap addresses that citation, and the two heads merge cleanly.

## Previous findings

The previous report, of `258f334`, had no finding (no R-numbered remark). Its other remarks:

- C01 (the Tau Ceti supplier list did not name the fractional chromatic number) — repaired: “`SimpleGraph.fractionalChromaticNumber` (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`): the infimum of the total weights of the fractional colourings, taken at the complement; used in 2.3 and 2.4.” No new problem introduced.
- N01 (code font for `fracCliqueCover`) — not repaired; carried as N01.
- N02 (drafting commentary) — not repaired, untouched text; carried as N02.
- N03 (unit law in Conventions; theta citation) — not repaired, untouched text; carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New supplier entry: `SimpleGraph.fractionalChromaticNumber` is the infimum of total weights of fractional colourings, used at `Gᶜ` in 2.3 and 2.4 | Empty vertex type; G = K₂; G = E₂ (edgeless); G = C₅ | Pinned body `sInf {t \| ∃ w, G.IsFractionalColoring w ∧ ∑ s, w s = t}`. At `Gᶜ`: 0; 1 (whole set, coclique of E₂); 2 (singletons only in K₂); 5/2. Clique-cover value of G: 0, 1, 2, 5/2 | Entry agrees with the pinned definition and with §2.3 | None |
| Where the entry says it is used | §2.3 `*Needs:*` line; `Suggested.lean` | 2.3 names it on its needs line; the Lean file uses `Gᶜ.fractionalChromaticNumber` in the three declarations of 2.3 and 2.4 (lines 301, 304, 309, 315, 317) | True | None |

The rows of the previous review for statements this change does not touch stand as in the previous review, of `258f334`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ConvexAnalysisAndDuality 5.3 | Yes, on main, “5.3 Linear programming” | Yes | Unchanged by this change; the heading resolved again on main. |
| 2.3 | ApproximationGuarantees 1.1 | Yes, on main, “1.1 Covers and fractional covers” | Yes | Unchanged by this change. |
| 2.4 | ApproximationGuarantees 1.2 | Yes, on main, “1.2 Greedy sequences and the harmonic bound” | Yes | Unchanged by this change. |

- Change read: 3 added lines, all in `### From Tau Ceti` under `## Exact supplier contracts` of `TauCetiRoadmap/AsymptoticSpectra/README.md`; no section, target, source, locator or Lean statement added or changed.
- Pinned declarations opened: `SimpleGraph.IsFractionalColoring` and `SimpleGraph.fractionalChromaticNumber` with `fractionalChromaticNumber_def` (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`); the file exists at the pin under the path the entry gives.
- Lean: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else; no statement changed since `258f334`.
- Sources: the change adds or alters no locator; none re-read in this round. The seeded sample does not fall in the changed passage.
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check; the dependency and section checks, run again, are below. None set aside.
- Record: no heading, layer or item removed; no file changed outside the folder other than the pull request's own fingerprint record; `core = true` present.
- Fingerprints: `AsymptoticSpectra.2.3` and `AsymptoticSpectra.2.4`, both recorded and read as editorial, as in the previous review; the three added lines change no further fingerprint. Pull request's text: title and description agree with the head; the new list entry records the supplier the description already names.
- Filed text: none found.

```text
depcheck: 165 roadmaps, 1145 edges, 0 problem(s)
sections: 0 finding(s) against f9e444c17af5 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: as in the previous review, read BilinearComplexityAndBorderRank, LovaszThetaFunction and GroupTheoreticMatrixMultiplication on main and CocliquesColouringsAndTheta at its open head; fractional colourings are owned by Tau Ceti's library (cited, not restated), clique-cover duality and its spectral properties by AsymptoticSpectra; nothing else shared. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only — 1 passage (the new supplier entry) compared with 1 text (the pinned Tau Ceti docstring of the definition); the shared words are the definition's standard description, a dozen words the mathematics forces; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's graph headlines connect Strassen's spectral duality to Shannon capacity. Zuiddam 2019, Remark 1.2 and §5.2.1, identify the fractional clique cover as a spectral point, the largest spectral value and the asymptotic clique cover; these are the affected targets (README and that source).

Scope: mainstream mathematics — this change adds no target, section or source; it corrects a library reference in finite-graph theory. The affected results appear in Zuiddam, Combinatorica 39 (2019), verified on the publisher's page in the previous review. No personal mathematics is introduced; native finite graphs and fractional colourings already exist.

## Filed text

Filed text: none found.

## Not verifiable

- Wigderson–Zuiddam survey, Example 3.39, p. 45 (cited in untouched text of §§2.3–2.4): not read in this round; an earlier review could not obtain it through the sources service. Zuiddam 2019 supports the same claims.

## Source issues

- none

## For the human reviewers

- Not tested: the survey's Example 3.39 and its page number (README §§2.3 and 2.4) were not checked against the text; the graph claims were checked in Zuiddam 2019 by an earlier review.
