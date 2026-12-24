# PORT-MathematicalQuantumTheoryDictionary

- Branch: `roadmap/mathematical-quantum-theory-dictionary`, from `d966013` (the worker's commit of the
  four supplier additions).
- Head commit: `0c3652746d01614599a619b92a477276a73882b0`
  ("MathematicalQuantumTheoryDictionary: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/MathematicalQuantumTheoryDictionary/README.md` (1570 lines),
  `TauCetiRoadmap/MathematicalQuantumTheoryDictionary/Suggested.lean` (212 lines),
  `TauCetiRoadmap/MathematicalQuantumTheoryDictionary/metadata.toml` (`topic = "math.MP"`, no `core`
  key: the roadmap builds mathematical physics, as QuantumFoundations' folder on main does).

## Build

`lake build TauCetiRoadmap.MathematicalQuantumTheoryDictionary.Suggested`:

    Build completed successfully (8180 jobs).

5 warnings, each `declaration uses 'sorry'` (lines 88, 109, 154, 195, 204: `pekarEnergy_scaling`,
`integrable_exp_retardedCoulomb`, `integral_husimi`, `berezin_exp_gaussian`, `berezin_exp_pfaffian`).
No other warning, no error.

## Gate

    gate MathematicalQuantumTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 119 roadmaps, 546 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)
    sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap is a dictionary of the notions in which six recent papers of mathematical quantum theory
state their main theorems: the Landau–Pekar formula for the effective mass of the strong-coupling
polaron (Brooks–Seiringer; Brooks) and Sellke's almost-quartic lower bound on that mass, Gui's strong
braiding of smeared intertwining operators of completely rational conformal nets, the cases of
equality in the Lieb–Solovej inequality for Wehrl-type entropies of `SU(N)` coherent states
(Nicola–Riccardi–Tilli), and the percolation transition of the arboreal gas in dimension at least
three (Bauerschmidt–Crawford–Helmuth). It defines, at the generality those papers use and with Checks
that separate each definition from its plausible wrong variants, Pekar's functional and its
minimisers; the Fröhlich Hamiltonian as the operator of a limit of cut-off quadratic forms, its
Lee–Low–Pines fibres, the energy–momentum effective mass and the Landau–Pekar mass constant; the
retarded Coulomb interaction of a Brownian path, the polaron path measure, the effective diffusion
coefficient and the diffusive effective mass; Möbius covariant and conformal nets on the circle with
their tensor products, representations, representation category, split property, strong additivity,
μ-index and complete rationality, the minimal index of an inclusion of factors of any type, and the
nets of strongly local unitary vertex operator algebras; coherent states, Husimi functions and
generalised Wehrl entropies; and Grassmann algebras with body and soul, functions of even elements
and the Berezin integral. `Suggested.lean` states the headlines that are statable at the pins: Pekar
scaling with `−α² ≤ e_Pek(α) = α²e_Pek(1) < 0`; the exponential integrability of the retarded
Coulomb interaction of a Brownian motion in `ℝ³`, which makes the polaron path measure a probability
measure; the Husimi integral `1/C(N + M − 1, M)` over `SU(N)`; and the Gaussian and Pfaffian Berezin
integrals. The stability of complete rationality under tensor products, with multiplicative μ-index,
is stated in prose, since neither pinned library has the index of a conditional expectation. The
roadmap supplies the papers' vocabulary to the roadmaps that will state their theorems; the filed
text names no roadmap for those theorems, so the description names them as mathematics.

## Roadmaps this one depends on that are still pull requests

- SegalBargmannSpaceAndCoherentStates (another author's open pull request adding a new folder; cited
  at §§3.2 and 3.3 and its Layer 3 Examples, for the Glauber comparison in 6.2; the section check read
  it at that head).

The four supplier sections this roadmap cites by id (QuantumFoundations §§8.5 and 8.6,
WienerChaosAndMalliavinCalculus §7.4, Subfactors §2.7) are the supplier additions of commit `d966013`
on this branch. `roadmaps resolve` lists §8.6, §7.4 and §2.7 as found nowhere because it reads main
(721a307) and the open heads, not this branch; at main 721a307 QuantumFoundations Layer 8 still ends
at 8.4, WienerChaosAndMalliavinCalculus Layer 7 at 7.3 and Subfactors Layer 2 at 2.6, so the ids do
not collide.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: five headline theorems
and the ten definitions they need (`kineticEnergy`, `coulombEnergy`, `pekarEnergy`,
`retardedCoulomb`, `symmetricTensors`, `coherentVector`, `husimi`, `grassmannGen`, `grassmannDeriv`,
`berezin`), no padding, no sorry'd data, no `set_option`. Changes to the file:

- Import repair by `#min_imports`: it printed the header minus `TauCeti.Topology.Algebra.UnitaryGroup`
  (no instance from it occurs in any elaborated type); the header now has the six printed modules and
  still elaborates. The README names that module's declarations in the supplier contracts
  (`TauCeti.Matrix.isCompact_specialUnitaryGroup` and the instances), as used for Haar probability.
- Module docstring (review C02, N02): the not-statable headline is the Layer 4 one, with the exact
  missing carriers (the Möbius group of the circle with its positive-energy representations, and the
  index of a faithful normal conditional expectation; Tau Ceti has `CStarConditionalExpectation`
  without index, checked at `TauCeti/Analysis/CStarAlgebra/ConditionalExpectation/Basic.lean`);
  the Layer 2 statements follow as a separate paragraph, with the missing symmetric Fock space and
  the remark that Tau Ceti has the full Fock space only
  (`TauCeti/Analysis/InnerProductSpace/FullFockSpace/`).

Signature check: `#check @name` for all 15 declarations, for the 38 library names the README
backticked at that point and for three more this report relies on (`Diffeomorph.isTopologicalGroup`,
`Matrix.pfaffian_of_isEmpty`, `Matrix.pfaffian_eq_zero_of_odd_card`), appended once to the file and
elaborated with the build command (then removed). All 15 elaborated types carry their binders
(`[NeZero N]`, the `MeasurableSpace`/`BorelSpace`/`IsProbabilityMeasure`/`IsMulLeftInvariant`
instances and `hρ`, `htr`, `hsym` of `integral_husimi`, `[RCLike K]` on the Layer 7 declarations,
`hA` of `berezin_exp_pfaffian`); each agrees with its README statement; nothing changed. All 41
library names exist at the pins. `TauCeti.Matrix.isCompact_specialUnitaryGroup`, named in the
contracts afterwards, was read in `TauCeti/Topology/Algebra/UnitaryGroup.lean` at the pin.

## Supplier replacements and duplication removals

None. The duplication sweep (by object, `roadmaps grep` over main and all 490 open roadmap pull
requests, then reading the hits) found no other owner: Pekar, polaron, Lee–Low–Pines, conformal net
(only an out-of-scope mention in AffineLieAlgebraTensorCategories), Möbius covariant, completely
rational, μ-index, retarded Coulomb, effective diffusion, unitary vertex operator algebra, Berezin
integral and `SU(N)`/Bloch coherent states occur nowhere else; Husimi functions only as the Glauber
example of SegalBargmannSpaceAndCoherentStates, which 6.2 cites; the split property only as a
reference title in RelativisticQuantumFieldTheory; "minimal index" in Subfactors (II₁, cited, the
reason 4.5 states the general form) and CategoricalOperatorAlgebras (endomorphism index `d_ρ²`,
cited for comparison); operator-valued weights and Kosaki index only in VonNeumannAlgebras,
Subfactors, NoncommutativeIntegration and CategoricalOperatorAlgebras, none defining the minimal index
of a general factor inclusion. Neither pinned library has a Berezin integral, Husimi function, Wehrl
entropy, Pekar functional or polaron measure (grep of both libraries), and the Loogle leads for the
five theorems are unrelated. Ownership against open pull requests was checked with the tools over all
open heads.

## Review remarks applied (REV-PKG, accepted, no findings)

- C01: the `*Needs:*` lines of 2.1, 2.2, 2.3, 3.2 and 4.5 cite QuantumFoundations §8.5, §8.6,
  WienerChaosAndMalliavinCalculus §7.4 and Subfactors §2.7 by id.
- C02: missing carriers named exactly, in the docstring and the Conventions bullet "Formal
  statements"; type I factors and `Diff₊(S¹)` are no longer given as missing (a type I factor is
  definable from pinned carriers, `Diffeomorph.isTopologicalGroup` is pinned).
