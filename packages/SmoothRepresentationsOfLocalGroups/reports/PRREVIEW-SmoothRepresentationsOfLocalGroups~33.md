# Review of SmoothRepresentationsOfLocalGroups (pull request #9352 at 8e921e3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `19f309c`: accepted, with no finding. The one finding of the previous review is repaired: §§SR.6a.1–SR.6a.4 now carry a single hypothesis (E a nonarchimedean local field, G connected reductive and split over an unramified extension), which is the hypothesis of Lanard's Théorème 3.4.5, and the Summary says the same. The three small corrections and three of the four format notes are repaired as well; one format note on untouched text remains, for a separate pull request. DeBacker–Reeder still could not be read, so its locators are unverified, and the two-way citation with LanglandsParametersAndPacketsDictionary is left to the human reviewers.

## N01 — Untouched text: seven names in code font are declared nowhere (README lines 1669, 1701, 2037, 2216, 2217, 2554, 5594)

`LocalIntegration.modularCharacter_eq_adjointModulus`, `SmoothRep.jacquetFunctor`, `PointTopology.generalLinearPointsHomeomorph`, `NormTorus.quadraticData`, `LevelSubgroups.normOneTorus_parahoric_index`, `BruhatTits.torusValuationMap` and `HeckeRing.GLn.polynomialRingEquivTwo` occur neither in this roadmap's `Suggested.lean` nor in the pinned Mathlib and Tau Ceti, so a reader cannot tell a proposed name from an existing one. For a separate pull request: say that they are proposed names, or name the roadmap that declares them.

## Previous findings

