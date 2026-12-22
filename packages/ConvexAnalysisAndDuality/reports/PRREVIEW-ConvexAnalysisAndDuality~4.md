# Review of ConvexAnalysisAndDuality (pull request #7833 at da1e5c2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `8ad636a`. Accepted with no finding. The added 3.9 (the tilt lemma) is true exactly as stated: I proved its Lean statement against the pinned Mathlib (a port of the OpenAI library's proof), recomputed every step of its route and all four Checks, and found the section correctly placed and numbered and stated nowhere else. There are two small corrections (the description does not name the section and theorem added here; an older gap in the route of 5.2, in untouched text) and three format notes, none blocking; one licence question is left to the human reviewers.

## C01 — The description names this folder among the supplier additions, but not the section or the Lean theorem it adds here

The supplier sentence says only "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". A reader of ConvexAnalysisAndDuality does not learn that the new section is 3.9, at the end of Layer 3. Nor do they learn that this roadmap's `Suggested.lean` gains a theorem, `le_of_forall_sum_sub_le`, appended after the `#check` block. This text would be right: "ConvexAnalysisAndDuality §3.9 (a tilt lemma for subadditive homogeneous functions, at the end of Layer 3), with its theorem `le_of_forall_sum_sub_le` appended to that roadmap's `Suggested.lean`."

## C02 — Untouched text: README, route of 5.2 (line 963). Its normal-cone step relies on "Danskin 3.4 for `max gᵢ`", but 3.4 needs differentiable functions and the `gᵢ` of 5.2 are only convex

This was C01 of the review that accepted the roadmap, and it is unchanged. Target 3.4 assumes each `φ (·) t` is differentiable. For `g₁ = |·|` on `ℝ` it says nothing at `0`, where the route needs `∂(max gᵢ)`. No target supplies the replacement either. That would be the max rule for finitely many finite convex functions, `∂(max gᵢ)(x) = convexHull (⋃ over active i of ∂gᵢ x)`, which follows from 3.1, 3.2 and 2.1. It would also need the sublevel-set formula `N_{h ≤ 0}(x*) = {t • u | t ≥ 0, u ∈ ∂h x*}` for `h x* = 0` when some point has `h < 0`. Naming both in the route and on the *Needs:* line would close the gap. This is for a separate pull request.

## N01 — Downstream consumers (lines 1124–1142) does not name ArithmeticTensorProductFormulaPartIII, the one roadmap that uses 3.9 (in its 13.2)

A supplier addition may add that line, for example "ArithmeticTensorProductFormulaPartIII uses the tilt lemma 3.9 in its 13.2, for sublinear functions of wire placements."

## N02 — The new theorem sits after `end TauCetiRoadmap.ConvexAnalysisAndDuality` (line 673), under the heading "Suppliers named in the README" and its `#check` lines

A reader of the Lean file would take a Layer 3 target for a supplier pin. The end of the namespace body (before line 673) is also allowed for an addition. There it would read as a target and need no qualified name.

## N03 — A negative control would show why the homogeneity hypothesis is there

`f ≡ 1` on `ℤ` is subadditive and meets the premise with `b = 0` for `m = 1`. Yet `f x₁ = 1 > 0`, so the hypothesis cannot be dropped, already in its case `n = 0`. I checked this in Lean at the pin.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.9 tilt lemma, ℤ Check | `|·|`, `x = (1, 1)`; `x = (1, -1)` | sum `2` for `z ≥ 1`, `-2` for `z ≤ 0`, `f 2 = 2`; sum `0` off `z = 0`, `-2` at `0`, `f 0 = 0` | true, equality | none |
| 3.9, `m = 0` | empty family | premise `0 ≤ b`; `f 0 = f (0 • 0) = 0 · f 0 = 0` | true | none |
| 3.9, homogeneity needed | `f ≡ 1` on `ℤ`, `m = 1` | premise `1 - 1 = 0 ≤ 0`; conclusion `1 ≤ 0` false (Lean) | hypothesis needed | N03 |
| 3.9 sharpness Check | `‖·‖` on `ℝ²`, `e₁, e₂` | `‖z‖-‖z-e‖ ≤ ⟪e,z⟫/‖z‖`, sum `≤ √2` by Cauchy–Schwarz; `z = t(1,1)/√2`, `t → ∞` gives `√2`; `z = 0` gives `-2`; `f(e₁+e₂) = √2` | true; least `b` is `f u` | none |
| 3.9 tilt = `dirDeriv` (3.1) | `‖·‖`, `y = (1,1)`, `z = e₁`; `|·|`, `y = 0` | `n = 1`: `0.8219`; `n = 10`: `0.7239`; limit `1/√2 = 0.7071 = ⟪e₁, y/‖y‖⟫`; `f₀ = |·| = dirDeriv |·| 0` | true | none |
| 3.9 route, tilt properties | `|·|` on `ℤ` along `y = 1` | `f₁ z = z`: `≤ |z|`, `≥ -|-z|`, `f₁ 1 = 1`, `f₁(z+1) = f₁ z + 1`; `∑ (g z - g(z-1)) = 2 ≤ 2` | true | none |
| 3.9 route, "f's differences don't bound g's" | `‖·‖`, `u = (1,1)`, `z = u` | `g = (z₁+z₂)/√2`, later tilts fix it; `g e₁ = 0.707107 > f u - f(u-e₁) = 0.414214`; `g e₁ + g e₂ = √2` | true | none |
| 3.9 Lean vs README | `#check`, a full proof | binders `AddCommGroup G`, `hadd`, `hsmul (n : ℕ)`, `x : Fin m → G`, `b`; full proof (Mathlib only) elaborates, no warning | agrees, true | none |
| 5.2 route (untouched) | `g₁ = |·|`, `g₂ = -x` at `0` | 3.4 inapplicable (not differentiable); max rule gives `conv([-1,1] ∪ {-1}) = [-1,1] = ∂|·|(0)` | gap stands | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | ConvexAnalysisAndDuality §3.1 (own) | yes, line 414 | yes: `dirDeriv`, used only to identify the tilt | no other roadmap cited |

