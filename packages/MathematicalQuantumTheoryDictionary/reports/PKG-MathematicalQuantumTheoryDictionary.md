# Package report: PKG-MathematicalQuantumTheoryDictionary

The accepted design (review REV-DESIGN-MathematicalQuantumTheoryDictionary~3, accepted with two small
corrections C01, C02 and one format note N01) is written out as the roadmap folder:
`packages/MathematicalQuantumTheoryDictionary/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.MP"`, no `core` key: mathematical physics), `sources.toml`, the four supplier units
under `additions/` and `additions.json`. `design/plan.json` is unchanged: every `gaps` entry is
realised as a supplier addition, and none turned out to be stated already.

The README keeps the design's layers, sections, targets, Checks and worked examples. What changed:
the Summary (end goal first, four headlines with hypotheses, four neighbours), the Conventions bullet
on formal statements, `Lean:` sentences at 1.1, 3.1, 3.2, 6.1, 6.2, 7.1 and 7.3, one new API item
(the bounds `−α² ≤ e_Pek(α) < 0` in 1.1) with a computed Check, the Husimi integral made the target
of 6.2, the review notes, and every citation of a planned supplier section turned into a citation of
the unit written here. The full text of the four planned units left the supplier contracts and now
stands in `additions/`.

## Headline theorems

| headline | where | Lean |
|---|---|---|
| Pekar scaling: for `α > 0`, `e_Pek(α) = α²e_Pek(1)` and `−α² ≤ e_Pek(α) < 0` | 1.1 | stated: `pekarEnergy_scaling` (with `kineticEnergy`, `coulombEnergy`, `pekarEnergy`) |
| Exponential integrability of the retarded Coulomb interaction under Brownian motion in `ℝ³`, so the polaron partition function is finite (Bley–Thomas, Theorem 2.2) | 3.2 | stated: `integrable_exp_retardedCoulomb` (with `retardedCoulomb`) |
| The Husimi integral: for a density operator on `Sym^M(ℂ^N)`, the integral of `u_ρ` against Haar probability on `SU(N)` is `1/C(N + M − 1, M)` | 6.2 | stated: `integral_husimi` (with `symmetricTensors`, `coherentVector`, `husimi`) |
| Gaussian Berezin integral `= det A` | 7.3 | stated: `berezin_exp_gaussian` (with `grassmannGen`, `grassmannDeriv`, `berezin`) |
| Pfaffian Berezin integral `= Pf(A)` for antisymmetric `A` | 7.3 | stated: `berezin_exp_pfaffian` |
| Zero-coupling fibre energies `min(κ‖p‖², ν)`, effective mass `1/(2κ)`, and the unit relations between the standard, strong-coupling and Feynman forms | 2.2, 2.3 | not statable: no symmetric Fock space over `L²(ℝ³)`, no second quantisation, no creation or annihilation operators at the pins |
| Complete rationality is stable under tensor products, `μ_(A⊗B) = μ_Aμ_B` | 4.10 | not statable: no conformal net (no topological group `Diff₊(S¹)` with projective representations), no spatial tensor product of von Neumann algebras, no conditional expectation onto a von Neumann subalgebra and no index of one at the pins |

The two non-statable headlines are named, with what they lack, in the module docstring of
`Suggested.lean`. The Summary states the first four rows and the tensor-product row; the
zero-coupling fibre energies stay in Layer 2 and its guide.

## Elaboration

`lake env lean` on `packages/MathematicalQuantumTheoryDictionary/Suggested.lean`, run from the
content checkout, after building the one missing Tau Ceti object file with
`lake build TauCeti.LinearAlgebra.Matrix.Pfaffian.Basic`: **5 warnings, each `declaration uses
'sorry'`** (lines 84, 105, 149, 190, 199: the five theorems), no error and no other message.

- Header: `module`, then seven `public import` lines (Mathlib `Analysis.CStarAlgebra.Module.Constructions`,
  `Analysis.Fourier.LpSpace`, `LinearAlgebra.CliffordAlgebra.Contraction`, `RingTheory.Nilpotent.Exp`;
  Tau Ceti `LinearAlgebra.Matrix.Pfaffian.Basic`, `Probability.BrownianMotion.Vector.InnerProduct`,
  `Topology.Algebra.UnitaryGroup`). The list is `#min_imports` of a draft with `import Mathlib`,
  less three plain imports it also printed (`Mathlib.Tactic.Basify`, `Std.Internal.Order.Automation`,
  `Std.Tactic.BVDecide.Normalize.Prop`; the file elaborates without them), plus the Tau Ceti unitary
  group module, which supplies the compact topological group on which the measure of
  `integral_husimi` is Haar probability.
