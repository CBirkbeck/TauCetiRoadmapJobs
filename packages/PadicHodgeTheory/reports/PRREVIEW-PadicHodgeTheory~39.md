# Review of PadicHodgeTheory (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a3c0f35` (0 lines), so this round read the pull request's title and description, as they stand now, against this head. No finding. Two small corrections, both to the description and neither blocking: it does not say that PadicHodgeTheory gains ShimuraVarieties as a supplier, and its sentence on the sources of the new units leaves out the two locators that §8.5 introduces. The citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## C01 — The description does not say that PadicHodgeTheory gains ShimuraVarieties as a supplier

A reader of the description learns that §8.5 is new and who cites it, but not that it brings a supplier this roadmap did not have. The README at the merge base (`72435ad`) and on `main` names ShimuraVarieties nowhere; at this head §8.5's *Needs:* line (line 1407), the Layer 8 Dependencies (line 1426) and a new subsection "From ShimuraVarieties" of the supplier contracts (line 1646) cite its §§7.0i and 7.0j. The description names that roadmap nowhere, and its list "Roadmaps cited for the first time by a supplier" has no entry for it, although it has one for each comparable case (for instance "PadicHodgeTheory, CrystallineCohomology and ReductiveGroupsPartII (ShimuraCompactifications, …)").

Adding to that list an entry such as "ShimuraVarieties (PadicHodgeTheory, §§7.0i and 7.0j, absolute Hodge tensors on abelian varieties with their family form and Hodge-type Shimura varieties as moduli of abelian varieties with tensors, for §8.5, named in its *Needs:* line, the Layer 8 dependencies and a new supplier-contract subsection)" would state it. ShimuraVarieties is on `main` and earlier in the merge order, so nothing else follows from it.

## C02 — The description's sentence on sources omits the two locators that §8.5 adds

Under "Sources" the description says: "A new unit cites only a source and locator that the consumer's or the supplier's README already gave, with these exceptions", and lists exceptions for other suppliers; PadicHodgeTheory §8.5 is not among them. At this head §8.5 cites Scholze–Weinstein, Propositions 14.8.1 and 14.9.3, pp. 126–129, and Kisin–Madapusi Pera–Shin, (1.3.3), p. 16. Neither locator is in this README at the merge base, nor in ShimuraVarietiesPartII, ShimuraCompactifications or ReductiveGroupsPartIII there (ShimuraVarietiesPartII gives (1.3.4.2) and Proposition 1.3.7 of the second work only; this README already gave Bhatt–Morrow–Scholze, Theorem 14.6(i)). The reference list of this README gains both works (lines 1720–1721), which the description does not say either.

A sentence in that bullet would repair it, for example: "PadicHodgeTheory §8.5 cites, besides (1.3.4.2) and Proposition 1.3.7 of Kisin–Madapusi Pera–Shin, which ShimuraVarietiesPartII gives, their (1.3.3), and Scholze–Weinstein, Propositions 14.8.1 and 14.9.3, for the comparison over `O_C`; both works are added to that README's references."

## Deferred findings

- D01 — stands

## Previous findings

