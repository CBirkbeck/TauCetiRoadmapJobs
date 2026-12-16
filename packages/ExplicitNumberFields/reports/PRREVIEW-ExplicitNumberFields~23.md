# Review of ExplicitNumberFields (pull request #6696 at 2e47445)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `2eed295`. The folder is unchanged since the head the previous review read, so every changed passage was checked again from the texts: the new 0.7 against `serre1981` §§1.2–1.4 with every Check recomputed, the replacement of the two gaps by citations of ExplicitPrimeCounting §§1.6, 1.8, 4.10, 6.8 and ExplicitZetaBounds §0.4b in 3.5, 3.6 and 6.4, and the two record definitions and the new signature of `leastPrimePrimitiveRoot_le_grh` in `Suggested.lean`, with the four values of `ζ′/ζ` and the enclosure of `γ` recomputed. There is no finding. There are two small corrections (a consumer on `main` still applies 6.4 without the two records; the description does not name the new supplier) and two format notes; none blocks, and nothing is left for a human to decide.

## C01 — GeneralizedRiemannHypothesisFromWindowBounds §6.27 on `main` still applies 6.4 under `GRHMod p` alone, but 6.4 now also needs the two records

A reader applying §6.27 meets two hypotheses of 6.4 that §6.27 neither carries nor discharges. On `main`, §6.27 (that README, lines 2137–2149) states the bound `ĝ(p) ≤ ((8/5)(2^{ω(p−1)} − 1) log p)²` for every prime `p ≥ 10⁹` and gives as route "the hypothesis of §6.4, `GRHMod p` (§0.5), is given by 5.1"; its givens are the three Grosswald verifications and *PrimorialTableVerified* `26`. At this head 6.4 (lines 2578–2591) and `leastPrimePrimitiveRoot_le_grh` also take `ZetaLogDerivRecord` and `EulerGammaEnclosure`. The description says so and leaves the repair to #3027.

It does not block: on `main` 6.4 already rested on a requested form of Bach's lemma without records, which ExplicitPrimeCounting §6.8 states only under them, so the change exposes the mismatch rather than creating it; and both records are true (values in the table), so no stated result becomes false. The smallest repair is to add the two records to the givens of §6.27, in the pull request that next touches that section.

## C02 — The description does not name the supplier that 0.7 adds

The new 0.7 cites Completed/NumberFieldArithmetic §§4.2 and 6.4, which the README on `main` did not cite, and adds the contract `### From Completed/NumberFieldArithmetic` (line 3569). The description names the section ("Serre's bound for relative discriminants (ExplicitNumberFields §0.7)") but not the supplier, nor that 3.5 and 3.6 now carry three more finite verifications. The "Alongside" bullet could add: "Its §0.7 cites Completed/NumberFieldArithmetic §§4.2 and 6.4, a new supplier; 3.5 and 3.6 now carry *ButheVerified*, *Schoenfeld1976Range* and *SchoenfeldMertensRange*, the hypotheses of ExplicitPrimeCounting §4.10."

## N01 — Two pointers place *SchoenfeldMertensRange* in §4.10, which uses it, not §1.8, which states it

The `*Needs:*` line of 3.6 (line 1514) says "*SchoenfeldMertensRange* of ExplicitPrimeCounting §4.10", and the Layer 3 Dependencies (line 1531) list `§§2.2, 4.7, 4.10` only. The hypothesis list (line 250) and the contract (line 3555) say §1.8; the two lines could say the same.

## N02 — The rewritten sentences of 3.5 and 6.4 keep locators by line of a text extraction

"`garcialee2022artin` lines 121–131, Lemma 3" (line 1343), "lines 24–29, Theorem 1" (line 1367), "lines 62–71, Corollary 2" (line 1465) and, in 6.4, "lines 56–61", "lines 163–168", "lines 70–76", "lines 40–41" (lines 2578–2588). A reader holding the paper can use only the theorem numbers, as the new contract for §6.8 already does. Untouched text: the same form occurs in 112 lines of the README, which is for a separate pull request.

## Earlier review

- The previous review (at `3ec8b4d`, the same folder text) had no finding. Its C01 and C02 are not taken up (the description and §6.27 are unchanged) and stand above; its N01 and N02 likewise.

## Verified sound

