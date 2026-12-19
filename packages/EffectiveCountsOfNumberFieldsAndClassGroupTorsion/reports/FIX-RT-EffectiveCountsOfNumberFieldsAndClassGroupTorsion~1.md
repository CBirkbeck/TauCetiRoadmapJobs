# FIX-RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1

Both red-team passes accepted the roadmap. Neither raised a finding (F..). Between them they raised one small correction, which both passes made, and four format notes. Each item is settled below under its own heading, and the shared C01 is settled once. Every edit is in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. Neither review's "For the human reviewers" section changes anything here.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1a/C01, RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1b/C01 (small correction) — applied

Old → new (4.1, the sentence after the route): "This route is this roadmap's; it gives the constant 5, …" → "The route is the source's, except that the polynomials are counted directly over ℚ instead of by the source's Northcott bound; this gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses."

Evidence. LSABC26, src/Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation` (LSABC26 lines 80–110 of the extraction of that file) has four steps:

1. a finite set S of polynomials, bounded by exp(48·T·H) through `exists_finset_card_le_of_coeff_le` and H + 2 ≤ 3H;
2. the nonzero product of S, of degree at most #S·κ;
3. the vanishing of that product on U^k;
4. the bound κ ≤ exp(T·H).

The README route has the same four steps. Only the count in the first step differs.

Pattern. The other route that attributes itself is 5.1: "The application of 𝒮 is the source's; the rest is this roadmap's pigeonhole argument". In the source's proof (src/New/Corollaries/FieldCount/RigidPoints.lean, `FieldCount.exists_isSlowLogTangent_of_not_hasBoundedHeightRelation`, extraction lines 145–186), the final step is also the source's: the vanishing vector is written as w/x with w tangent. The sentence now reads: "The steps are the source's: 𝒮 gives a short family, a nonzero combination of its quotients that is small at infinity vanishes at the fixed coordinates, and multiplying it by x gives the tangent vector. The vanishing combination is found here by a direct pigeonhole argument, in place of the source's lemma on short vectors with prescribed zeros for adelic norms." The source finds that vector with `exists_ne_zero_isShort_map_eq_zero` (its Siegel lemma), so the replaced step is named correctly.

The other routes need no change. 5.2 and 6.2 ("The source's") and 6.1 and 6.3 ("The source's, with its numerical step(s) written out") already attribute themselves correctly.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1a/N01 (format note) — applied

Old → new: 4.1 gains a Check: "The hypothesis H ≥ 1 cannot be weakened to H ≥ 0, nor to H > 0. Take k = κ = 1 and 0 ≤ H < log 2: the only nonzero rationals of height at most H are 1 and −1, so U = {0, 1, −1} satisfies the hypothesis through X, X − 1 and X + 1. It has 3 elements, more than exp(98H), which is 1 at H = 0 and e^0.98 ≈ 2.66 at H = 1/100."

How the Check was computed:

- h(a/b) = log max(abs(a), b) in lowest terms. A nonzero rational with max(abs(a), b) ≥ 2 has height at least log 2 ≈ 0.693. So below log 2 the only nonzero coefficients allowed are ±1.
- The nonzero polynomials of degree at most 1 with such coefficients are ±1, ±X and ±X ± 1. Their zeros are 0, 1 and −1.
- T = (κ+1)^k = 2, so the bound is exp(98H).

The second value tells H ≥ 1 apart from the plausible weaker hypothesis H > 0, as well as from H ≥ 0. The Lean statement already has `hH : 1 ≤ H`, so it does not change. The Check stays in the README only, as Checks do.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1a/N02 (format note) — applied differently

Old → new:

- Conventions, class-group torsion: "The continuation bounds it; no section here restates it." → "No section here uses it: it names the class-group torsion of the title, which the continuation bounds."
- The contract From TauCetiRoadmap.ArithmeticStatisticsPartIV: "Used in the conventions, for the continuation." → "Used only in the conventions, to name the class-group torsion of the title; no section here needs it."

Why the entry stays rather than moving. The note allows either choice. The entry defines the term in the roadmap's title, and the "Lettered statements" convention points to it as item (b) of Layer 1. The continuation already states #Cl(K)[l] where it first uses it: its package cites ArithmeticStatisticsPartIV §3.1 in its torsion section and in its supplier contracts, not through this roadmap. So nothing is moved. The old phrase "for the continuation" suggested that the continuation takes the notion from here, which it does not; both lines now say plainly that no section here uses it.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1b/N01 (format note) — applied

Old → new: the 4.2 *Needs:* line "Mathlib `Real.log`, `Real.add_one_le_exp`, `Int.floor`, `SignType.sign`" → "Mathlib `Real.log`, `Real.log_zero`, `Real.log_abs`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_le`, `Int.floor`, `SignType.sign`". The route's step "e^y − 1 ≤ 2y for 0 ≤ y ≤ 1/2" now names `Real.abs_exp_sub_one_le`.

