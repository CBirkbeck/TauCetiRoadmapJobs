# Review of ComplexComparisonPartII (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 68 lines changed since `560cf8e`. The one finding of the previous review is repaired: the group-cohomology clause of C6.7 now goes through the vanishing homotopy groups of the universal cover and the absolute Hurewicz theorem, and every section and library declaration the new route names exists at `main` or at the pins and states what is used. Both small corrections are repaired as well. There is no finding, no small correction and no format note, and nothing is left for the human reviewers to decide.

## Previous findings

- R01 — repaired: "the covering map is an isomorphism on `π_n` for `n ≥ 2` (UniversalCovers Stage 3, item 10 …) … By the absolute Hurewicz theorem (AlgebraicTopology §8.3 …) the reduced integral homology of `F̃` vanishes"; the `*Needs:*` line and Layer C6's Dependencies cite both.
- C01 — repaired: "homotopy invariance of cohomology with local coefficients (Hatcher, §3.H, printed pp. 333–334)".
- C02 — repaired: the build guide and the Layer C5 introduction read "eight parts", ending with C5.8, and the guide's sentence on C6 "ends with direct images of local systems along fibre bundles (C6.7)".

## Verified sound

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| C6.7 route: homotopy groups of `F̃` | `π₀`, `π₁`, `π_n`, `n ≥ 2` | `π₀`, `π₁` trivial (universal cover); `π_n(F̃) ≅ π_n(F_s) = 0` by `IsCoveringMap.homotopyGroupMulEquiv` (index type `Nontrivial`, i.e. `n ≥ 2`) | all vanish | none |
| C6.7 route: Hurewicz step | degree 1; degree `n + 2` | degree 1: `π₁ᵃᵇ ≅ H₁`, so `H₁ = 0`; `bijective_hurewicz` needs `π_k` trivial for all `k < n+2` (incl. `k = 0`): `H_{n+2} ≅ π_{n+2} = 0` | reduced `ℤ`-homology 0 | none |
| C6.7 route: coefficients `A` | augmented `ℤ`-chains of `F̃` | bounded-below acyclic complex of free `ℤ`-modules is contractible; `− ⊗ A` stays acyclic | reduced `A`-homology 0 | none |
| C6.7 route: projective resolution | free deck action | `projective_singularChainsRep_X` needs `IsCancelSMul G E` (free action): terms projective; with acyclicity, a resolution of trivial `A` | agree | none |
| C6.7 route: last step | `F_s = ℂ^×`, `F̃ = ℂ`, `G = ℤ`, rank one, monodromy `a` | `Hom_ℤ` from a resolution of `ℤ` over `ℤ[t^±1]`: `H⁰ = ker(a−1)`, `H¹ = coker(a−1)`; Check 1 gives the same | agree | none |
| C6.7 route: non-contractibility avoided | Tau Ceti's `singularChainsResolution`, `cohomologyIsoGroupCohomology` | both require `ContractibleSpace E`; the route uses instead `cochainComplexIsoLinearYonedaObj` (no such hypothesis) and Mathlib's `groupCohomologyIso` for any projective resolution | route closed without Whitehead or CW type | none |
| Hatcher locator | §3.H | hatcher-at lines 14562–14564 on printed p. 333 (homology), lines 14595–14602 on printed p. 334 (cohomology) | pp. 333–334 correct | none |
| Overviews | build guide; Layer C5 introduction | eight parts listed, C5.1–C5.8; C5 has sections C5.1–C5.8; C6 ends with C6.7 | agree | none |

