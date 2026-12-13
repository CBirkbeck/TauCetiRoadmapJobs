# Review of ExplicitNumberFields (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `66d1f26`. Checked in full: the new 0.7 (Serre's bound, against `serre1981` §§1.3–1.4, with every Check recomputed), the replacement of the two declared gaps by citations of ExplicitPrimeCounting §4.10 and §6.8 with the finite verifications those sections carry (3.5, 3.6, 6.4, the hypothesis list, the supplier contracts), and the two record definitions and the changed headline of `Suggested.lean`, whose four values of `ζ′/ζ` and the enclosure of `γ` were recomputed. No finding; no small correction; three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — Two pointers to *SchoenfeldMertensRange* name §4.10, where it is used, not §1.8, where it is stated

The `*Needs:*` line of 3.6 (line 1514) says "*SchoenfeldMertensRange* of ExplicitPrimeCounting §4.10", and the Layer 3 Dependencies (line 1531) list `§§2.2, 4.7, 4.10` only. ExplicitPrimeCounting states the predicate in its §1.8; §4.10 takes it as a hypothesis. The hypothesis list (line 250) and the supplier contract (line 3555) already say §1.8; the two lines could say the same.

## N02 — Locators by line of an extraction remain in the sentences this change rewrites

In 3.5 ("`garcialee2022artin` lines 121–131, Lemma 3", "lines 24–29, Theorem 1") and 6.4 ("lines 56–61, Theorem 2", "lines 163–168, Theorem 3", "lines 70–76") the line numbers name a place only in a private text extraction; a reader of the published paper can use the theorem number alone, as the new contract for §6.8 does ("`mcgowntrevinotrudgian2016` Lemma 1"). Untouched text: the same form occurs throughout the README (for instance 6.5 and the list of computational hypotheses), which is for a separate pull request.

## N03 — The root-discriminant form of 0.7 could name Mathlib's `NumberField.rootDiscr`

As in the two previous reviews: the pinned Mathlib has `NumberField.rootDiscr` (`Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean`) and the pinned Tau Ceti has `TauCeti.NumberField.relDiscr_tower` (`TauCeti/NumberTheory/NumberField/Discriminant/Relative.lean`); the `*Needs:*` line of 0.7 names neither.

## Previous findings

- none: the previous report, of `a918dfc`, had no finding. Its small correction C01 (two supplier contracts still written as gaps) is repaired: 3.5 now reads "Schoenfeld's bound (ExplicitPrimeCounting §4.10, under the first four)", 6.4 "Bach's lemma (ExplicitPrimeCounting §6.8) under `GRHMod p` and the two records", the two contract paragraphs are contracts for §4.10 and §6.8, and no gap token or "must provide" line remains in the README. The statements that use them carry the suppliers' predicates, as that correction asked. Its format note N01 is not taken up and stands as N03.

## Verified sound

