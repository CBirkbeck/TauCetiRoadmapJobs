# FIX-DESIGN-SimultaneousNearMinimizers~2 — report

One review, `REV-DESIGN-SimultaneousNearMinimizers`, with three findings (F01–F03), no small corrections and no format notes. Files changed: `packages/SimultaneousNearMinimizers/design/README.md` and `packages/SimultaneousNearMinimizers/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Summary, second paragraph: "a set C of candidates" → "a nonempty set C of candidates".

Evidence. The reviewer's instance makes the old Summary false. Take I a singleton, C = ∅, Ω = {0} ⊆ ℝ, L = ∅, e = M = 1, R = 16, T = 2. Then (1, 1, 1, 16) is a budget (16 ≤ 16) and 2 < 4. L is feasible through every n, since Ω ≠ ∅. The cost hypotheses hold vacuously, but there is no map I → C. §2.12(a) already requires C nonempty, and so does OAI26lib `P/Picks.lean`, `picks` (`[Nonempty C]`, OAI26lib Picks extraction line 106).

Pattern: I checked every other place that introduces candidates. §1.1(c) has "C a nonempty type", §1.2(b) "a nonempty set C", §2.12(a) "C a nonempty set" (inherited by (b) and the new (c)). §3.13(c) takes all queries as candidates, a nonempty set (it contains the constant 0), and §3.13(d) has "X nonempty". The other Summary bullets name no candidate set. No other occurrence needed a change.

## F02 (P2) — applied

§1.7 Checks: the old Check "Why (a) needs finitely many values" is replaced by two Checks.
- *Every plan takes finitely many values.* For any plan P, s = {a_i : a ∈ supp P, i ∈ I} has #s ≤ n·#supp P, so (a) applies to every plan, with a bound that grows with #supp P. (b) applies (a) to the pool because there #s ≤ R⁶·n·vw(#K, H), however large the pool's support.
- *The incidence tests are needed.* This one is computed (one task, C = ℕ, P = ½δ_0 + ½δ_2).

Evidence. The old Check is false. A plan is a finite-support probability (§1.2(b)) and I is finite, so the rows in its support take only finitely many values, and §1.7(a) applies to the plan itself. In the reviewer's instance (one task, C = ℕ, P = δ_0), the single test [a = 0] has integral 1, which forces D = δ_0, so E_D[inc(w, ·)] = w(1, 0) = E_P[inc(w, ·)] for every w. What OAI26lib actually distinguishes is the bound, not whether (a) applies. `P/Scatter.lean`, `scatter`, takes any plan and any finite s containing its values (Scatter extraction lines 37–43). `card_keys` (lines 67–72) gives the uniform bound (R⁶·n)·N on the values of the pool. The plan target 1.7.a now carries the two Checks as tests.

Pattern: the §1.8 *Relation* sentence "against all cost tables in range that family is indexed by I × C, and C may be infinite" also concerns thinning against cost tables. It is a different claim and it is true: the family of functions w ↦ w(i, c) is indexed by I × C. It says nothing about which plans (a) applies to. It is the filed §8 Relation and was left as it is. No other sentence says that an arbitrary plan cannot be presented.

## F03 (P2) — applied

§2.12 gains clause (c), *With the elementary obstruction*:
- **Statement.** Take the data of (a) or of (b), with M < (1 + e)^T in place of 2M < (1 + e)^T and L feasible through R⁵·(#I·R + 1)^(#I·T). Then some a makes L ∪ {cmp_e(key(i, a_i), key(i, c))} feasible through R. In particular this holds under 2M < (1 + e)^T, which is the filed form.
- **Around it:** a route, a Check comparing the two lengths, a reworded *Relation*, §2.12(c) added to the Conventions list of this roadmap's own clauses, and plan target 2.12.c.

Evidence that the finding is right. The filed §12 Relation says that with the elementary docket the route gives the statement under feasibility through R⁵·(#I·R + 1)^(#I·T). The design kept only "the route would put #I into it". The design had already turned the matching filed §8 Relation into §1.8(d), so this statement belongs beside 2.12(a)–(b) in the same way.

Why the route holds, step by step:
- It is the route of (a) with §1.8(d) in place of §1.8(c), and that is the only step that uses the growth hypothesis. §1.8(d) needs only M < (1 + e)^T, which is why (c) is stated with the weaker hypothesis. The reviewer allowed that version as an addition; the filed growth hypothesis is the "in particular" sentence.
- The challenge game built in the route has #supp ch(a, i) ≤ #s ≤ R, so every move has at most #I·R choices. The docket is therefore at most Σ_(m<#I·T) (#I·R)^m ≤ (#I·R + 1)^(#I·T) rows, by the binomial expansion; a script checked this for n ≤ 3, R ≤ 5, T ≤ 3.
- Gathering the deductions takes #d·R⁵ cells, and the earlier steps need only feasibility through R ≤ R⁵.
- The budget stays a hypothesis because the constructed game is a challenge game in the sense of §1.2(b). The *Needs:* line of 2.12 (§§1.2, 1.8, 2.9 and 2.11) already covers §1.8(d).

## Adversarial pass (changed and added statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary selection lemma, C nonempty | I = {1}, C = ∅, Ω = {0}, L = ∅, (e, M, R, T) = (1, 1, 16, 2) | budget 16 ≤ 16; 2 < 4; maps I → C: 0 | false without "nonempty" | F01 edit |
| Summary, I = ∅, C nonempty | n = 0, R = 2 | budget 0 ≤ 2e; the empty map; L feasible through 2 ≥ R | holds | none |
| §1.7 Check 1 (finite values) | P = ½δ_(a) + ½δ_(b) with n = 2, a = (0, 1), b = (1, 5) | s = {0, 1, 5}, #s = 3 ≤ n·#supp P = 4 | holds | Check |
| §1.7 Check 2 (incidence tests) | n = 1, C = ℕ, K = ∅, P = ½δ_0 + ½δ_2 | hit = 1; tests [a = 0], [a = 2] with integrals ½, ½; supp D ⊆ {0, 2} forces D = P; #supp D = 2 ≤ #K + n·#s + 1 = 3; δ_0 gives w(1, 0), P gives (w(1, 0) + w(1, 2))/2, e.g. 1 vs 1.5 for w = (1, 2) | holds; separates (a) from bare thinning | Check |
| §1.7 Check, reviewer's instance | n = 1, C = ℕ, P = δ_0 | test [a = 0]: 1 = 1, D = δ_0, E_D[inc] = w(1, 0) = E_P[inc] | old Check refuted, new consistent | F02 edit |
| §2.12(c) degenerate I = ∅ | n = 0 | (0·R + 1)^0 = 1, length R⁵ ≥ R; empty choice | holds | none |
| §2.12(c) T = 0 | M ≥ 1 | M < (1 + e)^0 = 1 fails | never applies at T = 0 | none |
| §2.12(c) one task | n = 1, R = 16, e = M = 1, T = 2 *(script)* | R⁵ = 1,048,576; 17² = 289; product 303,038,464; (a): 16^47 ≈ 3.9·10^56 | (c) is shorter | Check |
| §2.12(c) weaker growth | n = 1, R = 16, e = M = 1, T = 1 *(script)* | 1 < 2 holds, 2 < 2 fails; R⁵·17 = 17,825,792 | (c) admits T that (a) refuses | Check |
| §2.12(c) many tasks | n = 100, R = 1600, e = M = 1, T = 2 *(script)* | budget 1600 ≤ 1600; log₁₀ of (c) = 1056.85; log₁₀ of (a) = 150.59 | (a) is shorter; neither bounds the other | Check |
| §2.12(c) docket count | n ∈ {1, 2, 3}, R ∈ {2, …, 5}, T ∈ {1, 2, 3} *(script)* | Σ_(m<nT) (nR)^m ≤ (nR + 1)^(nT) in all 36 cases | holds | none |
| §2.12(c) cell count | R = 2 | R + 4R² = 18 ≤ 5R² = 20 ≤ R⁵ = 32; #d·R⁵ ≤ R⁵·(nR + 1)^(nT) | holds | none |
| §2.12(c) direction of comparison | one point, costs 1 and 3, e = ½, M = 3, R = 96, T = 3 (n = 1) | budget 48 = 48; M = 3 < 1.5³ = 3.375 (the hypothesis of (c); 2M = 6 would need T ≥ 5 in (a)); selected f: 1 ≤ 1.5, 1 ≤ 4.5; g: 3 > 1.5 | same direction as (a) | none |

## Checks

Dependency check (`gate --candidate`), exit 0:

```text
candidate: SimultaneousNearMinimizers is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

