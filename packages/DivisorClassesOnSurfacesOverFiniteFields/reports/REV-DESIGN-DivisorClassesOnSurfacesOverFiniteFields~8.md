<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7938541664 -->
Review (codex) of 9d31013

Verdict: needs_changes

**Source independence:** 23 selected passage comparisons across 8 source keys, with no copied nonmathematical passage established; further Morrow and Milne erratum checks are recorded below. Largest share OAI26TCD, 26 of 107 source-key occurrences before References, counting repeated citations. Contents compared with OAI26TCD: independently organized, with the joint-to-assembly order forced by dependencies. The MIL88 display limitation is recorded below.

**Research link:** Morrow's variational divisor theorem, Milne's Brauer and Artin–Tate results, and Geisser–Suzuki's function-field BSD formula connect the design to divisor Tate and arithmetic geometry. OAI26TCD Proposition 13.2 and Corollary 14.1 explicitly connect its surface argument to the two headlines; these connections were read in the sources.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The read comparator files carry both headlines. The field is arithmetic geometry; Milne, Morrow and Geisser–Suzuki supply the research context. Native schemes, sheaf cohomology, abelian varieties and linear algebra provide the lowest interfaces. No scope exception beyond that decision is claimed.

1. **F01** (P2) The reduction in §3.2 requires a proper compactification, not a smooth compactification of the original variety.

   The route currently asks an implementer for an unprovided smooth compactification in arbitrary dimension before using the alteration theorem. In `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, lines 496–500, its input is “an alteration of a smooth compactification by a smooth projective variety”, attributed to SchemeAndStackFoundations §4.19. That supplier, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 8813–8827, gives a regular projective compactification of the alteration's source; it does not make the original compactification smooth. KAH23, Théorème 1, printed p. 7, proof (lines 228–235), instead starts with a proper compactification, alters it, and restricts to a dense open on which the alteration is finite flat.

   Replace “smooth compactification” by “proper compactification”, and record the finite-flat descent over that dense open before extending back to the original smooth variety. This is precisely the route at the cited locator: KAH23 Proposition 2(b), Lemma 3, then Proposition 2(a). It requires no new resolution assumption. Its norm step has the required normalization: on a finite flat cover of degree 2, trace after pullback is multiplication by 2, which is invertible on rational cohomology even when the coefficient prime is 2. Keep the theorem's generality and its existing supplier; change the route, not the statement.

2. **F02** (P2) The integral divisor assertion for smooth proper varieties in the filed text is not carried.

   A consumer cannot recover the integral assertion for a smooth proper variety that is not assumed projective. Filed §14(a), board issue 40539, asks for the divisor statement for smooth proper varieties and its integral form over finite fields. The rational part is carried by §3.2(b), but `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, §3.3(b), lines 521–522, says only “every smooth projective `X`”. The predicates of §1.2 and the corresponding statement in `packages/DivisorClassesOnSurfacesOverFiniteFields/design/plan.json`, target 3.3, have the same restriction. The cited owner does not supply the omitted case: `TauCetiRoadmap/MotivesAndAlgebraicCycles/README.md`, §7.2, lines 1449–1464, has smooth projective varieties as its domain. OAI26TCD, Corollary 14.1, printed p. 74 (lines 3679–3687), explicitly retains smooth proper varieties for the integral divisor assertion; its Kummer descent argument is on p. 75 (lines 3730–3736). No recorded correction of this filed clause was found.

   Carry the smooth proper integral assertion explicitly, beside or as a clearly stated extension of the existing projective target, and synchronize target 3.3 in the plan. State its Kummer map and give its descent route, using the rational result of §3.2(b); do not infer it from the projective-only signature of §1.2. Retain projectivity for the separate hard-Lefschetz and one-cycle assertions. This is a fidelity finding about the domain of a quantifier, not a claim that the existing projective theorem is false.

**Summary.** The previous finding about the atlas definitions is repaired, including the direction of the transition units. Two findings remain: the reduction in §3.2 assumes a smooth compactification that its supplier does not provide, and the integral assertion for smooth proper varieties in the filed text is restricted to projective varieties. There is one small correction concerning competing supplier section numbers and no format notes.

## C01 — The proposed universe-comparison section number is also used by three different supplier additions.

The intended comparison is identified by its title in §10.2 and is specified in the supplier contract, so these are numbering collisions rather than missing mathematical contracts. The proposed SchemeAndStackFoundations §2.26 at `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, line 1931, collides with three different additions in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`: the adic Kummer sequence in pull request 7673, line 6696; integral direct images in pull request 7685, line 6854; and the two-lattice sequence in pull request 7710, line 6814. I opened all three sections. None is the universe comparison. The second to merge renumbers its addition and its citations; these other §2.26 sections must not be substituted as suppliers of the comparison.

## Verified sound

