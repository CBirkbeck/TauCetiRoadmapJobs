# Review of PseudoholomorphicCurveAnalysis (pull request #3362 at 774ac30)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `b8a3244`. I checked that this head repairs the earlier finding and remarks (the simply connected chart domain, the renamed primitive, the uniformity argument, the Wendl locator, the *Needs* line), recomputed the new step "Charts for varying `j_m`" of PH5.2 (interior Beltrami charts, boundary charts from a `j_m`-harmonic height function, the pull-back), and resolved the PDE §1.4, §4.2 and §5.1 citations and the new Wendl locator at their texts. Accepted: no finding; one small correction and one format note, neither blocking. McDuff–Salamon could not be read, so the locator into it (p. 572) is left for the human reviewers.

## C01 — The boundary chart's last step applies the inverse function theorem at a boundary point, where `φ_m` is defined on one side of `ℝ` only

In the boundary bullet of PH5.2's "Charts for varying `j_m`" (README line 1039) the map `φ_m = w_m + i v_m` lives on `Ω̄`, and `0 ∈ ∂Ω`; the text concludes "by the inverse function theorem with uniform constants it is a bordered isothermal chart", and the *Needs* line (1066–1067) names "Mathlib's inverse function theorem for the boundary charts". An implementer cannot apply it there as it stands: both forms at the pin need a full neighbourhood, `ContDiffAt.toOpenPartialHomeomorph` (differentiability at `a`, `Mathlib/Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean:31`) and `ApproximatesLinearOn.toOpenPartialHomeomorph` (hypothesis `IsOpen s`, `.../ApproximatesLinearOn.lean:400`).

The conclusion is true and one clause supplies the input: extend `φ_m − id` across `ℝ` by PH1.1's order-`k` reflection (the extension is bounded in `C¹`, so `φ_m` extended is uniformly `C¹`-close to the identity on a fixed disc), apply the theorem there, and note that the extended map sends the real segment onto a real segment and the upper half to the upper half (`v_m = 0` on `[−r, r]`, `∂_t v_m > 0`), so its restriction is a homeomorphism of a half-disc onto a relatively open subset of `ℍ̄` containing a fixed smaller half-disc. Adding "after extending across `ℝ` by PH1.1's reflection", and PH1.1 to the *Needs* line, would do.

## N01 — The supplier contract for PDE does not list §1.4 among the inputs of PH5.2's boundary charts

PH5.2's *Needs* and Dependencies cite "PDE §1.4, §4.2 and §5.1", while the contract sentence "For PH5.2's boundary charts" (lines 189–190) names only §4.2 and §5.1, and the line above it describes the embeddings as "Lane A … item 4 … all at first order". The boundary route uses the iterated embedding `Hᵏ(Ω) → C^{k−2}(Ω̄)` (PDE §1.4's higher-order bullet). Adding §1.4 to that sentence would make the contract match the *Needs* line, and tell a reader that "§1.4" and "Lane A item 4" are the same section.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 boundary: `d(dv∘j)=0` is `div(A∇v)=0`, `A` symmetric positive definite, `A_m→1` | general `j²=−1`, `j(∂_s)=j₁₁∂_s+j₂₁∂_t`; `j=i`; `j_λ=[[0,−1/λ],[λ,0]]` | `A=[[−j₁₂,j₁₁],[j₁₁,j₂₁]]`, `det A=det j=1`; `j=i`: `A=I`; `j_λ`: `A=diag(1/λ,λ)` | holds | none |
| 5.2 boundary: primitive exists on `Ω` | annular `Ω`, `A_m=I+ε_mP`; simply connected `Ω` | annulus: period `∓2πε_m+O(ε_m²)≠0`; head now requires simply connected, period `0` | holds (earlier R01 repaired) | none |
| 5.2 boundary: `v_m−t→0` in `H¹` by §4.2's bound | `w=v_m−t∈H¹₀`, `g=0` | `B_m(w,φ)=−∫((A_m−1)e₂)·∇φ`; `‖ℓ_m‖_{H⁻¹}≤‖A_m−1‖_∞·|Ω|^{1/2}→0`; coercivity `≥λ_min(A_m)/(1+C_P²)` | holds | none |
| 5.2 boundary: `Δ(v_m−t)=−div((A_m−1)(∇t+∇(v_m−t)))`, absorption | `div(A_m∇v_m)=0`, `Δt=0` | `Δw=Δv_m=−div((A_m−1)∇v_m)`; `‖w‖_{H^{k+2}}≤C(‖A_m−1‖_{C^{k+1}}(|Ω|^{1/2}+‖w‖_{H^{k+2}})+‖w‖_{L²})` | holds | none |
| 5.2 boundary: `φ_m=w_m+iv_m` is `j_m`-holomorphic, real on `[−r,r]`, `→id` | `j=i`; `j_λ`, `λ→1` | `dt∘i=ds`, so `w=s`; `j_λ`: `v=t`, `w=λs`, `φ=λs+it`; `dφ∘j=−dv+i dw=i dφ` | holds | none |
| 5.2 boundary: inverse function theorem at `0∈∂Ω` | Mathlib forms at the pin | `ContDiffAt` at `a` (full neighbourhood); `ApproximatesLinearOn` with `IsOpen s`; `φ_m` given on `Ω̄` only | true after extension across `ℝ` | C01 |
| 5.2 interior: fixed point continuous in `μ_{m,ε}` | `h_m−h=(μ_m−μ)(1+Bh_m)+μB(h_m−h)` | `‖h_m−h‖≤‖μ_m−μ‖(1+‖B‖‖h_m‖)/(1−‖μ‖‖B‖)`; constant `μ=a`: `ψ=z+az̄`, Jacobian `1−|a|²` | holds | none |
| 5.2 interior: holomorphic transitions, `C¹` gives `C^∞` | `g_m→g` uniformly on `D_ρ` | Cauchy: `sup_{D_{ρ/2}}|g_m^{(k)}−g^{(k)}|≤k!(2/ρ)^k sup_{D_ρ}|g_m−g|` | holds | none |
| 5.2 interior vs Wendl Corollary 2.110 (pp. 80–81) | source text | `wendl-lectures` lines 3530–3537: `j_k→j` in `C^∞`, embedding of `B`; embeddings into `(Σ,j_k)` converging in `C^∞`; printed pages 80, 81 | locator and reading correct | none |
| 5.2 pulling back | `φ=λs+it`; `φ=2z`, constant `ν₀` | `‖d(u∘φ⁻¹)‖_p≤max(1,1/λ)·λ^{1/p}‖du‖_p→‖du‖_p`; pushed term `ν₀/2` | holds | none |
| 5.2 statement (sample), gradient and closedness Checks | `u_m=mz`, `z/m`; `u_m=1/(m+2)` | `‖du_m‖_{Lᵖ(D_{1/2})}=m(π/4)^{1/p}` unbounded; `1/m≤1`; limit `0∉(0,1)`, `0∈ℝ` | holds | none |
| PDE §4.2, §5.1, §1.4 as cited | `g=t`, `ℓ=0`; `Ω` smooth, `w∈H¹₀`; `n=2` | §4.2: unique `u`, `u−g∈H¹₀`, bounded solution map; §5.1: `C^{k+2}` domain gives `H^{k+2}`; §1.4: `W^{1,p}(Ω)→C^{0,1−2/p}(Ω̄)`, iteration | supports the route | N01 |

