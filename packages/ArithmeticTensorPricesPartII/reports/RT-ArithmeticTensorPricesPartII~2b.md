<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7804837841 -->
Red team round 2 pass b (claude) of b0f2d1d

Verdict: needs_changes

**Source independence:** 6 passages compared with 2 sources (6.2 step 4 with the header of Kirsz.lean; 7.1 steps 1–2 with the header of Grid.lean; 5.4 step 3 with the header of Laws.lean; 8.2 step 3 on baskets with the comments of Trajectory.lean; the definition of profiles in 9.0 with Flat/Profile.lean, all of OAI26lib; the statement of 5.1 with ATG Lemma 5.2), none shared beyond three consecutive words; largest share OAI26lib, a locator in each of the 29 sections; contents compared with the folder tree of OAI26lib: independent (Layers 1, 2, 8 and 9 draw on several folders, and the order, implications before existence, is forced by the needs lines of 8.2, 9.0 and 9.2).

**Research link:** The headline targets are the existence and geometry statements that OpenAI's unrefereed 2026 manuscripts OAI26 (Theorems 1.1–1.2) and ACT (Theorem A.1) claim for Strassen's asymptotic spectrum of tensors, proved in the library OAI26lib; Fritz (2021), Theorem 2.4, is a published duality of the shape of 5.2. Rests on the README's sources and the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Step 3 of the route of 5.4 derives the sum law from a comparison with the union of the rays, and that comparison is false

   An implementer who follows the route of 5.4(b), marked "Route detail: in full", cannot prove the
   sum law F(Σ_(i∈I) T_i) ≤ max_i F(T_i) + c·log₂ #I, on which 8.2 steps 2–3 rest (the laws of 6.1 for
   the class of wire pseudometrics, and the bound of w on rays by the upper price). The last sentence
   of step 3 (README line 511) says that a sum Σ_i T_i "is a restriction of the product of the union of
   the rays of the T_i with the star at a of #I-valued wires", so that "the union contributes the
   maximum". The union of the rays holds, at n, only the pure powers T_i^⊗n. But (Σ_i T_i)^⊗n is the
   sum of the #I^n mixed words T_(i_1) ⊗ ⋯ ⊗ T_(i_n), and a mixed word need not lie below the pure
   powers.

   Instance, in the strict mode on S = {a, b, c}: let q = 32, T₁ = Σ_(i≤q) e^a_i ⊗ e^b_i ⊗ e^c_0 and
   T₂ = Σ_(i≤q) e^a_(q+i) ⊗ e^b_0 ⊗ e^c_i (a wire a–b and a wire a–c on disjoint indices of a), and
   σ = E_ab(2) ⊗ E_ac(2), the star at a of 2-valued wires. A restriction of T₁^⊗n ⊗ σ^⊗n has flattening
   rank at most 2^n across {c}, and one of T₂^⊗n ⊗ σ^⊗n has flattening rank at most 2^n across {b}. So a
   sum of N ≤ 2^⌊n/d⌋ such restrictions is A + B with rank_c(A) ≤ N·2^n and rank_b(B) ≤ N·2^n. For even
   n, (T₁ + T₂)^⊗n restricts to M = T₁^⊗(n/2) ⊗ T₂^⊗(n/2) = Σ_(i,j) e^a_(i,j) ⊗ e^b_i ⊗ e^c_j with
   Q = 32^(n/2) values of each of i and j. If M = A′ + B′ with the same rank bounds R = N·2^n < Q, some
   nonzero functional λ on the c-coordinates j kills A′; then λ(M) = Σ_(i,j) λ_j e^a_(i,j) ⊗ e^b_i has
   rank Q between a and b, while λ(B′) has rank at most R. So Q ≤ R, that is 2^(2.5n) ≤ 2^(n+⌊n/d⌋),
   false for every d ≥ 1. Hence ray(T₁ + T₂) does not lie below (ray T₁ ∨ ray T₂)·ray σ in the
   transaction preorder. (No trajectory functional sees this, which is the point: the sum law is true.)

   The library proves the law otherwise (OAI26lib, Tropical/Laws.lean, `Tx.ordinary_sum` and
   `IsPrice.sum_nonzero`; Tropical/Trajectory.lean, `Basket.price_le`): it compares ray(Σ T_i) with the
   trajectory of all words in the T_i, times the ray of the star, and then bounds a functional on that
   trajectory by its values on the rays of the letters, which is an amortisation argument of its own.

   Smallest repair, tested on the instance: replace the sentence by the two steps. (1) The words of
   length n in the T_i fall into at most (n + 1)^#I types (n_i)_(i∈I), which is at most 2^⌊n/d⌋ for
   large n; the words of one type are relabellings of Π_i T_i^⊗(n_i), so their sum is one restriction
   of that product times σ_I^⊗n, where σ_I is the star at a of #I-valued wires, whose label carries the
   word to every leg. So ray(Σ T_i) lies below z·ray(σ_I), with z(n) the set of the products
   Π_i T_i^⊗(n_i), Σ n_i ≤ n: the basket of the T_i with weights 1, as defined in step 3 of 8.2 (move
   that definition here or to 5.2). In the instance M is in z(n). (2) w(z) ≤ max_i w(ray T_i): for
   k ≥ 1 and n ≥ 1, every tensor of z^k(n) is a restriction of (Π_i T_i^⊗(q_i))^⊗n for some exponents q with
   Σ q_i ≤ k + #I (round each multiplicity up to a multiple of n); there are finitely many such q, so
   z^k lies below the finite union of the rays of these products, and k·w(z) ≤ (k + #I)·max_i w(ray T_i);
   let k → ∞. Then w(ray Σ T_i) ≤ max_i w(ray T_i) + c·log₂ #I as stated. Step 3 of 8.2 already uses
   the bound (2) under the name Basket.price_le; it would then cite 5.4.

One finding (S01, a false step in the route of 5.4(b), which its Route detail line calls "in full"),
one small correction, one format note. No stated result and no Lean statement was found false. The
repairs of round 1 are all in place and introduced no error; the rewritten routes of 6.2 and 7.1
were recomputed step by step (tables below).

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): 6.2 step 4 and 7.1 steps 1–2 followed the commentary of the library modules | repaired | 6.2 step 4 now argues with "candidates" (x, e), "binding" sites, insertion at fraction λ and the identity for ‖(1 − λ)x + λy − z‖²; 7.1 gives lattice coordinates, the rule at each side and the integration from a far point z. Compared again with the header comments of WireGeometry/Kirsz.lean (OAI26lib, that module, lines 15–22) and Robust/Grid.lean (lines 23–38): no run of four shared words, other order of clauses, and detail the headers do not have. |
| pass a, C01: undefined terms in 6.2 and 7.1 | repaired | "Say that the plane lies in 𝒞 when …", "A sector at o ∈ X is a pair of geodesic segments …", "An input is constant when the three values of each upward triangle agree." |
| pass a, C02: "every route is written here" | repaired | "Every statement has a route here, in full or in outline as its Route detail line says, except the five inputs …" |
| pass a, C03: Σ_(w\|v) n_w = n_v attributed to GlobalNumberFields Layer 0 | repaired | 2.3 step 3: "(ArithmeticTensorPrices 2.2, read at an element x of K with \|x\|_v ≠ 1)"; that section states Σ_(w\|v) n_w·log₂\|x\|_w = n_v·log₂\|x\|_v. |
| pass a, C04: 5.4(a) on one site | repaired | "(a) If S has at least two sites, then for a trajectory functional …", and the same clause in (e). |
| pass a, N01 and pass b, N01: contract lines | repaired | Mathlib line names `exists_extension_of_le_sublinear` and `LinearPMap` for the route and `riesz_extension` as the library's proof only; the SpectralPointsOfPlacedTensors line has "1.1, 1.3 the grouping of legs and placed tensors (Conventions)". |
| pass a, N02 and pass b, C04: why 9.2(c) is not in the Lean file | repaired | 9.2: "The first sentence of (c) is not restated, being a composition of stated theorems …"; the Conventions and the module docstring say the same. |
| pass a, N03: `K : Type` | repaired | `∀ (K : Type*) [Field K] [NumberField K] (ι : K →+* A)`. |
| pass b, C01: 4.1 "by the same route" | repaired | "proved there by applying Mathlib `riesz_extension` to a cone of bounded functions. The route below uses instead the sublinear form …" |
| pass b, C02: unused hypothesis of 2.3(a) | repaired | "H any function from placed tensors over A with legs in X to ℝ ∪ {−∞} … the route uses no law of H"; `ProductFormulaAt.comp` has no `hH`. Recomputed: with samples at the exponent t/n_w of `normAbs`, u_w(ικx) = (\|x\|_w^(n_w))^(t/n_w) = \|x\|_v^t = `normAbs` v x ^ (t/n_v). |
| pass b, C03: needs lines | repaired | 1.2 lists SpectralPointsOfPlacedTensors 8.1; 2.2 and 3.2 list ArithmeticTensorPrices 9.1; 5.1 lists 5.3(c); 8.2 lists 2.2 and 7.2; 9.0 lists 6.5. |
| pass b, C05: "condition marked by a fixed set" | repaired | 6.2(b) states a predicate C(i, d) with properties (1)–(4); 8.2 step 3 names its marked condition and checks (1)–(4). I rechecked (2) there: for g(a) = g(b) the transported wire has both legs at one site, is a restriction of ⟨1⟩ and conversely, so the pulled-back functional gives it 0 = d(g(a), g(a)). |

