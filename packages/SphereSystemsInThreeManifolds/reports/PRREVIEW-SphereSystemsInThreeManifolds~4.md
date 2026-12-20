# Review of SphereSystemsInThreeManifolds (pull request #7149 at 8d345f8)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired and the repairs are sound: 8.3 now gives the stabilizer of a simplex of `X_{n,s}` as `Γ_{n−k,s+2k}`, with the enveloping sphere and the iterated `μ` stated for `s = 0` too, and 7.3 proves surjectivity through marked roses and the spheres of a maximal tree. The small corrections and format notes of the previous review are repaired, except the `core = true` key, which is deferred. This round has no small correction and one format note, not blocking, one question for the author carried over, and one fact for the human reviewers about marked graphs in TrainTracks.

## N01 — CerfTheory §6.3 still opens "Let `M_k` be as in §6.2" although its needs line no longer lists §6.2

The needs line is now right (GeometricTopology §§1.4, 3.3, 8.1, 8.2 and the covering-space declarations). The opening sentence would agree with it as "Let `M_k = #ₖ(S¹ × S²)` (GeometricTopology §1.4)".

## Questions for the author

- 7.5 cites Baumslag–Taylor, Proposition 1, for "the outer automorphisms acting trivially on `H₁(F_n)` form a torsion-free group". My recollection is that their statement is about automorphisms acting trivially on `F/F′`, a subgroup of `Aut(F_n)`; the outer form needs one more step (if `φ` acts trivially on `H₁` and `φ^k` is inner, then `φ` is inner). Does Proposition 1 cover the outer form, or should the route name that step? The paper is behind a paywall and I could not read it. (Carried over; 7.5 did not change.)

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "For `Γ_{n,s}` acting on `X_{n,s}`, whose simplices carry no enveloping sphere, … its stabilizer is the image of `Γ_{n−k,s+2k}`, from `M_{n,s}` cut along those spheres"; the enveloping sphere is defined for `s = 0` with `t = max(s, 1)`.
- R02 — repaired: "the core spheres of 1.3 go to the rose with the standard marking, so by equivariance and the surjectivity of `ρ_n` (5.2) every marked rose is in the image", then one sphere for each edge of a maximal tree.
- C01 — repaired: 8.4's needs line reads "§§4.2, 5.5, 8.2, 8.3, 8.5"; 8.5 needs §§5.5, 8.2, 8.3 only, so no cycle.
- C02 — repaired: "so `Γ_∞` acts on `Z_∞`, transitively on its `k`-simplices, and on `U_∞`".
- C03 — repaired: CerfTheory §6.3's needs line no longer lists §6.2 and names `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap` and Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`, all found at the pins (N01 for the opening sentence).
- C04 — not repaired: deferred (D01).
- N01 — repaired: 8.2's needs line cites §5.5 in place of "Layer 5".
- N02 — repaired: the enveloping sphere "cuts off, from `M_{n,s}` cut along `S`, a punctured ball whose boundary spheres other than `S_e` are exactly `∂₀` and both sides of each member of `S`".
- N03 — repaired: the Check of 6.2 says "every sphere of `M_{1,1}` that bounds no ball".
- The question on Baumslag–Taylor: not answered; written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 8.3 stabilizers in `X_{n,s}` | `n = 2, s = 1, k = 1`, sphere dual to `x₂` | stabilizer in `Aut(F₂)`: `x₁ ↦ x₁^{±1}`, `x₂ ↦ x₁^a x₂ x₁^b`, that is `ℤ² ⋊ ℤ/2`; `Γ_{1,3} ≅ F₁² ⋊ Aut(F₁) = ℤ² ⋊ ℤ/2` | holds | none |
| 8.3 enveloping sphere, `s ≥ 1` | boundary count of far side | cut manifold `M_{n−k,s+2k}`; ball takes `∂₀` and `2k` sides, gives `S_e`: `s + 2k − (2k+1) + 1 = s`; iterated `μ` `2k` times: `s → s + 2k` | holds | none |
| 8.3 enveloping sphere, `s = 0` | boundary count; `k = 1` | ball `M_{0,2k+1}`; far side `2k − 2k + 1 = 1 = max(0,1)`; `μ` `2k − 1` times: `1 → 2k`; `k = 1`: `Γ_{n−1,1} → Γ_{n−1,2}` | holds; agrees with 8.6's `X_{n+1,0}`, groups `Γ_{n+1−k,2k}` | none |
| 7.3 surjectivity (sample) | rose; theta graph `n = 2`; nondegeneracy of tree spheres | all markings of a rose differ by `Out(F_n)`; theta: `T` one edge, punctures split 2 + 2, sphere separating; a component of `T − e` with `v` vertices carries `≥ v + 1 ≥ 2` half-edges, so no sphere bounds a ball or is parallel to a rose sphere | holds | none |
| 7.3 marking | collapse `π_T` | projection to `Γ` then collapse is the projection to `Γ/T`; `π_T` an isomorphism by 7.1's first item | holds | none |
| 8.2 enveloping sphere (reworded) | `k = 1`, `s = 1` | ball with boundary `S_e`, `∂₀`, two sides: `M_{0,4}`; far side `M_{n−1,1}` | holds, same object as before | none |
| 6.2 Check (sample) | separating spheres of `M_{1,1}` | side without `∂` is a ball (excluded) or punctured `S¹ × S²`, then the other side is `S² × I` | holds | none |
| 8.4 transitivity and needs (sample) | `U_∞` 1-simplices `(v,v)`, `(v,w)` | two orbits in `U_∞`, one orbit of `k`-simplices in `Z_∞`; route's injectivity step uses 8.5, now listed | holds | none |

