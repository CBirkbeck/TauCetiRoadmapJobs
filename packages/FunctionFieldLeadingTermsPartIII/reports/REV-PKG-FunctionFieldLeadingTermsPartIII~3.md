<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8160303623 -->
Review (codex) of 78fcc6d

Verdict: needs_changes

**Source independence:** 16 comparison units across 3 readable sources; no copied prose or reused material found. Largest share OAI26lib, 12 of 13 explicit source-locator blocks in Layers 1–3. Its module arrangement and OAI26TCD's section structure were compared: the roadmap's dependency-driven layers are independent. KT03 was not read because its manifest entry is settled as uncertified.

**Research link:** The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1,13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The unsigned references still omit a required supplier from the section dependency check.

   The prerequisite graph still fails to expose the deep-tail theorem needed by the torus assembly. In `packages/FunctionFieldLeadingTermsPartIII/README.md`, the convention at lines 83–87 explicitly writes three suppliers' section ids “with no sign”. Consequently 3.10's Needs line, lines 1032–1035, contains `CrystalsAndSyntomicWindowsPartVII 1.1` and `CrystalsAndSyntomicWindowsPartVII 3.7`; 3.12 repeats the latter at line 1099. These are substantive prerequisites: `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVII/README.md`, §1.1(h), lines 364–372, defines the deep condition, and §3.7(e), lines 1175–1193, provides a constant valid for every positive level and every sufficiently deep window. Both exist at content PR 9849, head `55cb24f`. The package uses that quantifier order to choose H and then all sufficiently large m.

   Put `§` before each individually repeated section id, or combine ids under `§§`, for FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII and AbelianDualityAndLiftingPartII throughout Needs and Dependencies, and make the convention describe that form. For example, 3.10 needs `CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7`. The controlled check below changes only Part VII's signs: the original check never reads Part VII, whereas the signed version reads PR 9849 and still returns zero findings. This demonstrates a lost supplier resolution, not a missing mathematical statement. The repair's earlier concern about board-only suppliers does not justify hiding their edges; retain the exact citations and record any visibility limitation. The other two supplier texts were also read and resolved in the table below.

**Summary.** The package needs one further supplier-citation repair: three suppliers still use unsigned references, and a controlled check shows that these omit a real prerequisite from section scheduling. The sampled mathematics, source locators, supplier addition and two Lean headline statements withstand the review; Lean elaborates with only its two expected `sorry` warnings. There is one P2 finding, one small correction and no format notes.

## C01 — The finite trace formula's prerequisite should name the supplied section.

In 2.6's Needs line, `packages/FunctionFieldLeadingTermsPartIII/README.md`, lines 656–658, the prerequisite remains “PadicDifferentialEquationsAndRigidCohomology Layer RD.6” with a description. The route and contract already name §RD.6.100, supplied by `packages/FunctionFieldLeadingTermsPartIII/additions/dwork-trace-laurent-windows.md`. Replace the layer citation by that section citation. Its one-variable case, using inverse units and the transposed inverted Laurent matrix, gives exactly 2.6(a). An unapplied addition's visibility to the checker does not change which theorem is needed.

## Previous findings and repairs

These passages were checked first, then the changed citation patterns were searched throughout the package. The earlier review's F01 is the supplier-edge finding, not the older ownership finding with the same number.

| earlier remark | repaired passage and evidence | status |
|---|---|---|
| F01, indirect Needs pointers | 1.2 now says “FunctionFieldLeadingTerms §5.16” at line 347, and 2.4–2.8 and 3.9 likewise have direct signed citations. The old pointers are gone. However, the replacement convention says “with no sign” for three suppliers, and 3.10/3.12 use it. The control above demonstrates the remaining omitted supplier. | partly repaired; R01 |
| C01, whole RD.6 layer | 2.6 still cites “Layer RD.6” in Needs; its route, Dependencies and contract continue to identify “§RD.6.100”. The repair disputes the small correction on checker-visibility grounds; the addition's precise statement remains readable. | not repaired; C01 |

The earlier ownership repairs remain intact: 3.10 names the family “in the sense of FunctionFieldLeadingTerms §1.27, clause (a)” and IsL as “the predicate of FunctionFieldLeadingTerms §1.26(a)”. Those current supplier sections contain the family and general trace-sum predicate. No duplicate family or L-fraction construction was reintroduced. The ModuleCat relative-coordinate correction and the separation of finite-window proofs from nuclear-operator comparisons also remain intact. No maintainer notes were supplied.

## Verified sound

The review covers all eleven sampled targets, all four headlines, the supplier addition, both Lean theorems and their two definitions, metadata and all four source records. Every section and Check was read. The preceding round's unchanged numerical rows are retained as permitted; the sampled source declarations, changed dependency passages and current supplier statements were reopened. Fresh computations independently reproduce the noncommuting matrix trace, the all-prime product formula, the elliptic-curve count, the scalar horizon and the depth cancellation below. No package input was edited.

The roadmap extends the earlier Parts and is not a second copy of a roadmap on main. It retains the characteristic prime, arbitrary commutative coefficient rings in the finite trace theorem, empty matrix indices, and torsion groups not assumed finite in the readout theorem. Its proof expansions are mathematics, not executable algorithms. The Lean definitions have real bodies; there is no `set_option`, admitted data, free predicate substituting for a missing construction, or machine path in the reviewed inputs. `metadata.toml` correctly sets `topic = "math.NT"` and `core = true`.

