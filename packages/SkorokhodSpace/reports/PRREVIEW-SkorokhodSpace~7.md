# Review of SkorokhodSpace (pull request #6683 at fc68a67)

**Verdict:** accepted

**Summary.** An incremental re-review of the 100 lines changed since `d59ab1d`: the previous review had no finding, and its two small corrections, its first two format notes and its two questions are all settled at this head, with no new problem introduced. 3.5 now states that `E` is any metric space and the Lean form of Theorem 10.2(a) assumes exactly that; the statement was recomputed at that generality and holds. No finding, no small correction, one format note carried over (the import header, untouched text). Ethier–Kurtz remains unreadable legally, so its locators and the wording of 2.8–2.10 and 3.5 are still left to the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/SkorokhodSpace/Suggested.lean`, lines 1–5, imports all of Mathlib and four other roadmaps' `Suggested.lean` modules

The header is as on `main`; the house rule is Mathlib modules and individual `TauCeti.*` modules only. For a separate pull request.

## Previous findings

The previous report had no finding (R); its small corrections, format notes and questions are accounted for here.

- C01 — repaired: 3.5 opens "Here `E` is any metric space", and `Cadlag.ae_continuous_iff_tendstoInDistribution_jumpFunctional` now carries `[MetricSpace E]` alone; the Conventions sentence pointing to 3.5 is thereby true.
- C02 — repaired: the Ethier–Kurtz entry now lists Corollary 3.2, §9, §10, Problems 13 and 23 of Chapter 3 with pages, and "Chapter 2, Problem 25".
- N01 — repaired: the five undeclared names are gone from the README (those statements are now prose); `Cadlag.truncDist`, `Cadlag.map`, `Cadlag.IsMartingaleApproximable`, `Cadlag.jumpFunctional` are named where `q`, `f ∘ x`, `D` and `J` are introduced; Theorem 10.2(a) has one name.
- N02 — repaired: "From Mathlib" has a line "For 2.8–2.10" with the nine declarations.
- N03 — not repaired (untouched text, form only): written again as N01 above.
- Question on the Problems — answered: the README now writes "Problem 25 of Chapter 2", "Problem 13 of Chapter 3, p. 151", "Problem 23 of Chapter 3, p. 153".
- Question on the closure of `H` in 2.9 — answered: the route now says the `q(·, z_i)` are uniform limits on `Γ` of elements of `H` and that the approximation is used off the compact containment event of probability at most `η`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.5 Theorem 10.2(a) for any metric `E`; Lean `ae_continuous_iff_tendstoInDistribution_jumpFunctional` with `[MetricSpace E]` only | non-separable `E`; `X_n = Z = 1_{[1,∞)}` constant; `Z` continuous | `J` continuous on `D` (no separability used), `Cadlag E` Borel by its own instance, so `J(X_n) → J(Z)` in law; unique limits on `ℝ` give `J(Z) = 0` a.s. ⇔ continuity. Constant jump path: `J = e^{−1} ↛ 0`, limit discontinuous | both directions hold without completeness or separability | none |
| 2.9 route: `q(·, z_i)` as uniform limits on `Γ` of elements of `H` | `H` dense for uniform convergence on compacts; `Γ` compact; `q ≤ 1` | `q(·, z_i) ∈ E →ᵇ ℝ`, so for each `ε` some `h ∈ H` has `sup_Γ ∣h − q(·, z_i)∣ < ε`; on the event `X_α([0,T]) ⊆ Γ` (probability `≥ 1 − η`) increments of `q(X_α, z_i)` differ from those of `h ∘ X_α` by `≤ 2ε` | step is sound as now written | none |
| 2.8 `q = min(ρ, 1)` named `Cadlag.truncDist` | `ρ = 0`, `ρ = 3` | Lean body gives `0` and `1`; README `q` gives `0` and `1` | same object | none |
| 3.5 `J` named `Cadlag.jumpFunctional` | `x = 1_{[1,∞)}` | README: `∫_1^∞ e^{−u} du = e^{−1}`; Lean integrand `e^{−u}·min(sup_{t ≤ u} jump, 1)` is `0` for `u < 1`, `e^{−u}` for `u ≥ 1`: `e^{−1}` | same object | none |

The rows for the untouched statements stand as in the previous review, of `d59ab1d`.

No changed section cites another roadmap as a supplier (the changed *Needs:* lines are unchanged and name only sections of this roadmap and Mathlib), so there is no citation table for this change. MarkovProcesses, in this pull request, cites SkorokhodSpace §§2.8, 2.9, 2.10 and 3.5 by section number only, and none of the five names removed from the README.

- Source locators checked against the text: 0 (the changed locators are all Ethier–Kurtz, not readable); the reworded Problem locators were not checked.
- Library declarations opened at the pin: `MeasureTheory.TendstoInDistribution.continuous_comp` (needs `OpensMeasurableSpace` on the source space and `BorelSpace` on the target: both present here), `MeasureTheory.IsProgressive` (`Mathlib/Probability/Process/Adapted.lean`); the nine names of the new "From Mathlib" line were opened in the previous review.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (60). `#check` of the changed theorem: the elaborated type has `[MetricSpace E]` and no other instance on `E`, matching 3.5; no binder lost.
- README against Lean: each of the nine names of 2.8–2.10 and 3.5 occurs once in the README and is declared once; the five names the previous review listed as undeclared occur in neither.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's four folders: none.
- Record: no layer or unit added, removed, renumbered or retitled by this change.
- Overlap check: read SpectrallyPositiveLevyProcesses, LevyProcesses, LevyItoDecomposition, ContinuumRandomTrees, StableSupremumLadder, StableLevyTrees; nothing shared; the other open pull request touching this folder merges cleanly.
- Pull request text: title and description read against this head; the paragraph on SkorokhodSpace (new §§2.8–2.10 and 3.5 with signatures, existing sections keeping numbers and statements) is still accurate; nothing to correct.

