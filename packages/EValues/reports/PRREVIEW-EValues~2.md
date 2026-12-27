# Review of EValues (pull request #9237 at da7b5c8)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the route of §5.1 target 2 calls a function an e-variable which is one only when the alternative on the second factor has mass at most `1`, while the target is stated for finite measures. Every stated target and every Lean statement I tested came out true, including the unconditional existence theorem of §3.2, which is stronger than the lemma it cites. There are nine small corrections and three format notes, none blocking. A human has to read the reuse policy for Statlib, which I could not open.

## R01 (P2) — In the route of §5.1 target 2, `x ↦ ∫⁻ Z(x, y)/Y*(y) dQ(y)` is not an e-variable for `S` when `Q` has mass above `1`

Target 2 is stated for finite `P` and `Q`, and its route (README line 426) says that this function "is an e-variable for `S`". An implementer who follows the route for a finite `Q` proves a false intermediate statement.

Take `𝓧 = 𝓨` a one-point space, `S = T = {δ}`, `Q = 2δ` and `Z = 1`. The e-variables for `T` are the constants `Y ≤ 1`, and `Y* = 1` is the numeraire for `Q`: `∫⁻ Y/Y* dQ = 2Y ≤ 2 = Q(0 < Y* < ∞)`. Then the function of the route is the constant `2`, and `∫⁻ 2 dδ = 2 > 1`. In general, exchanging the integrals gives `∫⁻ W dμ = ∫⁻ V/Y* dQ ≤ Q(0 < Y* < ∞)` for `μ ∈ S`, with `V(y) = ∫⁻ Z(x, y) dμ(x)` an e-variable for `T`; so `W` is `Q(0 < Y* < ∞)` times an e-variable for `S`.

Smallest change: write "is `Q(0 < Y* < ∞)` times an e-variable for `S`", and conclude `∫⁻ Z/(X* Y*) d(P.prod Q) ≤ P(0 < X* < ∞) · Q(0 < Y* < ∞)`, which is the bound target 2 needs. The target and its Lean statement are true as they stand.

## C01 — The extended integral is not in the Tau Ceti that the roadmap is pinned to

The Conventions (line 62) call `erealIntegral` Tau Ceti's, and "From Tau Ceti" (line 508) gives `TauCeti/MeasureTheory/Integral/EReal/Basic.lean` with `erealIntegral_mono` and `erealIntegral_eq_bot_iff`. At the pinned commit of Tau Ceti there is no directory `TauCeti/MeasureTheory/Integral/EReal/`, and `erealIntegral` occurs in no file of the library. The file `Suggested.lean` takes the definition, and the two actions on `EReal`, from the `Suggested.lean` of FDivergencesAndStatisticalInformation, whose docstring says that the integral is not in the pinned version. Say the same here: the integral is FDivergencesAndStatisticalInformation §5.1, and the three named lemmas are in a later Tau Ceti than the pinned one, or leave them out.

## C02 — The existence theorem for a bounded utility is stronger than the lemma cited for its route, and the route omits the step that closes the difference

§3.2 part 1 gives a numeraire for every utility bounded above. Larsson–Ramdas–Ruf, Lemma 2.9, gives the first-order condition only under the hypothesis `E[U'(X*) X*] < ∞`. The route (lines 330–331) derives the condition "from the concavity of `t ↦ ∫ U((1 − t) X + t Y) dP` and monotone convergence", which needs a lower bound: for `Y = 0` and `U(0) = −∞` every difference quotient has integral `−∞`.

