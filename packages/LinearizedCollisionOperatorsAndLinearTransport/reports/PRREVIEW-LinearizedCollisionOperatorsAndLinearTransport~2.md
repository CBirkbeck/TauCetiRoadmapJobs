# Review of LinearizedCollisionOperatorsAndLinearTransport (pull request #10046 at 1058c38)
**Verdict:** accepted

**Summary.** Accepted: the whole folder was reviewed and no statement was found false, unsupported or unowned. The eigenvalues and gaps for Maxwell molecules, the constants of the route for the Landau case of hard potentials, and the eight closed-form coefficients were recomputed and agree with the text; the theorems of Baranger–Mouhot, Mouhot, Mouhot–Strain and Lerner–Morimoto–Pravda-Starov–Xu stand at the cited places. There are three small corrections and two format notes, none blocking. Left to a human: the core key, and the fact that two books (Bobylev, Lifshitz–Pitaevskii) could not be read.

## C01 — §2.1 uses the matrix `K` without saying what it is

In the bullet on the rotation term of §2.1 (line 383) the image of `g(|v|)⟨v, Wv⟩` is given as `Ωg(|v|)⟨v, (KW − WK)v⟩`, and `K` is not defined anywhere in this README; a reader has to find it in LinearResponseOfCoerciveForms §2.2, which §2.1 does not cite. The formula is right for `K` the matrix of `v ↦ e × v`: `⟨v × e, 2Wv⟩ = −2⟨Kv, Wv⟩ = 2⟨v, KWv⟩ = ⟨v, (KW − WK)v⟩`, since `K` is skew and `W` symmetric. Adding "with `K` the matrix of `v ↦ e × v`" settles it.

## C02 — The route of §1.1 without cutoff uses a bound of §1.5 that its *Needs:* line does not list

The third bullet of §1.1 (lines 108–109) takes `δ(h)² ≤ 2S²|z|² sin²θ` from §1.5, and the *Needs:* line of §1.1 (lines 125–128) lists no section of this roadmap, so an implementer scheduled on §1.1 alone lacks that step. §1.5 needs nothing from Layer 1 (line 337), so listing §1.5 there creates no cycle. The other choice is to state the two-line bound where it is used.

## C03 — That the two constants of §1.2 are attained is stated in the Summary and has no Lean counterpart, and the module docstring does not say so

The Summary (lines 14–15) and §1.2 (lines 163–164) say that both gaps are attained; `Suggested.lean` states the two lower bounds only, and its docstring lists the diagonalization, §1.5 and Layer 2 as the targets in prose, not the sharpness. The sharpness is writable at the pins without the polar basis: in a scratch file the statement "there is `h` with `IsOrthogonalPerturbation (maxwellian 1 1 β u) h`, `0 < ∫ h² M` and `boltzmannForm … = 2⁻¹ * (∫⁻ …) * ENNReal.ofReal (∫ h² M)`" elaborates against the file's own definitions with no further hypothesis (when the constant is infinite both sides are infinite), and the same for `landauForm` with `4(d − 1)`. Either add these two statements, or name the sharpness in the docstring among the targets stated in prose.

## N01 — The references give arXiv identifiers only

The four articles are published: Baranger–Mouhot, Rev. Mat. Iberoam. 21 (2005) 819–841; Mouhot, Comm. Partial Differential Equations 31 (2006) 1321–1348; Mouhot–Strain, J. Math. Pures Appl. 87 (2007) 515–535; Lerner–Morimoto–Pravda-Starov–Xu, Kinet. Relat. Models 6 (2013). Adding the journals, while keeping the arXiv page numbers, would help a reader who holds the printed versions.

## N02 — `Π` stands for two projections

In §1.3 (line 196) `Π` is the projection orthogonal to `σ`, and in §1.4 (line 226) the projection onto the invariants. A second letter for one of them would avoid a misreading of `h − Πh`.

## Questions for the author