### Source sample

The readable sources are the manifest's cached author-repository version of OAI26lib at `25d68c071b4859f800ddbe07a3d51f37830104d2`, OAI26TCD of December 19, 2026, and the open Dwork article. The following code locators are relative to OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, except where another path is written. These are declarations, not alleged printed page numbers. No additional source was needed. KT03 remains settled as uncertified.

| sampled target | source text opened | hypotheses, conclusion and status checked |
|---|---|---|
| 1.1 Probes and Bocksteins | `LeadingCoefficient/Probe.lean`: `Probes`, `Probes.length`, `length_reduction` (lines 27–31, 63–73, 126–130); `ProbeLES.lean`: `kill`, `β`, `probes`, `reduction`; `Shear.lean`: `compare`; `NumberTheory/Transcendence/Geo/Cx/Cart.lean`: `fiber.Triple.left`, `fiber.Triple.right`, `fiber.Triple.seq`, `fiber.triple` (lines 548, 549, 562, 575) | Prime, positive level, both kernel inclusions, strict numerical inequalities and the Bockstein sign are retained. The fibre triple uses all three maps of the distinguished triangle. T1/T2 qualifications match the distinction between source statements and the native-category route. |
| 1.2 Scores | `LeadingCoefficient/Score.lean`: `Profile`, `net`, `runCx`, `Score` (lines 23–36); `ScoreFiber.lean`: `run_shift`, `tame_score` (lines 50–53, 103–106) | Profiles require every cohomology group finite; the range is `0 < k ≤ m²`. The shift asserts a set bijection, not an unwarranted splitting as groups. Tameness and passing the test remain hypotheses. |
| 1.3 Layers and bases | `LeadingCoefficient/Layer.lean`: `stabilize` (lines 30–39); `Bases.lean`: `tor`, `len_layer_tor`, `rawDet`, `deep_basis` (lines 33–36, 167, 175–183) | Surjectivity onto S, finiteness of Q and the layer of T, the disjunction and strict `c+t<m` are present. The deep-basis theorem retains torsion-freeness, injectivity and the nonzero determinant. |
| 2.4 Precision and Gauss bounds | `DworkTrace/Val.lean`: `Prec`; `Poly.lean`: `Bound`, `integrate` (lines 23, 96–100); `Weighted.lean`: `char_bound`, `weighted_inv` (lines 34–37, 55–61) | Zero has every precision. The coefficient bound is `n+j`, not the opposite radius. The weighted characteristic bound needs nonpositive weights; the inverse estimate keeps its entry cap and nonzero determinant. |
| 2.5 Windows and Fredholm polynomials | `DworkTrace/Matrix.lean`: `Coefs`, `winMat`, `hor`; `Window.lean`: `Dagger`, `fro`, `floorCost`, `fred`, `fred_bound`, `Columns`, `weight`, `hor_cost` (lines 30–33, 81, 97–110, 127–134) | Entry `a−pb`, strict open window, cost `−4·#I·(8b−1)`, column relation and both hypotheses on the evaluated Fredholm polynomial match. Dwo62 §2, printed pp. 19–20, defines characteristic series by finite monomial truncations; it is cited only as background, not as the finite identity's proof. |
| 2.6 Finite trace formula and matching | `DworkTrace/Affine.lean`: `trace_formula` (lines 161–172); `Teich.lean`: `TeichMoment` and `match_teich` (lines 151–158); `Compare.lean`: `Match`, `cross` (lines 24–26, 59–64) | The finite formula allows any commutative rings, all integral exponents in the power sums, and an ascending ordered matrix product. Matching requires `c·n<M`; the cross estimate has loss `⌊n/3⌋`. The addition supplies the independent cyclic-sequence proof. |
| 2.7 Squares and window scores | `DworkTrace/Square.lean`: `LangSES`, `profile_square` (lines 88–90, 141–152); `WinScore.lean`: `Horizon`, `win_score` (lines 81–89) | Arithmetic versus geometric Frobenius, the two Lang rows, the square's degree shift, both inverse-cost bounds and horizon equality are present. |
| 2.8 Horizon and determinant theorem at p | `DworkTrace/Horizon.lean`: horizon statement (lines 120–125); `Determinants.lean`: `dwork` (lines 42–49) | Quantifiers are eventually H, then eventually m depending on H, then every frame with the indicated comparisons. Weight is `(2Hm²−1)g`; neither a fixed m nor only one comparison level suffices. |
| 3.9 Single levels and readout | `LeadingCoefficient/Level.lean` (lines 170–198); `ReadScore.lean`: `Readout`, `readScore` (lines 82–103); `BirchSwinnertonDyer.lean`: `single_prime`, `conclude` (lines 28–31, 61–69) | Exact sequences, finite generation, splitting, nonzero regulator determinant, numerical thresholds, positivity of a,d,ν, torsion of S and one finite primary part match. No prime is omitted from `conclude`. |
| 3.10 Torus input | `LeadingCoefficient/KatoTrihan.lean`: instance of `GmKT` (lines 89–133); `LFunctions/KT.lean`: `Family.leading`, `Family.KT`, `GmKT` (lines 25–38); assembly `GmKT.functionBSD` | The instance has the twelve class arguments named in the README. The conclusion and order of quantifiers in `Family.KT` match: a family, one finite primary part, both finite-generation hypotheses, every height and positive regulator. The source does not directly identify this with the classical Euler product. |
| 3.12 Supplier-theorem forms | Same `KatoTrihan.lean` instance and `BirchSwinnertonDyer.lean: conclude`, together with the suppliers resolved below | This is an added derivation, not a claim of a new named source theorem. Replacing a by its absolute value preserves every valuation; the ten discharged classes are specified individually. The trace identity and sign class remain explicit, and the qualifications on supplier proof status remain. |

