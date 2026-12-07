<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26655#issuecomment-7480214327 -->
Review (claude) of 70c60ac

Verdict: needs_changes

**Source independence:** 11 passages compared with 8 sources (Brown–Kuan Theorem 1 and Theorem 6 proofs, Seidenberg §5, Druel §3.1 and Definition 5.4, Cascini–Spicer 2021 §2.2 and Definition 2.2, Araujo–Druel Remark 2.3, McQuillan §I.1, Martinet §1.1, Saito (1.1)–(1.5)), none shared beyond formulas and standard phrases of under ten words; largest share druel2021 and brownKuan1972, 12 each of about 102 locators; contents compared with both: independent (Druel's §3.1–3.2 appear as 8.3–8.4, an order the dependency of 8.4 on 8.3 forces, inside a layer with two further sections of its own; Brown–Kuan's two parts are Layers 1 and 3, separated by Seidenberg's theorem and differently scoped).

**Research link:** Layers 7–11 state the definitions and first properties used by McQuillan 2008, Araujo–Druel 2013, Druel 2021 and Cascini–Spicer 2021 and 2025 (minimal model programme for foliations); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 (after Brjuno). Rests on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The discrepancy of 11.1 is defined by a formula whose value on a non-exceptional divisor is `0`, while the same section and 11.3 need `−coeff_D(Δ)`.

   An implementer who formalises the definition as written gets a function for which two of the section's own "Prove" items are false, and which disagrees with the supplier it is compared to. In 11.1 (README lines 1146–1148) `a(E, F, Δ)` is, for *every* prime divisor `E` of `X̃`, the coefficient of `E` in `K_F̃ + p_*⁻¹Δ − p^*(K_F + Δ)`. On the strict transform of a prime divisor `D` of `X` that coefficient is `coeff_D(K_F) + coeff_D(Δ) − coeff_D(K_F) − coeff_D(Δ) = 0`. The second bullet (line 1154) asserts `a(D, F, Δ) = −coeff_D(Δ)`. Instance: `X = 𝔸²`, `F = T_X`, `Δ = ½·V(x)`, `p = id`: the formula gives `0`, the bullet `−½`. The third bullet, `a(E, T_X, Δ) = a(E; X, Δ)` of MultiplierIdealsOfPairsAndPointSeparation §9.10a, fails on the same instance, because §9.10a takes the coefficient of `K_Y − f^*(K_X + Δ)` (no strict transform) and states `a(E; X, Δ) = −coeff_E Δ` for non-exceptional `E`. Cascini–Spicer 2021, §2.4, whose displayed identity the formula comes from, sums over exceptional divisors only (cascSpicer2021 line 344–346), so it does not decide the value elsewhere.

   The crepant-pullback statement of 11.3 (lines 1193–1194, "for every prime divisor `E` over `Y`") is true only for the §9.10a convention. Instance: `p : Y → 𝔸²` the blow-up of the origin, `F = O·(x∂_x + y∂_y)`, `Δ = 0`, so `K_G = p^*K_F − E` and `Γ = E` (the README's own value `a(E, F) = −1`). For `E` itself as a divisor on `Y`: `a(E, F, 0) = −1`, and `a(E, G, Γ)` is `0` by the formula of 11.1 but `−coeff_E Γ = −1` by the convention of the bullet.

   Smallest change: define `a(E, F, Δ)` as the coefficient of `E` in `K_F̃ − p^*(K_F + Δ)` (the same shape as §9.10a), and remark that for exceptional `E` this is the coefficient in Cascini–Spicer's identity. Then all three bullets and 11.3 hold on the two instances above; add the first instance (`Δ = ½·V(x)`) as a Check, since every existing Check has `Δ = 0` and cannot tell the two conventions apart. McQuillan's extension by zero to divisors of `X` (mcquillan2008 line 510–511) is the case `Δ = 0` and stays consistent.

2. **F02** (P2) In 10.1, `Ω⁰_X(log D) = O_X` and closure of `Ω^•_X(log D)` under `∧` are stated for every field, and fail over an imperfect field of characteristic `p`.

   The third bullet of 10.1 (lines 1047–1049) carries no hypothesis on `k`, between a bullet marked "in every characteristic" and one marked "if `k` has characteristic zero", so a reader takes it as characteristic-free. Take the README's own example from 9.1: `k = 𝔽_p(s)`, `X = 𝔸¹_k`, `D = V(h)`, `h = x^p − s`, a reduced effective divisor on a smooth `X`. Then `dh = p·x^{p−1}dx − ds = 0` in `Ω_{X/k}`, so `ω = 1/h` has `hω = 1` and `h·dω = −dh/h = 0`, both regular: `1/h ∈ Ω⁰_X(log D)`, which is not `O_X`. And `ω ∧ ω = 1/h²` has `h·(1/h²) = 1/h` not regular, so the logarithmic forms are not closed under products. Saito states (1.3) for complex manifolds (saito1980 lines 97–103); the argument uses that `dh` does not vanish identically along any component of `D`.

   Smallest change: put the hypothesis on that bullet. "If `k` has characteristic zero" is certainly enough (a reduced `D` is then generically smooth over `k`, which is what Saito's (1.1) iii uses). If the author wants "`k` perfect", the same argument should go through, but I verified only the failure over the imperfect field, not the perfect case. Coherence, closure under `d`, and `Ωⁿ_X(log D) = h⁻¹Ωⁿ_X` do hold in every characteristic and can keep their generality. The example above is the natural negative-control Check.

3. **F03** (P2) The third item of 9.1, that in characteristic zero no prime divisor is `T_X`-invariant, is stated for integral `X` and is false without normality.

   Section 9.1 opens with "`X` integral and locally of finite type", the second item adds "of a normal `X`", and the third (lines 884–885) adds nothing. On the cusp `X = Spec k[t², t³]`, characteristic zero, the origin is a prime divisor, and every vector field preserves its maximal ideal: the Check of 7.1 computes `T_X(X) = t·k[t]·d/dt`, and the Examples of Layer 2 say in words that every derivation preserves the maximal ideal. So the README's own example is a `T_X`-invariant prime divisor in characteristic zero. The route given ("a uniformiser `π`") already assumes that `O_{X,D}` is a discrete valuation ring.

   Smallest change: "in characteristic zero, no prime divisor `D` at which `X` is normal (`O_{X,D}` a discrete valuation ring) is `T_X`-invariant". The use in 11.2 (`ε(E) = 1` for every `E` on the normal `X̃`) is unaffected. The cusp is the negative-control Check.

4. **F04** (P2) The comparison of pole-defined logarithmic forms with `logDeRhamComplex` along a strict normal crossings divisor (10.3) has a second owner in the open roadmap LogCalabiYauPairs.

   Two roadmaps would each prove the same theorem about the same sheaf. LogCalabiYauPairs (open pull request #4246, a new roadmap by another author; its README §1.2, first item "Strict crossings: comparison with the imported complex") defines `Ω^p_X(log D)` for a normal crossing pair by exactly the condition of 10.1 here (`fη` and `f·dη` regular for a local equation `f`) and proves that for strict `D` it is `logDeRhamComplex X D` of AlgebraicModuliForArithmeticGeometry §9.10 as a subcomplex of rational forms, with no hypothesis on the characteristic; its Scope and ownership paragraph claims "logarithmic forms along a normal crossing divisor … (their definition by poles, its agreement with the imported complex in the strict case, and the étale descent)". Section 10.3 here (lines 1093–1098) proves that the natural map from `logDeRhamComplex X D` to rational forms is injective with image `Ω^q_X(log D)`, in characteristic zero; and the Scope paragraph claims "logarithmic vector fields and forms along a reduced divisor (Layer 10)" without naming that roadmap.

   Smallest change: in 10.3 cite LogCalabiYauPairs §1.2 for the comparison with `logDeRhamComplex` (it is stated there in greater generality) and keep here what that roadmap does not have: Saito's sheaves for an arbitrary reduced divisor (10.1), `T_X(−log D)` and its basis `x_i∂/∂x_i`, `∂/∂x_j` along a strict normal crossings divisor, duality, Saito's criterion and freeness (10.2, 10.3). Add one line to Scope and ownership saying that along a normal crossing divisor the sheaf of 10.1 is that of LogCalabiYauPairs §1.2. If the author would rather own the comparison, the alternative is to say why and to agree it with that roadmap; one of the two has to cite the other.

5. **F05** (P2) The Check of 5.2 for `λ = (1, −1)` lists the resonant fields correctly only in characteristic zero.

   Layer 5.2 works over any perfect field, the first Check is marked "char `k = 0`" and the third separates the characteristics, but the second (lines 578–579) says without restriction that the resonant fields for `λ = (1, −1)` are `(xy)^m x∂_x` and `(xy)^m y∂_y`. In characteristic `p` the pair `P = (p + 1, 0)`, `i = 1` has `⟨P, λ⟩ = p + 1 = 1 = λ_1`, so `x^{p+1}∂_x` is resonant and is not of that form; the commutant is then larger than the `k⟦xy⟧`-span. Smallest change: add "char `k = 0`" to that Check (the third Check already records the characteristic-`p` phenomenon for `λ = (1, 1)`).

**Summary.** The design is mathematically careful and almost every statement, Check and locator I tested holds, but five points need a fix round. The discrepancy of 11.1 is defined by a formula that gives `0` on non-exceptional divisors while the next line and 11.3 need `−coeff_D(Δ)`; two statements (10.1 on `Ω⁰(log D)` and the exterior algebra, 9.1 on `T_X`-invariant divisors) lack a hypothesis and fail on examples the README itself uses; the comparison of pole-defined logarithmic forms with `logDeRhamComplex` in 10.3 is also owned by the open roadmap LogCalabiYauPairs; and one Check of 5.2 is false in characteristic `p`. There are four small corrections and two format notes, none blocking.

## C01 — In 7.5 the identification of `K_{T_X}` with `K_X` cites a supplier section that assumes characteristic zero.

Section 7.5 is stated for normal `X` over any field, and says (lines 744–745) that for `F = T_X` and `θ` dual to a rational top form `ω`, `K_{T_X}` is the divisor `K_X` of `ω` of MultiplierIdealsOfPairsAndPointSeparation §9.10a. That section defines `K_X` for a normal variety over a field of characteristic zero; and when `K/k` is not separable (the README's own Conventions example) `∧^r Der_k(K)` has `r > dim X`, so "top form" does not mean a form of degree `dim X`. Restrict the sentence to characteristic zero, where it is used (11.1).

## C02 — In 9.6 the word "elementary" is attributed alongside Cano 2004, who uses it for a different class.

9.6 (lines 998–999) defines "elementary" as "linear part not nilpotent", citing Cano–Roche–Spivakovsky 2014, §0 (correct: canoRocheSpivakovsky2014 lines 110–111) and "Cano 2004, Introduction, presimple on surfaces". On p. 910 Cano writes "simple or elementary" for the points given by `y dx − λx dy + ⋯` with `λ` not a positive rational (cano2004 lines 162–165), which is this README's "reduced in Seidenberg's sense", a strictly smaller class (`x∂_x + y∂_y` is elementary here and not simple there). One clause saying that Cano's "elementary" on p. 910 is a synonym of "simple" would keep a reader from conflating them.

## C03 — The second Check of 4.3 gives "eigenvalues `0, 1, 2` distinct" as the reason without a characteristic.

For `D = (x + x²)·d/dx` on `k[x]/(x³)` (lines 485–486) the eigenvalues are `0, 1, 2`, which are distinct only when `char k ≠ 2`; the first Check of the section says "char `k = 0`" and this one says nothing. (In characteristic 2 the conclusion survives, `D` being diagonal on `1, x + x², x²` with eigenvalues `0, 1, 0`, but not for the stated reason.) Add "char `k ≠ 2`".

## C04 — The target of 4.3 has no literature locator.

"The Jordan–Chevalley parts of a derivation of a finite-dimensional algebra are derivations" is a classical statement and the only headline-bearing target whose statement cites no source (the Mathlib and Tau Ceti declarations it names are the linear-algebra input and the Lie analogue). A textbook locator would complete it; Humphreys, *Introduction to Lie algebras and representation theory*, §4.2, has a lemma of this form for arbitrary finite-dimensional algebras over an algebraically closed field, but I did not open that text, so check the number before citing. The other targets without a locator (0.1, 0.2, 4.1, 4.2, 9.4, 10.4) are either library bridges or carry their full argument in the text.

## N01 — The `*Needs:*` line of 9.5 lists 8.2, a section of the characteristic-zero layer, while 9.5 is stated in every characteristic.

Only the notation `Ω_X^{[r]}` seems to be used; say so, or drop the edge, so that an implementer in characteristic `p` is not sent to Layer 8.

## N02 — Two suppliers exist only as open new-roadmap pull requests.

JetSchemesAndArcSpaces (§0.2) and FormalLagrangeInversion (§§3.1–3.2) are not on main and not in the merge order; both citations resolve at their heads. This is allowed; the merge-order paragraph of the eventual pull request should name both (the dependency check mentions only the first).

## Questions for the author

- 9.3 attributes the invariance of the non-smooth locus to "Brown–Kuan, Corollary of Theorem 5". That corollary (brownKuan1972 lines 464–467) is about higher derivations of the local ring at a component of the singular locus of an irreducible affine variety, and its proof cites Seidenberg 1967, Theorem 5, which I could not read. Is it meant as an attribution only, the statement here being proved by the Fitting-ideal route?
- 8.3 states a bijection with isomorphism classes of pairs `(L, ω)`. Druel's §3.1 says only that the two constructions are inverse to each other. I read "isomorphism" as an isomorphism `L ≅ L′` carrying `ω` to `ω′` (so `ω` and `uω` for a global unit `u` are identified); is that the intended equivalence?

## Verified sound

**Dependency check** (run on the design README against the merge order and main):

```
candidate: AlgebraicFoliations is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
note: supplier JetSchemesAndArcSpaces of AlgebraicFoliations is not in the merge order; it must be inserted before AlgebraicFoliations
depcheck: 51 roadmaps, 256 edges, 0 problem(s)
```

No UPWARD or CYCLE line. No declared gaps. No previous review and no maintainer notes.

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`; the padding probe and the `#check` comparison do not apply at this stage.

**Supplier citations resolved** (each opened where it is cited): JetSchemesAndArcSpaces §0.2 (open head: infinite-order Hasse–Schmidt derivations, algebra maps to `B⟦u⟧`, the exponential as a Check, the `𝔽_p` Taylor Check); FormalLagrangeInversion §3.1, §3.2 (`existsUnique_subst_inverse_iff`, open head); NashBlowups §4.2 (Lie derivative with `L_∂(a·db) = ∂(a)db + a·d(∂b)`), §4.3 (Noetherian `ℚ`-algebras; its `𝔽_p[x]`, `(x^p)` Check is the one quoted in 1.2), §4.4; DiophantineApproximationAndTranscendence §5.4 (differentials of a transcendence basis), §5.6 (`lieDerivativeOneForm_eq_cartan`, `lieDerivativeOneForm_evaluate`, with `(L_Dω)(D′) = D(ω(D′)) − ω([D, D′])`); FormalLaurentPuiseux §1.4, §1.6; SchemeAndStackFoundations §0.6 (`IsReflexive.dual`, `reflexiveHull.unit`, `reflexive_extension_normal`), §0.30, §3.4 (Weil divisor of a rational section), §4.17; PurityForFlatCohomology §7.4; DynamicalDegreesOfRationalMaps §1.1 (pullback and functoriality); AlgebraicModuliForArithmeticGeometry §9.10 (SNC relative to `k`, `logDeRhamComplex`); CrystallineCohomology §CR.5.1; AlgebraicModuliForArithmeticGeometryPartII §0.7 (injectivity of Cartier-to-Weil on normal Noetherian integral schemes); MultiplierIdealsOfPairsAndPointSeparation §9.10a (on main, nested under RiemannHypothesisForDirichletLFunctions); K3Surfaces §0.2 (openwise commutator); PCurvature §§0.2–0.3. Seventeen roadmaps, all found; none is on the list of roadmaps never to cite as suppliers.

**Library declarations opened at the pins** (name and file). Mathlib: `LieRinehartSubalgebra` (`Algebra/LieRinehartAlgebra/Subalgebra.lean`), `Derivation.commutator_apply` (`RingTheory/Derivation/Lie.lean`), `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` (`RingTheory/Etale/Kaehler.lean`), `MvPowerSeries.pderiv` (`RingTheory/MvPowerSeries/Derivative.lean`), `completeIntegralClosure`, `IsAlmostIntegral`, `completeIntegralClosure_eq_integralClosure` (`RingTheory/IntegralClosure/IsIntegral/AlmostIntegral.lean`), `Module.End.exists_isNilpotent_isSemisimple`, `Module.End.isNilpotent_isSemisimple_unique` (`LinearAlgebra/JordanChevalley.lean`, both under `[PerfectField K]`), `Module.End.maxGenEigenspace`, `IsLasker`, `Submodule.IsMinimalPrimaryDecomposition`, `…image_radical_eq_associated_primes` (`RingTheory/Lasker.lean`), `Ideal.iInf_pow_eq_bot_of_isLocalRing`, the instance `IsNoetherianRing R⟦X⟧` (`RingTheory/PowerSeries/Ideal.lean`), `Scheme.RationalMap`. Tau Ceti: `TauCeti.stableDerivations`, `mem_stableDerivations`, `derivationEquivDerivationLieAlgebra` (`Algebra/Lie/Derivation/Basic.lean`), `mem_stableDerivations_mul`, `_pow` (`…/Ideal.lean`), `Derivation.extendOfIsLocalization`, `continuous_adic`, `apply_mem_pow_smul_top_of_mem_pow_succ`, `apply_eq_zero_of_isAlgebraic`, `liftQuotient` (`RingTheory/Derivation/`), `MvPowerSeries.pderiv_subst`, `LieDerivation.exists_isNilpotent_isSemisimple` (`[IsAlgClosed K]`, as the README says), `TauCeti.Algebra.conductor`, `mem_conductor_iff` (`RingTheory/Conductor.lean`), `Scheme.Hom.conductor`, `conductor_ideal`, `Scheme.relativeDifferentials`, `relativeDifferentialsHomEquiv`, `relativeDifferentialsSectionsEquiv`, `relativeDifferentialsStalkEquiv`, `relativeDifferentialsGenericStalkEquiv`, `SheafOfModules.dual`, `IsNormalScheme`, `SchemeWeilDivisor`, `Scheme.CartierDivisor.toWeilDivisorHom`, `Scheme.IdealSheafData.blowup`, `TauCeti.fittingIdeal`, `fittingIdeal_eq_minorsIdeal_ker`, `TauCeti.IsRegularLocalRing.free_of_isReflexive` (hypothesis `ringKrullDim A ≤ 2`, finite reflexive module), `TauCeti.Foliation` (manifolds). 46 names, all present.

**Duplication by object.** The pinned Mathlib and Tau Ceti have no Hasse–Schmidt or higher-derivation structure, no saturation of subsheaves in the algebraic-geometry tree, and no foliation on schemes (only `TauCeti.Foliation` on manifolds, which the README excludes by name). Across main and the open roadmaps: no match for Poincaré–Dulac, for a formal Jordan decomposition of derivations, or for logarithmic vector fields; "Zariski's lemma" elsewhere is the Jacobson-ring lemma or the lemma on fibres of surface fibrations, different statements; Seidenberg's theorem on integral closure is stated nowhere else. The one shared statement is R04.

Overlap check: read JetSchemesAndArcSpaces, LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation, NashBlowups, PCurvature, AdoIwasawa (derivations of enveloping algebras of Lie algebras: nothing shared); Hasse–Schmidt derivations: JetSchemesAndArcSpaces (cited); radical and minimal primes of a derivation-stable ideal over `ℚ`, Lie derivative on differentials: NashBlowups (cited); discrepancies of pairs and pullback of `ℚ`-Cartier divisors: MultiplierIdealsOfPairsAndPointSeparation (cited); `p`-th powers of derivations: PCurvature (cited, out of scope here); pole-defined logarithmic forms along a strict normal crossings divisor and their comparison with `logDeRhamComplex`: LogCalabiYauPairs, not cited here (R04).

**Sampled source locators** (text opened at each):

- 0.3: Cano–Roche–Spivakovsky 2014, §0: `Der_k K` of dimension `n`, a foliation by lines as a line in it, the induced rank-one module at a regular point. Correct.
- 1.1, 1.2, 1.4: Brown–Kuan, Preliminaries (definition), the group structure cited to Heerema, Lemma 1 (Noetherian, as the README notes), Proposition 1 (the kernel of `O → O_p`, induction on the index), Theorem 1 (pp. 402–403). Correct; Seidenberg 1967 is uncertified.
- 2.3 (and 2.1, 2.2): Seidenberg 1966, §3 Theorem and corollaries, §4 (rank-two valuation ring, `V⟦t⟧`, `d/dt`), §5 (the curve `y^p = x^p + x^{p+1}` and the Hasse–Schmidt form for every domain). Correct.
- 3.1, 3.2 (touched by the headline): Brown–Kuan, §II, Theorem 6, Corollary 1, Examples 2 and 3. Correct.
- 4.3: no literature locator (C04); the two Mathlib declarations exist with `[PerfectField K]`.
- 6.2: Cascini–Spicer 2021, §2.3 (saturated extension); Stacks, Definition 31.12.1 (0HAF); Araujo–Druel 2013, Remark 2.3. Correct.
- 7.1: Stacks, Lemma 31.11.12 (0AXZ): `Hom(F, G)` torsion free for `G` torsion free and `F` of finite presentation. Correct. (6.1: Definition 31.11.2, Lemma 31.11.3. Correct.)
- 7.2: Druel 2021, Definition 3.1 (over a field `k`); McQuillan 2008, §I.1; Cascini–Spicer 2021, §2.1; Cascini–Spicer 2025, §2.1 (rank one: bracket automatic). Correct.
- 8.2: Cascini–Spicer 2021, §2.1 (`N_F = (T_X/F)^{**}`, conormal its dual). Correct.
- 8.3: Druel 2021, §3.1 (with §2.5 for `⊠`). Correct.
- 8.4: Druel 2021, §3.2 (dominant separable rational map); Cascini–Spicer 2021, §2.3. Correct.
- 9.4: Stacks, Lemma 31.33.2 (0804), numbering of the copy in the manifest. Correct.
- 11.2: Cascini–Spicer 2021, Definition 2.2 and the pointwise version (three classes, as in the README); McQuillan 2008, Definitions I.1.2 and I.1.5 (boundary weighted by `ε`). Correct.
- Also opened: McQuillan Definitions I.1.1, I.1.4, Reminder I.2.3; Araujo–Druel Definitions 2.1, 2.2, 2.4, 2.5, Lemma 2.7; Druel §2.6, §3.4, Definition 4.1, Lemma 4.2, Definition 5.4, Example 5.5; Cascini–Spicer 2021 Definition 2.1, Lemma 2.6; Cascini–Spicer 2025 §2.2, Lemma 2.1, §2.3, §2.4, §2.7 (1)–(3), §2.8; Saito (1.1)–(1.5); Martinet §1.1, Remarque 2, Proposition 1, the definition of normal form and the remark after it; Mattei–Moussu p. 498; Cano pp. 910, 918. All support the statements they are cited for (C02 aside).

**Adversarial table** (sampled targets, headline theorems, and targets touched by a finding).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 stabiliser, operations | `D = x∂_x + (x+y)∂_y` on `k[x,y]`; colon; saturation | `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y) = x+y ∉ (x²,y)`, `∂_y(xy) = x ∉ I`; `aD(y) = D(ya) − yD(a)`; `s²D(a) = sD(sa) − saD(s)` | holds in every characteristic | none |
| 0.3 dual basis | `k(t)`, `x = t²`, `y = t³`; `𝔽_p(t)`, basis `t^p` | `∂/∂x(y) = 3x²/(2y) = 3t/2`; `d(t^p) = 0` | holds; char 0 used | none |
| 1.1 twist, inverse | exponential of `d/dx` on `ℚ[x]`; Taylor on `𝔽_p[x]` | `δ_2(x²) = 1 ≠ 2`; `δ_p(x^p) = 1`, `δ_1(x^p) = 0`; `Σ_{i≤n} δ_i δ⁻¹_{n−i} = 0` | holds | none |
| 1.2 radicals, minimal primes, colon, saturation | induction on index for colon and saturation; `(x^p) ⊂ 𝔽_p[x]` | `δ_i(y)a = δ_i(ya) − Σ_{j<i} δ_j(y)δ_{i−j}(a)`; `s^{m+1}δ_i(a) ∈ J`; `(x^p)` not Taylor-stable (`1 ∉ (x^p)`) | holds, no Noetherian hypothesis needed | none |
| 1.3 primary ideals of `A⟦t⟧` | `(4) ⊂ ℤ` | `2 + t` = nilpotent + non-zero-divisor in `(ℤ/4)⟦t⟧` | holds | none |
| 1.4 Brown–Kuan Theorem 1 (headline) | `I = (x², xy)`; `Q_i = (I + P_iⁿ)^{A∖P_i}` | `(x) ∩ (x², y) = (x) ∩ (x,y)² = I`; `(x²,y)` unstable, `(x,y)²` stable; `I ⊆ ⋂Q_i ⊆ ⋂q_i = I` | holds | none |
| 2.1 Seidenberg (headline) | coefficient of `t^p` | `d·E(d)·(E(α) − α)^p = Σ ±binom(p,j)·E(d)E(α)^j·dα^{p−j}`; lowest term `d²(Dα)^p t^p` | holds | none |
| 2.2 conductor; char `p` | cusp; `y^p = x^p + x^{p+1}` | conductor `t²k[t]`, `D(t²) = 2t²`; `(y/x)^p = 1 + x`, `D(y/x) = 1/x ∉ F[x]` | holds | none |
| 2.3 higher derivations | lowest coefficient | `d′²(δ_iα)^p` at `t^{ip}`; common denominator exists (products of denominators) | holds for every domain | none |
| 3.1 splitting (headline) | idempotence, kernel, zero-divisor | `τ_x(x) = x − x = 0`; `τ_x∘τ_x = τ_x`; `δ_n(xz) = 0 ⇒ z = ±xⁿδ_n(z)`; `k⟦x,y⟧`: `τ_y(a) = a(x,0)` | holds | none |
| 3.2 Zariski's lemma | `D = (1+x)∂_y` | telescoping `D′(τ_x a) = 0`; `ker D = k⟦x⟧` over `ℚ` | holds | none |
| 4.3 Jordan–Chevalley parts | `k[x]/(x³)`, `x·d/dx`; `(x+x²)d/dx` | `D²(x²) = 4x² ≠ 2x²`; eigenvalues `0,1,2`; in char 2: `0,1,0` | statement holds; second Check's reason needs `char ≠ 2` | C03 |
| 4.4 formal Jordan (headline) | `(x+y)∂_x + y∂_y`; `x∂_x + (2y+x²)∂_y`; `x²∂_x` | `[D_S, x²∂_y] = (2−2)x²∂_y = 0`; `D(y+x²) = 3(y+x²)` for the Layer 4 example | holds in every characteristic | none |
| 5.2 Poincaré–Dulac (headline) | `λ = (1,2)`, `(1,−1)`, `(1,1)` | `(1,2)`: `x∂_x, y∂_y, x²∂_y`; `(1,−1)` char `p`: `x^{p+1}∂_x` resonant (`p+1 = 1`) | theorem holds; second Check false in char `p` | R05 |
| 6.2 saturated ↔ subspaces | `O·(x,0) ⊂ O²` on `𝔸¹`; `O·(x,y)` on `𝔸²`; `m_0 ⊂ O` | saturation `O·(1,0)`; quotient `≅ (x,y)` torsion free; saturation of `m_0` is `O` | holds; reflexivity argument checked (`G^{∨∨} → E` injective, image in `G`) | none |
| 7.1 tangent sheaf | cusp | `t⁻¹A ∩ t⁻²A = t·k[t]` | holds | none |
| 7.2 foliations | `∂_x, ∂_y + x∂_z`; `m_0T_X`; rank one | bracket `∂_z ∉ F_η`; `[aD, bD] = (aD(b) − bD(a))D` | holds | none |
| 7.3 birational form (headline) | `K·(x∂_x + y∂_y)`; `X = Spec k` | `O·(x∂_x + y∂_y)`; `Der_k(k) = 0`, one foliation | holds | none |
| 7.5 canonical divisor | `ℙ¹`, `θ = ∂_x` | `∂_x = −u²∂_u`, `div θ = 2[∞]`, `K_F = −2[∞]` | holds; `K_{T_X} = K_X` needs char 0 as cited | C01 |
| 8.1 integrability (headline) | `x dy`; `dz − y dx` | `dω(∂_x,∂_y) = 1`; `ω∧dω = dz∧dx∧dy`, `[∂_y, ∂_x + y∂_z] = ∂_z`, `ω(∂_z) = 1` | holds | none |
| 8.2 conormal | `F = O∂_x` | `(F_η)^⊥ = K dy`; `(T/F)^∨ = ker(Ω^{[1]} → F^∨)` | holds | none |
| 8.3 twisted forms | radial foliation; `x(y dx − x dy)` | zero locus origin (codim 2) vs line `x = 0` (codim 1) | holds | none |
| 8.4 pullback | `(x,y) ↦ x`; `t ↦ t^p`; `(x,y) ⇢ [x:y]` | `φ⁻¹(0) = O∂_y`; `d(t^p) = 0`; `d(y/x) ∝ x dy − y dx` | holds in char 0 | none |
| 9.1 invariance | cusp origin; `𝔽_p(s)`, `x^p − s` | every field in `t·k[t]d/dt` preserves `(t²,t³)` | third item false without normality | R03 |
| 9.3 Fitting ideals | Jacobian presentation; cusp | `D̃(J) ≡ C·J − J·G` mod `(f)`, minors stay in the minor ideal, any characteristic; `Fitt_1 = (x², y)` | holds | none |
| 9.4 blow-up lift | radial field, `∂_x`, chart `y = xt` | `∂(t) = 0`; `∂_x(t) = −t/x` | holds in every characteristic | none |
| 9.5 (d) `Sing⁺` invariant | any `f` at `Z ∈ Sing⁺` | `∂f ∈ m_Z` by definition | holds | none |
| 9.6 reduced points | ratios `1`, `−1`, `0`, `2/3` | Seidenberg-reduced ⇒ Mattei–Moussu-reduced; `2x∂_x + 3y∂_y` separates them | holds | C02 |
| 10.1 logarithmic forms | `V(xy)`; `k = 𝔽_p(s)`, `h = x^p − s` | `xy·d(dx/y) = (x/y)dx∧dy`; `dh = 0`, `1/h ∈ Ω⁰(log D)`, `h·h⁻² = 1/h` | third bullet false over imperfect `k` | R02 |
| 10.2 Saito's criterion | cusp; `V(xy)` | `E(h) = 6h`, `H(h) = 0`, `det = −6h`; `det(x∂_x, y∂_y) = xy` | holds | none |
| 10.3 SNC comparison | — | same statement as LogCalabiYauPairs §1.2 | second owner | R04 |
| 10.4 `F(log D)` | `O∂_x`, `V(xy)` | `F(log D) = O·x∂_x` | holds | none |
| 11.1 discrepancy | blow-up of `𝔸²`: `T_X`, radial, saddle; `Δ = ½V(x)`, `p = id` | `1`, `−1`, `0` (lift `x∂_x − 2t∂_t`); formula gives `0`, bullet gives `−½` | definition inconsistent off the exceptional locus | R01 |
| 11.2 classes | same three | radial: `a = −1 = −ε`; saddle: `a = 0`, `ε = 0`; `T`: `a = 1` | holds for exceptional `E` | none |
| 11.3 crepant pullback | radial, `Γ = E`, `E ⊂ Y` | `a(E,F,0) = −1`; `a(E,G,Γ)`: `0` (formula) vs `−1` (convention) | true only after R01 | R01 |

**Downstream use.** The statements were taken from the README's Summary and Downstream consumers (the definition and birational form that every later foliation roadmap states with; the singularity classes the minimal-model consumers and the proposed second part use; the formal decomposition the second part and singular-differential-equation roadmaps use).

- Downstream use: foliation on an integral scheme and its birational form (7.2, 7.3), 6 clauses: integral scheme locally of finite type over `k` → Mathlib; `T_X` → Tau Ceti `SheafOfModules.dual` of `Scheme.relativeDifferentials`; saturated → 6.1; closed under the bracket on affines → 7.1 with `relativeDifferentialsSectionsEquiv` and Mathlib `LieRinehartSubalgebra`; generic fibre in `Der_k(K)` → 7.1 with `relativeDifferentialsGenericStalkEquiv`; bijection → 6.2.
- Downstream use: `(F, Δ)` is canonical / log canonical (11.1, 11.2), 8 clauses: normal integral separated of finite type, char 0 → Tau Ceti `IsNormalScheme`; `K_F` → 7.5; `ℚ`-Cartier → AlgebraicModuliForArithmeticGeometryPartII §0.7; proper birational model and transform → 8.4; pullback `p^*` → MultiplierIdealsOfPairsAndPointSeparation §9.10a (a); `ε(E)` → 9.1; exceptional `E` → Tau Ceti `SchemeWeilDivisor`; the number `a(E, F, Δ)` → 11.1, well defined for exceptional `E`, two readings elsewhere (R01).
- Downstream use: formal Jordan decomposition (4.4), 5 clauses: perfect `k` → Mathlib `PerfectField`; complete local `k`-algebra with residue field `k` → Mathlib `IsAdicComplete`, `IsLocalRing`; `D(m) ⊆ m` and induced maps on `O/mʲ` → 4.2; semisimple and nilpotent parts are derivations → 4.3 with Mathlib `Module.End.exists_isNilpotent_isSemisimple`; uniqueness and limit → 4.4 with `Module.End.isNilpotent_isSemisimple_unique`.

**Organisation, house style, policy.** Twelve layers named by their mathematics; no sentence says the roadmap follows a source and no layer is named after a source's chapter. No LaTeX delimiters, no machine paths, no pull-request numbers or process words in the README. Proposed names are in italics and the Conventions say so. The second part is described as a later roadmap with what it would still need (formal intersection multiplicity and Noether's formula), not as an existing owner. Every cited work is in the manifest (20 entries: 14 certified, 5 uncertified, 1 waived).

Source independence: 11 passages compared with 8 sources (Brown–Kuan Theorem 1 and Theorem 6 proofs, Seidenberg §5, Druel §3.1 and Definition 5.4, Cascini–Spicer 2021 §2.2 and Definition 2.2, Araujo–Druel Remark 2.3, McQuillan §I.1, Martinet §1.1, Saito (1.1)–(1.5)), none shared beyond formulas and standard phrases of under ten words; largest share druel2021 and brownKuan1972, 12 each of about 102 locators; contents compared with both: independent (Druel's §3.1–3.2 appear as 8.3–8.4, an order the dependency of 8.4 on 8.3 forces, inside a layer with two further sections of its own; Brown–Kuan's two parts are Layers 1 and 3, separated by Seidenberg's theorem and differently scoped).

Research link: Layers 7–11 state the definitions and first properties used by McQuillan 2008, Araujo–Druel 2013, Druel 2021 and Cascini–Spicer 2021 and 2025 (minimal model programme for foliations); Layers 1–3 are Brown–Kuan 1972 and Seidenberg 1966; Layers 4–5 are Martinet 1981 (after Brjuno). Rests on the sources read.

## Not verifiable

- Seidenberg 1967 (Theorems 1, 5), Seidenberg 1968, Zariski 1965 (Lemma 4), Matsumura 1986 (Theorem 30.1), Bogomolov–McQuillan 2016: recorded as uncertified, cited by locator alone; not read. Each is an attribution beside an opened source or part of the motivation for the second part.
- McQuillan–Panazzolo 2013: waived; cited only in the motivation for the second part.
- Rebelo–Reis, §1 (the words "nilpotent" and "degenerate" in 9.6): not opened; outside the sample.
- Saito (1.6)–(1.8): located in the text, the garbled extraction of the displayed formulas did not allow a symbol-by-symbol comparison; the statements of 10.2 are the standard ones.
- Mattei–Moussu p. 498: the two conditions are legible up to recognition errors in the symbols for `ℕ`; read as "neither ratio a positive integer", which is what 9.6 states.
- The locators in the paragraph "Motivation for a second part" (Cascini–Spicer 2025 Lemmas 2.6, 2.8, 2.9, Propositions 2.2, 2.16; Druel Lemmas 3.4, 3.5, 5.9, Example 5.11; McQuillan Facts I.1.6–I.2.9; Araujo–Druel Lemma 3.10) were checked for existence in the opened texts where I met them (Proposition 2.2, Lemma 2.8, Proposition 2.16, Lemma 3.4, Lemma 3.5), not for content: they support no target of this roadmap.
- Elaboration: not available in this lane.
- Ownership against open pull requests was checked through the search over the open roadmap heads and by reading the heads of JetSchemesAndArcSpaces, FormalLagrangeInversion and LogCalabiYauPairs.

## Source issues

- none

## For the human reviewers

- **Scope.** The filed statement's last headline, Seidenberg's reduction theorem on surfaces, and the criteria for foliations by curves are left to a proposed "AlgebraicFoliations, Part II" (README, Scope and ownership), which is not on main, not open and not a package on the board.
- **Scope.** LogCalabiYauPairs (open, another author) and this roadmap both state the pole description of logarithmic forms along a strict normal crossings divisor (R04); which of the two owns it is a decision between the two authors.
- **Licence.** The thirteen opened texts are held locally by the operator; `cano2004` is read from a local copy of the Annals file, the others have open origins recorded in the manifest. Nothing reused as it stands.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70c60accb8dcd777a36c47b8c78063c1afe03848", "job": "REV-DESIGN-AlgebraicFoliations", "model": "fable", "worker": "chris-x26"} -->