- §1.1, line 102–103: Bobylev's Theorem 3.6.1 is given at pp. 58–59 and its equation (3.6.5) at p. 56, before the theorem of the same section. Is the page of one of them a slip? I could not read the book.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `λ_{0,2}` Boltzmann | `h = v₁v₂`, `b` constant, `∫ b dσ = 1`, `d = 3` and `d = 2`, direct integral | direct: `¼·E[Δ²] = ¼·2 = ½` (both `d`); formula `d/(2(d−1))·∫ b sin²θ`: `¾·⅔ = ½`, `1·½ = ½` | agree | none |
| 1.1 `E_{n,l}` values | `(1,1)`, `(2,0)`, `(0,2)`, `(0,3)`, `d = 3`, `b = 1/(4π)` | `½sin²θ`, `½sin²θ`, `¾sin²θ`, `(9/8)sin²θ` → `1/3, 1/3, 1/2, 3/4` | equals the Check | none |
| 1.1 invariants | `(0,0)`, `(0,1)`, `(1,0)` | `2−1−1 = 0`; `1−C²−S² = 0`; `1−C²−S² = 0` | agree | none |
| 1.1 Landau eigenvalues | `h = v₁v₂` and `h = (|v|²−(d+2))v₁`, general `d`, direct integral | `𝓔/‖h‖² = 4d`; `8(d+2)(d−1)/(2(d+2)) = 4(d−1)` | equals `λ^L_{0,2}`, `λ^L_{1,1}` | none |
| 1.1 Landau, source | Lerner et al. Proposition 2.1 on `k = 2`, `l = 2` and `l = 0` | `2(d−1) + 2d + (2d − 2(d−1)) = 4d`; `0` | agrees with README and (2.6) at `d = 3` (`12`) | none |
| 1.1 other Maxwellians | dilation `v ↦ √β(v−u)`, density `ρ` | Boltzmann: form `ρ²`, norm `ρ`; Landau: `∇` gives `β`, `a` gives `1/β` | eigenvalues `ρλ`, no `β` | none |
| 1.2 Boltzmann gap | minimum of `λ_{n,l}` over non-invariants; `P₃ ≤ x` on `[0,1]`; `b = ∞`; `b = 0`; `h = 0` | `λ_{1,1} = λ_{2,0} = ½∫b sin²θ ≤ λ_{0,2}`; `(d+2)x³ ≤ (d+2)x`; `∞ ≤ ∞`; `0 ≤ 0`; `∞·0 = 0` | true in each | none |
| 1.2 Landau gap | `k = 3, 4`, `(0,2)`, `d = 2, 3` | `4(d−1)`, `6d`, `4(d−1)`, `4d`; gaps `4`, `8` | minimum `4(d−1)` | none |
| 1.2 Landau route | `Λ_ab = z_aD_b − z_bD_a` | adjoint for `M⊗M`: `−Λ − 2δ_ab + 2δ_ab = −Λ`; `Λ f(|v|²+|w|²) = 2f′(z_az_b − z_bz_a) = 0`; Lagrange identity gives `⟨η, aη⟩` | route consistent | none |
| 1.3 Boltzmann (BaMo Thm 1.1) | source line 226–247: hypotheses (1.1)–(1.3), all `h ∈ L²(M)`, constant `c_Φc_be^{−4R²}/(32|S^{N−1}|)`; `M = e^{−|v|²}` | README: `Φ ≥ c₀` for `r ≥ R`, `inf ∫ min ≥ κ`, `c(d, β, R, c₀, κ)`, `β = 2` | same hypotheses; Lean quantifies `c` before `Φ, b, u` | none |
| 1.3 Landau (BaMo Thm 1.2) and its route | `d = 3`, `R = 0`, `c₀ = 1`, `𝓗_{2,0}` | `∫θ²dσ = 2π(π²−4)`, `C₃ = 18.44`; Boltzmann form `≤ (C_d/16)·2·𝓔_L = (C_d/8)𝓔_L`; `4π/3 = 4.19 ≤ 18.44` | Check true; factor `1/8` right | none |
| 1.3 `C_d` | great-circle integral, Liouville measure | `(H(σ)−H(k))² ≤ θ∫₀^θ⟨∇H, γ′⟩²`; mean of `⟨∇H, τ⟩²` is `|∇H|²/(d−1)`; total `∫θ²dσ/(d−1)` | as stated, also `d = 2` | none |
| 1.4 Boltzmann weighted (Mou Thm 1.1) | source line 313–320, (1.2) with `γ ∈ (−N, 1]`; route for `γ > 0` | caps `|w′| ≤ 1`: measure `≤ C min(1, r^{1−d})`, `r^γ·min ≤ 1` since `γ ≤ 1 ≤ d−1` | holds; upper bound on `Φ` not needed (monotone in `B`) | none |
| 1.4 Landau weighted (Mou Thm 1.3) | source line 388–394, `γ ∈ [−N, 1]`, `h ∈ D(L)`; Coulomb `γ = −3` | weights `⟨v⟩^{γ/2}` on `∇h`, `⟨v⟩^{1+γ/2}` on `h`; Coulomb: `⟨v⟩^{−1/2}` | equals README and Lean | none |
| 1.4 form core | `γ = −d`; `γ = 1`; cutoff error | `div div a = −(d−1)(d+γ)|z|^γ`, a delta at `γ = −d`; error `R^{γ−2} → 0` for `γ ≤ 1`; `(x−y)ᵀa(x−y) ≤ 2xᵀax + 2yᵀay` | sketch consistent | none |
| 1.4 no gap | `h_R = M^{−1/2}χ(· − Re₁)`, Coulomb `d = 3` | `⟨e, a(v−w)e⟩ = |v−w|^γ(|w|² − ⟨w,e⟩²)`; eigenvalues `≈ 1/|v|`, `2/|v|³`; energy `O(R^{γ+2})`, norm `∫χ²` | quotient → 0 for `γ < −2`; range empty for `d = 2` | none |
| 1.5 finite energy | equal and unequal masses; `a < d+2` | `|v′−v| = (m_j/(m_i+m_j))·2|z|sin(θ/2)`; `min(sin², cos²)(θ/2) ≤ ½sin²θ`; `∫_{|z|≤1}|z|^{2−a}` finite iff `a < d+2` | as stated | none |
| 1.5 operators | Tau Ceti `closedFormOperator`, `isSelfAdjoint_closedFormOperator` with shift `1`; bounded `h` | shifted form is the inner product of `𝓓`, a unit; `∫∫∫B MM|δh||k| ≤ 4‖h‖_∞∫(A∗M)M|k| < ∞` for `a < d` | hypotheses met; sign `𝓛 = −L` right | none |
| 1.5 harmonic components | `d = 2` (real irreducibility), `l ≠ l′` | `‖P_lGf‖²_𝓓 = ⟨P_lf, GP_lf⟩ ≤ Σ⟨P_{l′}f, GP_{l′}f⟩ = ⟨f, Gf⟩ = ‖Gf‖²_𝓓` | contraction; SpecialFunctionsHigherSpheres §2.2 gives irreducibility and inequivalence for `n ≥ 2` | none |
| 2.1 sources | `d = 3`, `ρ`, `T` | `‖s(p)‖² = ρT·¼·2(d+2)|p|² = (5/2)ρT|p|²`; `‖s(W)‖² = 2ρT²trW²`; `E[(|v|²/(2T) − 5/2)v₁²] = 5T/2 − 5T/2 = 0`; with `3/2`: `T ≠ 0` | as stated | none |
| 2.1 rotation term | `e = e₃`, `h = v₁`; `g⟨p, v⟩`; `g⟨v, Wv⟩` | `v × e₃ = (v₂, −v₁, 0)` gives `v₂ = ⟨e₃×e₁, v⟩`; `⟨p, v×e⟩ = ⟨e×p, v⟩`; `(KW − WK)` as in C01 | sign and formulas right; norm `l|Ω|` | C01 |
| 2.2 closed forms | ansatz `x = s(q′)`, `(λ + ΩK)q′ = q`; `λW′ + Ω(KW′ − W′K) = W` | `κ_∥ = (5/2)ρT/λ`, `κ_⊥ = (5/2)ρTλ/(λ²+Ω²)`, `κ_∧ = −(5/2)ρTΩ/(λ²+Ω²)`; `η₀…η₄` with `Ω` and `2Ω` on weights 1 and 2, `η₄ = −4ρT²Ω/(λ²+4Ω²)` | all eight equal the README; agree with LinearResponseOfCoerciveForms §2.3 Checks times `(5/2)ρT`, `2ρT²` | none |
| 2.2 Checks | Landau `α = 1`, `ρ = T = 1` | `λ_κ = 8`, `λ_η = 12`: `κ_⊥ = 20/(64+Ω²)`, `η₁ = 24/(144+Ω²)`, `η₂ = 24/(144+4Ω²)`; Prandtl `λ_{1,1}/λ_{0,2} = 8/12` | as stated | none |
| Conventions, collision witness | masses `1, 3`, `v = (1,0)`, `w = 0`, `σ = (0,1)` | `c = (1/4, 0)`, `v′ = (1/4, 3/4)`, `w′ = (1/4, −1/4)` | as stated | none |
| Lean: signatures | all 18 `#check`ed; `4 * (d - 1)` | elaborates as `4 * (↑d − 1)` in `ℝ`; `c` bound before `Φ, b, α, u, h` in the four existence statements | equal to README generality | none |
| Lean: definitions | 9 copied definitions against CollisionInvariantsAndHTheorem's file at its open head | text identical after whitespace, another namespace | copies as the description says | none |

