<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8147394971 -->
Review (codex) of 5b99b0e

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Arithmetic geometry. Decision1 covers OAI26lib's box and coordinate Artin–Schreier headlines. The additional arbitrary-base E(A) headline is not stated there; no refereed source for its full generality was verified. MilneADT (BookSurge, 2006, title pages verified) supplies the height-one comparison. Jouanolou's device is cited to Springer LNM341 (1973), its venue confirmed in Asok09's bibliography. Native polynomial, Witt-vector and abelian-scheme APIs provide the lowest inputs. The remaining scope decision concerns the added headline, not the mathematical field.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 4 readable sources; no copied prose or reused table found. OAI26lib has the largest share, 40 of 45 source citation groups in the mathematical text (excluding references and convention-only mentions, counting a multi-locator citation as one group). Its directory/module contents were compared: independent organisation. Jou73 remains unread.

**Research link:** The sequence feeds OpenAI's 2026 formal function-field Birch–Swinnerton-Dyer construction, `Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD`. The README explains its role in the crystal and syntomic-window route to the conditional leading-coefficient formula. Milne's 2006 III Theorem5.1 gives the related height-one duality sequence.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Possibly out of scope: the additional arbitrary-base headline has no verified refereed statement and is not stated in the cited formal development. The previous blocking finding is repaired, and the mathematical and dependency review found no new blocking finding. The Lean acceptance test passes; there is one small correction about an addition-number collision and no format notes. The scope question remains for the human reviewers and does not change this verdict.

## C01 — The second addition to merge as SchemeAndStackFoundations 4.27 must be renumbered with its citations.

The Jouanolou unit has the next free number on main, but another open change uses that number for different mathematics. In pull request 7915, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9166, §4.27 is “Connectedness of zero schemes of regular sections of ample line bundles”; its statement starts at line 9168. Main ends this layer with §4.26, concerning monomial ideal sheaves. Thus `packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`, line 1, correctly uses 4.27 now. The second to merge renumbers its addition and its citations. No dependency on the unrelated connectedness theorem is needed.

## Verified sound

All seven sampled sections, the three headlines, the affine-torsor addition, the changed passages and their occurrences elsewhere, and all four numbered sections of the filed text were reviewed. No maintainer notes were supplied. This review used the preceding report's computed rows for unchanged material, rechecked the seeded sample, and resolved supplier citations against the readable current texts. No mathematical package file or source-manifest entry was changed.

### Previous finding and repair

