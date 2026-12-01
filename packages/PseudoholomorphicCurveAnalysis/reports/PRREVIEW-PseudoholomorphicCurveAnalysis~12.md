# Review of PseudoholomorphicCurveAnalysis (pull request #3362 at a17148a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `774ac30`, all in PH5.2's boundary bullet of "Charts for varying `j_m`", its *Needs* line and Layer 5's Dependencies, together with the pull request's title and description. The repair of the earlier small correction is mathematically right: I recomputed the order-2 reflection, the `C¹` convergence of the extended map, the sign of its imaginary part on both sides of `ℝ`, and the image of the half-disc. The title and description agree with this head. Accepted: no finding, no small correction, one format note carried over (not blocking). McDuff–Salamon still could not be read, which is left for the human reviewers.

## N01 — The supplier contract for PDE still does not list §1.4 among the inputs of PH5.2's boundary charts

PH5.2's *Needs* line (1073–1075) and Layer 5's Dependencies (1087–1088) cite "PDE §1.4, §4.2 and §5.1", while the contract sentence "For PH5.2's boundary charts" (lines 189–190) names §4.2 and §5.1 only, and the lines above it describe the embeddings as "Lane A … item 4 … all at first order". The boundary route uses the iterated embedding `Hᵏ(Ω) → C^{k−2}(Ω̄)`. Adding "§1.4 (A4)" to that sentence would make the contract match the *Needs* line and tell a reader that "§1.4" and "Lane A item 4" are the same section.

## Previous findings

