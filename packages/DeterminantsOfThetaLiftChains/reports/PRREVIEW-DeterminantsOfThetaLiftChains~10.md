# Review of DeterminantsOfThetaLiftChains (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14d8d67` (0 lines), so this round reads the pull request's title and description, which did change, against this head. Accepted: there are no findings, no small corrections and no format notes. Every sentence of the description that concerns this folder (the table row for the proportionality of periods, the bullet on the method paragraph of 5.9, the rewrapping of 2.1 (d)) agrees with the folder's diff against the base, and the counts the description gives for the whole change agree with the head. One fact about the roadmap's main source is left for the human reviewers.

## Previous findings

The previous review, of `14d8d67`, had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Roadmap side | Source or supplier side | Result |
|---|---|---|---|---|
| 5.9 method paragraph, cited by the description's bullet on 5.9 | `J = ∅`; one `o` with `W_o = ∅`, `c_o ≠ 0`; all `c_o = 0` | each of steps one and three is an implication between proportionalities, by one application of §7.4 (c) | WeilRepresentationsOnBanachSpacesOfData §7.4 (c) (README l.2024–2033): (i) sums `= β(r_T)·c_o` ⇒ sums `= β·c_o`; `J = ∅` vacuous; empty `W_o`: `0 = β·c_o`, `β = 0` both sides; `c_o = 0`: both sums `0` | agrees: no equality of a period with an integral is stated, as the description says |
| 5.9 (a) against (b) | `m = 0`; `m = 1` | (b): modulus `∏_{0≤i,j<m} R^turn_{ij}`, factor exponent `2n_m·m²` | `m = 0`: empty product `1`, exponent `0`, the identity transfer; `m = 1`: `R^turn_{00}`, exponent `2n_1`, equal to (a) at `(0, 0)` | agrees |
| Description, table row "the seesaw for periods (7.4 (c)) → the proportionality of periods" | every occurrence of "seesaw" in the folder (22 lines) | 5.9 method and *Needs:* say "the proportionality of periods"; the rest are the supplier's folder name (18), Kudla's identity (l.901, l.1706) and the formal proof's declarations (l.1414) | supplier heading at this head: "7.4 Edge families and the proportionality of periods" (l.2001) | agrees |
| Description, "The words of 2.1 (d): three of its lines are rewrapped" | word-by-word comparison of the diff against the base; rank `t′ = 0` | `H_w(X) = Σ_i (−X)^i q^{i(i−1)/2} T_{w,i}` in one code span on one line; at `t′ = 0` the Pochhammer product is empty, `= 1` | same words at the merge base | agrees; no word changed |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `14d8d67`.

- Folder against `14d8d67`: 0 changed lines. Folder against the merge base: 21 lines of `README.md` (12 insertions, 9 deletions) in two places, 2.1 (d) and 5.9 (method paragraph and the first line of its *Needs:*); no heading, layer or Lean declaration removed, added or retitled; 6 layers kept.
- Pull-request text against the whole change (16 files, all in the ShortGRH family): 15 section headings retitled and one roadmap title (counted in the diff: 15 heading pairs, the README title and the `Suggested.lean` title of CrystallineRepresentationsAndKisinModules); 5 `Suggested.lean` files changed, each in its module docstring only; 4 places changed in the family index; the five corrected passages are the last five bullets of "What changes"; the one changed hypothesis is the open image in IdelicReciprocityCountsAndCyclotomicClassGroups 5.1 (2), and 10.1 (1) has the added sentence on the word *odd*. Each as the description says.
- `umbrellas/GRH-targets.md` at this head: 102 area headings and 2,705 items, and it prints the former titles (for example at its lines 2342, 2616 and 2918), as the description says; it is identical to the file at the merge base. The generator was not rerun, so the figure of 149 roadmaps was not recounted.
- Changes outside the ShortGRH family, against the merge base: none.
- Supplier sections resolved at this head: WeilRepresentationsOnBanachSpacesOfData §7.4 (l.2001, item (c) at l.2024); internal 3.12, 5.1. The 15 targets of the seeded sample lie in passages unchanged since `14d8d67`.
- Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and nothing to probe for padding.
- Dependency check output: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`. The worker's automatic checks all passed at this head.

Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups, NormsOfThetaLiftsAndExchangeIdentities, WeilRepresentationsOnBanachSpacesOfData, ThetaLiftChainsAndTheSeesawIdentity, SeesawForThetaChains, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities as in the previous reviews; the one object the pull request's change to this folder touches, the proportionality of periods, is owned by WeilRepresentationsOnBanachSpacesOfData §7.4 (c) and cited here; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; no passage of the folder changed since `14d8d67`, so none was compared in this round (the method paragraph of 5.9 was compared with [ShortProof] in the previous review, longest shared run 2 words); largest share ShortProof, about 44 of 67 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product and Siegel–Weil formulas (Rallis 1984; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The declarations of [ShortProof] `Lib/Weil/Seesaw.lean` and `Lib/Weil/DualPair/Flip.lean` named in the *Needs:* line of 5.9 (unchanged since the previous review): not reopened in this round.
- The description's figure of 149 roadmaps in the GRH target list: the list was not regenerated here; its 102 areas and 2,705 items were counted in the committed file.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), cited at about 44 of 67 locators; section 5.9 is marked "particular to this proof" and cites no refereed source.
