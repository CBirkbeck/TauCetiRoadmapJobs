<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48185#issuecomment-8138208077 -->
Review (codex) of 5c40e18

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources, no expressive copying found; largest share OAI26lib, 30 of 38 distinct named locators; file/declaration organisation compared in place of a nonexistent table of contents: independent. Demazure's text was not available and was not included in the wording comparison.

**Research link:** The README places these degree and trace results in the characteristic-prime input to function-field BSD. OAI26lib (OpenAI, 2026), `CrystalTrace.functionBSD`, supplies the source-level link; OAI26TCD §1.1 discusses the Kato–Trihan reduction from primary Tate–Shafarevich finiteness to the BSD formula.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib crystal objects and trace statements. The field is arithmetic geometry; OAI26lib and OAI26TCD give the BSD connection. Height-one background: Stix12 Proposition 48 and Demazure, Springer LNM 302 (1972), verified bibliographically. Pinned matrix and polynomial theory supplies the lowest layer.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The quotient used in the determinant proof is not local when the corank is zero

   The route in §0.3 cannot apply its asserted local-ring fact in the full-rank case. In `packages/CrystalsAndSyntomicWindowsPartV/design/README.md`, lines 177–178, it calls `R/𝔪^(N − r)` local with maximal ideal `𝔪/𝔪^(N − r)` without assuming `N − r > 0`. Take `R = ℤ`, `𝔪 = 2ℤ`, `N = 1`, and `M = [1]`. Then `r = 1`, `𝔪^0 = ℤ`, and the quotient is the zero ring, which has no maximal ideal. At the pin, `IsLocalRing` explicitly extends `Nontrivial` in `Mathlib/RingTheory/LocalRing/Defs.lean:31`. The target itself is true: `1 ∈ ℤ`.

   Before passing to the quotient, dispatch `r = N` using `𝔪^0 = R`; use the local quotient only when `N − r > 0`. This also handles the empty matrix, whose determinant is `1`. The existing rank-zero-size Check can remain; add the same qualification to the route, rather than narrowing the theorem.

2. **F02** (P2) A nonzero resultant does not force the test polynomial to have nonzero leading coefficient

   The degree-preservation argument in §0.4 misses a test permitted by its own quantifiers. In `packages/CrystalsAndSyntomicWindowsPartV/design/README.md`, lines 205–206, `Res(Q,F) ≠ 0` is followed by the assertion that the leading coefficient of `F` is nonzero. Take `R = ℤ_p`, `ι = id`, `s = id`, and `P = Q = 1`. With `F = 0`, `Res(1,0) = 1`, whereas the leading coefficient of `F` is `0`. This is also the pinned convention: `Polynomial.resultant_zero_right_deg` in `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:163`, with both degree indices zero, gives `0^0 = 1`. Every hypothesis of the recognition theorem holds in this example, and its conclusion is correct.

   Handle degree zero first (`P = Q = 1`), or replace the sentence by degree preservation under the injective coefficient maps, including the zero polynomial. The latter still justifies `Polynomial.resultant_map_map` without asserting that `F` is nonzero. Keep degree-zero recognition; the repair must cover the displayed example.

3. **F03** (P2) The family supplier references omit the section signs needed to preserve their dependency edges

   The prerequisites cannot be reliably scheduled from the current Needs and Dependencies paragraphs. In `packages/CrystalsAndSyntomicWindowsPartV/design/README.md`, lines 364–370 and 580–589, and again at lines 412–420 and 623–630, citations include `CrystalsAndSyntomicWindows 1.1`, `AbelianDualityAndLiftingPartII 1.1`, and `CrystalsAndSyntomicWindowsPartIII 3.3`. They lack the `§` that distinguishes a supplier's item from a local number; this roadmap already has its own §1.1. The same pattern affects all seven family suppliers. Their absence from a tool's recognised roadmap names is no reason to omit the dependency syntax.

   Re-raised: C03. The previous repair deliberately made no edit because signing these references would expose suppliers not yet available to the roadmap checks. That reason fails the supplier-citation rule: a missing supplier must remain visible, not disappear from the dependency graph. Write, for example, `CrystalsAndSyntomicWindows §1.1`, `AbelianDualityAndLiftingPartII §1.1`, and `CrystalsAndSyntomicWindowsPartIII §3.3`, and apply the same repair throughout these paragraphs. Then resolve the family suppliers' availability and order through the actual supplier records. This finding concerns the lost edges; the unavailable current texts are distinguished from verified missing sections below.

**Summary.** The previous determinant-duplication finding is repaired, and the sampled source declarations support the results with the distinctions in generality the design now makes. Changes are needed for two false boundary-case assertions in proof routes and for unsigned supplier citations that conceal prerequisites from dependency scheduling. There are three P2 findings, no small corrections and no format notes. Some family suppliers could not be checked at a current eligible head; those limits are recorded below.

