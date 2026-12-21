<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7911413131 -->
Review (codex) of 372bb02

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 11 of 19 distinct README locator units, counting a code file or a numbered print item once. Its module arrangement, the OAI26TCD sections and KLE05 contents were compared: the roadmap's organisation is independent and dependency-driven.

**Research link:** The Kummer, numerical-divisor and Brauer reductions connect directly to OpenAI (2026), Lemma 3.1 and its formal surface-Tate development. Kleiman (2005), §§5–6, supplies the classical Picard theory behind the numerical reduction. This connection is supported by the opened sources and the README's conditional final targets.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying the Kummer and surface-Tate interfaces here. The field is algebraic/arithmetic geometry; the opened Tate manuscript and Kleiman's Picard theory establish the research connection. Native schemes, Picard classes, numerical triviality and Tate modules provide contact with the pins. The wider statements have explicit classical supplier derivations.

1. **F01** (P2) The general multiplication theorem belongs in the active GroupSchemesOverABase supplier.

   Keeping this theorem here gives the general group-scheme library the wrong owner and leaves the required supplier addition unwritten. In `packages/TwistedBundlesAndHermitianPencils/README.md`, §0.2, lines 198–204, the text explicitly assigns the theorem to GroupSchemesOverABase Layer 4 and states it for every field and every connected commutative group scheme locally of finite type. The scope paragraph repeats that assignment at lines 972–979. Nevertheless, `packages/TwistedBundlesAndHermitianPencils/additions.json`, lines 4–9, records this roadmap itself as supplier. GroupSchemesOverABase is an active roadmap on main: its `TauCetiRoadmap/GroupSchemesOverABase/README.md` has Layer 4 at line 561, the required reduced-subgroup and identity-component inputs at §§4.5–4.6, and its last unit §4.9 at line 806, before Examples at line 853. It is neither a completed supplier nor a new supplier awaiting main. The exception permitting a local section therefore does not apply.

   Place the general statement and its route in the supplier addition for GroupSchemesOverABase §4.10, at the end of Layer 4, and update the addition record and this roadmap's citations and supplier contract. No restriction to a particular Picard scheme is appropriate: the existing generality is mathematically sound. The nonreduced test already in §0.2 confirms that the repair should preserve it: on μ_p over 𝔽_p, multiplication by p+1 is the identity, although the reduced subgroup is trivial.

