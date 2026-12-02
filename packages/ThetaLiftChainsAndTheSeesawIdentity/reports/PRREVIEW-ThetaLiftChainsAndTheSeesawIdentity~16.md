# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3415 at cd6473b)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 64 changed lines since `3bbfe1e`. What was checked: every changed passage (3.20 renamed the chain identity, 3.19 renamed the tensor of evaluated data, 3.18 and Layer 3 retitled, the reworded *Origin* lines of 3.12 and 3.19, and the sentences that define the names) against `SeesawIdentity.lean` and `GoodDatum.lean` of the formal proof at the cited commit; the citations of the renamed sections across the family; the layers of the README on `main`; and the description. Accepted, with no finding: the statements are unchanged and agree with the formal proof, no id is dropped, and the folder is the same as at the head the previous review read. There is one small correction, still open from the previous review (the new name of the 3.19 tensor also describes the tensor product of 3.12, which is one term of its sum), and two format notes on untouched text, none blocking; the human reviewers decide whether the title and the folder name keep "the seesaw identity".

## C01 — The new name of `φ_ϑ` in 3.19, "the tensor of evaluated data", also describes the tensor product of 3.12, one term of `φ_ϑ`

A reader who meets the name will take it for the tensor of 3.12, whose bound differs: size `1` when `Q(ϑ) = ∅` there, against `B_M^{2ϱ+2}` for `φ_ϑ` (3.19 (c)). In 3.19 (line 1749) the *tensor of evaluated data* is `φ_ϑ = Σ_m(c ↦ ⊗_{i≤ϱ} evaluated datum of pair i at representatives of c)`, the weighted sum over the cuts. 3.12, as this change rewords it (lines 1571, 1578), calls each term of that sum "the tensor product of the evaluated data of all pairs of the chain". The formal proof keeps the two apart: in [ShortProof], `New/UpperBound/Seesaw/SeesawIdentity.lean`, the term is `New.Data.evaluatedTensor` (a pure tensor of the evaluated data at representatives of the classes), and `New.Data.seesawDatum` is the cut sum of `evaluatedTensor`; `New/UpperBound/Seesaw/GoodDatum.lean` bounds the term by `1` and `SeesawIdentity.lean` the sum by `B^{2ϱ+2}`.

The name could say that `φ_ϑ` is the sum over the cuts, for example "the cut sum of evaluated data" or "the summed tensor of evaluated data". Or the name could stay, with 3.19 saying that `φ_ϑ` is the weighted cut sum of the tensors of 3.12.

## N01 — Untouched text: README, introduction of Layer 4 (lines 1799–1807): the layer "rests on" comparisons that none of its sections needs

The *Needs:* lines of 4.1–4.3 cite none of AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.9 or HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. These comparisons are used by the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and by the Conventions. The sentence could read "The Conventions and the paragraphs *In standard terms* above rest on comparisons that other roadmaps state …".

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 but is also cited in 4.1 (c) (line 1908). Li (1990) is listed for 2.3 and 2.17 but is also cited in the Conventions (line 219), in 2.4 (line 690) and in 2.15 (line 1064).

## Previous findings

The previous review (at `06d5fff`) had no finding. The folder is unchanged from that head to this one; the only change of the pull request since then is in the Summary of CompositeThetaLiftsAndShortForms, which has a review of its own and now describes 3.20 as this roadmap states it (the image under the Poincaré map, 2.19 and 4.2 (c)).

