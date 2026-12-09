# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at cacb4b5)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 98 lines changed since `1557e7a`; the new route in §7.2 for the CW type of `Met_CC(M)` on quotients of the cylinder is correct as recomputed, and the supplier contracts, the references, §8.2 and the docstring of the sphere–disc equivalence now agree with the layers. There are one small correction (the ownership sentence for the CW type of finite-dimensional manifolds names an owner that its consumer on main cannot cite) and five format notes carried over unchanged, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — "Scope and ownership" now says the CW type of finite-dimensional manifolds is "owned here", but the roadmap that asks for it is earlier in the merge order and cannot consume it from here

The new clause (line 1181) reads "the statement FourManifolds asks of GeometricTopology for topological manifolds, owned here". FourManifolds is on main and states this as a contract on GeometricTopology ("What GeometricTopology must provide (gap:top-manifold-cw-type)", in its supplier contracts); it precedes this roadmap, so it cannot cite §1.1 here, and its contract still names GeometricTopology. A reader of both texts finds two owners named for one statement, although only §1.1 states it today (GeometricTopology on main has no ANR statement).

The smallest change is to the clause: say that §1.1 proves the finite-dimensional case for this roadmap's use (compact Lie groups, the representation spaces of §7.2), and that FourManifolds assigns the topological-manifold form to GeometricTopology, to be cited here from there once GeometricTopology states it. Nothing in §1.1 changes.

## N01 — The *Needs:* line of §7.1 omits two sections its deformation theorem uses

The proof of Theorem 8.1 takes the uniform extinction time and the preservation of positive scalar curvature (BK2019 lines 4155–4157): SingularRicciFlows §7.3 item 7 and §4.1. Line 964 lists §§1.4, 2.2, 4.3 and 6.2 only. Unchanged.

## N02 — §5.2 cites RiemannianGeometry/MinimalSurfaces MS5 and MS7, which the Layer 5 Dependencies and the supplier contracts do not list

Line 833 is their only occurrence. Unchanged.

## N03 — Hanner's theorem in §1.1 has no theorem number

Line 153 gives the journal and year only. Unchanged.

## N04 — In §8.1 the bicollar is `S² × [−1, 1]` and its slices are written `{x} × S²`

Line 1084 and the first Deduce bullet; `S² × {x}` matches the bicollar. Unchanged.

## N05 — One line of the module docstring of `Suggested.lean` is 114 characters long

Line 54, beginning "SingularRicciFlows roadmap, which need Ricci flow spacetimes"; rewrap it under 100. Unchanged.

## Previous findings

The previous report (at `1557e7a`) had no finding (no R-numbered remark). Its small corrections and format notes:

