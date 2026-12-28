<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8141810462 -->
Review (codex) of 80ee29a

Verdict: needs_changes

**Source independence:** 19 comparison passages across 4 readable sources; no copied prose or reused table/figure found. In the provenance/reference locator inventory, OAI26lib has the largest share: 69 source-file mentions out of 78 entries (69 formal files, 5 manuscript locators, 2 EGA corollaries, 1 Stacks tag, 1 SGA exposé). Its file-tree organization was compared: the roadmap's three layers serve objects/H¹, field duality, then relative applications, with needs forcing 1.1→1.2/2.3→2.4→3.5–3.7. This is not a source chapter sequence. SGA7VII was not readable.

**Research link:** The dual, Frobenius–Verschiebung and biextension interfaces support the function-field BSD route in OpenAI (2026), OAI26lib. OAI26TCD Proposition 13.2 and §13.2.2 use polarizations and the Poincaré biextension. This connection rests on the README's stated goal and the source passages and assembly terms read here.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OAI26lib source. The field is algebraic geometry. Its classes carry the filed headlines; its assembly and OAI26TCD connect them to function-field BSD. Native abelian schemes, line classes and cohomology provide the lowest rung at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The row extension of the zero abelian scheme is the multiplicative group, not the zero group.

   The dimension-zero Check obscures the central term of the extension whose lifting properties §3.6 specifies. In the Check of §3.6, `packages/AbelianDualityAndLifting/README.md`, line 796, the sentence is “`A = D = S`: every group is `0`.” But its row extension is the group of frames of the trivial line on `S`, namely `𝔾_m`. The next Check, line 798, correctly identifies the row of the trivial biextension as `𝔾_m × Y`. Take `S = Spec 𝔽₃`, `A = D = S`: the row extension has two rational points, `1` and `2`, whereas the zero group has one. The sequence is `1 → 𝔾_m → 𝔾_m → 0 → 0`, with identity middle inclusion; it cannot have zero middle term.

   Replace just this Check by: “For `A = D = S`, the groups `A[n]` and `D[n]` are zero, and every row extension is `𝔾_m`; the characters and the points `y, z` are zero, and the homomorphisms from `A` or `A[n]` into the row extension are its unit section.” This gives the correct values on `Spec 𝔽₃` and still tests both criteria. The same false sentence occurs in the filed text, §6, board issue 45396; record this mathematical correction as `corrected: R01` rather than restoring that sentence.

2. **F02** (P2) The étaleness equivalence for multiplication requires positive dimension.

   The supplier contract currently claims an equivalence outside the supplier's hypotheses. Under “From TauCetiRoadmap.JacobianChallenge”, `packages/AbelianDualityAndLifting/README.md`, lines 1179–1180, multiplication by a nonzero integer is described as “étale iff `n` is nonzero in the field”, without a dimension restriction. `TauCetiRoadmap/JacobianChallenge/README.md`, §E.7, lines 1042–1045, explicitly restricts this equivalence to positive-dimensional abelian varieties. For the zero-dimensional abelian variety `A = Spec 𝔽_p` and integer `n = p`, `[p] = id_A` is étale, although `(p : 𝔽_p) = 0`. Its degree is `p^0 = 1`; no inseparable map is hidden in this example.

   Keep the finite locally free degree statement unchanged and write “and, for `g > 0`, étale iff `n` is nonzero in the field”. This excludes precisely the displayed counterexample. The package already gets this boundary case right in `packages/AbelianDualityAndLifting/additions/isomorphism-locus-open-closed.md`, lines 43–44: the isomorphism locus on the zero abelian scheme is all of `S`, including for `n = p`.

**Summary.** The previous blocking finding is repaired, and both the package and its Lean supplier addition elaborate. Two P2 findings remain: a zero-dimensional row extension is incorrectly called zero, and the supplier summary omits the positive-dimension hypothesis from an étaleness equivalence. There is one small correction and no format notes.

## C01 — The conventional composite corresponding to `F ≫ V` is `V ∘ F`.

In the explanation of the Lean signatures of §3.5, `packages/AbelianDualityAndLifting/README.md`, line 651, change “`F ∘ V`, in Lean `F ≫ V`” to “`V ∘ F`, in Lean `F ≫ V`”. Here `F : D → D^(pⁿ)` and `V : D^(pⁿ) → D`: the displayed Lean composite is an endomorphism of `D`, while `F ∘ V` is an endomorphism of the twist. Both composites equal the relevant multiplication map, so this corrects the notation without changing a result. `Suggested.lean`, `exists_verschiebung_adjunction` and `exists_verschiebung_isogeny`, already use the intended composite.

## Verified sound

### Previous review and repairs

| Earlier remark | Disposition | Passage checked and evidence |
|---|---|---|
| F01: descent of the trivial bundle cited to the torsor section | Repaired | `additions/line-bundles-trivial-pullback-characters.md`, lines 15–17: “descent data on quasi-coherent modules along `f` are effective and morphisms descend (SchemeAndStackFoundations §1.1, `qcoh_fpqc_descent`)”, followed by rank-one descent from AlgebraicModuliForArithmeticGeometry §3.1. The needs line, line 22, includes both. SchemeAndStackFoundations §1.1, lines 2712–2737, supplies effective descent; AlgebraicModuliForArithmeticGeometry §3.1, line 1062, supplies finite locally free descent with its rank. For `[2] : E → E` in characteristic different from two, the four descent characters give four descended invertible sheaves. |
| C01: added units cited only by layer and description | Repaired differently | Needs lines now retain the layer while naming the exact section, e.g. README lines 267–269, “SchemeAndStackFoundations Layer 3 (its section §3.15, on tangent modules …)”; the Dependencies and contracts give the section ids. These resolve to the eight actual unit files. The section check now passes. |
| C02: iterate zero outside the supplier's stated range | Repaired | README lines 654–656 explicitly treat `n = 0`: “`c` is a Cartesian arrow along the identity … `F_c = c⁻¹`, and `V_c = c`”. Lines 625–627, 634–635 and 1030 restrict the §6.19 citation to `n ≥ 1`. Thus `V_c F_c = c c⁻¹ = 1 = [p⁰]`, and its rank is one. |
| N01: manifest and reference locators | Repaired | The OAI26lib manifest entry points to the provenance's source-file locators; the SGA7VII reference identifies LNM 288. It remains explicitly uncertified. |
| N02: references to be inserted into supplier lists at the port | Settled at the proper stage | This package contains units, not edits of the suppliers' reference lists. Their sources are already in this package's reference list. No absent supplier-list edit is charged to this package. |
| Question about the origin unit of a biextension | Clarified | A2.12 fixes a frame at the origin and trivializations on the axes compatible with it. For the trivial line and origin frame `u`, the partial decomposition sends the frame `u` to `u ⊗ u`; its scalar is `u`, not an arbitrary unit. Global units pulled back from the base give uniqueness. |

