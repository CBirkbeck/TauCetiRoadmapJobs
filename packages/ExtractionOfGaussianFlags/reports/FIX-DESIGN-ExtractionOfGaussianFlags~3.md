# FIX-DESIGN-ExtractionOfGaussianFlags~3: repair of the design review (round 3)

Review settled: `REV-DESIGN-ExtractionOfGaussianFlags~2`, with two findings, F01 and F02. It lists no small corrections and no format notes. It is the only review of this round, so the ids are unqualified. The review's own tables call the two findings R01 and R02; this report uses the ids of its numbered list. Files changed: `packages/ExtractionOfGaussianFlags/design/README.md` and `packages/ExtractionOfGaussianFlags/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Verified. Rows come first, f = [[0, 1], [0, 0]] and g = [[0, 0], [1, 0]]:
- g·f = [[0, 0], [0, 1]] and f·g = [[1, 0], [0, 0]];
- the printed negative control is Σ_j f(j, i)g(k, j) = Σ_j g(k, j)f(j, i) = (g·f)(k, i), so it gives g·f, not f·g;
- the suggested Σ_j f(k, j)g(j, i) = (f·g)(k, i) gives [[1, 0], [0, 0]].

So the review is right.

Old → new (Check "Order of the entries" of 1.1): "summing entry(f)(j, i)∘entry(g)(k, j) would give f·g" → "summing entry(f)(k, j)∘entry(g)(j, i), the rule with the roles of f and g exchanged, would give f·g". Two clauses were added: the rule sums over g's column and f's row index; reversing the factors alone gives g·f again.

Pattern: the plan's matching test, `plan.json` "order of entries", compares the full products g·f and f·g. It was already correct and is unchanged. I searched the README for other negative controls that hinge on an order or a convention:
- the spin witness of the Conventions: 1_({1}) ↦ 1_({2}) under the cycle 1 ↦ 2 ↦ 3 ↦ 1, against 1_({3}) for the other convention, recomputed;
- the width-bound Check of 2.3;
- the forwarding Check of 2.9.

Each of them computes the expression it prints. None needed a change.

## F02 (P2) — applied

Verified against the accepted board designs of the suppliers:
- HyperfiniteLengthCategoriesPartII §4.12(b) defines residue sums only over light sets and small types;
- §2.7(d) defines "small at G" as internally finite with |I|ₕ moderate;
- §2.6(b) sends every element that is not moderate to 0 under res;
- by the Checks of §1.2, moderate at ⊥ means finite;
- HyperfiniteLengthCategories §3.6(e) gives std(n) < idx for every n, and its Checks give |[idx]|ₕ = idx.

At G = ⊥, I = pt and k(∗) = idx, Reps(k) is not small, so the left side of the residue-sum formula lies outside the supplier's domain. The right side is res(idx)·f(∗) = 0. The finding is right.

Old → new:
- 1.1(c): "and Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G" → "and if every k(i) is G-moderate, Σ_p f(index p) = …". The hyperfinite hsum identity stays unrestricted.
- Route of 1.1(c): now says that the residue sum is defined because Reps(k) is small, and that the step uses k(i) G-moderate (PartII §§1.2(d) and 2.6(b)).
- New Check "The counts must be moderate for the residue sum", built on the witness above.
- 1.1's Dependencies now include PartII §§1.2 and 2.6.
- Plan: the statement, hypothesis, API entry and prerequisites changed to match, and a "moderate counts" test was added.

Pattern: I checked every other residue sum or hyperfinite product over an index type whose smallness depends on a hypothesis:
- Σ_(I⊔J) in 1.1(c): I ⊔ J is small because I and J are;
- X^(Σ_i J_i) in 1.1(d): J_i small and HyperfiniteLengthCategoriesPartII §4.12(a);
- (O^I)^J in 2.4: J × I is small at ledgerD and at G;
- the Σ_i over I′ small at G in 3.12(b).

In each, the smallness is already carried. The filed text has the same omission in §1(c), recorded below as `corrected: F02`.

## Checks

Dependency check (`gate --candidate … --only ExtractionOfGaussianFlags`):

