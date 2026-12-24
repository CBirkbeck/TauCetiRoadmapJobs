<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44741#issuecomment-8040390156 -->
Red team round 2 pass a (claude) of 813fb2e

Verdict: needs_changes

**Source independence:** 10 passages compared with 9 sources (CKLW (42)–(43) with 4.7–4.8; CKLW §5.1 with 5.1; Kawahigashi–Longo–Müger §2 with 4.5 and 4.7; Sellke (1.1)–(1.3) with 3.2 and 3.4; Brooks (1.2)–(1.14) with 2.1–2.4; Brooks–Seiringer Part II §1 with 2.4; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Dybalski–Spohn (1.5)–(1.8), (2.5)–(2.7) with 3.4; Bley–Thomas Theorem 2.2 and Lemmas 4.1–4.2 with the route of 3.2; Bauerschmidt–Brydges–Slade Exercise 11.3.3 with 7.3), none shared beyond formulas and the standard wording of definitions (longest run 5 words, "is an invariant bilinear form", CKLW18 line 1374); largest share CKLW18, 28 of about 131 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1, 6 against 4.1–4.2, 5.1–5.3): independent, since 4.3–4.10 are sections of the roadmap's own drawn from four sources, CKLW §3.4 and §§4, 5.2–5.4 have no counterpart, and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

**Research link:** the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the almost-quartic bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and the introductions of Sellke, Brooks and Brooks–Seiringer Part II, which I read.

