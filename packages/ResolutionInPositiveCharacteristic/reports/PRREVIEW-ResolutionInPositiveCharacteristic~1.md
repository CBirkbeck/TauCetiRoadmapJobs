# Review of ResolutionInPositiveCharacteristic (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** Accepted: no findings. The statements, routes and Checks of the roadmap's 25 sections and of the eight supplier sections it adds held up under the adversarial pass, the sampled locators match the formal library at commit 25d68c0, Jannsen and the Stacks Project, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections (a Check of 5.3 that needs the chart to be smooth off its marking, a sentence of Scope and ownership on characteristic zero, an unused locality hypothesis in IntegralClosureOfIdealsAndReductionsPartII §6.8(b), and the id SchemeAndStackFoundations §0.32, which two other open pull requests also add) and no format notes. One licence fact is left for the human reviewers.

## C01 — The one-chart Check of 5.3 is an envelope only when the chart is smooth off its marking

As written, the Check claims that for any single chart A and marking a the pair B = A[a·t_∗][t₀, t₀′], b = B·t₀′·ε(a) is an envelope (README line 406). The last clause of the definition, B smooth off b, fails when A is not smooth off a. Take A = k[t², t³] and a = A: then B = A[t_∗, t₀, t₀′], b = B·t₀′, and the localisation of B at 𝔪B (𝔪 the singular point) inverts t₀′ but is faithfully flat over the cusp's local ring, so it is not regular and not formally smooth. The reference to "n = 0 in step 4" suggests that the existence statement's hypothesis is meant. Would "For ι = {0} with chart A smooth off its marking a" say so?

## C02 — Scope and ownership puts characteristic zero outside the roadmap, although its implications hold over every perfect field

Under "Not in this roadmap" (line 850) the text lists "characteristic zero, which is ResolutionOfSingularitiesCharacteristicZero's and WeightedResolutionCharacteristicZero's". However, 7.2, 8.1 and Layer 9 are stated over every perfect field (line 5), and the same section says that GAR_k "over a perfect field of any characteristic gives (R)_k over that field" (line 853). The other roadmaps own resolution in characteristic zero as a theorem, not the characteristic. A wording such as "resolution in characteristic zero as an unconditional theorem, which is …" would match the rest.

## C03 — IntegralClosureOfIdealsAndReductionsPartII §6.8(b) assumes R local, but neither the statement nor its route uses this

The route of (b) shows that R[M_j t_j] = R[g_j t_j] for any subring R ⊇ A of K with R·M_j = R·g_j and g_j ≠ 0. Locality plays no part, and the g_j t_j are algebraically independent over K. For example, R = A = M = k[x] with g = 1 gives R[Mt] = R[t] with R not local. Both consumers (5.3 step 7 and 5.5) apply it to local rings, so the hypothesis narrows the supplier's statement to this roadmap's use. Dropping "local" would state it in the supplier's generality.

## C04 — SchemeAndStackFoundations §0.32 is also added by two other open pull requests

