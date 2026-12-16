# Review of ExplicitNumberFields (pull request #6696 at 3ec8b4d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `2eed295`. I checked in full the new 0.7 (Serre's bound, against `serre1981` §§1.3–1.4, recomputing every Check) and the replacement of the two gaps by citations of ExplicitPrimeCounting §§1.6, 1.8, 4.10, 6.8 and ExplicitZetaBounds §0.4b in 3.5, 3.6 and 6.4, with the finite verifications those sections carry. In `Suggested.lean` I checked the two record definitions and the new signature of `leastPrimePrimitiveRoot_le_grh`, recomputing all four values of `ζ′/ζ` and the enclosure of `γ`. There is no finding. There are two small corrections: a consumer on `main` that the description already names still applies 6.4 without the two records, and the description does not name the new supplier. There are also two format notes. None of these blocks, and nothing is left for a human to decide.

## C01 — GeneralizedRiemannHypothesisFromWindowBounds §6.27 on `main` still applies 6.4 under `GRHMod p` alone, but 6.4 now also needs the two records

Anyone applying §6.27 would meet two hypotheses of 6.4 that §6.27 neither carries nor discharges. §6.27 (that README, lines 2137–2149 on `main`) gives as its route "the hypothesis of §6.4, `GRHMod p` (§0.5), is given by 5.1", and its list of givens names only *GrosswaldFiniteRange*, *GrosswaldPrimeFiniteRange*, *GrosswaldSieveVerification* and *PrimorialTableVerified* `26`. At this head, 6.4 (lines 2578–2582) and `leastPrimePrimitiveRoot_le_grh` also take `ZetaLogDerivRecord` and `EulerGammaEnclosure`. The description says so and says the records "are to be added" when #3027 moves that section. At #3027's head, however, the successor section (ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §3.5) has the same text, still without the records.

This is not a finding, for two reasons. First, on `main` 6.4 already rested on a gap asking ExplicitPrimeCounting for Bach's lemma without records, which its §6.8 states only under them: the change moves the mismatch one level up rather than creating it. Second, both records are true (values below), so no stated result becomes false. The smallest repair is to add `ZetaLogDerivRecord` and `EulerGammaEnclosure` to the givens of §6.27. That could be done here, and the pull request would then also revise that roadmap. It could also be done in #3027's §3.5, with the description saying which of the two pull requests lands first.

## C02 — The description does not name the supplier that 0.7 adds

The new 0.7 cites Completed/NumberFieldArithmetic §§4.2 and 6.4, which the README on `main` did not cite, and adds a `### From Completed/NumberFieldArithmetic` contract (line 3569). The description names the new section ("Serre's bound for relative discriminants (ExplicitNumberFields §0.7)") but not this supplier. The "Alongside" bullet could add: "Its §0.7 cites Completed/NumberFieldArithmetic §§4.2 and 6.4, a new supplier; 3.5 and 3.6 now carry *ButheVerified*, *Schoenfeld1976Range* and *SchoenfeldMertensRange*, the hypotheses of ExplicitPrimeCounting §4.10."

## N01 — Two pointers to *SchoenfeldMertensRange* point to §4.10, which uses it, not §1.8, which states it

The `*Needs:*` line of 3.6 (line 1514) says "*SchoenfeldMertensRange* of ExplicitPrimeCounting §4.10", and the Layer 3 Dependencies (line 1531) list `§§2.2, 4.7, 4.10`. The hypothesis list (line 250) and the contract (line 3555) already say §1.8. The two lines could say the same.

## N02 — The rewritten sentences of 3.5 and 6.4 keep locators by line of a text extraction

These appear in 3.5 ("`garcialee2022artin` lines 121–131, Lemma 3", line 1343; "lines 24–29, Theorem 1", line 1368) and in 6.4 ("lines 56–61", "lines 163–168", "lines 70–76", "lines 40–41", lines 2578–2586). A reader holding the published paper can use only the theorem numbers, as the new contract for §6.8 already does ("`mcgowntrevinotrudgian2016` Lemma 1"). Untouched text: the same form occurs throughout the README (for instance in the list of computational hypotheses and in 6.5), which is for a separate pull request.

## Earlier review

- The previous review, of the same text at #3027 (`9b33c79`), had no finding and no small correction. Its format notes N01 and N02 are not taken up and stand above. Its N03 (name Mathlib's `NumberField.rootDiscr` in 0.7) is not taken up either and is not repeated.

## Verified sound

