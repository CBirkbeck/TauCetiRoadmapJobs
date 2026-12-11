# Review of K3BlochGroups (pull request #5313 at ae7e239)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `8671a3a`. The folder's text is the one the previous review read, and I recomputed it rather than carry the result over: the statement of the new §5.9, both branches of its route, its three Checks (on S₃, C₇⋊C₃ and SL₂(𝔽₃)), its line under Downstream consumers and its line under From Mathlib have no findings. Accepted, with one small correction: the pull request's description again disagrees with this head, now in the other direction (it says DerivedModuleAlgebra is unchanged and `homological-low-degree` stays open, while this head adds DerivedModuleAlgebra §0.26 and closes it). No format notes; nothing is left for a human to decide.

## C01 — The description says DerivedModuleAlgebra is unchanged and counts 6 units, 4 suppliers, 4 gaps and 7 files; this head has 7, 5, 5 and 8

A reader of the description does not learn that the pull request adds a unit to DerivedModuleAlgebra, and is told that a gap stays open which this head closes. The description says "6 new units in 4 supplier roadmaps", "4 gap declarations become ordinary citations", "README files only (7)", "18 are not closed", and, in the row for `homological-low-degree`, "This pull request does not change DerivedModuleAlgebra". The title says "Close 4 declared supplier gaps".

At this head the pull request changes 8 READMEs. It adds 7 units in 5 suppliers: DerivedModuleAlgebra §0.26 (homological edge morphisms and the five-term sequence); K3BlochGroups §5.9; KTheoryFiniteLocalFields §§1.11, 6.15; SchemeKTheoryOperations §§5.17, 6.14; SpectralSequencesAndConvergencePartII §4.5. Five gap tokens no longer occur anywhere under `TauCetiRoadmap/`: flat-kunneth, homological-low-degree, least-r-period, perfect-homotopy-invariance and real-chern-bockstein-compatibility. CohomologyOfGroups cites DerivedModuleAlgebra §0.26 where it declared `homological-low-degree`.

The fix is to the text only: title "Close 5 declared supplier gaps …"; "7 new units in 5 supplier roadmaps"; "5 gap declarations"; "README files only (8)"; "17 are not closed"; a row "DerivedModuleAlgebra | §0.26 | CohomologyOfGroups" in the table of new units; and the `homological-low-degree` row removed from the table of declarations not closed. The K3BlochGroups row ("§5.9 | CohomologyOfGroups") is correct as it stands.

## Verified sound

