# Review of HeatKernelsOnCompactLieGroups (pull request #9788 at ae07f89)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every formula, constant and Check that was recomputed agrees with the text (the Casimir normalisations, the Sobolev and summability argument, the Gaussian formula for SU(2) and SO(3) with its signs, the volume constant for SU(2) and SU(3), Weyl's law), the supplier sections state what is used, and the Lean file elaborates with `sorry` as the only warning. There are two small corrections and three format notes, none blocking. Left for a human: the two Osaka J. Math. papers (Urakawa, Sugiura) and the cited books could not be read from a legal copy, so the locators into them, and the comparison of the roadmap's arrangement with Urakawa's paper, are unchecked.

## C01 — Two declarations of `Suggested.lean` ask an implementer for nothing new

`isSelfAdjoint_negLaplacian` (line 372) closes with one library lemma: `negLaplacian` is by definition a diagonal operator with real coefficients, and `exact (stdPeterWeylBasis ℂ G).isSelfAdjoint_diagonalPMap (by ext x; simp)` proves it (elaborated on a copy of the file). `groupHeatKernel_of_finrank_eq_zero` (line 537) is the finite-group Check of §3.4 restated, as its own docstring says.

Neither is false. Would you mark the first as a sanity check of the definition, or replace it by the statement that carries content (`negLaplacian_toLp` together with the two core theorems already does), and keep the second in the README as the Check it is?

## C02 — `existsUnique_isHighestWeight` states less uniqueness than §2.2

§2.2 says the highest weight is the unique weight `λ` such that `λ + α` is not a weight for any positive root, and then that it is dominant and integral. The Lean statement (line 770) is `∃! ℓ, IsHighestWeight P σ ℓ ∧ dominant ∧ integral`: uniqueness only among the `ℓ` that are already known to be dominant and integral. So from a hypothesis `h : IsHighestWeight P σ ℓ`, which is what `IsHighestWeight.casimirEigenvalue_eq`, `IsHighestWeight.dim_eq` and `IsHighestWeight.character_lieExp_mul` take, one cannot conclude that `ℓ` is the vector the theorem produces, nor that it is dominant.

The smallest change: state `∃! ℓ, IsHighestWeight P σ ℓ` and, as a second conjunct or a second theorem, that every `ℓ` with `IsHighestWeight P σ ℓ` is dominant and takes values in `2πℤ` on the unit lattice.

## N01 — Three statements bring the metric of `B` into scope inside the statement

`laplacian_eq_laplaceBeltrami`, `laplacian_comp_quotientMk` and `riemannianVolume_eq` set up the Riemannian structure of `B.metric` with `letI`/`haveI` in the signature, and `laplacian_comp_quotientMk` also quantifies over a proof `hAd` of the `Ad`-invariance of that metric, which is `B.ad_invariant`. A reader who applies them has to reproduce the same local instances term for term. A named definition for the bundle structure of `B` (and for the normal metric of `B` on `G ⧸ K`) would let the three statements be read and applied directly.

## N02 — Docstrings in `Suggested.lean`

About 23 of the 74 theorems have no docstring (for example `casimir_mem_center`, the three translation and inversion laws, `spectrum_negLaplacian`, `groupHeatKernel_nonneg`). The module docstring describes the file as suggested forms for "the main targets of the layers"; it would be clearer to say that it states the headline theorems and that all of them are statable at the pins.

## N03 — Two `*Needs:*` lines name an input in words or leave one out

§2.1 needs "the smoothness of continuous finite-dimensional representations" in words; the pinned Tau Ceti has it as `TauCeti.Lie.contMDiff_of_continuous_monoidHom` (file `TauCeti/Geometry/Lie/AutomaticSmoothness.lean`), which could be named. The proof of §6.5 uses that `p_t` is a class function with `∫ p_t = 1` (§3.2) and that `wρ − ρ` lies in the root lattice (RepresentationTheory/LieGroups §6.5); its `*Needs:*` line lists neither, though §3.2 is reached through §3.3.

