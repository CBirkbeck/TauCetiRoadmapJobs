# Review of CstConjectureForDaggerVarieties (pull request #4656 at 717af26)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `4c02328`. The one change rewrites a sentence of the supplier contract for PadicPeriodRings so that "§5.1" is said to be this roadmap's own section; it repairs the format note of the previous review, changes no statement, and the supply remains downward. Accepted; no finding, no small correction, one format note on text the change did not touch. Two decisions of the human reviewers were applied; nothing else is left for a human to decide.

## N01 — Source locators that give a line of a text extraction cannot be followed by a reader

57 locators in the README have the form "CN25 line 764" or "CN25 lines 2829–2835" (for example in the contracts beside the changed sentence, README lines 998 and 1006). These numbers refer to no published or arXiv version. Each already stands beside a proposition, remark or page number, so the line numbers could simply be dropped.

## Previous findings

The previous report had no finding (no R-numbered remark). Its one other remark:

- N01 — repaired: the contract now reads "This roadmap’s §5.1 uses this through VectorBundlesAndIsocrystalsPartII §0.9", so it can no longer be read as PadicPeriodRings §5.1 (crystalline carriers).

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Changed contract sentence: this roadmap's §5.1 uses the density of PadicPeriodRings §3.1 through VectorBundlesAndIsocrystalsPartII §0.9 | §5.1 `*Needs:*` line names §0.9 and not PadicPeriodRings; §0.9 `*Needs:*` line at head names PadicPeriodRings §3.1. PadicPeriodRings §5.1 is "Crystalline carriers", a different subject. | The sentence is true at head and now unambiguous. |
| PadicPeriodRings §3.1, density of `ι(K̄)` in `B_dR⁺` (cited by the changed sentence) | Mod `J=ker θ`: image is `K̄⊂C_K`, dense. With `K` for `K̄`: `K` is closed and proper in `C_K`, so density fails; the algebraic closure is essential. | §3.1 at head states it for general `K` (PadicPeriodRings README line 431); contract agrees in generality. |
| Contract locator CN25 Proposition 2.13(ii), p. 11 | CN25 line 493: (ii) is density of `K̄` in `B_dR⁺`; line 489: `K` arbitrary in that subsection; printed page 11 from the running head, line 476. | Locator and hypothesis correct. |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `4c02328`.

- Source locators checked against the text: 1 (CN25 Proposition 2.13(ii), p. 11). No target of the seeded sample falls in the changed sentence.
- Cross-roadmap citations resolved at this head: 3 (PadicPeriodRings §3.1; VectorBundlesAndIsocrystalsPartII §0.9; this roadmap's §5.1, README line 813). Both suppliers are on `main` and earlier in the merge order.
- Record: against the merge base, one heading added (`### From TauCetiRoadmap.PadicPeriodRings`), none removed; no layer, item or Lean declaration removed, added or renamed. Since `4c02328` no heading changed.
- Dependency check: `depcheck: 49 roadmaps, 194 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file is unchanged and has no declaration, so the signature, padding and library-match probes have no case.
- File changed outside the folder since `4c02328`: `TauCetiRoadmap/PadicPeriodRings/README.md` (§3.1 sources gain page numbers for Colmez's Proposition 3.6 and Theorem 3.1(iii) and a citation of CN25 Proposition 2.13(ii), p. 11; a reference entry for CN25). It is one of the pull request's own folders; the CN25 locator it adds agrees with the one in this roadmap's contract.
- Description against the head, for this folder: "CstConjectureForDaggerVarieties §5.1 uses density through the period-Hom theorem in VectorBundlesAndIsocrystalsPartII §0.9" and "The supplier audit added explicit PadicPeriodRings contracts to … CstConjectureForDaggerVarieties" both hold; nothing contradicted, nothing unstated.
- Other open pull requests changing this pull request's files (#4628, #4629): no conflict in this folder; the description states the rebase order for #4629.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals, PadicPeriodRings (as in the previous review; the change touches no ownership); density of algebraic constants in `B_dR⁺` is owned by PadicPeriodRings §3.1 and cited here; continuous equivariant period Hom is owned by VectorBundlesAndIsocrystalsPartII §0.9 and cited here; nothing has two owners.

Source independence: changed passages only; 1 passage (the rewritten contract sentence) compared with 1 source (CN25, at lines 489–495), none shared; largest share CN25, as in the earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (2025), with its recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology; the changed lines cite Colmez's density of algebraic numbers in `B_dR⁺`, which CN25 Proposition 2.13(ii) uses. Rests on the README and CN25.

## Not verifiable

- The page numbers the pull request adds in PadicPeriodRings §3.1 for Colmez, *Une construction de B_dR⁺* (Proposition 3.6, p. 119; Theorem 3.1(iii), p. 117) and the journal pages of CN25 were not opened: they are in the PadicPeriodRings folder, whose own review covers them, and this roadmap does not cite them.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: the one citation of PadicPeriodRings in this README (the contract, line 1002) points to §3.1, which states the density theorem cited.
- The decision moving VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1 was applied: this roadmap reaches the density theorem only through §0.9, whose `*Needs:*` line cites §3.1; §3.1 at head now also carries the page of Colmez's Theorem 3.1(iii) and the CN25 locator.