- `@[expose] public section`, namespace `TauCetiRoadmap.MathematicalQuantumTheoryDictionary`, no
  `set_option`, no sorry'd data: the definitions have real bodies on native carriers (lintegrals, an
  `EReal` infimum, a submodule with proved closure fields, a coordinate vector, an inner product,
  contraction, `algebraMapInv`).
- Binder check: a scratch file with `#check @` for all fifteen declarations was elaborated; each
  elaborated type was compared with its README statement. Every binder is in the declaration's own
  signature (no section `variable` except `{K : Type*} [RCLike K]`, which every Layer 7 type
  mentions). One change came from it: `grassmannGen` took `[DecidableEq ι]` after the index; the
  binder now comes first. The Pekar headline was strengthened from `⊥ < e_Pek(α)` to
  `−α² ≤ e_Pek(α)` so that the Lean statement has the README's generality.

## Review notes applied

- **C01 (2.2, attribution of `E(p) ≥ E(0)`): applied.** Now "(Dybalski–Spohn, (1.6), derived there
  from a Kato inequality in the paragraph after (1.10); attributed to Gross in Sellke, §1)".
  Witness: DybalskiSpohn20 line 89 ((1.6)) and line 129 ("follows from a Kato inequality for H
  [6]"); Sellke24 line 35 ("known since [Gro72]"). The manifest locator of DybalskiSpohn20 adds "the
  paragraph after (1.10)".
- **C02 (5.1, PCT operator): applied.** Now "an antilinear automorphism `θ` of the vertex operator
  algebra, an antilinear vertex algebra automorphism with `θν = ν`", citing §5.1 and Definition 5.2
  with the paragraph after Corollary 4.11. Witness: CKLW18 lines 1349–1352 (VOA antilinear
  automorphism: `g(ν) = ν`), line 1374 (invariance with a VOA antilinear automorphism), line 1379
  ("Since θ(ν) = ν"), line 1410 (Definition 5.2). Manifest locator of CKLW18 extended.
- **N01 (Mathlib name): applied.** `MeasureTheory.integral_fun_norm_addHaar` in 2.4 and in the
  supplier contracts.

## Supplier additions

All four `gaps` entries of the accepted plan are written as units; none is stated already by its
supplier, another roadmap, Mathlib or Tau Ceti (search below). `additions.json` has one record each.

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| `total-momentum` | QuantumFoundations | Layer 8: free particles and Euclidean-invariant Hamiltonians | 8.5 | Total momentum of a particle coupled to a bosonic field |
| `energy-momentum-effective-mass` | QuantumFoundations | same | 8.6 | The energy–momentum relation and the effective mass |
| `clark-ocone-brownian-rd` | WienerChaosAndMalliavinCalculus | Layer 7: the Brownian realization (prose) | 7.4 | The Clark–Ocone formula for a Brownian motion in ℝ^d |
| `tensor-operator-valued-weights` | Subfactors | Layer 2: Expectations, bases and the Jones tower | 2.7 | Tensor products of operator-valued weights, spatial derivatives and inverse weights |

- Ids: QuantumFoundations Layer 8 ends at `### 8.4` on main; its README mentions 8.5 only inside
  "Teschl, Theorem 8.5" and Teschl's theorem list (source numbering, no reason to skip).
  WienerChaosAndMalliavinCalculus Layer 7 ends at `### 7.3` (its only `7.4` is inside
  "2.7.4, p. 37"). Subfactors Layer 2 ends at `### 2.6`; `2.7` occurs only in Burns's
  "Definitions 2.2.6–2.2.7". No `.lean` units: none of the three suppliers states its layer's sections
  in `Suggested.lean` (QuantumFoundations states Layers 0, 2 and 7; WienerChaosAndMalliavinCalculus
  Layers 1–6, Layer 7 being prose; Subfactors Layer 3 only).
- Style: each unit is a `###` heading in its supplier's form (prose with "prove", a bullet summary,
  `*Needs:*`, `**Checks.**` in QuantumFoundations; "Target in prose", `*Proof route.*`, `*Needs:*`,
  `**Checks.**` with plain-text formulas in WienerChaosAndMalliavinCalculus; "Prove", bullets,
  `**Checks.**`, `*Needs:*` last in Subfactors). No record line, no gap wording.
