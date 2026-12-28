<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8145654218 -->
Review (codex) of f5e8ba6

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Arithmetic geometry. Decision 1 covers OAI26lib’s box and coordinate Artin–Schreier headlines despite their unrefereed repository source. The added arbitrary-base E(A) headline is not carried by that development; no refereed statement of that generalisation was verified. MilneADT (BookSurge, 2006, verified from its title pages) supplies the height-one comparison, not that headline. Native polynomial, Witt-vector and abelian-scheme APIs provide the lowest inputs. Coverage of the additional headline remains a maintainer question.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 4 readable sources, with no copied prose found; OAI26lib has the largest share, 40 of 45 source citation groups in the mathematical text (excluding references and convention-only mentions; multi-locator citations grouped). The seven sampled passages plus Lang lifting, fibrewise injectivity, Jouanolou lifting, primitive independence, the manuscript comparison, the Lean docstring and the affine-torsor proof were compared. The source’s directory/section arrangement is not reproduced: the layers mix LaurentSeries, WeakCompletion, InfinitesimalLifting and CrystallineCohomology, with dependencies 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) forcing their order. No public-formalisation declaration with matching name, binders and statement was reused. Jou73’s text and contents remain unread.

**Research link:** The Artin–Schreier sequence feeds OpenAI’s 2026 formal function-field Birch–Swinnerton-Dyer construction (`Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD`). The README traces its crystal/window role in the conditional leading-coefficient formula. Milne’s 2006 III Theorem 5.1 supplies the related height-one duality sequence.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The end-map injectivity target is already owned by NeronModelsAndHeights.

   An implementer is assigned a second proof of an earlier supplier’s theorem. In the “Prove” sentence of 1.1(b), `packages/CrystalsAndSyntomicWindows/README.md`, lines 154–157, the clause “`ι_0`, `ι_∞` are injective” is a target here. But `packages/NeronModelsAndHeights/design/README.md`, §1.1(a), lines 135–149, defines the end maps over **every commutative ring**, proves injectivity by reversing the coefficient index twice, and states their commutation with coefficient maps. These are the same end maps: this package explicitly imports them in 1.1(a), lines 137–140, and in its supplier contract, line 1448. The supplier is earlier in the merge order. Its readable text is a board design, not an open pull request; no pull-request number is attached to this witness.

   Remove only injectivity from the list of new obligations and carry it as the citation “The end maps are injective by NeronModelsAndHeights §1.1(a).” Likewise credit that section where the following commutation clause uses its coefficient-map square; keep the specialisations involving the returning subring and the remaining coefficient-map assertions. For example, for `z=2T−T⁻¹` and reduction modulo 3, both paths around the infinity square give `2T⁻¹+2T`, and reversing the exponents twice recovers every coefficient. The supplier’s formula gives exactly the asserted injection, with no extra hypothesis. The filed statement is retained as a citation of its owner, not deleted.

**Summary.** Possibly out of scope: the added arbitrary-base headline has no verified refereed statement, and the formal source does not carry that generalisation. All four previous findings are repaired; one P2 finding remains because an end-map theorem is assigned to this roadmap although its earlier supplier already owns it. The Lean acceptance test and dependency checks pass. There is one small correction about an addition-number collision and no format notes.

## C01 — The second addition to merge as SchemeAndStackFoundations 4.27 must be renumbered with its citations.

The Jouanolou unit correctly uses the next free id on main, but the number is also used for a different addition. In pull request 7915, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9166, §4.27 concerns connected zero schemes of regular sections of ample line bundles; `packages/TwistedBundlesAndHermitianPencilsPartII/additions/ssf-ample-divisor-connected.md`, line 1, also uses 4.27 for that subject. Main’s §4.26 concerns monomial ideal sheaves, so the change from 4.26 to 4.27 in `packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`, line 1, is correct. The second to merge renumbers its addition and its citations; there is no reason to change the valid id pre-emptively or to depend on the unrelated theorem.

## Verified sound

The review covers the seven sampled sections (all seven numbered sections of the README), the three headlines, all amended passages, the supplier addition, and the four numbered sections of the filed text. No maintainer notes were supplied. Unchanged material was supported by the preceding round’s computed adversarial rows, not by its bare assurances; the sampled sections, repair patterns and supplier citations were examined again. The mathematical package files and source-manifest entries were not edited.

