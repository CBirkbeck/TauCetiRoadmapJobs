# Review of VStackSheavesAndLisseCategoriesPartII (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change points three citations in VS9.7 and VS9.8 at the AdicCoefficientsAndComparisons section ids that this pull request adds there. I checked each new id against the unit it replaces and against what VS9.7–VS9.8 take from it, including Scholze's Propositions 27.1–27.4 and Hansen–Kaletha–Weinstein §5.3 at their locators, and there is no finding. There are three small corrections and no format notes: the four supplier gaps inherited from `main`; the description's statement that single-section citations now name their section, which in this README holds only for the *Needs:* lines; and, in untouched text, Scholze's Propositions 27.1–27.4 called "Theorems". Nothing is left for a human to decide.

## C01 — Four supplier gaps inherited from `main` remain, two on EnhancedDerivedSheaves for VS7.4–VS7.5 and two on EtaleDualityAndPerverseSheaves for VS9.7–VS9.8

Whoever implements VS7.4–VS7.5 and VS9.7–VS9.8 still meets four inputs that no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029, 2031), and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1262, 1283–1287, 1298, 2043, 2045). The two scheme gaps stand in the *Needs:* lines this change rewrites, but the change did not introduce them: both lines carry them unchanged from `main`. So this does not block. The usual repair: state the first two as new sections at the end of Layer E3 of EnhancedDerivedSheaves (after §E3.5) and the other two at the end of Layer 6 of EtaleDualityAndPerverseSheaves (after §6.5), and cite them. Or state them here if they are special to this roadmap.

## C02 — The description says citations of a single section now name that section, but in VS9.7 this holds only for the *Needs:* lines

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". A reader of VS9.7 sees something else. Step 2 of the proof sketch (line 1249) converts one of the three AdicCoefficientsAndComparisons units in a single parenthesis ("§L3.2, *L3/rf-shriek-comparison-27-4*, *L3/commutation-and-adjoints-27-1-27-3*"). It also leaves "(L3/internal-Hom-right-adjoint)" as it was. Step 1 (line 1248) still reads "AdicCoefficientsAndComparisons L1 (*L1/char-p-scheme-diamond-and-comparison-functor*)". The contract lines under `### From TauCetiRoadmap.AdicCoefficientsAndComparisons` (lines 2051–2052) still name "Layer L1, targets …" and "Layer L3, targets …". Every one of these still resolves, because the new headings keep the slugs. The *Needs:* lines of VS9.7 and VS9.8 do use the new ids, so the same unit is cited one way in the *Needs:* line and another way in the proof sketch above it. Either convert the rest with the mapping the *Needs:* line already uses (step 1 → §L1.1; step 2 → §§L3.2, L3.5, L3.1 and §L3.3; contract → §§L1.1, L1.4 and §§L3.1, L3.2, L3.3, L3.5), or narrow the description's sentence to the *Needs:* paragraphs for this README.

## C03 — Untouched text: the AdicCoefficientsAndComparisons contract (line 2052) calls Scholze's Propositions 27.1–27.4 "Theorems 27.1–27.4"

