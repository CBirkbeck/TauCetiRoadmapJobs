<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7915418633 -->
Review (codex) of 7cf1b96

Verdict: needs_changes

**Source independence:** 20 target/locator comparisons and 5 further prose comparisons with 3 sources; no copied expressive passage identified. Largest share OAI26lib, 12 of 20 distinct file-or-number locators (counting display (3.1) separately). The formal module organization and OAI26TCD contents were compared: the manuscript's rank tests, cross, bundles, pencil and interpolation sequence is not this roadmap's organization. Here 0.1 feeds 2.2, 1.3 feeds 2.4, and 2.4/3.2/4.4 feed 5.1–5.2; these Needs edges explain the mathematical order. The extra prose comparisons were the 0.1 route, 1.2 route, 2.3 route, 5.1 route and Scope's source comparison.

**Research link:** OpenAI (2026), Lemma 3.1, Theorem 3.11 and the accompanying KummerCohomology development connect these targets to the divisor Tate problem and its Brauer-order reduction. Kleiman (2005), §6, supplies the numerical Picard theory. This description rests on the opened sources and the README's stated motivation.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed surface-Tate interfaces and deductions. The subject is algebraic/arithmetic geometry; the opened manuscript and Kleiman's Picard theory establish the research connection. Schemes, numerical Picard classes, cohomology and Tate modules give direct contact with the pins; the broader variants have explicit supplier derivations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The fixed-model criterion for strongness in filed §4(b) is missing.

   A consumer with a vector fixed by one specified Frobenius power needs the filed criterion, whereas the README gives only the eventual condition on the germs. In the filed text, board issue 40654, §4(b), the T1 remark asserts that, for **each fixed model** over F, strongness is equivalent to the absence of nonzero fixed vectors for **any positive multiple** of [F : 𝔽_p]. In `packages/TwistedBundlesAndHermitianPencils/README.md`, §4.2, lines 652–660, the definition and the equivalent F_n-condition both say “for all sufficiently divisible n”; the next sentence says only that the property depends on the germs. The last bullet of §4.1, lines 614–624, concerns a Galois-fixed cohomology class and does not state the missing converse criterion for the Brauer Tate module. No other passage states it. This is a departure from the filed statement, not a claim that the eventual definition is false.

   Add the following consequence in §4.2, for every prime ℓ, using §4.1: “For any model X ≅ X₀ ×_F k, X is strong at ℓ if and only if, for every positive multiple n of [F : 𝔽_p], the fixed subgroup of (id_(X₀) × Spec σⁿ)^* on T_ℓ H²(X, 𝔾_m) is zero.” To prove the forward implication, a vector fixed at n is fixed at rn for every r ≥ 1; take rn divisible by both the eventual threshold and a threshold identifying the chosen model with the germ. The reverse implication follows immediately on that cofinal set. This also handles ℓ = p without division by p. For the test operator −1 on ℤ₃, the fixed subgroup at exponent 1 is 0 but at exponent 2 is ℤ₃; every divisibility threshold has an even multiple, so both versions correctly reject strongness. No change to the definition or to `Suggested.lean` is needed.

**Summary.** The mathematical repairs and the two supplier additions withstand the checks below. One filed statement remains absent: the criterion for strongness using every positive Frobenius power of a fixed finite-field model. This is one P2 finding about fidelity, with no small corrections or format notes; the main Lean file and the supplier addition elaborate.

## Verified sound

The package's README, Lean signature, metadata, source manifest and both additions were read. The earlier adversarial rows with actual computations were retained for untouched material; the repaired statements and the requested sample were checked again. The package is not a second folder for a roadmap already on main. No computational algorithm, sorry-valued definition, option override, upward dependency or cyclic dependency was found in the reviewed package. `metadata.toml` correctly has `topic = "math.AG"` and `core = true`.

### Previous findings and repairs

The previous report calls its findings F01–F03 in its finding paragraphs (and sometimes R01–R03 elsewhere). These refer to the same three issues.

