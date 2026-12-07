# Review of WeightsInEtaleCohomology (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `ffd6ddd`. The change re-points three citations of PadicPeriodRings (in §3.10, in the Layer 3 dependencies and in the supplier contracts) from its former §§4.1–4.3 to the sections that carry the same content in the reorganised PadicPeriodRings of this pull request; each new citation was read against that README at this head and supplies what it is cited for, and the monodromy normalisation it supports agrees with the section's Checks. No finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — The citation for `N_π=e_KN_p` in §3.10 could name the one section that states it

In §3.10 (line 465) “PadicPeriodRings §§3.1–3.3, 5.1–5.6 … for `N_π=e_KN_p`” is correct, but of those nine sections only §5.5 states the identity (`N=eN_p` for `ord_K(π)=1`, `e=ord_K(p)`); the others construct the rings it lives on. The citation would be easier to follow as “PadicPeriodRings §5.5”, the full range staying in the sentence on periods that follows.

## Previous findings

- The earlier review's one finding (the provenance paragraph cited DeligneWeightsAndPurity sections that do not state integrality, `ℓ`-independence or the `H^{2d}` root): repaired. Line 795 now reads “DeligneWeightsAndPurity §§0.6 and 7.15(i)–(ii), with the smooth projective case in §4.3” and derives the root `q^d` on `H^{2d}` in every dimension from the duality of EtaleCohomologyFoundations §§F.4–F.6 with DWP §0.16. The passage is untouched by this change.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §3.10, line 465: PadicPeriodRings §§3.1–3.3, 5.1–5.6 (with FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0) for `N_π=e_KN_p` | `K=ℚ_p`; `K=ℚ₅(√5)`, `π=√5`; a further extension of index 3 | PadicPeriodRings §5.5: `N=eN_p`, `e=ord_K(p)`. `e=1`: `N_π=N_p`. `e=2`: raw 1, normalised `1/2`. Index 3: raw 3, `e=6`, `3/6=1/2`. | Agrees with the Checks of §3.10 (lines 474–475) and with `N_HK=N_π=e_VN_p` in its first paragraph. |
| §3.10, line 465: “periods from PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4” | each cited heading at this head, against the former §§4.1–4.3 at the merge base | 3.1–3.3 `B_dR`, topology, `t`; 5.1–5.6 cris, max, `B_st`, topologies and base change; 6.1–6.3 invariant functors; 7.1–7.4 fixed fields, regularity, fundamental sequence. Former 4.1 carriers, 4.2 functors, 4.3 fixed fields. | Same content, no section lost. |
| Supplier contract, line 853: “supplies the actual period rings, topologies, Galois/Frobenius/monodromy actions and invariant functors” | each clause against a cited section | rings: 3.1, 5.1, 5.2, 5.5; topologies: 3.2, 5.6; Galois: 3.1, 5.5; Frobenius `φ(t)=pt`, `φ(u)=pu`: 5.1, 5.5; `N_p(u)=−1`, `N_pφ=pφN_p`: 5.5; functors: 6.1–6.3 | Every clause has a cited section; PadicPeriodRings' scope paragraph names the same layers as owned. |
| Layer 3 dependencies, line 481 | the range against the two uses in Layer 3 | equals the range of line 465 and of line 853 | Consistent. |
| General base in §3.10 (Saito's field is finite over a completed maximal unramified field) | residue field algebraically closed, not finite | PadicPeriodRings 3.1–3.3 and Layer 5 are stated for general perfect residue field; §5.6: finite `K` is the specialisation, “no additional finite-`K` … contract is assumed” | The cited sections cover the base §3.10 uses. |

- Source locators checked against the text, 4 (all on the changed line 465, Saito, arXiv:math/0612077v2): §2, pp. 11–12 (S lines 495–543: the `D_pst` construction with `L_μ`, the chosen factor and the linearised Weil action); §6, Lemma 3, p. 30 (S line 1274); §7 begins p. 32 (S line 1373), §8 p. 34 (S line 1452); Claim 4, p. 35 (S line 1497). All stand.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage (the change is confined to §3.10, the Layer 3 dependency line and one supplier-contract bullet).
- Cross-roadmap citations on the changed lines resolved at this head, 20: PadicPeriodRings 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 (headings read); CrystallineCohomology CR.3.3, CR.3.4, CR.3:duality.1, CR.5, CR.6, CR.6.3, CR.6.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3.0, R07.4.27, R07.4.28; PadicHodgeTheory 8.1, 8.2; AInfCohomology AI.6.4 (heading; AI.6.5–6.6 as at the merge base); PadicDifferentialEquationsAndRigidCohomology RD.7.7. The headings of these other suppliers are identical at the merge base and at this head.
- No other passage of the README cites PadicPeriodRings: the three changed lines are its only citations, so no untouched citation of the former numbering remains.
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed.
- Dependency check with the merge order: `depcheck: 53 roadmaps, 253 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The file is unchanged; its two elaborated signatures keep every binder (`NeZero N`, `2 ≤ k`, `Nat.Prime p`, coprimality). The worker's automatic checks all passed.
- The pull request's text against this head: it says consumer citations of PadicPeriodRings are updated and no Lean declaration changes, which is what this folder shows. Four other open pull requests (the two that cite sections by resolving ids and the two that divide large layers into sections) conflict with this one in this README; the description states the order (this renumbering first, the others rebased onto it), so nothing is asked.

Overlap check: read AutomorphicGaloisRepresentations, AutomorphicGaloisRepresentationsPartII, LefschetzPencilsAndVanishingCycles; nothing shared. The change moves no ownership: the period rings and invariant functors stay with PadicPeriodRings, the general semistable comparison with PadicHodgeTheory §§8.1–8.2, and R34.3 keeps only the Saito-model identifications.

Source independence: changed passages only — 3 passages compared with 1 source (Saito) and with the PadicPeriodRings sections they cite, none shared (the changed words are section numbers); largest share and arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility at `p` for Hilbert eigenforms (Saito 2006), for which §3.10 supplies the semistable-period input; Layers 1–2 give the good-reduction weights used by Lawrence–Venkatesh (2020). Rests on the README's summary and references.

## Not verifiable

- AInfCohomology §§AI.6.5–AI.6.6 were confirmed by their headings being unchanged from the merge base, not reread; the citation is untouched text.

## Source issues

- none

## For the human reviewers

- none