Citations of other roadmaps in the added and changed sections (0.7, the hypothesis list, 3.5, 3.6, 6.4, the contracts):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.7 | NumberFieldArithmetic §4.2 (under `Completed/`) | yes, on `main` (README line 1123) | yes | `relDiscr A C = relDiscr A B^[M:L] · relNorm(relDiscr B C)`; with `A = ℤ` this is `serre1981` (3); realised as Tau Ceti `TauCeti.relDiscr`, `relDiscr_tower` |
| 0.7 | NumberFieldArithmetic §6.4 (under `Completed/`) | yes (line 1818) | yes | number fields: `v_P(𝔡) = e − 1` if tame, `e ≤ v_P(𝔡) ≤ e − 1 + v_P(e)` if wild; both give the route's bound |
| 3.5 | ExplicitPrimeCounting §4.10 | yes, on `main` (line 3411) | yes | `< (3 log x + 4)/(8π√x)` for `x ≥ 13.5` under `RiemannHypothesis`, `ButheVerified`, `Schoenfeld1976Range`, *SchoenfeldMertensRange*: the four that 3.5 carries |
| hyp. list, 3.5, 3.6 | ExplicitPrimeCounting §1.8 | yes (line 1226) | yes | *SchoenfeldMertensRange* on `[13.5, 2657]`, the same inequality as README line 250 |
| 3.5, 3.6 | ExplicitPrimeCounting §1.3 | yes (line 937) | yes | `ButheVerified`, `Schoenfeld1976Range` |
| 3.5 | LFunctions Layer 0 | yes, on `main` (line 182) | yes | the record, its card `ofSeries` and the agreement, continuation and functional-equation predicates are Tau Ceti's; `AnalyticLFunctionData.ofSeries` is at the pin (`NumberTheory/LFunctions/Data/Series.lean`) |
| 3.5 | LFunctions Layer 3 | yes (line 508; §3.5 at line 675) | yes | `completedDedekindZeta K` and `dedekindZetaData K` with `dedekindZetaData_hasFunctionalEquation`: the `Λ_K` whose quotient by `Λ_ℚ` completes `𝒬_K` |
| 3.5 | AnalyticNumberTheoryPartI §2.18 | yes, on `main` (line 1571), identical at this head (line 1669) | yes | native `TauCeti.EulerProductData` from local polynomials with inverse roots `|α| ≤ 1`, padded to a common degree; covers `𝒬_K`'s roots of unity |
| 3.5 | ExplicitZetaBounds §2.1 | yes, on `main` (line 676) | yes | at `n = 1`, `Γ(z) = √(2π) exp((z − 1/2) Log z − z + ξ(z))`, `|ξ(z)| ≤ 1/(12 sin²(δ/2)|z|)` on `|arg z| ≤ π − δ`, as the contract quotes |
| 3.5 | ExplicitZetaBounds §2.5 | yes (line 750) | yes | two-sided bound for `|Γ(σ + it)|`, `σ > 0`, `t ≠ 0`, lower factor `e^{−σ³/(3t²)}`, upper `e^{1/(6|s|)}` |
| 3.6 | AnalyticNumberTheoryPartI §2.42 | yes, on `main` (line 1990), identical at this head (line 2088) | yes | ERH(`K`) on `0 < Re s < 1`, the `DedekindERH K` of the contracts; it omits `ζ_K(1/2) ≠ 0`, which 3.6 carries separately |
| 3.6 | ExplicitZetaBounds §2.1 | yes (line 676) | yes | as for 3.5: the gamma factors of the smoothed approximation's contour |
| 3.6 | ExplicitZetaBounds §2.5 | yes (line 750) | yes | as for 3.5 |
| 3.6 | ExplicitZetaBounds §6.1a | yes (line 2187) | yes | for `j ≥ 1`, `c > max(κ_a, 0)`, `x > 0`, `F` absolutely convergent on `Re z > κ_a` (line 2155); 3.6 takes `j = 1`, `F = log L` of `𝒬_K`, `κ_a = 1` |
| 3.6 | ExplicitMultiplicativeFunctions §8.1 | yes, on `main` (line 3262) | yes | RH form: under `RiemannHypothesis` and §4.7's estimate, `e^{−ε_RH(x)} < e^γ (log x) ∏_{p ≤ x}(1 − 1/p)` for `x ≥ 24.4`, covering 3.6's `x ≥ 5·10⁵` |
| 6.4 | ExplicitPrimeCounting §6.8 | yes (line 4090) | yes | both clauses, same `c(p, x)`, `x ≥ 1`; twisted clause under *ZetaLogDerivRecord* and `DirichletGRH χ`, principal clause under `RiemannHypothesis` and both records |
| hyp. list, 6.4 | ExplicitPrimeCounting §1.6 | yes (line 1158) | yes | `|γ − 0.5772156649| < 10⁻⁹` for `Real.eulerMascheroniConstant` |
| hyp. list, 6.4 | ExplicitZetaBounds §0.4b | yes (line 336; the record in its list) | yes | the four values `+ O*(10⁻⁶)`, the last the derivative of the quotient `ζ′/ζ` |
| 6.4 (through §6.8) | AnalyticNumberTheoryPartI §1.6 | yes, at this head (line 990) | yes | `DirichletGRH χ` is the clause of `GRHMod p` for one `χ`; `RiemannHypothesis` by primitive induction to conductor `1` |
| 6.4 | ExplicitMultiplicativeFunctions §9.1 | yes (line 3556) | yes (untouched) | Robin's bound for `ω` under *PrimorialTableVerified* |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.7 against `serre1981` Prop. 5 (6) (line 249) | Serre's `n_E(1 − 1/n)`, `n = [E:K]` | `n_K·n(1 − 1/n) = n_K([E:K] − 1)`; last term `n_E log n` on both sides | same statement | none |
| 0.7, degenerate cases | `E = K`; `E/K` unramified | `0 ≤ 0 + n log 1 = 0`; `P = ∅`: `0 ≤ [E:ℚ] log[E:K]` | holds | none |
| 0.7, root-discriminant form | (3) divided by `[E:ℚ] = n[E:K]` | `log ρ_E = log ρ_K + log N(𝔡)/[E:ℚ]`; `n([E:K]−1)/(n[E:K]) = 1 − 1/[E:K]` | as stated | none |
| 0.7, route at `p` | `v_𝔭(𝔡) = Σ f_P v_P(𝔇)`, Galois: `e_P = e ∣ [E:K]` | `≤ [E:K] − 1 + [E:K]·e_𝔭 v_p([E:K])`; `Σ f_𝔭 ≤ n`, `Σ e_𝔭 f_𝔭 = n` | `(n([E:K]−1) + [E:ℚ] v_p([E:K])) log p`, as stated | none |
| 0.7 Checks | `ℚ(i)`; `ℚ(√5)`; `ℚ(ζ₈)` | `2 log 2 ≤ 3 log 2`, root form `log 2 ≤ 1.5 log 2`; `log 5 ≤ log 5 + 2 log 2`; `8 log 2 ≤ 11 log 2` | all true | none |
| 0.7 non-Galois Check (Prop. 4; §1.4 Exemple, line 284) | `ℚ(√2)`, `ℚ(3^{1/3})`, `ℚ(2^{1/4})` | `d = 8 = 2·2²`; `243 = 3²·3³`; `2048 = 2³·4⁴`; bound `(n−1) log p + n log n` equals `log d` | equality, as stated | none |
| 3.5 Mertens lemma (`garcialee2022artin` Lemma 3, line 121) | `x = 13.5`; the hypotheses | `(3 log 13.5 + 4)/(8π√13.5) = 11.808/92.343 = 0.127871 < m(13.5) = 0.155306`; source: RH, §4.10 above `13.5`, computation below | route gives `<` on `x ≥ 1.048` | none |
| 3.5 Duke theorem (Theorem 1, line 24); 3.6 (Corollary 2, line 62) | constants | `13.53 m`; `e^{−17.81(n−1)}/log log d_K`, `(e^{17.81} log log d_K)^{n−1}`; five pairs as printed | agree; only the hypothesis lists changed | none |
| 6.4 Theorem 2 with the records (line 56) | `p = 10⁹ + 7`, `ω(p−1) = 2` | `(1.6·3·20.7233)² = 9894.7 < √p − 2 = 31620.8`; source constant `8/5`, `p ≥ 10⁹` | Check stands; Lean matches README | none |
| 6.4, `GRHMod p` gives Bach's hypotheses | `GRHMod p` against `DirichletGRH` (ANT I §1.6) | identical clause per `χ`; principal `χ` mod `p` → conductor `1` → `RiemannHypothesis` | supplied | none |
| Bach's lemma (§6.8) at the boundary | `x = 1` | empty sums: `1/2 ≤ 1/20 + 3`; `0 ≤ c(p, 1) log p` | holds | none |
| `ZetaLogDerivRecord` (Lean) | Euler–Maclaurin to `N = 30`; `s = −1` by the functional equation | `−0.5699609930`, `−1.5052353557`, `1.9850537244`, `−0.9379851996`; distances `7·10⁻⁹`, `3.6·10⁻⁷`, `2.8·10⁻⁷`, `2.0·10⁻⁷` | each `≤ 10⁻⁶`: true, so not vacuous | none |
| `EulerGammaEnclosure` (Lean) | `γ = 0.5772156649015329` | distance `1.5·10⁻¹²` | `< 10⁻⁹`: true | none |
| C01: GRHFWB §6.27 against 6.4 | givens of each | §6.27: `GRHMod p` and four verifications; 6.4: these plus `ZetaLogDerivRecord`, `EulerGammaEnclosure` | two hypotheses neither carried nor discharged | small correction |

