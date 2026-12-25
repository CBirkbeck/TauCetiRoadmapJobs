# Review of PadicFunctionalAnalysis (pull request #7833 at 595a181)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8ad636a`. The change is §1.5, added at the end of Layer 1; the folder is the same as at the head the previous review read. I derived its statement again along its elimination route, recomputed both Checks and the degenerate cases, checked its placement and number, its use by ArithmeticTensorProductFormulaPartIII §10.1, and duplication in the pinned libraries, the roadmaps on main and the open pull requests; the statement is true as written and the route proves it. Accepted, with three small corrections (one on untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The downstream consumers list does not name the roadmap that uses §1.5

A reader of this roadmap cannot tell who relies on §1.5. ArithmeticTensorProductFormulaPartIII cites it in the descent step of its §10.1 (its README, lines 667 and 669) and lists it in its supplier contracts (line 1110), but "Downstream consumers" here (line 1661 onward) has no entry for it. A supplier addition may add one line there, for example: "ArithmeticTensorProductFormulaPartIII §10.1 uses §1.5 at the finite places, to bring the coefficients of a near-optimal decomposition down to the number field."

## C02 — Pull request #8480 adds a different section under the same id, §1.5

The second to merge renumbers its addition and its citations. At its head, #8480 (ActivationOfProjectedProductsPartIII) adds "1.5 Distances for weighted max-norms" at the same place, and the two heads conflict in this README. This pull request's description already fixes the order for the folder (this pull request, then #8480), so nothing changes here: §1.5 keeps its id and ArithmeticTensorProductFormulaPartIII's citations stand. For the rebase of #8480: its section says of itself that, for weights 1 and a linear subspace, it is the statement of this §1.5.

## C03 — Untouched text: five pinned names in §0.2 and §4.5 are not in the pinned libraries

For a separate pull request; this one did not write these lines. An implementer who searches for the names finds nothing:

