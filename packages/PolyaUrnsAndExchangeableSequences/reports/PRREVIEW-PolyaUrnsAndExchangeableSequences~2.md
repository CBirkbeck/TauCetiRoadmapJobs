# Review of PolyaUrnsAndExchangeableSequences (pull request #3195 at f79b76a)

**Verdict:** accepted

**Summary.** Accepted: no finding. All sixteen statements were recomputed with exact rationals (three colours with zero and negative weights, one colour, `n = 0`, the junk value `x / 0 = 0`, both directions of 2.3) and compared with their Lean signatures; every cited library name was opened at the pins, and the supplier statement of ConjugatePriorsAndPosteriorUpdates 1.2 agrees with that roadmap's head. There are three small corrections (Pemantle's page numbers are one too low, one supplier is listed under the wrong library, six targets have no literature locator) and two format notes, none blocking. Left for a human: Durrett's text could not be read from a legal copy, and whether a classical example is a roadmap-sized subject.

## C01 — The page numbers given for Pemantle's survey are each one less than the printed page

A reader who opens the published article at the cited page finds the passage on the next one. The References entry cites the journal version (Probability Surveys 4, 1–79) with "§2.1, Theorem 2.1, p. 4", "Lemma 2.5 and equation (2.5), p. 6" and "§4.2 "Statistics", pp. 28–29" (README lines 902–906), and the layers repeat "p. 28" and "p. 29" (lines 322, 358, 448, 557–558). In the text with the journal's running heads (arXiv v2, which carries "Vol. 4 (2007) 1–79"), Theorem 2.1 is on the page headed 5 (Pemantle2007 lines 182, 192), Lemma 2.5 and (2.5) on 7 (lines 274, 309–320), the paragraph after the lemma on 8, §4.2 begins at the foot of 29 (line 1297), and the posterior `β(R(n), B(n))` and the whole passage "Dirichlet distributions" are on 30 (lines 1304–1331). The section, theorem and equation numbers are all right.

The smallest repair: raise each page by one (5; 7; 29–30; 30 and 30), or keep the pages and say in the References entry that they are those of arXiv v1, or drop the pages and keep the section and theorem numbers, which suffice.

## C02 — `StdSimplex.injective_toFun_comp_weights` is a Tau Ceti declaration, listed as Mathlib's

An implementer who looks for it in Mathlib finds nothing. It is cited as "Mathlib … `StdSimplex.injective_toFun_comp_weights`" in the `*Needs:*` line of 3.5 (line 553), in the Mathlib list of Layer 3's Dependencies (line 583) and under "From Mathlib" (line 823). At the pins it is declared in `TauCeti/MeasureTheory/MeasurableSpace/StdSimplex.lean` (next to `extendWeights_weights`, which the README does place in Tau Ceti); Mathlib has `StdSimplex.weights_apply_le_one` (`Mathlib/Geometry/Convex/ConvexSpace/Defs.lean`) but not the injectivity statement. Move the name to the Tau Ceti lists in those three places.

## C03 — Targets 1.3, 1.4, 1.5, 2.1, 2.2 and 3.4 give no place in the literature

The earlier review asked for a locator on four targets; 1.1 and 1.2 now have theirs, and every target is marked as proved in the text with a complete route, so nothing is unsupported. Six targets still end with library needs only, and a reader cannot tell whether the statement is new or standard. For 2.1 and the uniform-variable example of Layer 2 a locator is at hand: Pemantle's recursive definition of the urn in §2.1 (just before Theorem 2.1) is exactly the two-colour construction `Rₙ₊₁ = Rₙ + 1{Uₙ₊₁ ≤ Xₙ}` from i.i.d. uniform variables with the predictive probability `Xₙ` (Pemantle2007 lines 179–187). For the others, one clause each ("a direct consequence of 1.1; no separate source") would do.

## N01 — Two steps the routes re-derive are declarations of the pinned Tau Ceti

