# Review of PadicHodgeTheory (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `e022175`. The three small corrections of the previous review are repaired inside this folder: the consumer line now sends ReductiveGroupsPartIII to §§8.3 and 8.5, §8.5 no longer restricts §8.1 to finite `K/ℚ_p`, and the description names §8.5 as the new unit. The two other changed sentences (the Dependencies of Layers 1 and 3) are `main`'s rewording, brought in by the merge, and say what they said before. No finding, no small correction and no format note; the citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired in this folder: "ReductiveGroupsPartIII §5.11 uses §§8.3 and 8.5 for the crystalline realizations of absolute Hodge tensors" (line 1535). The part in `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` is not repaired: deferred (D01).
- C02 — repaired: "§8.1 identifies it with the supplied constant comparison", "§8.1's crystalline comparison for `𝔄` … identifies `D_cris(V)` also with `H¹_cris(𝔄_k/W(k))[1/p]`", "which §8.1's agreement argument identifies with §7.2's"; no restriction to finite `K/ℚ_p` remains in §8.5.
- C03 — repaired: the description says "§5.11 uses its §§5.5 and 8.3 and the absolute Hodge tensors of the new §8.5", "§§0.5, 1.1, 1.4 and 1.7 cite the new PadicHodgeTheory §8.5", and that the unit is §8.5 because `main` took §8.4.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5, "§8.1 identifies it with the supplied constant comparison" (restriction dropped) | `K` complete discretely valued, perfect `k`, e.g. `k=F̄_p`, `K=W(k)[1/p]` | §8.1 standing hypothesis: "complete discretely valued of mixed characteristic `(0,p)` with perfect residue field"; §8.5: the same class of `K`; §8.1 proves §7.2's construction equals the supplied map there | generalities equal | none |
| §8.5, `D_cris(V)≅H¹_cris(𝔄_k/W(k))[1/p]` through §8.1 (restriction dropped) | `𝔄` an abelian scheme over `O_K`, `k=F̄_p` | §8.1: proper smooth model, algebraic or formal, every p-adic field, no bound on the degree; names "every proper smooth `W(k)`-scheme …, including `k=F̄_p`"; `B_dR`-extension is the de Rham map | covered at every perfect `k` | none |
| §8.5 source parenthesis, "§8.1's agreement argument identifies with §7.2's" | same `K` | §8.1's agreement sentence uses the finite de Rham quotient maps and the Poincaré resolution, no finiteness of `K`; the deleted words were a remnant | true as shortened | none |
| Consumer line, ReductiveGroupsPartIII "§§8.3 and 8.5" | headings at this head | §8.3 = abelian varieties; §8.4 = relative crystalline comparison over `W(κ)`; §8.5 = absolute Hodge tensors | pointer right | none |
| Layer 1 Dependencies, last sentence | old against new wording | old: Layer 2's relative period sheaves "do not enter the analytic construction"; new: the construction "does not use" them; Layer 1's *Needs:* lines cite no §2.x | same assertion | none |
| Layer 3 Dependencies, last sentence | old against new wording | old: "Layer 5 proves the bounded torsor-neutrality theorem using" the general residue-field equivalence; new: that equivalence "is used by Layer 5 for" it; §5.5 is the torsor section | same assertion | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since `e022175`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | AInfCohomology §AI.5.1 | yes, on main | yes, as in the previous review | *Needs:* line unchanged |
| §8.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes, on main | yes, as in the previous review | — |
| §8.5 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes, on main | yes, as in the previous review | — |
| §8.5 | ShimuraVarieties §§7.0i, 7.0j | yes, on main | yes, as in the previous review | — |
| §8.5 | own §§7.2, 7.3, 8.1–8.3 | yes | yes; §8.1 at every perfect residue field, which the two shortened clauses now match | — |
| Layer 1 Dependencies | PadicDifferentialEquationsAndRigidCohomology §§RD.0.1–RD.0.3, RD.0.17–RD.0.18, RD.0.24, RD.0.26, RD.0.36 | yes, on main (eight headings) | yes: Laurent, Robba and Amice carriers, coefficient extension, preparation, Bézout property, `R^bd`, the derivation | citation unchanged; only the last sentence reworded |
| Layer 3 Dependencies | LocalGaloisDeformationRings §1.7 | yes, on main | yes: ordinary representations of weight `λ` | citation unchanged |
| Layer 3 Dependencies | PadicLocalLanglandsForGL2Qp §0.2 | yes, on main | yes: filtered periods and differential modules | citation unchanged |
| Layer 3 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.3, R07.4.13 | yes, on main | yes: the semistable equivalence on the imported carrier; finite `E`-height of semistable representations | citation unchanged |
| Downstream consumers (line 1535) | ReductiveGroupsPartIII §5.11 | yes, at this head | §5.11 uses the abelian crystalline comparison and the tensors; its own *Needs:* still writes §§8.3–8.4 | D01 |
| Downstream consumers (line 1535) | ShimuraVarietiesPartII | yes, at this head | yes: §§0.5, 1.1, 1.4, 1.7 and the scope paragraph cite §8.5 for the tensors | — |

- Changed passages read: 4 lines of the README (Layer 1 Dependencies, Layer 3 Dependencies, §8.5, the downstream consumers); `Suggested.lean` unchanged.
- Against `main` the folder still changes by 22 inserted and 3 extended lines; the two Dependencies rewordings are `main`'s. Headings added: §8.5 and "From ShimuraVarieties"; no layer, id or heading of `main` removed or retitled.
- Source locators: none added or changed by the diff; the three deletions in §8.5 touch no locator. Seeded sample: none of the sampled targets lies in the changed passages.
- Cross-roadmap citations resolved on `main`, 16 headings in 7 roadmaps (table above); citations of this roadmap's §8.5 in the pull request's other folders: ShimuraVarietiesPartII and ShimuraCompactifications (§8.5, correct subject), ReductiveGroupsPartIII (§§8.3–8.4 at lines 1715, 1747, and "§8.4" in its supplier contract: D01).
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 185 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- The pull request's text, read as it is now: every sentence on this folder agrees with this head (the new unit is §8.5; ShimuraVarietiesPartII §§0.5, 1.1, 1.4 and 1.7 cite it; the renumbering after `main` took §8.4 is stated).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings; the `p`-divisible-group crystalline comparison is owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited; the tensor compatibility of §8.5 is stated by no other roadmap and is owned here. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 4 changed sentences compared with 3 sources (Kisin–Madapusi Pera–Shin, Scholze–Weinstein, Bhatt–Morrow–Scholze), none shared: the change only deletes words from §8.5 and rewords two Dependencies sentences. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.

## Source issues

- none

## For the human reviewers

- none
