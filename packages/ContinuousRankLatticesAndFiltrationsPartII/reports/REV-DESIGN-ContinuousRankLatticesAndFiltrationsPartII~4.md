<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36923#issuecomment-7798525466 -->
Review (claude) of 59566d4

Verdict: accepted

**Source independence:** 28 passages compared with 2 sources (the statements and definitions of the 15 sampled sections against the 24 files they name, the three repaired passages, the nine source lines rewritten in round 3 and the comparison with KL97 in 6.2 and 6.3), none shared beyond what the mathematics forces: AAC26 is Lean code without prose; largest share AAC26, 72 of 75 locators; contents compared with AAC26's folders: independent (the files of CAT0Geometry serve Layers 1–5, 9 and 10, those of L2Filtrations Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the Needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

**Research link:** The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The finding of the previous round (the Summary's headline on ultralimits) and its three smaller remarks are repaired, and every statement, route and Check held when recomputed, as did the sampled source locators, the library names at the pins and the supplier citations. There are two small corrections (two source lines that locate less than the statements above them; a pointer to a table the base roadmap no longer has) and one format note, none blocking.

## C01 — The source lines of 2.1 and 10.4 locate less than the statements above them

A reader who opens the files to see what the source proves finds less than the sections state, and the lines do not say which part is this roadmap's own, as the lines of 4.4, 5.1, 5.2, 6.2, 7.3, 10.1 and 10.3 do.

In 2.1 (source line, line 216) the two files have the equivariance of (a) only for an isometry between two complete CAT(0) spaces (AAC26, SS/CAT0Geometry/UnivEqProj.lean line 38, SS/CAT0Geometry/ClosureGtProj.lean line 49); the first sentence of (a), for a distance-preserving map into an arbitrary metric space, is the README's own, by its route. In 10.4 (source line, line 1188) the file has the existence of h with the two properties, the bound ‖h‖ ≤ abs(B) and deg(⊤) = m(h) (AAC26, SS/CAT0Geometry/PolynomialMvPolynomial.lean lines 51–53 and 107–109); uniqueness and the sharper bound ‖h‖ ≤ max(B, 0) come from 10.3(b) and (c).

The smallest change: add to each line a clause of the kind the other sections carry, for example "which have (a) for isometries between complete CAT(0) spaces, (b) and (c); the form of (a) for an arbitrary metric target follows by the route above", and "which have existence, the bound ‖h‖ ≤ abs(B) and the value at ⊤; uniqueness and the bound max(B, 0) follow from 10.3".

## C02 — The paragraph on the numbering §§15–22 points to a table that the base roadmap no longer has

In the Conventions (line 96) the paragraph says that the numbering §§1–14 is one "which that roadmap translates in its own table". The design of ContinuousRankLatticesAndFiltrations had such a table; its package text, the later state of that roadmap, has none (no section sign occurs in it, and its paragraph on this roadmap now lists the sections used by their own numbers, which agree with the contracts here). A reader sent to the base for the table does not find it.

The smallest change: end the sentence at "was planned from". Since neither numbering is in any published text, the author may also prefer to drop the paragraph and its table together with the clause "which is the first clause of §18(a) in the numbering §§15–22" in the Scope; that is a matter of taste, and nothing else in the README depends on the numbers.

## N01 — 2.1(b) and (c) are stated for sequences; the same route gives directed families

The source states both limits for families indexed by a directed set (AAC26, SS/CAT0Geometry/UnivEqProj.lean lines 49–56), and the route of 2.1 (a monotone bounded net of radii, the Pythagoras inequality, completeness) does not use countability. One sentence ("the same holds for families indexed by a directed set") would keep the generality.

## Questions for the author

- The Scope of ContinuousRankLatticesAndFiltrations still hands this roadmap "ultralimits of filtrations". What is stated here is the ultralimit of the cones 𝔉(L_i) as a Hadamard cone (6.3(b) with 7.2) and that the metric of the base's ultraproduct lattice is an instance of 6.2. No statement compares the ultralimit of the 𝔉(L_i) with 𝔉 of the ultraproduct lattice of base 11.4. The repair report of the previous round leaves this to a human; it is listed again below for that reason.

## Repairs of the previous round

| previous remark | state | the repaired passage |
| --- | --- | --- |
| F01 (P2), Summary on ultralimits | repaired | "Its geodesic points are taken coordinatewise. If the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on it, with the class of the cone points as its cone point, and its box sums are taken coordinatewise too." With the new Check of 6.3, "Base points at the cone points are needed in (b)" |
| C01, file of `SeparationQuotient` | repaired | "`Mathlib/Topology/Defs/Filter.lean`: `SeparationQuotient`; `Mathlib/Topology/MetricSpace/Basic.lean`: `SeparationQuotient.instMetricSpace`" (both opened at the pin) |
| N01, weak monotonicity | repaired | Conventions: "**Monotonicity.** "Increasing" and "decreasing" are weak, as in the base: a constant function or sequence is both." The base's Conventions say "\"Increasing\" and \"decreasing\" are weak" |
| N02, sign of C in 8.2(e) | repaired | "suppose there is C ≥ 0 with val′(f(u)) − val′(f(v)) ≤ C·(val(u) − val(v)) whenever v ≤ u", the wording of base 3.4 |

The pattern of the old F01 (a Summary bullet against its section) was applied again to all seven bullets: each carries the hypotheses of its section (1.1(a), (d); 4.1, 4.2(b), 4.5(b), 4.6; 6.3(a), (b); 5.1–5.3; 7.2, 7.3; 9.1(a), 9.2(a), (b); 10.3(b), (c)). The pattern of the old C01 (a name and the file it is said to be in) was applied to all 39 names of the two library lists. The pattern "a source line locating less than its statement", repaired in round 3 for nine sections, still holds for 2.1 and 10.4 (C01 above).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, Monotonicity (changed) | base, Conventions (Lattices) | yes | yes | weak monotonicity |
| 8.2(e) (changed) | base 3.4 | yes | yes | "there is C ≥ 0 with val′(f(a)) − val′(f(b)) ≤ C·(val(a) − val(b)) whenever b ≤ a"; the image is an L² filtration |
| Conventions, numbering | base, a table of §§1–14 | no longer | — | C02 |
| 1.2, 6.3 | CATZeroSpaces 1.1 | yes | yes | complete pseudometric space, (ii) ⇒ (i) |
| 2.1 | CATZeroSpaces 2.1, 3.1, 3.3 | yes | yes | Pythagoras without completeness |
| 2.2 | CATZeroSpaces 3.2, 3.3, 3.4 | yes | yes | variance inequality with c = Σ w_i = 1; Lipschitz bound for finite weighted minimisers; the remark that nearest points move by at most the distance |
| 2.3 | CATZeroSpaces 3.3, 4.1, 4.2 | yes | yes | complete CAT(0) metric space, nonempty bounded set |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak and the quadrilateral inequality on pseudometric spaces; ultrametric spaces in its Checks |
| 4.2, 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product, convex subsets, the L¹ Check |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head, a new roadmap) | yes | copy with metric c·d, a dilation of ratio c, complete exactly when X is |
| 6.2 (Check) | base 11.4 | yes | yes | total ranks bounded on a member; a ~ b when lim rd = 0; val = lim val_i |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes | yes | 5.1(c); 7.2(a), (c); 8.3 for finite-step x, y and every z |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 3.3(a), (b) with 0·x = const_0; 6.4(a) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 12.1: preserves rel, joins and meets, and the mass |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d); μ_(x∗y) as the image of ν under s + t |
| 9.2 | base 1.3, 4.3, 8.1 | yes | yes | 4.3(e); 8.1(a), (b), (c) |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | |
| 10.2 | base 1.3 | yes | yes | (b), (c) |
| 10.3 | base 1.3, 3.1, 3.2, 8.1, Layer 8 (ID_deg) | yes | yes | ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.1, 2.4, Layer 3; base 4.4, 3.3, 8.3, 11.4 | yes | yes | |

