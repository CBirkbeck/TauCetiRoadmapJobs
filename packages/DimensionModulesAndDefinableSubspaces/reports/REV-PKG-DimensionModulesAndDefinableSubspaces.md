<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40760#issuecomment-7901464747 -->
Review (codex) of f006b90

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The subject is algebra and module theory, with a direct route from pinned submodules and matrices. Li21, J. London Math. Soc. (2) 103 (2021), is verified refereed background, not a source for the abstract-calculus representation headline. LSABC26 is an unrefereed code repository. Its README credits the approved Alpöge development, but this review did not establish that the specific abstract-calculus headlines are carried by that original development, as decision 1 requires. The package author’s identity was not supplied for a personal-authorship comparison.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 cited works; no expressive copying found. LSABC26 has the largest share, 30 of 31 section-level source citations, counting a source once per numbered section and excluding the bibliography. Its file guide and internal section headings were read; the package’s arrangement is independent for the dependency reasons above.

**Research link:** The matrix-rank Check connects the dimension theory to Hanfeng Li’s 2021 Sylvester rank functions (Definition 2.2). LSABC26’s Premodule and Definable introductions describe these constructions as inputs to its Gaussian and adelic models; the package’s Part II continues their completion and log-volume theory. These connections are stated in the sources and READMEs inspected.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the abstract-calculus headlines rely on Sernau’s unrefereed rewrite; coverage by the exception for the original Alpöge development remains unestablished. The package is accepted on the mathematical and package checks: no blocking findings, no small corrections, and one format note. All fifteen sampled targets were checked, the five headline signatures elaborate, and neither dependency check reports a problem.

## N01 — Include the scalar-ring universe in the description of the construction.

The universe description in the Conventions, `packages/DimensionModulesAndDefinableSubspaces/README.md`, line 27, would be clearer if it included the universe of R. The explicit witness in `packages/DimensionModulesAndDefinableSubspaces/Suggested.lean`, lines 173–177, lives in `Type (max u w 1)`; chains carry matrices over R. The Lean signature already makes this representation choice explicit.

## Verified sound

Reviewed all 32 numbered sections, their routes and Checks, all 24 declarations in `Suggested.lean`, both manifest entries, `metadata.toml`, and `additions.json` (empty). There is no previous review or maintainer note to reconcile. The topic and `core = true` agree with the algebraic content. No package source file was changed; the source service’s reordering of an unchanged TOML field was restored.

The plan develops the general commutative-ring theory. In particular it allows the zero ring for calculi, distinguishes strictness from completeness, permits negative values and constants depending on arity, and proves clearing denominators for localisations rather than only fraction fields. Its choice recursions construct mathematical objects; they are not computational algorithms. There is no sorry-valued data, empty condition standing for missing mathematics, `set_option`, foreign package import, private machine path, or supplier addition.

The existence forms of representation and the mass-one bridge are substantive acceptance targets: their representation predicates require injectivity, the exact hom criterion, and preservation of both operations. They do not assume their conclusions. The codimension theorem is attached to these objects, with both quantified pointwise hypotheses. The normal-form predicate has concrete matrices, a concrete box criterion and actual least-object predicates; it does not hide a missing condition in a free proposition.

### Source sample

All cited texts were available legally. The initial LSABC26 extraction was its repository README; the cited Lean files were subsequently fetched through the sources service at the same commit, retaining the existing manifest entry. In the following table RM means `src/New/Foundations/RankModule` in LSABC26. These are source-code locators, so printed pages and theorem numbers do not apply. Line numbers identify the individual file’s numbered extraction, not a purported printed page. The source usually fixes rings in `Type` and objects in `Type 1`; the package makes the universe parameters explicit.

