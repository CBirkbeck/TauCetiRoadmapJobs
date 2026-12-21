# Review of DimensionModulesAndDefinableSubspaces (pull request #7645 at e84eda9)
**Verdict:** needs changes

**Summary.** Changes are needed because the overview reverses the inequality defining strictness, although §2.1 and the Lean definition have it correctly. There are also two small corrections, to the description and a source locator, and no format notes. The full review found no further blocking issue; the maintainers have already decided that this roadmap is in scope, and no additional human decision is requested.

## R01 (P2) — The overview's strictness condition would identify a proper subspace with the whole space.

The overview excludes the field calculus that it presents as its model. In `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md`, line 3, it says: “A calculus is strict when an object contained in another of no smaller value equals it.” Take 0 ⊂ K in the field calculus of a nonzero field: the containing object has value 1 ≥ 0, but 0 ≠ K. Replace “no smaller” by “no greater”, agreeing with §2.1, line 155, and `CalculusData.IsStrict` in `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/Suggested.lean`, lines 146–150: containment and val A′ ≤ val A imply equality.

## C01 — The pull-request description repeats the reversed strictness condition.

The description's paragraph after the generated summary calls a strict calculus one in which “an object below another of no smaller value equals it”. Replace “no smaller” by “no greater” here too, to describe the actual definition in §2.1. The rest of the description correctly identifies the addition of this roadmap and its four suppliers.

## C02 — The reductions citation names a declaration absent from the cited file.

The locator at the end of §7.2, `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md`, line 737, includes `app_pow`. LSABC26, `src/New/Foundations/RankModule/Hom.lean` at commit 6b1a33c, contains no such declaration. The other locators there already support the two stated results: `dist_app_le`, `continuous_app` and `dist_app_infComap`. Remove the unused `app_pow` locator.

## Verified sound

Here K is a nonzero field, V = 𝔽₂², L₁ and L₂ are distinct lines of V, and Z₄ = ℤ/4. Negative controls deliberately violate a stated hypothesis. The rows record computations, not proofs by testing.

