# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `3bbfe1e`. What was checked: every changed passage (3.20 renamed the chain identity, 3.19 renamed the tensor of evaluated data, 3.18 and Layer 3 retitled, and the rewritten sentences that define the names) against the formal proof's `SeesawIdentity.lean` at the cited commit; the citations of the renamed sections across the family; the layers and items of the README on `main`; and the description. Accepted, with no finding: the statements are unchanged and agree with the formal proof, no id is dropped, and every citation of the renamed sections uses the new names. There is one small correction (the new name of the 3.19 tensor also describes the single tensor product of 3.12, which is one term of its sum) and two format notes on untouched text carried over from the previous review, none blocking; the human reviewers decide whether the title and the folder name keep "the seesaw identity".

## C01 — The new name of `φ_ϑ` in 3.19, "the tensor of evaluated data", also describes the tensor product of 3.12, one term of `φ_ϑ`

A reader who meets the name will take it for the tensor of 3.12, whose bounds differ: size `1` when `Q(ϑ) = ∅` there, against `B_M^{2ϱ+2}` for `φ_ϑ` (3.19 (c)). In 3.19 (line 1749) the *tensor of evaluated data* is `φ_ϑ = Σ_m(c ↦ ⊗_{i≤ϱ} evaluated datum of pair i at representatives of c)`, the weighted sum over the cuts. 3.12, as this change rewords it (lines 1571, 1578), calls each term of that sum "the tensor product of the evaluated data of all pairs of the chain". The formal proof also keeps the two apart: in [ShortProof], `New/UpperBound/Seesaw/SeesawIdentity.lean`, the term is `New.Data.evaluatedTensor`, documented as the tensor product of the evaluated data of all double lifts at representatives of the classes, and `New.Data.seesawDatum` is defined as `cutSum` of `evaluatedTensor`.

The name could say that `φ_ϑ` is the sum over the cuts, for example "the cut sum of evaluated data" or "the summed tensor of evaluated data". Or the name could stay, with 3.19 saying that `φ_ϑ` is the weighted cut sum of the tensors of 3.12.

## N01 — Untouched text: README, introduction of Layer 4 (lines 1799–1807): the layer "rests on" comparisons that none of its sections needs

The *Needs:* lines of 4.1–4.3 cite none of AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.9 or HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. These comparisons are used by the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and by the Conventions. The sentence could read "The Conventions and the paragraphs *In standard terms* above rest on comparisons that other roadmaps state …".

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 but is also cited in 4.1 (c) (line 1908). Li (1990) is listed for 2.3 and 2.17 but is also cited in the Conventions (line 219), in 2.4 (line 690) and in 2.15 (line 1064).

## Previous findings

The previous review (of the pull request that added Layer 4, at `11fa869`; the folder is unchanged from that head to the merge base) had no finding.

