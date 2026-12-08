# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at ed8a5e2)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired and the repairs introduce no false statement. The mutual citation with ConcreteFusionCategories is gone, the nondegeneracy criterion is now supplied over a general algebraically closed field of characteristic zero, the Picard isomorphism is cited to Davydov–Nikshych where it is proved, and the folder has a `Suggested.lean` that elaborates and names the headlines that cannot be stated. There are three small corrections and three format notes, none blocking; two facts are left for the human reviewers.

## C01 — "Categorical group" and "categorical 2-group" still name the same three-level object, and its truncation has two names.

The title, the Conventions, 0.2 and 0.3 now say "categorical 2-group", but the first sentence of the Summary ("constructs the Brauer–Picard categorical group", line 3), the layer guide (line 21), 4.1 ("the Picard categorical group of 0.3", "that categorical group", lines 229–231), the scope paragraph (line 286) and the last supplier contract (line 338) keep the old term for the same object. Separately, 0.2 builds "its 1-truncation by identifying isomorphic equivalences" while 1.1 proves "the equivalence of the associated 2-truncations" and the TensorMoritaAndCentres contract speaks of the "2-truncation/full-faithfulness argument": a reader cannot tell whether these are one object or two. Use "categorical 2-group" in the six prose places, and one name for the truncation (in [ENO] §5.1 it is the categorical 1-group obtained by identifying isomorphic 1-morphisms).

## C02 — The agreement of the two coefficient actions is now a step of 2.2 that uses 1.1, which the needs of 2.2 do not list, and the Conventions still define the action the other way.

Section 2.2 now asks to prove that conjugation on regular-bimodule autoequivalences "agrees with the centre-transport action of 1.1, including composition order" (lines 158–160), but its needs remain "2.1, 0.2 and cohomology" (line 170), and 1.1 already ends with the same identification (lines 115–116). The Conventions still say the action is induced "through the centre-transport homomorphism of Layer 1" (lines 47–48), while 0.2 says conjugation "supplies the coefficient action used in Layer 2". Nothing is false, since the two agree, and no cycle arises (1.1 needs only Layer 0 and TensorMoritaAndCentres Layer 3). Either add 1.1 to the needs of 2.2, or define the action in the Conventions by the conjugation of 0.2 and let 2.2 use that alone, leaving the comparison to 1.1 where it is already stated.

## C03 — The new locator of 0.2 includes [ENO] §4.2, which is about integral bimodule categories.

"Source: [ENO] §§4.1–4.2, Proposition 7.1" (line 84). In the arXiv version §4.2 defines integral module categories and proves that the integral invertible bimodules form a normal subgroup of BrPic(C) (Definitions 4.11–4.12, Proposition 4.13); nothing in 0.2 uses it. The Brauer–Picard groupoid and invertibility are in §4.1 (Definition 4.1, Proposition 4.2), and the identification of the automorphisms of the regular bimodule with invertible objects of the centre and of the 2-automorphisms with k× is in Proposition 7.1 and its proof in §7.2. Cite "§4.1 and Proposition 7.1".

## N01 — The needs of 1.2 omit ConcreteFusionCategories 1.2 and 1.3.

The functor to Lag of [ENO] §10.3 is defined through the classification of indecomposable module categories over `Vec_{A⊕B}` by pairs (H,ψ), and Theorem 10.4 through the composition of such bimodules; at the open head of ConcreteFusionCategories these are its 1.2 (exhaustion) and 1.3 (bimodule coordinates and composition), while the needs line lists "§§0.1–0.2, 1.1, 2.1–2.2". The supplier contract ("Layers 0–2") already covers them.

## N02 — Subscripts written `_{…}` stand outside code spans.

Seven lines of prose (35, 146, 149, 156, 158, 168, 177; for example the product equivalences of 2.1 and the associativity isomorphisms of 3.1) use TeX subscripts in running text. Put those formulas in code spans, as 1.2 now does.

## N03 — Two sentences describe the history of the text or point at a record the reader does not have.

The README's authorship paragraph speaks of "the author-side source/interface repairs" (lines 29–30), and the module docstring of `Suggested.lean` ends "OD elaboration status is recorded separately in the submission ledger". A reader of the merged roadmap has neither the earlier state nor the ledger; the second sentence can go, and the first can say only that drafting was AI-assisted. The docstring's long line 6 would also read better wrapped.

