<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44741#issuecomment-8037706054 -->
Red team round 1 pass b (claude) of 3195b49

Verdict: needs_changes

**Source independence:** 13 passages compared with 12 sources, none shared beyond formulas; largest share CKLW18, 29 of 147 locators; contents compared with CKLW18 (its §§3–6 against Layers 4–5): independent.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in Lieb–Solovej, Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and Downstream consumers, and the arXiv texts read.

**Scope:** mainstream mathematics — mathematical physics with theorems: Publ. Math. IHÉS 140 (2024), Invent. Math. 237, 244, 246, Duke Math. J. 173, 175, Comm. Math. Phys. 219, 350, 404, Mem. AMS 254, as the README and the filed DOIs give them; arXiv texts opened, publisher pages not.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The pinned Tau Ceti has the spatial tensor product of von Neumann algebras, which the module docstring and the Conventions say neither library has

   A reader of `Suggested.lean` is told that the tensor-product headline of Layer 4 cannot be stated
   because, among other things, there is "no spatial tensor product of von Neumann algebras" and "no
   conditional expectation onto a von Neumann subalgebra" (module docstring, lines 36–39), and the
   last sentence of the Conventions bullet "Formal statements" of the README (lines 116–119) repeats it
   ("neither pinned library has these"). At the pin, `TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`
   defines `VonNeumannAlgebra.spatialTensor` and proves `IsFactor.spatialTensor`,
   `commutant_spatialTensor_top_right` and the slice and associativity laws;
   `TauCeti/Analysis/CStarAlgebra/ConditionalExpectation/Basic.lean` has the structure
   `TauCeti.CStarConditionalExpectation` (a unital positive bimodule map onto a unital inclusion); and
   the topological group of diffeomorphisms of a compact manifold is at the pin too
   (`Diffeomorph.isTopologicalGroup`, which GeometricTopology §3.1 names), so "no topological group
   `Diff₊(S¹)`" overstates as well. An implementer would rebuild what exists, and the supplier
   contract "From Tau Ceti" omits the declaration that 4.3 is built on. The headline itself stays not
   statable, for the reasons that are true: no positive-energy projective representation of the
   orientation-preserving diffeomorphisms of the circle, no type I factor predicate, no inverse
   operator-valued weight and hence no index of an expectation. Smallest repair: in both places name
   only those missing carriers; add `VonNeumannAlgebra.spatialTensor` (with its file) to "From Tau
   Ceti" and name it in 4.3 where `⊗̄` is introduced.

2. **F02** (P2) In the addition QuantumFoundations §8.5 the total momentum is defined on a domain on which `dΓ(P_j)` is not defined

   The unit `additions/total-momentum.md` defines `P_tot,j` as "the closure of `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)`
   on the algebraic tensor product of the Schwartz core and the finite-particle vectors". In
   QuantumFoundations the finite-particle vectors are `D_fin`, all vectors with finitely many nonzero
   components (§6.4), and `dΓ(A)` has the domain `{ψ : ψ_n ∈ D(A_n), Σ‖A_nψ_n‖² < ∞}` (§6.3). A
   one-particle vector `g ∈ L²(ℝ^d) ∖ H¹(ℝ^d)` is in `D_fin` and not in `D(dΓ(P_j))`, where `dΓ(P_j)`
   acts as `P_j`; so the operator whose closure is taken is not defined on the stated domain. The
   conjugation computation later in the unit ("on the core") has the same domain. Smallest repair:
   replace "the finite-particle vectors" by the core of `dΓ(P_j)` that §6.3 provides, the finitely
   supported vectors with `ψ_n` in the span of products of Schwartz functions (`K_n` for `D_e` the
   Schwartz core); on it the instance above is excluded and every later step of the unit reads as
   written.

