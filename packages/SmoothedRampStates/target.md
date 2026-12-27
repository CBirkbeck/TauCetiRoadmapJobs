Verdict: design
Name: SmoothedRampStates
Base: none
Owner: none

# Smoothed ramp states, Part I: description budgets and capture, averages over weighted binary trees, rank descent and internal trees, readings and channels compared up to one relabelling of the outputs

## Scope

This is a new roadmap. It is Part I of a six-part family. Parts II–VI are their own board targets
(#46786, #47025, #47430, #47528, #47626). They become `SmoothedRampStatesPartII` … `PartVI` on this
base. The filed text (`packages/SmoothedRampStates/filed.md`) is the specification. The report
(`reports/TARGET-SmoothedRampStates.md`) records the searches and the checks of the filed
mathematics.

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and nothing in
the pinned Mathlib or Tau Ceti plans the following:

- description budgets (a seed in ℕˢ and a scale) and the elements of internal types that are
  *brief* for them;
- the closure of briefness under the quotation ★;
- the capture of all brief elements of a brief internally finite type by one internal set of
  internal size at most exp(Q);
- averages over complete binary trees with one weight per level, and their concatenation rule;
- rank descent for legal residue families;
- the comparison of channels up to one bijection of their outputs, with the tagged comparison of
  Gibbs channels, ordinary and at a scale.

Searched by object (report, "Ownership"). The roadmap greps found no owner, nor did a scan of every
package on the board. No other target restates any of the eleven library files restated here
(Brief/Def, Star, Small, Capture; Oscillator/Terse; Leaf/Tree, Descent, Pairing; Ramp/Tagged,
HChannel, Relates).

**Not a merge** (each a supplier or a comparison, report "Consolidation"):

- QuantitativeEquipartition (design #47070) owns the finite laws, readings, entropy, total
  variation, channels and Gibbs laws. This roadmap uses its §§1, 2(a)–(d) and restates none of them.
  The QEP triage lists this target as a consumer.
- TensorizationAndEdgeCollisions (design #45786) owns blends, which are finite binary trees with a
  weight at each fork (its 1.1(c)). Filed §5 has complete trees with one weight per level, any
  combining map, and the law of the leaves as a product of Bernoulli laws. The link
  avg_t(f) = avg_f(β_t(id)) is a comparison (C6).
- TensorizationAndEdgeCollisionsPartII (#45804) has its own "readings" and "packets": balanced
  readings under a mixer, and packets on Box × Γ. Those are different objects from the internal
  readings on RestrictionToSynchronizedIntervalsPartII's Packet(E) of filed §8.
- SmoothedRampStates Parts II–VI and PresentationsOfRampStates I–III are later parts of the family.
  They cite this part and restate none of it.

**What this roadmap owns.** Three layers and a closing section, each named by its mathematics.
Layers 2 and 3 do not use Layer 1, and Layer 3 does not use Layer 2. So the order of the layers is
the designer's choice. The ids are fixed by the consumers (C1).

- **Layer 1, description budgets and capture** (filed §§1–4). It works in the collection's universe:
  HyperfiniteLengthCategories' stage system 𝒞(σ), with the index idx and the scales of
  HyperfiniteLengthCategoriesPartII.
  - §1: budgets b = (s_b, q_b), small numbers, described and brief elements, the preorder ≤ on
    budgets, brief arrows.
  - §2: briefness of quotation environments (models of HyperfiniteLengthCategories 2.5(e)) under
    extension, proof extension, type reading and element reading, and the consequence §2(g): any
    quotation of brief data with transferring proof arguments is brief.
  - §3: selection, preimages, addresses, small types, enlarging a budget (insert), the terse budget
    (seed 0, scale QS_30000).
  - §4: the finite catalogue, capture along an injection, capture.
- **Layer 2, averages over weighted binary trees, rank descent and internal trees** (filed §§5–7).
  - §5 is ordinary mathematics: trees as lists of weights in [0, 1], the fold for any combining map
    seg, the average, its identity with the expectation under the product of the Bernoulli laws,
    order facts, concatenation, uniform trees.
  - §6 is rank descent on a testable type at a scale.
  - §7 is the transfer of §5 (internal weights and trees, their laws) and the address maps.
- **Layer 3, readings and channels compared up to one relabelling of the outputs** (filed §§8–10).
  - §8: internal readings, the transfer of QuantitativeEquipartition §1(a)–(c).
  - §9: ordinary channels paired within r through one bijection of outputs; pull-backs and products;
    Gibbs channels; the tagged comparison.
  - §10: internal channels, relatedness at a scale, the tagged comparison at a scale, and its form
    after a legal tag-preserving reindexing.
- **Closing section 11** (no status): the uses of these sections in the collection's later files,
  and the comparison with the manuscript's Definitions 4.40, 4.46, 4.48, 4.54, 4.55 and
  Lemma 4.47.

**Boundaries.**

- Imported, not restated:
  - the universe, transfer, ★, models, internal maps and predicates, Dyn and box, idx,
    hyper-arithmetic, testable types, legality and packing (HyperfiniteLengthCategories);
  - scales, moderate and tiny, R_G, res, legal residue families, extrema, Q_i, QS_i and Perm(A)
    (HyperfiniteLengthCategoriesPartII);
  - the rack, Packet(E) and info (RestrictionToSynchronizedIntervalsPartII);
  - the Book (VerticalFluxReductionPartII 4.16(b)) and capacity (SimultaneousNearMinimizers 4.17(a));
  - the finite probability vocabulary and Gibbs laws (QuantitativeEquipartition).
- Filed §8(d) is RestrictionToSynchronizedIntervalsPartII 1.5(b) together with the opening of 1.5
  (C3).
- No smoothed ramp state is constructed in this part. The schedule, clock and channels of the ramp
  are Part II's. Filed §11(b) says that Definition 4.55 is compared, not stated.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** Number the sections k.n, where k is the layer and n is the filed § number: 1.1–1.4,
  2.5–2.7, 3.8–3.10, and 11 as the closing section. Keep the clause letters. A clause the design adds
  takes the next free letter. The reason: Parts II, III and V cite this part by the filed §n(x)
  (Consumers), and the family reads "§n(x)" as §k.n(x), as in HyperfiniteLengthCategories and
  RestrictionToSynchronizedIntervalsPartII.
- **C2, one vocabulary.** State the ordinary sections in the vocabulary of Mathlib and Tau Ceti, as
  QuantitativeEquipartition's triage fixes it (its C1):
  - channels: Markov kernels (`ProbabilityTheory.Kernel`, `IsMarkovKernel`) with finite output;
  - d_TV: `MeasureTheory.tvDist`/2;
  - Gibbs laws: `TauCeti.gibbs C 1`;
  - P_t: `TauCeti.Probability.poissonBinomialWeight` and Mathlib's `bernoulliMeasure`.

  The collection's own probability type and channel structure are not reintroduced. The internal
  sections are ★ of these.
- **C3, filed §8(d) is a recall.** info(Packet(E)) ≥ 0 and info(Packet(E)) ≺ Q_891 are
  RestrictionToSynchronizedIntervalsPartII 1.5(b) and the opening of its 1.5. State 3.8(d) as
  recalled from there, with no route or status of its own. Part III cites "§8", so the clause keeps
  its id.
- **C4, environments.** HyperfiniteLengthCategories 2.5(e) states models in (Option Γ)ˢ, extension
  by elements, and the reading of types, propositions and elements. It quotes terms with transferring
  proof arguments. It does not name a *proof extension* of a model (filed §2(c)), nor the *fit*
  condition of filed §2(e) (the type component of the class equals token(A)); its design README was
  searched for both. Both are classwise ordinary maps (HyperfiniteLengthCategories 2.4(b), (c)).
  Define them in 1.2, with the library's NSA/Runtime.lean as locator. Ask no addition of
  HyperfiniteLengthCategories.
- **C5, homonyms and letters.** Resolve these.
  - "Address": address_X in §3(c) is an injective enumeration X →ᵢ ℕˢ. The address maps of §7(c)
    are any internal maps ℕˢ →ᵢ ℕˢ split by parity. Rename one of them.
  - "Uniform": the tree uniform(n) of §5(d), against uniform laws and readings in §8.
  - "Small": small numbers for a budget (§1), against small types at G
    (HyperfiniteLengthCategoriesPartII 2.7(d)).
  - "Budget": against budget(h) of a plane sample (HyperfiniteLengthCategories 1.1(a)), which
    underlies capacity.
  - "Capture": against the property of tapes in HyperfiniteLengthCategories 1.1(c). The filing
    notes this one.
  - "Environment": quotation environments, against EllipticCurveEnvironments' environments E. The
    filing notes this one.
  - Letters: Q is the capture bound, Q_i a fixed scale, and Q a set or internal type in §§9–10. P is
    P_t and also the input type. B is the tag type and also a reading codomain. d is a decoder, the
    route's rank in §6, and d_TV. t is a tree, a tag and a small number.
- **C6, comparisons without edges.**
  - TensorizationAndEdgeCollisions 1.1(c) (blends) is a board design that is not in the merge order.
    Write avg_t(f) = avg_f(β_t(id)) and avg_f(β_t(κ)) = avg_t(f∘κ) as a Relation paragraph, not as a
    clause with a Needs edge. The alternative is to keep them as a clause only if that roadmap
    precedes this one in the merge order when the design is written.
  - EntropyAndSourceCoding §2.1 (prefix codes, on main) is a comparison of the filing's "why".
  - The manuscript is compared only (§11(b)).
- **C7, statuses.**
  - §4(b), (c) are T1 from the Book, which is T2 at VerticalFluxReductionPartII 4.16(b).
  - §10(f) is T1 from packing of plots, which is T2 at HyperfiniteLengthCategories 4.12(b).
  - Every other section is T1, or definitions. §11 has no status.
- **C8, locators.**
  - The filing's "l." numbers are positions in the filer's own extraction. They are not locators:
    Definition 4.40, for one, sits elsewhere in the cached extraction. Cite the manuscript by
    definition, lemma and printed page (pp. 170, 173, 177, 181; Sources).
  - The filing's Source lines are file lines of the library. Cite files and declaration names.
  - Decoders in §1(b) are arbitrary ordinary functions, with no computability condition (as filed).
- **C9, `Suggested.lean`.**
  - The collection's universe (𝒞(σ), scales) is not in the pinned libraries, so the internal
    headlines (§§4(b), (c), 6, 10(d), (f)) are not statable there. The same holds for the readiness
    statement of SimultaneousNearMinimizers.
  - State the ordinary headlines: the catalogue §4(a) with G1(i), the tree identities §5(a), (c)
    with G2, and the tagged comparison §9(d) with G3.
  - Use only simple definitions: a tree as `List (Set.Icc (0:ℝ) 1)`, fold, avg, P_t, "paired
    within", the Gibbs channel as a kernel.

## Final targets

All in the collection's universe where internal objects occur. The objects come from
HyperfiniteLengthCategories (𝒞(σ), idx, ★, testable types, legality) and
HyperfiniteLengthCategoriesPartII (scales G with value v(G) ≥ 2, moderate and tiny, R_G, res).

1. **Capture** (filed §4(b), (c); OAI26lib EllipticRank/Brief/Capture.lean `Budget.capture_map`,
   `Budget.capture`). Let b be a budget and Q ∈ ℝˢ with idx ≤ Q/2 and Q not moderate at q_b.
   - (b) Let X be an internal type, f : X →ᵢ ℕˢ an injective internal map, and X and f brief for b.
     Then some internal predicate p on X has Sub(p) internally finite, log|Sub(p)|ₕ ≤ Q, and every
     element of X brief for b lies in p.
   - (c) If X is brief for b and internally finite, some internal predicate p on X has
     log|Sub(p)|ₕ ≤ Q, contains every element of X brief for b, and is itself brief for some budget
     c ≥ b with q_c = q_b.

   T1, from the Book at T2.
2. **The finite catalogue** (filed §4(a); Capture.lean, the private lemma `catalogue`). Let X be a type, f : X → ℕ
   injective, i, s ∈ ℕ, l a finite list of maps ℕ → ℕ → ℕ → ℕ, and Q ≥ 0 real with
   length(l) ≤ Q/2. Some finite p ⊆ X with log #p ≤ Q contains every x with f(x) = d(i, s, t) for
   some d in l and some t with log(t + 1) ≤ Q/2. T1.
3. **Averages over weighted binary trees** (filed §5; OAI26lib RankCircuits/Leaf/Tree.lean `fold`,
   `avg`, `avg_mono`, `avg_congr`, `avg_le`, `le_avg`, `fold_append`, `avg_append`, `replicate`, `uniform`, `avg_uniform`).
   - Setting: t = (w_0, …, w_(n−1)) with w_k ∈ [0, 1]. P_t(i) for i < 2^n is the weight of the
     success set {k : bit k of i is 1} of independent trials with probabilities w_k
     (`poissonBinomialWeight`). P_t is the law of Σ_k B_k·2^k for independent B_k with law
     `bernoulliMeasure 1 0 w_k` under `Measure.pi`.
   - (a) The affine fold avg_t(f) equals Σ_(i<2^n) P_t(i)·f(i). The library has the fold; the
     identity is written here.
   - (b) Monotonicity, dependence on f(i) for i < 2^n only, constants, bounds by constants.
   - (c) For every seg, fold_(t·s)(f) = fold_t(i ↦ fold_s(j ↦ f(i + 2^(depth t)·j))).
   - (d) The uniform tree of depth n averages with weight 2^(−n).

   T1.
4. **Rank descent** (filed §6; OAI26lib RankCircuits/Leaf/Descent.lean `NSA.rankDescent`).
   - Setting: G a scale, I testable, p a legal predicate on I, r : I → ℝˢ legal and moderate at G
     on p, f : I → R_G legal, b ∈ R_G.
   - Hypothesis: every i in p with b < f(i) has some j in p with res r(j) < res r(i) and
     f(i) ≤ f(j).
   - Conclusion: f ≤ b on p.

   No lower bound for the drop of the rank is assumed, and no legal choice of j. T1.
5. **Tagged comparison of Gibbs channels** (filed §9(d); OAI26lib RankCircuits/Ramp/Tagged.lean
   `heat_match`).
   - Setting: A finite and nonempty, B finite, C, D : P → A → ℝ, t : P → B, σ_b ∈ Perm(A) for each
     b ∈ B, M ∈ ℝ and r ≥ 0. Every row of C and of D takes a value ≤ 0.
   - Hypothesis: for all p and y, with z = σ_(t(p))(y), min(C(p)(y), D(p)(z)) ≤ M implies
     |D(p)(z) − C(p)(y)| ≤ r.
   - Conclusion: the channels p ↦ G(C(p)) ⊗ δ_(t(p)) and p ↦ G(D(p)) ⊗ δ_(t(p)) are paired within
     r + #A·exp(−M) through the bijection (y, b) ↦ (σ_b(y), b).

   T1 from QuantitativeEquipartition §§1(d), 2(b), (c).
6. **Tagged comparison at a scale** (filed §10(d), (f); OAI26lib RankCircuits/Ramp/Relates.lean
   `relates_tagged`, `relates_reindexed`).
   - (d) Setting: P and A internally finite and nonempty, B internally finite, v(G) infinite,
     info(A) moderate at G; internal C, D : P →ᵢ (A →ᵢ ℝˢ), t : P →ᵢ B, σ : B →ᵢ Perm(A); each row
     takes a value ≤ 0.
     - Hypothesis: for every M moderate at G, min(C(p)(y), D(p)(z)) ≤ M implies that
       D(p)(z) − C(p)(y) is tiny at G.
     - Conclusion: K_C ⊗ δ_t and K_D ⊗ δ_t are related at G, that is, paired within some r tiny
       at G.
   - (f) The same, for testable P and A, legal C, D, t, and a legal s : P → P with t∘s = t. The
     hypothesis compares C(p) with D(s(p)). The conclusion relates T(C, t) to the pull-back of
     T(D, t) along pack(s).

   T1 (f from packing of plots at T2).

Definitions owned here (no proof claim): budgets, small, described, brief, brief and thin arrows
(1.1, 1.3(f)); proof extension and fit (1.2, C4); address_X and insert (1.3); internal weights,
internal trees and address maps (2.7); internal readings, joint, coord, restriction, separation
(3.8(a)); paired within, Gibbs channels (3.9(a), (c)); Law, Chan, internal channels, related at G,
K_C, T(C, t) (3.10(a)–(c), (e)).

**General forms** (written here; beside the filed statements, which stay final targets as filed):

- **G1, the catalogue as a count, and capture at capacity.**
  - (i) For X, f, i, s and l as in target 2 and every real T ≥ 0, the set of x with f(x) = d(i, s, t)
    for some d in l and some t with log(t + 1) ≤ T is finite. It has at most length(l)·⌊exp T⌋
    elements, since t ranges over t < ⌊exp T⌋ and f is injective. Filed §4(a) is the case T = Q/2
    with length(l) ≤ Q/2 ≤ exp(Q/2).
  - (ii) Target 1 holds with "capacity ≤ Q/2" (SimultaneousNearMinimizers 4.17) in place of
    "idx ≤ Q/2". The route uses idx only through length(l) ≤ capacity ≤ idx, and capacity ≥ 0 gives
    Q ≥ 0. The library's proof of `Budget.capture_map` passes through exactly this chain. Filed §4(b), (c)
    follow by SimultaneousNearMinimizers 4.17(a) at the identity.
- **G2, tree averages with values in a real vector space.** For f : ℕ → E, E a module over ℝ, the
  affine fold avg_t(f) (seg(a, b, w) = (1 − w)•a + w•b) equals Σ_(i<2^n) P_t(i)•f(i). Concatenation
  and the uniform average hold verbatim. The order clauses of §5(b) stay real-valued. The route is
  the filed induction. Filed §5(a), (d) are the case E = ℝ.
- **G3, pairing of Markov kernels with arbitrary outputs.**
  - Setting: P, Q measurable spaces; K, L Markov kernels from P to measurable spaces Out(K), Out(L).
    K and L are paired within r if one measurable equivalence e : Out(K) ≃ᵐ Out(L) has
    d_TV(e_*K(p), L(p)) ≤ r for every p.
  - Claims: K is paired with itself within 0. Pairing passes to `Kernel.comap` along measurable maps
    Q → P. Paired pairs within r and s give `Kernel.prod` paired within r + s. Within 0 means equal
    after relabelling (`tvDist_eq_zero_iff`).
  - Route: Tau Ceti `MeasurableEquiv.tvDist_map`, the image of a product measure under e × e′, and
    the total variation of binary products (QuantitativeEquipartition G2, a general final target
    there). Filed §9(a), (b) are the finite-output case.

## Suppliers

The filing asks no supplier for an addition. Each cited statement was read where it stands. The
board-only suppliers are cited by their design ids. Their consumers on the board cite them unsigned
on Needs lines until they have content PRs.

- **HyperfiniteLengthCategories** (board design #45021, merged on the board; ORDER 530; ids k.n,
  short form §n(x) = §k.n(x)):
  - 1.1(a) letters;
  - 2.4(b)–(d) germs, internal types, token, payload, representation;
  - 2.5(a)–(e) transfer, ★, models and their extension and reading;
  - 3.6(a)–(f) internal maps and products, internal predicates and Sub, internal finiteness and
    |A|ₕ, Dyn, box and type (3.6(d)), idx (3.6(e)), discreteness (3.6(f));
  - 3.7(a)–(c) arithmetic, casts, internal exp and log;
  - 3.8(b)–(d) testable types and probes;
  - 4.9–4.11 plots, legality and closure rules (case rule 4.11(b));
  - 4.12(a), (b) packing, and packing of plots (T2 there).
- **HyperfiniteLengthCategoriesPartII** (board design #45038; ORDER 528; family §n = 1.1, 1.2,
  2.5–2.7, 3.8, 3.9, 4.10–4.13, 5.14):
  - 1.2(b)–(d) scales, v(G) ≥ 2, ⊥, the order, moderate and tiny;
  - 2.6(a), (b) R_G and res;
  - 2.7(a)–(c) legal residue families;
  - 3.8(e) extrema of legal families on nonempty testable types;
  - 5.14(a) exponential gaps;
  - 5.14(b), (c) Q_i and QS_i;
  - 5.14(f) internal permutations.
- **RestrictionToSynchronizedIntervalsPartII** (board package; ORDER 656; family §n = k.n):
  - 1.3(a), (c) the rack and job(E);
  - 1.4(a), (d) Packet and its internal form;
  - 1.5 opening (info(A) = log|A|ₕ ≥ 0);
  - 1.5(b) (info(Packet) ≺ Q_891).
- **QuantitativeEquipartition** (board design #47070, not yet accepted, not in ORDER; cited by
  filed §n(x)):
  - §1(a)–(c) laws, variables, factoring, ⟂, uniform, mutual independence, H;
  - §1(d1)–(d4) d_TV;
  - §1(e) channels, δ_X, pull-backs, products, equivalence;
  - §2(a)–(d) Gibbs laws, the tail and the comparison.

  It must precede this roadmap.
- **VerticalFluxReductionPartII** (board package; ORDER 653): 4.16(b), "Listing", the Book. It is T2
  there.
- **SimultaneousNearMinimizers** (board package; ORDER 635): 4.17(a), std(n) ≤ capacity and
  ★(f(capacity)) ≤ idx; at f = id, capacity ≤ idx.
- **EllipticCurveEnvironments** (open PR #9292; ORDER 93): 4.13(c) environments.
- **Mathlib** (pinned; each read at its file):
  - Counting and pairing: `Nat.card`, `Nat.pair`, `Nat.unpair`, `Nat.unpair_pair`,
    `Nat.pair_eq_pair`, `Nat.pair_lt_max_add_one_sq`, `Finite.equivFin`,
    `Nat.card_le_card_of_injective`.
  - Real analysis: `Nat.floor_le`, `Nat.lt_floor_add_one`, `Real.log_le_log`,
    `Real.log_le_iff_le_exp`, `Real.log_pow`, `Real.add_one_le_exp`, `Finset.sum_range_succ`,
    `Finite.exists_max`.
  - Measures and independence: `MeasureTheory.Measure.pi_singleton`,
    `ProbabilityTheory.iIndepFun_pi`, `ProbabilityTheory.bernoulliMeasure`.
  - Total variation: `MeasureTheory.tvDist`, `tvDist_eq_zero_iff`.
  - Permutations and kernels: `Equiv.prodShear`; `ProbabilityTheory.Kernel.prod`, `.comap`, `.map`,
    `.deterministic`.
- **Tau Ceti** (pinned):
  - `TauCeti.Probability.poissonBinomialWeight`, `sum_poissonBinomialWeight`,
    `map_sum_pi_bernoulliMeasure` (Probability/Distributions/PoissonBinomial/Basic.lean);
  - `TauCeti.gibbs`, `isProbabilityMeasure_gibbs`, `gibbs_singleton`
    (Probability/Distributions/Gibbs/Basic.lean);
  - `MeasureTheory.tvDist_map_le`, `MeasurableEquiv.tvDist_map`
    (MeasureTheory/Measure/TotalVariation/Map.lean).
- **Not in the libraries** (searched): the total-variation bound for product measures, and a Gibbs
  tail or Gibbs comparison lemma. They come from QuantitativeEquipartition (its C2 and §2(b), (c)).

## Consumers

- **SmoothedRampStatesPartII** (#46786): §§5(a)–(d), 7(a), (b), 8(a), 9(c), 10(a), (c), (e). It uses
  the stamp average on the schedule (two uniform trees concatenated), the clock on internal trees,
  and the marker and row Gibbs channels with the retained bits.
- **SmoothedRampStatesPartIII** (#47025):
  - §§1 (with (e)–(g)), 2(g), 3(c)–(f), 4(b), (c), for recodings of packets and towers of budgets;
  - §§5(a), (d), 7(a), 8, 8(b).
- **SmoothedRampStatesPartV** (#47528): §§5, 5(c), (d), 6 (rank descent on the nodes of a tree),
  11(b).
- Parts IV and VI (#47430, #47626) cite no section of this part directly. They use it through Parts
  II, III and V.
- End goals named by the filing: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, through the
  family.
- Possible general consumers: G2 (vector-valued tree averages), and G3 (pairing of Markov kernels up
  to relabelling).

## Sources

- **OAI26BSD**: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  December 19, 2026 edition (openai/math, commit 25d68c0, paper.pdf; Apache-2.0; author-page;
  certified). It is compared only. Printed page = page position, read from the running heads.
  - Definition 4.40 (p. 170);
  - Definition 4.46 and Lemma 4.47 (p. 173);
  - Definition 4.48 (p. 177);
  - the paragraph on described readings after Definition 4.53, and Definitions 4.54 and 4.55
    (p. 181).
- **OAI26lib**: the formal library at the same commit (lean/OAI/NumberTheory; author-page;
  certified; keyed by EllipticRank/Brief/Capture.lean). It is consulted as text and cited by path and
  declaration. Seventeen further files were read at that commit through the sources service:
  - EllipticRank: Brief/Def, Star, Small; Oscillator/Terse, Oscillator/Clay/Budget;
  - RankCircuits: Leaf/Tree, Descent, Pairing; Ramp/Tagged, HChannel, Relates, Design, Distribution,
    Clock, Beacon, Arm; NSA/Runtime.

  None contains `sorry`, `axiom` or `native_decide`.
- No other paper or book is needed. Standard facts come from Mathlib. Nothing is listed in
  `needs-references.toml`.

## Risks

- **R1, a supplier not yet designed.** QuantitativeEquipartition is still a blocked design, not in
  the merge order. Layer 3 (§§8–10) rests on its §§1–2.
  - Layers 1–2 do not need it, and can be written first.
  - Cite it by filed §n(x) with a Conventions map. Re-map when its design fixes ids.
  - It must precede this roadmap in the merge order.
- **R2, board-only suppliers.** HyperfiniteLengthCategories (I, II),
  RestrictionToSynchronizedIntervalsPartII, VerticalFluxReductionPartII, SimultaneousNearMinimizers
  and QuantitativeEquipartition have no content PR. Needs lines name them unsigned, the family's form
  for the section check. Sign the ids once those roadmaps are PRs.
- **R3, T2 inputs.** Capture (§4(b), (c)) depends on the Book (VerticalFluxReductionPartII 4.16(b),
  T2). §10(f) depends on packing of plots (HyperfiniteLengthCategories 4.12(b), T2). Their routes
  are outlines at their owners. These sections are T1 only relative to them.
- **R4, `Suggested.lean`.** The internal headlines are not statable at the pins (C9). The acceptance
  test covers the ordinary statements only.
- **R5, vocabulary.** The library's own probability type and channel structure differ from
  Mathlib's kernels. The product bound for d_TV is absent from Mathlib and Tau Ceti (searched). Filed
  §9(b) (products) rests on QuantitativeEquipartition §1(d4), and G3 on its G2.
- **R6, sources.** The manuscript and the library are machine-written and unrefereed. Every
  statement here is restated and checked (report). The manuscript's statements have no status.
- **R7, homonyms** (C5). "Address", "uniform", "small", "budget", "capture" and "environment", and
  the letters Q, P, B, d, t, collide inside this roadmap or with its suppliers.