The preceding findings were checked before the rest of the review:

| previous finding | repaired passage | check and assessment |
|---|---|---|
| F01, growth index | README 377–379: “at most `k + 1` multiplications”; “`k + 1 ≤ n` for every retained index” | **repaired**. For `T mod p`, `y₀=T` has degree one. OAI26lib `NumberTheory/Transcendence/PeriodRelations/MonskyWashnitzer/WeakCompletion.lean`, `Growth`, lines 173–174, uses `n+1`; `Digits.cut_deg`, lines 273–276, bounds the truncation by n. Section 1.6 already uses `m+1`; no repeated wrong index found. |
| F02, linearity | README 1360–1363: “a `B`-linear map from an `I`-adically precomplete `B`-module to an `I`-adically separated one”; “in 1.1(g) `B = ℤ`” | **repaired**. Constant projection on `k⟦t⟧` fails B-linearity (`f(t)=0`, `tf(1)=t`). The actual use is ℤ-linear, as the pin requires. |
| F03, zero summands | README 672: “If `R = 0`”; lines 677–680: “If `L_i` or `L_j` is `0`” and then “If both are nonzero” | **repaired**. Zero, one-summand and two-summand S-polynomials are computed below. The zero-ring branch precedes the use of a nonzero leading term. |
| F04, negative controls | README 427: “`j = 0` and `n = 1`”; lines 702–705: “`a = 1` and `R = ℤ`” and the separate zero-ring parenthesis | **repaired**. The first control has `1≠0` in k; the second has independent `1,x` in ℤ[x]. Neither theorem has been narrowed. |

The previous collision correction is carried as C01 under its updated id. Earlier repaired patterns were also checked: the ordinary Frobenius kernel is a *form* of μ_p; totality tests local extensions with nilpotents; commutativity and constant relative dimension are explicitly supplied in 3.7; henselian lifting and smooth rational points have named pinned inputs. The stated reasons for retaining the family’s indirect needs and the addition’s full source titles still apply; no settled format point is re-raised.

