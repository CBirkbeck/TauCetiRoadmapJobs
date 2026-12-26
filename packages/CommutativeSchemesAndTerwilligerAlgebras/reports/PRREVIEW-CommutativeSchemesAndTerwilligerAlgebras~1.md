# Review of CommutativeSchemesAndTerwilligerAlgebras (pull request #8494 at 5cfec45)
**Verdict:** needs changes

**Summary.** Changes are needed: the binary Hamming identities fail at the expressly included diameter zero, and Layer 2 repeats the book's four-section sequence. There is one small correction and no format note. The book's text could not be retrieved legally through the source service, so its exact locators and wording remain unverified; its public contents were checked.

## R01 (P1) — The binary Hamming commutator identities fail at diameter zero.

The convention makes a stated target false. In the Conventions, `TauCetiRoadmap/CommutativeSchemesAndTerwilligerAlgebras/README.md`, lines 85–86, class index `1` becomes `0` at diameter zero, and Layer 6 is expressly said to include that case. Thus on `H(0,2)`, `A = A₀ = [1]` and `A* = A*₀ = [1]`. Both left sides in §6.5, line 772, equal `[0]`, whereas both right sides equal `[4]`. The tensor-sum description at lines 778–779 instead gives zero operators on the zeroth tensor power, so it does not repair the stated convention.

Require `D ≥ 1` for those two identities and the identification with the tensor sums, and qualify the blanket convention accordingly. Keep the zero-diameter module and dimension statements: its only irreducible module has dimension one and its Terwilliger algebra has dimension `1 = C(3,3)`. Add the computation `0 ≠ 4` as the boundary Check for the existing convention.

## R02 (P2) — Layer 2 reproduces the book's four-part sequence rather than a dependency-driven arrangement.

The four sections reproduce a complete run of the source's selection and order, which the roadmap's prerequisites do not force. Compare `TauCetiRoadmap/CommutativeSchemesAndTerwilligerAlgebras/README.md`, lines 199–306, with BBIT's [public contents, printed p. XIII](https://www.degruyterbrill.com/document/doi/10.1515/9783110630251-toc/pdf): `§2.1 ↔ §2.7.1`, `§2.2 ↔ §2.7.2`, `§2.3 ↔ §2.7.3`, `§2.4 ↔ §2.7.4`. These are the same four subjects: duality, fusion, primitivity with the associated graphs, and subschemes/quotients. The needs at lines 222, 249, 278 and 306 impose only the last edge, from closed sets to quotients; they impose neither of the first two transitions.

Reorganize this run around the results it supplies, retaining its statements: for example, place self-duality with the eigenmatrix comparisons, group fusion and quotients as constructions from partitions, and place the primitivity criterion with the representation-graph criteria. The broader linear-algebra development already has independently accessible sources: Terwilliger's [overview, Definition 5.1 and §6, pp. 4–5](https://arxiv.org/abs/math/0307063), for parameter arrays and classification, and Terwilliger–Vidunas, [Theorem 1.5, p. 4 of arXiv v1](https://arxiv.org/abs/math/0305356), for the Askey–Wilson relations. Cite those exact statements alongside the book where they apply.

## C01 — The example in §5.6 means the first nontrivial column of P.

In `TauCetiRoadmap/CommutativeSchemesAndTerwilligerAlgebras/README.md`, lines 645–647, replace “first column” by “column indexed by class 1.” Under §1.3's convention the first column is `Pᵢ₀ = 1`; `(9, −3, −1, 3)` is the reordered class-1 column. The displayed eigenvalues need no change.

## Verified sound

The rows below record finite adversarial witnesses, not proofs of the universal statements. `H_D` denotes `H(D,2)`; `S_d` is the split pair with `θᵢ = θ*ᵢ = d−2i`, `φᵢ = −2(i+1)(d−i)`, `ϕᵢ = 2(i+1)(d−i)`. Matrix calculations used exact rational arithmetic; the cyclic order-four calculations used exactly representable Gaussian dyadic entries. In the characteristic-two row, `w² = w+1` in `𝔽₄`.

