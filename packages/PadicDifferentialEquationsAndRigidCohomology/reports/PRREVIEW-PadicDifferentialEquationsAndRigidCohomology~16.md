# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `a7a9df2`. The two remaining citations of PadicPeriodRings, in "Scope and ownership" and under "Exact supplier contracts", now give §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, which is where the supplier has the period rings and the functors `D_cris`, `D_st`, `D_dR` at this head; the earlier finding is repaired and no finding remains. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: scope now reads "PadicPeriodRings (period rings and the functors `D_cris, D_st, D_dR`, §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4)"; the supplier contract opens "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4: topological period carriers, invariant functors".
- C01 — repaired: the description's sentence on consumer repairs ("Consumer repairs cover the reviewed Needs lists, dependency summaries, supplier tables, bare prose and backtick-qualified citations") now holds for this folder; all four citations of PadicPeriodRings use the new numbering.

## Verified sound

| Statement or changed passage | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| "Scope and ownership", PadicPeriodRings citation (changed, line 14184) | Each named object against the supplier's headings at this head | `B_dR`: §§3.1–3.3; `B_cris`, `B_st`, topologies: §§5.1–5.6; `D_cris`, `D_st`, `D_dR` as tensor invariants: §6.1; fixed fields, predicates: §§7.1–7.4 | All 16 sections exist with these subjects; none |
| Supplier contract, **PadicPeriodRings** (changed, line 14617) | "topological period carriers, invariant functors and their structure maps" against supplier §§5.6, 6.1–6.3 | §5.6 "Period topologies and base-change compatibility"; §6.1 defines the three functors and the maps `α_{B,V}`; §6.3 topological coefficients | Agrees; none |
| RD.7.21, hypothesis bullet and *Needs:* (cited by the changed text) | The four citations of the supplier in this README compared with one another | Lines 13823, 13834, 14184, 14617 all give §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; no "§§4.1–4.3" of this supplier remains (supplier §§4.1–4.3 = divided-power envelope) | Consistent; none |
| RD.7.21, base fields against the supplier's generality | `K = ℚ_p`, `L = ℚ_p(√−p)` | Supplier §§5.1, 6.1: any complete discretely valued `K` with perfect residue field; scalars `K₀` for `D_cris`, `D_st`, `K` for `D_dR`; `L₀ = ℚ_p` | Covered; none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Record: 8 layers at the merge base, 8 at the head; 0 headings and 0 Lean declarations removed, retitled or added; the folder's whole change against the base is 9 lines of section numbers in four citations.
- Cross-roadmap citations resolved: the 16 PadicPeriodRings sections of the list, at this head (all headings; text of §§5.1, 6.1–6.3 read); PadicPeriodRings precedes this roadmap in the merge order.
- Source locators: the diff changes none and the seeded sample falls in no changed passage; 0 checked.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, 0 errors, no other message; the file is unchanged since `a7a9df2`.
- Automatic checks: all passed at this head. Dependency check: "depcheck: 45 roadmaps, 212 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Changes outside the folder: all lie in the other roadmap folders this pull request revises, each with its own review; none elsewhere.
- Other open pull requests conflict with this one only in other folders' files; the overlap data lists no dropped id and no id defined only by an open revision.
- The pull request's text: title and description read against this head; they describe the supplier's reorganisation and the consumer citation repairs, which is all this folder's change is; no sentence contradicted.

Overlap check: read PadicPeriodRings (headings and Layers 5–6 at this head), PadicHodgeTheory, CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomologyPartII; the period rings and the functors `D_cris`, `D_st`, `D_dR` are owned by PadicPeriodRings (Layers 3, 5–7) and only cited here; nothing else shared by the change.

Source independence: changed passages only; 2 changed passages (section numbers in one scope sentence and one supplier-contract bullet) compared with 0 sources, no prose added; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy 2001, finiteness 2002, p-adic Weil II 2002); the target RD.7.21, whose citations changed, is Proposition 5.23 of Fresán–Sabbah–Yu, Hodge theory of Kloosterman connections, on the p-adic realisation of Kloosterman moments. Rests on the README and its source list.

## Not verifiable

- Fresán–Sabbah–Yu, Proposition 5.23, and Mieda's theorems, cited by RD.7.21: not among the texts held for this roadmap; the change alters no locator into them, so they were not fetched.
- The description's statements about its own validation runs and AI assistance: provenance, not checkable from the head.

## Source issues

- none

## For the human reviewers

- none
