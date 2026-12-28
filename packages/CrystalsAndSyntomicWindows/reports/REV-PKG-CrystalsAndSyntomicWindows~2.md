<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8143467419 -->
Review (codex) of 09d5a04

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is arithmetic geometry. Decision 1 covers OAI26lib's box basis and coordinate Artin–Schreier theorem despite their unrefereed source. The additional arbitrary-base E(A) headline in 3.7 is written here, not carried by that development; no refereed statement of that full headline was verified. MilneADT (BookSurge, 2006, verified in the text) supplies the height-one comparison, not that full statement. The lowest inputs are native polynomial, Witt-vector and abelian-scheme APIs. This source-coverage question is for the maintainers, not a mathematical finding.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 4 sources, with no copied prose found; largest share OAI26lib, 40 of 45 citation groups, excluding bibliographic and convention-only mentions and counting a multi-locator citation as one group. The seven sampled sections and the additional passages on Lang lifting, fibrewise injectivity, Jouanolou lifting, primitives, the manuscript comparison, the Lean docstring and the affine-torsor proof were compared. The three mathematical layers do not reproduce a source's contents: they mix LaurentSeries, WeakCompletion, InfinitesimalLifting and CrystallineCohomology files. In particular 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) are forced dependencies. The Lean declaration names and signatures differ from Box.lean's `Box`, `AlgebraK` and constructed `basis`; no formal declaration was copied.

**Research link:** the Artin–Schreier sequence is an input to OpenAI's 2026 formal function-field BSD construction, as `Assembly/BirchSwinnertonDyer.lean` explicitly shows. The README names the chain through crystals and syntomic windows to the conditional leading-coefficient formula. Milne's 2006 III Theorem 5.1 is the related height-one duality sequence.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The order-bound route uses degree k where the weak-completion definition requires k + 1.

   The proposed expansion excludes even the Laurent polynomial `T`, so an implementer cannot use it to prove the order bound. In 1.1(j), `packages/CrystalsAndSyntomicWindows/README.md`, lines 375–378, the coefficient `y_k` is said to use at most `k` multiplications from the finite set. Take `A = ℤ[T,T⁻¹]`, `S = ℤ`, a prime `p`, and `x = T`. The asserted expansion forces `y_0 ∈ ℤ`, hence `T = y_0` in `𝔽_p[T,T⁻¹]`, which is false. OAI26lib, `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/WeakCompletion.lean`, `Growth` (extraction lines 173–174), instead uses degree `k + 1`; `Digits.cut_deg` (lines 273–276) gives degree at most `n` for the truncation modulo `pⁿ`.

   Replace `k` by `k + 1` in that sentence. This leaves the bound `−cn` unchanged: every retained index satisfies `k < n`, so `k + 1 ≤ n`. For the counterexample, take `s = {T}`, `y_0 = T` and all other coefficients zero. The analogous sentence in 1.6, lines 720–723, already has the correct `m + 1`. The filed text, board issue 45401, §1(j), contains the same slip; record this mathematical correction against R01 when repairing it.

2. **F02** (P2) Adic surjectivity from surjectivity modulo an ideal requires linearity.

   The supplier summary promises a theorem for additive maps which the cited declaration does not prove and which is false. Under “From Mathlib”, `packages/CrystalsAndSyntomicWindows/README.md`, lines 1352–1354, the description of `surjective_of_mkQ_comp_surjective` permits an additive map between arbitrary `I`-adic modules. Let `B = k⟦t⟧`, `I = (t)`, and let `f : B → B` send a series to its constant coefficient. Both modules are complete and separated, and the composite `B → B/I = k` is onto, but `im f = k` does not contain `t`. In particular `f(t·1) = 0`, whereas `t·f(1) = t`.

   Say “a `B`-linear map between `B`-modules”, with the same ideal `I ⊆ B`, in this supplier entry. The pinned declaration explicitly takes `f : M →ₗ[B] N` in `Mathlib/RingTheory/AdicCompletion/Functoriality.lean`, line 446. The application in 1.1(g), lines 293–296, is sound: an additive map is `ℤ`-linear and the ideal there is `(p) ⊆ ℤ`. No change to that application is needed.

3. **F03** (P2) The box-basis route must handle zero linear terms before comparing leading monomials.

   The claimed distinctness in the reduction argument fails for the zero matrix, an essential case of the headline theorem. In 1.5, `packages/CrystalsAndSyntomicWindows/README.md`, lines 671–674, both products `L_j g_i` and `L_i g_j` are asserted to have distinct leading monomials. With `R = ℤ`, `p = 2`, two variables and `a = 0`, both products are zero and the S-polynomial is zero. Thus there are no two nonzero leading terms to compare (and a total leading-exponent convention gives the same value for both).

   Separate the zero summands: if either `L_i` or `L_j` is zero, the displayed representation has at most one nonzero summand and reduces directly to zero; if both are nonzero, the exponent argument proves distinctness. Also dispose of the zero coefficient ring before asserting that the leading coefficient of `g_i` is `1` as a nonzero leading term: the quotient and every free module are then zero, and the claimed basis exists directly. The zero-matrix example now has remainder zero immediately, while the nonzero case retains the stated Buchberger route. The pinned criterion itself correctly qualifies its leading-coefficient hypothesis by `g ≠ 0` (`TauCeti/RingTheory/MvPolynomial/Groebner/Buchberger.lean`, line 272).

