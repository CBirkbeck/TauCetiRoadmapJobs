# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at fd56673)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The five findings of the previous review are repaired, but taking ownership of singular Ricci flows exposes two problems with Poincare3D as supplier: Layers 6–8 use finite extinction and long-time behaviour of Ricci flow with surgery beyond simply connected data, which Poincare3D does not prove and nobody states, and the Ricci flow spacetime of §6.1 is the spacetime carrier Poincare3D §3.2 already owns. One Check in §4.3 calls a circle action free that has four exceptional orbits, and the Seifert fibred case of the Hatcher–Ivanov headline is statable at the pins but absent from `Suggested.lean`. There are five small corrections and one format note; nothing is left for a human to decide.

## R01 (P1) — Finite extinction and long-time behaviour of Ricci flow with surgery, beyond simply connected data, are used in Layers 6–8 and have no owner

Three statements of `Suggested.lean` and §8.2 cannot be completed from the suppliers as cited. Poincare3D proves extinction for simply connected data only: its §11.2 ends "specialized here to simply connected data", and its Layer 12 reconstructs from "Layer 11 finite extinction". It has nothing on long-time behaviour. Yet:

- §7.2 (line 987) and the contract "From TauCetiRoadmap.Poincare3D" (lines 1291–1293) cite Poincare3D Layers 12–13 for "a closed orientable three-manifold with a metric of positive scalar curvature is a connected sum of spherical space forms and copies of `S² × S¹`". Poincare3D does not state this (its only mention of positive scalar curvature is in the definition of a `κ`-solution, §4.1). The proof of Bamler–Kleiner 2019, Theorem 1.1, starts from exactly this fact (BK2019 lines 4579–4580), so the PSC headline rests on it.
- §6.1, "Structure and convergence" (lines 908–923), makes targets of Bamler–Kleiner 2017, Theorem 2.16(3) and (5), and Bamler–Kleiner 2023, Theorem 2.6(4). The source proves (3) from Colding–Minicozzi and Perelman's extinction of the non-aspherical summands (BK2017 lines 530–533), (5) from Perelman's long-time convergence to the hyperbolic metric (lines 589–591), and the Nil case from Bamler's long-time analysis (BK2023 lines 224–262). The extinction theorem 3.30 of §6.1 is deduced from Theorem 2.16 (BK2019 line 719). The *Needs:* line of §6.1 lists only Poincare3D Layers 2–7, RicciFlow and prime decomposition, and the scope says the roadmap does not own "the proofs of geometrization".

The smallest repair: state these inputs as targets of Layer 6, each with its hypotheses and primary locator. (a) For a metric with `R ≥ R₀ > 0` the surgery flow of Poincare3D Layer 7 is extinct by time `3/(2R₀)` (from `d/dt R_min ≥ (2/3) R_min²`), and Poincare3D Layer 12 then gives the decomposition. Cite Layer 12 for the reconstruction only. (b) Finite-time extinction of the non-aspherical prime summands for every closed orientable initial manifold. (c) The long-time convergence used for hyperbolic and for Nil manifolds. Then add them to the *Needs:* lines of §§6.1, 7.2, 7.3 and 8.2, and say in the scope which part of the long-time analysis is owned here.

## R02 (P2) — The Ricci flow spacetime defined in §6.1 is the spacetime carrier that Poincare3D §3.2 already builds

Two roadmaps would each build the same object, and the surgery spacetimes that §6.1's existence route takes limits of would live on a different carrier from their limit. §6.1 (lines 862–867) says "Define a Ricci flow spacetime as a smooth four-manifold `𝓜` with boundary, a time function … a vector field `∂_t` with `∂_t t = 1`, and a smooth inner product `g` on `ker dt`".

Poincare3D's conventions already have: "A spacetime includes a smooth time function without critical points, a vector field `∂t` with `dt(∂t)=1`, a metric on `ker dt`, its horizontal connection and the Ricci equation", and its §3.2 opens "Build the spacetime carrier described in the conventions", with the product spacetime of an ordinary flow as its first Check. The contract here cites Poincare3D Layers 2–7 without naming §3.2.

Repair: in §6.1 take Poincare3D §3.2's spacetime and define a Ricci flow spacetime as one of dimension four with `t ≥ 0` and `t⁻¹(0) = ∂𝓜`; name §3.2 in the contract. The curvature scale, completeness in the sense of Definition 3.12 and the canonical neighbourhood assumption stay here: Poincare3D's "completeness of slices and survival of worldlines" are different properties.