- Source locators checked against the text: 15 of 22 (Baranger–Mouhot 5, Mouhot 5, Lerner et al. 4, Mouhot–Strain 1); 7 not readable (Bobylev 3, Lifshitz–Pitaevskii 4).
- Library declarations opened at the pins: Tau Ceti `TauCeti.HasWeakFDerivOn` (Analysis/Sobolev/WeakDeriv/Basic), `ContinuousLinearMap.closedFormOperator` and `ContinuousLinearMap.isSelfAdjoint_closedFormOperator` (Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic), `InnerProductSpace.formSolutionMap` (Analysis/InnerProductSpace/LaxMilgram); Mathlib `fourier_gaussian_innerProductSpace'`, `crossProduct`.
- Cross-roadmap citations resolved: 22 section citations of 6 roadmaps, three on main and three at their open heads (table below), and the two comparison citations of HardSphereDynamicsAndKineticLimits §§9.1 and 9.7.
- Automatic checks at this head: all passed, the targeted build, the dependency check (`depcheck: 167 roadmaps, 1157 edges, 0 problem(s)`), the section check (`sections: 0 finding(s)`, the three open suppliers read at their heads) and the supplier-gap check included.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a scratch copy: 0 of 8 theorems close.
- Headline theorems: Maxwell gaps, hard-potential gaps, weighted coercivity, no gap for Coulomb are stated; the eight coefficients are named in the docstring as needing the finite-energy Hilbert space and the transport tensor of LinearResponseOfCoerciveForms, neither at the pins.
- Downstream use: microscopic coercivity `Λ_m‖(I − P)x‖² ≤ −⟨Sx, x⟩` of KineticHypocoercivity, 4 clauses: Hilbert space → Mathlib `Lp`; `S = −𝓛` → §1.5 with Tau Ceti `closedFormOperator`; `P` → CollisionInvariantsAndHTheorem §4.2; inequality → §§1.2, 1.3 and the last sentence of the operators bullet of §1.5.
- Downstream use: transport tensor of a gas with a rotation term, 5 clauses: Hilbert space `𝒱_l` → §2.1 with CollisionInvariantsAndHTheorem §4.1 and §1.5; coercive `A = 𝓔` → §§1.2, 1.3; skew `M` → §2.1; equivariant sources → §2.1; form and bounds of `T` → LinearResponseOfCoerciveForms §§2.1–2.3.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CollisionInvariantsAndHTheorem §4.1 | yes, open head | yes | the two forms |
| 1.1 | FluidMechanicsAndKineticTheoryDictionary §§6.1 and 6.4 | yes, main | yes | kernels, σ-representation, Landau kernel |
| 1.1 | HermiteExpansionsInPolarCoordinates §§2.2 and 3.2 | yes, open head | yes | polar Hilbert basis, degree spaces; `(−i)^k p(ξ)e^{−|ξ|²/2}` |
| 1.1 | LaguerreJacobi §1.1 | yes, main | yes | `Polynomial.laguerre` |
| 1.1 | SpecialFunctionsHigherSpheres §§2.2, 3.1, 3.3 and 4.3 | yes, main | yes | `ω_{n,l}(1) = 1`, zonal harmonic, Funk–Hecke |
| 1.2 | CollisionInvariantsAndHTheorem §4.1 | yes | yes | |
| 1.2 | FluidMechanicsAndKineticTheoryDictionary §6.3 | yes | yes | the same integral `∫(1 − ⟨e,σ⟩²)b dσ` |
| 1.2 | SpecialFunctionsHigherSpheres §4.1 | yes | yes | `|ω_{n,l}| ≤ 1` |
| 1.3 | CollisionInvariantsAndHTheorem §4.1 | yes | yes | |
| 1.3 | FluidMechanicsAndKineticTheoryDictionary §§6.1 and 6.4 | yes | yes | hard-sphere kernel `r/4` is a Check of §6.1 |
| 1.4 | CollisionInvariantsAndHTheorem §§4.1 and 4.2 | yes | yes | completeness argument (weights bounded below on compacts: `r^γ` is); kernel |
| 1.4 | FluidMechanicsAndKineticTheoryDictionary §§6.1 and 6.4 | yes | yes | |
| 1.5 | CollisionInvariantsAndHTheorem §§3.1, 4.1 and 4.2 | yes | yes | `α ≤ C(r^{−a} + r^k)`, `a < d+2`; `O(d)`-invariance for mean velocity `0` |
| 1.5 | FluidMechanicsAndKineticTheoryDictionary §6.1 | yes | yes | half-angle moment `Λ`, operator `Q` |
| 1.5 | SpecialFunctionsHigherSpheres §2.2 | yes | yes | inequivalence for `n ≥ 2`, real irreducibility also for `n = 2` |
| 2.1 | CollisionInvariantsAndHTheorem §§4.1 and 4.2 | yes | yes | |
| 2.1 | LinearResponseOfCoerciveForms §§1.1 and 2.3 | yes, open head | yes | response operator; transport tensor for equivariant sources |
| 2.1 | SpecialFunctionsHigherSpheres §2.2 | yes | yes | |
| 2.2 | LinearResponseOfCoerciveForms §§1.1–1.4, 2.1–2.3 | yes | yes | lower bound, parity, monotonicity, three and five coefficients, coefficients along the axis |

