# Review of EinsteinConstraintEquations (pull request #5649 at b2bd6d2)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The local deformation theorems of §9.2 and §10.2 ask for smallness only in a weighted `L²` norm, where Corvino–Schoen (and Corvino, as they recall it) need a weighted Hölder norm, and the weight `ρ` is never defined; the density statement of §9.3 names a weight `δ` it never fixes and omits the order of decay, so it claims more than PositiveMass §2.1 supplies; and the Brill–Lindquist mass in `Suggested.lean` is stated through a private flux although the pinned Tau Ceti already has the ADM flux and the Schwarzschild mass. There are five small corrections and no format notes. The formulas, exponents and Checks of all eleven layers were recomputed and agree. For the human reviewers: the most-cited source could not be read, and several statements are the roadmap's own.

## R01 (P2) — §9.2 and §10.2 ask for smallness in weighted `L²` only, and never define the weight; the sources need a weighted Hölder norm

An implementer of §9.2, §10.2 and everything built on them (§9.3, §10.3) is given a theorem the cited papers do not prove and a route that does not close. §9.2 says "`‖·‖_ρ` is the norm of `L²_{ρ^{−1}}`" (line 967) and concludes a smooth `g′` with `Scal_{g′} = S` whenever `‖S − Scal_g‖_ρ < ε`; §10.2 uses the same norm (line 1057). Corvino–Schoen's Theorem 2 (§4, p. 13 of arXiv:gr-qc/0301071v1; CS06 lines 570–580) assumes the difference lies in `C^{k,α}_{ρ^{−1}} × C^{k+1,α}_{ρ^{−1}}` and is small in that norm, and the paragraph after it (CS06 lines 589–592) recalls Corvino's theorem with smallness "in a weighted Hölder norm". The route of §9.2 itself needs it: the iteration must bound the quadratic remainder `Scal(g + h) − Scal(g) − DScal_g(h)`, which contains `h·∇²h` and `(∇h)²`, by the square of the norm of `h`; from `f ∈ L²_{ρ^{−1}}` the variational solution `h = ρL*N` is controlled in weighted `H²` only, and `(∇h)² ∈ L²` needs `H¹ ⊂ L⁴`, which fails for `n ≥ 5`.

The weight is also left open: "`ρ > 0` on `Ω` is Chruściel and Delay's weight" (line 965) names no function. Corvino–Schoen's Theorem 3 (p. 14; CS06 lines 612–615) takes `ρ = d^N`, `N ≥ 5`, or `ρ = e^{−1/d}` near `∂Ω`, `d` the distance to `∂Ω`, and their smooth conclusion uses the exponential weight and a difference in `C_c^∞(Ω)`.

Smallest change: in §9.2 define `ρ` (equal to `e^{−1/d}` near `∂Ω`) and let `‖·‖_ρ` be the weighted Hölder norm `C^{0,α}_{ρ^{−1}}` (in §10.2, `C^{0,α}_{ρ^{−1}} × C^{1,α}_{ρ^{−1}}`), keeping `L²_ρ` and `H^k_ρ` for the linear estimates of the route and of §10.1; or state Chruściel–Delay's form, their Theorem 5.9 (arXiv:gr-qc/0301073v2; CD03 lines 1198–1210), where the data are small in an exponentially weighted Sobolev norm of order `k > n/2`.

## R02 (P2) — The density statement of §9.3 fixes neither the weight nor the order of decay, and for some admissible weights it is false

§9.3 says a scalar-flat AE metric with one end and `m > 0` "is the limit in `W^{2,p}_δ` of scalar-flat metrics that are Schwarzschild outside a compact set" (lines 992–994). No `δ` is in scope in Layer 9; the only `δ` the README fixes is Layer 5's (`2 − n < δ < 0`, `δ ≥ −ϑ`), and §9.3 does not assume `g − e ∈ W^{2,p}_{−ϑ}` as §5.1 does, nor `ϑ > (n − 2)/2`, without which `m` is not defined (PositiveMass §0.2).

