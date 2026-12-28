<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8139303276 -->
Review (codex) of 7e5f4c2

Verdict: needs_changes

**Source independence:** 18 passages compared with 4 sources (the nine sampled sections, seven supplier additions and two headline docstrings); no copied non-forced prose or reused table/figure was identified. OAI26lib has the largest share: 34 of 37 distinct result-source module/tag locators in the README references, counting each formal module once and the three Stacks tags separately, excluding the provenance-only manuscript. Its module organisation and imports were compared with the roadmap: independent; the dependencies 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the principal build order, and 1.6/3.7–3.9 are a separate supplier-based route rather than source chapters.

**Research link:** OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, uses UVBC, UVExists, Hilbert and ModelExists in its function-field BSD construction. This is the connection stated in the README; the arbitrary-pair lifting also uses Bouthier–Česnavičius's 2022 henselian-stack theorem, and the extension comparison uses Maculan's 2024 work.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. The added native routes use published extension theory ([Maculan, Épijournal 8, 2024](https://epiga.episciences.org/13314)) and henselian-stack theory ([Bouthier–Česnavičius, Ann. Sci. ENS 55, 2022](https://webusers.imj-prg.fr/~kestutis.cesnavicius/)); venues verified on publisher/author pages. The lowest carriers exist at the pins.

1. **F01** (P1) The foundational Part I sections used throughout the package have no available supplier roadmap.

   An implementer cannot obtain the group, duality and rigidity interfaces on which the filed route depends. In `packages/AbelianDualityAndLiftingPartII/README.md`, the Conventions at lines 53–70 and 80–85 use `AbelianDualityAndLifting` §1.1, §1.2(b), §2.4 and its Conventions; the dependency paragraphs at lines 372–376, 573–576 and 816 explicitly rely on those sections. The supplier contract at lines 925–936 even describes Part I as preceding this roadmap in the merge order. There is no `TauCetiRoadmap/AbelianDualityAndLifting/README.md` on main or at an indexed open roadmap head, no Part I entry in `merge-order/ORDER.txt`, and no available board package README for it. There is an intake text, `packages/AbelianDualityAndLifting/target.md`: lines 8–25 describe its intended scope, but that file supplies neither the cited numbered roadmap sections nor a dependency eligible under this review's rules. This is absence of the supplier, not evidence that its mathematics is false.

   Make Part I available as an eligible supplier before accepting this package, then resolve §1.1, §1.2, §2.4 and the rigidity convention against its actual README and put it before Part II. Preserve the filed allocation of this material to Part I; do not silently redirect its citations to a similar roadmap or duplicate Part I here. The concrete recheck is that each of the missing rows in the supplier table below resolves to the stated interface and the two order checks still pass.

**Summary.** The package needs changes because its Part I supplier is not available as a roadmap, although the text treats its numbered sections as supplied. The sampled source statements, mathematical tests and native Lean signatures otherwise support the proposed results. There is one small correction about colliding supplier addition numbers and one format note about metadata added by the sources service during this review.

## C01 — Several supplier additions use numbers already chosen for different additions in open pull requests.

These are numbering collisions, not mathematical dependencies on those revisions. This package's embedded deformation, Hilbert smoothness and Euler additions are §§4.26, 4.27 and 5.14 of SchemeAndStackFoundations. At the heads read, `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has a different §4.26 in pull request 7690, line 9130 (monomial ideals), pull request 7915, line 9108 (blow-up embeddings), pull request 8268, line 9336 (fixed-determinant deformations), and pull request 8589, line 9117 (Bertini). Pull request 7915 also uses §4.27 at line 9166 for connectedness of zero schemes. Pull request 6898 uses §5.14 at line 10156 for Segre classes, and pull request 8113 uses it at line 10033 for dilatations. The board's `packages/DonaldsonThomasTheoryDictionary/additions/segre-class-of-cone.md`, line 1, likewise uses §5.14.

The second to merge renumbers its addition and its citations. Choose the next available supplier number at that point; do not make this package depend on the unrelated contents of those sections. The package's numbers are free at the main head reviewed here.

## N01 — The sources service added a garbled journal name for Maculan.

In `packages/AbelianDualityAndLiftingPartII/sources.toml`, line 63, the newly fetched Maculan entry has mojibake in `venue`. Write “Épijournal de Géométrie Algébrique”; the publisher confirms volume 8 (2024). This affects only metadata added during this review.

## Verified sound

The review covered all nine numbered README sections, the seven supplier units, the rigidity signature, metadata, the three original source entries and the five numbered sections of board issue 45397. No previous review or maintainer note was supplied. No package statement was edited. The sources service appended two sources used to check the general native routes, Maculan and BC22; the original three manifest entries were preserved.

The package retains arbitrary natural `p` where filed, separates the prime-only Monsky–Washnitzer comparison from the all-integer statements, and adds general henselian-pair results rather than replacing the filed special cases. No computational algorithm, sorry-valued data, `set_option`, machine path or hidden instruction was found in the reviewed mathematical files. `core = true` is appropriate for algebraic geometry. No second copy of a roadmap on main was found.

### Source sample and statuses

All nine seeded targets were checked. No author-marked unverified locator was found. Here FF denotes OAI26lib's `AlgebraicGeometry/FunctionFieldBSD` and MW its `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer`, at commit 25d68c0. These are source-relative locators, not claims about the pinned Tau Ceti library. Code sources have declaration locators, not printed page numbers.

| target | locator opened | result of comparison |
|---|---|---|
| 1.1 | MW/WeakCompletion.lean, `Growth`, `HasDigits`, `WeaklyComplete`; MW/WeakRing.lean, `Weak`, `bijective_modPower`, `hom_ext`, `weaklyComplete`, `lift`, `map`, `isRegular`; MW/Integrality.lean, `WeaklyComplete.of_integral` | Finite-generator linear growth, separatedness, powers of an arbitrary natural `p`, and the integral/separated target hypotheses agree. The general-subring addition is not represented as already proved by the finitely generated native carrier. |
| 1.1 | FF/WeakCompletion/Defs.lean, `WTest`, `DagFinite`; Noetherian.lean, `DagFinite.noetherian`, `weaklyComplete`, `flat_unit`; WC.lean; FF/InfinitesimalLifting/DagFree.lean, `dagDomain`, `dagFree`; FFree.lean | The all-`p` formal statements and the prime-specific alternative route are distinguished. The domain and module assertions retain regularity and the required finiteness/Noetherian hypotheses. |
| 1.1 | FF/CrystallineCohomology/Scalar.lean, `Reduction`; FF/WeakCompletion/HomOver.lean, `HomOver`, `comp`, `bc`; HomCart.lean, `equiv` | Reduction has kernel exactly `pR`. The natural additive maps over two bases, not merely a homomorphism at one chosen ring, agree with the source. |
| 1.2 | FF/InfinitesimalLifting/Cocy.lean, `Cocy`, `Triv`, `pull`; UVE.lean, `UVBase`, `Cocy`, `Split`, `IsUniversal`, `UVE` | The cocycle sign, normalisation, linearity of the vector part, all-ring quantification and separate constancy-of-functions clause are retained. The source's other characteristic-zero notion is not conflated with this one. |
| 1.2 | UVFamily.lean, `UVBC`, `nonempty_uve`; UVBCProof.lean; UVSpec.lean, `UVExists`; UVProof.lean; UVConstruct.lean; Coord.lean; FF/Assembly/BirchSwinnertonDyer.lean, `Lift.UVBC.functionBSD`, `Lift.UVExists.functionBSD` | BC is over a Noetherian domain with constant fibre dimension; existence retains the named source classes. The native proof using `E(A)` is separately identified as a route through the supplier, not attributed to OAI. |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.4; Maculan, arXiv v2, §2.7, Definition 2.19, Theorem 2.20, Corollary 2.21, printed pp. 12–13 | The source identifies the vector part with the dual of `R¹π_*O_A` and classifies extensions by linear maps. A global basis gives precisely the coordinate requirement; the converse is the linear universal-property argument. This is a derived target, not an OAI theorem. |
| 2.3 | FF/InfinitesimalLifting/Hilbert.lean, `Hensel`, `Unobstructed`, `Hilbert`; Step.lean; FF/CoherentSheaves/HilbertSchemes/Proof.lean; assembly `Lift.Hilbert.functionBSD` | Surjectivity, henselianity, small Artinian extensions, and the filed Noetherian/PID/flat/projective hypotheses agree. The separate Hilbert-scheme route is supplied by the additions. |
| 2.3 | Stacks 02HX, More on Morphisms, Lemma 37.12.1(4), printed p. 39; 0CZU, Quot and Hilbert Spaces, Remark 99.7.9, printed p. 22 | 02HX gives the pointwise small-extension smoothness criterion in the locally Noetherian finite-type setting. 0CZU gives the quotient obstruction in Ext¹, not the entire normal-bundle comparison: the addition correctly supplies that comparison by its own Čech route. |
| 2.4 | FF/InfinitesimalLifting/Criterion.lean, `Full`, `Full.unob`, `Lifts`, `prodLift`, `criterion`; Artin.lean, GraphLift.lean, Ob2.lean | The source assumptions on Rig, the lower bound and Hilbert occur at the stated stages. Properness, smoothness, and the cohomological surjectivity condition have not been discarded. |
| 2.4 | Separates.lean, `delta`, `Separates`, `dual`, `twist`; Direction.lean, `obstruct`, `full`; Euler.lean | Separation tests all schemes, including infinitesimal ones. The direction assertion allows a smooth commutative group; the full-embedding conclusion uses an abelian variety and acyclicity. Neither primality nor an immersion is inserted into the direction assertion. |
| 3.5 | FF/InfinitesimalLifting/ModelProof.lean, `FiberSep`, `of_embedding`, `of_separates`, `lifts_product`, `hensel`, `model_pair`; ModelSpec.lean, `ModelExists`; FF/CrystallineCohomology/Model.lean, `Model`; FF/WeakCompletion/Lift.lean, `WC.smooth_lift` | H1 retains four named classes and its internal-source status. Model existence retains the five classes, prime, weak completeness, regularity, dagger-finiteness and reduction data. The model has a retract, not an unfiled compatibility of the two vector extensions. `lifts_product` and the instance are exported; the other indicated declarations are internal. |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8, M5.2; SchemeAndStackFoundations §1.31; BC22, arXiv v4, Proposition 2.1.4, printed p. 7 | The level-one stack retains stabilisers, has finite diagonal and is smooth after inverting the polarisation type. BC22 applies to arbitrary henselian pairs and smooth stacks with quasi-affine diagonal; it imposes neither Noetherianity nor finite generation of the ideal. |
| 3.8 | §3.7; AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A3.6; AlgebraicModuliForArithmeticGeometry §1.4; pinned Deligne killed-by-rank theorem | Twisting by a multiple of `p` preserves the restriction of the Mumford map to `p`-torsion. The finite-kernel argument proves the polarisation degree invertible in each residue field. The Noetherian assumption on `R/I` supplies the uniform ample twist. |
| 3.9 | §§1.6, 3.8; AbelianSchemesAndArithmeticModuli §§A2.2, A4.4; SchemeAndStackFoundations §2.6; pinned Nakayama | Cohomology is finite projective and commutes with reduction. A lifted basis surjects by Nakayama, the surjection splits, and its finite kernel reduces to zero. No Noetherian assumption on `R` is needed for that argument. |

Stacks 02VL (Descent, Lemma 35.23.29, printed p. 59) also supports the smooth-torsor addition. OAI26TCD's introduction and contents concern the Tate/BSD programme; its occurrences of lifting concern other objects, and it supplies none of these lifting or vector-extension statements. Its provenance-only use is accurate. No source error was identified.

### Adversarial computations

The table records computations, not consequences of successful elaboration. Degenerate tests were also applied to the hypotheses: a characteristic-`p` ring with `p = 0` cannot satisfy the nonzerodivisor test-ring condition unless it is the zero ring; an arbitrary henselian pair is not assumed complete; and the field-valued separation test must still quantify over nonreduced schemes over that field. Each row's “retain” means no mathematical change was indicated by that test, not a claim to have proved the target by examples.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 1.1(a), weak completeness and sums | `p=0`, `p=1`, `A=0` | At `p=0`, `pⁿA=0` for `n≥1`, so the sum is `x₀`; `A†=A`. At `p=1`, the intersection is `A`, so separatedness forces `A=0`; its sum is uniquely `0`. | Boundary conventions agree. | retain |
| 1.1(a), negative controls | `A=ℤ`, `p=2`; `A=ℤ_(5)` | `Σ 2ⁿx_n` for `x=(0,1,0,1,…)` is `2/(1−4)=−2/3`, outside `ℤ`. In `ℤ_(5)`, `T²+1` at `2` is `5`, derivative `4` is a unit mod `5`, but there is no rational root. | Weak completeness is stronger than the unit/Jacobson condition. | retain |
| 1.1(a), regularity and domain clause | `ℤ_p`; `ℤ_p[t]/(t²−p)` | First reduction is `𝔽_p`, a domain; the second is `𝔽_p[t]/t²`, with `t≠0`, `t²=0`. Multiplication by `p` is injective in both original rings. | Domain conclusion uses the stated residue-domain hypothesis; ramified coefficients are not silently identified with `ℤ_p`. | retain |
| 1.1(b), reductions | `ℤ_p→ℤ/p` and `ℤ_p→ℤ/p²` | Kernels are `(p)` and `(p²)`; `p` maps to `0` in the first and to a nonzero class in the second. | The latter is not a reduction in the defined sense. | retain |
| 1.1(c), HomOver and composition | Additive group, identical bases, multiplication by `2`, then `3` | On `ℤ[T]`, the composite sends `T` to `6T`; after `T↦a`, both naturality composites are `6a`. Identity sends `T` to `T`. | Direction and additive convention agree. | retain |
| 1.1(d), free flat modules | PID, zero module; ideal `(2,1+√−5)` in `ℤ[√−5]` | Zero module has rank `0`; a finite torsion-free PID module has a basis. The indicated ideal has norm `2`; a principal generator would have `a²+5b²=2`, which has no integral solution. | Finite projective does not mean free over an arbitrary domain. | retain |
| 1.2(a), cocycle sign | Coboundary `c(φ;x)=t(φx)−φt(x)`, with successive values `0,1,4` | The two successive cocycles are `1,3`, the composite is `4=1+3`; a torsor coordinate `2` goes to `3`, then `6`, equal to `2+4`. | The plus sign in transport and trivialisation is consistent. | retain |
| 1.2(b,c), coordinate kernel and linear splittings | Rank `0`, rank `1`; `q(T)=T^p−aT` in characteristic `p` | The zero kernel is `0`; rank-one linear maps are `T↦bT`. For the wrong additive-polynomial candidate, `q(T)−Tq(1)=T^p−T≠0` in `𝔽_p[T]`. | Linearity excludes extra Frobenius splittings. | retain |
| 1.2(d), BC | Complex `[k[t] --t→ k[t]]` in degrees `0,1` | `H⁰=0`, hence its tensor with `k` is `0`; after `t=0`, `H⁰=k`. Generic fibre dimension is `0`, special fibre dimension `1`. | Constant fibre dimension excludes this failure of base change. | retain |
| 1.2(e), 1.6, universality iff freeness | Elliptic curve; ranks `1,2` over `k×k`; empty base | Elliptic `H¹=k` has rank `1`; on two components `H¹=k×k²` has ranks `(1,2)`, whereas `(k×k)^n` has `(n,n)`; over zero ring, `H¹=0` and all module maps are unique. | Both directions of the criterion and the constant-rank condition agree. | retain |
| 2.3(a,b), small extensions | `k[x]/x³→k[x]/x²` | Kernel is `k·x²≠0`; maximal ideal times kernel is `(x³)=0`. The identity has zero kernel and is not a nonzero small extension. | Principal-socle and nonzero conditions are effective. | retain |
| 2.3(c), embedded lifting | Empty subscheme, whole special fibre, origin of affine line | Empty and whole lifts are respectively `∅` and `Y`; for the origin, `N=k`, `H¹(N)=0`, and lifts have equations `x−aε`, with difference `a−b` in `k`. | Existence does not imply uniqueness in general. | retain |
| 2.4(a), primitive obstruction | `V=k²`, characteristics `2` and `3` | Reduced coproduct of `e₁∧e₂` is `e₁⊗e₂−e₂⊗e₁`; coefficients are `(1,1)` in characteristic `2` and `(1,2)` in characteristic `3`, both nonzero. | No division by `2` or factorial is needed. | retain |
| 2.4(a,b), full embeddings | Elliptic curve embedded by degree `3` bundle | `dim H¹(T_E)=1`; Euler and `H¹(L)=H²(O_E)=0` give `H¹(i*T_ℙ)=0`, so the map is `k→0`, onto. Normal obstruction maps have zero obstruction as prescribed. | A positive-dimensional example satisfies fullness. | retain |
| 2.4(c), actual scheme-theoretic separation | `L=O(0)` and `L=O(p·0)` on an elliptic curve | `K(O(0))=0`; `K(O(p·0))=E[p]`, of rank `p²`. For supersingular `E`, its field-valued points are only `0`, while the finite group scheme still has rank `p²>1`. | All-scheme quantification rejects the false field-points variant. | retain |
| 2.4(c1,c2), duality and twist | Poincaré class on `E×E`; `p=3`, degrees `1` and `1+3n` | Poincaré Mumford matrix is `[[0,1],[1,0]]`, with square `1` and zero kernel. On `E[3]`, `[1+3n]=[1]`; isogeny degree is `(1+3n)²≡1 mod 3`. | Faithfulness and the coefficient `p` are essential. | retain |
| 2.4(d), direction and Euler boundary | Elliptic curve with a positive-degree embedding; zero group | For the elliptic curve, `Lie E` and `H¹(O_E)` have dimension `1`, and the injective boundary map is an isomorphism; `H¹(i*T_ℙ)=0`. For the zero group both tangent and positive cohomology groups are `0`. | Dimension and boundary directions agree. | retain |
| 3.5(a,b), H1 and its Lean signature | Principal-polarised `E/𝔽₅`, `ℤ₅→𝔽₅` | Kernel `(5)` is henselian, `5=0` in the quotient, `K(O(0))[5]=0`; the same Weierstrass equation gives a projective lift with identical reduction. | Hypotheses describe the intended lift, not arbitrary unrelated data. | retain |
| 3.5(c–e), product lift and model | `A=D=E/𝔽_p`, `R=ℤ_p` | Product has dimension `2`, `H¹` rank `2`; `(a↦(a,0))` followed by first projection sends `a↦a`. Vector extension of a rank-two cohomology module has kernel `G_a²`. | Retract and coordinate ranks agree. | retain |
| 3.7, polarised lifting | Genus `0`; `y²=x³+x` and `y²=x³+x+5` over `ℤ₅` | Genus-zero degree is `1`. Discriminants are `−64`, `−10864`, both `1 mod 5`; `j=1728` and `6912/679`, unequal, with the same special fibre. | Existence is correct; uniqueness is not claimed. | retain |
| 3.8, general henselian lift and Lean signature | `p=2`, twist degree `1+2n`; `p=1` | Squared polarisation degree is odd. For `p=1`, the quotient is the zero ring and the Jacobson condition forces `R=0`; both base schemes are empty. | No good-prime or nonzero-base shortcut. | retain |
| 3.9, model and Lean signature | `R=ℤ_p[[x,y]]`; disconnected residue ring | Residue ring is `𝔽_p[[x,y]]`, local with finite projectives free; ideal `(x,y)` needs two generators, so it is not a PID. Over `k×k`, projective `k×0` has ranks `(1,0)`, not `(n,n)`. | This extends the filed PID case and retains the necessary freeness assumption. | retain |
| A1.10, Jacobson rigidity and group laws | Closed point in dual numbers; shifted elliptic law | `Spec k→Spec k[ε]` becomes an isomorphism mod `ε` but has kernel `(ε)≠0`; source is not flat. For `m(u,v)=u+v+c`, unit is `−c` and both associative composites equal `u+v+w+2c`. | Flatness and choice of lifted unit are handled correctly. | retain |
| SSF 4.26, embedded obstruction | Origin of `A¹`, whole ambient scheme | For origin, obstruction group is `0`, lift-torsor module is `k`; for whole ambient scheme, `N=0`, obstruction and torsor modules are `0`. | Normal, not conormal, is the tangent coefficient. | retain |
| SSF 4.27, Hilbert smoothness | Length-one subschemes of `A¹`; nonhenselian `ℤ_(5)` control | Hilbert chart is `A¹`, tangent dimension `1`, obstruction `0`. The smooth equation `T²+1` has root `2 mod 5` but no root in `ℤ_(5)`. | Smoothness alone does not replace the henselian-pair hypothesis. | retain |
| SSF 5.14, Euler sequence and motion | Two homogeneous coordinates, chart `X₀=1`, `x=X₁/X₀` | `(s₀,s₁)` maps to `s₁−xs₀`; kernel vector `(1,x)` maps to `0`. With `(s₀,s₁)=(0,1)`, the new ratio is `x+a` for `a²=0`, with unchanged line bundle. | Rank, sign and first-order substitution agree. | retain |
| AdicSpacesPartIV F1.19 | `A=C=ℤ`, prime `p`, geometric sequence | `ℤ†=ℤ_p`; both quotients mod `p^n` are `ℤ/p^n`. `(1−pa)Σ_{j<n}(pa)^j=1−p^na^n`, congruent to `1 mod p^n`. | Unit and reduction clauses, and their limiting use, agree. | retain |
| PadicDifferentialEquationsAndRigidCohomology RD.3.56 | `n=1`, `f=T(T−1)+pb₀+pb₁T` | Substitution gives `p[(b₀+b₁)+(1+pb₁)U+pU²]`; `u₀=−c`, `u₁=dc−c²`, degree `2≤3`. | Root recurrence has the stated linear degree bound. | retain |
| SSF 1.35, smooth torsors | Trivial `G_a` torsor; `α_p` over a field | `A¹→Spec k` has relative tangent rank `1` and is smooth; `α_p=Spec k[t]/t^p` has a nonzero nilpotent and is not smooth. | Smoothness of the entire group is a real hypothesis. | retain |

### Suppliers, ownership and order

The following table resolves the cross-roadmap needs, including the explicit IDs in each layer's Dependencies paragraph. A list of sections in one citation is kept together in one row. “Addition” means the actual unit supplied by this package, reviewed here, rather than a missing future contract. In this table main-roadmap line numbers refer to `TauCetiRoadmap/<name>/README.md`; open-head locations are identified explicitly.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, pull request 8589, line 88 | yes | Native points, line classes, cohomology; comparison limitations are explicit. |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, line 3526 | yes | Finitely generated complete-DVR setting, not arbitrary subring completeness. |
| 1.1 | AdicSpacesPartIV Layer F1, §F1.19 | addition, line 1 | yes | Relative weak completeness at arbitrary natural `p`. |
| 1.1 | AbelianDualityAndLifting §1.1 | no | unavailable | R01: groups and base-change interfaces. |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, pull request 8589, line 88 | yes | Native cohomology; no unsupported identification with OAI is asserted. |
| 1.2 | JacobianChallenge §C.2 | yes, line 466 | yes | Perfect cohomology complex and base-change/Grauert inputs. |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9, 2.10 | yes, lines 3473, 4831, 4982, 5215, 5390 | yes | Torsors, H¹, affine vanishing and quasi-coherent topology comparison. |
| 1.2 | SchemeAndStackFoundations Layer 1, §1.35 | addition, line 1 | yes | Smoothness descends from the trivial torsor. |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2, A4.4 | yes, lines 284, 414, 877, 1716, 1805 | yes | Universal functions, invariant forms, dual dimension, linear Ext-universal property, cohomology and base change. |
| 1.2 | AbelianDualityAndLifting §§1.1, 1.2; rigidity convention | no | unavailable | R01: source-group framework, dimension/lower bound and Rig. |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2, A4.4 | yes, as above | yes | Finite locally free vector part and its identification with the dual of H¹. |
| 1.6 | SchemeAndStackFoundations Layer 1, §1.35 | addition, line 1 | yes | Smooth vector-group torsor. |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, pull request 8015, line 1550 | yes | Global projective-space embedding; over affine bases compatible with the native carrier. |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2, 4.14 | yes, lines 1445, 4534, 7414, 8170 | yes | Henselian pairs, lifting stack objects, Artinian extensions, projective Hilbert schemes. |
| 2.3 | SchemeAndStackFoundations Layer 4, §§4.26, 4.27 | additions, each line 1 | yes | Obstruction theory and pointwise smoothness/henselian lifting. |
| 2.3 | AbelianDualityAndLifting §1.1 | no | unavailable | R01: Cartesian arrows. |
| 2.3(c), tangent comparison | AlgebraicModuliForArithmeticGeometry §8.4 | yes, line 9936 | yes | Hilbert tangent space `Hom(I_Z,O_Z)`; the filed tangent assertion is cited, not lost. |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6, A4.4 | yes, §A2.3 and lines 1386, 1805 | yes | Additivity of Mumford maps, kernels/theta pairings, exterior cohomology. |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1, §A1.10 | addition, line 1 | yes | Jacobson rigidity and group laws on the lifted smooth proper scheme. |
| 2.4 | SchemeAndStackFoundations Layer 4, §§4.26, 4.27 | additions | yes | Normal obstruction, naturality and lifting of graphs. |
| 2.4 | SchemeAndStackFoundations Layer 5, §5.14 | addition | yes | Euler sequence and motions retaining the line class. |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2, 2.4 | no | unavailable | R01: dual pair, dimension and faithful pairings. |
| 2.4(b), comparison only | AbelianSchemesAndArithmeticModuli §§A4.7, A4.8, A4.12 | yes, lines 1996, 2219, 2299 | yes | Respectively PD deformation, formal effectivity, and odd-prime finite-level lifting; none duplicates this henselian existence statement. |
| 3.5 | JacobianChallenge §C.2 | yes, line 466 | yes | Base change and perfect complexes for acyclicity. |
| 3.5 | SchemeAndStackFoundations §§0.14, 2.6 | yes, lines 1445, 4982 | yes | Henselian permanence and Serre vanishing. |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, line 516 | yes | Fixed twist made relatively very ample by a large ample power. |
| 3.5 | AdicSpacesPartIV Layer F1, §F1.19 | addition | yes | Domain/free-module and weak-completion clauses. |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3, §RD.3.56 | addition | yes | Henselianity for arbitrary weakly complete rings. |
| 3.5 | AbelianDualityAndLifting §§1.1, 1.2, 2.4; rigidity convention | no | unavailable | R01: dual pair and named source classes. |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, pull request 8015, line 1550 | yes | Projectivity convention. |
| 3.7 | SchemeAndStackFoundations §§0.14, 1.31 | yes, lines 1445, 4534 | yes | Idempotent lifting and essential surjectivity for smooth stacks with quasi-affine diagonal. |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6, A3.6 | yes, including lines 371, 1025, 1058, 1386 | yes | Degree `d` is the square root of kernel rank, graph bundle and relative very ampleness are supplied. |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8, M5.2 | yes, lines 1511, 2019, 2145, 3306 | yes | Liftability at level one is fibrewise kernel type, not a global trivialisation. Genus zero is separately covered. |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A3.6 | yes | yes | Twists, polarisations and finite kernel of rank `χ²`. |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, line 516 | yes | Noetherian quotient base permits one sufficiently large power. |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2, A4.4 | yes | yes | Dual/Poincaré class and finite locally free cohomology with base change. |
| 3.9 | SchemeAndStackFoundations §2.6 | yes, line 4982 | yes | Quasi-coherent higher direct images and their affine interpretation. |
| Addition A1.10 | SchemeAndStackFoundations §§3.8, 4.1, 4.26, 4.27 | yes, lines 7279, 7345; two additions | yes | Invariant differentials, torsor of infinitesimal lifts, embedded obstruction and Hilbert lifting. |
| Addition A1.10 | JacobianChallenge §C.2 | yes, line 466 | yes | Upper semicontinuity of `h⁰`. |
| Addition A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, line 263 | yes | Coherent Künneth over a field; proper abelian fibres meet the hypotheses. |
| Addition RD.3.56 | AdicSpacesPartIV §F1.19 | addition | yes | Linear-growth sums and Jacobson-radical membership. |
| Addition RD.3.56 | SchemeAndStackFoundations §0.14 | yes, line 1445 | yes | Smooth algebra lifting once henselianity is established. |

The additions' within-supplier needs were also opened: A1.10 uses A0.3 and A1.2; SSF 1.35 uses 1.15; SSF 4.26 uses 2.6, 4.1, 4.2, 4.6; SSF 4.27 uses 0.14, 1.31, 4.2, 4.14 and the new 4.26; SSF 5.14 uses 0.3, 4.1, 5.4; F1.19 uses F1.5. Their stated hypotheses cover these uses. The existing RD.3.38, line 6187, concerns finitely generated dagger algebras over complete discrete valuation rings, so RD.3.56 adds a genuinely wider statement. The last existing units are A1.9, SSF 1.34/4.25/5.13, F1.18 and RD.3.55, consistent with the proposed appended IDs. These general foundations belong to the named suppliers; the abelian lifting consequences belong here.

The required dependency command returned:

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

The required section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against d52c369bc406 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Those outputs establish no detected upward edge or cycle; they do not establish the existence of the absent Part I. Its missing edge is R01. None of the supplied additions points back to Part II. Within the package the route goes from rings/cohomology to embedded lifting to models; the separate native route is 1.2 → 1.6 and 3.7 → 3.8 → 3.9. The new supplier graph has F1.19 before RD.3.56, and SSF 4.26 before 4.27 before A1.10, with no reverse need.

Ownership searches used the roadmap service by object, including vector extensions, embedded obstructions, Hilbert lifting, henselian pairs and smooth torsors, together with the pinned source trees. The other open heads change SSF additions, not this roadmap. No dropped cited ID or competing copy of this roadmap was found. The three closest-roadmap lists were followed: the two DivisorClasses extensions own Picard/Jacobian and Tate–Shafarevich interfaces; the TwistedBundles extensions own their geometric pencil constructions; the main theta-family roadmap owns its Kuga–Sato/theta constructions. The latter's comparison Layer 10, line 2270, explicitly sends the standard abelian/moduli theory to its general owners. TateShafarevichFiniteness concerns its separate finiteness framework, not these henselian lifts.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, TateShafarevichFiniteness, SchemeAndStackFoundations, and AbelianSchemesWithThetaStructuresAndTheirCohomology; shared points/Pic/cohomology interfaces belong to DivisorClassesOnSurfacesOverFiniteFieldsPartII and the pins, global projectivity terminology to DivisorClassesOnSurfacesOverFiniteFields, foundational torsors/deformations/Hilbert/Euler results to SchemeAndStackFoundations, standard abelian and dual constructions to AbelianSchemesAndArithmeticModuli, and the cocycle comparison and henselian lifting/model consequences to this Part II. No second mathematical owner was identified; C01 records numeric collisions only.

### Pinned declarations and Lean acceptance test

`Suggested.lean` elaborated from the content checkout with the prescribed `lake env lean` invocation: exit 0, exactly three warnings, each for `sorry` at theorem lines 106, 120 and 140. No missing Tau Ceti object file required a build. The rigidity declaration, appended on a disposable copy of its supplier's signature file, also elaborated with only `sorry` warnings. No library or package source file was changed for these checks.

All seven package declarations were checked with `#check @name` on a copy. The three definitions quantify over the indicated base and test schemes, the base-scheme instance mentions the actual abelian scheme, and all theorem hypotheses survive elaboration: Noetherianity where stated, surjectivity, henselianity, positivity and vanishing of `p`, projectivity or relative ampleness, separation, and the universal finite-projective-freeness assumption. The native cohomology module is over the base ring through `abelianSchemeOver`. The multiplicative equation `z ^ p = 1` is the additive `p·z=0`, and `i ≫ r = 𝟙 A` has the intended retract direction.

Each of the three admitted package theorems and the new rigidity theorem was subjected to the one-tactic `simp`, `rfl`, `infer_instance` probe on copies. None closed. Reading the relevant native declarations found no single existing lifting theorem to use by `exact`. No padding deletion is requested. All seven backticked names attributed to this package resolve to its seven declarations; supplier and library names are not mistaken for its own declarations.

| pinned object opened | file and line | relevance / distinction |
|---|---|---|
| `AbelianScheme`, `baseChange` | TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72, 122 | Proper, smooth, geometrically connected group scheme; projectivity is an additional hypothesis, not a field of this carrier. |
| `AbelianScheme.prod` | TauCeti/AlgebraicGeometry/AbelianScheme/Product.lean:73 | Native product, with its projection morphisms. |
| `LineBundleClass`, `pullback` | TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50; LineBundle/Functoriality.lean:644 | Isomorphism classes of actual invertible sheaves and their pullback; no arbitrary Picard predicate. |
| `LineBundleClass.IsRelativelyAmple` | TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean:111 | Ampleness on inverse images of affine opens of the base. |
| `IsProjective` | TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37 | Closed immersion into a projective bundle of a finite-type quasi-coherent module; affine base permits a finite projective-space embedding. |
| `Scheme.Modules.Cohomology`, `cohomologyBaseModule` | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73; Cohomology/Module/Base.lean:48 | Small-Zariski sheaf cohomology and the base-ring scalar action. |
| `HenselianRing`, `CategoryTheory.Hom.group` | Mathlib/RingTheory/Henselian.lean:80; Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean:61 | Jacobson condition plus simple-root lifting; group structure on morphisms into a group object. |
| `AdicCompletion.flat_of_isNoetherian` | Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean:375 | Flatness of completion over a Noetherian ring. |
| `AdicCompletion.faithfullyFlat_of_le_jacobson` | TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean:54 | Requires flatness and containment in the Jacobson radical; used with those hypotheses. |
| `Module.free_of_finite_type_torsion_free` | Mathlib/LinearAlgebra/FreeModule/PID.lean:349 | Finite generating family over a PID; not an arbitrary-domain freeness theorem. |
| `Module.Flat.projective_of_finitePresentation` | Mathlib/RingTheory/Flat/EquationalCriterion.lean:286 | Finite presentation is supplied by Noetherianity in F1.19(c). |
| `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` | Mathlib/RingTheory/Nakayama.lean:126 | The deprecated name still exists; its statement has finite generation and the Jacobson hypothesis. |
| `Ideal.iInf_pow_eq_bot_of_isLocalRing` | Mathlib/RingTheory/Filtration.lean:430 | Krull intersection over a Noetherian local ring, used stalkwise in A1.10. |
| `RingHom.henselianRing_of_surjective` | TauCeti/RingTheory/Henselian/Quotient.lean:36 | Quotient permanence with no extra kernel relation. |
| `Ideal.henselianRing_radical`, `Ideal.henselianRing_of_le` | TauCeti/RingTheory/Henselian/Radical.lean:35; Ideal.lean:41 | Radical and smaller-ideal permanence. |
| `TauCeti.henselianRing_iff_forall_comp_surjective` | TauCeti/RingTheory/Henselian/Section.lean:158 | Étale-algebra lifting criterion, including recovery of the Jacobson condition. |
| `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` | TauCeti/RingTheory/Henselian/RootCriterion.lean:90 | Exactly the polynomial root criterion used in RD.3.56. |
| `TauCeti.Dagger.weakCompletion` | TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222 | Finitely generated algebra, parameter-adic subalgebra; not the arbitrary-algebra relative completion in F1.19. |
| `quotientPowEquiv`, `isHausdorff`, `algHom_ext`, `map` | TauCeti/RingTheory/Dagger/WeakCompletion/Quotient.lean:158, 179, 192; Map.lean:78 | Quotients, separatedness, uniqueness into separated targets, functoriality. These clauses are cited rather than proposed again as new native APIs. |
| `isUnit_one_sub_algebraMap_mul`, `algebraMap_mem_jacobson` | TauCeti/RingTheory/Dagger/WeakCompletion/Jacobson.lean:167, 190 | Units and Jacobson-radical membership. |
| `isNoetherianRing`, `faithfullyFlat_piAdicCompletion` | TauCeti/RingTheory/Dagger/WeakCompletion/Noetherian.lean:77; FaithfullyFlat.lean:64 | Noetherian valuation unit-ball hypotheses for the first; Noetherian weak completion for the second. The package applies them over `ℤ_p`. |
| `TauCeti.Dagger.IsWeaklyCompleteFG` | TauCeti/RingTheory/Dagger/IntegralWashnitzer/WeaklyCompleteFG.lean:66 | Quotient of an integral Washnitzer algebra on finitely many variables; not arbitrary relative weak completeness. |
| `TauCeti.GroupScheme.mumfordPicardMap` | TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.lean:64 | Family of translated rigidified line bundles; it does not supply a represented dual abelian scheme or a polarisation carrier. |
| `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` | TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean:118 | All scheme-valued points killed by the constant rank. Used componentwise or over a field. |
| `CommHopfAlgCat.IsShortExact.regularVectorSection` | TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean:265 | Section of an affine extension by a projective-module vector group; not the universal extension of a proper abelian scheme. |
| `AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app` | TauCeti/AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean:33 | Requires surjective base change. `Spec ℤ_p/p→Spec ℤ_p` misses the generic point, so this does not close the new Jacobson theorem. |
| `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents` | TauCeti/AlgebraicGeometry/AbelianScheme/Rigidity.lean:84 | Reduced-base rigidity; the new signature allows nonreduced Noetherian bases. |
| Effective-epimorphism instance for flat qc surjections | Mathlib/AlgebraicGeometry/Sites/Fpqc.lean:115 | Supplies the factorisation of the unit section in A1.10. |

The near-matches `CommRing.Pic.mk` and `mul_eq_tensor` (Mathlib/RingTheory/PicardGroup.lean:459, 517) concern invertible modules, not the translation-difference construction. `Module.free_of_flat_of_isLocalRing` (Mathlib/RingTheory/LocalRing/Module.lean:300) supplies module freeness over a local ring, not the existence of a lifting abelian scheme. The quotient-map and henselian-root APIs similarly do not state any of the three headline conclusions. Object searches found no pinned dual-abelian, polarisation or universal-abelian-vector-extension carrier that would invalidate the module docstring's omissions.

### Headlines and downstream use

The four summary headlines are: lifting with a separating class (3.8, with filed H1 in 3.5), polarised lifting (3.7), coordinate universal vector extensions iff H¹ is free (1.6), and models/retracts (3.9, with filed Mod in 3.5). The first and the statable projective/free-H¹/retract content of the fourth have native signatures. The PID H1 is separately retained. The module docstring names the unstated coordinate-extension, Mod, dual-pair product and polarisation statements and identifies their missing carriers. The stated free-H¹ model conclusion is itself the explicit conclusion of README 3.9, not a replacement object or an empty predicate for a missing extension.

Downstream use: universal vector extensions for the crystals route, 6 clauses: abelian scheme and base change → Part I §1.1 (R01) or native AbelianScheme for the native route; cocycles and coordinate kernel → 1.2(a–c); linear universal property → 1.2 Comparison and AbelianSchemesAndArithmeticModuli §A4.2; cohomology/base change → 1.2(d), JacobianChallenge §C.2 and AbelianSchemesAndArithmeticModuli §A4.4; freeness → 1.1(d), 1.6; all base changes and smooth total space → 1.2(c), SSF 1.35. The coordinate carrier is correctly named as missing from the pins.

Downstream use: H1 and its general henselian version, 7 clauses: henselian pair/surjection → 2.3(a), native HenselianRing; abelian scheme → native carrier (filed framework still R01); positive integer vanishing on quotient → explicit theorem binders; relative ample class → explicit hypothesis and AlgebraicModuliForArithmeticGeometry §1.4; scheme-theoretic separation → 2.4(c), the two native predicates; projective lift → 3.7–3.8 with PELModuli §M5.2 and SSF §1.31; reduction isomorphism → explicit native base-change conclusion. Both native forms elaborate without a missing standing hypothesis.

Downstream use: models for CrystalsAndSyntomicWindows and FunctionFieldLeadingTerms, 7 clauses: weakly complete reduction → 1.1(a,b), F1.19 and RD.3.56; dual pair/separating product → Part I §§1.1, 2.4 (R01), or native A2.2 and 2.4(c1); product lift → 3.5(c), 3.8; free H¹ → 3.9 and A4.4 plus Nakayama; coordinate extension → 1.6; maps over two bases → 1.1(c); retract identity → 3.5(e), 3.9 and native product projections. The actual native model signature elaborates; its UVE-bearing formal-source counterpart cannot yet be stated with the pinned carriers. R01 is the unresolved provider on the filed route, not a hidden conditional acceptance.

### Fidelity and additions beyond the filing

| filed section, board issue 45397 | carried in package | comparison |
|---|---|---|
| §1, weak completeness/reductions/HomOver/free flat modules | 1.1; F1.19; RD.3.56 | Reworded, with the all-integer formal statements and prime-specific alternative route distinguished. |
| §2, cocycles, coordinate extensions, BC and UV | 1.2 | Reworded; source class assumptions and native comparison route both retained. |
| §3, henselian lifting of a flat closed subscheme | 2.3; SSF 4.26, 4.27 | Reworded; filed Hilbert tangent clause is carried by citation of AlgebraicModuliForArithmeticGeometry §8.4. |
| §4, fullness, criterion, separation and direction | 2.4; A1.10; SSF 5.14 | Reworded; arbitrary `p`, all-scheme tests, named classes and non-uniqueness are retained. |
| §5, H1, dual product lift, henselianity and Mod | 3.5 | Reworded; special cases remain targets with the filed hypotheses and status, alongside the additional native results. |

All seven filed additions have actual units. Their new supplier IDs preserve the filed owners and subjects. The filing's broad tangent-space assertion is not narrowed to the regular-immersion case: the general Hilbert tangent result is cited in 2.3(c). The end goal in the opening Summary remains the global-function-field BSD and Tate–Shafarevich programme, not merely the next consumer. The repaired notation in the embedded proof refers to the correct quotient base; it does not alter H1.

Filed text: 5 sections compared; departures: none.

## Beyond the filed text

Sections 1.6 and 3.7–3.9 add the all-ring coordinate-extension criterion, arbitrary-henselian-pair polarised lifting, its separating-class corollary, and models under the finite-projective-freeness condition. The package also adds their native acceptance signatures, explicit separation predicates, supplier numbering, expanded proof explanations and negative controls. These additions were reviewed above; none replaces a filed target. The native results are correctly distinguished from what OAI26lib formally states.

Source independence: 18 passages compared with 4 sources (the nine sampled sections, seven supplier additions and two headline docstrings); no copied non-forced prose or reused table/figure was identified. OAI26lib has the largest share: 34 of 37 distinct result-source module/tag locators in the README references, counting each formal module once and the three Stacks tags separately, excluding the provenance-only manuscript. Its module organisation and imports were compared with the roadmap: independent; the dependencies 1.1 → 1.2 → 2.4 → 3.5 and 2.3 → 2.4 force the principal build order, and 1.6/3.7–3.9 are a separate supplier-based route rather than source chapters.

Research link: OAI26lib (OpenAI, 2026), FF/Assembly/BirchSwinnertonDyer.lean, uses UVBC, UVExists, Hilbert and ModelExists in its function-field BSD construction. This is the connection stated in the README; the arbitrary-pair lifting also uses Bouthier–Česnavičius's 2022 henselian-stack theorem, and the extension comparison uses Maculan's 2024 work.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers OAI26lib's unrefereed cocycle/model development. The field is arithmetic algebraic geometry. The added native routes use published extension theory ([Maculan, Épijournal 8, 2024](https://epiga.episciences.org/13314)) and henselian-stack theory ([Bouthier–Česnavičius, Ann. Sci. ENS 55, 2022](https://webusers.imj-prg.fr/~kestutis.cesnavicius/)); venues verified on publisher/author pages. The lowest carriers exist at the pins.

## Not verifiable

- The contents and signatures of the cited Part I roadmap could not be checked: the available intake is not a roadmap, and the cited README is absent. R01 records this as a blocking supplier failure.
- OAI26lib was read at its recorded commit, not rebuilt. The checks here establish agreement with the written declarations and class arguments; they are not an independent kernel recheck of that external development. The native package and addition were elaborated separately as reported above.
- No inaccessible source text remains outstanding. Maculan was checked at arXiv v2, BC22 at arXiv v4; no claim about changed published theorem numbering is needed. The new sources retain these versioned locators.
- Personal-author comparison is limited to the authorship supplied in the brief and source metadata: the mathematical sources identify OpenAI, the Stacks authors, Maculan, Bouthier and Česnavičius; the brief does not identify the other operator as an author of those sources. No unlicensed verbatim formal-signature reuse was identified.

Automatic checks set aside as false positives: the claims that SSF §§4.26, 4.27 and 5.14 require unrelated open revisions merely because those revisions define the same numbers; this package supplies different units, so C01 is the appropriate action. The reported SSF §1.35 collision with DonaldsonThomasTheoryDictionary is stale: that package's `additions.json` and `additions/good-moduli-space.md`, line 1, use §1.33. The dependency and section checks produced no warning about Part I; their silence was not treated as proof of its availability.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7e5f4c2e4c062d74da2f846d722a4ede86778564", "job": "REV-PKG-AbelianDualityAndLiftingPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
