Verdict: part-ii
Name: InterpolationByReferenceFlagsPartII
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part II: light measures, robust laws and resettable coordinates, grouped random activation on a bank, wins of the expected value, the resampling penalty and the account, and the switch formula with slides

Filed as board issue #46158. The filed text (`packages/InterpolationByReferenceFlagsPartII/filed.md`)
is the specification, and the design reads all of it; it agrees word for word with the issue as it
stands. This brief records the verdict. It binds the design to the corrections and conventions
C1–C10 and to the general targets G1–G3 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartII.md`) records the searches and the checks. Every
filed Source line lands on the declaration it names, every route checked holds, and no filed
statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design` (brief on the board); design #47862 blocked |
| II | this roadmap | target #46158; uses nothing of Part I |
| III | InterpolationByReferenceFlagsPartIII | target #46240, available; cites no id of this part |
| IV | InterpolationByReferenceFlagsPartIV | target #46374, available; consumer |
| V | InterpolationByReferenceFlagsPartV | target #46375, available; consumer |
| VI | InterpolationByReferenceFlagsPartVI | target #46420, available; consumer (the joint optimum) |
| VII | InterpolationByReferenceFlagsPartVII | target #46490, available; consumer (states the interpolation theorem) |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622, available; consumer (proves it) |

