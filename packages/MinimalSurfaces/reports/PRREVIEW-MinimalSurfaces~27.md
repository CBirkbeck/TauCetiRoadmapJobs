# Review of MinimalSurfaces (pull request #7207 at d33daa9)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `f50dae0`. The change adds one scope bullet. Its mathematics holds: Bernstein's theorem in 7.6 is the theorem over `ℝ²`, the theorem holds over `ℝⁿ` for `n ≤ 7` and fails at `n = 8`, and the bullet divides ownership with MinimalConesAndBernsteinProblem the same way that roadmap's own scope section does. There are no findings. There are two small corrections, both about bookkeeping: the bullet's list of the sections that roadmap cites leaves out 7.6, and the Downstream consumers section still says no roadmap on main uses this one. There is one format note on untouched text, carried over from the last review. Nothing is left for the human reviewers to decide.

## C01 — The new bullet's list of what MinimalConesAndBernsteinProblem cites leaves out 7.6

The list is meant to tell a maintainer which items another roadmap depends on. Someone who changes 7.6 or renames its Lean statement would not learn from it that the other roadmap names that statement. The bullet ends "That roadmap cites 2.1, 2.2, 3.5 and 7.3" (Scope and ownership, line 125). Those four are exactly the sections on its *Needs:* lines (§3.1, §3.2, §3.4, §4.2). That roadmap also cites 7.6 in its summary, in §4.4, where it names `exists_affine_of_minimalSurfaceEquation` and compares its own proof with the one here, and under its supplier contracts ("§7.6: Bernstein's theorem over `ℝ²`, with which §4.4 agrees").

You could write "That roadmap builds on 2.1, 2.2, 3.5 and 7.3, and compares its Bernstein theorem with 7.6", or simply add 7.6 to the list.

## C02 — Downstream consumers still says that no roadmap on main uses this sub-roadmap, which the new bullet contradicts

The new bullet says MinimalConesAndBernsteinProblem uses 2.1, 2.2, 3.5 and 7.3. The Downstream consumers section (line 2734) still opens "No roadmap on main consumes this sub-roadmap" and names only the external results of [CM4]. Once the pull request merges, that sentence is false. It was already out of date on main: CanonicalModelsAndGonality cites 10.3 and 10.4 on its *Needs:* lines in Layer 8 (the scope section of this README names its §8.4), and Poincare3D §9.5 uses 6.3b.

A repair would replace that first sentence with a list of these consumers and the items each one uses. The rest of the paragraph can stay as it is.

## N01 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume that the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but not `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements remain true without that assumption. Adding the binder in a separate pull request would make them match the README.

## Previous findings

- The previous report was of another pull request that changes this folder, #7019, at its head. It raised no finding.
- Its C01 (the Dependencies of Layer 6) and N01 (6.5 missing from the *Needs* line of 6.3c) are about text that #7019 adds. That text is not in this head, which branches from `main`. Here 6.3b–6.3d cite nothing from Layers 2–5 (lines 1503–1510, 1577, 1623), so "Independent of Layers 2–5." (line 1716) is accurate. Neither remark applies.
- Its N02 (no Hausdorff binder in 4.2 and 5.1) is not repaired. It sits in untouched text and is carried over as N01.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| Added: 7.6 is Bernstein's theorem over `ℝ²` | `u = ax+by+c`, `u = xy`, `u = x²−y²` | 7.6 and `exists_affine_of_minimalSurfaceEquation` on `ℝ × ℝ`: every entire `C²` solution is affine | equation's left side: `0`; `−2xy`; `(1+4y²)·2 + (1+4x²)(−2) = 8(y²−x²)` | holds; 7.6 also contains the stable-rigidity theorem in `ℝ³`, which the bullet does not claim to describe |
| Added: Bernstein's theorem for `n ≤ 7` | `n = 1, 7, 8` | MinimalConesAndBernsteinProblem §4.4, `1 ≤ m ≤ 7` | `n = 1`: `u″ = 0`; the blow-down is `C × ℝ` with `C` a minimizing cone in `ℝⁿ`, flat for `n ≤ 7` (Simons); `n = 8`: Simons cone in `ℝ⁸` | the threshold 7 is right |
| Added: the BDG entire graph over `ℝ⁸` | that roadmap's §5.3 and §5.4 | `EuclideanSpace ℝ (Fin (4 + 4))`, graph in `ℝ⁹` | domain dimension `4 + 4 = 8`, the same as the bullet's `n` (2.1: `Ω ⊂ ℝⁿ`, graph in `ℝ^(n+1)`) | agrees |
| Added: gradient estimate without an assumed gradient bound | `u = ⟪a, x⟫` | 2.2 assumes `|Du| ≤ M`, `k ≥ 2`; that roadmap's §3.2 has no gradient hypothesis, `m ≥ 1` | 2.2: both sides `0` for `k ≥ 2`; §3.2: `‖a‖ ≤ C₁ exp(C₂‖a‖)` | the division is consistent |
| Added: "cites 2.1, 2.2, 3.5 and 7.3" | its *Needs:* lines and citations | §3.1→2.1; §3.2→2.2, 3.5, 7.3; §3.4→2.1, 2.2; §4.2→7.3 | plus 7.6 in its summary, in §4.4 and in its supplier contracts | the *Needs:* set is exact, but 7.6 is missing: C01 |
| Added: ownership of entire graphs, `n ≥ 3` | its scope, lines 836–858 | owns `m ≥ 3` and the cone proof for `m ≤ 7`; gives 7.6 to this roadmap | the same division as the bullet; `m = 2` is stated in both, with independent proofs, as its §4.4 says | no second owner |
| 7.3 as that roadmap uses it | graph `u`, `ν = (−∇u, 1)/v` | `J⟨ν,e⟩ = 0`, `J = Δ + |A|²` in `ℝ^(n+1)` | `⟨ν,e⟩ = 1/v`; `h = e^(−w)`: `Δh = e^(−w)(|∇w|² − Δw) = −|A|²h`, so `Δw = |A|² + |∇w|²` | agrees with its §3.2 |
| Affected: Downstream consumers | head with this pull request merged | "No roadmap on main consumes this sub-roadmap" | MinimalConesAndBernsteinProblem uses 2.1, 2.2, 3.5, 7.3 (new); CanonicalModelsAndGonality 10.3, 10.4; Poincare3D §9.5 uses 6.3b | false: C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §3.2 | yes (this pull request) | yes: the Bombieri–De Giorgi–Miranda estimate, no gradient hypothesis | named as owner, not as supplier |
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §4.4 | yes | yes: `1 ≤ m ≤ 7`, by §§3.1, 4.1 and 4.3 | owner |
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §§5.3–5.4 | yes | yes: smooth entire solution on `ℝ⁴ × ℝ⁴`, not affine | owner |
| Scope bullet on 7.6 | this README, 2.1, 2.2, 3.5, 7.3 | yes | yes: 2.1 both forms; 2.2 under `|Du| ≤ M`; 3.5 mean value; 7.3 `J⟨ν,e⟩ = 0` | the reverse use is that roadmap's to review |

