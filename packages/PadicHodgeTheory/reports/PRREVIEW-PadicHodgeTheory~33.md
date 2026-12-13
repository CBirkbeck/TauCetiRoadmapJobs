# Review of PadicHodgeTheory (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `49e29ba`. Two Dependencies paragraphs (Layers 4 and 9) now write the supplier's name before three section ids that stood bare: "PhiGammaModulesAndIwasawaCohomology §1.6", "PhiGammaModulesAndIwasawaCohomology §3.9" and "NeronModelsAndSemistableAbelianVarieties §5.0b". It is `main`'s own rewording, brought in by the merge; each id is a section of the named supplier and states what the sentence says it supplies. No finding, no small correction and no format note; the citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## Deferred findings

- D01 — stands

## Previous findings

- none to account for: the previous report, of `49e29ba`, raised no finding, no small correction and no format note. Its one open point, the citation of §§8.3–8.4 in `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` (lines 1715 and 1747 at this head), is deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 4 Dependencies, "PhiGammaModulesAndIwasawaCohomology §1.6 supplies Galois B-pairs and their equivalence with Robba `(φ,Γ_K)`-modules" (the name is new) | the supplier at this head and on `main`; this README's own headings | supplier line 861: "1.6 Cyclotomic equivariant sheaves and operations", which defines the Galois B-pair and proves the two routes agree; this README has no heading 1.6 | the bare id was the supplier's; now unambiguous | none |
| Layer 4 Dependencies, "PhiGammaModulesAndIwasawaCohomology §3.9 supplies the Herr/B-pair cohomology comparison" (the name is new) | the supplier at this head and on `main`; §4.5's own wording (line 881) and line 1299 | supplier line 1762: "3.9 Localized Artinian coefficients and equivariant cohomology": routes through B-pair cohomology and arithmetic Herr cohomology agree; line 1299 already names the supplier with §3.9 | same section, consistent with the other citations of it | none |
| Layer 9 Dependencies, "NeronModelsAndSemistableAbelianVarieties §5.0b supplies the common integral good-place polynomial using AbelianSchemesAndArithmeticModuli §§A6.10–A6.11" (the name is new) | the supplier at this head and on `main`; `g = 1`; dimension 0 | supplier line 2597: "5.0b Good reduction and the Frobenius polynomial": `P_v` is the endomorphism polynomial of `π_v`, integral of degree `2g` by A6.10–A6.11; `g = 1`: `X² − a_v X + q_v`; `g = 0`: `1` | same section; agrees with §9.3's use at line 1512 | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since `49e29ba`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §§1.0, 1.3 | yes (lines 405, 759) | yes, as in the earlier reviews: norm field, Cohen, overconvergent and Robba rings, integral lattices | unchanged |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §1.6 | yes (line 861), on main and at this head | yes: Galois B-pairs, agreement of the two routes | name added before the id |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §3.9 | yes (line 1762), on main and at this head | yes: B-pair and Herr cohomology routes agree | name added before the id |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes (lines 2491, 2533) | yes, as in the earlier reviews: Wach modules and filtered reduction | unchanged |
| Layer 4 Dependencies | LocalGaloisDeformationRings §0.4 | yes | yes, as in the earlier reviews | unchanged |
| Layer 4 Dependencies | PadicLocalLanglandsForGL2Qp §0.2 | yes | yes, as in the earlier reviews | unchanged |
| Layer 4 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes | yes, as in the earlier reviews: rational Sen theory | unchanged |
| Layer 4 Dependencies | PadicDifferentialEquationsAndRigidCohomology; ReductiveGroups Layer 1 | yes, on main | as in the earlier reviews | unchanged; the first cited without a section |
| Layer 9 Dependencies | NeronModelsAndSemistableAbelianVarieties §5.0b | yes (line 2597), on main and at this head | yes: the good-reduction Frobenius polynomial `P_v` | name added before the id |
| Layer 9 Dependencies | NeronModelsAndSemistableAbelianVarieties §§1.10, 3.10–3.14 | yes | yes, as in the earlier reviews | unchanged |
| Layer 9 Dependencies | AbelianSchemesAndArithmeticModuli §§A6.10–A6.11 | yes (lines 2788, 2816) | yes: the characteristic polynomial, integral and `ℓ`-independent, on the Tate module | unchanged |
| Layer 9 Dependencies | the other suppliers of the paragraph (LocalGaloisGroups Layer 7, SelmerIwasawaCohomology §§0.6, 0.8, 0.11, ArithmeticGaloisDuality §R02.1.3, EllipticCurves Layers 4–5, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.4, ArithmeticGaloisRepresentations §6.3) | yes | as in the earlier reviews | unchanged |

- Changed passages read: 2 lines of the README (the Dependencies of Layers 4 and 9), three citations in them, each a supplier's name added before an id; `Suggested.lean` unchanged. The README on `main` has both lines word for word.
- Against `main` the folder still changes by 22 inserted and 3 extended lines (the new §8.5 and the supplier entry for ShimuraVarieties); the two changed lines are not among them. No layer, id or heading of `main` removed or retitled.
- Source locators: none added or changed by the diff. Seeded sample: the sampled targets 4.2, 4.3, 4.5 and 9.1–9.3 lie in the two layers whose Dependencies changed, but no statement or locator of theirs changed; §4.5 (line 881) and §9.3 (line 1512) cite the same supplier sections as the changed paragraphs.
- Cross-roadmap citations resolved at this head: the three changed ones opened and read at the supplier's heading, on `main` and at this head; the others of the two paragraphs confirmed present (table above).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- The pull request's text: every sentence on this folder agrees with this head (the new unit is §8.5, cited by ShimuraVarietiesPartII §§0.5, 1.1, 1.4 and 1.7; the count of 51 README files and seven Lean files holds); the two changed lines are `main`'s and need no mention. Every changed path of the pull request lies in a roadmap folder it lists as its own.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared beyond what the earlier reviews record (the `p`-divisible-group crystalline comparison, owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 and cited). No id this README cites is dropped by an open pull request, and this pull request drops none; the one other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; the change adds a roadmap's name before three section ids and no prose, so there is no passage to compare with a source. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160, as in the previous review. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.

## Source issues

- none

## For the human reviewers

- none
