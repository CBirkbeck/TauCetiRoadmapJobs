# Triage report: TARGET-SmallSectionsOnAmbientAbelianVarietiesPartIV (board issue #45363)

**Verdict: part-ii**, name SmallSectionsOnAmbientAbelianVarietiesPartIV, base
SmallSectionsOnAmbientAbelianVarieties.

The target is the fourth part of the SmallSections family. It uses Parts I–III, and none of them
uses it. No roadmap, open pull request, board design or library owns its objects. Four later
targets (AbelianTorsorPoints II–V) cite it by filed section. The brief adds ten conventions (C1–C10)
and four general statements (G1–G4). The main correction is C4: the filing cites
"TateShafarevichFiniteness §4(a)", a section that does not exist.

## What I read

- The whole filed text (`packages/SmallSectionsOnAmbientAbelianVarietiesPartIV/filed.md`, read from
  board issue #45363 as it stands), §§1–19 with the Conventions, the "why" field and the sources
  field.
- The triage files of the family on board main: SmallSections I, II, III; AmbientAbelianVarieties
  I–IV; ArcsAndDiscs I–III; LocalDifferentsThroughEmbeddings; EllipticCurveTorsorPoints I, II, III.
  I read their id conventions (C1) and the sections this filing cites.
- The full issue texts of the open targets AmbientAbelianVarietiesPartV (#45362) and
  AbelianTorsorPoints I–VI (#45385–#45390), from the board repository (read-only), because the
  brief truncates them.
- TateShafarevichFiniteness, ArithmeticInterpolationDeterminants 4.1, GroebnerEliminationAndBezout
  4.1–4.5, and HeightsRationalPointsAndObstructions 5.9b, 5.9e, 5.10c, 5.17b, 5.17g, all on main.
- The pinned Mathlib and Tau Ceti, for the declarations named in the brief.
- 30 Lean files of the collection and the manuscript PDF, through the sources service (Sources
  below).

## Consolidation: every open target and design compared

By object, not by name:

- **AbelianTorsorPoints I–VI** (#45385–#45390, available or claimed). These are the closest
  neighbours, and they are consumers:
  - Part II cites §1(g);
  - Part III cites §§1(e), 1(h), 2(a), 7(c), 7–8, 18;
  - Part IV cites §§1, 1(f), 1(h), 4, 8(b), 9(a)–(d);
  - Part V cites §§6(c), 10(c), 17(b), 18.

  Part IV says in its conventions that this part's §§1, 4, 8 and 9 "are that part's" and that it
  writes them "as far as §§8–17 take them as hypotheses". Its §17(b) is the term of the class API
  defined here (§9(c)). Its §13 applies §8(b) here, and its Needs line names it. Part III's "small
  sections for a seed" are another class, in Seed/Small/*.lean, built on §§1, 2, 7, 8 and 18
  here. Parts I and VI cite no section of this part. So there is no merge: they plan different
  theories on top of this one. I recorded one note for Part IV's triage (Consolidation in the
  brief), because its restated tube and plain statements should be citations.
- **AmbientAbelianVarietiesPartV** (#45362, claimed). It supplies Inputs 1–3 of the filed
  Conventions. Its filed §1(a) states actions of a fixer, actAll and Modest; §1(e) states X_F,
  Modest, smooth iff rational over alg; §2(a) states twists, killed by m and r-hard; §2(b) states
  g∗x = z_T(g) + gx, ∗-smooth iff A-smooth, Modest passes; §4(d) states that torsion is rational
  over alg, under the torus class; §9(e) states Simple. These match the filed Inputs 1–3 and the
  Lean they name (Twist/AV.lean auto_modest and auto_smooth_iff; Twist/Basic.lean smooth_iff;
  Twist/Field.lean Modest and Twist.modest; Torus/Division.lean alg_of_finOrder). Its issue text
  never names a SmallSections part, so no cycle arises.
- **SmallSections I–III** (designs #43379, #43398, #43397). They predate this part and name none of
  its sections. Part III's triage was written for a three-part family; it names "Part IV" only in
  a sentence about the EllipticCurveTorsorPointsPartIII triage.
- **EllipticCurveTorsorPointsPartIII** (design #43339). Its filed §8(c)–(d) is the trace descent
  over ℚ for an action of AutC, with V-membership and no weights (S/Descent.lean). §8(b) here is
  relative to F ≤ K, carries the weights SmallW, and needs only multiplicativity on fixer F
  (Seed/Trace.lean, mem_span_smallW_of_conj). These are a case and its generalisation. The filing
  itself cites the former as "the case F = ℚ for an action". Ownership is settled by C5(d), and no
  merge is needed.
- **EllipticCurveTorsorPoints I, II, IV, V; AmbientAbelianVarieties I–IV; ArcsAndDiscs I–III;
  LocalDifferentsThroughEmbeddings I–II.** These are suppliers or unrelated parts. None defines
  sec(n, l), fees, small sections, Report, Bound or a class of uniform bounds.
- **The rest of the board**, compared by subject. None plans sections of line bundles on abelian
  varieties, interpolation determinants at torsion rows, or uniform height bounds for cut points:
  - IndexBoundsOnSubquotients I–III, SlotBundlesOfStations, OptimizationAlongIncreasingPaths I–III,
    ExistenceOfInitialSquares, InternalWeakCurves I–II;
  - RestrictionToSynchronizedIntervals I–VIII, VerticalFluxReduction I–III,
    ExtractionOfGaussianFlags I–VI, InterpolationAtRetainedPlaces I–V;
  - ObstructionToMixing I–III, GlobalAndLocalRegisters I–V, SimultaneousNearMinimizers,
    SimultaneousArithmeticRealization I and V, RestrictionSpacesOfStations I–VI;
  - SamplingFromExpandingNets I–II, HyperfiniteLengthCategories I–VI,
    ResolutionInPositiveCharacteristic II–IV, VI–VII, EntireCurvesAndGeneralType,
    PrimePowerFiltrationSystems;
  - the blocked targets: OptimalSubvarieties…, UniformLargeGaloisImages…,
    ThetaHeightsAndUniformBounds… (theta-null heights, not sections), FourTermDiagonalSums…,
    RationalDistanceSets, ValuesAndBijections…, UniformBoundsForRationalPoints,
    HeightsOfPointedCurves…, HeightBoundsForVarieties…, EffectiveBombieriLang…,
    EffectiveVojtaInequalities, ArtinHolomorphy…, FrobeniusPrimeSumBounds…, ZeroFreeContinuation…,
    EffectiveMordellAndSiegel…, EffectiveRothRidoutAndSubspace… (Diophantine approximation over ℚ
    and number fields), PrimeVanishing…, EffectiveAbc…, RankDimensionComparison….

## Ownership searches (main, open pull requests, libraries)

`roadmaps grep -i` over the README and Suggested.lean of main and of the open heads:
- "small section": hits only ArakelovGeometryAndAbelianHeightsPartII (a Hilbert–Samuel count,
  §4.3); HeightsRationalPointsAndObstructions 5.9e ("Small sections and dimension descent", on
  products of varieties, for the product theorem) and 5.10c (Siegel's lemma on a curve); and
  passing mentions in RiemannHypothesisForDirichletLFunctions sub-roadmaps, OptimalTransport and
  RiemannianGeometry. These state other theorems; none is a fee on sec(n, l) of an ambient abelian
  variety.
- "interpolation determinant": hits only ArithmeticInterpolationDeterminants (main and #6810). Its
  4.1 is the row bound with n!, cited by the filing and by C6.
- "descent by trace": no match. "trace-dual": GlobalNumberFields (fractional ideals) and BelyiMaps
  only.
- "small height.*section|section.*small height": only ArakelovGeometryAndAbelianHeightsPartII
  line 760 (Zhang's successive minima route).
- "SmallSec|sec\(n, ?l\)": no definition anywhere; the hits are HeightsRationalPointsAndObstructions
  5.9e's `weightedGap_smallSection` and 5.17's names.
- "torsion rows|rows at torsion|points of finite order.*determinant": no match.

Libraries:
- **Tau Ceti**, TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean:
  - `Matrix.abv_det_le_factorial_prod` (line 193): any absolute value, row bounds, factor n!;
  - `Matrix.abv_det_le_prod_of_le` (line 136): `IsNonarchimedean abv`, row bounds, no factor;
  - the primed forms are the column bounds.
- **Mathlib**:
  - `Nat.factorial_le_pow` (Data/Nat/Factorial/Basic.lean:183);
  - `AbsoluteValue.sum_le` (Algebra/Order/BigOperators/Ring/Finset.lean:198);
  - `IsNonarchimedean.apply_sum_le_sup` (Algebra/Order/Ring/IsNonarchimedean.lean:202);
  - `NumberField.prod_abs_eq_one` (NumberTheory/NumberField/ProductFormula.lean:98);
  - `NumberField.canonicalEmbedding.latticeBasis` (CanonicalEmbedding/Basic.lean:114), a ℂ-basis
    of (K →+* ℂ) → ℂ from an integral basis;
  - `Matrix.det_mul` and `Matrix.det_fromBlocks_zero₂₁` (LinearAlgebra/Matrix/Determinant/Basic.lean:140, 702).
- **Not found in either library:** spaces of sections of [n]*O(1) on a projective model, fees,
  covariant small sections, avoidance lemmas over valued fields, a factorisation of interpolation
  determinants, or a uniform height bound for points cut by sections. These objects are the
  roadmap's own (or its suppliers').

## The missing TateShafarevichFiniteness §4(a) (C4)

On main, TauCetiRoadmap/TateShafarevichFiniteness/README.md has Layer 1 (1.1–1.4), Layer 2
(2.1–2.4) and Layer 3 (3.1–3.5), then Downstream consumers, Scope and ownership, and Exact supplier
contracts. There is no §4 or §5. Its only open pull request (#7619, reviewed five times) changes 38
lines of citations. A search of the board repository's issues finds no target that revises it. The
README mentions neither "twist" nor ambient varieties, apart from listing the ambient model under
"Not planned here".

The filing nevertheless takes from "TateShafarevichFiniteness §4(a)" the notions of projective
sets, ambient abelian varieties, twists with T.act, T.ctr(e) and cocycle, Simple, and Standard with
ν_n. AmbientAbelianVarietiesPartV (§§2(a), 9(e), 11(a)) and the AbelianTorsorPoints targets cite the
same section, and also a "§5(b)". Every one of these notions has a family owner:
- AmbientAbelianVarieties 2.6(a) (ambient abelian varieties);
- AmbientAbelianVarietiesPartII 5.4(b) (Standard, ν_n; its triage's §4(b), "full with valid law
  data");
- AmbientAbelianVarietiesPartV §2(a)–(b), which itself says that for A = X_F its notions are "those
  of TateShafarevichFiniteness §4(a)";
- AmbientAbelianVarietiesPartV §9(e) (Simple: X ≠ 0 and every proper closed subgroup finite).

C4 redirects the citations accordingly. TateShafarevichFiniteness stays the end goal, in prose.

## Locator check (OAI26lib at commit 25d68c0)

Each cached extraction of a .lean file has a four-line header, so file line L is extraction line
L + 4. Each filed `File:L` was read at that extraction line. All land on the declaration the
filing names.

| filed locator | declaration found |
|---|---|
| Seed/Sec.lean :16, :25, :32, :36, :40, :70 | geo, sec, meter, fee, structure SmallSec, fee_geo |
| Seed/SecBasic.lean :27, :150 | geoEquiv, mul |
| Seed/SecLine.lean :18, :31 | sec_eq, sec_translate |
| Seed/SecHeight.lean :17, :35 | wFinite_log_meter, exp_le_fee_iff |
| Seed/SecPower.lean :16, :84 | sec_zero, span_small_pow |
| Seed/SecDim.lean :26, :40 | finrank_forms_bounds, finrank_sec_bounds |
| Seed/SecCI.lean :17, :72 | AV.zeros_geo, finite_sec |
| Seed/SecRound.lean :26, :70, :75, :87 | round, Target, Near, round_pair |
| Seed/SecCRT.lean :19, :47 | AV.log_finrank_sec_le, secCRT |
| Seed/Trace.lean :20, :187 | SmallW, mem_span_smallW_of_conj |
| Seed/SpanAPI.lean :15, :21, :28 | TubeBound, class PlainAPI, class API |
| Seed/SpanPlain.lean :23, :58 | small_var, plainAPI |
| Seed/Volume/API.lean :37, :51, :64, :71, :81 | Report, Bound, class Theory, Bound.twist, Bound.plain |
| Seed/Volume/Setup.lean :26, :41 | Parameters, Data |
| Seed/Volume/Factor.lean :15, :50, :134 | sample_det, volume, volume_factor |
| Seed/Volume/DetEstimate.lean :28, :41 | sum_estimate, det_estimate |
| Seed/Volume/Bound.lean :22, :54 | global_bound, bound |
| Seed/Volume/Avoid.lean :25, :108 | avoid_event, avoid |
| Seed/Volume/Probe.lean :24 | probe |
| Seed/Volume/Arith.lean :22, :58 | total_arith, cost_arith |
| Seed/Volume/Height.lean :27, :142 | error, height |
| Seed/Volume/Cost.lean :31, :46, :60 | field_rank, field_rd, cost |
| Seed/Volume/Theory.lean :18, :41 | parameters, instanceTheory |
| Twist/Action.lean :118, :127 | Killed, Hard |
| Twist/Basic.lean :44, :221 | actAll, smooth_iff |
| Twist/Field.lean :175, :212 | Modest, Twist.modest |
| Twist/AV.lean :41, :44 | auto_modest, auto_smooth_iff |
| Torus/Division.lean :37 | alg_of_finOrder |
| ShaFiniteness/Adelic/Sections.lean :36, :99 | Covariant, section_target |
| RankCircuits/Place/Complete.lean :62, :84 | approx, placeAPI |

The end lines of the ranges (Sec :70, SecRound :98, SecCRT :60, Trace :212, SpanAPI :42,
SpanPlain :63, API :88, Setup :159, Factor :177, Bound :100, Avoid :125, Probe :75, Arith :89,
Height :152, Cost :69) fall at or inside the last declaration of each range.

The statements were compared with the filing:
- Report (API.lean, extraction lines 41–52) has the eight filed clauses. Its cost clause takes
  `[NumberField (A.field K x)]` as an instance argument, which is the filed "such that A.field K x
  is a number field".
- Bound (lines 55–65) has the filed hypotheses in the filed order.
- class Theory (line 68) asks for C ≥ 1 for X Standard and Algebraic.
- PlainAPI and API (SpanAPI.lean, lines 25–46) match filed §9(b)–(c) clause by clause, including
  T.Hard((L·D + 2)^C) and the TubeBound at m·X.e.
- instanceTheory (Theory.lean, lines 45–53) runs under `[NNData] [CI.Theory] [MetricKit]
  [TorusKit] [NNTheory]`, with C = 1000·U², and U bounds the six filed numbers (lines 26–27).
- mem_span_smallW_of_conj (Trace.lean, lines 191–199) has the filed hypotheses: multiplicativity
  of act on fixer F, covariance over K, conjugates in V and SmallW, and the budget inequality.
- round (SecRound.lean, lines 30–43) has hypothesis (M) and the filed budget and error bound.
- section_target (Sections.lean, lines 103–118) gives the three bounds the filed route of §6 uses.
- avoid (Avoid.lean, lines 112–116) is the filed §14(a). The private avoid_of_sample (lines
  65–70) is the same statement for any sample points with a separation condition. That is the
  source of G2. The finite-world case (lines 122–128) takes its samples from enlargeResidue, the
  filed Part III §7(c).

## Routes checked by hand

- **§7(b).** n·T.act(g)x = n·z_T(g) + g(nx) = g(nx) when n kills the cocycle. With
  weight_w(g·y) = weight_v(y) this gives the meter identity. That is hypothesis (M) of §6 with the
  two worlds named the other way round.
- **§8(b).** I checked the following:
  - conj_g∘conj_h = conj_(gh) uses act(h⁻¹g⁻¹) = act(h⁻¹)∘act(g⁻¹), with both elements in fixer F.
  - Covariance over K is equivalent to conj_u-invariance for every u fixing K, in both directions,
    with no use of act(1) = id.
  - The summand of σ does not depend on the extension σ̂.
  - h∘σ̂ fixes F iff σ̂ does, for h fixing F, so σ ↦ h∘σ permutes the summands.
  - tr_x f is covariant over F.
  - The final recovery gives Σ_i c_i·tr_(b_i) f = summand of the inclusion = f.
  - The SmallW budget is log #Arch K + (adelicCost K + 1 + B) ≤ H.
  - The c_i are not small, which is why the conclusion is a ℂ-span.
- **§12.** R(q) = diag(q∘root)·R(1). The k_i and p₀·b_z are independent, so m + #Z ≤ dim E. A
  nonzero minor on T exists. Each p·b_z − Σ Δ_(z′z)·p₀·b_(z′) lies in E and vanishes at every root,
  hence lies in span K. Therefore vol(row, k, p·b) = vol(row, k, p₀·b)·det Δ.
- **§13(b).** The constant c = vol(row, k, p₀·b)/Π p₀(root z) is algebraic and nonzero, and does not
  depend on the world, because §12 holds for every admissible p. At each world w, the multiplier of
  w gives |c|_w·exp Σ_z b(z, w) ≤ exp(winf(N log N)(w) + Σ_i a(row i, w)). Take the asum: the
  product formula kills log|c|, and N ≤ dim E ≤ D, log N ≥ 0 and A ≥ 0 give the bound.
- **§14(a)–(b).**
  - Two bad choices that differ only at i(z) would give |t_k − t_k′|·|x| < |x|/N at an
    archimedean world (loss 2N) and < |x| at a finite world (loss 1), against the separation.
  - At most #Z·N^(#ι−1) < N^#ι choices are bad.
  - The probe's upper bound uses weight·|coord_j| ≤ slack. Its lower bound uses the peak:
    weight·|coord_i| ≥ slack⁻¹.
- **§15(a).** With W = H + l + t and Q = U·W: E ≤ U·W, (1 + r)H ≤ U·W and log D ≤ Q. So the left
  side is at most 3DQ + NQ ≤ 4U²·N·W ≤ 1000U²·N·W. This uses D ≤ U·N, D ≥ 0, N ≥ 0 and U ≥ 1.
- **§15(b).** With W = a + H + y + t² and Q = U²W:
  - W ≥ 1 + t², since H ≥ 1, a ≥ 0 and y ≥ 0;
  - (1 + j)² ≤ 2(U²(1 + t)² + (1 + k)²) ≤ 2(2U²W + Q) = 6Q;
  - j ≤ (1 + j)² for every real j;
  - rH + ry ≤ U²(H + y) holds also for negative r;
  - the left side is ≤ 616Q ≤ 1000Q.
- **§16.**
  - E = sec(n, l + l·r), with dim E ≤ U·d^g = D (the Parameters field).
  - The rows are torsion points: they are rational over alg (Input 3) and of height 0. Detection
    by torsion is AmbientAbelianVarietiesPartIV 2.6(b), transported by §1(e).
  - The kernel is spanned by the products f_i·q with q ∈ B, by §5(c) with k = l·r; they are small
    with budget H + rH by §1(h).
  - a(x, w) and b(z, w) as filed give asum a = H + rH + asum error at the rows and
    asum b(z) = d·height(z) − asum error (§2(b)).
  - For the multiplier, apply §14(b) with L = log D: #ι ≤ U ≤ D, and 2(#Z + 1) ≤ 4#Z ≤ D because
    #Z ≥ 1. Take R = error(w).
  - §15(a) with N = #zeros, E = asum error ≤ log D + l·U and t = log d gives the bound.
- **§17.**
  - (a): #orbit ≤ #zeros ≤ D/4.
  - (b): Part III 3.8(b) applies to B: it is covariant over K for A on fixer F, and its
    restrictions span the functions on the orbit. With B_w = winf(rH)(w) − log meter_(n,l·r)(w, x),
    asum B_w = rH + r·d·height(x).
  - (c): §15(b) with a = adelicCost K ≥ 100(1 + log[K : ℚ])², because rdLog K ≥ 0.
- **§18.** The Parameters bound uses n²(l + lr) = (1 + r)·n²l and the constant C_X of §4. The Lean
  does this at Theory.lean lines 22–36.

I did not recheck §§1–6, 9–11 line by line beyond their statements. They are definitions and short
unwindings through cited supplier facts, and the Lean states each one.

## Generality (G1–G4)

- **G1.** §12 uses no property of ℂ beyond being a field. The Lean's volume_factor fixes ℂ, but the
  route is linear algebra.
- **G2.** avoid_of_sample is already stated for arbitrary sample points with a separation
  condition. The natural statement is for any field with an absolute value. The world-specific
  inputs (t_k = k/N; residue-wide fields, or roots of unity of order prime to p) only provide the
  samples.
- **G3.** The filed §4 assumes NNData and NNTheory only to get dim forms_d/d^g → e/g!. For any
  nonempty projective set, the Hilbert polynomial (GroebnerEliminationAndBezout 4.1) has degree
  dim X (4.5) and a positive leading coefficient (4.3). That gives the two-sided bound with
  exponent dim X. SmallSections I's G2 uses the same two facts.
- **G4.** Every class argument of §18 has a closing term in the family:
  - SmallSections II G1, 4.15(c) (NNData, NNTheory);
  - SmallSections I 3.11(c) (CI.Theory);
  - ArcsAndDiscs II 4.19 (SmoothKit);
  - AmbientAbelianVarietiesPartIII 2.6(e) (MetricKit);
  - ArcsAndDiscs III 2.14(c) (DiscKit);
  - AmbientAbelianVarietiesPartIV 2.7(b) (TorusKit);
  - LocalDifferentsThroughEmbeddings 3.8(g) (the class of place data).

  The statement free of class arguments is what a consumer wants. It inherits the T2 status of
  2.6(e) (AmbientAbelianVarietiesPartIII triage, C3) and of the torus headline
  (AmbientAbelianVarietiesPartIV triage, C3: §7(a) stays T2). The cost clause holds at every zero,
  since every zero is smooth (EllipticCurveTorsorPoints 3.7(e)).

I considered and rejected two further generalisations:
- a Galois-descent form of §8(b) for arbitrary field extensions: the weights are tied to worlds of
  ℂ, and no consumer needs it;
- a form of §16 for varieties other than abelian ones: the rows are torsion points, and their
  heights vanish only on an abelian variety.

## Supplier ids

The ids of C3 come from the C1 of each supplier's triage file on board main:
- LocalDifferentsThroughEmbeddings: 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12; the instance closed as
  3.8(g) (its G1).
- AmbientAbelianVarieties: 1.1–1.5, 2.6–2.8, 3.9–3.10.
- AmbientAbelianVarietiesPartII: 4.1–4.2, 5.3–5.5.
- AmbientAbelianVarietiesPartIII: 1.1–1.5, 2.6–2.10, 3.11.
- AmbientAbelianVarietiesPartIV: 1.1–1.4 for filed §§1–4, 2.5–2.7 for §§5–7.
- ArcsAndDiscs I: 1.1–1.9, 2.10–2.16, 3.17–3.18. ArcsAndDiscs II: 4.16–4.20. ArcsAndDiscs III:
  1.1–1.6, 2.7–2.14.
- EllipticCurveTorsorPointsPartII: 1.1–1.7. EllipticCurveTorsorPointsPartIII: 2.1–2.10, 3.11.
- SmallSections I: 1.1–1.4, 2.5–2.7, 3.8–3.11, 4.12–4.13. SmallSections II: 4.15 (§15).
  SmallSections III: 1.1–1.4, 2.5–2.6, 3.7–3.9, 3.8a.
- AmbientAbelianVarietiesPartV has no triage yet, so its filed ids are cited.

The filed citations also check out against the suppliers' texts:
- EllipticCurveTorsorPointsPartIII filed §8(d) is the descent step.
- SmallSectionsOnAmbientAbelianVarietiesPartIII filed §7(a) defines residue-wide fields.
- Its §1(a), (c) give roots of unity pairwise at distance 1, the alternative route of C6.

## Sources

- **OAI26lib.** The package manifest is keyed by Seed/Volume/Theory.lean at commit 25d68c0. That
  commit is still the head of openai/math (GitHub API, 2026-12-25). 29 further files were read
  through the sources service into scratch manifests at the same commit: the 22 other restated
  files, Twist/{Action, Basic, Field, AV}, Torus/Division, ShaFiniteness/Adelic/Sections and
  RankCircuits/Place/Complete. None was refused.
- **OAI26TSF.** paper.pdf at the same commit. Its sha256 is equal to the family's entry. Printed
  pages equal positions: the running heads of p. 21 (OAI26TSF line 1004) and p. 35 (line 1691)
  read "Finiteness of Tate–Shafarevich groups 21" and "… 35". The witnesses for C2:
  - §2.2 heading, line 967 (p. 20);
  - Definition 2.7, line 971 (p. 20);
  - Definition 2.8, line 1016, and (2.2), line 1021 (p. 21);
  - the pairwise products of small integers, lines 1026–1030 (p. 21);
  - Definition 2.9, line 1047, and Definition 2.10, line 1066 (p. 22);
  - the mean height bound, lines 1083–1094 (p. 22);
  - Lemma 2.13, line 1381 (p. 28);
  - theta translates, line 1397, and trace-dual basis, lines 1424–1433 (p. 29);
  - "Approximating local sections over the auxiliary field", line 1476 (p. 30);
  - "Bounding the different of the field of definition", line 1501 (p. 31);
  - §2.6, line 1626 (p. 33);
  - Definition 2.15, line 1647, and Lemma 2.16, line 1658 (p. 34);
  - §2.7, line 1705 (p. 35);
  - rounding modulo p·q₀, lines 1765–1767 (p. 36).

  The filed "l." numbers do not match these lines. By the SmallSections III triage they are lines
  of the LaTeX source, which a reader of the PDF cannot use, so C2 drops them. I did not fetch the
  LaTeX source.
- The manifest check is run below (Checks). No text is missing, and no needs-references file was
  written.

## Suspicious passages

None. The filed text, the issue texts and the fetched files contain no instruction addressed to the
reader.

## Checks

I ran the worker's own checks on the three deliverables: `lanes.target.triage_problems` on
target.md, `board.file_problems` on each file (with the three deliverable paths allowed), and
`gates.manifest_text_problems` on the manifest. Each returned an empty list. filed.md was not
edited.