"base" is ContinuousRankLatticesAndFiltrations. It was read in its latest state on the board, the package text after its second repair (`packages/ContinuousRankLatticesAndFiltrations/README.md`), whose section numbers are those of its accepted design. CATZeroSpaces was read on the roadmap repository's main branch.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimits (changed, headline) | X_i = ℝ, s_i = 1, o_i = i; o_i = 0, s_i = 1/i; s_i = 0 | hypothesis fails for o_i = i (d(2i, i) = i); [x] ⊞ [y] = [(x_i + y_i)]; one point | true | none |
| 6.3, new Check | X_i = ℝ, o_i = i, x_i = i | d(x_i, o_i) = 0; d(2x_i, o_i) = i; d(0_i, o_i) = i; x_i = i + r ↦ r is an isometry onto ℝ | true | none |
| 6.3 (sampled, headline) | algebra | d(o_i, p_t) ≤ d(o_i, x_i) + d(x_i, y_i); d(a·x_i, 0_i) = a‖x_i‖; d(a·[x], b·[x]) = abs(a − b)·lim abs(s_i)‖x_i‖; [x] ⊞ [y] = [(2·p_(1/2)(x_i, y_i))] | true | none |
| 8.2(e) (changed) | C = 0; doubling K² → K⁴ | val′(⊤) ≤ 0, one point; rel′(fu, fv) ≤ val′(fu) − val′(f(u ⊓ v)) ≤ C·rel(u, v); 2 → 4 = C·2 | true | none |
| Conventions, Monotonicity (changed) | 4.3(b) in ℝ²; 10.2(a) with deg = 0 | constant distance; f = 0 on a ≥ 0 | weak reading is the one used | none |
| 2.1 (sampled) | half-planes; discs; [−n, n] × {0} | r_n = n unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); d(p_n, p_k)² ≤ r_k² − r_n² | true | C01, N01 on its source line and generality |
| 4.1 (sampled) | algebra; sup norm; a·x = a²x | a·0 = (a·0)·x = 0; d(a·x, 0) = a‖x‖, d(a·x, x) = (1 − a)‖x‖; Reshetnyak at (z, 0, x, y) gives ⟨z, y⟩ − ⟨z, x⟩ ≤ ‖z‖·d(x, y); f_t(n) = ⟨z, n⟩ − ‖n‖²/(2t); sup norm 1/8 ≠ 1/4 | true | none |
| 4.2 (sampled, headline) | algebra; tripod cone | d(2·m, x)² = 2‖m‖² − ‖x‖² + d²/2; CN at 2·m gives ‖m‖² ≥ (‖x‖² + ‖y‖²)/2 − d²/4; tripod: 1 = 1 + 4 − 4, −3 ≤ −1 | true | none |
| 4.3 | tripod cone | derivative 2a‖p‖² − 2⟨z, p⟩ at a = 1; x ⊞ t·v = (1 + t)·p_(t/(1+t))(x, v); 2(1 − t), then 0 | true | none |
| 4.5 (sampled, headline) | algebra; tripod cone | ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨z, u⟩ + ⟨z, x′⟩ = ‖z‖² + g(z); ⟨u, x′ ⊞ y′⟩ = −‖x‖² − 2⟨x, y⟩ − ‖y‖² = −‖u‖²; g = −2s on leg 3 | true | none |
| 4.6 (headline) | J empty; one pair on the tripod | E_∅ = X; E(a·y, a·y′) = E(y, y′); K = legs 1 and 2 | true | none |
| 5.1 (headline) | q = 0, 1, 2; ℓ¹ square; ultrametric | each antipodal pair counted twice by the two diagonals; 8 = 8; 16 > 8; 2 ≤ 8 | true | none |
| 5.2 (sampled, headline) | ℝ with z = (0, 1); reflection | a_(k+1) ≤ (1 − t)²a_k + t²V; V(k + 2)/(k + 2)²; 1/8 = V/2; 9/2 | true | none |
| 5.3 (sampled, headline) | axes of ℝ² | d(u, p′)² ≤ d(u, p)² + d(u, v)² + (d(p, p′)² + d(p′, v)² − d(p, v)²); a² + e² on both sides | true | none |
| 6.2 | ℚ on ℕ; principal at ℚ | abs(s_i)·d(u^n_i, v_i) < 2^(1−n) on B_n; ℝ; ℚ; complement of each point gives countable incompleteness | true | none |
| 7.1 (sampled) | two and three lines of K² | d(x, m)² = (M(x,x) + M(y,y) − 2M(x,y))/4 = 1/4; CN gap 3/4 − 1/4 = 1/2 = m(z) | true | none |
| 7.2, 7.3 (sampled, headline) | K²; L²[0, 1]; total rank 0 | 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1 (image of (δ_(1,0) + δ_(0,1))/2 under s + t); 1 = 1/2 + 1/2 + 0; 1/3 + 1/4 on both sides | true | none |
| 8.1 | const_0, const_δ; x = 1_ℓ | const_0 ≤ const_(2δ), const_δ ≤ const_δ, d = δ·val(⊤)^(1/2); ((u − u′)² + (v − v′)²)/2 | true | none |
| 9.1 (sampled, headline) | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)) | ν(Q(1, 0)) = 0, ν(Q(1, −1)) = ν(Q(0, 0)) = 1/2, ν(Q(0, −1)) = 1; ν = (δ_(1,−1) + δ_(0,0))/2; join rank μ[a, ∞) + μ(−∞, a] − μ{a} = val(⊤); regularised meet μ(∅) = 0 | true | none |
| 9.2 (sampled, headline) | same pair, third line ℓ″ | integrand val((S ⊓ x_a) ⊔ (S ⊓ x′_(−a))) − val(S) at non-atoms; D(ℓ″) = 0 + (−1/2); join condition fails at a = 1/2 | true | none |
| 9.3 (sampled) | one pair; a pair through ℓ″ | const_1 ∈ K with opposite const_(−1); shift_1(x′) = 1_(ℓ′); 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 | x = 1_ℓ, a = 1/2 | 0, 1/4, −1/4, 0 | true | none |
| 10.2 | deg = 0; a < b; chain | F_a(S ⊔ T) + F_b(S ⊓ T) − F_a(S) − F_b(T) ≥ (b − a)(val T − val(S ⊓ T)); η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 4ε; val(h_a) ≤ (sup deg − deg ⊥)/a | true | none |
| 10.3 (sampled, headline) | rank-two example; P = {0, K²}; deg = √u; const_(±1) | F_a: 0, 1 − a/2, −1 − a/2, −a; jumps at ±2, m = 0, ‖h‖ = 2; ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1; Σ_j δ·deg(h_(jδ)) ≥ δ²·Σ_k (2k − 1)·val(h_(kδ)) = positive part of ‖y‖²; ⟨1_(h_b), h⟩ = f(b) + b·val(h_b); ID(const_(±1)) = ±deg(⊤); ∫ 1/(4a) da = ∞ | true | none |
| 10.4 (sampled) | −∞ off 0 ⊂ ℓ₀ ⊂ K²; chain with −∞ on [1/2, 1) | deg(S ⊔ T) + deg(S ⊓ T) > −∞; sup F_0 = 1/2 not attained; on that chain the bound holds with B = 2 (ID ≤ ‖y‖ + abs(a_0)/2, a_0² ≤ 2‖y‖²) | true | C01 on its source line |

