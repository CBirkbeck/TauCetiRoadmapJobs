# Review of SymplecticContactAndFloerTopologyDictionary (pull request #8127 at 4f0ec79)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the Layer 8 Dependencies sentence that the repository's citation reader misread) is repaired, and so are its two small corrections and its format note. I recomputed the Checks of the fifteen sampled sections and the three headline facts (the actions `m a_j` on `∂Ē(a)` with `c_EHZ(Ē(a)) = min_j a_j`, the gauge change `2π²([u] ∪ c₁(s))[Y]` of the Chern–Simons–Dirac functional, and the exclusion of irreducible trajectories at boundary-stable points), and read every sampled locator in its source; all hold. There is one small correction (a locator in §10.3), no format note, and nothing left for a human to decide.

## C01 — In §10.3 the cutoff "equal to `1` on `B(3R)`" is cited to LM18 §3.5, which asks something else of it

§10.3 takes `u^µ_λ` compactly supported, "equal to `1` on `B(3R)` and invariant under the circle", and closes the sentence with "(LM18 §3.5)" (line 1882). LM18 §3.5 has a smooth circle-invariant cutoff that vanishes outside `B(3R)` and does not say where it equals `1` (LM18 line 1452). The condition as the README states it is Man03 §6, printed p. 907: a compactly supported smooth cutoff identically `1` on `B(3R)` (Man03 line 794). A reader who follows the locator finds a different condition, under which the trajectories in `B(2R)` need not solve `ẋ = −(l + p^µ_λ c)(x)`. The statement itself is right and is the one the section uses. Cite Man03 §6, printed p. 907, for the value `1` on `B(3R)`, and keep LM18 §3.5 for the invariance.

## Earlier findings