The statement is true, and two sentences would say why. For `Y = 1 ∈ 𝓔` the quotients are bounded below by `U(1) − U(X)`, which is integrable, so `U'(X)(1 − X)` is integrable; hence `U'(X) X` is integrable, which is the hypothesis of Lemma 2.9 and also the clause "not `−∞`". For a general `Y`, apply the condition to `δ + (1 − δ) Y`, whose expected utility is finite, and let `δ ↓ 0` by Fatou's lemma, with the lower bound `−U'(X) X`.

## C03 — Most targets taken from the literature have no locator, and the definition of the numeraire differs from the cited one in its convention

Only §3.2 and §1.4 give locators. The others I matched are: Vovk–Wang, Proposition 2.1 (§1.2 target 3); Larsson–Ramdas–Ruf, Definition 2.1 and the paragraph after it (§3.1, uniqueness), Theorem 2.6 (the Summary's existence), Definition 3.1 and Lemma 3.3 (§4.1), Definition 3.4 (the projection), Theorem 3.6 with relation (3.3) and Theorem 3.13 (§4.2), Example 2.2 (§4.2 target 4). Add them at the claims.

Definition 2.1 of that paper uses `∞/∞ = 1` and the bound `1`; the README uses `∞/∞ = 0` and the bound `P(0 < X* < ∞)`. The two agree, because an e-variable may be set to `∞` on `{X* = ∞}`, which is null for the null hypothesis. One sentence in §3.1 saying so would spare a reader the comparison.

## C04 — Six results carry a name in the README that the Lean file does not declare

`IsEVarClass.exists_isLogNumeraireFor` (line 318) is `IsEVarClass.exists_isNumeraireFor_log` in Lean; `isLogNumeraireFor_iff` (line 291) is stated in Lean only for the e-variables, as `isNumeraire_iff`; `isEVar_liminf`, `IsNumeraireFor.eintegral_utility_le`, `IsEVarClass.inter` and `exists_isNumeraire` are declared nowhere. A reader cannot tell a proposed name from a declared one. Use one name for each result that is in the Lean file, and write the others in prose.

## C05 — `isRandEVar_iff_isEVar` asks an implementer for nothing

It closes with the term `⟨fun h ↦ ⟨measurable_id.lintegral_kernel, h.2⟩, fun h ↦ ⟨inferInstance, h.2⟩⟩`: the two structures differ by the measurability of the mean, which is one Mathlib lemma. Mark it as a sanity check of the two definitions, or keep it in the README only, where it is §1.1 target 3.

## C06 — MathematicalStatisticsFoundations does not define p-values

The Summary (line 38) says that roadmap "owns tests and p-values for parametric experiments", and the Scope (line 478) "p-values of families of tests". Its README has randomized tests and most powerful tests; "p-value" occurs only in the Benjamini–Hochberg count of its Layer 9, for given numbers. Keep the tests in both sentences and drop the p-values, so that the p-variables of §1.2 are read as this roadmap's own.

## C07 — The first Check of §3.1 does not say that `P` and `Q` are probability measures

"`S = {Q}` with `P ≪ Q`: the likelihood ratio `dP/dQ` is the numeraire" (line 305). For a probability measure `Q` and `P = 2Q` the ratio is the constant `2`, which is not an e-variable. The Conventions leave the mass of `P` to each statement, so say "probability measures `P ≪ Q`" here.

## C08 — The uniqueness of §3.1 target 2 is stated in Lean with a measurability hypothesis the README does not have

`IsNumeraireFor.ae_unique` assumes that both numeraires are a.e. measurable; the README states the target for an arbitrary set `𝓔` of functions. Add the hypothesis to the target, or say that `𝓔` consists of measurable functions there.

## C09 — The description still presents FDivergencesAndStatisticalInformation as an open supplier

"#9236 should merge first, and this branch is then rebased on `main`": that roadmap is on `main` now, with the revision of RenyiDivergenceAndPrivacy, and the files of both that this branch carries are identical to those of `main`. The text that would be right: "FDivergencesAndStatisticalInformation is on `main`; this branch needs a rebase, after which it changes only `TauCetiRoadmap/EValues/`."

## N01 — `Suggested.lean` imports the `Suggested.lean` of another roadmap

The file takes `erealIntegral` and the actions of `ℝ≥0` and `ℝ≥0∞` on `EReal` from the module of FDivergencesAndStatisticalInformation. A roadmap's file is meant to import Mathlib and Tau Ceti modules only; once Tau Ceti at the pin has the integral, import it from there.

## N02 — The README gives instructions about pull requests and describes the state of another library

"Take code from it", "Almost all of this roadmap is already formalized" and "Name the source files in the pull request description as well" are not timeless. The provenance table can stay as a statement of where each section is formalized and under which licence.

## N03 — The Summary calls `klIntegral` the Kullback–Leibler divergence

The second headline says "Kullback–Leibler divergence from `P` to the effective null", and the Check of §4.2 shows that Mathlib's `klDiv`, with its correction for the masses, gives a smaller value. A clause "without the correction for the masses" in the Summary would agree with §4.1.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 e-variables, Checks | `Ber(1/4)`, `(4,0)`, `(2,2/3)`, `(1,1)`; `δ_0`, `(1,∞)`; `S = ∅` | `1`, `1`, `1`; `1`; no constraint | true | none |
| 1.1 `isRandEVar_iff_isEVar` | term proof | closes with one Mathlib lemma | true, padding | C05 |
| 1.2 Markov and `IsEVar.isPVar_inv` | `α = 0`, `α = ∞`, `X = 1_A/α` | `μ{X = ∞} = 0`; trivial; equality `α` | true | none |
| 1.2 calibration, `IsPVar.isEVar_comp` | `f = u^(−1/2)/2`; `f = 1`, `p = 2`, `μ` of mass `2` | `∫ f = 1`, `f(0.01) = 5`; without `f = 0` on `(1, ∞]` integral `2` | true; hypothesis needed | none |
| 1.3 class; target 2 | weights `Σ_{k≤n} 2^(−k−1) + 2^(−n−1)`; `n 1_{(0,1/n)}` | sum `1`; lower limit `0`, integrals `1` | true | none |
| 1.4 Komlós | defect identity; `X_n = n`; Rademacher blocks | `½∫(e^(−Y_n) − e^(−Y_m))²`; limit `∞`; variance `1/(n² − n)` | true | none |
| 2.1 utilities, concavity on `[0, ∞]` | `a = 0` with `x = ∞`, `U x = ⊥`; `−1/x`; constant `0` | `0 • ∞ = 0`, `0 • ⊥ = 0` (elaborated); `U' = x^(−2)` | true | none |
| 2.2 `log`, `boundedLog` fields | `N = 1`, `x = 1`; `x = 0`, `∞`; `x = 0`, `y = ∞` | `log(1/2) = −0.693`; `⊥`, `log N`; `log N ≥ ⊥` | all five proof fields true | none |
| 2.3 `maxRandEVarUtility_eq_maxEVarUtility` | mean `∞`; both parts infinite; `x²` with coin `0`/`2` | Jensen bound `U(∞)`; both sides `⊥`; `2 > 1` | true for every `P` | none |
| 2.3 data processing; Check | `Ber(1/4)` against `Ber(1/2)`; merged points | `x = 2`, `y = 2/3`, `½ log(4/3) = 0.14384`; `0` | true | none |
| 3.1 `IsNumeraireFor`, `isNumeraire_iff` | `X = 0`, `X = ∞`, `Y = ∞` in `EReal` | integrand `Y/X − 1_{0<X<∞}`; `0 · ⊥ = 0`, `⊤ − ⊤ = ⊥` | equivalence true for finite `P` | none |
| 3.1 optimality, `maxEVarUtility_eq` | infinite `P`; `U'(∞) > 0` with `X = ∞`; `U(0) = ⊥` | integrand `⊥` or `⊤` on a set that must be null | true with no hypothesis on `P` | none |
| 3.1 uniqueness | `X = ∞ > Y`; `X = 0 < Y` | `D₂ = ⊤`; sum `(U'(0) − U'(Y)) Y > 0` | true | C08 |
| 3.1 Checks | `q ≤ 1/4`, `p ≥ 1/4`; `p < 1/4`; `P = 2Q` | slope `(16p − 4)/3 ≥ 0`, value `1` at `q = 1/4`; `4(1−p)/3 > 1`; ratio `2` | true for probability measures | C07 |
| 3.2 bounded utility | `Y = 1`; `Y = 0` with `U(0) = −∞`; `δ + (1 − δ)Y` | `U'(X)X` integrable; quotients `−∞`; Fatou applies | true, stronger than Lemma 2.9 | C02 |
| 3.2 logarithm, Checks | `δ_0`, `Ber(1/2)`: `(1, ∞)` and `(1/2, ∞)` | ratio integral `≤ 1/2`; `(1/2, ∞)` passes the bound `1` | true | none |
| 4.1 projection, effective null | `Q(·∣A)`; `{Ber 1/4, Ber 3/4}`; `δ_0` | mass `Q(A)`; `ripr = P`; `½ δ_0` | true | none |
| 4.2 strong duality | numeraire infinite on `B`, `P(B) > 0`; `P = 0`; `Q(·∣A)` | both sides `⊤` (`μ(B) = 0` on the effective null); `0 = 0`; `−log Q(A)` against `−log Q(A) + Q(A) − 1` | true | N03 |
| 4.2 single law | `P ≪ Q`; not `≪` | `∫ log(dP/dQ) dP`; `⊤ = ⊤` | true | none |
| 5.1 product numeraire | `Q = 2δ`, `Z = 1`; `Ber(1/4)²` | route's function `2`; bound `P(0<X*<∞) Q(0<Y*<∞)` holds; `4`, `2 · 0.14384` | target true, route false | R01 |
| 5.1 additivity, dependent `R` | finite masses; `(B, B)` | `Q(𝓨) a + P(𝓧) b`; `0 + 0 ≤ log 2` | true | none |
| 5.2 Bernoulli | `q = 0`, `q = δ`; `p = 1`; `(0, 4/3)` | `X false ≤ 1`, `δX true + (1−δ)X false ≤ 1`; `−log δ`; fails at `q = 0` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | target 6, the actions on `EReal` |
| 2.3 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | the integral, its order, the integral against `κ ∘ₘ μ` |
| 3.1 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | sums and order |
| 4.2 | FDivergencesAndStatisticalInformation §5.1 | yes, on main | yes | target 5, likelihood ratios |

