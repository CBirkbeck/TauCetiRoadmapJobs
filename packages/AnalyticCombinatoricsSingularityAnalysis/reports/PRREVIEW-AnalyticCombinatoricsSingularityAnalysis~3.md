# Review of AnalyticCombinatoricsSingularityAnalysis (pull request #3472 at 934d241)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 13 lines changed since `d65d3a1`, all in two bullets of *Scope and ownership*, and both format notes of the previous review are repaired without a new problem. The reworded sentences were checked at the pins and recomputed on small instances; no statement, layer or Lean declaration changed. There are no findings, no small corrections and no format notes; the two points for the human reviewers stand.

## Previous findings

The previous review, of `d65d3a1`, had no finding and no small correction; its two format notes are accounted for here.

- N01 — repaired: "Of this material the pinned Tau Ceti has only the circle Laurent coefficient with its additivity, Cauchy estimate and independence of the radius." The clause about later revisions is gone.
- N02 — repaired: "… is formalized in Tau Ceti (radius of a power series as a `limsup`), and Mathlib has it for formal multilinear series as `FormalMultilinearSeries.radius_inv_eq_limsup`."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope: "the pinned Tau Ceti has only the circle Laurent coefficient with its additivity, Cauchy estimate and independence of the radius" | Tau Ceti `Analysis/Complex/Laurent/` at the pin | Folder holds `Basic.lean` only: `:87` additivity, `:100` Cauchy estimate, `:123` radius independence; no Darboux or principal-part file; "Darboux" elsewhere is symplectic only | true at the pin | none |
| Scope: pole case "is §13.6 with the principal part as comparison function" | `f = 1/(1−z) + 1/(2−z)`, `r = 1`, `g = 1/(1−z)` | `fₙ − gₙ = 2^(−n−1)`; §13.6 (2.10.29) predicts `o(1)`; `2^(−n−1) → 0` | agrees | none |
| Scope: several poles, "polynomial-error form is the case `α ∈ {1, 2, …}` of §3.3" | `f = (1−z)^(−2)`, `α = 2` | exact coefficient `n + 1`; standard scale `n^(α−1)/Γ(α) · (1 + e₁/n)`, `e₁ = α(α−1)/2 = 1`, gives `n + 1` | agrees | none |
| Scope: Cauchy–Hadamard in Tau Ceti and in Mathlib | `aₙ = 2ⁿ`; declarations at the pins | `limsup |aₙ|^(1/n) = 2`, radius `1/2`; Tau Ceti `RingTheory/PowerSeries/Radius.lean:189` `radius_inv_eq_limsup`; Mathlib `Analysis/Analytic/RadiusLiminf.lean:66` | both exist as described | none |

The rows for the untouched statements stand as in the previous review, of `d65d3a1`.

- Source locators checked against the text: 0 new (the change adds no locator; the Flajolet–Sedgewick Theorem IV.10 citation in the reflowed sentence is unchanged text). The seeded sample does not fall in the changed passages.
- Library declarations opened at the pin: 5 (Tau Ceti `Analysis/Complex/Laurent/Basic.lean:87`, `:100`, `:123`, `RingTheory/PowerSeries/Radius.lean:189`; Mathlib `Analysis/Analytic/RadiusLiminf.lean:66`).
- Cross-roadmap citations resolved: AsymptoticExpansions §13.6 on main (Darboux's comparison theorem, 2.10.29–2.10.32, finitely many exceptional points); both open revisions of AsymptoticExpansions keep §§13.1, 13.3 and 13.6 under the same numbers.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with exit code 0 and `sorry` as the only warning (25); no `set_option`; the file is unchanged since `d65d3a1`, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Automatic checks: all passed at this head; no change outside the folder.
- Pull request text read against this head: suppliers, counts (37 declarations, 25 `sorry`), the Cauchy–Hadamard sentence and the paragraph on Tau Ceti work after the pin ("not named in the README") agree with the files; nothing to correct.

Overlap check: read AsymptoticExpansions (main and both open revisions), SpecialFunctionsGamma, SpecialFunctionsStruve, BorelSummabilityAndResurgence, TurningPointsAndUniformAiryExpansions, SpecialFunctionsBessel as listed; nothing shared (Darboux's method, Euler–Maclaurin and power sums: AsymptoticExpansions; Hankel's integral: SpecialFunctionsGamma; all cited, not restated). The change adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (FlajoletSedgewick2009), none shared (the changed sentences describe the libraries, not a source); largest share FlajoletSedgewick2009, 56 of 85 locators as in the earlier reviews; the change adds, removes or reorders no layer, so the contents were not compared again (earlier result: independent). Pemantle–Wilson–Melczer and Wong could not be read.

Research link: The headline targets are the transfer theorems of Flajolet and Odlyzko (1990) and Hayman's coefficient theorem (1956), as presented by Flajolet and Sedgewick (2009); the README names asymptotic enumeration of trees, random mappings and limit laws through generating functions as consumers. Rests on the README's references and FlajoletSedgewick2009 Chapters VI and VIII.

## Not verifiable

- DLMF 2.10.29 was read as AsymptoticExpansions §13.6 states it, not at the DLMF page.
- Pemantle–Wilson–Melczer, Wong and Hayman (1956): as in the earlier reviews, not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's *Prior formalization* section links the author's own repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these results; the repository was not opened in this review.
- **Not tested.** Pemantle–Wilson–Melczer (10 of 85 locators) and Wong (9 of 85) could not be read; wording and locators were not compared with them. The source with the largest share, Flajolet–Sedgewick, was read from an author's page.
