Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartII
Base: ResolutionInPositiveCharacteristic
Owner: none

## Scope

This Part II continues ResolutionInPositiveCharacteristic (Part I). Part I states the graded affine statement GAR_k as a named input (its §4.2) and reduces log resolution (R)_k to it. Its Scope names this Part II as the home of the route of GAR_k in positive characteristic.

This part proves an implication. For every perfect field k of prime characteristic p:

  SR_k ∧ RC_k ⇒ GAR_k.

- SR_k is simultaneous refinement (filed §4).
- RC_k is "a valuation family with a finite cover gives a resolving centre" (filed §9).
- Both are named statements, defined here and never asserted.

The route follows the Lean development of the openai/math repository (OAI26lib), read as text:
1. one real weight for an ℕ^J-grading;
2. a marked algebra, whose centred valuations take values in the infinitesimals of an ultrapower 𝕍 of ℝ and are tilted by the weight;
3. by SR_k, a valuation family with finitely many adapted Cartier frames;
4. residual values as differences of maxima of finite lists;
5. by RC_k, a resolving centre.

No section bounds the dimension, uses scheme theory, or inducts on the dimension.

The roadmap owns the vocabulary that the later parts of the family share:
- log valuations with values in an ordered abelian group, and 𝕍;
- weights of multigradings;
- marked algebras, centred valuations, depth and tilts;
- Cartier frames, orthogonality and adapted pairs;
- tropical bound pairs and common-maximum formulas;
- valuation families and finite covers;
- formal motions, shifts, contraction at a cost, algebraic motions and cutoffs;
- extension data and refinement;
- words, weighted values and orbit families;
- lists with shared maxima and ideal values.

Abbreviations:
- LFR-II = LocalFieldsRamificationPartII; LU = LocalUniformization;
- SQE = SaturationAndQuantifierElimination; DDR = DerivedDeRhamCohomology;
- DVF = DefectOfValuedFields; JSA = JetSchemesAndArcSpaces;
- PDERC = PadicDifferentialEquationsAndRigidCohomology; CAEC = ClassicalAdicEtaleCohomology;
- EDS = EnhancedDerivedSheaves;
- Part I = ResolutionInPositiveCharacteristic; Parts III–VII = ResolutionInPositiveCharacteristicPartIII, …, ResolutionInPositiveCharacteristicPartVII (filed targets, not yet triaged).

The ids RG1–RG10 are this file's. Filed §§1–10 map to them one to one, and filed §11 becomes a README paragraph. Status words keep their filed meaning: T1 is a complete route, T2 an exact statement with an outlined route, and "T1 given X" a complete route from the named statements X.

The four additions written into the filing's Needs (A-LFR, A-SQE, A-DDR, A-DVF) are general statements for suppliers. G9 says where they go.

### Decisions