4. **F04** (P2) The two negative controls require nontrivial coefficient rings.

   The counterexamples currently assert nonzero behaviour in cases where the conventions allow the zero ring. In the second Check of 1.1(k), `packages/CrystalsAndSyntomicWindows/README.md`, lines 426–427, take `n = 0`: `W_n = W/(1) = 0`, so the proposed `g = 1` is also zero. In the second Check of 1.5, lines 696–697, take `R = 0`: `R[x] = 0` does have a basis indexed by a singleton, contrary to the assertion that it is not free of rank one.

   Make these explicitly chosen counterexamples, for example `n = 1` in the window Check and `R = ℤ` in the box Check. Then `1 ≠ 0` in `W_1 = 𝔽̄_p`, and `ℤ[x]` is not cyclic as a `ℤ`-module, since `1` and `x` are linearly independent. Keep the main theorems in their present generality, including `n = 0` and the zero ring.

**Summary.** Possibly out of scope: the additional arbitrary-base headline has no verified refereed statement, and the formal development does not carry that generalisation. The previous blocking finding is repaired, but four further P2 findings concern the growth convention, an omitted linearity hypothesis, and zero cases in a proof and two Checks. The Lean acceptance test passes; there is one small correction about an addition-number collision and no format notes.

## C01 — The second addition to merge under SchemeAndStackFoundations 4.26 must be renumbered with its citations.