The source version is OAI26lib commit 25d68c0. Paths below are relative to its `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, except paths beginning `NumberTheory/`. A formal declaration locator has no printed page. No locator is silently checked against a different version.

| sampled target | source locations examined | result |
|---|---|---|
| 1.1 Rings of the punctured line | `LaurentSeries/Defs.lean` (`Returns`, returning subrings/fields), `Basic.lean`, `GWDefs.lean`, `GW.lean`, `Weak.lean`, `Bound.lean` (`order_bound`, support), `WDefs.lean`, `Witt.lean`, `Lang.lean`, `Periodic.lean`, `Completion.lean`, `Local.lean`, `Ops.lean`, `Window.lean` (`project_mul_σ`, `proj_mul_σ`), and `CrystallineCohomology/Scalar.lean` | The prime/natural-number distinctions, inverse Frobenius, signed derivation, support and strict window endpoints agree. The growth repair matches `Growth`; R01 concerns ownership, not truth. |
| 1.2 Weakly complete test rings | `WeakCompletion/Interpolation.lean`, `Tester.lean`, `JetProjective.lean`, `Fiberwise.lean`, `Taylor.lean`, `Descend.lean`, `LiftPoint.lean`: interpolation, universal property, projective/finite jets, tensor injectivity, Taylor separation, descent and lifting | Flatness, Noetherianity, smoothness, domain fibres and the reduction-kernel hypotheses are present. The henselian-pair extension 1.2(j) has the separate Jouanolou route checked below. |
| 1.5 The box algebra | `CrystallineCohomology/Box.lean`, `inside`, `card_box`, `independent`, `span`, `basis`, `independent_x`, `Solves`, `exists_map`, `ext`; variable block lines 29 and 66 | Arbitrary commutative R and `1<p`, not just characteristic p. The finite basis and maps-to-solutions statements agree. The amended proof uses the native arbitrary-ring Buchberger theorem. |
| 1.6 Derivations | `LaurentSeries/Weak.lean`, `growth_deriv`, `growth_derivation`, `weakDAdd`, `weakD`, `weakD_in`; `Completion.lean`, `deriv`; the `Growth` definition above | Preserving C is required; differentiation of a product of at most `m+1` factors uses `s∪d(s)` with the same bound. Uniqueness uses separation and reduction to A modulo every p-power. |
| 2.3 Homomorphisms, lifts, coordinates and maps | `WeakCompletion/{Fro,HomTan,HomFrob,HomVersch}.lean`; `InfinitesimalLifting/{UniversalLift,MapOver}.lean`; `CrystallineCohomology/{Here,VerschCart,UVDim,TanI,Coord,TanBasis,TanBasisLift,PC,VectorPC,Vtil}.lean`; `LieAlgebras/BC.lean` | Sources, targets, Frobenius twists, kernel-linearity of lifts and the column convention match. Smoothness supplies finite projective tangents and base change. Totality really quantifies over local ring extensions. |
| 3.4 Coordinate Artin–Schreier sequence | `CrystallineCohomology/{ASSpec,ASProof,ExactCriterion,KernelAlgebra,KernelRank,Primitive,LinearInd,FullSolution,ASField}.lean`; `AbelianVarieties/VerschSpec.lean`; `Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD` | The four AS fields give injectivity, image/kernel equality, strict-henselian surjectivity and totality. The stated Verschiebung-degree class is retained, with its assembly, rather than hidden. |
| 3.7 Arbitrary-base sequence | The written rigidity, factorisation and field-fibre argument; AbelianSchemesAndArithmeticModuli A0.3, A1.2, A3.5, A4.2; MilneADT III Theorem 5.1 and Lemma 5.3, printed p. 267 | The vector-kernel maps used in universality are linear. Milne’s N is the dual variety’s Frobenius kernel, not ker V; negating his last map matches the stated convention. The full headline is a new derivation here, not a theorem located in that book or the formal collection. |

The manuscript comparison locators were read at OAI26TCD §1.2, printed p. 2; Definition 13.3, p. 63; proof of Lemma 13.7, p. 67; and §13.3.1, p. 69. They concern point counts, the trace, Lang coinvariants and Frobenius/Verschiebung, respectively, not the universal-extension headline. Jou73 is the sole settled unread source. Asok09 Proposition 4.3 and Remark 4.4, printed p. 4, were read; the addition supplies a direct argument beyond the note’s separated Noetherian setting and avoids its two slips recorded below.

The adversarial table records values; unchanged rows retained from the preceding pass are included to make the evidence self-contained. In particular the tests distinguish points from scheme length and arbitrary rings from fields.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a), Frobenius direction | `𝔽_8`, `α³ = α + 1` | `a(α) = α²`; `φ(α) = α⁴ = α² + α`; `a(φ(α)) = α` | inverse convention correct | none |
| 1.1(b)–(d), Laurent operations | `T⁻¹`, `p = 2`; `T·T⁻¹`; `1/(1−pT)` | `δσ(T⁻¹) = −2T⁻² = pσδ(T⁻¹)`; constant coefficient of the product is `1`, versus `0·0`; inverse coefficients are `p^i` for `i ≥ 0` | Euler operator and additive coefficient maps identified | none |
| 1.1(e), evaluation | `p = 2`, `u = 1` | evaluation of `1/(1−2T)` is `−1`; `1/(1−2) = −1` | convergent evaluation agrees | none |
| 1.1(f)–(g), Lang and periodicity | identity on `𝔽_p`; finite sets of Witt coordinates; `p = 0` on a coefficientwise Frobenius ring | `x−x = 0`, not onto a nonzero field; finitely many coordinates lie in one finite extension; `px = 0` always periodic although `x` need not be | positive iterate and regularity restrictions matter | none |
| 1.1(h)–(i), ends | `T` at infinity | `ι_∞(δT) = T⁻¹`; signed local derivation gives `−(−1)T⁻¹ = T⁻¹` | sign correct | none |
| 1.1(j), repaired growth | `x = T`, `S = ℤ`, modulo `p`; `n = 0,1` | `y_0 = T` has degree `1 = 0+1`; at `n=0` the truncation is zero modulo `(1)`, at `n=1` it is `T`; every retained `k+1 ≤ n` | repaired bound `−cn` is unchanged | none |
| 1.1(j), support | `1/(1−pT)`, `n = 2` | coefficient at 1 is `p ≠ 0 mod p²`, coefficients at `i ≥ 2` vanish; support 1 works, support 0 fails | support is substantive | none |
| 1.1(k), repaired window control | `j=0`, `n=1`, and comparison `n=0` | at `n=1`, `g=1≠0` lies in both order-zero tails; at `n=0`, `1=0` | the negative control now chooses `n=1` | none |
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
| 1.5 repaired S-polynomial route | `p=2`, two variables over ℤ; `(L₁,L₂)=(0,0),(0,x₁),(x₂,x₁)` | respective S-polynomials `0`, `x₁³`, `x₁³−x₂³`; representations `0`, `x₁g₁`, `x₁g₁−x₂g₂` all have zero remainder; in the last case exponents `(3,0)≠(0,3)` | zero and nonzero branches are both valid | none |
| 1.5 repaired negative control and zero ring | `p=1`, `a=1`, `R=ℤ`; separately `R=0`, any p | relation `x−x=0`; ℤ[x] contains independent `1,x`, whereas rank one permits at most one; over `0` both the quotient and the free module on the box are zero | control now fixes ℤ; theorem keeps the zero ring | none |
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
| 3.7 ordinary and supersingular Checks | `y²=x³+x` over `𝔽_5` and `𝔽_3` | counts `4,4`, traces `2,0`; derivative of `t^p−mt` is `−m`; over `𝔽_5`, roots are all five for `m=1`, only zero for `m=2,3,4` | earlier ordinary-kernel correction remains sound | none |
| 3.7, Milne comparison | ordinary elliptic curve, `N = ker F_(A∨)` | `N` has length p and cotangent dimension one; `Nᴰ = ker V` is étale with cotangent dimension zero | identifies the correct height-one group | none |
| repaired adic-surjectivity contract | constant projection on `k⟦t⟧`, `I=(t)`; multiplication by a unit | projection has reduction image k but `f(t)=0≠t f(1)=t`, excluding it from the new linear hypothesis; a unit multiplication has inverse multiplication by its inverse | repaired contract agrees with the pin | none |
| addition 4.27 | `X=Spec A`, one unit section; `ℙ¹` with two coordinate sections; one noncovering section | first torsor is X with kernel zero; second has fibres `𝔸¹`; last maps only onto `𝔸¹ ⊂ ℙ¹` | covers and affine lifting used | none |
| 1.1(b), duplicated end maps | `R=ℤ`, `f:ℤ→𝔽₃`, `z=2T−T⁻¹` | either composite at infinity is `2T⁻¹+2T`; applying exponent reversal twice recovers coefficients of z; this is the supplier’s identical law | import the already-owned injectivity clause | R01 |

Every needs paragraph was read. The supplier resolutions are below; “design” means the readable board design at the named roadmap, not a claim that a future supplier unit is already on main. The previous round’s limitation on these three earlier suppliers remains explicit.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a)–(b) | NeronModelsAndHeights §1.1(a) | design | yes: Laurent rings, coefficients and the two inclusions | general coefficient rings; R01 for its repeated injectivity target |
| 1.1(c), (e), (j), 1.2(a)–(d), (g)–(h), 1.6 | AbelianDualityAndLiftingPartII §1.1(a) | design | yes: growth, weak completion, reductions, extension of maps, regularity, test and dagger-finite rings | coefficient degree is n+1 |
| 1.1(c), (f)–(i), (l) | AbelianDualityAndLiftingPartII §1.1(b) | design | yes: onto reduction with kernel pR | |
| 1.2(a) | AdicSpacesPartIV Layer F1, section on weak completeness relative to a subring | ADL Part II design, Addition 5 | yes: integral algebra with separated p-adic filtration | unit not yet on main; no claim that F1.5 alone supplies it |
| 1.2(i)–(j), 2.3(d)–(i), 3.4 | AbelianDualityAndLiftingPartII §1.2(b)–(c) and its Comparison | design | yes: cocycles, coordinate extensions, universality, smooth E, rank n and comparison with E(A) | Comparison at lines 298–313 |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5(d) | design | yes: weakly complete rings and kernel in radical of pR give henselian lifting | statement at lines 610–617 |
| 1.2(i)–(j) | SchemeAndStackFoundations §4.27 / Layer 4, Jouanolou's device | this package's addition | yes: affine torsor and lifting of every affine test scheme | C01 |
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
| 3.4(h) | SchemeAndStackFoundations §2.9 | main, line 5237 | yes: vector groups and big-site additive sheaves | |
| 3.7 | AbelianSchemesAndArithmeticModuli §A0.3 | main, line 284 | yes: functions on an abelian scheme after every base change | |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.2(2) | main, line 387 | yes: commutativity over arbitrary bases | repair checked |
| 3.7 | AbelianSchemesAndArithmeticModuli §A4.2 | main, line 1716 | yes: E(A), linear maps on the vector kernel, universal property and base change | not universality for arbitrary additive maps |
| 3.7 final Check | AbelianDualityAndLifting §3.5(b) | design | yes: adjunction of F and V | used over a field, satisfying its locally Noetherian hypothesis |
| 3.7 final Check | AbelianSchemesAndArithmeticModuli §A3.5 | main, line 1339 | yes: Cartier-dual kernel of a dual isogeny | |
| addition 4.27 | SchemeAndStackFoundations §0.1 | main, line 139 | yes: quasi-coherent algebras and relative-spectrum input | |
| addition 4.27 | SchemeAndStackFoundations §0.2 | main, line 196 | yes: relative spectra and affine morphisms | |
| addition 4.27 | SchemeAndStackFoundations §2.3 | main, line 4853 | yes: torsor classes and H¹ comparison | |
| addition 4.27 | SchemeAndStackFoundations §2.6 | main, line 5004 | yes: vanishing of positive quasi-coherent cohomology on affines | |

The comparison-only citations were also opened: AdicSpacesPartIV F1.5 (line 3526) is the complete-DVR weak completion; PadicDifferentialEquationsAndRigidCohomology RD.0.4–RD.0.5 (lines 273, 298) give Laurent substitutions and the integral Amice ring; ReductiveGroups 7a.2 (line 3663) and ReductiveGroupsPartII RG2.3.7 (line 4871) concern Lang’s theorem; AdditivePolynomialsAndWoundUnipotentGroups 1.4, 3.3 and 3.4 (lines 257, 478, 538) concern primitives, U(M) and groups killed by p. The arbitrary-ring box basis and primitive independence without Hopf axioms are wider than the last roadmap’s field/group-scheme statements.

The dependency and section checks returned:

```text
depcheck: 158 roadmaps, 1022 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 0acbcf2b2e67 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was found. The weak-completion-derivation addition is delivered as this roadmap’s 1.6 and registered in `additions.json`. The Jouanolou unit is general, uses the next free main id, and derives its affine lifting property from the split cokernel, relative spectrum, torsors and affine quasi-coherent H¹. It has no record line, hidden instruction or dependence on this roadmap’s special rings.

