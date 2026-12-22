<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7934894654 -->
Review (codex) of 2ccd043

Verdict: needs_changes

**Source independence:** 24 passages compared with 5 sources; no copied exposition found. Largest share: OAI26lib, 30 of 30 numbered-target locator paragraphs (each may name several declarations). Its file/import organization and OAI26TCD's printed contents were compared: the layer grouping is mathematical and its order is forced by the cited dependencies, not a chapter-by-chapter transcription.

**Research link:** OpenAI (2026), OAI26lib Assembly/TateSurface.lean, supplies GeometricDeformation to the formal surface-exclusion term; OAI26TCD Introduction and §§8–10 place the geometric construction in a proposed proof of the Tate conjecture for divisors and function-field Birch–Swinnerton-Dyer. This is the connection stated in the README and verified in those sources.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers OAI26lib's formal geometric deformation, transport and depth constructions despite the non-refereed source. The subject is algebraic geometry. The assembly explicitly uses these constructions for the surface Tate statement. Native schemes, invertible sheaves and étale cohomology exist at the pins; the intervening comparisons are named supplier work.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Part II prerequisite citations omit the section signs needed to preserve their dependency edges.

   The scheduler cannot reliably recover the prerequisites of the construction from the bare numbers. In `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`, the Needs of 20.5, lines 643–644, cite `TwistedBundlesAndHermitianPencilsPartII 1.2` and `TwistedBundlesAndHermitianPencilsPartII 3.1`; the Needs of 25.1, lines 1263–1267, do this for all seven Part II sections. The same pattern occurs in 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and the layer Dependencies. These are real prerequisites: Part II §1.2 supplies sheets, §3.1 supplies families and gauges, and §§2.2, 2.3, 3.2 and 4.3 supply positioning, projection, the pencil and its endpoint. I read those statements in `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, at lines 275, 452, 544, 603, 682 and 919. Its accepted design is present; the problem is the citation syntax, not missing mathematics.

   Write each as `TwistedBundlesAndHermitianPencilsPartII §1.2`, or combine a list under `TwistedBundlesAndHermitianPencilsPartII §§…`. Apply this to every Part II prerequisite and Dependencies occurrence. This preserves the same seven suppliers of 25.1 while making each edge explicit; it does not change the construction or its order. The zero-problem gate output below does not repair these omitted edges.

2. **F02** (P2) The proper-excision proof incorrectly concentrates an arbitrary bounded-below complex in degree zero.

   The proof would discard the nonzero cohomology of complexes that the theorem explicitly includes. In `packages/TwistedBundlesAndHermitianPencilsPartIII/additions/proper-excision.md`, line 18 says that topological invariance leaves the stalk only in degree zero. Take X = X′ = Spec k for algebraically closed k, g = id, Z empty, and K the complex with ℤ/2 in degree 1 and zero elsewhere. All hypotheses hold. Both K and Rg_*g^*K have H¹ = ℤ/2 and H⁰ = 0; neither is concentrated in degree zero. The square is nevertheless homotopy cartesian.

   Replace the end of that sentence by: “topological invariance identifies this derived stalk with the complex K_x̄.” Equivalently, say that it introduces no additional higher direct images, without moving K's own degrees. The displayed example then gives the identity on H¹ as required. Keep the full D⁺ theorem; Stacks, Étale Cohomology, Lemma 105.1, tag 0EW5, explicitly works with a bounded-below complex (lines 10989–11015 of StacksEtale).

3. **F03** (P2) A constant dilated family need not have a travel over a base curve without rational points.

   The cost-zero example asserts existence where there may be no evaluation. In the Check of 20.4, `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`, lines 605–607, a constant family over a base curve C is said to have a travel; the assertion is repeated in the Layer 2 Examples, lines 926–927. Conventions (ii) and 20.3 require an evaluation to lie over a k-point, and 20.4 requires e ≥ 1. Let k = ℝ and C be the smooth projective conic u² + v² + w² = 0. Then C(ℝ) is empty. The constant family has Δ = O and deg Δ = 0, but it has zero evaluations and hence no travel.

   Panels over ℝ do exist, so this is not an empty family of counterexamples. On P¹ × P¹ take H = H_x = O(1,1), x = s₀t₁ − s₁t₀, y = s₀t₁ and w = (s₀ − s₁)(t₀ + t₁). The boundary is the diagonal; y and w restrict to st and s² − t², with the four distinct real zeros 0, ∞, 1, −1. They have no common zero, give degree d = 2, and interpolation on the affine open where y + w is nonzero supplies the split marks. Its constant family over C supplies the asserted hypotheses.

   Qualify the Check by “If C has e distinct k-points, with e ≥ 1”; choose φ at one of them. Qualify the repeated example by C(k) nonempty, or retain the same e-point hypothesis. Then deg Δ = 0 ≤ 0·e verifies precisely the claimed cost. The real conic is a useful negative control and does not require narrowing the general definitions to algebraically closed fields.

**Summary.** Three local fixes are needed: make the Part II prerequisite citations machine-readable, correct the degree claim in the proper-excision proof, and supply the rational-point hypothesis in the constant-family travel example. The headline statements and their source locators survived the mathematical checks, and the Lean file elaborated without warnings. There are two small corrections and no format notes.

## C01 — Two independent additions use SchemeAndStackFoundations §5.14.

The second to merge renumbers its addition and its citations. This package's `additions/dilatations-of-a-section.md`, line 1, assigns 5.14 to dilatations. Pull request 6898 assigns 5.14 to Segre classes of cones and closed subschemes in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9849; that text also occurs in `packages/DonaldsonThomasTheoryDictionary/additions/segre-class-of-cone.md`, line 1. The objects differ. This is a numbering collision, not a reason to import Segre classes or to make dilatations depend on that revision.

## C02 — The description of the formal library's `Reg` predicate confuses a section with a nonzerodivisor.

The locator note of 21.1, `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`, lines 670–672, suggests that the source's Sprout only lifts nonzerodivisor sections. In OAI26lib, `NumberTheory/Transcendence/Geo/Proj/Line.lean`, `LineBundle.RegAt` and `Reg` mean membership in the line-bundle sheaf inside its ambient functions; `regAt_zero`, lines 95–98, explicitly includes the zero section. In `SurfaceDeformation/SproutExists.lean`, `sprout_exists` separately assumes pointwise `IsRegular` for x and δ. Thus `Reg` itself is not the regular-section convention of this README.

Replace the note by: “The source represents sections by ambient functions satisfying its sheaf-membership predicate Reg; Sprout's lifting property ranges over sections in that sense.” The distinction asserted again in the locator of 22.3, lines 838–839, should refer to this representation, not to a smaller class of geometric dilatations. For the zero section of O on Spec ℝ, Reg is true and the nonzerodivisor condition is false, which separates the two meanings immediately. This corrects the source description; the all-test-scheme definition of 21.1 remains.

## Verified sound

The review covered all 30 numbered targets, their Checks and proof routes, the conventions and summary, the three supplier additions, and the ten numbered sections of the filed text. There was no preceding package review and no maintainer note to adjudicate. No copied source passage, executable algorithm, sorry-defined data, `set_option`, machine path in the package text, or competing ownership of a headline construction was found. `core = true` agrees with the algebraic-geometric subject.

The examples below are calculations, not proofs of the general targets. Unless a row says otherwise, k is algebraically closed and Λ = ℤ/n with n > 1 invertible in k. Cohomological degrees are cohomological, not homological. Zero coefficients n = 1 were also checked wherever allowed; in particular they do not remove the geometric existence clause of sufficiency.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: relative pairs and root data | P¹ with {0}; n = 5, u = 2 | id sends {0} into {0,∞}, but not conversely; (ζ∘2)_*⁻¹c₁(O(1)) = 3c₁^ζ(O(1)), whereas the wrong convention gives 2c₁^ζ(O(1)) | Correct direction and inverse scalar; at n = 2 the sign test cannot distinguish ±1 | None |
| 17.1 marked cover | identity cover of P¹, U = A¹, m = ∞; U empty | W = A¹ ∪ {∞} = P¹; for empty U, W = {m} is not open in a curve | The good open is genuinely needed | None |
| 17.2 extension | constant pair (P², smooth conic) over P¹; n = 2 | H²(P²,conic;Λ) = ker(Λ →[×2] Λ) = Λ; pullback along projection then evaluation is 1_Λ | Surjectivity holds for the stated relative group; for n = 1 both groups are 0 | None |
| 17.3 one affine fibre | (P²,line), (P²,conic), (P²,empty) | complements A² and the principal affine conic complement have dimension 2; H⁰_c = H¹_c = 0; P² itself has H⁰_c = Λ | Affineness is not automatic | None |
| 17.4 excision on a curve | normalization P¹ → nodal cubic Y | H¹(Y)=Λ → H¹(P¹)=0 is surjective; H²(Y)=Λ → H²(node)⊕H²(P¹)=0⊕Λ is the identity | Both directions of the claimed low-degree conclusions agree | R02 concerns the more general supplier proof only |
| 17.5 curve-zero restriction | reduced curve and a square-zero thickening; nodal cubic; conic in P² at n=2 | étale cohomology of the thickening equals that of its reduction; normalization has H¹=0 while the node contributes H¹(Y)=Λ; the hyperplane class restricts to 0 on the conic but to 1 on a line | Nilpotents do not affect the result; testing only one curve would fail | None |
| 17.6 punctured-curve sheaf | constant Λ; pushforward along connected double étale cover of G_m | constant case Γ=Λ → F_m=Λ is identity; double-cover case globals Λ → stalk Λ² is diagonal, missing (1,0) | Constancy off the point is essential; the nonconstant example is excluded | None |
| 18.1 finite-field descent | identity map on (P²,conic), k = algebraic closure of F₃, n=2 | relative H²=F₂; its image is generated by the hyperplane class; restriction to a line is 1, so curve-zero subgroup is 0 and descent sends 0 to 0 | Boundary and curve-zero conditions are distinct | None |
| 18.2 general descent | same pair over an arbitrary algebraically closed k of characteristic ≠2; nilpotent boundary thickening | relative H²=F₂ before and after thickening; descent identity has kernel 0; curve-zero subgroup remains 0 | General route uses dimension ≤1 and excision, not finite-field arithmetic or coefficient invertibility | None |
| 19.1 finite-field extension | constant (P²,conic) over P¹ over algebraic closure of F₃, ℓ=2 | same relative F₂ extends by projection; restriction matrix is (1) | Source's prime-power specialization agrees | None |
| 19.2 general extension | constant pair above; lisse R² made constant on a cover | R⁰=R¹=0 over U; outgoing terms of the E₂^{0,2} edge are H²(W,R¹)=0 and H³(W,R⁰)=0; hence edge surjects | Choice of cover is before the class, as required | None |
| 20.1 paths and jets | product path, parameter t; wrong parameter t² | j=0 gives Spec(k[t]/1)=empty; j=1 gives Spec k; j=2 gives k[t]/t². For t² the first jet already has k-dimension 2 | Reduced marked fibre and jet indexing agree | None |
| 20.2 dilated families | product P×C, Δ=O, δ=1 | H⊗H_x⁻¹=O=π*Δ; deg Δ=0 | Correct untwisted case | None |
| 20.3 evaluations | product over C at a rational point c, uniformizer t_c | j-th fibre thickening has ideal (t_c^j); j=1 has length 1 on C; pullback δ=1 | Cartier multiplicity and trivialization agree; δ(c)=0 would fail evaluation | None |
| 20.4 travels | product over P¹; product over anisotropic real conic | on P¹, e=1 and 0≤0·1; on the real conic, deg Δ=0 but #C(ℝ)=0, so no e≥1 evaluations | Degree bound alone does not create points | R03 |
| 20.5 painting | constant family with ink 1; two marked points | pulled marks give matrix ((1,0),(0,1)); replacing both marks by 1 gives ((1,1),(1,1)) | Kronecker conditions exclude the wrong painting | R01 for its prerequisite syntax |
| 21.1 universal dilatation | x=v, δ=t^N; x=0, δ=t | k[t,v,u]/(t^N u−v)=k[t,u]; zero scheme k[t]; in the second case k[t,u]/(tu), whereas blowup of (t) is k[t] | All-scheme universal property is stronger data than an unqualified blowup description | C02 |
| 21.2 existence | X=A² over A¹, x=v, δ=t^N | Y=A² with y=u; quotient by y is k[t]; over t≠0, u=v/t^N; k[t,u] is flat over k[t] | Regular section, zero scheme and flatness fit simultaneously | None |
| 21.3 hull | trivial gauge and identity base change | dilatation Y=X; H⊗H_x⁻¹=O; pulled flags and marks unchanged | The good-locus identification respects the flag, not only the scheme | R01 for citations |
| 21.4 hull construction | local x=δu with ink divisible by δ | x has line H_x, u has line H_x⊗Δ⁻¹, hence H/u-line=(H/H_x)⊗Δ; marks multiplied by the stated ink quotient restore diagonal value 1 | Twisting direction and division of ink agree | R01 for citations |
| 22.1 echoes | A¹ along {0}; one point into two supported points; characteristic-p coefficients | prime-to-characteristic H²_{0}(A¹,Λ)=Λ(−1); restriction Λ²→Λ has kernel Λ in the two-point example; Artin–Schreier class t is nonzero in H¹(A¹,F_p) | Support and coefficient hypotheses are substantive | None |
| 22.2 pairs from echoes | A² with D=(u=0), support (t=0), restricting to D | H²_support(A²)=Λ(−1) → H²_{0}(A¹)=Λ(−1) is identity; cone has every cohomology group 0, so restriction on complement-relative groups is an isomorphism | Correct cone direction and relative conclusion | None |
| 22.3 depth | gauge (O,1) | δ=(r*g)^N near its zero set would give 0=unit at a zero; zero set therefore empty; all supported groups 0 | Empty support case is correctly identified | C02 source description |
| 22.4 eventual depth | x=v, δ=t^N, N≥1; approximation h=2 | Y=k[t,u], E=k[t]; supported map in degree 2 is 1 on Λ(−1), all other degrees 0; 2h+1=5 and N−h≥3 for N≥5 | Threshold precedes base change and coefficient order; no division by a zero parameter | None |
| 23.1 docks and fairness | projective quadric z²=xy−bw², characteristic ≠2 | for b≠0 simultaneous vanishing of the four derivatives forces all coordinates 0; for b=0, (0:0:0:1) is singular | Smoothness at a good fibre gives a genuine open condition, not all fibres | R01 for citations |
| 23.2 routes | product family near a rational smooth fibre | restrict to an affine neighbourhood with t=0 at the fibre; modulo t^j gives O_P[t]/(t^j) | Product path realizes the route and its jets | R01 for citations |
| 23.3 finite-field travel | constant family with distinct rational docks | choose R product, κ=0, cover identity, e=1, Δ=O; evaluation restriction is 1 on H²(P,D;ℤ/ℓ^t) for every t | Same R and κ work for all t; t=0 has group 0 but the family still exists | None |
| 23.4 general travel | finite cover degree e=3, N deg g=4, μ=2; constant family | deg Δ=e·N deg g−μ=12−2=10≤κe=12; constant family gives 0≤0 | Correct sign of the subtraction and uniform order of quantifiers | None |
| 24.1 deformation data | U=A=S a smooth panel, ν=id, m=0, c=1, κ=0 | each of 2d local-ring maps is identity; empty product of line bundles is O | Identity data satisfy the geometric definition; they need not satisfy the lattice clause | None |
| 24.2 sufficiency | n=1; m=0; n=5 root change u=2 | n=1 lattice equation 0=0; transport still asks for an existing travel; m=0 gives cπα=0; 2⁻¹=3 mod5, and 3r·c₁^ζ = r·c₁^(ζ∘2) | All quantifiers and the root-change Check agree | None |
| 25.1 geometric deformation | smallest characteristic p=2 and e=1; t=0 | d=p^e+1=3≥2 and d mod p=1; at ℓ^0=1 the lattice is 0=0 while the pencil/travel provides the nonempty geometric clause | No exclusion of p=2 or loss of the t=0 existence clause | R01 for prerequisites |
| F.2.8 proper excision addition | identity of geometric point, Z empty, K in degree 1; nodal normalization | H¹(K)=F₂=H¹(Rg_*g*K), H⁰=0; nodal difference (a,b)↦(a−b,a−b) has cokernel Λ | General theorem passes; degree-zero proof sentence fails | R02 |
| 5.14 dilatation addition | x=v, δ=t; x=0, δ=t | k[t,v,u]/(tu−v)=k[t,u], t injective; k[t,u]/(tu) has t·u=0, u≠0, so the regular-pair conclusion cannot be applied to x=0 | Flatness and regular-pair restrictions are used, not silently dropped | C01 numbering |
| A1.17 approximation addition | A=ℤ[X]/(X²−7), p=14; wrong p=2 | H contains 2X, and 14=X(2X)−2(X²−7), so h=1 works; mod7, H+J=(X), while 2 is a unit | Smooth-away-from-p condition is essential; n>2h gives positive n−h | None |

### Source sample and statuses

All fifteen selected targets were read at their locators. OAI26lib is the specified commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; its locators are declarations in files, not printed pages. No unverified-locator marker requesting an unread additional work was found. The broader 18.2 and 19.2 are correctly identified as added general forms rather than attributed verbatim to the narrower formal statements.

| target | source actually opened | comparison |
|---|---|---|
| 17.2 | OAI26lib, SurfaceTate/Transport.lean, `Cover.Extends` | Surjectivity of restriction to the selected fibre, for the pair and the fixed coefficient order. |
| 17.3 | same file, `OneAffine` | Existence of a good fibre with smooth affine two-dimensional complement. |
| 17.5 | SurfaceTate/TransportDescent.lean, `remove`, `vanish` | Normalization/induction proof of vanishing in dimension ≤1; the source's additional resolution and excision classes are resolved as supplier theorems here. |
| 17.6 | SurfaceTate/Puncture.lean, `extend`; Split.lean, `split_cover` | Extension of stalk values for a sheaf constant off the selected point; source realization versus abstract sheaf formulation distinguished. |
| 18.1 | Transport.lean, `Transport.descend`; TransportDescent.lean, `descend`, `correct` | Finite map, boundary inverse image, integral surface and curve, open isomorphism meeting boundary, invertible coefficient order, curve-zero class. |
| 18.2 | TransportDescent.lean, `descend`, `correct`, and package route | Source route, extended using general proper excision and normalization; the all-n and all-algebraically-closed-field claim is a target here, not a claim about the source theorem's binders. |
| 19.1 | Transport.lean, `Transport.lift`; TransportProof.lean, `transport` | Cover chosen uniformly for all relative classes at the fixed prime power, one marked bad point, finite-field algebraic closure as filed. |
| 20.1 | SurfaceFlags/Path.lean, `Panel.Path` and jet definitions | Smooth affine pointed base, reduced parameter, cartesian fibre; zeroth and first jet conventions checked. |
| 20.2 | SurfaceDeformation/Dilation.lean, `Dilation` | Ratio line bundle, base gauge, split flag and nonnegative degree. |
| 20.3 | same file, `Dilation.Eval` | Marked fibre and all its jets, parameter and gauge normalization, flag compatibility. |
| 21.2 | SproutExists.lean, `sprout_exists`; SproutBase.lean | Flat family, regular x with flat zero scheme, flat affine base change, regular δ; affine representing scheme, flatness and regular y. C02 concerns the meaning of Reg, not these IsRegular assumptions. |
| 22.2 | Echo.lean, `Echo.pair` | Cone/fibre comparison for the pair using the integral direct-image package. |
| 23.1 | Dock.lean, `Dock`; Fair.lean, `Fine`, `Fair`, `fair` | Dock is cartesian and painted at a good place; smooth panel and boundary give fairness locally. |
| 23.3 | Travel.lean, `travel` | Path and cost chosen before t; marked-cover construction, clipped gauge and evaluation surjectivity. |
| 24.2 | Spec.lean, `Sufficient`; Shape.lean; KummerRoot.lean and PeriodRelations/Picard/Etale.lean | Both lattice and transport clauses, every root datum and coprime exponent, digit range, fixed c and κ, and pullback in the displayed order. |

Additional headline verification: Sweep.lean, `Deep`, `eventually_deep`, gives the depth quantifiers. Bridge.lean, `GeometricDeformation.move`, and Main.lean, `deformation`, give the surface statement and its route. Assembly/TateSurface.lean, `SurfaceTate.Transport.functionBSD` (lines 165–175) and `GeometricDeformation.functionBSD` (lines 198–206), supplies the named source instances. I read the proof terms and their inputs; I did not equate a class declaration with its supplied instance.

The three added foundation statements have distinct ownership. For F.2.8, StacksEtale tags 0EW5 and 0EW3 are the actual-blowup statements, not arbitrary proper universal-homeomorphism squares; the latter is justified by the written stalk argument using F.0.4 and F.2.1, with R02's correction. For 5.14, MRR20 Definition 2.1, printed p. 3; Lemma 2.5, p. 4; Proposition 2.6, p. 5; Proposition 2.9, p. 6; and Proposition 2.16, p. 11, were read in the manifest's arXiv v4, with those printed pages. The manifest explicitly does not claim that the later journal numbering was checked; no journal-numbered locator is being certified here. The source's Cartier-test-scheme universal property and its flatness alternatives are distinguished from the package's section-representing functor and its separate flatness argument. For A1.17, Elkik §0.2, printed p. 555, defines the Jacobian/conductor ideal and its base-change inclusion; that source assumes noetherianity there. The arbitrary-base presentation criterion is derived in the addition, and approximation is imported from AdicEtaleGeometry §A1.0.4. It is not passed off as the literal scope of Elkik's paragraph.

### Suppliers and ownership

The supplier table uses full roadmap names. A range in its first column lists the sections making the same citation; the following rows resolve every cross-roadmap prerequisite in those sections, including their supporting contracts. “Main” refers to the checked content head `2905a89a5535`; the two new open roadmaps were read at the heads reported below. Part II was read in the accepted board design, not presumed to be on main. In a supplier addition, a bare section number denotes that supplier's own section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | Yes, open 7673 | Yes | Pairs, relative pullback and π; README line 726. |
| 17.4 | EtaleCohomologyFoundations Layer EC.4, proper excision | Yes, addition §F.2.8 | Yes | General square is stated; R02 corrects its proof sentence. |
| 17.4 | EtaleCohomologyFoundations §F.3 | Yes, main | Yes | Zero-dimensional separably closed fibres have no positive cohomology; finiteness/vanishing section. |
| 17.5 | SchemeAndStackFoundations §4.13 | Yes, main | Yes | Normalization resolves reduced curves over a perfect field. |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | Yes, main | Yes | Nilpotent and universal-homeomorphism invariance. |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | Yes, open 7673 | Yes | Curve-zero condition, using the curves of its Conventions (ii). |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | Yes, open 7673 | Yes | Relative long exact sequence and functoriality. |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | Yes, open 7673 | Yes | Curve-zero subgroup. |
| 18.2 | EtaleCohomologyFoundations Layer EC.4, proper excision | Yes, addition §F.2.8 | Yes | Used with constant K, not with an unstated invertibility condition. |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | Yes, open 7673 | Yes | Relative cochains and evaluation. |
| 19.2 | EtaleCohomologyFoundations §0.7 | Yes, main | Yes | Extension by zero and localization. |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | Yes, main | Yes | Finite local systems and finite étale monodromy covers. |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | Yes, main | Yes | Proper base change, including the relative construction. |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | Yes, main | Yes | Local acyclicity over the smooth locus. |
| 19.2 | EtaleCohomologyFoundations §F.3 | Yes, main | Yes | Finite constructible cohomology and smooth-proper lisse direct images. |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | Yes, main | Yes | Smooth affine compact-support vanishing below dimension, README lines 3764–3772. |
| 19.2 | SchemeAndStackFoundations §2.2 | Yes, main | Yes | Leray spectral sequence and edge maps, README line 4740. |
| 19.2 | SchemeAndStackFoundations §2.11 | Yes, main | Yes | Finite/integral direct-image exactness and base change. |
| 19.2 | SchemeAndStackFoundations §4.13 | Yes, main | Yes | Finite normalization and smooth projective curve completion in the field case used. |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | Yes, open 7685 | Yes | EB is a theorem package, not an added hypothesis. |
| 19.2 comparison | EtaleCohomologyFoundations §F.7 | Yes, main | Yes | Weak Lefschetz for smooth ample sections; comparison, not the substitute for the affine argument. |
| 20.1 | RankGapsOnThickCrosses §1.1 | Yes, open 7685 | Yes | Flag and pullback. |
| 20.1 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split flags and panels, including d≥2 and all 2d marks. |
| 20.2 | RankGapsOnThickCrosses §1.1 | Yes, open 7685 | Yes | Ratio of the flag's line bundles. |
| 20.2 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split flag over the base in degree d. |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Yes, main | Yes | Degree, additivity and finite-pullback degree formula. |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | Yes, accepted design | Yes | Sheet and cover flag; R01 repairs the citation syntax. |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Gauge, family and attached panel; R01. |
| 20.5 | RankGapsOnThickCrosses §1.1 | Yes, open 7685 | Yes | Pullback of marks. |
| 20.5 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split conditions. |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Gauge and section; R01. |
| 21.1 | SchemeAndStackFoundations Layer 5, dilatations | Yes, addition §5.14 | Yes | Universal section-representing scheme; C01 numbering. |
| 21.2 | SchemeAndStackFoundations Layer 5, dilatations | Yes, addition §5.14 | Yes | Existence and flatness in greater generality. |
| 21.2 comparison | PerfectoidQuotientsPartII §Q7.5 | Yes, main | Yes | Regular-pair affine blowup algebra, not the global line-bundle construction. |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | Yes, accepted design | Yes | Cover flag; R01. |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Family and good ink locus; R01. |
| 21.3 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split flag of the hull. |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Yes, main | Yes | Nonnegative degree from a nonzero section. |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | Yes, accepted design | Yes | Flat cover and flag; R01. |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Family and ink; R01. |
| 21.4 | RankGapsOnThickCrosses §1.1 | Yes, open 7685 | Yes | Flag and marks. |
| 21.4 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split and degree conditions. |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Yes, main | Yes | Nonnegative degree of the gauge line bundle. |
| 22.1 | EtaleCohomologyFoundations §0.7 | Yes, main | Yes | Supports, localization and Mayer–Vietoris. |
| 22.1 | PurityForFlatCohomology §0.2 | Yes, main | Yes | Étale excision, and comparison with étale supports for smooth coefficients, including constant ℤ/n. |
| 22.1 comparison | LefschetzPencilsAndVanishingCycles §2.5 | Yes, main | Yes | Prime-to-characteristic A¹-homotopy invariance. |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | Yes, open 7673 | Yes | Relative triangle and maps. |
| 22.2 | EtaleCohomologyFoundations §0.7 | Yes, main | Yes | Localization triangle. |
| 22.2 | SchemeAndStackFoundations §2.11 | Yes, main | Yes | Exact integral direct image and base change. |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | Yes, open 7685 | Yes | Exact integral direct images in EB. |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Base curves and gauges; R01. |
| 22.4 | AdicEtaleGeometry §A1.0.4 | Yes, main | Yes | Henselian approximation with regular parameter and n>2h. |
| 22.4 | AdicEtaleGeometry Layer A1, uniform approximation | Yes, addition §A1.17 | Yes | Presentation bound before every base change. |
| 22.4 | SchemeAndStackFoundations §0.12 | Yes, main | Yes | Henselization as a filtered limit of étale neighbourhoods. |
| 22.4 | SchemeAndStackFoundations §0.13 | Yes, main | Yes | Ind-étaleness and flatness of henselization. |
| 22.4 | SchemeAndStackFoundations §0.14 | Yes, main | Yes | Henselian pair formalism. |
| 22.4 | SchemeAndStackFoundations Layer 5, dilatations | Yes, addition §5.14 | Yes | Equation and regular-pair properties. |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | Yes, main | Yes | Homotopy invariance for the cylinder step. |
| 22.4 | AdicSpacesPartIII §R2.1 | Yes, main | Yes | Local flatness criterion in the noetherian finite-type situation used. |
| 22.4 | EtaleCohomologyFoundations §0.7 | Yes, main | Yes | Supports and Mayer–Vietoris. |
| 22.4 | PurityForFlatCohomology §0.2 | Yes, main | Yes | Étale excision on the constructed neighbourhoods. |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | Yes, open 7685 | Yes | EB for the integral immersions. |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | Yes, accepted design | Yes | Proper flat cover and flat boundary; R01. |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Family and painted fibre; R01. |
| 23.1 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Panel and split flag at the dock. |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Family restriction and its good locus; R01. |
| 23.2 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split flag in the resulting path. |
| 23.4 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Split flags of the travelled family. |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Yes, main | Yes | deg(r*g^N(−μm))=eN deg(g)−μ. |
| 24.1 | RankGapsOnThickCrosses §1.1 | Yes, open 7685 | Yes | Flag-preserving ν. |
| 24.1 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Panels and marked points. |
| 24.2 | TwistedBundlesAndHermitianPencils §1.1 | Yes, open 7673 | Yes | Kummer class and its sign. |
| 24.2 | TwistedBundlesAndHermitianPencils §4.3 | Yes, open 7673 | Yes | Relative pullback and π. |
| 24.2 | TwistedBundlesAndHermitianPencils §4.4 | Yes, open 7673 | Yes | Curve-zero condition. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | Yes, accepted design | Yes | Spectral covers; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | Yes, accepted design | Yes | Sheets and their panels; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2(d) | Yes, accepted design | Yes | Positioning with degree p^e+1; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | Yes, accepted design | Yes | Finite projection and isomorphism near corners; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Yes, accepted design | Yes | Attached sheets and panel flags; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2(d) | Yes, accepted design | Yes | Pencil joining the two spectral sheets; R01. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3(b),(d),(e) | Yes, accepted design | Yes | Endpoint and uniform lattice; R01. |
| 25.1 | RankGapsOnThickCrosses §1.2 | Yes, open 7685 | Yes | Final panel structure. |
| F.2.8 addition | EtaleCohomologyFoundations §0.7 | Yes, main | Yes | Derived localization formalism. |
| F.2.8 addition | EtaleCohomologyFoundations §F.0.4 | Yes, main | Yes | Universal-homeomorphism invariance. |
| F.2.8 addition | EtaleCohomologyFoundations §F.2.1 | Yes, main | Yes | Torsion D⁺ proper base change without coefficient invertibility. |
| A1.17 addition | AdicEtaleGeometry §A1.0.4 | Yes, main | Yes | Approximation after base change; h is fixed by the presentation beforehand. |

The dilatation addition cites native Mathlib and Tau Ceti declarations only; it makes no cross-roadmap prerequisite citation. The addition units belong to the named supplier layers and use free terminal ids on main. There is no additional signature file for these additions. None of the sampled generic constructions was found as a second global theorem at the pins: the local affine-blowup comparison and total-space representation already exist and are imported, not claimed anew. ArcTopologyAndDescent §§1.3–1.4 concern the finitely presented h-site and its abstract-blowup descent criterion; this is not the unrestricted D⁺ torsion proper-excision statement. AdicEtaleGeometry §A1.0.4 supplies approximation over a henselian ring; A1.17 supplies the presentation-dependent bound uniform under varying base algebra. The package is not a second copy of a roadmap on main. No open head removes an id this package consumes, and no other open head changes this roadmap.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, EtaleDualityAndPerverseSheavesPartII, CrystallineCohomologyPartII and DeligneWeightsAndPurityPartII. Pairs, Kummer conventions and curve-zero classes belong to TwistedBundlesAndHermitianPencils; flags and panels to RankGapsOnThickCrosses; principal-neighbourhood rank laws to its Part II. Resolution of curves belongs to SchemeAndStackFoundations §4.13, not the positive-characteristic resolution programme. The other compared scopes concern birational models, general-base duality, Witt cohomology and analytic weight-monodromy neighbourhoods; none owns this package's section dilatation, coefficient-uniform algebraic depth or travel theorem. The closest-results list contained no additional roadmap.

### Pinned library and acceptance file

Pins checked: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

The native carriers and definitions opened include:

- `CategoryTheory.Sheaf.H`, `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60`, is Ext from the constant integer sheaf, with sheafification and Ext instances; `AlgebraicGeometry.Scheme.Hom.smoothLocus`, `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:299`, assumes local finite presentation.
- `AlgebraicGeometry.Scheme.smallEtaleTopology`, `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`; the morphism classes in `Mathlib/AlgebraicGeometry/Morphisms/Finite.lean:42`, `Flat.lean:42`, `Etale.lean:37`, `Proper.lean:40`, `Affine.lean:46`, `UniversallyClosed.lean:45`, `UniversallyInjective.lean:48`, and `Smooth.lean:126`. SmoothOfRelativeDimension is a local standard-smooth condition and does not assert nonemptiness or global dimension; the geometric hypotheses of the targets supply those separately.
- `Algebra.IsSmoothAt.of_formallySmooth_fiber`, `Mathlib/RingTheory/Smooth/Fiber.lean:192`, with finite presentation, flatness in its surrounding variables, and the smooth fibre assumption; `Algebra.FormallySmooth.iff_split_injection`, `Mathlib/RingTheory/Smooth/Basic.lean:289`; `Algebra.Smooth`, line 539; `Algebra.smoothLocus`, `Mathlib/RingTheory/Smooth/Locus.lean:51`. These are local inputs, not uniform approximation itself.
- `HenselianRing`, `Mathlib/RingTheory/Henselian.lean:80`, includes I contained in the Jacobson radical. Thus the unit-ideal case forces the zero ring; it does not produce a counterexample to approximation.
- `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero`, `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean:77`, and its adjunction and self-restriction isomorphism, lines 82 and 161. The latter uses the same étale morphism and is not arbitrary scheme-base-change compatibility for j_!.
- `CategoryTheory.Sheaf.relativeH'`, `TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean:267`, is Ext from a relative free sheaf for a morphism in one site. Its `map`, line 415, is induced by a commutative square in that same site, with fixed coefficient sheaf. It is not the pullback between the small étale sites of two arbitrary schemes that the headlines require.
- `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170`; `LineBundleClass.IsAmple`, `LineBundle/Ample.lean:140`, includes quasi-compactness and affine nonvanishing neighbourhoods. `TauCeti.AlgebraicGeometry.totalSpace`, `VectorBundle/Geometric/Basic.lean:221`, is Spec Sym of the dual of a finite locally free sheaf. `totalSpaceHomEquiv`, `VectorBundle/TotalSpace.lean:131`, represents actual sections, fixing the dual convention used by the addition.
- `Ideal.affineBlowup`, `TauCeti/RingTheory/Ideal/AffineBlowup/Basic.lean:86`; `adjoinRootEquivAffineBlowup` and `affineBlowupQuotEquivPolynomial` in `RegularPair.lean`, lines 122 and 201; `RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv`, `TauCeti/RingTheory/Regular/AssociatedGraded.lean:194`. The regular-list assumption is explicit. These supply the local equations and graded-ring argument; they do not already state the global section construction and its full flatness conclusion.

`lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean`, run from the pinned content checkout, exited 0 with no output and no warnings. Both imported modules were available; no preliminary build was necessary. The file has zero theorem declarations and zero own definitions: there are consequently zero one-tactic padding probes and zero own elaborated signatures to compare. There are no sorried examples or substitutes for the headlines.

The summary's four headlines are descent (18.1–18.2), extension (19.1–19.2), depth (22.4) and geometric deformation (25.1); the intermediate travel theorem (23.3–23.4) is also covered by the docstring. `Suggested.lean`, lines 13–41, names each omitted theorem and its missing interface. Descent and extension require relative pullback between small étale sites; depth requires the supported-cohomology restriction along the closed zero scheme; travel and the final theorem additionally require panel/path and deformation-data constructions. The source inspection above confirms why the existing same-site relative-cohomology map is insufficient. Importing another roadmap's proposed Lean file would not be an acceptance test against the pins. No statable headline was replaced by an arbitrary predicate or an unrelated scalar statement.

The dependency command returned:

```text
depcheck: 73 roadmaps, 270 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 0 finding(s) against 2905a89a5535 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line appeared. All named suppliers are earlier or on main. R01 is a citation defect that these outputs do not detect; it must still be fixed. The additions do not introduce a supply back from this consumer into their own prerequisites.

### Downstream use and filed fidelity

Downstream use: descent, 6 clauses: algebraically closed k and finite pair map → 18.2; relative groups and pullback → TwistedBundlesAndHermitianPencils §4.3; integral projective surface and boundary curve with the specified inverse image → 18.2; open isomorphism meeting the boundary → 18.2; all n≥1 and curve-zero input → 18.2 and TwistedBundlesAndHermitianPencils §4.4; a relative preimage → 17.4–17.5, F.2.8 and 18.2's correction of the boundary class. The Lean interface limitation is described above, not filled by an extra hypothesis.

Downstream use: coefficient-uniform travel, 7 clauses: family with two distinct docks → Part II §3.1 and 23.1; smooth endpoint and one affine complement → 23.1–23.2 and 17.3; path and cost fixed before n → 23.4; a cover at every invertible n → 19.2; clipped gauge, hull and degree bound → 21.4 and 23.4 with AlgebraicModuliForArithmeticGeometryPartII §0.1; echoes and relative comparison → 22.2–22.4; surjective evaluation → 17.2 and 23.4. The computation 10≤12 above checks the degree clause independently of the cohomology clause.

Downstream use: geometric deformation, 8 clauses: algebraic closure of a finite field and smooth projective integral Y of dimension 2 → 25.1; birational smooth panel U with smooth boundary → Part II §2.2(d); projected A and ν preserving flags and all marked local rings → Part II §2.3 and 24.1; smooth endpoint S → Part II §4.3(d),(e); connecting pencil → Part II §3.2(d) and 23.1; fixed path and κ for each ℓ → 23.3; c, line bundles trivial on the boundary and every-root/every-coprime-exponent lattice for all t → Part II §4.3(b),(e); transport for every curve-zero class → 18.1, 23.3 and 24.2. The target is the formal collection's statement, not the manuscript's distinct joint assertion about Brauer orders and twisted bundles.

The filed text of board issue 40712 was compared section by section, including its hypotheses, quantifiers, source statuses and citations. Here is the correspondence; section numbers in the first column refer to that filed text.

| filed section | package location | result |
|---|---|---|
| 17 | 17.1–17.6 | Reworded; the curve lemmas and marked-cover notions remain; the more general scope of 17.4–17.5 is explicitly distinguished from the formal instances. |
| 18 | 18.1 | Reworded; finite-field result retained beside added 18.2. |
| 19 | 19.1 | Reworded; prime-power finite-field result retained beside added 19.2. |
| 20 | 20.1–20.5 | Reworded; all five constructions retained. R03 is a new illustrative claim, not removal of the filed construction. |
| 21 | 21.1–21.4 | Reworded; universal property, existence and hulls retained; generic construction supplied by the addition. |
| 22 | 22.1–22.4 | Reworded; supported comparison and depth quantifiers retained. C02 corrects only the description of the source's representation. |
| 23 | 23.1–23.3 | Reworded; finite-field travel retained beside added 23.4. |
| 24 | 24.1–24.2 | Reworded; both sufficiency clauses, c>0 and all digit/exponent quantifiers retained. |
| 25 | 25.1 | Reworded; final result and its formal-development status retained. |
| 26 | Scope and ownership, especially manuscript comparison and Relation to DivisorClassesOnSurfacesOverFiniteFields | Moved and reworded; the formal/manuscript distinction, end goal and provenance are retained. |

Filed text: 10 sections compared; departures: none.

### Beyond the filed text

The package adds the general descent, extension and travel targets 18.2, 19.2 and 23.4, corresponding proof routes and examples, explicit pin limitations, the three generic supplier additions, and a fuller comparison with the manuscript. These were reviewed as added mathematical claims. In particular, no conclusion in the filed finite-field targets was silently replaced by its stronger variant.

### Source independence and scope

Wording was compared for the fifteen sampled passages, five further passages (17.1, 20.4, 21.1, 22.3 and 24.1), the three additions, and the manuscript-comparison passage. Shared formulas, binder lists and declaration names express the mathematics; no copied expository sentence or imported table/figure was identified. The README's numbered-target locator paragraphs all cite OAI26lib, but its three layers do not reproduce the source collection's file arrangement: curve transport is grouped separately from section division and supported excision, with the final assembly in Layer 3. The actual dependency chain is 17→18/19, 20→21→22, then 19+21+22→23 and 18+23+24+Part II→25. The Needs lines at 402, 480, 703, 766, 917, 1146 and 1263 force those mathematical stages. The OAI26TCD contents, printed p. 7, instead run through semistable models, two-curve cuts, pointed-class transport and bundles; the package explicitly distinguishes that construction in its comparison. No source table, figure, example list or formal declaration has been copied into Suggested.lean.

Source independence: 24 passages compared with 5 sources; no copied exposition found. Largest share: OAI26lib, 30 of 30 numbered-target locator paragraphs (each may name several declarations). Its file/import organization and OAI26TCD's printed contents were compared: the layer grouping is mathematical and its order is forced by the cited dependencies, not a chapter-by-chapter transcription.

Research link: OpenAI (2026), OAI26lib Assembly/TateSurface.lean, supplies GeometricDeformation to the formal surface-exclusion term; OAI26TCD Introduction and §§8–10 place the geometric construction in a proposed proof of the Tate conjecture for divisors and function-field Birch–Swinnerton-Dyer. This is the connection stated in the README and verified in those sources.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers OAI26lib's formal geometric deformation, transport and depth constructions despite the non-refereed source. The subject is algebraic geometry. The assembly explicitly uses these constructions for the surface Tate statement. Native schemes, invertible sheaves and étale cohomology exist at the pins; the intervening comparisons are named supplier work.

## Not verifiable

- The source collection's full Lean development was not rebuilt. Its declarations, proof terms and Assembly/TateSurface inputs were read at the recorded source commit. The package's own Suggested.lean was elaborated against its separate pinned libraries. This is not a claim that the two environments are interchangeable.
- No unread legal source was needed for the seeded sample or the additional claims examined. There is no outstanding reference request from this review.
- Source licences beyond their recorded legal retrieval status were not independently adjudicated; see the human-review item below.

Automatic checks set aside as false positives: the apparent dependence on the open revision's SchemeAndStackFoundations §5.14 is not a missing supplier or a required revision dependency: this package supplies a different §5.14 itself, producing C01's numbering collision. The apparent missing F.2.8 and A1.17 are the two other additions. Part II is present as an accepted board design. These observations do not excuse R01's citation syntax.

## Source issues

- none

## For the human reviewers

- OAI26lib and OAI26TCD are public, non-refereed OpenAI release sources. Their source licences were not independently audited. Suggested.lean copies no external formal declaration; the scope question is covered by maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2ccd0436ca91f4a8f3408073bc7122240b6f423e", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