A reader looking up "Scholze, Theorems 27.1–27.4" in *Étale cohomology of diamonds* finds Propositions 27.1–27.4 (Sch17 lines 6777, 6783, 6839, 6844; printed pp. 162–164). AdicCoefficientsAndComparisons, the section this line cites, also says "Propositions 27.1–27.4" (its L3 milestone). Write "Propositions 27.1–27.4". The line is not part of this change and does not block. It belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Old slug → new id in the *Needs:* lines of VS9.7 (line 1260) and VS9.8 (line 1285) | the six slugs against the headings of AdicCoefficientsAndComparisons at the head | char-p → L1.1 (its line 725); comparison-pullback → L1.4 (869); full-faithfulness-27-2 → L3.2 (1407); rf-shriek-27-4 → L3.5 (1482); commutation-27-1-27-3 → L3.1 (1382); internal-Hom → L3.3 (1437) | 6 of 6 match; units' text unchanged from base | none |
| AdicCoefficientsAndComparisons §L3.5, used by VS9.8 step 3 (∫_β commutes with c^*) | X = Spec k, c = id; X = (P¹_k)_perf, f to Spec k; two points → one | id: both sides F. P¹_perf: perfection of a proper finite-type map, in §L3.5's range; H⁰, H² of Rf_!Λ are Λ, Λ(−1) on both sides. Two points: unit ↦ Λ⊕Λ on both sides | Covers the use | none |
| §L3.2 with §L3.5, used by the VS9.7 Check that Hom over c injects into Hom over c^♢ | H = c₁^*F; the composite Hom(H, Rc₂^!F) → Hom(c^*H, Rc₂^{♢!}c^*F) | Right side ≅ Hom(Rc₂^♢_!c^*H, c^*F) ≅ Hom(c^*Rc₂_!H, c^*F) (§L3.5) ≅ Hom(Rc₂_!H, F) (§L3.2) ≅ left side | True; in fact bijective | none |
| §L1.1, used by VS9.7 step 1 (finite limits, Fix(c)^♢ = Fix(c^♢)) | Spec R ×_{Spec A} Spec B; c the graph of x ↦ x+1 on (A¹_k)_perf | Affinoid S: Hom(R⊗_A B, 𝒪(S)) = Hom(R,𝒪(S)) ×_{Hom(A,𝒪(S))} Hom(B,𝒪(S)) from §L1.1's points; Fix = Spec of the zero ring = ∅ on both sides | Follows from §L1.1 in one line | none |
| §L3.1 and §L3.3, used by VS9.7 step 2 (monoidality, RHom comparison) | X = Spec 𝔽̄_p; adjoint transformation c^*RHom(A,A′) → RHom(c^*A, c^*A′) | 𝔽̄_p: both categories D(Λ), c^* = id, map = id. In general the lax closed structure comes from §L3.1's monoidality; §L3.3 is its mate under Rc_* | Covers the use | none |
| VS9.6 locator, cited by the VS9.8 *Needs:* line: HKW22 Prop. 5.3.1, p. 49 | HKW22 at the locator | Proposition 5.3.1 at HKW22 line 2360, printed p. 49; base change of local terms through monoidality of CoCorr_S → CoCorr_T (lines 2371–2373) | Agrees | none |
| VS9.8 locator: HKW22 Prop. 5.3.2 and proof, pp. 49–50; VS9.7: §5.3 before Prop. 5.3.2, p. 49 | HKW22 lines 2374–2404 | Setup on p. 49 (finite limits, representability, Sch17 §27 comparison); Prop. 5.3.2 on p. 49; proof on p. 50 | Agrees | none |
| Line 2052: "Scholze, Theorems 27.1–27.4" | Sch17 §27 | Proposition 27.1 (line 6777, p. 162), 27.2 (6783, p. 163), 27.3 (6839, p. 164), 27.4 (6844, p. 164) | Label wrong | C03 |
| Description: single-section citations "now name that section" | AdicCoefficientsAndComparisons citations in this README at the head | *Needs:* lines: 7 of 7 converted. Proof sketch of VS9.7: 1 of 5. Contract lines: 0 of 6 | Partly | C02 |
| Gaps in the changed lines | `gap:` tokens in lines 1260, 1285 at base and at head | Base: 1 and 2; head: 1 and 2; the same tokens | Inherited | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.7 | AdicCoefficientsAndComparisons §L1.1 | yes, added by this pull request (line 725 there) | yes: X◇ and its points; finite limits follow from the points | was the same unit by slug |
| 9.7 | AdicCoefficientsAndComparisons §L1.4 | yes (line 869) | yes: c_X^* and its right adjoint | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.2 | yes (line 1407) | yes: full faithfulness, unit iso | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.5 | yes (line 1482) | yes: representability, c^*Rf_! ≅ Rf^♢_!c^*, perfections included | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.1 | yes (line 1382) | yes: monoidality, (f◇)^*c_X^* ≅ c_Y^*f^* | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.3 | yes (line 1437) | yes: RHom adjunction | same unit |
| 9.7 | EtaleDualityAndPerverseSheaves §6.1 | yes (line 6073) | yes: correspondences, Fix(c) | unchanged item |
| 9.7 | EtaleDualityAndPerverseSheaves §6.2 | yes (line 6141) | finite-ring range only; general Λ is C01 | unchanged item |
| 9.8 | EtaleDualityAndPerverseSheaves §6.3 | yes (line 6410) | finite-ring range only; general Λ is C01 | unchanged item |
| 9.8 | EtaleDualityAndPerverseSheaves §6.2 | yes | yes: pullback along morphisms of correspondences | unchanged item |
| 9.8 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: proper support comparison for f ∘ c′ | same unit |
| 9.8 | SchemeAndStackFoundations §0.24, §0.23a | yes (lines 2182, 2087 there) | yes: perfection, étale topological invariance | unchanged item |