- Downstream use: existence of the numeraire (`isNumeraire_numeraire`), 5 clauses: finite `P` → Mathlib `IsFiniteMeasure`; null of mass at most `1` → explicit hypothesis; `IsNumeraire` → §3.1; logarithm as a utility → §2.2; extended integral and action on `EReal` → FDivergencesAndStatisticalInformation §5.1 (not the pinned Tau Ceti, C01).
- Downstream use: strong duality (`maxEVarUtility_eq_iInf_klIntegral_effectiveSet`), 4 clauses: probability `P` → Mathlib; `maxEVarUtility` → §2.3; `effectiveSet`, `klIntegral` → §4.1 with Mathlib `llr`; null of mass at most `1` → explicit hypothesis. Both elaborate as written.
- Source locators checked against the text: 5 (LRR25 lines 144–158, 229–233, 273–290, 341–389, 397–424 and 469–489; VW21 lines 108–125).
- Library declarations opened at the pin: 14 (among them `InformationTheory.klDiv`, `MeasureTheory.llr`, `ProbabilityTheory.bernoulliMeasure`, `ENNReal.log`, `mul_meas_ge_le_lintegral`, `lintegral_liminf_le`, `lintegral_lintegral_swap`, `TauCeti.klBin`, `TauCeti.klDiv_bernoulliMeasure`); `erealIntegral` absent from Tau Ceti.
- Cross-roadmap citations resolved: FDivergencesAndStatisticalInformation §5.1, GeneralTheoryOfProcesses §3.1, MathematicalStatisticsFoundations, PortfolioTheory, DiscreteTimeFinance, all on main.
- Automatic checks: `depcheck: 164 roadmaps, 995 edges, 0 problem(s)`; `sections: 0 finding(s)`; no supplier gap; no fingerprint change in the folder. `metadata.toml`: `math.ST`, no `core` key, as a statistics roadmap should have.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings and nothing else. `#check @name` on 14 declarations: every hypothesis is in the signature, none lost to a `variable`. One-tactic probes: `isRandEVar_iff_isEVar` closes (C05); `isEVarClass_isEVar`, `maxRandEVarUtility_eq_maxEVarUtility`, `IsEVar.isPVar_inv`, `ripr_mem_effectiveSet` do not.
- Headline theorems: existence, uniqueness and optimality of the numeraire, strong duality, data processing, products: all stated in Lean.
- Filed text: none found.
- Overlap check: read HypothesisTestingExponents, RefinedMinimaxLowerBounds, FDivergencesAndStatisticalInformation, RenyiDivergenceAndPrivacy, PACBayesBounds; nothing shared. No roadmap on main or at an open head states e-variables, p-variables, numeraires of a null or the reverse information projection.

