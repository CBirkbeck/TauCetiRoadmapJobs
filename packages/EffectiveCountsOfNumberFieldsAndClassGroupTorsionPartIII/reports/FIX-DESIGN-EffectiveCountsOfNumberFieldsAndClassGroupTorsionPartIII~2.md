# FIX-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2

One review (REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, of 02dab0f) with 1 finding, 3 small corrections and 3 format notes. All seven were verified and applied. The changed files are `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/design/README.md`, `design/plan.json` and `sources.toml`. A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` comparison.

## F01 (P2) — applied

16.1 now takes G_K as the group of ArithmeticStatisticsPartIV §3.1's Galois-group restriction, here over every A. (ii) adds that G_K at A equals G_K at A₀. (iii) and (iv) name §3.1 for the polynomial identification and for the predicate "conjugate to G". PartIV §3.1 is added to the Needs, the Dependencies, the scope and the contracts.

## Evidence for F01

- ArithmeticStatisticsPartIV §3.1 on main (ead5979), paragraph "Number field counting function", pins the Galois-group restriction. Its group is the image of Gal(ℚ̄/ℚ) acting by composition on the embeddings K → ℚ̄ (`MulAction.toPermHom`, at the pin in Mathlib/Algebra/Group/Action/End.lean:184). It identifies this with the permutation Galois group of `minpoly ℚ α`.
- Why the two groups agree: by Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean:133, which needs only `[Normal F K] [IsAlgClosed Ω]`), the restriction to N is onto for Ω = A and for Ω = A₀. So both groups are the image of Gal(N/ℚ) on Hom(K, N).
- Other places repaired: the Conventions ("Malle's invariants"), the opening of Layer 16, the guide to the layers, the remark after 16.1's locator, routes (ii) and (iv), and two scope sentences. The scope now owns (i), (ii), (v), (vi) and the reading of Ind(a), not the object. In plan.json: 16.1's statement, prerequisites and api; the PartIV supplier; the detail of the gap.

## C01 (small correction) — applied

In 14.1's parenthesis, `log_rootDiscr_le` is now described as "1/[K:ℚ] … and 6n in place of the last sum", and the lcm form is attributed to EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1. The same slip is repaired in 14.2's parenthesis: (c) is compared with the 6n corollary, and `natAbs_discr_le` is (m·3^(6n))^n, weaker than (d)'s form.

## Evidence for C01

- LSABC26 (Bounds.lean) lines 81–83: the statement ends in `6 * finrank K L`, and lcm occurs only in the proof of the lemma before it (line 53). Line 172: `(N * 3 ^ (6 * finrank ℚ K)) ^ finrank ℚ K`.
- Lines 162–164 floor the logarithm (`Nat.log`) only in a bound for the different at one prime over ℚ, `e·(1 + ⌊log_p n⌋)`. So 14.1 now says "the floor in the bound for the root discriminant … are this roadmap's", and cites that lemma.
- The manifest locator and the plan locator of 14.1 follow.

## C02 (small correction) — applied

Summary, second headline: "Without 𝒮, at most …" → "Without 𝒮, for all naturals d, m ≥ 1, at most …". The witness: base §1.2(i) makes every field unramified outside 0, so U(2, 0) is infinite, against the finite value 2^250 the formula gives at m = 0. No other unhedged statement of the count was found.

## C03 (small correction) — applied

Needs and Dependencies:
- 15.3 now needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4.
- 18.1 now needs PartII §§13.1–13.4.
- 18.6 now needs PartII §13.5.

The contracts add §§13.1–13.3 and 13.5, and Checks-only adds §§8.3 and 9.1. The scope and Conventions follow (see Evidence for C03).

## Evidence for C03

The scope now lists PartII §§13.1–13.6 and §§9.1, 8.3. The Conventions and the base §3.1 contract name 15.3's closing 𝒮 paragraph. plan.json adds the prerequisites and the PartII supplier sections.

## N01 (format note) — applied

"Proves" → "states" for the tree's sections, in four places: the Summary, 15.2's parenthesis, 15.2's finiteness Check and the opening of Layer 17. Layer 18 is retitled "The cases that follow from the tree's counts without 𝒮", because "states" would misread there. The plan's layer title and summary follow.

## N02 (format note) — applied

Conventions, Sources: "The Galois-theoretic bounds of Layer 14" → "The discriminant bounds of Layer 14". Serre's Propositions 2 and 4 hold for arbitrary extensions (serre1981 pp. 127–129).

## N03 (format note) — applied

17.2 now cites Conjecture 1.3 as "Malle's conjecture in its asymptotic form, whose weak form, that of ArithmeticStatisticsPartV §3.9, is meant here", and 17.3 has the same clause. The manifest's kluners2005 locator now opens "§1, the paragraph before Definition 1.1;".

## Evidence for N03

kluners2005 lines 44–46 state only the asymptotic form. No weak form occurs anywhere in the note.

## Checks

- Plan validator (`design.validate_plan`): `[]`. `design_summary`: `design of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: 5 layers, 16 targets, 68 tests, 3 gaps (3 for suppliers)`.
- Dependency check:

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 51 roadmaps, 179 edges, 0 problem(s)
```

  There is no UPWARD and no CYCLE line.