2. **F02** (P2) The projective-line relative-cohomology Check needs the modulus invertible in the field.

   The first Check of §4.3 claims a false value in characteristic dividing the modulus. At `packages/TwistedBundlesAndHermitianPencils/README.md`, lines 746–748, it identifies H²(ℙ¹, ℤ/m) and H²(ℙ¹, {0,∞}; ℤ/m) with ℤ/m over an arbitrary algebraically closed field. Neither this Check nor the definition of relative cohomology imposes invertibility of m; that definition deliberately accepts arbitrary abelian sheaves.

   Take k = an algebraic closure of 𝔽₂ and m = 2. The Artin–Schreier sequence, supplied by `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.11, lines 5403–5407, together with H¹(ℙ¹,O) = H²(ℙ¹,O) = 0, gives H²(ℙ¹,ℤ/2) = 0. The two algebraically closed points have zero positive-degree cohomology, so the relative long exact sequence also gives H²(ℙ¹,{0,∞};ℤ/2) = 0. The claimed group has two elements; the actual group has one. Add “m ≥ 1 invertible in k” to this Check. With that hypothesis the projective-bundle formula of EtaleCohomologyFoundations §0.9 gives the asserted H², while the diagonal cokernel still gives H¹ = ℤ/m. The characteristic-two instance can remain as a negative control for the omitted hypothesis.

**Summary.** Changes are needed for two P2 findings: the general multiplication theorem must be placed in its active supplier, and the relative-cohomology Check needs an invertible coefficient modulus. The Lean acceptance statement elaborates, both dependency checks pass, and the sampled source comparisons support the mathematical routes, including their stated generalisations. There are no small corrections or format notes.

## Verified sound

The review covered all 19 numbered mathematical sections, their API clauses, routes, Checks and examples, the conventions and ownership text, the sole actual Lean theorem, the addition record, and all 15 seeded targets. There was no previous review and no maintainer note to adjudicate. The conditional exclusion statement is consistently a hypothesis; the package does not claim to prove it. I found no computational algorithm, route-specific prime restriction, copied source passage, sorry-defined data, `set_option`, or extraneous import in the acceptance file. `metadata.toml` correctly sets `core = true` for this algebraic-geometry roadmap.

### Source verification

The source versions used are OAI26TCD and OAI26lib at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, and KLE05 at arXiv `math/0504020v1`. The paper's printed pages were checked independently of extraction page markers. A code locator below means the named file within OAI26lib; source line numbers are extraction locators, not proposed replacements for published locators. All cited works have a manifest entry. No flagged-unverified locator or unread seeded source remains.

| Seeded target | Text opened and comparison | Result |
|---|---|---|
| 0.1 Numerically trivial bundles | KLE05 Remark 5.25, p. 51, lines 2417–2420; Theorem 6.3, pp. 52–53, lines 2498–2518; Proposition 6.12, p. 57, lines 2724–2738. These give the stated normal-projective abelian variety and projective Picard facts. The README expressly obtains the proper, possibly nonreduced case from AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.4, 2.5, rather than attributing it to the projective statements. KLE05 Remark 6.14, pp. 57–58, also discusses the proper extension. | Correct attribution and finite-component argument. |
| 0.2 Multiplication | GroupSchemesOverABase §§4.5–4.6 and the pinned open-image surjectivity theorem were opened. Reduction after algebraic closure preserves the underlying points; the differential is n times the identity; translation gives étaleness in the smooth case. This section derives its result rather than citing a nonexistent numbered source theorem. | Mathematics sound; ownership is R01. |
| 1.1 Finite Kummer | OAI26lib `KummerCohomology/Kummer.lean`, `c1_zero_iff`, lines 82–86, and the transition identities around lines 89–100; SchemeAndStackFoundations §§2.11, 2.22. The first term is Pic/n, the last is H²(𝔾_m)[n], and the integer is invertible. | Correct, including both transition directions. |
| 2.1 Curves | OAI26lib `KummerCohomology/CurveDetection.lean`, curve trace and Brauer statements, lines 25–49. The source assumes algebraic closure and the smooth projective curve conditions. SchemeAndStackFoundations §2.16 supplies the H²(𝔾_m) vanishing separately. | Correct; disconnected curves are correctly excluded from the one-dimensional trace assertion. |
| 2.2 Curve detection | The same file, `curve_detect`, lines 97–101, has the more restrictive finite-field/surface context. The README identifies that restriction at lines 998–1001 and proves its proper-scheme extension using the finite-rank numerical quotient and separating degree functionals. Those inputs were found in AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1–1.2. | The generalisation is justified, not silently attributed to the narrower source. |
| 2.3 Trace decomposition | OAI26lib `KummerCohomology/SurfaceDecomposition.lean`, lines 74–83; OAI26TCD Lemma 3.1 and display (3.1), p. 18, lines 928–965. The paper uses the Hodge index theorem; the README explicitly replaces that route with curve detection and duality. | Correct surface decomposition; higher-dimensional curve orthogonality is distinguished from divisor orthogonality. |
| 2.4 Eigen-lift | OAI26lib `KummerCohomology/SurfaceDecomposition.lean`, `surface_lift`, lines 105–110. The source uses its finite-field context and a natural-number eigenvalue. The README's extension to arbitrary scalar eigenvalues follows from its functorial isomorphism between the curve kernel and rational Brauer Tate module. | Correct extension and uniqueness. |
| 3.1 Generic point | OAI26lib `FinitelyGeneratedFields/Generic.lean`, `Generic`, lines 21–25, is a prime-to-characteristic smooth integral interface. The package accurately describes this restriction and uses PurityForFlatCohomology §§7.4, 7.9 for its noetherian regular integral statement, including all torsion primes. | Correct attribution; no unsupported extension from the formal source. |
| 4.1 Frobenius germs | OAI26lib `KummerCohomology/Strong.lean`, `motion`, line 32; its underlying `EffectivePlaces/FrobeniusGerm.lean`, finite-field structure at lines 38–40, models at line 60, chosen high Frobenius at line 90, absolute-power map at line 97, and eventual laws at lines 130, 157, 172. | The README's eventual-germ formulation correctly removes dependence on arbitrary low-index choices. |
| 4.2 Strong property | OAI26lib `KummerCohomology/Strong.lean`, `StrongTate`, lines 47–48, and detection statements at lines 61–68. | Correct sufficiently-divisible positive-index quantifier and fixed-vector condition. |
| 4.4 Curve-zero bound | OAI26lib `SurfaceTate/CurveZero.lean`, lines 27–30, and `SurfaceTate/Exclusion.lean`, `Bound`, lines 34–37. | B is chosen before the level, root datum and invariant class; the annihilator is positive and bounded by B. |
| 4.5 Exclusion | OAI26lib `SurfaceTate/Exclusion.lean`, `Exclusion`, lines 40–51. | The integral surface, birational replacement, smooth connected curve and eventual bound agree. Excl(p) adds the stated field quantifier. |
| 5.1 Bound implies strong | OAI26lib `KummerCohomology/SurfaceStrongProof.lean`, `strong_of_bound`, lines 64–119. The formal theorem uses an integral surface and integral curve. The package supplies the extra argument for disconnected surfaces and smooth Z of dimension at most one: componentwise decomposition and the weight-one H¹(Z) correction. | Correct broader route; no inference that the formal signature already has that generality. |
| 5.2 Exclusion implies strong | The same file, surface-piece argument at lines 124–146 and component assembly at lines 149–154; `KummerCohomology/SurfaceStrong.lean`, lines 22–26. | Correct dimension-at-most-two and component reduction. |
| 5.3 Divisor Tate | OAI26TCD Lemma 3.1, p. 18, especially the finite-extension norm argument at lines 935–937; MotivesAndAlgebraicCycles §7.2. | Rational descent is valid; the package keeps the bound/exclusion assumptions and does not infer a general unconditional Tate theorem. |

Further source checks covered §§1.2–1.3, 3.2 and 4.3, the source-comparison paragraph, and the Lean docstring. In particular, OAI26lib `LimExact.lean` lines 58–74 supplies limit surjectivity, strictness and the finiteness statements; `Strict.lean` lines 72–80 and `Tate.lean` lines 157–175 give the finite-generation-dependent span and saturation statements. The birational statement at `Birational.lean` lines 25–28 has the expected nonempty-open isomorphism condition. OAI26TCD Definitions 3.2–3.3, printed p. 19, and Theorem 3.11, printed p. 21, were also opened: the former concern the gerbe/pointed structures excluded here, and the latter is the geometric construction described in the scope comparison, not a proof of this package's exclusion hypothesis.

### Adversarial computations

These rows record values, including negative controls outside hypotheses. A negative control is not a defect unless the README admits it. Cohomology groups in a row are étale groups; `0` denotes the trivial group. The table covers the seeded targets, every headline, and both findings.

| Statement | Instances tried | Values computed on the two sides | Result and change |
|---|---|---|---|
| Root datum and its change | Spec ℚ, n=3; two complex points, n=3 | μ₃(ℚ) has 1 section, whereas the constant sheaf has 3. On the two points the change is (1,2), whereas scalar changes are (1,1) and (2,2). | Correct absence and nonscalar disconnected change. |
| Chern normalisation and Tate twist | ℙ¹, O(1); Spec ℝ, ℓ=2 | Trace c₁(O(1))=+1, rather than −1. Over ℝ the finite H²(μ₂ⁿ) are ℤ/2 but the lowering maps are 0, so their inverse limit is 0. | Correct sign and distinction between finite groups and their limit. |
| 0.1 Uniform divisibility | Complex Enriques surface; O(1,−1) on ℙ¹×ℙ¹ | In Pic=ℤ¹⁰⊕ℤ/2, the canonical class has torsion coordinate 1: it is not twice a class, but its square is 1. For O(m,−m), n-divisibility requires n dividing m; the diagonal degree is 0 while a ruling degree is 1. | m=2 handles the torsion example; testing one curve cannot replace numerical triviality. |
| 0.1 Zero-dimensional/empty boundary | Spec algebraically closed k; empty scheme | Pic=0, Num=0; m=1 and b=1 give a^m=b^n=1 for every admitted n. | Correct; no nonemptiness hypothesis is needed. |
| 0.2 Multiplication | 𝔾_a in characteristic p; μ_p with n=p+1; 𝔾_m over ℝ with n=2 | [p](𝔾_a)={0}, missing 1. On μ_p, t^(p+1)=t, so [p+1]=id. Over ℝ, −1 is absent from the square image although the scheme map is surjective. | Correct necessity of invertibility and algebraic closure of the point assertion; retain this generality in R01. |
| 0.2 Commutativity/connectedness controls | Constant ℤ/2, n=2; S₃, n=2 | On ℤ/2 the image is {0}, not both points. For a=(12), b=(23), a²b²=1 while (ab)² is a nonidentity 3-cycle. | Correct hypotheses; the power operation is not a group homomorphism in the nonabelian control. |
| 1.1 Kummer and transitions | Spec ℚ_p, n=2; ℙ¹, levels 3 and 9 | Pic/2=0, H²(μ₂)=Br[2]=ℤ/2, whereas Br/2=0. On ℙ¹, inclusion sends 1 mod 3 to 3 mod 9; lowering sends 1 mod 9 to 1 mod 3. | Correct torsion term and opposite transition conventions. |
| 1.2 Limit and strictness | ℙ¹, ℓ=3; Spec ℝ, ℓ=2 | For ℙ¹, M=ℤ₃ and ker(M→ℤ/3ᵐ)=3ᵐℤ₃. For ℝ, M=0 and every projection has image 0 despite finite-level ℤ/2. | Correct; projection surjectivity is not asserted. |
| 1.3 Span and saturation | Complex Enriques surface, ℓ=2 | M=ℤ₂¹⁰⊕ℤ/2, the Chern span is all M, and T₂Br=0. The torsion lies in the span; M/span=0 is torsion-free. | Correct saturation convention, not a claim that M itself is torsion-free. |
| 2.1 Curve trace | ℙ¹, O(−1); two disjoint projective lines | Degree and trace are both −1 on O(−1). On two components H² has coordinates (a,b); (1,−1) has total trace 0 but is nonzero. | Correct connected-curve hypothesis. |
| 2.2 Curve detection | ℙ¹×ℙ¹; Enriques torsion | The two ruling tests send aA+bB to b and a, so their joint kernel is 0 and ρ=2. The Enriques canonical class has nonzero integral 2-adic class but every curve degree is 0. | Correct rational assertion and failure of the integral replacement. |
| 2.3 Orthogonal decomposition | ℙ²; ℙ¹×ℙ¹ | On ℙ² the intersection matrix is (1). On ℙ¹×ℙ¹ it is ((0,1),(1,0)); (A−B)·(A+B)=0 but (A−B)·A=−1. | Nondegenerate divisor pairing; one ample class does not test all curves. |
| 2.4 Eigen-lift | Product of nonisogenous elliptic curves; ℙ² | H² has dimension 6, N dimension 2 and its orthogonal dimension 4. [2]^* acts by 4 on H² and on the corresponding Brauer quotient. For ℙ², the curve kernel and rational Brauer Tate module both have dimension 0. | Correct dimensions, eigenvalue and uniqueness. |
| 3.1 Generic-point injection | Spec ℂ[[t]]; the complex closed point of ℙ¹_ℝ | In the DVR example both Brauer groups are 0. Pullback of the constant real Brauer class to the complex point sends 1 in ℤ/2 to 0; that closed point is not flat. | Correct generic/flat restriction; arbitrary points would fail. |
| 3.2 Modification injection | Blowup of ℙ²_ℂ at a point; Spec ℂ→Spec ℝ | In the blowup example the two Brauer groups are 0. In the field-extension control, ℤ/2→0 has kernel ℤ/2; there is no nonempty-open isomorphism. | Correct birational condition. |
| 4.1 Frobenius conventions | Affine line; ℙ¹ over an algebraic closure of 𝔽₂ with ℓ=3 | F_n sends T to T^q and fixes scalars; ν_n fixes T and sends c to c^q. Their composite raises both to q. On c₁(O(1)), F_1^*=2 and ν_1^*=1, with product 2. | Correct k-linear/semilinear and twist conventions. |
| 4.1 Eventual dependence on a model | Split pair of points versus the degree-two finite-field model | At n=1 the permutations are id and the transposition; at n=2 both are id. | Correct eventual equality, not equality at every n. |
| 4.2 Strong property | Zero Tate module; abstract ℤ₃ with motion −1 | On 0 every fixed subgroup is 0. In the linear control, ker(−1−1)=0, but at the even iterate ker(1−1)=ℤ₃. At n=0 every vector is fixed. | Confirms positive sufficiently-divisible indices, not one chosen index. |
| 4.3 Relative LES and direction | ℙ¹ over an algebraic closure of 𝔽₂, m=3, Z={0,∞}; Z′={0} | The diagonal has kernel 0 and cokernel ℤ/3, giving relative H⁰=0, H¹=ℤ/3 and H²=ℤ/3. For Z′, H¹=0; the indicated map induces ℤ/3→0. | Correct with invertible modulus and the stated direction of maps of pairs. |
| 4.3 Coefficient counterexample | Same pair, m=2 | Artin–Schreier gives absolute H²=0; the pair LES gives relative H²=0. The Check says ℤ/2 for each. | R02. |
| 4.3 Degenerate and thickened pairs | Z=∅; Z=X; a thickening of {0} | The defining sheaves are A and 0 respectively, giving Hⁱ(X,A) and 0. A thickening of {0} has the same open complement and hence exactly the same defining sheaf. | Correct dependence on the closed set. |
| 4.4 Bound and root change | ℙ² with a line; a model ℓ-primary torsion tower | Restriction of the hyperplane generator to the line is 1, so the curve-zero absolute subgroup is 0 and β=0 is killed by b=1. In ℚ_ℓ/ℤ_ℓ, 1/ℓᵗ has order ℓᵗ; allowing B_t=ℓᵗ would impose no uniform restriction. Multiplication by a unit leaves these orders unchanged. | Correct quantifier order and root-independence. |
| 4.4 Positivity boundary | t=0; B=0 versus B=1 | The coefficient group at level ℓ⁰ is 0, but no positive b≤0 exists. With B=1, b=1 kills 0. | Correct exclusion of the vacuous zero annihilator. |
| 4.5 Exclusion interface | Y=ℙ², X=Y, identity modification, D a line | D has dimension 1, the modification is an isomorphism on all Y, and β=0 has bound 1 for every Frobenius iterate. | Consistent instance; no assertion that all surfaces have it without Excl(p). |
| 5.1 Bound implies strong | q=4; uniform bound B=3 | Weight-one eigenvalues have complex absolute value 2, whereas q has value 4, so the correcting operator has no zero eigenvalue. Every b in {1,2,3} divides 3!=6; if 6x=0 in a torsion-free ℤ_ℓ-module then x=0, also for ℓ=2 or 3. | Correct weight separation and uniform-annihilator step; no good-prime restriction. |
| 5.2 Low dimensions/components | Point ⊔ ℙ¹ ⊔ ℙ²; empty scheme | Component dimensions are 0,1,2 and their Brauer Tate modules are all 0; the finite product is 0. The empty product is also 0. | Correct component assembly and empty boundary. |
| 5.3 Rational divisor descent | Nonsplit quadric over a finite field | Galois swaps the two ruling coordinates; invariants are {(a,a)}. The norm of one ruling is (1,1), and division by the extension degree 2 is available in every ℚ_ℓ, including ℚ₂. | Correct rational descent, without an integral descent claim. |

The proof routes also pass the non-example checks behind these computations: an arbitrary-dimensional divisor orthogonal is not identified with a surface Brauer complement; finite H² is not used to infer finite H¹; a bound depending on t is not used as a uniform bound; and the n=0 Frobenius map is not admitted into the strong-property condition.

### Supplier resolution

All rows below were resolved on main at `8c9484b1fba1`, rather than treating an open revision of an existing supplier as an available dependency. The `found` entries give the supplier README's section and line; filenames have the form `TauCetiRoadmap/<roadmap>/README.md`. These are all 57 cross-roadmap section citations in numbered sections' Needs clauses. Repeated citations are retained so the dependence of each section is explicit.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | §0.1, line 35 | yes | Degrees and finite pullback. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | §0.4, line 92 | yes | Numerical triviality and normalised curve tests. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | §1.1, line 186 | yes | Numerical quotient. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | §2.1, line 389 | yes | Picard scheme for proper schemes. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | §2.4, line 442 | yes | Picard points and Brauer obstruction; obstruction vanishes over algebraically closed k. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | §2.5, line 455 | yes | Pic^τ, finite type and numerical triviality. |
| 0.1 | GroupSchemesOverABase §4.6 | §4.6, line 709 | yes | Open finite-type identity component. |
| 0.1 | SchemeAndStackFoundations §2.11 | §2.11, line 5389 | yes | Hilbert 90 and Kummer boundary. |
| 0.1 | EtaleCohomologyFoundations §0.9 | §0.9, line 1832 | yes | Chern class and normalisation. |
| 0.2 | GroupSchemesOverABase §4.5 | §4.5, line 633 | yes | Reduced subgroup over a perfect field and smoothness. |
| 0.2 | GroupSchemesOverABase §4.6 | §4.6, line 709 | yes | Geometric connectedness and finite type of the connected component. |
| 1.1 | SchemeAndStackFoundations §2.1 | §2.1, line 4650 | yes | Pullback and boundary naturality. |
| 1.1 | SchemeAndStackFoundations §2.11 | §2.11, line 5389 | yes | Small-site Kummer and Hilbert 90. |
| 1.1 | SchemeAndStackFoundations §2.22 | §2.22, line 6227 | yes | Finite Kummer exact sequence and Brauer notation. |
| 1.1 | EtaleCohomologyFoundations §0.9 | §0.9, line 1832 | yes | Chern class. |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | §F.0.3, line 375 | yes | Finite twists and coefficient transitions. |
| 1.2 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Proper constructible finiteness; no finiteness claimed for arbitrary schemes. |
| 2.1 | EtaleCohomologyFoundations §0.11 | §0.11, line 1899 | yes | Smooth trace and duality. |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | §F.0.3, line 375 | yes | Twists and compatible roots. |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | §1.3, line 1073 | yes | Cycle class and degree/trace compatibility. |
| 2.1 | SchemeAndStackFoundations §2.16 | §2.16, line 5625 | yes | H²(𝔾_m) vanishing for the curve. |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | §0.1, line 35 | yes | Degree. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | §0.4, line 92 | yes | Testing on normalisations of integral curves. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | §1.1, line 186 | yes | Quotient by numerical triviality. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | §1.2, line 217 | yes | Finite free numerical group for proper schemes. |
| 2.3 | EtaleCohomologyFoundations §0.11 | §0.11, line 1899 | yes | Perfect trace pairing. |
| 2.3 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Finite-dimensional rational cohomology. |
| 2.3 | EtaleCohomologyFoundations §F.6 | §F.6, line 2004 | yes | Gysin maps and projection formula. |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | §1.3, line 1073 | yes | Proper cycle pushforward and degree. |
| 2.3 | SchemeAndStackFoundations §5.1 | §5.1, line 9154 | yes | Divisor/Chow comparison, applied on regular integral components. |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | §0.4, line 92 | yes | Numerical curve pairing. |
| 2.4 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Finite generation for the rational quotient comparison. |
| 3.1 | PurityForFlatCohomology §7.4 | §7.4, line 2441 | yes | Strict henselian regular-local factorial input. |
| 3.1 | PurityForFlatCohomology §7.9 | §7.9, line 2608 | yes | Regular integral generic-point injection and torsion. |
| 3.1 | SchemeAndStackFoundations §2.22 | §2.22, line 6227 | yes | Cohomological Brauer group and its torsion. |
| 4.1 | SchemeAndStackFoundations §0.9 | §0.9, line 767 | yes | Finite-presentation descent of schemes, morphisms and properties. |
| 4.1 | SchemeAndStackFoundations §0.29 | §0.29, line 2458 | yes | Frobenius and its naturality. |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | §F.0.4, line 423 | yes | Frobenius/topological invariance. |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | §F.10.2, line 1398 | yes | Arithmetic/geometric Frobenius and twists. |
| 4.3 | EtaleCohomologyFoundations §0.7 | §0.7, line 724 | yes | Extension by zero and open–closed exact sequence for abelian sheaves. |
| 4.3 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Constructible finiteness for the relative groups. |
| 4.3 | SchemeAndStackFoundations §2.1 | §2.1, line 4650 | yes | Cohomology pullback and naturality. |
| 4.3 | SchemeAndStackFoundations §2.11 | §2.11, line 5389 | yes | Exact finite pushforward; also the Artin–Schreier control in R02. |
| 5.1 | DeligneWeightsAndPurity §0.12 | §0.12, line 274 | yes | Behaviour of weights under finite-field extension. |
| 5.1 | DeligneWeightsAndPurity §1.7 | §1.7, line 532 | yes | H¹ of a smooth proper curve has weight one. |
| 5.1 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Integral finite generation and torsion clearing. |
| 5.1 | EtaleCohomologyFoundations §F.10.2 | §F.10.2, line 1398 | yes | Frobenius eigenvalue conventions. |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | §2.7, line 482 | yes | Realisation and cycle classes. |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | §7.2, line 1449 | yes | Divisor Tate predicate; distinct from this package's strong Brauer property. |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | §2.8, line 523 | yes | Norm on line bundles. |
| 5.3 | SchemeAndStackFoundations §2.11 | §2.11, line 5389 | yes | Picard interpretation and Kummer classes. |
| 5.3 | SchemeAndStackFoundations §2.15 | §2.15, line 5597 | yes | Étale cohomology and Galois/field limits. |
| 5.3 | SchemeAndStackFoundations §3.5 | §3.5, line 7078 | yes | Finite locally free norms and base change. |
| 5.3 | SchemeAndStackFoundations §5.1 | §5.1, line 9154 | yes | Divisor classes, componentwise in the regular case. |
| 5.3 | EtaleCohomologyFoundations §F.3 | §F.3, line 1059 | yes | Finiteness. |
| 5.3 | EtaleCohomologyFoundations §F.4.2 | §F.4.2, line 1470 | yes | Derived/plain limit comparison with the finite-level hypotheses used here. |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | §1.3, line 1073 | yes | Cycle class, pushforward and trace compatibility. |

The remaining supplier citations in conventions, Checks and contracts were resolved as well. In particular, WeilConjectures §7.12, `TauCetiRoadmap/WeilConjectures/README.md` line 1629, contains the surface numerical cycle comparison and the Enriques invariant example; AlgebraicModuliForArithmeticGeometryPartII §2.12, line 594, gives the finite-field numerical-torsion input. The pointless-conic Check uses that supplier's §2.4. These are comparison/examples, not undisclosed proof dependencies. All internal Needs edges resolve, including the acyclic forward edge 0.1→0.2. The supplier addition required by R01 remains necessary despite this mechanically valid local edge.

The dependency and section commands returned:

```text
depcheck: 64 roadmaps, 233 edges, 0 problem(s)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Library and acceptance-file audit

