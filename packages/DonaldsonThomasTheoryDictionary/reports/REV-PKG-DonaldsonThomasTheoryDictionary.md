<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7789234165 -->
Review (claude) of b85308c

Verdict: needs_changes

**Source independence:** 14 passages compared with 12 sources, none shared beyond formulas and lists of hypotheses; largest share KS08, 41 of 398 source citations; contents compared with KS08: independent (10.1–10.4 draw on KS08 §§2–6, but 10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order is forced by the needs lines of 10.2–10.4).

**Research link:** the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Euler characteristic is defined by `H^i_c(Y, ℚ_ℓ)` and cited to a section that constructs compactly supported cohomology for torsion coefficients only

   Every weighted Euler characteristic of Layer 0, and through it the Behrend function, the stack functions' Euler-characteristic quotient and the Joyce–Song invariants, rests on the convention `χ(Y) = Σ(−1)^i dim H^i_c(Y, ℚ_ℓ)`. The Conventions (the bullet "Euler characteristics", lines 64–66) call this "the compactly supported étale cohomology of EtaleCohomologyFoundations F.2.5", and the needs line of 0.1 (lines 128–129) cites "F.2.5, F.3 (compactly supported cohomology and its finiteness)". An implementer who opens F.2.5 finds no `ℚ_ℓ`: that section defines `RΓc(X, K) = RΓ(Spec k, Ra_! K)` "with the canonical lower-shriek functor of §0.8 on its torsion domain", and F.3 is finiteness and Artin vanishing for torsion sheaves. In EtaleCohomologyFoundations the adic theory is Layer F.4: §F.4.3 gives the adic compact-support comparison on F.2's separated finite-type domain, and §F.4.5 ("Rational realization and finite-dimensional cohomology") the rational coefficients and the finite dimension.

   The smallest change: in the Conventions bullet and in the needs line of 0.1 (and in the contract line for EtaleCohomologyFoundations at the end), cite §§F.4.3 and F.4.5 for `H^i_c(Y, ℚ_ℓ)` and its finite dimension, keeping F.2.5 for the lower-shriek functor underneath. Alternatively define `χ` with `𝔽_ℓ` coefficients, which F.2.5 and F.3 do supply; the values of the Checks (`χ(ℙ¹) = 2`, `χ(𝔸¹) = 1`, `χ(𝔾_m) = 0`) are the same either way.

2. **F02** (P2) The realisation `(S^an × EG^an)/G^an` of a quotient stack uses the classifying space of a topological group, and the cited AlgebraicTopology §8.8 treats discrete groups only

   In 4.5, the bullet "Atlases" concludes that the Čech nerve of `S → [S/G]` "gives `(S^an × EG^an)/G^an`" (line 900), and the Checks compute `B𝔾_m^top ≃ ℂP^∞` and `H^*(BGL_n)`. Here `G^an` is a Lie group such as `GL_n(ℂ)`. The needs line (lines 944–945) and the contract list give "AlgebraicTopology … §8.8 (classifying spaces)" for this. AlgebraicTopology §8.8 is "Nonabelian classifying spaces": it "own[s] the single generic bar/nerve construction for every discrete group π" and proves that it is a `K(G, 1)`; the Tau Ceti declaration behind it, `TauCeti.classifyingSpace` (`TauCeti/AlgebraicTopology/ClassifyingSpace/Basic.lean`), takes `[Group G]` with no topology. For `G = 𝔾_m` that construction is a `K(ℂ^×_disc, 1)`, not `ℂP^∞`, so the Check on `B𝔾_m^top` would be false if read against the cited section.

   The universal principal bundle of a topological group is in CharacteristicClasses C1.1b ("Numerable joins and frame specialization"): "For every Hausdorff topological group G … the principal universal join model `B_join(G)`". The smallest change: cite CharacteristicClasses C1.1b for `EG^an → BG^an` in the needs line of 4.5 and in the contract list under CharacteristicClasses, and drop §8.8 (or keep it only if a discrete group is used somewhere, which I did not find).

3. **F03** (P2) The Segre-class unit added to SchemeAndStackFoundations cites Fulton §4.1, a locator that neither README gives

   A unit added to a supplier cites a source only with a locator that this roadmap's README or the supplier's README already gives. The unit "5.14 Segre classes of cones and of closed subschemes" opens its definition of a cone with "(Fulton 1998, §4.1)". This roadmap's README does not cite Fulton at all (and the manifest does not record it), and SchemeAndStackFoundations cites Fulton 1998 at many places (§§2.1, 2.3–2.5, 5.2, 6.1, 8.1, 15.1–15.2, Appendix B.5, Theorems 1.4, 3.3, 6.2–6.7 …) but never at §4.1; I searched its README for the string. I did not read Fulton's text, so I say nothing about whether the locator is right.

   The smallest change is to delete the parenthesis: the unit defines the cone, its projective completion and the class in full, and proves both formulas from §§0.3 and 5.2–5.5, so it stands as a unit that derives its statement from the sections its needs line cites. (If a citation is wanted, it must be one of the locators SchemeAndStackFoundations already gives, for instance the Appendix B.5 that its §5.4 cites for the projective-bundle convention, after checking that it covers cones.)

