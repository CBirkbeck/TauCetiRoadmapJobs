# Review of MinimalSurfaces (pull request #7019 at 56298b1)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `cb36662`. The four completed *Needs* lines of 6.3a–6.3d were checked one entry at a time against the Check or comparison each entry covers, with the values recomputed. None of the newly cited sections (2.1, 6.4, 6.5, the opening of MS7, 7.8, the Examples of MS8) cites 6.3a–6.3d, so there is no cycle, and every supplier citation on the four lines resolves on `main`. There are no findings, one small correction (the Dependencies paragraph of Layer 6 still says the layer is independent of Layers 2–5, which the new line of 6.3b contradicts) and two format notes, one of them about untouched text; none blocks. One fact is left for the human reviewers.

## C01 — The Dependencies of Layer 6 still call the layer independent of Layers 2–5, which the new *Needs* line of 6.3b contradicts

A reader who plans Layer 6 from its Dependencies paragraph will not see the edges that the four *Needs* lines now list, and will find the paragraph disagreeing with 6.3b. The paragraph ends "Independent of Layers 2–5." (Dependencies of Layer 6, line 1714). The *Needs* line of 6.3b now ends "2.1 and the Examples of MS8 (Checks only)" (lines 1507–1508). The paragraph also does not mention the forward uses that 6.3c and 6.3d now list: the opening of MS7, 7.8 and the Examples of MS8. Every target of Layer 6 is still independent of Layers 2–5, so no stated result is affected.

A repair would be to replace the sentence with: "Independent of Layers 2–5, except that a Check of 6.3b uses 2.1; the Checks and comparisons of 6.3a–6.3d also use the opening of MS7, 7.8 and the Examples of MS8, none of which uses 6.3a–6.3d."

## N01 — The first two Checks of 6.3c use the equatorial sphere of 6.5, but the completed *Needs* line of 6.3c does not list 6.5

The value `−8π` needs `II = 0` and area `4π` for `S²_eq`, and `−16π` needs the same area; both facts come from 6.5. 6.3a and 6.3d list 6.5 for the same use. Writing "6.4, 6.5 and the opening of MS7 (Checks only)" (line 1574) would make the line match the description's account of it.

## N02 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume the source surface is Hausdorff

