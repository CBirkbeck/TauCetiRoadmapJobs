# Review of PolymerModelsAndClusterExpansion (pull request #7608 at 8521e72)
**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of them an error in the mathematics: every statement, Check and proof route was recomputed and holds. The first two targets of Layer 1 (the logarithm of a product, and `exp ∘ log` with its converse) are already theorems of the pinned Tau Ceti and must be cited instead of planned; the folder holds only a README, while `Suggested.lean`, `metadata.toml` and the formatted README lie at the repository root; and the README in the folder is a copy with all Markdown markup stripped. There are six small corrections and three format notes, none blocking; nothing is left for a human to decide beyond one source that could not be read.

## R01 (P1) — The roadmap folder has no `Suggested.lean`, and three files of the pull request lie at the repository root

The folder `TauCetiRoadmap/PolymerModelsAndClusterExpansion/` contains `README.md` and nothing else. The pull request adds `Suggested.lean`, `metadata.toml` and `README (1).md` at the top level of the repository instead. So the module `TauCetiRoadmap.PolymerModelsAndClusterExpansion.Suggested` does not exist and its build fails, the roadmap has no acceptance test and no topic, and the pull request changes three paths outside its folder.

The Lean file itself is sound: a copy of the root `Suggested.lean` elaborates against the pins with `sorry` as its only warning (twelve theorems), and its seven elaborated signatures compared with the README agree. The repair is to move `Suggested.lean` and `metadata.toml` into the folder and to remove `README (1).md` from the root (see R02 for where its text goes).

## R02 (P2) — The README in the folder is a copy with the Markdown stripped: it has no heading and no code span

`TauCetiRoadmap/PolymerModelsAndClusterExpansion/README.md` has the same words as the root file `README (1).md` (the two agree word for word once `#`, `*` and backticks are removed), but not one line begins with `#` and there is no backtick in it. A reader of the rendered page gets no layer or section headings, so `2.3` or `3.2` cannot be cited or scheduled; and the formulas are no longer protected by code spans, so Markdown reads the underscores and asterisks of, for example, `∑_{δ ∈ N[γ]} |w_δ| e^{a(δ)} ≤ a(γ)` (line 9) and `z_a z_b z_c λ^3` (line 84) as emphasis marks and prints something else. The names the text declares (`partitionFunction`, `ursell`, …) can no longer be told from prose either.

The repair is to replace the folder's `README.md` by the text of `README (1).md`, which has the headings and the code spans.

## R03 (P2) — Sections 1.1 and 1.2 plan three theorems that the pinned Tau Ceti already proves

A new roadmap cites what the library has; here an implementer would be asked to prove again what is there, and the sentences "The roadmap builds only on Mathlib" and "Layer 1 completes Mathlib's formal logarithm: the logarithm of a product, `exp ∘ log`, …" are not true at the pin. `TauCeti/RingTheory/PowerSeries/Log.lean` has, over a commutative `ℚ`-algebra and with exactly the hypotheses of 1.1 and 1.2:

- `PowerSeries.logOf_mul`: `logOf (f * g) = logOf f + logOf g` for constant coefficients `1` (this is 1.1);
- `PowerSeries.subst_exp_logOf`: `(exp A).subst (logOf f) = f` (first statement of 1.2);
- `PowerSeries.logOf_subst_exp`: `logOf ((exp A).subst g) = g` for constant coefficient `0` (second statement of 1.2).

I checked each by closing the statement with `exact` of that one declaration, in a scratch file importing `TauCeti.RingTheory.PowerSeries.Log`. The coefficient formula of 1.3 and the numerical statement 1.4 are not in Mathlib or Tau Ceti at the pins and stay.

Smallest change: delete 1.1 and 1.2 as targets and list the three declarations under a `### From Tau Ceti` heading of the supplier contracts; let the `*Needs:*` lines of 1.4, 2.3, 2.4 and 2.5 name them in place of `1.1` and `1.2`; drop `logOf_mul` and `exp_subst_logOf` from `Suggested.lean` and import `TauCeti.RingTheory.PowerSeries.Log`; and reword the two sentences quoted above (Layer 1 then adds the coefficient formula and the passage to numerical logarithms).