- **G1. Not a merge.** Real overlap of objects exists only inside the family, and there it is resolved by ownership.
  - **Part III** (TARGET-ResolutionInPositiveCharacteristicPartIII, board issue #40707) proves SR_k (its §18) from its own named input (its §12, Abhyankar equality from the coarsening). It restates this part's vocabulary in "the source's form": its §1 log valuations, §3 common-maximum formulas, §5 p-bases and Cartier frames, §7 formal motions, §8 words and orbits.
    - The parts are a filed chain with named-input interfaces. Merging II and III would give one roadmap of about 29 sections with four large additions and a second named input.
    - The overlap is removed instead by G6: the vocabulary is owned here, and Part III's triage imports it.
  - **Part V** (#40705) proves RC_k. It consumes §§1(a), 2, 3 and 8 and A-DDR, and adds different theory: presentations and Cox frames, subdivision along rays, ample presentations, regularity at blow-up points.
  - **Parts IV, VI and VII** (#40713, #40830, #40831) cite only this part's additions and Part III.
  - **Other open board items.** ValuationsOfOrderedFields (#41518) and NonstandardExtensionsAndTransfer (#41519) treat natural valuations, convex subrings, countable saturation of ordered fields, ultrapowers and Łoś's theorem.
    - Neither states the embedding of countable ordered groups into a saturated group, which is the only point where they touch this part (A-SQE, RG2(ii′)).
    - They are possible comparisons for the design, not merges.
  - DESIGN-DivisorClassesOnSurfacesOverFiniteFields consumes Part I's statements, not this theory. No other open target or design concerns weights, valuation families, p-bases of rings or formal motions.
- **G2. Not a duplicate.** No roadmap on main or at an open pull-request head states any of the following (the Report lists the searches):
  - GAR_k's route;
  - weights of multigradings, marked algebras or centred valuations;
  - Cartier frames in this sense;
  - tropical bound pairs, valuation families or ideal values;
  - formal motions;
  - p-bases of rings.

  Nearby statements are different theorems:
  - LFR-II §5.3: Abhyankar's inequality and independence of values. It has no graded ring of a valuation and no Gauss valuations in several variables.
  - LU §§0.1, 1.2: domination, and monomial valuations of a regular local ring.
  - DDR §0.23: p-bases of fields only.
  - DVF §§0.3, 2.5: valuation bases and inseparable defect.
  - PDERC §RD.0.48: valuation p-bases in height one.
  - JSA §0.2: Hasse–Schmidt derivations.
  - Tau Ceti `AddMonoidAlgebra.gaussNorm`: real-valued.
  - Tau Ceti `closedDiscGaussValuation`: one variable.
- **G3. A Part II of Part I.** Part I keeps GAR_k as a named input and names this part as its home. Everything here builds on Part I's vocabulary, which this part does not re-plan:
  - subspaces of a function field;
  - smoothness off a subspace;
  - "resolves";
  - blow-up points;
  - ℕ^J-gradings and finite homogeneous spans;
  - "regular iff formally smooth over a perfect field".
- **G4. Part I's section numbers.** The filing cites "Part I §§5, 6, 7" in the numbering of Part I's filing. In Part I's package (board pull request #41400, head 6db56a8, in review) they are:
  - filed §5(c) → §3.3 (smoothness off a subspace, resolving, blow-up points);
  - filed §5(e) → §4.1 (gradings and finite homogeneous spans);
  - filed §5(f) → the regularity statement of §3.3;
  - filed §6 → §4.2 (GAR_k);
  - filed §7 → Layer 5 (resolving markings, which consume GAR_k).

  The design re-checks this map against Part I's head when it starts.
- **G5. Direction and the named statements.** The merge order is Part I < Part II < Parts III and V < Parts IV, VI and VII. Part II cites none of Parts III–VII.
  - SR_k (RG4) and RC_k (RG9) are named Prop-valued statements; RG7 and RG10 are "given" them.
  - The filed §6 holds seven statements whose routes the filing places in Part III:
    - (a) a shift exists and is algebraic;
    - (c) shifts contract;
    - (e) orbit families exist;
    - (f) contracting shifts give orthogonal frames;
    - the first sentence of (g): agreement on independent symbols;
    - (h) frames carried back along orbits;
    - (i) tropical bounds for orbits.

    Each gets exactly one owner. Default:
    - each is a named statement here, at the generality of the Lean (Part III's §§7(i), 7(ii), 8(i)–(iii), 7(iii) with 6(iii), 10(ii), 16, 8(iv));
    - RG7 and RG10 are given them as well;
    - Part III proves them under this part's ids.

    Alternative: where the prerequisites here suffice, the design writes the route here and Part III cites it. The filing has a complete route for (c) and the first sentence of (g), and outlines for (a), (e) and (i). Never both.
  - Filed §§6(b), 6(d) and the second sentence of 6(g) have their routes here (T1/T2 as filed).
- **G6. Shared vocabulary is owned here.** Parts III and V would otherwise restate it.
  - The definitions are stated for a general ordered abelian group Γ where nothing specific to 𝕍 is used: log valuations, ≤ on a subalgebra, tropical bound pairs, orthogonality, contraction at a cost, weighted values, orbits.
  - 𝕍 is fixed only where infinitesimals or saturation enter: centred valuations, RG2(ii), and RG5–RG10.
  - p-bases with Cartier coefficients are DDR §0.23 with A-DDR, not redefined.
  - Orthogonality of a p-basis is A-DVF's valuation p-basis, in the log convention.
  - Formal motions are infinite-order Hasse–Schmidt derivations (JSA §0.2) that preserve A.
  - Part III's triage should import §§1–4 and 6 of this part rather than restate them "in the source's form".
- **G7. The value field is Mathlib's.** The Lean's 𝕍 is the germ ultrapower of ℝ along Mathlib's `hyperfilter ℕ`, which is Mathlib's `Hyperreal` (an ordered field containing ℝ).
  - Its ℵ₁-saturation is SQE §0.4 (Keisler: ultrapowers along non-countably-complete ultrafilters in a countable language).
  - "Infinitesimal" is Mathlib's notion on `Hyperreal`, and the standard-part API in Mathlib/Algebra/Order/Ring/StandardPart.lean is available.
  - Nothing here needs a second ultrapower.
- **G8. Generality.** The general forms below are extra final targets beside the filed ones:
  - (a) Weights: RG1(b′), for gradings by any commutative monoid with an injective additive map to ℝ.
  - (b) Infinitesimal log valuations: RG2(ii′), for any valuation with countable value group, and so for every valuation ring containing k of a field of finite transcendence degree over k. This is also Part III §1's statement, which should then be cited from here.
  - (c) Hypotheses as filed §11(a) records them:
    - RG5(a) and (b) need only a weight and char K = p prime, with no marks, smoothness or perfectness;
    - RG6(d), (e), (i) and the first sentence of (g), and RG8, assume nothing on the characteristic;
    - RG6(b), (c), (f) and (h) need only char K = p prime.
  - (d) RG7, RG9 and RG10 are per field: for each perfect k of prime characteristic, with K and A as in Part I's GAR_k (one universe).
  - Not generalised:
    - perfectness of k, which Part I's RP1 Check shows necessary for (R)_k;
    - finite generation of A, on which the Noetherian arguments of RG5 and RG6(d) rest.
- **G9. The four additions.** Each is written as a new section at the end of the named layer: LFR-II §5.5 (A-LFR), SQE §3.5 (A-SQE), DDR §0.27 (A-DDR), DVF §2.7 (A-DVF).
  - Ids are checked on main: Layer 5 of LFR-II ends at §5.4, Layer 3 of SQE at §3.4, Layer 0 of DDR at §0.26, Layer 2 of DVF at §2.6. Open pull requests #1813 and #7662 change LFR-II but add no Layer 5 id. No open pull request changes SQE, DDR or DVF.
  - The clause letters (a)–(g) are kept, since Parts III–VII cite them.
  - At design they are cited by planned id with their text in the plan's gaps detail; the package writes them.
  - Direction repairs inside the additions:
    - A-LFR (c) cites DVF §8.1, but DVF comes after LFR-II (454 > 452). That clause ("without transcendence defect exactly when trdeg_k gr_v K = trdeg_k K") moves to A-DVF or to this README.
    - A-LFR (b)'s comparison with LU §1.2 (460 > 452) moves to this README. Its CAEC §5.3 comparison (91) may stay.
    - A-DDR's comparison with NashBlowups §§5.1–5.3 (47 > 33) moves to this README, and so does the EDS §E1.6 comparison unless EDS precedes DDR.
  - Clauses already stated become citations. The design checks each clause against:
    - DDR §0.23 (p-bases of fields);
    - NashBlowups §5.2 and EDS §E1.6 (Kunz and its converse);
    - JSA §§0.2, 3.2;
    - DVF §§0.3, 2.5;
    - PDERC §RD.0.48;
    - Tau Ceti `IsRegularLocalRing.of_formallySmooth` and `formallySmooth_of_isRegularLocalRing`, against the regularity clause of A-DDR (g);
    - Tau Ceti `AddMonoidAlgebra.gaussNorm`.
  - A-SQE's embedding clause is a corollary of what SQE already states. SQE §0.2 (universality: a κ-saturated structure receives an elementary embedding of every elementarily equivalent structure of cardinality at most κ) applies to the divisible hull, because the theory of nontrivial divisible ordered abelian groups is complete (§3.2). So the clause holds for ordered abelian groups of cardinality at most ℵ₁, and its extension clause is §0.2's extension of partial elementary maps.
  - What A-SQE adds is the cut clause and the infinitesimal clause; the latter uses countability. The design states A-SQE as that corollary, citing §§0.2 and 3.2, rather than re-proving it.
- **G10. Filed §10 is not restated.** Its theorem is Part I's GAR_k, in the same words. RG10 is the implication SR_k ∧ RC_k (∧ the named §6 statements of G5) ⇒ GAR_k, citing Part I §4.2 for the definition. Filed §11 (where the characteristic and perfectness enter) is a README paragraph.
- **G11. Automatic hypotheses.** For a finitely generated k-subalgebra A ⊆ K with fraction field K:
  - K is essentially of finite type over k (a localisation of A) and has finite transcendence degree;
  - char K = char k.

  The statements of RG4, RG7 and RG9 keep the filed hypotheses, and the README records this.
- **G12. A note for Part I's maintainers, not an edit.** Part I's "Downstream consumers" says that with Part II its Layers 7–9 hold "without hypothesis". This part proves GAR_k only given SR_k and RC_k (and, by default, the §6 statements of G5). The chain is unconditional only with Parts III and V and the inputs of Parts IV, VI and VII. The Report records this for Part I's review.

| Filed | Here |
|---|---|
| §1 | RG1 (with RG1(b′), G8(a)) |
| §2 | RG2 (with RG2(ii′), G8(b)) |
| §3 | RG3 |
| §4 | RG4 (SR_k, named) |
| §5 | RG5 |
| §6 | RG6 (seven parts named by default, G5) |
| §7 | RG7 |
| §8 | RG8 |
| §9 | RG9 (RC_k, named) |
| §10 | RG10 (citing Part I §4.2, G10) |
| §11 | README paragraph |

Not in this roadmap:
- the routes of SR_k (Part III) and RC_k (Part V);
- by default, the routes of the seven §6 statements of G5 (Part III);
- Part I's reduction GAR_k ⇒ (R)_k;
- characteristic zero;
- dimension-bounded resolution in the literature.

## Final targets

Conventions throughout:
- k is a field, K a field over k, and algebras are k-subalgebras of K. k, K, the algebras and the index sets lie in one universe.
- A log valuation of a ring R with values in an ordered abelian group Γ is v : R → Γ ∪ {⊥} with v(0) = ⊥, v(1) = 0, v(xy) = v(x) + v(y) and v(x + y) ≤ max(v(x), v(y)). This is minus an additive valuation; in Mathlib it is a `Valuation R (WithZero (Multiplicative Γ))`.
- 𝕍 is Mathlib's `Hyperreal`. a ∈ 𝕍 is infinitesimal when |a| < b for all real b > 0.
- n = trdeg(K/k). Part I's vocabulary is cited by its package ids (G4).

Locators are paths in the openai/math repository at commit 25d68c0 with declaration names (source OAI26lib). They use these short names:
- G = lean/OAI/AlgebraicGeometry/Resolution/Graded;
- S = lean/OAI/AlgebraicGeometry/Resolution/Simultaneous;
- LV = lean/OAI/RingTheory/LogValuation;
- FR = lean/OAI/RingTheory/Frobenius;
- VF = lean/OAI/RingTheory/ValueField.

**RG1. Weights of multigradings** (filed §1).
- (a) Definition: a weight of A ⊆ K (filed §1(a)). It consists of:
  - a log valuation W of K with values in 𝕍, trivial on k and real on K^×;
  - a multiplicative leading-part map lead : K → K, fixing k;
  - k-linear components f ↦ f_d (d ∈ 𝕍) with the filed rules.

  On A, the components lie in A, are idempotent and orthogonal, and sum to f. f is homogeneous when lead f = f.
- (b) Statement (T2). Let J be finite, A ⊆ K with fraction field K, and (P_d) an ℕ^J-grading of A (Part I §4.1). Then some weight W of A has, as its homogeneous elements of A, exactly the elements of the P_d.
- (b′) General form (T2; G8(a)). The same holds for a grading of A by any commutative monoid M that has an injective additive map χ : M → ℝ. Such a χ exists exactly when M is cancellative, torsion-free (n·a = n·b ⇒ a = b) and of cardinality at most that of ℝ. In particular this covers ℕ^J and ℤ^J for J finite, and their finitely supported forms for any J of cardinality at most that of ℝ.
  - Route: embed A into Hahn series over K with exponents in 𝕍, the largest exponent leading, by f ↦ Σ_d f_d t^{χ(d)}. Extend to K = Frac A. Read W, lead and the components off the leading term and the coefficients.
- (c) Statement (T2). For A finitely generated, a weight W and a finite set m of nonzero homogeneous elements, some finite set G ⊇ m ∪ {1} of nonzero homogeneous elements generates A as a k-algebra.

Locators: G/Weight/Basic.lean (`Weight`, `Weight.Homogeneous`), G/Weight/HahnEmbedding.lean (`Weight.exists_of_multigrading`, `Weight.exists_homogeneous_generators`), VF/Ultrapower.lean (`UltrapowerSpec`).

Check: for J empty the grading is trivial, and W = 0 on K^× with lead = id is the weight.

**RG2. Marked algebras, centred valuations, tilts** (filed §2).
- Definitions (T1):
  - A marked algebra (A, W, G, M) is a finitely generated A with fraction field K, a weight W, a finite generating set G ∋ 1 of nonzero homogeneous elements, and nonempty marks M ⊆ G, with A smooth off the boundary A·span(M) (Part I §3.3).
  - It has a resolving centre when A·span(S) ≠ 0 resolves the boundary over A for a finite set S of homogeneous elements of A.
  - A centred valuation x is a 𝕍-valued log valuation of K with infinitesimal values and x ≤ 0 on A. Its depth is −max_{f∈M} x(f). Its tilt is tilt_x(f) = W(f) + x(lead f).
  - The parameters are depth and the constants W(f).
- Statements:
  - (i) (T1) 0 is centred, of depth 0.
  - (ii) (T1 with A-LFR and A-SQE) If K is essentially of finite type over k, every local k-subalgebra R ⊇ A of K is dominated by a centred x: x ≤ 0 on R, and f ∈ R with x(f) = 0 is a unit of R.
  - (ii′) General form (T1 with A-SQE; G8(b)):
    - every Krull valuation of a field K with countable value group is −x for a log valuation x of K with values in the infinitesimals of 𝕍, with the same valuation ring;
    - for K/k of finite transcendence degree, the value group of every valuation ring O ⊇ k of K is countable (rational rank ≤ trdeg(K/k), LFR-II §5.3);
    - so O = {x ≤ 0} for such an x, trivial on k.
  - (iii) (T2) tilt_x is a log valuation of K, trivial on k, with tilt_x ≤ W on A. W(f) < W(g) implies W(f) < tilt_x(g).
  - (iv) (T1 with A-LFR (b)) A log valuation trivial on k that is ≤ W on G is ≤ W on A.

Locators: G/MarkedAlgebra/Basic.lean (`MarkedAlgebra`, `boundary`, `HasResolvingCenter`, `CenteredValuation`, `depth`, `exists_depth_eq_zero`, `exists_dominating`, `parameters`), LV/Center.lean (`LogValuation.exists_dominating`, which needs only finite transcendence degree), VF/Embedding.lean (`realizes_countable_cut`, `exists_embedding_extending`, `exists_embedding`, `exists_infinitesimal_embedding`), G/MarkedAlgebra/Tilt.lean (`tilt`, `le_weight`).

Check: for A = k[t] ⊆ k(t) with the standard grading and M = {t}, the boundary is (t), and x(f) = −ε·ord_t(f) for a positive infinitesimal ε is centred of depth ε.

**RG3. Cartier frames, orthogonality, tropical bounds, valuation families** (filed §3; definitions, T1). Let p be prime with char K = p.
- (a) p-monomials, p-bases of K and Cartier coefficients are DDR §0.23 with A-DDR. Cartier coefficients are additive, with C_e(a^p f) = a·C_e(f).
- (b) A Cartier frame of A is a p-basis x_1, …, x_n of K in A together with a nonzero d ∈ A such that d·C_e(f) ∈ A for all f ∈ A and all e.
- (c) Orthogonality and adapted pairs:
  - the frame is orthogonal for a log valuation g when its p-monomials are a valuation basis of K over K^p (A-DVF, log convention);
  - (m, g) is adapted to it when it is orthogonal for g and m(d) = g(d).
- (d) Tropical bound pairs on Y ⊆ X:
  - the generators are parameters P and entry pairs (m_i, g_i) of functions X → 𝕍;
  - the relation is the least one containing (0, 0), (q, q) for q ∈ P and the (m_i, g_i), and closed under sums, maxima, nonnegative rational multiples, (f, f) ↦ (−f, −f), and weakening on Y.
  - f has a common-maximum formula when (f, f) is a tropical bound pair.
  - The substitution statement of filed §3(d) is T1. Define the relation for functions into any linearly ordered ℚ-vector space in place of 𝕍 (G6).
- (e) A valuation family over a marked algebra assigns to each centred x a log valuation g(x) of K, trivial on k, such that:
  - tilt_x ≤ g(x) ≤ W on A;
  - g(x) = W on A when depth(x) = 0;
  - g(x)(f) − W(f) ≤ −depth(x) for f ∈ M.

  The residual value is r_x(f) = g(x)(f) − W(f).
- (f) A finite cover of a valuation family has two parts:
  - common-maximum formulas for x ↦ g(x)(f), f ∈ A, in the parameters of RG2 and the entries (tilt_x(h), g(x)(h));
  - a finite set of Cartier frames containing, for each x, one adapted to (tilt_x, g(x)).

Locators: FR/PBasis.lean (`IsPIndependent`, `IsPSpanning`, `IsPBasis`, `IsPBasis.coeff`), S/CartierFrame/Basic.lean (`CartierFrame`, `CartierFrame.Orthogonal`, `CartierFrame.IsAdaptedPair`), S/CartierFrame/Denominators.lean (`CartierFrame.IsDenominator`), LV/OrthogonalPMonomials.lean (`OrthogonalPMonomials`), S/CommonMax.lean (`CommonMax`, `CommonMax.rebase`), G/ValuationFamily/Basic.lean (`ValuationFamily`, `residualValue`, `ValuationFamily.HasFiniteCover`).

**RG4. Simultaneous refinement SR_k** (filed §4; a named statement, not asserted).
- Definitions (T1), as filed §4(a), (b):
  - a formal motion of A is a k-algebra map σ : K → K⟦T⟧ with constant term the identity whose coefficients preserve A, an infinite-order Hasse–Schmidt derivation (JSA §0.2);
  - shifts;
  - contraction of a log valuation at a cost;
  - algebraic motions;
  - cutoffs for (m, c, L);
  - extension data (m, L, (σ_i), c) on A over a set X;
  - a family g refining them.
- **SR_k.** Let k be perfect of prime characteristic p. Let K be a field over k of characteristic p, essentially of finite type, and A ⊆ K finitely generated with fraction field K. Take ι finite, X any set (in the universe of K; see Risks), and extension data on A over X. Then:
  - some family g refines them;
  - some finite set Z of Cartier frames of A contains, for every x ∈ X, a frame adapted to (m(x), g(x)).

Locators: S/FormalMotion/Basic.lean (`taylor`, `IsShift`, `Contracts`), S/FormalMotion/Cutoff.lean (`IsAlgebraic`, `HasCutoff`), LV/Subalgebra.lean (`LeOn`), S/FieldValues.lean, S/Extension.lean (`ExtensionData`, `Refines`, `exists_refinement`). Extension.lean could not be fetched (Risks); the definitions are restated from the filing and from Part III's filing.

**RG5. Homogeneous frames off the boundary** (filed §5). Let p be prime with char K = p, and W a weight of A.
- (a) (T2; G8(c)) A p-independent tuple of homogeneous elements is orthogonal for W. The same holds for P = p^r with P-th powers.
- (b) (T2; G8(c)) Let x be a homogeneous p-basis of K, a ∈ A with a·C_e(f) ∈ A for all f ∈ A and all e, and a ∉ q for an ideal q of A. Then some homogeneous a′ ∈ A ∖ q has the same property.
- Statement (T1 given (a), (b), with A-DDR). Let k be perfect and (A, W, G, M) a marked algebra. There is a finite set S of Cartier frames of A, with homogeneous coordinates and denominators and orthogonal for W, such that every centred x of depth 0 has F ∈ S with tilt_x(d_F) = W(d_F).

Locators: G/Weight/BasisShift.lean (`orthogonalPMonomials_of_homogeneous`, `exists_homogeneous_denominator`), G/MarkedAlgebra/FrameCover.lean (`exists_frame_cover_off_boundary`), S/CartierFrame/Denominators.lean (`isPSpanning_of_adjoin`, `isDenominator_of_isPSpanning`), FR/RegularLocalRing.lean (`isPBasis_of_isPSpanning`, `exists_isPBasis_of_formallySmooth`).

Check: for A = k[t] graded by degree, with marks {t} and k perfect, the frame (t, 1) is orthogonal for W, and its denominator 1 has tilt_x(1) = 0 = W(1).

**RG6. Shifts, graded motions, orbits** (filed §6). Words, deg w, cost_c(w) and weighted values m(σ_w f) + cost_c(w) are as filed. Hypotheses follow G8(c).
- (a) (named by default, G5) For a Cartier frame (x, d) and i ≤ n, with k perfect, some formal motion of A is a shift of x_i by d^{2p}, and it is algebraic.
- (b) (T1 given (a) of RG5 and A-DDR) A shift of a homogeneous p-basis entry x_i by a homogeneous q is graded of degree W(x_i) − W(q).
- (c) (named by default) If a p-basis x is orthogonal for g and g(q) + c ≤ g(x_i), a shift of x_i by q contracts g at c.
- (d) (T2) This is the uniform word bound of filed §6(d), for finitely many graded letters and m ≤ W on A, and its one-letter coefficient form.
- (e) (named by default) This is the existence of orbit families of filed §6(e), with:
  - the maximum attained in bounded degree;
  - m ≤ μ;
  - contraction of μ;
  - minimality among contracted g ≥ m.
- (f) (named by default) If the shifts of a frame by (q_i) contract g at c_i and g(x_i) ≤ g(q_i) + c_i, the frame is orthogonal for g.
- (g) The two sentences have different statuses.
  - First sentence (named by default): m ≤ u on A, u trivial on k, and m = u at elements whose m-symbols are algebraically independent over k, at least trdeg_k gr_u K of them, give m = u.
  - Second sentence (T1 with A-DVF (a) and A-DDR (a)): a tuple orthogonal for m has p-independent, hence algebraically independent, principal symbols.
- (h) (named by default) This is frames carried back along an orbit family, filed §6(h).
- (i) (named by default) This is the tropical bounds for orbit families of filed §6(i).

Locators: S/FormalMotion/Rescaling.lean (`exists_shift_of_denominator`, `exists_shift`, `isAlgebraic_of_cutoff`), G/Weight/BasisShift.lean (`gradedMotion_of_shift`), S/CartierFrame/Contraction.lean (`contracts_shift_of_orthogonalPMonomials`, `logVolumeBound_of_shift`, `shift`), G/Weight/Motion.lean (`word_cutoff`, `GradedMotion.coefficient_cutoff`), S/FormalMotion/Word.lean (`weightedValue`, `cost`, `degree`), S/FormalMotion/Orbit.lean (`IsOrbit`, `orbit`, `IsOrbit.least`), S/FormalMotion/OrbitFamily.lean (`OrbitOn`, `orbitOn_of_cutoff`, `tropicalBounds`), S/FormalMotion/FractionField.lean (`contracts_of_frac`), LV/AbhyankarExtension.lean (`eq_of_independent_symbols_on`), LV/GradedPRank.lean (`OrthogonalPMonomials.independent_principalSymbol`, `OrthogonalPMonomials.algebraicIndependent`), FR/Reindex.lean (`IsPBasis.pow`), S/CartierFrame/OrbitTransfer.lean (`exists_finite_adaptedPairs_of_orbitOn`). S/CartierFrame/Jacobian.lean, the second locator of (f), could not be fetched (Risks).

**RG7. The finite frame cover** (filed §7; T1 given SR_k and the named parts of RG6). Let k be perfect of prime characteristic. Every marked algebra has a valuation family with a finite cover. The filed route has seven steps: alphabet, orbits with the mark gap, rigidity at depth 0, refinement, the valuation-family axioms, formulas, frames.

Locators: G/MarkedAlgebra/Orbit.lean (`exists_finite_frame_cover`).

**RG8. Shared maxima and ideal values** (filed §8; T2; no hypothesis on the characteristic).
- Definitions:
  - a list is a finite nonempty set b of nonzero homogeneous elements of A, with b(x) = max_{f∈b} x(f);
  - shared maxima: max_{f∈b} r_x(f) = b(x) for all x;
  - ideal values: for every f ∈ A, N·r_x(f) = b(x) − b′(x) for some N ≥ 1 and lists b, b′ with shared maxima.
- Statement: a valuation family whose values x ↦ g(x)(f) have common-maximum formulas as in RG3(f) has ideal values.

Locators: G/HomogeneousGenerators.lean (`HomogeneousGenerators`), G/ValuationFamily/Basic.lean (`HasSharedMaximum`, `HasIdealValues`), G/ValuationFamily/IdealValues.lean (`hasIdealValues_of_commonMax`).

Checks:
- The list {1} has a shared maximum, as r_x(1) = 0 = x(1). So f = 1 has ideal values with N = 1 and b = b′ = {1}.
- The marks M form a list with a shared maximum in every valuation family. For f ∈ M, x(f) ≤ r_x(f), since tilt_x ≤ g(x). Also r_x(f) ≤ −depth(x) by RG3(e). Hence max_M r_x = −depth(x) = M(x).

**RG9. Resolving centres RC_k** (filed §9; a named statement, not asserted). Let k be perfect of prime characteristic and K essentially of finite type over k. If some valuation family over a marked algebra (A, W, G, M) has a finite cover, the marked algebra has a resolving centre: A·span(S) ≠ 0 resolves A·span(M) over A (Part I §3.3) for a finite set S of homogeneous elements of A.

Locators: no single declaration. It is the composite of G/ValuationFamily/ScalarPresentation.lean (`exists_anchored_presentation`), G/Center/AmplePresentation.lean (`AmplePresentation.exists_of_anchored`) and G/Center/Resolution.lean (`AmplePresentation.resolves_boundary`). The composite is applied in G/AffineResolution.lean.

**RG10. The headline** (filed §10; T1 given SR_k, RC_k and the named parts of RG6). For every perfect field k of prime characteristic, SR_k and RC_k imply Part I's GAR_k (Part I §4.2), in Part I's universes. Route, as filed:
1. RG1(b) gives the weight.
2. The generators of a and RG1(c) give a marked algebra with boundary a.
3. RG7 gives a covered valuation family.
4. RC_k gives S.
5. RG1(b) makes A·span(S) a finite homogeneous span.

Locators: G/AffineResolution.lean (`affine_resolution`, a closed term in the Lean; nothing here relies on that).

Check: for a = A, the boundary is the unit ideal and I = A resolves it, so GAR_k's conclusion holds trivially there; RG10 adds nothing in that case.

## Suppliers

- **ResolutionInPositiveCharacteristic (Part I)**, board pull request #41400 (package stage, in review): §3.3 (smoothness off a subspace, resolving, blow-up points, regular ⇔ formally smooth), §4.1 (gradings, finite homogeneous spans), §4.2 (GAR_k). It is earlier in the merge order (461).
- **LocalFieldsRamificationPartII** §5.3 (Abhyankar's inequality; `algebraicIndependent_of_valuation_independent`), and A-LFR as §5.5. Merge order 452.
- **LocalUniformization** §0.1 (domination of local subrings by valuation rings; Mathlib `LocalSubring.exists_le_valuationSubring`). Merge order 460.
- **SaturationAndQuantifierElimination** §§0.2, 0.4, 3.2 (universality and homogeneity of saturated structures, Keisler's saturation of ultraproducts, divisible ordered abelian groups), and A-SQE as §3.5. On main.
- **DerivedDeRhamCohomology** §0.23 (p-bases of fields), and A-DDR as §0.27. Merge order 33.
- **DefectOfValuedFields** §§0.3 (valuation bases), 2.5 (inseparable defect), 8.1 (transcendence defect), and A-DVF as §2.7. Merge order 454.
- **JetSchemesAndArcSpaces** §0.2 (Hasse–Schmidt derivations). On main.
- **PadicDifferentialEquationsAndRigidCohomology** §RD.0.48, **ClassicalAdicEtaleCohomology** §5.3, **NashBlowups** §§5.1–5.3 and **EnhancedDerivedSheaves** §E1.6: comparisons inside the additions or in this README (G9). They are not edges for the headlines.
- **Mathlib:**
  - `Hyperreal` and `hyperfilter`;
  - `HahnSeries` (with Mathlib's Hahn embedding file for the ordered-group side);
  - `Valuation`, `ValuationSubring` and `LocalSubring.exists_le_valuationSubring`;
  - `Algebra.trdeg`;
  - `Algebra.FormallySmooth` with `Algebra.FormallySmooth.of_perfectField`;
  - `IsRegularLocalRing`;
  - `PowerSeries`;
  - Noetherian rings and modules;
  - the standard part in Mathlib/Algebra/Order/Ring/StandardPart.lean.
- **Tau Ceti:**
  - `IsRegularLocalRing.of_formallySmooth` and `formallySmooth_of_isRegularLocalRing` (regular ⇔ formally smooth, for A-DDR (g));
  - `AddMonoidAlgebra.gaussNorm` (comparison for A-LFR (b)).

  Neither library has p-bases of rings or Hasse–Schmidt motions.

## Consumers

- **ResolutionInPositiveCharacteristicPartIII** (filed, #40707; untriaged).
  - It proves SR_k (its §18) given its §12, and by default the seven RG6 statements of G5.
  - It cites §§3(d), 4, 6, 7 and the additions, and should import this part's vocabulary (G6).
- **ResolutionInPositiveCharacteristicPartV** (filed, #40705; untriaged). It proves RC_k (its §7) and builds on RG1(a), RG2, RG3, RG8 and A-DDR.
- **Parts IV, VI and VII** (#40713, #40830, #40831). They cite only the additions. Once merged, these are sections of LFR-II, SQE, DDR and DVF, so these parts need no edge to this part except through Part III.
- **Part I and its consumers.** Part I's Layers 7–9 become unconditional only when RG10's inputs are discharged (G12). DivisorClassesOnSurfacesOverFiniteFields, which consumes Part I, uses this part only through Part I.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0, which merges the update of December 19, 2026 (family 386 in history.md).
  - Apache-2.0; the publisher's own repository (author-page); certified.
  - Machine-written and not refereed. It was consulted as text for definitions, statements and proof routes; nothing was built or run.
  - No manuscript of the collection states RG10 or RC_k. 37 of the 39 files the filing cites were read through the sources service.
  - The other two could not be fetched: S/Extension.lean (RG4) and S/CartierFrame/Jacobian.lean (RG6(f)). Their content is restated from the filing and from Part III's filing. They are part of the same work under the same key, so no references request is filed.
  - Locators are folder, file and declaration names, never lines.
- **Tei03** (optional, for A-LFR). Bernard Teissier, *Valuations, deformations, and toric geometry*, arXiv:math/0303200v1, open repository, certified.
  - §2.3 treats the graded algebra of a valuation.
  - Proposition 3.5 (after Spivakovsky–Piltant) gives trdeg_{k_R} gr_ν R = r(ν) + t_{k_R}(ν), a published form of the equality in A-LFR (c).
- **Roadmaps of the tree** cited above. No texts are needed.

No needed text is paywalled or missing, and no references request is filed.

## Risks

- **The theorem is open in the literature.** GAR_k with J empty is the affine case of resolution by one blow-up (Part I G8). This is not known in published work above dimension three in positive characteristic.
  - The only source is an unrefereed, machine-written Lean development, not built here.
  - This part states only "given SR_k and RC_k", so its targets do not depend on that development being correct. Parts III and V carry that risk.
- **Size.** Eleven filed sections and four large additions (A-DDR alone has seven clauses). A-DDR (b)–(e) are a general theory of p-bases of rings, a candidate for its own roadmap if DDR's maintainers prefer.
- **Two unread files** (Sources). The definitions of extension data and refinement, and the log-volume route of RG6(f), rest on the filing and Part III's filing.
- **Coordination with untriaged Parts III and V.** G5 and G6 fix ownership here. If Part III's triage chooses the alternative of G5, the RG6 statuses change; they must not end up stated twice.
- **Part I is in package review** (#41400). Its section ids could move (G4). Its downstream sentence needs the correction of G12.
- **Additions.** The four additions are cited by planned id (LFR-II §5.5, SQE §3.5, DDR §0.27, DVF §2.7). The section check stays unresolved until the suppliers merge them. The design states any clause it needs early as a section of its own.
- **Lean carriers.**
  - 𝕍 as Mathlib `Hyperreal`. Its ℵ₁-saturation is not in Mathlib and comes from SQE §0.4.
  - Log valuations as Mathlib `Valuation K (WithZero (Multiplicative Γ))`, whose order matches the log convention.
  - Hahn series with "the largest exponent leads" need the order dual of 𝕍 as the exponent set.
  - Formal motions as `K →ₐ[k] PowerSeries K` with constant coefficient the identity.
  - SR_k quantifies over sets X. As a Prop it fixes X's universe; the universe of K suffices for RG7 (X = centred valuations).
  - Suggested.lean defines SR_k, RC_k and the named RG6 statements as Props with real bodies, and states RG10 as `SR k → RC k → … → GAR k` with sorry. GAR is imported from Part I's namespace once Part I merges; until then it is restated.
