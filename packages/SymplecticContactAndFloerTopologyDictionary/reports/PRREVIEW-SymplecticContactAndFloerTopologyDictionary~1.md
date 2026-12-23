# Review of SymplecticContactAndFloerTopologyDictionary (pull request #8127 at e2b248f)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns how a supplier citation is written, not the mathematics: the last sentence of Layer 8's Dependencies is read by the content repository's own citation reader as citing a SmoothBundlesConnections §8.3 that does not exist, and it loses §B4.2. The mathematics held up. I recomputed the sampled Checks, the three headline facts (the actions on `∂Ē(a)` and `c_EHZ(Ē(a)) = min_j a_j`, the gauge change `2π²([u] ∪ c₁(s))[Y]` of the Chern–Simons–Dirac functional, and the exclusion of irreducible trajectories at boundary-stable points) and the two theorems of `Suggested.lean`, and found them correct and not padding. There are two small corrections (a wrong ABE25 locator and a Summary sentence about finite volume) and one format note; nothing is left for a human to decide.

## R01 (P2) — The Layer 8 Dependencies paragraph cites a SmoothBundlesConnections §8.3 that does not exist, and drops §B4.2

The content repository builds its section graph and the merge order from Dependencies paragraphs as well as from *Needs:* lines. So a misread sentence adds a false supplier edge and silently drops a true one, and no check warns anyone. The last sentence of Layer 8's Dependencies (line 1590) reads "§8.2 needs SmoothBundlesConnections §B3.3 and §8.3 its §B4.2." I ran that sentence through the repository's reader (`read_citations` in `.github/scripts/gen_umbrella.py`). It returns SmoothBundlesConnections §B3.3 and SmoothBundlesConnections §8.3: "and §8.3" continues the list after the roadmap's name, with an explicit sign, so no disambiguation drops it. It returns nothing for "its §B4.2", because "its" is a shorthand standing for another roadmap. SmoothBundlesConnections numbers its sections B1.0, B1.1, …; it has no §8.3. Over the whole README, this is the only one of the 285 citations the reader parses that resolves to a section that does not exist. The *Needs:* lines of §§8.2 and 8.3 themselves are correct, so only this sentence is affected.

The smallest repair is two sentences that each name the roadmap: "§8.2 needs SmoothBundlesConnections §B3.3. §8.3 needs SmoothBundlesConnections §B4.2." The same reader then returns exactly §B3.3 and §B4.2.

## C01 — ABE25 is cited at "§1", but in the version read its §1 does not contain what is cited

ABE25 §1 is given six times (§1.1 line 113; §1.2 lines 158, 159, 160; §1.3 line 199; §1.4 line 218) for the relative-capacity axioms, normalization, `k`-normalization, the ellipsoid sequence and the relative Gromov width and cylindrical capacity. In arXiv v1, the version the manifest records, §1 is "From Hamiltonian diffeomorphisms to domains", which lifts Hamiltonian diffeomorphisms to characteristic flows. All the cited material is in the unnumbered Introduction: the axioms, normalization and the two capacities on printed p. 2, and the higher capacities with `k`-normalization on pp. 5–6. A reader who follows "§1" finds none of it. Write "ABE25, Introduction" with these pages, or cite the published numbering if it differs and has been checked.

## C02 — The Summary restricts Layers 1–3 to symplectic manifolds of finite volume, which §§1.2 and 3.4 do not assume

Lines 14–15 say that the standing objects of Layers 1–3 are subsets of `ℂⁿ` and "symplectic manifolds of finite volume". But the class `𝒞` of §1.2 must contain `Z(1)`, of infinite volume, the Gromov width of §1.3 is defined for every symplectic manifold, and the targets `X × ℂ^N` of §3.4 have infinite volume, as §3.4's last Check says. Finite volume is assumed only in §§3.1–3.3. A suggested repair: "symplectic manifolds (of finite volume in §§3.1–3.3)".

## N01 — FukayaTheory is cited by its parenthetical labels in two places