## R03 (P2) — The circle action in the Check "Two Seifert fibrations" of §4.3 is not free

The Check (line 717) says "`z ↦ z + s` is a free circle action commuting with `Γ`". With `t(x, y, z) = (−x, −y, z + 1/2)` in `Γ`, the point `(0, 0, z)` satisfies `(0, 0, z + 1/2) = t(0, 0, z)`, so `s = 1/2` fixes its image in `M`. The same holds over each `(x, y) ∈ {0, 1/2}²`: four orbits have stabilizer `ℤ/2`, and the base orbifold is `S²(2, 2, 2, 2)`.

The conclusion `π₁ Diff(M) ≅ ℤ` is unaffected, since Convention 7 asks only for an action without fixed points. Write "a circle action without fixed points (four of its orbits are exceptional fibres of multiplicity two)".

## R04 (P2) — The Seifert fibred case of the Hatcher–Ivanov headline is statable at the pins and is not in `Suggested.lean`

The overview's third headline includes the exception: for closed `M` Seifert fibred by a circle action, the rotation circle carries the higher homotopy groups. The Lean file states the bounded case and the closed non-Seifert case only, and the module docstring does not list the third case as not statable. The following elaborates at the pins with `sorry` as the only warning:

```lean
theorem probe_seifert {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [TauCeti.Orientable (𝓡 3) M]
    (hM : TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold M)
    (ρ : Multiplicative (AddCircle (1 : ℝ)) →* TauCeti.Diff (𝓡 3) M ∞) (hρ : Continuous ρ)
    (hfix : ∀ x : M, ∃ s, ρ s x ≠ x)
    (hT : IsEmpty (M ≃ₜ AddCircle (1 : ℝ) × AddCircle (1 : ℝ) × AddCircle (1 : ℝ))) :
    Nonempty (ContinuousMap.HomotopyEquiv (pathComponent (1 : TauCeti.Diff (𝓡 3) M ∞))
      (AddCircle (1 : ℝ))) := by
  sorry
```

It is §4.3's third bullet with §1.1: an action without fixed points gives a Seifert fibration with coherently orientable fibres, and a continuous homomorphism into `Diff(M)` is a smooth action. Repair: state this case (this form or a better one), or say in the docstring why it is left out. The docstring would also name the two headline statements that really are not statable, the assembly of §8.3 and the `Isom(M) → Diff(M)` statement of §5.3, with what each lacks (Nil metrics; the geometric metric of a Seifert fibred space).

## C01 — The stability target of §6.1 does not state its hypotheses

Lines 888–893 say "under the completeness and canonical neighbourhood hypotheses of those theorems". Now that the roadmap owns the theorem, the target would carry them: both spacetimes `(ε, T)`-complete and satisfying the `ε`-canonical neighbourhood assumption at scales `(ε, 1)`, and the target of `φ` satisfying it at scales `(0, 1)` (Bamler–Kleiner 2022, Theorem 1.5; BK2022 lines 380–393).

## C02 — The `T³` Check of §7.2 points to PositiveScalarCurvature, which does not state it

Line 1005 cites "Schoen–Yau and Gromov–Lawson, PositiveScalarCurvature" for `Met_PSC(T³) = ∅`. That roadmap excludes PSC on `T²` only (its §6.4, by Gauss–Bonnet), and for `T³` the α-invariant lies in `KO₃ = 0`. Cite the two papers directly, or deduce the Check from §7.2's own statement: `T³` is aspherical, so not a connected sum of spherical space forms and copies of `S² × S¹`.

## C03 — §1.1 gives CW type for closed `M`, but §§1.3 and 4.3 use it for manifolds with boundary

§1.1 treats closed `M`, `Diff(M, A)` for closed `M`, and `Diff(Dⁿ, ∂)`. The ball bullet of §1.3 needs it for `Diff(Dⁿ)`, and §4.3 (lines 706–709) for `Diff(M, ∂M)` with `∂M ≠ ∅`, to pass from vanishing homotopy groups to contractible components. Add the case of a compact `M` with boundary to §1.1 (a neat embedding or the double gives the retraction), or say in §4.3 that it is proved there.

## C04 — §§6.2 and 7.1 name their targets by the source's numbers without stating them

