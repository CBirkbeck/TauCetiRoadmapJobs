<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8147208154 -->
Review (codex) of 6752b5f

Verdict: accepted

**Source independence:** 17 passages compared with 3 readable sources: the 12 source comparisons for §§0.3, 0.4, 1.1(a)–(e), 2.2(a)–(e), the height-one addition, three manuscript comparisons, and the new Lean height-one docstring. No copied prose or source list of examples was found. Largest share: OAI26lib, 30 of 38 distinct named or numbered result locators in the provenance/reference inventory (file-only inventories and repetitions excluded). Its file organisation was compared with the roadmap: four sections in three mathematical layers, rather than one section per source file. The degree induction and trace assembly force the dependency order described above; the organisation is independent. Dem72's wording and contents were not available.

**Research link:** The trace identity is an input to the OpenAI mathematics collection's 2026 formal assembly of the Birch–Swinnerton-Dyer formula over global function fields from finiteness of one primary part of the Tate–Shafarevich group. This is supported by the README Summary and OAI26lib, `CrystalTrace.functionBSD` and its use in the assembly, with height-one background in Stix (2012).

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the published-mathematics, personal-mathematics and importance tests for OAI26lib. Its degree and trace framework was read in that collection. The field is arithmetic geometry; the lowest layer uses pinned matrix, polynomial and Witt-vector APIs. The height-one background is Stix12 and Dem72.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The earlier blocking finding is repaired: the acceptance test now states the height-one theorem for abelian varieties using the degree and tangent map at the pins. The sampled sources, supplier additions, computations and filed-text comparison support the package, and all three Lean statements elaborate with only `sorry` warnings. There are no new findings, small corrections or format notes; the source and supplier-access limitations are recorded below.

## Earlier review and repairs

The earlier finding was labelled F01 in its discussion and R01 in its tables. These identify the same finding. I checked the repairs before reviewing the changed passages and searching the remaining package for the same patterns.

| earlier remark | disposition | passage checked and evidence |
|---|---|---|
| F01/R01: missing height-one headline and incorrect assertion that degree is absent | repaired | `packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean`, lines 134–143, now states `isogeny_degree_eq_pow_of_frobenius_kills_kernel`, with conclusion `(AbelianVariety.Hom.toSchemeHom f).finrank B.zeroPoint = p ^ Module.finrank K (LinearMap.ker (AbelianVariety.tangentSpaceMap f))`. Its docstring, line 46, says “The degree of an isogeny is at the pins”; the README, lines 180–190 and 296–306, gives the same interpretation and preserves the general group-scheme target. The new statement elaborates; its hypotheses and degree are checked below. No unqualified assertion that degree is absent remains. |
| C01: the general determinant theorem was described as an input actually supplied by its local library case | repaired | README, lines 41–47: “the general form of the determinant bound whose case of a local ring with maximal ideal `pR`, proved in Tau Ceti, the first headline uses.” Suggested.lean, lines 17–25, makes the same distinction. Layer 1 still uses `Matrix.pow_finrank_residueKer_dvd_det`. |
| C02: characteristic `p` is implied by reduction at `p` | repaired | README, line 288: “The field `k` has characteristic `p`, since `π(p) = 0`”. The Summary and module docstring agree. In a nonzero field, `p = 0` with `p` prime forces characteristic `p`; no new assumption has been imposed. |
| C03: TransferToTheTorus was described as an available roadmap | repaired | README, line 739: “TransferToTheTorus is a planned roadmap whose subject, by its filed target,” is the indicated trace sum. The sum is defined here in §2.2(e), and no prerequisite is taken from that planned roadmap. |
| N01: signed section ids on the family and addition Needs lines | not repaired; no blocking issue | The exact ids remain in the layer Dependencies and supplier contracts; the Needs paragraphs name the family roadmaps or the supplier layer and the written addition. The earlier suggestion was conditional on these sections becoming resolvable. The two additions and six family designs are readable, and the section check passes. I resolved the mathematical prerequisites individually below; I do not re-raise the conditional format suggestion. |
| N02: incomplete OAI26lib reference inventory | repaired | README, lines 896–900, now includes “API”, “KernelAlgebra”, “TanOver” and “MixedTate/AV/LieMap”, matching the manifest's inventory. |

## Verified sound

I reviewed the four sampled targets (§§0.3, 0.4, 1.1 and 2.2), the two supplier additions, the changed Summary and conventions, and all three Lean declarations. For unchanged passages I also checked the earlier review's numerical rows against the statements; its prose-only conclusions were not treated as computed evidence. No route excludes a prime, no computational algorithm is planned, and the general statements are retained alongside their applications.

### Adversarial computations

