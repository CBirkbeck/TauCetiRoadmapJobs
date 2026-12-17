# Review of ContinuousRankLatticesAndFiltrationsPartII (pull request #7002 at f9de014)

**Verdict:** accepted

**Summary.** Possibly out of scope: every headline is located only in AAC26, a machine-written, unrefereed Lean repository; the one refereed source, KL97, is a comparison for 6.2–6.3. No finding: the statements, routes and Checks of all 30 sections were recomputed and hold, the 15 sampled sections agree with their AAC26 files and with KL97 p. 132, and `Suggested.lean` elaborates with 19 sorried theorems, none closing in one tactic. The head is the one the previous review read, so its remarks are unrepaired; two small corrections (the claim that LatticeSystemsWithRealScalingAndPlaces consumes this roadmap, in the README and in the description) and two format notes are restated, none blocking. The scope and the licence of AAC26 are left to the human reviewers.

## C01 — The README lists LatticeSystemsWithRealScalingAndPlaces among its downstream consumers, but that plan uses nothing here

Under Downstream consumers (`TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md`, line 1182) the entry reads "the statements here that apply are 1.1, 3.1, 4.1, 7.1 and 7.2", which a reader takes as a dependency. That plan is earlier in the merge order, and its own ownership paragraph (`packages/LatticeSystemsWithRealScalingAndPlaces/design/README.md`, line 1256) says that nothing in it depends on this roadmap: it states the Hadamard property of 𝔉(L) itself (its 2.2 for the shift lattice of its 2.4) and squared Busemann limits itself (its 12.1), and plans no cone structure.

The smallest repair is the wording the neighbouring entry for RealisationOfMatrixRankFunctionals already has: end the entry with "It uses nothing here: it states the Hadamard property of its L² points (its 2.2, 2.4) and squared Busemann limits (its 12.1) itself."

## C02 — The description says LatticeSystemsWithRealScalingAndPlaces uses this roadmap's cone structures

The paragraph "Why Tau Ceti wants it" says: "LatticeSystemsWithRealScalingAndPlaces uses its cone structures and cone of filtrations". For the reason given in C01 the cited plan contradicts this. Text that would be right: "Later work on entropy profiles and heights of filtered binary forms rests on the cone of Layer 7 and the canonical filtration of 10.3."

## N01 — Eleven `*Needs:*` lines cite the base roadmap as "base k.n"

11 of the 30 `*Needs:*` lines write "base 3.3, 4.4, …" (for example 7.2). The Conventions define the abbreviation, so a reader is not lost, but a `*Needs:*` line is where a supplier is named: "ContinuousRankLatticesAndFiltrations 3.3, 4.4, …" there would let the lines be read without the Conventions. The prose can keep "base".

## N02 — The KL97 page is that of the two lemmas, not of the whole of §2.4.2

