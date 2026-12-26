Verdict: design
Name: QuantitativeEquipartition
Base: none
Owner: none

# Quantitative equipartition: laws, entropy, couplings and channels on finite sets, Gibbs laws, and codes of a uniform finite source at one explicit block length, with simultaneous coding of independent readings and alignment of nested codes

## Scope

This is a new roadmap in one part. The filed text (`packages/QuantitativeEquipartition/filed.md`) is
the specification. The report (`reports/TARGET-QuantitativeEquipartition.md`) records the searches
and the checks.

**Why `design`.** Nothing on main, in the open roadmap pull requests, on the board or in the pinned
Mathlib and Tau Ceti plans coding of a finite source at one fixed block length with explicit rate
loss and error. Nor do they plan the coupling of two readings of one uniform source by a permutation
of that source, or independence as rerouting by a permutation of two copies. The total-variation
bound for products is also unplanned. The nearest roadmaps state different things:

- EntropyAndSourceCoding §§3.1–3.3 (on main) treats memoryless sources in the limit. Its
  probability of the typical set only tends to 1, with no rate. This roadmap fixes one block length
  B and gives explicit errors.
- ChannelCoding §3.1 (on main) has a finite-blocklength bound for channel codes, a different
  problem (codes for a noisy channel, not codes of a source).
- MarkovChainMixing §1.1 and EntropyMethodAndProductConcentration §5.2 (on main) give the optimal
  coupling as a measure on the product. Here it is realised by a permutation of the common uniform
  source (filed §3(c3)).