This is a design review of the README, plan and source manifest. The repaired passages were reread against the statement files, the 15 seeded sections were examined, and all 14 numbered sections of the filed text were compared. The two findings above are local repairs; neither calls for a new roadmap or a replacement of its organization. Mathematical tests below are checks of statements and conventions, not claims to have reconstructed the manuscript's proofs.

The previous finding was checked first:

| Previous finding | Repaired passage | Disposition |
| --- | --- | --- |
| Round 7 F01, also called R01 in its table: the atlas definitions were absent | §10.1, lines 1357–1366: “an open `U_i` containing `i`”; “frame on `U_j` divided by the frame on `U_i`”; “`g_ij·g_jk = g_ik`”; “`g_ij = u_j/u_i`”; ratio charts `U_i^L ∩ U_i^M`; inverse-image chart `f⁻¹(U_(f(i)))` | Repaired. These give the charts, units, cocycle, coboundary, ratio and inverse image of filed §1(b). |
| Consequential convention checks in the repair | §10.1, lines 1399–1403, specifies `λ_j − λ_i = g_ij`; §10.2, lines 1441–1447, specifies `e_j = g_ij·e_i`; §10.4, lines 1503–1507, uses `ord_v(a·g_(vη))` | Repaired consistently. OAI26CC, `Atlas`, `Line`, `Coboundary`, `ratio`, `inverseImage`, and `Extension.diff` give these directions. Targets 10.1, 10.2 and 10.4 in the plan agree. |
| Additional restoration made by the repair | §10.1, lines 1366–1371, defines projectivity by a finite-variable projective space over the base | Carries filed §1(a). `I = ∅` permits precisely the empty closed subscheme; it does not make a nonempty affine line projective. |

The repaired pattern was checked elsewhere: package pullbacks are fixed by their finite-level projections, the Kummer coefficient maps by pullback of units, and the branch-frame convention of §8.2 is explicitly `e₂⁻¹e₁`. The latter concerns a different bundle and is not an inverse convention for the atlas of §10.1. The earlier pure-dimension repair remains present in the Summary and §3.4. The earlier design-stage disposition of the two supplier additions is not re-raised: their full proposed statements remain in the supplier contracts and plan.

The source sample has the following evidence. A supplier-only statement is checked against that supplier rather than assigned an invented external locator.

| Sampled section | Text opened and comparison |
| --- | --- |
| 1.1 | EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4–F.4.6 provide the Kummer boundary, finite levels, derived limit, finiteness and continuous action. The finite inverse systems eliminate `lim¹`; OAI26CC's degree-two package has the stated plain inverse limit. |
| 1.2 | MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 and CTS09 §2, printed p. 5 (lines 203–208), support the rational/integral bridge for the stated projective domain. Torsion has not been discarded. |
| 1.3 | MotivesAndAlgebraicCycles §7.2 supplies finite-extension descent. The induced-module description and projection to one geometric component prove the constant-field assertion integrally without division by the number of components. |
| 2.2 | MIL86 Lemma 9.1, p. 349, with MIL88 §8, p. 100; OAI26TCD Lemma 13.1, p. 62. MIL75 Theorem 4.1, p. 525, explicitly excludes characteristic 2, as the README says; it is not used alone for the all-characteristic assertion. GAB83 remains waived. |
| 2.3 | TAT66 §4, Conjecture (C), p. 426; MIL75 Theorem 6.1, p. 528; MIL88 Proposition 6.4 and Remarks 6.5, 6.7, pp. 94–95. The read text confirms the semisimplicity hypothesis, correction and surface exponent. The displayed MIL88 formula is not fully recoverable from its extraction; see Not verifiable. |
| 3.2 | AMB18 Corollaries 1.2.2–1.2.3 and KAH23 Théorème 1, Proposition 3, arXiv v3. The theorem's rational generality is supported. KAH23's actual compactification step gives R01. |
| 4.2 | OAI26TCD Proposition 13.2, proof, p. 63, compares the henselian and completed local condition. Mathlib's definition is the intersection of restriction kernels with the original discrete coefficient module. The README separately states the comparison with `A(K_v^s)`. |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15 (lines 779–802): finite placement with at least two points, nonnegative spectral point, positive scale and binary-wire distance. The README retains these as a named input. |
| 7.2 | OAI26TCD Definitions 2.5–2.6, p. 9 (lines 408–425): workspace and coefficients independent of the symbol array, common row charge, and charged meaning outside the subgroup, not merely nonzero. |
| 7.3 | OAI26TCD Theorem 2.7, p. 9 (lines 426–431): fixed positive row count, prime-power `s ≍ t²`, bounded subgroup, uniform positive gap, and the unbounded-subsequence quantifier agree. The planar hypothesis and named-input status remain explicit. |
| 8.1 | OAI26TCD Definitions 3.2–3.4, p. 19 (lines 973–997): band, pointing, relative class and charge; tensor product adds charges and band pullback multiplies them. AlgebraicModuliForArithmeticGeometry §§4.1–4.3 supplies the general gerbe theory. |
| 8.4 | OAI26TCD Lemma 3.1, p. 18, Theorem 3.11, p. 21, and §3.5.1, p. 22: arbitrarily large odd prime, geometry fixed over one finite field, polynomial thickness, common rank, charge `a/P`, memory `P²·rank`, and simultaneous approximation match. |
| 8.5 | OAI26TCD Theorem 5.1, p. 25 (lines 1315–1325): constants independent of `P`, thickness `d ≥ qAR`, error `Cs/R`, and workspace exponent `2(q+1)` match. |
| 10.4 | OAI26CC, FunctionFieldBSD.lean: `Degrees`, `AV`, `Dual`, `Model`, `NT`, `Regulator`, `LocalPolynomials`, `Continuation`, `Neron`, `VolumeData`, restrictions and formula. In particular: proper models need not be flat; the polynomial variable is divided by `q_v`; continuation is nonzero on a right half-plane; the Lie exponent is an integer difference. |
| 10.7 | OAI26lib, FunctionFieldBSD/LFunctions/KatoTrihan.lean (`KatoTrihan`) and TateShafarevich/Spec.lean (`MinSha`), plus StatementComparison/BirchSwinnertonDyer.lean, lines 25–100. The internal classes use internal carriers; the comparison uses `LocalSetup`, `ProperHeights` and `TheoremA`. The README expressly says that (a) and (b) are transcriptions, not declarations with those exact signatures. KT03 remains uncertified; no claim of a new build is made. |

