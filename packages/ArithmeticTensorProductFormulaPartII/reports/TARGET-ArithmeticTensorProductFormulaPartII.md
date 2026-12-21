# Triage report: TARGET-ArithmeticTensorProductFormulaPartII

**Verdict: part-ii.** The roadmap is ArithmeticTensorProductFormulaPartII, with base ArithmeticTensorProductFormula. The triage is in `packages/ArithmeticTensorProductFormulaPartII/target.md`.

## What was read

- **The filed text.** All of `packages/ArithmeticTensorProductFormulaPartII/filed.md`: §§1–9, the paragraphs "Why it matters", "Known sources" and the licence paragraph.
- **Part I, the base.**
  - Board main has only `design/`, `reports/`, `target.md` and `sources.toml` for `packages/ArithmeticTensorProductFormula`.
  - The package README and Suggested.lean live on the branch `chris-x23/PKG-ArithmeticTensorProductFormula` (commit 63b1ab4). I read there:
    - its section list (1.1–13.1);
    - Conventions;
    - Layer 2 (2.1–2.4);
    - 7.4;
    - Layer 9;
    - 11.1–11.7;
    - "Downstream consumers" and "Scope and ownership".
  - I also read Part I's triage `target.md`, which holds the decisions G1, G2, G6 and G9 that concern Part II, and its review REV-PKG round 2: needs changes, F01 on supplier additions.
