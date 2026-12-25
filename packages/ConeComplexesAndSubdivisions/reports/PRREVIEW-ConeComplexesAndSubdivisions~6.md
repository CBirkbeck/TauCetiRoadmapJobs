# Review of ConeComplexesAndSubdivisions (pull request #9040 at d2650db)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `8a9057b`. Accepted: the one change is the supplier addition §2.5 (stacky fans). Its definitions were read against Geraschenko–Satriano, Definitions 2.4, 2.15 and 3.2 and Remark 2.3, its four statements and four Checks were recomputed, the Tau Ceti declarations it names were opened at the pin, and it states everything ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 cite it for. There is no finding and no small correction; there are four format notes, none blocking, two of them on untouched text. Nothing is left for a human to decide.

## N01 — The new section is not reflected in the README's own lists

References (line 1722) has no entry for Geraschenko–Satriano, whose full citation stands only inside 2.5; an entry in the form the README uses for other sources read as preprints would add "numbering of arXiv:1107.1906v4", the version the locators of 2.5 match. Downstream consumers (line 1539) does not name ToricLogarithmicAndTropicalGeometryDictionary, and From Tau Ceti (line 1648) does not list `TauCeti.Toric.Fan.nsmulHom`, which the needs line of 2.5 cites.

## N02 — In the third bullet of 2.5 (line 458) ℓ is a natural number, while the Conventions and 2.4 directly above use ℓ for a slicing function. Another letter (q, as in `TauCeti.Toric.Fan.nsmulHom`, or m, as in the Checks of 2.5) would avoid the clash.

## N03 — Untouched text: in 2.1 (line 335), `Fan.ofCone σ_a` is written without the `TauCeti.Toric` namespace that the same declaration carries in 1.4 and in the supplier contracts.

## N04 — Untouched text: 10.4 (line 1379) has no source locator of its own. One clause saying which parts are Haase–Paffenholz–Piechnik–Santos (as cited in 10.1) and that the form without the intersection property is derived here by the route given would tell a reader what is cited.

## Previous findings

The previous review of this folder, at this same head, had no finding and no small correction. Its four format notes were checked again and all four still hold at this head (the head is unchanged); they are N01–N04 above.

## Verified sound

| Statement | Instances tried | Values computed (roadmap ↔ check) | Result | Change |
|---|---|---|---|---|
| 2.5 stacky fan and strictness ↔ Geraschenko–Satriano Defs 2.15, 2.4 | ray fan with β = ·2, β = ·0, β: ℤ → ℤ⊕ℤ/2 | ·2: N free, coker ℤ/2, strict ↔ Def. 2.4 holds; ·0: coker ℤ, only Def. 2.15; ℤ⊕ℤ/2 has torsion, only Def. 2.15 | agrees | none |
| 2.5 morphism ↔ Def. 3.2 | (id, id) between {0, two rays} and the faces of the quadrant, both directions | rays ⊆ quadrant: allowed; quadrant ⊄ 0, ℝ≥0e₁, ℝ≥0e₂: refused; same on both sides | agrees | none |
| 2.5 bullet 1: category, functor to fans | fields of `FanHom`; identity; composite | (F, extend F): `map_lattice` by the extension property, `map_cone` is the cone clause; composite by `extend_comp`; `FanHom.id`, `FanHom.comp` exist | holds | none |
| 2.5 bullet 2: coker finite ⇔ β* injective | 0: ℤ→ℤ; ℤ→ℤ/2; 0→ℤ; 1↦(1,1) into ℤ⊕ℤ/2 | cokers ℤ, 0, ℤ, ℤ/2; β* = 0 on ℤ (not inj.), 0→ℤ (inj.), ℤ→0 (not inj.), a↦a (inj.); injective exactly on the finite ones | holds | none |
| 2.5 bullet 3: multiplication by ℓ | ℓ = 0, 1, 2 on the ray; empty fan | β(ℓx) = ℓβ(x); 2·ℝ≥0 = ℝ≥0, 1·σ = σ, 0·σ = {0}, which is a cone of every nonempty fan (`Fan.bot_mem`); empty fan vacuous; `nsmulHom` takes q : ℕ, realMap q•id | holds | none |
| 2.5 bullet 4: lattice alteration | L = N = ℤ, β = ·2, the ray | β_ℝ = ·2 iso; subgroups 2ℤ (ray, index 2) and 0 (apex); preimage of 2ℤ in apex lattice is 0 ✓; (ℝ≥0, 2ℤ) ≅ (ℝ≥0, ℤ) via β | holds | none |
| 2.5 bullet 4, rank 2 | β(a,b) = (a, a+2b), quadrant | det 2; image cone spanned by (1,1), (0,1); subgroups ℤ(1,1) (index 1 in ℤ(1,1)), 2ℤ(0,1) (index 2), β(ℤ²) (index 2); β(L)∩span τ' = (β(L)∩span τ)∩span τ' ✓ | holds | none |
| 2.5 bullet 4, degenerate | empty fan; L = 0; general index bound | empty alteration; N free with finite N/0 forces N = 0; N_τ/N'_τ injects into N/β(L), finite | holds | none |
| 2.5 Check 1 | (Φ, id_L) | N = L free, coker 0 | true | none |
| 2.5 Check 2 | m = −3, 1, 0 | coker ℤ/3, 0 (strict); m = 0: coker ℤ, not strict | true | none |
| 2.5 Check 3 | (a,b) ↦ b − a mod 2 | (1,1) ↦ 0; kernel {b ≡ a} = ℤ(1,1); (0,1) ↦ 1 surjective; coker ℤ/2; N has 2-torsion | true | none |
| 2.5 Check 4 | as the morphism row | allowed one way, refused the other | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | this roadmap's 1.4 | yes | yes: complex of a fan, cell lattices `coneSublattice i σ`, inclusions as face morphisms | own section; 2.5 cites no other roadmap |
| 2.5 | this roadmap's 2.4 | yes | yes: finite-index `N'_a ⊆ N_a` with `φ_ab⁻¹(N'_b) = N'_a`, altered complex | own section |
| 2.5 | Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom` | yes, `Geometry/Toric/Algebraic/Fan/Basic.lean` | yes: finite fans; lattice map, real map, compatibility, cones into cones | |
| 2.5 | Tau Ceti `TauCeti.Toric.Fan.nsmulHom`, `TauCeti.Toric.IsIntegralLattice.extend` | yes, `Fan/Power.lean`, `Lattice/Basic.lean` | yes: `nsmulAddMonoidHom q` with real map `q • id`, for every q : ℕ; real extension of a lattice map | |

- Source locators checked against the text: 4 (Geraschenko–Satriano Remark 2.3, Definitions 2.4, 2.15, 3.2: geraschenko-satriano-toric-stacks-i lines 201–205, 207–208, 301–302, 352–354, arXiv:1107.1906v4); each supports 2.5 as written, and each locator is one the consumer's README already gives. No target of the seeded sample lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened at the pin: 9 (`Fan`, `FanHom`, `FanHom.realMap_eq`, `FanHom.id`, `FanHom.comp`, `Fan.bot_mem` in `Fan/Basic.lean`; `Fan.nsmulHom` in `Fan/Power.lean`; `IsIntegralLattice` in `Lattice/Basic.lean`; `coneSublattice` in `Cone/Sublattice.lean`).
- Cross-roadmap citations resolved: the uses of §2.5 in ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 and its supplier contract, at this head; all are stated in 2.5. Earlier occurrences of "§2.5" in this README (lines 160, 761, 763) follow Abramovich–Caporaso–Payne and cite that paper.
- Automatic checks: the worker's run passed all. Rerun here: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line); `sections: 0 finding(s) against 8a9057bb5f84`; supplier gaps 0. The rerun's scan of changes outside the folder listed only the three files of ToricLogarithmicAndTropicalGeometryDictionary, the roadmap this pull request adds as its own; no other path is changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 215, 238, 266, 278) and nothing else; the file is unchanged since the merge base. 2.5 is a definition with basic facts and adds no headline, so no declaration is owed.
- Record: no layer or item removed, renumbered or retitled; the diff is 42 insertions inside the new unit at the end of Layer 2, before its Examples; no fingerprint changes; `metadata.toml` unchanged (`core = true`).
- Pull request text: the sentence on supplier additions (new sections at the end of a layer, nothing else in those folders changes) is true of this folder. Nothing to correct.
- Filed text: none found.

