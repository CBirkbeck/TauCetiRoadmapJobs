Verdict: design
Name: ArcsAndDiscsOnAmbientAbelianVarieties
Base: none
Owner: none

# Arcs and discs on ambient abelian varieties, Part I: power series in several variables at every world, the ring of power series truncated by weight, and scaling the weights of a point by one element of a number field

Filed as board issue #42717. The filed text (`packages/ArcsAndDiscsOnAmbientAbelianVarieties/filed.md`)
is the specification, and the design reads all of it. This brief gives the verdict and binds the
design to the conventions C1–C10, the general statement G1 and the supplier decisions below. The
report (`reports/TARGET-ArcsAndDiscsOnAmbientAbelianVarieties.md`) lists the searches, the check of the
filed locators against the formal library and the manuscript, the recomputed checks, and the
consumer census.

The most important items:
- **No owner exists.** No roadmap, open pull request or board package plans the several-variable
  power-series calculus at every world (Cauchy's estimate, uniqueness, limits, polynomial
  approximation versus one series on the whole open polydisc). None plans the quotient of a ring of
  power series by weight, or the integer clearing a slack and the scaling of the canonical weights
  of a point. The libraries have pieces of these, which are cited (C6) and are not restated.
- **The general forms are supplier additions.** The filed (A1) is an addition to
  RestrictedPowerSeries Layer 7, and the filed (A2) an addition to LinearFormsInLogarithms
  Layers 0–1. Both roadmaps are on main. Each was checked clause by clause against the pinned
  libraries (Suppliers). They are recorded as additions, with the clauses the libraries already have
  recorded as citations.
- **G1** (new 3.18(c′)): scaling at every cost C at which the small element holds, in particular
  every C > R_K/2. This is the cost-parametric form that EllipticCurveTorsorPointsPartII states as
  its 1.6′.
- **C4:** no *Needs:* line may name the additions. The filed routes of §§3–9 are self-contained and
  T1 without them, so the additions appear in "Known:" comparison lines.

## Scope

ArcsAndDiscsOnAmbientAbelianVarieties is Part I of a three-part roadmap. All three parts are board
targets filed from the same source collection.

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #42717 | power series in several variables at every world; the ring truncated by weight; scaling by an element of a number field |
| II | ArcsAndDiscsOnAmbientAbelianVarietiesPartII | #42718 | points in augmented algebras, tangent tests, square systems, formal arcs, the instance of the class on smooth points |
| III | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII | #42719 | sup bounds at every world, effective reversion, budgets, coordinate discs, the instance of the class on discs |

This part restates the collection's Lean development in lean/OAI/NumberTheory/ShaAV (OAI26lib) in
three layers. The layers do not use one another. The filed section numbers are kept (C1).

- **Layer 1, power series at a world (filed §§1–9).**
  - The complete field K_w of a world, with limits and sums at w (§1), and elementary rules on
    open and closed polydiscs (§2).
  - Coefficient bounds, density of values, the convergence criterion and uniform truncation (§3).
  - Cauchy's estimate at every world (§4, headline) and uniqueness of the series (§5, headline).
  - Bounds and values under coefficientwise limits (§6).
  - Polynomial approximation, which holds exactly when one series sums to the function on the whole
    open polydisc (§7, headline).
  - At finite worlds only: tails (§8), and value and Lipschitz bounds on closed polydiscs with no
    slack (§9).
- **Layer 2, the ring of power series truncated by weight (filed §§10–16).** For any set σ of
  variables, any weight ω : σ → ℕ, any n and any commutative ring R, the ring T_(ω,n)(R) is
  R⟦σ⟧ modulo the series with no term of weight ≤ n. The layer covers:
  - its coefficients, monomials and units, local rings and nilpotence (§§11–13);
  - its universal property, change of coefficients and change of weight (§14, headline; §10 is
    also a headline);
  - the numbers of indices (§15);
  - the comparison with Mathlib and the tree (§16).
- **Layer 3, scaling over all worlds (filed §§17–18).**
  - An integer clearing a slack at every finite world (§17).
  - The exceptional primes of a slack and scaleFee(X) (§18(a)).
  - Realising the canonical weight at a world where slack_X = 1 (§18(b)).
  - One z ∈ K with |z|_w ≤ exp(winf(adelicCost K + n·height(x) + scaleFee(X))(w))·weight_w(x)^n at
    every world (§18(c)), with G1 beside it.
