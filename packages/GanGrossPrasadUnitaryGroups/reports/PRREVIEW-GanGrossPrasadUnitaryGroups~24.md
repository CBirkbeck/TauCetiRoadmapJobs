# Review of GanGrossPrasadUnitaryGroups (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 14 changed lines: the README now cites the unitary principal series of GL_k as SmoothRepresentationsOfLocalGroups §SR.5.5 and the mirabolic restriction of cuspidal representations as §SR.5.6, and both sections exist under those ids at this head and state what §3.10 and §2.4 use. No finding. One small correction: the pull request's description still lists the two units under their former ids. The two earlier questions for the author stand, and one point is left for the human reviewers.

## C01 — The description still gives the two new units of SmoothRepresentationsOfLocalGroups their former ids

A reader who follows the description's list of new units to the supplier lands on the wrong section: the line "SmoothRepresentationsOfLocalGroups: §SR.3.5, §SR.4.6, §SR.5.4, §SR.5.5" no longer matches the head, where §SR.5.4 is "Inertial types and their K-types" (already on main), and the units this pull request adds are §SR.5.5 (unitary principal series of GL_k) and §SR.5.6 (restriction of cuspidal representations to the mirabolic subgroup). The sentence "#5277 also edits SmoothRepresentationsOfLocalGroups (CEGGPS; a §SR.5.4): the second to merge keeps all entries and renumbers its §SR.5.4" describes an order that is now settled: that pull request is on main and main is merged into this branch.

The list line would read "SmoothRepresentationsOfLocalGroups: §SR.3.5, §SR.4.6, §SR.5.5, §SR.5.6", and the sentence "#5277, on main, added SmoothRepresentationsOfLocalGroups §SR.5.4; main is merged in, and the two units added here are §§SR.5.5 and SR.5.6, which GanGrossPrasadUnitaryGroups §§3.10 and 2.4 cite."

## Questions for the author

- In the third comparison of §3.8 the equal-rank criterion is written with conj((ψ₀)_C), while the signature formula of the same section has ψ_C. Is the conjugation there intended (xue-real Proposition 3.6, p. 1019)? The extraction of xue-real loses overbars, so the character in that proposition could not be read. The passage is untouched by this pull request.
- The question of an earlier review on the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) stands as asked; §3.11a did not change.

## Previous findings

- none: the previous review, of `05a3627`, had no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.10 with its contract "Consume §SR.5.5" (pairwise distinct case, ordinary coinvariants against the twisted torus action) | k=1; k=2 with χ₁≠χ₂; k=2 with χ₁=χ₂ | k=1: π_U=χ₁, 1!=1. k=2 distinct: characters δ_B^(1/2)χ, δ_B^(1/2)wχ, two distinct, sum of 2!=2 lines. χ₁=χ₂: Hom_T(r_Bπ,χ) a line, so nonsplit | Supplier §SR.5.5 states k!, δ_B^(1/2)·wχ, Whittaker line; equal characters excluded from splitting, as the README says | none |
| §2.4 with its contract "Consume §SR.5.6" (τ cuspidal on GL_k(K), K nonarchimedean of characteristic zero, k≥1) | k=1; k=2; a non-cuspidal τ on GL₂ | k=1: P₁ trivial, c-Ind=ℂ, τ a character. k=2: c-Ind is C_c^∞(F^×). Irreducible principal series: first derivative of dimension 2, codimension 2 in the Kirillov model | Supplier §SR.5.6 states the same hypotheses and conclusion; cuspidality needed | none |
| Description: "51 README files and thirteen Lean files" | files changed against the merge base | 51 `README.md`, 13 `Suggested.lean`, in 51 roadmap folders, none elsewhere | True | none |
| Description: list of new units of SmoothRepresentationsOfLocalGroups | headings that supplier gains against the merge base | SR.3.5, SR.4.6, SR.5.5, SR.5.6; description has SR.5.4, SR.5.5 for the last two | Out of date | C01 |

The rows for the other statements stand as in the previous review, of `05a3627`: the diff changes no statement, only the ids of two supplier citations.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 (route and *Needs:*) | SmoothRepresentationsOfLocalGroups §SR.5.6 | yes, heading "SR.5.6 Restriction of cuspidal representations of GL_n to the mirabolic subgroup" | yes: τ restricted to the mirabolic is the unnormalised compact induction of a nondegenerate character; τ generic | changed from §SR.5.5 |
| §2.4 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.0.4, §SR.2.2 | yes | yes (smooth dual; Jacquet functors and parabolic induction) | unchanged items |
| §2.4 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.3.5 | yes, "Auxiliary cuspidal data for classical groups" | yes | unchanged item |
| Layer 2 Dependencies | SmoothRepresentationsOfLocalGroups §SR.5.6 | yes | yes | copies the item of §2.4 |
| §3.10 *Needs:* | SmoothRepresentationsOfLocalGroups §SR.5.5 | yes, heading "SR.5.5 Unitary principal series of GL_k" | yes: irreducible, unitary, tempered, generic; coinvariants of dimension k!; Whittaker line | changed from §SR.5.4 |
| §3.10 *Needs:* | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes, "The enhanced tempered local correspondence for pure inner forms of unitary groups" | yes | unchanged item |
| §3.10 *Needs:* | AutomorphicLFunctionsAndLocalFactors AL.3.3.11, AL.3.1.1, AL.3.1.2, AL.R.1 | yes, all four headings | yes, as in the previous review | unchanged items |
| §3.10 *Needs:* | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | unchanged items |
| Layer 3 Dependencies | SmoothRepresentationsOfLocalGroups §SR.5.5 | yes | yes | copies the item of §3.10 |
| Exact supplier contracts, two "Consume" paragraphs | SmoothRepresentationsOfLocalGroups §SR.5.6, §SR.5.5 | yes | yes; hypotheses (characteristic zero; finite extension of ℚₚ) equal the supplier's | ids changed, text unchanged |

- Source locators checked against the text: 0 new; the diff changes no locator, and the seeded sample falls in no changed passage (§2.4 and §3.10 change only a supplier id).
- Library declarations opened: 0; `Suggested.lean` declares nothing and did not change.
- Cross-roadmap citations resolved at this head: 7 occurrences of §SR.5.5/§SR.5.6 in the README (lines 326, 332, 438, 762, 828, 1509, 1511), none of §SR.5.4 left; the supplier's own consumer sentence names this roadmap's §3.10 for SR.5.5 and §2.4 for SR.5.6; the unchanged items of the two *Needs:* lines resolved as in the table.
- Pull request text: title and description read against the head; the paragraph on this roadmap and the file count agree with it; the list of new supplier units does not (C01).
- Automatic checks: the worker's run at this head passed all of them; the bare `import Mathlib` is a note about form only. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 39 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Revision record: against the merge base no layer or item is removed or retitled; six headings added, as before; no layer added, removed or reordered since `05a3627`. Outside the fifty-one roadmap folders of this pull request, nothing changes against the base.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. The pull request that renames "moment map" conflicts on this README's downstream-consumers entry, and the description states the order; the one marking core roadmaps merges cleanly; no cited id is dropped. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 is added by another open pull request too: the second to merge renumbers its addition and its citations. The double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 reported last time is resolved by this change.

- Downstream use: not rerun (incremental re-review); the export of §7.4 is untouched.

Source independence: changed passages only; 7 changed lines compared with 1 source (ggp §15, the only source they cite), none shared: the change replaces section ids and no wording; largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read there (the first question above).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.
- The sources of the supplier sections §SR.5.5 and §SR.5.6 ([BZ77], [EH]) were not reopened: those sections belong to the supplier's folder, which has a review of its own.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
