<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36923#issuecomment-7796186485 -->
Review (claude) of 82aa9b8

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources (the 15 sampled sections against the 20 files they name, the definition of 4.1 and the laws of 4.2 against the source's structure and its list of laws, the route of 6.2(b) against the proof of KL97, Lemma 2.4.2, and four further statements), none shared beyond what the mathematics forces: AAC26 is Lean code without prose, and the completeness route is the diagonal argument written with its own sets and two cases; largest share AAC26, 71 of 73 locators; contents compared with AAC26's folders: independent (CAT0Geometry is spread over Layers 1–5, 9 and 10, L2Filtrations over Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2 → 3 → 4 and 7 → 8, 9 → 10 is forced by the Needs lines, and Layers 5 and 6 are leaves).

**Research link:** The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Sign convention" of 3.1 states `b_γ(γ(s)) = cs`; the value is `c²s`

   An implementer who uses this Check as the test of the normalisation of `b_γ` would test for a value the definition does not give, for every speed other than 0 and 1. In the Checks of 3.1 (line 317) the text reads "b_γ increases along γ: b_γ(γ(s)) = cs. Under the other common convention the limit would be −cs."

   Compute from the definition of 3.1: `d(γ(0), γ(t)) = ct` and `d(γ(s), γ(t)) = c(t − s)` for `t ≥ s`, so `f_t(γ(s)) = (c²t² − c²(t − s)²)/(2t) = c²s − c²s²/(2t)`, which tends to `c²s`. The roadmap's own statements agree with `c²s` and not with `cs`:

   - by 3.1(a), `b_γ = c·β` with `β` the Busemann function of `ρ(u) = γ(u/c)`, and `β(ρ(u)) = u`, so `b_γ(γ(s)) = c·β(ρ(cs)) = c·cs`;
   - the Check "Speed" of the same section has `γ(t) = 2t` on ℝ and `b_γ(n) = 2n`, so `b_γ(γ(s)) = b_γ(2s) = 4s = c²s`, while `cs = 2s`;
   - by 4.1(e), for `γ(t) = t·z` the limit is `⟨z, ·⟩`, and `⟨z, s·z⟩ = s‖z‖² = c²s`;
   - the inequality of 3.1(c) at `n = γ(1)` reads `0 ≤ c² + c² − 2b_γ(γ(1))`; with `c²` it is an equality, with `c` it would fail for `c < 1`.

   The smallest change: write "b_γ(γ(s)) = c²s" and "would be −c²s". On the instance `γ(t) = 2t` this gives `4s`, as the Check "Speed" does. The statement (a)–(c), the route and the plan's tests of 3.1 need no change.

**Summary.** The design needs one change before it is accepted: the Check "Sign convention" of 3.1 gives the value of the squared Busemann limit along its own ray as `cs`, and the value is `c²s` (the Check "Speed" of the same section and 4.1(e) both give `c²s`). All nine remarks of the previous round are repaired, and the repaired passages, the 15 sampled sections, every supplier citation and every library name held when recomputed. There are two small corrections and two format notes, none blocking.

## C01 — The source lines of 5.2 and 10.1 locate less than the statements

The Conventions say that AAC26 "locates statements". For 5.2 the file named (SS/CAT0Geometry/DistLePow.lean) states the group-orbit bound (the average over `G^(n+1)`, AAC26 DistLePow.lean line 33) and a deterministic bound `d(m_n, p)² ≤ r²/(n + 1)` under a Pythagoras-type hypothesis (line 64); the weighted mean-square bound `V/(n + 1)` for a finite family, which is the main statement of 5.2, is not in it, nor in the other four cached files that mention the inductive mean. For 10.1 the files named (MaxBound.lean line 75, ShiftIsCompl.lean line 32) give the inequality and "equality implies `S ≤ x_a`", not the full equality case `⨆_(b>a) x_b ≤ S ≤ x_a`.

Both statements are true by the routes written out (I recomputed the recursion `a_(k+1) ≤ ((k + 1)/(k + 2))²·a_k + V/(k + 2)²` and the two integrand comparisons), so nothing is unsupported. Would the author add, in each source line, which clause the source has ("the group-orbit form" in 5.2; "the inequality and the upper bound of the equality case" in 10.1), so that a reader who opens the file is not looking for the rest?

## C02 — In 10.3(b) the third condition follows from the first two

The route bullet "Values of any such h, by 10.1" uses only the first two conditions (`deg ≤ ⟨1_·, h⟩` on P; every `h_a ∈ P` with equality there) to show that `h_a` is the greatest maximiser of `F_a` on P at every `a`. That determines `h`. So uniqueness holds among filtrations with the first two conditions, and `deg(⊤) = m(h)` is then a property of `h`, not a condition needed to single it out. On the instance of the Check "The values must lie in P" this is consistent: `h′` fails the second condition.

As written, 10.3(b) and the Summary are true. Would the author say so in one clause ("the first two already determine h"), or keep the three conditions as they are? Either is correct; the stronger form is what a consumer would want to quote.

## N01 — The numbering §§15–22 has no referent a reader can find

The paragraph before the table in the Conventions says "This material is also numbered §§15–22", without saying where. A reader of the roadmap alone cannot tell which document carries that numbering. Say what it numbers (the statement this roadmap was planned from), or drop the table.

## N02 — Two wordings

In the Check "The tripod" of 3.1, "from s on the first leg" means the leg of `n` (the ray's leg is the one introduced first). In the Check "A flat set in the two-line plane" of 8.1, `((u − u′)² + (v − v′)²)/2` is the squared distance, not "the metric".

## Repairs of the previous round

| previous remark | state | the repaired passage |
| --- | --- | --- |
| F01, Summary lacks "values in P" | repaired | Summary: "every value of h lies in P, and equality holds there"; 10.3 has the new Check "The values must lie in P" |
| F02, rescaled space owned twice | repaired | 6.1(b): "the rescaled space of X by c of LengthSpacesAndPointedLimitsDictionary 2.1 … is CAT(0), with the same geodesic points. It is a Hadamard space if X is, by the completeness statement of 2.1 there"; Needs line, Dependencies, supplier subsection and Scope follow |
| C01, hypotheses of two inequalities | repaired | Summary: "In a Hadamard space, inductive means …"; "In a Hadamard space, … for closed convex nonempty A and B" |
| C02, "reuse none of its identifiers" | repaired | Conventions: "The terms geodesic point, box sum (with its symbol ⊞) and opposite are the source's. None of its machine-made theorem names is used" (the source's `geodesicPoint`, `box` with `⊞₂` and `IsOpposite` confirmed in the cached files) |
| C03, convex cones and 0 | repaired | 4.4, Checks: "Every convex cone containing 0 is flat. The open half-line (0, ∞) ⊆ ℝ is a convex cone in Mathlib's sense … and is not flat" |
| C04, uniqueness of segments is in Tau Ceti | repaired | 1.1(b) and its Needs line name `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` |
| C05, completeness without complete factors | repaired | 6.2(b): "complete if 𝒰 is countably incomplete …, or if X_i is complete for every i in some member of 𝒰", with the two-case route and the Check "Incomplete factors" |
| N01, process words | partly repaired | "filed" is gone; the table's numbering still has no referent (N01 above) |
| N02, 10.1 in the Needs line of 10.3 | repaired | 10.3 route: "Values of any such h, by 10.1" (see C02 above for what it shows) |

The pattern of F01 (a headline in the Summary weaker than its section) was checked on every Summary bullet against its section: none other differs. The pattern of F02 (a carrier another roadmap owns) was checked by object, below.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1, 3.1, 3.3 | yes | yes | Busemann convexity; convex sets; Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.2, 3.3, 3.4 | yes | yes | variance inequality with c = Σw = 1 and existence on a complete convex set; the 1-Lipschitz remark; the finite-family bound |
| 2.3 | CATZeroSpaces 3.3, 4.1, 4.2 | yes | yes | complete CAT(0) metric space, nonempty bounded set |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak at (z, 0, x, y), recomputed |
| 4.2, 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 5.1, 5.3 | CATZeroSpaces 1.3, 3.3 | yes | yes | quadrilateral inequality; ultrametric case in its Checks |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product, convex subsets, the ℓ¹ Check |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head, a new roadmap) | yes | a copy of X with metric c·d for c > 0; the identification a dilation of ratio c; complete exactly when X is |
| 6.2 (Check) | base 11.4 | yes | yes | total ranks bounded on a member of 𝒰, so every family is admissible |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes | yes | dilation as (s ↦ ts)∘x; image measures; 5.1(c); 7.2(a), (c); 8.3 for finite-step x, y and every z |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 3.3(a), (b); 6.4(a) density |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 12.1: preserves rel, meets and mass |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d) |
| 9.2 | base 1.3, 4.3, 8.1 | yes | yes | 4.3(e); 8.1(a), (b), (c) |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | ⟨1_S, shift_c x⟩ = ⟨1_S, x⟩ + c·val(S), recomputed from 4.4 |
| 10.2 | base 1.3 | yes | yes | (b), (c) |
| 10.3 | base 1.3, 3.1, 3.2, 8.1 | yes | yes | (5)–(6) of 3.1; 8.1(b), (c); the definition of ID_deg at the head of Layer 8 |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.1; base 4.4, 3.3, 8.3, 11.4 | yes | yes | |

"base" is ContinuousRankLatticesAndFiltrations, read as the accepted design on the board's main branch (`packages/ContinuousRankLatticesAndFiltrations/design/README.md`). CATZeroSpaces was read on main; the open revision of several roadmaps that carries CATZeroSpaces has the same text as main.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (c), (d) | algebra; t = 0; tripod with one leg collapsed | (1−t)t²D² + t(1−t)²D² − t(1−t)D² = 0; d(x, p) ≤ 0 at t = 0; d(x, y) = 2, d(fx, fy) = 1, p_(1/4) ↦ o but p_(1/4)(o, y) at 1/4 | true | none |
| 2.1(b), (c) | half-planes; discs of radius 1 + 1/n; segments [−n, n] × 0 | r_n = n unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); d(p_n, p_k)² ≤ abs(r_k² − r_n²) | true | none |
| 2.2(a), (b) | tripod with equal weights; w = (1, 0, …) | G(o) = 1, G at s on a leg = 1 + (2s + 3s²)/3; b = x_1 | true | none |
| 3.1(a)–(c) | ℝ at speeds 1 and 2; plane; tripod; n = γ(s) | (2nt − n²)/(2t) → n; (4nt − n²)/(2t) → 2n; −s on another leg; f_t(γ(s)) → c²s; (c) after substitution: c² − 2f_t | statements true | none |
| 3.1, Check "Sign convention" | γ(t) = 2t on ℝ | b_γ(γ(s)) = 4s = c²s; the Check says cs = 2s | false | R01 |
| 4.1(a), (b), (d), (e) | sup norm on ℝ²; half-line | ⟨a·x, y⟩ ≥ a⟨x, y⟩ from 1.1(a), reverse from a²⟨x, y⟩ ≥ a⟨y, a·x⟩; sup norm: 1/8 ≠ 1/4; f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t) | true; CAT(0) needed | none |
| 4.2(a), (b) (headline) | tripod cone, x at 1, y at 2, z at 1 on three legs | 4‖m‖² = 2‖x‖² + 2‖y‖² − d²; 1 = 1 + 4 − 4; d(x, x ⊞ y) = 2; −3 ≤ −1 | true | none |
| 4.5, 4.6 (headline) | tripod cone; pairs on legs (1,2) and (1,3) | ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨u, x′ ⊞ y′⟩ = −‖u‖²; g = −2s on leg 3, so the pairs are not compatible; K = legs 1 ∪ 2 for one pair | true | none |
| 5.1 (headline) | q = 0, 1, 2; ℓ¹ square; 3-point ultrametric | 2d² = 2d²; 8 = 8; 16 > 8; 2 ≤ 8; the step counts each diagonal and each last-coordinate edge once | true | none |
| 5.2 | ℝ, z = (0, 1); reflection, y = 3 | a_(k+1) ≤ (1 − t)²a_k + t²V, so V/(k + 2); 1/8 = V/2; 9/2 = 9/2 | true | C01 on the source line |
| 5.3 (headline) | axes of ℝ²; u ∈ A | a² + e² on both sides; lemma reduces to d(u, proj_A v) ≤ d(u, v) | true | none |
| 6.1(a), (b) | ι empty; one factor; ℝ rescaled by c | Σa_i² = Σb_i² = d²/4 and d² ≤ Σ(a_i + b_i)² ≤ d² force a_i = b_i = d_i/2; CN scales by c² | true | none |
| 6.2(b), 6.3(a) (headline) | ℚ with nonprincipal 𝒰 on ℕ; principal 𝒰 at ℚ; s_i = 0 | ultralimit ≅ ℝ (complete); ℚ (not complete); one point; abs(s_i)·d(u^n_i, v_i) ≤ Σ_(k≥n) 2^(−k) on B_n; the Mathlib criterion asks for d(u_n, u_m) < B_N for n, m ≥ N, which gives the consecutive bound | true | none |
| 7.1(a), (b) | two and three lines of K², val = dim/2 | d(x, m)² = (M(x,x) + M(y,y) − 2M(x,y))/4 = 1/4; CN gap = M(z, x∗y) − M(z,x) − M(z,y) = 1/2 at z = 1_(ℓ₃) | true | none |
| 7.2, 7.3 (headline) | K²; L² of a probability space; total rank 0; X = ω, Y = ω² on [0, 1] | ‖1_ℓ‖² = 1/2, const_1 of norm² 1 = 1/2 + 1/2 + 0; 1/3 + 1/4 on both sides | true | none |
| 8.1(c), (d), (f) | const_0, const_δ; uniform variable; x = 1_ℓ | ∫(φ + ψ)² dμ_x on both sides of the criterion; d = δ·val(⊤)^(1/2); 1/(3n²) ≤ 1/n²; d² = ((u − u′)² + (v − v′)²)/2 | true | N02 on a wording |
| 9.1 | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); ℓ′ = ℓ | ν(Q(1,0)) = 0, ν(Q(1,−1)) = ν(Q(0,0)) = 1/2, ν(Q(0,−1)) = 1; with ℓ′ = ℓ mass 1/2 at (1, 0); join rank μ[a,∞) + μ(−∞,a] − μ{a} = val(⊤); x_0 ⊓ x′_0 = ℓ′ of rank 1/2 = μ_x({0}) | true | none |
| 9.2 (headline) | same pair, a third line ℓ″ | D(ℓ) = 1/2 − 1/2, D(ℓ′) = 0 + 0, D(ℓ″) = 0 − 1/2; join condition for ℓ″ at a = 1/2 gives 0 ≠ ℓ″; indicators [a ≤ 0] + [a ≥ 0] = 1 almost everywhere | true | none |
| 9.3 | one pair; pairs through ℓ″ | const_1 ∗ x′ = 1_(ℓ′); ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | x = 1_ℓ at a = 1/2 and at the atom a = 1 | 0, 1/4, −1/4, 0; at a = 1: 0, 0, −1/2, −1/2, maximisers 0 and ℓ | true | C01 on the source line |
| 10.2 | deg = 0; deg = c·val; chain with deg(1) = 0; a < b | f = max(0, −a·val(⊤)); F_a(S ⊔ T) + F_b(S ⊓ T) − F_a(S) − F_b(T) ≥ (b − a)(val T − val(S ⊓ T)) ≥ 0; η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε | true | none |
| 10.3 (headline, and the Summary) | rank-two example; P = {0, K²}; deg = √u on [0, 1]; discretisation y | h jumps at ±2, m = 0, ‖h‖ = 2; with P = {0, K²}: h = const_0 and h′ excluded by ℓ₀ ∉ P; deg(h_(jδ)) ≥ δ(j·v_j + Σ_(i>j) v_i), so ID_deg(y) ≥ Σ δ²(2j − 1)v_j = ‖y‖²; ∫ 1/(4a) da = ∞ | true | C02 (an offer) |
| 10.4 | −∞ off 0 ⊂ ℓ₀ ⊂ K²; chain with −∞ on [1/2, 1) | same F_a on P; sup F_0 = 1/2 not attained, while a bound B exists there (ID_deg(y) ≤ E[s⁺] + T with ‖y‖² ≥ T²/2) | true | none |