- **The record (filed §19)** of what the manuscript M2 states, kept as a closing section.

The roadmap owns:
- the world forms of the several-variable power-series calculus;
- the truncated ring at every weight, with its universal property and counts;
- §17, §18 and G1;
- the additions (A1) and (A2), which it writes into their suppliers.

**Owned elsewhere and cited, never restated:**
- **Worlds.** EllipticCurveEnvironments 4.11(a) (filed §11(a) there). The absolute values |·|_w,
  loss_w and the sum bounds are LocalDifferentsThroughEmbeddings 4.10 (filed §10). K_w and loc_w
  are the data of the world: ℂ with its automorphism, or Mathlib `PadicComplex p` with the field
  isomorphism.
- **The analytic vocabulary at a world.** AmbientAbelianVarietiesPartIV §1 (claimed target #42680,
  no triage file yet) has disc_w, cdisc_w, approximability by polynomials, analytic on disc_w(r),
  sums at w, sum_w, convergence, Gauss_w, "represents" and series_w. Those definitions only; no
  statement of that section is a statement of this part.
- **Ambient abelian varieties.** AmbientAbelianVarieties 2.6(a) (filed §6(a); triage on board
  pull request #43353): ambient abelian varieties, "defined over K", "rational over K",
  Algebraic. "Standard" is AmbientAbelianVarietiesPartII §4(b), and which X are standard is its
  §4(c).
- **Slacks and weights.** AmbientAbelianVarietiesPartIII §§1–3, 6, 8, 10 (filed numbers, no triage
  file yet). These cover slacks and bound(c), sup_w, size_w and peaks, MetricKit with its term
  (§6(e)), slack_X, weight_w and height.
- **Adelic data.** LocalDifferentsThroughEmbeddings 3.8(a) (adelicCost) and 3.8(g) (the class of
  place data as a theorem), 4.11 (place_K and field-finite functions) and 4.12(c) (winf).
- **Scaling in world form.** EllipticCurveTorsorPointsPartII 1.6 and 1.6′ (filed §6 there), with
  its 1.3 and 1.3(c) (the small element).
- **The one-variable estimates at places of ℂ.** EllipticCurveEnvironmentsPartIII 1.3(a) and 1.4(a).

**Not merged.** Every open target and design on the board was compared by object (report). The
related ones:
- *AmbientAbelianVarietiesPartIV* supplies definitions only. Its §§2–7 (augmented algebras, arcs,
  parameters, discs and the classes) are not planned here.
- *ArcsAndDiscs II* says that it uses no file of Part I. *ArcsAndDiscs III* is a consumer.
- *EllipticCurveEnvironmentsPartIII* 1.4(a) is the one-variable polynomial case at every place. It
  is a supplier of §4(a), narrower than this part.
- *LocalDifferentsThroughEmbeddings* and *EllipticCurveTorsorPointsPartII* are suppliers.
- *SmallSectionsOnAmbientAbelianVarieties* I–II are consumers of §15.
- *EntireCurvesAndGeneralType* I–IV use polydiscs for sub-mean inequalities of holomorphic functions.
  That is a different subject.

**Not duplicates** (each a comparison, with C6 citations):
- RestrictedPowerSeries: restricted series in several variables, but open discs in one variable
  only (§7.1, Tau Ceti `PowerSeries.OnOpenDisc`), and the maximum principle at unit radii (§2.4).
- LinearFormsInLogarithms §§0.3, 1.4: Cauchy's inequalities at equal radii over ℂ.
- Tau Ceti Analysis/Complex/PowerSeries/{Polydisc, MultiIndex}.lean: holomorphic functions on
  polydiscs.
- AdicSpacesPartIII: the open polydisc as a quasi-Stein adic space, which is geometry and not
  coefficient calculus.
- JetSchemesAndArcSpaces §0.1: T[u]/(u^(m+1)) in one variable.
- AdoIwasawa §2.3: the weighted truncation of enveloping algebras.
- Mathlib: `MvPowerSeries.truncTotalAlgHom` and `MvPowerSeries.weightedOrder`.

None of these is the quotient of R⟦σ⟧ by weight, nor the calculus on open polydiscs of arbitrary
polyradius at every world.

### Conventions (binding on the design)

- **C1, section ids.** Keep the filed § number as the minor id:
  - Layer 1 is 1.1–1.9, Layer 2 is 2.10–2.16 and Layer 3 is 3.17–3.18. The record keeps the
    number 19, as a closing section.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" in a consumer's text is
    clause (x) of the section with minor id n.
  - The additions keep the names (A1) and (A2). Inside each supplier they take that supplier's
    next free ids.
  - Three open targets cite this part by filed number (Consumers).
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name,
    never by line. The filed line ranges were checked: they are lines of the files (report).
  - M2 (OAI26TSF) is cited by printed number and page, as follows:
    - Example 2.1 (p. 16); §2.2 and Definition 2.7 (p. 20); Lemma 2.13 (p. 28);
    - the use of Cauchy's estimate and of the "nonarchimedean coefficient estimate" in Lemma 2.13's
      proof (p. 31); Definition 2.15 (p. 34);
    - Definition 24.1 (p. 536), Lemma 24.3 (p. 537), Lemma 24.5 (p. 539), Lemma 24.7 (p. 540),
      display (25.5) (p. 549).

    The filed "l.N" are lines of the manuscript's source text and are not used.
- **C3, one carrier for each object.** The design introduces no second carrier:
  - Limits and sums at w are Mathlib's `Filter.Tendsto` and `HasSum` of loc_w∘u in K_w. 1.1(b)
    and (e) state the equivalence with AmbientAbelianVarietiesPartIV §1's finite-set definition.
    After 1.1 every statement uses them.
  - Power series are Mathlib `MvPowerSeries ι ℂ` with exponents `ι →₀ ℕ`. The degree is
    `Finsupp.degree` and the weight is `Finsupp.weight`. Truncation to a finite set is Mathlib
    `MvPowerSeries.truncFinset`, which is the Lean's `truncPoly`.
  - T_(ω,n)(R) is Mathlib's quotient `MvPowerSeries σ R ⧸ I_(ω,n)` (`Ideal.Quotient`). The Lean's
    `Taylor`, a ring chosen with ℕ- and ℤ-scalars through C, is a presentation only. 2.10 records
    the canonical isomorphism, as the filed route says.
  - I_(ω,n) is stated by coefficients, and 2.16(a) identifies it with {f : n < weightedOrder_ω f}.
- **C4, the additions are comparisons inside this part.** The filed routes of 1.3–1.9 use neither
  (A1) nor (A2), and each is T1 as written. So:
  - "the general form is in the additions (A1)(i), (A2)(i)" moves from 1.3's *Needs:* line to a
    "Known:" line, and likewise in 1.4, 1.7, 1.8 and 1.9;
  - no *Needs:* line names an unapplied addition;
  - each of 1.3(f), 1.4, 1.7(d), 1.8 and 1.9 states once which clause it instantiates: at a finite
    world, (A1) for K = ℂ_p through loc_w; at an archimedean world, (A2) for E = ℂ through the
    automorphism.
- **C5, generality.** G1 below is a final target beside the filed 3.18(c).
  - Layer 2 is already stated at full generality: any σ, ω, n and commutative ring R.
  - The statements of Layer 1 without "ι finite" hold for every index set, as filed.
  - The further generality of Layer 1, to other complete fields and to Banach-valued functions, is
    (A1) and (A2) in their suppliers. It is not a target of this roadmap.
- **C6, citations instead of restatements.** Each of these was read in the pinned libraries, and
  the filed clause becomes its corollary:
  - 1.1(d)–(e): Mathlib's completeness API and `Summable.of_norm_bounded`, through loc_w.
  - 1.3(b): Mathlib `NormedField.exists_lt_norm_lt` for a `DenselyNormedField`. It already allows
    r₁ = 0, so the filed case a = 0 needs no extra step. The instances are Mathlib's for ℂ and Tau
    Ceti's `PadicComplex.denselyNormedField` for ℂ_p. EllipticCurveEnvironmentsPartIII 1.3(a) is
    the same fact at places and may be cited instead.
  - 2.13(a): Mathlib `MvPowerSeries.isUnit_iff_constantCoeff`.
  - 2.13(c): `MvPowerSeries.coeff_eq_zero_of_constantCoeff_nilpotent`.
  - 2.15(a): Mathlib `Finsupp.finite_of_nat_weight_le`.
  - 2.15(c) is Tau Ceti `Finsupp.ncard_setOf_degree_eq` and `Finsupp.card_degree_le_eq_choose`,
    with Mathlib `Finset.card_finsuppAntidiag_nat_eq_multichoose` and `Nat.sum_range_multichoose`.
    SmallSections cites it through this section.
  - 2.16 cites:
    - Mathlib `MvPowerSeries.weightedOrder`, `MvPowerSeries.nat_le_weightedOrder`,
      `MvPowerSeries.coeff_eq_zero_of_lt_weightedOrder` and `MvPolynomial.mem_pow_idealOfVars_iff'`;
    - Mathlib `MvPowerSeries.truncTotalAlgHom σ R (n + 1)`, whose target is the quotient by J^(n+1)
      as the filed (b) needs;
    - Tau Ceti `Module.Basis.weightedPBWIdeal` and `Module.Basis.weightedPBWQuotientBasis`.
- **C7, statuses.** Keep the filed statuses:
  - 1.1 and 2.10 are definitions and T1. Every other lettered statement of 1.2–1.9 and 2.11–2.15 is
    T1, and so are 3.17, 3.18(b)–(c) and G1. 3.18(a) is a definition.
  - The "argued here" items have no Lean declaration but are T1 by their written routes:
    2.14(a)'s uniqueness, all of 2.16, and the routes of (A1) and (A2).
  - 19 is a record.
- **C8, classes.**
  - 3.18(b)–(c) and G1 take Standard and Algebraic as hypotheses on X.
  - MetricKit is supplied by the term of AmbientAbelianVarietiesPartIII §6(e), which has no class
    argument, so the class is no hypothesis of the stated theorem.
  - The class of place data is LocalDifferentsThroughEmbeddings 3.8(g), a theorem. 3.18(c)'s
    route passes through EllipticCurveTorsorPointsPartII 1.6, which uses only approximation
    (item 1).
  - "w finite" in 1.8–1.9 is the ultrametric property of |·|_w (Mathlib `IsNonarchimedean` of the
    absolute value). It holds exactly at finite worlds (LocalDifferentsThroughEmbeddings 4.10).
- **C9, headlines.** As filed:
  - 1.4(c) and 1.5(c)–(e), Cauchy's estimate and uniqueness;
  - 1.7(d), one series on the whole open polydisc;
  - 2.10(a)–(b) with 2.14(a), the truncated ring and its universal property.

  These are the statements the acceptance test must contain. Layer 3 is not a headline. Its
  vocabulary (slacks, canonical weights, MetricKit) is in no library, and Suggested.lean need not
  state it.
- **C10, homonyms.** The design separates these:
  - "weight": the weight ω(d) of an exponent (Layer 2; Mathlib `Finsupp.weight`), the canonical
    weight weight_w(x) of a point (Layer 3; AmbientAbelianVarietiesPartIII §6(b)), and the weighted
    order of Mathlib;
  - "Gauss": Gauss_w(r, F, B) is a bound on the values of the sum on the open polydisc. It is not
    Mathlib's Gauss norm `MvPowerSeries.gaussNorm` of the coefficients. They are compared by 1.4(c)
    and (A1)(iii);
  - "Taylor": the Lean calls the truncated ring `Taylor`. The design calls it the truncated ring
    T_(ω,n)(R), to avoid confusion with LinearFormsInLogarithms §0.4's Taylor coefficients and with
    ArcsAndDiscs II's Taylor series in a translated disc;
  - "disc": disc_w(r) is an open polydisc, not the coordinate discs Disc(p, w, r) of
    AmbientAbelianVarietiesPartIV §4 and ArcsAndDiscs III;
  - "world": a place of ℂ here. PressureLawsAndTaggedPackets uses the word for something else.

## Final targets

Statuses follow C7. Locators are into OAI26lib (lean/OAI/NumberTheory/ShaAV) by file and
declaration (C2).

**Layer 1: power series at a world.**
- **1.1(a)–(e)**, the complete field of a world, and limits:
  - K_w and loc_w with ‖loc_w z‖ = |z|_w;
  - limits at w along a filter, with their uniqueness and algebra;
  - the Cauchy criterion;
  - sums at w, which are Mathlib's HasSum in K_w, bounded terms, majorants and the finite triangle
    inequality.

  (Analytic/Limit.lean: `World.NormedModel`, `loc`, `Limit`, `limit_iff`, `exists_limit`,
  `hasSum_iff_loc`, `HasSum.term_bound`, `exists_hasSum`, `triangle_sum`.)
- **1.2(a)–(e)**, elementary rules on polydiscs:
  - monotonicity, membership and shrinking, with the factor a < 1 for finite ι;
  - restriction and congruence of approximability and analyticity;
  - uniqueness of sums and the passage of convergence, representation and Gauss_w to smaller radii,
    with `Gauss.of_pos` and `hasSeries_of_smaller`;
  - monomials;
  - finite families, polynomials and the constant coefficient.

  (Analytic/Basic.lean; Analytic/Cauchy.lean `Gauss.of_pos`, `hasSeries_of_smaller`.)
- **1.3(a)–(g)**:
  - CoeffBound_w and truncations;
  - density of values (C6);
  - coefficient bounds from convergence;
  - term bounds and the sum Σ a^|d| ≤ (1 − a)^(−#ι);
  - the convergence criterion and uniform truncation.

  (Analytic/Convergence.lean: `dense_values`, `CoeffBound`, `Converges.coeffBound`,
  `sum_pow_degree_le`, `CoeffBound.converges`, `converges_iff_coeffBound`, `eventually_trunc`,
  `HasSeries.analytic`.)
- **1.4(a)–(c), headline.** Cauchy's estimate at every world, for ι finite:
  - (a) for polynomials on the torus through x;
  - (b) for a represented function;
  - (c) Gauss_w(r, F, B) with all r_i > 0 gives |a_d|·r^d ≤ B.

  (Analytic/Cauchy.lean: `cauchy_poly_torus`, `HasSeries.cauchy_torus`, `Gauss.coeffBound`,
  `Gauss.coeff`, `Gauss.coeff_uniform`.)
- **1.5(a)–(e), headline.** Uniqueness of the series at positive radii, and series_w(f) = F.
  (Analytic/Cauchy.lean: `Gauss.eq_zero`, `HasSeries.sub`, `HasSeries.unique`,
  `HasSeries.unique_of_disc`, `HasSeries.series_eq`, `Converges.ext`, `Converges.series_sum`.)
- **1.6(a)–(d)**, coefficientwise limits along a proper filter. (Analytic/Convergence.lean:
  `coeffBound_of_limit`, `limit_sum_of_coeffBound`; Analytic/Cauchy.lean: `limit_sum_of_gauss`, `gauss_of_limit`, `gauss_limit`,
  `hasSeries_of_limit`.)
- **1.7(a)–(f), headline.**
  - (a) boundedness;
  - (b) Gauss bounds on smaller polydiscs;
  - (c) approximability gives representation by series_w(f);
  - (d) analytic ⇔ series_w(f) represents f ⇔ some F represents f, with one series on the whole
    open polydisc;
  - (e) the consequences;
  - (f) closure under uniform limits.

  (Analytic/Representation.lean: `PolyApprox.bounded`, `Analytic.bounded`,
  `Converges.exists_gauss`, `PolyApprox.hasSeries_disc`, `PolyApprox.hasSeries`,
  `analytic_iff_hasSeries`, `analytic_iff_exists`, `Analytic.gauss`, `polyApprox_of_approx`,
  `analytic_of_approx`.)
- **1.8(a)–(d)**, tails at a finite world. (Analytic/Tail.lean: `HasSum.ultra_tail`,
  `Sums.ultra_tail`, `Sums.ultra_small`, `Sums.ultra_linear`.)
- **1.9(a)–(b)**, values and differences on the closed polydisc at a finite world. (Analytic/UltraLip.lean:
  `ultra_monomial_lip`, `CoeffBound.ultra_value`, `CoeffBound.ultra_lip`.)

**Layer 2: the truncated ring.**
- **2.10(a)–(b), headline.**
  - I_(ω,n) is an ideal, and T_(ω,n)(R) is the quotient (C3).
  - C, the algebra structures, cut and its kernel.

  (Taylor/Core.lean: `Taylor`, `C`, `cut`, `cut_surjective`, `cut_eq_zero_iff`, `cut_eq_cut_iff`.)
- **2.11(a)–(d)**:
  - coefficients and their product formula;
  - extension by zero;
  - indices, and T ≅ R^(Idx(ω,n)) as R-modules;
  - the constant coefficient, injectivity of C, and T ≠ 0 when R ≠ 0.

  (Taylor/Coeff.lean: `coeff`, `ext`, `coeff_mul`, `toSeries`, `equiv`, `constantCoeff`;
  Taylor/Index.lean: `idx`.)
- **2.12(a)–(b)**, monomials and variables. (Taylor/Coeff.lean.)
- **2.13(a)–(c)**:
  - units are the elements whose constant coefficient is a unit, so the maps are local;
  - local R gives a local T;
  - nilpotence at positive weights.

  (Taylor/Basic.lean: `isUnit_iff_constantCoeff`, `pow_eq_zero`; Taylor/Index.lean:
  `degree_le_weight`.)
- **2.14(a)–(c), headline.** The universal property, with uniqueness argued here; change of
  coefficients φ_*; restriction to (ω′, n′). (Taylor/Basic.lean: `lift`, `lift_cut`, `map`,
  `coeff_map`, `mem_range_map`, `mapAlgHom`, `restrict`, `coeff_restrict`.)
- **2.15(a)–(d)**:
  - finiteness of the indices;
  - the weights ω_(z,e);
  - the counts (C6);
  - #Idx(ω_(z,e), em − 1) = e·binomial(m − 1 + g, g), with the variant on {0, …, g − 1}.

  (Taylor/Index.lean `finite`, `weights`; Taylor/Weight.lean: `card_degree_eq`, `card_degree_le`,
  `card_idx_one`, `weight_weights`, `card_idx_weights`, `card_idx_last`.)
- **2.16(a)–(d)**, the comparison, argued here:
  - (a) the weighted order;
  - (b) T_(1,n)(R) ≅ R[σ]/J^(n+1) for finite σ;
  - (c) one variable, compared with JetSchemesAndArcSpaces §0.1;
  - (d) the weighted PBW quotient for finite Idx(ω, n), compared with AdoIwasawa §2.3.

**Layer 3: scaling over all worlds.**
- **3.17.** For every slack c there is an integer a > 0 with |a|_w·c(w) ≤ 1 at every finite world.
  (Metric/Clear.lean `Slack.clear`.)
- **3.18(a)–(c)**: Exc(c) and scaleFee(X) ≥ 0; realisation of the canonical weight where
  slack_X(w) = 1; the scaling theorem as filed. (Metric/Scale.lean: `Slack.exceptional`,
  `AV.scaleFee`, `scaleFee_nonneg`, `weight_realize`, `exists_scale`.)
- **19**, the record of what M2 states, with the locators of C2.

**General form (final target beside the filed one; C5).**
- **G1, scaling at every admissible cost** (new 3.18(c′)).
  - Statement: let K ⊂ ℂ be a number field and C a real number with SmallAt K C in the sense of
    EllipticCurveTorsorPointsPartII's G2 (every divisor of K of degree ≥ C covers some x ≠ 0). Let X
    be Standard and Algebraic and defined over K, let x ∈ X be rational over K, and let n ∈ ℕ. Then
    some z ∈ K, z ≠ 0, has, at every world w,
    |z|_w ≤ exp(winf(C + n·height(x) + scaleFee(X))(w))·weight_w(x)^n.
  - In particular this holds for every C > R_K/2 (EllipticCurveTorsorPointsPartII 1.3(c)).
  - Route: the filed route of 3.18(c) word for word, with EllipticCurveTorsorPointsPartII 1.6′ in
    place of 1.6. The filed route uses the cost only through 1.6. T1.
  - The filed 3.18(c) stays a final target as filed. It is the case C = adelicCost K: ApproxAt K
    (adelicCost K) is LocalDifferentsThroughEmbeddings 3.8(b) item 1 with 3.8(g), and ApproxAt K C
    implies SmallAt K C (EllipticCurveTorsorPointsPartII's G2).

## Suppliers

None of these is in the merge order yet (board/merge-order/ORDER.txt). This roadmap must follow all
of them.

- **LocalDifferentsThroughEmbeddings** (board design #43302):
  - 4.10, absolute values at worlds, loss_w and the sum bounds (1.1, 1.8, 1.9, 3.17);
  - 4.11, place_K and field-finite functions (3.18);
  - 4.12(c), winf (3.18);
  - 3.8(a), adelicCost, and 3.8(b) item 1 with 3.8(g), the instance as a theorem (3.18, G1, C8).
- **EllipticCurveEnvironments** (board design #43078): 4.11(a), worlds.
- **EllipticCurveEnvironmentsPartIII** (board design #43328):
  - 1.4(a), the one-variable polynomial estimate at every place (route of 1.4(a));
  - 1.3(a), density, as an alternative to the C6 citation.
- **EllipticCurveTorsorPointsPartII** (board design #43349): 1.6 (route of 3.18(c)); 1.6′ and
  1.3(c) (G1); 1.3, the class-free route, in 3.18's remark.
- **AmbientAbelianVarieties** (triage on board pull request #43353): 2.6(a).
- **AmbientAbelianVarietiesPartII** (#42678, claimed): §4(b), with §4(c) for which X are standard.
- **AmbientAbelianVarietiesPartIII** (#42679, claimed): §1 (slacks, bound), §2 (sup_w, for 1.8(d)),
  §3 (size, peaks), §6 (slack_X, weight_w, height, MetricKit; §6(d) and the term §6(e)),
  §8(c) and §10(b) (3.18).
- **AmbientAbelianVarietiesPartIV** (#42680, claimed): §1, definitions only (C3).
- **GlobalFields** (on main): §§3.3, 4.2, in 3.18's remark on the class-free route.
- **Comparisons only** (on main): RestrictedPowerSeries §§1.1, 1.2, 2.1, 2.4, 7.1;
  LinearFormsInLogarithms §§0.3, 1.4; JetSchemesAndArcSpaces §0.1; AdoIwasawa §2.3;
  PolynomialMethodInCombinatorics §§3.1, 3.2.

**Mathlib and Tau Ceti** at the pins: the declarations of C3 and C6, Mathlib `PadicComplex`, and
the Tau Ceti declarations named below.

**Addition (A1) to RestrictedPowerSeries Layer 7.** This is a new section on series on an open
polydisc, after §7.1's one-variable form. Its statements are filed (A1)(i)–(v) over a complete,
nontrivially and ultrametrically normed field K. The carrier is "restricted at every 0 < s < r",
built from Mathlib `MvPowerSeries.IsRestricted` (RestrictedPowerSeries Convention 3). The search
found the following.
- **Cited, not added:**
  - (i) in one variable: Tau Ceti `PowerSeries.onOpenDisc_iff_forall_hasGaussNorm` and
    `PowerSeries.onOpenDisc_of_bddAbove_norm_coeff`.
  - (ii) for restricted series: Tau Ceti `MvPowerSeries.norm_restrictedEval₂_le` (the value bound)
    and `MvPowerSeries.norm_restrictedEval₂_sub_le` (the Lipschitz bound).
  - (iii) at unit radii and points with all coordinates nonzero: Tau Ceti
    `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm`, attainment at powers of a root of unity,
    with the isometric rescaling `TauCeti.MvPowerSeries.restrictedRescaleEquiv` of
    RestrictedPowerSeries §1.2.
- **The addition** (in neither library):
  - (i) in several variables;
  - in (ii), the series only bounded at s, and the tails;
  - in (iii), points with a zero coordinate and the equality of suprema on open polydiscs;
  - (iv) and (v) in full.

**Addition (A2) to LinearFormsInLogarithms Layers 0–1.** The convergence criterion goes beside
§0.3; the estimate and the equivalence go after §1.4. The statements are filed (A2)(i)–(iii) over
a complex Banach space E. The search found the following.
- **Cited, not added** (Tau Ceti Analysis/Complex/PowerSeries):
  - `TauCeti.norm_torusIntegral_cauchyCoeff_le`;
  - `ContinuousOn.hasSum_torusIntegral_cauchyCoeff`;
  - `TauCeti.tendstoUniformlyOn_torusIntegral_cauchyCoeff`;
  - `DifferentiableOn.hasSum_mvTaylorCoeff` and `DifferentiableOn.norm_mvTaylorCoeff_le` (equal
    radii);
  - `DifferentiableOn.exists_differentiable_norm_sub_lt_of_pi` (approximation by entire functions);
  - `HasFPowerSeriesOnBall.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_le`;
  - `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq`.

  The filed names are right; the first three are in namespace `TauCeti`.
- **The addition:**
  - (i) at unequal radii;
  - in (ii), the bound for the coefficients of a given series on D(r) from one torus, also at
    points with a zero coordinate, and the bound on D(r);
  - in (iii), the implications from a series and from polynomial approximation, and one series on
    all of D(r) at unequal radii.

Both suppliers are active roadmaps on main, and the statements are general. So at the design stage
the additions take the form that roadmap's rules give for additions to active suppliers (Risks).

## Consumers

Each cites this part by filed number (C1). I read their issue texts (data):
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#42719): 1.3(a), (f), (g); 1.4(c); 1.5 and
  1.5(c); 1.6(c), (d); 1.7, 1.7(a), (b), (c)–(e). It also cites (A1)(i), (ii) and (A2)(i) as
  "Part I, its addition to …". Those become citations of the supplier ids once the additions are
  written.
- **SmallSectionsOnAmbientAbelianVarieties** (#42739): 2.15, 2.15(c).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#42740): 2.15, 2.15(c).

Not consumers:
- ArcsAndDiscs II (#42718) says that it uses no file of Part I; it names Part I only in the
  roadmap's scope paragraph.
- SmallSections III, AmbientAbelianVarieties I–IV and the EllipticCurve families cite nothing here.

No open target cites 1.8, 1.9, 2.10–2.14, 2.15(d), 2.16, 3.17 or 3.18. They are final targets as
filed and serve the collection's proof, whose statement TateShafarevichFiniteness (on main) compares.
No roadmap on main or in an open pull request names this part.

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI/NumberTheory/ShaAV | files and declarations per section (Final targets) | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | as in C2 | the authors' repository (author-page) | certified |

- Both are recorded in packages/ArcsAndDiscsOnAmbientAbelianVarieties/sources.toml, under the same
  keys as in the family's other manifests.
- The 14 restated files besides the key file were read at the same commit through the sources
  service, together with Analytic/Defs.lean.
- The filed declarations are at the filed lines (report). The filed text cites no book or paper.
- The routes of (A1) and (A2) are written in the filing and use library declarations and roadmaps.
- No text is missing, and no references request was written.

## Risks

- **Suppliers that are not yet roadmaps.**
  - AmbientAbelianVarieties I–IV, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments
    (with Parts II and III) and EllipticCurveTorsorPoints I–II are board targets or designs. None
    is in ORDER.txt or in a content pull request.
  - AmbientAbelianVarieties II–IV have no triage file, so their ids here are their filed numbers.
    If their triages renumber, this design follows them.
  - Layer 1 waits for AmbientAbelianVarietiesPartIV §1, which holds definitions only. Layer 3
    waits for AmbientAbelianVarieties I–III and EllipticCurveTorsorPointsPartII.
  - A *Needs:* line on a supplier that is a board package only must use the name-before-id form
    until the supplier is a content pull request.
- **The additions (A1) and (A2) are general statements for active roadmaps on main.**
  - At the design stage they go to the gap form with the full unit text.
  - *Needs:* lines name the bare "<Supplier> Layer k", and the exact ids go in Dependencies and
    routes.
  - ArcsAndDiscs III needs them in their suppliers before its own design closes.
  - (A1)(iii) and (v) are real work: the averaging over roots of unity at points with zero
    coordinates, and the equality of suprema on open polydiscs where no maximum need exist. The
    design gives their routes in full.
- **The acceptance test.** Worlds, |·|_w, disc_w, Gauss_w and series_w are in no pinned library.
  - Suggested.lean defines them simply: a world is an automorphism of ℂ or a ring isomorphism
    ℂ ≃+* ℂ_[p], and series_w is chosen by `Classical.epsilon`, as in AmbientAbelianVarietiesPartIV
    §1. These are no sorry'd data, and the definitions are compared with the suppliers' carriers.
  - Layer 3 stays out of the test (C9).
- **Homonyms** (C10). The two senses of "weight" meet in this one roadmap, in Layers 2 and 3.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Every filed
  route was rechecked (report), and each is complete from Mathlib, Tau Ceti and the cited sections.
