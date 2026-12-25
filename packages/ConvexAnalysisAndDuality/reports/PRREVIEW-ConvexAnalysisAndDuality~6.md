# Review of ConvexAnalysisAndDuality (pull request #7833 at 595a181)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `8ad636a`. Accepted with no finding. The one addition, 3.9 (the tilt lemma) with its theorem `le_of_forall_sum_sub_le`, is true as stated: I rederived every step of its proof route, recomputed its four Checks, compared the elaborated Lean type with the prose, and found the section correctly placed and numbered and stated nowhere else. The previous review's remark on the description is repaired. There are one small correction, in untouched text, and three format notes, none blocking; one licence question is left to the human reviewers.

## C01 — Untouched text: README, route of 5.2 (line 963). Its normal-cone step relies on "Danskin 3.4 for `max gᵢ`", but 3.4 needs differentiable functions and the `gᵢ` of 5.2 are only convex

An implementer following the route is stuck at a kink of a constraint. Target 3.4 (line 489) assumes each `φ (·) t` convex and differentiable; for `g₁ = |·|`, `g₂ = -x` on `ℝ` it says nothing at `0`, where the route needs `∂(max gᵢ)(0) = [-1, 1]`. What the route uses is the max rule for finitely many finite convex functions, `∂(max gᵢ)(x) = convexHull (⋃ over active i of ∂gᵢ x)`, which follows from 3.1, 3.2 and 2.1, and the sublevel-set formula for the normal cone of `{h ≤ 0}` at a point with `h = 0` under Slater's condition. Naming both in the route and on its *Needs:* line would close it. The pull request did not write this passage; it is for a separate pull request.

## N01 — Downstream consumers (lines 1124–1142) does not name ArithmeticTensorProductFormulaPartIII, the roadmap that uses 3.9 in its 13.2

A supplier addition may add that entry, for example "ArithmeticTensorProductFormulaPartIII uses the tilt lemma 3.9 in its 13.2."

## N02 — The new theorem stands after `end TauCetiRoadmap.ConvexAnalysisAndDuality`, under the comment "Suppliers named in the README" and its `#check` lines

There it reads as a supplier pin, not a Layer 3 target. The end of the namespace body (before line 673) is also a permitted place for an addition, and needs no qualified name.

## N03 — A negative control would show why homogeneity is assumed

`f ≡ 1` on `ℤ` is subadditive and meets the premise with `m = 1`, `x₁ = 1`, `b = 0` (each difference is `1 - 1 = 0`), yet `f x₁ = 1 > 0`. The case `n = 0` of the hypothesis already excludes it. I checked this instance in Lean at the pin.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.9 tilt lemma, ℤ Check | `|·|`, `x = (1, 1)`; `x = (1, -1)` | `2(|z|-|z-1|)`: `2` for `z ≥ 1`, `-2` for `z ≤ 0`; `f 2 = 2`. Second: `0` for `z ≠ 0`, `-2` at `0`; `f 0 = 0` | true, with equality | none |
| 3.9, `m = 0` | empty family | premise `0 ≤ b`; `f 0 = f (0 • 0) = 0 · f 0 = 0` | true | none |
| 3.9, homogeneity needed | `f ≡ 1` on `ℤ`, `m = 1`, `b = 0` | premise `0 ≤ 0`; conclusion `1 ≤ 0` false (Lean example elaborates) | hypothesis needed | N03 |
| 3.9 sharpness Check | `‖·‖` on `ℝ²`, `e₁, e₂` | gradient inequality gives `‖z‖-‖z-e‖ ≤ ⟪e,z⟫/‖z‖`; sum `≤ (z₁+z₂)/‖z‖ ≤ √2`; `z = 0`: `-2`; `f(e₁+e₂) = √2` | true | none |
| 3.9 tilt equals `dirDeriv` (3.1) | sublinear `f`, `t = 1/n` | `n(f(y+z/n) - f y) = f(z+n•y) - n f y`; quotient monotone in `t`, so limit = infimum = `dirDeriv f y z` | true | none |
| 3.9 route, tilt properties | general `φ`; `|·|` on `ℤ`, `y = 1` | decreasing: `φ(z+(n+1)y) ≤ φ(z+ny)+φ y`; bound: `nφy ≤ φ(z+ny)+φ(-z)`; `φ_y y = φ y`; `φ_y(z+y) = φ_y z + φ y`; example `f₁ z = z` | true | none |
| 3.9 route, premise through a tilt and conclusion | general `φ`; `z = u` | at `z+n•y` the `nφy` cancel; `g u - g(u-xᵢ) = g xᵢ`; `g u = ∑ g xᵢ ≤ b`; `g u = f u` kept by additivity along `u` | true | none |
| 3.9 third Check | `‖·‖`, `u = (1,1)` | `g z = ⟪z,u⟫/‖u‖ = (z₁+z₂)/√2`, linear so later tilts fix it; `g e₁ = 0.707107 > √2-1 = 0.414214`; `g e₁+g e₂ = √2` | true | none |
| 3.9 Lean against README | elaborated type | `AddCommGroup G`, `hadd`, `hsmul (n : ℕ)`, `x : Fin m → G`, `b : ℝ`, premise over all `z`; conclusion `f (∑ i, x i) ≤ b` | agrees; no binder lost | none |
| 5.2 route (untouched) | `g₁ = |·|`, `g₂ = -x` at `0` | 3.4 does not apply (not differentiable); max rule gives `conv([-1,1] ∪ {-1}) = [-1,1]` | gap stands | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | ConvexAnalysisAndDuality §3.1 (own) | yes, line 414 | yes: `dirDeriv` as infimum of quotients, used only to identify the tilt | no other roadmap cited |

