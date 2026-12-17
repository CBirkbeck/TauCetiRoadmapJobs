# Repair report: FIX-DESIGN-ContinuousRankLatticesAndFiltrations~2

One review (REV-DESIGN-ContinuousRankLatticesAndFiltrations): one finding (F01), seven small corrections (C01–C07) and three format notes (N01–N03). All were applied. C03 and C05 were applied with a correction to the reviewer's evidence. Files changed: `packages/ContinuousRankLatticesAndFiltrations/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P1) — applied

4.1 (a) "bounded" → "bounded and nonnegative". The route now opens "Consequences of G ≥ 0, (b) and (d)" with the review's derivation. A new Check, *Nonnegativity is needed*, uses G = 1 − σ(a) − σ(b). The 4.2 route now has "0 ≤ G ≤ val(⊤), by 1.1", and 1.1 joins 4.2's Needs, its plan prerequisites and its Dependencies.

## C01 (small correction) — applied

The Check on the subgroups of ℤ now gives val(0) = 0 and val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)), and shows that this function satisfies (i)–(iii) and fails (iv) on 2ⁿℤ. Its conclusion "(iv) is not implied by (i) and (ii)" became "… by (i)–(iii)". The plan test was updated to match.

## C02 (small correction) — applied

The 7.2(a) route: "Left-continuity then gives x_(c−c′) in the limit" → "In (x ∗ const_c)_a, the inner join for c′ < a … equals x_(c′−c). Left-continuity then gives ⨅_(c′<a) x_(c′−c) = x_(a−c), which is shift_c(x)_a."

## C03 (small correction) — applied differently

At the pin, both `LinearMap.pi` (line 88) and `LinearMap.proj` (line 116) are in `Mathlib/Algebra/Module/Pi.lean`. `Submodule.pi` is in `Mathlib/LinearAlgebra/Pi.lean` (line 318). The review placed `LinearMap.pi` in the second file. The contract now reads "`Algebra/Module/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`; `LinearAlgebra/Pi.lean`: `Submodule.pi`".

## C04 (small correction) — applied

Conventions: "reuse none of its identifiers" → "The terminology (…) and the letters val and rel are the source's; none of its machine-made theorem names is used". The AAC26 `version_note` in `sources.toml`, which made the same claim, was corrected the same way.

## C05 (small correction) — applied differently

(i) 1.1 now cites DirectedPartialSups.lean, and so does 1.2, which had the same loose locator. (ii) and (iv): one clause each in 12.2 and 9.4 saying which part is this roadmap's. (iii) The 4.1 locator credits existence to JointRankMeasure.lean and uniqueness to MemLpGtMeasure.lean, which does prove uniqueness. The plan locators were changed to match. Evidence below.

## C06 (small correction) — applied

10.1 gains a statement: in a strict complete measured system, each Sub(ι) is a complete extended metric space for δ = rel(A, B) + rel(B, A). Its route is the review's argument, checked step by step. The 11.6 route cites it. 10.1's Needs and the contracts add Mathlib `EMetricSpace` and `CompleteSpace`, and plan.json one API entry.

## C07 (small correction) — applied

The vacuous Check "Equality in (c)" became "Sharpness and strictness in (c)". On [0, 1] with (a, a′, b, b′) = (0.1, 0.6, 0.3, 0.9) both sides equal 0.5, so the sum cannot be a maximum. On K² with a = b′ = ℓ₁, a′ = b = ℓ₂ the sides are 0 and 4. A plan test was added.

## N01 (format note) — applied

Removed "filed" from the numbering paragraph, the table header ("Part II's numbering"), the 4.4 Check and Downstream consumers. Removed "written here" (1.4) and "the source development" (2.2, 11.2). The plan test `filed_case` became `case_y_eq_x`. The 4.4 Check now also computes ν_(2·x, x) = (δ_(0,0) + δ_(2,1))/2 for x = 1_ℓ, so that it tests something.

## N02 (format note) — applied

In the 10.3 Check, "over any ring" → "over any commutative ring". The plan test `finite_length` was changed the same way.

## N03 (format note) — applied

Each of the three comparisons (11.6, 12.4, 13.2) is now worded as a plain remark ending "no statement here uses the comparison". 11.6 now says "von Neumann regular ring", which removes the ambiguity of "regular ring". I added no reference: Li21 does not treat these results, and I found no legal copy of Goodearl or of von Neumann.

## Evidence for F01 and the pattern repaired

- The counterexample checks out: every rectangle sum of 1 − σ(a) − σ(b) is 0, sup_b G(a, b) = 1 − σ(a) → 0, and G(3, 3) = 1 − 2·0.952574 = −0.905148.
- **A second flaw in the same route.** The old route also claimed that F(a) = sup_b G(a, b) is left-continuous "as a supremum of left-continuous decreasing functions". That argument is false in general: the indicators of (−∞, −1/n] increase to the indicator of (−∞, 0), which is not left-continuous at 0. The conclusion still holds here. By (b) the slice measures m_b increase as b → −∞, their limit μ is a finite measure, and μ([a, ∞)) = F(a). The *Slice measures* bullet now gives this argument and says that (b) is what makes it work.
- The other Checks of 4.1 still exclude what they are meant to: both of their G are nonnegative.
- plan.json: the 4.1 statement and hypotheses gain "nonnegative", 4.1 gets the test `nonnegativity_needed`, and 4.2 gets the prerequisite `target:1.1`.

