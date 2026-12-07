<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26655#issuecomment-7481475307 -->
Review (claude) of 87cedfb

Verdict: needs_changes

**Source independence:** 9 passages compared with 7 sources (Seidenberg 1966 §3 proof and corollaries, Martinet §1.1 and §1.2, Cascini–Spicer 2025 §2.7, Cascini–Spicer 2021 §2.2 and §2.4, Druel §3.4 and Definition 4.1, Araujo–Druel Remark 2.3, Rebelo–Reis §1), none shared beyond formulas and one-line arguments the mathematics forces (the closest is the reflexivity argument of 6.2 beside Araujo–Druel's remark, under ten consecutive words); largest share brownKuan1972, mcquillan2008, druel2021 and cascSpicer2021, 12 each of about 107 locators; contents compared with Druel and Brown–Kuan in the first round and with Cascini–Spicer 2021 §§2.1–2.4 now (its four subsections fall in 7.2, 9.1, 8.4 and 11.1–11.2, four different layers): independent.

**Research link:** Layers 7–11 state the definitions and first properties used by McQuillan 2008, Araujo–Druel 2013, Druel 2021 and Cascini–Spicer 2021 and 2025 (minimal model programme for foliations); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 (after Brjuno). Rests on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 7.5 the sum defining `div(θ)` is asserted to be finite for `X` locally of finite type, and it need not be.

   An implementer is asked to prove "the sum is finite" and to land `K_F` in Tau Ceti's `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`, which is finitely supported by definition (`WeilDivisor X := X →₀ ℤ` in `TauCeti/AlgebraicGeometry/WeilDivisor/Basic.lean`, used by `…/WeilDivisor/Scheme/Basic.lean`). Section 7.5 opens with "Let `X` be normal, integral and locally of finite type over `k`" and then says, for any nonzero `θ`, "Prove: the sum is finite". Without quasi-compactness this fails. Take the toric surface `X` of the fan in `ℝ²` with rays `(1, n)`, `n ∈ ℤ`, and cones spanned by consecutive rays: it is smooth, integral, separated and locally of finite type, covered by the charts `Spec k[u, v]` with `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`, and not quasi-compact. With `F = T_X` and `θ = ∂_x ∧ ∂_y`: `x = uv`, `y = uⁿv^{n+1}`, so `dx ∧ dy = uⁿv^{n+1} du ∧ dv` and `θ = u⁻ⁿv^{−(n+1)} ∂_u ∧ ∂_v`; on `D_n = V(u)`, `ord_{D_n}(θ) = −n`. So `div(θ) = −Σ n·D_n` has infinitely many nonzero coefficients and `K_F = Σ n·D_n` is not a finite sum.

   Smallest change: in 7.5 (and in the Conventions item on the canonical divisor) take `X` of finite type over `k`, or quasi-compact; then `X` is Noetherian and only finitely many prime divisors meet the locus where `θ` is not a generator. Everything that uses `K_F` (9.5, 9.6, Layer 11) already assumes finite type, and the definitions of Gorenstein and `ℚ`-Gorenstein are local, so nothing downstream changes. The alternative, a locally finite sum, would need a carrier other than `SchemeWeilDivisor`. The plan's entry for 7.5 carries the same hypothesis and needs the same word.

2. **F02** (P2) Four Examples sentences carry no characteristic and fail in characteristic 2 or 3.

   The Summary says that characteristic zero "is a hypothesis exactly of the statements that use it", and the layers concerned mix statements in every characteristic with statements in characteristic zero, so a sentence without the hypothesis is read as holding over every field. The first round raised this for a Check of 5.2, and the repair extended it to the Examples of Layers 4 and 5; these four were not visited.

   - Layer 2, Examples: "For the cusp `k[t², t³]`, every derivation extends to `k[t]` and preserves the maximal ideal". In characteristic 2, the derivation of `k(t)` with `D(t) = t⁻²` has `D(t²) = 0` and `D(t³) = 3t²·t⁻² = 1`, so it preserves `A = k[t², t³]`, sends `t³` to a unit and does not extend to `k[t]`. (In characteristic 3, `D(t) = t⁻¹` gives `D(t²) = 2`, `D(t³) = 0`.) Layer 2 also contains 2.3, stated for every domain.
   - Layer 9, Examples: for `x∂_x − y∂_y`, "`(x − y)` is not [invariant] (`∂(x − y) = x + y`)". In characteristic 2, `x + y = x − y`, so the ideal is invariant.
   - Layer 10, Examples: "Along the cusp, `T(−log D)` is free on the Euler field and the Hamiltonian field of `y² − x³`". Their determinant is `−6h` (the Check of 10.2), which is zero in characteristics 2 and 3; in characteristic 2, `∂(h) = a·x²` for `∂ = a∂_x + b∂_y`, so `T(−log D)` is free on `h∂_x` and `∂_y`. Section 10.1 of the same layer is stated in every characteristic.
   - Layer 0, Examples: "on `k(t)` the derivation `d/dt` is `3t²·∂/∂y` for the transcendence basis `{y = t³}`". In characteristic 3, `d(t³) = 0` and no `∂/∂y` exists, as the second Check of 0.3 itself explains for `t^p`.

   Smallest change: prefix each with "in characteristic zero" (the Layer 9 sentence needs only char `k ≠ 2`). Each then holds on the instance above.

**Summary.** All five findings of the first round are repaired, and the repaired passages hold on every instance I computed. Two points remain and need a short fix round: the canonical divisor of 7.5 is asserted to be a finite sum on a scheme that is only locally of finite type, where it need not be, and four Examples sentences are stated without a characteristic and fail in characteristic 2 or 3, the pattern of the first round's finding on 5.2 in the layers that repair did not visit. There are no small corrections and three format notes, none blocking.

## Repair of the first round, finding by finding

- **F01 (discrepancy off the exceptional locus): repaired.** 11.1 now reads "the coefficient of `E` in `K_F̃ − p^*(K_F + Δ)` … the shape of `a(E; X, Δ)` there. For exceptional `E` it is the coefficient of `E` in `K_F̃ + p_*⁻¹Δ − p^*(K_F + Δ)`, since the strict transform `p_*⁻¹Δ` has no exceptional component". Recomputed: `𝔸²`, `T_X`, `Δ = c·V(x)`, blow-up of the origin: `p^*V(x) = Ṽ + E`, so `a(E) = 1 − c` and `a(Ṽ) = −c`, as the second and third bullets and MultiplierIdealsOfPairsAndPointSeparation §9.10a require. The new Checks of 11.1 and 11.3 are true.
- **F02 (logarithmic forms over an imperfect field): repaired.** 10.1 now separates "in every characteristic, the `Ω^q_X(log D)` are coherent, `Ω^•_X(log D)` is closed under `d`, and `Ωⁿ_X(log D) = h⁻¹Ωⁿ_X`" from "if every component `D_i` is generically smooth over `k` (always when `k` is perfect), `Ω^•_X(log D)` is closed under `∧` and `Ω⁰_X(log D) = O_X`". Tested on `k = 𝔽_p(s)`, `X = 𝔸²_k`: `h = x^p − s + y` has `dh = dy ≠ 0` and `h·d(1/h) = −dy/h` not regular (so `1/h` is excluded), while `h = x^p − s` has `dh = 0` and `1/h` logarithmic; the hypothesis separates the two.
- **F03 (`T_X`-invariant divisors): repaired.** 9.1 now reads "no prime divisor `D` at which `X` is normal (`O_{X,D}` a discrete valuation ring) is `T_X`-invariant", with a route and the cusp as a Check. Tested on `𝔸¹_ℚ`, `D = V(x² − 2)`: `π = x² − 2`, `∂/∂π = (2x)⁻¹·d/dx` with `2x` a unit at `D`, and `∂/∂π(π) = 1`.
- **F04 (second owner of the pole description along strict normal crossings): repaired.** 10.3 now says "The forms are imported: along a normal crossing divisor the sheaf `Ω^q_X(log D)` of 10.1 is the sheaf of logarithmic forms of LogCalabiYauPairs §1.2", and Scope and ownership and the supplier contracts carry the deferral. I opened LogCalabiYauPairs §1.2 at its open head: the definition by `fη` and `f·dη` regular, the item "Strict crossings: comparison with the imported complex" and the sentence that no hypothesis on the characteristic is used are there. Its varieties are geometrically integral; the clause the repair added (a connected affine open is a smooth variety over the algebraic closure `L` of `k` in its function field) is right, and an étale chart to `𝔸ⁿ_k` factors through `𝔸ⁿ_L` by an étale map, so the crossings stay relative.
- **F05 (Check of 5.2 for `λ = (1, −1)`): repaired** in 5.2 and in the Examples of Layers 4 and 5 ("in characteristic `3`, `xy∂_x` and `y²∂_y` are resonant, in characteristic `5`, `y²∂_x`": values `2, 4, 6` against `1, 3` recomputed in characteristics 2, 3, 5, 7). The same pattern remains in four other Examples sentences: R02.
- **C01–C04, N01: applied.** 7.5 carries "in characteristic zero, for `F = T_X`"; 9.6 distinguishes Cano's "elementary" (read at p. 910: "simple or elementary" for `λ` not a positive rational); 4.3's second Check carries char `k ≠ 2`; 4.3 cites Martinet §1.1, which does say that the Jordan parts of the induced derivation of the jet algebra are derivations; 9.5 no longer needs 8.2.

## N01 — The Dependencies of Layer 4 name Layer 3, which no target of the layer uses.

The `*Needs:*` lines of 4.1–4.4 list no section of Layer 3; "Layers 0 and 3 for the formal setting" would hold Layer 4 behind the splitting theorem for no reason. Drop Layer 3 there, or say which target uses it.

## N02 — In 6.2 the composite written for reflexivity starts from the wrong sheaf.

"`G → G^{∨∨} → E/G` is zero generically" is trivially zero as written; the map meant is `G^{∨∨} → E^{∨∨} = E → E/G`, whose vanishing gives `G^{∨∨} ⊆ G`.

## N03 — Three suppliers exist only as open new-roadmap pull requests.

JetSchemesAndArcSpaces (§0.2), FormalLagrangeInversion (§§3.1–3.2) and now LogCalabiYauPairs (§1.2) are neither on main nor in the merge order; all three citations resolve at their open heads. The merge-order paragraph of the eventual pull request should name all three (the dependency check mentions only the first).

## Verified sound

**Dependency check** (run on the design README against the merge order and main):

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD or CYCLE line. No declared gaps. No maintainer notes were left for this roadmap.

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`; the padding probe and the `#check` comparison do not apply at this stage.

**Supplier citations re-resolved this round** (each opened where it is cited, on main or at its open head): JetSchemesAndArcSpaces §0.2 (open head); NashBlowups §§4.2, 4.3, 4.4 (main; §4.2 has `L_∂(a·db) = ∂(a)·db + a·d(∂b)`); MultiplierIdealsOfPairsAndPointSeparation §9.10a (main, nested under RiemannHypothesisForDirichletLFunctions; coefficient of `K_Y − f^*(K_X + Δ)`, `−coeff_E Δ` on non-exceptional `E`, characteristic zero); FormalLagrangeInversion §§3.1, 3.2 with `existsUnique_subst_inverse_iff` (open head); FormalLaurentPuiseux §§1.4, 1.6; DiophantineApproximationAndTranscendence §5.4 (the differentials of a transcendence basis, in the section on specialisation) and §5.6 (`lieDerivativeOneForm_eq_cartan`, `lieDerivativeOneForm_evaluate`); SchemeAndStackFoundations §§0.6 (`reflexive_extension_normal`), 0.30, 3.4 (codimension-one orders of a rational section), 4.17; PurityForFlatCohomology §7.4; DynamicalDegreesOfRationalMaps §1.1; AlgebraicModuliForArithmeticGeometry §9.10; AlgebraicModuliForArithmeticGeometryPartII §0.7; CrystallineCohomology §CR.5.1; K3Surfaces §0.2; PCurvature §§0.2, 0.3; LogCalabiYauPairs §1.2 (open head). Eighteen roadmaps, all found; none is on the list never to be cited as a supplier.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.stableDerivations`, `mem_stableDerivations`, `derivationEquivDerivationLieAlgebra` (`Algebra/Lie/Derivation/Basic.lean`), `mem_stableDerivations_mul`, `_pow` (`Algebra/Lie/Derivation/Ideal.lean`), `Derivation.liftQuotient` (`RingTheory/Derivation/Quotient.lean`: a derivation killing `I`, with values in an `A/I`-module, as 0.1 uses it), `Derivation.extendOfIsLocalization`, `Derivation.continuous_adic` (any ideal, no Noetherian hypothesis), `apply_mem_pow_smul_top_of_mem_pow_succ`, `apply_eq_zero_of_isAlgebraic`, `MvPowerSeries.pderiv_subst`, `relativeDifferentialsHomEquiv`, `relativeDifferentialsSectionsEquiv`, `relativeDifferentialsStalkEquiv`, `relativeDifferentialsGenericStalkEquiv` (integral `X`), `SchemeWeilDivisor` (finitely supported: R01), `Scheme.CartierDivisor.toWeilDivisorHom`, `Scheme.Hom.conductor`, `conductor_ideal` (finite morphisms), `TauCeti.Algebra.mem_conductor_iff`, `fittingIdeal_eq_minorsIdeal_ker`, `IsRegularLocalRing.free_of_isReflexive` (`ringKrullDim A ≤ 2`), `IsNormalScheme`, `Scheme.IdealSheafData.blowup`, `TauCeti.Foliation` (manifolds only). Mathlib: `LieRinehartSubalgebra`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `completeIntegralClosure_eq_integralClosure`, `Module.End.exists_isNilpotent_isSemisimple`, `isNilpotent_isSemisimple_unique`, `Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`. All present. The first round's list of 46 names was not reopened beyond these.

**Duplication by object.** The pinned libraries have no foliation on schemes, no saturation of subsheaves and no higher-derivation structure. A search of the READMEs on main and at the open heads for saturated subsheaves, logarithmic vector fields, the Poincaré–Dulac form, foliated pairs and the canonical class of a foliation finds no roadmap that states them; Hasse–Schmidt derivations are JetSchemesAndArcSpaces' (cited). The one shared object of the first round now cites its owner.

Overlap check: read LogCalabiYauPairs, JetSchemesAndArcSpaces, MultiplierIdealsOfPairsAndPointSeparation, NashBlowups; for AdoIwasawa and PCurvature I rely on the first round's reading (nothing shared; `p`-th powers of derivations are PCurvature's and out of scope here). Pole-defined logarithmic forms along a normal crossing divisor and their comparison with `logDeRhamComplex`: LogCalabiYauPairs (cited in 10.3). Hasse–Schmidt derivations: JetSchemesAndArcSpaces (cited). Discrepancies of pairs: MultiplierIdealsOfPairsAndPointSeparation (cited; the foliated discrepancy is this roadmap's). Radical and minimal primes of a derivation-stable ideal over `ℚ`, Lie derivative on differentials: NashBlowups (cited). Saito's sheaves along an arbitrary reduced divisor, `T_X(−log D)`, foliations on schemes: this roadmap, no second owner.

**Sampled source locators** (text opened at each this round):

- 0.1, 0.2, 1.3: no literature locator; the library declarations they name were opened (above). The arguments are complete in the text and were recomputed (table).
- 0.3: Cano–Roche–Spivakovsky 2014, §0: `Der_k K` is an `n`-dimensional `K`-space, a foliation is a line in it (canoRocheSpivakovsky2014 lines 70–77). Correct.
- 2.2: Seidenberg 1966, §3: the Theorem, the corollary on the conductor with the identity `(Dc)a = D(ca) − cDa`, the corollary on differentiably simple domains with nonzero conductor; §4, the rank-two valuation ring with `V⟦t⟧` and `d/dt`; §5, the curve `Y^p − X^p − X^{p+1}` (seidenberg1966 lines 62–135, 232–250). Correct; quasi-integral there is Mathlib's almost integral.
- 4.4: Martinet 1981, §1.1 (decomposition on jets, naturality), Remarque 2, the remark after the definition of normal form (nilpotent iff the Jacobian matrix is); McQuillan 2008, Reminder I.2.3 (complete regular local ring, algebraically closed coefficient field); Cascini–Spicer 2025, §2.7 with property (3) and the passage to a quotient through a lift. Correct.
- 5.2: Martinet, §2.1 (the adjoint action of the diagonal field and the exponents `q_i ≥ −1`), Proposition 1, the definition of normal form; McQuillan I.2.3. Correct.
- 7.1: Stacks, Lemma 31.11.12 (0AXZ). Correct.
- 7.2: Druel 2021, Definition 3.1 (over a field `k`); Cascini–Spicer 2021, §2.1; Cascini–Spicer 2025, §2.1; McQuillan §I.1. Correct.
- 7.4: Cascini–Spicer 2021, §2.3 (the saturated extension from an open); Araujo–Druel 2013, Remark 2.3. Correct.
- 9.2: no literature locator beyond Layer 2; `Scheme.Hom.conductor` opened.
- 9.3: Brown–Kuan, Corollary of Theorem 5 (components of the singular locus of an irreducible affine variety, characteristic zero, higher derivations; brownKuan1972 lines 464–468); Druel 2021, §3.4, quoting Seidenberg 1967, Theorem 5 (druel2021 line 421). Correct as attributions; Seidenberg 1967 is uncertified.
- 9.4: Stacks, Lemma 31.33.2 (0804), in the copy the manifest records. Correct.
- 9.6: Cano–Roche–Spivakovsky §0 (elementary: non-nilpotent linear part); Cano 2004, p. 910; Rebelo–Reis §1 (elementary, nilpotent, degenerate: rebeloReis lines 110–114); Cascini–Spicer 2025, §2.8 (the linear map on `m/m²`); Mattei–Moussu p. 498 (see Not verifiable). Correct.
- 11.1: Cascini–Spicer 2021, Definition 2.1 (real coefficients, negative ones allowed), §2.4 (the identity, summed over exceptional divisors); Druel 2021, Definition 4.1. Correct.

**Adversarial table** (sampled targets, headline theorems, repaired passages and the targets of the two findings). For the sections outside this list the first round's rows carry computed values and I rely on them; I reread every section and recomputed its Checks, with the two results R01 and R02.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 stabiliser and operations | `D = x∂_x + (x+y)∂_y`; colon; saturation | `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y²) = 2xy + 2y²`, `D(y) = x + y ∉ (x², y)`; `a·D(y) = D(ya) − y·D(a)`; `s²D(a) = s·D(sa) − sa·D(s)` | holds | none |
| 0.2 extensions | `x ↦ y²`; `I = (x)`, `I = 0`, `I = A` | `D(y) = 1/(2y)`; formal derivative; `Â = A`; `Â = 0` | holds | none |
| 0.3 dual basis | `k(t)`, `x = t²`, `y = t³`; `y = t³` in char 3 | `3x²/(2y) = 3t/2`; `d(t³) = 0` | holds in char 0; Layer 0 Examples sentence needs it | R02 |
| 1.3 primary ideals of `A⟦t⟧` | `(4) ⊂ ℤ` | `(2 + t)(t − 2) = t²` in `(ℤ/4)⟦t⟧`, a non-zero-divisor; `Nᵐ = 0 ⇒ N⟦t⟧ᵐ = 0` | holds | none |
| 1.4 stable decomposition (headline) | `I = (x², xy)` | `(x) ∩ (x², y) = (x) ∩ (x, y)² = I`; `Q_i ⊆ q_i`, `I ⊆ ⋂Q_i ⊆ ⋂q_i` | holds | none |
| 2.1 Seidenberg (headline) | lowest coefficient | `d·E(d)·(E(α) − α)^p` has `d²(Dα)^p` at `t^p` | holds | none |
| 2.2 conductor; corollaries | cusp char 0; cusp char 2 and 3; `y^p = x^p + x^{p+1}` | `D(t²) = 2t²`; char 2: `D(t) = t⁻²`, `D(t³) = 1`; char 3: `D(t) = t⁻¹`, `D(t²) = 2`; `D(y/x) = 1/x` | statements hold; Layer 2 Examples sentence false in char 2, 3 | R02 |
| 3.1 splitting (headline) | idempotence; zero-divisor | `τ_x(x) = 0`; `xδ_n(z) + δ_{n−1}(z) = 0 ⇒ z = ±xⁿδ_n(z)` | holds | none |
| 4.3 Check 2 (repaired) | char 2, 3 | char 3: `0, 1, 2` distinct; char 2: `D(x²) = 0` | holds with char ≠ 2 | none |
| 4.4 formal Jordan (headline) | `(x+y)∂_x + y∂_y`; `x∂_x + (2y+x²)∂_y` in char 2 | `[D_S, x²∂_y] = (2 − 2)x²∂_y`; char 2: `λ = (1, 0)`, `D_N = x²∂_y ≠ 0` | holds in every characteristic | none |
| Layer 4 Examples (repaired) | chars 2, 3, 5, 7 | `2, 4, 6` vs `1, 3`: char 3 `4 = 1`, `6 = 0 = 3`; char 5 `6 = 1`; none in 2, 7; `D(y + x²) = 3(y + x²)` | holds | none |
| 5.2 Poincaré–Dulac (headline) and Checks | `(1, 2)`, `(1, −1)`, `(1, 1)` | `a + 2b ∈ {1, 2}`: `(1,0)`, `(2,0)`, `(0,1)`; `a − b = ±1`; char `p`: `p + 1 = 1` | holds | none |
| 7.1 tangent sheaf | cusp | `t⁻¹A ∩ t⁻²A = span(t, t², …) = t·k[t]` | holds | none |
| 7.2 foliations | `∂_x, ∂_y + x∂_z`; rank one | bracket `∂_z`; `[aD, bD] = (aD(b) − bD(a))D` | holds | none |
| 7.3 birational form (headline) | `K·(x∂_x + y∂_y)` | `O·(x∂_x + y∂_y)`, `x, y` coprime | holds | none |
| 7.4 extension, reflexivity | `𝔸² ∖ 0`, `O∂_x` | `K∂_x ∩ T = O∂_x` | holds | none |
| 7.5 canonical divisor | `ℙ¹`; toric surface with rays `(1, n)`, `θ = ∂_x ∧ ∂_y` | `−2[∞]`; `ord_{D_n}θ = −n` for every `n` | sum not finite without quasi-compactness | R01 |
| 8.1 integrability (headline) | `x dy`; `dz − y dx` | `dω(∂_x, ∂_y) = 1`; `ω ∧ dω = dz ∧ dx ∧ dy`, bracket `∂_z` | holds | none |
| 9.1 third item (repaired) | `𝔸¹_ℚ`, `V(x² − 2)`; cusp; `𝔽_p(s)`, `x^p − s` | `∂/∂π(π) = 1`; `t·g·(t²f)′ = t²(2gf + tgf′)`; `d/dx(x^p − s) = 0` | holds | none |
| 9.2 components, conductor | `V(x², xy)` | `D(x) = x`; `D(x), D(y) ∈ (x, y)`; `D(y) ∉ (x², y)` | holds | none |
| 9.3 Fitting ideals | derivative of a minor; cusp over `ℚ` | `∂(det) = Σ det(…, ∇r_c, …) − Σ G_{il}·(minor with row `i` replaced by row `l`)`; `Fitt_1 = (2y, 3x²) = (x², y)`, `∂(x²) = 4x²` | holds in every characteristic | none |
| 9.4 blow-up lift | radial field; `∂_x` | `∂(y/x) = y/x − (y/x)·1 = 0`; `∂_x(y/x) = −t/x` | holds | none |
| 9.5 (c), (d) | closed point with `κ(x)/k` separable | `∂` induces `0` on `κ(x)`; `∂f ∈ (∂(A)) ⊆ √(∂(A))` | holds | none |
| 9.6 reduced points | ratios `1`, `−1`, `0`, `2/3`; `(x − y)` in char 2 | Seidenberg-reduced ⇒ neither ratio a positive integer; `∂(x − y) = x + y = x − y` in char 2 | statements hold (char 0); Layer 9 Examples sentence needs char ≠ 2 | R02 |
| 10.1 (repaired) | `𝔽_p(s)`: `x^p − s`, `x^p − s + y`; `V(xy)` | `dh = 0`, `1/h` logarithmic; `dh = dy`, `h·d(1/h) = −dy/h`; `xy·d(dx/y) = (x/y)dx ∧ dy` | holds | none |
| 10.2 Saito's criterion; Layer 10 Examples | cusp in char 0, 2, 3 | `E(h) = 6h`, `H(h) = 0`, `det = −6h`; char 2: `T(−log D)` free on `h∂_x, ∂_y` | 10.2 holds; Examples sentence false in char 2, 3 | R02 |
| 10.3 import (repaired) | `𝔸¹_{ℚ(i)}` over `ℚ` | `L = ℚ(i)`, `Ω_{X/L} = Ω_{X/ℚ}`; chart factors through `𝔸ⁿ_L`, étale | the cited statement applies | none |
| 10.4 `F(log D)` | `O∂_x`, `V(xy)` | `f∂_x(xy) = fy ∈ (xy) ⟺ x ∣ f` | holds | none |
| 11.1 (repaired) | `Δ = c·V(x)`, blow-up; radial; saddle; `T_X` | `a(E) = 1 − c`, `a(Ṽ) = −c`; `−1`; lift `x∂_x − 2t∂_t`, `0`; `1` | holds | none |
| 11.3 crepant pullback (repaired) | radial, `Γ = E` | `K_G̃ − q^*(K_G + Γ) = K_G̃ − q^*p^*(K_F + Δ)`; `−coeff_E Γ = −1` | holds | none |

**Downstream use.** The statements are those of the README's Summary and Downstream consumers, as in the first round; the only consumer in the plan is the proposed second part, which the README describes as a later roadmap and not as an owner.

- Downstream use: foliation on an integral scheme and its birational form (7.2, 7.3), 6 clauses: integral scheme locally of finite type over `k` → Mathlib; `T_X` → Tau Ceti `SheafOfModules.dual` of `Scheme.relativeDifferentials`; saturated → 6.1; closed under the bracket on affines → 7.1 with `relativeDifferentialsSectionsEquiv` and Mathlib `LieRinehartSubalgebra`; generic fibre in `Der_k(K)` → 7.1 with `relativeDifferentialsGenericStalkEquiv`; bijection → 6.2.
- Downstream use: `(F, Δ)` is canonical or log canonical (11.1, 11.2), 8 clauses: normal integral separated of finite type, characteristic zero → Tau Ceti `IsNormalScheme`; `K_F` → 7.5 (a finite sum here, `X` being of finite type; R01 concerns 7.5's own wider hypothesis); `ℚ`-Cartier → AlgebraicModuliForArithmeticGeometryPartII §0.7; transform on a proper birational model → 8.4; pullback `p^*` → MultiplierIdealsOfPairsAndPointSeparation §9.10a (a); `ε(E)` → 9.1; exceptional `E` → Tau Ceti `SchemeWeilDivisor`; the number `a(E, F, Δ)` → 11.1, now one reading on every prime divisor.
- Downstream use: formal Jordan decomposition (4.4), 5 clauses: perfect `k` → Mathlib `PerfectField`; complete local `k`-algebra with residue field `k` → Mathlib `IsAdicComplete`, `IsLocalRing`; `D(m) ⊆ m` and the induced maps on `O/mʲ` → 4.2; parts are derivations → 4.3 with Mathlib `Module.End.exists_isNilpotent_isSemisimple`; uniqueness and limit → 4.4 with `Module.End.isNilpotent_isSemisimple_unique`.

**Organisation, house style, policy.** Twelve layers, 42 targets, each layer named by its mathematics; no sentence says the roadmap follows a source. No LaTeX delimiters, machine paths, pull-request numbers or process words in the README. The plan and the README agree on the repaired statements. Every cited work is in the manifest (20 entries: 14 certified, 5 uncertified, 1 waived); the manifest is unchanged by this review.

Source independence: 9 passages compared with 7 sources (Seidenberg 1966 §3 proof and corollaries, Martinet §1.1 and §1.2, Cascini–Spicer 2025 §2.7, Cascini–Spicer 2021 §2.2 and §2.4, Druel §3.4 and Definition 4.1, Araujo–Druel Remark 2.3, Rebelo–Reis §1), none shared beyond formulas and one-line arguments the mathematics forces (the closest is the reflexivity argument of 6.2 beside Araujo–Druel's remark, under ten consecutive words); largest share brownKuan1972, mcquillan2008, druel2021 and cascSpicer2021, 12 each of about 107 locators; contents compared with Druel and Brown–Kuan in the first round and with Cascini–Spicer 2021 §§2.1–2.4 now (its four subsections fall in 7.2, 9.1, 8.4 and 11.1–11.2, four different layers): independent.

Research link: Layers 7–11 state the definitions and first properties used by McQuillan 2008, Araujo–Druel 2013, Druel 2021 and Cascini–Spicer 2021 and 2025 (minimal model programme for foliations); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 (after Brjuno). Rests on the sources read.

## Not verifiable

- Seidenberg 1967 (Theorems 1, 5), Seidenberg 1968, Zariski 1965 (Lemma 4), Matsumura 1986 (Theorem 30.1), Bogomolov–McQuillan 2016: uncertified, cited by locator alone; not read. Each is an attribution beside an opened source or part of the motivation for the second part.
- McQuillan–Panazzolo 2013: waived; cited only in the motivation for the second part.
- Mattei–Moussu p. 498: the two conditions are on the page (matteiMoussu1980 lines 1028–1033) but the recognition garbles the symbols of the first; read as "neither ratio a positive integer", with the second condition `λ_1 ≠ 0`, `λ_2 = 0` legible.
- Saito (1.1)–(1.8): not reopened this round; the first round located them and could not compare the displayed formulas symbol by symbol.
- The locators of the paragraph "Motivation for a second part" support no target of this roadmap and were not checked for content.
- Whether the online Stacks numbering of the blow-up lemma agrees with the manifest's copy (31.33.2, tag 0804) was not checked; the tag is stable.
- Elaboration: not available in this lane.
- Ownership against open pull requests was checked by a search over the READMEs at the open heads and on main and by reading the heads of LogCalabiYauPairs, JetSchemesAndArcSpaces and FormalLagrangeInversion.

## Source issues

- none

## For the human reviewers

- **Scope.** Seidenberg's reduction theorem on surfaces and the criteria for foliations by curves are left to a proposed "AlgebraicFoliations, Part II" (README, Scope and ownership), which is not on main, not open and not a package on the board.
- **Scope.** Three suppliers (JetSchemesAndArcSpaces, FormalLagrangeInversion, LogCalabiYauPairs) are open new-roadmap pull requests, the last by another author; this roadmap cannot merge before them.
- **Licence.** The opened texts are held locally by the operator; `cano2004` is read from a local copy of the Annals file. Nothing is reused as it stands.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87cedfbb83f0f0581389c2bc24a2e92b7bee0b5e", "job": "REV-DESIGN-AlgebraicFoliations~2", "model": "fable", "worker": "chris-x52"} -->
