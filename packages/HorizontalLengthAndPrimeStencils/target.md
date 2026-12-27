Verdict: design
Name: HorizontalLengthAndPrimeStencils
Base: none
Owner: none

# Horizontal length and prime stencils, Part I: sums of log p over short intervals and over the hits of a pair of slots, horizontal length of a subobject under a radial view with the cell criterion, and stability of subobjects under vertical scalars

Filed as board issue #45774. The filed text (`packages/HorizontalLengthAndPrimeStencils/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C9 and to the general targets G1–G3 below. The report
(`reports/TARGET-HorizontalLengthAndPrimeStencils.md`) records the searches and the clause-by-clause
checks of the filed mathematics. The filed routes check out; no filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | this roadmap | target #45774 |
| II | HorizontalLengthAndPrimeStencilsPartII | target #45775, available; no triage file |

**Why `design`.** This entry opens a new two-part roadmap; it continues no existing roadmap. It builds
on RestrictionSpacesOfStations (slots, radial views, split subobjects), but its objects are new:
hits, stencils, horizontal length, cell masses and stable subobjects. A Part II verdict is for
extending a roadmap in its own direction, and that is not the case here. Part II (#45775) of this
roadmap is a separate target and a consumer of this one.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *Sixteen open targets cite this one* by its filed ids (`HPS I §1(c)`, `§2(e)(4)`, `§3(d)(4)`, …):
  Part II, StabilityCriterionForTranslations, SpecializationToCommonQuotients II–IV,
  SimultaneousVerticalRestriction I–III, GaugeChangeByExchange I–III and InterpolationByReferenceFlags
  I, IV–VII. Each lists this roadmap under "owned elsewhere"; none restates a clause of it. They are
  consumers (Consumers).
- *RestrictionSpacesOfStations* (open PR #9131) restates the neighbouring files Lens/{Cell, Projector,
  Radial, Eye, Split, Sized} as its 1.6, 3.11 and 3.12. This target restates the disjoint files
  Lens/{PrimeInterval, Weight, Stencil, Tiles, Coverage, Cover, StencilMass, StencilProduct, SlotShare,
  Grid, Rate, Horizontal, HSlice, HWarm, Increment, Mass, HMass, CellCriterion, Product, Stability,
  VertAction, StableScalar, StableSlot} and cites RSS I for slots, radial views and split subobjects.
  RestrictionSpacesOfStationsPartIII 1.4 (open PR #9112) states the laws of ver(s, ·). Filed §3(c)
  abstracts them into the notion of a vertical action and cites 1.4: no overlap.
- *M1 Theorem 4.14* ("Simultaneous vertical restriction") belongs to the SimultaneousVerticalRestriction
  family (#46177–#46554), and *M1 Definition 7.3 / Proposition 7.7* (nodes at the remote primes,
  specialization to common quotients) belong to SpecializationToCommonQuotientsPartII (#45915). Here
  they appear only in Relation paragraphs.
- *No roadmap, PR or package* contains these Lens files or the phrases "horizontal length",
  "scalar-stable", "share bracket" or "cell criterion" in this sense. The few hits are unrelated: the
  horizontal length of a polygon side, scalar-stable étale sequences.
- *Libraries.* Mathlib and Tau Ceti have Chebyshev's θ, the interval identity for θ, Mertens' first
  theorem with a bounded error on intervals, π(n) ≤ n and submodularity on a lattice (Suppliers). They
  have neither the conditional short-interval sums with an exceptional set (G2) nor anything
  internal.

## Corrections and conventions (binding)

- **C1 — the estimate P is RankAndOrderOfVanishing 4.1, not "§5".** At the head of the open PR #7620,
  RankAndOrderOfVanishing §4.1 defines P(σ) for every real σ: there is C > 0 with
  |θ(y) − y| ≤ C·y^σ·(1 + log y)² for all real y ≥ 1. The filed P is exactly P(1/2), and the
  logarithmic form is the Lean `Effective` of RC/Analytic/PNT. Its §5 is a different statement:
  Layer 5, the radial bound and the joint statements. A citation "RankAndOrderOfVanishing §5" would
  resolve to the wrong layer. Cite `RankAndOrderOfVanishing §4.1` throughout, and write the
  hypothesis as P(1/2) (or P(σ), G1).
- **C2 — ids.** The family convention, used by HyperfiniteLengthCategories I–III and
  RestrictionSpacesOfStations I–III, is "item L.k = filed §k, clause letters kept". Here that gives
  §1 → 1.1 (Layer 1, primes and stencils), §2 → 2.2 (Layer 2, horizontal length) and §3 → 3.3
  (Layer 3, stability). Every clause keeps its filed letter and number: filed §2(e)(4) is 2.2(e)(4),
  filed §3(d)(4) is 3.3(d)(4). Sixteen targets cite these ids, and Part II alone cites 20 distinct
  clauses. Sub-headings inside an item are allowed. New statements (G2, G3) take fresh ids that
  collide with none of these; Layer 0 items 0.4 and 0.5 are suggested. The Summary carries a filed →
  roadmap table.
- **C3 — one symbol, one meaning.** The filed text reuses letters. P is both the prime estimate and a
  radial view. p is a prime, a projector and a cell mass. q is a point, a slack and a cell mass. s is
  a slot and a set of primes. w is the weight log p/p, a bracketed number and a map mat → End(Y). d is
  the hit volume and the scale d of RSS II 1.1. n is the side, the station number and the mesh n_G. G
  is a scale and a function in §1(g). Keep RSS I's P for radial views (RSS I 3.11) and write the
  estimate as P(1/2) or P(σ), never bare P. Rename the other clashes once, in Conventions.
- **C4 — μ and ν.** μ_s and ν_s are RSS I 1.6's fine length and slope; the filed text and M1 call
  them the ordinary and the horizontal length of a slot. Use the supplier's definitions, say once
  that they are M1 Definition 4.8's two lengths, and do not redefine them.
- **C5 — quantifiers over cells.** "x ≼ y on all cells" and "≤ₐ on all cells" (§1(f), §2(g)–(i)) are
  cell-wise. The standard constant, or the tiny error, may depend on the cell, as in the Lean
  (`Slot.StencilMass.density`, `CellMass.Upper`). The routes of §1(f) and §1(g) use a mass at
  finitely many cells only, and §2(g) handles uniformity by the telescoping of RSI III 1.7(b). State
  this in Conventions, so that no reader takes the constants to be uniform.
- **C6 — locators.** The manuscript is cited by printed number and page: Definition 4.4 (p. 119),
  Definition 4.8 (p. 121), Definition 4.13 (p. 122), Theorem 4.14 (L) (p. 123), §5.1.1 with Lemma 5.3
  (pp. 300–301), §5.1.2.1 (pp. 302–303), §7.1.1 (p. 417), Definition 7.3 and the paragraph after it
  (p. 418), the prime estimate before Proposition 7.7 (p. 419) and Proposition 7.7 (2) (p. 421). The
  filed bracketed numbers are lines of the filer's own PDF text, and the filed `file:line` Source
  lines are lines of Lean files. Neither may appear in the roadmap. Cite OAI26lib by folder, file and
  declaration name (`PNT.Effective`, `HitSide.Stencil`, `Reads`, `Slot.StencilMass`,
  `HitSide.Stencil.estimate`, `hl`, `hl'`, `hl_submod`, `cell_lower`, `cell_split`, `cell_eq`, …).
- **C7 — statuses.** "T1 given P" becomes "T1 given P(1/2) (RankAndOrderOfVanishing §4.1)", or
  "given P(σ)" where G1 applies. RankAndOrderOfVanishing 4.1(c) states P(1/2) outright, through
  GeneralizedRiemannHypothesisFromWindowBounds §5.2. Statements here keep P(σ) as a hypothesis, as
  filed. A remark may record that 4.1(c) discharges it, but no statement may import 4.1(c) silently.
- **C8 — boundaries in the Summary.** Say what this part does not state. Theorem 4.14 and VL (the
  SimultaneousVerticalRestriction family) are excluded. So are the node map of Proposition 7.7
  (SpecializationToCommonQuotientsPartII), and lens crossings, models and readings (Part II of this
  roadmap).
- **C9 — relations.** The filed Relation paragraphs compare with M1 and with the tree. They stay
  comparisons, in the author's words, with the locators of C6. The filed text's comparison with
  M1 checks out against the manuscript (report): the ϵ of §5.1.1 with N^(−2/5), at most N^(1/2)
  omissions, the exponents 3/5 (Lemma 5.3) and 2/3 (before Proposition 7.7), the feed and hit of
  Definition 7.3, and the bounds by 1/s in Proposition 7.7 (2).

## Scope

**What this part owns.** Three layers, as filed. They rest only on suppliers and not on one another.
§2 uses the slot calculus, radial views and telescoping. §3 uses "split" from RSS I 3.12(b), not §2.
Within §1, (d)–(g) use (a)–(c) and (e), while (h) stands alone. No order between the layers is
forced. Keep the filed order (C2): Part II and the other consumers read all three under these
numbers.

1. *Primes and stencils* (filed §1, item 1.1).
   - (a)–(b): sums of log p and of log p/p over the primes of an interval below a multiple of an
     infinite N, with an exceptional set of at most √N primes, given P(1/2) (G1: P(σ), σ < 3/4).
   - (c): sides, hits, feeds, hit volumes, radial sub-slots, the error E of a pair and stencils, with
     their elementary facts.
   - (d): coverage of a point by feeds.
   - (e): the integration lemma.
   - (f): masses on a slot and the stencil estimate.
   - (g): products and the volume totals.
   - (h): share brackets.
2. *Horizontal length* (filed §2, item 2.2).
   - (a)–(b): the rate grid [n_G], rate(s) and cut_s.
   - (c): hl and hl′ for every subobject under a radial view, with monotonicity, submodularity
     (Tau Ceti `TauCeti.IsSubmodular`), slopes and products.
   - (d): slices.
   - (e): warm estimates and the laws for split subobjects.
   - (f): increments.
   - (g): cell masses and their comparison.
   - (h): the masses of a subobject and sized views, with hl(⊤) =ₐ k·ν_s.
   - (i): the cell criterion.
3. *Stability* (filed §3, item 3.3). Scalar-stable and stable subobjects, their calculus, vertical and
   radial actions, the reduction to integral scalars, and slots of a station.

**What it does not own.** The slot calculus, radial views, split and sized views (RSS I 1.5–1.7,
3.11–3.12). Matrices, prices, Cheap, powMat, fare, printings, the cold page and factories (RSS II 1.1,
1.2, 2.7, 3.9, 3.16). Scalars, clearing and the laws of br and ver (RSS III 1.1, 1.4). Stations (RSI I
4.12(c)) and telescoping on an interval (RSI III 1.7(b)). Everything internal: ℝˢ, transfer,
legality, scales, R_G, res, light and slim sets, residue averages, length categories, dim, leakage,
images and kernels (HyperfiniteLengthCategories I–III). The estimate P(σ) itself
(RankAndOrderOfVanishing §4.1). Lens crossings and the readings (Part II). Theorem 4.14, VL, nodes and
specialization (C8).

**Additions to suppliers.** None. The filed text asks for none. I checked each supplier object the
routes use and found each stated where the filed text cites it (report). The two Mathlib/Tau Ceti
facts the routes transfer are cited by declaration (Suppliers).

## Final targets

Notation is the filed text's, after C3. Slots L, H; a side n ∈ {lo, hi}; nar and wide; N = a_H/a_L;
vol = ν_L·μ_H; E the error of (n, L, H); w(p) = log p/p; ≼, ≺ at g = 2.

1. **The volume total and the product formula** (filed §1(g), item 1.1(g); headline). Let S be a
   stencil for (n, L, H) whose counting measure is slim (HyperfiniteLengthCategoriesPartII 4.10(c)).
   If F is a mass on L of size x and G a mass on H of size y, both with error E, and (l, r) is a cell
   of wide, then Σ_(p ∈ inside(l, r)) term(p) − ΔF·ΔG ≼ x·y·E, with ΔF, ΔG as filed for each side.
   The volumes follow: Σ_(p ∈ S) d(p) − vol ≼ vol·E, Σ_(p ∈ inside(l, r)) d(p) − A ≼ vol·E,
   Σ_(p ∈ inside(l, r)) d(p) ≼ vol, and Σ_(p ∈ across(q)) d(p) ≼ vol·E for every q. Status: T1 given
   P(1/2), through the stencil. Locator: OAI26lib Lens/StencilProduct (the product estimate and the
   volume totals); supporting clauses 1.1(c), (d), (f). Comparison: M1 Lemma 5.3 (p. 300) and the
   paragraph after Definition 7.3 (p. 418).
2. **The cell criterion** (filed §2(i), item 2.2(i); headline). Let P be a radial view on [a_s, b_s] and
   f a cell mass that is super for s at g. (1) Suppose s is warm at (g, G), dim U is moderate at g, f
   is legal and (1/y)·dim slice(x, y)(U) ≤ₐ f(x, y) on all cells. Then hl(slice(x, y)(U)) ≤ₐ f(x, y)
   on all cells. (2) Suppose hl(slice(x, y)(U)) ≤ₐ f(x, y) on all cells and f(a_s, b_s) ≤ₐ hl(U).
   Then equality =ₐ holds on all cells, and if s is warm at (g, G), U is split for P at g. Status: T1.
   Locator: OAI26lib Lens/CellCriterion (`cell_lower`, `cell_eq`, `cell_split`). Comparison: M1
   §5.1.2.1 (pp. 302–303).
3. **Horizontal length and its masses** (filed §2(c)–(h), item 2.2). The definitions of hl and hl′;
   submodularity of hl (`TauCeti.IsSubmodular`) and supermodularity of hl′; the slopes
   res(1/b_s)·Δdim ≤ Δhl ≤ res(1/a_s)·Δdim in range; the slice bounds; hl′ =ₐ hl and modularity up to
   a tiny error for split subobjects; the increment identity; the comparison of cell masses; and, for
   a view sized on (s, k) with s warm, hl(range slice(x, y)) =ₐ k·ν_s(x, y) on all cells and
   hl(⊤) =ₐ k·ν_s. Status: definitions; T1. Comparison: M1 Definition 4.8 (p. 121), Proposition 7.7 (2)
   (p. 421).
4. **Stability and integral scalars** (filed §3(b)–(e), item 3.3). Let v be a vertical action, g ≤ d
   and U scalar-stable for v at g. Then v(scalar c)(U) ≡ₐ[g] U for c ≠ 0 of moderate price, and
   v(powMat(p, e))(U) ≡ₐ[g] U when fare(p, e) is moderate. Images and preimages under Cheap v(A) are
   scalar-stable; for a radial action, slices are stable. Scalar-stability follows from invariance
   under the integral c with home(c)/n moderate at g (3.3(d)(3)). For a live slot the laws pass
   through br(s, A) and res(s, t) (3.3(e)). Status: T1. Locator: OAI26lib Lens/{Stability, VertAction,
   StableScalar, StableSlot}. Comparison: M1 Definition 4.4 (p. 119).
5. **G1 — any exponent below 3/4** (beside filed §1(a)–(b) and the stencil, item 1.1). The filed text
   says it uses P only through the error N^(3/4). Let σ be a standard real with σ < 3/4 and let P(σ)
   hold (RankAndOrderOfVanishing §4.1). Then §1(a)(i)–(ii) and §1(b) hold verbatim, with the same
   N^(3/4) and err(N, δ). Route: for a standard σ′ with σ < σ′ < 3/4, (1 + log u)² ≤ c·u^(σ′ − σ) for
   u ≥ 1, so |θ(u) − u| ≤ C′u^(σ′) and θ(u) − u ≺ N^(3/4) for 1 ≤ u ≼ N. Call a σ-stencil a set that
   meets the filed conditions with P(σ) in place of P. Then the consequences §1(c)–(g) hold for
   σ-stencils, by the same routes. The filed stencil is the case σ = 1/2. By RankAndOrderOfVanishing
   4.1(d), P(1/2) gives P(σ) for 1/2 ≤ σ < 3/4, so every filed stencil is a σ-stencil. The filed
   statements stay final targets as filed.
6. **G2 — the real forms** (new item, 0.4 suggested). These are the finite statements that the routes
   of §1(a)–(b) transfer, in the generality the library wants. Let σ ∈ ℝ, C > 0 and
   R(u) = C·u^σ·(1 + log u)². Suppose |θ(u) − u| ≤ R(u) for every real u ≥ 1 (P(σ) with constant C).
   Let 1 ≤ x ≤ y be reals and s, B finite sets of primes.
   - (i) If s ⊆ (x, y], then Σ_(p∈s) log p ≤ y − x + R(x) + R(y).
   - (ii) If every prime of (x, y] outside B lies in s, then
     y − x − R(x) − R(y) − |B|·log y ≤ Σ_(p∈s) log p.
   - (iii) For 2 ≤ x, if s ⊆ [x, y], then x·Σ_(p∈s) log p/p ≤ y − x + 1 + R(x − 1) + R(y). If
     moreover every prime of [x, y] outside B lies in s, then
     y·Σ_(p∈s) log p/p ≥ y − x − R(x) − R(y) − |B|·log y.

   Route: Tau Ceti `Chebyshev.theta_sub_theta_eq_sum_Ioc` and
   `Chebyshev.sum_log_le_theta_of_subset_primesLE`, with log p ≥ 0. Statable against Mathlib
   (`Chebyshev.theta`, `Finset ℕ`, `Nat.Prime`) and Tau Ceti; a Suggested.lean headline. 1.1(a)–(b)
   then follow by transfer (HyperfiniteLengthCategories 2.5) and the comparison of exponents in G1.
7. **G3 — the exact laws at any mesh** (new item, 0.5 suggested). The exact (non-asymptotic) laws of
   horizontal length use only images, kernels, rank–nullity and the modular law. Let K be a field, V
   a finite-dimensional K-vector space and 0 < a < b reals. Let e : ℝ → (V →ₗ[K] V) satisfy
   e(x)∘e(y) = e(min(x, y)), e(a) = 0 and e(b) = id (RSS I 3.11(b), (d)). For an integer n ≥ 1 put
   cut(y) = a/max(y, a/b) and
   h_n(U) = (1/a)·(1/n)·Σ_(i<n) finrank(e(cut(i/n))(U)),
   and h′_n with U ⊓ range in place of the image. Then filed §2(c)(1)–(4), §2(d)(1)–(5) and §2(f)
   hold with rate 1/a, mesh n and error term dim U/(a·n) in place of rate(s), [n_G] and e(U).
   Route: Mathlib `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`,
   `Submodule.finrank_map_le`, `CompleteOrthogonalIdempotents`; Tau Ceti `TauCeti.IsSubmodular`. This
   makes the core calculus statable at the pins (Risks). The scale form 2.2(c)–(f) is the same
   computation, with residue averages in place of finite averages. The design may instead state G3
   for the algebraic length categories of HyperfiniteLengthCategoriesPartIII 2.22, as that design
   does for its own calculus.

## Suppliers

Merge order: every supplier is earlier in `merge-order/ORDER.txt`. RankAndOrderOfVanishing is at line
61, HyperfiniteLengthCategories II/I/III at 528/530/531, RestrictionSpacesOfStations I/II/III at
625/636/637, RestrictionToSynchronizedIntervals at 644 and RestrictionToSynchronizedIntervalsPartIII
at 658. Place this roadmap after RestrictionToSynchronizedIntervalsPartIII. None of the suppliers
cites this roadmap, so there is no cycle.

| Supplier | Where it is | What is used (ids at the supplier's head) |
| --- | --- | --- |
| HyperfiniteLengthCategories | accepted board design (#45021), no PR | §§2.4–2.5 internal types, transfer; §§3.6–3.7 internal maps, hyper arithmetic, √, ⌈·⌉, hlog; §§4.9–4.11 legality |
| HyperfiniteLengthCategoriesPartII | accepted board design (#45038), no PR | 1.1 orders (≼, ≺, ≤ₐ, =ₐ); 1.2 scales, v(G), moderate and tiny (1.2(d)); 2.5–2.6 R_G, val, res; 2.7 small types; 3.8(e) extrema; 4.10(b)–(d) measures, slimness, laws; 4.12(a), (d) light sets, averages; 4.13(e) telescoping |
| HyperfiniteLengthCategoriesPartIII | accepted board design (#45041), no PR | 2.4–2.7 length categories, dim, modular law; 2.8(a)–(b) leakage; 3.9(c) subobjects and their modular law; 3.10(b) binary products; 3.12(c) rank–nullity; 3.13 injective and bijective maps; 3.14(b) leakage under images |
| RestrictionSpacesOfStations | open PR #9131 | 1.5 internal primes, integral elements, home; 1.6(a)–(d) slots, Mod_g, Good_g, cells, μ_s(·,·), ν_s(·,·), restrictions (trims); 1.7 station parameters (n); 3.11(a)–(c) projectors, radial views, slices; 3.12(a)–(c) ⊆ₐ[g], ≡ₐ[g], split, sized |
| RestrictionSpacesOfStationsPartII | open PR #9230 | 1.1 the scale d, live slots; 1.2 mat, scalar, price, Cheap, CheapB, Full, powMat, fare; 2.7 X(s), rad, ver, br, res(s, t); 3.9 the cold page (clauses 12, 13); 3.16(a) factories |
| RestrictionSpacesOfStationsPartIII | open PR #9112 | 1.1(a)–(b) scalars, clearing to integral elements; 1.4(a)–(b) laws of br and ver |
| RestrictionToSynchronizedIntervals | open PR #9486 | 4.12(c) stations |
| RestrictionToSynchronizedIntervalsPartIII | open PR #9483 | 1.7(b) telescoping on an interval |
| RankAndOrderOfVanishing | open PR #7620 | 4.1 P(σ) (C1); 4.1(d) monotonicity in σ (G1) |

Citation form: sign the names that have open PRs (`RestrictionSpacesOfStations §3.12(b)`, …). Use the
board's bare form (`HyperfiniteLengthCategoriesPartII 4.10`) for HyperfiniteLengthCategories I–III
while they are board designs only, on the Needs lines and the Dependencies together. Re-check
`open-pull-requests.md` each round and sign a name once its PR opens.

Library, cited and not restated:
- Mathlib: `Chebyshev.theta`, `Chebyshev.theta_le_log4_mul_x`, `Nat.primeCounting`,
  `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos` (the band inequalities
  a_sℓ_s ≤ b_s − a_s ≤ b_sℓ_s); for G3 also `Submodule.finrank_sup_add_finrank_inf_eq`,
  `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_map_le` and
  `CompleteOrthogonalIdempotents`.
- Tau Ceti: `Chebyshev.theta_sub_theta_eq_sum_Ioc` (θ(x) − θ(y) as a sum over the primes of
  (⌊y⌋, ⌊x⌋]); `Chebyshev.sum_log_le_theta_of_subset_primesLE`; `Nat.primeCounting_le_self`;
  `TauCeti.IsSubmodular` (f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b, in any lattice, with values in any
  type with + and ≤).
- Comparison only: Tau Ceti `Chebyshev.abs_sum_primesLE_filter_gt_log_div_sub_log_div_le` (Mertens on
  intervals with a bounded error, filed §1(b)). RiemannHypothesisStatementsAndConsequences §9.9 (main).
  ExplicitPrimeCounting §§4.3 and 4.7 (main): §4.3 has the identity for Σ log p/p (its constant is E
  there), and §4.7 has the bound under the Riemann hypothesis.

## Consumers

Board targets that cite this part by filed id. All are open and later than this roadmap.
- HorizontalLengthAndPrimeStencilsPartII (#45775): §1(c), (f), (g), (h); §2(a)–(f), (h), (i); §3(a),
  (c), (d)(4). Its triage should be `part-ii` on this roadmap.
- StabilityCriterionForTranslations (#47513): §1(c) radial sub-slots, §1(e), §2(a)–(e), (g), §3(a).
- SpecializationToCommonQuotientsPartII (#45915): §1(c) hits and feeds (the side hi with L = s and
  H = Γ), §2(b), (c), (g), (h), §3. SpecializationToCommonQuotientsPartIII (#46087): §1(c), §2(c),
  (e), (g)–(i). SpecializationToCommonQuotientsPartIV (#46088): §3(c), (d).
- SimultaneousVerticalRestriction (#46177, named), Part II (#46287: the side lo, hits, E, vol, Reads,
  stable subobjects) and Part III (#46491: stable subobjects).
- GaugeChangeByExchange (#47419: §3(a)), Part II (#47576: §2(b), (c), (h), §3(a), (b)), Part III
  (#47618: §3(a), (b)).
- InterpolationByReferenceFlags (#46008: §1(a), (c), §2(a), (c), (h)), Part IV (#46374: §3(a)), Part V
  (#46375: §§1, 3), Part VI (#46420: §1(c)), Part VII (#46490: §1(c)).

Their designs should cite the ids of C2 (filed §k(x) → k.k(x)), and RankAndOrderOfVanishing §4.1 for
P (C1). SpecializationToCommonQuotientsPartII also writes "RankAndOrderOfVanishing §5 (P)". Further
up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI
  Math Release preprint, December 19, 2026 edition, from the authors' repository openai/math at commit
  25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `packages/HorizontalLengthAndPrimeStencils/sources.toml`). It is machine-written and not refereed,
  so it is used for comparisons only, with the locators of C6. The works it cites (its [34], [36])
  are not cited here, as filed.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits/Lens (the
  23 files of the Scope) and RankCircuits/Analytic/PNT (`Effective`). Same licence and status; read as
  text, nothing built. Cite by file and declaration name (C6). At commit 25d68c0 I checked the
  declarations behind the filed Source lines for PNT, PrimeInterval, Stencil, StencilMass, Horizontal,
  CellCriterion and Mass.
- Roadmaps cited for comparison: RiemannHypothesisStatementsAndConsequences §9.9 and
  ExplicitPrimeCounting §§4.3, 4.7 (both on main).
- No missing text; `needs-references.toml` is not written.

## Risks

- **Foundations far from the pins.** Every internal statement rests on HyperfiniteLengthCategories
  I–III (ℝˢ, transfer, legality, scales, R_G, slim and light sets, length categories). These are
  accepted board designs with no open PR, so their citations stay in the bare form (Suppliers), and
  the section check cannot read them yet. RestrictionSpacesOfStations I–III,
  RestrictionToSynchronizedIntervals I and III, and RankAndOrderOfVanishing are open PRs. The design
  must check their ids at the heads it reads.
- **Suggested.lean.** Neither pinned library has ℝˢ, scales, length categories or slots, so the filed
  headlines (1.1(g), 2.2(i)) are not statable at the pins. The statable acceptance test is G2, the
  real form of the integration lemma 1.1(e), and G3. The module docstring must name the internal
  headlines as not statable and say why, as the HyperfiniteLengthCategoriesPartIII design does.
- **The wrong id for P.** "RankAndOrderOfVanishing §5" resolves, at #7620, to the radial bound (C1). A
  design that copies the filed citation would cite a different theorem without any error being
  flagged.
- **A silently discharged hypothesis.** RankAndOrderOfVanishing 4.1(c) proves P(1/2) from
  GeneralizedRiemannHypothesisFromWindowBounds §5.2. Dropping P(σ) from the statements would make
  this roadmap depend on that chain and lose G1 (C7).
- **Ids under load.** Part II and fifteen other targets cite 32 distinct filed ids, from §1(a) to
  §3(d)(4). Any renumbering other than C2's breaks them, and Part II is not yet triaged.
- **Large items.** Each layer has one item with eight or nine lettered clauses, several with numbered
  sub-clauses. The design may use sub-headings, but Checks and Needs must stay per item and every
  clause must keep its letter.
- **Unrefereed sources.** M1 and the Lean library are machine-written and unrefereed. The statuses
  claim complete routes, but nothing was built. The routes are written out in the filed text, and I
  checked them (report), so the roadmap does not depend on the sources' correctness. Comparisons with
  M1 must not be presented as the source of a statement.