3. **F03** (P2) The proof plan of 3.2 applies the Clark–Ocone formula to `αI_T` without the hypothesis `I_T ∈ 𝔻¹,²` that the cited section requires

   The exponential integrability of 3.2 is the one analytic theorem the roadmap proves, and its route
   (README lines 487–496) begins by writing `A = αI_T = E A + ∫ρ·dB` by WienerChaosAndMalliavinCalculus
   §7.4. That section, as the package writes it, is stated for `F ∈ 𝔻¹,²`; the route neither proves
   nor lists `I_T ∈ 𝔻¹,²`, and the formal derivative `D_rI_T = 2∫∫_(s<r<t)e^(−(t−s))∇|·|⁻¹(B_t − B_s)dsdt`
   has an integrand of size `|B_t − B_s|⁻²`, whose square is not integrable (`E|B_t − B_s|⁻⁴ = ∞` in
   `ℝ³`), so membership is not a matter of differentiating under the integral. The source does not
   supply the step either: Bley–Thomas reduce to bounded nonincreasing `f` and say only that one can
   check that the action is in `L²` (BleyThomas17 lines 951–954), with their own form of the formula.
   The membership does hold: for two pairs `s < r < t`, `s′ < r < t′`, with `a, b, c` the lengths of
   the three independent pieces of the two intervals, `E[|B_t − B_s|⁻²|B_(t′) − B_(s′)|⁻²]` is at
   most a constant over the product of the two largest of `a, b, c` in the staggered case and
   `min(1/(b(a + c)), b^(−3/2)(a + c)^(−1/2))` in the nested case, and both are integrable over the
   pairs containing `r`, uniformly in `r`. Smallest repair: add to the route the step "`I_T ∈ 𝔻¹,²`:
   for the kernels `(|x|² + ε²)^(−1/2)` the functionals `I_T^ε` are in `𝔻¹,²` with
   `sup_ε E∫₀ᵀ|D_rI_T^ε|²dr < ∞` by the bound above, `I_T^ε → I_T` in `L²`, and `D` is closed
   (WienerChaosAndMalliavinCalculus §4.2)", and add that section to the `*Needs:*` line of 3.2.

**Summary.** Three findings (all P2), four small corrections, four format notes. The mathematics of
the stated results was recomputed and stands; the findings are a false statement of what the pinned
library lacks, an operator defined outside its domain in one supplier addition, and a hypothesis of
the Clark–Ocone formula that the one proof plan of the roadmap uses without establishing it.

Source independence: 13 passages compared with 12 sources, none shared beyond formulas; largest share CKLW18, 29 of 147 locators; contents compared with CKLW18 (its §§3–6 against Layers 4–5): independent.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the quartic lower bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in Lieb–Solovej, Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and Downstream consumers, and the arXiv texts read.

Scope: mainstream mathematics — mathematical physics with theorems: Publ. Math. IHÉS 140 (2024), Invent. Math. 237, 244, 246, Duke Math. J. 173, 175, Comm. Math. Phys. 219, 350, 404, Mem. AMS 254, as the README and the filed DOIs give them; arXiv texts opened, publisher pages not.

## C01 — Five `*Needs:*` lines cite the sections the package adds by layer and description, while the text cites them by id

The `*Needs:*` lines of 2.1, 2.2, 2.3, 3.2 and 4.5 read "QuantumFoundations Layer 8 (its section
on …, which this roadmap adds)" and the like, whereas the body of the same sections, the
Dependencies paragraphs, Scope and ownership and the supplier contracts cite QuantumFoundations
§§8.5 and 8.6, WienerChaosAndMalliavinCalculus §7.4 and Subfactors §2.7. A consumer who cites 2.3
alone cannot tell from its `*Needs:*` line which section is meant, and "which this roadmap adds"
describes the change, not the mathematics. Cite the ids in the `*Needs:*` lines as everywhere else.

## C02 — The tensor product and the statistical dimension of 4.6 are defined through localised endomorphisms, which the trivial net does not have beyond dimension one