The repaired descent pattern was also checked in the Frobenius cancellation argument and the boundary construction. The former cites A3.14 and universal functions; the latter uses the Ext sequence and A7.2. Neither substitutes torsor representability for effective descent. The dimension-zero and trivial-biextension patterns were checked throughout; R01 and R02 are the two failures found. No maintainer notes were supplied.

### Source sample

The seven seeded targets were compared with the definitions and specification classes of OAI26lib at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. In the following table, AV means `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/AbelianVarieties/`, RF means its `RelativeFrobenius/`, and BX means its `Biextensions/`. These are source-repository locators, not Tau Ceti imports. The source files have no printed pagination; their declarations and file names are the locators.

| Target | Source opened | Comparison |
|---|---|---|
| 1.1 groups, pairings, rows, adjoints and tangent modules | AV `IsDual.lean`, `Bi.lean`, `BiAPI.lean`, `Slice.lean`, `PairAdj.lean`, `PicBridge.lean`; `LieAlgebras/Tan.lean` | Pairings are line classes, not perfect pairings by definition. Faithfulness tests every base change. Adjoint maps go `A → B` and `E → D`. Tangent vectors are the kernel over dual numbers, with scalar action induced by `ε ↦ aε`. The README preserves these distinctions. Its native-carrier comparisons are distinguished from the formal library's statements. |
| 1.2 dimension of H¹ | `InfinitesimalLifting/HopSpec.lean`, classes `AVUpper`, `AVLower`; `HopProof.lean`; AV `Lower.lean` | The upper and lower inequalities quantify over every field, abelian variety and point. `Lower.lean` explicitly takes `PicCore.Tangent` and `DualTheory`. The upper inequality precedes construction of the dual in the recorded formal route; the lower one uses it. The native route through the supplied smooth dual and tangent comparison has no circular dependence. |
| 2.3 isogenies | AV `Isogeny.lean`, `IsogenySpec.lean`, `IsogenyProof.lean` | All fourteen fields were matched, including the two opposite dimension inequalities, arbitrary commutative target in the image statement, and locally Noetherian base in the formal library's fibrewise and étale assertions. The native generalizations retain those filed specializations. Isogeny means finite, flat and surjective. |
| 2.4 the dual | AV `DualSpec.lean`, `DualProof.lean`, `DualCore.lean`, `PicBridge.lean` | All sixteen fields were matched: existence, pair, swap, dimension, isogenous, polar, diagonal, both row injectivities, torsion, universal, product, descent, split, cube and multiplication. `DualProof.lean` takes rigidity, Picard representability, tangent comparison and the upper bound. The README retains that status and separately states its route through the native suppliers. |
| 3.5 Frobenius and Verschiebung | RF `Cart.lean`, `Versch.lean`; AV `FrobSpec.lean`, `FrobAdj.lean`, `VerschSpec.lean`, `VerschDegree.lean` | Prime characteristic and arbitrary iterate are present. The source's adjunction is over a locally Noetherian base; its degree statement is over a field. The README retains them as (b) and (c), adds (b′) and (c′), and supplies a different arbitrary-base route. The cancellation proof in `FrobAdj.lean` uses descent characters and their restriction to the axis, not injectivity of pullback on all Picard classes. |
| 3.6 biextensions and criteria | `NumberTheory/Transcendence/PeriodRelations/PadicHeights/Frame.lean`, `IntegralFrame.lean`; BX `Bend.lean`, `Construct.lean`; AV `ExtensionSpec.lean`, `Extension.lean` | The two partial laws, compatibility, the direction and sign of bends, and the frame convention were compared. The source's `Skein` has an inclusion from `GmGroup`, a projection to the row's group, and a specified frame realization. `ExtensionCriteria` has both divide and realize, with nonzero natural `n` and locally Noetherian affine base. The native integer/arbitrary-base formulation retains this case. R01 concerns the README's Check, not these source definitions. |
| 3.7 openness | AV `PairSpec.lean`, `Spread.lean`, `SpreadCriterion.lean` | The source asks for a locally Noetherian base in prime characteristic and a dual field fibre; it gives an open neighbourhood and every base change into it. `Spread.lean` has the stated rigidity and duality class arguments. Closedness and arbitrary bases are additional native results, with the separate A1.10/A2.11 route. |

The assembly file `AlgebraicGeometry/FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean` was also opened. Its named terms for rigidity, Picard representability, the upper bound, duality, isogenies, Frobenius adjunction, Verschiebung degree and the lower bound have the dependencies described in the README. In particular, resolution enters through the assembled Picard term; it is not a hypothesis of a native theorem in this package. Reading these terms does not amount to rebuilding the external development.