- Earlier findings, against this head: R01 repaired ("fix a smooth bounded simply connected domain `Ω` whose closure lies in that half-disc", "closed and `Ω` is simply connected"); C01 repaired (the primitive is `w_m`); C02 repaired ("the estimate for `Δ` applies and absorbs the term in `∇(v_m − t)`"); C03 repaired ("Wendl's Corollary 2.110 (pp. 80–81) states this case for the inverse maps", also in the References); N01 repaired (*Needs* and Dependencies list PDE §1.4 and Mathlib's inverse function theorem).
- Merge base against head: 7 layers, none removed, retitled or added; no heading removed; no Lean declaration added, removed or restated; no file changed outside the folder.
- Source locators read: 2 (Wendl Theorem 2.109 and Corollary 2.110, `wendl-lectures` lines 3523–3537, printed pp. 80–81); 1 not readable (McDuff–Salamon p. 572).
- Library declarations opened at the pin: `ContDiffAt.toOpenPartialHomeomorph` (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/ContDiff.lean:31`), `ApproximatesLinearOn.toOpenPartialHomeomorph` (`.../ApproximatesLinearOn.lean:400`).
- Cross-roadmap citations resolved: PDE §1.4 (A4), §4.2 (D17), §5.1 (E20) on `main` and at the open head that revises PDE (same headings and statements); consumers of PH5.2 (HeegaardFloer F2.3, AnalyticStableMaps, DGFloer) cite a statement the change leaves as it was.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PseudoholomorphicCurveAnalysis/Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged, its 11 elaborated signatures were read and none depends on the changed text. The pull request's title and description agree with this head.
- Overlap check: read HeegaardFloer (on `main` and at its open head), PDE and ComplexKahlerGeometry (open head), AnalyticStableMaps and SobolevMapsBetweenManifolds (on `main`); the converging isothermal charts are owned here (HeegaardFloer's scope assigns isothermal coordinates to this roadmap), the Dirichlet problem, global `Hᵏ` estimates and embeddings are PDE's and are cited; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (`wendl-lectures`, Theorem 2.109 and Corollary 2.110), none shared beyond the forced phrases "converge in `C^∞`" and "holomorphic embeddings"; largest share McDuff–Salamon, 34 of 39 theorem-level locators, text not readable, so not compared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: PH5.2's uniform estimates under varying domain structures `j_m → j` are the local analytic input of Gromov compactness (McDuff–Salamon 2012, Theorem B.4.2 and Theorem 4.1.1; Wendl 2010, Corollary 2.110), consumed by HeegaardFloer F2.3, AnalyticStableMaps and DGFloer. Rests on the README's references and `wendl-lectures` lines 3528–3537.

## Not verifiable

- McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology*, 2nd ed., proof of Theorem B.4.2 (p. 572), which the new paragraph says assumes converging charts without comment: the book is not openly available and is not among the roadmap's recorded source texts; the README cites it by locator only.

Automatic checks set aside as false positives: the citation resolver's lead that PseudodifferentialOperators has no P5.2; the README means Layer P5, §5.2 of that roadmap, which exists on `main`, and the citation is in untouched text.

## Source issues

- **Misprint** in wendl-lectures at Theorem 2.109, printed p. 80: the source says the map `Ψ`, defined on a neighbourhood of `i` in the space of almost complex structures, satisfies `Ψ(0) = u`; it should be `Ψ(i) = u`; affects nothing.

## For the human reviewers

- **Not tested.** McDuff–Salamon has the largest share of the README's locators (34 of 39 theorem-level) and could not be read; the changed passage was compared only with `wendl-lectures`, and its new locator (proof of Theorem B.4.2, p. 572) is unverified.
