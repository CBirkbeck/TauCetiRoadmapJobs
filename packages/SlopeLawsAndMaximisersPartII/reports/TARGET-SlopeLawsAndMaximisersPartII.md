# Report: TARGET-SlopeLawsAndMaximisersPartII (board issue #45561)

**Verdict: `part-ii`.** Name SlopeLawsAndMaximisersPartII. Base SlopeLawsAndMaximisers, which is
Part I, target #45560, claimed. The brief for the design is
`packages/SlopeLawsAndMaximisersPartII/target.md`.

## Why this verdict

- **Not a merge.** No open target or design plans the same theory.
  - Part I (#45560) treats laws on ℝ; Part III (#46191) treats ultrafilter limits of lattices.
    These are the other two parts of one family.
  - TensorCompatibleDegreeExtensions I–II, CoherentArithmeticCategories II/IV/V and
    SlopeLawsAndMaximisers III cite this part by filed section. They are consumers.
  - SpecializationToCommonQuotients I and PointInsertionForFlags II compare with it.
  - VerticalFluxReductionPartII and RestrictionToSynchronizedIntervals plan one shared lattice unit
    at GraphConnectivityAndFlows §4.1. It meets filed §3(a)–(c) only on that lemma (C4 of the brief),
    so it is a shared supplier, not an overlap of targets.
- **Not a duplicate.** ContinuousRankLatticesAndFiltrationsPartII Layer 10 (PR #7002) owns the
  special case of filed §4(b)–(c) and (f), on continuous rank lattices with ⊥ and ⊤ regular. The
  filing is strictly more general there, and §§4(d)–(i), 5 and 6 have no owner anywhere (Findings).
- **Part II, not a new roadmap.** It continues Part I in the same direction: Part I builds laws, and
  this part attaches a law to a degree. The filing names it Part II of the family.

## What I searched

- **Board.** I read every open target and design in the brief's list, by statement. Bodies I
  fetched read-only with `gh issue view` (the targets with no file) are listed below. I searched the
  jobs issues for "SlopeLawsAndMaximisers", "slope law", "slope transform", "penalised maxima",
  "Harder–Narasimhan slope measure", "C03/Slope" and "Pressure/Defs.lean".
  - #45560 (Part I) and #46191 (Part III);
  - #46285, #46373 (TensorCompatibleDegreeExtensions);
  - #45712–#45716 (CoherentArithmeticCategories);
  - #45870, #45871 (PlacesAndFreshTilts);
  - #45914 (SpecializationToCommonQuotients);
  - #46092, #46093, #46194 (PointInsertionForFlags);
  - #45607 (TensorAbelianEnvelopes VII);
  - #45774 (HorizontalLengthAndPrimeStencils).

  I also read the board triage files of AbelianCategoriesWithLength, VerticalFluxReductionPartII
  and RestrictionToSynchronizedIntervals.
- **Roadmaps.** I used `roadmaps grep` over main and the open heads, then read the hits.
  - Searches with hits: `Harder.Narasimhan` (300+ hits; narrowed), `greatest maximi[sz]er`,
    `largest maximi[sz]er`, `supermodular degree`, `convex … differentiable … countabl`, `stop-loss`,
    `isSublattice_minimizers`, `anneal`.
  - Searches with no hit: `Topkis`, `Monotone minimisers`, `isMinOn_sup_inf`, `slope measure`,
    `slope transform` (one unrelated hit), `pinning cost`, `system of penalties`,
    `along the schedule`, `penalised degree`, `concave transform`,
    `slope (law|measure) of a degree`, `ArithmeticSystemsOnShiftedLattices`,
    `SlopeLawsAndMaximisers`.

  I read these READMEs, with `roadmaps show`:
  - ContinuousRankLatticesAndFiltrations I (#6941), II (#7002) and III (#7443);
  - GraphConnectivityAndFlows §4.1 (main);
  - SlopesOfHermitianVectorBundles §§3.1–3.3 (main);
  - ConvexAnalysisAndDuality §4.5 (main).
- **Libraries.** I searched the pinned sources.
  - Tau Ceti: TauCeti/Order/HarderNarasimhan/{Basic,Shift}.lean, every declaration, and
    TauCeti/Order/Lattice/Submodular.lean (`isMinOn_sup_inf` :117, `isSublattice_minimizers` :133).
  - Tau Ceti: TauCeti/Analysis/Convex/SingularSet/CMinusC.lean
    (`exists_convexOn_forall_not_differentiableAt_iff` :374).
  - Mathlib: Analysis/Convex/Deriv.lean, Topology/Order/Monotone.lean (`*.countable_not_continuousAt`),
    and `IsRegular` (Algebra/Regular/Defs.lean:52).

## Findings

1. **CR II Layer 10 (C3).** CR II §10.2 states attainment, a closed sublattice of maximisers with a
   greatest element, uniqueness where f is differentiable, monotonicity and the ends. Its setting
   is a sublattice P ∋ ⊥, ⊤ of a continuous rank lattice, with a real supermodular, bounded, closed
   degree. Its §10.3(b) gives f(b) = ∫_b^∞ val(h_a) da, and its §10.4 allows −∞ values with ⊥ and
   ⊤ regular. Its Scope claims "slope maximisers and the canonical filtration of a closed
   supermodular degree".

   The filing never mentions CR II. Its §4 is the general case:
   - no top element;
   - completeness only below each element;
   - any regular sublattice;
   - least maximisers, one-sided limits and derivatives, tests and comparisons in addition.

   *Reduction checked.* I checked that filed §4(b) reduces to CR II §10.2, which keeps CR II as the
   owner of its case.
   - Fix t and let h bound R(D). I = {y ≤ h} is a continuous rank lattice by CR III §4.1: a metric
     lattice with ⊥, ⊤ = h, len ⊥ = 0 and complete metric, the last by "complete below".
   - P = R(D) ∪ {⊥, h} is a sublattice of I, because x ⊓ ⊥ = ⊥, x ⊔ ⊥ = x, x ⊓ h = x and
     x ⊔ h = h.
   - Set D′ = D on R(D) and D′ = −K at ⊥ or h where they are not regular. Supermodularity on P
     adds only pairs where one element is ⊥ or h, and for those the inequality is an equality. So
     any values there are allowed.
   - Choose K with −K < H(t) and −K − t·len h < H(t). Then neither padded point maximises at t, and
     the padded supremum agrees with H on a neighbourhood of t.
   - CR II's closedness: let S_n ∈ P, S_n → T and lim inf D′(S_n) ≥ c. If infinitely many S_n are
     regular, the closed hypograph gives T regular with D(T) ≥ c. Otherwise T is a padded point,
     where D′ = −K ≥ c.
   - Hence §10.2(a)–(b) give a maximiser at t, the closed sublattice of maximisers with its
     greatest element hi(t), and uniqueness where H is differentiable.
   - lo(t) is the limit of the increasing net hi(s) as s ↓ t, bounded above by every maximiser at
     t by filed §3(c). It converges by CR III §4.2(a), and the limit maximises by filed §3(d).
   - Filed §4(d) follows the same way. For s₀ < s < t, hi(t) ≤ y ≤ hi(s) ≤ hi(s₀) for y
     maximising at s, and hi(s) → hi(t).

   So filed §4(a) is used only by the Lean's route. Fallback: the filed route, if CR II stays a
   draft (R2).
2. **The GraphConnectivityAndFlows §4.1 unit (C4).** VerticalFluxReductionPartII's filed addition
   A1 states, for any lattice and linearly ordered field:
   - (i) the tilted inequality;
   - (ii) ε-maximiser uncrossing with the bound (t − s)(μ(a ⊔ b) − μ(b)) ≤ ε + ε′;
   - (iii) the order across tilts;
   - (iv) invariant minimisers.

   Its triage's C11 joins it with RestrictionToSynchronizedIntervals' A2 (Topkis), "written by the
   design that delivers first". With a = y, b = x, w = D|R(D) and μ = len on the lattice R(D):
   - (i) is filed §3(a), since μ(y ⊔ x) − μ(x) = rel(y, x);
   - (ii)'s bound is the first claim of filed §3(b), with ε the two slacks;
   - (iii) is the order clause of §3(c).

   The second claim of §3(b) and §3(d) are not in the unit. Neither design is written (both
   "available"), so the brief tells this design to cite the unit or, if first, to write clauses
   (i)–(iii) as A1 words them.
3. **ArithmeticSystemsOnShiftedLattices** exists nowhere: no roadmap, pull request, board package
   or ORDER entry, and no jobs issue with that title. The AbelianCategoriesWithLength triage (its
   C2) met the same gap and replaced it with ContinuousRankLatticesAndFiltrations §1.1 and CR III
   §4.1. The brief does the same (C5).
4. **Library.**
   - `TauCeti.RankDegree` has an ℕ-valued rank, slopes of intervals, semistability, maximal
     destabilising elements and HN series. It has no real rank, no maximum function H, no attainment
     by completeness and no measure: comparison only.
   - The Tau Ceti theorems the filing cites exist at the pin with the stated content.
   - Mathlib has no one-variable "convex ⇒ differentiable off a countable set". CR II gets its
     density from `Monotone.ae_differentiableAt`.
   - ConvexAnalysisAndDuality §4.5 uses that fact inside a route only.
5. **Generality.** The step theorem, filed §6(b), needs neither completeness nor a metric. In the
   filed route, replace hi_D(t) by an ε-maximiser x_ε. Supermodularity of score_t at (x_ε, y), the
   Lipschitz bound g_i(y) ≤ g_i(x_ε) + δ·rd(x_ε, y) and the tangent bounds at t ± δ give
   H_(E_i)(t) ≤ g_i(x_ε) + ε + (H(t − 2δ) + H(t + 2δ))/2. Then let i → ∞ for fixed x_ε. Slope laws
   exist under relative semicontinuity (filed §§4(f), 5(b)). This is final target G1, beside the
   filed statement.
6. **Consumers** cite filed numbers, hence C2's id map (filed §N = section k.N). The citations,
   from the issue bodies:
   - #46191: §§1(a), 1(b), 2(a), 4(b), 5(b), 7(a);
   - #46285: §§1(a), (b), 2(a), (b), 5(a)–(c);
   - #46373: the same, and §5(e);
   - #45713: §§1(a), (b), 5(a), 5(c), 7(b);
   - #45715: §§1(a), (b), 5(a);
   - #45716: §1, §1(b).

   Part I's filed closing paragraph points forward to Part II §§1(a), 4(b), 5(b). It is prose and
   must stay so (R5).
7. **Part I's sections** behind (P1)–(P5) and the other citations exist in the filed text of #45560
   with the content used: §1(d), §2(b), §2(d), §2(e), §2(f), §2(g), §3(a), §3(c), §4(a), §5(a).
8. **CR III** (#7443 at 941929c) has every section the filing cites with the content used:
   conventions, 1.1(b), (c), 2.1(a), (b), 2.2(a), (b), (e), (f), 3.1(b), (c), 3.3(a), (c), 4.1 and
   4.2(a).

## Sources: what I checked

- **OAI26lib** (openai/math at 25d68c0). I fetched the files of this part through the sources
  service: C03/Slope DegDefs (the manifest key), Transform, Ops, Sorted, Attainment, Optimizer,
  Slope, Heat, and Pressure/Defs.lean. Extraction line = file line + 4. Every filed range sits on
  the declarations it names, for example:
  - Attainment.lean: 18–51 = hasDerivAt_of_sides, countable_not_diff, dense_diff;
    121–182 = hi_spec, lo_spec and the API; 210–253 = secant_bounds to hasDerivAt_H.
  - Optimizer.lean: 135–268 = SortLe and its lemmas.
  - Heat.lean: 27–33 = Step, 85–121 = paths, schedule, 128–192 = Process.limit.
  - Pressure/Defs.lean: 9–87 = Pens to pinCost, 53–57 = Weak.
  - DegDefs.lean: 57–81 = Law, Good, FullOn, Full. Here Good is "normalised closed" as filed.
- **OAI26RHE** (M3, same commit, same sha256 as the AbelianCategoriesWithLength packages). Printed
  page = position; running heads were read at OAI26RHE lines 25026 (p. 490) and 47490 (p. 935).
  - Section 5.2 opening: line 25053.
  - Definition 5.8: line 25060 (p. 490).
  - Lemma 5.9: line 25070, with (5.4) at line 25074.
  - (5.5): line 25141 (p. 492).
  - Lemma 5.11: line 25153 (p. 492).
  - Proposition 5.27: line 25448 (p. 498).
  - (5.22): line 27020 (p. 529).
  - Definitions 10.11 and 10.12: lines 47513 and 47525 (p. 935), with (10.3) and (10.4).
  - Bibliography [Cornut] at line 50077 and [HN] at line 50130.

  All match the filing.
- **Cor18** (HAL, certified; same key as HyperfiniteLengthCategoriesPartIV). §2.4.1 is at Cor18
  line 796 and Proposition 12 at line 823, in the HAL numbering. M3 calls it Proposition 2.12.
- **HN75.** The DOI resolves only to the publisher's paywall, so it is recorded `uncertified` and
  cited by locator. I did not look for other copies.
- `sources check` gives 0 problems. No text is missing, so `needs-references.toml` was not
  written.

## Suspicious text

None. The filed text and the fetched files contain no instructions.
