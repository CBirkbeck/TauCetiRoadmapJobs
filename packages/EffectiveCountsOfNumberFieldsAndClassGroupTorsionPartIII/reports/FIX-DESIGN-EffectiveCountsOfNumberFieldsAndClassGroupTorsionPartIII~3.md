# FIX-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~3

This round answers one review, REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2 (of a55a130). It has one finding, two small corrections and two format notes. The finding is numbered F01 in the review's list and R01 in its summary. All five items were checked and found correct, and all five are applied.

The files changed are `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/design/README.md`, `design/plan.json` and `sources.toml`. A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` comparison. The review's "Possibly out of scope" note and its section for the human reviewers are not findings, and nothing was changed because of them.

## F01 (P2) — applied

Worked examples, *Generators*:
- Old: "§9.1 generates a number field K of degree n by a relative minimum α … all of whose conjugates but one are at most e^(−1)".
- New: "For a number field K of degree n with a real place w₀, §9.1, at k = ℚ, generates K by a relative minimum α … whose conjugates other than the one at w₀ are at most e^(−1) in absolute value." A new sentence says what happens for a field with no real place, with ℚ(i) as the instance. The slope comparison now reads "for a field with a real place".

## Evidence for F01

- The accepted design of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (the board's main branch, after REV-DESIGN~2 accepted it), §9.1, assumes that φ(k) ⊄ ℝ unless w₀ is real. It concludes that k(α) = K and w(α) ≤ e^(−1) at every infinite place w ≠ w₀. Its third Check is ℚ(i) with k = ℚ, where the minimum α = 1 does not generate K.
- With w₀ real, k = ℚ is allowed, and exactly one embedding defines w₀. So every other conjugate has absolute value w(α) ≤ e^(−1), and the repaired sentence holds.
- With w₀ complex, two conjugates (φ(α) and its complex conjugate) have absolute value w₀(α). That value is at least 1 by §9.1's route, since abs N(α) ≥ 1 and the other places contribute at most 1. So the README now says "the two conjugates of α at w₀ have absolute value at least 1".
- The same pattern elsewhere: the README cites §9.1 in two other places, Scope ("the generating relative minimum of the worked examples, and its use") and "Used in Checks only". Neither claims generation over ℚ, so neither changed. No other place describes a §9.1 generator.

## C01 (small correction) — applied

In the Summary's third headline, "for every transitive G ≠ 1 in S_n" becomes "for every transitive G ≠ 1 in S_n, every natural n′ ≥ 1 and every real x ≥ 1". These are the quantifiers of 17.2. The other three headlines were checked for free parameters:
- the first has L/K, n and S bound;
- the second has N ≥ 1 and d, m ≥ 1;
- the fourth has D′ fundamental, D′ ≠ 1, with abs(D′) ≥ 3, so log abs(D′) > 0.

## C02 (small correction) — applied

18.3 now has a line of its own: "Prove also that a cubic field K that is Galois over ℚ, its Galois group then cyclic of order 3, has disc K equal to the square of an integer." It has its own route bullet and its own Check. The route's citation "ArithmeticStatisticsPartV §3.3, the proof of the lemma …" is replaced by "by the square discriminant". In the contract for §3.3, the clause "a cyclic cubic field has square discriminant" is deleted.

## Evidence for C02

- The claim is in a proof, not a statement. On main, ArithmeticStatisticsPartV §3.3, "Nowhere totally ramified cubic fields and unramified cubic extensions of the resolvent", states (a)–(c). The sentence "A cyclic cubic field has Disc = f²" opens the *Proof* of (a).
- No pinned declaration states it for number fields. A search of Mathlib and Tau Ceti for `IsSquare` applied to a field discriminant finds three things, none of which is this fact:
  - `TauCeti.discriminantClass_eq_zero_iff` (TauCeti/FieldTheory/SquareClassGroup/Discriminant.lean:92), with no Galois hypothesis;
  - the polynomial discriminant test `Polynomial.Separable.isSquare_discr_iff_range_le_alternatingGroup`;
  - `not_isSquare_discr` for quadratic fields.
- The route differs from the one the review suggests: it uses the determinant of the embeddings, so it needs no index [𝓞_K : ℤ[θ]]. Let δ = det(σ_j(b_i)), with b an integral basis and σ_j the three automorphisms of K. Then:
  - disc K = δ², by `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (Mathlib/RingTheory/Discriminant.lean:144), with E = A algebraically closed;
  - for ρ ∈ Gal(K/ℚ), ρ(δ) permutes the columns of the matrix by left translation by ρ. In a group of order 3 that permutation is the identity or a 3-cycle, so it is even (`Matrix.det_permute'`, Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:220, which handles columns);
  - so δ ∈ ℚ (`IsGalois.mem_bot_iff_fixed`, Mathlib/FieldTheory/Galois/Basic.lean:354), and δ ∈ ℤ (`IsIntegrallyClosed.isIntegral_iff`, Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean:248).

  These names, with `NumberField.coe_discr` (Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean:42) and `IsGalois.card_aut_eq_finrank`, are added to 18.3's *Needs:* line and to the Mathlib contract ("Fields and Galois theory").