Pattern: the same route uses two more inputs that were not named.

- The route goes from equal floors to abs(log abs(r) − log abs(s)) < 1/(2R). Since f is written with log r, this step needs log r = log abs(r), which is `Real.log_abs`.
- The final inequality is `Real.abs_exp_sub_one_le`, which gives abs(e^y − 1) ≤ 2·abs(y) for abs(y) ≤ 1, used here at y = 1/(2R) ≤ 1/2.

Both lemmas were checked at the pin: Mathlib/Analysis/SpecialFunctions/Log/Basic.lean (`Real.log_zero`, `Real.log_abs`) and Mathlib/Analysis/Complex/Exponential.lean (`Real.abs_exp_sub_one_le`, inside `namespace Real`).

`Real.add_one_le_exp` stays, because the route uses it for 1 − e^(−a) ≤ a ≤ e^a − 1.

One other route names a value of log without listing the lemma: 3.1(c), "log 1 = 0". Its *Needs:* line gains `Real.log_one` (checked at the pin, Log/Basic.lean). No other route names a value of log: "log 0" occurs only in the Conventions and in 4.2. The Analysis bullet under From Mathlib now lists `Real.log_one` and `Real.abs_exp_sub_one_le`.

## RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~1b/N02 (format note) — applied

Old → new:

- 1.2(iii) "A(d, n) increases with d and with n" → "A(d, n) is nondecreasing in d and in n".
- Its route "The inner power increases with d and n" → "The inner power is nondecreasing in d and in n".

The monotonicity is not strict in d. A(d, 0) = T₄(1) = 2^16 = 65536 for every d, as the same item says. It is strict in n, and in d for n ≥ 1, but the item claims only the weak form.

Pattern: 1.2(ii) had the same loose wording. "U(d, m) grows with d, and with m along divisibility" → "U(d, m) ⊆ U(d′, m′) when d ≤ d′ and m divides m′". Inclusion is all that holds: U(d, 1) = {ℚ} for every d ≥ 1. Its route "Monotonicity is (i)." → "Monotonicity in m is (i), and in d it is the definition." The rule in (i) also covers m′ = 0, which every m divides: U(d, m) ⊆ U(d, 0). No other "increases" or "grows" claims a monotonicity. 2.9(ii) "strictly increasing" is right: σ(s+1) ≥ σ(s)² > σ(s), since σ(s) ≥ 2. 6.3 "grows at most like" is a bound, not a monotonicity claim.

## Checks

- **Elaboration.** `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/Suggested.lean`, run from the content checkout: exit 0. Only two warnings, `declaration uses 'sorry'`, at lines 191 (4.1) and 203 (6.3). The file is unchanged in this round.
- **Signatures.** A scratch copy of the file with `#check @name` for all 16 declarations elaborated with exit 0 and no errors. Each elaborated type matches the scratch signatures listing and the README. 4.1 keeps `1 ≤ H` and no hypothesis on k. 6.3 keeps `hS`, `hι`, `hg`, `hη` and `hH`. Nothing changed.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 51 roadmaps, 178 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):

      sections: 0 finding(s) against a50cc425bf18 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Supplier citations.** No cross-roadmap citation was added or changed. Every new item on a *Needs:* line is a Mathlib declaration and was checked at the pin.
