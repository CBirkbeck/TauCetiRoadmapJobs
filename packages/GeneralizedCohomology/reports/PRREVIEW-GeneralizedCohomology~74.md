# Review of GeneralizedCohomology (pull request #5314 at a493cbc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines added since `963e02f`: two entries in the supplier contracts, one under *From Mathlib* and one under *From Tau Ceti*, listing the five library declarations that G2.12's *Needs:* line cites. Each declaration was opened at the pin and states what the entry says of it, so the one small correction of the previous review is repaired; the title and description were read against this head and agree with it for this folder. Accepted with no finding, no small correction and no format note; one ownership fact is left for the human reviewers, as before.

## Previous findings

- The previous review (of `963e02f`) had no finding (no R01).
- C01 (small correction) — repaired: "`SSet.anodyneExtensions_eq_retracts_transfiniteCompositions` … for G2.12's right properness" under *From Mathlib* (lines 4890–4894) and "Properness for G2.12: Whitehead's theorem … `SSet.Homotopy.toTop`" under *From Tau Ceti* (lines 5035–5044).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| *From Mathlib* entry: anodyne extensions as retracts of transfinite compositions of pushouts of coproducts of horn inclusions | definition and lemma at the pin; Λ[1,1] → Δ[1] | `anodyneExtensions = (fibrations _).llp`; lemma: `= (transfiniteCompositions (coproducts J).pushouts).retracts`; `J` = horn inclusions Λ[n+1,i]. {1} → Δ[1] is in J itself. | Entry matches the declaration |
| *From Tau Ceti* entry: Whitehead for spaces of CW type | hypotheses of `homotopyEquiv` | `[TauCeti.CWType X] [TauCeti.CWType Y]`, `f.IsWeakHomotopyEquivalence` gives `X ≃ₕ Y` with forward map `f` (`homotopyEquiv_toFun`). | Matches |
| *From Tau Ceti* entry: covering homotopy extension along a mono | ι₀ and ι₁ forms; A = ∅ | ι₀: `[Mono i] [LeftFibration p]`, lifts `g` on B×{0}, `L` on A×Δ[1], agreeing on A×{0}; output extends both, over `H`. ι₁: `RightFibration`, B×{1}. A = ∅: plain lift from one end. | Matches; left/right and 0/1 as the entry pairs them |
| *From Tau Ceti* entry: realization of a simplicial homotopy | `SSet.Homotopy.toTop` | `Homotopy f g` gives `TopCat.Homotopy (toTop.map f) (toTop.map g)`. | Matches |
| G2.12 *Needs:* line against the two new entries | five names | Needs cites `sSetTopAdj`, the anodyne lemma, `homotopyEquiv`, `…ι₀_of_mono`, `…ι₁_of_mono`, `Homotopy.toTop`; contracts now list the last five (`sSetTopAdj` was listed already for G2.1). | Consistent |

The rows for untouched statements stand as in the previous review, of `963e02f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.12 (G2.12), whose inputs the changed entries list | AlgebraicTopology §4.5 | yes | yes | "4.5 Cofibrations and CW transport", unchanged since `963e02f` |
| §2.12 (G2.12) | AlgebraicTopology §4.7 | yes | yes | "4.7 Simplicial realizations", unchanged since `963e02f` |

- Library declarations opened at the pins (5, plus `SSet.modelCategoryQuillen.J` and `TauCeti.CWType`): Mathlib `AlgebraicTopology/SimplicialSet/AnodyneExtensions/Basic.lean`, `AlgebraicTopology/SimplicialSet/CategoryWithFibrations.lean`; Tau Ceti `AlgebraicTopology/Homotopy/Whitehead.lean`, `AlgebraicTopology/SimplicialSet/AnodyneExtensions/Cylinder.lean`, `AlgebraicTopology/SimplicialSet/PrismRealization.lean`, `Topology/CWComplex/Classical/CWType.lean`. The four file paths the entries give are the files that hold the declarations.
- Source locators: the changed passages carry none; no sampled target lies in them.
- Cross-roadmap citations resolved: the changed passages cite none; G2.12's two (above) resolve at this head.
- Record: merge base against head, 156 insertions and 4 deletions (the guide sentence and two Dependencies lines, each extended); no layer, item or heading removed or retitled.
- Automatic checks: all pass. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the ten folders the pull request names.
- Elaboration of `Suggested.lean` (unchanged): seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204), nothing else.
- Pull request text against this head: the table row (§2.12, §5.8), "closes with the properness of the Kan–Quillen model in G2.12" (README lines 66–68), right properness derived without realizations of Kan fibrations being Serre fibrations (the README has no such sentence), "the other changes to suppliers are entries added to their own lists" (the two new entries, the consumers and Dependencies lines), ChromaticHomotopyTheory citing G5.8 with no token, and the stated order against the conflicting tree-wide pull requests all hold. No sentence contradicted, no change of this folder left unstated.

Overlap check: read StableHomotopyKTheory, AlgebraicTopology and TangentialBordism; nothing shared beyond what the previous review recorded (properness of §G2.1's Kan–Quillen model: owner GeneralizedCohomology G2.12; finite p-local spectra and p-local duality: owner GeneralizedCohomology G5.8). The overlap facts list no dropped or doubly added id.

Source independence: changed passages only; 2 passages compared with 0 sources (the entries describe library declarations and cite no text; their wording was set beside the declarations' docstrings, none reproduced); largest share LurieHTT, 28 of about 103 locators (count of the earlier review; the change adds no locator); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give Quillen's (1967) Kan–Quillen model and the stable homotopy category of Hovey, Shipley and Smith (2000); G5.8 is the input of ChromaticHomotopyTheory's Layer 0 and G2.12 that of EtaleHomotopyTypes' pro-simplicial model structure (Isaksen). Rests on the README's Summary, §§G2.1, G2.4 and Downstream consumers.

## Not verifiable

- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, README §§1.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure and, in §6.1.1, identifies it with §G2.1's; G2.12 states properness for §G2.1's.
