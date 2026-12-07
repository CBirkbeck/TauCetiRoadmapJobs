# Review of RelativeFarguesFontaine (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 14 changed lines since `ffd6ddd`. The seven changed lines, all citations of PadicPeriodRings and PadicHodgeTheory, were resolved against those two roadmaps as this pull request renumbers them. One finding: the supplier contract still sends the reader to PadicPeriodRings §4.3 for the fundamental period sequence, which this pull request moves to §7.4. Two small corrections and one format note, none blocking; nothing is left for a human to decide beyond the standing licence note.

## R01 (P2) — The supplier contract cites PadicPeriodRings §4.3 for the fundamental period sequence, but at this head §4.3 is the completion of the divided-power envelope and the sequence is §7.4

An implementer who follows the contract lands in a section that states nothing about `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ → 0`, so the input has no owner where it is cited. In the PadicHodgeTheory/PadicPeriodRings paragraph of Exact supplier contracts (`TauCetiRoadmap/RelativeFarguesFontaine/README.md`, line 2694), a line this pull request edits, the text reads "§4.3 supplies the underlying fundamental period sequence". At the merge base PadicPeriodRings §4.3 was "Fixed fields, regularity and the fundamental period identity"; at this head §4.3 is "Completion and the integral logarithmic period" (it defines `A_cris(O_C)` and proves convergence of `log[ε]`), and the exact sequence is stated in §7.4, "The fundamental exact sequence". The other half of the same sentence was renumbered; this half was not.

Smallest change: replace "§4.3 supplies" by "§7.4 supplies" in that sentence.

## C01 — The seven renumbered citations add PadicPeriodRings §§5.1–5.6 to a de Rham input that §§3.1–3.3 supply alone

Each changed citation reads "PadicPeriodRings, §§3.1–3.3, 5.1–5.6 (geometric de Rham DVR)" (the dependency lines of Layers 4, 6 and 7, the Needs lines of §§6.15, 7.6 and 7.7, and the supplier contract). At this head §3.1 states the complete DVR, residue map and fraction field for every complete algebraically closed `C`, §3.2 the topology and §3.3 the filtration `Filⁱ = tⁱB_dR⁺`; §§5.1–5.6 are the crystalline, maximal and semistable rings and their topologies, and this README names none of `A_cris`, `B_cris`, `B_max`, `B_st`. The range makes three layers wait on rings they do not use. The same pull request maps the same old citation to "§§3.1–3.3" in PadicHodgeTheory §0.2. Citing "§§3.1–3.3" here would say what is consumed.

## C02 — The description says every consumer citation of PadicPeriodRings was updated; the one in R01 was not

The description states "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers. Supplier-contract prose and documentation-only citations were also updated." The §4.3 citation of R01 is supplier-contract prose that still carries the old number (it resolves to a section, but of another subject). Once R01 is repaired the sentence is true; no change to the description is needed beyond that.

## N01 — "PadicHodgeTheory §§0.2" cites one section with the plural sign

In the same paragraph (line 2694) the change turns "§0.2" into "§§0.2"; PadicHodgeTheory §0.2 is a single section. Restore "§0.2".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract: PadicPeriodRings §§3.1–3.3, 5.1–5.6 supply the geometric complete DVR, residue map, filtered fraction field | Head §§3.1, 3.2, 3.3, 5.1; `C = ℂ_p`, `ξ = [p♭] − p` | §3.1: DVR, residue `C`, any alg. closed `C`; `θ(ξ) = p − p = 0`; §3.3: `gr¹ ≃ C(1)`; §5.x: crystalline rings, 0 uses here | supplied by §§3.1–3.3; §§5.1–5.6 unused | C01 |
| Contract: PadicPeriodRings §4.3 supplies the fundamental period sequence | §4.3 and §7.4 at head; §4.3 at merge base | head §4.3: `A_cris` completion, `θ_cris(log[ε]) = 0`, no sequence; head §7.4: `0→ℚ_p→B_cris^{φ=1}→B_dR/Fil⁰→0`; base §4.3: fixed fields and fundamental identity | citation stale | R01 |
| Layer 4 Examples (cited by the changed dependency line): one geometric leg gives a DVR with residue `C♯` | one leg; two disjoint legs; quotient by `ξ^m`, `m = 2` | one leg: DVR, as §3.1; two legs: product of two DVRs, 2 maximal ideals; `B⁺/ξ²`: length 2, `ξ ≠ 0`, `ξ² = 0`, not a domain | agrees with §4.12 Checks | none |
| Contract: PadicHodgeTheory §0.2 supplies `bdRPlusAffinoid`, `filAffinoid` | heading at head | §0.2 "Tilt coordinates, the theta ideal and de Rham filtration" present; its own PadicPeriodRings citation now "§§3.1–3.3" | resolves; plural sign wrong | N01 |

- Cross-roadmap citations resolved at this head: 7 changed PadicPeriodRings citations, the unchanged §4.3 citation on the changed line, PadicHodgeTheory §§0.2, 5.5, 7.5, 7.6 (headings present; no heading added or removed in PadicHodgeTheory, VectorBundlesAndIsocrystals, AInfCohomology, DerivedDeRhamCohomology or CrystallineCohomology by this pull request).
- Record check: the folder's headings and Lean declarations are unchanged from the merge base (0 removed, 0 added, 8 layers kept); only `README.md` changed in the folder.
- Previous review (of an earlier pull request, head `068d2af`): no finding was open; its two repaired findings concerned that pull request's description and do not recur.
- Source locators checked: 0. No changed passage carries a source locator; the seeded sample (§§0.1, 0.16, 0.17, 0.18, 0.23, 1.1, 1.10, 1.14, 3.1, 4.12, 5.2, 6.5, 6.14, 7.0, 7.6) falls in no changed locator and was not rechecked.
- Library declarations opened: 0 (no changed line names one).
- Automatic checks at this head: all passed. Dependency check output: `depcheck: 52 roadmaps, 235 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean`: 14 `declaration uses sorry` warnings, nothing else; one import, `import Mathlib`; no `set_option`.
- Other open pull requests: #4628 and #4629 conflict with this one in other folders' files only; neither changes the PadicPeriodRings citations of this folder (both still carry the merge-base numbering), so no order is asked for here.
- Overlap check: the change adds no object or statement; the scopes of FarguesFontaineDiamonds, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals were not reread this round; nothing shared arises from the changed lines.
- Source independence: changed passages only; 7 passages compared with 0 sources (each is a cross-roadmap citation with no prose from a source), none shared; arrangement not compared (no layer added, removed or reordered); locator shares not recounted.
- Research link: the relative Fargues–Fontaine curve, its `B_dR⁺`-lattice modifications and Beauville–Laszlo gluing for vector and `G`-bundles, as used in Fargues–Scholze's geometrization and the Scholze–Weinstein Berkeley lectures; rests on the README's own citations (FS, SW, Kedlaya–Liu), not on a source read this round.

## Not verifiable

- The seeded sample's source locators: not opened this round, since no changed passage carries or alters one.
- The description's statements about tools run by the author (`check_roadmap_topics.py`, the structural reader) are outside the files of this review.

## Source issues

- none

## For the human reviewers

- **Licence.** Unchanged from the earlier report: the References cite author-hosted copies (Fargues–Scholze, Scholze–Weinstein and others); no source text was opened in this review of 14 changed citation lines.