## Duplication and ownership

By object, against the pinned libraries, the roadmaps on main and the open roadmap pull requests (searched for ultralimits, asymptotic and Euclidean cones, cone structures, box sums, Enflo type, inductive means, geodesic points, Hadamard spaces, L² products, canonical filtrations). Metric ultralimits, cone structures on CAT(0) spaces, the cube inequality, finite L² products of CAT(0) spaces, inductive means and the canonical filtration of a supermodular degree have no other owner: "ultralimit" elsewhere is the ultrapower norm of operator algebras (CStarClassification, CategoricalOperatorAlgebras); asymptotic cones in LengthSpacesAndPointedLimitsDictionary 2.4 are pointed Gromov–Hausdorff limits of proper spaces; its Euclidean cone over a metric space is a construction, where 4.1 is a structure on a given space. The rescaled space is now cited from its owner. The base hands this roadmap "Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus, opposite filtrations, the canonical filtration of a supermodular degree, and ultralimits of filtrations" in its Scope, so each object has one owner.

Overlap check: read CATZeroSpaces (main, and its copy in the open revision, identical), InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary, LengthSpacesAndPointedLimitsDictionary, SlopesOfHermitianVectorBundles, ContinuumRandomTrees; shared: the rescaled space and its completeness, owner LengthSpacesAndPointedLimitsDictionary 2.1 (cited in 6.1(b)); the uniqueness of geodesic segments, owner Tau Ceti (cited in 1.1(b)); nothing else.

