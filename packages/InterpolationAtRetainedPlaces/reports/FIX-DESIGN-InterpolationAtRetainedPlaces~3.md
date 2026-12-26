# FIX-DESIGN-InterpolationAtRetainedPlaces~3

Repair of round 3 of the design. It settles the three findings and the small correction of the review `REV-DESIGN-InterpolationAtRetainedPlaces~2` (its table calls the findings R01–R03; they are F01–F03 below). Files changed: `packages/InterpolationAtRetainedPlaces/design/README.md` and `packages/InterpolationAtRetainedPlaces/design/plan.json`. `sources.toml` is unchanged, since no new source was needed.

## F01 (P2) — applied

Summary, discount headline: "costs at most 2bn·m·log p·D²·#L minus fee(v) − lint" → "… − fee(v) + lint". 5.19 takes ρ(v) = fee(v) − lint, as OAI26lib `Rectangle/Mail/Price.lean` (`discount`, `lint_covers`) does. I checked the Summary, 5.19, its Checks, the Layer 5 Examples and plan.json: no other occurrence.

## F02 (P2) — applied

Second Check of 6.20: "infinitely many of volume at most x" → "so infinitely many of volume at most x for every x ≥ 0". The single-colour codes have volume 0, so none counts at x = −1. The plan's "mass 0" test now says the same.

## F03 (P2) — applied

2.8: "A an abelian group, I finite" → "A and B abelian groups, I a set (finite where a clause says so)", with p : A → B and g : B → ℤ^I in the map clause (filed §8). "I finite" now stands on the entropy clause and (b). Added an I = ℕ Check; plan follows. 2.6: below.

## C01 — applied

Formal statements: "the integer boxes of 2.7 (side, X, In, (a) and (b))" → "the counting bounds 2.7(b) with the definition side they use". 2.7(a) is said to follow from `Nat.le_ceil`, `Nat.ceil_lt_add_one` and `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, now cited in its route, Needs, Mathlib contracts and plan prerequisites.

## Same pattern elsewhere

- **2.6 (the F03 pattern).** The opening fixed "I a finite set" for the whole section. The filed §6 attaches finiteness only to (a) ("I finite") and to the total and quote bounds of (b) ("for I finite nonempty"). It defines Sink and states its repeat bound ent(m·q) ≤ u for any I. The source agrees: in OAI26lib `Frost/Shard.lean`, `Sink` is a `def` whose type does not mention `[Fintype I]`, and `Sink.repeat_bound` omits `[Fintype I]`. The README now says "I a set (finite where a clause says so)". (a) now opens "for I finite", and (b) says "for I finite and nonempty" before the total and quote bounds. Loads in (c)–(d) were already over a finite nonempty set of blocks. The plan's 2.6 hypothesis follows.
- **Other global finiteness assumptions.** "L finite" in 1.4, 2.10 and 5.19 is the filed convention that L is a finite set of lanes. "I finite" in 2.7(b) and 2.11(c) is as filed. Nothing else to repair.
- **Other ceiling and API clauses in the Lean plan.** 2.11(a) has two parts: separation of chunks, which needs the residue lemma and the floor identity, and log side(w) ≤ w + e^(−g), which needs 1 + t ≤ e^t. Neither follows in one step from a library declaration. 6.20(a) is a real counting argument. Both stay in the plan.

## Checks

Dependency check:

    candidate: InterpolationAtRetainedPlaces is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartV (the intake inserts it when its design is accepted)
    depcheck: 150 roadmaps, 788 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at 7c69287)
    sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Lean: a design has no `Suggested.lean`, so no `#check @name` pass and no elaboration was run. The Mathlib names added (`Nat.le_ceil`, `Mathlib/Algebra/Order/Floor/Semiring.lean:179`; `Nat.ceil_lt_add_one` with hypothesis 0 ≤ a, `:357`, both in `namespace Nat`) were checked at the pin. `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` is the core declaration that `Mathlib/Data/Int/Basic.lean:79` and `:84` use.

