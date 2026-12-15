# Review of PositiveMass (pull request #6212 at f370337)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `dc994a3`, so this round reads the title and description against this head and re-resolves the citations into the supplier files that did change (GeometricCurrents and RiemannianGeometry). The sentences of the description that bear on PositiveMass agree with the head, and every GeometricCurrents and RiemannianGeometry section PositiveMass cites still exists and states what is used. There is no finding and no small correction; one format note on untouched text is carried over, and nothing is left for a human to decide.

## N01 — Untouched text: "VariationalMethods V2.3, V5.1" in 3.0 (line 548), the Layer 3 Dependencies (line 729), Scope and ownership (line 1128) and the supplier contract (lines 1226–1227)

VariationalMethods numbers these sections 2.3 and 5.1, with no letter, so a search for "V5.1" there finds nothing. 3.0's own *Needs:* line already writes them §2.3 and §5.1, which would serve in all four places.

## Previous findings

- The previous review, of `dc994a3`, had no finding (no R-numbered point) and no small correction.
- N01 — not repaired (untouched text): "VariationalMethods V2.3, V5.1" stands at lines 548, 729, 1128 and 1226–1227; N01 here.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| 3.1 and 3.3 cite GeometricCurrents G4–G4b; G4b gained a sentence naming a Euclidean Lean form "for currents of positive degree" | degree of the currents PositiveMass minimizes: hypersurfaces, degree n−1, 3 ≤ n ≤ 7 | n=3 → 2; n=7 → 6; all ≥ 1. G4b's prose theorem (fixed compact K, bounds on M(T_i) and M(∂T_i)) is unchanged | the added restriction does not cut PositiveMass's use |
| Ranges "G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7" and "G3, G3a, G4–G4b, …" (lines 577, 611, 693, 705, 726, 1134, 1245) | GeometricCurrents headings at this head | G1, G2, G3, G3a, G4, G4a, G4b, G5, G6.1–G6.5, G6.6, G7 all present (29 G-headings; the 13 new ones G3b–c, G4c–k, G6.5a, G6.7 fall outside) | resolves as at `dc994a3` |
| GeometricCurrents' two sentences on PositiveMass §3.1 and §3.3 | text at this head against PositiveMass lines 577 and 693 | both sides read "G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7" | agree |
| Description: "seven in PositiveMass" | folder diff against the base | 7 insertions, 7 deletions, each a range citation; 0 headings, 0 Lean declarations | agrees |
| Title: "34 sections in five roadmaps" | the description's table | 13 + 6 + 5 + 5 + 5 = 34 | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `dc994a3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | GeometricCurrents G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6, G7 | yes, head headings | yes; G4b's compactness and closure statement stands, with one sentence added | supplier text changed, citation unaffected |
| 3.3 | GeometricCurrents G1–G3a, G4–G4b, G5, G6.1–G6.5, G6.6, G7 | yes | yes | |
| 3.1, 3.3, Layer 3 Dependencies | RiemannianGeometry R1, R5a–R5c | yes, head headings R1, R5a, R5b, R5c | yes; the change since `dc994a3` to that README renames five Tau Ceti declarations in §1.1, Layer 6 and the contracts, none in R5a–R5c's statements | |

- **Changed passages.** None in the folder (0 lines since `dc994a3`); the seeded sample falls in no changed passage.
- **Changes since `dc994a3` outside the folder, read where PositiveMass relies on them:** GeometricCurrents G4b (one sentence and a References clause), RiemannianGeometry (five declaration names, one contract sentence), MinimalSurfaces 2.7 (a source line; not cited by PositiveMass).
- **Library declarations opened at the pin: 5.** `LinearMap.six_nsmul_apply_eq_of_cyclic_eq_zero`, `LinearMap.eq_of_apply_self_eq`, `LinearMap.eq_of_apply_self_eq_of_linearIndependent` (`TauCeti/LinearAlgebra/Multilinear/SectionalPolarization.lean`), `TauCeti.isProperMap_norm_sq_sub_comp_iff` (`TauCeti/Topology/Maps/Proper/Metric.lean`), `MvPolynomial.disjoint_ker_laplacian_range_mulLeft_normSq` (`TauCeti/RingTheory/MvPolynomial/Harmonic.lean`): all exist, as the description says.
- **Pull request text.** Title and description read against this head: the sentences bearing on PositiveMass (the two GeometricCurrents sentences, "seven in PositiveMass", the shared-folder entry) agree with it; `exists_isIntegralCurrent_tendsto_subseq`, `exists_massMinimizing_integralFilling` and `localMass_simonsConeCurrent_le` are declared in `TauCetiRoadmap/GeometricCurrents/Suggested.lean`; HeegaardFloer's diff changes three range citations; eight READMEs change, as stated.
- **Changes outside the folders the pull request owns:** none.
- **Automatic checks.** Every check passed. **Dependency check:** `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0, with `sorry` warnings only at `:128` and `:154`.

Overlap check: read Yamabe and EinsteinConstraintEquations (main), PositiveScalarCurvature (open head), as in the previous review, and GeometricCurrents and RiemannianGeometry (this head); nothing shared. Integral-current minimization and regularity are GeometricCurrents', which PositiveMass consumes. One other open pull request changes this folder; the two merge cleanly, and the description's merge-order block gives the rule for the second to merge.

Source independence: changed passages only. 0 changed lines in the folder, so 0 passages compared with 0 sources: nothing shared. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the single-end spin version of Cecchini–Zeidler; the Yamabe roadmap on main applies 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). Rests on the README overview and references, and on Schoen–Yau 2017 §5.

## Not verifiable

- Schoen–Yau 1979, §3–§4 (3.3) and Schoen–Yau, *On the structure of manifolds with positive scalar curvature* (3.1): no readable legal copy; the README marks them uncertified. Untouched in this round.

## Source issues

- none

## For the human reviewers

- none
