# Review of VStackSheavesAndLisseCategoriesPartII (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change points the AdicCoefficientsAndComparisons citations of step 2 of the proof sketch of 9.7 and of the *Needs:* lines of 9.7 and 9.8 at the section ids this pull request gives that roadmap. I resolved each new id against the unit it replaces and against what 9.7–9.8 take from it, and read Scholze's Propositions 27.1–27.4 and Hansen–Kaletha–Weinstein §5.3 at their locators: there is no finding. There are three small corrections and no format note, none blocking: the four supplier gaps inherited from `main`; the description's sentence that single-section citations now name their section, which in this README holds only for the *Needs:* lines; and, in untouched text, Scholze's Propositions 27.1–27.4 called "Theorems". Nothing is left for a human to decide.

## C01 — Four supplier gaps inherited from `main` remain: two on EnhancedDerivedSheaves for 7.4–7.5 and two on EtaleDualityAndPerverseSheaves for 9.7–9.8

An implementer of 7.4–7.5 and 9.7–9.8 still meets four inputs no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029, 2031), and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1266, 1283–1287, 1298, 2043, 2045). Two of them stand in the *Needs:* lines this change rewrites, but the change did not introduce them: at `66d1f26` line 1260 carries one gap token and line 1285 two, and the head carries the same tokens. So this does not block. The repair is the usual one: state the first two as new sections at the end of Layer E3 of EnhancedDerivedSheaves and the other two at the end of Layer 6 of EtaleDualityAndPerverseSheaves (after §6.5), and cite them; or state them here if they are special to this roadmap.

## C02 — The description says citations of a single section now name that section, but in 9.7 this holds only for the *Needs:* lines

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and no entry below names this roadmap. A reader of 9.7 sees otherwise. Step 2 of the proof sketch (line 1249) converts one of the three AdicCoefficientsAndComparisons units of its parenthesis ("§L3.2, *L3/rf-shriek-comparison-27-4*, *L3/commutation-and-adjoints-27-1-27-3*") and leaves "(L3/internal-Hom-right-adjoint)"; step 1 (line 1248) still reads "AdicCoefficientsAndComparisons L1 (*L1/char-p-scheme-diamond-and-comparison-functor*)"; the contract lines under `### From TauCetiRoadmap.AdicCoefficientsAndComparisons` (lines 2051–2052) still name "Layer L1, targets …" and "Layer L3, targets …". All of these still resolve, since the new headings keep the slugs, so nothing is broken; but the same unit is cited one way in the *Needs:* line and another way in the sketch above it. Either convert the rest by the mapping the *Needs:* line already uses (step 1 → §L1.1; step 2 → §§L3.2, L3.5, L3.1 and §L3.3; contract → §§L1.1, L1.4 and §§L3.1, L3.2, L3.3, L3.5), or add an entry for this roadmap to the description saying that only the *Needs:* lines of 9.7 and 9.8 and one item of step 2 were converted.

## C03 — Untouched text: README, the AdicCoefficientsAndComparisons contract (line 2052), calls Scholze's Propositions 27.1–27.4 "Theorems 27.1–27.4"