| previous item | status | evidence in the repaired package |
|---|---|---|
| F01, omitted cochain-gerbe layer | Not repaired; settled as not actionable in this package, not re-raised | Scope says “Classes carried by cochain gerbes along a root datum are outside this roadmap” and lists existence, uniqueness, products, pullbacks, Kummer reading, relative triviality, generic-line vanishing and the pointed-gerbe comparison. The repair's reason is the absent accepted-design layer and unavailable ordered RankGapsOnThickCrosses supplier. The package index supplies no contrary package head; main and the supplied open-roadmap list supply no such owner. This remains a question for the maintainers, not a newly invented repair instruction. |
| F02, ownership of the Kummer limit | Repaired | §1.2 says “Clauses (a)–(c) below are SchemeAndStackFoundations §2.26's theorems”; §1.3 likewise cites §2.26. The addition named in `additions.json` states the transitions, exactness, strictness, finite generation, saturated kernel and rank, with its own derivation. |
| F03, missing filed specializations and narrowed definitions | Repaired as requested | §§2.2, 2.4, 3.1, 3.2 and 5.1 now have “In particular” statements with the filed hypotheses. §4.2 starts “Let X be a k-scheme and ℓ a prime”; §4.4 starts with “m ≥ 1” and defines the bound for “a prime ℓ”. Its final Check gives B = 1 when ℓ = char k. R01 concerns the separate fixed-model remark, not these repaired quantifiers. |
| C01, addition id in Needs | Explanation accepted | Needs identifies the addition by its layer and full mathematical title; the route, Dependencies and supplier contracts give §4.10 or §2.26 explicitly. Resolution against main alone cannot find an unapplied addition. Neither is an unowned prerequisite. |
| C02, changing prime in the inclusion | Repaired | Conventions (v) now has “μ_(ℓⁿ) ⊂ μ_(ℓⁿ⁺¹))” with the same prime. |
| C03, source proof status | Repaired | Scope now says “state and prove”; the relevant source files contain proof terms under the listed class inputs. It also says the source library was consulted as text, not built against the pins. |
| C04, inputs to the group-scheme route | Repaired | The §4.10 unit names miracle flatness, the regular-to-Cohen–Macaulay implication, the finite-presentation conjunct, Jacobson closed points, rational points over an algebraically closed field and descent of étaleness. |
| N01, supplier list entries | Port note retained | The additions are standalone units. Their supplier-local dependencies are 4.5–4.6 and 2.11/2.22, respectively; the port must carry the corresponding dependency/consumer entries. |
| N02, formal-library locator | Repaired | §3.2 and References cite `KummerCohomology/Birational.lean`, `br_birational`; the manifest no longer lists SurfaceStrong.lean or the unrelated EffectivePlaces files as its locators. |

### Adversarial computations

