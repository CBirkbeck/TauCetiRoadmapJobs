# FIX-DESIGN-EntireCurvesAndGeneralTypePartIV~2

Repair of the review REV-DESIGN-EntireCurvesAndGeneralTypePartIV (one finding, F01; two small corrections, C01 and C02; three format notes, N01 to N03). Files changed: `packages/EntireCurvesAndGeneralTypePartIV/design/README.md` and `packages/EntireCurvesAndGeneralTypePartIV/design/plan.json`. `sources.toml` is unchanged, and no source was fetched. The package adds nothing to any supplier.

## F01 (P2) — applied

Right: the empty family's intersection is ℂ^N, which contains 0. The 17.1(a) second bullet now reads "Intersections of nonempty families and finite unions …", and the plan's `inter_union` API line says the same. A negative-control Check (plan test `empty_family`) covers the empty family, the nonempty case and the empty union.

## C01 (small correction) — applied

Verified at the base's board head (69b1681): §6.5(i) needs §6.4(g), §6.4(g) needs §6.4(f), and §6.4(f) is T2. The pattern occurs twice more. Part II's (53) needs (52), which needs (48), which needs base §4.6(e) (T2). Part III's (29) needs (27), which needs (25), which needs base §6.2(b) (T2). 21.4 now records all three.

## C02 (small correction) — applied

For f = y_0y_2² − y_1³ the partial derivatives are y_2², −3y_1² and 2y_0y_2. The 18.4 Check now writes the gradient in coordinate order, (y_2², −3y_1², 2y_0y_2). The conclusion is unchanged: the gradient vanishes at (1, 0, 0).

## N01 (format note) — applied

19.2: the exponent (1 + δ)m − j is now r (route steps 4–5, Check, plan test `sign_of_r`, formerly `sign_of_t`). 18.5, and step 1 of 21.2 (same clash): the index b_0 is now r, with X_r ∉ I. 19.3 keeps the base's notation (§§6.3, 6.5): ξ, t in K, complex points p = (ξ, t).

## N02 (format note) — applied differently

Check-only citations were added where the needs line names nothing from the section:
- 18.4: EntireCurvesAndGeneralType §§4.3(b)(iv) and 4.3(b)(vii).
- 20.1 and the Layer 20 Dependencies: EntireCurvesAndGeneralTypePartIII §16.6.
- 19.3, the same gap, which the review did not list: EntireCurvesAndGeneralTypePartII §8.4.

The lines for 20.1 and 21.1 already name PartII §8.2(b) and base §5.4(c), so they were left unchanged.

## N03 (format note) — applied