Adversarial computations include the sampled targets, the headlines, every repaired definition and both findings. In the table, `#0 = 1` refers to the cardinality of the trivial group, never zero.

| Statement | Instances tried | Values computed on the two sides | Result; change |
| --- | --- | --- | --- |
| 1.1, twist and Kummer class | `ℙ¹/𝔽₂`, `ℓ=3`; a finite set of geometric points | Twisted Frobenius on `ℤ₃` is `1`, trace of `cl O(1)` is `1`; untwisted Frobenius is `2`, whose fixed submodule is `0`. Points have `H²=0`. | Correct twist; no change. |
| 1.2, both coefficient predicates | `ℙ²`; Enriques surface in odd characteristic at `ℓ=2`; two points | `span cl = ℤ_ℓ = HZ^F`, rationally `ℚ_ℓ = HQ^F`; Enriques canonical class has order `2` on both integral sides and becomes `0` rationally; points give `0=0`. | Both directions and the torsion clause retained. |
| 1.3, constants and norm | `ℙ¹/𝔽_(q²)` viewed over `𝔽_q`; degree-two extension | `F(x,y)=(y,x)`, fixed pairs `(a,a)` project to `a`; `cl O(1)=(1,1)` projects to `1`. Norm after pullback is `2`, undone by `1/2` only rationally. | No unjustified integral division. |
| 1.4, degree rather than point | Closed divisors of degrees 2 and 3 | Degree of their difference is `3−2=1`, whose trace is `1`; no degree-one effective point follows. | Correct input from FunctionFieldArithmetic §0.2. |
| 2.1, pole and semisimplicity | `ℙ²`, `ℙ¹×ℙ¹`; a bare Jordan block | `P₂=(1−qT)` or `(1−qT)²`, pole orders and Picard ranks `1=1`, `2=2`. `[[1,1],[0,1]]` has fixed dimension `1` but root multiplicity `2`. | The semisimplicity step is essential; characteristic polynomial alone is insufficient. |
| 2.2, whole Brauer group | `Spec 𝔽_q`, `ℙ²`; `E×E′` with distinct traces | First two groups are trivial, cardinality `1`; product formula gives finite cardinality `(a−b)²`, including all primary parts. | No prime-to-`p` substitution. |
| 2.3, Artin–Tate exponent and sign | `ℙ²`; nonisogenous elliptic factors | `ℙ²`: left `1`, right `1/(q⁰·1)=1`. Product: determinant `−1`, absolute determinant `1`, `α=1`; both sides `(a−b)²/q`. Moving `q^α` upstairs would give Brauer cardinality `(a−b)²/q²`. | Correct denominator and absolute discriminant. |
| 2.4, trace on components | Two geometric points, logarithmic degree zero | Trace `(a,b)↦a+b`; pairing matrix `diag(1,1)` has determinant `1`. A trace to one component would have rank `1`. | Component sum matters. |
| 3.1 and 3.4, restriction and pure dimension | `ℙ³` cut by a smooth quadric; `ℙ² ⊔ ℙ¹` | Restriction sends the hyperplane generator to `(1,1)` in rank `2`. For `e=2`, exponent `e−2=0`; for a mixed-dimensional scheme a single top-dimensional exponent does not describe each component. | Earlier pure-dimension repair retained. |
| 3.2, alteration descent | `t=u²` over odd characteristic, and the compactification step | On divisor classes/pullback followed by norm the scalar is `2`; over `ℚ₂`, `(1/2)·2=1`. KAH23 requires properness of the target compactification, while the cited supplier makes the source regular. | Rational descent works; R01 corrects the unsupported smooth-target requirement. |
| 3.3, roots of unity and integral domain | Nonsplit quadric | `F=[[0,1],[1,0]]`, `F²=I`; fixed space is `ℚ_ℓ(1,1)`, the `−1` eigenspace is `ℚ_ℓ(1,−1)`. Over the quadratic extension both are fixed. | Root-of-unity clause is stronger than the eigenvalue-one clause. R02 concerns the separate missing proper integral domain. |
| 3.5, exceptional components | Pencil of conics with four distinct base points | Blow-up Picard rank `1+4=5`; four exceptional classes cannot all be one class. On a smooth conic, each exceptional point has degree `1`, whereas `O(Y)|Y` has degree `4`, requiring coefficient `1/4`. | The roadmap's componentwise correction is retained. |
| 4.2, local conditions | Zero abelian variety; constant elliptic curve over `𝔽_q(t)` | `H¹(K,0)=0`, so the restriction kernel is `0`; constant elliptic case gives `Br(E×ℙ¹)=0`, hence `#Ш=1`. | All places and the trivial-group cardinality are correct. |
| 4.3–4.5 and 5.4, BSD normalization | Constant elliptic curve over `ℙ¹`, `q=2`, trace `1`; zero variety | `N=2+1−1=2`, rank `0`, regulator `1`, `χ=1`, `∏c_v=1`; `L(1)=q/N²=1/2`, right side `1·1·2/(2·2)=1/2`. Zero variety gives `L=1`, order `0`, formula `1`. | Correct logarithmic normalization and Lie-factor sign. |
| 5.1–5.2 and proposed E.8 | Constant pointed elliptic curve; `g=1`; product abelian surface | `Br(E×ℙ¹)=Ш(E/𝔽_q(t))=0`; for `g=1`, the immersion is biduality, dimension `1→1`. For the very ample curve on a surface, `Γ²≥10`, so genus `1+Γ²/2≥6>2`. | The immersion is not asserted to be an isogeny in higher dimension. |
| 5.3, volume | Constant elliptic curve above, good open `𝔸¹`; rescaled differential | Invariant differential gives volume `2`; multiplication by the coordinate introduces a zero and gives `4` for the unchanged open. | The requirement that the chosen differential generate on the good open excludes the wrong value. |
| 6.1, finite planar spectrum | Two points at distance `d>0`; flattening at one of three points | Binary wire rank `2`, so `a log₂2=a=d`. Three wire ranks can be `2,2,1`, giving `a,a,0`; this flattening cannot give three positive distances. | Spectral-point axioms alone do not assert the planar input. |
| 6.2–6.3, prices | Unit square; coincident endpoints; zero candidate price | Half-perimeter `V₁=2`; side wire spectral value `2^(1/2)`, diagonal value `2^(√2/2)`. Coincident wire distance `0`; a distinct unit-distance wire needs price `1`, not `0`. | Scale and wire laws exclude the zero candidate. |
| 7.1, joint rank error | Projections of ranks 5 and 6 in dimension 16; round each to rank 8 | Direct-sum difference rank `3+2=5` in dimension `32`, fraction `5/32`; tensor rank fraction `(5·6)/(16·16)=30/256`. | Joint errors use a common identification, not separately chosen bases. |
| 7.2, zero and charged inputs | `n=27`, `H={0,9,18}`; two rows of signs `+1,−1` | There are `27−3=24` charged symbols. `ξ=9` is neither zero nor charged. Rows `(1,0)` and `(−1,0)` have sums `1,−1`, hence one common charge. | Correct three-way distinction. |
| 7.3, quantifiers | Constant identity test, with `δ=1/4`, `t=2` | Its rank fraction is `1`; zero threshold `1−2⁻¹⁰=1023/1024` is met, charged upper bound `3/4` fails. With no charged inputs the contradiction would vanish, but bounded `#H_t` and `ℓ^t→∞` exclude that eventually. | Positive rows, bounded subgroup and fixed gap retained; this does not prove J6. |
| 8.1, charge | `μ₅`, charges 2 and 4; band power 2 | Tensor charge `2+4=1 mod 5`; pullback of charge 2 becomes `4`. A zero charge remains `0`. | Correct addition and pullback direction. |
| 8.2, corner and transition | `d=2`, `I+xE₂₁+xyE₁₂` | Basis of the corner ring is `1,x,y,xy`; coefficient tuple is `I,E₂₁,0,E₁₂`. The `xy` term survives because only `x²,y²` vanish. | No replacement by the reduced cross. |
| 8.3–8.4, roots and Frobenius | Square root of `O(1)`; `n=5`, `P=4`, charge 1, source rank 2 | Numerical class `1/2=2/4`; `P⁻¹=4 mod 5`, pushforward charge `4`, pullback charge `4·4=1`; memory dimension `4²·2=32`. | Correct inverse charge and surface degree `P²`. |
| 8.4, kernel bound | `n=25`, Brauer class of order 5 | Kernel has `25/5=5` elements; for `c=1/5`, bound `1/c=5` is sharp. | Correct order-to-kernel conversion. |
| 8.5 and 9.1, final parameter choice | `q=4`, `A=C=1`, `t=16` | `d=t¹⁴=2⁵⁶`, `R=t¹³=2⁵²` is a power of 4, `s=t²=2⁸`; `qAR=2⁵⁴≤2⁵⁶`, `Cs/R=2⁻⁴⁴≤t⁻¹⁰=2⁻⁴⁰`; workspace bound has exponent `10`. Generally `log dim W=O(log t)` against `st≍t³`. | Eventual thresholds suffice; `t=1`, where `s=1` is not a prime power, is not used. |
| 10.1, atlas algebra | Frames rescaled by units; ratio of a line with itself | `g_ij g_jk=(e_j/e_i)(e_k/e_j)=e_k/e_i`; ratio units `g_ij/g_ij=1`; coboundary units `u_j/u_i` telescope to `u_k/u_i`. | The restored definitions determine the intended line class. |
| 10.1, projectivity | `ℙ¹_k`, `𝔸¹_k`, empty scheme | `ℙ¹→ℙ¹` is a closed immersion; `𝔸¹` is not proper and cannot be closed in projective space; `Proj ℤ` with no positive-degree variables is empty. | Positive and negative controls pass. |
| 10.1–10.2, Kummer pinning | Identity map; primitive `ℓ²` root `ζ`; zero transitions | `pullZ(id)(1)=1`, whereas the zero map gives `0`; coefficient map sends `ζ` to `ζ`, not `1`; transition sends `ζ` to nontrivial `ζ^ℓ`. A tower of zero transitions has limit `0`. | The package laws exclude all three wrong candidates. |
| 10.4, degree direction | `O(1)` on `ℙ¹`, `a=1`, then `a=t` | For `a=1`, orders are `1` at infinity and `0` elsewhere. For `a=t`, they are `1` at zero and `0` at infinity. Both sums are `log q`; reversed transition units give `−log q`. | Repair is consistent with rational-section independence. |
| 10.3, divisor headline | Empty scheme, points, `ℙ¹` | Ranges and fixed modules respectively `0=0`, `0=0`, `ℤ_ℓ=ℤ_ℓ` and `ℚ_ℓ=ℚ_ℓ`. The `n=0` coefficient is `μ₁=0`. | Packages introduce no spurious empty or degree-zero case. |
| 10.4–10.5, total functions | Zero abelian variety; numerator zero; infinite hypothetical Ш | Zero variety: determinant `1`, `d₀=d₁=0`, `χ=0`, cardinalities and product `1`, order `0`. Numerator zero gives `L=0` versus Euler product `1`, and is excluded. Infinite Ш would give `Nat.card=0`, formula `0`, excluded by finiteness and `c≠0`. | Junk values are not used as positive conclusions. |
| 10.6, resolution input | Smooth integral scheme, unit ideal, no boundary | Blow-up of `O_X` is `X`; support and exceptional locus are empty; empty parameter product is `1`, a nonzerodivisor. | This boundary test does not assert resolution in higher dimension. |
| 10.7–10.8, formal BSD assembly | Zero abelian variety; one finite primary part | Zero group has cardinality `1` at every primary part; choose any prime different from `p`. Applying (a) after (b) gives formula `1`, rank and order `0`, and does not change `P`, `T` or the previously chosen restrictions. | Quantifier order and placement of volume data are preserved. |