The provenance locators were also reopened: OAI26TCD §1.1, printed p. 2 (lines 50–51), attributes the conditional theorem to Kato–Trihan; §13.2, printed p. 63 (lines 3134–3144), and §13.4, printed pp. 69–70 (lines 3447–3469), discuss a different leading-coefficient route. The README distinguishes this prose manuscript from the formal library. Dwo62's characteristic-series construction is at extraction lines 602–615, spanning printed pp. 19–20.

### Adversarial computations

Here `len` means the prime-primary length, and `win M` is the strict integer window. Negative controls intentionally violate a stated hypothesis. “None” in the last column means no mathematical repair is needed, not that only elaboration was checked.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions; 1.1 fibre sign | ℤ in degree zero; multiplication by n | Relative differential is `(0,nx)`; `H¹(ℤ ⫽ n)=ℤ/n`; connecting class of 1 is `−1`. The opposite relative convention gives `+1`. | Native-module correction preserves the chosen sign. | none |
| 1.1 probe length | ℓ=2 or 3, m=5,t=1; G cyclic of order ℓ⁶, A=E of order ℓ⁵, ι multiplication by ℓ, β multiplication by ℓ, κ=ev=id | `len G=6`, `len A+len ker β=5+1=6`; replacing β by identity gives `5`, and fails the probe kernel condition. | Nontrivial positive and negative controls. | none |
| 1.1 threshold and Kummer level | Reduction at m=2 with G of order ℓ³; ℤ in degree zero at levels m and 2m | At the excluded boundary the putative equality is `3≠2`; level m has `H¹=ℤ/ℓ^m`, β=0, and level 2m reduces with kernel of order ℓ^m. | Strictness and level doubling have content. | none |
| 1.1 shear | One scalar Φ=1, twist z=1+n | Twists differ by `−n`; the shear subtracts Φy and its inverse adds Φy. Using the opposite shear yields `1−n`, not `1+n`. | Cup/Bockstein convention consistent. | none |
| 1.2 score | Arithmetic complex 0, geometric ℤ in degree zero, Φ=id, m=3 | Run cohomology lengths in degrees 1,2,3 are `min(3,k),min(3,k),0`; at k=9 the net is 3 and `3=3+0`; at k=1 the net is 1. | The definition really tests the terminal level m². | none |
| 1.3 stabilization | Q=0, T=S=ℤ/ℓ^a, m>a, t=a; also Prüfer ℓ-group | Finite case: `len T[ℓ^m]=a=0+a`, killed by ℓ^a. Prüfer case: layer length m, so `m≤t` conflicts with `t<m`; the finite-primary alternative is false. | Infinite group does not satisfy the conclusion's antecedent. | none |
| 1.3 torsion layer and deep basis | X=ℤ⊕ℤ/12; primes 2,3; B=ℓℤ⊂ℤ with h(x,y)=xy | Torsion layer lengths `2` and `1`; deep-basis index ℓ gives `δ=1`, determinants `1,ℓ`, valuations `0,1`. Empty bases give determinant 1 and δ=0. | Both primes, torsion and rank zero agree. | none |
| 2.4 precision and Gauss bound | 0; P=4(X−1) at p=2 | 0 has all precisions although the total rational valuation of 0 is 0. P has best coefficient bound `min(2,2−1)=1`; `P(1)=0` has every precision. | Zero branch is essential; a value bound is not a converse coefficient bound. | none |
| 2.4 integration | R=1−p⁵X, d=2,C=0, x=1 | `gh_j=−p^(5j)` has valuation `5j≥6−j`; numerator minus denominator has valuation `5≥2`. For `1−pX`, valuation 1 fails the conclusion and its j=1 hypothesis `1≥5` is false. | Loss and hypotheses consistent. | none |
| 2.4 weighted bounds | One-by-one A=0 with forbidden w=1; A=p² with inverse cost | `det(1−XA)=1` has best bound 0, not 1. A=p² has cost 2; cost 1 would require integral inverse multiplier p⁻¹. Empty determinant is 1. | Weight sign and determinant inequality exclude false cases. | none |
| 2.5 window and Fredholm | p=2,V=T,M=2 | Window `−1,0,1`; nonzero entries at `(-1,-1),(1,0)`; determinant polynomials `1−X` and `1−X/2`. Their bounds are −1 and −2, both ≥ floorCost(I,2)=−60. | Orientation and generous uniform bound agree. | none |
| 2.5 columns and empty window | P=id,V=diag(1,p),u=p⁻¹ | Exponents e=(1,0) give columns `p⁻¹·1·p=1`, `p⁻¹·p·1=1`; weight for M≥1 is `2M−1`, and weight at M=0 is 0. | No negative cardinality is used at M=0. | none |
| 2.6 finite trace headline | q=2,d=2,V=T,M=2; roots 1,ω,ω² | `tr(A²)=1`; products are `t³=1`, sum 3, and `(4−1)·1=3`. Empty I gives 0 on both sides; the zero ring also gives 0=0. | No field or invertibility of qᵈ−1 is required. | none |
| 2.6 matrix-valued trace | Over 𝔽₂₉, q=2,d=3,M=2; coefficients C₋₁=((1,2),(0,1)), C₀=((2,0),(3,1)), C₁=((0,1),(1,3)) | Seventh roots are `1,7,16,20,23,24,25`; `tr(A³)=18`, ordered-product trace sum 10, and `7·18=10 mod 29`. | Non-scalar matrix instance agrees. | none |
| 2.6 moments and cross sign | V=1, L=(1−X/p)/(1−X); M≥1 and M=0 | `gh_d=1−p^(−d)`; `pᵈ gh_d=pᵈ−1`. Matching error is 0 for M≥1; at M=0 it is `1−pᵈ`, valuation 0. The coefficient of g in the expanded cross identity is `pᵈ−p^(2d)`; p=3,d=2 gives −72 of valuation 2. | Strict window and negative characteristic ghost sign agree. | none |
| 2.7 square | Scalar square A=p,C=1,u=p,v=id modulo p² | `H⁰` has length 1, `H²` length 0; net `1−0=1=v(p)−v(1)`. Empty slots have every length 0. | Correct determinant subtraction order. | none |
| 2.7 twisted Lang | Arithmetic Frobenius eigenvector α with a(α)=zα | Geometric Frobenius sends α to z⁻¹α; multiplication by α conjugates `1−zφ` to `1−φ`, not to `1−z⁻¹φ`. | Supplier and target use inverse conventions consistently. | none |
| 2.8 horizon identity | Scalar P=V=1,e=1,z=1+p^m,M≥2; L=(1−X/p)/(1−X) | `det A=(p−z)p^(2M−2)`, `det B=1−z`, so `v det A−v det B=2M−2−m`. The claimed horizon is `(−1−m)+(2M−1)`, the same value. For p=2,m=8,M=2, the determinant valuations are 2 and 8, and both horizon expressions are −6. | Tests determinant/weight identity, not an assertion of the eventual theorem at m=8. | none |
| 2.8 eventual theorem | Zero-size matrices, g=0,L=1; nonzero-size window weight | Zero case: all traces 0, determinants 1, valuation 0, score 0. General size: two copies with exponents (1,0) give sum e=g and weight `(2Hm²−1)g`. | Rank zero and the coefficient of the horizon agree; quantifiers remain eventual. | none |
| 3.9 single-level formula | X=Y=B=ℤ,h(x,y)=xy,Q=T=S=0; layer ℤ/ℓ^13, β=id; c=0,t=1,r=1 | Pairing determinant 1, regulator valuation 0; layer length 13, all torsion lengths 0. Removing mr gives `13−13=0=0−0+0`; `12<13`, `c+t<m`. | Nonzero free-rank control for the length subtraction. | none |
| 3.9 readout quantifiers | m=1,2; m=625,r=1,t=50 with x=y=reg=0 | Small levels admit no t. At m=625, `12t=600<625`, `sqrt m=25≤50`, `25r≤50`. | Individual small-level vacuity does not make the eventual readout hypothesis vacuous. | none |
| 3.9 all-prime headline | X=ℤ⊕ℤ/2,Y=ℤ/3,S=ℤ/12,d=5,ν=7,a=70,R=r=1 | Formula `5·12·7/(2·3)=70`. At primes 2,3,5,7,11, respectively, both `u` and `len Sℓ−x+reg` are `1,1,1,0,0`. | A nontrivial rational-product instance satisfies all prime readouts. | none |
| 3.9 infinite torsion controls | S=direct sum over primes of ℤ/ℓ; S=ℚ/ℤ | First group has primary length 1 at infinitely many primes, unlike any nonzero rational's valuation support. Second has no finite primary part. | Neither falsely yields a finite group from the headline. | none |
| 3.10 family and normalization | Constant E: y²=x³−x over 𝔽₃; zero family | `#E(𝔽₃)=4`, volume `3(4/3)²=16/3`, lead `(16/3)/16=1/3`. Zero family: all groups 0, group orders 1, empty regulator 1, volume 1, lead 1. | Repaired family citation and all denominators agree. | none |
| 3.10 trace-sum ownership | p=2,E: y²+xy=x³+x²+1; degree 2 points of torus | `#E(𝔽₂)=2`, arithmetic trace 1, geometric trace 1/2; first ghost `−1/2−(−1)=1/2`. Torus has 3 𝔽₄-morphisms but only 2 closed points of degree dividing 2. | Correct supplier predicate sums morphisms, not unweighted closed points. | none |
| 3.10 cancellation; 3.12 absolute value | H=2,m=3,g=1; v(a)=2,v(vol)=−1,len tor Y=1,R=r=1; also a=±1/3 | Weight 35; score 40; len Q=34; `40+1−34−3=4=2−(−1)+1`. Away from p, the same calculation is `5+1−(−1)−3=4`. Both signs of 1/3 have the same valuations and absolute value 1/3. | Cancellation agrees; the sign class alone selects the positive lead. | none |
| Addition RD.6.100 | n=1,q=2,U=T,d=2,M=2; boundary d=1,M=c=1; n=2,U=1,q=2,d=1 | First trace 1, both sides 3. Boundary gives `0≠1`, excluded by `c<(q−1)M`. Two-variable case gives trace 1 and both sides 1. | Generalization and sharp strictness verified. | none |
| Addition over a nonreduced ring | R=ℤ/4,q=3,d=1,U=1,M=1; family ±1 | Power sum is 2 for even exponents and 0 for odd; trace 1; both sides 2. Scalar 2 cannot be cancelled. | Proof uses the identity without dividing by qᵈ−1 in R. | none |