This is carried over from the previous review: `range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true without it. Adding the binder would bring them into line with the README, in a separate pull request.

## Previous findings

- The previous report raised no finding.
- Its N01 (the Checks and comparisons of 6.3a–6.3d use sections their *Needs* lines do not list) is repaired: "*Needs:* 6.1, 6.3; 6.5 (Checks only)." (6.3a); "2.1 and the Examples of MS8 (Checks only)" (6.3b); "6.5 (Checks only); the opening of MS7 and 7.8 (for the comparison only)" (6.3d). 6.3c also gains "6.4 and the opening of MS7 (Checks only)". The repair leaves C01 and N01 above.
- Its N02 (no Hausdorff binder in 4.2 and 5.1) is not repaired. The description lists it as left out because it changes a Lean statement, and it is carried as N02.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 6.3a Check ← 6.5 | `Sⁿ_eq ⊂ S^(n+1)` | nullity `n+1` | `ker(−Δ − n)` on unit `Sⁿ` = degree-1 harmonics, `λ₁ = n`, dimension `n+1` | holds |
| 6.3a Check (covers) ← 6.3 | `{t=0} ⊂ T³/τ`, `τ = (x+½, y, −t)` | Σ nullity 0; the cover has nullity 1 | harmonic functions on the flat torus are constant, hence τ-even: 0 odd; `ker Δ` = constants: 1 | holds |
| 6.3b Check ← 2.1 | `f = x² − y²` | left-hand side `8(y² − x²)` | `(1+f_y²)f_xx − 2f_xf_yf_xy + (1+f_x²)f_yy = 2(1+4y²) − 2(1+4x²)`; the second form of 2.1 | holds |
| 6.3b Check ← Examples of MS8 | `z ↦ (z², z³)` | `u_z = ½z(2, −2i, 3z, −3iz)`, T̄₀ = `ℂ × {0}` | `∂_z Re f = f′/2`, `∂_z Im f = −i f′/2`; `ψ(0) = (1, −i, 0, 0)` | holds |
| 6.3c Check ← 6.4 | `S²_eq`, `V = e₄` | `Q_ρ(e₄,e₄) = −8π`, "the value of 6.4" | `q = −Σ_i K(e₄,e_i) dμ = −2 dμ`, area `4π`; 6.4's Check gives `Q(1) = −∫ 2 = −8π` | holds |
| 6.3c Check ← opening of MS7 | catenoid, `ν = (−cos θ, −sin θ, sinh v)/cosh v` | `⟨(D_z ũ_z)^⊥,ν⟩ = −½`; last term `2 cosh⁻² v dv dθ` | ν is a unit vector, `⟂ ũ_v, ũ_θ`; `¼(−1 − 1 − 0) = −½`; `(8/cosh² v)·¼ = 2 sech² v = |A|² cosh² v` | holds |
| 6.3d source (seeded) | [EM] Theorem 1.1, footnote 1, p. 1 | the area index of a possibly branched minimal immersion of a closed surface, trivial ρ | Theorem 1.1: possibly branched, closed Riemann surface; footnote 1: dimension of a maximal negative-definite subspace (EM lines 27–48) | agrees |
| 6.3d Check ← 6.5 (`ℝP²`) | `S² → ℝP² ⊂ ℝP³` | index 1, `Q = −8π` on the constants | eigenvalues `j(j+1) − 2`: −2 (j=0, once), 0 (j=1); `−2·4π = −8π` | holds |
| 6.3d Check ← 6.5 (Clifford) | lift to ℂ | `Q = ∫(φ_θ² + φ_ψ² − 2φ²)`; negative iff `a² + b² < 2L²/π²` | `|∇φ|² = 2(φ_θ²+φ_ψ²)`, `dμ = ½dθdψ`, potential 4; sine products give `(π²(a²+b²)/L² − 2)L²/4` | holds |
| 6.3d Check ← 6.3c | degree-2 covers | stable in `S² × S¹`, `−16π` in `S³` | `Rm(∂_θ,·,·,∂_θ) = 0`, `II = 0`, so `Q = ∫(φ_x²+φ_y²) ≥ 0`; `−2·8π = −16π` | holds |
| 6.3d comparison ← opening of MS7 | `B = ∅`, trivial ρ, two-sided, `V = φν` | MS7's scalar condition | `Q_ρ(φν) = ∫(|∇φ|² − (|A|² + Ric(ν,ν))φ²)`, with the same compactly supported test class | agrees |
| 6.3d comparison ← 7.8 | one-sided `ℝP² ⊂ ℝP³` | names 7.8's notion and claims no equality | 7.8 is stronger than 6.3 on one-sided Σ (7.8's comparison and Checks) | consistent |
| Cycle test of the new entries | 2.1, 6.4, 6.5, opening of MS7, 7.8, MS8 | marked "(Checks only)" or "(for the comparison only)" | their *Needs* lines: R5a; 6.3, R7; 6.1, 6.3, R5a.4, R5c, R7.0, R8.2; R5b, 6.3; 6.3, R5b, R5a.2; Layers 2–5: none cites 6.3a–6.3d | no cycle |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3b | HopfRinow Layer 1 | yes (completed roadmap, Layer 1) | yes: covariant derivative along a curve | citation unchanged |
| 6.3b | RiemannianGeometry §R4.3 | yes (item 3 of R4) | yes: universal covering manifold, pulled-back atlas | citation unchanged |
| 6.3b | RiemannianGeometry §R5a | yes | yes: induced metric, normal bundle, normal connection | citation unchanged |
| 6.3b | RiemannianGeometry §R5a.2 | yes | yes: `H = tr B/m`, consistent with `(D_x u_x + D_y u_y)^⊥/(2λ)` | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §1.2 | yes | yes: embeddings, products, composition | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §2.4 | yes | yes: isothermal coordinates, Riemann surfaces | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §3.2 | yes | yes: regularity for `∂̄` | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §3.5 | yes | yes: similarity principle | citation unchanged |
| 6.3c | RiemannianGeometry §R5b | yes | yes: polarized second variation of volume | citation unchanged |
| 6.3d | Surfaces §5.1 | yes | yes: conformal invariance of Dirichlet energy | citation unchanged |
| 6.3d | Surfaces §6.2 | yes | yes: cutoffs at finitely many points | citation unchanged |

- Source locators checked against the text: 1 (EM Theorem 1.1 and footnote 1, printed p. 1, in arXiv:0708.2188v1 as the References give it). Of the seeded sample only 6.3d lies in the change; the other fourteen targets lie in untouched text the change does not affect.
- Tau Ceti declarations opened at the pin: 6. `TauCeti.UniversalCover` (`TauCeti/AlgebraicTopology/UniversalCover/Basic.lean:70`); `instChartedSpace`, `instIsManifold` and `isLocalDiffeomorph_proj` (`TauCeti/Geometry/Manifold/Instances/UniversalCover.lean:95, 99, 103`); `deckFundamentalGroupEquiv`, `≃* (FundamentalGroup X x₀)ᵐᵒᵖ` as 6.3b says (`TauCeti/AlgebraicTopology/UniversalCover/Deck/FundamentalGroup/UniversalCover.lean:117`); `TauCeti.Manifold.integral_divergence_eq_zero` (`TauCeti/Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean:146`).
- Cross-roadmap citations resolved on `main`: 11 (table). The six internal sections that the new entries name were each read.
- Automatic checks: all pass; the bare `import Mathlib` note is not a remark. The dependency check printed `depcheck: 41 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing outside the pull request's own folders changes.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else. The file is unchanged since the merge base, so the one-tactic probe and the binder comparison of earlier reviews stand.
- Record: 11 layers at the merge base and at this head; no heading removed, added or retitled; no Lean declaration changed.
- Pull request text: the MinimalSurfaces row ("The *Needs* lines of 6.3a–6.3d list the sections their Checks and comparisons use") and the "Left out" item (the Hausdorff hypothesis of 4.2 and 5.1) were compared with the diff and with this head. The title's "fifteen roadmaps" matches the fifteen changed folders. The description says these are revisions of roadmaps on `main` and that no target changes, which holds for this folder; apart from the gap N01 notes in 6.3c, no sentence is contradicted.
- Overlaps: no other open pull request changes this folder; no cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main), Surfaces (main), PositiveMass and Varifolds (this pull request's heads), Poincare3D (this pull request's head), MeanCurvatureFlowDictionary (its open head). The objects of 6.3a–6.3d (bumpy metrics, branched and equivariant minimal immersions, their second variation and index) are owned here only: Poincare3D cites §6.3b, Varifolds cites 6.3b and 3.3, and RiemannianGeometry points to 6.3c–6.3d. Nothing else is shared.

Source independence: changed passages only. 5 passages were compared with 1 source: the four changed *Needs* lines, which cite no source, and the source line of 6.3d against EM Theorem 1.1. Nothing is shared. Largest share: [Chodosh], 60 of 175 bracketed citations. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach Choi–Schoen's compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983) by Lynch's route; 6.3a is White's bumpy-metrics notion (2017); 6.3b–6.3d set up the branched area index of Ejiri–Micallef (2008), and Poincare3D §9.5 uses 6.3b for branched minimal spheres. Rests on the README, its References, and EM and WhiteBumpy as read.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- [Simons] §5, the source of 6.5, which the new entries cite for Checks: no legal copy (Ann. of Math. 88). The values the Checks take from 6.5 were recomputed instead (table).

## Source issues

- none

## For the human reviewers

- [Chodosh], the source with the largest share of the locators (60 of 175), is a set of lecture notes on its author's page (version of 15 September 2025), not a refereed text; 6.3b cites it beside the refereed [EM].