The additional source locators were checked directly. EGA4-4, Corollaire 17.9.5, printed p. 80 (extraction lines 3056–3064), supplies the fibrewise isomorphism criterion with the flatness and finite-presentation hypotheses used in A1.10. Corollaire 18.12.6, printed p. 182 (lines 7398–7403), identifies proper monomorphisms as closed immersions. Stacks, Lemma 28.5.10, Tag 054F, supplies the discrete valuation ring realizing a specialization in the locally Noetherian case. A1.10 invokes Noetherian approximation separately for the general base.

OAI26TCD was checked at all four passages discussed in the provenance: Proposition 13.2 and proof, pp. 62–63; §13.2.2 and Lemma 13.7, pp. 64–65; §13.3.1, p. 68; §13.4.1, p. 70. They respectively use polarizations, the extended Poincaré biextension, formal-group Frobenius/Verschiebung, and a rational projector. They are accurately described as uses of the objects, not sources proving this package's headline statements. All five cited works have manifest entries. SGA7VII remains the settled unread source described below.

### Adversarial mathematics

The table records the sampled targets, all eight Lean headlines, the repaired statements and both findings. Reused unchanged computations from the earlier round were checked against the current statements; a previous assertion of soundness without values was not treated as evidence.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1(a), group versus abelian variety | `Spec k`; constant `S₃`; `α_p`; `𝔾_a` | Point: dimension 0, proper/smooth/connected. `S₃`: six geometric components. `α_p`: length p, nilpotent coordinate. `𝔾_a`: dimension 1, not proper. | Only the point meets all the abelian hypotheses. Commutativity is not silently assumed for the coverage statement. | None |
| 1.1(b), empty and zero cases | Empty base; `G = H = S = ℙ¹_k` | `Pic ∅ = 0`; `deg O(1) = 1 ≠ 0`. For biadditive P, `P = P + P`, hence `P = 0`. | Correct after the earlier design correction. | None |
| 1.1(b–c), biadditivity and rows | `P = pr₁*O_E(0)`; `P = 0` on `E × E` | First: `P(id,0)` has degree 1, versus required 0. Second: `row(y) = 0 = row(0)` for `y ≠ 0`. | The two wrong models fail biadditivity and faithfulness respectively. | None |
| 1.1(c–e), integer scaling and adjoints | Poincaré P, `[2]`, `[3]`, `j : E[2] → E` | `P(2x,3y) = 6P(x,y) = P(x,6y)`; `([2] × j)*P = (1 × 2j)*P = 0`. | Directions and kernel restriction agree. | None |
| 1.1(f), representing criterion | Pull P back along `[2] : E → E` | A classifier of P through `2P` would give `[2]g = 1`, hence `4 deg(g) = 1`. | Impossible; universality detects isomorphism rather than isogeny. | None |
| 1.1(g), tangent module and scalar action | `𝔾_m`, scalar a; `μ_p` over an `𝔽_p`-algebra | `(1+bε)(1+cε)=1+(b+c)ε`; `ε↦aε` gives `1+abε`. In `μ_p`, `(1+bε)^p=1`, so tangent module is R, not 0. | Correct, including p=2. | None |
| 1.1(g), additivity in a homomorphism | `[2]+[3]` on `𝔾_m` | `2b+3b=5b`; product of images is `1+5bε`, image under `[5]`. | Correct. | None |
| 1.2, `finrank_cohomology_one_eq_dim` | Point, elliptic curve E, product of two elliptic curves | `0=0`, `1=1`, `2=2`. | Both inequalities and equality agree. | None |
| 1.2, hypotheses | `E × α_p`; `𝔾_a` | Künneth gives `h¹=p` against relative dimension 1 in the nonsmooth example; affine `𝔾_a` has `h¹=0` against dimension 1. | Smoothness and properness cannot be dropped. | None |
| 2.3 image, finiteness and surjectivity criteria | Inclusion `E → E²`; projection `E² → E`; zero map E→E | Inclusion: image dimension 1, kernel dimension 0, target dimension 2. Projection: image dimension 1, kernel dimension 1. Zero map: kernel dimension 1. | Both dimension inequalities and finite-kernel hypothesis exclude the wrong maps. | None |
| 2.3 flatness, dimension and fibrewise criterion | `[2] : E → E`, including characteristic 2 | Every geometric kernel has scheme length 4; source/target dimensions are 1 and 1; finite flat rank is 4 even when the geometric point count is smaller. | Scheme-theoretic formulation retained. | None |
| 2.3 killed and quasi-inverse | `μ_(p²)`; relative Frobenius of E | `[p²]=0` on `μ_(p²)`, while `[p]≠0`; `VF=[p]` on E. An inverse to F would force `p deg(g)=1`. | Rank, not geometric point count, is the relevant integer. | None |
| 2.3 degree, residue degree and composition | Point; Frobenius of E; `[2]∘[3]` | Point degree 1; inseparable function-field degree p equals rank p; `deg[6]=36=4·9`. | Positive degree and multiplicativity survive inseparability. | None |
| 2.3 and addition 5.6, étale multiplication | `[2]` on `𝔾_a/𝔽₂`; `[n]` on `𝔾_m/ℤ[1/n]`; constant `ℤ/2` | Differentials 0 and n respectively; n is a unit in the second case. On the constant group `[2]` is two copies of `id_S` into the zero component, étale but not surjective. | Hypotheses and generality correct. | None |
| JacobianChallenge supplier equivalence | `A = Spec 𝔽_p`, n=p; positive-dimensional E | Point: `[p]=id`, degree 1 and étale, but p=0 in the field. E: differential 0 and degree p², not étale. | Missing dimension condition. | R02 |
| 2.4 existence and dimension, `exists_dual` | Point; E; E₁×E₂ | Dual dimensions 0,1,2 match 0,1,2; on a product the class is `P₁+P₂`. | Existence and product compatibility agree. | None |
| 2.4 swap, `isUniversalPairing_swap` | Poincaré class and its transpose | Double transpose is P; the two classifying composites are `1_D` and `1_A`, not `[2]`. | Biduality has the intended direction. | None |
| 2.4 polar, `exists_polarisation` | E, `L=O(0)` | `t_a*L=O(−a)`; `φ_L(a)=O(−a−0)`. Replacing a by −a changes the degree-zero point to its inverse. | Mumford sign agrees with A2.3. | None |
| 2.4 diagonal and cube | E, L=O(0); L=O(a) with 2a≠0 | Diagonal degrees `4−2=2=1+1`; general cube gives `[2]*L=3L+[-1]*L`, not 4L. The latter would force `O(−a)=O(a)`. | Symmetry is not inserted into the general cube statement. | None |
| 2.4 row injectivity and torsion | Distinct t,0 in E[2], char≠2 | `O(t−0)≠O`, but `2·O(t−0)=0`; the corresponding point satisfies 2t=0. | Nonzero torsion rows are preserved. | None |
| 2.4 universality and its characterization | P; 2P; zero pair on `(E,Spec k)` | P has unique classifiers; 2P would require `4 deg(g)=1`; zero pair cannot classify the nonzero Poincaré class. With two universal pairs, uniqueness gives `hg=1`, `gh=1`. | The simple predicate is equivalent to duality, not a stand-in. | None |
| 2.4 descent, `isUniversalPairing_of_baseChange` | K=k; 2P after any field extension | Identity base change returns P; degree of `[2]_K` remains 4 rather than 1. | Nonduality is not lost after extending the field. | None |
| 2.4 split and multiplication | Zero abelian variety; E⊂E² | Point: n=1 and identity retraction. Product inclusion: first projection gives `ri=1`. For E, `[2]` has rank 4; for point, rank 1. | Cited statements include the degenerate case. | None |
| 3.5(a), repaired zero iterate | Cartesian c along id; `𝔾_m`; `𝔾_a` | n=0: `F=c⁻¹`, `V=c`, composites 1, rank 1. n≥1: `𝔾_m` has `F(z)=z^(pⁿ)`, V=id; `𝔾_a` has V=0 and `[pⁿ]=0`. | The source range and separate zero case now agree. | None |
| Addition 6.19, uniqueness | `α_p/𝔽_p` | F=0=[p], so both V=0 and V=id satisfy VF=[p]. | Smoothness is necessary for the uniqueness claimed there. | None |
| 3.5(b′), `exists_verschiebung_adjunction` | n=0; n=1 and y′=Fy | n=0 both sides P. n=1: `P(x,VFy)=P(x,py)=pP(x,y)`; other side `P′(Fx,Fy)=Frob*P(x,y)=pP(x,y)`. | The equality is tested after the fppf cover; the descent-character argument supplies cancellation. | C01 concerns notation only |
| 3.5(c′–d), `exists_verschiebung_isogeny` | g=0; n=0; elliptic curve, p=2 and p=3 | Ranks 1,1; at n=1 ranks of F,V are 2,2 or 3,3, products 4 and 9 equal ranks of `[p]`; at n=2 ranks 4 or 9. | Formula p^(ng), duality and inseparable degrees agree. | None |
| 3.6(a–b), two laws and bends | Trivial line, l=r=0; flip twice | Associativity and interchange give `0+0=0+0`; flip reverses a gauge's sign, twice gives `−(−v)=v`. | Equations have consistent orientations. | None |
| Addition A2.12, normalization and uniqueness | Trivial line with frame u; constant X=Y=ℤ | Normalized partial scalar u sends u to u⊗u. On ℤ×ℤ, `u^(mn)` is 1 at (0,0) but equals u at (1,1). | Properness of abelian schemes excludes the extra automorphisms. | None |
| 3.6(d), lifting and split rows | Trivial line; line O(1) on ℙ¹; Y=𝔾_m | Trivial frame torsor has a section. A global frame of O(1) would identify degrees 1 and 0, impossible. Split rows for `𝔾_m` have sections `(y^a,y)`, distinct for a=0,1. | Triviality, not merely local triviality, is the lifting condition; uniqueness needs Hom(Y,Gm)=0. | None |
| 3.6, zero-dimensional row | A=D=S=Spec 𝔽₃ | `E=𝔾_m`, `#E(𝔽₃)=2`, whereas `#0(𝔽₃)=1`. | The Check is false. | R01 |
| 3.6(e), row and boundary sign | y of order 3; push-out by c of order 3 | Scaling frames gives weight-one line `L_y⁻¹=L_(−y)`; hence row is E_(−y). In the push-out `(1,h)∼(c(h),0)`, so s restricts to c and `β(∂c)=c`. Thus realize uses y=−∂c, not ∂c. | Consistent with A3.5, A7.2 and A7.10. | None |
| 3.6(e), divide and realize at units | n=1 and n=−1 | A[n]=0, boundary groups 0, roots z=y and z=−y respectively; realize has y=0. | No division by zero; nonzero n retained. | None |
| Addition A3.14, repaired descent | id; `[2]` on E; supersingular Frobenius over k[t]/t² | Kernel 0 gives one trivial bundle; E[2] gives four characters/four bundles. `(1+th)(1+th′)=1+t(h+h′)` gives a nontrivial infinitesimal character. | Effective descent and rank-one descent cover reduced and nonreduced tests. | None |
| 3.7, `isClopen_dualityLocus`, A1.10/A2.11 | id; `[p]` on E/ℤ_(p); disjoint union E and point | Loci S, ∅ (degree p² on both fibres), and the point component for `[2]`. | Open and closed in all proper cases; dimension may vary by component. | None |
| 3.7, hypotheses and base change | `[p]` on `𝔾_a/ℤ_(p)`; empty base; a field extension | Nonproper example has locus `{generic point}`, whose closure is all of S. Empty base gives ∅. Extending a field preserves degrees 1 and p². | Properness matters; every base change into the stated locus remains dual. | None |
| Addition 3.15, noncommutative input | GL₂, dual numbers; zero ring | `(I+εM)(I+εN)=I+ε(M+N)` in both orders; over the zero ring the tangent module and Hom module are both zero. | The tangent kernel is commutative even when G is not. | None |

