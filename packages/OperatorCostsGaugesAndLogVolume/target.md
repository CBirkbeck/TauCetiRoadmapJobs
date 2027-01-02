Verdict: design
Name: OperatorCostsGaugesAndLogVolume
Base: none
Owner: none

## Scope

This is Part I of a new five-part roadmap; the other parts are separate future entries with the
suffixes PartII–PartV. Part I is general mathematics on preadditive categories. It owns:

- **Metric modulars compatible with composition** (filed §1). The data are a value c_f(t) in [0, ∞]
  for every morphism f and every real log radius t. The axioms are (O1)–(O9): zero, sign, the
  sum bound when e^s + e^t ≤ e^u, the composite bound c_(k∘f)(s + t) ≤ c_f(s) + c_k(t), identities
  at t ≥ 0, monotonicity, separation, decay as t → +∞, and the completeness axiom (O9). Linearity
  (L) over an RCLike field is defined for a 𝕜-linear category. The deductions of §1(a)–(c) are
  included: the translation-invariant metric modular ω_r(f, g) = c_(f−g)(log r) on each Hom(X, Y),
  and the semimodular ρ(f) = c_f(0) in the linear case.
- **The induced metric and the topology of the Hom groups** (filed §§2–4). These are the
  metric of an arbitrary metric modular (crossing value, metrization, group norm on the modular
  space at 0) as general statements, and their instance μ(f) = inf_t max(e^t, c_f(t)), an additive
  group norm on Hom(X, Y). They include the convergence criterion and the two-radius inequalities
  for an arbitrary metric modular, completeness of Hom(X, Y), bounds in the limit, joint
  continuity of composition, End(X) as a complete topological ring, and continuity of scalars for
  a linear modular.
- **Scaled weights of families of morphisms and tame morphisms** (filed §§5–8). A family
  (F_i: X_i → Y_i) in metric-modular categories C_i has weight at most w at parameter u and scale
  T if one polynomial allowance P gives c_(F_i)(w_i + σ(T_i)·P(|u_i| + h)) ≤ e^(−σ(T_i)·h) for all i
  and all h ≥ 1, where σ(T) = max(1, T). The section includes its tests (§6), its permanence under
  parameter change, comparison, relaxation, sums, composites, scalars, change of scale and limits
  (§7), and tame morphisms, those of weight ≤ 0 at parameter 0 (§8).
- **Admissible exponents, large-scale Lipschitz constants and the modular rank** (filed §§9–11),
  with the rank's uniqueness, zero detection, limit criterion, lower semicontinuity and tail bound.
- The general facts the filing states where they are first used: the crossing value of a
  nonincreasing function, covering numbers of sums and images (for the classical check), and
  sequential detection by a countable family of sets. Also the identity between the infimum of
  affine slopes and limsup h(t)/t, and the countable triangle inequality for a lower
  semicontinuous [0, ∞]-valued distance. No roadmap on main, in an open pull request or on the
  board states any of them (see the report).
- §12, a comparison with the manuscript S2 (Definitions 55.1, 55.2, Lemma 55.3), which states
  nothing.

Layers, as filed and as the dependencies force: Layer 1 (§§1–4), the modular and the topology of the
Hom groups; Layer 2 (§§5–8), scaled weights and tame morphisms; Layer 3 (§§9–11), the modular rank.
Layers 2 and 3 each need only Layer 1 (Layer 2 uses §§1, 3(e); Layer 3 uses §§1–3). They do not
depend on each other, so the filed order is kept. Only Layer 2 needs the polynomial-bound supplier
GrowthBoundsAndRankEstimatesForDepthMatrices.

**Not in this part** (boundaries):
- Gauges and upper-real-valued norms on reduced abelian sheaves, Haar log volumes, nonexpansive
  potentials, precision: OperatorCostsGaugesAndLogVolumePartII.