Only one target restates any of the collection's files that this target restates.
RestrictionToSynchronizedIntervalsPartII (board design #43244) restates `XTR/AEP/Act.lean`, the
block action, in its §4(b). This roadmap imports that section and does not restate it. Its two
consumers on the board, SmoothedRampStates I and II (#46670, #46786), cite it by section and
restate nothing of it. So there is nothing to merge into (report, "Consolidation").

**Not a merge with the nearest neighbours** (comparisons only):

- GaussianFamiliesOfFlagsPartIII §5 (#46259): balanced readings on infinite bit strings ℕ → Bool,
  with registers, gates and a finitely additive probability on all predicates. Here: finite bit
  strings, codes as a permutation with a set of coordinates, entropy rates and explicit errors. Its
  §5(c)(5) (two equidistributed local readings differ by a gate) is the counterpart of filed
  §3(c2) on that space. Neither uses the other.
- PointInsertionForFlags I (#46092) cites `labelEntropy` laws as counterparts only.
- EntropyProfilesAndGaussianModels (open PR #7099): entropy of partitions of a product of finite
  alphabets and profile pairings, not codes at a block length.

**What this roadmap owns.** Five layers with statuses and one without, as filed (§§1–6), each named
by its mathematics. The minor id of each statement is the filed § letter. Worked back from the
headlines, the order is forced:

- simultaneous coding (§5(b)) needs the sizes and codes of §4(a), (b), extraction §4(d2), blocks
  §4(e), the coupling §3(c4), independence of repetitions §3(f3), and §1(b4), (c), (d6);
- §4(d) needs the tail §4(c), sampling §3(e) and §1(d5);
- common refinement §4(f) needs the repair §3(d2);
- frames §5(d) need §5(b) and §3(f1)–(f3);
- alignment §5(f) needs §3(c2), §1(b2) and §1(c) only;
- §3 needs §1.

§2 (Gibbs laws) and §1(e) (channels) are needed by no headline. They are final targets for their
consumers: SmoothedRampStates I §9 uses §2(b), (c), and II uses §§1(a), (e), 2(a), (e), (f).

- **Layer 1, laws, readings, entropy, total variation and channels on finite sets** (filed §1).
  Readings are functions on a finite set with its uniform law. Their laws, factoring, independence,
  mutual independence and uniformity are given in Mathlib's vocabulary. Entropy is the library's
  `labelEntropy`, and d_TV is half of Mathlib's `tvDist`. Channels are Markov kernels into finite
  sets, and TV of two channels is the average over inputs.
- **Layer 2, Gibbs laws on finite sets** (filed §2). The library's `TauCeti.gibbs c 1`, with:
  - the tail bound and the comparison of two Gibbs laws up to ε off exceptional sets;
  - images and products;
  - additive noise;
  - the Gibbs laws on (ℤ/n)^ι through the symmetric lift (definitions only).
- **Layer 3, entropy inequalities, couplings by permutations, sampling, rerouting** (filed §3).
  - Gibbs' inequality and weakened forms of Fano's inequality (2√x in place of the binary entropy);
  - the entropy bound for many coordinates;
  - coupling at the total-variation distance by a permutation of the source;
  - approximate factors and their repair;
  - sampling a law from a uniform source;
  - independence as rerouting.
- **Layer 4, codes of a uniform source at one block length** (filed §4).
  - admissible sizes and their numerical consequences;
  - codes (π, s), traces, rate, coarser, fitting, and the block variable built on the block action;
  - Hoeffding's tail at these sizes;
  - sampling and extraction at the entropy rate;
  - common refinement after small repairs.
- **Layer 5, simultaneous coding, frames and alignment** (filed §5). Allocation of disjoint
  coordinate sets, simultaneous coding and the code of one reading, matched codes and frames, step
  functions on a frame, alignment of nested code partitions, and the fraction of words moved.
- **§6, uses and comparisons** (no status). What the collection's importing files apply. The
  comparison with EntropyAndSourceCoding §§3.1–3.3. The comparison with the manuscript's §4.6.2.1.

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, one vocabulary.** The collection has its own probability type (`Prob`, a positive unital
  linear functional) and its own `Indep`, `Mutual`, `Factors`, `H`, `miss` and `gibbs`. The roadmap
  states everything in Mathlib's and Tau Ceti's vocabulary, as filed:
  - laws: `Measure.map` of `ProbabilityTheory.uniformOn Set.univ`;
  - independence: `ProbabilityTheory.IndepFun` and `iIndepFun`;
  - factoring: `Function.FactorsThrough`;
  - entropy: `TauCeti.labelEntropy`;
  - total variation: `MeasureTheory.tvDist`/2;
  - Gibbs laws: `TauCeti.gibbs c 1`;
  - channels: `ProbabilityTheory.Kernel` with `IsMarkovKernel`.

  The identifications are "written here" (filed §§1(b), (e), 2(a)). No second probability type,
  entropy or total variation is defined.
- **C2, the product bound is not in the library.** The filing lists "its bound on finite products"
  as owned by the library and cites `TauCeti.tvDist_pi_le_two_mul_sum_measureReal_ne`
  (Coupling.lean:157). The pinned Tau Ceti has no such declaration (its Coupling.lean has 132
  lines). No roadmap on main or in an open pull request states the bound either. So filed
  §1(d4), (d6) are proved here, and their general form is final target G2. The route the filing
  writes for (d4), through `isLeast_measureReal_ne_of_isCoupling` and
  `IsCoupling.tvDist_le_two_mul_measureReal_ne` with a product of couplings, works on finite sets.
  The general route is in G2.
- **C3, universes.** The filing places the sets of §1(d), (e), §2, parts of §3 and all of §§4–5 in
  universe 0, as the collection does. `Suggested.lean` states each theorem for `Type*` wherever
  the statement allows. The universe-0 statements are then instances. The one constraint is the
  block action imported from RestrictionToSynchronizedIntervalsPartII §4(b): the design states §4
  at the universe generality that section has.
- **C4, Fano's inequality.** Filed §3(a3) uses EntropyAndSourceCoding §1.3
  (`condLabelEntropy_le_binEntropy_add_mul_log`). That roadmap's STATUS reports it proved in Tau Ceti
  (`TauCeti/InformationTheory/LabelEntropy/Fano.lean`), but the pinned Tau Ceti predates that file.
  The README cites EntropyAndSourceCoding §1.3. `Suggested.lean` does not need the declaration: no
  headline mentions binary entropy.
- **C5, no sorry'd data.**
  - code(X) is defined by choice (`Classical.epsilon` over the codes that fit X with the rate
    condition).
  - Admissibility and frames are structures of propositions.
  - act, place and copies come from RestrictionToSynchronizedIntervalsPartII §4(b). Until that
    roadmap merges, `Suggested.lean` writes them as the simple definitions that section gives:
    Mathlib's `Equiv.Perm.viaEmbeddingHom` through a chosen embedding of S^B × Fin copies.
- **C6, Source lines become declaration names.** The README cites the collection's files and
  declaration names (for example XTR/AEP/Bundle.lean: `bundle`, `encode`; XTR/AEP/Align.lean:
  `align`), never `line N`. Filed line numbers are file lines (the report checked several). The
  manuscript's "l.8458"-type numbers in filed §6(c) are positions in the filer's extraction, not
  locators. The README cites the manuscript's §4.6.2.1, Definition 4.49, Example 4.50 and
  pp. 178–179.
- **C7, constants as filed.** q ≥ 1000, B ≥ q^20, rate loss 4/q² (4/q on frames), errors
  10q·exp(−q²) and exp(−q) for repairs are the collection's. The README keeps them in the
  collection's statements, and each numerical step has its inequality written out (filed Route and
  Check of §4). The general forms G1, G2 sit beside them and do not replace them.

## Final targets

S is a finite nonempty set (the source), U_S its uniform law, and a reading is a function on S
(filed §1(b)). (S, I, B, q) admissible means: q ≥ 1000, log #S ≤ q, q^20 ≤ B, and
B·log #S/log 2 + √B ≤ #I (filed §4(a)). ε_q = exp(−q²). A code is (π, s) with π a permutation of
Bits(I) = {0,1}^I and s ⊆ I finite; its trace reads π(x) on s. Its rate is #s·log 2/B. It fits X
if its rate is at most H(X) and its trace is a (10q·ε_q)-factor of the block reading raw_X (filed
§4(b)).

Headlines (filed):

1. **Simultaneous coding** (filed §5(b); OAI26lib XTR/AEP/Bundle.lean `bundle`).
   - Hypotheses: (S, I, B, q) admissible; J finite with #J ≤ q; readings X_j : S → T_j with each
     T_j finite, mutually independent under U_S.
   - Conclusion: one permutation g of Bits(I) and pairwise disjoint s_j ⊆ I such that:
     - each (g, s_j) fits X_j, with H(X_j) ≤ rate(g, s_j) + 4/q²;
     - for every K ⊆ J, (g, ⋃_{j∈K} s_j) fits the joint reading X_K.

   T1.
2. **The code of one reading** (filed §5(c); Bundle.lean `encode`). (S, I, B, q) admissible, A
   finite, X : S → A. The chosen code code(X) fits X, and H(X) ≤ rate(code X) + 4/q². T1.
3. **Alignment of nested code partitions** (filed §5(f); XTR/AEP/Align.lean `align`).
   - Setting: I finite; no sizes enter.
   - Hypothesis: the trace of (g, s) factors through the trace of (h, t).
   - Conclusion: there are p ∈ Sym(I) and b ∈ Sym(Bits(I)) such that:
     - p(s) ⊆ t;
     - P⁻¹·b·g⁻¹ permutes the classes of strings that agree on s, where P(x) = x∘p⁻¹;
     - b·h⁻¹ permutes the classes of strings that agree on t.

   T1.

Further final targets (filed, with the consumers that need them):

4. **Frames** (filed §5(d1), (d2), (e); XTR/AEP/Studio.lean `Ready.slots`, `Ready.duo`, `pair`,
   `cross`).
   - Hypotheses: admissible sizes; (X_j)_j mutually independent; X ⟂ Y; #J + 1 ≤ q.
   - Conclusion: one permutation and disjoint coordinate sets carry codes matched to every X_j,
     to every joint X_K and to Y, each with slack 4/q. The step-function identity and the
     bound #J·u²·(4/q) of §5(e) hold.

   T1.
5. **Sampling and extraction at the entropy rate; common refinement** (filed §4(d), (f);
   XTR/AEP/Typical.lean `sample_rep`, `extract_rep`; Greedy.lean; Refine.lean `both`, `both_fits`;
   Studio.lean `Ready.both_any`). Let D = B/q².
   - (d1): if B·H(X) + 2D ≤ log #L, some g : L → A^B has d_TV(law X^B, law g) ≤ 2ε_q.
   - (d2): if log #L + 2D ≤ B·H(X), some f has d_TV(law f(X^B), U_L) ≤ 2ε_q.
   - (f1): for any two codes c, d there is a common refinement of rate ≤ rate c + rate d + 4/q²,
     after permutations moving at most a fraction exp(−q) of strings.
   - (f2): for two codes fitting one X, the same with rate ≤ H(X) + 4/q².

   T1.
6. **Coupling at the total-variation distance by a permutation of the source** (filed §3(c1)–(c5);
   Leaf/Shunt.lean `perm_of_law`; Leaf/Mismatch.lean `couple_perm`; XTR/AEP/Couple.lean `couple`,
   `minimal_move`, `Costs.repair`). For readings X, Y : P → B with P finite nonempty and B finite:
   - the least value over e ∈ Sym(P) of Pr(X ≠ Y∘e) is d_TV(law X, law Y) (§3(c3), written here);
   - readings with equal laws differ by a permutation that moves at most Pr(x ≠ y) of the points
     (§3(c5));
   - the repair §3(d2).

   T1.
7. **Independence as rerouting** (filed §3(f2), (f3); Leaf/Shunt.lean `Indep.shunt`,
   `Indep.of_shunt`, `Indep.iid`, `Indep.box`, `Mutual.iid`). X ⟂ Y on a finite P exactly when
   some permutation of P × P keeps what X reads and gives Y a fresh copy. Repetitions and products
   preserve independence. T1.
8. **Gibbs tail and comparison** (filed §2(b), (c), (d); Leaf/Gibbs.lean `gibbs_tail`,
   `gibbs_tv_mono`, `tv_gibbs`, `map_gibbs`, `prod_gibbs`), for G(c) = `TauCeti.gibbs c 1` on a
   finite nonempty set.
   - If c(u) ≤ 0 somewhere, then G(c){c ≥ T} ≤ #A·exp(−T).
   - If two costs agree up to ε through a bijection off exceptional sets N, N′, then
     d_TV ≤ ε + max(G(c)(N), G(d)(N′)).
   - The one-sided form holds when Z(d) ≤ Z(c).

   T1. Consumer: SmoothedRampStates I §9.

General forms (written here; beside the filed statements, which stay final targets as filed):

- **G1, quantitative equipartition at every block length.**
  - Setting: p a law on a finite set A, H = H(p), L the largest value of log(1/p(a)) over the
    support of p.
  - Claim: for every n ≥ 1 and t > 0, the p^⊗n-mass of the words a of positive mass with
    −log p^⊗n(a) − n·H ≥ t is at most exp(−2t²/(n·L²)), and the same holds for ≤ −t. For L = 0
    (a point mass) both sets are empty.
  - Corollary: the block of a memoryless source lies in the typical set of EntropyAndSourceCoding
    §3.1 at ε with probability at least 1 − 2·exp(−2nε²/L²). This is the rate behind
    `tendsto_measureReal_typicalSet`.
  - Filed §4(c1) is the case of the law of a reading of a uniform finite source at admissible
    sizes (L ≤ log #S ≤ q, n = B, t = B/q², every |z| ≤ 1), with a sharper exponent than filed. Filed
    §4(c) itself (any bounded f of mean 0 on S) stays as filed: it is the library's counting
    Hoeffding at those sizes.
  - Route: Mathlib's Hoeffding lemma `hasSubgaussianMGF_of_mem_Icc` and
    `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` for the coordinates −log p(a_i) ∈ [0, L]
    under p^⊗n, which are independent (`iIndepFun_pi`).
  - Why here: the filed form ties the tail to one parameter regime, and the general form is the
    library's quantitative AEP.
- **G2, total variation of finite products** (C2).
  - Setting: ι finite; μ_i, ν_i probability measures on arbitrary measurable spaces α_i.
  - Claim: tvDist(Measure.pi μ, Measure.pi ν) ≤ Σ_i tvDist(μ_i, ν_i). The binary form is
    tvDist(μ.prod ρ, ν.prod τ) ≤ tvDist(μ, ν) + tvDist(ρ, τ).
  - Filed §1(d4) and (d6) are the finite-set cases. (d6) is obtained through
    `iIndepFun_iff_map_fun_eq_pi_map`.
  - Route: μ.prod ρ is the composition of μ with the Markov kernel x ↦ δ_x ⊗ ρ. Tau Ceti's
    `MeasureTheory.Measure.tvDist_comp_le` (TauCeti/Probability/Kernel/Composition/TotalVariation.lean)
    then gives the one-factor step. Change one factor at a time, with Mathlib's `tvDist_triangle`,
    and induct on ι.

Each statement's Lean form in `Suggested.lean` follows C1, C3 and C5.

## Suppliers

The filing asks no supplier for an addition. Each cited supplier statement was read where it stands.
The one library claim that fails at the pin is C2.

- **Roadmaps on main:**
  - ProbabilisticAndMetricNumberTheory §5.1a: finite-label entropy, the chain rule, 0 ≤ H ≤ log #A,
    additivity on independent labels.
  - EntropyAndSourceCoding:
    - §1.1: joint labels, relabelling, monotonicity;
    - §1.3: Fano's inequality, for filed §3(a2)–(a4) (C4);
    - §3.1: `typicalSet`, for G1 and the comparison of filed §6(b);
    - §§3.2–3.3: compared in §6(b).
  - MarkovChainMixing §1.1 and Conventions: d_TV = tvDist/2, optimal coupling
    `isLeast_measureReal_ne_of_isCoupling`.
  - ChannelCoding, Conventions: channel matrices of Markov kernels (`Kernel.toMatrix`).
  - SimulatedAnnealing §3.1: `gibbs U β`, invariance under constants. The bounds of filed
    §2(b), (c) are new.
  - MeansMajorizationAndDiscreteInequalities §5.4: entropy of a probability vector, with Gibbs'
    inequality consumed from Mathlib.
- **Board design (not merged, not yet in the merge order):** RestrictionToSynchronizedIntervalsPartII
  §4(b) (#43244). It states the block action for ordinary types S, P and B ∈ ℕ: copies = ⌊#P/(#S)^B⌋,
  a chosen embedding place of (Fin B → S) × Fin copies into P, and the homomorphism act : Perm S →
  Perm P through `Equiv.Perm.viaEmbeddingHom`. Its own brief records that no other target restates
  it. This roadmap must come after it in the merge order (Risks R1).
- **Tau Ceti** (pinned):
  - `TauCeti.labelEntropy`, `condLabelEntropy`, `labelEntropy_comp_of_injective`,
    `labelEntropy_nonneg_le_log_card`, `labelEntropy_pair_eq_add`, `labelEntropy_pair_of_indepFun`,
    `labelEntropy_add_sub_pair_eq_sum_klFun`, `labelEntropy_le_labelEntropy_pair`
    (TauCeti/InformationTheory/LabelEntropy.lean).
  - `TauCeti.gibbs` and its masses (TauCeti/Probability/Distributions/Gibbs/Basic.lean).
  - `TauCeti.IsCoupling.tvDist_le_two_mul_measureReal_ne`, `TauCeti.isLeast_measureReal_ne_of_isCoupling`
    (TauCeti/MeasureTheory/Measure/TotalVariation/Coupling.lean).
  - `MeasureTheory.etvDist_eq_two_mul_sum_singleton`, `MeasureTheory.tvDist_div_two_le_of_forall_one_sub_mul_le`
    (Countable.lean).
  - `MeasureTheory.norm_integral_sub_integral_le_mul_tvDist` (Integral.lean).
  - `MeasureTheory.tvDist_map_le`, `MeasurableEquiv.tvDist_map` (Map.lean).
  - `MeasureTheory.Measure.tvDist_comp_le` (TauCeti/Probability/Kernel/Composition/TotalVariation.lean),
    for G2.
  - `Finset.uniformOn_univ_real_finset`, `Equiv.map_uniformOn_univ`,
    `TauCeti.Probability.uniformOn_univ_pi` (TauCeti/Probability/Distributions/Uniform/Finite/Basic.lean).
  - `TauCeti.Probability.ncard_setOf_sum_sub_mean_ge_le_card_mul_exp` (…/Uniform/Finite/Hoeffding.lean).
- **Mathlib** (pinned):
  - Probability and independence: `ProbabilityTheory.uniformOn`, `IsProbabilityMeasure`,
    `Measure.map`, `prod`, `dirac`, `Measure.pi`; `IndepFun`, `iIndepFun`,
    `indepFun_iff_measure_inter_preimage_eq_mul`, `iIndepFun.indepFun_set`,
    `iIndepFun.indepFun_finset`, `iIndepFun_pi`, `iIndepFun_iff_map_fun_eq_pi_map`.
  - Total variation and kernels: `tvDist`, `etvDist`, `tvDist_self`, `tvDist_comm`,
    `tvDist_triangle`; `ProbabilityTheory.Kernel`, `IsMarkovKernel`.
  - Concentration: `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`,
    `hasSubgaussianMGF_of_mem_Icc`.
  - Information theory and real analysis: `InformationTheory.integral_llr_add_sub_measure_univ_nonneg`;
    `Real.binEntropy`, `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`,
    `Real.one_sub_inv_le_log_of_pos`.
  - Functions, permutations and residues: `Function.FactorsThrough`, `Function.factorsThrough_iff`;
    `Equiv.ofFiberEquiv`, `Equiv.Perm.exists_extending_pair`, `Equiv.Perm.viaEmbeddingHom`;
    `ZMod.valMinAbs`.

## Consumers

- **SmoothedRampStates, Part I** (#46670, board target): cites §§1, 2(a)–(d) (its Notation, "From
  QEP I") and uses §2(b), (c) in its §9 (tagged Gibbs channels).
- **SmoothedRampStates, Part II** (#46786, board target): cites §§1(a), (e), 2(a), (e), (f). Its
  Owned-elsewhere paragraph takes "the Gibbs laws and symmetric lifts of QuantitativeEquipartition".
- **Not yet filed:** the roadmap the filing calls "Gaussian flags under a change of covariance". It
  corresponds to the manuscript's §§4.6.2.3–4.6.2.7, the files of filed §6(a) under
  EllipticRank/Oscillator and RankCircuits/Leaf (Chill, Wall). No board target names it yet. When
  it is filed, its triage should cite this roadmap by section.
- **End goals named by the filing:** ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, through
  these consumers.
- Possible general consumers (none cites it yet): EntropyAndSourceCoding's Layer 3, through G1.
  Any roadmap needing the total variation of product measures, through G2.

## Sources

Every text below was read through the sources service; none is missing
(`packages/QuantitativeEquipartition/sources.toml`, checked with 0 problems).

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, commit 25d68c0,
  Apache-2.0, licence class author-page, certified. Keyed by EllipticRank/XTR/AEP/Bundle.lean.
  - Under lean/OAI/NumberTheory/RankCircuits/Leaf: Prob, ProbPi, RV, Entropy (vocabulary of §1),
    Channel (§1), Gibbs (§2), Fano, Mismatch, Sample, Shunt (§3).
  - Under lean/OAI/NumberTheory/EllipticRank/XTR/AEP: TV (§1(d6)), Couple (§3), Data, Sizing,
    Typical, Greedy, Harvest, Refine (§4), Bundle, Studio, Align (§5). Act is cited through
    RestrictionToSynchronizedIntervalsPartII §4(b).
  - Read at the same commit and checked against the filing: Bundle, Align, Data, Studio, Refine,
    Typical, Couple, TV (XTR/AEP) and Shunt, Gibbs, Mismatch (Leaf).
  - Machine-written and unrefereed. Consulted as text for definitions, statements and routes. Same
    key as in the family's other packages.
- **OAI26BSD**: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  December 19, 2026 edition, same repository and commit, author-page, certified. Printed pages
  equal page positions (running heads of pp. 178 and 179 checked). Compared only (filed §6(c)):
  - §4.6.2.1, the paragraph "Repetition and conditional entropy" (pp. 178–179);
  - Definition 4.49 (balanced reading, p. 178);
  - Example 4.50 (two balanced readings without a balanced joint partition, p. 178).
- Roadmaps: the suppliers above, on main, and RestrictionToSynchronizedIntervalsPartII's board brief.
- No book or paper is needed. The filed "written here" items have complete routes in the filing from
  Mathlib, the library and the cited sections: §3(c3), the constant in §3(d2), the identifications
  of §§1, 2(a), and §6(b). The design may add a textbook locator for G1 and G2 if it wants one
  (for instance from the works EntropyAndSourceCoding and MarkovChainMixing already record:
  Polyanskiy–Wu; Levin–Peres–Wilmer), fetched through the service.

## Risks

- **R1, a supplier that is a board design.** RestrictionToSynchronizedIntervalsPartII (#43244) is
  not merged and has no place in the merge order. It sits on a long internal (nonstandard) stack:
  HyperfiniteLengthCategories, RestrictionSpacesOfStations and others. A general roadmap that
  imports its §4(b) inherits that position in the merge order.
  - The design cites §4(b) by name and section, as the principles require.
  - If the merge order must put this roadmap earlier, ownership of the ordinary block action (a
    statement about sets, with no internal content) should move here, and that brief's §4(b) should
    cite it. That move needs agreement with the owner of that design, not a second copy.
- **R2, a library claim that fails at the pin (C2).** The filing's route for §1(d4), (d6) names a
  Tau Ceti declaration that the pinned library lacks. G2 and its route replace it.
- **R3, Fano's inequality at the pin (C4).** EntropyAndSourceCoding §1.3 is proved in a later
  Tau Ceti than the pinned one. The README cites the section, and no headline depends on it.
- **R4, vocabulary (C1).** Restating the collection's statements over Mathlib's measures, with its
  own `Prob`, `Indep` and `H` identified "written here", is the main formal cost of §1. A design that
  defined a second probability type or entropy would duplicate the library.
- **R5, constants (C7).** The explicit constants are tight in places. Two examples: 30q + 18 ≤ 100q
  in the route of §4(f), and B ≥ 2q⁸ in §4(c). The filing's Check states that each inequality,
  reduced to polynomials in q, has nonnegative coefficients in q − 1000. The design writes each
  one out.
- **R6, sources.** The library and the manuscript are machine-written and unrefereed. No statement
  rests on them: each has its own route from Mathlib, the library and the cited sections. They are
  cited for comparison and as locators. Both are legally readable (Apache-2.0 on the authors'
  repository). No text is missing.