Not taken up from the earlier review. The "Gamma identity" of the Conventions (line 69, "by induction on `m` from `Real.Gamma_add_one`") is `Real.Gamma_add_nat_div_Gamma_eq` (`TauCeti/Analysis/SpecialFunctions/Gamma.lean`, for `x` not a non-positive integer), and the cylinder argument of the forward direction of 2.3 (lines 305–311) is `measure_eq_of_prefixProj_map_eq` (`TauCeti/Probability/Process/PathLaw/FiniteMarginals.lean`). The routes are correct as written; citing the two would shorten them.

## N02 — Two sentences that will not read well in a year

"the open roadmap ConjugatePriorsAndPosteriorUpdates" (lines 37–38, 535, 690) describes that roadmap's status today; "the roadmap ConjugatePriorsAndPosteriorUpdates" is timeless. The last sentence of the Layer 2 example (line 378, a simulation of 200000 runs) reports an experiment and not a computed value; I could reproduce it (largest deviation 0.0008 with my own seed), but the exact Checks of 2.1 already carry the content.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `polyaWordProb`, `IsPolyaUrn` | `a=(1,1,1)`, `w=(0,1,0)`; `a=(1,2)`, `w=(0,0)`; `n=0`; `ι` empty | `(1/3)(1/4)(2/5)=1/30`; `(1/3)(2/4)=1/6`; empty product `1`; `μ.real univ = 0 ≠ 1`, so no urn on an empty `ι` | strict `j < i` and denominator `A+i` as in the README | none |
| 1.1 `polyaWordProb_eq` | 3 colours, weights in `{0,1,−1,1/2,−3/2,2,5/3}`, `n ≤ 4` (41503 cases); 2 colours `n ≤ 6`; 1 colour | 0 mismatches with `x/0=0` on both sides; `1⁽²⁾1⁽¹⁾1⁽⁰⁾/3⁽³⁾ = 2/60 = 1/30` | true for all real `a` | none |
| 1.2 exchangeability | transposition on `(0,1)`, `a=(1,2)` | `P(0,1)=(1/3)(2/4)=1/6=P(1,0)=(2/3)(1/4)`; `1/6 ≠ 1/9` | true; Tau Ceti `Exchangeable` is `∀ n σ, blockLaw = prefixLaw` | none |
| 1.3 counts | 4 positive weight vectors, `n ≤ 5`, every `k` | sum of word probabilities `= (n!/∏kᵢ!)∏aᵢ⁽ᵏⁱ⁾/A⁽ⁿ⁾`, total `1`; pinned mass formula has the same shape with `Γ` ratios | true | C03 (locator) |
| 1.4 block count | 6 blocks, `n ≤ 5`; `s = ∅` | block mass `= C(n,j)α⁽ʲ⁾β⁽ⁿ⁻ʲ⁾/A⁽ⁿ⁾`; `betaBinomialMeasure n 0 A = 0` (definition is `if 0<a ∧ 0<b … else 0`) vs Dirac at `0` | true; both hypotheses on `s` needed | C03 |
| 1.5 merging | 5 maps `f` (onto 2 and 1 colours), `n ≤ 5`; non-surjective `f` | `Σ_{f∘w=v} P_a(w) = P_b(v)` in every case; missed colour has `b j = 0`, excluded by `pos` | true; surjectivity needed | C03 |
| 2.1 predictive rule | all words `n ≤ 5`, each colour; filtration including `X n` | `P(w c) = P(w)(a_c+k_c)/(A+n)`; `0 < (a_c+k_c)/(A+n) < 1` for 3 colours, so not an indicator | true; strict filtration is the right one | C03 |
| 2.2 recognition | `μ` replaced by `2μ`; `X n` `𝓖 n`-measurable | conditional expectations unchanged, `μ.real univ = 2 ≠ 1`; hypothesis would force an indicator in `(0,1)` | true; probability instance and delay both needed and in the Lean signature | C03 |
| 2.3 iff with the Dirichlet mixture | both directions; some `a c ≤ 0`; one colour; weight `0` | cylinder mass `Γ(A)/Γ(A+n)∏Γ(a_c+k_c)/Γ(a_c) = ∏a_c⁽ᵏᶜ⁾/A⁽ⁿ⁾`; `dirichletMeasure a = 0` so `μ = 0` satisfies the right side only; `a=(0,1,2)` word sums `1` | true with `ha`, `hX` | N01 (route) |
| 2.4 categorical draws, Dirichlet parameter | `Θ` with non-measurable `weightVector ∘ Θ`; `X 0` altered on a non-Borel null set | image measure `0 ≠ Dir(a)`, so a.e. measurability is forced; altered `X 0` differs from a measurable map on a non-measurable set | true; `hX` not implied | none |
| 3.1 martingale | all words `n ≤ 5`, each colour | `Σ_d P(w d)·M_{n+1}(w d) = M_n(w) P(w)` exactly | true | none |
| 3.2 Dirichlet limit | bound on all words `n ≤ 5` incl. `n=0`; `a=(1,1)` | `|M_n − S_n/n| ≤ A/(A+n)` always (`a_c/A ≤ 1` at `n=0`); uniform limit matches count law `1/(n+1)` | true; agrees with Pemantle Theorem 2.1 and the `d`-colour statement of §4.2 | C01 (page) |
| 3.3 conditionally i.i.d. given the limit | `Θ` altered to a vertex on a non-Borel subset of `{L_true = 1/2}` | `{Θ'_true = 1} \ {L_true = 1}` is the non-Borel set; `ConditionallyIIDWith` has `Measurable ν` as a conjunct | true; `hΘ` needed | none |
| 3.4 conditional expectation | `n=0`; one colour; `θ` not measurable | `a_c/A` = mean of `Beta(a_c, A−a_c)`; `1 = 1`; `θ` a.e. limit of measurable maps in `[0,1]`, so integrable | true without measurability of `θ` | C03 |
| 3.5 posterior given the draws | `n=0`; words `w` (`≤3`), `v` (`≤3`) | `μ[|univ] = μ`, law `Dir(a)`; `P(w v) = P(w)·P_{a+k(w)}(v)` in every case; `P(E_w) > 0` so conditioning is not by a null event | true; supplier signature at its head has the same kernel and fallback point | C02 (library of one name) |
| 4.1 rule of succession | `a=(1,1)`, `n` then `m` whites, `n,m ≤ 5` | `(n+1)/(n+2)`; ratio of word probabilities `= (n+1)/(n+m+1)` | true; agrees with Wagenmakers–Zabell–Gronau eq. (1) and the sentence after it | none |
| 4.2 Beta limit | `ι = Bool` marginal; `a false = 0` | `Σ_{c≠true} a c = a false`; `beta α 0 = Γ(α)·0/Γ(α) = 0`, density `(1/0)·… = 0` | true | C01 (page) |
| `polyaUrnLaw`, `drawFiltration`, `urnProportion` | `x` off the simplex; `n = 0` | fallback `p₀` on a Dirichlet-null set; `⨆ i < 0` is `⊥`; `M₀ = a_c/A` | determined | none |