## Questions for the author

The available board packages contain the filed texts and target records for the seven family suppliers, but not their current design READMEs, and they were not found on content main or among the supplied open roadmap heads. Which available supplier heads establish the contracts for CrystalsAndSyntomicWindows, its Parts III and IV, AbelianDualityAndLifting, its Part II, NeronModelsAndHeightsPartII and TransferToTheTorus? The historical Part III text verifies the repaired §3.3(d) citation, but does not establish its current head.

## Verified sound

The four sampled sections (§§0.3, 0.4, 1.1 and 2.2), all changed passages, the two planned additions and the opening conventions were read. All clauses of §§1.1(a)–(f) and 2.2(a)–(g), their routes and their Checks were considered, including the two added generalisations. The preceding round's numerical rows were used only for unchanged material; the computations below independently cover the samples, headlines, repairs and findings. No design, plan, filed text, supplier or source-manifest entry was changed during this review.

### Disposition of the preceding review

Locations in this table are in `packages/CrystalsAndSyntomicWindowsPartV/design/README.md` unless another file is named.

| Earlier remark | Repaired passage and evidence | Disposition |
|---|---|---|
| F01, duplicate local determinant bound | §1.1(a), lines 247–255, now uses “The first claim is Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det`”; §0.3 says it “drops the hypotheses that `R` be local and `𝔪` principal”. The plan's `1.1a` prerequisite names that declaration. The pinned declaration is local and principal, whereas §0.3 is not. | Repaired. The old target is carried by citation. R01 is a different error in the retained general proof route. |
| C01, missing isogeny input in the second headline | The Summary now includes “and the image and degree theorems for isogenies”, lines 29–30, matching `(Isog)` in §2.2(f). | Repaired. |
| C02, rational constant subgroup in ordinary `E[p]` | The Check now says “over an algebraic closure the kernel contains the constant group `ℤ/p`”, lines 381–383, and uses the complement of the identity component over the ground field. The idempotent calculation below verifies the replacement. | Repaired. |
| C03, bare family citations | The Needs paragraphs still contain `CrystalsAndSyntomicWindows 1.1` and the other unsigned references. | Not repaired; R03. The earlier suggestion to postpone signing is not consistent with the present citation requirement. |
| C04, Part III tangent locator | §1.1(e) now cites “CrystalsAndSyntomicWindowsPartIII 3.3 (d)”; its contract says “the tangent map … covers `Tan f` and is `f_vec` on the vector block”. The historical Part III design at commit `704630e`, §3.3(d), states both identities. | Textual repair verified; current-head verification unavailable. The same corrected id appears in the plan and supplier contract. |
| N01, course-note citation for the height-one headline | The planned height-one section now says “The isomorphism is Stix 2012, Proposition 48, p. 43” and assigns `r = dim_k Lie N` to route step (iii), lines 841–849. | Repaired. Stix12 Proposition 48, printed p. 43, proves the algebra isomorphism using cotangent-basis lifts; the tangent equality has its own derivation here. |
| N02, Verschiebung degree contract | The supplier list now includes “3.5 (c) … the Verschiebung is an isogeny of degree `p^(dim A)`”, lines 780–782. | Contract omission repaired. Current AbelianDualityAndLifting §3.5(c) was not available for independent head verification. |
| Question on surjectivity of a vector extension on field points | The extension convention supplies surjectivity; alternatively a fibre is a vector-group torsor over a field and is trivial. For an additive torsor the obstruction is in `H¹(Spec k, O_k)^g = 0`. | Mathematical concern resolved; the supplier-interface limitation remains as above. |

The repaired pattern was searched throughout the design: the local determinant theorem is now consistently cited in §1.1, Scope, Provenance, contracts and the plan; geometric points are used in the other ordinary-kernel examples; the Summary and §2.2(f) agree on `(Isog)`; and Part III §1.3 is no longer used for the tangent calculation. The unsigned-reference pattern is still present and is covered once by R03.

### Source sample and provenance

All source files used were existing legal cached texts. The formal library was read at the recorded commit `25d68c0`; it was not built. Its locators are file and declaration names, so there is no theorem-number or printed-page substitution to certify. The table separates what the source states from an extension proved by the roadmap's own route.

| Sample or added claim | Text opened at its locator | Result of comparison |
|---|---|---|
| §0.3, maximal-ideal corank bound | OAI26lib, `FrobeniusPolynomials/Corank.lean`, `corank` (extraction line 23); pinned `Matrix.pow_finrank_residueKer_dvd_det` and `Matrix.det_mem_prod_col_ideals` | The source gives the local reduction case. The README accurately labels its arbitrary-maximal-ideal statement as a generalisation. Lifting the rank-normal-form columns and cancelling modulo a positive power proves that generalisation; R01 repairs the zero exponent in the route. |
| §0.4, Frobenius-fixed recognition | OAI26lib, `FrobeniusPolynomials/Recover.lean`, `recovery` (line 148) and `frobenius_recovery` (lines 179–221) | The source imposes domains, characteristic zero, injective maps and a field target. The README explicitly identifies its weaker assumptions. Integer regularity makes the quotient `y` fixed; fixed-point descent and injectivity of `ι` give the one-sided inequality. R02 concerns only the auxiliary degree sentence. |
| §1.1(a)–(e), degree divisibility | OAI26lib, `Corank.lean`, `cast_dvd_power`; `Height.lean`, `degree_height` (lines 83–88); `VecBound.lean`, `vec_bound` (lines 102–106); `SmallFactor.lean`, `smallFactor` (lines 114–119); `CDegree.lean`, `detDiv` and `field_div` (lines 95 and 141) | The finite-field and class hypotheses are identified. In particular the source height result is an inequality over a finite field; the equality over an arbitrary field is separately supported by the planned height-one theorem. The field extension in (f) is labelled as the roadmap's, rather than attributed to the source. |
| §2.2(a), determinant and resultant | OAI26lib, `Criterion.lean`, `det_matrix`; pinned `Matrix.det_aeval_eq_resultant` | The pinned theorem has the needed commutative-ring generality; the README imports it instead of planning a duplicate. |
| §2.2(b), trace criterion | OAI26lib, `Criterion.lean`, `criterion` (lines 82–95, with surrounding variables) | Domains, characteristic zero, fixed-ring condition, matrix size, degree divisibility, Frobenius-polynomial and isogeny inputs match the source-qualified statement. The broader result is stated separately in (f). |
| §2.2(c)–(e), fibre and total trace | OAI26lib, `CrystalInstance.lean`, `VCondition`, `fibreTrace`, `realize_one`, `orbit_succ`, `orbit_shift`, `fixed_orbit`, `realize`, `instCrystalTrace`; `CrystalSpec.lean`, `orbitProd`, `CrystalTrace`; `Assembly/BirchSwinnertonDyer.lean`, `CrystalTrace.functionBSD` (lines 392–400) | The directions of comparison maps, ordered product and six class inputs were checked against the declarations. The assembly contains the cited closed term; the report makes no claim to have elaborated that development. |
| Planned height-one addition | Stix12, Proposition 48, printed p. 43 (lines 2269–2285); §8.5 reference at line 2219 | The algebra isomorphism, including the chosen lifts of a cotangent basis, is supported. Its dimension/order consequence follows from the supplied derivation–tangent identification and the monomial basis. No perfectness or commutativity of the group is inserted. |
| Comparison with the manuscript | OAI26TCD §1.2, printed p. 2; Definition 13.5, p. 64; Definition 13.10, p. 68; (13.2), p. 69; Lemma 13.12 and §13.4.1, p. 70 | The quoted locators concern point counts, typical curves and the slope-below-one factor. They do not state this roadmap's fibrewise matrix trace identity. The README makes that distinction. |

`Dem72`, Chapter II, §5, remains the already-settled uncertified reference supplied by Stix. No unavailable text was treated as read, and no new request for that work was made. No other author-flagged unverified source locator required reopening.

### Adversarial values

The computations concern the stated mathematics, independently of whether its proposed Lean signature would elaborate. A failed proof-route sentence is distinguished from its still-true target.

| Statement | Instances tried | Values on the two sides or defining laws | Result | Change |
|---|---|---|---|---|
| Reductions and locality; §1.1(a) | `ℤ_(2) → 𝔽₂` versus `ℤ → 𝔽₂`; `n = 3, d = 2` and `n = 8` | In the local ring `3 · (4/3) = 4`; in `ℤ`, `3 ∤ 4`. In `ℤ_(2)`, `v₂(8)=3 > 2=v₂(4)`. | The locality and numerical bound do real work. | None. |
| §0.3, full rank and empty rank | `M=[1]` over `ℤ`, `𝔪=2ℤ`; empty matrix | `N−r=0`, determinant `1`, target `1∈𝔪⁰=ℤ`; quotient `ℤ/ℤ=0`, with zero maximal ideals. Empty determinant is likewise `1`. | Target true; asserted local quotient false. | R01. |
| §0.3, positive corank | `diag(1,p)`, `diag(p,p)` over `ℤ_p`; `[[2,1],[2,3]]` over `ℤ` at `2ℤ` | Residue ranks `1,0,1`; determinants `p,p²,4`; required ideals `(p),(p²),(2)`. Also `p∉(p²)`. | Bound and nonlocal generality verified. | None. |
| §0.3 over a field | `diag(1,0)` and identity | Singular case: `r=1`, determinant `0∈(0)`; identity: `r=2`, determinant `1∈𝔪⁰=R`. | Correct, including the distinction between zero ideal and zeroth power. | R01 only for the route. |
| §0.4, constant polynomial | `R=ℤ_p`, `s=ι=id`, `P=Q=1`, `F=0` | `Res(Q,F)=1=Res(P,F)`, leading coefficient of `F` is `0`; conclusion `1=1`. | Nonzero resultant does not exclude the zero test. | R02. |
| §0.4, non-domain fixed ring | `R=W(k)×W(k)`, `s(x,y)=(F(y),x)` | Fixedness gives `y=x` and `F(x)=x`, hence `(x,y)=(a,a)` for `a∈ℤ_p`; `(1,0)` is not fixed. `n(x,y)=0` implies both coordinates zero for nonzero integer `n`. | The non-domain extension uses exactly the stated regularity, not cancellation in a domain. | None. |
| Planned one-sided recognition | `P=X+p`, `Q=X`, `F=X+p²`, at `p=2,3`; degree zero | Resultants `p²−p` and `p²`; norms `1/2>1/4` and `1/3>1/9`. In degree zero monicity forces `P=Q=1`. | The wrong polynomial fails in the required direction, including small primes. | None. |
| Height-one addition and §1.1(b) | `α_p`, `μ_p`, trivial group; `α_(p²)` | First two: cotangent and Lie dimensions `1`, order `p=p¹`; trivial: dimension `0`, order `1=p⁰`. Last: Lie dimension `1`, order `p²≠p`, with `X^p≠0`. | Frobenius-triviality is essential; no perfectness assumption needed for these computations. | None. |
| Noncommutative height-one test | Frobenius kernel of the upper unitriangular `3×3` group | Algebra `k[x,y,z]/(x^p,y^p,z^p)`, dimension `p³`; Lie dimension `3`; the group law has the noncommutative cross term `xy′` in its third coordinate. | `order=p³=p^(dim Lie)` also tests the stated noncommutative scope. | None. |
| Repaired ordinary-kernel Check | `E[p]` ordinary, including nonsplit étale part | `Λ=Λ°×Λ′`, `dim Λ°=p`, `dim Λ=p²`; `e=(0,1)` has counit `0`, but `e^p=e≠0`. | No rational constant subgroup is required. | Previous C02 repaired. |
| §1.1(c), vector-kernel bound | Ordinary elliptic curve over `𝔽_p`, algebraic closure points, `[p]` and `[p²]` | `[p]`: `#ker=p`, vector map `0`, right side `p¹=p`. `[p²]`: `#ker=p²>p`, and kernel is not killed by `p`. | Bound sharp; the second map violates the necessary hypothesis. | None. |
| §1.1(d), small factors | Ordinary elliptic curve, `[p]=Ver∘Fr`; étale `Ver` | Frobenius factor degree `p`, tangent kernel dimension `1`, so `p≤p¹`. Étale factor has `p` geometric kernel points killed by `p`; its residual factor has degree `1`. | Both cases and the order of composition agree. | None. |
| §1.1(e),(f), divisibility | Multiplication `[n]` on dimension `g`; dimension `0` | `det(nI_(2g))=n^(2g)=deg[n]` for nonzero `n`; `g=0` gives `det(∅)=1=degree`. Zero endomorphism in positive dimension is not an isogeny. | No division by a zero degree or rank-zero exception. | None. |
| §2.2(a), resultant sign | `J=[[0,−1],[1,0]]`, `F=X` and `X−1` | `det J=1=Res(X²+1,X)`; `det(J−I)=2=Res(X²+1,X−1)`. | Correct order of resultant arguments. | None. |
| §2.2(b),(f), Frobenius normalisation | `E:y²=x³+x+1` over `𝔽₅` | Affine point counts by `x` are `2,0,2,2,2`; with infinity, `#E=9`, `a=6−9=−3`. Thus `P_E=X²+(3/5)X+1/5`, `tr E=−3/5`, and recovered polynomial `X²+3X+5` has trace `−3=5tr E`, determinant `5`. | The normalisation and scale match. | None. |
| §2.2(c), direction of Verschiebung | Same curve, Frobenius `π` | `π̂π=5`, whereas `π²=−3π−5`; `π̂=−3−π`. | The hypothesis selects the dual, not `π`. | None. |
| §2.2(c), rectangular comparison | `B=(1,0)^t`, `D=(1,0)` | `BD=diag(1,0)`, `DB=[1]`; traces both `1`. `Xχ(BD)=X²(X−1)=X²χ(DB)`. | Correct powers for the differently sized characteristic polynomials. | None. |
| §2.2(d), ordered products | `V(t)=[[1,t],[t²,0]]`, `(x,y,z)=(1,2,4)` | Forward trace `41`, reversed trace `35`; difference `6=(2−1)(4−1)(4−2)`. For length `0`, product `I`, characteristic polynomial `(X−1)^N`. | Reversal is detected; the zero iterate is defined separately from a finite-field cardinality. | None. |
| §2.2(d),(g), Frobenius invariance and gauge | Closed orbit of length `d`; unit `u` | Product of `e_(a^(p^i))(u/σu)` is `e_a(u)/e_(a^(p^d))(u)=1`; at `d=1` it is already `1`. Cyclically shifted products have the same characteristic polynomial. | Unit rescaling telescopes; no inverse of the matrix is needed for invariance. | None. |
| §2.2(e),(g), total trace | Constant family of the same curve, `q=5` and `q=25` | At `5`: left `5·4·(−3/5)=−12`, right `4·(−3)=−12`, fibre determinant `5`. At `25`: `a₂=(−3)²−2·5=−1`, left `25·24·(−1/25)=−24`, right `24·(−1)=−24`, determinant `25`. | The factor `p^d` and all orbit factors are necessary. | None. |

