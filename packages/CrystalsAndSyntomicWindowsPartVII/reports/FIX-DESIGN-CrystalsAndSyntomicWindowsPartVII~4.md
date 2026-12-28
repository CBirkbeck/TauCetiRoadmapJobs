# FIX-DESIGN-CrystalsAndSyntomicWindowsPartVII~4

This round repairs the design of CrystalsAndSyntomicWindowsPartVII after the review
REV-DESIGN-CrystalsAndSyntomicWindowsPartVII~3. That review has two findings, both P2. Its tables also
call them R01 and R02. It lists no small corrections and no format notes. I checked both findings on
the mathematics and against the source, and both hold. The files edited are
`packages/CrystalsAndSyntomicWindowsPartVII/design/README.md` and `design/plan.json`. `sources.toml` is
unchanged. No section id, layer, proposed name or plan target name changed.

## F01 (P2) — applied

2.2(a) (extension): "if `f : X → Y` is injective, `g : Y → Z` additive" → "if `f : X → Y` is injective
and additive, `g : Y → Z` additive". Its route now says that `f(F)` is complete by (map) and names the
lifted sequence `b_n + y_n`. A new Check records the review's shell-bijection counterexample. Plan 2.2.a
gains the hypotheses and the test `extension_needs_additive`.

Evidence. The counterexample is right. Every nonzero series in `tⁿℝ[[t]]` has some order `m ≥ n`, so
`F(n)` is `{0}` together with the shells of orders `m ≥ n`. The same holds for `G(n)` in `ℝ[t]`. Each
shell has the cardinality of the continuum (`ℝ^× × ℝ^ℕ` and `ℝ^× × ℝ[t]`), so a bijection that matches
shells gives `f(F(n)) = G(n)`. The partial sums `y_n = Σ_(r<n) tʳ` have differences `tⁿ ∈ G(n)`. A limit
in `ℝ[t]` would have every coefficient equal to `1`.

