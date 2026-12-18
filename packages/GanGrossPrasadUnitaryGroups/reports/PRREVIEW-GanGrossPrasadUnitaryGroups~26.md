# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: the folder is as the previous review read it, and this round read the pull request's title and full description against the head. Every sentence of the description about this roadmap holds at this head, and the earlier small correction (the sentence on a pull request closed unmerged) is repaired. No finding, no small correction, no format note. The two earlier questions for the author stand, and one point is left for the human reviewers.

## Questions for the author

- In the third comparison of §3.8 the equal-rank criterion is written with conj((ψ₀)_C), while the signature formula of the same section has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.
- The question of an earlier review on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change.

## Previous findings

- C01 — repaired: the description no longer mentions the pull request that was closed without merging; its list of other pull requests changing this roadmap names only the open one that marks the core roadmaps, which merges cleanly with this head.

The previous review had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7a, the tail bound `∫_(|h|>T) Ξ_G Ξ_H dh ≤ I_η T^(−η)` (the new unit the description lists and the consumer cites) | general H; H trivial; H compact with `|h| ≤ C`; T=1 | on `|h|>T`: `1 ≤ |h|^η T^(−η)`, so tail ≤ `T^(−η) I_η`; trivial H: `|h|=1`, tail 0 ≤ 1; compact: tail 0 for T>C; T=1: tail ≤ I_η | follows from the weighted integral as stated | none |
| Description: "all 34 contracts become citations and the roadmap declares no supplier gap" | gap labels in the README at the merge base and at head | 34 distinct labels and 34 "must provide" contracts at `5cf9e1b`; 0 gap tokens and 0 such contracts at head | true | none |
| Description: "new units of nine suppliers … AdelicAlgebraicGroups §2.9 among them" | ids of the description's list of new units against the supplier contracts at head | cited: AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII, EndoscopicTransferAndUnitaryTraceComparison, MetaplecticAutomorphicForms, ReductiveGroupsPartII, SmoothRepresentationsOfLocalGroups: 9 | true | none |
| Description: the sections on main and the new suppliers it names | supplier-contract headings at merge base and head; the ids in the README | four headings added (SmoothRepresentationsOfLocalGroupsPartII, AutomorphicSpectralTheoryPartII, ArtinRepresentations, NonordinaryCMSpecialValues), all named; §§0.5, 0.11, 2.15a, 3.1, 3.3–3.4, 3.8–3.10, 4.3, 5.3, 5.8, Artin §§2.4, 6.3 and §1.3 in the contracts and §3.1 | true | none |
| Description: the closing sentence of §2.7 | README line 410 at merge base and head | base: "the unitary portion of the microlocal G8 obligation"; head: "the unitary Ξ-integrability used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups"; "G8" occurs 0 times in that roadmap's README | true | none |
| Description: "51 README files and fifteen Lean files"; new units "§2.7a, §3.11a" | files changed against the merge base; headings added in the folder | 51 `README.md`, 15 `Suggested.lean`, in 51 roadmap folders, none elsewhere; §2.7a and §3.11a are the two unit headings added | true | none |

The rows for the other statements stand as in the previous review, of `07d4593`: the diff changes no statement of the README and no Lean declaration.

No changed section cites another roadmap (the folder did not change), so there is no new row for the table of supplier citations; those of the earlier reviews stand.

- Source locators checked against the text: 0 new; the diff changes no locator and no passage of the seeded sample.
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: the README's citations found nowhere: none. The consumer QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (unchanged since `07d4593`) cites this roadmap's §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a and 6.2, all headings at this head, and TwistedAutomorphicDescents §1.4 (a heading on main) for the orthogonal multiplicity bound, as the description says.
- Pull request text: the title and the whole description read against the head; every passage naming this roadmap (the §2.7 sentence, the paragraph on its 34 contracts, the consumer's paragraph, the list of new units, the note on source locators of §§2.7a and 3.11a, the first citation of SmoothRepresentationsOfLocalGroupsPartII, the note on §§SR.5.5–SR.5.6, the file count) agrees with it.
- Automatic checks: the worker's run at this head passed all of them; rerun here, every count is 0 except the changes outside the folder, which are the fifty other roadmap folders of this pull request and nothing else; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 43 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base (`5cf9e1b`) no layer or item is removed or retitled; six headings added, none removed; no Lean declaration removed, added or restated.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The pull request marking core roadmaps merges cleanly with this one; no cited id is dropped and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11 are each added by another open pull request too: the second to merge renumbers its addition and its citations.

- Downstream use: not rerun (incremental re-review); the export of §7.4 is untouched.

Source independence: changed passages only; the diff adds no passage to the README or to `Suggested.lean` (0 passages compared, 0 sources). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the first question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.
- The description's totals over the whole pull request (187 declarations, 106 new units, 29 consumer roadmaps) were not recounted: only the passages about this roadmap and the file count were checked.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
