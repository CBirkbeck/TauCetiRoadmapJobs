<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7802035114 -->
Red team round 1 pass b (claude) of c5ce692

Verdict: accepted

**Source independence:** 15 passages compared with 5 sources (the routes of 1.1, 1.2, 2.1, 2.2, 3.2, 5.1, 6.2, 7.2, 8.1 and the statements of 4.3, 5.2, 8.1(a), 8.1 patch rule, 9.1, 9.3), none shared beyond four consecutive words; largest share OAI26lib, 38 of 48 locators; contents compared with OAI26lib's folder tree and import order: independent (Layers 1, 2, 8 and 9 each draw on several folders, and the layer order, implications before existence, is the reverse of the library's import order and is forced by the needs lines of 8.2, 9.0 and 9.2).

**Research link:** The headline targets are the existence and geometry statements that OpenAI's unrefereed 2026 preprints claim for Strassen's asymptotic spectrum of tensors (OAI26 Theorems 1.1–1.2, ACT Theorem A.1); 5.2 has the shape of Fritz (2021), Theorem 2.4. This rests on the README's source notes and the texts read; no refereed source states them.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1, P2). Five small corrections and one format note, none blocking. Four points for
the human reviewers at the end: the roadmap rests, statement by statement, on one unrefereed
machine-written library, and that is theirs to weigh.

## C01 — The minimax lemma 4.1 is not proved in the library "by the same route"

A reader who opens the locator of 4.1 expecting the sublinear functional p of the route finds
another proof and cannot match the two. In `packages/ArithmeticTensorPricesPartII/README.md`, 4.1
(line 323) says the lemma is "proved there by the same route" and that the extension theorem is
Mathlib `exists_extension_of_le_sublinear`. OAI26lib, Beal/Mean/Solve.lean (theorem `solve`) builds
a pointed cone of bounded functions and applies Mathlib `riesz_extension` to it; it never forms
p(f) = inf sup(f + c) and never calls `exists_extension_of_le_sublinear`. The route written in the
README is correct on its own (I checked p(1) ≤ 1, p(−1) = −1, p(−f) ≤ 0 for f ≥ 0, p(−c) ≤ 0 on the
cone, and subadditivity from the cone being closed under sums), so only the sentence is off.
Smallest change: "proved there through `riesz_extension` on a cone; the route here uses the
sublinear form". The supplier list already names both declarations.

## C02 — In 2.3(a) the hypothesis that H is a local price is not used

`ProductFormulaAt.comp` carries `hH : IsLocalPrice AbsoluteValue.trivial W H` and `[DecidableEq A]`
(Suggested.lean, lines 372–376), and the README states (a) for a local price. Steps 1–3 of the
route never use a law of H: a sample at (ι, t, w) is a sample at (ικ, t, v) because
u_w(ικ(x)) = |x|_v^t, the bound P ≤ H is the same clause, and the inequality follows from
Σ_(w|v) n_w = n_v by keeping the best w (I recomputed it: n_v·max_w(P_w − H) ≥ Σ_(w|v) n_w(P_w − H),
arch_F(κT) = arch_K(T)). So the statement holds for every function H. The hypothesis is the setting
of ArithmeticTensorPrices 12.1 and does no harm; the author may keep it as the setting and say so,
or drop it from the Lean signature.

## C03 — Four `*Needs:*` lines omit a section their text uses

None creates a cycle (2.2 needs nothing of Layers 5–8), but an implementer reading the needs lines
plans the wrong order. Step 3 of the route of 8.2 (line 739) applies "the route of the API of 2.2",
and 2.2 is not in the needs line of 8.2 (line 733) nor in the Dependencies of Layer 8. Step 1 of
2.2 (line 153) uses ArithmeticTensorPrices 9.1, absent from line 149. The statement of 1.2(a)
(line 71) cites SpectralPointsOfPlacedTensors 8.1, absent from line 76. Step 4 of 5.1 (line 416)
uses the device of ArithmeticTensorPrices 5.3(c), absent from line 409. Add the four items.

