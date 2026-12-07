<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26758#issuecomment-7486060766 -->
Review (claude) of 260211e

Verdict: accepted

**Source independence:** 14 passages compared with 10 sources (Seidenberg 1966, Brown–Kuan, Martinet, McQuillan, Cascini–Spicer 2021 and 2025, Druel, Saito, Cano, Stacks), none shared beyond formulas and the hypotheses of quoted lemmas; largest share Brown–Kuan, Druel 2021 and Cascini–Spicer 2021, 12 each of about 108 locators; contents compared with brownKuan1972 and druel2021: independent (Brown–Kuan's §I and §II meet Layers 1 and 3 only through Theorems 1 and 6, with Layer 2 from another source between; Druel's §§3–5 are spread over Layers 7, 8, 9 and 11 in another order).

**Research link:** Layers 7–11 state the definitions and birational invariants (canonical class, invariance, discrepancies, singularity classes) in which the foliated minimal model programme of McQuillan 2008 and Cascini–Spicer 2021, 2025 is written; Layers 1–5 are Seidenberg 1966, Brown–Kuan 1972 and the normal forms of Martinet 1981. Rests on the README's sources, read.

**Summary.** The package is accepted: no stated result was found false, unsupported or unowned, `Suggested.lean` elaborates against the pins with `sorry` as its only warning, and every sampled locator supports the statement it is attached to. The supplier citations all resolve where they are cited, the dependency check reports no upward edge or cycle, and no other roadmap owns an object this one states. There are five small corrections and two format notes, none blocking.

## C01 — The conormal bijection of 8.2 is stated for normal `X`, while the Summary states it, and 8.4 uses it, without normality

A reader matching the Summary's fourth result to its layer finds different hypotheses. The Summary (the paragraph of the four results) lets `X` be integral and locally of finite type and says that in characteristic zero the foliations of codimension `q` correspond to the integrable `q`-dimensional subspaces of `Ω_{K/k}`; 8.2 opens "Let `X` be normal, integral and locally of finite type over `k`" before the same bijection; and 8.4 defines the pullback on integral schemes of finite type, not assumed normal, as "the foliation on `Y` whose conormal space is …", which needs that bijection on a non-normal `Y`. The bijection is 7.3 composed with the duality of 8.1, neither of which uses normality (on the cusp `Spec k[t², t³]`, which is not normal, each of `q = 0` and `q = 1` has one foliation, `T_X` and `0`, and one subspace, `0` and `Ω_{K/k}`). Only the conormal and normal sheaves need `X` normal. The smallest change: in 8.2 state the bijection for `X` integral and locally of finite type, and put "let `X` moreover be normal" before the definition of `N*_F`.

## C02 — The ring map `τ_δ` and the group of higher derivations are in the opening of Brown–Kuan's §I, not in its Preliminaries

The Conventions attribute "equivalently `R`-algebra maps `τ_δ : A → A⟦t⟧`" to "Brown–Kuan, Preliminaries", and 1.1 gives "Brown–Kuan, Preliminaries, p. 402" for the group of higher derivations and the automorphism. In the source the Preliminaries (brownKuan1972 lines 40–62, printed pp. 400–401) only define derivations and higher derivations; the extension to `O⟦t⟧`, the ring endomorphism `τ_D` and the sentence that `H(O, O)` is a group and `τ_D` an automorphism stand at the start of §I (brownKuan1972 lines 79–104, printed pp. 401–402), where the group law is itself quoted from Heerema. The page is right and the section label is not: write "Brown–Kuan, §I, pp. 401–402" in both places (and "Preliminaries, p. 401" for the definition).

## C03 — The first clause of the second bullet of 1.1 holds by unfolding the definitions