- Sources: the units cite no source. The design's units cited Brooks–Seiringer Part II (§8.5),
  Dybalski–Spohn (§8.6) and Bley–Thomas (A.7) (§7.4), none of which is in the supplier's References;
  a package writes the unit alone, so each statement is derived from its needs line instead, the
  derivation written in the unit (the conjugation computation and the commutation theorem in §8.5,
  the Taylor argument in §8.6, the two-step route in §7.4, the three routes in §2.7). The manifest
  entries drop the `cited_for` items of the units.
- Changes from the design's planned text, all within the planned statements: §8.5 now gives the route
  of the decomposability statement (the commutant argument of QuantumFoundations §8.3 on `F`-valued
  functions, then `(L^∞ ⊗ 1)′ = L^∞ ⊗̄ B(F)` by VonNeumannAlgebras Layer 2 and §11.3), so its needs
  line adds §8.3, VonNeumannAlgebras Layer 2 and VonNeumannAlgebras §11.3; its consumer-shaped Check
  on the rescaled operators `a_α` was replaced by the joint-translation Check and the sign control on
  `Π`. §2.7 states the product law `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)` for factors (which 4.5 used to
  derive) and gains the Check `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)` of index `n²`. §7.4 gains the Check of the
  witness process (`E δ(u)² = T²/4 = E‖u‖²`).