Overlap check: read CollisionInvariantsAndHTheorem, LinearResponseOfCoerciveForms, HermiteExpansionsInPolarCoordinates, FluidMechanicsAndKineticTheoryDictionary, HardSphereDynamicsAndKineticLimits, KineticHypocoercivity; nothing shared. The forms, their finite-energy space and their kernel are owned by CollisionInvariantsAndHTheorem and cited; the response theory by LinearResponseOfCoerciveForms; no roadmap on main or open states a coercivity estimate for these operators (searched by object: linearized Boltzmann or Landau, Maxwell molecules, heat conductivity).

Source independence: 11 passages compared with 4 sources, none shared; largest share Baranger–Mouhot and Mouhot, 5 of 22 locators each; contents compared with both (each: introduction, Boltzmann, Landau): independent, the layers being Maxwell molecules, hard, soft, operators, transport. Bobylev and Lifshitz–Pitaevskii could not be read.

Research link: The gaps and coercivity estimates of Baranger–Mouhot (2005), Mouhot (2006) and Mouhot–Strain (2007) are the microscopic input of perturbative theory near equilibrium, convergence to equilibrium and hydrodynamic limits (Baranger–Mouhot, introduction); README: the microscopic hypothesis of KineticHypocoercivity. Rests on both.

Scope: mainstream mathematics — Baranger–Mouhot, Rev. Mat. Iberoam. 21 (2005); Mouhot, Comm. PDE 31 (2006); Mouhot–Strain, J. Math. Pures Appl. 87 (2007), verified on the arXiv listings' journal references; Lerner et al., Kinet. Relat. Models 6 (2013), Bobylev (De Gruyter 2020), Lifshitz–Pitaevskii (Pergamon 1981) not re-verified.

