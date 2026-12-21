# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~5

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~4
(at 8dabd73). The review has two findings, F01 and F02, both P2. Its tables call them R01 and R02. It
lists no small corrections and no format notes. I checked both on the mathematics and against the
cited sources, and both hold. Both are applied.

Three files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (two `cited_for` strings only)

No section was added, removed or renumbered. The plan still has 39 targets and now has three more
tests. Nothing was fetched. The design stage has no `Suggested.lean`, so no Lean was elaborated and no
`#check` comparison of binders was possible.

## F01 (P2) — applied

§5.3, fourth Check. Old: "Two potentials of a connected knot differ by a constant". New: stated for
Maslov potentials, with the cusp argument, and for base-pointed potentials only with the same base
points and equal jumps. A new negative-control Check gives the review's unknot: jumps `−2, 2`,
degree `3`.

Evidence.
- The definition (§5.3, first paragraph) allows any locally constant `m` on `Λ ∖ (cusps ∪ B)` that
  satisfies the cusp rule. Nothing ties the jumps at the base points to the potential.
- Take the standard unknot with potential `1` on the upper strand and `0` on the lower one. Put base
  points `t₁` and `t₂` on the upper strand, one on each side of the chord's upper endpoint `a⁺`
  (at `x = 0`). Add `2` on the short arc from `t₁` to `t₂`. That arc contains no cusp, so the cusp
  rule still holds.
- The jumps `m(t⁻) − m(t⁺)` go from `(0, 0)` to `(1 − 3, 3 − 1) = (−2, 2)`. Both are even, as §5.4
  requires, and they sum to `0 = −2 rot`.
- The degree `|a| = m(a⁺) − m(a⁻) + I(a) − 1` goes from `1 − 0 + 1 − 1 = 1` to `3 − 0 + 1 − 1 = 3`.
  So the old Check is false for base-pointed potentials.
- It is true in the two qualified forms:
  - For Maslov potentials, the difference `µ − µ′` is constant on each strand. At a cusp,
    `µ(up) − µ(low) = 1 = µ′(up) − µ′(low)`, so the difference agrees across the cusp. The strands
    of a knot are linked in a cycle by cusps.
  - For base-pointed potentials with equal jumps, the jump of `m − m′` at each `t` is
    `j_t − j_t = 0`, and at each cusp it is `1 − 1 = 0`. So `m − m′` is locally constant on all of
    `Λ`.
- EN18 Remark 3.4 (EN18 lines 460–475) defines the potential on the complement of the cusps and base
  points. It states no independence for arbitrary jumps.

The filed Check ("Two Maslov potentials of a connected Legendrian knot differ by a constant") is about
Maslov potentials without base points. It is true and is kept in substance. The final
Check (descent mod `2r`, jumps `−1, 1`) and the definition with arbitrary jumps are unchanged, as the
review asked.

Pattern search:
- No other passage claims that degrees are independent of the potential. I searched for "potential",
  "differ by a constant", "independent" and "do not depend".
- §5.4 already assumes even jumps and makes the grading depend on the chosen potential.
- The §5.5 Check uses only that the jumps on one component sum to `−2 rot`, which still holds.
- The Layer 5 Examples line ("mixed chord degrees depend on the relative shift") is consistent.
- Plan: §5.3 gains the tests `constant_difference` and `jump_dependence`.

## F02 (P2) — applied

§10.3. Old: "`u^µ_λ` … equal to `1` on `B(3R)`". New: also circle-invariant, e.g. `ρ(‖x‖²)` (LM18
§3.5), with a sentence deriving the equivariance of the field and its flow that §10.1 needs. The
`Pin(2)` and `S¹ × ℤ/p` versions take cutoffs invariant under those groups (Man16 §3.2). A new
Check shows a non-invariant cutoff breaking equivariance.

Evidence.
- §10.1 defines `I_G` only for a `G`-equivariant flow, and Mathlib `Flow` carries no group action.
- The review's instance is on `V = ℂ` with weight one, `l = id`, `c = 0`, and a cutoff with
  `u(a) = 1/2` and `u(ia) = 1/4` outside `B(3R)`. Then `F(ia) = −ia/4` but `iF(a) = −ia/2`. The
  derivatives at `t = 0` of `φ_t(ia)` and `iφ_t(a)` differ, so the flow is not equivariant.
- The sources state the invariance:
  - LM18 §3.5 (printed p. 35; LM18 lines 1450–1457) takes "a smooth, S¹-invariant" cutoff.
  - Man16 §3.2 (Man16 lines 690–693) takes a smooth `G`-equivariant real function `u`, with
    `G = Pin(2)`.
  - Man03 §6 (Man03 lines 793–811) states the requirement only implicitly, when it asserts that the
    flow is invariant.
- Why the new field is equivariant. The circle acts on `W` by the constant `e^{iθ}` on spinors. This
  commutes with `∇_{B₀}` and is pointwise unitary, so it preserves every Sobolev norm, and
  `ρ(‖x‖²)` is invariant. `l` and `c` are equivariant (LM18 §3.3). `p^µ_λ` is the orthogonal
  projection onto a sum of eigenspaces of `l`, and those eigenspaces are invariant, so `p^µ_λ`
  commutes with the circle.