| previous finding | repaired passage | assessment and verification |
|---|---|---|
| Round 3 F01 (called R01 in that report's tables): repeated ownership of end-map injectivity | In `packages/CrystalsAndSyntomicWindows/README.md`, lines 154–155: “The end maps `ι_0`, `ι_∞` are injective over every ring by NeronModelsAndHeights §1.1(a), hence so are the maps `k[T, T⁻¹] → ℓ` of (a).” Lines 159–162 credit the coefficient-map square; lines 166–168 include it among the needs. | **Repaired.** NeronModelsAndHeights is now readable at pull request 9780, `TauCetiRoadmap/NeronModelsAndHeights/README.md`, §1.1(a): its coefficient formula, injectivity and coefficient-map square cover arbitrary commutative rings. Reversing the index twice gives `a_i` again. Corestriction to the returning subring preserves injectivity. The scope paragraph and supplier contract also give this ownership. |
| Round 3 C01 | The Jouanolou addition still has id 4.27. | **Still applicable as a small correction**, C01 above. It is not an unrepaired blocking finding. |

The repaired pattern was searched throughout the package. The later completed end maps, their signed derivations and their restrictions to periodic subrings are additional constructions, not a second plan of the supplier's Laurent-polynomial embeddings. The coefficient-map assertions retained in 1.1(b) follow coefficientwise, preserving the bounded-below support of series. The earlier corrections to growth, zero-ring controls, S-polynomial zero cases, totality, henselian lifting, abelian-scheme commutativity and the ordinary elliptic example remain in place and are tested below.

### Adversarial mathematics

The table records computed examples and negative controls, not substitutes for the source and proof-route checks. “None” in the last column means no change is required. All groups in the statements are commutative; noncommutative test groups are outside their stated carriers.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a), arithmetic/geometric Frobenius | `α³=α+1` in `𝔽_8`, `p=2` | `a(α)=α²`; `φ(α)=α⁴=α²+α`; `a(φ(α))=α` | distinguishes the two Frobenius conventions | none |
| 1.1(a), returning series | a series over `𝔽_4`; a series whose coefficients generate finite fields of unbounded degree | first series is fixed by `a²`; a period `m` for the second would put every coefficient in `𝔽_(p^m)`, contradicting the unbounded degrees | the returning subfield is a proper subfield of all series | none |
| repaired 1.1(b), end maps and coefficient square | `z=2T−T⁻¹`, reduction `ℤ→𝔽_3`; zero ring | both composites at infinity are `2T⁻¹+2T`; coefficient at `−i` is the original coefficient at `i`; double reversal gives `i`; over the zero ring both carriers have one element | supplier's injection and square give exactly the used result | none |
| repaired 1.1(b), Frobenius square | `α²=α+1` in `𝔽_4`, `x=αT+T⁻¹` | `ι∞(a x)=(α+1)T⁻¹+T=a(ι∞x)`; the wrong end map sends `T` to `T`, not `T⁻¹` | the returning-subring specialisation is valid | none |
| 1.1(c), Frobenius/derivation | `T⁻¹`, any prime p | `δσ(T⁻¹)=−pT^(−p)=pσδ(T⁻¹)` | negative exponents fix the sign and factor p | none |
| 1.1(d)–(e), coefficients and evaluation | `T,T⁻¹`; `x=Σ p^iT^i`, evaluation at 1 | `c₀(TT⁻¹)=1`, while `c₀(T)c₀(T⁻¹)=0`; `ev₁(x)=1/(1−p)`, giving `−1` at p=2 | coefficient maps are additive, not ring maps; evaluation has the stated geometric sum | none |
| 1.1(f)–(g), Lang and periodicity | identity on `𝔽_p`; Witt truncation of length n | `x−x=0`, so not onto `𝔽_p`; finitely many Witt coordinates lie in one finite field and hence a common iterate fixes the truncation | algebraic closure and positive iterates are material hypotheses | none |
| 1.1(h)–(i), signed end derivations | infinity image of T; finite reductions of a periodic series | `δ∞(T⁻¹)=T⁻¹=ι∞(δT)`; periodicity gives a positive period separately modulo each `p^n` | the sign is compatible at both ends; no uniform period is asserted | none |
| 1.1(j), growth and support | `Σ p^kT^(k+1)`, truncation modulo `p^n` | retained terms have `k<n`, hence degree `k+1≤n`; modulo `p⁰=1` the truncation is zero; for `Σ p^kT^k`, coefficient at 1 is `p≠0 mod p²` | the corrected `k+1` growth allows nonconstant initial coefficients; support zero is excluded | none |
| 1.1(k), tails and multiplication | `j=0,n=1,g=1`; `p=2,n=1,j=2,b=T,x=(1,0)` | at j=0 both end images of 1 are tails, so uniqueness would fail; for the second test the projection on indices `−1,0,1` is `(0,1,0)`, and both sides of the multiplication rule are `(0,0,1)` | strict positive j is used only where required; window signs agree | none |
| 1.1(l), scalar matrices | one coordinate in each block; `p=3,R=ℤ/9` | `diag(p,1)diag(1,p)=diag(p,p)`; `D(3,0)=(0,0)` although `(3,0)≠0` | injectivity needs regular p; p=0 Frobenius-lift condition forces `0=1` in a nonzero ring | none |
| 1.2(a)–(d), dual numbers/interpolation/tester | p=0 in A; `S=A[X]`, `δ(X)=ε` | `A[ε]=A⊕Aε`; `ker δ=(X²)`; evaluation at a sends X to a; maps from `R⊗_K A` agree exactly when they agree on K | real carriers and universal properties, including equal characteristic | none |
| 1.2(e), jets | `A=R[X]`, augmentation X↦0, m=0,1,2; nonsmooth `ℤ[X]/(2X)` | jets are `0`, `R`, `R⊕RX`; nonsmooth second jet is `ℤ⊕(ℤ/2)X` | projectivity is consistent with formal smoothness and fails without it | none |
| 1.2(f), fibrewise injectivity | multiplication by 2 on ℤ | over ℚ it is injective; over `𝔽_2` it is zero on a one-dimensional space | all field fibres are needed; the written prime-filtration/flatness argument proves arbitrary tensor injectivity | none |
| 1.2(g), Taylor separation | `A=R×R`, augmentation first projection | for `e=(0,1)`, `e^m=e≠0`, but every augmented jet kills e | the fibre-domain assumption excludes this failure; Krull's intersection plus flatness is the stated route | none |
| 1.2(h), descent | p=0, `𝔽_p[x]⊂𝔽_p(x)`, polynomial extension in t | tensor extension is `𝔽_p[x,t]⊂𝔽_p(x)[t]`; `t+x` is already defined over the finitely generated subring `𝔽_p[x]` | injectivity and finite-data descent are compatible | none |
| 1.2(i)–(j), lifting | `𝔾_m` over pairs `(ℤ_5,(5))` and `(ℤ,(5))` | every nonzero residue class lifts to a unit in ℤ₅; units of ℤ have residues `{1,4}`, missing 2 | henselianity is needed; the general henselian-pair target supplies the lift | none |
| 1.5 headline, empty and nonreduced cases | empty I; one variable, p=2, `R=ℤ/4`, a=0 | empty quotient is R with one empty monomial; second quotient has basis `1,x` and solution set `{0,2}` in R | basis cardinality and number of rational solutions are not conflated | none |
| 1.5 headline, coupled equations | two variables, p=2, matrix with off-diagonal entries 1 | `x₁²=x₂`, `x₂²=x₁`, hence `x₁⁴=x₁`; basis `1,x₁,x₂,x₁x₂`; four solutions over `𝔽_4` | non-diagonal matrix is covered | none |
| 1.5 Gröbner route | linear terms `(0,0)`, `(0,x₁)`, `(x₂,x₁)` over ℤ, p=2 | S-polynomials are respectively `0`, `x₁³`, `x₁³−x₂³`; representations `0`, `x₁g₁`, `x₁g₁−x₂g₂` reduce to zero | zero S-polynomials do not require a leading monomial; the monic arbitrary-ring criterion applies | none |
| 1.5 negative controls | p=1,a=1,R=ℤ; separately R=0 | relation is `x−x=0`, leaving ℤ[x] with independent 1,x, not rank one; over R=0 the quotient and free module are both zero | p>1 is necessary; zero ring remains allowed | none |
| 1.6, extension of derivations | `Σ p^mT^m`, Euler and ordinary derivative; p=0 or1 | derivatives are `pT/(1−pT)²` and `p/(1−pT)²`; at p=0 completion is A, at p=1 the separated completion is zero | finite generators enlarged by their derivatives preserve linear growth; separatedness gives uniqueness | none |
| 2.3(a)–(c), tangent maps and F/V | `𝔾_a`, `𝔾_m`, dual numbers | `(1+εu)(1+εv)=1+ε(u+v)`; derivative of F is 0; `V_Ga=0`, `V_Gm=id`; both have `VF=[p]` | tangent linearity and twist directions agree | none |
| 2.3(d)–(e), universal lifts | zero abelian scheme/rank zero; identity homomorphism | correction vector is 0 and lift unique; the identity satisfies both lift laws, so uniqueness gives the identity lift | vector-linearity is part of the universal problem, excluding arbitrary additive polynomials | none |
| 2.3(f)–(g), coordinates | rank one; disconnected base with ranks 1 and2 | vector tangent has coordinates `(0,v)`; dimensions `1+1=2`; ranks on the second base are 1 and2, not one constant g | block order is fixed; constant dimension in 3.7 is explicit | none |
| 2.3(h), totality over local algebras | `S=𝔽̄_p[w]/w^p`, `v=w^(p−1)`; extend by `u^p=0` | `wv=0`, but `uv≠0` is a box monomial; for nonzero field scalar v, `wv≠0` already | all local extensions, not just one ring or fields, are quantified | none |
| 2.3(h)–(i), pc and the lifted V | p=2, one vector coordinate, M=1 | `pc(t)=t²−t`, derivative `−1`; the image under i of `pc(ṽ(y))` is `p x−p x=0` | sign and composite-zero identity agree with the source | none |
| 3.4(a), fibre criterion | `0→𝔾_a→𝔾_a²` by inclusion; identity `0→𝔾_a→𝔾_a` | dimension requirements are respectively `2+0=1` (false) and `1+0=1` (true) | the dimension hypothesis excludes the nonsmooth inclusion | none |
| 3.4(b), isogeny kernels | `[p]` on `𝔾_m` in characteristic p | kernel algebra `K[t]/(t^p−1)` has dimension p and one geometric point | kernel order is scheme length, not point count | none |
| 3.4(d)–(f), primitives and solution schemes | `K[w]/w³`, char K=3 | `Δw=w⊗1+1⊗w`; the degree-two convolution coefficient is `2!=2≠0`; three box monomials equal the algebra dimension 3 | independence and dimension give an isomorphism, including infinitesimal points | none |
| 3.4 headline | R=`𝔽_p`, rank n; n=0 | `#E=p^n#A`; kernel size `#A`; image size `p^n`; for n=0 all groups are trivial | finite-field surjectivity Check is correct despite the field not being strictly henselian | none |
| 3.4(h), strict henselian lifting | `𝔽̄_p⟦t⟧`; compare polynomial `z²−z−1` over `𝔽_2` | special smooth nonempty fibre over the former has a rational point; in `𝔽_2`, `z²−z` has image `{0}`, so the latter polynomial has no root | residue separable closure is used in the lifting argument; this is not a counterexample to the full pc map | none |
| 3.7, rigidity and factorisation | `V_E−E(V)`; g=0 | vector restriction is `−u_V`; split pushout forces `u_V=0`, hence difference 0; at g=0 the three terms are S | arbitrary-base argument uses universality with linear kernel maps and universal functions on A | none |
| 3.7, ordinary/supersingular comparison | `y²=x³+x` over `𝔽_5` and `𝔽_3` | point counts 4 and4; traces 2 and0; derivative of `t^p−mt` is `−m`; over `𝔽_5` roots are all five if m=1 and only 0 if m=2,3,4 | ordinary kernel may be a nonconstant form; supersingular solution has length p and one geometric point | none |
| 3.7, comparison with Milne | ordinary elliptic curve, `N=ker F_(A∨)` | N has length p and cotangent dimension1; `Nᴰ=ker V` is étale with cotangent dimension0 | correct dual group and sign; taking N=ker V would be wrong | none |
| adic-surjectivity supplier contract | constant projection on `k⟦t⟧`, I=(t) | reduction is onto k but `f(t)=0≠t f(1)=t`; multiplication by a unit has inverse multiplication by its inverse | the cited linear-map hypothesis excludes the false additive variant | none |
| addition 4.27 | affine X, one unit section; projective line with coordinate sections; one noncovering section | F=0 and torsor X in the first; fibres `𝔸¹` in the second; last image is `𝔸¹⊊ℙ¹` over nonzero coefficients | covering and vector-torsor conditions are substantive | none |
| addition 4.27, affineness proof | `X=Spec k`, sections `(1,1)` | torsor `λ₀+λ₁=1` is `𝔸¹`; `D(λ₀)=𝔾_m`, not `𝔸¹`; the two functions sum to1 | the package uses affine basic opens, avoiding the source's incorrect product claim | none |