- Worker check `additions.package_problems` (worker's python, against content main): **0 problems**.
- Scratch proof: a shared clone of content main at `04518f1`, the units applied with
  `additions.write_package`, the README copied in with the five `*Needs:*` title-form citations
  replaced by `QuantumFoundations §8.5`, `§8.6`, `WienerChaosAndMalliavinCalculus §7.4` and
  `Subfactors §2.7`, then the repository's `check_sections.py --base <main>`: the units land at
  QuantumFoundations lines 872 and 888 (before `### Examples`), WienerChaosAndMalliavinCalculus line
  692 (before `## Downstream consumers`), Subfactors line 482 (before `### Examples`); the id
  citations resolve. The only two lines it printed are `SegalBargmannSpaceAndCoherentStates §3.2` and
  `§3.3` "no roadmap has that name", because the plain clone lacks that open pull request, which the
  gate's own section check reads at its head (below). The clone was deleted.
- Citation form: on the five `*Needs:*` lines that use a unit (2.1, 2.2, 2.3, 3.2, 4.5) the unit is
  cited as `<Supplier> Layer N (its section on …, which this roadmap adds)`, because the gate's
  section check writes only this README over content main and applies no addition, so the id form
  comes out `UNRESOLVED` (first run of this package: 5 such lines). Prose, routes, Dependencies,
  Scope and the supplier contracts cite `QuantumFoundations §8.5`, `§8.6`,
  `WienerChaosAndMalliavinCalculus §7.4` and `Subfactors §2.7`. At the port the five lines can take
  the id form.

## Duplication sweep and ownership

Searched with `roadmaps grep` (README text of main and of the 485 open roadmap pull requests at
their heads), by object: Pekar, Fröhlich, Lee–Low–Pines, polaron, conformal net, Möbius covariant,
split property, strong additivity, μ-index, strongly local, energy bounds, smeared vertex, unitary
vertex operator algebra, Husimi, Wehrl, Berezin, Grassmann, effective mass, retarded Coulomb, minimal
index, Clark–Ocone, operator-valued weight(s), total momentum, coherent state. Results:

- No match anywhere: Pekar, polaron, Lee–Low–Pines, Möbius covariant, μ-index, retarded Coulomb,
  unitary vertex operator, smeared vertex.
- Conformal net: AffineLieAlgebraTensorCategories (open) line 642, a scope line; no definition.
- Split property: RelativisticQuantumFieldTheory, a reference title only. Strong additivity: an
  arithmetic-function notion of ProbabilisticAndMetricNumberTheory and the PVM sense in
  QuantumFoundations, other objects. Strongly local and energy bounds: other senses (sheaves; PDE
  energies; RelativisticQuantumFieldTheory's energy-bounded point fields of §4.4, another object).
- Husimi: the Glauber Example of SegalBargmannSpaceAndCoherentStates (open, Layer 3), cited in 6.2.
  Coherent states: SegalBargmannSpaceAndCoherentStates (Glauber), cited; none for `SU(N)`.
- Wehrl: only the author Wehrli. Berezin: TimeFrequencyAnalysis §4.4 (Berezin transform, cited) and
  "Berezin quantization"/"Berezin–Li–Yau" mentions; no Berezin integral. Grassmann: Grassmannians
  only.
- Effective mass: NoncompactQuantumSymmetry's layer masses, another object. Total momentum: N-body,
  hard-sphere and two-body classical or coordinate notions; none of a particle coupled to a field.
- Minimal index: Subfactors §2.5 (II₁ factors; cited) and CategoricalOperatorAlgebras (the
  `Ind(E_ρ) = d_ρ²` comparison, cited); finite-group "minimal index" elsewhere is another object.
- Clark–Ocone: WienerChaosAndMalliavinCalculus §7.3 only (real Brownian motion; the unit §7.4 is the
  `ℝ^d` form). Operator-valued weights: VonNeumannAlgebras §11.4, Subfactors §2.5,
  CategoricalOperatorAlgebras, FactorRigidity and NoncommutativeIntegration; none states the tensor
  product of operator-valued weights or inverse weights.
- Pinned libraries: Mathlib has no Fock space, no conformal net, no Berezin integral; Tau Ceti's Fock
  modules are the finite-dimensional spin-polarisation ones. `Matrix.pfaffian`,
  `SymmetricPower.finrank_eq_choose`, `TauCeti.Probability.IsBrownian`, `IsNilpotent.exp` and
  `MeasureTheory.Lp.fourierTransformₗᵢ` exist at the pins and are cited, not restated.
- Board packages: the board's package index lists none.

**Removals.** One API item moved out: 4.5's "tensor products of expectations" (`E₁ ⊗ E₂` and
`(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹`, hence `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)`) is now stated in Subfactors §2.7
and cited in 4.5 by a sentence after the API list. Nothing else was deleted: no statement of this
roadmap is stated by Mathlib, Tau Ceti or another roadmap.

**Ownership against open work.** The open pull requests were searched at their heads through the
tools above (all 485, not only the 118 listed). No declaration of `Suggested.lean` takes the name of
a declaration in another roadmap.

## What the README could not support

- Layers 2, 4 and 5 have no Lean statement (Fock space, conformal nets, conditional expectations,
  smeared vertex operators are missing at the pins); they are prose, as the Conventions say.
- The Pfaffian Gaussian Berezin integral (7.3 API) carries no literature locator: neither BBS19 nor
  BCHS21 states it (searched), and the README checks it at `n = 1` and `n = 2` against Tau Ceti's
  `Matrix.pfaffian`. The determinant form now cites BBS19, Exercise 11.3.3 (ii) (BBS19 lines
  7094–7104), in the variables `ξ = ψ̄`, `η = ψ`.

## Notions moved down from later roadmaps

None. Every supplier is on main, earlier in the merge order, or SegalBargmannSpaceAndCoherentStates,
an open pull request by another author that adds a new roadmap folder.

## Adversarial pass

Statements written or changed in this package, with the Lean statements. Absolute values in cells are
written `abs(…)`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 bounds `−α² ≤ e_Pek(α) < 0` (Hardy route) | Gaussian `ψ = π^(−3/4)e^(−abs(x)²/2)`; `α → 0⁺` | `‖∇ψ‖² = 3/2`; `∫abs(ψ)²/abs(x) = E 1/abs(X) = 2/√π ≈ 1.128 ≤ 2‖∇ψ‖ ≈ 2.449`; `D = √(2/π) ≈ 0.798 ≤ 2.449`; `t² − 2αt ≥ −α²` with equality at `t = α`; bound tends to `0 = e_Pek(0)` | true | API item added |
| 1.1 Gaussian trial Check | dilations `λ`; kernel of `(−Δ)^(−1/2)` | `(3/2)λ² − √(2/π)λ` minimal at `λ = √(2/π)/3`, value `−1/(3π) ≈ −0.1061`, inside `[−1, 0)` and above Pekar's `≈ −0.1085`; with `(4π)⁻¹` the value is `−1/(48π³)` | true | Check added (replaces the negativity Check, now in the API) |
| `kineticEnergy` (Fourier side) | same Gaussian, Mathlib's `𝓕` | `𝓕ψ(ξ) = π^(−3/4)(2π)^(3/2)e^(−2π²abs(ξ)²)`; `(2π)²·π^(−3/2)·(2π)³·3/(64π^(7/2)) = 3/2` | equals `‖∇ψ‖²` | none |
| `coulombEnergy`, `pekarEnergy` junk values | `D = ∞`; `K = ∞`; `α ≤ 0` | `D ≤ 2√K < ∞` on the infimum's domain, so `toReal` never truncates; `K = ⊤` excluded; `e(0) = 0` not attained, headline assumes `α > 0` | no junk reaches the statement | none |
| `pekarEnergy_scaling` (EReal) | `e(1) = −∞` hypothetically | `α²·(−∞) = −∞` would satisfy the scaling alone; the lower bound `−α² ≤ e(α)` excludes it | statement determines finiteness | strengthened from `⊥ <` |
| `retardedCoulomb` | constant path; `B_t = vt`; `T > 0` | integrand `e^(−abs(t−s))/0 = ⊤` everywhere, so `⊤`; `≥ e^(−T)/(abs(v)abs(t−s))`, not integrable, so `⊤` | matches 3.1 Check 1 | none |
| `integrable_exp_retardedCoulomb` | `α = 0`; Jensen; Brownian start | `exp 0 = 1`, integrable under a probability; `E I_T ≤ 2√2T`, so a.s. finite; `IsBrownian` has `cov(⟪u, W 0⟫) = 0`, so `W 0 = 0` a.s. | true, consistent | none |
| `integral_husimi` | `N = 1`; `N = 2, M = 1, ρ = e₁e₁*`; `N = 2, M = 2, ρ` the projection on `e₁⊗e₁`; antisymmetric `ρ` at `M = 2` | `SU(1)` trivial, `C(M, M) = 1`, integral `1`; `E abs(R₁₁)² = 1/2 = 1/C(2, 1)`; `E abs(R₁₁)⁴ = ∫₀¹t²dt = 1/3 = 1/C(3, 2)`; antisymmetric `ρ` gives `u ≡ 0`, not `1/3` | true; range hypothesis needed | none |
| 6.2 qubit Check | `μ = dR` against `dim H_M·dR` | `∫u dR = 1/2`; total mass `1/2` under `dR` | true | Check added |
| `berezin`, order of derivatives | one site; `∂_η` applied first | `∂_η∂_ξ(ξη) = 1`, `∂_η∂_ξ(ηξ) = −1`; reversed order gives `−1` on `ξη` | matches 7.3 Check 1 | none |
| `berezin_exp_gaussian`, generator order | `n = 1`; `n = 2`; order `Fin 2 ×ₗ X` instead of `X ×ₗ Fin 2`; `X` empty | `A`; `A₁₁A₂₂ − A₁₂A₂₁` (`ξ₁η₂ξ₂η₁ = −ξ₁η₁ξ₂η₂`); `ξ₁ξ₂η₁η₂ = −ξ₁η₁ξ₂η₂`, so that order gives `−det A` at `n = 2`; `det` of the empty matrix `1 = algebraMapInv 1` | true with the lexicographic `X × Fin 2` | none |
| `berezin_exp_pfaffian` | `m = 0`, `1`, `2`, `4` | `1 = Pf(∅)`; `A₁₁ = 0`, `∂_θ1 = 0`, no perfect matching, both `0`; `A₁₂ = Pf`; `A₁₂A₃₄ − A₁₃A₂₄ + A₁₄A₂₃` (`θ₁θ₃θ₂θ₄ = −θ₁θ₂θ₃θ₄`), the crossing matching signed `−1` in `Matrix.pfaffian` | true | README states the odd case |
| 2.2 attribution (C01) | source lines | DybalskiSpohn20 line 129 attributes (1.6) to a Kato inequality; Sellke24 line 35 to Gross | true | C01 |
| 5.1 PCT operator (C02) | `V = ℂΩ`; Virasoro `c < 0` | `θν = θ0 = 0 = ν`, Check 1 stands; `‖L₋₂Ω‖² = c/2 < 0` unchanged | true | C02 |
| 4.5 tensor law (now cited) | `N ⊗ 1 ⊂ N ⊗ M_n`; `ℂ ⊂ M₂ ⊗ M₂` | `1·n² = n²`; `(25/4)·4 = 25`, a sum would give `41/4` | true | moved to Subfactors §2.7 |
| §8.5 conjugation (unit) | `U = e^(ix·P_f)` and `e^(−ix·P_f)`; joint translation of `ψ ⊗ g` | `U(−i∇)U⁻¹ = −i∇ − P_f`, so `P_tot ↦ −i∇ ↦ p`; the other sign gives `−i∇ + 2P_f ↦ p + 2P_f`; `ψ(· + a) ⊗ g(· + a)` | true | Checks rewritten |
| §8.5 decomposability (unit) | `B = e^(ib·P_tot)`; `B = e^(ib·P) ⊗ 1` (the particle translated alone, which commutes with every joint translation) | `ΠBΠ⁻¹` is multiplication by `e^(ib·p)`; conjugation by `e^(ix·P_f)` takes `−i∇` to `−i∇ − P_f`, so `ΠBΠ⁻¹ = e^(ib·p) ⊗ e^(−ib·P_f)`, the decomposable `p ↦ e^(ib·p)e^(−ib·P_f)` | true | route added |
| §8.6 (unit) | `c + ‖p‖²/(2m)`; `‖p‖`; `‖p‖⁴`; `‖p‖ + ‖p‖²`; `‖p‖²(2 + sin(1/‖p‖))`; `P = 0` | `m`; `0`; `∞`; quotient `‖p‖/(2(1 + ‖p‖)) → 0`; quotient in `[1/6, 1/2]`; `σ = {0} × σ(H)` | true | none (design text) |
| §7.4 (unit) | `F = ‖B_T‖²`; `d = 2`, `u_t = B²_(t/2)e₁` | `dT + 2Σ∫B^j dB^j`; `E δ(u)² = ∫₀ᵀ t/2 dt = T²/4 = E‖u‖²` | true | witness Check added |
| §2.7 (unit) | `ℂ ⊂ M_m`, `ℂ ⊂ M_n`; `N ⊗ 1 ⊂ N ⊗ M_n` | `Tr(h₁⁻¹)Tr(h₂⁻¹) = 25` at the given `h_i`; `Ind(id ⊗ tr) = 1·n²` | true | Check added |
| Summary headlines | each against its section | Pekar (1.1), path measure (3.2), tensor products (4.10 with 4.3, 4.9 recorded), Husimi (6.2), Berezin (7.3): same hypotheses | agree | rewritten |

Context: every Lean statement carries its hypotheses in its own signature (`0 < α`; `IsBrownian`,
`0 ≤ α`, `0 < T`; `NeZero N`, Borel structure, probability and left invariance of `μ`, positivity,
trace `1` and range of `ρ`; antisymmetry of `A`). Generality: `RCLike K` is "`K = ℝ` or `ℂ`" of 7.1;
the Berezin statements are for any finite linearly ordered index set, as 7.3 now says; the Husimi
statement takes `ρ` on the full tensor power with range in the symmetric tensors, equivalent to a
density operator on `Sym^M(ℂ^N)` because a positive `ρ` with that range is `P₊ρP₊`; the path of
`retardedCoulomb` is defined on `[0, ∞)` and used on `[0, T]`, as the 3.1 `Lean:` sentence says.

## Checks run

Dependency check (`gate --depcheck … --movable`), on the final README:

    depcheck: 115 roadmaps, 526 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. (MathematicalQuantumTheoryDictionary is in the merge order after
CategoricalOperatorAlgebras.)

Section check (`gate --sections`), on the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)
    sections: 0 finding(s) against 04518f14cd8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

