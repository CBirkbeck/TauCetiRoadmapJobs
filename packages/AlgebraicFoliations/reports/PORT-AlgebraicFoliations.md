# PORT-AlgebraicFoliations

- Branch: `roadmap/algebraic-foliations`, branched from `0a7d567`.
- Head commit: `a37228bbab35dca6010478177a42ef05650ddd67` ("AlgebraicFoliations: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/AlgebraicFoliations/{README.md,Suggested.lean,metadata.toml}`; nothing outside the folder.

## Build

`lake build TauCetiRoadmap.AlgebraicFoliations.Suggested`:

    ⚠ [18249/18250] Built TauCetiRoadmap.AlgebraicFoliations.Suggested (6.8s)
    Build completed successfully (18250 jobs).

9 warnings, each `declaration uses 'sorry'` (the nine theorems, lines 71, 86, 96, 111, 123, 139, 173, 194, 223); no other warning, no error.

## Gate

    gate AlgebraicFoliations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

    depcheck: 50 roadmaps, 227 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the AlgebraicFoliations roadmap: the algebraic and formal theory of foliations on integral schemes
locally of finite type over an arbitrary field (saturated subsheaves of the tangent sheaf closed under
the bracket), together with the commutative algebra of derivations and higher (Hasse–Schmidt)
derivations it rests on. Its headline theorems are Brown–Kuan's stable primary decomposition (every
associated prime of an ideal of a Noetherian ring stable under a higher derivation is stable, and the
ideal has a minimal primary decomposition by stable components, in every characteristic); Seidenberg's
theorem that a derivation preserving a domain containing `ℚ` preserves its complete integral closure,
with its higher-derivation form in every characteristic; the splitting of a complete local ring along a
parameter moved by a higher derivation and Zariski's lemma; the formal Jordan decomposition of a
derivation of a complete local algebra over a perfect field and the Poincaré–Dulac normal form; the
birational description of foliations by Lie–Rinehart subalgebras of `Der_k(K)` and, in characteristic
zero, by integrable subspaces of `Ω_{K/k}`; the stability of the Fitting ideals of `Ω_{A/k}` under every
derivation, in every characteristic; and Saito's freeness criterion for logarithmic derivations. On
these it states the canonical class, invariant subschemes and singular loci of foliations, and the
discrepancies and singularity classes of foliated pairs, which is the language of the foliated minimal
model programme (McQuillan; Cascini–Spicer; Druel). The singularity theory built on Layers 4, 9 and 11
(Seidenberg's reduction theorem on surfaces, the criteria for foliations by curves) is left to a
second part.

## Roadmaps this one depends on that are still pull requests

- JetSchemesAndArcSpaces (§0.2: Hasse–Schmidt derivations, the exponential of a derivation), checked at
  its head.
- LogCalabiYauPairs (§1.2: logarithmic forms along a normal crossing divisor and their comparison with
  `logDeRhamComplex`; §7.8 only in a remark of 10.3), checked at its head.
- FormalLagrangeInversion (§§3.1–3.2: the Jacobian at `0` and the formal inverse function theorem),
  checked at its head.

All three are new-roadmap pull requests of other authors; none is in the merge order, and the
dependency check reports no problem. MultiplierIdealsOfPairsAndPointSeparation (§9.10a) is **on main**,
in the RiemannHypothesisForDirichletLFunctions family folder
(`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation/`); the
accepted review listed it among the pull-request suppliers, which is not the case at `0a7d567`.
IntegralClosureOfIdealsAndReductions (open, new) is named only in Scope and ownership as the owner of
the integral closure of ideals; nothing is consumed from it.

Ownership against open pull requests was checked with `roadmaps grep` over all open heads and main (by
object: Seidenberg, Brown–Kuan, Zariski's lemma, Poincaré–Dulac, resonance, Saito, logarithmic
derivations, foliations, Hasse–Schmidt, Lie–Rinehart, saturation, derivation-stable ideals) and by reading
the closest roadmaps (JetSchemesAndArcSpaces, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation,
NashBlowups, PCurvature, ResolutionOfSingularitiesCharacteristicZero, DifferentialGeometry,
GeometricTopology). No second owner: the "Zariski's lemma" of LogCalabiYauPairs and of
AlgebraicModuliForArithmeticGeometryPartII §4.6 are different lemmas (divisors over a variety; fibres
of fibrations of surfaces); the logarithmic derivations of CrystallineCohomology CR.DDR.6.3 and
ComplexComparisonPartII are those of log structures and analytic `dlog`, not the module of 10.1; the
foliations of DifferentialGeometry Layer 4, GeometricTopology Layer 10 and LongitudinalIndexTheory are
smooth foliations of manifolds. No declaration of `Suggested.lean` shares a fully qualified name with a
roadmap I could read.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form: twelve declarations, of which three
definitions with real bodies (`IsHigherDerivationStable`, `coefficientJacobian`, `logDerivations`), each
needed to state a headline, and nine headline theorems; one `import Mathlib` plus
`TauCeti.RingTheory.FittingIdeal.Basic` (used, for `TauCeti.fittingIdeal`). The only change is the
docstring of `IsHigherDerivationStable`, which cited Brown–Kuan, Lemma 1 for the definition; that
lemma is about the extended map on `A⟦t⟧` (see C03 below), so the docstring now cites the README.

Headlines not statable at the pins, as the module docstring says and as I re-checked at the pins: the
birational description of foliations (no saturation of a submodule of a sheaf of modules, no bracket on
sections of `SheafOfModules.dual (relativeDifferentials)` in Mathlib or Tau Ceti; grep of
`Algebra/Category/ModuleCat/Sheaf` and `AlgebraicGeometry/Modules` in both), the integrability criterion
and the conormal and twisted-form correspondences (no de Rham differential on exterior powers of
Kähler differentials in either library), and Layer 11 (no foliations, no pullback of `ℚ`-Cartier Weil
divisors).

`#check @name` for all twelve declarations, elaborated once in a scratch copy: every hypothesis is in
the declaration's own signature (no section `variable` is used), and each elaborated type matches its
README statement. Nothing changed.

## Supplier replacements and duplication removals

No target was deleted: no statement of the package is in Mathlib or Tau Ceti at the pins, or owned by
another roadmap (library near-matches opened; the Loogle hits are unrelated). Changes:

- 0.2, localisation: the existence and uniqueness of the extension of a derivation to a localisation is
  Tau Ceti's `Derivation.extendOfIsLocalization` with `IsLocalization.eq_of_leibniz`
  (`TauCeti/RingTheory/Derivation/Localization.lean`); the item now cites both and keeps as its own
  target only the compatibility with brackets. Supplier contract updated.
- 9.3: the route cites Tau Ceti's `Derivation.leibniz_det` (Jacobi's formula,
  `TauCeti/RingTheory/Derivation/Determinant.lean`) for differentiating a minor; added to *Needs* and to
  the Tau Ceti contract.
