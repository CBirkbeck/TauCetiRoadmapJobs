# Review of RealVariableHarmonicAnalysis (pull request #4810 at 3452098)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that do not touch the truth of any statement: the Whitney decomposition is owned both here and by the open roadmap FunctionSpacesOnDomainsAndBoundaries, and three headline theorems (the accretive `T(b)` theorem, the tent-space pairing and the area-integral description of `H¹`) are left out of `Suggested.lean` as not statable although they elaborate against the file's own carriers. I recomputed every Check and every displayed constant of the README and found no false formula; `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and three format notes, none blocking. Left for a human: most cited papers are paywalled, so only two source locators could be read against the text.

## R01 (P2) — The Whitney decomposition has two owners: §3.1 here and §6.1 of the open roadmap FunctionSpacesOnDomainsAndBoundaries

An implementer who reaches either roadmap first builds the decomposition in that roadmap's normalisation, and the second roadmap then plans it again in another. Here (§3.1, line 460, and "This roadmap owns: … with the Whitney decomposition of open subsets of `ℝⁿ`", line 1667) the cubes are the maximal dyadic cubes with `2√n ℓ(Q) ≤ dist(Q, ℝⁿ ∖ O) ≤ 6√n ℓ(Q)`, with a partition of unity on `(9/8)Q_j`. The roadmap FunctionSpacesOnDomainsAndBoundaries (pull request #4808, `TauCetiRoadmap/FunctionSpacesOnDomainsAndBoundaries/README.md`, §6.1, line 767, and its scope paragraph, lines 1454–1455: "Whitney's decomposition, the regularized distance, Stein's function") states the same object with closed cubes, `diam Q ≤ dist ≤ 4 diam Q`, and a partition of unity on `(1 + ε₀)Q_j`. Neither README names the other, and neither roadmap is before the other in the merge order.

The smallest change: choose one owner. Either keep the bullet here and say in the scope section that FunctionSpacesOnDomainsAndBoundaries §6.1 is the same decomposition and is to cite §3.1; or delete the bullet, cite FunctionSpacesOnDomainsAndBoundaries §6.1 in the `*Needs:*` line of §3.1 and in the supplier contracts (which makes that roadmap a supplier), and keep only the constants §3.1 uses. The same applies, more lightly, to the function `ϑ` of the step 4 ⇒ 3: it is Stein's function of §6.2 there with `u^{1/4}` rescaled by `√2` (`∫_1^∞ ϑ = 1`, vanishing moments of order `k ≥ 1`); a sentence saying so would let one construction serve both.

## R02 (P2) — Three headline theorems are called not statable in `Suggested.lean`, but they elaborate against the carriers the file already has

The Lean file is the roadmap's acceptance test, and the summary lists the accretive `T(b)` theorem, the tent-space duality and the area-integral description of `H¹` among the headline theorems. The module docstring (lines 63–71) leaves them out because "their statements need objects this file does not define": the functionals `A(F)` and `C(F)`, and forms on `b₁C_c^∞ × b₂C_c^∞`. Neither is an obstruction at the pins. `A(F)` and `C(F)` are two `lintegral` definitions on `EuclideanSpace ℝ (Fin n) × ℝ`, the carrier of `carlesonNorm`; and the form `(f, g) ↦ ⟨T(b₁f), b₂g⟩` is a bilinear form on Schwartz pairs, the carrier of `exists_T1`, with kernel `b₂(x)K(x, y)b₁(y)`.

I wrote the three statements against the module and elaborated them under the default options (only `sorry` warnings): the pairing `∫∫ |FG| dy dt/t ≤ C(n) ∫ A(F)C(G)`, the equivalence `‖f‖_{H¹} ≈ ‖A(ψ_t * f)‖₁`, and the accretive `T(b)` theorem with `IsStandardKernel`, `HasKernel`, `HasWeakBoundedness` and one new pairing predicate for `Tb₁ ∈ BMO`. The first, as a witness:

```lean
def areaFunctional (F : EuclideanSpace ℝ (Fin n) × ℝ → ℂ) (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  (∫⁻ q in {q : EuclideanSpace ℝ (Fin n) × ℝ | 0 < q.2 ∧ dist x q.1 < q.2},
    ‖F q‖ₑ ^ 2 / ENNReal.ofReal (q.2 ^ (n + 1))) ^ (1 / 2 : ℝ)
def carlesonFunctional (G : EuclideanSpace ℝ (Fin n) × ℝ → ℂ) (x : EuclideanSpace ℝ (Fin n)) : ℝ≥0∞ :=
  ⨆ (z : EuclideanSpace ℝ (Fin n)) (r : ℝ) (_ : x ∈ ball z r), ((volume (ball z r))⁻¹ *
    ∫⁻ q in ball z r ×ˢ Ioo 0 r, ‖G q‖ₑ ^ 2 / ENNReal.ofReal q.2) ^ (1 / 2 : ℝ)
theorem exists_tent_pairing_le (n : ℕ) :
    ∃ C : ℝ≥0, ∀ F G : EuclideanSpace ℝ (Fin n) × ℝ → ℂ, Measurable F → Measurable G →
      ∫⁻ q in {q : EuclideanSpace ℝ (Fin n) × ℝ | 0 < q.2}, ‖F q‖ₑ * ‖G q‖ₑ / ENNReal.ofReal q.2 ≤
        C * ∫⁻ x, areaFunctional F x * carlesonFunctional G x := by
  sorry
```

The smallest change: state these three, with the two functionals and the pairing predicate as definitions, and correct the docstring. The kernels of §9.4 can probably be stated the same way, as uniform bounds for truncations, as §9.2 and §9.3 are; I did not write that one. Layers 11–13 are rightly named as not statable: neither pinned library has sectorial operators, fractional powers or accretive forms (searched by object).

## C01 — Most results are cited by paper and year only, and the pull request says the locators were not checked

A reader cannot find the statement in a 77-page article. Of 44 citations at claims, only five works carry a locator finer than the paper: Christ (1990), Theorem 11; Hytönen–Kairema (2012), Theorem 2.2; Coifman–Weiss (1971), Chapter III; Stein (1993), Chapters I and III; and Kato (1966), Chapter VI. The rest read "(Coifman–Weiss (1977))", "(Fefferman–Stein (1972))", "(McIntosh (1986))" and so on, and the equivalences of §5.3 on `X`, the John–Nirenberg inequality on `X` of §4.1 and §9.4 cite nothing.

Two I could read and can supply. §3.3's finite atomic decompositions are Meda–Sjögren–Vallarino (2008), Theorem 3.1 (i) and (ii), and the extension statement after "Hence" is their Corollary 3.4 (arXiv 0801.1745v1; check the numbering against the printed version). Hytönen–Kairema, Theorem 2.2, gives the exact partition, the nestedness and the two balls, for a geometrically doubling quasi-metric space with no measure; the small-boundary property is not in that theorem, so its locator should be Christ's theorem alone. Please add the theorem or section number at each claim.

## C02 — The description names a module that does not exist

The supplier paragraph says "`Suggested.lean` imports `TauCetiRoadmap.PDE.CalderonZygmundOperator`". There is no such module: the file imports `TauCetiRoadmap.PDE.Suggested`, which declares the structure `TauCetiRoadmap.PDE.CalderonZygmundOperator`, as the later paragraph of the same description says. The right text: "`Suggested.lean` imports `TauCetiRoadmap.PDE.Suggested` for the structure `CalderonZygmundOperator`".

## C03 — §11.1 calls `T^α` "the regularized `f(T)` for `f(z) = z^α`", but the calculus is defined only for `ψ ∈ Ψ(S⁰_μ)` and `f ∈ H∞(S⁰_μ)`

