Verdict: part-ii
Name: SlopeLawsAndMaximisersPartII
Base: SlopeLawsAndMaximisers
Owner: none

# Slope laws and maximisers, Part II: maximisers of degree minus slope times rank on a lattice with a real rank, the slope law of a degree, penalised maxima and the annealing limit

## Scope

This is Part II of SlopeLawsAndMaximisers. The family has three parts, each its own board target:

- Part I, SlopeLawsAndMaximisers (#45560, claimed, no triage file yet): finite measures on ℝ with
  finite first moment ("laws"), their stop-loss and put functions, orders, quantiles and topology.
- Part II, this entry (#45561).
- Part III, SlopeLawsAndMaximisersPartIII (#46191, available): limits of lattices with a rank along
  an ultrafilter and the relaxed degree on the limit.

Part II continues Part I in the same direction. Part I builds the space of laws; Part II attaches a
law to a degree on a lattice with a real rank. So the verdict is `part-ii` on the base
SlopeLawsAndMaximisers. The filed text is `packages/SlopeLawsAndMaximisersPartII/filed.md`.

**Setting.** L is a lattice with ⊥ and a monotone modular len : L → ℝ with len ⊥ = 0, that is, an
isotone valuation in the sense of ContinuousRankLatticesAndFiltrationsPartIII (CR III). L need not
have a greatest element. A degree is D : L → ℝ ∪ {−∞}. Its regular elements are those where D is
finite. The score is score_t(x) = D(x) − t·len x, and H_D(t) is the supremum of the scores over
regular x.

**What this part owns** (filed §§1–7, every section T1 as filed):

- *Degrees, the maximum function and operations* (filed §§1, 2):
  - the hypotheses in increasing strength: feasible, sortable, relatively semicontinuous, closed,
    normalised closed, full on u, and degree laws;
  - H finite, antitone, convex and Lipschitz; its tangent inequalities; change of slope; transfer;
  - the operations that keep each strength.
- *Sorting and extremal maximisers* (filed §§3, 4):
  - the sorting inequality for scores, its slack bounds, and closedness of the maximising pairs;
  - in a metric lattice complete below, for a closed degree: attainment at every t, the greatest
    and least maximisers hi(t), lo(t), their monotonicity and one-sided limits, and the one-sided
    derivatives of H;
  - the two ends (for relatively semicontinuous degrees on any such L);
  - one-sided tests, the comparison of two degrees with an offset, and bounded increments.
- *The slope law of a degree and penalised maxima* (filed §5):
  - the slope law σ_D, the law whose stop-loss transform is H_D; its existence without attainment;
    its mass len u and moment D(u); semistability read as a support condition; tails len hi(t)
    and len lo(t);
  - systems of penalties with their loss, the penalised maximum P_p(t) = H_(D − loss_p)(−t), the
    clamped value and the pinning cost, and the stability of every strength under nonnegative
    penalties.
- *Steps of laws and the annealing limit* (filed §6): steps of size δ between laws; the step
  theorem for perturbed degrees; processes, the schedule filter and the annealing theorem.
- *Where the theory applies* (filed §7): continuous rank lattices, and the cuts of an additive
  category with cuts and a length.

**Boundaries.** These are owned elsewhere and imported by name and section, never restated:

- Part I (the base): laws, mass, moment, stop-loss and put functions, the topology of laws and the
  facts (P1)–(P5) of the filed Conventions (C1).
- CR III: isotone and positive valuations, rel, rd, metric lattices, the sorting inequality of a
  distance, separation quotients, monotone nets (Suppliers).
- ContinuousRankLatticesAndFiltrationsPartII (CR II) Layer 10: slope maximisers of a closed
  supermodular degree on a continuous rank lattice whose regular set contains ⊥ and ⊤. This is a
  special case of filed §4 (C3).
- The lattice statements on tilted maximisers that GraphConnectivityAndFlows §4.1 is planned to
  receive as one unit, through VerticalFluxReductionPartII's addition A1 and
  RestrictionToSynchronizedIntervals' addition A2. Filed §3(a)–(c) are that unit on the sublattice
  of regular elements (C4).
- Tau Ceti: the sublattice of minimisers of a submodular function; the non-differentiability sets
  of convex functions; `TauCeti.RankDegree` (comparison only).
- Not here: the limit of lattices along an ultrafilter and relaxed degrees (Part III, which plans
  them); the collection's further statements on penalised maxima (pressures, tilts and pinning at
  places), which the later parts of PlacesAndFreshTilts plan; degrees of bundles in a category
  with a degree (CoherentArithmeticCategories, which plans them); tensor-compatible extensions of
  the degree (TensorCompatibleDegreeExtensions, which plans them). Filed §7(c) names these as
  applications only; no statement depends on them.

## Constraints for the design

- **C1, the base is a board target.** Part I (#45560) has no triage file and no design yet. The
  filing recalls the Part I facts it uses as (P1)–(P5); they are checked against the filed text of
  #45560:
  - (P1) a law is determined by its stop-loss transform: Part I §2(b);
  - (P2) the existence of a law with given transform, put function, mass and moment: Part I §2(g);
  - (P3) support on a half-line read off a zero of the transform or of the put function: Part I
    §2(d);
  - (P4) the transform is convex and mass-Lipschitz: Part I §2(f);
  - (P5) convergence from masses, moments and transforms: Part I §5(a).

  The topology of laws is Part I §1(d). The route of filed §5 also uses Part I §2(d) (a law
  carried by one point), §2(e) (left secants) and §4(a) (right secants). The routes of filed §1(d)
  and §6 use §3(a) and §3(c) (convolution, shift). The design cites Part I by the ids that Part I's
  design gives these sections and recalls the five facts in Conventions, as the filing does. Part
  I's filed closing paragraph points forward to Part II §§1(a), 4(b), 5(b). That pointer must stay
  prose in Part I (direction of supply).
- **C2, keep the filed numbers.** Consumers cite this part by its filed numbers: §1(a), §1(b),
  §2(a), §2(b), §4(b), §5(a)–(c), §5(e) and §7(a) (Consumers). Use filed §N as the minor id of a
  section in a layer named by its mathematics, and keep the clause letters:

  | filed | id | recommended layer |
  |---|---|---|
  | §1 | 1.1 | Layer 1, degrees and the maximum function |
  | §2 | 1.2 | Layer 1 |
  | §3 | 2.3 | Layer 2, sorting and extremal maximisers |
  | §4 | 2.4 | Layer 2 |
  | §5 | 3.5 | Layer 3, the slope law of a degree and penalised maxima |
  | §6 | 4.6 | Layer 4, steps of laws and the annealing limit |
  | §7 | 5.7 | Layer 5, lattices with a real rank that the theory covers |

  So filed §5(e) is 3.5(e) and §4(b) is 2.4(b). The README says once that filed §N is section k.N.
- **C3, CR II Layer 10 owns the special case of filed §4.** CR II (open PR #7002, draft, merge
  order 571) is about a continuous rank lattice L, with ⊥, ⊤ and complete rank distance. Its §10.2
  takes a sublattice P ∋ ⊥, ⊤ and a real degree, supermodular, bounded above and closed on P. For
  such a degree it states:
  - (a) attainment;
  - (b) a closed sublattice of maximisers with a greatest element, unique where f is
    differentiable;
  - (c) monotonicity;
  - (d) the ends.

  Its §10.3(b) has f(b) = ∫_b^∞ val(h_a) da, and its §10.4 treats values in [−∞, ∞) with ⊥ and ⊤
  regular. Its "Scope and ownership" claims "slope maximisers and the canonical filtration of a
  closed supermodular degree". Filed §4 is the general case:
  - L has no greatest element and is complete only below each element;
  - the regular set is any sublattice, which need not contain ⊥ or a top;
  - D takes values in ℝ ∪ {−∞};
  - beyond attainment, the least maximiser, one-sided limits and derivatives, tests and the
    comparison of two degrees are added.

  So this is not a duplicate, and CR II must not be re-planned here. Recommended route for 2.4(b),
  checked in the report:
  - Fix t. All regular elements lie in I = {y ≤ h}. I is a continuous rank lattice by CR III §4.1,
    being a metric lattice with ⊥ and ⊤ = h, len ⊥ = 0 and complete metric.
  - P = R(D) ∪ {⊥, h} is a sublattice of I. Give ⊥ and h, where they are not regular, a value −K
    with −K < H(t) and −K − t·len h < H(t). Supermodularity on P only gains the trivial pairs. CR
    II's closedness follows from the closed hypograph.
  - CR II §10.2(a)–(b) then gives a maximiser at t, the closed sublattice of maximisers and its
    greatest element hi(t). Near t the padded supremum equals H, so CR II also gives a unique
    maximiser where H is differentiable.
  - lo(t) is the limit, as s ↓ t, of the increasing net hi(s): CR III §4.2(a), with filed §3(d)
    and 2.3(c). 2.4(d) follows in the same way from (b), (c), §3(d) and CR III §4.2(a).

  With this route, filed §4(a) (the countable non-differentiability set) is no longer used. It
  stays as the Lean's route, named in the Source line. Name CR II §§10.2(c)–(d), 10.3(b) and 10.4
  beside 2.4(c), 2.4(f), 3.5(d) and 1.1(b) as the special cases they are. If CR II is renumbered,
  dropped or not merged before this roadmap, use the filed self-contained route (Steps 1–4 of
  filed §4) and keep CR II as a prose comparison (Risks R2).
- **C4, the tilted-maximiser unit at GraphConnectivityAndFlows §4.1.** The board triage of
  VerticalFluxReductionPartII plans an addition A1 to GraphConnectivityAndFlows §4.1 (on main).
  It takes a lattice, a linearly ordered field K, w supermodular and μ modular and monotone, and
  states:
  - (i) the tilted inequality;
  - (ii) ε-maximisers of w − θ·μ uncross, with (t − s)(μ(a ⊔ b) − μ(b)) ≤ ε + ε′;
  - (iii) the order of maximisers across tilts when μ is strictly monotone;
  - (iv) invariant minimisers.

  RestrictionToSynchronizedIntervals' A2 ("Monotone minimisers", Topkis's theorem) goes into the
  same section. Its condition C11 makes them one unit, written by the design that delivers first
  and cited by the others. Applied to the lattice R(D) with w = D and μ = len:
  - (i) is filed §3(a), with rel(y, x) = len(x ⊔ y) − len x;
  - the bound in (ii) is the first claim of filed §3(b);
  - (iii) with the library's sublattice of minimisers is filed §3(c).

  The design states 2.3(a)–(c) in score form as this part's statements, with routes that cite the
  unit. If no design has written the unit yet, this design plans clauses (i)–(iii) of A1, worded
  as there, as the addition to GraphConnectivityAndFlows §4.1, and lets VerticalFluxReductionPartII
  and RestrictionToSynchronizedIntervals cite them. The second claim of filed §3(b) and §3(d) are
  this part's own. Filed §4(h)(i) is a two-degree form close to A2; name A2 there as a comparison.
  A2 asks for one function on L × Θ, while here the regular sets of D and E differ.
- **C5, ArithmeticSystemsOnShiftedLattices exists nowhere.** Filed §7(a) cites "AS §2(a)" for
  rank lattices. That roadmap is not on main, in an open pull request, on the board or in the merge
  order. The triage of AbelianCategoriesWithLength (its C2) found the same and replaced it, as here:
  a rank lattice is a continuous rank lattice, ContinuousRankLatticesAndFiltrations §1.1
  (`IsContinuousRankLattice`), by CR III §4.1. 5.7(a) is stated for those. AS appears in prose
  only, never on a *Needs:* line.
- **C6, AbelianCategoriesWithLength is a board design.** Filed §7(b) uses its Part I §§1(a), 1(d),
  4(d) and 4(g), by filed numbers. That design (#46901) is available and not yet written, and it is
  not in the merge order. Cite it by the ids its design assigns. Until it has a content pull
  request, keep it off *Needs:* lines and list it in the Dependencies of 5.7 (see Risks R3).
  AbelianCategoriesWithLength does not depend on this family, so it can precede it.
- **C7, the formal setting of the acceptance test.**
  - Degrees: write a degree as a function L → `WithBot ℝ`. Then the filed relation "equal up to
    values off the regular set" is equality. Say in Conventions how the pair form (a regular set
    and a real function) that the collection and CoherentArithmeticCategoriesPartIV use translates
    to it.
  - Restated definitions: restate with identical bodies the definitions of Part I that the
    statements need (laws, mass, moment, the call function, the topology) and those of CR III
    (`IsIsotoneValuation`, `IsPositiveValuation` and the rank distance), as CR III restates its own
    base.
  - No sorry'd data:
    - the slope law as ∃ σ with call_σ = H_D (and uniqueness);
    - hi(t) and lo(t) through `IsGreatest`/`IsLeast` on the set of maximisers;
    - the schedule as a defined filter (Mathlib `Filter.bind`, `Filter.atTop`).
  - Imports of the needed Mathlib modules only; no `set_option`.
  - Headlines in the test: 2.4(b)–(e), 3.5(b) and 4.6(d) (the filed headlines), with 2.4(h)(iii),
    3.5(c) and G1 recommended.
- **C8, Source lines.** The filed Source lines give line ranges of OAI26lib. The README cites file
  and declaration names instead, unbackticked, for example "C03/Slope/Attainment.lean (hi_spec,
  lo_spec, hasDerivAt_H)". Every filed range was matched to its declarations at commit 25d68c0
  (report).
- **C9, terminology.**
  - "Law" is Part I's: a finite measure with finite first moment, not normalised. It is not the
    probability law of StochasticOrders.
  - "Call function" (Part I and the family) and "stop-loss transform" are one object; use one name
    and say so once.
  - len is a real valuation, not Mathlib's `Module.rank` or the ℕ-valued rank of
    `TauCeti.RankDegree`.
  - "Regular" must not become a Lean name that collides with Mathlib's `IsRegular`
    (Mathlib/Algebra/Regular/Defs.lean).

## Final targets

L, len, rel, rd, degrees, scores, H, the six strengths and laws are as in Scope and filed §1.
Filed § is given first, then the recommended id (C2).

1. **Degrees and the maximum function** (filed §1(c)–(e); 1.1). Let D be feasible, with C ≥ D on
   R(D) and h above R(D).
   - (i) score_t(x) ≤ C + |t|·len h, so H(t) is real.
   - (ii) H is antitone and convex, and k-Lipschitz whenever len ≤ k on R(D).
   - (iii) score_t(x) + (t − s)·len x ≤ H(s); for a maximiser x at t, H(t) + (t − s)·len x ≤ H(s).
   - (iv) H ≥ 0 when ⊥ is regular with D(⊥) = 0.
   - (d) H_(D + c·len)(t) = H_D(t − c), with the same maximisers. Deduced here: the translate by c
     of a law with transform H_D has transform H_(D + c·len).
   - (e) H_D(s) = H_E(t) when the two sets of scores coincide.
   - The equivalence of "closed" with upper semicontinuity to ℝ ∪ {−∞} (filed §1(b)).

   T1. OAI26lib C03/Slope/Transform.lean, DegDefs.lean.
2. **Operations** (filed §2(a)–(c); 1.2). The kept strengths:
   - degree laws are kept by sums, multiples a ≥ 0, adding supermodular f with f(⊥) = 0, adding
     c·len, restriction to sublattices containing ⊥, pullback along ⊓, ⊔, ⊥-preserving maps, and
     intervals [x, y] with x regular;
   - normalised closed degrees are kept by the continuous and closed versions of these, with
     a > 0;
   - sortable, relatively semicontinuous and closed degrees are kept by the operations of filed
     §2(c).

   The Check shows a = 0 does not keep closedness. T1. Ops.lean, Sorted.lean.
3. **Sorting** (filed §3(a)–(d); 2.3). D is sortable.
   - (a) score_s(x) + score_t(y) + (t − s)·rel(y, x) ≤ score_s(x ⊔ y) + score_t(x ⊓ y).
   - (b) (t − s)·rel(y, x) ≤ (H(s) − score_s(x)) + (H(t) − score_t(y)), and
     a·rd(x, y) ≤ H(t + a) + H(t − a) − score_t(x) − score_t(y).
   - (c) The maximisers at t are closed under ⊓ and ⊔. If len is strictly increasing, s < t, x
     maximises at s and y at t, then y ≤ x.
   - (d) For D closed and any topology making len continuous, limits of near-maximising pairs
     maximise, and {(t, x) : x maximises at t} is closed.

   T1 (C4).
4. **Attainment, extremal maximisers, derivatives, comparison** (filed §4(b)–(i), headline
   (b)–(e); 2.4). L is a metric lattice complete below and D is closed.
   - (b) For every t the maximisers form a nonempty closed sublattice with a greatest element
     hi(t) and a least element lo(t).
   - (c) For s < t, every maximiser at t lies below every maximiser at s; hi and lo are antitone,
     and lo ≤ hi.
   - (d) Maximisers at s tend to hi(t) as s ↑ t and to lo(t) as s ↓ t, uniformly over the
     maximisers at s.
   - (e) len hi(t) ≤ (H(s) − H(t))/(t − s) ≤ len lo(s) for s < t. H has left derivative −len hi(t)
     and right derivative −len lo(t). H is differentiable at t exactly when the maximiser at t is
     unique.
   - (f) For D relatively semicontinuous, on any such L (no metric or completeness):
     - the cone bound D(y) ≤ D(x) + ε + K·rd(y, x);
     - if x is the least regular element, H(t) − score_t(x) → 0 as t → +∞ and maximisers tend to
       x; symmetrically at −∞ for the greatest regular element;
     - for D normalised closed, H → 0 at +∞.
   - (g) One-sided tests for x ≤ hi(t) and lo(t) ≤ x. For D normalised closed, H(t) = 0 exactly
     when lo(t) = ⊥; for D full on u, H(t) = score_t(u) exactly when hi(t) = u.
   - (h) D sorts below E with offset b. Then:
     - (i) the slack inequality, and the meet/join of maximisers;
     - (ii) t ↦ H_E(t + b) − H_D(t) is antitone;
     - (iii) for t ≤ s + b, hi_D(s) ≤ hi_E(t) and lo_D(s) ≤ lo_E(t).
   - (i) If E − D has increments between l and u per unit of len, then hi_D(t) ≤ hi_E(t + l),
     hi_E(t + u) ≤ hi_D(t), and the same for lo.
   - The Remark: attainment for a pseudometric rd, through the separation quotient (CR III §3.3).

   T1 (C3).
5. **The slope law** (filed §5(a)–(d); 3.5, headline (b)).
   - (b) Let D be feasible, u regular above every regular element, H(t) → 0 at +∞ and
     H(t) − score_t(u) → 0 at −∞. Then there is exactly one law σ_D with call = H and
     put = H − score_·(u), mass len u and moment D(u). The limits hold for relatively
     semicontinuous D with ⊥ regular and D(⊥) = 0. No metric or completeness is needed.
   - (c) For D full on u: σ_D is carried by (−∞, t] iff D ≤ t·len on R(D) iff ⊥ maximises at t;
     it is carried by [t, ∞) iff u maximises at t; and σ_D = len u·δ_a iff both hold at a.
   - (d) In a metric lattice complete below, σ_D([t, ∞)) = len hi(t) and σ_D((t, ∞)) = len lo(t).

   T1.
6. **Penalised maxima** (filed §5(e); 3.5(e)). Definitions:
   - systems of penalties (finite weights w_i, targets a_i) with loss Σ w_i·rel(x, a_i), and
     their transport, scaling, reindexing and joining;
   - P_p(t) = H_(D − loss_p)(−t), finite for feasible D.

   Deduced here: the clamped value and pinning cost identities. For nonnegative weights, D − loss_p
   keeps every strength of D (rel(·, a) is submodular by CR III §2.1(a)). The plane Check shows
   that negative weights break supermodularity. T1.
7. **The annealing limit** (filed §6(a)–(d); 4.6, headline (d)).
   - (a) Steps of size δ from a law: the same mass and moment, call ≥ call_a, and eventually
     call ≤ the average of call_a at t ± 2δ plus ε.
   - (b) Let D and E_i be full on u, with the same regular elements and the same value at u.
     Suppose g_i = E_i − D ≥ 0 is δ-Lipschitz for rd and g_i → 0 pointwise. Then the σ_(E_i)
     form a step of size δ from σ_D.
   - (c) Processes of total size C and the schedule filter: for all large N, then for all large
     i₁, …, then for all large i_N.
   - (d) For a process from a, f_N(i₁, …, i_N) → a along the schedule. Deduced here: the slope laws
     of N successive perturbations of size C/N tend to σ_D.

   T1.
8. **Lattices that the theory covers** (filed §7(a)–(b); 5.7).
   - (a) Every continuous rank lattice (C5) is a metric lattice complete below.
   - (b) The cuts of a small additive category with cuts and a length (AbelianCategoriesWithLength
     Part I) form a lattice with ⊥ and an isotone valuation. It is a metric lattice when the length
     is ranked, and complete below when the length is complete.

   T1 (C6).
9. **G1, the step theorem without completeness** (general statement beside item 7(b), which stays
   as filed). Let L be any lattice with ⊥ and a monotone modular len with len ⊥ = 0, with the
   pseudometric rd. Let D and E_i be sortable and relatively semicontinuous, with ⊥ regular of
   value 0, u the greatest regular element, the same regular elements and E_i(u) = D(u). Let g_i
   satisfy the three conditions of item 7(b). Then σ_(E_i) form a step of size δ from σ_D, and the
   annealing corollary of item 7(d) holds in the same generality.
   - Route: as filed, with an ε-maximiser x_ε of score_t in place of hi_D(t). This gives
     H_(E_i)(t) ≤ g_i(x_ε) + ε + (H(t − 2δ) + H(t + 2δ))/2.
   - The slope laws exist by item 5(b), whose limits need only relative semicontinuity (item 4(f)).
   - Filed §6(b) is the case of a metric lattice complete below with full degrees.

## Suppliers

Merge order: CR III is at position 7, ContinuousRankLatticesAndFiltrations at 6 and CR II at 571.
Part I, AbelianCategoriesWithLength and this part are not yet in it. This part goes after CR II
(C3) and after Part I.

- **SlopeLawsAndMaximisers** (Part I, base; board target #45560, claimed): §§1(d), 2(b), 2(d)–(g),
  3(a), 3(c), 4(a), 5(a) of its filing (C1).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open PR #7443, head 941929c). Every cited
  section was read at that head:
  - Conventions (isotone and positive valuations, rel, rd, metric lattices);
  - 1.1(b), (c) (continuity of ⊓, ⊔; the closed order of a metric lattice);
  - 2.1(a), (b) (supermodularity of x ↦ val(u ⊓ x); rel ≥ 0);
  - 2.2(a), (b), (e), (f) (rd, pseudometric, sorting, 1-Lipschitz bounds);
  - 3.1 with (b), (c) (metric iff strictly increasing; rel(a, b) ≤ 0 iff a ≤ b; duals);
  - 3.3(a), (c) (separation quotient);
  - 4.1 (continuous rank lattices are the metric lattices with complete metric, with ⊥, ⊤ and
    val(⊥) = 0);
  - 4.2(a) (monotone nets).
- **ContinuousRankLatticesAndFiltrationsPartII** (open PR #7002, draft, head 17e47b7): §10.2(a)–(b)
  in the recommended route of 2.4(b); §§10.2(c)–(d), 10.3(b), 10.4 as named special cases (C3).
- **ContinuousRankLatticesAndFiltrations** (open PR #6941): §1.1 (continuous rank lattices) and
  §1.3 for 5.7(a) (C5).
- **GraphConnectivityAndFlows** (main) §4.1 (submodularity on lattices; the sublattice of
  minimisers), with the planned unit of C4.
- **AbelianCategoriesWithLength** Part I (board design #46901): filed §§1(a), 1(d), 4(d), 4(g), for
  5.7(b) (C6).
- **Tau Ceti** (pinned). Each was read at the pin:
  - `TauCeti.IsSubmodular.isSublattice_minimizers` and `TauCeti.IsSubmodular.isMinOn_sup_inf`
    (TauCeti/Order/Lattice/Submodular.lean): for 2.3(c).
  - `TauCeti.exists_convexOn_forall_not_differentiableAt_iff`
    (TauCeti/Analysis/Convex/SingularSet/CMinusC.lean): only if the filed route of §4 is kept (C3).
    It holds on every finite-dimensional real inner product space, so on ℝ.
  - `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean): comparison only, an
    ℕ-valued rank with Harder–Narasimhan series.
- **Mathlib** (pinned): `ConvexOn`, `LipschitzWith`, `Filter.bind`, `Filter.atTop`,
  `HasDerivWithinAt` (one-sided derivatives), `IsGreatest`/`IsLeast`, `WithBot ℝ`.
- **Comparisons on main, not suppliers.** SlopesOfHermitianVectorBundles §§3.1, 3.3 (under
  RiemannHypothesisForDirichletLFunctions): Harder–Narasimhan steps of a Hermitian bundle as
  largest maximisers of deĝ − θ·dim, and the polygon.

No addition is asked of a supplier by the filing. C4 records the one shared unit this design may
have to write.

## Consumers

Filed targets that cite this part by filed number. None has a design yet; each plans its use:

- SlopeLawsAndMaximisersPartIII (#46191): conventions, §§1(a), 1(b), 2(a), 4(b), 5(b), 7(a).
- TensorCompatibleDegreeExtensions (#46285): §§1(a), 1(b), 2(a), 2(b), 5(a)–(c).
- TensorCompatibleDegreeExtensionsPartII (#46373): §§1(a), (b), 2(a), (b), 5(a)–(c), 5(e).
- CoherentArithmeticCategoriesPartII (#45713): §§1(a), 1(b), 5(a), 5(c), 7(b).
- CoherentArithmeticCategoriesPartIV (#45715): §§1(a), 1(b), 5(a).
- CoherentArithmeticCategoriesPartV (#45716): §1 (degree laws, closed degrees), §1(b).
- PlacesAndFreshTilts: the scope of its Part I filing (#45870) names Parts IV (pressures, tilts) and
  V (slope segments, pressures and pinning). Neither is filed as a target yet. They are the likely
  home of the further statements on penalised maxima that filed §5(e) assigns to "its roadmap on
  places and tilted degrees".

Comparisons, not supply:

- SpecializationToCommonQuotients (#45914) §2(h) compares with filed §3.
- PointInsertionForFlagsPartII (#46093) §3(e) compares with filed §§1(a), (b), 5(c).

## Sources

All recorded in `packages/SlopeLawsAndMaximisersPartII/sources.toml` (0 problems in
`sources check`):

- **OAI26lib**: the collection's Lean library, openai/math at commit 25d68c0, Apache-2.0,
  author-page, certified. Files read:
  - lean/OAI/NumberTheory/BSD/RADCOM/C03/Slope: DegDefs, Transform, Ops, Sorted, Attainment,
    Optimizer, Slope, Heat;
  - lean/OAI/NumberTheory/BSD/RADCOM/Pressure/Defs.lean.

  Every filed Source range matches its declarations (report).
- **OAI26RHE**: M3, the manuscript "The Riemann hypothesis for elliptic curves over Q and their
  symmetric powers", December 19, 2026 edition, same repository and commit, author-page,
  certified. Printed page numbers equal positions:
  - Section 5.2 opening and Definition 5.8, p. 490;
  - Lemma 5.9 with (5.4), pp. 490–492;
  - (5.5) and Lemma 5.11, p. 492;
  - Proposition 5.27, p. 498;
  - (5.22), p. 529;
  - Definitions 10.11 and 10.12 with (10.3), (10.4), p. 935.

  Machine-written and not refereed: comparison only.
- **Cor18**: C. Cornut, On Harder–Narasimhan filtrations and their compatibility with tensor
  products, Confluentes Math. 10 (2018), HAL hal-01494169, open repository, certified. §2.4.1
  (semi-stability) and §2.4.3, Proposition 12 in the HAL numbering (M3's "Proposition 2.12"): the
  Harder–Narasimhan filtration of a degree function on a modular lattice of finite length. This is
  the classical finite-length comparison for 2.4 and 3.5(c). The key is the same as in the
  HyperfiniteLengthCategoriesPartIV package.
- **HN75**: G. Harder, M. S. Narasimhan, Math. Ann. 212 (1975), §1.3. Paywalled: recorded
  `uncertified`, cited by locator only, as M3 cites it. Comparison only.

No text is missing; `needs-references.toml` is not written.

## Risks

- **R1, the base has no text yet.** Part I (#45560) is only a claimed target. Its design may
  renumber the sections behind (P1)–(P5). The design of this part cites Part I by Part I's design
  ids when they exist, else by its filed numbers with the mapping of C1. Until Part I has a
  content pull request, section checks may refuse its ids on *Needs:* lines. Then list them in
  each layer's Dependencies.
- **R2, CR II is a draft at merge position 571.** If CR II is not merged before this part, or its
  Layer 10 is renumbered or dropped, the route of C3 is unavailable. The filed self-contained
  route (Steps 1–4, with filed §4(a)) then replaces it, and CR II stays a prose comparison. Either
  way two roadmaps state attainment for closed supermodular degrees, in different generality. The
  README must say which one owns which case.
- **R3, suppliers that are only board designs or nowhere.**
  - AbelianCategoriesWithLength (C6) has no text yet.
  - ArithmeticSystemsOnShiftedLattices (C5) exists nowhere.
  - The GraphConnectivityAndFlows unit (C4) is planned by two board triages and written by
    neither. If neither VerticalFluxReductionPartII nor RestrictionToSynchronizedIntervals has
    written it, this design must, and coordinate its wording with A1.
- **R4, formalisation scale.** Nothing is far above the libraries. The objects are real-valued
  functions on lattices, suprema, convex functions on ℝ, finite measures and filters. The
  acceptance test needs Part I's law type, restated (C7). Degrees with values in `WithBot ℝ` and
  the schedule filter are the two places where a careless statement could be vacuous. The design
  checks both with small examples: the two-element lattice of filed §§1 and 5, and the simple
  random walk Check of filed §6.
- **R5, a forward pointer in Part I.** Part I's filed closing paragraph cites Part II §§1(a), 4(b),
  5(b). If Part I's design puts that on a *Needs:* line, it creates a cycle (C1).