The finite trace proof's only division is in integer exponent arithmetic: the divisibility hypothesis gives an integer cyclic sequence, bounded by `c/(q−1)<M`. It divides by neither a ring element nor a possibly zero determinant. The torus formula's torsion orders are positive because the groups are finitely generated; volume positivity is supplied by a good depth, and the regulator is explicitly positive.

### Library and ownership audit

The object search covered main roadmaps, the supplied open-head index, the board package index and readable package heads, and the pinned Mathlib and Tau Ceti. It searched for the objects, including primary length, Bockstein, weak completion, window comparison, finite Laurent trace and readout, not just the four proposed names. The general cohomological trace formulas in PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.6.26 do not state the finite Laurent-window identity over arbitrary rings. Its §RD.6.99 is the last unit before Examples, so §RD.6.100 is available; that supplier's Lean docstring explicitly omits RD.6 signatures. The general addition belongs there. No same object owned by another roadmap was found beyond the citations already made.

The manifest pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Representative declarations opened and compared, with lines at these pins:

| declaration | file and line | comparison |
|---|---|---|
| `AddCommGroup.primaryComponent`, `AddCommGroup.torsion` | Mathlib/GroupTheory/Torsion.lean:450, 371 | Native subgroups; primary membership means killed by some prime power, not finite primary order. |
| `Nat.card` | Mathlib/SetTheory/Cardinal/Finite.lean:42 | Cardinal converted to a natural number; infinite types give 0. The definition alone does not assert finiteness. |
| `padicValNat` | Mathlib/Data/Nat/PadicValNat.lean:24 | Total natural valuation; does not replace the explicit zero branch of precision. |
| `mappingConeCompTriangleh_distinguished` | Mathlib/Algebra/Homology/HomotopyCategory/Triangulated.lean:179 | Supplies the composite-cone triangle; the roadmap supplies its relative-coordinate map calculation. |
| `HomotopyCategory.homologyFunctor` | Mathlib/Algebra/Homology/HomotopyCategory.lean:204; HomotopyCategory/HomologicalFunctor.lean:34 | Homology is homological; shifting cones by −1 gives the fibre sequence used here. |
| `CochainComplex.mappingCocone` | Mathlib/Algebra/Homology/HomotopyCategory/MappingCocone.lean:36 | Native shifted cone, not an opaque new complex. |
| `relativeCoordinates`, `mapOfHomotopy`, `acyclic_mappingCocone_id` | TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean:55; Homotopy.lean:47; Basic.lean:238 | Module-category coordinates; maps from homotopy-commuting squares; identity fibre acyclic. |
| `CochainComplex.bockstein` | TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean:77 | Quotient-model construction assumes torsion-free terms; it does not duplicate the general fibre formulation. |
| `Submodule.natAbs_det_basis_change` | Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean:85 | Index equals absolute determinant, supplying 1.3's lattice step. |
| `AddSubgroup.index_range_nsmul` | Mathlib/GroupTheory/IndexNSmul.lean:39 | Index of n times a finite free module; used after quotienting torsion. |
| `Padic.addValuation`, `Padic.valuation_ratCast` | Mathlib/NumberTheory/Padics/PadicNumbers.lean:1234, 1077 | Extended additive valuation versus rational nonzero valuation. |
| `Polynomial.gaussNorm`, `isNonarchimedean_gaussNorm`, `gaussNorm_mul` | Mathlib/RingTheory/Polynomial/GaussNorm.lean:59, 175, 281 | Norm and its hypotheses; no finite-window estimate or ghost integration theorem is already supplied. |
| `Matrix.adjugate_apply`, `Matrix.mul_adjugate` | Mathlib/LinearAlgebra/Matrix/Adjugate.lean:193, 263 | Cofactor uses row j replaced at i; agrees with the weighted inverse proof. |
| `Matrix.charpolyRev` | Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean:290 | Native reversed characteristic polynomial. |
| `Matrix.eval_charpolyRev_eq_det_one_sub_smul` | TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean:172 | Finite matrix evaluation already proved and cited, not restated as a target. |
| `LaurentPolynomial.eval₂` | Mathlib/Algebra/Polynomial/Laurent.lean:532 | Requires evaluation at a unit and a ring map, exactly the Lean headline's carriers. |
| `WittVector.teichmuller`, `WittVector.instIsDomain` | Mathlib/RingTheory/WittVector/Teichmuller.lean:93; Domain.lean:113 | Multiplicative lift, injective by zeroth coefficient; domain under the coefficient hypotheses used here. |
| `FiniteField.sum_pow_units` | Mathlib/FieldTheory/Finite/Basic.lean:290 | Finite-field power sums; negative exponents follow by inversion, while the Witt-vector statement also uses the domain argument. |
| `PadicInt.toZModPow` | Mathlib/NumberTheory/Padics/RingHoms.lean:446 | Reduction to the finite quotient used in window slots. |
| `TauCeti.Dagger.weakCompletion` | TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222 | A subalgebra carrier, not a frame, a window comparison, or the bundled coefficient/evaluation interface. |