- If `F(gx) = gF(x)` with `g` linear, then `t ↦ gφ_t(x)` solves the same equation as `φ_t(gx)`
  from the same start, so the two are equal.
- The index does not change. The field is unchanged on `B(3R)`, and `S^µ_λ ⊂ B(R)`.

Pattern search:
- The cutoff appears only in §10.3. Its two further uses, the `Pin(2)` and `S¹ × ℤ/p` versions, are
  repaired.
- The sign Check (`l = −1` on `ℝ`) and the fixed-point Check are unaffected: the circle acts
  trivially on `ℝ`, and §10.1's fixed-point Check assumes a `G`-invariant pair.
- Plan: the 10.3 statement now names the invariant cutoff, and the test `invariant_cutoff` is added.
- `sources.toml`: the `cited_for` of LM18 and Man16 now name the cutoff. No new key and no new
  locator scheme.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.3 Maslov potentials differ by a constant | unknot, `µ = (1, 0)` and `µ′ = (5, 4)` on (upper, lower) | difference `4` on both strands; chord degree `1−0+1−1 = 1` and `5−4+1−1 = 1` | holds | stated with its cusp argument |
| §5.3 equal jumps | unknot, two base points, `m₁` with jumps `(−2, 2)` and `m₂ = m₁ + 5` | jumps `(−2, 2)` for both; degree `3−0+1−1 = 3` and `8−5+1−1 = 3` | holds | qualification added |
| §5.3 unequal jumps | review's unknot, `+2` on the arc containing `a⁺` | jumps `(0, 0)` against `(−2, 2)`; degree `1` against `3`; jump sum `0 = −2·rot` | old Check false | negative-control Check |
| §5.3 mixed chords | two components shifted by `s₁` and `s₂`, chord from component 2 to component 1 | degree shifts by `s₁ − s₂`; e.g. `s₁ = 2`, `s₂ = 0` gives `+2` | holds | unchanged |
| §5.3 descent Check | jumps `−1, 1`, `r = 0` | sum `0`, individual jumps `≠ 0` | consistent with the new Check (jumps `−2, 2` do not descend for `r = 0` either) | unchanged |
| §10.3 radial cutoff | `V = ℂ`, `u = ρ(|x|²)`, `l = id` | `u(ia) = ρ(|a|²) = u(a)`; `F(ia) = −u(a) ia = iF(a)` | equivariant | stated |
| §10.3 non-invariant cutoff | `u(a) = 1/2`, `u(ia) = 1/4` | `F(ia) = −ia/4`, `iF(a) = −ia/2` | not equivariant | Check added |
| §10.3 cutoff support | `ρ` supported in `[0, 16R²]`, finite-dimensional `V^µ_λ` | support of `u` lies in the closed ball of radius `4R`, so it is compact; `u = 1` on `B(3R)` since `‖x‖² < 9R²` | compactly supported, equal to `1` where required | stated |
| §10.3 `Pin(2)` invariance | `j` acting by `−1` on forms and by quaternion multiplication on spinors | `‖−a‖ = ‖a‖`; `|φj| = |φ|` pointwise, and `j` is parallel | `ρ(‖x‖²)` is `Pin(2)`-invariant | `Pin(2)`-invariant cutoff required |
| §10.3 sign Check after the repair | `V = ℝ`, `l = −1`, `c = 0` | field `u·x`, equal to `x` on `B(3R)`; index `S¹`, desuspended `S⁰` | unchanged | none |

## Checks

Dependency check (`gate --candidate … --only SymplecticContactAndFloerTopologyDictionary`):

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 256 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name SymplecticContactAndFloerTopologyDictionary`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No `*Needs:*` line changed. §5.3 still needs §§5.1–5.2, and §10.3 still needs §§8.1, 8.3–8.4,
10.1–10.2 and SpinGeometry §6.3. The changed sections cite no new roadmap. Ownership: no construction
was added. The invariant cutoff is part of §10.3's own construction.

## For the maintainer

- No name another roadmap cites changed, and no section id changed.
- EN18 has two signs for the base-point variable. §3.1 (EN18 line 342) gives `|t| = −2 rot(Λ)`, and
  Remark 3.4 (EN18 line 472) gives `2 rot(Λᵢ)`. The README follows §3.1 together with its own
  convention `|t| = m(t⁻) − m(t⁺)`. This round changed nothing there.

## Beyond the filed text

- §5.3: the equal-jump qualification for base-pointed potentials, and the negative-control Check
  (jumps `−2, 2`, degree `3`).
- §10.3: the invariance of the cutoff (the circle, `Pin(2)`, `S¹ × ℤ/p`), the equivariance argument,
  and the negative-control Check on `V = ℂ`.

## Doubts about the filed text

None.

## Filed text

| filed section | README | status |
|---|---|---|
| Maslov potential, Check 3 | §5.3, fourth Check | same. The filed statement concerns Maslov potentials and is kept. The roadmap's own extension to base-pointed potentials is qualified (F01), and a negative control is added |
| Seiberg–Witten Floer homotopy type | §10.3 | same. The filed "S¹-equivariant Conley index of the projected flow" is now well defined, because the cutoff is invariant (F02). The `Pin(2)` and `S¹ × ℤ/p` versions take cutoffs invariant under those groups |
