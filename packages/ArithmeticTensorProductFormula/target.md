Verdict: design
Name: ArithmeticTensorProductFormula
Base: none
Owner: none

## Scope

This is Part I of a roadmap in ten parts. The parts restate the formal library OAI26lib that stands behind the tensor chapter of the manuscript OAI26RHE. The roadmap's name is the name of that manuscript's Theorem 3.5 (p. 114). Parts III and IX state its Lean form, and Part IX also states the Lean form of Theorem 3.27, the Euclidean product formula (p. 125).

The full filed text is board issue #40657 in TauCetiProject/TauCetiRoadmapJobs. The brief truncates it after §5(b), so the design must read the issue whole. The ten parts are filed as board targets:

| Part | Target |
| --- | --- |
| I (this one) | #40657 |
| II | #40700 |
| III | #40701 |
| IV | #40862 |
| V | #40863 |
| VI | #40867 |
| VII | #40869 |
| VIII | #40870 |
| IX | #40875 |
| X | #40876 |

Part I owns what needs no flat and no arithmetic. It has four layers:

1. **Widths and prices (T1–T2).**
   - The Gaussian width w of finite subsets of a Euclidean space, and its value on the site space Site = ℝ × ℝ² as the hub goes to infinity.
   - Tariffs, and prices at a tariff. The design generalises the sites (G1). The nonarchimedean case is identified with the local prices of ArithmeticTensorPrices §8.4, and the archimedean case is defined here (A3).
2. **Scored prices (T3–T4).** Views, scores and boxes; the scored price; its rules (a)–(l), plus the limit clause (m) of G5.
3. **Volume per row (T5–T8).**
   - Generators, hub prices, the volume per row and the total volume.
   - Laws of prices, tiled generators and good laws.
   - The comparison of generators, the volume rules and fees.
4. **The Bose measure and two wires (T9–T13).**
   - The Bose measures B_q on Site.
   - Features and their prices.
   - Test profiles, taps, masks and reads.
   - An explicit bound on the Bose density near its limit (T12, a complete route).
   - The two-wire estimate (T13).

**Ids.**
- T1–T13 are the filed §§1–13. The README keeps the filed section numbers and the filed letters (a), (b), … and (1), (2), …, because the later parts and three parts of PressureLawsAndTaggedPackets cite them (Consumers).
- A1–A5 are general statements this roadmap owns (G6). Each is placed as a new lettered clause after the filed clauses of the section that first uses it, so no filed letter moves.
- G0–G10 are the decisions below.

**Status words.** The status words are those of the filing:
- T1: the route in the section is complete from Mathlib, the cited roadmaps and earlier sections.
- T2: the statement is exact, and the route names the Lean's main steps in order. The detailed proof is the library's, at the files named.

The README must say, as the filing does, which proofs beneath each T2 section were read.

### Generality and corrections to the filing (binding on the design)

**G0. The family has ten parts, not nine.** The filed Scope says "nine parts". It also places the reduction and the strip theorem in Part VIII, and scenes, modular prices and stars in Part IX. The board's filed parts disagree. Part IX (#40875) holds the diagonal step, the induction, the arithmetic statements without hypothesis, reduction, the strip theorem and systems. Part X (#40876) holds modular comparison, modular prices of site sets and of scenes, the Euclidean base and stars. The README describes the family by Part X's list of the ten subjects, and drops the filed sentence about nine parts.