### Sources and the seeded sample

The formal source was read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. The paths in the table are OAI26lib locators under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, except explicitly named supporting files. Declaration locators, rather than source-file line numbers, are used by the package. These are text checks of statements and proof routes, not a claim that the external development was built here.

| sampled target | opened locators and hypotheses checked | outcome |
|---|---|---|
| 1.1 Rings of the punctured line | `LaurentSeries/Defs.lean` (Returns, returnSubring), `Basic.lean` (coefficient maps and end-map injectivity), `GWDefs.lean`, `GW.lean`, `Weak.lean`, `Bound.lean`, `Witt.lean`, `WDefs.lean`, `Lang.lean`, `Periodic.lean`, `Completion.lean`, `Local.lean`, `Window.lean`; `CrystallineCohomology/Scalar.lean` | Returning versus p-adic periodicity, prime versus natural-number parameters, `n+1` growth, regularity of p, positive window radius for uniqueness, signed end derivatives and the Frobenius factors agree. Native declarations replace the already-owned portions. |
| 1.2 Weakly complete test rings | `WeakCompletion/Interpolation.lean` (hausdorff_of_projective, WTest.interpolation), `Tester.lean`, `JetProjective.lean` (jet_projective, jet_finite), `Fiberwise.lean` (injective_lTensor, injective), `Taylor.lean` (jet_ext and base-change injection), `Descend.lean`, `LiftPoint.lean` | Projectivity, finite generation, Noetherianity, smoothness, domain fibres and radical-of-p kernel hypotheses are retained. The added henselian-pair formulation has its own supplier route. The affine replacement is checked separately below. |
| 1.5 The box algebra | `CrystallineCohomology/Box.lean`: eqn, ideal, AlgebraK, independent, span, basis, independent_x, exists_map, ext | Source has arbitrary commutative coefficients and p>1, not just fields or prime p. Basis and solutions match. The package's monic Gröbner route is supported by the pinned general criterion; it is not attributed to a stronger source theorem. |
| 1.6 Derivations of weak completions | `LaurentSeries/Weak.lean`: growth_deriv, growth_derivation, weakDAdd, weakD, weakD_in; `LaurentSeries/Completion.lean`: deriv | Preservation of the coefficient subring is required. Differentiating a word replaces a generator by its derivative; enlarging the finite generating set preserves the linear bound. The package states the extension itself, rather than leaving a supplier gap. |
| 2.3 Homomorphisms of fibres, universal lifts, coordinates and the two maps | `WeakCompletion/Fro.lean`, `HomTan.lean`, `HomFrob.lean`, `HomVersch.lean`; `InfinitesimalLifting/UniversalLift.lean`: Problem, Solution, IsUniversal.solve, solution_unique; `MapOver.lean`; `CrystallineCohomology/VerschCart.lean`, `UVDim.lean`, `TanI.lean`, `Coord.lean`, `TanBasis.lean`, `TanBasisLift.lean`, `PC.lean`, `VectorPC.lean`, `Vtil.lean`; `LieAlgebras/BC.lean` | The test-ring class is a parameter for lifting; all-ring universality is required for maps of extensions. Vector maps are linear. Smoothness is present for V and tangent base change. Totality quantifies over all maps to local algebras, including nonreduced ones. |
| 3.4 The Artin–Schreier sequence | `CrystallineCohomology/ASSpec.lean`: AS; `ASProof.lean`: vtilHom, pcHom, smooth_surjective_isKernel, instASOfVerschDegree; `ExactCriterion.lean`, `KernelAlgebra.lean`, `KernelRank.lean`, `Primitive.lean`, `LinearInd.lean`, `FullSolution.lean`, `ASField.lean`; `AbelianVarieties/VerschSpec.lean`: VerschDegree; `Assembly/BirchSwinnertonDyer.lean`: VerschDegree.functionBSD and Crystal.AS.functionBSD | AS has the prime, characteristic-p and strict-henselian binders claimed; its fourth field is the all-local-algebra totality condition. The source instance consumes VerschDegree and the assembly supplies it. The package preserves this filed status, including the degree class and its supplier. The fibre criterion tests every algebra over each field point, not only geometric points. |
| 3.7 The sequence for an abelian scheme | The written route through 3.4(a),(b),(d); AbelianSchemesAndArithmeticModuli A0.3, A1.2, A4.2; MilneADT III Theorem5.1 and Lemma5.3, printed p.267 | The arbitrary-base target is an added derivation, not claimed to be an OAI26lib declaration. Rigidity, vector-linearity, degree on field fibres and the dimension count provide the argument. Milne supplies the height-one comparison, not the whole E(A) statement. Human scope question below. |

