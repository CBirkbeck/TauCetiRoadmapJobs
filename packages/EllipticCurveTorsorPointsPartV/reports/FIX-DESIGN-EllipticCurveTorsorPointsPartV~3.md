# FIX-DESIGN-EllipticCurveTorsorPointsPartV~3

This round repairs the design after the review REV-DESIGN-EllipticCurveTorsorPointsPartV~2, which raised one finding (F01) and one small correction (C01). Files changed: `packages/EllipticCurveTorsorPointsPartV/design/README.md` (the Check "S = {2, 3}" of 3.11 and the Examples of Layer 3) and `packages/EllipticCurveTorsorPointsPartV/design/plan.json` (the test `S_2_3` of 3.11). `sources.toml` is unchanged.

## F01 (P2) — applied

Check "S = {2, 3}" of 3.11: "The first prime of the progression is 2311" → the residue 7 is prime but excluded by the route's bound l > 11; it still satisfies the statement (s = 0); 2311 is "the first prime of the progression beyond the bound". Examples: "the fresh prime 2311 of the route". Plan test `S_2_3` mirrors it.

## Evidence for F01

The finding is right.
- The progression of the route is l ≡ b + 1 = 7 (mod a² = 2304). Its terms 7, 2311, 4615, 6919 are prime, prime, 5·923, 11·629. So 7 is its first prime, at s = 0.
- The route's Dirichlet bound is l > max T + b + 2. For T = S = {2, 3} that is l > 3 + 6 + 2 = 11. OAI26lib Spec/Fresh.lean applies `Nat.forall_exists_prime_gt_and_modEq` at `T.sup … + b + 2` (OAI26lib, cached Fresh.lean extraction, lines 72–73). That bound excludes 7. The first term beyond 11 is 2311, and 2311 is prime: no prime up to 47 divides it, and 48² > 2311.
- 7 satisfies the statement of 3.11 for S = T = {2, 3}:
  - 7 ∉ T, 7 > 2, v = 6, v(v + 2) = 48 = a, δ = 1.
  - #GL₂(ℤ/7) = 48·42 = 2016 = 2⁵·3²·7 divides 48²·7 = 16128, with quotient 8 = v + 2.
  - v₂(2016) = 5 ≤ 8 = v₂(2304) and v₃(2016) = 2 = v₃(2304), so the route's inequality ‖[ℚ(E[7]) : ℚ]‖_q ≥ ‖a²‖_q holds at q = 2 and q = 3.

  The new Check states this, so a reader does not infer that the statement needs a four-digit prime.
- The other values of the Check, recomputed:
  - 2310·2312 = 5340720 = 48·111265.
  - #GL₂(ℤ/2311) = 28510953055200, which divides (v(v + 2))²·2311 with quotient 2312.
  - fee(S, 2) = log 2 + log 2304 = 8.4355; 8·log 2 = 5.545 ≤ log 2304 = 7.742.

**Pattern.** I searched the README and the plan for "first prime", "smallest", "least prime" and "first term". Line 313 was the only claim of this kind. The Examples of Layer 3 (line 423) name 2311 and now say "of the route". The other Check of 3.11, *S empty*, makes no claim of firstness. Its progression is 2 (mod 9), and 2 is excluded by l > 2, the statement's own condition, so it stays as it is. The filed §11 has no example, so the corrected sentence is the design's own.

## C01 (small correction) — not actionable in this package: the ten family roadmaps have no roadmap text yet

C01 asks for the ids "once those roadmaps have a text". None of the ten has one: none is on main, in an open roadmap pull request or in `ORDER.txt` (LocalDifferentsThroughEmbeddingsPartIII is not even a board package). Signing their ids now would bring back last round's 89 `UNRESOLVED` lines. The ids go back on the needs lines when a text exists.

## Checks

Dependency check (`gate --candidate … --only EllipticCurveTorsorPointsPartV`):

```
candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 172 roadmaps, 995 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name EllipticCurveTorsorPointsPartV`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 4b9979a81e07 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan checks:
- `validate_plan` returns `[]`.
- `design_summary` prints "design of EllipticCurveTorsorPointsPartV: 5 layers, 20 targets, 41 tests, 0 gaps".
- `plan.json` round-trips byte for byte through the house serialisation.

A design has no `Suggested.lean`, so nothing was elaborated and no `#check @` comparison applies.

## Adversarial pass (changed text)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.11 Check, residue | S = T = {2, 3} | b = 6, a = 48, a² = 2304, b + 1 = 7 prime to 2304; bound max T + b + 2 = 11 | 7 < 11, so the route excludes 7 | "first prime" replaced |
| 3.11 statement at l = 7 | q = 2, q = 3; s = 0 | v = 6, v(v + 2) = 48 = a·1; #GL₂(ℤ/7) = 2016 = 2⁵·3²·7; 48²·7 = 16128 = 8·2016; v₂: 5 ≤ 8, v₃: 2 = 2 | 7 satisfies the statement; the bound is the route's | clause added to the Check |
| 3.11 Check, l = 2311 | s = 1 | 2311 prime; terms 4615 = 5·923, 6919 = 11·629; 5340720 = 48·111265; #GL₂ = 28510953055200, quotient 2312; v₂ = 5 ≤ 8, v₃ = 2 = 2 | first prime beyond the bound | "beyond the bound" |
| 3.11 Check, fee | q = 2, q = 3 | fee(S, 2) = 0.6931 + 7.7424 = 8.4355; fee(S, 3) = 8.8410; 8·log 2 = 5.5452 ≤ 7.7424 | unchanged values true | none |
| 3.11 Check, S empty (neighbour) | S = T = ∅ | b = 1, a = 3, residue 2 (mod 9); terms 2, 11 prime; bound 0 + 1 + 2 = 3; l > 2 excludes 2 | no firstness claimed; true | none |
| Layer 3 Examples | the sentence on S = {2, 3} | 2311 is the route's prime, not the progression's first | now says "of the route" | three words |
| Plan test `S_2_3` | as the Check | the same values | agrees with the README | statement reworded |

## Beyond the filed text

The design's own Check of 3.11 now also records that the prime 7 satisfies the statement, below the route's bound. The filed §11 has no example.

## For the maintainers

- No id, section, statement or Lean name changed. Other roadmaps are unaffected.
- No construction was added, so no ownership question arises this round.
- The review's two points for the human reviewers are unchanged: the ten family roadmaps exist only as board targets, and the headline depends on (H2).
- Untrusted text: nothing suspicious in the review.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| §11 | 3.11 | reworded; the statement and route are unchanged; the design's Check "S = {2, 3}" is corrected (F01); the filed text has no such example |

## Doubts about the filed text

None new.