- No source is cited for the new line: the route derives it from these Mathlib declarations. No new section was created, and 18.3 needs no new roadmap section, because the route does not use G_K.
- Ownership: on main and at the open heads, the fact is stated only in the proof in ArithmeticStatisticsPartV §3.3. The other hits are Checks of PolynomialGaloisGroups, ArithmeticStatisticsPartIII and PadicExtensionFamilies on particular fields. The Scope bullet for Layer 18 now owns it ("cubic fields of a fundamental discriminant with the square discriminant of a Galois cubic field").
- Other places changed: plan.json (18.3's statement, six prerequisites, and a new test `squareDiscriminant`).

## N01 (format note) — applied

In 16.1's locator, "§1, the paragraph before Definition 1.1" becomes "§1, its opening paragraph". The kluners2005 locator and version_note in `sources.toml` change the same way, and so does 16.1's locator in plan.json. kluners2005 lines 13–16 hold the definition of "has Galois group G". Lines 28–30, the paragraph just before Definition 1.1, introduce Malle's conjecture.

## N02 (format note) — applied

The finiteness of the set of fields with abs(disc K) ≤ N now cites Mathlib `NumberField.finite_of_discr_bdd` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:497, for any field A of characteristic 0). The Tau Ceti declaration is described as a bound for `Set.ncard`. This is changed in four places:
- the Conventions ("The Hermite count");
- 15.2's route, its *Needs:* line, and the Layer 15 Dependencies ("15.2 needs … , Mathlib and Tau Ceti");
- the Mathlib contract, where `finite_of_discr_bdd` now has a description;
- the Tau Ceti contract for `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean:172, whose conclusion is `….ncard ≤ …`).

plan.json adds the prerequisite to 15.2. The other uses of "at most H(·)" (the closing paragraph of 15.3, the example of Layer 15) read the bound through the Conventions, which now give both halves.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Worked example, §9.1 with a real place | ℚ (n = 1); ℚ(√2), w₀ at √2 ↦ 1.414; ℚ(∛2) | ℚ: α = ±1, no other conjugate, h = 0 ≤ 1. ℚ(√2): α = 3 + 2√2 = 5.828, conjugate 3 − 2√2 = 0.1716 ≤ e^(−1) = 0.3679, h = log(5.828)/2 = 0.8814 ≤ 1 + log 8/4 = 1.5199. ℚ(∛2): r₁ = 1, so w₀ real and k = ℚ allowed; the two other conjugates sit at the complex place w ≠ w₀, each ≤ e^(−1) | holds | sentence restricted to a real w₀ |
| Worked example, no real place | ℚ(i); ℚ(ζ₅) | ℚ(i): k = ℚ excluded; the minima ±1, ±i all have w₀ = 1, so α = 1 is allowed and ℚ(1) ≠ K; abs(i) = abs(−i) = 1 ≥ 1. ℚ(ζ₅): the subfields ℚ and ℚ(√5) are real under every embedding, so only k = K is allowed | the new sentence claims nothing over ℚ | ℚ(i) added as the instance |
| Summary, Malle's bound | n′ = 0; n′ = 1 with x = 1; S₃ in degree 3 with n′ = 1 | 1/n′ undefined at 0. At x = 1, Z(ℚ, G; 1) = 0, since abs(disc K) > 2 in degree ≥ 2, and 0 ≤ A(n, 1). S₃ gives A(3, 1)·x², as in the worked example | holds for n′ ≥ 1, x ≥ 1 | quantifiers added |
| 18.3, square discriminant | cyclic cubics of conductors 7, 9, 13; ℚ(√2) (degree 2); ℚ(ζ₅) (C₄); ℚ(ζ₈) (C₂ × C₂) | 49 = 7², 81 = 9², 169 = 13². Left translation by a generator: a transposition (odd), and disc 8 is not a square; a 4-cycle (odd), and disc 125 = 5³ is not a square; products of two transpositions (even), and disc 256 = 16² | the parity route predicts every case; the degree-3 hypothesis matters | line, route and Check added |
| 18.3, the sign | cubic Galois fields; disc sign (−1)^(r₂) | a square is > 0, so r₂ = 0 and the field is totally real (49: ℚ(ζ₇)⁺ is real). An r₂ = 1 cubic would have complex conjugation acting as a transposition, which C₃ does not contain | consistent | Check |
| 18.3, D′ is not Galois | D′ = −23, −108 (not fundamental), 49 (not fundamental) | −23 is not a square, so non-Galois, with resolvent ℚ(√−23); 49 = 7² is excluded as non-fundamental | consistent with the existing Checks | none |
| Conventions, at most H(N) | N = 1; N = 24 | N = 1: only ℚ has abs(disc) ≤ 1, finite, 1 ≤ 81. N = 24: U(2, 6) has 8 fields with abs(disc) ≤ 24, finite, log₂ H(24) = 146.1 | finiteness from Mathlib, cardinality from Tau Ceti | citation added |
| 16.1 locator | kluners2005 lines 13–16 against 28–30 | 13–16: "has Galois group G" through the normal closure and a point stabiliser; 28–30: the introduction of Malle's conjecture | opening paragraph | locator |

## Checks

- Plan validator (`design.validate_plan`): `[]`. `design_summary`: `design of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: 5 layers, 16 targets, 69 tests, 3 gaps (3 for suppliers)`. There is one test more than before, `squareDiscriminant`.
- Dependency check:

```
candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 51 roadmaps, 179 edges, 0 problem(s)
```

  There is no UPWARD and no CYCLE line.
- Section needs: `sections: 27 finding(s) against cf932d89384b`. Every finding has the form `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion[PartII] §x.y: no roadmap has that name`. They are at lines 66, 95, 157, 182 (four), 226, 256, 298 (six), 322 (four), 350, 391 (four), 469 and 490 (two). These are the same 27 citations as before this round; the last two lines moved by four because 18.3 grew.
  - The cause is structural: the base and the second part are board designs, not on main and not in an open pull request.
  - To show this, the check was rerun on a scratch clone of content main with the base package README (head 859c24b), the accepted second-part design README and this README written in. `check_sections.py --roadmap EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII` printed `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`. The clone was deleted afterwards.
  - There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Citation resolver: it gives the same 2 leads as the worker's file (base §3.1 at line 32, second part §10.1 at line 52, for the same reason) and finds no Lean name missing. The 8 Mathlib names added this round were opened at the pin, as listed above, and so was `Set.ncard` (Mathlib/Data/Set/Card.lean:645).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Worked examples | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §9.1 | yes (accepted board design) | yes | k(α) = K, w(α) ≤ e^(−1) for w ≠ w₀, h(α) ≤ 1 + log abs(disc K)/(2n), φ(k) ⊄ ℝ unless w₀ real; Check ℚ(i) |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (base package, 859c24b) | yes | unramified outside m, U(d, m), (i) and (ii) |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (base package, 859c24b) | yes | ind(K, γ), Ind(a); only the source locator of 16.1 changed |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes (main) | yes | embedded fields, n/#Aut representatives |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | Galois-group restriction through `MulAction.toPermHom` |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes (main) | yes | ind(g), Z(ℚ, G; x) |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes (main) | yes | quadratic fields ↔ fundamental discriminants; K₂ = ℚ(√Disc(K₃)) for S₃-cubics (stated in (b)); (h₃ − 1)/2 classes with Disc(K₃) = Disc(K₂). The square discriminant is no longer taken from it |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes (main) | yes | three embedded copies of a field with trivial automorphism group |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | h_m(K) |
| 18.3 | ExplicitNumberFields §5.3 | yes (main) | yes | h_K ≤ (2^(n−1)/(n−1)!)·√d_K·(log d_K)^(n−1), every n ≥ 1 |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes (main) | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 |

## For the maintainer

- No section id or layer title changed. No roadmap cites this design.
- Ownership against the open roadmap pull requests was checked by `roadmaps grep` over their heads (for the square discriminant of a cyclic cubic field) and by the review's reading of the three closest open roadmaps. Not every open roadmap was read.
- The 27 UNRESOLVED lines of the section check cannot be cleared by an edit of this package. They clear when the base and the second part reach the roadmap repository under their present numbering, which the scratch-tree run confirms.