The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following opened declarations give the main object-level evidence, including why existing general cohomology carriers do not already state the deferred headlines.

| Pinned file and line | Declaration or object inspected | Consequence |
|---|---|---|
| `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`; `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | `Scheme.smallEtaleTopology`; `Sheaf.H`, defined using Ext | Native small-site cohomology exists; this is not itself a Kummer Chern-class construction. |
| `Mathlib/AlgebraicGeometry/Morphisms/Proper.lean:40`; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:62` | `IsProper`; `IsAlgClosed` | The acceptance statement has actual properness and algebraic closure, not substitute predicates. Properness includes separatedness, universal closedness and local finite type. |
| `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:58`, `Flat.lean:42`, `Etale.lean:37` in that directory | Affine-local morphism properties | These do not imply connectedness or nonemptiness; the prose supplies those separately where needed. |
| `Mathlib/AlgebraicGeometry/Properties.lean:240`; `Noetherian.lean:276` in that directory; `Mathlib/RingTheory/RegularLocalRing/Defs.lean:52` | `IsIntegral`, `IsNoetherian`, `IsRegularLocalRing` | Integrality includes nonemptiness; scheme noetherianity includes quasi-compactness; regular local rings include the local and noetherian assumptions. |
| `Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean:42`; `UnderlyingMap.lean:57` in that directory | `IsClosedImmersion`; `Surjective` | A closed immersion includes surjective stalk maps; scheme surjectivity concerns the underlying map, not surjectivity on rational points over every field. |
| `Mathlib/NumberTheory/Padics/PadicNumbers.lean:545`; `PadicIntegers.lean:71` in that directory | `Padic`; `PadicInt` | Both carry the prime instance; the latter is the norm-at-most-one subring of the former. |
| `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50` | `LineBundleClass` | Native line-bundle classes, with the multiplicative group convention used by the theorem. |
| `TauCeti/AlgebraicGeometry/IntersectionNumber/NumericallyTrivial.lean:94` and `:147` | `NumericallyTrivial`; `numericallyTrivialClasses` | The predicate tests every integral closed curve of dimension one. It does not merely test one ample class and does not encode the desired divisibility conclusion. |
| `TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean:57` and `:62` | `GmEtale`; `muEtale` | Sheaves exist, but this file does not give the needed small-site Hilbert 90/Chern-class interface. |
| `TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean:228` and `:267` | `kummerSequence` and its short exactness | Existing Kummer theorem is on the big site; the README acknowledges this rather than pretending it is the small-site comparison. |
| `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:111` and `:171`; `TauCeti/AlgebraicGeometry/Sites/Etale/Pullback.lean:280` and `:437` | Cohomology pullback, boundary compatibility, small-site pullback and constant-sheaf isomorphism | General pullback lands in cohomology of the inverse-image sheaf. A comparison with μ or 𝔾_m on the new scheme is still required. |
| `TauCeti/Algebra/Module/Torsion/TateModule.lean:137`, `:266`, `:824` | `TateModule`, `map_injective_of_injective`, `instIsTorsionFreePadicInt` | The roadmap imports the Tate-module construction, preservation of injections and torsion-freeness. It does not re-plan them. |
| `TauCeti/AlgebraicGeometry/GroupScheme/Surjective/AlgClosed.lean:123` | `GroupScheme.surjective_of_isOpen_range` | Supplies the open-image step over an algebraically closed field, not the general multiplication theorem. |
| `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/Surjective.lean:53` | `WeierstrassCurve.Affine.zsmul_surjective` | Specialised to elliptic curves over separably closed fields; it is not a duplicate of §0.2. |
| `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37` | `IsProjective` | Native projectivity is available; its existence alone does not provide the deferred cycle/trace interfaces. |
| `TauCeti/AlgebraicGeometry/Frobenius/Basic.lean:107`, `:179`; `Iterate.lean:159`; `FiniteField.lean:136` | Frobenius, naturality, `qPower`, finite-field base change | The scheme maps are supplied. The package owns their eventual cohomological germ comparison. |
| `TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Cohomology.lean:74` | `smallEtaleGaloisAction` | Acts on cohomology of an inverse-image sheaf; it does not remove the μ-comparison issue in the module docstring. |
| `Mathlib/RingTheory/Filtration.lean:424` | Krull intersection in the finite-module local setting | The §1.3 use has the necessary finite-generation hypothesis; it is not applied to an arbitrary product. |