## C04 — 9.2 sends the reader to the Conventions for why (c) is not in the Lean file, and the Conventions give no reason for (c)

The Conventions ("Formal statements", line 39) explain four absences, all by the grouping of legs;
9.2(c) is not among them. Its first clause (one geometric price over every field of characteristic
0 algebraic over ℚ, with the product formula at every embedding of a number field) is the conclusion
of `exists_isGeometricPrice_forall_productFormulaAt` without its hypothesis, so it is statable with
the definitions already in the file, and it follows by composing `exists_isGeometricPrice_hasArchObstruction`,
`IsLocalPrice.heightInequality_of_hasArchObstruction`, `IsGeometricPrice.productFormulaAt` and that
theorem. Say in line 896 that (c) is the composition of those four statements (as the module
docstring does for the statable parts of (b)); stating it would also be fine.

## C05 — The hypothesis of 6.2(b) does not say what a "condition marked by a fixed set" is

In 6.2(b) (line 578), "a family of conditions on members marked by a fixed set, closed, stable under
pull-back and insertion of points" leaves the quantifiers to the reader, and 8.2 step 3 and 8.4 use
(b) with a marking. The library's form (OAI26lib, WireGeometry/Defs.lean, `Constraint`) is: for a
fixed set A, a predicate on pairs (a map i : A → I, a function d on I × I), closed in d for each i,
with C(f∘i, d) implying C(i, d pulled back along f), implying membership in 𝒞, and with insertion
keeping the marking; the extension along the injective f then satisfies C at f∘i. One sentence of
this kind makes (b) a statement.

## N01 — `riesz_extension` is listed for 4.1 in the Mathlib contracts although the route written there does not use it

Line 1003. With C01 applied it becomes the declaration the library's proof uses; say which of the
two the route needs.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 3.2, 5.1, 5.2, 5.4, 6.1, 7.1, 8.4, 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes, open head | yes | labels, wires, restriction calculus |
| 5.3, 9.3 | SpectralPointsOfPlacedTensors 2.2 | yes | yes | strict comparison gives k with X^⊗m ≤ k·Y^⊗m; hypotheses (≥ 2 parties, any field) cover the use |
| 8.3 | SpectralPointsOfPlacedTensors 3.1 | yes | yes | span lemma for symmetric powers |
| 5.2, 5.3, 6.1, 9.3 | SpectralPointsOfPlacedTensors 4.1–4.4 | yes | yes | price = monotone, additive, sum constant on nonzero tensors, J with ≥ 2 parties; `IsPrice` in the Lean file is identical to the one at that head |
| 6.1, 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | `PriceSystem`, `sharedBitPrice` identical to that head |
| 2.2, 7.1, 7.2, 8.2–8.4, 9.0 | SpectralPointsOfPlacedTensors 6.1–6.5 | yes | yes | supplies, upper price (infimum attained, nonempty by the format bound), (R10), half-perimeter width; `HasExactSupply`, `HasShortSupply`, `upperPrice` identical |
| 1.2, 8.4, 9.0 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁ on any real inner product space; `firstIntrinsicVolume` identical |
| 5.3, 5.4, 8.1, 8.2, 9.3 | SpectralPointsOfPlacedTensors 9.1–9.3 | yes | yes | crossing tensor, exact resolution over every commutative ring, four-point criterion, tripod; `HasCheapResolutions` identical |
| 8.3, 8.4 | ArithmeticTensorPrices 1.1–1.5 | yes, main | headings read; statements not opened beyond titles | transference, mesh separation |
| 2.1, 2.3, 3.1, 9.0, 9.1 | ArithmeticTensorPrices 2.1–2.5 | yes | yes (2.5 read: covering under Σ n_v ρ_v ≥ log₂(r·|d_K|^(1/r))) | 2.1–2.4 by heading |
| 5.1, 5.2, 5.4, 7.1, 7.2, 8.1, 8.4 | ArithmeticTensorPrices 3.1, 3.3 | yes | yes | P-closeness with Gaussian integers; 3.3(a) is the rank bound the Check of 7.2 evaluates |
| 5.1–5.3 | ArithmeticTensorPrices 4.1–4.2 | yes | yes | ⪯₂ as in `DyadicLE`; flattening ranks are ⪯₂-monotone for all dyadic tensors, which the case Y = 0 of 5.1 uses |
| 5.3, 5.4, 8.1 | ArithmeticTensorPrices 5.1–5.3 | yes | yes | the rule, with integer C, Gaussian closeness; 5.3(c) is the criterion 5.3(b) feeds |
| 7.2, 8.2 | ArithmeticTensorPrices 6.1–6.2, 7.1–7.3 | yes | 7.1 read; others by heading | block discounts with Gaussian errors, as 8.2 step 4 says |
| 1.1–1.3, 2.1–2.4, 3.x, 4.x, 9.x | ArithmeticTensorPrices 8.1–8.5, 9.1–9.3 | yes | yes | all read; 9.3(d) gives "no cheap resolutions" from a geometric price, as 9.3(c) uses |
| 1.3 (Check) | ArithmeticTensorPrices 10.2 | yes | yes (value recomputed) | |
| 2.1, 2.2, 3.1, 9.2 | ArithmeticTensorPrices 11.1 | yes | yes | "for every n ≥ 0" in the obstruction, "infinitely many n" in the height inequality, as in the Lean |
| 2.2–2.4, 3.3, 4.3 | ArithmeticTensorPrices 12.1, 12.3 | yes | yes | 12.3's hypothesis is the product formula at T, which 3.3 step 1 has |
| 2.4, 5.3 | AsymptoticSpectra 1.2, 3.1 | yes, main | by heading | duality theorem; restriction and tensor rank |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes, main | 6.2 read (normed CAT(0) ⇔ parallelogram identity); 1.1, 2.1 by heading | |
| 2.3 | GlobalNumberFields Layer 0 | yes, completed | yes | functoriality under finite extensions with local degrees |
| 2.3 | SubspaceTheorem 0.1 | yes, main | by heading | absolute values above a place |
| Scope | ContinuumRandomTrees 1.3 | yes, main | yes | four-point condition for metric spaces; not restated |