## C01 — The scope hands continuum and infinite-volume cluster expansions to a roadmap that excludes them

"infinite polymer models and infinite-volume limits, and cluster expansions of continuum systems, which belong to *Infinite-volume Gibbs point processes*": the roadmap InfiniteVolumeGibbsPointProcesses on main names "cluster expansions at low activity" only in its section "Beyond this roadmap", as material not to be attempted under it, and has no polymer model. So nobody owns these. Say that they are outside this roadmap and owned by no roadmap, and write the two sibling roadmaps by their folder names (InfiniteVolumeGibbsPointProcesses, GibbsMeasuresAndTheIsingModel) so that the tools and the reader can find them.

## C02 — The Ursell function of 2.5 is not normalised "as in [JPS, §2.2]"

JPS (8) divides by `|V|!` and sums over sequences of polymers; 2.5 divides by `α! = ∏ α_γ!` and sums over multisets. The two agree after summing JPS's weight over the `|α|!/α!` orderings of a multiset (for `α = z_a² z_b`: three orderings, each `2/3! = 1/3`, total `1 = 2/α!`), but a reader who compares the two formulas sees different denominators. Add that clause where the source is cited.

## C03 — The geometric-series and logarithm rules of 3.1 need `x` to have constant coefficient `0`

As written ("series with nonnegative coefficients and `u ≥ 0` … when `V_u(x) < 1`") the bullet admits `x = z_γ`, constant in `λ`: then `1 - x` is not a unit of `PowerSeries (MvPolynomial P ℚ)` and `-log(1 - x)` is not defined, although `V_u(x) = u_γ` can be less than `1`. Every use in 2.3 and 3.2 has `x` divisible by `λ`; say so in the bullet.

## C04 — The nonnegativity of `a` in 3.2 follows from the other hypotheses

In `totalWeight_signedLog_sub_le` and in 3.2, `0 ≤ a γ` is implied by `hu` and `hKP`: the left side of the criterion is a sum of products `u_δ e^{a(δ)} ≥ 0`, so `a(γ) ≥ 0`. The hypothesis `ha` can be dropped, or the README can say that it is automatic.

## C05 — The exponential formula of 2.4 does not say how it stands to ExponentialFormulaAndLabelledStructures §1.1