- C03: 3.4 says that, granted Spohn's theorem, its `m_eff(α)` is `M_eff^F(α) = 2·m_eff(√2·α)` in
  terms of the strong-coupling mass of 2.3.
- C04: 4.2 cites Carpi–Kawahigashi–Longo–Weiner §1 for the axioms and §3.3 for their consequences.
- C05: already applied in the QuantumFoundations §8.5 unit on this branch (the projected finite core
  of §6.3); the port edits no other folder.
- C06: the second Check of 4.5 now proves both inequalities (every expectation onto `N ⊗ 1` is
  `id ⊗ ω`; `Ind(id ⊗ Tr(h·)) = Tr(h⁻¹) ≥ n²`).
- N01: the remarks "(for … only)" left the `*Needs:*` lines of 2.1, 4.7, 4.8, 6.2 and 7.1; the
  Dependencies paragraphs already say which use is in a Check or a comparison.
- N02: see the docstring item above.

Other port edits: the Summary names five neighbours (the sentence on
VertexOperatorAlgebrasAndTensorCategories, a sixth, left the Summary; it stays in the contracts), and
`## Exact supplier contracts` has one `### From …` subsection per supplier (the three grouped
subsections were split; the descriptions of GeometricTopology §3.1, BallQuotientsAndComplexHyperbolicLattices
§1.6, RelativisticQuantumFieldTheory §§4.2–4.6 and BraidedFusionAndModularData §§0.1 and 1.2 now say
what those sections state, read at main).

