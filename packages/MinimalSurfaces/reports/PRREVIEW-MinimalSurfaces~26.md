# Review of MinimalSurfaces (pull request #7019 at 635f4b1)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `cb36662`. The folder is identical to the one the previous review read, so the four completed *Needs* lines of 6.3a–6.3d were checked again entry by entry against the Check or comparison each covers, with the values recomputed; none of the newly cited sections cites 6.3a–6.3d, and every supplier citation on the four lines resolves on `main`. There are no findings, one small correction (the Dependencies paragraph of Layer 6 still says the layer is independent of Layers 2–5, which the new line of 6.3b contradicts) and two format notes, one about untouched text; all three are carried over from the previous review and none blocks. One fact is left for the human reviewers.

## C01 — The Dependencies of Layer 6 still call the layer independent of Layers 2–5, which the new *Needs* line of 6.3b contradicts

A reader who plans Layer 6 from its Dependencies paragraph will not see the edges the four *Needs* lines now list, and finds the paragraph disagreeing with 6.3b. The paragraph says "Independent of Layers 2–5." (Dependencies of Layer 6, line 1714), while the *Needs* line of 6.3b now ends "2.1 and the Examples of MS8 (Checks only)" (lines 1507–1508). The paragraph also omits the forward uses that 6.3c and 6.3d now list: the opening of MS7, 7.8 and the Examples of MS8. Every target of Layer 6 is still independent of Layers 2–5, so no stated result is affected.

A repair would be to replace the sentence with: "Independent of Layers 2–5, except that a Check of 6.3b uses 2.1; the Checks and comparisons of 6.3a–6.3d also use the opening of MS7, 7.8 and the Examples of MS8, none of which uses 6.3a–6.3d."

## N01 — The first two Checks of 6.3c use the equatorial sphere of 6.5, but the completed *Needs* line of 6.3c does not list 6.5

The value `−8π` needs `II = 0` and area `4π` for `S²_eq`, and `−16π` the same area; both facts come from 6.5, which 6.3a and 6.3d list for the same use. Writing "6.4, 6.5 and the opening of MS7 (Checks only)" (line 1574) would make the line match the description's account of it.

## N02 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true without it. Adding the binder would bring them into line with the README, in a separate pull request; the description lists this as left out on purpose.

## Previous findings

- The previous report raised no finding.
- Its C01 (the Dependencies paragraph of Layer 6) is not repaired: "Independent of Layers 2–5." still stands at line 1714. Carried as C01.
- Its N01 (6.5 missing from the *Needs* line of 6.3c) is not repaired: the line still ends "6.4 and the opening of MS7 (Checks only)." Carried as N01.
- Its N02 (no Hausdorff binder in 4.2 and 5.1) is not repaired, in untouched text. Carried as N02.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 6.3a Check ← 6.5 | `Sⁿ_eq ⊂ S^(n+1)` | nullity `n+1` | `ker(−Δ − n)` on the unit `Sⁿ`: degree-1 harmonics, `λ₁ = n`, dimension `n+1` | holds |
| 6.3a Check (covers) ← 6.3 | `{t=0} ⊂ T³/τ` | Σ nullity 0; the double cover has nullity 1 | harmonic functions on a flat torus are constant, so no odd ones: 0; `ker Δ` = constants: 1 | holds |
| 6.3b Check ← 2.1 | `f = x² − y²` | `8(y² − x²)` | `(1+4y²)·2 − 0 + (1+4x²)·(−2) = 8(y² − x²)` | holds |
| 6.3b Check ← Examples of MS8 | `z ↦ (z², z³)` | `u_z = ½z(2, −2i, 3z, −3iz)` | `∂_z Re f = f′/2`, `∂_z Im f = −i f′/2` with `f′ = 2z, 3z²`; `ψ(0) = (1, −i, 0, 0)` | holds |
| 6.3c Check ← 6.4 (and 6.5) | `S²_eq`, `V = e₄` | `Q_ρ(e₄,e₄) = −8π`; degree-2 cover `−16π` | `II = 0`, `Ric(ν,ν) = 2`, area `4π`: `−2·4π = −8π`; doubled: `−16π` | holds |
| 6.3c Check ← opening of MS7 | catenoid | last term `2 cosh⁻² v dv dθ = |A|² dμ` | `|A|² = 2 cosh⁻⁴ v`, `dμ = cosh² v dv dθ`: product `2 cosh⁻² v` | holds |
| 6.3d source (seeded) | [EM] Theorem 1.1, footnote 1, p. 1 | area index of a possibly branched minimal immersion of a closed surface, trivial ρ | Theorem 1.1: possibly branched, closed Riemann surface of genus g; footnote 1: dimension of a maximal negative-definite subspace (EM lines 27–48) | agrees |
| 6.3d Check ← 6.5 (`ℝP²`) | `S² → ℝP² ⊂ ℝP³` | index 1, `Q = −8π` on constants | eigenvalues `j(j+1) − 2`: `−2` (j=0, once), `0` (j=1); `−2·4π = −8π` | holds |
| 6.3d Check ← 6.5 (Clifford) | sine product on an `L`-square, modes `a, b` | negative iff `a² + b² < 2L²/π²` | `∫(φ_θ² + φ_ψ² − 2φ²) = (π²(a²+b²)/L² − 2)·L²/4` | holds |
| 6.3d comparison ← opening of MS7 | `B = ∅`, trivial ρ, two-sided, `V = φν` | MS7's scalar condition | `Q_ρ(φν) = ∫(|∇φ|² − (|A|² + Ric(ν,ν))φ²)`, same compactly supported test class | agrees |
| 6.3d cover remark | degree `d` holomorphic cover | pull-back multiplies `Q` by `d` | `Q(p*V) = d·Q(V)`; `d > 0`, so `Q(V) < 0 ⇒ Q(p*V) < 0`: stability passes down, not up (`S²_eq` in `S² × S¹` vs `S³` shows no converse is claimed) | holds |
| Cycle test of the new entries | 2.1, 6.4, 6.5, opening of MS7, 7.8, Examples of MS8 | "(Checks only)" or "(for the comparison only)" | no line of those sections, nor of Layers 2–5, names 6.3a–6.3d as a need | no cycle |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3b | HopfRinow Layer 1 | yes (completed roadmap, "Layer 1: the geodesic equation, the flow, and the exponential map") | yes: covariant derivative along a curve | citation unchanged by the diff |
| 6.3b | RiemannianGeometry §R4.3 | yes (item 3 of R4) | yes: universal covering manifold | citation unchanged |
| 6.3b | RiemannianGeometry §R5a | yes | yes: induced metric, normal bundle and connection | citation unchanged |
| 6.3b | RiemannianGeometry §R5a.2 | yes ("First variation and immersion examples") | yes: mean curvature and first variation | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §1.2 | yes | yes: embeddings, products, composition | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §2.4 | yes | yes: isothermal coordinates, Riemann surfaces | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §3.2 | yes | yes: regularity for `∂̄` | citation unchanged |
| 6.3b | PseudoholomorphicCurveAnalysis §3.5 | yes | yes: similarity principle | citation unchanged |
| 6.3c | RiemannianGeometry §R5b | yes | yes: polarized second variation of volume | citation unchanged |
| 6.3d | Surfaces §5.1 | yes ("Conformal rescaling") | yes: conformal invariance of Dirichlet energy | citation unchanged |
| 6.3d | Surfaces §6.2 | yes ("Removal of finitely many points") | yes: cutoffs at finitely many points | citation unchanged |

