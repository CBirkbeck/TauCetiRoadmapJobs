# Review of ResolutionInPositiveCharacteristicPartVII (pull request #9143 at a24b44a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The 21 changed lines replace the reason given for not stating 5.4 in Lean by a true one, which I checked against the companion Lean file of ResolutionInPositiveCharacteristicPartIV at its open head and by elaborating the statement on copies of its definitions. The description's two earlier gaps are repaired, but one of its paragraphs is now out of date, because the pull request of ResolutionInPositiveCharacteristicPartVI no longer adds a section to DerivedDeRhamCohomology: one small correction, not blocking. Three facts are left for the human reviewers.

## C01 — The description still says that the pull request of Part VI adds a §0.27 to DerivedDeRhamCohomology, and plans to cite that section

The paragraph on `TauCetiRoadmap/DerivedDeRhamCohomology` says "The pull requests of ResolutionInPositiveCharacteristicPartV (#7897), ResolutionInPositiveCharacteristicPartVI (#9165), ResolutionInPositiveCharacteristicPartIII (#9170) and ResolutionInPositiveCharacteristicPartII (#9181) each add a different §0.27", and that at the rebase clause (3) of this unit will cite "clause (a) of the section ResolutionInPositiveCharacteristicPartVI adds to Layer 0 (the p-rank in finite and algebraic extensions)". A reader who looks for that section finds none: at its head #9165 changes nothing in `TauCetiRoadmap/DerivedDeRhamCohomology` (it removed its §0.27), and the equality `[L : L^p] = [K : K^p]` for a finite extension is clause (f) of *p-bases of rings*, the section #9181 adds to Layer 0, which Part VI's README itself now cites for it.

Text that would be right: "The pull requests of ResolutionInPositiveCharacteristicPartV (#7897), ResolutionInPositiveCharacteristicPartIII (#9170) and ResolutionInPositiveCharacteristicPartII (#9181) each add a different §0.27 at the same place. All three come earlier in the merge order … At the same rebase, the route of the unit's clause (3) cites clause (f) of *p-bases of rings*, the section ResolutionInPositiveCharacteristicPartII adds to Layer 0, which states `[L : L^p] = [K : K^p]` for a finite extension, instead of deriving that equality, and the unit's needs line names that section." The rest of the title and description agrees with this head: the eleven citations of §0.27 are there (Conventions, 2.1 three times, 4.1 three times, the Dependencies of Layers 2 and 4, Scope and ownership, the contract entry), the two Lean statements and the import in DerivedDeRhamCohomology are named, and §4.2 before §4.3 in DefectOfValuedFields is as #9165 has it.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: "The headline theorem 5.4 is statable at the pins but not stated in the file: its carriers … are definitions of ResolutionInPositiveCharacteristicPartIV (its §§6.2, 6.3 and 7.1)"; the docstring says the same.
- C02 — repaired: the description now says of §0.27 "its id is provisional … at its rebase the unit takes the next free id of Layer 0, and the eleven citations … follow it"; one adder it names has since withdrawn (C01 here).
- C03 — repaired: "and in DerivedDeRhamCohomology the two Lean statements of the new section, `isPBasis_iInf_of_directed` and `isPBasis_iInf_frobeniusChain`, with the import of `TauCeti.FieldTheory.Frobenius.PBasis` they need".
- N01 — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
|---|---|---|---|---|
| 5.4 DE_p, as the changed text describes its Lean carriers | `n = 0`; line count of the carriers; elaboration | `n = 0`: empty family is p-independent, so the defect clause fails and no defect field exists / Part IV file: residue instance and map 13 lines, `IsMetricUltrapower` 9, `DiagonalDatum` 15, `DiagonalStable` 5, `DefectField` 32, total 74; `IsEmpty (DefectField p n Z)` elaborates on copies | "statable", "real bodies", "about seventy-five lines" all hold | none |
| 6.1 PA_p (Lean, untouched by the diff) | elaborated type against README 6.1 | same hypotheses and conclusion; `IsPotentArc` equals Part IV's body clause by clause | agrees | none |

