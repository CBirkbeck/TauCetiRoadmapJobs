# Review of PartitionFunctionAsymptotics (pull request #4338 at f158210)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the earlier review is repaired (2.2 now takes the Frobenius coordinates from SymmetricFunctions §2.3 and keeps only the set form, the bridge and surjectivity), and every identity, constant, inequality of the routes and numerical Check that I recomputed is correct; `Suggested.lean` elaborates with its 34 `sorry` warnings and no error. There are two small corrections and three format notes, none blocking. For the human reviewers: the stated reuse of the author's own formalisation, the Durfee file that Tau Ceti has gained after the pin, and three books that could not be read.

## C01 — The description lists AnalyticCombinatoricsSingularityAnalysis as an open pull request; it is on main

The description says "Open PRs: none consumed, so there is no depends-on block. AnalyticCombinatoricsSingularityAnalysis (#3472; its Layer 6, Hayman admissibility) is named in Scope as a neighbour and not used." That roadmap is now on main (`TauCetiRoadmap/AnalyticCombinatoricsSingularityAnalysis/README.md`, "Layer 6: saddle points and Hayman admissibility"), and it does not treat the partition generating function, as Scope says. The sentence would read: under "On main", "AnalyticCombinatoricsSingularityAnalysis (Layer 6, Hayman admissibility) is named in Scope as a neighbour and not consumed", and "Open PRs: none named".

## C02 — Two entries under "Consumed, not restated" in Scope say themselves that nothing is consumed

In Scope and ownership the list headed "Consumed, not restated" contains ModularForms 0.2 ("Only its case `γ = S` enters here, and that is Mathlib's `ModularForm.eta_comp_eq_csqrt_I_inv`") and AsymptoticExpansions Layer 5 ("it uses none of Layer 5"). A reader who takes the heading at its word counts two suppliers that no *Needs* line and no supplier contract names. Both entries would sit under the next list, "Named, not used by a route", with their text unchanged.

## N01 — Three decimals followed by "…" are rounded up, the others are truncated

`0.0553…` in the negative control of 4.2 is `0.05526…`, `5.1807…` in 3.2 is `5.18066…`, and `6.3890561…` in 3.1 is `6.38905609…`. All other values in the Checks are truncations; write these three the same way.

## N02 — The asymptotic formula of 5.3 has no locator, and one is at hand

Flajolet–Sedgewick, Note VIII.24, p. 579, names the partitions into distinct odd summands among the cases of Meinardus' method (without printing the formula). Citing it at the headline of 5.3, with the words "the constant is derived here", would tell a reader that the statement is in the literature's range and not new.

## N03 — `Suggested.lean` still states twenty route lemmas beside the fourteen headlines, and thirty-seven `#check` lines