All entries below concern the statements as written, including their standing assumptions. The non-examples test the hypothesis that excludes them; they are not counterexamples to the package.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| §0.3, arbitrary maximal ideal; first Lean statement | `R = ℤ`, `𝔪 = (2)`, `M = [[2,1],[2,3]]`; `R = ℤ[x]`, `𝔪 = (2,x)`, `M = diag(2,x)` | First reduction has rank 1 and determinant `6−2 = 4 ∈ (2)^(2−1)`. Second reduction has rank 0 and determinant `2x ∈ (2,x)²`, but `2x ∉ (2,x)³`. | Correct for a nonlocal ring and a nonprincipal maximal ideal; the stronger generality is substantive. | none |
| §0.3, boundary cases and quotient route | Empty matrix; `[1]`; singular matrix over a field; `diag(ε,ε)` over `𝔽₂[ε]/ε²` | Empty determinant `1 ∈ 𝔪⁰ = R`; full-rank determinant `1 ∈ R`; singular determinant `0 ∈ (0)`; square-zero example has rank 0 and determinant `ε² = 0 ∈ (ε)² = 0`. When corank is zero, `R/𝔪⁰ = 0`, so the route correctly handles that case before invoking locality. | Correct; rank is at most the index cardinality, so natural subtraction does not hide a negative corank. The zero ring has no maximal ideal. | none |
| §0.3 and §1.1(a), sharpness and scalar divisibility | `diag(1,p)`, `diag(p,p)` over `ℤ_p`; `R = ℤ_(2)`, `d=2`, `n=3`; compare `R=ℤ` | Determinants `p` and `p²`, coranks 1 and 2; `p ∉ p²ℤ_p`. In the local ring `4 = 3·(4/3)`; in `ℤ`, `3 ∤ 4`. Also `8 ∤ 4`, and `8 ≤ 4` fails. | Correct; locality is essential for the scalar-divisibility statement. | none |
| §0.4 and second Lean statement, zero tests | `P=Q=1`, `F=0`; positive degree, `F=0` | Natural-degree resultant `Res(1,0)=1` on both sides. For positive monic degree `d`, `Res(Q,0)=0^d=0`, so the test is excluded. | Correct treatment of total natural degree and empty determinants. | none |
| §0.4, recognition hypotheses | `P=X−1`, `Q=X`, `F=X+p`; `Q=X−1/p`, `F=X` | Resultants are `1+p` and `p`, with `p ∤ 1+p`; the latter example gives `Res(Q,F)=1/p ∉ ℤ`. | Wrong candidates fail divisibility or integer-valuedness. | none |
| §0.4, non-domain coefficients | `R=W(κ)×W(κ)`, `s(x,y)=(F(y),x)`, including imperfect `κ` | Fixed-point equations are `x=F(y)` and `y=x`, hence `(x,y)=(x,x)` with `F(x)=x`: exactly diagonal `ℤ_p`. From `n(s(y)−y)=0`, regularity gives `s(y)−y=0`. | Correct; no domain or surjectivity of `s` is used. | none |
| Addition §A6.44, one-sided resultant recognition | Degree zero; `P=X+p`, `Q=X`, `F=T+p²`; `P=X`, `Q=X−1`, `F=T−1+p` | Empty products are `1=1`. First wrong pair gives `p⁻¹ > p⁻²`; second gives `1 > p⁻¹`, including `p=2`. The perturbing product `∏(F(b_i)+y)` is monic of degree `deg Q`, so has at most that many roots among `y=p^N`. | Correct direction of the inequality and valid extension across zero resultants. Cancellation after a common irreducible factor uses only nonzero resultants before the same limiting argument. | none |
| Addition §R07.1.45, finite height-one group schemes | `α_p`, `μ_p`, trivial group; Frobenius kernel of upper unitriangular `3×3` matrices; `α_(p²)` | `(dim Lie, order)` is `(1,p)`, `(1,p)`, `(0,1)`, `(3,p³)`. In the noncommutative example `Δz=z⊗1+1⊗z+x⊗y`. For `α_(p²)`, dimension is 1 but order is `p²`, and `X^p≠0`. | Correct without commutativity or perfectness. The last object fails height one. | none |
| Addition §R07.1.45, injectivity in the route | A monomial `X^a` with `1≤a<p`; dual-number point; the matrix of invariant derivatives | `∂X^a/∂X = aX^(a−1) ≠ 0`; `(ι+εd)(ab)=ι(a)ι(b)+ε(ι(a)d(b)+ι(b)d(a))`; `D_i(u_j) mod 𝔪=δ_ij`, so its determinant is `1 mod 𝔪`. | The derivations identify the tangent space and exclude an additional relation of least degree. | none |
| §1.1(b), height-one headline and new Lean statement | Identity; Frobenius of a dimension-`g` abelian variety; `Fr×id` on a product of elliptic curves; dimension zero | Degrees and right sides are `1=p⁰`, `p^g=p^g`, `p=p¹`, and `1=p⁰`. For the product, the tangent map has a one-dimensional kernel. | Correct, with no restriction to finite or perfect fields. | none |
| §1.1(b), negative controls | `[p]` on an ordinary or supersingular elliptic curve; `[2]` in characteristic zero | `deg[p]=p²`, whereas `p^(dim ker Tan[p])=p`. In the ordinary case a nonzero étale idempotent has `e^p=e≠0`; in the supersingular case the local algebra has `u^p≠0` in `k[u]/u^(p²)`. In characteristic zero, `deg[2]=4` but the tangent kernel is zero; `CharP K p` excludes it. | The Frobenius-kernel and characteristic hypotheses exclude the false variants. | none |
| New Lean kernel condition, scheme versus ring tests | Affine `T`; open immersion `U→T`; empty `T` | Naturality gives `F_U ≫ ι = ι ≫ F_T`, both identity on underlying spaces and `a↦a^p` on sections. Affine restrictions therefore give the same two morphisms on every open of a cover. On the empty scheme both maps are the unique map. | Equivalent to the README's ring-valued condition; the empty test does not weaken the universal quantifier. Taking the kernel as test detects height one. | none |
| §1.1(c), vector bound | Ordinary elliptic curve, `[p]`, `[p²]`; identity; supersingular `[p]` | Geometric kernel cardinalities are `p`, `p²`, `1`, `1`; the respective candidate bounds are `p`, `p`, `1`, `p`. The kernel of `[p²]` is not killed by `p`. | Correct, including the necessity of the exponent-one kernel hypothesis. | none |
| §1.1(d), small factor | Ordinary elliptic curve, `[p]` and Verschiebung | For `[p]`, take the first factor Frobenius, degree `p`, and remaining factor Verschiebung. For Verschiebung its kernel is étale with `p` points; take that map as the first factor and the identity as the remaining factor. | Both alternatives occur, with a nontrivial first factor. | none |
| §1.1(e),(f), degree against determinant | Multiplication `[n]` on dimension `g`; dimension zero; Verschiebung | `det(nI_(2g))=n^(2g)=deg[n]`; empty determinant and degree are both 1; `det(P·E)=det(P)p^g`, a unit times `p^g`, while `deg Ver=p^g`. For the coordinate tangent map, equal source and target dimensions give `dim coker Θ=dim ker Θ`, and the quotient map onto `coker Tan f` gives the required inequality. | Correct; the non-isogeny zero map in positive dimension is excluded. | none |
| §2.2(a), determinant/resultant convention | `ρ(i)=[[0,−1],[1,0]]`; `F=X` and `F=X−1` | `det ρ(i)=1=i(−i)=Res(X²+1,X)`; `det(ρ(i)−I)=2=(i−1)(−i−1)`. | Correct sign in both tests. | none |
| Conventions and §2.2(b),(f), trace headline | `E:y²=x³+x+1` over `𝔽₅`; dimension zero | Affine point counts for `x=0,…,4` are `2,0,2,2,2`; adding infinity gives 9. Thus `a=−3`, `P_E=X²+(3/5)X+1/5`, `b_E=X²+3X+5`, `5 tr E=−3`, determinant 5. Dimension zero gives polynomial 1 and trace 0. | Geometric Frobenius is inverse arithmetic Frobenius; the extra factor `q` is necessary. A finite field has `q≥2`, so no denominator vanishes. | none |
| §2.2(c), transport of realisations and Verschiebung condition | Comparison matrices `B,D`; the elliptic curve above | By (C2), `BD=c(x,x)(v)` and `DB=ρ_n(v)`. The library identity is `X^#I χ(BD)=X^#J χ(DB)`, and traces agree. For the curve, `π̂π=5`, whereas `π²=−3π−5≠5`. | Correct direction and rectangular-matrix exponents; the condition selects the dual of Frobenius. | none |
| §2.2(d), ordered product and semilinearity | `V(t)=[[1,t],[t²,0]]`, `(x,y,z)=(1,2,3)`; `n=0,1,2` | Forward product `[[23,15],[19,3]]` has trace 26; reverse product `[[15,13],[27,9]]` has trace 24. Difference `2=(2−1)(3−1)(3−2)`. The empty product is `I`; `Ψ²(y)=e_a(V)e_(a^p)(V)σ²(y)`. | Correct multiplication order. On a degree-three Frobenius orbit, the three distinct Teichmüller lifts give nonzero difference. | none |
| §2.2(d), twisted conjugation | `V′=H V σ(H)⁻¹`; full orbit of length `d` | Adjacent factors cancel, giving `O(V′,d,a)=H(a)O(V,d,a)H(a^(p^d))⁻¹=H(a)O(V,d,a)H(a)⁻¹`. | The full orbit, rather than arbitrary reordering, preserves characteristic polynomial. | none |
| §2.2(e),(g), crystalline trace identity | Constant family of the curve above over `𝔽₅`, then `𝔽₂₅` | Direct count gives `#E(𝔽₂₅)=27`, hence `a₂=25+1−27=−1`. At `d=1`, both sides are `5·4·(−3/5)=4·(−3)=−12`. At `d=2`, both are `25·24·(−1/25)=24·(−1)=−24`. Omitting `p^d` gives `−12/5` in the first case. | Correct scaling and finite sum; empty-rank family gives zero on both sides. | none |
| §2.2(g), determinant and change of basis | Rank `2g` orbit product; multiplier `u/σ(u)` | Constant coefficient is `p^(2dg)·p^(−dg)=p^(dg)`; `det O=p^(dg)∏e_(a^(p^i))(det P)`, so the latter product is 1. The multiplier contributes `e_a(u)/e_(a^(p^d))(u)=1`. | Correct determinant normalisation; denominator is a unit. | none |

