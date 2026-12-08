# Review of CstConjectureForDaggerVarieties (pull request #4656 at 4d010d0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `0898baf`. The two changed lines (the `*Needs:*` line of §5.1 and the Dependencies paragraph of Layer 5) move the citation for density of algebraic constants in `B_dR⁺` from VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1; the new citation resolves at this head to a section that states the density theorem at the generality §5.1 uses, the supply is downward, and no statement changes. Accepted; two small corrections and one format note, none blocking. One fact is noted for the human reviewers.

## C01 — The supplier contracts still describe the density input as VectorBundlesAndIsocrystalsPartII §0.8 and have no entry for the new supplier PadicPeriodRings

A reader who goes from the new `*Needs:*` item of §5.1 to the contracts finds no statement of what PadicPeriodRings is assumed to provide, and finds the old attribution instead. In the contract for VectorBundlesAndIsocrystalsPartII (README line 1002) the sentence on §0.9 ends "its density input is §0.8". At this head that §0.8 is a two-line pointer ("both supplied by PadicPeriodRings §3.1"), and the `*Needs:*` line of its §0.9 names PadicPeriodRings §3.1 directly, not §0.8. The contracts have twelve `### From …` subsections and none for PadicPeriodRings, which the README now cites at lines 827 and 910.

The smallest change: in line 1002 write "its density input is PadicPeriodRings §3.1", and add a contract `### From TauCetiRoadmap.PadicPeriodRings` with one sentence: §3.1, Density of algebraic constants, gives that the image of the canonical `G_K`-equivariant lift `K̄→B_dR⁺` is dense for the inverse limit of the Banach quotient topologies, for every complete discretely valued K of characteristic zero with perfect residue field (CN25 Proposition 2.13(ii), p. 11).

## C02 — The description does not say that Colmez's density theorem moves from VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1

The description says that §3.1 supplies "the full algebraic-closure lift `K̄→B_dR⁺`, including uniqueness, finite-extension compatibility and Galois equivariance", and its correspondence table lists only sections of PadicPeriodRings on `main`. Density of the image of that lift is not in the sentence or the table: on `main` it is stated and proved in VectorBundlesAndIsocrystalsPartII §0.8, and at this head it is a target of PadicPeriodRings §3.1. For this roadmap the effect is a supplier added (PadicPeriodRings §3.1, at §5.1 and in the Layer 5 dependencies) and a supplier section dropped (VectorBundlesAndIsocrystalsPartII §0.8), which a reader of the description cannot infer from "migrates consumer citations by mathematical subject".

Text that would be right, after the sentence on the lift: "§3.1 also takes over Colmez's theorem that the image of this lift is dense in `B_dR⁺`, formerly VectorBundlesAndIsocrystalsPartII §0.8, which now cites it; CstConjectureForDaggerVarieties §5.1 cites §3.1 for it."

## N01 — The new `*Needs:*` item of §5.1 is an input of its supplier, not of its own route

The route of §5.1 (line 819) uses `Hom_(G_L)(C,B_dR)=0` and density of algebraic tensors in the completed tensor product; density of `K̄` in `B_dR⁺` enters only inside the proof of VectorBundlesAndIsocrystalsPartII §0.9 (CN25 lines 501–513 against lines 2750–2755). The item would read more exactly as "PadicPeriodRings §3.1, density of algebraic constants, through §0.9", or could be left to §0.9.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| PadicPeriodRings §3.1, density of `ι(K̄)` in `B_dR⁺` (cited by both changed lines) | Mod J: `K̄⊂C_K` dense. K for K̄: K complete, closed, proper in C, fails mod J. Mod J²: nonzero class of J/J² has residue 0, residue density insufficient. | Stated in §3.1 at head (bold item, README of PadicPeriodRings line 431) for general K; no change. |
| Generality of the citation against §5.1 | §5.1: K complete discretely valued, char 0, perfect countable residue field; finite L/K. §3.1: arbitrary perfect residue field. L̄=K̄, same `B_dR⁺`. | Supplier covers consumer; no change. |
| §5.1 error-term vanishing (its `*Needs:*` changed) | i=0: Ω⁻¹=0, both Hom groups 0. Disc, i=1: c↦ψ(T⊗c) is a G_K-map C→B_dR, 0 by Prop. 2.14(iv) at j=0,k=1; then density of algebraic tensors. CN25 lines 2746–2755. | Holds; statement untouched. |
| VectorBundlesAndIsocrystalsPartII §0.9 item 3 at head (the remaining citation) | `Hom(t^jB_dR⁺/t^k,B_dR)=0`, j<k; j=0,k=1 gives source C. Contrast `Hom(C,C)=K≠0`, so the target B_dR is essential. Its `*Needs:*` names PadicPeriodRings §3.1. | Resolves; consistent with the changed line. |
| Layer 5 Dependencies (changed) | VectorBundlesAndIsocrystalsPartII §§0.9, 2.3, 2.7, 2.8, 5.1, 6.6, 6.7: headings present at head (lines 172, 378, 452, 476, 920, 1092, 1106). §0.8 dropped from the list; §0.8 still exists, as a pointer. | Resolves; C01 for the contract text. |

