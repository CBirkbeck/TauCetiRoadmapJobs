# Review of SheafConvolutionOnAbelianVarieties (pull request #5059 at 89b57a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b1afaa5`. The four replaced lines turn the bounded-norm orbit Hodge-locus contract into citations of ShimuraData §3.19, which this pull request adds; that section states the Cattani–Deligne–Kaplan finiteness theorem and derives the orbit form with the hypotheses §9.3(a) and (c) use, so §9.3 and §9.4 stand, and there is no finding. Two small corrections (the earlier one on the components step of route (c), which this head leaves as it was, and one remark on the 17 supplier contracts inherited from `main`) and one format note on untouched text; none blocks. Nothing is left for a human to decide.

## C01 — The route for §9.3(c) passes from analytic to algebraic connected components, an input its changed *Needs:* line does not list

An implementer following route (c) needs one more input at "the isometries form a union of its connected components because flat continuation preserves them". Flat continuation shows only that the isometry classes are open and closed in the analytic space `S^(K) ≅ Z_K^an`. To take their image under the finite map `π_K` as a closed algebraic subset, those analytic components must be analytifications of components of `Z_K`. ShimuraData §3.19 takes exactly this step from ComplexComparisonPartII §C4.5 when it derives its own orbit form, but it states it for one transport orbit, not for the isometry part. On the constant variation ℤ on 𝔸¹ with Q=xy and K=1 the isometries u=±1 are two of the three analytic sheets, and calling their union algebraic is this comparison. The §9.3 *Needs:* line (line 1268) and the Layer 9 Dependencies (line 1290) omit §C4.5.

Adding "ComplexComparisonPartII §C4.5" to both would repair it. ComplexComparisonPartII is on `main` and already a supplier, so the supply direction does not change.

## C02 — Untouched text: README, `## Exact supplier contracts`: 17 contracts of the form "What X must provide" remain from `main`

The change closes one such contract (ShimuraData); 17 others stand as they do on `main` (lines 1336–1458: two each to EtaleCohomologyFoundations, EtaleDualityAndPerverseSheaves and ComplexComparisonPartII, three to AbelianSchemesAndArithmeticModuli, one each to MotivesAndAlgebraicCycles, SchemeAndStackFoundations, SpringerResolutionAndCharacteristicCycles, DiophantineApproximationAndTranscendence, PadicHodgeTheory, LieHighestWeightPartII, StableReductionPartII and JacobianChallengePartII). A reader cannot tell from them which statements any roadmap owns. The repair, for a separate pull request, is the one made here for ShimuraData: state each in its supplier as a new section at the end of the layer whose subject it is and cite that section, or state it in this roadmap where it is special to it.

## N01 — Untouched text: README, throughout: locators of the form "<source id> line N" point into text extractions no reader holds

There are 143, as at the merge base; for example "CDK line 54" directly after the changed ShimuraData paragraph (line 1450). The theorem and printed page beside each one are the citation; the line numbers could go in a separate pull request.

## Verified sound

| statement | instances tried | values computed (this README / supplier or source) | result |
|---|---|---|---|
| §9.3(a): R_V closed algebraic, via ShimuraData §3.19 orbit form | S=Y(3), V=H¹ of the universal curve, u₀=id at (s,s) | K=Q(id,id)=rank=2>0; Γ(3) torsion-free, so a transport is Hodge only for the trivial class: R_V=Z(id)=diagonal | closed on both sides |
| §9.3(a), constant case | V constant, S connected | id is a global flat (0,0) section: R_V=S×S; §3.19: Z(id)=component through (s,s)=S×S (S×S connected as S is) | agree |
| §9.3(c) via bounded-norm classes | Y(3), x with j≠0,1728, Hom(V_x,V), K=2 | Hodge class of norm 2·deg; S^(2)= zero section ∪ 24 isomorphisms over a 12-point fibre | finite over S; closed image of 12 points |
| Contract as restated at line 1448 | constant ℤ on 𝔸¹, Q=xy, u₀=1/2 | Q(u₀,u₀)=1/4: S^(1/4) is the zero section only; m=2 gives K=1, sheets {−1,0,1}; S^(4) has 5 sheets | denominator clearing needed, and §3.19 has it |
| "algebraic space finite over the base" against §3.19's "reduced variety Z_K, π_K finite" | — | finite ⇒ affine, so a scheme; finite ⇒ closed map | README claims no more than the supplier |
| CDK locator (lines 1244, 1450) | CDK p.2 | Thm 1.1 (CDK line 54): S^(K) algebraic, finite over S; Cor 1.3 (CDK line 59): locus of a multivalued section's (0,0) determinations algebraic | matches §3.19 and §9.3 |
| §9.4 (rests on §9.3(a),(c)); in the seeded sample | LS Prop 4.11 (LS line 1698): n≥2, ample class | README: n≥2, smooth members of \|L\|, some m with finite fibres | hypotheses agree |
| C01: components step of §9.3(c) | constant ℤ, Q=xy, K=1 | isometries u=±1: 2 of 3 analytic sheets of S^(1); algebraic union needs π₀(Z^an)≅π₀(Z) | input absent from *Needs:* |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.3 route (a) and *Needs:* | ShimuraData §3.19 | yes, at this head (README line 689) | yes: orbit locus Z(u₀) closed algebraic, S smooth, not necessarily connected, weight 0, rational u₀ allowed | applied on S×S to the Hom variation |
| §9.3 route (c) | ShimuraData §3.19 | yes | yes for finiteness of bounded-norm classes; the components step is C01 | — |
| §9.3 *Needs:* | ShimuraData §§3.1, 3.2, 3.4 | yes (lines 291, 322, 379) | yes: `variationMk`, `variationPullback`, `integralVariationMk`, `integralVariationPullback` are named there | unchanged items |
| §9.3 *Needs:* | HodgeStructures L1, L3 | yes (completed roadmap, lines 301, 378) | yes: polarization and Hodge metric; period-domain points and isometry group | unchanged items |
| Layer 9 Dependencies | ShimuraData §3.19 | yes | yes | replaces the contract's name |
| Supplier contracts, ShimuraData paragraph | ShimuraData §3.19 | yes | yes: both statements and the denominator clause | ShimuraData's consumer list names §9.3 |