1.1 defines `I` to be `δ`-stable when every coefficient of `τ_δ(a)` lies in `I` for `a ∈ I`, and the Conventions define `I⟦t⟧` as the series with all coefficients in `I`; so "`I` is `δ`-stable iff `τ_δ(I) ⊆ I⟦t⟧`" asks an implementer for nothing. Brown–Kuan's Lemma 1 (brownKuan1972 lines 105–118) is about the map on the power series ring: `A` is differential iff `τ_D(A·O⟦t⟧) ⊆ A·O⟦t⟧`, which is the statement with content, and is what the route of 1.4 uses. Stating the bullet as "`I` is `δ`-stable iff `τ̃_δ(I⟦t⟧) ⊆ I⟦t⟧`, and then `τ̃_δ(I⟦t⟧) = I⟦t⟧` and `I` is `δ⁻¹`-stable" keeps the locator and makes the target a real one.

## C04 — The scope section gives the singularity theory to a second part that exists nowhere

"The singularity theory that rests on Layers 4, 9 and 11 belongs to *AlgebraicFoliations, Part II*" reads as a hand-over to an owner, and the first Downstream consumer repeats it. No roadmap of that name is on main, among the open roadmap pull requests, or among the board's packages, so a reader looking for Seidenberg's reduction theorem or the criteria for foliations by curves finds no owner. Say that these results are outside this roadmap and are planned as a second part; the list of results with their locators, and the remark on what the reduction theorem still needs (formal intersection multiplicities and Noether's formula), can stay as they are.

## C05 — The manifest records citations for sections that cite nothing

`sources.toml` lists Brown–Kuan as cited for 0.1, 0.2 and 1.3, Martinet for 4.1, Cascini–Spicer 2025 for 4.2 and Seidenberg 1966 for 9.2, but none of 0.1, 0.2, 1.3, 4.1, 4.2 and 9.2 carries a source locator in the README, so the manifest cannot be matched to the text and these targets have no locator. For the ones I read: 4.2 is supported by Cascini–Spicer 2025, §2.7 (the powers of `m` are invariant by the Leibniz rule, cascSpicer2025 lines 565–566) and §2.8 (the induced map on `m/m²`, lines 597–598); the two items of 9.2 on the normalisation and the conductor are the corollaries of Seidenberg 1966, §3 (seidenberg1966 lines 107–115). Add those locators, and for 0.1, 0.2, 1.3 and 4.1 either add the locator meant or remove the section from `cited_for`.

## N01 — In the "quotients" item of 4.4 the ideal should be proper

For `I = O` the quotient is the zero ring, which is not local, so the decomposition of 4.4 is not defined on it; "for a proper `D`-stable ideal `I`".

## N02 — A few lines run far past the wrap width of the rest of the file

The codimension convention (the line beginning "`codim F = dim_K Der_k(K) − rank F`"), the sentence on `Suggested.lean` in the Poincaré–Dulac item of 5.2, and the statement and route of 9.4 are single very long lines.

## Verified sound

**Elaboration.** `lake env lean` on `packages/AlgebraicFoliations/Suggested.lean` from the content repository: exit code 0, nine warnings, each `declaration uses sorry` (the nine theorems); no error, no `set_option`, no sorry'd data, one `import Mathlib` and one Tau Ceti module, `TauCeti.RingTheory.FittingIdeal.Basic`, which is used (`TauCeti.fittingIdeal`). The three definitions have real bodies. The elaborated types of the 12 declarations were compared with the README statements: all hypotheses are carried in the signatures, none is lost.

**One-tactic probe.** Each of the nine `sorry`s was replaced, on a copy, by `first | rfl | infer_instance | simp | (intros; simp_all) | decide`: an error remained at every one, so none is padding. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: (1) stable associated primes and primary decomposition, stated; (2) Seidenberg's theorem and its higher-derivation form, stated (the Noetherian form follows from the stated one and `completeIntegralClosure_eq_integralClosure`, which I checked by elaborating that corollary on a copy); (3) the formal Jordan decomposition and the Poincaré–Dulac form, stated; (4) the birational description and the correspondence with integrable subspaces, named in the module docstring as not statable. The docstring's reasons hold at the pins: neither library has saturation or torsion-free quasi-coherent submodules on a scheme (search of `Mathlib/AlgebraicGeometry` and `TauCeti/AlgebraicGeometry`), nor a de Rham differential on exterior powers of Kähler differentials. Also stated: 3.1, 3.2, 9.3 and Saito's criterion.

**Adversarial table** (values computed by me).

| Statement | Instances | Values | Result |
|---|---|---|---|
| Bracket convention | `[∂_x, x∂_x](x)` | `∂_x(x) − x∂_x(1) = 1` | holds |
| Exponential higher derivation (Conventions, 1.1) | `ℚ[x]`, `x²` | `(x+t)² = x² + 2xt + t²`: `δ_2 = 1`; `D²(x²) = 2` | holds |
| 0.1 colon and saturation | general | `aD(y) = D(ya) − yD(a)`; `s²D(a) = sD(sa) − saD(s)` | hold |
| 0.1 Check | `D = x∂_x + (x+y)∂_y` | `D(x²) = 2x²`, `D(xy) = 2xy + x²`, `D(y) = x+y ∉ (x², y)`, `D(y²) = 2xy + 2y² ∈ (x,y)²` | holds |
| 1.1 Taylor in char `p` | `𝔽_p[x]`, `x^p` | `δ_1 = 0`, `δ_p = 1 ∉ (x^p)` | holds |
| 1.3 primary ideals of `A⟦t⟧` | `ℤ`, `(4)`, `2 + t` | nilpotent `2` plus non-zero-divisor `t`: non-zero-divisor | holds |
| 1.4 `stable_associatedPrimes_and_primaryDecomposition` | `I = ⊤`; `(x², xy)`; `𝔽_p[x]`, `(x^p)` | `Ass = ∅`, `t = ∅`; `(x) ∩ (x,y)²` stable, `(x², y)` not; hypothesis fails for Taylor | holds; `Submodule.associatedPrimes` is `√(I : x)` prime (opened at the pin) |
| 2.1 route | binomial | `d·E(d)·(Eα)^i α^{p−i} = E(dα^i)·dα^{p−i}`; `t^p`-coefficient `d²(Dα)^p` | holds |
| 2.2 Checks | cusp; char `p` curve | conductor `t²k[t]`, `D(t²) = 2t²`; `D(y/x) = 1/x`, `(y/x)^p = 1 + x` | hold |
| 2.3 route | `i = 2` | common denominator the product of the `d_j`; lowest coefficient `d'²(δ_i α)^p` at `t^{ip}` | holds |
| Layer 2 example, char 2 | `D(t) = t⁻²` | `D(t²) = 0`, `D(t³) = 3 = 1` | holds |
| 3.1 `exists_powerSeries_equiv_of_higherDerivation` | `O` a field; `τ(x) = x+t`, `τ(y) = y+t²` | vacuous (`δ_1(0) = 0`); `τ_x(a) = a(0, y+x²)`, `O_1 = k⟦y+x²⟧`, `y = (y+x²) − x²`, `τ_x(δ_2 y) = 1 ≠ −1` | holds |
| 3.1 zero-divisor step | `x²w = 0` | `δ_2`: `w + 2xδ_1(w) + x²δ_2(w) = 0`, so `w ∈ xO` | holds |
| 3.2 `exists_powerSeries_equiv_ker_derivation` | `O_1 = ker D` | `D'(Σ a_i xⁱ) = Σ i a_i x^{i−1}`, zero iff `a_i = 0` for `i ≥ 1` over `ℚ` | holds |
| 4.2 `coefficientJacobian` | `D = y∂_x` | entry (row `x`, column `y`) `= 1` (also proved by `simp` on a copy); matrix of `D̄` is the transpose | holds |
| 4.3 Checks | `k[x]/(x³)` | `D²(x²) = 4x²` against `2x²`; `(x+x²)d/dx`: diagonal `0, 1, 2` | hold |
| 4.4 `existsUnique_formalJordanDecomposition` | `j = 0, 1`; `x∂_x + (2y+x²)∂_y`; `x²∂_x` | zero maps; `[D_S, x²∂_y] = (2·1 − 2)x²∂_y = 0`; `D = D_N` | holds |
| Layer 4 example | `x∂_x + (3y+x²)∂_y` | `D(y+x²) = 3(y+x²)`; char 3: `xy∂_x`, `y²∂_y`; char 5: `y²∂_x` (`6 = 1`) | holds |
| 5.2 bracket | `[S, x^P∂_i]` | `(⟨P,λ⟩ − λ_i)x^P∂_i` | holds |
| 5.2 `exists_formalCoordinates_poincareDulac` | `n = 0`; `P = 0`; `P = e_j` | `charpoly = 1` splits, `D = 0`; constant coefficient of `N(x_i)` is `0` since `φ` is local; `μ_j = μ_i` | holds; `φ⁻¹Dφ(x_i) = μ_i x_i + N(x_i)` matches the README |
| 6.1 Checks | `O·(x,0) ⊆ O²`; `O·(x,y)` | saturation `O·(1,0)`; quotient `≅ (x,y)` by `(a,b) ↦ ay − bx` | hold |
| 7.1 Check | cusp | `t⁻¹A ∩ t⁻²A = t·k[t]` | holds |
| 7.5 toric Check | cone `(1,n), (1,n+1)` | `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`, `dx∧dy = uⁿv^{n+1}du∧dv`, order `−n` along `V(u)` | holds |
| 8.1 convention and Checks | `x dy`; `dz − y dx` | `dω(∂_x,∂_y) = 1`; `ω∧dω = dz∧dx∧dy`, `[∂_y, ∂_x + y∂_z] = ∂_z` | hold |
| 8.3 Check | `x∂_x + y∂_y`; `q = n` | `ω_F = y dx − x dy`; `F = 0`, `ω = 1` | holds |
| 9.3 `fittingIdeal_kaehlerDifferential_stable` | cusp in char 0, 3, 2; `j > n` | `Fitt_1 = (x², y)`, `(y)`, `(x²)`, each stable; ideal `⊤` | holds; the wedge argument uses no characteristic |
| 9.4 | `m_0`, `x∂_x + y∂_y`; `∂_x` | `∂(y/x) = 0`; `−t/x` | holds |
| 10.1 Checks | `𝔽_p(s)`, `h = x^p − s` | `h·d(1/h) = −dh/h = 0`; `h·(1/h²) = 1/h` | hold |
| 10.2 `free_logDerivations_iff` | `h` a unit; `n = 0`; `O` a field; cusp; `xy` | both sides true (`v = b`, `det = 1`); empty determinant `1`; `det = 6x³ − 6y² = −6h`; `det = xy` | holds |
| Layer 10 example, char 2 | `h = y² + x³` | `∂h = a x²`, in `(h)` iff `h ∣ a`: free on `h∂_x, ∂_y` | holds |
| 10.4 | `O∂_x`, `V(xy)` | `F(log D) = O·x∂_x` | holds |
| 11.1 Checks | blow-up, `y = xt` | `∂_x∧∂_y = x⁻¹∂_x∧∂_t`, `a = 1`; radial `a = −1`, `ε = 1`; saddle lift `x∂_x − 2t∂_t`, `a = 0`, `ε = 0` | hold |
| 11.3 Check | radial | `Γ = E`, `a(E, G, Γ) = −1 = a(E, F, 0)` | holds |
| 9.6 | `2x∂_x + 3y∂_y`; `x²∂_x + y∂_y` | Mattei–Moussu reduced, not Seidenberg (`2/3 ∈ ℚ_{>0}`); both reduced | holds |

**Sampled locators** (15 targets, all read at the locator).

- 2.1, 2.3: Seidenberg 1966, §3 Theorem and corollaries, §4, §5 (seidenberg1966 lines 62–131, 219–227, 233–261). Hypotheses and proof route as stated.
- 3.2 (and 3.1, 1.4): Brown–Kuan, Theorem 1 pp. 402–403, Theorem 6 pp. 412–413, Corollary 1, Examples 2 and 3 (brownKuan1972 lines 120–136, 469–594). The README's `O_1 = ker D` is stronger than the source's `δ(O_1) = 0` and is correct (table).
- 4.2: no locator in the section (C05); Cascini–Spicer 2025, §§2.7–2.8 supports it.
- 4.3, 4.4, 5.1, 5.2: Martinet, §1.1 with Remarque 2, §1.2 Proposition 1, the definition of normal form and the remark after it, §2.1 (martinet1981 lines 36–80, 117–150); McQuillan, Reminder I.2.3 (mcquillan2008 lines 784–809), complete regular local ring with algebraically closed coefficient field, as the README says; Cascini–Spicer 2025, §2.7 with its item (3) (cascSpicer2025 lines 562–590).
- 6.1, 7.1, 9.4: Stacks, Definition 31.11.2, Lemmas 31.11.3, 31.11.12, 31.33.2, Definition 31.12.1 (stacksDivisors lines 704–724, 768–773, 786–787, 3697–3710).
- 8.3: Druel, §3.1 (druel2021 lines 363–373).
- 10.1, 10.2: Saito, (1.1)–(1.8), the criterion (1.8) ii on printed p. 270 (saito1980 lines 45–60, 97–129, 182–255); analytic there, as the README says.
- 10.3: Cano, §1.1, printed p. 918 (cano2004 lines 510–527).
- Also read: Cano, Introduction p. 910 (lines 159–165, 240–246); Mattei–Moussu, Chapter IV §3, p. 498 (matteiMoussu1980 lines 1028–1033); Rebelo–Reis §1 (rebeloReis lines 111–114); Cascini–Spicer 2021, Definitions 2.1, 2.2, Lemma 2.6 (cascSpicer2021 lines 334–354, 406–409); Druel, Definition 4.1 and Lemma 4.2 (druel2021 lines 499–514).

**Library declarations opened at the pins** (44 names; all exist where cited). Mathlib: `Submodule.associatedPrimes` (`RingTheory/Ideal/AssociatedPrime/Basic.lean`), `Submodule.IsMinimalPrimaryDecomposition` and `image_radical_eq_associated_primes` (`RingTheory/Lasker.lean`), `IsAlmostIntegral`, `completeIntegralClosure`, `completeIntegralClosure_eq_integralClosure` (`RingTheory/IntegralClosure/IsIntegral/AlmostIntegral.lean`; Noetherian domain with `IsFractionRing`), `Module.End.exists_isNilpotent_isSemisimple`, `isNilpotent_isSemisimple_unique` (`LinearAlgebra/JordanChevalley.lean`; finite dimension, perfect field, commuting parts), `LieRinehartSubalgebra` (arguments `A L`), `Derivation.commutator_apply`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `MvPowerSeries.pderiv`, `MvPowerSeries.subst`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`, `Scheme.RationalMap`. Tau Ceti: `TauCeti.stableDerivations` and its lemmas, `Derivation.liftQuotient` (for a derivation vanishing on the ideal, as 0.1 uses it), `Derivation.extendOfIsLocalization`, `Derivation.continuous_adic`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`, `Derivation.apply_eq_zero_of_isAlgebraic`, `MvPowerSeries.pderiv_subst`, `LieDerivation.exists_isNilpotent_isSemisimple` (algebraically closed field), `TauCeti.Algebra.conductor`, `AlgebraicGeometry.Scheme.Hom.conductor`, the four `relativeDifferentials…` equivalences, `SheafOfModules.dual`, `TauCeti.AlgebraicGeometry.SchemeWeilDivisor` (finitely supported, as the toric Check needs), `CartierDivisor.toWeilDivisorHom`, `IdealSheafData.blowup`, `TauCeti.fittingIdeal` with `fittingIdeal_eq_minorsIdeal_ker` (natural-number subtraction `n − k`, harmless: the ideal is `⊤` beyond `n`), `TauCeti.IsRegularLocalRing.free_of_isReflexive` (dimension at most two).

**Duplication audit.** Searched the pinned libraries by object (higher derivations, Jordan parts of derivations of commutative algebras, logarithmic derivations, stability of Fitting ideals under derivations, saturation of subsheaves): nothing states any of the twelve declarations; the library near-matches are unrelated lemmas. Searched the roadmaps on main and the open pull requests for Seidenberg's theorem, Zariski's lemma (the one in LogCalabiYauPairs is a different lemma, on divisors over a variety), the Poincaré–Dulac form, Saito's criterion, logarithmic vector fields, foliated pairs and saturation: no second owner. NashBlowups §4.3 (minimal primes of a derivation-stable ideal in a Noetherian `ℚ`-algebra) is cited by 1.2, which states the higher-derivation form in every characteristic; VectorBundlesAndIsocrystals' saturation on its curve is the special case named in the scope section; LogCalabiYauPairs §1.2 defines the logarithmic forms along a normal crossing divisor and 10.3 imports them, 10.1 keeping the definition for an arbitrary reduced divisor.

Overlap check: read LogCalabiYauPairs, JetSchemesAndArcSpaces, MultiplierIdealsOfPairsAndPointSeparation, NashBlowups, PCurvature (AdoIwasawa has no object in common); logarithmic forms along a normal crossing divisor: LogCalabiYauPairs; Hasse–Schmidt derivations: JetSchemesAndArcSpaces; discrepancies of pairs and pullback of `ℚ`-Cartier divisors: MultiplierIdealsOfPairsAndPointSeparation; the Lie derivative on differentials and minimal primes of derivation-stable ideals over `ℚ`: NashBlowups; the `p`-th power of derivations: PCurvature; each is cited, none restated.

**Supplier citations resolved.** On main: NashBlowups §§4.2–4.4; DiophantineApproximationAndTranscendence §5.4 (the differentials of a transcendence basis) and §5.6 (de Rham differential, `lieDerivativeOneForm`, `lieDerivativeOneForm_eq_cartan`, `lieDerivativeOneForm_evaluate`); FormalLaurentPuiseux §§1.4, 1.6; SchemeAndStackFoundations §§0.6 (all five names), 0.30, 3.4, 4.17; PurityForFlatCohomology §7.4; DynamicalDegreesOfRationalMaps §1.1; AlgebraicModuliForArithmeticGeometry §9.10 (`logDeRhamComplex`, SNC relative to `k`); CrystallineCohomology §CR.5.1; AlgebraicModuliForArithmeticGeometryPartII §0.7; K3Surfaces §0.2 (the openwise commutator); PCurvature §§0.2–0.3; VectorBundlesAndIsocrystals, "Saturation and torsion degree on the geometric curve". At the heads of open pull requests that add the roadmap: JetSchemesAndArcSpaces §0.2 (the exponential is in its Checks, as 1.1 says), LogCalabiYauPairs §1.2, FormalLagrangeInversion §§3.1–3.2 (`existsUnique_subst_inverse_iff`), MultiplierIdealsOfPairsAndPointSeparation §9.10a. These four are not on main, so the pull request that ports this package depends on them and should say so. No declared supplier gaps.

**Dependency check.** Output: `depcheck: 50 roadmaps, 255 edges, 0 problem(s)`; no UPWARD or CYCLE line.

**Organisation.** The layers are named by their mathematics and their order is forced by the `*Needs:*` lines (3 needs 1.1; 4.4 needs 4.3; 5 needs 4; 7 needs 6; 8 needs 7; 9 needs 1–4 and 7; 10 needs 9; 11 needs 7–9). No sentence says the README follows a source.

**Downstream use.**

- Downstream use: the birational description of foliations (7.3; the target's "foliations on schemes" and the Summary's fourth result), 6 clauses: `X` integral, locally of finite type → Conventions and Mathlib; `T_X` → Tau Ceti `SheafOfModules.dual` of `Scheme.relativeDifferentials` (7.1); saturated quasi-coherent submodule → 6.1; closed under the bracket → 7.1, 7.2; generic fibre in `Der_k(K)` → Tau Ceti `relativeDifferentialsGenericStalkEquiv`; target `LieRinehartSubalgebra K (Derivation k K K)` and the inverse `V ↦ T_X ∩ V` → Mathlib and 6.2. Not statable at the pins for want of the carrier of 6.1, as the docstring says.
- Downstream use: Seidenberg's theorem for a Noetherian domain (2.2; the Summary's second result), 4 clauses: domain containing `ℚ` → Mathlib; `D(A) ⊆ A` on the fraction field → signature of `derivation_mem_completeIntegralClosure`; almost integral closure → Mathlib `completeIntegralClosure`; integral closure for Noetherian `A` → Mathlib `completeIntegralClosure_eq_integralClosure`. Written and proved from the headline on a copy in two lines (`rw [← completeIntegralClosure_eq_integralClosure]; exact derivation_mem_completeIntegralClosure D hD`); it needed only `[IsNoetherianRing A]` beyond the headline's binders.
- Downstream use: the formal Jordan decomposition at a singular point of a foliation by curves (9.6; the consumer named in the plan, the second part), 5 clauses: completion `Ô` with residue field `k` → 9.6 hypothesis `κ(x) = k`; extension of `∂` to `Ô` → 0.2; `∂(m) ⊆ m` → 9.5 (iii); perfect field → characteristic zero; the decomposition and stability of invariant ideals → 4.4.