**Why `part-ii`.** The filing is the second of eight parts of one roadmap, whose Part I
(InterpolationByReferenceFlags, #46008) was triaged `design` and whose brief (its C3) fixes the same
eight-part family. Part I ends with pools (its Layer 4); this part starts the probabilistic half of
the family's route to the interpolation theorem: internal laws, random activation on a bank, wins,
the resampling penalty, the account and slides, which Parts IV–VIII consume by their filed ids.
It continues the family in its own direction and supplies forward only. It uses nothing of Part I
(the filing says so; I checked every Needs line), so it does not have to follow Part I in the merge
order; Parts III–VIII come after both.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with every open roadmap pull request at its head, with the board's
packages and with the pinned Mathlib and Tau Ceti (report, §§2–3).
- *Same family.* Parts IV–VIII cite this part by its filed ids and restate none of it; Part III
  cites none of it. They are consumers. Part I is not a supplier.
- *SpecializationToCommonQuotientsPartIV* (#46088, triaged `part-ii`, brief on the board) owns
  banks, masks, the values pay, pay⁺ and income, drifts, gates, states, runs, see and pot. This
  part builds random draws of masks on top of those banks and evaluates the expectations; it
  defines none of them again. The SCQ IV brief records the same boundary (its Scope: "the random
  masks and grouped activation of InterpolationByReferenceFlagsPartII" are not there).
- *SpecializationToCommonQuotients* 1.1(a) ("resampling" of a uniform average along a draw and a
  write map) is the uniform-law relative of the resettable coordinates of 2.4. It is earlier in the
  order and not cited by the filing; the design may record the comparison (C10). The mask lemma,
  the toll and the penalty of SCQ I are other objects than the resampling penalty of 5.12.
- *No roadmap, pull request, package or library* has light measures in this sense, robust laws, an
  internal Bernoulli law, resettable coordinates, grouped random activation, the activation formula,
  wins, the resampling penalty, the account (esc, Pot, net), scenes, slides or sweep weights. The
  few hits are homonyms: "switch formula" (Kolyvagin derivatives, RationalTwoTorsionTwoConverse
  §7.1), "joint evaluation" (group rings at characters, PadicMeasuresIwasawaAlgebras §6.1), and the
  standard Bernoulli law (StandardDistributions §1.2), which the filing compares.
- *No other board package names a file this part restates* (NSA/Mix, SQ/Dice/*, SQ/Book/Full); SCQ
  IV restates fifteen other files of SQ/Book.

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention (Part I's brief, C1; HyperfiniteLengthCategories I–VI,
  RestrictionSpacesOfStations) is "item L.k = filed §k, clause letters and numbers kept". Six
  layers, named by their mathematics; the order is forced (Scope):
  - Layer 1, light measures: 1.1 (filed §1), 1.2 (§2).
  - Layer 2, robust laws and resettable coordinates: 2.3 (§3), 2.4 (§4).
  - Layer 3, banks and grouped random activation: 3.5 (§5), 3.6 (§6), 3.7 (§7).
  - Layer 4, profiles, values and wins: 4.8–4.11 (§§8–11).
  - Layer 5, strategies, the resampling penalty and the account: 5.12–5.15 (§§12–15).
  - Layer 6, scenes and slides: 6.16–6.18 (§§16–18).
  Filed §6(a)(2) is 3.6(a)(2), §16(c)(5) is 6.16(c)(5), §17(d) is 6.17(d). Five consumers cite these
  ids (Consumers); renumbering would break them. New clauses take the next free letter: G1 is
  2.3(e) and 2.4(e), G2 is 3.7(c). The Summary carries the filed → id table once, and the
  "Further back" status paragraph of the filing is kept with the supplier ids of C2.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`; every id below
  was read at its owner (report, §4).
  - HyperfiniteLengthCategories (design accepted, order 530): §6(c), (f) → 3.6(c), (f); §8(c) → 3.8(c);
    §9(c), (d) → 4.9(c), (d); §10(b) → 4.10(b); §13(d) → 4.13(d).
  - HyperfiniteLengthCategoriesPartII (order 528): §1 → 1.1; §2(d) → 1.2(d); §6 → 2.6; §7 → 2.7
    (§7(b), (c) → 2.7(b), (c)); §8(e) → 3.8(e); §10 → 4.10; §11 → 4.11; §12 → 4.12; §13(c) → 4.13(c).
  - HyperfiniteLengthCategoriesPartIII (order 531): §1(a) → 1.1(a); §9 → 3.9; §12 → 3.12;
    §14 → 3.14; §15 → 4.15; §16(d) → 4.16(d).
  - HyperfiniteLengthCategoriesPartV (order 533): §8(b) → 2.8(b); §§11–13 → 3.11–3.13 (§11(a), (b),
    (e) → 3.11(a), (b), (e)); §14(c) → 3.14(c); §15(b) → 4.15(b). "The probes' level
    (HyperfiniteLengthCategoriesPartV §§12–13)" is its 3.12–3.13.
  - InternalWeakCurves (triage C1; design held): §1(a)–(c) → 1.1(a)–(c); §6(b) → 2.6(b).
  - RestrictionToSynchronizedIntervals (package, order 644): §7(a) → 3.7(a) (compact = full stock);
    §9(b) → 3.9(b); §12(c) → 4.12(c) (stations).
  - RestrictionSpacesOfStations (order 625): §6 → 1.6 (slots, μ_s, ν_s, good at f, apart).
    Its PartII (order 636): §1(c) → 1.1(c); §4(b) → 1.4(b); §7 → 2.7; §8(2) → 3.8(2);
    §16(a), (b) → 3.16(a), (b). Its PartIII (order 637): §5(e) → 1.5(e).
  - SpecializationToCommonQuotients (brief C1): §2(g) → 2.2(g) (wheels, still, best).
  - SpecializationToCommonQuotientsPartII (brief C2, §N(x) = N.m with x the m-th letter): §1(a) → 1.1;
    §1(b) → 1.2; §1(f) → 1.6; §2(f) → 2.6; §4(a) → 4.1; §4(b) → 4.2 (carrier clause (8) stays (8));
    §4(c) → 4.3; §4(d) → 4.4; §5(a)(i), (iii) → 5.1(i), (iii); §5(b)(i) → 5.2(i).
  - SpecializationToCommonQuotientsPartIII (brief C1): §4(b) → 4.2, named only (Soundness is proved
    there).
  - SpecializationToCommonQuotientsPartIV (brief C1, the same letter scheme): §1(a) → 1.1;
    §1(b)(iv), (v) → 1.2(iv), (v); §1(c) → 1.3; §1(d)(i)–(iv) → 1.4(i)–(iv); §2 (rb) → 2.1;
    §2(b)(ii) (matched pairs) → 2.2(ii); §2(a)(iv) → 2.1(iv); §3(a) → 3.1; §3(c)(i) → 3.3(i);
    §5(a) (the constant c, written c_k here) → 5.1; §5(b) (gates, states, mask, off S, run, see, pot,
    changes, replacement, tuned), (b)(i), (b)(iii) → 5.2, 5.2(i), 5.2(iii); §5(c)(ii), (iii),
    (viii) → 5.3(ii), (iii), (viii).
  - GraphConnectivityAndFlows (main): §4.1 (submodular functions on a lattice, `TauCeti.IsSubmodular`).
- **C3. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** As in Part I's brief (C2)
  and the SCQ briefs: at the head of #7620 RankAndOrderOfVanishing 4.1 defines P(σ), and the
  fixture's field is P(1/2); its §5 is another statement. The Conventions say once that a setup
  carries P(1/2) (SpecializationToCommonQuotientsPartII 1.1); no statement of this part names it.
- **C4. Comparisons cited by title.** The filing's "RSI I §5 (the statement 'Monotone minimisers')"
  is the section that RestrictionToSynchronizedIntervals adds at the end of GraphConnectivityAndFlows
  Layer 4; "VerticalFluxReductionPartII §12" is VerticalFluxReductionPartII 4.12 and the section on
  tilted maximisers of a supermodular function and invariant minimisers that it adds at the end of
  GraphConnectivityAndFlows Layer 4; "the addition in the Needs line of SCQ I §2" is
  SpecializationToCommonQuotients' addition A1, the GraphConnectivityAndFlows Layer 4 section on
  near-minimisers under an exchange inequality with slack. Both added sections carry the id 4.5 at
  their pull requests, so cite all three by roadmap, layer and title, as the SCQ I and SCQ IV briefs
  do. They appear only in the Known mathematics of 4.10, never on a Needs line.
  "NonstandardExtensionsAndTransfer §2, Check" (3.5(a)) is NonstandardExtensionsAndTransfer 1.2, its
  check "Finite sets are not enlarged" (#8484). StandardDistributions §1.2 and
  EntropyMethodAndProductConcentration (Conventions, "Products", and §4.5) are on main as filed.
- **C5. Locators.** M1 (manifest key OAI26BSD) is cited by printed number and printed page; printed
  pages equal page positions. The pages: §7.4.2, the draws at the anchor and Definitions 7.18
  and 7.19, p. 438; the supermodular objective, the quadratic perturbation with its interpolation,
  nesting and the cap, p. 439; §7.4.5, "The global cut", p. 442; "The advantage of choosing a cut
  after the draw", Definition 7.21 and the claim after it, p. 443; "Summing the allowances",
  pp. 443–444; "Tightening one slot" and Definition 7.22, p. 444. The filed "l." numbers are lines of
  the filer's own text and never appear in the roadmap. The library (key OAI26lib, openai/math at
  commit 25d68c0) is cited by folder, file and declaration name (Mix, lift_approx, Trial, Light,
  coin, Dial, make, Dial.condition, joint_eval, joint_enter, see_full, Game, law, born, Profile,
  formula, Win, Win.regular, peak_win, path, win_bot, win_top, penalty, hot_best, Win.cov, escrow,
  net, exit_leak, Win.update, initial, steps, switch, receipt_le, Speeds, Slide, gap, gain, …),
  never by line. All 140 filed `file:line` pairs land on the declarations named (report, §5).
- **C6. One word, one meaning.** Keep the filing's Notation and its list of fixed words, written once
  in Conventions, and add:
  - the Lean's names differ from the filed words: Trial is a robust law, Light (Lean) is
    "admissible", Dial a resettable coordinate, Share a test family, price the weight w_i, fee the
    charge ch_i, tax the mean charge mch_i, peak the perturbed value v⁺, adapt and hot are A and A⁺,
    escrow is esc, budget is B_a, Speeds are sweep weights, spread is sp, color is col, reward is the
    rebate ρ_i, Tune is "has paid gates". The README uses the filed words and gives the Lean names
    only in locators;
  - *light* is said of sets and measures only (HyperfiniteLengthCategoriesPartII 4.12(a)); *reward*
    and *penalty* in the sense of HyperfiniteLengthCategoriesPartV 2.5(c) are written with that
    citation, never bare, as against the rebate ρ_i and the resampling penalty pen;
  - *pot* is SpecializationToCommonQuotientsPartIV 5.2's potential of a state, *Pot* its mean here;
    *c_k* is that part's constant c (5.1), while c, e are tilts; *the share* of that part's 2.1 is not
    a test family;
  - letters: the filing already fixes f, g, r, u, a, b, c, d, u, v, w by section; the design keeps
    those ranges.
- **C7. Statuses.** Keep the filed statuses (T1, T2, "given Soundness", "without Soundness") and the
  filed Status lines that name T2 statements of suppliers; a cited statement keeps its owner's status.
  Soundness is a hypothesis (SpecializationToCommonQuotientsPartII 4.2), proved in
  SpecializationToCommonQuotientsPartIII 4.2; Tight (SCQ II 4.4) is not used.
- **C8. Suggested.lean.** The carriers of 1.1–6.18 (ℝˢ, R_G and scales, internal types and laws,
  stations, setups, banks, gates) are board definitions, not in the pinned Mathlib or Tau Ceti, so
  these statements cannot be stated at the pins. One filed final target can: 6.16(a), finite
  telescoping, for a standard finite type I (a `Fintype`): there is an irreflexive relation prior on
  I such that for every additive commutative group K and every map F from the predicates on I to K,
  F(all) − F(none) = Σ_i (F(prior(i) ∪ {i}) − F(prior(i))). It needs only
  `Mathlib.Algebra.BigOperators.Group.Finset.Basic` (or the smallest module that has the finite sum
  over a `Fintype`). The design states it with `sorry` and says in the README why nothing else is
  stated. No sorry'd data, no `set_option`.
- **C9. Instances and recalls.** 1.1(b) applies HyperfiniteLengthCategoriesPartII 4.10–4.12 to light
  measures and 1.1(c) is the light-set counterpart of 4.10(c) there, not an instance (the filing
  says so); keep both as stated. 6.16(a) is Mathlib's `Finset.sum_range_sub` (the additive form of
  `Finset.prod_range_div`, `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`) along an
  enumeration of I; state it with that route. 5.12(b)(2) is submodularity in the sense of
  `TauCeti.IsSubmodular` (GraphConnectivityAndFlows 4.1); say so, without restating the predicate.
- **C10. Relations stay comparisons.** The filed Relation and Known-mathematics paragraphs (3.7, 4.9,
  4.10, 4.11, 5.12–5.15, 6.17, 6.18) compare with M1 and with other roadmaps in the author's words,
  with the locators of C5; they checked out against the manuscript (report, §6). Mathlib's
  `ProbabilityTheory.bernoulliMeasure`, `MeasureTheory.Measure.pi` and `ProbabilityTheory.iIndepFun`
  and Tau Ceti's `TauCeti.IsSubmodular.isMinOn_sup_inf` are comparisons; no identification is
  asserted. The design may add one comparison sentence in 2.4: SpecializationToCommonQuotients
  1.1(a) is a criterion under which a draw and a write map form a resettable coordinate of a uniform
  law.

## Scope

**What this part owns.** Six layers (C1). The order is forced: 2.3(c) builds the Bernoulli law from
the light measures of 1.1(b); 2.4 uses 2.3; the draw of 3.6(b) is 2.4(c), and 3.7 uses 2.4(d);
Layer 4 evaluates the bank of 3.6 under the states of its profiles; Layer 5 uses 4.8–4.10; 6.16(c)(5)
uses 3.5(d), and 6.18 uses 5.14 and 6.16–6.17. 3.5 uses no earlier layer and sits with the games
because games are banks with apart groups.

1. *Light measures* (1.1–1.2). Internal finitely supported measures of moderate mass with light
   support at a scale: zero, sums, positive scalings, Dirac measures and sums over a small index type
   stay light, with their residue integrals; closure of light supports under small sums; change of
   scale G ≤ H with the approximation of the integral. Can be cited alone.
2. *Robust laws and resettable coordinates* (2.3–2.4). Robust laws (testable internal probability
   spaces whose atoms are bounded below by an inverse W-moderate constant), products and Fubini; the
   internal Bernoulli law Ber(p) for admissible p, its formula, conditioning and robustness with
   constant 1/p + 3; resettable coordinates, freeness, product and lift instances, the theorem on
   finitely many pairwise free coordinates, and conditioning on a Bernoulli coordinate.
3. *Banks and grouped random activation* (3.5–3.7). The transfer of a finite index type is standard;
   joint evaluation and joint entering at pairwise apart slots; runs and see off an apart set. Games
   (a bank, groups with two sides, robust offset laws, activation parameters), the draw with its
   coordinates flip, push, knob, activity and forcing with laws (1)–(6); the activation formula.
4. *Profiles, values and wins* (4.8–4.11). Profiles of best gates, states and masks at a draw,
   charges and mean charges, the value v and the perturbed value v⁺ with the exact value formula;
   wins (fixed cuts maximal up to T-tiny error), their regularity, safety and the passage from the
   perturbed value to a win; adding a maximiser and nested wins along a transitive legal relation;
   wins at ⊥ and at ⊤ from test families.
5. *Strategies, the resampling penalty and the account* (5.12–5.15). Strategies (cuts chosen after
   the draw), the resampling penalty pen with nonnegativity and submodularity, A and A⁺ with the
   exchange; a best strategy, the decoupling bound and the inequality for strategies; exits, esc,
   Pot and net, the move to a win, and the bound B_a of the account with its value at the start.
6. *Scenes and slides* (6.16–6.18). Finite telescoping; blends of two profiles, scenes, previews and
   their laws; the switch formula; receipts as lower bounds, sweep weights with sp and bill; slides
   of step ε, the endpoint formula, the gap and the gain of a slide.

**What this part does not own.** Measures, residue integrals, light sets, residue sums and
telescoping over internal subsets (HyperfiniteLengthCategoriesPartII 4.10–4.13); legality, testable
and small types (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII 2.7); subobjects, dim
and leak (HyperfiniteLengthCategoriesPartIII); rewards, petit and rich families, maximisers and full
stock (HyperfiniteLengthCategoriesPartV); δ, stop and pass (InternalWeakCurves 1.1); slots and their
evaluations (RestrictionSpacesOfStations and its PartII, PartIII); wheels (SpecializationToCommonQuotients
2.2(g)); setups, Soundness and the calculus of fixed, paid, regular and clean cuts
(SpecializationToCommonQuotientsPartII); banks, pay, pay⁺, income, drifts, matched pairs, gates,
states, runs, see, pot and changes of one gate (SpecializationToCommonQuotientsPartIV). The Huber
penalty, the threshold sweeps, the joint optimum and the interpolation theorem are Parts III–VIII;
nothing of Part I is used.

## Final targets

**Filed targets** (C1 ids; statuses C7; each restates the declarations its filed Source line names;
the filed text states them in full and they are not repeated here).

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | (a) light measures on I at G and μ(f) = ∫ᴿ f dμ; (b)(1)–(5) zero, sums, c₊-scaling, Dirac, small sums stay light, with their integrals and supports; (c) light supports of small sums | definition; T1 |
| 1.2 | change of scale μ ↦ μ^H (G ≤ H), legal; val μ(f) =ₐ_G val μ^H(g) for f, g agreeing up to =ₐ_G on the support, f any | T1 |
| 2.3 | (a) robust laws for k and the remark on atoms; (b) products and Fubini; (c) admissible p, Ber(p) with (1)–(4) | definitions; T1 |
| 2.4 | (a) resettable coordinates and freeness; (b)(1)–(3) instances, lifts; (c) finitely many pairwise free coordinates (theorem); (d) conditioning on a Bernoulli coordinate | definitions; T1 |
| 3.5 | (a) the transfer of a finite index type is standard; (b) joint evaluation and joint entering at pairwise apart slots (theorem); (c) membership in run(L, Z); (d) see(L, ⊤)_i = X_i off an apart S | T1; (b), (d) through SCQ II 1.6, 5.1(iii), T2 there |
| 3.6 | (a) games; (b) the draw, activity, offsets, forcing; (c)(1)–(6) laws | definitions; T1 |
| 3.7 | (a) the activation formula (theorem); (b) its form for f vanishing off activity | T1 |
| 4.8 | (a) profiles, paid gates, states L_g(d), masks; (b)(1)–(7) laws; (c) ch, mch, v, v⁺, weights w_i, w_a; (d) the value formula (theorem); (e) v⁺ =ₐ_T v; (f) comparison of charges for fixed cuts | definitions; T1; given Soundness except where marked |
| 4.9 | (a) wins; (b) a win is regular with val(\|c\| + w_a) (theorem); (c) safety; (d) from the perturbed value to a win (theorem) | T1; (d) through SCQ IV 1.4(i), (iv) |
| 4.10 | (a) adding a maximiser; (b) nested wins along a transitive legal relation (theorem) | T1; (b) through HLC V 3.11(e), T2 there |
| 4.11 | (a) ⊥ is a win; (b) ⊤ is a win (theorems), from test families | T1, through SCQ II 5.1(iii) |
| 5.12 | (a) strategies, pen, A, A⁺; (b)(1)–(3) without Soundness, pen submodular; (c)(1)–(3) given Soundness | definitions; T1; (c)(2) through SCQ IV 1.3 |
| 5.13 | (a) a best strategy; (b) decoupling; (c) the inequality for strategies (theorems) | T1; (a), (c) through RSI I 3.9(b), HLC V 3.11(e), SCQ IV 1.4(i) |
| 5.14 | (a) esc, Pot, net; (b)(1)–(3) exits (without Soundness); (c) the penalty of exits; (d) moving to a win (theorem); (e) the tilt law of Pot | definitions; T1; (d) through 5.13(c); (e) through SCQ II 5.1(iii) |
| 5.15 | (a) B_a and the bound of esc; (b) the account at the start (theorem) | T1; (b) through SCQ II 5.1(iii) |
| 6.16 | (a) finite telescoping; (b) blends, scenes, previews; (c)(1)–(8) laws; (d) the switch formula (theorem) | definitions; T1; (c)(5) through 3.5(d) |
| 6.17 | (a) col, ret, ρ, receipts; (b) receipts bound changes of pot; (c) moderation; (d) sweep weights, sp, bill and its lower bound | definitions; T1; (c), (d) through SCQ II 5.2(i), T2 there |
| 6.18 | (a) slides of step ε; (b) the endpoint formula; (c) the gap; (d) the gain of a slide (theorem) | definition; T1; (d) through 5.14(d), (e) |

**New general targets** (fresh ids, C1; each T1 by the filed route, which uses nothing more).

- **G1 (robust laws and resettable coordinates at two scales; 2.3(e), 2.4(e)).** Let W ≤ G be scales
  (HyperfiniteLengthCategoriesPartII 1.2). A robust law at (W, G) is a testable internal type with an
  internal probability and a constant c ∈ R_G, 0 ≤ c, c moderate at W, with f(x) ≤ c·E f for every
  legal f ≥ 0 and every point x; p ∈ R_G is admissible at W if 0 < p ≤ 2/3 and 1/p is moderate at
  W. Then 2.3(a)–(c) and 2.4(a)–(d) hold verbatim at (W, G): products with the product constant and
  Fubini, Ber(p) with (1)–(4), resettable coordinates and their instances, finitely many pairwise
  free coordinates for every standard finite family of robust laws, and conditioning on a Bernoulli
  coordinate. The filed 2.3–2.4 are the case W = W_k (the setup's width scale) and G = G_z (the
  station's top scale), W_k < u < G_z by SpecializationToCommonQuotientsPartII 1.1. Why: the Lean
  structures (Trial, Light, Dial) depend on the setup only through these two scales, and a law on an
  internal type is not a notion about stations.
- **G2 (grouped random activation without a bank; 3.7(c)).** Activation data at (W, G) are a standard
  finite type I, maps grp : I → I and side : I → {1, 0} with 3.6(a)(1), robust laws off_i at (W, G)
  and p_i ∈ R_G with 2·p_i admissible at W. The draw (by G1's 2.4(c)), activity, offsets and forcing
  of 3.6(b) are defined from these data alone, and 3.6(c)(1)–(6) and the activation formula
  3.7(a)–(b) hold, with the filed routes. A game (3.6(a)) is activation data at (W_k, G_z) together
  with a bank satisfying 3.6(a)(2); the filed 3.6(b)–(c) and 3.7(a)–(b) are the instance. Why: the
  Lean's draw, force, law and born never read the bank.
- **G3 (bare setups; Conventions, beside every filed statement).** As in the SCQ II, III and IV
  briefs (their G1): every statement of this part that does not use Soundness holds for every bare
  setup (a setup without the field P(1/2), SpecializationToCommonQuotientsPartII G1), with the filed
  route, and the filed form follows by forgetting P(1/2). These are 3.5, 3.6, 3.7 and the clauses
  the filing marks "without Soundness": 4.8(b)(2), the definition and legality of ch and the bounds
  on the weights in 4.8(c), 5.12(a) (pen), 5.12(b), 5.14(b), 5.15(a) (B_a), 6.16(a) and the
  moderation of sp in 6.17(d). Layers 1–2 do not mention setups once G1 is stated. The "given Soundness" statements keep
  the filed hypothesis. Where SpecializationToCommonQuotientsPartIV defines soundness at one setup
  (its G2) and the clauses this part cites hold at a sound bare setup, the design may add the
  corresponding forms here; the Lean of this part reaches Soundness only through those clauses (no
  file uses the carrier, Passage or P(1/2) directly). Why: the library must not carry a hypothesis
  of the strength of the Riemann hypothesis on statements that do not use it.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2).
- *HyperfiniteLengthCategories* (accepted design; order 530): 3.6(c), (f), 3.8(c), 4.9(c), (d),
  4.10(b), 4.13(d) (finite enumeration, testable types, laws pulled back, standard elements below a
  standard bound).
- *HyperfiniteLengthCategoriesPartII* (order 528): 1.1, 1.2(d), 2.6, 2.7, 3.8(e), 4.10–4.12 (measures,
  slim measures, moderate mass, ∫ᴿ and E^R with their laws and Fubini, light sets and residue sums),
  4.13(c) (telescoping at J).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 1.1(a), 3.9 (Sub, dim, leak, the modular law),
  3.12, 3.14, 4.15, 4.16(d) (images, products, codiagonal joins).
- *HyperfiniteLengthCategoriesPartV* (order 533): 2.8(b), 3.11–3.13, 3.14(c), 4.15(b) (rewards,
  petit and rich families, maximisers on stocked families, full stock, rich subobjects).
- *InternalWeakCurves* (triage on the board, design held; not yet in ORDER.txt): 1.1(a)–(c) (δ,
  stop, pass, dimensions, submodularity of leak for the identity), 2.6(b) (vol = d(⊤)).
- *RestrictionToSynchronizedIntervals* (package; order 644): 3.7(a), 3.9(b), 4.12(c).
- *RestrictionSpacesOfStations* (order 625): 1.6. *Its PartII* (order 636): 1.1(c), 1.4(b), 2.7,
  3.8(2), 3.16(a), (b). *Its PartIII* (order 637): 1.5(e) (surjectivity of the product of the
  evaluations at pairwise apart live slots).
- *SpecializationToCommonQuotients* (triage on the board; design #47856 blocked): 2.2(g).
- *SpecializationToCommonQuotientsPartII* (triage on the board; design #47855 blocked): 1.1, 1.2,
  1.6, 2.6, 4.1–4.4, 5.1(i), (iii), 5.2(i).
- *SpecializationToCommonQuotientsPartIV* (triage on the board, #46088; no design yet): 1.1,
  1.2(iv), (v), 1.3, 1.4(i)–(iv), 2.1, 2.2(ii), 3.1, 3.3(i), 5.1, 5.2 with (i), (iii), 5.3(ii), (iii),
  (viii).
- *RankAndOrderOfVanishing* (open pull request #7620; order 61): 4.1, P(1/2), carried by every setup
  (C3); named in Conventions only.
- Named only: SpecializationToCommonQuotientsPartIII 4.2 (where Soundness is proved).

**On main.** GraphConnectivityAndFlows 4.1 (submodularity; 5.12(b)(2), and compared in 4.10).
Compared only: StandardDistributions §1.2 (2.3(c)), EntropyMethodAndProductConcentration Conventions
"Products" and §4.5 (2.4(a), 5.12), and the three GraphConnectivityAndFlows Layer 4 sections of C4
(4.10). NonstandardExtensionsAndTransfer 1.2 (#8484; order 529), compared in 3.5(a).

**Pinned libraries.** Cited: `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean`;
5.12(b)(2)), `Finset.sum_range_sub`, the additive form of `Finset.prod_range_div`
(`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`; 6.16(a)). Compared only:
`TauCeti.IsSubmodular.isMinOn_sup_inf` (same file), `ProbabilityTheory.bernoulliMeasure`
(`Mathlib/Probability/Distributions/Bernoulli.lean`, p·δ_x + (1 − p)·δ_y for p in the unit
interval), `MeasureTheory.Measure.pi` (`Mathlib/MeasureTheory/Constructions/Pi.lean`),
`ProbabilityTheory.iIndepFun` (`Mathlib/Probability/Independence/Basic.lean`). All exist at the pins.
Neither library has ℝˢ, R_G, internal laws, banks or setups.

**Additions.** The filing asks no supplier for an addition. Its one reference to an addition (the
addition in the Needs line of SCQ I §2) is SpecializationToCommonQuotients' A1, a comparison here
(C4); it is not filed again.

**Merge order.** This roadmap comes after all suppliers above. InternalWeakCurves,
SpecializationToCommonQuotients and its PartII and PartIV are not yet in ORDER.txt and must enter it
before this roadmap. No supplier cites this roadmap (checked in their filings, briefs, designs and
packages; the SCQ IV brief names it only as a consumer), so there is no cycle. Part I is not a
supplier; Parts III–VIII follow both parts.

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartIV* (#46374): 2.3, 2.3(a), 3.6, 4.8–4.11 (with 4.10(b),
  4.11(a), (b)), 5.14 (with 5.14(a)), 5.15 (with 5.15(a), (b)), 6.16(b), 6.16(c)(5), (6), 6.17 (with
  6.17(a), (d)), 6.18 (with 6.18(a), (d)); the Notation.
- *InterpolationByReferenceFlagsPartV* (#46375): 3.6(a), (a)(2), (b), 3.6(c)(1), (2), 3.7(a),
  6.16(c)(2), (7), 6.17(a); the Notation.
- *InterpolationByReferenceFlagsPartVI* (#46420): 3.6(a).
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.1, 1.2, 2.4, 3.6 (with 3.6(a), (b)), 3.7,
  4.8, 5.12.
- *InterpolationByReferenceFlagsPartVIII* (#46622): 1.1, 1.2, 3.6.
- Compared only: PointInsertionForFlagsPartIV (#46310) compares its choice of minimisers with
  4.10(a), (b).
- Through Parts IV–VIII, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the
  filing's "why"; named only).
- Not consumers: InterpolationByReferenceFlags (Part I) and InterpolationByReferenceFlagsPartIII
  (#46240) cite no id of this part.

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1; machine-written, not refereed).
  Authors' repository openai/math at commit 25d68c0, `paper.pdf`; licence class author-page
  (Apache-2.0); fetched and certified (`sources.toml`). Locators C5. Comparisons only.
- **OAI26lib** — the collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page, certified; keyed by SQ/Dice/Game.lean, the ten other files (NSA/Mix, SQ/Dice/{Trial,
  Dial, Stage, Path, Covariance, Cash, Scene, Slide}, SQ/Book/Full) read at the same commit through the
  sources service. Cited by folder, file and declaration name.
- Roadmaps compared: StandardDistributions §1.2, EntropyMethodAndProductConcentration (Conventions,
  §4.5), GraphConnectivityAndFlows Layer 4 (main); NonstandardExtensionsAndTransfer 1.2 (#8484).
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet planned or ordered.** InternalWeakCurves (design held by the operator),
  SpecializationToCommonQuotients and its PartII (designs blocked) and its PartIV (brief only) are
  not in ORDER.txt. The design cites their briefs' ids (C2); gating it needs them to enter the order
  first, and an id that a supplier's design changes must be followed. SCQ IV is the heaviest
  supplier: twelve of its sections are cited.
- **R2. Inherited T2.** The routes rest on T2 statements of suppliers (SpecializationToCommonQuotientsPartII
  1.6, 5.1(iii), 5.2(i); HyperfiniteLengthCategoriesPartV 3.11(e); RestrictionToSynchronizedIntervals
  3.9(b); the SCQ IV clauses that the filing's "Further back" paragraph lists). The Status lines name
  them; the design keeps them and promotes nothing.
- **R3. Hypotheses.** Soundness is a hypothesis here, proved in SpecializationToCommonQuotientsPartIII
  4.2; P(1/2) is carried by every setup (C3, G3). A consumer that discharges Soundness must come
  after that part.
- **R4. Board-only supplier ids.** No supplier except GraphConnectivityAndFlows is on main; the HLC
  parts, the RSS and RSI packages and the SCQ briefs live on the board. Their ids are unresolved for
  the section check until they merge; the design uses the citation forms the family's packages use
  for board-only suppliers.
- **R5. Notation load.** The filing reuses letters by section and the Lean's names differ from its
  words (C6); a design that mixes them will be refused by reviewers. Fix them once in Conventions.
- **R6. Sources.** Both cited texts were read legally (the authors' repository); none is missing.
