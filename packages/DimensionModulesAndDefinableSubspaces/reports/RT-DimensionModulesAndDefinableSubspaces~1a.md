<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40760#issuecomment-7901839393 -->
Red team round 1 pass a (claude) of f006b90

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the central notions are carried only by LSABC26, a GitHub repository (2026, unrefereed, eleven files read at its commit); it says it rewrites the Alpöge et al. release and is not that repository, so I do not apply the maintainers' decision 1. Li21 (J. Lond. Math. Soc. 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. No author of a source is the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 2 sources (the summary's sentence on the two models, the definitions of 1.1, 7.1, 7.2, 7.3 and 8.1, the statements of 4.2(a), 4.3 and 8.5, the Checks of 2.2, 7.2 and 7.3, the remark closing 2.4 and the docstrings of `CalculusData` and `LabelledFormula`, against the docstrings of Premodule.lean, Points.lean, Continuity.lean, Hom.lean and Definable.lean of LSABC26; the Check of 6.1 against Li21, Definition 2.2); none shared: the longest common run is 5 words, symbols included, in the statement of 8.5 (LSABC26, RM/Definable.lean, line 206 of its text), which the mathematics forces; largest share LSABC26, 32 of 33 locators; contents compared with the reading order that LSABC26 gives for its folder New/Foundations/RankModule (Premodule.lean, line 42 of its text): independent (Layer 3 merges three files, Layer 4 merges Continuity.lean and Dimension.lean and stands before the maps and formulas that the source reads first, Layer 5 and 6.2 have no counterpart file; the order 1 → 2 → 3 is forced by the needs of 2.1 on 1.1 and 1.3 and of 3.1 on 2.4).

**Research link:** dimension modules give Sylvester matrix rank functions (Li 2021, Definition 2.2) and are the finite-mass systems of mass one of ContinuousRankLatticesAndFiltrations; the source presents the calculus as the base of its Lean development (Sernau, with Alpöge et al., 2026). No published result using the headlines is named. Rests on README 6.1 and 6.2 and on the source's Premodule.lean docstring.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. I read every line of `packages/DimensionModulesAndDefinableSubspaces/README.md` and `Suggested.lean`, recomputed every statement, route and Check of the eight layers, opened every cited supplier section at the supplier's open head, every cited Mathlib declaration at the pin, and every cited declaration of the source in the source's files. Nothing false, vacuous or unowned was found, no headline that is statable is missing, and nothing in `Suggested.lean` is padding. Accepted; three small corrections and two format notes, none blocking. The scope question is for the maintainers and does not change the verdict.