- Source locators checked against the text: 9 (Sch17 Props. 27.1–27.4; HKW22 §5.3 setup, Props. 5.3.1 and 5.3.2, proof of 5.3.2), printed pages read from running heads.
- Library declarations: the changed lines name none. The Lean file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: 12, as in the table. The resolver reports none unresolved against `main` and the open heads. `main` (a0e4579) still has AdicCoefficientsAndComparisons unsectioned, and its ids come with this pull request, which carries both sides.
- Record: the README at `66d1f26` and at the head both have 6 layers; no heading, layer or item removed, retitled or added; no Lean declaration changed.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. In the merge order, AdicCoefficientsAndComparisons (115) and EtaleDualityAndPerverseSheaves (116) come before this roadmap (139).
- Automatic checks: the worker's run passed every check. Rerun here, every count on this folder is 0, apart from the changes in other folders set aside below.
- Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: exit 0, no output.
- Other changes: the pull request changes 87 READMEs, this one and the 86 listed as its own. #5417 also edits the *Needs:* lines of VS9.7 and VS9.8 (internal ids written `VS9.7`), and a three-way merge of this README conflicts on exactly those two lines. The description's rule that the second to merge is rebased covers it.

Previous review (of #5304 at `2c3a763`): no finding. Its C01 (inherited gaps) stands as C01 here. C02 is repaired: line 2037 says AnalyticStacks §0.3 is applied "three times, as in the proof of Corollary 0.4 … pp. 3–4". C03 is repaired: line 2027 gives "Proposition 2.2.4, p. 79, and its dual, Remark 2.2.5(1), p. 81". C04 concerned the description of #5304 and does not apply to this pull request.

Seeded targets (6.5, 6.6, 6.11, 7.3, 7.6, 8.1, 8.3, 8.6, 8.9, 9.6, 10.4, 10.6, 11.5, 11.11, 11.12) lie outside the changed passages and the passages the change affects. Of them only 9.6 was checked: the changed *Needs:* line of VS9.8 cites it, and its locator agrees. The README flags no locator as unverified.

Overlap check: read DiamondSixOperations, HeckeStacksAndLocalShtukas and VStackSheavesAndLisseCategories (closest on `main` and at the open heads; the third list is empty), and AdicCoefficientsAndComparisons, owner of the scheme–v-sheaf comparison c_X^* that the changed citations point to. VS9.7 cites it and does not restate it. Nothing shared.

Source independence: changed passages only; 3 passages compared (step 2 of VS9.7, the two *Needs:* lines) with 2 sources (HKW22 §5.3, p. 49; Sch17 §27, pp. 162–165). The longest shared run is 5 words ("compatible with f^* and Rf_!"), which the mathematics forces. The largest share of source mentions is HKW22, about 200 of about 400. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers VS7–VS11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022), and the categorical-trace, Lefschetz–Verdier and characteristic-class results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces. VS9.8 is their Proposition 5.3.2. This rests on the README (Summary and scope) and on HKW22 §5.3 read at its locator.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand without the list of this pull request's own folders, the check for changes outside the folder reports the README changes of the 86 other roadmap folders. Each is one of the pull request's own folders and has its own review.

## Source issues

- none

## For the human reviewers

- none