## Adversarial pass

Lean declarations (all 54 read; theorems one row each, definitions grouped). Context is given where
it matters.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| carriers restated from ArithmeticTensorPrices (`IsNonzero`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality`, `IsSample`, `IsPClose`, `IsDyadic`, `IsDyadicOfHeight`, `DyadicLE`) | textual comparison with the file on main | identical bodies and binders | agree | none |
| carriers restated from SpectralPointsOfPlacedTensors (`label`, `IsPrice`, `PriceSystem`, `sharedBitPrice`, `HasExactSupply`, `HasShortSupply`, `upperPrice`, `firstIntrinsicVolume`, `HasCheapResolutions`) | textual comparison with the open head | identical bodies; binders written explicitly | agree | none |
| `firstIntrinsicVolume` | S = ∅; S = {0}; S = {a}, a ≠ 0; segment | 0 (`intrinsicVolume_empty`); 0 (j = 1 > dimension 0); 0 (Steiner polynomial 2ε has zero constant term); length | consistent with `width_singleton` and with δ(∅) = 0 | none |
| `upperPrice` | zero tensor; one site; S = ∅ | 0 (m = 0 summands); 0 (empty wire list, vector ≤ ⟨1⟩); 0 | the defining set is never empty (star of wires), so the junk value of `sInf ∅` does not enter 9.2(a) | none |
| `localWeight` | K = ℚ, v = 3; ℚ(i) above 5, 2 | −log₃(3^(−1)) = 1; 1/2 and 1 | n_v, given `normAbs` = \|·\|_v^(n_v) at the pin | none |
| `IsGeometricPrice` | each field against a price with the laws of ArithmeticTensorPrices 8.5 | block families with two nonzero members force dimension ≥ 2 at every site, so `map_pad` and `map_sum` do not clash | satisfiable | none |
| `IsLocalPrice.map_addRight` | T = 0; S = ∅; wire; cut price (negative control) | ⊥ = ⊥; scalars; ‖a − b‖ both sides; g against 0, excluded by `hW` | true as typed; route = library's `translation_le` | none |
| `IsLocalPrice.heightInequality_of_hasArchObstruction` | one site, T = 3, s = {3}; s = ∅ | β₃ ≥ −log₂ 3 forced, β₃ + arch = 0 at threshold; 0 ≤ arch(T) by integrality | true in the instances; needs integrality, present | none |
| `ProductFormulaAt` / `IsGeometricPrice.productFormulaAt` | one site, T = 30, s = {2, 3, 5} | Σ n_v·t·log₂\|30\|_v + t·log₂ 30 = 0 | equality; hypothesis on integer tensors only is what the library's proof uses (kernels are integer casts) | none |
| `ProductFormulaAt.comp` | ℚ ⊂ ℚ(i) above 5, 3, 2 | Σ_(w\|v) n_w = 1/2 + 1/2, 1, 1 | true; `hH` unused | C02 |
| `exists_isGeometricPrice_forall_productFormulaAt` | A = ℚ; A = ℚ̄ | F ranges over one field; ultralimit over number fields | hypothesis and conclusion as README 2.4(a) for geometric prices; `K : Type` in the conclusion loses nothing | none |
| `IsGeometricPrice.placewise_choice` | ζ = 1, h = 16; one site with all Y_v = 0; Y_v = T | #X ≤ 7; Σ β_v ≤ −8 contradicts the product formula unless T = 0; p ≥ H_e(T) | true in the instances; constants and place conventions equal the library's `Menu` | none |
| `IsModularFunctional`, `dyadicLE_iff_forall_isModularFunctional` | I₂ against ⟨1⟩ on two parties; \|J\| = 1 | flattening rank 1 > 0; both sides always true | "only if" is the definition; \|J\| ≥ 2 harmless | none |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsPrice.isBusemannConvex_and_crossingInequality` | cut pseudometric with x, z ∈ A, y, w ∉ A, general t, u, δ; ℓ¹ on the unit square (t, u, δ) = (1, 2, 0); Euclidean square | bounds √(t²+u²+δ) and 2u + √(t²+u²−δ), one of them ≥ t + u always (tight at δ = 2tu); 6 > 5.236; least slack 0.2929 over the README's sweep | cut price passes, ℓ¹ fails, Euclidean passes; a sum of two cut prices is not a price (no sum constant), so no contradiction | none |
| `IsTreeLike`, `IsWireMetricClass`, `IsWireMetricClass.dist_mem` | class of pull-backs from the plane with the ℓ³ and ℓ⁴ norms (all hypotheses but crossing hold) | crossing inequality violated numerically (slack −0.018, −0.067 on random configurations) | consistent with (a); statement equals the library's `MetricResults.plane` | none |
| `crossingTensor`, `squareTensor`, `CrossingRule`, `not_crossingRule` | D = 1; A = 0; format | 2^w exact terms with C = 1; closeness vacuous; tables 2^w × 2^(u+v) at each party, bonds i (0–1), j (2–3), a (1–2), b (3–0) | the rule holds at D = 1 and fails only for some D ≥ 2; Gaussian form implies the library's integer form by real parts | none |
| `exists_isModularFunctional_not_treeLike` | three parties; cut functional A = {0, 1} | no violation possible; sums 0, 2, 2 | a violation needs four distinct parties | none |
| `HasHeightProperty`, `exists_isGeometricPrice_hasHeightProperty` | one site, T = x a nonzero algebraic integer | Σ_σ a_σ ≥ log₂\|N(x)\| ≥ −b·[K:ℚ] | property holds there; "integral above 2" ⇔ "odd multiple integral" checked both ways | none |
| `exists_isGeometricPrice_hasArchObstruction` | a_τ = −α, b = 0, δ = γ in 9.1 | Σ(a_τ + b) = −α·[K:ℚ] < 0; second condition with E = T^⊗n, k = 0 | follows from 9.1 as the route says | none |
| `exists_priceSystem_sharedBitPrice_eq`, `not_hasCheapResolutions` | \|S\| ≤ 1; unit square, D = 3 | 0 = 0; 2√2 > 2 + 2/3 | consistent | none |

README targets (29 read).

| target | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 | wires at t = 1/2; t = 0, 1 | √2/2 ≤ 1; zero-cost moving-leg bound | equals library `real_between` (any site set, W, nonarchimedean v) | none |
| 1.2 | cut price translated; wire sum | g against 0; √2 ≤ 2 | (a) needs the norm hypothesis, as the Check shows | C03 |
| 1.3 | diag(1, 3) at 3; diag(1, 4); scalar 3 with j onto 𝔽₂ | rates 0.415, 0.152, 0.0177 → 0; 1; −1.585/a → −∞ | f(a)/a nondecreasing from convexity and f(0) ≤ 0; hypothesis on j needed | none |
| 2.1 | as above; rates | log₂ e = 1.4427 | generalisation to any width and any (α, γ) argued in the README; rates and saving scale with m | none |
| 2.2 | E_ab(4), ‖a − b‖ = 3 | 6 = 6 = 6 | API route correct; hypothesis weaker than the library's `tpUpper`, justified at `relay_le` | C03 |
| 2.3 | ℚ(i) | weights sum to 1 | (b): kernel of ρ is a maximal ideal since O_K is not a field | C02 |
| 2.4 | label on three points | 0 ≤ H ≤ V₁·log₂ q | (b) uses only finitely generated subfields | none |
| 3.1 | ζ = 1, h = 16 | e² = 7.389 | | none |
| 3.2 | pairs with T = 0 or b ≥ 0; all pairs; T = 0 or b ≥ 1 | axioms hold; hold; scalar 1 fails | axioms equal the library's `UpperPrice`, `HasMid` | none |
| 3.3 | p = 101, w = 2, D = 2, q = 100 | −18.461 + 18.421 < 0; at t = 1, +13.806 | exponent t = max(wD, 1)·[K:ℚ] needed | none |
| 4.1 | Ω = {1, 2}; with (−1, −1); Ω = ∅ | point mass; no mean; hypothesis fails | route correct | C01 |
| 4.2, 4.3 | monomial; one point | equality P(U) = P(T) + d·w; product formula | statements equal `Good`, `Extending`, `Core` | none |
| 5.1 | order of c′ and C; X ⪯₂ 0 | exponent εn/2 − (c + 2)n ≤ −(c + 1)n for ε ≤ 2; forces X = 0 | route correct | C03 |
| 5.2 | ℕ with (+, max, ≤) | λ = 1 separates 3 from 2; 2mj ≤ 3mj + j | (i)–(iv) equal `weak_separate`, `iterates`, `extend`, `extend_image`, `extend_move` | none |
| 5.3, 5.4 | Euclidean square; cut; S = {a, b, c} | 2.828 > 2; 2, 0, 2; constants 3, 3, 4 | term counts absorb the 2^s factor because the inequalities on k, m are strict | none |
| 6.1, 6.2 | as in the Lean rows; ℝ¹ | 1/2 + 1/2 = 1 | (b) equals `MetricResults.extend`, stated tersely | C05 |
| 7.1 | grid counts | 2R² + 2R − 1 = 3, 11, 23, 39, 59, 83; 3R² = 3, …, 108; line lengths sum 3R² | arithmetic correct; ranks not recomputed | none |
| 7.2 | w = 0; wire with u = v = g = ℓ = 1, q = 2 | 1 not within 2^(−n) of 2^(vn)ℤ; n = 2: 1.91 > 1; n = 1: 0.64 ≤ 1 | equals `RobustPrice`; the case Z = 0 with w < g is trivially true since v ≥ 1 | none |
| 8.1 | scale; nearness; patch-rule and smallness constants | T^f < 2^T with f = 10^5000; \|1 − 2z\| ≥ 1; exponents as in the library | assembly equals `NoCrossing.assemblyStep`; inputs (a)–(e) are assembled unconditionally in Price/TensorHeight.lean | none |
| 8.2 | real part of a product of m blocks | 2^(m−1) even subsets; losses 1/r, (log₂ 3)/r | | C03 |
| 8.3 | θ = 1.5·10⁻⁶, g = d = 1 | 0.4899 ≤ 0.5 | (b) equals `Multiplicity.exists_sep` | none |
| 8.4 | 3 × 4 rectangle | 10, 8, 6; 8.875n ≤ 9n; 396 < 400 | | none |
| 9.0, 9.1 | three corners; wire under 2x + 3y | 1.414 ≤ 1.707 ≤ 2; √13 ≤ 5 | passage from K(i) to K recomputed: Σ_ρ(a′_ρ + b) = [L:K]·Σ_σ(a_σ + b) | none |
| 9.2 | W-tensor | ‖V‖ = √3, ‖U_ε‖ ≤ 2.415, error ≤ kn·ε·4^(kn) | forces H(V) ≤ H(⟨2⟩) | C04 |
| 9.3 | unit square | √2 > 1; 1.707 | | none |

The `#check @name` comparison: I read the elaborated type of each of the 54 declarations against
its README statement. Six declarations lose a section instance their type does not mention
(`pad`, `moveSites`, `archNorm`, `HasArchObstruction`, `IsZeroOne`, `IsWireMetricClass.dist_mem`);
none is a hypothesis a statement needs. Nothing changed.

Dependency check of the README against the merge order: `depcheck: 38 roadmaps, 144 edges, 0 problem(s)`. No
UPWARD or CYCLE line. SpectralPointsOfPlacedTensors is an open new-roadmap pull request earlier in
the merge order; every other supplier is on main.

## Verified sound

- Declarations read: 54 of 54 (15 theorems, 39 definitions and structures). Each theorem is a statement of substance; none follows from the
  library in one step, none restates a definition, none mirrors a Check. No `lemma`, `set_option`,
  `#eval`, sorry'd data or `True` placeholder.
- Headline theorems of the summary and where they are stated: 2.1, 2.2, 2.3(a), 2.4(a) (Layer 2);
  6.1, 6.2(a); 5.2, 8.1, 8.2(a); 9.1, 9.2(a) with the statable clauses of 9.2(b), 9.3(b), 9.3(c).
  Not statable and named in the module docstring: 1.1, 1.2(b), 3.3 (and so 9.2(b) as a whole),
  8.4(d).
- Targets read: 29 of 29. Checks tested: 69 bullets read, every numerical one recomputed except
  the ranks of 7.1 (below); none false, none vacuous.
- Locators verified: 9 of 9 into ATG, ACT, OAI26 and FritzVS2 (lemma or theorem and printed page);
  into OAI26lib, 59 modules opened at commit d8a83e9, with about 80 of the declaration names the
  README cites found in them, and the README's statement compared with the library's for 1.1,
  1.2(a), 2.1, 2.2, 2.4(a), 3.1, 3.2, 3.3, 4.1, 4.2, 4.3, 5.2(i)–(iv), 6.1, 6.2(a), 6.2(b), 7.2,
  8.1 with the definitions of scales, hosts, soups and the patch rule, 8.3(b), 9.1. Each agrees up
  to the changes the README declares (bits for nats, all number fields for those containing i,
  integer tensors for all tensors in 2.2, any width in 2.1). The opened modules contain no `sorry`
  and no `axiom`.
- Pinned declarations found by name and file: `exists_extension_of_le_sublinear`, `riesz_extension`,
  `InnerProductSpace.ofNorm`, `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`,
  `Polynomial.gaussNorm_isAbsoluteValue` (hypotheses: nonarchimedean absolute value on a ring,
  c > 0, as 4.2 says), `LinearEquiv.smulOfNeZero`, `TauCeti.softMaximum`,
  `TauCeti.CoordTensor.tensorRank`, `TauCeti.CoordTensor.restrictLE`, `Matrix.kroneckerPi`,
  `TauCeti.intrinsicVolume`, `TauCeti.asymptoticSpectrum`, `TauCeti.IsCATZeroSpace`,
  `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.GlobalNumberFields.Place`,
  `TauCeti.GlobalNumberFields.normAbs` (the [K:ℚ]-th root of the normalised absolute value, so
  \|·\|_v^(n_v), as the Conventions say).
- Sibling citations checked: 23 rows above. Ownership by object: no roadmap on main or open pull
  request states the wire laws, the tensor-free metric theorem, modular functionals, trajectory
  functionals, dual-test prices, placewise choice or residue recovery; no `Suggested.lean` there
  declares one of this file's fully qualified names. SpectralPointsOfPlacedTensors names the wire
  laws and the metric theorem as owned by no roadmap, and this README says where they now are.
  Board packages other than this one were not opened.
- Policy: the change touches only the package folder; no supplier addition; no gap; no
  pull-request number, process narrative or machine path in the README or the Lean file.

Source independence: 15 passages compared with 5 sources (the routes of 1.1, 1.2, 2.1, 2.2, 3.2, 5.1, 6.2, 7.2, 8.1 and the statements of 4.3, 5.2, 8.1(a), 8.1 patch rule, 9.1, 9.3), none shared beyond four consecutive words; largest share OAI26lib, 38 of 48 locators; contents compared with OAI26lib's folder tree and import order: independent (Layers 1, 2, 8 and 9 each draw on several folders, and the layer order, implications before existence, is the reverse of the library's import order and is forced by the needs lines of 8.2, 9.0 and 9.2).

