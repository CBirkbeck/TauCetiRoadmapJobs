<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36923#issuecomment-7797061475 -->
Review (claude) of 69e53bb

Verdict: needs_changes

**Source independence:** 26 passages compared with 2 sources (the 15 sampled sections against the 24 files they name, the nine rewritten source lines, the axioms of 4.1 and the definition of 4.4 against the source's structures, the route of 6.2(b) against the proof of KL97, Lemma 2.4.2), none shared beyond what the mathematics forces: AAC26 is Lean code without prose, and the three axioms of 4.1 are formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26's folders: independent (the files of CAT0Geometry serve Layers 1–5, 9 and 10, those of L2Filtrations Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the Needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

**Research link:** The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's ultralimit headline claims coordinatewise box sums without the cone structures and the base-point hypothesis of 6.3(b)

   The Summary lists the headline statements, and the package stage will state them from that list; this one cannot be stated as written. In the Summary, the bullet "Ultralimits" (line 16) reads: "For every ultrafilter on every index set, a rescaled ultralimit of Hadamard spaces is a Hadamard space. Its geodesic points and box sums are taken coordinatewise." A box sum needs a cone structure, and 6.3(b) assumes more than that: "Let every X_i be a Hadamard space with a cone structure, with o_i = 0_i."

   The second hypothesis is not decoration. Take X_i = ℝ with its usual cone structure for i ∈ ℕ, s_i = 1, a nonprincipal ultrafilter, and base points o_i = i. The family x = (i)_i is admissible, since d(x_i, o_i) = 0. But x_i ⊞ x_i = 2i has d(2i, o_i) = i, which is unbounded on every member of the ultrafilter, so (x_i ⊞ x_i)_i is not admissible and has no class in X_𝒰. The same instance shows that a·[x] = [(a·x_i)] is not defined there. So with cone structures on the factors and base points elsewhere, the sentence of the Summary is false; 6.3(b) itself is correct (with o_i = 0_i, d(a·x_i, 0_i) = a‖x_i‖ keeps the family admissible, and I recomputed its three formulas).

   The smallest change: in the Summary write, for example, "Its geodesic points are taken coordinatewise; if the factors carry cone structures and the base points are their cone points, so are its scaling and box sums." On the instance above the added hypothesis fails (o_i = i ≠ 0), as it should. 6.3 needs no change. The first sentence of the bullet and the clause on geodesic points agree with 6.3(a).

**Summary.** The design needs one change before it is accepted: the Summary's headline on ultralimits says that box sums of a rescaled ultralimit of Hadamard spaces are taken coordinatewise, without the two hypotheses under which 6.3(b) proves it (cone structures on the factors, and base points at the cone points); with other base points the coordinatewise family is not even a point of the ultralimit. All five remarks of the previous round are repaired, and every statement, route and Check held when recomputed, as did the sampled source locators, the library names and the supplier citations. There are one small correction and two format notes, none blocking.

## C01 — `SeparationQuotient` is not defined in the file the supplier contracts name

In "From Mathlib" (line 1281) the contracts list `SeparationQuotient` and `SeparationQuotient.instMetricSpace` under `Mathlib/Topology/MetricSpace/Basic.lean`. At the pin that file has the metric instance (`SeparationQuotient.instMetricSpace`, with `SeparationQuotient.dist_mk`), but the type itself is defined in `Mathlib/Topology/Defs/Filter.lean` (`def SeparationQuotient := Quotient (inseparableSetoid X)`). A reader who opens the named file for the definition does not find it. Name both files, each with its declaration.

## N01 — "Decreasing" and "increasing" are used in the weak sense without saying so

4.3(b) calls t ↦ d(x ⊞ t·v, y ⊞ t·v) decreasing, and its own Check has it constant in inner product spaces; 8.1(c) uses the zero function as an increasing φ; 10.2(a) calls f decreasing where it can be constant. One line in the Conventions ("increasing and decreasing are meant weakly") would settle it.

## N02 — The constant C of 8.2(e) has no sign

8.2(e) (line 889) concludes "C^(1/2)-Lipschitz" for a C that the sentence does not restrict. Base 3.4, which it rests on, says "there is C ≥ 0"; say the same here.

## Questions for the author

- The Scope of ContinuousRankLatticesAndFiltrations hands this roadmap "ultralimits of filtrations". What is stated here is the ultralimit of the cones 𝔉(L_i) as a Hadamard cone (6.3(b) with 7.2), and that the metric of the base's ultraproduct of lattices is an instance of 6.2. No statement compares the ultralimit of the 𝔉(L_i) with 𝔉 of the ultraproduct lattice of base 11.4. The statement this roadmap was planned from asks only for rescaled ultralimits, so nothing is missing against it; is such a comparison needed by a later roadmap, and if so, which one will own it?

## Repairs of the previous round

| previous remark | state | the repaired passage |
| --- | --- | --- |
| F01 (P2), Check "Sign convention" of 3.1 gave cs | repaired | "b_γ(γ(s)) = c²s, since f_t(γ(s)) = (c²t² − c²(t − s)²)/(2t) = c²s − c²s²/(2t). Under the other common convention the limit would be −c²s. For γ(t) = 2t on ℝ this is b_γ(2s) = 4s" |
| C01, source lines locating less than the statements | repaired | 5.2: "which has the group-orbit form; the weighted bound for a finite family follows by the route above"; 10.1: "which have the inequality and the upper bound S ≤ x_a of the equality case"; likewise 4.3, 4.4, 5.1, 5.3, 6.2, 7.3, 10.3 (each checked against the file, below) |
| C02, third condition of 10.3(b) | repaired | 10.3(b): "The first two properties already determine h and imply the third."; Summary: "The first two conditions already determine h." |
| N01, the numbering §§15–22 | repaired | "The statement this roadmap was planned from numbers its material §§15–22, continuing the numbering §§1–14 of the statement ContinuousRankLatticesAndFiltrations was planned from" |
| N02, two wordings | repaired | 3.1, tripod: "from the point at distance s on a leg other than γ's, through o, to the point at distance s on γ's leg, b_γ runs linearly from −s to s"; 8.1: "the Euclidean metric divided by √2, whose squared distance is ((u − u′)² + (v − v′)²)/2" |

The pattern of the old F01 (a value off by a factor of the speed) was looked for in every mention of b_γ: the Conventions, 3.1(a)–(c) with its five Checks and 4.1(e) all give c²s. The pattern of the old C01 was checked on the nine rewritten source lines. The pattern "Summary against its section" gave R01; the other Summary bullets carry the hypotheses of their sections.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1, 3.1, 3.3 | yes | yes | Pythagoras needs no completeness |
| 2.2 | CATZeroSpaces 3.2, 3.3, 3.4 | yes | yes | variance inequality with c = Σw = 1; the remark "nearest points move by at most the distance of the points projected" |
| 2.3 | CATZeroSpaces 3.3, 4.1, 4.2 | yes | yes | complete CAT(0) metric space, nonempty bounded set |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak at (z, 0, x, y), recomputed |
| 4.2, 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 5.1, 5.3 | CATZeroSpaces 1.3, 3.3 | yes | yes | quadrilateral inequality in CAT(0) pseudometric spaces; ultrametric case in its Checks |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product, convex subsets, the L¹ Check |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head, a new roadmap) | yes | `Rescaled c X` with metric c·d; the identification a dilation of ratio c; complete exactly when X is |
| 6.2 (Check) | base 11.4 | yes | yes | total ranks bounded on a member of 𝒰; a ~ b when lim rd = 0 |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes | yes | 5.1(c); 7.2(a), (c); 8.3 for finite-step x, y and every z |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 3.3(a), (b); 6.4(a) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 3.4 covers both the rank-preserving and the controlled case; 12.1: preserves rel, meets, mass |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d) |
| 9.2 | base 1.3, 4.3, 8.1 | yes | yes | 4.3(e); 8.1(a), (b), (c) |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | |
| 10.2 | base 1.3 | yes | yes | (b), (c) |
| 10.3 (changed) | base 1.3, 3.1, 3.2, 8.1 | yes | yes | 3.1: rank function tends to val(⊤) at −∞; 8.1(c): the Hölder bound; the definition of ID_deg at the head of Layer 8 |
| Conventions (changed) | base, Conventions table of §§1–14 | yes | yes | |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.1, 2.4, Layer 3; base 4.4, 3.3, 8.3, 11.4 | yes | yes | |

