# FIX-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries~2

One review (REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries): one finding (F01), three small corrections and three format notes. All seven were checked against the README, the cited sections and the pins. All are correct and all are applied. Files changed: `packages/ArakelovDegreesOnArithmeticGaussianGeometries/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

True: with S = (1, q)·W and g = [[q, −1], [0, q]], gS = 0 ⊕ W, gdef(g, S) = 2·log q and cost(g) = log 6, so (D7) for zero reads 0 ≥ log(q/6), false for q ≥ 7. Layer 2 Examples now say "(D2)–(D6) and fails (D7) and (D8)". Added as a 2.1 Check; a 2.3 Check shows degrees pass.

## C01 (small correction) — applied

AAC26 MDD/AddBound.lean lines 151–152 and 202–203 bound degree defects of rational matrices: above by entry size, below for a coprime pair's multiplication matrix. LSD/ArakelovDegree.lean has only definitions. No cached AAC26 file bounds deg(v·W). The 2.3 locator now says this and that the estimate is derived from (D4), (D7), (D8) and 1.4; the plan locator likewise.

## C02 (small correction) — applied

No ArakelovDegreesOnArithmeticGaussianGeometriesPartII exists in the merge order, the board's packages, on main or among the open pull requests. Scope: "These are ArakelovDegreesOnArithmeticGaussianGeometriesPartII" → "These lie outside this roadmap and are planned for ArakelovDegreesOnArithmeticGaussianGeometriesPartII".

## C03 (small correction) — applied

Confirmed at the heads: GaussianModelsFromPlanarPricesPartII §5.2 defines (move), (normal), (add) and (prod), and EntropyProfilesAndGaussianModelsPartII §5.3 states F(zero) = const_0. The 7.2 route now cites §5.2, and Needs, Dependencies, Scope, contracts and plan list it. 6.3 gains EntropyProfilesAndGaussianModelsPartII §5.3. The same gap was repaired in 2.1, 3.4 and 6.1 (Checks use W as a step subspace) and in 4.1 (step family).

## N01 (format note) — applied

AAC26 LSD/ArakelovDegree.lean lines 49–62 has nine fields: `deg` and eight conditions. In 2.1, "a structure with eight fields" → "a structure bundling the function with its eight conditions". The plan locator of 2.1 was changed the same way.

## N02 (format note) — applied

At the pin, `ENNReal.tsum_eq_iSup_sum` and `ENNReal.tsum_add` are both deprecated (`Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean` lines 75 and 121) in favour of the root `tsum_eq_iSup_sum` and `tsum_add` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean` lines 319 and 329). Both were replaced in the Conventions, 1.4 (route, Needs), From Mathlib and the plan prerequisite of 1.4.

## N03 (format note) — applied

The Summary's "acts compatibly" sentence now gives the form 5.2 proves. A locally finite group acts on ℬ and on constraints p, with c(p) ∈ ℤ^(ℬ) equivariant and γ(p) invariant. Hypotheses: (K), and every ±e_b is a nonnegative combination of the c(p). Conclusion: an invariant f with γ(p) ≤ Σ_b c(p)(b)·f(b).

## Question for the author (not a finding)

"Where does the source state the two-sided estimate for L_q?" It does not, in any AAC26 file in the cache. The estimate (2.3) is the roadmap's own, derived from (D4), (D7), (D8), 1.4 and the product formula, and its locator now says so (C01).

## Checks run

Dependency check (after the last edit):

```
candidate: ArakelovDegreesOnArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
depcheck: 45 roadmaps, 157 edges, 0 problem(s)
```

No UPWARD or CYCLE line. No new supplier: GaussianModelsFromPlanarPricesPartII and EntropyProfilesAndGaussianModelsPartII were already suppliers, and only new sections of them are cited.

- **Plan validator.** `design.validate_plan` → `[]`. Summary: 7 layers, 24 targets, 62 tests (one new: "zero family fails (D7)"), 3 gaps.
- **plan.json format.** Written in its original form (indent 1, ensure_ascii off, trailing newline).
- **Citation resolver.** One lead, `ArithmeticGaussianGeometries §2.1` (line 43). It is a false positive: ArithmeticGaussianGeometries is a board package in the merge order, and its §2.1 states saturated realisations. No Lean names were reported missing. I checked the two new Mathlib names at the pin by hand (N02).
- **Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` pass.
- **Ownership against open work.** No new construction was added. The two newly cited sections were read at the open heads of their pull requests (`roadmaps show`).

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 Check, zero family fails (D7) | q = 7; q = 6; q = 10 | gdef(g,S) = 2 log q via cocycle: gdef((0,q²)ᵀ,W) = 0 + log q² (product formula), kernel W ∩ ker = 0, gdef((1,q)ᵀ,W) = 0; RHS = log(q/6): log(7/6) > 0, 0 (holds at q = 6), log(10/6) > 0 | false for q ≥ 7, as stated | Check added |
| 2.1 Check, cost and max of g | g = [[q, −1], [0, q]] | rows have 2 and 1 nonzero entries: cost = log 3 + log 2 = log 6; max = q (q ≥ 7 > 1); det = q² ≠ 0 | holds | none |
| 2.3 Check, degrees pass the same instance | v = (1, q), d = 1, m = q, n = 2 | deg S ≤ −log q + 2 log 2; RHS ≤ 2 log 2 − log 6 = log(2/3) ≈ −0.405 < 0 = deg(0 ⊕ W) (2.2) | consistent | sentence added |
| 2.1 Check, multiples of rank | c·rank | (D2) at W: c ≤ 0; (D6) at W: c ≥ −h(1) = 0; c = 0 fails (D7) at q = 7 and (D8) at (5,1)·W | holds | wording |
| Summary, invariant separation (N03) | ℬ = {b}, c(p±) = ±e_b, γ = x, y; trivial group | cancelling combos n₊ = n₋, total n(x + y) ≤ 0 ⇔ x + y ≤ 0; f(b) ∈ [x, −y]; trivial group gives 5.1 for the image monoid | same as 5.2 | Summary sentence |
| 1.4 route with root `tsum_add` (N02) | ℝ≥0∞ | root lemma needs CompleteLattice, CanonicallyOrderedAdd, SupConvergenceClass, T2Space, ContinuousAdd; the deprecated ENNReal aliases are proved by it | applies | name |
| 7.2 route, clauses (C03) | the four model clauses | GaussianModelsFromPlanarPricesPartII §5.2 defines (move), (normal), (add), (prod) for nonnegative filtrations; §11.2 uses them | holds | citation added |
| 6.3(iii), step subspaces 0 (C03) | V = 0 with weight α − r | (α − r)·rank 0 + h(0) = 0 added to E | holds | citation added |

## For the maintainer

- No id, heading or Lean name changed. No other roadmap's text is affected.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII, named in Downstream consumers and Scope, is still only planned. Its name now reads as planned in both places.
- Nothing suspicious was found in the review text.