- Source locators: 3.9 carries none. Its origin, OAI26lib `HeckeWeil/T/Parity/Tilt.lean` (openai/math 25d68c0), was read in full from the cache: `Sublinear`, `tilt`, `lim`, `tilt_sublinear`, `tilt_add`, `tilt_twice`, `tilt_slope`, `slope`. The other seeded targets lie in untouched text and were not re-read.
- Duplication by object (tilt; ℕ-homogeneous subadditive `G → ℝ`; the slope inequality), checked in the pinned Mathlib, the pinned Tau Ceti and all roadmaps: no statement of 3.9. Mathlib `Subadditive` (`Analysis/Subadditive.lean`) is about sequences, and `SubadditiveHomClass` (`Algebra/Order/Hom/Basic.lean`) is a class. ArakelovDegreesOnArithmeticGaussianGeometries §5.1 (open) is a separation theorem over abelian groups, a different statement.
- Placement: 3.9 is the next free id (main's README never names 3.9). It stands after Layer 3's last unit, before its Examples. The diff has 49 insertions and 0 deletions, adds no list line, and changes no fingerprint. The consumer cites §3.9 at its README lines 833, 852 and 1118.
- Dependency check: `depcheck: 78 roadmaps, 278 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed. A gate run under this folder's name counts the three files of ArithmeticTensorProductFormulaPartIII as outside the folder; that folder is the roadmap this pull request adds.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 49 `sorry` warnings (48 old theorems and the new one) and nothing else. The elaborated type of `le_of_forall_sum_sub_le` matches the README and has lost no binder. The one-tactic probe does not apply: my proof of the statement takes about 70 lines.
- Earlier remarks: the review that accepted the roadmap had no findings. Its C01 stands as C02 here. Its N01 (the trailing `#check` block) and N02 (Layer 5's dependency lines) stand in untouched text and are not repeated. Open #5447 changes this roadmap and merges cleanly with this pull request.
- Downstream use: ArithmeticTensorProductFormulaPartIII 13.2(i), 5 clauses. Abelian group → the group of placements `I → E`. Subadditive and ℕ-homogeneous → that roadmap's anchor (its 13.2). Finite family → 3.9 after reindexing by `Fin m`. Bound → the consumer's. Premise for all `z` → the consumer's rotation identity. 3.9 covers the use.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods and NonlinearProgrammingOptimality (main); IntegerHullsAndChvatalGomoryCuts, VariationalInequalities, ParetoEfficiencyAndScalarization and HellyTypeTheoremsAndPiercing (open); and, by object, ArakelovDegreesOnArithmeticGaussianGeometries. Nothing shared with 3.9: the sublinear Clarke derivative of VariationalAnalysisAndMetricRegularity is another object.

Source independence: changed passages only. I compared 8 passages (the statement, the tilt bullet, the proof route, the four Checks and the Lean docstring) with 1 source, OAI26lib `Tilt.lean` (Lean code with three one-line docstrings): none shared. The route tilts along `u` and then each `xᵢ`, where the library inducts on the index set. The changed passages carry no locator. Contents were not compared, since no layer is added, removed or reordered.

Research link: the roadmap's headlines are Rockafellar's monotonicity theorems, Fenchel–Rockafellar duality, Karush–Kuhn–Tucker and Choquet–Meyer (Rockafellar–Wets 1998; Boyd–Vandenberghe 2004). OptimalTransport and OperatorAlgebraDynamics use them. The added 3.9 is the slope lemma of the OpenAI collection's Lean library (2026) that ArithmeticTensorProductFormulaPartIII 13.2 uses. Rests on the README and on `Tilt.lean` as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the added 3.9, which is `Sublinear.slope` of openai/math (`lean/OAI/NumberTheory/HeckeWeil/T/Parity/Tilt.lean`, 25d68c0); I found no refereed statement of it. Field: convex analysis, mathematics. CBirkbeck is no author of openai/math.

## Not verifiable

- A refereed statement of the tilt lemma: neither this README nor the consumer cites one, and I searched no further. Decision 1 covers it as carried by openai/math.

Automatic checks set aside as false positives: none.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Licence.** The statement and route of 3.9, and the statement of `le_of_forall_sum_sub_le`, follow `Sublinear.slope` and `tilt` in openai/math, `lean/OAI/NumberTheory/HeckeWeil/T/Parity/Tilt.lean` at 25d68c0. The names differ; the index set (`Fin m` against a `Finset`) is the only change in the statement. The file carries no licence header.