None of the twenty closes by one tactic, so none is padding, and the module docstring separates them from the headlines. The file would be a sharper acceptance test with the headlines alone; the README already carries the others as targets.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 multiplicities | all, odd, `≤3` parts; `d ≤ 5`, `j ≤ 5`, `n ≤ 22`; `n=4,d=1` | brute force equal on both sides; ones in partitions of 4: 7 = 3+2+1+1 | true | none |
| 1.2 recurrence | `S` = all, odd, `≤3`, empty, primes, `n ≤ 40`; `n=4`; distinct `n=5` | all equal; 3+6+4+7 = 20 = 4·5; 2+2+4+1+6 = 15 = 5·3; `σ₀` control 12 | true; DLMF 26.10.11, 26.10.6, 26.9.9, 27.14.7 read | none |
| 1.3 log derivative | `k ≤ 30`; `k=5` | `k e_k = −∑σ(j)e_{k−j}` at every `k`; −(0+0−4−7+6) = 5 | true; DLMF derives 27.14.7 by logarithmic differentiation | none |
| 2.1 Durfee size | all partitions `n ≤ 22`; 75332 | Stanley form = diagonal count; transpose equal; `d² ≤ n`; 75332 gives 3, rows-from-1 control 2 | true | none |
| 2.2 set form, surjectivity | all partitions `n ≤ 22`; pairs `n ≤ 14`; 77421 | `#A=#B=d`, `ΣA+ΣB+#A=n`, injective; pair count = `p(n)`; arms 6,5,1, legs 4,2,0; beta numbers give arms | true; coordinates cited to SymmetricFunctions §2.3 | none |
| 2.3 self-conjugate | `sc(0..20)`; 665332; 54431 | list reproduced from `∏(1+q^{2i+1})`; both equal their conjugates | true | none |
| 2.4 Durfee decomposition | `n ≤ 22`, `k ≤ 7`; `n=9`; `n=2,k=0,1` | both sides equal everywhere; `n=9`: `k=1` and `k=3` give 1 each, `sc(9)=2` | true | none |
| 3.1 analytic API | `e⁻¹`; `0.3+0.4i`; `−0.9` | 1.98244090741287; 0.68937808 ≤ 6.38905609; 8.0355771 against 777563.2 | true | N01 |
| 3.2 elementary bounds | `t=1`; `n=0`; `n=100`; `n ≤ 10000` | 1.9824 ≤ 5.18067; max ratio 1 at `n=0`; 1.9057e8 ≤ 1.3807e11, control 7.54e7 fails | true; F–S (63), (66) | N01 |
| 3.3 eta, modular law | `z=1`, `0.3+0.2i`, `2−1.5i`; `z=2π` | relative difference 4e−16, 2e−15, 5e−16 (double precision); factor 1; `e^{1/12}` = 1.0869 | true; F–S (70) at `τ=z/2π`, DLMF 27.14.12–13 | none |
| 3.4 modular estimate | `t=10`, `2π`, `1` | 0.0198646 ≤ 0.0200631; 0.00187268 ≤ 0.00187444; bound 7.157e−18 | true; F–S (67) has `O(t²)` and `log √(2π)` = 0.918939 | none |
| 3.5 minor arcs | three points; grid `t=0.05, 0.02, 0.01`; `θ=t` | comparison holds; excess −15.46, −37.40, −73.98; `‖1−q‖²/(1.1t)²` = 1.57, 1.65 | true | none |
| 4.1 coefficient integral | `F=1/(1−e^{−z})`; half interval | only `m=n` survives; `∫₀^π e^{ikθ}dθ = 2i/k` for odd `k` | true | none |
| 4.2 major arc | `P` at `n=100, 1000, 10000` | `2 − v²/(1+iv)`; Simpson 1.69505, 1.74772, 1.76461 against 1.77245; control 0.16950, 0.05527, 0.01765 | true | N01 |
| 4.3 coefficient theorem | three constants; `F=P(e^{−2z})`; `C=0` | 0.144338, 0.189959, 0.225901; `C=π^{−1/2}`, `‖F(t+iπ)‖=F(t)`; `C=0` gives limit 0 | true | none |
| 5.1 Hardy–Ramanujan | `n=100, 1000, 10000` | 0.95628, 0.98605, 0.99557; control 0.81288; `2·2e ≤ e^{1/(132t)}` for small `t` | true; F–S (72), DLMF 27.14.8 | none |
| 5.2 distinct parts | same `n`; series to `q⁶⁰`; grid | 0.98235, 0.99458, 0.99830; `P·E(q²)` = `Q`; excess −8.3, −19.3, −37.6; `768^{1/4} − 4·3^{1/4}` = 0 | true; F–S Note VIII.24, DLMF 26.10.16, 26.10.2 | none |
| 5.3 self-conjugate | same `n`; series to `q⁶⁰`; grid | 0.96972, 0.98988, 0.99681; `P·P(q⁴)·E(q²)²` = `sc`; excess −4.96, −10.9, −20.8; `log 2/4 ≥ 1/6` | true | N02 |