Section check (`gate --sections`), exit 0:

```text
sections: 0 finding(s) against 1516258b60a7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also run:
- `signs` on the README: `signs: 0 problem(s)`.
- The design lane's `validate_plan` on `design/plan.json`: no problems. The plan now has 64 targets (2.12.c added) and still no gaps.

No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite changed. 2.12(a)–(b) keep their wording, and §2.12(c) is new. The consumers cite §17, §17(d) and §21, which are untouched.
- No `Suggested.lean` at this stage, so no Lean name changed. At the package stage, 2.12(c) is a README target (the plan names it `exists_selection_elementary`). It goes into `Suggested.lean` only if the package judges it a headline.
- No supplier citation was added or changed. The ConvexAnalysisAndDuality §1.5 dependency recorded by the design is unchanged.
- No source was fetched. The OAI26lib locators used above (`picks`, `scatter`, `card_keys`) were read in the worker's cached files of the same commit.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| §12 (statement) | 2.12(b), with general form 2.12(a) | same (untouched) |
| §12 (Relation: the statement under feasibility through R⁵·(#I·R + 1)^(#I·T) from the elementary docket) | 2.12(c) | moved, reworded: stated as a clause with M < (1 + e)^T. The filed hypotheses (2M < (1 + e)^T) are its "in particular" case. |

No other filed section was touched. The Summary sentence corrected by F01 and the §1.7 Check corrected by F02 are not filed text; filed §7(a) is unchanged in 1.7(a).

## Beyond the filed text

- §2.12(c) is stated under M < (1 + e)^T, which is weaker than the filed growth hypothesis that the filed Relation implies. The filed form follows from it.
- New Checks: two in §1.7 and one in §2.12. New plan tests: two on 1.7.a and one on 2.12.c.

## Doubts about the filed text

None new.

## Untrusted text

The review asked for nothing outside the job. Nothing suspicious to report.