Citations of other roadmaps in the `*Needs:*` lines of the added and changed sections (0.7, 3.5, 3.6, 6.4):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.7 | NumberFieldArithmetic §4.2 | yes, on `main` under `Completed/` (README line 1123) | yes | `relDiscr A C = relDiscr A B ^ [M:L] · relNorm (relDiscr B C)`; with `A = ℤ` this is `serre1981` (3) |
| 0.7 | NumberFieldArithmetic §6.4 | yes, under `Completed/` (line 1818) | yes | for number fields: `v_P(𝔡) = e − 1` iff tame, `e ≤ v_P(𝔡) ≤ e − 1 + v_P(e)` if wild; both give the bound of the route |
| 3.5 | ExplicitPrimeCounting §4.10 | yes, on `main` (line 3411) | yes | `< (3 log x + 4)/(8π√x)` for `x ≥ 13.5` under `RiemannHypothesis`, `ButheVerified`, `Schoenfeld1976Range`, *SchoenfeldMertensRange*: the four that 3.5 carries |
| 3.5 | LFunctions Layers 0, 3 | yes (lines 182, 508) | yes (untouched; heading and subject confirmed) | completed L-function data; Dedekind zeta |
| 3.5, 3.6 | ZerosOfLFunctions 5.5, 5.6, Layer 9 | yes, at this head (lines 1116, 1130, 2766) | yes (untouched; heading and subject confirmed) | Hadamard at order one and its L-function corollaries |
| 3.5 | AnalyticNumberTheoryPartI §2.18 | yes, at this head (line 1669) | yes (untouched) | the unit-disc coefficient construction |
| 3.5, 3.6 | ExplicitZetaBounds §§2.1, 2.5 (3.6 also §6.1a) | yes (lines 676, 750, 2187) | yes (untouched) | gamma-function bounds; Landau's Perron identity |
| 3.6 | 3.5's use of ExplicitPrimeCounting §4.10 (*SchoenfeldMertensRange*) | yes | yes | predicate stated in §1.8 (line 1238), used by §4.10: N01 |
| 3.6 | ExplicitPrimeCounting §2.2, §4.7 | yes (lines 1438, 3320) | yes (untouched) | Schoenfeld's and Lee–Nosal's bounds under RH |
| 3.6 | AnalyticNumberTheoryPartI §2.42 | yes (line 2088) | yes (untouched) | `DedekindERH` |
| 3.6 | ExplicitMultiplicativeFunctions §8.1 | yes (line 3262) | yes (untouched) | the explicit Mertens product |
| 6.4 | ExplicitPrimeCounting §6.8 | yes, on `main` (line 4090) | yes | both clauses with the same `c(p, x)` and `√x/20 + 3`, for `x ≥ 1`; twisted clause under *ZetaLogDerivRecord*, principal under `RiemannHypothesis`, *EulerGammaEnclosure*, *ZetaLogDerivRecord* |
| 6.4 | ExplicitPrimeCounting §1.6 | yes (line 1158) | yes | `|γ − 0.5772156649| < 10⁻⁹` |
| 6.4 | ExplicitZetaBounds §0.4b | yes (line 336; the record at line 387) | yes | the four values, each `+ O*(10⁻⁶)`, the last the derivative of the quotient |
| 6.4 | ExplicitMultiplicativeFunctions §9.1 | yes (line 3556) | yes (untouched) | Robin's bound for `ω` under *PrimorialTableVerified* |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.7 against `serre1981` Prop. 5 (6) (line 249) | Serre's `n_E(1 − 1/n)`, `n = [E:K]` | `n_E(1 − 1/n) = n_K·n − n_K = n_K([E:K] − 1)`; last term `n_E log n` both sides | same statement | none |
| 0.7 degenerate | `E = K`; unramified `E/K` | `0 ≤ 0 + n·log 1 = 0`; `0 ≤ [E:ℚ] log [E:K]` | holds | none |
| 0.7 Checks | `ℚ(i)`; `ℚ(√5)`; `ℚ(ζ₈)` | `2 log 2 ≤ 3 log 2`; `log 5 ≤ log 5 + 2 log 2`; `8 log 2 ≤ 3 log 2 + 8 log 2` | all true; root form `log 2 ≤ 1.5 log 2` | none |
| 0.7 root-discriminant form | divide by `[E:ℚ] = n[E:K]` with (3) | `n([E:K] − 1)/(n[E:K]) = 1 − 1/[E:K]`; `[E:ℚ] log[E:K]/[E:ℚ] = log [E:K]` | as stated | none |
| 0.7 route, contribution of `p` | `v(𝔡) = gf·v_P(𝔇)`, `v_P(e) = e·e_v·v_p(e)` | `v(𝔡) ≤ [E:K](1 − 1/e) + [E:K] e_v v_p(e) ≤ [E:K] − 1 + [E:K] e_v v_p([E:K])`; `Σ f_v ≤ n`, `Σ e_v f_v = n` | `(n([E:K] − 1) + [E:ℚ] v_p([E:K])) log p` | none |
| 0.7 non-Galois Check (Prop. 4; §1.4 Exemple, line 284) | `ℚ(√2)`; `ℚ(3^{1/3})`; `ℚ(2^{1/4})` | `d = 8 = 2·2²`; `243 = 3²·3³`; `2¹¹ = 2³·4⁴`; bound `(n − 1) log p + n log n` equal | equality, as stated | none |
| 3.5 Mertens lemma (`garcialee2022artin` Lemma 3, line 121) | `x = 13.5`; strictness | `(3 log 13.5 + 4)/(8π√13.5) = 11.808/92.343 = 0.12787 < m = 0.15531`; `m − ` Schoenfeld `= 5/x² > 0` | route gives `<` on `x ≥ 13.5` | none |
| 3.5 Duke theorem (Theorem 1, line 24) and 3.6 (Corollary 2, line 62) | constants | `13.53·d`; `e^{−17.81(n−1)}/log log` and `(e^{17.81} log log)^{n−1}`; five pairs as printed | agree; only the hypothesis lists changed | none |
| 6.4 Theorem 2 with the records | `p = 10⁹ + 7`, `ω = 2` | `(1.6·3·20.7233)² = 9894.6 < √p − 2 = 31620.8` | Check stands | none |
| 6.4, principal clause needs RH | `GRHMod p → RiemannHypothesis` (0.5) | principal character mod `p`: `(1 − p^{−s}) ζ(s)`, extra zeros on `Re s = 0` only | supplied by `GRHMod p` | none |
| Bach's lemma at the boundary | `x = 1` | empty sums: `1/2 ≤ 1/20 + 3`; `0 ≤ c(p,1) log p` | holds | none |
| `ZetaLogDerivRecord` (Lean) | the four values, 50-digit Euler–Maclaurin | `−0.5699609931`, `−1.5052353558`, `1.9850537244`, `−0.9379851995`; distances `7·10⁻⁹`, `3.6·10⁻⁷`, `2.8·10⁻⁷`, `2.0·10⁻⁷` | each `≤ 10⁻⁶`: true, not vacuous | none |
| `EulerGammaEnclosure` (Lean) | `γ = 0.57721566490153…` | distance `1.5·10⁻¹²` | `< 10⁻⁹`: true | none |
| The records against the library | Tau Ceti `eulerMascheroniConstant_gt_d5`, `_lt_d5` (`TauCeti/NumberTheory/Harmonic/Remainder.lean`) | only `0.57721 < γ < 0.57722` | weaker; no declaration of either record at the pins or in another roadmap's Lean file | none |