Source independence: changed passages only; 0 passages compared with 1 source (Ethier–Kurtz not readable); largest share EK, all changed locators; contents not compared (no layer added, removed or reordered).

Research link: 2.8–2.10 and 3.5 are the tightness and continuity criteria of Ethier and Kurtz (1986), Chapter 3, used there and in MarkovProcesses for convergence of Markov processes through generators and martingale problems; rests on the README's citations and scope section, not on the source text.

Scope: mainstream mathematics — probability (weak convergence on path space). Headlines are in Billingsley (Wiley, 1999), Ethier–Kurtz (Wiley, 1986), Aldous (Ann. Probab. 6, 1978), Skorokhod (Theory Probab. Appl. 1–2, 1956–57); venues as the bibliographic records give them, the book texts not opened. No cited work is the pull request author's. Rests on Mathlib's `IsCadlag`, tightness and Prokhorov.

## Not verifiable

- Ethier–Kurtz: the reworded locators "Problem 25 of Chapter 2", "Problem 13 of Chapter 3, p. 151", "Problem 23 of Chapter 3, p. 153", and all locators of 2.8–2.10 and 3.5 listed in the previous review: no legal copy; numbers, pages and hypotheses were not checked against the text.
- The seeded sample: of its targets only 2.10 lies in the change (the name of the set `D` and a Problem locator), and its source is the unreadable one; the others are untouched.

Automatic checks set aside as false positives: the TeX-syntax hits in the first Check of 2.8 (`e^{−λu}`) and in the definition of `d_U` in 3.5 both lie inside code spans that continue over a line break.

## Source issues

- none

## For the human reviewers

- **Not tested.** Ethier–Kurtz (Wiley, 1986) is paywalled; every locator of 2.8–2.10 and 3.5 points to it, and neither their numbers nor the wording of those sections was compared with the book.
- **Scope/arrangement.** The units added by this pull request pair with the book's sections in order: 2.8 ↔ §8 (Theorem 8.6), 2.9 ↔ §9 (Theorem 9.1, Corollary 9.3), 2.10 ↔ §9 (Theorem 9.4), 3.5 ↔ §10; each route says "EK's proof". The existing layers are unchanged.
