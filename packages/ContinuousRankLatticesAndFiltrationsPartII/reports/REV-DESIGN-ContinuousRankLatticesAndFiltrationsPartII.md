<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36923#issuecomment-7794769754 -->
Review (claude) of ab2f966

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources (the 15 sampled sections, and the definition of 4.1, the statements of 2.2, 4.5 and 10.3 and the route of 6.2(b)), none shared beyond what the mathematics forces: AAC26 is Lean code without prose and the README's statements are sentences, and the route of 6.2(b) is organised differently from the proof of KL97, Lemma 2.4.2; largest share AAC26, 72 of 73 locators; contents compared with AAC26's folders: independent (its folder CAT0Geometry is spread over Layers 1–5, 9 and 10, L2Filtrations over Layers 7–9, MetricUltralimits is Layer 6, and the layer order follows the dependency lines).

**Research link:** The statements come from AAC26 (Alpöge, Anonymous, Claude; Sutherland's edition, 2026), an unrefereed machine-written development. Classical counterparts named by the README: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemma 2.4.4) for 6.3, and Harder–Narasimhan filtrations (SlopesOfHermitianVectorBundles §§3.1–3.3) for 10.3. Rests on the README and the two texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary's canonical filtration is not unique: the clause "every value of h lies in P" of 10.3(b) is missing

   A reader who takes the headline from the Summary (it is the statement a later roadmap would quote) gets a false uniqueness claim and a false formula for the least constant B. The Summary (the bullet "The canonical filtration", lines 26–31) asks of h: `deg(S) ≤ ⟨1_S, h⟩` on P; "equality holds at every value of h"; `deg(⊤) = m(h)`. Section 10.3(b) asks in addition that every value `h_a` lies in P, and its uniqueness route uses it ("ID_deg(h′) ≤ ⟨h′, h⟩, because deg ≤ ⟨1_·, h⟩ on P" needs the values of h′ in P). Since deg is an arbitrary real function off P, the clause cannot be dropped.

   Instance. L = subspaces of K² with val = dim/2, P = {0, K²}, and deg as in the rank-two Check of 10.3: deg(0) = 0, deg(ℓ₀) = 1, deg(ℓ) = −1 for the other lines, deg(K²) = 0. Then deg is supermodular and closed on P (rd is discrete), and the finite-step filtrations with values in P are the constants, with `ID_deg(const_c) = c·deg(K²) = 0`, so the bound holds with B = 0. Both of the following satisfy the Summary's three conditions: `h = const_0` (deg ≤ 0 = ⟨1_S, const_0⟩ on P, values ⊤ and ⊥, m = 0); and h′ = K² for a ≤ −2, ℓ₀ for −2 < a ≤ 2, 0 for a > 2, for which ⟨1_0, h′⟩ = 0, ⟨1_(K²), h′⟩ = m(h′) = (−2 + 2)/2 = 0, and at the value ℓ₀, `⟨1_(ℓ₀), h′⟩ = ∫_0^2 (1/2) da = 1 = deg(ℓ₀)`. So h is not unique, and ‖h′‖ = 2 is not "the least nonnegative such B" (that is 0 = ‖const_0‖).

   The smallest change: in the Summary, write the second condition as "every value of h lies in P, and equality holds there". On the instance, h′ has the value ℓ₀ ∉ P and is excluded; `const_0` remains, as 10.3 says. Section 10.3 and the plan's statement of 10.3 already carry the clause and need no change. The instance would make a good Check of 10.3 ("the values must lie in P").

2. **F02** (P2) 6.1(b) constructs the rescaled space and proves its completeness again; LengthSpacesAndPointedLimitsDictionary 2.1 owns both

   An implementer of 6.1(b) would build a second carrier for `(X, c·d)`, and the two roadmaps would each own it. Section 6.1(b) (line 654) states: for X CAT(0) and c > 0, "the metric space with the same points and distance c·d is CAT(0) … It is a Hadamard space if X is", with no supplier citation; the ownership list (line 1216) says this roadmap owns "rescaled CAT(0) spaces"; and the neighbour paragraph (line 1251) says of LengthSpacesAndPointedLimitsDictionary only that it has "Rescaled spaces as a separate type". That roadmap (open pull request #6314, a new roadmap, head ff898ff, which precedes this one in the merge order) defines in its §2.1 the rescaled space `Rescaled c X` with the metric `c·d` and proves there that "the rescaled space is proper, complete or a length space exactly when X is" (`TauCetiRoadmap/LengthSpacesAndPointedLimitsDictionary/README.md`, lines 382–393), and its Scope lists "rescaled spaces" among what it owns (line 1051). So the carrier and the completeness clause of 6.1(b) are that roadmap's, and only "CAT(0), with the same geodesic points" is new.

   The smallest change: state 6.1(b) on that carrier ("for c > 0 the rescaled space of LengthSpacesAndPointedLimitsDictionary 2.1 is CAT(0) when X is, with the same geodesic points; it is then a Hadamard space when X is, by the completeness statement of 2.1 there"), add `LengthSpacesAndPointedLimitsDictionary 2.1` to the *Needs:* line of 6.1, to the Dependencies of Layer 6 and as a `### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary` entry of the supplier contracts, and in the ownership list replace "rescaled CAT(0) spaces" by "the CAT(0) property of rescaled spaces". Nothing else depends on it: 6.2 scales distances by `abs(s_i)` inside the ultralimit and never forms a rescaled space (s_i = 0 is allowed there), so 6.2 and 6.3 are untouched.

**Summary.** The design needs two changes before it is accepted. The Summary states the uniqueness of the canonical filtration without the clause "the values of h lie in P" that 10.3(b) carries, and without it uniqueness is false (two filtrations on the subspaces of K² satisfy the three conditions). And 6.1(b) builds the rescaled space `(X, c·d)` and its completeness again, although LengthSpacesAndPointedLimitsDictionary 2.1, earlier in the merge order, owns both. Everything else I recomputed held: the routes of all 30 targets, their Checks, the 15 sampled source locators, every library name and every supplier citation. There are five small corrections and two format notes, none blocking.

## C01 — Two of the "three inequalities" in the Summary are stated without the space and the sets they need

The Summary gives "Inductive means of samples from a weighted finite family approach its barycentre in mean square at rate V/(n + 1)" and "d(y, C)² ≤ d(y, A)² + d(y, B)² whenever the projection of B to A lies in C" (lines 19–20) with no standing hypothesis, while the cube inequality beside them names its hypothesis. Sections 5.2 and 5.3 need a Hadamard space (barycentres and projections exist there) and, in 5.3, A and B closed, convex and nonempty. Add "in a Hadamard space" and "for closed convex nonempty A, B".

## C02 — "reuse none of its identifiers" is contradicted by geodesic point, box and opposite

The Conventions (Sources, line 89) say the statements "reuse none of its identifiers". The source's definitions are `geodesicPoint` (AAC26, SS/CAT0Geometry/IsClosedConvexNonempty.lean), `box` with the infix `⊞₂` (SS/CAT0Geometry/RadialMetricAction.lean) and `IsOpposite` (SS/L2Filtrations/TopComapBoundConstData.lean); the README's "geodesic point", "box sum x ⊞ y" and "opposite" are those words. Say instead that these three terms and the symbol are the source's and that none of its machine-made theorem names is used. (The same sentence was corrected in the base design.)

## C03 — The Check "every convex cone is flat" needs 0 in the cone

A flat set (4.4) contains 0. In Mathlib's sense a convex cone is closed under positive scalars only (`ConvexCone`), and the open half-line (0, ∞) ⊆ ℝ is one; it is closed under ⊞ = + and the pairing is additive on it, but 0 ∉ K. Write "every convex cone containing 0" (4.4, Checks, line 471).

## C04 — The uniqueness of geodesic segments inside 1.1(b) is already in the pinned Tau Ceti

1.1(b) says that `p_t(x, y)` is the point at time t of every geodesic segment, and 2.1(a) quotes it as "Y has unique geodesics (1.1(b))". That two geodesic segments with the same ends agree on [0, 1] in a CAT(0) metric space is `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`), and CATZeroSpaces 2.1 records it as a consequence. The new content of 1.1 is (a), (c), (d). Cite the declaration in (b) and in the *Needs:* line, and keep (b) as the link between the two descriptions.

## C05 — 6.2(b) assumes complete factors also where no completeness is needed

For a countably incomplete ultrafilter (every nonprincipal ultrafilter on ℕ) the ultralimit is complete whatever the factors are: KL97, Lemma 2.4.2 (p. 132), is stated for arbitrary pointed metric spaces. The README's own route gives it: choose the sets B_n with empty intersection (as the base's 11.4 does in its second case), so that n(i) is finite for every i and no limit in X_i is taken. The Check on principal ultrafilters shows completeness of the factors is needed in the other case. Would the author state (b) as "if 𝒰 is countably incomplete, or if X_i is complete for 𝒰-almost every i"? As written, (b) is true and 6.3 uses only the complete case; the sentence in the 6.3 Check that (a) "extends" KL97 would then be exact for 6.2 as well.

