# Review of GeometricSatakeAndFusionPartII (pull request #9927 at 3233ae6)
**Verdict:** accepted

**Summary.** Accepted: the source clarification repairs the previous citation correction, and the updated StandardChain references match the pinned library. The PR title and description accurately describe its change against main. There are no findings, two small corrections and one format note, all concerning untouched text for separate work; no question remains for the human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, supplier contracts, retains twenty-seven inherited gaps

The contracts still request prerequisites rather than state them: for example, “What SchemeAndStackFoundations must provide (gap:finite-weak-normalization)” at line 1175 and the S₂-ification contract at line 1177. None is introduced by this PR. In a separate pull request, state each prerequisite as a new section at the end of its supplier’s appropriate layer and cite it, or state it here when specific to this roadmap. The explanatory `gap:name` at line 37 is not an additional gap.

## C02 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/Suggested.lean`, lines 35–38, still lists the GL generic diagonal as missing

The module’s list of missing carriers includes “the diagonal morphism from the Grassmannian over the fraction field to the GL incidence scheme.” The pinned `TauCeti/AlgebraicGeometry/LocalModel/StandardChain/GenericFiber.lean` now defines `standardChainProjection` at line 208 and proves `isIso_pullback_map_standardChainProjection` at line 279; its inverse supplies that morphism, with the lattice-coordinate formula at lines 181–186. The README’s updated supplier paragraph already records this. In a separate pull request, update the missing-carrier sentence to acknowledge this available generic diagonal.

## N01 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, §6.5 and other source citations, retains extraction-line locators

Forty-eight lines contain locators such as “SW line 7813”; the adjacent theorem, section and printed-page locators already identify the sources. A separate cleanup could drop extraction-line references, which readers cannot resolve.

## Previous findings

- No R-numbered findings remained in the review of `1b3bfd8`.
- C01 — repaired: §6.5, line 864, explicitly distinguishes SW’s description without graded ranks from RZ17’s rank-conditioned Drinfeld model.
- C02 — not repaired: the inherited supplier contracts remain at lines 1175–1280; carried here as C01, nonblocking and outside this PR’s changes.
- N01 — not repaired: extraction-line locators remain, including in §6.5; carried here as N01, nonblocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.5 source clarification: SW’s rank-n description differs from RZ17’s model | n=3, π=0; quotient by Ae₀A | dim A=9; ideal pieces (3,2,1); quotient pieces (0,1,2), total 3. SW description admits it; RZ17 requires (1,1,1). | Clarification is accurate | Previous C01 repaired |
| Updated generic-fibre supplier statement, and C02’s missing-carrier claim | h=2, q=1, a=(0,1), A=k[ε]/ε², π=1+ε | π⁻¹=1−ε; F₀=⟨(1,1)⟩, F₁=⟨(1−ε,1)⟩; diag(π,1)F₁=F₀. Projection and inverse recover both lines. | Holds over nonreduced algebras | C02 concerns only the stale docstring |
| Unit hypothesis in the generic-fibre statement | h=2, q=1, π=0 | Equation x₁y₀=0: fibre above [1:0] is P¹; above [0:1] is one point. Projection is not an isomorphism. | Hypothesis is necessary | None |
| Flatness headline after the import-path change | Two-lattice GL₂ chart; q=0 and q=h | O[x,y]/(xy−π) has O-basis 1,xⁱ,yʲ (i,j≥1): π-torsion=0. Extreme ranks give Spec O; all are flat. | Signature and examples unchanged | Import resolves |

The rows for untouched statements stand as in the previous review of `1b3bfd8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | GeometricSatakeAndFusion GS0, §0.32 | yes, main, line 748 | yes | Integral parahoric and central comparison |
| 6.5 | DiamondsAndVStacksPartII §D10.12 | yes, main, line 1164 | yes | Full faithfulness for proper flat normal O_E-schemes |
| 6.5 | SchemeAndStackFoundations §0.8 | yes, main, line 699 | yes | Flatness over Dedekind bases |
| 6.5 | SchemeAndStackFoundations §§4.7–4.10 | yes, main, lines 7799–7952 | yes | Formal completion, formal functions and algebraization |

- Sources: 4 locators reopened in 2 texts: SW §21.7, p. 204; RZ17 Definition 3.3, p. 8, Proposition 3.6, p. 9, and §5, pp. 18–19. No seeded target is changed or affected by the citation clarification.
- Library: StandardChain/Basic.lean lines 210 and 215, and StandardChain/GenericFiber.lean lines 49, 160, 181, 208 and 279 opened at the pin; the new generic-fibre contract retains strict monotonicity, nonempty period and invertibility.
- Lean: direct elaboration passed with the sole `sorry` warning at line 87; the scratch `#check @flat_standardChainScheme_hom` retains completeness, perfect residue field, uniformizer, nonempty period and strict monotonicity. The one-tactic `simp` probe made no progress.
- Automatic checks: all worker checks passed, including targeted build, dependency, section and supplier-gap checks; no failed check was set aside. Independent dependency output: `depcheck: 168 roadmaps, 1156 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 5172bcd9943e (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 1 transition, `6.5`, classified and read as `strengthened`; correct because the comparison’s model changes. The added citation clarification imposes no further target.
- Base comparison and PR text: only §6.5 and its own fingerprint record differ; no layer, id, declaration or supplier is removed or added. The StandardChain edits came from main, and `Suggested.lean` equals the merge-base file; “Only §6.5 changes” and “Suggested.lean is untouched” accurately describe the PR.
- Cross-roadmap citations: 4 citation groups, covering 7 sections, resolved on main; the supplied overlap report lists clean merges with #6810 and #9115 and no affected dropped ids. The changed passages add no mathematical ownership.
- Filed text: none found.

Overlap check: reread main’s ShimuraVarietiesPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, DiamondsAndVStacksPartII and GeometricSatakeAndFusion scopes. Integral Shimura models, tensor displays, v-sheaf recovery and Satake carriers retain those owners; the Drinfeld scheme comparison belongs here. The indexed roadmap search found the graded-rank formulation only in this roadmap’s copies. The previous NearbyCyclesAndCentralSheaves scope comparison stands; its open-head files were not in the supplied local index.

Source independence: 2 changed prose passages compared with SW, RZ17 and pinned Tau Ceti (changed passages only); no copied expression beyond standard mathematical terminology. The previous largest-share estimate, KPZ about 45 of about 296 locators, stands. Arrangement was not rechecked: no layer was added, removed or reordered.

Research link: §6.5 is Scholze–Weinstein's Theorem 21.7.1 (2020), which proves the conjecture of Rapoport–Zink (RZ17 Remark 5.7) comparing their Eisenstein local model with Drinfeld's; the roadmap's headlines are the local-model normality and tube theorems of AGLR (2022) and Gleason–Lourenço (2024). Rests on the README's sources, with SW §21.7 and RZ17 §§3 and 5 opened here.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Pappas–Zhu (Invent. Math. 2013), Kisin–Pappas (Publ. IHÉS 2018), AGLR and GL (arXiv texts opened here); the two journal venues are as generally known and were not re-verified at publishers' pages in this review.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen seeded targets are outside the changed passages and were not re-reviewed; the earlier checks stand.
- Open-head scope comparisons were not repeated for roadmaps absent from the supplied local file index; indexed search and the supplied overlap results were used.

## Source issues

- **Error** in SW at §21.7, p. 204: the source says the Drinfeld model admits all total-rank-n quotients, without a graded-rank condition; it should require rank one on each unramified graded piece, as in RZ17 Definition 3.3 and §5; affects a stated result.

## For the human reviewers

- none

