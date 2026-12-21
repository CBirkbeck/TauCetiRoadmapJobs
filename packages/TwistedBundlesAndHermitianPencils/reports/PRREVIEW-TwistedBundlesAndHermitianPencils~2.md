# Review of TwistedBundlesAndHermitianPencils (pull request #7673 at 825b153)
**Verdict:** accepted

**Summary.** Accepted for human final approval: no blocking findings. The conditional surface arguments, their supplier interfaces and the sole Lean target withstand the source and adversarial checks. There is one small correction to the description and no format notes; the earlier deferred finding remains on record, with nothing new requiring a human decision.

## Deferred findings

- D01 — stands.

## C01 — The description omits finite generation from the kernel statement

The description presents the kernel identification as holding for every scheme with ℓ invertible: “whose kernel is the saturated span of Chern classes”. Section 1.3, line 309 of `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, instead assumes that H²(X, ℤ_ℓ(1)) is finitely generated. Its Check, lines 332–335, explains why: for X = ⊔_ℕ ℙ¹_ℂ the kernel is ∏_ℕ ℤ_ℓ, whereas the ℤ_ℓ-span of ∏_ℕ ℤ is proper. SchemeAndStackFoundations §2.26, `ellAdic_kummer_kernel`, carries the same hypothesis.

In that sentence, replace the quoted clause by “whose kernel, when H²(X, ℤ_ℓ(1)) is finitely generated, is the saturated ℤ_ℓ-span of Chern classes”. The README already has the required hypothesis.

## Earlier review

- R01 — not repaired: deferred (D01).
- Earlier C01 — repaired: the description now begins its explicit list “Dependencies (the roadmaps the README cites by name and section; all are on main” and names the nine roadmaps, distinguishing the comparison with WeilConjectures.
- Earlier C02 — repaired: the description says “Filed §6 is not carried in this part” and explains the planned placement. This records the prose repair without reopening D01 or making a fidelity finding.

## Verified sound

The headline targets are §0.1's uniform divisibility and rational Chern-class vanishing, §2.2's curve detection, §2.4's natural eigen-lift, §5.1's bound-to-strongness implication, §5.2's conditional strongness in dimension at most two, and §5.3's conditional divisor Tate theorem. Only the divisibility statement is statable on the pinned interfaces; it is the one Lean target. The module docstring names the others and the missing Chern-class, coefficient-comparison and relative-cohomology interfaces.

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| Conventions (iii), root data | Spec ℂ, n = 1, 2, 3 | primitive roots: 1, 1, 2 | φ(n): 1, 1, 2 | agree | none |
| Conventions (iii), existence | Spec ℚ, n = 3 | μ₃(ℚ) has 1 element | constant ℤ/3 has 3 | no root datum | none |
| Conventions (iii), exp | Spec ℝ, n = 2 | H²(ℝ, ℤ/2) = ℤ/2 | Br(ℝ)[2] = ℤ/2; generator maps to generator | isomorphism | none |
| Conventions (iii), change of roots | two complex points, n = 3 | root changes (1, 2) | locally constant unit (1, 2), no diagonal scalar | agrees | none |
| Conventions (v), sign | ℙ¹, O(1), ℓ = 3 | trace of c₁ = 1 | degree = 1; opposite sign gives 2 modulo 3 | normalisation fixed | none |
| Conventions (v), Tate module | A = ℤ/2, ℓ = 2 | limit of zero transition maps = 0 | T₂A = 0 | agree | none |
| 0.1, empty and nonreduced cases | ∅; Spec k[ε]/ε², algebraically closed k | Pic = 0; a^1 = 1 | b^n = 1, with b = 1 | m = 1 works | none |
| 0.1, uniform power | complex elliptic curve | Pic⁰ = E(ℂ); [n]E(ℂ) = E(ℂ) | m = 1; each a = b^n | divisibility | none |
| 0.1, component torsion | complex Enriques surface, canonical class | ω has order 2; ω² = 1 | 1^n = 1; m = 1 fails for n = 2 | m = 2 works | none |
| 0.1, rational vanishing | same surface, ℓ = 2 | c₁(ω) has order 2 integrally | c₁(ω) ⊗ ℚ₂ = 0 | integral/rational distinction | none |
| 0.1, numerical hypothesis | ℙ¹ × ℙ¹, O(1, −1) | diagonal degree 0; fibre degree 1 | n-th power of a^m requires n ∣ m | one curve is insufficient | none |
| 0.1, Picard obstruction route | proper X; affine hull Artinian over algebraically closed k | Br of each strictly henselian Artinian factor = 0 | obstruction to Pic(X) → Pic_(X/k)(k) = 0 | surjectivity | none |
| 0.1, Lean binders | n = 0, 1; m chosen before a,n | n = 0 makes (n:k) ≠ 0 false; m > 0 | n = 1 admits b = a^m; properness retained | signature agrees | none |
| GroupSchemesOverABase 4.10 input | 𝔾_a in characteristic p, n = p | [p] = 0 | image {0}, not all 𝔾_a | invertibility necessary | none |
| GroupSchemesOverABase 4.10 input | μ_p, n = p + 1 | [p+1] = identity | all μ_p, including nilpotents | nonreduced case covered | none |
| GroupSchemesOverABase 4.10 input | 𝔾_m over ℝ, n = 2 | squares = positive real points | ℝ×/(ℝ×)² = ℤ/2 | rational-point hypothesis necessary | none |
| 1.1(a), finite Kummer | ℙ¹ over algebraically closed k, invertible n | Pic/n = ℤ/n; c₁(d) = d | H²(μ_n) = ℤ/n; Br[n] = 0 | exact | none |
| 1.1(a), torsion versus quotient | Spec ℚ_p, n = 2 | Pic = 0; H²(μ₂) = ℤ/2 | Br[2] = ℤ/2; Br/2 = 0 | torsion is required | none |
| 1.1(b), pullback naturality | ℙ¹ degree-d map, O(1) | pullback c₁(O(1)) = d | c₁(O(d)) = d | agree | none |
| 1.1(c), coefficient directions | ℙ¹, levels ℓ and ℓ² | inclusion sends 1 to ℓ | power-ℓ transition sends 1 to 1 | directions distinguished | none |
| 1.2(a), limit exactness | ℙ¹ over ℂ | lim Pic/ℓⁿ = ℤ_ℓ → H² = ℤ_ℓ is identity | T_ℓ Br = 0 | exact | none |
| 1.2(a), limit not a level | Spec ℝ, ℓ = 2 | each positive level ℤ/2; transition 0 | limit 0 = T₂ Br(ℝ) | agree | none |
| 1.2(b), strictness | ℙ¹, m = 0, 1, 2 | ker(ℤ_ℓ → ℤ/ℓᵐ) = ℓᵐℤ_ℓ | ℓᵐH² = ℓᵐℤ_ℓ | agree, including m = 0 | none |
| 1.2(c), finiteness hypothesis | Spec ℂ(t), i = 1 | classes t−a give infinitely many independent generators | H¹(μ_ℓ) infinite; limit not finitely generated | hypothesis detects failure | none |
| 1.2(d), κ naturality | identity of a scheme | κ ∘ id = κ | id ∘ κ = κ | agrees; substantive finite-level route checked | none |
| 1.3(a,b), saturated kernel | Enriques surface, ℓ = 2 | κ = 0; S = H², including ℤ/2 torsion | H²/S = 0, torsion-free | saturation permits torsion in S | none |
| 1.3(c,d), quotient and rank | complex product of nonisogenous elliptic curves | dim H² = 6; dim N = 2 | dim V_ℓ Br = rank T_ℓ Br = 4 | 6 − 2 = 4 | none |
| 1.3 and C01, finite generation | countably many disjoint ℙ¹_ℂ | ker κ = ∏ℤ_ℓ | span(∏ℤ) has coordinates in a finite-rank ℤ-subgroup | proper span; missing qualifier in description | C01 |
| 2.1(a,b), trace and degree | smooth projective curve, degree-d line bundle | trace(c₁(L)) = d mod ℓⁿ | degree(L) = d; degree-one class gives 1 | agree | none |
| 2.1(c,d), integral injection and Tate module | ℙ¹ | H² integral = ℤ_ℓ ↪ ℚ_ℓ | ker = 0; T_ℓ Br = 0 | agree | none |
| 2.1, connectedness | ℙ¹ ⊔ ℙ¹, multidegree (1,−1) | class (1,−1) ≠ 0 | total degree 0 | single total trace is insufficient | none |
| 2.1, algebraically closed hypothesis | real conic without real points | degree image = 2ℤ | 1 ∉ 2ℤ | degree-one assertion fails outside hypotheses | none |
| 2.2(a–c), curve detection | ℙ¹ × ℙ¹, two fibres | Num ⊗ ℚ_ℓ = ℚ_ℓ² | restriction matrix identity, rank ρ = 2 | kernel 0; two curves suffice | none |
| 2.2(a–c), rank zero | Spec k, algebraically closed | Num = N = 0 | empty family of ρ = 0 functionals has kernel 0 | boundary case | none |
| 2.2, restriction to N | abelian surface with ρ = 2 | dim N = 2; dim N⊥ = 4 | nonzero vectors of N⊥ restrict to 0 on all curves | restriction necessary | none |
| 2.2, rational coefficients | Enriques canonical class, ℓ = 2 | nonzero integral torsion class | all curve restrictions 0; rational class 0 | rational statement holds | none |
| 2.3(a), projection formula | line h:ℙ¹ → ℙ²; hyperplane H | trace(h*H) = 1 | trace(H²) = 1 | agree | none |
| 2.3(a), constant curve | constant map ℙ¹ → ℙ² | pullback H = 0; trace 0 | pushforward one-cycle = 0; pairing 0 | agree | none |
| 2.3(b,c), full annihilator | ℙ¹ × ℙ¹, ruling classes a,b | matrix [[0,1],[1,0]]; determinant −1 | N = H²; N⊥ = 0 | nondegenerate direct sum | none |
| 2.3, one test is insufficient | same surface, y = a−b | y·(a+b) = 0 | y·a = −1 | does not vanish on curves | none |
| 2.4(a), eigen-lift space | abelian surface with b₂ = 6, ρ = 2 | dim W = 4; W ∩ ker κ_ℚ = 0 | dim V_ℓ Br = 4 | κ_ℚ restricted to W is bijective | none |
| 2.4(b,c), naturality and eigenvalues | [m] on abelian surface; m = 0,1,2 | H¹ action m; Λ² action 0,1,4 | action on W and V_ℓ Br: 0,1,4 | eigen-lifts agree | none |
| 2.4, higher-dimensional comment | ℙ³ | dim A₁ = ρ = 1; dim H² = 1 | W = V_ℓ Br = 0 | stated equality criterion agrees | none |
| 3.1, generic-point map | Spec ℤ_p with fraction field ℚ_p | H²(ℤ_p, G_m) = Br(𝔽_p) = 0 | Br(ℚ_p) = ℚ/ℤ; kernel of 0 → ℚ/ℤ is 0 | DVR case | none |
| 3.1, flatness of a generic-field monomorphism | closed complex point of ℙ¹_ℝ | nonzero constant Br(ℝ) class survives on ℙ¹_ℝ | restriction to Br(ℂ) = 0 | nonflat counterexample excluded | none |
| 3.1, Tate functor | injective A → B, all torsion levels | ker(A[ℓⁿ] → B[ℓⁿ]) = 0 | kernel on inverse limit = 0 | coordinatewise injection | none |
| 3.2, modification | identity Y → Y, regular integral Y | pullback on T_ℓ = identity | kernel = 0 | agrees | none |
| 3.2, open-isomorphism condition | complex point of abelian surface A with ρ = 2 | T_ℓ Br(A) = ℤ_ℓ⁴ | T_ℓ Br(ℂ) = 0 | noninjective map excluded by iso-open hypothesis | none |
| 4.1, algebraic versus semilinear Frobenius | 𝔸¹ over k, characteristic p | F_n: T ↦ T^(pⁿ), scalars fixed | ν_n: T fixed, scalars ↦ scalars^(pⁿ) | composite is absolute Frobenius | none |
| 4.1, twisted normalisation | ℙ¹ over F̄₂; n = 1, ℓ = 3 | F₁*c₁ = 2c₁; ν₁*c₁ = c₁ | F₁*ν₁* = 2; p(ν₁*)⁻¹ = 2 | agree | none |
| 4.1, germs rather than chosen maps | two points; split and F_(p²) models | F₁ = identity versus transposition | both F₂ = identity | agree on sufficiently divisible n | none |
| 4.2, quantifier over multiples | abstract Tate action ν = −1 | ker(ν−1) = 0 | ker(ν²−1) = whole module | one exponent cannot replace all multiples | none |
| 4.2, positive exponent | n = 0 | ν₀ = identity; fixed module = whole module | p⁰ = p^(0/2) = 1 | zero exponent excluded | none |
| 4.2, finite detection and components | T = T₁ × T₂; both component fixed spaces zero | fixed(T) = fixed(T₁) × fixed(T₂) | 0 × 0 = 0 | joint injection gives same conclusion | none |
| 4.3, relative groups | ℙ¹, Z = {0,∞}, invertible m | H⁰ = 0; H¹ = coker diagonal = ℤ/m | H² = ℤ/m; π = identity on degree | long exact sequence agrees | none |
| 4.3, direction of pair maps | (ℙ¹,{0}) → (ℙ¹,{0,∞}) | source relative H¹ = 0 | pullback: ℤ/m → 0 | contravariance agrees | none |
| 4.3, supports and nilpotents | Z = ∅, Z = X, or a thickening of Z | j!j*A = A, 0, or unchanged | relative H = ordinary H, 0, or unchanged | agrees | none |
| 4.3, characteristic coefficients | ℙ¹ over F̄₂, Z = {0,∞}, m = 2 | ordinary H¹ = H² = 0 | relative H¹ = ℤ/2; H² = 0 | invertibility matters for preceding values | none |
| 4.3, degreewise finiteness | Spec ℂ(t), Z = ∅ | H²(μ₂) = 0 | H¹(ℤ₂(1)) has infinite rank | no implication between degrees | none |
| 4.4, curve-zero subgroup | ℙ², Z = ∅; degree-a class | restriction to a line = a | curve-zero iff a = 0 | subgroup is {0} | none |
| 4.4, independence of root datum | m = 5, root change u = 2 | β becomes 2β | orders: 1 stays 1; 5 stays 5 | order unchanged | none |
| 4.4, Tate component identity | compatible z = (z_t) | t-th κ(πz) = image of πz_t | β_(ζ_t)(ζ_t⁻¹z_t) = same image | agree | none |
| 4.4, uniformity | arbitrary t, no uniform B imposed | ℓᵗβ = 0 for every β | choice b = B(t) = ℓᵗ always works | level-dependent bound is empty information | none |
| 4.4, positive annihilator | Z = X | v = β = 0 | B = 1 works; B = 0 has no 1 ≤ b ≤ B | positivity matters | none |
| 4.4, characteristic prime | ℓ = p | only t = 0 permits root datum | H²(ℤ/1) = 0; B = 1 | vacuous outside intended prime range | none |
| 4.5, quantified geometric data | Y = ℙ², X = Y, g = identity, D a line | relative degree-two group = 0 | B = 1 for every positive n | example satisfies interface | none |
| 4.5, field invariance | two isomorphic algebraic closures of F_p | transport of (X,g,D) preserves curve and open-isomorphism conditions | same B,n,t and annihilators | quantifiers preserved | none |
| 5.1, weight separation | p = 2, n = 2; Z a curve | F_n on H¹: eigenvalue absolute value 2 | target eigenvalue pⁿ = 4 | F_n − 4 invertible on correction space | none |
| 5.1, uniform annihilator | B = 3; possible b = 1,2,3 | each b divides 3! = 6 | 6κ(πz) = 0 in torsion-free T_ℓ | κ(πz) = 0 | none |
| 5.1, denominators and curve restrictions | multiply rational lift by ℓ^(a+b) | integral defect killed; curve restriction rationally 0 | H²(C, ℤ_ℓ(1)) = ℤ_ℓ has torsion kernel 0 | integral restrictions vanish | none |
| 5.1, empty Z | ℙ¹ × ℙ¹, Z = ∅ | curve-zero group = 0, B = 1 | T_ℓ Br = 0; fixed module 0 | hypothesis and conclusion agree | none |
| 5.2, low-dimensional pieces | ∅, Spec k, finite disjoint union of curves | T_ℓ Br of each piece = 0 | finite product = 0 | unconditional base cases | none |
| 5.2, surface reduction | g supplied by Excl(k) | ker T_ℓg* = 0; target fixed space = 0 | source fixed space injects into 0 | conditional implication holds | none |
| 5.3(a), split quadric | ℙ¹ × ℙ¹ over F_q | CH¹ ⊗ ℚ_ℓ maps to span(a,b) | invariant H² = ℚ_ℓ² | surjective | none |
| 5.3(a), norm descent | nonsplit quadric; quadratic splitting field | Frobenius swaps a,b; invariants span(a+b) | Nm(a) = a+b; averaging divides by 2 in ℚ_ℓ | surjective, including ℓ = 2 | none |
| 5.3(b), dimension-zero case | finite étale F-scheme | CH¹ ⊗ ℚ_ℓ = 0 | geometric H² = 0 | surjective without Excl | none |

- Sources: all 15 seeded sections checked; the other three numbered sections and all Conventions were also read. KLE05: Remark 5.25 p. 51, Theorem 6.3 pp. 52–53, Proposition 6.12 p. 57, with the proper-case extension in Remark 6.14 pp. 57–58. OAI26TCD: Lemma 3.1 and (3.1) p. 18, Definitions 3.2–3.3 p. 19, Theorem 3.11 p. 21 and the Frobenius comparison p. 22. OAI26lib: 14 cited files at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, including the named declarations, read as text; the five hypotheses of `instGeneric` and seven of `exclusion` are retained as conditional inputs in the README's account.
- Pinned library interfaces opened include `TauCeti/AlgebraicGeometry/IntersectionNumber/NumericallyTrivial.lean:94` (degree on every integral closed curve, no properness in the predicate), `Sites/Etale/MultiplicativeGroup.lean:57` and `:62` under the same algebraic-geometry directory, `Sites/Big/Kummer.lean:262`, `LineBundle/FrameTorsor.lean:652`, `Sites/Etale/Galois/Cohomology.lean:74`, `Sites/Etale/Pullback.lean:437`, `Morphisms/Smooth/Regular.lean:63`, `CartierDivisor/Factorial.lean:164`, `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`, and `TauCeti/Algebra/Module/Torsion/TateModule.lean:266,824`. The big-site torsor comparison does not provide the small-site abelian H¹ comparison; the existing Galois action acts on pulled-back coefficients.
- Lean: direct elaboration of `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/Suggested.lean` succeeded, with only the expected `sorry` warning. An explicit `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial` on a copy retained all hypotheses and the quantifier order; nothing changed. Replacing its sole `sorry` with `simp` left the existential target unsolved. No matching pinned theorem was found by object search.
- Automatic checks: the targeted build, dependency check, section check, supplier-gap check and remaining supplied scans all passed. Independent dependency and section runs are reproduced below. No failed check was set aside.
- Cross-roadmap citations: all nine named suppliers/comparison roadmaps were opened; each grouped citation is resolved below. The two new supplier sections are read at this PR head; existing sections are read on main, with the listed open revisions checked for drift.
- Change audit: this is a new roadmap, with 18 numbered sections and one Lean declaration; no inherited layer or item was removed and no existing unit in this folder changed fingerprint. No changes lie outside the three folders named as this PR's own. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Filed text: none found.

The independently rerun checks returned:

```text
depcheck: 68 roadmaps, 250 edges, 0 problem(s)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The supplied-source checks for the seeded sections resolve as follows; a source restricted to finite-field closures is not treated as proving the roadmap's wider algebraically closed-field statement.