The Jouanolou unit correctly takes the next available id on main, but other open additions already use it. At their heads, `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has 4.26 for monomial ideal sheaves in pull request 7690, line 9129; a blow-up embedding in pull request 7915, line 9107; fixed-determinant deformation in pull request 8268, line 9335; and Bertini in pull request 8589, line 9116. These are different statements from `packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`, line 1. The second to merge renumbers its addition and its citations. This carries forward the previous C03; it does not require changing the currently valid id in this package.

## Verified sound

The seven sampled sections, all changed passages, their uses elsewhere in the package, the three headlines, the supplier addition and the four filed sections were reviewed. For unchanged material, the previous adversarial rows were used only where they contained actual values; the source and supplier checks below were made again. No maintainer notes were supplied. No source text was executed. The package's mathematical files and the author's source-manifest entries are unchanged.

The previous blocking finding and the related repairs were checked individually:

| previous remark | present passage and evidence | assessment |
|---|---|---|
| F01, also called R01: split ordinary Frobenius kernel | README 1232–1239 now says “connected of multiplicative type, a form of `μ_p`”. For `y² = x³ + x` over `𝔽_5`, the three affine points are `(0,0)`, `(2,0)`, `(3,0)`; with infinity there are four, trace two, and no nonzero rational 5-torsion. | repaired |
| C01: smooth rational points and henselian lifting | README 1120–1123 and 1224–1227 name `denseRange_rationalSections` and `comp_surjective_of_smooth`; both are also on the needs lines and in the contracts. Their field/smoothness and henselian-local/smooth-algebra hypotheses fit the stated fibres. | repaired |
| C02: totality tested over nilpotents | README 923–928 says “for `R` a field” and adds `v = w^(p−1)` over `R = S`. In `S[u]/(u^p)`, `u·w^(p−1)` is a nonzero monomial, whereas `w·w^(p−1) = 0` in `S`. | repaired |
| C03: addition id | The unit still begins “4.26 Jouanolou's device”; main still ends this layer at 4.25. The four open heads were checked directly. | retained correctly; C01 above |
| C04: abelian-scheme structure | README 1161–1164 cites “AbelianSchemesAndArithmeticModuli §A1.2(2)” for commutativity and assumes “whose relative dimension is constant, equal to `g`”. The native structure has neither field. | repaired |
| N01: process wording | README 90 says “are the roadmaps of the family this one builds on”; the removed build and merge-order narrative is absent from the reviewed README. | repaired |
| N02: indirect needs for board-only suppliers | README 91–103 keeps clause ids in the Dependencies and explains the references. The three suppliers still have readable designs, but no package README in the supplied package index or listed open head. | the stated reason for not applying the note still holds; not re-raised |
| N03: full citations in the addition | The unit retains “Jouanolou 1973” and “Asok 2009” with titles and locators. It is a unit alone, rather than an edit to the supplier's bibliography. | the stated reason for not applying the note holds; not re-raised |
| N04: prime-quotient induction | README 552 and 568–569 name `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`. Its zero, prime-quotient and extension cases are exactly those needed for tensor injectivity. | repaired |

The repair's correction to the preceding review's finite-field aside is also right: for the ordinary curve above, the recurrence `s_0 = 2`, `s_1 = 2`, `s_n = 2s_(n−1) − 5s_(n−2)` gives point counts `4, 32, 148, 640`. The first splitting extension for its order-five étale kernel has degree four, not two. That aside was not inserted into the README.

The sampled source check used the recorded commit 25d68c0 throughout. The source files are cited below relative to OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, except the explicitly named `NumberTheory` file. Formal-source locators are declarations, not printed pages. The manuscript and Milne page numbers were checked against their printed running heads, not extraction page markers.

| sampled section | source text opened | outcome |
|---|---|---|
| 1.1 Rings of the punctured line | `LaurentSeries/{Defs,Basic,GWDefs,GW,Weak,Bound,WDefs,Witt,Lang,Periodic,Completion,Local,Ops,Window}.lean`; in particular `Returns`, `order_bound`, `GW.Support`, `project_mul_σ`, `proj_mul_σ` | The returning/periodic distinction, arithmetic/geometric Frobenius, signed Euler derivations, support and window inequalities agree. The route's growth index needs R01; the source uses `n + 1`. |
| 1.2 Weakly complete test rings | `WeakCompletion/{Interpolation,Tester,JetProjective,Fiberwise,Taylor,Descend,LiftPoint}.lean`: `WTest.interpolation`, `jet_projective`, `jet_finite`, `injective_lTensor`, `jet_ext`, the descent and lifting declarations; the cited affine-lifting support file | Natural-number `p` versus prime `p`, regularity, finite/flat modules, smoothness, domain fibres and the reduction conditions were compared with the statements. The general henselian-pair formulation 1.2(j) is the separate route through the addition and SchemeAndStackFoundations 0.14. |
| 1.5 The box algebra | `CrystallineCohomology/Box.lean`: `Box`, `card_box`, `independent`, `span`, `basis`, `independent_x`, `Solves`, `exists_map`, `ext` | The basis is for arbitrary commutative coefficients and `1 < p`, not only characteristic `p`. The source supports the headline; R03 concerns the replacement prose proof. |
| 1.6 Derivations of weak completions | `LaurentSeries/Weak.lean`: `growth_derivation`, `weakDAdd`, `weakD`, `weakD_in`; `LaurentSeries/Completion.lean`: `deriv`; the `Growth` definition in `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/WeakCompletion.lean` | The derivation preserves the coefficient subring and sends a degree-`m + 1` expression to one of degree at most `m + 1` in `s ∪ d(s)`. The uniqueness argument uses separation and `W = A + pⁿW`, not analytic continuity added as an assumption. |
| 2.3 Fibres, lifts, coordinates and the two maps | `WeakCompletion/{Fro,HomTan,HomFrob,HomVersch}.lean`; `InfinitesimalLifting/{UniversalLift,MapOver}.lean`; `CrystallineCohomology/{Here,VerschCart,UVDim,TanI,Coord,TanBasis,TanBasisLift,PC,VectorPC,Vtil}.lean`; `LieAlgebras/BC.lean` | Domains, twists, naturality, the two conditions determining the universal lift and the column convention for `M` match. `LieAlgebras/BC.lean`, lines 21–40, gives finite projective tangent modules and base change for a smooth group; it was fetched legally from the same author's repository. Totality quantifies over local extensions, not just points of the initial ring. |
| 3.4 Artin–Schreier sequence | `CrystallineCohomology/{ASSpec,ASProof,ExactCriterion,KernelAlgebra,KernelRank,Primitive,LinearInd,FullSolution,ASField}.lean`; `AbelianVarieties/VerschSpec.lean`; `Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD` | The four fields of `AS` give precisely the four clauses. The assembly at extraction lines 229–232 supplies the Verschiebung-degree class. The intermediate field-fibre, primitive-element, rank and smoothness arguments have the stated inputs. No external Lean build was claimed or attempted. |
| 3.7 Arbitrary-base sequence | The written route against AbelianSchemesAndArithmeticModuli A0.3, A1.2 and A4.2; MilneADT III Theorem 5.1 and Lemma 5.3, printed p. 267 (extraction lines 9595–9620) | Milne's finite flat height-one group is the Frobenius kernel of the dual, not `ker V`. The last-map sign is reversed as stated. The arbitrary-base UVE headline is a derivation here, not a theorem identified in OAI26lib; see the scope limitation below. |

The remaining cited support files were examined for the steps used here: the residue-field descriptions, smooth relative dimensions, vector-group Lie coordinates, base change of extensions, algebraically closed points of surjective morphisms, and smooth vector groups in `NumberTheory/Transcendence/{Geo,MixedTate/AV,Deep/Et}`, together with the two `EtaleCohomology` files. The manuscript's §1.2, p. 2, has the good-reduction point count; Definition 13.3, p. 63, the trace; the proof of Lemma 13.7, p. 67, the application of Lang's theorem; and §13.3.1, p. 69, `FV = VF = p`. These are comparison citations, not substitutes for the Artin–Schreier proof.

Asok09 Proposition 4.3 and Remark 4.4, printed p. 4, support the affine-torsor construction under the note's separated Noetherian conventions. The addition supplies its own argument in greater generality: `s` is locally split; the functions `λ_j(s_j)` sum to one; their principal opens are affine; and the pulled-back torsor over an affine scheme has zero quasi-coherent H¹. Thus it does not silently transfer the note's hypotheses to an unrestricted base. Two slips in that note are recorded under Source issues. Jou73 remains uncertified.

The adversarial computations below include all seven sampled sections, the three headlines and every finding. A value in a finite field is a field value, while scheme lengths and nilpotent points are kept distinct.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a), Frobenius direction | `𝔽_8`, `α³ = α + 1` | `a(α) = α²`; `φ(α) = α⁴ = α² + α`; `a(φ(α)) = α` | inverse convention correct | none |
| 1.1(b)–(d), Laurent operations | `T⁻¹`, `p = 2`; `T·T⁻¹`; `1/(1−pT)` | `δσ(T⁻¹) = −2T⁻² = pσδ(T⁻¹)`; constant coefficient of the product is `1`, versus `0·0`; inverse coefficients are `p^i` for `i ≥ 0` | Euler operator and additive coefficient maps identified | none |
| 1.1(e), evaluation | `p = 2`, `u = 1` | evaluation of `1/(1−2T)` is `−1`; `1/(1−2) = −1` | convergent evaluation agrees | none |
| 1.1(f)–(g), Lang and periodicity | identity on `𝔽_p`; finite sets of Witt coordinates; `p = 0` on a coefficientwise Frobenius ring | `x−x = 0`, not onto a nonzero field; finitely many coordinates lie in one finite extension; `px = 0` always periodic although `x` need not be | positive iterate and regularity restrictions matter | none |
| 1.1(h)–(i), ends | `T` at infinity | `ι_∞(δT) = T⁻¹`; signed local derivation gives `−(−1)T⁻¹ = T⁻¹` | sign correct | none |
| 1.1(j), growth | `x = T`, `S = ℤ`, modulo `p`; corrected `y_0 = T` | claimed degree zero gives a constant, not `T`; degree one gives `T` and the truncation degree is `1 ≤ n` for `n ≥ 1` | false route, correct bound | R01 |
| 1.1(j), support | `1/(1−pT)`, `n = 2` | coefficient at 1 is `p ≠ 0 mod p²`, coefficients at `i ≥ 2` vanish; support 1 works, support 0 fails | support is substantive | none |
| 1.1(k), window kernel | `j = 0`, `n = 0` and `n = 1` | at `n = 0`, `g = 1 = 0`; at `n = 1`, `g = 1 ≠ 0`, both tails of order zero contain it | counterexample needs a nonzero quotient | R04 |
| 1.1(k), multiplication | `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1,0)` | `proj(x) = (0,1,0)`; both sides of the multiplication rule are `(0,0,1)` | sign and index checked | none |
| 1.1(l), scalar matrices | `p = 3`, coefficients `ℤ/9`; `p = 0` | `D(3,0) = 0`; `DE = ED = 3·id`; for `p = 0`, a Frobenius lift forces `0 = 1` | no unjustified injectivity of D | none |
| 1.2(a)–(c), interpolation | `A = 𝔽_p`, dual numbers | `𝔽_p[X] → 𝔽_p[ε]`, `X ↦ ε`, has kernel `(X²)`; evaluations at 0 and 1 give the two endpoints | square-zero and endpoint conditions distinguish the construction | none |
| 1.2(d), tester | `R = K`, `W = A†`; square-zero elements | reduction maps are identities on `K`; a zero element maps to zero, while the class of `ε` in `K[ε]` remains nonzero | compatible tester, not arbitrary unrelated rings | none |
| 1.2(e), jets | `m = 0,1,2`; `A = ℤ[x]/(2x)` | jets are `0`, `R`, and for `R[x]` the free module `R ⊕ Rx`; the nonsmooth example has `ℤ ⊕ (ℤ/2)x` at order two | smoothness prevents torsion in the claimed projectivity | none |
| 1.2(f), fibrewise injectivity | multiplication by 2 on `ℤ`; zero ring | tensor with `𝔽_2` is the zero map on `𝔽_2`, not injective; over the zero ring both modules are zero | field-fibre hypothesis and zero case correct | none |
| 1.2(g), Taylor injectivity | `A = R × R`, augmentation to first factor | for `e = (0,1)`, `e^m = e`, so every jet image of `e` is zero although `e ≠ 0`; fibre has two components | domain-fibre assumption excludes the example | none |
| 1.2(h), descent | `𝔽_p[x] ⊂ 𝔽_p(x)`, `A = 𝔽_p[t]`, `p = 0` | tensors are `𝔽_p[x,t] ⊂ 𝔽_p(x)[t]`; `t+x` descends with coefficients `{1,x}` | ordinary-tensor boundary agrees | none |
| 1.2(i)–(j), lifting | `𝔾_m`, pairs `(ℤ_5,(5))` and `(ℤ,(5))` | residue units lift in the first; the second has images of units `{1,4}`, missing `2 ∈ 𝔽_5×` | henselian hypothesis used | none |
| 1.5 headline and Lean theorem | `I = ∅`; one variable, `p = 2`, `R = ℤ/4`, `a = 0`; two variables with cross matrix | empty index gives `R` and one empty monomial; basis `1,x`, roots `{0,2}`; cross relations give `x₁⁴ = x₁` and basis `1,x₁,x₂,x₁x₂`, four points over `𝔽_4` | arbitrary-ring statement matches Lean | none |
| 1.5 S-polynomial route | `R = ℤ`, `p = 2`, `a = 0`, two variables | `L_j g_i = 0 = L_i g_j`; S-polynomial `0`; no distinct nonzero leading terms | zero branch missing in prose | R03 |
| 1.5 negative control | `p = 1`, `a = 1`, `R = 0` versus `R = ℤ` | relation `0`; zero polynomial ring has a singleton basis, while `ℤ[x]` contains independent `1,x` | coefficient ring must be chosen nontrivial | R04 |
| 1.6 derivation extension | `Σ p^m T^m`; Euler versus ordinary derivative | Euler derivative `pT/(1−pT)²`; ordinary derivative `p/(1−pT)²`; at `C = A`, both are their ordinary adic extensions | finite-set growth argument preserves degree | none |
| 2.3(a)–(c), tangent/F/V | `𝔾_a`, `𝔾_m`, dual numbers | `(1+εu)(1+εv) = 1+ε(u+v)`; derivative of Frobenius is zero; `V_Ga = 0`, `V_Gm = id` and `VF = [p]` | tangent and direction conventions agree | none |
| 2.3(d)–(e), universal lift | zero abelian scheme, rank zero; identity homomorphism | all cocycles and correction vectors are `0`; unique zero-object lift; identity satisfies both defining laws and uniqueness forces the identity lift | no arbitrary-map stand-in | none |
| 2.3(f)–(g), coordinates | rank one; base with dimensions one and two on different components | vector tangent maps to `(0,v)`; dimensions `1 + 1 = 2`; no single `g` describes the two-component family | block order and constant-dimension hypothesis checked | none |
| 2.3(h), repaired totality | `S = 𝔽̄_p[w]/w^p`; `v = w^(p−1)`; extension by `u^p = 0` | `wv = 0`; `uv ≠ 0` is a box monomial; for a field scalar `v ≠ 0`, `wv ≠ 0` | repaired Check distinguishes field scalars from nilpotents | none |
| 2.3(h)–(i), pc and ṽ | vector part, `p = 2`, `M = 1`; arbitrary lift composition | `pc(t) = t²−t`, tangent `−1`; `pc∘ṽ` has image under `i` equal to `p x − p x = 0` | sign and kernel law correct | none |
| 3.4(a), fibre criterion | `0 → 𝔾_a → 𝔾_a²` versus `0 → 𝔾_a → 𝔾_a` | first dimension requirement is `2 + 0 = 1`, false; second is `1 + 0 = 1`, true | criterion excludes the nonsmooth embedding | none |
| 3.4(b), isogeny kernel | `[p]` on `𝔾_m` in characteristic p | kernel algebra `K[t]/(t^p−1)` has length p, but one geometric point | degree counts scheme length | none |
| 3.4(d)–(f), primitives and solution scheme | `p = 3`, `K[w]/w³` | `Δw = w⊗1+1⊗w`; degree-two convolution gives `2! = 2 ≠ 0`; three box monomials versus dimension three | independence gives an isomorphism, not just a point count | none |
| 3.4 headline | over `𝔽_p`, rank n; rank zero | `#E = p^n #A`, kernel has `#A` points, so image size `p^n`; at rank zero all groups are trivial | consistent with exactness | none |
| 3.4(h), repaired lifting | strictly henselian `𝔽̄_p⟦t⟧`; vector polynomial over `𝔽_2` | algebraically closed special fibre has a point; in `𝔽_2`, `z²−z` has image `{0}`, so `z²−z = 1` has no root | strict henselianity is a real condition on the lifting input | none |
| 3.7 rigidity and factorisation | difference `V_E − E(V)`; rank zero | vector restriction is `−u_V`; split pushout forces `u_V = 0`, difference zero; for `g = 0`, all three groups are S | universal linearity, not arbitrary additive polynomials, is used | none |
| 3.7 ordinary and supersingular Checks | `y²=x³+x` over `𝔽_5` and `𝔽_3` | counts `4,4`, traces `2,0`; derivative of `t^p−mt` is `−m`; over `𝔽_5`, roots are all five for `m=1`, only zero for `m=2,3,4` | previous F01 repaired | none |
| 3.7, Milne comparison | ordinary elliptic curve, `N = ker F_(A∨)` | `N` has length p and cotangent dimension one; `Nᴰ = ker V` is étale with cotangent dimension zero | identifies the correct height-one group | none |
| supplier summary, adic surjectivity | constant projection on `k⟦t⟧`, `I=(t)` | reduction image k; full image k, missing t; `f(t)=0 ≠ t f(1)` | additive version false | R02 |
| addition 4.26 | `X=Spec A`, one unit section; `ℙ¹` with two coordinate sections; one noncovering section | first torsor is X with kernel zero; second has fibres `𝔸¹`; last maps only onto `𝔸¹ ⊂ ℙ¹` | covers and affine lifting used | none |