4.6 defines `d(π)` and the tensor product for representations localised in `I₀`, which requires
`H_π = H₀`; this covers every representation only when the local algebras are type III factors
(recorded there). For the trivial net `H₀ = ℂ`, so a representation on `ℂ²` has no localised
form, and the definitions give it neither a dimension nor a tensor product, although the third
Check assigns it the Hilbert tensor product and dimension `2`. The Check is right for the Connes
fusion description that the text calls equivalent. One sentence would settle it: the endomorphism
description is for nets of type III factors, that is for every conformal net but the trivial one
by the recorded dichotomy of 4.2, and for the trivial net the tensor product and the dimension are
those of Hilbert spaces (Connes fusion over `ℂ`).

## C03 — The irreducibility of the two-interval inclusions, which 4.10 takes as a recorded result, follows in two lines from statements the roadmap already has

The headline on tensor products is said to rest on two recorded results; one of them, Proposition
5 (b) of Kawahigashi–Longo–Müger, is proved there as "immediate" from their Proposition 1 (KLM01
lines 211–221 and 306): the inclusion at `E` is irreducible exactly when `A(E) ∨ A(E′) = B(H₀)`
(the README states this equivalence in the last Check of 4.10), and strong additivity applied at
the four boundary points makes `A(E) ∨ A(E′)` contain every `A(I)`, hence equal to `⋁_I A(I) =
B(H₀)` (the last Check of 4.4). The roadmap would be stronger with this as a statement proved in
4.9; the headline would then rest on one recorded result, that `A ⊗ B` is a conformal net.

## C04 — The minimal index is attributed to a section of Kawahigashi that defines the index of an expectation only

In 4.5 (line 721) the infimum `[M : N]_min` is cited to "Kawahigashi, §2.4, for factors of type
III". That section recalls Kosaki's extension of the index to an expectation between arbitrary
factors (Kawahigashi15 line 379); the words "minimal index" occur in that text only in its
bibliography. The infimum over expectations is in Kawahigashi–Longo–Müger, §2 (KLM01 line 228),
which the same paragraph already cites for the name. Cite Kawahigashi §2.4 for the index of an
expectation and Kawahigashi–Longo–Müger §2 for the infimum.

## N01 — Two citations in a form the tools can misread

"the real case being §7.3 there" (Scope and ownership, line 1292) is a shorthand for
WienerChaosAndMalliavinCalculus §7.3 in a roadmap that has a section 7.3 of its own; and
`UnboundedOperators` is the roadmap `OperatorTheory/UnboundedOperators`, written with its prefix
in the filed text and as `RepresentationTheory/CompactGroups` is here.

## N02 — "Theorem 3.4, which applies because `e^(2πiL₀) = 1`" (5.3, line 988)

The theorem integrates every positive-energy representation to the universal cover; integrality of
the spectrum of `L₀` is why the result factors through `Diff₊(S¹)`. "which gives a representation
of `Diff₊(S¹)` because …" says it.

## N03 — "transparent in the sense of BraidedFusionAndModularData §0.1" (4.6, third Check)

That section defines centralisers for fusion subcategories of a braided fusion category; the
category of separable Hilbert spaces is not one. "its braiding is symmetric" says what is meant.

## N04 — Two references without their published venue

`LiebSolovej16` and `BCHS21` are listed by arXiv number only; if published, the journal belongs
beside it, as for the other entries.

## Declarations of `Suggested.lean`