| Target | Source opened at its locator | Comparison of statement and hypotheses |
|---|---|---|
| 1.3 Products | RM/Premodule.lean, `exists_pi`, lines 155–194 | Arbitrary finite blocks and a bijective reindexing; only premodule axioms used. Includes the empty family and gives existence, not uniqueness. |
| 2.4 Representation | RM/Points.lean, `comap_points`, `points_injective`, `Sub.toCarrier_comp_mem`, `Sub.mem_hom`, `Sub.mem_infComap`, `Sub.mem_mapSup`, lines 298–397 | Same quotient construction, hom criterion, injectivity and the two operations. Strictness is used for injectivity and for splitting sums on covers. The package’s existence form retains precisely these properties. |
| 3.2 Products of subspaces | RM/Defs.lean, `pi`, `directSum`, `box`, `pow`, lines 55–71; RM/Products.lean, `pi_inf_pi`, `mem_pi_hom`, `eq_pi_iff`, `box_sum`, `mem_pow_hom_pow`, lines 76–142 | Products and their hom criterion hold for valued modules, without bounds or completeness. The package’s block inclusions and projections have the same orientation. |
| 3.4 Bounds, images and preimages | RM/Operations.lean, `mem_bot` through `comap_one`, lines 184–318; RM/Products.lean, `pi_bot`, `pi_top`, lines 85–89 | Source assumes bounds in every arity. The package explicitly proves the stronger arity-one sufficiency from null families and products. Its image-only clauses require just a least subspace; preimages require a greatest one. |
| 3.5 Block identities | RM/Products.lean, `map_directSum_mul_fromCols`, `map_infKer_directSum`, `infKer_directSum_fromBlocks`, lines 45–68 | Source uses rank modules. The package’s proof by points needs only strictness and least subspaces; replacing q by −q does not change qY. |
| 4.2 Codimension and exchange | RM/Continuity.lean, `relVal_infComap_le`, lines 32–40; RM/Dimension.lean, `dim_inf_add_dim_inf_le`, lines 104–116 | First statement has the same hypothesis. The exchange proof uses only monotonicity and the modular law, so its extension from dimension modules to strict calculi is justified. |
| 4.3 Codimension count | RM/Continuity.lean, `relVal_le_sum`, lines 42–70 | Source orders constraints by a function into a linear order. The package states its well-founded generalisation explicitly and supplies finite induction using a minimal element; no totality is used in that argument. |
| 4.5 Meets of preimages | RM/Dimension.lean, `relVal_iInf_comap_le`, lines 127–133 | Source is the finite-family rank-module statement. The package obtains its generalisation from 4.3 with the empty relation and 3.4; the empty meet is top. |
| 5.3 Measured system to calculus | ContinuousRankLatticesAndFiltrations §§9.1, 10.1, 10.2, especially the expressly general rank–nullity clause | This is an original bridge, not a claimed LSABC26 theorem. Finite mass makes the ENNReal ranks finite; strictness supplies separation. Its route does not borrow completeness for (a) or (b). |
| 7.1 Lax maps | RM/Hom.lean, `IsLax` and its stated lemmas, lines 36–103 | Same ring diagram R ← O → S and same inclusion directions. Product preservation uses coordinate matrices over O, not all matrices over R. |
| 7.2 Reductions | RM/Hom.lean, `Reduction`, `dist_app_le`, `dist_app_infComap`, lines 111–152 | Preserves differences within an arity, not absolute values. Both discrepancy distances have the package’s orientation. |
| 7.3 Exact maps | RM/Hom.lean, `Hom`, monoid instance, `app_mapSup`, `app_inf`, `app_sup`, lines 158–208 | Same-ring maps preserving relative preimages and value differences. The package’s injectivity and isometry follow from strictness and the join/meet formulas, without an extra bound assumption. |
| 7.4 Maps with bounds | RM/Dimension.lean, `Reduction.dim_app` through `Hom.app_infKer`, lines 147–202 | Source fixes both masses at one. The package correctly separates inequalities for arbitrary masses from preservation of bounds when masses agree; §12.4(a) of its supplier gives the compared lax morphisms. |
| 8.3 Definability | RM/Definable.lean, `IsDefinableFrom` and its closure results, lines 151–201 | Source uses rank modules. The package’s least-family argument only needs strictness and bounds; its generated-system comparison is supplied by ContinuousRankLatticesAndFiltrations §9.4. |
| 8.4 Transport | RM/Dimension.lean, `Hom.app_eval`, `IsDefinableFrom.app`, `IsDefinableFrom.exists_app_eq`, lines 204–240 | Source fixes bounds through the mass-one condition. The package proves the stronger formula-value assertion using a right inverse and the common subspace Z = φ(bottom); the definability assertions retain the necessary bound hypotheses. |

Also checked the clearing-denominators headline against RM/Definable.lean, `PPFormula.exists_eval_eq`, lines 205–231, and `src/Lib/LinearAlgebra/Denominator/FractionField.lean`, `Matrix.exists_mapAlgebraMap_eq_smul`, lines 33–41. The source is the fraction-field case; the package identifies its extension to a localisation and uses Mathlib’s finite common-denominator theorem and unit theorem, both available at the pin. Li21, Definition 2.2, printed page 4, lines 142–157, has the four matrix-rank axioms used in the Check of 6.1. The preprint’s own page 4 is visible, and the manifest explicitly chooses its numbering. No locator was marked unverified by the author.

### Adversarial computations