The rows for the other statements stand as in the previous review, of `fe5e756`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (formal statements) | ResolutionInPositiveCharacteristicPartIV §§6.2, 6.3, 7.1 | #9179 at 28f9b8d | yes: metric ultrapowers, diagonal data, defect fields; its Lean file declares `IsMetricUltrapower`, `DiagonalDatum`, `DiagonalDatum.DiagonalStable`, `DefectField` with real bodies | |
| module docstring | ResolutionInPositiveCharacteristicPartIV §§6.1, 6.3, 7.1, 9.1 | #9179 at 28f9b8d | yes: `EmptinessOfDefectFields` is its proposition for §9.1 | |

- Changed passages: two, both read in full; no statement, section, needs line or source locator changes, so the seeded sample does not fall in them.
- Library at the pins: the manifests of this pull request and of #9179 pin the same revisions; neither pinned library has a metric ultrapower of a normed field, a diagonal datum or a defect field (the pinned Tau Ceti's ultrapowers are model-theoretic and Boolean-valued ones).
- Cross-roadmap citations resolved: Part IV §§6.1, 6.2, 6.3, 7.1, 9.1 at #9179; the supplier additions of #7897, #9165, #9170 and #9181 to DerivedDeRhamCohomology and DefectOfValuedFields read from their diffs against main.
- Automatic checks at this head: every check passed. Dependency check: "depcheck: 163 roadmaps, 884 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 689413f35e3f", with the citations of Parts III, IV, VI and MetricUltraproductsOfNormedRings read at their open heads. No file outside the three roadmap folders changes; the supplier folders are unchanged since `fe5e756`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; its two declarations are unchanged. A 111-line test file with Part IV's carriers and the statement of 5.4 elaborates with `sorry` as its only warning.
- Filed text: 0 sections compared (the changed passages, the Conventions' paragraph on formal statements and the module docstring, carry no filed statement); departures: none.
- Overlap check: read ResolutionInPositiveCharacteristicPartIV (#9179), PartVI (#9165), PartIII (#9170), PartII (#9181), PartV (#7897), and DefectOfValuedFields and LocalUniformization on main; nothing shared. DerivedDeRhamCohomology §0.27 is added by #7897, #9170, #9181 and this pull request: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; 2 passages compared with 1 source (OAI26lib) and with Part IV's Lean file, none shares wording. Largest share: OAI26lib, 40 of 40 locators; the arrangement was not compared again, since no layer is added, removed or reordered.
Research link: The four headlines are the defect-field, potent-arc and Abhyankar-step statements through which the OpenAI collection (OAI26lib, 2026) reaches log resolution in characteristic p, the input DivisorClassesOnSurfacesOverFiniteFields names for function-field BSD. This rests on the README and on the closed terms of OAI26lib.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math, lean/OAI at 25d68c0 (unrefereed) carries all four headlines, whose declarations I opened. Field: valuation theory and algebraic geometry, mathematics. No cited author matches the pull request's author. Lowest rung: Tau Ceti p-bases and unit balls.

## Not verifiable

- The suppliers Parts II, III, IV and VI and MetricUltraproductsOfNormedRings were read at the heads of their open pull requests, which can still change their section ids and their Lean definitions (the count of seventy-five lines is of Part IV's file at 28f9b8d).

## Source issues

- none

## For the human reviewers

- Parts II (#9181), III (#9170), IV (#9179), V (#7897), VI (#9165) and MetricUltraproductsOfNormedRings (#7675) are open; this pull request cannot merge before them.
- Whether 5.4 should be stated in `Suggested.lean`: the README and the docstring now say it is statable at the pins, and it is left out because stating it would copy about seventy-five lines of ResolutionInPositiveCharacteristicPartIV's Lean definitions.
- Licence: `IsPotentArc` in `Suggested.lean` has OAI26lib's name, argument order and five clauses, and the headline restates `exists_potent_arc_of_residue_rank_lt` (Arcs/RationalPotency.lean). The README records the repository as Apache-2.0.
