# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The 33 lines changed since `2ff7e36` rename the function `σ` of a CM lattice from "sigma function" to "reduced theta function" in the overview, the table of notation, 2.1, the scope paragraph and the ownership list; no statement, section number or citation changes. The new name agrees with ThetaFunctionsAndUnitsOfCMLattices §1.2 and §6.1 at this head, the relation `σ = σ_W·exp(−s₂z²/2)` was recomputed, and the description states the renaming. One question to the author stays open (the locator in Katz 1981), and the human reviewers have the same two points as before.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so at which statement and page? No legal copy of Katz (1981) could be found, so the attribution is unchecked.

## Previous findings

- none: the review of `2ff7e36` had no finding, no small correction and no format note; its one question is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 (renamed, line 370): `σ` is odd, `σ′(0) = 1`, `σ(z + l) = ε(l)·exp(H(l, z) + H(l, l)/2)·σ(z)`, and `σ = σ_W·exp(−s₂z²/2)` | general `l`; `Λ = ℤ[i]`, `l = 1` | `σ_W` factor `ε·exp(η(l)(z + l/2))`; Gaussian gives `exp(−s₂l(z + l/2))`; product `ε·exp((π/A)l̄(z + l/2))`. `ℤ[i]`: `−exp(πz + π/2)` both sides | equal | none |
| 2.1: `η(l) = s₂l + (π/A)l̄` | `Λ = ℤ + ℤτ`, `η(1) = G₂(τ)`, `η(τ) = τG₂ − 2πi`; `τ = i` | `s₂ = G₂ − π/Im τ`; then `s₂τ + (π/A)τ̄ = τG₂ − 2πi`; `τ = i`: `G₂ = π`, `s₂ = 0`, `η(i) = −πi`, Legendre `πi + πi = 2πi` | consistent | none |
| 2.1: "its second logarithmic derivative is `−℘`, not `−℘ − s₂`" (of `σ_W`) | `log σ = log σ_W − s₂z²/2` | `(log σ_W)″ = −℘`; `(log σ)″ = −℘ − s₂`, as ThetaFunctionsAndUnitsOfCMLattices §6.1 (c) | agrees | none |
| 2.1 (changed sentence): [ShortProof] calls `σ` the sigma function, the literature's name for `σ_W` | ThetaFunctionsAndUnitsOfCMLattices §1.2 "In standard terms" at this head | same statement there; Bannai–Kobayashi (2010), in the References, use "reduced theta function" for `σ_W` times this Gaussian | name is the literature's | none |
| Scope paragraph and ownership bullet (changed): comparisons cited as §6.1, §6.2, §6.4, §6.5, §6.6 | headings of ThetaFunctionsAndUnitsOfCMLattices at this head | 6.1 reduced theta vs Weierstrass sigma; 6.2 `θ` and the Weierstrass model; 6.4 formal group; 6.5 CM and Artin map; 6.6 Kronecker, Chowla–Selberg | all five resolve | none |
| Description: the "sigma function" of a lattice "is now the reduced theta function"; the proof's names remain only where the text says what the proof calls an object | every "sigma" in the README at this head | 7 lines: 4 are Weierstrass's `σ_W` or titles of references, 1 is the [ShortProof] sentence of 2.1; none names `σ` | agrees | none |

The rows of the previous reviews for the untouched statements (4.2, 6.1, 4.7, 5.5, 3.1, the headlines) stand as in the previous review, of `2ff7e36`.

- Folder since `2ff7e36`: 33 changed lines (17 insertions, 16 deletions), all in the README: the overview, one row of the table of notation, the definition of `σ` in 2.1, the scope paragraph, one ownership bullet.
- Cross-roadmap citations resolved: ThetaFunctionsAndUnitsOfCMLattices §1.2, §§6.1, 6.2, 6.4, 6.5, 6.6 and Layer 6 at this head (its sections keep their numbers under the renaming); WeilRepresentationsOnBanachSpacesOfData Layer 10 is untouched since `2ff7e36`.
- Record: the five layers of the README at the merge base keep their ids and titles; Layer 6 is new; the change since `2ff7e36` removes no heading and no item.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean`: no messages; it has no declaration and no `sorry`, and its docstring names the headlines as not statable at the pins, so there is nothing for the one-tactic probe and no signature to compare. The file is unchanged since `2ff7e36`.
- Source locators: none in the changed passages; the seeded sample does not fall in them. No library declaration needed opening.
- Changes outside the roadmap folders of this pull request: none (22 folders of the family and its index). The nine files changed outside this folder since `2ff7e36` are the pull request's own; of them this README cites ThetaFunctionsAndUnitsOfCMLattices, checked above.
- The pull request's text: the title, the summary bullet for this roadmap (Layer 6, 6.1) and the paragraph on the three replaced names were read against this head; none is contradicted, and the renaming is stated.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the reduced theta function `σ_Λ`, §1.2, and its comparison with Weierstrass's sigma function, §6.1; cited here, not restated), WeilRepresentationsOnBanachSpacesOfData (owns the comparison with the Schrödinger model; cited), the family index ShortGRH (nothing owned), RiemannHypothesisForDirichletLFunctions and ThetaChainsOnDefiniteUnitaryGroups, open (the latter's reduced theta function `θ` of §3.1c is identified with `σ_Λ` in ThetaFunctionsAndUnitsOfCMLattices §1.2; nothing shared with this roadmap).

Source independence: changed passages only; 5 passages compared (the overview sentence, the table row, the definition in 2.1, the scope paragraph, the ownership bullet) with 0 sources, since the change is a renaming that adds no source wording; the earlier full review compared 6 passages and found none shared. Katz 1981, Chowla–Selberg 1967 and Shimura 1971 could not be read. Largest share of locators: [ShortProof]; no layer added, removed or reordered since the comparison that found the arrangement independent.

Research link: the change reads the route's objects on the classical theory of CM elliptic curves: Weierstrass's σ at a half-period, the formal group and the divisibility of its invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967); the bounds sit beside Bannai–Kobayashi (2010). Rests on the README: overview, 5.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found; the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the passages that cite them are unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the revision cites (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
