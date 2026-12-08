# Review of PadicLocalLanglandsForGL2Qp (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `a7a9df2` (0 lines), so the round checked the pull request's title and description against this head and re-resolved the four PadicPeriodRings citations, whose supplier changed in the meantime. The cited sections still state what §0.2 and the supplier contract take from them, with the same normalisations, and the description's account of this folder's change agrees with the head. No finding, no small correction and no format note; one decision of the human reviewers was applied.

## Previous findings

- The previous report (accepted, of `a7a9df2`) carried no open finding: its one earlier point, R01, concerned a pull-request description and was already recorded as repaired. Nothing to carry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 relation `Nφ=pφN` against PadicPeriodRings §5.5 as it now reads | Generator `u` of `B_st`, `N_p(u)=−1`, `φ(u)=pu` | `N_p(φu)=N_p(pu)=−p`; `pφ(N_p u)=pφ(−1)=−p` | Equal; the wrong model `φ(u)=u` gives `−1≠−p` | none |
| §0.2 weak admissibility on `ℚ_p(1)` against the supplier's Check in §7.3 | Covariant `D_cris(ℚ_p(1))`, and the contravariant one | Covariant: generator `t⁻¹`, `φ=p⁻¹`, so `t_N=−1`; jump `−1`, so `t_H=−1`. Contravariant: `+1=+1` | `t_H=t_N` in both; conventions agree with Conventions line of the supplier | none |
| §0.2 `N_p` against `N=eN_p` (supplier §5.5) | `e=1`, `e=2` | `e=1`: `N=N_p`; `e=2`: `N_K=2N_p`, so `N_p=N_K/2` | Agrees with the README's Check | none |
| The four citations `§§1.1–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4` | Supplier headings at this head; its heading changes since `a7a9df2` | 42 sections in Layers 0–7 (6+9+8+3+3+6+3+4); since `a7a9df2` three headings reworded (1.3, 1.4, 7.3), none renumbered | Every cited number exists with the cited subject: `B_dR` 3.1–3.3, `B_cris` 5.1, `B_st` 5.5, topologies 3.2 and 5.6, functors 6.1, predicates 7.3 | none |
| Description's migration table against this folder's change | Old `§§1.1–1.5`, old `§§4.1–4.3` | Table gives 1.1, 1.2, 1.3–1.6, 1.7–1.9, 3.1–3.3 = `1.1–1.9, 3.1–3.3`; and 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | Identical to the four replaced citations in the README | none |

The rows for all other statements stand as in the previous review, of `a7a9df2`: no statement of the folder changed.

- Pull request's text, sentences checked against the head: 14. Among them: eight layers and 42 sections (counted); merge base `e13c39f` (computed); Lean changes are comments only (5 `Suggested.lean` files in the pull request, every changed line read, all inside docstrings or module comments); the filtered `(φ,N)`-module carrier and Colmez–Fontaine equivalence stay with §0.2 here (the supplier's scope paragraph says so); the stable-period-line classification is in PadicPeriodRings §7.2 and imported by PadicHodgeTheory §3.1; the Colmez example of §5.6 with its §III.2, p. 24 locator; three links at revision `f98bd9c`; the quotient-presentation theorem in §4.1; the SelmerLengthBoundsAndLocalLifting attribution to §F.6. None contradicted. The description states the kind of change this folder receives (citation updates following the renumbering) and its table gives the exact translation.
- Cross-roadmap citations resolved: the 4 PadicPeriodRings citations, against 22 section headings of the supplier at this head; §§5.5, 6.1, 7.3 and the scope paragraph read in full, 3.1, 5.1, 5.6 at their openings.
- Record: folder identical to `a7a9df2`; against the merge base 8 lines (4 citations), no heading, layer or Lean declaration removed, added or retitled.
- Changes outside the folder: 48 files in 43 roadmap folders, all under `TauCetiRoadmap/` and all in folders that have their own review; nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 107 and 146), nothing else. The name `SmoothTorsion.finiteLength_of_finitelyGenerated_admissible` of README line 541 is declared there (line 146).
- Seeded sample: no sampled target lies in changed text (there is none); source locators were not re-read this round. Downstream use: not rerun (incremental; no statement changed).
- Overlaps: one other open pull request changes this folder (a pin bump); the two merge cleanly. No cited id dropped, none defined only by an open revision.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, ModpRepresentationsOfGL2OverLocalFields; nothing shared. The filtered `(φ,N)`-module carrier and weak admissibility stay owned by §0.2 here; PadicPeriodRings at this head states that neither it nor PadicHodgeTheory introduces a second such carrier.

Source independence: changed passages only; the folder has no changed passage since `a7a9df2`, so 0 passages compared with 0 sources this round; largest share COLMEZ10, 32 of 139 reference links, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds Colmez's p-adic local Langlands correspondence for `GL₂(ℚ_p)` (Colmez 2010), with Berger–Breuil's unitary completions, Paškūnas's blocks and Breuil–Mézard results (2016) and Kisin's multiplicity inequality; these feed completed-cohomology local–global compatibility. Rests on the README's summary and reference list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- The decision on the new PadicPeriodRings numbering was applied: this folder's four citations were checked to point, under the new numbers, to the sections that state what is cited; no remark was raised on the renumbering itself.
