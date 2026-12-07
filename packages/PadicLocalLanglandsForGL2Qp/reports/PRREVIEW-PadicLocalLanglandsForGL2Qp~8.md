# Review of PadicLocalLanglandsForGL2Qp (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `ffd6ddd`. The change repoints four citations of PadicPeriodRings (in §0.2, its `*Needs:*` line, the scope paragraph and the supplier contract) to the sections that roadmap has at this head; each new section was opened and supplies what the citing sentence says, the normalisations agree on both sides, and §0.2's Brinon–Conrad locators were read in the text. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review (accepted) had one finding, R01, already recorded as repaired; it concerned a pull-request description, not this folder's text. Nothing remains open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 cites PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 for carriers, functors, predicates | Each cited section opened at this head | 3.1–3.3: `B_dR⁺`, `B_dR`, `t`; 5.1, 5.5: `B_cris`, `B_st`; 6.1: `D_cris, D_st, D_dR`; 7.3: crystalline, semistable, de Rham predicates | All four objects named are supplied where cited | none |
| §0.2 `*Needs:*` and scope paragraph: §§1.1–1.9 replace the base's §§1.1–1.5 | Base headings 1.1–1.5 against head headings | Base 1.1–1.4 (action, Ax–Sen–Tate, traces, Tate cohomology) = head 1.1–1.9; base 1.5 (de Rham rings) = head 3.1–3.3; base 4.1–4.3 = head 5, 6, 7 | Same content cited, none dropped | none |
| §0.2 weak admissibility, `t_H(D)=t_N(D)`, `t_H(D')≤t_N(D')` | Rank 0; rank 1 unit; `χ`; `φ=1` with jump 1 | Zero: 0=0. Unit: 0=0. `χ`: `t_N=−1`, `t_H=−1`. Last: `t_N=0`, `t_H=1`, fails | Agrees with BC09 Definition 8.2.1 and the Checks of §0.2 | none |
| §0.2 Check on `χ` against the supplier's convention | `ℚ_p(1)` in §0.2 and in PadicPeriodRings §§7.3–7.4 | Both: period `t⁻¹`, `φ=p⁻¹`, filtration jump `−1` | Same covariant convention on both sides | none |
| §0.2 relation `Nφ=pφN` against supplier §5.5 | The generator `u` of `B_st` | `N_p(φu)=N_p(pu)=−p`; `pφ(N_p u)=pφ(−1)=−p` | Equal; `φ(u)=u` would give `−1≠−p` | none |
| §0.2 Check `N_p=N_K/2` for `e_K=2` | Supplier §5.5: `N=eN_p`, `e=ord_K(p)` | `e=2`: `N_K=2N_p`; after a ramified quadratic extension `e=4`, `N_K` doubles, `N_p` unchanged | Agrees with the supplier's normalisation | none |
| §0.2 `D_st` fully faithful onto weakly admissible objects (seeded sample) | BC09 Proposition 9.2.14, Theorem 9.3.4, Remark 11.3.4 read | Full faithfulness (BC09 line 6160); semistable gives weakly admissible (line 6227); weakly admissible gives admissible (line 7840) | Source supports the statement as written | none |

- Source locators checked against the text: 6 (BC09 §§8.1, 8.2, 8.3, Proposition 9.2.14, Theorem 9.3.4, Remark 11.3.4), all found where cited. Of the seeded sample only §0.2 lies in changed or affected text; the other fourteen targets are untouched and unaffected.
- Cross-roadmap citations resolved: the 4 changed citations, 18 sections of PadicPeriodRings opened at this head (1.1–1.9 by heading; 3.1–3.3, 5.1, 5.5, 5.6, 6.1–6.3, 7.1–7.4 in full). No other line of the README names that roadmap.
- Record: the README has 147 headings at the merge base and 147 at the head; no layer or item removed, renumbered or retitled. `Suggested.lean` is unchanged.
- Library declarations: none opened anew; no Lean declaration changed, and the four in `Suggested.lean` keep the signatures the previous review compared.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 107 and 146), nothing else.
- Pull request's text: the title and description concern PadicPeriodRings and say that affected citations across the roadmaps are updated, which is all this folder's change is; the sentence that the filtered `(φ,N)`-module carrier remains supplied by §0.2 here agrees with the head. Every file changed outside this folder lies in a folder that has its own review.
- Downstream use: not rerun (a review of a change; no statement changed).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, ModpRepresentationsOfGL2OverLocalFields; nothing shared. The filtered `(φ,N)`-module carrier and weak admissibility stay owned by §0.2 here: PadicLocalLanglandsForGL2QpPartII and PadicHodgeTheory cite it, and PadicPeriodRings at this head states the boundary and does not own it.

Source independence: changed passages only; 4 changed passages compared with 1 source (BC09), none shared: the changed words are section numbers of another roadmap. Largest share COLMEZ10, 32 of 139 reference links, as in the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap builds Colmez's p-adic local Langlands correspondence for `GL₂(ℚ_p)` (Colmez 2010), with Berger–Breuil's unitary completions, Paškūnas's blocks and Breuil–Mézard results (2016) and Kisin's multiplicity inequality; these feed completed-cohomology local–global compatibility. Rests on the README's summary and reference list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
