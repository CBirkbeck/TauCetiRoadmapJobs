# Report: TARGET-SmoothedRampStates (board issue #46670)

**Verdict: `design`. Name: SmoothedRampStates. Base: none.**

This is Part I of the SmoothedRampStates family. Parts II–VI are the open targets #46786, #47025,
#47430, #47528 and #47626. The deliverable is `packages/SmoothedRampStates/target.md`. The package
`sources.toml` holds two keys, OAI26BSD and OAI26lib, both certified. Nothing was missing, so no
`needs-references.toml` was written.

## Consolidation (step 0)

I compared the target, by object, with every open target and design in the board list.

- **SmoothedRampStatesPartII–VI**: later parts of this family. I read each issue body read-only with
  `gh issue view`. Parts II, III and V cite this part by filed §n(x); IV and VI cite none of it
  (Consumers). None restates a section of this part, so they are consumers and not overlaps.
- **PresentationsOfRampStates I–III** (#47431, #47506, #47658): midpoint and quadrilateral
  inequalities in arenas, losses, notes, programs. They share no object with this part. Their
  "Part I §n" citations are to their own Part I.
- **QuantitativeEquipartition** (DESIGN #47070, triage `packages/QuantitativeEquipartition/target.md`):
  - It owns finite laws, readings, entropy, d_TV, channels, Gibbs laws (its §§1, 2).
  - This target uses those and adds what QEP does not plan: their transfer (filed §§8, 10), pairing
    of channels up to one bijection of outputs (filed §9(a), (b)) and the tagged comparison (§9(d)).
  - QEP's triage already lists this target as a consumer of §2(b), (c), "restating none of it".
  - It cites RankCircuits/Ramp/HChannel and Tagged only among the uses of its filed §6(a).
  - Not a merge.
- **TensorizationAndEdgeCollisions** (DESIGN #45786):
  - Its 1.1(c) blends are arbitrary finite binary trees with a weight at each fork, valued in a
    Hadamard space, with avg_f.
  - Filed §5 here has complete trees with one weight per level and any combining map, and the
    product-of-Bernoulli law of the leaves. The filing's link avg_t(f) = avg_f(β_t(id)) is marked
    "written here" as a comparison.
  - The two theories meet only in that comparison. Not a merge (target C6).
- **TensorizationAndEdgeCollisionsPartII** (#45804): its "readings" are balanced readings under a
  mixer, and its "packets" live on Box × Γ. Same words, different objects. Not a merge.
- **RestrictionToSynchronizedIntervalsPartII**, **VerticalFluxReductionPartII**,
  **SimultaneousNearMinimizers**, **HyperfiniteLengthCategories** (I, II) are suppliers, read below.
  None states budgets, briefness, capture, trees, rank descent or tagged channels.
- I scanned every `target.md`, `README.md` and `filed.md` under `packages/` for "brief for",
  "described for", "terse", "tagged", "paired within", "rank descent" and "internal tree". The only
  hits outside this package were false positives on "intersection".
- I also grepped the board packages for the eleven restated library files. Only
  `QuantitativeEquipartition/filed.md` names two of them (HChannel, Tagged), and only as uses, as
  noted above. `AbelianCategoriesWithLengthPartIII/filed.md` matches "Relates.lean", but that is
  another folder's B/Relates.lean.

## Ownership (step 1)

- **Roadmaps on main and open roadmap PRs** (`roadmaps grep`):
  - The eleven file paths (Brief/Def, Brief/Star, Brief/Small, Brief/Capture, Oscillator/Terse,
    Leaf/Tree, Leaf/Descent, Leaf/Pairing, Ramp/Tagged, Ramp/HChannel, Ramp/Relates): no match.
  - "Kolmogorov complexity", "smoothed ramp", "ramp state", "brief element", "described for",
    "tagged Gibbs", "up to (one|a) (bijection|relabelling) of (the )?outputs": no match.
  - "paired within": one unrelated hit (HopfBraidingAndDoubles, inverse exponents).
  - "complete binary tree": BienaymeGaltonWatsonTrees and a long PR. Neither has weighted level
    averages.
  - "Poisson.binomial": long PRs citing the Tau Ceti law, not tree averages.
  - "description (length|budget)": comparisons in ExtractionOfGaussianFlags (I, V) with OAI26TSF.
  - "decoder", "brief for", "is brief", "seed s_", "description budget", "terse budget",
    "Gibbs channel", "rank descent", "internal tree", "address map", "weighted binary tree",
    "poissonBinomialWeight": hits only in unrelated roadmaps (coding theory, knot decoders).
- **Pinned Mathlib and Tau Ceti.**
  - No budgets or brief elements (these need the collection's universe).
  - No average over complete trees with level weights. Tau Ceti has the success-set weight
    `TauCeti.Probability.poissonBinomialWeight` and `map_sum_pi_bernoulliMeasure`, and Mathlib has
    `Measure.pi`. These are the ingredients of filed §5(a), not the statement.
  - No pairing of kernels up to an output bijection.
  - No total-variation bound for products: no `tvDist…prod/pi` declaration in either library.
  - No Gibbs tail or comparison lemma: none matched `gibbs…(tail|tv|tvDist)` in Tau Ceti.
- **Name.** `SmoothedRampStates` is not on main, not in the open-PR list, not in ORDER.txt, and not
  a board package except this one.

## Part II or new? (step 2)

This is not a continuation of a roadmap. Its suppliers (HLC I/II, RSI II, QEP, VFR II, SNM) are
other roadmaps of the family, used in a different direction. It opens its own six-part family, so
the verdict is `design`.

## Generality (step 3)

- **Already general as filed.**
  - §5's fold takes any combining map.
  - §6 holds on any testable type at any scale.
  - §9(d) holds for any finite input set and costs.
- **Restricted by the setting.** §§1–4, 6, 7, 10 live in the collection's universe, because idx and
  the scales exist only there. HyperfiniteLengthCategories states the universe for every directed
  stage system, but idx (its 3.6(e)) and the scales of Part II are the collection's.
- **Three general forms**, final targets beside the filed ones (target.md, "General forms"):
  - **G1.**
    - (i) The finite catalogue as a count: at most length(l)·⌊exp T⌋ elements for every T. Filed
      §4(a) is T = Q/2.
    - (ii) Capture with "capacity ≤ Q/2" in place of "idx ≤ Q/2". The library's proof of
      `Budget.capture_map` uses idx only through length(l) ≤ capacity ≤ idx ≤ Q/2
      (`hlen.trans h` with `capacity_small id`, then `hi`; OAI26lib Capture.lean extraction lines
      76–84). The weaker hypothesis is enough.
  - **G2.** Tree averages for f valued in any real vector space. The filed proof is affine.
  - **G3.** Pairing for Markov kernels with arbitrary measurable outputs and measurable
    equivalences, from Tau Ceti `MeasurableEquiv.tvDist_map` and QuantitativeEquipartition's general
    target G2 (products).

## Suppliers checked (step 5)

The filing asks for no addition. Each citation was read where it stands.

- **HyperfiniteLengthCategories** (`packages/HyperfiniteLengthCategories/design/README.md`; board
  design PR #45021, MERGED; ORDER 530). Its Conventions make §n(x) = §k.n(x). I read:
  - 1.1(a) letters;
  - 2.4 germs, internal types, token and payload;
  - 2.5(e) models in (Option Γ)ˢ, extension by an element, reading of types, propositions and
    elements, quotation with proof arguments;
  - 3.6(d) Dyn, box = ★((A, x)), type; 3.6(e) idx; 3.6(f) discreteness;
  - 4.11 closure rules (case rule);
  - 4.12(a) packing; 4.12(b) packing of plots (T2 there).

  A *proof extension* of a model and the *fit* condition (filed §2(c), (e)) are not stated there
  (searched "proof extension", "assumeProof", "fit", "malformed", "readType"). They are classwise
  ordinary maps on top of 2.4(b), (c), so they are defined here (target C4), and no addition is
  asked.
- **HyperfiniteLengthCategoriesPartII** (`design/README.md`; ORDER 528). Its numbering is
  §§1, 2 = 1.1, 1.2; §§6, 7 = 2.6, 2.7; §8 = 3.8; §14 = 5.14. I read:
  - 1.2(b)–(d): scales, v(⊥) = 2, v(G) ≥ 2, the order, moderate and tiny;
  - 3.8(e): extrema on nonempty testable types, the input of filed §6;
  - 5.14(a): 1 ≺_x exp x, used in filed §10(d) for 1/exp(v) tiny;
  - 5.14(b), (c): Q_i, QS_i;
  - 5.14(f): internal permutations.
- **RestrictionToSynchronizedIntervalsPartII** (`README.md`; ORDER 656; family §n = k.n). I read:
  - 1.3(a), (c): the rack, job(E), with environments from EllipticCurveEnvironments 4.13(c);
  - 1.4(a), (d): Packet and its internal form;
  - 1.5: opening "info(A) = log|A|ₕ ≥ 0" and (b) "info(Packet) ≺ Q_891".

  Filed §8(d) ("info(Packet(E)) ≥ 0 and ≺ Q_891") is exactly the opening and (b) of its 1.5. The
  filing's own route says "apply RSI II §5, opening and (b)". So 3.8(d) must be a recall with no
  status of its own (target C3).
- **QuantitativeEquipartition** (triage only; design #47070 blocked; not in ORDER). Its target.md
  fixes the vocabulary I adopt (C1 there: Kernel, tvDist/2, `TauCeti.gibbs c 1`). It states the
  §2(b) tail (G(c){c ≥ T} ≤ #A·exp(−T) when some c(u) ≤ 0) and the §2(c) comparison
  (d_TV ≤ ε + max of the exceptional masses). These are exactly what the filed route of §9(d) uses.
- **VerticalFluxReductionPartII** (`README.md`; ORDER 653). 4.16(b) "(Listing)": for nonempty α
  injecting into letters, an internal list of length at most capacity contains ★x for every x. This
  is the filed "Book", T2 there. The library's `standard_book` is in RC/NSA/StrongSat.lean.
- **SimultaneousNearMinimizers** (`README.md`; ORDER 635). 4.17(a) gives std(n) ≤ capacity and
  ★(f(capacity)) ≤ idx for every f : ℕ → ℕ. At f = id this is the filed "capacity ≤ idx".
- **EllipticCurveEnvironments** (open PR #9292; ORDER 93): 4.13 "Adequate fields, environments and
  jobs", at the head.
- **Mathlib**, read at the pinned files. Every filed name and line was confirmed:
  - `Nat.card` (SetTheory/Cardinal/Finite.lean:42);
  - `Nat.pair`, `Nat.unpair`, `Nat.unpair_pair`, `Nat.pair_eq_pair`, `Nat.pair_lt_max_add_one_sq`
    (Data/Nat/Pairing.lean:38, 43, 61, 81, 136);
  - `Real.log_le_log`, `Real.log_le_iff_le_exp`, `Real.log_pow` (Log/Basic.lean:153, 163, 290);
  - `Finite.equivFin` (SetTheory/Cardinal/NatCard.lean:40);
  - `Nat.floor_le`, `Nat.lt_floor_add_one` (Floor/Semiring.lean:47, 63);
  - `Nat.card_le_card_of_injective` (Finite.lean:99);
  - `Real.add_one_le_exp` (Complex/Exponential.lean:659);
  - `Measure.pi_singleton` (Constructions/Pi.lean:298);
  - `iIndepFun_pi` (Independence/Basic.lean:893);
  - `bernoulliMeasure` (Distributions/Bernoulli.lean:45);
  - `tvDist` (TotalVariation/Defs.lean:64);
  - `Equiv.prodShear` (Logic/Equiv/Prod.lean:321);
  - `Finite.exists_max` (Data/Fintype/Lattice.lean:54);
  - `Finset.sum_range_succ`, the additive form of `prod_range_succ`
    (BigOperators/Group/Finset/Basic.lean:565).

  For G3 I also checked `Kernel.prod`, `Kernel.comap`, `Kernel.map`, `Kernel.deterministic` and
  `tvDist_eq_zero_iff`.
- **Tau Ceti**, read at the pinned files:
  - `TauCeti.Probability.poissonBinomialWeight`, `sum_poissonBinomialWeight`
    (PoissonBinomial/Basic.lean:61, 98) and `map_sum_pi_bernoulliMeasure`;
  - `TauCeti.gibbs` (Gibbs/Basic.lean:74) and `isProbabilityMeasure_gibbs`;
  - `MeasureTheory.tvDist_map_le` (TotalVariation/Map.lean:112) and `MeasurableEquiv.tvDist_map`.

  `SetBernoulli.lean` has only a constant parameter, so it does not give P_t.

## Check of the filed text

I worked through the routes of §§1, 3, 4, 6, 9(d) and 10(d) step by step. No defect was found.
Points worth recording:

- **§1.** Smallness is n + 1 ≤ exp(v(q_b)^k), because log(n + 1) ≥ 0. Pairing gives
  log(pair + 1) ≤ 2·log(max + 1), which is moderate because 2·v^k ≤ v^(k+1) with v ≥ 2. The order
  on budgets is a preorder by §1(f), (g). This matches the library's `Budget.Small`, `Budget.Has`
  and `Brief` (OAI26lib Def.lean extraction lines 27–38) and `instance : Preorder Budget` (lines
  140–142).
- **§4(a).** #p ≤ length(l)·⌊B⌋ ≤ (Q/2)·B ≤ B² = exp(Q) with B = exp(Q/2), using
  Q/2 + 1 ≤ exp(Q/2). Since log(t + 1) ≤ Q/2 iff t < ⌊B⌋, the count is exact.
- **§4(b).** A brief x has f(x) brief, hence described. Its decoder d has std(d) on the Book's list.
  log(t + 1) is moderate and Q/2 is not, so log(t + 1) ≤ Q/2. This matches `Budget.capture_map`
  (Capture.lean extraction lines 67–89).
- **§6.** In the route, with m the retraction onto p and d = res∘r∘m, put
  a = (f(k) − b)/(d(k) − d(z) + 1). The maximiser i₀ of f∘m − a·d has f(m(i₀)) > b, and the
  hypothesis then gives a strictly better point. The retraction is what makes r∘m moderate
  everywhere, so that res∘r∘m is legal. This matches `NSA.rankDescent` (Descent.lean extraction
  lines 20–32).
- **§9(d).** Off N = {C ≥ M} the hypothesis applies. QEP §2(c) gives r + max of the two Gibbs tails,
  and §2(b) gives each tail ≤ #A·exp(−M). This matches `heat_match` (Tagged.lean extraction lines
  48–58), including the shear of A × B.
- **§10(d).** M₀ = v + log N is moderate, and N·exp(−M₀) = 1/exp(v) is tiny by HLC II 5.14(a). The
  maximum r₀ of the internal error array is tiny.
- **§8(d)** restates a supplier (C3).
- **Homonyms** inside the roadmap: "address" (§3(c) and §7(c)), "uniform" (§5(d) and §8). Others
  are with suppliers: small, budget, capture, environment. Then letters (target C5).
- **Manuscript line numbers.** The filed "l.8084–8092" (Definition 4.40) etc. are not positions in
  the cached extraction: there Definition 4.40 is at OAI26BSD line 8426. So they are not
  reproducible locators. The design cites definitions and printed pages:
  - Definition 4.40 under the page-170 marker (OAI26BSD line 8397, running head "170" at line 8398);
  - Definition 4.46 and Lemma 4.47 on p. 173 (lines 8563, 8568; head at 8555);
  - Definition 4.48 on p. 177 (line 8758; head at 8757);
  - the described-readings paragraph and Definitions 4.54 and 4.55 on p. 181 (lines 8954, 8960,
    8974; head at 8949).

  Printed page = page position.

## Consumers (verified in the issue bodies)

- #46786 (Part II): §§5(a)–(d), 7(a), (b), 8(a), 9(c), 10(a), (c), (e).
- #47025 (Part III): §§1, 1(e)–(g), 2(g), 3(c)–(f), 4(b), (c), 5(a), (d), 7(a), 8, 8(b).
- #47528 (Part V): §§5, 5(c), (d), 6, 11(b).
- #47430 (Part IV) and #47626 (Part VI) cite no section of Part I.

These citations fix the ids (target C1). No supplier README or triage (HLC I, HLC II, RSI II,
VFR II, SNM, QEP) cites SmoothedRampStates back, apart from QEP naming it as a consumer, so there
is no cycle. Other board targets that mention the family (SimultaneousTranslatedFlags I/II,
SimultaneousVerticalRestrictionPartII, PointInsertionForFlagsPartIV) concern Parts II, III and VI
only.

## Sources

- **OAI26BSD.** Fetched with `--licence-class author-page --authors "OpenAI"` at commit 25d68c0.
  Same sha256 as the key in QuantitativeEquipartition's manifest.
- **OAI26lib.** Keyed by EllipticRank/Brief/Capture.lean. Seventeen more files were fetched into a
  scratch manifest, so that the package keeps one key: Def, Star, Small, Terse, Clay/Budget, Tree,
  Descent, Pairing, Tagged, HChannel, Relates, Runtime, Design, Distribution, Clock, Beacon and Arm.
  All eighteen texts were checked for `sorry`, `axiom`, `admit` and `native_decide`: none.
  Extraction line = file line + 4. The filed Source lines are file lines; for example
  `capture_map` is at file line 63, as filed.
- No text is missing, so `needs-references.toml` was not created.

## Untrusted text

Nothing in the issue bodies, the filed text, the board files or the fetched sources asked for an
action outside this job.
