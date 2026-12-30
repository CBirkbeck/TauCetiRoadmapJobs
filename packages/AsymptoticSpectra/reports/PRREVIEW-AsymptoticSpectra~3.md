# Review of AsymptoticSpectra (pull request #10399 at 258f334)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 49 lines changed since `ac14a91` found no finding. `Suggested.lean` now states the three results of §§2.3–2.4 for Tau Ceti's fractional chromatic number of the complement, and the linear programme in `fracCliqueCover_spec` has exactly that value (proved in a Lean probe, and computed on five graphs). There is one small correction and three format notes, two of them on text this pull request does not touch; none blocks. One survey locator is still unverified, for the human reviewers.

## C01 — The list of what the roadmap takes from Tau Ceti does not name the fractional chromatic number

A reader who looks up the roadmap's library suppliers in one place does not learn that §§2.3–2.4 now rest on a Tau Ceti definition. The `*Needs:*` line of 2.3 (`TauCetiRoadmap/AsymptoticSpectra/README.md`, lines 524–526) names “Tau Ceti `SimpleGraph.fractionalChromaticNumber`”, and `Suggested.lean` imports its module, but `### From Tau Ceti` under `## Exact supplier contracts` (lines 889–900) still lists only `Matrix.exists_eq_mul_fin_rank` and `Matrix.kroneckerPower`.