- Source locators checked against the text: 1 ([EM] Theorem 1.1 and footnote 1, printed p. 1). Of the seeded sample only 6.3d lies in the change; the other fourteen targets lie in untouched text the change does not affect.
- Tau Ceti declarations opened at the pin: `TauCeti.Manifold.integral_divergence_eq_zero` (`TauCeti/Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean`) and `TauCeti.UniversalCover.isLocalDiffeomorph_proj` (`TauCeti/Geometry/Manifold/Instances/UniversalCover.lean`); the other four names of 6.3b's line are unchanged since the previous review opened them.
- Cross-roadmap citations resolved on `main`: 11 (table), headings reopened this round.
- Automatic checks: all pass (the bare `import Mathlib` note is not a remark). The dependency check printed `depcheck: 40 roadmaps, 133 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing outside the pull request's own folders changes.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else. The file is unchanged since the merge base, so the one-tactic probe and the binder comparison of earlier reviews stand.
- Record: 11 layers at the merge base and at this head; no heading removed, added or retitled; no Lean declaration changed.
- Pull request text: the MinimalSurfaces row and the "Left out" item on the Hausdorff hypothesis agree with the diff and this head. Two sentences about other folders (the PolynomialsOverFiniteFields row; SolvingPolynomialEquationsByRadicals as left out) do not describe head 635f4b1, where the first folder is unchanged and the second is changed; the branch has three later commits (tip d77f5ab) that make both true and leave this folder untouched, so no remark is made.
- Overlaps: no other open pull request changes this folder; no cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main), Surfaces (main), PositiveMass (main and this pull request's head); nothing shared. The objects of 6.3a–6.3d (bumpy metrics, branched and equivariant minimal immersions, their second variation and index) are owned here only.

Source independence: changed passages only. 5 passages compared with 1 source: the four changed *Needs* lines, which cite no source, and the source line of 6.3d against [EM] Theorem 1.1; none shared. Largest share: [Chodosh], 60 of 175 bracketed citations (count of the previous review; the README's citations are unchanged). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach Choi–Schoen's compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983); 6.3a is White's bumpy-metrics notion (2017); 6.3b–6.3d set up the branched area index of Ejiri–Micallef (2008), which Poincare3D §9.5 uses for branched minimal spheres. Rests on the README, its References, and EM as read.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- [Simons] §5, the source of 6.5, which the new entries cite for Checks: no legal copy (Ann. of Math. 88). The values the Checks take from 6.5 were recomputed instead (table).

## Source issues

- none

## For the human reviewers

- [Chodosh], the source with the largest share of the locators (60 of 175), is a set of lecture notes on its author's page, not a refereed text; 6.3b cites it beside the refereed [EM].
