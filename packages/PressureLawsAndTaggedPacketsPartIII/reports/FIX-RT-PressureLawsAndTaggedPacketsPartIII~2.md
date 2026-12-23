# FIX-RT-PressureLawsAndTaggedPacketsPartIII~2: red-team round 2 repaired

Both passes of round 2 raise the same finding, so one section settles both. Three small corrections and one format note were applied too (listed after it). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the four units under `additions/` are unchanged.

## RT-PressureLawsAndTaggedPacketsPartIII~2a/F01, RT-PressureLawsAndTaggedPacketsPartIII~2b/F01 (P2) — applied

Verified. PressureLawsAndTaggedPacketsPartII is now an open pull request that adds its folder. At its head (fa88cf9) it has `### 1.1`–`### 1.5`, `### 1.13` and `### 3.11`, and its §3.11(c) is the statement 1.3(c) uses. Before this repair the section check did not list that roadmap among those it read. The ids were left unsigned while Part II existed only on the board, and that reason no longer holds.

Old → new:
- 1.2 *Needs:* "PressureLawsAndTaggedPacketsPartII 1.1; PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3" → "PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3".
- 1.3 *Needs:* the four unsigned ids → "PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11".
- Layer 1 Dependencies: the same two forms, and "its clause (c) is the one that needs PressureLawsAndTaggedPacketsPartII §§1.13 and 3.11".