For A1.10 closedness, the specialization argument was also followed: the inverse over the fraction field of a DVR extends by A1.8(2), and uniqueness gives both composites equal to the identity on the whole DVR. Its special fibre therefore has degree one and inverse, not merely a bijection on points. The approximation step is local on the base and descends the finitely presented group data before applying that argument.

### Supplier citations

The table resolves the needs of all seven sections and the cross-roadmap needs of all eight additions. Main means the content repository's supplied main commit `eb0509922b87`; the two new DivisorClasses roadmaps were read at their supplied open heads. A section in an addition is part of this package's delivery, not an absent prerequisite. Sections grouped in one citation below were each opened.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | Yes, PR 8589, b7db0ce | Yes | Points, line classes, representing predicate, its faithfulness and universal property. |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | Yes, PR 8015, a9f7fc6 | Yes | Projectivity and the statement-file duality predicate. |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | Main | Yes | Native abelian schemes; universal functions; rigidity; dual; Pic⁰ criterion. |
| 1.1 | JacobianChallenge §§E.2 and E.4 | Main | Yes | Projectivity and dual homomorphism. |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | Main | Yes | Scheme points and dual-number tangent modules, with the differential comparison. |
| 1.1 | SchemeAndStackFoundations Layer 3, §3.15 | Addition present | Yes | Group-scheme tangent kernel, without affineness. |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | PR 8589 | Yes | Representability and Lie/H¹ comparison. |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | Main | Yes | Smooth dual of the same relative dimension. |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | Main | Yes | Flat surjections, multiplication, degrees, abelian image. General target uses the next supplier. |
| 2.3 | GroupSchemesOverABase §4.9 | Main, line 806 onwards | Yes | Faithfully flat/closed-immersion factorization for the finite-type homomorphisms used here. |
| 2.3 | GroupSchemesOverABase Layer 5, §5.6 | Addition present | Yes | Étaleness over an arbitrary base when n is a unit. |
| 2.3 | ModularCurves §§0.2 and 0.10 | Main, lines 379 and 1149 | Yes | Killed by rank and fppf quotient exactness. |
| 2.3 | JacobianChallenge §E.7 | Main, line 1040 | Yes for the section's use | The separate supplier summary overstates the iff; R02. |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | PR 8589 | Yes | Representing objects, existence, tangent comparison and splitting. |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | PR 8015 | Yes | The formal statement's duality predicate. |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | Main | Yes | Dimension; cube; duality; Mumford class; ample polarization; NS; multiplication; reducibility. |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2, §A2.11 | Addition present | Yes | Fibrewise universal class versus the relative classifying isomorphism. |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | Main | Yes | Cube, projectivity, dual variety and polarizations. |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | Main | Yes | Units, duality/base change, characters of kernels and degree of a dual isogeny. |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3, §A3.14 | Addition present | Yes | Descent-character cancellation, including infinitesimal kernels. |
| 3.5 | ShimuraCompactifications §6.18 | Main, line 2229 | Yes | One-fold F and V for flat finitely presented commutative groups. |
| 3.5 | ShimuraCompactifications Layer 6, §6.19 | Addition present | Yes, n≥1 | The zero iterate is now handled separately. |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | Main, line 526 | Yes | V as dual Frobenius, agreement, base change and degree. |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | Main | Yes | Universal functions; rigidity; duality; biextension identities; characters; extensions by tori. |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2, §A2.12 | Addition present | Yes | Partial laws, frames, operations and lifting. |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7, §A7.10 | Addition present | Yes | Boundary, division and realization, with the sign recomputed above. |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | PR 8589 | Yes | Duality survives field extension. |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2, §A2.11 | Addition present | Yes | Clopen classifying-isomorphism locus. |
| A1.10 addition | SchemeAndStackFoundations §0.9 | Main, line 767 | Yes | Noetherian approximation, finitely presented objects and morphisms. |
| A2.12 addition | SchemeAndStackFoundations §1.15 | Main, line 3473 | Yes | Multiplicative-group torsors and their section criterion. |
| A3.14 addition | SchemeAndStackFoundations §§1.1 and 1.15 | Main, lines 2712 and 3473 | Yes | Effective module descent and the torsor definition now have separate citations. |
| A3.14 addition | AlgebraicModuliForArithmeticGeometry §3.1 | Main, line 1062 | Yes | Finite locally free descent preserves rank one. |
| A7.10 addition | SchemeAndStackFoundations §§2.9 and 2.9a | Main, lines 5215 and 5271 | Yes | Gm as an abelian sheaf and Ext in the larger coefficient universe. |
| 5.6 addition | SchemeAndStackFoundations §§3.8 and 4.1 | Main, lines 7279 and 7345 | Yes | Invariant differentials, torsors of lifts and formal étaleness. |