- C01 — repaired: "let `ψ_m` be the identity plus the extension of `φ_m − id` from `D⁺_ρ` to `D_ρ` by PH1.1's reflection of order `2`"; the inverse function theorem is applied "on the open disc `D_ρ`"; *Needs* names "PH1.1's reflection".
- N01 — not repaired: "For PH5.2's boundary charts: §4.2 (D17), the Dirichlet problem …, and §5.1 (E20), the global `Hᵏ` estimates on smooth bounded domains." Written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 boundary: order-2 reflection `E g(s,−t) = −3g(s,t) + 4g(s,t/2)` of a function smooth up to `ℝ` is `C¹` on `D_ρ` | `g = 1`, `g = t`, `g = t²`, general `g` | `g=1`: `−3+4=1`; `g=t`: `−3t+2t=−t`; `∂_t` at `0⁻`: `3∂_tg−2∂_tg=∂_tg`; `g=t²`: `−2t²≠t²`, so `C¹` not `C²` | holds (`C¹` is what is claimed) | none |
| 5.2 boundary: `ψ_m → id` in `C¹(D_ρ)` | `g_m = φ_m − id`, `(s,t), (s,t/2) ∈ D⁺_ρ` for `(s,−t) ∈ D_ρ` | `‖E g_m‖_{C¹(D_ρ)} ≤ 7‖g_m‖_{C¹(D⁺_ρ)}` (values) and `≤ 5` (`∂_t`: `3+4/2`); right side `→ 0` | holds | none |
| 5.2 boundary: `Im ψ_m` has the sign of `t` | `v_m = t`; `v_m = λt`; general `v_m` | `Im ψ_m(s,−t) = −t −3(v_m−t)(s,t) + 4(v_m − t)(s,t/2) = −3v_m(s,t)+4v_m(s,t/2)`; `v_m=λt`: `−λt`; `Im ψ_m(s,0)=0`, `∂_t Im ψ_m → 1` uniformly | holds | none |
| 5.2 boundary: `ψ_m` homeomorphism of `D_ρ` onto an open set containing a fixed disc; `φ_m(D⁺_ρ)` relatively open in `ℍ̄` | `‖Dg_m‖ ≤ 1/2` on the convex disc; `g_m(0) = w_m(0) + i v_m(0)` | `|ψ_m(x)−ψ_m(y)| ≥ |x−y|/2`; `g_m(0)=0`, image `⊇ D_{ρ/2}`; `ψ_m(D⁺_ρ) = ψ_m(D_ρ) ∩ ℍ̄ ⊇ D⁺_{ρ/2}` by sign preservation | holds | none |
| 5.2 boundary: a `ρ ≤ r` with `D⁺_ρ ⊆ Ω̄` exists | `Ω` smooth, `Ω ⊆ {t>0}`, `[−r,r] ⊆ ∂Ω` | near `0` the boundary is the segment and `Ω` lies on the side `t>0`, so a small closed-below half-disc lies in `Ω̄` | holds | none |
| PH1.1 reflection as cited (lines 257–262, Check at 269–272) | `k = 2` | system `c₁+c₂=1`, `−c₁−c₂/2=1`: `c₁=−3`, `c₂=4`, the coefficients used above | citation resolves | none |
| Mathlib inverse function theorem on an open set | forms at the pin | `ApproximatesLinearOn.toOpenPartialHomeomorph` needs `IsOpen s` (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/ApproximatesLinearOn.lean:400`); `D_ρ` is open | applicable now | none |

The rows for untouched statements stand as in the previous review, of `774ac30`.

- Earlier remarks: C01 repaired, N01 not repaired (carried as N01).
- Merge base against head: 7 layers, none removed, retitled or added; no heading removed; no Lean declaration added, removed or restated; no file changed outside the folder.
- Source locators read: 1 again (Wendl Corollary 2.110, `wendl-lectures` lines 3530–3537, printed pp. 80–81), as the description and the README's References cite it; the changed passage adds no locator. Seeded sample: only "5.2 Uniform estimates" falls in the change; its new text is the roadmap's own argument with no source locator.
- Library declarations opened at the pin: `ApproximatesLinearOn.toOpenPartialHomeomorph` (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/ApproximatesLinearOn.lean:400`).
- Cross-roadmap citations resolved: PDE §1.4 (A4), §4.2 (D17), §5.1 (E20) on `main`; internal citation PH1.1 (reflection, with its `k = 2` Check).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PseudoholomorphicCurveAnalysis/Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since `774ac30` and no signature depends on the changed text.
- Pull request text: title and every sentence of the description read against this head (reflection of order 2, `C¹`-closeness on a fixed disc, sign of the imaginary part, §4.2 and §5.1 in the contracts, PH1.1, PDE §1.4, §4.2, §5.1 and the inverse function theorem in *Needs* and Dependencies, Wendl at the interior step and in the References): no sentence contradicted, no change unstated.
- Overlap check: read HeegaardFloer (on `main` and at its open head), PDE and ComplexKahlerGeometry (open head), AnalyticStableMaps and SobolevMapsBetweenManifolds (on `main`); the converging isothermal charts are owned here, the Dirichlet problem, global `Hᵏ` estimates and embeddings are PDE's and are cited; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (`wendl-lectures`, Corollary 2.110), none shared (the changed text is the roadmap's own boundary argument, which the source does not contain); largest share McDuff–Salamon, 34 of 39 theorem-level locators, text not readable, so not compared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: PH5.2's uniform estimates under varying domain structures `j_m → j` are the local analytic input of Gromov compactness (McDuff–Salamon 2012, Theorem B.4.2 and Theorem 4.1.1; Wendl 2010, Corollary 2.110), consumed by HeegaardFloer F2.3, AnalyticStableMaps and DGFloer. Rests on the README's references and `wendl-lectures` lines 3528–3537.

## Not verifiable

- McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology*, 2nd ed., proof of Theorem B.4.2 (p. 572), which the README and the description say passes to converging charts without comment: the book is not openly available and is not among the roadmap's recorded source texts; it is cited by locator only (untouched by this change).

Automatic checks set aside as false positives: the citation resolver's lead that PseudodifferentialOperators has no P5.2; the README means Layer P5, §5.2 of that roadmap, which exists on `main`, and the citation is in untouched text.

## Source issues

- **Misprint** in wendl-lectures at Theorem 2.109, printed p. 80: the source says the map `Ψ`, defined on a neighbourhood of `i` in the space of almost complex structures, satisfies `Ψ(0) = u`; it should be `Ψ(i) = u`; affects nothing.

## For the human reviewers

- **Not tested.** McDuff–Salamon has the largest share of the README's locators (34 of 39 theorem-level) and could not be read; the changed passage was compared only with `wendl-lectures`, and the locator "proof of Theorem B.4.2, p. 572" is unverified.
