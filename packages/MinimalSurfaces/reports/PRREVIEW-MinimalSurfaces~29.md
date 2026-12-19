# Review of MinimalSurfaces (pull request #7207 at 11f636f)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `f50dae0`. The change is one added scope bullet, and this folder is the same as at the head the last review read. The bullet's mathematics holds: 7.6 is Bernstein's theorem over `ℝ²`, the theorem holds over `ℝⁿ` for `n ≤ 7` and fails at `n = 8`, and MinimalConesAndBernsteinProblem divides the ownership the same way in its own scope section. There are no findings. The last review's two small corrections and its format note are not repaired and are repeated: the bullet's list of what that roadmap cites leaves out 7.6, the Downstream consumers section still says no roadmap on main uses this one, and two Lean statements lack a Hausdorff binder (untouched text). Nothing is left for the human reviewers to decide.

## C01 — The new bullet's list of what MinimalConesAndBernsteinProblem cites leaves out 7.6

The list tells a maintainer which items another roadmap depends on. Someone who changes 7.6 or renames its Lean statement would not learn from it that the other roadmap names that statement. The bullet ends "That roadmap cites 2.1, 2.2, 3.5 and 7.3" (Scope and ownership, line 125). Those four are exactly the sections on its *Needs:* lines (§3.1, §3.2, §3.4, §4.2). It also cites 7.6: in §4.4, where it names `exists_affine_of_minimalSurfaceEquation` and says the two proofs are independent, in its scope section, and under its supplier contracts ("§7.6: Bernstein's theorem over `ℝ²`, with which §4.4 agrees").

You could write "That roadmap builds on 2.1, 2.2, 3.5 and 7.3, and compares its Bernstein theorem with 7.6", or simply add 7.6 to the list.

## C02 — Downstream consumers still says that no roadmap on main uses this sub-roadmap, which the new bullet contradicts

The new bullet says MinimalConesAndBernsteinProblem uses 2.1, 2.2, 3.5 and 7.3. The Downstream consumers section (line 2734) still opens "No roadmap on main consumes this sub-roadmap" and names only the external results of [CM4]. Once the pull request merges, that sentence is false. It is already out of date on main: CanonicalModelsAndGonality cites 10.3 and 10.4 on its *Needs:* lines in Layer 8 (the scope section of this README names its §8.4), and Poincare3D §9.5 uses 6.3b.

A repair would replace that first sentence with a list of these consumers and the items each one uses. The rest of the paragraph can stay as it is.

## N01 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume that the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but not `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements remain true without that assumption. Adding the binder in a separate pull request would make them match the README.

## Previous findings

- The previous report (at `d33daa9`) raised no finding. This folder has not changed since that head; the commits since then change only AllenCahnPhaseTransitions and FlatLevelSetsInPhaseTransitions.
- Its C01 is not repaired: the bullet still ends "That roadmap cites 2.1, 2.2, 3.5 and 7.3" (line 125). Repeated as C01.
- Its C02 is not repaired: line 2734 still reads "No roadmap on main consumes this sub-roadmap". Repeated as C02.
- Its N01 (no Hausdorff binder in 4.2 and 5.1) is not repaired. It lies in untouched text and is repeated as N01.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| Added: 7.6 is Bernstein's theorem over `ℝ²` | `u = ax+by+c`, `u = xy`, `u = x²−y²` | 7.6 and `exists_affine_of_minimalSurfaceEquation` on `ℝ × ℝ`: every entire `C²` solution is affine | left side of the equation: `0`; `(1+x²)·0 − 2xy·1 + (1+y²)·0 = −2xy`; `(1+4y²)·2 + (1+4x²)(−2) = 8(y²−x²)` | holds; the Checks of 7.6 give the same values |
| 7.6 (seeded sample; the bullet describes it) | [White, Theorem 29]; [Chodosh, Theorem 25.1] | complete two-sided stable minimal surface in `ℝ³` is a plane; entire solutions over `ℝ²` are affine | White line 1422: complete, stable, orientable, in `ℝ³`, a plane, credited to dCP, FCS, Pogorelov; Chodosh line 2745: entire solution on `ℝ²` is affine, by area minimization | supported; in `ℝ³` orientable and two-sided agree |
| Added: Bernstein's theorem for `n ≤ 7` | `n = 1, 7, 8` | MinimalConesAndBernsteinProblem §4.4, `1 ≤ m ≤ 7`; "for `m ≥ 8` the statement is false (§5.4)" | `n = 1`: `u″ = 0`; minimizing cones in `ℝⁿ` flat for `n ≤ 7`; `n = 8`: Simons cone in `ℝ⁸` | threshold 7 is right |
| Added: the BDG entire graph over `ℝ⁸` | that roadmap's §§5.3–5.4 | non-affine entire solution on `ℝ⁴ × ℝ⁴` | domain dimension `4 + 4 = 8`, the bullet's `n` | agrees |
| Added: gradient estimate without an assumed gradient bound | `u = ⟪a, x⟫` | 2.2 assumes `|Du| ≤ M`; that roadmap's §3.2 has no gradient hypothesis | 2.2: both sides `0` for `k ≥ 2`; §3.2: `‖a‖ ≤ C₁ exp(C₂‖a‖)` | the division is consistent |
| Added: "cites 2.1, 2.2, 3.5 and 7.3" | its *Needs:* lines and citations | §3.1→2.1; §3.2→2.2, 3.5, 7.3; §3.4→2.1, 2.2; §4.2→7.3 | plus 7.6 in §4.4 (line 690), scope (line 857) and supplier contracts (line 935) | *Needs:* set exact; 7.6 missing: C01 |
| Added: ownership of entire graphs, `n ≥ 3` | its scope, lines 855–859 | owns `m ≥ 3` and the cone proof for `m ≤ 7`; leaves 7.6 here | same division as the bullet; `m = 2` stated in both with independent proofs | no second owner |
| Affected: Downstream consumers | head with this pull request merged | "No roadmap on main consumes this sub-roadmap" | MinimalConesAndBernsteinProblem 2.1, 2.2, 3.5, 7.3; CanonicalModelsAndGonality 10.3, 10.4; Poincare3D 6.3b | false after merge: C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §3.2 | yes (this pull request) | yes: interior gradient estimate, no gradient hypothesis | named as owner, not as supplier |
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §4.4 | yes | yes: `1 ≤ m ≤ 7` | owner |
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §§5.3–5.4 | yes | yes: entire non-affine solution over `ℝ⁸` | owner |
| Scope bullet on 7.6 | this README, 2.1, 2.2, 3.5, 7.3 | yes | yes | the reverse use is that roadmap's to review |