The height-one computation also checks the new library contract: an abelian-variety isogeny is finite and surjective, and `flat_of_surjective` supplies flatness. Consequently `Scheme.Hom.finrank` is the actual finite-flat rank here. The degree equality is not an assertion about a junk value of the rank function.

### Sources and locators

The OAI26lib files were read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, through the sources service, as text. The source's own file and declaration are the locator; extraction line numbers below are additional evidence, not replacements for that locator. No source was compiled. All four cited works already have their lifetime keys in `sources.toml`; no author-recorded entry was rewritten.

| target | source opened | comparison with the package |
|---|---|---|
| §0.3 | OAI26lib, `FrobeniusPolynomials/Corank.lean`, `corank`, extraction line 23; Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` | The source has the local principal-ideal case. The package explicitly identifies that restriction and proves the maximal-ideal extension using rank normal form, column ideals and cancellation in `R/𝔪^c`. It does not attribute the extension to the source. |
| §0.4 | OAI26lib, `FrobeniusPolynomials/Recover.lean`, `recovery`, line 148, and `frobenius_recovery`, line 179 | The source assumes a characteristic-zero domain and injective maps, with a natural-number resultant witness. The package names these differences and supplies the cancellation argument that allows a non-domain, arbitrary `s,j`, and an integer witness. Its addition supplies exactly the one-sided recognition used. |
| §1.1(a)–(f) | OAI26lib, `Corank.lean`, `cast_dvd_power`, line 104; `Height.lean`, `degree_height`, line 83; `VecBound.lean`, `vec_bound`, line 102; `SmallFactor.lean`, `smallFactor`, line 114; `CDegree.lean`, `detDiv`, `fieldRep`, `field_div`, lines 95, 133, 141 | The finite-field and tangent-finiteness assumptions of `degree_height`, and its inequality rather than equality, are stated accurately in §1.1(b). The equality is justified by the height-one addition, not misattributed to that theorem. The finite-field degree result stays alongside the arbitrary-field extension; induction and model-existence assumptions are retained. |
| §2.2(a),(b),(f) | OAI26lib, `Criterion.lean`, `det_matrix`, line 56, and `criterion`, line 82 | `det_matrix` there uses a domain; the package cites Tau Ceti for the general ring identity. The criterion retains the degree-divisibility, fixed-characteristic-polynomial and geometric-Frobenius hypotheses. Its proof recovers the whole polynomial before extracting trace, supporting the separately justified stronger target. |
| §2.2(c)–(e),(g) | OAI26lib, `CrystalInstance.lean`, `VCondition`, `fibreTrace`, `realize_one`, `orbit_succ`, `orbit_shift`, `fixed_orbit`, `realize`, `instCrystalTrace`; `CrystalSpec.lean`, `orbitProd`, `CrystalTrace`; `Assembly/BirchSwinnertonDyer.lean`, `CrystalTrace.functionBSD`, line 392 | The comparison direction and ordered product agree. The assembly term explicitly supplies the six inputs to `instCrystalTrace`; its existence as source text is not replaced by a conjectural status. The package distinguishes that closed term from its conditional interface and distinguishes full characteristic-polynomial and twisted-conjugation extensions from the original trace statement. |
| Inputs (FP),(Det) | OAI26lib, `Spec.lean`, `Available`, line 46; `DetSpec.lean`, `Determinant`, line 18 | `Available` ranges over finite fields and good groups. `Determinant.geometry` gives dimension `2g`, surjectivity from nonzero determinant, and equality with constant finite-flat rank. The README's six-input list preserves these clauses. |
| Height-one addition and new Lean docstring | Stix12, Proposition 48, printed p. 43, extraction lines 2269–2285 | The algebra is a truncated polynomial algebra over any field; the proof uses lifts of a basis of the augmentation ideal modulo its square. No perfectness or commutativity hypothesis is dropped. Finite flatness over a field is automatic. The package's invariant-derivation route also supplies its Lie-dimension assertion. |
| Manuscript comparisons | OAI26TCD, §1.2, p. 2; Definition 13.5, p. 64; Definition 13.10, p. 68; (13.2), p. 69; Lemma 13.12 and §13.4.1, p. 70 | These are comparisons with different objects, not locators for the crystal trace identity. The numbers and printed pages match: running heads occur at extraction lines 49, 3166, 3359, 3409 and 3458. Definition 13.10 occurs at line 3401 and Lemma 13.12 at line 3476. |

Dem72, Chapter II, §5 remains settled as uncertified. Stix12 §8.5 gives that reference, and its bibliography identifies Springer, Lecture Notes in Mathematics 302 (1972); I do not claim to have verified Demazure's text.

### Pinned library and duplication audit

The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened and their hypotheses compared. Paths in this table are relative to the respective library repositories.

| declarations | file and line at the pin | consequence for this review |
|---|---|---|
| `Matrix.pow_finrank_residueKer_dvd_det` | `TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean`, 151 | Local ring and principal maximal ideal; does not duplicate §0.3. |
| `Matrix.det_mem_prod_col_ideals` | `TauCeti/LinearAlgebra/Matrix/Determinant/IdealDivisibility.lean`, 82 | Supplies the product-of-column-ideals step, not the residue-rank statement. |
| `Matrix.exists_rank_normal_form` | `Mathlib/LinearAlgebra/Matrix/Rank.lean`, 444 | Supplies invertible normal-form factors over the residue field. |
| `Matrix.rank_map` | `TauCeti/LinearAlgebra/Matrix/Rank.lean`, 339 | Rank is preserved by field extension, as used in the comparison route. |
| `Matrix.det_aeval_eq_resultant` | `TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean`, 95 | General commutative-ring determinant/resultant identity, cited rather than rebuilt. |
| `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` | `TauCeti/NumberTheory/Padics/ResultantRecognition.lean`, 46 | Monic integral polynomials and equality of valuations on monic tests. It does not give §A6.44's one-sided hypothesis as stated. |
| `Matrix.charpoly_mul_comm'`, `charpoly_mul_comm`, `charpoly_map` | `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`, 260, 290, 187 | Rectangular exponents, equal-size cyclic invariance and coefficient transport agree with §2.2. |
| `Matrix.trace_mul_comm`, `trace_eq_neg_charpoly_coeff` | `Mathlib/LinearAlgebra/Matrix/Trace.lean`, 169; `Charpoly/Coeff.lean`, 138 | The coefficient formula assumes a nonempty index; the package handles dimension zero separately. |
| `Polynomial.resultant_map_map`, `resultant_eq_prod_eval`, `resultant_mul_left` | `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`, map theorem at 137 and root-product theorem at 474 | Degree bookkeeping and product orientation agree. Root-product use is after passage to a splitting field; the roadmap does not apply it to an arbitrary ring. |
| `Polynomial.aeval_algHom_apply` | `Mathlib/Algebra/Polynomial/AlgebraMap.lean`, 410 | Compatible evaluation under the representation. |
| `TauCeti.formallyEtale_iff_bijective_mapBaseChange` | `TauCeti/RingTheory/Kaehler/FormallyEtale.lean`, 151 | Formal smoothness is required on the ambient target; the route uses smooth abelian varieties, not arbitrary schemes. |
| `TauCeti.WittVector.padicConstants`, `padicConstants_injective`, `frobenius_eq_self_iff`, `exists_padic_charpoly` | `TauCeti/RingTheory/WittVector/PadicConstants.lean`, 84, 111, 240, 271 | Fixed points give the p-adic constants. The characteristic-polynomial theorem with a conjugating unit is narrower than the abstract recognition statement. |
| `WittVector.frobeniusEquiv`, `WittVector.instIsDomain` | `Mathlib/RingTheory/WittVector/Frobenius.lean`, 294; `Domain.lean`, 113 | Frobenius equivalence uses perfectness; the domain property does not. This matters in the imperfect-field product example. |
| `TauCeti.Dagger.weakCompletion`, `TauCeti.DeltaRing.IsFrobeniusLift` | `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, 222; `TauCeti/RingTheory/DeltaRing/Basic.lean`, 148 | The weak-completion carrier is present; a Frobenius lift means divisibility of `f(x)−x^p` by `p`, not an arbitrary chosen endomorphism. |
| `TauCeti.derivationLinearEquivTangentKer` | `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`, 685 | Commutative bialgebra refers to multiplication in the coordinate algebra, not cocommutativity of its coproduct; the addition can include noncommutative groups. |
| `exists_prime_orderOf_dvd_card` | `Mathlib/GroupTheory/Perm/Cycle/Type.lean`, 493 | Requires a prime dividing the cardinality of a finite group; supplies the small prime-order subgroup step. |
| `Scheme.Hom.finrank` | `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`, 89 | The degree carrier used in the repaired Lean theorem already exists. |
| `TauCeti.GroupScheme.degree`, `degree_eq_finrank`, `finrank_hom_hom_left`, `degree_comp` | `TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean`, 91, 104, 142, 150 | Rank of the kernel and rank over the target agree for the finite-flat maps under discussion; the contract retains surjectivity where used. |
| `AbelianVariety.IsIsogeny`, `flat_of_surjective`, `tangentSpaceMap` | `TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Basic.lean`, 61; `FaithfullyFlat.lean`, 59; `TangentSpace.lean`, 210 | Finite and surjective supplies the correct isogeny; the tangent map is linear over the base field. |
| `Scheme.frobenius`, its action on global sections and naturality | `TauCeti/AlgebraicGeometry/Frobenius/Basic.lean`, 107, 134, 179 | The repaired universal kernel condition uses absolute Frobenius in the correct direction. |
| `TauCeti.FunctorOfPoints.tangentMapLinear`, `isInfinitesimallyLinear_yoneda` | `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/InfinitesimallyLinear.lean`, 391, 411 | These are not a group-scheme tangent/degree interface for the general headline. They do not invalidate the qualified limitation in the new docstring. |

Object searches in the pinned libraries, main roadmaps, board designs and indexed open roadmaps found no second owner for the nonlocal maximal-ideal determinant theorem, the one-sided resultant recognition, or the isogeny height-one equality. The nearby entrywise determinant bounds and two-sided resultant recognition have strictly different hypotheses. The height-one structure result belongs in FiniteFlatGroupsAndIntegralPadicHodgeTheory; its present uses in §§R07.1.13–R07.1.14 cite the structure theorem in a proof, rather than providing a separate general target for it.

The two additions use the next available ids, A6.44 after A6.43 and R07.1.45 after R07.1.44. Neither id is already used or reserved in the corresponding main README. Both additions have a statement, route and Needs line, no record line and no unwritten supplier contract. The one-sided lemma is independent of this particular crystal application; the height-one result even allows noncommutative finite group schemes. They are genuine supplier additions rather than route-specific substitutes.

### Supplier citations

For the six family roadmaps, “board design” below means the readable `packages/<Name>/design/README.md`. Their head-access limitation is recorded under Not verifiable. Main suppliers were read in `TauCetiRoadmap/<Name>/README.md`; their scope and layer structure were also used to check the additions. The table includes the individual sections identified in the layer Dependencies and the new height-one theorem's contracts.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions; 1.1(b) | AbelianDualityAndLifting §§1.1(g), 2.3 | board design, lines 215 and 347 onward | yes | Tangent map at the identity; isogeny degree is rank at the target origin. The six (Isog) clauses are explicit. |
| Conventions; 1.1(a) | AbelianDualityAndLiftingPartII §1.1(b) | board design, §1.1 | yes | Surjective reduction with kernel `pR`; hence characteristic `p` in the field. |
| Conventions; 0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.2.18, R07.2.19 | main, lines 3552 and 3581 | yes | Fixed Witt vectors are p-adic constants; the conjugation-based descent comparison is distinguished from the theorem used. |
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6, added §A6.44 | package's written unit | yes | Exactly the one-sided integer-test criterion. |
| Conventions; 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 2.3(b), 2.3(e)–(i), 3.4, 3.4(a), 3.4(b) | board design, §1.1(l), §2.3 and §3.4 | yes | Scalar blocks, Verschiebung, lifted map and vector part, tangent sequence, `pc`, lift of Verschiebung, the first Artin–Schreier assertion, and the representing finite kernel algebra. |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3(d) | board design, line 568 onward | yes | Both tangent compatibility identities used in the corank argument. |
| Conventions; 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4(g) | board design, lines 833–859 | yes | Comparisons are data with (C1)–(C4); composition has the matrix order used here. |
| Conventions; 1.1 | AbelianDualityAndLiftingPartII §§1.1(c), 1.2(c), 3.5(e) | board design, §§1.1, 1.2 and 3.5 | yes | Fibres, universal vector extensions with coordinates, dimensions and models as retracts of lifted fibres; model existence over a field. |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | main, line 1216 onward | yes | Finite locally free kernel, its rank and the isogeny torsor. |
| 1.1 | SchemeAndStackFoundations §§3.8, 4.1 | main, lines 7402 and 7468 onward | yes | Invariant differentials and the formally étale/étale criterion with the requisite finite-presentation hypotheses. |
| 1.1(b) | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1, added §R07.1.45 | package's written unit | yes | Truncated coordinate algebra and order `p^(dim Lie)`. |
| 1.1, Verschiebung example | AbelianDualityAndLifting §3.5(c) | board design, line 612 onward | yes | Degree `(p^n)^(dim A)` for an abelian variety, not for an arbitrary smooth group. |
| Conventions; 2.2 | CrystalsAndSyntomicWindows §§1.1(c), 1.1(e), 1.1(f), 2.3(b) | board design, lines 153, 208, 225 and §2.3(b) | yes | Weak completion, Teichmüller evaluations, Witt reduction and Frobenius, and Verschiebung. The supplier's `ev_u` is this package's `e_a`. |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4(e), 3.4(g) | board design, lines 770–859 | yes | Natural packages, invertibility and (C4); matrix `E` has `1` in the Lie block and `p` in the vector block. |
| 2.2 | AbelianDualityAndLifting §2.3 | board design | yes | Surjectivity from the dimension criterion, finite-flat rank, and composition. |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.2(e), 3.5(e) | board design, lines 118–185, 284–298, 619–645 | yes | Dagger-finiteness for the required Witt lift, universal vector extensions over a PID, and model existence over a field. |
| 2.2 | NeronModelsAndHeightsPartII §§1.1(a), 1.1(b), 1.1(c) | board design, lines 115–160 | yes | The fitted polynomial, its trace and geometric-Frobenius interpretation, and (FP) as a hypothesis. |
| Inputs (Det); 2.2(a) | AbelianSchemesAndArithmeticModuli §§A6.1, A6.9, A6.10, A6.11 | main, lines 2745, 2901, 2928, 2956 | yes | Rank degree, resultant/determinant lemma and Tate-module characteristic polynomial. The geometric inverse polynomial used here is not confused with the arithmetic one. |
| 2.2(c) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | main, line 3552 onward | yes | Identifies fixed coefficients, with no perfectness needed in the fixed-point assertion itself. |
| Addition A6.44 | AbelianSchemesAndArithmeticModuli §A6.9 | main, line 2901 onward | yes | Existing two-sided lemma and resultant products; the new one-sided extension supplies its own proof. |
| Addition R07.1.45 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main, line 188 onward | yes | Relative Frobenius of a commutative group; the addition explicitly broadens to noncommutative groups via the scheme construction. |
| Addition R07.1.45 | SchemeAndStackFoundations §0.29 | main, line 2458 onward | yes | Relative scheme Frobenius, available without commutativity of a group. |

The non-supplier comparisons were also resolved: AbelianVarietiesOverFiniteFields §§1.2 and 6.2 concern arithmetic Frobenius and Newton slopes; AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3 and F2.3 concern Dieudonné degree/characteristic polynomials and two-sided resultant recognition; KloostermanSheavesAndBesselIsocrystals §4.4 fixes analogous product conventions; PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.7.7 concern cohomological trace and local-factor comparisons. None is imported as a substitute for this package's crystal comparison or trace identity.

The dependency command returned:

```text
depcheck: 161 roadmaps, 1043 edges, 0 problem(s)
```

The section command returned:

```text
sections: 0 finding(s) against 2d7194c9426d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD, CYCLE or moved line. The proof order was checked beyond that output: §1.1(d) uses (b),(c), (e) uses (a)–(d), and §2.2(f) uses §0.4 and (a); (b) then takes its trace, while (c),(d) supply (e),(g). The clause-level forward reference from (b) to (f) creates no cycle. No construction is handed back to a later supplier.

