# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~12

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~11
(at 910e8bc). The review has:
- one finding, F01 (P2), which its adversarial table calls R01;
- two small corrections, C01 and C02;
- one format note, N01.

I checked each one against the cached sources, the pinned Mathlib and WrappedFukayaCategoriesDictionary
on main. All four hold, and all four are applied.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`:
  - §5.2: the front formula for `rot`;
  - §5.3: the opening paragraph, the chord-degree sentence, and one new Check;
  - §5.4: the opening sentence;
  - §7.1: one clause (C01);
  - §9.1: one locator (C02);
  - §2.4 *Needs* and the Mathlib contract: one name (N01).
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`:
  - the §5.2 statement;
  - the §5.3 statement and hypotheses, and a new test `nongeneric_front`;
  - the §5.4 hypotheses;
  - the §2.4 prerequisite `mathlib:AddCircle.fourierCoeff`.
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml`: the KLMM26 locator (C02).

No section was added, removed or renumbered, and no supplier addition was made. No source was fetched.
The plan still has 10 layers and 39 targets; it now has 155 tests (one added) and 5 gaps, each
recorded as a section of this roadmap. The design stage has no `Suggested.lean`, so no Lean was
elaborated and no `#check` comparison of binders was possible.

## F01 (P2) — applied

Old → new:
- §5.3 now opens "Let `Λ` be front-generic", which is the filed "with generic front". It says why
  the cusp rule then has meaning: each cusp point lies over a semicubical cusp, and its two strands
  are distinct, one above the other.
- Chord degrees now require `Λ` also chord-generic, with no chord ending at a cusp point.
- §5.4 fixes such a `Λ`.
- A new Check states the reviewer's instance as a negative control.

Verification:
- EN18 Remark 3.4, printed pp. 11–12 (EN18 lines 460–475), defines the potential on
  `Λ − (F⁻¹(cusps) ∪ {base points})`. Its rule is stated at "a cusp of `F(Λ)`".
- EN18 §2.1, printed p. 6 (EN18 lines 231–248), describes fronts as immersed away from semicubical
  cusps.
- The filed text has "with generic front".

I recomputed the instance:
- The Lagrangian projection is `(x₀ + t³, y₀ − t)`.
- Then `dz = y dx = 3t²(y₀ − t) dt`, so `z = z₀ + y₀t³ − ¾t⁴`.
- With `s = x − x₀ = t³`, this is `z = z₀ + y₀ s − ¾|s|^{4/3}`. That graph is `C¹`, with slope
  `y₀ − s^{1/3}`, but not `C²`, so the point is no cusp.
- The strands `U₋` and `U₀` end there from opposite sides of `x₀`.
- The rule at the true cusps `x = ±1` gives `µ(U₋) = µ(U₊) = µ(L) + 1` and leaves `µ(U₀)` free.
- For the potentials `(1, 1, 1, 0)` and `(1, 7, 1, 0)`, the chord degree is
  `1 − 0 + 1 − 1 = 1` and `7 − 0 + 1 − 1 = 7` respectively.

So the fourth Check of §5.3 failed without the hypothesis, as the review says.

Why front-generic is enough:
- Let `p` be a zero of `dx|_Λ` of order `k`, so `x − x₀ ∼ a t^k`.
- The parametrization is regular, so `y′(p) = y₁ ≠ 0`.
- Then `z − z₀ − y₀(x − x₀) ∼ (k/(k+1)) a y₁ t^{k+1}`, which is `∼ s^{(k+1)/k}`.
- For `k = 2` this is a semicubical cusp. For `k = 3` it is the reviewer's `C¹` graph. For `k = 4`
  it is a higher cusp. An arc on which `x` is constant collapses to a point of the front.
- So a front-generic `Λ` has only `k = 2` zeros, and those are the semicubical cusps.
- `x|_K` is not constant on a component `K`, so its maximum and its minimum are two distinct cusp
  points. Hence `K` minus its cusp points has at least two arcs, and the two strands at a cusp
  point are different.

The reviewer's repair is the one applied, plus one addition the degree needs: the chord-degree
sentence now says that `x(a)` is a nondegenerate critical point (§5.1). That makes `I(a)` defined.