Pinned-library evidence:

| pinned file | declarations opened and relevant restriction |
|---|---|
| Mathlib/Dynamics/PeriodicPts/Defs.lean:199 | `Function.periodicPts`, positive period |
| Mathlib/RingTheory/AdicCompletion/Functoriality.lean:446 | `surjective_of_mkQ_comp_surjective`, linear map, precomplete source, Hausdorff target; repaired linearity description |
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

Also opened: `TauCeti.AlphaP.powerBasis` in `TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/PowerBasis.lean`, line 65, covers only the one-variable zero-matrix characteristic-p case. `MonomialOrder.IsRemainder` in `TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean`, line 93, uses the bottom degree for zero, so the repaired zero-summand argument fits the native criterion. `TauCeti.AlgebraicGeometry.AbelianScheme` in `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`, line 72, supplies properness, smoothness and geometrically connected fibres; it does not include the commutativity and constant-dimension assertions added explicitly in 3.7.

Object searches of the pinned libraries, main, readable board texts and open-roadmap index found no generic matrix box-basis theorem already implemented, no universal-vector-extension carrier at the pins, and no second main copy of this roadmap. General Gröbner theory is imported, not implemented again. The one-variable α_p result is narrower; a free polynomial algebra or monoid algebra is not the quotient by the mixed relations of 1.5. R01 is the remaining duplicate generic statement.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864), GroebnerGeometry, ComprehensiveGroebnerSystemsAndCovers and GroebnerEliminationAndBezout (the latter three on main and at 6810). Group/Lie comparison belongs to PartII; the later divisor/family construction belongs to PartIII; generic Gröbner bases and normal forms belong to GroebnerGeometry and the pinned library; parameter covers belong to ComprehensiveGroebnerSystemsAndCovers; elimination and the generic coprime-leading-term criterion belong to GroebnerEliminationAndBezout. This roadmap owns the arbitrary-matrix box application and universal-extension sequence. No closest-roadmap scope also assigns itself those full targets.

