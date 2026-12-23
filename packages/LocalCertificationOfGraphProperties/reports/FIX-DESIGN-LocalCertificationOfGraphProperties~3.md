# FIX-DESIGN-LocalCertificationOfGraphProperties~3: repair of the design review

Files changed:
- `packages/LocalCertificationOfGraphProperties/design/README.md`
- `packages/LocalCertificationOfGraphProperties/design/plan.json`

`sources.toml` is unchanged: the one locator added, [GS] Sect. 2, p. 3, is already recorded there (Sections 2 and 5.1, with 3.2 in `cited_for`).

The review has one finding (F01), two small corrections (C01, C02) and one format note (N01). All four are right and all are applied. Nothing is disputed and nothing is marked not actionable.

## F01 (P2) — applied

The review's instance holds. Recomputed at r = 1 and n = 4 = 2r + 2:
- For b > 4, I_b is the path with identifiers 2b, 1, 2, b. It is injective, as 2b > b > 4 > 2. It is in P, because 2b = 2·b.
- Interior labels of at most β bits come in at most (2^(β+1) − 1)² families. So two values b ≠ b′ with b′ ∉ {2b, 4b} share one family.
- On the mixed path 2b, 1, 2, b′, the radius-1 ball of v₁ or v₂ misses v₄, and that of v₃ or v₄ misses v₁. Every view is therefore a view of I_b or of I_b′, so the mixed labelling is accepted.
- The ends of the mixed path are 2b and b′, with 2b ≠ 2b′ and b′ ≠ 4b. So it is not in P, and s(4) = ⊤.

The universal scheme of 3.1 exists there, but its labels are not of order n².

Old (Layer 3 opening): "Every property of finite connected graphs with identifiers has a scheme, with labels of order n² bits; …".
New: "… has a scheme, with labels of order n² bits when the identifiers are bounded by a polynomial in n and the inputs lie in finite sets; …".

Pattern: the same missing clause appeared in two more places, both now repaired.
- **2.6(a).** The bound "[N] × [n] × [max(Δ, 1)] × [nB + 1]" used N and Δ without hypotheses. It now reads "For identifiers below N, maximum degree Δ and w with values in [B + 1] ⊆ ℕ, …", as in 2.2(c). plan.json's 2.6 statement now has the same clause.
- **plan.json 3.1.** The statement gave n⌈log₂ N⌉ + … bits with N unbound. It now reads "for identifiers below N and finite X (plus ⌈log₂ #Y⌉ per pair for edge inputs in a finite Y); of order n² when N is bounded by a polynomial in n and X, Y are finite".

Every other label count already carries its bound:
- 2.1(c) and 2.2(c) say "identifiers below N";
- 3.1 says "identifiers below N … finite X";
- 3.2 involves no identifiers;
- 4.5, 4.6 and 4.8 bound #V ≤ M and the weights by B.

The Summary makes no claim about upper bounds on label size.

## Small corrections and format notes

- **C01, applied.** The 3.2 Check said "with identifiers it has a scheme with labels of order log n bits ([GS] Sect. 5.1, p. 12)". It now reads "on connected graphs with identifiers bounded by a polynomial in n it has a scheme with labels of order log n bits ([GS] Sect. 2, p. 3 and Sect. 5.1, p. 12)". Witnesses:
  - identifiers in {1, …, poly(n)}: GoosSuomela2016 lines 110–111, printed p. 3;
  - "chromatic number of a connected graph is larger than 2": line 413, printed p. 12.
- **C02, applied.** In the Examples of Layer 4, the solution "(1, 0)" now reads "1 at the name leading the block of size 1 and 0 at every other name, the name leading the block of size 2 and the names leading no block (whose block sum is the empty sum 0) alike". Recomputed:
  - Take V = {x, y, y′} with blocks {x} and {y, y′} led by n(x) and n(y), a single statistic, ω ≡ 1, A = ℕ and χ(i, h, z) meaning h = z mod 2.
  - Then z = 1, 2 and 0 at n(x), n(y) and n(y′) (and 0 at every other name). The unique Hd is 1, 0, 0 (and 0 elsewhere), with headers Hd ∘ p = (1, 0, 0) at (x, y, y′).
