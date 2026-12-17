<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7804627702 -->
Red team round 2 pass a (claude) of b0f2d1d

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (OAI26lib: the module headers and statements of WireGeometry/Kirsz.lean, Robust/Grid.lean, Price/Joint/Split.lean, ABC/Cost/UpperDefs.lean, ABC/HeightPrice/Spec.lean, Tropical/Separation.lean, WireGeometry/Defs.lean, ThermalPrice/Height.lean, Flat/Profile.lean, Tropical/Laws.lean, Price/Defs.lean, Price/Global.lean), none shared beyond a three-word technical term ("the folding cost", 1.1); the wording of ATG, ACT, OAI26 and FritzVS2 was not compared again (their locators were reopened, the README text citing them is unchanged since round 1); largest share OAI26lib, a locator in each of the 29 sections; contents compared with the folder tree and import order of OAI26lib: independent (the library builds Tensor, then Schanuel, then ExtendedRiemannHypothesis/Price; the README puts the implications of Layers 1–4 first and the existence statements last, an order its needs lines 9.2 → 2.1, 2.2, 3.1, 3.3, 4.3 and 9.0 → 8.4 → 8.3 → 7.2, 8.2 → 8.1 force).

**Research link:** The headline targets are stated in OpenAI's unrefereed 2026 manuscripts OAI26 (Theorems 1.1, 1.2), ATG and ACT (Theorem A.1) and proved in the Lean library OAI26lib; they extend Strassen's asymptotic spectrum of tensors (AsymptoticSpectra 1.2). Fritz (2021), Theorem 2.4, is the one published analogue (5.2). Rests on the README's sources, which I read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison by which step 3 of 5.4 proves the sum law of (b) is false: the ray of a sum is not below the union of the rays of the summands times the star

   The Route detail line of 5.4 says the route is written in full, so an implementer will try to prove
   the comparison that step 3 (line 511) states: "A sum Σ_i T_i is a restriction of the product of the
   union of the rays of the T_i with the star at a of #I-valued wires … the union contributes the
   maximum". With the README's definitions (5.2: (x ∨ y)(n) = x(n) ∪ y(n), and x ≤ y asks every tensor
   of x(n) to be a sum of at most 2^⌊n/d⌋ restrictions of tensors of y(n)), this says that
   (Σ_i T_i)^⊗n is such a sum of restrictions of the tensors T_i^⊗n ⊗ σ^⊗n, σ the star (in the strict
   mode of (b), where closeness is equality). It is not.
   Take sites a, b, c, d, q = 18, and of one format (dimensions q, q², q at b, c, d)
   T₁ = Σ_i e_i ⊗ e_(i,1) ⊗ e_1, a wire b–c, and T₂ = Σ_j e_1 ⊗ e_(1,j) ⊗ e_j, a wire c–d. Killing e_1
   at b in the first n/2 factors and at d in the last n/2 restricts (T₁ + T₂)^⊗n to
   X = E_bc(Q) ⊗ E_cd(Q) with Q = 17^(n/2), of rank Q² across c | bd. A restriction of T₁^⊗n ⊗ σ^⊗n
   has rank at most 2^n across d | abc (only the star reaches d), hence at most 2^n·Q across c | bd in
   the format of X; likewise for T₂ across b. So m such terms give rank at most m·2^n·Q, and
   Q² = 17^(n/2)·Q > 2^(n/d)·2^n·Q for every d ≥ 1, since √17 > 4. The mixed words
   T₁^⊗k ⊗ T₂^⊗(n−k) are what the union lacks. The inequality of (b) itself is true, and the library
   proves it through another trajectory: `Tx.ordinary_sum` compares the ray with the trajectory of the
   basket of the summands (weights 1) times the ray of the star, and `IsPrice.sum_nonzero` takes the
   maximum from `Basket.price_le` (OAI26lib, Transcendence/Tensor/Tropical/Laws.lean, lines 153–165
   and 226–241 of its text). Smallest repair, in step 3: replace "the union of the rays of the T_i" by
   the trajectory B of the basket of the T_i with weights 1 (the products ⊗_i T_i^⊗(n_i) with
   Σ n_i ≤ n; the definition now stands in step 3 of 8.2 and would move to 5.2 or 5.4); say that the
   #I^n words of (Σ_i T_i)^⊗n, grouped by the number of occurrences of each letter, give at most
   (n + 1)^(#I) sums, each a restriction of one tensor of B(n) times the n-th power of the star, which
   carries the word to every leg; and that a trajectory functional is at most max_i w(ray of T_i) on B
   (library: Basket.price_le). On the instance above the mixed word T₁^⊗(n/2) ⊗ T₂^⊗(n/2) is a tensor
   of B(n), and the comparison holds.

2. **F02** (P2) The R² upward triangles of step 1 of 7.1 do not tile the R-by-R parallelogram

   Step 1 of 7.1 (line 632) says "Take the R² upward triangles {(a, b), (a + 1, b), (a + 1, b + 1)}
   with 0 ≤ a, b < R, which tile an R-by-R parallelogram". They cover half of it: each has half the
   area of a unit cell, and the cell [a, a + 1] × [b, b + 1] is the upward triangle together with the
   downward triangle {(a, b), (a, b + 1), (a + 1, b + 1)} across its diagonal side. For R = 1 the one
   upward triangle is half of the one cell. The counts that follow (R² + 2R downward triangles, 4R − 1
   lines, 3R² sides) are correct and do not use the sentence. Replace "which tile" by "of" (the R²
   upward triangles of an R-by-R parallelogram), or add "together with the R² downward triangles across
   their diagonal sides".

Two findings (S01, S02), both false sentences inside proof routes; no stated result and no Lean
statement was found false. One format note and one question. Every finding of round 1 is repaired
at this head; one of the two new findings (S02) stands in a passage the repair rewrote.

Source independence: 12 passages compared with 1 source (OAI26lib: the module headers and statements of WireGeometry/Kirsz.lean, Robust/Grid.lean, Price/Joint/Split.lean, ABC/Cost/UpperDefs.lean, ABC/HeightPrice/Spec.lean, Tropical/Separation.lean, WireGeometry/Defs.lean, ThermalPrice/Height.lean, Flat/Profile.lean, Tropical/Laws.lean, Price/Defs.lean, Price/Global.lean), none shared beyond a three-word technical term ("the folding cost", 1.1); the wording of ATG, ACT, OAI26 and FritzVS2 was not compared again (their locators were reopened, the README text citing them is unchanged since round 1); largest share OAI26lib, a locator in each of the 29 sections; contents compared with the folder tree and import order of OAI26lib: independent (the library builds Tensor, then Schanuel, then ExtendedRiemannHypothesis/Price; the README puts the implications of Layers 1–4 first and the existence statements last, an order its needs lines 9.2 → 2.1, 2.2, 3.1, 3.3, 4.3 and 9.0 → 8.4 → 8.3 → 7.2, 8.2 → 8.1 force).

Research link: The headline targets are stated in OpenAI's unrefereed 2026 manuscripts OAI26 (Theorems 1.1, 1.2), ATG and ACT (Theorem A.1) and proved in the Lean library OAI26lib; they extend Strassen's asymptotic spectrum of tensors (AsymptoticSpectra 1.2). Fritz (2021), Theorem 2.4, is the one published analogue (5.2). Rests on the README's sources, which I read.

## Round 1: repairs verified

Each item was reopened at this head.

- **Pass a, F01 (P2, two outlines followed the library's commentary): repaired.** 6.2 step 4 now
  reads "A candidate is a pair (x, e) of a point x ∈ E and a function e … Call a ∈ I binding when
  e(∗, a) = ‖x − p(a)‖ …", and 7.1 steps 1–2 give coordinates, "one rule at each side" and the
  integration "from z". Set beside the headers of WireGeometry/Kirsz.lean (lines 15–22 of its text)
  and Robust/Grid.lean (lines 23–38), no sentence runs parallel and no run of four words is shared.
  I recomputed step 4 (the CN inequality at a binding site with
  ‖(1 − λ)x + λy − z‖² = (1 − λ)‖x − z‖² + λ‖y − z‖² − λ(1 − λ)‖x − y‖² gives a candidate at
  (1 − λ)x + λ·p(a)) and step 2 of 7.1 (the three sign cases of the integration from z = (0, −R)).
  The rewrite of 7.1 step 1 introduced the slip of S02.
- **Pass a, C01 (undefined terms): repaired.** "Say that the plane lies in 𝒞 when …", "A sector at
  o ∈ X is a pair of geodesic segments from o …", "An input is constant when the three values of
  each upward triangle agree."
- **Pass a, C02 (summary said every route is written): repaired.** "Every statement has a route
  here, in full or in outline as its Route detail line says, except the five inputs …".
- **Pass a, C03 (Σ_(w|v) n_w = n_v attributed to GlobalNumberFields): repaired.** Step 3 of 2.3
  cites "ArithmeticTensorPrices 2.2, read at an element x of K with |x|_v ≠ 1"; that section states
  Σ_(w|v) n_w·log₂|x|_w = n_v·log₂|x|_v (opened on main).
- **Pass a, C04 (5.4(a) on one site): repaired.** "(a) If S has at least two sites, then …", and
  the same clause in (e).
- **Pass a, N01 and pass b, N01 (contract lines): repaired.** The Mathlib line names
  `exists_extension_of_le_sublinear`, `LinearPMap` and says of `riesz_extension` "the route does
  not use it"; the SpectralPointsOfPlacedTensors line opens with "1.1, 1.3 the grouping of legs and
  placed tensors (Conventions)".
- **Pass a, N02 and pass b, C04 (reason for 9.2(c)): repaired.** "The first sentence of (c) is not
  restated, being a composition of stated theorems: …".
- **Pass a, N03 (universe): repaired.** The conclusion quantifies `∀ (K : Type*) [Field K]
  [NumberField K] (ι : K →+* A)`.
- **Pass b, C01 (4.1 "by the same route"): repaired.** "proved there by applying Mathlib
  `riesz_extension` to a cone of bounded functions. The route below uses instead the sublinear form
  …".
- **Pass b, C02 (2.3(a) uses no law of H): repaired.** 2.3(a) reads "H any function from placed
  tensors … the route uses no law of H", and `ProductFormulaAt.comp` has no `hH`. Recomputed: for
  ℚ ⊂ ℚ(i) and v = 5 with P_w − H = −3, 1 at the two places, 1·1 ≥ (−3 + 1)/2; if H(ιT) = −∞ at a
  nonzero integral T the hypothesis fails for nonempty s (a sample has P ≤ H there and P finite),
  and for s = ∅ both sides read 0 ≤ t·arch(T).
- **Pass b, C03 (needs lines): repaired.** 1.2 lists SpectralPointsOfPlacedTensors 8.1; 2.2 and 3.2
  list ArithmeticTensorPrices 9.1; 5.1 lists 5.3(c); 8.2 lists 2.2 and 7.2; 9.0 lists 6.5. The
  Dependencies paragraphs agree.
- **Pass b, C05 (marked condition): repaired.** 6.2(b) states "a predicate C(i, d) on pairs … such
  that (1) … (2) … (3) … (4) …", which is `Constraint` of WireGeometry/Defs.lean (holds, closed,
  pull, good, insert), and 8.2 step 3 checks (1)–(4) for its condition.

## N01 — 6.1 states the wire laws "on a finite set J" without the two parties that a price needs

The summary and `IsPrice.isBusemannConvex_and_crossingInequality` (`hJ : 2 ≤ Fintype.card J`) have
"at least two parties", as SpectralPointsOfPlacedTensors 4.1 does; the Prove line of 6.1 (line 536)
would read the same with those four words.

## Questions for the author

- 9.0, step 2 (line 845): "A tight profile has overhead V₁(s) on every finite s". The relay
  described there (add one site, split off one wire, three sites at their half-perimeter width)
  bounds the overhead from above. Where does the lower bound come from? On an equilateral triangle
  it says that the spectral point ρ^(1/overhead) gives the product of the three wires the value 4,
  which no relation among three-party tensors forces. Flat/Upgrade.lean states the identity
  (`Profile.Tight.overhead`, lines 2256–2258 of its text) and its proof ends with a `lower` and a
  `Chain.upper` step; I did not read the 2400 lines before them. One clause naming the mechanism
  of the lower bound would let a reader follow the step.

## Verified sound

Counts: 54 declarations of `Suggested.lean` read (15 theorems, 39 definitions and structures); 29
README sections read line by line, with the Conventions, scope and contracts; 10 locators into ATG,
ACT, OAI26 and FritzVS2 reopened (ATG Definition 5.1 and Lemma 5.2 on p. 12, Theorem 8.1 on p. 27;
ACT Theorem A.1 on p. 6, Lemma A.6 on p. 12; OAI26 Theorem 1.1 on p. 2, Theorem 1.2 on p. 3,
Theorems 3.1 and 4.3 announced on pp. 3–4; FritzVS2 Theorem 2.4 on p. 10) and some 45 declaration names
found in 18 OAI26lib modules; 62 of the 66 Checks recomputed (not: the remark on algebraic A in
2.4, the value 0.293 of the sweep of 6.1, the Gaussian elimination of 7.1, the rank bound of the
second Check of 7.2); the citations of other roadmaps resolved again, section by section (the 40 rows of the table below).

**Library statements against the README.** `WireLaws`, `Family`, `Constraint`,
`MetricResults.extend` and `MetricResults.plane` (WireGeometry/Defs.lean) are 6.1, the hypotheses of
6.2, the marked condition, 6.2(b) and 6.2(a), with the same quantifiers and the same two bounds of
the crossing inequality. `Compatible`, `IsPrice`, `weak_separate`, `iterates`, `extend`,
`extend_image` and `extend_move` (Tropical/Separation.lean) are the compatible preorders, tropical
prices and (i)–(iv) of 5.2; I rederived the second part of (i) (i = k + 1, j = 2(k + 1)) and the
case of (ii) with no positive assignment. `Menu` (ABC/HeightPrice/Spec.lean) has the constants 16,
1/8, 10, 1/2, 300 of 3.1, with absolute values extending those of ℚ_p and a weighted mean.
`UpperPrice`, `HasMid`, `Recovers`, `Recovery` (ABC/Cost/UpperDefs.lean) are 3.2 and 3.3; the scalar
1 at budget 0 is the library's rule `tpi` on the empty family. `Height` and `DyadicNormBound`
(ThermalPrice/Height.lean) are the height property of 9.0 and `HasHeightProperty`, in nats.
`Profile`, `Good`, `Tight` (Flat/Profile.lean) are the profiles of 9.0, with tightness asked on
pairs only. `Price.real_between` (Price/Joint/Split.lean) is 1.1 for a price at any width function
on any site type, so the generality of 1.1 is the library's.

**Mathematics recomputed.** 1.2 steps 2–3; 1.3 steps 1–3 and the rates 0.415, 0.152, 0.0177; 2.3
steps 2–3; 2.4 steps 1, 2, 4, 5; the lift comparison behind (mid) and (recover) of 3.3 (two lifts
differ by a lift of 0 with at most p^D entries, of cost at most −wD·ln p + V₁(S)·D·ln p ≤ 0); 4.1
steps 1–3; the bounds of 5.1 steps 1, 2, 4; 5.2 steps 3, 5, 6; 5.3 steps 2–3; 5.4 steps 1, 2, 4, 5
(step 3: S01); 6.2 steps 1–4; 7.1 steps 1–2; 8.1 steps 1–3; the marked condition of 8.2 step 3; the
margins of 8.4 step 4; 9.0 steps 1, 2 (except the overhead identity), 4; the descent of 9.1 from
K(i); 9.2 steps 1–5; 9.3 step 2. The Gaussian width of the Conventions: √(2π)·E|g|·(mean of the
support function) = π·(mean), which is ‖a − b‖ on a pair and half the perimeter in general.

**6.1 against the known spectral points.** Random search (12 metrics on 7 points, 40000 instances
each, t, u ∈ [e⁻², e²]): least relative slack of the crossing inequality 0 on the star metrics
θ_a + θ_b (the wire values of Strassen's support functionals, SpectralPointsOfPlacedTensors 9.3), 0
(to rounding, −3·10⁻¹⁶) on random tree metrics, 0 on Euclidean planar sets, and −0.017 on ℓ¹ planar
sets. Busemann convexity fails on the ℓ¹ square (a = a′, b = b′ opposite corners, z, z′ the other
two, t = 1/2: 2 ≤ 0); the sum of two cut prices, which has that wire pseudometric, is not a price
(its sum constant fails), so this is no counterexample.

**Elaborated signatures.** No Lean was run (the pass is read-only). I compared the elaborated type
of each of the 54 declarations with its README statement. Six
lose section binders their types do not mention (`pad`, `moveSites`: `[Field K]`; `archNorm`,
`HasArchObstruction`: `[NumberField K]`; `IsZeroOne`, `IsWireMetricClass.dist_mem`: `[Fintype J]
[DecidableEq J]`); none is a hypothesis of the README statement, and `dist_mem` carries its own
`[Finite J] [Nonempty J]`. `ProductFormulaAt.comp` and
`exists_isGeometricPrice_forall_productFormulaAt` have the types the repair describes. Nothing
changed.

**Headline theorems and padding.** The four headline groups are stated: 2.1, 2.2, 2.3(a), 2.4(a);
6.1, 6.2(a); 5.2, 8.1, 8.2(a); 9.1, 9.2(a) with 3.1, 9.3(b), 9.3(c). The module docstring names what
is not statable (1.1, 1.2(b), 3.3 and with it 9.2(b) as a whole, 8.4(d)) and why. No declaration
follows from a pinned lemma, restates a definition or mirrors a Check. No `lemma`, `set_option`,
`#eval`, bare `import Mathlib`, pull-request number or machine path in either file.

**Pinned declarations** (found at the pins, in the files the contracts name):
`exists_extension_of_le_sublinear`, `riesz_extension`, `LinearPMap`, `InnerProductSpace.ofNorm`,
`Polynomial.gaussNorm`, `gaussNorm_mul`, `gaussNorm_isAbsoluteValue`, `LinearEquiv.smulOfNeZero`,
`TauCeti.CoordTensor` with `restrictLE` and `tensorRank`, `TauCeti.asymptoticSpectrum`,
`TauCeti.softMaximum`, `Matrix.kroneckerPi`, `TauCeti.GlobalNumberFields.normAbs`,
`TauCeti.intrinsicVolume`, `TauCeti.IsCATZeroSpace`,
`TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. `normAbs_inr` gives
w(x)^(mult w/[K : ℚ]) at an infinite place, so `hY` of `IsGeometricPrice.placewise_choice` reads
|·|_v ≤ e^(a_v) with β_v = n_v·a_v at infinite places as at finite ones.

**Dependency check.** Output of the prescribed command:

```
depcheck: 39 roadmaps, 145 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. The package adds nothing to a supplier (`additions.json` is empty)
and states no gap.

**Ownership.** ArithmeticTensorPrices (main) lists ten items as treated in this roadmap and each has
its section here; the one deviation (modular functionals for modular prices) is stated.
SpectralPointsOfPlacedTensors (open, earlier in the merge order) lists convexity of prices along
segments, the shifted crossing decomposition, the tensor-free metric theorem and invariance under
field extension as owned by no roadmap; 6.1, 6.2 and 2.4(b) take them, and the scope section says so
for the first three. The open roadmap pull requests I could read and the roadmaps on main
state none of the objects of Layers 1–9 (searched by object: trajectory functionals, dual-test
prices, profiles, crossing inequality, residue recovery, placewise choice). No fully qualified name
is shared with another roadmap's Lean file (the namespaces differ).

### Citations of other roadmaps

"ATP" is ArithmeticTensorPrices (main), "SPPT" SpectralPointsOfPlacedTensors (open head 4b144f0).
Every cited heading was found; "opened" means the statement was read this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ATP 8.1–8.4, 9.1, 9.2 | yes | yes | 8.3, 8.4, 9.1, 9.2 opened |
| 1.1 | SPPT 1.2, 1.4 | yes | yes | opened |
| 1.2 | ATP 8.5, 9.1, 9.2(c) | yes | yes | opened |
| 1.2 | SPPT 8.1 | yes | yes | W({a, b}) = ‖a − b‖, opened |
| 1.3 | ATP 8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | Check: 10.2(a) opened |
| 2.1 | ATP 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | 2.1, 2.3, 2.5, 11.1 opened |
| 2.2 | SPPT 6.1–6.4 | yes | yes | 6.1, 6.4 (R10) opened; 6.2, 6.3 opened |
| 2.2 | ATP 8.3–8.5, 9.1, 9.2, 11.1, 12.1 | yes | yes | 12.1: sign and the factor t of arch as used |
| 2.3 | ATP 2.1, 2.2, 12.1 | yes | yes | 2.2 states the identity of step 3 |
| 2.3 | SubspaceTheorem 0.1 | yes | yes | absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | yes (Completed) | yes | places and local absolute values |
| 2.4 | ATP 8.3–8.5, 9.1, 9.3(a), 12.1 | yes | yes | 9.3(a): 0 ≤ F ≤ W(S)·log₂ R_S(T) at any width |
| 2.4 | AsymptoticSpectra 3.1 | yes | yes | tensor rank |
| 3.1 | ATP 2.1–2.5, 9.2, 11.1 | yes | yes | |
| 3.2 | ATP 8.5, 9.1, 9.2; SPPT 1.2, 1.4 | yes | yes | |
| 3.3 | ATP 8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | 12.3 opened: its hypothesis is the product formula at T |
| 4.2 | ATP 8.1, 8.3, 8.4, 9.2 | yes | yes | |
| 4.3 | ATP 2.1, 2.2, 8.3, 8.4, 9.2, 12.1 | yes | yes | |
| 5.1 | ATP 3.1, 4.1, 4.2, 5.3(c) | yes | yes | 4.1 says transitivity is not stated there |
| 5.1 | SPPT 1.4 | yes | yes | |
| 5.2 | ATP 3.1, 4.1, 4.2; SPPT 1.2, 1.4, 4.1 | yes | yes | 4.2: flattening ranks are modular prices |
| 5.3 | SPPT 2.2, 4.3, 9.1, 9.2 | yes | yes | 2.2: strict inequality at every spectral point gives k with X^⊗m ≤ k·Y^⊗m |
| 5.3 | ATP 4.1, 4.2, 5.1–5.3 | yes | yes | 5.1, 5.2, 5.3(c) opened |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | yes | yes | |
| 5.4 | ATP 3.1, 4.1, 5.1; SPPT 1.2, 1.4, 9.1 | yes | yes | |
| 6.1 | SPPT 1.2, 1.4, 4.1–4.4, 5.1 | yes | yes | 4.1–4.4, 5.1 opened |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | CN inequality, Busemann convexity, normed spaces |
| 7.1 | SPPT 1.2, 1.4, 6.1–6.5; ATP 3.1 | yes | yes | 6.5: L/2 is a width of a closed path |
| 7.2 | SPPT 6.1; ATP 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | 3.3, 7.1, 7.3 opened |
| 8.1 | ATP 3.1, 5.1–5.3; SPPT 9.1 | yes | yes | Check: ATP 5.2(a) opened |
| 8.2 | ATP 7.1–7.3; SPPT 6.1 | yes | yes | Check: SPPT 9.3 opened |
| 8.3 | SPPT 3.1, 6.1; ATP 1.1–1.5 | yes | yes | 1.5 mesh separation opened |
| 8.4 | ATP 1.1–1.5, 3.1; SPPT 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.0 | ATP 2.1–2.5, 8.1, 8.3–8.5 | yes | yes | |
| 9.0 | SPPT 1.2, 1.4, 6.1, 6.5, 8.1 | yes | yes | 8.1: W of three points is half the perimeter |
| 9.1 | ATP 2.1, 8.5 | yes | yes | |
| 9.2 | ATP 8.5, 9.2, 11.1 | yes | yes | 11.1: the obstruction "at all rates" |
| 9.3 | SPPT 2.2, 4.1–4.4, 5.1, 9.2 | yes | yes | 9.2 opened |
| 9.3 | ATP 9.3 | yes | yes | (b)–(d) opened |
| Scope | ContinuumRandomTrees 1.3 | yes | yes | the four-point condition, named as not restated |

### Lean declarations: context and instances

| declaration | section, variables and instances in scope | README | instances tried and values on each side | result |
|---|---|---|---|---|
| `IsLocalPrice.map_addRight` | none; own A field, E real normed, `[DecidableEq E]` | 1.2(a) | wire: ‖(a + c) − (b + c)‖·log₂ q on both sides; cut price across {p₁ < 0}, a = (−1, 0), b = (1, 0), c = (2, 0): g against 0, excluded by `hW`; moving a leg to an occupied site is a restriction of T ⊗ E_ab(q) in the grouped encoding, so the route applies to the Lean carrier | true as typed |
| `IsLocalPrice.heightInequality_of_hasArchObstruction` | Predicates: K number field, X, `[DecidableEq X]` | 2.1 | s = ∅: 0 ≤ arch(T), true for integral T; T = 3 over ℚ, s = {3}: β₃ ≥ −1.585 and conclusion β₃ + 1.585 ≥ 0; k = 0 in the obstruction: E = 0, Z = 1 always | true |
| `IsGeometricPrice.productFormulaAt` | ProductFormula: K number field; `[DecidableEq K]` | 2.2 | T = 30 on one point: −4.907 + 4.907 = 0; wire of length 3, q = 4: 6 = 6 | true |
| `ProductFormulaAt.comp` | same; A, F | 2.3(a) | ℚ ⊂ ℚ(i), v = 5: 1 ≥ −1; H(ιT) = −∞: hypothesis false for s ≠ ∅, both sides 0 ≤ t·arch for s = ∅ | true for every H |
| `exists_isGeometricPrice_forall_productFormulaAt` | Limits, no variables | 2.4(a) | A = ℚ: only ℚ embeds; three points: 0 ≤ H_F(Δ_S(q)) ≤ V₁(S)·log₂ q | true |
| `IsGeometricPrice.placewise_choice` | PlacewiseChoice: K number field | 3.1 | ζ = 1, h = 16: #X ≤ 7.389; one point, all Y_v = 0: 0 ≤ −8 forces T = 0, left side ⊥; a dimension 0: log 0 = 0, T zero | true; constants are `Menu`'s |
| `dyadicLE_iff_forall_isModularFunctional` | Comparison: J finite | 5.2 | I₂ against ⟨1⟩ on two parties: 1 > 0 and ⪯₂ fails; ℕ with max: λ = 1 separates 3 from 2 | consistent both ways |
| `IsPrice.isBusemannConvex_and_crossingInequality` | WireGeometry: K field, J finite; `hJ` | 6.1 | d(a, a) = H of an all-ones vector = 0; star, tree, Euclidean: slack 0; ℓ¹: −0.017 and Busemann 2 ≤ 0 fails | consistent |
| `IsWireMetricClass.dist_mem` | same; own `[Finite J] [Nonempty J]` | 6.2(a) | Euclidean-embeddable classes: hypothesis and conclusion hold; tree metrics and line metrics: `hnt` fails; rescaled subsets of a hyperbolic plane: closure contains the plane | no counterexample; `MetricResults.plane` |
| `not_crossingRule` | FourParties | 8.1 | A = 0: every number is 0-close to 0, the rule holds, so the failure needs A ≥ 1; D = 1: 2^w terms, C = 1 | negation of ATP 5.1 as typed |
| `exists_isModularFunctional_not_treeLike` | same | 8.2(a) | cut functional {1, 2}: 2, 0, 2, no violation; x = y: triangle inequality | true given 8.1, 5.3(a) |
| `exists_isGeometricPrice_hasHeightProperty` | HeightProperty: K number field | 9.1 | I₂ at distance 1 over ℚ: a = −1, b = 1/2: (i) fails (rank 2^n > 2^(n(1−δ))); a = 1, b = −2: (ii) fails (rank mod 2); 2·I₂: needs a ≥ 3/2, b ≥ −1, sum 1/2 ≥ 0 | consistent |
| `exists_isGeometricPrice_hasArchObstruction` | same; `[DecidableEq K]` | 9.2(a) | T = m ∈ ℤ on one point: Z = 0, \|m^k\| ≤ 2^(−αk) false; a_τ = −α, b = 0: Σ = −α[K : ℚ] < 0 | consistent |
| `exists_priceSystem_sharedBitPrice_eq` | PriceSystems | 9.3(b) | ∅ and a point: 0 = 0; pair: dist = V₁; equilateral triangle: the spectral point gives the three wires the product 4 = 2^(3/1.5) | true given 9.1, 2.4(b) |
| `not_hasCheapResolutions` | same | 9.3(c) | D = 1 holds; a spectral point with gap g forces m ≥ 2^(wg) terms | true given 9.3(b) |
| carriers, predicates, `IsSample`, `ProductFormulaAt`, `DyadicLE`, `IsModularFunctional`, `IsPrice`, `IsWireMetricClass`, `CrossingRule`, `HasHeightProperty`, `PriceSystem`, `HasCheapResolutions` and the other 27 definitions | their sections | Conventions; ATP; SPPT | block family on a padded site of dimension 1: not a block family, so `map_sum` and `map_pad` agree (I₂ padded to three sites keeps W({a, b})); soft_w of the empty family ⊥; `squareTensor u v` has u bits on 0–1, 2–3 and v bits on 1–2, 3–0, as ATP 5.1 | agree with the owners' text |

### README targets: instances and values

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 | cut width, 0 < t < 1; ℓ¹ midpoints z = (1, 0), z′ = (0, 1) of (0, 0), (1, 1) | hypothesis forces all legs on one side; would give 2·log₂ q ≤ 0, so no local price has an ℓ¹ pair width, in line with 6.1 | no counterexample | none |
| 1.2, 1.3 | steps 2–3; diag(1, 3), diag(1, 4), j onto 𝔽₂ | t‖x_i − c/t‖; 0.415, 0.152, 0.0177; 1; −1.585/a | hold | none |
| 2.1–2.4 | as in the table above; 2.4(b) on a finitely generated subfield | bounds of step 2 for H∘σ_F | hold | none |
| 3.2, 3.3 | sets {T = 0 or b ≥ 0}, {T = 0 or b ≥ 1}; p = 101 | first is a one-sided price, second fails at the scalar 1; −18.461 + 18.421 < 0, +13.806 at t = 1 | hold | none |
| 4.1–4.3 | Ω = {1, 2}; monomial; one point | point mass; equality; product formula with c(σ) ≥ ln Σ\|σ(T_x)\| | hold | none |
| 5.1 | step 2 | 2^((ε/2 − c − 2)n) ≤ 2^(−(c+1)n) for ε ≤ 2; z·2^N·j ∈ 2^(cn)ℤ | holds | none |
| 5.2 (i)–(iv) | ℕ with max; k = 0 in the iteration | x^(2m) ≼ y^(2m)·u ≼ y^(2m)·u² | hold; library statements agree | none |
| 5.3 | counts | K₀^r·(2(k+1))^(mr) ≤ 2^(kmr/D); cm ≥ Aw | holds | none |
| 5.4(b), step 3 | T₁ = E_bc(18), T₂ = E_cd(18) | Q² against 2^(n/d)·2^n·Q | the comparison fails; the inequality of (b) holds | S01 |
| 5.4(d) | t = 1/4, d = 2 | r = t·d on E_a∗; 1/2 + 3/2 = 2 | holds | none |
| 6.1, 6.2 | Checks; steps 2–4 of 6.2 | 6 > 5.236; 4.243 ≤ 5.236; CN right side < d(o, z)²; case bounds d(x, w) + d(y, z), d(x, z) + d(y, w) | hold | none |
| 7.1 | R = 1, …, 6; z = (0, −R) | 3, 12, …, 108 sides; 3, 11, …, 83 unknowns; 4R − 1 lines; the three sign cases | counts and integration hold; "tile" does not | S02 |
| 7.2, 8.1–8.3 | w = 0; nearness; θ = 1.5·10⁻⁶ | \|1 − 2z\| ≥ 1; 0.4899 ≤ 0.5; 2^(10⁸n) | hold | none |
| 8.4 | rectangle 3 by 4 | 10, 8, 6; 8.875n ≤ 9n; 396 < 400 | holds | none |
| 9.0–9.3 | three corners; wire; scalar; W-tensor; unit square | 1.707; 3.606 ≤ 5; Σ(a_σ + b) ≥ 0; ‖U_ε‖ ≤ 2.415; 1.414 > 1 | hold | question on the overhead identity |

## Not verifiable

- The truth of the inputs (a)–(e) of 8.1 and of the steps that the Route detail lines of 2.1, 2.2,
  3.1, 4.2, 4.3, 6.1, 6.2 (steps 1–3), 7.1 (steps 3–4), 7.2, 8.3(b), 8.4 and 9.0 leave to OAI26lib.
  The statements and named declarations are in the modules; the library was not built, so whether
  it is free of `sorry` and of added axioms at commit d8a83e9 is not checked.
- The overhead identity of 9.0 step 2 (question above) and the crossing inequality of 6.1 beyond the
  numerical test on star, tree and Euclidean metrics.
- Of the modules the README cites, 18 were opened this round; the definitions of 8.1 (soups, kits,
  compression) were not set beside their modules again.
- The wording of ATG, ACT, OAI26 and FritzVS2 against the README beyond their locators.

## Source issues

- none

## For the human reviewers

- Scope: every statement rests on OAI26lib (machine-written Lean, commit d8a83e9) and three unrefereed 2026 OpenAI manuscripts; FritzVS2 is a lead only. No refereed source states 6.1, 8.1 or 9.1–9.3.
- Scope: 8.1 is proved here only from five inputs stated with locators (README lines 699–703), with scale constants 10^5000 and 10^1200; 8.2–9.3 rest on it. 9.3(a) asserts a spectral point on four parties with a non-tree wire pseudometric.
- Licence: OAI26lib and the manuscripts are in the repository openai/math, recorded in `sources.toml` as Apache-2.0 and as an author's page; the host's class was asserted, not known to the sources service.
- Licence: `SatisfiesCrossingInequality`, `IsBusemannConvex`, `IsWireMetricClass` and `IsWireMetricClass.dist_mem` have the shape, field by field, of `WireLaws`, `Family` and `MetricResults.plane` in OAI26lib WireGeometry/Defs.lean; `HasHeightProperty` that of `Height` in ThermalPrice/Height.lean.
- Not tested: whether OAI26lib builds without `sorry` or added axioms; 18 of its cited modules were opened this round.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0f2d1d181abbfa621d704b133628dbd3e4bea8e", "job": "RT-ArithmeticTensorPricesPartII~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