The two readings differ. If `g_j` is Schwarzschild at infinity then `g_j − e = O(r^{2−n})`, so `g_j − g ∈ W^{2,p}_δ` forces `g − e ∈ W^{2,p}_δ`; a metric with `g − e` of exact order `r^{−ϑ}`, `ϑ < n − 2`, is not in `W^{2,p}_δ` for `δ ≤ −ϑ` (PositiveMass §0.3: `O(r^{−t})` lies in `W^{k,p}_δ` exactly when `δ > −t`), so at `δ = −ϑ` no such sequence exists. The route's input, PositiveMass §2.1, gives convergence only in `W^{2,p}_{−q}` for `(n − 2)/2 < q < min(t, n − 2)` (and `C²` on compact sets), for order `t > (n − 2)/2` and integrable scalar curvature, and says the strict loss `q < t` is needed. With `q < n − 2` the gluing step is fine: the correction on `{r ≥ R}` is `O(r^{2−n})` and its `W^{2,p}_{−q}` norm tends to `0`.

Smallest change: "If `(M, g)` is AE of order `ϑ > (n − 2)/2`, scalar-flat, with one end and mass `m > 0`, then for every `q` with `(n − 2)/2 < q < min(ϑ, n − 2)` it is the limit in `W^{2,p}_{−q}` of …".

## R03 (P2) — The Brill–Lindquist mass is stated through a private flux, while the pinned Tau Ceti has the ADM flux, the conformally flat flux density and the Schwarzschild mass