Here K is a field, E = ℤ/4, ℓ₁ = K(1,0), ℓ₂ = K(0,1), and Δ = K(1,1). Unless stated otherwise values are ordinary dimension; E has half-length. “Pass” means the displayed instance agrees, together with the route check; an instance alone is not a proof of the general theorem. Negative controls deliberately omit the identified hypothesis.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| Conventions; 1.1 modular law and action | A = Δ, B = 0, t = (1,−1), then t = (1,0), over 𝔽₂ and 𝔽₃ | First image 0, preimage Δ: 0+1 = 1+0. Second image K, preimage 0: 1+0 = 1+0. | Pass; row/column and characteristic conventions agree | None |
| 1.1 universal properties and wrong models | A = K, B = 0, t = s = 1, Y = 0; replace relative image by B | Proposed wrong image makes the left hom membership true and the right false. For val = dim² on K² projected to K, modular law would read 2 = 4. | Both wrong models excluded | None |
| 1.1 lattice values | A = π⁻¹O, B = πO, t = π | Image O, preimage O, so 0+0 = 1−1. | Pass, including negative values | None |
| 1.2 metric and contraction | Distinct lines; comparable 0 and K; exchanged lines A = B′ = ℓ₁, A′ = B = ℓ₂ | d(ℓ₁,ℓ₂)=2; d(0,K)=1; contraction gives 0+0 ≤ 2+2. With t=1, A=K and other entries 0, 1=1. | Pass | None |
| 1.2 non-strict and lattice cases | Field subspaces with val=0; O and π²O | d(ℓ₁,ℓ₂)=0 although distinct; d(O,π²O)=2. Integral distances force a Cauchy tail to have distance 0. | Pseudometric/metric distinction correct | None |
| 1.3 existence of products | Blocks A=K, B=0; empty blocks; two-object calculus | Unique field candidate K×0 has inclusions/projections true; Δ fails first projection-to-0 test. Empty arity has one field subspace. Non-strict model has two candidates a,b. | Existence does not claim uniqueness | None |
| 2.1 strictness and covers | Two-object calculus; field projection K²→K | a≤b and 0≤0 but a≠b; p(K²)=K, while p(0)=0≠K. For s=t=1,B=0 the splitting cover is Δ and p(Δ)=K. | Pass and negative control | None |
| 2.2 almost-all filter | Discrete two-point order; ℕ with usual order | Generic filter on {a,b} has just {a,b}; its empty-set membership is false. atTop there contains ∅. On ℕ, {n≥3} belongs to both filters; the even numbers belong to neither. | Pass, including both directions of directed comparison | None |
| 2.3 null families | Trivial and two-object calculi | Every tuple lies in every object; N=F and F/N=0 in both. | Pass | None |
| 2.4 representation | Field calculus with pts(A)=A; trivial and two-object calculi | For t=(1,−1), pts(Δ∩t⁻¹0)=Δ and pts(tΔ+0)=0. Distinct field lines stay distinct. In two-object model pts(a)=pts(b)=0. | Strictness excludes failed injectivity | None |
| 2.4 zero ring | R=0 | 1=0 gives 1∈hom(A,B) in both directions, so strictness leaves one object per finite arity; every represented submodule is 0. | Pass | None |
| 3.1 lattice | Five subspaces of 𝔽₂² | ℓ₁∨ℓ₂=𝔽₂², ℓ₁∧ℓ₂=0; 2+0=1+1. Empty arity has cardinality 1. | Pass | None |
| 3.2 products and boxes | 𝔽₂²; congruence lattice in O² | Boxes are 0, ℓ₁, ℓ₂, 𝔽₂²: 4 of 5 subspaces. Δ contains (1,1), not (1,0). The congruence lattice has the same two memberships. | Product criterion distinguishes non-boxes | None |
| 3.3 unit invariance | E, A=E, B=0, t=1, scalar 2 or −1 | Images for 1 and 2 have sizes 4 and 2, values 1 and 1/2; images for 1 and −1 both E, value 1. | Nonunit control fails as intended | None |
| 3.4 bounds, images, preimages | K²→K, t=(1,0), A=K², B=0; trivial calculus | tA=K; A∩ker t=ℓ₂; t⁻¹0=ℓ₂. Bottom points=0, top points=K² in the field representation; both are 0 in the trivial calculus. | Pass | None |
| 3.4 compositions and Galois connection | E, t=2, s=1, C=0 | tE∩s⁻¹0=0=t(E∩ker 2); t(2E)=0⊆0 iff 2E⊆t⁻¹0=2E. With E replacing 2E both conditions are false. | Both directions checked | None |
| 3.5 block identities | E, X=Y=E, p=2, t=q=1 | Image (2,1)(E²)=E. Kernel pairs are (0,0),(1,2),(2,0),(3,2); (2,0) sends them to {0,2}=2E. For diag(2,1), both kernel descriptions are {(0,0),(2,0)}. | All three identities pass | None |
| 4.1 relative values and completeness | Distinct lines; O,πO; dyadic sequence | rel(ℓ₁,ℓ₂)=1, rel(K²,ℓ₁)=1, rel(ℓ₁,K²)=0; lattice relatives 1 and 0. Dyadic values 0,1/4,5/16,21/64,85/256 approach 1/3, which is not dyadic. | Direction and incompleteness control pass | None |
| 4.2(a) codimension | X=K²,t=(1,0),C=K,B=0; negative X=K,t=1,C=B=0 | Valid bound 1≤1; without hom hypothesis 1≤0 is false. | Pass | None |
| 4.2(b) exchange | S=U=V=K,T=0,t=1; then V=0 | Valid case 1+0=0+1. Without the hypothesis, 1+0≤0+0 is false. Add 5 to every arity-one value: valid case 11=11. | Pass; shift invariance checked | None |
| 4.3 ordered count | X={(x₁,x₂)∈(K²)²:x₁−x₂∈ℓ₁}, B₁=B₂=Y=0 | dim X=3; order 2≺1 gives 3≤2+1; empty relation needs two bounds of dimension 2 and gives 3≤4. | Pass | None |
| 4.3 well-foundedness and empty set | Cyclic two-index relation, X=K,t₁=t₂=1,B=C=Y=0; empty s | Cyclic hypotheses hold but proposed bound is 1≤0. For empty s the last hypothesis forces X⊆Y, giving 0≤0. | Hypotheses exclude false count | None |
| 4.4 product bounds | A₁=A₂=K, B₁=B₂=0; empty product | rel(K²,0)=2=1+1; d=2=1+1. Maximum-factor distance is 1, product bound 2·1=2. Empty product distance and sum are 0. | Pass | None |
| 4.5 meet of preimages | Coordinate rows on K², A=K², C_j=K, B_j=0 | Meet of two kernels=0: 2≤1+1. Empty family has meet K²: 0≤0. | Pass | None |
| 4.6 mass and dimension formulas | Field K²; E; trivial calculus; shifted field values | Masses 2,1,0. For arity 2, top-minus-bottom 4,2,0. Shift by 5·arity gives bottom 10 and top 12 in K², with val₀(top)=2 unchanged. | Pass | None |
| 4.6 rank–nullity and block difference | A=Δ,t=(1,1); A=K²,k=(1,−1),p=(1,0) | In char 2: 0+1=1; in char 3: 1+0=1. Block-difference formula: 1=2−1. | Pass | None |
| 4.6 preimages | Projection K²→K, B=0; t=0 on K; t=2 on E | Projection gives 1=(2−1)+0. Without right inverse t=0 gives 1 versus 0; E gives 1/2 versus 0. | Right-inverse hypothesis essential | None |
| 5.1–5.2 systems of points | Field representation; zero module; shifted values | Distinguished bottom/top are 0/K^ι, mass 1. Zero system mass 0. For A=K,B=0, val=dim and val=dim+5 both give rel=1 and δ=1. | Correct closure and normalisation | None |
| 5.3 reverse bridge | E; W=K[x]; rel identically zero | E ranks 0,1/2,1 are finite, and 1−1/2=rel(E,2E)=1/2. K[x] has rank ∞ and cannot supply a real val. On K with rel=0, rank(K)=rank(0)=0 although K≠0. | Finite mass and strictness used | None |
| 6.1 dimension-module axioms | Normalised K²; zero ring; shifted values only in arity 2 | Dimensions of 0,line,K² are 0,1/2,1. Zero ring would force 1=dim top≤dim bottom=0. Arity-two shift gives bottom 1 and top 3 instead of 0 and 2. | Normalisation and arity quantifiers correct | None |
| 6.1 Sylvester comparison | Scalar 2 on E; field matrix diag(1,0); triangular [[1,1],[0,1]] | Ranks 1/2,1,2 respectively; triangular lower bound 2≥1+1. Multiplication by 2 twice on E gives rank(0)=0≤1/2. | Matches Li21’s axioms | None |
| 6.2 bridge | Unnormalised all-subspace system on K², mass m=2 | Normalised ranks 0,1/2,1; in arity 2 top rank/m=4/2=2. Returning with unnormalised val restores original rank 1 on a line, not 1/2. Zero system has m=0 and is excluded in (b). | Both directions and (c)’s unnormalised convention pass | None |
| 7.1 laxness and products | Reduction O→k; orthogonal complement on K | Integral t preserves A∩O^ι before reduction. Product K×0 reduces to k×0 on both sides. Complement sends true 0⊆K to false K⊆0. | Pass | None |
| 7.2 discrepancy and contraction | t=π, A=K, B=0 | r(A∩ker π)=0, ker(0) on k=k: distance 1. r(πA)=k, 0·rA=0: distance 1. Relative dimensions of comparable A,B are preserved. | Equal discrepancies, not exactness | None |
| 7.3 exactness | Doubling normalised K→K²; lattice scaling; A↦A×K | Doubling has values 0,1 and distance 1; misses all three arity-one lines over 𝔽₂. Scaling O→πO changes values 0→−1 while d(O,πO)=d(πO,π²O)=1. Last map takes values 0,1 to 1,2; difference remains 1. | Exact maps need not fix bottom | None |
| 7.4 masses and bounds | A↦A×K, masses 1 and 2; reduction modulo π, masses 1 and 1 | φ(0A)=0×K≠0=0φ(A), values 1 versus 0; kernel comparison at t=1 also gives 0×K versus 0. Modulo π, bounds stay 0,k and image inclusion is 0⊊k. | Correct hypotheses and directions | None |
| 8.1 formulas | k=(1,1),p=(1,0); zero equation row over a nonzero ring | Stacked determinant −1 (1 over 𝔽₂, 2 over 𝔽₃); right inverse sends (e,y) to (y,e−y). Zero equation row cannot attain equation target 1. Over zero ring target cardinality is 1, hence surjectivity. | Pass | None |
| 8.2 values | Above formula, labels ℓ₁ and Δ in normalised 𝔽₂²; equal top labels | First value 0 and dimension 0; stacked-image dimension 1, equation-image dimension 1: 0=1−1. With both labels top, value top and dimension 1=2−1. | Sign and value formula pass | None |
| 8.3 definability | Empty generators in field K, normalised 𝔽₂² and E | First: all subspaces are images of a top power. Second: arity-one generated set has 2 members, 0 and 𝔽₂², rather than all 5 subspaces. E has exactly 3 subgroups, all generated: 0,2E,E. | Least-family claim distinguishes wrong model | None |
| 8.4 exact transport | φ(A)=A×𝔽₂, labels both 0, k=(1,1),p=(1,0) | φ(w(0,0))=0×𝔽₂=w(φ0,φ0), value 1 on both sides. φ0 is absent from the empty-generated arity-one target family {0,𝔽₂²}. | Formula transport holds; definability needs fixed bounds | None |
| 8.5 clearing denominators | ℤ→ℚ, output columns (2,1),(1,0),(0,1), labels top,0,0 | Stacked output is onto because of identity columns; value ℚ(2,1)=ℚ(1,1/2). Clearing 1/2 uses c=2, a unit in ℚ. | Pass | None |
| 8.5 excluded and degenerate cases | ℤ→ℚ(√2); localisation containing 0 | Integer formulas with only top/zero labels produce rationally spanned spaces; the line (1,√2) has no nonzero rational vector. Localisation containing 0 gives the singleton subspace in every finite arity. | Localisation hypothesis and zero-ring case correct | None |