**Summary.** The package needs changes, for three narrow reasons, all about what is cited rather than what is stated: two supplier citations point at sections that do not state what the text takes from them (rational compactly supported étale cohomology, and classifying spaces of topological groups), and the Segre-class unit added to SchemeAndStackFoundations cites a source with a locator that neither README gives. The mathematics I recomputed (every Check of the sampled sections, the headline statements and the five added supplier units) is correct, the sampled locators agree with the texts, and `Suggested.lean` elaborates with `sorry` as its only warning and is not padding. There are three small corrections and two format notes, none blocking.

## C01 — "These classes lie in `S̲F̲(Spec K)` and not in `SF(Spec K)`" is said of `[pt]` as well, which lies in `SF`

In the Check of 6.1 on `χ^na` (lines 1224–1227) the two classes in play are `[pt]` and `[𝔾_m × B𝔾_m]`, and the last sentence says of "these classes" that they are not in `SF(Spec K)` because `B𝔾_m → Spec K` is not representable. The class `[(Spec K, id)]` is representable and is in `SF(Spec K)`; only the generator `[𝔾_m × B𝔾_m]` is not a generator of `SF`. Say "so the second generator is not one of `SF(Spec K)`, and the relation is not a relation among generators of `SF`".

## C02 — "The μ₂-torsor of SchemeAndStackFoundations §2.11" names a notion that section does not have

The Conventions (lines 80–83), 2.4 and 3.1 call the bundle comparing two square roots "the μ₂-torsor of SchemeAndStackFoundations §2.11". §2.11 is Hilbert 90 and the Kummer sequence; what it gives is `H¹_fppf(X, μ_n)` "as pairs of a line bundle and a trivialisation of its n-th power", which is exactly the comparison of two square roots, but as classes. Torsors under a group scheme are defined in §1.15 ("Torsors, torsor classes and the multiplicative group"). Cite §1.15 for the torsor and §2.11 for its description by a line bundle with a trivialised square.

## C03 — The Hilbert scheme `Hilb^d(𝔸³)` of 4.3 is cited to a section stated for projective morphisms

The needs line of 4.3 cites SchemeAndStackFoundations §4.14 for Hilbert schemes, and the last Check identifies the commuting locus of `NHilb_(3,d)` with `Hilb^d(𝔸³)`. §4.14 proves representability "for `X → S` projective"; `𝔸³` is not. Say in the Check that `Hilb^d(𝔸³)` is the open subscheme of `Hilb^d(ℙ³)` of subschemes contained in `𝔸³` (or cite the Quot functor of length-`d` quotients of `O_(𝔸³)` in that form).

## N01 — In the Check of 5.1 on `O_C ⊕ O_p` the comparison is with the whole sheaf, the definition's with the quotient

The definition says `τ(F) ≤ τ(E/F)`; the Check (line 1018) compares `τ(O_p)` with `τ(O_C ⊕ O_p)`. Both have degree 1, so the conclusion stands; comparing with `τ(O_C)` matches the definition.

## N02 — The contract list names EtaleHomotopyTypes §5.3a, which no section uses

Line 2368 lists §5.3a; 4.5 cites §§5.2 and 5.4 only. Drop it or say it is the special case that §5.4 extends.

## Questions for the author

- In 11.3 the class of `(I, trivialisation)` is placed in "the K-theory of `(𝒳^top, (𝒳∖Z)^top)`" and TopologicalKTheory T3 is cited. T3 builds relative classes from triples `(E, F, σ)` and compares them with `K_red(X/Y)` "for compact Hausdorff closed pairs". The pair here is a pair of homotopy types with an open subspace, and `I` is a perfect complex rather than a pair of bundles. Is the class meant as a map of pairs into `(BU × ℤ, pt)`, with the Chern character pulled back from there? If so, saying that in the bullet would spare the reader T3's compactness hypotheses. I could not decide from the two texts whether T3 covers it.
- In 9.1 the README says that JOY21 Definition 4.1 lists three axioms only and omits translation covariance. I checked the counterexample (it is correct) but did not open JOY21 at Definition 4.1.

## Supplier citations