**Scope:** mainstream mathematics — mathematical physics with theorems. Headline sources: Comm. Math. Phys. 350 (2017), 219 (2001), 404 (2023); Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237, 244, 246; Lecture Notes in Math. 2242 (Springer 2019). Venues read from the manifest; arXiv texts opened, publishers' pages not.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The first tensor law of the added Subfactors §2.7 applies Haagerup's theorem to `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` without the identity `σ_t^(ψ∘T)|_N = σ_t^ψ`, which no cited section states

   An implementer who follows the route of the first bullet of `additions/tensor-operator-valued-weights.md`
   is stopped at its second step, and the two later laws, the index product law of 4.5 and the μ-index
   product of 4.10 all pass through it (the third law uses the first for `T_i = E_i⁻¹`, which are
   operator-valued weights and not expectations). The route says that the weights
   `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` on `M₁ ⊗̄ M₂` and `ψ₁ ⊗ ψ₂` on `N₁ ⊗̄ N₂` have modular groups that "agree
   on `N₁ ⊗̄ N₂` by `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (VonNeumannAlgebras §11.2)". That formula gives
   `σ_t^((ψ₁∘T₁)⊗(ψ₂∘T₂)) = σ_t^(ψ₁∘T₁) ⊗ σ_t^(ψ₂∘T₂)`; its restriction to `N₁ ⊗̄ N₂` is
   `σ_t^(ψ₁) ⊗ σ_t^(ψ₂)` only if `σ_t^(ψ_i∘T_i)|_(N_i) = σ_t^(ψ_i)`, the converse half of Haagerup's
   theorem. Subfactors §2.5 states the existence half only (given the modular condition, a unique `F`
   with `φ = ψ ∘ F`; the supplier's own scope text calls it "Haagerup's existence theorem");
   VonNeumannAlgebras §11.4 defines operator-valued weights and their composition with scalar weights
   and proves no modular statement about `ψ ∘ T`; VonNeumannAlgebras §11.8 gives the invariance for a
   conditional expectation, not for a weight. The same half, in its cocycle form
   `(D(ψ′ ∘ T) : D(ψ ∘ T))_t = (Dψ′ : Dψ)_t`, is what "the independence of the `ψ_i` from the
   uniqueness in Haagerup's theorem" needs: uniqueness in §2.5 is for one fixed pair of weights and
   says nothing about a second pair. I read §§2.5, 11.2, 11.4 and 11.8 whole and searched Layer 11 for
   the statement; I did not open Haagerup's paper. Smallest repair: open the first bullet with one
   more statement to prove, in the supplier's generality, "for a normal faithful semifinite
   operator-valued weight `T : M₊ → N̂₊` and faithful normal semifinite weights `ψ, ψ′` on `N`,
   `σ_t^(ψ∘T)|_N = σ_t^ψ` and `(D(ψ′ ∘ T) : D(ψ ∘ T))_t = (Dψ′ : Dψ)_t`", cite it at the two steps,
   and add VonNeumannAlgebras §11.6 (Connes cocycles) to the `*Needs:*` line. On the Check's instance
   `ℂ ⊂ M_n(ℂ)`, `T = Tr(h·)`, `ψ` the identity on `ℂ`, the added identity reads
   `Ad(h^(it))|_ℂ = id`, which holds.

**Summary.** One finding (P2), in a supplier addition: the route of the first tensor law of
Subfactors §2.7 applies Haagerup's theorem to composite weights without the modular identity that
its hypothesis needs, and no cited section states that identity; the index product law of 4.5 and
the μ-index product of 4.10 rest on it. Two small corrections and two format notes, none blocking.
The four findings of round 1 are repaired at this head, and no repair introduced an error. Every
other statement that was recomputed, opened in a source or opened at the pins held.

Source independence: 10 passages compared with 9 sources (CKLW (42)–(43) with 4.7–4.8; CKLW §5.1 with 5.1; Kawahigashi–Longo–Müger §2 with 4.5 and 4.7; Sellke (1.1)–(1.3) with 3.2 and 3.4; Brooks (1.2)–(1.14) with 2.1–2.4; Brooks–Seiringer Part II §1 with 2.4; Brooks–Seiringer Part I (1.1)–(1.2) with 1.1; Dybalski–Spohn (1.5)–(1.8), (2.5)–(2.7) with 3.4; Bley–Thomas Theorem 2.2 and Lemmas 4.1–4.2 with the route of 3.2; Bauerschmidt–Brydges–Slade Exercise 11.3.3 with 7.3), none shared beyond formulas and the standard wording of definitions (longest run 5 words, "is an invariant bilinear form", CKLW18 line 1374); largest share CKLW18, 28 of about 131 locators; contents compared with CKLW18 (its §§3.1–3.3, 5.1, 6 against 4.1–4.2, 5.1–5.3): independent, since 4.3–4.10 are sections of the roadmap's own drawn from four sources, CKLW §3.4 and §§4, 5.2–5.4 have no counterpart, and the order 5.1 → 5.2 → 5.3 is forced by the needs lines of 5.2 and 5.3.

Research link: the definitions are those in which Brooks–Seiringer (2024) and Brooks (2026) state the Landau–Pekar formula, Sellke (2024) the almost-quartic bound, Gui (2026) strong braiding, Nicola–Riccardi–Tilli (2026) equality in the Lieb–Solovej inequality and Bauerschmidt–Crawford–Helmuth (2024) the arboreal-gas transition; README Summary and the introductions of Sellke, Brooks and Brooks–Seiringer Part II, which I read.

Scope: mainstream mathematics — mathematical physics with theorems. Headline sources: Comm. Math. Phys. 350 (2017), 219 (2001), 404 (2023); Publ. Math. IHÉS 140 (2024); Duke Math. J. 173 (2024), 175 (2026); Invent. Math. 237, 244, 246; Lecture Notes in Math. 2242 (Springer 2019). Venues read from the manifest; arXiv texts opened, publishers' pages not.

## Round 1, finding by finding

- **Pass a, F01 (the `√(c/2)` energy bound in the second Check of 5.2): repaired.** The Check
  (README lines 998–1004) now reads "satisfies energy bounds with `s = 2`, `k = 1` and a constant
  `M` depending on `c`", keeps the instance `L(1/2, 0)`, `ν = L₋₂Ω` as a negative control and says
  "At `n = 0` the constant `1` suffices". Recomputed: `‖L₀ν‖ = 2‖ν‖`, `√(c/2)‖(L₀ + 1)ν‖ =
  (1/2)·3‖ν‖ = (3/2)‖ν‖`, and `2‖ν‖ ≤ 1·3‖ν‖` holds. No new error.
- **Pass b, F01 (carriers named as missing that the pin has): repaired.** The module docstring
  (`Suggested.lean` lines 30–42) and the Conventions bullet (README lines 116–121) now name only the
  symmetric Fock space with `dΓ`, `a`, `a†`, conformal nets, type I factors and the index of a
  normal expectation, and both name `VonNeumannAlgebra.spatialTensor`. At the pin: no conformal net,
  no type I factor predicate, no operator-valued weight (grep of Tau Ceti and Mathlib); creation
  and annihilation only in `TauCeti/Analysis/InnerProductSpace/FullFockSpace/Basic.lean`;
  `spatialTensor`, `IsFactor.spatialTensor`, `commutant_spatialTensor_top_right` and
  `spatialTensor_commutant_le_commutant_spatialTensor` are in
  `TauCeti/Analysis/VonNeumannAlgebra/SpatialTensor.lean`. No new error.
- **Pass b, F02 (domain of the total momentum in QuantumFoundations §8.5): repaired.** The unit now
  takes the closure "on the algebraic tensor product of the Schwartz core `𝒮(ℝ^d)` of §8.1 and the
  projected finite core of `dΓ(P_j)` that §6.3 gives", with the negative control `ψ ⊗ g`,
  `g ∉ H¹`. QuantumFoundations §6.3 does give that core ("the finitely supported vectors with
  `ψ_n ∈ K_n` form a graph core … the symmetric and antisymmetric projections preserve domain and
  core"). The conjugation was recomputed on the new core: `e^(ix·P_f)(−i∇_x)e^(−ix·P_f) = −i∇_x −
  P_f`, so `P_tot ↦ −i∇_x`. No new error.
- **Pass b, F03 (Clark–Ocone applied to `αI_T` without `𝔻¹,²`): repaired.** The route of 3.2 (lines
  489–510) now applies the formula to `A_ε = αI_T^ε` with kernel `(|x|² + ε²)^(−1/2)` and passes to
  the limit by monotone convergence. Recomputed: `−Δ(r² + ε²)^(−1/2) = 3ε²(r² + ε²)^(−5/2)` and
  `∫₀^∞ r²(r² + ε²)^(−5/2)dr = 1/(3ε²)`, so the stated density has mass `1`; Hölder with exponents
  `p`, `p/(p − 1)` gives exactly the displayed bound; Lemma 4.2's constant at `θ = 1`, `d = 3` is
  `2‖h‖∞/(θ(d − θ)) = ‖h‖∞` (BleyThomas17 lines 691–701), independent of the point; Theorem 2.2's
  action is over `s < t` (lines 255–266), so `f(r) = 2αe^(−r)` is the right coupling for the
  two-sided `I_T`. No new error.
- The small corrections and notes of round 1 that were disputed carry reasons that hold (the
  section check does refuse the four new ids in `*Needs:*` lines while the units are not in their
  suppliers; Kawahigashi–Longo–Müger §2 does take the infimum of Pimsner–Popa indices, KLM01 lines
  223–229). They are not raised again.

## C01 — The symbol `m_eff(α)` names two different functions, in 2.3 and in 3.4

In 2.3 (line 377) `m_eff(α)` is the effective mass of the strong-coupling form (Brooks's notation,
Brooks26 lines 67–70), and the recorded Landau–Pekar limit `α⁻⁴m_eff(α) → m_LP` (line 398) is
about that function. In 3.4 (line 570) `m_eff(α) = 1/σ²(α)`, identified there with `M_eff^F(α)`.
By the two unit relations of 2.3 the first is `½M_eff^F(α/√2)`, so the two differ: at `α = 0` they
are `1/2` and `1`, and a reader who puts 3.4's function into the limit of 2.3 gets the constant
`8m_LP` in place of `m_LP`. Each use is defined where it stands, so no statement is false; one
sentence in 3.4 would remove the trap, for example "this is not the `m_eff(α)` of 2.3, which is
`½M_eff^F(α/√2)`".

## C02 — The third Check of 4.4 derives the irreducibility of the vacuum representation from "cyclicity and uniqueness of the vacuum" alone

The conclusion `(⋁_I A(I))′ = ℂ1` (line 727) is true for a conformal net, but the two properties
named do not give it without covariance: one needs that the commutant commutes with `U(Möb)`.
For a conformal net that follows from the axiom `U(g) ∈ A(I)` for `g ∈ Diff_I(S¹)` of 4.2, since
every element of `Möb` is a product of diffeomorphisms supported in intervals, so `U(g)` lies in
`⋁_I A(I)` up to a phase; then for `X` in the commutant `XΩ` is `U`-invariant, hence `cΩ`, and
`X = c` because `Ω`, cyclic for `⋁_I A(I)`, separates its commutant. Adding "and `U(g) ∈ ⋁_I A(I)`
for `g ∈ Möb`, by the localisation axiom of 4.2" to the Check makes its "by" complete. Round 1
raised this as a question; the repair report agrees that the step is missing and left the Check
as it was.

## N01 — In 6.3 (line 1140) "for instance `Φ` bounded, or continuous" gives integrability of `Φ∘u_ρ` for the finite measure of the `SU(N)` case only; for Glauber states `μ` is infinite and `Φ ≡ 1` is not integrable. Put the parenthesis after "in the `SU(N)` case".

## N02 — 2.2 uses Kato–Rellich for the cut-off fibre (line 332) and its `*Needs:*` line does not list SchrodingerOperatorsAndSpectralTypes §2.3, which reaches it only through 2.1; listing it would let a consumer cite 2.2 alone.

## Supplier citations of the sections

Each cited roadmap was opened on main, except SegalBargmannSpaceAndCoherentStates, which is an open
pull request that adds the roadmap and was read at its head. "opening" means the heading and the
first paragraph of the section were read; "whole" means the section was read to its needs line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumFoundations §8.2 | yes | yes | `−Δ/(2m)` on `L²(ℝⁿ)`, whole |
| 1.1 | SchrodingerOperatorsAndSpectralTypes Layers 2 and 4 | yes | yes | §2.1 bottom of the spectrum, opening; Layer 4 heading |
| 1.1 | PDE Layer 1 | yes | yes | function spaces, heading |
| 1.1 | RieszPotentialTheory §1.2 | yes | yes | composition formula; at `n = 3`, `α = β = 1` it gives `π³/abs(x)`, recomputed |
| 1.1, 1.2 | CriticalDispersiveScattering §1.2 | yes | yes | exterior Hardy bound with `(2/(d − 2))²`, diamagnetic inequality, whole |
| 2.1 | QuantumFoundations §§6.3 and 6.4 | yes | yes | Fock space, `dΓ`, `a`, `a†`, the domain bound, whole |
| 2.1, 2.2 | QuantumFoundations Layer 8, added §8.5 | unit in the package | yes | next free id after §8.4; reviewed below |
| 2.1 | OperatorTheory/UnboundedOperators §4.7 | yes | yes | closed forms and the representation theorem, opening |
| 2.1 | SchrodingerOperatorsAndSpectralTypes §2.3 | yes | yes | Kato–Rellich with lower bound, opening |
| 2.1 | VonNeumannAlgebras Layer 2 | yes | yes | Hilbert tensor products, heading |
| 2.2 | QuantumFoundations §8.1 | yes | yes | `F_1` and the adapter, whole |
| 2.2 | OperatorTheory/UnboundedOperators §2.5 | yes | yes | joint spectral measure, heading |
| 2.3 | QuantumFoundations Layer 8, added §8.6 | unit in the package | yes | next free id after §8.5 |
| 2.4 | PDE Layer 1 | yes | yes | heading |
| 3.1, 3.2, 3.4 | StochasticCalculus §1.2 | yes | yes | Wiener measure on `C₀([0,T],V)`, whole |
| 3.2 | StochasticCalculus §1.4 | yes | yes | orthogonal invariance, bridges, opening |
| 3.2 | StochasticCalculus §5.4 | yes | yes | nonnegative supermartingale expectation bound, whole |
| 3.2 | WienerChaosAndMalliavinCalculus §4.2 | yes | yes | `𝔻¹,²`, closability, cylinder functionals, whole |
| 3.2 | WienerChaosAndMalliavinCalculus Layer 7, added §7.4 | unit in the package | yes | next free id after §7.3 |
| 4.1 | GeometricTopology §3.1 | yes | yes | `Diff(M)` a topological group for compact `M`, opening |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §1.6 | yes | yes | `PU(1,1) ≅ PSL(2,ℝ)`, whole |
| 4.1, 4.2 | QuantumFoundations §7.2 | yes | yes | continuous homomorphisms into the projective group, opening |
| 4.2, 4.4 | VonNeumannAlgebras Layers 1 and 4 | yes | yes | headings |
| 4.3 | VonNeumannAlgebras Layer 2 and §11.3 | yes | yes | commutation theorem `(M ⊗̄ N)′ = M′ ⊗̄ N′`, whole |
| 4.5 | Subfactors §2.5 | yes | yes | inverse weight for a unital inclusion on `K`, index, minimal index for II₁, whole |
| 4.5 | Subfactors Layer 2, added §2.7 | unit in the package | yes, subject to S01 | next free id after §2.6 |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes | yes | whole |
| 4.6 | Subfactors Layer 1 and §§2.4, 2.5 | yes | yes | Connes fusion (§1.2), statistical dimension, opening |
| 4.6 | RelativisticQuantumFieldTheory §4.6 | yes | yes | four-dimensional DHR theorem, opening; comparison only |
| 4.6 | BraidedFusionAndModularData §0.1 | yes | yes | transparent centre `C′`, whole |
| 4.6 | CategoricalOperatorAlgebras §§CA1a and CA2a | yes | yes | headings and opening |
| 4.7 | VonNeumannAlgebras Layers 2 and 3 | yes | yes | headings |
| 4.10 | BraidedFusionAndModularData §1.2 | yes | yes | `C′ ≃ Vec` and factorisability, whole |
| 5.1, 5.3 | VertexOperatorAlgebrasAndTensorCategories Layers 0 and 1 | yes | yes | headings |
| 5.2, 5.3 | OperatorTheory/UnboundedOperators §5.1 | yes | yes | graph cores, heading |
| 5.3 | VonNeumannAlgebras Layer 10 | yes | yes | affiliated operators, heading |
| 6.1 | QuantumFoundations §6.2 | yes | yes | `P₊` and `Symⁿ(H)`, whole |
| 6.1 | RepresentationTheory/CompactGroups §§0.1 and 2.3 | yes | yes | Haar probability, Schur over `ℂ`, opening |
| 6.1 | GeometricQuantization §5.2 | yes | yes | `binomial(n+k,n)`; at `n = N − 1`, `k = M` it is `C(N+M−1, M)` |
| 2.1 | UnboundedOperators §4.7 | yes | yes | the roadmap in the folder `OperatorTheory/UnboundedOperators`; closed forms and the representation theorem, opening |
| 2.2 | UnboundedOperators §2.5 | yes | yes | same roadmap; joint spectral measure, heading |
| 5.2 | UnboundedOperators §5.1 | yes | yes | same roadmap; graph cores, heading |
| 5.3 | UnboundedOperators §5.1 | yes | yes | same roadmap; graph cores, heading |
| 6.1 | CompactGroups §§0.1 and 2.3 | yes | yes | the roadmap in the folder `RepresentationTheory/CompactGroups`; Haar probability, Schur over `ℂ`, opening |
| 6.2 | QuantumFoundations §3.3 | yes | yes | positive trace-class operators and `Tr(ρA)`, opening |
| 6.2 | SegalBargmannSpaceAndCoherentStates §§3.2 and 3.3 | yes, at the open head | yes | `π⁻¹` resolution and the Husimi Example |
| 6.2 | TimeFrequencyAnalysis §4.4 | yes | yes | Berezin transform of one window, opening |
| 7.1 | SymplecticFieldTheory §0.3 | yes | yes | free supercommutative algebra over `ℚ`, opening |
| 7.3 | QuadraticMajoranaHamiltonians Layer 1 | yes | yes | §1.1 Pfaffian, `Fin 4` value, odd and empty cases, whole |
| QuantumFoundations §8.5 (added) | §§6.1, 6.3, 8.1, 8.3; UnboundedOperators §§2.3, 2.5; VonNeumannAlgebras Layer 2 and §11.3 | yes | yes | §8.3's character-multiplier argument is dimension-free |
| QuantumFoundations §8.6 (added) | §8.2; UnboundedOperators §2.5 | yes | yes | |
| WienerChaosAndMalliavinCalculus §7.4 (added) | §§1.2, 4.2, 5.1–5.3; StochasticCalculus §§3.2, 3.3, 5.4, 6.4 | yes | yes | §6.4 defines the vector motion; route recomputed |
| Subfactors §2.7 (added) | 2.5; VonNeumannAlgebras §§11.2–11.4 | yes | not for the modular identity of S01 | |

Dependency check: `depcheck: 118 roadmaps, 537 edges, 0 problem(s)`; no UPWARD or CYCLE line.
Section check: `sections: citations of roadmaps not on main read against the head of the open pull
request that adds each: SegalBargmannSpaceAndCoherentStates`; `sections: 0 finding(s)`.

## Declarations of `Suggested.lean`

No section variable is in scope before Layer 7, where `{K : Type*} [RCLike K]` is; every type below
mentions `K` where it is used. The elaborated type of each declaration, as recorded for this head,
was compared with its README statement; I ran no Lean.

| declaration | layer | context | instances computed | result |
|---|---|---|---|---|
| `kineticEnergy` | 1 | none | Mathlib's transform has `e^(−2πi⟨x,ξ⟩)`, so the multiplier is `(2π‖ξ‖)²` | agrees with 1.1 |
| `coulombEnergy` | 1 | none | diagonal `x = y`: `a/0 = ⊤` or `0/0 = 0`, on a null set | agrees |
| `pekarEnergy` | 1 | none | index set nonempty; `D ≤ 2‖∇ψ‖` keeps `toReal` honest | agrees |
| `pekarEnergy_scaling` | 1 | `0 < α` | `λ = α`: `α²‖∇ψ‖² − α·αD`; bound `t² − 2αt ≥ −α²`; Gaussian trial `−1/(3π)` | true; `(-α ^ 2 : ℝ)` is `−(α²)` |
| `retardedCoulomb` | 3 | none | `B_t = B_s`: `e^(−abs(t−s))/0 = ⊤` | agrees with 3.1 |
| `integrable_exp_retardedCoulomb` | 3 | `IsBrownian W P`, `0 ≤ α`, `0 < T` | `α = 0`: integrand `1`; `IsBrownian` forces a probability measure and gives almost sure continuity, which makes `ω ↦ I_T` almost everywhere measurable | true as typed |
| `symmetricTensors` | 6 | none | `M = 0`: the whole line; `N = M = 2`: dimension `3` | agrees with 6.1 |
| `coherentVector` | 6 | `[NeZero N]` | norm² `(Σ_j abs(R_(j,1))²)^M = 1` | agrees |
| `husimi` | 6 | `[NeZero N]` | qubit: `abs(R₁₁)²` | agrees with 6.2 |
| `integral_husimi` | 6 | Borel, probability, left-invariant | `M = 0`: `1 = 1/C(N−1,0)`; `N = 1`: `1 = 1/C(M,M)`; qubit `1/2` | true; `N + M − 1` has no junk value for `N ≥ 1` |
| `grassmannGen` | 7 | `K`, `[DecidableEq ι]` | | agrees with 7.1 |
| `grassmannDeriv` | 7 | `K` | `∂_ξ(ξη) = η`, `∂_ξ(ηξ) = −η` | agrees with 7.3 |
| `berezin` | 7 | `K`, finite linear order | list `[∂₁,…,∂_m]` reversed and multiplied is `∂_m∘⋯∘∂₁`: value `1` on `θ₁⋯θ_m`; empty `ι`: degree-0 part | agrees |
| `berezin_exp_gaussian` | 7 | `K`, `X` finite linear order | empty `X`: `1 = det`; one site: `A₁₁`; two sites: `A₁₁A₂₂ − A₁₂A₂₁`; lexicographic order gives `∏ξ_xη_x` | true |
| `berezin_exp_pfaffian` | 7 | `K`, `Aᵀ = −A` | two generators: `A₁₂`; four: `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃`; odd: `0 = 0`; empty: `1 = 1`; crossing sign matches `Matrix.pfaffian` | true |

Headline theorems of the README: Pekar scaling (stated), exponential integrability (stated), the
Husimi integral (stated), the two Gaussian Berezin integrals (stated), stability of complete
rationality under tensor products (not statable: no conformal net, type I factor or index at the
pin; named in the docstring), the zero-coupling fibre energies and mass relations (not statable: no
symmetric Fock space; named in the docstring). No declaration follows by one tactic or restates a
definition.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, `v∗v = abs(x)⁻¹` | Riesz constants at `n = 3` | `I₁ = (2π²)⁻¹abs(x)⁻²`, `I₂ = (4πabs(x))⁻¹`, `v = 2√π·I₁`, `v∗v = 4πI₂` | true | none |
| Conventions, `F₁v`, `‖v^Λ‖²` | unitary transform | `2√π/((2π)^(3/2)abs(p)) = (√2πabs(p))⁻¹`; `4πΛ/(2π²) = 2Λ/π` | true | none |
| 1.1 Gaussian Check | `ψ = π^(−3/4)e^(−abs(x)²/2)` | `‖∇ψ‖² = 3/2`, `D = √(2/π)`, minimum `−(2/π)/6 = −1/(3π)` | true | none |
| 1.2 field scaling | `φ_α = α^(5/2)φ(α·)` | `‖φ_α‖² = α²‖φ‖²`, `‖∇φ_α‖² = α⁴‖∇φ‖²`; wrong power `α²φ(α·)`: `α`, `α³` | true | none |
| 2.1 scaling law | `λ = α`; `λ = 1/√2` | `(α², 1, α) = α²(1, α⁻², α⁻¹)`; `(1/2, 1, √(α/√2))` | true | none |
| 2.1 Check, dilated product state | change of variables | interaction factor `λ³·λ^(3/2)·λ⁻⁶·λ² = λ^(1/2)` | true | none |
| 2.2 zero coupling | `n = 0, 1` phonons | `κabs(p)²`; infimum `ν` at `k₁ = p` | `min(κabs(p)², ν)` | none |
| 2.3 unit relations | `α = 0` | `1/2 = ½·1`; dilation sends `P` to `αP`, `P/√2` | true | none |
| 2.3 and 3.4, `m_eff` | `α = 0` | `1/2` against `1` | two functions, one symbol | C01 |
| 2.4 Check 4 | `−Δ(abs(·)⁻¹∗ρ) = 4πρ` | `(2/3)·α·4π‖ψ‖₄⁴`; with `(−Δ)^(−1/2)`: `(2α/3)‖ψ‖₄⁴` | true | none |
| 3.1 Checks | Lipschitz path; chi law | integrand `≥ e^(−T)/(Labs(t−s))`; `2√(2/π)Γ(1/2)T = 2√2T` | true | none |
| 3.2 and 3.4 pairing | Dybalski–Spohn `g = (√2πabs(k))⁻¹` | `W = abs(x)⁻¹e^(−abs(t))`, weight `exp((α/2)I_T) = exp(α∫∫_(s<t))` | `Q_(α,T) = P̂_(α/2,T)` | none |
| 4.1 Checks | `zⁿ` under `f∘r(∓t)` | `e^(∓int)zⁿ` | true | none |
| 4.2 Check 4 | `A ⊕ A` | invariant vectors span `(Ω,0)`, `(0,Ω)`; `(Ω,Ω)/√2` cyclic for `B(H₀) ⊕ B(H₀)` | true | none |
| 4.4 Check 3 | conformal net | needs `U(Möb) ⊆ ⋁A(I)` | conclusion true, reason incomplete | C02 |
| 4.5 | `ℂ ⊂ M_n(ℂ)` | Kosaki `Tr(h⁻¹)`: `25/4`, minimum `n²`; Pimsner–Popa `n` | true | none |
| 4.9 Check 1 | centres | `Z(A(E)), Z(A(E′)′) ⊆ A(E)′ ∩ A(E′)′` | true | none |
| 4.10 Check 2 | trivial `B`; irreducibility | `(A(E) ∨ A(E′)) ⊗ 1` and `1 ⊗ B(H_B)` generate `B(H_A ⊗ H_B)` | true, given Subfactors §2.7 | S01 |
| 4.6 and 4.10, trivial net | `Rep^f = ` finite-dimensional Hilbert spaces | `C′ = C ≃ Vec`, `μ = 1 = Σd²` | consistent | none |
| 5.1 Checks | `[L₂, L₋₂] = 4L₀ + c/2` | `‖ν‖² = c/2` | true | none |
| 5.2 | `Ω ∈ V₀`; `f_t` | `Y(Ω,f) = f̂₀`; `(f_t)^_n = e^(−int)f̂_n` | true | none |
| 6.2, 6.3 qubit | `abs(R₁₁)²` uniform on `[0,1]` | `∫ = 1/2`; Wehrl `2·(1/4) = 1/2` | true | none |
| 6.3 integrability | `Φ ≡ 1`, Glauber | `∫1 dμ = ∞` | "for instance" holds for `SU(N)` only | N01 |
| 7.1, 7.2 | `ξ₁ξ₂ + ξ₃ξ₄`; `√(1 − 2ξη)` | square `2ξ₁ξ₂ξ₃ξ₄`, cube `0`; `1 − ξη` | true | none |
| QuantumFoundations §8.5 | sign of `Π` | `e^(−ix·P_f)`: `P_tot ↦ −i∇_x + 2P_f` | true | none |
| QuantumFoundations §8.6 | `‖p‖`, `‖p‖⁴`, `‖p‖ + ‖p‖²`, `‖p‖²(2 + sin(1/‖p‖))` | `0`, `∞`, `0`, quotient in `[1/6, 1/2]` | true | none |
| WienerChaosAndMalliavinCalculus §7.4 | `‖B_T‖²`; `u_t = B²_(t/2)e₁`; trace term | `dT + 2Σ∫B^j dB^j`; `T²/4`; `⟪DG_i,g_j⟫⟪DG_j,g_i⟫` needs `a_j < a_i < a_j` | true | none |
| Subfactors §2.7 | `ℂ ⊂ M_m`, `ℂ ⊂ M_n` | `(25/4)·4 = 25`, sum `41/4`; route step for `ψ_i ∘ T_i` | statements true, first route incomplete | S01 |

## Verified sound

- Declarations read: 15 of 15, with the module docstring. Targets read: 24 sections of the README
  and 4 supplier units, every line. Locators verified against the texts this round: 31 (Sellke
  (1.1)–(1.3) and Theorem 1.1; Brooks (1.2), (1.5), (1.6), (1.9), (1.14), Theorem 1.1;
  Brooks–Seiringer Part II §1 and (1.1); Part I (1.1)–(1.2); Dybalski–Spohn (1.1), (1.5)–(1.8),
  (2.5)–(2.7); Bley–Thomas Theorem 2.2, Lemmas 4.1–4.2, Appendix A.1; CKLW (36)–(38), (42)–(44),
  (86), (100), (105)–(111), (114), §5.1, Theorem 3.4; Kawahigashi–Longo–Müger §2, Proposition 5,
  Theorem 33, Corollary 37; Bauerschmidt–Brydges–Slade Exercise 11.3.3). Checks tested: 41.
  Sibling citations checked: 48 rows above.
- Pinned declarations opened: `TauCeti.Probability.IsBrownian`, `Matrix.pfaffian` with
  `pfaffian_of_isEmpty` and `pfaffian_eq_zero_of_odd_card`, `TauCeti.brownianBridge`,
  `TauCeti.SU2.isIrreducible_symPower`, `SymmetricPower.finrank_eq_choose`, the compactness
  instance of `Matrix.specialUnitaryGroup`, `VonNeumannAlgebra.spatialTensor` and its three laws,
  `IsNilpotent.exp`.
- The pull request changes only the package folder; no machine path, pull-request number, `lemma`,
  `set_option` or sorry'd definition is in the README, the Lean file, the manifest or the units.
- Ownership: the open roadmaps and main were searched for Lee–Low–Pines, the Berezin integral,
  Husimi functions, conformal nets, Pekar, Clark–Ocone, tensor products of operator-valued weights
  and the minimal index; no second owner of an object this roadmap or its units state.
- The four units carry the next free ids of their layers (QuantumFoundations 8.5 and 8.6 after 8.4,
  WienerChaosAndMalliavinCalculus 7.4 after 7.3, Subfactors 2.7 after 2.6), take the form of the
  last unit there, and carry no record line and no gap.
- Filed text: 26 sections compared (the 21 definitions and the scope, builds-on, rules, why and
  sources paragraphs of board issue 41469); departures: none. The μ-index is carried as corrected
  by the earlier finding the package report names; the split equivalence, the Husimi Check at
  `M = 0` and the fibre energy `min(abs(P)²/2, 1)` are stated precisely where the filed text is
  informal, and each is listed in the package report.

## Not verifiable

- Spohn's 1987 paper is cited by locator only (uncertified in the manifest); 3.4 records its
  theorem through Dybalski–Spohn (1.8) and Sellke §1, which I read.
- Publishers' pages were not opened; venues are those of the manifest.
- Haagerup's and Kosaki's papers behind Subfactors §2.5 were not opened; S01 rests on what the
  cited sections state, not on those texts.
- No Lean was run; the elaborated types are those recorded for this head.
- Kawahigashi §§2.4, 2.7, 3.2, Gui §§2.1, 3.1, 3.3, Lieb–Solovej, Nicola–Riccardi–Tilli and the
  Bauerschmidt–Crawford–Helmuth papers were not reopened this round; round 1 checked them.

## Questions for the author

- none

## Source issues

- **Misprint** in BrooksSeiringer24 at §1, the definition of the Pekar functional before Theorem 1.1: the source says the potential is minus twice the inverse square root of the Laplacian applied to the real part of the field; it should be minus twice the convolution with the coupling function, larger by the factor `2√π`, as in Part I (1.2) and Brooks (1.5); affects nothing.
- **Gap** in Sellke24 at §1, the displayed Hamiltonian and (1.2): the source says the Hamiltonian with coupling `√α/abs(k)` has the two-sided path weight with coefficient `α`; it should be the coupling `(√2πabs(k))⁻¹` of Dybalski–Spohn, whose two-sided weight has coefficient `α/2`; affects nothing.

## For the human reviewers

- The roadmap is a dictionary: it defines the notions of six papers and proves none of their theorems (README lines 8–12). Whether a roadmap of definitions with one analytic theorem fits the project is the maintainers' call.
- `LiebSolovej16` and `BCHS21` have no journal in the manifest or the References; they carry definitions (6.1–6.3, 7.1–7.3) that refereed sources of the list also state.
- The filed text gives the licence class of the sources as unknown; the manifest records the fetched texts as open-repository (arXiv) copies and Spohn's paper as uncertified.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "813fb2e1b46b10f43caa30f55a36ccecda04c634", "job": "RT-MathematicalQuantumTheoryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