The additions' internal supplier citations also resolve: A0.3, A1.1, A1.2, A1.8(2), A2.2, A2.3, A3.1, A3.5 and A7.2 in AbelianSchemesAndArithmeticModuli; §6.18 in ShimuraCompactifications; §3.8 in SchemeAndStackFoundations. A2.11 additionally uses the delivered A1.10. A7.10 uses Mathlib's abelian-category Ext, not an unowned bespoke extension theory. The provenance-only inputs resolve to AlgebraicModuliForArithmeticGeometry §7.2 (`universal_functions`, line 8878), EllipticSurfacesAndUniruledness §0.4, and the renamed resolution and assembly sections listed in the filed comparison below; they are not new native hypotheses.

The mechanical checks returned:

```text
depcheck: 178 roadmaps, 1072 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward edge, cycle, undeclared gap, sorry-valued data or `set_option`. The eight addition records correspond to eight units; their suppliers are on main, and their subjects and numbering fit the ends of the specified layers. They preserve general bases, nonreduced schemes and characteristic-prime kernels. No computational algorithm is planned. `metadata.toml` correctly has `core = true`.

### Pins, duplication and Lean acceptance tests

The principal native declarations inspected at the pins are recorded here with their actual file locations. Paths beginning `Mathlib/` and `TauCeti/` are relative to the respective pinned library repositories.

| Object used | Declaration and location | What it supplies, and what it does not |
|---|---|---|
| Groups and commutativity | `CategoryTheory.GrpObj`, `Mathlib/CategoryTheory/Monoidal/Grp.lean:43`; `IsCommMonObj`, `Monoidal/Mon.lean:1219`; `IsMonHom`, same file, line 212 | Group structure, commutativity, and preservation of unit/multiplication are distinct. |
| Native abelian varieties | `AbelianVariety`, `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:78`; `ofGeometricallyIntegral`, line 227; `smooth`, line 110; `isCommMonObj`, line 131 | Proper geometrically integral group object; commutativity and smoothness are derived. No chosen polarization. |
| Native abelian schemes | `AbelianScheme`, `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72`; `baseChange`, line 122; `toAbelianVariety`/`ofAbelianVariety`, `AbelianScheme/AbelianVariety.lean:78` and 64 | Proper, smooth, geometrically connected fibres; neither a globally projective embedding nor a chosen ample line is a field. |
| Tangent dimension | `AbelianVariety.finrank_tangentSpace_eq_dim`, `TauCeti/AlgebraicGeometry/AbelianVariety/TangentSpace.lean:197` | Dimension of the tangent space; not the H¹ theorem. |
| Native isogenies | `AbelianScheme.isIsogeny_iff_isFinite_and_surjective`, `TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny.lean:52`; `AbelianVariety.IsIsogeny`, `AbelianVariety/Isogeny/Basic.lean:61` | General-base finite-surjective criterion is cited, not re-proposed in Lean. |
| Image and flatness | `AbelianVariety.image`, `toImage`, `imageι`, `toImage_imageι`, `TauCeti/AlgebraicGeometry/AbelianVariety/Image.lean:51`, 81, 76, 116; `flat_of_surjective`, `AbelianVariety/FaithfullyFlat.lean:59` | Native target is another abelian variety; the README's arbitrary commutative target uses GroupSchemesOverABase §4.9. |
| Dimension criterion | `AbelianVariety.isIsogeny_of_surjective_of_dim_eq`, `TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Dimension.lean:31` | Equality version is supplied; the inequality formulation first proves equality. |
| Killed by rank and quasi-inverse | `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, `TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean:118`; `factorisationDual`, `GroupScheme/Isogeny/FactorisationDual.lean:85`, with composites at 91 and 109 | Constant-rank, finite locally free hypotheses and both composites are retained. |
| Degree | `TauCeti.GroupScheme.degree`, `degree_eq_finrank`, `degree_pos`, `finrank_hom_hom_left`, `degree_comp`, `TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean:91`, 104, 114, 142, 150 | Rank of the kernel over the base; rank at every target point when surjective; multiplicativity. These are citations. |
| Picard class and Mumford sign | `LineBundleClass`, `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50`; `pullback`, `LineBundle/Functoriality.lean:644`; `pairing`/`ParallelogramLaw`, `LineBundle/GroupPairing.lean:65`, 124; `mumfordClass`, `GroupScheme/Mumford/Class.lean:36` | Skeleton of invertible sheaves, with pullback. The general-base pairing includes the zero-section factor. Parallelogram symmetry is stronger than the unsymmetric cube identity. |
| Frames | `AlgebraicGeometry.Scheme.Modules.frameTorsor`, `TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.lean:340`; action at 184–195 | Unit action is inverse precomposition. It supplies a sheaf torsor, not a biextension with partial laws and a represented row group. |
| Frobenius | `Scheme.iterateRelativeFrobeniusCommGrpHom`, `TauCeti/AlgebraicGeometry/Frobenius/Twist.lean:321`; `Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `Frobenius/Smooth.lean:95`; `iterateFrobenius_pullback`, `Frobenius/Product.lean:41` | Iterated F and one-fold rank. `AbelianScheme/Frobenius.lean` supplies finite-field power Frobenius, not general-base Verschiebung or the pairing adjunction. |
| Elliptic special cases | `EllipticCurveGeom.verschiebung`, `TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Frobenius/Isogeny.lean:94`; `etale_mulBy_left_of_forall_intCast_ne_zero`, `Geom/MulBy/Etale.lean:45` | Dimension-one special cases; neither proves the arbitrary-dimensional headline in one lemma. |
| Affine tangent kernel | `TauCeti.tangentKer`, `derivationLinearEquivTangentKer`, `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean:502`, 685; `FunctorOfPoints.tangentSpace`, `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean:61` | Existing affine/functor carriers; addition 3.15 compares the kernel of a general group scheme with its invariant cotangent module. |
| Descent and fibrewise flatness | `descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`, `Mathlib/AlgebraicGeometry/Morphisms/FlatDescent.lean:94`; `Scheme.Hom.flat_of_flat_pullback_fiberι`, `TauCeti/AlgebraicGeometry/Morphisms/Flat/Fiber.lean:153` | fpqc descent of isomorphisms; fibrewise flatness with finite, locally finitely presented f and flat source over the base. |
| Proper maps | `IsFinite.of_isProper_of_locallyQuasiFinite`, `Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean:373`; `isCommMonObj_of_isProper_of_geometricallyIntegral`, `Mathlib/AlgebraicGeometry/Group/Abelian.lean:131` | Proper/quasi-finite finiteness and commutativity at exactly the hypotheses used. |
| Base change and biproduct | `Over.mapPullbackAdj`, `Mathlib/CategoryTheory/Comma/Over/Pullback.lean:70`; `Limits.isBilimitOfTotal`, `Mathlib/CategoryTheory/Preadditive/Biproducts.lean:89` | Correct counit direction and the total-identity criterion, respectively. |

The main `Suggested.lean` elaborated using the prescribed `lake env lean` command from the pinned content checkout: eight `declaration uses sorry` warnings, no errors or other warnings. The A1.10 Lean unit, appended unchanged to the supplier's existing `Suggested.lean` on a separate copy, also elaborated, with only `sorry` warnings. No source file was edited to make either pass.

All thirteen declarations were then checked with `#check @name`. The five simple definitions and eight theorem types agree with the README. In particular, field and algebra instances, the characteristic equation, prime hypothesis, the two `IsCommMonObj` instances in adjunction, and `SmoothOfRelativeDimension g` in the rank theorem remain in the elaborated types. The field universe is shared as stated. All thirteen names presented as this package's own appear in both README and Lean.