## N01 — Process words

"Numbering of the filed statement" with its table (lines 94–119), "The filed family form" (5.3, Checks), "the first clause of the filed §18(a)" (Scope) and "This is the parent design, which this roadmap must follow in the merge order" (supplier contracts, line 1303) describe how the text was filed and ordered. The table could be headed by the numbering it translates without "filed"; the last sentence is not needed once the supplier subsection names the sections.

## N02 — The *Needs:* line of 10.3 lists 10.1, which its route does not use

No step of the route of 10.3 quotes 10.1, and no other section does. Either drop it from the line, or say in 10.3 what 10.1 adds (applied to h it shows that the values of h are the greatest maximisers of `⟨1_S, h⟩ − a·val(S)` as well).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.1 | CATZeroSpaces 2.1 | yes | yes | Busemann convexity |
| 2.1 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |
| 2.1 | CATZeroSpaces 3.3 | yes | yes | Pythagoras, no completeness |
| 2.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality with c = Σw = 1; existence on complete convex F |
| 2.2 | CATZeroSpaces 3.3 | yes | yes | the 1-Lipschitz remark |
| 2.2 | CATZeroSpaces 3.4 | yes | yes | finite-family Lipschitz bound |
| 2.3 | CATZeroSpaces 3.3 | yes | yes | |
| 2.3 | CATZeroSpaces 4.1 | yes | yes | nonempty bounded set, complete metric space |
| 2.3 | CATZeroSpaces 4.2 | yes | yes | |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak with (z, 0, x, y) recomputed |
| 4.2 | CATZeroSpaces 2.1 | yes | yes | |
| 4.3 | CATZeroSpaces 2.1 | yes | yes | |
| 4.3 | CATZeroSpaces 3.3 | yes | yes | |
| 5.1 | CATZeroSpaces 1.3 | yes | yes | quadrilateral inequality; ultrametric case in its Checks |
| 5.3 | CATZeroSpaces 1.3 | yes | yes | |
| 5.3 | CATZeroSpaces 3.3 | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product and convex subsets; see R02 for (b) |
| 6.3 | CATZeroSpaces 1.1 | yes | yes | |
| 6.3 | CATZeroSpaces 2.1 | yes | yes | |
| 6.2 (Check) | base 11.4 | yes | yes | equivalence lim rd = 0, totals bounded on a member |
| 7.1 | base 3.3 | yes | yes | dilation t·x = (s ↦ ts)∘x, t ≥ 0 |
| 7.1 | base 4.4 | yes | yes | image measure under (φ, ψ) |
| 7.1 | base 5.1 | yes | yes | (c): d² = M(x,x) + M(y,y) − 2M(x,y) |
| 7.1 | base 7.1 | yes | yes | |
| 7.1 | base 7.2 | yes | yes | (a) commutativity, (c) both moment identities |
| 7.1 | base 8.3 | yes | yes | finite-step x, y, every z |
| 7.2 | base 3.3 | yes | yes | id∘x = x, composition, 0·x = 0 |
| 7.2 | base 4.4 | yes | yes | ν_(a·x, a·y), ν_(a·x, b·x) |
| 7.2 | base 5.1 | yes | yes | (b), (c) |
| 7.2 | base 6.2 | yes | yes | completeness |
| 7.2 | base 6.4 | yes | yes | (a) density |
| 7.2 (Check) | base 1.4 | yes | yes | (b) measure algebra |
| 8.1 | base 3.3 | yes | yes | truncation, discretisation |
| 8.1 | base 4.3 | yes | yes | (c) rel formula |
| 8.1 | base 4.4 | yes | yes | |
| 8.1 | base 5.1 | yes | yes | |
| 8.2 | base 1.3 | yes | yes | (b) |
| 8.2 | base 3.1 | yes | yes | conditions (1)–(6) |
| 8.2 | base 3.4 | yes | yes | controlled maps, constant C |
| 8.2 | base 4.2 | yes | yes | |
| 8.2 | base 5.1 | yes | yes | d through integrals of rel |
| 8.2 | base 10.3 | yes | yes | Sub(ι) is a continuous rank lattice |
| 8.2 | base 12.1 | yes | yes | preserves rel, meets, mass |
| 9.1 | base 4.2 | yes | yes | |
| 9.1 | base 4.3 | yes | yes | (a), (d) |
| 9.1 | base 7.1 | yes | yes | μ_(x∗y) = image of ν under s + t |
| 9.2 | base 1.3 | yes | yes | (b) |
| 9.2 | base 4.3 | yes | yes | (e) slice measures |
| 9.2 | base 8.1 | yes | yes | (a), (b), (c) |
| 10.1 | base 3.2 | yes | yes | |
| 10.1 | base 4.4 | yes | yes | ⟨1_S, shift_c x⟩ = ⟨1_S, x⟩ + c·val(S), recomputed |
| 10.1 | base 8.1 | yes | yes | (b) |
| 10.2 | base 1.3 | yes | yes | (b), (c) |
| 10.3 | base 1.3 | yes | yes | |
| 10.3 | base 3.1 | yes | yes | (5)–(6) |
| 10.3 | base 3.2 | yes | yes | |
| 10.3 | base 8.1 | yes | yes | (b), (c) |