No repair introduced an error. The one new defect below is in text that round 1 did not change.

## C01 — Step 1 of 9.0 takes the weak sum law of ρ_p from 8.4(a) without removing zero summands

8.4(a) gives p(Σ_j t_j) ≤ p(t_j) + w_p(g)·log₂ #J "for some j", with p(0) = 0, while a profile has
ρ_p(0) = 0 and its weak sum law asks ρ(Σ_j T_j) ≤ ρ(T_j)·2^(c·log₂ #J) for some j. If the j that
8.4(a) returns is a zero summand, the right side is 0 and the inequality fails for a nonzero sum
(two sites, T₁ = 0, T₂ = I₂: 8.4(a) allows j = 1, and ρ_p(I₂) = 2^(‖a − b‖) > 0). The law holds:
apply 8.4(a) to the nonzero summands, a nonempty family when the sum is nonzero, with log₂ of their
number at most log₂ #J. One clause in step 1 of 9.0 (README line 844) saying so is enough.

## N01 — The locator of 5.4 does not name the module facts its sum law needs

After S01, the locator line of 5.4 (line 503) would name `Tx.ordinary_sum` and `Basket.price_le`
beside `logPrice`, so that the route step and the library step can be matched.

## Supplier citations

Every needs line was resolved again, against ArithmeticTensorPrices, AsymptoticSpectra,
CATZeroSpaces, SubspaceTheorem and ContinuumRandomTrees on main, GlobalNumberFields under
`Completed/`, and SpectralPointsOfPlacedTensors at its open head (4b144f0, unchanged since round 1).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.3 | ArithmeticTensorPrices 8.1–8.5, 9.1, 9.2 | yes, main | yes | 8.5 and 9.3 read in full this round |
| 1.1, 3.2, 5.1, 5.2, 5.4, 6.1, 7.1, 8.4, 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes, open head | yes | |
| 1.2, 8.4, 9.0 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | |
| 2.1, 3.1, 9.0, 9.1 | ArithmeticTensorPrices 2.1–2.5, 11.1 | yes | yes | |
| 2.3 | ArithmeticTensorPrices 2.2, 12.1 | yes | yes | 2.2 read: the weighted sum over w \| v; 12.1 read: samples do not mention T |
| 2.2, 7.1, 7.2, 8.2–8.4, 9.0 | SpectralPointsOfPlacedTensors 6.1–6.5 | yes | yes | |
| 2.3 | SubspaceTheorem 0.1; GlobalNumberFields Layer 0 | yes; yes (completed) | yes | |
| 2.4, 5.3 | AsymptoticSpectra 1.2, 3.1 | yes | yes | |
| 2.4, 9.3 | ArithmeticTensorPrices 9.3 | yes | yes | (a) rank bound for any width; (b)–(d) price system, V₁, no cheap resolutions |
| 3.3, 4.3 | ArithmeticTensorPrices 12.1, 12.3 | yes | yes | |
| 5.1–5.4, 8.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2, 5.1–5.3 | yes | yes | 4.1, 4.2, 5.1, 5.3 read in full: 5.3(c) has the hypothesis that 5.3 step 2 produces |
| 5.2, 5.3, 6.1, 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.1, 9.2 | yes | yes | |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | |
| 7.2, 8.2 | ArithmeticTensorPrices 3.3, 6.1, 6.2, 7.1–7.3 | yes | by heading | not reread |
| 8.3, 8.4 | ArithmeticTensorPrices 1.1–1.5; SpectralPointsOfPlacedTensors 3.1 | yes | by heading | not reread |
| Scope | ContinuumRandomTrees 1.3 | yes | yes | |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.4(b), sum law, step 3 | T₁, T₂ above, q = 32, d ≥ 1 | Q = 2^(2.5n) against R ≤ 2^(n+⌊n/d⌋) | the stated comparison fails; the law holds by the basket route | S01 |
| 9.0 step 1 | T₁ = 0, T₂ = I₂ | 8.4(a) with j = 1: p ≤ w·1; profile law would read 2^‖a−b‖ ≤ 0 | needs the nonzero summands | C01 |
| 6.1 crossing inequality (`SatisfiesCrossingInequality`) | ℓ¹ square, t = 1, u = 2, δ = 0, p = m = x, p′ = w, m′ = z; 400 000 random instances each in ℝ¹, ℝ², ℝ³ (Euclidean), ℓ¹ and ℓ^∞ planes | 6 against 3 + √5 = 5.236 twice; least slack 0 (Euclidean, at coincident points); −0.053 (ℓ¹); −0.012 (ℓ^∞) | Euclidean passes, ℓ¹ and ℓ^∞ fail | none |
| 6.1 Busemann convexity (`IsBusemannConvex`) | cut pseudometric on four parties, all positions of z, z′, t ∈ {0, 1} and 0 < t < 1 | interior t forces d(a, b) = 0; d(z, z′) = d(a, a′) = d(b, b′) in each case | holds | none |
| 6.2 step 1, rank ≤ 1 seminorm | o = 0, x, z ∈ ℝ | (x − z)² < x² + z² iff xz > 0 iff \|x − z\| < \|x\| + \|z\| | holds | none |
| 6.2 step 2, minimal e and sectors | points at fraction s from o | d(x′, y′) ≥ d(x, y) − (1 − s)(d(x, o) + d(o, y)) = s·d(x, y) | the scaled member equals e | none |
| 6.2 step 2, CN from two laws of cosines | a = tD, b = (1 − t)D, cos α + cos β ≤ 0 | (1 − t)e(x, z)² + t·e(y, z)² = r² + t(1 − t)D² − 2rt(1 − t)D(cos α + cos β) | CN holds; with both angles acute r² < r², also at t ∈ {0, 1} | none |
| 6.2 step 3 | the two cases for z and for w | d(z, w) ≤ d(y, z) − d(x, y) + d(x, w), resp. d(x, z) − d(x, y) + d(y, w) | contradiction with the violation, as claimed | none |
| 6.2 step 4 | first candidate; binding site; s = 0 | e(∗, a) = d(a₀, a) ≤ ‖p(a₀) − p(a)‖; e′(∗′, c)² ≤ ‖x_λ − p(c)‖² uses e(∗, a) = ‖x − p(a)‖; d/ds‖x + s(p(j) − x) − p(a)‖² ≥ 0 | holds | none |
| 6.2(a), `IsWireMetricClass.dist_mem` | finite subsets of ℝ¹; of ℝ²; of ℝ³; rescaled finite subsets of the hyperbolic plane with their limits | tree-like, so no hypothesis; conclusion trivial; contains the plane; tangent cones are planes | consistent | none |
| 7.1 step 1 | R = 1, 2, 3 | downward triangles R² + R + R = 3, 8, 15; lines R + R + (2R − 1) = 3, 7, 11; sides on diagonal c: R − \|c\| | counts hold | none |
| 7.1 step 2, integration from z | z = (0, −R − 5); the three kinds of side | up minus down = +signal at horizontal (up above), vertical (up to the left, sign −(−1)) and diagonal (up below, sign −(−1)) sides | rule holds at every side; agrees with the library's `integrate` | none |
| 2.3(a), `ProductFormulaAt.comp` | ℚ ⊂ ℚ(i) above 5; H with H(ιT) = −∞ | n_w = 1/2, 1/2; exponents t/n_w; no sample exists, so the hypothesis fails for s ≠ ∅ | true for every H | none |
| 2.1, `heightInequality_of_hasArchObstruction` | H = 0 on nonzero tensors at width 0; s = ∅ | obstruction holds (some ‖T‖_w ≥ 1 > 2^(−α)); conclusion is the product formula for one entry; 0 ≤ arch(T) | true there | none |
| 1.2(a), `IsLocalPrice.map_addRight` | z = (1 − t)x + c, y = c/t | ‖x_i − z_i‖ = t‖x_i − c/t‖, ‖z_i − y_i‖ = (1 − t)‖x_i − c/t‖ | route holds; W(S) = F(Δ_S(2)), so the statement makes W translation invariant, consistently | none |
| 1.3 | diag(1, 3) at 3 | rates 0.415, 0.152, 0.0177 | f(a)/a nondecreasing since f convex, f(0) ≤ 0 | none |
| 3.3 (mid), two lifts | u′ < 0 | a lift with P_e < 0 has no unit entry, so red(T) = 0 and T is affordable everywhere | the term V₁(S)·ln 2 covers the comparison of lifts | none |
| 3.3 step 3 | K = ℚ, p = 101, w = D = 2, q = 100 | −4·ln 101 + 2·ln 10⁴ = −0.04 < 0 | holds | none |
| 4.1 | M(1) | p(−1) = −1 since 0 ∈ C and sup c ≥ 0 | M(1) = 1 | none |
| 4.3 one point | T over K | Σ_(v∈V) n_v·(−ln max\|T_x\|_v) ≤ (1/[K:ℚ])·Σ_σ ln\|σ(x₀)\| | product formula | none |
| 5.1 step 4, small k | z·u·m^k = z + (z·2^(kb))·2^(cn)·j | in z + 2^(cn)·ℤ | holds | none |
| 5.2(i)–(iii) | (ℕ, +, max); (ℕ², +, max, componentwise); assignment 2 ↦ 3 with bound q on 1 | prices λx; prices are the two coordinates, v = first separates (1, 0) from (0, 1); consistent iff q ≥ 3/2, then λ = 3/2 | hold | none |
| 5.3 steps 2, 3 | term counts with the factor 2^s | K₀^r(2(k + 1))^(mr)·2^(km) ≤ 2^⌊kmr/D⌋ for large r; (cm)-close implies (Aw)-close as Aw ≤ cm | hold | none |
| 5.4(d) | hypothesis "b ≼′ c" of 5.2(iv) with different maps for different summands | each summand has a trivial leg at ∗, so it equals its image under its own map | holds | none |
| 8.1, `CrossingRule`, `not_crossingRule` | wires and tables against ArithmeticTensorPrices 5.1; D = 1 | i on parties 0–1, j on 2–3, a on 1–2, b on 3–0; 2^w terms, C = 1 | agree | none |
| 9.1, `HasHeightProperty` | one site, T = x; a_τ = −α, b = 0 | Σ_σ a_σ ≥ log₂\|N(x)\| ≥ −b·[K:ℚ], so Σ_σ(a_σ + b) ≥ 0; in 9.2 step 2 the sum is −α·[K:ℚ] < 0 | consistent; 9.2 step 2 follows | none |
| 9.3(b), `exists_priceSystem_sharedBitPrice_eq` | S = ∅, one point, unit square | 0 = 0; 0 = 0; V₁ = 2 | follows from ArithmeticTensorPrices 9.3(b)–(c) | none |
| 3.1, `placewise_choice` | a dimension 0; Y_v = T | log 0 = 0, T = 0, conclusion ⊥ ≤; p ≥ H_e(T) | true there | none |

Declarations (54 read: 15 theorems, 39 definitions and structures; sections `Carriers`,
`Predicates`, `GeometricPrices`, `ProductFormula`, `Limits`, `PlacewiseChoice`, `Comparison`,
`WireGeometry`, `FourParties`, `HeightProperty`, `PriceSystems`). The elaborated types were compared
with the README statements: the six declarations whose type does not mention a section instance
(`pad`, `moveSites`, `archNorm`, `HasArchObstruction`, `IsZeroOne`, `IsWireMetricClass.dist_mem`)
lose no hypothesis of a statement; `ProductFormulaAt.comp` and
`exists_isGeometricPrice_forall_productFormulaAt` have the types the repairs describe. No Lean was
run in this pass.

Headline theorems of the summary and their statements: implications 2.1, 2.2, 2.3(a), 2.4(a); wire
geometry 6.1, 6.2(a); duality 5.2, failure of the rule 8.1, 8.2(a); existence 9.1, 9.2(a) with 3.1,
9.3(b), 9.3(c). Not statable and named in the module docstring with the missing carrier (grouping of
legs): 1.1, 1.2(b), 3.3 with 9.2(b) as a whole, 8.4(d). None of the 15 theorems restates a
definition, follows from a pinned lemma or mirrors a Check.

Dependency check of the README against the merge order:

```
depcheck: 39 roadmaps, 145 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 54 of 54. Targets read: 29 of 29, every line of the README and of the Lean file.
- Round 1 remarks verified: 13 of 13 repaired.
- Routes recomputed in full this round: 1.2, 1.3, 2.3, 2.4, 3.3 (steps 1–4), 4.1, 5.1 (step 4),
  5.3, 5.4 (steps 1–6), 6.2 (steps 1–4), 7.1 (steps 1–2), 9.1 (generality), 9.2 (steps 1–3).
- Checks tested: 16 recomputed (1.3 forced values, 2.2 one point, 2.3 weights, 3.3 wires growing
  with p, 4.1 the three, 5.2 the instance of (i), 5.3 the square, 6.1 both, 7.1 the counts and the
  lines, 8.1 nearness, 8.4 the rectangle, 9.0 overhead, 9.1 one point, 9.3 half the distance); the
  others were read against their sections; none false, none vacuous.
- Locators: the 9 into ATG, ACT, OAI26 and FritzVS2 found again at their theorem numbers; in
  OAI26lib, Kirsz.lean, Grid.lean (`neighbor`, `Line.len`, `integrate`), Laws.lean
  (`Tx.ordinary_sum`, `IsPrice.sum_nonzero`, `IsPrice.star_price`), Trajectory.lean (`Basket`,
  `Basket.price_le`), Flat/Profile.lean (`Profile`, `overhead`, `Good`, `Tight`) and Flat/Upgrade.lean
  (`Profile.Tight.overhead`, which states overhead s = width s) opened and compared with 6.2, 7.1,
  5.4, 8.2 and 9.0.
- Pinned declarations found by name and file: `exists_extension_of_le_sublinear`, `riesz_extension`,
  `InnerProductSpace.ofNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue`,
  `Matrix.kroneckerPi`, `TauCeti.CoordTensor.tensorRank`, `TauCeti.GlobalNumberFields.normAbs`,
  `TauCeti.softMaximum`, `TauCeti.intrinsicVolume`,
  `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.
- Sibling citations checked: 16 rows above; every cited section exists. Ownership: the scope lists
  of ArithmeticTensorPrices (main) and SpectralPointsOfPlacedTensors (open head) still say what the
  Scope section here reports; no other open roadmap among those given, and no roadmap on main, states
  the objects of Layers 1–9. Board packages other than this one were not opened.
- Policy: the pull request changes only the package folder; `additions.json` is empty; no gap, no
  `set_option`, no `lemma`, no pull-request number, process narrative or machine path in the README
  or the Lean file.

Source independence: 6 passages compared with 2 sources (6.2 step 4 with the header of Kirsz.lean; 7.1 steps 1–2 with the header of Grid.lean; 5.4 step 3 with the header of Laws.lean; 8.2 step 3 on baskets with the comments of Trajectory.lean; the definition of profiles in 9.0 with Flat/Profile.lean, all of OAI26lib; the statement of 5.1 with ATG Lemma 5.2), none shared beyond three consecutive words; largest share OAI26lib, a locator in each of the 29 sections; contents compared with the folder tree of OAI26lib: independent (Layers 1, 2, 8 and 9 draw on several folders, and the order, implications before existence, is forced by the needs lines of 8.2, 9.0 and 9.2).

Research link: The headline targets are the existence and geometry statements that OpenAI's unrefereed 2026 manuscripts OAI26 (Theorems 1.1–1.2) and ACT (Theorem A.1) claim for Strassen's asymptotic spectrum of tensors, proved in the library OAI26lib; Fritz (2021), Theorem 2.4, is a published duality of the shape of 5.2. Rests on the README's sources and the texts read.

## Not verifiable

- That OAI26lib builds: modules were read, not compiled.
- The steps the Route detail lines leave to the library in 2.1, 2.2, 3.1, 4.2, 7.1 (steps 3–4), 7.2,
  8.3(b), 8.4 and 9.0 (steps 3–8), and the inputs (a)–(e) of 8.1: their statements were compared
  with the modules in round 1; their proofs were not followed.
- The claim in step 1 of 6.2 that a sector spans the image of a triangle of a seminormed plane: it is
  attributed to WireGeometry/Comparison.lean, which I did not read line by line; the steps that use
  it were recomputed.
- Printed page numbers of the four manuscripts were taken from round 1; this round found the
  theorems at the same positions of the texts.

## Source issues

- none

## For the human reviewers

- Scope: every section takes its locator from OAI26lib, a machine-written unrefereed library, beside three unrefereed manuscripts of the same author (`sources.toml`: OAI26lib, ATG, ACT, OAI26); no refereed source states 8.1, 9.1 or 9.2.
- Scope: inputs (a)–(e) of 8.1, on which Layers 8–9 rest, have locators and no route (README, Conventions, "Sources and route detail").
- Licence: `CrossingRule`, `SatisfiesCrossingInequality`, `IsWireMetricClass`, `HasHeightProperty` and `IsGeometricPrice.placewise_choice` follow declarations of openai/math (Diagonal/PatchCrossing.lean, WireGeometry/Defs.lean, ThermalPrice/Height.lean, ABC/HeightPrice/Spec.lean); `sources.toml` records Apache-2.0.
- Not tested: OAI26lib has no table of contents and was not compiled; the arrangement was compared with its folders only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0f2d1d181abbfa621d704b133628dbd3e4bea8e", "job": "RT-ArithmeticTensorPricesPartII~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