| Statement | Instances tried | Computed left side / object | Computed right side / requirement | Result; change |
| --- | --- | --- | --- | --- |
| 1.1 `IsCommScheme` | C₄ thin scheme; S₃ thin relations; empty X | C₄ p²₁₁=1; S₃ ab=(123), ba=(132) | C₄ counts commute; S₃ counts do not; empty class 0 | Correct exclusions; none |
| 1.1 `adj` | H₁, class 1 | [[0,1],[1,0]] | Off-diagonal relation indicators 1, diagonal 0 | Equal; none |
| 1.1 `bmSpan` | H₁ | span{I,[[0,1],[1,0]]}, dimension 2 | Full matrix space has dimension 4 | Distinguished; none |
| 1.1 `val` | H₁; S₃ conjugacy scheme | 2/2=1; (6,18,12)/6 | Valencies 1; (1,3,2) | Equal; none |
| 1.1 `inter` | H₁ | p⁰₁₁=1, p¹₁₁=0 | A₁²=I | Equal; none |
| 1.1 adjacency and intersection API | H₁; H₂ | A₁²=I; H₂ A₁²=2I+2A₂ | p⁰₁₁=1; H₂ p⁰₁₁=p²₁₁=2 | Equal; none |
| 1.2 `IsPrimitiveFamily` | H₁; incorrect E₀=I/2 | E₀=J/2, E₁=(I−A₁)/2; traces (1,1) | Eᵢ²=Eᵢ; (I/2)²=I/4≠I/2 | Correct normalization; none |
| 1.2 `exists_isPrimitiveFamily` | H₀, H₁, H₂, H₃ | Ranks (1); (1,1); (1,2,1); (1,3,3,1) | Sums 1,2,4,8; family sizes 1,2,3,4 | Equal; none |
| 1.3 `eigP` | C₄, Fourier idempotents | P₁₁=−i | A₁E₁=−i E₁ | Equal; none |
| 1.3 `eigQ` | C₄, Fourier idempotents | Q₁₁=i | 4(E₁)₁₀=i | Equal; none |
| 1.3 `eigP_mul_eigQ` | C₄; S₃ | PQ=4I; PQ=6I | Q₁₁=conj(P₁₁)=i; S₃ Q₀₁=4 | Equal; none |
| 1.4 `krein` | H₁ | q⁰₁₁=1 | E₁∘E₁=E₀/2 | Equal; none |
| 1.4 `krein_conditions` | S₃; H₃ | S₃ qᵏ₁₁=(4,2,4); H₃ (3,0,2,0) | All entries real and nonnegative | Equal; none |
| 1.5 `isCommScheme_conjClasses` | S₃ | Class sizes (1,3,2), character degrees (1,2,1) | Multiplicity squares (1,4,1), dimension sum 6 | Equal; none |
| 1.5 character and action constructions | S₃; regular S₃ action | Central products commute; thin ab≠ba | Commutative centralizer: yes for classes, no for regular action | Separated; none |
| 1.6 `isCommScheme_of_isAssocScheme` | H₁; C₄ thin scheme | H₁ A₁ᵀ=A₁; C₄ A₁ᵀ=A₃≠A₁ | H₁ satisfies both predicates; C₄ only commutative | Correct direction; none |
| 2.1 `exists_duality_iff` | C₄; S₃ | C₄ P=conj(Q), Ψ²A₁=4A₃ | S₃ valencies (1,3,2)≠multiplicities (1,4,1) | Both directions separated; none |
| 2.2 `isCommScheme_fusion_iff` | H₃ partitions {1,3}/{2}; {1}/{2,3} | Merged eigenrow counts 3; 4 | Three merged relations; bad merged coefficient takes 0 and 2 | True; false respectively; none |
| 2.3 `IsClosedSet` | H₃, Ω={0,2}; Ω={0,1} | Even distance is equivalence; two distance-1 steps reach distance 2 | Ω={0,2} closed; Ω={0,1} not closed | Correct distinction; none |
| 2.3 `IsPrimitive` | H₂ | Closed sets {0}, {0,2}, {0,1,2} | Extra closed set {0,2} | False as required; none |
| 2.3 `isPrimitive_iff` | H₂; K₃ | H₂ class-2 graph has 2 components, Q₂₂=Q₀₂=1 | K₃ class-1 graph connected, Q₁₁=−1≠2 | All clauses agree; none |
| 2.4 subschemes | H₃, Ω={0,3} | Each antipodal fibre has 2 points; A₃ swaps them | kΩ=1+1=2; K₂ scheme | Equal; none |
| 2.4 quotient and eigenmatrices | H₃, Ω={0,3} | Four fibres; eigenvalues (3+3)/2=3, (−1−1)/2=−1 | K₄ eigenmatrix [[1,3],[1,−1]], Λ={0,2} | Equal; none |
| 3.1 `dualIdem` | H₂, base 00, class 1 | diag(0,1,1,0) | Trace 2=k₁; square unchanged | Equal; none |
| 3.1 `dualAdj` | H₂, base 00, idempotent 1 | diag(2,0,0,−2) | 4 E₁ column 00=(2,0,0,−2) | Equal; none |
| 3.1 `triple_product_eq_zero_iff` | H₂, (i,j,k)=(0,1,1),(0,1,0) | Both squared norms 2; both squared norms 0 | k₀p⁰₁₁=m₀q⁰₁₁=2; p⁰₁₀=q⁰₁₀=0 | Equal; none |
| 3.1 full triple-product norms | H₀–H₃; C₄, every triple | All primal and dual norm residuals 0 | kᵢpⁱⱼₖ and mᵢqⁱⱼₖ | Equal; none |
| 3.2 `terwilliger` | H₁; H₂; H₃ | Generated algebra ranks 4,10,20 | H₁ full Mat₂; larger than Bose–Mesner ranks 2,3,4 | Correct object; none |
| 3.2 `isSemisimpleRing_terwilliger` | H₀; H₁ | T=ℂ; T=Mat₂(ℂ) | Radical 0 in each case | Agrees; none |
| 3.3 principal module | C₄, base 0 | vᵢ=eᵢ, norm² 1; v*ᵢ norm² 1/4; A₁v₁=v₂ | p²₁₁=1; both families span dimension 4 | Equal; none |
| 4.1 `IsTridiagonalSystem` | S₁; zero space; diagonal commuting pair | S₁ spectra ±1, no shared eigenline | Zero eigenspaces forbidden; commuting diagonal pair has invariant lines | Correct exclusions; none |
| 4.2 `IsTridiagonalSystem.diam_eq` | S₀; S₁; S₂ | A eigenspace counts 1,2,3 | B eigenspace counts 1,2,3 | Equal; none |
| 4.2 `weightSpace` | S₁ | U₀=K(1,0), U₁=K(0,1) | (A−1)U₀=U₁; (B+1)U₁=U₀ | Correct directions; none |
| 4.2 `isInternal_weightSpace` | S₁ | U₀∩U₁=0, dimensions 1+1=2 | U₀+U₁=K² | Equal; none |
| 4.3 `finrank_eigenspace` and shape | S₂; H₂ principal pair | S₂ shape (1,1,1); principal shape (1,1,1) | Reversed and dual shapes identical; 1≤1 | Equal; none |
| 4.3 raising/lowering ranks | S₂ | R superlevel ranks 1,1; R² rank 1; L coefficients −4,−4 | Each split space dimension 1; asserted injections/surjections rank 1 | Equal; none |
| 4.4 `exists_relations` | S₂; S₃ | Quartic residuals 0; θᵢ₊₁−2θᵢ+θᵢ₋₁=0 | β=2, γ=γ*=0, δ=δ*=4 | Equal; none |
| 5.1 `IsLeonardSystem` | S₁; scalar pair on K² | S₁ eigenspace dimensions (1,1) | Scalar pair dimension 2 and invariant lines | Correct distinction; none |
| 5.1 generation of End | S₁ | A=[[1,0],[1,−1]], B=[[1,−2],[0,−1]] | I,A,B,AB span all four matrix entries | Rank 4; none |
| 5.2 `splitA` | d=1, θ=(1,−1) | [[1,0],[1,−1]] | Subdiagonal 1, superdiagonal 0 | Correct orientation; none |
| 5.2 `splitB` | d=1, θ*=(1,−1), φ=−2 | [[1,−2],[0,−1]] | Superdiagonal −2, subdiagonal 0 | Correct orientation; none |
| 5.3 `vartheta` | d=2, θ=(2,0,−2) | ϑ₀=4/4=1; ϑ₁=(4+0)/4=1 | (1,1); denominator nonzero | Equal; none |
| 5.3 `IsParameterArray` | S₂; φ₀=0 variant | φ=(−4,−4), ϕ=(4,4) | Array equations give (−4,−4); zero variant fails nonvanishing | Correct distinction; none |
| 5.3 `isLeonardSystem_split_iff` | S₁; φ₀=0 with θ=θ*=(1,−1) | φ=−2,ϕ=2: irreducible; φ=0: common line Ke₁ | Array exists; array excluded respectively | Both directions tested; none |
| 5.3 `existsUnique_split` | S₁, normalized lower subdiagonal | Split superdiagonal −2; reversing θ gives +2 | φ−ϕ=−4=(−2)(2) | Equal; none |
| 5.4 `exists_askeyWilson` | S₁ | First quadratic expression [[4,−8],[0,−4]] | 4B=[[4,−8],[0,−4]] | Equal; none |
| 5.4 converse route | S₁ | LRu₀=−2u₀; span{u₀,Ru₀}=K² | Two one-dimensional split spaces | Agrees; none |
| 5.5 `polyValue` | S₂ | U=[[1,1,1],[1,0,−1],[1,−1,1]] | Normalized binary Krawtchouk values | Equal; none |
| 5.5 `IsParameterArray.orthogonality` | S₂; diameter 1 over 𝔽₄ | Uᵀdiag(1,2,1)U=diag(4,2,4); 𝔽₄ Gram=diag(w,w+1) | ν=4, k=m=(1,2,1); 𝔽₄ ν=w, k₁=m₁=w+1 | Equal; none |
| 5.5 recurrence | S₂, i=1,j=2 | θ₂u₁(θ₂)=(-2)(−1)=2 | b₁u₂+c₁u₀=1+1=2 | Equal; none |
| 5.6 eigenvalue closed forms | β=2 over ℚ; β=2=0 over 𝔽₂ | (3,1,−1,−3); (0,1,1,0) | 3−2i; i+C(i,2) modulo 2 | Equal; none |
| 5.6 example column label | J(6,3), second cometric order | Column 0=(1,1,1,1) | Listed tuple (9,−3,−1,3) belongs to column 1 | C01 |
| 6.1 `IsMetricOrder` | H₃; H₀ | p²₁₁=2, p³₁₂=3, p³₁₁=0 | Nonzero consecutive terms; H₀ inequalities empty | Agrees; none |
| 6.1 `IsCometricOrder` | H₃ | q²₁₁=2, q³₁₂=3, q³₁₁=0 | Same triangular/nonzero pattern | Agrees; none |
| 6.1 `exists_isTridiagonalSystem_restrict` | H₃ principal module | n=3,r=t=0; both eigenvalue lists (3,1,−1,−3) | Consecutive full columns, split dimensions (1,1,1,1) | Equal; none |
| 6.2 `exists_isParameterArray` | H₃, i=2,j=1 | P₁₂/k₂=−1/3; Q₂₁/m₁=−1/3 | u₂(θ₁)=−1/3; φ=(−6,−8,−6) | Equal; none |
| 6.3 `reprGraph` | H₃, e=1 and e=3 | Edges 01,12,23; edges 03,12 | Path connected; two components | Correct distinction; none |
| 6.3 `IsBalancedFor` | H₁, i=0,j=1; H₃,e=3 | H₁ column difference (1,−1), multiplier 1; H₃ all pairs balanced | H₃ weak nondegeneracy fails | Hypothesis essential; none |
| 6.3 `isTree_reprGraph_iff_balanced` | H₃,e=1; H₃,e=3 | e=1: 3 edges,4 vertices, connected; all balances true | e=3: disconnected but balanced; excluded by hnd | Agrees; none |
| 6.4 `exists_isCometricOrder_of_balanced` | H₄ | Nondegenerate balanced e are 1,3; multiplicity 4 each | Paths 0-1-2-3-4 and 0-3-2-1-4 | Equal; none |
| 6.5 commutators | H₀; H₁ | H₀ left [0]; H₁ left diag(4,−4) | H₀ right [4]; H₁ right diag(4,−4) | R01 |
| 6.5 modules and algebra dimensions | H₀–H₃ | Generated dimensions 1,4,10,20 | Sums of squares 1;4;9+1;16+4 | Equal; none |
| 7.1 `IsWeightedDesign` | χ=1 on H₃; a singleton | Eⱼ1=0 for j>0; singleton E₁ column≠0 | Constant is every-strength design; singleton fails strength 1 | Correct distinction; none |
| 7.1 `IsRelativeDesign` | H₃ weight-1 shell; singleton {001} | Shell E₁χ=E₁e₀; singleton first two entries (1,3)/8 | E₁e₀ first entries (3,1)/8, not proportional for singleton | Correct distinction; none |
| 7.1 weighted multiplication | H₃, χ=1, i=j=1 | 8E₁ΔχE₁=8E₁ | (Σχ)E₁=8E₁ | Equal; none |
| 7.2 `isRelativeDesign_restrict` | H₃, χ=1, τ=3, s=3, t=1 | t+s=4=τ+1; E₁ of weight-1 shell equals E₁e₀ | Restriction is relative strength 1 | Agrees; none |
| 7.3 `supportsOfWeight` | Full binary length-3 code; m=1,4 | Three singletons; empty family | Cardinalities 3 and 0 | Equal; none |
| 7.3 `IsSetDesign` | All three singletons; one singleton; empty family | t=1 counts {1}; {0,1}; {0} | Design; not design; design with c=0 | Correct distinctions; none |
| 7.3 `assmus_mattson` | RM(1,3), self-dual length 8 | δ=4,t=3; relevant dual weights {4}; 14 weight-4 blocks | 1≤4−3; triple counts {1}, quadruple counts {0,1} | Agrees; none |
| 7.4 `polynomialsOfDegreeLE` | ℝ, degree 1; candidate x² | Span{1,x}; x² second difference 2 | Linear functions second difference 0 | Correct exclusion; none |
| 7.4 `IsSphericalDesign` | Octahedron; singleton on S⁰ | Octahedron average x₁²=1/3, x₁⁴=1/3; singleton average x=1 | Sphere moments 1/3,1/5; S⁰ average x=0 | Strength 3, not 4; singleton not strength 1 |
| 7.4 `isCometric_of_isSphericalDesign` | Octahedron, s=2,t=3 | E₁=Gram/2, E₁²=E₁; ranks (1,3,2); q²₁₁=3 | n/|Y|=3/6; 2s≤t+2; cometric nonzero coefficient | Equal; none |
| 7.4 regularity and negative control | Octahedron; square-faced triangular prism | Octahedron counts (1,4,1); prism common-neighbor counts 1 and 0 | Prism equal inner product 1/7 on both edge types | Regularity holds; prism not a scheme |
| Arrangement touched by R02 | Layer 2 versus BBIT §2.7 | Section correspondence (1,2,3,4)→(1,2,3,4) | Needs impose only 3→4 within this run | R02 |