There were no verified dropped-id dependencies, conflicting changes to this roadmap or second-copy defects. The coincident supplier id is C01; it is not evidence of dependence on pull request 7915.

The three headlines in README lines 20–30 were checked against `Suggested.lean`:

| headline | acceptance test |
|---|---|
| Box basis, 1.5 | `exists_basis_boxMonomials`, line 58, with a real `boxIdeal` and quotient `BoxAlgebra`; arbitrary commutative ring, finite I, `1<p`, arbitrary matrix |
| Coordinate Artin–Schreier, 3.4 | Named in the module docstring, lines 20–29; missing native universal extensions, universal lifts and general Verschiebung prevent a faithful short statement |
| Arbitrary-base E(A) sequence, 3.7 | Named in lines 30–34; the same heavy carriers are missing, despite the roadmap specification of A4.2 |

`lake env lean` on the package’s absolute file path, from the pinned content checkout, exited successfully; the only warning was the intended `sorry` at line 58. The file has three declarations, one sorried theorem, no sorry’d data and no option override. A fresh copy with `#check @...` for all three declarations also elaborated: the CommRing and Fintype parameters, p, `1<p`, matrix, and both universes survive. No signature changed. Each of `simp`, `rfl`, `infer_instance` and `exact?` was tried alone in a separate copy replacing the theorem’s `sorry`; each failed to close it. Together with the opened library candidates, this finds no padding. All three owned Lean identifiers occur in the README; the remaining short backticked mathematical symbols are identified as notation in the conventions.