- Previous review (at 55cb48f): no finding. Its C01 is not repaired (the folder is unchanged since that head) and is carried as C01; its N01 is carried.
- Diff: README only, four lines replaced; no heading, layer, statement, Check or Lean declaration added, removed or renumbered. Since 55cb48f the pull request changed only ShimuraVarieties and ShimuraVarietiesPartII; ShimuraData §3.19 is as read then.
- Seeded sample: of 15 targets only §9.4 lies in affected text. Source locators checked: 3 (CDK Thm 1.1, Cor 1.3, p.2; LS Prop 4.11).
- Cross-roadmap citations resolved: 6 (table above), plus ComplexComparisonPartII §C4.5 on main (line 1972).
- Library declarations opened at the pin: Tau Ceti `TauCeti.Hodge.HodgeStructure.internalHom` (Geometry/Hodge/InternalHom/Basic.lean:620), `…Hom.exists_toIntLinearMap_eq_iff` (same file:599), `TauCeti.Hodge.IsPolarization.internalHom` (Geometry/Hodge/InternalHom/Polarization.lean:55).
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: four "declaration uses `sorry`" warnings (lines 78, 86, 98, 115), nothing else. The file is unchanged, so the 8 elaborated signatures are as before, none having lost a binder; no headline is added or removed, and §§9.2–9.4 remain named in the docstring as not statable (no variation carrier at the pin).
- Files changed outside the folder: only the 22 other roadmap folders that are the pull request's own. Pull request text: no sentence contradicts this folder's change; "every cited roadmap is on `main`" holds for it.

Downstream use: §9.3(a), 4 clauses: smooth base S×S → §9.3 hypothesis; weight-zero polarized integral Hom variation → §9.3 API (ShimuraData §3.4, Tau Ceti `internalHom`, `IsPolarization.internalHom`); orbit Hodge locus closed algebraic → ShimuraData §3.19; Z(id)=R_V → §9.3 API, third bullet. §9.3(c), 3 clauses: bounded-norm classes finite over S → ShimuraData §3.19; analytic components are algebraic → not listed (C01: ComplexComparisonPartII §C4.5); closed image → finiteness of π_K.

Overlap check: read MordellLawrenceVenkateshPartII, MixedHodgeModulesAndIrregularHodgeTheory, SpringerResolutionAndCharacteristicCycles (the list by results is empty); nothing shared. The changed object, bounded-norm Hodge classes and orbit Hodge loci, has one owner, ShimuraData §3.19; no other open pull request adds that id, and the two tree-wide pull requests that touch this README conflict with this one only in other folders.

Source independence: changed passages only; 3 passages (the two route sentences of §9.3 and the ShimuraData paragraph at line 1448) compared with 2 sources (CDK lines 50–62, LS lines 1698–1715), at most 3 consecutive words shared ("finite over S"); no layer added, removed or reordered, so the arrangement was not compared (largest share LS).

Research link: §9.4 is Lawrence–Sawin (2020), Proposition 4.11, quasi-finiteness of the isogeny-pullback period map for hypersurfaces in abelian varieties, which rests on Cattani–Deligne–Kaplan (1994), Corollary 1.3; the earlier layers are the Krämer–Weissauer convolution monodromy LS use for their Shafarevich theorem. Rests on the README's sources LS §4 and CDK §1.

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none