Downstream use: ToricLogarithmicAndTropicalGeometryDictionary §§1.1–1.3 on §2.5, 5 clauses: stacky fan (fan on L, β into finitely generated N) → 2.5 definition; strict (N a lattice, coker finite) → 2.5 definition; morphisms whose first components are fan morphisms → 2.5 bullet 1 with `TauCeti.Toric.FanHom`; coker β finite ⇔ β* injective → 2.5 bullet 2; multiplication by ℓ ≥ 1 an endomorphism carrying each cone onto itself → 2.5 bullet 3 with `TauCeti.Toric.Fan.nsmulHom`.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, AnalyticToricGeometry; nothing shared. A search of every roadmap on main and at the open heads for stacky fans finds them only in this pull request (2.5 and its consumer, which cites and does not restate); the pinned Mathlib and Tau Ceti have no stacky fan. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only: 5 passages of 2.5 (definition, strictness, morphism, cokernel criterion, third Check) compared with 1 source (Geraschenko–Satriano); longest shared run 7 words, the phrase the definition forces; bullets 1, 3, 4 and the Checks have no counterpart there. Largest share of locators: hpps2021, unchanged. Contents not compared: the diff adds, removes or reorders no layer.

Research link: Layers 9–11 state the Kempf–Knudsen–Mumford–Saint-Donat (1973) theorem in the complex forms of Karu (2000) and Adiprasito–Liu–Temkin (2019); the added 2.5 is the combinatorial datum of the toric stacks of Geraschenko–Satriano (2015), used by ToricLogarithmicAndTropicalGeometryDictionary Layer 1. Rests on the README and on Geraschenko–Satriano as read.

Scope: mainstream mathematics — headline targets as accepted on main (Kempf–Knudsen–Mumford–Saint-Donat, Springer LNM 339, 1973; Haase–Paffenholz–Piechnik–Santos, Mem. AMS 2021; Abramovich–Karu, Invent. Math. 139, 2000); added §2.5 is stated in Geraschenko–Satriano, Trans. Amer. Math. Soc. 367 (2015), venue from its DOI record; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Whether the numbering of the published Geraschenko–Satriano article agrees with arXiv:1107.1906v4, the version read: the publisher's text is behind a paywall.

## Source issues

- none

## For the human reviewers

- none