The supplier citations resolve as follows. “Design” means the actual readable `packages/<name>/design/README.md`, not a package inferred to exist elsewhere. Main's missing future addition is not represented below as an existing main section. The ownership and statement of each such input are explicit in its earlier supplier's design.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a)–(b) | NeronModelsAndHeights §1.1(a) | design | yes: Laurent rings, coefficients and the two inclusions | general coefficient rings |
| 1.1(c), (e), (j), 1.2(a)–(d), (g)–(h), 1.6 | AbelianDualityAndLiftingPartII §1.1(a) | design | yes: growth, weak completion, reductions, extension of maps, regularity, test and dagger-finite rings | coefficient degree is n+1 |
| 1.1(c), (f)–(i), (l) | AbelianDualityAndLiftingPartII §1.1(b) | design | yes: onto reduction with kernel pR | |
| 1.2(a) | AdicSpacesPartIV Layer F1, section on weak completeness relative to a subring | ADL Part II design, Addition 5 | yes: integral algebra with separated p-adic filtration | unit not yet on main; no claim that F1.5 alone supplies it |
| 1.2(i)–(j), 2.3(d)–(i), 3.4 | AbelianDualityAndLiftingPartII §1.2(b)–(c) and its Comparison | design | yes: cocycles, coordinate extensions, universality, smooth E, rank n and comparison with E(A) | Comparison at lines 298–313 |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5(d) | design | yes: weakly complete rings and kernel in radical of pR give henselian lifting | statement at lines 610–617 |
| 1.2(i)–(j) | SchemeAndStackFoundations §4.26 / Layer 4, Jouanolou's device | this package's addition | yes: affine torsor and lifting of every affine test scheme | C01 |
| 1.2(j) | SchemeAndStackFoundations §0.14 | main | yes: smooth algebra lifting over henselian pairs | section starts line 1445 |
| 2.3(a), (g) | AbelianDualityAndLifting §1.1(g) | design | yes: tangent modules, scalar base change and tangent maps | |
| 2.3(a)–(c), 3.4(b), (h) | AbelianDualityAndLiftingPartII §1.1(c) | design | yes: homomorphisms over fibres and Cartesian description | |
| 2.3(b), (c), (i), 3.7 | AbelianDualityAndLifting §3.5(a) | design | yes: smooth groups, natural V, VF=FV=[pⁿ], uniqueness | |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | pull request 8589, b7db0ce | yes: commutative groups over a field and Lie algebras | |
| 2.3(g) | SchemeAndStackFoundations Layer 3, tangent modules of a group scheme over a base | ADL design, Addition 8 | yes: Tan as the dual of invariant differentials, naturality and base change | unit not on main |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1, Lie bundle of a smooth group scheme | NeronModelsAndHeights design, addition A3 | yes: finite locally free Lie bundle and base change | unit not on main |
| 3.4(a), headline | AbelianDualityAndLifting §1.1(a) | design | yes: groups and projective abelian schemes | |
| 3.4(b) | AbelianDualityAndLifting §2.3 | design | yes: finite flat surjective isogenies and their degree | |
| 3.4(g), 3.7 field fibres | AbelianDualityAndLifting §3.5(c) | design | yes: degree p^(ng) over fields | |
| 3.4(h) | SchemeAndStackFoundations §2.9 | main, line 5215 | yes: vector groups and big-site additive sheaves | |
| 3.7 | AbelianSchemesAndArithmeticModuli §A0.3 | main, line 284 | yes: functions on an abelian scheme after every base change | |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.2(2) | main, line 387 | yes: commutativity over arbitrary bases | repair checked |
| 3.7 | AbelianSchemesAndArithmeticModuli §A4.2 | main, line 1716 | yes: E(A), linear maps on the vector kernel, universal property and base change | not universality for arbitrary additive maps |
| 3.7 final Check | AbelianDualityAndLifting §3.5(b) | design | yes: adjunction of F and V | used over a field, satisfying its locally Noetherian hypothesis |
| 3.7 final Check | AbelianSchemesAndArithmeticModuli §A3.5 | main, line 1339 | yes: Cartier-dual kernel of a dual isogeny | |
| addition 4.26 | SchemeAndStackFoundations §0.1 | main, line 139 | yes: quasi-coherent algebras and relative-spectrum input | |
| addition 4.26 | SchemeAndStackFoundations §0.2 | main, line 196 | yes: relative spectra and affine morphisms | |
| addition 4.26 | SchemeAndStackFoundations §2.3 | main, line 4831 | yes: torsor classes and H¹ comparison | |
| addition 4.26 | SchemeAndStackFoundations §2.6 | main, line 4982 | yes: vanishing of positive quasi-coherent cohomology on affines | |