### Acceptance test and downstream use

`lake env lean` was run from the content checkout on the package's absolute Suggested.lean filename. It exited successfully with precisely three warnings, each `declaration uses 'sorry'`, at lines 90, 106 and 134. The needed Tau Ceti object files were already present. There is no sorry-defined data, `set_option`, foreign roadmap import or invented predicate standing in for an unavailable object.

I elaborated a separate copy with `#check @name` for each of the three declarations and compared the expanded types with the README. The maximal-ideal instance, finite matrix index, nontrivial coefficient ring, regularity of nonzero integers, prime, characteristic, isogeny, and universal Frobenius-kernel condition all survive. The file has no section-variable block that could silently discard a hypothesis. Each of `simp`, `rfl` and `infer_instance` was tried on each sorried theorem: all nine attempts failed. The opened nearby library statements have narrower or different hypotheses, rather than providing a one-lemma proof of any of these three targets. No statement merely mirrors a Check or computes a boundary case.

| headline from the README | acceptance-test disposition |
|---|---|
| Degree divides the crystal determinant, §1.1(e),(f) | Named as not statable in the module docstring: the coordinate universal vector extensions, models and crystal comparisons are missing from the pins. Degree itself is present and is no longer listed as missing. |
| Traces and the full polynomial from matrix realisations, §2.2(b),(f) | Named as not statable: the fitted polynomial `P_G` and its hypothesis for these groups are missing. No free predicate or unrelated scalar identity is substituted. |
| Crystalline trace identity and orbit polynomial, §2.2(e),(g) | Named as not statable: the models, crystal packages/comparisons and fitted fibre traces are missing. Weak completions and Witt-vector ring data already exist and are correctly acknowledged. |
| Height-one isogeny degree, §1.1(b) | Stated for abelian varieties as `isogeny_degree_eq_pow_of_frobenius_kills_kernel`. The README retains the general group-scheme theorem, and the docstring separately identifies the missing general tangent interface. |
| Algebraic end results, §§0.3, 0.4 | Both are stated directly on native matrices, ideals and polynomials, as `det_mem_maximalIdeal_pow_of_rank` and `eq_map_of_resultant_tests_of_fixed`. |

