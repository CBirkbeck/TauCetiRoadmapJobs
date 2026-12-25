# Review of ConeComplexesAndSubdivisions (pull request #9040 at d2650db)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `8a9057b`. Accepted: the one change is the supplier addition §2.5 (stacky fans), and it is correct as stated. Its definitions agree with Geraschenko–Satriano, Definitions 2.4, 2.15 and 3.2, and its cokernel criterion with their Remark 2.3. The statement on lattice alterations and all four Checks were recomputed, and the section gives everything that ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 cite it for. There are no findings and no small corrections. There are four format notes, none blocking; two of them are on untouched text and were carried over from the previous review. Nothing is left for a human to decide.

## N01 — The addition extends none of the README's own lists

References (line 1722) has no entry for Geraschenko–Satriano. Following the README's practice for other preprint-numbered sources, the entry would add "numbering of arXiv:1107.1906v4", the version whose numbering the locators of 2.5 match. Downstream consumers (line 1539) does not name ToricLogarithmicAndTropicalGeometryDictionary, which uses §§1.1, 2.4, 2.5, 4.1, 6.1, 7.1, 7.3 and 9.1. From Tau Ceti (line 1648) does not list `TauCeti.Toric.Fan.nsmulHom`, which the needs line of 2.5 cites.

## N02 — In the third bullet of 2.5 (line 458) ℓ is a natural number, while the Conventions and 2.4, just above, use ℓ for a slicing function. Writing q (as in `TauCeti.Toric.Fan.nsmulHom`) or m (as in the Checks of 2.5) would avoid the clash.

## N03 — Untouched text: in 2.1 (line 335), `Fan.ofCone σ_a` drops the `TauCeti.Toric` namespace and the two proof arguments of the library declaration. Writing `TauCeti.Toric.Fan.ofCone` would match the supplier contracts. This was N01 of the previous review and is not repaired.

## N04 — Untouched text: 10.4 (line 1379) carries no source locator of its own. One clause would tell a reader what is cited and what is the roadmap's own: the per-simplex statements are Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (1)–(3) and Lemma 4.24 (as in 10.1), and the form without the intersection property is this roadmap's, by the route given. This was N02 of the previous review and is not repaired.

## Previous findings

The previous review (of the pull request that brought this roadmap to `main`) had no finding (no R-numbered point). Its small correction and format notes:

- C01 — repaired: Downstream consumers now opens "The toroidal family:" (line 1541), without the parenthesis that open roadmaps contradicted.
- N01 — not repaired; the text is untouched and the change does not affect it, so it is repeated above as N03.
- N02 — not repaired; the text is untouched and the change does not affect it, so it is repeated above as N04.

## Verified sound

