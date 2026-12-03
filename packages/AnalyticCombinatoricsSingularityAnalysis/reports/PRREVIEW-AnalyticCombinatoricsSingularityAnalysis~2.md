# Review of AnalyticCombinatoricsSingularityAnalysis (pull request #3472 at d65d3a1)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 53 lines changed since `aa8af75`, and the three small corrections and two format notes of the previous review are all repaired without a new mathematical problem. The corrected integration path of §4.2 was recomputed and read against Flajolet–Sedgewick's proof, the new supplier citation (AsymptoticExpansions §13.3) was resolved on main and recomputed at `α = −2`, and the new library claims were opened at the pins. There are no findings, no small corrections and two format notes, none blocking; one sentence about later Tau Ceti revisions could not be checked, and the two points for the human reviewers stand.

## N01 — One sentence of *Scope and ownership* still describes the library relative to the pin

"Both are formalized in Tau Ceti in revisions later than the pinned one" (README line 691) replaces the earlier sentence that was false at the pin, and what it says of the pinned revision is now right. Its first half is of the kind the previous review's second format note asked to remove: a reader later cannot tell which revision was pinned. The ownership statement before it (AsymptoticExpansions §13.6) already carries the content; the sentence could end at "which the pinned Tau Ceti does not yet contain", or go.

## N02 — The Cauchy–Hadamard bullet reads as if Mathlib's theorem were formalized in Tau Ceti

"… is formalized in Tau Ceti (radius of a power series as a `limsup`), and so is Mathlib's `FormalMultilinearSeries.radius_inv_eq_limsup` for formal multilinear series" (README lines 696–698). Meant is that Mathlib has the formula too. For instance: "…, and Mathlib has it for formal multilinear series as `FormalMultilinearSeries.radius_inv_eq_limsup`".

## Previous findings