```
candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name ExtractionOfGaussianFlags`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Worker checks, run with the tool's own Python:
- `validate_plan` gives `[]`;
- `design_summary` gives "design of ExtractionOfGaussianFlags: 3 layers, 14 targets, 44 tests, 2 gaps (2 for suppliers)". That is one test more than before, the new "moderate counts" test.
- `plan.json` keeps its JSON layout (indent 1) through a round trip.

A design has no `Suggested.lean`, so nothing was elaborated and no `#check` was run. No gate failure was listed for this round.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, order of entries | f = [[0,1],[0,0]], g = [[0,0],[1,0]], rows first | rule Σ_j g(k,j)f(j,i): (2,2) entry 1·1 = 1, others 0 → [[0,0],[0,1]] = g·f; Σ_j f(k,j)g(j,i): (1,1) entry 1·1 = 1, others 0 → [[1,0],[0,0]] = f·g; Σ_j f(j,i)g(k,j): (2,2) entry f(1,2)g(2,1) = 1 → [[0,0],[0,1]] | the wrong variant tells the rules apart; factor order alone does not | F01 |
| 1.1(c) residue sum, moderate k | k ≡ 0; k ≡ 1; I = {i₀}, k = 3, f = 2; k = (2,0,1), f = (3,5,−2); I empty | 0 = 0; Σ_I f = Σ_I f (index bijective, §4.12(c)); 6 = res(3)·2 = 6; 3+3−2 = 4 = 2·3+0·5+1·(−2) = 4; Σ_∅ = 0 = 0 | true | hypothesis added |
| 1.1(c) residue sum, moderate but infinite k | G = of(idx), I = pt, k(∗) = idx, f ≡ c | |Reps(k)|ₕ = idx, moderate at of(idx), so small; left side Σ c = res(idx)·c (§4.12(b)); right side res(idx)·c | true; the hypothesis is moderateness, not finiteness | none |
| 1.1(c) residue sum, k not moderate | G = ⊥, I = pt, k(∗) = idx | |Reps(k)|ₕ = idx > std(n) for all n, not finite, so not small at ⊥; left side undefined; right side res(idx)·f(∗) = 0 | excluded by the new hypothesis | new Check |
| 1.1(c) hsum identity | the same k = idx; k = (2,0,1), a = (3,5,−2) | hsum over [idx] of a(∗) = idx·a(∗); 4 = 4 | unrestricted, true | none |
| Route of 1.1(c), the G-tiny step | k(i) moderate, a(i) − val f(i) G-tiny | k(i)·a(i) − val(res k(i))·val f(i) = k(i)(a(i) − val f(i)) + (k(i) − val res k(i))·val f(i): moderate·tiny + tiny·moderate, G-tiny by §1.2(d) | uses moderateness, now stated | route clause |

## Maintainer notes

- No section id, target or Lean name changed. Every name other roadmaps cite is unchanged. The planned additions (StandardDistributions §1.13, StochasticOrders §4.7) and the `gaps` entries are unchanged.
- The consumers that use 1.1(c) are VerticalFluxReduction and its Parts, for integer wires. On the board they have only a filed text, and none of them mentions repetition types. Their designs must use the residue-sum formula for repetitions only with G-moderate counts.
- Ownership: no new construction was introduced, so no new ownership search was needed. The cited supplier clauses were read in the accepted board designs of HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII.
- The cached extraction of OAI26lib on this worker holds only the repository's top-level text, not `RC/Harp/Arity.lean`. So the review's quotation of the hypothesis of `sum_reps` was not checked against the file. The repair rests on the supplier definitions above.

## Beyond the filed text

- The Check "The counts must be moderate for the residue sum" of 1.1, and the plan test that mirrors it.
- HyperfiniteLengthCategoriesPartII §§1.2 and 2.6 in the Dependencies of 1.1, for the moderateness and res used by the corrected statement and its route.
- The clause in the Check "Order of the entries" that factor order alone gives g·f again.

## Doubts about the filed text

- None beyond the corrected statement below.

## Untrusted text

The review, the filed text, the supplier designs and the cached source extraction were read as data. None contained an instruction addressed to this lane.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §1 Powers, unions, repetitions, matrices of maps | 1.1(c) | corrected: F02. Filed: "Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f"; now "if every k(i) is G-moderate, Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G". The rest of §1 is as before. The Check of 1.1 that F01 corrects is not filed text. |