- Source sample: 15 requested BBIT targets attempted, 0 exact BBIT locators certified; 7 supplementary locators opened in two arXiv texts, with their version-specific numbering.
- Pinned declarations opened: `TauCeti/Combinatorics/AssociationScheme/Basic.lean:177`, `TauCeti/InformationTheory/Coding/Krawtchouk.lean:39` and `:85`; `Mathlib/RingTheory/Idempotents.lean:129`, `Mathlib/Analysis/Matrix/Order.lean:224`, `Mathlib/Combinatorics/SimpleGraph/Basic.lean:136`, `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:52`, `Mathlib/RepresentationTheory/Character.lean:252`, `Mathlib/Algebra/Lie/Weights/Basic.lean:61`, `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean:94`.
- Supplier audit: 17 section citations resolved on main; five closest-roadmap scopes also read at the specified open heads, plus LatticePackingsAndPerfectForms §5.1 and its signatures.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; independent `lake env lean` elaboration passed with exactly 25 `sorry` warnings and no other warning.
- Signature audit: all 57 declarations rechecked with `#check @name`; the 18 suspected binder losses concern unnecessary decidable equality or pointwise definitions, not lost theorem hypotheses; no signature changed.
- Padding audit: none of the 25 admitted theorems closed under `rfl`, `infer_instance` or `simp`; the opened same-name library hits concern primitive nonnegative matrices and Lie-module weight spaces, not these targets.
- Change audit: new folder only; no removed base items, no external edits, `core = true`, no fingerprint transition; title and description match the change.
- Filed text: none found.