- Source locators checked against the text: 11 (Pemantle2007 lines 179–187, 192–195, 309–320, 324–328, 1297–1306, 1312–1331 with the running heads at 182, 274, 1260, 1304; WagenmakersZabellGronau2024 lines 55–56, 60–61; Polya1930 lines 762–792, printed page 136).
- Library declarations opened at the pins: all 104 Mathlib and Tau Ceti names of the layers and supplier contracts were found in the pinned sources; about 30 statements read (among them `dirichletMeasure`, `dirichletMultinomialMeasure`, `betaBinomialMeasure`, `ConditionallyIIDWith`, `map_sum_dirichletMultinomialMeasure`, `map_eval_dirichletMeasure`, `integral_prod_pow_dirichletMeasure`, `extendWeights`, `conditionallyIID_of_exchangeable`).
- Cross-roadmap citations resolved: 3 (Exchangeability under `Completed/`, FiniteSamplingDiscrepancy on main, ConjugatePriorsAndPosteriorUpdates 1.2 at its open head, README and `Suggested.lean`).
- Dependency check output: `depcheck: 50 roadmaps, 217 edges, 0 problem(s)`; no change outside the folder.
- Elaboration of `TauCetiRoadmap/PolyaUrnsAndExchangeableSequences/Suggested.lean`: sixteen `sorry` warnings and nothing else; the elaborated types of 1.2, 2.3 and 3.5 were printed and the listed signatures of all 22 declarations compared with the README; the six definitions drop only instances their bodies do not use; nothing changed.
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `constructor <;> simp_all`) on all sixteen theorems: none closes. All headline theorems are statable and stated.
- Earlier findings: C01 of the previous review partly repaired (1.1 and 1.2 have locators; see C03); its N01 not taken up (N01 here).
- Downstream use: 2.3 (path law is the Dirichlet mixture), 5 clauses: positive weights → `ha`; measurable process → `hX`; urn → `IsPolyaUrn`; path law → Tau Ceti `pathLaw`; mixture → `polyaUrnLaw` over `dirichletMeasure`, `categoricalMeasure`, `Measure.infinitePi`.
- Downstream use: 3.2 (Blackwell–MacQueen for finitely many colours), 5 clauses: urn → `IsPolyaUrn`; limit point → Mathlib `StdSimplex ℝ≥0 ι`, measurable; proportions → `urnProportion`; frequencies → explicit counts; law → `weightVector`, Tau Ceti `dirichletMeasure`.
- Downstream use: 3.5 (posterior of the limit), 4 clauses: urn and limit → as in 3.3; history → the prefix event of `IsPolyaUrn.word`; conditioning → Mathlib `ProbabilityTheory.cond`; posterior → `dirichletMeasure (a + k)`; route input → ConjugatePriorsAndPosteriorUpdates 1.2.