| declaration | context | README | instances computed | result |
|---|---|---|---|---|
| `kineticEnergy` | none | 1.1 | Mathlib `𝓕` has kernel `e^(−2πi⟨x,ξ⟩)`, so `‖∇ψ‖² = ∫(2π‖ξ‖)²‖𝓕ψ‖²`; agrees with SchrodingerOperatorsAndSpectralTypes §4.2's `4π²∫‖ξ‖²` | sound |
| `coulombEnergy` | none | 1.1 | diagonal `x = y`: `c/0 = ⊤` on a null set, `0/0 = 0`; Gaussian: `√(2/π)` | sound |
| `pekarEnergy` | none | 1.1 | `toReal` harmless: `D ≤ 2‖∇ψ‖ < ∞` on the index set | sound |
| `pekarEnergy_scaling` | `0 < α` | 1.1 | `𝒫_α(ψ_λ) = λ²K − αλD`, `λ = α`: `α²𝒫_1`; `t² − 2αt ≥ −α²`; Gaussian trial `−1/(3π)` in `[−1, 0)`; product in `EReal` of a positive real and a finite value | true |
| `retardedCoulomb` | none | 3.1 | `t = s`: `1/0 = ⊤` on a null set; both time orders | sound |
| `integrable_exp_retardedCoulomb` | `IsBrownian W P`, `0 ≤ α`, `0 < T` | 3.2 | `α = 0`: integrand `1`; `IsBrownian` gives a probability measure and a.s. continuous paths, so the functional is a.e. a Borel function of the path; `E I_T ≤ 2√2T` | true (Bley–Thomas Theorem 2.2, `f = 2αe^(−r)`, `θ = 1`, `d = 3`) |
| `symmetricTensors` | none | 6.1 | `M = 0`: all of `ℂ`; `N = M = 2`: dimension `3` | sound |
| `coherentVector` | `NeZero N` | 6.1 | norm `(Σ_i|R_(i1)|²)^M = 1`; `M = 0`: `1` | sound |
| `husimi` | `NeZero N` | 6.2 | qubit: `|R₁₁|²` | sound |
| `integral_husimi` | probability, left-invariant, Borel | 6.2 | `M = 0`: `1 = 1/C(N−1,0)`; `N = 1`: `1 = 1/C(M,M)`; qubit: `1/2`; `N + M − 1` has no truncated subtraction for `N ≥ 1` | true |
| `grassmannGen`, `grassmannDeriv` | `RCLike K` | 7.1, 7.3 | `∂_ξ(ξη) = η`, `∂_ξ(ηξ) = −η` from `contractLeft d (ι m * x) = d m • x − ι m * contractLeft d x` | sound |
| `berezin` | finite linear order | 7.3 | reversed product applies `∂_(i₁)` first: `θ₁⋯θ_m ↦ 1`; empty `ι`: `1` | sound |
| `berezin_exp_gaussian` | finite linear order `X` | 7.3 | one site: `A₁₁`; two sites: `A₁₁A₂₂ − A₁₂A₂₁` since `ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`; `X` empty: `1 = det` | true |
| `berezin_exp_pfaffian` | `Aᵀ = −A` | 7.3 | two generators: `A₁₂`; four: `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃`; odd card: both `0` (`Matrix.pfaffian_eq_zero_of_odd_card`); empty: `1` (`pfaffian_of_isEmpty`) | true |

No declaration is padding: each definition is used by a stated headline, and no theorem follows by
one tactic or one library lemma (no Berezin integral, Husimi function or Pekar energy at the pins).
Headlines: Pekar scaling, exponential integrability, the Husimi integral and the two Gaussian
Berezin integrals are stated; the zero-coupling fibre energies with the mass relations and the
tensor-product stability of complete rationality are named as not statable (the symmetric Fock
space and the index are absent; see R01 for the reasons given).

## Adversarial pass: README statements