Here W denotes the curve-zero rational subspace, S the integral Chern-class span, and M integral degree-two cohomology. Values concern the stated hypotheses; excluded examples test their necessity. Inherited computations are recorded explicitly rather than replaced by “checked”.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| Conventions, root data | Spec ℚ, order 3; two complex points, order 3 | μ₃(ℚ) has 1 section, constant ℤ/3 has 3; changing the two coordinates independently gives (1,2), not a diagonal scalar | root data and locally constant units distinguished | none |
| 0.1, headline and Lean | Enriques surface, char ≠ 2; elliptic curve over ℂ; empty scheme | ω has class (0,1) in ℤ¹⁰ ⊕ ℤ/2, outside 2 Pic, while ω² = 1; E(ℂ) is divisible so m = 1; Pic(∅) = 1 so m = 1, b = 1 | uniform m is needed; no torsion-only substitution | none |
| 0.1, wrong numerical test | O(1,−1) on ℙ¹ × ℙ¹ | degree 0 on diagonal, degree 1 on a ruling; O(m,−m) is an n-th power iff n divides m | testing one curve is insufficient | none |
| 1.1, finite Kummer | Spec ℚ_p, n = 2; ℙ¹ | Pic/2 = 0, H²(μ₂) = Br[2] = ℤ/2, while Br/2 = 0; on ℙ¹ the sequence is 0 → ℤ/n → ℤ/n → 0 | torsion, not quotient, on the right | none |
| 1.1(c), addition 2.26 | ℙ¹, m = 2, n = 3 | transition ℤ/6 → ℤ/3 sends 1 to 1; inclusion ℤ/3 → ℤ/6 sends 1 to 2 | both maps have the stated Chern normalization | none |
| 1.2, exactness/strictness | Spec ℝ, ℓ = 2; ℙ¹; m = 0 | real positive levels ℤ/2 with zero transitions have limit 0 = T₂Br; on ℙ¹ ker(ℤ_ℓ → ℤ/ℓᵐ) = ℓᵐℤ_ℓ; at m = 0 both kernel and ℓ⁰M equal M | no finiteness needed for exactness or strictness | none |
| 1.2(c), addition 2.26 | Spec ℂ(t), i = 1 | ℂ(t)×/ℓⁿ = ⊕_(a∈ℂ) ℤ/ℓⁿ; the inverse limit contains ⊕_(a∈ℂ) ℤ_ℓ, of infinite rank | finiteness hypothesis matters | none |
| 1.3, addition 2.26 | Enriques at ℓ = 2; countable disjoint union of ℙ¹ | M = S = ℤ₂¹⁰ ⊕ ℤ/2 and T₂Br = 0; for the union ker κ = ∏ ℤ_ℓ but the finite linear span of ∏ ℤ misses a vector with ℤ-independent coordinates | saturation permits torsion in S; finite generation is essential | none |
| 2.1, curves | ℙ¹; two copies of ℙ¹; real pointless conic | c₁(O(1)) has trace 1; (1,−1) has total trace 0 but is nonzero in ℤ_ℓ²; the real conic's degree image is 2ℤ | sign, connectedness and algebraic closure tested | none |
| 2.2, curve detection | ℙ¹ × ℙ¹; Enriques; empty X | ruling evaluations (a,b) ↦ a and b have joint kernel 0; ω has zero rational class but nonzero integral 2-adic class; N(∅) = 0, ρ = 0 | rational injectivity and rank-zero case correct | none |
| 2.3, trace orthogonal | ℙ²; ℙ¹ × ℙ¹ | line self-pairing 1; ruling matrix [[0,1],[1,0]], determinant −1; (a−b,a+b) = 0 but (a−b,a) = −1 | one test divisor is insufficient; N ∩ N⊥ = 0 | none |
| 2.4, eigen-lift | ℙ²; product of nonisogenous elliptic curves; [m] | W = V_ℓBr = 0; on the product ρ = 2, b₂ = 6, both dimensions are 4; [m]* acts by m² on both sides, including m = 0,1 | unique lift and its equivariance agree | none |
| 3.1, generic point | real point vs complex closed point on ℙ¹_ℝ; field itself | Br(ℝ) = ℤ/2 injects through a real section, but restriction to Spec ℂ is ℤ/2 → 0; identity generic map has kernel 0 | flatness excludes the false closed-point variant | none |
| 3.2, modifications | dense open; Spec ℂ → Spec ℝ | generic restriction factors through the open, so kernel is 0; complexification has kernel ℤ/2 | isomorphism over nonempty open is essential | none |
| 4.1, Frobenius convention | ℙ¹ over 𝔽̄₂, ℓ = 3; two geometric points of Spec 𝔽_(p²) | F₁*c₁(O(1)) = 2c₁, ν₁* = 1, product 2; p-power swaps the two points and p²-power fixes both | scheme Frobenius differs from twisted geometric Galois action | none |
| 4.2, strongness and R01 | zero Tate module; α = −1 on ℤ₃ | invariants 0 in the zero module; ker(α−1) = 0, ker(α²−1) = ℤ₃; every threshold has an even multiple | eventual and all-model-power criteria agree; filed criterion omitted | R01 |
| 4.3, relative classes | (ℙ¹,{0,∞}), m = 3 in char 2; same with m = 2 | invertible case H⁰ = 0, H¹ = coker(diagonal) = ℤ/3, H² = ℤ/3; characteristic case H¹ = ℤ/2, H² = 0 | coefficient caveat correct | none |
| 4.3, directions and degeneracies | Z = ∅, Z = X; ({0}) → ({0,∞}) | j_!j* A = A or 0; pullback in relative H¹ is ℤ/m → 0 | direction and forgetful map correct | none |
| 4.4, uniform bound | t = 0; ℓ = char k; ℙ²; varying root | group at t = 0 is 0, requiring b ≥ 1; char-k case has only t = 0, so B = 1; line restriction on ℙ² is a ↦ a, kernel 0; a unit preserves the order of β | B precedes t; zero multiplier is excluded | none |
| 4.5, interface | source Exclusion, with dimension 0 or 1 target | source premise dim Y = 2 excludes these; D smooth integral of dimension 1, g isomorphic over nonempty V, and B inside the eventual-n quantifier | no unconditional exclusion theorem is asserted | none |
| 5.1, weight and torsion steps | n = 1, p = 2; n = 0; B = 3; Z = ∅ | weight-one modulus √2 differs from 2; at n = 0 both are 1; orders 1,2,3 all divide 3! = 6; H¹(∅) = 0 | invertible correction and common annihilator justified | none |
| 5.2, dimension cases | ∅ and Spec k ⊔ ℙ¹ ⊔ ℙ² | each Tate module is 0, their product is 0; for the empty scheme it is 0 | no nonempty or connectedness assumption is hidden | none |
| 5.3, descent norm | non-split quadric | Galois exchanges a,b; invariants ℚ_ℓ(a+b); Nm O(1,0) pulls back to O(1,1); averaging degree 2 is invertible in ℚ_ℓ even for ℓ = 2 | rational descent has correct scalar and direction | none |
| addition 4.10, surjectivity | 𝔾_a in char p at n = p; constant ℤ/2 at n = 2; μ_p at n = p+1 | image of [p] is {0}; image of [2] is {0}; t^(p+1) = t on μ_p | first two excluded; nonreduced case included | none |
| addition 4.10, étaleness/points | 𝔾_m at n prime to p; over ℝ, n = 2 | differential n t^(n−1) is a unit; at n = p it is 0; fibre of −1 over ℝ is Spec ℂ, with no real point | algebraic closure needed only for point divisibility | none |
| addition 4.10, repaired local route | O_(H,e), dimension d | φ(m)O = m, closed fibre k has dimension 0, miracle-flatness equality d = d + 0 | the added inputs apply at their actual hypotheses | none |