- Source locators checked against the text: none. The added bullet cites no source, and none of the fifteen seeded targets (2.4, 2.6, 3.2, 3.6, 4.2, 5.2, 6.3b, 6.3d, 7.1, 8.3, 9.3, 10.5, 11.1, 11.3, 12.1) is in the changed text or in text the change affects. The README marks no locator as unverified.
- Record: the diff only inserts 5 lines (Scope and ownership, lines 121–125). The merge base and the head both have 11 layers, with no heading removed, added or retitled and no Lean declaration changed.
- Cross-roadmap citations resolved: the 4 sections the bullet names, at this head; the reverse citations of MinimalConesAndBernsteinProblem (README lines 88, 464, 486–499, 555, 620, 639, 690, 855–858, 931–935); and the consumers on main, CanonicalModelsAndGonality (lines 1594, 1609, 1647) and Poincare3D (§9.5, lines 1071, 1099).
- Library: `exists_affine_of_minimalSurfaceEquation` was read in this folder's `Suggested.lean`; `exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven` and `exists_minimalSurfaceEquation_simons` in that roadmap's file. The namespaces differ (`TauCetiRoadmap.RiemannianGeometry.MinimalSurfaces`, `TauCetiRoadmap.MinimalConesAndBernsteinProblem`), so no fully qualified name is declared twice.
- Automatic checks: all pass. The bare `import Mathlib` note produces no remark. The dependency check printed `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`, with no UPWARD or CYCLE line: the new bullet names a consumer, not a supplier.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else. The file has not changed since the merge base, so the earlier binder comparison and one-tactic probe still stand.
- Outside the folder, the pull request changes only its own folders (MinimalConesAndBernsteinProblem, AllenCahnPhaseTransitions, FlatLevelSetsInPhaseTransitions and GeometricCurrents). The other open pull request that changes this folder, #7019, merges cleanly with this one.
- Pull request text: the sentence about this folder ("gains a scope sentence saying that its Bernstein theorem is the one over `ℝ²` and that entire graphs over `ℝⁿ`, `n ≥ 3`, belong to `MinimalConesAndBernsteinProblem`") matches the diff.

Overlap check: read MinimalConesAndBernsteinProblem (this pull request), RiemannianGeometry, Surfaces and PositiveMass (main), MinimalSurfacesInThreeManifolds (open) and MeanCurvatureFlowDictionary (open); also searched all open and main roadmaps for the Bernstein problem and the Bombieri–De Giorgi–Giusti and Bombieri–De Giorgi–Miranda results. One object is shared: Bernstein's theorem over `ℝ²`. This roadmap owns it (7.6), and MinimalConesAndBernsteinProblem §4.4 restates it as the case `m = 2` with an independent proof that it cites against 7.6. Entire graphs over `ℝⁿ` for `n ≥ 3`, the gradient estimate and the BDG graph belong to MinimalConesAndBernsteinProblem alone.

Source independence: changed passages only. 1 passage (the added five-line bullet) was compared; it cites no source and consists of the names of theorems, so it shares no wording with any source. The largest share of the locators is still [Chodosh], 59 of 197 bracketed citations by count at this head; the change adds none. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 lead to Choi–Schoen's compactness theorem (Invent. Math. 1985). 7.4–7.5 give Schoen's curvature estimate (1983), from which 7.6 derives Bernstein's theorem over `ℝ²` (Fischer-Colbrie–Schoen 1980, do Carmo–Peng 1979, Pogorelov 1981). The higher-dimensional Bernstein problem of Bombieri–De Giorgi–Giusti (1969) builds on 2.1, 2.2, 3.5 and 7.3. This rests on the README and its References.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- none: the change cites no source.

## Source issues

- none

## For the human reviewers

- none
