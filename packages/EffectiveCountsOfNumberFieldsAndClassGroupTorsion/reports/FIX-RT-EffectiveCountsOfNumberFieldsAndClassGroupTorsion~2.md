# FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2

Both red-team passes accepted the roadmap and raised no finding (F..). Pass a raised one small correction and one format note; pass b raised one format note. Each is settled below under its own heading. Every edit is in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. Neither review's "For the human reviewers" section changes anything here.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2a/C01 (small correction) — applied

Old → new (2.6, first Check): "the vectors x_l·e_l, with (e_l) the standard basis of F^ι, … each quotient is the basis vector e_l" → "the vectors x_l·b_l, with (b_l) the standard basis …, each quotient is the basis vector b_l". The Letters convention now holds throughout. The pattern search is below.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2a/N01 (format note) — applied

I took the review's second option. Added to the Conventions ("Lettered statements"): "The four properties of 3.1 are the one exception: they carry the letters (a)–(d), because (i) and (ii) there name the two alternatives of 𝒮, so 3.1(c) is the value 1 of the bracket at F = ℚ and λ = 0." The reason is below.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2b/N01 (format note) — applied

Old → new (5.2, needs line): "Mathlib `Height.logHeight₁_sub_le`; Tau Ceti `Nat.tower`." → "Mathlib `Height.logHeight₁_sub_le`, `NumberField.totalWeight_eq_finrank`; Tau Ceti `NumberField.absLogHeight₁_ratCast`, `Nat.tower`." I checked both added names at the pins; their locations are below.

## Evidence for pass a N01: why a clause and not (i)–(iv)

3.1 already uses (i) and (ii) for the two alternatives of 𝒮, cited by 3.1(b), 3.1(d), a Check and the example of Layer 3, and the route of 5.1 ("Alternative (i) is excluded"). Renumbered, 3.1(b) would read "(ii) If τ is empty, conclusion (ii) holds". No other section letters its items, so "the one exception" is true.

## Pattern search

- Letter e (pass a C01): no other object in the README is named e. The remaining uses are e^t and e(𝔭 | p). The example of 2.1 writes e = 1 for the ramification index of the inert prime 3 in ℚ(i), which is the second meaning the convention allows. b_l occurs only in this Check.
- Height of a difference (pass b N01): of the routes, only 5.2 uses the Conventions' h(y − z) ≤ h(y) + h(z) + log 2. The routes of 4.1, 5.1 and 6.2 pass to the height of ℚ and already list `NumberField.absLogHeight₁_ratCast`.

## Evidence for pass b N01

- `NumberField.totalWeight_eq_finrank` is in Mathlib/NumberTheory/Height/NumberField.lean, line 157, in `namespace NumberField`.
- `NumberField.absLogHeight₁_ratCast` is in TauCeti/NumberTheory/Height/NumberField.lean, line 511.
- `Height.logHeight₁_sub_le` (Mathlib/NumberTheory/Height/Basic.lean, line 921) has the constant `totalWeight K * log 2`.
- The supplier contracts already list both added names.

## Checks

- Elaboration: `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/Suggested.lean`, run from the content checkout, gave no errors. The only output was the two warnings "declaration uses `sorry`", at lines 191 and 203, the two headline theorems.
- Signatures: I ran the scratch file with `#check @name` for all 16 declarations (the file's body followed by the checks; the body is identical to `Suggested.lean`). It elaborated without errors. The elaborated types are those that both reviews compared with the README. Nothing changed, since `Suggested.lean` was not edited.
- Dependency check, after the last edit:

      depcheck: 51 roadmaps, 178 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Section check, after the last edit:

      sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Gate failures listed in the brief: none.

## Supplier citations of the changed sections

The changed lines are the Conventions' "Lettered statements" bullet, a Check of 2.6 and the needs line of 5.2. None of them cites another roadmap. The Conventions section as a whole cites two roadmaps, and I opened both again on main (3e7ef4e).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ArithmeticStatisticsPartI §0.7 | yes, heading "0.7 Discriminant-ordered fields", unit "Number fields ordered by discriminant" | yes: the embedded number fields are the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field A of characteristic 0 | line unchanged |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, heading 3.1, unit "Torsion count of class groups" | yes: h_m(K) = #{c ∈ Cl(K) : c^m = 1} for m ≥ 1 | line unchanged; no section uses it |
| 2.6 | none | | | |
| 5.2 | none (Mathlib and Tau Ceti only) | | | |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.6 Check, basis vectors b_l | ι = {1, 2}, x = (2, 3); p = 2, p = 3, infinity | x_1·b_1 = (2, 0), quotient (1, 0). At 2: o = (1, 0); coordinates have abs 1 and 0; minor o_2·1 − o_1·0 = 0; norm 1. At 3: o = (0, 1); minor 1·1 − 0·0 = 1, abs 1; norm 1. At infinity o = 0, norm max(1, 0) = 1. Lengths 0 everywhere, total 0; b_1 and b_2 independent | holds | letter only |
| 2.6 Check, a vanishing coordinate | x = (2, 0) | x_2·b_2 = 0, so the family is not independent; the Check states the hypothesis that no coordinate vanishes | the hypothesis is needed and stated | none |
| 5.2 step: h(y − z) ≤ h(y) + h(z) + log 2 over ℚ | y = 1, z = −1; y = 1/2, z = 1/3; y = z | h(2) = log 2 = 0 + 0 + log 2 (equality); h(1/6) = log 6 ≤ log 2 + log 3 + log 2 = log 12; h(0) = 0 ≤ 2h(y) + log 2. The total weight of ℚ is finrank ℚ ℚ = 1, so the Mathlib constant `totalWeight K * log 2` is log 2 | holds; the two added names are what the step uses | needs line |
| 5.2 height bound | heights ≤ σ(s)·L, L ≥ 2 | σL + σL + log 2 ≤ (2σ + 1)L, since log 2 < 2 ≤ L | holds | none |
| Conventions: "3.1(c) is the value 1 of the bracket at F = ℚ and λ = 0" | F = ℚ with λ = 0; F = ℚ with λ = 1 | λ + (1 + log 1)^κ + log 1/1 = 0 + 1 + 0 = 1. With λ = 1 it is 2, so "λ = 0" is needed and stated. 3.1(c) also has C = ∅, which does not enter the bracket | holds | clause added |
| Conventions: "the one exception" | grep for items lettered (a)–(d) in the README | only the four properties of 3.1 and their route items; every other section numbers its items (i), (ii), … or not at all | holds | none |

## For the maintainer

- No name that other roadmaps cite changed. There are no section renumberings, no new targets, no new supplier citations and no supplier additions.
- Ownership against the open pull requests: this repair introduces no object and changes no ownership, so it needed no new search. The overlap report lists no open pull request that changes this roadmap or drops an id it cites.
- Untrusted text: neither review contains an instruction addressed to this job.