- Source locators checked against the text: 8 (`serre1981` (3), Prop. 4, Prop. 5 (6), §1.4 Exemple; `garcialee2022artin` Lemma 3, Theorem 1, Corollary 2; `mcgowntrevinotrudgian2016` Lemma 1).
- Seeded sample: of its fifteen targets only 3.5 lies in a changed passage; it was checked as above. The others are untouched and unaffected.
- Library declarations opened at the pin: `NumberField.rootDiscr`, `differentIdeal`, `Ideal.ramificationIdx`, Tau Ceti `relDiscr`, `relDiscr_tower`, the two decimal bounds for `γ`.
- Cross-roadmap citations resolved: 22 sections in 8 roadmaps (table above); ExplicitPrimeCounting, ExplicitZetaBounds and Completed/NumberFieldArithmetic are not changed by this pull request.
- Record: against the README at `66d1f26` no layer, heading or item is removed or renumbered; the text removed is the two gap contracts and their tokens; added are 0.7 and one supplier subsection. No Lean declaration removed.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean`: 16 `sorry` warnings, no error. The elaborated type of `leastPrimePrimitiveRoot_le_grh` was compared with 6.4: it carries `GRHMod p`, `ZetaLogDerivRecord` and `EulerGammaEnclosure`, as the README states. The automatic checks all passed; they note the bare `import Mathlib` (form only). The one-tactic probe was not run: the change adds two definitions with real bodies and two hypotheses to one theorem whose conclusion is unchanged.
- Pull request text: the description's sentences on this folder (it gains §0.7 citing Completed/NumberFieldArithmetic §§4.2 and 6.4; 3.5 and 3.6 cite ExplicitPrimeCounting §4.10 and 6.4 its §6.8; the headline takes the two records, declared here) agree with the head. Every file changed outside the folder lies in a folder the pull request owns. The downstream-use check belongs to a full review and was not repeated.

Overlap check: read ExplicitPrimeCounting (§§1.6, 1.8, 4.10, 6.8, its scope and consumers), ExplicitZetaBounds (§0.4b) and AnalyticNumberTheoryPartI (§§1.6, 2.42), and searched every roadmap on `main` and at the open heads, GeneralizedRiemannHypothesisFromWindowBounds among them, for the objects of the change; nothing shared. The two records stay with their owners (ExplicitZetaBounds §0.4b, ExplicitPrimeCounting §1.6): no other `Suggested.lean`, on `main` or at an open head, declares them, and the definitions here restate them only to make the headline of 6.4 statable. Serre's relative bound is stated nowhere else; PadicExtensionFamilies §7 bounds the root discriminant of a Galois closure over `ℚ` by local slopes, a different statement over the base `ℚ` only.

Source independence: changed passages only: 5 passages (the statement, route and Checks of 0.7; the Mertens lemma sentence of 3.5; the contracts for §4.10 and §6.8) compared with 3 sources (`serre1981`, `garcialee2022artin`, `mcgowntrevinotrudgian2016`), none shared beyond formulas; 0.7 is in English from a French text and orders its route by the different, not by the source's Propositions 2–3; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields (ideal counts, residues, zero-free regions, class-number and Chebotarev bounds: Louboutin 2000–2017, Kadiri 2012, Garcia–Lee 2022, Kadiri–Ng–Wong 2019, McGown–Treviño–Trudgian 2016); 0.7 is Serre's 1981 discriminant bound, an input of his effective Chebotarev applications. Rests on the README's summary and references and on `serre1981` §§1–2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
