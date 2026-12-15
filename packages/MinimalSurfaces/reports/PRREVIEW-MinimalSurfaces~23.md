# Review of MinimalSurfaces (pull request #6212 at dc994a3)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines added since `93fe9e5` (five `*Sources:*` lines and four References entries), together with the pull request's title and description. Every new locator was read in its text and supports the section it stands on, the formula comparison stated in 6.3c was recomputed, and the description now matches this folder's change; there are no findings. One small correction (the line of 2.7 says Hoffman and Karcher prove an expansion that they prove in one case only) and two format notes carried from the previous review, none blocking. One fact is left for the human reviewers.

## C01 — The source line of 2.7 says Hoffman and Karcher prove the `n = 2` expansion; their proof treats one case

The line reads "[HK, Proposition 2.1 and (2.20), p. 20], which proves the expansion for `n = 2` on embedded ends of finite total curvature". Proposition 2.1 states the expansion (2.20) for every complete embedded end of finite total curvature, but its proof opens by restricting to the case where the Gauss map is one-to-one at the end (`g(z) = z`); the case `g(z) = z^k` is left to the reader, and the proposition is attributed to two earlier papers (HK lines 773–784). A reader sent there for a proof finds one case. "which states the expansion … and proves it when the Gauss map is one-to-one at the end" would be exact. The statement of 2.7 is a definition and is not affected.

## N01 — Some Checks and comparisons in 6.3a–6.3d use sections their `*Needs:*` lines do not list

Carried unchanged: the Checks of 6.3a and 6.3d use 6.5, those of 6.3b use 2.1 and MS8's example, and 6.3d compares with MS7 and 7.8. Listing them marked "(Checks only)" would complete the lines; no cycle arises.

## N02 — Untouched text: the Lean statements of 4.2 and 5.1 do not assume the source surface Hausdorff

Carried unchanged: `range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` carry `[TopologicalSpace S]` with no `[T2Space S]`, while the README's surfaces are Hausdorff. Both stay true; the binder would make the two agree.

## Previous findings