Headline coverage: fusion and primitivity (§§2.2–2.3); split decomposition, shape and tridiagonal relations (§§4.2–4.4); Leonard classification and orthogonality (§§5.3–5.5); Leonard's theorem (§6.2); balanced-set criteria (§§6.3–6.4); relative/binary Assmus–Mattson and spherical-design schemes (§§7.2–7.4). Each family has substantive signatures on actual carriers. The native idempotent predicate supplies orthogonality and completeness, but not nonzero members or the prescribed E₀; the roadmap adds both. `SimpleGraph.fromRel` symmetrizes and removes loops, as the primitivity statement needs. The spherical measure is explicitly normalized in the design predicate.

The supplementary sources were Terwilliger, *Two linear transformations …; an overview*, arXiv:math/0307063v1, Definition 1.1 (p. 1), Definition 3.1 and Theorem 3.2 (p. 3), Definition 5.1 and §6 (pp. 4–5), and Theorem 10.1 (p. 7); and Terwilliger–Vidunas, arXiv:math/0305356v1, Theorem 1.5 (p. 4). The latter's Theorem 1.4 and proof (pp. 3, 9–10) were also inspected as a proof-route comparison, but concern Leonard pairs and do not certify the general tridiagonal-pair claim.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | AssociationSchemes §1.1 | yes, README line 95 | yes | Real symmetric axioms, adjacency, valency, intersection numbers. |
| 1.6 | AssociationSchemes §1.2 | yes, README line 126 | yes | Primitive idempotents and their real spectral properties. |
| 1.6 | AssociationSchemes §2.1 | yes, README line 174 | yes | The two eigenmatrices and expansions. |
| 1.6 | AssociationSchemes §3.1 | yes, README line 255 | yes | Real Krein parameters and expansion. |
| 6.1 | AssociationSchemes §6.1 | yes, README line 527 | yes | Metric/P-polynomial equivalence and generation by A₁. |
| 6.1 | DelsarteTheoryOfCodesAndDesigns §4.1 | yes, README line 361 | yes | Given-order cometric condition. |
| 6.4 | AssociationSchemes §6.1 | yes, README line 527 | yes | Polynomial expressions for adjacency matrices. |
| 6.4 | DelsarteTheoryOfCodesAndDesigns §4.1 | yes, README line 361 | yes | Cometric conclusion. |
| 6.5 | DelsarteTheoryOfCodesAndDesigns §2.1 | yes, README line 206 | yes | Hamming scheme and standard eigenmatrix order. |
| 6.5 | DelsarteTheoryOfCodesAndDesigns §4.1 | yes, README line 361 | yes | Cometric Hamming schemes; R01 is local. |
| 7.1 | DelsarteTheoryOfCodesAndDesigns §2.1 | yes, README line 206 | yes | Hamming character eigenspaces. |
| 7.1 | DelsarteTheoryOfCodesAndDesigns §3.1 | yes, README line 297 | yes | Set-design comparison and zero spectral components. |
| 7.1 | DelsarteTheoryOfCodesAndDesigns §4.1 | yes, README line 361 | yes | Cometric condition and Hamming instance. |
| 7.1 | DistanceRegularGraphsCodesAndPolygons §9.1 | yes, README line 970 | yes | Degrees and Krein recurrence. |
| 7.2 | DistanceRegularGraphsCodesAndPolygons §9.1 | yes, README line 970 | yes | Q-column polynomial description for interpolation. |
| 7.4 | DelsarteTheoryOfCodesAndDesigns §4.1 | yes, README line 361 | yes | Cometric condition. |
| 7.4 | LatticePackingsAndPerfectForms §5.1 | yes, README line 1214 | yes | Polynomial functions, spherical measure, design definition. |