- 4.1, 4.2: the formal inverse function theorem of FormalLagrangeInversion §3.2 is cited by section and
  in words instead of by its declaration name, since that roadmap is not on main.
- Scope and ownership: the deferrals that named a roadmap without a section now name it: DifferentialGeometry
  Layer 4, GeometricTopology Layer 10, IntegralClosureOfIdealsAndReductions Layer 1,
  ResolutionOfSingularitiesCharacteristicZero Layers 5 and 7, PadicDifferentialEquationsAndRigidCohomology
  Layer RD.1.

Library declarations checked at the pins: 80 names elaborated with `#check` in one scratch file
(Mathlib and the Tau Ceti modules with built oleans); the 16 Tau Ceti names whose modules have no olean
in this worktree were read in source with their namespaces (`Derivation.apply_eq_zero_of_isAlgebraic`,
which needs `[IsDomain S] [CharZero S]`; `Derivation.continuous_adic`; `Derivation.liftQuotient`, for a
derivation vanishing on the ideal; `Scheme.Hom.conductor`, `conductor_ideal`; `IdealSheafData.blowup`;
`relativeDifferentialsStalkEquiv`; `relativeDifferentialsGenericStalkEquiv`;
`LieDerivation.exists_isNilpotent_isSemisimple`, over an algebraically closed field;
`TauCeti.Algebra.conductor`, `mem_conductor_iff`; `TauCeti.IsRegularLocalRing.free_of_isReflexive`, for
`ringKrullDim A ≤ 2`; `mem_stableDerivations_mul`, `_pow`; `Derivation.leibniz_det`;
`IsLocalization.eq_of_leibniz`). Quoted at the pin: `Submodule.associatedPrimes N` is the set of primes
of the form `√(N : x)` (no Noetherian hypothesis; for Noetherian `A` these are the associated primes of
`A/N`); `Submodule.IsMinimalPrimaryDecomposition` has fields `inf_eq`, `primary`, `distinct` (radicals)
and `minimal`; `IsAlmostIntegral R s` is `∃ r ∈ R⁰, ∀ n, r • s ^ n ∈ range`.