"base" is ContinuousRankLatticesAndFiltrations, read as the accepted design on the board's main branch (`packages/ContinuousRankLatticesAndFiltrations/design/README.md`). CATZeroSpaces was read on the roadmap repository's main branch.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimits | X_i = ℝ, s_i = 1, o_i = i, x = (i) | d(x_i, o_i) = 0; d(x_i ⊞ x_i, o_i) = d(2i, i) = i, unbounded | false without o_i = 0_i | R01 |
| 1.2 (sampled) | algebra; ℚ²; circle of length 4 | d(y_n, m_n)² ≤ D_n²/2 − D_n²/4; limit of the bound (D²/4 + D²/4)/2 − D²/4 = 0; circle: 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 fails | true | none |
| 2.3 | reflection of ℝ, y = 3; ℤ on ℝ; G trivial | (1/2)(d(q, 3)² + d(q, −3)²) = d(q, 3)² at q = 0; radius at x ≤ r gives d(c, x) ≤ r: 3 ≤ 6; Fix = X | true | none |
| 3.1 (sampled, changed Checks) | c = 0, 1, 2; tripod | f_t = c(u − D_u)(u + D_u)/(2u); f_t(γ(s)) → 0, s, 4s; reparametrised ray: ξ·f_(ξt); (c): c²t − 2f_t − (c²t − c²) = c² − 2f_t; tripod: −s − s²/(2t) → −s; r − s along the segment through o; −dist to o between two other legs | true | none |
| 4.1 (sampled) | algebra; sup norm; a·x = a²x | a·0 = (a·0)·x = 0; ⟨a·x, y⟩ ≥ a⟨x, y⟩ and a²⟨x, y⟩ ≥ a⟨y, a·x⟩; sup norm 1/8 ≠ 1/4; f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t) | true | none |
| 4.2 (sampled, headline) | algebra; tripod cone | d(2·m, x)² = 2‖m‖² − ‖x‖² + d²/2; d(x, x ⊞ y)² = ‖y‖²; d(x, w)² ≤ t²d²; tripod 1 = 1 + 4 − 4, −3 ≤ −1 | true | none |
| 4.3 | tripod cone; half-line | minimum of ‖z‖² + a²‖p‖² − 2a⟨z, p⟩ at a = 1; x ⊞ t·v = (1 + t)·p_τ(x, v); factor (1 − τ)/(1 − σ); tripod 2(1 − t) for t ≤ 1, 0 after | true | N01 on a word |
| 4.4 (sampled) | algebra; tripod cone; (0, ∞) | ‖w‖² = ‖w′‖² = ⟨w, w′⟩ = Σ‖·‖² + 2Σ⟨·,·⟩; d(x ⊞ z, y ⊞ z)² = ‖x‖² + ‖y‖² − 2⟨x, y⟩; tripod 0 ≠ −2 | true | none |
| 4.5, 4.6 (headline) | algebra; tripod cone | ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨u, x′ ⊞ y′⟩ = −‖x‖² − 2⟨x, y⟩ − ‖y‖² = −‖u‖²; g = −2s on leg 3 | true | none |
| 5.1 (sampled, headline) | q = 0, 1, 2; ℓ¹ square; ultrametric | step: each diagonal once, each last-coordinate edge once; 8 = 8; 16 > 8; 2 ≤ 8 | true | none |
| 5.2 (sampled) | ℝ, z = (0, 1); reflection | a_(k+1) ≤ (1 − t)²a_k + t²V; V(k + 2)/(k + 2)²; 1/8 = V/2; 9/2 | true | none |
| 5.3 (sampled, headline) | axes of ℝ² | d(u, p′)² ≤ d(u, p)² + d(u, v)² + (d(p, p′)² + d(p′, v)² − d(p, v)²); a² + e² on both sides | true | none |
| 6.1 (sampled) | ι empty; one factor | d² ≤ Σ(a_i + b_i)² ≤ d²/2 + 2·(d²/4) forces a_i = b_i = d_i/2; CN scales by c² | true | none |
| 6.2 | ℚ on ℕ; principal at ℚ; s_i = 0 | abs(s_i)·d(u^n_i, v_i) ≤ Σ_(k≥n) 2^(−k) on B_n; ℝ; ℚ; one point; not `CountableInterFilter` ⇔ a sequence of members with empty intersection | true | none |
| 6.3 (sampled, headline) | ℝⁿ, s_i = 1/i; tripod cone, principal | d(o_i, p_t) ≤ d(o_i, x_i) + d(x_i, y_i); d(a·x_i, 0_i) = a‖x_i‖; pairing lim s_i²⟨x_i, y_i⟩ | true | R01 for the Summary only |
| 7.1 | two and three lines of K² | d(x, m)² = (M(x,x) + M(y,y) − 2M(x,y))/4 = 1/4; CN gap M(z, w) − M(z,x) − M(z,y) = 1/2 | true | none |
| 7.2, 7.3 (sampled, headline) | K²; L²[0, 1]; total rank 0 | x ∗ y = const_1 for two lines; 1 = 1/2 + 1/2 + 0; 1/3 + 1/4 both sides | true | none |
| 8.1 | const_0, const_δ; uniform variable; x = 1_ℓ | {t < s − δ} a union of null sets over rational a; d = δ·val(⊤)^(1/2); 1/(3n²); ((u − u′)² + (v − v′)²)/2 | true | none |
| 8.2 (sampled) | three-point measure algebra → K³; doubling K² → K⁴; C | rel′(fu, fv) ≤ val(u) − val(u ⊓ v); d² 2/3 → 0, pairing 1/3 → 2/3; val′(fu ⊔ fv) = val(u ⊔ v); rd 2 → 4 = C·2 | true | N02 |
| 9.1 | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)) | ν = (δ_(1,−1) + δ_(0,0))/2; join rank μ[a, ∞) + μ(−∞, a] − μ{a} = val(⊤) | true | none |
| 9.2 (sampled, headline) | same pair, third line ℓ″ | integrand val(S ⊓ x_a) + val(S ⊓ x′_(−a)) − val(S): 0 for ℓ and ℓ′ on every interval, −1/2 on (0, 1) for ℓ″; directly 0 + (−1/2) | true | none |
| 9.3 | one pair; a pair through ℓ″ | ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | x = 1_ℓ, a = 1/2 | 0, 1/4, −1/4, 0 | true | none |
| 10.2 (sampled) | deg = 0; a < b; chain with deg(1) = 0 | f = max(0, −a·val(⊤)); F_a(S ⊔ T) + F_b(S ⊓ T) − F_a(S) − F_b(T) ≥ (b − a)(val T − val(S ⊓ T)); η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε (the text's 4ε is weaker and true); val(h_a) ≤ (sup deg − deg ⊥)/a | true | none |
| 10.3 (headline, changed) | rank-two example; P = {0, K²}; deg = √u; total rank 0 | F_a: 0, 1 − a/2, −1 − a/2, −a; h jumps at ±2, m = 0, ‖h‖ = 2; ⟨1_(h_b), h⟩ = f(b) + b·val(h_b); F_a(S) ≤ ⟨1_S, h⟩ − a·val(S) ≤ F_a(h_a); deg(⊤) ≥ lim ⟨1_(h_b), h⟩ = m(h); ∫ 1/(4a) da = ∞ | true | none |
| 10.4 | −∞ off 0 ⊂ ℓ₀ ⊂ K²; chain with −∞ on [1/2, 1) | deg(S ⊔ T) + deg(S ⊓ T) > −∞; sup F_0 = 1/2 not attained | true | none |

## Duplication and ownership

By object, against the pinned libraries, the roadmaps on main, the open roadmap pull requests and the board's packages (searched for ultralimits, Enflo type, inductive means, geodesic points, Hadamard spaces, cone structures, box sums, canonical filtrations). "Ultralimit" elsewhere is the ultrapower of operator algebras (CStarClassification, CategoricalOperatorAlgebras); "Enflo" elsewhere is not Enflo type; asymptotic cones in LengthSpacesAndPointedLimitsDictionary 2.4 are pointed limits of proper spaces and its Layer 3 is the Euclidean cone over a metric space; canonical filtrations elsewhere are those of Hermitian bundles and of Habiro cohomology. The rescaled space is cited from its owner, and the uniqueness of geodesic segments from Tau Ceti. ArithmeticTensorPricesPartII, named in the Scope, is a package on the board whose design uses Busemann convexity from CATZeroSpaces, as the Scope says. The package adds nothing to a supplier and states no gap.

Overlap check: read CATZeroSpaces (main), LengthSpacesAndPointedLimitsDictionary, InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary, SlopesOfHermitianVectorBundles, ContinuumRandomTrees; shared: the rescaled space and its completeness, owner LengthSpacesAndPointedLimitsDictionary 2.1 (cited in 6.1(b)); the uniqueness of geodesic segments, owner Tau Ceti (cited in 1.1(b)); nothing else.

Dependency check, as printed:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

No UPWARD or CYCLE line.

Source independence: 26 passages compared with 2 sources (the 15 sampled sections against the 24 files they name, the nine rewritten source lines, the axioms of 4.1 and the definition of 4.4 against the source's structures, the route of 6.2(b) against the proof of KL97, Lemma 2.4.2), none shared beyond what the mathematics forces: AAC26 is Lean code without prose, and the three axioms of 4.1 are formulas; largest share AAC26, 72 of 75 locators; contents compared with AAC26's folders: independent (the files of CAT0Geometry serve Layers 1–5, 9 and 10, those of L2Filtrations Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the Needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

Research link: The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

## Verified sound

- Statements, routes and Checks: all 30 sections were recomputed this round, the five sections the earlier table had no row for (1.2, 2.3, 4.3, 4.4, 8.2) and the 15 sampled ones line by line. All hold; the one false sentence is in the Summary (R01).
- Sources, the seeded sample (1.2, 3.1, 4.1, 4.2, 4.4, 5.1, 5.2, 5.3, 6.1, 6.3, 7.2, 7.3, 8.2, 9.2, 10.2): each file named was opened and the statement found. Among them: the dense criterion (AAC26 PriorityNormedAddCommGroup.lean line 84); the squared limit, its Lipschitz bound, reparametrisation, concavity and the inequality at γ(1) (HstTendstoCoeAtTop.lean lines 100–135, LeOfTendstoOfTendstoConstMul.lean line 28); the three axioms, pairing and box sum (RadialMetricAction.lean lines 17–33); homogeneity, superadditivity, the norm formula, the criterion and the Busemann limit (TendstoLimUnderEqGe2.lean lines 50–105); flat sets and associativity (RadialMetricAction.lean line 29, BoxMatrixIdentityEq.lean line 144); the cube inequality, the group-orbit bound, the lemma and the family form (DistLePow.lean lines 30, 33, 42, 37); L² products and the rescaled copy (MetricSpaceDist.lean lines 24–61); ultralimits of complete CAT(0) spaces and of cones (MkCongr2.lean lines 19, 31; SeparationQuotientZeroSmul.lean lines 59–76); the Hadamard instance, the cone structure, box = convolution, pairing = mixed moment (TopComapBoundConstData.lean lines 21–31, IsClosedMembership.lean lines 23, 31); the finite-step superadditivity (MixedMoment.lean line 45); maps of lattices, the image and the controlled bound (DistBound.lean lines 40, 72, 104; ComapSubmodule2.lean lines 24–29); the join criterion and the closed sublattice (ShiftConst.lean lines 74, 95); maximisers (IioBotMem.lean lines 18–104). Where the README is more general than the file, its source line now says so.
- The nine rewritten source lines: each clause is in the file named (projection onto a scaling-stable set, TendstoLimUnderEqGe2.lean line 91; the decreasing distance, BoxMatrixIdentityEq.lean line 110; completeness for complete factors, CompleteSpace.lean line 45; the inequality with S ≤ x_a, MaxBound.lean line 75; existence with the first two properties and ‖h‖ ≤ abs(B), FilterEqLim.lean line 248).
- KL97: §2.4.2 starts on the printed page 131 and Lemmas 2.4.2 and 2.4.4 are on the printed page 132 (KL97 lines 652–697), for nonprincipal ultrafilters on ℕ; the proof of Lemma 2.4.2 is four lines and the route of 6.2(b) is its own.
- Tau Ceti at the pin, each opened: `TauCeti.IsCATZeroSpace` (a class on pseudometric spaces extending `TauCeti.IsGeodesicSpace`, with the CN inequality at metric midpoints), `TauCeti.IsGeodesicSegment.dist_sq_le` (for t in [0, 1]), `TauCeti.instIsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, on metric spaces (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`); `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`); `TauCeti.busemann` (the supremum of t − d(γ t, x), on pseudometric spaces, for γ on `Ici 0`), `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`TauCeti/Topology/MetricSpace/Busemann.lean`); `TauCeti.ConvexAlongGeodesics`, `TauCeti.convexAlongGeodesics_dist_sq` (`TauCeti/Analysis/GradientFlow/GeodesicConvex.lean`); `TauCeti.FiniteMeasuredSets`; `TauCeti.RankDegree`, `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries` (`TauCeti/Order/HarderNarasimhan/Basic.lean`).
- Mathlib at the pin: the 24 names of the supplier contracts exist, each in the file named except the one of C01. `Metric.complete_of_convergent_controlled_sequences` asks for d(u_n, u_m) < B_N for n, m ≥ N, which gives the consecutive bound the route of 6.2(b) uses; `ConvexCone` has `0 < c` in its scalar field; `PiLp.dist_eq_sum` needs `0 < p.toReal`.
- Principles: no shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no copied passage, no gap; the organisation is the roadmap's own. No machine path, pull-request number or source line number in the README.
- `plan.json`: 10 layers, 30 targets, 99 tests, no gap; the statement of 10.3 and the tests of 3.1 follow the repaired README.
- No `Suggested.lean` exists at the design stage: nothing was elaborated (this lane does not elaborate), and the padding probe and the `#check` comparison do not apply.
- Downstream use: the cone theorem (7.2 with 7.3; from the Summary), 9 clauses: continuous rank lattice → base 1.1; 𝔉(L) → base 3.1; d → base 5.1, 5.3; Hadamard → Conventions with 1.2, base 6.2, 6.4(a), 7.1(c); cone structure → 4.1; const_0 and dilations → base 3.2, 3.3; ⊞ → 4.2; ∗ → base 7.1; M → base 4.3.
- Downstream use: the canonical filtration (10.3; from the Summary and the consumers' list), 9 clauses: sublattice P with ⊥, ⊤ and closed supermodular deg → 10.2; ID_deg → base Layer 8; finite-step y → base 3.2; ‖y‖ → 4.1 with 7.2; ⟨1_S, h⟩ → 7.2 with base 3.2; values of h in P → 10.3(b); m(h) → base 4.3; greatest maximisers → 10.2(b); least B → 10.3(c).
- Downstream use: ultralimits of Hadamard spaces and cones (6.3; from the Summary), 7 clauses: ultrafilter → Mathlib `Ultrafilter`; pointed spaces, scales, admissible families, quotient → 6.2; Hadamard → Conventions; completeness → 6.2(b), second case; geodesic points → 1.1; cone structures on the factors → 4.1; base points at the cone points → 6.3(b), and missing from the Summary (R01).

## Not verifiable

- The base roadmap is an accepted design on the board, not yet on the roadmap repository's main branch nor in the merge order of the branch reviewed; the dependency check therefore did not see that edge. Its sections were resolved against the accepted design; a renumbering at its package stage would move the citations.
- The base's Conventions and its consumers' paragraph say that this roadmap cites it by the numbers §§1–14; this text cites its sections directly. That sentence is the base's to bring up to date.
- Proofs inside AAC26 were not checked beyond the statements; the README's routes were checked independently instead. The ten AAC26 files named only in sections outside this round's sample were not reopened; the previous round read them.

## Source issues

- none

## For the human reviewers

- Scope: 72 of 75 source locators are to AAC26, an unrefereed machine-written Lean development of 2026; the one refereed source, KL97, is a comparison for 6.2–6.3. I found no refereed text stating Layers 4 and 7–10.
- Licence: `sources.toml` records AAC26 (a GitHub repository, Apache-2.0 by its note) under the class `author-page`, with one URL and hash for a work of which the README cites 34 files.
- Order: the base roadmap is an accepted design that has not reached the roadmap repository; this one can only follow it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "69e53bb18699ab046d9c5d2af848743108d9b7f9", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