The open pull requests #4629 (G-rings under strict henselization) and #7685 (fibres and direct images along finite locally free morphisms) each add a section §0.32 to SchemeAndStackFoundations. Their subjects differ from the flat monomorphisms here. Whichever of them merges second renumbers its addition and its citations.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 integrally closed ideal sheaves | (x², y²) on 𝔸²; (x, y)ⁿ; I = 0 on integral X | xy root of T² − x²y², x²y² ∈ I², xy ∉ I; ni ≤ i·ord f gives ord f ≥ n | holds | none |
| 2.2(a), (b) Rees-chart blow-ups | I = O_X; 𝔸², (x, y), T = local ring at origin / chart k[x, y/x]; I = 0, T = k | Proj R[t] = Spec R; I·T non-principal vs (x); Proj of k in degree 0 empty while 0 is principal | holds; I(U) ≠ 0 needed | none |
| 2.3 (R)_k | regular X, a = O_X; y² = x^p − t over 𝔽_p(t); cusp | identity, r = 0; m = (y) regular, 2y = p·x^(p−1) = 0; aⁿ = t^(2n)k[t], integrally closed | holds; perfectness needed | none |
| 3.1(a)–(c) | R = k[x], M = span{x, x² + 1}; M = 0; N = 0 | R·M = R, ax + b(x² + 1) constant only for a = b = 0; 0 principal, never a unit | locality and nonzero needed | none |
| 3.3 smooth off, resolving | cusp: a = (t², t³) vs A·t²; y² = x^p − t | charts k[t], k[t^±1], cut ideal (t²); chart of A·t² is A, singular; base change y² = (x − s)^p not regular | holds | none |
| 4.1 gradings | J = ∅; (x + y²) ⊆ k[x, y] | ℕ^∅ = {0}, P₀ = A; x ∉ (x + y²) | holds | none |
| 4.2 GAR_k | a = A; a = (x, y) ⊆ k[x, y]; cusp, J = ∅ | points = local localisations; chart k[x, y/x], cut ideal (x); (t², t³) resolves, (t²) does not | holds | none |
| 5.2 total-coordinate systems | ℙ¹, V₀ = span{1, x}, V₁ = span{1, y} | D₀₁ = x·k[x], F₀₁ = x⁻¹·k[x], product k[x]; D₀₁, D₁₁ unit over k[x^±1] | holds | none |
| 5.3 one-chart Check | A = k[x], a = (x); A = k[t², t³], a = A | k[x]: B smooth off b; cusp: B_{𝔪B} contains t₀′⁻¹, not regular | needs A smooth off a | C01 |
| 5.4–5.5 centres, lift, descent | one chart k[x], H = x·B; lift at origin | I = x²k[x] exponent 1, I′ = x·k[x] exponent 0; S ∩ ε(K) = ε(R) by evaluation at 1 | holds | none |
| 1.1 monomial descent | cusp in k[t]_(t); 𝔞 = R′ | m′R = (t²) monomial, m′ not principal; n = 0 | retraction needed | none |
| 6.1 realisations | ℙ¹; line with doubled origin | (k[x], k[x⁻¹]); k[x]_(x) has two centres | separatedness needed | none |
| 6.2 ideal sheaves as markings | points 0, {0, ∞} of ℙ¹; (x·k[x], (x⁻¹ − 1)k[x⁻¹]) | (xk[x], k[x⁻¹]), (xk[x], x⁻¹k[x⁻¹]); disagree at x = 1 | holds | none |
| 7.1 principalisation | regular X, a = O_X; cusp | marking (A_i), I = O_X; I = a | holds | none |
| 7.2 GAR_k ⇒ (R)_k | 𝔸², a = (x, y), B = {(x, y²)} or {(x)} | c = (x², xy², xy, y³), V(c) = {0}; c = (x², xy), V(c) = V(x) ≠ V(a) | holds; V(b) ⊆ V(a) needed | none |
| 8.1 (R)_k ⇒ (R₀)_k | smooth X, U = X; y²z = x³ | a = O_X, Y = X; cusp only singular point, [0:1:0] smooth, blow-up ℙ¹ | holds | none |
| 8.2 very ample sheaf | identity of ℙ¹; conic; n = 0 | O not very ample (V → Γ(O) = k constant); i*O(1) = O(2); P(O_S) = S | holds | none |
| 9.1 regular locus, flat monos | smooth X; inclusion of regular locus | U = X; i open immersion | holds | none |
| 9.2(a), (c) models | g = id; B = ℙ¹, X = ℙ¹_K; B = Spec k; X = Spec 𝔽_(p²)(t) | Z = X; dim Y = 2 = 1 + 1; K = k forces dim Y = dim X; 𝔽_(p²) ⊗ 𝔽_(p²) has idempotent | holds; dim B = 1 and geometric connectedness needed | none |
| 9.3 models, valuation lifts | K = k; cusp, R = k[[t]], v = (t², t³) | X = Spec k; f finite, (f, [1 : t]) proper immersion, w = t | holds | none |
| 9.4 compactification, (RS)_k | X projective; 𝔸¹, 𝔸¹ ∖ {0}; X empty in (e) | a = O_X, Y = X; boundaries {∞}, {0, ∞}; Proj ℤ = ∅ | holds | none |
| Scope and ownership, characteristic | k = ℚ | 7.2, 8.1, 9.x apply over ℚ; text says characteristic zero is outside | wording | C02 |
| IntegralClosure…PartII §6.8 | A = R = M = k[x], g = 1 | R[Mt] = R[t], R not local | locality unused | C03 |
| IntegralClosure…PartII §6.9, §10.4 | k[ε]/(ε²); (x², y²); k[x, y, z]/(xz − y²), M = A + A·x/y | (ε) ≠ 0 = 𝔦^d; x^(2d−1)y integral, not in 𝔦^d; (A : M) = (y, z), v(x/y) = −1 | holds | none |
| SchemeAndStackFoundations §4.26 | (y² − x³), (xy(x + y)); D = {0, 1}, M = {(x²(x − 1))} | generator in m²; three primes, two parameters; (x²(x−1)) no power of (x(x−1)) | holds | none |
| SchemeAndStackFoundations §0.32 | x ↦ x² on 𝔸¹; origin Spec k → 𝔸¹ | x·g(x²) = f(x²) parity contradiction; k[x]_(x) → k not injective | flat and mono needed | C04 (id only) |
| LocalUniformization §§0.5, 2.6 | doubled origin; order valuation of k[x, y/x]_(x, y/x); M = A + A·y/x | two centres; V of dim 1 dominates R₀ of dim 2, not a point; y/x ∉ A_(x,y) | holds | none |
| StableReduction §2.9 | ⊔ₙ ℙⁿ over ⊔ₙ Spec k; 𝔸¹; I = ∅ | projective, not H-projective; not proper; empty scheme H-projective | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | added here | yes: (a) prime, non-associate parameters | |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes: integral closure of an ideal | |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, line 171 | yes: closedness is local | |
| 2.3, 3.3, 7.1, 7.2, 9.4 | SchemeAndStackFoundations §4.26 | added here | yes: monomial ideal of a local ring (3.3 resolving clause, 7.1 step 6); SNC(D, M), (b)–(d) | |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization §2.6 | added here | yes: (a)–(f) | |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | added here | yes: (a), (b) | |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | added here | yes: (a), (b) | C03 |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | added here | yes: (b) | |
| 5.6, 7.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | |
| 6.1, 6.2, 6.3, 7.1 | LocalUniformization §0.5 | added here | yes: (a)–(c) | |
| 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes: localisation | |
| 8.1, 8.2, 9.1, 9.2, 9.3, 9.4 | StableReduction §2.9 | added here | yes: (a)–(e); 9.2 and 9.3 use the definitions and (a)–(c) | |
| 8.2 | StableReduction §2.5 | main, line 477 | yes: relative Proj, base change, twists | |
| 8.2 | AlgebraicModuliForArithmeticGeometry §§1.1, 1.4 | main, lines 123, 516 | yes: P_S(E), O(1), Definition 01VM | |
| 9.1, 9.2 | SchemeAndStackFoundations §0.32 | added here | yes | C04 |
| 9.2 | SchemeAndStackFoundations §0.8 | main, line 699 | yes: flat_over_dedekind | |
| 9.2 | SchemeAndStackFoundations §4.9 | main, line 7744 | yes: Zariski connectedness | |
| §4.26 (addition) | SchemeAndStackFoundations §4.17 | main, line 8509 | yes | own section |
| §0.5 / §2.6 (additions) | LocalUniformization §0.1 / §2.1 | main, lines 134, 423 | yes | own sections |
| §6.8 / §6.9 (additions) | IntegralClosure…PartII §6.3; IntegralClosure…Reductions §1.1 | main, line 320; line 68 | yes | |
| §2.9 (addition) | StableReduction §2.5 | main | yes | own section |