Each of the eight sorried theorems was tested on a separate copy with `simp`, `rfl` and `infer_instance`; none closed. An additional `exact?` pass produced no proof but encountered a search-database error, so it is not evidence of an exhaustive lemma search. The near matches above were instead compared by reading: they provide only constituent or special-case results, not any of the eight full headline conclusions. There is no boundary-case theorem or README Check padded into the Lean file.

Headline coverage is explicit: H¹ dimension is `finrank_cohomology_one_eq_dim`; existence/universality, exchange, polarization and descent of duality are the four §2.4 theorems; the two arbitrary-base Frobenius–Verschiebung statements are the two §3.5 theorems; the clopen locus with arbitrary base change is `isClopen_dualityLocus`. The module docstring names the two extension criteria and explains the missing biextension/row-extension carriers; it also names the relative dual comparison and actual dual homomorphism, whose dual abelian-scheme carrier is absent at the pins. The pins' frame torsor does not fill those gaps. The suppliers' unimplemented target signatures cannot be imported as pinned modules.

Object searches covered the pinned libraries, main roadmaps, the board package index and the available open roadmap heads. The supplied overlap list has no second copy, dropped cited id, revision-only id, conflicting edit of this roadmap, or competing addition of one of its ids. The three open revisions of AbelianSchemesAndArithmeticModuli (PRs 5447, 6719 and 6810) retain the same relevant ownership: relative dual/Poincaré objects, Mumford identities and torus extensions. They do not supply the eight new units. DivisorClassesOnSurfacesOverFiniteFieldsPartII owns representing predicates, Picard representability and tangent comparison; PartIII concerns descent and resolution. The native universal-pairing characterization here is distinguished from constructing those suppliers' objects. AbelianSchemesAndArithmeticModuli §A4.4 states exterior coherent cohomology, not the standalone native H¹-rank theorem in this Lean file. No duplicate ownership requiring another finding was confirmed.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, AbelianSchemesAndArithmeticModuli (main and PRs 5447, 6719, 6810), TateShafarevichFiniteness and ModularCurves. Shared objects: representing Picard predicates and field tangent comparison → DivisorClassesOnSurfacesOverFiniteFieldsPartII; relative dual, Poincaré bundle, Mumford map, isogeny theory and torus extensions → AbelianSchemesAndArithmeticModuli; elliptic moduli and their special duality → ModularCurves. Tate–Shafarevich finiteness and PartIII descent/resolution are not owned by this package. The results-and-headings closest-roadmap list was empty.