The comparison-only citations also resolve at main: AdicSpacesPartIV F1.5, line 3526, has the complete-DVR weak completion; PadicDifferentialEquationsAndRigidCohomology RD.0.4 and RD.0.5, lines 273 and 298, have Laurent substitutions and the integral Amice ring; ReductiveGroups 7a.2, line 3663, and ReductiveGroupsPartII RG2.3.7, line 4871, have Lang's theorem; AdditivePolynomialsAndWoundUnipotentGroups 1.4, 3.3 and 3.4, lines 257, 478 and 538, have primitives, U(M), and groups killed by p. Their narrower coefficient or geometric hypotheses are not used to narrow this package's box theorem.

The current mechanical outputs are:

```text
depcheck: 178 roadmaps, 1062 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every needs clause and each layer's dependency paragraph was read. There is no upward edge or cycle. The package's own planned weak-completion-derivation input is delivered as 1.6 and recorded in `additions.json`; it is not left as a gap. The Jouanolou addition belongs in the specified layer, preserves the supplier's numbering, and contains no record line or hidden instruction.

Library evidence at the pins includes the following declarations. These are native inputs, not additional target declarations:

| pinned file | declarations opened and relevant restriction |
|---|---|
| Mathlib/Dynamics/PeriodicPts/Defs.lean:199 | `Function.periodicPts`, positive period |
| Mathlib/RingTheory/AdicCompletion/Functoriality.lean:446 | `surjective_of_mkQ_comp_surjective`, linear map, precomplete source, Hausdorff target; R02 |
| Mathlib/RingTheory/WittVector/Teichmuller.lean:93; Frobenius.lean:305; Compare.lean:199 | `teichmuller`, `frobenius_bijective` under perfectness, `equiv` with ℤ_p |
| Mathlib/RingTheory/WittVector/FrobeniusFractionField.lean:152 and :199; DiscreteValuationRing.lean:87 | `RecursionBase.solution_ne_zero`, `frobenius_frobeniusRotation`, `isUnit_of_coeff_zero_ne_zero`; algebraically closed field and nonzero zeroth coefficients where required |
| Mathlib/RingTheory/Ideal/AssociatedPrime/Finiteness.lean:114 | `IsNoetherianRing.induction_on_isQuotientEquivQuotientPrime`, finite modules and Noetherian ring |
| Mathlib/RingTheory/Filtration.lean:391 | `Ideal.mem_iInf_smul_pow_eq_bot_iff`, finite module over a Noetherian ring |
| TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222; Quotient.lean:158; Map.lean | `weakCompletion`, `quotientPowEquiv`, `map`; finite-type algebra over arbitrary coefficient ring, not a DVR-only carrier |
| TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35 | `LaurentPolynomial.instIsPrincipalIdealRing`, field coefficients |
| TauCeti/RingTheory/DeltaRing/Basic.lean:148 | `TauCeti.DeltaRing.IsFrobeniusLift`, divisibility condition for natural p |
| TauCeti/RingTheory/WittVector/Units.lean:252; DifferenceEquation.lean:67 | `p_mem_nonZeroDivisors_iff_isReduced`; `surjective_sum_mul_iterate_frobenius`, positive iterate and a unit coefficient over the algebraically closed field |
| TauCeti/RingTheory/WittVector/PadicConstants.lean:111, :224, :240 | `padicConstants_injective`, `constantsMod_injective`, `frobenius_eq_self_iff`; nontrivial/domain hypotheses as used |
| TauCeti/RingTheory/WittVector/ArtinSchreier/Basic.lean:63, :121, :145, :179 | `surjective_map_sub_mul_map`, `frobeniusMod_eq_self_iff`, `exact_constantsMod_artinSchreierMod`, `artinSchreierMod_surjective`; perfectness and the stated domain/absolute-integral-closure assumptions |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183; Buchberger.lean:272 | `IsGroebnerBasis.basisQuotient`, `isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`; units for nonzero leading coefficients |
| TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/PowerBasis.lean:65 | `TauCeti.AlphaP.powerBasis`, the one-variable zero-matrix special case, not the full box theorem |
| TauCeti/RingTheory/Henselian/Strict.lean:99; SmoothSection.lean:167 | `IsStrictlyHenselianLocalRing`, `HenselianLocalRing.comp_surjective_of_smooth` |
| TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean:60 | `Scheme.Hom.denseRange_rationalSections`, smooth scheme over a separably closed field |
| TauCeti/AlgebraicGeometry/Morphisms/Etale/Basic.lean:131 | `isIso_of_etale_of_universallyInjective_of_surjective` |
| TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72; Frobenius/Relative.lean:232 | `AbelianScheme`, `relativeFrobeniusCommGrpHom`; the former does not bundle commutativity, constant dimension or projectivity |
| Mathlib/AlgebraicGeometry/Morphisms/Affine.lean:108 | `isAffine_of_isAffineOpen_basicOpen`, the principal opens must be affine and the functions generate the unit ideal |

The object searches covered the native libraries, roadmaps on main, the board's packages and the supplied open-roadmap index. The special box basis, the relative derivation extension and the Jouanolou affine torsor have no second owner found. Ordinary Gröbner bases and the general standard-monomial theorem are correctly imported; the special alpha-p basis is correctly identified as a comparison. There is no second copy of this roadmap on main. No cited id is dropped by a listed open revision, and no other listed head changes this roadmap.

Overlap check: read GroebnerGeometry, ComprehensiveGroebnerSystemsAndCovers and GroebnerEliminationAndBezout on main and at pull request 6810, DivisorClassesOnSurfacesOverFiniteFieldsPartII at pull request 8589, and DivisorClassesOnSurfacesOverFiniteFieldsPartIII at pull request 8864. Ordinary Gröbner theory belongs to GroebnerGeometry and its pinned Tau Ceti implementations; parametric covers belong to ComprehensiveGroebnerSystemsAndCovers; the additional elimination criteria belong to GroebnerEliminationAndBezout; commutative field-group/Lie carriers belong to DivisorClassesOnSurfacesOverFiniteFieldsPartII and are cited here. Part III's Brauer/Picard arithmetic is not re-planned here. The box basis and universal-extension maps are this roadmap's additional objects.

The headline inventory is exactly the three Summary bullets: the coordinate Artin–Schreier sequence (3.4), its base-scheme form (3.7), and the box basis (1.5). `Suggested.lean` states the third with genuine polynomial and quotient carriers. Its module docstring names the other two and the missing universal-vector-extension and general Verschiebung carriers. Searches at the pins found Witt-sheaf and elliptic-field Verschiebung, not the general objects needed to replace these omissions. There is no weakened stand-in.

`lake env lean` on the package's `Suggested.lean`, run from the pinned content checkout, exited 0 with only `Suggested.lean:58:8: warning: declaration uses 'sorry'`. No Tau Ceti object build was needed. A separate elaboration with `#check @...` for all three declarations confirms `[CommRing R]`, `[Fintype I]`, the unrestricted matrix and the theorem's `1 < p`; no binder was lost. The only sorried theorem was tested with `simp`, `rfl`, `infer_instance`, and an independent `exact?` search: none closes it. A suggestion from a combined failing-probe file was discarded because it referred to another probe, not a library theorem; the isolated search fails. There is no padding, sorry'd data, `set_option`, duplicate import or foreign-roadmap import. The README's three own backticked declaration names match the file. `core = true` is appropriate for arithmetic geometry.