Downstream use: box-basis theorem, 5 clauses: commutative R → Mathlib CommRing; finite variables and p>1 → 1.5/signature; quotient relations → boxIdeal and BoxAlgebra; prescribed basis → exists_basis_boxMonomials; solutions as algebra maps → 1.5 quotient universal property.

Downstream use: coordinate Artin–Schreier sequence, 7 clauses: projective abelian scheme and universal rank-n extension → AbelianDualityAndLifting 1.1(a) and AbelianDualityAndLiftingPartII 1.2(b)–(c); characteristic-p R and twist → 2.3(b)–(c); universal lift → 2.3(d)–(e); pc and ṽ → 2.3(h)–(i); injectivity and image/kernel → 3.4(g)–(h); strictly henselian surjectivity → 3.4(h) and the pinned rational-point/lifting declarations; totality → 2.3(h) and 1.5. The future native statement remains blocked by the named carriers, not an omitted simple predicate.

Downstream use: arbitrary-base sequence, 6 clauses: abelian scheme → native structure and AbelianSchemesAndArithmeticModuli A1.2(2); E(A), vector kernel and base change → A4.2; Frobenius and Verschiebung → native relativeFrobeniusCommGrpHom and AbelianDualityAndLifting 3.5(a); pc and ṽ → 3.7(a)–(b); exactness and closed immersion → 3.7 field-fibre argument with 3.4(a), (b), (d); smooth surjectivity and local-point lifting → 3.7 conclusion and the pinned lifting inputs. Relative dimension may be handled on its open-and-closed constant-rank loci; no global choice of a basis is needed for the arbitrary-base formula.

The four filed sections of board issue 45401 were compared, including their statuses and citations:

| filed section | present location | fidelity |
|---|---|---|
| §1 Rings of the punctured line | 1.1(a)–(l), supplier citations | carried; the degree convention in its route is `corrected: F01` as recorded by the repair; native Witt results remain citations |
| §2 Weakly complete test rings | 1.2(a)–(i), addition 4.27 | carried; the filed Jouanolou addition at SchemeAndStackFoundations is carried at the supplier’s available id, not repointed to another owner |
| §3 Homomorphisms, lifts, coordinates and maps | 2.3(a)–(i) | carried, including universality over the chosen test class, all-ring comparison, tangent base change, totality and `pc∘ṽ=0` |
| §4 Artin–Schreier sequence | 3.4; its box clause at 1.5 | carried with the stated degree-class dependency and its assembly, not replaced by 3.7; the stronger general box route is supported by pinned Gröbner theory |

Filed text: 4 sections compared; departures: none.

## Beyond the filed text

