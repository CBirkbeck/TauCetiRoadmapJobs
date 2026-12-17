<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36674#issuecomment-7791543084 -->
Review (claude) of 78615ff

Verdict: needs_changes

**Source independence:** 14 passages compared with 11 sources (JOY06, JOY15, JOY21, JS12, KS08, DL01, DM20, MR24, TV07, BM14, BMT14), none shared beyond formulas, standard names and lists of hypotheses; largest share KS08, 41 of 398 locators; contents compared with KS08: independent (10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order of 10.1–10.4 is forced by their needs lines).

**Research link:** the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Chern character with supports of 11.3 is cited to sections that construct relative classes for compact pairs only

   In 11.3, the bullet "Chern character with supports" says that the pair (I, trivialisation) "has a class in the K-theory of (𝒳^top, (𝒳∖Z)^top) through the realisation of 4.5" and that "its Chern character gives ch^Z_k(I) ∈ H^(2k)(𝒳, 𝒳∖Z; ℚ)". The needs line gives "TopologicalKTheory T3 (relative K-theory); CharacteristicClasses C6.2 (Chern character)" for this, and the contract list repeats it. An implementer who opens those sections cannot build ch^Z in the generality 11.3 states. TopologicalKTheory T3, item 1, defines relative triples `(E, F, σ)` of vector bundles and compares them with `Kred(X/Y)` "for compact Hausdorff closed pairs"; item 3 adds compact supports ("an isomorphism off a compact subset"); and the comparison of maps `X → BU × ℤ` with `K(X)` in T2.1 is "for compact Hausdorff X". CharacteristicClasses C6.2 constructs the relative Chern character "for every compact pair" and, on a locally compact space, for "a representative exact off a compact K". In 11.3, M is any separated complex scheme of finite type, or a stack computed on approximations B_N, and Z is proper over M, not compact. Already for M = 𝔸¹, 𝒳 = 𝔸¹ × X, Z = 𝒳 and I pulled back from a perfect complex F on X, the space 𝒳^an = ℂ × X^an is not compact and Z is not compact, so neither section applies; and the class is given as a map to `BU × ℤ` (4.5), not as a triple of bundles, which is a second thing T3 does not supply off compact spaces. The Checks of 11.3 happen to use compact spaces only (M × X with M projective, ℙ × X), so they do not show the gap.

   The object itself is sound and needs neither section. The smallest change: define the class as the homotopy class of the map of pairs (𝒳^top, (𝒳∖Z)^top) → (BU × ℤ, pt) given by the realisation of I (4.5) and by the trivialisation, which contracts the restriction to (𝒳∖Z)^top onto the point of O; and define ch^Z_k(I), for k ≥ 1, as the pullback of the universal class of H^(2k)(BU × ℤ, pt; ℚ) = H^(2k)(BU × ℤ; ℚ), the k-th Newton polynomial in the universal Chern classes divided by k! (the classes 4.5 already pulls back for c_i, with C6.2's formula). The equality of the two cohomology groups holds because a point has no cohomology in positive degrees. Then cite TopologicalKTheory T2 for `BU × ℤ`, CharacteristicClasses C3.2, C5.2 and C6.2 for the universal classes and the Newton formula, and AlgebraicTopology Layer 6 for relative cohomology, in the needs line and in the contract list; T3 goes, or stays with the sentence that on compact pairs the class is the one of T3. On the instance above this gives ch_k(I) = pr_X^* ch_k(F) with no compactness, and τ_k(γ) is multiplication by (−1)^(k+1)∫_X ch_(k+2)(F)·γ on H_*(𝔸¹), the value the fourth Check of 11.3 gives on B𝔾_m.

**Summary.** The package needs one more change. The two supplier citations the previous review found wrong are repaired and correct, and its third finding is withdrawn: the author's reply is right, the locator is in the supplier's text. One finding remains, of the same kind as the two repaired ones and on a passage the previous review left as a question: 11.3 takes a relative K-theory class and its Chern character on pairs that are not compact, and the two sections cited for them treat compact pairs and compact supports only. The mathematics of every sampled section was recomputed and is correct, the sampled locators agree with the texts, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and no format note.

## C01 — The module docstring of `Suggested.lean` says that algebraic stacks are not at the pins without saying what is

The last "Not statable" item of the docstring lists "algebraic stacks" among the carriers of which "none is at the pins". A reader who searches Tau Ceti finds stacks in groupoids and quotient stacks (`TauCeti/AlgebraicGeometry/Stack/StackInGroupoids.lean`; `CategoryTheory.Over.actionQuotient` in `TauCeti/AlgebraicGeometry/Stack/ActionQuotient.lean`, the fppf quotient stack `[X/G]`) and algebraic spaces (`IsAlgebraicSpace`), and may conclude the docstring is out of date. What is missing is the algebraicity of a stack (I found no predicate with a smooth atlas; I searched the two folders for it) and everything built on it. Say that: "Tau Ceti has stacks in groupoids and fppf quotient stacks, but no algebraic stacks with their atlases, …". No statement becomes statable: each headline in that item also needs perverse sheaves, d-critical structures or Grothendieck rings of varieties, which I searched for and did not find.

## Repairs of the previous round

- **F01 (rational compactly supported cohomology): repaired.** The Conventions now read "χ(Y) of a separated finite-type K-scheme is Σ(−1)ⁱ dim H^i_c(Y, ℚ_ℓ), the rational compactly supported étale cohomology of EtaleCohomologyFoundations F.4.5, where each H^i_c(Y, ℚ_ℓ) is finite-dimensional and only finitely many are nonzero. It is the rationalisation of the adic compactly supported cohomology of F.4.2–F.4.3, built from the lower-shriek functor of F.2.5 on torsion coefficients", and the needs line of 0.1 and the contract line follow. I opened the four sections: F.2.5 defines `RΓc` "on its torsion domain"; F.4.2 constructs the adic lower shriek and `RΓc(X,K_Zℓ) ≅ Rlim RΓc(X,K_n)`; F.4.3 gives the adic compact-support comparison "on F.2's separated finite-type domain"; F.4.5 proves, "on separated finite-type X over separably closed k with invertible ℓ", `RΓ_(c)(X,K_Qℓ) ≅ RΓ_(c)(X,K_Zℓ) ⊗ᴸ ℚ_ℓ`, finite-dimensional `Hⁱ_(c)` and bounded amplitude. K has characteristic 0 in every section that takes χ of a scheme, so every ℓ is invertible. "Separated" is the right addition: 0.1 already takes χ^na on separated schemes.
- **F02 (classifying spaces of topological groups): repaired.** 4.5 now says "it gives (S^an × EG^an)/G^an, for EG^an → BG^an the universal principal bundle of the Hausdorff topological group G^an (CharacteristicClasses C1.1b)", with a route through Orbifolds §§4.3 and 4.9, and the needs line cites "CharacteristicClasses C1.1b (universal principal bundles of Hausdorff topological groups)" in place of AlgebraicTopology §8.8. C1.1b is stated "for every Hausdorff topological group G", with the charts `(b, g) ↦ s_i(b)g` over `V_i = U_i/G`, a partition of unity and the Check `B_join(S¹) = CP^∞`. Orbifolds §4.3 proves "realization descent for the Čech nerve of a numerable surjective submersion: from local sections, a subordinate locally finite partition of unity and the barycentric contraction", and §4.9 the lemma that realization preserves levelwise weak equivalences of proper simplicial spaces. The new route and the new Check are in the table below.
- **F03 (Fulton §4.1 in the Segre-class unit): withdrawn.** The author disputed it and is right. I had searched the supplier for "Fulton 1998, §4.1"; SchemeAndStackFoundations §5.5 writes "(Fulton, §4.1 and Theorems 6.2–6.3)" for cones and their normal sheaves, and its Checks "(Fulton, §4.1)" again, and it uses "Fulton" and "Fulton 1998" for the same reference entry in one paragraph. So the unit cites a locator the supplier's README already gives, for the subject the supplier cites it for. No change is needed.
- **C01, C02, C03, N01, N02: applied.** 6.1 now says "[𝔾_m × B𝔾_m] is a generator of S̲F̲(Spec K) and not of SF(Spec K)"; the μ₂-torsors cite SchemeAndStackFoundations §1.15, which defines `IsTorsor` for flat, locally finitely presented group spaces, with §2.11 kept for the class; the two Hilbert schemes of 4.3 are "the open subscheme of Hilb^d(ℙ¹) = ℙ^d of length-d subschemes missing ∞" and the open subscheme of Hilb^d(ℙ³); the Check of 5.1 compares with "τ of the quotient O_C"; §5.3a is gone from the contract list.
- **The repaired patterns elsewhere.** No other section takes ℚ_ℓ-cohomology from a torsion section, no other use of a classifying space of a discrete group, and the other Hilbert and Quot citations are on projective schemes (5.1, 6.2, 11.2). The one further supplier citation that does not state what is used is R01.

## Supplier citations

Resolved against the roadmap repository's main branch and, for QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary (new roadmaps, earlier in the merge order), their open heads. One row per citation of every section. The cited headings were all opened again at these heads; the rows of the sections the repair changed, of 11.3 and of the three added units that cite other roadmaps (§1.6, §1.7, §5.4) were read in full; the two units added to SchemeAndStackFoundations (§1.33, §5.14) cite sections of that roadmap only, and the others were read in the previous round and opened again here to confirm that each section still stands under its id with the subject named in the note.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1 | EtaleCohomologyFoundations F.2.5 | yes | yes | `RΓc` on the torsion domain, separated finite type |
| Conventions, 0.1 | EtaleCohomologyFoundations F.4.2–F.4.3 | yes | yes | adic lower shriek; adic compact-support comparison |
| Conventions, 0.1 | EtaleCohomologyFoundations F.4.5 | yes | yes | rational `RΓ_c`, finite-dimensional `Hⁱ_c`, bounded amplitude |
| Conventions, 0.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stacks, points, inertia, quotient stacks |
| Conventions, 3.1–3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes | six operations, perverse sheaves, `pφ_f = Rφ_f[−1]` |
| Conventions, 2.4, 3.1 | SchemeAndStackFoundations §1.15 | yes | yes | `IsTorsor` for flat, locally finitely presented group spaces; μ₂ is one |
| Conventions, 2.4 | SchemeAndStackFoundations §2.11 | yes | yes | `H¹_fppf(X, μ_n)` as line bundles with a trivialised power |
| 2.4 | SchemeAndStackFoundations §1.22 | yes | yes | quasi-coherent modules on stacks |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2; ComplexManifolds §7.5 | yes | yes | determinants; holomorphic canonical bundle |
| 3.1, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | added by this package | yes | analytic constructible complexes, `pφ_f` |
| 4.3 | SchemeAndStackFoundations §1.17, §4.14 | yes | yes | geometric quotients; Hilbert schemes of projective schemes, as the Checks now say |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes (open head) | yes | prestacks and points |
| 4.5 | EtaleHomotopyTypes §5.2 | yes | yes | `Sing_an` of simplicial schemes |
| 4.5 | EtaleHomotopyTypes §5.4 | added by this package | yes | smooth surjections onto separated schemes of finite type |
| 4.5 | AlgebraicTopology Layers 2 and 6 | yes | yes | singular homology and cohomology |
| 4.5 | Orbifolds §4.3 | yes | yes | realization descent from local sections and a partition of unity |
| 4.5 | Orbifolds §4.9 | yes | yes | levelwise weak equivalences of proper simplicial spaces |
| 4.5 | CharacteristicClasses C1.1b | yes | yes | `EG → B_join(G)` for Hausdorff G |
| 4.5 | CharacteristicClasses C3.2, C5.2 | yes | yes | Chern classes; cohomology of BU(n) |
| 4.5 | TopologicalKTheory T2 | yes | yes | `BU × ℤ` (T2.1) |
| 4.5, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.3 | yes | yes | compact supports, proper pushforward, perverse cohomology |
| 4.5, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | added by this package | yes | flat pullback on Borel–Moore homology |
| 11.3 | TopologicalKTheory T3 | yes | no | compact Hausdorff closed pairs and compact supports only; R01 |
| 11.3 | CharacteristicClasses C6.2 | yes | no, for the relative class | relative `ch` for compact pairs and compact supports; R01 |
| 11.3 | AlgebraicTopology Layer 6 | yes | yes | relative cohomology and cap products |
| 0.2 | NashBlowups §§2.1–2.2 | yes | yes | Nash blow-up with its cotangent bundle; §2.2 proves `ν` proper (closed immersion into `P(∧^d Ω)` then the projection) |
| 0.2 | SchemeAndStackFoundations §5.2, §5.4 | yes | yes | `deg : CH_0 → ℤ` for a scheme proper over the field; Chern classes |
| 0.2 | SchemeAndStackFoundations §5.14 | added by this package | yes | Segre classes of cones and of closed subschemes |
| 0.3, 2.1, 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes | analytic local models and scheme analytification |
| 0.3, 2.1, 2.4 | ComplexManifolds §7.5 | yes | yes | holomorphic cotangent and canonical bundles |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes | holomorphic trivialisations through the canonical bundle |
| 2.5 | ComplexKahlerGeometry §1.3, §2.5 | yes | yes | type calculus and pullback; sheaves of holomorphic p-forms |
| 1.1, 2.3, 3.4, 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stacks, algebraic stacks, inertia and presentations, quotient stacks |
| 1.1 | SchemeAndStackFoundations §5.5 | yes | yes | normal cones |
| 1.1 | VirtualFundamentalClass §1.5, §5.3 | yes | yes | normal cones and deformation; intrinsic normal cone |
| 2.4, 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | yes | pullback of exterior powers; determinant of an extension |
| 3.1, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes | yes | constructible complexes, Verdier duality, perverse sheaves |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | yes | §1.4 gives the Betti vanishing cycles with their monodromy |
| 3.4, 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2, §1.3 | yes | yes | smooth pullback, external products and finite pushforward; perverse sheaves |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes | intersection complexes |
| 4.1 | QuasicoherentSheavesOnPrestacks §1.1, §1.2, §1.4, §2.1 | yes (open head) | yes | test rings, module functor, perfect modules, prestacks and points |
| 4.1 | EnhancedDerivedSheaves E5:animation.1–E5:animation.4 | yes | yes | animation through animated rings and their modules |
| 4.1 | DGAInfinity §1.2, §1.3, §5.5 | yes | yes | dg categories, dg modules, perfect modules |
| 10.1 | DGAInfinity §2.3, §3.4, §9.2 | yes | yes | A∞-categories, Kadeishvili's theorem, Calabi–Yau structures |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | yes | perfect complexes |
| 4.2, 7.1 | QuiverRepresentations §0.1, §1.1, §4.1 | yes | yes | path algebra, representations, projective resolutions and Ext |
| 4.2 | SchemeAndStackFoundations §1.17, §1.21 | yes | yes | categorical and geometric quotients; quotient stacks |
| 4.2, 5.4, 7.1, 8.2 | SchemeAndStackFoundations §1.33 | added by this package | yes | good moduli spaces |
| 4.2 | ZigzagPreprojective §6.1 | yes | yes | Ginzburg algebras |
| 4.4 | SchemeAndStackFoundations §1.19, §2.18 | yes | yes | algebraic stacks; derived categories of quasi-coherent complexes |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | yes | perfect objects |
| 4.4, 5.4 | AlgebraicModuliForArithmeticGeometry §5.1, §7.3 | yes | yes | rigidification along a closed subgroup of inertia, flat and finitely presented; Picard stacks |
| 4.4, 6.2, 6.4 | ComplexComparisonPartII §C3.2c | yes | yes | algebraicity of the stack of coherent sheaves |
| 5.1 | SchemeAndStackFoundations §2.6, §4.14 | yes | yes | coherent cohomology; Hilbert polynomials, on projective schemes |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes (open head) | yes | slope and Gieseker stability of torsion-free sheaves |
| 5.2, 5.4, 10.4 | BridgelandStability §0.1, §1.2, §2.2, §3.1, §7.1, §7.2 | yes | yes | slicings, their t-structures, pre-stability, support property, tilt at a torsion pair |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | yes | torsion theories and tilted t-structures; BridgelandStability §7.1 cites the same section |
| 5.2, 5.3 | SchemeAndStackFoundations §5.8, §5.10 | yes | yes | Chern character, Todd class, Riemann–Roch; numerical equivalence on surfaces |
| 5.2, 5.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2, §1.7 | yes | yes | numerical groups, Néron–Severi finiteness, ampleness |
| 5.3 | K3Surfaces §0.1 | yes | yes | `IsAlgebraicK3` over an algebraically closed field, with `χ(O) = 2` |
| 6.1, 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes | the scissor ring `K₀Var` |
| 10.4 | MotivesAndAlgebraicCycles §1.7, §2.3 | yes | yes | motives modulo an adequate relation; homological quotients |
| 6.1 | ReductiveGroups §7.1 | yes | yes | maximal tori |
| 6.1 | GroupSchemesOverABase §3.5 | yes | yes | centralisers and normalisers of subgroups of multiplicative type, with `N/Z` étale |
| 6.2, 11.1 | SchemeAndStackFoundations §4.14 | yes | yes | Quot schemes of projective schemes |
| 6.4, 7.1 | GrothendieckEulerForms §5.4, §5.8, §7.2 | yes | yes | Ext-Euler value; agreement with the Ringel form for finite acyclic quivers; numerical quotients |
| 7.1 | AlgebraicTopology Layer 6 | yes | yes | cap products and Poincaré duality |
| 7.2 | SchemeAndStackFoundations §1.21, §1.22, §1.22a, §2.6, §2.18 | yes | yes | quotient stacks; quasi-coherent modules on stacks; flat base change; fibre-dimension bound; total direct images |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes (open head) | yes | classical quotient stacks, items (b) and (d) |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes | Verdier quotients |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes | singularity category; matrix factorisations |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes | formal vertex algebras, covariance among the axioms |
| 9.2 | CharacteristicClasses C3.2 | yes | yes | Chern classes |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | yes | jet schemes |
| 10.4 | ScatteringDiagrams §0.3, §4.3 | yes | yes | completions; `QuantumMonoidAlgebra R q β` as a twisted monoid algebra |
| 11.1 | SchemeAndStackFoundations §2.18 | yes | yes | derived categories |
| 11.1 | EnhancedDerivedSheaves E1.3, E1.8 | yes | yes | enhanced and quasi-coherent derived categories |
| 11.2 | SchemeAndStackFoundations §1.21, §3.4, §4.14, §5.10 | yes | yes | line bundles with a section; divisor classes; Hilbert schemes; surfaces |
| Scope and ownership | CountingBundlesAndHallAlgebrasOfCurves §11.5 | yes | yes | Euler-characteristic Hall Lie algebra |
| added §1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | yes | yes | §0.1 derived category of module sheaves on an essentially small ringed site, here the opens of `X` with the constant sheaf; §0.3 derived tensor and internal Hom; §0.4 the adjunction `f* ⊣ Rf*` and the proper-support functor on analytic sites under its stated hypotheses; E1.4 tensor, Hom, pullback and pushforward |
| added §1.6 | ComplexComparisonPartII §C-1.1 | yes | yes | `ComplexAnalyticSpace`, `complexSchemeAnalytification` on schemes locally of finite type, and "Separated `X` has Hausdorff `X^an`" |
| added §1.7 | ComplexComparisonPartII §C-1.1 | yes | yes | analytification of a smooth morphism is locally a projection from a product with a polydisc, also over singular or nonreduced bases |
| added §1.7 | ComplexComparisonPartII §C-1.2 | yes | yes | `completedAnalyticStalkComparison`: the map `O_(X,x) → O_(X^an,x)` is an isomorphism on completions and flat, for schemes locally of finite type |
| added §5.4 | EtaleHomotopyTypes §5.2; Orbifolds §§4.3, 4.9; CharacteristicClasses C1.2b; ComplexComparisonPartII §C-1.1; GeneralizedCohomology §G2.1 | yes | yes | "§4.3" is now cited without "item 3"; Orbifolds numbers §k.n, so the old form pointed at nothing |

## Adversarial pass

The sampled sections, the headline statements, the passages the repair changed, and the section of R01. Sections of the README not listed here were recomputed in the previous round (its table gives the values) and are unchanged.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| χ by rational `H^i_c` (Conventions, repaired) | ℙ¹; 𝔸¹; 𝔾_m; ℓ = char K | 1 + 1 = 2; `H²_c` only, 1; `H¹_c`, `H²_c` of dimension 1, 0; excluded, K has characteristic 0 wherever χ is used (with ℓ = p the affine line would give 0) | true | none |
| 0.1 pushforwards | `[Spec K/μ₂] → pt`; `B𝔾_m → pt`; `⊔_ℕ Spec K → Spec K` | `m_φ = χ(pt)/χ(μ₂) = 1/2`, naive value 1; `χ(Ker) = χ(𝔾_m) = 0`, undefined; pullback of 1 has infinite support, in LCF and not CF | agrees with JOY06 Definitions 4.1, 4.3, 4.8, 5.1 (12)–(13), 5.5 | none |
| 1.1 Behrend function (headline) | fat point; node; `B𝔾_m`; smooth of dimension n | cone `K[x,t]/(x²)`, multiplicity 2, `ν = 2`, Milnor formula `(−1)(1 − 3) = 2`; `−[L₁] − [L₂]`, `Eu` of each line 1, `ν(0) = −2`; `(−1)¹·ν_pt = −1`; `(−1)ⁿ` | true; formula as BEH09 (4) | none |
| 2.1 splitting, affine form (headline, in Lean) | `A = 0`; `I = ⊤`; `A = K[x]/(x²)`, `I = 0`; idempotent `ē` | both sides `⊥`; both `⊥`; `ker d = K`, image `K`, idempotents 0 and 1; lift with `e² − e ∈ I²`, `(2e − 1)² = 1 + 4(e² − e)`, so `de ∈ I·Ω` | true in both directions | none |
| 2.2 charts | `K[x]/(x²)` with `x³/3`; `f = 1` on 𝔸¹; `K[x,y]/(x,y)²` in a chart of dimension n | `d(x³/3) = x²dx ∈ I·Ω`, restriction to the point 0; class maps to 1 in `O(X_red)`, not in `S⁰`; ideal needs `(n − 2) + 3 = n + 1` generators against n partials | true | none |
| 2.3 d-critical stacks | `B𝔾_m`, `s = 0`; reduced substack along smooth `T′ → T` | atlas a smooth point with `s = 0`; `T′ ×_T T_red` smooth over a reduced scheme, so reduced | true; definition as JOY15 Definition 2.53 | none |
| 2.4 canonical bundle on `B𝔾_m` | pullback formula against `κ` | `(Λ¹𝔤^∨)^(⊗−2) = 𝔤^⊗2`; `(Λ⁰)^⊗2 ⊗ (Λ¹𝔤)^⊗2 = 𝔤^⊗2` | agree | none |
| 3.2 vanishing cycles (headline) | `f = 0`; `z₁² + ⋯ + z_n²`, n = 1, 2; `x³` | `pφ₀ = id`, `τ = (−1)^(dim U)`; `M = (−1)ⁿ` on `H̃^(n−1)`, `τ = (−1)ⁿ(−1)ⁿ = 1`; rank 2, eigenvalues the primitive cube roots, stalk Euler characteristic `(−1)(1 − 3) = 2` | true; agrees with BBDJS15 (2.11)–(2.13) | none |
| 3.3 DT perverse sheaf | smooth X, `s = 0`; point with `Φ : pt ↪ (ℂ, z²)`, `z ↦ −z` | `ℚ_X[dim X] ⊗ Q`, `T = (−1)^(dim X)`; identification changes by `det = −1` and the trivialisation `dz` by `−1`, product `+1` | true; the factor `P_Φ` is needed | none |
| 3.4 on `B𝔾_m` | atlas `pt`; `𝔾_m → pt` | orientation `𝔤 ⊗ 𝔤^∨ = O`; determinant of the extension of `K_(𝔾_m)` by `𝔤^∨`, orientation `K_(𝔾_m)`, Q trivial | true | none |
| 4.2 stability and maps | `Q = (1 → 2)`, `d = (1,1)`; King replacement; `d = (0,1)`, `e = (1,0)` | `Ξ(S₂) = −x₂ ≤ −(x₁ + x₂)/2` iff `x₂ ≥ x₁`; `Ξ(e) ≤ Ξ(d)` iff `θ(e) ≤ 0`, `Ξ′(e) = θ′(e)/|e|`; `−χ_Q(e,d) = 1 = dim Ext¹(S₁,S₂)`, `dim p = χ_Q(d,e)` | true; μ-generic as DM20 Definition 3.1 | none |
| 4.3 Hilbert schemes (repaired Checks) | `d = 1, 2` on ℙ¹; `d = 1` on 𝔸³ | `ℙ¹ ⊇ 𝔸¹`; `Sym²ℙ¹ = ℙ²` minus the line through ∞ is 𝔸²; `NHilb_(3,1) = 𝔸³` | true | none |
| 4.4 perfect complexes | `O_X ⊕ O_X[1]`; zero object; a family over a discrete valuation ring with generic fibre 0; genus g curve | `Hom(E, E[−1]) ⊇ Hom(O, O) ≠ 0`; `Aut(0) = 1`; for `π^N·id_E = 0` with N minimal, `π^(N−1)·id_E` gives a nonzero class in `Ext^(−1)(E_s, E_s)`, so the nonzero gluable complexes are open and closed; rank of Ext `1 − g` | true | none |
| 4.5 Borel construction (repaired) | G trivial; `G = 𝔾_m`, `S = pt`; `(x, e) ↦ (xg, eg)` | `(S × pt)/1 = S`; `B_join(ℂ^×) ≃ ℂP^∞`; `g_i(eg) = g_i(e)g`, so the section is well defined; Čech nerve of `P → P/G` is `G^n × P` | true | none |
| 4.5 new Check (discrete model) | `K(ℂ^×_disc, 1)` against `ℂP^∞` | `H¹(−; ℚ) = Hom(ℂ^×, ℚ) ⊇ Hom(ℝ, ℚ) ≠ 0` against `H¹(ℂP^∞; ℚ) = 0` | true; tells the two apart | none |
| 4.5 Borel–Moore and coefficients | `B𝔾_m`; `[𝔸¹/𝔾_m]`, trivial action | `H^BM_n ≅ H^(−n−2)`, nonzero iff `n = −2, −4, …`; `B_N = 𝔸¹ × ℙ^(M−1)`, `P_N = ℚ`, `(p_N)_*P_N = ⊕_(j<M) ℚ[−2j]`, `ℋ^(2j+1) = ℚ[1]` | true | none |
| 5.1 Gieseker stability | `O_C ⊕ O_p`; subsheaf of full dimension with smaller-dimensional quotient; `O_X ⊕ O_X`; `ℙ¹ ⊔ pt` | `τ(O_p) = 1` of degree 0, larger than degree 1; `p_E = p_F + P_(E/F)/a > p_F`; rank-one subsheaves embed in `O_X`; `O_pt ⊕ 0` destabilises | true; order as JS12 Example 3.8 | none |
| 5.1 agreement Check | torsion-free of rank r on a normal variety | leading coefficient `r·Hⁿ/n!`, so `p_F = (n!/Hⁿ)·χ(F(mH))/r` | true | none |
| 5.2 tilt slopes (headline) | `ω = αH`, `B = bH`; `O(nH)` | both sides `(ch₂H − b·ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b·ch₀H³))`; needs `b² − w = b²/2 − α²/6`; `μ_(ω,B) = (μ_H − b)/α`; `ν_(b,w)(O(nH)) = (n²/2 − w)/(n − b)` | true exactly for `w = b²/2 + α²/6` | none |
| 5.3 Mukai vectors | `O_S`; `k(x)` | `v = (1,0,1)`, `(v,v) = −2 = −χ(O,O)`; `v = (0,0,1)` from `ch₂ = 1`, `(v(O),v(k(x))) = −1`, `(v(k(x)),v(k(x))) = 0 = −(1 − 2 + 1)`; `−∫v^∨·w = cc′ − rs′ − r′s` | true; as BM14 §5 | none |
| 7.1 CoHA | one vertex, no arrows; regrading; `W = 0`; twist | `1·1 ∈ H^(−2)(BGL₂) = 0`, relative dimension of `BB → BGL₂` is `1 = χ_Q(1,1)`; `k = k₁ + k₂ + χ(γ₂,γ₁) − χ(γ₁,γ₂)`, `+1` for `(1 → 2)`; `H^n(𝔐,P⁰) = H^(n − χ(γ,γ))`; `𝕃^(1/2)` sits in degree 1, so `𝕃^(⟨d″,d′⟩/2)` is the shift `[−⟨d″,d′⟩]` | true; as DM20 (48) | none |
| 10.1 ind-constructible categories | `k⟨x,y⟩/(x yⁿ x)`; `Hom¹ = kx`, `m₁x = y` | no generator contains another as a subword, `Tor₂` infinite-dimensional; `Ext¹ = 0`, `W_E(tx) = t²/2` | true | none |
| 10.2 motivic Milnor fibre | `x²`; smooth f; `xy` | `Z = Σ_m [μ₂]𝕃^(−m)T^(2m)`, `−lim = [μ₂]`; `Z = Σ 𝕃^(−n)Tⁿ`, 1; `(𝕃 − 1)u²/(1 − u)²`, `1 − 𝕃` | true; relations as DL01 p. 6 | none |
| 10.3 orientation data | spherical object | `D_E = det(Ext⁰) ⊗ det(Ext³)^(−1) = det(Ext⁰)^⊗2`, trivialised by `id` | true | none |
| 10.4 motivic DT invariant | quantum torus of ℤ²; `(1 − [μ₂])²`; forgetting the action; one spherical object | `ê₁ê₂ = 𝕃·ê₂ê₁`; `𝕃` for the convolution, 1 for the fibre product; `1 − [μ₂] ↦ −1`, products `𝕃` and 1; `w = 𝕃^(n²/2)`, integral `𝕃^(n²/2)/[GL(n)]` | true; weight as KS08 Definition 17 | none |
| 11.1 stable pairs | `(O_C(D), s_D)`; `(O_C, 0)` | `χ = deg D + 1 − g`, so `Sym^(n+g−1)C`; cokernel of dimension 1, not a pair | true | none |
| 11.3 descendents | `τ₀(1)`; `τ₀(D)` on ideal sheaves; stable pairs; `M = 𝔸¹`, I pulled back from X | lands in `H^(−2) = 0`; `(−1)(−D·β) = D·β`; `ch_(k+2)(I•) = −ch_(k+2)(𝔽)`, factor `(−1)^k`; `ℂ × X^an` not compact, outside T3 and C6.2 | formula as MR24 §5.4; the class is not supplied where cited | R01 |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward edge, no algorithm, no `set_option`, no sorried data, no gap. The dependency check prints `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`: no UPWARD or CYCLE line. Orbifolds, the supplier the repair added, is on main.
- **Sources (the 15 sampled sections), each read at its locator.** 0.1: JOY06 Definitions 2.4, 4.1, 4.3, 4.8, 5.1, 5.5, Propositions 4.6, 4.7, Theorem 4.9 (pp. 4, 12, 14–15, 19–20, 22). 1.1: BEH09 §§1.1–1.2, (3), (4), Definition 1.4, Propositions 1.1, 1.5 (pp. 7–8); JS12 Definitions 4.1, 4.6, Proposition 4.2, 4.4, Theorems 4.3, 4.7 (pp. 36–38). 2.2, 2.3: JOY15 Definitions 2.5, 2.18, 2.53, Proposition 2.8, Corollary 2.52, Example 2.55, Theorem 2.56, Definition 2.57 (pp. 11, 12, 16, 32–34); BBBJ15 Definitions 3.12, 3.16, Theorem 3.15 (pp. 25–27). 3.2, 3.3: BBDJS15 Definitions 2.9, 2.12, 5.2, Theorems 2.11, 2.13, 3.1, 5.4, 6.9, Example 2.14, (2.6)–(2.7), (2.11)–(2.13), (5.17), (6.6), (6.9)–(6.10) (pp. 10–14, 26, 49–52, 62–63). 4.2: DM20 §3.1, Assumption 2.14, (48)–(49), p. 33. 4.4: TV07 Theorem 0.2, Corollaries 0.4, 0.5, Definition 3.28, Corollary 3.29 (pp. 6–9, 60); BLM24 Definitions 4.1, 4.4 (pp. 43–45); JOY21 Assumption 4.4, Definition 4.7 (pp. 69–72); LIE06 Lemma 2.1.4, Proposition 2.1.9, Theorem 4.2.1 (pp. 4, 6, 25). 5.1: JS12 Example 3.8 (pp. 27–28); JOY07C Definitions 4.1, 4.2, 4.7, Example 4.16, Theorem 4.20 (pp. 15, 19, 22–24). 5.2: BMT14 §3, Definitions 3.1.2, 3.2.3, (7) (pp. 9–12); FT24 Definition 1.1 (p. 5). 5.3: BM14 §5 (p. 18). 7.1: KS11 §§2.1, 2.2 with Theorem 1 and Definition 1, 2.5–2.7, 7.6 (pp. 8–10, 13–18, 101); DM20 (9), §2.2 with Propositions 2.16, 2.17, §§5.1, 5.2 (pp. 8, 20–23, 43–48). 10.2: DL01 p. 6, Definition 3.2.1, Theorems 3.3.1, 3.5.2, 3.5.5, Definition 3.5.3, Notation 3.5.4 (pp. 9–13). 10.4: KS08 §§2.2, 3.4, 4.1–4.3, 4.5, 5.1, 5.2, 6.2, 6.4, Definitions 6–8, 11, 12, 15, Propositions 7, 8, Theorem 6, Corollary 2, Question 1 (pp. 22, 45–47, 52–55, 59–68, 73–81, 92, 102). 11.3: MR24 Theorem A and §5.4 (pp. 2, 54–55); BLM24 §§1.3, 2.2 (pp. 7, 16). No locator slip. The author flagged no locator as unverified. The 40 keys the README cites are the 40 entries of the manifest, all certified copies from open repositories.
- **A question of the previous round, now answered.** JOY21 Definition 4.1 (p. 68) lists the vacuum, creation and weak-commutativity axioms and no translation covariance, as 9.1 says; the Check on `k[x]` with `D(xⁿ) = x^(n+1)` gives 0 against `x³`, so covariance does not follow.
- **Lean.** `lake env lean` on `Suggested.lean`: one warning, `declaration uses 'sorry'` at the theorem, no error. The elaborated types agree with README 2.1: `sSections` keeps `K`, `A`, `I` and its three instances; the theorem keeps `IsAlgClosed K`, `CharZero K` and `Algebra.FiniteType K A`; no binder is lost. One-tactic probe of the one sorried theorem, on a copy of the file: `rfl`, `simp`, `simp [sSections]`, `ext x; simp [sSections]`, `infer_instance`, `exact?`, `aesop` and `exact Submodule.map_span _ _` all fail, so it is not padding. Imports are two Mathlib modules that exist at the pin.
- **Headline theorems.** Four in the Summary. The splitting of `S_X` is stated, in its affine form and at the README's generality. The Behrend values, the twisted monodromy and the tilt-slope identity are named in the docstring as not statable; I searched both pinned libraries again for perverse sheaves, nearby or vanishing cycle functors, a Grothendieck ring of varieties, a Néron–Severi group, Chern or Segre classes on Chow groups, Nash blow-ups, constructible functions and good moduli spaces, and found none (Tau Ceti has Chow groups under `TauCeti/AlgebraicGeometry/Chow/`, a Chern character polynomial in `TauCeti/RingTheory/PowerSeries/ChernCharacter.lean`, and first Chern classes of topological bundles only).
- **Names at the pins.** Opened: `KaehlerDifferential`, `FreeLieAlgebra`, `TopCat.toSSet`, `DerivedCategory` (Mathlib); `TauCeti.ComplexAnalyticSpace`, `TauCeti.PathAlgebra.cyclicDerivative`, `TauCeti.twistedMonoidAlgebra`, `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective`, `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper`, `AlgebraicGeometry.Scheme.Hom.normalCone`, `AlgebraicGeometry.Scheme.constructibleSheaf`, `TauCeti.FormalVertexAxioms`, the two `fittingIdeal`. All exist. The README's only backticked names of its own, `sSections` and `sSections_map_eq_span_idempotents`, are declared.
- **Duplication.** Searched the roadmaps on main and the open ones by object: Behrend function, Mukai vectors, motivic Milnor fibres, noncommutative Hilbert schemes, descendents: stated nowhere. Local Euler obstructions: nowhere (the hits in CharacteristicClasses are obstruction classes of sections). Constructible functions on stacks: nowhere (CountingBundlesAndHallAlgebrasOfCurves §11.5 is the Hall algebra on curves that the scope section names). Good moduli spaces and Segre classes of cones: used or special cases only, so the two units added to SchemeAndStackFoundations have no second owner. Flat pullback on Borel–Moore homology: stated nowhere.
- Overlap check: read WeakStabilityConditions (open), BridgelandStability, VirtualFundamentalClass and VirtualFundamentalClassPartII (main); nothing shared. WeakStabilityConditions lists tilt stability and Gieseker stability under "Not owned here", left to roadmaps that are planned and neither on main, open nor on the board; BridgelandStability owns slicings and tilts, which 5.2 cites; VirtualFundamentalClass owns the intrinsic normal cone, which 1.1 cites.
- **Overlap facts.** No open pull request changes this roadmap, drops an id it cites or adds one of the five ids it adds to its suppliers. The five units take the next free ids of their layers on main (SchemeAndStackFoundations ends at 1.32 and 5.13, MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at 1.5, EtaleHomotopyTypes Layer 5 at 5.3b).
- **Organisation.** The layers are named by their mathematics and ordered by their needs lines; the README does not say it follows a source.
- Downstream use: the DT perverse sheaf of an oriented d-critical locus (BBDJS15 Theorem 6.9; first item of the downstream consumers), 8 clauses: d-critical locus → 2.2; orientation → 2.4; perverse sheaves with duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 and the added §1.6; critical chart → 2.2; `PV` with `σ`, `τ` → 3.2; twist by `Q` → 3.1 and 2.4; `Θ_Φ` → 3.3; `Λ_Φ` → 2.4. Not statable at the pins, as the docstring says.
- Downstream use: `DT̄^α(τ) = −χ^na(𝔐^α_ss, Π^CF∘Π̄(ε̄^α(τ))·ν_𝔐)` (JS12 (5.8)), 7 clauses: `χ^na` → 0.1, now on rational `H^i_c` of EtaleCohomologyFoundations F.4.5; stack of coherent sheaves → ComplexComparisonPartII §C3.2c; classes → GrothendieckEulerForms §7.2; Gieseker `τ` → 5.1; `ε̄^α` → 6.3; projections → 6.1 and 6.4; `ν_𝔐` → 1.1. Not statable at the pins.
- Downstream use: the affine splitting of `S_X`, 5 clauses: K algebraically closed of characteristic 0 → Mathlib `IsAlgClosed`, `CharZero`; A finitely generated → `Algebra.FiniteType`; `S_X(X)` → `sSections`; reduction to `A/√I` → `Ideal.Quotient.factorₐ`; locally constant functions → span of `IsIdempotentElem`. Stated; the file elaborates.
- Source independence: 14 passages compared with 11 sources (JOY06, JOY15, JOY21, JS12, KS08, DL01, DM20, MR24, TV07, BM14, BMT14), none shared beyond formulas, standard names and lists of hypotheses; largest share KS08, 41 of 398 locators; contents compared with KS08: independent (10.2 is built on DL01, 10.4 gathers KS08 §§2.2, 3.4, 4.1–4.5, 5.1 and 6.2, and the order of 10.1–10.4 is forced by their needs lines).
- Research link: the layers define the objects in which Behrend 2005, Joyce–Song 2008, Kontsevich–Soibelman 2008 and 2010, Brav–Bussi–Dupont–Joyce–Szendrői 2012, Davison–Meinhardt 2016 and Joyce 2021 state their theorems on Donaldson–Thomas invariants; this rests on the README's sources, read at the sampled locators.

## Not verifiable

- Fulton, *Intersection Theory*: not in the sources cache and not fetched. The Segre-class unit cites it at a locator the supplier's README gives; I checked that, not the book.
- BLM24 Theorem 4.3 (that Joyce's construction satisfies covariance) and Blanc's theorems cited through BLM24: not opened; they are cited, not used in a statement.
- The step of 4.5 from Betti descent for schemes to an Artin stack with a scheme atlas cites no source; I followed the argument and found no gap.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), pp. 8–9, with the conventions of p. 6: the source says the sheaf splits as constants plus the sections vanishing on the reduction over every algebraically closed field of characteristic not 2; it should assume characteristic 0, since in characteristic p the function x^p on the affine line is a section outside the sum; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, p. 68: the source says a graded vertex algebra satisfies the vacuum, creation and weak-commutativity axioms; it should add translation covariance of the state-field map, which the three do not imply; affects nothing.
- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says the tilt slope of a subobject is compared with the twisted slope μ of the quotient; it should be the tilt slope ν of the quotient; affects nothing.
- **Misprint** in KS08 at Proposition 7, p. 54: the source says the quadratic summand of the potential is given by the product m₂; it should be the form pairing m₁ of a class with the class, halved; affects nothing.
- **Gap** in REI05 at Definition 1.1, p. 2: the source says the framed moduli space is smooth and irreducible of dimension nd + (m − 1)d² with no condition; it should add that the stable locus is nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n); affects a stated result.

## For the human reviewers

- Scope: a dictionary roadmap; it states definitions and cites every theorem of the papers. Its 40 sources are research papers, 21 recorded in `packages/DonaldsonThomasTheoryDictionary/sources.toml` by arXiv identifier with no venue or DOI (for example BEH09, JS12, KS08, DHSM, DHSMB).
- Licence: none to settle; all 40 manifest entries are arXiv or Numdam copies.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "78615ff79677953d5c69c766ff51d03e80e2bb0a", "job": "REV-PKG-DonaldsonThomasTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