- C01 (a count in that pull request's description): not applicable here. It concerned the other pull request's text, which has merged, and this description does not repeat the count.
- N01: not repaired; it is in untouched text that the change does not affect, so it is restated above as N01, "Untouched text".
- N02: not repaired; same position, restated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.20, renamed the chain identity (Summary, 3.20, `Suggested.lean` docstring); statement unchanged | `m = 2` (`ϱ = 0`), `m = 4` (`ϱ = 1`); `seesaw_identity` in [ShortProof] | size `B^{2m}·B^{2ϱ+2} = B^{3m}`: `B⁶`, `B¹²`, i.e. `M^{3fmn_m²}`; `c ∈ ℂˣ`, every twist, ramified `φ` on both sides | agrees | none |
| 3.20: "[ShortProof] calls 3.20 the seesaw identity (`New.Data.seesaw_identity`)" | `SeesawIdentity.lean` at the cited commit | docstring headed "Seesaw identity"; `theorem seesaw_identity` inside `namespace New.Data` | true | none |
| 3.19: name, definition, "which [ShortProof] calls `New.Data.seesawDatum`" | `seesawDatum`, `evaluatedTensor` in the same file | `seesawDatum = cutSum (evaluatedTensor)`; 3.12's single tensor product is `evaluatedTensor` | attribution true; name also fits 3.12's term | C01 |
| 3.19 (a)–(c), *Origin* reworded | `ϱ = 0, 1`; `Q(ϑ) = ∅` | (a) fixed by tuples with `b_m = 1`; (c) denominator `B^{2m}`, size `B^{2ϱ+2}`; Origin names invariance, (b), glued vacua | agrees with source and statement | none |
| 3.12, *Origin* "tensor product" | `ϱ = 0` (one factor, last pair); `Q(ϑ) = ∅` | denominator `B^{2m}`, size `1`: the values used in the proof of 3.19 (c) | agrees | none |
| 3.18, retitled "The outer integrals as cut sums" | `k = 0`, `k = m − 1` | string length `m − 2 − k`: `m − 2`, and `0` (source: `2ϱ + 1 − (k + 1)` in ℕ); (b) gives `c·Σ_{k+1}(S)`; (a) is the adjointness | title fits (b) | none |
| Layer 4 introduction, 4.1 *Origin* (renamed) | 4.1 (a) at a pair `Y_{2i} → Y_{2i+2}` | `ϰ = (ν_{2i+1}ν_{2i+2})^{−1}` of weight `2κ + (4i + 4)Δ > 0`, so `ϰ ≠ 1`; two seesaw steps, 3.14 (b) and 3.18 (a), as stated in 3.20 | consistent | none |
| Record of the README on `main` | layers and headings, merge base against head | 4 layers, Layer 3 id and subject kept; 5 headings retitled, 0 removed; no link to an old anchor on `main` or at an open head | holds | none |
| Description: "Fifteen headings", "five `Suggested.lean` files", "No Lean declaration" | diff of the family | 15 headings retitled; 5 Lean files, docstrings only; this folder declares nothing | agrees | none |
| Citations of 3.18–3.20 in other roadmaps | family READMEs at head, `main`, open heads | OneSidedPrimeSumBoundsAndAdmissibleData (7 places), CompositeThetaLiftsAndShortForms (2) and the family index (2) use the new name; old titles survive only in generated umbrella and status files | holds | none |

- Source locators checked against the text: [ShortProof] `New/UpperBound/Seesaw/SeesawIdentity.lean` at commit `72fead1`, read through the sources service from the repository owner's page (manifest unchanged): the statements of 3.17, 3.18 (a), (b), 3.19 (a)–(c) and 3.20, and the namespace `New.Data`. The other seeded targets (1.4, 1.5, 2.1, 2.2, 2.10, 2.19, 3.1, 3.5, 3.8, 3.14, 4.2) lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §§3.3, 3.8, 6.15 (titles on `main`); WeilRepresentationsOnBanachSpacesOfData §§6.4, 6.15 and §8.8 under its new title at this head; the citations of §3.20 in OneSidedPrimeSumBoundsAndAdmissibleData and CompositeThetaLiftsAndShortForms.
- Library declarations opened: none; `Suggested.lean` declares nothing, so there was no one-tactic probe and no `#check` comparison.
- Files changed outside the folder: only the nine other roadmap folders of the family that the pull request names as its own, and the family index.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message.

Overlap check: read SeesawForThetaChains, RowTowerAndRallisIdentities, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, ThetaChainsOnDefiniteUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, CompositeThetaLiftsAndShortForms. The change adds no object. The shared objects and their owners are as in the previous review: the global seesaw identity belongs to MetaplecticAutomorphicForms §6.15 (cited by 4.1); the Weil representation and the lifts in standard form belong to WeilRepresentationsOnBanachSpacesOfData Layer 10 (cited); SeesawForThetaChains §6.14 is a separate identity of the other proof (line 2104 says that neither is deduced from the other). "The chain identity" names no object of another roadmap (RowTowerAndRallisIdentities uses the phrase once, informally, at the open head). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 7 passages were compared with 1 source ([ShortProof] `SeesawIdentity.lean`): the Summary's definition of the name, the *Origin* lines of 3.12 and 3.19, the defining sentence of 3.19, the new sentence of 3.20, the title of 3.18 and the docstring bullet of `Suggested.lean`. The longest shared run is 7 words, the noun phrase "the tensor product of the evaluated data" (3.12 *Origin* against the docstring of `evaluatedTensor`), which names the object. The largest share of locators is [ShortProof], 46 of about 66. No layer was added, removed or reordered (Layer 3 was only retitled), so the arrangement was not compared again.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 places it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1957/58) and Wang (2025), Theorem 4.5. This rests on the README's summary and References and on [ShortProof] lines 7–14.

## Not verifiable

- `New/UpperBound/Seesaw/GoodDatum.lean` of [ShortProof], the pointer of 3.12, was not fetched. The reworded *Origin* of 3.12 agrees with how `SeesawIdentity.lean` uses `exists_isAdmissibleCombination_gluedVacuum`.

Automatic checks set aside as false positives: the check that a pull request edits nothing outside the roadmap folder under review (so that no other roadmap is changed without its own review) lists the 14 files of the nine other ShortGRH roadmap folders and of the family's index. Those folders and the index are part of this same pull request, each with a review of its own, so their files are not edits outside it; the check should treat the sibling folders a pull request carries as its own.

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4, the family index entry), while the text now calls 3.20 the chain identity and says that it is not the literature's seesaw identity (lines 41–51, 1784). The description leaves the renaming to the reviewers.
- Scope: the main source [ShortProof] is an unpublished Lean repository marked "Research artifact", crediting the proof to Levent Alpöge "with Claude" ([ShortProof] lines 7–14). No refereed source states 3.20.
- Not tested: of [ShortProof]'s Lean files, only `SeesawIdentity.lean` was read; the wording of the untouched passages was not compared with the other files.
