# Review of K3BlochGroups (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `8671a3a`. The new §5.9 (the r-period as the least periodic degree), its line under Downstream consumers and its line under From Mathlib have no findings: I recomputed the statement, both branches of the proof route and the three Checks on S₃, C₇⋊C₃, D₁₈, Q₈, SL₂(𝔽₃) and cyclic groups of prime order, and opened the Mathlib fusion lemma at the pin. Accepted, with one small correction about the pull request's title and description, which describe a DerivedModuleAlgebra unit and counts that this head does not have; there are no format notes and nothing is left for a human to decide.

## C01 — The title and description describe a fifth closed gap and a DerivedModuleAlgebra unit that this head does not contain

A reader of the pull request expects a new DerivedModuleAlgebra §0.26 and five closed gaps, and does not find them. The title says "Close 5 declared supplier gaps". The description says "8 new units in 6 supplier roadmaps", "5 gap declarations become ordinary citations" and "README files only (9)", and it has a table row and two paragraphs on "DerivedModuleAlgebra §0.26".

At this head the pull request changes 8 READMEs and leaves `TauCetiRoadmap/DerivedModuleAlgebra/README.md` untouched, with no unit 0.26 in it. It adds 7 units in 5 suppliers: SchemeKTheoryOperations §§5.17, 6.14; KTheoryFiniteLocalFields §§1.11, 6.15; K3BlochGroups §5.9; SpectralSequencesAndConvergencePartII §4.5; KTheoryLowDegrees §1.9. It removes 4 gap tokens: flat-kunneth, least-r-period, perfect-homotopy-invariance and real-chern-bockstein-compatibility. CohomologyOfGroups still declares `gap:homological-low-degree` against DerivedModuleAlgebra §S.1, at lines 1386, 1406, 1541, 1650 and 2704 of its README.

The fix is to the text only:

- Change the title to "Close 4 declared supplier gaps …".
- Change the description to "7 new units in 5 supplier roadmaps", "4 gap declarations" and "README files only (8)".
- Either drop the DerivedModuleAlgebra row and its two paragraphs, or move homological-low-degree into the table of declarations not closed. The K3BlochGroups row ("§5.9 | CohomologyOfGroups") is correct as it stands.

## Verified sound

Previous findings: the previous review of this folder had none, so there is nothing to carry over. The diff is 23 insertions and 0 deletions. No heading, layer, item or Lean declaration is removed or renumbered.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §5.9 iff, odd r, cyclic P (S₃, r=3) | d=2,…,8 | H₁…H₇ 3-parts: 0,0,ℤ/3,0,0,0,ℤ/3 | d₃=2·\|S₃/A₃\|=4; 4∣d only for d=4,8 | Agree |
| §5.9 iff, nontrivial e>2 (C₇⋊C₃, r=7) | a=2, j=1,2,3 | a^j mod 7 = 2,4,1, so H₁, H₃ 7-parts 0; H₅=ℤ/7 | e=3, d₇=6 | Agree with Check 2 |
| §5.9, P of order r², the unit step (D₁₈, r=3) | a=−1≡8 mod 9 | a−1=7, a unit mod 9: H₁(3)=0 (abelianization ℤ/2); a²=1: H₃(3)=ℤ/9=\|G\|₃ | e=2, d₃=4 | Agree |
| §5.9, r=2 with cyclic P | S₃, C₂ | Aut(C₂ᵐ) is a 2-group and \|N/C\| divides the odd [N:P], so e=1; H₁(S₃)(2)=ℤ/2, H₂=0 | d₂=2 | Agree, matches §5.2's "period two" |
| §5.9, quaternion branch (Q₈) | d=2,…,8 | H₁=(ℤ/2)², 4<8; H₂=0; H₃=ℤ/8; H₅=(ℤ/2)²; H₇=ℤ/8 | d₂=4: holds for d=4,8 only | Agree |
| §5.9 Check 3 (SL₂(𝔽₃)) | r=2, r=3 | \|N(P₃)\|=24/4=6, N=P×{±1}≅C₆, e=1; H₁=ℤ/3; H₃=ℤ/24 has 2-part ℤ/8 | d₃=2 (Hutchinson Lemma 3.11: d(3)=3−1=2); d₂=4 | Agree |
| §5.9, degenerate cases | G=C_r; d=1; r∤\|G\| | C_r: H₁=ℤ/r, H₂=0, H₃=ℤ/r; d=1 gives H₀ infinite; r∤\|G\| gives H₁=0 of order 1 | d_r=2; d≥2 assumed; r∣\|G\| assumed | Hypotheses exclude both junk cases |
| §5.9 route, "a^j≢1 mod r" | r=3, m=2, a=8 | kernel of (ℤ/9)ˣ→(ℤ/3)ˣ is {1,4,7}; 8∉ it | order of a^j is >1 and prime to r | Step holds |
| §5.9 route, fusion step | Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` | needs `IsMulCommutative P`, x∈P, g⁻¹xg∈P | I=g⁻¹Ig, since cyclic P has one subgroup of each order | Hypotheses met |
| Consumer line, README line 2264 | CohomologyOfGroups 8.4 at this head | its period: least d>0 with Ĥ^d(G,ℤ)(p) cyclic of order \|G\|_p; d=1 never, since Ĥ¹=0 | §5.9: least d≥2 with H_{d−1}(ℤ_(p)), dual for d≥2 | Same number; cited at its lines 2069, 2082 |
| Mathlib line, README line 2308 | pin `9a422c5` | lake-manifest Mathlib rev 9a422c5b…; declaration at `Sylow.lean` line 434 | prose: x, g⁻¹xg∈P ⇒ g⁻¹xg=n⁻¹xn, n∈N(P) | Agree |
| Description counts | head diff | 7 new headings, 5 suppliers, 4 gap slugs removed, 8 files | 8 units, 6 suppliers, 5 gaps, 9 files | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | K3BlochGroups §5.2 finiteGroup_stableElements | yes | yes: restriction onto the stable elements for every n≥0 | used for d≥2 |
| §5.9 | K3BlochGroups §5.2 finiteGroup_homologyDuality | yes | yes: H^{d+1}≅Hom(H_d,ℚ/ℤ) for d≥1 | used with d−1≥1 |
| §5.9 | K3BlochGroups §5.2 quaternionPeriodicHomology | yes | yes: H_{4j+3}=ℤ/2ˢ, H_{4j+1}=(ℤ/2)², H_{2j+2}=0 | duals recomputed |
| §5.9 | K3BlochGroups §5.2 finiteGroup_period_fromSylow | yes | yes: the period class, whose cup product is invertible in Tate cohomology | quaternion branch |
| §5.9 | K3BlochGroups §4.15 cyclicHomology_maps | yes | yes: the power-a map acts by a^j in degree 2j−1 | dualised to H^{2j} |
| §5.9 | Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` | yes, at pin | yes | — |
| Downstream consumers line | CohomologyOfGroups §8.4 (consumer) | yes, at this head | uses §5.9 for minimality | later in merge order |

