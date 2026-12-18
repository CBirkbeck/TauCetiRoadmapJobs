# Review of AdelicAlgebraicGroups (pull request #7167 at 01b395a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 19 changed lines since `7920d6c`. I checked the edited idele-measure item of §0.4, the Checks it keeps and the one it drops, Layer 0's Dependencies and the supplier contract against AnalyticNumberTheoryPartII §§5.3f, 5.3h and 5.3j and GlobalFields §4.3 at this head, the [Rosengarten] locator in the item, the pinned Tau Ceti idele measure, the dependency order and the elaboration. The mathematics is right: removing the comparison and the `ℚ(i)` Check is required, since under the new §5.3j both would be false. One finding blocks. After the change, §0.4 and AnalyticNumberTheoryPartII §5.3j define the same measure, and §0.4 does not cite §5.3j, although the new supplier-contract sentence calls §5.3j the idele measure of §0.4. There are two small corrections, one of them on untouched text, and no format notes. One question is left for the human reviewers: whether the regenerated GRH lists should travel with this pull request.

## R01 (P2) — After this change §0.4 and AnalyticNumberTheoryPartII §5.3j define the same idele measure `d^×x`, and §0.4 does not cite §5.3j

The measure now has two owners on `main`. An implementer or a consumer cannot tell which definition to build on, and nothing stops the two from drifting apart again, as they had before this change. GlobalFields §4.3 at this head already names both. Its line 1464 says `μ_K^×` "is the measure of AdelicAlgebraicGroups §0.4", and its line 1475 says it "is the measure of AnalyticNumberTheoryPartII §5.3j".

Here is how I checked it. At this head §5.3j (AnalyticNumberTheoryPartII README, line 657) puts `d^×x_v = (1−q_v^(−1))^(−1) dx_v/|x|_v` with `dx_v(O_v) = 1`, so `O_v^×` has mass 1. It takes `dx/|x|` on `ℝ` and `2dxdy/|z|_ℂ` on `ℂ`, and forms their restricted product by §5.3f. §0.4 (lines 461–466) takes the restricted product of the same local measures, so the two agree on boxes and are equal by the uniqueness of §5.3f. For example, over `ℚ(i)`, `∏_v 𝒪_v^×` times the annulus `1 ≤ |z| ≤ e` has mass `4π` under both. At the place above 2, §5.3j's own Check gives `2 · (1/2) = 1` for `O_v^×`. The new contract sentence (line 6289) says §5.3j "is the idele measure of §0.4". But §0.4's *Needs* line (line 474) names only §5.3f, and Layer 0's Dependencies (lines 507–510) name only §§5.3f and 5.3h. §0.4 still says "define the measure `d^×x`" and calls `vol(𝒪_v^×) = 1` "this roadmap's convention" (line 468). AnalyticNumberTheoryPartII comes earlier in the merge order, so it is the owner.

The smallest change keeps the item, its statement and its Checks, since they are this roadmap's record, and takes the measure from the supplier. It would open "Let `d^×x` be the Haar measure on `𝔸_K^×` of AnalyticNumberTheoryPartII §5.3j; prove that, through the topological isomorphism …, it is the restricted product …". It would say that the normalization `vol(𝒪_v^×) = 1` is §5.3j's. It would add AnalyticNumberTheoryPartII §5.3j to the item's *Needs* line and to Layer 0's Dependencies. If you wish, the AnalyticNumberTheoryPartII entry for this roadmap among its downstream consumers (its line 3101) could then name §5.3j as well.

## C01 — GlobalFields still takes from §0.4 the factor `|d_K|^(1/2)` between two multiplicative measures, which this change removes from §0.4

A reader of GlobalFields who follows its citation finds nothing in §0.4. GlobalFields' "From AdelicAlgebraicGroups" paragraph (GlobalFields README, lines 1757–1762) lists, under §0.4, "the factor `|d_K|^(1/2)` between the two multiplicative measures; compared in §§3.1, 4.2 and 4.3". The sentence that stated this factor in §0.4 (lines 469–472 at the merge base) is the one this change deletes. The ratio now stands in AnalyticNumberTheoryPartII §5.3j ("the product of these measures with the archimedean ones is `|d_F|^(−1/2)d^×x`"), and GlobalFields' own "From AnalyticNumberTheoryPartII" paragraph already takes it from there. Dropping the factor from the §0.4 entry, in the GlobalFields folder of this pull request, would make the two agree.

## C02 — Untouched text: §0.4, item *Normalized Haar measure on the ideles*, line 477, says that nothing in Lean realises the item, but the pinned Tau Ceti does