- R01 (Layer 8 Dependencies cited a nonexistent SmoothBundlesConnections §8.3 and lost §B4.2): repaired. The paragraph now ends "§8.2 needs SmoothBundlesConnections §B3.3. §8.3 needs SmoothBundlesConnections §B4.2." The repository's citation reader returns exactly §B3.3 and §B4.2 for it, and over the whole README no SmoothBundlesConnections citation without a `B` id.
- C01 (ABE25 cited at "§1"): repaired. The six citations now read "ABE25, Introduction" with printed pp. 2, 5, 5–6 and 6, and the reference names arXiv v1. I read each: axioms, Gromov width and cylindrical capacity on p. 2, the ellipsoid sequence on p. 5, `k`-normalization on pp. 5–6, "normalized implies 1-normalized" on p. 6.
- C02 (Summary restricted Layers 1–3 to finite volume): repaired. It now reads "symplectic manifolds, of finite volume where they are the target of an unstabilized ellipsoid embedding function or either side of a full filling", which is what §§3.1–3.2 assume.
- N01 (FukayaTheory cited as FK2.1, FK2.2): repaired. Scope and ownership and the supplier contract now write §§2.1–2.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 Hofer–Zehnder capacity | `F = f(π|z|²)` on `B²(r)`; annulus `1 < |z| < 2`; CHLS07's simple class | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`, any `m < πr²`; contractible value `∞` against `c_HZ ≤ 4π`; simple ⊂ admissible | holds | none |
| §2.3 Fadell–Rabinowitz index | sphere of `ℂᵏ`; free orbit; `S¹/(ℤ/2)`; GR24's `max{k : u^k ≠ 0}` | `ℚ[u]/uᵏ`: `k` (GR24's form `k − 1`); contractible: `1`; `ℝP^∞`: `ℚ` gives `1`, `ℤ` gives `∞` | holds | none |
| §3.3 infinite staircases | model `f` on `[1, 2)`; integer corners | outer corners `2 − 2^{−k−1}`, `k` even; limit `1 + Σ 2^{−k−1} = 1 + (1/2)/(3/4) = 5/3`; integer corners: CGHMP's sense only | holds | none |
| §3.4 stabilized function | rescaling by `√λ`; `N = 0`; `X = E(1,1)` | `E(1/λ, x/λ) × ℂ^N ↪ X × ℂ^N` iff `E(1,x) × ℂ^N ↪ (X × ℂ^N, λω ⊕ λω₀) ≅ (…, λω ⊕ ω₀)`; `≤ c_X(x) ≤ x` | holds | none |
| §4.1 relative Euler numbers | disc with `z^d`, `z̄`; boundary twist of degree `d` | `z^d − δ`: `d` zeros of index `+1`; `z̄`: `−1`; `1 ↦ z` adds `1`, so twist adds `d` | holds | none |
| §4.2 weighted links, relative classes | unknot in `S³`; `S¹ × pt ⊂ S¹ × S²`; trivial cylinder | affine over `H₂(S³) = 0`: one point; `[α] ≠ 0`: empty; boundary degrees `m_i` and `−m_i` | holds | none |
| §5.2 `rot` and `tb` | standard unknot; zigzag; front writhe alone | writhe `0`, two cusps: `tb = 0 − 1 = −1`; `D = U = 1`: `rot = 0`; zigzag: `tb − 1`, `rot ± 1` | holds | none |
| §6.3 merodromies | disc with two marked points; rescaled framing; `𝔽₂`; ranks | `H₁ ≅ ℤ`, `A_η = v₁/v₂`; `s v_c`: factor `s` or `s⁻¹`; `k^× = {1}`; `rank H₁(L, T) = b + t − 1`, frozen `b − ℓ + t − 1` | holds | none |
| §7.2 pseudoholomorphic polygons | Stokes for exact `L_i`; `dim R_{k+1}` | `Σ_i [f_i(x_{i+1}) − f_i(x_i)] = Σ_j (f_{j−1} − f_j)(x_j)`; `(k + 1) − 3 = k − 2`, `0` for triangles | holds | none |
| §8.2 Spinᶜ structures | `ω = e₁e₂e₃` in `Cl(ℝ³)`; change of connection | `ω² = e₁e₁·e₂e₃e₂e₃ = (−1)(−1) = 1`, central; `B + b`: `B^t + 2b` on rank two | holds | none |
| §9.2 trajectories, regularity | `λ₁ > 0 > λ₂`; `λ₁ > λ₂ > 0`; two-eigenvector flow | normal operator `ρ̇ + Λρ`: kernel `0`, cokernel `1` (index `−1`); second case invertible; `ψ(t) → φ₁` at `−∞`, `φ₂` at `+∞` | holds | none |
| §9.4 monopole Floer homology | `S³`; completion filtration; countability | `ȞM_j ≠ 0` only for `j ≥ [ξ₋]`, `ĤM_j` only for `j ≤ [ξ₋] − 1`, so `j = 0`; `m ≥ n` gives grading `≤ j₀ − n`; `Σ U^n` not in a countable group | holds | none |
| §10.1 equivariant Conley index | linear `e^{−tA}`; `S = ∅`; fixed points | exit set `S(V⁻) × D(V⁺)`, `N/L ≃ (V⁻)⁺`; `∅/∅` is a point; `(N/L)^G = N^G/L^G` | holds | none |
| §10.2 graded suspension categories | `(V_i⁺ ∧ X, q + e_i)`; Man03's `Σ^{−E}`; `(S⁰, 0, ½)` | identity in the colimit gives `≅ (X, q)`; `(E⁺ ∧ X, 2 dim E, 0) ≅ (X, dim E, 0)`; `q − q′ ∉ ℤ²`: no morphisms | holds | none |
| §10.3 Seiberg–Witten Floer homotopy type | `V = ℝ`, `l = −1`; `V^0_λ ≅ ℝ^a ⊕ ℂ^b`; flat four-ball; `G_s` | `ẋ = x`: index `S¹`, desuspended `S⁰`; `(Σ^{−V}I, 0, n) = (I, a, b + n)`; `D⁺(z^m v) = 0`; `(z g̃)^p = z^p c = 1` | holds | none |
| §10.3, cutoff locator | LM18 §3.5 against Man03 §6 | LM18: vanishes outside `B(3R)`; Man03 p. 907: identically `1` on `B(3R)` | locator off | C01 |
| Headline: actions on `∂Ē(a)` (Lean theorem 1) | generic `a`; `ι` empty | `γ̇ = s(t) J∇q`, `z_j = e^{2πiσ/a_j} z_j(0)`, `Re⟪v, γ⟫ = 2s`, `A = σ(T) = m a_j`, `m ≥ 1`; `ι` empty: frontier empty | holds; no one-tactic proof | none |
| Headline: `c_EHZ(Ē(a)) = min_j a_j` (Lean theorem 2) | `a = (1, 2)`; coordinate circle | circle of radius `(a_j/π)^{1/2}`, period `a_j`: `½ · a_j · (2π/a_j)(a_j/π) = a_j`; `(1, 2)` gives `1` | holds; no one-tactic proof | none |
| Headline: gauge change of `L` (§8.4) | `u : Y → S¹`, `h = u⁻¹du` | `β ↦ β − 2h`: `¼∫h ∧ (2F₀ + dβ) = ½∫h ∧ F₀`; `h = 2πiη`, `F₀ = −2πiϕ`: `2π²∫η ∧ ϕ` | holds | none |
| Headline: no irreducible trajectory from `C^s` (§9.2) | `ṙ = −Λr`, `Λ → λ > 0` at `−∞` | `r(t) = r(0) exp(−∫₀ᵗ Λ) → ∞` as `t → −∞` unless `r ≡ 0`; KMOS07 Remark 4.5.1 says the same | holds | none |
| §1.4, capacity `d` | bounded and unbounded `A`, `A′`; `n ≥ 2` | three cases reduce to `c_Z(A) ≤ c_Z(A′)`; `d(B(1)) = π`, `d(Z(1)) = 2π`, `d(E(a)) = min a_j` | holds | none |
| §3.2 full fillings | `E(1, x)` in `X`; `P(1, 1)` | `sup x/(2λ²) = x/(2c_X²)`, equal to `vol X` iff `c_X = (x/(2 vol X))^{1/2}`; ball area `≤ 1`, volume `≤ ½ < 1` | holds | none |
| §5.4–5.5 algebra, augmentations | unknot; odd `|t|`; `ρ = 1` | `∂a = 1 + t⁻¹`, `ε(t) = −1`; `∂(ta − at) = −t∂a − (∂a)t`; `ε(a) = 1` sends `2a²` to `2` | holds | none |
| §6.2 local model | `|x| = |y| = a`; `(±t, 0)`; balanced graphs | `λ₀ = ½a² d(φ₁ + φ₂)`; form value `±½`; `(|x|² + |y|²)² = 4µ² + 4|π|²`; windings `−1` on `Ω₁`, `+1` on `Ω₂(s)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing |
| 1.2 | HeegaardFloer §4.1 | yes (main) | yes | Symplectic and almost-complex foundations |
| 1.3 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing |
| 1.4 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing |
| 1.5 | DGFloer §6.0 | yes (main) | yes | Hamiltonian vector fields, symplectic maps and linearized flows |
| 1.5 | DGFloer §6.1 | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 1.5 | DGFloer §6.5 | yes (main) | yes | Almost existence and capacities |
| 1.5 | HamiltonianReduction §R1a.4 | yes (main) | yes | Common compact-support flux |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes (main) | yes | Tangent and normal cones |
| 2.1 | DGFloer §6.1 | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 2.1 | DGFloer §6.4 | yes (main) | yes | Hypersurfaces |
| 2.2 | DGFloer §7.4 | yes (main) | yes | content read: `FC^{<b}`, continuation estimate with `c = 0` when `∂_s H_s ≥ 0` |
| 2.2 | DGFloer §7.5 | yes (main) | yes | Symplectic homology |
| 2.3 | GeneralizedCohomology §5.7 | yes (main) | yes | content read: continuous-action adapter for `T = (Circle)^ℓ`, Borel cochains |
| 2.3 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 2.3 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 2.4 | DGFloer §6.1 | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 3.1 | DifferentialGeometry §5.5a | yes (main) | yes | a bold-label unit: densities and their integral |
| 3.1 | SmoothBundlesConnections §B2.4 | yes (main) | yes | Measures from smooth densities |
| 3.2 | SmoothBundlesConnections §B2.4 | yes (main) | yes | Measures from smooth densities |
| 4.1 | CharacteristicClasses §2.2 | yes (main) | yes | Euler classes and the primary obstruction |
| 4.1 | CharacteristicClasses §2.3 | yes (main) | yes | Transverse sections, local indices and the Euler number |
| 4.1 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 4.1 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 4.2 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 4.2 | ContactGeometry §2.1 | yes (main) | yes | The Reeb field under rescaling |
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | yes (#6433 head) | yes | content read: orbit sets as weighted embedded Reeb orbits |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | yes (#6433 head) | yes | content read: weighted links and relative classes in three-manifolds |
| 4.3 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (#6433 head) | yes | content read: `c_τ(Z)` for positively transverse weighted links |
| 5.1 | ContactGeometry §5.3 | yes (main) | yes | Legendrian submanifolds and one-jet spaces |
| 5.4 | DGAInfinity §1.1 | yes (main) | yes | DG algebras |
| 5.4 | SymplecticFieldTheory §0.3 | yes (main) | yes | The free supercommutative algebra |
| 5.4 | SymplecticFieldTheory §0.5 | yes (main) | yes | Odd derivations of the orbit algebra |
| 5.5 | SymplecticFieldTheory §6.1 | yes (main) | yes | Augmentations and the linearized complex |
| 6.1 | ContactGeometry §4.1 | yes (main) | yes | The symplectization of a contact structure |
| 6.1 | CotangentLagrangian §2.2 | yes (main) | yes | Exact Lagrangians and basic examples |
| 6.2 | CotangentLagrangian §1.4 | yes (main) | yes | Open restriction, products, fibre translation and dilation |
| 6.2 | CotangentLagrangian §2.2 | yes (main) | yes | Exact Lagrangians and basic examples |
| 6.2 | CotangentLagrangian §4.1 | yes (main) | yes | The relative Poincaré lemma |
| 6.2 | CotangentLagrangian §4.2 | yes (main) | yes | The relative Moser theorem |
| 6.2 | CotangentLagrangian §4.5 | yes (main) | yes | Neighbourhood germs with prescribed ambient derivative |
| 6.2 | HamiltonianReduction §R1a.1 | yes (main) | yes | content read: compact `M`; `Ham(M, ω)` and Hamiltonian isotopies stated there |
| 6.2 | HamiltonianReduction §R1a.4 | yes (main) | yes | Common compact-support flux |
| 6.2 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 6.2 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 6.3 | SmoothBundlesConnections §B5.2 | yes (main) | yes | Holonomy and flat connections |
| 6.3 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 6.3 | AlgebraicTopology §2.6 | yes (main) | yes | Local systems |
| 6.3 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 6.3 | ClusterAlgebras §1.1 | yes (main) | yes | Exchange matrices |
| 6.3 | ClusterAlgebras §1.2 | yes (main) | yes | Seeds and their realizations |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | yes (main) | yes | Liouville manifolds and their skeleta |
| 7.1 | WrappedFukayaCategoriesDictionary §3.1 | yes (main) | yes | Liouville manifolds-with-boundary and Liouville sectors |
| 7.1 | ContactGeometry §4.1 | yes (main) | yes | The symplectization of a contact structure |
| 7.1 | ContactGeometry §4.3 | yes (main) | yes | Liouville fields and collars of contact-type hypersurfaces |
| 7.1 | DGFloer §6.2 | yes (main) | yes | Liouville domains |
| 7.2 | FukayaTheory §2.1 | yes (main) | yes | Universal domains and gluing data |
| 7.2 | FukayaTheory §2.2 | yes (main) | yes | Nonlinear CR section and linearization |
| 7.2 | WrappedFukayaCategoriesDictionary §3.1 | yes (main) | yes | Liouville manifolds-with-boundary and Liouville sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §4.1 | yes (main) | yes | Stopped Liouville manifolds and sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §6.2 | yes (main) | yes | Floer data for stopped sectors |
| 7.2 | HamiltonianFloerOperations §2.2 | yes (main) | yes | Perturbation data and almost complex structures |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | yes (main) | yes | Totally real embeddings |
| 7.2 | HeegaardFloer §5.2 | yes (main) | yes | Action, energy, the strip complex and invariance |
| 8.1 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 8.1 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 8.1 | AlgebraicTopology §6.5 | yes (main) | yes | Linking forms and degree |
| 8.2 | SpinGeometry §3.1 | yes (main) | yes | Clifford algebra bundles |
| 8.2 | SpinGeometry §3.2 | yes (main) | yes | Hermitian Clifford modules |
| 8.2 | SpinGeometry §3.3 | yes (main) | yes | Compatible connections |
| 8.2 | SpinGeometry §6.1 | yes (main) | yes | Dirac operators and closed domains |
| 8.2 | SmoothBundlesConnections §B3.3 | yes (main) | yes | Induced connections on associated bundles |
| 8.2 | FourManifolds §4.1 | yes (main) | yes | Spinᶜ, Wu and torsion |
| 8.2 | SeibergWittenTheory §1.2 | yes (main) | yes | The spinor bundles |
| 8.2 | SeibergWittenTheory §1.3 | yes (main) | yes | Spinᶜ connections |
| 8.2 | SeibergWittenTheory §1.4 | yes (main) | yes | Curvature normalization |
| 8.2 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 8.3 | SmoothBundlesConnections §B4.2 | yes (main) | yes | The gauge group |
| 8.3 | SeibergWittenTheory §1.2 | yes (main) | yes | The spinor bundles |
| 8.3 | SeibergWittenTheory §4.1 | yes (main) | yes | Sobolev completions |
| 8.3 | SeibergWittenTheory §4.3 | yes (main) | yes | Global Coulomb gauge |
| 8.4 | SpinGeometry §6.1 | yes (main) | yes | Dirac operators and closed domains |
| 8.4 | SeibergWittenTheory §1.4 | yes (main) | yes | Curvature normalization |
| 8.5 | SeibergWittenTheory §10.1 | yes (main) | yes | The parametrized real blowup |
| 9.2 | HeegaardFloer §2.4 | yes (main) | yes | Trajectory path charts and asymptotically hyperbolic Fredholm theory |
| 9.2 | SeibergWittenTheory §1.2 | yes (main) | yes | The spinor bundles |
| 9.2 | SeibergWittenTheory §3.1 | yes (main) | yes | The Dirac operator and its symbols |
| 9.2 | SpinGeometry §6.3 | yes (main) | yes | Spin and twisted Lichnerowicz formulas |
| 9.3 | HeegaardFloer §2.2 | yes (main) | yes | Generic Fredholm maps, sections and determinant lines |
| 10.2 | GeneralizedCohomology §2.4 | yes (main) | yes | Stable category and operations |
| 10.2 | GeneralizedCohomology §5.1 | yes (main) | yes | Finite spectra and Spanier–Whitehead duality |
| 10.3 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 10.3 | FourManifolds §4.1 | yes (main) | yes | Spinᶜ, Wu and torsion |
| 10.3 | SpinGeometry §3.3 | yes (main) | yes | Compatible connections |
| 10.3 | SpinGeometry §6.1 | yes (main) | yes | Dirac operators and closed domains |
| 10.3 | SpinGeometry §6.3 | yes (main) | yes | Spin and twisted Lichnerowicz formulas |

Downstream use: `c_EHZ(Ē(a)) = min_j a_j` (Summary; `ehzCapacity_closedEllipsoid`), 7 clauses: `Ē(a)` → §1.1 `closedEllipsoid`; finite `a_j > 0` → hypothesis `ha`; normal cone → ConvexAnalysisAndDuality §3.7, written out in the structure; characteristic → §2.1 `IsGeneralizedClosedCharacteristic` (Mathlib `AbsolutelyContinuousOnInterval`, `HasDerivAt`); action → §2.1 `closedCharacteristicAction` (Mathlib `intervalIntegral`); `c_EHZ` → §2.2 `ehzCapacity`; minimum → Mathlib `iInf`, with `[Nonempty ι]`. Stated in Lean; elaborates.

Downstream use: `L(u·x) − L(x) = 2π²([u] ∪ c₁(s))[Y]` (Summary), 10 clauses: `Y` → Mathlib manifolds, SpinGeometry §3.1; `s = (S, ρ)` → §8.2 (SpinGeometry §§3.1–3.2); `B`, `B^t` → §8.2 (SpinGeometry §3.3, SmoothBundlesConnections §B3.3); `D_B` → SpinGeometry §6.1, Tau Ceti `CovariantDerivative.diracOperator`; `F_{B^t}`, `c₁ = [(i/2π)F]` → SeibergWittenTheory §1.4, Convention 8; action of `u` → §8.3 (SmoothBundlesConnections §B4.2); `[u]` → §8.3 Check; `c₁(s)` → CharacteristicClasses §3.0; `[Y]` → AlgebraicTopology §6.4; `L` → §8.4. Not statable, as the docstring says: Tau Ceti's spinor bundles (`halfSpinorBundle`) exist only for `SpinCStructure F E 4`.

Downstream use: no irreducible trajectory leaves a boundary-stable or reaches a boundary-unstable critical point (Summary), 6 clauses: connected `Y` → §9.1; `B^σ(Y, s)` → §8.5; `V^σ + q^σ` → §9.1; boundary-stable and boundary-unstable → §9.1 (KMOS07 Definition 4.4); trajectories → §9.2; irreducible (`r > 0`) → §9.1. Not statable: no blown-up configuration space at the pins, as the docstring says.

- Source locators checked against the text: about 70 locators in 17 sources (CHLS07, GR24, MSi25, CGHMP, CGHM18, Hut14, EN18, Ng03, CW, GPS20, KMOS07, LM18, Man03, Man16, KPT26, ABE25, EHK16), every readable locator of the 15 sampled sections; one cites the wrong source for a clause (C01).
- Library declarations opened at the pin: Tau Ceti `IsHZNormalized`, `SmoothTwoForm.IsContractibleHZAdmissible`, `SmoothTwoForm.contractibleHZCapacity` (`Geometry/Symplectic/Capacity/HoferZehnder.lean`), `contractibleHZCapacity_annulus_eq_top`, `liouvilleMeasure_smul`, `MeasurableEmbedding.map_liouvilleMeasure`, `isLiouvilleCompletion_closedBall`, `evalFundamentalClass_eulerClass_eq_sum_sign`, `existsUnique_codifferential_sub_mextDerivₗ_eq_zero`, `Flow.exitTime`, `innerProductContactForm`, `standardContactForm`; no declaration of an ellipsoid, a closed characteristic or `c_EHZ` in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the 97 *Needs:* citations of the table, each to a heading on main or at the head of EmbeddedContactHomologyDictionary's pull request; twelve further sections cited as comparisons (CotangentLagrangian §§2.3, 4.7; SpinGeometry §5.1; WrappedFukayaCategoriesDictionary §§5.1–5.3, 6.1, 6.3–6.5, 9.3, 9.5; CombinatorialHeegaardFloer §3.11; SurfacesInFourManifolds §2.4; DifferentialGeometry §5.2) resolve too.
- Automatic checks: all passed at this head; nothing changed outside the folder; `metadata.toml` has `math.SG` and `core = true`. Dependency check: `depcheck: 90 roadmaps, 372 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)`; `sections: 0 finding(s) against ce93c2e2eb7a`.
- Elaboration: `lake env lean` on `Suggested.lean` gives the two `sorry` warnings only; `#check @name` of the six declarations agrees with README §§1.1, 2.1–2.2 and no binder is lost; `simp`, `rfl`, `infer_instance`, `aesop` and an unfolding `simp` close neither theorem.
- Filed text: 25 sections compared (board issue 41461); departures: none. Branes and Floer complexes are carried as citations of WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 and §§6.2–6.5; the corrections the earlier repair reports record (the potential on `Λ`, even jumps, the cluster statement as CW Theorem 1.1, `T*[−n, n]`, connected `Y`, `F_{B₀^t} = 0`, formal desuspension) each answer a finding and stand. The filed text names no end goal, and the Summary names none.
- The five statements the design planned for other roadmaps (§§4.1, 4.2, 8.1, 10.1, 10.2) are each written here as a section that says where it belongs; no statement is left to a supplier.