| statement | instances tried | values | result |
|---|---|---|---|
| `v∗v = abs(x)⁻¹`, `F₁v = (√2π abs(p))⁻¹`, `‖v^Λ‖² = 2Λ/π` (Conventions) | Riesz constants `n = 3` | `(2π²)²/(4π) = π³`; `π^(−3/2)(2π)^(−3/2)·2π² = 1/(√2π)`; `4πΛ/(2π²)` | true; agrees with Seiringer (1.9), Dybalski–Spohn `g` |
| completing the square, scaling, bounds (1.1) | Gaussian `ψ` | `K = 3/2`, `D = √(2/π)`, minimum `−1/(3π)`; kernel of `(−Δ)^(−1/2)` gives `(4π)⁻¹`, `16π²` | true |
| scaling of minimising pairs (1.2) | `φ_α = α^(5/2)φ(α·)` | `‖φ_α‖² = α²‖φ‖²`, `‖∇φ_α‖² = α⁴‖∇φ‖²`; wrong power `α²φ(α·)`: `α`, `α³` | true |
| dilation law (2.1) | `λ = α`, `λ = 1/√2` | `(1,1,√α) ↦ (α², 1, α)` = `α²h_α`; `↦ (1/2, 1, √(α/√2))`; `v^Λ(u/λ) = λ²v^(Λ/λ)(u)` | true |
| classical replacement (2.1) | coherent vector | `a_α(f)Ω_φ = ⟨f, φ⟩Ω_φ`, `α⁻²⟨N⟩ = ‖φ‖²` | true |
| fibre energy at zero coupling (2.2) | `n = 0, 1` phonons | `κ abs(p)²`, infimum `ν` | `min(κ abs(p)², ν)` true |
| mass relations (2.3) | zero coupling | `1/2 = ½·1`; `E^std(p) = α²E_α(p/α)`, `E^std_α(p) = E^F_(α/√2)(√2p)` | true |
| `m_LP` Checks (2.4) | field of `ψ` | `‖∇(v∗ρ)‖² = 4π‖ρ‖²`; `(8πα/3)‖ψ‖₄⁴`; `v∗ = 2√π(−Δ)^(−1/2)` | true |
| `E I_T ≤ 2√2T`, Lipschitz paths (3.1) | `B_t = vt` | integrand `≥ e^(−T)/(L abs(t−s))` | true |
| Hölder step (3.2) | exponents `p`, `p/(p−1)` | `(p/2)·p/(p−1) = p²/(2(p−1))` | true (Bley–Thomas (4.2)) |
| pairing of forms and tilts (3.4) | Dybalski–Spohn (2.5), (2.7) | weight `exp((α/2)∫∫) = exp(α∫∫_(s<t))`; Sellke's `P̂_(α,T) = Q_(2α,T)` | true |
| index conventions (4.5) | `ℂ ⊂ M_n`, `h = diag(1/5, 4/5)` | `Tr(h⁻¹) = 25/4`; Pimsner–Popa constant `1/n`; corner inclusion `1/(t(1−t))`, minimal `4` | true |
| tensor net (4.3, 4.7, 4.8, 4.10) | trivial `B`; direct sum `A ⊕ A` | relative commutant of the tensor inclusion is the tensor of the two; invariant vectors of `A ⊕ A` two-dimensional | true |
| unitary Virasoro Checks (5.1, 5.2) | `c < 0`; vacuum mode | `[L₂, L₋₂] = 4L₀ + c/2`; `Ω_n = δ_(n,0)` | true |
| coherent states, Husimi, Wehrl (6.1–6.3) | qubit; `M = 0`; maximally mixed | `1/2`; `u ≡ 1`; Wehrl entropy `2·(1/4) = 1/2` | true |
| Grassmann Checks (7.1–7.3) | one and two sites | `(ξ₁ξ₂ + ξ₃ξ₄)² = 2ξ₁ξ₂ξ₃ξ₄`; `(1 − ξη)² = 1 − 2ξη`; `∫ηξ = −1` | true |
| addition QF §8.5 | conjugation sign | `e^(ix·P_f)(−i∇)e^(−ix·P_f) = −i∇ − P_f`; opposite sign gives `p + 2P_f` | true (domain: R02) |
| addition QF §8.6 | `‖p‖`, `‖p‖⁴`, `‖p‖ + ‖p‖²`, `‖p‖²(2 + sin(1/‖p‖))` | `0`, `∞`, `0`, quotient in `[1/6, 1/2]` | true |
| addition WCMC §7.4 | `F = ‖B_T‖²`; `u_t = B²_(t/2)e₁` | `dT + 2Σ∫B^j dB^j`; `T²/4` both sides | true |
| addition Subfactors §2.7 | `h₁ = diag(1/5, 4/5)`, `h₂ = 1/2` | `(25/4)·4 = 25`, sum would be `41/4` | true |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | §2.1 bottom of the spectrum, §4.2 form domain `H¹` |
| 1.1 | PDE Layer 1 | yes | yes | Sobolev spaces and embeddings |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | its Check is `π³/abs(x)` at `n = 3`, `α = β = 1` |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | exterior Hardy bound, diamagnetic inequality, `d ≥ 3` |
| 2.1 | QuantumFoundations §§6.3 and 6.4 | yes | yes | same conjugate-linearity witness |
| 2.1, 2.2 | QuantumFoundations Layer 8 (addition 8.5) | unit in the package | yes | R02, C01 |
| 2.1 | UnboundedOperators §4.7 | yes (`OperatorTheory/UnboundedOperators`) | yes | N01 |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich with lower bound |
| 2.1 | VonNeumannAlgebras Layer 2 | yes | yes | Hilbert tensor products |
| 2.2 | QuantumFoundations §8.1 | yes | yes | `F₁` fixes `e^(−abs(x)²/2)` |
| 2.2 | UnboundedOperators §2.5 | yes | yes | joint spectral measure |
| 2.3 | QuantumFoundations Layer 8 (addition 8.6) | unit in the package | yes | C01 |
| 2.4 | PDE Layer 1 | yes | yes | |
| 3.1, 3.2, 3.4 | StochasticCalculus §1.2 | yes | yes | laws on `C₀([0,T],V)` |
| 3.2 | StochasticCalculus §§1.4 and 5.4 | yes | yes | orthogonal invariance; supermartingale bound |
| 3.2 | WienerChaosAndMalliavinCalculus Layer 7 (addition 7.4) | unit in the package | hypothesis `F ∈ 𝔻¹,²` not covered | R03, C01 |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff(M)` for compact `M` |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)` |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | |
| 4.2, 4.4 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | |
| 4.3 | VonNeumannAlgebras Layer 2 and §11.3 | yes | yes | `commutant_spatialTensor` |
| 4.5 | Subfactors §2.5 | yes | yes | stated without factor or trace hypothesis |
| 4.5 | Subfactors Layer 2 (addition 2.7) | unit in the package | yes | C01 |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes | yes | |
| 4.6 | Subfactors Layer 1, §§2.4 and 2.5 | yes | yes | |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | comparison |
| 4.6, 4.10 | BraidedFusionAndModularData §§0.1 and 1.2 | yes | §1.2 yes; §0.1 for fusion categories only | N03 |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | |
| 4.7 | VonNeumannAlgebras Layers 2 and 3 | yes | yes | |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | |
| 5.2, 5.3 | UnboundedOperators §5.1 | yes | yes | |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | |
| 6.1 | QuantumFoundations §6.2 | yes | yes | |
| 6.1 | CompactGroups §§0.1 and 2.3 | yes (`RepresentationTheory/CompactGroups`) | yes | §0.1 the Haar probability measure; §2.3 Schur's lemma for continuous intertwiners |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n + k, n)` |
| 6.2 | QuantumFoundations §3.3 | yes | yes | |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | yes, at the head of the open pull request that adds it | yes | Husimi Example cites its 3.3 with `g = f` |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | comparison |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | |
| add. 8.5 | QuantumFoundations §§6.1, 6.3, 8.1, 8.3; UnboundedOperators §§2.3, 2.5; VonNeumannAlgebras Layer 2, §11.3 | yes | yes | §8.3's multiplier lemma |
| add. 8.6 | QuantumFoundations §8.2; UnboundedOperators §2.5 | yes | yes | |
| add. 7.4 | WCMC §§1.2, 4.2, 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4, 6.4 | yes | yes | |
| add. 2.7 | Subfactors 2.5; VonNeumannAlgebras §§11.2–11.4 | yes | yes | |