Object searches in the pinned libraries and in the main/open roadmap texts found no theorem already proving the uniform divisibility of all numerically trivial line bundles in the generality of §0.1. The weaker open-image and elliptic-curve results were compared directly, not rejected merely because their names differ. Finite Kummer, generic Brauer injectivity, and Picard/numerical quotient constructions are explicitly imported from their existing owners.

`lake env lean` on `packages/TwistedBundlesAndHermitianPencils/Suggested.lean`, from the pinned content project, completed successfully. Its only warning is the expected `sorry` at the theorem. A separate `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial` probe elaborated successfully: `[Field k]`, `[IsAlgClosed k]`, the structure morphism x and `[IsProper x]` all remain in the type. The field condition `(n : k) ≠ 0` excludes n=0 and is exactly invertibility for natural n over a field. No binder or generality repair was needed.

The downstream signature tested was:

```lean
theorem exists_pow_eq_pow_of_numericallyTrivial (k : Type u)
    [Field k] [IsAlgClosed k] {X : Scheme.{u}}
    (x : X ⟶ Spec (CommRingCat.of k)) [IsProper x] :
    ∃ m : ℕ, 0 < m ∧ ∀ a : TauCeti.AlgebraicGeometry.LineBundleClass X,
      TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial k x a →
        ∀ n : ℕ, (n : k) ≠ 0 →
          ∃ b : TauCeti.AlgebraicGeometry.LineBundleClass X, a ^ m = b ^ n := by
  sorry
```