Cross-roadmap citations resolved: on main, NashBlowups §§4.2–4.4, DiophantineApproximationAndTranscendence
§5.4 (the dimension of `Ω_{E/C}`) and §5.6 (de Rham differential, `lieDerivativeOneForm`,
`_eq_cartan`, `_evaluate`), FormalLaurentPuiseux §§1.4, 1.6, SchemeAndStackFoundations §§0.6 (all five
names), 0.30, 3.4, 4.17, PurityForFlatCohomology §7.4, DynamicalDegreesOfRationalMaps §1.1,
AlgebraicModuliForArithmeticGeometry §9.10 (`logDeRhamComplex`), CrystallineCohomology §CR.5.1,
AlgebraicModuliForArithmeticGeometryPartII §0.7, K3Surfaces §0.2, PCurvature §§0.2–0.3,
VectorBundlesAndIsocrystals ("Saturation and torsion degree on the geometric curve"),
MultiplierIdealsOfPairsAndPointSeparation §9.10a, and the five Scope sections above; at the open heads,
JetSchemesAndArcSpaces §0.2, LogCalabiYauPairs §§1.2, 7.8, FormalLagrangeInversion §§3.1–3.2. The
`roadmaps resolve` run on the final README finds nothing unresolved.

## Review remarks applied

- C01: 8.2 now states the bijection with integrable subspaces for `X` integral and locally of finite
  type, with the cusp as witness that normality is not used, and assumes normality only for `N*_F`
  and `N_F`; this is what the Summary and 8.4 use.
- C02: Conventions cite Brown–Kuan, Preliminaries, p. 401, for the definition and §I, pp. 401–402, for
  `τ_δ`; 1.1 cites §I, pp. 401–402, for the group of higher derivations.
- C03: 1.1's bullet is now "`I` is `δ`-stable iff `τ̃_δ(I⟦t⟧) ⊆ I⟦t⟧`", with the reason it needs no
  Noetherian hypothesis and the remark that Brown–Kuan state it for the extended ideal.
- C04: already in the package text ("is outside this roadmap; a second part … would contain"); kept.
- C05: locators added to 4.2 (Cascini–Spicer 2025, §2.7 for `D(mʲ) ⊆ mʲ`, §2.8 for the induced map on
  `m/m²`) and to 9.2 (Seidenberg 1966, §3, the corollaries), as the review read them
  (cascSpicer2025 lines 565–566 and 597–598; seidenberg1966 lines 107–115); I did not reopen these
  extractions. `sources.toml` is not part of the port.
- N01: the quotient item of 4.4 is for a proper `D`-stable ideal.
- N02: every README line longer than 112 characters rewrapped.

## Fixes from my own reading as an upstream reviewer

- 1.3: "`N⟦t⟧` is nilpotent because `N` is finitely generated" gave the wrong reason; now "since
  `Nᵏ = 0` gives `N⟦t⟧ᵏ ⊆ Nᵏ⟦t⟧ = 0`" (finite generation is what makes `N` nilpotent).
- 7.1: `(T_X)_η = Der_k(K)` was attributed directly to `relativeDifferentialsGenericStalkEquiv`, which
  identifies the generic stalk of `Ω_{X/k}`, not of its dual; the bullet now adds that the dual of the
  finitely presented `Ω_{X/k}` commutes with stalks.
- 8.1: "integrable" was used in 8.2 without a definition; 8.1 now defines `W` integrable when `W^⊥` is
  closed under the bracket.