The changed sections' external supplier citations, and the citations material to R01, were resolved as follows. The proposed additions are identified as proposals, not declarations already on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, main, line 1832 | yes for the standard finite-type Kummer comparison used in the headlines | General package construction is also a target here; the supplier's qcqs result alone is not a construction on all schemes. |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, main | yes | Pullback on sites, its adjunction and cohomological pullback. |
| 10.2 | SchemeAndStackFoundations Layer 2, universe-invariance section / proposed §2.26 | full unit in this design, lines 1931–1948 | yes, as a planned addition | Exactness and acyclicity route is stated; C01 concerns its number. |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, main, lines 156–176 | yes | Full mapping property for every smooth test scheme. |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main, lines 663–686 | yes | Galois action on geometric components and the finite étale component group. |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, main, lines 1449–1464 | yes | Projective rational Tate predicate and finite-extension API. |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, main, lines 8813–8827 | not for the smooth compactification of the target currently named | R01; the alteration itself is supplied. |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | Topological invariance under universal homeomorphisms. |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, main | yes | Purity with supports for the stratification argument. |
| 3.2 | DeligneWeightsAndPurity §7.12 | yes, main, lines 1857–1863 | yes | Smooth `H¹` has weights at least one. |
| 3.2 | DeligneWeightsAndPurity §8.3 | yes, main, lines 2021–2025 | yes | Generic mixedness after spreading out. |
| 3.2 | DeligneWeightsAndPurity §9.6 | yes, main, lines 2649–2657 | yes | Rational hard Lefschetz; the Leray application is also located in KAH23's proof. |