**G1. Prices on any set of sites at any width function.** The filing defines prices only on a Euclidean space E at the Gaussian width w. The objects themselves need neither, and Part II (#40700 §3(b)) already uses prices on an arbitrary set S of sites at an arbitrary width W. So the design states the objects at that generality:

- **Layouts and laws.** Layouts of a finite set are defined on any set S of sites. A price at a tariff C on S at a width function W (ArithmeticTensorPrices §8.4: W ≥ 0 on nonempty finite sets and 0 on singletons) satisfies the filed laws (1)–(6), with these replacements:
  - in law (5), W(s) + c_C replaces w(s) + c_C;
  - in law (6), W({a, b}) replaces ‖a − b‖.
- **Euclidean prices.** A price on E at C is the case S = E, W = w, and every filed statement is that case.
- **T2(d).** It holds at every (S, W): P is a price at a nonarchimedean C on S at W exactly when P/ln 2 is a local price for |·|^λ at W. Law (6) is then a consequence (ArithmeticTensorPrices §9.2(c)).
- **Part II.** Part II's prices on a set of sites (#40700 §3(b)) are exactly the nonarchimedean case. That is a note for Part II's design: it cites T2 and does not define prices again.
- **Scored prices.** Views, scores, boxes and scored prices (T3) are defined for prices on any (S, W).
- **Rules of T4.**
  - (a)–(f) and (i)–(k) are stated for every (S, W), with W(u) in (f).
  - (g) is stated for maps f, g into S, with the cost W({f(a), g(a)})·ln|X/~_a|.
  - The joint convexity and translation clauses of (h) are stated on E with w, or on a real normed space with W({a, b}) = ‖a − b‖ (the hypothesis of ArithmeticTensorPricesPartII §1.1).
  - (l) is stated for exact prices on E.
  - The design checks, rule by rule, which properties of w each route of the Lean actually uses (for example monotonicity of W, which ArithmeticTensorPrices §9.2(d) derives from the existence of a price). Where a route uses more than the axioms of a width function, the rule carries that property as a hypothesis on W, and the README says so.
- **Features (T10).** Statements (1)–(3) take the same generality. Statement (4) stays on Site.
- **Checks.** This also makes the Checks of T3–T4 non-vacuous within Part I. The entry size λ·ln max_x |T_x| is a price at every nonarchimedean tariff at the width W = 0. The cut prices of ArithmeticTensorPrices §8.4 are prices at the cold tariff at the cut width. Within Part I no price on Site at w is known to exist (Risks).

**G2. Site stays as filed for T5–T13.** The volume per row has its rows at the far hub (J, 0) and its columns in the transverse plane ℝ² scaled by r. The Bose measure is a three-dimensional object: B_0 is the member ν_1, on a 3-space, of Part II's family ν_t, defined on every Euclidean space. Part II states that family and its relation to B_q (#40700 §§1–2). No consumer needs another transverse dimension. So T5–T13 are stated on Site = ℝ × ℝ² with hub(J) = (J, 0) and cloud_r(a) = (0, r·a). The far-point limit beneath the volume is stated in every dimension (A1).

**G3. One definition of the Gaussian width.**
- **Definition.** w is √(2π) times the Gaussian width `gaussianWidth` of LowRankRandomizedAndTensorApproximation §3.1, carried to E by a linear isometry onto `EuclideanSpace ℝ (Fin n)`. The standard Gaussian is carried along any such isometry. The README states this identity as a Check, and does not introduce a second width under a new name.
- **Sharper constant in T1(b).** The route of T1(b) gives the constant 4, not the filed 10: √(2π) times the chi mean in dimension 3 is 4. So the design states w(S) ≤ 4R and w(S ∪ {y}) ≤ ‖y‖ + 4R. The library's constant 10 is recorded as a Check.

**G4. Layouts are placed tensors.** A layout (T2(b)) is a placed tensor of SpectralPointsOfPlacedTensors §1.3, with its legs grouped at their sites. A local matrix is a scalar times a restriction ⊗_s A_s of ArithmeticTensorPrices (Conventions, "Integral restrictions"), without the integrality condition. The README gives this dictionary once and builds no second tensor formalism. Views (T3(a)) are new: a view need not be a product.

**G5. What the manuscript states, and one clause added.**
- **T13.** The target is the library's bound, as filed. Proposition 3.154 (p. 305) states a sharper error C·|y₁ − y₂|, uniformly in d, for the trivial valuation only, with sharpness of the order in |y₁ − y₂| and a different route. The README records it as "the manuscript states", and it is not a target.
- **Lemma 3.150 (p. 302).** It states, for the trivial valuation, that the supremum defining a scored price is a limit. The filing does not take this clause, because the Lean has none.
- **The added clause T4(m).** The clause holds for every price at every tariff, with a short complete route, so the design adds it as T4(m):
  - Let a_n be the supremum over the boxes B of V^n and the admissible b of P(V^n, 1_B·T^⊗n) + b.
  - Then a_(n+m) ≥ a_n + a_m, because a product of boxes is a box, and law (2) and the scores add.
  - So P(V, s; T) = lim a_n/n, by SubadditiveAndMultiplicativeErgodicTheorems §1.1 (Fekete's lemma without a lower bound) and the finiteness of T4(a).
  - Status T1.

**G6. The filing's "additions" are this roadmap's own clauses.** The filing asks for "additions" to four roadmaps. None of them is in the tree or in the pinned libraries:
- SpectralPointsOfPlacedTensors §8.1 says that it does not use the Gaussian formula of W.
- ArithmeticTensorPricesPartII lists "archimedean local functionals" as owned by no roadmap.

These roadmaps are on main or at open pull requests owned elsewhere. So each addition becomes a lettered clause of this roadmap (A1–A4 under Final targets), not an edit of the supplier.

A fifth clause, A5, is added for a different reason. Part II (#40700 §2, Needs) files the determination of a measure by its hinge integrals as an addition to InfinitelyDivisibleLawsAndTriangularArrays §3.2. But the route of T11(5) already passes through it (the library's case μ′ = B_0), and Part I precedes Part II. So Part I owns it, and Part II cites T11 for it. That is a note for Part II's design: otherwise there is a cycle of supply.

**G7. RadonTransform is not a supplier.** T9's route cites RadonTransform §6.1 for the slice mass in dimension 3. That section exists only at an open pull request outside the board (#6098) and outside the merge order. The dimension-3 case needed here is one computation in polar coordinates in the plane (Mathlib `MeasureTheory.integral_fun_norm_addHaar`). The design writes it in T9's route and may name RadonTransform §6.1 as a cross-reference only.

**G8. Units.** Prices are in nats, as in the library and in Parts II–X. ArithmeticTensorPrices, ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors use bits. The Conventions state the conversion once: a price in nats is ln 2 times the price in bits, and soft_w in nats is AP's soft_w with e in place of 2. They also state where T2(d)–(e) apply it.

**G9. The "Other copies" paragraph of T9 belongs to Part II.** The paragraph relates B_0 to the measures of ExtendedRiemannHypothesis/Pressure and RankCircuits/Momentum, and to the manuscript's Definition 3.57 (p. 178). That relation is stated and proved in Part II (#40700 §2: ν_1 = B_0, ν_t = F_(0,1/t), Λ = F_(0,0)). Part I keeps one forward remark and no statement.

**G10. Full tariffs and junk values.**
- **Full tariffs.** The filed hypothesis "full" keeps the archimedean flag to fields isomorphic to ℂ with the modulus. The correction c_C = λ/2 is the complex one. The design keeps the hypothesis and says, rule by rule, where a route uses it.
- **Junk values.** Where the library uses junk values, the README states the honest hypothesis and gives the junk convention only as a remark:
  - the volume per row is an arbitrary real when there is no limit (Mathlib `limUnder`);
  - Z_q is 0 when its series diverges (Mathlib `tsum`);
  - β_q is replaced by its positive part.

  The volume per row needs no hypothesis: T7(a) proves that the limit exists for full generators.

### Boundaries (not owned here)

- **Supplier sections.** These are imported by section and not restated:
  - ArithmeticTensorPrices §§8.1–8.5 and 9.1–9.3 (soft maxima, block families, flexible, local and geometric prices, and their laws);
  - ArithmeticTensorPricesPartII §§1.1–1.2 (joint convexity and translation invariance in the placement);
  - SpectralPointsOfPlacedTensors §§1.1–1.4 and 8.1 (placed tensors and the restriction calculus; W of a finite point set);
  - MeanWidthAndCauchyFormulas §3.1;
  - LowRankRandomizedAndTensorApproximation §3.1;
  - StandardDistributions §§1.3, 10.4 and 12.1;
  - LargeDeviations §6.1;
  - OnlineConvexOptimization §3.2;
  - SubadditiveAndMultiplicativeErgodicTheorems §1.1;
  - AsymptoticExpansions §§5.2 and 5.9 (comparison only, in T12's "Known or new").
- **Part II (#40700).**
  - It owns the measures ν_t and Λ on every Euclidean space and their relation to B_q.
  - It owns crude prices, folding at every absolute value, the geometry of the pair distance, sector prices, devices, the one-row formula for heats on a Euclidean flat, doubling and widths on a flat.
  - Its sector prices (§5) and devices with taps and masks (§6) restate, from the library's RankCircuits/Bose development, objects that parallel T3–T4 and T10–T11 here. Its one-row formula (§7) has the same core as the route of T11(5): Riesz extension, the Riesz–Markov–Kakutani theorem, and uniqueness by hinge integrals.
  - Part I was filed first and is the base. So Part I owns the general objects (G1) and A5, and Part II relates its forms to them. This is recorded for Part II's design. It is not a merge: each part restates a different development of the library.
- **Parts III–X.** Flats over ℚ; anchors and thermal families; the four classes of the induction and their instances; the press; the speed theorem; the diagonal step and the induction; reduction and the strip theorem (the instance that every law on Site at a nonarchimedean tariff is good); modular comparison, modular prices and stars.
- **PressureLawsAndTaggedPackets** (design, #40825). It owns scenes, frames and apartments (its §1(a)) and the packet calculus. Part I uses none of them.
- **GaussianModelsFromPlanarPrices** (accepted design, merge order after this roadmap's suppliers). Its weighted type-class value Ψ_φ(T, wt) of a leg valuation (its §7.2) is the same kind of construction as T3's scored price: a supremum over tensor powers cut to sets of constant total weight. But it is built on another object: leg valuations of the AAC26 normal form, with type classes where T3 has boxes of views. Neither roadmap supplies the other. The README may cross-reference §7.2 in a remark, and plans nothing from it.

## Final targets

Notation, as filed:
- E and F are finite-dimensional real inner product spaces, K is a field, and γ_E is the standard Gaussian on E.
- Site = ℝ × ℝ² with hub(J) = (J, 0) and cloud_r(a) = (0, r·a).
- Values lie in ℝ ∪ {−∞}, and P° is the real value (−∞ read as 0).
- soft_w(x) = w·ln Σ_i e^(x_i/w) for w > 0, and the maximum for w = 0. Entries −∞ contribute nothing, and the empty family gives −∞.

Locators into OAI26lib are paths under lean/OAI/NumberTheory at commit 25d68c0, with declaration names. Manuscript locators are printed numbers and pages of OAI26RHE.

**T1 (§1) Gaussian width.**
- **Definition.** For a finite S ⊂ E, w(S) = √(2π)·∫ max_(x∈S)⟨g, x⟩ dγ_E(g), and w(∅) = 0 (G3).
- **(a)** For nonempty S, w(S) = W(S), the first intrinsic volume of the hull (SpectralPointsOfPlacedTensors §8.1). Hence:
  - w ≥ 0, and w is monotone;
  - w({x}) = 0, w({x, y}) = ‖x − y‖, and w of three points is half the perimeter of their triangle;
  - w(r·S) = |r|·w(S) for r ∈ ℝ;
  - w(f(S)) = w(S) for every isometry f : E → F;
  - w(S) ≤ Σ_(x∈S)‖x‖.
- **(b)** On Site:
  - w(cloud_r(S)) = |r|·w(S) for finite S ⊂ ℝ²;
  - for nonempty S, w({hub(J)} ∪ cloud_r(S)) − J → |r|·w(S)/2 as J → ∞;
  - if R ≥ 0 and ‖x‖ ≤ R on a finite S ⊂ Site, then w(S) ≤ 4R and w(S ∪ {y}) ≤ ‖y‖ + 4R for every y ∈ Site (G3).
- **(c) = A1, the Gaussian formula of W.**
  - Let S be a nonempty finite subset of a real inner product space, and V ⊇ S a subspace of finite dimension d ≥ 1. Then W(S) = √(2π)·∫ max_(s∈S)⟨g, s⟩ dγ_V(g).
  - For a unit vector e orthogonal to the span of S, W(S ∪ {J·e}) − J → W(S)/2 as J → ∞.
  - Route, as filed: start from the spherical formula W = c_d·∫ h_S dσ (SpectralPointsOfPlacedTensors §8.1). The direction of a Gaussian vector is uniform and independent of its norm (StandardDistributions §12.1). The chi mean satisfies √(2π)·a(d) = c_d (StandardDistributions §10.4).
  - PressureLawsAndTaggedPacketsPartIV uses this clause.
- **Status:** T1.
- **Locators:** Definition 3.4 (p. 114), the same formula; OAI26lib HeckeWeil/T/Defs.lean (`width`), HeckeWeil/T/WidthAPI.lean (`WidthRules`, `WidthAPI`), instance HeckeWeil/T/Width/Hub.lean.

**T2 (§2) Tariffs and prices.**
- **(a) Tariffs.** A tariff C on K is an absolute value, an archimedean flag (when it is off, the absolute value is nonarchimedean) and a scale λ > 0. Attached to it:
  - c_C = λ/2 (flag on) or 0;
  - charge(r) = λ·ln r;
  - ‖·‖_C is ℓ² (flag on) or the maximum;
  - ‖A‖_op is the operator norm for ‖·‖_C.

  C is nonarchimedean when the flag is off. C is full when it is nonarchimedean, or when K ≅ ℂ carrying the absolute value to the modulus. The cold tariff has the trivial absolute value, the flag off and λ = 1.
- **(b) Layouts.** Layouts of finite sets on a set S of sites, their products, atoms and local matrices (G4).
- **(c) Prices.** A price at C on S at a width function W satisfies the filed laws (1)–(6) with W (G1). Euclidean prices are the case (E, w). An exact price on E over K is a price at the cold tariff that is positively homogeneous and translation invariant. Prices carry the topology of pointwise convergence of real values.
- **(d)** Let C be nonarchimedean. P is a price at C on S at W iff P/ln 2 is a local price for |·|^λ at W (ArithmeticTensorPrices §8.4). On ℝ², the exact prices divided by ln 2 are exactly the geometric prices over K (ArithmeticTensorPrices §8.5). Their translation invariance is ArithmeticTensorPricesPartII §1.2(a).
- **(e) = A3, archimedean local prices.**
  - Definition, as in the filed Needs of §2: for any absolute value on K, a scale λ and a width function W, the laws are those of ArithmeticTensorPrices §8.4 with these changes:
    - the restriction law is replaced by the bound by λ·log₂ of the ℓ²-operator norm of a scalar times ⊗_s A_s;
    - the direct-sum law is taken at the width W(S) + λ/2;
    - the moving-leg bound W({a, b})·log₂ q is added.
  - Statement: if the flag of C is on, P is a price at C on S at W iff P/ln 2 is an archimedean local price at (|·|, λ, W).
  - ArithmeticTensorPricesPartII lists archimedean local functionals as owned by no roadmap, so this roadmap owns them.
- **Status:** (a)–(c) definitions; (d) and (e) T1.
- **Locators:** Section 3.10 (pp. 301–302) lists these rules for a geometric tensor functional with the trivial valuation, with no archimedean case; OAI26lib HeckeWeil/T/Defs.lean (`Tariff`, `Tariff.cold`, `Tariff.c`, `Tariff.charge`, `Tariff.F`, `Tariff.op`, `IsLocal`, `Price`, `ExactPrice`), HeckeWeil/T/Generator.lean (`Full`), ExtendedRiemannHypothesis/Price/Defs.lean (`soft`, `IsBlock`), Transcendence/Tensor/Layout.lean (`Layout`, `atom`, `prod`, `Pure`).

**T3 (§3) Views, scores, scored prices.** These are definitions.
- **Views.** Views of a set on a set of points, with:
  - separation;
  - the operations ⊔, ×, powers, push-forward f_*, pull-back, atom_a and copies_u;
  - the view of a layout.
- **Scores.** Scores are real functions generated by constants and by functions seen at one point.
- **Boxes and expansions.** Boxes for a view, and the expansion of T into a layout.
- **The scored price** P(V, s; T) (filed §3(b)). It is the supremum, over n ≥ 1, over boxes B of V^n and over b with constant total score b on the support of 1_B·T^⊗n, of (1/n)·(P(V^n, 1_B·T^⊗n) + b). The supremum is taken in ℝ ∪ {−∞}.
- **Scored norms and tolls.** The scored norm ‖·‖_(C,s) and toll_C(s, t, A).
- **Generality:** prices on any (S, W) (G1).
- **Locators:** Definition 3.149 (p. 302), which fixes sectors by letter counts and takes a maximum (the Lean takes every box of constant total score); OAI26lib ExtendedRiemannHypothesis/Price/View/Defs.lean (`View`, `Separates`, `copies`, `atom`, `map`, `prod`, `pow`), ExtendedRiemannHypothesis/Price/View/Expansion.lean (`expand`), HeckeWeil/T/Generator.lean (`Score`, `toll`, `Box`), HeckeWeil/T/Compare.lean (`scoreReal`).

**T4 (§4) Rules of scored prices.** The setting is every full tariff C, every price P at C, every finite X with a separating view V, scores s and t, and T : X → K. The rules:
- (a) P(V, s; T) = −∞ iff T = 0, and it is real otherwise.
- (b) Constant scores, the atom formula P(atom_e(X), s; T) = charge‖T‖_(C,s), and single entries.
- (c) Reindexing along maps that identify the data.
- (d) Faces of a score w ≥ 0, and cuts to boxes, do not raise the scored price.
- (e) Products, scalars, shifts of the score, and the comparison of scores.
- (f) The direct-sum law at the width W(u) + c_C; the general sum bound with the extra term |u|·c_C·ln m; and the value on copies_u.
- (g) Relocation along f, g, at the cost Σ_a W({f(a), g(a)})·ln|X/~_a| (G1).
- (h) Convexity of P° in the score. For nonarchimedean C, joint convexity in placement and score, and translation invariance.
- (i) Boundedness of P° over all prices at C.
- (j) Local matrices, at the cost of the toll.
- (k) Expansions.
- (l) Homogeneity of exact prices.
- (m) The supremum is a limit (G5).

**Status:** T2, except (m), which is T1. **Locators:** Lemma 3.150 (p. 302); OAI26lib HeckeWeil/T/ScoreAPI.lean (`ScoreRules`, `ScoreAPI`), instance HeckeWeil/T/Scored.lean.

**T5 (§5) Generators, volume per row, laws.** These are definitions, as filed §5(a)–(c):
- **Generators.** A generator over K with rows R:
  - columns X with a separating view on ℝ²;
  - a score s;
  - a matrix T ∈ K^(R×X).

  Generators can be full, nonzero, or confined to s₀. They have operations, tagged sums Σ_(s₀) and concatenations ∥_(s₀).
- **Hub price and volume.**
  - The hub price is hub_P(r, g, J) = P(atom_(hub J)(R) × (cloud_r)_*(view of g), s∘pr₂; T).
  - The volume per row is v_P(r, g) = lim_(J→∞) (hub°_P(r, g, J) − (J + c_C)·ln|R|), and 0 for R empty.
  - The total volume is t_P(r, g) = |R|·v_P(r, g).
- **Laws of prices.** A law has a support set, and is a normalised, monotone linear functional with bounded convergence. Attached to laws:
  - Dirac laws δ_P;
  - exact laws;
  - tiled generators;
  - unit_C(r, s₀) = |r|·w({0} ∪ s₀) + (|s₀| + 2)·c_C;
  - good laws: translation invariance together with the strip inequality, whose error term is 1000·unit_C(r, s₀)·ln(k + 2)·|I ⊔ O|·|H ⊔ Q|.
- **Locators:** Definition 3.151 (p. 304), which puts the rows at (J, 0) and the columns on a line of the plane, with the trivial valuation and J·ln d subtracted; OAI26lib HeckeWeil/T/Generator.lean (`Gen`, `hubPrice`, `vol`, `total`), HeckeWeil/T/Sum.lean, HeckeWeil/T/System.lean, HeckeWeil/T/Compare.lean (`Law`, `dirac`, `Exact`, `Good`, `unit`).

**T6 (§6) Comparison of generators.**
- **Definitions.** test_P; "g is obtainable from h at cost c within s₀"; local steps of k summands.
- **Rules (1)–(5) of the filing:**
  - (1) preorder and compatibility rules;
  - (2) partial bijections, with their six corollaries;
  - (3) local steps, at cost c + u₀·ln k;
  - (4) concatenations and sums, at cost 2u₀·ln|I|;
  - (5) the comparison passes to hub prices, and fullness passes back to h.
- **Status:** T2.
- **Locators:** the manuscript has no definition (it uses clauses of Lemma 3.150 in context); OAI26lib HeckeWeil/T/Compare.lean (`Gets`, `test`), HeckeWeil/T/GetsAPI.lean (`GetsRules`, `GetsAPI`), instance HeckeWeil/T/Comparison.lean.

**T7 (§7) Volume rules.** The setting is every K, full C, law L on Site at C, and r. The rules, as filed (a)–(l):
- (a) The limit exists and is approached from above; the volume is bounded over prices; the cases |R| = 0 and |R| = 1; v(wire_a) = 0.
- (b) Isomorphism invariance, reindexing of rows, and t(A·g) = t(g) + λ·ln|det A|.
- (c) Shifts and products.
- (d) The branch-label bound, with error |R|·10·unit_C·ln|I|.
- (e) Faces.
- (f) Comparison.
- (g) Translation invariance for good laws.
- (h) Convexity in the score. For nonarchimedean C, joint convexity in placement and score.
- (i) Tiled frames.
- (j) Collapse.
- (k) The tagged-sum formula t(Σ_(s₀) g_i) = Σ_i t(g_i) + (|r|·w({0} ∪ s₀)/2)·(N·ln N − Σ_i d_i·ln d_i), and its bound for s₁ ⊆ s₀.
- (l) Homogeneity for exact laws.
- (m) = A2, soft maxima. Let q be a probability vector on a finite set, and c_i(w) → c_i as w → ∞. Then w·ln Σ_i q_i·e^(c_i(w)/w) → Σ_i q_i·c_i. Also, for w > 0 and a countable family c with Σ_i e^(c_i/w) = v < ∞, the supremum of soft_w over the finite subfamilies is w·ln v. The Gibbs bound −Σ p_i ln p_i ≤ ln|I| is cited from OnlineConvexOptimization §3.2.

**Status:** T2, except (m), which is T1. **Locators:** Lemma 3.152 with (3.26) (p. 304); OAI26lib HeckeWeil/T/VolAPI.lean (`VolRules`, `VolAPI`), instance HeckeWeil/T/Volume.lean.

**T8 (§8) Fees.**
- **Definition.** fee_P(r, g, J, φ) = P°(V_J, φ∘pr₁ + s∘pr₂; T).
- **Statements, as filed (1)–(3):**
  - (1) additivity and shifts;
  - (2) the exact fee of wire_0, and the soft-sum bound for concatenations;
  - (3) for a partition seen at 0 and weights q, with φ_J = (J + c_C)·ln q(l(·)) and M = Σ_i q(i)·t_P(r, g on l⁻¹(i)):
    - M ≤ fee(g, J, φ_J) + 10·u₀·ln|I| for every J > 0;
    - for every ε > 0, fee(g, J, φ_J) ≤ M + 10·u₀·ln|I| + ε for all large J.
- **Status:** T2.
- **Locators:** OAI26lib HeckeWeil/T/FeeAPI.lean, instance HeckeWeil/T/Volume/Partition.lean.

**T9 (§9) The Bose measure.** The objects are those of the filing:
- β(r) = cosh(r/2)/(8π·r·sinh³(r/2)), and β_q(r) = β(r) − q⁴·β(qr);
- B_q, Lebesgue measure on Site with density β_q(‖x‖);
- β*(r) = 1/(πr⁴);
- Z_q, m_q and v_q;
- σ_q, F_(q,s), the lens, the spectrum and the scope;
- the lattice PL of functions generated by affine pairs under max and min.

The statements are the filed (a)–(h). The central ones:
- (f) For u ∈ Site and a > 0, or q ≥ 1 and a ≥ 0: ∫ (⟨u, x⟩ − a)⁺ dB_q(x) = ‖u‖·ln Z_q(a/‖u‖).
- (g) Z_0(a) = 1/(1 − e^(−a)), and Z_q(0) = q.
- (h) For q ≥ 1 and f ∈ PL positively homogeneous: ∫ f dB_q = √(2π)·(∫ f dγ_Site)·ln q.

The added clause:
- (i) = A4. Let μ be a Borel measure on a real inner product space V of finite dimension d ≥ 1. Suppose μ is invariant under every linear isometry of V and ∫‖x‖ dμ < ∞. Let f be Borel, positively homogeneous of degree 1 and bounded on the unit sphere. Then ∫ f dμ = (∫‖x‖ dμ)·∫ f dσ, with σ the uniform probability on the sphere (StandardDistributions §12.1).
  - Suggested route; the design may choose another:
    - Average f over the compact group G of linear isometries of V, with its Haar probability (Mathlib `MeasureTheory.Measure.haarMeasure`). The design must check that the pinned Mathlib gives G a compact topological group structure.
    - The average F(x) = ∫_G f(gx) dg is G-invariant and positively homogeneous of degree 1. Since G is transitive on the unit sphere, F(x) = ‖x‖·F(e) for any unit vector e.
    - By the invariance of μ and Fubini, ∫ f dμ = ∫ F dμ = F(e)·∫‖x‖ dμ. Applied to σ, the same argument gives ∫ f dσ = F(e).
    - So no uniqueness of the uniform law is needed.

The slice mass in dimension 3 comes from polar coordinates (G7). **Status:** T2, except (i), which is T1. **Locators:** Definition 3.57 (p. 178), the manuscript's measure (related in Part II §2, G9); OAI26lib HeckeWeil/Prism/Therm.lean, HeckeWeil/Prism/Kernel.lean, HeckeWeil/Prism/PL, HeckeWeil/Prism/KernelAPI.lean (`KernelAPI`), instance HeckeWeil/Prism/Pupil/Kernel.lean.

**T10 (§10) Features and their prices.**
- **Definitions, as filed (a)–(b).** Features have:
  - words (possibly infinitely many), with a separating view, a score and values;
  - operations: shifts, push-forward, pull-back, cut, pure(α), atom_p, products, faces, multiplexed sums ⊕_t and GHZ_u(s);
  - matching, and routes with a fee.

  The price P̂(F) of a feature is the supremum over finite boxes of words.
- **Statements, as filed (1)–(4), for nonarchimedean C** ((1)–(3) at the generality of G1, (4) on Site):
  - (1) the finite case, −∞ exactly at zero values, pure(1), shifts, products and atoms;
  - (2) matching, routes, faces and cuts;
  - (3) the sum bound P̂(F) ≤ sup_i P̂(F_i) + W(u)·ln|I|;
  - (4) joint convexity.
- **Derived clauses:** GHZ values, the countable soft maximum (A2), and additivity of e^(P̂/w(u)) under ⊕.
- **Status:** T2.
- **Locators:** OAI26lib HeckeWeil/Prism/Feature.lean, HeckeWeil/Prism/FeatureAPI.lean (`SaleRules`, `SaleAPI`), HeckeWeil/Prism/Mux.lean (`mux`), HeckeWeil/Prism/Ghz.lean (`ghz`), instance HeckeWeil/Prism/Sale/Proof.lean.

**T11 (§11) Test profiles, taps, masks, reads.**
- **Definitions, as filed (a)–(d):**
  - test contexts, and test profiles as a commutative ordered monoid;
  - taps tap(y, p) at pairs p = (p₀, b);
  - masks: a main pair and branch pairs, good masks, N(m) = ∫ (main − profile) dB_0, packets, banks and raise_b;
  - muting, and the read relation;
  - root extraction, and the Bose excess ex(f, g) = ∫ (f − g)⁺ dB_0.
- **Statements, as filed (1)–(5).** The central one, (5): with ρ the root extraction of the pairs r_i, ρ∘(x·tap(X_i, r_i)) = ρ∘x. For good banks b_i, each below the intercept of r_i, ρ∘(Π_i packet(b_i, X_i)) = [Σ_i ex(raise_(b_i)(r_i), r_i)].
- **The added clause (6) = A5.** On a separable real Hilbert space E, take two s-finite Borel measures μ, μ′ with no mass at 0. Suppose every hinge k ↦ (⟨x, k⟩ − a)⁺ (x ∈ E, a > 0) is integrable for both, with a common integral f(x, a), and that a ↦ f(x, a) is integrable on (0, ∞). Then μ = μ′. The route is the Fourier argument written in Part II's filing (#40700 §2, Needs). The case used here is the finite-dimensional one with μ′ = B_0. Part II cites this clause (G6).
- **Status:** T2, except (6), which is T1.
- **Locators:** Definitions 3.55 and 3.56 (p. 177), 3.60 (p. 181) and 3.61 (p. 182), with the paragraph "Mask comparison" after them, stated there for pressures of arrays over many copies; OAI26lib HeckeWeil/Prism/Bell.lean, HeckeWeil/Prism/Mask.lean (`Mask`, `Good`, `tap`, `packet`, `Bank`, `raise`, `Read`), HeckeWeil/Prism/Sensor.lean, HeckeWeil/Prism/MaskAPI.lean (`MaskRules`, `MaskAPI`), HeckeWeil/Prism/Root/Unique.lean, instance HeckeWeil/Prism/Mask/Proof.lean.

**T12 (§12) The limit of the Bose density.**
- **Setting.** For an integer d ≥ 1:
  - L = ln d, D = 2·ln(2 + L), δ = L + D, ν = e^(−D) and ℓ = d·ln(1/(1 − e^(−δ)));
  - for p = (p₁, p₂) ∈ ℝ × ℝ², ‖p‖ = max(|p₁|, ‖p₂‖) and x(p) = (−δ − p₁, √δ·p₂);
  - cone(p) = δ·e^(ℓ+δ)·β(‖x(p)‖), and ideal(p) = e^(−(p₁ + ‖p₂‖²/2))/(2π).
- **Statement.** For every d ≥ 1 and every p with p₁ ≥ 0: (1 + ‖p‖)⁵·δ·|cone(p) − ideal(p)| ≤ 32·e²·7!/(2π).
- **Check.** The hypothesis p₁ ≥ 0 is needed: at p = (−δ, 0), cone = 0 and ideal = e^δ/(2π).
- **Status:** T1. The route is complete in the filing.
- **Locators:** no manuscript counterpart; OAI26lib HeckeWeil/Prism/Wire/Radial.lean (`radialC`, `radial`), HeckeWeil/Prism/Wire/Equation.lean.

**T13 (§13) The two-wire estimate.**
- **The switch.** For finite nonempty R and a, b ∈ ℝ², the switch is the concatenation within ∅ of wire_a and wire_b shifted by −s:
  - rows R, columns R × {1, 2}, matrix (I | I);
  - the points of {0} ∪ ({a, b} if |R| ≥ 2) see the branch;
  - a sees the row of branch 1, and b the row of branch 2.
- **Statement.** There is C ≥ 0 with the following property. For every finite nonempty R, field K, nonarchimedean tariff on K, price P on Site at it, r > 0, a, b ∈ ℝ² and s ∈ ℝ, with L = ln|R|:
  - |v_P(r, switch) − ∫ (r·‖a − b‖·√L·z − s)⁺ dγ(z)| ≤ C·r·(‖a‖ + ‖b‖)·ln(2 + L).
  - One may take C = 2·(26 + 2ρ + 2μ). Here ρ = 32·e²·7!/(2π)·∫_(p₁>0)(1 + ‖p‖)^(−4) dp over ℝ × ℝ², and μ = √(π/2).
- **Status:** T2.
- **Locators:** Definition 3.153 and Proposition 3.154 (p. 305), with the sharper claim and its different route recorded under G5; OAI26lib HeckeWeil/Prism/Wire.lean (`WireAPI`, field `vol_sub_call`, checked against the filed wording), instance HeckeWeil/Prism/Wire/Conclusion.lean (`wireAPI`).

## Suppliers

All are on main or earlier in the merge order. This roadmap goes in the merge order directly after ArithmeticTensorPricesPartII, because it needs nothing later.

- **ArithmeticTensorPrices** (main): §§8.1–8.5, 9.1–9.3 (T2, T4, T7, T10).
- **ArithmeticTensorPricesPartII** (#6991, merge order before this roadmap): §1.1 (T4(h), T7(h)) and §1.2(a) (T2(d), T4(h)).
- **SpectralPointsOfPlacedTensors** (#6836, merge order first of the three): §1.3 (layouts, G4) and §8.1 (W, T1).
- **MeanWidthAndCauchyFormulas** (main): §3.1 (beside A4 and A1).
- **LowRankRandomizedAndTensorApproximation** (main): §3.1 (`gaussianWidth`, G3).
- **StandardDistributions** (main): §1.3 (geometric law, T9), §10.4 (chi law, A1), §12.1 (uniform sphere, polar decomposition of the Gaussian, A1 and A4).
- **LargeDeviations** (main): §6.1 (method of types, T4).
- **OnlineConvexOptimization** (main): §3.2 (Gibbs formula, T7).
- **SubadditiveAndMultiplicativeErgodicTheorems** (main): §1.1 (T4(m)).
- **IntegralGeometryOfConvexBodies** (main): §§1.2 and 5.3, through SpectralPointsOfPlacedTensors §8.1. It is needed for the Lean statement of T1(a), because SpectralPointsOfPlacedTensors' Lean file is not pinned.
- **AsymptoticExpansions** (main): §§5.2 and 5.9, for the comparison in T12 only.
- **Mathlib:**
  - `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.gaussianReal`, `MeasureTheory.Measure.withDensity`;
  - `Filter.limUnder`, `EReal`, `WithBot`, `MvPolynomial`, `Nat.multinomial`;
  - `MeasureTheory.integral_fun_norm_addHaar`, `MeasureTheory.Measure.haarMeasure`;
  - `riesz_extension`, `RealRMK.rieszMeasure`, `MeasureTheory.Measure.ext_of_charFun`;
  - `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `Isometry.affineIsometryOfStrictConvexSpace`;
  - `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp`.
- **Tau Ceti:**
  - `TauCeti.softMaximum` with `TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div`;
  - `TauCeti.intrinsicVolume`;
  - `TauCeti.Probability.uniformSphereMeasure`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`.

## Consumers

- **ArithmeticTensorProductFormulaPartII** (#40700). It cites:
  - §1 (w = W);
  - §2(b) and (d);
  - §7 (the countable soft maximum, A2);
  - §9(a)–(d), (f) and (g);
  - after G1 and G6, also T2(c) for prices on a set of sites and T11(6) for the hinge uniqueness.
- **ArithmeticTensorProductFormulaPartIV** (#40862): §2(b)–(c) and §3(a).
- **ArithmeticTensorProductFormulaPartV** (#40863): §1(a), §2(a) and (c), §3(a) and §4(b).
- **ArithmeticTensorProductFormulaPartVIII** (#40870): §3(a).
- **ArithmeticTensorProductFormulaPartIX** (#40875): §§1–8, especially §4(h), §5(c) (good laws, tiling) and §7(b)–(c).
- **ArithmeticTensorProductFormulaPartX** (#40876): §1.
- **Parts III, VI and VII** use the vocabulary through Parts IV–V.
- **PressureLawsAndTaggedPacketsPartII, PartIII and PartIV** (#40893, #40895, #40900): §1, the Gaussian width. Part IV also cites the Gaussian formula A1 ("ArithmeticTensorProductFormula §1 adds to SpectralPointsOfPlacedTensors §8.1").
- **Possible later consumers:** roadmaps on Gaussian widths or intrinsic volumes could cite A1 and A4; a continuation of ArithmeticTensorPrices with archimedean places could cite A3.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors' repository openai/math (folder preprints/…-December-19-2026, paper.pdf, commit 25d68c0), under Apache-2.0. It is machine-written and not refereed.
  - Licence class `author-page`, certified, fetched through the sources service.
  - Locators, checked in the text against the printed page numbers (which equal page positions): Definition 3.4 (p. 114); Theorem 3.5 (p. 114); Theorem 3.27 (p. 125); Definitions 3.55–3.56 (p. 177), 3.57 (p. 178), 3.60 (p. 181), 3.61 (p. 182); Section 3.10 (p. 301), Definition 3.149 and Lemma 3.150 (p. 302), Definition 3.151, Lemma 3.152 and (3.26) (p. 304); Section 3.11, Definition 3.153 and Proposition 3.154 (p. 305).
  - The filing cites build/main.tex by line. The README cites printed numbers and pages only.
- **OAI26lib.** OpenAI, the Lean 4 library in the same repository, folder lean/OAI/NumberTheory, commit 25d68c0. Licence class `author-page`, certified; it carries no copyright header.
  - It is consulted as text and not built. It is cited by path and declaration name.
  - HeckeWeil/T/Defs.lean is recorded in the manifest. HeckeWeil/Prism/Wire.lean and HeckeWeil/T/VolAPI.lean were read at the same commit, and agree with the filed T2 and T13.
- **No book or paper is cited by the filing.** Everything the routes need beyond the two sources is a section of a roadmap in the tree. No text is missing, and no `needs-references.toml` request is made.
- **Writing rule.** Both sources are restated in the roadmap's own words. No sentence of the manuscript and no line of the library is copied.

## Risks

1. **Unrefereed, machine-written sources; T2 statements not built.**
   - The T2 statements rest on Lean proofs that the filer read only as far as each section says. Nothing was built, so the axioms of the instances and the absence of `sorry` were not checked.
   - The README must say this in its Scope and in each T2 status.
   - The design should check, at least by reading, that each instance named is a closed term of the class it instantiates.
2. **No price on Site is known to exist within Part I.**
   - Every statement of T4–T13 is "for every price at C" or "for every law". The existence of prices on Site at the Gaussian width comes only later: at the cold tariff it is the existence of a flat in dimension 3 (Part IX); at nontrivial nonarchimedean tariffs, the thermal families of Part III.
   - The README must say that Part I's statements are implications about a class whose non-emptiness is proved in later parts.
   - Its Checks must use the non-vacuous examples that G1 provides.
3. **The generalisation of G1 may not go through rule by rule.** A route of the Lean may use a property of the Gaussian width beyond the axioms of a width function. The design must then state the rule with that property as a hypothesis on W. It must not drop G1 silently.
4. **Coordination inside the family.**
   - Part II restates a second development of the library with parallel objects: prices on sets of sites, sector prices, devices, taps and masks, and the one-row formula.
   - If Part II's design defines them independently, two theories of the same objects will exist. G1 and G6 put the general objects and A5 here.
   - Part II's job must cite them. Otherwise there is a cycle of supply: A5 would be needed by T11's route and owned by a later part.
5. **Suppliers still at pull requests.**
   - ArithmeticTensorPricesPartII (#6991) and SpectralPointsOfPlacedTensors (#6836, draft) may renumber the sections cited (§§1.1–1.2 and §§1.3, 8.1). Run `roadmaps overlaps` before the README is submitted.
   - RadonTransform is deliberately not a supplier (G7).
6. **Suggested.lean.**
   - The headline statements need prices with layouts, views, scored prices, generators, the volume per row and laws. None of these is in the pinned Mathlib or Tau Ceti, and the roadmaps' own Lean files cannot be imported.
   - The design must restate only the simple definitions its chosen headline theorems need, with no sorry'd data. A price is a structure carrying its laws as Prop fields, as in the library.
   - Candidate headlines, from lightest to heaviest:
     - T12 (pure real analysis);
     - T1(a) with A1 (against `TauCeti.intrinsicVolume`);
     - T9(f)–(h) (densities by `withDensity`);
     - T7(k) or T13 (which need the whole stack).
   - The definitional load of T13 is the main risk to elaboration time.
7. **Size.** Thirteen sections, about 60 statements and five added clauses make a long README. The design should keep each T2 route at the level of the Lean's named steps, as filed, and should not expand them.