## Previous findings

- R01 — repaired: the ConcreteFusionCategories contract now reads "3.2 proves direct normal-form classification without this roadmap … there is no reverse supplier edge"; that roadmap's open head has no contract from this one, and the dependency check reports 0 problems.
- R02 — repaired: 0.3 needs "BraidedFusionAndModularData §§0.1–0.2, 1.2 over algebraically closed characteristic-zero k"; that roadmap's open head states 0.1–0.2 and the pivot-free part of 1.2 over such k.
- R03 — repaired: 0.3 cites "[DN] §2.9, Theorem 4.3, Lemma 4.4, Remark 4.5 and Corollary 4.6. The latter proves the isomorphism under factorizability; [ENO] §5 alone is not its proof"; all five locators checked.
- R04 — repaired: `Suggested.lean` exists with the namespace, no declaration, and a docstring naming the headlines of 1.1, 2.2/3.1/3.2 and 4.1 with the carriers they lack; it elaborates with no message.
- C01 (earlier) — repaired: 1.2 now states the equivalence with "the full subcategory of Lag on hyperbolic metric groups", with locators Lemma 10.1 to Corollary 10.5 and Corollary 1.2.
- C02 (earlier) — repaired: "and torsors" is gone from the Summary.
- C03 (earlier) — partly repaired: title, Conventions, 0.2, 0.3 changed; Summary, 4.1 and scope not (C01 above).
- C04 (earlier) — repaired: `∂_M=(α⁻_M)⁻¹ α⁺_M` is defined "for every braided B"; the isomorphism only in the nondegenerate case.
- C05 (earlier) — repaired: 4.1 says "The O₃/O₄ and torsor formulation is a target here … The source does not state all of these crossed obstruction formulas directly".
- C06 (earlier) — partly repaired: 2.2 proves the two actions agree, but the Conventions and the needs line are unchanged (C02 above).
- C07 (earlier) — repaired: the description now names the Picard comparison, the scope of the Lagrangian statement and the crossed obstruction target.
- N01 (earlier) — repaired: CohomologyOfGroups §§1.4, 6.1, Mathlib's `Rep.FiniteCyclicGroup` and TensorGroupActionsAndEquivariantization §1.3 are cited; 4.2's first paragraph has [ENO] Remark 7.11.
- N02 (earlier) — repaired: the [EGNO] entry is removed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.2 regular bimodule's automorphisms (source line added) | C = Vec | Inv(Z(Vec)) = 1, 2-automorphisms k×; [ENO] Prop. 7.1 (ii), (iii) give Inv(Z(C)), k× | agrees; §4.2 irrelevant | C03 |
| 0.3 `∂_M=(α⁻_M)⁻¹ α⁺_M` for every braided B | B symmetric; B = Vec; composition order | symmetric: c_{X,Y} = c_{Y,X}⁻¹, so α⁺ = α⁻ and ∂_M = id for all M; Vec: both groups trivial; DN (23): α⁻∘∂ = α⁺ | agrees with DN §2.9, Lemma 4.4 | none |
| 0.3 isomorphism for nondegenerate B | factorizable versus nondegenerate | DN Cor. 4.6 assumes factorizable; BraidedFusionAndModularData 1.2 gives trivial Müger centre iff factorizable over k | supplied | none |
| 1.2 `BrPic(Vec_A)≅O(A⊕A*,q)` | A = C₂; A = C₃ | C₂: O(q) of order 2, bicharacter-preserving group of order 6; C₃: O⁺(2,3) of order 4 | agrees with [ENO] Cor. 1.2 | none |
| 1.2 Lag and the equivalence with bimodule classes | A = B = 1; A = B = C₂; Vec over Vec_A composed with itself | trivial: rank n ↔ n·[0], ranks multiply, m = 1; C₂: 6 pairs (H,ψ) on C₂×C₂, 6 Lagrangians in O⁺(4,2); Fun_{Vec_A}(Vec,Vec) = Rep(A), rank \|A\| = m | agrees with [ENO] Lemma 10.1, Thm 10.4, Cor. 10.5 | N01 |
| 2.2 the two coefficient actions agree | C = Vec; C = Vec_A | Vec: Z_inv = 1; Vec_A: c lands in O(A⊕A*,q) and both actions are the tautological one on A⊕A* | consistent with 1.1 | C02 |
| 4.1 crossed classification (source sentence) | G = 1; coefficient groups | G = 1: B alone; [ENO] Thm 7.12 gives morphisms G → Pic(B), action and braiding from (39); O₃/O₄ form not in source, stated as a target | agrees | none |
| 4.2 crossed product and TY needs | C₂ with trivial action on k× | even degree: k×/(k×)² = 1, odd: {x : x² = 1} = ±1, as Mathlib's cyclic even/odd isomorphisms give; H^i(C₂, A⊕A*) = 0 by Shapiro | agrees with [ENO] Ex. 9.4 | none |
| `Suggested.lean` | elaboration | no declaration; no message, no `sorry`, no `set_option` | passes | N03 |