For the remaining supplier uses, the objects read were the Kummer and adic comparisons in EtaleCohomologyFoundations; Picard, Chow, norms, Brauer, flat cohomology and alterations in SchemeAndStackFoundations; factoriality in PurityForFlatCohomology §7.4; Weil factors in WeilConjectures §§1.4, 3.2; the pencil and least-common-multiple inputs in LefschetzPencilsAndVanishingCycles §§3.4, 3.5, 5.11; crystalline comparison inputs; Lang's theorem in ReductiveGroupsPartII §RG2.3.7; numerical torsion in AlgebraicModuliForArithmeticGeometryPartII §2.12; local factors in ArithmeticGaloisRepresentations §6.3, lines 4233–4241; Lang–Néron and heights in HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.0a, 1.10, 1.11; images and complements in AbelianSchemesAndArithmeticModuli §§A6.3, A6.5; surface resolution in AdicCoefficientsAndComparisonsPartII §0.11; and divisor degree one in FunctionFieldArithmetic §0.2. The latter asserts a divisor, not a rational point. The regular projective surface model in §5.1 uses dimension-two resolution, not the all-dimensional input (R).

The two proposed supplier units were read as part of this design. The universe comparison uses SchemeAndStackFoundations §§2.1, 2.2, 2.5 and Ext universality; it is not claimed to follow from a bare type lift alone. The Jacobian immersion uses JacobianChallenge §§D.8, E.1–E.4 and SchemeAndStackFoundations §§2.6, 2.20, 4.13. Its tangent-space condition excludes the otherwise inadequate argument from injectivity on geometric points alone. The design-stage delivery of these units remains as settled in the previous rounds.

