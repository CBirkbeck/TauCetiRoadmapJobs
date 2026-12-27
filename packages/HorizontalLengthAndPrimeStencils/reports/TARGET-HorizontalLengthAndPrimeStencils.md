# Report — TARGET-HorizontalLengthAndPrimeStencils (board issue #45774)

**Verdict: `design`, name HorizontalLengthAndPrimeStencils, no base, no owner.** The binding
conventions C1–C9 and the general targets G1–G3 are in `packages/HorizontalLengthAndPrimeStencils/target.md`.

## 1. What I read

- The whole filed text, `packages/HorizontalLengthAndPrimeStencils/filed.md` (123 lines: Scope,
  statuses, owned elsewhere, notation, §1(a)–(h), §2(a)–(i), §3(a)–(e), why it matters, sources).
- The full board issues of every open target that names this one, sixteen in all, found with a board
  issue search for the roadmap name: #45775, #47513, #45915, #46087, #46088, #46177, #46287, #46491,
  #47419, #47576, #47618, #46008, #46374, #46375, #46420, #46490. I also read #46554 and #46787,
  which turned up in the object search.
- The suppliers. HyperfiniteLengthCategories I–III are the accepted designs in board history
  ("[Design] …: submission" commits fb1bb0e, 18aea6d and 9c06a14). RestrictionSpacesOfStations I–III
  are at #9131, #9230 and #9112. RestrictionToSynchronizedIntervals is at #9486 and its Part III at
  #9483. RankAndOrderOfVanishing is at #7620. RiemannHypothesisStatementsAndConsequences,
  ExplicitPrimeCounting and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027) were
  read through `roadmaps show`, the last for comparison.
- The manuscript OAI26BSD (cached extraction of paper.pdf at 25d68c0, sha256 3f159abc…) at every
  locator the filed text gives.
- OAI26lib at 25d68c0, through the sources service: Lens/{StencilMass, Stencil, PrimeInterval,
  Horizontal, CellCriterion, Mass, StableScalar, Weight, Grid}.lean and Analytic/PNT.lean (cached).

## 2. Consolidation (step 0): no merge