- The previous report (at `93fe9e5`) raised no finding.
- Its C01 (no sources on 2.7, 6.3a–6.3d) — repaired: each section now opens with a `*Sources:*` line ([ChodoshLi], [HK]; [WhiteBumpy]; [Chodosh], [EM]; [EM]; [EM]) and the References gain four entries. One wording slip in the new line of 2.7 is C01 above.
- Its C02 (the description understates this folder's change) — repaired: the description lists the paragraphs of this folder that gain sentences, the sources of the five sections, and, under "Beyond basic checks", the targets of 6.3b, 6.3c and 6.3d.
- Its N01 and N02 — not repaired; carried under the same numbers.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 6.3c source line: EM (2.27) against the coordinate formula | normal `s = V`, `⟨F_z,F_z̄⟩ = λ/2` | `−4|(∇_z s)^⊤|² = −(8/λ)|c|²` | `(∇_z V)^⊤ = βF_z̄`, `βλ/2 = −⟨V,D_zF_z⟩ = −c`; `F_z` part 0 by harmonicity; norm² `2|c|²/λ`; times 4 gives `8|c|²/λ` | holds |
| 2.7, `n ≥ 3` expansion against ChodoshLi Definition 6 | terms of w | `b + a|x|^(2−n) + Σ c_j x_j|x|^(−n) + O(|x|^(−n))` | same four terms, `n ≥ 3`, graph over a hyperplane; no derivative condition (ChodoshLi lines 81–88) | agrees |
| 2.7, `n = 2` expansion against HK (2.20) | terms of w | `a log|x| + b + Σ c_j x_j|x|^(−2) + O(|x|^(−2))` | `α log ρ + β + ρ⁻²(γ₁x₁ + γ₂x₂) + O(ρ⁻²)` (HK line 777) | agrees |
| 6.3a against WhiteBumpy Theorem 2.1, Definition 2.5 | which submanifolds are tested | every closed minimal immersion, covers included | Theorem 2.1: no closed minimal immersed submanifold has a nontrivial Jacobi field; Definition 2.5 treats p-sheeted covers (lines 66–69, 115–117) | agrees |
| 6.3b against Chodosh §3.1–§3.2 | disc into `ℝⁿ` | `u_z` holomorphic, `⟨u_z,u_z⟩ = 0`, branch set discrete | `∂_z̄∂_zF = 0`, `φ² = 0`, `|φ|² = μ/2`; Corollary 3.17: zeros isolated; §3.2 names branched minimal immersions (lines 302–329) | agrees; `2λ = 4|u_z|²` matches |
| 6.3b against EM §2 | T̄ and ν̄ | tangent bundle twisted at branch points, normal bundle across them | ramified tangent bundle ξ with `F*(TM) = ξ ⊕ ν` (EM lines 191–195) | agrees |
| 6.3d against EM Theorem 1.1, footnote 1 | index | sup of dim of negative-definite spaces | footnote: dimension of a maximal subspace on which the Hessian is negative definite; closed surface, possibly branched (EM lines 27–28, 45–48) | agrees for trivial ρ |

The rows for the statements the change does not touch stand as in the previous review, of `93fe9e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | RiemannianGeometry §R5a.2 | yes | yes | unchanged citation |
| 6.3b | HopfRinow Layer 1 | yes (completed roadmap) | yes | unchanged citation |
| 6.3b | RiemannianGeometry §R4.3, §R5a, §R5a.2 | yes | yes | unchanged citations |
| 6.3b | PseudoholomorphicCurveAnalysis §1.2, §2.4, §3.2, §3.5 | yes | yes | unchanged citations; headings found on main |
| 6.3c | RiemannianGeometry §R5b | yes | yes | unchanged citation |
| 6.3d | Surfaces §5.1, §6.2 | yes | yes | unchanged citations; headings found on main |

The added lines cite no roadmap; the rows are the citations of the five sections the lines stand in, resolved again by heading.

- Source locators checked against the text: 9 (ChodoshLi Definition 6, p. 2; HK Proposition 2.1 and (2.20), p. 20; WhiteBumpy Theorem 2.1, p. 2 and Definition 2.5, p. 3; Chodosh §3.1, Corollary 3.17, §3.2, p. 9; EM §2, p. 5; EM (2.27), p. 7; EM Theorem 1.1 and footnote 1, p. 1). Printed page numbers read from the running heads and feet. The notes [Chodosh] were read in the version dated 15 September 2025, as the References entry gives it.
- Seeded sample: of its targets only 2.7 lies in the changed passages; checked as above. The others are untouched.
- Library declarations opened at the pin: `TauCeti.Manifold.integral_divergence_eq_zero` (`Geometry/Manifold/Riemannian/DivergenceTheorem/Basic.lean`), named by 6.3c's needs.
- Pull request text: the title's count (13 + 6 + 5 + 5 + 5 = 34 sections, five roadmaps) and the MinimalSurfaces paragraph were compared with the diff against the merge base, hunk by hunk: scope, conventions, supplier contracts, the guide, the end of 6.1, 6.3, 6.5, 12.1, the Examples of Layers 2 and 6, the Dependencies of Layer 6 and the References; each is stated.
- Record: 11 layers at the merge base and at this head; no heading removed, 5 added; no Lean declaration changed.
- Automatic checks: all pass. The dependency check printed `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else; the file is unchanged, so the one-tactic probe and the binder comparison of the earlier reviews stand.
- Overlaps: no other open pull request changes this folder; no cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main and this pull request), PositiveMass, Varifolds, Surfaces; nothing shared beyond what the previous review settled (R5a.4 and R5a.5 owned by the parent, 6.3b owned here and cited by Poincare3D §9.5, the cutoffs owned by Surfaces §6.2).

Source independence: changed passages only. 5 passages (the five `*Sources:*` lines and the definitions they stand on) compared with 5 sources (ChodoshLi, HK, WhiteBumpy, Chodosh, EM), none shared: the shared content is the forced form of the expansions and standard names. Largest share: Chodosh, about 61 of about 180 locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach the Choi–Schoen compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983) by Lynch's route; 7.8 is Simon's strict stability. The new 6.3b supplies Poincare3D §9.5's branched minimal spheres for Morgan–Tian's Lemmas 18.10–18.11. This rests on the README and on Poincare3D at this head.

## Not verifiable

- [Simons] §5, the source of 6.5: no legal copy (Ann. of Math. 88), as in earlier reviews; untouched by this change.
- The published versions of the four new References entries (Acta Math. 233, Geometry V, Amer. J. Math. 139, Adv. Calc. Var. 1) were not opened; the entries say that locators are to the arXiv versions, which were read.

## Source issues

- none

## For the human reviewers

- Scope of a source: [Chodosh], the source with the largest share of the locators, is a set of lecture notes on its author's page (version of 15 September 2025), not a refereed text; the new line of 6.3b adds one more locator into it, beside the refereed [EM].