## Verified sound

Adversarial table (values computed by the reviewer on each side).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Casimir comparison `C_B = −s⁻¹·casimirElement` | SU(2), `B = −2tr`; zero Lie algebra | κ = 4tr, s = ½; Killing Casimir = 1 on adjoint; `C_B` = −2 = −j(j+1), j = 1; both sides 0 for 𝔤 = 0 | agrees | none |
| 1.2 right invariance needs `Ad(G)` | `U(1)² ⋊ ℤ/2`, form x² + 4y² | operator ∂x² + ¼∂y²: e^{ix} ↦ −1, e^{iy} ↦ −¼ | not invariant, as the Check says | none |
| 1.4 metric quotient | z ↦ z² on U(1) | dφ = 2, B′(1,1) = ¼, Δ′e^{iθ} = −4e^{iθ} = pullback of Δe^{2iθ} | agrees | none |
| 2.2 `c = ‖λ+ρ‖² − ‖ρ‖²` (headline) | SU(2) spin j; U(N) std, det, adjoint; SU(N) fundamental ω_k | (j+½)² − ¼ = j(j+1); N/2, N/2, N; k(N−k)(N+1)/(2N), minimum (N²−1)/(2N) at k = 1 | agrees with Lévy (18) rescaled by N/2 | none |
| 2.3 Sobolev and summability | finite group; U(1); SU(2); words of length 2 | C = \|G\| sharp at 1_{1}; Σ(1+k²)⁻¹ < ∞; terms ~ j⁻⁴; Σ‖X̃_iX̃_jf‖² = ∫f̄Δ²f; S² ≤ CS | agrees | none |
| 2.4 spectrum, gap, Poincaré | U(1), O(2), SU(2), SO(3), trivial group | λ₁ = 1; det has variance 1, gradient 0; 3/4 with mult. 4; 2 with mult. 9; `sInf ∅ = 0` gives 0 ≤ 0 | agrees; junk value harmless | none |
| 2.5 smooth ⇔ rapid decay | û(k) = (1+k²)⁻¹ on U(1) | sum is π cosh(π−θ)/sinh π, derivative jumps at 0 | agrees | none |
| 3.1 convergence | domination exponent | d(1+c)^{(n+\|I\|)/2}c^k e^{−tc} ≤ K d²(1+c)^{−n} | agrees | none |
| 3.2 semigroup, trace | O(2); conventions of matrix coefficients | p_t(1) = 2Σ_k e^{−tk²}; ∫\|p_t\|² = Σd²e^{−2tc} = p_{2t}(1); m is an entry of σ̄ | agrees with Applebaum Thm 5.3(2) | none |
| 3.3 maximum principle, uniqueness | v = u + εt + ε at first zero | 0 ≥ ∂_t v ≥ Δv + ε ≥ ε | contradiction as claimed; partial sum 1 − 2e^{−t} < 0 iff t < log 2 | none |
| 3.4 strict positivity (headline) | O(2), finite G, U(1) at θ = π | 1 − 1 = 0 on reflections; \|G\|·1_{1}; 2(π/t)^{1/2}e^{−π²/(4t)} > 0; limit [G:G°] ≥ 1 | agrees | none |
| 3.5 equilibrium | SU(2); trivial group | p_t(1) − 1 = 4e^{−3t/4} + 9e^{−2t} + …; p_t = 1 | agrees | none |
| 4.2 quotients | SU(2) → SO(3); densities | ½(p(x)+p(−x)) keeps integer j; p′/vol′ = Σ p/vol with vol = \|N\| vol′ | agrees | none |
| 4.3 normal homogeneous spaces | K = 1, K = G, S² | reduces to §1.3; ∫p_t = 1; S³(2) → S²(1), eigenvalues l(l+1), mult. 2l+1 | agrees | none |
| 5.1 positivity improving | 2×2 matrix (2,1;1,2); identity; μ = 0 | top eigenvector (1,1); identity not improving; no eigenvalue when L² = 0 | agrees; nonnegativity of A not needed for the equality step | none |
| 5.2 ground state (headline) | V = 0; O(2) with V = v·1_{SO(2)}; trivial group; non-measurable V | E₀ = 0, ψ = 1; min(0, v) simple, supported on one component; H = V(1); `IsMultiplicationBy` at f = 1 forces a.e. measurability and boundedness | agrees | none |
| 5.3 gauge invariance | one vertex one edge; two vertices one edge; one plaquette SU(2) | conjugation, (a/2)c_σ; transitive; Σ_eΔ_e = 4Δ on class functions of the holonomy | agrees | none |
| 6.1 tori | U(1), t = 1 | Σe^{−k²} = 1.77264; √π(1 + 2e^{−π²}) = 1.77264 | agrees | none |
| 6.2 Weyl character formula | SU(2); U(2), λ = (1,0) | 2i sin(θ/2)χ_j = e^{i(j+½)θ} − c.c.; product = e^{i(3x₁−x₂)/2} − e^{i(3x₂−x₁)/2} | agrees | none |
| 6.3 radial part | SU(2), F = 2cos(θ/2) | (∂² + ¼)(2 sin(θ/2)F) = 2 sin(θ/2)(F″ + cot(θ/2)F′); value −¾F | agrees | none |
| 6.4 Gaussian formula (headline) | SU(2); SO(3); torus; trivial group; r = m = 1 Fourier integral | Poisson gives 2√π t^{−3/2}Σ(θ+4πk)e^{−(θ+4πk)²/4t} = (4πt)^{−3/2}·16π²·Σ; SO(3): √π t^{−3/2}Σ(−1)^k…, = (4πt)^{−3/2}·8π²; (4πt)^{1/2}(−2itμ)e^{−tμ²} | agrees, signs included; matches Choi–Takhtajan (4.34) after t = β/2 and division by vol | none |
| 6.5 volume | SU(2), SO(3), SU(3) | 2π·4π·2 = 16π²; 8π²; covol 8√3π², (2π)³·8√3π²·4 = 256√3π⁵ = 16 × 16√3π⁵ (Macdonald for −tr) | agrees | none |
| 6.6 Weyl's law (headline) | U(1), SU(2), finite G | 2√R both sides; (8/3)R^{3/2} both sides; \|G\| both sides, Karamata with ρ = 0 allowed by the supplier | agrees | none |
| `PositiveRoots` determines a positive system | repeated root, zero root, sign of α | J² = −1 and orthogonality force one 2-plane per ±α; `exists_pos` excludes 0 and fixes signs | sound | none |
| C01 `isSelfAdjoint_negLaplacian` | one-tactic probe | closes with `HilbertBasis.isSelfAdjoint_diagonalPMap`; `casimirEigenvalue_congr` does not close by `simp` | padding | C01 |
| C02 `existsUnique_isHighestWeight` | read against §2.2 | Lean uniqueness is inside the conjunction with dominance and integrality | weaker than prose | C02 |