`z^α` is in neither class, so the sentence (line 1360) refers to a construction the section does not give, and §11.3 then uses exactly this compatibility: "`tT(1 + t²T)^{−1}u = ψ(t²T)T^{1/2}u`" for `ψ(z) = z^{1/2}(1 + z)^{−1}` needs `ψ(T) = T^{1/2}(1 + T)^{−1}`. State the comparison as a target with its hypotheses, for instance: for an injective sectorial `T` and `0 < α < 1`, `(z^α(1 + z)^{−1})(T) = T^α(1 + T)^{−1}`, where the left side is the `Ψ`-calculus and the right side Balakrishnan's operator.

## C04 — §8.1 takes `T : C_c^∞(ℝⁿ) → 𝒟′(ℝⁿ)`, the Lean `T(1)` theorem a form on Schwartz pairs

The Lean statement assumes more (separate continuity on `𝓢 × 𝓢`), so its sufficiency direction is narrower than §8.3's. The module docstring says so; the README does not. Mathlib at the pin has test functions and distributions (`Mathlib/Analysis/Distribution/TestFunction.lean`, `Distribution.lean`), so either state the Lean theorem on those, or say in §8.3 that the formal statement is the tempered case.

## C05 — The pinned Tau Ceti already has the half-space Poisson kernel, its mass and its harmonic extension; the README and the Lean file define the kernel again without citing it

`TauCeti.halfSpacePoissonKernel` (`TauCeti/Analysis/PDE/GreenFunction/HalfSpace.lean`) is `2⟪v, x⟫/(m ω_m ‖y − x‖^m)` on `ℝ^m`; with `m = n + 1`, `v = e_{n+1}`, `x = (x′, t)` and `y = (y′, 0)` it is the `P_t(x′ − y′)` of the Conventions, since `2/((n + 1)ω_{n+1}) = Γ((n + 1)/2)/π^{(n+1)/2}`. Its mass one is `TauCeti.integral_halfSpacePoissonKernel` and the harmonicity of the Poisson integral `TauCeti.harmonicOnNhd_halfSpacePoissonIntegral` (`TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`). The Conventions (`∫ P_t = 1`) and §3.2 (the harmonic conjugate system) would otherwise prove these again. Cite them under "From Tau Ceti" with the identification above; the coordinate form `poissonKernel` in `Suggested.lean` can stay, with a docstring line saying which library kernel it is.

## N01 — `Suggested.lean` imports another roadmap's module for one comparison

`exists_czOperator_of_calderonZygmundOperator` is stated against `TauCetiRoadmap.PDE.CalderonZygmundOperator`, a structure that lives only in PDE's target file and changes when that file does. The pinned Tau Ceti has the Euclidean theorems without that structure (`ContinuousLinearMap.exists_eLpNorm_le_of_norm_sub_le_mul_rpow`, `TauCeti/MeasureTheory/Integral/CalderonZygmund/InnerProductSpace.lean`); the comparison could be stated against those hypotheses, or kept in the README alone.

## N02 — A pull-request link and two run-together bullets in the scope section

GeometricWaveEquations is cited by a pull-request URL (line 1726); cite it by name and section. The bullets for FiniteDifferenceStabilityAndMethodOfLines and StiffStabilityDAEsAndGeometricIntegration are glued into the OneParameterSemigroups bullet by " - " (lines 1715 and 1719).

## N03 — `IsAtom` and `poissonKernel` are also root names of Mathlib

Mathlib has `IsAtom` (`Mathlib/Order/Atoms.lean`) and `poissonKernel` (`Mathlib/Analysis/Complex/Poisson.lean`). A file that opens this roadmap's namespace gets "Ambiguous term" for both (observed with `#check`). Names such as `IsHardyAtom` and `halfSpacePoissonKernel`-style would avoid it.

## Questions for the author