- Section needs: `sections: 27 finding(s) against ead597911165`. Every finding is `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion[PartII] §x.y: no roadmap has that name`, at lines 66, 95, 157, 182 (four), 226, 256, 298 (six), 322 (four), 350, 391 (four), 465 and 486 (two). There are 21 before this round; the 6 new ones are the C03 additions at lines 182, 391 and 486.
  - These are structural: the base and the second part are board designs, not on main and not in an open pull request. The base's package (board #39679, head 859c24b) keeps §§1.1, 1.2 and 3.1 under the same numbers.
  - There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Citation resolver: it finds the same 2 leads (base §3.1 and PartII §10.1, for the same reason) and no Lean names missing. It did not check Mathlib names. `MulAction.toPermHom` was checked by hand at the pin, as above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | Galois-group restriction, image of Gal(ℚ̄/ℚ) on embeddings, = polynomial permutation Galois group |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes (board design; package head) | yes | 𝒮 |
| 15.3, 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4 | yes (board design) | yes | A(d,n)·m^(1/n), D^(1/n), X^(1+1/n), X^(1/a+1/n), n ≥ 1, given 𝒮 |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.5 | yes (board design) | yes | B(d,l,n)·abs(disc K)^(1/n), l, n ≥ 1 |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 16.1 G_K at A vs §3.1 at A₀ | K = ℚ(∛2), A = ℂ; K = ℚ; K = ℚ(√2, √3); cyclic cubic | orders 6 = [ℚ(∛2, ζ₃):ℚ] at ℂ and at ℚ̄; 1 and 1; 4 and 4 (V₄); 3 and 3 | equal | none |
| 16.1(iv) predicate | ℚ(∛2) with Γ = S₃ and Γ = A₃; cyclic cubic with Γ = A₃ | conjugate: yes, no; yes | matches §3.1 | none |
| Summary count, d, m ≥ 1 | m = 0, d = 2; d = m = 1; d = 2, m = 6 | U(2,0) infinite vs 2^250; 1 ≤ 2^54; 8 ≤ 2^2104 | needs m ≥ 1 | hypothesis added |
| 14.1 vs LSABC26 form | ℚ(√2), S = {2} | 14.1: 1.040 = log √8; LSABC26: 0.693 + 12 = 12.69 | 14.1 sharper | wording |
| 14.2 natAbs_discr_le vs (d) | ℚ(√2), m = 2 | (2·3^12)² = 1.13·10^12 ≥ 4·e^24 = 1.06·10^11 ≥ 8 | weaker, as stated | wording |
| Contract §§13.1–13.3, 13.5 | n = 1, m = D = X = 1, l = 1 | A(d,1) ≥ 1 field (ℚ); B(d,1,1) ≥ 1 = #Cl[1] | consistent with 18.1, 18.6 | none |

## For the maintainer

- No Lean name of this roadmap changed, and no section id changed. Layer 18's title changed; no roadmap cites this design.
- Ownership: a search of main and the open heads for the Galois group on embeddings (`MulAction.toPermHom`, "acting by composition on the embeddings") finds ArithmeticStatisticsPartIV §3.1 as the only owner. That section is now cited.
- `additions.json` is not part of a design package; the three gaps remain sections of this roadmap (14.1, 15.1, 16.1).