The rows for the untouched statements (0.1, 1.1, 2.1, 3.1–3.3, the worked examples) stand as in the previous review, of `7c0c74a`.

- Source locators checked against the text: 5 in DN (§2.9 at DN line 432, Theorem 4.3 at 841, Lemma 4.4 at 936, Remark 4.5 at 968, Corollary 4.6 at 971) and 11 in ENO (Corollary 1.2, §§4.1, 4.2, Proposition 7.1, Remark 7.11, Theorem 7.12 with (39), Lemma 10.1, Propositions 10.2, 10.3, Theorem 10.4, Corollary 10.5, Example 9.4).
- Library declarations opened at the pin: the namespace `Rep.FiniteCyclicGroup` in `Mathlib/RepresentationTheory/Homological/GroupCohomology/FiniteCyclic.lean`; no bimodule-category, Brauer–Picard or graded-extension declaration in either pinned library (the only bimodule hits in Tau Ceti are DG bimodules).
- Cross-roadmap citations resolved: TensorMoritaAndCentres §§0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.2; BraidedFusionAndModularData §§0.1–0.2, 1.2; ConcreteFusionCategories §§0.1–0.2, 1.1, 2.1–2.2, 3.1, 3.2; TensorGroupActionsAndEquivariantization §§0.1, 1.3, 3.1–3.2 (open heads); CohomologyOfGroups §§1.4, 6.1 (main).
- Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one on TeX subscripts in prose (N02); the targeted build passes; `lake env lean` on the file prints nothing.
- Pull request text: title and description read against this head; nothing contradicted. No file changed outside the folder.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, TensorMoritaAndCentres (open heads; HopfBraidingAndDoubles and the two on main, PresentationsOfMonoidalCategories and OcneanuRigidity, as in the previous review); the derivation of the Tambara–Yamagami classification from O₃/O₄ is owned here (4.2), and ConcreteFusionCategories 3.2 now keeps only the direct classification and disclaims the rest; O₃/O₄ classification is assigned here by TensorGroupActionsAndEquivariantization and Brauer–Picard computations are disclaimed by TensorMoritaAndCentres; nothing else shared.

Source independence: changed passages only; 6 passages compared with 2 sources (ENO, DN), none shared beyond formulas and standard names; largest share ENO, 16 of 17 locator groups in the layers; contents not compared again (no layer added, removed or reordered; independent in the previous review).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010), with the Picard case proved by Davydov–Nikshych (2012 preprint); [ENO] Example 9.4 uses them to rederive the Tambara–Yamagami classification. Rests on the README's sources and the two texts read.

## Not verifiable

- The numbering of the published versions (Quantum Topol. 1 (2010) for [ENO]; Algebra Number Theory 7 (2013) for [DN], which the README cites by arXiv number only): only the arXiv versions were read.
- The original Tambara–Yamagami paper: not read; the comparison in 4.2 was checked against [ENO] Example 9.4 only.
- Ownership against open pull requests was checked through a search of all open heads for the Brauer–Picard group and Lagrangian correspondences and through the closest open roadmaps; other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- Scope and sources: all but one locator group in the layers is to one article, [ENO] (Quantum Topol. 2010), whose two main theorems are the headlines; the other is to Davydov–Nikshych, cited as an arXiv preprint.
- Dependencies and authorship: four suppliers (TensorMoritaAndCentres, BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories) are open pull requests by the same author; README lines 26–30 state that drafting was AI-assisted and claim no independent expert review.