## Unresolved

Nothing. The README was already in the order the brief asks (Summary, How to read the build,
Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts,
References); no reordering was needed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions `F₁v`, `‖v^Λ‖²`, `v∗v` | Fourier transform of `\|x\|⁻²` in `ℝ³` is `2π²/\|p\|`; Riesz composition at `n = 3`, `α = β = 1` | `F₁v = 2π²/((2π)^(3/2)π^(3/2)\|p\|) = (√2π\|p\|)⁻¹`; `∫_(\|p\|≤Λ)(2π²\|p\|²)⁻¹dp = 4πΛ/(2π²) = 2Λ/π`; `π^(−3)·π³\|x\|⁻¹ = \|x\|⁻¹` | true | none |
| 1.1 Pekar scaling (headline) | `λ = α`; Hardy constant 4 | `𝒫_α(ψ_α) = α²K − α·αD = α²𝒫_1(ψ)`; `D ≤ 2√K`, `K − 2α√K ≥ −α²` | true | none |
| 1.1 Gaussian trial Check | `ψ = π^(−3/4)e^(−\|x\|²/2)` | `K = 3/2`, `D = E\|Z\|⁻¹ = √(2/π)`; `min_λ(3λ²/2 − √(2/π)λ) = −(2/π)/6 = −1/(3π) ≈ −0.106`; kernel `(2π²)⁻¹\|x\|⁻²`: `D/(4π)`, value `/16π²` | true | none |
| 1.1 Lean `pekarEnergy` | `ψ` with `‖ψ‖ = 1`, `kineticEnergy ψ < ⊤`; junk `toReal ⊤ = 0` | `coulombEnergy ψ ≤ 2√K < ⊤` by Hardy, so no junk enters | true | none |
| 1.2 scaling of the field | `φ_α = α^(5/2)φ(α·)` vs `α²φ(α·)` | `(v∗\|ψ_α\|²)(x) = α²(v∗\|ψ\|²)(αx)`; `‖φ_α‖² = α²`, `‖∇φ_α‖² = α⁴`; wrong power: `α`, `α³` | true | none |
| 2.1 scaling law | `(1,1,√α)`, `λ = α`; `λ = 1/√2` | `α⁻²(α², 1, α) = (1, α⁻², α⁻¹)`; `(1/2, 1, 2^(−1/4)√α) = (1/2, 1, √(α/√2))` | true | none |
| 2.1 classical replacement | `Ω_φ` | `‖Ω_φ‖² = e^(−α²‖φ‖²)Σ(α²‖φ‖²)ⁿ/n! = 1`; `α⁻²⟨N⟩ = ‖φ‖²`; interaction `−2Re⟨φ, v^Λ∗\|ψ\|²⟩` | true | none |
| 2.2 zero-coupling fibre energy | sectors `n = 0, 1, 2` | `κ\|p\|²`, `inf κ\|p−k\|² + ν = ν`, `2ν`: `E(p) = min(κ\|p\|², ν)`; strong coupling `min(\|p\|², α⁻²)` | true | none |
| 2.3 unit relations | zero coupling | `α²min(\|p/α\|², α⁻²) = min(\|p\|², 1)`; `min(\|√2p\|²/2, 1) = min(\|p\|², 1)`; `M^std = 1/2 = ½·M^F(0) = ½·1` | true | none |
| 2.4 `m_LP` of a field | `φ = √α v∗\|ψ\|²` | `‖∇(v∗ρ)‖² = ⟨ρ, −Δ(\|·\|⁻¹∗ρ)⟩ = 4π‖ρ‖²`, `m_LP = (2/3)·4πα‖ψ‖₄⁴ = (8πα/3)‖ψ‖₄⁴`; kernel of `(−Δ)^(−1/2)`: `(2α/3)‖ψ‖₄⁴`; `v/G = π^(−3/2)·2π² = 2√π` | true | none |
| 3.1 `I_T` | Lipschitz path; Wiener mean; `cB` | integrand `≥ e^(−T)/(L\|t−s\|)`, integral `∞`; `E I_T ≤ 2T√(2/π)Γ(1/2) = 2√2T`; `I_T(cB) = I_T(B)/c` | true | none |
| 3.2 regularised kernel | `(\|x\|²+ε²)^(−1/2) = \|·\|⁻¹ ∗ ρ_ε` | `−Δ(\|x\|²+ε²)^(−1/2) = 3ε²(\|x\|²+ε²)^(−5/2)`; mass `3ε²∫₀^∞r²(r²+ε²)^(−5/2)dr = 3ε²/(3ε²) = 1` | true | none |
| 3.2 Lean statement (headline) | `α = 0`; diagonal `s = t`; `P` | `exp 0 = 1` integrable; `a/0 = ⊤` on a null set; `IsBrownian` forces `IsProbabilityMeasure P` and a.s. continuous paths (pinned file) | true | none |
| 3.3, 3.4 | Brownian, `√c·B`, bridge; `α = 0`; `Q_(2α,T) = P̂_(α,T)` | `σ² = 1, c, 0`; `E₀^F(P) = min(\|P\|²/2, 1)`, `m_eff = 1`; standard form `1/2` | true | C03 sentence: `M^F(α) = 2m_eff^sc(√2α)` from `m^sc(β) = ½M^F(β/√2)` |
| 4.1 positive energy | `f ↦ f∘r(−t)` on `L²(S¹)`; Hardy space | `zⁿ ↦ e^(−int)zⁿ`, `L₀ = −n` (not positive); `L₀ = n ≥ 0` on `n ≥ 0` | true | none |
| 4.2 uniqueness of vacuum | `A ⊕ A` on `H₀ ⊕ H₀` | invariant vectors `(Ω,0)`, `(0,Ω)`; generated algebra `B(H₀) ⊕ B(H₀)`, `(Ω,Ω)/√2` cyclic | definition excludes it | C04 locator |
| 4.5 index | `ℂ ⊂ M_n`, `h = diag(1/5,4/5)`; PP constant | `Tr(h⁻¹) = 5 + 5/4 = 25/4`; `tr(p) = 1/n` on rank one, KLM index `n` vs Kosaki `n²` | true | none |
| 4.5 `N ⊗ 1 ⊂ N ⊗ M_n` | bimodularity | `E(1⊗m) ∈ (N⊗1)′ ∩ (N⊗1) = ℂ`; `Ind(id ⊗ Tr(h·)) = Tr(h⁻¹) ≥ n²`, equality at `h = 1/n` | true | C06: proof completed |
| 4.9 factoriality Check | irreducible inclusion | `Z(A(E)) ⊆ A(E)′ ∩ A(E′)′`, `Z(A(E′)′) = A(E′)′ ∩ A(E′) ⊆ A(E)′ ∩ A(E′)′` | true | none |
| 4.10 tensor μ-index | irreducibility of the tensor inclusion | `(A⊗B)(E) ∨ (A⊗B)(E′) ⊇ B(H_A)⊗1, 1⊗B(H_B)`; unique expectation `E_A ⊗ E_B`, `μ = μ_Aμ_B` | true given the two recorded results | none |
| 5.1 unitarity | Virasoro `c < 0`; `ν` | `[L₂, L₋₂] = 4L₀ + c/2`, `‖L₋₂Ω‖² = c/2`; `(L₂ν\|Ω) = c/2` vs `(ν\|L₂Ω) = 0` | true | none |
| 5.2 energy bound constant | `L(1/2, 0)`, `ν = L₋₂Ω`, `n = 0` | `‖L₀ν‖ = 2‖ν‖ > √(1/4)·3‖ν‖ = 1.5‖ν‖` | Check true | none |
| 6.1–6.2 Husimi integral (headline) | `M = 0`; `N = 1`; qubit | `1 = 1/C(N−1, 0)`; `1 = 1/C(M, M)`; `∫\|R₁₁\|²dR = 1/2` | true | none |
| 6.3 Wehrl entropy | qubit; `Φ(t) = t`; maximally mixed | `2∫₀¹(−t log t)dt = 2·1/4 = 1/2`; `1/dim`; `Φ(1/dim)` | true | none |
| 7.1 parity | `ξ₁ + ξ₂ξ₃ξ₄`; `ξ₁ξ₂ + ξ₃ξ₄` | odd square `0`; even square `2ξ₁ξ₂ξ₃ξ₄`, cube `0` (`⌊4/2⌋ + 1 = 3`) | true | none |
| 7.2 functions of even elements | `√(1 − 2ξη)`, `(1 − ξη)⁻¹` | `1 + ½(−2ξη) = 1 − ξη`; `1 + ξη` | true | none |
| 7.3 Gaussian (headline) | one site; two sites | `exp(Aξη) = 1 + Aξη`; `S²/2` top coefficient `A₁₁A₂₂ − A₁₂A₂₁` (`ξ₂η₁ξ₁η₂ = −ξ₁η₁ξ₂η₂`) | true | none |
| 7.3 Pfaffian (headline) | `Fin 0`, `Fin 2`, `Fin 3`, `Fin 4` | `1 = pfaffian_of_isEmpty`; `A₁₂`; odd: `0 = pfaffian_eq_zero_of_odd_card`; `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` | true | none |
| Lean `berezin` order | `θ_(i₁)⋯θ_(i_m)` | reversed list product applies `∂_(i₁)` first; value `1` | agrees with 7.3 | none |