Downstream use: (R₀)_k of 8.1, consumed by DivisorClassesOnSurfacesOverFiniteFields, 8 clauses: perfect k → Mathlib `PerfectField`; X integral → Mathlib `IsIntegral`; projective over k → Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver` (StableReduction §2.9(c)); U nonempty open smooth over k → Mathlib `Smooth`; Y integral → Mathlib; Y smooth over k → Mathlib `Smooth`; f H-projective → StableReduction §2.9 (`IsHProjective` here); dominant and iso over U → Mathlib `IsDominant`, `IsIso` of the restriction.
Downstream use: GAR_k ⇒ (R)_k of 7.2, 12 clauses: X integral, separated, finite type → Mathlib; a ≠ 0 with support → Mathlib `IdealSheafData`; regular off V(a) → Mathlib `IsRegularLocalRing`; finite B in V(a) → `Finset`; V(I) = V(a) → Mathlib support; blow-up → Tau Ceti `blowupToBase` (2.2); LR → 2.3, smoothness Mathlib, SNC SchemeAndStackFoundations §4.26(d) with Tau Ceti `SNCData`; powers closed → 2.1; GAR_k carriers → Mathlib `Subalgebra`, `IsFractionRing`; grading, homogeneous spans → 4.1; smooth off → 3.3; resolving → 3.3 with LocalUniformization §2.6 and SchemeAndStackFoundations §4.26.
Downstream use: (RS)_k of 9.4(b), consumed by LogicAndDefinabilityInNumberTheoryPartII (Conventions, RS(𝔽₂)), 7 clauses: integral proper X → Mathlib `IsProper`; proper birational → Mathlib `IsProper`, `Dense`, `IsIso` of restriction; X̃ smooth → Mathlib; affine smooth U → Mathlib `IsAffine`, `Smooth`; open immersion over k → Mathlib; X smooth projective → Tau Ceti `IsProjectiveOver`; boundary → Tau Ceti `IsSNCSupport`. All three are stated in `Suggested.lean`.

Overlap check: read NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, SchemeAndStackFoundations (main and the heads of #4629, #7673, #7685), AdicCoefficientsAndComparisonsPartII, LocalUniformization, NashBlowups, WeightedBlowUps, and K3SurfacesAndSymplecticBoundedness (the one other text using "H-projective", in a Check); nothing shared, except the id SchemeAndStackFoundations §0.32 (C04).

- Locators: all 15 sampled targets checked against OAI26lib at commit 25d68c0 (26 files read, every named declaration present and matching, e.g. `SupportedLogResolution` OAI26lib line 98, `affine_resolution`, `Available`, `smooth_compactify`), Jan16 Definition 4.18 (printed pp. 39–40, Jan16 line 1889) and §2 p. 14 (Jan16 line 642), Stacks 01VM (Definition 39.1, p. 86, Stacks line 3919), 01VW, 01W8, 01W9, 01WC, 01WE, 01WF (Stacks lines 4233–4716).
- Library: about 110 cited Mathlib and Tau Ceti declarations elaborated by `#check @` at the pins with no error; statements of `isProjectiveOver_blowup`, `mem_smoothLocus_of_isRegularLocalRing_stalk`, `IsTransverse.exists_stalkIdeal_eq_span`, `ext_of_isDominant_of_isSeparated`, `GeometricallyConnected.comp` compared with their uses.
- Cross-roadmap citations: 21 rows above resolved on main and in the added sections; the cited RoSC0 §§5.1, 5.5, 6.1, 6.2, 7.15, SchemeAndStackFoundations §4.19, LogicAndDefinabilityInNumberTheoryPartII §1.3b and Conventions, AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 also exist and say what is claimed.
- Automatic checks: all passed. Dependency check output `depcheck: 69 roadmaps, 253 edges, 0 problem(s)`; section check output `sections: 0 finding(s) against 18fd259ddd45`.
- Elaboration: `Suggested.lean` elaborates in 12 s with 12 `sorry` warnings and nothing else; `#check @` of all 35 declarations matches the README statements; a one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 12 theorems.
- Supplier additions: the change in the four supplier folders consists only of the eight new sections, at the ends of their layers; no list line, record line or gap added; none is stated at the pins (searched Mathlib `FlatMono`, Tau Ceti colon localisation `map_colon_localized'`, which concerns colon ideals, not fractional colons).
- Filed text: 13 sections compared; departures: none (§7 is carried by 5.2–5.5 and the stronger 5.6; additions to other roadmaps stand as the eight new sections or as Tau Ceti citations). Beyond the filed text: 9.4(a)–(b), 2.2(a) in Lean, StableReduction §2.9(d), IntegralClosure…PartII §6.9(a).
- Venue: Jannsen's paper read at the publisher (Annals of Mathematics 183 (2016), no. 1, 1–71); arXiv v2 numbering used.

