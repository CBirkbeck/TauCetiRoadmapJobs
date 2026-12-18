# Review of HomogeneousDynamicsOnHyperbolicManifolds (pull request #7159 at f573750)
**Verdict:** needs changes

**Summary.** Changes are needed. The equidistribution of pushed totally geodesic orbits in §2.6 is false for `k ≤ n − 2`, because `SO₀(k, 1)` alone is not a symmetric subgroup. Three P2 findings follow: `Suggested.lean` leaves out headlines it could state and does not name the ones it cannot; §4.5 gives the wrong normalisation for the finite-index embedding; and two inputs of §3.3 are cited from supplier statements that do not cover the parameters of `ℍⁿ`. There are three small corrections and three format notes, and nothing is left for a human to decide.

## R01 (P1) — In §2.6, the equidistribution of pushed totally geodesic orbits is false for `k ≤ n − 2`: `H = SO₀(k, 1)` is not a symmetric subgroup, and `x H c_t` can stay inside a closed orbit of `SO₀(k + 1, 1)`.

As written, an implementer is asked to prove a false statement, and the theorem cited for it (Eskin–McMullen, Theorem 1.2) applies only to symmetric subgroups. The bullet in §2.6 (lines 434–439) takes, for every `1 ≤ k ≤ n − 1`, "`H = SO₀(k, 1)` embedded on the first `k + 1` coordinates, `c_t = exp(t X_{k+1})` the boost normal to `H`". Both `H` and `c_t` lie in `SO₀(k + 1, 1)` on the first `k + 2` coordinates, so `x H c_t ⊂ x·SO₀(k + 1, 1)` for every `t`.

Here is a counterexample with `n = 3`, `k = 1` (`H = A`). Take `Γ = PSL(2, ℤ[i])` through `ι₃`. It contains `PSL(2, ℤ)`, a lattice in a conjugate `g SO₀(2, 1) g⁻¹`. A hyperbolic element of `PSL(2, ℤ)` is conjugate inside `g SO₀(2, 1) g⁻¹` to an element of `g' A g'⁻¹`, with `g' ∈ g SO₀(2, 1)`. So `x = Γg'` has a closed `A`-orbit, as the hypothesis asks. But `x A c_t ⊂ Γ g SO₀(2, 1)`, a closed `μ_Γ`-null set (the frame bundle of the immersed modular surface). Take a continuous `f ≥ 0` with compact support off that set and `∫ f dμ_Γ > 0`. Then `∫ f(y c_t) dν(y) = 0` for every `t`.

The "analogue `V H c_t ⊂ H c_t U`" of the wavefront lemma fails for the same `k`. An `m ∈ M` rotating `e_{k+1}` towards `e_{k+2}` gives an unbounded `c_{−t} m c_t` that `c_{−t} H c_t` cannot absorb. For `k = n − 1` the statement is right: `SO₀(n − 1, 1)` is the identity component of the fixed group of conjugation by `diag(1, …, 1, −1)`, and the Check for `n = 3`, `k = 2` is this case.

Repair: take `H = SO₀(k, 1) × SO(n − k)`, the identity component of the stabiliser of the totally geodesic `k`-plane. It is the symmetric subgroup fixed by conjugation by `diag(1_{k+1}, −1_{n−k})`. Keep the lattice hypothesis on `Γ ∩ gHg⁻¹`. Alternatively, restrict both the bullet and the wavefront analogue to `k = n − 1`.

## R02 (P2) — `Suggested.lean` leaves out headline theorems it can state with its own carriers, and its docstring names only Layers 3 and 5 as not statable.

As it stands, the acceptance test does not test most of the Summary's headlines: mixing of all orders, the power-saving count for every lattice when `n = 2, 3`, the spectral gap, the Layer 7 counts, Margulis's count and unique ergodicity. A reader also cannot tell which of these were left out because they cannot be stated. The module docstring (lines 9–13) gives a reason only for the representation-theoretic statements of Layers 3 and 5.

At least two of the missing headlines are statable with the file's own `FrameSpace`, `frameFlow`, `IsLattice` and `ballVolume`. Both elaborate at the pins:

- mixing of all orders (README 2.2), witness below;
- the `n = 2, 3` case of the power-saving count (README 6.4 and the Summary). This is `card_dist_le_sub_ballVolume_isBigO` with `hn : n = 2 ∨ n = 3` and `hyperbolicMeasure n D < ∞` in place of the compactness hypothesis.

