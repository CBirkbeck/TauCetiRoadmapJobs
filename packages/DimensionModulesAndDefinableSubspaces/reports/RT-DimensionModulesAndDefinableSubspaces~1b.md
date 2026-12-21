<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40760#issuecomment-7901911174 -->
Red team round 1 pass b (claude) of f006b90

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the notions of submodule calculus, strict calculus and dimension module are carried only by LSABC26, a GitHub Lean repository (2026, unrefereed, read at its commit); it says it rewrites the Alpöge et al. release, which is the repository decision 1 names, not this one, so the decision is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 2 sources (LSABC26: Premodule.lean, Defs.lean, Continuity.lean, Hom.lean, Definable.lean; Li21), no sentence reproduced; largest share LSABC26, cited at 30 of the 32 sections against one for Li21 (5.2 and 5.3 cite no source); contents compared with LSABC26's own reading order (Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent (details under "Verified sound").

**Research link:** Dimension modules are the "rank modules" on which the Lean development LSABC26 (Sernau with Claude, after Alpöge et al., 2026) rests its proofs of abc and Vojta-type statements (LSABC26, Premodule.lean, module docstring, read); each gives a Sylvester matrix rank function in the sense of Li 2021, Definition 2.2 (README 6.1, source read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target and central notion is carried only by LSABC26, an unrefereed Lean repository that maintainers' decision 1 does not name. No finding (P1 or P2). Three small corrections and one format note, none blocking. Every statement, route and Check of the README was recomputed on the test calculi; every declaration of `Suggested.lean` was read against its README statement; every cross-roadmap citation was opened at the supplier's open head; every LSABC26 declaration locator and the Li21 locator were found in the texts.

Source independence: 9 passages compared with 2 sources (LSABC26: Premodule.lean, Defs.lean, Continuity.lean, Hom.lean, Definable.lean; Li21), no sentence reproduced; largest share LSABC26, cited at 30 of the 32 sections against one for Li21 (5.2 and 5.3 cite no source); contents compared with LSABC26's own reading order (Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension): independent (details under "Verified sound").

Research link: Dimension modules are the "rank modules" on which the Lean development LSABC26 (Sernau with Claude, after Alpöge et al., 2026) rests its proofs of abc and Vojta-type statements (LSABC26, Premodule.lean, module docstring, read); each gives a Sylvester matrix rank function in the sense of Li 2021, Definition 2.2 (README 6.1, source read).

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the notions of submodule calculus, strict calculus and dimension module are carried only by LSABC26, a GitHub Lean repository (2026, unrefereed, read at its commit); it says it rewrites the Alpöge et al. release, which is the repository decision 1 names, not this one, so the decision is not applied. Li21 (J. Lond. Math. Soc. (2) 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only.

## C01 — The Conventions give the universe of the module of points without the universe of R

In the bullet "Rings and arities" (README line 27) the module of points is said to lie "in the larger of that universe and the universe above the arities", that is, of the universe of the objects and `Type 1`. The module is a quotient of a submodule of the product over all chains σ of R^(ν_σ), so the universe of R enters as well; the Lean statement of 2.4 has it right, `W : Type (max u w 1)` with `R : Type u`. A reader who formalises from the prose with a ring in a large universe gets a universe error. Say "the largest of the universe of R, that universe and the universe above the arities".

## C02 — The sentence on what the pinned Tau Ceti has omits its rank on lattices

Under "From Tau Ceti" (line 982) the README says that the library's "rank functions are those of matroids and the ranks of projective modules". The pinned Tau Ceti also has `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`), a strictly monotone rank with values in ℕ on a lattice, which ContinuousRankLatticesAndFiltrations §1.1 uses in a Check as a source of real-valued lattices. It is not a submodule calculus and nothing here should cite it as a supplier, so "Nothing" stands; but the enumeration is incomplete as written. Add "and the integer rank of `TauCeti.RankDegree` on a lattice", or drop the enumeration.

## C03 — The products of 3.2 are more general than those of ContinuousRankLatticesAndFiltrations §9.2

The third bullet of 5.1 (line 545) says that the direct sums, products and powers of 3.2 "are those of" ContinuousRankLatticesAndFiltrations §9.2. That section constructs A ⊕ B, the power U^ι, and the product ∏_j A_j only for factors A_j of one arity ι, as a member of Sub(ι × J). The products of 3.2 are taken over a splitting into blocks μ_j of different sizes, which §9.2 does not state. The claim that the points of ∏_j A_j are distinguished is still true (the product is the meet of the preimages p_j⁻¹A_j, as 8.3(a) says, and 5.1 has closure under both), so no result is affected. Say "the direct sums and powers of 3.2, and its products with blocks of one size, are those of §9.2; a general product is the intersection of the preimages of its factors under the block projections".

## N01 — Two field names of the Lean file do occur in LSABC26

The Conventions say that no declaration name of the companion Lean file is a declaration name of LSABC26 (line 45). With full names this holds; the field names `Var` and `fintypeVar` of `LabelledFormula` are also field names of the source's formula structure (Definable.lean). ContinuousRankLatticesAndFiltrations words the same sentence with "a few field names coincide"; the same clause would do here.

## Supplier citations

All four supplier roadmaps are open pull requests earlier in the merge order; each was read at its open head. None is on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | (L1)–(L7); (L3) keeps tA + B and A ∩ t⁻¹B among the lattices |
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | (a) ind(A) − ind(B) = rel(A, B) − rel(B, A); (b) ind strictly increasing; ind(shift_s A) = ind A + s·#ι excludes ⊥ and ⊤ |
| 2.1 (third Check) | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axiom (iv) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | (b), (d), (e) for an isotone valuation |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 2.2 | yes | yes | (a) rd = rel + rel; (h) with the hypothesis 4.1(d) restates |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 3.1 | yes | yes | metric exactly when strictly increasing; (b) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII 4.1 | yes | yes | real-valued exactly when the metric is complete; no bound on val assumed |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | conditions (i)–(iv); no ⊥ or ⊤ required (its Check on ℕ) |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed sets with val bounded above |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | rel(a, b) = val(a ⊔ b) − val(b) |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII 2.1 | yes | yes | (d) triangle inequality; (b) rel = 0 for a ≤ b |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | 0, ∩, +, images, preimages; W^ι as 0⁻¹(0) |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | in part | products there have factors of one arity (C03) |
| 5.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | axioms (i)–(iv), complete, strict, finite mass; δ complete in a strict complete system |
| 5.3 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | monotonicity and triangle inequality of rel |
| 5.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity "in every measured system, with values in [0, ∞]" |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (d) complete lattice |
| 6.2 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms are families of bounded-lattice maps, no map of modules, so an isomorphism between systems on W and W′ makes sense |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems; rel(tA, tB) ≤ rel(A, B) |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | used through 5.3(a) only |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | total rank #ι·mass; images and joins, preimages and meets |
| 6.2 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms; the Check on GL(V) |
| 7.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | (a): monotone, rank kept, W^ι ↦ W^ι, the two inclusions, direct sums; each is derived in 7.4(c) |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.1 | yes | yes | lattice words |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.3 | yes | yes | data (g; k; p) with all g_j ∈ Λ and [k; p] right-invertible for lattice words |
| 8.3 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated family; normal form (a) with U_j ∈ 𝒰 ∪ {W}; the ℤ/4 Check |

Other roadmaps named in the Scope section only (no supplier edge): ContinuousRankLatticesAndFiltrations §§11.6 and 12.3, ContinuousRankLatticesAndFiltrationsPartIII §6.1, LatticeSystemsWithRealScalingAndPlaces Layer 12, VonNeumannAlgebras Layer 7, Equipments §§3.4 and 4.1, LogicAndDefinabilityInNumberTheory, the completed AlgebraicCodingTheory: each exists with the subject the README gives it. DimensionModulesAndDefinableSubspacesPartII, named as the continuation, is a package on the board.

Direction of supply, as the tool prints it: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Needs of the sections: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Every list of another roadmap's sections on a `*Needs:*` line or in a Dependencies paragraph repeats the roadmap's name or carries a section sign.

## The adversarial pass

Test objects: T trivial calculus; 2 two-object calculus; F_n field calculus of K^n (val = dim); F̄_n normalised; Z the ℤ/4 calculus; L the lattice calculus of a discrete valuation ring; Dy the dyadic calculus.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, witness | F_1, A = K·(1,1), B = 0 | t = (1 −1): val 0 + 1 = 1 + 0; t = (1 0): 1 + 0 = 1 + 0 | holds, every characteristic | none |
| 1.1 axioms | T over the zero ring; 2; F_1 char 2 with t = (1 1); L with A = π⁻¹O, t = (π), B = πO | T: all hom full, 0 = 0; 2: (P3), (P4) both sides true, (P6) 0 = 0; F_1: 0 + 1 = 1 + 0; L: tA + B = O, A ∩ t⁻¹B = O, 0 + 0 = 1 − 1 | hold | none |
| 1.1, L is a calculus | A ∩ t⁻¹B for lattices | π^N O^κ ⊆ B and tA ⊆ π^(−M)O^κ give π^(N+M)A ⊆ A ∩ t⁻¹B | a lattice | none |
| 1.1 Checks | dim² at A = K², t = (1 0); B in place of tA + B | 1 + 1 against 4 + 0; s = 1 ∈ hom(0, 0) but st ∉ hom(K, 0) | Checks true and discriminating | none |
| 1.1(d) | unit c; Z with c = 2 | c·st ∈ hom iff st ∈ hom for a unit; Z: 1A + 0 = ℤ/4, 2A + 0 = 2ℤ/4 | unit needed, as 3.3 Check says | none |
| 1.2(a) | triangle inequality | val(A+D) ≤ val(A+B) + val(B+D) − val B from (P6) at (A+B, 1, B+D); doubling gives it | holds | none |
| 1.2(b) | F_1 arity one, A = K, others 0; K², two lines crossed | 1 + 0 = 1 + 0; 0 + 0 ≤ 2 + 2 | holds; equality case real | none |
| 1.2 Checks | L: d(π^a O, π^b O) | −2·min(a, b) + a + b = abs(a − b) | integer distances, complete | none |
| 1.3 | J empty; two-object calculus | any object serves; a and b both serve | holds; non-uniqueness real | none |
| 2.1(b) | the three uses of (P6) | val(jA + Y) ≥ val A + val Y − val(A ∩ t⁻¹B) = val Y + val(tA + B) − val B ≥ val Y + val(eS + B) − val B = val S | holds; strictness used once | none |
| 2.1 Checks | F_n cover iff pY = X, with D = X and D = pY | pY ⊆ X ⊆ pY | holds | none |
| 2.2 | two incomparable points; a directed preorder | atTop = ⊥ on two points, the roadmap's filter = {univ}; equal to atTop when directed (both inclusions) | holds | none |
| 2.3(c), (d) | t ∉ hom(A, B) with the cover of 2.1(a); null families through U ∩ e_i⁻¹A | t·a ∈ hom(S, B) would give t = t·a·j ∈ hom(A, B); e_i ∈ hom(U ∩ e_i⁻¹A, A) | hold | none |
| 2.4 | T, 2 (W = 0); zero ring; F_1 with W = K | 2: points(a) = points(b) = 0, (b), (d), (e) hold, (c) fails; zero ring: one object per arity | holds; strictness needed for (c) | none |
| 3.1 | 𝔽₂², arity ∅ | 5 subspaces (0, three lines, all); W^∅ has one submodule | holds | none |
| 3.2 | 𝔽₂²; L with pairs congruent mod π | 4 boxes, diagonal not; (1,1) in, (1,0) out | holds | none |
| 3.4(a) | ⊤₁: w(σ)Y_σ + ⊤₁ ≤ ⊤₁; ⊥₁ null | points W and 0; empty arity: the one subspace | holds from arity one | none |
| 3.5 | Z, X = Y = ℤ/4, p = (2), t = q = (1) | (a): ℤ/4 both sides; (b): 2ℤ/4 both sides | holds | none |
| 4.1 Checks | F_1 lines; L; Dy | rel(ℓ₁, ℓ₂) = 1, rel(ℓ₁, K²) = 0; rel(O, πO) = 1; 4·(4^n − 1)/3 ≤ (4^(n+1) − 1)/3, limit 1/3 not dyadic | hold | none |
| 4.2(a), (b) | F_1: X = K², t = (1 0), C = K; X = K, C = 0; S = U = K, T = V = 0 | 1 = 1; 1 > 0 without the hypothesis; 1 + 0 against 0 + 0 without it | hold; hypotheses needed | none |
| 4.3 | s = ∅; F_2 example with 2 ≺ 1 and with ∅; the 2-cycle | 0 ≤ 0; 3 ≤ 2 + 1 and bound 4; rel(K, 0) = 1 > 0 on the cycle | holds; well-foundedness needed | none |
| 4.4 | F_1, K × K against 0 × 0 | 2 = 1 + 1; equality from 4.6(c) and 3.2(d) recomputed | holds | none |
| 4.6(a) | additivity on ι ⊔ κ; permutation; T | the two instances of (P6) subtract to additivity; T: m = 0, W = 0 | holds | none |
| 4.6(b)–(e) | F_1 with A = K·(1,1), t = (1 1); k = (1 −1), p = (1 0); t = (0); Z with t = (2) | 1 = 1 + 0 or 0 + 1 by characteristic; 1 = 2 − 1; 1 against 0; 1/2 | hold; right inverse needed in (e) | none |
| 4.6 Check | val = dim + 5·#ι | both sides of (P6) gain 5·#ι + 5·#κ | strict calculus, same val₀ and m | none |
| 5.2 | the four axioms and strictness against the restated definitions | (iii) telescopes; (iv) is (P6) with A ⊓ t⁻¹D = A ∩ t⁻¹D; rel(W^ι, 0) = #ι·m | holds | none |
| 5.3 | rank(W^ι) by projection and inclusion; rel ≡ 0; K[x] | rank(W^(ι+1)) = rank(W^ι) + rank(W); rel ≡ 0 not strict for W ≠ 0; mass ∞ | holds | none |
| 6.1 | each axiom dropped; c_ι = 0 or 1; zero ring | F_n fails (R4) for n ≥ 2; T fails (R4); Dy fails (R2) only; L fails (R1); val ⊥ = 1, val ⊤ = 3 in arity two; 1 ≤ 0 over the zero ring | holds | none |
| 6.1, Sylvester Check | Li21 Definition 2.2 (1)–(4) | rk(0) = 0, rk(1) = 1; rk(st) ≤ min; block-diagonal additive; block-triangular ≥ by rank–nullity for the projection; Z: rk((2)) = 1/2 | holds | none |
| 6.2 | mass 0; E = ℤ/4; V = K^n | no dimension module on W = 0; values 0, 1/2, 1; dim/n | holds; positive mass needed | none |
| 7.1 | reduction mod π; orthogonal complement | t(A ∩ O^ι) ⊆ B ∩ O^κ; 1 ∈ hom(0, K) but not hom(K, 0) after the map | holds | none |
| 7.2(b) | A = K, t = (π), B = 0 | both distances 1 (0 against k; k against 0); the general identity rederived from two instances of (P6) and equal differences within each arity | holds | none |
| 7.3 | doubling; A ↦ πA; A ↦ A × K^ι | dim(A × A)/2n = dim A / n; values drop by #ι; values rise by #ι, ⊥ ↦ 0 × K | exact; ⊥ can move | none |
| 7.4 | A ↦ A × K^ι (mass 1 to 2); reduction mod π | φ(0·A) = 0 × K against 0; φ(A ∩ ker 1) = 0 × K against 0; 0 against k strict | holds; equal mass needed | none |
| 8.1 | the stacked matrix of w ∩ t⁻¹w′; k = (1 1), p = (1 0); k = 0; zero ring | solve for x, then x′ with z − tpx; determinant −1; a zero row is not onto over R ≠ 0 | holds | none |
| 8.2 | the example; F̄ of 𝔽₂² with U_a = ⟨(1,0)⟩, U_b = ⟨(1,1)⟩; free variables ∅ | {x₁ ∈ U_a : −x₁ ∈ U_b}; 0; the one subspace | holds | none |
| 8.3 | F_1; 𝔽₂²; Z | every subspace is t⊤; exactly the A × A; 0, 2ℤ/4, ℤ/4 in arity one | holds | none |
| 8.4(a) | φ = A ↦ A × 𝔽₂^ι, U_a = U_b = 0 | both sides 0 × 𝔽₂; the correction u = σ(s)(−σ(k)x, z) lies in Z^V ⊆ φX | holds without φ⊥ = ⊥ | none |
| 8.5 | ℚ·(1, 1/2) over ℤ; ℚ(√2); R = O; 0 in the submonoid | p = [[2,1,0],[1,0,1]] onto over ℤ, value ℚ·(2,1); (1, √2) not rational; trivial cases | holds; localisation needed | none |

Declarations of `Suggested.lean` (the file has no `variable` line; every declaration carries its own binders, and the worker's elaborated types show the same binders as the source; I ran no Lean).

| declaration | README | context that matters | compared with the README | result |
|---|---|---|---|---|
| `matrixAct` | Conventions | `[Fintype ι]`, any module W | body identical to the one in ContinuousRankLatticesAndFiltrations | agrees |
| `CalculusData` | 1.1 | `Object : Type → Type w`; operations take `[Fintype]` | data only | agrees |
| `CalculusData.IsSubmoduleCalculus` | 1.1 | finite arities; three fields make hom a submodule | (P0)–(P6) field by field | agrees |
| `CalculusData.objDist` | 1.2 | `[DecidableEq ι]` for the matrix 1 | 2·val(1A + A′) − val A − val A′ | agrees |
| `CalculusData.IsComplete` | 1.2 | sequences; all finite arities | Cauchy sequences converge for d; equivalent to completeness of a pseudometric | agrees |
| `CalculusData.IsStrict` | 2.1 | extends the axioms | 1 ∈ hom(A, A′), val A′ ≤ val A ⟹ A = A′ | agrees |
| `CalculusData.IsRepresentation` | 2.4 | `W : Type v` | (c), (b), (d), (e) | agrees |
| `CalculusData.IsStrict.exists_isRepresentation` | 2.4 | `W : Type (max u w 1)` | existence form; true on T, 2 excluded by strictness | agrees |
| `CalculusData.relValue` | Conventions | `[DecidableEq ι]` | val A − val(A ∩ 1⁻¹B) | agrees |
| `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | 4.3 | any representation; `WellFounded r` on the index type, `s : Finset J` | (i), (ii) with `k ∈ s`; tested on s = ∅ and on the cycle (excluded) | agrees |
| `CalculusData.IsLeastObject`, `IsGreatestObject` | 3.4 | finite arity | 1 ∈ hom to or from every object | agrees |
| `CalculusData.IsDimensionModule` | 6.1 | all finite arities | (R1)–(R4); zero ring gives 1 ≤ 0, no instance | agrees |
| `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | 5.1–5.3, 6.2 | `[Finite ι]` on the axioms | bodies identical, field by field, to those of ContinuousRankLatticesAndFiltrations at its head | agrees |
| `systemCalculus` | 5.3 | keeps `hD`; real body | objects D(ι), hom by images, the two operations, value `size` | agrees |
| `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` | 6.2(a) | existence form | mass `rel Unit ⊤ ⊥ = 1`; rel and rank on the points given by val | agrees |
| `IsFiniteMassSystem.isDimensionModule_systemCalculus` | 6.2(b) | `rel Unit ⊤ ⊥ ≠ 0`; finiteness from the structure | value rank/m; W = 0 excluded by the hypothesis | agrees |
| `LabelledFormula` | 8.1 | surjectivity over O | V, E, λ, k, p, [k; p] onto | agrees |
| `CalculusData.IsBox` | 3.2(b) | sides of arity `Unit` | the criterion of 3.2(b) with coordinate matrices | agrees |
| `CalculusData.IsFormulaValue` | 8.2 | box and least objects by their properties | σ(p)((∏ U_λ(v)) ∩ ker σ(k)) | agrees |
| `CalculusData.IsDefinableSubspace` | 8.3 | inductive over all finite arities | 𝒰, ⊥, ⊤, both operations | agrees |
| `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | 8.5 | `IsLocalization M R`; ⊥₁, ⊤₁ and 𝒰 among the U_a | formula over O along `algebraMap O R` | agrees |

Headline theorems of the README: representation (2.4), codimension count (4.3), dimension modules and finite-mass systems of mass one (6.2(a), (b), (c)), clearing denominators (8.5). All are stated except 6.2(c), which the module docstring names with the missing carrier (the module of points). No declaration is padding: the five theorems are the headlines, and each of the nineteen definitions occurs in the statement of one of them.

## Verified sound

- Declarations read: 24 of 24, each against its README statement and the elaborated type. Targets read: all 32 numbered sections with their routes, and the Conventions.
- Checks tested: all 84 Check items were recomputed and are true; none is vacuous (the table above gives, for each section, the values and the wrong variant its Checks exclude).
- Locators verified: every declaration name that the README attributes to LSABC26 (about 180, in eleven files) occurs as a declaration in the file named for it. The attributions "this roadmap's" were checked where they matter: the source's codimension count takes a map into a linear order (LSABC26, Continuity.lean, line 52), its clearing of denominators a fraction field of a domain and a rank module (Definable.lean, line 208), its rank modules ⊥ and ⊤ in every arity (Defs.lean, structure of rank modules), its maps of valued modules are reductions commuting with relative preimages (Hom.lean, line 163). Li21, Definition 2.2, is on the page printed 4 and has the four conditions the Check of 6.1 verifies.
- Sibling citations checked: 29 (table above). Pinned Mathlib: every declaration and file of "From Mathlib" exists at the pin under the file named; `Matrix.mulVec_surjective_iff_exists_right_inverse` has the hypotheses the Conventions give (commutative ring, finite index types).
- Ownership: no roadmap on main or open pull request states submodule calculi, the module of points, dimension modules or labelled formulas (searched by object: premodule, rank module, relative image and preimage, positive primitive formula); the restated definitions carry this roadmap's namespace, so no fully qualified name is declared twice.
- Wording. Nine passages compared. The closest is the third sentence of the Summary (the two models, with the remark that lattices have no zero) beside the module docstring of Premodule.lean (LSABC26 lines 55–57): the same three facts in the same order, longest shared run six words; the sentences differ and the facts are forced. The Check "the order matters" of 4.3 adapts the example of the source's docstring (Continuity.lean, lines 47–49) with its own numbers, and the README says where the example of 8.1 comes from. Axioms (P0)–(P6) are in the order of the source's structure fields, which the definition forces.
- Arrangement. Layer 1 ↔ Premodule.lean, Layer 2 ↔ Points.lean, Layer 7 ↔ Hom.lean, Layer 8 ↔ Definable.lean; Layers 3, 4 and 6 each draw on three files (Defs, Operations, Products; Defs, Continuity, Dimension; Defs, Dimension), Layer 5 and 6.2 have no counterpart, and the source reads Hom and Definable before Continuity and Dimension. The order of Layers 1, 2, 3 is forced by the needs lines of 2.1 (1.1, 1.3), 3.1 (2.4) and 4.1 (3.1).
- Policy: no pull-request number or process word in the README or docstrings, `theorem` throughout, no `set_option`, no sorry'd data, no algorithm, every section has a locator or the words "this roadmap's", `additions.json` is empty and the change touches only the package folder.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated types the worker recorded were compared instead.
- The licence of LSABC26 (the manifest says Apache-2.0): the licence file is not among the texts held.
- Whether the release of Alpöge et al. itself contains submodule calculi or rank modules: only LSABC26 was read for these notions.

## Source issues

- none

## For the human reviewers

- Scope: the four headline theorems and the central notions have LSABC26 as their only source, a GitHub repository of Lean code (lsernau/abc-lean, 2026, unrefereed); decision 1 names another repository. Li21 is a comparison only.
- Own statements: Layer 5, 6.2, 7.4(c), 8.3(b) and the generalisations marked "this roadmap's" (1.1(d), 3.4(a), 4.1(e), 4.3, 4.6(a), 8.4(a), 8.5) have no source; the pull request's author matches no author or owner of the cited works.
- Licence: `CalculusData`, `IsStrict` and `LabelledFormula` of `Suggested.lean` follow the structures of lsernau/abc-lean, src/New/Foundations/RankModule/Premodule.lean and Definable.lean, field for field with other names; the manifest gives Apache-2.0, not verified here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f006b90f9cfb8154a24743c643d5a4cb97935dd2", "job": "RT-DimensionModulesAndDefinableSubspaces~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