- R01 — repaired: "let E be a nonarchimedean local field with residue field 𝔽_q of characteristic p. Let G be connected reductive over E and split over an unramified extension (Lanard, Theorem 3.4.5)"; the Summary now reads "a connected reductive group split over an unramified extension".
- C01 — repaired: the module docstring says "The depth-zero decomposition (§SR.6a.4) and the irreducibility and equivalence criteria for compact inductions (§SR.6a.6) also lack signatures", and names the missing carriers.
- C02 — repaired: the description says "Whichever PR lands second should merge main and retain both layers" and distinguishes §SR.6a.6 from §SR.7.2.
- C03 — repaired: the description says "SmoothRepresentationsOfLocalGroups SR.6a adds DeligneLusztigTheory §§1.2–1.5, 1.7–1.9, 3.1, 3.7–3.9 and LanglandsParametersAndPacketsDictionary §§8.1–8.3".
- N01 — repaired: the four formulas of §§SR.6a.1 and SR.6a.4 are in code spans.
- N02 — repaired: the Eteve entry links the HAL deposit tel-04323431.
- N03 — repaired: §§SR.6a.2 and SR.6a.3 cite "Lanard §3.4" and "Lanard §§1–2".
- N04 — not repaired: untouched text, written again as N01 above for a separate pull request.
- Question on §RG2.2.4 — answered: §SR.6a.4 now needs "ReductiveGroupsPartII §§RG2.2.1–RG2.2.2 for facets and convex hulls", and the supplier list reads RG2.2.1–RG2.2.3; no SR.6a section cites §RG2.2.4 any more.
- Question on the DeBacker–Reeder numbering — answered in the description (Annals version); still not verified here (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SR.6a opening: hypothesis on E, G for §§SR.6a.1–SR.6a.4 | 𝔽_q((t)) unramified G; D^× over a p-adic field (inner form of GL_n, not quasi-split); ramified unitary group | README: first two admitted, third excluded. Lanard Thm 3.4.5 (lanard line 862, with lines 25, 54): k any nonarchimedean local field, G split over the maximal unramified extension: same three answers | agree | none |
| Summary sentence on SR.6a | same three groups | "split over an unramified extension" = the layer's hypothesis; D^× is in both, where the earlier "pure inner forms" left it out | agree | none |
| SR.6a.3 "include the empty sum" against the widened hypothesis | G not quasi-split | Lanard's remark after Thm 3.4.5 (line 867–870): a factor may be empty when G is not quasi-split; README: e_a(s) = 0 for an empty sum, factor zero | consistent | none |
| SR.6a.4 needs line | hull of two vertices; finite convex subcomplex | §RG2.2.1 gives common apartments, enclosed intersections and the CAT(0) metric; §RG2.2.2 the facets and vertices; §RG2.2.4 (lattice chains, the tree) is not used | supplied | none |
| Module docstring of `Suggested.lean`, new paragraph | carriers named | parahoric subgroups at the pin exist for GL_n only; no reductive quotient, Lusztig series or dual torus (as opened in the previous review; the pins are unchanged) | true | none |

The rows for the untouched statements stand as in the previous review, of `19f309c`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.6a.4 | ReductiveGroupsPartII §§RG2.2.1–RG2.2.2 | yes, on main | yes | apartments, enclosed intersections, CAT(0) metric; facets, vertices, reduced building |
| SR.6a.2 | LanglandsParametersAndPacketsDictionary §8.1 | yes, at this head | yes | unchanged citation in a line whose prose changed (the "Lanard §3.4" pointer only) |
| SR.6a.1 | ReductiveGroupsPartII §§RG2.2.1, RG2.2.2, RG2.2.3, RG2.3.3, RG2.3.6, RG2.3.7 | yes, on main | yes | facets and descent; RG2.3.3 gives `P°_F/P_F^+ ≅ 𝒢̄_F(κ)` and, for `F ⊂ F̄'`, the parabolic `p(F')` with Levi `𝒢̄_{F'}` and the bijection onto the κ-parabolics; RG2.3.6 gives `P_F^+ = G_{x,0+}`; RG2.3.7 Lang's theorem |
| SR.6a.2 | ReductiveGroups §§7.1, 7.2, 7.3, 7.4, 7.5, 7a.1, 7a.2, 7a.3, 7a.4, 7a.5 | yes, on main | yes | Borel pairs, root datum and Weyl group, parabolics, Bruhat decomposition, semisimple centralizers; q-Frobenius, Lang, rational Borel pairs and rational maximal tori |
| SR.6a.2 | ReductiveGroupsPartII §§RG2.1.1, RG2.1.4, RG2.2.3, RG2.4.1, RG2.5.1, RG2.5.2 | yes, on main | yes | quasi-splitness over the unramified closure, affine roots and facets of the apartment, unramified descent, Iwahori–Weyl group, dual group with its Galois action, L-group |
| SR.6a.2 | DeligneLusztigTheory §§1.8, 3.1 | yes, at this head | yes | §1.8 geometric conjugacy and Lusztig series; §3.1 the set S of dual-Frobenius-fixed W-orbits and the label of a character of `T^{wF}` |
| SR.6a.3 | DeligneLusztigTheory §§1.5, 1.8, 3.7, 3.8 | yes, at this head | yes | §3.7 the central idempotents e_s over k; §3.8 the projector identity `e_s^M a_V = a_V ∑_{t ↦ s} e_t^L`, which is the identity SR.6a.3 calls the finite parabolic projector identity; §§1.5, 1.8 the ordinary case |
| SR.6a.3 | ReductiveGroupsPartII §§RG2.2.1, RG2.2.2, RG2.2.3, RG2.3.6, RG2.4.2 | yes, on main | yes | apartments, facets and vertices for the hull; pro-p radicals `P_F^+ = G_{x,0+}`; Iwahori factorization and the affine Tits system for the subgroup factorizations |

- Source locators checked against the text: 2 this round (Lanard Théorème 3.4.5 and its hypothesis in the introduction); both hold. The seeded sample's fifteen targets lie in text the change neither touches nor cites; none was due.
- Cross-roadmap citations resolved: the 8 rows above, each cited section opened; no other needs line changed.
- Dependency check: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`. No change outside the three roadmap folders and the two record files of the pull request.
- Elaboration of `Suggested.lean`: `sorry` the only warning (11 declarations); the change adds a docstring paragraph and no declaration, so no one-tactic probe was due.
- Fingerprints: the 59 units of this roadmap change through the opening material only (Summary, layer order); the record classes them `editorial`, which is right, and the check reads 126 editorial, 0 unclassified.
- Pull request's text: title and description read against this head; nothing contradicted, and the suppliers gained, the order against the other open revision and the docstring-only Lean change are stated.
- Overlap check: read LocalFactorsOfTwistsAndTypes, SmoothRepresentationsOfLocalGroupsPartII, LocallyAnalyticRepresentationsOfLocalGroups; nothing shared (as in the previous review; the change adds no object).
- Filed text: none found.

Source independence: 3 passages compared with 1 source (changed passages only: the layer's opening, the Summary sentence, the docstring paragraph, against Lanard), none shared; largest share Lanard, about 7 of 21 locators of the pull request's text; the arrangement was not compared again, as no layer was added, removed or reordered.

Research link: SR.6a.1–SR.6a.4 are the depth-zero decomposition of Lanard (2018), built on Meyer–Solleveld (2010), which Eteve (2023) and Fu (2026) use to compare Genestier–Lafforgue and Fargues–Scholze parameters with Lusztig labels; SR.6a.5–SR.6a.7 construct the DeBacker–Reeder (2009) representations. Rests on the README's references and on Fu §§1.5, 2.2, 5.

Scope: mainstream mathematics — the added targets are stated in Lanard, Compos. Math. 154 (2018), Meyer–Solleveld, J. reine angew. Math. 647 (2010), and DeBacker–Reeder, Ann. of Math. 169 (2009); venues read in the bibliographies of Fu and Lanard. Eteve's thesis and Fu's preprint are applications only. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- DeBacker–Reeder, Annals of Mathematics 169 (2009): no legal copy could be read (the journal's site is not among the hosts available to this review, by its address or by its DOI); Lemma 2.7.2, Lemma 4.5.2, Theorem 4.5.3 and pp. 832–833 for §4.5, as the reference entry now gives them, are unverified.

## Source issues

- none

## For the human reviewers

- With this change SmoothRepresentationsOfLocalGroups and LanglandsParametersAndPacketsDictionary cite each other (SR.6a needs §§8.1–8.3; §8.6 needs §§SR.6a.5–SR.6a.7). No section cycle results and both checks pass; whether a two-way supply between roadmaps is wanted is yours to decide.