Research link: The headline targets are the existence and geometry statements that OpenAI's unrefereed 2026 preprints claim for Strassen's asymptotic spectrum of tensors (OAI26 Theorems 1.1–1.2, ACT Theorem A.1); 5.2 has the shape of Fritz (2021), Theorem 2.4. This rests on the README's source notes and the texts read; no refereed source states them.

## Not verifiable

- The ranks 3, 11, 23, 39, 59, 83 in the first Check of 7.1: the README gives the counts of
  unknowns and equations (which I recomputed) but not the incidence of cells, sides and lines, so
  the linear system cannot be rebuilt from the text.
- That OAI26lib builds: I read modules, I did not compile the library, and its toolchain is not the
  pinned one. The modules cited for 5.4, 7.1, 8.2(c), 8.4 and 9.0 were opened for their names and
  definitions; their statements were not compared clause by clause.
- The crossing inequality for the plane with the ℓ^p norm, 1 < p < 2: a random search found
  violations for p = 3 and p = 4 and none for p = 1.5 in the configurations tried. This tests
  nothing in the roadmap directly; it is a consistency probe of 6.2(a) that stayed inconclusive
  there.
- ArithmeticTensorPrices 1.1–1.5, 2.1–2.4, 6.1–6.2, 7.2–7.3, AsymptoticSpectra 1.2 and 3.1,
  CATZeroSpaces 1.1 and 2.1 and SubspaceTheorem 0.1 were confirmed by heading and subject, not read
  in full.

## Source issues

- none

## For the human reviewers

- Scope: 28 of 29 sections take their locator from OAI26lib, a machine-written unrefereed library, beside three unrefereed preprints of the same author; FritzVS2 is only a lead. No refereed statement of 8.1, 9.1 or 9.2 found.
- Scope: inputs (a)–(e) of 8.1, on which the existence statements of Layers 8–9 rest, have locators but no route (README Conventions). ArithmeticTensorPrices on main calls the same library "context only".
- Licence: `CrossingRule`, `SatisfiesCrossingInequality`, `IsWireMetricClass`, `HasHeightProperty`, `IsGeometricPrice.placewise_choice` follow openai/math declarations (Diagonal/PatchCrossing.lean, WireGeometry/Defs.lean, ThermalPrice/Height.lean, ABC/HeightPrice/Spec.lean); `sources.toml` records Apache-2.0.
- Not tested: OAI26lib has no table of contents and was not compiled; 59 of its modules were read, the arrangement was compared with its folders and imports only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5ce69239af36543ea5a372144a002b84b77a1cf", "job": "RT-ArithmeticTensorPricesPartII~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