## Duplication and ownership

By object, against the pinned libraries, the roadmaps on main, the open roadmap pull requests and the board's packages: ultralimits, Enflo type, inductive means, asymptotic cones, Hadamard spaces, canonical filtrations. "Ultralimit" elsewhere is the ultrapower of operator algebras (CStarClassification, CategoricalOperatorAlgebras) and the ultralimit of sequences in profinite rings (Tau Ceti `TauCeti/RingTheory/ProfiniteRing.lean`); no roadmap states Enflo type or inductive means; asymptotic cones in LengthSpacesAndPointedLimitsDictionary 2.4 are pointed limits of proper spaces; canonical filtrations elsewhere are those of Hermitian bundles and of Habiro cohomology. The rescaled space is cited from its owner and the uniqueness of geodesic segments from Tau Ceti. The package adds nothing to a supplier and states no gap.

Overlap check: read CATZeroSpaces (main), LengthSpacesAndPointedLimitsDictionary, InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary, SlopesOfHermitianVectorBundles, ContinuumRandomTrees; shared: the rescaled space and its completeness, owner LengthSpacesAndPointedLimitsDictionary 2.1 (cited in 6.1(b)); the uniqueness of geodesic segments, owner Tau Ceti (cited in 1.1(b)); nothing else.

Dependency check, as printed:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