Lines 711 and 1329 give "§2.4.2, Lemma 2.4.2 and Lemma 2.4.4 (p. 132)". Both lemmas are on p. 132 (KL97 lines 661 and 688); §2.4.1 with the definition of a nonprincipal ultrafilter and the opening of §2.4.2 are on p. 131 (KL97 lines 643–658). Would read more exactly as "§§2.4.1–2.4.2 (pp. 131–132), Lemmas 2.4.2 and 2.4.4 (p. 132)".

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| 1.1 geodesic points (sampled, headline) | uniqueness at z = p′; tripod fold, d(x, y) = 2 ↦ 1 | (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; p_(1/4) ↦ o, not the point at 1/4 | holds; (d) needs d(x, y) preserved |
| 1.2 dense criterion (sampled) | circle of length 4, antipodes 0, 2, z = m + 2; z = x_n | 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 false; d(x_n, m_n)² ≤ D_n²/4 | holds; CN needed |
| 2.1 projections | K_k ⊆ K_n, k ≥ n | d(p_n, p_k)² ≤ r_k² − r_n² from Pythagoras; discs give (1 + 1/n, 0) → (1, 0) | holds |
| 2.2 barycentres | tripod, weights 1/3 | G(s) = ((1 − s)² + 2(1 + s)²)/3 = 1 + (2s + 3s²)/3 > 1 | holds |
| 2.3 fixed sets (sampled) | reflection of ℝ, y = 3; ℤ-translations | barycentre 0 = proj onto Fix = {0}; (1/#G)Σ d(q, g·y)² = d(q, y)²; no fixed point without r | holds |
| 3.1 squared Busemann limits | line, speed 2, tripod; ξ-reparametrisation | f_t = (2nt − n²)/(2t) → n; 4nt form → 2n; tripod −s; f^ξ_t = ξ·f_(ξt); (c) gives c² − 2f_t after cancelling c²t | holds |
| 4.1 cone, pairing (sampled, headline) | Reshetnyak at (z, 0, x, y); sup-norm ℝ², x = (1, 0), y = (1, 1) | ⟨z, y⟩ − ⟨z, x⟩ ≤ ‖z‖·d(x, y); ⟨a·x, y⟩ ≥ a⟨x, y⟩ expands exactly; 1/8 ≠ 1/4 without CAT(0) | holds |
| 4.2 box sum (headline) | CN at z = 0 and z = 2·m; tripod ‖x‖ = 1, ‖y‖ = 2 | d(2m, x)² = 2‖m‖² − ‖x‖² + d²/2, so ‖m‖² = (‖x‖² + ‖y‖²)/2 − d²/4; tripod −3 ≤ −1 | holds |
| 4.2(c) | w = ((1 − t)·x) ⊞ (t·y) | d(x, w)² ≤ t²(‖x‖² + ‖y‖² − 2⟨x, y⟩) = t²·d(x, y)² | holds |
| 4.3 scaling-stable sets | tripod, x, y on legs 1, 2, v on leg 3 | midpoint of x, t·v at (1 − t)/2 on leg 1; distance 2(1 − t), then 0 | holds |
| 4.4 flat sets (sampled) | tripod, three legs; (a) for w, w′ | −2 ≠ 0, so the tripod is not flat; ‖w‖² = ‖w′‖² = ⟨w, w′⟩ gives d(w, w′) = 0 | holds |
| 4.5 opposite pairs (sampled, headline) | u = z ⊞ x; composition | ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨z, u⟩ + ⟨z, x′⟩ = ‖z‖² + g(z); ⟨u, x′ ⊞ y′⟩ = −‖u‖² | holds |
| 4.6 compatible flat set (headline) | J = ∅ in the Lean statement; tripod pairs on legs (1, 2), (1, 3) | K = {o} is flat, so J = ∅ is trivial, J ≠ ∅ is not; g(y′) = −2, incompatible | holds |
| 5.1 cube inequality (sampled, headline) | q = 0, 1, 2; induction step; ℓ¹; ultrametric | 0 = 0; 2d² = 2d²; 8 = 8; step: diagonals 2Σ_(s′), last edges 2Σ_(s′) e(s′)²; ℓ¹ 16 > 8; 2 ≤ 8 | holds |
| 5.2 inductive means (headline) | recursion at t = 1/(k + 2); z = (0, 1) | a_(k+1) ≤ (1 − t)²a_k + t²V; ((k + 1) + 1)/(k + 2)² = 1/(k + 2); 1/8 = V/2 | holds |
| 5.3 three sets (sampled, headline) | lemma from quadrilateral plus Pythagoras; y = (3, 1), B two points | d(u, p′)² ≤ d(u, p)² + d(u, v)² after cancelling; 10 = 1 + 9 | holds |
| 6.1 products, rescaling (sampled) | midpoints in `PiLp 2`; ι empty | d² ≤ Σ(a_i + b_i)² ≤ d²/4 + d²/4 + d²/2, equality forces a_i = b_i = d_i/2; one point | holds |
| 6.2 rescaled ultralimits (sampled, headline) | route of (b), both cases; principal 𝒰 on ℚ; s_i = 0 | Σ_(k≥n) 2^(−k) = 2^(1−n) on B_n; n(i) = ∞ only inside A; ℚ incomplete; one point | holds |
| 6.3 Hadamard, cones (sampled, headline) | box sums without CAT(0); o_i = i on ℝ | d(x_i, m_i)² ≤ d(x_i, y_i)²/4 gives admissibility; 2x_i at distance i from o_i, unbounded | holds |
| 7.1 convolution midpoints | x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃) | d(x, m)² = 1/4 = d(x, y)²/4; CN gap M(z, w) − M(z, x) − M(z, y) = 1/2 | holds |
| 7.2 cone theorem (headline) | two lines; val(⊤) = 0; const_0 ∗ const_0 from the formula | ‖1_ℓ‖² = 1/2, 1 = 1/2 + 1/2 + 0; one point; ⊤ for c ≤ 0, ⊥ for c > 0 | holds |
| 7.3 superadditivity (sampled, headline) | z = 1_(ℓ₃); X = ω, Y = ω², Z = X | 0 + 0 < 1/2; 1/3 + 1/4 = E[X(X + Y)] = 7/12 | holds |
| 8.1 functional calculus | x = 1_ℓ; const_0, const_δ | sector {u ≤ v} with d² = ((u − u′)² + (v − v′)²)/2; d = δ·val(⊤)^(1/2) | holds |
| 8.2 maps of lattices | {1, 2, 3} → K³; doubling K² → K⁴ | d² 2/3 → 0, pairing 1/3 → 2/3; rd 2 → 4 = C·2 | holds |
| 9.1 opposite filtrations (headline) | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); (d) on a dense set | ν = (δ_(1,−1) + δ_(0,0))/2; ν({s < a, t < −a}) = val(⊤) − val(x_a ⊔ x′_(−a)) = 0 | holds |
| 9.2 cancellation set (sampled, headline) | third line ℓ″; x = x′ = const_0 | integrand −1/2 on (0, 1), D(ℓ″) = −1/2, D(ℓ) = D(ℓ′) = 0; D ≡ 0 and the join condition holds off a = 0 | holds |
| 9.3 flat sets of filtrations | same pair, const_(±1) | const_1 ∈ K; ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0 | holds |
| 10.1 slope maximisers | x = 1_ℓ, a = 1/2 and a = 1 | 0, 1/4, −1/4, 0; at the atom 0, 0, −1/2, −1/2, maximisers 0 and ℓ | holds |
| 10.2 closed degrees | ε-maximisers S, T at a | η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε (the README's 4ε is weaker and true) | holds |
| 10.3 canonical filtration (sampled, headline) | rank-two example; telescoping; const_(±1); val(⊤) = 0 | ‖h‖² = 4; ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1; Σ δ·deg(h_(jδ)) ≥ δ²Σ(2j − 1)·val(h_(jδ)); ±deg(⊤) ≤ B·val(⊤)^(1/2); 0 ≤ max(B, 0) | holds |
| 10.4 [−∞, ∞) degrees (sampled) | chain [0, 1], −∞ on [1/2, 1) | sup F_0 = 1/2 not attained; with upper semicontinuity deg(T) ≥ c > −∞ puts T in P | holds |
| C01, C02 | the plan's ownership paragraph | it says nothing there depends on this roadmap and states 7.2(a) and 3.1 itself | the consumer claim is wrong |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 6.3 | CATZeroSpaces 1.1 | main | yes | complete pseudometric space: CAT(0) iff CN points for all pairs |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 | main | yes | Reshetnyak; quadrilateral inequality; ultrametric spaces in its Checks |
| 2.1, 4.2, 4.3, 6.3 | CATZeroSpaces 2.1 | main | yes | d(γ(t), σ(t)) ≤ (1 − t)·d(x, x′) + t·d(y, y′) |
| 2.1, 5.3, throughout | CATZeroSpaces 3.1 | main | yes | geodesically convex sets, the body restated in the Lean file |
| 2.2, 5.2 | CATZeroSpaces 3.2 | main | yes | variance inequality on a geodesic space, no completeness |
| 2.1–2.3, 4.3, 5.3 | CATZeroSpaces 3.3 | main | yes | nearest points, Pythagoras without completeness, the 1-Lipschitz remark |
| 2.2 | CATZeroSpaces 3.4 | main | yes | (Σ w_i)·d(b, b′) ≤ Σ w_i·d(x_i, x′_i) for minimisers |
| 2.3 | CATZeroSpaces 4.1, 4.2 | main | yes | unique circumcentre of a bounded set; fixed point for a bounded orbit |
| 6.1 | CATZeroSpaces 6.1 | main | yes | binary `WithLp 2` product; convex subsets as a remark |
| 6.1(b) | LengthSpacesAndPointedLimitsDictionary 2.1 | open, earlier | yes | rescaled space, dilation of ratio c, complete exactly when X is |
| 8.2, 9.2, 10.2, 10.3 | ContinuousRankLatticesAndFiltrations 1.3 | open, earlier | yes | directed and codirected limits, completeness of (L, rd) |
| Layers 7–10 | ContinuousRankLatticesAndFiltrations 3.1–3.4 | open, earlier | yes | filtrations, const_c, 1_S, shift, reparametrisation, images under controlled maps |
| 8.1, Layer 9, 10.3 | ContinuousRankLatticesAndFiltrations 4.2, 4.3 | open, earlier | yes | uniqueness of ν, rel formula (c), upper sets (d), slice measures (e) |
| 7.1, 7.2, 8.1, 10.1 | ContinuousRankLatticesAndFiltrations 4.4 | open, earlier | yes | image measures under (φ, ψ), dilation case |
| Layers 7–8 | ContinuousRankLatticesAndFiltrations 5.1, 5.3 | open, earlier | yes | d² = ∫ (s − t)² dν = M(x, x) + M(y, y) − 2M(x, y); d a metric |
| 7.2, 8.1 Checks | ContinuousRankLatticesAndFiltrations 6.2, 6.4 | open, earlier | yes | completeness; density of finite-step filtrations |
| 7.1, 9.1, 9.2–9.3 Checks | ContinuousRankLatticesAndFiltrations 7.1, 7.2 | open, earlier | yes | μ_(x∗y), commutativity, x ∗ const_c = shift_c(x), moment identities (c) |
| Layers 9, 10 | ContinuousRankLatticesAndFiltrations 8.1 | open, earlier | yes | supermodularity, layer-cake identities, Hölder bound |
| 7.1 | ContinuousRankLatticesAndFiltrations 8.3 | open, earlier | yes | finite-step x, y and every z |
| 8.2 | ContinuousRankLatticesAndFiltrations 10.3, 12.1 | open, earlier | yes | Sub(ι); rank-preserving morphisms preserve meets and mass, so ⊤ ↦ ⊤ |
| 6.2 Checks | ContinuousRankLatticesAndFiltrations 11.4 | open, earlier | yes | ultraproducts for every ultrafilter with bounded total ranks |

Downstream use: 7.2 cone theorem (from the description's "Why Tau Ceti wants it" and the README's Downstream consumers), 8 clauses: continuous rank lattice → base 1.1, `IsContinuousRankLattice`; 𝔉(L) → base 3.1, `SquareIntegrableFiltration`; distance → base 5.1, 5.3, `filtrationDist`; complete → base 6.2; CAT(0) → 1.2 with base 6.4(a) and 7.1(c); cone point and dilation → base 3.2, 3.3, `constFiltration`, `filtrationDilation`, `IsConeStructure`; x ⊞ y = x ∗ y → 1.1(b), 7.1(a), `IsBoxSum`, `supConv`; ⟨x, y⟩ = M(x, y) → base 5.1(c), `basedPairing`, `IsJointRankMeasure`. A probe statement of 7.3 in pairing form is proved in three lines from `isCATZeroSpace_squareIntegrableFiltration`, `exists_isConeStructure_squareIntegrableFiltration` and `IsConeStructure.basedPairing_add_le`, with no further hypothesis.

Downstream use: 10.3 canonical filtration (same sources), 8 clauses: P a sublattice with ⊥, ⊤ → Mathlib `Sublattice`; deg supermodular, deg(⊥) = 0 → hypotheses; closed → 10.2, `IsClosedDegree`; ID_deg(y) ≤ B·‖y‖ on finite-step y in P → base Layer 8, `degreeIntegral`; h ∈ 𝔉(L) with values in P → 10.2(c), (d), 10.3(b), (c); deg(S) ≤ ⟨1_S, h⟩ with equality at values → 10.1, `oneStepFiltration`, `filtrationPairing`; uniqueness → 10.1 equality case; ‖h‖ least nonnegative B → 10.3(c), `degreeIntegral_le_mul_of_canonical`.

Downstream use: ultralimits of the cones 𝔉(L_i), which the base leaves to this roadmap, 4 clauses: factors with cone structures → 7.2(b); base points const_0 → 7.2(b); admissible families and their pseudometric → 6.2(a), `AdmissibleFamily`; cone structure on the limit → 6.3(b). A probe statement obtains it in five lines from `exists_isConeStructure_squareIntegrableFiltration` and `exists_isConeStructure_separationQuotient`; the family of cone points is admissible with bound 0.

Overlap check: read ContinuousRankLatticesAndFiltrations, CATZeroSpaces (main; its open revision changes no text of it), RealisationOfMatrixRankFunctionals, InjectiveMetricSpacesAndTightSpans, ArithmeticTensorPricesPartII and LengthSpacesAndPointedLimitsDictionary; nothing shared. Ultralimits there are of scalar functionals or of proper pointed spaces; cone structures, the cone theorem, opposite filtrations and the canonical filtration are owned here, as the base's scope says. The design-stage plan LatticeSystemsWithRealScalingAndPlaces restates 7.2(a) and 3.1 (see For the human reviewers).

Dependency check output: `depcheck: 40 roadmaps, 140 edges, 0 problem(s)`.

Source independence: 27 passages compared with 2 sources (the 15 sampled sections at 25 AAC26 files, the Checks of 6.2 and 6.3 and the definitions and route of 6.2 at KL97 pp. 131–132, and 4.3, 5.2, 8.2, 9.1, 10.1 at their AAC26 files), none shared: the AAC26 files hold Lean without prose, and the route of 6.2(b) shares only the diagonal idea of KL97's proof; largest share AAC26, 30 of 32 section locators; contents compared with AAC26's folders (CAT0Geometry, L2Filtrations, FiniteMassSystems, MetricUltralimits): independent, Layers 4, 9 and 10 each draw on several folders.

Research link: 6.2–6.3 extend Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4, the ultralimit lemmas behind their quasi-isometric rigidity theorems; 10.3 is a continuous Harder–Narasimhan filtration, compared in its Checks with Tau Ceti's Harder–Narasimhan series; 7.2 identifies 𝔉(L) for subspaces of Kⁿ with weighted flags. Rests on the README and KL97.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (CAT(0) geometry, modular lattices), but the published-mathematics test fails: the cone theorem (7.2), opposite filtrations (9.1–9.2), the canonical filtration (10.3) and the notions continuous rank lattice, L² filtration and box sum are located only in AAC26, a machine-written GitHub Lean repository, unrefereed by its own reference entry. KL97, Publ. Math. IHÉS 86 (1997), verified from the Numdam file's running heads, is a comparison for 6.2–6.3 only. The README cites no other source.

- 25 AAC26 files opened for the 15 sampled sections, each at commit 91ea0fd; every sampled statement has the source's hypotheses or says where it goes beyond them (4.4, 5.1, 5.3, 6.2, 7.3, 10.3, 10.4).
- KL97: Lemma 2.4.2 at line 661 and Lemma 2.4.4 at line 688, both under the running head of p. 132.
- 16 Tau Ceti and 16 Mathlib names resolved at the pins; opened: `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.busemann`, `TauCeti.ConvexAlongGeodesics`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff`, `TauCeti.subsingleton_frechetBarycenters_two`.
- 21 cross-roadmap citation rows resolved: 9 on main, 12 at open heads earlier in the merge order.
- The ten definitions restated from the base have the same bodies as in the base's Lean file, compared textually.
- The automatic checks all passed; the dependency check shows no problem.
- `Suggested.lean` elaborates at the pins: 19 `sorry` warnings and no other message; it has no `variable`, `include` or `set_option`, so every declaration carries its own binders, and each signature was read against its README statement.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp_all`, `exact?`) on a copy: 0 of 19 close. The pinned libraries have no metric ultralimit, cone structure or Enflo-type statement.