Additional boundary checks: the zero ring cannot have the maximal ideal required by §0.3, and is explicitly excluded in §0.4. A ramified DVR's residue kernel is generated by its uniformiser, generally not by `p`; the general §0.3 applies, whereas a “reduction at `p`” with kernel `pR` is not silently supplied by that residue map. A characteristic-`p` coefficient field does not satisfy the integer-regularity assumption of §0.4 or the good-lift condition. The unit ideal is not maximal. The characteristic-zero negative control in §1.1(b) has no characteristic-`p` test algebra over it, while `[2]` has degree `4` and tangent-kernel dimension `0`. These are excluded or explicitly negative controls, not exceptions to the stated conclusions.

### Library and duplication audit

The pins read from `lake-manifest.json` are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Object searches covered maximal-ideal determinant bounds, resultant recognition, Frobenius-fixed Witt coefficients, tangent kernels, finite height-one group schemes and crystal trace constructions. The following declarations were opened; these are file-and-line evidence at those pins, not proposed API names.

| Object | Pinned declaration and location | Ownership consequence |
|---|---|---|
| Local corank bound | `Matrix.residueKer`, `TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean:79`; `Matrix.pow_finrank_residueKer_dvd_det`, line 151 | Existing local-principal theorem; §1.1(a) now cites it. |
| Column-ideal determinant bound | `Matrix.det_mem_prod_col_ideals`, `TauCeti/LinearAlgebra/Matrix/Determinant/IdealDivisibility.lean:82`; `det_mem_pow_card`, line 107 | Supplies the proof of §0.3; neither statement already is the arbitrary-maximal-ideal corank theorem. |
| Rank normal form and base change | `Matrix.exists_rank_normal_form`, `Mathlib/LinearAlgebra/Matrix/Rank.lean:444`; `Matrix.rank_map`, `TauCeti/LinearAlgebra/Matrix/Rank.lean:339` | Field hypotheses match the residue-field and field-extension uses. |
| Resultant identity | `Matrix.det_aeval_eq_resultant`, `TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean:95` | Already available over a commutative ring; cited in §2.2(a). |
| Existing polynomial recognition | `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`, `TauCeti/NumberTheory/Padics/ResultantRecognition.lean:46` | Equality of valuations for monic integral polynomials is distinct from the planned one-sided test on monic `ℚ_p` polynomials. |
| Fixed Witt coefficients | `TauCeti.WittVector.padicConstants`, `padicConstants_injective`, `frobenius_eq_self_iff`, `exists_padic_charpoly`, `TauCeti/RingTheory/WittVector/PadicConstants.lean:84,111,240,271` | The field/domain and injectivity hypotheses were read. Existing descent is imported; the singular ordered-product argument does not pretend its matrix is a unit. |
| Étaleness route | `TauCeti.formallyEtale_iff_bijective_mapBaseChange`, `TauCeti/RingTheory/Kaehler/FormallyEtale.lean:151` | Requires the formal-smoothness context used for abelian varieties; it is not an arbitrary-scheme differential criterion. |
| Lie algebra via dual numbers | `TauCeti.derivationLinearEquivTangentKer`, `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean:685` | Supplies the derivation identification in the planned height-one section, not the order theorem itself. |
| Characteristic polynomials and traces | `Matrix.charpoly_map`, `charpoly_mul_comm'`, `charpoly_mul_comm`, `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean:187,260,290`; `Matrix.trace_eq_neg_charpoly_coeff`, `Charpoly/Coeff.lean:138`; `Matrix.trace_mul_comm`, `Matrix/Trace.lean:169` | Rectangle sizes and the nonempty-index hypothesis of the coefficient formula were checked; dimension zero is treated separately in the design. |
| Resultant scalar change and products | `Polynomial.resultant_map_map`, `resultant_eq_prod_eval`, `resultant_mul_left`, `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:137,474,577` | Scalar-change and product arguments have existing owners. R02 uses the same file's zero-degree convention. |