The source takes `f : X →+ Y` and `g : Y →+ Z` (OAI26lib, SelmerFiltrations/Complete.lean, `extension`,
OAI26lib line 144 of that file's extraction). Its proof begins with `e.map f inj` (line 149).

With additivity, the proof goes through:
- Separatedness: `g(y) ∈ ⋂H(n) = 0`, so `y ∈ f(F(n))` for every `n`. By injectivity this is a single
  `f(x)` with `x ∈ ⋂F(n) = 0`.
- Completeness: the limit of `b_n + y_n` in `f(F)` works, by the route as now written.

## F02 (P2) — applied

Plan 2.8.a: "d a multiple of log_p q" → "d >= 1 a multiple of log_p q". Same repair in two more places:
- the README Summary, which had the same omission;
- plan 2.8.b, whose statement had no hypotheses on `G` or `d` and now carries the README's standing
  ones.

A README Check and the plan test `zero_iterate_fails` record `d = 0` as a negative control.

Evidence. For `d = 0`, `φ⁰ = id`, so `x − G(φ⁰)(x) = 0` on `level_1` of `𝔾_a`. That level is `u·k̄[[u]]`
and contains `u`. The README's 2.8 already had `d ≥ 1`. CrystalsAndSyntomicWindows §1.1(f)(ii) states
the Lang property for `d ≥ 1`.

## Checks

Dependency check (`gate --candidate`), after the last edit:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 172 roadmaps, 1049 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The counts differ from the review's (179 roadmaps, 1068 edges). They
also moved during this round: the first run gave 178/1058, and the last run gave 172/1049, with the
content checkout at e90604222 both times. Each count matched a run of the same command on this round's
starting README made at the same time (178/1058, then 172/1049). So the change comes from the
environment the check reads, not from the edits.

Section check (`gate --sections`), after the last edit:

```text
sections: 0 finding(s) against e90604222bc3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`lanes.design.validate_plan`): `[]`. The plan has 3 layers, 40 targets, 34 tests (two
added) and 1 gap entry. The gap entry `gap:congruence-filtration-smooth-group` is unchanged.

A design has no `Suggested.lean`, so there was no `#check @` pass and no elaboration.

## Pattern searches

- **A map assumed injective but not additive (F01).** I read every "injective" in the README.
  - 2.2(a) (map) already says "injective additive".
  - 2.3(c) applies (map) to `along_P`, a transport of group points, hence additive.
  - The only user of (extension) is 3.7(c), with `f = ins̄` and `g = pt`. Both are Part VI's group
    homomorphisms, and `ins̄` is injective. The source's `Steady.complete` passes the additive `P.ins n`
    and `insBar_injective` (OAI26lib, OverconvergentLifts/Exact.lean, OAI26lib lines 41–43 of that
    file's extraction).
  - So the consumer meets the new hypothesis, and nothing else changes.
  - 3.7(d) (Extension) is another lemma. Its `f` is an endomorphism and its `g` is stated additive.
- **An iterate `d` without positivity (F02).** README 2.3(e), 3.5(a) and the Summary's disk clause say
  `d ≥ 1`, and 3.7(d) says `d > 0`. Plan 2.3.e says `d >= 1`. The Summary's level clause, plan 2.8.a and
  plan 2.8.b lacked it and are repaired. In 2.8(b), `𝔽_(p^0)` makes no sense, and `𝔽_(p^d)[[u]]` is an
  `O`-algebra only when `e ∣ d`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2(a) (extension), `f` not additive | review's shell bijection, `X = ℝ[[t]]`, `Y = ℝ[t]`, `Z = 0` | `f(F(n)) = G(n)`, `g(G(n)) = 0 = H(n)`; `y_n = 1 + t + … + t^(n−1)`, `y_(n+1) − y_n = tⁿ`; a limit needs coefficient `1` in every degree | hypotheses met, conclusion false | `f` additive; Check added |
| 2.2(a) (extension), `f` additive | `X = Z = ℤ_3`, `Y = ℤ_3²`, `f(x) = (x, 0)`, `g(x, y) = y`, `F = H = 3ⁿℤ_3`, `G = 3ⁿℤ_3²` | `G(n) ∩ ker g = 3ⁿℤ_3 × 0 = f(F(n))`; `g(G(n)) = 3ⁿℤ_3`; `(Σ_(r<n)3ʳ, Σ_(r<n)3ʳ) → (−1/2, −1/2)` | `G` complete, as claimed | — |
| 2.2(a) (extension), degenerate | `X = 0`, `f = 0`, `g` injective | `G(n) ∩ ker g = 0`, so `g` maps `G(n)` isomorphically onto `H(n)`; completeness comes from `H` | holds | — |
| 2.2(a) (extension), the route | general case | `b_(n+1) + y_(n+1) − b_n − y_n ∈ G(n)` (`G` decreasing) and `g` of it is `a − a = 0`, so it lies in `f(F(n))`; for the limit `c`, `c − y_n ∈ f(F(n)) + b_n ⊆ G(n)` | additivity used in `g(b + y) = g(b) + g(y)` and in (map) | route made explicit |
| 2.8(a), `d = 0` | `𝔾_a/𝔽_p[[u]]`, `j = 1` | `x − φ⁰x = 0`; `level_1 = u·k̄[[u]] ∋ u` | fails | `d ≥ 1` in plan and Summary; Check added |
| 2.8(a), `d = 1` | `𝔾_a`, `j = 1`, `p = 2`, graded piece `k̄` | `z − φ(z) = c` with `z = y²` gives `y² − y = c`; for `c = 1` a root `α ∈ 𝔽_4`, `α² + α + 1 = 0`, `z = α² = α + 1`, and `z − φ(z) = α² − α = 1` (char 2) | onto | — |
| 2.8(b), standing hypotheses | `q = 4` (`e = 2`), `d = 1` | `𝔽_2[[u]]` is not an `𝔽_4[[u]]`-algebra, so `G(𝔽_2[[u]])` is undefined for `G` over `𝔽_4[[u]]` | `e ∣ d` needed | plan 2.8.b carries it |
| 3.7(c), consumer of (extension) | `f = ins̄`, `g = pt` | `ins̄` additive and injective (Part VI; source `insBar_injective`); kernel `net = ins̄(strip)` and image `disk` by 3.7(b) | meets the new hypothesis | — |

## Ownership

I added no statement and moved no ownership. The extension lemma stays with 2.2(a). The pinned
`TauCeti.IsCompleteFiltration` API (LinearAlgebra/Submodule/CompleteFiltration.lean) has `comp_add_right`
and `surjOn`. It has no extension lemma for short exact sequences of filtrations. Neither the README's
dictionary nor this round changes that.

## Notes for the maintainer

- The README now uses additivity of `f` in (extension), as the source does. The package's Lean
  statement, if it states 2.2(a), should take `f : X →+ Y`.
- No name or id that another roadmap cites changed.
- The review's question to the author (the eventual id of TransferToTheTorus §1.1) is unchanged. On
  board main that roadmap has only a filed text and a triage, so the expected id `§1.1` stays.

## Beyond the filed text

- The Check in 2.2(a) that (extension) needs `f` additive, and the plan test `extension_needs_additive`.
- The Check in 2.8 that `d ≥ 1` is needed, and the plan test `zero_iterate_fails`. 2.8 is itself beyond
  the filed text.
- The written-out route of 2.2(a) (extension). It follows the source's proof.

## Doubts about the filed text

None beyond F01. The filed (extension) clause lacks additivity of `f`, and that is false (F01). The
filed (map) clause says "an injective f". It reads as the additive `f` of (onto), and the design has
stated it additive since its first round.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2(a) Complete filtrations, clause (extension) | 2.2(a) (extension) | corrected: F01. Filed: "If f : X → Y is injective, g : Y → Z, …". Now: "if `f : X → Y` is injective and additive, `g : Y → Z` additive, …". The rest of the clause is as filed. |