| statement | instances tried | left side or constructed value | right side or required value | result; change |
|---|---|---|---|---|
| Overview strictness; R01, C01 | 0 ⊂ K | val K = 1 ≥ 0 = val 0 | equality would require 0 = K | false; reverse the adjective |
| Conventions: matrix sign | diagonal K(1,1), B=0; characteristics 2 and 3 | (1,−1)A=0; preimage=A | 0+1=1+0 | agrees |
| Conventions: second projection | same A, t=(1,0) | image=K; kernel=0 | 1+0=1+0 | agrees |
| Conventions: blocks and empty arity | two singleton blocks; no blocks | p₁i₁=1, p₂i₁=0; empty tuple unique | identity, zero; one subspace in arity 0 | agrees |
| 1.1 P0–P6, trivial calculus | zero ring; one object | all matrices=0; both values=0 | 0+0=0+0 | agrees |
| 1.1 modular law | all 16 matrices on V; all five subspaces | 400 computed image/preimage dimension sums | corresponding dim A+dim B | all equal |
| 1.1 preorder and universal properties | A=K, B=0, t=1 | relative image=K; relative preimage=0 | maps K→Y; maps X→0 | both implications agree |
| 1.1 monotonicity and hom variance | 0≤K, t=1 | hom(K,0)={0} | hom(0,K)=K | inclusion agrees |
| 1.1 wrong value | A=K², t=(1,0), val=dim² | 1+1=2 | 4+0=4 | negative control fails P6 |
| 1.1 DVR signs | A=π⁻¹O, B=πO, t=π | image plus B=O; preimage=O; 0+0 | val A+val B=1−1=0 | agrees |
| 1.2 pseudometric and value bound | L₁,L₂; constant-zero valuation | d=2; value gap=0; rescaled d=0 | 0≤2; distinct objects can have d=0 | agrees |
| 1.2 contraction | t=1, A=B′=L₁, A′=B=L₂ | 0+0=0 | 2+2=4 | strict inequality |
| 1.2 sharpness and continuity | t=1, A=K, A′=B=B′=0 | output distance sum=1 | input distance sum=1 | sharp; finite discrete continuity |
| 1.2 contraction, exhaustive | all matrices and four subspaces of V | 10,000 output distance sums | corresponding input distance sums | all ≤ |
| 1.2 completeness example | π⁻¹O, πO | d=2 | abs(−1−1)=2 | integral distances force eventual constancy |
| 1.3 existence and nonuniqueness | factors K,0; two-object calculus | product K×0; both a and b qualify | projection/inclusion conditions hold for both | uniqueness correctly withheld |
| 2.1 strictness | 0⊂K; distinct a,b with val=0 | reverse inequality 1≤0 fails; 0≤0 holds for a,b | no equality forced in field; a≠b | correct definition rejects two-object model |
| 2.1 covers and splitting | X=A=K, t=s=1, B=0 | Y=diagonal in K²; pY=K; sp−ta=0 on Y | cover of K; error lies in 0 | agrees |
| 2.2 almost-all filter | two incomparable points | only whole set is generic; empty excluded | atTop contains empty set | distinction agrees |
| 2.2 induction and directed case | ℕ, P(n): n≥2 | every tail eventually has P | generic sets are tail-containing sets | agrees |
| 2.3 compatible and null families | trivial calculus, any ring | every family is null; quotient W=0 | all points and all evaluations in W are 0 | agrees |
| 2.3 evaluation control | field representation, row 1 versus row 0 | on x=1: 1 and 0 | membership in 0: false and true | zero map is distinguishable |
| 2.4 representation headline | field calculus W=K, pts(A)=A | image and preimage dimensions 1,0 for diagonal projection | 1,0; hom test 1∉hom(K,0) | all representation clauses agree |
| 2.4 injectivity; zero ring | two-object model; strict zero-ring calculus | two objects cannot inject into one submodule; strict case one object | injectivity requires one object | strictness necessary; zero ring allowed |
| 3.1 lattice and modularity | L₁,L₂ in V | join=V, meet=0; 2+0 | 1+1 | equality; empty arity has one object |
| 3.2 product characterisation | K×0 and diagonal in K² | K×0 has required projections/inclusions; diagonal lacks (1,0) | box conditions distinguish them | agrees |
| 3.2 flattening and block hom | K×(0×K), diagonal block map (1,0) | tuples (a,0,c); image K×0 | flattened product; product of block images | agrees |
| 3.3 unit and congruence rules | Z₄, A=Z₄, B=2Z₄, t=1,t′=3 | images plus B=Z₄; both preimages=2Z₄ | t−t′ maps A into B | agrees |
| 3.3 nonunit control | Z₄, B=0, t=1, c=2 | tA has four elements; ctA has two | equality fails for nonunit 2 | unit hypothesis needed |
| 3.4 images, kernels, Galois connection | projection K²→K | image K, kernel 0×K; dimensions 1,1 | 2=1+1; image⊆0 iff K²⊆kernel: both false | agrees |
| 3.4 zero and right inverse | zero map; projection with coordinate section | image 0; projection(section y)=y | bottom; image of top=top | agrees |
| 3.4 no-bottom control | lattice O, multiplication by π | ordinary kernel={0} | {0} does not span K | absolute kernel not a lattice |
| 3.5 block image | Z₄, p=2, t=q=1, X=Y=Z₄ | (tp,q)(X⊕Y)={0,1,2,3} | tpX+qY=Z₄ | agrees |
| 3.5 block intersection | same data, 2x+y=0 | p-values={0,2} | pX∩t⁻¹(qY)={0,2} | agrees |
| 3.5 diagonal kernel | diag(2,2) on Z₄² | kernel={0,2}², four elements | ker(2)×ker(2), four elements | agrees |
| 4.1 relative values and metric | L₁,L₂ | rel=1 each way; d=2 | 1+1=2; join-minus-second=2−1=1 | agrees |
| 4.1 positivity and completeness | nested dyadic ranks (4ⁿ−1)/(3·4ⁿ) | limit rank=1/3 | all available ranks dyadic | incomplete negative control |
| 4.2 relative codimension | projection K²→K, C=K, B=0 | rel(K²,kernel)=1 | rel(K,0)=1 | equality |
| 4.2 missing hom control | t=1, X=K, C=B=0 | 1 | 0 | hypothesis necessary |
| 4.2 exchange | S=U=K, T=V=0, t=0; then t=1 | 1 in both trials | 1 for t=0; 0 for t=1 | valid equality; invalid-hypothesis counterexample |
| 4.2 exchange, exhaustive | subspaces and matrices on V satisfying the hom hypothesis | 8,125 left value sums | corresponding right value sums | all ≤ |
| 4.3 codimension headline | X={(x,y)∈V²:x−y∈L₁}, 2≺1 | eight vectors, dimension 3; rel(X,0)=3 | rel(V,0)+rel(L₁,0)=2+1=3 | equality |
| 4.3 order and empty set | same X, empty relation; empty index set | 3; then rel(X,Y)=0 | bound 4; then empty sum 0 | agrees |
| 4.3 cyclic control | two mutually preceding identical constraints on K | rel(K,0)=1 | sum of two rel(0,0)=0 | well-foundedness necessary |
| 4.4 product bounds | K×K versus 0×0 | rel=2, d=2 | sum=1+1=2; two times max=2 | sharp |
| 4.5 meets of preimages | coordinate projections on K², B₁=B₂=0 | meet=0; rel(K²,0)=2 | 1+1=2 | equality |
| 4.5 empty meet | no constraints | rel(A,top)=0 | empty sum=0 | agrees |
| 4.6 mass and products | unnormalised K²; two arity-one factors | mass 2; top of arity two has value 4 | 2·2=4 | agrees |
| 4.6 relative rank-nullity | K²→K, projection; additive value shift +5 | relative ranks image=1, kernel=1; shifted bottom/top=5,7 | 2=1+1; relative top rank=2 | shifts cancel |
| 4.6 stacked map and surjective preimage | k=(1,0), p=(0,1); target B=0 | dim p(ker k)=1; dim t⁻¹0=1 | rank[k;p]−rank k=2−1; (2−1)·1+0=1 | agrees |
| 5.1 system of points | trivial calculus; field representation | D={0}; field D closed under sums/images/preimages | zero included; bottom=0, top=W^ι | agrees |
| 5.2 measured bridge | K with val=dim, then dim+5 | rel(K,0)=1; bottom/top values 5,6 | same relative size 1; mass 1 | agrees |
| 5.2 completeness and strictness | normalised field; dyadic direct limit | distances multiples of 1/n; dyadic limit rank=1/3 absent | complete field; incomplete dyadic system | equivalence distinguishes them |
| 5.3 reverse bridge | all Z₄-submodules, unnormalised length | ranks 0,1,2; mass 2 | top rank in arity n=2n | strict calculus; complete discrete metric |
| 5.3 finite-mass and strictness controls | zero relative size on nonzero system; infinite length | distinct objects have distance 0; length=∞ | strictness fails; real rank cannot equal ∞ | hypotheses exclude both |
| 6.1 dimension normalisation | normalised K²; Z₄ | rank top=1; ranks 0,1/2,1 | R3 bottom=0; R4 top=1 | agrees |
| 6.1 zero module and arity shifts | W=0; val₂=dim+1 | mass=0; arity-two bottom=1, top=3 | required mass=1; bottom=0, top=2 | excluded |
| 6.1 Sylvester comparison | identity, zero, diag(1,0) over 𝔽₂ and 𝔽₃ | ranks 2,0,1 | block additivity 1+0=1 | agrees with Li21 Definition 2.2 |
| 6.2(a) dimension-module headline | normalised K² | line rank=1/2; top rank=1 | ENNReal relative values 1/2,1; mass=1 | agrees |
| 6.2(b) positive-mass headline | length system of Z₄, m=2 | 0/2=0, 1/2, 2/2=1 | dimension ranks 0,1/2,1 | agrees; m=0 excluded |
| 6.2(c) rank-preserving comparison | Z₄ system, unnormalised rank | ranks of 0,2Z₄,Z₄: 0,1,2 | transported points ranks: 0,1,2 | rank comparison agrees |
| 6.2 complete lattice consequences | two distinct lines in V | join V has rank 2; projection image rank 1 | join of projected lines has rank 1 | join preservation agrees |
| 7.1 laxness and converse | reduction mod π; orthogonal complement | integral matrices preserve reduction; 0⊥=K, K⊥=0 | identity cannot map K into 0 | reduction lax; complement not lax |
| 7.1 products | reduction of K×0 | k×0 | r(K)×r(0)=k×0 | equality |
| 7.2 defect equality; C02 target | A=K, t=π, B=0, reduction mod π | distance between 0 and k=1 | distance between k and 0=1 | equality |
| 7.2 contraction | lines K(1,0), K(1,π) | reduced lines coincide; distance 0 | original distance 2 | strict contraction |
| 7.3 exactness and isometry | normalised doubling; lattice scaling by π | top value 2/2=1; lattice values decrease by arity | original top 1; value differences unchanged | agrees |
| 7.3 injectivity versus surjectivity | doubling from 𝔽₂ to 𝔽₂² | images: 0 and V, two subspaces | target has five subspaces | injective, not surjective |
| 7.3 moving bottom and composition | A↦A×K, then add another K | bottom image dimension 1, then 2 | value shifts +1, then +2 | exact; bottom preservation not automatic |
| 7.4 masses and endpoints | A↦A×K; equal-mass doubling | masses 1≤2; moved bottom 0×K | equal-mass doubling fixes 0 and top | agrees |
| 7.4 morphism comparison | equal-mass reduction mod π; identity | reduction's kernel defect 1; identity defect 0 | lax permits 1; exact requires 0 | distinguishes the two morphism notions |
| 8.1 formula and scalar change | k=(1,1), p=(1,0) | determinant −1; in characteristic 2, determinant 1 | unit in every nonzero field | surjective |
| 8.1 degenerate formula | one zero equation; zero coefficient ring | image equation row={0} | nonzero target not covered; zero-ring target singleton | exclusion and exception agree |
| 8.1 formula operations | box formulas, t=1 | intersection stack [[1,1],[1,0]], determinant −1 | relative-image output (1,1), surjective | both remain formulas |
| 8.2 formula value and rank | L₁,L₂ as labels; k=(1,1), p=(1,0) | value=0; stacked-image dimension 2 | 2−dim(L₁+L₂)=2−2=0 | agrees; normalised values also 0 |
| 8.2 coincident labels | both labels L₁ | value=L₁, dimension 1 | 2−1=1 | agrees |
| 8.2 box, relabelling, empty output | labels K,0; exchange labels; no free variables | K×0; 0×K; unique empty tuple | corresponding boxes; unique arity-zero subspace | agrees |
| 8.3 definability | 𝔽₂ field calculus; K² with no generators | all five subspaces in arity two; only 0,K² in arity one | three lines of K² excluded in latter | distinguishes ambient and definable families |
| 8.3 finite-length example | Z₄; multiplication by 2 | ker(2)=2Z₄ | all three arity-one submodules generated | agrees |
| 8.4 value transport | A↦A×𝔽₂; two zero labels in intersection formula | intersection of image labels=0×𝔽₂ | image of original value=0×𝔽₂ | equality |
| 8.4 definability control | same map, no generators in target K² | moved bottom is a line | generated arity-one family={0,K²} | endpoint hypothesis necessary |
| 8.5 denominator-clearing headline | ℤ→ℚ, line ℚ(1,1/2) | ℚ(1,1/2)=ℚ(2,1) | p=[[2,1,0],[1,0,1]], labels top,bottom,bottom | formula value is that line |
| 8.5 surjectivity and denominators | preceding integral p; common denominator 2 | last two columns give I₂; 2 is a unit in ℚ | surjective over ℤ; scaling preserves value | agrees |
| 8.5 non-localisation and zero controls | ℚ→ℚ(√2); localisation with 0 inverted | rational formulas give rational lines, not slope √2; zero module only | √2 not rational; trivial formula value=0 | hypotheses and degenerate case agree |

