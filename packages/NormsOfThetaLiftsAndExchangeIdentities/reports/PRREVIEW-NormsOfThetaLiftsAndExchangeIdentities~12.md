# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `1baa1ad`, and this round read the pull request's title and description against this head. Accepted with no finding, no small correction and no format note. The description's statements about this roadmap (a Layer 8 with 8.1 and 8.2) and its counts for the family (22 roadmaps, 122 comparison sections, 243 paragraphs *In standard terms*) agree with the head, and the three renamings made elsewhere in the family since `1baa1ad` leave every citation of this README valid. For the humans there remain the standing facts about the unpublished formal proof the roadmap follows.

## Previous findings

The previous review, of `1baa1ad`, had no finding (no R01), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 8.2 (a), which the description cites ("the algebraic part of a pair with the partial Hecke L-value") | 2.3 (b) at `k = z`, lift data of `(p, ϑ)` | `‖φ_X‖² = B·L·Nm Q(ϑ)^{2z−1}`; times `n_L·|v₀|^{4z}·|π_M t₀|^{2j}`, over `Nm Q(ϑ)^{2z−1}`: exponent `0`, left `A_p·L`; paragraph of 2.5: `(A_p/n_L)·L` | both sides equal; no factor but `L` depends on `ϑ` |
| OneSidedPrimeSumBoundsAndAdmissibleData §3.3, cited here (§3.2 to §3.4), route changed since `1baa1ad` | `n = 1, d = 1`; `n = 2, d = 3`; general `n ≥ 1`, `d ≥ 1` | `4 ≤ 4`; `48 ≤ 12³ = 1728`; `4^n·d = 2^{2n}·d ≤ 2^{n(n+1)}·d^{n+1}` as `2n ≤ n(n+1)` | the form used, `h_E ≤ (2^n·d_E)^{n+1}`, follows; statement of §3.3 unchanged |
| Description: counts for the family | the 22 READMEs at this head | headings "Comparison with the standard theory": 22; sections under them: 122; paragraphs opening **In standard terms.**: 243 (4 here) | as the description says |
| Description: "(Layer 8) … (8.1) … (8.2)" for this roadmap | headings at this head | `## Layer 8: Comparison with the standard theory`, `### 8.1 The denominator of a projection and the congruence module`, `### 8.2 The algebraic part and the partial Hecke L-value` | agree |
| Description: the three renamed notions | this README searched for "sigma function", "even class", "profinite" | 0 occurrences each; no link of this README targets a renamed heading (its links are to README files, its citations to section numbers) | nothing made stale |

The rows for the statements the change does not touch stand as in the previous review, of `1baa1ad`.

- The change since `1baa1ad`: 0 lines in the folder; 13 files in other folders of the family (204 insertions, 160 deletions), all in roadmap folders that are the pull request's own, with the family's index.
- Cross-roadmap citations resolved again where the cited roadmap changed (5): AdelicUnitaryGroupsAndAlgebraicModularForms §§6.4, 6.6, 8.1, 8.5, 8.6 (headings present, their text unchanged; the one changed paragraph is in its 7.1, not cited here); OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (a *Needs:* line only); DivisibilityOfThetaDerivatives §§1.4, 4.2 (the name of `σ` and a *Needs:* line; the statements cited here unchanged); PadicFamilies §§1.7, 1.8 (headings on `main`); CongruencesOfTwistedThetaLifts §§2, 7 (section numbers unchanged by the renaming).
- Library declarations opened (1): `NumberField.classNumber_le_bound`, `TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Basic.lean` line 81 at the pin (`h_F ≤ |d_F|·4^[F:ℚ]`).
- Record: against the merge base the head removes no heading and no layer and adds Layer 8; no Lean declaration removed or added.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Nothing changes outside the family's folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/Suggested.lean` exits 0 with no output. The file declares nothing and is unchanged, so the `#check` pass and the one-tactic probe were empty; the headline 7.5 (d) and the others remain named in the docstring as not statable.
- Automatic checks: all passed. The description was read as far as it is quoted (it is cut inside the list of supplier changes, before the line on this roadmap's suppliers, which the previous review read and which no change since bears on).

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open), DeterminantsOfThetaLiftChains, ShortGRH, ThetaLiftChainsAndTheSeesawIdentity (main), as listed; unchanged in what they share. Two objects are shared, as in the previous review. The squared norm of a lift from `U(1)` as a Hecke L-value: owned here (2.3); ThetaLiftsForDefiniteUnitaryGroups §§3.2, 5.2 own the general-rank formula and are named, not used. The congruence module of an augmentation: owned by PadicFamilies §1.7; 8.1 owns only its reading for a subspace over `𝔬_ι` and cites §1.7. Nothing else shared; the change adds no object.

Source independence: changed passages only. 0 passages compared, as the folder has no changed passage; largest share [ShortProof], 48 of about 110 locators, its text not readable here; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 8 places the route's objects in the standard theory: 2.3 as a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992), 8.1 through congruence modules (Hida 1981; Iyengar–Khare–Manning, via PadicFamilies §1.7), 8.2 beside Shimura–Katz algebraicity (Katz 1978). Rests on the README and Rallis 1984, read.

## Not verifiable

- [ShortProof] (the repository named in the References, at its pinned commit): every pointer line of the seeded sample. The sources service finds no legal class for its host; no sampled section changed since the previous review.
- The part of the description after the cut of the quotation (the later lines of its list of supplier changes, and its Follow-ups) was not read in this round.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (References of the README), accounts for 48 of about 110 source citations and every pointer line.
- Not tested: [ShortProof], the source with the largest share, could not be read through the sources service (its host is in no licence class); wording and arrangement were not compared with it.