Every name the README attributes to this roadmap as a Lean declaration is one of these three and is declared. The repaired height-one signature itself is the downstream statement probe; its explicit `Field`, `Fact p.Prime`, `CharP` and scheme-valued quantifiers introduce no hypothesis absent from the README. The other headline limitations were compared with the pinned APIs and with the readable supplier designs, not inferred merely from their names.

Downstream use: degree divides determinant (§1.1(e),(f), from the Summary), 6 clauses: local reduction → AbelianDualityAndLiftingPartII §1.1(b); universal vector extension and model → its §§1.2(c), 3.5(e); comparison → CrystalsAndSyntomicWindowsPartIV §3.4(g); isogeny and degree → AbelianDualityAndLifting §2.3; matrix representation → §1.1(e); (AS), (Isog) and models for all abelian varieties → Conventions (Inputs) and the cited sections. The missing Lean carriers are identified above.

Downstream use: crystalline trace identity (§2.2(e),(g), the filed end result used by FunctionFieldLeadingTermsPartIII and PartIV), 9 clauses: abelian scheme and its extension → AbelianDualityAndLiftingPartII §1.2(c); weak-completion reduction → CrystalsAndSyntomicWindows §1.1(c); model → AbelianDualityAndLiftingPartII §3.5(e); crystal theory → CrystalsAndSyntomicWindowsPartIV §3.4(g); finite field and Witt fraction field → Mathlib; fibres and their trace → AbelianDualityAndLiftingPartII §1.1(c) and NeronModelsAndHeightsPartII §1.1(a); Teichmüller evaluations → CrystalsAndSyntomicWindows §1.1(e); ordered product and its realisation → §2.2(d); six inputs → Conventions (Inputs), with their owners in the supplier table. The finite sum is defined here, so it does not depend on an unwritten TransferToTheTorus interface.

