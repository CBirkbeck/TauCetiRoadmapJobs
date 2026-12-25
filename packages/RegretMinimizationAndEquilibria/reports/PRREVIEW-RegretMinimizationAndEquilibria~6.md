# Review of RegretMinimizationAndEquilibria (pull request #8033 at a9f7484)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `b7ac6c7`. The change is one added section, 2.3 (balanced splits by multiplicative weights), with its two Lean declarations; the folder is identical to the head the previous review read, which raised no finding. The statement, its route and its Check were recomputed and are true in the README and in Lean, and the file elaborates with `sorry` as its only warning. Accepted with two small corrections (the id 2.3 is also taken by another open pull request; the section neither gives a locator nor says it is proved here) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Another open pull request also adds a §2.3 to this roadmap; the second to merge renumbers its addition and its citations

ArithmeticTensorProductFormulaPartVI (#8020) appends "2.3 Multiplicative weights against best responses" at the end of Layer 2, and the two heads conflict in both files of this folder. The description already says this and puts that pull request first in this folder, so the section here would become 2.4; the docstrings of `splitPotential` and `balancedSplit_le` ("2.3: …") and the citations of `RegretMinimizationAndEquilibria §2.3` in ArithmeticTensorProductFormulaPartIV's README (lines 31, 625, 808, 817 and 885) then change with it. Nothing to do before that merge.

## C02 — Section 2.3 gives no locator and does not say it is proved here

The guide to the build promises "Every claim carries a source locator in parentheses, or says that it is proved here" (line 61). Section 2.3 (lines 354–377) does neither, so a reader cannot tell whether the constants `(1/2 + ε)|S| + log(2|𝒮|)/(2ε)` come from the literature. The route paragraph already holds the whole derivation; "(Proved here.)" at its end (line 369) is all that is missing.

## N01 — The Check of 2.3 uses `ε = 1/2`, where the final bound holds for every colouring

At `ε ≥ 1/2`, `(1/2 + ε)|S| ≥ |S|`, so the closing comparison `1 ≤ 2 + log 2` (line 375) does not test the minimality hypothesis; the potential values 1.5 and 2.5 do test the definition. A Check at `ε < 1/2` would show the hypothesis at work: `𝒮 = {{1, …, 20}}`, `ε = 1/10`, `c ≡ 0` puts 20 elements in colour 0 against the bound `0.6·20 + log 2/0.2 ≈ 15.47`, and minimality fails already at `j = 2` (`Φ 2 = 1.21 + 0.81 = 2.02` against `0.99 + 0.99 = 1.98` with `c 2` flipped).

## N02 — Layer 2's Dependencies paragraph does not mention 2.3

Lines 385–386 list 2.1 and 2.2 only. A sentence at its end, "2.3 uses Mathlib's logarithm only", would complete it.

## N03 — Nothing in the text ties 2.3 to Layer 2, whose subject is two-player zero-sum matrix games

Section 2.3 uses nothing from Layers 1–2. One sentence in 2.3 would tie it to the layer: the potential is multiplicative weights on the `2|𝒮|` pairs `(S, b)`, and each `c j` is the colourer's best response to those weights.

## Verified sound

Earlier findings: the previous review (at 20ddbb3) raised none; its two small corrections and three format notes are unchanged at this head ("Every claim carries a source locator in parentheses, or says that it is proved here", line 61, still not met by 2.3: not repaired, and not blocking). The folder has no change since that head; the one commit since changes one line of ArithmeticTensorProductFormulaPartIV's README.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `splitPotential` (2.3), definition | `𝒮 = {{1}}`, `j = 1`; `j = 0` | `Φ 1 = (1+ε)+(1−ε) = 2` either colour; `Φ 0 = 2|𝒮|` (empty products; `0 ∉ S` by `S ⊆ Icc 1 n`) | correct | none |
| flip identity of the route | `j ∈ S`: factors `1+ε`, `1−ε`; `j ∉ S`: term unchanged | sum of the two choices `= 2·`(term at `j−1`) in both cases; instance `1.5 + 2.5 = 4 = 2·Φ 1` | `min ≤ Φ (j−1)`, so `Φ n ≤ 2|𝒮|` | none |
| second conjunct, division step | `D = log((1+ε)/(1−ε))`; `ε = 0.1`, `0.9` | `D = 0.2007 ≥ 0.2`; `2.944 ≥ 1.8`; needs `log(2|𝒮|) ≥ log 2 > 0`, given by nonemptiness | true | none |
| `f(ε) = (1/2+ε)log(1+ε) + (1/2−ε)log(1−ε) ≥ 0` | derivative by hand; `ε = 0.1`, `0.9` | `(1/2+ε)/(1+ε) − (1/2−ε)/(1−ε) = ε/(1−ε²)`, so `f′ = D + ε/(1−ε²)`; `f = 0.0150`, `1.820` | true; equivalent to `−log(1−ε)/D ≤ 1/2+ε` | none |
| Check of 2.3 (lines 373–375) | `ε = 1/2`, `c 1 = 0` | `Φ 1 = 1.5+0.5 = 2`; `c 2 = 1`: `0.75+0.75 = 1.5`; `c 2 = 0`: `2.25+0.25 = 2.5`; Lean probe proves `3/2`, `5/2`; bound `2 + log 2` | true | N01 |
| negative control: minimality | `𝒮 = {{1..20}}`, `ε = 0.1`, `c ≡ 0` | `20 > 15.47`; hypothesis fails at `j = 2`: `2.02 > 1.98` | hypothesis needed | N01 |
| degenerate `n = 0`; `𝒮 = ∅` in Lean | `𝒮 = {∅}`; `𝒮 = ∅` | `Φ 0 = 2 ≤ 2`, `0 ≤ log 2/(2ε)`; empty family: both conjuncts vacuous | true; `h𝒮` matches the prose | none |
| `ε ∈ [1/2, 1)` | any `S` | `(1/2+ε)|S| ≥ |S| ≥ w` | second conjunct trivial there; `ε < 1` gives positive terms | none |
| README vs Lean generality | ground set, minimality, casts | `S ⊆ Icc 1 n` ↔ subsets of `{1,…,n}`; `Φ j c ≤ Φ j (update c j (!c j))` ↔ "does not decrease when `c j` alone is changed"; `log (2 * ↑(#𝒮))` real | agree | none |
| 2.2 No-regret self-play (cited neighbour, untouched) | — | its *Needs* and statement are untouched and cite nothing the change alters | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | no roadmap (Mathlib `Real.log` only) | — | — | the section cites no other roadmap |

- Record: the README at the merge base and at this head have the same 4 layers and every item; the diff only adds lines (25 README, 22 Lean); 2.3 is the next free id on `main`, placed after 2.2 and before Layer 2's Examples; no list line and no contents line is added.
- Elaboration: `lake env lean` on `Suggested.lean`: 30 warnings, all `declaration uses sorry`, nothing else. The added declarations stand after the namespace's `end` under fully qualified names with docstrings and explicit binders, and no other command. Probe: `#check @balancedSplit_le` agrees with the README; the two Check values are proved; `simp [splitPotential]` leaves `balancedSplit_le` open (no padding).
- Dependency check: `depcheck: 128 roadmaps, 602 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Sources: 2.3 cites no source (C02); the other fourteen targets of the seeded sample lie in untouched text the change does not affect and were not re-read. Library: the pinned Mathlib and Tau Ceti hold no `splitPotential`, `balancedSplit` or pessimistic-estimator colouring.
- Overlap check: read PotentialGamesAndPriceOfAnarchy, ApproximateNashEquilibria, OnlineConvexOptimization, ZeroSumStochasticGames, KakutaniFixedPointAndContinuousGames, VariationalInequalities; nothing shared. ChernoffBoundsForBoundedSums §6.1 (set balancing) is the random-colouring bound, a different statement. ArithmeticTensorProductFormulaPartVI adds a different section under the same id (C01). ArithmeticTensorProductFormulaPartIV cites §2.3 at lines 31, 625, 808, 817 and 885, as a comparison, consistently with the statement here.
- Pull request text: the description names this folder as a supplier addition (a new section at the end of a layer, README and `Suggested.lean`) and the clash of ids with ArithmeticTensorProductFormulaPartVI; both agree with the head.
- Filed text: none found.

Downstream use: 2.3 `balancedSplit_le`, 7 clauses: family of subsets of `{1,…,n}` → `Finset (Finset ℕ)` with `hsub`; nonempty → `h𝒮`; `0 < ε < 1` → `hε₀`, `hε₁`; colouring → `ℕ → Bool`; potential → `splitPotential` (2.3, real body); minimality → `Function.update`; counts and logarithm → Mathlib `Finset.card`, `Real.log`. Its one citing roadmap, ArithmeticTensorProductFormulaPartIV 9.2, compares with it and says its own bound is not an instance.

Source independence: changed passages only. Five passages (2.3's statement, route and Check, and the two docstrings) compared with ArithmeticTensorProductFormulaPartIV 9.2, the only related text: no shared wording. 2.3 cites no source. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 1–3 are the no-regret and equilibrium results of Hart and Mas-Colell (2000), Blum and Mansour (2007) and Blackwell (1956); Layer 4 is the counterfactual regret minimisation of Zinkevich, Johanson, Bowling and Piccione (2007). 2.3 is the multiplicative-weights potential of 1.2 applied to balanced two-colourings. Rests on the README's Summary and References.

Scope: mainstream mathematics — Nash, Ann. of Math. 54 (1951); Blackwell, Pacific J. Math. 6 (1956); Hart–Mas-Colell, Econometrica 68 (2000); Blum–Mansour, J. Mach. Learn. Res. 8 (2007); venues taken from the References, not re-opened. The added 2.3 is classical derandomised set balancing by 1.2's potential, not the author's own.

## Not verifiable

- The literature on derandomised set balancing by a multiplicative potential (Raghavan, J. Comput. System Sci. 37, 1988; Arora, Hazan and Kale, Theory of Computing 8, 2012): no legal copy was reached by the previous round and none was opened in this one. That 2.3 states a classical result rests on knowledge of the literature, not on an opened text; 2.3 cites none of these works, and its route proves it in full.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