Asok09 Proposition 4.3, printed pp.3–4, and Remark 4.4, p.4, were opened. Their standing Noetherian/separated setting is narrower than the addition. The addition supplies its own proof for a finite affine nonvanishing cover: the splitting equation gives the vector torsor, the functions summing to1 give affine basic opens, and H¹ of a quasi-coherent sheaf on an affine gives every affine lift. It therefore does not silently import the broader generality from that note. Jou73 Lemme1.5 remains an uncertified locator, as settled in the manifest.

MilneADT III Theorem5.1 is indeed on printed p.267; the map is Verschiebung-induced map minus relative Frobenius, opposite to this package's pc convention. The package explicitly says “up to the sign” and uses `N=ker F_(A∨)`. Lemma5.3 includes flatness, finite type and a Noetherian base. OAI26TCD Section1.2 p.2, Definition13.3 p.63, the proof of Lemma13.7 p.67, and Section13.3.1 p.69 support the limited manuscript contacts stated in the README. They are not presented as proofs of its universal-vector-extension headline.

The manifest has one key for each of the five cited works, including the settled Jou73 entry. No additional source was needed or fetched.

### Supplier resolutions and ownership

Each needs paragraph and its expanded Dependencies entry was read. “Board design” below identifies the actual readable provider; it does not assert that its planned supplier additions have already merged. The two AbelianDualityAndLifting designs precede this package in the stipulated supply order. Their own planned additions are part of those supplier designs, not undeclared gaps of this package. NeronModelsAndHeights has advanced from the board design used in the previous review to a readable open head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a)–(b), repaired | NeronModelsAndHeights §1.1(a) | pull request 9780, README §1.1(a) | yes: Laurent rings, arbitrary-ring end maps, injection, coefficient-map square | repaired finding; source and target match |
| 1.1(c),(e),(j), 1.2(a)–(d),(g)–(h), 1.6 | AbelianDualityAndLiftingPartII §1.1(a) | board design, lines 120 onward | yes: growth, weak completion, extension, test rings, regularity and dagger-finite subrings | relative subring is explicit |
| 1.1(c),(f)–(i),(l) | AbelianDualityAndLiftingPartII §1.1(b) | board design, line 165 onward | yes: surjective reductions with kernel pR | natural-number cases retained |
| 1.2(a) | AdicSpacesPartIV Layer F1, section on relative weak completeness | AbelianDualityAndLiftingPartII design, Addition5, lines 1101–1142 | yes: separated integral extensions and relative weak completeness | not the narrower complete-DVR statement F1.5 alone |
| 1.2(i)–(j), 2.3(d)–(i), 3.4 | AbelianDualityAndLiftingPartII §1.2(b)–(c), Comparison | board design, lines 247–315 | yes: coordinate vector extensions, universality and comparison with E(A) | all-ring universality and linear kernel maps |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5(d) | board design, lines 610–618 | yes: lifting through a surjection with kernel in radical of pR | henselian route specified there |
| 1.2(i)–(j) | SchemeAndStackFoundations §4.27, Jouanolou device | this package's addition | yes: affine torsor and lifting from every affine test scheme | C01 only concerns numbering |
| 1.2(j) | SchemeAndStackFoundations §0.14 | main, line 1445 onward | yes: henselian pairs and smooth algebra lifting | no stronger claim about arbitrary nonhenselian pairs |
| 2.3(a),(g) | AbelianDualityAndLifting §1.1(g) | board design | yes: tangent modules, linear maps and base change | comparison with invariant differentials is stated |
| 2.3(a)–(c), 3.4(b),(h) | AbelianDualityAndLiftingPartII §1.1(c) | board design, line 168 onward | yes: natural fibre homomorphisms and Cartesian description | arbitrary test-algebra naturality |
| 2.3(b),(c),(i), 3.7 | AbelianDualityAndLifting §3.5(a) | board design, lines 595–607 | yes: natural V for smooth groups, VF=FV=[pⁿ] and uniqueness | no use for nonsmooth groups |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | pull request 8589, b7db0ce | yes: commutative groups over fields, Lie spaces and dimensions | checked at open head |
| 2.3(g) | SchemeAndStackFoundations Layer3, tangent modules over a base | AbelianDualityAndLifting design, Addition8 | yes: dual of invariant differentials and base change | a planned supplier unit, not claimed present on main |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer1, Lie bundle | pull request 9780, addition §1.13 | yes: finite locally free Lie bundle for a smooth group and base change | read the added unit at that head |
| 3.4 headline | AbelianDualityAndLifting §1.1(a) | board design | yes: commutative groups and projective abelian schemes | broad native abelian schemes are separately treated in 3.7 |
| 3.4(b) | AbelianDualityAndLifting §2.3 | board design, line 347 onward | yes: finite flat surjective isogenies and field degree | degree is rank at the origin |
| 3.4(g), 3.7 | AbelianDualityAndLifting §3.5(c) | board design, lines 612–613 | yes: abelian-variety V has degree p^(ng) | used on field fibres |
| 3.4(h) | SchemeAndStackFoundations §2.9 | main, line 5237 onward | yes: additive sheaves of quasi-coherent modules and vector groups | coordinates are compatible with pullback |
| 3.7 | AbelianSchemesAndArithmeticModuli §A0.3 | main, line 284 onward | yes: functions on abelian schemes after arbitrary base change | provides rigidity's scalar functions |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.2(2) | main, line 387 onward | yes: commutativity over arbitrary bases | needed because it is not a native carrier field |
| 2.3(e) comparison, 3.7 | AbelianSchemesAndArithmeticModuli §A4.2 | main, lines 1716–1764 | yes: universal vector extension, O-linear kernel maps and base change | does not classify arbitrary additive kernel maps |
| 3.7 final Check | AbelianDualityAndLifting §3.5(b) | board design, lines 608–610 | yes: adjunction of F and V | used over a field, so the locally Noetherian hypothesis holds |
| 3.7 final Check | AbelianSchemesAndArithmeticModuli §A3.5 | main, line 1339 onward | yes: Cartier-dual kernels of dual isogenies | comparison uses the Frobenius kernel of the dual |
| addition 4.27 | SchemeAndStackFoundations §0.1 | main, line 139 onward | yes: quasi-coherent algebras | relative spectrum input |
| addition 4.27 | SchemeAndStackFoundations §0.2 | main, line 196 onward | yes: relative spectra and affine morphisms | gives affine projection |
| addition 4.27 | SchemeAndStackFoundations §2.3 | main, line 4853 onward | yes: torsors and H¹ | vector torsor is Zariski locally trivial |
| addition 4.27 | SchemeAndStackFoundations §2.6 | main, line 5004 onward | yes: positive quasi-coherent cohomology vanishes on affines | supplies the affine lift |
| ownership comparison | AdicSpacesPartIV §F1.5 | main, line 3526 onward | yes: complete-DVR Monsky–Washnitzer setting | distinct from the unrestricted relative subring construction |
| ownership comparison | PadicDifferentialEquationsAndRigidCohomology §§RD.0.4–RD.0.5 | main, lines 273 and 298 | yes: weakly continuous semilinear Laurent substitution over the Amice ring | no duplicate ownership of GW is asserted |
| ownership comparison | ReductiveGroups §7a.2; ReductiveGroupsPartII §RG2.3.7 | main, lines 3663 and 4871 | yes: algebraic-group Lang theorem and its lifting context | distinct from the general additive p-adic Lang/periodicity API |
| ownership comparison | AdditivePolynomialsAndWoundUnipotentGroups §§1.4,3.3,3.4 | main, lines 257,478,538 | yes: primitives, restricted modules and elementary groups | 1.5 allows arbitrary rings and nonprime p; 3.4(d) needs only Δ and e, not a Hopf-algebra structure |