Citations of other roadmaps in the added and changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.7 | NumberFieldArithmetic §4.2 (under `Completed/`) | yes (line 1123) | yes | `relDiscr A C = relDiscr A B^[M:L] · relNorm(relDiscr B C)`; Tau Ceti `relDiscr_tower` at the pin (`NumberTheory/NumberField/Discriminant/Relative.lean`) |
| 0.7 | NumberFieldArithmetic §6.4 (under `Completed/`) | yes (line 1818) | yes | number fields: exponent `= e − 1` iff tame, `e ≤ · ≤ e − 1 + v_P(e)` if wild; both give the route's upper bound |
| hyp. list, 6.4 | ExplicitPrimeCounting §1.6 | yes (line 1158) | yes | `|γ − 0.5772156649| < 10⁻⁹` for `Real.eulerMascheroniConstant` |
| hyp. list, 3.5, 3.6 | ExplicitPrimeCounting §1.8 | yes (line 1226) | yes | *SchoenfeldMertensRange* on `[13.5, 2657]`, the same strict inequality |
| 3.5, 3.6 | ExplicitPrimeCounting §1.3 | yes (line 937) | yes | `ButheVerified`, `Schoenfeld1976Range` defined there |
| 3.5 | ExplicitPrimeCounting §4.10 | yes (line 3411) | yes | `< (3 log x + 4)/(8π√x)` for `x ≥ 13.5` under exactly the four hypotheses 3.5 carries |
| 3.6 | ExplicitPrimeCounting §§2.2, 4.7 | yes (lines 1438, 3320) | yes (untouched items) | RH bounds for `π`, `ψ`; Mertens sums under RH |
| 6.4 | ExplicitPrimeCounting §6.8 | yes (line 4090) | yes | both clauses, same `c(p, x)`, `x ≥ 1`; twisted clause under *ZetaLogDerivRecord* and `DirichletGRH χ`; principal under `RiemannHypothesis` and both records |
| hyp. list, 6.4 | ExplicitZetaBounds §0.4b | yes (line 336; record at 387) | yes | the four values `+ O*(10⁻⁶)`, the last the derivative of the quotient |
| 6.4 (via `GRHMod`) | AnalyticNumberTheoryPartI §1.6 | yes, at this head (line 990) | yes | `DirichletGRH χ` per character; conductor one ⇔ `RiemannHypothesis`; primitive induction |
| 3.5 | AnalyticNumberTheoryPartI §2.18 | yes (line 1669) | yes (untouched item) | norm-regrouped coefficients from local polynomials |
| 3.6 | AnalyticNumberTheoryPartI §2.42 | yes (line 2088) | yes (untouched item) | ERH(`K`) on `0 < Re s < 1` |
| 3.5, 3.6 | ExplicitZetaBounds §§2.1, 2.5, 6.1a | yes (lines 676, 750, 2187) | yes (untouched items) | Stieltjes sector bound at `n = 1`; two-sided `|Γ(σ+it)|`; iterated Perron for `j ≥ 1` |
| 3.5, 3.6 | LFunctions Layers 0, 3 | yes (lines 182, 508) | yes (untouched items) | completed L-function data; Dedekind zeta |
| 3.5, 3.6 | ZerosOfLFunctions 5.5, 5.6, Layer 9 | yes, at this head (lines 1116, 1130, 2766) | yes (untouched items) | Hadamard at order one, its L-function corollaries, certified zeros |
| 3.6 | ExplicitMultiplicativeFunctions §8.1 | yes (line 3262) | yes (untouched item) | Mertens product; RH form with `ε_RH` from `x ≥ 24.4` (line 3308) |
| 6.4 | ExplicitMultiplicativeFunctions §9.1 | yes (line 3556) | yes (untouched item) | Robin's `ω(n) ≤ 1.3841 log n/log log n` under `PrimorialTableVerified 26` |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.7 against `serre1981` Prop. 5 (6) (line 249) | source: `n_E(1 − 1/n)`, `n = [E:K]` | `n_K·n(1 − 1/n) = n_K([E:K] − 1)`; last term `n_E log n` both sides | same statement | none |
| 0.7 root-discriminant form, (3) (line 221) | divide by `[E:ℚ]` | `log ρ_E = log ρ_K + log N(𝔡)/[E:ℚ]`; `n([E:K]−1)/[E:ℚ] = 1 − 1/[E:K]` | as stated | none |
| 0.7 route | Galois: `efg = [E:K]`, `v_P(e) = e·e_𝔭·v_p(e)` | `v_𝔭(𝔡) ≤ fg(e−1) + [E:K] e_𝔭 v_p(e) ≤ [E:K] − 1 + [E:K] e_𝔭 v_p([E:K])`; `Σ f_𝔭 ≤ n`, `Σ e_𝔭 f_𝔭 = n` | `(n([E:K]−1) + [E:ℚ] v_p([E:K])) log p` | none |
| 0.7 degenerate | `E = K`; unramified `E/K` | `0 ≤ 0`; `0 ≤ [E:ℚ] log [E:K]` | holds | none |
| 0.7 Checks | `ℚ(i)`, `ℚ(√5)`, `ℚ(ζ₈)` | `2 log 2 ≤ 3 log 2`, root form `log 2 ≤ 1.5 log 2`; `log 5 ≤ log 5 + 2 log 2`; `8 log 2 ≤ 3 log 2 + 8 log 2` | all true | none |
| 0.7 non-Galois Check (Prop. 4; §1.4 Exemple, line 284) | `ℚ(√2)`, `ℚ(2^{1/4})` | `8 = 2·2²`; `2048 = 2³·4⁴`; `(n−1) log p + n log n = log d` | equality | none |
| 3.5 Mertens lemma (`garcialee2022artin` Lemma 3, line 121) | `x = 13`, `13.5`, `1.048` | left `0.14059`, `0.12598`, `2.7986`; Schoenfeld term `0.12906`, `0.12787`; `m` `0.15864`, `0.15531`, `4.7134` | Schoenfeld's bound fails at 13, holds at 13.5; `m` holds at all three | none |
| 3.5 Theorem 1, 3.6 Corollary 2 (lines 24, 62) | constants | `13.53·degree`; `17.81`; five pairs as printed | agree; only hypothesis lists changed | none |
| 6.4 Theorem 2 with records (line 56) | `p = 10⁹ + 7`, `p − 1 = 2·500000003`, `ω = 2` | `(1.6·3·log p)² = 9894.6 < √p − 2 = 31620.8` | consistent; Lean = README | none |
| Bach's lemma (§6.8; source Lemma 1, line 70) | `x = 1` | empty sums: `1/2 ≤ 1/20 + 3`; `0 ≤ c(p,1) log p` | holds | none |
| `ZetaLogDerivRecord` (Lean) | Euler–Maclaurin, `N = 40` | `−0.5699609931`, `−1.5052353558`, `1.9850537244`, `−0.9379852397`; distances `6.9·10⁻⁹`, `3.6·10⁻⁷`, `2.8·10⁻⁷`, `2.4·10⁻⁷` | each `≤ 10⁻⁶`: true, not vacuous | none |
| `EulerGammaEnclosure` (Lean) | `γ = 0.5772156649015329` | distance `1.5·10⁻¹²` | `< 10⁻⁹`: true | none |
| C01: §6.27 against 6.4 | givens of each | §6.27: `GRHMod p` via 5.1, four verifications; 6.4: these plus two records | two hypotheses not carried | small correction |

