# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 11d52a8)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder has not changed since the review of `7660caf`, which accepted it; this round read the pull request's title and description against the folder's change and against this head, and checked again the supplier sections that the folder cites and that changed since (ThetaFunctionsAndUnitsOfCMLattices §§6.4, 6.5, 6.6). The title and the part of the description that could be read agree with the head for this roadmap. One question to the author stays open (the locator in Katz 1981), and the human reviewers have the same two points as before.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so at which statement and page? No legal copy of Katz (1981) could be found, so the attribution is unchecked.

## Previous findings

- none: the review of `7660caf` had no finding, no small correction and no format note; its one question is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 *In standard terms* (cites ThetaFunctionsAndUnitsOfCMLattices §6.6 (b), (c), whose proof route changed) | `d = 7`, `h = 1` | `(L′/L)(1, χ_K)`: series `0.015640`, Gamma side `0.015636`; §6.6 (c): both sides `13.08193` | holds; (b), (c) keep their letters, Lerch's formula added as (d) | none |
| 6.1 (c), last sentence (cites §6.4 (d), whose proof route changed) | `d = 7`: `p = 2` split, `p = 3` inert, `p = 7 = d` | heights `1, 2, 2`; `γ₂ = 0`, `γ₃ = 3/8 = 1/2 − 1/8`, `γ₇ = 1/12` | §6.4 (d) still states the dichotomy; values agree with 2.1 | none |
| 6.1 (a), (c) (cite §6.4, (a), (b)) | supplier text at this head | `Ê^y_C := 𝔶_C(Ê_C(𝔶_C⁻¹(Z₀), 𝔶_C⁻¹(Z₁)))` over `ℤ[a₁]`; `log_{Ê_C}(ξ̂) = z`; `𝒪[[y]] = 𝒪[[ξ̂]]` | statements unchanged since `7660caf` | none |
| 4.7 *In standard terms* (cites §6.5 (b), (c)) | supplier diff since `7660caf` | only the *Origin* line changed (Milne's `art` is the reciprocal, so his `s` is `κ⁻¹`); consistent with "inverse has Artin symbol `σ`" here | holds | none |
| Description: "Each of the 22 roadmaps gains a last layer" | folder's change against the base; the pull request's file list | Layer 6 added, 0 headings removed; 22 folders changed, 26 files | agrees | none |
| Description: "no Lean declaration is added, removed or restated; four `Suggested.lean` files change" | this folder; the pull request's file list | this folder's `Suggested.lean` unchanged; 4 `Suggested.lean` files in the change, none here | agrees | none |
| Description: "No numbered statement of the route is removed" | the 14 deleted lines of this folder | the display of `D_p(κ)` in 3.1 reset as a block, same terms; summary, ownership and reference lines extended | agrees | none |
| Description: "No route section depends on a comparison section" | every `*Needs:*` line of Layers 1–5 | none names 6.1; 6.1 is named only in the summary and in paragraphs *In standard terms* | agrees | none |

The rows of the previous review for the untouched statements (6.1 (b), 5.5, 3.1, the headlines) stand as in the previous review, of `7660caf`.

- Folder since `7660caf`: 0 changed lines. Suppliers changed since: ThetaFunctionsAndUnitsOfCMLattices (§6.4 (d) route, §6.5 origin, §6.6 (b) route and new (d)) and WeilRepresentationsOnBanachSpacesOfData (7.2 and 10.9 only, which this roadmap does not cite).
- Cross-roadmap citations resolved again at this head: ThetaFunctionsAndUnitsOfCMLattices §6.4 (a), (b), (d), (e), §6.5 (b), (c), §6.6 (b), (c); WeilRepresentationsOnBanachSpacesOfData §§10.1, 10.2, 10.4, 10.6, 10.7 are untouched since `7660caf`.
- Suppliers: the revision adds none. The four roadmaps its new text names (ThetaFunctionsAndUnitsOfCMLattices, WeilRepresentationsOnBanachSpacesOfData, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, TaylorBoundsAndDepthsOnHeightTwoFormalGroups) are all cited by the README at the merge base.
- Record: the five layers of the README at `30bd232` keep their ids and titles; Layer 6 is new; no item removed.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean`: no messages; it has no declaration and no `sorry`, and its docstring names the three headlines as not statable at the pins, so there is nothing for the one-tactic probe.
- Source locators: none in the changed passages (the folder did not change); no library declaration needed opening.
- Changes outside the roadmap folders of this pull request: none.

The pull request's text: the title and the general paragraphs ("What changes", "What does not change") were read against this folder; the description names no supplier change for this roadmap and there is none. The quoted description is cut in its closing list of per-roadmap suppliers; what follows the cut was not read.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the formal group law of `y`, the ring `𝒪[[y]]` and the comparisons of `σ`, `θ`, complex multiplication and Chowla–Selberg; all cited here, none restated), WeilRepresentationsOnBanachSpacesOfData (owns the comparison with the Schrödinger model and the theta distribution; cited), DeterminantsOfThetaLiftChains (nothing shared), RiemannHypothesisForDirichletLFunctions, open revision (its TaylorBoundsAndDepthsOnHeightTwoFormalGroups owns Legendre's bound, cited; nothing else shared).

Source independence: changed passages only; the folder has no changed passage since `7660caf`, so 0 passages compared with 0 sources in this round; the previous review compared 6 passages and found no source wording. Katz 1981, Chowla–Selberg 1967 and Shimura 1971 could not be read. Largest share of locators: [ShortProof]; no layer was added, removed or reordered since the previous comparison, which found the arrangement independent.

Research link: the change reads the route's objects on the classical theory of CM elliptic curves: Weierstrass's σ at a half-period, the formal group and the divisibility of its invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967); the bounds sit beside Bannai–Kobayashi (2010). Rests on the README: overview, 5.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found; the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the passages that cite them are unchanged, and were checked against ThetaFunctionsAndUnitsOfCMLattices §§6.5, 6.6 and a computation for `d = 7`.
- The end of the pull request's description, after the point where the quoted copy is cut: not read.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the revision cites (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