Overlap check: read ConjugatePriorsAndPosteriorUpdates, Exchangeability, FiniteSamplingDiscrepancy and StandardDistributions §9.2; nothing shared (the Dirichlet posterior given multinomial counts is ConjugatePriorsAndPosteriorUpdates' and is used, its scope leaves the urn form out; the count laws are StandardDistributions' and are used through Tau Ceti; no roadmap on main or at an open head, and no pinned file, states a Pólya urn).

Source independence: 13 passages compared with 3 sources, none shared; largest share Pemantle2007, 13 of 19 in-layer locators; contents compared with Pemantle2007: independent (its §2.1, §2.2, §4.2 feed Layers 3, 1–2 and 2–3 respectively; no layer maps onto one section). Durrett2019 could not be read.

Research link: The headline targets are Lemma 2.5 and Theorem 2.1 of Pemantle (2007) and the finite-colour case of Blackwell and MacQueen (1973) as Pemantle's §4.2 states it, the base case of the reinforcement processes that survey treats; rests on Pemantle2007 §2.1, §2.2, §4.2 as read.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, 5th ed.: §4.3.2, p. 226 items (a) and (b), and §4.7. No legal copy could be fetched (the address of the online version could not be shown to be the author's own page), so its locators in 1.1, 1.2, 3.1, 3.2 and 4.2 are unchecked; the mathematics was recomputed independently.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle's §4.2, which I read; the article itself was not read.
- The credits to eight outside Lean libraries, and the sentence that none of them states the joint convergence, 2.2 for a general filtration, 1.5 or 3.5: two files were opened (see the human reviewers' section), the rest not.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- **Scope.** The sixteen targets are classical results on one example (Pólya 1930; Blackwell–MacQueen 1973). Sources: one textbook, one survey (Pemantle2007), the 1930 paper, one 2024 article. The research connection found is Pemantle's survey of reinforcement processes.
- **Licence.** README lines 700–756 credit eight outside Lean libraries. I opened linglib's `PolyaUrn.lean` and formal-papers' `BinaryPolya.lean` at the cited commits: the credited names exist, and no declaration of `Suggested.lean` shares a name or shape with them. The other six were not opened.
- **Not tested.** Durrett2019 could not be read from a legal place; its locators and wording were not compared. The largest-share source, Pemantle2007, was read.
