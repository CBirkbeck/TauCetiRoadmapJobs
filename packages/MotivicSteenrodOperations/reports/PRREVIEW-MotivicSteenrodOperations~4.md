# Review of MotivicSteenrodOperations (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. This is an incremental re-review; the folder has not changed since `839970f`, so the round read the pull request's title and description against this head, and they agree with it for this roadmap. There are no small corrections and no format notes; the two deferred points (the second definition of `ν_i`-varieties in NormVarietiesAndRostVarieties, and `core = true` in `metadata.toml`) stand on the board's record, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- none: the previous report, of `839970f`, raised no finding, small correction or format note; its carried points are D01 and D02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Description: §6.6 is "the integral form" of the uniqueness of `βPⁿ` | bidegrees of `βPⁿ ∘ (mod ℓ)` on `H^{2n+1,n}(-, ℤ)`; `n = 1`, `ℓ = 2` | `2n+1 + 2n(ℓ−1) + 1 = 2nℓ+2`, `n + n(ℓ−1) = nℓ`; `n = 1, ℓ = 2`: `(3,1) → (6,2)`; §6.6 and the overview state source `ℤ`, target `ℤ/ℓ` in `(2nℓ+2, nℓ)` | agrees | none |
| Description: "Milnor operations with their Margolis sequences, `νᵢ`-varieties and the motivic degree theorem (§4.5)" | `i = 0`; dimension of a `ν_i`-variety | `Q_0` has bidegree `(2·1−1, 1−1) = (1,0)`, that of `β`; `d = ℓ^i − 1`, `d = ℓ^n − 1` in §4.5; §§3.3, 4.4, 4.5 exist under those titles | agrees | none |
| Description: splitting for `R[b]`, Nakaoka, Suslin–Voevodsky "(§5.6)" | closed form at `b = 4`; `b = 1` | `b = 4`: `R[4ℓ] ⊕ R[2ℓ+2] ⊕ R[2ℓ+3]`, `3 = b − 1` summands; `b = 1`: empty sum, `0` summands; all three items stand in §5.6 | agrees | none |
| Description: "Six roadmaps are added" | folders absent from main among the pull request's | SeveriBrauerVarietiesAndMerkurjevSuslin, UnstableMotivicHomotopyTheory, AlgebraicCobordismAndDegreeFormulas, MotivicSteenrodOperations, NormVarietiesAndRostVarieties, NormResidueIsomorphism: 6; this folder: 2026 insertions, 0 deletions | agrees | none |

The rows for the statements of the folder stand as in the previous review, of `839970f`: no statement changed.

- Folder change since `839970f`: 0 lines (the diff of the folder between the two heads is empty).
- Pull request text: title and the bullet for this roadmap read against the head (overview, §§3.3, 4.4, 4.5, 5.5, 5.6, 6.6, the consumers list); no sentence contradicted, no removed section, declaration or supplier left unstated (the folder is new: 50 headings and 6 declarations added, none removed). The description's sentence that NormResidueIsomorphism §5.3 belongs in Layer 6 beside §6.6 agrees with that section's own text.
- Suppliers of this roadmap: MotivesAndAlgebraicCycles, BordismFormalGroups, EtaleHomotopyTypes and SchemeAndStackFoundations are on main; UnstableMotivicHomotopyTheory and AlgebraicCobordismAndDegreeFormulas are added by this pull request.
- Dependency check: `depcheck: 83 roadmaps, 326 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 64 and 68) and nothing else.
- Automatic checks: all passed at this head. Changes outside the pull request's own folders and record file: none.
- Deferred points checked at this head: NormVarietiesAndRostVarieties §0.2 still defines `ν_i`-varieties and calls itself the one definition; `metadata.toml` still has only the topic line.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, MotivesAndAlgebraicCycles, StableHomotopyKTheoryPartII, BordismFormalGroups; the classical Steenrod algebra and Milnor's dual are shared with BordismFormalGroups, which owns them (§2.2) and is cited; `ν_i`-varieties: D01.

Filed text: none found.

Source independence: changed passages only: 0 passages compared, since the folder did not change; largest share HW, about 145 of about 225 locators; no layer added, removed or reordered, so the contents comparison stands as in the earlier review: independent.

Research link: Layers 4 and 6 are the Margolis exactness, the motivic degree theorem and the uniqueness of `βPⁿ` that Voevodsky (*On motivic cohomology with ℤ/ℓ-coefficients*, 2011) and Haesemeyer–Weibel (2019) use to prove the norm residue theorem; this rests on the README's overview and on HW §§6.7, 13.6–13.7 and 15.8, which I read.

Scope: mainstream mathematics — headline targets are stated in Voevodsky, Publ. Math. IHÉS 98 (2003), and Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019; venues verified in the earlier round (Numdam; DOI 10.23943/princeton/9780691191041). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description beyond its bullet for this roadmap and its opening paragraphs describes the other folders of the pull request; those sentences were not checked here (each folder has a review of its own).

## Source issues

- none

## For the human reviewers

- none
