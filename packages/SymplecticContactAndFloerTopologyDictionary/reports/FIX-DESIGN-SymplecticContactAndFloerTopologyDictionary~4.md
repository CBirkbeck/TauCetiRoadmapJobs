# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~4

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~3
(at 42dff5b). The review has five findings (F01–F05, all P2) and one small correction (C01). I checked
each one on the mathematics, and all six hold. All six are applied.

Two files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`

`sources.toml` is unchanged. No section was added, removed or renumbered, and the plan still has 39
targets. Nothing was fetched. The design stage has no `Suggested.lean`, so no Lean was elaborated and
no `#check` comparison was possible.

## F01 (P2) — applied

§6.2, local model. Old: "On `µ^{−1}(0)` the primitive `λ₀` … is the pullback by `π` of
`½|w| d(arg w)`". New: the formula holds on `µ^{−1}(0) ∖ {0}`, for the form on `ℂ ∖ {0}`. The form is
bounded but not continuous at `0`, which is shown by its value `±½` on `∂_v` at `(±t, 0)`.

In the exactness Check, the old reason "Stokes applies since … continuous at `0`" is replaced by Stokes
outside a disc `|w| < δ`, followed by `δ → 0`.

Evidence. In coordinates, `½|w| d(arg w) = (u dv − v du)/(2|w|)`. At `(t, 0)` its value on `∂_v` is
`t/(2|t|)`. That is `+½` for `t > 0` and `−½` for `t < 0`, so no value at `0` makes the form
continuous.

The identity itself still holds. `C` avoids `0`, and Stokes on `{|w| ≥ δ}` gives
`∮_C β = ½∫_{|w|>δ} wind_C |w|^{−1} dA + wind_C(0) πδ`. The part of the right side on the disc is
`½ wind_C(0) ∫_{|w|<δ} |w|^{−1} dA = wind_C(0) πδ`. Both terms tend to `0`, and in fact they are equal
for every small `δ`.

Pattern search:
- "continuous at": only this occurrence.
- Other uses of Stokes (§7.2 polygons, §8.4 on closed `Y`) involve smooth forms and are unaffected.
- The Clifford period Check `πε = ½∫_{|w|<ε}|w|^{−1} dA` is a correct evaluation and is kept.
- The `A_S` Check now says `a > 0` and "on `µ^{−1}(0) ∖ {0}`".
- Plan: the `modelAnnulus` and `balance_exactness` statements are restated to match.

## F02 (P2) — applied

§6.2, Check on `µ_D(L)`. Old: "so it is an embedded Lagrangian surface, closed in `W`". New: "an
embedded Lagrangian surface. It is closed in `W` if `L` is". The Check now gives a short proof and adds
the review's counterexample as a negative control. The surface definition (line 861) is kept general.

Evidence, counterexample. In the model, take a bounded open `U ⊃ A_C ∪ A_{δ±}` and `Φ` the inclusion.
Let `L = A_{ℓ₊} ∖ {p}`, with `p` a point of `A_{ℓ₊}` outside the closure of `U`. Then:
- `Φ^{−1}(L) = U ∩ A_{ℓ₊}` and `Φ^{−1}(D) = A_{δ₊}`, so the data are valid;
- the result is `A_{ℓ₋} ∖ {p}`;
- `p` lies in its closure but not in it.

Evidence, proof when `L` is closed. Closedness is local, and the two open sets `W ∖ Φ(A_C)` and `Φ(U)`
cover `W`.
- On `W ∖ Φ(A_C)`, the surgery agrees with `L`.
- On `Φ(U)`, it is the image of `(U ∩ A_{ℓ₊} ∖ A_{ℓ₊((−T,T))}) ∪ A_{ℓ₋([−T,T])}`. The first piece is
  closed in `U ∩ A_{ℓ₊} = Φ^{−1}(L)`, because `ℓ₊((−T, T))` is open in the embedded image of `ℓ₊`.
  The second piece is compact and lies in `A_C ⊂ U`.

Plan: the test `closed_if_L_closed` is added (non-example). Pattern search: "closed in `W`" occurs only
here. The filling clause (agreement on the cylindrical end) is unchanged.

## F03 (P2) — applied

§1.4. Added `*Needs:* §1.2; HeegaardFloer §4.6f.` after its Checks. The plan's target 1.4 already
listed exactly these prerequisites (`target:1.2`, `roadmap:HeegaardFloer §4.6f`), so the plan is
unchanged.

Evidence:
- The definition uses symplectic embeddings and relative embeddings from §1.2.
- The new Check uses the relative-capacity axioms and the `1`-normalization Check of §1.2, and the
  value `c_Z(B(1)) = π` from nonsqueezing (HeegaardFloer §4.6f).
- §1.2's Needs line (§1.1; HeegaardFloer §4.1; library) does not cite §1.4. §1.2 points to §1.4 only in
  prose, so no cycle arises.