Downstream use: the coordinate sequence of 3.4, 8 clauses: projective abelian scheme → AbelianDualityAndLifting 1.1(a); universal coordinate extension and rank → AbelianDualityAndLiftingPartII 1.2(c); characteristic-p base map and Frobenius twist → 2.3(b); natural homomorphism lift → 2.3(e); pc → 2.3(h); ṽ → 2.3(i); kernel and injectivity → 3.4(g), (a); strict-henselian surjectivity and totality → 3.4(h) and 2.3(h). The two maps depend on heavy carriers absent at the pins, as the Lean docstring records.

Downstream use: the base-scheme sequence of 3.7, 8 clauses: abelian scheme → pinned `AbelianScheme` plus AbelianSchemesAndArithmeticModuli A1.2; universal extension and base change → A4.2; functions used for rigidity → A0.3; Frobenius twist → pinned `relativeFrobeniusCommGrpHom`; Verschiebung → AbelianDualityAndLifting 3.5(a); pc and factorisation → 3.7(a)–(b); kernel, smoothness and surjectivity → 3.4(a), (b), (d) and the field-fibre argument of 3.7; strict-henselian points → the two pinned lifting declarations. Constant dimension is a local reduction, so the Summary's unrestricted-base version is recovered on the open-and-closed dimension strata. The absent E(A) carrier prevents a faithful scratch Lean signature; no substitute predicate was introduced.

