# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of 41 changed lines: since the previous review the folder changed only by the merge of main, which brought the generated `PROGRESS.md` and `STATUS.md`; `README.md` and `Suggested.lean` are as they were, and every supplier and consumer citation still resolves at this head. No finding. The earlier small correction on the description is repaired; one new small correction: the description still plans a merge order with a pull request that has since been closed without merging. The two earlier questions for the author stand, and one point is left for the human reviewers.

## C01 — The description plans a merge order with a pull request that was closed unmerged

A reader of the description is told of a conflict that no longer exists. The sentence "#4352 writes "momentum map" for "moment map" on three lines this one changes: … The heads conflict there; whichever merges second keeps both changes" describes an open pull request; that pull request was closed without merging on 2026-12-17, main does not carry its rewording, and this head merges into main without conflict. The line it names in this roadmap, the downstream-consumers entry for QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (README line 1445), keeps "moment-map geometry" on both sides.

The sentence would be dropped, or read: "#4352, which reworded "moment map" on three lines this pull request changes, was closed without merging; nothing is to be reconciled."

## Questions for the author

- In the third comparison of §3.8 the equal-rank criterion is written with conj((ψ₀)_C), while the signature formula of the same section has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.
- The question of an earlier review on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change.

## Previous findings

- C01 — repaired: the description's list now reads "SmoothRepresentationsOfLocalGroups: §SR.3.5, §SR.4.6, §SR.5.5, §SR.5.6", and its note says that §SR.5.4 is on main and that §§3.10 and 2.4 cite §SR.5.5 and §SR.5.6.

The previous review had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.3, simultaneous scaling of h_V, h_W by a ∈ F× (the statement the changed `STATUS.md` and `PROGRESS.md` text cites) | line vector e with h(e,e)=a₀; hyperbolic pair h(x,y)=1; c=1; c then d; c=−1 over ℝ | (c·h)(e,e)=c·a₀; (c·h)(x,c⁻¹y)=c·c⁻¹=1 since c is fixed by the involution; c=1: identity; y↦c⁻¹y then d⁻¹: (dc)⁻¹y; c=−1: ⟨a₀⟩→⟨−a₀⟩, signature (p,q)→(q,p), same unitary group | README §1.3 and the generated text agree: the two line signs are exchanged, identity and composition respected | none |
| §§2.4, 3.10 against SmoothRepresentationsOfLocalGroups §SR.5.6, §SR.5.5 after the merge of main | headings of the supplier at this head; occurrences in the README | SR.5.4 inertial types, SR.5.5 unitary principal series of GL_k, SR.5.6 mirabolic restriction; 7 occurrences of SR.5.5/SR.5.6 in the README, 0 of SR.5.4 | Citations resolve as in the previous review | none |
| Description: "51 README files and thirteen Lean files" | files changed against the merge base | 51 `README.md`, 13 `Suggested.lean`, in 51 roadmap folders, none elsewhere | True | none |
| Description: the sentence on #4352 | state of that pull request; "moment" in README line 1445 at head and on main; trial merge of this head into main | closed 2026-12-17, not merged; "moment-map geometry" on both sides; merge without conflict | Out of date | C01 |

The rows for the other statements stand as in the previous review, of `1fc8d0f`: the diff changes no statement of the README and no Lean declaration.

No changed section cites another roadmap (the README did not change), so there is no new row for the table of supplier citations; those of the previous review stand. Checked again because main was merged: none of the seventeen suppliers the README names lost a heading since `1fc8d0f`; SmoothRepresentationsOfLocalGroupsPartII gained a §4.10 and list lines, and this roadmap cites only its §3.

- Source locators checked against the text: 0 new; the diff changes no locator and no passage of the seeded sample (the README is unchanged since `1fc8d0f`).
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change. The pinned Tau Ceti (`f98bd9c`) has `RelevantPair.lean` and not the rescaling module that the generated status text links: that text describes the library at `c30a3a6`, is identical to main's, and is no part of this pull request's own change (against the merge base the folder changes in `README.md` alone).
- Cross-roadmap citations resolved at this head: the README's citations found nowhere: none; the consumer QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, repaired since the previous review, cites this roadmap's §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a and 6.2, all headings at this head.
- Pull request text: title and full description read against the head; the paragraph on this roadmap, the list of new units (§2.7a, §3.11a) and the file count agree with it; the sentence on #4352 does not (C01).
- Automatic checks: the worker's run at this head passed all of them; rerun here, every count is 0 except the changes outside the folder, which are the fifty other roadmap folders of this pull request and nothing else; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 40 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base (`5cf9e1b`, main's tip) no layer or item is removed or retitled; six headings added, as before; no layer added, removed or reordered since `1fc8d0f`.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The pull request marking core roadmaps merges cleanly with this one; no cited id is dropped and none is defined only by an open revision. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11 are each added by another open pull request too: the second to merge renumbers its addition and its citations (the description says so for the second).

- Downstream use: not rerun (incremental re-review); the export of §7.4 is untouched.

Source independence: changed passages only; the diff adds no passage to the README or to `Suggested.lean` (0 passages compared, 0 sources); the generated status text cites no source. Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the first question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.
- The journal venues of ggp, bp-unitary-tempered, bp-arch, harris, bplzz and bpcz: the manifest records their arXiv versions only, and the publishers' pages were not opened in this re-review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