## Not verifiable

- KL97 is a scanned extraction: lemma numbers, running heads and statements are readable, the symbols inside the proofs are not.
- The plan LatticeSystemsWithRealScalingAndPlaces cited in C01 is a design on the board, not a roadmap on main or an open pull request.
- No web search for a refereed source of the cone theorem was made in this round; the earlier round found only Cornut, arXiv:1411.5567, which the README does not cite.

Automatic checks set aside as false positives: the citation resolver lists `IsConeStructure.basedPairing_smul_smul`, `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite` and `IsConeStructure.exists_isFlatSet_of_compatible` as found nowhere, but all four are declared in `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` inside the roadmap's namespace. The library near-match search covered 21 of the 43 declarations; the rest were checked by hand at the pins.

## Source issues

- none

## For the human reviewers

- Scope: every section's locator is AAC26, a machine-written, unrefereed Lean repository (README, References); KL97 is cited only as a comparison for 6.2–6.3. No refereed source is cited for 7.2, 9.1–9.2 or 10.3.
- Licence: AAC26 is a public GitHub repository at commit 91ea0fd, recorded in the manifest as an author page; its licence is yours to read. `IsConeStructure` states the three axioms of the source's class in SS/CAT0Geometry/RadialMetricAction.lean under other names.
- Double statement: the plan LatticeSystemsWithRealScalingAndPlaces (`packages/LatticeSystemsWithRealScalingAndPlaces/design/README.md`, line 1256), earlier in the merge order, also states this roadmap's 7.2(a) (its 2.2 via 2.4) and 3.1 (its 12.1), and cites nothing here.