(The first run, with the id form on the five `*Needs:*` lines, printed five `UNRESOLVED` lines for
`QuantumFoundations §8.5` (twice), `§8.6`, `WienerChaosAndMalliavinCalculus §7.4` and
`Subfactors §2.7`, the package's own units; see "Citation form" above.)

Full gate on a scratch copy of the three roadmap files:

    gate MathematicalQuantumTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is the scratch copy not being a repository. Also: `additions.package_problems` 0;
`gates.manifest_text_problems` on `sources.toml` `[]`; `board.file_problems` `[]` for every
deliverable; the citation-sign check `depgraph.sign_problems` `[]`; no README paragraph with an
unbalanced code span; no table in the README.

## Sources

No source was fetched and no `needs-references.toml` was written: every locator added is in a text
the manifest records. Manifest changes: DybalskiSpohn20 locator adds "the paragraph after (1.10)",
its `cited_for` replaces the planned-unit item by 2.2; CKLW18 locator adds §4, the paragraph after
Corollary 4.11; BBS19 locator adds Exercise 11.3.3 (ii), `cited_for` 7.3 the Gaussian integral;
BleyThomas17 locator drops §3.3 and Appendix A.1, (A.7) (no longer cited), `cited_for` drops the
planned unit; BrooksSeiringer24 `cited_for` drops the planned unit. Witnesses for new locators:
DybalskiSpohn20 lines 89 and 127–129; CKLW18 lines 1349–1352 and 1410; BBS19 lines 7094–7104;
BCHS21 lines 289–305 (the `∂_η∂_ξ` order of (2.5), matched by `berezin`).

Facts new to the README and their citations: Hardy's inequality (CriticalDispersiveScattering §1.2,
the exterior bound with `R → 0`); the Gaussian trial value (computed); the Husimi integral
(Nicola–Riccardi–Tilli (2.3), with Schur's lemma of RepresentationTheory/CompactGroups §2.3); the
determinant Gaussian (BBS19, Exercise 11.3.3 (ii)). The Pfaffian Gaussian has no literature locator
(above).

## End goal

The filed "Why it matters for the library" opens with census statistics, not an end goal, and names
no roadmap for the papers' theorems. The Summary names the theorems the dictionary serves (the
Landau–Pekar formula, Sellke's bound, Gui's strong braiding, the Lieb–Solovej cases of equality, the
arboreal-gas transition) as mathematics, with no roadmap.