- Source sample: all 15 requested sections checked; the 14 source-backed sections against the named LSABC26 declarations, and §5.2 against its explicit derivation and ContinuousRankLatticesAndFiltrations §10.1; no unverified-locator flags were present.
- Source coverage: all 11 cited LSABC26 files were legally obtained from the repository owner's recorded commit; Li21 Definition 2.2, printed p. 4, was checked in arXiv v2; §7.2's unused locator is C02.
- Pinned library comparisons: opened submodule map/comap laws (`Mathlib/Algebra/Module/Submodule/Map.lean`:217,225,244), matrix right inverses (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`:329), finite denominators (`Mathlib/RingTheory/Localization/Integer.lean`:105), product distance (`Mathlib/Topology/MetricSpace/Pseudo/Pi.lean`:124), and lattice rank (`TauCeti/Order/HarderNarasimhan/Basic.lean`:88); none supplies a headline theorem.
- Cross-roadmap audit: 24 individual external Needs citations and nine additional Check citations resolved below; scope-only pointers and all supplier contracts also read at main or their declared open heads.
- Finite enumeration: 400 modular identities, 10,000 contractions, 8,125 exchanges and 1,205 one-constraint codimension bounds passed on all subspaces and matrices of 𝔽₂².
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks; three added files belong to this folder, no outside-folder diff, no inherited units removed, no fingerprint change to classify, and `core = true` is present.
- Lean: direct elaboration passed with only five expected `sorry` warnings; all 24 explicit `#check @name` signatures were compared with the README, with no lost hypothesis; three downstream application probes also elaborated without extra hypotheses.
- Padding: none of the five sorried theorems closed with `simp`, `rfl` or `infer_instance`; object searches found no pinned lemma closing a headline in one `exact` step. No sorry'd data, option override or foreign-roadmap import occurs.

The sampled LSABC26 locators were checked in `src/New/Foundations/RankModule/`: §1.2 against `Premodule.lean` (`dist_def`, `dist_mapSup_add_dist_infComap_le`); §§2.1–2.2 and 2.4 against `Points.lean` (`Cover`, `exists_cover_directSum`, `exists_cover_sub_mem`, `Filter.generic`, `eventually_of_extend`, `points_injective`, the hom/image/preimage statements); §3.2 against `Operations.lean` (`mem_pi`) and `Products.lean`; §3.5 against `Products.lean`'s three block identities; §§4.1–4.4 against `Continuity.lean` and `Dimension.lean`; §4.5 against `Dimension.lean` (`relVal_iInf_comap_le`); §7.4 against `Dimension.lean` and `Hom.lean`; §§8.3 and 8.5 against `Definable.lean` (`IsDefinableFrom`, `PPFormula.exists_eval_eq`). The README expressly identifies the well-founded, unnormalised and arbitrary-localisation extensions; their supplied derivations retain the hypotheses needed by the source proofs. These are Lean declaration locators, not printed-page locators.

In the following table, `C` means ContinuousRankLatticesAndFiltrations (#6941), `CIII` means ContinuousRankLatticesAndFiltrationsPartIII (#7443), `R` means RealisationOfMatrixRankFunctionals (#7014), and `L` means LatticeSystemsWithRealScalingAndPlaces (#7030). File references mean `TauCetiRoadmap/<full roadmap name>/README.md` at that pull request's head. These abbreviations are confined to this report.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, line 104 | yes | relative-rank identities and inequalities |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes, line 143 | yes | rank distance and contraction |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes, line 223 | yes | positivity, metric separation |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | yes, line 303 | yes | completeness criterion |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, line 42 | yes | real-valued lattices |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes, line 99 | yes | bounded directed joins |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, line 104 | yes | relative-rank formula |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, line 104 | yes | triangle inequality |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes, line 738 | yes | native submodule systems |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes, line 758 | yes | products and powers |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes, line 833 | yes | four measured-system axioms; strictness/completeness |
| 5.3 | ContinuousRankLatticesAndFiltrations §9.1 | yes, line 738 | yes | closure of distinguished submodules |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes, line 833 | yes | finite real ranks and relative sizes |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes, line 880 | yes | rank–nullity and mass |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes, line 99 | yes | complete lattice structure |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | yes, line 779 | yes | morphisms on distinguished subspaces |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes, line 833 | yes | finite-mass system definition |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes, line 880 | yes | normalisation by positive finite mass |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes, line 908 | yes | continuous rank lattices; joins/meets |
| 6.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes, line 1090 | yes | rank-preserving comparison |
| 7.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes, line 779 | yes | operation-preserving system morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes, line 1090 | yes | rank-preserving morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4(a) | yes, line 1154 | yes | lax morphisms, endpoints and rank |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes, line 799 | yes | generated systems and normal form |
| 2.1 Check | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes, line 270 | yes | matrix closure of lattice systems |
| 2.1 Check | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes, line 300 | yes | strict index and all real shifts |
| 2.1 Check | ContinuousRankLatticesAndFiltrations §10.1 | yes, line 833 | yes | modular relative-size axiom |
| 6.1 Check | RealisationOfMatrixRankFunctionals §6.3 | yes, line 552 | yes | column-span rank functional |
| 6.1 Check | RealisationOfMatrixRankFunctionals §6.4(a) | yes, line 576 | yes | one-label Sylvester ranks |
| 6.2 Check | ContinuousRankLatticesAndFiltrations §12.1 | yes, line 1090 | yes | normalised finite-dimensional systems |
| 6.2 Check | ContinuousRankLatticesAndFiltrations §10.3 | yes, line 908 | yes | finite-length module systems |
| 8.2 Check | RealisationOfMatrixRankFunctionals §2.1 | yes, line 144 | yes | lattice words |
| 8.2 Check | RealisationOfMatrixRankFunctionals §2.3 | yes, line 204 | yes | normal forms with right-invertible stacked matrix |

The remaining ownership pointers resolve: C §§11.6 and 12.3 concern completion and subquotients of systems with an ambient module; CIII §6.1 concerns valuation-preserving lattice maps; L Layer 12 concerns places. On main, `TauCetiRoadmap/Equipments/README.md`:648,781 treats restriction/extension and relations, and `TauCetiRoadmap/VonNeumannAlgebras/README.md`:1955 treats Hilbert-module dimension. LogicAndDefinabilityInNumberTheory and the completed AlgebraicCodingTheory have the different objects described in the scope paragraph. None supplies the abstract calculus or its points construction. C's four simple definitions used in `Suggested.lean` have identical bodies and distinct fully qualified names.

Dependency check output:

```text
depcheck: 62 roadmaps, 224 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: representation §2.4; codimension count §4.3; dimension-module/finite-mass equivalence §6.2(a–c); denominator clearing §8.5. Five theorem declarations state the statable clauses. The module docstring explicitly excludes only §6.2(c)'s comparison with the constructed module of points; that carrier is absent at the pins and is not a simple definition. No replacement theorem is used for it.

Downstream use: representation, from the overview and §2.4, five clauses: strict calculus → §§1.1 and 2.1; points carrier → §2.3; injectivity → §2.4(c); matrix hom criterion → §2.4(b); preservation of both operations → §2.4(d–e). The existence signature and a consumer extracting injectivity elaborate with the stated universe `max u w 1`.

Downstream use: dimension modules and finite-mass systems, from the overview and §6.2, six clauses: normalised complete calculus → §6.1; system of points → §5.1; measured finite mass → §5.2 and C §10.1; positive-mass normalisation → §5.3 and §6.2(b); rank-preserving comparison → §6.2(c) and C §§9.3,12.1; complete rank lattices → C §§1.3,10.3. The normalisation consumer elaborates with the stated positive-mass hypothesis; finiteness is carried by `IsFiniteMassSystem`.

Downstream use: denominator clearing, from the overview and §8.5, six clauses: arbitrary localisation → Mathlib `IsLocalization`; strict calculus and endpoints → §§2.1,3.4; generators and closure → §8.3; finite labelled matrices with stacked surjectivity → §8.1; formula value → §8.2; integral presentation of each definable value → §8.5, using finite common denominators and invertibility of localised denominators. A consumer of the full signature elaborates, including zero-ring localisations; no domain or fraction-field assumption is added.

Overlap check: read DimensionModulesAndDefinableSubspacesPartII (#7646), LatticeSystemsAtAPlaceAndIntegralStructures (#7650), LogVolumesOfLabelledMatricesAndTheirModelsPartII (#7647), ContinuousRankLatticesAndFiltrationsPartIII (#7443), and ContinuousRankLatticesAndFiltrationsPartIV (#7652), the union of the three closest-roadmap lists. Calculi, points and labelled formulas belong here and are consumed by the first three; relative-rank metric theory belongs to Part III; filtration extensions belong to Part IV. The base ContinuousRankLatticesAndFiltrations owns submodule systems, and RealisationOfMatrixRankFunctionals owns lattice-word normal forms. No second ownership, dropped cited id, conflicting revision, or second copy on main was found. Object searches also covered the supplied open heads and board packages.

Source independence: 21 passages compared with two sources, including the seeded source-backed sections, five additional prose passages, a Lean definition and Li21's comparison; no non-forced shared wording or copied example list was found. LSABC26 has the largest share, 28 of 29 source-citation groups. Its file organisation was compared: the roadmap combines Defs/Operations/Products, separates the metric and finite-mass bridge, and places the bridge before maps and formulas. Needs §§2.4→3.1–3.5, §§4.6→5.2→6.2, and §§3.5,4.6→8.2 force these mathematical stages; it does not reproduce the source's file sequence.

Research link: LSABC26's Premodule and Hom introductions place these constructions in the Gaussian and log-volume models used in its arithmetic proofs. Hanfeng Li (2021), introduction and Definition 2.2, connects the Sylvester-rank comparison to operator algebras and L²-invariants. The four headline constructions themselves are carried by LSABC26, not asserted to occur in Li21.

Scope: in scope by a maintainers' decision — the explicit decision admitting this roadmap settles its use of unrefereed LSABC26. Its targets are algebra, starting from native matrices and submodules. Source authors/owners Sernau, Alpöge and Li do not match contributor CBirkbeck. Li's comparator is published in J. Lond. Math. Soc. (2) 103 (2021), 222–249, verified from its [arXiv publication record](https://arxiv.org/abs/1901.07158); it does not carry the headlines.

## Not verifiable

- Remote LeanSearch lookups returned HTTP 500/502; pinned-source object searches and direct comparisons were used instead. No cited source text needed for the sample was unavailable.

The previous review stopped at scope and supplied no mathematical findings to carry forward. The express scope decision permits this full review.

## Source issues

- none

## For the human reviewers

- none