Supplier citations.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RepresentationTheory/LieGroups §2.2 | yes | yes | closed subgroups are Lie subgroups, for G° |
| 1.1 | RepresentationTheory/LieGroups §5A.1 | yes | yes | 𝔤 = 𝔷 ⊕ [𝔤, 𝔤], Killing form negative definite on the derived algebra |
| 1.4 | RepresentationTheory/LieGroups §2.2 | yes | yes | |
| 2.2 | RepresentationTheory/CompactGroupsPartII §§6.2, 6.5, 6.6, 6.7 | yes | yes | ℓ_χ, dominance and integrality, classification, restriction to T |
| 2.7 | SpecialFunctionsSU2MatrixElements §4.3 | yes | yes | fields along exp of iσ/2, eigenvalue −j(j+1), same normalisation as `B = −2tr` |
| 3.2 | RepresentationTheory/CompactGroupsPartII §0.2 | yes | yes | Hilbert–Schmidt energy of a continuous kernel |
| 6.1 | RepresentationTheory/CompactGroupsPartII §6.2 | yes | yes | |
| 6.2 | RepresentationTheory/CompactGroupsPartII §§6.5, 6.6, 6.7 | yes | yes | |
| 6.2 | RepresentationTheory/LieGroups §§6.5, 6.7 | yes | yes | real roots; N(T)/T is the Weyl group of the root pairing |
| 6.4 | RepresentationTheory/CompactGroupsPartII §§6.2, 6.5, 6.6 | yes | yes | |
| 6.5 | RepresentationTheory/LieGroups §§6.6, 6.7 | yes | yes | representatives of reflections |
| 6.6 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes | yes | Karamata with ρ ≥ 0, constant L |

