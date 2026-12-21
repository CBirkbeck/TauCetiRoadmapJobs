# FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2: repair report

Two red-team passes reviewed head a27649f. Both accepted the roadmap and raised no finding.

- Pass a (`RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a`): one small correction (C01) and three format notes (N01–N03).
- Pass b (`RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2b`): one small correction (C01) and two format notes (N01, N02).

The two passes do not overlap. Every item was verified and applied; none is disputed. The sections "For the human reviewers" list no finding, and nothing was changed because of them.

Files changed:
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md`
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean` (two docstrings only)
- `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/sources.toml` (the kluners2005 locator)

Unchanged: `metadata.toml`, `design/plan.json`, `additions.json`. There are no files under `additions/`.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a/C01 (small correction) — applied

Verified: ArithmeticStatisticsPartV's file on main declares `FieldStatistics.HasGaloisType`. At A = ℚ̄, k = ℚ and Ω = `Fin n` it agrees with `HasGaloisGroup`, because `permCongr_def` gives e∘π∘e⁻¹.

Changes: the Formal-statements convention and the 16.1 "Lean:" line now name that predicate. So do the ArithmeticStatisticsPartV §3.9 contract and both Lean docstrings (module and `HasGaloisGroup`).

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a/N01 (format note) — applied

The Check of 14.2 now gives the margin at 1092 as 0.125 instead of 0.126.

Recomputed: 6·1092 − (1 + ½·log 1092 + 1092·log 1092 − 1092) = 0.12547. At 1093 the lower Stirling margin is 0.79015 (0.79, unchanged). f(1092) = −0.20646 and f(1093) = 0.79022 are unchanged.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a/N02 (format note) — applied

18.1 opened "Prove, for every A:". It now opens "Prove, for every algebraically closed field A of characteristic 0:". This matches the Generality convention.

I scanned the README for every other quantification over A. The only ones are the Hermite-count convention and 15.2, which rightly say "every field A of characteristic 0".

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2a/N03 (format note) — applied

The Check of 17.3 on C₃ ≀ C₂ now says ArithmeticStatisticsPartV §3.9 states only the lower bound, and gives the upper order from kluners2005, §2, p. 3 (kluners2005 line 97 and lines 102–106): the towers over ℚ(ζ₃) are counted by Z(ℚ(ζ₃), C₃; x/27) ~ c·x^(1/2)·log x, and the other towers number ~ c·x^(1/2).

`sources.toml` now records §2 among the locators.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2b/C01 (small correction) — applied

Changes:
- 14.2(c) route: `Nat.dvd_factorial` → `Nat.lcmUpto_dvd_factorial`; `Nat.factorization_lcmUpto` added.
- 15.2 route: cites Tau Ceti `Nat.dvd_lcmUpto_iff`.
- Needs lines, both library contracts and the scope list follow.

`Nat.dvd_lcmUpto_iff` (same file) replaces the suggested `Nat.Prime.pow_dvd_lcmUpto_iff`, which covers one prime power, not their product.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2b/N01 (format note) — applied

A mechanical scan of every section found exactly the four Checks named: those of 15.2, 17.1, 17.3 and 18.2. Each now ends with a sentence saying that the later section (15.3, 18.1, 18.5 or 18.3) is used by that Check only. Where the later section needs this one (18.1 and 18.5), the sentence says so.

No *Needs:* line changed.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2b/N02 (format note) — applied

The display of 15.2 no longer reads `log₂ #U(d, m) ≤ …`, which is log₂ 0 at d = 0. It now reads `#U(d, m) ≤ H(N_d(m)) ≤ 2^(2·(log₂ N_d(m) + 3)³) ≤ 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³)`.

The "Lean:" line now names the finiteness with the first and last bounds, which is what the Lean statement states.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 15.2 display | (d, m) = (0, 6), (1, 6), (2, 6) | 0 ≤ 81 ≤ 2^54 ≤ 2^54; 1 ≤ 81 ≤ 2^54 ≤ 2^348.4; 8 ≤ 2^146.1 ≤ 2^872.8 ≤ 2^2103.8 | holds | N02 |
| 15.2 divisibility | (d, m) = (6, 30), (1, 6), (4, 7) | 2²·3·5 = 60 divides lcm(1, …, 6) = 60; 1 divides 1; 7^0 = 1 divides 12 | holds | C01 |
| 14.2(c) multiplicities | n = 4 at p = 2 and p = 3; n = 3 at p = 2 | 4!: 2 + 1 = 3 > ⌊log₂ 4⌋ = 2 (4 ≥ 2p); 1 = ⌊log₃ 4⌋ (4 < 6); 3!: 1 = ⌊log₂ 3⌋ (3 < 4) | equality exactly when n < 2p, as stated | C01 |
| `HasGaloisGroup` = `HasGaloisType` at ℚ̄ | ℚ(∛2) with S₃ and with A₃; ℚ(ζ₇ + ζ₇⁻¹) with C₃ | true and true; false and false; true and true | agree | C01 |
| 18.1(i) over closed A | m = 6 | 2^(1+2) = 8, the eight discriminants of the Check | holds | N02 |
| Klüners Check | G = C₃ ≀ C₂, ind(G) = 2 | lower ≫ x^(1/2)·log x (ArithmeticStatisticsPartV §3.9); upper c·x^(1/2) + c′·x^(1/2)·log x (kluners2005, §2) ≤ c₂(ε)·x^(1/2+ε) | consistent | N03 |
| 14.2 Check margin | n = 1092, 1093 | 0.12547; 0.79015 | 0.125 | N01 |

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout, exits 0. It prints seven `declaration uses sorry` warnings (lines 240, 257, 275, 309, 345, 357 and 371) and no errors.
- **Elaborated types.** I appended `#check @name` for all 32 declarations to a scratch copy and elaborated it once (exit 0). After normalising whitespace and the namespace prefix, all 32 types are identical to those in `signatures.md`. Only docstrings changed, and no binder was lost.
- **Dependency check:** `depcheck: 59 roadmaps, 212 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at eff3f27)`
  - `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Citations:** `roadmaps resolve` on the README lists nothing under "Cross-roadmap citations found nowhere" or "Lean names found nowhere". This includes `TauCetiRoadmap.ArithmeticStatisticsPartV.FieldStatistics.HasGaloisType`.
- **Library names at the pins:**
  - `Nat.lcmUpto_dvd_factorial` and `Nat.factorization_lcmUpto` are in Mathlib/NumberTheory/Chebyshev.lean, namespace `Nat`.
  - `Nat.dvd_lcmUpto_iff` is in TauCeti/NumberTheory/LcmUpto.lean.

## Gate failures

None were listed for this round.

## Ownership

No new object is stated. `HasGaloisGroup` is now credited to the predicate of ArithmeticStatisticsPartV (on main, earlier). This roadmap's part is the reading in an arbitrary algebraically closed A. Ownership against open pull requests was checked for the roadmaps whose heads the brief lists. No other one declares this predicate.

## For the maintainer

- The second part's open head moved from 96e24ea to eff3f27. The diff touches only its §§7.4, 10.3 and 11.1, none of which this roadmap cites. The sections cited (§§8.3, 9.1, 10.1, 12.2, 12.3 and 13.1–13.6) are unchanged.
- No Lean name changed. No section id changed. No supplier addition was made.
