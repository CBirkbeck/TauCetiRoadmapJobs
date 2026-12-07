# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 4 changed lines since `ffd6ddd`. The two changed lines repoint RD.7.21's period-ring citation to PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, and that citation is right at this head; but two other citations of the same supplier in this README, in the scope section and in the supplier contract, still say §§4.1–4.3, which this pull request turns into the principal divided-power envelope, so changes are needed (one finding). There is one small correction, to the description, and no format note; nothing is left for a human to decide.

## R01 (P2) — The scope section and the supplier contract still cite PadicPeriodRings §§4.1–4.3 for the period rings and functors, which this pull request moves to Layers 3 and 5–7

A reader who follows the supplier contract to learn what RD.7.21 assumes of PadicPeriodRings lands on sections that contain neither `B_cris`, `B_st`, `B_dR` nor any invariant functor, and the README now gives two different section lists for the same dependency.

Two passages of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md` are unchanged from `main`: in "Scope and ownership", "PadicPeriodRings (period rings and the functors `D_cris, D_st, D_dR`, §§4.1–4.3)" (lines 14184–14185), and under "Exact supplier contracts", **PadicPeriodRings**, "§§4.1–4.3: topological period carriers, invariant functors and their structure maps; used in RD.7.21" (line 14617). At this head `TauCetiRoadmap/PadicPeriodRings/README.md` has, as §§4.1–4.3, "The principal algebraic divided-power envelope", "The universal property and independence of presentation" and "Completion and the integral logarithmic period" (Layer 4). The de Rham rings are §§3.1–3.3, the crystalline and semistable rings and their topologies §§5.1–5.6, the functors `D_cris`, `D_st`, `D_dR` §§6.1–6.3, and fixed fields, regularity and the comparison-map predicates §§7.1–7.4: exactly the list the changed lines of RD.7.21 (lines 13823 and 13834) now give.

The smallest change: replace "§§4.1–4.3" by "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" in both passages (three lines of text), as was done in RD.7.21.

## C01 — The description says every consumer citation and the supplier-contract prose were updated; in this folder two were not

The description states: "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers. Supplier-contract prose and documentation-only citations were also updated." For this roadmap the head shows otherwise: the citation in "Scope and ownership" and the entry under "Exact supplier contracts" keep the former numbering (R01). The old numbers still resolve to headings, which is presumably why a check by resolution passed; they resolve to another subject. Once R01 is repaired the sentence is true as written; until then it should say that the prose citations of this roadmap were not all updated.

## Verified sound

| Statement or changed target | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| RD.7.21 hypotheses and *Needs:* PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 (changed) | Each object of the statement against the supplier's headings at this head | `B_dR`, `t`: §§3.1–3.3; `B_cris`, `B_st`, `φ`, `N_p`, topologies: §§5.1, 5.5, 5.6; `D_cris`, `D_st`, `D_dR` = tensor invariants: §6.1; fixed fields, predicates: §§7.1–7.3 | All 16 cited sections exist with these subjects; none |
| RD.7.21, dimension `⌊(k−1)/2⌋ − δ_{4ℤ}(k)` (statement the change cites) | k = 2, 3, 4, 5, 8 | k=2: 0−0=0; k=3: 1; k=4: 1−1=0; k=5: 2; k=8: 3−1=2; the Checks say 0, 1, 0, 2, 2 | Agrees; none |
| RD.7.21, twist convention against the supplier | `ℚ_p(1)` | Supplier §7.3: `D_cris(ℚ_p(1))` spanned by `t⁻¹`, `φ = p⁻¹σ`, so twist by `(−1)` raises weight by 2; README: weight `k−1` to `k+1` after `(−1)` | Agrees; none |
| RD.7.21 (2), scalar fields | `L = ℚ_p(√−p)`, `K = ℚ_p(ϖ)`, `ϖ^{p−1} = −p` | `L₀ = ℚ_p`, so `D_st` over `L` is a `ℚ_p`-space; `[K:ℚ_p] = p−1`, `√−p = ϖ^{(p−1)/2} ∈ K` for odd p; target `D_st ⊗ K` is a `K`-space as is the source | Consistent; none |
| Scope line 14184 and contract line 14617, "§§4.1–4.3" (touched by R01) | Supplier §§4.1–4.3 at this head and at the merge base | Head: principal divided-power envelope (Layer 4), no functor; merge base: "Period carriers", "invariant functors", "Fixed fields, regularity" | Mismatch at head; R01 |

- Previous review: it carried no finding, so there is nothing to check for repair.
- Record: 8 layers at the merge base, 8 at the head, 0 headings and 0 Lean declarations removed, retitled or added; the diff is two lines of RD.7.21.
- Cross-roadmap citations resolved: the 16 PadicPeriodRings sections of the new list, read at this head (headings and, for §§3.1–3.3, 5.1, 5.5, 5.6, 6.1–6.3, 7.1–7.4, the text); 2 stale citations found (R01).
- Source locators: the diff changes none; the seeded sample falls in no changed or affected passage. 0 passages compared.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, 0 errors, no other message; the file is unchanged from `main`.
- Automatic checks: all passed at this head. Dependency check: "depcheck: 52 roadmaps, 248 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Other open pull requests that conflict with this one do so in other folders' files; none of their heads available here changes this folder.
- Downstream use: not rerun (review of a change); the changed lines alter no clause of RD.7.21, only where its period-ring clause is provided.

Overlap check: read PadicPeriodRings (scope and ownership at this head), PadicHodgeTheory, CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomologyPartII; the period rings and the functors `D_cris`, `D_st`, `D_dR` are owned by PadicPeriodRings (Layers 3, 5–7) and only cited here; nothing else shared by the change.

Source independence: changed passages only; 2 changed passages (section numbers in one hypothesis bullet and one *Needs:* line) compared with 0 sources, no prose added; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy 2001, finiteness 2002, p-adic Weil II 2002); the changed target RD.7.21 is Proposition 5.23 of Fresán–Sabbah–Yu, Hodge theory of Kloosterman connections, on the p-adic realisation of Kloosterman moments. Rests on the README and its source list.

## Not verifiable

- Fresán–Sabbah–Yu, Proposition 5.23, and Mieda's theorems, cited by RD.7.21: not among the texts held for this roadmap; the change alters no locator into them, so they were not fetched.
- The description's statements about its own validation runs and AI assistance: provenance, not checkable from the head.

## Source issues

- none

## For the human reviewers

- none