The rows for the statements this change does not touch stand as in the previous review, of `4c34310`.

- Source locators: the changed passages cite Hatcher–Vogtmann 2004 §§6, 7, 8 and its Figure 5 (read in the previous round; the proof of Theorem 6 uses `Γ_{n+1−k,2k}`, as 8.3 now does) and Hatcher 1995, Lemma 3.3 (not readable, below).
- Library declarations opened at the pin, 3: `TauCeti.UniversalCover` (`TauCeti/AlgebraicTopology/UniversalCover/Basic.lean`), `TauCeti.UniversalCover.isCoveringMap` (`TauCeti/AlgebraicTopology/UniversalCover/Covering.lean`), `IsCoveringMap.existsUnique_continuousMap_lifts` (`Mathlib/Topology/Homotopy/Lifting.lean`).
- Cross-roadmap citations of the changed sections resolved on main: 7 (table below). The changed needs lines of 7.3, 8.2 and 8.4 cite this roadmap's own sections only: 5.2 (surjectivity of `ρ`), 5.5, 7.1 (forest collapse) and 8.5, each stating what is used.
- Automatic checks: all pass at this head; the note on `import Mathlib` is not a remark. Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The roadmap is not yet listed in the merge order and is placed after its last supplier.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and nothing else; the file did not change since the previous review.
- Outside the folder the pull request changes only `TauCetiRoadmap/CerfTheory/README.md` (its own supplier addition, §6.3, with its list lines).
- The pull request's title and description agree with this head, including the account of the CerfTheory change (the lines under its Mathlib and Tau Ceti contracts).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | AlgebraicTopology §8.5 | yes | yes | ordinary Whitehead theorem for spaces of CW type (a weak homotopy equivalence is a homotopy equivalence), which covers the realization, a CW complex |
| 8.3 | CohomologyOfGroups §2.3 | yes | yes | vanishing statement |
| 8.3 | CohomologyOfGroups §3.1 | yes | yes | equivariant homology |
| 8.3 | CohomologyOfGroups §3.2 | yes | yes | orbit spectral sequence |
| CerfTheory §6.3 | GeometricTopology §1.4 | yes | yes | connected sum |
| CerfTheory §6.3 | GeometricTopology §3.3 | yes | yes | isotopy extension |
| CerfTheory §6.3 | GeometricTopology §8.1 | yes | yes | Alexander's theorem |
| CerfTheory §6.3 | GeometricTopology §8.2 | yes | yes | prime decomposition |

Overlap check: read CerfTheory and GeometricTopology on main, SurfaceBundlesAndMappingClassGroupsOfSpheres on main, and the open TrainTracks; the change adds no object. Marked graphs: 7.1 here; TrainTracks §4.3 at its head also defines them (for the human reviewers). Nothing else shared.

Source independence: changed passages only; 5 passages compared with 2 sources (Hatcher–Vogtmann 2004, Hatcher–Vogtmann–Wahl), none shared, the close run in 8.2's enveloping sphere now reworded; largest share Hatcher–Vogtmann 2004, about 20 of 99 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Hatcher 1995 and Culler–Vogtmann could not be read.

Research link: Layers 2–3 are Laudenbach's sum-graph theorems as Calegari–Freedman–Walker (2010) state and use them for the complexity `c₂` of their positivity theorem; Layers 5–8 are Brendle–Broaddus–Putman (2023), Hatcher (1995), Culler–Vogtmann (1986) and Hatcher–Vogtmann (2004, with Wahl 2006) on `Out(F_n)`. Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets in J. Amer. Math. Soc. 23 (2010), Trans. Amer. Math. Soc. (2023), Comment. Math. Helv. 70 (1995), Invent. Math. 84 (1986), Algebr. Geom. Topol. 4 (2004) and 6 (2006), Astérisque 12 (1974); venues read from article headers, the Numdam volume and EuDML records; no author is the pull request's.

## Not verifiable

- Hatcher 1995, Lemma 3.3 (8.3, both stabilizer statements) and its Appendix (7.3): paywalled, no open copy; checked only as Hatcher–Vogtmann 2004 restates them and by the computed instances above.
- Baumslag–Taylor, Proposition 1 (7.5): paywalled (see the question).

## Source issues

- none

## For the human reviewers

- TrainTracks (an open new roadmap by another author) defines marked graphs in its §4.3 and lists them as owned there; 7.1 here defines the same object and its Scope claims ownership. TrainTracks is not in the merge order.