- Automatic continuity, the metric modular on the collection's Banach objects over a probe site,
  rank as the slope of the modular: OperatorCostsGaugesAndLogVolumePartIII. §12 names this only as a
  comparison, and the design must keep it off every Needs line, since it is a later part.
- Existence and gauge-independence of Haar log volume on saturated probes, closed subobjects, the
  Fubini defect, metric modulars on bounded products, finite Banach rank:
  OperatorCostsGaugesAndLogVolumePartIV. Volume tests, closed images, compact towers, exact
  completion: OperatorCostsGaugesAndLogVolumePartV.
- Probes, their topology and reduced abelian sheaves: the board target EntropyTopologiesAndProbes
  (#50364). That is a supplier of the later parts, not of Part I.
- The calculus of polynomial allowances, polynomial bounds, moderate size and scales:
  GrowthBoundsAndRankEstimatesForDepthMatrices §1(a),(b), §2 (cited, not restated).
- Entropy numbers of operators: SNumbers. Covering numbers: Mathlib. These are used only in the
  classical check.
- The rest of S2 Lemma 55.3 (sums along paths of a graph, matrices, series, small ranks). It is not
  in the files this part restates, and no roadmap on main or in an open pull request states it.

## Final targets

Notation: C is a metric-modular category (a preadditive category with c satisfying (O1)–(O9));
X, Y, Z are objects. F_i → f means convergence along a filter l in the metric d(f, g) = μ(f − g).
Each locator is the filed section, which becomes the README section, followed by the collection's
Lean file:line (V = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Vol, openai/math at a2bbc6f).
All positions were checked.

Definitions (no headline number): metric-modular category, (O1)–(O9) (§1(a); V/Cost.lean:21–35);
𝕜-linear modular (L) (§1(b); V/Cost.lean:43–47); weight at (u, T) and at u (§5;
V/WeightDefs.lean:23–26, :31–39); tame morphism (§8; V/Tame.lean:24–25); admissible exponent and
large-scale Lipschitz constant (§9; V/CostRank.lean:30–36); modular rank (§10; V/CostRank.lean:38–39).

General statements, stated for an arbitrary metric modular ω on a set M (§2(a),(b), §3(a),(c)):
- The crossing value of a nonincreasing h: (0, ∞) → [0, ∞] is inf_r max(r, h(r)) and lies between
  min(r, h(r)) and max(r, h(r)) for every r > 0.
- d_ω(x, y) = inf{r > 0 : ω_r(x, y) ≤ r} is an extended metric on M, finite on each modular space.
  For a translation-invariant ω on an additive group, the modular space at 0 is a subgroup and
  x ↦ d_ω(x, 0) is an additive group norm on it.
- x_i → x in d_ω along a filter if and only if ω_r(x_i, x) → 0 for every r > 0.
- If x_i → x, y_i → y and 0 < r < R, then limsup ω_R(x_i, y_i) ≤ ω_r(x, y), and, for a nontrivial
  filter, ω_R(x, y) ≤ liminf ω_r(x_i, y_i).

Headline statements (the filing's numbering):
1. (1), §2(c). μ(f) = inf over real t of max(e^t, c_f(t)) is an additive group norm on Hom(X, Y)
   (Mathlib `AddGroupNorm`) with min(e^t, c_f(t)) ≤ μ(f) ≤ max(e^t, c_f(t)) for all t. So
   d(f, g) = μ(f − g) makes Hom(X, Y) a metric space and a uniform additive group.
   V/Topology.lean:26–76, :172–176.
2. (2), §3(a). F_i → f along l if and only if c_(F_i − f)(t) → 0 along l for every real t.
   V/Topology.lean:80–93, :105–108.
3. (3), §3(b). Hom(X, Y) is complete. V/Topology.lean:95–101.
4. (4), §3(e). If l is nontrivial, F_i → f, s < t and c_(F_i)(s) ≤ a eventually (a ∈ [0, ∞]),
   then c_f(t) ≤ a. V/Topology.lean:127–137.
5. (5), §4(a). If F_i → f in Hom(X, Y) and G_i → g in Hom(Y, Z) along one filter, then
   G_i∘F_i → g∘f; composition is jointly continuous. V/Topology.lean:139–164.
6. (6), §6(b). F has weight ≤ w at (u, T) as soon as the test (T) holds: for every set κ in the
   universe of ι, every r: κ → ι and v: κ → ℝ with u∘r polynomially bounded in v, and every
   h: κ → ℝ polynomially bounded in v with h ≥ 1, some p polynomially bounded in v has
   c_(F_(r(k)))(w_(r(k)) + σ(T_(r(k)))·p_k) ≤ e^(−σ(T_(r(k)))·h_k) for all k.
   V/WeightBasic.lean:57–71.
7. (7), §6(e). If (F_(r(n)))_n has weight ≤ w∘r at (u∘r, T∘r) for every sequence r: ℕ → ι, then
   F has weight ≤ w at (u, T). V/WeightBasic.lean:258–269.
8. (8), §7(f). If F has weight ≤ w and H (H_i: Y_i → Z_i) has weight ≤ w′ at (u, T), then
   (H_i∘F_i) has weight ≤ w + w′ at (u, T). V/WeightBasic.lean:149–158, :295–299.
9. (9), §7(i). If, for each i, G_i: J_i → Hom(X_i, Y_i) tends to F_i along a nontrivial filter
   l_i, and the family of all G_i(j) indexed by pairs (i, j) has weight ≤ w_i at (u_i, T_i), then
   F has weight ≤ w at (u, T). V/WeightBasic.lean:243–255.
10. (10), §9(d). If r is a large-scale Lipschitz constant of f, u ≥ 0 and c_f(u) ≤ 1, then
    c_f(−t) ≤ r·t + 1 + r·(u + 1) for all t ≥ 0. Hence every large-scale Lipschitz constant is an
    admissible exponent. V/CostRank.lean:112–126.
11. (11), §9(e). If l is nontrivial, F_i → f, and r is a large-scale Lipschitz constant of F_i
    eventually, then r is an admissible exponent of f. V/CostRank.lean:128–137.
12. (12), §10(b). A morphism has at most one modular rank. A modular rank is 0 if and only if the
    morphism is 0. V/CostRank.lean:148–156.
13. (13), §11(a). If every morphism of Hom(X, Y) has a modular rank κ, l is nontrivial, F_i → f
    and κ(F_i) ≤ r eventually, then κ(f) ≤ r. V/CostRank.lean:176–181.
14. (14), §11(b). Under the same hypothesis, let F_n → f, let d: ℕ → ℝ be summable, and let
    κ(F_(j+1) − F_j) ≤ d_j for all j. Then κ(F_n − f) ≤ Σ_(j≥n) d_j for every n.
    V/CostRank.lean:183–198.

The other numbered statements the filing proves also stay in scope: §3(c),(d); §4(b),(c); §6(a),(c),(d);
§7(a)–(e),(g),(h); §8(a)–(e); §9(a)–(c); §10(a),(c); §11(c).

Generality. The filed statements are already at the generality the sources support. The
structure lives on an arbitrary preadditive category, the metric statements are proved for an
arbitrary metric modular, and the rank is defined for every morphism. Nothing is a special case
to generalise.

One addition is recommended, beside the filed targets: the classical instance, now only a check
of §1. Over ℝ or ℂ, c_T(t) = log of Mathlib's `Metric.externalCoveringNumber` of T(B_X) at radius
e^t is a 𝕜-linear metric modular on Banach spaces with bounded linear maps. It is the only
non-trivial model in the filing, and it ties the axioms to SNumbers. Neither Mathlib nor Tau Ceti
has a bundled category of Banach spaces over 𝕜 (only `SemiNormedGrp`). So the design may state it
on an ad hoc bundled category, or keep it as a check if that definition is too heavy for
`Suggested.lean`.

## Suppliers

On main or in the pinned libraries:
- Mathlib: `CategoryTheory.Preadditive` (with `Preadditive.leftComp`, `rightComp`, `moduleEndRight`),
  `CategoryTheory.Linear` (`Linear.leftComp`/`rightComp`, `Linear.ofRingMorphism`), `RCLike`,
  `AddGroupNorm` with `AddGroupNorm.toNormedAddCommGroup` (additive form of
  `GroupNorm.toNormedCommGroup`), `EMetric.complete_of_convergent_controlled_sequences`, `HasSum.map`,
  `summable_nat_add_iff`, `Summable.sum_le_tsum`, `tendsto_sum_nat_add`, `IsLeast`, `IsLeast.unique`,
  `IsUpperSet.Ici_subset`, `Asymptotics.isBigOWith_top`, `tendsto_nhds_unique`, `dist_triangle`.
  Comparisons only: `Metric.HasCoveringExponent`, `CategoryTheory.JointlyMono₂`. For the classical
  check: `Metric.externalCoveringNumber`, `Metric.externalCoveringNumber_le_coveringNumber`. All were
  found at the pin.
- Tau Ceti: `GroupNorm.ofLeftInvariantMetric` (TauCeti/Analysis/Normed/Group/ConjInvariant.lean).
  It is **multiplicative only** and asks for a `MetricSpace`: the pin has no additive form. §2(b)
  should cite the two Mathlib pieces it packages, in their additive forms
  (`NormedAddGroup.ofAddDist'` and `normAddGroupNorm`, both present), or transport through
  `Multiplicative`. For the classical check: `ContinuousLinearMap.entropyNumber`,
  `entropyNumber_eq_iInf_externalCoveringNumber`, `entropyNumber_add_index_le`,
  `entropyNumber_comp_add_le_mul`, `entropyNumber_zero` (TauCeti/Analysis/Normed/Operator/SNumbers/
  Entropy/Basic.lean), `TauCeti.coveringNumber_le_of_subset_closedBall`,
  `TauCeti.div_pow_finrank_le_externalCoveringNumber_closedBall`
  (TauCeti/Analysis/Normed/Module/CoveringNumber.lean).
- SNumbers (main): SN-D01 (entropy numbers through external covering numbers), SN-D03
  (additivity), SN-D04 (multiplicativity), and SN-D02 (e₀(T) = ‖T‖ over RCLike). SN-D02 is the
  section behind `entropyNumber_zero`, which the filing cites without naming it. All are for the
  classical check only.
- CoarseGeometryOfGroupsDictionary §1.2 (main): (L, C)-coarse Lipschitz maps, L ≥ 1. This is for
  the comparison in §9.

On the board only (sequencing):
- GrowthBoundsAndRankEstimatesForDepthMatrices: its conventions (ℓ(x) = log(1 + |x|)), §1(a),(b)
  (allowances, polynomial bounds, moderate size and their rules) and §2 (sc(T) = max(1, T), moderate
  size at a scale). It is target #50365, **claimed**, and not on main, in an open pull request or
  in the merge order. The filed §1(a),(b) and §2 of that target state exactly what Part I cites.
  Layer 2 only. It must precede this roadmap in the merge order. Until it merges, the section
  check will report its citations UNRESOLVED.

No addition is asked of any supplier ("No section writes an addition"). Every declaration the filing
names was found at the pin. The only correction is the additive form of
`GroupNorm.ofLeftInvariantMetric` above.

## Consumers

None exists yet on main, in an open pull request, on the board or in the merge order (all searched).
The filing names these consumers:
- later parts of this roadmap: OperatorCostsGaugesAndLogVolumePartII, PartIII (the metric modular
  on Banach objects, the rank as a slope) and PartIV (metric modulars on bounded products, finite
  Banach rank);
- WeightedOperatorSeriesAndLatticeMaps (with PartII), BanachRankAndIntegralForms (with PartII,
  PartIII), LatticeRealizationsAndTheProductFormula;
- the heaviest users among the family's 119: LocalConditionsAndMatricesAtFinitePrecisionPartIV,
  MomentBoundsTimeOperatorsAndPrecision (with PartII), RapidListsPropagatorsAndMatrixDecayPartV,
  PartVI, ShortStarsAndFiniteDepthTransfers, CostsOfOperatorsAndHalfSpaceProjectorsPartII;
- the end goal LeadingTermsOfLFunctionsOfAbelianVarieties.

Related board target, not a consumer of the filing: GrowthBoundsAndRankEstimatesForDepthMatricesPartII
(#50377) treats abstract weight systems, tagged predicates with laws. The scaled weights of §5 are a
natural model of them, but neither filing states that instance. A roadmap that proves it must come
after both.

## Sources

- OAI26SAC2 (certified, author-page, Apache 2.0): OpenAI, *Synthetic arithmetic cohomology II.
  Comparison to Galois cohomology*, December 25, 2026 edition, openai/math at a2bbc6f. It is cited
  in §12 only. Cite by printed number and page: Definition 55.1 and the remarks after it
  (p. 388); Definition 55.2 with (55.1), the remarks after it, and Lemma 55.3 (p. 389); the
  sentence of the proof of Lemma 55.3 that invokes Propositions 4.6 and 4.10 (p. 390). **The
  filing's "l." numbers (l.18280–18355) do not match the text of this PDF.** They must not be
  carried into the README; printed numbers replace them.
- OAI26lib (certified, author-page, Apache 2.0): the collection's formal library, openai/math at
  a2bbc6f. The BirchSwinnertonDyer/BSD folder is not at the December 19 commit 25d68c0. Files
  restated: V/Cost, V/Topology, V/WeightDefs, V/WeightBasic, V/Tame, V/CostRank. Dictionaries and
  comparisons: V/Scalars, V/Ban/VolCost, BSD/Bound/Defs, BirchSwinnertonDyer/TopCat. Every one was
  read at that commit, and every filed file:line position checked out.
- Chi10 (uncertified, paywalled; DOI 10.1016/j.na.2009.04.057): V. V. Chistyakov, *Modular metric
  spaces, I: Basic concepts*, Nonlinear Analysis 72 (2010). This is optional attribution for the
  notion of a metric modular. Its text was not read, so no statement may be cited from it by
  number. The general statements of §§2–3 carry complete routes without it.

Nothing needs a new text: `needs-references.toml` is not written.

## Risks

- **Board-only supplier.** Layer 2 rests on GrowthBoundsAndRankEstimatesForDepthMatrices, which
  is only a claimed target. Its section numbers may change in its design, and this design must then
  re-point its citations. Layers 1 and 3 do not depend on it.
- **Acceptance test.** Headlines (6)–(9) need polynomial allowances, which are in neither pinned
  library. `Suggested.lean` must carry a simple definition of an allowance (nonnegative, monotone,
  at most (2 + x)^n on x ≥ 0), or unfold it in the statements. That duplicates the supplier's
  definition until it lands. The classical instance, if promoted, needs a bundled category of
  Banach spaces that neither library has.
- **Additive group norm.** `GroupNorm.ofLeftInvariantMetric` has no additive form at the pin (see
  Suppliers).
- **Status wording.** The six restated files contain no `sorry`, `admit`, `axiom` or
  `native_decide`, but their import closure (BSD/Bound/Scale, Bound/Basic, Bound/Tactic, TopCat)
  was not checked. The Statuses should say "proved in the files the Source lines name" and keep
  the filing's list of deductions, which have no declaration.
- **Forward references.** §12 and the classical check of §1 mention the Banach objects over a
  probe site and PartIII. These are comparisons only and must stay off Needs lines.
- **Name clash.** The Lean calls μ `gauge`, while Part II's "gauges" are different objects. The
  README should not call μ a gauge.
- No source is unreadable, and no foundation lies far above the library: every route is
  elementary from (O1)–(O9) and the named declarations.