A reader who looks up "Scholze, Theorems 27.1–27.4" in *Étale cohomology of diamonds* finds Propositions 27.1–27.4 (Sch17 lines 6777, 6783, 6839, 6844), and AdicCoefficientsAndComparisons §§L3.1–L3.5, which this line cites, call them Propositions too. Write "Propositions 27.1–27.4". The line is not part of this change and does not block; it belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Old slug → new id in the *Needs:* lines of 9.7 (line 1260) and 9.8 (line 1285) and in step 2 (line 1249) | the six slugs against the headings of AdicCoefficientsAndComparisons at this head | char-p → L1.1 (its line 725); comparison-pullback → L1.4 (869); 27-1-27-3 → L3.1 (1382); 27-2 → L3.2 (1407); internal-Hom → L3.3 (1437); 27-4 → L3.5 (1482) | 6 of 6 match | none |
| §L3.5, used by 9.8 for `c^*Rf_! ≅ Rf^♢_!c^*` on `f ∘ c′` | X = Spec k, f = id; perfection of a proper finite-type map; two points → one | id: both sides F. Perfections are in §L3.5's hypothesis ("or the perfection of such a morphism"). Two points: Λ ↦ Λ⊕Λ on both sides | covers the use | none |
| §L3.2 with §L3.5: the map u ↦ u^♢ of 9.7, `Hom(c₁^*F, Rc₂^!F) → Hom(c₁^{♢*}c^*F, Rc₂^{♢!}c^*F)` | H = c₁^*F | Target ≅ Hom(Rc₂^♢_!c^*H, c^*F) ≅ Hom(c^*Rc₂_!H, c^*F) (§L3.5) ≅ Hom(Rc₂_!H, F) (§L3.2) ≅ source | bijective; the Check's injectivity holds | none |
| §L1.1, used by step 1 of 9.7 (finite limits, Fix(c)^♢ = Fix(c^♢)) | Spec R ×_{Spec A} Spec B; graph of x ↦ x+1 on perfected A¹ | Affinoid S: Hom(R⊗_A B, 𝒪(S)) is the fibre product of the Hom sets; fixed scheme = Spec 0 = ∅ on both sides | follows from §L1.1's description of points | none |
| §L3.1 and §L3.3, used by step 2 (monoidality; RHom comparison as adjoint transformation) | X = Spec 𝔽̄_p | Both categories D(Λ), c^* = id, the map c^*RHom(A,A′) → RHom(c^*A,c^*A′) is id; in general it is the mate of §L3.1's monoidality, and §L3.3 claims no more | covers the use; the README claims a transformation only, as §L3.3 warns | none |
| 9.7 locator: HKW22 §5.3 before Prop. 5.3.2, p. 49; 9.8: Prop. 5.3.2 and proof, pp. 49–50 | HKW22 lines 2374–2404 | Setup lines 2374–2395 and Prop. 5.3.2 line 2396 under running page 49; proof at line 2403 under running head "50 David Hansen et al." | agrees | none |
| Line 2052: "Scholze, Theorems 27.1–27.4" | Sch17 §27 | Proposition 27.1 (line 6777), 27.2 (6783), 27.3 (6839), 27.4 (6844) | label wrong | C03 |
| Description: single-section citations "now name that section" | AdicCoefficientsAndComparisons citations of this README at the head | *Needs:* lines 1260, 1285: all converted. Sketch of 9.7: 1 of 5 units. Contract lines 2051–2052, Dependencies line 1298, scope line 1969: 0 | partly | C02 |
| Gap tokens in the changed lines | lines 1260, 1285 at `66d1f26` and at the head | Base: 1 and 2 tokens; head: 1 and 2, the same slugs | inherited | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.7 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head (its line 725) | yes: X◇ and its points on affinoids, factorisation through perfection | same unit as the slug cited on `main` |
| 9.7 | AdicCoefficientsAndComparisons §L1.4 | yes (line 869) | yes: c_X^* and its right adjoint | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.2 | yes (line 1407) | yes: full faithfulness, unit an isomorphism, no finiteness | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.5 | yes (line 1482) | yes: representability of f◇, c^*Rf_! ≅ Rf^♢_!c^*, perfections included | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.1 | yes (line 1382) | yes: monoidality, (f◇)^*c_X^* ≅ c_Y^*f^* | same unit |
| 9.7 | AdicCoefficientsAndComparisons §L3.3 | yes (line 1437) | yes: Rc_*RHom(c^*A, B) ≅ RHom(A, Rc_*B) | same unit |
| 9.7 | EtaleDualityAndPerverseSheaves §6.1 | yes (line 6073) | yes: correspondences and Fix(c) | unchanged item |
| 9.7 | EtaleDualityAndPerverseSheaves §6.2 | yes (line 6141) | finite-ring range only; general Λ is the inherited gap of C01 | unchanged item |
| 9.8 | EtaleDualityAndPerverseSheaves §6.3 | yes (line 6410) | finite-ring range only; general Λ is C01 | unchanged item |
| 9.8 | EtaleDualityAndPerverseSheaves §6.2 | yes | yes: pullback along morphisms of correspondences, restriction to opens | unchanged item |
| 9.8 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: proper-support comparison | same unit |
| 9.8 | SchemeAndStackFoundations §0.24, §0.23a | yes (lines 2182, 2087) | yes: perfection, étale topological invariance | unchanged item |