Why "no chord ending at a cusp point" is a real hypothesis and not vacuous:
- Take the standard unknot's right cusp `(1, 0, 0)` and a strand `z = 5` of slope `0` passing over
  `x = 1`.
- The front has no crossing there, so it is still front-generic.
- In the Lagrangian projection, the horizontal line `y = 0` meets the vertical tangent at `(1, 0)`
  transversally, so the link is chord-generic.
- The chord from `(1, 0, 0)` to `(1, 0, 5)` has its lower end at a cusp point, where `m` is not
  defined.

Pattern. I searched the README and `plan.json` for front-based rules stated without a front-generic
`Λ`.

Changed:
- §5.2: "in the front, `rot(K) = ½(D − U)`" now says "for front-generic `Λ`". `D` and `U` count
  semicubical cusps, and the next sentence, on `tb`, already had the hypothesis.
- §5.4, which grades by the §5.3 potential: it now fixes a chord-generic, front-generic `Λ` with no
  chord at a cusp point.
- `plan.json`: the §5.3 hypotheses ("`Λ` chord-generic or front-generic" → "`Λ` front-generic",
  and for chord degrees also chord-generic with no chord at a cusp point), and the §5.2 and §5.4
  entries.

Unchanged, because each already concerns a front-generic `Λ` or does not use the cusp rule:
- §5.1: the definitions, and its chord criterion, which is stated for every `Λ` with its own
  hypotheses;
- §5.5, which inherits §5.4;
- the Layer 5 Examples (standard unknot, stabilized unknot, two-component link; all front-generic
  and chord-generic);
- the other Checks of §5.3, all on the standard unknot or a transverse crossing.

## Small corrections and format note

- **C01 (applied).** §7.1 now says that WrappedFukayaCategoriesDictionary §1.1 uses the name as
  GPS20 does: a Liouville manifold in its sense is a Liouville manifold of finite type here, and its
  Checks that `T*ℝ` and the symplectization are not Liouville manifolds say that they are not of
  finite type.
  - Checked against WrappedFukayaCategoriesDictionary §1.1 on main: the definition is "the
    completion of a compact Liouville domain", and the Checks say "`T*ℝ` is not a Liouville
    manifold" and the symplectization "is not a Liouville manifold".
- **C02 (applied).** §9.1 now cites "KLMM26 Definitions 3.6 and 3.8", and the KLMM26 locator in
  `sources.toml` is "Definitions 3.6 and 3.8 and §6.1 (Remark 6.1)".
  - KLMM26 line 1364 (Definition 3.6) is about irreducible monopoles.
  - KLMM26 line 1444 (Definition 3.8) is about the reducible locus.
- **N01 (applied).** `fourierCoeff` is now `AddCircle.fourierCoeff` in the §2.4 *Needs* line, in
  the Mathlib contract and in the plan prerequisite.
  - At the pin, `Mathlib/Analysis/Fourier/AddCircle.lean` line 302 declares `def fourierCoeff`
    inside `namespace AddCircle`, which opens at line 118 and closes at line 665.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.3 front-generic ⇒ semicubical cusp points | zero of `dx|_Λ` of order `k = 2, 3, 4` | front `∼ s^{3/2}`, `|s|^{4/3}`, `s^{5/4}` | only `k = 2` is admitted, and it has an upper and a lower strand | stated in §5.3 |
