# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `cd6473b`, and a first reading of the title and description as they now stand. Accepted, with no finding: the one change renames `φ_ϑ` of 3.19 "the cut sum of evaluated data", which repairs the previous small correction and agrees with the formal proof (`seesawDatum` is the cut sum of `evaluatedTensor`); the statement of 3.19 is unchanged, and the title and description agree with this head. There is no small correction and there are two format notes on untouched text, neither blocking; the human reviewers decide whether the title and the folder name keep "the seesaw identity".

## N01 — Untouched text: README, introduction of Layer 4 (lines 1800–1807): the layer "rests on" comparisons that none of its sections needs

The *Needs:* lines of 4.1–4.3 cite none of AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.9 or HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9; the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and the Conventions use them. The sentence could read "The Conventions and the paragraphs *In standard terms* above rest on comparisons that other roadmaps state …".

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 but is also cited in 4.1 (c) (line 1908). Li (1990) is listed for 2.3 and 2.17 but is also cited in the Conventions (line 219), in 2.4 (line 690) and in 2.15 (line 1064).

## Previous findings

The previous review (at `cd6473b`) had no finding (no R item); it had one small correction and two format notes.

- C01 (the name of the 3.19 tensor also described the term of 3.12) — repaired: the heading (line 1740) and the definition (line 1749) read "The *cut sum of evaluated data*, which [ShortProof] calls `New.Data.seesawDatum`"; 3.12 keeps "the tensor product of the evaluated data". The repair introduced no new problem: no other passage of the family used the former name.
- N01 — not repaired; untouched text, written again above as N01.
- N02 — not repaired; untouched text, written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.19: new name, "which [ShortProof] calls `New.Data.seesawDatum`", definition `φ_ϑ = Σ_m(c ↦ ⊗ …)` | `SeesawIdentity.lean` at commit `72fead1`: `evaluatedTensor`, `seesawDatum`; `ϱ = 0, 1` | `seesawDatum ϑ = cutSum ϑ (2ϱ+2) (evaluatedTensor ϑ)`: stage `2`, `4` (`= m`); `evaluatedTensor` = pure tensor of `ϱ+1` = `1`, `2` evaluated data at representatives | name and attribution true | none |
| 3.19 (c), unchanged, against the renamed object | `exists_isAdmissibleCombination_seesawDatum`; `ϱ = 0, 1`; `Q(ϑ) = ∅` | source: one `C` for all `ϑ`, denominator `B^{2m}` (`B⁴`, `B⁸`), size `B^{2ϱ+2}` (`B²`, `B⁴`); README the same | agrees | none |
| 3.12 against 3.19 (the two names now apart) | `Q(ϑ) = ∅` | 3.12: the term, size `1`; 3.19: the cut sum, size `B_M^{2ϱ+2}`; source proof bounds the sum by binding terms of size `1` | consistent | none |
| "cut sum" as a term of the README | 3.16 (b), 3.18 title and text, 3.19 *Method* | used at lines 1716, 1719, 1747 for the weighted sum `Σ_m` over cuts, the same sum as in line 1750 | defined before use | none |
| Description: table row "the seesaw tensor (3.19) → the cut sum of evaluated data" | heading removed and added, merge base against head | `3.19 The seesaw tensor` → `3.19 The cut sum of evaluated data` | agrees | none |
| Description: "Fifteen section headings", "five `Suggested.lean` files", index "in four places", no Lean declaration | diff of the pull request against `main` | 15 retitled layer and section headings plus 2 title lines; 5 Lean files, docstrings only; index: 4 passages (5 lines); this folder 32 + 32 lines | agrees | none |
| Record of the README on `main` | layers at merge base and head | 4 layers at both; Layer 3 keeps id and subject; 5 headings retitled, 0 removed | holds | none |

The rows of the previous review for untouched statements (3.20, 3.18, 2.19, Layer 4, 4.1) stand as in the previous review, of `cd6473b`.

- Source locators checked against the text: 1 file of [ShortProof] at commit `72fead1`, `New/UpperBound/Seesaw/SeesawIdentity.lean` (`evaluatedTensor`, `seesawDatum`, `isInvariant_seesawDatum`, `exists_isAdmissibleCombination_seesawDatum`). Of the seeded sample only 3.12 touches the change (it is the term the new name is told apart from); the other seeded targets lie in untouched text and were not reread.
- Cross-roadmap citations resolved: no roadmap of the family or on `main` cites 3.19 by its title; the generated target list prints the former title, as the description says.
- Library declarations opened: none; `Suggested.lean` declares nothing, so there was no one-tactic probe and no `#check` comparison.
- Files changed outside the folder: only the other roadmap folders of the family that the pull request carries, and the family index; nothing outside the family.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message.

Overlap check: read SeesawForThetaChains, RowTowerAndRallisIdentities, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, ThetaChainsOnDefiniteUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, CompositeThetaLiftsAndShortForms (as read for the previous review; the change adds no object and the overlap report is unchanged); nothing shared beyond what is cited: the global seesaw identity belongs to MetaplecticAutomorphicForms §6.15, the Weil representation and the lifts in standard form to WeilRepresentationsOnBanachSpacesOfData Layer 10, and SeesawForThetaChains §6.14 is a separate identity of another proof. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 2 passages (the heading and the defining sentence of 3.19) compared with 1 source ([ShortProof], `SeesawIdentity.lean`), none shared: the source's docstring describes the object as a weighted sum over the cuts, and the README's name is its own. Largest share [ShortProof], 55 pointer lines, more than all other sources together. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 places it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. This rests on the README's summary and References.

## Not verifiable

- none in the changed passages. The seeded targets in untouched text (1.3, 1.6, 2.7, 2.10, 2.12, 2.16, 3.2, 3.3, 3.7, 3.8, 3.9, 3.14, 3.16, 3.17) were not reread: the change does not affect them.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4, the family index entry), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 43–57, 1784). The description leaves the renaming to the reviewers.
- Scope: the main source [ShortProof] is an unpublished Lean repository, crediting the proof to Levent Alpöge. No refereed source states 3.20.
- Not tested: of [ShortProof]'s Lean files, only `SeesawIdentity.lean` was read this round (`GoodDatum.lean` and `PoincareMap.lean` in the previous one); the wording of the untouched passages was not compared with the other files.