No UPWARD or CYCLE line.

Source independence: 28 passages compared with 2 sources (the statements and definitions of the 15 sampled sections against the 24 files they name, the three repaired passages, the nine source lines rewritten in round 3 and the comparison with KL97 in 6.2 and 6.3), none shared beyond what the mathematics forces: AAC26 is Lean code without prose; largest share AAC26, 72 of 75 locators; contents compared with AAC26's folders: independent (the files of CAT0Geometry serve Layers 1–5, 9 and 10, those of L2Filtrations Layers 7–9, MetricUltralimits is Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the Needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

Research link: The statements are those of AAC26 (Alpöge, Anonymous, Claude; edition by Sutherland, 2026), an unrefereed machine-written development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

## Verified sound

- Repairs: the four remarks of round 3 are repaired (table above), and the three changed statements and the new Check hold on new instances.
- Statements, routes and Checks: all 30 sections were recomputed; the table above has the sampled sections, the headlines and the changed passages. In particular the routes of 4.5(b), (c), 4.6, 6.2(b), 10.2 and 10.3 were followed step by step (the discretisation bound of 10.3(c) by Abel summation, the Riemann–Stieltjes step of 10.3(b) from supermodularity at S and h_a).
- Sources, the seeded sample (2.1, 4.1, 4.2, 4.5, 5.2, 5.3, 6.3, 7.1, 7.2, 7.3, 9.1, 9.2, 9.3, 10.3, 10.4): each of the 24 files named was opened and the statement found. Among them: equivariance and the two limits (AAC26 UnivEqProj.lean lines 38–56, ClosureGtProj.lean lines 80–129); the class with its three axioms, norm, pairing and box sum (RadialMetricAction.lean lines 17–37); homogeneity, superadditivity, the norm formula, the laws, the criterion and the projection onto a scaling-stable set (TendstoLimUnderEqGe2.lean lines 50–93); opposite pairs, the cancellation set, cancellation, the translated pairing, the isometry and composition (ProdMkLeftHn.lean lines 19–125); the group-orbit bound, the lemma and the family form (DistLePow.lean lines 23–43); ultralimits of complete CAT(0) spaces and of cones with base points 0 (MkCongr2.lean lines 19–33, SeparationQuotientZeroSmul.lean lines 59–82); the moment identities and the convolution midpoint (DistIdentity.lean lines 40–100); the finite-step superadditivity (MixedMoment.lean line 44); the Hadamard instance and the cone structure (TopComapBoundConstData.lean lines 21–36); the antidiagonal criterion, complements and the dense converse (ValueEqZero.lean lines 21–102); the join criterion, the closed sublattice and the identities on the cancellation set (ShiftIsCompl.lean lines 48–84); the flat set through compatible pairs (ExistsTopComapBound.lean lines 16–36); existence with the two properties and ‖h‖ ≤ abs(B) (FilterEqLim.lean lines 248–251); the extended-real form (PolynomialMvPolynomial.lean lines 51–53, 81–83, 107–109). No locator was flagged as unverified by the author.
- KL97: Lemma 2.4.2 and Lemma 2.4.4 are on the printed page 132 (KL97 lines 660–688), §2.4.2 beginning on page 131 (line 652), for ultralimits of sequences.
- Tau Ceti and Mathlib at the pin: the 39 names of the two lists are declared in the files named (`NNReal` in `Mathlib/Basic/NNReal/Defs.lean`, `SeparationQuotient` in `Mathlib/Topology/Defs/Filter.lean`, `PiLp.dist_eq_sum` with `0 < p.toReal`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` in `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries` in `TauCeti/Order/HarderNarasimhan/Basic.lean`).
- Principles: no shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no copied passage, no gap; the organisation is the roadmap's own. No machine path, pull-request number or source line number in the README.
- `plan.json`: 10 layers, 30 targets, 100 tests, no gap; targets 6.3 and 8.2 follow the repaired README.
- No `Suggested.lean` exists at the design stage: nothing was elaborated (this lane does not elaborate), and the padding probe and the `#check` comparison do not apply.
- Downstream use: the cone theorem (7.2 with 7.3; from the Summary), 9 clauses: continuous rank lattice → base 1.1; 𝔉(L) → base 3.1; d → base 5.1, 5.3; Hadamard → Conventions with 1.2, base 6.2, 6.4(a), 7.1(c); cone structure → 4.1; const_0 and dilations → base 3.2, 3.3; ⊞ → 4.2; ∗ → base 7.1; M → base 4.3.
- Downstream use: the canonical filtration (10.3; from the Summary and the consumers' list), 9 clauses: sublattice P with ⊥, ⊤ and closed supermodular deg → 10.2; ID_deg → base Layer 8; finite-step y → base 3.2; ‖y‖ → 4.1 with 7.2; ⟨1_S, h⟩ → 7.2 with base 3.2; values of h in P → 10.3(b); m(h) → base 4.3; greatest maximisers → 10.2(b); least B → 10.3(c).
- Downstream use: ultralimits of Hadamard spaces and cones (6.3; from the Summary), 7 clauses: ultrafilter → Mathlib `Ultrafilter`; pointed spaces, scales, admissible families, quotient → 6.2; Hadamard → Conventions; completeness → 6.2(b), second case; geodesic points → 1.1; cone structures on the factors → 4.1; base points at the cone points → 6.3(b), now also in the Summary.

## Not verifiable

- The base roadmap is a package on the board, not yet on the roadmap repository's main branch nor in the merge order read here; the dependency check therefore did not see that edge. Its sections were resolved against its package text; a later renumbering there would move the citations.
- Proofs inside AAC26 were not checked beyond the statements; the README's routes were checked independently instead. The ten AAC26 files named only in sections outside this round's sample were not reopened; earlier rounds read them.

## Source issues

- none

## For the human reviewers

- Scope: 72 of 75 source locators are to AAC26, an unrefereed machine-written Lean development of 2026; the one refereed source, KL97, is a comparison for 6.2–6.3. I found no refereed text stating Layers 4 and 7–10.
- Licence: `sources.toml` records AAC26 (a GitHub repository, Apache-2.0 by its note) under the class `author-page`, with one URL and hash for a work of which the README cites 34 files.
- Order: the base roadmap is a package on the board that has not reached the roadmap repository; this one can only follow it.
- Scope of the pair: the base's Scope assigns "ultralimits of filtrations" to this roadmap; it states ultralimits of the cones 𝔉(L_i), and no comparison with 𝔉 of the ultraproduct lattice of base 11.4.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "59566d41462c4dd935415740214f29fe69d783e8", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