The other named native objects were located at the pins, including Witt Frobenius and Teichmüller representatives, `Padic`, `PadicAlgCl`, `DualNumber`, `Derivation`, `MvPolynomial`, `minpoly`, `Polynomial.lifts`, and the prime-order-element theorem. `IsFrobeniusLift` in `TauCeti/RingTheory/DeltaRing/Basic.lean:148` imposes the congruence modulo `p`; it does not by itself imply injectivity, and the design does not use it as though it did.

No second copy of this roadmap on main was found. The open-roadmap searches and supplied heads showed no competing ownership of the specific crystal trace or general one-sided recognition statement. The two proposed additions have existing main-roadmap owners: Layer A6 of AbelianSchemesAndArithmeticModuli ends at §A6.43, and Layer R07.1 of FiniteFlatGroupsAndIntegralPadicHodgeTheory ends at §R07.1.44. Their proposed ids §A6.44 and §R07.1.45 are free there. Their generality fits those layers, their two plan entries name those owners, and both are explicitly described as additions. They are not missing deliveries at the design stage.

The scope of the closest open roadmaps was read at their supplied heads: DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589), PartIII (8864), DivisorClassesOnSurfacesOverFiniteFields (8015), TwistedBundlesAndHermitianPencilsPartII (7915), and FiniteFlatGroupsAndIntegralPadicHodgeTheory (6719). The corresponding main comparison covered FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianVarietiesOverFiniteFields and PadicDifferentialEquationsAndRigidCohomology. Picard/Jacobian retracts, the relative Picard and Tate–Shafarevich finiteness arguments, the top-level Tate/BSD assembly, and spectral-cover/pencil constructions are distinct from this roadmap's matrix realisation. The rigid trace and Katz–Messing comparison are also distinguished from the source-specific crystal trace. No conflicting change to this roadmap or removal of a cited supplier id was found.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianVarietiesOverFiniteFields and PadicDifferentialEquationsAndRigidCohomology; fixed Witt vectors and finite group schemes belong to FiniteFlatGroupsAndIntegralPadicHodgeTheory, classical Frobenius point counts and slopes to AbelianVarietiesOverFiniteFields, rigid trace/comparison to PadicDifferentialEquationsAndRigidCohomology, and the specified crystal-matrix degree and trace results to this roadmap. The other listed roadmaps share the programme, not ownership of these constructions.