### Downstream use

The checks below take the duality headline from the Summary and filed §4, and the two general-base interfaces from the Summary and downstream-consumer discussion. The eight native headline signatures themselves test the available carriers; the extension interface is deliberately left in the README until its supplied carriers exist.

Downstream use: duality of an abelian variety, 7 clauses: arbitrary-field abelian variety → pinned `AbelianVariety` and §1.1(a); a line class on the product → pinned `LineBundleClass`; biadditivity → `IsBiadditive`, §1.1(b); universal classifier → `IsUniversalPairing` and §2.4(characterisation); existence and equal dimension → §2.4(existence, dim), supplied A2.1/A2.2; exchange and polarization → §2.4(swap, polar), supplied A2.2/A2.3; descent under every field extension → §2.4(descent) and pinned fpqc isomorphism descent. These are the four native §2.4 Lean targets.

Downstream use: extension division and realization, 6 clauses: abelian schemes and dual pair over S → §1.1 and §2.4(comparison); biextension with specified frame action → §3.6(a), addition A2.12; row group and projection → §3.6(d), A2.12; nonzero n and A[n] → A3.2/A3.5; lift of A[n] implies a division point → §3.6(e), A7.10(2); each character gives a torsion row and lift over [n], with restriction c → §3.6(e), A7.10(1,3), using y=−∂c. All clauses have providers; R01 corrects only the stated zero-case evaluation.

Downstream use: clopen duality locus, 6 clauses: arbitrary S and abelian schemes A,D → pinned `AbelianScheme`; biadditive P → §1.1(b); residue fibres and their class → `fibreAt`, `pairingBaseChange`, `Scheme.fromSpecResidueField`; fibrewise universality equals isomorphy of the classifier → §2.4(characterisation, comparison), A2.2; open and closed → delivered A1.10/A2.11; every T→S with image in the locus is dual → §3.7(b), base change of the classifier and field descent. All are expressed by `isClopen_dualityLocus`; it takes no Noetherian or characteristic restriction.

### Filed text