Pinned declarations opened, with paths relative to the respective library roots:

| Declaration | File and line | What was checked |
| --- | --- | --- |
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`, 60 | Ext from the constant sheaf `ULift ℤ`; universe arguments do not themselves supply a comparison theorem. |
| `AlgebraicGeometry.Scheme.smallEtaleTopology` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean`, 51 | Topology on the category of étale schemes over the given scheme. |
| `AlgebraicGeometry.Proj` | `Mathlib/AlgebraicGeometry/ProjectiveSpectrum/Scheme.lean`, 864 | A genuine scheme of a graded ring. |
| `AlgebraicGeometry.IsClosedImmersion` | `Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean`, 42 | Closed embedding and surjective stalk maps, not just injectivity on points. |
| `ContinuousCohomology.tateShafarevich` | `Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`, 72 | Intersection of restriction kernels for an arbitrary family of fields and a fixed coefficient module. |
| `AlgebraicGeometry.Scheme.ord` | `Mathlib/AlgebraicGeometry/OrderOfVanishing/Basic.lean`, 55 | Junk value zero at the zero function or outside coheight one; §10.4 uses a nonzero rational section at a place of a good base. |
| `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` | `Mathlib/LinearAlgebra/Dual/Lemmas.lean`, 443 | Double annihilator membership over a field, with no number-field hypothesis. |
| `TauCeti.AlgebraicGeometry.LineBundleClass` | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean`, 50 | Skeleton of invertible sheaves. |
| `TauCeti.AlgebraicGeometry.AbelianVariety` | `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`, 78 | Proper geometrically integral group scheme; matches the package's carrier. |

Ownership was searched by objects in the pinned libraries and through the roadmap search/show tools, including the supplied open heads. Native line-bundle classes, abelian varieties, Sha kernels and tensor carriers are cited rather than declared afresh as native constructions. The existing elliptic BSD statements over `ℚ` do not supply the all-abelian-varieties global-function-field statement. No second copy of this roadmap on main was found. The board package index was read before making that check. No dropped supplier id or conflicting revision of this roadmap was reported, and the inspected overlaps were the three different §2.26 additions discussed in C01.

Overlap check: read TwistedBundlesAndHermitianPencils (7673), PlanarPricesInPositiveCharacteristic (7654), RankTestsAndBlockApproximation (7661), ArithmeticTensorPricesPartII (6991), SpectralPointsOfPlacedTensors (6836), ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles and MordellLawrenceVenkateshPartII; geometric prices belong to ArithmeticTensorPrices, dual-test prices to its Part II, placed tensors to SpectralPointsOfPlacedTensors, the proof of the planar input to PlanarPricesInPositiveCharacteristic, pencils to LefschetzPencilsAndVanishingCycles, and the distinct twisted-bundle/strong-Brauer route to TwistedBundlesAndHermitianPencils. This design retains named joint inputs and their conditional assembly; RankTestsAndBlockApproximation expressly excludes the manuscript's exact rank-test theorem. No shared owned target was found with MordellLawrenceVenkateshPartII; the results/headings closest list was empty.

The dependency check completed with this output:

```text
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 284 edges, 0 problem(s)
```

The section check completed with this output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against d18a0dbb13ca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The four Summary headlines are the divisor/one-cycle consequence of SurfaceTate, the one-surface Brauer/pole/Artin–Tate consequence, function-field BSD conditional on SurfaceTate, and SurfaceTate conditional on the planar input and J6–J8. Layer 10 adds the two package formulations and the separately conditional formal BSD route. There is no `Suggested.lean` at this design stage, so no declaration is being accepted as an elaborated headline or as having passed a one-tactic padding probe. Elaboration: **not available (this lane does not elaborate)**. No `sorry`-defined data, Lean import defect or `set_option` was introduced by the reviewed design. Backticked comparator theorem names are source locators, not claims of declarations at the Tau Ceti pin.

Downstream use: the surface package headline, 6 clauses: finite field and smooth projective dimension at most two → §§1.2–1.4, 10.1; standard Picard/Kummer packages → §10.2 and the proposed universe comparison; cycle maps → §§1.1, 10.1; geometric-Frobenius invariants → §§1.1–1.2; rational surjectivity given the planar input and J6–J8 → §9.1; integral surjectivity on this projective domain → §1.2 and MotivesAndAlgebraicCycles §7.2, assembled in §10.3.

Downstream use: the one-surface Artin–Tate consequence, 5 clauses: smooth projective geometrically connected surface and one coefficient prime → §2.3; Picard rank and pole → §2.1 and WeilConjectures §§1.4, 3.2; finite whole Brauer group → §§2.2, 2.4; integral discriminant and torsion → §2.3, SchemeAndStackFoundations §5.10 and AlgebraicModuliForArithmeticGeometryPartII §2.12; exponent and leading term → §2.3 with MIL88 Remarks 6.5, 6.7.

Downstream use: function-field BSD, 9 clauses: base and all places → Conventions and §10.4; abelian variety and dual → §4.1, JacobianChallenge §§E.3–E.4; finite Sha → §§4.2, 5.1–5.2; finite generation and torsion → §4.4, HeightsRationalPointsAndObstructions §1.10; canonical pairing and regulator → §4.4; Néron model → NeronModelsAndSemistableAbelianVarieties §1.9; all local factors and continuation → §4.3; Lie/Tamagawa volume → §4.5 and §5.3; rank/order and nonzero leading coefficient → §§5.3–5.4, transported by §§10.4–10.5. The alternative formal route keeps `(P_L)`, (R) and §10.7(a),(b) as inputs in §10.8.

The wording comparisons included the sampled source-backed claims and, separately, projectivity, atlas transitions, Kummer extensions, proper-model heights, continuation, volume data and the parameter-choice proof. Shared formulas, fixed hypotheses and short mathematical definitions were distinguished from expressive prose. No copied nonmathematical passage was established. OAI26TCD's contents, lines 324–341, starts with rank tests, transitions and estimates, followed by geometry and then consequences. This roadmap starts with the classical consequences, places the conditional inputs later, and separates the package comparisons. The order shared by §§7.3, 8.4, 8.5 and 9.1 is forced by their stated needs; it is not a free imitation of the source's contents. No source figure, exercise list or numerical table is reproduced.

Source independence: 23 selected passage comparisons across 8 source keys, with no copied nonmathematical passage established; further Morrow and Milne erratum checks are recorded below. Largest share OAI26TCD, 26 of 107 source-key occurrences before References, counting repeated citations. Contents compared with OAI26TCD: independently organized, with the joint-to-assembly order forced by dependencies. The MIL88 display limitation is recorded below.

Research link: Morrow's variational divisor theorem, Milne's Brauer and Artin–Tate results, and Geisser–Suzuki's function-field BSD formula connect the design to divisor Tate and arithmetic geometry. OAI26TCD Proposition 13.2 and Corollary 14.1 explicitly connect its surface argument to the two headlines; these connections were read in the sources.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The read comparator files carry both headlines. The field is arithmetic geometry; Milne, Morrow and Geisser–Suzuki supply the research context. Native schemes, sheaf cohomology, abelian varieties and linear algebra provide the lowest interfaces. No scope exception beyond that decision is claimed.

The filed text comparison is against board issue 40539 throughout:

| Filed section | Design location | Disposition |
| --- | --- | --- |
| 1 | 10.1 | Reworded; atlas and projectivity restored by the latest repair, including all transition directions. |
| 2 | 10.2 | Reworded; existence and package pinning retained, with the explicit proposed universe comparison. |
| 3 | 10.4 | Reworded; completions, degrees, dual families, proper models, NT, regulators, local polynomials, continuation, Néron and volume data, restrictions and formula retained. |
| 4 | 6.1–6.3 | Cited/reworded: geometric prices in ArithmeticTensorPrices §§8.5, 9.2–9.3; placed tensors and dual-test prices in SpectralPointsOfPlacedTensors §§1.1–1.3 and ArithmeticTensorPricesPartII §8.4. The three planar statements remain distinct. |
| 5 | 10.6 | Reworded; all-dimensional (R) remains a named input, and (R) implies (R₀). |
| 6 | 7.1–7.3 | Reworded; exact rank tests and exclusion remain conditional on the named planar input. |
| 7 | 8.1–8.4 | Reworded; geometry, all charges, quantifier order, bounds and the manuscript-only joint status remain. |
| 8 | 8.5 | Reworded; independence of `P`, every thickness, workspace bound and rank gap remain. |
| 9 | 9.1, 10.2 and the proposed universe-comparison unit | Moved/reworded; conditional assembly and comparison retained. |
| 10 | 1.1–1.3 | Cited/reworded: MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 supplies the cycle predicate and rational-to-integral target. |
| 11 | 10.3, with 9.1 and 6.2 | Moved/reworded; the package headline follows from SurfaceTate, and the filed sufficient inputs imply it by §§6.2, 9.1. Empty schemes and mixed component dimensions are included. |
| 12 | 10.7(a),(b) | Moved/reworded; transcriptions and their inputs retained. Added (c) is a separate classical consequence, not a weakening of the filed clauses. |
| 13 | 10.8 | Moved/reworded; the formal-route headline keeps `(P_L)`, (R) and the two joints, with existential packages and universal concluding predicates. |
| 14 | 2.1–2.3, 3.1–3.5, 5.1–5.4 | Partly carried: rational proper/general smooth assertion, pole, one-cycles, semisimplicity, Brauer, Artin–Tate and manuscript BSD route are present. The proper integral clause is NOT CARRIED at its filed generality: R02. |

Filed text: 14 sections compared; departures: R02.

## Beyond the filed text

The design adds explicit classical proofs and comparisons: all-dimensional Brauer finiteness, the logarithmic Hodge–Witt/crystalline inputs, detailed Morrow lifting repairs, the smooth open-variety reduction, native function-field objects and the classical BSD normalization, plus §10.7(c). It separates those results from the filed named inputs. The two proposed supplier units state the universe comparison and the Jacobian immersion in their suppliers' generality. These additions, including their Checks, were treated as mathematics to review, not as exemptions from source checking.

## Not verifiable

- MIL88 Proposition 6.4's displayed formula is absent from the text extraction, although its hypotheses, correction and the surface identifications in Remarks 6.5 and 6.7 are readable. The available local rendering tools did not permit a fresh visual check of that display. The formula's sign and exponent were cross-checked against the readable commentary and the computed examples; this is not full certification of the display.
- KT03 is recorded as uncertified and GAB83 as waived. Those dispositions were respected; neither was requested again or represented as read in full.
- The OpenAI formal development was read as source text, not elaborated or audited proof by proof. In particular, the input classes and comparison theorem do not certify all their instance constructions. The design states these limits itself.
- No Lean signatures, inferred binders, one-tactic proofs or package import checks can be certified in this design lane. Elaboration: not available (this lane does not elaborate).

Automatic checks set aside as false positives: the three `Comparator` theorem names are explicitly locators into OAI26CC; JacobianChallenge §E.8 is the design's fully specified proposed addition under the previously settled design-stage disposition. The three open versions of SchemeAndStackFoundations §2.26 are different additions, not alternative providers of universe invariance; C01 records their genuine numbering collision.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, printed p. 8: the source starts a pencil from an arbitrary smooth ample divisor; it should be supplied with a suitable pencil construction or a reduction to one; affects the proof.
- **Error** in MOR19 at Corollary 1.5, proof, printed p. 9: the source uses one exceptional-divisor coefficient for a possibly disconnected base locus; it should use one coefficient per component and justify their restricted classes; affects the proof.
- **Error** in MOR19 at Remark 1.6, printed p. 9: the source proposes the power `deg L` of `O(Y)` on a surface; it should use `deg L/(Y·Y)`; affects the proof. A conic in `ℙ²` gives restricted degree 4 instead of 1 for a degree-one `L`.
- **Error** in MIL86 at Lemma 6.7, printed p. 337: the source omits a unipotent-dimension contribution to the exponent; it should include that contribution and the corrected general exponent; affects a stated result; corrected in print at MIL88 §6, Lemma 6.3 and Proposition 6.4, printed p. 94.

## For the human reviewers

- none.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9d310137a65db0c0efe3c7fe788b0afce4a3ac99", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~8", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