Source independence: 22 passages compared with 3 sources (OAI26lib docstrings and definitions, Jan16 Definition 4.18 and §2, Stacks 01VM, 01VW, 01W8), none shared beyond the wording the mathematics forces; largest share OAI26lib, 44 of 55 locators; arrangement compared with the module tree of OAI26lib (LA, RES, CF, RES/Graded, RES/Atlas, FFR): independent, the order of Layers 3→4→5→7, 6→7, 2.3→8.1→9 being forced by the Needs lines.
Research link: the headline implications reduce resolution of singularities over a perfect field, Hironaka's theorem in characteristic zero and open in positive characteristic in higher dimension, to one graded statement; 9.4(b) gives Jannsen's hypothesis (RS)_k for Hasse principles of higher-dimensional fields (Jannsen 2016, Definition 4.18); README Summary and 9.4, and Jan16 p. 40.
Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published and personal mathematics and importance for 7.2, 8.1, 9.1–9.3, 9.4(c): openai/math lean/OAI at 25d68c0, its FunctionFieldBSD resolution input, consumed by the Tate-divisor route built on its tensor geometry. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), publisher's page.

## Not verifiable

- That the OAI26lib terms build: the library was read as text at commit 25d68c0 and not built, as the roadmap itself relies on no build.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `IsGrading` and `IsIntegrallyClosedIdeal` agree in name and statement with OAI26lib's `IsGrading` (lean/OAI/AlgebraicGeometry/Resolution/Graded/Basic.lean) and `IsIntegrallyClosedIdeal` (lean/OAI/RingTheory/IdealClosure.lean); `Resolves` shares its name and content. openai/math is Apache-2.0.