- C01 there — repaired: §7.2 (lines 994–1008) proves `Met_CC(M)` is a metric ANR: `Met_1(M)` by §2.3 on sphere quotients; on cylinder quotients a local section into `Diff(M) × R`, then Hanner.
- C02 there — repaired: the RicciFlow contract is gone, the Poincare3D contract is §3.2 only, and the reference entries list the locators the layers cite; Kleiner–Lott 2017 and Bamler–Kleiner 2022 are marked as background.
- C03 there — repaired: "Lemma 2.7; SingularRicciFlows §7.3" and "Lemma 2.9; SingularRicciFlows §7.1" (lines 1123–1124).
- C04 there — partly repaired: the scope now names an owner, but one its consumer cannot cite (C01 here).
- C05 there — repaired: the docstring says the splitting is the route "which this statement does not record", and the module docstring lists the splitting map `(A, f) ↦ A ∘ ι(f)` as not statable for want of `ι`.
- N01–N05 there — not repaired: N01–N05 here, unchanged text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.2 `Met_CC(M)` is a metric ANR (new) | sphere quotient; `S² × S¹`; `RP³ # RP³` | Radius one in Conventions 5, so `Met_CC = Met_1` on sphere quotients; `Isom(S² × ℝ) = O(3) × Isom(ℝ)`, dimension 4, simply transitive on adapted frames (`1 + 3 = 4`) | true | none |
| §7.2 the representation spaces `R` | `π₁ = ℤ`; `π₁ = ℤ/2 ∗ ℤ/2` | `ℤ`: generator `(A, t + c)`, `c ≠ 0`, open in `Isom`; involutions of `O(3)` have traces `3, 1, −1, −3`, so `−I` is isolated and `R ≅ {(c₁, c₂)}` | true | none |
| §7.2 the local section | `ψ_g = D_{g₀}⁻¹ F_{ρ_g}⁻¹ D_g` | `ψ_g^* m_{ρ_g} = D_g^* g_cyl = g`; `g = (ψ_g⁻¹) · m_{ρ_g}` with `φ · g = (φ⁻¹)^* g`; not one orbit: circle length `c` is an isometry invariant | true | none |
| §7.2 locator "proof of Lemma 9.2" | BK2019 | line 4646: `M` is `S² × S¹` or `RP³ # RP³`; line 4703: CW type by citation only; lines 50–52: locally isometric, not homothetic | supports the text | none |
| §8.2 route, Lemmas 2.7 and 2.9 | SingularRicciFlows §§7.1, 7.3 at its open head | §7.1 "Almost flat metrics" states the step of Lemma 2.9; §7.3 excludes the torus-fibred alternative for non-Haken Nil (Lemma 2.7) | resolved | none |
| §1.3 `isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff` (docstring changed) | `n = 0` in Lean (`S¹`); pin search for `ι` | `Diff(S¹) ≃ O(2)`, `Diff(D¹, ∂) ≃ ∗`: both sides true; no map from `DiscDiff` to `Diff` of the sphere in the pinned Tau Ceti | statement unchanged; docstring now matches it | none |
| §1.1 finite-dimensional case (scope clause changed) | FourManifolds' contract; GeometricTopology on main | FourManifolds is before this roadmap in the merge order; GeometricTopology has no ANR or Hanner statement | one statement, two owners named | C01 |

The rows of the previous review, of `1557e7a`, stand for every statement the change does not touch.

- Source locators checked against the text in this round: 4 (BK2019 Theorem 1.2 and the definition of `Met_CC`, Definition 7.1, Lemma 9.2 with its proof, the proof of Theorem 1.2).
- Library checked at the pin: the import `TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic` exists; `TauCeti.DiscDiff` is in `TauCeti/Geometry/Diffeomorphism/Disc.lean`, with no extension map to the sphere.
- Cross-roadmap citations resolved: GeometricTopologyPartII §1.1 and §1.3 item 1 (Ehresmann–Thurston: representations near `ρ₀` are holonomies of nearby structures) at its open head; SingularRicciFlows §§7.1, 7.3 at its open head; FourManifolds' contract on GeometricTopology, and GeometricTopology, on main.
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else. The diff changes one import and two docstrings and no statement, so the elaborated types and the one-tactic probe of the previous review stand.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No change outside the roadmap folder against the base.
- Title and description agree with the head: a new roadmap; GeometricTopologyPartII, now also used by §7.2, was already a named supplier.

Overlap check: read SingularRicciFlows, GeometricTopologyPartII, GeometricTopology, CerfTheory, and FourManifolds for Hanner's theorem; singular Ricci flows, their families and the long-time theorems, with Lemmas 2.7 and 2.9 of Bamler–Kleiner 2023, are SingularRicciFlows' and are cited by section; the Ehresmann–Thurston principle is GeometricTopologyPartII's and is cited; the CW type of finite-dimensional manifolds is stated only here while FourManifolds assigns it to GeometricTopology (C01); nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the new paragraph of §7.2 and the reworded clauses of §8.2 against Bamler–Kleiner 2019, Lemma 9.2 and the proof of Theorem 1.2), none shared: the source settles the step by a citation and the route is the roadmap's own; largest share Bamler–Kleiner 2019, as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): no legal copy read, as in the previous review.
- Hong–Kalliongis–McCullough–Rubinstein §2.1, which Bamler–Kleiner cite for the CW type of `Met_CC(M)`: not re-read in this round; the README's route does not rest on it.
- Dugundji 1951, Hanner 1951, Hirsch, Palais 1966, Freedman–Hass–Scott 1983, Soma 2006, Weil 1964, Raghunathan, Grove–Karcher 1973, Ivanov 1979 and 1984: not readable from a legal place or not read, as in the previous review; untouched by the change.

## Source issues

- none

## For the human reviewers

- none