- **N01, applied.** In 3.5, item (iv) "the edges selected by edge inputs in {0, 1}, as in 2.1, form a spanning tree" now drops ", as in 2.1". The statement already says what the selection is. The needs line of 3.5 (1.1, 1.3, 1.5, 3.4) stays as it is.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 3 opening, as written | F01's paths at r = 1, n = 4: identifiers 2b, 1, 2, b and 2b, 1, 2, b′ | ≤ (2^(β+1) − 1)² interior families against infinitely many b; balls of v₁, v₂ miss v₄ and balls of v₃, v₄ miss v₁; ends 2b, b′ with b′ ≠ 4b, b′ ≠ b | fails: s(4) = ⊤ | F01 |
| Layer 3 opening, amended | n = 10, N = 100 = n², #X = 2, no Y; n = 1 | 10·7 + 45 + 10 = 125 ≤ 2n² = 200; n = 1: ⌈log₂ N⌉ + ⌈log₂ #X⌉ bits, no pair term; F01's instance is outside the hypothesis (2b is not polynomial in n) | holds | none |
| 3.2 Check (C01) | GS conventions; spanning tree plus cycle counter with N ≤ n^c | identifiers on p. 3 and connectivity on p. 12 hold; 2.1(c) gives ⌈log₂ N⌉ + ⌈log₂ n⌉ ≤ (c + 1)⌈log₂ n⌉ + 1, plus a counter below n | holds | C01 |
| 2.6(a) bound | path u – r – v with ids 1, 2, 3, N = 4, Δ = 2, B = 1, w ≡ 1; one vertex (Δ = 0) | a = 2 < 4, d ≤ 1 < 3, q ≤ 1 < 2, σ = (1, 3, 1) ≤ nB = 3; one vertex: q = 0 ∈ [max(0, 1)] = [1], σ = w ≤ B | holds | pattern of F01 |
| plan 3.1 "of order n²" | N = 2^n (not polynomial) | n·n + n(n − 1)/2 + n⌈log₂ #X⌉ is still of order n², so a wording "only when" would be false; the sufficient form is kept | holds as a sufficient condition | wording |
| Layer 4 example (C02) | V = {x, y, y′}, blocks {x}, {y, y′}; one extra name i ∉ n(V) | z = 1, 2, 0, 0; Hd = 1, 0, 0, 0; χ is independent of headers through ω ≡ 1, so the solution is unique; headers (1, 0, 0) | holds | C02 |
| 3.5 (iv) (N01) | the 4-cycle with three edges selected; the 16-cycle of the route with 2n − 2 = 14 selected | edge inputs in {0, 1} still define the selection; 14 ≠ 15 edges, so no spanning tree | holds | N01 |

## Checks

Dependency check (`gate --candidate`):

```
candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 288 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`):

```
sections: 0 finding(s) against 693f400a329f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other runs:
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The tool notes that Lean names outside TauCetiRoadmap were not checked on this host. `IsDFSForest.isAncestor_iff`, the lead in the job's `citations.md`, is GraphSearchStructure's declaration, stated in its §2.1, as the review also found.
- `plan.json` parses as JSON after the edits.
- No elaboration: the design has no `Suggested.lean` at this stage, and no Lean name was added or removed.
- No gate failures were listed for this round.

## For the maintainer

- No section id, heading or Lean name changed, so no other roadmap's citation is affected.
- No supplier addition and no new supplier. Ownership against open pull requests was not re-examined, because no new construction was added.
- The two questions in the review's section for the human reviewers (the licence of OAI26lib, and the closeness of the planned names `ParentTest`, `SumCheck` and `NameCheck` to the library's names) change nothing here.
- No suspicious text was found in the review.

## Beyond the filed text

- The Layer 3 opening (design text) now states the hypotheses under which the universal scheme has labels of order n² bits.
- The Layer 4 example (design text) gives the solution of its parity system at every name.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §7(a) | 2.6(a) | reworded. The filed bound "[N] × [n] × [max(Δ, 1)] × [nB + 1]" now names its hypotheses "identifiers below N, maximum degree Δ", taken from the filed §5(c), which defines N and Δ. The bound is unchanged. |
| §8 (its Check on non-bipartiteness) | 3.2, first Check | reworded (C01). The filed "with identifiers it has a scheme with order log n bits (GS Sect. 5.1, p. 12)" now carries the hypotheses of the cited source, connected graphs with identifiers bounded by a polynomial in n, with the locator [GS] Sect. 2, p. 3 added. |
| §9(b) | 3.5 | reworded (N01). The filed pointer "(an edge input, as in §4)" was rendered by the design as "as in 2.1"; the pointer is dropped because the selection by edge inputs in {0, 1} is stated in 3.5. The statement is unchanged. |