The comparison is with the filed text of board issue 45396. The accepted correction of its §1 zero-group pairing Check is retained. No filed headline or formal-proof status was replaced by a conditional substitute. The native general forms are accompanied by the filed locally Noetherian, affine or field specializations.

| Filed section | Package location | Disposition |
|---|---|---|
| §1 | §1.1, Conventions and provenance | Reworded; native coverage cited to Tau Ceti/JacobianChallenge; the earlier zero-group pairing Check remains `corrected: F01` from the design repair. The last adjoint clause and relative comparisons remain explicitly arguments here, not claims of external formal proof. |
| §2 | §1.2 | Both inequalities and equality retained; upper/lower formal statuses and their different inputs retained. |
| §3 | §2.3 | Fourteen fields carried; existing pinned statements cited by declaration, general target image kept distinct. |
| §4 | §2.4 | Sixteen fields carried. Split is cited to PartII §3.6(b), multiplication to A3.2. Characterization by universal biadditive classes is an addition, not a replacement of the filed duality. |
| §5 | §3.5 | Filed (a), (b), (c) retained; arbitrary-base (b′), (c′) and iterated duality stated beside them. The iterate-zero repair makes the coordinate identification precise. |
| §6 | §3.6 | Coordinates, bends, classes, rows, divide and realize retained with the recorded statuses. Its false zero-row Check is the subject of R01; no fidelity departure is charged for carrying it. |
| §7 | §3.7 | The original prime-characteristic locally Noetherian open-neighbourhood statement remains (a); the clopen arbitrary-base form is separately (b). |
| Additions 1–8 | Eight addition records and units | 1→A1.10; 2→A2.11; 3→A3.14 and HodgeTateAndCanonicalSubgroups §0.27; 4→ShimuraCompactifications §6.19; 5→A7.10; 6→GroupSchemesOverABase §5.6; 7→A2.12; 8→SchemeAndStackFoundations §3.15. The descent citation correction implements the previous F01. |

The filed citations follow their actual texts: the filed DIV-II §§1, 2, 3, 4, 6 are PartII §§1.1, 1.2, 2.3, 2.4, 3.6; the top's §§1(a), 3(b), 5(b), 12(a) are its §§10.1, 10.4, 10.6, 10.7; the resolution implication is ResolutionInPositiveCharacteristic §8.1. The named later family members remain planned consumers, not suppliers. Scope, statuses, instance arguments, conventions, manuscript discussion and the conditional function-field BSD end goal were compared as well.

Filed text: 7 sections compared, together with 8 supplier additions and the introductory/status paragraphs; departures: none.

### Beyond the filed text

The package adds the clopen strengthening of the two loci, explicit arbitrary-base Frobenius adjunction and degree, the native universal-pairing characterization, eight native headline signatures, and separating Checks. The source-derived class statements and original special cases remain. These additions were included in the mathematical and supplier audits above.

Source independence: 19 comparison passages across 4 readable sources; no copied prose or reused table/figure found. In the provenance/reference locator inventory, OAI26lib has the largest share: 69 source-file mentions out of 78 entries (69 formal files, 5 manuscript locators, 2 EGA corollaries, 1 Stacks tag, 1 SGA exposé). Its file-tree organization was compared: the roadmap's three layers serve objects/H¹, field duality, then relative applications, with needs forcing 1.1→1.2/2.3→2.4→3.5–3.7. This is not a source chapter sequence. SGA7VII was not readable.

Research link: The dual, Frobenius–Verschiebung and biextension interfaces support the function-field BSD route in OpenAI (2026), OAI26lib. OAI26TCD Proposition 13.2 and §13.2.2 use polarizations and the Poincaré biextension. This connection rests on the README's stated goal and the source passages and assembly terms read here.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OAI26lib source. The field is algebraic geometry. Its classes carry the filed headlines; its assembly and OAI26TCD connect them to function-field BSD. Native abelian schemes, line classes and cohomology provide the lowest rung at the pins.

## Not verifiable

- The extra `exact?` padding probe hit an unknown search-index constant, `CategoryTheory.Functor.sectionsEquivOfInitial`, and one goal reached the default heartbeat limit. This affects that optional search probe, not the successful elaboration or the separate `simp`/`rfl`/`infer_instance` probes. No option override was used; exact-lemma candidates were compared at the pin by reading.
- SGA7VII, SGA 7 I, Exposé VII, remains `uncertified` in the manifest. Its text was not available through the settled source access. Its attribution of the biextension notion was not checked against the book; no new request was made. A2.12 gives its own definition and derives its abelian-scheme assertions from the cited suppliers.
- The external OAI26lib development was read as source text, not rebuilt or kernel-audited here. Its specification classes, selected implementing declarations and assembly terms support the statuses reported above; the review does not certify the entire external development.
- Supplier theorems that remain roadmap targets were checked as specifications with their hypotheses and mathematical applications, not treated as proved Tau Ceti declarations. The package's imports use only the pinned libraries.

Automatic checks set aside as false positives: the unresolved-name leads for AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10 and SchemeAndStackFoundations §3.15 refer to the actual delivered additions, not missing supplier sections. The dependency and section gates themselves reported no defects.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TCD are author-hosted source material. `packages/AbelianDualityAndLifting/sources.toml` records Apache-2.0 with the appendix copyright placeholder unfilled; the earlier licence question remains for the maintainers.
- Reuse: §§2.3 and 2.4 retain the fourteen- and sixteen-field selections of OAI26lib's specification classes, as filed, expressed in prose. The native Lean theorem names, binders and predicates do not reproduce those external signatures wholesale.
- Not tested: SGA7VII, LNM 288, Exposé VII, is the settled unread reference. Its wording and arrangement were not compared; it is not the source with the largest locator share.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "80ee29ab380a17de8e7a107411ed4cd41424e642", "job": "REV-PKG-AbelianDualityAndLifting~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