- Source locators checked against the text: 11 (`serre1981` Prop. 1, (3), Prop. 3, Prop. 4, Prop. 5 (6), §1.4 Exemple; `garcialee2022artin` Theorem 1, Corollary 2, Lemma 3; `mcgowntrevinotrudgian2016` Theorems 1–2, Lemma 1).
- Seeded sample: none of the fifteen targets lies in changed or affected text (0.5's `GRHMod` is used by 6.4 unchanged); the README flags no locator as unverified.
- Library declarations opened at the pin: Mathlib `NumberField.discr` (`NumberTheory/NumberField/Discriminant/Defs.lean`), `NumberField.rootDiscr` (`…/Discriminant/Basic.lean`), `differentIdeal` (`RingTheory/DedekindDomain/Different.lean`), `Ideal.ramificationIdx` (`RingTheory/RamificationInertia/Ramification.lean`); Tau Ceti `TauCeti.relDiscr`, `relDiscr_tower`. Neither library states Serre's bound or declares the two records.
- Cross-roadmap citations resolved: 17 rows above; the suppliers' folders are identical at this head and on `main`. No other roadmap on `main` states Serre's Proposition 5 (three cite the paper for other results).
- Record: against the README at `2eed295` no layer, heading or item is removed or renumbered; the text removed is the two gap contracts and their tokens; no gap wording remains. The README equals its version at #3027's head.
- Dependency check: `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean`: 16 `sorry` warnings, nothing else. The elaborated type of `leastPrimePrimitiveRoot_le_grh` carries `GRHMod p`, `ZetaLogDerivRecord`, `EulerGammaEnclosure`, as 6.4 states. Automatic checks all passed (one form note, the bare `import Mathlib`). The one-tactic probe was not run: the change adds no theorem.
- Pull request text: its sentences on this folder agree with the head (C02 for the omission); every file changed outside the folder lies in a folder the pull request owns. The downstream-use check belongs to a full review.

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (by search of #3027's head), ExplicitZetaBounds, ExplicitPrimeCounting, ExplicitMultiplicativeFunctions, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, AnalyticNumberTheoryPartI. Shared: the two records, owned by ExplicitZetaBounds §0.4b and ExplicitPrimeCounting §1.6 and restated in this Lean file only to make 6.4 statable; Serre's relative bound, owned here (0.7), stated by no other roadmap. Nothing else shared.

Source independence: changed passages only; 7 passages (statement, route and Checks of 0.7; the Mertens lemma of 3.5; the statements of 6.4; the contracts for §4.10 and §6.8) compared with 3 sources (`serre1981`, `garcialee2022artin`, `mcgowntrevinotrudgian2016`), none shared beyond formulas; 0.7 is English prose from a French text, its route organised by the different rather than by the source's Propositions 2–3. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields: ideal counts, residues, zero-free regions, class-number and Chebotarev bounds (Louboutin 2000–2017, Kadiri 2012, Garcia–Lee 2022, McGown–Treviño–Trudgian 2016). 0.7 is Serre's 1981 discriminant bound, the input to his effective Chebotarev estimates. Rests on the README's summary and references and on `serre1981` §§1–2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
