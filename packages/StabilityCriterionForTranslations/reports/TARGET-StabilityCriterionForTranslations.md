# Report: TARGET-StabilityCriterionForTranslations (board issue #47513)

## 1. Verdict

`design`, name StabilityCriterionForTranslations, no base, no owner. The target is Part I of a new
family. Its Part II (#47628) is a separate open target that cites this part for comparisons only. No
roadmap, pull request, board package or pinned library owns its objects. The brief
(`packages/StabilityCriterionForTranslations/target.md`) fixes ids (C1) and supplier ids (C2). It
corrects one supplier citation (C4) and two notation clashes with supplier names (C5, C6). It adds
two general targets: G1, the finite packing inequality with errors over an ordered group, the only
statement that can be stated at the pins; and G2, the section of a surjection with a matching
endomorphism.

## 2. Consolidation with the open board

- I read the brief's list of open targets and designs. I fetched the bodies of all 260 open
  `[Target]`/`[Design]` issues of the jobs repository (read only) and grepped them for
  "StabilityCriterionForTranslations", "SCT I", the library declarations (RadMass, arcFlags,
  SoftVia, weaveArc, Sisters, IntervalBudget) and the vocabulary (slope 2, radial sub, additive
  under halving, leak_f).
- Only #47628 (Part II) cites this target: "Part I §§1, 6(a) for the comparison only" in its §9, and
  "Part I of this roadmap, Scope". Its own objects are prefix quotients, digit chambers and images in
  them. There is no overlap, so no merge.
- The vocabulary hits in #47430, #47431, #47626 and #47705 (ramp states, clipped motion) and #47010
  (MinimalCostLiftsPartII) are other objects: midpoints in arenas, and leak_f read on points of
  views. They match words, not statements.
- The board triages that list this target as a consumer are GaugeChangeByExchange (`target.md` lines
  39, 56, 398), InterpolationByReferenceFlags (351), InterpolationByReferenceFlagsPartV (38, 211–222,
  444, 475: its C9), HorizontalLengthAndPrimeStencils (29, 268) and its PartII (338). None restates
  a section of this target. InterpolationByReferenceFlagsPartV's C9 asks this triage to cite its
  4.7(a) as the exact case of §1 and not to define it again. The brief does so (C9).
- `widen` appears in other filings for other objects. SlotBundlesOfStations §12 (its 3.12, a
  supplier) defines widen(s, x) as a clamp of widths, which gives C6. The other uses
  (ActivationOfProjectedProductsPartII, InterpolationAtRetainedPlacesPartV,
  VerticalFluxReductionPartII and others) are unrelated words.

## 3. Searches for an owner

- `roadmaps grep -i --fixed --readme-only` over main and every open head, for: "tiny leakage",
  "additive statistic", "radial sub-slot", "integrated leakage", "prescribed slope", "weave",
  "widen", "sub-slot", "mesh sum".
  - "tiny leakage": only ExtractionOfGaussianFlagsPartV 3.12 (#9510), cuts of an ensemble modulo
    p-tiny leakage of subobjects. I read the section: it is a lattice quotient of subobjects, not
    leakage of flags through maps.
  - "prescribed slope", "weave", "widen", "mesh sum": unrelated (3-manifolds, CM types, NoPatch
    looms, fluids, stochastic calculus).
  - The others: no match.
- `roadmaps overlaps StabilityCriterionForTranslations`: "no roadmap … on main or in an open roadmap
  pull request". The name is free, and the scratch PR list and the board index do not hold it
  either.
- The board's packages: `grep` of every `filed.md` and `target.md` for the Weave file names. Only
  InterpolationByReferenceFlags (Weave/{Weft, Density, Rate, Metric, Equivariant}) and
  GaugeChangeByExchange (Weave/Settled) restate files of RankCircuits/Weave. This target restates
  the other fourteen files and only locates Settled, Density and Weft, as filed. The "Weave/" files
  of ActivationOfProjectedProductsPartIV, TensorAbelianEnvelopesPartV and PartVIII are in other
  folders (EllipticRank/Apex/Weave and the tensor folders).
- The pinned libraries, for G1:
  - `grep` of Mathlib and Tau Ceti for sums over disjoint intervals and interval gaps.
  - Found Tau Ceti `TauCeti.sum_sub_le_of_pairwiseDisjoint_Ioo`
    (`TauCeti/MeasureTheory/Measure/Lebesgue/Basic.lean`): real intervals, weights equal to lengths,
    proved by Lebesgue measure.
  - Found Mathlib `Finset.prod_intervalGapsWithin_mul_prod_eq_div`, whose additive form
    `Finset.sum_intervalGapsWithin_add_sum_eq_sub` comes from `@[to_additive]`
    (`Mathlib/Algebra/BigOperators/Group/Finset/Gaps.lean`).
  - Found Mathlib `MonotoneOn.eVariationOn_eq` and `eVariationOn.sum_le`
    (`Mathlib/Topology/EMetricSpace/BoundedVariation.lean`).
  - Nothing has weights bounded by approximate increments with an error term, and nothing is stated
    over an ordered group. So G1 is new.
  - Nothing in the libraries is internal (ℝˢ, R_G, length categories), so every filed statement
    lives on the family's carriers.

## 4. Supplier ids and citations checked

Read at their owners:
- the accepted HLC designs on the board (`packages/HyperfiniteLengthCategories*/design/README.md`);
- the open heads of RSS I–III and RSI I (`roadmaps show`);
- the briefs of SBS, HPS I/II, RFL I/V and GCE I.

- HLC I. Its Conventions say the family's §n is k.n. Checked: 2.5 transfer, 3.8 testable types,
  4.9–4.11 legality.
- HLC II. Same convention, with 1.1, 1.2, 2.6, 2.7, 3.9 and 4.12. Its Layer 0 restates HLC I's
  universe; that is the family's own staging matter, not this target's.
- HLC III. Checked 3.13(b) (factorisation through a surjection with kernel containment, used by
  2.6(b) and G2) and 3.14(b).
- HLC IV:
  - 1.3(c) indicators; 1.3(d) cut maps legal.
  - 2.5(e) pulse integral; 2.5(f) levelwise comparison.
  - 2.7(c) the leakage inequalities, including leak_(g∘f) ≤ leak_f + leak_g and leak_id = over.
  - 3.11(d) passing through f, feed, and the shift, scale, seg and clip laws of leak_f.
  - 4.12(a) "fits g", with a common g-moderate box and fitting kept by cut maps. The design's own
    Conventions table confirms the minor ids.
- HLC VI:
  - 1.3(a), (c): covered intervals and legal extrema.
  - 2.5(d): tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)². 2.5(e): tail vanishes for
    a + b + t ≤ 0.
  - 2.7(d): the mean value statement in R_g, second form with κ(y − x)². 2.7(e): the two-sided
    squared-tail bound with m. 2.7(f): exact comparisons, the Relation of 1.3.
  - 3.9(c), 3.10(a)–(c): fine and unit points, owe(X, Y, res a) = over(shift(X, a), Y).
- RSS I (#9131). Checked:
  - 1.6(c), (d): b ≤ 2a; the restriction s|(l, r).
  - 3.11(a): projector identity U ⊓ p(U) = U ⊓ range p.
  - 3.11(b), (c): radial views, P(l) = 0 for l ≤ a and P(r) = id for r ≥ b; the P(x) commute.
  - 3.12: ⊆ₐ[g], split.
- RSS II (#9230). Checked:
  - 1.1(c): live slots, and s′ ≤ s live gives s′ live.
  - 2.7(a): a printing has cold slots ev(s, x) : V(x) → X(s), resX(s, t) and rad(s). 2.7(b):
    ver(s, A) = br(s, vert A).
  - 3.8, 3.9: the section page and the cold page.
  - 3.16(a): factories, unit 1.
  - **The filed "X(s) (II §4(b))" is wrong**: 1.4(b) defines liners, sheets and the cold section
    V(x) (C4). The Conventions there write resX(s, t) because res is the residue map (C5).
- RSS III (#9112). Its Conventions say §n = k.n. Checked:
  - 1.4(a): Cheap A gives rad(s)(a)∘ver(s, A) = ver(s, A)∘rad(s)(a) and
    resX(s, t)∘ver(s, A) = ver(t, A)∘resX(s, t).
  - 1.5(b): resX(s, t) is surjective, with composition and identity.
  - 1.5(d): dim X(s) = unit·res μ_s.
- RSI I (#9486): 4.12 "pocket scales, solvent chassis, anchorages and stations".
- SBS, filed §23(b), id 5.23(b) by its brief's C1: resX(s, t)∘slice = resX(s, t) under the cold
  page, and the kernel equality under the section page with equal thickness. 5.23(a): the kernel
  criterion from f∘S = f and rank.
- HPS I (brief C2: §k → k.k):
  - filed §2(a): the uniform grid l_i = i/n_G, φ_q and the telescoping identity;
  - filed §2(d)(4): res(1/b_s)·leak(f(U), U) ≤ hl(f(U)) + hl((1 − f)(U)) − hl(U)
    ≤ res(1/a_s)·leak(f(U), U), which 3.10(e) uses.
- HPS II (brief C1: §N(x) = N.m): §2(k) → 2.11, the halves and product decompositions.
- RFL I (brief C1): §8 → 2.8. weave(X ⊔ Y), weave(shift) and weave(0) are in 2.8(a);
  ρ_s·dim weaver(U) = hl_s for live s is 2.8(b)(3).
- RFL V (brief C1, C9): §7(a) → 4.7(a); G1 there is 0.11.
- GCE I (brief C1): §1 → 1.1; §12(b) → 3.12(b), a slot-level definition whose filing notes the
  general library form (C8).
- Hold status, read with `gh issue view` (read only): the designs #48066 (GCE I), #47802 (HPS I),
  #47807 (HPS II), #47862 (RFL I), #47972 (RFL V) and #45331 (SBS) each carry the operator's hold
  comment of 2026-12-27 (re-plan around the December 25 proof). See Risk R1.

## 5. Mathematical checks (routes re-derived)

- **§1 (1.1).** The finite step (F): induction removing the j with y_j least, with τ_j as the new
  left end. Its hypotheses are those at j together with the inherited ones, and no sign of e is
  needed. Steps (H) and (R) are as filed; the case split g ≤ G / G ≤ g is correct. G1 is (F) over
  an ordered additive commutative group, with checks: attained case, a negative control without
  (iii), and the one-term case attaining the error 2e.
- **§2 (1.2).**
  - (a) min(max(q⁺ − l_i, 0), r_i − l_i) is nondecreasing in q.
  - (b) Sanity check with the uniform grid. The right sum at y is at most the step-function integral
    of f on [0, y]. That is at most the integral on [0, x], since f vanishes from x on. That in turn
    is at most the left sum at x. The filed route via φ and P(u) carries this out in R_G.
  - (c) From (b) in both orders and the endpoint identity of HPS I 2.2(a).
- **§3 (1.3).** For h(x) = f(x) − 2Mx on [a, b], h(y) − h(x) ≤ c(y − x)², so the second form of HLC
  VI 2.7(d) gives f(b) ≤ 2M(b − a). This is g-tiny, since max(M, 0) is g-tiny and b − a is
  g-moderate. (d) and (e) come from HLC VI 2.5(d), (e), 2.7(e), 3.9(c) and 3.10(a), and HLC IV
  4.12(a).
- **§4–§5 (2.4–2.5).** Each law is an HLC IV 2.7(c) or 3.11(d) inequality, read for g-tininess.
  For the criterion by cuts (b), the integrand vanishes outside a common g-moderate box, and the
  levelwise comparison HLC IV 2.5(f) applies at s = res v(g). The case of indicators uses
  leak_u(1_U, 1_U) = D(u(U), U) via the pulse integral (HLC IV 2.5(e)). At a slot this is the Check
  of GCE I 3.12(b).
- **§6 (2.6).**
  - Uniqueness, (1) and (4) come from cancelling the surjective resX(s, t). (2) follows from (1).
    (3) is σ(⊤) = S(⊤).
  - (5) is (4) for rad(s)(x) and rad(t)(x), by the cold page (10), (12).
  - Generalised as G2, with the same route, for any surjective f and endomorphism S with
    ker f = ker S and f∘S = f.
- **§7 (2.7).** (c)(2): over(Y, X|t) = leak_(resX∘σ)(Y, X|t) ≤ leak_σ(Y, X) + leak_resX(X, X|t),
  and the last term is 0 because X passes through resX to X|t.
- **§9 (3.9).**
  - (a)(3): dim p(U) + dim (1 − p)(U) − dim U = D(p(U), U), because the kernel of (1 − p) on U is
    U ∩ range p = U ⊓ p(U) (RSS I 3.11(a)).
  - (a)(4): the levelwise identity, with the t ≤ 0 normalisation by the zero flag (D(p(⊤), ⊤) = 0).
- **§10 (3.10).**
  - (a): P°(x/a_s) = P(cut_s(x)), checked on the three ranges of x; antitonicity from
    P°(y)∘P°(x) = P°(y).
  - (b): 1.2(c) with f(x) = dim P°(x)(U), f(1/a_s) = f(1/a_t) = 0 and f(0) = dim U.
  - (e): HPS I 2.2(d)(4) at f = p; this also gives the deduced lower bound res(1/b_s)·D(p(U), U).
  - (f): the levelwise identity and the box argument.
- **§§8, 11 (3.8, 3.11).** (b) at a_m > a_s uses trim(s, a_s, a_m) and m as the halves at a_m of
  trim(s, a_s, b_m). (c) is §1 with f = cdf_F. 3.11(b)–(e) reduce to (a) through ⊔ and shift
  invariance of weave and restriction (RFL I 2.8(a); 2.7(a)(7)), and through 3.8(d) with the slopes
  of 1.3(e) multiplied by ρ_v.
- No filed statement is false as written. The "zero object" scan of the Checks finds no
  strictness claim that collapses at ⊥, 0 or width 0.

## 6. Sources and locators

- **OAI26BSD** (M1). Fetched with `sources fetch --manifest … --licence-class author-page`:
  certified, sha256 3f159abc…, 896 pages. Printed numbers equal page positions; I read the running
  heads at OAI26BSD lines 5864 (p. 119), 5961 (p. 121), 14975 (p. 302), 20952 (p. 421),
  24453 (p. 491), 24602 (p. 494) and 24651 (p. 495). Statements:
  - Definition 4.4: line 5901 (p. 119).
  - Definition 4.8: line 5977 (p. 121).
  - §5.1.2.1: line 14992 (pp. 302–303). It holds the radial decomposition specialising
    isomorphically (lines 15016–15021) and the nonnegative mixed cell masses (line 15024).
  - §6.2.2.1: line 17965 (pp. 361–363). It holds the smaller thickness or band giving a quotient of
    the lens (line 18074), specialisation commuting with radial splitting (line 18084) and the
    modularity of horizontal length (lines 18091–18097).
  - Proposition 7.7: line 20953 (p. 421).
  - Definition 7.50: line 24456; Proposition 7.51: line 24479 (both p. 491).
  - Proof passages of 7.51: line 24532 (p. 492), lines 24609–24612 (p. 494) and line 24671 (p. 495).

  The filed "l." numbers come from a different text extraction and are not used (C11).
- **OAI26lib.** Weave/HorizontalMass.lean was fetched with `--manifest`, certified. The other
  sixteen files (Intervals, Mesh, Trailing, Soft, Closures, Settled, Arcs, Widen, ArcPair, ArcMass,
  Sisters, TrailMass, Density, Rebase, HLRes, Weft) were fetched through the service without the
  manifest, so no new key. In the extraction, file line N is OAI26lib line N + 4. Spot checks:
  - Intervals: lines 15, 41, 68 = ordinary, hyper, IntervalBudget.residue.
  - Mesh: 20, 28, 76 = fraction_mono, right_le_left, left_eq_left.
  - Trailing: 18, 81, 87, 118 = Trail, Trail.aeq, Trails, d_sq.
  - Soft: 18, 25, 87 = SoftVia, of_via, of_cut.
  - Settled: 14, 21, 25, 35 = RadialView.Pieced, ScalarSettledFor, SettledFor, Station.Settled.
  - Widen: 24, 46, 69 = widen, res_widen, widen_rad.
  - Sisters: 25, 43, 83, 120 = Sisters, RadMass, increment, sum_le.
  - HLRes: 27, 39, 117 = hl_widen, hl_res, weave_tr_sisters.
  - HorizontalMass: 20–76 = weaveArc, …, radMass_weave_d_sq. The headline declaration takes Live s,
    Warm g G, Pieced and Fits for both flags (OAI26lib lines 28–47, 80–87).

  No file contains sorry, an axiom or native_decide. `gh api` blob shas show HorizontalMass,
  Intervals, Soft, Widen, Sisters and HLRes byte-identical at openai/math head 0364b3e.
- `sources check` on `sources.toml`: 0 problems. Every text was read legally (the authors'
  repository, Apache-2.0), so no `needs-references.toml` was written.

## 7. Untrusted text

Nothing in the filing, the issues, the board files or the fetched texts asked me to run commands
or change how I work. No passage is suspicious.

## 8. Files written

- `packages/StabilityCriterionForTranslations/target.md`
- `packages/StabilityCriterionForTranslations/sources.toml` (OAI26BSD, OAI26lib)
- this report