Source independence: 14 passages compared with 10 sources (Seidenberg 1966, Brown–Kuan, Martinet, McQuillan, Cascini–Spicer 2021 and 2025, Druel, Saito, Cano, Stacks), none shared beyond formulas and the hypotheses of quoted lemmas; largest share Brown–Kuan, Druel 2021 and Cascini–Spicer 2021, 12 each of about 108 locators; contents compared with brownKuan1972 and druel2021: independent (Brown–Kuan's §I and §II meet Layers 1 and 3 only through Theorems 1 and 6, with Layer 2 from another source between; Druel's §§3–5 are spread over Layers 7, 8, 9 and 11 in another order).

Research link: Layers 7–11 state the definitions and birational invariants (canonical class, invariance, discrepancies, singularity classes) in which the foliated minimal model programme of McQuillan 2008 and Cascini–Spicer 2021, 2025 is written; Layers 1–5 are Seidenberg 1966, Brown–Kuan 1972 and the normal forms of Martinet 1981. Rests on the README's sources, read.

## Not verifiable

- Seidenberg 1967 (Theorems 1 and 5), Seidenberg 1968, Zariski 1965 (Lemma 4), Matsumura 1986 (Theorem 30.1), Bogomolov–McQuillan 2016 and McQuillan–Panazzolo 2013 are recorded as uncertified or waived and were not read; each is an attribution beside a source that was read, or belongs to the scope paragraph.
- Outside the sample and not read at the locator: Araujo–Druel (Definitions 2.1–2.5, Remark 2.3, Lemma 2.7), McQuillan's Definitions I.1.1–I.1.5 and §I.1, Druel's §2.5, §2.6, §3.2, §3.4 and Definition 5.4, Cascini–Spicer 2025 Lemma 2.1, Cano–Roche–Spivakovsky §0.
- Ownership against the open pull requests was checked through the search of their roadmap folders at their heads and the overlap report; the folders of the large multi-roadmap pull requests were not read one by one.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "260211e2d41ec4a79c5a21c096ad4d9e7e6465ab", "job": "REV-PKG-AlgebraicFoliations", "model": "fable", "worker": "chris-x30"} -->