### Supplier checks and order

The resolved main-roadmap citations include AbelianSchemesAndArithmeticModuli §§A3.1, A6.1, A6.9–A6.11; SchemeAndStackFoundations §§3.8 and 4.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.1, R07.1.13–R07.1.14, R07.2.18–R07.2.19; AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3 and F2.3; AbelianVarietiesOverFiniteFields §§1.2 and 6.2; and KloostermanSheavesAndBesselIsocrystals §4.4 and its conventions. In particular:

- `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md:1216`, §A3.1, supplies the finite locally free kernel and torsor statement; §A6.9, line 2901, supplies the eigenvalue determinant identity and a two-sided recognition theorem, not the proposed one-sided theorem.
- `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md:3552`, §R07.2.18, has the required fixed Witt ring; §R07.2.19, line 3581, concerns a conjugation-invariant matrix, and does not subsume the singular ordered-product argument.
- `TauCetiRoadmap/AbelianVarietiesOverFiniteFields/README.md:104`, §1.2, uses arithmetic Frobenius roots for point counts; the design explicitly takes their inverses for its geometric-Frobenius polynomial. Its §6.2, line 807, supplies the stated slope comparison.
- AbelianSchemesAndArithmeticModuliPartII §§F1.1 and F1.3 concern the contravariant Dieudonné realisation. The design explicitly refrains from asserting its identification with the collection's crystal objects. Its §F2.3 is the two-sided pinned resultant result already distinguished above.
- KloostermanSheavesAndBesselIsocrystals §4.4 provides the comparison of conventions for an ordered Frobenius product, not a second owner of this crystal theory or its trace theorem.