Source independence: 7 passages compared with 2 sources, none shared; largest share LRR25, 2 of 3 locators; contents compared with LRR25: independent (Layers 3 and 4 meet its Sections 2 and 3 in the order §4.1's needs force; Layers 1, 2 and 5 have no counterpart, its Sections 4 to 7 none here).

Research link: Layers 3 and 4 are the numeraire and the reverse information projection of Larsson–Ramdas–Ruf (2025), which extend the growth-rate optimal e-variables of Grünwald–de Heide–Koolen (2024); §1.2 is the calibration of Vovk–Wang (2021). It rests on the README's references and on the two texts read.

Scope: in scope by a maintainers' decision — the decision that this pull request is in scope; it meets the personal-mathematics test for §1.3, §2.3 target 3 and Layer 5, which only Statlib, the author's library, carries. Field: mathematical statistics. Headlines 1 and 2: Larsson–Ramdas–Ruf, Ann. Statist. 53(3) (2025), 1015–1043 (Crossref record); calibration: Vovk–Wang, Ann. Statist. 49(3) (2021) (arXiv journal reference).

## Filed text

Filed text: none found.

## Not verifiable

- Statlib at the commit the README names: its host is in no class of legal sources the fetching service knows, so the claims that it proves the targets, the authors of each file and the copyright lines of the provenance table were not checked.
- Delbaen–Schachermayer, Lemma A1.1, and Komlós (1967): not read; §1.4 was checked by its own route and against Lemma 2.8 of Larsson–Ramdas–Ruf, which cites that lemma.
- Grünwald–de Heide–Koolen and Ramdas–Wang: cited for no target; not read.

Automatic checks set aside as false positives: the scan for `sorry` inside definitions flagged `EVarUtility.log` and `EVarUtility.boundedLog`, whose function has a real body and whose `sorry`s are proof fields, each of which I checked to be true; the scan for changes outside the folder flagged the fingerprint record of RenyiDivergenceAndPrivacy, which belongs to the supplier's pull request and is identical to the file on main.

## Source issues

- none

## For the human reviewers

- Licence: the README (lines 28–34 and 512–560) tells contributors to copy Statlib files, Apache 2.0, with a set attribution, and says two authors agree. I could not open Statlib; the Lean names follow it by the README's own account.
- Licence: `Statlib/ForMathlib/MeasureTheory/Komlos.lean` is marked "redo from the mathematics" because of other co-authors (README line 545); whether that instruction suffices is yours to read.