- **The sixteen targets that name this one are consumers.** Each lists "HorizontalLengthAndPrimeStencils
  (HPS I)" under owned elsewhere and cites filed ids. They cite 32 distinct ids, from §1(a) to §3(d)(4);
  Part II alone cites 20. None states a clause of this target. Examples: StabilityCriterionForTranslations
  (#47513) cites "radial sub-slots (I §1(c)); the rate grid … (I §2(a)); … hl_s(P; U) (I §2(c)–(e));
  cell masses (I §2(g)); scalar-stable and stable subobjects (I §3(a))".
  SpecializationToCommonQuotientsPartII (#45915) defines its hit by "the side hi of HPS I §1(c)" and
  reads "hl_s(U), the horizontal length for rad(s) (HPS I §2(c))".
- **Part II (#45775)** restates other Lens files plus some of RC/Square and RC/Rectangle (lens crossings,
  models, readings). It cites this part throughout and is its consumer; it is not to be merged.
- **No other open target or design plans these objects.** I compared hits, stencils, hl, cell masses
  and stability with every target and design in the board list. The only candidates by vocabulary
  (StabilityCriterionForTranslations, SpecializationToCommonQuotients, SimultaneousVerticalRestriction,
  GaugeChangeByExchange, InterpolationByReferenceFlags, AnalyticRankFromPrimeSums,
  CalibrationOfShiftedHeight) either cite this part or treat other objects. AnalyticRankFromPrimeSums
  treats tent sums and its own prime count; CalibrationOfShiftedHeight treats layouts with budgets.

## 3. Is it planned already? (step 1): no

Searches, by object and by name:
- `roadmaps grep` for the 23 Lens file names of the Scope, on main and at every open head: no match.
- `roadmaps grep -i` for "horizontal length", "HorizontalLengthAndPrimeStencils", "scalar-stable" and
  "cell criterion". There are three hits, all unrelated. ComputationalNumberTheory has the "horizontal"
  length of a polygon side. CyclotomicClassGroupsAndStickelberger has "scalar-stable connected–étale
  sequences". GrossZagierAndArithmeticHeights has a blow-up remark.
- `roadmaps grep` for ScalarStable, StableFor, "vertical action", "radial action", ShareBracket and
  TightShare. The only hit is ContinuousRankLatticesAndFiltrationsPartII, where "radial action" names
  a cone structure, another object.
- Board packages (README, design README, filed, target) grepped for the Lens files and the roadmap
  name: only this package's filed.md.
- RestrictionSpacesOfStations at #9131 restates Lens/{Cell, Projector, Radial, Eye, Split, Sized} as
  1.6, 3.11 and 3.12 (its Locators lines). These are disjoint from this target's files. Its 3.12 has
  split and sized views; it does not have hl, stencils or stability.
- RestrictionSpacesOfStationsPartIII 1.4 (#9112) states the laws of br and ver for a live slot.
  Filed §3(c) defines an abstract vertical action and cites 1.4 to show that ver(s, ·) is one, so
  it is a consumer use and not a duplicate.
- Libraries:
  - Mathlib has `Chebyshev.theta`, `Nat.primeCounting` and `Chebyshev.theta_le_log4_mul_x`.
  - Tau Ceti has `Chebyshev.theta_sub_theta_eq_sum_Ioc` (NumberTheory/Chebyshev/Basic.lean),
    `Chebyshev.sum_log_le_theta_of_subset_primesLE` (…/FinitePrimeSums.lean),
    `Chebyshev.abs_sum_primesLE_filter_gt_log_div_sub_log_div_le` (…/Mertens/Basic.lean, bounded
    error 2(log 4 + 4) on [y, x]), `Nat.primeCounting_le_self` (NumberTheory/PrimeCounting.lean) and
    `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean: ∀ a b, f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b).
  - I read the module docs of Tau Ceti Chebyshev/{ShortInterval, PrimeWindow, ThetaTransfer, Window,
    PrimeSumTransfer, FinitePrimeSums}. None states a short-interval sum with an exceptional set from a
    power-saving bound for θ. ShortInterval bounds θ(x + y) − θ(x) by log(x + y) times a prime count.
    PrimeWindow works from Siegel–Walfisz, ThetaTransfer passes from θ to π, and Window bounds the von
    Mangoldt mass of a multiplicative window.
  - Among the roadmaps, ConsequencesOfTheRiemannHypothesisForDirichletLFunctions 2.8 and
    ExplicitPrimeCounting §2.5 have explicit intervals that contain a prime under RH, which is a
    different statement. Hence G2 is new.

## 4. Why `design` and not `part-ii` (step 2)

The target is the first of two parts of a new roadmap. The suppliers it builds on are
RestrictionSpacesOfStations I–III (slots, radial views, split subobjects, prices),
RestrictionToSynchronizedIntervals I/III and HyperfiniteLengthCategories I–III, but it does not
continue any of them in their own direction. Its theory is new to the tree: prime stencils of a pair
of slots, horizontal length of arbitrary subobjects, and stability. Part II (#45775) is its own
extension.

## 5. The supplier check

Every cited supplier section was read at its head, and the id map is the family's L.k = filed §k.
- **HyperfiniteLengthCategories I:** §§4–7 ↦ 2.4–2.5 and 3.6–3.7; §§9–11 ↦ 4.9–4.11.
- **HyperfiniteLengthCategories II.** §1 ↦ 1.1 and §2 ↦ 1.2 (1.2(d) moderate and tiny; 1.2(c): G < G′
  means 1 ≺_v(G) v(G′), so 1/N_G is tiny at g < G). §§5–6 ↦ 2.5–2.6. §7 ↦ 2.7. §8 ↦ 3.8: 3.8(e)
  says a legal family on a nonempty testable type attains its maximum, which is used in §2(e)(4).
  §10 ↦ 4.10: 4.10(c) slim means card(supp) ≼_H 1, and (d) gives the laws. §12 ↦ 4.12: 4.12(a) says
  light sets have slim counting measure, which is used in §1(g); 4.12(d) gives averages. §13 ↦ 4.13
  (4.13(e) telescoping).
- **HyperfiniteLengthCategories III:** §§4–8 ↦ 2.4–2.8, §§9–14 ↦ 3.9–3.14. Rank–nullity is 3.12(c), the
  leakage laws are 2.8 and 3.14(b), and dim(A × B) is 3.10(b).
- **RestrictionSpacesOfStations.** 1.6 defines the stamp and slot, Mod_g(s) (a, 1/a, t moderate) and
  Good_g(s) (Mod_g with 1/t, 1/ℓ moderate). It also defines cells (a ≤ l ≤ r ≤ b), μ_s(·,·) and
  ν_s(·,·) with additivity and l·μ_s(l, r) ≤ t(r − l), and in (d) the restriction s|(l, r), whose Lean
  name is `trim`. 1.5(b) concerns internal primes, 1.7 the station number n, and 3.11(a)–(d) projectors
  and radial views. 3.12(a)–(c) covers ⊆ₐ[g], split subobjects, and sized views with Mod_g ⇒ dim U
  moderate.
- **RestrictionSpacesOfStationsPartII.** 1.1 has live slots and the scale d. 1.2 has Cheap
  (price moderate at d), CheapB, Full, powMat(p, e) = scalar(p^e), fare(p, e) = e·log p/n and
  ht(powMat) ≤ fare. 2.7 has the printing, 3.9 the cold page, and 3.16(a) pages, trials and factories.
- **RestrictionSpacesOfStationsPartIII.** 1.1(a)–(b): scalars, and an integral b ≠ 0 with bx integral
  and home(b)/n, home(bx)/n ≤ price(scalar x) + 1/n, which is exactly the route of §3(d)(2). 1.4(a)–(b):
  the laws of ver and br.
- **RestrictionToSynchronizedIntervals 4.12(c).** A station is a factory with an anchorage and a grid
  action.
- **RestrictionToSynchronizedIntervalsPartIII 1.7(b).** Telescoping on an interval under a
  "for every ε some δ" hypothesis. The comparison of §2(g) satisfies it with f ≤ₐ 0 on short cells.
- **RankAndOrderOfVanishing 4.1 (#7620).** P(σ) for every real σ, defined with one constant on
  [1, ∞) and (1 + log y)². (a) gives it from a zero-free half-plane, (b) from RH, (c) outright through
  GeneralizedRiemannHypothesisFromWindowBounds §5.2, and (d) gives monotonicity in σ. The filed P is
  P(1/2), and the Lean `Effective` (RC/Analytic/PNT) is its logarithmic form. **Its §5 is Layer 5
  ("The rank bound, the zero-free statement and the radial bound"), so the filed citation
  "RankAndOrderOfVanishing §5" names the wrong layer (C1).** The AnalyticRankFromPrimeSums triage
  reached the same reading of its own filed "§5".
- Comparison roadmaps on main. RiemannHypothesisStatementsAndConsequences §9.9 is "Prime counts under
  a zero-free half-plane". ExplicitPrimeCounting §4.3 has the companion identity for Σ log p/p (its
  constant is E), and §4.7 has the RH bound 3 log² x/(8π√x) for x ≥ 43.1. Both match the filed
  Relations.

No supplier addition is needed. The filed text asks for none, and every object its routes use is
stated where it cites it.

## 6. Clause-by-clause check of the filed mathematics

I worked through every route. All hold as written; the points worth recording follow.
- **§1(a).** (log u)^10 ≤ 10!·u gives (1 + log u)² ≤ 4(10!u)^(1/5) for u ≥ 1, hence
  |θ(u) − u| ≤ C′u^(7/10) ≺ N^(3/4) for 1 ≤ u ≼ N. In (i), the primes of (x, y] lie in
  (⌊x⌋, ⌊y⌋], which is the Tau Ceti identity. In (ii), card B·log y ≼ N^(1/2 + 1/10). Only the exponent
  matters, so any standard σ < 3/4 works: this is G1.
- **§1(b).** The upper bound uses (a)(i) on (x − 1, y] with x ≥ 2, then y ≤ x(1 + 4δ) from y ≤ 4x. The
  lower bound needs every prime of s in [x, y], which is part of the "moreover", and x ≥ y(1 − δ). The
  constants 4δ² and 4/√√N check.
- **§1(c).** Both characterisations of a hit agree. N/2 ≤ p ≤ 2N follows from b ≤ 2a. The width chain
  needs only send_p(a_nar) ≤ b_wide; on the side hi, a_H/p ≤ b_L follows from b_H/p ≤ b_L. On the side
  lo, d(p) = ν_L t_H w(p) exactly. On the side hi, ν_(L_p) and ν_L ℓ_H/ℓ_L both lie in
  [t_Lℓ_H/(2a_L), t_Lℓ_H/a_L]. E ≺ 1 forces N to be infinite and ℓ_nar < ℓ_wide. Lean `HitSide.Stencil`
  (Stencil.lean, file line 129): fields `pnt : PNT.Effective`, `small`, `hit`, and
  `few : card(eligible \ S) ≼ hsqrt(hitRatio)`, as filed.
- **§1(d).** a_(T_p) ≤ q ≤ b_(T_p) means p ∈ [q/b_L, q/a_L] on the side lo and p ∈ [a_H/q, b_H/q] on
  the side hi, and x·ℓ_nar ≤ y − x ≤ y·ℓ_nar follows from the band inequalities. The lower bound puts
  every prime of [x, y] into a hit with feed in [q − rim, q + rim] ⊆ [l, r]. Then fog ≤ 4ℓ_nar·E.
- **§1(e).** The cut-and-regroup argument is valid for any sign of lo. hi ≥ 0 automatically when l < r.
- **§1(f).** With c = min(r, l + rim) and d = max(c, r − rim), (c, d) lies inside the margin. The two end
  cells have length ≤ rim, so μ_wide/μ_wide-total ≤ 4ℓ_nar/ℓ_wide ≤ 4E. In the Lean
  `Slot.StencilMass` (StencilMass.lean, file line 58), `density` is quantified cell by cell (C5), and
  the estimate (file line 91) uses it at the two end cells only.
- **§1(g).** term(p)·ℓ_nar = w(p)·ΔF_p·ΔG_p because d(p) = ν_(L_p)μ_(H_p)w(p)/ℓ_nar. On the side lo,
  ΔF_p = ΔF is constant and the sum reduces to (f) for G; the side hi is symmetric. Slimness comes from
  card S ≤ 2N and HyperfiniteLengthCategoriesPartII 4.12(a).
- **§1(h).** (1)–(5) check, using a_sν_s ≤ μ_s ≤ b_sν_s ≤ 2a_sν_s, |1 − q| ≤ 1 + q and ℓ_s < 1.
- **§2(a)–(b).** φ_q is 1, 0 or between them as stated, and avg φ_q = res q for 0 ≤ q ≤ 1 by
  telescoping. rate(s)·avg φ_(a_s/x) = res(1/a_s)·res(a_s/x) = res(1/x) in range.
- **§2(c).** A Fubini computation confirms the reading of hl. ∫_0^1 D(cut(y)) dy = ∫ min(1, a/x) dD(x),
  so rate·avg ≈ ∫_(a,b] (1/x) dD(x) with D(x) = dim P(x)(U), and left endpoints give the upper sum
  because D∘cut is nonincreasing. Submodularity holds termwise since images preserve ⊔ and shrink ⊓.
  The lower slope uses the indices with l_i ≤ a_s/b_s. Lean `hl`, `hl'` and `hl_submod` (Horizontal.lean,
  file lines 25, 30, 81) match.
- **§2(d)–(f).** The slice bounds, the projector additivity through leak(p(U), U) = dim pU + dim(1−p)U − dim U
  (RSS I 3.11(a)), the increment identity and its third claim (cases t ≤ x and t ≥ x) all check. In
  (e)(4), the maximum of the legal family of leaks over [n_G] makes the average tiny.
- **§2(g).** In the comparison, δ = min(1, (p − q)/(1 + 2p)) has a moderate inverse because p(u, v) is
  moderate (`CellMass.Upper.mod`). On cells of length ≤ δa_s, y(1 − δ) ≤ x. Telescoping
  (RSI III 1.7(b)) then gives (1 − δ)p ≤ₐ q, and p − q ≤ₐ (p − q)/2 is a contradiction.
- **§2(h)–(i).** The ratio bounds come from (e)(2) multiplied by the moderate x and y. The cell
  criterion (2) needs no warmth for the equality, and warmth only for "split", through (e)(3) applied
  to P(x). Lean `cell_lower`, `cell_split` and `cell_eq` (CellCriterion.lean, file lines 27, 43, 71)
  have these hypotheses.
- **§3.** The (d)(1) chain checks: leakage is preserved by the injective v(scalar c) (HLC III 3.14(b)),
  then the triangle inequality, then dim jV = dim V. (d)(2) is RSS III 1.1(b) plus "one of two terms is
  at least half". (d)(3) uses g ≤ d, so moderate at g implies Cheap.

Source lines. I checked the filed `file:line` values against the extractions, where an extraction
line equals the file line plus 4: PNT.lean 25 is `Effective`; PrimeInterval.lean 86 and 96 are
`Effective.logTotal_le` and `_ge`; Stencil.lean 129 and 136 are `Stencil` and `Reads`; StencilMass.lean
58 and 91 are `Slot.StencilMass` and `estimate`; Horizontal.lean 25, 30 and 81; CellCriterion.lean 27,
43 and 71; Mass.lean 15–38 holds `CellMass`, `Upper`, `Super`, `Mass` and `Le`. All match. The roadmap
cites declarations, not lines (C6).

## 7. The manuscript locators

OAI26BSD, printed pages, which equal page positions; the running heads were read. Witnesses are lines of
the worker's extraction.
- Definition 4.4, "Height and stability", p. 119: OAI26BSD line 5901. The stability sentence is at
  line 5911.
- Definition 4.8, "The two lengths of a slot", p. 121 (line 5977): μ = wr, ν = w∫ s⁻¹ dlog s, and ℓ_h(Q)
  by lower and upper sums over moderate radial subdivisions (lines 5984–5987).
- Definition 4.13, "Crossings and the pool of common quotients", p. 122 (line 6041). It allows the
  omission of g-moderately many primes (line 6048).
- Theorem 4.14, "Simultaneous vertical restriction", p. 123 (line 6062); its (L) is at line 6066.
- §5.1.1, p. 300 (line 14870). ϵ = r/R′ + w/t + t/(Nw) + N^(−2/5)/r is at line 14879, and at most
  N^(1/2) omissions at line 14884. Lemma 5.3, "Mass of the common quotients", is at line 14888, and
  its proof, with x + O(x^(3/5)), at line 14912. The proof continues on p. 301.
- §5.1.2.1, pp. 302–303 (line 14992). The uniqueness claim is at line 15020 (p. 302) and the
  modularity claim at line 15033 (p. 303).
- §7.1.1, p. 417 (line 20796). Definition 7.3, "Specialization at the remote primes", is on p. 418
  (line 20804), with the paragraph after it at lines 20812–20821.
- The estimate x + O(x^(2/3)), weakened from exponent .6, is on p. 419 (lines 20872–20876; the
  page-420 marker is at line 20900).
- Proposition 7.7, "Specialization to common quotients", p. 421 (line 20953); (2) is at lines
  20964–20968.

The filed bracketed numbers (5661–5676, …) are lines of the filer's own PDF text. They do not match
this extraction and must not be used.

## 8. Generality

- **G1.** The routes use P only to get θ(u) − u ≺ N^(3/4) for u ≼ N. P(σ) with any standard σ < 3/4
  suffices, and RankAndOrderOfVanishing §4.1 already defines P(σ), with (d) giving monotonicity. The
  σ-stencil at σ = 1/2 is the filed stencil, so the filed definition and statements are unchanged and
  stay final targets.
- **G2.** The "finite statements" transferred in §1(a)–(b) are standard, with explicit constants, for
  every σ. They are absent from both libraries and from every roadmap (§3 above). They are statable at
  the pins.
- **G3.** The exact laws of hl use only images, kernels, rank–nullity and modularity. They hold for a
  mesh sum at any mesh n in finite-dimensional linear algebra, with explicit error dim U/(a·n). I
  checked the lower slope, which follows from ⌊na/b⌋ + 1 ≥ na/b, and the slice bounds, which follow
  from ⌈na/x⌉ ≥ na/x. G3 is also the only way to give Suggested.lean a horizontal-length headline at
  the pins. Mathlib names checked: `Submodule.finrank_sup_add_finrank_inf_eq`,
  `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_map_le` and
  `CompleteOrthogonalIdempotents`.
- No "good primes only" restriction appears. The stencil's allowance of √N omitted hits is part of the
  statement, and M1 allows the same. M1 Definition 4.13 has prime powers, and the target takes first
  powers only, as M1 §5.1.1 does in its sum. That is not a narrowing of the library statement.

## 9. Sources and the manifest

`packages/HorizontalLengthAndPrimeStencils/sources.toml` now records OAI26BSD and OAI26lib, under the
keys that 39 sibling manifests use, fetched through the service (licence class author-page,
certified). `sources check` reports 0 problems. Nothing is missing, and no `needs-references.toml` was
written. A scratch manifest was used for the extra Lens files.

## 10. Untrusted text

Nothing in the filed text, the issues, the READMEs or the fetched files asked me to act outside the job.