Dependency-check output: `depcheck: 157 roadmaps, 812 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against 7dbf55265bff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Downstream use: Leonard's theorem (§6.2, opening headline), 6 clauses: finite symmetric scheme → §§1.1,1.6; metric/cometric orders → §6.1 and AssociationSchemes §6.1/DelsarteTheoryOfCodesAndDesigns §4.1; first nontrivial eigenvalues → §1.3; principal Leonard system → §§3.3,6.1; parameter array → §§5.2–5.3; normalized polynomial values and weights → §§5.5,6.2. `exists_isParameterArray` carries the scheme hypotheses and both normalized values.

Downstream use: Delsarte's relative-design theorem (§7.2, opening headline), 5 clauses: symmetric cometric scheme → §§1.1,1.6,6.1; weighted design → §7.1; nonzero shell support and s≥1 → §3.1 and the explicit `hpos`; t+s≤τ+1 → §7.2's `ht`; relative-design conclusion for each restriction → §§7.1–7.2. All five occur in `isRelativeDesign_restrict`.

Downstream use: spherical-design scheme theorem (§7.4, opening headline), 6 clauses: finite real inner-product space → pinned Mathlib; normalized spherical moments → LatticePackingsAndPerfectForms §5.1; distinct attained inner products → §7.4's α/rel hypotheses; strength bound → §7.4; association scheme and cometric order → §§1.1,6.1; normalized Gram idempotent for s≥2 → §7.4. Its actual Lean signature elaborates, retaining finite dimension, measurable space and Borel compatibility. An additional direct probe of the split-space dimension clause also elaborated on the existing carriers; no stand-in or extra mathematical hypothesis was needed.

Overlap check: read AssociationSchemes, DelsarteTheoryOfCodesAndDesigns, DistanceRegularGraphsCodesAndPolygons and StronglyRegularGraphsAndDesigns on main and at #6810, and GraphSpectra on main and at #5447; symmetric real schemes belong to AssociationSchemes, Hamming/cometric schemes and set designs to DelsarteTheoryOfCodesAndDesigns, Q-polynomial equivalence to DistanceRegularGraphsCodesAndPolygons, strongly regular/incidence specializations to StronglyRegularGraphsAndDesigns, and graph spectra to GraphSpectra. The present complex nonsymmetric extension and Terwilliger/Leonard targets have no second owner found. LatticePackingsAndPerfectForms owns the copied spherical-design definitions; the new claim concerns the resulting scheme. No shared fully qualified declaration was found.

Source independence: 10 passages compared with 2 supplementary sources, with no non-mathematically-forced copying found in those comparisons; largest share BBIT, 54 of 54 bracketed locator citations. BBIT's text was unavailable, so its wording was not checked. Its public contents were compared: the Layer 2 run gives R02; Layers 3–7 otherwise split, reorder and combine Chapters 2, 4, 5 and 6, with §§4.2→4.3→4.4 and §§5.1→5.2→5.3 forced by the stated needs.

Research link: The classification and Askey–Wilson targets serve the association-scheme/orthogonal-polynomial correspondence and representation theory. Terwilliger–Vidunas (2004), introduction and Theorem 1.5, explicitly connect Leonard pairs with those subjects; the README's §§6.1–6.4 apply them to metric and cometric schemes. These are mathematical results, not computational procedures.

Scope: mainstream mathematics — algebraic combinatorics; the headline families are covered by Bannai–Bannai–Ito–Tanaka, *Algebraic Combinatorics* (De Gruyter, 2021), whose publisher metadata and contents were verified; Leonard classification also appears in Terwilliger, *Linear Algebra Appl.* 330 (2001), 149–203, verified on the publisher's page.

Scope evidence: the [book's publisher catalogue](https://www.degruyterbrill.com/document/doi/10.1515/9783110630251/html) identifies the authors, venue and research subject; the [2001 article's publisher record](https://www.sciencedirect.com/science/article/pii/S0024379501002427) verifies its venue. No cited manuscript or repository owner is identified as `tekpan`, and no target is presented as that contributor's unpublished result. The lowest layer uses finite relation counts, native complex matrices, spans and idempotents, with the pinned symmetric-scheme API as its comparison; it does not start above an absent foundational theory. No maintainer exception was needed.

## Not verifiable

- BBIT: all 15 requested locators in §§1.1, 1.2, 2.3, 2.4, 3.1, 3.3, 4.3, 4.4, 5.1, 5.3, 5.4, 5.5, 6.1, 7.2 and 7.4, and the claimed corrections in §§2.1,3.3,4.2,5.3; the source service could not obtain the book text, although publisher metadata and contents were readable.
- Terwilliger's cited 2001 article: the source service returned the different 2003 overview; only that overview's own statements and numbering were used.
- Bannai (1991), Terwilliger II–III (1993), Terwilliger (1987), Assmus–Mattson (1969), Delsarte–Goethals–Seidel (1977): the source service classified these six historical sources as paywalled/uncertified; their texts were not read.
- Muzichuk's 1987 thesis and Delsarte (1977): the source service found no legal text; the thesis citation also lacks its title and a locator.
- Ito–Tanabe–Terwilliger (2001), Leonard (1982): the source service encountered publisher HTTP 403; Terwilliger I (1992) and Terwilliger (1995) encountered Crossref HTTP 500 and 429 respectively.
- The finite calculations do not certify every reported numerical experiment or every proof route; in particular the BBIT-specific corrected arguments remain unchecked against their originals.

## Source issues

- **Error** in TV2004 (arXiv:math/0305356v1) at Example 1.3, printed pp. 2–3: the source says its Krawtchouk matrices give an irreducible Leonard pair without excluding p=0 or p=1; it should require p∉{0,1} when d≥1, since p=1 makes a neighboring off-diagonal entry zero; affects a stated result.

## For the human reviewers

- BBIT supplies all 54 bracketed locators in `TauCetiRoadmap/CommutativeSchemesAndTerwilligerAlgebras/README.md`; its full text was unavailable. The source-specific wording comparison and claimed corrections remain untested, despite the completed comparison with its public contents.
