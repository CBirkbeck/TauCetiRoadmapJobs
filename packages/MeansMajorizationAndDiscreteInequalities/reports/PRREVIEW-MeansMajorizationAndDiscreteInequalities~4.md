# Review of MeansMajorizationAndDiscreteInequalities (pull request #10941 at 624725c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c36cd47`. The rewritten route of the strong form in §6.1 was checked step by step and on two computed instances: it is correct, the affine minorant is now defined, and the `editorial` classification of the one fingerprint transition is right, since no target changes. No finding; one small correction, in untouched text (the pinned Tau Ceti already proves the strong form, and the item does not name the declaration), and no format note. Nothing is left for a human beyond the unreadable source of the untouched locators of §6.1.

## C01 — Untouched text: README §6.1 (line 876) and `Suggested.lean` (line 411): the pinned Tau Ceti proves the strong form, and the item does not name the declaration

A reader of §6.1 cannot tell that the statement whose route this change rewrites is already realised. At the pin, `TauCeti/Probability/StochasticOrder/Convex.lean` declares `TauCeti.ConvexOrderLE` with the same body as the roadmap's definition, `TauCeti.convexOrderLE_iff_stopLoss`, and `TauCeti.ConvexOrderLE.integrable_and_integral_le` with the hypotheses of the README's strong form (two probability measures, `φ` convex on `ℝ` and `ν`-integrable); its proof goes through `ConvexOn.integrable_of_integral_max_sub_zero_le` of `TauCeti/MeasureTheory/Integral/StopLoss.lean`.

The items are the roadmap's own and stay with their statements. In a separate pull request, add after the targets a line `*In Tau Ceti:*` naming these declarations, and leave the statements the library proves out of `Suggested.lean` (lines 398–414). This pull request's route is unaffected: it remains a true description of a proof.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §6.1 strong-form route, `ℓ = φ_1` | `φ = x²`, `μ = δ₀`, `ν = (δ₋₁+δ₁)/2`, first dense point `0`: `ℓ = 0` | `∫(φ−ℓ)dμ = 0 ≤ ∫φ dν − ∫ℓ dν = 1 − 0`; `∫ℓ dμ = 0 = ∫ℓ dν`; `∫φ dμ = 0 ≤ 1` | holds | none |
| same, supporting line not horizontal | same `φ, μ, ν`, first point `1`: `ℓ = 2x − 1` | `∫(φ−ℓ)dμ = 1 ≤ 1 − (−1) = 2`; `∫ℓ dμ = −1 = ∫ℓ dν`; conclusion `0 ≤ 1` | holds | none |
| "negative part of `φ` is `μ`-integrable" | `φ ≥ ℓ` gives `φ⁻ ≤ ℓ⁻ ≤ |a| + |b||x|` | `μ` has finite first moment by the definition of `ConvexOrderLE` | holds | none |
| monotone limit step | `φ_n − ℓ ≥ 0` increasing to `φ − ℓ`; each `φ_n` piecewise affine, integrable for both | `∫(φ_n−ℓ)dμ ≤ ∫(φ_n−ℓ)dν` from the order and equal means; limits `∫(φ−ℓ)dμ ≤ ∫φ dν − ∫ℓ dν < ∞` | `φ − ℓ`, hence `φ`, is `μ`-integrable | none |
| `∫ℓ dμ = ∫ℓ dν` | `ℓ = a + bx`; test functions `x`, `−x` | mass `1 = 1` (probability measures, in the Targets line and in the Lean binders); means equal | holds; fails without equal mass, which the hypotheses exclude | none |
| strong form against the definition (negative control) | Cauchy law `κ`, `φ = x²` | `φ` not `κ`-integrable and `id` not integrable: hypothesis `ConvexOrderLE` fails | statement not applicable, consistent with the Check of Layer 6 | none |
| Lean `ConvexOrderLE.integrable_and_integral_le` against README | elaborated type read | `[IsProbabilityMeasure μ] [IsProbabilityMeasure ν]`, `ConvexOn ℝ Set.univ φ`, `Integrable φ ν` ⊢ `Integrable φ μ ∧ ∫φ dμ ≤ ∫φ dν` | same generality as the README | none |