Downstream use: the box basis of 1.5, 5 clauses: commutative ring and finite index → the explicit Lean binders; polynomial algebra → `MvPolynomial`; relations and quotient → `boxIdeal` and `BoxAlgebra`; bounded-exponent indexing → `I → Fin p`; specified basis vectors → `exists_basis_boxMonomials`. This complete signature elaborates, including empty I and the zero ring.

Filed text: 4 sections compared (§§1–4 of board issue 45401, including the scope, ownership, notation and status paragraphs); departures: none. The mapping is §1 → 1.1, §2 → 1.2, §3 → 2.3, §4 → 3.4 with §4(c) in 1.5. The universe-zero statements remain targets beside the general statements. T1/T2 statuses and the degree-class input to the formal Artin–Schreier proof are retained. Supplier names and minor numbering follow the same filed constructions to their designated homes. R01 corrects a mathematical slip also present in the filed text; it is not a demand to restore a departure.

Beyond the filed text: 1.2(j), 1.6, 3.7, the comparison between the two sequence formulations, the independent box proof and the Checks. The repaired ordinary-kernel statement is a correction of previous F01 in material already beyond the filed text.

Source independence: 14 passages compared with 4 sources, with no copied prose found; largest share OAI26lib, 40 of 45 citation groups, excluding bibliographic and convention-only mentions and counting a multi-locator citation as one group. The seven sampled sections and the additional passages on Lang lifting, fibrewise injectivity, Jouanolou lifting, primitives, the manuscript comparison, the Lean docstring and the affine-torsor proof were compared. The three mathematical layers do not reproduce a source's contents: they mix LaurentSeries, WeakCompletion, InfinitesimalLifting and CrystallineCohomology files. In particular 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) are forced dependencies. The Lean declaration names and signatures differ from Box.lean's `Box`, `AlgebraK` and constructed `basis`; no formal declaration was copied.