The inverse-limit proof in addition 2.26 was also checked at its crucial compatibility square: the transition on the right-hand μ_(ℓᵐ) is the identity, so the boundary images have surjective transitions. Compatible preimages therefore exist, and inclusion followed by the downward transition computes multiplication by ℓᵐ. The same proof applies to j_!μ_(ℓⁿ) because j_! is exact. The finite-generation argument uses finite coefficient-vector sets and separatedness, not a surjectivity assumption on the full cohomology tower.

### Sampled source locators

No author-marked unread locator was found. All three works in the manifest were available. The formal-library files were read at commit 25d68c0 as cached source text, not imported into the pinned development.

| targets | opened locator | comparison |
|---|---|---|
| 0.1 | KLE05 Remark 5.25, printed p. 51; Theorem 6.3, pp. 52–53; Proposition 6.12, p. 57; Remark 6.14, pp. 57–58 | The first three have the projective/normal hypotheses stated in the README. The proper generality is supplied by AlgebraicModuliForArithmeticGeometryPartII §2.5; Remark 6.14 also explains it. |
| 1.1 | OAI26lib KummerCohomology/Kummer.lean, `c1_zero_iff`, `toBr_zero_iff`, `toBr_lower` | Invertibility is `Good`; the right term is torsion; power and inclusion directions agree. |
| 1.2 | OAI26lib KummerCohomology/LimExact.lean, `toUTower_lim_surjective`, `strict`, `finite_Z_of_level` | All-degree strictness and degree-specific finiteness are separate. OAI26TCD display (3.1), p. 18, is only the surface illustration, not the general source. |
| 1.3 | OAI26lib KummerCohomology/Tate.lean, `mem_spanZ`, `mem_spanQ`, `saturated`; Strict.lean | Finite generation is in scope. The addition supplies the general argument via Krull intersection. |
| 2.1 | EtaleCohomologyFoundations §0.11; SchemeAndStackFoundations §2.16; EtaleDualityAndPerverseSheaves §1.3 | Normalized curve trace, vanishing of degree-two units cohomology, and degree of point classes provide the claims. |
| 2.2 | OAI26lib KummerCohomology/CurveDetection.lean, `curve_detect`; WeilConjectures §7.12 | Source form is an integral surface over an algebraic extension of a finite field. The general proper-field form is derived from Num finite free and 0.1; the source specialization is now retained. |
| 2.3 | OAI26TCD Lemma 3.1, p. 18; EtaleDualityAndPerverseSheaves §1.3 | Manuscript uses Hodge index. README instead uses curve detection and divisor pushforward, correctly distinguishing its route. |
| 2.4 | OAI26lib KummerCohomology/SurfaceDecomposition.lean, `orthogonal`, `surface_lift` | Source eigenvalue is q : ℕ; the README retains it and separately proves the general scalar form by naturality of the unique lift. |
| 3.1 | OAI26lib FinitelyGeneratedFields/Generic.lean, `Generic`, `Generic.brZ`; PurityForFlatCohomology §§7.4, 7.9(b) | Source class has smooth irreducible X, flat monomorphism η and prime-to-characteristic torsion. Supplier gives the broader regular integral theorem used here. |
| 3.2 | OAI26lib KummerCohomology/Birational.lean, `br_birational` | Smooth integral target, nonempty open V and isomorphism over V match the restored special case. |
| 4.1–4.2 | OAI26lib KummerCohomology/Strong.lean, `motion`, `motion_over`, `motion_comm`, `StrongTate`, `StrongTate.detect` | Germs and eventual fixed-vector condition match; no exclusion of ℓ = p in the definition. |
| 4.3–4.4 | OAI26lib SurfaceTate/CurveZero.lean, `CurveZero`, `pair`; Exclusion.lean, `absBr`, `Bound` | Curve test and ∃B ∀t ∀ζ ∀v ∃b order match. General sheaf relative groups come from the cited open–closed formalism. |
| 4.5 | OAI26lib SurfaceTate/Exclusion.lean, `Exclusion`; OAI26TCD Theorem 3.11, p. 21 | Read all four clauses of 3.11. Its lower Brauer-order bound and geometric construction are not confused with an unconditional proof of this interface. |
| 5.1–5.2 | OAI26lib KummerCohomology/SurfaceStrongProof.lean, `strong_of_bound`, `surface_piece`, instance `SurfaceStrong` | Proof terms are present under the explicit input classes. General smooth Z of dimension ≤1 is justified componentwise by the README's weight argument. |
| 5.3 | OAI26TCD proof of Lemma 3.1, p. 18; MotivesAndAlgebraicCycles §§2.7, 7.2; norm suppliers below | The norm/averaging argument agrees; 5.3 is a deduction, not an unconditional assertion of divisor Tate. |

OAI26TCD Definitions 3.2–3.3, printed p. 19, were read for the Scope description of the omitted bridge. These describe banded gerbes and pointings, rather than a construction of the cochain model.

### Suppliers and order

