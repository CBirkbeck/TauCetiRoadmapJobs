# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5289 at 82c8fb4)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `463f53a` (0 lines), so this round read the pull request's title and description against this head. What they say of this roadmap is true (one new unit §5.7 ending Layer 5, one line of `Suggested.lean`, four tokens kept although their units now exist, `ext1-finite-length-into-compact-induction` not closed); the counts in the title and the opening bullets were recomputed and agree. Three small corrections, none blocking: one sentence of the description names a pull request that has merged, and the two points on untouched text from the previous review are carried. Nothing is left for a human to decide.

## C01 — The description gives "#4811 and #5277 edit those READMEs" as the reason for leaving requests for a later pass, but #4811 has merged

The paragraph after the table of declarations that are not closed reads: "Further requests against PadicHodgeTheory, and all but one against ModpRepresentationsOfGL2OverLocalFields, are left for a later pass: #4811 and #5277 edit those READMEs." #4811 merged into `main` on 2026-12-11, and this branch has merged that `main` since, so its changes to `TauCetiRoadmap/PadicHodgeTheory/README.md` are part of the base and no open pull request is named for that README any more. A reader takes from the sentence that two open pull requests still stand in the way.

For this roadmap the sentence holds as written: #5277 is open and edits this README (§4.2, §4.4, the Layer 4 Dependencies and the supplier contracts), and the next sentence, that §5.7 lies away from those lines, is true (the two changes share no hunk). A wording that would be right: "…are left for a later pass: #5277 edits the README of ModpRepresentationsOfGL2OverLocalFields, and #4811, which edited that of PadicHodgeTheory, has merged since."

## C02 — Untouched text: seven supplier gaps inherited from `main` remain declared (README §§1.1, 1.4, 1.6, 2.4–2.5, 4.2, 4.4 and the supplier contracts)

Carried from the previous review. The README still declares `barthel-livne-finite-codimension`, `barthel-livne-ordinary-classification`, `ordinary-irreducible-hecke-presentation`, `fixed-central-character-ext1-finite`, `ext1-finite-length-into-compact-induction`, `filtered-grade-equality` and `enveloping-auslander-regular` (36 occurrences, the same as on `main`), so a reader looking for who proves these statements finds contracts instead of sections.

At this head FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13 state four of them; the description says so and says why the tokens are kept. The repair, for a separate pull request: cite those four sections and drop their tokens and contracts. At its present head #5277 already replaces the other two that have a supplier section by citations of NoncommutativeAndEquivariantIwasawa §§0.16 and 0.17, and leaves the four above; the `Ext¹` finiteness into `I(σ)` for every `p` still needs a new section at the end of Layer 2 of PadicLocalLanglandsForGL2Qp, or a statement here.

## C03 — Untouched text: the last step of the route of §4.2 has no provider

Carried from the previous review. The route of §4.2 ends with "the change-of-rings spectral sequence" for a central regular sequence (line 1309), and its first Check uses "the commutative support formula" (line 1317); neither the *Needs* line nor a cited section provides `j_A(N) = j_{A/I}(N) + r` for a module killed by a central regular sequence of length `r`, or `j_S(N) = dim S − dim Supp N` over a polynomial ring. BHHMS23 uses both in the proof of Lemma 5.1.3, pp. 47–48. #5277 at its present head states both in §4.2 with that locator and adds SpectralSequencesAndConvergencePartII §4.4 to the *Needs* line; once it merges, this point is settled and nothing is asked of this pull request.

## Previous findings

- none: the previous report (of `463f53a`) had no finding. Its C01 and C02, on untouched text, are not repaired (the folder did not change) and stand as C02 and C03 above.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §5.7 (the unit this pull request adds; cited by the description), reduction formula, principal series | `f=1`, `p=7`, `s=w=1`, `ν=η`, `μ=(3,0)`; `μ−ν−η=(1,0)`, `1<2<6` so 1-deep | `ω−ν̄∈{−1,0}`; §3.2 second branch: `t_{(2,0)}(−1)=(0,−4)`, `t_{(2,0)}(0)=(2,0)`: `Sym⁴⊗det²`, `Sym²` | `Ind_B(x²⊗1)`: `Sym²`, `Sym^{p−1−2}⊗det²`; dims `3+5=8=p+1` | Agree; none |
| §5.7 Check 1 as printed | `p=17`, `μ=(6,0)` | `t_{(5,0)}(−1)=(0,−11)`: `Sym^{11}⊗det^{−11}=Sym^{11}⊗det⁵` (`−11≡5 mod 16`); `Sym⁵` | `6+12=18=p+1` | Agree; none |

The rows for the untouched statements stand as in the previous review, of `463f53a`. No section changed, so there is no changed supplier citation and the table of citations has no row.

- Pull request text, counts recomputed at this head: 35 new units over 12 suppliers (`11+6+3+3+2+1+2+1+1+3+1+1`); title's 41 = `32+2+2+5`; 17 rows of declarations not closed; 28 files changed, of which 24 READMEs and four `Suggested.lean` (this roadmap's in one line); six tokens kept with units written = four here (`gap:` counts equal those on `main`) and two in LocallyAnalyticRepresentationsOfLocalGroups (`barrelled-banach-steinhaus`, `compact-type-tensor`).
- Pull request text, this folder: against `main` the folder changes by 59 insertions and 1 deletion, one heading added (§5.7), no heading, layer or Lean declaration removed or restated; the description states the unit, its place, the one Lean line and the lists. States of the pull requests it names, read on GitHub: #5277, #4856, #3027 open; #4811 merged 2026-12-11.
- Cross-roadmap facts resolved at this head: 4 (FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §§4.12, 6.13 exist under those headings; LocalGaloisDeformationRingsPartII cites §5.7 in its §0.5, Dependencies and scope).
- Other open pull requests on this roadmap: #5277 changes this README in hunks disjoint from this pull request's (it conflicts with this pull request only in another folder's README); #5417 merges cleanly. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, #3027 and #4856: the second to merge renumbers its addition and its citations (the description says so).
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else. No Lean declaration changed, so no padding probe was due; the elaborated signatures are unchanged.
- Seeded sample: none of its targets lies in changed text (there is none); not re-read.

Overlap check: read ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRingsPartII as in the previous review (the folder and its scope are unchanged); the reduction of generic tame types of `GL₂(k_F)` has one owner, this roadmap's §5.7, which LocalGaloisDeformationRingsPartII §0.5 cites; nothing else shared.

Source independence: changed passages only; there are none (0 changed lines), so no passage was compared; largest share of the README's locators BHHMS23, as in the previous review; arrangement not compared, no layer added, removed or reordered.

Research link: §5.7 is the reduction formula for generic tame types of `GL₂(k_F)` that Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, Proposition 2.4.3) use for multi-type deformation rings and the Gelfand–Kirillov bound for mod `p` cohomology of Shimura curves, resting on Dotto–Le (DL21) and Le–Le Hung–Levin (LLHL19); from the README summary and BHHMS23 §§2.4, 4.1.

## Not verifiable

- The description beyond the point where the quoted text is cut (after the note "Statements that are targets resting on a cited source"): outside this check.
- "Citations in 13 consumer roadmaps" and the split "26 of the new units and 6 of statements that `main` already had": they concern the other folders of the pull request and were not recounted here.
- Diamond 2007, Propositions 1.1 and 1.3, and Herzig 2009, Appendix, Theorem 3.4 (as in the previous review): not among this roadmap's sources and not read.

## Source issues

- none

## For the human reviewers

- none