- **Supplier READMEs, at the heads of their open pull requests:**
  - ArithmeticTensorPricesPartII (#6991): §§1.1, 6.1, 6.2 and 8.4;
  - SpectralPointsOfPlacedTensors (#6836): §§8.1 and 8.3, plus its section list;
  - PlanarPricesInPositiveCharacteristic (#7654): §1.4 and Layer 5;
  - PressureLawsAndTaggedPackets (#7656): §1.2 and its scope paragraph.
- **Suppliers on main:**
  - StandardDistributions §3.1 and Layer 11, whose last sections are 3.10 and 11.5;
  - ArithmeticTensorPrices §§8.4 and 9.2;
  - LargeDeviations §6.1;
  - InfinitelyDivisibleLawsAndTriangularArrays Layer 3, which ends at §3.7;
  - CATZeroSpaces Layer 1;
  - ArithmeticInterpolationDeterminants Layer 1;
  - ThetaSeries Layer 1.
- **Consumers.** The issue bodies of the board targets that cite Part II, read with `gh issue view` as data:
  - ArithmeticTensorProductFormula Parts III–X (#40701, #40862, #40863, #40867, #40869, #40870, #40875, #40876);
  - PressureLawsAndTaggedPackets Parts II–XII (#40893, #40895, #40900, #40909, #40971, #40973, #40984, #40990, #40992, #40995, #40999);
  - NoPatchRuleByDiagonalization (#40685).

## Searches

- **`roadmaps grep`** (READMEs of the open heads and of main), for these patterns:
  - "scale mixture"; "variance mixture"; "Rayleigh";
  - "sector price"; "crude price"; "direct.sum law"; "one-row formula"; "hinge integral"; "doubling"; "Busemann";
  - "Gaussian width formula"; "first intrinsic volume.*price"; "pseudometric.*price"; "method of types"; "Hermite interpolation";
  - and the fixed string "ArithmeticTensorProductFormulaPartII".

  Results:
  - No roadmap states sector prices, crude prices, the one-row formula, hinge integrals of ν_t, or a doubling estimate.
  - "Scale mixture" finds:
    - StandardDistributions §11.1 (multivariate t, with a probability as mixing law);
    - KernelsAndSpectralMethods §8.2 (kernels, not measures);
    - IdentifiabilityOfFiniteMixtures (#4769) §5.2 (identifiability of normal variance mixtures with finite mixing measures).

    None of them is a Gaussian scale mixture with an infinite mixing measure, or the Laplace law as a variance mixture.
  - "Busemann" and the CN inequality find ArithmeticTensorPricesPartII §§6.1 and 6.2, for functions monotone under every restriction. The filed §4 is for prices at every nonarchimedean v, as the filing itself says.
  - No roadmap cites ArithmeticTensorProductFormulaPartII yet; its citers are board targets only.
- **Board packages.**
  - Every package folder whose name contains ArithmeticTensor or PressureLaws.
  - Every `plan.json` and `additions.json` that mentions StandardDistributions or InfinitelyDivisibleLaws, to check reserved ids. Only Part I and ConstructiveFieldTheoryPhi4 cite StandardDistributions, at existing ids, and neither plans an addition to it.
  - The packages-under-review index is empty.
- **Pinned libraries.**
  - Tau Ceti: `TauCeti.Probability.laplaceMeasure` exists, and Probability/Distributions/Sums.lean gives the Laplace law as a difference of exponentials. There is no Gaussian variance-mixture form. The only scale mixture is the private `measurable_scaleMixture` of MultivariateT/Basic.lean.
  - Mathlib, at the pin: `Real.tsum_exp_neg_mul_int_sq` (Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123); `MeasureTheory.Measure.ext_of_charFun` (MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259); `riesz_extension`; `RealRMK.rieszMeasure`; `geometric_hahn_banach_compact_closed`; `ProbabilityTheory.stdGaussian`; `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`; `Polynomial.taylor`.

## What was found

1. **Part I fixes most of the boundary.** Part I's package README, "Scope and ownership", assigns to Part II:
   - ν_t and Λ, and their relation to B_0;
   - crude prices and folding;
   - the geometry of the pair distance;
   - sector prices and devices;
   - the one-row formula on a flat, doubling, and widths on a flat.

   It requires Part II to cite Part I 2.3 (prices on any set of sites at any width) and 11.5 (hinge uniqueness). So Part II's filed §3(b) "Prices" is Part I 2.3(c) at the tariff (v, flag off, scale 1), with Part I 2.4(d) as the dictionary with local prices. The filed addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2 is Part I 11.5(6). These became D1 and D3 of the triage.

2. **A second owner of Λ.** PressureLawsAndTaggedPackets (#7656, merge order 61, earlier than this roadmap) defines Λ_E on every finite-dimensional real inner product space in its §1.2. Its definition is the same measure as the filed M_E(ρ_∞). It states:
   - σ-finiteness and isometry invariance;
   - the scaling Λ(tU) = Λ(U)/t;
   - Λ{⟨x, ·⟩ > c} = 1/c for unit x.

   Its scope paragraph says that other roadmaps needing Λ cite §1.2. The filing does not mention this, so the triage makes it binding (D2): §1 cites §1.2 for Λ and keeps only what §1.2 lacks. PressureLawsAndTaggedPacketsPartIV, filed, cites "ArithmeticTensorProductFormulaPartII §1 (Λ on every Euclidean space)" and uses a density of Λ in its §10(c). The density clause in every dimension (G3) serves that use.

3. **Additions.** The filing asks for four additions; the triage disposes of them as follows.
   - **StandardDistributions, two additions:** the Gaussian scale mixture with an s-finite mixing measure, and the Laplace law as a Gaussian variance mixture. StandardDistributions is an active roadmap on main, and Part I's package review F01 insists that such general statements become supplier additions. They stay as filed, as planned additions at the ends of Layers 11 and 3 (proposed §§11.6 and 3.11) (D6).
   - **InfinitelyDivisibleLawsAndTriangularArrays §3.2:** supplied by Part I 11.5(6) (D3).
   - **ArithmeticTensorPricesPartII §6.2:** that roadmap is an open new roadmap, not on main, so it cannot receive an addition. The CN clause for classes becomes an own clause, §4(f) (D4). The filed Parts V and VI already cite it as "Part II §4 (the CN clause in its Needs)".

4. **Renumbered supplier ids.** PlanarPricesInPositiveCharacteristic at #7654 has no §4(a), (b). The filed §4(a)(iii) is §1.4, the filed §4(b) is §5.1, and the filed §4(b)(ii) is §5.2 (D5). Part I's numbering follows its own convention, "§k(x)" meaning clause (x) of Layer k. The full map is in the Scope of `target.md`.

5. **Generality.** The filed statements already quantify over every field, every nonarchimedean absolute value (any absolute value in §3), every set of sites and every width. Three clauses go beyond the filing; the filed forms stay targets.
   - **G1.** §7(a) and (b) at the library's generality: a pseudometric space and a real normed space.
   - **G2.** §9 on every real inner product space, by restricting σ or the air to the span of s and using Part I 1.2(c).
   - **G3.** The density of Λ in dimension n, Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)). It is 1/(π‖x‖⁴) for n = 3, matching filed §2(c).

     I computed it from the mixture: the density of the law of s·g is (2πs²)^(−n/2)·e^(−‖x‖²/(2s²)); substitute s = √(2π)/r and integrate over r with ∫ r^n·e^(−a r²) dr = Γ((n+1)/2)/(2a^((n+1)/2)). Integrating the density over {‖x‖ > s} gives (√(2π)/s)·E‖g‖, the filed §1(d), since E‖g‖ = √2·Γ((n+1)/2)/Γ(n/2).

6. **Filed formulas, checked by hand.**
   - §1(a): the functional equation follows from Jacobi's identity 1 + 2Θ(x) = (1/x)(1 + 2Θ(1/x)).
   - §1(b): ρ_t(x, ∞) + (1/t)·δ_t(x, ∞) = √(2π)/x.
   - §1(e): the scale (t/n)‖x‖ Laplace tail is q^n/2, and the sum is q/(t(1 − q)).
   - §1(f): integrating the half-space masses gives −‖x‖·ln(1 − e^(−a/(t‖x‖))). At t = 1 this agrees with Part I 9.5(f), (g).
   - §2(b): the density t^(−4)·β(‖x‖/t) follows from §1(c) at a = 1/t.
   - §2(c): the half-space mass of the density 1/(π‖x‖⁴) in dimension 3 is 1/a.
   - §2(d): the densities add.
   - §9, route: ∫ κ(ρ) dΛ = ∫_0^1 w(s)/(1 + y) dy = w(s)·ln 2.

7. **No route through the five laws for §9(b).** SpectralPointsOfPlacedTensors §8.3 characterises W by five laws, and PlanarPricesInPositiveCharacteristic §5.2 applies it to price systems with Euclidean distances. Two of the laws, intersecting submodularity and the triangle bound, are not available for prices at a nontrivial absolute value; ArithmeticTensorPricesPartII §1.1 gives only joint convexity. So §9(b) at nontrivial v is not a corollary of that route. The triage asks the design to record this comparison.

## Consolidation (step 0)

No open target or design plans the same theory.
- **ArithmeticTensorProductFormula Parts III–X** are later parts of the same family with disjoint subjects: flats, anchors, the induction, the press, speed, the diagonal step, reduction, modular prices. Parts III, V, VI and X consume this part by section number. Part V's §1 extends the CN clause to classes on sets of any size and cites this part for the clause itself.
- **PressureLawsAndTaggedPacketsPartII and PartIV** consume this part: §§1, 3–7 and 9(a), and §1 respectively. They plan menus, engines, chip agreement, kits and harvests, not prices on sets of sites.
- **No other open target or design comes near:** the dictionaries, NoPatchRuleByDiagonalization and its parts, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencils, BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs and the blocked arithmetic families.
- **Part I** is not an open target or design; it is a package in review. Its own triage records that Part II is not a merge into it, because each part restates a different development of the library.

## Why part-ii

The filing calls itself Part II of ArithmeticTensorProductFormula, and the base's accepted design and package plan exactly this continuation. Part II starts where Part I stops: from Part I's prices on sets of sites, Bose measure and hinge uniqueness, it adds:
- the measures ν_t on every Euclidean space;
- crude prices;
- the geometry of the pair distance at every nonarchimedean v;
- sector prices and devices;
- the one-row formula, doubling, and widths on a flat.

The supply runs one way:
- Part I (518), ArithmeticTensorPricesPartII (517), SpectralPointsOfPlacedTensors (515), PlanarPricesInPositiveCharacteristic (520) and PressureLawsAndTaggedPackets (61) come earlier;
- StandardDistributions, ArithmeticTensorPrices, LargeDeviations, CATZeroSpaces, ArithmeticInterpolationDeterminants, ThetaSeries and InfinitelyDivisibleLawsAndTriangularArrays are on main;
- the consumers are later parts.

PressureLawsAndTaggedPackets Part I's README does not cite this family, so no cycle arises. The roadmap goes after PlanarPricesInPositiveCharacteristic in the merge order.

## Sources

Both sources were fetched through the sources service into `packages/ArithmeticTensorProductFormulaPartII/sources.toml`, under the keys Part I uses for the same files. The manifest was checked: `sources check`, 0 problems.

- **OAI26RHE**, paper.pdf at openai/math commit 25d68c0 (author-page, Apache-2.0; same sha256 as Part I's OAI26RHE). Printed page numbers equal page positions; the running heads are at OAI26RHE line 6435 (p. 127), line 9132 (p. 178) and line 19603 (p. 384).
  - §3.2.1.2: the paragraph on the direct sum rule at line 6478 (p. 127), and the paragraph on the width on a Euclidean flat at line 6620 (p. 130).
  - §3.3.3 at line 8124 (p. 158).
  - §3.4.3 at line 9057, with Definition 3.54 at line 9063 (p. 176).
  - Definitions 3.55 and 3.56 at lines 9086 and 9102 (p. 177).
  - The paragraph on a universal bound on the increment at line 9135, §3.4.4 at line 9165, and Definition 3.57 at line 9169 (p. 178).
  - The paragraph "One row and one tap" at line 9193, and Definition 3.58 at line 9218 (p. 179).
  - Definition 3.59 at line 9246, and the paragraph on a general profile on one row at line 9260 (p. 180).
  - Equation (4.83) at line 19626 (p. 384).

  All agree with the filed section and definition numbers. The filed build/main.tex line numbers are not used.
- **OAI26lib**, lean/OAI/NumberTheory at the same commit (author-page, Apache-2.0).
  - The recorded file is RankCircuits/Bose/Assembly.lean: doubling at OAI26lib line 43, Air.width_limit at line 94, width_formula at line 100. These are file lines 39, 90 and 96, as filed.
  - Read at the same commit without recording a second key:
    - RankCircuits/Momentum/Tails.lean: ν_halfspace at line 57, Λ_halfspace at line 92, integral_hinge_ν at line 161; file lines 53, 88 and 157, as filed;
    - RankCircuits/QPrice/Defs.lean: ColumnBound at lines 17–19, QPrice at lines 22–39, width at lines 50–51, dist at line 56. The flag is entrywise when on and a column sum when off, as filed;
    - RankCircuits/PriceGeometry/Interface.lean: the class Geometry with laws, cat and insert_many at lines 24–35, as filed.

No text was out of reach, and no `needs-references.toml` was written.

## Notes for the design and the maintainers

- **Part I's package is in review.** If its repair of F01 moves 7.4(m) and 11.5(6) to additions of ArithmeticTensorPrices (proposed among §§8.6–8.7) and InfinitelyDivisibleLawsAndTriangularArrays (proposed §3.8), this roadmap cites those ids instead.
- **Staging of the StandardDistributions additions.** Design repairs cannot write the additions files, and at the package stage the section check reports a new id on a *Needs:* line as unresolved. This is a known open staging question for the maintainers.
- **Scope question.** Part I's review raised a scope question for the human reviewers: general analytic headlines beyond the forms of the unrefereed library. G1–G3 here are of that kind, each with a short complete route.

Nothing in the fetched issue bodies, READMEs or library files asked for any action outside the job; nothing suspicious was found.