| Statement | Instances tried | Values computed (roadmap ↔ check) | Result |
|---|---|---|---|
| 2.5 stacky fan, strict ↔ Geraschenko–Satriano 2.4 / 2.15 | ray with β = ·2, ·0, and `ℤ → ℤ ⊕ ℤ/2` | ·2: N free, coker ℤ/2, strict ↔ Def. 2.4; ·0: coker ℤ ↔ 2.15 only; `ℤ ⊕ ℤ/2` not a lattice ↔ 2.15 only | holds |
| 2.5 morphism ↔ Definition 3.2 | (id, id) between the boundary-ray fan and the quadrant fan, both ways | rays and 0 lie in the quadrant ↔ allowed; the quadrant lies in no cone of {0, ℝ≥0e₁, ℝ≥0e₂} ↔ refused | holds |
| 2.5 bullet 1, functor to fans | fields of `TauCeti.Toric.FanHom` | (F, `extend` F) gives latticeMap, realMap, `extend_apply` for map_lattice, and the cone clause for map_cone; composites by `extend_comp` | holds |
| 2.5 bullet 2, coker finite ⇔ β* injective | `0: ℤ→ℤ`; `ℤ→ℤ/2`; `0→ℤ`; `1↦(1,1)` into `ℤ⊕ℤ/2` | coker ℤ, 0, ℤ, ℤ/2; β* is 0 on ℤ, `0→ℤ`, `ℤ→0`, a ↦ a: injective exactly for the second and fourth, the finite ones | holds |
| 2.5 bullet 3, multiplication by ℓ | ℓ = 0, 1, 2 on the ray fan | `nsmulHom q` has realMap `q • id`; 2σ = σ, 1σ = σ, 0σ = {0}; `β(qx) = qβ(x)`; a probe proves `(Φ.nsmulHom 0).realMap = 0` by `simp` | holds |
| 2.5 bullet 4, lattice alteration | `L = N = ℤ`, β = ·2, the ray | `β_ℝ = ·2` is an isomorphism; N′ is 2ℤ on the ray (index 2) and 0 on the apex; preimage 0 ✓; `(ℝ≥0, 2ℤ) ≅ (ℝ≥0, ℤ)` through β | holds |
| 2.5 bullet 4, second instance | `β(a,b) = (a, a+2b)`, the quadrant | image cone spanned by (1,1), (0,1); N′ is ℤ(1,1) (index 1), 2ℤ(0,1) (index 2), β(ℤ²) (index 2); face condition holds | holds |
| 2.5 bullet 4, degenerate cases | empty fan; L = 0 | empty image fan, empty alteration; injective with finite cokernel and N free force N = 0 | holds |
| 2.5 Check 1 | `(Φ, id_L)` | N = L free, coker 0 | holds |
| 2.5 Check 2 | m = −3, 1, 0 | coker ℤ/3, 0 (strict), ℤ (not strict) | holds |
| 2.5 Check 3 | `(a,b) ↦ b − a mod 2` | kills (1,1) (1 − 1 = 0); kernel {(a, a mod 2)} = ℤ(1,1); (0,1) ↦ 1, so coker ℤ/2; N has torsion, so not strict | holds |
| 2.5 Check 4 | as for the morphism row | one direction allowed, the other refused | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ConeComplexesAndSubdivisions §1.4 | yes | yes: the complex of a fan, with cell lattices `coneSublattice` and inclusions as face morphisms | this roadmap's own section |
| 2.5 | ConeComplexesAndSubdivisions §2.4 | yes | yes: finite-index subgroups `N′_a` with `φ_ab⁻¹(N′_b) = N′_a` | this roadmap's own section; no section of another roadmap is cited |
| 2.5 | Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom` | yes (`Fan/Basic.lean`) | yes: finite fans of toric cones; lattice map, real map, compatibility, cones into cones | |
| 2.5 | Tau Ceti `TauCeti.Toric.Fan.nsmulHom`, `TauCeti.Toric.IsIntegralLattice.extend` | yes (`Fan/Power.lean`, `Lattice/Basic.lean`) | yes: lattice map `nsmulAddMonoidHom q`, real map `q • id`; the real extension of a lattice map | |

- Source locators checked against the text: 4. Geraschenko–Satriano Remark 2.3, Definition 2.4, Definition 2.15 and Definition 3.2 are at geraschenko-satriano-toric-stacks-i lines 201–205, 207–208, 301–302 and 352–354 of arXiv:1107.1906v4, and each supports 2.5 as written. The rest of the seeded sample is untouched text that the change does not affect.
- Library declarations opened at the pin: `TauCeti.Toric.Fan`, `FanHom`, `FanHom.realMap_eq` (`Fan/Basic.lean`); `Fan.nsmulHom`, `nsmulHom_realMap`, `nsmulHom_one`, `nsmulHom_mul` (`Fan/Power.lean`); `IsIntegralLattice`, `IsIntegralLattice.extend`, `extend_comp` (`Lattice/Basic.lean`); `coneSublattice` (`Cone/Sublattice.lean`); `IsToricCone` (`Cone/Basic.lean`). A probe declaring a stacky-fan structure and stating Remark 2.3 elaborates.
- Cross-roadmap citations resolved: ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 and its contract for §2.5, at this head, and every use is stated in 2.5. The older mentions of "§2.5" in this README (lines 160, 761, 764) cite Abramovich–Caporaso–Payne. The copy of this README at the head of #6810 equals `main`'s.
- Automatic checks: all passed in the worker's run. On a rerun, the dependency check gave `depcheck: 138 roadmaps, 678 edges, 0 problem(s)` with no UPWARD or CYCLE line, the section check gave `sections: 0 finding(s) against 8a9057bb5f84`, and the supplier-gap check reported 0. The single note, on the bare `import Mathlib`, is no remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 215, 238, 266, 278) and nothing else. The file is unchanged since the merge base, and §2.5 adds no declaration, since it states no headline.
- Pull request text: read against the head. The sentence on supplier additions ("new sections at the end of a layer … nothing else in those folders changes") is true of this folder, which gains one section at the end of Layer 2 and nothing else. Nothing to correct.
- Filed text: none found.
- Fingerprints: no unit of this folder changes fingerprint, and `metadata.toml` (`core = true`, `math.CO`) is unchanged.

Downstream use: ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 on §2.5, 5 clauses: stacky fan (a fan on L and β into a finitely generated N) → 2.5, definition; strict (N a lattice, coker finite) → 2.5; morphisms with fan morphisms as first components → 2.5, bullet 1 and `TauCeti.Toric.FanHom`; coker β finite ⇔ β* injective → 2.5, bullet 2; multiplication by ℓ ≥ 1 is an endomorphism mapping each cone onto itself → 2.5, bullet 3 and `TauCeti.Toric.Fan.nsmulHom`.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, AnalyticToricGeometryPartII and WeightedBlowUps. Stacky fans are stated nowhere else: not on `main`, not at the 128 open heads, not in Tau Ceti and not in Mathlib. WeightedBlowUps §7.1 uses one map β for its multi-weighted blow-ups and does not define stacky fans. The consumer cites 2.5 and states no copy of it. Nothing else is shared, and the ownership recorded by the previous review stands.

Source independence: changed passages only. Five passages of 2.5 (the definition, strictness, morphisms, the cokernel criterion and the example of the third Check) were compared with one source: Geraschenko–Satriano, Definitions 2.4, 2.15 and 3.2, Remark 2.3, and Examples 2.6–2.13. The longest shared run is 6 words, forced by the definition. The third Check's example is not among the source's, and bullets 1, 3 and 4 have no counterpart in the source. The largest share of locators is hpps2021, as in the earlier reviews. Contents were not compared again: the diff adds a section to Layer 2 and adds, removes or reorders no layer.

Research link: Layers 9–11 state the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973, Chapter III) in the complex forms of Karu (2000) and Adiprasito–Liu–Temkin (2019). The added 2.5 is the stacky fan of Geraschenko–Satriano (2015, Definitions 2.4 and 2.15), the combinatorial datum of their toric stacks, which ToricLogarithmicAndTropicalGeometryDictionary Layer 1 builds on. This rests on the README and on Geraschenko–Satriano, which I read.

Scope: mainstream mathematics — the headline targets are stated in Kempf–Knudsen–Mumford–Saint-Donat (Springer LNM 339, 1973), Haase–Paffenholz–Piechnik–Santos (Mem. AMS 270, 2021) and Abramovich–Karu (Invent. Math. 139, 2000), as accepted on main; the added §2.5 rests on Geraschenko–Satriano (Trans. AMS 367, 2015), verified by its DOI (ISSN 0002-9947); no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- Whether the numbering of the published Geraschenko–Satriano (Trans. Amer. Math. Soc. 367 (2015)) agrees with arXiv:1107.1906v4, the version I read: the publisher's text is behind a paywall.

Automatic checks set aside as false positives: on my rerun, the scan for changes outside the folder listed the three files of ToricLogarithmicAndTropicalGeometryDictionary as a supplier addition that changes `metadata.toml`. That folder is the roadmap this pull request adds as its own, not a supplier addition, and the worker's run passed it.

## Source issues

- none

## For the human reviewers

- none