| sampled section | exact source or supplier route checked | comparison |
|---|---|---|
| 0.1 | KLE05, Remark 5.25, Theorem 6.3, Proposition 6.12; AlgebraicModuliForArithmeticGeometryPartII §2.5; GroupSchemesOverABase §4.10 | Proper case uses the supplier's Pic^τ, not an unsupported extension of the projective locator. |
| 1.2 | OAI26lib, KummerCohomology/LimExact.lean and Strict.lean; SchemeAndStackFoundations §2.26 | Strictness, finiteness hypothesis and transition direction agree. |
| 2.1 | OAI26lib, KummerCohomology/CurveDetection.lean, `curve_Q`, `curve_br`; EtaleCohomologyFoundations §0.11 | Connectedness, algebraic closedness and trace normalisation retained. |
| 2.2 | OAI26lib, KummerCohomology/CurveDetection.lean, `curve_detect`; local §0.1 and AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1, 1.2 | Broader field statement follows from the separately supplied numerical theory. |
| 2.3 | OAI26TCD, Lemma 3.1 proof; MotivesAndAlgebraicCycles §2.2; EtaleDualityAndPerverseSheaves §1.3 | Source's Hodge-index argument is replaced by the explicit curve-detection route, not attributed to that source. |
| 2.4 | OAI26lib, KummerCohomology/SurfaceDecomposition.lean, `surface_lift`; local §§1.3, 2.2, 2.3 | General scalar λ and all algebraically closed fields follow by the displayed complement argument. |
| 3.1 | OAI26lib, FinitelyGeneratedFields/Generic.lean and GenericProof.lean; PurityForFlatCohomology §7.9(b) | General regular case has an independent supplier; conditional formal interface is described as conditional. |
| 3.2 | OAI26lib, KummerCohomology/Birational.lean, `br_birational`; local §3.1 | General regular target case follows by restricting to the nonempty iso-open. |
| 4.2 | OAI26lib, KummerCohomology/Strong.lean, `motion`, `StrongTate` | Germ and fixed-model quantifiers agree after taking common positive multiples. |
| 4.3 | EtaleCohomologyFoundations §§0.7, F.3; SchemeAndStackFoundations §§2.1, 2.11 | Extension by zero, exact sequence, pair-map direction and finite-generation route have providers. |
| 4.4 | OAI26lib, SurfaceTate/CurveZero.lean, `CurveZero`; SurfaceTate/Exclusion.lean, `absBr`, `Bound` | B precedes t, roots and class; annihilator is positive. |
| 4.5 | OAI26lib, SurfaceTate/Exclusion.lean, `Exclusion`; BoundedGerbeExponent/UniformBound.lean, instance `exclusion` | Integral surface, iso-open map, smooth curve and prime restriction agree; seven further hypotheses are not asserted here. |
| 5.1 | OAI26lib, KummerCohomology/SurfaceStrongProof.lean, `strong_of_bound`; DeligneWeightsAndPurity §§0.12, 1.7 | Smooth Z of dimension at most one follows componentwise from the written weight and relative-class argument. |
| 5.2 | OAI26lib, KummerCohomology/SurfaceStrongProof.lean, `surface_piece`, SurfaceStrong instance | Exclusion remains a hypothesis; zero-, one- and two-dimensional components are separated. |
| 5.3 | OAI26TCD, Lemma 3.1, p. 18; MotivesAndAlgebraicCycles §7.2; AlgebraicModuliForArithmeticGeometryPartII §2.8 | Fixed classes, κ's kernel and the finite-extension norm produce the stated cycle-map surjectivity. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 2.1, 2.4, 2.5 | yes | yes | degree under finite pullback; numerical triviality, Num; Pic_(X/k) locally of finite type; cokernel in Br(X^aff); Pic^τ open, closed, finite type, points numerically trivial |
| 0.1 | GroupSchemesOverABase §§4.6, 4.10 | yes | yes | G⁰ open, of finite type over a field; [n] surjective for connected commutative G, n invertible (§4.10 added by this pull request) |
| 0.1 | SchemeAndStackFoundations §§2.11, 2.26 | yes | yes | Kummer sequence and `hilbert90`; c₁ compatible with transitions, `kummer_transition` (§2.26 added by this pull request) |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer Chern class on qcqs X; c₁(O(1)) on ℙ¹ has trace +1 |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.11, 2.22, 2.26 | yes | yes | `pullback_δ`; Kummer exactness, `hilbert90`; `brauer_kummer_sequence`, Br′ pullback; `kummer_transition` |
| 1.1 | EtaleCohomologyFoundations §§0.9, F.0.3 | yes | yes | agreement with the Kummer Chern class; μ_n and finite Tate twists under pullback |
| 1.2 | SchemeAndStackFoundations §2.26 | yes | yes | limit sequence, strictness, finiteness from finite μ_ℓ-level (added by this pull request) |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | `etaleFiniteness`: Hⁱ finite for X proper of finite type over separably closed k |
| 1.3 | SchemeAndStackFoundations §2.26 | yes | yes | ker κ the saturated span of c₁(Pic) under finite generation of H², rank of T_ℓ (added by this pull request) |
| 2.1 | EtaleCohomologyFoundations §§0.11, F.0.3 | yes | yes | smooth trace normalised by c₁(O(1)) ↦ 1, curve duality; coefficient maps of μ |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(D) = c₁(O(D)); Tr ∘ cl is the degree |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`: H^q(C, 𝔾_m) = 0 for q ≥ 2, C smooth over algebraically closed k |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular integral proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1, 1.2 | yes | yes | normalisation form of numerical triviality; Num(X); Num free of finite rank over any field |
| 2.3 | EtaleCohomologyFoundations §§0.11, F.3, F.4.2, F.6 | yes | yes | trace; finiteness of levels; RΓ of the ℓ-adic realisation as Rlim of levels; smooth purity and Gysin maps |
| 2.3 | MotivesAndAlgebraicCycles §§2.2, 2.7 | yes | yes | Poincaré pairing, cycle maps compatible with proper pushforward; étale realisation |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl compatible with proper pushforward; cl(D) = c₁(O(D)) |
| 2.3 | SchemeAndStackFoundations §§3.4, 5.1 | yes | yes | `picardToClassGroup` composed with `chow_divisorClass_comparison`, an isomorphism for locally factorial X |
| 2.3 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation of an integral curve is finite, birational, regular and proper |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | H²(X, ℚ_ℓ(1)) finite-dimensional for X proper over k |
| 3.1 | PurityForFlatCohomology §§7.4, 7.9 | yes | yes | regular local rings factorial; §7.9(b): η^* injective on H²(−, 𝔾_m) for regular noetherian integral X |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′(X), the torsion subgroup of H²(X, 𝔾_m), and its pullback |
| 4.1 | SchemeAndStackFoundations §§0.9, 0.29 | yes | yes | `finite_presentation_limits` gives models over finite subfields; scheme Frobenius with `frobenius_naturality` |
| 4.1 | EtaleCohomologyFoundations §§F.0.4, F.10.2 | yes | yes | Frobenius étale equivalence; absolute Frobenius identity on constant coefficients; q-power pullback geometric on constants, Tate coordinate acted on by q⁻¹ |
| 4.2 | DeligneWeightsAndPurity §4.3 | yes | yes | cited in a Check: Frobenius eigenvalues on Hⁱ of smooth projective X₀ over 𝔽_q have weight i |
| 4.3 | EtaleCohomologyFoundations §§0.7, F.3 | yes | yes | j_! and the triangle j_!j^*K → K → i_*i^*K; finiteness for proper X |
| 4.3 | SchemeAndStackFoundations §§2.1, 2.11 | yes | yes | cohomology pullback with `pullback_δ`; `finite_pushforward_exact` |
| 5.1 | DeligneWeightsAndPurity §§0.12, 1.7 | yes | yes | weights unchanged under F ↦ F^r, q ↦ q^r; H¹ of a smooth projective geometrically connected curve pure of weight one |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | finiteness of levels; q-power pullback is the geometric Frobenius action |
| 5.3 | MotivesAndAlgebraicCycles §§2.7, 7.2 | yes | yes | étale realisation; Tate in codimension p as surjectivity onto G_k-invariants |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | norm along a finite field extension, Nm ∘ pr^* = [n] |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.4, 3.5, 5.1 | yes | yes | `hilbert90`; `etale_cohomology_limits`; Pic ≅ divisor classes on locally factorial X; `lineBundleNorm` with base change |
| 5.3 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | finiteness of levels; ℓ-adic realisation as limit of levels |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cycle class of a divisor is c₁ |
| Conventions (i) | SchemeAndStackFoundations §§2.1, 2.11 | yes | yes | Sheaf-cohomology pullback and Pic/H¹ comparison. |
| Conventions (ii), (v) | AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1; EtaleCohomologyFoundations §F.0.3; SchemeAndStackFoundations §§2.22, 2.26 | yes | yes | Numerical classes, twists, Brauer notation and the limit conventions. |
| 2.2 comparisons | WeilConjectures §7.12; SchemeAndStackFoundations §5.10; AlgebraicModuliForArithmeticGeometryPartII §2.12(b) | yes | yes | Finite-field surface injectivity, numerical group and torsion of numerically trivial bundles over finite-field closures. |
| 3.1 comparison | PurityForFlatCohomology §8.10 | yes | yes | Codimension-one image description, explicitly not re-planned here. |
| 4.2 comparison | MotivesAndAlgebraicCycles §7.2 | yes | yes | The roadmap distinguishes its strong property from the supplier's strong Tate predicate. |

Downstream use: §2.4's natural eigen-lift, 5 clauses: surface over algebraically closed k → Conventions (ii), §2.3; rational Kummer map → §1.2 and SchemeAndStackFoundations §2.26; curve-zero subspace → §§2.2–2.3; isomorphism with V_ℓH²(G_m) → §§1.3, 2.3; pullback and arbitrary eigenvalue → §§1.1(b), 1.2(d), 2.4(b–c). The Lean obstruction is the missing coefficient comparison and Chern class named in its docstring.

Downstream use: §5.1's bound-to-strongness theorem, 6 clauses: algebraic closure and positive Frobenius exponents → §4.1; smooth surface and smooth closed Z of dimension at most one → Conventions (ii), §5.1; relative groups and maps → §4.3, EtaleCohomologyFoundations §0.7; uniformity in t and root data → §4.4; relative eigen-lift and weight separation → §2.4, DeligneWeightsAndPurity §§0.12, 1.7; vanishing in the Tate module → §4.2 and `TauCeti.TateModule.instIsTorsionFreePadicInt`. B may depend on n; the argument only needs one uniform B for each chosen n.

Downstream use: §5.3(b)'s divisor Tate theorem, 7 clauses: finite field F and ℓ ≠ char F → §5.3; smooth projective X₀ with dimension at most two → §5.2; Excl(p) for its algebraic closure → §4.5; strongness → §§3.2, 5.1–5.2; cycle map and Galois invariants → MotivesAndAlgebraicCycles §§2.7, 7.2 and EtaleDualityAndPerverseSheaves §1.3; invariant class in N(X) → §§1.3, 4.1–4.2; descent by norm → AlgebraicModuliForArithmeticGeometryPartII §2.8 and SchemeAndStackFoundations §§2.11, 2.15, 3.4, 3.5, 5.1. The endpoint remains conditional, as the opening promises.

Overlap check: read AlgebraicModuliForArithmeticGeometryPartII (main and #3027), MinimalModelProgramDictionary (#6482), SchemeAndStackFoundations (main and #2450, #4629, #6898), PurityForFlatCohomology and DynamicalDegreesOfRationalMaps, the union of the closest-roadmap lists. Picard schemes and numerical groups belong to AlgebraicModuliForArithmeticGeometryPartII; Kummer exactness/limits to SchemeAndStackFoundations (including this PR's §2.26); generic-point Brauer injectivity to PurityForFlatCohomology. The finite-field surface numerical/homological comparison belongs to WeilConjectures §7.12, expressly acknowledged here. The other two scopes share background numerical/intersection theory, not ownership of these eigen-lifts or conditional surface reductions. The corresponding source sections were read; no second copy, dropped cited id, conflicting ownership or upward supply was found. Object searches of the board packages gave no additional owner.

Source independence: 20 passage comparisons across KLE05, OAI26TCD and OAI26lib, including definitions, proof routes, the conditional-instance descriptions, scope prose and the Lean docstring; no borrowed prose or data found. OAI26lib has 14 of 22 distinct cited file/numbered-print locators, counting each library file once and each numbered print locator once. Its file organisation and OAI26TCD's §3 were compared with the layers: independent. The dependency chain §0.1 → §2.2 → §2.3 → §2.4 and §§4.3–4.4 → §5.1 forces the mathematical order; it is not the manuscript's run from gerbes to its geometric construction. Kleiman's §§1–6 do not supply the layer arrangement.

Research link: OpenAI (2026), Lemma 3.1 and Theorem 3.11 of OAI26TCD, and OAI26lib's `strong_of_bound` connect these reductions to the divisor Tate conjecture. The README names the planned function-field BSD continuation. Kleiman (2005), §§5–6, supplies the Picard-scheme background. This records the sources and motivation, not an unconditional proof of Excl(p).

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the publication, personal-mathematics and fit tests for OAI26lib's surface targets and notions. The field is arithmetic algebraic geometry; the Picard background is KLE05, arXiv math/0504020v1. OpenAI and Kleiman do not match CBirkbeck. Native proper schemes, Picard classes and numerical triviality supply the lowest rung.

## Not verifiable

- OAI26lib was read at the cited commit; its separate Lean development was not rebuilt against these pins.
- Kleiman's published book edition was not compared; the roadmap explicitly cites the arXiv v1 text, which was read.
- DivisorClassesOnSurfacesOverFiniteFields is described as planned; no supplied text allows verification of that later function-field deduction.

## Source issues

- none

## For the human reviewers

- none