Downstream use: height-one degree (§1.1(b), from the Summary), 4 clauses: isogeny and degree → AbelianDualityAndLifting §2.3 and pinned `IsIsogeny`/`Scheme.Hom.finrank`; Frobenius kills the kernel → the universal point condition and pinned `Scheme.frobenius`; tangent kernel → AbelianDualityAndLifting §1.1(g), and pinned `AbelianVariety.tangentSpaceMap` in the Lean case; order equals `p^(dim Lie)` → added §R07.1.45. The new signature states all four clauses on the actual abelian varieties.

### Overlap, expression and scope

This is not a second copy of a roadmap on main. No conflicting open change of this roadmap, dropped cited id, revision-only id, or colliding addition id was found. I used the open-roadmap object search and opened the scopes of the closest roadmaps, including the open and main versions of FiniteFlatGroupsAndIntegralPadicHodgeTheory. The comparison is by constructions, not only by declaration names.

Overlap check: read NeronModelsAndHeights (pull request 9780), DivisorClassesOnSurfacesOverFiniteFields (8015), DivisorClassesOnSurfacesOverFiniteFieldsPartII (8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864), FiniteFlatGroupsAndIntegralPadicHodgeTheory (main and 6719), and AbelianVarietiesOverFiniteFields (main). Laurent/Néron infrastructure belongs to NeronModelsAndHeights and is imported through the family; the divisor/Tate and Picard/Brauer endpoints belong to the three DivisorClasses roadmaps; Witt and finite-group infrastructure, including this added height-one unit, belongs to FiniteFlatGroupsAndIntegralPadicHodgeTheory; the arithmetic Frobenius polynomial and point-count API belong to AbelianVarietiesOverFiniteFields and its cited suppliers. The fitted geometric polynomial belongs to NeronModelsAndHeightsPartII. The crystal realisation and trace identity reviewed here are not second owners of those objects.

