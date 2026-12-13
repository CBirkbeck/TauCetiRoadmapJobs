# Review of PeriodsAndSpecialValues (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `66d1f26`. The change re-points five citations of AutomorphicGaloisRepresentationsPartII from its layer AG2.P to the section §AG2.P.4 (in PS.1.1, its *Needs:* line, the PS.1 Dependencies, the list of imports in Scope and ownership, and the supplier contract). §AG2.P.4 has that id and title on main and at the merge base. It states the `Weak` and all-place `Strict` predicates that PS.1.1 uses, with the monodromy operator kept and the `D_pst` comparison at coefficient primes. No other section of PS.1 uses another part of AG2.P, so the narrower layer Dependencies are still complete. The verdict is accepted, with no findings and no small corrections, one format note on untouched text, and nothing left for a human to decide. Also checked: every supplier citation of PS.1.1, the seeded sample in PS.8.16 (outside the change; it checks out), elaboration of the unchanged `Suggested.lean`, and the dependency check, which reports no upward edge or cycle.

## N01 — Untouched text: code-font names that the cited supplier does not declare

In PS.1.1 (README line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2508), `rankZeroSystem` is attributed to §1.7, and `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §1.15. None of these names appears in that roadmap's README or `Suggested.lean` on main, or in this roadmap's `Suggested.lean`. §1.7 describes the rank-zero family in prose, and §1.15 describes the partial and full finite Euler products and the completion in prose. A reader who searches the supplier for these names finds nothing. Would describing them in prose ("the rank-zero family of §1.7", "the partial finite L-function of §1.15") suit, in a separate pull request?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.1.1 reciprocal adapter `P_v(T)=T^d Q_v(1/T)` on §AG2.P.4's trivial family | `Q=X−1`, q=2, s=2 | `P=1−T`; `P(1/4)⁻¹=4/3`; `q^s/Q(q^s)=4/(4−1)=4/3` | agree | none |
| Same, repeated root | `Q=(X−1)²`, q=2, s=2 | `(3/4)⁻²=16/9`; `16/(3)²=16/9` | agree | none |
| §AG2.P.4 cyclotomic family read through PS.1.1 | `Q_v=X−q_v⁻¹`, weight −2 | `P=1−q⁻¹T`; `L(s)=∏(1−p^{−1−s})⁻¹=ζ(s+1)=L(ℚ(1),s)`; half-plane `Re s>1+w/2=0` matches ζ(s+1) | consistent | none |
| §AG2.P.4 arithmetic-Frobenius adapter, cyclotomic | `X^n P(1/X)/P(0)` with `P=X−q⁻¹` | `(1−q⁻¹X)/(−q⁻¹)=X−q`: arithmetic Frobenius acts by q on ε | consistent with PS geometric convention | none |
| PS.1.1 bad factor needs `N`, which only all-place `Strict` carries | split Tate curve at p | with N: `(ker N)^I` is the eigenvalue-1 line, `P=1−T`, degree 1; without N: `(1−T)(1−pT)`, degree 2 | citing `Strict` of §AG2.P.4 is required and sufficient | none |
| PS.1.1 global conductor with discriminant | unit system over ℚ(i); over ℚ; rank 0 | `|Disc|=4`, f=(1), d=1, N=4; over ℚ N=1; d=0 gives `|Disc|⁰=1` | agree with Check | none |
| PS.1 Dependencies narrowed from AG2.P to §AG2.P.4 | every AG2 citation in PS.1 (README lines 211–466) | 3 occurrences (lines 216, 248, 465), all §AG2.P.4 | complete | none |
| Seeded: "Fixed-fibre projective map", Park locators | Def. 3.1; Def. 4.8/Rem. 4.9, Thm 4.11; Cor. 4.12; Prop. 5.2 | Park line 667 on p.433; lines 1173/1180 on p.442; line 1233 on p.443; line 1345 on p.445; line 1568 on p.449 (marker + 419 = printed page) | locators exact; Prop. 5.2 gives `ρ_S∘qΦ=Fr∘ρ_S`, the factor q as stated | none |
| Seeded: "Residue coordinates and the small prime", `R=diag(1,−1,2,−6)D` | D from README line 1602 | rows `[1,−1,1,−1]`, `[0,1,−3,7]`, `[0,0,2,−12]`, `[0,0,0,6]`; `det R=12=12·det D`; `v₃=1`, `v_p=0` for p≥7 | agree | none |
| BCGP locator on changed line 216 | §2.8, pp.35–37 | §2.8 opens on p.35 (BCGP line 1747); Gamma factors for systems with a geometric Hodge structure at (2.8.4), p.37 (line 1831) | supported | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, on main and at merge base, same title | yes: `Weak`, `Strict` at every finite v with N and `D_pst`; purity separate | the changed citation |
| PS.1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes (`#### 5.0d`) | yes: rank n≥1, any number field, `L_λ/E_λ` without descent, geometric Frobenius, `HT(χ_cyc)=−1` | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.6 | yes | yes: away-coefficient strictness, v∤ℓ only | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.7 | yes | yes: rank-zero family (prose; see N01) | unchanged |
| PS.1.1 | PotentialModularityAndCompatibleSystems §1.15 | yes | yes: `L^S`, full finite product, convergence on `Re s>1+w/2` | unchanged |
| PS.1.1 | ArithmeticGaloisRepresentations §§2.4–2.6, §3.3 | yes | yes: WD adapter, local factors, purity, conductor `a(r,N)` with `(ker N)^I` | unchanged |
| PS.1.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes: `WD = F-ss ∘ WD_full` | unchanged |
| PS.1.1 | AutomorphicLFunctionsAndLocalFactors AL.1, AL.4 | yes | yes: Hecke L-functions; local parameter comparison | unchanged |
| PS.1 Dependencies; Scope and ownership; supplier contract | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes, as above | the changed citation |