- Previous review: no finding to recheck (accepted, no R-numbered remark). Its deferred note on the board plan no longer holds: the declared gaps `qbc-pairs` and `natural-period-hom` name VectorBundlesAndIsocrystalsPartII, as the README does.
- Source locators checked against the text: 3 (CN25 Lemma 9.5, statement p. 55 and proof p. 56, lines 2746–2755; Proposition 2.13(ii), p. 11, line 493; Proposition 2.14(i)–(iv), p. 11, lines 496–515). Of the seeded sample only §5.1 falls in the change.
- Cross-roadmap citations resolved at this head: 9 (PadicPeriodRings §3.1; VectorBundlesAndIsocrystalsPartII §§0.8, 0.9, 2.3, 2.7, 2.8, 5.1, 6.6, 6.7). PadicPeriodRings is on `main` and earlier in the merge order.
- Record: no heading, layer, item or Lean declaration removed, added or renamed; `Suggested.lean` unchanged against the merge base.
- Dependency check: `depcheck: 49 roadmaps, 194 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file has no declaration, so the signature, padding and library-match probes have no case, and no headline became statable by this change.
- Other open pull requests changing this folder (#4628, #4629): each rewrites eleven `*Needs:*` lines citing VectorBundlesAndIsocrystals layers; neither touches README lines 827 or 910, so in this folder the heads do not conflict.
- Description against the head, for this folder: no section, headline or declaration removed; one supplier added and one supplier section dropped (C02).

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals, PadicPeriodRings; density of algebraic constants in `B_dR⁺` is owned by PadicPeriodRings §3.1 and cited by VectorBundlesAndIsocrystalsPartII §0.8 and by this roadmap; continuous equivariant period Hom is owned by VectorBundlesAndIsocrystalsPartII §0.9 and cited here; nothing has two owners.

Source independence: changed passages only; 2 passages (the `*Needs:*` line of §5.1 and the Layer 5 Dependencies paragraph) compared with 1 source (CN25, at lines 492–515 and 2746–2755), none shared; largest share CN25, as in the earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (2025), with its recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology; the changed lines cite Colmez's density of algebraic numbers in `B_dR⁺`, which CN25 Proposition 2.13(ii) uses. Rests on the README and CN25.

## Not verifiable

- The proof of density itself (Colmez, cited by CN25 Proposition 2.13(ii) as its reference [12]) was not opened: the change cites a roadmap section for it, and that section's sources belong to the review of PadicPeriodRings.

## Source issues

- **Misprint** in CN25 at the proof of the Ext computation preceding Remark 2.11, p. 11: the source says the generalized-invariant space W₍₁₎ is nonzero for j between 0 and j−1; it should be for j between 0 and k−1, as its next clause (zero for j≥k) shows; affects nothing.

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: both citations of PadicPeriodRings in this README point to §3.1, which states the density theorem cited.
- The change also moves ownership of the density theorem from VectorBundlesAndIsocrystalsPartII §0.8 (stated and proved there on `main`) to PadicPeriodRings §3.1; §0.8 keeps its id and heading as a pointer. This is more than a renumbering; it lies in those two folders.