The two planned supplier sections were checked as statements and prospective additions. An unresolved reference to either prospective id is expected at this stage and was not counted as supplier drift. The seven family suppliers in R03 could not be resolved at a current eligible head. Their recorded intended contracts are not silently counted as verified suppliers.

The prescribed dependency check returned:

```text
candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 178 roadmaps, 1052 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: 0 finding(s) against fb981d4fe975 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no reported UPWARD or CYCLE line. These outputs do not certify the unsigned edges of R03. Internally, the clause order is acyclic: §2.2(b) uses (f), (f) uses §0.4 and (a), (c) uses (b), (d) supplies the products, and (e) uses (c) and (d). Layer 1's degree result feeds Layer 2. No route-specific prime exclusion, computational algorithm, copied source passage or forbidden design-file edit was found.

### Headlines and downstream use

The Summary lists four headlines: degree divisibility for the crystalline matrix, characteristic-polynomial recognition (hence the Frobenius trace), the crystalline trace identity, and the height-one degree equality. The last is §1.1(b), supported by the general group-scheme addition. The Summary now gives the relevant class inputs; §2.2(e) retains both its conditional construction and the source development's closed-term status.

This is a design with no `Suggested.lean`. Headline inclusion, padding probes, import checks and elaborated binder comparisons therefore have no file to act on in this round. Lean elaboration: not available (this lane does not elaborate). No claim of a passing Lean build is made. The native matrix, resultant and Witt-vector statements were checked by reading the pinned definitions and theorems; the later package must state the statable headlines and document precisely which source-specific carriers are missing.

Downstream use: degree divisibility, 5 clauses: local reduction and model → the contract for AbelianDualityAndLiftingPartII §§1.1 and 3.5, with current-head verification unavailable; comparison and tangent laws → CrystalsAndSyntomicWindowsPartIV §3.4 and PartIII §3.3, with the historical tangent clause verified; kernel estimates → §1.1(a)–(c) and planned §R07.1.45; isogeny factorisation and its hypotheses → §1.1(d) with `(Isog)`; determinant divisibility → §1.1(e), extended in (f). R03 records why the family-provider edges are not yet certified.

Downstream use: characteristic-polynomial and trace recovery, 6 clauses: coefficient ring, fixed coefficients and maps → §0.4 and §2.2(f); integer test criterion → planned AbelianSchemesAndArithmeticModuli §A6.44; determinant/resultant conversion → §2.2(a) and pinned `Matrix.det_aeval_eq_resultant`; degree divisibility → §1.1(e); geometric-Frobenius polynomial and degree-on-Tate inputs → explicit `(FP)`, `(Det)`, `(Isog)` in Conventions and the recorded NeronModelsAndHeightsPartII §1.1 contract; equality and trace coefficient → §2.2(f),(b), with dimension zero handled explicitly. The class contract is visible, but the current family supplier cannot be certified.

Downstream use: crystalline trace identity for the characteristic-prime input to FunctionFieldLeadingTermsPartIII and PartIV, 6 clauses: abelian scheme, universal extension and model → Conventions with `(UV)` and `(Mod)`; crystal comparison and Verschiebung compatibility → `(C1)`–`(C4)` and the PartIV §3.4 contract; finite field and Teichmüller evaluations → Conventions and the CrystalsAndSyntomicWindows §1.1 contract; ordered iterate and its fixed characteristic polynomial → §2.2(d); fibre trace → §2.2(c), with all six inputs; sum over torus points → §2.2(e) and the TransferToTheTorus §1.3 contract. The matrix formula and source instance fit clause by clause; current supplier availability remains the limitation in R03 and Not verifiable.

### Fidelity to the filed text

The comparison is with the filed text of board issue 45405, by its mathematical sections. The table groups the unnumbered scope and conventions, and treats the two filed additions and the recovery statement separately. No filed headline was dropped, replaced, made conditional beyond its filed inputs, or re-pointed to a different mathematical owner.

| Filed section, board issue 45405 | Design location | Disposition |
|---|---|---|
| Scope and statuses | Summary; Conventions, Statuses; Provenance | Reworded; the source's closed-term status and the distinction between T1 and T2 remain. |
| Notation and crystal laws | Conventions | Reworded; `(C1)`–`(C4)`, good test rings, reductions and the six class inputs retained. |
| §1(a) | §1.1(a) | Cited: `Matrix.pow_finrank_residueKer_dvd_det` for the first claim, following F01; second claim retained. The library uses the intrinsic residue field of a local ring with principal maximal ideal; the filed case is transported by `R/pR ≅ k`. |
| §1(b) | §1.1(b) | Reworded; arbitrary-field equality and finite-field source inequality remain distinct. |
| §1(c) | §1.1(c) | Reworded; perfectness, killed-by-`p` geometric kernel and vector-kernel bound retained. |
| §1(d) | §1.1(d) | Reworded; both factorisation alternatives and T2 retained. |
| §1(e) | §1.1(e) | Reworded; local degree divisibility retained. The filed Part III §3(d) follows its tangent text to §3.3(d). |
| Addition (1) of §1 | Planned AbelianSchemesAndArithmeticModuli §A6.44 | Moved to the end of its owning layer; one-sided inequality and equal degree retained. |
| Addition (2) of §1 | Planned FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | Reworded; group need not be commutative, field need not be perfect, and all three conclusions retained. |
| §2(a) | §2.2(a) | Cited: pinned `Matrix.det_aeval_eq_resultant`; commutative-ring generality retained. |
| §2(b) | §2.2(b) | Reworded; the narrower filed criterion remains beside the stronger (f), with its trace normalisation. |
| Recovery statement after §2(b) | §0.4 | Moved; same generality, integer-regularity assumption and arbitrary target map. |
| §2(c) | §2.2(c) | Reworded; Verschiebung condition and all six inputs retained. |
| §2(d) | §2.2(d) | Reworded; order of factors, empty product, comparison matrices and iterate retained. |
| §2(e) | §2.2(e) | Reworded; same quantifiers, factor `p^d`, sum, class inputs and source closed-term locator. |
| Comparison paragraph | End of §2.2; Scope; Provenance | Reworded; no unproved identification with Dieudonné modules is inserted; the manuscript's different statements are described at their own locators. |

Filed text: 16 sections compared; departures: none.

### Beyond the filed text

The design adds the arbitrary-maximal-ideal version §0.3, the arbitrary-characteristic-`p`-field extension §1.1(f), the explicit stronger characteristic-polynomial statements §2.2(f),(g), and the twisted-conjugation discussion in §2.2(d). It also adds source-specific comparison notes, distinguishing Checks, and the Stix/Demazure support for the height-one addition. These were reviewed as additions; R01 and R02 identify two false auxiliary sentences introduced in their routes, without requiring removal of any filed statement.

### Wording, arrangement and research scope

Twelve passages were compared with three source texts: the four sampled sections' principal source claims, the height, vector-bound, factorisation and degree routes, the ordered-product and trace constructions, the planned height-one statement, and the manuscript comparison. No copied expressive passage or reproduced table, example list or source figure was found. The mathematical formulas and standard terminology necessarily coincide; the prose and organisation do not reproduce the source text.

For counting, repeated citations and file-only background pointers were excluded: the provenance/reference inventory gives 30 distinct named OAI26lib declaration locators, six numbered OAI26TCD locators, Stix Proposition 48 and Demazure II §5. The principal source is a formal library, not a book with a table of contents. Its file/declaration organisation was compared: Corank/Recover/Height/VecBound/SmallFactor/CDegree/Criterion/CrystalInstance/CrystalSpec do not correspond one-to-one to the design's three mathematical layers. The dependency lines force the principal progression from degree control to the fibre trace and then its sum; the general recognition statement is extracted ahead of its consumers. No source chapter sequence was imposed on independent layers.

Source independence: 12 passages compared with 3 sources, no expressive copying found; largest share OAI26lib, 30 of 38 distinct named locators; file/declaration organisation compared in place of a nonexistent table of contents: independent. Demazure's text was not available and was not included in the wording comparison.

Research link: The README places these degree and trace results in the characteristic-prime input to function-field BSD. OAI26lib (OpenAI, 2026), `CrystalTrace.functionBSD`, supplies the source-level link; OAI26TCD §1.1 discusses the Kato–Trihan reduction from primary Tate–Shafarevich finiteness to the BSD formula.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib crystal objects and trace statements. The field is arithmetic geometry; OAI26lib and OAI26TCD give the BSD connection. Height-one background: Stix12 Proposition 48 and Demazure, Springer LNM 302 (1972), verified bibliographically. Pinned matrix and polynomial theory supplies the lowest layer.

## Not verifiable

- The current design heads of the seven family suppliers named in R03 were not supplied in readable form. Their board packages have filed/target material; they were not found on content main or in the supplied open-roadmap index. This is not a claim that the packages do not exist. The historical Part III §3.3(d) was read, but its current head and the remaining family interfaces could not be independently certified.
- `Dem72`, Chapter II, §5, is settled as uncertified/paywalled. Stix's reference and Proposition 48 were read; Demazure's actual wording and proof were not. No further source request is needed under the settled-source rule.
- The OAI formal development was inspected as text, not compiled or independently axiom-audited. Its named theorem bodies and assembly term were present. That establishes the recorded textual provenance, not a new verification of the development.
- There is no design-stage `Suggested.lean`, and elaboration is not available in this lane. Accordingly there was no one-tactic probe or elaborated `#check` comparison to run.

Automatic checks set aside as false positives: the unresolved prospective §A6.44 and §R07.1.45 citations are declared, owned design additions, not supplier drift. No reported UPWARD or CYCLE line was set aside. The dependency checks' silence about bare family references does not resolve R03.

## Source issues

- none

## For the human reviewers

- The seven family suppliers' current design heads were unavailable here; their filed packages exist. The historical Part III tangent statement was verified, but present supplier availability and ordering need a readable record before those contracts can be certified.
- Demazure II §5 remains an accepted uncertified citation. Its wording was not checked; the height-one algebra statement was checked directly in Stix12 Proposition 48, printed p. 43.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5c40e18c0efb7916537f0f37aa6b054bcfd5725e", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