Source independence: 15 passages compared with 2 sources (the summary's sentence on the two models, the definitions of 1.1, 7.1, 7.2, 7.3 and 8.1, the statements of 4.2(a), 4.3 and 8.5, the Checks of 2.2, 7.2 and 7.3, the remark closing 2.4 and the docstrings of `CalculusData` and `LabelledFormula`, against the docstrings of Premodule.lean, Points.lean, Continuity.lean, Hom.lean and Definable.lean of LSABC26; the Check of 6.1 against Li21, Definition 2.2); none shared: the longest common run is 5 words, symbols included, in the statement of 8.5 (LSABC26, RM/Definable.lean, line 206 of its text), which the mathematics forces; largest share LSABC26, 32 of 33 locators; contents compared with the reading order that LSABC26 gives for its folder New/Foundations/RankModule (Premodule.lean, line 42 of its text): independent (Layer 3 merges three files, Layer 4 merges Continuity.lean and Dimension.lean and stands before the maps and formulas that the source reads first, Layer 5 and 6.2 have no counterpart file; the order 1 → 2 → 3 is forced by the needs of 2.1 on 1.1 and 1.3 and of 3.1 on 2.4).

Research link: dimension modules give Sylvester matrix rank functions (Li 2021, Definition 2.2) and are the finite-mass systems of mass one of ContinuousRankLatticesAndFiltrations; the source presents the calculus as the base of its Lean development (Sernau, with Alpöge et al., 2026). No published result using the headlines is named. Rests on README 6.1 and 6.2 and on the source's Premodule.lean docstring.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules, rank functions). All four headlines and the central notions are carried only by LSABC26, a GitHub repository (2026, unrefereed, eleven files read at its commit); it says it rewrites the Alpöge et al. release and is not that repository, so I do not apply the maintainers' decision 1. Li21 (J. Lond. Math. Soc. 103, 2021, venue as the manifest gives it; arXiv v2 read) is a comparison only. No author of a source is the pull request's author.

## Findings

None.

## C01 — The Conventions give the universe of the module of points without the universe of the ring

In the Conventions, under "Rings and arities" (line 27), the module of points is said to lie in the larger of the universe of the objects and the universe above the arities. A chain of 2.2 also carries the matrices of its covers, and a compatible family of 2.3 has its rows in R, so the module is a quotient of a module of functions with values in powers of R: its universe is also at least that of R. The Lean statement has it right, `W : Type (max u w 1)` with `R : Type u` in `CalculusData.IsStrict.exists_isRepresentation`. An implementer who follows the sentence with a ring in a higher universe gets a universe error. Write "the largest of the universe of R, that universe and the universe above the arities".

## C02 — The products of 3.2 are those of the supplier only for blocks of one arity

In 5.1 (line 545) the direct sums, products and powers of 3.2 are said to be those of ContinuousRankLatticesAndFiltrations §9.2. That section, at its open head, has the direct sum A ⊕ B, the power U^ι, and the product ∏_j A_j only for factors A_j of one arity ι, as a subspace of W^(ι × J). The products of 3.2 are over arbitrary splittings into blocks μ_j of different sizes, which §9.2 does not state. Nothing depends on it (the route of 5.1 identifies products by their points, 3.2(a)). Write "the direct sums and powers of 3.2, and its products with blocks of one arity, are those of …".

## C03 — The Check on normal forms of lattice words needs positive mass

The second Check of 8.2 (line 846) evaluates the formula "in the dimension module of a finite-mass system (6.2)". By 6.2(b) and its third Check, a finite-mass system of mass 0 has no dimension module. Add "of positive mass", or evaluate in the strict calculus of 5.3, which exists for every finite mass and suffices for the comparison.

## N01 — "there" after a section sign of another roadmap

In the third Check of 2.1 (line 176), "axiom (L3) there" and "§3.2(b) there" mean LatticeSystemsWithRealScalingAndPlaces, but this roadmap has a 3.2 of its own. Write the roadmap's name before the section, as the same sentence does twice already.

## N02 — Forward references in Checks, and axioms of 1.1 used by sections that do not list it

The Checks of 1.3 (to 2.1 and 3.2), of 4.4 (to 4.6(c)) and of 5.1 (to 2.1) and the remark after the route of 4.2 (to 5.2(c)) point forward without saying that only the Check or remark uses the later section. The routes of 2.2, 2.3, 2.4 and 3.2 use (P0), (P2), (P4) or (P5) of 1.1 by name, and their `*Needs:*` lines reach 1.1 only through 2.1. One clause each would do.

## The pass: declarations of Suggested.lean

24 declarations read; the type of each, as written, compared with its README statement (I ran no Lean). No section variables are used in the file, every binder is in each declaration's own signature, and none is lost.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `matrixAct` | Conventions | body compared token by token with the supplier's `matrixAct`: identical | sound |
| `CalculusData` | 1.1 | field of K, ι = {1,2}, κ = {1}, A = K·(1,1), B = 0: t = (1 −1) gives tA + B = 0, A ∩ t⁻¹B = A; t = (1 0) gives K and 0 | sound |
| `CalculusData.IsSubmoduleCalculus` | 1.1 | (P6) on the witness: 0 + 1 = 1 + 0 and 1 + 0 = 1 + 0; lattice calculus A = π⁻¹O, t = (π), B = πO: 0 + 0 = 1 + (−1); val = dim² on A = K², t = (1 0): 1 + 1 ≠ 4 + 0 (excluded); zero ring: trivial calculus satisfies all | sound; hom as a set with zero, sum and scalar closure equals the README's submodule |
| `CalculusData.objDist` | 1.2 | two lines of K²: 2·2 − 1 − 1 = 2; line and 0: 1; π^a O, π^b O: −2 min(a,b) + a + b = abs(a − b) | sound |
| `CalculusData.IsComplete` | 1.2 | lattice calculus: integer distances, complete; dyadic calculus: values 1/3 − 1/(3·4^n), Cauchy, limit would have value 1/3, not dyadic: not complete; sequential form equals completeness of a pseudometric space | sound |
| `CalculusData.IsStrict` | 2.1 | two-object calculus: a ≤ b, val equal, a ≠ b: fails; field, ℤ/4, lattice calculi: hold; zero ring: forces one object per arity | sound |
| `CalculusData.IsRepresentation` | 2.4 | field calculus on W = K: all four fields hold; W ⊕ W₀ with pts(A) ⊕ W₀^ι: all four hold with pts(⊥) ≠ 0 (so a representation need not send ⊥ to 0, and 6.2(a) is rightly an existence statement); two-object calculus on W = 0: `injective` fails, the other three hold | sound |
| `CalculusData.IsStrict.exists_isRepresentation` | 2.4 | universe of W: chains carry arities (Type), objects (Type w) and matrices over R (Type u): max u w 1, as typed; two-object calculus has no representation and is not strict | sound |
| `CalculusData.relValue` | Conventions, 4.1 | rel(ℓ₁, ℓ₂) = 1 − 0, rel(K², ℓ₁) = 2 − 1, rel(ℓ₁, K²) = 0; rel(O, πO) = 0 − (−1) = 1, rel(πO, O) = 0 | sound |
| `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | 4.3 | s = ∅: hlast gives pts X ≤ pts Y, both sides 0; K², X = {x₁ − x₂ ∈ ℓ}, 2 ≺ 1: 3 ≤ 2 + 1, empty relation: 3 ≤ 4; cycle 1 ≺ 2 ≺ 1, X = K, B = D = Y = 0: hypotheses hold, 1 > 0, excluded by `WellFounded r`; only `mem_homSet_iff` and `relPreimage_eq` of the representation are used | sound |
| `CalculusData.IsLeastObject`, `IsGreatestObject` | 3.4 | field calculus: 0 and (K^n)^ι; lattice calculus arity one: none (π^a O unbounded both ways); empty arity: the one object is both | sound |
| `CalculusData.IsDimensionModule` | 6.1 | normalised K^n, ℤ/4 (values 0, 1/2, 1): hold; K^n with dim, n ≥ 2: ⊤ has value n·#ι; trivial: ⊤ has value 0 ≠ 1; dyadic: not complete; lattice: no ⊥; zero ring: 1 = 0 ∈ hom(⊤, ⊥) gives 1 ≤ 0, none exists | sound |
| `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | supplier §§9.1, 10.1 | compared field by field with the supplier's Lean file: identical bodies | sound |
| `systemCalculus` | 5.3 | real body; field system of K gives the field calculus; ⊤ is the preimage of 0 under the zero matrix, so it is an object | sound |
| `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` | 6.2(a) | rel(⊤, ⊥) in `Unit`: ofReal(1 − 0) = 1; rank: ofReal(val A), val A ≥ 0; rel well defined on the range because pts is injective; axioms only for finite ι, so infinite ι is unconstrained; ℤ/4: rel(ℤ/4, 2ℤ/4) = 1/2 | sound |
| `IsFiniteMassSystem.isDimensionModule_systemCalculus` | 6.2(b) | value of ⊥: 0/m = 0; of ⊤: #ι·m/m = #ι (empty ι: 0); m = 0 excluded by `hm`, m < ∞ by `mass_lt_top`; W = 0: mass 0, hypothesis fails as it must | sound |
| `LabelledFormula` | 8.1 | k = (1 1), p = (1 0): det of the stack −1, surjective over every ring; k = 0 with one equation over R ≠ 0: not surjective; box formula: no equations, p = 1 | sound |
| `CalculusData.IsBox` | 3.2(b) | 𝔽₂²: 4 boxes, the diagonal fails (contains (1,1), not (1,0)); the criterion determines P in a strict calculus | sound |
| `CalculusData.IsFormulaValue` | 8.2 | formula above at U_a = 𝔽₂·(1,0), U_b = 𝔽₂·(1,1) in 𝔽₂²: value 0 = U_a ∩ U_b; ι = ∅: the one object | sound |
| `CalculusData.IsDefinableSubspace` | 8.3 | field calculus of K: all subspaces from ∅; 𝔽₂²: exactly the A × A; ℤ/4 arity one: 0, 2ℤ/4, ℤ/4 | sound |
| `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | 8.5 | ℚ over ℤ, line ℚ·(1, 1/2): labels ⊤, ⊥, ⊥, p = [2 1 0; 1 0 1], value ℚ·(2,1); ℚ(√2) over ℤ: line through (1, √2) is not a value, and `IsLocalization` fails; localisation at {1}; submonoid containing 0: zero ring, one object per arity | sound |

Headline theorems of the README: representation (2.4), codimension count (4.3), dimension modules and finite-mass systems of mass one (6.2(a), (b), (c)), clearing denominators (8.5). Stated: all but 6.2(c), which the module docstring names with the missing carrier (the module of points). In existence form 6.2(c) would follow from the stated (a) and (b), so leaving it out is right. Padding: none (5 theorems, 19 definitions each used by a theorem's statement).

## The pass: README targets

32 sections read. Values computed on each side; "sound" means every part, route step and Check was recomputed.

| section | instances tried and values | result |
|---|---|---|
| 1.1 | Checks as in the table above; (P3) with tA + B replaced by B at A = K, t = (1), B = Y = 0, s = 1: left true, right false; all-matrices hom forces val constant per arity | sound |
| 1.2 | triangle: val(A+D) + val B ≤ val(A+B) + val(B+D) from (P6); contraction at A = K, A′ = B = B′ = 0, t = 1: 1 + 0 = 1 + 0; at lines ℓ₁, ℓ₂: 0 + 0 ≤ 2 + 2 | sound |
| 1.3 | two-object calculus: a and b both serve; field calculus: only ∏ A_j | sound |
| 2.1 | (b): val(jA + Y) ≥ val S from three uses of (P6), recomputed; covers in the model: pY = X; lattice systems: ind(tA+B) − ind B = rel(tA+B, B) = rel(A, A ∩ t⁻¹B) = ind A − ind(A ∩ t⁻¹B) | sound |
| 2.2 | filter axioms recomputed; two incomparable points: `atTop` is ⊥, the filter here has only the whole set | sound |
| 2.3 | recursion of (b) and the three steps of (c), (d) recomputed; trivial calculus: W = 0 | sound |
| 2.4 | (d) from (P4) at each chain, (e) through 2.1(b); two-object: (c) fails only; zero ring: one object | sound |
| 3.1 | 𝔽₂²: five subspaces; empty arity: one | sound |
| 3.2 | 𝔽₂²: four boxes; {x ≡ y mod π}: not a box | sound |
| 3.3 | ℤ/4: 1A + 0 = ℤ/4, 2A + 0 = 2ℤ/4 (2 is not a unit) | sound |
| 3.4 | points(⊥₁) = 0 by nullity, points(⊤₁) = W by w(σ)Y_σ + ⊤₁ ≤ ⊤₁; lattice calculus: ker (π) on O would be 0 | sound |
| 3.5 | ℤ/4, p = (2), t = q = (1): (a) ℤ/4 both sides, (b) 2ℤ/4 both sides; sign of q free | sound |
| 4.1 | modular law from (P6) at t = 1; dyadic: no object of value 1/3, condition (iii) fails; lattice calculus arity one: chain with values ℤ | sound |
| 4.2 | (a) at X = K², t = (1 0), C = K, B = 0: 1 = 1; without hypothesis 1 > 0; (b) without hypothesis: 1 + 0 > 0 + 0 | sound |
| 4.3 | as in the table above; induction step with a ≺-minimal j recomputed | sound |
| 4.4 | rel(K × K, 0) = 2 = 1 + 1; equality from 4.6(c) recomputed | sound |
| 4.5 | J = ∅: meet ⊤, 0 ≤ 0 | sound |
| 4.6 | (a) additivity from two uses of (P6), recomputed; (b) at A = K·(1,1), t = (1 1): 1 = 1 + 0 or 0 + 1 by characteristic; (d): 1 = 2 − 1; (e) at t = (0): 1 ≠ 0, and ℤ/4, t = (2): 1/2; val + 5·#ι: same val₀ and m | sound |
| 5.1 | trivial calculus: D(ι) = {0}; lattice calculus: no 0 | sound, C02 |
| 5.2 | axioms (i)–(iv) recomputed; completeness both ways (the converse is the supplier's §10.1) | sound |
| 5.3 | rank(W^ι) = #ι·rank(W) by rank–nullity and (iv); K[x]: mass ∞; rel ≡ 0: not strict | sound |
| 6.1 | c_ι = 0 for #ι ≤ 1, 1 otherwise: val ⊥ = 1 and val ⊤ = 3 in arity two; Sylvester: rk((2)) = 1/2 in ℤ/4, block-triangular bound by rank–nullity | sound |
| 6.2 | ℤ/4 as length/2; mass 0 excluded | sound |
| 7.1 | reduction modulo π lax; orthogonal complement not lax (1 maps 0 into K, not K into 0) | sound |
| 7.2 | (b): difference of the two distances = val r(tA+B) + val r(A ∩ t⁻¹B) − val rA − val rB = 0; A = K, t = (π), B = 0: both 1 | sound |
| 7.3 | doubling exact, not onto for 𝔽₂; A ↦ πA lowers values by #ι; A ↦ A × K^ι sends 0 to 0 × K | sound |
| 7.4 | mass 1 → 2: φ(0A) = 0 × K against 0, kernel inclusion fails; reduction modulo π: 0 against k; (c) against the supplier's definitions | sound |
| 8.1 | surjectivity of both stacked matrices by solving for x, then x′ | sound |
| 8.2 | value of (k, p) = ((1 1), (1 0)): U_a ∩ U_b; (b) from 4.6(d) | sound, C03 |
| 8.3 | as in the table above; product as a meet of preimages, empty J gives ⊤ | sound |
| 8.4 | (a) with u = σ(s)(−σ(k)x, z) recomputed; φ : A ↦ A × 𝔽₂^ι, U_a = U_b = 0: both sides 0 × 𝔽₂; (b) fails for that φ | sound |
| 8.5 | as in the table above; common denominator from `IsLocalization.exist_integer_multiples_of_finite`, unit from `IsLocalization.map_units` | sound |

## Supplier citations

Each supplier was opened at the head of its open pull request (none of the four is on main; all four are earlier in the merge order).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes | yes | (L1)–(L7), (L3) closure under both operations |
| 2.1 (third Check) | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes | yes | (a) rel(A, B) = ind A − ind(A ∩ B); (b) strict increase |
| 2.1 (third Check) | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iv) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII Conventions | yes | yes | isotone and positive valuations, metric lattices |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (b), (d), (e) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) and (h), with the hypothesis 4.1(d) states |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | metric exactly when strictly increasing; (b) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | yes | yes | real-valued exactly when the metric is complete |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv); no ⊥ or ⊤ required |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (b) |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | (d) |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | in part | products only for factors of one arity: C02 |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms, completeness, strictness, completeness of δ |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | monotonicity and triangle inequality of rel |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d) |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | finite-mass systems; contraction of rel by images and preimages |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | total rank card(ι)·mass; joins and meets |
| 6.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a): the five conditions, each checked against 7.4(a) and 7.1(b) |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.1 | yes | yes | lattice words |
| 8.2 (second Check) | RealisationOfMatrixRankFunctionals §2.3 | yes | yes | data (g; k; p), [k; p] right-invertible, labels in Λ |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family, normal form with U_j ∈ 𝒰 ∪ {W} |

Dependency check, as run:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

Section check, as run:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The package makes no supplier addition and declares no gap.

Ownership: searched the roadmaps on main and the open roadmap pull requests for submodule calculi, dimension or rank modules, modules of points, positive primitive or labelled formulas, and for each name of `Suggested.lean`. No other owner; no declaration shares a fully qualified name with one in a roadmap I could read. The nearest object is the normal-form data of RealisationOfMatrixRankFunctionals §2.3, which the README cites and distinguishes. DimensionModulesAndDefinableSubspacesPartII, named as the owner of the completion and log volumes, is a package on the board.

## Verified sound

- Declarations read: 24 of 24. Targets read: 32 sections of 8 layers, with the Conventions, Scope and supplier contracts.
- Locators verified: 33 of 33 locator paragraphs. For LSABC26 I opened the eleven cited files at the commit and found every cited declaration (about 170 names; those written with a namespace, such as Sub.mem_hom and Reduction.dim_app, are declared inside that namespace). The attributions of generality hold: the source's Operations.lean assumes bounds in every arity, its Dimension.lean and the three block identities are for rank modules, its codimension count takes a map into a linear order, its clearing of denominators is for a fraction field. Li21, Definition 2.2 is on printed page 4 and lists the four conditions the Check of 6.1 verifies.
- Checks tested: 84 of 84, each recomputed; none false, none vacuous.
- Sibling citations checked: 30 rows above, and the five roadmaps named in the Scope (VonNeumannAlgebras Layer 7, Equipments §§3.4 and 4.1, LogicAndDefinabilityInNumberTheory, AlgebraicCodingTheory, LatticeSystemsWithRealScalingAndPlaces Layer 12) exist where cited.
- Mathlib: the 32 declarations that the contracts cite with a file exist at the pin in that file; the remaining basic names (`Matrix`, `Matrix.mulVec`, `Matrix.map`, `ENNReal` and its two casts) are not tied to a file. Tau Ceti at the pin has no rank function other than those of matroids and projective modules.
- The restated supplier definitions agree with the supplier's Lean file line for line.
- Policy: no `lemma`, `set_option`, `#eval`, placeholder, sorry'd data, pull-request number, process narrative or machine path in either file.

## Not verifiable

- The venue of Li21: the journal reference is the manifest's; I read the arXiv version only.
- Whether the Alpöge et al. release contains the notions of this roadmap: I did not read that release.
- Elaboration: I ran no Lean, so that the file elaborates is not something this pass checked; the statements were read as typed.

## Source issues

- none

## For the human reviewers

- **Scope.** Headlines and central notions (submodule calculus, module of points, dimension module, labelled formula) are stated only in LSABC26, the GitHub repository lsernau/abc-lean at commit 6b1a33c: unrefereed, written by an AI by its own README; no refereed source states them.
- **Scope.** The README of LSABC26 lists Lean proofs of the Riemann hypothesis, the abc conjecture and others, and says no person has checked its comments; the roadmap uses only its folder New/Foundations/RankModule and two library files.
- **Licence.** `CalculusData` with `IsSubmoduleCalculus`, `LabelledFormula`, `IsDefinableSubspace` and the theorems of 4.3 and 8.5 in `Suggested.lean` have the shape of Premodule, PPFormula, IsDefinableFrom, relVal_le_sum and PPFormula.exists_eval_eq of LSABC26 (Apache-2.0, copyright Anthropic PBC by its README); names differ, one field name coincides.
- **Not tested.** Li21's venue was not verified at the publisher.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f006b90f9cfb8154a24743c643d5a4cb97935dd2", "job": "RT-DimensionModulesAndDefinableSubspaces~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