The four additions take the next free id of their layer on main (8.5, 8.6 after 8.4; 7.4 after 7.3;
2.7 after 2.6), in the form of the layer's last unit; none is stated already on main, in an open
roadmap, or in the pinned libraries.

Dependency check:

    depcheck: 118 roadmaps, 537 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)
    sections: 0 finding(s) against 2bf5eb40ef51 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 15 of 15, each against its README statement and the elaborated signatures;
  no binder lost, no `set_option`, no `lemma`, no sorry'd data, no padding.
- README targets read: all 29 sections of Layers 1–7, the Conventions, the four additions (whole
  files, every line).
- Locators verified in the texts: about 60, in 12 sources (Sellke (1.1)–(1.3); Brooks–Seiringer I (1.1), (1.2); II the
  definition of `m`, (1.1); Brooks (1.2), (1.5), (1.6), (1.9), (1.14), Theorem 1.1; Seiringer
  (1.8), (1.9), (1.11)–(1.13), §§1.3–1.4; Dybalski–Spohn (1.1), (1.5)–(1.8), (2.5)–(2.7);
  Bley–Thomas Theorem 2.2, Lemma 4.1, Lemma 4.2; CKLW Proposition 3.2, Theorem 3.4, (36)–(38),
  (42)–(44), (86), (100), (105)–(111), (114), Corollary 6.2, Definition 6.7, Theorem 6.8; KLM §2,
  Proposition 5, Definition 8, Theorem 33, Corollary 37; Gui §2.1 (a)–(e), (1)–(4), (2.1)–(2.4);
  Nicola–Riccardi–Tilli (2.2), (2.3), Theorem 1.1; BCHS (2.4), (2.5); BBS Exercise 11.3.3).