Pattern search: a scan of every `###` section other than Examples and Dependencies finds §1.4 as the
only layer section without a `*Needs:*` line.

## F04 (P2) — applied

Changes:
- §6.2 prose. Old: "(HamiltonianReduction §R1a.1)". New: "(Hamiltonian paths with common compact
  support on a noncompact `W`, HamiltonianReduction §R1a.4; on a compact `W`, HamiltonianReduction
  §R1a.1)".
- §6.2 Needs and the Layer 6 Dependencies. `HamiltonianReduction §R1a.1` becomes
  `HamiltonianReduction §§R1a.1 and R1a.4`.
- The supplier contract and the Scope sentence now say which section covers compact manifolds and
  which covers noncompact ones.
- Plan: the 6.2 prerequisites gain `roadmap:HamiltonianReduction §R1a.4`, and the supplier `what` is
  restated.

Evidence, at main 784cd2c (`TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md`):
- §R1a.1 (line 477) says "Throughout, `M` is compact" (line 484).
- §R1a.4 (line 632) opens "For noncompact `M` consider smooth symplectic paths … identity outside one
  common compact set" and defines `Ham_c(M, ω)` by Hamiltonians with common compact support.

The `W` of §6.2 is arbitrary, and the model `W = ℂ²` is noncompact, so §R1a.4 is needed there. A
closed four-manifold containing the surface is also allowed, and there §R1a.4's "noncompact" fails
while §R1a.1 applies. That is why the compact case is kept, as the review allows ("Retain the compact
case from §R1a.1 where relevant").

Independence of the surgery data is still cited to CG24 §4.4 and PT20. The supplier supplies only the
notion of isotopy. Pattern search: §1.5 already cited §R1a.4, and no other section cites §R1a.1.

## F05 (P2) — applied

§6.2, first Check. Old: "the moment map `µ` of the circle action `(e^{iφ}x, e^{−iφ}y)`". New: the action
is `(e^{−iφ}x, e^{iφ}y)`. Its generator `X = (−ix, iy)` has `ι_X ω₀ = dµ`. A witness is added, together
with the remark that the opposite action has moment map `−µ`.

Evidence. Convention 2 is `ι_{X_H}ω = dH`, and the supplier's moment-map convention is
`d⟨μ, ξ⟩ = ι_{ξ_M} ω` (HamiltonianReduction Convention 1, line 75).
- For the old action, `X = (ix, −iy)` and `ω₀(X, v) = Im(−i x̄ v₁ + i ȳ v₂) = −Re(x̄v₁) + Re(ȳv₂) = −dµ(v)`.
- For the new action, `ω₀(X, v) = Re(x̄v₁) − Re(ȳv₂) = dµ(v)`.

The zero level, the orbits, and the fact that the action preserves `π` do not change, so the rest of the
Check (Lagrangian, `λ₀ = ½a² d(φ₁ + φ₂)`) and the Clifford orbit `φ ↦ (√ε e^{iφ}, √ε e^{i(θ−φ)})` stand.

Pattern search: "moment" occurs only here in the README. The plan test `model_lagrangian` is restated.

## C01 (correction) — applied

§10.1 now reads "`N/∅` is `N` with a disjoint fixed base point added". The definition says that for the
attracting linear flow (`N` a disc, `L = ∅`) the index is `S⁰`, not the contractible `N`.

The fixed-point Check needs the same convention. When `L ≠ ∅` but `L^G = ∅`, both sides are `N^G` with a
disjoint base point, and the Check now says so. Plan: the 10.1 statement and the `linear` test are
restated.

## Checks

Dependency check, run after the last edit:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 252 edges, 0 problem(s)
```

Sections check, run after the last edit:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The previous round reported 67
roadmaps and 245 edges.

Other checks:
- `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that is found
  nowhere.
- `plan.json` parses and has 39 targets.

## Adversarial pass

| § | Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|---|
| 6.2 | `½\|w\| d(arg w)` at `0` | `(t, 0)` and `(−t, 0)`, vector `∂_v` | `u/(2\|w\|)` = `+½` and `−½` | not continuous | qualified to `ℂ ∖ {0}` |
| 6.2 | Stokes by excision | `C` the circle `\|w\| = ε`, `δ = ε/2` | `∮_C = πε`; outside part `π(ε − δ) = πε/2`; circle term `πδ = πε/2`; total `πε`; `½∫_{\|w\|<ε} \|w\|^{−1} dA = πε` | identity holds | new justification |
| 6.2 | Stokes, mirror | `wind_C = −1` on `Ω₁ ∋ 0` | circle term `−πδ`; disc part `−πδ`; both tend to `0` | sign as in the Check | none |
| 6.2 | closedness inherited | `L = A_{ℓ₊}` in the model | result `A_{ℓ₋}`, a graph over `ℝ`, closed in `ℂ ∖ {0}` and bounded away from `0`, so closed | closed | stated |
| 6.2 | closedness not automatic | `L = A_{ℓ₊} ∖ {p}`, `p ∉ closure(U)` | data valid; result `A_{ℓ₋} ∖ {p}`; `p` is in its closure and not in it | not closed | hypothesis added; negative control |
| 6.2 | moment map, new action | `(1, 0)`, `v = (1, 0)`; `(0, 1)`, `v = (0, 1)` | `X = (−i, 0)`: `ω₀(X, v) = Im(i) = 1`, `dµ(v) = 1`; `X = (0, i)`: `ω₀ = Im(−i) = −1`, `dµ = −1` | agree | action reversed |
| 6.2 | moment map, old action | `(1, 0)`, `v = (1, 0)` | `X = (i, 0)`: `ω₀(X, v) = −1`, `dµ(v) = +1` | old sign wrong | recorded as `−µ` |
| 6.2 | supplier scope | `W = ℂ²`; `W` closed | §R1a.1 assumes `M` compact (fails for `ℂ²`); §R1a.4 assumes noncompact `M` (fails for a closed `W`) | both needed | §§R1a.1 and R1a.4 |
| 1.4 | Needs | §1.2 Needs `{§1.1, HeegaardFloer §4.1}`; §1.4 Needs `{§1.2, HeegaardFloer §4.6f}` | no edge §1.2 → §1.4; section gate reports 0 | acyclic | line added |
| 10.1 | `N/∅` | attracting flow on `ℝ`: `N = [−1, 1]`, `L = ∅`; empty `S`: `(∅, ∅)` | `[−1, 1]₊ ≃ S⁰ = {0}⁺`, Morse index `0`; `∅₊` = a point | agrees with the linear, Morse and empty Checks | convention stated |
| 10.1 | fixed points with `L^G = ∅` | `G = ℤ/2` acting by `x ↦ −x` on `ℝ`, flow `ẋ = x`, `N = [−1, 1]`, `L = {±1}` | `N/L ≃ S¹`; `(N/L)^G = {[0], [L]} = S⁰`; `N^G/L^G = {0}/∅ = S⁰`; index of the rest point `0` in the fixed flow `= S⁰` | agree, given the convention | sentence added |
| 10.1 | unbased quotient | same as the first 10.1 row | `[−1, 1]/∅ = [−1, 1]`, contractible and with no base point | contradicts `S⁰` | excluded by the convention |

## Supplier citations of changed sections

Paths are below `TauCetiRoadmap/` at main 784cd2c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HeegaardFloer §4.6f | main | yes, nonsqueezing, which gives `c_Z(B(1)) = π` | `HeegaardFloer/README.md:3292` |
| 6.2 | CotangentLagrangian §2.2 | main | yes, exact Lagrangians and primitives | unchanged |
| 6.2 | CotangentLagrangian §4.7 | main | yes, Weinstein neighbourhoods; the collar version is PT20 Lemma 4.11's argument | unchanged |
| 6.2 | HamiltonianReduction §R1a.1 | main | yes, for compact `W`: Hamiltonian paths and the kernel, "Throughout, `M` is compact" | `SymplecticGeometry/HamiltonianReduction/README.md:477, 484` |
| 6.2 | HamiltonianReduction §R1a.4 | main | yes, for noncompact `W`: common-compact-support symplectic paths and `Ham_c(M, ω)` | same file, line 632 |

## Notes for the maintainer

- No name that another roadmap cites changed, and no section id changed.
- Plan names:
  - added: `closed_if_L_closed`;
  - restated: `modelAnnulus`, `model_lagrangian`, `balance_exactness`, the `linear` test of 10.1, and
    the 10.1 statement.
- The §6.2 surgery model, its data and its definition of `µ_D(L)` are unchanged. These repairs touch
  only justifications, a sign and a hypothesis in its Checks.

## Beyond the filed text

- The reduced form `½|w| d(arg w)` is qualified to `ℂ ∖ {0}`, with the discontinuity witness, and the
  Stokes identity is justified by excising a disc (§6.2).
- Closedness of `µ_D(L)` is inherited from `L`, with a negative control (§6.2).
- The sign witness for the moment map of the model circle action (§6.2).
- The convention `N/∅ = N₊` for the equivariant Conley index (§10.1).

## Doubts about the filed text

None new.

## Filed text

| filed section | README | status |
|---|---|---|
| Cylindrical capacity | §1.4 | same; only a Needs line is added (F03), and the filed definition and Checks are unchanged |
| Lagrangian disk surgery | §6.2 | same as the previous round's reworded form. The filed "embedded exact Lagrangian" is kept. The roadmap's own Checks now say "closed in `W` if `L` is" (F02), which the filed text never claimed. The filed need "Hamiltonian isotopy" now cites HamiltonianReduction §§R1a.1 and R1a.4 (F04). F01 and F05 correct the roadmap's own Checks |
| Seiberg–Witten Floer homotopy type (Needs: Conley index) | §10.1 | not a filed entry; C01 states the pointed-quotient convention of the roadmap's own section |