The supplied near-matches for list ranges, interval cardinalities and torsion groups are the elementary ingredients above; none proves either headline. The two definitions are the only auxiliary data definitions used by the two statements. The four names `windowMatrix`, `dwork_trace_formula_window`, `Readout`, `readouts_at_every_prime` are declared and referenced in the README; the README distinguishes other mathematical notation and source declaration names from its own declarations.

Overlap check: read FunctionFieldLeadingTerms (PR 9842), CrystalsAndSyntomicWindowsPartVI (PR 9837), CrystalsAndSyntomicWindowsPartVII (PR 9849), CrystalsAndSyntomicWindowsPartV (PR 9838), and AbelianDualityOnToriPartII (PR 9800). FunctionFieldLeadingTerms owns fractions, leads, general L-fractions and families; Part VI owns frames, squares and WinCmp; Part VII owns deep conditions and their tails; Part V owns the crystalline trace identity; AbelianDualityOnToriPartII owns residue/character duality and its p-primary test. This package consumes those objects and owns probe scores, finite-window estimates and their leading-term assembly. The other two closest-roadmap lists are empty. No competing owner of this package's targets, dropped cited id, conflicting copy or competing addition id was found.

### Supplier sections at the inspected heads

The current content heads were read through the roadmap service, including CrystalsAndSyntomicWindowsPartVII, content PR 9849 at `55cb24f`. Two supplier texts not exposed there were read at their board heads: FunctionFieldLeadingTermsPartII, board PR 48502 at `f75ea6f` (now merged on the board), and AbelianDualityAndLiftingPartII, board PR 48255 at `01471a9`. The table gives each cross-roadmap Needs citation, including the unsigned ones; “yes” means the statement was read, not merely that a resolver accepted it. Line numbers for those supplier READMEs are repository lines, without the service's one-line heading.
| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(d)–(g) | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes, PR 9837 | yes | Fibre coordinates, exchange sign, frames, goodness and cups; §§0.8,1.1 at README lines 181,355. |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | Same exchange and frame interfaces. |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes, PR 9842 | yes | Tameness and the test; README line 1360. The signed Needs citation is repaired. |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes, PR 9835 | yes | Bases modulo torsion and regulator, clause (d), README line 634. |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton recurrence; inversion cost and determinant/length statements. |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes, PR 9840 | yes | Coefficients, support, windows, and scalar matrices. |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | Inverse cost. |
| 2.5 Counterparts | PadicDifferentialEquationsAndRigidCohomology §§RD.6.5 and RD.6.6 | yes, main | yes, as comparisons | Nuclear determinants and Dwork operators; README lines 11161,11177. No route depends on the comparison. |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Laurent reductions, Teichmüller evaluation and Witt domains. |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | Ghost recurrence and characteristic-polynomial ghost `−tr(A^d)`. |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 | supplied addition | yes | One-variable specialization proved by the cyclic exponent bijection. C01 concerns only the Needs pointer. |
| 2.6 Counterparts | PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.6.26 | yes, main | yes, as comparisons | Cohomological trace formulas, not the arbitrary-ring finite statement. |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6 | yes | yes | Square complex and WinCmp; §3.6(d), README lines 1055–1064, uses inverse/geometric Frobenius consistently. |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Fixed constants, Lang exact sequence, eigenunit; clauses (f)(iv)–(vi). |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | Square length and inverse cost. |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Overconvergence support and E=diag(1,p). |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | Precisely the comparison assumed of each frame. |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | Eventual nonvanishing and linear valuation growth. |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | Frame, cup product and goodness. |
| 3.9 | AbelianDualityOnTori §2.6 | yes, PR 9832 | yes | Splits, including torsion surjectivity and quotient duality, README line 512. |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | Inversion estimate used to extract lengths. |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | Fractions/leads; rationality/sign classes; general IsL/families; inversion/test; twisted-length class. §§1.26–1.27 fix F01–F02. |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes, board PR 48502 | yes | Arithmetic package and depth package, README lines 690,896. Includes `#Q=vol·p^((2j−1)g)` and eventual killing at quadratic depth. |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | GW, PID special fibre, finite supports, Witt evaluations. |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes, PR 9807 | yes | Crystal theory (g) and packages. |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes, PR 9838 | yes | (e), README lines 566–577: trace identity for the chosen crystal theory, with its six inputs. |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | Conditions, WinCmp, and comparison under the tail hypothesis. |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes, content PR 9849 | yes | (h), README lines 364–372: the fixed-slack deep condition; (e), lines 1175–1182: one C for every n>0 and j≥Cn. |
| 3.10 | AbelianDualityAndLiftingPartII §§1.2 and 3.5 | yes, board PR 48255 | yes | Universal vector extensions and model class, README lines 213,580. |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | Same splitting input as 3.9. |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes, PR 9780 | yes | Line/window/ends; volume, README lines 147,741. |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | Geometric Frobenius trace, height and regulator; README lines 136,634. |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes, PR 8864 | yes | Sha as intersection of restriction kernels; torsion class, README lines 165,344. |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes, PR 9802 | yes | Weak universality without a class argument, clause (g), README lines 295–297. |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (h) constructs the crystal theory from weak universality, README line 903. |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | The chosen theory's trace identity remains an explicit input. |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | General comparison (g), README lines 1202–1211; tail constants are combined, not identified. |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | TailPackage statement has a closed term and no class argument. |
| 3.12 | AbelianDualityAndLiftingPartII §§1.2 and 3.9 | yes | yes | (UV) existence; henselian-pair models give (Mod), README line 765. |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | Arithmetic and depth classes hold, README lines 794,1189; stated proof statuses remain qualified here. |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 2.25, 4.23 and 5.20 | yes | yes | Nonzero lead; cells and their construction; rationality; twisted-length test. In §4.23(d) rationality is unconditional. |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a) supplies torsion of Sha; does not require finiteness of Sha. |
| Provenance | DivisorClassesOnSurfacesOverFiniteFields §5.3 | yes, main | yes, as comparison | README line 1027: conditional Kato–Trihan theorem, its incomplete Euler product and volume normalization; no identification with this package's ghost-defined fraction is claimed. |
| Addition RD.6.100 | PadicDifferentialEquationsAndRigidCohomology §RD.6.6 | yes, main | yes | Identifies the Dwork-operator law; the unit proves the arbitrary-ring finite result directly and does not import analytic hypotheses. |

