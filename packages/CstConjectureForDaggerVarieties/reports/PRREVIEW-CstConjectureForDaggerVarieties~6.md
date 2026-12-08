# Review of CstConjectureForDaggerVarieties (pull request #4656 at 4c02328)

**Verdict:** accepted

**Summary.** An incremental re-review of 10 changed lines since `4d010d0`. The change adds a supplier contract for PadicPeriodRings §3.1 (density of the algebraic closure in `B_dR⁺`), corrects the attribution of the density input in the contract for VectorBundlesAndIsocrystalsPartII §0.9, and removes the direct citation of PadicPeriodRings §3.1 from §5.1 and from the Layer 5 dependencies, since §5.1 uses density only through §0.9. All three remarks of the previous review are repaired, no statement changes, and the supply remains downward. Accepted; no finding, no small correction, one format note. Two decisions of the human reviewers were applied and one fact is noted for them.

## N01 — In the new contract "Section 3.1" and "Section 5.1" belong to different roadmaps

In the contract `### From TauCetiRoadmap.PadicPeriodRings` (README line 1002) "Section 3.1" is a section of PadicPeriodRings and, in the next sentence, "Section 5.1 uses this" is this roadmap's §5.1; PadicPeriodRings also has a §5.1 (crystalline carriers). Writing "§5.1 of this roadmap", or "§5.1 above", would remove the doubt.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: the contracts now have `### From TauCetiRoadmap.PadicPeriodRings`, stating density of the lift `K̄→B_dR⁺` for general `K`, and the §0.9 contract reads "its density input is PadicPeriodRings §3.1".
- C02 — repaired: the description now says §3.1 takes over the lift, "Colmez's theorem on density in the inverse-limit topology, and their checks from VectorBundlesAndIsocrystalsPartII §0.8", and that §5.1 uses density through §0.9.
- N01 — repaired: the `*Needs:*` line of §5.1 and the Layer 5 dependencies no longer name PadicPeriodRings §3.1; the input is left to VectorBundlesAndIsocrystalsPartII §0.9, whose `*Needs:*` line names it.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| New contract: PadicPeriodRings §3.1, density of `ι(K̄)` in `B_dR⁺` for the inverse limit of Banach quotient topologies | Mod J: `K̄⊂C_K`, dense. `K` for `K̄`: `K` closed and proper in `C_K`, fails mod J. Mod J²: nonzero class of J/J² has residue 0, so residue density is insufficient. | §3.1 at head states it (bold item, PadicPeriodRings README line 431) for every `K` of its conventions; contract agrees. |
| Generality of the contract against the supplier and the consumer | Contract: complete discretely valued, char 0, perfect residue field. PadicPeriodRings conventions (line 19): the same, any `p`. §5.1: additionally countable residue field, finite `L/K`, `L̄=K̄`. | Supplier covers consumer; no change. |
| Contract locator CN25 Proposition 2.13(ii), p. 11 | CN25 line 493: (ii) is density of `K̄` in `B_dR⁺`; "K is arbitrary" at line 489; printed page 11 read from the running head (line 476). | Locator and hypothesis correct. |
| §5.1 error-term vanishing (its `*Needs:*` line changed) | i=0: Ω⁻¹=0, both Hom groups 0. Disc, i=1: c↦ψ(T⊗c) is a continuous `G_K`-map C→B_dR, zero by §0.9 item 3 at j=0, k=1; density of algebraic tensors gives ψ=0. Route (line 821) uses no density of `K̄` in `B_dR⁺` directly. | Statement untouched; the shortened `*Needs:*` line lists what the route uses. |
| VectorBundlesAndIsocrystalsPartII §0.9 at head, as the changed contract describes it | Item 3: `Hom(t^jB_dR⁺/t^k,B_dR)=0`, j<k; j=0,k=1 has source C. Contrast `Hom(C,C)=K≠0`: the target B_dR is essential. Its `*Needs:*` line names PadicPeriodRings §3.1, not §0.8. | Contract sentence "its density input is PadicPeriodRings §3.1" is true at head. |

The rows of the previous review for untouched statements stand as in the previous review, of `4d010d0`.

- Source locators checked against the text: 2 (CN25 Proposition 2.13(ii), p. 11, line 493; Proposition 2.14(iv), p. 11, line 500). Of the seeded sample only §5.1 falls in the change; its locator (CN25 Lemma 9.5) was checked in the previous review and its statement is untouched.
- Cross-roadmap citations resolved at this head: 3 (PadicPeriodRings §3.1; VectorBundlesAndIsocrystalsPartII §0.8, a pointer to §3.1, and §0.9). PadicPeriodRings and VectorBundlesAndIsocrystalsPartII are on `main` and earlier in the merge order.
- Record: one heading added (`### From TauCetiRoadmap.PadicPeriodRings`), none removed; no layer, item or Lean declaration removed, added or renamed against the merge base.
- Dependency check: `depcheck: 49 roadmaps, 194 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file has no declaration (unchanged), so the signature, padding and library-match probes have no case.
- Files changed outside the folder since `4d010d0`: `TauCetiRoadmap/PadicPeriodRings/README.md` (a pointer to §3.2 for the topology, a source locator for the lift, the Check on the coefficient-algebra condition) and `TauCetiRoadmap/VectorBundlesAndIsocrystalsPartII/README.md` (notation in §0.8); both are the pull request's own folders, read where this roadmap relies on them.
- Description against the head, for this folder: the supplier contract added and the move of density are both stated; nothing contradicted.
- Other open pull requests changing this folder (#4628, #4629): as in the previous review, no conflict in this folder; the description states the rebase order for #4629.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals, PadicPeriodRings; density of algebraic constants in `B_dR⁺` is owned by PadicPeriodRings §3.1 and cited by VectorBundlesAndIsocrystalsPartII §0.8 and by this roadmap's contracts; continuous equivariant period Hom is owned by VectorBundlesAndIsocrystalsPartII §0.9 and cited here; nothing has two owners.

Source independence: changed passages only; 2 passages (the new PadicPeriodRings contract and the changed sentence of the §0.9 contract) compared with 1 source (CN25, at lines 489–515), none shared; largest share CN25, as in the earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (2025), with its recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology; the changed lines cite Colmez's density of algebraic numbers in `B_dR⁺`, which CN25 Proposition 2.13(ii) uses. Rests on the README and CN25.

## Not verifiable

- The proof of density itself (Colmez, cited by CN25 Proposition 2.13(ii) as its reference [12]) was not opened: the change cites a roadmap section for it, and that section's sources belong to the review of PadicPeriodRings.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: the one citation of PadicPeriodRings in this README (the contract, line 1002) points to §3.1, which states the density theorem cited.
- The decision moving VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1 was applied: §3.1 at head states the lift, uniqueness, equivariance, density and all five checks of §0.8 on `main`, for the same general `K`.
- Fact for that move: §0.8 on `main` cites CN25 Proposition 2.13(ii), p. 11, and Colmez's Théorème 3.1(iii) with p. 117; PadicPeriodRings §3.1 at head cites the theorem without that page and without CN25. This roadmap's contract carries the CN25 locator.
