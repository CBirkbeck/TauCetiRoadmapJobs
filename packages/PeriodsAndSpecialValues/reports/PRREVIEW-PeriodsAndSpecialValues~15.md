# Review of PeriodsAndSpecialValues (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The change re-points five citations of AutomorphicGaloisRepresentationsPartII from its layer AG2.P to the section §AG2.P.4 (in PS.1.1, its *Needs:* line, the PS.1 Dependencies, the list of imports in Scope and ownership, and the supplier contract); §AG2.P.4 exists under that id and title on main and at this head, and states the `Weak` and all-place `Strict` predicates PS.1.1 uses, with the monodromy operator kept and the `D_pst` comparison at coefficient primes. The folder is unchanged since the previous review, which had no findings. The verdict is accepted: no findings, no small corrections, one format note on untouched text, nothing left for a human to decide. Also checked: every supplier citation of PS.1.1, the seeded sample in PS.8.16 (outside the change; it checks out), elaboration of the unchanged `Suggested.lean`, and the dependency check (no upward edge, no cycle).

## N01 — Untouched text: code-font names that the cited supplier does not declare

In PS.1.1 (README line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2508), `rankZeroSystem` is attributed to §1.7, and `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` to §1.15. None of these names occurs in that roadmap's README or `Suggested.lean`, or in this roadmap's `Suggested.lean`: §1.7 describes the rank-zero family and §1.15 the partial and full finite Euler products and the completion in prose. A reader who searches the supplier for the names finds nothing. Would prose ("the rank-zero family of §1.7", "the partial finite L-function of §1.15") suit, in a separate pull request?

## Verified sound

Earlier findings: the previous review (at 233ef48) had none; its one format note is N01 above, in untouched text, and stands unchanged.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.1.1 reciprocal adapter `P_v(T)=T^d Q_v(1/T)` against §1.15's `q^{ns}/Q(q^s)` | `Q=X−1`, q=2, s=2 | `P=1−T`, `P(1/4)⁻¹=4/3`; `4/(4−1)=4/3` | agree | none |
| Same, repeated root | `Q=(X−1)²`, q=2, s=2 | `(3/4)⁻²=16/9`; `16/3²=16/9` | agree | none |
| Cyclotomic family, geometric Frobenius, `HT(χ_cyc)=−1` | `Q_v=X−q_v⁻¹`, w=−2 | `P=1−q⁻¹T`; `L(s)=∏(1−p^{−1−s})⁻¹=ζ(s+1)`; half-plane `Re s>1+w/2=0` | consistent | none |
| §AG2.P.4 arithmetic-Frobenius adapter `X^n P(1/X)/P(0)` | `P=X−q⁻¹` | `(1−q⁻¹X)/(−q⁻¹)=X−q` | arithmetic Frobenius acts by q on ε; consistent | none |
| PS.1.1 bad factor needs N, which only all-place `Strict` of §AG2.P.4 carries | split Tate curve at p | with N: `(ker N)^I` one line, `P=1−T`, degree 1; without N: `(1−T)(1−pT)`, degree 2 | the citation of `Strict` is needed and suffices | none |
| PS.1.1 Check: conductor with discriminant | unit system over ℚ(i), over ℚ, rank 0 | `|Disc|=4`, f=(1), d=1: N=4; over ℚ: N=1; d=0: `4⁰=1` | agree with the Check | none |
| PS.1 Dependencies narrowed from AG2.P to §AG2.P.4 | every AG2 citation in PS.1 (README lines 211–466) | 3 occurrences (216, 248, 465), all §AG2.P.4 | complete | none |
| Seeded: "Fixed-fibre projective map", Park locators | Def. 3.1; Def. 4.8/Rem. 4.9; Thm 4.11; Cor. 4.12; Prop. 5.2 | Park lines 667 (p.433), 1173/1180 (p.442), 1233 (p.443), 1345 (p.445), 1568 (p.449); running heads 442, 443, 445, 449 read | locators exact; Thm 4.11 assumes `val γ ≤ 1/(p−1)`, `val ℏ>0` as used; Prop. 5.2 has `qΦ` against Fr | none |
| Seeded: "Residue coordinates and the small prime", `R=diag(1,−1,2,−6)D` | D of README line 1602 | rows `[1,−1,1,−1]`, `[0,1,−3,7]`, `[0,0,2,−12]`, `[0,0,0,6]`; `det D=1`, `det R=1·1·2·6=12`; `v₃=1`, `v_p=0` for p≥7 | agree | none |
| BCGP locator on changed line 216 | §2.8, pp.35–37 | §2.8 opens at BCGP line 1747 (p.35); Gamma factors for systems with an apparent Hodge structure at (2.8.4), line 1831 (p.37) | supported | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, on main and at this head, same title | yes: `Weak`; `Strict` at every finite v with N and `D_pst`; purity separate | the changed citation |
| PS.1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes (`#### 5.0d`) | yes: rank n≥1, any number field, `L_λ` without descent | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.6 | yes | yes: away-coefficient strictness | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.7 | yes | yes: rank-zero family, polynomial 1, empty Hodge multisets (prose; see N01) | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.15 | yes | yes: `L^S`, full finite product, convergence on `Re s>1+w/2` | unchanged |
| PS.1.1 | ArithmeticGaloisRepresentations §§2.4–2.6, §3.3 | yes | yes (as at the previous head; supplier text unchanged) | unchanged |
| PS.1.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes: Frobenius semisimplification | unchanged |
| PS.1.1 | AutomorphicLFunctionsAndLocalFactors AL.1, AL.4 | yes | yes | unchanged |
| PS.1 Dependencies; Scope and ownership; supplier contract | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes, as above | the changed citation |

- Source locators checked against the text: 7 (Park 6, BCGP 1); Park's printed pages read from its running heads.
- Cross-roadmap citations resolved: 11, on main (df43c4b) and at this head; this pull request leaves AutomorphicGaloisRepresentationsPartII and SmallRamificationAndAbelianVarietyBaseCases as on main, and its 11 changed lines in PotentialModularityAndCompatibleSystems lie outside §§1.6, 1.7 and 1.15's statements used here.
- Library: `Suggested.lean` unchanged since the merge base (0 declarations removed, added or restated); `lake env lean` on it: exit 0, 13 warnings, all `declaration uses sorry`.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only and raises no remark.
- Dependency check: `depcheck: 29 roadmaps, 155 edges, 0 problem(s)`.
- Record check: headings 0 removed, 0 added; no layer or item removed or renumbered; the supplier-contract heading keeps its words and anchor.
- Overlaps: the other open pull request that changes this README does so at lines 1828, 2343 (a new unit) and 2397, none of them a changed line here; the conflicts reported with it lie in two other folders. No ordering is needed for this folder.
- Downstream-use check: not part of a review of the change. The pull request's description covers this folder by its general sentence that citations naming a single section's title now name that section; the head agrees.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed sections (`AutomorphicSystemData` is owned by SmallRamificationAndAbelianVarietyBaseCases §5.0d, `Weak`/`Strict` by AutomorphicGaloisRepresentationsPartII §AG2.P.4, both cited; none of the three names either).

Source independence: changed passages only; 5 changed lines compared with 1 source (BCGP §2.8), none shared; the change adds only a section id to each line; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

## Not verifiable

- none: the locator on the changed lines (BCGP §2.8) and the seeded sample's locators (Park) were read at their places.

## Source issues

- **Misprint** in Park at Corollary 4.12, printed p. 445: the corollary refers to "Proposition 4.11" for the result the paper numbers Theorem 4.11 (p. 443); it should say Theorem 4.11; affects nothing.

## For the human reviewers

- none