Resolved against the roadmap repository's main branch, and against the open heads of QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary, both earlier in the merge order. The five sections this package adds (SchemeAndStackFoundations §§1.33 and 5.14, MixedHodgeModulesAndIrregularHodgeTheory §§1.6 and 1.7, EtaleHomotopyTypes §5.4) are marked "added".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SchemeAndStackFoundations §1.19 | yes | yes | algebraic and Deligne–Mumford stacks |
| Conventions, 0.1 | EtaleCohomologyFoundations F.2.5, F.3 | yes | no | torsion coefficients only; R01 |
| Conventions, 3.1, 3.2, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.3, 1.4 | yes | yes | varieties there are separated schemes of finite type over ℂ; `pφ_f = Rφ_f[−1]` with monodromy |
| Conventions, 2.4, 3.1 | SchemeAndStackFoundations §2.11 | yes | yes, as classes | C02 |
| 0.1, 1.1, 2.3, 3.4, 6.1 | SchemeAndStackFoundations §§1.18, 1.19, 1.20, 1.21 | yes | yes | stacks, points, inertia, quotient stacks |
| 0.2 | NashBlowups §§2.1, 2.2 | yes | yes | `nashBlowup`, Nash cotangent bundle `L`; `nashBlowupHom_isProper` |
| 0.2 | SchemeAndStackFoundations §§5.2, 5.4 | yes | yes | degree on `CH_0` of a proper scheme; Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | added | yes | `s(Z, Y) = s(C_Z Y)` |
| 0.3, 2.1, 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models, analytification |
| 0.3, 2.1, 2.4, 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes | §7.5 holomorphic cotangent and canonical bundles |
| 1.1 | SchemeAndStackFoundations §5.5 | yes | yes | `normalCone` |
| 1.1 | VirtualFundamentalClass §§1.5, 5.3 | yes | yes | cones on stacks; intrinsic normal cone `𝔠_X` of a Deligne–Mumford stack |
| 2.4, 7.2 | SchemeAndStackFoundations §1.22 | yes | yes | `Stacks.QCoh`, pullback, pushforward, `presentationEquiv` |
| 2.4, 10.3 | AlgebraicVectorBundles §§3.1, 3.2 | yes | yes | exterior powers; determinant of an extension |
| 2.5 | ComplexKahlerGeometry §§1.3, 2.5 | yes | yes | type calculus and pullback; sheaves `Ω^p` |
| 3.1, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added | yes | analytic constructible complexes, perverse stack property, `pφ_f` |
| 3.4, 4.5, 8.1, 8.2, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.3 | yes | yes | six operations, duality, perverse cohomology, `j_!*` |
| 4.1, 4.5 | QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 | yes (open head) | yes | test rings, `Mod`, perfect modules, prestacks and points |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes | yes | animated rings |
| 4.1, 10.1 | DGAInfinity §§1.2, 1.3, 5.5, 2.3, 3.4, 9.2 | yes | yes | dg categories and modules, `Perf`, A∞ categories, Kadeishvili, Calabi–Yau structures |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | yes | perfect complexes |
| 4.2, 7.1 | QuiverRepresentations §§0.1, 1.1, 4.1 | yes | yes | path algebra, representations, standard resolution and Ext |
| 4.2, 4.3 | SchemeAndStackFoundations §1.17 | yes | yes | categorical and geometric quotients |
| 4.2, 5.4, 7.1, 8.2 | SchemeAndStackFoundations §1.33 | added | yes | definition, Theorem 4.16 items, universality, affine quotients |
| 4.2 | ZigzagPreprojective §6.1 | yes | yes | Ginzburg algebras |
| 4.3, 5.1, 6.2, 11.1, 11.2 | SchemeAndStackFoundations §4.14 | yes | yes, for projective `X` | C03 |
| 4.4 | SchemeAndStackFoundations §2.18; SchemeKTheoryOperations §1.3 | yes | yes | derived categories; `IsPerfectComplex` |
| 4.4, 5.4 | AlgebraicModuliForArithmeticGeometry §§5.1, 7.3 | yes | yes | rigidification along a closed flat finitely presented subgroup of inertia; Picard stacks |
| 4.4, 6.2, 6.4 | ComplexComparisonPartII §C3.2c | yes | yes | `cohStack_algebraic` |
| 4.5 | EtaleHomotopyTypes §5.2 | yes | yes | `Sing_an` of simplicial schemes |
| 4.5 | EtaleHomotopyTypes §5.4 | added | yes | smooth surjections onto separated schemes of finite type |
| 4.5, 7.1, 11.3 | AlgebraicTopology Layers 2 and 6 | yes | yes | singular homology; cohomology, products, duality |
| 4.5 | AlgebraicTopology §8.8 | yes | no | discrete groups only; R02 |
| 4.5, 9.2, 11.3 | CharacteristicClasses C3.2, C5.2, C6.2 | yes | yes | Chern classes; Borel's theorem; Chern character |
| 4.5, 11.3 | TopologicalKTheory T2, T3 | yes | T2 yes; T3 see Questions | `BU × ℤ`; relative triples |
| 4.5, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added | yes | flat pullback, base change, agreement with smooth pullback |
| 5.1 | SchemeAndStackFoundations §2.6 | yes | yes | coherent cohomology |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes (open head) | yes | `p_H(F, m) = χ(F(mH))/r` on normal projective varieties |
| 5.2, 5.4, 10.4 | BridgelandStability §§0.1, 1.2, 2.2, 3.1, 7.1, 7.2 | yes | yes | slicings, t-structures of a slicing, pre-stability, support property, tilt at a torsion pair |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | yes | torsion theories and tilted t-structures |
| 5.2, 5.3 | SchemeAndStackFoundations §§5.8, 5.10 | yes | yes | Chern character, Todd class, Riemann–Roch; numerical equivalence on surfaces |
| 5.2, 5.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.1, 1.2, 1.7 | yes | yes | `N¹_ℝ`, Néron–Severi finiteness, ampleness |
| 5.3 | K3Surfaces §0.1 | yes | yes | `IsAlgebraicK3` over an algebraically closed field |
| 6.1, 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes | `K₀Var k` |
| 6.1 | ReductiveGroups §7.1; GroupSchemesOverABase §3.5 | yes | yes | maximal tori; centralisers, normalisers and `N/Z` |
| 6.4, 7.1 | GrothendieckEulerForms §§5.4, 5.8, 7.2 | yes | yes | Ext-Euler value; Ringel form for acyclic quivers; numerical quotients |
| 7.2 | SchemeAndStackFoundations §§1.22a, 2.6, 2.18 | yes | yes | `QCoh.flatBaseChange`; `proper_fibreDimension_vanishing`; total direct images |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes (open head) | yes | items (b) and (d), for `X` affine |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3; StablePeriodicCurved §2.4, Layer 7 | yes | yes | Verdier quotients; singularity category; matrix factorisations |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes | `FormalVertexAxioms`, covariance listed as an axiom |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | yes | jet schemes |
| 10.4 | MotivesAndAlgebraicCycles §§1.7, 2.3 | yes | yes | `MotiveMod I`; homological quotients |
| 10.4 | ScatteringDiagrams §§0.3, 4.3 | yes | yes | completions; `QuantumMonoidAlgebra R q β` |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes | enhanced and quasi-coherent derived categories |
| 11.2 | SchemeAndStackFoundations §§1.21, 3.4, 5.10 | yes | yes | line bundles with a section; divisor classes; surfaces |
| Scope | CountingBundlesAndHallAlgebrasOfCurves §11.5 | yes | yes | Euler-characteristic Hall Lie algebra |
| added §5.14 | SchemeAndStackFoundations §§0.3, 5.1, 5.2, 5.3, 5.4, 5.5 | yes | yes | relative Proj; pushforward; `c_1`; Segre classes of bundles with the rank shift `e + i`; `normalCone` |
| added §1.33 | SchemeAndStackFoundations §§1.18–1.22, 1.22a, 1.23 | yes | yes | `IsCohomologicallyAffine`, `Groups.IsLinearlyReductive`, tame coarse spaces |
| added §1.6 | MixedHodgeModulesAndIrregularHodgeTheory §§1.1–1.4; EnhancedDerivedSheaves §§0.1–0.4, E1.4; ComplexComparisonPartII §C-1.1 | yes | yes | |
| added §1.7 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.6; ComplexComparisonPartII §§C-1.1, C-1.2 | yes (1.6 added) | yes | completed stalks in §C-1.2 |
| added §5.4 | EtaleHomotopyTypes §5.2; Orbifolds §§4.3, 4.9; CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; GeneralizedCohomology §G2.1 | yes | yes | §4.3 states realisation descent for the Čech nerve of a numerable surjective submersion from local sections and a partition of unity |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 stack pushforward `m_φ` | `[Spec K/μ₂] → pt`; `B𝔾_m → pt` | `χ(pt)/χ(μ₂) = 1/2`, naive value 1; `χ(𝔾_m) = 0`, undefined | agrees with JOY06 Definition 5.1 (12)–(13) | none |
| 0.2 Euler obstruction | smooth point; node; cusp | `s(P, V) = [P]`, Eu = 1; Nash fibre two reduced points, Eu = 2; `(t², t³) = (t²)`, Eu = 2 = multiplicity | true | none |
| 1.1 Behrend function (headline) | fat point; node; `B𝔾_m`; product of fat points | cone `K[x,t]/(x²)`, `c = 2[0]`, `ν = 2`, Milnor formula `(−1)(1 − 3) = 2`; `c = −[L₁] − [L₂]`, `ν(0) = −2`; `(−1)¹·1 = −1`; `2·2 = 4` | true | none |
| 2.1 sheaf `S_X` | `K[x]/(x²) ⊂ 𝔸¹`; char `p`, `X = 𝔸¹` | `d(a + bx + cx² + ex³) ≡ (b + 2cx)dx mod x²`, so `S = K ⊕ Kx³`; `d(x^p) = 0`, `S⁰ = 0`, `x^p ∉ K` | true; the splitting fails in char `p` as the README says | none |
| 2.1 affine form and `sSections_map_eq_span_idempotents` (headline) | `A = 0`; `I = ⊤`; `K = ℝ`, `A = ℂ`; an idempotent `ē` | both sides `⊥`; both sides `⊥`; left side `ℂ`, right side `ℝ`; lift with `e² − e ∈ I²`, `(2e − 1)² = 1 + 4(e² − e)`, so `de ∈ I·Ω` | true; forward inclusion: `df̄ = 0` on each component of `Spec A/√I`, and the kernel of `d` on a finitely generated field over `K` is `K` | none |
| 2.2 non-example `K[x,y]/(x,y)²` | chart of dimension `n` | ideal needs `(n − 2) + 3 = n + 1` generators, `n` partials available | true | none |
| 2.5 L-charts | `Ψ(x,y) = (2x, y/2)` | `(x, x²) ↦ (u, u²/8)`, graph of `d(u³/24)`; pulled back `(2x)³/24 = x³/3` | true | none |
| 3.1 twist | double cover of `ℂ^×` | `H⁰(ℂ^×, L_Q) = 0` against `H⁰(ℂ^×, ℚ) = ℚ` | true | none |
| 3.2 twisted monodromy (headline) | `n = 0, 1, 2`; `x³` | `n = 1`: `M = −1` on `H̃⁰ = ℚ`, `τ = (−1)(−1) = 1`; general `n`: `M = (−1)ⁿ`, `τ = 1`; `x³`: rank 2, stalk Euler characteristic `(−1)(1 − 3) = 2` | agrees with BBDJS15 Example 2.14, (2.13) | none |
| 4.2 slope stability | `Q = (1 → 2)`, `d = (1, 1)`; King replacement | `Ξ(S₂) = −x₂`, `Ξ(ρ) = −(x₁ + x₂)/2`, semistable iff `x₂ ≥ x₁`; `Ξ(e) ≤ Ξ(d)` iff `θ(e) ≤ 0`, and `Ξ′(e) = θ′(e)/|e|`, `Ξ′(d) = 0` | true; μ-generic agrees with DM20 Definition 3.1 (`⟨d, e⟩ = (d,e) − (e,d) = 0`) | none |
| 4.2 dimensions of `p`, `q` | `Q = (1 → 2)`, `d = (0,1)`, `e = (1,0)` | `−χ_Q(e, d) = 1 = dim Ext¹(S₁, S₂)`; `dim p = χ_Q(d, e)` from `−χ(d,d) − χ(e,e) − χ(e,d) + χ(d+e, d+e)` | true | none |
| 4.2 char 2 Check | `Sym²` of the standard representation of `GL₂` | unipotent fixing `x`: `β = 1`; fixing `y`: `α = 1`; `diag(t,1)`: `α = β = 0` | true | none |
| 4.3 framed moduli | `(m,n,d) = (1,0,1)`, `(0,1,2)`, `m = 0, d ≤ n` | empty; empty (formula `−2`); Grassmannian of dimension `d(n − d) = nd − d²` | true; nonemptiness condition correct | none |
| 4.5 Borel–Moore degrees | `B𝔾_m`; `pt → B𝔾_m`; `[𝔸¹/𝔾_m]` trivial action | `H^BM_n ≠ 0` iff `n = −2, −4, …`; `f^*` sends degree `−2` to `0`, kills `n ≤ −4` since `H^BM_k(ℂ^M ∖ 0)` vanishes for even `k < 2M`; `(p_N)_*ℚ = ⊕_(j<M) ℚ[−2j]` | true | none |
| 5.2 tilt slopes (headline) | `ω = αH`, `B = bH`; `O(nH)` | both sides `(ch₂H − b·ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b·ch₀H³))`; equality forces `−w + b² = b²/2 − α²/6`; `ν_(b,w)(O(nH)) = (n²/2 − w)/(n − b)` | true exactly for `w = b²/2 + α²/6` | none |
| 5.3 Mukai pairing | `O_S`, `k(x)` | `(1,0,1)·(1,0,1) = −2 = −χ(O,O)`; `((1,0,1),(0,0,1)) = −1`; `((0,0,1),(0,0,1)) = 0 = −(1 − 2 + 1)` | true; formula as BM14 §5 | none |
| 6.1 comparison and projections | E-polynomial mod 2; `BGL₂`; `BB` | images of `[GL_d]` nonzero mod 2, so 2 is not a unit before `⊗ ℚ`; `Π^vi_2 = ½[BT]`, `Π^vi_1 = [BGL₂] − ½[BT]`, sum `[BGL₂]`; `Π^vi_1[BB] = [BB] − [BT]` | true | C01 (wording) |
| 6.2 Hall product | `Vect_K`; `Q = (1 → 2)` | `δ₁ * δ₁ = (1 + 𝕃)δ₂`; `δ_(S₂) * δ_(S₁)` whole stack, `δ_(S₁) * δ_(S₂)` one point | true; subobject first throughout | none |
| 6.3 `ε̄` | `Vect_K`, class 2 | `δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂`; pole of order 1; in `SF`: `Π^vi_1([BGL₂] − ½[BB]) = [BGL₂] − ½[BB]` | true | none |
| 6.4 Joyce–Song invariants | Jacobi identity; stable = semistable; point class | `a(b − c) + b(c − a) + c(a − b) = 0`; `−χ(M, −ν_M) = χ(M, ν_M)`; `−χ(X)` | true; formulas as JS12 (5.4), (5.6)–(5.8) | none |
| 7.1 CoHA | one vertex, no arrows; regrading; `Q = (1 → 2)` | `1·1 ∈ H^(−2)(BGL₂) = 0`; `k = k₁ + k₂ + χ(γ₂,γ₁) − χ(γ₁,γ₂)`; shift `+1` | true; `−2χ_Q(γ₁, γ₂)` as KS11 §2.2 | none |
| 7.2 categorical product | `L_1 * L_(−1)`; `W = x³/3 − x` | `(𝔤𝔩₂/𝔟)^∨` has weight `t₁t₂⁻¹`, bundle `O(−2)`, `RΓ = ℂ[−1]`; critical values `∓2/3`, zero fibre `{0, ±√3}` regular, `W(x) + W(y)` has nodes at `(1,−1)`, `(−1,1)` | true | none |
| 8.1 roots | `A₂` form; `(m,n) = −2mn`; zero form | `Σ = {e₁, e₂}` since `0 > 0 + 0` fails; difference `2 − 2s + 4Σ m_i m_j ≥ 2(s − 1)²`; `Σ = {1}` since `2 > 4` fails | true; definitions as DHSMB (3.1) and §3.5.1 | none |
| 8.2 BPS sheaves | three-vertex quiver; `cl(i,j) = i + 2j` | `(e₃ − e₁ − e₂, e_i) = 0` for all `i`; `cl(e₃) = f₁ + f₂` fails `8 > 4 + 4`; `cl⁻¹(2) = {(2,0), (0,1)}` | true | none |
| 9.1 covariance needed | `k[x]`, `D(xⁿ) = x^(n+1)` | `z⁰` coefficient of `[D, Y(x,z)]x` is `0`, of `∂_z Y(x,z)x` is `x³` | true | none |
| 9.2 dual of Ext | `BGL₁ × BGL₁` | `c₁ = 2(h₁ − h₂)` against `−2(h₁ − h₂)` | true; formula as JOY21 (4.10)–(4.11) | none |
| 10.4 motivic weight and integral | `xy`; one spherical object; two orthogonal ones | `[X_(n,1)] = (n − 1)(𝕃 − 1)𝕃ⁿ`, `MF₀ = 1 − 𝕃`, `(1 − [μ₂])² = 𝕃` for convolution and `1` for fibre product; `𝕃^(n²/2)/[GL(n)]`; `𝕃/(𝕃 − 1)² = (𝕃^(1/2)/(𝕃 − 1))²` | true; weight as KS08 Definition 17 | none |
| 11.2 Fitting support | `O_C`; `O_C^(⊕2)`; lines in `ℙ²` | `Fitt₀ = I_C`; `(f²)`, support `2C`; `O_L(χ − 1)` | true | none |
| 11.3 descendents | `τ₀(1)`; `τ₀(D)` on ideal sheaves | lands in `H^(−2) = 0`; `(−1)(−D·β) = D·β`; `ch_(k+2)(I•) = −ch_(k+2)(𝔽)` | true | none |
| added §5.14 Segre classes | double point; node at origin | `s = [Z] = 2[pt]`; `ℙ(C ⊕ 1)` two lines, `i = 1` term `2[pt]`; rank shift `i − e` matches §5.4 | true | R03 (citation only) |
| added §1.33 good moduli spaces | `[𝔸¹/𝔾_m]`; `[ℙ¹/𝔾_m]`; `B(ℤ/p)` | good; closure relation not transitive; unit an isomorphism but not cohomologically affine | agrees with ALP13 Definition 4.1, Theorem 4.16, Examples 8.2, 8.4 | none |
| added §1.6 analytic constructibility | skyscrapers at `1 − 1/n` on the disc; `Rj_*` for infinitely many punctures | locally finite stratification; `H¹` at 0 of infinite rank | true; agrees with BBDJS15 §2.6 (a), (b) | none |
| added §1.7 flat pullback | `z ↦ z²`; `𝔾_m → 𝔸¹` with `d = 1` | `f_*f^* = 2`; `R²j_!j^* = 0`, recipe gives 0 | true; agrees with VER76 VAR 0–4, GYS 0–5 | none |
| added §5.4 Betti descent | node `× 𝔸¹`; doubled-origin target | Čech degree `V × ℂ^(n+1)`; excluded, `V^an` not Hausdorff | true | none |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward edge, no algorithm, no `set_option`, no sorried data. The dependency check prints `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`. The 35 supplier roadmaps on main were found at their folders (QuiverRepresentations under RepresentationTheory); QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary are new roadmaps in open pull requests and earlier in the merge order.
- **Sources.** All 15 sampled sections checked at their locators in the cached texts: JOY15 Theorem 2.1 and the conventions of p. 6; BBDJS15 §§2.1, 2.2, 2.6, Definitions 2.9 and 2.12, Theorems 2.11 and 2.13, Example 2.14; DM20 §3.1, Definition 3.1, Remarks 3.2–3.3, Assumption 2.14, p. 33; ALP13 Definition 4.1, Theorems 4.16, 6.6, 11.5, 13.6, Remarks 12.2–12.3, 13.7, Examples 8.2, 8.4, 8.7, 12.9 (printed pages read from the running heads); REI05 Definition 1.1 and Lemma 1.2; BMT14 §3, Definitions 3.1.2 and 3.2.3, (7); FT24 (6)–(9) and Definition 1.1; BM14 §5; BRI12 Definitions 3.6 and 3.10, Lemma 3.9, §§3.5, 4.1, 4.2; JOY07A Assumptions 2.11 and 3.4, Theorem 3.6, (13); JS12 Definitions 2.15, 2.16, 3.10, 3.15, 4.1, 5.13, 5.15, Propositions 2.17, 3.4, 5.17, Theorems 2.11, 3.11, 4.3, 4.7, 5.14; KS11 §§2.1, 2.2, 2.5–2.7, 7.6; PAD23 §§1.13, 2.1–2.3, 2.8, 2.10, 2.12, 2.13, 3.1; PT24C3 (1.6), (2.1), §2.10; DHSMB §§1.1.2, 1.2, 3.1.1, 3.2, 3.5.1, 3.5.2, 4.1–4.3, 5.2, 6.4.3, Definition 7.15; DHSM §6; PTK3 §8.2.1; KS08 Definitions 6–8, 11, 12, 15, 17, 18, Propositions 7 and 8, Theorems 6 and 7, Question 1, §§2.2, 3.4, 4.1–4.3, 4.5, 5.1, 5.2, 6.2, 6.4; MSY25 §§0.3.3, 5.3.1; HAI24 §5.1; JOY06 Definitions 5.1, 5.5; JOY21 (4.10)–(4.11); VER76 Théorème 3.1.3, (3.1.4), §3.2, GYS 0–5 (printed pp. 129–132). No locator slip found. All 40 manifest entries are certified copies from open repositories.
- **Lean.** `lake env lean` on `Suggested.lean`: one warning, `declaration uses 'sorry'` at the theorem; no error. The two elaborated types were compared with README §2.1: `sSections` keeps `K`, `A`, `I` and the three structure instances; the theorem keeps `IsAlgClosed K`, `CharZero K`, `Algebra.FiniteType K A`. One-tactic probe on a copy of the file: `rfl`, `simp [sSections]`, `ext x; simp [sSections]`, `exact?` and `aesop` all fail, so the theorem is not padding. Library names opened at the pins: `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`), `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), the two `fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`, `TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`), `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`), `AlgebraicGeometry.Scheme.Hom.normalCone` (`TauCeti/AlgebraicGeometry/NormalCone/Basic.lean`), `AlgebraicGeometry.Scheme.constructibleSheaf` (`TauCeti/AlgebraicGeometry/Sites/Etale/Constructible.lean`), `TauCeti.FormalVertexAxioms` (`TauCeti/Algebra/Vertex/Axioms.lean`; its graded variant in `TauCeti/Algebra/Vertex/Graded.lean` is an ℕ-grading by weight with no Koszul sign, as the docstring says).
- **Headline theorems.** Four in the Summary. The splitting of `S_X` is stated in its affine form, at the README's generality. The Behrend values, the twisted monodromy and the tilt-slope identity are named in the module docstring as not statable with the missing carriers; I searched both pinned libraries for Chern or Segre classes on Chow groups, perverse sheaves, nearby or vanishing cycles, a Grothendieck ring of varieties and a Néron–Severi group and found none.
- **Duplication.** No roadmap on main or open states the Behrend function, d-critical loci, Mukai vectors, motivic Milnor fibres or motivic Hall algebras (searched by object). Good moduli spaces are defined nowhere: AlgebraicModuliForArithmeticGeometry and WeightedBlowUps use the notion in proofs and WeightedBlowUps says the general notion is outside it, so the addition to SchemeAndStackFoundations has no second owner. Segre classes of cones are stated nowhere (SchemeAndStackFoundations §5.4 has those of vector bundles). VirtualFundamentalClassPartII lists virtual pullbacks as outside it, as the scope section says.
- Overlap check: read WeakStabilityConditions (open), BridgelandStability, VirtualFundamentalClass and VirtualFundamentalClassPartII (main); nothing shared. WeakStabilityConditions leaves tilt stability and Gieseker stability to roadmaps that are planned and not written; BridgelandStability leaves every geometric construction outside; VirtualFundamentalClass excludes symmetric obstruction theories and Donaldson–Thomas invariants.
- Downstream use: the DT perverse sheaf of an oriented d-critical locus (BBDJS15 Theorem 6.9, the first item of the downstream consumers), 8 clauses: d-critical locus → 2.2; orientation → 2.4; perverse sheaf with duality and monodromy → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 and added §1.6; critical chart → 2.2; `PV_(U,f)` with `σ`, `τ` → 3.2; twist by `Q_(R,U,f,i)` → 3.1 and 2.4; `Θ_Φ` → 3.3; `Λ_Φ` → 2.4. Not statable at the pins, as the docstring says.
- Downstream use: `DT̄^α(τ) = −χ^na(𝔐^α_ss, Π^CF∘Π̄^(χ,ℚ)_𝔐(ε̄^α(τ))·ν_𝔐)` (JS12 (5.8)), 7 clauses: `χ^na` → 0.1; stack of coherent sheaves → ComplexComparisonPartII §C3.2c; classes `α` → GrothendieckEulerForms §7.2; Gieseker `τ` → 5.1; `ε̄^α` → 6.3; `Π̄` and `Π^CF` → 6.1 and 6.4; `ν_𝔐` on an Artin stack → 1.1. Not statable at the pins.
- Downstream use: the affine splitting of `S_X`, 5 clauses: `K` algebraically closed of characteristic 0 → Mathlib `IsAlgClosed`, `CharZero`; `A` finitely generated → `Algebra.FiniteType`; `S_X(X)` → `sSections`; reduction to `A/√I` → `Ideal.Quotient.factorₐ`; locally constant functions → span of `IsIdempotentElem`. Stated; the file elaborates.
- Source independence: 14 passages compared with 12 sources, none shared beyond formulas and lists of hypotheses; largest share KS08, 41 of 398 source citations; contents compared with KS08: independent (10.1–10.4 draw on KS08 §§2–6, but 10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order is forced by the needs lines of 10.2–10.4).
- Research link: the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

## Not verifiable

- Fulton, *Intersection Theory* (cited by the Segre-class unit): not in the cache and not fetched; R03 is about the locator's absence from the two READMEs, not about its content.
- The step in 4.5 that passes Betti descent from schemes to an Artin stack with a scheme atlas: I followed the argument and found no gap, but did not check it against a source; it cites none.
- JOY21 Definition 4.1 (the README's remark that it omits covariance) and BLM24 Theorem 4.3 (2): not opened.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), pp. 8–9, with the conventions of p. 6: the source says the decomposition of the sheaf into constants plus the ideal of sections vanishing on the reduction holds over every algebraically closed field of characteristic not 2; it should assume characteristic 0, since in characteristic p the function x^p on the affine line is a section outside the sum; affects a stated result.
- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says the tilt slope of a subobject is compared with the twisted slope μ of the quotient; it should be the tilt slope ν of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, p. 54: the source says the quadratic summand of the potential is given by the product m₂; it should be the form obtained by pairing m₁ of a class with the class, halved; affects nothing.
- **Gap** in REI05 at Definition 1.1, p. 2: the source says the framed moduli space is smooth and irreducible of dimension nd + (m − 1)d² with no condition; it should add that the stable locus is nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n); affects a stated result.

## For the human reviewers

- Scope: a dictionary roadmap; it states definitions and cites every theorem of the papers. Its sources are 40 research papers; the manifest records 21 of them by arXiv identifier with no venue or DOI (for example BEH09, JS12, KS08, DHSM, DHSMB).
- Licence: none to settle; all 40 manifest entries are arXiv or Numdam copies.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b85308cade624806eebdd2142a1d8e65bb7b0344", "job": "REV-PKG-DonaldsonThomasTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