- C01 (the name of the 3.19 tensor): not repaired; line 1749 still reads "The *tensor of evaluated data*, which [ShortProof] calls `New.Data.seesawDatum`". It is in text this change wrote, so it is restated above as C01. It does not block.
- N01: not repaired; untouched text that the change does not affect, restated above as N01.
- N02: not repaired; same position, restated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.20, renamed the chain identity (Summary, 3.20, `Suggested.lean` docstring); statement unchanged | `m = 2` (`ϱ = 0`), `m = 4` (`ϱ = 1`); `seesaw_identity` in [ShortProof] | size `B^{2m}·B^{2ϱ+2} = B^{3m}`: `B⁶`, `B¹²`; with `B = M^{f n_m²}` this is `M^{3fmn_m²}`; source: `∃ c : ℂˣ, ∀ ϑ, ∃ Ψ`, ramified `φ` | agrees | none |
| 3.20: "[ShortProof] calls 3.20 the seesaw identity (`New.Data.seesaw_identity`)" | `SeesawIdentity.lean` line 624 at commit `72fead1` | docstring headed "Seesaw identity"; `theorem seesaw_identity` in `namespace New.Data` | true | none |
| 3.19: name, definition, "which [ShortProof] calls `New.Data.seesawDatum`" | `seesawDatum` (line 503), `evaluatedTensor` (line 491) | `seesawDatum = cutSum (evaluatedTensor)`; `evaluatedTensor` is the pure tensor of `ϱ + 1` evaluated data | attribution true; name also fits 3.12's term | C01 |
| 3.19 (a)–(c), *Origin* reworded | `ϱ = 0, 1`; `Q(ϑ) = ∅` | source: denominator `B^{2m}` (`B⁴`, `B⁸`), size `B^{2ϱ+2}` (`B²`, `B⁴`); *Origin* names invariance, (b), glued vacua | agrees | none |
| 3.12 (seeded sample), *Origin* "tensor product" | `GoodDatum.lean` line 535; `ϱ = 0` (one factor); `Q(ϑ) = ∅` | source: one `C` for all `ϑ`, points integral away from `q`, denominator `B^{2m}`, size `1`, pure tensor over `i ≤ ϱ` | agrees | none |
| 3.18, retitled "The outer integrals as cut sums" | `k = 0`, `k = m − 1` | (b) gives a constant times a weighted cut sum at stage `k + 1`: stages `1` and `m`; (a) is the adjointness | title fits (b) | none |
| 2.19 (seeded sample; cited by the changed Summary) | `PoincareMap.lean` lines 188–198; `t ↦ ct` | `poincareAt g t` defined on source forms; `inner y (𝒫φ)` against principal forms; `𝒫_{g,ct} = c·𝒫_{g,t}` both sides linear in `t` | agrees | none |
| Layer 4 introduction, 4.1 *Origin* (renamed) | 4.1 (c) | two kinds of seesaw step named, 3.14 (b) and 3.18 (a), the same two as in 3.20's last paragraph | consistent | none |
| Record of the README on `main` | layers and headings, merge base against head | 4 layers at both; Layer 3 keeps id and subject; 5 headings retitled, 0 removed; no link to an old anchor of these headings on `main` | holds | none |
| Description: "Fifteen section headings", "five `Suggested.lean` files", index "in four places" | diff of the pull request | 15 added heading lines; 5 Lean files changed; family index 4 lines replaced; this folder: 32 + 32 lines, docstring only in Lean | agrees | none |

- Source locators checked against the text: [ShortProof] at commit `72fead1`: `SeesawIdentity.lean` (3.19 (a)–(c), 3.20, `evaluatedTensor`, `seesawDatum`), `GoodDatum.lean` (3.12), `PoincareMap.lean` (2.19). The other seeded targets (1.3, 1.4, 2.3, 2.4, 2.5, 2.8, 2.14, 2.15, 3.3, 3.5, 3.7, 3.17, 4.3) lie in untouched text that the change does not affect and were not reread.
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §§3.3, 3.8, 6.15 (titles on `main`); WeilRepresentationsOnBanachSpacesOfData §6.4 (adjointness, in its statement), §6.15, and §8.8 under its new title at this head; OneSidedPrimeSumBoundsAndAdmissibleData (lines 1005, 1052) and the family index cite §3.20 as the chain identity.
- Library declarations opened: none; `Suggested.lean` declares nothing, so there was no one-tactic probe and no `#check` comparison.
- Files changed outside the folder: only the nine other roadmap folders of the family that the pull request carries, and the family index.
- Dependency check: `depcheck: 15 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message.

Overlap check: read SeesawForThetaChains, RowTowerAndRallisIdentities, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, ThetaChainsOnDefiniteUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, CompositeThetaLiftsAndShortForms (the first five and SiegelWeilAndRallisFormulasOnUnitaryGroups as read for the previous review, the folder and the overlap report being unchanged; the citations into the other three reread at this head). The change adds no object. The global seesaw identity belongs to MetaplecticAutomorphicForms §6.15 (cited by 4.1); the Weil representation and the lifts in standard form to WeilRepresentationsOnBanachSpacesOfData Layer 10 (cited); SeesawForThetaChains §6.14 is a separate identity of another proof (line 2104 says so). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 7 passages were compared with 1 source ([ShortProof], `SeesawIdentity.lean` and `GoodDatum.lean`): the Summary's sentence on the name, the *Origin* lines of 3.12 and 3.19, the defining sentence of 3.19, the new sentence of 3.20, the title of 3.18 and the docstring bullet of `Suggested.lean`. The longest shared run is 7 words, "the tensor product of the evaluated data" (3.12 *Origin* against the docstring of `evaluatedTensor`), a noun phrase that names the object. The largest share of locators is [ShortProof], with 55 pointer lines, more than all other sources together. No layer was added, removed or reordered (Layer 3 was only retitled), so the arrangement was not compared again.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 places it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. This rests on the README's summary and References.

## Not verifiable

- none in the changed passages. The seeded targets in untouched, unaffected text were not reread (listed above).

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4, the family index entry), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 43–51, 1784). The description leaves the renaming to the reviewers.
- Scope: the main source [ShortProof] is an unpublished Lean repository, crediting the proof to Levent Alpöge. No refereed source states 3.20.
- Not tested: of [ShortProof]'s Lean files, only `SeesawIdentity.lean`, `GoodDatum.lean` and `PoincareMap.lean` were read; the wording of the untouched passages was not compared with the other files.