There is one sorried theorem, not two. The word “morphism” in its docstring is not a Lean declaration. The one-tactic probes `simp`, `rfl` and `infer_instance` did not close the theorem; `simp` leaves the uniform existential/divisibility goal. Inspection of the matching numerical-triviality and group-scheme library declarations found no single library lemma for an `exact` proof of it. It is neither a definition restatement nor a boundary-case Check. No padding deletion is requested.

| Headline from the README opening | Acceptance-file coverage |
|---|---|
| Uniform power-divisibility of numerically trivial bundles, §0.1 | Stated directly on native carriers at lines 63–69. The rational Chern-class consequence depends on the missing Chern map described in the docstring. |
| ℓ-adic Kummer sequence and saturated Chern span, §§1.2–1.3 | Named at lines 21–27 as not statable with the required small-site Hilbert 90/Kummer Chern-class interface. The big-site theorem is acknowledged. |
| Curve detection and surface eigen-lift, §§2.2, 2.4 | Named at lines 28–32; requires that Chern class, the coefficient pullback comparison and trace. No free-predicate stand-in is used. |
| Uniform bound implies the strong property, §5.1 | Named at lines 33–36; coefficient comparisons and relative cohomology pullbacks are absent at the pins. |
| Strong/exclusion hypotheses imply divisor Tate, §§5.2–5.3 | Named at lines 37–42; requires the cycle class and its Galois comparison. Existing cohomology of pr⁻¹F is correctly distinguished. |