- Earlier findings: the previous review of this folder was of another pull request (its R01, on the record of §5.1, is not this change's). Its C01, the undefined `ℓ` in the strong-form route, is repaired here: "Let `ℓ = φ_1`, the first supporting line, which is affine, hence integrable for `μ` and `ν`."
- Source locators checked against the text: 0. The changed passage cites no source; the seeded target §6.1 has its locators (Shaked–Shanthikumar) in untouched text, and the book could not be read (below). The other seeded targets lie outside the changed and affected text.
- Library declarations opened at the pin: `TauCeti.ConvexOrderLE` (`TauCeti/Probability/StochasticOrder/Convex.lean`, line 74), `TauCeti.convexOrderLE_iff_stopLoss` (line 130), `TauCeti.ConvexOrderLE.integrable_and_integral_le` (line 171), `ConvexOn.integrable_of_integral_max_sub_zero_le` (`TauCeti/MeasureTheory/Integral/StopLoss.lean`, line 453).
- Cross-roadmap citations: the `*Needs:*` line of §6.1 ("monotone convergence, Mathlib's convexity slopes") cites no other roadmap, so no citation table is owed; the change adds no citation.
- Elaboration: `Suggested.lean` elaborates with exit 0 and 44 `sorry` warnings, nothing else; the file is unchanged by this pull request, so no new one-tactic probe was needed. The automatic checks all passed; none set aside.
- Dependency check output: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD block)`.
- Record comparison: 5 insertions, 3 deletions, all inside the third bullet of the proof route of §6.1; all six layers and every item kept; no heading, Lean declaration or supplier changed; nothing changed outside the folder apart from the pull request's own fingerprint record; `core = true` is present. Fingerprint: the one transition, §6.1, is recorded `editorial`; the definition and the five targets are word for word those of `main`, so the kind is right.
- Pull request's text: the title and description say what the head shows (the route defines `ℓ` as `φ_1`; targets unchanged; recorded editorial). The other open change to §5.1 of this roadmap merges cleanly with this head, as the description says.
- Filed text: none found.

Overlap check: read Majorization (main), StochasticOrders (main), EigenvalueAndSingularValueInequalities (main); the convex order on the line with its stop-loss form is owned here and consumed by StochasticOrders, as its README says; the change alters no owned object and nothing else is shared.

Source independence: changed passages only; 1 passage (the strong-form route) read, which cites no source and could be compared with none: Shaked–Shanthikumar, the only source of §6.1, is unreadable. Largest share of locators in the changed passage: none (0 of 0). No layer added, removed or reordered, so the arrangement was not compared.

Research link: the README places finite-vector majorization and the convex order below Schur–Horn, comparison of experiments and the stochastic orders of Shaked–Shanthikumar (2007) and Marshall–Olkin–Arnold (2011); the change repairs a proof route of that library and adds no target. Rests on the README.

Scope: mainstream mathematics — a repair an earlier review asked for; no section, target or source added. §6.1 rests on Shaked–Shanthikumar, Stochastic Orders, Springer Series in Statistics, Springer New York, 2007, verified from the Crossref record of DOI 10.1007/978-0-387-34675-5; its authors are not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Shaked–Shanthikumar, (3.A.1) p. 109, Thm 3.A.1 p. 110, Thm 3.A.2 p. 111, Thm 3.A.4 p. 112 (untouched locators of §6.1): the sources service records DOI 10.1007/978-0-387-34675-5 as resolving only to a paywalled page, and the publisher's page asks for a login.

## Source issues

- none

## For the human reviewers

- **Not tested.** Shaked–Shanthikumar (Springer, 2007), the only source of §6.1, could not be read; its locators are in text this pull request does not touch, and the changed route cites no source.