- none to account for: the previous report, of `a3c0f35`, raised no finding, no small correction and no format note. Its one open point, the citation of §§8.3–8.4 for the absolute Hodge tensors in `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` (lines 1715, 1747 and 2126 at this head), is deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 (the unit the description names; text unchanged), Frobenius-invariance and `Fil⁰` of the transported tensor | polarization of an elliptic curve with good reduction; identity endomorphism; `A = 0` | `∧²H¹_cris`: Frobenius `p`, filtration jump 1; twist by the Tate line: Frobenius `p·p⁻¹ = 1`, jump 0. Identity: weight 0, in `Fil⁰End`, `φ`-fixed. `A = 0`: only `ℚ(0)` carries a tensor, `c ↦ c` | consistent with the statement and both Checks | none |
| Description, "§§0.5, 1.1, 1.4 and 1.7 cite the new PadicHodgeTheory §8.5" | ShimuraVarietiesPartII at this head | citations of §8.5 under the headings 0.5 (line 147), 1.1 (205), 1.4 (243), 1.7 (304, 333), plus Dependencies and Scope | true | none |
| Description, "changes 51 README files and twelve Lean files" | the change against `main` | 51 `README.md`, 12 `.lean`, no other file; 51 folders, each one the pull request lists as its own | true | none |
| Description, "106 new units in 27 supplier roadmaps", list entry "PadicHodgeTheory: §8.5" | the list "New units" | 27 roadmaps listed; this folder adds one heading of a unit, §8.5, and "From ShimuraVarieties" in the contracts | true for this folder | C01 |
| Description, "#4811 adds a PadicHodgeTheory §8.4 of its own, so the section this pull request adds there is §8.5" | this README and `main` | `main` has §8.4 (relative crystalline comparison); the head keeps it at line 1393 and adds §8.5 at line 1405 | true | none |
| Description, "ReductiveGroupsPartIII gains PadicHodgeTheory as a supplier: §5.11 uses its §§5.5 and 8.3 and the absolute Hodge tensors of the new §8.5" | this README's consumer line (line 1535); ReductiveGroupsPartIII lines 1715, 1747, 2126 | this README: "§5.11 uses §§8.3 and 8.5"; ReductiveGroupsPartIII still writes §§8.3–8.4 | agrees with this folder; the other folder's lines are D01 | none (deferred) |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since `a3c0f35`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 (unchanged) | ShimuraVarieties §7.0i | yes, on main (line 2110, "Absolute Hodge tensors on abelian varieties") | yes, as in the earlier reviews | new supplier, see C01 |
| §8.5 (unchanged) | ShimuraVarieties §7.0j | yes, on main (line 2147, "Conjugation of tensor moduli and abelian-type quotients") | yes, as in the earlier reviews | new supplier, see C01 |
| §8.5 (unchanged) | AInfCohomology §AI.5.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19; AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | as in the earlier reviews | suppliers this README already had at the merge base |

- Changed passages: none; the folder is identical to `a3c0f35`. Against `main` it still changes by 22 inserted and 3 extended lines (§8.5, its Dependencies sentence, three contract sentences, the subsection "From ShimuraVarieties", two reference entries). No layer, id or heading of `main` removed or retitled.
- The pull request's text: title and description read as they stand on the pull request, in full; every sentence on this folder compared with this head (rows above). Two omissions, C01 and C02; no sentence contradicted by this folder.
- Source locators: none added or changed since `a3c0f35`. For C02 the merge-base READMEs of this folder and of the three consumers were searched for the locators of §8.5: Scholze–Weinstein 14.8.1 and 14.9.3 and Kisin–Madapusi Pera–Shin (1.3.3) occur in none; (1.3.4.2), Proposition 1.3.7 and Bhatt–Morrow–Scholze 14.6(i) do.
- Cross-roadmap citations resolved: ShimuraVarieties §§7.0i and 7.0j on `main`; the citations of §8.5 in ShimuraVarietiesPartII (8 lines), ShimuraCompactifications §7.36 (lines 3270, 3297) and this README's own four list lines.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 34 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. ShimuraVarieties stands before PadicHodgeTheory in the merge order and does not cite §8.5.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared beyond what the earlier reviews record (the `p`-divisible-group crystalline comparison, owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited). No id this README cites is dropped by an open pull request, and this pull request drops none. #6292 now conflicts with this head in this README; the description lists it with #3027, #4629 and #5417 as also changing this folder and states the rule (whichever merges second is rebased on the first), so the order is stated.

Source independence: changed passages only; the folder has no changed passage, so there is none to compare with a source. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160, as in the previous review. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.
- The seeded-sample targets (0.1, 0.4, 1.3, 1.4, 1.5, 2.1, 2.2, 3.1, 3.6, 4.3, 4.4, 4.6, 5.4, 9.3, 9.4) lie in text unchanged since the reviews that accepted it; no changed passage contains them, so this round did not read their locators again.

## Source issues

- none

## For the human reviewers

- none