Pattern: I searched the README for any roadmap name followed by an unsigned id. No other occurrence exists. The Conventions and the contracts already cite Part II with `§`. I left the needs line of 2.11 (PerfectoidQuotients §0.8, this package's unit) as it was, as both reviews advise.

## Small corrections and format notes applied

- **2a/C01** (Summary, fourth headline): "at p = 2 this is the statement Local" → "at p = 2 this gives the statement Local". At p = 2 the headline fixes |w(π)| = 2^(−1/e_2) and r = e_2. It also asks strictness for every m ≥ 2 and padding for every band with 2a_b ≤ b_b. A layer structure at 2 asks only m = 2 and 2a_b < b_b. So the headline implies Local and is stronger, which agrees with 4.10(b) ("At p = 2 it gives (a)").
- **2a/N01** (Conventions, numbering): "3.6(d′), 3.6(e′), 4.10(b) and the API bullets lie outside it" → "1.3(a), 1.3(c), 3.6(d′), 3.6(e′), 4.10(b) and …". Filed §3 has one statement (1.3(b)), and 1.3(a) and 1.3(c) are added clauses. No README on main or at an open head cites "PressureLawsAndTaggedPacketsPartIII §3(" (searched with `roadmaps grep`).
- **2b/C01** (2.5 uses Meets of 1.2(a)): applied in the first way the review offers. 2.5 *Needs:* "§2.4; …" → "§§1.2 and 2.4; …". Layer 2 Dependencies: "2.5 needs 1.2, 2.4 and … ; its route is the one that needs 1.2, for the predicate Meets". Verified: the library's W/Transport.lean takes `Meets w.N v F U g` to `Meets w'.N v F U (fun r => g r - e*r)` (OAI26lib W/Transport.lean, extraction lines 72–73). That is the shear of rule (iv), and the route of (i) goes through the same predicate (line 30). PressureLawsAndTaggedPackets does not define Meets. There is no cycle: 1.2 needs 1.1 and suppliers only. Pattern: no other section of Layers 2–4 uses Meets, Slabs, Stable, windows or tents.

## Questions for the author (both passes)

These are not findings. They are answered here so the next round need not ask them again.

- **`K ≃ₐ[ℚ] K` with `[Field K]` alone.** Both reviewers found only `DivisionRing.toRatAlgebra` (which asks `[CharZero K]`) and asked how the file elaborates. At the pin, `AlgEquiv R A B` asks only `[Add A] [Mul A] [SMul R A]` (Mathlib/Algebra/Algebra/Equiv.lean, `structure AlgEquiv`), not `Algebra ℚ K`. I elaborated a scratch copy with `set_option pp.explicit true in #check @IsFrobeniusAt`. The `SMul ℚ K` it uses is the field's own ℚ-scalar action (`DivisionRing`'s `qsmul`, `q • x = (q : K)·x`). A scratch `inferInstance : Algebra ℚ K` under `[Field K]` alone fails, as the reviewers expected.
  - Every ring automorphism preserves `(q : K)` (the image of num/den), so `K ≃ₐ[ℚ] K` is the ring-automorphism group in every characteristic.
  - For a field of characteristic 0 this action is the one `DivisionRing.toRatAlgebra` gives.
  - So the README's "for every field K" is what the Lean says, and nothing changes.
- **P1.35 without a declaration.** PerfectoidSpaces' `Suggested.lean` states only some of its P1 sections, and P1.35 follows that practice (2a records the same).

## Checks

`Suggested.lean` (unchanged), elaborated with `lake env lean` from the content checkout:

```
Suggested.lean:230:8: warning: declaration uses `sorry`
```

Only `prismAPI` uses `sorry`. There are no errors and no other warnings.

Dependency check:

```
depcheck: 103 roadmaps, 456 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); PressureLawsAndTaggedPacketsPartII (#8410 at fa88cf9)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

PressureLawsAndTaggedPacketsPartII is now read, and its seven ids resolve.

## Citations changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes, open head fa88cf9 | yes | sites, Step, core, shift, site_F, Mix; configurations, validity, holding, the operations, plus_z/minus_z; the cost class with C_fin((p, v)) |
| 1.3 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11 | yes, open head fa88cf9 | yes | means; engines and chip agreement; modular prices of a scene; 3.11(c): for every scene with modular prices and every number field, costs with chip agreement at every ring map K → ℂ_p, the hypotheses 1.3(c) uses |
| 2.5 | §1.2 (own) | yes | yes | Meets of 1.2(a) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, fourth headline at p = 2 | K = ℚ; K = ℚ(i) | ℚ: e_2 = 1, π = 2, \|2\| = 1/2 = ρ_2, r = 1, the structure of Local with that (π, r). ℚ(i): π = 1 + i, \|π\|² = 1/2, r = 2, 2 = −i(1 + i)² ∈ L_2. Strictness at m = 3 (x ∈ L_n, x³ ∈ L_(3n+1) ⇒ x ∈ L_(n+1)) is asked by the headline and not by Local. Bands with 2a_b = b_b are padded by the headline only | the headline implies Local and is strictly stronger | "is" → "gives" |
| Conventions, labels outside the family's numbering | filed §3 against 1.3 | filed §3 has one statement (chip agreement ⇒ arena) = 1.3(b); 1.3(a) (arena of a pool) and 1.3(c) (modular prices) are not in it; the filed §§6, 10 have no (d′), (e′), (b) either | the list is complete with 1.3(a), 1.3(c) | added |
| 2.5 needs 1.2 | rule (iv) with Shift(w, w′, e); rule (i) | library: Meets(N_w, v, F, U, g) ⇒ Meets(N_w′, v, F, U, g − e·r), which with g = h + d·r gives target h + (d − e)·r, the slope d − e of rule (iv); 1.2 needs §1.1 and suppliers, 2.5 nothing of Layer 3 or 4 | need is real; no cycle | §1.2 added |
| 1.2, 1.3 Part II citations | ids against the open head | 1.1, 1.2, 1.3, 1.4, 1.5, 1.13, 3.11 are headings there; 3.11(c) reads "for every scene S with modular prices (1.13) and every number field K there are costs C over (S, K) such that C and every ring map v : K → ℂ_p, p prime, satisfy chip agreement", which is the hypothesis and conclusion 1.3(c) uses | resolve | signed |

## For the maintainer

- No name that other roadmaps cite has changed. No section id or Lean name was added, removed or renamed.
- PressureLawsAndTaggedPacketsPartII is now a real supplier edge for the section check. If that pull request renumbers 1.1–1.5, 1.13 or 3.11 before it merges, this roadmap's 1.2 and 1.3 must follow.
- 2.5 now depends on 1.2 inside this roadmap. A scheduler that ran Layer 2 before Layer 1 will now see 2.5 after 1.2. Neither 2.4 nor 2.11 changes.
- Ownership against open pull requests: no new statement was added, so there was nothing new to check. The closest roadmaps listed in the overlaps file are unchanged.

## Beyond the filed text

- 2.5's need of §1.2 (the filed §5 Needs lists "§4; Part I §§1, 4"; the route goes through Meets, which this roadmap defines in 1.2(a)).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §2 (arenas), Needs "Part II §§1 (Step), 2 (configurations), 3 (costs)" | 1.2 *Needs:* | same: the filed Part II §§1–3 are Part II 1.1–1.3 by that roadmap's own numbering table; now written with the section sign |
| §3 (arenas from chip agreement), Needs "Part II §§4 (means), 5 (engines, chip agreement)" | 1.3 *Needs:* | same: Part II §§1.4 and 1.5 by that roadmap's numbering table, now signed; §§1.13 and 3.11 serve the added clause 1.3(c) |
| §5 (the world rules), Needs | 2.5 *Needs:* | reworded: §1.2 of this roadmap added for the predicate Meets of the route (2b/C01); the statement is unchanged |