## Filed text

The filed text is board issue #41469 (`filed.md`): 21 definitions under its Layers 1–4, and the
scope, builds-on, rules, why and sources paragraphs.

| Filed entry | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | Summary; Scope and ownership; QuantumFoundations §§8.5–8.6 | reworded |
| Builds on | `*Needs:*` lines and Exact supplier contracts | reworded; "planned momentum and dispersion units" are QuantumFoundations §§8.5–8.6; "Mathlib (the circle, diffeomorphism groups, PSU(1,1))" followed to Mathlib `Circle`, GeometricTopology §3.1 and BallQuotientsAndComplexHyperbolicLattices §1.6 (see Doubts); SegalBargmannSpaceAndCoherentStates (an open pull request) cited by name and section |
| L1 Pekar functional | 1.1 (minimiser predicate and centred representative in 1.2) | moved and reworded; Checks 1–4 carried |
| L1 Fröhlich Hamiltonian | 2.1; fibres in 2.2 | moved and reworded; Checks 1–4 carried; "Total momentum operator" is QuantumFoundations §8.5 |
| L1 Landau–Pekar effective mass | 2.4 | moved; Checks 1–3 carried |
| L1 Retarded Coulomb interaction | 3.1 | same; Checks 1–3 carried |
| L1 Fröhlich polaron path measure | 3.2 | same; the filed target (exponential integrability) is stated in Lean; Checks 1–3 carried |
| L1 Effective diffusion coefficient | 3.3 | same; Checks 1–3 carried |
| L1 Pekar minimizer | 1.2 | moved and reworded; Lieb's theorem recorded, not assumed; Checks 1–3 carried |
| L1 Effective mass of the Fröhlich polaron | 3.4; energy–momentum form through 2.3 and QuantumFoundations §8.6 | moved and reworded; Check 2 as `min(\|P\|²/2, 1)` (plain slip, see Doubts); Spohn's theorem recorded as filed |
| L2 Conformal net | 4.2, with 4.1 | moved and reworded; Checks 1–3 carried |
| L2 Representation of a conformal net | 4.4 | same; Checks 1–3 carried |
| L2 Representation category | 4.6 | reworded; Checks 1–3 carried |
| L2 Split property | 4.7 | same; the "Equivalently" sentence recorded for nets of factors (see Doubts); Checks 1–3 carried |
| L2 Strong additivity | 4.8 | same; Checks 1–3 carried |
| L2 μ-index | 4.9, with the minimal index in 4.5 | corrected: C03. Filed "the minimal (Jones–Kosaki) index of the two-interval inclusion … It is defined for each E"; carried as "defined at each `E` for which `A(E)` and `A(E′)` are factors"; Checks 1–3 carried |
| L2 Completely rational conformal net | 4.10 | same; Checks 1–2 carried |
| L2 Conformal net of a strongly local VOA | 5.3, with 5.1 and 5.2 | moved and reworded; Carpi–Kawahigashi–Longo–Weiner theorem recorded with its simplicity hypothesis (see Doubts); Checks 1–3 carried |
| L3 SU(N) coherent state | 6.1 | same; Checks 1–4 carried; stated in Lean |
| L3 Husimi function | 6.2 | reworded: filed Check 1 is the section's target, stated in Lean; Check 2 with `M ≥ 1` (see Doubts); Checks 3–4 carried |
| L3 Wehrl entropy | 6.3 | same; Checks 1–4 carried |
| L4 Function of an even element | 7.2, with body and soul in 7.1 | same; Checks 1–3 carried |
| L4 Berezin integral | 7.3 | same; the Gaussian identity is a target stated in Lean, with the Pfaffian form; Checks 1 and 3 carried |
| Rules for this roadmap | numbered sections with Needs lines; own sections 4.1, 4.3, 4.5, 5.1, 5.2, 7.1; the four supplier units; Conventions "Formal statements" | reworded; "Suggested.lean declares the definitions … and the checks as statements" is carried as far as the acceptance-test rule allows |
| Why it matters | Summary; Downstream consumers | carried |
| Known sources | References | carried |