The rows of the previous review for statements the change does not touch stand as in the previous review, of `560cf8e`.

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C6.7 | UniversalCovers Stage 3, item 10 | yes, `Completed/UniversalCovers/README.md`, Stage 3 | yes: `p_* : π_n(X̃) ≅ π_n(X)` for `n ≥ 2`, any cover | none |
| C6.7 | UniversalCovers Stages 0–2 | yes | yes: the cover, simply connected, deck action | none |
| C6.7 | AlgebraicTopology §8.3 | yes, `main`, "8.3 Absolute Hurewicz" | yes: names `HomotopyGroup.bijective_hurewicz` and the degree-one isomorphism | none |
| C6.7 | AlgebraicTopology Stages 2.6 and 6.1 | yes (as in the previous review) | yes | none |
| C6.7 | SchemeAndStackFoundations §§2.1–2.2 | yes (as in the previous review) | yes | none |
| C6.7 | Tau Ceti `IsCoveringMap.homotopyGroupMulEquiv` | yes, `TauCeti/Topology/Homotopy/HomotopyGroup/Covering.lean` | yes: `π_N(E, e) ≃* π_N(X, p e)` for `Nontrivial N` | none |
| C6.7 | Tau Ceti `HomotopyGroup.bijective_hurewicz` | yes, `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.lean` | yes: `X : Type`, as the contract says | none |
| C6.7 | Tau Ceti `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` | yes, `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Basic.lean` | yes: path-connected `X`, `π₁ᵃᵇ ≃+ H₁` | none |
| C6.7 | Tau Ceti `TauCeti.projective_singularChainsRep_X` | yes, `TauCeti/AlgebraicTopology/Singular/ModuleChains/Resolution.lean` | yes: free action, commutative `k` | none |
| C6.7 | Tau Ceti `TauCeti.UniversalCover.associatedLocalSystemMonodromyIso` | yes, `TauCeti/AlgebraicTopology/LocalCoefficient/UniversalCover.lean` | yes: path-connected, locally path-connected, semilocally simply connected | a connected manifold satisfies these |
| C6.7 | Tau Ceti `IsQuotientCoveringMap.cochainComplexIsoLinearYonedaObj` | yes, `TauCeti/AlgebraicTopology/Cohomology/Twisted/Direct/GroupCohomology.lean` | yes: `C•(B; L_A) ≅ Hom_G(C•(E; k), A)` | none |
| C6.7 | Mathlib `groupCohomologyIso` | yes, `Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean` | yes: any projective resolution of the trivial representation | root namespace, as written |

- Source locators checked against the text: 1 (Hatcher §3.H, printed pp. 333–334). Of the seeded sample only C6.1 (`topologicalCoefficientComparison`) is relied on by the changed text; its Hatcher locator is the same and agrees. The other fourteen sampled targets lie in text the change does not touch. The README flags no locator as unverified.
- Library declarations opened at the pins: 9 (the seven of the table, and Tau Ceti's `TauCeti.singularChainsResolution` and `IsQuotientCoveringMap.cohomologyIsoGroupCohomology` to confirm their contractibility hypothesis); `TauCeti.IsAspherical` read for the meaning of asphericity (path-connected, `π_{n+2}` trivial).
- Cross-roadmap citations resolved: 2 new (UniversalCovers Stage 3, item 10; AlgebraicTopology §8.3), both on `main`.
- Record: the change since `560cf8e` is 55 insertions and 13 deletions in the README only; no heading, layer, id or Lean declaration is added or removed; all 8 layers of the merge-base README stand.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, no other warning, no error. No Lean statement changed, so no new padding probe.
- Dependency check output: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`.
- Description: its sentence on this roadmap ("the guide to the build names §§C5.8 and C6.7 … the introduction of Layer C5 lists eight parts") and its table row agree with the head; the change of C6.7's route alters no statement.
- Overlaps: no cited id is dropped by an open pull request; the other open pull request that touches this README conflicts textually only, and the description states an order.

Overlap check: read ComplexKahlerGeometry (on `main` and at the open heads), Hyperfunctions and EtaleCohomologyFoundations; nothing shared.

Source independence: changed passages only; 2 passages (the new route of C6.7 and its contract lines) compared with 1 source (Hatcher §3.H), nothing shared beyond formulas and standard names; largest share among the changed passages Hatcher, 1 of 1 locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layer C5's comparisons (Grothendieck 1966; Deligne 1970, 1971) feed Lawrence–Venkatesh's period-map method: C5.8 gives the hypersurface Hodge numbers used in MordellLawrenceVenkateshPartII §8.6, and C6.7 the direct images of local systems on the universal curve used for Landesman–Litt's rank bounds in MappingClassGroupsAndCanonicalRepresentations. Basis: the README's Downstream consumers and the consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