The following table resolves the cross-roadmap inputs of the changed sections. Paths for suppliers are `TauCetiRoadmap/<name>/README.md`; line numbers refer to the main checkout read this round. Addition-local references are resolved in the supplier, not in this package's numbering.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 1.2 | 35, 92, 186, 217 | yes | degree pairing, numerical kernel, finite free quotient |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.4, 2.5 | 389, 442, 455 | yes | proper Picard scheme, obstruction, finite-type Pic^τ |
| 0.1 | GroupSchemesOverABase §4.6 | 709 | yes | finite-type identity component and field extension |
| 0.1 | GroupSchemesOverABase §4.10 | addition | yes | connected commutative groups, n invertible |
| 0.1 | SchemeAndStackFoundations §2.11 | 5389 | yes | Hilbert 90 |
| 0.1 | EtaleCohomologyFoundations §0.9 | 1832 | yes | Kummer Chern class |
| 1.1 | SchemeAndStackFoundations §2.1 | 4650 | yes | cohomology pullback and connecting-map naturality |
| 1.1 | SchemeAndStackFoundations §2.11 | 5389 | yes | small-site Kummer and Hilbert 90 |
| 1.1 | SchemeAndStackFoundations §2.22 | 6227, 6285 | yes | finite-level Brauer sequence |
| 1.1 | SchemeAndStackFoundations §2.26 | addition | yes | both transition morphisms |
| 1.1 | EtaleCohomologyFoundations §§0.9, F.0.3 | 1832, 375 | yes | Chern normalization, pullback of twists |
| 1.2 | SchemeAndStackFoundations §2.26 | addition | yes | exactness, strictness, finite generation |
| 1.2 | EtaleCohomologyFoundations §F.3 | 1059, proper-finiteness paragraph | yes | proper schemes and invertible finite coefficients |
| 1.3 | SchemeAndStackFoundations §2.26 | addition | yes | saturated kernel and rank |
| 2.1 | EtaleCohomologyFoundations §§0.11 and F.0.3 | 1899–1916, 375–388 | yes | normalized curve duality and coefficient-reduction compatibility, with invertible coefficients |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | 1109–1117, 1132–1140 | yes | divisor class is c₁, and trace is degree on a proper smooth curve over the algebraically closed field |
| 2.1 | SchemeAndStackFoundations §2.16 | 5625–5639 | yes | H²(C, 𝔾_m) vanishes for smooth curves over an algebraically closed field |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | 35–49 | yes | every line bundle on the regular proper curve is O(D), with residue-weighted degree |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1, 1.2 | 92, 186, 217 | yes | separating curve tests and finite free Num |
| 2.2 | WeilConjectures §7.12 | 1629 | yes | restored finite-field surface comparison |
| 2.2 | SchemeAndStackFoundations §5.10 | 9817, 9841 | yes | numerical divisor finiteness |
| 2.3 | EtaleCohomologyFoundations §§0.11, F.3 and F.6 | 1899–1912, 1082–1088, 2004–2024 | yes | normalized trace, proper finite-coefficient finiteness, and Gysin projection formula; smooth projective source and target admit the graph factorization |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | 1109–1117, 1132–1148 | yes | cycle classes preserve proper pushforward and identify divisor classes with c₁ |
| 2.3 | SchemeAndStackFoundations §5.1 | 9197–9204 | yes | divisor-class/Chow comparison and Picard comparison on the locally factorial smooth surface |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | 109–112 | yes | normalization of an integral proper curve is finite birational and projective, and smooth over the perfect ground field |
| 2.4 | EtaleCohomologyFoundations §F.3 | 1059 | yes | finite-dimensional rational groups |
| 3.1 | PurityForFlatCohomology §7.4 | 2441 | yes | factorial strict henselizations |
| 3.1 | PurityForFlatCohomology §7.9 | 2608 | yes | injectivity at the generic point and torsion |
| 3.1 | SchemeAndStackFoundations §2.22 | 6227 | yes | cohomological Brauer group |
| 3.2 | §3.1 | here | yes | no extra external supplier |
| 4.1 | SchemeAndStackFoundations §§0.9 and 0.29 | 767–783, 2458–2486 | yes | finite-presentation descent of schemes and morphisms, and absolute/relative scheme Frobenius with naturality |
| 4.1 | EtaleCohomologyFoundations §§F.0.4 and F.10.2 | 423–453, 1398–1425 | yes | topological invariance and scheme/descent comparison with explicit coefficient identifications and Tate-twist compatibility |
| 4.2 | MotivesAndAlgebraicCycles §7.2 | 1449 | yes | comparison of terminology only; distinct strong Tate predicate |
| 4.3 | EtaleCohomologyFoundations §0.7 | 724 | yes | extension by zero and open–closed sequence |
| 4.3 | EtaleCohomologyFoundations §F.3 | 1059 | yes | finite constructible cohomology on proper schemes |
| 4.3 | SchemeAndStackFoundations §§2.1, 2.11 | 4650, 5389 | yes | pullback and exact finite pushforward |
| 4.3 | SchemeAndStackFoundations §2.26 | addition | yes | strictness argument after applying exact j_! |
| 4.4 | §§1.1, 1.2, 4.1, 4.3 | here | yes | no additional cross-roadmap input |
| 5.1 | DeligneWeightsAndPurity §0.12 | 274 | yes | powers of Frobenius and finite extension |
| 5.1 | DeligneWeightsAndPurity §1.7 | 532 | yes | weight one of smooth proper curve H¹ |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | 1059, 1398 | yes | finiteness and coefficient-aware Frobenius comparison |
| 5.3 | MotivesAndAlgebraicCycles §§2.7 and 7.2 | 482–486, 1449–1453 | yes | geometric étale realization and the rational codimension-one Tate predicate for smooth projective varieties with ℓ invertible |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | 523–535 | yes | norm of Picard classes for finite field extensions and its degree and base-change laws |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.5 and 5.1 | 5391–5392, 5607–5609, 7080–7088, 9197–9204 | yes | Pic = H¹(𝔾_m), descent through cohomology limits, finite-locally-free norms, and CH¹ = Pic on smooth components |
| 5.3 | EtaleCohomologyFoundations §§F.3 and F.4.2 | 1082–1088, 1470–1488 | yes | finite cohomology at each coefficient level and derived-limit comparison; finiteness makes the Milnor lim¹ term vanish |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | 1109–1117, 1132–1142 | yes | the divisor cycle map is c₁, compatible with Galois action and passage to ℚ_ℓ coefficients |
| addition 2.26 | SchemeAndStackFoundations §2.11 | 5389 | yes | Kummer and Hilbert 90 |
| addition 2.26 | SchemeAndStackFoundations §2.22 | 6227, 6285 | yes | finite-level exact sequence |
| addition 4.10 | GroupSchemesOverABase §4.5 | 633 | yes | reduced subgroup smooth over a perfect field |
| addition 4.10 | GroupSchemesOverABase §4.6 | 709 | yes | geometric connectedness and finite type |