## Filed text

The filed text is board issue #41469 (`filed.md`): 21 definitions under its Layers 1–4, and the
scope, builds-on, rules, why and sources paragraphs.

| Filed entry | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | Summary; Scope and ownership; QuantumFoundations §§8.5–8.6 | reworded; the general momentum and effective-mass notions are the two QuantumFoundations units, as the filed text places them |
| Builds on | `*Needs:*` lines and Exact supplier contracts | reworded; "planned momentum and dispersion units" of QuantumFoundations are §§8.5–8.6, written here; the circle, `Diff₊(S¹)` and `PSU(1,1)` come from Mathlib `Circle`, GeometricTopology §3.1 and BallQuotientsAndComplexHyperbolicLattices §1.6 (see Doubts); "OperatorTheory/UnboundedOperators" is cited as UnboundedOperators; SegalBargmannSpaceAndCoherentStates (pr 3282) is cited by name and section |
| L1 Pekar functional | 1.1 (minimiser predicate and centred representative in 1.2) | moved and reworded; Checks 1–4 carried; filed Needs carried; the bounds `−α² ≤ e_Pek(α) < 0` added; the infimum stated in Lean |
| L1 Fröhlich Hamiltonian | 2.1; fibres in 2.2 | moved and reworded; Checks 1–4 carried; "Total momentum operator" is QuantumFoundations §8.5 |
| L1 Landau–Pekar effective mass | 2.4 | moved; Checks 1–3 carried |
| L1 Retarded Coulomb interaction | 3.1 | same, reworded; Checks 1–3 carried; stated in Lean |
| L1 Fröhlich polaron path measure | 3.2 | same; the filed target "finite, by the exponential integrability of I_T, a target" is the section's target, stated in Lean; Checks 1–3 carried |
| L1 Effective diffusion coefficient | 3.3 | same; Checks 1–3 carried |
| L1 Pekar minimizer | 1.2 | moved and reworded; Lieb's theorem recorded, not assumed; Checks 1–3 carried |
| L1 Effective mass of the Fröhlich polaron | 3.4; energy–momentum definition through 2.3 and QuantumFoundations §8.6 | moved and reworded; Check 2 carried as `min(abs(P)²/2, 1)` (plain slip, see Doubts); Spohn's theorem recorded as filed |
| L2 Conformal net | 4.2, with 4.1 | moved and reworded; vacuum read as invariant under the unitary representation of `PSU(1,1)` (see Doubts); Checks 1–3 carried |
| L2 Representation of a conformal net | 4.4 | same; Checks 1–3 carried |
| L2 Representation category | 4.6 | reworded; braided C*-tensor structure and rigidity recorded; Checks 1–3 carried |
| L2 Split property | 4.7 | same; the "Equivalently" sentence recorded for nets of factors (see Doubts); Checks 1–3 carried |
| L2 Strong additivity | 4.8 | same; Checks 1–3 carried |
| L2 μ-index | 4.9, with the minimal index in 4.5 | corrected: C03. Filed "the minimal (Jones–Kosaki) index of the two-interval inclusion … It is defined for each E"; carried as "defined at each `E` for which `A(E)` and `A(E′)` are factors"; independence of `E` recorded, as filed; Checks 1–3 carried |
| L2 Completely rational conformal net | 4.10 | same; Checks 1–2 carried, Check 2 through Subfactors §2.7's product law and the recorded irreducibility |
| L2 Conformal net of a strongly local VOA | 5.3, with 5.1 and 5.2 | moved and reworded; CKLW theorem recorded with its simplicity hypothesis (see Doubts); 5.1's PCT operator now fixes the conformal vector (C02 of the accepting review, the source's own definition); Checks 1–3 carried |
| L3 SU(N) coherent state | 6.1 | same; Checks 1–4 carried; stated in Lean in the coordinate model of the tensor power |
| L3 Husimi function | 6.2 | reworded: filed Check 1 (`∫u_ρ dμ = tr ρ = 1`, `∫u_ρ dR = 1/dim H_M`) is the section's target, stated in Lean, and a qubit instance takes its place among the Checks; Check 2 with `M ≥ 1` (see Doubts); Checks 3–4 carried |
| L3 Wehrl entropy | 6.3 | same; Checks 1–4 carried |
| L4 Function of an even element | 7.2, with body and soul in 7.1 | same; Checks 1–3 carried |
| L4 Berezin integral | 7.3 | same; filed Check 2's Gaussian identity is an API target (stated in Lean with the Pfaffian form) and its two-site value a Check; Checks 1 and 3 carried |
| Rules for this roadmap | 4.5, 6.2; own sections 4.1, 4.3, 4.5, 5.1, 5.2, 7.1; the four supplier units; every section numbered with its Needs line; the Conventions bullet on formal statements | reworded; "Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short" is carried as far as this brief's acceptance-test rule allows: the Lean file states the five headline theorems and the definitions they need, and the Checks stay in the README |
| Why it matters | Summary; Downstream consumers | carried |
| Known sources | References (the first six manifest entries) | carried |

