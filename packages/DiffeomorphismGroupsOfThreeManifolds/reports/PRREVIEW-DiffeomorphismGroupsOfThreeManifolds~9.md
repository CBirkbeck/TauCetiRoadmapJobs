# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at c50fdd2)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 41 lines changed since `cacb4b5`; the small correction and the five format notes of the previous review are all repaired, and the repaired passages were checked against Hanner's theorem as Milnor cites it, the supplier sections they now name, and FourManifolds' contract on main. There is one new small correction (Hanner's theorem is now stated for separable spaces, and the Fréchet-manifold applications do not say why their spaces are separable), not blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Hanner's theorem now needs separability, and the infinite-dimensional applications do not say where it comes from

§1.1 now states Hanner's theorem for separable metrizable spaces (line 152), which is what the 1951 paper proves. The theorem is then applied to `Diff(M)` and `Diff(M, ∂M)` for compact `M` with boundary (§1.1, "Compact manifolds with boundary"), to `Met_κ(M)` (§2.3, the Deduce paragraph) and to `Met_CC(M)` (§7.2), and the word "separable" occurs nowhere else in the README: the "Mapping spaces" bullet says only that `C^∞(M, ℝᴺ)` is a metrizable locally convex space. An implementer reaches a hypothesis with no stated source.

All these spaces are separable, so nothing stated is false: for compact `M` the space `C^∞(M, ℝᴺ)` with the weak Whitney topology is a separable Fréchet space (it embeds, through a finite atlas, in a countable product of separable Banach spaces `C^k`), the same holds for the space of smooth symmetric two-tensors, and subspaces of separable metrizable spaces are separable. The smallest change is one clause in the "Mapping spaces" bullet: that for compact `M` the space is separable, hence so is every subspace of it used below.

## Previous findings

The previous report (at `cacb4b5`) had no finding (no R-numbered remark). Its small correction and format notes:

- C01 there — repaired: the scope clause says §1.1 proves the finite-dimensional case "for this roadmap's own uses" and that FourManifolds assigns the topological-manifold form to GeometricTopology, "not to this roadmap".
- N01 there — repaired: the *Needs:* line of §7.1 reads "SingularRicciFlows §§1.4, 2.2, 4.1, 4.3, 6.2, 7.3".
- N02 there — repaired: the Layer 5 Dependencies and the RiemannianGeometry supplier contract list MinimalSurfaces MS5 and MS7, for §5.2.
- N03 there — repaired: "Theorem 3.3, where every space is separable metrizable", and the reference entry carries "(Theorem 3.3)"; the repair introduced C01 here.
- N04 there — repaired: the slices of §8.1 are `S² × {x}`, matching the bicollar `S² × [−1, 1]`.
- N05 there — repaired: no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 Hanner's theorem (changed: separable) | `ℝⁿ`; `O(2)`; uncountable discrete space; `Diff(M)`, `M` compact with boundary | Second countable ⇒ separable metrizable: covered. `O(2)`: compact, two components, covered. Uncountable discrete: not separable, now outside the statement (still an ANR, no false claim). `Diff(M)`: separable, not stated | true; applications leave separability implicit | C01 |
| §1.1 locator "Hanner 1951, Theorem 3.3" | Milnor 1959 (cached text) | `milnor1959` line 46: separable manifolds are ANRs by Hanner's Theorem 3.3; line 40: ANRs there are separable metric | supports the statement | none |
| Scope clause on the finite-dimensional case (changed) | FourManifolds on main, supplier contracts | "What GeometricTopology must provide (gap:top-manifold-cw-type)": second-countable Hausdorff manifolds are separable metric ANRs, by Hanner; names GeometricTopology | one owner named for FourManifolds' use; §1.1 keeps its own use | none |
| §7.1 *Needs:* (changed) | SingularRicciFlows §§4.1, 7.3 at its open head | §4.1 "Maximum principle, scalar curvature and extinction": PSC preserved, extinct from `3/(2a)`; §7.3 item 7: extinction over compact sets of metrics | resolved | none |
| §5.2 suppliers (Dependencies and contract changed) | RiemannianGeometry/MinimalSurfaces on main | MS5: "compactness under bounded area and curvature"; MS7: curvature estimate for stable surfaces | resolved as described | none |
| §8.1 slices (changed) | bicollar `S² × [−1, 1]`; `S² × S¹` | Slice `S² × {x}`, `x ∈ [−1, 1]` or `S¹`; the subgroup maps slices by `O(3)` with `x ↦ y` in `O(2)`: `O(2) × O(3) × ΩSO(3)` unchanged | consistent | none |

The rows of the previous review, of `cacb4b5`, stand for every statement the change does not touch; the diff changes no Lean statement.

- Source locators checked against the text in this round: 1 (Hanner's Theorem 3.3, through Milnor 1959's citation of it; Hanner's own text is not readable).
- Cross-roadmap citations resolved: SingularRicciFlows §§4.1, 7.3 at its open head; RiemannianGeometry/MinimalSurfaces MS5, MS7 and FourManifolds' contract on GeometricTopology, on main.
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else. The diff rewraps one docstring paragraph and changes no statement, so the elaborated types and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No change outside the roadmap folder against the base.
- Title and description agree with the head: a new roadmap; MinimalSurfaces is part of RiemannianGeometry on main, so the change adds no supplier that is still open.

Overlap check: read SingularRicciFlows, GeometricTopologyPartII, GeometricTopology, CerfTheory, and FourManifolds for Hanner's theorem; singular Ricci flows and their long-time theorems are SingularRicciFlows' and are cited by section; the CW type of topological manifolds is assigned by FourManifolds to GeometricTopology and the scope clause now says so, §1.1 keeping only this roadmap's own use; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the reworded Hanner bullet and the scope clause, against Milnor 1959's citation of Hanner's theorem), none shared; largest share Bamler–Kleiner 2019, as in the earlier reviews; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- Hanner 1951 itself: recorded as uncertified; the theorem number and the separability convention were checked through Milnor 1959 only.
- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): no legal copy read, as in the previous review; the change to §8.1 is notation only.
- Dugundji 1951, Hirsch, Palais 1966, Freedman–Hass–Scott 1983, Soma 2006, Weil 1964, Raghunathan, Grove–Karcher 1973, Ivanov 1979 and 1984: not readable from a legal place or not read, as in the previous review; untouched by the change.

## Source issues

- none

## For the human reviewers

- none