- Checks tested: the 103 Check bullets of the README and the 12 of the additions were read, and every one that carries a value was recomputed (the table above); none false, none vacuous.
- Sibling citations checked: 46 rows above, against main and the one open head.
- Pinned declarations opened: `TauCeti.Probability.IsBrownian`, `Matrix.pfaffian` with its odd and
  empty cases, `SymmetricPower.finrank_eq_choose`, `TauCeti.SU2.isIrreducible_symPower`,
  `MeasureTheory.Lp.fourierTransformₗᵢ`, `ExteriorAlgebra.algebraMapInv`, `IsNilpotent.exp`,
  `VonNeumannAlgebra.spatialTensor`.
- Ownership: no roadmap on main or open states the Pekar functional, the Fröhlich Hamiltonian,
  conformal nets, Husimi functions or the Berezin integral; the Husimi Example of
  SegalBargmannSpaceAndCoherentStates is cited, not restated.
- Filed text: 21 sections compared; departures: none (the μ-index row is `corrected: C03` of the
  design review and is carried as corrected).

## Not verifiable

- `Spohn87`: recorded as uncertified; cited by locator only.
- Kawahigashi, Theorem 3.11 (the relation between the two statistics operators), Gui §§3.1 and
  3.3, and the two-sided form bound read from Seiringer (1.20)–(1.26): located, not read line by
  line.
- Journal volumes and years: read from the README and the filed DOIs, not from publishers' pages.
- Elaboration: no Lean was run in this pass; the signatures compared are the elaborated ones
  supplied with the package.

## Questions for the author

- 4.10 says the modular PCT hypothesis of Kawahigashi–Longo–Müger, Theorem 33 and Corollary 37,
  "holds for conformal nets by §3 there". I did not find the sentence in §3 that says so; which
  statement is meant?

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1 (second page of the arXiv version): the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution of the coupling function with it, larger by the factor `2√π`, as in Part I (1.2) and Brooks (1.5); affects nothing.

## For the human reviewers

- The roadmap is a dictionary by its filing: it proves none of the six research theorems it names; its own headline targets are elementary identities and one finiteness theorem (Bley–Thomas, Comm. Math. Phys. 350).
- Layers 2, 4 and 5 are prose only; their carriers (symmetric Fock space, index of an expectation, representations of `Diff₊(S¹)`) are several supplier roadmaps above the pinned libraries.
- One supplier, SegalBargmannSpaceAndCoherentStates, is another author's open pull request, cited for a comparison and one Check in 6.2.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3195b49dd42859f37037555d8410810ab3164a6b", "job": "RT-MathematicalQuantumTheoryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