- Source locators checked against the text: 14 (`serre1981` (3), Prop. 4, Prop. 5 (6), §1.4 Exemple, pages 123–201; `garcialee2022artin` Theorem 1, Corollary 2, Lemma 3; `schoenfeld-1976` Corollary 2 (6.21); `mcgowntrevinotrudgian2016` Theorems 1–3, Lemma 1, the proof of Theorem 1; `hasanalizadeshenwong2022` Table 1).
- Seeded sample: 0.7 and 3.5 lie in changed text and were checked as above. The other thirteen targets are untouched and unaffected. The README flags no locator as unverified: the remark in 4.1 on Trudgian's ranges concerns the source, and the repaired triple `(0.296, 3.971, 3.969)` it relies on matches Table 1 (line 76).
- Library declarations opened at the pin: Mathlib `NumberField.discr` (`NumberTheory/NumberField/Discriminant/Defs.lean`), `differentIdeal` (`RingTheory/DedekindDomain/Different.lean`), `Ideal.absNorm` (`RingTheory/Ideal/Norm/AbsNorm.lean`), `Ideal.ramificationIdx` (`RingTheory/RamificationInertia/Ramification.lean`), `NumberField.rootDiscr`; Tau Ceti `TauCeti.relDiscr`, `relDiscr_tower`. Neither library proves Serre's bound. Tau Ceti's `li` bounds take the `γ` enclosure as an inline hypothesis, not as a named declaration.
- Cross-roadmap citations resolved: 20 rows above. ExplicitPrimeCounting, ExplicitZetaBounds, LFunctions, ExplicitMultiplicativeFunctions and Completed/NumberFieldArithmetic are unchanged on `main` since the merge base. Consumers of the changed sections on `main`: GeneralizedRiemannHypothesisFromWindowBounds §6.27 (C01) and §6.29, which proves its own Schoenfeld estimate and is unaffected.
- Record: compared with the README at `2eed295`, no layer, heading or item is removed or renumbered; the text removed is the two gap contracts and their tokens; 0.7 and one contract subsection are added. In `Suggested.lean` no declaration is removed. The folder is identical to its version at #3027's head.
- Dependency check: `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean`: 16 `sorry` warnings, no error. The elaborated type of `leastPrimePrimitiveRoot_le_grh` carries `GRHMod p`, `ZetaLogDerivRecord` and `EulerGammaEnclosure`, as 6.4 states. The docstring's claim that neither library nor the owners' Lean files declare the records holds: on `main` neither ExplicitZetaBounds' nor ExplicitPrimeCounting's file declares them, and at the open heads only this pull request and #3027 do. Every automatic check passed; the only note was the bare `import Mathlib` (form only). The one-tactic probe was not run: the change adds no theorem, and the two definitions are true hypotheses with real bodies.
- Pull request text: its sentences on this folder agree with the head (C02 for the omission). Every file changed outside the folder lies in a folder this pull request owns. The downstream-use check belongs to a full review and was not repeated.