- Source locators checked against the text: 7 (Park 6, BCGP 1); the Park and BCGP printed pages read from their running heads.
- Cross-roadmap citations resolved: 11, on main at e313db8 and at this head (the folder's suppliers are unchanged by this pull request except citation rewrites elsewhere in PotentialModularityAndCompatibleSystems, which leave §§1.6, 1.7, 1.15 intact).
- Library: `Suggested.lean` unchanged since the merge base (0 declarations removed, added or restated); `lake env lean` on it: exit 0, 13 warnings, all `declaration uses sorry`, no errors.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only and raises no remark.
- Dependency check: `depcheck: 35 roadmaps, 179 edges, 0 problem(s)`.
- Record check: headings 0 removed, 0 added; no layer or item removed or renumbered; the supplier contract heading keeps its anchor.
- Overlaps: #4856 changes this README at lines 1828, 2343 (new PS.9.24) and 2397; #5417 at twelve *Needs:* lines in PS.1.5–PS.9; neither touches lines 216, 248, 465, 2404 or 2504, so no ordering is needed for this folder.
- Downstream-use check: not part of a review of the change.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed sections (`AutomorphicSystemData` is owned by SmallRamificationAndAbelianVarietyBaseCases §5.0d, `Weak`/`Strict` by AutomorphicGaloisRepresentationsPartII §AG2.P.4, both cited).

Source independence: changed passages only; 5 changed lines compared with 1 source (BCGP §2.8), sharing no run of more than three words; the change adds only section ids; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), Bloch–Kato (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001). It proves Borel's case and Brown's theorem on mixed Tate motives over ℤ (Brown, 2011). PS.1.1 supplies the motivic Euler products these statements use. Source: the README's summary and its references.

## Not verifiable

- none: the one locator on the changed lines (BCGP §2.8) and the seeded sample's locators (Park) were read at their places.

## Source issues

- **Misprint** in Park at Corollary 4.12, printed p. 445: the corollary, its proof and Remark 4.13 refer to "Proposition 4.11" for the result the paper numbers Theorem 4.11 (p. 443); it should say Theorem 4.11; affects nothing.

## For the human reviewers

- none
