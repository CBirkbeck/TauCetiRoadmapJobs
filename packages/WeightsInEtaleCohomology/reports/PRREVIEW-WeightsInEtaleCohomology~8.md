# Review of WeightsInEtaleCohomology (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `a7a9df2`: in §3.10 the citation for `N_π=e_KN_p` now names PadicPeriodRings §5.5 alone, which is the section that states the identity at this head, and the monodromy normalisation it supports still agrees with the section's Checks. The earlier review had no finding and its one format note is repaired. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- N01 (format note; the earlier review had no finding) — repaired: line 465 now reads “PadicPeriodRings §5.5 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 for `N_π=e_KN_p`”; the full range stays in the following sentence on periods.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §3.10, line 465: PadicPeriodRings §5.5 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 for `N_π=e_KN_p` | `K=ℚ_p`; `K=ℚ₅(√5)`, `π=√5`; a further extension of index 3 | §5.5 at this head: “For `ord_K(π)=1` retain `N=eN_p`, `e=ord_K(p)`”; §R07.3.0: `N = e N_p`. `e=1`: `N_π=N_p`. `e=2`: raw 1, normalised `1/2`. Index 3: raw 3, `e=6`, `3/6=1/2`. | Both cited sections state the identity; values agree with the Checks of §3.10 (lines 474–475) and with `N_HK=N_π=e_VN_p` in its first paragraph. |
| §3.10, line 465, following sentence: “periods from PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4” (untouched, depends on the supplier, which changed since `a7a9df2`) | each cited heading at this head | 3.1–3.3 de Rham ring, topology, logarithmic period; 5.1–5.6 crystalline, maximal, semistable rings, topologies and base change; 6.1–6.3 functors; 7.1–7.4 fixed fields, regularity, exact sequence | All sixteen headings present under these numbers; §5.6 still assumes no finite-`K` contract. |

The rows of the previous review, of `a7a9df2`, stand for the untouched statements.

- Cross-roadmap citations on the changed line resolved at this head, 2: PadicPeriodRings §5.5 (text read, and the same normalisation in its Conventions); FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 (text read). Both supplier READMEs changed since `a7a9df2`; the cited sections keep their numbers and the identity.
- Source locators: none changed; the Saito locators on line 465 are untouched and stand as verified in the previous review. Seeded sample: of the fifteen targets only “3.10 Saito-specific semistable-period identifications” contains the changed line; its change is a section number of a supplier, checked above.
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed (6 lines of the folder differ from the merge base, all citations of PadicPeriodRings).
- Changes outside the folder: every file the pull request changes against its merge base lies in one of the roadmap folders that are the pull request's own; none elsewhere.
- Dependency check with the merge order: `depcheck: 45 roadmaps, 211 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55; the file is unchanged since the previous review. The worker's automatic checks all passed.
- The pull request's text against this head: “References are narrowed where the consumed input is clear” covers this change; it says no Lean declaration changes, which holds for this folder. Four other open pull requests (two that cite sections by resolving ids, two that divide large layers into sections) conflict with this one in this README; the description states the order (this reorganisation first, the others rebased), so nothing is asked.

Overlap check: read AutomorphicGaloisRepresentations, AutomorphicGaloisRepresentationsPartII, LefschetzPencilsAndVanishingCycles; nothing shared. The change moves no ownership: the semistable ring and its monodromy stay with PadicPeriodRings §5.5, the general semistable comparison with PadicHodgeTheory §§8.1–8.2.

Source independence: changed passages only — 1 passage compared with the 2 supplier sections it cites and with 0 sources (the changed words are a section number), none shared; largest share and arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility at `p` for Hilbert eigenforms (Saito 2006), for which §3.10 supplies the semistable-period input; Layers 1–2 give the good-reduction weights used by Lawrence–Venkatesh (2020). Rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
