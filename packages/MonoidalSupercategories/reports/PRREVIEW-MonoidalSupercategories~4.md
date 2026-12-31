# Review of MonoidalSupercategories (pull request #9587 at 88d5c61)
**Verdict:** accepted

**Summary.** Accepted: the docstring changes introduce no mathematical change, and the previous small correction and format note are repaired. There are no findings, small corrections or format notes. The stated permission to integrate the external formalization remains for a human to verify.

## Previous findings

- R01 — repaired: README §0.4, lines 182–183, still assumes a finite homogeneous basis for the dual-basis assertion and makes its existence an extra hypothesis over a general ring.
- R02 — repaired: `Suggested.lean`, lines 10–12, explicitly leaves the Koszul braiding and dependent constructions in the README; the file contains no admitted data.
- C01 — repaired: the description now names the four retained declarations and the trace-change theorem; its account of the library inputs no longer mentions `CliffordAlgebra`.
- N01 — repaired: `Suggested.lean`, lines 10–17, uses timeless wording and removes the stray indentation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 Koszul braiding, cited by the changed docstring | Rank-one homogeneous ℤ-modules, parities `(0,0),(0,1),(1,0),(1,1)`; odd lines over 𝔽₂ | Koszul coefficients `(1,1,1,−1)` versus unsigned `(1,1,1,1)`; double braiding always `1`; over 𝔽₂ both odd coefficients equal `1` | Distinguishes the missing signed construction from the inherited monoidal structure | none |

The rows for the untouched statements stand as in the previous review, of `642a9d9`.

- Sources: BE Definition 1.1, the braiding and product after Example 1.2 (printed pp. 3–4), Definition 1.4 (p. 4), and BSW-F Remark 10.8 checked; no sampled statement changed.
- Pinned declarations opened: Mathlib `CategoryTheory/GradedObject/Monoidal.lean:584` and `CategoryTheory/Enriched/Basic.lean:59`; Tau Ceti `Algebra/Algebra/Frobenius/Basic.lean:241` requires a finite-dimensional algebra over a field and concludes existence of a unit, without centrality.
- References: all three section ids in the changed docstring resolve to the stated README targets; no cross-roadmap needs citation changed, and no supplier-citation table is required for this diff.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; no failure was set aside. Independent dependency output: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` succeeds with only the theorem's `sorry` warning; separate `#check @` probes of all four named declarations retain their expected binders. The unchanged theorem's one-tactic assessment stands from the previous review.
- Scope of change: five inserted and five deleted docstring lines; no declaration, layer, source, supplier or outside file changed. The title and revised description agree with the head; `core = true` remains present, and no fingerprint transition is required.
- Filed text: none found.

Overlap check: the previous audit read TwoKacMoodyAlgebras, EnrichedCategories and TensorGroupActionsAndEquivariantization; its ownership conclusions stand. This docstring-only diff introduces no object or ownership change.

Source independence: changed passages only: 2 docstring paragraphs compared with BE and the pinned Tau Ceti declaration, with no borrowed source expression found; largest share remains BE, 99 of 120 locators. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Brundan–Ellis (2017) develops these comparisons for super Kac–Moody categorification. Brundan–Savage–Webster (2021) uses the diagrams, completions and products for Frobenius Heisenberg basis and Grothendieck-ring theorems. This is supported by the README Summary and BE's introduction and BSW-F §§2–6, Theorems 7.2 and 10.5.

Scope: mainstream mathematics — BE: Comm. Math. Phys. 351 (2017), verified from [Brundan’s publication page](https://pages.uoregon.edu/brundan/) and BSW-F’s bibliography; BSW-F: J. Algebra 578 (2021), [publisher record](https://www.sciencedirect.com/science/article/pii/S002186932100137X); EGNO: AMS Mathematical Surveys and Monographs 205 (2015), [AMS review](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/) and author’s text. All are algebra/category theory.

## Filed text

Filed text: none found.

## Not verifiable

- The permission for integrating `apellis/string-diagrams-lean` stated in the README and description remains unavailable to verify; the previous review records the public repository's Apache-2.0 licence.
- Publisher-version pagination of BE and BSW-F was not compared; source checks use the arXiv v3 texts cited in the README.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/MonoidalSupercategories/README.md`, lines 850–851, says integration of Ellis's formalization is "permitted by its author"; the description says by email. The public repository is Apache-2.0; the permission itself was not available to verify.