`Suggested.lean` defines `conformallyFlatMassFlux` (line 166) and states `tendsto_massFlux_brillLindquist` with it, and §8.3 says PositiveMass §0.2's mass "is the limit of" that expression. So the Lean headline does not mention the ADM mass, and an implementer would build a second flux beside the library's. At the pin, `TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.lean` has `TauCeti.normalizedCoordinateFlux` (PositiveMass §0.2's flux), `TauCeti.coordinateFluxIntegrand_conformal` (the flux density of `f δ_ij` is `(1 − n)` times the radial derivative of `f`, which is the identity §8.3 uses) and `TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow` (the metric `(1 + c|x|^{2−n})^{4/(n−2)} δ` has mass `2c`: the mass bullet of §8.2 at infinity, and the case `N = 1`, centre `0`, of §8.3). The module docstring's reason "the ADM mass [is] not defined here" (lines 61–62) and the Tau Ceti contracts, which list none of these, are then incomplete.

The headline is statable against the library; this elaborates at the pins with `sorry` as its only warning:

```lean
import Mathlib
import TauCeti.Geometry.Manifold.Riemannian.AsymptoticallyEuclidean.Flux
open Filter Topology
noncomputable def bl {n N : ℕ} (m : Fin N → ℝ) (c : Fin N → EuclideanSpace ℝ (Fin n))
    (x : EuclideanSpace ℝ (Fin n)) : ℝ := 1 + ∑ i, m i / (2 * ‖x - c i‖ ^ (n - 2))
theorem bl_mass {n N : ℕ} (hn : 3 ≤ n) (m : Fin N → ℝ) (c : Fin N → EuclideanSpace ℝ (Fin n)) :
    Tendsto (TauCeti.normalizedCoordinateFlux fun y : EuclideanSpace ℝ (Fin n) ↦ fun i j ↦
      if i = j then bl m c y ^ (4 / ((n : ℝ) - 2)) else 0) atTop (𝓝 (∑ i, m i)) := by
  sorry
```

Smallest change: state `tendsto_massFlux_brillLindquist` with `TauCeti.normalizedCoordinateFlux`, drop `conformallyFlatMassFlux`, import that module, and list the three declarations under "From Tau Ceti" (§8.2's mass at infinity then cites the library theorem; the inner end stays a target).

## C01 — EllipticProblemsOnNonsmoothDomains is on main, so the README's line about its pull request and three sentences of the description are out of date

The README says, under the contracts (line 1379), "This roadmap is in TauCetiRoadmap PR 5483, cited at its head commit `1fa24b490`". That pull request was merged on 2026-12-13 and the roadmap is on main with §5.3, §7.1 and §7.2 as cited; a README also cites a supplier by name and section, not by pull-request number or commit. Delete the sentence. In the description, "EllipticProblemsOnNonsmoothDomains (#5483) §5.3, §7.1, §7.2" loses the number, and "except the three sections of EllipticProblemsOnNonsmoothDomains, which is not on main yet" becomes "every reference resolves".

## C02 — §7.2 credits Holst–Nagy–Tsogtgerel with the vacuum theorem; their theorem assumes a nonzero energy density

§7.2 (lines 821–823) and the Scope (line 1263) say both papers "prove existence for Yamabe-positive metrics with small nonzero `σ` and arbitrary `τ`". Holst–Nagy–Tsogtgerel's Theorem 1 (§3.1 of arXiv:0712.0798v5; HNT09 lines 669–683) assumes a density `ρ ≠ 0` (and small `σ`, `ρ`, `j`), in dimension 3; the vacuum statement with `σ ≢ 0` is Maxwell's Corollary 1 (arXiv:0804.0874v1, p. 4; Max09 lines 145–149), which takes the global supersolution from Holst–Nagy–Tsogtgerel (his Proposition 1) and needs no global subsolution (his Theorem 1). Would read: "Maxwell (2009, Corollary 1), with the global supersolution of Holst, Nagy and Tsogtgerel (2009), proves existence in dimension 3 for …".

## C03 — §6.2 cites Choquet-Bruhat–Isenberg–York 2000 for closed manifolds; that paper treats asymptotically Euclidean manifolds

§6.2 is on a closed `M` and cites "Choquet-Bruhat, Isenberg and York 2000" (line 742). The paper's subject, by its title and abstract (arXiv:gr-qc/9906095v2, p. 1; CBIY00 lines 6–13, 35–40), is AE manifolds of dimension `n ≥ 3`, with the closed case attributed there to earlier papers. It supports §5.4–§5.5 (AE, any `n ≥ 3`, non-constant mean curvature by the implicit function theorem), which do not cite it. Move the citation to §5.5; for §6.2 Bartnik–Isenberg 2004, §4.1, stays.

## C04 — No statement carries a locator finer than an article or a chapter

The overview says the sources "are cited by chapter or article" (line 43), so a reader cannot check a statement against its source without searching the paper; the two attribution slips above went unnoticed that way. The locators read for this review, in the arXiv versions: Bartnik–Isenberg, §3.2 after (43) (the kernel of `DΦ*` and Killing fields, §1.3) and §4.1, (59) with the paragraph after it (§5.4); Corvino–Schoen, Theorem 2 in §4 (§10.2) and Theorem 3 with Lemma 4.1 in §4.1 (§10.1); Maxwell, Theorem 1, Proposition 1 and Corollary 1 (§7.1–§7.2); Holst–Nagy–Tsogtgerel, Theorem 1 in §3.1; Chruściel–Delay, Theorem 5.4 (the isomorphism on the complement of the kernel, uniform near reference data, §10.1) and Theorem 5.9 (§10.2); Choquet-Bruhat–Isenberg–Pollack, (4)–(5), (12)–(13) and (15) (§11.1, §11.3) and Theorems 1–2 with Tables 1–2 in §4.3 (§11.2). Adding these, and the like for the other cited statements, is the change.

## C05 — The description counts six Tau Ceti modules; the file imports five

"`Suggested.lean` imports Mathlib and six Tau Ceti modules": lines 4–8 import five (`Yamabe.FirstEigenvalue`, `Yamabe.ConformalLaplacian`, `Convex.SchauderFixedPoint`, `Singular.BrouwerFixedPoint`, `Killing.Basic`). After R03 it would be six.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §1.2 adjoint `(A, B)` | recomputed both derivatives of `Φ₁`, integrated by parts | `B = 2N((tr k)g − k) − ½𝓛_Xg + (div X)g`; `Φ₁` terms sum to `½𝓛_Xk − ½(div X)k − ½div(k(X))g` | agrees | none |
| §1.2 divergence identity, symbols | Bochner + contracted Bianchi; trace of symbols | `div L*N = −½N dScal`; traces `(n−1)|ξ|²N`, `(n−1)⟨ξ,X⟩` | agrees | none |
| §1.3 KIDs = kernel at `(N, 2X)` | hyperboloid `(g, g)`, translation; factor `c` | `tr K = ΔN + div(k(X))`, `A(N,2X) = K − (tr K)g`; `B(N,cX) = (n−1)N(2−c)g` | agrees; only `c = 2` | none |
| §1.3 finite type | `(e, 0)`, hyperboloid | `1 + n + n + n(n−1)/2 = (n+1)(n+2)/2`, attained | agrees | none |
| §2.1 Weitzenböck, covariance, Euclidean CKVs | `X = 2⟨b,x⟩x − |x|²b`; `e^{2f}g`; `n = 2` | symmetric part `2⟨b,x⟩δ`; `div_{g̃}(θ^{−2}A) = θ^{−2n/(n−2)}div A`; count `(n+1)(n+2)/2` | agrees | none |
| §2.3 system and covariance | `n = 3`; hyperboloid; nonconstant `θ` | `N₊ − 4n/(n−2) = −N₋`; `8, 5, 7, 6, 2/3`; `−n(n−1) + (n−1)n = 0`; `θ^{2+q} ≠ 1` | agrees | none |
| §3.1 `monotone_iteration` | `√x` on `[1/4, 4]`; `ℚ`, `x + (2−x²)/4` | limit `1` both ends; `T1 = 5/4`, `T2 = 3/2`, `T′ = 1 − x/2 ≥ 0`, no fixed point | agrees | none |
| §3.3 ratio argument | `a = 1, b = 0` on `Sⁿ`; hyperbolic `a = 0` | `a_nΔ⁺θ = a₁(θ^{−N₋} − θ) + b(θ − θ^{N₊})`; `φ^{1+N₋} = 1/(n(n−1))` | agrees | none |
| §3.4 obstructions | torus, sphere | `Scal_{g₁} = λ₁ψ^{1−N₊}`; `λ₁∫ψφ = ∫ψ(aφ^{−N₋} − bφ^{N₊})` | agrees | none |
| §4.2 `cmc_lichnerowicz_iff`, §4.3 | Kasner torus; sphere `σ = 0`; `β = 0` rows | `𝒩(εv) = a₁(ε − (εv)^{−N₋}) + εβv((εv)^{N₊−1} − 1) ≤ 0`; `φ^{4n/(n−2)} = |σ|²/(b_nτ²)` | agrees with the known table | none |
| §5.2 homogeneous solutions | `λ = 3 − n`, `n ≥ 4`; `n = 3`; `∇r^{2−n}` | `c′ = c/2` and `c′ = −(1−2/n)c/2` force `c = 0`; `Δ_L(x r^{2−n}) = 2(2−n)(2−2/n)x r^{−n}` | agrees; degrees `ℤ_{≥0} ∪ ℤ_{≤2−n}` | none |
| §5.6 mass formula | `φ = 1 + m/(2r)`, `n = 3`; cross terms | shift `2A`, `A = ∫a_nΔ⁺φ/(a_n(n−2)|S|)`; `1/(16π)`, `16πm`; exponents `n−2−ϑ−ϑ′`, `n−2−2ϑ′` | agrees | none |
| §6.3, §7.2 barriers | constants `c₊`, `c₀` | `b_n(min τ² − 2C_g²b_n‖dτ‖²) > 0`; `2‖σ‖²c₀^{−N₋} ≤ R_min c₀/2`, `2K_τ²c₀^{N₊} = R_min c₀/2` | agrees | C02 (attribution) |
| §8.2, §8.3 masses | inversion at `x_i`, `a^{n−2} = m_i/2`; flux of `w e` | `(a/ρ)^{n−2}(m_i/2)a^{4−2n}ρ^{n−2} = 1`; `M_i = m_i(1 + Σ m_j/(2r_ij^{n−2}))`; flux `−½r^{n−1}⨍∂_r w → 2c` | agrees | R03 (carrier) |
| §9.1 static potentials | `e`, `Sⁿ`, `ℍⁿ`; `n = 1` | trace `(1−n)ΔN = 0`; `nN − N − (n−1)N = 0`; `n = 1` every `N` passes, so `2 ≤ n` needed | agrees | none |
| §9.2, §10.2 deformation | quadratic remainder in `L²`; Corvino–Schoen Thm 2 | `(∇h)² ∈ L²` needs `H¹ ⊂ L⁴`, false for `n ≥ 5`; source norm `C^{k,α}_{ρ^{−1}}` | overclaim | R01 |
| §9.3 gluing and density | translated Schwarzschild; `δ = −ϑ` | expansion `(m/2)(n−2)⟨c,x⟩|x|^{−n}`; Jacobian `m̃ⁿ`; `r^{−ϑ} ∉ W_{−ϑ}` | gluing agrees; density open | R02 |
| §10.1 estimate modulo the kernel | `k = 0` split; Chruściel–Delay Thm 5.4 | kernel of `X ↦ −½𝓛_Xg + (div X)g`: trace `(n−1)div X = 0`, Killing; source: uniform inverse near `(K₀, g₀)` | agrees | none |
| §10.3 fixed-point criterion | `Q ↦ Q − P⁻¹κ(Q)` | `|Q − P⁻¹κ(Q) − Q₀| ≤ r`; `K = 10` for `n = 3` | agrees | none |
| §11.1 Einstein–scalar | Hamiltonian × `φ^{N₊}`; `V = Λ` | `N₊ − q = 1`; coefficient `b_nτ² − 2V`; source prints `4V` against its own (4) | README right | source issue |
| §11.3 Einstein–Maxwell | scalings `φ^{−6}` | `|Ẽ|² = φ^{−8}|E|²`, exponent `5 − 8 = −3`; matches source (15) × `(−8)` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LorentzianGeometry §4.1 | yes | yes | `k(X,Y) = g(∇_Xν, Y)`, hyperboloid `k = h` |
| Conventions | Yamabe §0.2, §1.2 | yes | yes | scalar law, covariance, `λ₁` and eigenfunction |
| Conventions | PositiveMass §§0.1–0.4, §1.1 | yes | yes | Bartnik weights, mass `2c` |
| 1.1 | LorentzianGeometry §4.1 | yes | yes | `2G(ν,ν) = S + H² − |k|²`, `G(ν,·) = div k − dH` |
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor |
| 1.2 | RiemannianGeometry §1.1 | yes | yes | Ricci and second Bianchi identities |
| 1.2 | SemiRiemannianFoundations §2.5 | yes | yes | `div G = 0` |
| 1.2 | PositiveMass §2.2 | yes | yes | Check only: `DScal_e(h) = div div h + Δ⁺tr h` |
| 1.3 | LorentzianGeometry §4.1 | yes | yes | |
| 1.3 | SemiRiemannianFoundations §2.5, §4.1 | yes | yes | Gauss–Codazzi, shape operators |
| 1.3 | RiemannianGeometry §1.1 | yes | yes | |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | |
| 2.2 | PseudodifferentialOperators §5.2, §6.1, §6.2 | yes | yes | bundle `W^{k,p}`, parametrices, `1 < p < ∞` estimates |
| 2.3 | Yamabe §0.2 | yes | yes | |
| 3.2 | RiemannianGeometry R5c | yes | yes | closed realization, positivity |
| 3.2 | Yamabe §1.3 | yes | yes | strong maximum principle |
| 3.2 | PseudodifferentialOperators §5.2 | yes | yes | |
| 3.3 | Yamabe §1.3 | yes | yes | |
| 3.4 | Yamabe §0.2, §1.2 | yes | yes | |
| 3.4 | RiemannianGeometry R5c | yes | yes | |
| 3.4 | PositiveMass §3.0 | yes | yes | `λ₁φ^{−4/(k−2)} > 0` |
| 4.2 | Yamabe §1.2 | yes | yes | Check only: `λ₁ ≤ ⨍Scal` |
| 5.1 | PositiveMass §0.1, §0.3, §1.1 | yes | yes | |
| 5.2 | RiemannianGeometry R8.1, R8.2 | yes | yes | eigenvalues `d(d + m − 1)` on `S^m` |
| 5.2 | EllipticProblemsOnNonsmoothDomains §5.3, §7.1, §7.2 | yes (on main) | yes | systems included; `δ = l − β_∞ − d/p` |
| 5.2 | PositiveMass §1.1 | yes | yes | |
| 5.3 | EllipticProblemsOnNonsmoothDomains §7.2 | yes | yes | asymptotics at infinity |
| 5.3 | PseudodifferentialOperators §6.1 | yes | yes | |
| 5.3 | PositiveMass §1.1 | yes | yes | |
| 5.4 | PositiveMass §1.1, §1.4 | yes | yes | weighted Poincaré; conformal-Laplace index |
| 5.4 | Yamabe §0.2 | yes | yes | `Q_ĝ(v) = Q_g(uv)` |
| 5.5 | PositiveMass §1.4 | yes | yes | |
| 5.6 | PositiveMass §0.2, §0.4, §1.4 | yes | yes | |
| 6.1 | PseudodifferentialOperators §5.2 | yes | yes | |
| 6.2 | PseudodifferentialOperators §6.2 | yes | yes | |
| 7.2 | Yamabe §1.3, §1.4 | yes | yes | Green kernel for `λ₁ > 0` |
| 7.2 | RiemannianGeometry R5c | yes | yes | |
| 8.1 | Yamabe §0.2 | yes | yes | |
| 8.2 | PositiveMass §0.2, §0.4 | yes | yes | |
| 8.3 | PositiveMass §0.2, §0.4 | yes | yes | see R03 for the library's flux |
| 9.2 | PseudodifferentialOperators §6.2 | yes | yes | |
| 9.3 | PositiveMass §0.4, §1.4, §2.1, §8.1, §8.2 | yes | §2.1 only in `W^{2,p}_{−q}`, `q < min(t, n−2)` | R02 |
| 10.1 | PseudodifferentialOperators §6.2 | yes | yes | |
| 11.2 | RiemannianGeometry R5c | yes | yes | smooth potential `R − |dΨ|²` |
| Scope | Yamabe §9.1 | yes | yes | comparison only |


Downstream use: Isenberg's classification (§4.2–§4.3, from the overview), 6 clauses: closed connected `M` → Mathlib; `L_g` → `TauCeti.Yamabe.conformalLaplacian`; `λ₁` → `TauCeti.Yamabe.firstEigenvalue`; `a, β ≥ 0` → statement; positive solution → §3.2; seeds and TT tensors → §2.2–§2.3. In Lean as `cmc_lichnerowicz_iff`.

Downstream use: the AE maximal criterion (§5.4), 5 clauses: AE end → PositiveMass §0.1; `W^{2,p}_δ` → PositiveMass §1.1; `Y_g` → §5.4; `L_g` → Tau Ceti; solution with `φ − 1 ∈ W^{2,p}_δ` → §5.4. Not in Lean: weighted Sobolev spaces on AE manifolds are not at the pin (`TauCeti.MemWeightedSobolev` is on subsets of `ℝⁿ`), as the docstring says.

Downstream use: gluing modulo KIDs (§10.3), 6 clauses: annular domain → statement; `𝒦₀` → §1.2–§1.3; weight `ρ` and norm → §9.2 (R01: not defined); uniform deformation → §10.2; family `Q ↦ (g_Q, k_Q)` → statement; fixed point → `TauCeti.brouwerFixedPoint_compactConvex`.
- Source locators checked against the text: 16, in 7 texts (Bartnik–Isenberg, Corvino–Schoen, Chruściel–Delay, Maxwell, Holst–Nagy–Tsogtgerel, Choquet-Bruhat–Isenberg–Pollack, Choquet-Bruhat–Isenberg–York).
- Library declarations opened at the pins: `TauCeti.Yamabe.firstEigenvalue`, `sign_sInf_weakYamabeQuotient_eq` (`Analysis/PDE/Yamabe/FirstEigenvalue.lean`), `conformalLaplacian` (`Analysis/PDE/Yamabe/ConformalLaplacian.lean`), `schauderFixedPoint_closedConvex_continuousOn` (`Analysis/Convex/SchauderFixedPoint.lean`), `normalizedCoordinateFlux`, `coordinateFluxIntegrand_conformal`, `tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow` (`Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.lean`), `MemWeightedSobolev` (`Analysis/Sobolev/Weighted.lean`); the 28 `#check` lines elaborate.
- Cross-roadmap citations resolved: 45 rows above, all on main (0ef20a0).
- Dependency check output: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/EinsteinConstraintEquations/Suggested.lean`, 11 `sorry` warnings, nothing else. `#check @name` types compared with the README: `flatDiv` and `brillLindquist` do not mention `[FiniteDimensional ℝ E]`, which neither needs. One-tactic probe (`rfl`, `simp`, `infer_instance`, `tauto`, `simp_all`, `positivity`) on a probe copy: none of the 11 closes.

Overlap check: read PositiveMass, Yamabe, LorentzianGeometry; nothing shared (PositiveMass leaves the dominant energy condition and spacetime ADM momentum out; LorentzianGeometry leaves the Cauchy problem and asymptotic flatness out; Yamabe has no Lichnerowicz equation). No open pull request states KIDs, the conformal Killing operator, static potentials, Brill–Lindquist data or Corvino's theorems.

Source independence: 8 passages compared with 7 sources, none shared; largest share Choquet-Bruhat 2009, 5 of 30 locators; contents compared with Bartnik–Isenberg 2004 (the second largest, 4 of 30): independent; the contents of Choquet-Bruhat 2009, Chapter VII, could not be read.

Research link: Layers 9–10 are the gluing theorems of Corvino (2000) and Corvino–Schoen (2006); Layer 7 the far-from-CMC theory of Holst–Nagy–Tsogtgerel (2009) and Maxwell (2009); Layer 4 Isenberg's classification (1995); Layer 11 Choquet-Bruhat–Isenberg–Pollack (2007). Rests on the README's sources and the texts of these read here.

## Not verifiable

- Choquet-Bruhat 2009, Chapter VII (§2.2, §2.3, §4.3, §5.4, §5.5): a book, no open copy; not requested.
- Lichnerowicz 1944 (§2.3): not fetched; no locator to check.
- Isenberg 1995 (§4.2, §4.3), Isenberg–Moncrief 1996 (§6.3), Brill–Lindquist 1963 (§8.3), Bartnik 1986 (§5.3): the sources service found no legal copy by DOI.
- Corvino 2000 (§9.2, §9.3), Christodoulou–Ó Murchadha 1981 (§5.3): the DOI resolves only to a paywalled page; Corvino's theorem was read only as Corvino–Schoen recall it.

## Source issues

- **Misprint** in Bartnik–Isenberg 2004 at §4.1, equation (59), p. 17 of arXiv:gr-qc/0405092v1: the source says the quotient has numerator `|∇f|² + Rf²`; it should be `8|∇f|² + Rf²`, the conformally invariant form matching its `(1/8)R` Lichnerowicz equation; affects nothing.
- **Misprint** in Choquet-Bruhat–Isenberg–Pollack 2007 at equation (12) and the definition of `B_{τ,ψ}`, p. 4 of arXiv:gr-qc/0610045v2: the source says the potential term is `4V(ψ)`; it should be `2V(ψ)`, as its constraint (4) with (8) gives; affects nothing.

## For the human reviewers

- **Not tested.** Choquet-Bruhat 2009, Chapter VII, has the largest share of the locators (5 of 30); neither its text nor its contents could be read, so wording and arrangement were not compared with it.
- **Scope.** The description says "The text has not been checked against the sources", and lists as the roadmap's own, with no refereed statement behind them, §5.2, §5.3's route, §5.6, §6.3, §7.2's constants, §8.3's inner masses and §§11.2–11.3.
