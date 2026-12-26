# Review of MarkovProcesses (pull request #8420 at 672a01f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `3fd8c0f`. The change is one sentence in "Roadmap for a roadmap" (Scope and ownership) saying that KineticHypocoercivity treats the `L²` hypocoercivity part of the kinetic plan, for an abstract kinetic semigroup and the Langevin dynamics and not for PDMPs; it was read against the KineticHypocoercivity README of the same pull request and is true as written, and it adds no target, statement, source or supplier. Accepted: no finding, one small correction and one format note, both about untouched text and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: the first paragraph of "Roadmap for a roadmap" still says that jump equations driven by Poisson random measures "would form a roadmap of their own", and that roadmap is on main

Not part of this change, and for a separate pull request. In `TauCetiRoadmap/MarkovProcesses/README.md`, "Roadmap for a roadmap" (line 2567) and the "Not treated here" list above it (line 2561) present stochastic differential equations driven by Poisson random measures as planned work with no owner. StochasticDifferentialEquationsWithJumps is on main: its Scope owns filtered Poisson random measures, the compensated integral and strong solutions of Lipschitz jump equations, and its Layer 4 ("Bridge to MarkovProcesses") identifies their generators with the Lévy-type operators and martingale problems of this roadmap. This README names that roadmap nowhere, so a reader is sent to plan something that exists. A sentence of the same kind as the one this pull request adds for the kinetic paragraph would settle it: "StochasticDifferentialEquationsWithJumps treats these."

## N01 — Untouched text: `Suggested.lean` imports another roadmap's module

`TauCetiRoadmap/MarkovProcesses/Suggested.lean`, line 5, imports `TauCetiRoadmap.SkorokhodSpace.Suggested`; the header is meant to hold Mathlib and `TauCeti.*` modules only. Not touched by this pull request (the same note stands from the earlier reviews of this roadmap); the file elaborates as it is.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Added sentence: KineticHypocoercivity treats `L²` hypocoercivity for an abstract kinetic semigroup and Langevin, not PDMPs | KineticHypocoercivity Layers 2, 4; its "Not treated here" | §2.3: growth bound on any Hilbert space; §4.4: Langevin; "PDMP samplers in `L²`" listed as not treated | true | none |
| KineticHypocoercivity §2.3 (cited by the sentence), Goldstein–Taylor Check | `Λm = ΛM = 1`, `c = 1/2`, `ε = ε₀` | `μ = 1/2`; `ε₀ = 1/(2·(3/2)·(5/2)) = 2/15`; rate `(2/15)(1/2)/(34/15) = 1/34`; constant `√(17/13)`; true rate `1/2 ≥ 1/34` | consistent | none |
| KineticHypocoercivity §5.1 (cited by the sentence): `r(α) ≤ (5/2)α/(1+α²)` | `α = 1, 2, 3`, `α → ∞` | `α=1`: `1/2 ≤ 5/4`; `α=2`: `1 = 1`; `α=3`: `0.382 ≤ 0.75`; large `α`: `≈1/α ≤ ≈5/(2α)` | holds, sharp at 2 | none |
| "Layers 9, 11 and 12 … total variation and Wasserstein distance only" (untouched, the sentence leans on it) | headings of §§12.1–12.6 | Doeblin/Harris (TV), §12.3 exponential ergodicity, §12.4 Wasserstein contraction, §§12.5–12.6 ergodicity; no `L²` statement, word "hypocoercivity" occurs only in this paragraph | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Roadmap for a roadmap | KineticHypocoercivity (no section; a pointer in the scope prose, not a `*Needs:*` item) | yes, added by this pull request | yes: Layer 2 (abstract theorem), Layer 4 (Langevin), PDMP samplers listed as not treated | no supplier edge arises: the dependency check reports 0 problems |

- Source locators checked against the text: 0 (the change cites no source; none of the fifteen seeded targets lies in or is affected by the changed passage).
- Library declarations opened: 0 (the change names none).
- Cross-roadmap citations resolved: 1 (KineticHypocoercivity, at this head: Summary, §§2.3, 4.4, 5.1, Scope and ownership).
- Merge-base comparison: 12 layers at `3fd8c0f`, 12 at the head, none removed, retitled or added; no heading and no Lean declaration removed or changed; `Suggested.lean` and `metadata.toml` (`math.PR`, `core = true`) unchanged.
- Dependency check: `depcheck: 159 roadmaps, 827 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3fd8c0fc084e`.
- Elaboration of `Suggested.lean`: exit 0, ten `declaration uses sorry` warnings and nothing else. No statement changed, so no one-tactic probe and no downstream-use check were due.
- Pull request text: the description says that one sentence in "Roadmap for a roadmap" now points to KineticHypocoercivity for the `L²` part; the head agrees. The other open pull request that touches this roadmap merges cleanly with this one.
- Filed text: none found.

Overlap check: read StochasticDifferentialEquationsWithJumps, PositiveSelfSimilarMarkovProcesses, SkorokhodSpace, LevyProcesses (scope sections on main); `L²` hypocoercivity: KineticHypocoercivity (this pull request), no other roadmap on main or open names it; nothing else shared by the change.

Source independence: changed passages only: 1 passage (the added sentence) compared with 0 sources (it cites none) and with the KineticHypocoercivity README, no wording shared beyond the roadmap's name and "hypocoercivity in `L²`"; largest share EK, not compared (no layer added, removed or reordered).

Research link: the README's layers follow the generator, semigroup and martingale-problem theory of Ethier–Kurtz (1986) and Stroock (1975); Layers 11–12 are the PDMP ergodicity results of Benaïm–Le Borgne–Malrieu–Zitt (2012, 2015), Bierkens–Roberts–Zitt (2019) and Durmus–Guillin–Monmarché (2020, 2021); rests on the README's statement of purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README's references give them, not verified again here: Ethier–Kurtz (Wiley, 1986), Davis (Chapman & Hall, 1993), Stroock (Z. Wahrsch. Verw. Gebiete 32, 1975), Bierkens–Roberts–Zitt (Ann. Appl. Probab. 29, 2019); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen seeded source targets: none lies in or is affected by the changed sentence, and no source text was opened in this review of the change.

Automatic checks set aside as false positives: the scan for TeX syntax outside code reported 22 places (subscripts such as `P_{t_1}`), all inside inline code spans that run over a line break, in untouched text.

## Source issues

- none

## For the human reviewers

- none
