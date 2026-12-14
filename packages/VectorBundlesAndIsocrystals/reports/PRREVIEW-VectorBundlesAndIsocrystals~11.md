# Review of VectorBundlesAndIsocrystals (pull request #4629 at ceea316)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 242 changed lines since `66d1f26`. Checked: the repair of the previous finding (the cycle in the section needs through §6.1, §4.2 and Layer 5), the two new sections §§5.1–5.2 and their *Needs:* lines, the unit moved from §6.1 into Layer 5 against Fargues–Scholze Proposition II.3.4, every rewritten *Needs:* line, the section-level graph of all needs, the build and the dependency check. The cycle is gone and no finding remains. There are three small corrections (one on untouched text) and no format notes, none blocking; nothing is left for a human beyond the final approval.

## C01 — Five citations in two consumer roadmaps still place *Slope-dependent cohomology vanishing* in §6.1 or Layer 6, but the unit now stands in Layer 5

A reader who follows the citation to §6.1 finds three units, none of them the vanishing statement. VStackSheavesAndLisseCategories cites "VectorBundlesAndIsocrystals §6.1, “Slope-dependent cohomology vanishing”" in the *Needs:* lines at lines 383 and 391 and in the bullet at line 413, and "Layer 6, “Slope-dependent cohomology vanishing”" in its supplier paragraph (line 1488). BunGAndNewtonStrata lists the unit among the Layer 6 units in its supplier paragraph (line 1881). At this head the unit is in Layer 5, in *Positive presentations and general two-term geometry* (README line 1175). No ordering is lost, because the same lines already cite Layer 5 units of that block, which need §6.1. Both folders are changed by this pull request, so the five citations could read "VectorBundlesAndIsocrystals Layer 5, “Slope-dependent cohomology vanishing”".

## C02 — Layer 5's Dependencies still count a cohomology target of Layer 6 among the inputs of the two-term geometry

The line reads "the family HN and cohomology targets of Layer 6 for general two-term geometry" (line 1628). The cohomology target that the two-term geometry uses is *Slope-dependent cohomology vanishing* (its *Needs:* at line 1193), which this change moved into Layer 5 itself; the sentence that introduces the positive presentations (line 1153) was updated for the move and this line was not. It would be right as "the family HN and local-system targets of §6.1".

## C03 — Untouched text: Layer 5's Dependencies (line 1628) name Layers 1–3 and Layer 6 but not Layers 0 and 4, though its units use §0.5 and §§4.1–4.3

§5.1's own *Needs:* line now cites §0.5 (line 1114). *Small-slope resolutions of positive bundles* uses §4.2's classification and Hom/Ext calculus, *Étale positive-slope presentations* uses §4.1's base change of the HN filtration, and *The tilted coherent heart* uses §4.3's coherent sheaves. A separate pull request could add the two layers to that line.

## Questions for the author

- BunGAndNewtonStrata cites "VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology”" in the *Needs:* lines of its §§2.8 and 4.8 (lines 1193 and 1612). If either route uses the `H¹` vanishing of FS Proposition II.3.4 and not only the HN filtration and the local-system equivalence, those lines need the Layer 5 unit as well. The proof outlines there do not say which, so this could not be decided.

## Previous findings