- Source locators checked against the text: 5 (Applebaum Theorem 5.3, p. 17 of arXiv:1006.4711; Choi–Takhtajan (4.34), (4.35), p. 21; Keller–Lenz–Vogt–Wojciechowski §2, p. 4 of arXiv:1101.0373; Lévy (18), p. 20; Huebschmann–Rudolph–Schmidt, the statement only, in arXiv:hep-th/0702017v3 §3).
- Library declarations opened at the pin: `TauCeti.IsRootPlane`, `TauCeti.IsRootPlaneDecomposition`, `TauCeti.casimirElement`, `TauCeti.Lie.exists_isSymm_bilinForm_Ad_invariant`, `TauCeti.convolutionOperator`, `HilbertBasis.diagonalPMap`, `HilbertBasis.isSelfAdjoint_diagonalPMap`, `HilbertBasis.spectrum_diagonalPMap`, `HilbertBasis.hasCompactResolvent_diagonalPMap_iff`, `Subgroup.weylAdjointRepresentation`, `TauCeti.Lie.periodLatticeOfSubgroup`, `TauCeti.Lie.contMDiff_of_continuous_monoidHom`; every other library name of the README occurs at the pins.
- Cross-roadmap citations resolved on main: 12 rows above, and the sections named in the scope (AutomorphicFormsOnReductiveGroups §2.14, RiemannianGeometry R5c, RepresentationTheory/LieGroups §§6.8, 6.9, SpecialFunctionsSU2MatrixElements §§1.1, 2.1–2.3, 4.1, 4.3, 6.2).
- Automatic checks: the targeted build passes; the dependency check reports `depcheck: 157 roadmaps, 1025 edges, 0 problem(s)`; the section check reports `sections: 0 finding(s)`; no supplier gap; nothing changes outside the folder; `metadata.toml` has `core = true`.
- Elaboration: a probe file importing the module elaborated in 73 s; the signatures of all 104 declarations were compared with the README, and the binders reported as dropped belong to definitions that do not use them (theorems keep `[CompactSpace G]`).
- Downstream use: positivity and semigroup law of `p_t` for two-dimensional Yang–Mills, 4 clauses: kernel → §3.1 `groupHeatKernel`; `p_s ∗ p_t = p_{s+t}` → §3.2 `groupHeatKernel_add`; `p_t ≥ 0` → §3.3 `groupHeatKernel_nonneg`; class function → §3.2 `groupHeatKernel_conj`.
- Downstream use: ground state of the lattice Hamiltonian of §5.3, 5 clauses: Lie group `G^E` → Tau Ceti `Pi.lieGroup`; power form and `Σ_e Δ_e` → §1.4 `IsPowerForm`, `laplacian_pi`; self-adjointness and compact resolvent → §5.2 `isSelfAdjoint_schrodinger`; simple positive smooth ground state → §5.2 `exists_smooth_groundState`; gauge invariance → §§2.6, 5.2 (prose).
- Downstream use: Gaussian formula and Weyl's law, 4 clauses: positive system and `ρ` → `PositiveRoots`; unit lattice → `unitLattice`; volume → `AdInvariantInner.volume`, §6.5; Tauberian step → InfinitelyDivisibleLawsAndTriangularArrays §6.4.
- Filed text: none found.
- Overlap check: read RepresentationTheory/CompactGroups, SchrodingerOperatorsAndSpectralTypes, RepresentationTheory/LieGroups, SpecialFunctionsSU2MatrixElements, and also AutomorphicFormsOnReductiveGroups §2.14, RiemannianGeometry R5c and MarkovDiffusionOperators. Shared objects: the sharp summability `Σ d_σ²(1+c_σ)^{−r}`, r > n/2, and `d_σ ≤ C(1+c_σ)^{m/2}`, owner AutomorphicFormsOnReductiveGroups §2.14 (§2.3 here keeps the weaker exponent n and says so); the Haar normalisation of the Riemannian volume and Weyl integration, owner RepresentationTheory/LieGroups §§6.8, 6.9; the simple first eigenvalue for smooth potentials on closed manifolds, owner RiemannianGeometry R5c (§5.2 here is the bounded measurable case on groups); the Euler-angle operators, owner SpecialFunctionsSU2MatrixElements §4.3. The Casimir scalar `c_σ`, its comparison with the Laplace–Beltrami operator, positivity improving operators and the heat kernel of a compact group have no other owner on main or in an open pull request.

