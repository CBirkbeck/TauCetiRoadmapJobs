# Triage report: TARGET-SlopeLawsAndMaximisers (board issue #45560)

**Verdict: `design`, under the name SlopeLawsAndMaximisers.** This target is Part I of the family
and its base. No roadmap, open pull request, board package or library owns its objects. It does
not continue an existing roadmap. Its later parts, II (#45561) and III (#46191), are separate
targets that consume it, so this is not a merge.

## 1. Consolidation with the board

I compared the target with every open target and design on the board, object by object. The
objects compared were:

- finite measures on ℝ with a first moment, of any mass;
- the convolution semiring;
- stop-loss, put and deviation functions;
- the existence of a law from a pair of functions (C, P);
- the orders ≤_call and ≤_tail for unequal masses;
- the decreasing quantile and the quantile distance;
- the topology induced by C and P.

Findings:

- **SlopeLawsAndMaximisersPartII (#45561) and SlopeLawsAndMaximisersPartIII (#46191).** These are
  the same family's later parts. I read both issue bodies.
  - Part II covers degrees on lattices with real rank, maximisers and slope laws of degrees. It
    cites this part clause by clause: the conventions and §§1, 2(b), 2(d)–(g), 3(a), 3(c), 4(a)
    and 5(a).
  - Part III covers rank cones and relaxed degrees along ultrafilters. It names only the headline
    §6(e).
  - Neither plans measures on the line. They are consumers, not overlaps.
- **Targets whose statements cite this part (an open-issue search for the name).**
  - TensorCompatibleDegreeExtensions (#46285) cites the conventions and §1(a), (c), (f), (g) and
    §3(a), (d)–(g).
  - TensorCompatibleDegreeExtensionsPartII (#46373) cites the conventions and §§1(a), (c) and
    3(a), (d)–(f).
  - CoherentArithmeticCategoriesPartII (#45713) cites §1.
  - CoherentArithmeticCategoriesPartIV and PartV (#45715, #45716) and FunctorsOnRankUltraproducts
    (#46266) cite only Parts II and III.
  - All of these are consumers. Because so many cite clauses directly, the brief keeps the filed
    numbering (C1).
- **Board packages that mention stop-loss functions or this name** (a grep of every `target.md`,
  `filed.md` and `README.md` under packages/):
  - TensorizationAndEdgeCollisionsPartII. Its target.md N1 already records this part as the owner
    of call functions of finite measures. It keeps its own tent identity, G2(b), as coordination
    and not as a merge. That is consistent with this brief.
  - HyperfiniteLengthCategoriesPartVI and MinimalCostLiftsPartII. Their stop-loss mentions are
    half-line and window forms of StochasticOrders §4.1 over ordered fields. These are different
    objects.
  - ExtractionOfGaussianFlags. Hinge moments of Gaussian laws; a different object.
  - The PressureLawsAndTaggedPackets filings. Their "slope laws" are a homonym, rules for slopes
    of boxes.
- **Other open targets on similar ground.** None of them plans finite measures on ℝ with this
  structure:
  - InterpolationByReferenceFlagsPartII, internal measures;
  - QuantitativeEquipartition, laws on finite sets;
  - StabilityOfCocyclesOnExchangeableArrays, laws of arrays;
  - SpecializationToCommonQuotients, penalised degrees, which is close to Part II's subject and
    not to this one's.

## 2. Is it planned already?

- **Roadmaps on main.**
  - StochasticOrders. §1.1 has monotone test functions for probability laws. §2.1 has
    `StochasticLE` on upper sets. §4.1 has the increasing convex order with its stop-loss form,
    and lists antisymmetry on integrable laws as a prose target.
  - MeansMajorizationAndDiscreteInequalities §6.1: the convex order of probability laws, its
    stop-loss characterisation, and prose targets for antisymmetry and for the least element δ_m.
  - OptimalTransport §§3.4, 3.5 and 3.7: W_p convergence, convolution contraction, and the
    quantile formula.
  - RiskMeasures, BinomialToBlackScholes and FinancialMathematics contain call prices of specific
    models only.
  - None of these has unnormalised laws, the semiring, ≤_call for unequal masses, the existence of
    a law from (C, P), the quantile distance for unequal masses, or the topology of §1(d).
- **Open pull requests.** I ran `roadmaps grep` over all 543 heads and main with these patterns:
  - "stop-loss", "stopLoss", "call function", "call price", "potential function", "Breeden",
    "peacock", "Kellerer";
  - "semiring of measures", "convolution semiring", "topological semiring" with measures,
    "quantile distance", "Kantorovich–Rubinstein norm", "flat metric".

  The only hits were:
  - draft #9330, which adds StochasticOrders §4.6, determination by stop-loss transforms of
    degree n ≥ 1 for probability laws (I read it);
  - #6810, which touches MeansMajorizationAndDiscreteInequalities, StochasticOrders and
    OptimalTransport without dropping §§1.1, 2.1, 4.1, 6.1, 3.4, 3.5 or 3.7 (checked at the head,
    and by `roadmaps overlaps`: no dropped ids);
  - unrelated uses of "flat metric".
- **Pinned libraries.**
  - Mathlib has `MeasureTheory.Measure.conv` with its semiring lemmas, `ext_of_Ici`,
    `ConvexOn.monotoneOn_rightDeriv`, `StieltjesFunction.measure` and `IsTopologicalSemiring`. It
    has no stop-loss transform.
  - Tau Ceti has `TauCeti.StochasticLE` and the quantile and upper quantile API in
    `TauCeti/Probability/Quantile.lean`, with every declaration the filing names. Each was found
    by grep at its declaration, including `MeasureTheory.Measure.le_upperQuantile_iff` (public at
    Quantile.lean:577, for probability measures).
  - Tau Ceti also has `MeasureTheory.Measure.cdf_le_iff_integral_le_of_monotone`,
    `MeasureTheory.Measure.eq_of_cdf_le_of_integral_eq`,
    `TauCeti.wassersteinEDist_eq_eLpNorm_quantile_sub`,
    `MeasureTheory.Measure.isOptimalCoupling_quantileCoupling`,
    `TauCeti.WassersteinSpace.tendsto_iff_tendsto_toProbabilityMeasure_and_lintegral`,
    `TauCeti.wassersteinEDist_conv_right_le` and the layer-cake form of the stop-loss transform,
    `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`.
  - Neither library has stop-loss existence or a convex-order type. A grep for "stopLoss",
    "ConvexOrder", "IncreasingConvex" and "max (x - t) 0" found only the layer-cake formula and
    hazard-rate uses.

So it is not a duplicate.

## 3. New roadmap or Part II

It is not a continuation of StochasticOrders, MeansMajorizationAndDiscreteInequalities or
OptimalTransport. Its object is the commutative semiring of finite measures of every mass, which
none of them has. It uses those roadmaps' probability-law statements after dividing by a common
mass. Its own Parts II and III continue it. So the verdict is `design`.

## 4. The missing supplier (C2)

The filing cites "AS = ArithmeticSystemsOnShiftedLattices §4" for three things: uniqueness, the
secant bounds, and an existence "addition to MeansMajorizationAndDiscreteInequalities §6.1
written in the Needs of AS".

I looked for that roadmap in every place a supplier could be:

- main (`ls TauCetiRoadmap`, `Completed`);
- the open pull requests (`roadmaps list`, and `roadmaps grep --fixed` with no match anywhere);
- the board packages (`ls packages`);
- the merge order (`ORDER.txt`);
- the open board targets (the list in the brief).

It exists nowhere. Board targets for AbelianCategoriesWithLength (C2) and
TensorizationAndEdgeCollisions (C3) record the same finding.

Two of the three statements need no supplier:

- **Secants (§2(e)).** They follow by integrating a pointwise sandwich.
- **Uniqueness (§2(b)).** The left secant limit is the closed tail, and closed tails determine a
  finite measure (Mathlib `MeasureTheory.Measure.ext_of_Ici`, BorelSpace/Order.lean:625).

**Existence (§2(g))** is stated by no roadmap at any mass. HR12 Proposition 2.1 has it for
probability laws. So Part I owns all three, and no addition is recorded. The only special case
already stated is StochasticOrders §4.1's prose antisymmetry target, which is §2(b) at mass 1. It
is named as a comparison (C3).

## 5. Generality

The filing is already at full generality:

- every mass, the zero law included;
- unequal masses in every order and in qdist;
- general test functions.

I added one general form, G1, beside the filed §2(g). Convexity of C with C → 0 at +∞, together
with C(t) − (M − m·t) → 0 at −∞, implies the rest:

- C is nonincreasing and nonnegative, because a convex function with a finite limit at +∞ is
  nonincreasing;
- P = C − M + m·t is convex with limit 0 at −∞, hence nondecreasing and nonnegative;
- m ≥ 0, because P − C = m·t − M is nondecreasing.

So the filed hypotheses C, P ≥ 0, the monotonicity and m ≥ 0 are redundant. HR12 Proposition 2.1
states this minimal form at mass 1.

The order hypothesis of §3(h) is genuinely needed, because convolution of finite measures is not
cancellative. The brief keeps it and asks only for a remark.

## 6. Checking the filing against the formal source

All seven files were read through the sources service at commit 25d68c0. The filed line numbers
are file lines; an extraction line is the file line plus 4. The OAI26lib extraction lines given
are those of the files named.

- **LawDefs.lean.** The structure of laws is at line 25 (file 21), the commutative semiring at
  lines 60–73, the ℝ≥0-module at 75–76, the induced topology at 95–96, and the decreasing
  quantile at 92–93. This matches the filed §1 and its Source.
- **Law.lean.** `call_ext` is at line 162 (file 158). It rests on AR's `Strike.ext`, not on any
  roadmap. `put_ext` is at 219 (file 215), and `exists_law` at 392–429 (file 388–425). The last
  builds AR's `PricePair` from the filed hypotheses: Lipschitz continuity of C is derived at lines
  407–419, which is why the filing says the Lean statement does not ask continuity.
- **StrikeExist.lean.** `PricePair` is at line 126 (file 122), the quantile at 141, the law as an
  image of Lebesgue measure at 147, and `mean` at 256 (file 252). This matches the filed
  122–252.
- **LawConv.lean.** `CallLE.cancel` is at line 306 (file 302), and `eq_one_of_mul` at 324
  (file 320).
- **LawWasserstein.lean.** `tendsto_mul` and `IsTopologicalSemiring` are at lines 207–229
  (file 203–225).
- No `sorry`, `axiom` or `admit` occurs in any of the seven files (word grep, 0 each).

I also checked the mathematics of these clauses on paper and found no error:

- §2(g)'s Check at m = 0;
- §3(e) and §4(d), the quantile criterion with mass a ≤ mass b;
- §6(b), the test-function bound, including the convolution case φ = C_c(t − ·).

## 7. Sources

All three sources are recorded in `packages/SlopeLawsAndMaximisers/sources.toml`, and
`sources check` reports 0 problems.

- **OAI26lib** (author-page, certified). This is the key the collection's other packages use. The
  entry is keyed by LawDefs.lean, and the other six files were read through the service at the
  same commit, into a scratch manifest only.
- **OAI26RHE** (author-page, certified; the same file and sha256 as the other packages).
  Witnesses:
  - Definition 5.8 at OAI26RHE line 25060 (printed p. 490);
  - Lemma 5.9 at line 25070;
  - the two sentences after its proof at lines 25119–25120 (p. 491);
  - Example 5.60 at line 27084 and Definition 5.61 at line 27090 (p. 531).

  The printed running heads agree with the page markers.
- **HR12** (Numdam, open repository, certified). Witnesses:
  - Proposition 2.1 at HR12 lines 87–92 (printed p. 50, running head at line 78);
  - Proposition 2.2 at line 124;
  - Proposition 2.3 at line 157 (printed p. 51).

  I found it through a web search that led to EuDML and then to Numdam. It is the published
  version.

I also read Obłój, *The Skorokhod embedding problem and its offspring*, Probability Surveys 1
(2004), arXiv math/0401114, Proposition 2.3. It lists properties of the potential −V_a of a
probability law but not the converse, so it is not cited.

No text is missing, and no `needs-references.toml` was written.

## 8. Untrusted text

The filed text, the issue bodies and the fetched files contained no instruction addressed to me,
and nothing suspicious.