- Downstream use: Hardy–Ramanujan (README Summary), 3 clauses: `p(n)` → Mathlib `Nat.Partition` with `Fintype.card`; `∼` → Mathlib `Asymptotics.IsEquivalent`; right side → Mathlib `Real.exp`, `Real.sqrt`; stated in `Suggested.lean` and elaborates.
- Downstream use: coefficient theorem 4.3 (README Summary), 5 clauses: series `F` → hypothesis with Mathlib `HasSum`; cone limit → `saddleCone` (Layer 4) and `nhdsWithin`; principal power → Mathlib `Complex.cpow`; minor-arc bound, `c` chosen before `t` → Mathlib `Real.rpow`, `Real.exp`; conclusion → `IsEquivalent`; elaborated type read.
- Downstream use: divisor-sum recurrence 1.2 (README Summary), 3 clauses: `p_S` → Mathlib `Nat.Partition.restricted`; `σ_S` → `Nat.divisors` with `Finset.filter`; identity in `ℕ` → 1.1.
- Earlier findings: R01 repaired ("They are consumed here and are not targets of this roadmap", 2.2); C01 repaired ("the adapter of the complex realization", 3.1); C02 repaired ("The hook `(m + 1, 1^k)`"); C03 repaired ("conjugate to each other, so `sc(2) = 0`"); C04 repaired in the description; N01, N03, N04 repaired; N02 and N05 partly (N03 above).
- Source locators checked against the text: 14 in Flajolet–Sedgewick (running heads 575–580: (63), (66), (67), (70), (72), Proposition VIII.6, Notes VIII.21–VIII.25, parts (i) and (ii) of Example VIII.8), 10 in the online DLMF (26.9.9, 26.10.2, 26.10.6, 26.10.11, 26.10.16, 27.14.7–27.14.10, 27.14.12–27.14.13, §27.14(iii) values).
- Library declarations opened at the pin: 15 (Mathlib `ModularForm.eta` in `NumberTheory/ModularForms/DedekindEta.lean`, `eta_comp_eq_csqrt_I_inv` in `Discriminant.lean`, `eulerFunction`, `hasProd_eulerFunction`, `hasSum_eulerFunction_pentagonalSeries`, `Nat.Partition.restricted`, `countRestricted_two`, `oddDistincts`, `hasProd_one_sub_X_pow`, `Real.cos_le_one_sub_mul_cos_sq`, `tprod_one_add_ne_zero_of_summable`; Tau Ceti `armLength_def`, `legLength_def`, `betaNumber`, `conjugate_parts`). Neither pin has a Durfee size, self-conjugate partitions or partition asymptotics.
- Cross-roadmap citations resolved on main: SymmetricFunctions §2.3 (coordinates, four facts, Check `(1, 0 | 1, 0)`); QSeriesPartitionsAndMockModularForms 2.4, 3.5, 4.3; ModularForms 0.2; AsymptoticExpansions Layers 5 and 8; SpecialFunctionsTheta 5.1; ArithmeticStatisticsPartIV 3.3; AnalyticCombinatoricsSingularityAnalysis Layer 6.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: 34 `sorry` warnings, no error, no `set_option`, no sorried data. `#check @name` for all 43 declarations on a copy of the file: the file has no `variable` line, so no binder is lost, and each elaborated type agrees with its README statement. One-tactic probe (`rfl`, `simp`, `simp` with the six definitions, `infer_instance`, `exact?`): 0 of 34 close (16 fail every tactic, 18 exhaust the default heartbeats without closing).
- Overlap check: read AnalyticCombinatoricsSingularityAnalysis, QSeriesPartitionsAndMockModularForms, SymmetricFunctions; Frobenius coordinates: owner SymmetricFunctions §2.3, cited; partition series and its complex realization: owner QSeriesPartitionsAndMockModularForms 3.5, cited; Durfee identity for all partitions: owner QSeriesPartitionsAndMockModularForms 4.3, not restated; Hayman admissibility: owner AnalyticCombinatoricsSingularityAnalysis Layer 6, not used. Searches of main and the open heads for Hardy–Ramanujan, Durfee, self-conjugate partitions, the circle method and Meinardus found no second owner (the Hardy–Ramanujan theorem of ProbabilisticAndMetricNumberTheory is the one on `ω(n)`).
- Source independence: 24 passages compared with 2 sources (14 Flajolet–Sedgewick, 10 DLMF), none shared; largest share Flajolet–Sedgewick, 14 of 37 locators; contents compared with Flajolet–Sedgewick: independent (its single section VIII.6 against Layers 3–5, which replace its Mellin analysis by the modular transformation and a general coefficient theorem). Stanley, Charalambides and Aigner could not be read.
- Research link: Layer 5 states the Hardy–Ramanujan asymptotic formula as in Flajolet–Sedgewick 2009, Proposition VIII.6, and DLMF 27.14.8; Layers 3–4 are the first step toward the Hardy–Ramanujan–Rademacher series and Meinardus' theorem (Flajolet–Sedgewick, Notes VIII.22–VIII.23). Rests on the README's "Beyond this roadmap" and on the text read.

## Not verifiable

- Stanley EC1 (Proposition 1.8.4, (1.80), Figures 1.16, 1.18, 1.33, Exercises 1.70 and 1.76, (1.129), pp. 63, 65, 115, 116, 161, 163; sampled targets 2.2, 2.3, 2.4): the sources service found no legal copy and did not accept the author's page; the statements themselves were checked by computation.
- Charalambides, Theorem 10.8 and Remark 10.4, pp. 387–388 (2.3): no legal copy found.
- Aigner, Exercise 3.77, p. 134, and "Aigner's second request" in the route of 1.2: no legal copy found.
- DLMF printed pages 627, 628, 646: only the online edition was read; equation numbers agree.
- The values the description gives for Tau Ceti after the pin, and the contents of the author's lean-COMB repository: not opened.
- "Equal to the bound to eight digits" in the first Check of 3.4: beyond double precision; it follows from `log P(x) = x + O(x²)` at `x = e^{−4π²}`.

## Source issues

- **Misprint** in DLMF at 27.14.7, printed p. 646: the source says the divisor sum inside the sum over k is taken at the fixed argument n; it should be taken at the summation index k; affects nothing; corrected in print at the online edition's erratum note to 27.14.7 (effective with version 1.0.11).

## For the human reviewers

- **Licence.** `TauCetiRoadmap/PartitionFunctionAsymptotics/README.md`, "Prior formalization": several statements agree in name and form with the author's own `bjbraams/lean-COMB` (Apache-2.0, commit 8341dcc), among them `selfConjugates`, `hasProd_selfConjugates`, `isEquivalent_card_partition`.
- **Scope.** The description says Tau Ceti's main, after the pin, has `YoungDiagram.durfeeSize` with another definition; the pin has none (searched). Section 2.1 becomes a second definition when the pin moves.
- **Not tested.** Stanley EC1 (8 locators), Charalambides (3) and Aigner (2) were not read; their wording and locators were not compared. The source with the largest share, Flajolet–Sedgewick, was read.