The filed "Why it matters for the library" opens with census statistics, not an end goal, and names
no roadmap for the papers' theorems; the Summary names those theorems as mathematics with no roadmap.

## Beyond the filed text

- Carried from the accepted package, unchanged in substance: the coupling-α Pekar family and the
  bounds `−α² ≤ e_Pek(α) < 0` (1.1–1.2); the `(κ, ν, γ)` Fröhlich forms, dilation law and classical
  replacement (2.1); fibre energies and rotation covariance (2.2); the energy–momentum effective mass
  and its unit relations (2.3); semicontinuity of `I_T` and the ordered-time half (3.1); own sections
  4.1, 4.3, 4.5, 5.1, 5.2, 7.1; the general coherent family and lower symbol (6.1–6.2); the Gaussian
  and Pfaffian Berezin integrals over any finite ordered index set (7.3); the Lean statements; the
  four supplier units.
- New in the port: the completed proof in the second Check of 4.5; the sentence relating the two
  effective masses in 3.4; the per-supplier contract subsections with their descriptions.

## Doubts about the filed text

Carried from the package, unchanged (each statement and status stays as filed except the plain slip):

- **Vacuum of a conformal net.** "A U-invariant unit vector Ω" for a projective `U` of `Diff₊(S¹)` is
  read as invariance under the unitary representation of `PSU(1,1)`: the vacuum ray is not
  `Diff₊(S¹)`-invariant when `c ≠ 0` (`‖L₋₂Ω‖² = c/2`, 5.1, Checks).