- 9.3: the route ("lift `L_D` to an additive `∇` …, minors of relation columns") was too vague to check;
  it now writes the derivative of the Jacobian presentation as `GJ − JB` modulo `I`, from
  `[D̃, ∂/∂x_i] = −Σ_r ∂D̃(x_r)/∂x_i · ∂/∂x_r`, and differentiates each minor by Jacobi's formula,
  each term being a minor of `J` with one row or column replaced, hence a minor or zero.
- 2.1: the binomial step names its terms (`E(dαⁱ)·dα^{n−i}`), which is what makes each term integral.
- 4.4: the missing verb in the statement ("induced by `D_S` and `D_N` are semisimple and nilpotent").

## Adversarial mathematics pass

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Bracket convention | `[∂_x, x∂_x]` on `k[x]` at `x` | `∂_x(x) − x·∂_x(1) = 1`; other order `−1` | holds | none |
| Higher-derivation witness | exponential of `d/dx`, `x²` | `(x+t)² = x² + 2xt + t²`, `δ_2(x²) = 1`; `(d/dx)²(x²) = 2` | holds | none |
| Linear part vs Jacobian | `y∂_x` on `k⟦x,y⟧` | `D̄ = [[0,0],[1,0]]` in `(x̄,ȳ)`; Jacobian of `(y,0)` is `[[0,1],[0,0]]`, transpose | holds | none |
| Codimension convention | `k = 𝔽_p(s)`, `k[x]/(x^p − s)` | `dim X = 0`, `dim_K Der_k(K) = 1` (`D(x)` free since `d(x^p − s) = 0`) | holds | none |
| Canonical divisor sign | `ℙ¹`, `θ = ∂_x`, `u = 1/x` | `∂_x = −u²∂_u`, `div θ = 2[∞]`, `K_F = −2[∞]`, `deg = −2 = deg K_{ℙ¹}` | holds | none |
| 0.1 colon, saturation | general; `x∂_x + (x+y)∂_y` | `aD(y) = D(ya) − yD(a)`; `s²D(a) = sD(sa) − saD(s)`; `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y) = x + y ∉ (x², y)`, `∂_y(xy) = x ∉ (x², xy)` | holds | none |
| 0.2 Checks | `x ↦ y²`; `k[x]`, `I = (x)` | `1 = 2yD(y)`, `D(y) = 1/(2y) ∉ k[y]`; `D̂ = d/dx` on `k⟦x⟧` | holds | localisation cites Tau Ceti |
| 0.3 | `x = t², y = t³`; `𝔽_p(t)` | `∂y/∂x = 3x²/(2y) = 3t/2 = 3t²/(2t)`; `d(t^p) = 0` | holds | none |
| `IsHigherDerivationStable` | `I = ⊥`, `⊤`; Taylor on `𝔽_p[x]`, `(x^p)` | `coeff n (τ 0) = 0`; trivially `⊤`; `δ_p(x^p) = 1 ∉ (x^p)`, `δ_1(x^p) = 0` | holds | docstring locator |
| 1.1 twist and inverse | composition, `δ⁻¹` | `τ̃_δ∘τ̃_δ′(a) = Σ_n (Σ_{i+j=n} δ_iδ′_j)(a)tⁿ`; `δ⁻¹_n + Σ_{i≥1} δ_iδ⁻¹_{n−i} = 0`; `tⁿ`-coefficient of `τ̃_δ(Σ a_j tʲ)` is `Σ_{j≤n} δ_{n−j}(a_j)` | holds without Noetherian | C03 |
| 1.2 saturation for higher derivations | induction | `s′s·δ_n(a) = s′δ_n(sa) − Σ_{i≥1} δ_i(s)·s′δ_{n−i}(a) ∈ J` with `s′ = Π s_j` | holds | none |
| 1.2 Checks | `𝔽_p[x]`, `(x^p)`; `ℚ[x]`, `x²d/dx` | `(x)` not `d/dx`-stable; `D(x) = x²`, `D(x³) = 3x⁴` | holds | none |
| 1.3 nzd + nilpotent | `ℤ/4`, `2 + t` | `(w+n)g = 0`, `m` maximal with `nᵐg ≠ 0` gives `w·nᵐg = 0`, contradiction; `2 + t` nzd | holds | reason for `N⟦t⟧` nilpotent fixed |
| `stable_associatedPrimes_and_primaryDecomposition` | `I = ⊤`; zero ring; field, `I = 0`; `(x², xy)` | `Ass = ∅`, `t = ∅`, `inf ∅ = ⊤`; no primes, `t = ∅`; `Ass = {0}`, `t = {0}`; `(x) ∩ (x,y)²` stable, `(x) ∩ (x², y)` has unstable `(x², y)` | holds | none |
| 1.4 route, `Q_i` | `Q_i = (I + P_iⁿ)^{A∖P_i}` | stable (sum, power, saturation); `P_iA_{P_i}`-primary; `I ⊆ ⋂Q_i ⊆ ⋂q_i = I` | holds | none |
| `derivation_mem_completeIntegralClosure` | `A = K = ℚ`; cusp `ℚ[t²,t³]`, `t d/dt` | `D = 0`; `D(t) = t ∈ ℚ[t] = A′`; `t`-power coefficient of `d·E(d)(Eα − α)ⁿ` is `d²(Dα)ⁿ` | holds | route terms named |
| 2.2 char `p` example | `y^p = x^p + x^{p+1}`, `D(x) = 0`, `D(y) = 1` | `D(y^p − x^p − x^{p+1}) = py^{p−1} = 0`; `(y/x)^p = 1 + x`; `D(y/x) = 1/x ∉ F[x]` | holds | none |
| Layer 2 example, char 2 | `D(t) = t⁻²` | `D(t²) = 2t·t⁻² = 0`, `D(t³) = 3 = 1`, `D(t) ∉ k[t]`, `D(t³) ∉ (t², t³)` | holds | none |
| `higherDerivation_mem_completeIntegralClosure` | char 2, `𝔽_2[t²,t³]`, Taylor | `(t+s)³ = t³ + t²s + ts² + s³`, whose `s²`-coefficient `t ∉ A`: hypothesis fails, no conflict | holds | none |
| `exists_powerSeries_equiv_of_higherDerivation` | field `O`; `ℤ_p`, `x = p`; `k⟦y⟧`, `x = y^p` | `x = 0`, `δ_1(0) = 0` not a unit; any `ℤ`-derivation kills `p`; `δ_1(y^p) = 0`; all vacuous. Proof sketch: `τ_x` idempotent, `ker τ_x = xO`, `O = O₁ ⊕ xO`, injectivity from `O₁ ∩ xO = 0` and `x` nzd | holds, non-Noetherian too | none |
| 3.1 Checks | `τ(x) = x+t`, `τ(y) = y+t²`; Example 2 | `O₁ = k⟦y + x²⟧`; comparing `y^q`-coefficients of `y^q = x^q + x^{q+1}`: `a_0^q·a_q = 1` with `a_0 ∈ m` | holds | none |
| `exists_powerSeries_equiv_ker_derivation` | `ℚ⟦x⟧`, `d/dx`; `(1+x)∂_y` | `ker = ℚ`; `ker = k⟦x⟧`; `D′(Σ(−x)ⁱD′ⁱa/i!)` telescopes to `0` | holds | none |
| 4.1 Check | `y_1 = x_1+x_2`, `y_2 = y_1 + x_1²` | Jacobian `[[1,1],[1,1]]`, det `0` | holds | none |
| `coefficientJacobian` | `y∂_x`; `x∂_x + (2y+x²)∂_y` | entry (x,y) `= 1`; `diag(1,2)`, `x²` absent | holds | none |
| 4.3 Checks | `k[x]/(x³)`, `x d/dx`; `(x+x²)d/dx` | `D²(x²) = 4x² ≠ 2x² = 2D²(x)x`; `D(x²) = 2x² + 2x³ = 2x²`, eigenvalues `0,1,2` | holds | none |
| `existsUnique_formalJordanDecomposition` | `O = k`; `j = 0, 1`; `(x+y)∂_x + y∂_y`; `x∂_x + (2y+x²)∂_y`; `x²∂_x` | `p = (0,0)`; `O/⊤ = 0`, `O/m = k` with map `0`; `D_S` Euler, `D_N = y∂_x`; `[D_S, x²∂_y] = (2 − 2)x²∂_y = 0`; `D = D_N` | holds | N01, verb |
| Layer 4 example resonances | `λ = (1,3)` in chars `0, 2, 3, 5` | degree-2 values `⟨P,λ⟩ = 2, 4, 6`; char 3: `xy∂_x` (`1`), `y²∂_y` (`0`); char 5: `y²∂_x` (`6 = 1`); `D(y+x²) = 3(y+x²)` | holds | none |
| 5.2 bracket and commutant | `[S, x^P∂_i]` | `[S,E](x_i) = Σ_P (⟨P,μ⟩ − μ_i)c_{P,i}x^P` | holds in every characteristic | none |
| `exists_formalCoordinates_poincareDulac` | `n = 0`; `n = 1`, `λ ≠ 0` and `λ = 0`; `P = 0`; char `p`, `(x + x^{p+1})∂_x` | `charpoly = 1`; `D ~ λx∂_x` (`mλ = λ ⇒ m = 1`); `μ = 0`, every monomial resonant; `φ` local so `coeff 0 (N x_i) = 0`; `[x∂_x, x^{p+1}∂_x] = p·x^{p+1}∂_x = 0` | holds | none |
| 5.1, 5.2 Checks | `x∂_x + (3y+x²)∂_y`; `ℝ`, `−y∂_x + x∂_y`; `λ = (1,−1)` | `y_2 = y + x²`; eigenvalues `±i ∉ ℝ`; resonant `(m+1,m)`, `(m,m+1)`; char `p`: `p + 1 = 1` | holds | none |
| 6.1 Checks | `O·(x,0) ⊆ O²`; `O·(x,y)` | saturation `O·(1,0)`; `(a,b) ↦ ay − bx` has kernel `O·(x,y)`, image `(x,y)` | holds | none |
| 7.1 Check | cusp | `T_X(X) = (t⁻¹A ∩ t⁻²A)·d/dt = t·k[t]·d/dt` | holds | generic stalk wording |
| 7.2 Check | `O∂_x ⊕ O(∂_y + x∂_z)` | generic span meets `O³` in `F`; `[∂_x, ∂_y + x∂_z] = ∂_z` | holds | none |
| 7.5 toric Check | cone `(1,n),(1,n+1)` | `⟨(1,n),(n+1,−1)⟩ = 1`, `⟨(1,n+1),(−n,1)⟩ = 1`; `dx∧dy = uⁿv^{n+1}du∧dv`; order `−n` along `V(u)` | holds | none |
| 8.1 convention and Checks | `x dy`; `dz − y dx` | `dω(∂_x,∂_y) = 1 = ∂_x(x)`; `ω∧dω = dz∧dx∧dy`; `[∂_y, ∂_x + y∂_z] = ∂_z`, `ω(∂_z) = 1` | holds | `integrable` defined |
| 8.2 bijection without normality | cusp `k[t²,t³]` | codim 0: `T_X ↔ 0`; codim 1: `0 ↔ Ω_{K/k}` | holds | C01 |
| 8.3 Check | `x∂_x + y∂_y` | `(y dx − x dy)(x∂_x + y∂_y) = 0`; zero locus origin; `x(y dx − x dy)` vanishes on `x = 0` | holds | none |
| 8.4 Checks | `(x,y) ↦ x`; `t ↦ t^p` | pullback of `K dx` has annihilator `⟨∂_y⟩`; `d(t^p) = 0` | holds | none |
| 9.1 Checks | `O∂_x`; `𝔽_p(s)`, `x^p − s`; cusp | `∂_x(y) = 0`, `∂_x(x) = 1`; `d/dx(x^p − s) = 0`; `tg(t²f)′ = t²(2gf + tgf′)` | holds | none |
| `fittingIdeal_kaehlerDifferential_stable` | `A = k`; `k[x]/(x²)` chars `≠2` and `2`; cusp chars `0, 3, 2` | `Ω = 0`, all `Fitt = A`; `Fitt_0 = (x)`, `2xD(x) = 0 ⇒ D(x) ∈ (x)`; char 2: `Ω` free, `Fitt_0 = 0`; `(x², y)`, `(y)`, `(x²)`, each stable; `D̃(J) ≡ GJ − JB` | holds in every characteristic | route made explicit |
| 9.4 Checks | `x∂_x + y∂_y`, `y = xt`; `∂_x` | `∂(t) = t − t = 0`, lift `x∂_x`; `∂_x(y/x) = −t/x` | holds | none |
| 9.5 Checks | `x∂_x + y∂_y`; `x²∂_x + y∂_y` | ideal `(x,y)`; ideal `(x², y)`, `Sing⁺` the origin | holds | none |
| 9.6 reduced notions | `(1,1)`, `(1,−1)`, `(0,1)`, `(2,3)` | ratio `1 ∈ ℚ_{>0}`; `−1`; one zero; `2/3 ∈ ℚ_{>0}`, `3/2, 2/3 ∉ ℤ` | Seidenberg ⇒ Mattei–Moussu in all cases | none |
| 10.1 Checks | `V(xy)`; `𝔽_p(s)`, `x^p − s` | `∂_x(xy) = y`; `xy·d(dx/y) = (x/y)dx∧dy`; `h·d(1/h) = −dh/h = 0`, `h·h⁻² = h⁻¹`; det of `d/dx` is `1 ∉ (h)` | holds | none |
| `free_logDerivations_iff` | `h` unit; `n = 0`; cusp char 0; `xy`; perfect char 2 cusp; `𝔽_p(s)`, `x^p − s` | `logDerivations = Der`, `v = b`, det `1`; empty det `1`; `det[[2x,3y],[2y,3x²]] = 6x³ − 6y² = −6h`; det `xy`; `(a∂_x + b∂_y)(h) = ax²`, basis `h∂_x, ∂_y`, det `h`; `h·d/dx` has det `h` but spans `h·Der ≠ Der` (why `PerfectField`) | holds | none |
| 10.4 Check | `O∂_x`, `V(xy)` | `f∂_x(xy) = fy ∈ (xy)` iff `x ∣ f` | holds | none |
| 11.1 Checks | blow-up, `y = xt` | `dx∧dy = x·dx∧dt`, `a = 1`; radial lift `x∂_x`, `a = −1`, `ε = 1`; saddle lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0`; `Δ = ½V(x)`, `a = −½` | holds | none |
| 11.2, 11.3 Checks | `T_{𝔸²}`, `Δ = V(x)`; radial crepant pullback | `a(E) = 1 − 1 = 0`, minimal discrepancy of a smooth pair with one reduced component `0`; `K_G = −E`, `Γ = E`, `a(E,G,Γ) = −1` | holds | none |

Context (step 2): the `#check` run shows every standing hypothesis (`IsNoetherianRing`, `IsDomain`,
`Algebra ℚ`, `IsAdicComplete`, `PerfectField`, `IsLocalRing`, `Algebra.EssFiniteType`,
`Algebra.FormallySmooth`, `Algebra.FiniteType`) in the signature of the declaration that needs it.
Generality (step 3): README and Lean agree item by item (2.1 a `ℤ`-derivation of `K`; 3.1, 3.2
`IsAdicComplete` without Noetherian; 4.4 perfect `k`, Noetherian complete local, residue field `k`; 5.2
`D(m) ⊆ m` as `constantCoeff (D (X i)) = 0`, equivalent since `m = (x_1, …, x_n)`; 10.2 perfect `k`,
local, essentially of finite type, formally smooth).

## Unresolved

- None blocking. The locators added for C05 and C02 rest on the accepted review's reading of the
  extractions; I did not reopen them. Seidenberg 1967, Seidenberg 1968, Zariski 1965, Matsumura 1986,
  Bogomolov–McQuillan 2016 and McQuillan–Panazzolo 2013 remain unread attributions, as in the review.
- The worker's merge-order paragraph should name JetSchemesAndArcSpaces, LogCalabiYauPairs and
  FormalLagrangeInversion as pull requests this one waits for.
- No suspicious passage was found in the text read.


Pull request: #4690 (roadmap/algebraic-foliations at a37228b)