That roadmap, on main, proves the exponential formula for block weights `c(#B)` that depend on the size of a block only. In 2.4 the weight of a block depends on the polymers its vertices carry, so §1.1 does not give it and 2.4 is a kept variant; the scope section should say this in one clause (and the description's "Siblings" paragraph with it), so that the next reader does not take it for a restatement.

## C06 — The description says the pull request touches no file outside the folder and has Mathlib as its only supplier

"This PR adds the roadmap TauCetiRoadmap/PolymerModelsAndClusterExpansion/ (README.md, Suggested.lean, metadata.toml). It touches no other file." At this head the folder has only `README.md` and three files are at the root (R01); the sentence becomes true once they are moved. "Suppliers. Mathlib only." becomes "Mathlib, and Tau Ceti's `PowerSeries.logOf_mul`, `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`" after R03, and the line on Layer 1 changes with it.

## N01 — Several targets carry no locator

The sign property (2.3), the Mayer expansion and exponential formula (2.4) and the bound of 4.2 cite nothing, and [KP86] and [Pen67] are cited by page range only. JPS Theorem 2.2 states the criterion in the form of 3.2 (take its second function to be zero); a theorem or section number of Kotecký–Preiss, of Penrose and of Friedli–Velenik Chapter 5 at each claim would let a reader check them.

## N02 — The `*Needs:*` line of 3.3 lists 2.5 and 3.2, which neither its statement nor its route uses

The hypothesis of 3.3 is `V_{|w|}(F_univ) < ∞` itself and the route cites 2.3 and 1.4 only; listing 3.2 and 2.5 holds 3.3 behind the Kotecký–Preiss criterion and the Ursell formula for no reason.

## N03 — Penrose's inequality is declared inside the namespace `PolymerModel`

`abs_sum_connected_le_card_trees` is about an arbitrary finite graph and mentions no polymer model; outside that namespace its name would say so.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `logOf (f*g)` | `exact PowerSeries.logOf_mul hf hg` against pinned Tau Ceti | closes | duplicate | R03 |
| 1.2 both statements | `exact` with `subst_exp_logOf`, `logOf_subst_exp` | both close | duplicate | R03 |
| 1.3 coefficient formula | `f = 1+X`, k = 0, 2, 3 | k=0: empty sum 0 = 0; k=2: −1/2; k=3: 1/3 | true | none |
| 1.4 numerical log | `p = 1+X/2`; `1−X`; `1+X` | c_k = (−1)^{k+1}/(k2^k), sum log(3/2); c_k = −1/k not summable, p(1)=0; 1/k not abs. summable | true, hypothesis needed | none |
| 2.1 API | S = ∅; k ≥ 1 | Ξ_∅ = 1; λ⁰ term only from I = ∅ since sizes > 0 | true | none |
| 2.2 recursion, product | two incompatible a, b; two compatible | 1+(a+b)λ = (1+bλ) + aλ·1; (1+aλ)(1+bλ) | true; disjointness needed (self-incompatibility) | none |
| 2.3 sign property, Check | two incompatible; two compatible | λ² of log Ξ: −(a+b)²/2; −a²/2−b²/2; F coefficients +1/2, +1, +1/2 | true | none |
| 2.3 route | recursion at −z | Ξ⁻_R/Ξ⁻_{R∖δ} = 1 − x, F_R − F_{R∖δ} = −log(1−x) | true | none |
| 2.4 Mayer expansion | α = 0; α with a repeated or incompatible pair | 1; ∏(1−1) = 0 | true | none |
| 2.4 block count | α = a²b into {a},{a,b} | 2!/(1·1)=2 partitions | true | C05 |
| 2.5 cluster expansion, Check | path a–b–c; a²b incompatible; α = 0; single polymer | abc: −1 + 2 = 1; ac: 1 − 1 = 0; a²b: 3/3 = 1 = (3−1)/2!; 0 = 0 (empty graph not connected); 1 | true | C02 |
| 2.6 Penrose | empty V; one vertex; triangle; K₄; disconnected G | 0 ≤ 0; 1 ≤ 1; 2 ≤ 3; 6 ≤ 16; 0 ≤ 0 | true | N03 |
| 3.1 total weight API | x = z_γ constant in λ | 1 − x not a unit | bullet under-specified | C03 |
| 3.2 Kotecký–Preiss | a = 0; inductive step t = u e^a | u = 0 on N[γ], V = 0; 1/(1 − t e^{−t}) ≤ e^t iff e^t ≥ 1+t | true; matches JPS Thm 2.2 with g = 0 | C04 |
| 3.3 real weights | via 1.4 with p = Ξ(w, λ) | \|T_k\| ≤ λ^k-coefficient of F at \|w\| | true | N02 |
| 3.4 tails | monomial comparison | (\|w\|e^θ)^α ≥ e^c \|w\|^α for ‖α‖ ≥ r | true | none |
| 4.1 independence polynomial | sizes 1, incompat = G | equals Ξ at λ = 1 | true | none |
| 4.2 small weights, Check | C₅ at −1/(3e); K₄ at −1/(4e); V = ∅; Δ = 0 | 1+5w+5w² = 0.4621; 1−1/e = 0.6321; logs 0.772 ≤ 5, 0.459 ≤ 4; 1, 0 ≤ 0; \|log(1−1/e)\| ≤ 1 | true | none |

- Source locators checked against the text: 1 (JPS §2.2, JPS lines 266–312: polymer model, partition function, (8), Theorem 2.2); KP86 and Pen67 not readable.
- Library declarations opened at the pin: Mathlib `RingTheory/PowerSeries/Log.lean` (`log`, `logOf`, `coeff_log`, `map_log`, `derivative_log_mul_one_add_X`, `subst_exp_log`, `subst_log_exp_sub_one`, `logOf_exp`), `Derivative.lean` (`derivative.ext`, `derivative_subst`), `Substitution.lean` (`subst_comp_subst_apply`), `Basic.lean` (`Polynomial.coeToPowerSeries`); Tau Ceti `RingTheory/PowerSeries/Log.lean` (`logOf_mul`, `subst_exp_logOf`, `logOf_subst_exp`). No independence polynomial, polymer model, Ursell function or Penrose inequality in either library.
- Cross-roadmap citations: none on a `*Needs:*` line; two roadmaps named in the scope section, both on main (C01).
- Elaboration: a scratch copy of the root `Suggested.lean` elaborates, `sorry` the only warning; `#check` of seven declarations compared with the README, no binder lost.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout.
- One-tactic probe: `logOf_mul` and `exp_subst_logOf` close by one library lemma (R03); the others are not closed by a library lemma at the pins.
- Downstream use: Kotecký–Preiss with positivity (Summary; 3.2 with 3.3), 5 clauses: finite model → 2.1; criterion over `N[γ]` → `closedNbhd`; cluster weight through γ → 2.3 `signedLog` difference and 3.1 `totalWeight`; positivity and convergent logarithm → 3.3 via 1.4; real evaluation → `partitionFunctionAt`, `clusterTerm`.
- Downstream use: cluster expansion coefficient (2.5), 4 clauses: `log Ξ` → Mathlib `logOf` on `partitionFunction`; multiset and size → `P →₀ ℕ` and the `Finsupp.sum`; cluster graph → `clusterGraph`; Ursell function → `ursell` (Mathlib `fromEdgeSet`, `Connected`). Downstream use: independence polynomial bound (4.2), 3 clauses: polynomial → `independencePolynomial`; degree bound → Mathlib `SimpleGraph.degree`; conclusion → 3.2, 3.3, 4.1.

Overlap check: read ExponentialFormulaAndLabelledStructures, KPZUniversalityClassDictionary, RandomMappingsAndFunctionalGraphs, FormalLagrangeInversion (and InfiniteVolumeGibbsPointProcesses, GibbsMeasuresAndTheIsingModel, MatchingPolynomial); the exponential formula for size-dependent block weights is owned by ExponentialFormulaAndLabelledStructures §1.1 and 2.4 is a distinct variant (C05); nothing else shared. MatchingPolynomial and InfiniteVolumeGibbsPointProcesses place independence polynomials and cluster expansions outside their scope.

Source independence: 5 passages compared with 1 source (JPS §2.2 against the Conventions, 2.1, 2.5, 3.2 and the Summary), none shared beyond formulas; largest share KP86, 2 of 5 citations, text not readable; contents not compared with KP86, Pen67 or Friedli–Velenik (none could be read).

Research link: Jenssen, Park and Sarantis (2026 preprint) count antichains in `{0,1,2}^n` with polymer models and the Kotecký–Preiss condition (their §1.3.1 and Theorem 2.2), the use the README's "Place in Tau Ceti" names; rests on the README and on JPS as read.

Scope: mainstream mathematics — Kotecký–Preiss, Comm. Math. Phys. 103 (1986) 491–498 (Crossref record) carries 3.2; Friedli–Velenik, Cambridge University Press 2017 (Crossref record) the cluster expansion; Penrose 1967 (Benjamin, venue from the README, not verified) 2.6. JPS is a preprint used for conventions only. No cited work is the pull request author's.

## Not verifiable

- [KP86]: the publisher's page is paywalled and the Project Euclid copy returned a bot-block page; 3.2 was checked against the restatement in JPS Theorem 2.2 only.
- [Pen67]: no legal copy found; the inequality of 2.6 was checked by computation on small graphs, not against the text.
- Friedli–Velenik, Chapter 5: not read (cited as a general reference, with no claim attached).
- The section check is unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, [KP86], could not be read, so the wording and the arrangement were compared with JPS §2.2 only.
