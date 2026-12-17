# FIX-DESIGN-ExplicitConsequencesOfAbcPartII~2

Repair of the design review REV-DESIGN-ExplicitConsequencesOfAbcPartII (one finding F01; small corrections C01–C04; format notes N01–N05). Files changed: `packages/ExplicitConsequencesOfAbcPartII/design/README.md`, `packages/ExplicitConsequencesOfAbcPartII/design/plan.json`. `sources.toml` is unchanged (no new source). The review's table calls F01 "R01"; it is the same finding.

## F01 (P2) — applied

Old: 10.3 said smaller constants follow from "the gap of 4.2(b) or of ClassicalArithmeticCompletion §6.60"; 4.2 and Scope said §6.49 and §6.60 give sharper gaps. New: 10.3 substitutes g(d) = d/λ(d) (4.2(b)) or g(d) = d/log(1 + 1/(4e·d²)) (§6.49 with §6.6 and the non-integral case of 4.2(b)), and says §6.60 alone supplies none.

Evidence (ClassicalArithmeticCompletion on main, 81c55ec): §6.60 is stated for degree d ≥ 2, and its right side at d = 2 is 1 + (1/11700)(log log 2/log 2)³ = 1 − 1.26·10⁻⁵ < 1 (the section says so); degree 1 is outside it. The hypothesis of 10.1 quantifies over every field of degree at most d, so it always includes degrees 1 and 2. §6.49 (house > 1 + 1/(4eδ²) for a nonzero algebraic integer of degree δ, not a root of unity) with §6.6 (house ≤ M) gives h(α) > (1/δ)·log(1 + 1/(4eδ²)), decreasing in δ; a non-integral x has h(x) ≥ (log 2)/d by the argument of 4.2(b). So h(x) ≥ 1/g(d) with g(d) = d/log(1 + 1/(4e·d²)).

Pattern repaired in all three places: 4.2 (the comparison paragraph now states the §6.49 gap and what §6.60 gives: a gap in each fixed degree at least 3, none in degrees 1 and 2), the route of 10.3, and the comparison list of Scope and ownership. The Summary's "ClassicalArithmeticCompletion has sharper height gaps" is true by §6.49 and stays. plan.json carries no Dobrowolski text (checked).

## C01 (small correction) — applied differently

Applied as asked for three of the four files, and the pattern repaired at four more locators; the fourth point is corrected.

- RangeMemRange.lean moved from 6.3 to 6.4 (it proves the bound of N_(P_J)(x) by the part above D and the sum over i: AAC26 RangeMemRange.lean lines 87–140).
- HpPrime.lean moved from 8.3 to 1.2 (it proves "c·m a square, m ≠ 0 ⇒ m powerful outside c", HpPrime.lean line 12) and to 8.4, whose source proof uses it (SeparableEvalComp.lean line 61).
- Corollaries.lean dropped from 8.5 (it holds 8.1 and 8.2 only, lines 29–63) and replaced by AddGt.lean, which is the route of 8.5 (AddGt.lean line 14: monotone M and the separable bound give the bound (r + 1)(M(r) + 1)).
- Disputed detail: the definition of "powerful outside D" is not in CoprimeConditionCondition.lean. It is `PrimeCondition_19` in P5/CSV/CorollariesCondition2.lean (line 46); CoprimeConditionCondition.lean imports that file and states the square case of 1.2(d) (lines 46–47). 1.2 now cites CorollariesCondition2.lean for the definition and CoprimeConditionCondition.lean with HpPrime.lean for the square case; SquareValueTests.lean, which states none of 1.2, is replaced.

