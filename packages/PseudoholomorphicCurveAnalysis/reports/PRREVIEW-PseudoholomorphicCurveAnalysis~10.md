# Review of PseudoholomorphicCurveAnalysis (pull request #3362 at f9cc0f7)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 38 changed lines since `b8a3244`. I checked the new step "Charts for varying `j_m`" in PH5.2 (interior Beltrami charts, boundary charts from a `j_m`-harmonic height function, and the pull-back) by computation, along with the new PDE §4.2 and §5.1 supplier citations and the *Needs* and Dependencies lines. One finding (P2) blocks: the boundary route takes a primitive of the closed form `dv_m ∘ j_m` on a domain `Ω` that is not required to be simply connected, and on an annular `Ω` that form can have a nonzero period. There are also three small corrections and one format note, none blocking. McDuff–Salamon could not be read, so the new locator into it (p. 572) is left unverified for the human reviewers.

## R01 (P2) — The boundary charts' primitive needs `Ω` to be simply connected: on an annular `Ω` the closed form `dv_m ∘ j_m` can have a nonzero period

In the boundary bullet of PH5.2's new paragraph (README line 1025) the text fixes "a smooth bounded domain `Ω` in the upper half-plane whose boundary contains `[−r, r]`". At line 1030 it then infers that "the form `dv_m ∘ j_m` is closed, so it has a primitive `u_m`". The text allows an `Ω` with a hole, and on such an `Ω` the primitive, and with it the chart `u_m + i v_m`, can fail to exist.

Here is a witness. In the coordinates of the half-disc, `d(dv ∘ j) = 0` is `div(A∇v) = 0` with `A = [[−j₁₂, j₁₁], [j₁₁, j₂₁]]`, and `det A = det j = 1`. Conversely, every symmetric positive definite `A` with determinant `1` comes from a complex structure, namely `j = [[A₁₂, −A₁₁], [A₂₂, −A₁₂]]`. Take `Ω` with a hole around a point `x₀`, and let `A_m` be `I + ε_m P` normalised to determinant `1` on `Ω̄`. Here `P` is symmetric and trace-free with `P e₂ = (x − x₀)/|x − x₀|²`, `ε_m → 0`, and `j_m` is extended smoothly into the hole, so `j_m → i` in `C^∞`.

Since `div(P e₂) = 0` on `Ω`, we get `v_m = t + O(ε_m²)` in every `C^k(Ω̄)`. The period of `dv_m ∘ j_m` around the hole is minus the flux of `A_m∇v_m` through the hole's boundary, which is `∓2π ε_m + O(ε_m²) ≠ 0` for large `m`. So the form is closed but not exact.

The smallest repair: "fix a smooth bounded simply connected domain `Ω` with closure in the half-disc". The closure condition is also needed, because `j_m` is only given on the chart. Alternatively, take the primitive only on a half-disc `D⁺_ρ ⊆ Ω ∪ (−r, r)`, which is all the chart needs.

## C01 — `u_m` names two different maps in the new paragraph

In the boundary bullet `u_m` is the real primitive with `u_m(0) = 0` and `u_m → s` (line 1031). Five lines later, in "Pulling back", `u_m ∘ φ_m⁻¹` uses `u_m` for the pseudoholomorphic maps of PH5.2's statement (lines 981 and 1035). A reader of the pulling-back bullet can take `u_m` to be the primitive just constructed. Renaming the primitive (for example `a_m`, with `φ_m = a_m + i v_m`) removes the clash.

## C02 — The uniformity in `m` is credited to PDE §5.1, whose global estimate does not say what its constant depends on

The boundary bullet (lines 1028–1030) applies "PDE §5.1's global `Hᵏ` estimates … with constants uniform in `m`". On `main`, PDE §5.1 lists the dependence of the constant only for the interior estimate (on `n, λ, Λ, ‖∇a‖_∞, …`). Its global versions say only "with the global estimate (Evans, §6.3.2, Theorems 4 and 5)". The uniformity is true and follows from what §5.1 does state.

Write the equation for `w_m = v_m − t ∈ H¹₀(Ω)` as `Δw_m = f_m − div((A_m − I)∇w_m)`, where `f_m = −div((A_m − I)e₂) → 0`. Apply the global estimate for the fixed operator `Δ`. Then absorb the last term, since `‖A_m − I‖_{C^{k+1}(Ω̄)} → 0` (§5.1 gives `w_m ∈ H^{k+2}` for each `m`). One clause saying this, or saying that the constant depends only on the ellipticity and the `C^{k+1}` norms of `A_m`, would let an implementer find the input.