The line reads "*Lean:* none; specified in the README only." The pinned Tau Ceti has the measure and every clause of the item, in `TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`:

- the measure itself, `TauCeti.GlobalNumberFields.ideleHaar`, which gives `Ôˣ` mass one;
- that it is a Haar measure, `isHaarMeasure_ideleHaar`;
- the restricted-product form, `ideleHaar_eq_map_prod_restrictedHaar`;
- the box formula, `ideleHaar_preimage_mixedSpace_prod_integralUnits`.

The archimedean equation is `TauCeti.mixedMultHaar_eq_withDensity`, in `TauCeti/NumberTheory/NumberField/CanonicalEmbedding/MultHaar.lean`. An `*In Tau Ceti:*` line naming these after the statement would record it. The additive item above it is in the same position, since `TauCeti.GlobalNumberFields.adeleHaar` exists at the pin. This belongs in a separate pull request. It would also make visible which declaration the repair of R01 refers to.

## Verified sound

Previous review: the previous report (of pull request #6701 at 11b3c3e) raised no finding. Its C01 and N01 concern that pull request's description and a §1.5a that this head does not contain, so they do not apply here.

| statement | instances tried | values computed | result |
|---|---|---|---|
| §0.4 *Normalized Haar measure on the ideles* (changed item), Checks kept | `ℚ`, `∏ℤ_p^× × [1,e]`; `ℚ`, `x_2 ∈ 1+4ℤ_2`; `ℚ(i)` annulus | `∫_1^e dx/x = 1`; `2 · 1/4 = 1/2` (else `1/4`); `2·2π·1 = 4π` (else `2π`); Tau Ceti `ideleHaar_box_one_exp_one` gives `(4π)^{r₂}` | all true |
| §0.4 archimedean equation (in changed item) | real place, complex place | `dx · |x|⁻¹`; `2dxdy · |z|⁻²` = `2dxdy/(x²+y²)`; matches `mixedMultHaar_eq_withDensity` (`2^{r₂} N(x)⁻¹`) | true |
| Contract: §5.3j "is the idele measure of §0.4" | finite unramified `v`; `ℚ(i)` place above 2; `ℝ`; `ℂ` | `(1−q⁻¹)⁻¹(1−q⁻¹) = 1`; `2·(1/2) = 1` vs `1`; `dx/|x|` both; `2dxdy/|z|_ℂ` both | true; two owners (R01) |
| Removed sentence: §0.4 measure `= |d_K|^{1/2}` × §5.3j's | `ℚ(i)`, `|d| = 4` | under the new §5.3j the ratio is `1`, the sentence would give `2` | removal needed; content now in §5.3j (`4^{−1/2} = 1/2 = |d|^{−1/2}`) |
| Removed Check: `ℚ(i)` mass `4π` here, `2π` under §5.3j | `ℚ(i)` annulus | new §5.3j gives `4π` | removal needed |
| Layer 0 Dependencies and contract: §5.3h comparison | `ℚ`; `ℚ(i)` | `vol(𝔸/ℚ) = 1 = 1`; `vol(𝔸/ℚ(i)) = 2` vs `1`; §5.3h at this head: `V_𝔸/V` has volume one | true |
| Sample 0.4: [Rosengarten], §1, p. 2 | arXiv v3, §1.1, printed p. 2 (rosengarten lines 44–63) | restricted product (1.1) of local Haar measures on `G(𝔸)` | locator right |
| C01: GlobalFields cites the factor from §0.4 | GlobalFields lines 1757–1762 vs §0.4 at this head | factor absent from §0.4; present in §5.3j | stale citation |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 *Normalized Haar measure on the ideles* | AnalyticNumberTheoryPartII §5.3f | yes, its README line 605 | yes: unique Haar measure with box formula, multiplicative case included | |
| §0.4 *Normalized Haar measure on the ideles* | GlobalNumberFields, layer 6 | yes, "Layer 6: additive strong approximation and ideles" (Completed) | yes | |
| §0.4 *Normalized Haar measure on the ideles* | Mathlib `NumberField.IdeleGroup`, `RestrictedProduct.unitsEquiv`, `NumberField.mixedEmbedding.norm` | yes (`AdeleRing.lean`, `RestrictedProduct/Units.lean`, `CanonicalEmbedding/Basic.lean`) | yes | |
| Layer 0 Dependencies | AnalyticNumberTheoryPartII §§5.3f, 5.3h | yes, lines 605, 636 | yes | |
| Supplier contracts | AnalyticNumberTheoryPartII §5.3h | yes | yes, volume one of `𝔸_F/F` | used by the Check at line 437 |
| Supplier contracts | AnalyticNumberTheoryPartII §5.3j | yes, line 657 | states the same measure as §0.4 | no *Needs* line cites it (R01) |

Downstream use: §0.4 idele measure, 6 clauses: number field `K` → Mathlib `NumberField`; `𝔸_K^×` → `NumberField.IdeleGroup`; units isomorphism → `RestrictedProduct.unitsEquiv`; local measures → AnalyticNumberTheoryPartII §§5.3f, 5.3j; Haar property and box formula → this item (Tau Ceti `ideleHaar`, `ideleHaar_preimage_mixedSpace_prod_integralUnits`); archimedean density → `NumberField.mixedEmbedding.norm`, Tau Ceti `mixedMultHaar_eq_withDensity`.

- Source locators checked against the text: 1 ([Rosengarten] §1.1, p. 2). The seeded sample meets the change only in §0.4, and the README flags no locator as unverified.
- Library declarations opened at the pins: 3 in Mathlib (`IdeleGroup`, `RestrictedProduct.unitsEquiv`, `mixedEmbedding.norm`). In Tau Ceti: `ideleHaar` and its lemmas, `mixedMultHaar`, `mixedMultHaar_eq_withDensity`, `unitsHaar`, `unitsHaar_unitFiltration_zero` and `adeleHaar`.
- Cross-roadmap citations resolved: 6 (AnalyticNumberTheoryPartII §§5.3f, 5.3h, 5.3j; GlobalNumberFields layer 6; GlobalFields §4.3 lines 1464 and 1475).
- Record: no heading is removed or retitled and no layer is changed. The 14 deleted lines are the comparison with the former §5.3j, its `ℚ(i)` Check and its citations; under the new §5.3j each would be false.
- Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 `declaration uses sorry` warnings and nothing else. The file is unchanged from `main`, so no `#check` comparison was needed.
- Outside the folder: the six roadmap folders the pull request names as its own, and the regenerated `goals/GRH-items.md` and `umbrellas/GRH-targets.md`. The repository's generators, run in check mode at this head, report "Umbrellas in sync" and "Goals in sync".
- Other open pull requests on this README: #4856, #5417 and #6701 merge cleanly. #3027 conflicts in §0.4, and its head adds a §3.4a whose measure `ν_T` is §5.3j's former one ("`|d_F|^{−1/2}` times the measure `d^×x` of §0.4", with unit masses of product `1/2` over `ℚ(i)`). The description's rule, that whichever merges second is rebased, applies, but that rebase must restate §3.4a and not only resolve the text.

Overlap check: read GlobalFields, AnalyticNumberTheoryPartII (§§5.3f–5.3j at this head), ReductiveGroupsPartII and AdelicUnitaryGroupsAndAlgebraicModularForms. The idele measure `d^×x` is shared: §0.4 here and AnalyticNumberTheoryPartII §5.3j both define it, and AnalyticNumberTheoryPartII owns it by merge order (R01). GlobalFields §4.3 cites it from both. ReductiveGroupsPartII and AdelicUnitaryGroupsAndAlgebraicModularForms define no idele measure.

Source independence: 4 changed passages compared with 1 source (changed passages only). The §0.4 sentence on restricted products was compared with [Rosengarten] §1.1, p. 2, and shares no wording beyond "restricted product" and "Haar measure". The *Needs* line, the Layer 0 Dependencies sentence and the contract sentence cite no source. The largest share is [Rosengarten], 1 of the 1 locator in the change. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: §0.4's idele measure is the convergence-factor normalization behind Tamagawa measure (Rosengarten 2021, §1.1, after Oesterlé 1984). The roadmap's finite-volume and Tamagawa targets after Borel (1963) rest on it. This rests on the README's Layers 0 and 2 and on [Rosengarten] §1.1, which I read.

Scope: mainstream mathematics — the change adds no target and no source: it removes from §0.4 a comparison that the supplier's change makes false. The roadmap's headline targets rest on Borel, Publications mathématiques de l'IHÉS 16 (1963), whose venue I verified on the Numdam copy. No cited work is by the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported the GRH target and item lists under `umbrellas/` and `goals/`. They are generator output, and the repository's generators report both in sync with this head.

## Source issues

- none

## For the human reviewers

- The pull request commits the regenerated `goals/GRH-items.md` and `umbrellas/GRH-targets.md`, which are in sync with the generators at this head. The goals workflow says authors need not regenerate them, because they are regenerated on `main`. Whether they should stay in this pull request is yours to decide.
