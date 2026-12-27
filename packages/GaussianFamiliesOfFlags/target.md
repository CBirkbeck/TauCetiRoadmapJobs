Verdict: design
Name: GaussianFamiliesOfFlags
Base: none
Owner: none

# Gaussian families of flags, Part I: closed sublattices, intervals and weighted products of continuous rank lattices; maps of lattices and the maps they induce on L² filtrations; sums, supports, restriction, projection and products of filtrations; scores, rescoring and clipping

Filed as board issue #46258. The filed text (`packages/GaussianFamiliesOfFlags/filed.md`) is the
specification, and the design reads all of it. This brief changes the carrier the filing writes on
(C1–C3) and records what other roadmaps already own (C5). The report,
`reports/TARGET-GaussianFamiliesOfFlags.md`, lists every search and every check behind it.

## Scope

### Why `design`

- **Not a duplicate.** A large share of the filed clauses is already stated in the
  ContinuousRankLatticesAndFiltrations family (CRLF I–IV, open pull requests #6941, #7002, #7443 and
  #7652, merge order 6, 572, 7 and 9). They are cited (C5). The rest is stated nowhere: the complete
  lattice of complete sublattices; that complete sublattices are closed; weighted products; maps of
  ratio c with their limits and chord defect; supports, monotone projection and products of
  filtrations; order from scores; rescoring; and the clipping bounds. The design owns these.
- **Not a Part II of CRLF.** The filed part opens a family with its own name and plan of four
  groups: this part; finite-step flags and grids; registers, Gaussian families and reading flags;
  and block decompositions with the descent step. Part III is already filed (#46259). Consumer
  briefs cite this roadmap by name and filed number: SwitchActivationAndDetection I–VI,
  PreparationAtComplexPlaces III and AnalyticRankFromPrimeSums. Their list is under Consumers. A
  rename to ContinuousRankLatticesAndFiltrationsPartV would break those citations and orphan Part
  III's base. CRLF I–IV are this roadmap's main suppliers, and none of them plans this part's
  residue.
- **No merge.** Every open target and design on the board was compared by object (report):
  - GaussianFamiliesOfFlagsPartIII (#46259) is a later group of this family. It states registers,
    gates, Gaussian families, chambers and reading flags, none of which is here. This target was
    filed first.
  - QuadraticDistanceLattices (#47316) has its own "pushes", "order contractions" and clip. They
    live on its axiomatic lattices with a squared distance, not on maps of rank lattices or on L²
    filtrations.
  - SwitchActivationAndDetectionPartII ("general tools on flags and lattices") owns wedges, tallies,
    extraction and the leakage criterion. Its brief already names this roadmap as a supplier.
  - OppositeLengthCategories, ExtractionOfGaussianFlags I–VI and SimultaneousGaussianFrames treat
    other objects.

### What this part owns

The filed §§1–4, renumbered k.n (C4). Each item is marked *own* or *cited* (C5):

- **Layer 1, lattices (§1).**
  - 1.1: the complete lattice of complete sublattices (own).
  - 1.2: closed and complete sublattices. Clauses (3) and (5) are own; the rest is cited.
  - 1.3: bounded sublattices and their closures (mostly cited).
  - 1.4: intervals (cited).
  - 1.5: finite weighted products of continuous rank lattices (own).
- **Layer 2, maps (§2).**
  - 2.1: definitions of the three classes of maps and of the induced map, and the group of
    length-preserving isomorphisms.
  - 2.2–2.3: maps that contract gaps, and the maps they induce.
  - 2.4: limits.
  - 2.5: chords, with addition A1.
  - 2.6: graded maps of ratio c.
  - 2.7: graded embeddings of ratio c.
  - 2.8: length-preserving isomorphisms.
  - All of Layer 2 is own, apart from the ratio-1 and Lipschitz clauses, which are cited.
- **Layer 3, sums, supports and products (§3).**
  - 3.1: the sum and its cut formula. (1)–(3) are own; (4)–(6) are cited.
  - 3.2: supports.
  - 3.3: restriction (cited, except (5)).
  - 3.4: the projection onto supports. (1) and (5) are own; the rest is cited.
  - 3.5: filtrations on a weighted product (own).
- **Layer 4, scores (§4).**
  - 4.1: order from scores (own).
  - 4.2: rescoring (own).
  - 4.3: clipping. (1) is cited; (2) and (3) are own, with addition A2.
- **The filed §5** ("what applies this part") becomes the README's Downstream consumers paragraph.
  It has no status and no *Needs* edge.

### Boundaries

- The other groups of the filed Scope belong to Part III (#46259) and to two parts that are not yet
  filed (finite-step flags; block decompositions).
- The further clauses of M2 Lemma 4.9(a) are not planned, as filed. These are commuting with
  shifts, keeping traces and the inequality for an action.
- The flags theory of CRLF I–IV is imported, never restated (C5).

### Conventions and decisions for the design

- **C1. The missing base.** The filing builds on ArithmeticSystemsOnShiftedLattices (ASSL) §§1–5, 9,
  11(a) and 12. That roadmap exists nowhere: not on main, not in any of the 182 open roadmap pull
  requests, not in a board package or issue, and not in the merge order. Three earlier briefs found
  the same (AbelianCategoriesWithLength C2, SlopeLawsAndMaximisers C2, SimultaneousGaussianFrames).
  The design re-bases every statement on the L² filtrations of a continuous rank lattice, as follows.
  - A *rank lattice* is a continuous rank lattice (CRLF §1.1). By CRLF III §4.1 this is exactly the
    filed (R): a bounded metric lattice with positive valuation, zero at ⊥, and complete metric.
  - A *flag* is an L² filtration, x ∈ 𝔉(L) (CRLF §3.1).
  - Every filed notion is translated by the dictionary below. The README writes it once in its
    Conventions.
  - ASSL appears in prose only (the Summary's history), never on a *Needs* line.

  | Filed (ASSL, M2) | Here | Owner |
  | --- | --- | --- |
  | rank lattice; len, gap, d₁, total | continuous rank lattice; val, rel, rd, val(⊤) | CRLF §1.1; CRLF III Conventions, §§2.1–2.2, 4.1 |
  | (N), monotone nets | the same | CRLF III §4.2(a)–(b) |
  | flags presentation X, F(L); cut(x, t) | 𝔉(L); x_t | CRLF §3.1 |
  | 0, anchor(t), ind U | const_0, const_t, 1_U | CRLF §3.2 |
  | x + s, s·x | shift_s(x), dilation (0 for s ≤ 0) | CRLF §§3.2, 3.3(b) |
  | clip(x, a, b) | (s ↦ max(min(s, b), a))∘x | CRLF §3.3 (the identity with (x ⊓ const_b) ⊔ const_a is a Check) |
  | ≤, ⊓, ⊔ of flags | levelwise | CRLF IV Conventions; LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.4 |
  | x ∔ y | x ∗ y = x ⊞ y | CRLF §7.1; CRLF II §7.2(b) |
  | chord(x, y, u) | p_u(x, y) = ((1 − u)·x) ⊞ (u·y) | CRLF II §§1.1, 4.2(c) |
  | dist, ‖x‖, ⟨x, y⟩ | d, d(x, const_0), M(x, y) | CRLF §§4.3, 5.1, 5.3; CRLF II §7.2(b) |
  | len x, rate of X | m(x), val(⊤) | CRLF §4.3 |
  | gap(x, y), d₁(x, y) of flags | ∫ rel(x_a, y_a) da = I(x, y, 0), ∫ rd(x_a, y_a) da | CRLF §§5.1, 5.2 |
  | call(x, y, s) | I(y, x, s) | CRLF §5.1 |
  | displ(x, y), displ(0, x) | image of ν_(x,y) under (s, t) ↦ t − s; μ_x | CRLF §§4.2–4.3 |
  | (D) | d(x, y)² = ∫ (s − t)² dν_(x,y) = 2∫_(r>0) (I(x, y, r) + I(y, x, r)) dr | CRLF §5.1 |
  | tails τ_φ, the integrability test | the same | CRLF IV §§1.1–1.2 |
  | stop-loss transform; its determination | the same | SlopeLawsAndMaximisers §2(b), (e) (board); StochasticOrders §§4.1, 4.4 (main) |
  | the Hadamard cone (ASSL §§1–3) | the same | CRLF II §§1.1, 4.1–4.2, 7.2; CATZeroSpaces |
  | sorting inequality of exponent 2 | the same | CRLF IV §2.3 |
  | supp(D) | filtrations with all values in D | closed for every closed D: CRLF §6.3(b) |
  | maximal flats (ASSL §9(c)) | maximal flat sets of 𝔉(L) | definition: CRLF II §4.4 (C3) |
  | joint score laws, seen U (ASSL §12) | defined in this roadmap's Conventions | none (C3) |

- **C2. The flag class (F) and flags presentations.**
  - The filing takes F(L) from the flag class "of EllipticCurveTorsorPointsPartV §20". That design
    (board, merge order 643) describes the class only in words, inside its hypothesis (H2). It
    defines nothing.
  - Here F(L) is 𝔉(L) itself: there is no class, no choice and no universe parameter.
  - The class's existence assertion, that every rank lattice has a cone of flags, is CRLF §3.1 with
    the cone theorem CRLF II §7.2.
  - Its three interfaces (cut calculus, displacement laws, joint scores) are the CRLF sections of
    the dictionary, plus C3. Consumers that cite "the closed instance of (F)" (SwitchActivationAndDetection
    I) cite these.
  - Every filed statement "for a flags presentation X" is stated for 𝔉(L).
  - The filed remark that "the same proof works with arbitrary presentations" (§3(e)) is dropped.
  - EllipticCurveTorsorPointsPartV is cited in prose only. This avoids a supply edge from a roadmap
    at merge order 643.
- **C3. Joint score laws and maximal flats** (ASSL §§9(c), 12). No roadmap, open pull request,
  package or library defines a joint law of more than two filtrations. CRLF I §4.2 has only the pair
  law ν_(x,y).
  - **The definition.** The Conventions define a joint score law of a set S ⊆ 𝔉(L) at scale c ≥ 0
    as a finite measure μ on ℝ^S (product σ-algebra) with total mass c·val(⊤), such that
    μ{ω : ω(x_i) ≥ a_i for i ≤ n} = c·val((x_1)_(a_1) ⊓ ⋯ ⊓ (x_n)_(a_n)) for every finite family
    in S and all reals a_i. This is the n-variable form of CRLF I §4.2. "seen U" is
    {ω : ω(1_U) = 1}. The filed scales c < 0 are degenerate (the filed (P) says so), and the design
    may keep them as a remark.
  - **No maximality needed.** With this definition, the filed clauses below hold for every set S and
    every joint score law of S, with no maximal-flat hypothesis (G3): §3(a)(2)–(3), §4(a)(1)–(7) and
    §4(b)(5)–(6). The routes are inclusion–exclusion on orthants plus CRLF III §3.1(b) (for c ≠ 0).
  - **Not needed in Part I: existence.** That every maximal flat set carries a joint score law (ASSL
    §12(c)(ii)) is used by no route of this part once C5 replaces the filed routes of §3(a)(4)–(6)
    and §4(c)(1). Part I does not plan it.
  - **Needed but unowned: maximal-flat facts.** Two filed clauses need facts on maximal flat sets that
    nobody states: §3(a)(1) (Λ(S) is a complete sublattice) and §4(b)(4) (rescoring stays in S).
    The design either writes those facts with complete routes, or records the two clauses as gaps
    naming them (Risk R1). The facts are:
    - a maximal flat set contains the constants;
    - it contains 1_(x_t) for each of its members x;
    - it contains 1_(U⊓V) and 1_(U⊔V) whenever it contains 1_U and 1_V.

    Either way, G3(c) gives both clauses for S = supp(D), with D a closed sublattice containing ⊥
    and ⊤.
- **C4. Section ids.** The worker reads only `### k.n` headings, so the design numbers sections k.n:
  - layer k is filed §k;
  - section n is the position of the filed letter, so §1(a)–(e) is 1.1–1.5, §2(a)–(h) is 2.1–2.8,
    §3(a)–(e) is 3.1–3.5, and §4(a)–(c) is 4.1–4.3;
  - filed clause numbers are kept, so §2(c)(8) is 2.3(8);
  - clauses added by G1–G6 are appended after the filed ones in their section;
  - a Conventions line states the rule "§k(x) is section k.n, n the position of x", because the
    consumers cite filed numbers;
  - the additions A1 and A2 go in `additions/`.
- **C5. Cited, not restated.** Each filed clause below is stated already. The design cites the
  owner on the section's *Needs* line and does not prove it again:
  - **Lattices (§1):**
    - §1(b)(1): Mathlib `tendsto_finsetSup_iSup` and `tendsto_finsetInf_iInf`, under CRLF III
      §4.2(b);
    - §1(b)(2): CRLF III §2.2(a);
    - §1(b)(4): CRLF III §5.3(a), for nonempty subsets (the empty family is ⊥ or ⊤);
    - §1(b)(6): CRLF III §5.3(b), with the ranking val itself;
    - §1(c)(3): CRLF III §5.3(c) with §1(b)(4);
    - §1(d): CRLF §1.3(e) and CRLF III §5.3(b).
  - **Maps (§2):**
    - §2(b)(8), second sentence: CRLF §3.4;
    - §2(c)(14): CRLF II §8.2(e) with C = c;
    - §2(e)(2)–(3) and §2(g) at c = 1: CRLF II §8.2(b)–(c). For general c the equality case
      follows from CRLF II §1.1(c), by the route of its (d);
    - §2(g)(12) at c = 1: CRLF IV §2.3(c);
    - §2(h)(2): CRLF II §8.2(c), for e and e⁻¹.
  - **Sums, supports and products (§3):**
    - §3(a)(4): CRLF IV §4.3(a);
    - §3(a)(5)–(6): CRLF §7.1 (the definition), CRLF II §7.2(b) (⊞ = ∗) and CRLF IV §4.2;
    - §3(b)(9): CRLF §6.3(b), for every closed D;
    - §3(b)(10)–(11), for complete sublattices containing ⊥ and ⊤: CRLF II §8.2(c);
    - §3(c)(1): CRLF III §6.1(d);
    - §3(c)(2)–(4): CRLF II §8.2(c);
    - §3(d)(2)–(4): CATZeroSpaces §3.3 with CRLF II §§2.1(a), 7.2(a);
    - §3(d)(6): CRLF II §4.3(a). supp(D) is closed, convex, nonempty and stable under scaling.
  - **Scores (§4):**
    - §4(b)(6) in pair-law form, for φ of linear growth: CRLF §4.4;
    - §4(c)(1): CRLF II §8.1(a), with ψ the clamp.
- **C6. The additions.** Both were searched by object (report). The parts already stated are cited,
  and the rest is the addition.
  - **A1, to CATZeroSpaces §2.1** (main), the chord defect of a map with
    d(f x, f y)² ≤ c·d(x, y)².
    - *Already stated:* the equality case at c = 1 is CRLF II §1.1(d), `IsGeodesicPoint.map`. For
      any c the equality case follows from CRLF II §1.1(c).
    - *The addition:* the inequality d(f(γ t), σ t)² ≤ t(1 − t)·(c·d(x, y)² − d(f x, f y)²), from a
      pseudometric space into a CAT(0) pseudometric space. Neither Tau Ceti nor CATZeroSpaces has it.
      CATZeroSpaces §2.1 is Busemann convexity.
    - The filed route and checks are correct (report).
    - *Fallback:* if CATZeroSpaces declines it, the design states A1 in 2.5 as a labelled general
      statement, never twice.
  - **A2, the censoring error.** The filing hosts it at StandardDistributions §1.10, as a further
    clause of "Hinge moments of a real random variable" written in ExtractionOfGaussianFlags. That
    addition's id is §1.13 (ExtractionOfGaussianFlags `additions.json`), not §1.10.
    - *Host:* after StandardDistributions §1.13 once that addition has landed, else after §7.7
      (censoring), with the h_p identity clause left to §1.13.
    - *Already stated:*
      - p = k = 2 at [−a, a]: Tau Ceti `TauCeti.sq_sub_max_min_le_pow_four_div` (constant 1/16)
        and `MeasureTheory.Integrable.integral_sq_sub_max_min_le`;
      - the Gaussian even moments: Tau Ceti `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`
        (StandardDistributions §1.10);
      - the censoring map: StandardDistributions §7.7.
    - *The addition:* the identity |X − g(X)| = (X − r)₊ + (l − X)₊; the bound
      (|X| − a)₊^p ≤ κ(p, k)·a^(−k)·|X|^(p+k), with κ = p^p·k^k/(p + k)^(p+k); and the Gaussian
      constant 105.
    - The filed checks were recomputed: κ(2, 6) = 729/65536, κ(2, 2) = 1/16, and 7!! = 105.
- **C7. The product valuation.** The filed §1(e) cites "the product clause of the addition to CRLF
  III §2.2 written in InternalWeakCurves §1" (InternalWeakCurves brief, A1(ii)).
  - That design is a blocked board design, not in the merge order.
  - So 1.5's route writes the valuation clause, which is (V1) term by term, and cites the addition
    only as a comparison. Then no supply edge runs to an unordered design.
  - Strictness, completeness, the distances, coordinate convergence and the total are 1.5's own.
- **C8. Statability.** `Suggested.lean` imports no roadmap. It restates, with identical bodies, the
  CRLF definitions that its statements use, as CRLF II and IV do: `IsContinuousRankLattice`,
  `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv`,
  `constFiltration`, `oneStepFiltration`.
  - Headlines statable at the pins, all as Props with no sorry'd data:
    - 1.1, in the form "every set of complete sublattices has a greatest lower bound";
    - 1.2(5);
    - 1.5(3);
    - 2.3(12), 2.6(8) and 2.7(8);
    - 3.4(5);
    - 3.5(5), the distance formula;
    - 4.1, in pair-law form;
    - 4.3(2), together with A2's Gaussian clause on Mathlib's `ProbabilityTheory.gaussianReal`.
  - A metric on 𝔉(L) is tied to `filtrationDist` by a hypothesis, as in CRLF.
- **C9. Words.**
  - "gap", "len", "d₁" and "total" are the filed names of rel, val, rd and val(⊤). The README uses
    CRLF's names and gives the filed ones once.
  - "Graded" (ratio c) is not Mathlib's `GradedMonoid` sense.
  - "Capped" means const_a ≤ x ≤ const_b for some a, b.
  - The filed rescoring R_f is not CRLF I §3.3's φ∘x. They agree for continuous f, and the
    difference is a Check (G4).

## Final targets

Each item is stated in the filed text at the filed number. The locator is the filed § and the
collection file of OAI26lib that its Source line names. Hypotheses are as filed, read through the
dictionary of C1.

- **1.1** (§1(a)). The complete sublattices of a complete lattice, ordered by inclusion, form a
  complete lattice. Mathlib has only their partial order and ⊤ (`Order/CompleteSublattice.lean`).
  Locator: Flags/Sub.lean.
- **1.2** (§1(b)), for a continuous rank lattice L.
  - (3) gap(⨆_i U_i, V) ≤ Σ_i b_i when gap(U_i, V) ≤ b_i and (b_i) is summable.
  - (5) Every complete sublattice of L is closed.
  - (1), (2), (4) and (6) are cited (C5).
  - Locator: Flags/Sub.lean (`ofClosed`, `isClosed`).
- **1.3** (§1(c)). Bounded sublattices, their intersections, closures (a complete sublattice D̄,
  with D dense in it) and traces on a complete sublattice. Locator: Flags/Basis.lean.
- **1.4** (§1(d)). The intervals (−∞, a], [a, ∞) and [a, b] (a ≤ b), ranked from their least
  element, with total rank and relative rank as filed. Cited (C5). Locator: Flags/Interval.lean.
- **1.5** (§1(e)). For a finite family of continuous rank lattices L_i with weights w_i > 0, the
  product with val = Σ w_i·val_i:
  - (1) rel = Σ w_i·rel_i and rd = Σ w_i·rd_i;
  - (2) coordinate maps are uniformly continuous, and convergence is coordinatewise;
  - (3) the product is a continuous rank lattice;
  - (4) its total rank is Σ w_i·val_i(⊤);
  - for the empty index set it is a point of rank 0.

  Locator: Flags/Product.lean.
- **2.1** (§2(a)). Definitions:
  - maps contracting gaps by a factor c ≥ 0;
  - maps graded of ratio c;
  - graded embeddings of ratio c;
  - length-preserving isomorphisms, whose group laws are clause (4) (T1);
  - the induced map f_* : 𝔉(L) → 𝔉(M), x ↦ f∘x if that is a filtration, else const_0.

  Locator: Flags/Maps.lean.
- **2.2** (§2(b)), for f contracting gaps by c, clauses (1)–(8): identity, composition,
  weakening, monotonicity, the c-Lipschitz bound, the bounds len(f U) ≤ c·len U and
  total M ≤ c·total L, and tails. Locator: Flags/Push.lean.
- **2.3** (§2(c)), clauses (1)–(16) on f_*:
  - (1)–(8): cuts and equivariance, including f_* clip = clip f_* (8) and the dilations (7) for
    every real s;
  - (9)–(13): the bounds on gap, d₁, I, d² and ‖·‖², each by the factor c;
  - (14): √c-Lipschitz;
  - (15)–(16): functoriality.

  Locator: Flags/Push.lean.
- **2.4** (§2(d)). Along a countably generated filter, if gap(f_j U, f_j V) → c·gap(U, V) for all
  U, V, then gaps, I and d² of the induced maps converge to c times their values. Locator:
  Flags/Asymptotic.lean.
- **2.5** (§2(e)).
  - (1) is A1 for Hadamard spaces.
  - (2) If d(f_* x, f_* y)² = c·d(x, y)², then f_* p_t(x, y) = p_t(f_* x, f_* y) for t ∈ [0, 1].
  - (3) f_*(x ∗ y) = f_* x ∗ f_* y.

  Locator: Flags/Push.lean.
- **2.6** (§2(f)), for f graded of ratio c, clauses (1)–(10):
  - f ⊥ = ⊥, the total, contraction and composition;
  - μ_(f_* x) = c·μ_x, m(f_* x) = c·m(x) and ‖f_* x‖² = c·‖x‖²;
  - c·⟨x, y⟩ ≤ ⟨f_* x, f_* y⟩;
  - the displacement law scales by c when d² does.

  Locator: Flags/Push.lean.
- **2.7** (§2(g)), for f a graded embedding of ratio c, clauses (1)–(13):
  - gap, rd, I, ν, d², ⟨·,·⟩ scale exactly by c;
  - f preserves ⊔, and is injective for c > 0;
  - f_* preserves geodesic points, ∗, ⊓ and ⊔;
  - f_* is an isometry at c = 1.

  Locator: Flags/Push.lean, Flags/Restrict.lean.
- **2.8** (§2(h)). Length-preserving isomorphisms are graded embeddings of ratio 1, and e_* is an
  isometry onto with inverse (e⁻¹)_*. The rest is cited (C5). Locator: Flags/Push.lean.
- **3.1** (§3(a)).
  - (1) For a maximal flat set S, Λ(S) = {U : 1_U ∈ S} is a complete sublattice (C3, R1).
  - (2)–(3) The indicator test: for a joint score law of S at scale c, U ≤ V implies seen U ⊆ seen V
    almost surely, with the converse for c ≠ 0.
  - (4)–(6) The cut formula (cited, C5).

  Locator: Flags/CutAdd.lean.
- **3.2** (§3(b)). supp(D), for a complete sublattice D (or any subset where filed):
  - (1)–(8) monotonicity in D, indicators, 0, shifts, constants, dilations, ⊓, ⊔;
  - (9) closed (cited);
  - (10)–(11) ∗ and geodesic points;
  - (12)–(13) are the same facts for 𝔉(L) itself, which C2 makes identical to (2) and (9).

  Locator: Flags/Lives.lean.
- **3.3** (§3(c)). Restriction and extension along a complete sublattice (cited, C5), and (5): a
  length-preserving isomorphism matching two complete sublattices restricts to one between them.
  Locator: Flags/Restrict.lean.
- **3.4** (§3(d)). proj_D onto supp(D):
  - (1) geodesically convex;
  - (2)–(4) nearest point, Pythagoras, 1-Lipschitz, fixed points (cited);
  - (5) monotone: x ≤ y implies proj_D x ≤ proj_D y;
  - (6) ⟨x, y⟩ ≤ ⟨proj_D x, y⟩ for y ∈ supp(D) (cited).

  Locator: Flags/LivesProj.lean.
- **3.5** (§3(e)). For P = ∏_w L_i (1.5):
  - (1)–(2) coordinate maps contract gaps by 1/w_i, and filtrations of P are families of
    filtrations;
  - (3) the coordinate maps π_i and assembly J are inverse order isomorphisms
    𝔉(P) ≅ ∏ 𝔉(L_i);
  - (4) π_i commutes with the operations;
  - (5) m, I(·,·,0), I, ν, d², ‖·‖² and M are the weighted sums of their coordinates;
  - (6) geodesic points and ∗ are coordinatewise;
  - (7) the maps are continuous.

  Locator: Flags/ProductFlag.lean.
- **4.1** (§4(a)), clauses (1)–(7), for a joint score law μ of S at scale c:
  - the order and equality of x, y ∈ S read off ω(x) ≤ ω(y) almost surely (for c ≠ 0);
  - anchors bound scores;
  - ω(1_(x_t)) = [t ≤ ω(x)] almost surely;
  - integrability of continuous functions of capped scores.

  Locator: Flags/ScoreOrder.lean.
- **4.2** (§4(b)). The rescoring R_f(x), with cut ⨅{x_s : f(s) < t}, for nondecreasing f and
  capped x:
  - (1) cuts;
  - (2) supports;
  - (3) monotone;
  - (4) stays in a maximal flat set (C3, R1);
  - (5) the cut-to-score implication;
  - (6) ω(R_f x) = f(ω(x)) almost surely, for continuous f.

  Locator: Flags/Rescore.lean.
- **4.3** (§4(c)).
  - (1) d(x, clip(x, a, b))² = ∫ (max(min(t, b), a) − t)² dμ_x (cited, C5).
  - (2) If μ_x = N(0, v) and a > 0, then d(x, clip(x, −a, a))² ≤ 10⁶·v⁴/a⁶.
  - (3) The same for μ_x = c·N(0, v), with the factor c.
  - Locator: Flags/GaussianClip.lean (`gaussian_clip`, `gaussian_clip_weighted`).

General targets beside the filed ones (principle 3). Each stays beside its filed form, which is
kept as filed.

- **G1** (C1–C2). Every statement holds for 𝔉(L) of every continuous rank lattice L, with no
  presentation, class or universe.
- **G2** (2.1, 2.2). f contracts gaps by c ≥ 0 exactly when f is monotone, f(⊥) = ⊥, f(⊤) = ⊤, and
  val′(f U) − val′(f V) ≤ c·(val U − val V) for V ≤ U. This is the controlled class of CRLF II
  §8.2(e) with C = c. The route is the filed (b)(4) one way and CRLF II §8.2(e)'s route the other.
  Graded maps of ratio 1 are the val-preserving maps of CRLF III §6.1.
- **G3** (3.1, 4.1, 4.2). Score clauses without maximal flats.
  - (a) With the definition of C3, the filed clauses §3(a)(2)–(3), §4(a)(1)–(7) and §4(b)(5)–(6)
    hold for every S ⊆ 𝔉(L) and every joint score law of S. The scale is c ≠ 0 where the filing
    asks it, and S need not be maximal or flat.
  - (b) Unconditional pair-law forms:
    - x ≤ y exactly when ν_(x,y){s > t} = 0, and x = y exactly when ν_(x,y) is carried by the
      diagonal;
    - const_a ≤ x ≤ const_b exactly when μ_x is carried by [a, b];
    - ν_(x, 1_(x_t)) is carried by {(s, 1) : s ≥ t} ∪ {(s, 0) : s < t}.
  - (c) For S = supp(D), with D a closed sublattice containing ⊥ and ⊤:
    - Λ(S) = D, by 3.2(2);
    - rescoring keeps S, by 4.2(2);
    - these replace the maximal-flat clauses 3.1(1) and 4.2(4) when R1 is not resolved.
- **G4** (4.2). For capped x and every nondecreasing φ, without a growth condition, CRLF I §3.3's
  φ∘x is a filtration with ν_(x, φ∘x) = (id, φ)_* μ_x. This is the "φ(score)" form for every
  monotone φ.
  - R_f = f∘x for continuous nondecreasing f.
  - Check: they differ for the left-continuous step f = 1_((0,∞)) at x = const_0. There R_f x is
    const_1, while f∘x = const_0 = f(0).
- **G5** (4.3). For every flag x and real k ≥ 0, d(x, clip(x, −a, a))² ≤ κ(2, k)·a^(−k)·∫ abs(s)^(2+k) dμ_x
  in [0, ∞]. With k = 6 and μ_x = c·N(0, v) the right side is c·κ(2, 6)·105·v⁴/a⁶, which is at most
  1.17·c·v⁴/a⁶ and so at most c·105·v⁴/a⁶, far below the filed 10⁶. The filed 10⁶ forms stay as
  filed.
- **G6** (2.5). A1 as filed: any pseudometric source, a CAT(0) pseudometric target and any real c.

## Suppliers

Merge order (`merge-order/ORDER.txt`): this roadmap is not yet ordered. It goes after every
supplier below and before its consumers. No supplier cites it, so there is no cycle.

- **ContinuousRankLatticesAndFiltrations** (CRLF, #6941, order 6):
  - §1.1, §1.3(b), (d), (e);
  - §§3.1–3.4: filtrations, constants, one-step filtrations, shifts, reparametrisation and
    controlled images;
  - §§4.2–4.4: pair law, moments, reparametrised laws;
  - §§5.1–5.3: I, d, the levelwise L¹ bound;
  - §§6.1–6.3: levelwise limits and closed conditions;
  - §§7.1–7.2: convolution;
  - §8.1(c)–(d): d(1_S, 1_T)² = rd(S, T), and comparable flags with equal means are equal.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, order 7):
  - Conventions;
  - §§1.1, 2.1(b), (e), (f), 2.2(a), (h), (i), 2.3, 3.1, 3.2;
  - §4.1, §4.2(a)–(b);
  - §§5.1, 5.3(a)–(c);
  - §6.1(d).
- **LatticeSystemsWithRealScalingAndPlaces** (#7030, order 8): §§1.5, 2.4, the levelwise ⊓ and ⊔ of
  L² filtrations.
- **ContinuousRankLatticesAndFiltrationsPartIV** (#7652, order 9):
  - §§1.1–1.2, tails;
  - §2.3, the sorting inequality of exponent 2 and its (c);
  - §3.1, dominated convergence, as a comparison for 2.4;
  - §§4.2–4.3, the meet-of-joins formula and the two inclusions.
- **ContinuousRankLatticesAndFiltrationsPartII** (#7002, order 572):
  - §1.1, geodesic points: (c) and (d);
  - §2.1(a);
  - §§4.1–4.4, cone structures, ⊞, the projection inequality 4.3(a), and flat sets;
  - §6.1, products and rescaled spaces;
  - §7.2, the cone theorem;
  - §8.1(a), functional calculus;
  - §8.2(a)–(c), (e), maps of lattices.
- **CATZeroSpaces** (main): §§2.1 (host of A1), 3.1, 3.3.
- **StandardDistributions** (main): §§1.10, 7.7. It hosts A2 after §1.13, which is
  ExtractionOfGaussianFlags' addition (board design, order 627), else after §7.7 (C6).
- **StochasticOrders** (main): §4.1 (the increasing convex order through stop-loss transforms) and
  §4.4 (equality, `eq_of_convexOrderLE_of_integral_eq`). These give 2.6(10) after normalising the
  masses.
- **SlopeLawsAndMaximisers** (board design #47119, not ordered): §2(b) and (e), determination of a
  finite law with finite first moment by its stop-loss transform (2.6).
  - If it is not ordered before this roadmap, the design writes the three-line secant route in
    2.6's route and cites §2(b) as a comparison. The route reads the closed tails off the left
    secants of the stop-loss transform, then applies `MeasureTheory.Measure.ext_of_Ici`.
- **InternalWeakCurves** (board design): A1(ii), comparison only (C7).
- **Mathlib** (each declaration checked at the pin; report):
  - `CompleteSublattice` (its partial order and ⊤ only), `Sublattice`, `IsSublattice`,
    `completeLatticeOfInf`, `Pi.instCompleteLattice`, `Set.Icc.completeLattice`,
    `Set.Iic.instCompleteLattice`;
  - `tendsto_finsetSup_iSup`, `tendsto_finsetInf_iInf`, `map_mem_closure₂`,
    `IsClosed.completeSpace_coe`, `hasSum_geometric_two'`;
  - `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`,
    `MeasureTheory.Measure.ext_of_Ici`, `MeasureTheory.Measure.smul_finite`,
    `MeasureTheory.integral_smul_measure`;
  - `Set.projIcc`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.mgf_fun_id_gaussianReal`,
    `ProbabilityTheory.integrable_exp_mul_gaussianReal`, `Real.pow_div_factorial_le_exp`,
    `Real.one_sub_inv_le_log_of_pos`, `Real.geom_mean_le_arith_mean2_weighted`.
- **Tau Ceti**:
  - `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`,
    `IsGeodesicSegment.dist_source_apply`, `IsGeodesicSegment.dist_apply_target`;
  - `TauCeti.sq_sub_max_min_le_pow_four_div`,
    `MeasureTheory.Integrable.integral_sq_sub_max_min_le`;
  - `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`.
- **Additions requested:** A1 (CATZeroSpaces) and A2 (StandardDistributions), as in C6. Nothing is
  requested of CRLF.
- **Named but not suppliers.** These appear in prose only:
  - ArithmeticSystemsOnShiftedLattices, which exists nowhere (C1);
  - EllipticCurveTorsorPointsPartV §20 (C2);
  - TensorizationAndEdgeCollisions' Conventions. Their addition, chord = (1 − u)·x ∔ u·y, is CRLF
    II §4.2(c).

## Consumers

They cite the filed numbers, which C4 keeps. Each consumer's design translates the filed
"presentation X" through C1.

- **GaussianFamiliesOfFlagsPartIII** (#46259): §§1(b)(6), 2(a), (c), (f), (g), (h), 3(c)(5), A1, and
  the maximal flats and score laws of C3. The unfiled parts on finite-step flags (§§1(c), 2(a)–(c),
  3(a)–(b), 4(a)) and on block decompositions (§§1(b)(4), 1(c)–(e), 2(a), (c), (f), (g), 3(b), (e))
  are consumers too, as filed §5 says.
- **SwitchActivationAndDetection** I–VI:
  - Part I's (T-a): §§1(e), 2(a)–(c), (f)(3), 3(b), (e);
  - Parts II–III: §§1(b)–(c), 2, 3(a)(3), (c), (e), 4(c);
  - Part IV: §§2(c)(6), 4(c)(3);
  - Part V: §§2(a), 2(c)(8);
  - Part VI: §4(c)(2)–(3).
- **TensorizationAndEdgeCollisions** I ((T-a): (F), §3(b)) and II ((G3): §4(c)(1)).
- **PreparationAtComplexPlaces** I ((C4): §§2(h), 4(c)(3)) and III.
- **AnalyticRankFromPrimeSums** (C2 of its brief): §§2(c)(8), 4(c)(3).
- Further on, through these: TateShafarevichFinitenessPartII and RankAndOrderOfVanishing (the
  filing's "why").

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, December 19, 2026 edition, at openai/math commit 25d68c0 (Apache-2.0).
  - Read through the sources service as author-page; certified.
  - Machine-written and unrefereed; compared, never used in a route.
  - Printed pages equal page positions. Locators, checked:
    - Definition 3.1 and the paragraph after Example 3.2 (p. 43);
    - Definition 3.3 (pp. 43–44);
    - Definition 3.5 and Proposition 3.7 (p. 44);
    - Definition 3.20 (p. 49), where the gates act "by length-preserving lattice automorphisms";
    - Lemma 4.9(a) (pp. 55–56);
    - the Gaussian clipping estimate, used without a number in §20.4 (pp. 513, 515) and §23.1
      (p. 532).
  - The filing's "l." numbers are TeX lines and are not cited.
- **OAI26lib.** The collection's Lean library, folder lean/OAI/NumberTheory at the same commit,
  author-page and certified. All 16 restated `ShaFiniteness/Flags/*` files, `Flags/Basic`,
  `Flags/Canonical` and `HeckeWeil/AR/{Flags, Scores, Panel}` were read through the service.
  Filed `File.lean:L` locators were spot-checked (report). It is cited by file and declaration
  name.
- **No other work.** The CRLF family cites its own sources, and this roadmap cites CRLF by section.
  Nothing is missing, and `needs-references.toml` is not written.

## Risks

- **R1. The score foundation (C3).**
  - Without ASSL nobody owns the facts on maximal flat sets, and nobody owns the existence of joint
    score laws for flat families. The latter is a representation of a closed distributive sublattice
    of a continuous rank lattice by a measure algebra: a positive valuation extends to the generated
    Boolean algebra, and Carathéodory finishes.
  - Part I needs only the maximal-flat facts, and only for 3.1(1) and 4.2(4). G3(c) gives both
    clauses for S = supp(D).
  - Part III (#46259) uses "a maximal flat containing the apartment" and the joint score laws (its
    §2(g)). Its triage must find or assign an owner, and should be told this brief's choice. A later
    part of this family, or a general roadmap, could own the representation theorem with a classical
    source (Birkhoff, *Lattice Theory*, Ch. X; Pettis 1951). No text is requested now.
- **R2. Suppliers that are not merged.**
  - CRLF I–IV and LatticeSystemsWithRealScalingAndPlaces are open pull requests, and their ids may
    still move. CRLF II is ordered late (572).
  - SlopeLawsAndMaximisers, InternalWeakCurves and ExtractionOfGaussianFlags are board designs.
  - The design cites the ids above as they stand at those heads and keeps fallbacks for the board
    designs (C6, C7, Suppliers).
- **R3. Additions to merged roadmaps.** CATZeroSpaces or StandardDistributions may decline A1 or A2.
  The fallbacks are in C6. ExtractionOfGaussianFlags' §1.13 may land after this roadmap, so A2's
  host must be re-checked at design time.
- **R4. Consumers on the old carrier.** Consumer briefs speak of presentations X, of "the closed
  instance of (F)" and of ASSL. The README's dictionary (C1) and filed→id rule (C4) are what they
  translate through. Renumbering any filed clause breaks them.
- **R5. Statability.** The 𝔉(L) statements need the CRLF definitions restated in `Suggested.lean`
  with identical bodies. The metric on 𝔉(L) is a hypothesis-tied instance, as in CRLF.
  - Maps between lattices of different types are plain functions with Prop predicates.
  - No class or `Nonempty` choice is needed (C2), so there is no sorry'd data.
  - The joint score law of C3 is a Prop on a measure on S → ℝ.
- **R6. Source quality.** The collection is machine-written. The filed routes were checked line by
  line where this brief relies on them, and none was wrong (report). Two filed routes go through
  ASSL facts and are replaced by C5 citations: §3(a)(4)–(6) and §4(c)(1).