§6.2 lists "Definitions 4.4, 4.16, 4.19" and §7.1 "Theorem 5.12", "Propositions 6.15 and 6.18", "Definition 7.4", "Theorem 8.1" with a phrase each, so a reader cannot tell what a continuous family of Ricci flow spacetimes, an `ℛ`-structure or a partial homotopy is, or what the deformation theorem asserts. One sentence of definition for each of the three terms, and the statement of Theorem 8.1 (its hypotheses and conclusions (a)–(d), which differ from Theorem 9.1's in (b)–(d)), would make these sections targets and not pointers.

## C05 — The classification of `κ`-solutions is cited only where it is quoted

§6.1 (line 896) owns the classification with the locator "Bamler–Kleiner 2019, Theorem 3.2, after Brendle and Bamler–Kleiner". The source proves it by reference to three other papers (BK2019 line 334), none of which is in the References. Poincare3D §4.2 does not have it either ("General three-dimensional ancient κ-solutions are treated through their structural properties"). Add the primary sources with locators.

## N01 — Three points of form

Hanner's theorem in §1.1 has no theorem number. "Nil metric" (§8.2) is used without a definition. Line 716 runs past the line limit.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.1 isometry groups, action on metrics | flat `ℝ³/ℤ³` | point group `2³·3! = 48`; `π₀ Diff(T³) = GL₃(ℤ)` infinite (GeometricTopologyPartII §8.3 at its head) | true | none |
| 2.2, 2.3, 2.4 | `T³` lattices; `S¹`; genus 2; round `S³` | lengths `2^{−1/3} ≈ 0.794` vs `1`; BK2017 Lemma 2.2 lines 272–296 gives the same equivalences | true | none |
| 1.1, `cwType_diff`, `cwType_discDiff` | `n = 2`; empty and 0-dimensional `M`; `M` with boundary | mean of `id` and `−id` has `D = 0` at centre; statement covers closed `M` only | true; scope short | C03 |
| 1.3, iff and its two corollaries | `n = 1, 3, 6` | Hatcher1983 line 1791; `n = 6`: `π₀ = ℤ/28`; frame map is `O(n+1)`-equivariant | true | none |
| 3.1 equivalent forms | Appendix forms (1), (4)–(7) | Hatcher1983 lines 1793–1854: fibrations, disjunction step and circle formula match | true | none |
| 3.2 cutting (previous R02) | three planes on a round sphere; all planes below | conditions (1)–(3) of Hatcher1983 lines 81–104, 165–171, 206–214 now stated; two halves elementary, whole sphere not | true | none |
| 3.4, `contractibleSpace_discDiff_three`, `smaleConjecture` | `π₁`, `π₃` | `π₁ O(4) = ℤ/2`, `π₃ = ℤ²`; `Diff(D⁴) → Diff(S³)` onto by Cerf plus a reflection | true | none |
| 4.1 | fibre with pseudo-Anosov monodromy; torus fibre | Hatcher1999 lines 38–63: `π₁E = π₁Diff(S) = 0`; `ℤ³` for a torus fibre | true | none |
| 4.2 cutting | fibration against source | Hatcher1999 lines 73–82: same fibration, fibre `Diff(M′ rel ∂M′)` | true | none |
| 4.3 and both Lean statements | ball, solid torus, non-Haken witness, flat `ℤ/2` manifold | closed irreducible non-Seifert: Haken or hyperbolic, `π_i = 0` either way; `s = 1/2` fixes `(0,0,z)` | true; Check false | R03, R04 |
| 5.1 | HKMR 3.9.1, 3.9.2 | HKMR lines 2154–2155, 2176–2177: both as stated | true | none |
| 5.2 least-area inputs (previous R04) | torus semi-bundle, `f = 2 − cos(πs/2)` | infimum `1`, attained only on the Klein bottle double cover; hypothesis now present | true | none |
| 5.2 bounded deviation | product metric | McCulloughSoma lines 235–248 match definition and lemma; projection 1-Lipschitz | true | none |
| 5.3 and both Lean statements | orientable and non-orientable base; `Σ(2,3,7)` | centre `ℤ` or trivial; `41/42 < 1`; Main Theorem, 9.3, 9.2 at lines 32, 107, 122 | true | none |
| 6.1 definitions, existence, uniqueness | Defs 3.1, 3.9, 3.12–3.15, 3.18; Thms 3.16, 3.17 | BK2019 lines 289–296, 407–422, 470–476, 485–515, 536–545, 559–564 match | true; carrier duplicated | R02 |
| 6.1 stability | BK2022 Thms 1.3, 1.5, 1.7, Cors 1.4, 1.6 | lines 336–344, 380–393, 412–415, 430–446: conclusions match, hypotheses not written out | true | C01 |
| 6.1 structure, extinction, Nil, almost flat | BK2017 2.15, 2.16; BK2023 2.6, 2.8, 2.9 | statements match (lines 452–513; 203–220, 307–321); proofs use extinction and long-time results nobody owns | unowned inputs | R01 |
| 6.1 `κ`-solutions | BK2019 Thm 3.2 | four cases match lines 322–332; proof is a reference, line 334 | true | C05 |
| 6.2 families | round `λ² g_{S³}` | `Ric = 2g`, so `λ² − 4t`, extinct at `λ²/4`; 12 locators present at lines 843–1242 | true | C04 |
| 7.1 | Thm 5.12, Props 6.15, 6.18, 7.5, 7.9, Lemmas 6.16, 6.20, 8.5, Defs 6.21, 7.4, Thm 8.1 | all present at BK2019 lines 1547–4231 | locators true | C04 |
| 7.2, PSC statement | `T³`; `(K, L) = (Dᵏ⁺¹, ∅)` and `L = Sᵏ` | Thm 9.1 lines 4517–4529 and Lemma 9.2 lines 4596–4606 match; PSC ⇒ connected sum not in Poincare3D | route input unowned | R01, C02 |
| 7.3, hyperbolic statement | nonorientable `M` | BK2017 Thm 1.2 line 58; §6 lines 1010–1070 match route | true; long-time input | R01 |
| 7.4, `generalizedSmaleConjecture` | `S³`, lens spaces; sign of `κ` | instance binders elaborate; `R(w,u)v = κ(⟨u,v⟩w − ⟨w,v⟩u)` is the standard sign; HKMR Table 2 lines 276–288 | true | none |
| 8.1, `S² × S¹` and `RP³ # RP³` statements | `π₀`; `LensSpace 2 ℓ` | Hatcher2003 lines 9–30, conditions (1)–(5) lines 46–63; `(ℤ/2)³`; `O(1) × O(3)` has 4 components | true | none |
| 8.2 Nil (previous R03) | `H(ℝ)/H(ℤ)`; nonorientable case | "not Haken" now present; `Isom(Nil)` preserves orientation, so no nonorientable case | true | R01 |
| 8.3 assembly | eight geometries | spherical, hyperbolic → 1; `S² × S¹` → 2; non-Haken Nil → 3; small Seifert → 4; rest Haken → 5 | exhaustive | none |

- Source locators checked against the text: about 100, in Hatcher 1983, 1999, 2003, McCullough–Soma, Hong–Kalliongis–McCullough–Rubinstein, Bamler–Kleiner 2017, 2019, 2022, 2023 and Kleiner–Lott.
- Library declarations opened at the pin: `IsConnectedSumOf` (`Geometry/Manifold/ConnectedSum/Prime.lean`), `LensSpace.instChartedSpace`, both Haken predicates (`Geometry/Manifold/Haken.lean`), `HasGeometricStructure`, `IsSeifertFibration`, `IsConstantCurvatureTensor`, `Isom`.
- Cross-roadmap citations resolved: Poincare3D §§3.2, 4.1, 4.2, 11.2, Layers 12–13; RicciFlow Layer 3, §7.1; PositiveScalarCurvature §§1.1, 1.2, 2.1, 6.4; GeometricTopologyPartII §§1.1, 8.3, Layer 10 and CerfTheory §§5.2, 6.2 at their open heads. Two fail (R01, C02).
- Elaboration: `Suggested.lean` gives thirteen `sorry` warnings and nothing else; the sixteen elaborated types match their README statements and no binder is lost.
- One-tactic probe: `infer_instance`, `rfl`, `simp` and `constructor <;> simp` close none of the thirteen sorried statements; the three proved corollaries are marked as checks.
- Dependency check: `depcheck: 51 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Title and description agree with the head.
- Previous findings (review at 4931d34): R01 repaired ("singular Ricci flows … (Layer 6)" in the scope; see R01 and R02 here for what ownership now needs); R02 repaired (§3.2 states elementary surfaces, primitive spheres and Propositions 1.1, 1.2); R03 repaired ("that is not Haken"); R04 repaired ("that bounds no twisted I-bundle over a Klein bottle"); R05 repaired (the Check is gone); C01–C04 and N01 repaired.

Downstream use: Smale conjecture (§3.4; `contractibleSpace_discDiff_three`, `smaleConjecture`), 5 clauses: `O(4)` → Mathlib `Matrix.orthogonalGroup`; `Diff(S³)` → `TauCeti.Diff`; the inclusion → `TauCeti.continuousOrthogonalToDiffSphere`; homotopy equivalence of that map → `TauCeti.SmaleConjecture`; `Diff(D³, ∂)` → `TauCeti.DiscDiff 3`. Route §§3.1–3.3.

Downstream use: generalized Smale conjecture (§7.4; `generalizedSmaleConjecture`), 7 clauses: closed connected 3-manifold → Mathlib instances; `g` → `RiemannianBundle` with `IsContMDiffRiemannianBundle`; curvature `κ` → `IsConstantCurvatureTensor`; `κ ≠ 0` → hypothesis; `Isom(M, g)` → `TauCeti.Isom`; inclusion → `RiemannianIsometry.toDiff`; homotopy equivalence → `ContinuousMap.HomotopyEquiv`. Route: §§7.2, 7.3, whose inputs from long-time Ricci flow have no provider (R01).

Downstream use: classification for prime manifolds (§8.3), 6 clauses: geometrization → `TauCeti.GeometrizationConjecture`; constant curvature → §7.4; `S² × S¹` → §8.1; non-Haken Nil → §8.2; small Seifert → §5.3; Haken → §4.3 with GeometricTopologyPartII §8.3 (its Seifert case not in Lean, R04).

Overlap check: read CerfTheory, GeometricTopologyPartII, GeometricTopology (main), Poincare3D, TeichmullerGeometry; the spacetime carrier is Poincare3D §3.2's and is defined again here (R02); Cerf's theorem is CerfTheory's, the statement of the Smale conjecture GeometricTopology §3.4's and its proof this roadmap's, Waldhausen, developing maps and lens spaces GeometricTopologyPartII's; no other roadmap, on main or open, mentions singular Ricci flows.

Source independence: 12 passages compared with 9 sources, none shared; largest share Bamler–Kleiner 2019, about 50 of about 160 locators; contents compared with Bamler–Kleiner 2019: independent (§§6.1, 6.2, 7.1, 7.2 follow its §§3, 4, 5–8, 9 in an order the *Needs:* lines force; 6.1 also carries four other papers, 7.1 bundles four sections), and with Hatcher 1983: independent (Layer 3 opens with the Appendix and bundles §§1–4 and §§5–13).

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023; Layer 6 is Kleiner–Lott 2017 and Bamler–Kleiner 2022. Rests on the README's overview and on the introductions of those papers, which I read.

## Not verifiable

- Freedman–Hass–Scott 1983 (§5.2): paywalled; not read. The hypothesis added to the first input rests on the computed example of the Check.
- Soma 2006, Lemma 2.1 (§5.2): paywalled; not read.
- Dugundji 1951, Hanner 1951, Hirsch (§1.1): not readable from a legal place.
- de Rham 1950, Milnor 1966, Weil 1964, Raghunathan, Grove–Karcher 1973 (§§2.2, 2.3): not read in this round.
- Hatcher 1976, Laudenbach–Zambrano 1979, Ivanov 1979 (§§3.1, 4.3): not read; Hatcher 1983 and 1999 state what they are cited for.
- Brendle's classification, Colding–Minicozzi, Perelman and Bamler's long-time papers (R01, C05): not opened; cited here only as the sources name them.

## Source issues

- **Error** in BK2023 at Theorem 1.1, p. 1 (arXiv v2): the source says the inclusion of the isometry group is a homotopy equivalence for every compact connected manifold modelled on Nil; it should be for non-Haken ones, as the abstract and Lemmas 2.4 and 2.5 assume; affects a stated result.
- **Misprint** in Hatcher1999 at the proof of Theorem 2, case (iii), p. 3: the source says a nontrivial monodromy of finite order has no real eigenvalues; it should be that it has no eigenvalue 1, since minus the identity has eigenvalue −1; affects nothing.
- **Misprint** in BK2017 at the proof of Lemma 2.1, p. 7 (arXiv v1): the source ends the lifting argument by saying that assertion (a) holds; it should be assertion (b); affects nothing.

## For the human reviewers

- none