Previous review (at cf484cd): no findings; its one small correction concerned the description, which has since been rewritten and is stale again in the opposite sense (C01). The folder is unchanged between cf484cd and this head (the commits since touch CohomologyOfGroups, DerivedModuleAlgebra, KTheoryLowDegrees and SpectralSequencesAndConvergencePartII only). The diff against the merge base is 23 insertions, 0 deletions; no heading, layer, item or Lean declaration is removed or renumbered.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §5.9 iff, cyclic P, odd r (S₃, r=3) | d=2,…,8 | H₁…H₇(S₃,ℤ)=ℤ/2,0,ℤ/6,0,ℤ/2,0,ℤ/6; 3-parts 0,0,ℤ/3,0,0,0,ℤ/3 | d₃=2·2=4; 4∣d for d=4,8 | Agree; Check 1 true |
| §5.9 iff, e=3 (C₇⋊C₃, r=7) | a=2; j=1,2,3 | 2,4,1 mod 7: invariants of H²,H⁴ vanish, H⁶ fixed; H₁,H₃ 7-parts 0, H₅=ℤ/7 | e=3, d₇=6 | Agree; Check 2 true |
| §5.9, cyclic P, r=2 | C₂, C₄, S₃ | Aut(C₂ᵐ) a 2-group; e divides [N:P], odd, so e=1; H₁(C₄)=ℤ/4, H₂=0, H₃=ℤ/4 | d₂=2: all even d | Agree with §5.2 "period two" |
| §5.9 route, unit step | r=3, m=2, a=8, j=1 | kernel of (ℤ/9)ˣ→(ℤ/3)ˣ is {1,4,7}; 8∉kernel; 8−1=7 a unit mod 9 | invariants of ℤ/9 under ×8 are 0 | Step holds (D₁₈: H₁ 3-part 0, abelianization ℤ/2) |
| §5.9 route, stable = N-invariant | g∈N; general g | g∈N: I=P, condition is invariance under n; general g: I=g⁻¹Ig, c_g=c_n on I | condition for g = restriction to I of condition for n | Both inclusions hold |
| §5.9, quaternion branch (Q₈; SL₂(𝔽₃)) | d=2,…,8 | H^d(Q₈)=(ℤ/2)²,0,ℤ/8,0,(ℤ/2)²,0,ℤ/8; 4<8 | d₂=4: d=4,8 only | Agree; s≥3 makes 4<2ˢ |
| §5.9 Check 3 (SL₂(𝔽₃)) | r=2, r=3 | four Sylow 3-subgroups, \|N\|=6, N⊇{±1}, N≅C₆, e=1; abelianization ℤ/3; H₃=ℤ/24 | d₃=2, H₁ 3-part ℤ/3; d₂=4, H₁ 2-part 0, H₃ 2-part ℤ/8 | Agree |
| §5.9, degenerate cases | d=1; r∤\|G\|; G=C_r | H₀=ℤ₍ᵣ₎ infinite; H₁ 0 of order 1=\|G\|ᵣ for all d; C_r: ℤ/r,0,ℤ/r | d≥2 and r∣\|G\| assumed; d_r=2 | Hypotheses exclude the junk cases |
| §5.9 against §5.2 finiteGroup_period_fromSylow | odd r cyclic; r=2 cyclic; quaternion | §5.2: 2·\|induced automorphisms\|; 2; 4 | §5.9: 2\|N/C\|; 2·1; 4 | Same values |
| Consumer line (README line 2264) | CohomologyOfGroups §8.4 at this head | its period: least d>0 with Ĥ^d(G,ℤ)(p) cyclic of order \|G\|_p; d=1 impossible, Ĥ¹=0 | §5.9: least d≥2 on H_{d−1}(G,ℤ₍ₚ₎); dual for d≥2 | Same number; §8.4 cites §5.9 in prose and Needs |
| Mathlib line (README line 2308) | pin in `lake-manifest.json` | rev 9a422c5b…; `Sylow.conj_eq_normalizer_conj_of_mem` in `Mathlib/GroupTheory/Sylow.lean`: `IsMulCommutative P`, x∈P, g⁻¹xg∈P | ∃ n∈normalizer P, g⁻¹xg=n⁻¹xn | Line states the declaration exactly |
| Description counts | diff of this head against the merge base | 7 new headings, 5 suppliers, 5 slugs gone, 8 files | 6, 4, 4, 7; "does not change DerivedModuleAlgebra" | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | K3BlochGroups §5.2 finiteGroup_stableElements | yes | yes: restriction onto the stable classes of Hⁿ(P,ℤ₍ᵣ₎), n≥0, with the fusion condition on I=P∩gPg⁻¹ | used for d≥2 |
| §5.9 | K3BlochGroups §5.2 finiteGroup_homologyDuality | yes | yes: H^{d+1}(G,ℤ)≅Hom(H_d(G,ℤ),ℚ/ℤ), d≥1 | used with d−1≥1 |
| §5.9 | K3BlochGroups §5.2 quaternionPeriodicHomology | yes | yes: H_{4j+3}=ℤ/2ˢ, H_{4j+1}=(ℤ/2)², H_{2j+2}=0, s≥3 | duals recomputed |
| §5.9 | K3BlochGroups §5.2 finiteGroup_period_fromSylow | yes | yes: the period class, cup product invertible in Tate cohomology, order \|G\|ᵣ | quaternion branch |
| §5.9 | K3BlochGroups §4.15 cyclicHomology_maps | yes | yes: H_{2j−1}(C_m)=ℤ/m, even degrees 0, power-a map acts by a^j | dualised to H^{2j} |
| §5.9 | Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` | yes, at the pin | yes | — |
| Downstream consumers line | CohomologyOfGroups §8.4 (a consumer, not a supplier) | yes, at this head | uses §5.9 for "least" | later in the merge order |

- Source locators checked against the text: 0 new (the changed passages cite no source; §5.9 derives from §§5.2, 4.15, as its Needs line says, and the derivation is in its route). None of the 15 sampled targets lies in a changed or affected passage; no locator is flagged unverified in the changed text.
- Library declarations opened at the pins: Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` and `conj_eq_normalizer_conj_of_mem_centralizer` (`Mathlib/GroupTheory/Sylow.lean`). Neither Mathlib's `RepresentationTheory` nor Tau Ceti's states a period of a finite group (only two-periodicity for cyclic groups).
- Cross-roadmap citations resolved: CohomologyOfGroups §8.4 and its contract "From TauCetiRoadmap.K3BlochGroups", at this head; no `gap:least-r-period` remains anywhere.
- Placement: §5.9 follows §5.8 and precedes Layer 5's Examples; on `main` "5.9" occurs only inside Weibel locators (VI.5.9.1), so the id was free. No record line, no gap, no HTML comment in the added lines.
- `Suggested.lean` is unchanged; elaboration gives nine `sorry` warnings and nothing else. The automatic checks all passed (the one note is the bare `import Mathlib`).
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. K3BlochGroups stands at line 150 of the merge order, CohomologyOfGroups at 341.
- Overlaps: the 8 other open pull requests that change this roadmap merge cleanly with this one; no cited id dropped, none defined only by an open revision, no id added twice.
- Record: 6 layers at the merge base, 6 at the head, none removed or retitled; nothing changed outside the pull request's eight named folders.

Downstream use: CohomologyOfGroups §8.4's identification of its p-period with §5.2's value, 4 clauses: finite G, p∣\|G\|, cyclic or generalised quaternion Sylow → §5.9 hypotheses; Ĥ^d(p) cyclic ⇔ H_{d−1}(ℤ₍ₚ₎) cyclic for d≥2 → §5.2 finiteGroup_homologyDuality; "least" → §5.9 finiteGroup_period_least; the value → §5.9 with §5.2 finiteGroup_period_fromSylow.

Overlap check: read Polylogarithms, HomologicalStabilityOfGeneralLinearGroups, K2SymbolsBrauer (closest by vocabulary; no results-based match) and CohomologyOfGroups; the only shared object is the r-period, owned by K3BlochGroups (§§5.2, 5.9) and cited by CohomologyOfGroups. A search of `main` and the open heads for periods of finite groups found only periodic cyclic cohomology, periodic cohomology theories and sheaf Tate categories (NoncommutativeGeometry, BordismFormalGroups, SheafTheoreticSmithTheory), which are other objects.

Source independence: changed passages only; 6 passages compared with 1 source (the definition, the Swan values, the cyclic route, the quaternion route, Checks 1 and 3, against hutchinson2013 §3, pp. 11–16), none shared beyond forced formulas; largest share weibel; the added lines cite no source; contents not compared, as no layer is added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991) and the Bloch–Wigner sequences over rings (Mirzaii 2008; Hutchinson 2013). §5.9 completes the finite-group period input of Hutchinson 2013 §3 (Swan's theorems). Rests on the README's summary and sources and on hutchinson2013 p. 12.

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived and mirzaii-erratum is uncertified; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
