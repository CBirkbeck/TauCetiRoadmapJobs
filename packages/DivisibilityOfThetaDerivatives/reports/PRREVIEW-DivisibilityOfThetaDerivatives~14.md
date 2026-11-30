# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 2ff7e36)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The 11 lines changed since `9b3fcb6` take ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 off the *Needs:* line of 4.2 and out of the supplier contracts, and point the ownership list at ThetaFunctionsAndUnitsOfCMLattices §§5.4, 5.5; the cited sections exist and say what is claimed, the class-mean value was recomputed for `d = 7`, and the description states the dropped supplier. One question to the author stays open (the locator in Katz 1981), and the human reviewers have the same two points as before.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so at which statement and page? No legal copy of Katz (1981) could be found, so the attribution is unchecked.

## Previous findings

- none: the review of `9b3fcb6` had no finding, no small correction and no format note; its one question is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 *Needs:* (changed): the form with a unit, ThetaFunctionsAndUnitsOfCMLattices §§5.2, 5.5, without the class mean of §8.5 | §5.5 at this head; its *Needs:* line | §5.5 states area × `|σ(u)|²` = `π·exp(γ − L′/L(1, χ_K))·2π/√d`, as 4.2 quotes; it needs its own 5.4, not §8.5 | 4.2 uses nothing of §8.5 | none |
| Ownership bullet (changed): class mean and unit form are §§5.4, 5.5; the class mean is the case `D = d` of §8.5 (a) | §5.4 (b) at this head against §8.5 (a) on main | both: mean of `log(A/π) + (1/6)·log|Δ|` = `γ + log(2π/√D) − (L′/L)(1, χ_K)`; §8.5 (a) for all `D > 4`, §5.4 for prime `d ≡ 7 (mod 8)` | agrees | none |
| The class mean of §5.4 (b), which 4.2 (a) rests on through §5.5 | `d = 7`, `h = 1`, `Λ = ℤ + ℤ(1 + √−7)/2`, `Δ = (2π)¹²η²⁴` | left `log(√7/(2π)) + 2·log 2π + 4·log|η(τ)|` = 1.426501966789500; right `−½·log 7 + Σχ(a)·log Γ(a/7)` = 1.426501966789503 | equal to 14 digits | none |
| 4.2 "In standard terms" (untouched, cites §8.5 (a) as the form refined) | the same two sections | §8.5 (a) is a mean over classes; 4.2 gives each conjugate separately with one unit `u_CS` | "refines" is right; a comparison, not a need | none |
| Supplier contracts (changed): the §8.5 (a) entry removed | every remaining mention of that roadmap in the README | 2 mentions: "In standard terms" of 4.2 and the parenthesis of the ownership bullet; none on a *Needs:* line | consistent | none |
| Description: "4.2 listed the Chowla–Selberg formula in class-mean form … as a need … the roadmap loses that supplier" | README at the merge base and at this head | base: §8.5 on the *Needs:* line of 4.2, in the ownership list and in the contracts; head: as the row above | agrees | none |

The rows of the previous reviews for the untouched statements (6.1, 4.7, 5.5, 3.1, the headlines) stand as in the previous review, of `9b3fcb6`.

- Folder since `9b3fcb6`: 11 changed lines (4 insertions, 7 deletions), all in the README: the *Needs:* line of 4.2, one ownership bullet, one supplier-contract entry.
- Cross-roadmap citations resolved: ThetaFunctionsAndUnitsOfCMLattices §§5.2, 5.4, 5.5, 6.6 at this head; ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 (a) on main (a roadmap of the RiemannHypothesisForDirichletLFunctions family).
- Record: the five layers of the README at the merge base keep their ids and titles; Layer 6 is new; no heading and no item removed by the change.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean`: no messages; it has no declaration and no `sorry`, and its docstring names the headlines as not statable at the pins, so there is nothing for the one-tactic probe and no signature to compare.
- Source locators: none in the changed passages; the seeded sample does not fall in them (4.2's statement and locators are untouched). No library declaration needed opening.
- Changes outside the roadmap folders of this pull request: none. The six sibling READMEs changed since `9b3fcb6` are the pull request's own; of them this README cites OneSidedPrimeSumBoundsAndAdmissibleData, whose cited sections (§§2.1–2.3, 3.1–3.3, 4.1) keep their numbers.
- The pull request's text: title, summary bullet for this roadmap (Layer 6, 6.1), "Changes to what the route depends on" (the sentence on 4.2) and "What does not change" were read against this head; none is contradicted.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the Chowla–Selberg formula as a class mean, §5.4, and with a unit, §5.5; cited here, not restated), WeilRepresentationsOnBanachSpacesOfData (owns the comparison with the Schrödinger model; cited), DeterminantsOfThetaLiftChains (nothing shared), RiemannHypothesisForDirichletLFunctions, open revision (its ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 owns the class mean for every `D > 4`; named here as the general statement, no longer a supplier).

Source independence: changed passages only; 3 passages compared (the *Needs:* line of 4.2, the ownership bullet, the removed contract entry) with 0 sources, since they cite roadmap sections only and add no source wording; the earlier full review compared 6 passages and found none shared. Katz 1981, Chowla–Selberg 1967 and Shimura 1971 could not be read. Largest share of locators: [ShortProof]; no layer added, removed or reordered since the comparison that found the arrangement independent.

Research link: the change reads the route's objects on the classical theory of CM elliptic curves: Weierstrass's σ at a half-period, the formal group and the divisibility of its invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967); the bounds sit beside Bannai–Kobayashi (2010). Rests on the README: overview, 5.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found; the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the passages that cite them are unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the revision cites (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