## C03 — The interior case of the new chart step has a locator in a source the roadmap already cites

The new paragraph (lines 1011–1016) cites McDuff–Salamon only as the place where the step is used. The description says that no source proving the step was found. The interior case is Wendl, *Lectures on Holomorphic Curves*, arXiv 1011.1690v2, Corollary 2.110 (pp. 80–81): for `j_k → j` in `C^∞` and a holomorphic embedding of the disc into `(Σ, j)`, there are holomorphic embeddings into `(Σ, j_k)` that converge to it in `C^∞`. It is derived there from Theorem 2.109 by the implicit function theorem. Citing it at the interior bullet would give the target a locator. I found no statement of the bordered case in Wendl's text, so the boundary bullet remains the roadmap's own argument.

## N01 — PH5.2's *Needs* line omits two inputs of the boundary route

The *Needs* line (lines 1060–1061) names PDE §4.2 and §5.1 for the boundary charts. The route also uses the Sobolev embedding up to the boundary, which turns the `Hᵏ` bounds into `C^∞(Ω̄)` convergence (PDE §1.4, which the supplier contracts list as Lane A item 4), and Mathlib's inverse function theorem. Naming both would complete the line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 boundary: `d(dv∘j_m)=0` is `div(A_m∇v)=0`, `A_m` symmetric positive definite | `j=[[0,−1/λ],[λ,0]]`; general `j²=−1` | `A=[[−j₁₂,j₁₁],[j₁₁,j₂₁]]`, `det A=1`, trace `j₂₁−j₁₂>0`; `λ`: `A=diag(1/λ,λ)`; `j=i`: `A=I`, `Δv=0` | holds | none |
| 5.2 boundary: `φ_m=u_m+iv_m` is `j_m`-holomorphic and real on `[−r,r]` | constant `j_λ`, `λ→1` | `v=t`, `u=λs`, `φ=λs+it`; `dφ∘j(e₁)=iλ=i dφ(e₁)`; `dφ∘j(e₂)=−1=i dφ(e₂)`; `φ(ℝ)⊆ℝ`, `φ→id` | holds | none |
| 5.2 boundary: closed form has a primitive on `Ω` | annular `Ω`, `A_m=I+ε_mP` normalised, `Pe₂=(x−x₀)/|x−x₀|²` | `v_m=t+O(ε_m²)`; period around hole `∓2πε_m+O(ε_m²)≠0` | fails | R01 |
| 5.2 boundary: `v_m→t` in `C^∞(Ω̄)` via PDE §4.2, §5.1 | `g=t`, `ℓ=0`, `B(u,v)=∫∇v·A_m∇u` | coercive on `H¹₀`, constant `≥λ_min(A_m)/(1+C_P²)→1/(1+C_P²)`; forcing `−div((A_m−I)e₂)→0` | holds; uniformity not stated in §5.1 | C02 |
| 5.2 interior: Beltrami charts converge | constant `μ_m=a_m→0` | `ψ_m=z+a_m z̄`: `∂̄ψ_m=a_m`, `∂ψ_m=1`, Jacobian `1−|a_m|²→1`, `ψ_m→z` in `C^∞` | holds | none |
| 5.2 interior: one cutoff scale for all large `m` | `μ̃_m(0)=0`, `μ̃_m→μ̃` in `C^{ℓ+1}` | `‖χ(z)μ̃_m(εz)‖_{C^{ℓ,α}} ≤ Cε·sup_m‖μ̃_m‖_{C^{ℓ+1}}`, small uniformly in `m` | holds | none |
| 5.2 interior: `C¹` convergence of holomorphic transitions gives `C^∞` | `g_m→g` uniformly on `D_ρ` | Cauchy: `sup_{D_{ρ/2}}|g_m^{(k)}−g^{(k)}| ≤ k!(2/ρ)^k sup_{D_ρ}|g_m−g|` | holds | none |
| 5.2 pulling back: equation for `w=u∘φ⁻¹` | `φ=2z`, constant antilinear `ν₀` | `∂̄_J(u)=∂̄_J(w)∘dφ`; pushed term `ν₀∘dφ⁻¹=ν₀/2` | holds | C01 (name) |
| 5.2 pulling back: `Lᵖ` bounds transfer uniformly | `φ=λs+it` | `‖dw‖_p ≤ max(1,1/λ)·λ^{1/p}·‖du‖_p → ‖du‖_p` as `λ→1` | holds | none |
| 5.2 new step vs Wendl Cor. 2.110 | `B`, `j_k→j` in `C^∞` | source gives holomorphic embeddings `(B,i)→(Σ,j_k)` converging in `C^∞`: the interior bullet | locator exists | C03 |
| 5.2 statement (sample), gradient check | `u_m=mz`, `z/m` on `D_{1/2}` | `‖du_m‖_{Lᵖ}=m(π/4)^{1/p}` unbounded; `|d(z/m)|=1/m` | holds | none |
| 5.2 closedness check (sample) | `u_m=1/(m+2)`, `L=(0,1)` and `L=ℝ` | limit `0∉(0,1)`; `0∈ℝ` | holds | none |
| 2.4 (sample) Beltrami chart | `a=1/2`, `a=1` | `z+z̄/2`: `∂̄=1/2`, `∂=1`, Jacobian `3/4`; `a=1`: `2s`, Jacobian `0` | holds | none |
| 3.1 (input to 2.4) | `f=1_{D₁}` | `Tf=w̄` inside, `∂̄Tf=1`; `Tf=1/w` outside, `∂̄Tf=0` | holds | none |
| 5.1 headline | `u=z`, `u=z̄`, `J=i` | `∂_s z+i∂_t z=1+i·i=0`; `∂_s z̄+i∂_t z̄=1+i(−i)=2≠0` | holds | none |