Overlap check: read EmbeddedContactHomologyDictionary (open, at its head), BauerFurutaInvariants (open), SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer, DGFloerPartII and SeibergWittenTheory (main). Weighted links, relative classes and `c_τ` in three-manifolds: EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1, cited by §§4.2–4.3, which state the general forms. Finite-type Liouville manifolds: WrappedFukayaCategoriesDictionary §1.1, cited by §7.1. Relative Euler classes of normal bundles: SurfacesInFourManifolds §2.4, with §4.1 the general form. The `π₁`-sensitive capacity: DGFloer §6.5 and Tau Ceti, with §1.5 the ordinary one. SeibergWittenTheory puts three-dimensional monopole Floer theory out of its scope; BauerFurutaInvariants states no Conley index or Floer homotopy type. Nothing else is shared.

Source independence: 22 passages compared with 15 sources (CHLS07 §2.3.2; GR24 §1.2; MSi25 §1.2b and (1.3.1); CGHMP Definition 1.2; Hut14 §§3.1–3.2; EN18 §2.2; CW §1.2, Theorem 1.1, Definition 4.10; KMOS07 §2.4, Definitions 4.4–4.6, §4.7; LM18 Definitions 4.5.7–4.5.8, §3.5; Man03 §§5–6; Man16 Definition 2.7, §3.2; KPT26 §4.1, Definition 5.1; ABE25 Introduction; EHK16 Definition 1.1); none shared beyond definitions that can be written one way. Largest share KMOS07, 31 of 256 locators; contents compared with KMOS07 §§4.1–4.7: independent (§8.5 follows §8.4, its §§4.3, 4.4, 4.6 have no counterpart, and the order 8.3 → 8.4 → 9.1 → 9.2 → 9.3 → 9.4 is forced by the *Needs:* lines).

