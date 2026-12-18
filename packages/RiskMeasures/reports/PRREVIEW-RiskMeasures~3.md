# Review of RiskMeasures (pull request #7134 at 78f175a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `5cf9e1b`. Accepted: the change rewrites one boundary bullet of `## Scope and ownership`, so that the remark on the entropic risk measure as minus a certainty equivalent states the defining equation itself instead of citing a roadmap that is neither on main nor open; the rewritten sentence is true (computed on three instances and written as a Lean statement that elaborates), it adds no target, no supplier and no Lean declaration, and the description's line for this roadmap says what the head shows. No finding and no small correction; one format note on untouched text, not blocking. One licence question, in text this change does not touch, stays with the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/RiskMeasures/README.md`, 5.1, the three statements carry no source locator

The three bullets of 5.1 (line 530 on) give a route and a *Needs* line but no parenthesised locator, unlike the statements of Layers 1 to 4, so a reader cannot tell which of them the cited survey states and which are derived here. The earlier review of this roadmap read the first two in Föllmer–Schied on p. 3 around (2.1) and the third as the maximal form of (5.5), p. 6; those locators, with "derived here" for the identification of the zero-penalty set, would match the other layers. This pull request did not write the passage; it is a remark for a separate change.

## Verified sound

Previous review (of the roadmap at the head that merged, by another pull request): no finding and no small correction; its one format note (5.1 without locators) is not repaired and lies in untouched text: N01 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope bullet (changed): the only `c` with `−exp(−βc) = ∫ −exp(−βx) d(P.map X)` is `−entropicRisk P β X` | `P=(1/2,1/2)`, `X=(0,1)`, `β=1`; `P=(1/4,3/4)`, `X=(−1,3)`, `β=2`; `P=δ`, `X≡7`, `β=1/2`; `β=0` | `E e^(−βX)=0.68394`, `ρ=−0.37989`, both sides `−0.68394`; `1.84912`, `ρ=0.30736`, both `−1.84912`; `ρ=−7`, `c=7=X`; `β=0`: `−1=−1` for all `c`, excluded by `β>0` | sound, both directions (`c ↦ −exp(−βc)` strictly increasing for `β>0`; mean `>0` so the logarithm inverts) | none |
| 2.3 `entropicRisk` (cited by the changed bullet) | Lean body against the bullet | body `β⁻¹ * Real.log (∫ exp(−(β·X ω)) ∂P)`; change of variables gives `∫ exp(−βx) d(P.map X)`, every `X` measurable on the discrete σ-algebra | agrees | none |

- The changed sentence written as a Lean statement against `Suggested.lean` (`[Finite Ω] [MeasurableSpace Ω] [DiscreteMeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (hβ : 0 < β) (X : Ω → ℝ) (c : ℝ) : -Real.exp (-(β * c)) = ∫ x, -Real.exp (-(β * x)) ∂(P.map X) ↔ c = -entropicRisk P β X`) elaborates with no further hypothesis.
- Record: the README at the merge base and at the head have the same 5 layers and the same headings; no layer, item, Check or Lean declaration removed or restated; the bullet removed was a boundary remark, not an id another roadmap cites.
- Cross-roadmap citations: the changed bullet cites none (so no table of supplier citations is due); the roadmap it named before is found neither on main nor at any open head, and no roadmap on main or open states certainty equivalents, so there is no owner to cite. The name occurs nowhere else in the folder.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line for this roadmap. No roadmap is a supplier of it.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 12 `sorry` warnings and nothing else. Automatic checks: all passed.
- Venues checked at Crossref by DOI: Mathematical Finance 9(3), 1999, 203–228; Journal of Banking & Finance 26(7), 2002, 1487–1503 and 1443–1471; Encyclopedia of Quantitative Finance, Wiley, 2010.
- Pull request text: title and the row for this roadmap agree with the head; the changes outside the folder are the nine other roadmap folders the pull request names as its own.
- Source locators: none lies in the changed passage, and no target of the seeded sample falls in it; 0 re-read this round.

Overlap check: read InventoryTheory, RefinedMinimaxLowerBounds, LargeDeviations, PACBayesBounds, PortfolioTheory, OnlineConvexOptimization; nothing shared (InventoryTheory cites 4.1 here as owner of the Rockafellar–Uryasev minimizers; PortfolioTheory and DiscreteTimeFinance name risk measures as outside their scope; none states a certainty equivalent).

Source independence: changed passages only: 1 passage, which carries no source locator and is derived from the definition of 2.3, so no source text was compared this round; largest share Föllmer–Schied, 15 of 37 locators by the earlier count; arrangement not compared (no layer added, removed or reordered).

Research link: the headline targets are the representation theorem of Artzner, Delbaen, Eber and Heath (1999), its convex extension surveyed by Föllmer and Schied, and the expected-shortfall results of Acerbi and Tasche (2002) and Rockafellar and Uryasev (2002); rests on the README's summary and References.

Scope: mainstream mathematics — the change adds no target. Headlines: Artzner–Delbaen–Eber–Heath, Mathematical Finance 9, 1999; Acerbi–Tasche and Rockafellar–Uryasev, Journal of Banking & Finance 26, 2002; Föllmer–Schied, Encyclopedia of Quantitative Finance, Wiley 2010; venues verified at Crossref by DOI. No cited author is the pull request's author.

## Not verifiable

- The source locators of Layers 1 to 5: not re-read this round (untouched text; the texts were not at hand), so N01 gives its locators as the earlier review read them.
- The prior formalization named under References (formal-mathfin): its files were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The References (untouched by this change) name a prior Lean formalization, formal-mathfin (Apache 2.0), with the same theorems in the loss convention; its files were not compared with `TauCetiRoadmap/RiskMeasures/Suggested.lean`.