No upward supplier or cycle was found in the merge order. The roadmap-level command returned exactly:

```text
depcheck: 165 roadmaps, 1126 edges, 0 problem(s)
```

The section command on the unmodified README returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 6edec2e); NeronModelsAndHeightsPartII (#9835 at ec8eeec); CrystalsAndSyntomicWindows (#9840 at 6a693d6); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 01b6db9e5158 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The control changes only the unsigned CrystalsAndSyntomicWindowsPartVII references to signed references; its output is:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 6edec2e); NeronModelsAndHeightsPartII (#9835 at ec8eeec); CrystalsAndSyntomicWindows (#9840 at 6a693d6); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 55cb24f); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 01b6db9e5158 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The added supplier is PR 9849 at `55cb24f`; both runs report zero findings. Thus zero findings on the original file did not certify those omitted section references. R01 identifies the prerequisite and verifies the supplier's statement, rather than treating an automatic diagnostic as a finding.

### Lean acceptance test and downstream use

`lake env lean` was run on the unmodified `Suggested.lean` from the pinned content checkout. It succeeded with exactly two `declaration uses 'sorry'` warnings, at lines 59 and 90, and no other diagnostics. No Tau Ceti import needed building. A copy with `#check @` for every declaration showed all ring, finiteness, group, finite-generation, torsion, positivity and eventual-filter hypotheses in scope. The comparison with README 2.6(a), 3.9(b) and 3.9(e) found no dropped binder or generality mismatch.

Both admitted theorems were probed, not sampled. `rfl`, `infer_instance` and `solve | simp` did not close either target in the one-tactic probe; the diagnostics are an unsolved trace goal and failure to simplify the readout conclusion. The inspected library candidates provide only components such as traces, torsion groups and intervals; no single exact library lemma supplies either conclusion. Neither theorem is a boundary case, a definition restatement or a README Check. No padding correction is needed.

| README headline | Lean treatment | assessment |
|---|---|---|
| Finite Dwork trace formula, 2.6(a) | `dwork_trace_formula_window`, with `windowMatrix` | Stated on native Laurent polynomials over arbitrary commutative rings. |
| Readouts at every prime, 3.9(e) | `readouts_at_every_prime`, with `Readout` | Stated on native finitely generated abelian groups and torsion primary components. |
| Determinant theorem at p, 2.8(b) | Named in module docstring as not statable | Missing assembled frames/scores/WinCmp and coefficient/evaluation interfaces; the pinned weak-completion carrier alone does not provide them. |
| Torus input, 3.10 and 3.12 | Named in module docstring as not statable | Missing assembled dual families, Néron/height/volume data and the twelve class interfaces. No stand-in is introduced. Supplier signatures cannot be imported into this acceptance test. |

Downstream use: finite trace identity, 6 clauses: commutative coefficient rings and Laurent polynomial evaluation → Mathlib `LaurentPolynomial.eval₂`; finite matrix/window → `windowMatrix`; strict degree bound and positive iterate → 2.6(a); integral power sums → 2.6(a), with the Teichmüller instance in 2.6(b); ordered product → 2.6(a); identity → `dwork_trace_formula_window` and addition RD.6.100.

Downstream use: readouts at every prime, 7 clauses: X,Y finitely generated → 3.9(e)/`AddGroup.FG`; S torsion → 3.9(e)/`IsAddTorsion`; one finite primary part → 3.9(e); positive rational a,d,ν → 3.9(e); quantified level readout → 3.9(b)/`Readout`; eventual hypothesis at each prime → 3.9(e); rank equality, finiteness and product formula → `readouts_at_every_prime`.

Downstream use: torus leading-term input, 10 clauses: family and generic duality → FunctionFieldLeadingTerms §1.27; IsL and lead → its §§1.26 and 1.3; Sha and torsion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3; finite generation/one finite primary part → hypotheses of 3.10(b); height/regulator → NeronModelsAndHeightsPartII §3.3; volume → NeronModelsAndHeights §3.4; prime-p scores → 2.8 with CrystalsAndSyntomicWindowsParts IV–VII as resolved above; other-prime scores → FunctionFieldLeadingTerms §§5.16 and 5.20 plus 1.2; arithmetic readout and depth cancellation → FunctionFieldLeadingTermsPartII §§3.9 and 4.13 plus 3.9 here; positive leading value/finiteness/rank → 3.10, with the exact reduced hypotheses in 3.12. The unstatable-carrier explanation covers this assembled statement; it is not replaced by a scalar theorem.

### Filed text and additions

All eleven numbered sections of board issue 45412 were compared, including hypotheses, constants, quantifier order, statuses and suppliers. The two earlier ownership corrections are carried as corrected, not treated as fresh departures. This repair changes only dependency wording, with no change of hypotheses, constants or status.

| filed section, board issue 45412 | carried at | result |
|---|---|---|
| §1 Probes and Bocksteins | 1.1(a)–(g) | reworded; T1/T2 and relative-coordinate qualification retained |
| §2 Scores | 1.2 | reworded; same level range, profile and shift |
| §3 Layers and bases | 1.3 | reworded; same stabilization disjunction and deep-basis determinant |
| §4 Precision and Gauss bounds | 2.4 | reworded; same integer bounds and nonvanishing hypotheses |
| §5 Windows and Fredholm polynomials | 2.5 | reworded; comparisons retained as counterparts, not new inputs |
| §6 Dwork trace formula and matching | 2.6; addition RD.6.100 | same finite one-variable theorem; its multi-variable addition also retains the filed M>c case beside the sharper sufficient bound |
| §7 Squares and window scores | 2.7 | reworded; Lang, square, profile and horizon conventions retained |
| §8 Horizon and determinant theorem | 2.8 | reworded; nested eventual quantifiers and coefficient `(2Hm²−1)g` retained |
| §9 Single levels and readout | 3.9 | reworded; finite-level, one-prime and all-prime statements retained |
| §10 Torus input | 3.10 | corrected: F01, family cited at FunctionFieldLeadingTerms §1.27; corrected: F02, IsL cited at §1.26. The twelve-class statement and status remain. |
| §11 Relation to the manuscript | Provenance section | moved; distinction between formal library, manuscript and Kato–Trihan retained |

Filed text: 11 sections compared; departures: none.

Beyond the filed text: 3.12 gives the absolute-value form and the supplier-theorem forms; the addition states the finite trace theorem over arbitrary rings in several variables with `c<(q−1)M`, while retaining the filed sufficient case. The native-library comparisons, expanded negative controls, and the two Lean headline signatures make the filed statements testable without replacing them. The sign-free variant is derived using `vℓ(abs a)=vℓ(a)`; the supplier substitutions and their proof statuses were checked above.

### Independence and research scope

The mathematical source is attributed to OpenAI. No separate private manuscript of the package operator is cited. The central notions and headlines are located in that public formal collection; the maintainers’ decision therefore covers their non-refereed provenance and fit, while the field remains arithmetic geometry.

The eleven sampled targets were compared with their source declarations or, for 3.12, the inputs of its stated derivation. Five additional prose passages were compared: the relative-coordinate convention, the finite-versus-nuclear comparison in 2.5, the provenance paragraph, and the two headline docstrings. No copied prose, source table, figure, exercise list or numerical-data reuse was found. Shared formulas and forced mathematical terms do not determine the wording. The source library groups the relevant declarations under LeadingCoefficient and DworkTrace and brings them into its assembly among many other inputs; this roadmap separates finite-level algebra, the characteristic-prime estimates and the assembly. Its dependencies force 1.2 after 1.1; 2.5 after 2.4; 2.6 after 2.5; 2.7 after 1.2 and 2.5; 2.8 after 2.4–2.7; and 3.10 after 3.9 and 2.8. It does not follow OAI26TCD's sections on geometric Sha, its connected component and Frobenius slopes.

Source independence: 16 comparison units across 3 readable sources; no copied prose or reused material found. Largest share OAI26lib, 12 of 13 explicit source-locator blocks in Layers 1–3. Its module arrangement and OAI26TCD's section structure were compared: the roadmap's dependency-driven layers are independent. KT03 was not read because its manifest entry is settled as uncertified.

Research link: The README and OpenAI (2026), OAI26lib's `KatoTrihan.lean` and BSD assembly, connect the torus input to function-field Birch–Swinnerton-Dyer. OAI26TCD §§1.1,13.2 names Kato–Trihan's conditional theorem (2003). Dwork (1962), §2, supplies the characteristic-series background for the finite-window determinant argument.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and fit. The field is arithmetic geometry, linked to function-field BSD. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was checked in OAI26TCD. Native finite-group, matrix and p-adic algebra supplies the lowest layer.

## Not verifiable

- KT03 was not read. It is the manifest's settled uncertified citation, used here only as OAI26TCD identifies it; no new request or claim to have checked its proof is made.
- The external OAI26lib development was inspected as source text, including theorem binders, instance arguments and closed bodies. It was not built or independently audited for the axioms of its entire dependency closure. This does not change its filed textual status.
- The semantic library search returned HTTP failures. Local object searches and direct reads at the pinned commits were used instead; no claim of an exhaustive semantic search is made.

Automatic checks set aside as false positives: the reported absence of FunctionFieldLeadingTermsPartII and AbelianDualityAndLiftingPartII is resolved by their board PR heads 48502 and 48255, read above; §RD.6.100 is the supplied addition, not a nonexistent theorem promised without a unit. These visibility limits do not excuse the unsigned citations of R01.

## Source issues

- none

## For the human reviewers

- `packages/FunctionFieldLeadingTermsPartIII/Suggested.lean:76` adapts OAI26lib `LeadingCoefficient/ReadScore.lean:82`'s Readout predicate on native carriers. The source repository is `github.com/openai/math`, commit `25d68c0`; confirm the project's treatment of formal-source reuse and its licence. No copied prose was found.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "78fcc6debcf339006c8149335ffc5988da240b55", "job": "REV-PKG-FunctionFieldLeadingTermsPartIII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