Dependency check, as printed:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 137 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan lists no gap and the package adds nothing to a supplier.

Source independence: 22 passages compared with 2 sources (the 15 sampled sections against the 20 files they name, the definition of 4.1 and the laws of 4.2 against the source's structure and its list of laws, the route of 6.2(b) against the proof of KL97, Lemma 2.4.2, and four further statements), none shared beyond what the mathematics forces: AAC26 is Lean code without prose, and the completeness route is the diagonal argument written with its own sets and two cases; largest share AAC26, 71 of 73 locators; contents compared with AAC26's folders: independent (CAT0Geometry is spread over Layers 1–5, 9 and 10, L2Filtrations over Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2 → 3 → 4 and 7 → 8, 9 → 10 is forced by the Needs lines, and Layers 5 and 6 are leaves).

Research link: The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

## Verified sound

- Routes and Checks: every statement, route and Check of the 30 sections was recomputed; one Check is false (R01), the rest hold. The table above gives the sampled sections, the headlines and what a remark touches.
- Sources, the seeded sample (1.1, 2.1, 2.2, 4.1, 5.2, 6.1, 7.1, 7.2, 8.1, 9.1, 9.2, 9.3, 10.1, 10.2, 10.4): each file named in these source lines was opened in the cache and the statement found there, among them the geodesic point and its inequality, the two distance bounds and the 1-Lipschitz clause (1.1); projections under isometries, along decreasing families with a bound and along increasing families (2.1); barycentres in convex sets and under isometries (2.2); the three axioms, the pairing, homogeneity, the Lipschitz bound, concavity and the Busemann limit (4.1); the L² product and the rescaled copy with their geodesic points (6.1); the midpoint distance and finite-step superadditivity (7.1); the Hadamard instance, the cone structure, box = convolution and pairing = mixed moment (7.2); the image-measure law, Lipschitz bound, sum law, discretisation, truncation and sandwich (8.1); the antidiagonal criterion, the reflected measure, the interval formula, complements and the dense converse (9.1); the join criterion, the closed sublattice and the translation laws (9.2); the flat set through compatible pairs (9.3); maximisers on a dense set and their left limits (10.2); the extended-real form (10.4). What the source has less of is C01. The README is more general than the source in places (Tau Ceti's class without completeness; `max(B, 0)` for `|B|`; no `deg(⊥) = 0` in 10.2), each with its own route.
- KL97: §2.4.2 starts on the printed page 131; Lemmas 2.4.2 and 2.4.4 are on the printed page 132 (KL97 lines 652–697), for nonprincipal ultrafilters on ℕ and arbitrary pointed metric spaces, as the Checks of 6.2 and 6.3 say.
- Tau Ceti at the pin, each opened: `TauCeti.IsCATZeroSpace` (a class on pseudometric spaces extending the geodesic-space class, with the CN inequality at metric midpoints), `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.instIsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, on metric spaces (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`); `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`); `TauCeti.busemann` (the supremum of `t − d(γ t, x)`), `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`TauCeti/Topology/MetricSpace/Busemann.lean`); `TauCeti.ConvexAlongGeodesics`, `TauCeti.convexAlongGeodesics_dist_sq` (`TauCeti/Analysis/GradientFlow/GeodesicConvex.lean`); `TauCeti.FiniteMeasuredSets`; `TauCeti.RankDegree` and `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries` (`TauCeti/Order/HarderNarasimhan/Basic.lean`).
- Mathlib at the pin: all 24 names of the supplier contracts exist at the pin (`SeparationQuotient` itself is defined in `Mathlib/Topology/Defs/Filter.lean`; its metric instance is in the file named), among them the three added by the repair (`ConvexCone` with `0 < c` in its scalar field, `Mathlib/Geometry/Convex/Cone/Basic.lean`; `CountableInterFilter`, `Mathlib/Order/Filter/CountableInter.lean`) and `NNReal` in `Mathlib/Basic/NNReal/Defs.lean`, where the pin has it.
- Cross-roadmap citations: all resolved (table above). SlopesOfHermitianVectorBundles 3.1–3.3 and DiophantineApproximationAndTranscendence §2.5 exist with the subjects named; CATZeroSpaces names the boundary at infinity and laws of large numbers among what it does not treat; IntegrableSystems uses "radial action" for the action variable.
- Principles: no shortcut, no algorithm, no copied passage, no gap; the organisation is the roadmap's own.
- No `Suggested.lean` exists at the design stage: nothing was elaborated (this lane does not elaborate), and the padding probe and the `#check` comparison do not apply.
- Downstream use: the cone theorem (7.2 with 7.3; from the Summary), 9 clauses: continuous rank lattice → base 1.1; 𝔉(L) → base 3.1; d → base 5.1, 5.3; Hadamard → Conventions with 1.2, base 6.2, 6.4(a), 7.1(c); cone structure → 4.1; const_0 and dilations → base 3.2, 3.3; ⊞ → 4.2; ∗ → base 7.1; M → base 4.3.
- Downstream use: the canonical filtration (10.3; from the Summary and the consumers' list), 9 clauses: sublattice P with ⊥, ⊤ and closed supermodular deg → 10.2; ID_deg → base Layer 8; finite-step y → base 3.2; ‖y‖ → 4.1 with 7.2; ⟨1_S, h⟩ → 7.2 with base 3.2; values of h in P → 10.3(b) and now the Summary; m(h) → base 4.3; greatest maximisers → 10.2(b); least B → 10.3(c).
- Downstream use: ultralimits of Hadamard spaces (6.3(a); from the Summary), 5 clauses: ultrafilter → Mathlib `Ultrafilter`; pointed spaces, scales, admissible families, quotient → 6.2; Hadamard → Conventions; completeness → 6.2(b), second case; geodesic points → 1.1.

## Not verifiable

- The base roadmap is an accepted design on the board, not yet on the roadmap repository's main branch. The board's main merge order lists it; the order of the branch reviewed here does not yet, so the dependency check above did not see that edge. Its sections were resolved against the accepted design; a renumbering at its package stage would move the citations.
- The base's Conventions and its consumers' paragraph say that this roadmap cites it by the numbers §§1–14; this text cites its sections directly. That sentence is the base's to bring up to date.
- Proofs inside AAC26 were not checked beyond the statements; the README's routes were checked independently instead.

## Source issues

- none

## For the human reviewers

- Scope: 71 of 73 source locators are to AAC26, an unrefereed machine-written Lean development of 2026; the one refereed source, KL97, is a comparison for 6.2–6.3. I found no refereed text stating Layers 4 and 7–10.
- Licence: `sources.toml` records AAC26 (a GitHub repository, Apache-2.0 by its note) under the class `author-page`, with one URL and hash for a work of which the README cites 34 files.
- Order: the base roadmap is an accepted design that has not reached the roadmap repository; this one can only follow it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "82aa9b8ce0c89301498d68b20020c65f7d485fd0", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
