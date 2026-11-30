# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 9e43b4f)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `6ebb936`, and a check of the pull request's title and description against this head. Accepted, with no findings. The change re-wraps two displayed formulas (the edge Hecke operator of 1.7 (f) and the dimension bound of 1.12 (a)) so that each code span stands on one line; both formulas are word for word what they were and agree with the formal statements they point to. The description now states the supplier this roadmap gains, and nothing in the title or description is contradicted by this head. One small correction, on untouched text, and two format notes are carried from the previous review; none blocks. The scope and licence questions about the formal proof the family follows remain for the human reviewers.

## C01 — Untouched text: in `README.md`, under *Not owned here*, the bullet on ThetaLiftsForDefiniteUnitaryGroups §2.2 says that the *Needs:* line of 3.5 names its case as background, but that line cites WeilRepresentationsOnBanachSpacesOfData §9.3.

The paragraph *In standard terms* of 3.5 sends the reader to this bullet ("see Not owned here", line 1028), whose last clause (lines 1656–1657) does not describe the *Needs:* line of 3.5 (lines 1030–1031): that line has no background entry and takes the operator identity from WeilRepresentationsOnBanachSpacesOfData §9.3. Replace "its *Needs:* line therefore names that case as background and does not cite §2.2" by "its *Needs:* line takes that case from WeilRepresentationsOnBanachSpacesOfData §9.3 and does not cite §2.2".

## N01 — The *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

"this roadmap's own formulation:", which OneSidedPrimeSumBoundsAndAdmissibleData §7.3 uses for a section of the same kind, would fit line 1556.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime; `M′`, as in the statement of 6.1, would avoid the clash.

## Previous findings

- The review of `6ebb936` had no finding (no R01): it accepted with two small corrections and two format notes.
- Its C01 (the description did not name the supplier gained) — repaired: the description now reads "CompositeThetaLiftsAndShortForms gains one supplier, AdelicUnitaryGroupsAndAlgebraicModularForms (§6.6 (a), (b), on main), cited only by its Layer 6".
- Its C02 — not repaired: "its *Needs:* line therefore names that case as background and does not cite §2.2" (lines 1656–1657); carried as C01 above.
- Its N01 and N02 — not repaired; carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 1.7 (f), the edge Hecke operator (changed lines 381–382; seeded sample) | old against new text; [ShortProof] `New.FrobeniusCycle.edgeHeckeOperator` | word diff of the two versions empty; formal: `(ρ(g_o)·depthPower·ρ(g_t))ᵀ ⊗ transition`, reindexed by `J`, applied to `F(origin(x,b))`, summed over `b` | same formula, matches |
| 1.7 (f), sizes | `|I| = #Exp·|H|` | Kronecker product is `(Exp × H)²`; `J : I ≅ Exp × H` makes it act on `O^I` | well typed |
| 1.12 (a), the dimension bound (changed lines 533–534) | old against new text; [ShortProof] `exists_finrank_defectConditions_le_volume` | only change: `]·` and `vol` joined; formal: `finrank ≤ relIndex(lower Iwahori in Levi)·vol(defectCone a 0 ∩ slab)`, `D s ∈ [1, n + 4tP^{2a′}]`, `t ≥ 2(k+1)`, `a + 1 = a′` | same formula, matches |
| 1.12 (a), range of the degrees | formal `D = n + k + 1 + 4tΣσ`, `0 ≤ Σσ ≤ P^{2a′} − 1` | `D ≥ n + k + 1 ≥ 1`; `D ≤ n + 4tP^{2a′} + (k + 1 − 4t) ≤ n + 4tP^{2a′}` as `4t ≥ 8(k+1)` | holds |
| 1.12 (b) against (a) (cites the changed line) | formal `index_mul_finrank_defectConditions_le` | hypotheses `n > 0`, `θ ≤ 1`, `8Nkt·P^{2a′} ≤ θn`; conclusion `index·dim ≤ (1+θ)·#Monomials^N` | matches README |
| Description: supplier gained | merge-base README against head | base: 0 mentions of AdelicUnitaryGroupsAndAlgebraicModularForms and of §2.10; head: §6.6 (a), (b) and §2.10 (a) in 6.1 and the contracts | description correct |
| Description: sections of this pull request cited | head of the suppliers | OneSidedPrimeSumBounds §7.3 (b), (d) present (Summary, Conventions, 4.9, Layer 6 cite it); WeilRepresentations §9.3, §10.7 present (3.5 cites them) | description correct |

The rows of the previous review for untouched statements stand as in the previous review, of `6ebb936`.

- Source locators checked against the text: 3 declarations in 2 files of [ShortProof] at `72fead1` (`New.FrobeniusCycle.edgeHeckeOperator` and `New.EdgeCoordinates`, ElementaryDivisorTheorem lines 349 and 751; `New.FrobeniusCycle.exists_finrank_defectConditions_le_volume` and `index_mul_finrank_defectConditions_le`, DefectCount lines 756 and 943).
- Cross-roadmap citations resolved again at this head (5), since three supplier READMEs changed after `6ebb936`: AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (on `main` and at this head); OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 (b), (d) (unchanged since); ThetaLiftChainsAndTheSeesawIdentity §2.10 (a) (statement read: trivial stabilisers for `K_0`); WeilRepresentationsOnBanachSpacesOfData §9.3, §10.7.
- The record: unchanged by these 8 lines; against the merge base the head keeps Layers 1–5 and adds Layer 6 with 6.1 (0 headings removed, 2 added).
- The title and description: 22 roadmaps listed, this one among them; "no Lean declaration is added, removed or restated" holds for this folder (`Suggested.lean` unchanged against `main`); four `Suggested.lean` files of the family change, as stated; no route section of this README names 6.1 on a *Needs:* line.
- Automatic checks: all pass at this head (the two spots set aside last time, code spans broken across lines, are what this change repairs). Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file declares nothing, so there were no signatures to compare and no one-tactic probe to run. Nothing outside the 22 roadmap folders and the family index is changed.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); the colength and its comparison with elementary divisors and length are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here; nothing else is shared with the change.

Source independence: changed passages only; 2 passages compared with 1 source ([ShortProof], two files), none shared beyond the formulas themselves; largest share [ShortProof], 47 of the 51 pointer lines; no layer was added, removed or reordered by this change, so the arrangement was not compared again.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets 1.6, 1.13, 2.1, 2.2, 2.8, 2.9, 2.11, 3.1, 3.7, 4.7, 4.8, 5.3, 5.5 and 5.6 lie in text this change does not touch or affect; under the rules of an incremental re-review they were not re-checked. The sampled 1.7 was checked where the change falls in it.
- The description is quoted cut off inside its last paragraph (on ThetaFunctionsAndUnitsOfCMLattices); what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: two files of that repository were read through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