The sole backticked identifier attributed to this roadmap as its own Lean declaration resolves to that theorem. The other identifiers name suppliers or native library objects. The acceptance file has no ad hoc replacement for any of the deferred headlines.

Downstream use: uniform divisibility of numerically trivial bundles (opening and §0.1), 5 clauses: proper scheme → native `IsProper`; algebraically closed field → native `IsAlgClosed`; numerical triviality → native `LineBundleClass.NumericallyTrivial`; one m independent of L and n → §0.1 using AlgebraicModuliForArithmeticGeometryPartII §2.5 and GroupSchemesOverABase §4.6; roots for every invertible n → §0.2, to be relocated by R01. The complete signature above elaborates without extra assumptions.

Downstream use: the bound implies the strong property (opening and §5.1), 8 clauses: algebraic closure of a finite field → §4.1; smooth projective surface, possibly disconnected → Conventions (ii); smooth closed Z of dimension at most one → §5.1; relative groups and comparison π → §4.3; curve-zero condition and β → §4.4; uniform positive bound before level/root/class → §4.4; eventual Frobenius invariance → §§4.1, 4.4; zero fixed Tate vectors → §4.2, proved using §2.4 and DeligneWeightsAndPurity §1.7. The missing native coefficient/relative-pullback interfaces are identified in the Lean docstring.

