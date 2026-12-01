# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `ec29acc` (0 lines), so the work of this round is the pull request's title and description read against this head. Every sentence of them that concerns this roadmap (the bullet for Layer 7, the counts of layers, sections and paragraphs, the paragraph on the suppliers it gains, the statement on `Suggested.lean` files) agrees with the head. There are no findings, no small corrections and two format notes, carried over and not blocking. One fact about scope is recorded for the human reviewers.

## N01 — The *Origin* lines of 7.1, 7.2 and 7.5 name works with no theorem, section or page

Weil (1965); Rallis (1987) and Li (1992); Siegel (1935), Braun (1941) and Gan, Hanke and Yu (2001) (lines 1674, 1743, 1962). One locator in each would let a reader find the comparison in the literature.

## N02 — The module docstring of `Suggested.lean` lists what cannot be stated at the pins for 1.2–6.9 and does not mention the standard forms of Layer 7 (7.1–7.5)

One bullet saying what these lack (Siegel Eisenstein series and Siegel–Weil sections on the Schwartz–Bruhat model, Hecke L-functions of base changes of characters of `U(1)`, masses of hermitian lattices) would keep the file in step with the README.

## Previous findings

The previous review had no findings (R) and no small corrections; its two format notes are accounted for here.

- N01 — not repaired: the Origin lines of 7.1, 7.2, 7.5 are unchanged; written again as N01.
- N02 — not repaired: `Suggested.lean` is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Description: "Each of the 22 roadmaps gains a last layer … (122 sections in all) … paragraphs "In standard terms" (243 in all)" | headings of the family's READMEs at the head | 22 READMEs have a layer "Comparison with the standard theory"; their `###` sections sum to 122 (5 here); paragraphs opening **In standard terms.** sum to 243 (12 here); 0 at the merge base | agrees |
| Description, bullet for this roadmap (7.1–7.5) | Layer 7 introduction and headings 7.1–7.5 at the head | 7.1 Weil's formula for the Siegel Eisenstein series; 7.2 doubling integral, Rallis form on eigenforms and sharp data; 7.3 strong approximation; 7.4 Hecke; 7.5 local densities, ratio of masses | agrees, clause by clause |
| Description: "gains three suppliers, all on main and named only by its Layer 7 and the passages that refer to it" | roadmap names cited at head and not at the merge base; lines where they occur | new: MetaplecticAutomorphicForms (Summary, 1.4, 2.6, Layer 7, list), AutomorphicLFunctionsAndLocalFactorsPartII (Summary, 4.2, Layer 7, list), GeometryOfNumbersAndQuadraticArithmetic (Summary, 3.3, Layer 7, list); sections §§3.3, 4.5, 5.1, 6.2, 6.4, 6.11, 6.12; §§1.3, 2.2, 2.3, 3.1; §3.2 | agrees |
| Description: cites of sections this pull request adds | README at head; sibling headings at head | WeilRepresentationsOnBanachSpacesOfData §§10.1, 10.2, 10.4, 10.6, 10.7, 10.8 and AdelicUnitaryGroupsAndAlgebraicModularForms §§8.1, 8.2, 8.5 all cited and all present as headings at the head | agrees |
| Description: "no Lean declaration is added, removed or restated; seven `Suggested.lean` files change" | diff of the family against main | 7 `Suggested.lean` files changed, 29 insertions, 8 deletions; this roadmap's is not among them and declares nothing | agrees |
| 7.1 (a), the statement the description's first clause for this roadmap cites | `m = 5`, `p = 2` (`m > 2p`); general `m`, `p` | `s₀ = (m − p)/2 = 3/2`; `s₀ + p/2 = 5/2 = m/2`; in general `(m − p)/2 + p/2 = m/2`, the exponent of the stated law of `sw_f` | holds |

The rows of the previous review for the untouched statements stand as in that review, of `ec29acc`.

- Record: the folder is byte-identical to `ec29acc`; against the merge base the six layers keep their ids and titles, Layer 7 is new, no heading is removed.
- Files changed since `ec29acc` outside the folder (7, all in the family): this README names one of those roadmaps once (GaloisRepresentationsOfUnitaryEigenforms, as a consumer, in the Summary) and none of the three renamed notions; the family index's entry for this roadmap is unchanged. Nothing outside the family's folders changes against main.
- Cross-roadmap citations resolved (9 section headings of two siblings at the head; the list "Results taken from other roadmaps" read against the description's supplier paragraph).
- Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file holds a module docstring only, so there is no declaration to probe with one tactic and no signature to compare.
- Pull request's text: the title and the whole description were read; the sentences that concern this roadmap are those of the table. The seeded sample falls in no changed passage (there is none).
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains (as in the previous review; nothing changed in this folder); the Siegel–Weil formula on Schwartz–Bruhat data and the constant-term formula along an isotropic line are owned by ThetaKernelsForUnitaryDualPairs (§6.4a, §5.7c) and cited here, not owned again. No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share [ShortProof], 46 of about 106 locators; no layer added, removed or reordered since the previous review, so the arrangement was not compared again: independent as in that review.
- Research link: Layer 7 states the route's results as cases of Weil's Siegel–Weil formula (Weil 1965), the doubling method and Rallis inner product formula (Rallis 1984, 1987; Li 1992), Hecke's functional equation (Tate 1950) and the mass formula (Siegel 1935; Gan–Hanke–Yu 2001); rests on the README's Origins and References.

## Not verifiable

- Tate (1950), Platonov and Rapinchuk (1994), Freitag (1991), and the works cited in the Origins of 7.1, 7.2, 7.5 without a locator: not read, as in the previous review; none stands in a changed passage.
- The locators of the sampled sections stand in untouched lines and were not opened again in this round.
- The counts of the description's section "Effect on the generated GRH target list" (areas, roadmaps, items) concern the family's umbrella, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication; Layer 7 relates its statements to refereed literature (Weil 1965, Rallis 1984 and 1987, Tate 1950, Gan–Hanke–Yu 2001).