Object searches covered the pinned libraries, roadmaps on main, board packages and open heads. There is no CrystalsAndSyntomicWindows folder on main and no second-copy conflict. Generic polynomial quotients, Gröbner bases, truncated monomial algebras, Witt-vector Artin–Schreier maps, universal vector extensions and end maps were compared by their objects and hypotheses. The box target with arbitrary linear right sides is not the truncated-monomial target of ZeroDimensionalIdeals or RankTestsAndBlockApproximationPartII. The finite-field elementary-group comparison is expressly cited, while the arbitrary-ring box theorem and the weaker-axiom primitive theorem retain their distinct generality.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, GroebnerGeometry, ComprehensiveGroebnerSystemsAndCovers and GroebnerEliminationAndBezout. Laurent rings and end maps belong to NeronModelsAndHeights; the field group/Lie interfaces belong to DivisorClassesOnSurfacesOverFiniteFieldsPartII; Picard and Tate–Shafarevich constructions belong to PartIII; generic Gröbner geometry, parametric covers and elimination criteria belong to their named Gröbner roadmaps and the pinned general APIs. This package owns the specific box basis and universal-extension sequence, not those general suppliers. The only verified open-work collision is C01.

### Pinned declarations and Lean acceptance test

The cited native declarations were opened at the pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, as recorded in `lake-manifest.json`. Particularly relevant witnesses are:

| native file and line | declaration or structure | what it supplies and what it does not |
|---|---|---|
| `Mathlib/Dynamics/PeriodicPts/Defs.lean`, 199 | `Function.periodicPts` | positive finite period, not p-adic periodicity |
| `Mathlib/RingTheory/AdicCompletion/Functoriality.lean`, 446 | `surjective_of_mkQ_comp_surjective` | linear map, complete/precomplete source and separated target; not arbitrary additive or continuous maps |
| `Mathlib/RingTheory/WittVector/FrobeniusFractionField.lean`, 152,199; `DiscreteValuationRing.lean`, 87 | `RecursionBase.solution_ne_zero`, `WittVector.frobenius_frobeniusRotation`, `WittVector.isUnit_of_coeff_zero_ne_zero` | nonzero initial coordinate and unit solution of the cited Frobenius equation |
| `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, 222; `Quotient.lean`, 158; `Map.lean`, 78 | `TauCeti.Dagger.weakCompletion`, `quotientPowEquiv`, `map` | finite-type algebra over a general coefficient ring and element; not the whole arbitrary-relative-subring API |
| `TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean`, 35 | `LaurentPolynomial.instIsPrincipalIdealRing` | the Laurent PID fact is imported |
| `TauCeti/RingTheory/DeltaRing/Basic.lean`, 148 | `TauCeti.DeltaRing.IsFrobeniusLift` | divisibility condition used in 1.1(l) |
| `TauCeti/RingTheory/WittVector/Units.lean`, 252; `DifferenceEquation.lean`, 67 | `WittVector.p_mem_nonZeroDivisors_iff_isReduced`, `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius` | regularity and the algebraically closed coefficient difference equation |
| `TauCeti/RingTheory/WittVector/PadicConstants.lean`, 111,224,240 | `padicConstants_injective`, `constantsMod_injective`, `frobenius_eq_self_iff` in `TauCeti.WittVector` | nontriviality/domain hypotheses retained in the contracts |
| `TauCeti/RingTheory/WittVector/ArtinSchreier/Basic.lean`, 63,121,145,179 | `WittVector.surjective_map_sub_mul_map`; `TauCeti.WittVector.frobeniusMod_eq_self_iff`, `exact_constantsMod_artinSchreierMod`, `artinSchreierMod_surjective` | perfect-ring, perfect-domain and absolutely-integrally-closed hypotheses distinguished |
| `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`, 183; `Groebner/Buchberger.lean`, 272 | `MonomialOrder.IsGroebnerBasis.basisQuotient`, `isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` | general monic Gröbner criterion and standard-monomial basis; establishing the box relations' Gröbner property remains work |
| `TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/PowerBasis.lean`, 65 | `TauCeti.AlphaP.powerBasis` | the one-variable zero-matrix characteristic-p case, not the headline for arbitrary matrices and rings |
| `Mathlib/AlgebraicGeometry/Morphisms/Affine.lean`, 108 | `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` | affine basic opens whose functions span1 imply affineness |
| `TauCeti/RingTheory/Henselian/Strict.lean`, 99; `Henselian/SmoothSection.lean`, 167 | `TauCeti.IsStrictlyHenselianLocalRing`, `TauCeti.HenselianLocalRing.comp_surjective_of_smooth` | henselian local ring with separably closed residue field; lifting from a smooth algebra |
| `TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`, 60; `Morphisms/Etale/Basic.lean`, 131 | `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`, `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective` | smooth rational points over separably closed fields and the étale isomorphism criterion |
| `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`, 72; `Frobenius/Relative.lean`, 232 | `TauCeti.AlgebraicGeometry.AbelianScheme`, `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom` | proper smooth group object with geometrically connected fibres; commutativity, constant dimension and an ample bundle are not fields of the carrier |

The three README-owned Lean names are exactly `boxIdeal`, `BoxAlgebra` and `exists_basis_boxMonomials`. The first two have real bodies and exist only to state the third. The finite index type is not restricted to `Fin n`, and the coefficient ring may be the zero ring. No definition has a sorry body, and there is no `set_option`, free predicate, hidden conclusion hypothesis or substitute headline.

Elaboration of `packages/CrystalsAndSyntomicWindows/Suggested.lean` with `lake env lean` from the pinned content checkout exited successfully. Its only diagnostic was the expected warning that the theorem at line58 uses `sorry`. A separate copy containing `#check @` for all three declarations also elaborated. Its types retained `R`, `[CommRing R]`, `I`, `[Fintype I]`, p and a; the theorem retained `hp : 1 < p`. There was no lost section binder and no type change to report.