## Beyond the filed text

- From the design, unchanged here: the coupling-α Pekar family and scaling (1.1–1.2); the `(κ, ν, γ)`
  Fröhlich forms, dilation law and classical replacement (2.1); fibre energies and rotation covariance
  (2.2); the energy–momentum effective mass and its unit relations (2.3); semicontinuity of `I_T` and
  the ordered-time half (3.1); own sections 4.1, 4.3, 4.5, 5.1, 5.2, 7.1; the general coherent family
  and lower symbol (6.1–6.2); the Gaussian Berezin integrals (7.3); the design's added Checks.
- New in the package: the bounds `−α² ≤ e_Pek(α) < 0` (1.1) with the Gaussian trial Check; the qubit
  Husimi Check (6.2); the statement of the Berezin Gaussians for any finite ordered index set and the
  odd case of the Pfaffian form (7.3); the Lean statements and definitions listed above; the four
  supplier units, with the routes and Checks described under "Supplier additions".

## Doubts about the filed text

Carried from the design, unchanged (each statement and status stays as filed except the plain slip):

- **Vacuum of a conformal net.** "A U-invariant unit vector Ω" for a projective `U` of `Diff₊(S¹)`
  is read as invariance under the unitary representation of `PSU(1,1)`; the vacuum ray is not
  `Diff₊(S¹)`-invariant when `c ≠ 0` (`‖L₋₂Ω‖² = c/2`, 5.1 Check 2; Gui §2.1 (e)).
- **CKLW theorem.** CKLW Theorem 6.8 assumes `V` simple; without it the vacuum is not unique (5.3
  Check 4).
- **Split property equivalence.** KLM §2 gives it for nets of factors; recorded so.
- **Husimi Check 2 at `M = 0`.** False at `M = 0` (`u_ρ ≡ 1`); carried with `M ≥ 1`.
- **Effective-mass Check 2 (plain slip).** `E₀(P) = P²/2` holds for `abs(P) ≤ √2`; the fibre energy is
  `min(abs(P)²/2, 1)`; the effective mass is `1` either way.
- **Mathlib and `Diff₊(S¹)`, `PSU(1,1)`.** Not in Mathlib at the pin; cited from GeometricTopology §3.1
  and BallQuotientsAndComplexHyperbolicLattices §1.6.
- **Spohn's theorem.** Carried as recorded; Sellke §1 and Dybalski–Spohn note the functional central
  limit theorem it rests on.

## Untrusted text

Nothing in the filed text, the reviews, the supplier READMEs, the open pull requests or the sources
read as an instruction.