Add one entry there: `SimpleGraph.fractionalChromaticNumber` (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`), the infimum of the total weights of the fractional colourings, taken at the complement; used in 2.3 and 2.4.

## N01 — `fracCliqueCover G` is in code font but is no longer a declaration

After this change §2.3 says the name “stands for” `Gᶜ.fractionalChromaticNumber`, which is clear; the remaining uses in code font (§2.4, the Examples, the ownership paragraph) could be read as a declared name. Writing it there without backticks, or as `χ_f(Gᶜ)`, would remove the doubt. A matter of taste.

## N02 — Untouched text: README.md's Checks and references retain drafting commentary

Not this pull request's text, and for a separate change: “checked on 17³ sampled triples” (§1.1, line 187), “all fields checked on the 27 polynomials” (§1.3, line 304), “no source read proves it” (§2.4, line 534) and “Not consulted” (References, lines 936 and 938) describe how the text was written and not the mathematics.

## N03 — Untouched text: README.md's Conventions derive `φ n = n` without naming the unit law

Not this pull request's text, and for a separate change: “From additivity and monotonicity” (Conventions, line 51) also uses `φ 1 = 1`, which the definition supplies; “From the defining laws” would be exact. In the same category, the ownership paragraph (lines 818–819) cites LovaszThetaFunction 5.3 for `ϑ(C₅) = √5`, where 5.3 states `Θ(C₅) = √5` and 4.1 gives the theta value; the other open pull request on this roadmap by the same author addresses that citation, and the two heads merge cleanly.

## Previous findings

The previous report, of `ac14a91`, had no finding (no R-numbered remark). Its other remarks:

- C01 (Lean signatures still used the local definition) — repaired: `Suggested.lean` imports `TauCeti.Combinatorics.SimpleGraph.Coloring.Fractional.Basic`, the local `fracCliqueCover` is gone, and lines 301, 304, 309, 315 and 317 use `Gᶜ.fractionalChromaticNumber`. The repair leaves the supplier list incomplete (C01 above).
- C02 (theta citation in the ownership paragraph) — not repaired, untouched text: “`ϑ(C₅) = √5` and multiplicativity are LovaszThetaFunction 5.2, 5.3 and 3.2”. Carried in N03.
- N01 (drafting commentary) — not repaired, untouched text. Carried as N02.
- N02 (unit law in Conventions) — not repaired, untouched text. Carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 identification: clique-supported cover infimum = `Gᶜ.fractionalChromaticNumber` | Empty graph, K₁, edgeless E₂, K₂, C₅ | Cover infimum 0, 1, 2, 1, 5/2; χ_f of complement (empty, K₁, K₂, E₂, C₅) 0, 1, 2, 1, 5/2 | Equal; general equality proved in Lean, no `sorry` | None |
| `fracCliqueCover_spec` (first clause, least element) | Empty vertex type; C₅ | Empty: totals are `x ∅ ≥ 0`, least 0 = χ_f; C₅: five edges at 1/2 total 5/2 = χ_f(C₅) | True; `simp` does not close it | None |
| `fracCliqueCover_spec` (second clause, packing) | Empty vertex type; C₅ with y ≡ 1/2; E₂ with y ≡ 1 | Empty: only total 0; C₅: each edge 1/2+1/2 ≤ 1, total 5/2; E₂: singletons ≤ 1, total 2 = χ_f(K₂) | Greatest value equals χ_f of complement | None |
| `fracCliqueCover_mem_asymptoticSpectrum` for `G ↦ χ_f(Gᶜ)` | 0, 1, C₅ + K₁, C₅ · C₅, E₂ ≼ C₅ ≼ E₃ | 0; 1; 7/2 = 5/2 + 1; 25/4 = (5/2)²; 2 ≤ 5/2 ≤ 3 | Laws hold on instances; `simp` makes no progress | None |
| `asympRank_cohomLE` | Empty graph, K₂, E₂, C₅ | R(Gⁿ) = 0, 1, 2ⁿ: limits 0, 1, 2 = χ_f(complement); C₅: covers 3, 8 against 5/2, 25/4, roots 3, √8 ≈ 2.83 decreasing toward 5/2 | Consistent; `rfl` fails | None |
| Support condition (wrong model: no restriction to cliques) | E₂ | Whole set at weight 1 totals 1, but is not a coclique of K₂; Tau Ceti's definition excludes it too, value 2 | Wrong model excluded by both | None |

The rows of the previous review for statements this change does not touch stand as in the previous review, of `ac14a91`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ConvexAnalysisAndDuality 5.3 | Yes, on main, README line 930 | Yes | Attained primal and dual optima of a feasible bounded standard-form programme; unchanged by this change. |
| 2.3 | ApproximationGuarantees 1.1 | Yes, on main, README line 78 | Yes | Fractional covers of a set system; the copied predicate is the one in the Lean statement. |
| 2.4 | ApproximationGuarantees 1.2 | Yes, on main, README line 99 | Yes | Greedy sequences and the harmonic bound; text of 2.4 unchanged, only its Lean signature. |

- Lean: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else; the three changed declarations printed with `#check @name` keep `[Fintype V] [DecidableEq V]` (the bundled graph supplies both instances); one-tactic probes (`simp`, `simp`, `rfl`) close none of them.
- Pinned declarations opened: `SimpleGraph.IsFractionalColoring`, `SimpleGraph.fractionalChromaticNumber`, `fractionalChromaticNumber_def`, `isFractionalColoring_iff_isFractionalCover`, `fractionalChromaticNumber_eq_zero_of_isEmpty`, `fractionalChromaticNumber_mono_of_hom` (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`); `TauCeti.IsFractionalCover` (`TauCeti/Combinatorics/SetFamily/FractionalCover.lean`). The three Fractional files hold no duality, additivity or strong-product theorem, so none of the three targets is already proved at the pin.
- Sources: the change adds or alters no locator; the two seeded sections it falls in (2.3, 2.4) keep the Zuiddam 2019 locators the previous review read. No locator re-read in this round.
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check; the dependency and section checks, run again, are below. None set aside.
- Record: no heading, layer or item removed; one Lean declaration removed (`fracCliqueCover`, a definition the pinned Tau Ceti now provides, with its description kept in §2.3). No file changed outside the folder other than the pull request's own fingerprint record. `core = true` present.
- Fingerprints: `AsymptoticSpectra.2.3` and `AsymptoticSpectra.2.4`, both recorded and read as editorial. Correct: hypotheses and conclusions are unchanged and the value in the statements is equal to the former local definition for every finite vertex type (the Lean probe), so a completion of the earlier text carries over through that equality.
- Pull request's text: title and description agree with the head (the section names Tau Ceti's definition, the file imports its module and states §§2.3–2.4 for it, the local copy is gone).
- Filed text: none found.

```text
depcheck: 162 roadmaps, 1129 edges, 0 problem(s)
sections: 0 finding(s) against f9e444c17af5 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: as in the previous review, read BilinearComplexityAndBorderRank, LovaszThetaFunction and GroupTheoreticMatrixMultiplication on main and CocliquesColouringsAndTheta at its open head; fractional colourings are owned by Tau Ceti's library (cited now, not restated), clique-cover duality and its spectral properties by AsymptoticSpectra; no other roadmap on main uses the name `fracCliqueCover`; nothing else shared. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only — 2 passages (the rewritten opening of §2.3 and the docstring of `fracCliqueCover_spec`) compared with 2 texts (the pinned Tau Ceti docstrings and Zuiddam 2019 §5.2.1 as the previous review read it), none shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's graph headlines connect Strassen's spectral duality to Shannon capacity. Zuiddam 2019, Remark 1.2 and §5.2.1, identify the fractional clique cover as a spectral point, the largest spectral value and the asymptotic clique cover; these are the affected targets (README and that source).

Scope: mainstream mathematics — this change adds no target, section or source; it corrects a library reference in finite-graph theory. The affected results appear in Zuiddam, Combinatorica 39 (2019), verified on the publisher's page in the previous review. No personal mathematics is introduced; native finite graphs and fractional colourings already exist.

## Not verifiable

- Wigderson–Zuiddam survey, Example 3.39, p. 45 (cited in untouched text of §§2.3–2.4): not read in this round; the previous review could not obtain it through the sources service. Zuiddam 2019 supports the same claims.

## Source issues

- none

## For the human reviewers

- Not tested: the survey's Example 3.39 and its page number (README §§2.3 and 2.4) were not checked against the text; the graph claims were checked in Zuiddam 2019 by the previous review.