Scope and ownership and the FukayaTheory supplier contract write "FK2.1, FK2.2", while §7.2's *Needs:* line uses the heading ids §§2.1–2.2. Use §2.1 and §2.2 throughout.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4 cylindrical capacity | `B²(r)`; `P(π, π)`; the capacity `d` (`c_Z`, doubled on unbounded sets) | `c_Z(B²(r)) = πr²` by identity and by area; `c_Z(P(π,π)) ≤ π` via the swap; `d(B(1)) = π`, `d(Z(1)) = 2π`, `d(E(a)) = min a_j` | holds | none |
| §1.5 Hofer–Zehnder capacity | radial `F = f(π|z|²)` on `B²(r)`; annulus `1 < |z| < 2` | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`, any `m < πr²`; Tau Ceti annulus value `∞` against `c_HZ ≤ 4π` | holds | none |
| §2.1 generalized closed characteristics | `e^{2πit/T}z₀` on `∂B(r)`; reversed loop; face loop on `P̄(π,π)` | `−Jγ̇ = (2π/T)γ`, `A = ½(2π/T)r²T = πr²`; reversed `−πr²`, excluded; face loop `A = π`. AAO14's `J(q,p) = (−p,q)`, same orientation | holds | none |
| §2.3 Fadell–Rabinowitz index | unit sphere of `ℂᵏ`; free orbit; `S¹/(ℤ/2)` | `ℚ[u]/uᵏ` gives `k` (GR24's max form gives `k − 1`); `ES¹` gives 1; `ℝP^∞`: `ℚ` gives 1, `ℤ` powers nonzero give `∞` | holds | none |
| §2.4 loop space, `A₀`, `Γ` | single mode `e^{2πkJt}x_k` | `−Jẋ = 2πkx`, `½∫⟨2πkx, x⟩ = πk|x_k|² = ½‖x‖²`; stabilizer `ℤ/k`; `Γ`'s clauses equal GR24 §1.2's | holds | none |
| §2.5 Ekeland–Hofer capacities | `B(r) ⊂ ℂⁿ`; `E(1, 2)`; `H_s(z) = s²H(z/s)` | `⌈k/n⌉πr² = ⌊(k+n−1)/n⌋πr²`, CHLS07's value; `N_k(1,2) = 1,2,2,3,4,4`; `A_{H_s}(sx) = s²A_H(x)` | holds | none |
| §4.1 relative Euler numbers | disc with `z^d`, `z̄`; twist of degree `d` | `z^d − δ`: `d` zeros of index `+1`, so `d`; `z̄`: `−1`; twist adds `d`; agrees with Hut14 §3.2's zero count | holds | none |
| §5.3 Maslov potentials and degrees | standard unknot; one base point; front crossing `z = 0`, `z = x` | `|a| = 1 − 0 + 1 − 1 = 1`; `|t| = U − D = −2 rot` (EN18 erratum: `−2 rot`); crossing `0 − 1 = −1` | holds | none |
| §5.4 Chekanov–Eliashberg algebra | unknot; `t = 1`; an odd `|t|` | `∂a = 1 + t⁻¹`, `∂² = 0`; `t = 1` gives `∂a = 2`; `∂(ta − at) = −t∂a − (∂a)t ≡ −2t∂a` | holds | none |
| §7.2 pseudoholomorphic polygons | Stokes for exact `L_i`; `dim R_{k+1}` | `Σ_i [f_i(x_{i+1}) − f_i(x_i)] = Σ_j (f_{j−1} − f_j)(x_j)`; `(k+1) − 3 = k − 2`, a point for `k = 2` | holds | none |
| §8.3 configurations and gauge group | global Coulomb projection; `G°` on a reducible; `S³ ⊔ S³` | `d*(a − dGd*a) = 0` (LM18 (23)); `df = 0`, `∫f = 0` give `u = 1`; stabilizer `(1, e^{iθ})` | holds | none |
| §8.5 blown-up configuration space | inverse of the blow-down; one `r` on `S³ ⊔ S³` | `(B, ‖Ψ‖, Ψ/‖Ψ‖)`; `u = (1, e^{iθ})` fixes `ψ` supported on the first sphere, so not free; the product is free | holds | none |
| §9.2 regularity, boundary-obstructed case | `λ₁ > 0 > λ₂`; `λ₁ > λ₂ > 0` | kernel `e^{−∫Λ}` grows at both ends, so 0; cokernel `e^{∫Λ}` decays, so 1 (LM18 Def. 4.5.7); second case invertible | holds | none |
| §10.1 equivariant Conley index | linear `e^{−tA}`; `S = ∅`; fixed points | `Inv(N∖L) = {0}`, `N/L ≃ (V⁻)⁺`; `I(∅)` a point; `(N/L)^G = N^G/L^G`; index pair as Man03 §5 (1)–(3) | holds | none |
| §10.2 graded suspension categories | `(V_i⁺ ∧ X, q + e_i)`; Man03's `Σ^{−E}`; `(S⁰, 1)` | `≅ (X, q)`; `(E⁺∧X, 2 dim E, 0) ≅ (X, dim E, 0)`; `H̃₋₁ = ℤ`, not a space; morphisms as Man03 §6's colimit | holds | none |
| Headline: actions on `∂Ē(a)` (Lean theorem 1) | generic `a`; `ι` empty | `z_j = e^{2πiσ/a_j}z_j(0)`, `A = σ(T) = m a_j`, `m ≥ 1`; `ι` empty: `frontier univ = ∅`, hypothesis empty | holds; not one tactic | none |
| Headline: `c_EHZ(Ē(a)) = min_j a_j` (Lean theorem 2) | `a = (1, 2)`; `ι` empty | circle of radius `(a_{j₀}/π)^{1/2}`, period and action `a_{j₀}`; `(1,2)` gives 1; `ι` empty: both sides `sInf ∅ = 0` | holds; `[Nonempty ι]` harmless | none |
| Headline: gauge change of the CSD functional (§8.4) | `u : Y → S¹`, `h = u⁻¹du` | `β ↦ β − 2h`; change `¼∫h∧(2F₀ + dβ) = ½∫h∧F₀`; `h = 2πiη`, `F₀ = −2πiϕ` give `2π²([u] ∪ c₁)[Y]` | holds | none |
| Headline: no irreducible trajectory from `C^s` (§9.2) | `ṙ = −Λr`, `Λ → λ > 0` at `−∞` | `r(t) = r(0)e^{−∫₀ᵗΛ} → ∞` as `t → −∞` unless `r ≡ 0`; KMOS07 Remark 4.5.1 | holds | none |
| §§1.1–1.4, ABE25 locators | arXiv v1 §1 against its Introduction | §1 lifts Hamiltonian diffeomorphisms (p. 13); axioms p. 2, `k`-normalization pp. 5–6 | locator wrong | C01 |
| Summary, standing objects | `Z(1)` in §1.2; `X × ℂ^N` in §3.4 | `vol Z(1) = ∞`; §3.4 says its target has infinite volume | too narrow | C02 |
| Layer 8 Dependencies, line 1590 | repository reader on the sentence and on the split form | reads SBC §B3.3, SBC §8.3 (absent), no §B4.2; split form reads §B3.3, §B4.2 | false edge | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing (F2.6f) |
| 1.2 | HeegaardFloer §4.1 | yes (main) | yes | Symplectic and almost-complex foundations |
| 1.3 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing (F2.6f) |
| 1.4 | HeegaardFloer §4.6f | yes (main) | yes | Nonsqueezing (F2.6f) |
| 1.5 | DGFloer §6.0 (range) | yes (main) | yes | Hamiltonian vector fields, symplectic maps and linearized flows |
| 1.5 | DGFloer §6.1 (range) | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 1.5 | DGFloer §6.5 | yes (main) | yes | Almost existence and capacities |
| 1.5 | HamiltonianReduction §R1a.4 | yes (main) | yes | Common compact-support flux |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes (main) | yes | Tangent and normal cones |
| 2.1 | DGFloer §6.1 | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 2.1 | DGFloer §6.4 | yes (main) | yes | Hypersurfaces |
| 2.2 | DGFloer §7.4 (range) | yes (main) | yes | content read: `FC^{<b}`, continuation estimate with `c = 0` when `∂_s H_s ≥ 0` |
| 2.2 | DGFloer §7.5 (range) | yes (main) | yes | Symplectic homology |
| 2.3 | GeneralizedCohomology §5.7 | yes (main) | yes | content read: Borel construction `ET ×_T Y` for a torus, in its continuous-action adapter |
| 2.3 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 2.3 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 2.4 | DGFloer §6.1 | yes (main) | yes | Time-dependent flows, periodic orbits and the action functional |
| 3.1 | DifferentialGeometry §5.5a | yes (main) | yes | content read: densities and their integral (a bold-label unit) |
| 3.1 | SmoothBundlesConnections §B2.4 | yes (main) | yes | content read: measure of a smooth density; Liouville measure |
| 3.2 | SmoothBundlesConnections §B2.4 | yes (main) | yes | Measures from smooth densities |
| 4.1 | CharacteristicClasses §2.2 | yes (main) | yes | content read: Euler class as primary obstruction; no relative Euler number there |
| 4.1 | CharacteristicClasses §2.3 | yes (main) | yes | content read: transverse sections, local indices |
| 4.1 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 4.1 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 4.2 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 4.2 | ContactGeometry §2.1 | yes (main) | yes | The Reeb field under rescaling |
| 4.2 | EmbeddedContactHomologyDictionary §1.3 | yes (#6433 head) | yes | content read: orbit sets in 3-manifolds |
| 4.2 | EmbeddedContactHomologyDictionary §1.4 | yes (#6433 head) | yes | content read: weighted links, `H₂(Y, α, β)`, affine structure |
| 4.3 | CharacteristicClasses §3.0 | yes (main) | yes | The first Chern class as an Euler class |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (#6433 head) | yes | content read: `c_τ(Z)` for positively transverse weighted links |
| 5.1 | ContactGeometry §5.3 | yes (main) | yes | Legendrian submanifolds and one-jet spaces |
| 5.4 | DGAInfinity §1.1 | yes (main) | yes | DG algebras |
| 5.4 | SymplecticFieldTheory §0.3 | yes (main) | yes | The free supercommutative algebra |
| 5.4 | SymplecticFieldTheory §0.5 | yes (main) | yes | Odd derivations of the orbit algebra |
| 5.5 | SymplecticFieldTheory §6.1 | yes (main) | yes | content read: augmentations `A → ℚ` of chain algebras |
| 6.1 | ContactGeometry §4.1 | yes (main) | yes | The symplectization of a contact structure |
| 6.1 | CotangentLagrangian §2.2 | yes (main) | yes | Exact Lagrangians and basic examples |
| 6.2 | CotangentLagrangian §1.4 | yes (main) | yes | Open restriction, products, fibre translation and dilation |
| 6.2 | CotangentLagrangian §2.2 | yes (main) | yes | Exact Lagrangians and basic examples |
| 6.2 | CotangentLagrangian §4.1 | yes (main) | yes | The relative Poincaré lemma |
| 6.2 | CotangentLagrangian §4.2 | yes (main) | yes | The relative Moser theorem |
| 6.2 | CotangentLagrangian §4.5 | yes (main) | yes | content read: symplectic neighbourhood germ with prescribed derivative, compact `Q` |
| 6.2 | HamiltonianReduction §R1a.1 | yes (main) | yes | content read: Hamiltonian isotopies and `Ham(M, ω)` on compact `M` |
| 6.2 | HamiltonianReduction §R1a.4 | yes (main) | yes | Common compact-support flux |
| 6.2 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 6.2 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 6.3 | SmoothBundlesConnections §B5.2 | yes (main) | yes | Holonomy and flat connections |
| 6.3 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 6.3 | AlgebraicTopology §2.6 | yes (main) | yes | Local systems |
| 6.3 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz duality |
| 6.3 | ClusterAlgebras §1.1 (range) | yes (main) | yes | Exchange matrices |
| 6.3 | ClusterAlgebras §1.2 (range) | yes (main) | yes | Seeds and their realizations |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | yes (main) | yes | finite-type Liouville manifolds |
| 7.1 | WrappedFukayaCategoriesDictionary §3.1 | yes (main) | yes | Liouville manifolds-with-boundary and Liouville sectors |
| 7.1 | ContactGeometry §4.1 | yes (main) | yes | The symplectization of a contact structure |
| 7.1 | ContactGeometry §4.3 | yes (main) | yes | Liouville fields and collars of contact-type hypersurfaces |
| 7.1 | DGFloer §6.2 | yes (main) | yes | Liouville domains |
| 7.2 | FukayaTheory §2.1 (range) | yes (main) | yes | Universal domains and gluing data |
| 7.2 | FukayaTheory §2.2 (range) | yes (main) | yes | Nonlinear CR section and linearization |
| 7.2 | WrappedFukayaCategoriesDictionary §3.1 | yes (main) | yes | Liouville manifolds-with-boundary and Liouville sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §4.1 | yes (main) | yes | Stopped Liouville manifolds and sectors |
| 7.2 | WrappedFukayaCategoriesDictionary §6.2 | yes (main) | yes | Floer data for stopped sectors |
| 7.2 | HamiltonianFloerOperations §2.2 | yes (main) | yes | Perturbation data and almost complex structures |
| 7.2 | PseudoholomorphicCurveAnalysis §2.2 | yes (main) | yes | Totally real embeddings |
| 7.2 | HeegaardFloer §5.2 | yes (main) | yes | Action, energy, the strip complex and invariance |
| 8.1 | AlgebraicTopology §2.1 | yes (main) | yes | Relative chain quotients |
| 8.1 | AlgebraicTopology §6.4 (range) | yes (main) | yes | Poincaré–Lefschetz duality |
| 8.1 | AlgebraicTopology §6.5 (range) | yes (main) | yes | Linking forms and degree |
| 8.2 | SpinGeometry §3.1 | yes (main) | yes | Clifford algebra bundles |
| 8.2 | SpinGeometry §3.2 (inside §§3.1–3.3) | yes (main) | yes | Hermitian Clifford modules |
| 8.2 | SpinGeometry §3.3 | yes (main) | yes | Compatible connections |
| 8.2 | SpinGeometry §6.1 | yes (main) | yes | Dirac operators and closed domains |
| 8.2 | SmoothBundlesConnections §B3.3 | yes (main) | yes | Induced connections on associated bundles |
| 8.2 | FourManifolds §4.1 | yes (main) | yes | Spinᶜ, Wu and torsion |
| 8.2 | SeibergWittenTheory §1.2 | yes (main) | yes | The spinor bundles |
| 8.2 | SeibergWittenTheory §1.3 (inside §§1.2–1.4) | yes (main) | yes | Spinᶜ connections |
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

Downstream use: `c_EHZ(Ē(a)) = min_j a_j` (Summary; `ehzCapacity_closedEllipsoid`), 7 clauses: `Ē(a)` → §1.1 `closedEllipsoid`; finite `a_j > 0` → hypothesis `ha`; normal cone → ConvexAnalysisAndDuality §3.7, inline in the structure; characteristic → §2.1 `IsGeneralizedClosedCharacteristic` (Mathlib `AbsolutelyContinuousOnInterval`, `HasDerivAt`); action → §2.1 `closedCharacteristicAction` (Mathlib `intervalIntegral`); `c_EHZ` → §2.2 `ehzCapacity`; minimum → Mathlib `iInf`. Stated in Lean; elaborates.

Downstream use: `L(u·x) − L(x) = 2π²([u] ∪ c₁(s))[Y]` (Summary; the functional KLMM26 and KPT26 use), 10 clauses: closed oriented Riemannian `Y` → Mathlib manifolds, SpinGeometry §3.1; `s = (S, ρ)` → §8.2 (SpinGeometry §§3.1–3.2); `B`, `B^t` → §8.2 (SpinGeometry §3.3, SmoothBundlesConnections §B3.3); `D_B` → SpinGeometry §6.1, Tau Ceti `CovariantDerivative.diracOperator`; `F_{B^t}`, `c₁ = [(i/2π)F]` → SeibergWittenTheory §1.4, Convention 8; action of `u` → §8.3 (SmoothBundlesConnections §B4.2); `[u] ∈ H¹(Y; ℤ)` → §8.3 Check; `c₁(s)` → CharacteristicClasses §3.0; evaluation on `[Y]` → AlgebraicTopology §6.4; `L` → §8.4. Not statable at the pins, as the docstring says: Tau Ceti has `planeFieldSpinCStructure : SpinCStructure F E 3` and `determinantLine` in every rank, but spinor bundles (`halfSpinorBundle`, `Orientation.spinorBundle`) only for `Spinᶜ(4)`.

Downstream use: no irreducible trajectory leaves a boundary-stable or reaches a boundary-unstable critical point (Summary), 6 clauses: `Y` connected → §9.1; `B^σ(Y, s)` → §8.5; `V^σ + q^σ` → §9.1 (LM18 Defs. 4.3.1, 4.3.3); boundary-stable/unstable → §9.1 (KMOS07 Def. 4.4); trajectories and `M(𝔞, 𝔟)` → §9.2; irreducible (`r > 0`) → §9.1. Not statable: no Hilbert manifold with boundary `B^σ` at the pins, as the docstring says.

- Source locators checked against the text: about 80 locators in 21 sources (CHLS07, ABE25, AAO14, AAO08, HK19, GR24, GH18, Hut14, EN18 with its errata, Ng03, ENS02, GPS20, KMOS07, LM18, Man03, Man16, KPT26, MSi25, CGHMP, MS12, HKO26), covering every locator of the 15 sampled targets that is not uncertified; one wrong (C01).
- Library declarations opened at the pin: Tau Ceti `IsHZNormalized`, `SmoothTwoForm.IsContractibleHZAdmissible`, `SmoothTwoForm.contractibleHZCapacity` (`Capacity/HoferZehnder.lean`), `contractibleHZCapacity_annulus_eq_top` (`Capacity/Annulus.lean`), `SmoothTwoForm.liouvilleMeasure_smul`, `MeasurableEmbedding.map_liouvilleMeasure` (`Manifold/LiouvilleMeasure.lean`), `SpinCStructure.determinantLine`, `SpinCStructure.halfSpinorBundle` (`SpinStructure/Spinor.lean`), `Orientation.spinorBundle` (`SpinC/Basic.lean`), `planeFieldSpinCStructure`, `CovariantDerivative.diracOperator`, `SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero`, `SymplecticForm.isLiouvilleCompletion_closedBall`, the two front lemmas (`Contact/Standard/Front.lean`); each says what the README says of it.
- Cross-roadmap citations resolved: the 97 *Needs:* citations of the table, all found on main or at the EmbeddedContactHomologyDictionary head (#6433 at ad50762); of the README's 285 citations the repository reader parses, one resolves to no section (R01).
- Automatic checks: all passed at this head; no change outside the folder; `metadata.toml` has `math.SG` and `core = true`, correctly. Dependency check: `depcheck: 89 roadmaps, 368 edges, 0 problem(s)`. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)`; `sections: 0 finding(s) against ce93c2e2eb7a`.
- Elaboration: `lake env lean` on `Suggested.lean` gives the two `sorry` warnings only; `#check @name` of the four definitions agrees with README §§1.1, 2.1–2.2 and no binder is lost; the one-tactic probe (`simp`, `rfl`, `infer_instance`, unfolding `simp`) closes neither theorem.
- Filed text: 25 sections compared (board issue 41461); departures: none. The recorded corrections were checked: the potential on `Λ`, `F_{B₀^t} = 0`, connected `Y`, the merodromy cluster statement as CW Theorem 1.1, `T*[−n, n]`. Lagrangian brane and Floer cochain complex are cited as WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 and §§6.2–6.5, read on main.