- Source locators checked against the text: 7 (Sch17 Propositions 27.1–27.4; HKW22 §5.3 setup, Proposition 5.3.2 and its proof), pages read from the running heads.
- Library declarations opened: none; the changed lines name none, and `Suggested.lean` is unchanged and declares nothing (47 lines, a docstring and a namespace), so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: 12, as in the table; the three folders cited (this one, AdicCoefficientsAndComparisons, EtaleDualityAndPerverseSheaves) are unchanged between `ff785d3`, the head of the previous review, and this head.
- Record: the README at `66d1f26` (identical to `main`'s now) and at the head have the same 6 layers and the same headings; nothing removed, retitled or added.
- Dependency check: `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. In the merge order AdicCoefficientsAndComparisons (115) and EtaleDualityAndPerverseSheaves (116) precede this roadmap (139).
- Automatic checks, rerun: every count for this folder is 0 except the changes in other folders, set aside below; the inherited gaps are C01.
- Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: no output, no error.
- Overlap with #5417: a three-way merge of this README with that head conflicts in two hunks, the *Needs:* lines of 9.7 and 9.8 (there the internal ids read `VS9.7`, `VS9.4`, …). The description's shared-folder paragraph lists this folder as also changed by #5417 and says the second to merge is rebased on the first, so the order is stated.

Previous review (at `ff785d3`): it had no finding. The folder is unchanged since. Its C01 (inherited gaps) stands as C01. Its C02 is not repaired: lines 1248–1249 and 2051–2052 read as before, and the description's sentence now ends "except where an entry below says otherwise" with no entry for this roadmap; it stands as C02. Its C03 lies in untouched text and stands as C03.

Seeded targets (6.1, 6.5, 6.10, 7.1, 7.4, 7.8, 7.9, 8.10, 9.5, 10.6, 11.3, 11.7, 11.9, 11.10, 11.13): none lies in the changed passages (step 2 of 9.7, the *Needs:* lines of 9.7 and 9.8) or in a passage the change affects, so none was checked in this review of the change. The README flags no locator as unverified.

Headline theorems and downstream use: the change alters no statement, no headline and no Lean declaration; the downstream-use check belongs to a full review and was not repeated.

Overlap check: read DiamondSixOperations, HeckeStacksAndLocalShtukas, VStackSheavesAndLisseCategories (closest on `main` and at the open heads; the third list is empty), and AdicCoefficientsAndComparisons, owner of the comparison c_X^* the changed citations point to, which 9.7 cites and does not restate; nothing shared.

Source independence: changed passages only; 3 passages compared (step 2 of 9.7 and the two *Needs:* lines) with 2 sources (HKW22 §5.3, Sch17 §27); longest shared run 5 words ("compatible with f^* and Rf_!"), forced by the mathematics; largest share of locators HKW22, about 200 of about 400 source mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022) and the categorical-trace and Lefschetz–Verdier results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces; 9.8 is their Proposition 5.3.2. Rests on the README's summary and on HKW22 §5.3 as read.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand without the list of this pull request's own folders, reports the README changes of the 86 other roadmap folders of the pull request; each is one of its own folders and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