- Source locators checked against the text: 6, all hutchinson2013. These are the period definition and Theorem 3.1 on printed p. 12 (lines 494–504), the stable elements on pp. 11–12, Corollaries 3.6–3.7 and Lemma 3.8 on pp. 14–15, Lemma 3.11 on p. 16, and Lemma 3.14 on pp. 17–18. They cover §5.2, the seeded-sample target that §5.9 rests on, and all agree. None of the other 14 sampled targets lies in a changed or affected passage.
- Library declarations opened at the pins: Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` and `Rep.FiniteCyclicGroup.groupHomologyIsoEven`/`Odd` (in `GroupHomology/FiniteCyclic.lean`); Tau Ceti `TauCeti.groupCohomology.eq_zero_of_pow_nsmul_eq_zero_of_map_sylow_eq_zero` (in `GroupCohomology/Sylow.lean`) and `cup_bijective_of_forall_isPGroup_of_lTensor_injective` (in `TateCohomology/Cup/TateNakayama.lean`). Neither library states periods of finite groups.
- Cross-roadmap citations resolved: CohomologyOfGroups §§8.4, 8.5 and its contract for §5.9, at this head. Its gap:least-r-period is gone from all 5 places it stood.
- Ownership: K3BlochGroups already owns Swan's period computation (§5.2). CohomologyOfGroups (line 341 of the merge order, after K3BlochGroups at line 150) cites it. On main and at the open heads, no other roadmap states periods of finite groups.
- Placement: §5.9 follows §5.8 and comes before Layer 5's Examples. On main, "5.9" occurs only in Weibel locators (VI.5.9), so the number was free. The new section has no record line, no gap and no HTML comment.
- Suggested.lean is unchanged. `lake env lean` gives exactly nine `sorry` warnings (lines 51, 94, 106, 119, 144, 168, 180, 192, 205) and nothing else. The worker's checks all passed, including the targeted build.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: 8 open pull requests change this roadmap and all merge cleanly. No cited id is dropped, no id comes only from an open revision, and no id is added twice.

Downstream use: CohomologyOfGroups 8.4's identification of its p-period with §5.2's value, 4 clauses: finite G, p∣\|G\| and a cyclic or quaternion Sylow → §5.9 hypotheses; Ĥ^d(p) cyclic ↔ H_{d−1}(ℤ_(p)) cyclic for d≥2 → §5.2 finiteGroup_homologyDuality (CohomologyOfGroups 8.1); "least" → §5.9 finiteGroup_period_least; value 2\|N/C\|, 2 or 4 → §5.9 with §5.2 finiteGroup_period_fromSylow.

Overlap check: read Polylogarithms, HomologicalStabilityOfGeneralLinearGroups and K2SymbolsBrauer, the closest by vocabulary (there were no results-based matches), and CohomologyOfGroups, the consumer. None of them states periods of finite groups. K2SymbolsBrauer uses Sylow subgroups only for field-extension transfer. The only shared object is the r-period: K3BlochGroups owns it (§§5.2, 5.9) and CohomologyOfGroups cites it.

Source independence: changed passages only. 6 passages compared with 1 source: the definition, the Swan values, the cyclic-case route, the quaternion route, and Checks 1 and 3, against hutchinson2013 pp. 11–16. No wording is shared beyond forced formulas such as H_{d−1}(G,ℤ_(r)). The largest share is weibel (147 mentions in the README); the added lines cite no source. The contents were not compared because no layer was added, removed or reordered.

Research link: The roadmap's headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991) and the Bloch–Wigner sequences over rings (Mirzaii 2008; Hutchinson 2013). §5.9 completes the finite-group period input of Hutchinson 2013 §3, which in turn rests on Swan 1960. This line rests on the README's summary and sources and on hutchinson2013 p. 12.

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived, and mirzaii-erratum is uncertified. None of them is cited by a changed passage.

## Source issues

- **Misprint** in hutchinson2013 at Corollary 3.3, proof, p. 12: the source gives the congruence for the nonzero degrees as k≡3 modulo 3; it should be modulo 4, as in the statement of the corollary; affects nothing.

## For the human reviewers

- none