The remaining sample's references resolve as follows: §2.1 uses EtaleCohomologyFoundations §0.11 (line 1899), EtaleDualityAndPerverseSheaves §1.3 (1073, cycle-class paragraphs 1109–1148), and SchemeAndStackFoundations §2.16 (5625). The same trace and pushforward inputs support §2.3, with EtaleCohomologyFoundations §F.6 (2004). Every morphism of the smooth projective schemes concerned has a smooth-graph factorization, so the Gysin formalism applies. §4.1 uses SchemeAndStackFoundations §§0.9, 0.29 (767, 2458) and EtaleCohomologyFoundations §§F.0.4, F.10.2 (423, 1398). §5.3 uses MotivesAndAlgebraicCycles §§2.7, 7.2 (482, 1449), AlgebraicModuliForArithmeticGeometryPartII §2.8 (523), SchemeAndStackFoundations §§2.11, 2.15, 3.5, 5.1 (5389, 5597, 7078, 9154), EtaleCohomologyFoundations §§F.3, F.4.2 (1059, 1470), and EtaleDualityAndPerverseSheaves §1.3 (1073). The finite-level inverse systems here are finite, so the Milnor correction vanishes; that correction was not discarded for arbitrary systems.

Both addition placements fit the main suppliers: SchemeAndStackFoundations Layer 2 ends with §2.25 (line 6669), and GroupSchemesOverABase Layer 4 ends with §4.9 (line 806). The two new ids are supplied in `additions.json`. Their existing sections are not rewritten.

Mechanical outputs:

```text
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
sections: 0 finding(s) against 09c836b266fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Pinned declarations and Lean

The main `Suggested.lean` elaborated successfully with exactly one warning, “declaration uses `sorry`”, at its theorem on line 62. The group-scheme declarations appended to a copy of the supplier's file also elaborate: its 25 existing admissions and the two added admissions give 27 `sorry` warnings and no errors. No library build was needed this round. No commands were left running.

`#check @` was run for all three actual target declarations. The main signature retains `[Field k]`, `[IsAlgClosed k]`, the proper structure morphism, the uniform positive m, numerical triviality and `(n : k) ≠ 0`. The addition retains local finite type and connectedness for surjectivity, smoothness for étaleness, and the invertibility condition for both. In a field `(n : k) ≠ 0` excludes n = 0 and is exactly the required invertibility. There is only one declaration in the main file: the word “morphism” in a docstring is not a second declaration.

On copies, the one-tactic alternatives `simp`, `rfl`, and `infer_instance` failed to close each of these three targets; the final goals still ask for the divisibility or the scheme morphism property. The opened library lemmas below do not give an exact one-lemma proof of these results. No padding was found.

Pinned declarations opened include:

| file at the pin | declaration and line | comparison |
|---|---|---|
| `TauCeti/AlgebraicGeometry/IntersectionNumber/NumericallyTrivial.lean` | `LineBundleClass.NumericallyTrivial`, 94; `numericallyTrivialClasses`, 147 | tests every integral closed curve, including singular curves; no divisibility theorem in its API |
| `TauCeti/Algebra/Module/Torsion/TateModule.lean` | `TateModule`, 137; `map_injective_of_injective`, 266; `instIsTorsionFreePadicInt`, 824 | generic additive Tate module, injectivity, and torsion-freeness are imported, not new targets |
| `TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean` | `Scheme.kummerSequence`, 228; `kummerSequence_shortExact`, 267 | big-site sequence; not the missing Picard-to-small-site Chern class |
| `TauCeti/RingTheory/RegularLocalRing/MiracleFlatness.lean` | `Algebra.flat_of_isCohenMacaulay`, 75 | local Noetherian CM target, regular source, dimension equality; exactly d = d + 0 in the addition |
| `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean` | `isRegularLocalRing_stalk_of_smooth`, 63 | target locally Noetherian with regular stalks; applies to Spec k |
| `TauCeti/AlgebraicGeometry/GroupScheme/Surjective/AlgClosed.lean` | `GroupScheme.surjective_of_isOpen_range`, 123 | open-image criterion, not surjectivity of multiplication by n itself |
| `Mathlib/RingTheory/Filtration.lean` | `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, 424 | finite module, Noetherian local ring, proper ideal; applies to M/S over ℤ_ℓ |
| `Mathlib/AlgebraicGeometry/Morphisms/Etale.lean` | `Etale.iff_flat_and_formallyUnramified`, 134 | includes locally finite presentation, which the repaired route now names |
| `Mathlib/AlgebraicGeometry/Morphisms/FiniteType.lean` | `LocallyOfFiniteType.jacobsonSpace`, 115 | field base is Jacobson |
| `Mathlib/Topology/JacobsonSpace.lean` | `nonempty_inter_closedPoints`, 105 | nonempty locally closed subset; applies to the closed fibre and non-étale locus |
| `Mathlib/AlgebraicGeometry/AlgClosed/Basic.lean` | `pointOfClosedPoint`, 54 | rational point above a closed point over an algebraically closed field |
| `Mathlib/CategoryTheory/MorphismProperty/Descent.lean` | `of_isPullback_of_descendsAlong`, 43 | transfers the property from the faithfully flat base change |

The headline register is 0.1, curve detection 2.2, the eigen-lift 2.4, bound ⇒ strong 5.1, exclusion ⇒ strong 5.2, and strong ⇒ divisor Tate 5.3. The first is stated in Lean. The module docstring explicitly identifies the remaining theorems and their missing small-site Kummer Chern class, coefficient pullback comparisons, relative pullback and Galois comparison. Existing big-site Kummer exactness does not supply these identifications as a few simple definitions on the required carriers. No arbitrary Prop field or stand-in replaces them.

### Ownership and downstream use

The object search included the open-roadmap search and the board index, numerical Picard theory, Tate modules, Kummer limits, curve-zero classes and multiplication on group schemes. Generic Tate-module properties belong to the pinned library; the finite-field numerical comparison belongs to WeilConjectures §7.12; the arbitrary proper Picard/Num theory belongs to AlgebraicModuliForArithmeticGeometryPartII. The package's new application is the curve-detection/eigen-lift/strongness chain. Its general Kummer limit is now placed in the foundational supplier.

Overlap check: read AlgebraicModuliForArithmeticGeometryPartII, MinimalModelProgramDictionary, DonaldsonThomasTheoryDictionary, SchemeAndStackFoundations, DynamicalDegreesOfRationalMaps and PurityForFlatCohomology; Picard schemes and numerical classes belong to AlgebraicModuliForArithmeticGeometryPartII (the surface quotient to SchemeAndStackFoundations §5.10), Kummer/Brauer foundations to SchemeAndStackFoundations, and generic-point Brauer injectivity to PurityForFlatCohomology. The dictionary and dynamical-degree scopes do not own this package's Brauer eigen-lift or strongness results. No conflicting addition id or dropped cited id was identified.

Downstream use: bound ⇒ strong, 6 clauses: algebraic closure and Frobenius germs → 4.1; smooth surface and ℓ ≠ p → Conventions and 5.1; smooth closed Z of dimension ≤1 → 4.3 and 5.1; curve-zero eigenclasses → 4.4; uniform-in-t Brauer annihilator → 4.4; zero fixed Tate vectors → 4.2, via 2.4 and the weight correction in 5.1. R01 restores the separately filed fixed-model reading of the conclusion.

Downstream use: exclusion ⇒ strong in dimension ≤2, 5 clauses: field and prime → 4.1; smooth projective possibly empty X → 5.2; exclusion with birational g and smooth curve → 4.5; injective Brauer pullback → 3.2; strongness componentwise → 4.2 and 5.1.

Downstream use: divisor Tate from strongness, 6 clauses: finite field and geometric base change → 5.3; invertible prime → 5.3; geometric ℓ-adic group and Galois action → 1.2, 4.1 and MotivesAndAlgebraicCycles §2.7; cycle map → EtaleDualityAndPerverseSheaves §1.3; algebraic span of a fixed class → 1.3 and 4.2; descent to Pic(X₀) = CH¹(X₀) → SchemeAndStackFoundations §§2.15, 3.5, 5.1 and AlgebraicModuliForArithmeticGeometryPartII §2.8.

### Filed text and additions beyond it

| filed section of board issue 40654 | package location | comparison |
|---|---|---|
| Conventions | Conventions | cohomological Br written H²(𝔾_m), roots as sheaf isomorphisms; existing-library carriers cited |
| §1(a) | 1.1 | cited: SchemeAndStackFoundations §2.22 |
| §1(b)–(c), supplier addition | 1.2–1.3 and addition 2.26 | corrected: F02; generality and saturation retained |
| §2(a)–(d) | 2.1–2.4 | corrected: F03; restored surface specializations accompany the general results |
| §3(a)–(b) | 3.1–3.2 | corrected: F03; generic flat-monomorphism and birational forms retained |
| §4(a) | 4.1 | reworded as model-independent germs |
| §4(b) | 4.2 | definition corrected: F03; fixed-model criterion NOT CARRIED: R01 |
| §4(c)–(e) | 4.3–4.5 | pairs generalized to sheaves and closed subschemes; corrected: F03 for m and ℓ; exclusion remains a hypothesis |
| §5(a)–(b) | 5.1–5.2 | corrected: F03; same deduction and source status |
| §6(a)–(d), bridge and relative-gerbe addition | Scope | NOT CARRIED: absent from accepted design; previous F01 settled as not actionable, not re-raised |

Filed text: 6 numbered sections compared, together with the conventions; departures: R01 (the previously settled F01 omission remains recorded above).

Beyond the filed text: uniform divisibility over arbitrary algebraically closed fields, the general proper-scheme curve-detection theorem, scalar eigen-lifts, all-prime regular-scheme injectivity, general relative sheaf coefficients, the componentwise form of 5.1, and the rational divisor-descent deduction 5.3. The group-scheme addition supplies the divisibility input; the new Kummer addition restores the filed ownership rather than introducing a second owner.

Source independence: 20 target/locator comparisons and 5 further prose comparisons with 3 sources; no copied expressive passage identified. Largest share OAI26lib, 12 of 20 distinct file-or-number locators (counting display (3.1) separately). The formal module organization and OAI26TCD contents were compared: the manuscript's rank tests, cross, bundles, pencil and interpolation sequence is not this roadmap's organization. Here 0.1 feeds 2.2, 1.3 feeds 2.4, and 2.4/3.2/4.4 feed 5.1–5.2; these Needs edges explain the mathematical order. The extra prose comparisons were the 0.1 route, 1.2 route, 2.3 route, 5.1 route and Scope's source comparison.

Research link: OpenAI (2026), Lemma 3.1, Theorem 3.11 and the accompanying KummerCohomology development connect these targets to the divisor Tate problem and its Brauer-order reduction. Kleiman (2005), §6, supplies the numerical Picard theory. This description rests on the opened sources and the README's stated motivation.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's unrefereed surface-Tate interfaces and deductions. The subject is algebraic/arithmetic geometry; the opened manuscript and Kleiman's Picard theory establish the research connection. Schemes, numerical Picard classes, cohomology and Tate modules give direct contact with the pins; the broader variants have explicit supplier derivations.

## Not verifiable

- The external formal library was read as text, not built. Its proof-status comparison establishes the presence of proof terms under class inputs, not an independent kernel check of that repository.
- KLE05 was checked in arXiv v1 with its printed numbering. The manifest explicitly does not claim that the published book chapter's numbering was checked.
- The unavailable planned cochain-gerbe supplier and continuations cannot be used to check their intended downstream Lean interfaces; this is the settled F01 issue, not a new unowned input to the retained Layers 0–5.
- LeanSearch returned no usable search result for the principal signature. The object search and opened declarations, not that failed search, support the duplication comparison.

Automatic checks set aside as false positives: the missing main sections SchemeAndStackFoundations §2.26 and GroupSchemesOverABase §4.10 are supplied by the two package additions; “morphism” is docstring prose, not a declaration.

## Source issues

- none

## For the human reviewers

- The omission of filed §6 remains settled as not actionable in this package. The Scope paragraph assigns its cochain-gerbe material to a planned Part IV; the owners of the filing must resolve that placement when its supplier is available.
- The external OpenAI formalization was inspected as text only. No declaration in the retained Lean file was identified as a literal reuse of its name, binders and statement; the source manifest records the repository's Apache-2.0 claim.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7cf1b96e4698259069a9e1d1777b9c6777466165", "job": "REV-PKG-TwistedBundlesAndHermitianPencils~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
