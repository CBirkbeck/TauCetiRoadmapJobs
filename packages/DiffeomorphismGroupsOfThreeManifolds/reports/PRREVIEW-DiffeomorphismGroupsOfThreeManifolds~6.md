# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 4846a40)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired: Layer 6 now states the extinction and long-time results of Ricci flow with surgery that it uses, with primary locators that match the sources; its Ricci flow spacetimes specialize Poincare3D §3.2's carrier; the circle action of the §4.3 Check is no longer called free; and the Seifert fibred and `T³` cases of the Hatcher–Ivanov theorem are in `Suggested.lean`. There are three small corrections and four format notes, none blocking. Nothing is left for a human to decide beyond the final approval; Hatcher's 1983 and 2003 papers could not be re-read in this round.

## C01 — The route for aspherical late components in §6.1 uses the width argument that Poincare3D Layers 8–11 already build, and neither the route nor the *Needs:* line names them

An implementer of item 2 of "Extinction and long-time behaviour of Ricci flow with surgery" (lines 948–953) reads "the finite extinction argument of Perelman and of Colding–Minicozzi" and a *Needs:* line (lines 991–996) that stops at Poincare3D Layers 2–7 and §12.1, so would build loop families, filling area and the width estimate again. Poincare3D already has them for every closed Riemannian three-manifold: §9.1 opens "For closed smooth Riemannian manifolds", §9.6 defines the width of a class of null-loop families, §11.1 proves `D⁺W ≤ −2π − (R_min/2) W` "for a transported nonzero class on a smooth epoch", and Layer 8 transports classes across surgeries. Only its conclusions are for simply connected data (§9.1's identification `π₂(Λ₀M) ≅ π₃(M)` and §11.2).

Add Poincare3D Layers 8–11 to the route and to the *Needs:* line of §6.1, and say in one sentence what is proved here beyond them: a nonzero class for a non-aspherical prime component that is not simply connected (`π₂ ≠ 0`, or finite `π₁` and `π₃ ≠ 0`; Perelman 2003b, §1.5), and the passage to the components left after the last surgery that changes the topology.

## C02 — The finite-dimensional corollary of Hanner's theorem in §1.1 is what FourManifolds asks GeometricTopology to provide

§1.1 (lines 152–156) deduces from Hanner's theorem that "every finite-dimensional manifold and every compact Lie group, is a metric ANR and has CW type". FourManifolds, on main, states the same fact as a contract on another roadmap: "What GeometricTopology must provide (gap:top-manifold-cw-type): every topological manifold … is a separable metric ANR, by Hanner's local-to-global theorem". GeometricTopology does not state it yet, on main or at its open head, so today there is no second statement; once it does, the corollary would stand in two roadmaps.

Keep Hanner's theorem here in the generality this roadmap needs (manifolds modelled on metrizable locally convex spaces), and say in "Scope and ownership" who owns the finite-dimensional case: either that it is GeometricTopology's under FourManifolds' contract and is used from there, or that §1.1 is its owner and FourManifolds' contract should point here.

## C03 — The docstring of the sphere–disc equivalence asserts the splitting `Diff(Sⁿ) ≃ O(n + 1) × Diff(Dⁿ, ∂)`, which the statement does not contain and which is statable

The overview and §1.3 state the splitting; `isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff` states only the "if and only if", while its docstring adds "`Diff(Sⁿ⁺¹)` is homotopy equivalent to `O(n + 2) × Diff(Dⁿ⁺¹, ∂)` compatibly with the inclusion". Neither statement implies the other without the compatibility. The bare splitting elaborates at the pins with `sorry` as the only warning:

```lean
theorem probe_splitting (n : ℕ) :
    Nonempty (ContinuousMap.HomotopyEquiv
      (Matrix.orthogonalGroup (Fin (n + 2)) ℝ × TauCeti.DiscDiff (n + 1))
      (TauCeti.Diff (𝓡 (n + 1)) (sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1) ∞)) := by
  sorry
```

Would you state it beside the "if and only if", or reword the docstring so that it describes the route and not a second conclusion?

## N01 — Items 2 and 3 of the long-time bullet in §6.1 have no route for their largest input

The finiteness of surgeries with `|Rm| < C/t` and the Nil alternative are Bamler's parts A–D; the bullet gives a route only for asphericity. One sentence naming the inputs (Perelman 2003a, §§7.1–7.4 for the thick–thin decomposition, and what Bamler adds) would tell an implementer what the bullet costs.

## N02 — §5.2 cites RiemannianGeometry/MinimalSurfaces MS5 and MS7, which the Layer 5 Dependencies and the supplier contracts do not list

Add them to both, so that the contracts are the complete list.

## N03 — Hanner's theorem in §1.1 still has no theorem number

Line 153 gives the journal and year only; the other targets of §1.1 carry a theorem number.

## N04 — In §8.1 the bicollar is `S² × [−1, 1]` and its slices are written `{x} × S²`

Line 1162 keeps the notation of `S¹ × S²` for a general `M`; `S² × {x}` matches the bicollar as written.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 CW type; `cwType_diff`, `cwType_discDiff` | `n = 1, 2`; `M` with boundary | `n = 1` convex; `n = 2`: mean of `id` and rotation by `π` has `D = 0`; reflection-invariant metric makes `∂M` totally geodesic, so `exp X` preserves it | true | C02 |
| 1.3 splitting and iff | `n = 1, 6`; bare splitting in Lean | `Diff(S¹) ≃ O(2)`; `π₀ Diff⁺(S⁶) = ℤ/28`; splitting elaborates, one `sorry` warning | true | C03 |
| 2.1 action, isometry groups | flat `ℝ³/ℤ³` | point group `2³ · 3! = 48`, finite; `GL₃(ℤ)` infinite | true | none |
| 2.2 uniqueness | de Rham §8; `L(5,1)`, `L(5,2)`; even `n`; `T³` | de Rham 1950 lines 614–638: odd dimension, equal characters, conjugating rotation; `2 ≢ ±n² mod 5`; lengths `2^{−1/3}` vs `1` | true | none |
| 2.3 local sections | round `S³`; lens space | trivial holonomy gives `φ_g = D_g`; centralizer contains a torus, so `c(g)` not unique | true | none |
| 2.4 metric form | BK2017 Lemma 2.2 | lines 272–278: fibration with fibre `Isom`, CW type, contractible iff inclusion an equivalence, for `k = ±1` | true | none |
| 3.1 equivalent forms | (5) ⇔ (6) | great circles `= O(4)/(O(2) × O(2))`, dimension `6 − 2 = 4`; framings of an arc `ΩSO(2) ≃ ℤ` | true (source not re-read) | none |
| 3.4 `contractibleSpace_discDiff_three`, `smaleConjecture` | `π₁`, `π₃` | `π₁ O(4) = ℤ/2`, `π₃ O(4) = ℤ²` | true | none |
| 4.1 incompressible surfaces | pseudo-Anosov fibre; torus fibre of finite order | Hatcher1999 lines 38–63: `π₁E ≅ π₁ Diff(S) = 0`; extension of `kℤ` by `ℤ²` with trivial action, so `ℤ³` | true | none |
| 4.2 cutting | fibration against source | Hatcher1999 lines 73–82: same fibration, fibre `Diff(M′ rel ∂M′)` | true | none |
| 4.3 and four Lean statements | flat `ℤ/2` manifold; empty `M`; reflection stabilizer | `s = 1/2` fixes `(x, y) ∈ {0, 1/2}²`: 4 fibres, base `T²/±1 = S²(2,2,2,2)`; Haken predicate carries connectedness; reflection slice gives a solid Klein bottle, excluded by orientability | true | none |
| 5.2 bounded deviation | product metric; Klein bottle example | McCulloughSoma lines 230–248, 249–293 match; projection 1-Lipschitz; infimum `1`, areas `f(s)² → 1`, not attained by an embedded torus | true | none |
| 5.3 and two Lean statements | `Σ(2,3,7)` | `1/2 + 1/3 + 1/7 = 41/42 < 1`; centre `ℤ` | true | none |
| 6.1 spacetimes, completeness, canonical neighbourhoods | Poincare3D conventions and §3.2; BK2022 Defs 5.4, 5.7; BK2019 Defs 3.12, 3.18 | BK2022 lines 1061–1070, 1124–1131 and BK2019 lines 470–476, 559–566 match; Poincare3D's carrier has `t`, `∂t`, metric on `ker dt`, Ricci equation | true | none |
| 6.1 stability | BK2022 Thm 1.5 | lines 380–393: `(ε, T)`-complete, scales `(ε, 1)`, `|Rm| ≥ ε⁻²` off `U`, scales `(0, 1)` on `U′`; all present | true | none |
| 6.1 `κ`-solutions | BK2019 Thm 3.2; Brendle 2020, Brendle 2019, BK rotational symmetry | four cases at BK2019 lines 322–332; Thm 1.3 (noncompact), Thm 1.2 (compact simply connected), Thm 1.3 exist as cited | true | none |
| 6.1 PSC extinction | `R ≥ a` | `R′ ≥ (2/3)R²` gives `a/(1 − 2at/3)`, blow-up at `3/(2a)`; Perelman2003Surgery lines 579–582; KleinerLott2008 lines 7166–7171, 7452–7463 | true | none |
| 6.1 late components | Bamler 2018 Thms 1.1, 1.4; Perelman 2003b Thm 1.1, §1.5; Colding–Minicozzi Thm 1.1 | Bamler2018Intro lines 114–120, 212–219; Perelman2003Extinction lines 27–29, 115; ColdingMinicozzi2005 lines 70–75 | true | C01, N01 |
| 6.1 hyperbolic and Nil limits | hyperbolic flow; Thm 1.4(a), (c) | `Ric = −2g` gives `(c₀ + 4t) g_hyp`, so `(4t)⁻¹ g_t → g_hyp`; Bamler2018Intro lines 222–223, 232–245 match both alternatives | true | none |
| 6.1 structure, extinction over compact `K`, almost flat | BK2017 2.15, 2.16; BK2019 3.28, 3.30, 3.31; BK2023 2.6, 2.8, 2.9 | BK2017 lines 452–513; BK2019 lines 701–726; BK2023 lines 203–220, 307–321 match | true | none |
| 6.2 families | round `λ² g_{S³}`; Defs 4.4, 4.16, 4.19; Thms 4.1–4.3 | `Ric = 2g`, so `λ² − 4t`, extinct at `λ²/4`; BK2019 lines 843–859, 873–881, 1013–1042, 1053, 1070, 1164, 1218, 1242 | true | none |
| 7.1 deformation theorem | BK2019 Thm 8.1, Defs 5.10, 6.3 | lines 4141–4150: (a)–(d) as stated; lines 1501–1518, 2581–2587 | true | none |
| 7.2 PSC and CC metrics | `T³`; `(K, L) = (Dᵏ⁺¹, ∅)` | `ℤ³` torsion-free abelian of rank 3, not free; BK2019 Thm 9.1 lines 4517–4529; Thms 1.1, 1.2 lines 49, 53 | true | none |
| 7.3 hyperbolic metrics | nonorientable `M` | a two-sided `RP²` with trivial `π₁` image lifts to the orientable double cover, impossible | true | none |
| 7.4 `generalizedSmaleConjecture` | orientability for `κ > 0`; `Met_1` in `Met_CC` | `det = −1` in `O(4)` forces an eigenvalue `+1`, a fixed point; on a space form `Met_CC = Met_1`; BK2019 Thm 1.3 line 56 | true | none |
| 8.1 `S² × S¹`, `RP³ # RP³` | `π₀` | `(ℤ/2)³`; `O(1) × O(3)` has `2 · 2 = 4` components | true (source not re-read) | N04 |
| 8.2 Nil | `H(ℝ)/H(ℤ)`; left-invariant metrics | monodromy `[[1,1],[0,1]]`, `Out` onto `GL₂(ℤ)`, infinite; BK2023 lines 104–106: `g = λ² φ* g_Nil`; lines 128, 167, 273, 314, 379, 467, 487 | true | none |
| 8.3 assembly | eight geometries | spherical, hyperbolic → 1; `S² × S¹` → 2; non-Haken Nil → 3; non-Haken `ℍ² × ℝ`, `SL₂~` → 4; Euclidean, Sol, the rest → 5 | exhaustive | none |

- Source locators checked against the text in this round: about 70, in Bamler–Kleiner 2017, 2019, 2022, 2023, Kleiner–Lott 2017 and 2008, Perelman 2003a and 2003b, Colding–Minicozzi, Bamler 2018, Brendle 2020 and 2019, Bamler–Kleiner (rotational symmetry), Hatcher 1999, McCullough–Soma and de Rham 1950.
- Library declarations opened at the pin: `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (`TauCeti/Geometry/Manifold/Haken.lean`), `TauCeti.WatanabeTheorem.not_contractibleSpace_discDiff_four` (`TauCeti/Geometry/Diffeomorphism/Disc.lean`); no CW type statement for `Diff` and no Ricci flow spacetime at the pin.
- Cross-roadmap citations resolved: Poincare3D conventions, §§1.3, 2.3, 3.2, 4.1, 4.2, 9.1, 9.6, 11.1, 11.2, 12.1 and its scope; PositiveScalarCurvature §§1.1, 1.2, 2.1, Layer 3; RicciFlow Layer 3, §7.1; RiemannianGeometry §2.2, R4 item 7, MinimalSurfaces MS5, MS7; AlgebraicTopology §8.11a; GeometricTopology §§1.1–1.5, 3.1–3.4, 7.2, 8.1–8.6; GeometricTopologyPartII §§1.1, 1.3, 8.3, Layer 10 and CerfTheory §§5.2, 5.3, 6.2 at their open heads; FourManifolds' contract on GeometricTopology. All resolve.
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else; the eighteen elaborated types match their README statements and no binder is lost.
- One-tactic probe: `infer_instance`, `rfl`, `simp`, `constructor <;> simp` and `exact?` close none of the fifteen sorried statements; the three proved corollaries are marked as checks.
- Dependency check: `depcheck: 53 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Title and description agree with the head: a new roadmap, Layer 6 owning the extinction and long-time results, built on Poincare3D's spacetime carrier.
- Previous findings (review at fd56673): R01 repaired ("Extinction and long-time behaviour of Ricci flow with surgery", items 1–3, and "Poincare3D's finite extinction (its §11.2) is for simply connected data only; §6.1 states the extinction and long-time results it uses"); R02 repaired ("a four-dimensional spacetime `𝓜` of Poincare3D §3.2"); R03 repaired ("a circle action without fixed points; it is not free"); R04 repaired (`nonempty_homotopyEquiv_pathComponent_one_diff_addCircle_haken`, `nonempty_homotopyEquiv_pathComponent_one_diff_threeTorus`, and the docstring's list of what is not statable); C01–C05 repaired (stability hypotheses written out; `T³` Check deduced from §7.2; "Compact manifolds with boundary" in §1.1; definitions in §§6.2, 7.1 and Theorem 8.1 stated; Brendle and Bamler–Kleiner cited for `κ`-solutions); N01 partly (the Nil metric is defined; Hanner's theorem number is N03 here).

Downstream use: Smale conjecture (§3.4; `contractibleSpace_discDiff_three`, `smaleConjecture`), 5 clauses: `O(4)` → Mathlib `Matrix.orthogonalGroup`; `Diff(S³)` → `TauCeti.Diff`; the inclusion → `TauCeti.continuousOrthogonalToDiffSphere`; homotopy equivalence of that map → `TauCeti.SmaleConjecture`; `Diff(D³, ∂)` → `TauCeti.DiscDiff 3`. Route §§3.1–3.3.

Downstream use: generalized Smale conjecture (§7.4; `generalizedSmaleConjecture`), 7 clauses: closed connected 3-manifold → Mathlib instances; `g` → `RiemannianBundle` with `IsContMDiffRiemannianBundle`; curvature `κ` → `IsConstantCurvatureTensor`; `κ ≠ 0` → hypothesis; `Isom(M, g)` → `TauCeti.Isom`; inclusion → `RiemannianIsometry.toDiff`; homotopy equivalence → `ContinuousMap.HomotopyEquiv`. Route: §§7.2, 7.3 on §6.1, whose long-time inputs are now its own targets.

Downstream use: classification for prime manifolds (§8.3), 6 clauses: geometrization → `TauCeti.GeometrizationConjecture`; constant curvature → §7.4; `S² × S¹` → §8.1; non-Haken Nil with a Nil metric → §8.2; small Seifert → §5.3; Haken → §4.3 with GeometricTopologyPartII §8.3. Not statable at the pins (Nil metrics), as the module docstring says.

Overlap check: read CerfTheory, GeometricTopologyPartII, GeometricTopology (main and its open revision), Poincare3D, TeichmullerGeometry, and FourManifolds for Hanner's theorem; the spacetime carrier is Poincare3D §3.2's and is cited; loop-family width is Poincare3D Layers 8–11's and should be cited (C01); the CW type of finite-dimensional manifolds is assigned to GeometricTopology by FourManifolds and also deduced here (C02); Cerf's theorem is CerfTheory's, the statement of the Smale conjecture GeometricTopology §3.4's and its proof this roadmap's; no other roadmap, on main or open, mentions singular Ricci flows, Hatcher–Ivanov or the generalized Smale conjecture.

Source independence: 11 passages compared with 8 sources, none shared; largest share Bamler–Kleiner 2019, about 50 of about 170 locators; contents compared with Bamler–Kleiner 2019: independent (§§6.1, 6.2, 7.1, 7.2 follow its §§3, 4, 5–8, 9 in an order the *Needs:* lines force; §6.1 also carries nine other papers and §7.1 bundles four sections). Hatcher 1983 and 2003 were not re-read in this round.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023; Layer 6 is Kleiner–Lott 2017, Bamler–Kleiner 2022, Perelman 2003 and Bamler 2018. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): not in the sources cache, and the copies on the author's page were not found at the addresses tried; the locators were read by the previous review and are unchanged since.
- Freedman–Hass–Scott 1983 and Soma 2006 (§5.2): paywalled; not read.
- Dugundji 1951, Hanner 1951, Hirsch, Palais 1966 (§1.1): not readable from a legal place.
- Milnor 1966, Weil 1964, Raghunathan, Grove–Karcher 1973 (§§2.2, 2.3): not read.
- Hatcher 1976, Laudenbach–Zambrano 1979, Ivanov 1979 and 1984, Gabai 2001 (§§3.1, 4.3, 7.3): not read; Hatcher 1999 states what the first three are cited for.
- Bamler's parts A–D (§6.1, items 2 and 3): only the introduction, which states the theorems, was read.