Every sorried theorem was probed: there is exactly one. Replacing its proof by each of `simp`, `rfl`, `infer_instance` and `exact?` failed to close it. The generic `basisQuotient` lemma needs the nontrivial Gröbner-basis input; the nearby alpha-p power basis has narrower hypotheses. This is not padding. All Lean processes finished.

The headline inventory is:

- 1.5, the arbitrary-ring box basis: stated as `exists_basis_boxMonomials`, with the exact quotient and monomial values.
- 3.4, the coordinate Artin–Schreier sequence, injection, exactness and strict-henselian surjectivity: named in the module docstring as unavailable at the pins.
- 3.7, the sequence for E(A) over a base: likewise named there. Searches of the native abelian-scheme and group-scheme APIs found no universal-vector-extension carrier. Existing Witt-vector and elliptic-curve Verschiebung constructions do not supply that carrier or its universal lift. The generic abelian-scheme carrier alone does not make either headline statable.

The dependency command reported:

```text
depcheck: 161 roadmaps, 1041 edges, 0 problem(s)
```

The section command reported:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 2d7194c9426d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED defect was reported. The package owns the planned derivation-extension section as 1.6 and supplies the Jouanolou unit separately. The addition fits the supplier's Layer4, cites only locators already in the README, contains no record line, and does not rewrite the supplier's existing sections. `core = true` matches the arithmetic-geometric subject.

### Downstream use

The three statements were taken from the opening summary and the headline inventory of `Suggested.lean`; the opening also preserves the filed end goal through the crystal/window programme to the conditional function-field Birch–Swinnerton-Dyer formula.

Downstream use: box basis, 5 clauses: arbitrary commutative R → 1.5 and native `CommRing`; finite I and p>1 → 1.5 and theorem binders; quotient by the stated relations → `boxIdeal` and `BoxAlgebra`; specific box monomials → `exists_basis_boxMonomials`; freedom of rank p^|I| → the displayed basis indexed by `I → Fin p`.

Downstream use: coordinate Artin–Schreier sequence, 7 clauses: abelian scheme and universal extension → AbelianDualityAndLifting §1.1(a), PartII §1.2; prime p vanishing in R and t=Frob∘s → 2.3 conventions; maps pc and ṽ → 2.3(h),(i); injectivity and exactness on every R → 3.4(g),(h); degree p^n on fibres → AbelianDualityAndLifting §3.5(c) and 2.3(f); strict-henselian surjectivity → 3.4(h) and the native smooth-lifting declarations; totality over local extensions → 2.3(h), using 1.5. Its missing native UVE carrier is explicitly recorded in the Lean docstring.

Downstream use: arbitrary-base sequence, 7 clauses: arbitrary characteristic-p S and constant-dimensional A → 3.7 and native `AbelianScheme`; commutativity → AbelianSchemesAndArithmeticModuli A1.2; E(A), its vector kernel and base change → A4.2; relative F and natural V → native relative Frobenius and AbelianDualityAndLifting §3.5(a); pc and factored ṽ → 3.7(a),(b), with A0.3 rigidity; exactness, closed immersion and smooth surjection → 3.7(c), 3.4(a),(b),(d) and the fibre degree; strict-henselian points → the same native lifting inputs as 3.4(h). This headline also awaits the native UVE carrier; no stand-in was used.

### Filed text and source independence

| filed section, board issue 45401 | location here | comparison |
|---|---|---|
| §1 Rings of the punctured line | 1.1(a)–(l), derivation input 1.6 | reworded; native results are cited; end-map injectivity and its square are cited to NeronModelsAndHeights §1.1(a), whose arbitrary-ring statement specialises to the filed returning-subring map. corrected: F01 of the round-3 repair, the growth bound in the proof route; the filed order-bound statement is unchanged. |
| §2 Weakly complete test rings | 1.2(a)–(i), addition 4.27 | reworded; the filed Jouanolou addition is carried as the actual supplier unit under the next free id. Its content has not been replaced by another roadmap's similar result. The general henselian-pair statement in (j) is additional. |
| §3 Homomorphisms of fibres, universal lifts, coordinates and the two maps | 2.3(a)–(i) | reworded; test-ring parameter, all-ring universality for maps, vector-linearity, dimensions, signs and naturality retained. Earlier corrected nilpotent controls remain corrections, not changes to the filed quantifiers. |
| §4 Artin–Schreier sequence | 3.4, with its box lemma at 1.5 | moved/reworded; all eight clauses are carried, with (c) at 1.5. The headline remains T2 given the named Verschiebung degree class, with the source assembly supplying it; neither an unconditional replacement nor a weaker source-status claim is substituted. |

