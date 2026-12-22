# Review of PadicFunctionalAnalysis (pull request #7833 at da1e5c2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8ad636a`. It adds §1.5 at the end of Layer 1. I checked its statement, its elimination route and its two Checks by computation, its placement and number, its use by ArithmeticTensorProductFormulaPartIII §10.1 at finite places, and possible duplication in the pinned libraries and other roadmaps; the statement is true as stated and the route proves it. Accepted, with two small corrections (one on untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The downstream consumers list does not name the roadmap that uses §1.5

Someone reading the supplier cannot tell who relies on §1.5. ArithmeticTensorProductFormulaPartIII uses it in the descent step of §10.1 (its README line 667) and lists it in its supplier contracts (line 1114), but the list "Downstream consumers" (line 1661 onward) has no entry for it. A supplier addition may add one line there. One bullet would fix it, for example: "ArithmeticTensorProductFormulaPartIII §10.1 uses §1.5 at the finite places, to bring the coefficients of a near-optimal decomposition down to the number field."

## C02 — Untouched text: five pinned names in §0.2 and §4.5 are not in the pinned libraries

This is for a separate pull request. An implementer who searches for these names finds nothing:

- In §0.2 (line 243), `TauCeti.unitBallIdeal_le_jacobson_bot`. At the pin the theorem is `TauCeti.unitBallIdeal_le_jacobson`, in `TauCeti/Analysis/Normed/Ring/UnitBall.lean`.
- In §4.5 (line 974), `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul`. Neither the pinned Mathlib nor the pinned Tau Ceti has a `Padic.exp` or a `Padic.log`. The pinned results are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt`, in `TauCeti/NumberTheory/Padics/Exp/Disc.lean`. They are stated for normed `ℚ_p`-algebras on the disc of radius `r_0`.

Naming those declarations would make the "In the pinned library" lines true.

## N01 — In the route of §1.5 (line 462), "|ι(u_k)| ≤ 1" puts an absolute value on a vector

The sentence before it defines the max-norm ‖·‖ on F^X for this purpose, so this should read `‖ι(u_k)‖ ≤ 1`.

## Verified sound

Previous findings: the previous review of this folder (of pull request #1807) had no open findings, so there is nothing to carry over.

| Statement | Instance | Left side (over F) | Right side (over K) | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5, first Check | ℚ→ℚ_3, X of two points, T=(1,0), U_1=(3,1) | residual (1−3a,−a): if \|a\|<1 then \|1−3a\|=1, so the infimum over F is 1; a=1/3 gives 3 | b=0 gives ‖(1,0)‖=1 ≤ 3 | holds; the Check is true | none |
| §1.5 | ℚ→ℚ_3, T=(1,1,1), U_1=(1,0,3), U_2=(0,1,1) | below 1/3 forces a_1,a_2 ≡ 1 mod 9; the third entry is then −3−27x−9y, of norm 1/3; infimum 1/3 | route: pivots x_1=1, x_2=2, T′=(0,0,−3), b=(1,1), norm 1/3 | equal | none |
| §1.5, second Check (K must be a field) | ℤ→ℚ_p, T=(1), U_1=(p) | a_1=1/p gives residual 0 | \|1−bp\|_p=1 for every b∈ℤ | fails over a ring, as the Check says | none |
| §1.5, degenerate cases | m=0, or every U_i=0 | ‖ι(T)‖ | b=0 gives ‖ι(T)‖ | equal | none |
| §1.5, degenerate cases | X empty | the empty maximum is 0 | 0 | equal | none |
| §1.5, degenerate cases | trivial absolute value on F | 0 if ι(T) is in the F-span of the ι(U_i), else 1 | 0 if T is in the K-span (rank is unchanged by field extension), else 1 | equal | none |
| §1.5, route identity ‖c·ι(u_1)+y‖ = max(\|c\|,‖y‖) for y(x_1)=0 | ℚ_3, u_1=(1,3), c=3, y=(0,1) | ‖(3,10)‖ = 1 | max(1/3, 1) = 1 | holds | none |
| same identity without the largest-entry pivot | u=(1,1/3), c=1, y=(0,−1/3) | ‖(1,0)‖ = 1 | max(1, 3) = 3 | fails, so the route's choice of pivot is needed and is made | none |
| §1.5, as ArithmeticTensorProductFormulaPartIII §10.1 uses it (finite v) | ‖·‖_C = max_i \|x_i\| when the tariff's flag is off (ArithmeticTensorProductFormula §2.1) | hypothesis: F-residual < r | §1.5 gives a K-residual ≤ the F-residual, hence < r | matches | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Mathlib `IsNonarchimedean`, `AbsoluteValue` | yes: `Mathlib/Algebra/Order/Ring/Basic.lean`, `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean` | yes: the ultrametric inequality, and \|ι(1)\|=1 | cites no roadmap |
| ArithmeticTensorProductFormulaPartIII §10.1 (the consumer, for context) | PadicFunctionalAnalysis §1.5 | yes | yes | its supplier contract (line 1114) restates §1.5 with the same hypotheses |

- **Downstream use:** the descent at finite places in step 4 of ArithmeticTensorProductFormulaPartIII §10.1 has 4 clauses, each with a provider:
  - F is a field with a nonarchimedean \|·\|: §1.5's hypothesis, as the tariff's field with the flag off (ArithmeticTensorProductFormula §2.1);
  - ι : K → F with K a number field: §1.5's "K a field, ι a ring map";
  - ‖·‖_C is the max of the entries: §1.5's max-norm (ArithmeticTensorProductFormula §2.1);
  - a strict bound < r: follows from §1.5's ≤.
- **Placement and form:** §1.5 comes after §1.4, the last unit of Layer 1, and before the layer's Examples. It is a `###` heading like §1.4. 1.5 is the next free id: the README at the merge base mentions "1.5" only inside [Conrad] Lemma 1.1.5. §1.5 has a needs line, no record line and no gap. The diff has 25 insertions and 0 deletions, so no layer or item is removed or retitled.
- **Literature and step 0:** for complete F, the infimum form of §1.5 follows from [CM] Proposition 1.3.1(1), Proposition 1.3.13 and Proposition 1.3.16(2)(i) (arXiv v1, pp. 93, 100 and 101–102; CM lines 3947–3951, 4287–4290 and 4341–4350). That K attains the minimum, and that F need not be complete, come from the elimination route, which I checked step by step. The same statement is `Descent.ultra` in the OpenAI library that the consumer cites (openai/math at 25d68c0, `HeckeWeil/T/Extract/Descend.lean`), which I read through a summarising fetch.
- **Duplication:** neither the pinned Mathlib nor the pinned Tau Ceti has a result comparing distances to a span after extension of scalars (searched by object: extension of scalars, infDist, descent, in `Analysis/Normed`). No roadmap states it either: a search of the open and merged roadmaps for the max-norm, K-rational vectors, ε- or π-extension, and distance to a span found nothing; CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras, MetricUltraproductsOfNormedRings and BanachSpaceTheory were read for the same object; §§1.3, 2.6 and 2.7 here do not state it.
- **Overlap check:** read PadicMeasuresIwasawaAlgebras, RestrictedPowerSeries (the open lists), CompactOperators, LocallyAnalyticDistributions (main) and MetricUltraproductsOfNormedRings; nothing shared with §1.5. No other open pull request changes this folder, and no cited id is dropped.
- **Automatic checks:**
  - the dependency check: `depcheck: 78 roadmaps, 277 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line;
  - the section check: `sections: 0 finding(s) against 8ad636a60614`;
  - the worker's automatic checks all passed; their only note is the bare `import Mathlib`, which is never a finding;
  - no unit's fingerprint changes; `metadata.toml` has `core = true` and is unchanged.
- **Elaboration:** `lake env lean TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean` exits 0. The only warnings are eleven `declaration uses sorry`. `Suggested.lean` is unchanged by this pull request, and §1.5 is not a headline, which matches the README's statement that the file carries the headlines of Layers 4 and 5.
- **Pull-request text:** I checked the description's sentence about supplier additions against the diff. For this folder it holds: one new section at the end of a layer, and nothing else changes.
- **Library declarations opened (7):** `AbsoluteValue`, `IsNonarchimedean` and `TauCeti.unitBallIdeal_le_jacobson` (`Analysis/Normed/Ring/UnitBall.lean`), and four in `NumberTheory/Padics/Exp/Disc.lean`: `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt`.

Source independence: changed passages only; 3 passages (the statement, the route and the Checks of §1.5) compared with 2 sources ([CM] §1.3 and the OpenAI library's `Descend.lean`), nothing shared beyond the words "distance" and "span"; largest share [Col], 17 of 84 bracketed citations; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the finite-place descent of ArithmeticTensorProductFormulaPartIII §10.1. This rests on the README's motivation and references.

Scope: mainstream mathematics — headlines: Amice, Bull. SMF 92 (1964); Mahler, J. reine angew. Math. 199 (1958); Serre, Publ. IHÉS 12 (1962), venues as the references give them; added §1.5: Chen–Moriwaki, Springer LNM 2258 (2020), Props 1.3.13, 1.3.16 (read on arXiv); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch], [BGR] and [Bel] are settled as uncertified. §1.5 cites none of them, and no locator in the changed text needed them.
- I read the OpenAI library's `Descend.lean` only through a summarising fetch, not the file as a whole; it serves only as a comparison, since §1.5 is proved by its own route.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, except folders that are its own (it keeps stray edits to other roadmaps from merging unreviewed), counted, when I ran it myself, the three files of the new roadmap folder ArithmeticTensorProductFormulaPartIII as changes outside the folder; that folder belongs to this pull request, and the worker's own run of the same rule passed.

## Source issues

- none

## For the human reviewers

- none