- Source locators checked against the text: 2, for the one seeded target the change touches (7.6): White, Theorem 29 (read in arXiv:1308.3325v4) and Chodosh, Theorem 25.1 (the author's page; the copy is dated 15 September 2025, as the README says). The other fourteen seeded targets (2.3, 2.6, 3.6, 5.5, 6.1, 6.2, 6.3a, 6.5, 7.7, 8.2, 9.2, 9.3, 11.1, 12.1) lie in untouched text the change does not affect. The README marks no locator as unverified.
- Record: the diff only inserts 5 lines (Scope and ownership, lines 121–125). Merge base and head both have 11 layers; no heading or Lean declaration is removed, added or changed.
- Cross-roadmap citations resolved: the sections the bullet names, at this head; the reverse citations of MinimalConesAndBernsteinProblem (README lines 88, 464, 486–499, 555, 620, 639, 690, 855–859, 931–935); the consumers on main, CanonicalModelsAndGonality (lines 1594, 1609, 1647) and Poincare3D (lines 1071, 1099).
- Library: `exists_affine_of_minimalSurfaceEquation` read in this folder's `Suggested.lean` (on `ℝ × ℝ`, `ContDiff ℝ 2`, conclusion `u (x, y) = a * x + b * y + c`), as the README's 7.6 states it.
- Automatic checks: all pass; the bare `import Mathlib` note produces no remark. Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else. The file is unchanged since the merge base, so no binder comparison or one-tactic probe was repeated.
- Outside the folder the pull request changes only its own folders (MinimalConesAndBernsteinProblem, AllenCahnPhaseTransitions, FlatLevelSetsInPhaseTransitions, GeometricCurrents). The other open pull request that changes this folder, #7019, merges cleanly with this one, and the description says the two have no fixed order.
- Pull request text: the sentence about this folder ("gains a scope sentence saying that its Bernstein theorem is the one over `ℝ²` and that entire graphs over `ℝⁿ`, `n ≥ 3`, belong to `MinimalConesAndBernsteinProblem`") matches the diff.

Overlap check: read MinimalConesAndBernsteinProblem (this pull request), RiemannianGeometry, Surfaces and PositiveMass (main), MinimalSurfacesInThreeManifolds and MeanCurvatureFlowDictionary (open). One object is shared: Bernstein's theorem over `ℝ²`. This roadmap owns it (7.6); MinimalConesAndBernsteinProblem §4.4 states the case `m = 2` of its own theorem and cites 7.6 for it. Entire graphs over `ℝⁿ` for `n ≥ 3`, the gradient estimate without a gradient bound and the BDG graph belong to MinimalConesAndBernsteinProblem alone.

Source independence: changed passages only. 1 passage (the added bullet) compared; it cites no source and consists of theorem names, so it shares no wording with any. The statement of 7.6 was also set beside White, Theorem 29 and Chodosh, Theorem 25.1: no shared wording beyond the statement of a dozen words. Largest share of the locators is still [Chodosh]; the change adds none. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 lead to Choi–Schoen's compactness theorem (Invent. Math. 1985). 7.4–7.5 give Schoen's curvature estimate (1983), from which 7.6 derives Bernstein's theorem over `ℝ²` (Fischer-Colbrie–Schoen 1980, do Carmo–Peng 1979, Pogorelov 1981). The higher-dimensional Bernstein problem of Bombieri–De Giorgi–Giusti (1969) builds on 2.1, 2.2, 3.5 and 7.3. This rests on the README and its References.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- [CM, §1.5], the first source of 7.6: the book (AMS Graduate Studies in Mathematics 121) has no legal open copy, so the locator was not opened. The statement of 7.6 was checked against its other two sources.

## Source issues

- none

## For the human reviewers

- none