Source independence: 7 passages compared with 5 sources, none shared; largest share Urakawa, 5 of 18 locators; contents compared with Urakawa: not possible, its text could not be read.

Research link: the Gaussian formula of §6.4 is the Eskin formula as Choi–Takhtajan (2021, (4.34)) state it and Urakawa (1975) proves it for simply connected groups; the kernel and its Casimir expansion are what Lévy (2019, (17)–(18)) uses for two-dimensional Yang–Mills; Applebaum (2011, Thm 5.3) gives the trace identity. Rests on the sources read.

Scope: mainstream mathematics — Applebaum, Ann. Probab. 39 (2011); Keller–Lenz–Vogt–Wojciechowski, J. reine angew. Math. 708 (2015); Huebschmann–Rudolph–Schmidt, Comm. Math. Phys. 286 (2009), all three verified through Crossref; Urakawa, Osaka J. Math. 12 (1975), Hall (Springer 2015), Knapp (Birkhäuser 2002), Liao (CUP 2004) as the README gives them. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Urakawa, Osaka J. Math. 12 (1975): Theorems 1–3, Lemma 2, pp. 288–290 (§§3.3, 6.3, 6.4, 6.5). Project Euclid answered with a block page and no other legal copy was found.
- Sugiura, Osaka J. Math. 8 (1971): Lemma 1.1, Theorem 3 (§§2.2, 2.5). Same.
- Knapp, Theorem 5.113, p. 338 (§6.2); Liao, Propositions 2.5–2.7, pp. 48–50 (§§1.3, 4.3); Hall, Propositions 10.5, 10.6 (§§1.1, 2.2); Duistermaat–Kolk (3.14.13), p. 192 (§6.5): books with no legal open copy.
- Huebschmann–Rudolph–Schmidt, printed page 473 (§2.4): the statement was read in the arXiv version, whose pagination is not the journal's.

Automatic checks set aside as false positives: the scan for TeX-only subscripts and superscripts reported 26 places, all of which stand inside code spans that continue over a line end (for example the spans closing on lines 175, 342, 366, 562 and 945), so nothing is outside a code span.

## Source issues

- none

## For the human reviewers

- Not tested: Urakawa's paper carries the largest share of the locators (5 of 18) and could not be read, so neither the wording nor the arrangement of the roadmap was compared with it.
- Licence: Choi–Takhtajan (arXiv:2112.07942) and Lévy (arXiv:1912.06246) are cited as arXiv preprints; each carries one comparison locator, and no headline rests on them alone.