Source independence: 17 passages compared with 3 readable sources: the 12 source comparisons for §§0.3, 0.4, 1.1(a)–(e), 2.2(a)–(e), the height-one addition, three manuscript comparisons, and the new Lean height-one docstring. No copied prose or source list of examples was found. Largest share: OAI26lib, 30 of 38 distinct named or numbered result locators in the provenance/reference inventory (file-only inventories and repetitions excluded). Its file organisation was compared with the roadmap: four sections in three mathematical layers, rather than one section per source file. The degree induction and trace assembly force the dependency order described above; the organisation is independent. Dem72's wording and contents were not available.

Research link: The trace identity is an input to the OpenAI mathematics collection's 2026 formal assembly of the Birch–Swinnerton-Dyer formula over global function fields from finiteness of one primary part of the Tate–Shafarevich group. This is supported by the README Summary and OAI26lib, `CrystalTrace.functionBSD` and its use in the assembly, with height-one background in Stix (2012).

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the published-mathematics, personal-mathematics and importance tests for OAI26lib. Its degree and trace framework was read in that collection. The field is arithmetic geometry; the lowest layer uses pinned matrix, polynomial and Witt-vector APIs. The height-one background is Stix12 and Dem72.

`metadata.toml` correctly has `topic = "math.AG"` and `core = true`. All cited works are manifested. No private machine path, unsupported algorithmic task, source-derived layer heading or source-passage reproduction was found in the reviewed package files.