The Conventions "Formal statements" item no longer promises a file. It now gives the rule: carriers of the earlier parts are restated as definitions with real bodies. A statement whose carrier has no such body at the pins is not stated, and the docstring names the statement and the missing carrier.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a), second bullet (repaired) | empty family; family {S_1, S_2} = two punctured lines ℂv, ℂw (v, w independent) in ℂ²; empty union; N = 0 | ⋂∅ = ℂ^N ∋ 0 (excluded now); S_1 ∩ S_2 = ∅, closed homogeneous; ∅ ∪ {0} = {0} closed; ℂ^0 ∖ {0} = ∅, so only ∅ qualifies | holds as repaired | bullet + Check + plan |
| 17.1, new Check | nonempty (S_i) | 0 ∉ S_(i_0) ⇒ 0 ∉ ⋂; (⋂S_i) ∪ {0} = ⋂(S_i ∪ {0}), an intersection of closed sets; c·y ∈ S_i for all i | true, and it separates the empty from the nonempty family | added |
| 18.4, cusp Check | f = y_0y_2² − y_1³ at (1, 0, 0) and at (1, 1, 1) | ∇f = (y_2², −3y_1², 2y_0y_2) = (0, 0, 0) at (1, 0, 0); at (1, 1, 1) ∈ S_x (1 − 1 = 0) it is (1, −3, 2) ≠ 0 | singular only at the cusp line, as the Check uses | order fixed |
| 18.5 route (index r) | ℙ¹: V = (1, 0), I = 0, r = 0 | v = (1, t); a = (Y_0², Y_0Y_1), B = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − h·Y = (0, 0, Y_0²(Y_1² − Y_0Y_2)) | agrees with the 18.5 Check | rename only |
| 21.2 step 1 (index r) | V = (1, (X_1)), n = 0 | X_1 ∈ I, X_0 ∉ I, so r = 0; v = (1, 0), v′ = (1, 1) | r exists because I misses some X_i | rename only |
| 19.2 steps 4–5 (exponent r) | n = 1, m = 2, δ = 1, j = 3 | r = 4 − 3 = 1, E = 6; (j + r)·(lG + lX) − E·lX = 4lG − 2lX = m·((1 + δ)lG − (n + 1 − δ)lX) = 2(2lG − lX) | identity exact | rename only |
| 19.2 Check (r ≥ 0) | j = 5, m = 2, δ = 1 | r = −1 < 0; j ≤ (1 + δ)m fails (5 > 4) | equivalence holds both ways | rename only |
| 21.4, base outlines | §6.5(i) chain at 69b1681 | §6.5(i) *Needs* 6.4(g); §6.4(g) *Needs* 6.4(f); §6.4(f) "Route (T2)" | recorded | added |
| 21.4, Part II outline | (53) chain in the accepted Part II design | (53) ← (52) ← (48) (T2) ← base §4.6(e) (T2); (43) ← (e), (f), base §4.4 (listed) | §4.6(e) was missing | added |
| 21.4, Part III outline | (29) chain at Part III head 1ccf065 | (29) ← (27) ← (25) (T1) ← base §6.2(b) (T2); (58) ← (56) ← (55) ← (54), base §4.6(f) (listed) | §6.2(b) was missing | added |
| Conventions, Formal statements | headlines whose carriers may lack bodies | none asserted; rule stated | no mathematical claim | reworded |

No `Suggested.lean` exists at the design stage, so nothing was elaborated.

## Checks run

Dependency check (after all edits):

    candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

There is no UPWARD or CYCLE line. The worker's sign check (`depgraph.sign_problems`, run on the changed needs lines and Dependencies paragraphs against the old README) reports none. `plan.json` parses, and it now has 37 tests.

## Supplier citations of the changed lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(iv) | yes (69b1681) | yes | T_y has dimension n + 1 (Check only) |
| 18.4 | EntireCurvesAndGeneralType §4.3(b)(vii) | yes (69b1681) | yes | tangent spaces from the vanishing ideal (Check only) |
| 19.3 | EntireCurvesAndGeneralTypePartII §8.4 | yes (accepted design) | yes | its Checks: the envelope condition on ℂ² at δ ≥ 2 (Check only) |
| 20.1 | EntireCurvesAndGeneralTypePartIII §16.6 | yes (1ccf065) | yes | its Checks: a constant satisfies det ≥ c > 0 nowhere (Check only) |
| 21.4 | EntireCurvesAndGeneralType §§4.6(e), 6.2(b), 6.4(f), 6.4(g) | yes (69b1681) | yes | each is T2, except (g), which is T1 resting on (f) |

## For the maintainer

- The base design EntireCurvesAndGeneralType is not in this worker's checkout. It was read at its board pull request head 69b1681 through a read-only GitHub contents request, and Part III was read at 1ccf065. If later repairs of those designs change §6.4(f) or (g), §6.2(b), §4.6(e), (25) or (48), 21.4 should follow.
- No name that another roadmap cites changed. The plan test `sign_of_t` is renamed `sign_of_r`, and the plan gains the test `empty_family`.
- The review's "Questions for the author" were left as they are, since neither is a finding. One asks where Theorems A and B stand against the published literature (Lang's conjecture); the other asks whether earlier parts' labels might move. Answering the first needs a source the manifest lacks.
- Ownership was checked against the open pull requests only through the review's audit. This round adds no construction.