Downstream use: rational divisor Tate under the strong or exclusion hypothesis (opening and §5.3), 7 clauses: finite-field model and geometric base change → §4.1; divisor classes → SchemeAndStackFoundations §5.1; cycle map → MotivesAndAlgebraicCycles §2.7 and EtaleDualityAndPerverseSheaves §1.3; Frobenius/Galois convention → EtaleCohomologyFoundations §F.10.2 and §4.1; vanishing Brauer fixed vectors → §§4.2, 5.2; rational descent → AlgebraicModuliForArithmeticGeometryPartII §2.8 and SchemeAndStackFoundations §3.5; the dimension-at-most-two conditional hypothesis → §§4.5, 5.2. The goal predicate is MotivesAndAlgebraicCycles §7.2. No clause requires proving Excl(p) in this roadmap.

### Ownership, arrangement and source independence

The target is not a second copy of a roadmap on main. The supplied package index was consulted before checking possible companion roadmaps; the README describes its later parts as planned, not as presently available suppliers. The supplied open heads contain no conflicting revision of this target, dropped cited section, revision-only cited identifier or addition-number collision requiring a separate remark.

Overlap check: read AlgebraicModuliForArithmeticGeometryPartII (main and #3027), SchemeAndStackFoundations (main, #4629 and #2450), MinimalModelProgramDictionary (#6482), TateShafarevichFiniteness (#7619), PurityForFlatCohomology and DynamicalDegreesOfRationalMaps. Picard schemes and numerical quotients belong to AlgebraicModuliForArithmeticGeometryPartII; finite Kummer and cohomological Brauer theory to SchemeAndStackFoundations; generic Brauer injectivity to PurityForFlatCohomology. The MMP and dynamics texts import numerical classes for different constructions; the Sha bounds concern a different group and setting. No further shared owned object was found. The general multiplication theorem belongs to GroupSchemesOverABase as in R01. The closest-results/headings list contains no additional roadmap.

For wording, I compared the source-supported seeded passages and six further passages: §§1.2, 1.3, 3.2, 4.3, the source-comparison paragraph and the Lean theorem docstring. None reproduces a source prose sentence or a non-forced clause-by-clause paraphrase. Standard formulas, hypotheses and mathematical terminology account for the common wording. The only Lean declaration has its own name and native-library signature; it is not a copied OAI declaration with matching name, binders and statement. No table, figure, exercise list or numerical dataset is reused.

For arrangement, the 11 distinct OAI26lib files cited in the README comprise the largest source share; the other distinct locator units are the five numbered OAI26TCD items and the three KLE05 items. OAI26lib has module structure rather than a book table of contents. I compared those module boundaries/imports, the paper's section structure and KLE05's contents with the roadmap. There is no one-to-one run of source sections reproduced as roadmap layers. In particular the roadmap combines four Kummer files into Layer 1, supplies its own proper-scheme numerical route in Layer 0, separates generic-point consequences into Layer 3 and collects the conditional implications in Layer 5. The dependency chain 0.2→0.1, 1.1→1.2→1.3, (0.1,2.1)→2.2→2.3→2.4, and the use of Layers 3–4 in Layer 5 explains the retained mathematical order.

Source independence: 20 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 11 of 19 distinct README locator units, counting a code file or a numbered print item once. Its module arrangement, the OAI26TCD sections and KLE05 contents were compared: the roadmap's organisation is independent and dependency-driven.

Research link: The Kummer, numerical-divisor and Brauer reductions connect directly to OpenAI (2026), Lemma 3.1 and its formal surface-Tate development. Kleiman (2005), §§5–6, supplies the classical Picard theory behind the numerical reduction. This connection is supported by the opened sources and the README's conditional final targets.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying the Kummer and surface-Tate interfaces here. The field is algebraic/arithmetic geometry; the opened Tate manuscript and Kleiman's Picard theory establish the research connection. Native schemes, Picard classes, numerical triviality and Tate modules provide contact with the pins. The wider statements have explicit classical supplier derivations.

## Not verifiable

The external OAI26lib development was read as source text, not downloaded and built. This review verifies its cited signatures and the mathematical derivations used here; it does not certify that external repository's complete proof dependency graph. KLE05 numbering was checked in arXiv v1; the published book chapter was not read, and the manifest explicitly distinguishes those versions. No sampled statement depends on guessing its book numbering.

The brief does not identify the other operator or pull-request author by a personal name, so a personal-name comparison with source authors cannot be completed. The relevant unrefereed OpenAI source family is explicitly covered by the maintainers' scope decision; no additional scope objection is inferred from that missing identity.

Automatic checks set aside as false positives: the extra purported declaration “morphism” is a word in the theorem docstring, not a declaration. Direct reading and Lean elaboration show exactly one theorem. Neither dependency command produced a finding to set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "372bb02fc8832e7af58d16179508a0a7f1adc97c", "job": "REV-PKG-TwistedBundlesAndHermitianPencils", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