Filed text: 17 sections compared; departures: none.

## Filed text

The specification is the filed text of board issue 45405. The table groups its introductory scope/status paragraphs together and its notation/crystal paragraphs together, followed by each mathematical clause. The Summary also carries the filed global-function-field BSD end goal and the route through FunctionFieldLeadingTermsPartIII and PartIV; it does not replace that goal by its nearest consumer.

| filed section | place in this package | result |
|---|---|---|
| Scope and statuses | Summary, Conventions (Statuses), Provenance | reworded; T1/T2 and the distinction between closed source terms and an outline are retained |
| Owned elsewhere | Conventions and Exact supplier contracts | cited: same owners, with their actual section numbers; TransferToTheTorus is correctly labelled planned and the needed sum is explicit |
| Notation and the crystal | Conventions | reworded; models, both coordinate blocks, points and all four comparison laws retained |
| §1(a) | §1.1(a), with general companion §0.3 | cited: `Matrix.pow_finrank_residueKer_dvd_det`; scalar-divisibility statement retained; characteristic `p` made explicit as a consequence |
| §1(b) | §1.1(b), addition R07.1.45, new Lean theorem | same equality and generality in the README; finite-field source inequality distinguished; abelian-variety Lean case added |
| §1(c) | §1.1(c) | reworded; perfect field, exponent-one kernel and vector-part dimension retained |
| §1(d) | §1.1(d) | reworded; small-factor alternatives and (Isog) retained |
| §1(e) | §1.1(e) | reworded; finite-field statement retained beside the extension in (f), not demoted to a Check |
| Addition (1) | addition A6.44 | moved: one-sided recognition in the named supplier, with the same inequality and tests |
| Addition (2) | addition R07.1.45 | moved: finite height-one group structure in the named supplier, with order and tangent dimension |
| §2(a) | §2.2(a) | cited: `Matrix.det_aeval_eq_resultant`; natural-degree convention retained |
| §2(b) | §2.2(b) | reworded; filed trace statement retained beside the polynomial extension in (f) |
| Recovery lemma | §0.4 | moved; non-domain form, arbitrary endomorphism/map, integral resultant tests and conclusion retained |
| §2(c) | §2.2(c) | reworded; same Verschiebung condition, six inputs and Witt-field trace conclusion |
| §2(d) | §2.2(d) | reworded; product order, realisation and fixed characteristic polynomial retained; conjugation law added |
| §2(e) | §2.2(e) | reworded; scalar `p^d`, indexing by nonzero field elements, six-input status, source class and closed assembly term retained |
| Comparison with known results and manuscript | final comparison paragraphs of §2.2 and Provenance | reworded; comparisons remain comparisons, without importing manuscript conclusions as proofs of the crystal identity |

The changed citation numbers follow the same owners: for example AbelianDualityAndLifting's filed §3 is now §2.3, the base crystal roadmap's filed §3 is §2.3 and §4 is §3.4, and Part IV's filed §4 is §3.4. None has been re-pointed to a different roadmap covering similar subject matter. No filed result was weakened, dropped, replaced by a stronger result alone, or assigned a weaker status.

## Beyond the filed text

The package adds the arbitrary-maximal-ideal determinant theorem (§0.3), the arbitrary-field degree extension (§1.1(f)), full characteristic-polynomial conclusions (§2.2(f),(g)), the twisted-conjugation law in §2.2(d), additional numerical and boundary Checks, explicit source comparisons, and the three native-carrier Lean statements. The repair adds the abelian-variety height-one signature and its library contracts. These additions were included in the computations and ownership/source comparisons above.

## Not verifiable

- The six family suppliers were readable as board designs, not at separately supplied package pull-request heads: CrystalsAndSyntomicWindows, its Parts III and IV, AbelianDualityAndLifting, its Part II, and NeronModelsAndHeightsPartII. No head for these packages was supplied. Their design statements and exact clauses were read; no claim is made about unavailable later revisions.
- TransferToTheTorus has a filed target but no readable design supplying §1(c). Its eventual definition cannot be compared; this package defines the finite sum it needs and takes no prerequisite from it.
- Dem72, Chapter II, §5 is paywalled and already settled as uncertified. Its contents and arrangement were not inspected, and no new request for that text was made.
- OAI26lib was inspected as source text, including the named closed assembly term. Its build and the correctness of the entire external formal development were not independently reproduced.
- Automatic checks set aside as false positives: the citation resolver's eight leads, namely the six readable family designs and the two written supplier additions A6.44 and R07.1.45. Their mathematical content and location are resolved in the supplier table; no missing library name was excused.

## Source issues

- none

## For the human reviewers

- **Licence.** Stix12 is author-hosted course notes; its reuse licence was not established. The package restates Proposition 48 in its own words and uses an invariant-derivation proof. Dem72 remains unavailable.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6752b5f0f80613325dd98708a4d170e8ad32152f", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