The package adds the direct arbitrary-ring box proof, the general derivation-extension unit 1.6, henselian-pair lifting 1.2(j), the arbitrary-base sequence 3.7, the explicit affine-torsor unit, general-universe targets beside the source’s universe-zero statements, and separating Checks. The end goal in the opening agrees with the filed motivation. Source assertions are qualified as the external repository’s proof-acceptance account; this review has not built that external development.

Source independence: 14 passages compared with 4 readable sources, with no copied prose found; OAI26lib has the largest share, 40 of 45 source citation groups in the mathematical text (excluding references and convention-only mentions; multi-locator citations grouped). The seven sampled passages plus Lang lifting, fibrewise injectivity, Jouanolou lifting, primitive independence, the manuscript comparison, the Lean docstring and the affine-torsor proof were compared. The source’s directory/section arrangement is not reproduced: the layers mix LaurentSeries, WeakCompletion, InfinitesimalLifting and CrystallineCohomology, with dependencies 1.5 → 2.3(h) → 3.4 and 1.6 → 1.1(c) forcing their order. No public-formalisation declaration with matching name, binders and statement was reused. Jou73’s text and contents remain unread.

Research link: The Artin–Schreier sequence feeds OpenAI’s 2026 formal function-field Birch–Swinnerton-Dyer construction (`Assembly/BirchSwinnertonDyer.lean`, `Crystal.AS.functionBSD`). The README traces its crystal/window role in the conditional leading-coefficient formula. Milne’s 2006 III Theorem 5.1 supplies the related height-one duality sequence.

Scope: POSSIBLY OUT OF SCOPE — Arithmetic geometry. Decision 1 covers OAI26lib’s box and coordinate Artin–Schreier headlines despite their unrefereed repository source. The added arbitrary-base E(A) headline is not carried by that development; no refereed statement of that generalisation was verified. MilneADT (BookSurge, 2006, verified from its title pages) supplies the height-one comparison, not that headline. Native polynomial, Witt-vector and abelian-scheme APIs provide the lowest inputs. Coverage of the additional headline remains a maintainer question.

## Not verifiable

- AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights are readable as board designs. Their package READMEs and the eventual supplier units at SchemeAndStackFoundations Layer 3, NeronModelsAndSemistableAbelianVarieties Layer 1, AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3 were not supplied. Their actual design clauses were checked; future unit placement and ids cannot be certified now.
- Jou73 Lemme 1.5 is settled as uncertified, and was not requested again. The proof used here was checked directly and against Asok09.
- OAI26lib was read as source text, not built; no claim is made that all its imported proofs were independently certified. The supplied brief does not identify the package author sufficiently to establish or exclude an author identity with a source author.
- Open-work ownership was checked by object search and the named closest scopes, not by reading every open pull request. Some downstream family texts are available only as filed targets; their future packages were not certified.
- No source request remains outstanding. No new source was fetched and no existing manifest entry was changed.

Automatic checks set aside as false positives: “SchemeAndStackFoundations §4.27 … #7915 … that pull request must merge first.” This package supplies a different 4.27, hence C01, not a dependency. The three unresolved family names have readable board designs, as documented above; they are not invented roadmaps.

## Source issues

- **Error** in Asok09 at Proposition 4.3, printed p. 4: the source says the pairing-coordinate principal open is the whole affine-space bundle over the corresponding base open; it should be a principal affine open inside that bundle; affects the proof.
- **Error** in Asok09 at Remark 4.4, printed p. 4: the source says a vector-bundle torsor is itself a principal affine-group torsor; it should be the associated affine-space bundle of a frame torsor; affects a stated result.

For the first, over Spec k with sections (1,1), the torsor `λ₀+λ₁=1` is A¹, but `D(λ₀)=G_m`. For the second, a rank-one vector torsor has dimension one, while an Aff₁ torsor has dimension two. The addition uses the correct principal open and translation group, so neither slip is repeated.

## For the human reviewers

- Scope: README 3.7 gives a new arbitrary-base argument. Decision 1 covers the two formal-source headlines; coverage of this added headline needs a maintainer decision. MilneADT III Theorem 5.1 proves the stated comparison, not that generalisation.
- Supplier availability: three earlier owners are readable only as board designs. Their future package additions and stable section ids need checking when available; the present design statements were used here.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f5e8ba639884c97a8048d1cf1ddfe93d47671d5d", "job": "REV-PKG-CrystalsAndSyntomicWindows~3", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