The Layer 4 section states only `hardy_cusp`, the one-dimensional Hardy inequality. That is a step of the route to `λ₁ > 0`, not the spectral gap itself.

Repair: add these two statements. For each remaining headline, either state it or name it in the docstring with the carrier it lacks. Examples are the Riemannian structure and `H¹` of `Γ\ℍⁿ` for `λ₁`, and the closed geodesics of `Γ\ℍⁿ` for Layer 7 and for Margulis's count.

```lean
theorem frameFlow_mixing_allOrders (hn : 2 ≤ n) (hΓ : IsLattice Γ) (μ : Measure (FrameSpace Γ))
    [IsProbabilityMeasure μ] (hμ : ∀ h, MeasurePreserving (rightAct Γ h) μ μ) (k : ℕ)
    (A : Fin (k + 1) → Set (FrameSpace Γ)) (hA : ∀ i, MeasurableSet (A i)) :
    Tendsto (fun t : Fin (k + 1) → ℝ => μ.real (⋂ i, frameFlow Γ (by omega) (t i) ⁻¹' A i))
      (⨅ (i : Fin (k + 1)) (j : Fin (k + 1)) (_ : i < j), comap (fun t => t j - t i) atTop)
      (𝓝 (∏ i, μ.real (A i))) :=
  sorry
```

## R03 (P2) — In §4.5, the scaling `[Γ : Γ']^{1/2}` asked for in the finite-index embedding is wrong: with the invariant probabilities of the Conventions, the plain pullback is already isometric.

An implementer following the text would try to prove that a map multiplying norms by `[Γ : Γ']^{1/2}` is an isometry. The section (lines 644–646) asks to prove that "`L²₀(Γ\G)` embeds isometrically and `G`-equivariantly (after the scaling `[Γ : Γ']^{1/2}`) into `L²₀(Γ'\G)`".

For `p : Γ'\G → Γ\G`, the measure `p_*μ_{Γ'}` is a `G`-invariant probability on `Γ\G`. By the uniqueness of §1.5 it equals `μ_Γ`, so `‖f ∘ p‖ = ‖f‖`. The scaled map has norm `[Γ : Γ']^{1/2}`; for index `6` that is `√6`. With the unnormalised `m_G` the factor would be `[Γ : Γ']^{−1/2}`, so neither reading makes the sentence true.

The consequence drawn in §4.5, that `HasSphericalGap` passes from `Γ'` to `Γ`, still holds, because the gap inequality is homogeneous. Repair: delete the parenthesis, or say "by pullback along `Γ'\G → Γ\G`, isometric for `μ_{Γ'}` and `μ_Γ`".

## R04 (P2) — Two inputs of §3.3 are cited from SpecialFunctionsRankOneSymmetricSpaces Layer 0 at parameters its statements exclude: the spherical functions of `ℍⁿ` have `β = −1/2`, and `Ξ` is the case `λ = 0`.

As written, the route rests on supplier statements that do not cover what it uses. §3.3 (lines 530–533) cites two inputs:

- **Monotonicity.** It gets that `σ ↦ φ_{−iσ}(a_t)` is monotone from "the Laplace representation of SpecialFunctionsRankOneSymmetricSpaces §0.4". On main, that section states `jacobiFunction_laplace` only for real `α > β > −1/2`. But `φ_λ = φ_λ^{(n/2−1, −1/2)}` (that roadmap's Conventions), so `β = −1/2`.
- **The bound on `Ξ`.** It takes `Ξ(a_t) ≤ C_n(1 + |t|) e^{−ρ|t|}` "from the asymptotics of §0.3". There, `tendsto_jacobiFunction_mul_exp` assumes `Im λ < 0` and the connection formula assumes `iλ ∉ ℤ`. Both exclude `λ = 0`.

Both bounds follow from the same supplier's §3.1, Harish-Chandra's integral `φ_λ(x) = ∫ [x, b̃]^{−(iλ+ρ)} dσ(b)`. At `λ = −iσ` the integrand is `[x, b̃]^{−(σ+ρ)}`, which is convex in `σ`. Evenness is §3.2's `φ_λ = φ_{−λ}`. At `λ = 0` the integral can be estimated directly. Repair: cite §§3.1–3.2 for these two bounds and add §3.1 to the *Needs:* line.

## C01 — Two roadmaps named as owners or as the main consumer do not exist.

GeometricallyFiniteKleinianGroups ("Patterson–Sullivan theory and infinite-volume quotients", Scope, line 1066) and SurfaceSubgroupsOfHyperbolicThreeManifolds are neither on main, nor in an open pull request, nor in a board package. The second appears in the Summary (line 43), Downstream consumers (line 1027) and Scope (line 1067). The description's sentence "Its main consumer is SurfaceSubgroupsOfHyperbolicThreeManifolds" has the same problem. Nothing this roadmap uses is left unowned by this. Repair: say that these are planned roadmaps outside this one, for example "a planned roadmap on surface subgroups of hyperbolic 3-manifolds".

## C02 — In §7.5, Kahn–Wright do not prove the second part of their Theorem 3.2.

§7.5 (lines 961–963) says Kahn–Wright quote the first part from *Counting connections*, Theorem 3.11, "proving only the second part". In fact, after the theorem (arXiv v2, p. 18) they say the second part is similar to their Lemma 3.1 and omit its proof. Repair: "they quote the first part from … Theorem 3.11 and omit the proof of the second, which follows the proof of their Lemma 3.1".

## C03 — The second Check of §2.7 tests nothing and suggests a difference that does not exist.

The Check (lines 465–466) says the counts with `d(x, γy) ≤ R` and `d(x, γ⁻¹y) ≤ R` have the same asymptotic "only after the substitution". The main term `vol(B_R)/vol(Γ\ℍⁿ)` does not depend on `x` or `y`, so the two counts have the same asymptotic with no substitution. What the substitution gives is the exact identity `#{γ : d(x, γ⁻¹y) ≤ R} = #{γ : d(y, γx) ≤ R}`. Repair: state that identity, or replace the Check with one that tells element counts from orbit-point counts; the first Check already does this at `x = y = i`.

## N01 — `Suggested.lean` imports another roadmap's module.

Line 3 imports `TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces.Suggested`, which the project's import rule for roadmap files does not allow. The imported definitions do have real bodies.

## N02 — The README and `Suggested.lean` share no names.

None of the 15 Lean names appears in the README, and `HasSphericalGap`, in code font in §§3.2–5.7, is declared nowhere. Naming each declaration at its README section, and writing `HasSphericalGap` in prose or declaring it, would let a reader match the two.

## N03 — Downstream consumers names another roadmap's gap token.

The third bullet (lines 1034–1036) would read better as a relation to QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §4.1, whose tempered bound for these two groups rests on the coefficient bounds of §§5.3 and 5.5.

## Questions for the author

- §7.3 for `n = 3` has no locator: the unit normal bundle of a closed geodesic pushed by the frame flow, uniformly over `γ` for test functions below height `qt`. Is it a statement of Kahn–Wright's *Counting connections*, and if so which one, or is it proved here from §6.2? That preprint could not be opened: the copy on the author's page did not respond.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.6 totally geodesic orbits, `k ≤ n − 2` | `n = 3`, `k = 1`, `Γ = PSL(2, ℤ[i])`, `x` with closed `A`-orbit inside a closed `SO₀(2,1)`-orbit | `x A c_t ⊂ Γg SO₀(2,1)` (null, closed); `∫ f(yc_t)dν = 0` vs `∫ f dμ_Γ > 0` | false | R01 |
| 2.6, `k = n − 1` | `n = 3`, `k = 2`; `n = 2`, `k = 1` | `SO₀(n−1,1)` = identity component of the fixed group of conjugation by `diag(1,…,1,−1)`; EM 1.2 applies | true | none |
| 2.6 wavefront (`H = K`) | `b ∈ AMN⁻` small | `a_{−t} u⁻(v) a_t = u⁻(e^{−t}v) → 1`; `v k a_t = k k₁ a_t (a_{−t} b a_t)` | true | none |
| 1.2 sign of `N^±` | `ad X₁` on `X_j ∓ Y_{1j}` | `[X₁,X_j] = Y_{1j}`, `[X₁,Y_{1j}] = X_j` ⇒ eigenvalues `∓1` ⇒ `a_t u⁺(v) a_{−t} = u⁺(e^{−t}v)` | true | none |
| 1.4 conventions | `diag(e^{t/2},e^{−t/2})` against `z ↦ z+s` | conjugate is `z ↦ z + e^t s` (grows: upper unipotents in `N⁻`); `d(j, e^t j) = |t|`, with `diag(e^t,e^{−t})`: `2|t|` | true | none |
| 1.5 lattices | `Γ = {1}`; `PSL(2,ℤ)` | `m(ℍⁿ) = ∞`; covolume `π/3` (FuchsianOrbifolds §2.1) | true | none |
| 1.6 Koopman | constant `1` | `⟨π_Γ(a_t)1, 1⟩ = 1` on `L²`, so `L²₀` is needed | true | none |
| 2.3 thickening | `b ∈ N⁻AM`, `t ≥ 0` | `a_{−t} b a_t` stays `cε`-close to 1; `|f(yh) − f(y)| ≤ ‖f‖₁ δ(h)` | true | none |
| 3.1 spectral measure | trivial rep; `π_λ`, `v = 1` | `μ_v = ‖v‖² δ_{iρ}`; `⟪1, π_λ(g)1⟫ = φ_λ(go)` ⇒ `δ_λ`; `Σ` matches the supplier's `ℝ ∪ i[−ρ,ρ]` | true | none |
| 3.2 gap set | `c ∈ (0, ρ²]`, `λ = iσ` | `ρ² − σ² ≥ c ⟺ σ ≤ √(ρ² − c)`; `c = ρ²` gives `ℝ≥0`; `iρ` excluded ⇒ `H^G = 0` | true | none |
| 3.3 bounds | `n = 3` | `φ_{−iσ}(t) = sinh σt/(σ sinh t)`; `t/sinh t ≤ 2(1+t)e^{−t} ⟺ (1+t)e^{−2t} ≤ 1` | true; route mis-cited | R04 |
| 3.4 Herz bound | `g = 1` | `Ξ(1) = 1`, so the bound is Cauchy–Schwarz | true | none |
| 4.2 closed manifolds | closed connected `M` | RiemannianGeometry R5c: `λ₁(Δ⁺) > 0`, Rayleigh form on `C^∞` | supported | none |
| 4.3(i), `hardy_cusp` | `u = e^{ρr}w`; `ρ = 0` | `∫u'²e^{−2ρr} = ρ²∫w² + ∫w'²` (cross term `ρ[w²]₀^∞ = 0`); `ρ = 0`: `0 ≤ ∫u'²` | true | none |
| 4.3(iii) tail | Cauchy–Schwarz on `[1,R]` | `|u(R)|²e^{−2ρR} ≤ 2|u(1)|²e^{−2ρR} + ρ⁻¹∫₁^R|u'|²e^{−2ρr}`; `∫_R^∞ e^{−2ρr} = e^{−2ρR}/2ρ` | true | none |
| 4.4 Check | `PSL(2,ℤ)` | continuous spectrum from `1/4`; Roelcke `3π²/2 ≈ 14.8 > 1/4` (MaassForms `levelOne_eigenvalue_ge`) | true | none |
| 4.5 embedding | `p : Γ'\G → Γ\G`, index `d` | `p_*μ_{Γ'} = μ_Γ` ⇒ `‖f∘p‖ = ‖f‖`; the scaled map has norm `d^{1/2}` | misstated | R03 |
| 4.5 Check | `λ ≥ 21/100` | `σ₀ ≤ √(1/4 − 21/100) = 1/5 < 1/2` | true | none |
| 5.1 summation | `n = 2, 3` | `Σ(1+|ℓ|)(1+ℓ²)^{−4} < ∞`; `Σ(2ℓ+1)(1+ℓ)²(1+ℓ(ℓ+1))^{−4} ~ Σℓ^{−5} < ∞` | true | none |
| 5.2 sup bound | orthonormal basis of a `d`-dimensional `K`-invariant space, `ν` probability | `Σ‖e_i(x)‖²` is constant with integral `d` ⇒ `sup‖f‖ ≤ d^{1/2}‖f‖₂` | true | none |
| 5.4 `a_ℓ(σ)` | `n = 2`, `ℓ = 1`; Funk–Hecke | `a_1 = (1/2 − σ)/(1/2 + σ)`; eigenvalue `∝ Γ(ℓ+α)/Γ(ℓ+d−α)`, `α = ρ−σ`, `d = 2ρ` | true | none |
| 5.5 Check | lowest weight of `D_k^+` | `|a| = cosh(t/2)` ⇒ `cosh(t/2)^{−k}`; `k = 2`: `~e^{−t}` vs `Ξ ~ t e^{−t/2}` | true | none |
| 5.6–5.7 dual | central character; `σ₀ = 0` | `D_1^±` and odd principal series have centre `−1`; `σ₀ = 0` leaves no complementary terms | true | none |
| 6.2 rate | balance `ε^θ` against `e^{−a|t|}ε^{−8}` | `ε = e^{−a|t|/(8+θ)}`, rate `aθ/(8+θ)`, `a = ρ − σ₀` | true | none |
| 6.2 Check `t ≤ 0` | `w = diag(1,−1,−1,1,…)` | `w a_t w⁻¹ = a_{−t}`; `δ` invariant under signed permutations | true | none |
| `exponential_mixing_holder` | `Lf < 0`, `Bf < 0` | impossible (`h = 1` gives `0`; `‖f‖ ≥ 0`); `∃ C q` precedes `∀ f g t` | true | none |
| `card_dist_le_div_ballVolume_tendsto` (2.7) | `n = 2`, `PSL(2,ℤ)` | `ballVolume 2 R = 2π(cosh R − 1)`; ratio `6(cosh R − 1) ~ 3e^R`; `SL(2,ℤ)`: `~ 6e^R` | true | none |
| 2.7 Check 2 | `γ ↦ γ⁻¹` | `#{d(x,γ⁻¹y) ≤ R} = #{d(y,γx) ≤ R}` exactly; same main term anyway | unclear | C03 |
| `card_dist_le_sub_ballVolume_isBigO` (6.4) | `PSL(2,ℤ)`, `n = 2` (Check) | `e^{(1−δ)R} = e^{2R/3} ⟺ δ = 1/3`; compact `closure D ∩ ℍⁿ` ⇒ finite measure, cocompact | true | none |
| `frameFlow_mixing` (2.1) | `n = 1` | `SO₀(1,1) ≅ ℝ`, `ℤ\ℝ` rotation, not mixing ⇒ `2 ≤ n` needed; `μ` unique by §1.5 | true | none |
| 7.2 normalisation | `∫ f dm_G = 1` | `vol·⟨π(a_t)f₁,f₂⟩_{μ_Γ} → vol·vol⁻² = vol⁻¹`; KM Lemma 4.4: `Λ(F(M))⁻¹(1 + O(e^{−qr/2}))` | true | none |
| 7.3 Thm 11.1 form | homogeneity in `f` | source `(1/a + ‖f‖)`; README `(1 + 1/a)‖f‖`; proof gives `η‖f‖ + (η/a)‖f‖`, `η = e^{−qt/5}` | README right | source issue |
| 7.4 constant | `a = b = h = δ²` | flux `sinh ℓ ds dℓ` ⇒ `abh sinh L/Λ(T¹S)`, `Λ = 4π²|χ|` ⇒ `δ⁶e^L/(8π²|χ|)` | true | none |
| 7.5 constant | unnormalised measure | `8π³ℓ₀ℓ₁ ∫^T e^{2ℓ}dℓ/(32π² vol) = πℓ₀ℓ₁ e^{2T}/(8 vol)` (Parkkonen–Paulin, `n = 3`) | true | C02 |
| 7.6(ii) | `n = 3` good curves | `e^{2(2R−2h)} · e^{2h} = e^{4R−2h}` | true | none |
| 7.7 cutoff | `h(T) = 2 log T/(n−1)` | `C T e^{−(n−1)h} = C/T`; `T^{−c} ≤ c_Γ T^{−2/(n−1)}` for `c ≥ 2/(n−1)` | true | none |
| Liouville | `SO(2)`, `SO(3)` | `2π`; `4π·2π = 8π²`; `Λ(T¹S) = 2π·2π|χ| = 4π²|χ|` | true | none |

Downstream use: exponential mixing of the frame flow (6.2; Kahn–Markovic Theorem 4.2, consumed by the surface subgroup theorems), 6 clauses: lattice `Γ < G_n`, `n = 2, 3` → `IsLattice`, §1.5; invariant probability → ProbabilisticAndMetricNumberTheory §4.9a `lattice_invariant_probability_unique`; frame flow → §1.3, `frameFlow`; Hölder norm → Conventions, `relDist`; spectral gap `σ₀(Γ)` → §4.5 (§§4.2, 4.4, §1.5 finite generation, BallQuotientsAndComplexHyperbolicLattices §6.3 `selberg_lemma`); decay → §5.7 (NoncompactQuantumSymmetry M2.TypeIDisintegration, M2.DerivedDI, M4). In Lean: `exponential_mixing_holder` elaborates; `μ` enters as a hypothesis with right invariance, and `Continuous f` duplicates the Hölder hypothesis.

Downstream use: Kahn–Wright count of connections (7.5), 6 clauses: `M = Γ\ℍ³` complete, finite volume → §1.5, GeometricTopology §7.1; closed geodesics → Riemannian geodesics of `M` (§1.5); `I(γ₀, γ₁)` with its measure and metric → §7.5; heights → §4.4; `N_{±η}` → §7.5; mixing input → §§6.2, 7.3, 7.1. Not in Lean, and not named in the docstring (R02).

Downstream use: Eskin–McMullen counting (2.7), 5 clauses: `Γ` lattice → fundamental domain of finite `hyperbolicMeasure`; `d` → SpecialFunctionsRankOneSymmetricSpaces `hyperbolicDist`; `vol(B_R)` → `ballVolume` (`sphereArea`, that roadmap's §2.2); `vol(Γ\ℍⁿ)` → `hyperbolicMeasure n D`; count of elements → `Set.ncard`. In Lean: `card_dist_le_div_ballVolume_tendsto` elaborates with `[DiscreteTopology Γ]`, a finite-measure `D` and `x, y ∈ hyperboloid n`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 2.7 | SpecialFunctionsRankOneSymmetricSpaces §§2.1–2.2 | yes | yes | `lorentzGroup`, Cartan decomposition, polar and horospherical coordinates |
| 1.1 | RealSemisimpleLieGroups §0.4 | yes | yes | `𝔰𝔬(p,q)`, Killing form `(p+q−2) tr` |
| 1.1, 2.1 | ProbabilisticAndMetricNumberTheory §4.9a `howe_moore`, `moore_ergodicity` | yes | yes | connected, finite centre, simple `LeftInvariantDerivation` |
| 1.3 | RiemannianGeometry R4.7 | yes | yes | hyperboloid model, `O⁺(n,1)` |
| 1.3, 1.5 | GeometricTopology §7.1 | yes | yes | isometries transitive on frames; volume by fundamental domains |
| 1.4 | NoncompactQuantumSymmetry Layer 3, M0.RealLorentzExport | yes | yes | congruence map, `SO₀(3,1)` on `(Fin 1 ⊕ Fin 3) → ℝ` |
| 1.4 | KleinianGroups §§0.1, 0.2, 1.3 | yes | yes | Möbius action, isometries, cofiniteness |
| 1.4, 1.5 | FuchsianOrbifolds §§2.1, 3.3, 4.1 | yes | yes | covolume `π/3`, horodiscs, cusp neighbourhoods |
| 1.5, 1.6 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | `lattice_invariant_probability_unique`; `L²₀` has no invariant vectors |
| 1.5, 4.4 | GeometricTopology §7.3 | yes | yes | Margulis lemma for `ℍⁿ`; cusps `F × [0,∞)`, tori when orientable |
| 1.5 Check | ProbabilisticAndMetricNumberTheory §4.9b | yes | finiteness only | `π/3` is FuchsianOrbifolds §2.1 |
| 2.1, 2.2 | ClassicalErgodicTheory §§1.2–1.3 | yes | yes | mixing of all orders, factor inheritance, `MixingVAdd` |
| 2.2 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | `ratner_measure_classification` |
| 2.5 | ClassicalErgodicTheory §5.1 | yes | for maps | README adapts to the `ℝ^{n−1}` action, as it says |
| 3.1 | SpecialFunctionsRankOneSymmetricSpaces §§2.5, 3.2–3.4 | yes | yes | Gel'fand pair; positive definite exactly on `ℝ ∪ i[−ρ,ρ]` |
| 3.1 | SpecialFunctionsGroupModels §§5.1–5.3 | yes | yes | spherical functions of representations |
| 3.2 | SpecialFunctionsRankOneSymmetricSpaces §2.3 | yes | yes | `hyperbolicLaplacian`, radial part |
| 3.3 | SpecialFunctionsRankOneSymmetricSpaces §0.4 | yes | no at `β = −1/2` | Laplace representation needs `β > −1/2` (R04) |
| 3.3 | SpecialFunctionsRankOneSymmetricSpaces §0.3 | yes | not at `λ = 0` | asymptotics need `Im λ < 0` (R04) |
| 3.4 | SpecialFunctionsRankOneSymmetricSpaces §4.1 | yes | yes | Plancherel, unitary extension |
| 4.2, 4.3 | RiemannianGeometry R5c | yes | yes | `exists_pos_laplaceBeltrami_eigenvalue_isLeast`, closed connected |
| 4.4 | RiemannianGeometry R5c; PDE §1.6 | yes | yes | `W^{(k,2)}(D)` carriers; trace and Rellich for Lipschitz domains |
| 4.4 | FuchsianOrbifolds §§3.3, 4.1 | yes | yes, except finiteness | precisely invariant horodiscs, disjoint images, compact truncation (§3.3); cusp neighbourhoods (§4.1); finitely many cusps is §3.1 `Subgroup.IsCofinite.finite_cuspOrbit`, uncited |
| 4.4 Check | MaassForms `levelOne_eigenvalue_ge` | yes | yes | `3π²/2 ≤ λ` |
| 4.5 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | torsion-free in characteristic 0 |
| 4.5 Check | CongruenceSpectralGap §5.3 | yes | yes | `λ ≥ 21/100` |
| 5.1 | NoncompactQuantumSymmetry Layer 3 | yes | yes | projectors `P_τ` |
| 5.3, 5.4 | SpecialFunctionsRankOneSymmetricSpaces §3.4 | yes | yes | kernel `|b − b'|^{2(iλ−ρ)}`, `λ ∈ i(−ρ,0)` |
| 5.3 | NoncompactQuantumSymmetry M4.Lorentz | yes | yes | labels `(m, iρ)`, centre `(−1)^m`; complementary only `m = 0` |
| 5.4 | RiemannianGeometry Layer 8; SpecialFunctionsGamma | yes | yes | spherical harmonics; Gautschi ratio bounds (§7.2) |
| 5.5, 5.6 | NoncompactQuantumSymmetry M4.SL2R, M4.Endpoints | yes | yes | `D_n^±` with centre `(−1)^n`, exhaustion of both duals |
| 5.7 | NoncompactQuantumSymmetry M2.TypeIDisintegration, M2.DerivedDI, Layer 3 CCR | yes | yes | disintegration, fibrewise closures |

- Source locators checked against the text: 18 (Kahn–Markovic 2012 §4.4, Theorem 4.2 and its Remark, Definitions 4.1–4.2, Lemma 4.4; Kahn–Markovic 2015 Lemma 3.1, Theorem 3.2, Theorems 11.1–11.3, Lemmas 11.1–11.2, Appendix 2; Kahn–Wright 2021 §3, (3.1.1), Lemma 3.1, Theorem 3.2 with the remark after it; Cooper–Futer Theorems 1.1, 1.5), all read on arXiv (v5, v4, v2, v3).
- Library declarations opened at the pins: 22, among them Mathlib `gelfandStarTransform` (Analysis/CStarAlgebra/GelfandDuality.lean), `QuotientGroup.integral_eq_integral_automorphize` (MeasureTheory/Measure/Haar/Quotient.lean), `QuotientMeasureEqMeasurePreimage`, `quotientRightRelEquivQuotientLeftRel`, `Real.arcosh`; Tau Ceti `lieGroup_chartedSpaceOfIsSliceChart`, `lpKoopman`, `IsKFinite` (RepresentationTheory/Continuous/KFinite.lean), `Subgroup.IsCofinite` (Analysis/Complex/Fuchsian/Covolume.lean), `pslToIsom` (UpperHalfSpace/Mobius/Isometry.lean), `realSpinThreeOneEquivSpecialLinear` (CliffordAlgebra/Spin/Real/ThreeOne.lean), `holomorphicDiscreteSeriesContRepresentation`, `TauCeti.Manifold.laplaceBeltrami`.
- Cross-roadmap citations resolved on main: 32 rows above; the imported supplier definitions (`lorentzGroup`, `hyperboloid`, `hyperbolicMeasure`, `sphereArea`) have real bodies.
- Dependency check: 41 roadmaps, 139 edges, 0 problems (no upward or cyclic line).
- Elaboration: `Suggested.lean` elaborates at the pins with 7 `sorry` warnings and nothing else. `#check @…` of all 15 declarations matches the README statements, and every theorem carries its hypotheses in its own signature. The two witnesses of R02 elaborate. One-tactic probes (`simp`, `positivity`) on `exists_boost`, `boost_add` and `hardy_cusp` fail.
- Ownership against the open pull requests: searched through the index of open heads; no second owner found.

Overlap check: read SpecialFunctionsRankOneSymmetricSpaces, BallQuotientsAndComplexHyperbolicLattices, SpecialFunctionsGroupModels, HyperbolicDynamicsAndThermodynamicFormalism (and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §4.1). Shared objects and their owners: `ℍⁿ`, `SO₀(n,1)`, spherical functions and series → SpecialFunctionsRankOneSymmetricSpaces (cited); Gel'fand pairs → SpecialFunctionsGroupModels (cited); Selberg's lemma and the Macbeath route → BallQuotientsAndComplexHyperbolicLattices (cited); the Anosov property → HyperbolicDynamicsAndThermodynamicFormalism (cited, not used; it excludes exponential mixing); the Sobolev `Ξ`-bound for tempered representations of a real reductive group → QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §4.1 (general groups; §§5.3–5.6 here are the two groups with explicit `K`-type constants, and §5.7's non-tempered case is not stated there).

Source independence: 23 passages compared with 4 sources (Kahn–Markovic 2012 and 2015, Kahn–Wright 2021, Cooper–Futer 2019), none shared beyond definitions the mathematics forces (connection, `I(α)`, `Conn_{A,B}`); largest share Kahn–Wright 2021, about 10 of 31 theorem-level locators; contents compared with its table of contents: independent (only its §3 is used, inside Layer 7).

Research link: Layers 6 and 7 are the exponential-mixing and counting inputs of Kahn–Markovic's surface subgroup theorem (2012, Theorem 4.2, Lemma 4.4), of their proof of the Ehrenpreis conjecture (2015, Theorem 3.2, Appendix 2) and of Kahn–Wright's cusped theorem (2021, Lemma 3.1, Theorem 3.2); this rests on the sources read.

Scope: mainstream mathematics — the headline targets are stated in Kahn–Markovic, Ann. of Math. 175(3) (2012) and 182(1) (2015), Kahn–Wright, Duke Math. J. 170(3) (2021), and Eskin–McMullen, Duke Math. J. 71(1) (1993). Venues were checked on the Annals article pages, the arXiv journal reference and DOI resolution.

## Not verifiable

- Eskin–McMullen 1993 (Theorems 1.2, 1.4, 3.1, Proposition 1.3; §§2.6–2.7): the sources service found no legal copy, because the copy on a Harvard page is not shown by its URL to be an author's page. R01 does not depend on this text.
- Kahn–Wright, *Counting connections in a locally symmetric space*, Theorem 3.11 (§7.5): the author's page on the Brown host timed out.
- Moore 1987 (MSRI Publ. 6), Mozes 1992 and Margulis 2004: outside the sample, not fetched.

Automatic checks set aside as false positives: the TeX-syntax hits at lines 534–535, 733–734, 767–768 and 904–905 are inside code spans that continue over a line break; the gap hit at line 1035 names another roadmap's gap in a note on consumers, and this roadmap declares no gap (a rewording is offered in N03); the choice in `boost` picks the unique group element with the boost matrix, since the coercions to matrices are injective, so the definition is determined.

## Source issues

- **Misprint** in KM2015 at Theorem 3.2 (arXiv v4, p. 16) and Theorem 11.3 (p. 76): the source says the count is `δ⁶e^L/(8π²χ(S))`, which is negative since `χ(S) < 0`; it should be `δ⁶e^L/(8π²|χ(S)|)`, as the proof's `δ⁴/(4π²|χ(S)|)` gives; affects nothing.
- **Misprint** in KM2015 at Theorem 11.1 (arXiv v4, p. 72): the source says the error is `C₂e^{−qt/5}(1/a + ‖f‖_{C¹})`, which is not homogeneous in `f` and by scaling would imply a bound with no `1/a` term; it should be `C₂e^{−qt/5}(1 + 1/a)‖f‖_{C¹}`, which the proof gives; affects a stated result.
- **Error** in KW2021 at §3.2, before Theorem 3.2 (arXiv v2, pp. 17–18): the source says the Lebesgue measure on the first three coordinates of `I(γ₀, γ₁)` is normalised to total mass 1; it should be the unnormalised arc length and angle, since only then does the count scale with `ℓ(γ₀)ℓ(γ₁)` as `32π²` requires; affects a stated result.

## For the human reviewers

- none