The plan's `gaps` stays empty: no supplier addition is planned.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary discount (F01) | K = ℚ, #L = m = 1, p = 2, n = 0, b = 2, X the whole land, zero signal | naive 0, fee 0, lint = 1·(0 + 1)·e⁰ = 1; actual increment 0; new bound 0 − 0 + 1 = 1 ≥ 0, old bound −1 | new form holds, old form refuted | sign |
| Summary discount against 5.19's Check | D = 2, #L = m = b = n = 1, p = 2 | naive 8 log 2 = 5.545177, lint = 4(2 log 2 + 1)e^(−1) = 3.511475, sum 9.056652 = exact allowance; with fee 0.5 the Summary bound is 8.556652 = 9.056652 − 0.5 | agrees with 5.19 (ρ = fee − lint) | none |
| 6.20 zero-mass Check (F02) | one colour of mass 0, x = −1, 0, 2.5; colours of masses 0 and 1, x = 0 | each single-colour code has volume 0: count at x = −1 is 0; at x = 0 and 2.5 one code of each length n ∈ ℕ; with masses 0 and 1 at x = 0 the codes using only colour 0 are infinitely many | Check true for x ≥ 0, false at x = −1, as the finding says | bound restricted to x ≥ 0 |
| 6.20(a) against the Check | masses 1/2, 1/3, x = −1 and 1 | x = −1: no codes (volumes ≥ 0), finite; x = 1: eight codes, n ≤ 6 | positive-mass theorem unchanged and consistent | none |
| 2.8(a) closure laws, I infinite (F03) | I = ℕ, A = ℤ, f(a)(i) = a, point(1) | Small(f, 1): abs 1 ≤ 1 at every i; point(1) + point(1) = point(2) (support {1} + {1}): abs 2 ≤ 1 + 1; e⁰ + e⁰ = 2 ≤ e = 2.718282, so the exponent law gives Small(f, e¹, point(2)); 3·point(1) = point(3): abs 3 ≤ 3·1 | holds without finiteness | "I finite" moved off the opening |
| 2.8(a) entropy clause | I = ∅; I = ℕ | I = ∅: f injective forces A = 0, so ent d ≤ log #support = log 1 = 0 = 0·(w + 2); I = ℕ: #I is not a finite count, so the bound is not stated | needs I finite, which the clause keeps | "if I is finite" added to the clause |
| 2.8(b) cube | I a point, A = ℤ, e = id, w = 1 | support {0, 1, 2}, entropy log 3 = 1.098612 ≥ 1; 2 < e | unchanged; I finite kept | "Let I be finite" |
| 2.6(b) Sink and repeat bound, I infinite (pattern) | I = ℕ, x = point(c), c : ℕ → A, any M, u = 0 | map(x, column_i) = point(c_i); a sum over J of point(c_(k_j)) is point(Σ c_(k_j)), of ent 0 ≤ 0; so Sink(point c, M, 0), and q ≤ point(c_i) gives ent(m·q) ≤ ent(m·point(c_i)) = 0 | holds without finiteness | "I finite" moved to (a) and the total/quote bounds |
| 2.6(a), (b) total | I = ∅; diagonal deck y over A, I = {1, 2} | I = ∅: (a) reads 0 ≤ 0; diagonal: ent x = ent y ≤ 2·ent y, mean ent y ≤ ent y | unchanged under I finite | none |
| 2.7(a) via the ceiling lemmas (C01) | x = −10, 0, 1, 2, 2.5 | e^x = 0.0000454, 1, 2.718282, 7.389056, 12.182494; side 1, 1, 3, 8, 13; e^x ≤ side < e^x + 1 in every case | lemmas give the two estimates, with e^x ≥ 0 for `Nat.ceil_lt_add_one` | citation only |

## Filed text

| filed section | here | disposition |
| --- | --- | --- |
| §6 | 2.6 | same as filed: "I finite" now stands only where §6 puts it, on (a) and on the total and quote bounds of (b); the global finiteness the design had added is gone (F03 pattern) |
| §7 | 2.7 | statement unchanged; the route and Needs cite `Nat.le_ceil` and `Nat.ceil_lt_add_one`, and the Lean plan states only (b) (C01) |
| §8 | 2.8 | same as filed: arbitrary I for Small and its closure laws, with B and the map clause as filed; I finite on the entropy clause and on (b) (F03); one added Check |
| §19 | 5.19 | unchanged; only the Summary's paraphrase of it had the sign of lint wrong (F01) |
| §20 | 6.20 | statements unchanged; one added Check restricted to x ≥ 0 (F02) |

## Beyond the filed text

- 2.8 gains a Check with I = ℕ that exercises the closure laws, which hold for infinite index sets.
- 2.7's route names the Mathlib ceiling lemmas it applies.

## For the maintainer

- No name that other roadmaps cite changed. The section ids, the clause letters and the planned Lean names are as before. The Lean plan is now smaller: it no longer lists X, In or 2.7(a).
- Downstream parts that cite 2.6(b) or 2.8(a) get the more general form. Their finite-index uses are unchanged.
- The review's question for humans (which SimultaneousArithmeticRealization head is used, and where it goes in the merge order) is not a finding, and this round did not touch it.
