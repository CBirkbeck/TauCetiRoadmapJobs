# Triage report: TARGET-OptimizationAlongIncreasingPathsPartII (board issue #45306)

Verdict: **part-ii**. Name OptimizationAlongIncreasingPathsPartII, Base OptimizationAlongIncreasingPaths.
The brief is `packages/OptimizationAlongIncreasingPathsPartII/target.md`. This report records what
I searched, what I found and why the verdict, with the checks of the filed mathematics.

## What I read

- The whole filed text (`filed.md`, 18 sections in three layers).
- The issue texts of the two sibling targets, read with `gh issue view`, read only:
  - Part I (#45305, claimed, no board file);
  - Part III (#45307, available, no board file).

  Part I's §§1–29 and Part III's notation paragraph and citations of Part II were used to check
  the ids in both directions.
- The board briefs and filed texts of the suppliers:
  - InternalWeakCurves (its C4, C6/A2, §1, §7 Needs);
  - VerticalFluxReduction (filed §4);
  - RestrictionToSynchronizedIntervals (filed §§11, 13–14; brief C5, C6, R1, Sources);
  - RestrictionSpacesOfStations (filed §§8–10, 17–19);
  - GlobalAndLocalRegisters (filed §§12–13) and GlobalAndLocalRegistersPartV (filed §§6–11);
  - HyperfiniteLengthCategoriesPartII §§6, 12, PartIII §§8, 17 and PartV §§10, 13–14;
  - ConvexAnalysisAndDuality's README on main (§2.3).
- The sources, fetched through the sources service (both certified, author-page, Apache-2.0):
  - M1 (OAI26BSD), `paper.pdf` at commit 25d68c0;
  - the 25 library files under `ER/Low` (OAI26lib, keyed by `Low/Envelope.lean`), at the same
    commit.

## Searches

**This roadmap's name and the family.**
- `roadmaps grep -i 'OptimizationAlongIncreasingPaths'`: no match on main or in any of the 501
  open roadmap pull requests.
- `grep -l OptimizationAlongIncreasingPaths` over every board package's `target.md`, `filed.md`
  and `README.md`: only this package's `filed.md`.
- `scratch/open-pull-requests.md` and `merge-order/ORDER.txt`: no `Optimiz…` entry.
- `board-packages-index.txt` lists no package under review.

So the name is free, and no other roadmap names the family.

**The objects of this part, by mathematical object, over the board's packages.** I grepped every
`target.md`, `filed.md` and `README.md` for these, then read each hit in context:
- Theorem 3.75 and "Optimization along" hit the RSI family only. RSI I states the rendering
  contract and records its proof chain (`ER/Low`: Curtain, Cast, Performance, Print, Transfer, …)
  as owned by no roadmap, in its risk R1. RSI I restates six `ER/Low` files (Tune, Portal, Frames,
  Twin, Render, Result), GLR I one (Compiler), and no target restates any of the 25 files of this
  part.
- "Definition 3.79" and "Degree envelope" hit only RSI I, which cites the manuscript for
  comparison.
- "auction" hit ArithmeticTensorProductFormulaPartVII §6 (a step in a layer of stamps) and
  PressureLawsAndTaggedPacketsPartII (a compact space of mixtures with a score). Both are other
  objects.
- "Lipschitz minorant" hit only InternalWeakCurves' filed §7 Needs (A2). "Lower envelope" hit
  PressureLawsAndTaggedPackets XI, II and XII, which use other objects.
- "hot spool", "kicks", "pale lamp" and "ER/Low" in this part's file names: no hit outside this
  filing.
- "booth":
  - ActivationOfProjectedProductsPartII §1(a): a station with a mode, a lab and a test;
  - InterpolationAtRetainedPlacesPartIII §§3–10: the booth of a hall;
  - ObstructionToMixingPartII: library file `GE/Booth`.

  All three are homonyms.
- "lamp": ObstructionToMixingPartIII §6, ArithmeticTensorProductFormulaPartV and
  InterpolationAtRetainedPlacesPartIV, all homonyms. "dye": RestrictionSpacesOfStationsPartVI §5
  and InterpolationAtRetainedPlacesPartIV, homonyms. "voucher": InterpolationAtRetainedPlacesPartII,
  a homonym.
- "gauge": the 15 packages with the most hits. Gauges as a class are RSS I §17(b). GLR I §13 (the
  mill) and GLR V §8 construct gauges at one scale G, of a station or a delivery. RSI VIII and IARP
  III use Gauges(M) as a hypothesis. None passes a gauge from G to a lower scale, so none overlaps
  §§11–18 here.
- "portal": RSI I §§13–14 own portals, and this part's gates are instances of them (brief C7).
  InternalWeakCurvesPartII §1's portals are spans, a homonym recorded in RSI I's brief (its C5).

**Open roadmap pull requests and main.**
- `roadmaps grep -i 'degree envelope|gauge at the lower scale|hot spool|increasing paths of subobjects'`:
  one hit, GolombRulersAndPlanarGapCertificates §4.4 (#5288), "the two-window degree envelope",
  another object.
- `roadmaps grep -i 'rendering contract'`: no match.
- `roadmaps grep -i 'set of offers|Lipschitz envelope|largest Lipschitz minorant|least Lipschitz majorant|McShane'`:
  - NilmanifoldsAndNilsequences (#3270), RandomPerceptrons (#7773),
    GeometricCalculusOfVariationsDictionary (#8626) and FunctionSpacesOnDomainsAndBoundaries (main)
    cite Mathlib's McShane extension (`LipschitzOnWith.extend_real`), which states existence
    only;
  - NonabsoluteIntegration (main) hits on the McShane integral, a homonym.

  None states the envelope of a set of offers with its extremal property.
- `roadmaps resolve` on the brief lists only board designs not yet on main (expected; brief R1) and
  no Lean name found nowhere.

**Pinned libraries** (`.lake/packages` of the content checkout, at its manifest's pins).
- Mathlib: `LipschitzOnWith.extend_real` (`Topology/MetricSpace/Lipschitz.lean:310`) and
  `Metric.lipschitz_infDist_pt` (`Topology/MetricSpace/HausdorffDistance.lean:553`) exist.
- Tau Ceti:
  - `TauCeti.lipschitzWith_sInf_image` (`Topology/MetricSpace/Lipschitz/Basic.lean:102`),
    `TauCeti.lscApproxAux` and `TauCeti.lipschitzWith_lscApproxAux`
    (`Topology/Semicontinuity/Approximation.lean:62, 104`) and `TauCeti.infConv`
    (`Analysis/Convex/InfimalConvolution.lean:59`) exist;
  - `ConvexOn.exists_convexOn_lipschitzWith_le` (`Analysis/Convex/Subgradient/Lipschitz.lean`) is
    a convex Lipschitz minorant on a normed space, another statement;
  - `Laplacian/LowerEnvelope` concerns subharmonic functions, unrelated.
- Neither library has length categories, scales, internal types, films, rolling actions, compilers
  or gauges. So the A2 addition is stated nowhere at the pins (brief C5), and nothing of this part
  is in a library.
- ConvexAnalysisAndDuality §2.3 on main defines `infConv` on vector spaces with its convexity and
  conjugate, and nothing on pseudometric sets. Its board package holds only PR-review reports.

## Why part-ii, not design, merge or duplicate

- **Not a duplicate.** No roadmap, pull request, board package or library states the hot category
  of films with rolls, booths, lamps, gates, dyes, totals, bids, pools, the auction height or a
  gauge passed from G to L. The near objects (gauges, portals, the rank distance, the joint
  contraction, the Lipschitz envelope) have owners, and this part cites them (brief C4–C7).
- **Not a merge.** The only open targets with overlapping vocabulary are the family's own Part I
  and Part III, which have disjoint scopes by the filing. Merging would also break Part III's
  citations of §§2–18. The suppliers share area, not theory: they are cited, never planned again.
- **part-ii.** The target is the second filed part of a three-part family, with Part I filed first
  (#45305). It continues Part I in the same direction. Part I constructs low(S) with wealth; this
  part shows full stock (§2(d)) and builds the hot category, the lamps and the gauge on it; its
  routes cite about twenty Part I ids. This follows the board's convention for later parts
  (GLR II, IWC II, RSI II, VFR II briefs).

## Checks of the cross-part ids

- **Part I ids cited here.** All exist in Part I's issue text with the content cited:
  - §§1, 2(c) (product edges), 4 (sig), 5 (halls, shift, boost) and 6 (films);
  - §7(a) (Fix, Span, lifts, Fix·Span) and §7(b) (fits, scores, the between rule);
  - §8(b);
  - §11 (Rush) and §12 (spools; §12(c) lag of products, images and kernels stocked);
  - §14(a)–(b) (clip; its penalty);
  - §15(a)–(d) (fed; gap ≤ 0 iff ∼; gap a penalty; shelves);
  - §16(b), (d) (the shoot; the meter spans count·X iff the tune spans X);
  - §17(b), (d) (budget = start + 16 + 64·tick; the lag sum);
  - §18 (the delay and the shoot's spool);
  - §19(c)–(d) (shelf; readiness);
  - §23(c) (low(s, t)), §24(a)–(b) (screens, project, roof) and §26 (wealth);
  - §28(a)–(c) (climb; steady; rolls at nearby times).

  Part I §27 points forward to Part II §2(d), and its §§14 and 28 name users in Part II. These are
  prose, not supply (brief R2).
- **Part II ids cited by Part III.** These are §§2(d), 3(a), 3(e), 4, 4(c), 5, 6(a)–(b), 7(c),
  9(a)–(d), 10(a)–(b), 11, 12, 12(a), 15(a)–(c), 16, 16(c), 17(b) and 18(a)–(c). All exist in the
  filed text.
  - Part III's notation paragraph matches the filed content: gauge(b) with discount
    max(pct, (res_L v(L))⁻¹), the meter versus the shoot's tune, ice(S) as C_L.
  - Part III uses back(film, T) (§3(a)) and ice(zone) (§18(b)) by name. It does not use rink or
    §11(b)'s back(U, f), so renaming the latter (brief C10) changes no consumer.

## Checks of the supplier ids

Each id cited by the filing was read in the supplier's filed text:
- **RSS I.** §8(a) (axioms with the dimension of pull), (b) (ρ_t on subobjects), (c) (Galois
  connection; leak(ρ_t U, V) = leak(U, ρ_t⁻¹V)) and (e). §9 (free bars, (B − t⁺)⁺·m). §10(d) (free
  quotients and injective images). §17(a) (reduction data, free bars of length D off and on labels)
  and §17(b) (gauge with lip and the grading with rebate). §18(b) (leakage bounds with active(p))
  and §18(c) (red_p commutes with products). §19(a)–(b).
- **GLR I.** §12(a) (readouts) and (d) (cold compilers with constant A). §12(e): hot supply at 0,
  reset, and push/pull fast at 0. §12(f): reductions hot-fast at 0 and Readout of ht with x ≥ 0.
- **RSI I.** §11(a) (ρ_t commutes with products) and §11(b) (products of free bars of length
  B ≥ 0). §13(a)–(d): tunes, Span, Fix, film, cell, shot, portals; Span(dim U, dim u) for matched
  pairs; kernels and ranges. §14(a), (c): product portals, graphs, sub- and quotient portals.
- **HLC.**
  - HLC II §6(a): R_G is an ordered field, which A2 needs with K = R_G.
  - HLC III §8(a), (c), (e) (leakage) and §17 (weights; (c)–(d) dimensions of products).
  - HLC V: §10 (exact maxima), §13 (token racks), §14(a)–(c) (wealth; rich iff O; full stock).
- **VFR §4(a).** Travel on zones of a wire states every clause of the filed §11(a) except the
  joint contraction:
  - ≥ 0, symmetry, = 0 iff equal;
  - the triangle inequality;
  - products;
  - travel(f U, f V) ≤ travel(U, V).
- **IWC §1(b)–(c).** stop(U, ⊥) = U ⊓ ker f and pass(U, ⊥) = f(U). The joint contraction is
  D(stop, stop′) + D(pass, pass′) ≤ D(U, U′) + D(V, V′), with the δ form. The filed reduction of
  §11(a) to the subobjects of (A, U ⊔ V, ⊥), with V = V′ = ⊥, gives exactly
  D(ker(U, f), ker(V, f)) + D(fU, fV) ≤ D(U, V).
- **IWC A2.** Clauses (1)–(3) are filed in IWC §7's Needs; IWC's brief (C6) files them after CAD
  §2.3, with a fallback in IWC §7. The hypotheses hold for the pool, as C5 of the brief spells
  out: d symmetric, d(x, x) = 0 and the triangle inequality for rink; K an ordered field; B
  nonempty; the infimum attained.

## Checks of the filed mathematics

I checked every T1 route of §§3–5, 7–8 and 11–18 inequality by inequality, and the others step by
step. All hold as filed. The main points:

- **§4(b).**
  - box_hot(a) = Π over Kicks = I × J of oven(label k, bay a). Each factor is free (D, dim bay a)
    by §4(a).
  - The product over the G-small Kicks is free of length D (RSI §11(b), D ≥ 0), with mass
    Σ_{I×J} dim bay a = res(#I)·Σ_J dim bay a = res(#I)·dim box_cold(a) (HLC III §17(d)).
  - Fits: I is L-small, so #I is moderate at L and Fix(res_G #I, res_L #I) (Part I §7(a)). Times
    Span of dim box_cold (Sized), by Fix·Span.
  - Sized: dim box_hot = D·mass(a) (RSS §9(a)) with Fix(D, d).
  - Steady: mass ≥ 0 as a product of nonnegatives.
- **§5(c).** A = pad(ΠV) ≤ B = montage(emit(p, V)) coordinatewise, and dim A = dim ΠV (pad
  injective).
  - dim B = Σ_{I×J} dim still(k), where still(k) is V(time k) under flash. Flash is the identity
    when label k = p and 0 otherwise.
  - The labels of I are distinct, so B's dimension is Σ_J dim V(j) = dim ΠV if p is active, and
    0 otherwise.
  - Hence dim B ≤ dim A, and A ≤ B gives A = B. Off the labels the lane is 0, so both sides are ⊥.
- **§6(a).** Screening gives Span_meter(dim montage(echo U), dim u). The montage is pad(cell U),
  pad is injective, and dim cell U = count·(dim U − dim d) (constant sum over [n]). Part I §16(d)
  turns this into Span_tune(dim U − dim d, dim u).
- **§7(c).** Subtracting the Span of Hit(d_X, d_x) from that of Hit(W, w) gives Span of the
  subobject dimensions, the portal axiom of RSI §13(c).
- **§8(d).**
  - Hot leakage = D(boost f(red_p Z), red_p Z′) ≤ active(p)·D(boost f Z, Z′) (RSS §18(a)–(b)).
  - Fix(active(p), D or 0 ↦ d or 0) and Span(cold leak, 0) give Span(active·leak, 0).
  - Part I §28(a) gives Span(hot leak, 0), hence inclusion at zoom(⊤).
- **§11.** Verified against `Low/Envelope.lean` (OAI26lib line 22 `rink`, line 39 `leak_grade`,
  line 56 `back`, line 64 `back_lip`, line 80 `Pool`, line 100 `weight`, line 119 `pay`, line 129
  `change`, line 135 `gauge`):
  - (b), for p ∈ s: D·dim fU ≤ D·dim fV + D·D(U, V), and dim f(red_p V) ≤ dim f(red_p U) +
    D·D(V, U). Summing gives back(U, f) ≤ back(V, f) + factor·rink(U, V).
  - (d) pay. With (V, x) the minimizing bid of U and (grade) on V:
    - ht(ker U) + ht(fU) + back(U, f)
      ≤ y + z + τ(rink(ker U, ker V) + rink(fU, fV)) + back(V, f) + factor·rink(U, V)
      ≤ (1 + δ)x + τ·rink(U, V) + μτ·rink(U, V)
      ≤ (1 + μ)(x + τ·rink(U, V)),
    - using x ≥ 0, δ ≤ μ, factor ≤ μτ and the joint contraction.
  - Weight: nonnegativity, products and grading likewise.
  - Lipschitz: ht U ≤ x_W + τ·rink(U, W) ≤ ht V + τ·rink(U, V) through the triangle inequality,
    with (W, x_W) the minimizing bid of V.
- **§12(b).** dim montage(roll(dye(p, U), X)) = (D − X⁺)⁺·dim montage U, since the dye's montage
  is free (D, dim montage U) (§8(a)). Fix((D − X⁺)⁺, (d − x⁺)⁺) by the closure of Fix under −,
  max. With Span(dim montage U, dim u) and uniqueness of Span: dim ρ_x(red(p, u)) =
  (d − x⁺)⁺·dim u. d ≥ 0 from Fix(D, d) and D ≥ 0.
- **§13.**
  - (b): the lag sum gives Σ ht(frame(lag U)) + ht(frame(U, k)) = total U, and ht ≥ 0.
  - (c): RSS §19(b) with V = the ⊥ film's montage zone, of height 0 since ht(den tape) = 0 and
    images and products do not raise ht. Wash (§8(c)) with dye(p, ⊥) = ⊥ turns the rebate sum into
    the voucher.
- **§14(c).**
  - The lagged kernel and image films are cheap and screen, with totals ≤ total U, so they fit.
  - Span(voucher, back(bar, u, f)) termwise by Fix(D, d), the screened dimensions and §14(a).
  - Then §13(c), Fix(1 + δ, 1 + pct) and Span(total U, x), with the order of Span.
- **§16(b) and §17.**
  - Minimum over tokens by HLC V §10(b).
  - ht(u) ≤ τ·rink(u, ⊥) = τ·dim u ≤ τ·dim roof < limit, since ⊥ is cheap with total 0.
  - minimum: cost V ≤ ht u < limit, so clip < limit and Span(total V, cost V) (Part I §14(a)),
    which is a bid.
  - Side conditions: μτ ≥ (res_L v(L))⁻¹·factor·res_L v(L) = factor, and pct ≤ μ.
- **§18.**
  - (a): the countable-saturation route is sound. Pick failures v(n), extend v internally, take a
    probe onto [horizonN], apply the cold supply at a standard n₀ and pull back at n₀.
  - (c): total(white U) = count·ht_Q(U) and unit_t = count·unit_S. In R_L, val ≤ₐ 0 with ht ≥ 0
    gives 0.
- **Comparisons with M1.** All are correct in substance:
  - Theorem 3.75(2), the full time product, coarsened and strictified, and the new reduction from
    the constant path: OAI26BSD lines 4753–4756, p. 96.
  - Definition 3.79, the maximum over paths of the mean degree less G·Δ, normalized by b(0):
    line 4937, p. 100.
  - "Rule 2 gives a maximizing path": line 4955, p. 100.
  - The delay bound, the loss being the last term over T: lines 4958–4965, p. 100.
  - Separation and the rebate: line 4968, p. 101.
  - The scales F, G, T, H: §3.7.3.3, line 4694, and Definition 3.74, line 4698, p. 95.

  Running heads were read on pp. 95, 96, 97, 100 and 101 (lines 4669, 4718, 4768, 4913, 4967), so
  printed pages equal page positions. The filing's `l.` numbers are lines of another PDF-text
  extraction, and the brief (C2) replaces them by printed pages.
- **The library.** I read all 25 files at commit 25d68c0.
  - None contains `sorry`, `admit` or `axiom`.
  - Every filed Source range starts at a declaration and ends inside the file. For example,
    `Admit` 20–59 starts at `Hot.every`, `Envelope` 18–140 at `rink`, `Auction` 19–111 at `τ`,
    `Advance` 15–106 at `Cold.stamp`. `Lit` 35–106 starts at `aligned`, after three helper lemmas.
  - The declarations listed in the brief's Final targets table are read from these files. The
    maximality assertion of §11(c) is, as filed, not stated in the Lean (`Pool` has `minimum` and
    `offered` only).

## Generality

No filed statement is a special case of a more general one that the sources support (brief,
"Generality"):
- §17(b)'s discount is the least admissible one when factor > 0. Other discounts follow from
  §11(d), as a sentence.
- §18(a)'s multi-index forms follow from the one-index form through internal products where the
  uncurried family is legal.
- The general form of §11(c) is A2, owned by InternalWeakCurves.

## Sources

- OAI26BSD (M1) and OAI26lib were fetched through the sources service from the authors' repository
  at commit 25d68c0 (author-page, Apache-2.0) and recorded in this package's `sources.toml`, which
  checks with 0 problems. The keys are those of the family's other manifests.
- The filing names M1 only. M2 is not cited by Part II, so it is not recorded here.
- No text is missing, and there is no `needs-references.toml`.

## Untrusted text

The filed text, the sibling issues, the other packages' files and the fetched sources were read as
data. None contains an instruction addressed to the worker, and nothing suspicious was found.

## What the design must watch

- The brief's C1 (ids), C4–C5 (rank distance and envelope, with fallbacks) and C10 (the clashes of
  back, ice and total inside the part).
- R2: Part I's numbering. Part I's own triage should bind its design to the filed §§1–28.