- `eLpNorm_one_le_atomicNorm`, `atomicNorm_anti`, `atomicNorm_le_of_ball`, `integral_eq_zero_of_atomicNorm_lt_top` and `enorm_integral_mul_le_bmoSeminorm` carry none of the standing hypotheses (doubling, local finiteness, positivity on open sets). Is that deliberate? I checked the balls of measure `0` and `∞` and the first four hold for every measure. For the last, on a space that is not second countable `LocallyIntegrable b μ` does not give almost-everywhere measurability of `b` on a ball, and I could not decide the statement there.
- §5.3, item 2 ⇒ item 1 on `X`: which source proves it for balls of a space of homogeneous type under "`w dμ` doubling" alone? Passing condition 2 from balls to the cubes of §1.3 loses `β < 1` (one only gets `w(E) ≤ β w(B)` with `w(B) ≤ C w(Q)`), so the Euclidean proof on cubes does not transfer as it stands. I believe the statement (it is the setting of Strömberg–Torchinsky's treatment of comparable doubling measures) but could not read a source; the README gives no locator.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 growth, metric doubling | `k = ⌈log₂(R/r)⌉` doublings; points `x_i` at distance `≥ r` | `D^k ≤ D(R/r)^{log₂D}`; `B(x,R+r/2) ⊆ B(x_i,2R+r/2)`, ratio `D(1+4R/r)^{log₂D}` | true | none |
| §1.1 bounded iff finite | `d_k ≥ 4d_{k−1}+1` | separation `3d_k/4 >` radii sum `5d_k/8`; `B(x,1) ⊆ B(y_k,2d_k)`, mass `≥ D^{−2}μ(B(x,1))` | true | none |
| §1.1 local doubling; Lean instance | closed balls | `μ(B̄(x,2r)) ≤ μ(B(x,4r)) ≤ D²μ(B(x,r))`; no finiteness needed | true | none |
| §1.1 Checks | `ℤ`, `eˣdx`, `|x|^α` | `2⌈r⌉−1` points; ratios `1, 3, (4m−1)/(2m−1) ≤ 7/3`; `e^r+e^{−r}`; `2^{α+1}` | true | none |
| §1.2 weak type `D²` | Vitali with `τ = 3/2` | enlargement `1+2τ = 4`, so `μ(4B′) ≤ D²μ(B′)`; on `ℤ`, `#{Mδ₀>1/s} ≤ 2s−1` | true | none |
| §1.2 Kolmogorov | split at `c/μ(B)` | `c^δμ(B)^{1−δ}(1+δ/(1−δ)) = (1−δ)^{−1}c^δμ(B)^{1−δ}` exactly | true | none |
| §1.2 Check `1_{[0,1]}` | `x > 1` | uncentred `1/x`; centred max at `r = x`: `1/(2x)` | true | none |
| §1.3 dyadic system | `ℝⁿ`; `ℤ`; bounded `X`; source | `c₀=1/2`, `C₀=√n/2+η`; layer `1−(1−2t)ⁿ ≤ 2nt`; HK Thm 2.2 gives (2.6)–(2.8) only | true | C01 |
| §1.4 decomposition, operators | Hilbert transform; adjoint | `V=2|x−y|`: size `2/π`, Hölder sum `8/π`; adjoint size `D·C_K` | true | none |
| §1.4 Euclidean class (Lean) | `n = 0`; ratio `≤ 1/2` | `ω_nA/(ω_nd^n)`; `(d′/d)^δ ≤ (d′/d)^{min(δ,1)}`; compact = bounded closed | true | N01 |
| §2.1 atoms; Lean lemmas | `μ(B) ∈ {0, ∞}`, `q = ∞`, `μ(X)=0` | atom `= 0` a.e. in each case; `‖a‖₁ ≤ 1`; Check: `K+K+2 = 2⌈log₂N⌉+2` | true | question |
| §2.3 `H¹ → L¹` (sample) | atom on `B`; constant atom | `μ(2B)^{1/2}‖T‖μ(B)^{−1/2} ≤ D^{1/2}‖T‖`; `‖T(μ(X)^{−1})‖₁ ≤ ‖T‖`; `Ha = (2π)^{−1}log|x²/(x²−1)|` | true | none |
| §3.1 step 4 ⇒ 3 | numerical quadrature | `∫h/(1+u) = 0.763773746863` and `πe^{−√2} = 0.763773746863`; moments `k=0,1,2`: `< 10^{−7}` | true | R01 |
| §3.1 Lean statements | `n = 0` | point mass: `H¹` norm, `P^*f`, `M_φf` all `|c|` up to `|φ(0)|` | true | none |
| §3.2 Riesz characterization | `r=(n−1)/n`, `n=1` | `1/r = n/(n−1) > 1`; `𝓕f(0)=0` forced along `±se_j` | true | none |
| §3.3 consequences | source | MSV Thm 3.1 (i), (ii); Cor 3.4 | true | C01 |
| §4.1 `BMO(X)`, John–Nirenberg (sample) | `1_{(0,∞)}`, `log|x|` | `2st/(s+t)² ≤ 1/2`; mean `−1`, oscillation `2/e`; level set `2e^{−1−s}` | true | C01 |
| §4.2 duality (sample) | `f_N`, signs, `μ(X)=∞` in Lean | `∫f_Nb = −((N+1)log(N+1)−N log N)`, `≥ log N+1/2`; `R_j^t=−R_j`; `⨍` over infinite measure is `0` | true | none |
| §4.3 sharp function, interpolation (sample) | bounded `X`, `λ < ⨍_X|g|`; `1` | `{g^# ≤ γλ}` empty there; `1^# = 0`, `M_𝒟1 = 1`; exponents `p₁′ < r < ∞` | true | none |
| §5.1 `A_p` | `|x|^α` | centred constant `((α+1)(1−α/(p−1))^{p−1})^{−1}`, `4/3` at `p=2, α=1/2`; factor `3^p` | true | none |
| §5.2, §5.3 | `|x|^α`; Coifman–Rochberg | `ε < −(1+α)/α`; ratio `x^{δ−1}+(1−x^{δ−1})/(1−δ) → (1−δ)^{−1}` | true; 2 ⇒ 1 on `X` not derived | question |
| §6.2 weighted bounds (sample) | `μ(X) < ∞`; `|x|` on `ℝ` | `w(X)^{1/p}‖f‖₁/μ(X) ≤ [w]^{1/p}‖f‖_{Lᵖ(w)}`; `∫|Hf|²|x| ∼ ∫dx/(π²x) = ∞` | true | none |
| §6.3 | exponents | `(1−p′)(p−1) = −1`; `a+b(1−p)` fills `(−1, p−1)` | true | none |
| §7.1 Carleson embedding | `dy ⊗ δ₁`; tents | `ν(S(B)) = |B|` iff `r>1`, norm `1`; `(y,t) ∈ S(5B_j)` | true | none |
| §7.2 | `1_{(0,∞)}`; `b = x` | `∫_0^1 2arctan(1/t)dt = 2.2639435 = π/2+log 2`; `ψ_t*b = −t∫zψ` | true | none |
| §7.3 | Plancherel; atom | `8π²|ξ|²/(16π²|ξ|²) = 1/2`; `‖A(α)‖₁ ≤ (2ⁿω_n)^{1/2}` | true | R02 |
| §8.1–§8.3 `T(1)` | multiplication by `b`, `log|x|`, `x`; `n=0` | `C_W = ‖b‖_∞|B(0,1)|`; `Rⁿlog R∫φψ`; `x₀∫φψ`; scalar form `|c| ≤ C_W` | true | C04 |
| §9.1 adapted averages | identity; Carleson sum | `D_k^bf` identity verified; `A = ‖b‖²_∞`; constant `2(‖b‖²δ^{−2}+4‖b‖⁴δ^{−4})` | true | R02 |
| §9.2 Cauchy integral (sample) | `h = Lx`; general `z` | `C_K ≤ ‖z′‖_∞/δ²` (and `1/δ ≤ ‖z′‖/δ²`); norm `π/(1+L²)^{1/2}` | true | none |
| §9.3 commutators (sample) | `ρ = k/(k+1)`; `L=0`; `ζ` real or not | `(1+1/k)^k ≤ e`, `δ = 1/(k+1)`, `‖z′‖ ≤ 2`; `Re(e^{iθ}g_ζ′) ≥ |Im ζ|` or `|ζ|−L` | true | none |
| §9.4 rotations (sample) | `y = x − sθ`, both parities | kernel `sgn(s)Ω(θ)F(w)|s|^{−n}`, `dy = |s|^{n−1}ds dθ/2`; Riesz-type kernel identity | true | R02 (offer) |
| §10.1 div–curl (sample) | exponent window; `n=p=2` | `β<p′ ⟺ 1/α<1/p+1/n`, `β≥1 ⟺ 1/α≥1/n`; `α=β=4/3` | true | none |
| §10.2, §10.3 Wente (sample) | radial map; symbols; `f` log-singular | `det = g(g+rg′)`; `−ξ_iξ_j/|ξ|²` both sides; `∫dr/(r log(1/r)) = ∞` | true | none |
| §11.1 | `ρ`; `z^α` | `ρ ∈ Ψ`, `s=1`; `z^α ∉ H∞ ∪ Ψ` | sentence unclear | C03 |
| §11.2 McIntosh (sample) | self-adjoint `T` | `∫s(1+s)^{−4}ds = B(2,2) = 1/6` | true | none |
| §11.3 von Neumann, accretive (sample) | nilpotent `2×2`; Cayley; `c(S⁰_μ)` | `‖I+V‖ = (1+√5)/2 < 2`; `‖(1+A)x‖²−‖(1−A)x‖² = 4Re⟨Ax,x⟩`; image is a union of two discs through `±1` | true | none |
| §12.1 | `A = I` on `ℝ` | kernel `(2t)^{−1}e^{−|x−y|/t}`; `cos arg J ≥ λ/Λ` | true | none |
| §12.2 reduction (sample) | constant `A` | `θ_t∇u = tL(1+t²L)^{−1}u`; `√λ‖∇u‖ ≤ ‖√Lu‖ ≤ √Λ‖∇u‖` | true | none |
| §12.3 | Schur bounds | `(t/s)²·4e^{−2} ≤ (t/s)²`; `(s/t)² ≤ (s/t)^{1/2}` | true | none |
| §13.1, §13.2 | `s = εℓ` | `Cε^{1/2}|Q|` twice; `C|Q|/(2ε²)`; `3/4 − η(4η)^{−1} = 1/2` | true | none |
| §13.3 John–Nirenberg lemma (sample) | a priori finiteness; balls | `X ≤ C₁+(1−η)X`; `2ⁿ` cubes, `ν(S(B)) ≤ 2ⁿ(4r)ⁿ‖ν‖` | true | none |
| §13.4 Kato | `A = I` | `‖∇u‖ = ‖√(−Δ)u‖`, `C = 1` | true; not statable in Lean | none |
| Whitney cubes (R01) | parent cube | `dist < 4√nℓ + 2√nℓ = 6√nℓ`; other roadmap: `diam ≤ dist ≤ 4 diam` | two owners | R01 |
| Poisson kernel (C05) | constants | `2/((n+1)ω_{n+1}) = Γ((n+1)/2)/π^{(n+1)/2}` | same object as Tau Ceti's | C05 |

- Source locators checked against the text: 2 (Hytönen–Kairema, Theorem 2.2; Meda–Sjögren–Vallarino, Theorem 3.1 and Corollary 3.4) of 44 citations at claims.
- Library declarations opened at the pins: 28 of Mathlib and 12 of Tau Ceti named by the README, all present in the files given; 8 further Tau Ceti files read for duplication (Calderón–Zygmund, John–Nirenberg, half-space Poisson kernel).
- Cross-roadmap citations resolved: PDE §1.5, §2.1, §2.3, §2.4 and PseudodifferentialOperators §5.1 (suppliers, on main, statements read); nine scope references resolved by heading; GeometricWaveEquations §11.1 not resolved by me.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 50 `sorry` warnings, nothing else. `#check @name` for all 77 declarations: every signature carries its own binders and agrees with the README; nothing changed.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp` with the definitions unfolded) on all 50 theorems: none closes.
- Downstream use: Kato's estimate (§13.4), 6 clauses: coefficients → Conventions; `L` → §12.1; `√L` → §11.1, §11.3; `W^{1,2}(ℝⁿ)` → §12.1 and `TauCeti.W1p`; the estimate → §12.2, §12.3, §13.1–§13.3, §7.1; domain equality → §12.1 (density of `D(L)`) and §11.1 (core). Not in Lean; the docstring's reason holds.
- Downstream use: `H¹(X)* = BMO(X)` (§4.2), 5 clauses: `X` → `IsDoubling`; `H¹` → `atomicNorm`; `BMO` → `bmoSeminorm`; pairing → `exists_enorm_integral_mul_le`; representation → `exists_bmo_of_le_atomicNorm`, `exists_bmo_of_le_atomicNorm_of_lt_top`. Downstream use: `T(1)` (§8.3), 5 clauses: form → Schwartz pairs (C04); kernel → `IsStandardKernel`, `HasKernel`; weak boundedness → `HasWeakBoundedness`; `T1, T*1 ∈ BMO` → `PairingOneBMO`; conclusion → `exists_T1`, `exists_T1_necessity`.

Overlap check: read PDE, DispersiveHarmonicAnalysis, DiracScatteringAndNonlinearFourierTransform (main) and FunctionSpacesOnDomainsAndBoundaries (open); the Whitney decomposition is shared with FunctionSpacesOnDomainsAndBoundaries and has no single owner (R01); the Euclidean maximal function, Calderón–Zygmund class, `BMO(ℝⁿ)` and Sobolev–Poincaré inequality are PDE's and are cited; bilinear operators are DispersiveHarmonicAnalysis's; nothing shared with DiracScatteringAndNonlinearFourierTransform beyond Tau Ceti's Poisson kernel (C05).

Source independence: 4 passages compared with 2 sources (the only two readable), none shared; largest share Fefferman–Stein (1972), 6 of 44 locators; its text and contents could not be read, so the comparison of contents was not made against it. The thirteen layers draw on 32 works and follow no single one.

Research link: Layers 12–13 are the proof of Kato's conjecture by Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002); Layers 8–9 are David–Journé (1984), McIntosh–Meyer (1985) and Coifman–McIntosh–Meyer (1982); Layer 10 is Coifman–Lions–Meyer–Semmes (1993). Rests on the README's references.

## Not verifiable

- Coifman–Weiss (1977) (§2.3, §4.2), Fefferman (1971), Bownik (2005): the publisher's page refused the request.
- Fefferman–Stein (1972) (§4.2, §4.3), Kato (1961) (§11.3): the open archive returned a block page, no text.
- Coifman–Fefferman (1974) (§6.2), Christ (1990): the journal's host is in no licence class known to the sources service.
- Coifman–McIntosh–Meyer (1982), Calderón (1977) (§9.2, §9.3), Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002) (§12.2, §13.3): paywalled or refused.
- Coifman–Lions–Meyer–Semmes (1993), Wente (1969) (§10.1, §10.3), McIntosh (1986) (§11.2), von Neumann (1951) (§11.3): no legal copy found.
- §1.1, §4.1 and §9.4 of the sample cite no source; their statements were checked by computation only.
- §5.3, item 2 ⇒ item 1 on `X`: neither derived nor read in a source (see the questions).

Automatic checks set aside as false positives: two names reported as found nowhere, the `Lᵖ` bound of PDE's Calderón–Zygmund structure (it is declared in PDE's target file on main) and the name of PDE's target module (a module, not a declaration).

## Source issues

- none

## For the human reviewers

- **Not tested.** Fefferman–Stein (1972) has the largest share of the locators (6 of 44); its text could not be read, so wording and arrangement were not compared with it. Only 2 of 32 cited works were readable.
- **Licence.** The scope section names the Carleson project (van Doorn–Thiele) as a prior formalization of doubling metric measure spaces and says Layer 1 is independent of it; I did not compare the Lean declarations with that repository.
- **Scope.** The pull request's description states that the theorem and section numbers cited were not checked against the sources by the author.