- Source locators: 3.9 carries none; its statement follows from the route written in the section, which I checked line by line. It is the only seeded target in changed text; the others lie in untouched text and were not re-read.
- Library and roadmap search by object (tilt of a subadditive function; the slope inequality `∑ (f z - f (z - xᵢ)) ≤ b`): no statement of 3.9 in the pinned Mathlib, the pinned Tau Ceti, the roadmaps on main or the open roadmap pull requests. The only other citations are the consumer's, ArithmeticTensorProductFormulaPartIII lines 828, 833, 852, 1061 and 1114, all of §3.9 as it stands.
- Placement: 3.9 follows 3.8, the last unit of Layer 3, before its Examples; 49 insertions, no deletion, no list line added, no record line, no hidden text, no fingerprint of an existing unit changed. `metadata.toml` is untouched and has `core = true`.
- Dependency check: `depcheck: 128 roadmaps, 600 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 49 `sorry` warnings and no other diagnostic. One-tactic probe: not applicable to the new theorem, whose proof needs the iterated tilt.
- Earlier remarks (the review at da1e5c2; the folder is unchanged since): its C01 (the description did not name the section or the theorem) is repaired, the description now reading "`le_of_forall_sum_sub_le` for ConvexAnalysisAndDuality §3.9"; its C02 stands as C01 here, in untouched text; its N01–N03 stand as N01–N03.
- Downstream use: ArithmeticTensorProductFormulaPartIII 13.2(i), 5 clauses: abelian group → the group of placements; subadditive and ℕ-homogeneous → that roadmap's anchor; finite family → 3.9 indexed by `Fin m`; bound `b` → the consumer's; premise for every `z` → the consumer's computation. 3.9 covers the use.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main); nothing shared with 3.9: the subadditive Clarke derivative `f°(x; ·)` of VariationalAnalysisAndMetricRegularity (its README line 414) is another object, and the other two only cite this roadmap's §4.4 and 5.2.

Source independence: changed passages only. The 8 changed passages (statement, tilt bullet, route, four Checks, Lean docstring) are identical to those the previous review compared with 1 source, the Lean file `Tilt.lean` of openai/math, finding none shared; I did not re-read that file this round. The changed passages carry no locator; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's headlines are Rockafellar's monotonicity theorems, Fenchel–Rockafellar duality, Karush–Kuhn–Tucker and Choquet–Meyer (README sources: Rockafellar–Wets 1998, Bauschke–Combettes, Borwein–Lewis), used by OptimalTransport and OperatorAlgebraDynamics. The added 3.9 is the slope lemma that ArithmeticTensorProductFormulaPartIII 13.2 uses. Rests on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.9, which is `Sublinear.slope` of openai/math (`lean/OAI/NumberTheory/HeckeWeil/T/Parity/Tilt.lean`, 25d68c0); I found no refereed statement of it. Field: convex analysis, mathematics. CBirkbeck is no author of openai/math.

## Not verifiable

- A refereed statement of the tilt lemma: neither this README nor the consumer cites one. Decision 1 covers it as carried by openai/math.
- The origin file of 3.9 in openai/math was not re-read this round; the comparison with it is the previous review's, on text that has not changed.

Automatic checks set aside as false positives: none.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Licence.** The statement of 3.9 and of `le_of_forall_sum_sub_le` follows `Sublinear.slope` in openai/math, `lean/OAI/NumberTheory/HeckeWeil/T/Parity/Tilt.lean`, as the previous review read it (names differ; index set `Fin m` against a `Finset`). That file carries no licence header.