Same pattern elsewhere: 8.2 cited FS/SquareValues.lean (the statement of 8.5, its lines 11 and 100–104) and AddGt.lean (8.5's route); it now cites FS/BuchiProblem.lean (lines 11–15 and 100–105 state 8.2) with Corollaries.lean. 8.4 cited InjectiveAlgebraMap.lean, which SeparableEvalComp.lean does not import (lines 7–11); that file gives the separable monic g with g ∣ f ∣ g^r used by 8.3's source proof (EqOrLtCoeff.lean line 29), so it moved to 8.3. plan.json locators of 1.2, 6.3, 6.4, 8.2, 8.3, 8.4 and 8.5 follow.

## Other small corrections and format notes (applied)

- C02: 2.2 now says the route is the source's, auxiliary exponent 100 included, and that the source writes each relation with the term 1 last (CastNonnegLeTrans.lean lines 24 and 33–36: triple (3, 3, 100), 767/3000; NatAbsNatCast.lean lines 20–24 and 43: (3, 2, 100), (2, 3, 100), 217/3000).
- C03: the Check of 5.1 now says G^[2] does not lift G, since G^[99](b) = G^[97](G^[2](b)) > G^[2](b) by 5.1(a), (b); plan test updated.
- C04: the Layer 6 example now says the bound restricts J only when g > 4 and h(x) > 2·(log abs(D) + d_F + G(g))/(g − 4), and that 7.1 uses the other reading (a run of length J ≥ 5 bounds h(x)).
- N01: all twelve "filer"/"filed" occurrences replaced. Checked against the source files: the routes of 2.1 (PrimeConditionCondition.lean lines 52–69, 133: 2.1 from the gcd form), 2.2, 6.1 (ValuationValuationLeOne.lean lines 34–54), 6.4 (FinrankHcount.lean lines 31–61, which bounds the logarithms by g(g + 1)), 7.2 (HdiscAddBound.lean lines 56–105), 8.3 (EqOrLtCoeff.lean lines 27–43), 8.4 (SeparableEvalComp.lean lines 31–61), 8.5 (AddGt.lean) and 10.1 (CastNonneg.lean lines 52–116) are the source's; 7.1 is ours, the source taking J = 6r³(r + 1) + 6 (LiftCondition2.lean line 82); the (R4) remark now names the source's "zero or powerful outside" (SquareValueTests.lean lines 66–69).
- N02: the third Check of 2.1 now says the bound says nothing, with the reason (X ≥ 2 and K ≥ 2^(−ε), ExplicitConsequencesOfAbc §2.2(b)).
- N03: 3.2's Needs adds `TauCeti.NumberField.IntegralPrimitiveElement.index_pos` and Mathlib `Polynomial.leadingCoeff_le_mahlerMeasure`; 7.1's Needs adds `PerfectField.separable_iff_squarefree` and Gauss's lemma. For 7.1 the right form is `Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map` (p is primitive, not monic; Mathlib `RingTheory/Polynomial/GaussLemma.lean` line 257); the supplier contracts and plan.json now give it for 7.1 and keep the `Monic` form for 8.3.
- N04: 8.2 and 8.6 restated in other words and order (8.2: "let M ≥ G(2), and let x be such that the squares x(0)², …, x(M − 1)² have all their second differences equal to 2 …"; 8.6(b): u(0) − v(0) − w(0) = 2z); plan statements follow.
- N05: 8.2 says G(2) ≥ 2 always holds (G(2) ≥ 5 by its first Check) and is kept for agreement with the source; 8.6 says the same of max(G(2), 2).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 gap from §6.49 + non-integral case | d = 1: x = 2, 1/2; d = 2: φ, 1 + √2, 2 | bound (1/d)·log(1 + 1/(4ed²)) = 0.0880 at d = 1, 0.01137 at d = 2; h = 0.693, 0.693; 0.2406, 0.4407, 0.693 | holds | new text |
| §6.49 gap vs (b) and g_B | d = 1, 2 | λ(1)/1 = 0.0693 < 0.0880; λ(2)/2 = 1.58·10⁻⁴ < 0.01137; 1/g_B(1) = 1/8216 | sharper in each degree | new text |
| §6.60 in low degree | d = 2, 3 | 1 − 1.26·10⁻⁵ < 1 (trivial); d = 3: log log 3/log 3 = 0.0856, bound 1 + 5.4·10⁻⁸ > 1 | gap from degree 3 only | new text |
| 10.3 substitution g(d) = d/λ(d) | 4.2(b) | h ≥ λ(d)/d = 1/g(d) | holds | new text |
| 5.1 Check, G^[2] not a lift | G(b) = (b + 2)^(b+2), b = 0 | G^[2](0) = 6⁶ = 46656 < G^[3](0) = G(46656) ≤ G^[99](0) | holds | C03 |
| 2.1 Check p = q = r = 1 | X = 1 impossible; X = 2 | ±1 ± 1 ∈ {0, ±2}; 2^(−2−3ε) < 2^(−ε) ≤ K ≤ K·abs(ABC)^(2+ε) | holds | N02 |
| Layer 6 example | J ≤ g; J = 5 | J ≤ 4 + 2(L + G)/h is below g iff h > 2(L + G)/(g − 4); J/2 − 2 = 1/2 > 0 | holds | C04 |
| 8.2 restated | 6², 23², 32², 39²; x(i) = i + 7; x = 246, a = −60480 | 36 − 1058 + 1024 = 2, 529 − 2048 + 1521 = 2; (i + 7)² − 2(i + 8)² + (i + 9)² = 2; (246 + i)² − 60480 = 36, 529, 1024, 1521 for i < 4 | length 4 insufficient, G(2) ≥ 5 | N04, N05 |
| 8.6 restated | x = 2, y = 3, z = 6; x = 3 | 25 − 4 − 9 = 12 = 2·6; u(0) = 9 = 3² | holds | N04 |
| (R4) remark | p(i) = 0 | 0 is powerful outside every D (1.2(a)), so "zero or powerful outside" = "powerful outside" | holds | N01 |

No statement of a target changed except the rewording of 8.2 and 8.6, whose mathematical content is the same (checked above). No Suggested.lean exists at the design stage, so no `#check` pass applies.

## Checks run

Dependency check (`gate --candidate … --only ExplicitConsequencesOfAbcPartII`):

    candidate: ExplicitConsequencesOfAbcPartII is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModelsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 126 edges, 0 problem(s)

No UPWARD or CYCLE line. The review saw 127 edges; the README before this repair, gated in a scratch copy now, also gives 126, so the change is drift on main, not this repair.

Citation resolver: one lead, line 29 "ExplicitConsequencesOfAbc §3.3", the parent, an accepted board design not on main or in an open pull request; a false positive, as the review also found. No Lean name unresolved. plan.json parses; 30 targets, 78 tests, gaps [].

## For the maintainer

- No names, ids or sections that other roadmaps cite changed. No supplier addition; `additions.json` is not needed.
- Ownership: the repair adds no construction. ClassicalArithmeticCompletion (§6.6, §6.49, §6.60) is on main and is cited for comparison and substitution only.
- The "possibly out of scope" warning and the questions for the author are for the humans and are not acted on here.