- §0.2 (line 243) names `TauCeti.unitBallIdeal_le_jacobson_bot`. At the pin the theorem is `TauCeti.unitBallIdeal_le_jacobson`, in `TauCeti/Analysis/Normed/Ring/UnitBall.lean`.
- §4.5 (line 974) names `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul`. The pinned results are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt`, in `TauCeti/NumberTheory/Padics/Exp/Disc.lean`, stated on the disc of radius `amiceRadius p 0`.

## N01 — In the route of §1.5 (line 462), "|ι(u_k)| ≤ 1" puts an absolute value on a vector

The sentence before it defines the max-norm ‖·‖ on F^X for this purpose; `‖ι(u_k)‖ ≤ 1` is what is meant.

## Verified sound

Previous findings: the previous review of this folder accepted it with no finding; its small corrections and format note concern text that is unchanged, and are repeated above (C01, C03, N01) since the passages stand as they were.

| Statement | Instance | Left side (over F) | Right side (over K) | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §1.5, first Check | ℚ→ℚ_3, T=(1,0), U_1=(3,1) | a=1/3: residual (0,−1/3), norm 3; in general (1−3a,−a) has norm ≥ 1 | b=0: (1,0), norm 1 ≤ 3 | Check true | none |
| §1.5 | ℚ→ℚ_3, T=(1,1,1), U_1=(1,0,3), U_2=(0,1,1) | residual (1−a_1, 1−a_2, 1−3a_1−a_2); norm < 1/3 forces a_i ≡ 1 mod 9, third entry ≡ −3 mod 9: infimum 1/3 | route: pivots 1, 2; T′=(0,0,−3); b=(1,1); norm 1/3 | equal | none |
| §1.5, second Check | ℤ→ℚ_p, T=(1), U_1=(p) | a=1/p: residual 0 | \|1−bp\|_p=1 for all b∈ℤ | fails over a ring, as the Check says | none |
| §1.5, degenerate | m=0 or all U_i=0 | ‖ι(T)‖ | b=0: ‖ι(T)‖ | equal | none |
| §1.5, degenerate | X empty; W=0 (r=0) | 0; ‖ι(T)‖ | 0; ‖ι(T)‖ | equal | none |
| §1.5, trivial absolute value on F | any T, U | 0 if ι(T) in the F-span, else 1 | 0 if T in the K-span (rank is stable under field extension), else 1 | equal | none |
| Route identity ‖c·ι(u_1)+y‖=max(\|c\|,‖y‖), y(x_1)=0 | ℚ_3, u_1=(1,3), c=3, y=(0,1) | ‖(3,10)‖=1 | max(1/3,1)=1 | holds | none |
| Same identity without the largest-entry pivot | u=(1,1/3), c=1, y=(0,−1/3) | ‖(1,0)‖=1 | max(1,3)=3 | fails; the route's choice of pivot is needed and is made | none |
| Route, clearing the pivots in order | u_1=(1,0,3), u_2=(0,1,1), T=(1,1,1) | β_1=1 gives (0,1,−2); β_2=1 gives (0,0,−3) | u_2(x_1)=0 keeps entry x_1 zero | T′ vanishes at both pivots | none |
| §1.5 as ArithmeticTensorProductFormulaPartIII §10.1 uses it | finite place, max-norm of entries | F-residual < r | §1.5: K-residual ≤ F-residual < r | fits | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Mathlib `IsNonarchimedean`, `AbsoluteValue` | yes: `Mathlib/Algebra/Order/Ring/Basic.lean` and `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean` | yes: the ultrametric inequality and \|1\|=1 | cites no roadmap |
| ArithmeticTensorProductFormulaPartIII §10.1 (the consumer, for context) | PadicFunctionalAnalysis §1.5 | yes | yes | its supplier contract restates §1.5 with the same hypotheses (its README line 1110) |

- Downstream use: the finite-place descent of ArithmeticTensorProductFormulaPartIII §10.1, 4 clauses: F a field with nonarchimedean \|·\| → §1.5's hypothesis; ι : K → F with K a number field → §1.5's "K a field, ι a ring map"; the max of the entries → §1.5's max-norm; a strict bound → from §1.5's ≤.
- Placement and form: §1.5 follows §1.4, the last unit of Layer 1, before the layer's Examples, as a `###` heading; it has a needs line, no record line and no gap; 25 insertions, 0 deletions, no layer or item removed or retitled; the change adds no list line.
- Source locators checked against the text (2): [CM] Proposition 1.3.13 (CM line 4287) and Proposition 1.3.16(2)(i) (CM lines 4341–4350, printed p. 102), which give the infimum form for complete F; attainment over K and the absence of completeness come from the route, checked step by step above.
- Duplication: neither pinned library compares distances to a span after extension of scalars (searched `Analysis/Normed` and the uses of `IsNonarchimedean` in Tau Ceti by object); a search of all roadmaps on main and at the open heads for the statement finds only this pull request and #8480's addition to this same folder (C02).
- Overlap check: read CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras; nothing shared with §1.5. #8480's §1.5 is an addition to this roadmap, not a second owner; the description states the order.
- Automatic checks: the dependency check `depcheck: 128 roadmaps, 598 edges, 0 problem(s)`; the section check `sections: 0 finding(s) against 8ad636a60614`; the worker's checks all passed (its one note, the bare `import Mathlib`, is never a finding); nothing changes outside the pull request's own folders; no unit's fingerprint changes; `metadata.toml` has `core = true`, unchanged.
- Elaboration: `lake env lean TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean` exits with eleven `declaration uses sorry` warnings and nothing else; the file is unchanged, and §1.5 is not a headline.
- Library declarations opened (5): `TauCeti.unitBallIdeal_le_jacobson` (`Analysis/Normed/Ring/UnitBall.lean`); `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt`, `TauCeti.log_mul_of_norm_sub_one_lt` (`NumberTheory/Padics/Exp/Disc.lean`).
- Pull-request text: the sentences on supplier additions ("new sections at the end of a layer … Nothing else in those folders changes") and the shared-folder order for this folder hold at this head.
- Filed text: none found.

Source independence: changed passages only; 3 passages (the statement, the route and the Checks of §1.5) compared with 1 source ([CM] §1.3), nothing shared beyond single words; largest share [Col], 17 of 84 bracketed citations; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the finite-place descent of ArithmeticTensorProductFormulaPartIII §10.1. This rests on the README's motivation and references.

Scope: mainstream mathematics — headlines: Amice, Bull. SMF 92 (1964); Mahler, J. reine angew. Math. 199 (1958); Serre, Publ. IHÉS 12 (1962), venues as the references give them; added §1.5: Chen–Moriwaki, Springer LNM 2258 (2020), Props 1.3.13, 1.3.16 (read on arXiv); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch], [BGR] and [Bel] are settled as uncertified; §1.5 cites none of them and no locator of the changed text needs them.
- The targets of the seeded sample all lie in untouched text that the change does not affect; they were not read again in this review of the change.

## Source issues

- none

## For the human reviewers

- none