Research link: Layers 1–3 are the notions in which Abbondandolo–Benedetti–Edtmair (2025), Haim-Kislev–Ostrover (2026) and McDuff–Siegel (2025) state their capacity and staircase theorems; Layers 8–10 those of Konno–Lin–Mukherjee–Muñoz-Echániz (2026) and Kang–Park–Taniguchi (2026). Rests on the README's references and the filed list of papers; read in ABE25 Introduction, MSi25 §§1.2–1.3, KPT26 §§4.1, 5.2.

Scope: mainstream mathematics — headline facts in KMOS07 (Ann. of Math. 165, 2007, read in LM18's bibliography), EH90 (Math. Z. 203, 1990, read in ABE25's bibliography) and Man03 (Geom. Topol. 7, 2003, its running head); HKO26, MSi25, KPT26 by the DOIs of the filed list. No cited author is the pull request's author.

## Not verifiable

- HZ94 Chapter 3, EH90 Propositions 4–5, FR78, Che02 and KM07 Definition 22.1.3: settled as uncertified and cited by locator; not read. The EH90 values used agree with ABE25, Introduction, p. 5, which quotes Proposition 4.
- ABE25 in its published (Duke) numbering: not read; the README says its citations follow arXiv v1, which is what I checked.
- The heads of the open pull requests on SymplecticGeometry and on SurfacesInFourManifolds were not among the checkouts given; ownership against those two roadmaps was checked on main only.
- The docstring search of the library for near-matches was not available; I searched the pinned Mathlib and Tau Ceti by object instead.

## Source issues

- **Misprint** in GR24 at §1.2, printed p. 3: the source writes the Ekeland–Hofer index of an invariant set `ξ` with `X ∩ h(S⁺)`; it should be `ξ ∩ h(S⁺)`; affects nothing.
- **Misprint** in Man03 at §6, printed p. 907: the source says the cut-off field `u(l + p c)` generates the flow; it should be `−u(l + p c)`, the downward flow of printed p. 891 and of the sentence before; affects nothing.
- **Gap** in LM18 at §3.5, printed p. 35: the source asks only that the cut-off vanish outside `B(3R)`; it should also be identically `1` on `B(2R)`, as in Man03 §6 and Man16 §3.2, for the isolated invariant set to be that of `l + p c`; affects nothing.

## For the human reviewers

- none