"base" is ContinuousRankLatticesAndFiltrations, read as its design stands on the board (`packages/ContinuousRankLatticesAndFiltrations/design/README.md`); see `## Not verifiable` for its state. CATZeroSpaces was read on main.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) uniqueness, (c) | algebra; t = 0, 1; x = y | (1−t)t²D² + t(1−t)²D² − t(1−t)D² = t(1−t)D²(t + 1 − t − 1) = 0; t = 0 gives d(x, p) ≤ 0 | true | none |
| 1.1(d) | tripod, collapse of one leg | d(x, y) = 2, d(fx, fy) = 1; p_(1/4)(x, y) at 1/2 on the collapsed leg ↦ o; p_(1/4)(o, y) at 1/4 | distance preservation needed, as claimed | C04 on (b) |
| 1.2 | circle of length 4, 0 and 2; ℚ² | at z = m + 2: left 4, right ((2−a)² + a²)/2 − 1 ≤ 1; Cauchy bound → ((D/2)² + (D/2)²)/2 − D²/4 = 0 | true; both hypotheses needed | none |
| 2.1(b), (c) | half-planes; discs; segments [−n, n] × 0 | r_n = n unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); Pythagoras gives d(p_n, p_k)² ≤ abs(r_k² − r_n²) both ways | true | none |
| 2.3(b), (c) | ±1 on ℝ, y = 3; ℤ on ℝ; rotation by π/2 | orbit {±3}, circumcentre 0, d = 3 ≤ r = 6; unbounded orbit, no fixed point; (1/#G)Σ d(q, g·y)² = d(q, y)² on Fix | true | none |
| 3.1 | line, speed 2; tripod | f_t(n) = (4nt − n²)/(2t) → 2n; tripod: (t² − (s+t)²)/(2t) → −s; (c): c² − 2f_t after substitution | true; sign as in `TauCeti.busemann` (⨆ of t − d) | none |
| 4.1(b) | half-line; sup norm on ℝ² | a⟨x,y⟩ ≤ ⟨a·x, y⟩ from 1.1(a), reverse from a²⟨x,y⟩ ≥ a⟨y, a·x⟩; sup norm: 1/8 ≠ 1/4 | true; CAT(0) needed | none |
| 4.2(a), (b), (f) | tripod cone, x at 1, y at 2, z at 1 on three legs | ‖m‖² both ways gives 4‖m‖² = 2‖x‖² + 2‖y‖² − d²; tripod: 1 = 1 + 4 − 4, d(x, x ⊞ y) = 2, (b): −3 ≤ −1 | true | none |
| 4.3(b) | tripod cone | x ⊞ t·v = (1 + t)·p_τ, τ = t/(1+t); distance 2(1 − t) for t ≤ 1, 0 after | true | none |
| 4.4 | two legs; three legs; (0, ∞) ⊆ ℝ | ‖w‖² = ‖w′‖² = ⟨w, w′⟩ = Σ‖·‖² + 2Σ⟨·,·⟩; three legs: 0 ≠ −2; (0, ∞) lacks 0 | true | C03 on the Check |
| 4.5(b), (c) | tripod cone; ℝⁿ | ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨u, x′ ⊞ y′⟩ = −‖x‖² − 2⟨x,y⟩ − ‖y‖² = −‖u‖²; g(z) = −2s on leg 3 | true | none |
| 4.6 | one pair on legs 1, 2; pairs on legs (1,2), (1,3); J = ∅ | K = legs 1 ∪ 2; y′ on leg 3 has g = −2 ≠ 0; E_∅ = X | true | none |
| 5.1 | q = 0, 1, 2; ℓ¹ square; 3-point ultrametric | q = 1: 2d² = 2d²; flat square 8 = 8; ℓ¹: 16 > 8; ultrametric 2 ≤ 8; step: each side of the sum counted as stated | true | none |
| 5.2 | ℝ, z = (0, 1); reflection, y = 3 | a_(k+1) ≤ (1 − t)²a_k + t²V; 1/8 = V/2; 9/2 = 9/2 | true (equality on ℝ) | C01 on the Summary |
| 5.3 | axes of ℝ² | lemma from quadrilateral + Pythagoras; a² + e² on both sides | true | C01 on the Summary |
| 6.1(a) | ι empty, one factor; ℓ¹ | Σa_i² = Σb_i² = d²/4, d² ≤ Σ(a_i + b_i)² ≤ d² forces a_i = b_i = d_i/2 | true | none |
| 6.1(b) | ℝ, c | carrier `(X, c·d)` and completeness are §2.1 of LengthSpacesAndPointedLimitsDictionary | duplicated | R02 |
| 6.2(b) | principal 𝒰 with X = ℚ; s_i = 0; nonprincipal on ℕ | abs(s_i)·d(u^n_i, v_i) ≤ Σ_(k≥n) 2^(−k) = 2^(1−n) on B_n; ℚ incomplete; one point | true; narrower than KL97 for countably incomplete 𝒰 | C05 |
| 6.3 | constant ℝⁿ, s_i = 1/i; principal 𝒰 on the tripod cone | 1.1(a) × s_i² passes to the limit; ⟨[x],[y]⟩ = lim s_i²⟨x_i, y_i⟩ | true | none |
| 7.1, 7.2, 7.3 | two and three lines of K² (val = dim/2); L² of a probability space; total rank 0 | d(x, m)² = (M(x,x) + M(y,y) − 2M(x,y))/4; CN gap = M(z, x∗y) − M(z,x) − M(z,y) = 1/2 at z = 1_(ℓ₃); ‖1_ℓ‖² = 1/2 | true | none |
| 8.1(f), 8.2 | const_0, const_δ; three-point measure algebra → planes of K³; doubling K² → K⁴ | d = δ·val(⊤)^(1/2); 2/3 → 0, pairing 1/3 → 2/3; rd 2 → 4 = C·2 | true | none |
| 9.1 | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); ℓ′ = ℓ | ν(Q(1,0)) = 0, ν(Q(1,−1)) = ν(Q(0,0)) = 1/2, ν(Q(0,−1)) = 1, so ν = (δ_(1,−1) + δ_(0,0))/2; with ℓ′ = ℓ: 1/2 ≠ 0; join rank μ[a,∞) + μ(−∞,a] − μ{a} = val(⊤) | true | none |
| 9.2, 9.3 | same pair, third line ℓ″ | D(ℓ) = 1/2 − 1/2 = 0, D(ℓ′) = 0 + 0, D(ℓ″) = 0 − 1/2; Z(D) = {0, ℓ, ℓ′, K²}; const_1 ∗ x′ = 1_(ℓ′) | true | none |
| 10.1 | x = 1_ℓ at a = 1/2 and at the atom a = 1 | values 0, 1/4, −1/4, 0; at a = 1: 0 and 0 on [0, ℓ] | true | none |
| 10.2 | deg = 0; deg = c·val; chain [0, 1] with deg(1) = 0 | f = max(0, −a·val(⊤)); η·rd(S, T) ≤ f(a−η) + f(a+η) − 2f(a) + 2ε (the text's 4ε is weaker and suffices); for a < b: (b − a)(val T − val(S ⊓ T)) ≥ 0 | true | none |
| 10.3 | rank-two example; deg(u) = √u on [0, 1]; discretisation y | F_a = 0, 1 − a/2, −1 − a/2, −a; h jumps at ±2, m = 0, ‖h‖ = 2; δΣ deg(h_(jδ)) ≥ δ²Σ(2j − 1)val(h_(jδ)) = ‖y‖² by summation by parts; ∫ 1/(4a) da = ∞ | true as stated in 10.3 | none |
| Summary, canonical filtration | P = {0, K²} with the same deg | const_0 and h′ (values K², ℓ₀, 0) both satisfy the three conditions; ‖h′‖ = 2 ≠ 0 | false without "values in P" | R01 |
| 10.4 | −∞ off the chain 0 ⊂ ℓ₀ ⊂ K²; chain [0, 1] with −∞ on [1/2, 1) | P = {0, ℓ₀, K²}, same F_a on P; sup F_0 = 1/2 not attained | true | none |

## Duplication and ownership

By object, against the pinned libraries, the roadmaps on main and the open roadmap pull requests (searched for ultralimits, asymptotic and Euclidean cones, rescaled spaces, Enflo type, inductive means, Busemann functions, Hadamard and CAT(0)): metric ultralimits, cone structures on CAT(0) spaces, the cube inequality, finite L² products of CAT(0) spaces and the canonical filtration of a supermodular degree have no other owner. "Ultralimit" elsewhere (CStarClassification, CategoricalOperatorAlgebras) is the ultrapower norm of operator algebras; "Enflo" elsewhere (BanachSpaceTheory, BooleanFunctionAnalysis) is Enflo's space without the approximation property. The pinned Tau Ceti has no product, projection, ultralimit or cone statement for `IsCATZeroSpace`; it has the uniqueness of geodesic segments (C04). The one shared object is the rescaled space (R02). The base design hands "Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus, opposite filtrations, the canonical filtration of a supermodular degree, and ultralimits of filtrations" to this roadmap in its Scope, so there is one owner on each side. ArithmeticTensorPricesPartII, named as a neighbour, is a design on the board.

Overlap check: read CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary, InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary, SlopesOfHermitianVectorBundles, ContinuumRandomTrees; shared: the rescaled space `(X, c·d)` and its completeness, owner LengthSpacesAndPointedLimitsDictionary 2.1 (R02); the uniqueness of geodesic segments, owner Tau Ceti and CATZeroSpaces 2.1 (C04); nothing else.

Dependency check, as printed:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorPrices (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 136 edges, 0 problem(s)

No UPWARD or CYCLE line. Both named suppliers of the plan (CATZeroSpaces on main; the base design) and the supplier R02 asks for precede this roadmap.

Source independence: 20 passages compared with 2 sources (the 15 sampled sections, and the definition of 4.1, the statements of 2.2, 4.5 and 10.3 and the route of 6.2(b)), none shared beyond what the mathematics forces: AAC26 is Lean code without prose and the README's statements are sentences, and the route of 6.2(b) is organised differently from the proof of KL97, Lemma 2.4.2; largest share AAC26, 72 of 73 locators; contents compared with AAC26's folders: independent (its folder CAT0Geometry is spread over Layers 1–5, 9 and 10, L2Filtrations over Layers 7–9, MetricUltralimits is Layer 6, and the layer order follows the dependency lines).

Research link: The statements come from AAC26 (Alpöge, Anonymous, Claude; Sutherland's edition, 2026), an unrefereed machine-written development. Classical counterparts named by the README: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemma 2.4.4) for 6.3, and Harder–Narasimhan filtrations (SlopesOfHermitianVectorBundles §§3.1–3.3) for 10.3. Rests on the README and the two texts read.

## Verified sound

- Routes: all 30 targets recomputed by hand (the table above gives the sampled ones, the headlines and those a remark touches); every Check evaluated, 97 in all, with the one imprecision of C03.
- Sources, the seeded sample: for each of 1.1, 1.2, 2.1, 2.3, 4.2, 4.4, 4.6, 6.1, 6.2, 6.3, 7.2, 9.1, 9.3, 10.2, 10.4 I opened every AAC26 file its source line names and found the statement there: geodesic points and the 1-Lipschitz clause (IsClosedConvexNonempty, LeOfSqLeSqInterLeft, PriorityNormedAddCommGroup); the dense criterion (PriorityNormedAddCommGroup, with the class in IsCompleteCAT0); projections under isometries and along monotone families (UnivEqProj, ClosureGtProj); fixed sets and fixed points near an orbit, the orbit barycentre (UnivEqProj, UnivEqProj2); the box sum laws and the criterion (BoxMatrixIdentityEq, RadialMetricAction); associativity on flat sets (BoxMatrixIdentityEq); the flat set through compatible pairs (ExistsTopComapBound, ProdMkLeftHn); finite products and rescaling (MetricSpaceDist); ultralimits, completeness, coordinatewise geodesic points, the cone structure and its formulas (SeparationQuotientMetricSpace, CompleteSpace, MkCongr2, SeparationQuotientZeroSmul); the cone theorem (DistIdentity, TopComapBoundConstData, IsClosedMembership); opposite filtrations (ValueEqZero); maximisers (IioBotMem) and the canonical filtration with extended-real degrees (FilterEqLim, PolynomialMvPolynomial). All 34 files the README names are in the sources cache. The README is more general than the source in places (Tau Ceti's class without completeness; `max(B, 0)` for the source's `|B|`; no `deg(⊥) = 0` in 10.2), each time with its own route, which I checked. For 4.4 I located (a) in the source and checked (b), (c) from the route only.
- KL97: §2.4.2 begins on the printed page 131; Lemma 2.4.2 (completeness) and Lemma 2.4.4 (ultralimits of CAT(κ) spaces) are on the printed page 132 (KL97 lines 652–697). The locator is right.
- Tau Ceti at the pin, each opened: `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.instIsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`); `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`); `TauCeti.busemann` (the supremum of `t − d(γ t, x)`, as the Conventions say), `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`TauCeti/Topology/MetricSpace/Busemann.lean`); `TauCeti.ConvexAlongGeodesics`, `TauCeti.convexAlongGeodesics_dist_sq` (`TauCeti/Analysis/GradientFlow/GeodesicConvex.lean`); `TauCeti.FiniteMeasuredSets`; `TauCeti.RankDegree` (ℕ-valued rank, as the Scope says) and `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries` (`TauCeti/Order/HarderNarasimhan/Basic.lean`).
- Mathlib at the pin: all 21 names of the supplier contracts exist in the files named (among them `SeparationQuotient.instMetricSpace` in `Mathlib/Topology/MetricSpace/Basic.lean`, `Dense.exists_countable_dense_subset` in `Mathlib/Topology/Bases.lean`, `MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion`, `Metric.complete_of_convergent_controlled_sequences`, `PiLp.dist_eq_sum` with its hypothesis `0 < p.toReal`).
- Cross-roadmap citations: 58 resolved (table above). SlopesOfHermitianVectorBundles §§3.1–3.3 and DiophantineApproximationAndTranscendence §2.5 exist with the subjects named; IntegrableSystems uses "radial action" for the action variable, as the Scope says.
- Principles: no shortcut, no algorithm, no copied passage, no gap token; the plan lists no gap and the package adds nothing to a supplier. The organisation is the roadmap's own (see Source independence).
- No `Suggested.lean` exists at the design stage; nothing was elaborated (this lane does not elaborate), and the padding probe and the `#check` comparison do not apply.
- Downstream use: the cone theorem (7.2 with 7.3; from the Summary), 9 clauses: continuous rank lattice → base 1.1; 𝔉(L) → base 3.1; d → base 5.1, 5.3; Hadamard → Conventions with 1.2, base 6.2, 6.4(a), 7.1(c); cone structure → 4.1; const_0 and dilations → base 3.2, 3.3; ⊞ → 4.2; ∗ → base 7.1; M → base 4.3.
- Downstream use: the canonical filtration (10.3; from the Summary and the consumers' list), 9 clauses: sublattice P with ⊥, ⊤ and closed supermodular deg → 10.2; ID_deg → base Layer 8; finite-step y → base 3.2; ‖y‖ → 4.1 with 7.2; ⟨1_S, h⟩ → 7.2 with base 3.2; values of h in P → 10.3(b) (missing from the Summary, R01); m(h) → base 4.3; greatest maximisers → 10.2(b); least B → 10.3(c).
- Downstream use: ultralimits of Hadamard spaces (6.3(a)), 5 clauses: ultrafilter → Mathlib `Ultrafilter`; pointed spaces, scales, admissible families, quotient → 6.2; Hadamard → Conventions; completeness → 6.2(b); geodesic points → 1.1.

## Not verifiable

- The base roadmap ContinuousRankLatticesAndFiltrations is a design on the board whose own review asked for one change (its 4.1 gains the hypothesis G ≥ 0; the use here, through 4.2, is unaffected). It is not on main, not an open pull request and not in the merge order, so its sections were resolved against the design as submitted; a renumbering in its repair would move the citations.
- Proofs inside AAC26 were not checked beyond the statements; the README's routes were checked independently instead.
- Ownership against the board's other designs was checked by name only where the README names them (ArithmeticTensorPricesPartII).

## Source issues

- none

## For the human reviewers

- Scope: 72 of 73 source locators are to AAC26, an unrefereed machine-written Lean development of 2026; the one refereed source, KL97, is a comparison for 6.3. I found no refereed text stating Layers 4 and 7–10.
- Licence: AAC26 is recorded as Apache-2.0 from a GitHub repository under the class `author-page`; the manifest holds one URL and hash for a work of which the README cites 34 files.
- Order: the base roadmap is itself an unaccepted design; this one can only follow it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab2f966f7e955130cd2131452ba2c623d49371c9", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