Overlap check: read EmbeddedContactHomologyDictionary (#6433 head), BauerFurutaInvariants (#7220 head), SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer and SymplecticGeometry (main). Shared objects and their owners: weighted links, relative classes and `c_τ` in three-manifolds belong to EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1, and §§4.2–4.3 here are the general forms, citing them. Finite-type Liouville manifolds belong to WrappedFukayaCategoriesDictionary §1.1, and §7.1 here is the general notion. Relative Euler numbers of normal bundles belong to SurfacesInFourManifolds §2.4, and §4.1 here is the general form. The `π₁`-sensitive capacity belongs to DGFloer §6.5 and Tau Ceti. BauerFurutaInvariants excludes Seiberg–Witten Floer homotopy types. Nothing else is shared.

Source independence: 14 passages compared with 10 sources (CHLS07 §2.3.1; GR24 §1.2; AAO14 Def. 2.6; HK19 Def. 2.1; KMOS07 Defs. 4.4–4.6, Remark 4.5.1; LM18 §3.2, Def. 4.5.7; Man03 §§5–6; EN18 Def. 3.1; GPS20 §2.2; Hut14 §3.2). None is shared beyond forced definitions. The largest share is KMOS07, 31 of 256 locators. Contents compared with KMOS07 (§§4.1–4.7 against Layers 8–9): independent; the order is forced by the *Needs:* chain 8.3 → 8.4 → 9.1 → 9.2 → 9.3 → 9.4, and §§8.1–8.2 and 10.1–10.3 have no counterpart there.

Research link: Layers 1–3 are the notions in which ABE25 (2025), HKO26 (2026) and MSi25 (2025) state their capacity and staircase theorems; Layers 8–10 are those of KLMM26 (2026) and KPT26 (2026). This rests on the README's references and the filed text's list of papers, read in ABE25 Introduction, HKO26 §1, MSi25 §1.3 and KPT26 §4.1.

Scope: mainstream mathematics — headline facts in KMOS07 (Ann. of Math. 165, 2007, verified in LM18's bibliography) and the classical ellipsoid computation (EH90, Math. Z. 203, 1990, by its DOI); HKO26 (Ann. of Math. 203, 2026), MSi25 and KPT26 (Invent. Math.) by their DOIs; no cited author is the pull request's author.

## Not verifiable

- HZ94 Chapter 3 (admissible Hamiltonians, normalization of `c_HZ`): settled as uncertified, cited by locator, not read.
- EH90 Propositions 4–5, the group property of `Γ` and the conformality of `c_k`: uncertified; the values of Propositions 4–5 are corroborated by GH18 §1.1 (1.3)–(1.4).
- FR78: uncertified; the index convention was checked against GR24 §1.2 only.
- Che02 and KM07 Definition 22.1.3: uncertified, not read.
- ABE25 in its published (Duke) numbering: not read; C01 is measured against arXiv v1, the version the manifest records.
- SymplecticGeometry's open pull request #2696: its head is not among the checkouts given; ownership was checked against SymplecticGeometry on main only.

## Source issues

- **Misprint** in AAO14 at §2.2, printed p. 6: the source says the action is the integral of `λ = p dq` with `dλ = ω_st`, but with `ω_st = Σ dq ∧ dp` that integral is minus `½∫⟨Jγ, γ̇⟩`; it should be `λ = −p dq`, which has `dλ = ω_st`; affects nothing.
- **Misprint** in EN18 at Example 3.5, printed p. 12 of arXiv v5: the source gives the standard Legendrian unknot `tb = 1`; it should be `tb = −1`, as §2.2's formula gives (writhe 0, one right cusp); affects nothing.
- **Misprint** in EN18 at Remark 3.4, printed p. 12 of arXiv v5: the source grades `t_i` by `2 rot(Λ_i)`; it should be `−2 rot(Λ_i)`, as in §3.1; affects nothing; corrected in print at the errata list appended to arXiv v4–v5, p. 60.
- **Misprint** in GR24 at §1.2, printed p. 3: the source writes the pseudo-index with `X ∩ h(S⁺)`, `X` where the invariant set `ξ` is meant; it should be `ξ ∩ h(S⁺)`; affects nothing.
- **Misprint** in GR24 at Theorem 1.2, printed p. 2: the source names the capacity `c^CH_k`, while §1.3 and Definition 1.4 call it `c^GH_k`; it should be `c^GH_k`; affects nothing.
- **Misprint** in HK19 at Definition 2.1, printed p. 6: the source admits constant loops as closed characteristics (`0 ∈ J N_K`), which would make its minimal action `0`; it should require nonconstant loops; affects nothing.

## For the human reviewers

- none
