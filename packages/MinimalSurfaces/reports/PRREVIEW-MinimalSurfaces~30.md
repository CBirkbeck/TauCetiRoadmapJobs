# Review of MinimalSurfaces (pull request #7207 at 7a082a3)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `11f636f`, with no findings. Both small corrections of the previous review are repaired: the scope bullet now names 7.6 beside the four sections MinimalConesAndBernsteinProblem builds on, and the Downstream consumers section lists the three roadmaps that use this one, each with the items it uses; every entry was checked against the citing roadmap. The pull request's title and description agree with this head for this folder. One format note is carried over (a Hausdorff binder in untouched Lean text); nothing is left for the human reviewers to decide.

## N01 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume that the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but not `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements remain true without that assumption. Adding the binder in a separate pull request would make them match the README.

## Previous findings

- The previous report (at `11f636f`) raised no finding (no R-numbered remark).
- Its C01 — repaired: "That roadmap builds on 2.1, 2.2, 3.5 and 7.3, and compares its Bernstein theorem for `n = 2` with 7.6 and its statement `exists_affine_of_minimalSurfaceEquation`" (Scope and ownership, lines 125–126).
- Its C02 — repaired: Downstream consumers now lists MinimalConesAndBernsteinProblem (2.1, 2.2, 3.5, 7.3; compares with 7.6), CanonicalModelsAndGonality §8.4 (10.3, 10.4) and §8.5 (10.3), and Poincare3D §9.5 (6.3b) (lines 2735–2738).
- Its N01 (no Hausdorff binder in 4.2 and 5.1) — not repaired; untouched text, repeated as N01.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| Changed: "builds on 2.1, 2.2, 3.5 and 7.3" (scope bullet and consumers list) | *Needs:* lines of MinimalConesAndBernsteinProblem at this head | the set {2.1, 2.2, 3.5, 7.3} | §3.1→2.1 (line 475); §3.2→2.2, 3.5, 7.3 (line 510); §3.4→2.1, 2.2 (line 584); §4.2→7.3 (line 668); union {2.1, 2.2, 3.5, 7.3} | equal |
| Changed: "compares its Bernstein theorem for `n = 2` with 7.6 and `exists_affine_of_minimalSurfaceEquation`" | that roadmap's §4.4 (line 718) and supplier contracts (line 965) | comparison at `n = 2`, by name | §4.4: "For `m = 2` this is" that declaration of §7.6, proofs independent; the declaration is at `Suggested.lean` line 138 on `ℝ × ℝ`, dimension 2 | holds |
| 7.6 (cited by the changed text) | `u = ax+by+c`, `u = xy` | entire `C²` solutions over `ℝ²` are affine | left side of the equation: `0`; `(1+x²)·0 − 2xy·1 + (1+y²)·0 = −2xy ≠ 0` | affine passes, `xy` excluded; statement unchanged |
| Changed: "CanonicalModelsAndGonality §8.4 uses 10.3 and 10.4, and its §8.5 uses 10.3" | its *Needs:* lines on main | §8.4: 10.3, 10.4; §8.5: 10.3 | line 1594: "10.4 (with 10.3)"; line 1609: "10.3" | equal |
| Changed: "Poincare3D §9.5 uses 6.3b" | its *Needs:* line on main | §9.5: 6.3b | lines 1098–1099, the *Needs:* of §9.5: "MinimalSurfaces §6.3b (branched minimal immersions of Riemann surfaces)" | equal |
| Changed: the consumers list is complete | every README in the tree that names this roadmap | three consumers | also named by Varifolds (3.3 and 6.3b, in a Check and in scope prose), SolitaryWavesAndBlowUp (7.1, scope prose) and HardyAndRellichInequalitiesInSeveralVariables (scope prose): none on a *Needs:* line | no consumer missing |

The rows for untouched statements stand as in the previous review, of `11f636f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope bullet on 7.6 | MinimalConesAndBernsteinProblem §4.4 | yes (this pull request) | yes: `1 ≤ m ≤ 7`, and `m = 2` identified with 7.6 | named as owner and consumer, not as supplier |
| Downstream consumers | MinimalConesAndBernsteinProblem §§3.1, 3.2, 3.4, 4.2, 4.4 | yes | yes: they cite 2.1, 2.2, 3.5, 7.3 and 7.6 | consumer |
| Downstream consumers | CanonicalModelsAndGonality §§8.4, 8.5 | yes (main) | yes: 10.4 with 10.3; 10.3 | consumer |
| Downstream consumers | Poincare3D §9.5 | yes (main) | yes: 6.3b | consumer |

- Headings resolved in this README for every id the changed lines name: 2.1 (line 462), 2.2 (494), 3.5 (914), 6.3b (1434), 7.3 (1798), 7.6 (1940), 10.3 (2417), 10.4 (2459).
- Seeded sample: the changed lines name three sampled targets (6.3b, 7.3, 10.4) by id only and change no statement or locator of them; no source locator lies in a changed passage, so none was reopened. The README marks no locator as unverified.
- Record: since `11f636f` the folder changes by 8 insertions and 2 deletions in `README.md`; against the merge base, 12 insertions and 1 deletion, no heading or Lean declaration removed, added or changed, 11 layers at both.
- Automatic checks: all pass; the bare `import Mathlib` note produces no remark. Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else; the file is unchanged since the merge base.
- Outside the folder the pull request changes only its own folders (MinimalConesAndBernsteinProblem, AllenCahnPhaseTransitions, FlatLevelSetsInPhaseTransitions, GeometricCurrents); the files directly in `TauCetiRoadmap/RiemannianGeometry/` are unchanged. No other open pull request changes this folder, and no id is dropped on either side.
- Pull request text: the title names the three new roadmaps; the description says it "makes two small changes to existing ones" and, for this folder, that it "gains a scope sentence" on Bernstein's theorem over `ℝ²` and that the Downstream consumers section "lists instead the roadmaps that do (`MinimalConesAndBernsteinProblem`, `CanonicalModelsAndGonality` and `Poincare3D`) and the items each one uses". Each clause matches the diff against the base; no section, declaration or supplier of this folder is removed or added.

Overlap check: read MinimalConesAndBernsteinProblem (this pull request), RiemannianGeometry, Varifolds and Surfaces (main), MinimalSurfacesInThreeManifolds (open); one object shared, Bernstein's theorem over `ℝ²`, owned here (7.6), with MinimalConesAndBernsteinProblem §4.4 citing it for `m = 2`; the convex hull property 3.3 is owned here and Varifolds 6.5 states the varifold form, as both scope sections say.

Source independence: changed passages only. 2 passages compared (the rewritten sentence of the scope bullet and the consumers list); they cite no source and consist of roadmap names and section ids, so they share no wording with any. Largest share of the locators is still [Chodosh]; the change adds none. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 lead to Choi–Schoen's compactness theorem (Invent. Math. 1985). 7.4–7.5 give Schoen's curvature estimate (1983), from which 7.6 derives Bernstein's theorem over `ℝ²` (Fischer-Colbrie–Schoen 1980, do Carmo–Peng 1979, Pogorelov 1981). The higher-dimensional Bernstein problem of Bombieri–De Giorgi–Giusti (1969) builds on 2.1, 2.2, 3.5 and 7.3. This rests on the README and its References.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- [CM, §1.5], the first source of 7.6: the book (AMS Graduate Studies in Mathematics 121) has no legal open copy, so the locator was not opened; the change does not touch the statement.

## Source issues

- none

## For the human reviewers

- none