## Filed text

Filed text: none found.

## Not verifiable

- Bobylev, Theorem 3.6.1, (3.5.19) and (3.6.5), cited in §1.1: the book has no open copy; the `d = 3` formula was checked against Lerner et al. (2.8)–(2.9) instead.
- Lifshitz–Pitaevskii (59.29), §9 (9.5)–(9.6), (13.10), (13.17)–(13.18), cited in §2.2: no open copy; the count of coefficients was checked against LinearResponseOfCoerciveForms §§2.1–2.3.
- Kinet. Relat. Models as the venue of Lerner et al.: the arXiv listing carries no journal reference; not re-verified this round.
- `Suggested.lean` was not compared with the lean-plasma repository that the README names under prior formalization.

## Source issues

- **Error** in BaMo at Theorem 1.1, printed page 6, and the end of Section 3, printed page 20: the source says the first nonzero eigenvalue for the constant kernel in dimension 3 has absolute value 4π/3, with the Maxwellian `e^{−|v|²}`; it should be `π^{3/2}` times that for this Maxwellian of mass `π^{3/2}`, 4π/3 being the value for unit mass; affects nothing (the lower bounds stay true).

## For the human reviewers

- `metadata.toml` has `topic = "math.AP"` and no core key. FluidMechanicsAndKineticTheoryDictionary (`math.AP`) on main has `core = true`, HardSphereDynamicsAndKineticLimits has none. Whether coercivity of collision operators is analysis or mathematical physics decides it.
- The description says the routes of §1.3 (Landau case), §1.4 (all `h`, form core, no gap) and §1.5 come from no source. I checked each sketch step by step and found no error; no source states the form core `exists_landauForm_sub_lt`.
- Two cited books (Bobylev; Lifshitz–Pitaevskii) could not be read: 7 of 22 locators are unchecked, none carrying a statement that was not recomputed.
- The README cites lean-plasma, a repository of the pull request's author (Apache 2.0), as prior formalization; `Suggested.lean` was not compared with it.