- R01 (cycle: §6.1 and §4.2 need all of Layer 5 while Layer 5 units need theirs): **repaired**. §6.1 now ends "*Needs:* §§2.1, 2.2, 2.4, 4.1, 4.2 and 5.2; …" (line 1666) and §4.2 "… 3.3, 4.1 and 5.1; …" (line 998). Layer 5's first two blocks are §5.1 (needs §§0.5, 2.1) and §5.2 (needs §§2.2, 3.1, 5.1). *Slope-dependent cohomology vanishing* left §6.1 for Layer 5's positive-presentations block, after the two presentations it needs and before the two-term geometry that needs it. The section graph recomputed from every *Needs:* line has no cycle through a numbered section.
- C01 (§6.4's opening introduced units now in §6.5): **repaired**. The three sentences now close §6.5's opening paragraph (line 1808); §6.4's opening keeps only the sentence on its own units (line 1780).
- C02 (untouched text, Layer 5's Dependencies lack Layer 4): **not repaired**, in untouched text; kept as C03.
- Question (why Layer 5 kept unnumbered blocks): **answered** by the description: the first two blocks became §§5.1–5.2 and the others, which use one another, stay unnumbered.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.1 section *Needs:* (line 1114) | union of its units' needs | anchors resolve to §0.5 (marked untilt divisors) and §2.1 (bundles, two-term complex, v-descent, annular descent) only; no edge to §2.2 or later | acyclic: §2.2 → §5.1 → §2.1 | none |
| §5.2 section *Needs:* (line 1149) | union of its two units' needs | §2.2 (slope-sensitive cohomology), §3.1 (positive twists), §5.1 (BC sheaves, scalar projectivization); §3.1 → §§0.7, 0.8, 2.1, 2.2 | acyclic; no use of Layer 4 or 6 | none |
| §6.1 section *Needs:* (line 1666) | its three remaining units | Ordinary BC properness → §5.2; HN polygon → §2.4; classification, Hom/Ext → §4.2; base change → §4.1; §§2.1, 2.2 | complete; §5.2 does not reach §6.1 | none |
| §4.2 section *Needs:* (line 998) | Layer 5 unit it uses | fundamental untilt sequence is in §5.1; §5.1 reaches §§0.5, 2.1 only | no back-edge | none |
| Section graph, all *Needs:* lines | strongly connected components | numbered sections: none; one component among four unnumbered Layer 5 blocks (lines 1203, 1330, 1403, 1434), as on main | no cycle through an id | none |
| Moved: *Slope-dependent cohomology vanishing* | FS Prop. II.3.4 and proof; `O(−1)`, `O`, `O(1)` on a point | (i) `H⁰(O(−1))=0`; (ii) `H¹(X_S,O)=H¹_proét(S,E)`, zero pro-étale locally; (iii) proof uses Cor. II.3.3(iii), then II.2.5(iii) | statement as source, p. 79; route needs the Layer 5 presentations, so placement is forced | C01, C02 |
| Layer 5 intro sentence (line 1153) | what the block takes from Layer 6 | constant-polygon splitting (II.2.19(ii)), local systems (II.2.20); vanishing now in the block itself | correct | none |
| §6.5 opening (line 1808) | units of §6.5 | *Pure modules in short exact sequences* (Hyp. 8.6.1) and the Tate-curve example stand in §6.5 | correct | none |
| *Ordinary Banach–Colmez properness* (§5.2, text unchanged) | E=0; `E=O(1)` over C | `BC(0)=S`, punctured quotient empty; `(BC(O(1))∖0)/E^×` = `Div¹`, proper | FS Prop. II.2.16, p. 72 | none |
| Headline `dieudonneManinEqualChar` (unchanged) | rank 0; `D(1,2)`; `D(2,2)` | no block; slope {1/2}; gcd 2, so two `D(1,1)`: {1,1} | elaborates; file unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.25–R07.2.28 | yes | yes: Tate module sheaf and universal cover, rigidity, Dieudonné theory of de Jong and of Scholze–Weinstein | new section line; units cited them on main |
| §5.1 | ClassFieldTheory Layer 8 | yes | yes: local existence and the local class-field correspondence | as above |
| §5.1 | DiamondsAndVStacks D0.26, D5.12 | yes | yes: 2-fibre products and quotient stacks; relative representability | as above |
| §5.2 | AdicSpacesPartII §R0.0 | yes | yes: locally spectral spaces and maps, `IsLocallySpectralSpace` | as above |
| §5.2 | DiamondsAndVStacks D0.1, D5.12 | yes | yes: local spectrality of perfectoid spaces; relative representability | as above |
| §5.2 | DiamondEtaleCohomology C4 | yes | yes: proper maps and canonical compactification | as above |
| §0.1 | LocalFieldsRamification Layer 2 | yes (completed roadmap) | partly: the unramified theory is in its record, Layer 2 is Hasse–Arf | untouched line, as on main |
| §0.1, §1.1 | ReductiveGroupsPartII §RG2.0.4 | yes | yes: `Ĕ` with arithmetic Frobenius | heading id or link only |
| §0.1, §0.2, §0.5, §0.6 | AdicSpacesPartII §§R0.1, R0.1a, R0.3–R0.5, R0.8 | yes | yes: completions, completed tensor products, Banach modules, closed subspaces | as on main |
| §§0.2–0.6, 0.8, 2.1, 6.2, 6.4, 6.5 | PadicHodgeTheory §§7.5, 7.6, 0.2–0.3 | yes | yes: relative periods and chartwise curves; derived comparison; de Rham periods | as on main |
| §§0.2, 0.3, 0.7, 0.8, 2.1, 2.3, 3.1, 4.3 | AdicSpacesPartIII §§R3.1–R3.5, R3.8 | yes | yes: Kiehl glueing, quasi-Stein spaces, bundles, traces | as on main |
| §§0.2, 0.3, 0.5, 2.3, 4.2, 6.5 | PerfectoidSpaces P1–P3, §§P1.16–P1.22 | yes | yes: perfectoid rings, untilts, almost purity | as on main |
| §§0.2, 0.8, 1.3, 2.1, 2.3, 2.4, 3.1–3.3, 4.2, 4.3 | SchemeAndStackFoundations §§0.3–0.4, 1.1, 1.24, 2.2, 2.5, 2.18, 3.3–3.4 | yes | yes: Proj, descent, Čech and Leray, vanishing, derived QCoh, degrees, Picard | as on main |
| §0.3, §0.4 | AdicSpaces Layers 0–4, §6 | yes (completed roadmap) | yes | as on main |
| §§0.3–0.5, 2.1, 4.2, 6.1, 6.7 | DiamondsAndVStacks D2–D4, D2.7, D2.8, D3.10, D6.9 | yes | yes | as on main |
| §0.4 | DiamondsAndVStacks D3–D4 | yes | yes: Layer D3 states effective descent and morphisms of stacks, Layer D4 diamonds and small v-stacks, which the quotient descent uses | as on main |
| §0.4 | PadicHodgeTheory §7.5 | yes | yes: relative analytic periods and chartwise curves, the p-typical relative carriers and comparison maps | as on main |
| §3.2 | SchemeAndStackFoundations §§0.3–0.4, 2.18, 3.3–3.4 | yes | yes: Proj and direct images; derived categories of quasi-coherent complexes; degrees on curves and Picard groups | as on main |
| §0.5 | FarguesFontaineDiamonds Layer F4 | yes | yes: marked untilts as Cartier divisors | as on main |
| §§0.6, 0.8, 2.1, 2.3, 3.1, 3.2 | PrismaticCohomologyPartIII §7.0 | yes | yes: the absolute specialization | as on main |
| §0.6 | PadicPeriodRings §§3.1–3.3 | yes | yes | as on main |
| §1.1, §6.3 | PadicDifferentialEquationsAndRigidCohomology §§RD.1.27, RD.1.32, RD.2.3, RD.2.4 | yes | yes | as on main |
| §1.1 | CrystallineCohomology §CR.4.7 | yes | yes | as on main |
| §2.1 | AlgebraicVectorBundles L0A–L0C | yes, through its label table | yes | as on main |
| §6.5 | PhiGammaModulesAndIwasawaCohomology §§0.4, 1.0b, 1.5 | yes | yes | as on main |
| §6.7 | ReductiveGroups Layer 1; ReductiveGroupsPartII §§RG2.3.1, RG2.3.7 | yes | yes | as on main |
| Layer 5 (unnumbered blocks) | DiamondSixOperations S4, S5; DiamondsAndVStacks D3, D5.11, D5.12, D6.5; PadicHodgeTheory §§0.2–0.5, 2.2 | yes | yes | links re-pointed only |

- Source locators checked against the text this round: 4 in Fargues–Scholze (arXiv:2102.13459: Proposition II.3.4 and its proof, p. 79; Proposition II.2.16 and Lemma II.2.17, p. 72; Theorem II.2.19, p. 74). The fifteen sampled sections were checked at the previous head (76 locators) and their text is unchanged since.
- Record: 7 layers at the base and at the head, none retitled; every unit of the base is present with its statement. One unit changes layer (Layer 6 to Layer 5), stated in the description.
- Library declarations opened at the pin: `SpectralSpace` (`Mathlib/Topology/Spectral/Basic.lean`), `Specializes` (`Mathlib/Topology/Defs/Filter.lean`), `CategoryTheory.ShortComplex.homology` (`Mathlib/Algebra/Homology/ShortComplex/Homology.lean`), `TauCeti.ValuationSpectrum.spectralSpace_spa_of_pairOfDefinition` (`TauCeti/AlgebraicGeometry/AdicSpace/Spa/Spectral.lean`).
- Cross-roadmap citations resolved on main: 10 section ids in the two new section lines, and the headings of the 50 ids in the other changed *Needs:* lines.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged since the merge base, so the one-tactic probe was not rerun; the elaborated signatures of its 4 declarations show no lost binder.
- Description: the entry for this roadmap states the section counts, §§5.1–5.2, the move of the vanishing unit and the §6.4/§6.5 remarks, each as the head has them.
- Overlap: two other open pull requests change this folder's roadmap set; neither changes this README's ids, and the description orders them.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory (their citations of this roadmap); nothing shared, since the change adds no object and only numbers, moves and re-cites units this roadmap already owns.

Source independence: changed passages only. 5 passages compared with 2 sources (the moved vanishing unit against FS Proposition II.3.4, the three moved units of the previous round against KL and FS, the rewritten pointer sentences); none shared beyond formulas and forced terms. Largest share FS, 43 of 157 linked locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

## Not verifiable

- FS printed page numbers: read in arXiv:2102.13459, whose page numbers agree with the README's for II.2.16, II.2.17, II.2.19 and II.3.4; the author copy the README records by hash was not reopened this round.
- CS printed pages 682–683 (§0.2) and Ked journal pages 498–499 (§1.3): as at the previous head, checked by theorem number in the arXiv versions only; untouched text.

## Source issues

- none

## For the human reviewers

- none