Overlap check: I read the scope of ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (at #3027: its §3.5 cites 6.4 and its §4.6 cites 3.5–3.6), ExplicitZetaBounds, ExplicitPrimeCounting, ExplicitMultiplicativeFunctions, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds and AnalyticNumberTheoryPartI. Shared objects: the two records, owned by ExplicitZetaBounds §0.4b and ExplicitPrimeCounting §1.6 and restated in this Lean file only to make 6.4 statable; and Serre's relative bound, owned here (0.7), which PadicExtensionFamilies explicitly leaves to the number-field roadmaps and no other roadmap states. Nothing else is shared.

Source independence: changed passages only. I compared 7 passages (the statement, route and Checks of 0.7; the Mertens lemma of 3.5; the statements of 6.4; the contracts for §4.10 and §6.8) with 4 sources (`serre1981`, `garcialee2022artin`, `schoenfeld-1976`, `mcgowntrevinotrudgian2016`): nothing is shared beyond formulas. 0.7 is English prose written from a French text, and its route is organised by the different rather than by the source's Propositions 1–3. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields: ideal counts, residues, zero-free regions, class-number and Chebotarev bounds (Louboutin 2000–2017, Kadiri 2012, Garcia–Lee 2022, Kadiri–Ng–Wong 2019, McGown–Treviño–Trudgian 2016). 0.7 is Serre's 1981 discriminant bound, an input to his effective Chebotarev applications. This rests on the README's summary and references and on `serre1981` §§1–2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
