# Review of DeterminantsOfThetaLiftChains (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `06d5fff`, together with a reading of the pull request's title and description against this head. Accepted: there are no findings, no small corrections and no format notes. The method paragraph of 5.9 now states the first and third steps of a diagonal turn as implications between proportionalities, in the directions that WeilRepresentationsOnBanachSpacesOfData §7.4 (c) and the two steps of the formal proof have, which repairs the one small correction of the previous review; the other change rewraps 2.1 (d) without changing a word. One fact about the roadmap's main source is left for the human reviewers.

## Previous findings

The previous review had no findings (R); its one small correction is accounted for here.

- C01 — repaired: "the proportionality of the periods on the old path is first reduced to that of integrals over the group of `Ỹ^{j+1}_j = Y^{j+1}_j`"; step three "derives the proportionality of the integrals so obtained from that of the periods on the new path".

## Verified sound

| Statement | Instances tried | Roadmap side | Source or supplier side | Result |
|---|---|---|---|---|
| 5.9 method, step one (changed) | diagonal turn at `(j, j)`, `j < m` | proportionality of periods on the old path follows from that of the integrals over the group of `Y^{j+1}_j` | `isProportional_of_columnPeriod` (DiagonalTurns.lean, source l.349–354): hypothesis `columnPeriod … = β·Ξ x`, conclusion `IsProportional (downPath q) Ψ Ξ`; `downPath` passes through `(j, j)` | agrees |
| 5.9 method, step three (changed) | same turn | proportionality of the integrals after the flip follows from that of the periods on the new path | `IsProportional.exists_rowPeriod_eq_mul` (l.382–386): hypothesis `IsProportional (rightPath q) Ψ Ξ`, path through `(j+1, j+1)`; conclusion `rowPeriod … = β·Ξ x` | agrees |
| Both steps against §7.4 (c) | `J = ∅`; one `o` with `W_o = ∅`, `c_o ≠ 0` | each step is one application of §7.4 (c) | §7.4 (c) (supplier README l.2024–2033): hypothesis (i) sums `= β(r_T)·c_o`, conclusion sums `= β·c_o`; `J = ∅` vacuous; empty `W_o` gives `0 = β·c_o`, so `β = 0` on both sides | agrees: an implication between proportionalities, as now worded |
| Direction of the transfer in 5.9 (a), (b) against the reworded method | `m = 1`, one turn; `m = 0` | new path proportional ⇒ row integrals ⇒ (flip, 3.12) column integrals ⇒ old path proportional; (b) composes "starting from the last path" | l.349 and l.382 chained in that order; base case of (b) the identity transfer, factor `#^{2n_m·0} = 1` | agrees |
| 2.1 (d) (rewrapped) | word-by-word comparison of the three lines; rank `t′ = 0` | `H_w(X) = Σ_i (−X)^i q^{i(i−1)/2} T_{w,i}` unchanged, now inside one code span on one line; at `t′ = 0` the Pochhammer product is empty, `= 1` | same words at `06d5fff` and at the merge base; right side `p(α·β⁻¹·X)·Θ_W y` | agrees; no word changed |

The rows of the previous review for untouched statements stand as in that review, of `06d5fff`.

- Source locators checked against the text: 2 declarations of [ShortProof] `New/Determinant/AuxiliaryForms/DiagonalTurns.lean` at commit 72fead1 (source lines 346–354 and 378–390) and its module docstring (lines 8–14). The 15 targets of the seeded sample lie in sections the change does not alter in words (2.1 (d) is rewrapped only; 5.9 is not among them).
- Supplier sections resolved at this head: WeilRepresentationsOnBanachSpacesOfData §7.4 (line 2001, "Edge families and the proportionality of periods", item (c) at 2024) and §6.8 (line 1575); internal 3.12, 5.1.
- README at the merge base against this head: 21 changed lines, no heading removed, added or retitled; 6 layers, all kept; 5.9 (a), (b) and the conditions restated in its *Needs:* line unchanged.
- Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and nothing to probe for padding.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. The worker's automatic checks all passed at this head.
- Changes outside the folder: none outside the ShortGRH family (the nine sibling folders and the family index, the pull request's own).
- Pull-request text against this head: the table row for 7.4 (c), the bullet on the method paragraph of 5.9 (both directions as the head has them), the bullet on 2.1 (d) and "No statement of a section, no hypothesis, formula or section number" agree with the folder's diff against the base. Counted on the whole change: 15 section headings and one roadmap title retitled, 5 `Suggested.lean` files changed in docstrings only, 4 places changed in the family index; each as the description says. The four passages it calls corrections are its last four bullets of "What changes".

Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups, NormsOfThetaLiftsAndExchangeIdentities, WeilRepresentationsOnBanachSpacesOfData, ThetaLiftChainsAndTheSeesawIdentity, SeesawForThetaChains, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities as in the previous review; the one object the change touches, the proportionality of periods, is owned by WeilRepresentationsOnBanachSpacesOfData §7.4 (c) and cited here; nothing else shared by the change.

Source independence: changed passages only; 1 passage (the method paragraph of 5.9) compared with 1 source, [ShortProof] (module docstring of DiagonalTurns.lean, source lines 10–14); longest shared run 2 words ("theta kernel"); largest share ShortProof, about 44 of 67 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product and Siegel–Weil formulas (Rallis 1984; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The declarations of [ShortProof] `Lib/Weil/Seesaw.lean` and `Lib/Weil/DualPair/Flip.lean` named in the *Needs:* line of 5.9 (untouched by the change): those two files were not among the texts available to this review; `seesaw_periods` was checked only through its two applications in DiagonalTurns.lean.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), cited at about 44 of 67 locators; the changed section 5.9 is marked "particular to this proof" and cites no refereed source.