## Source issues

- **Error** in BK2023 at Theorem 1.1, p. 1 (arXiv v2): the source says the inclusion of the isometry group is a homotopy equivalence for every compact connected manifold modelled on Nil; it should be for non-Haken ones, as the abstract and Lemmas 2.4, 2.5 and 2.7 assume; affects a stated result.
- **Gap** in BK2023 at Theorem 2.6(4), p. 5 (arXiv v2): the source says the flow of any manifold modelled on Nil is eventually non-singular and almost flat; it should assume the manifold is not Haken, as Lemma 2.7, used in its proof, does; affects the proof.
- **Misprint** in BK2019 at the proof of Theorem 3.30, p. 16 (arXiv v1): the source refers to part (b) of Theorem 2.16 of the 2017 paper; it should be part (3), that theorem having parts (1)–(5); affects nothing.
- **Misprint** in Bamler2018Intro at Theorem 1.4(c) and (d), p. 6 (arXiv v2): the source says the metric at time t is bilipschitz close to itself; it should be the comparison metric that is bilipschitz close to it; affects nothing.
- **Misprint** in Hatcher1999 at the proof of Theorem 2, case (iii), p. 3: the source says a nontrivial monodromy of finite order has no real eigenvalues; it should be that it has no eigenvalue 1, since minus the identity has eigenvalue −1; affects nothing.

## For the human reviewers

- none