An exhaustive additional finite check used all five subspaces of 𝔽₂² and all sixteen 2×2 matrices. It verified 400 modular identities, 10,000 two-operation contraction inequalities, 8,125 exchange inequalities satisfying their hom hypothesis, and 1,205 relative-codimension bounds satisfying theirs. The resulting distance matrix, in the order 0, ℓ₁, ℓ₂, Δ, top, was

| | 0 | ℓ₁ | ℓ₂ | Δ | top |
|---|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 1 | 1 | 2 |
| ℓ₁ | 1 | 0 | 2 | 2 | 1 |
| ℓ₂ | 1 | 2 | 0 | 2 | 1 |
| Δ | 1 | 2 | 2 | 0 | 1 |
| top | 2 | 1 | 1 | 1 | 0 |

### Ownership and supplier resolution

The package is new to main; there is no second copy or existing tracked layer to restore. The open-head overlap checks report no deleted cited ids or conflicting revisions. The board design `packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md` exists and continues these definitions with Layers 9–13; its presence in the merge order confirms that the consumer named here is not an invented owner.

Read the current supplier texts at #6941 (ContinuousRankLatticesAndFiltrations), #7443 (its Part III), #7014 (RealisationOfMatrixRankFunctionals), and #7030 (LatticeSystemsWithRealScalingAndPlaces). All are earlier suppliers. The file lines in this table refer to their READMEs, excluding the retrieval tool’s one-line wrapper.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 Check | LatticeSystemsWithRealScalingAndPlaces §3.1 | Yes, line 270 | Yes | L1–L3 give nonempty lattice families and both operations; L6 excludes the trivial system. |
| 2.1 Check | LatticeSystemsWithRealScalingAndPlaces §3.2 | Yes, line 300 | Yes | Difference-of-index formula, modularity and strictness; shifts make values unbounded in nonempty arity. |
| 2.1 Check | ContinuousRankLatticesAndFiltrations §10.1 | Yes, line 833 | Yes | Measured-system axiom (iv), with finite relative sizes on lattices. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII Conventions | Yes, line 21 | Yes | Positive valuation means modular and strictly increasing. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | Yes, line 104 | Yes | Relative-rank identities, triangle and monotonicity for isotone valuations. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | Yes, line 143 | Yes | (a) identifies distance; (h) gives contraction under the stated bound. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | Yes, line 223 | Yes | Positive valuation gives a metric and rel=0 iff inclusion. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | Yes, line 303 | Yes | Completeness equivalence without bounds. |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | Yes, line 42 | Yes | Four real-valued-lattice conditions and bounded normalised version. |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | Yes, line 99 | Yes | Bounded directed joins and completeness. |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | Yes, line 104 | Yes | rel expressed using join, monotonicity. |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | Yes, line 104 | Yes | Triangle inequality and vanishing under inclusion. |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | Yes, line 738 | Yes | Closure under both lattice operations, images and preimages, containing 0. |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | Yes, line 758 | Yes | Direct sums, products and powers computed by coordinates. |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | Yes, line 833 | Yes | Four axioms; strictness; completeness; completeness of δ. |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | Yes, line 738 | Yes | Underlying distinguished submodules. |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.1 | Yes, line 833 | Yes | Monotonicity, strictness and relative completeness. |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | Yes, line 880 | Yes | Explicit rank–nullity for every measured system, including infinite values. |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | Yes, line 99 | Yes | Complete lattice; does not identify arbitrary joins with ambient submodule sums. |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | Yes, line 779 | Yes | Morphisms are families on distinguished lattices; no underlying module map required. |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.1 | Yes, line 833 | Yes | Finite-mass carrier, strictness, completeness. |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | Yes, line 880 | Yes | Total rank and relative-rank identities. |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | Yes, line 908 | Yes | Continuous rank lattices, adjoint preservation, finite-length example. |
| 6.2 | ContinuousRankLatticesAndFiltrations §12.1 | Yes, line 1090 | Yes | Rank-preserving morphisms and normalised finite-dimensional example. |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | Yes, line 779 | Yes | Bounded-lattice homomorphisms commuting with images and preimages. |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | Yes, line 1090 | Yes | Rank-preserving morphisms. |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | Yes, line 1154 | Yes | Part (a), precisely the lax morphisms compared here. |
| 8.2 Check | RealisationOfMatrixRankFunctionals §2.1 | Yes, line 144 | Yes | Lattice words and interpretation in systems. |
| 8.2 Check | RealisationOfMatrixRankFunctionals §2.3 | Yes, line 204 | Yes | Normal forms (g;k;p) with right-invertible stacked matrix. |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | Yes, line 799 | Yes | Generated family, normal form and the ℤ/4 example. |