Research link: the Artin–Schreier sequence is an input to OpenAI's 2026 formal function-field BSD construction, as `Assembly/BirchSwinnertonDyer.lean` explicitly shows. The README names the chain through crystals and syntomic windows to the conditional leading-coefficient formula. Milne's 2006 III Theorem 5.1 is the related height-one duality sequence.

Scope: POSSIBLY OUT OF SCOPE — The field is arithmetic geometry. Decision 1 covers OAI26lib's box basis and coordinate Artin–Schreier theorem despite their unrefereed source. The additional arbitrary-base E(A) headline in 3.7 is written here, not carried by that development; no refereed statement of that full headline was verified. MilneADT (BookSurge, 2006, verified in the text) supplies the height-one comparison, not that full statement. The lowest inputs are native polynomial, Witt-vector and abelian-scheme APIs. This source-coverage question is for the maintainers, not a mathematical finding.

## Not verifiable

- The package READMEs of AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights are not supplied. Their designs were read and their clauses resolved, but the eventual units they place in SchemeAndStackFoundations Layer 3, NeronModelsAndSemistableAbelianVarieties Layer 1, AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3 cannot be checked as completed supplier additions yet.
- Jou73, Lemme 1.5, is settled as uncertified. Its primary text was not read or requested again. The corresponding affine-torsor argument was checked directly and against Asok09.
- The external formal collection was read as text; it was not built. The claims of proof acceptance are retained as the repository's account, as the package explicitly states. This review does not certify every imported proof in that collection.
- Ownership against open work used the supplied head index, object searches and the closest-roadmap scope comparisons; it was not an exhaustive reading of every open pull request.
- No new source remains requested. Eight additional files from the already-recorded OAI26lib commit were fetched through the sources service; the author's manifest entry was preserved.

Automatic checks set aside as false positives: the four suggestions that SchemeAndStackFoundations 4.26 requires one of the open revisions to merge first. The package supplies its own different 4.26, so these are id collisions (C01), not supplier dependencies. The three unresolved family names refer to the actual board designs described above, not invented suppliers.

## Source issues

- **Error** in Asok09 at Proposition 4.3, printed p. 4: the source says a principal open defined by a universal pairing coordinate is the entire affine-space bundle over its corresponding base open; it should be a principal affine open inside that bundle; affects the proof.
- **Error** in Asok09 at Remark 4.4, printed p. 4: the source says a rank-n vector-bundle torsor is itself a principal affine-group torsor; it should be the associated affine-space bundle of such a frame torsor; affects a stated result.

For the first error, take `X = Spec k`, two trivial line bundles and sections `(1,1)`: the torsor is `λ_0 + λ_1 = 1`, hence `𝔸¹`, but `D(λ_0) = 𝔾_m`, not `𝔸¹`. For the second, a rank-one translation torsor over k has dimension one, whereas a principal `Aff_1` torsor has dimension two. The addition uses the correct principal-open argument and the translation action of the dual cokernel bundle, so neither source error was copied into it.

## For the human reviewers

- Scope: README 3.7 supplies its arbitrary-base headline by a new argument. Decision 1 covers the two formal-source headlines; the exact coverage of this additional headline needs a maintainer's decision. MilneADT III Theorem 5.1 supplies the stated comparison.
- Supplier availability: three earlier owners are readable only as board designs. Their eventual package additions and stable section ids must be checked when available; their present statements, not nonexistent main sections, were used here.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "09d5a04e535efb82907122d522b948b85009ca2e", "job": "REV-PKG-CrystalsAndSyntomicWindows~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