The previous review, of `aa8af75`, had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: "is owned by AsymptoticExpansions §13.6 … Both are formalized in Tau Ceti in revisions later than the pinned one, which has only the circle Laurent coefficient with its additivity, Cauchy estimate and independence of the radius"; Mathlib's `FormalMultilinearSeries.radius_inv_eq_limsup` is named (wording: N01, N02).
- C02 — repaired: "Theorem VI.1 and its footnote 2, p. 381, where `eₖ` is defined for `k ≥ 1` only; here `e₀ = 1`".
- C03 — repaired: "integrate along the segment from `0` to `1 − |1 − z|` and then along the arc of the circle `|w − 1| = |1 − z|` to `z`, on which `|arg(w − 1)| ≥ |arg(z − 1)|`".
- N01 — repaired: the last header of `Suggested.lean` is now a plain comment line, "Supplier contracts and the other library declarations the README names."
- N02 — repaired in both places named ("after the pin" in §2.1 now cites §13.3; "once the pin has it" in Conventions is gone); the repair of C01 introduced one phrase of the same kind (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 proof route (case `A < −1`), for `integral_isBigO_of_isBigO` | `z = 0.9 + 0.3i`; general `w = 1 + ρ e^(iθ)` on the arc | `ρ = 0.3162`, segment ends at `0.6838`; `arg(z−1) = 1.8925`, `|θ|` runs `π → 1.8925`; `|w|² = 1 + ρ² + 2ρ cos θ ≤ |z|²` | path connected, inside `Δ(φ, R)`; agrees with source's `γ₁ ∪ γ₂` | none |
| 2.1 route through AsymptoticExpansions §13.3 (DLMF 2.10.7), for `ringChoose_expansion` | `δ(w)` to order 2; `α = −2` in 2.10.7, `s = 0, 1, 2` | `δ = (α − α²) w²/2 + O(w³)`, so `j ≥ 2`, `−j ≠ −1`; sum `ζ(2) − 1/n − 1/(2n²) − 1/(6n³)`; tail `1/n + 1/(2n²) + 1/(6n³)` | hypothesis `α ≠ −1` of §13.3 met; values agree with the tail | none |
| Conventions: `ringChoose_expansion` as a scale expansion "with the predicate unfolded" | supplier's predicate at `φ_N = n^(α−1−N)` | supplier: `f − ∑_{n<N} φₙ aₙ = O(φ_N)`; Lean: `O(n^(Re α − 1 − N))`, and `|n^(α−1−N)| = n^(Re α−1−N)` | same statement | none |
| 2.1 `standardScaleCoeff_polynomial`, citation of footnote 2 | source's range of `k` | source sums `eₖ/nᵏ` over `k ≥ 1` (FlajoletSedgewick2009 lines 19403–19410); Lean has `1 ≤ k →` before the divisibility | citation now accurate | none |
| Scope: pole case "is §13.6 with the principal part as comparison function" | one pole on `|z| = r`, `g` = principal part | `f − g` continuous on `0 < |z| ≤ r`, so §13.6 (2.10.29) gives `fₙ = gₙ + o(r^(−n))` | true | none |
| Scope: library claims at the pins | circle Laurent API; Cauchy–Hadamard | Tau Ceti `Laurent/Basic.lean`: `:87` additivity, `:100` Cauchy estimate, `:123` radius independence, no asymptotic theorem; `PowerSeries/Radius.lean:189`; Mathlib `RadiusLiminf.lean:66` | true at the pins | N01, N02 (wording) |

The rows of the previous review for the untouched statements stand as in the previous review, of `aa8af75`.

- Source locators checked against the text: 2 in FlajoletSedgewick2009 (Theorem VI.9, proof, pp. 421–422, lines 21459–21486; Theorem VI.1 and footnote 2, p. 381, lines 19398–19411); 0 wrong.
- Library declarations opened at the pin: 5 (Mathlib `Analysis/Analytic/RadiusLiminf.lean:66`; Tau Ceti `Analysis/Complex/Laurent/Basic.lean:87`, `:100`, `:123`, `RingTheory/PowerSeries/Radius.lean:189`); the supplier's expansion predicate occurs nowhere in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §13.1, §13.3 (item 2.10.7, real `α ≠ −1`), §13.6 and Conventions; all present with the cited content. Both open revisions of AsymptoticExpansions keep §§13.1, 13.3 and 13.6 under the same numbers.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (25), the 25 `#check` lines including the new `FormalMultilinearSeries.radius_inv_eq_limsup` resolve; no `set_option`; no statement changed, so the signature comparison and the one-tactic probe of the previous review stand.
- Automatic checks: all passed at this head; no change outside the folder.
- Pull request text read against this head: suppliers (§13.1, §13.3, §13.6), counts (37 declarations, 25 `sorry`), pins and the prior-formalization sentence agree with the files; nothing to correct.

Overlap check: read AsymptoticExpansions (main and both open revisions), SpecialFunctionsGamma, SpecialFunctionsStruve, BorelSummabilityAndResurgence, TurningPointsAndUniformAiryExpansions, SpecialFunctionsBessel as listed; nothing shared (Darboux's method, Euler–Maclaurin and power sums: AsymptoticExpansions; Hankel's integral: SpecialFunctionsGamma; all cited, not restated). The change adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (FlajoletSedgewick2009), none shared; largest share FlajoletSedgewick2009, 56 of 85 locators as in the previous review; the change adds, removes or reorders no layer, so the contents were not compared again (previous result: independent). Pemantle–Wilson–Melczer and Wong could not be read.

Research link: The headline targets are the transfer theorems of Flajolet and Odlyzko (1990) and Hayman's coefficient theorem (1956), as presented by Flajolet and Sedgewick (2009); the README names asymptotic enumeration of trees, random mappings and limit laws through generating functions as consumers. Rests on the README's references and FlajoletSedgewick2009 Chapters VI and VIII.

## Not verifiable

- "Both are formalized in Tau Ceti in revisions later than the pinned one" (README line 691): only the pinned Tau Ceti was available; the half about the pinned revision was verified, the half about later revisions was not.
- DLMF 2.10.7 was read as AsymptoticExpansions §13.3 states it, not at the DLMF page.
- Pemantle–Wilson–Melczer, Wong and Hayman (1956): as in the previous review, not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's *Prior formalization* section links the author's own repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these results; the repository was not opened in this review.
- **Not tested.** Pemantle–Wilson–Melczer (10 of 85 locators) and Wong (9 of 85) could not be read; wording and locators were not compared with them. The source with the largest share, Flajolet–Sedgewick, was read from an author's page.