Filed text: 4 sections compared; departures: none.

The wording comparison covered the seven sampled passages and seven additional passages: Lang lifting, fibrewise injectivity, Jouanolou lifting, primitive independence, the manuscript comparison, the Lean docstring and the affine-torsor proof. Definitions and formulas use standard mathematical notation, but no copied prose passage or source-specific list was found. The Lean theorem uses an existential basis and this package's own names; it is not a declaration copied with matching name, binders and statement from OAI26lib.

The dominant source is a formal development rather than a book with a conventional table of contents. Its directory/module arrangement was compared with the layers. Layer1 combines LaurentSeries, WeakCompletion and the box algebra from CrystallineCohomology; Layer2 combines fibre maps, universal lifting and coordinates; Layer3 combines exactness and the new base-scheme argument. The dependency chains `1.6 → 1.1(c)` and `1.5 → 2.3(h) → 3.4`, together with tangent and lifting inputs, explain this mathematical order. It is not a chapter-by-chapter reproduction. Milne's contents and Asok's section sequence likewise do not determine the roadmap's arrangement.

Source independence: 14 passages compared with 4 readable sources; no copied prose or reused table found. OAI26lib has the largest share, 40 of 45 source citation groups in the mathematical text (excluding references and convention-only mentions, counting a multi-locator citation as one group). Its directory/module contents were compared: independent organisation. Jou73 remains unread.

Research link: The sequence feeds OpenAI's 2026 formal function-field Birch–Swinnerton-Dyer construction, `Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD`. The README explains its role in the crystal and syntomic-window route to the conditional leading-coefficient formula. Milne's 2006 III Theorem5.1 gives the related height-one duality sequence.

Scope: POSSIBLY OUT OF SCOPE — Arithmetic geometry. Decision1 covers OAI26lib's box and coordinate Artin–Schreier headlines. The additional arbitrary-base E(A) headline is not stated there; no refereed source for its full generality was verified. MilneADT (BookSurge, 2006, title pages verified) supplies the height-one comparison. Jouanolou's device is cited to Springer LNM341 (1973), its venue confirmed in Asok09's bibliography. Native polynomial, Witt-vector and abelian-scheme APIs provide the lowest inputs. The remaining scope decision concerns the added headline, not the mathematical field.

## Beyond the filed text

The package additionally states the henselian-pair lifting form 1.2(j), the derivation-extension theorem 1.6, the arbitrary-base sequence 3.7, and the explicit finite-cover affine-torsor proof. It gives a monic Gröbner route for 1.5, universe-general forms beside the source's universe-zero forms, and discriminating checks. These additions were reviewed on their mathematics; the scope question for 3.7 is separate. The corrected filed growth route and corrected checks were not restored to their earlier erroneous forms.

## Not verifiable

- Jou73 Lemme1.5 is settled as uncertified in the manifest. Its text was not read and was not requested again. The explicit supplier proof and Asok09 comparison were checked instead; this does not certify Jouanolou's original wording or numbering.
- OAI26lib was read as formal source text, including the degree-class assembly, but was not built against its own dependencies. No claim of an independent kernel verification of that external collection is made.
- AbelianDualityAndLifting and its PartII are readable board designs. Their cited statements and planned supplier units were verified as plans; their future implementation and eventual assigned addition numbers cannot be verified yet. This limitation does not turn their stated contracts into nonexistent mathematics or assert that those units are already on main.
- No refereed source stating the full additional 3.7 headline was verified. Its written argument was reviewed; the human scope question remains.

Automatic checks set aside as false positives: “SchemeAndStackFoundations §4.27 … #7915 … that pull request must merge first.” The package supplies its own Jouanolou §4.27, whereas pull request7915's §4.27 is the ample-zero-scheme connectedness result. This is the numbering collision C01, not a mathematical supplier dependency. The two unresolved-name leads for AbelianDualityAndLifting and its PartII resolve to their readable board designs; their availability is described above.

## Source issues

- **Error** in Asok09 at Proposition4.3, printed p.4: the source says the nonvanishing open of each induced function is a product with affine space; it should be an affine principal open in the affine inverse image; affects the proof.
- **Error** in Asok09 at Remark4.4, printed p.4: the source says a vector-bundle torsor is a principal torsor under the affine linear group; it should be an associated affine-space bundle of an affine-frame torsor; affects a stated result.

For the first witness, two unit sections over a field give `λ₀+λ₁=1`, with total space `𝔸¹` but `D(λ₀)=𝔾_m`. For the second, a rank-one vector torsor has fibre dimension1, whereas a principal affine-linear-group torsor has fibre dimension2. These source mistakes are not repeated by the package.

## For the human reviewers

- `packages/CrystalsAndSyntomicWindows/README.md`, 3.7, lines 1171–1240, adds the arbitrary-base E(A) headline. OAI26lib states the coordinate headline; MilneADT III Theorem5.1 states the height-one comparison. Coverage of this added headline by the scope decision remains to be decided.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5b99b0e7c92558815f101d8edd8eaa06c7a7553a", "job": "REV-PKG-CrystalsAndSyntomicWindows~4", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