- Merge base against head: 7 layers, none removed, retitled or added; no heading removed; no Lean declaration added, removed or restated; no file changed outside the folder.
- Source locators read: Wendl Theorem 2.109 and Corollary 2.110 (`wendl-lectures` lines 3523–3537); the new McDuff–Salamon locator (proof of Theorem B.4.2, p. 572) was not readable.
- Cross-roadmap citations resolved: PDE §4.2 (D17) and §5.1 (E20) on `main` and at the open head that revises PDE (identical text); PseudodifferentialOperators Layer P5 §5.2 on `main`; consumers HeegaardFloer F2.3 and AnalyticStableMaps still cite PH5.2, whose statement is unchanged.
- Library declarations: the diff adds no Lean names. `Suggested.lean` is unchanged, and its 11 elaborated signatures were read against the README; the planar PH5.2 form has fixed data and is unaffected.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PseudoholomorphicCurveAnalysis/Suggested.lean` exits 0 with six `sorry` warnings and nothing else.
- Overlap check: read the scope of, and searched, HeegaardFloer (on `main` and at its open head), PDE and ComplexKahlerGeometry (open head), AnalyticStableMaps, SobolevMapsBetweenManifolds and TeichmullerGeometry (on `main`). The converging isothermal charts are owned here (TeichmullerGeometry 7.4 owns only the `L^∞` Beltrami parameter theory), and the Dirichlet and global `Hᵏ` theory is PDE's, consumed by citation. Nothing else is shared.
- Ownership: no other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 4 passages compared with 1 source (`wendl-lectures`, Theorem 2.109 and Corollary 2.110), none shared beyond the formula-forced phrase "converge in `C^∞`". Largest share McDuff–Salamon, 34 of the 39 theorem-level locators; its text was not readable, so it was not compared. No layer added, removed or reordered, so the arrangement was not compared.

Research link: PH5.2's uniform estimates under varying domain structures `j_m → j` are the local analytic input of Gromov compactness (McDuff–Salamon 2012, Theorem B.4.2 and §4.1; Wendl 2010, Corollary 2.110). HeegaardFloer F2.3 and AnalyticStableMaps on `main` consume them. This rests on the README's references, those roadmaps' texts and `wendl-lectures` line 3530.

## Not verifiable

- McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology*, 2nd ed., proof of Theorem B.4.2 (p. 572), the passage the new paragraph says assumes converging charts without comment. It is not in the roadmap's source manifest. One web search found no copy on either author's page, and the publications page of Salamon's ETH homepage returned 404.

Automatic checks set aside as false positives: the citation resolver's lead that PseudodifferentialOperators has no P5.2. The README means Layer P5, §5.2 (the bundle `W^{k,p}` carrier), which exists on `main`; the citation is in untouched text.

## Source issues

- **Misprint** in wendl-lectures at Theorem 2.109, printed p. 80: the source says the map `Ψ`, defined on a neighbourhood of `i` in `J^m(B^{2n})`, satisfies `Ψ(0) = u`; it should be `Ψ(i) = u` (equivalently `Ψ(J_0) = u` in the parametrisation (2.42)); affects nothing.

## For the human reviewers

- **Not tested.** McDuff–Salamon has the largest share of the README's locators (34 of 39 theorem-level locators) and could not be read. The changed passage's wording was compared only with `wendl-lectures`, and the new locator (p. 572) is unverified.