The supplier’s four Lean definitions were opened as well: `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/Suggested.lean`, `matrixAct` at line 260, `IsSubmoduleSystem` at 267, `IsMeasuredSystem` at 341 and `IsFiniteMassSystem` at 355. Their bodies agree with the package’s explicitly attributed copies. They occupy different roadmap namespaces. The package cannot import a roadmap file at the pins; these small definitions make the actual bridge statements statable.

The nearby objects have distinct owners. ContinuousRankLatticesAndFiltrations owns systems with an ambient module and their generated families; its Part III owns general lattice valuation and metric theory. This package owns the element-free calculus and its representation, and proves comparisons with those objects. RealisationOfMatrixRankFunctionals owns the syntax of lattice words and its normal-form theorem. Here formulas are independent matrix data, evaluated along a ring map even without a greatest subspace; the word normal form is cited, not reproved. LatticeSystemsWithRealScalingAndPlaces owns its real shift action and lattice systems; the package only checks that forgetting this data gives a strict calculus.

For the remaining scope comparisons, `TauCetiRoadmap/Equipments/README.md`, §§3.4 and 4.1 (lines 648 and 781), supplies restriction/extension of general relations, not measured submodule calculi. `Completed/AlgebraicCodingTheory/README.md`, lines 11–25, uses native finite-field submodules as codes. `TauCetiRoadmap/LogicAndDefinabilityInNumberTheory/README.md`, its opening overview, concerns first-order arithmetic definability. VonNeumannAlgebras, Layer 7, especially V7.StandardAmplifications and V7.Dimension (lines 1957 and 2056 at the inspected head), concerns Hilbert modules over finite factors and a trace-defined dimension. None owns these headline statements. EffectiveCountsOfNumberFieldsAndClassGroupTorsion’s scope (line 585) owns arithmetic tangent vectors and counts; EntropyProfilesAndGaussianModelsPartII’s scope (line 1228 at #7129) owns Gaussian geometries and their representation from entropy profiles, not the abstract representation here.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, EffectiveCountsOfNumberFieldsAndClassGroupTorsion; valuations belong to Part III, submodule and finite-mass systems to the base, lattice-word normal forms to RealisationOfMatrixRankFunctionals, lattice systems to LatticeSystemsWithRealScalingAndPlaces, and the calculus-to-system comparisons to this package. The other two share no owned construction.

The required mechanical outputs were:

```text
depcheck: 55 roadmaps, 190 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs line and the additional dependencies of Checks were read. No upward edge, cycle, missing section, supplier gap or missing prerequisite was found. The repeated full supplier names with individual bare numeric ids still resolve separately here; none is a list of orphaned ids after a single supplier opener.

### Pinned-library comparison and Lean checks

Pins read from `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following native declarations were opened, not inferred from search names. Paths in the table are below `Mathlib/`.

| Declarations | File and line | What the pin supplies |
|---|---|---|
| `Submodule.map`, `Submodule.comap` | Algebra/Module/Submodule/Map.lean:52,171 | Image and inverse-image carriers; no choice of distinguished family or valuation. |
| `Submodule.gc_map_comap`, `Submodule.map_comp`, `Submodule.comap_inf` | Algebra/Module/Submodule/Map.lean:217,103,244 | Adjunction, composition and meets. Semilinear surjectivity instances in `map_comp` specialise to the identity ring map here. |
| `Submodule.mem_sup`; modularity instance | LinearAlgebra/Span/Defs.lean:383; LinearAlgebra/Span/Basic.lean:530 | Sum membership and modularity of submodules. |
| `Submodule.mkQ`, `Submodule.mkQ_surjective` | LinearAlgebra/Quotient/Defs.lean:226,235 | Actual quotient map and its surjectivity. |
| `Matrix`, `Matrix.of`, `Matrix.map` | LinearAlgebra/Matrix/Defs.lean:56,91,115 | Matrices and entrywise mapping. |
| `Matrix.mulVec` | Data/Matrix/Mul.lean:733 | Row-by-column action. |
| `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.fromBlocks` | Data/Matrix/ColumnRowPartitioned.lean:35,40; Data/Matrix/Block.lean:45 | Stacking and block orientations used here. |
| `Matrix.mulVec_surjective_iff_exists_right_inverse` | LinearAlgebra/Matrix/NonsingularInverse.lean:329 | Rectangular matrices over a semiring, with finite indices; no field hypothesis. |
| `Matrix.Module.matrixModule` | LinearAlgebra/Matrix/Module.lean:37 | Scoped square-matrix action on tuples. |
| `LinearMap.pi`, `LinearMap.proj` | Algebra/Module/Pi.lean:88,116 | The package’s rectangular action is their finite linear combination. |
| `Filter`, `Filter.NeBot`, `Filter.Eventually`, `Filter.atTop` | Order/Filter/Defs.lean:75,271,281; Order/Filter/AtTopBot/Defs.lean:43 | A filter need not be proper; NeBot is an extra condition. atTop is the infimum of principal upper tails. |
| `PseudoMetricSpace`, `CompleteSpace`, `IsComplete` | Topology/MetricSpace/Pseudo/Defs.lean:140; Topology/UniformSpace/Cauchy.lean:369,35 | Pseudometric separation is not assumed; completeness uses Cauchy filters. The package’s sequential formulation is the metric-space equivalent. |
| `LipschitzWith.uncurry`, `LipschitzWith.uniformContinuous` | Topology/EMetricSpace/Lipschitz.lean:259,186 | Uncurrying sums the two Lipschitz constants. The package claims uniform continuity, not an incorrect constant-one bound for the maximum product metric. |
| `dist_le_pi_dist` | Topology/MetricSpace/Pseudo/Pi.lean:124 | A coordinate distance is bounded by the finite product’s maximum distance. |
| `GaloisConnection`; `WellFounded.has_min` | Order/GaloisConnection/Defs.lean:43; Order/WellFounded.lean:95 | Correct adjunction direction; a minimal member of a nonempty set under a well-founded relation. |
| `IsLocalization`, `IsLocalization.map_units`, `IsLocalization.exist_integer_multiples_of_finite` | RingTheory/Localization/Defs.lean:99–126; RingTheory/Localization/Integer.lean:105 | Localisation of commutative rings, units from the submonoid, common denominators for finite families. No domain assumption is needed. |
| `IsFractionRing` | RingTheory/Localization/FractionRing.lean:53 | Localisation at non-zero-divisors; the Check separately assumes a domain and its fraction field. |
| `ENNReal`, `ENNReal.toReal`, `ENNReal.ofReal` | Basic/ENNReal/Basic.lean:104,230,233 | Extended nonnegative reals; toReal sends infinity to zero, and ofReal truncates negative inputs. The finite and positive mass hypotheses prevent these junk values in the normalisation. |
| `FirstOrder.Language`, `Set.Definable` | ModelTheory/Basic.lean:59; ModelTheory/Definability.lean:43–54 | Function/relation symbols and parameter-set-dependent semantic definability, different from the generated subspace family. |

Object searches at both pins and across roadmaps found no existing theorem giving any of the five headlines on these carriers. Native submodule identities are cited as inputs rather than claimed as new native results. The same-name `IsComplete` hit is about a subset of a uniform space, not this package’s calculus predicate. No fully qualified declaration name collides with a readable roadmap.

Ran `lake env lean` on the package’s `Suggested.lean` from the pinned content checkout: exit 0, with only the five expected `sorry` warnings. No Tau Ceti object file needed building. In a separate copy, each of the five theorem bodies was tested individually with `simp`, `rfl`, `infer_instance`, and an exact-local-assumption probe; none closed. The library comparison above found no one-library-lemma proof of a headline. There are no boundary-case, Check-only, or definitional theorems to delete. A single further elaboration of `#check @name` for every one of the 24 declarations passed; the types retain the stated commutative rings, module actions, strictness, representation, well-foundedness, finite mass, positive mass, localisation and label-coverage hypotheses. No binder was lost.

The four headline groups in the opening overview are represented as follows:

| README headline | Formal acceptance target | Outcome |
|---|---|---|
| Representation, 2.4 | `CalculusData.IsStrict.exists_isRepresentation` | Stated in genuine existence form, including all four representation fields. |
| Codimension count, 4.3 | `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | Stated for every representation, with hstep and hlast and a well-founded relation. |
| Dimension modules, 6.2(a),(b) | `CalculusData.IsDimensionModule.exists_isFiniteMassSystem`; `IsFiniteMassSystem.isDimensionModule_systemCalculus` | Both stated. Positive mass is required before converting ENNReal mass to a real denominator. |
| Return through the constructed points module, 6.2(c) | Named in module docstring, lines 27–31 | Correctly omitted: the specific compatible-family quotient is not at either pin and is not one of the simple bundled definitions. |
| Clearing denominators, 8.5 | `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | Stated over a general localisation, with least/greatest objects among the labels. |

Every backticked identifier attributed to this package resolves to one of these 24 declarations. There is no replacement theorem on unrelated scalars or a weaker stand-in.

Downstream use: representation, 5 clauses: commutative ring and all finite arities → Conventions and 1.1; strictness → 2.1; ambient module and points → 2.2–2.3 and existence target 2.4; injective hom-reflecting interpretation → 2.4(b),(c); both operations → 2.4(d),(e). The elaborated existence signature carries the module and its two instances explicitly.

Downstream use: dimension modules versus finite-mass systems, 6 clauses: normalised complete calculus → 6.1; distinguished family and relative size → 5.1–5.2; finite mass and positive denominator → ContinuousRankLatticesAndFiltrations §10.1 and 6.2(b); rank/m and completeness → 5.3 and 6.2(b); mass-one representation → 6.2(a); rank-preserving inverse family → 6.2(c), ContinuousRankLatticesAndFiltrations §§9.3 and 12.1. The morphism is a family on subspaces, so it does not require an unjustified isomorphism of ambient modules.

Downstream use: clearing denominators, 6 clauses: localisation O→R → Mathlib `IsLocalization`; strict calculus and bounds → 2.1, 3.4; generator family containing both bounds → 8.5 hypotheses; finite labelled matrices with surjective stack → 8.1; evaluation and closure → 8.2–8.3; formula over O for every generated subspace → 8.5 and `IsLocalization.exist_integer_multiples_of_finite`. The elaborated target retains `[Algebra O R]`, `[IsLocalization M R]`, finite arities, h𝒰, hbot and htop. These are exactly the clauses needed by the continuation’s formula-value constructions.

### Wording, arrangement, licences and scope

Compared the fourteen sampled sections with LSABC26 locators, the five further passages in 1.1, 1.2, 2.2, 2.3 and 6.1, the Sylvester comparison with Li21, and the `LabelledFormula` docstring with the source’s structure description. Common formulas, lists of axioms and short standard names are mathematically forced. No copied non-mathematical passage, copied table, figure, or list of exercises was found. No Lean declaration has the same name, binders and statement as a declaration in LSABC26; the explicitly attributed system predicates come from the supplier roadmap.

The source’s reading order is visible in LSABC26 RM/Premodule.lean, lines 42–44: Premodule, Points, Defs, Operations, Products, Hom, Definable, Continuity, Dimension, followed by further constructions. This README does not reproduce that run. It combines Operations and Products in Layer 3, places the codimension argument in Layer 4, inserts the original bidirectional system bridge in Layer 5, and puts normalised dimension modules before maps and formulas. Dependencies force the substantial order: 2.4 needs 2.1–2.3; products and point identities feed 4.3 and 4.6; 5.2 uses 4.6; 6.2 uses 5.1–5.3; 7.4 uses 6.2; 8.2 uses 3.5 and 4.6. Layers 5–6’s comparison with the supplier is not a source chapter transcription.

LSABC26’s LICENSE and repository README identify Apache-2.0, with exceptions referred to NOTICE/ATTRIBUTION. This review establishes access and inspects statements; it does not certify reuse of that code. No code passage requiring a licence determination was identified in the package. Li21’s venue is independently confirmed by the [publisher’s article page](https://londmathsoc.onlinelibrary.wiley.com/doi/abs/10.1112/jlms.12372): Journal of the London Mathematical Society (2), volume 103 (2021), pages 222–249.

Source independence: 21 passages compared with 2 cited works; no expressive copying found. LSABC26 has the largest share, 30 of 31 section-level source citations, counting a source once per numbered section and excluding the bibliography. Its file guide and internal section headings were read; the package’s arrangement is independent for the dependency reasons above.

Research link: The matrix-rank Check connects the dimension theory to Hanfeng Li’s 2021 Sylvester rank functions (Definition 2.2). LSABC26’s Premodule and Definable introductions describe these constructions as inputs to its Gaussian and adelic models; the package’s Part II continues their completion and log-volume theory. These connections are stated in the sources and READMEs inspected.

Scope: POSSIBLY OUT OF SCOPE — The subject is algebra and module theory, with a direct route from pinned submodules and matrices. Li21, J. London Math. Soc. (2) 103 (2021), is verified refereed background, not a source for the abstract-calculus representation headline. LSABC26 is an unrefereed code repository. Its README credits the approved Alpöge development, but this review did not establish that the specific abstract-calculus headlines are carried by that original development, as decision 1 requires. The package author’s identity was not supplied for a personal-authorship comparison.

## Not verifiable

- Whether LSABC26’s abstract presentation, representation theorem and the package’s generalisations fall under the maintainers’ decision about the original Alpöge development. The inspected rewrite’s attribution establishes provenance of its overall argument, not a target-by-target identification with the original. This is a scope question for the maintainers, not a mathematical finding.
- The package author’s identity was not provided, so a comparison with the named source authors and repository owner cannot be completed.
- The external formalisation was read, not built or kernel-audited. This report does not certify its global claims about abc, Riemann or Vojta; none of those claims is an assumption of the package’s proofs.

Automatic checks set aside as false positives: the fifteen “not in pinned libraries” names are this package’s own definitions or theorems, present in `Suggested.lean` and confirmed by elaboration. The native `IsComplete` near-match has a different carrier and does not prove a headline.

## Source issues

- none

## For the human reviewers

- LSABC26’s RM/Points.lean supplies the abstract representation theorem; Li21 supplies only the Sylvester comparison. Please determine whether the specific calculus targets are covered by decision 1’s exception for the original Alpöge development.
- The package author’s identity was not supplied; personal-authorship overlap with Luke Sernau or the credited Alpöge authors could not be checked.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f006b90f9cfb8154a24743c643d5a4cb97935dd2", "job": "REV-PKG-DimensionModulesAndDefinableSubspaces", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