- **Carpi–Kawahigashi–Longo–Weiner theorem.** Theorem 6.8 there assumes `V` simple; without it the
  vacuum is not unique (5.3, Checks).
- **Split property equivalence.** Kawahigashi–Longo–Müger §2 gives it for nets of factors; recorded so.
- **Husimi Check 2 at `M = 0`.** False at `M = 0` (`u_ρ ≡ 1`); carried with `M ≥ 1`.
- **Effective-mass Check 2 (plain slip, corrected).** `E₀(P) = P²/2` holds for `|P| ≤ √2`; the fibre
  energy is `min(|P|²/2, 1)`; the effective mass is `1` either way.
- **Mathlib and `Diff₊(S¹)`, `PSU(1,1)`.** Mathlib at the pin has neither; the topological group of
  diffeomorphisms is pinned in Tau Ceti (`Diffeomorph.isTopologicalGroup`, consumed by
  GeometricTopology §3.1), and `PU(1,1) ≅ PSL(2, ℝ)` is BallQuotientsAndComplexHyperbolicLattices §1.6.
- **Spohn's theorem.** Carried as recorded; Spohn 1987 was not opened; the statement rests on its
  restatements in Dybalski–Spohn §1 (1.8) and Sellke §1.

## Untrusted text

Nothing in the package, the reviews, the supplier READMEs or the tool output asked for an action
outside this job.


Pull request: #8629 (roadmap/mathematical-quantum-theory-dictionary at 0c36527)
