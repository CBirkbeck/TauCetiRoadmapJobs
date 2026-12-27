# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVI~2

Repair of the design after review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVI (F01 P1; F02–F04 P2; no small corrections or format notes). Files changed: `packages/RestrictionToSynchronizedIntervalsPartVI/design/README.md`, `packages/RestrictionToSynchronizedIntervalsPartVI/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — not actionable in this package: RestrictionToSynchronizedIntervalsPartIV's design is still under review and is not in the merge order; accepting it and placing it before this roadmap are decided outside this package

What changed since the review: on the board's main, three of the four family suppliers now have accepted designs. Each is placed in the board's merge order: RestrictionToSynchronizedIntervals (board #47339, line 637 of the board main's `merge-order/ORDER.txt`), RestrictionToSynchronizedIntervalsPartIII (#47348, line 650) and RestrictionToSynchronizedIntervalsPartV (#47383, line 651). I checked every citation of them against those designs (`packages/<Name>/design/README.md` at board main 3dd203771). Every cited id exists and states what is used:

- RestrictionToSynchronizedIntervals 4.11(b) ("Rolls and free bars on products"): free bars of one length B with masses m and n have a product that is free of length B and mass m + n, and likewise for hyperfinite products. This is used in 2.14(d).
- RestrictionToSynchronizedIntervalsPartIII 1.2(d) ("Pencils of maps: the leakage form"): (#I − 1)·(D((A + z∘B)(S), X) − n) ≤ Σ_i D(P_i(S), X), under 1.2(c) (P_i = A + t_i∘B, each t_i keeping every subobject, t_i − t_j injective for i ≠ j) and D(z(W_s), W_s) ≤ n. This is used in 1.9(b) with S = X = K₂(U), z = fly₂(s, p, mask σ) and n = 0.
- RestrictionToSynchronizedIntervalsPartV:
  - 1.4(c), crop form: dim g(drip(π, U)) = dim ρ_B(f(U)) for S = Im_A(X), T = Im_A(Y) and A ≤ B. It is used in 1.3(c) with A = B/2.
  - 2.6(a) and 2.6(c): shares, SliceOK and Slim, with "Slim x gives a width".
  - 2.7: the Preliminaries (restrict and mass are monotone; the zone of onDouble) and 2.7(a) (freeness, and ev(s, x)(restrict(U, x)) = restrict(U, μ_s) for μ_s ≲ x).
  - 2.8(f): the exact balance, and arcs keep bind.
  - 2.9: the Preliminaries (ver₂(s, p, 1) = id, pours are wraps, Seat 0), the Definition (knot₂ and knot) and 2.9(c)–(d).
  - 2.10: Carving and SplitCell, 2.10(b) (tightening), and 2.10(c)–(d) (reeds, and the pair mapping u_s onto u_l × u_t).

The fourth supplier, RestrictionToSynchronizedIntervalsPartIV, has a submitted design (board commit f25ae0a61, its FIX-DESIGN~2). Its §3.7 "Graph masks" states (a), membership of pins in MM, and (b), MM(s, x, y, 0) = v(x) × (zone of ker ev(s, y)), as 1.1(b), 1.2 and their Checks cite. That design is not accepted yet and is not in the merge order.

The dependency check against the board main's order places this roadmap after RestrictionToSynchronizedIntervalsPartV (output below). No citation needed a change. Ownership stays where the review says it belongs, and nothing is restated here. The family citations stay in the bare form `RestrictionToSynchronizedIntervalsPartV 2.9`, which RestrictionToSynchronizedIntervalsPartV itself uses for its board-only suppliers: the section check reads only content main and open heads.

What remains is the acceptance of Part IV's design and its place in the order, which no edit of this package can bring about.

## F02 (P2) — applied

Mathlib contract: "for a ring free and finite as a ℤ-module" → "for a commutative integral domain free and finite as a ℤ-module (1.4(b), applied to O_K)". Same pattern in the 1.4(b) route ("O_K is an integral domain, free of rank n_K"). Added the Check *The finite quotient needs a domain* (ℤ × ℤ, ideal ℤ × 0) and a plan test.

Evidence: `[IsDomain S]` is among the standing variables of `Ideal.finiteQuotientOfFreeOfNeBot` at the pin (`Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean`). (ℤ × ℤ)/(ℤ × 0) ≅ ℤ is infinite.

## F03 (P2) — applied

Plan 1.8 statement and hypotheses now carry README 1.8(a)–(d): nonempty W, κ > 0 for the node bound, legal ω and f, and ω(c(t)) = ω(i) + 1. Same pattern: plan 1.9(a), 1.9(c), 1.10, 1.11(b)–(c), 2.12(b), 2.13(a), 2.14(c), 2.16(a), 2.16(c) and 2.17(a) regain the hypotheses their README clauses state.

Evidence: Card(1, 0) has one node, but (λ + 1)·κ^λ = 0. In the constant-child example, 0 < 1, 2 < 3 and 2 ≤ 3 hold, yet 1 ≤ 0 is false. Plan 1.9(c) without |v(x)| ≤ 1 fails at x = 1/p, e = 0. The README clauses and filed §§8–17 already had all of these hypotheses.

## F04 (P2) — applied

Summary: "For a mode m and an exponent e of moderate load" → "For a valid mode m and an exponent e ∈ ℕˢ whose load is moderate at the scale d", which is 2.16(d)'s "valid m and Seat e". Same pattern in the Conventions witness *A bigger mode loses length* ("For a valid mode m and e ∈ ℕˢ").

Evidence: Seat j means that load(j) is moderate at d (RestrictionSpacesOfStationsPartII §3.12 at its open head).

## Checks run

Dependency check (the brief's command, with the working tree's `merge-order/ORDER.txt`):

```text
candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 156 roadmaps, 893 edges, 0 problem(s)
```

The same command with the board main's `merge-order/ORDER.txt` (a scratch copy), which lists the family (for F01):

```text
candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervalsPartV (the intake inserts it when its design is accepted)
depcheck: 156 roadmaps, 897 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against bbeeecabaaca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The brief lists no gate failures. A design has no `Suggested.lean`, so there was no `#check` comparison to run.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Mathlib contract for `Ideal.finiteQuotientOfFreeOfNeBot`; 1.4(b) route | S = ℤ × ℤ, I = ℤ × 0; O_K = ℤ[i] with N = 2 and N = 1; K = ℚ with N = 10 | ℤ × ℤ has rank 2 over ℤ and (ℤ × ℤ)/(ℤ × 0) ≅ ℤ is infinite. #ℤ[i]/2ℤ[i] = 4 = N^(n_K). #O_K/O_K = 1. #ℤ/10 = 10 | False without the domain hypothesis; true for O_K | Domain hypothesis and Check added |
| Summary: the power cost | e = 0; the largest cut V of RestrictionSpacesOfStationsPartIII §2.12(b)(3) | e = 0: powY = id and both sides are 0 = 0. Largest cut: D(Y, range powY) = dim Y − rank powY = unit·res(fare·ν_s) by 1.10(d), which needs valid m | Agrees with 2.16(d) once m is valid | "valid", "e ∈ ℕˢ", "moderate at d" |
| Conventions: *A bigger mode loses length* | e = 0, m valid | unit·(B·res μ_s − 0) = dim Y(s, p, m), with HotPage (1) for valid m | Agrees with 1.10(d) | "a valid mode m" |
| Plan 1.8(a) | κ = 0, λ = 2, W = {w₁, w₂}, g = (1, 2) | Card(2, 0) = {(0, 0)}. The root takes b = g, m = 0 and j empty; g(w) ∈ {g(w), g(w)}. Holds | Holds at κ = 0 | Hypotheses carried |
| Plan 1.8(b) | (λ, κ) = (1, 0), (2, 3), (3, 1) | Card(1, 0): 1 node > 0 (excluded by κ > 0). Card(2, 3): 13 ≤ 27. Card(3, 1): 4 ≤ 4 | κ > 0 is needed | κ > 0 |
| Plan 1.8(c) | Review's example: I = {i}, #J = 3, ω = f = 1, c constant; positive control I = {i₀, i₁}, ω = (1, 2), #J = 4, f(i₁) = 0 | Review's example: the grade rule demands ω(c(t)) = 2 ≠ 1, so it is excluded. Control: 2 < 4 and 3 < 4; the step at i₀ forces 3·f(i₀) ≤ 4·0, so f(i₀) ≤ 0 = conclusion | The grade rule is needed | ω(c(t)) = ω(i) + 1 |
| Plan 1.9(c) | x = 1/p, e = 0 (no |v(x)| ≤ 1); x = 1/2, p = 3, e = 1 | First: |v(1/p − y)| = p > 1 for every y ∈ O_K, so it fails. Second: 1/2 = 2 + 3·(−1/2) and |v₃(−1/2)| = 1 | |v(x)| ≤ 1 is needed | Hypothesis added |
| Plan 1.11(c), 1.10 | e = 0 | twist(m, 0) = m is valid; verY(s, p, m, m, 1) = id is bijective and K_m = K_m | Consistent | twist(m, e) valid |
| Plan 2.13(a), rolled | (ℤ/4)², U = 0, V = first factor, δ = 1, with Q = 2X and with Q = X | Q = 2X: δ(v − u) = 1 = 2 − 1. Q = X (V ⊓ Q ⊄ Im_1): the right side is 0 < 1 | V ⊓ Q ≤ Im_δ(X) is needed | Hypotheses added |
| Plan 2.16(a) | (ℤ/4)², f = id, g = 2·id, h = 0, U = V = first factor | Im_1(Y) ≤ range h = 0 fails; D(V, range g) = 1 ≠ 0 = D(U, range f) | Half-bar condition on h is needed | All hypotheses added |
| Plan 2.17(a) | (ℤ/8)², δ = 1, f = 2·id, g = 0, U = first factor, L = 0 | 1 − 0 = 1 ≤ D(U, range f) = 2 − 1 = 1 | Holds | Free bars and L ≤ U stated |
| Plan 2.12(b), 2.14(c), 1.9(a), 2.16(c) | 2.12(b): f = 2·id on (ℤ/4)², c = 1, β = 2. 2.14(c): x = 0 | 2.12(b): f(U) has 2 elements = V ⊓ range f. 2.14(c): mass(U)·res 0 = 0 and bind(U, p, 0) has mass 0 | Consistent with the README clauses | README hypotheses carried |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §4 | 1.4 | same (the statement is unchanged; the route names the domain hypothesis of its Mathlib input, and one Check is added) |
| §§8, 9, 10, 11, 12, 13, 14, 16, 17 | 1.8–1.11, 2.12–2.14, 2.16, 2.17 | same (README unchanged; the plan's summaries of these clauses now carry the filed hypotheses, e.g. §8(b) "for r > 0", §8(c) "w(c(t)) = w(i) + 1", §9(c) "|v(x)| ≤ 1", §16(c) "a valid ratio mode m (shape 2)") |
| §16(d) | 2.16(d) | same (only the Summary's paraphrase gained "valid", as filed §16(d) has it) |

## Beyond the filed text

- 1.4: the Check *The finite quotient needs a domain* (ℤ × ℤ, ideal ℤ × 0).

## Notes for the maintainer

- F01 is marked not actionable. If it is re-raised, the remaining question for a human is whether this design waits for RestrictionToSynchronizedIntervalsPartIV's design to be accepted and placed in the merge order. RestrictionToSynchronizedIntervals, Part III and Part V are accepted and ordered on the board's main.
- No name other roadmaps cite changed. No section id changed.
- The review locates the semilocal two-unit criterion of 1.4(a′) in Vaserstein, *On normal subgroups of GL₂ over rings with many units*, Compositio Math. 74 (1990), Introduction, p. 158 (Numdam). No finding asks for it, and 1.4(a′) is unchanged, so it is not added here. A later lane may cite it there.
- Ownership against open pull requests was not rechecked beyond the family suppliers above; the review's overlap check found no second owner.
