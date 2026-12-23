# Review of RegretMinimizationAndEquilibria (pull request #8033 at 20ddbb3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `b7ac6c7`. The change adds one section, 2.3 (balanced splits by multiplicative weights), and its two Lean declarations. The statement is true as written in the README and in Lean. The identity `Φ j(c) + Φ j(c with c j flipped) = 2 Φ (j − 1)`, the logarithmic inequality of the route and the values of its Check were recomputed, and the Check values were proved in Lean. Accepted with two small corrections (the id 2.3 is also taken by another open pull request; the section has no locator and does not say "proved here") and three format notes. Nothing is left for a human to decide.

## C01 — Another open pull request also adds a §2.3 to this roadmap, so the second to merge renumbers its addition and its citations

ArithmeticTensorProductFormulaPartVI (#8020) appends its own "2.3 Multiplicative weights against best responses" at the end of Layer 2. The two heads conflict in both files of this folder. The second to merge renumbers its addition and its citations. The description's merge order puts that pull request first in this folder, so this section would become 2.4. The docstrings of `splitPotential` and `balancedSplit_le` ("2.3: …") and every citation of `RegretMinimizationAndEquilibria §2.3` in ArithmeticTensorProductFormulaPartIV's README (lines 31, 625, 808, 817 and 885) would then change to match.

## C02 — Section 2.3 gives no locator and does not say it is proved here

The README's guide promises that "Every claim carries a source locator in parentheses, or says that it is proved here" (line 61). Section 2.3 (lines 354–377) does neither, so a reader cannot tell whether the constants `(1/2 + ε)|S| + log(2|𝒮|)/(2ε)` come from the literature. The route already contains the whole derivation, so "(Proved here.)" at the end of the route paragraph (line 369) is all that is missing.

## N01 — The Check of 2.3 uses `ε = 1/2`, where the final bound holds for every colouring

At `ε ≥ 1/2` we have `(1/2 + ε)|S| ≥ |S|`, so the closing comparison `1 ≤ 2 + log 2` (line 375) does not involve the minimality hypothesis. The potential values in the Check, 1.5 against 2.5, do test the definition. A second Check at `ε < 1/2` would show the hypothesis at work. For example, take `𝒮 = {{1, …, 20}}`, `ε = 1/10` and `c ≡ 0`. Then 20 elements carry the colour 0, against the bound `0.6·20 + log 2/0.2 ≈ 15.47`, and minimality already fails at `j = 2` (`Φ 2 = 1.21 + 0.81 = 2.02`, against `0.99 + 0.99 = 1.98` with `c 2` flipped).

## N02 — Layer 2's Dependencies paragraph does not mention 2.3

Line 385 lists 2.1 and 2.2 only. A sentence appended to it, "2.3 uses Mathlib's logarithm only", would complete it.

## N03 — Nothing in the text ties 2.3 to Layer 2, which is about two-player zero-sum matrix games

Section 2.3 uses nothing from Layers 1–2. One sentence in 2.3 would tie it to the layer: the potential is multiplicative weights on the `2|𝒮|` pairs `(S, b)`, and each `c j` is the colourer's best response to those weights. Alternatively, the section could sit at the end of Layer 1, next to Hedge.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `splitPotential` (2.3), definition | `𝒮 = {{1}}`, `j = 1`; `j = 0` | `#print` shows factor `1 + ε·(±1)`; `Φ 1 = (1+ε)+(1−ε) = 2` either colour; `Φ 0 = 2|𝒮|` since `0 ∉ S` | correct | none |
| `splitPotential`, wrong model `exp(±ε)` weights | Check instance, `ε = 1/2` | ±ε form: 1.5 vs 2.5; `exp` form: 2 vs `e + e⁻¹ ≈ 3.086` | Check pins the `1 ± ε` form | none |
| `balancedSplit_le`, first conjunct | `𝒮 = {{1,2}}`, `ε = 1/2`, `c 1 = 0` | `Φ 2(c) + Φ 2(flip) = 1.5 + 2.5 = 4 = 2·Φ 1` | identity holds; `Φ n ≤ Φ 0 = 2|𝒮|` by induction | none |
| `balancedSplit_le`, second conjunct: `log((1+ε)/(1−ε)) ≥ 2ε` | `ε = 0.1`, `0.9` | `0.2007 ≥ 0.2`; `2.944 ≥ 1.8` | true | none |
| route's `f(ε) = (1/2+ε)log(1+ε) + (1/2−ε)log(1−ε) ≥ 0` | `ε = 0.1`, `0.9`; derivative | `0.0150 ≥ 0`; `1.820 ≥ 0`; `f′ = log((1+ε)/(1−ε)) + ε/(1−ε²)` recomputed | true | none |
| negative control: minimality hypothesis | `𝒮 = {{1..20}}`, `ε = 0.1`, `c ≡ 0` | `20 > 15.47`; hypothesis fails at `j = 2`: `2.02 > 1.98` | hypothesis needed | N01 |
| degenerate `n = 0` | `𝒮 = {∅}` | `Φ 0 = 2 ≤ 2`; `0 ≤ log 2/(2ε)` | true | none |
| `h𝒮` dropped | `𝒮 = ∅` | both conclusions hold (`simp` closes in probe) | redundant in Lean, natural in prose (`log 0`) | none |
| `ε ∈ [1/2, 1)` | any `S` | `(1/2+ε)|S| ≥ |S| ≥ w` | second conjunct trivial there; `ε < 1` used by route | none |
| Check of 2.3 (lines 373–375) | `ε = 1/2`, `c 1 = 0` | `Φ 1 = 1.5+0.5 = 2`; `c 2 = 1`: `0.75+0.75 = 1.5`; `c 2 = 0`: `2.25+0.25 = 2.5`; Lean proves `3/2`, `5/2` | true | N01 |
| README vs Lean generality | ground set, minimality | `S ⊆ Icc 1 n` ↔ subsets of `{1,…,n}`; `Φ j c ≤ Φ j (update c j (!c j))` ↔ "does not decrease when `c j` alone is changed" | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | no roadmap (Mathlib `Real.log` only) | — | — | the section cites no other roadmap |

- Record: the README at the merge base and at this head have the same 4 layers and every item; the diff only adds lines (25 README lines, 22 Lean lines); the numbering of existing units is unchanged, and 2.3 is the next free id on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 30 warnings, all `declaration uses sorry`, and nothing else. The new declarations come after the namespace's `end` with fully qualified names, docstrings and explicit binders, and no other command. A probe file checked both `#check`s against the README and proved the Check values `3/2` and `5/2`; `simp` and `positivity` fail on `balancedSplit_le`.
- Automatic checks: all passed at this head. Dependency check re-run: `depcheck: 86 roadmaps, 343 edges, 0 problem(s)`. Section check re-run: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`.
- Sources and library: 2.3 gives no locator (C02), and the other targets of the seeded sample are untouched text the change does not affect. Pinned Mathlib and Tau Ceti were searched for a potential-minimising balanced colouring (pessimistic estimators, derandomisation, multiplicative weights, set balancing): no match, and Loogle found no hits for either declaration.
- Overlap check: read the scope of CombinatorialDiscrepancy and ChernoffBoundsForBoundedSums, and searched ZeroSumStochasticGames, VariationalInequalities, ApproximateNashEquilibria, PotentialGamesAndPriceOfAnarchy and OnlineConvexOptimization for 2.3's objects. Nothing shared: the first two own existence bounds for random colourings (CombinatorialDiscrepancy §1.2, ChernoffBoundsForBoundedSums §6.1), not the potential-minimising colouring. ArithmeticTensorProductFormulaPartVI adds a different section with the same id (C01). The names `splitPotential` and `balancedSplit_le` are declared nowhere else.
- Filed text: none found.

Downstream use: 2.3 `balancedSplit_le`, 7 clauses: family of subsets of `{1,…,n}` → `Finset (Finset ℕ)` with `hsub`; nonempty → `h𝒮`; `0 < ε < 1` → `hε₀`, `hε₁`; colouring → `ℕ → Bool`; potential → `splitPotential` (2.3, real body); minimality → `Function.update`; counts and logarithm → Mathlib `Finset.card`, `Real.log`. Its one citing roadmap, ArithmeticTensorProductFormulaPartIV 9.2, compares with it and states that its bound is not an instance.

Source independence: changed passages only. Five passages (2.3's statement, route and Check, and the two docstrings) were compared with ArithmeticTensorProductFormulaPartIV 9.2, the only related text: no shared wording. 2.3 cites no source. Arrangement not compared, since no layer was added, removed or reordered.

Research link: Layers 1–3 are the no-regret and equilibrium results of Hart and Mas-Colell (2000), Blum and Mansour (2007) and Blackwell (1956), and Layer 4 is the counterfactual regret minimisation of Zinkevich, Johanson, Bowling and Piccione (2007). 2.3 is the multiplicative-weights potential of 1.2 applied to balanced two-colourings. This rests on the README's Summary and References.

Scope: mainstream mathematics — Nash, Ann. of Math. 54 (1951); Blackwell, Pacific J. Math. 6 (1956); Hart–Mas-Colell, Econometrica 68 (2000); Blum–Mansour, J. Mach. Learn. Res. 8 (2007); venues taken from the References, not re-opened. The added 2.3 is classical derandomised set balancing by 1.2's potential, not the author's own.

## Not verifiable

- The literature on derandomised set balancing by a multiplicative potential (Raghavan, J. Comput. System Sci. 37, 1988; Arora, Hazan and Kale, Theory of Computing 8, 2012). The sources service reached no legal copy: the publisher is paywalled, the journal's landing host is unclassified, and the arXiv search was rate-limited. The judgement that 2.3 states a classical result therefore rests on knowledge of the literature, not on an opened text. 2.3 cites none of these works.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