| §5.3 two distinct strands at a cusp point | standard unknot; one hypothetical cusp point | unknot: 2 cusp points, 2 arcs (upper, lower), different at each cusp; one cusp point impossible since `max x ≠ min x` on `K` | holds | stated |
| §5.3 constant difference (fourth Check) | unknot, `µ = (1, 0)`, `µ′ = (5, 4)` | difference `4` on both strands and at both cusps; chord degree `1` for both | holds for front-generic `Λ` | none |
| §5.3 cusp rule, reviewer's `Λ` | projection `(x₀ + t³, y₀ − t)` at `x₀ = ±1/2` | strands `U₋, U₀, U₊, L`; `(1,1,1,0)` and `(1,7,1,0)`; degree `1` or `7` | not front-generic, so excluded | new Check |
| §5.3 no chord at a cusp point | right cusp `(1, 0, 0)` and strand `z = 5` of slope `0` | front-generic, chord-generic; chord lower end at a cusp point, `m` undefined there | hypothesis needed | stated |
| §5.3 `I(a)` | chord-generic and no chord at a cusp | transverse double point ⇔ nondegenerate critical point (§5.1), so `x(a)` is a local max or min | `I(a)` defined | stated |
| §5.3 existence (second Check) | unknot; stabilized unknot | `U − D = 0`, so `ℤ`-valued; zigzag `rot = ±1`, `U − D = ∓2`, so only `ℤ/2` | unchanged | none |
| §5.2 `rot` in the front | unknot; reviewer's `Λ` | `½(1 − 1) = 0`; degenerate points are no cusps of the front, `D = U = 1`, `rot = 0` | true where `D`, `U` count semicubical cusps | hypothesis named |
| §5.4 hypotheses | standard unknot with one base point | front-generic (cusps `x = ±1`), chord-generic (one transverse double point), chord at `x = 0`, not a cusp point; `|a| = 1`, `∂a = 1 + t^{−1}` | the unknot Check still applies | none |
| §7.1 comparison (C01) | `T*ℝ`; symplectization `ℝ × Y` | here: complete `Z`, not finite type; WrappedFukayaCategoriesDictionary §1.1: "not a Liouville manifold", and in its sense that means finite type | the two agree once translated | clause added |
| §9.1 locator (C02) | KLMM26 Definition 3.6; Definition 3.8 | irreducible submanifolds; reducible locus | both cases now cited | locator |

## Checks

Dependency check, on the final README:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 080bed6da888 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`plan.json` parses as JSON (10 layers, 39 targets, 155 tests, 5 gaps). `sources.toml` parses as
TOML.

Supplier citations of the changed sections. All are on main; their *Needs* lines are unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | DGAInfinity §1.1 | `TauCetiRoadmap/DGAInfinity/README.md`, "1.1 DG algebras" | yes | DG algebras for the regraded algebra; unchanged need |
| 5.4 | SymplecticFieldTheory §0.3 | `TauCetiRoadmap/SymplecticFieldTheory/README.md`, "0.3 The free supercommutative algebra" | yes | unchanged need |
| 5.4 | SymplecticFieldTheory §0.5 | same file, "0.5 Odd derivations of the orbit algebra" | yes | unchanged need |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/README.md`, "1.1 Liouville manifolds and their skeleta" | yes | defines a Liouville manifold as the completion of a compact Liouville domain, with the `T*ℝ` and symplectization Checks the new clause reads |

§§5.2 and 5.3 cite no other roadmap.

## For the maintainer

- No section id changed, and no name that other roadmaps cite changed.
- The Chekanov–Eliashberg algebra of §5.4 is now defined for links that are both chord-generic and
  front-generic, with no chord at a cusp point. A consumer that applies it to a link that is only
  chord-generic should first pass to a generic Legendrian isotopic link. Generic links satisfy all
  three conditions.
- Ownership against open pull requests was not checked again: no new object was introduced.
- No text from the review or the sources asked for any action outside the job.

## Beyond the filed text

- §5.3: a negative-control Check, a chord-generic unknot whose front is not generic.
- §5.3: the explicit hypothesis that no chord ends at a cusp point, for chord degrees.
- §7.1: a clause comparing the name with WrappedFukayaCategoriesDictionary §1.1.

## Filed text

| filed section | README | status |
|---|---|---|
| Maslov potential | §5.3 (strands in §5.1) | corrected: F01 of the round-10 review, as before: a function on `Λ` minus its cusp points rather than on the front minus its cusps. This round restores the filed hypothesis "with generic front" (`Λ` front-generic), which the design had lost. The cusp rule, the `ℤ`/`ℤ/2r` values, the crossing degree, right cusps of degree `1`, and filed Checks 1–3 are unchanged. |
| Legendrian contact differential graded algebra | §5.4 | reworded. The filed text has "chord-generic … with … a Maslov potential, … graded by the potential". The filed Maslov potential needs a generic front, so §5.4 now states that hypothesis, together with no chord ending at a cusp point, which grading every chord by the potential requires. |
| Liouville manifold | §7.1 | same. Only the clause comparing the name with WrappedFukayaCategoriesDictionary §1.1 was added. |