## Evidence for C04 and C05

I read the cited AAC26 files at commit 91ea0fd as repository pages, through a scratch manifest that is not part of the package.

- C04: the source declares the class `RealValuedLattice` with field `val`, and the definitions `rel` and `rankDistance` (AAC26 RealValuedLattice lines 17–30).
- C05 (i): modularity is at AAC26 DirectedPartialSups line 984, and the rel and rd facts at lines 1010–1124. These include the triangle inequality (1040), the joint Lipschitz lemmas (1090–1094) and the metric (1124), which 1.2 uses.
- C05 (ii): ProductSubmodules.lean defines the product submodule system of a family (lines 892, 1082–1198) and gives it no relative size.
- C05 (iii): JointRankMeasure.lean line 332 proves existence for L² filtrations only. MemLpGtMeasure.lean line 676 proves that a finite measure on ℝ² is determined by its quadrant values, and line 712 that the joint rank measure is unique. So the review's "state no uniqueness" is not right.
- C05 (iv): SystemsOfSubmodules.lean line 624 has the inductive generated family, and nothing more on it.

## Question for the author (11.2), answered in the text

AAC26 ElimInr.lean (line 578) proves the quotient theorem for any submodule system and any congruence preorder over `{R : Type} [CommRing R]`. The congruence preorder structure has the same clauses as 9.3 (SystemsOfSubmodules lines 600–616). The witnesses form an inductive type built from finite tuples (DepthConj line 620), and the files make no countability assumption. 11.2 now says this in one sentence.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1 with G ≥ 0 | 1 − σ(a) − σ(b) | G(3, 3) = −0.905 | excluded | Check added |
| 4.1, F left-continuous | 1[a ≤ g(b)], g ↑ 0⁻ as b → −∞ | rectangle sum −1 | (b) fails, so it is excluded | route fixed |
| 4.1 degenerate | G ≡ 0; G ≡ c > 0 | ν = 0 with mass 0; sup_b G = c, not → 0 | true; (d) excludes the constant | none |
| 4.1 Checks | product, diagonal, 2-increasing, left-continuity | (F₁(a)−F₁(a′))(F₂(b)−F₂(b′)) ≥ 0; −1; jump 1 | all G ≥ 0 | none |
| 4.2 | G = val(x_a ⊓ y_b) | 0 ≤ G ≤ val(⊤) by 1.1 | holds | 1.1 added to Needs |
| C01 val on subgroups of ℤ | (2ℤ, 3ℤ); 3ℤ ⊊ ℤ; 2ⁿℤ | 2v(ℤ) − 0.1875 on both sides; 0.352 < 0.415; limit ≈ 0.165 > 0 | (i)–(iii) hold, (iv) fails | Check extended |
| C07, 1.2(c) | chain (0.1, 0.6, 0.3, 0.9); two lines | 0.5 = 0.5 (a maximum would give 0.3); 0 < 4 | sharp and strict | Check replaced |
| C02, 7.2(a) | x = const_0, c = 1 | x_(a−1) = const_1 = shift_1(const_0) | true | route fixed |
| 4.4 Check | x = 1_ℓ, φ = 2s, ψ = id | Q(2, 1): 1/2; Q(0, 0): 1; Q(2.5, 0): 0 | matches (δ_(0,0) + δ_(2,1))/2 | Check computed |
| 10.1 metric completeness | field system; K[x] with all subspaces; W = 0; rel ≡ 0 | δ = rd; δ < 1 means equal, so eventually constant; δ ≡ 0 on {0}; δ ≡ 0 is no metric | true; strictness needed | statement added |
| 10.1 route | partial sums J_k | rel(J_(k+1), J_k) = rel(u_(N+k+1), J_k) ≤ rel(u_(N+k+1), u_(N+k)) | true; v_N is least by strictness | none |
| 11.6 extension | c = 0; c > 0 | χ is c-Lipschitz for δ into complete Sub_P(ι) | true | cites 10.1 |

## Checks run

- **Elaboration:** none. A design has no `Suggested.lean`, so there was no `#check` step.
- **Plan validator:** `design.validate_plan` returns `[]`. `design_summary`: "design of ContinuousRankLatticesAndFiltrations: 13 layers, 47 targets, 124 tests, 0 gaps" (it was 122 tests). plan.json is still `indent=1` with a trailing newline.
- **Dependency check** (after the last edit), exact output:

```
candidate: ContinuousRankLatticesAndFiltrations is not in the merge order yet; checked as if placed after ArithmeticTensorPrices (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 135 edges, 0 problem(s)
```

  This has no UPWARD and no CYCLE line, and matches the review's count.
- **`roadmaps resolve`:** no cross-roadmap citation and no Lean name is found nowhere. I checked the Mathlib names at the pin by hand: `EMetricSpace` (`Topology/EMetricSpace/Defs.lean:798`) and `CompleteSpace` (`Topology/UniformSpace/Cauchy.lean:369`).
- **Ownership:** unchanged. No new supplier, no supplier addition, no gaps. The new 10.1 statement is about this roadmap's own measured systems.

## For the maintainer

- No name that other roadmaps cite has changed. The numbering table that ContinuousRankLatticesAndFiltrationsPartII uses is kept row for row; only its header changed.
- Apart from the C04 sentence in its `version_note`, the package's `sources.toml` is unchanged.