- **Sources.** No new source. The two locators quoted above, LSABC26 Hypersurface.lean and RigidPoints.lean, were read in the worker's cached extractions of those files.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 route attribution | source proof, extraction lines 80–110 | the source has 4 steps (S via `exists_finset_card_le_of_coeff_le`, product, vanishing on U^k, κ ≤ e^(TH)); the README has the same 4 steps; the source counts with 48 (H + 2 ≤ 3H), the README with (3e^(2H))^T | the sentence now matches | C01 |
| 4.1 constant 5 | H = 1, k = κ = 1 | T = 2; #S ≤ (3e²)² ≈ 491.4; #S·κ ≤ 491.4 ≤ e^(10) ≈ 22026 = exp(5TH) | holds | none |
| 4.1 new Check (H ≥ 1 needed) | k = κ = 1; H = 0 and H = 1/100 | nonzero rationals of height < log 2 ≈ 0.693 are ±1; zeros {0, 1, −1}; exp(98·0) = 1 < 3; exp(0.98) ≈ 2.664 < 3 | Check true; it separates H ≥ 1 from H ≥ 0 and from H > 0 | added |
| 4.1 new Check vs the old Check k = κ = 1 | H = 1 | U ⊆ {height ≤ 2}: at most 3e^4 ≈ 163.8 ≤ e^98 | consistent: the old Check assumes H ≥ 1 | none |
| 5.1 route attribution | source proof, extraction lines 145–186 | source: 𝒮 → span U with height bound → `exists_ne_zero_isShort_map_eq_zero` → ξ = w/x; README: 𝒮 → pigeonhole on M ⊆ ℤ^τ → v → w = v·x | the sentence now names only the vanishing step as the roadmap's | pattern |
| 4.2 needs | R = 1, y = 1/2; r = −2, s = −2.1 | abs(e^(1/2) − 1) ≈ 0.6487 ≤ 2·(1/2) = 1 (abs(y) ≤ 1); log(−2) = log 2 ≈ 0.693, log(−2.1) ≈ 0.742, ⌊2·0.693⌋ = 1 = ⌊2·0.742⌋, R·abs(r − s) = 0.1 ≤ 2 | the route uses `Real.log_abs` and `Real.abs_exp_sub_one_le` | added |
| 3.1(c) needs | F = ℚ | [ℚ:ℚ] = 1, log 1 = 0, disc ℚ = 1: bracket = 0 + (1 + 0)^κ + 0/1 = 1 | uses `Real.log_one` | added |
| 1.2(iii) monotonicity | d = 0, 5, n = 0; n = 1, d = 0, 1 | A(0,0) = A(5,0) = T₄(1) = 65536 (not strict in d); A(0,1) = T₄(2^(2^1600)) < A(1,1) = T₄(2^(2^1681)) | nondecreasing is right; strict fails at n = 0 | N02 |
| 1.2(ii) inclusion | d = 1, 2, m = 1; m = 2 ⊆ m′ = 4, 0 | U(1,1) = U(2,1) = {ℚ} (equal); U(2,2) = {ℚ, ℚ(i), ℚ(√2), ℚ(√−2)} ⊆ U(2,4) (primes not dividing 4 are those not dividing 2); U(2,2) ⊆ U(2,0) | inclusion holds, not strict | pattern |
| Conventions / ArithmeticStatisticsPartIV contract | *Needs:* lines of Layers 1–6 | 0 sections cite ArithmeticStatisticsPartIV §3.1 (grep) | "no section here uses it" is true | N02 |

## For the maintainer

- No name that another roadmap cites changed. No section, layer or declaration was renumbered, renamed or removed. `Suggested.lean` is byte-identical.
- The continuation's package cites ArithmeticStatisticsPartIV §3.1 directly for class-group torsion, so the rewording of this roadmap's convention does not affect it.
- Ownership against open pull requests: no construction was added, so this round needed no new ownership search.
- The scope and licence questions in both reviews' "For the human reviewers" sections are left to the humans. Nothing here was changed because of them.
- Nothing suspicious was found in the reviews' text.
