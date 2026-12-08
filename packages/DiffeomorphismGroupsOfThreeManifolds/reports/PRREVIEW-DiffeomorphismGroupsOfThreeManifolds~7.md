# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 1557e7a)

**Verdict:** accepted

**Summary.** Accepted: no finding. Layer 6 is now an interface to the SingularRicciFlows roadmap, and every section and item it cites there exists at that roadmap's open head and states what is consumed; the mathematics of the other layers, recomputed, stands, and the sampled locators match their sources. There are five small corrections (the CW type of `Met_CC(M)` for quotients of the cylinder, which the route of §7.2 uses and nothing provides, is the one that touches the mathematics) and five format notes, none blocking. Nothing is left for a human to decide beyond the final approval; Hatcher's 1983 and 2003 papers could not be read from a legal place.

## C01 — The route of §7.2 ends with a null-homotopy in `Met_CC(M)`, and contractibility then needs the CW type of `Met_CC(M)`, which no section provides when `M` is a quotient of the cylinder

An implementer of "`Met_CC(M)` is empty or contractible" (§7.2, line 981) reaches weak contractibility by the route of lines 986–992 and cannot conclude. For `Met_PSC` the route says where CW type comes from ("weak contractibility and CW type (§2.1)"); for `Met_CC` it says nothing. When `M` is a spherical space form, `Met_CC(M) = Met_1(M)` and §2.3 gives a metric ANR. When `M` is `S² × S¹` or `RP³ # RP³`, `Met_CC(M)` is not one `Diff(M)`-orbit (the length of the circle factor and the twist vary), so §2.3 does not apply. The source closes the step by a citation: its proof of Theorem 1.2 ends by saying that `Met_CC(M)` has the homotopy type of a CW complex, with a reference to Hong–Kalliongis–McCullough–Rubinstein, §2.1 (BK2019 line 4703), which is the general statement about Fréchet manifolds.

Either add to §7.2 the statement that `Met_CC(M)` is a metric ANR for quotients of the round cylinder, with its route (a Fréchet manifold structure, by local sections as in §2.3 with the extra parameters), or state the cylinder case as weak contractibility. Nothing downstream changes: §7.4 uses only `Met_1`, and §8.1 reaches `RP³ # RP³` by another route.

## C02 — The supplier contracts and the references still describe Layer 6 as it was before it became an interface

A reader who follows "From TauCetiRoadmap.RicciFlow: Layer 3 (maximal Ricci flows on closed manifolds, Shi's derivative estimates, continuation)" (line 1297) into the layers finds no section that cites RicciFlow: the only other occurrence is in "Scope and ownership". In the references, Perelman 2003a and 2003b, Colding–Minicozzi, Kleiner–Lott 2008, Bamler 2018, Brendle 2020 and 2019, the rotational symmetry paper, Kleiner–Lott 2017 and Bamler–Kleiner 2022 are each given "cited as …" with locators, and no layer cites any of them; the Bamler–Kleiner 2019 entry lists Definitions 3.1, 3.9, 3.12–3.14, 3.18, 4.4, 4.16, 4.19, 4.30, Theorems 3.16, 3.17, 3.28, 3.30, 3.31, Lemmas 4.20, 4.33–4.35 and Corollary 4.24, the 2017 entry Theorems 2.15–2.16 and the 2023 entry Theorems 2.6 and 2.8, which the text no longer cites either.

Drop the RicciFlow contract (or cite RicciFlow Layer 3 in the section that uses it, if one does), and reduce the reference entries to the locators the layers cite; the works that only SingularRicciFlows cites can go, or be kept as background without "cited as".

## C03 — The route of §8.2 lists Lemmas 2.7 and 2.9 of Bamler–Kleiner 2023 as its own steps, while §6.1 and the contracts give both to SingularRicciFlows

In "large-diameter behaviour is excluded (Lemma 2.7), curvature and time estimates for Ricci flow from almost-flat initial data (Lemma 2.9)" (lines 1105–1107) an implementer cannot tell that these two are consumed: §6.1 names Lemma 2.9 under SingularRicciFlows §7.1, the supplier contract names Lemma 2.7 under its §7.3, and SingularRicciFlows §7.3 proves the exclusion of the torus-fibred alternative in the route of its item 6. Add "(SingularRicciFlows §7.3)" and "(SingularRicciFlows §7.1)" to the two clauses, so that the route's own steps are Lemmas 2.4, 2.5, 2.13 and 3.1–3.2.

## C04 — The finite-dimensional corollary of Hanner's theorem in §1.1 is what FourManifolds asks GeometricTopology to provide (raised in the previous review, unchanged)

§1.1 (lines 152–156) deduces that "every finite-dimensional manifold and every compact Lie group, is a metric ANR and has CW type"; FourManifolds, on main, states the same as "What GeometricTopology must provide (gap:top-manifold-cw-type)". GeometricTopology does not state it, on main or at its open heads, so there is one statement today and there would be two once it does. Say in "Scope and ownership" which roadmap owns the finite-dimensional case.

## C05 — The docstring of the sphere–disc equivalence asserts the splitting `Diff(Sⁿ⁺¹) ≃ O(n + 2) × Diff(Dⁿ⁺¹, ∂)`, which the statement does not contain and which is statable (raised in the previous review, unchanged)

`isHomotopyEquiv_orthogonalToDiffSphere_iff_contractibleSpace_discDiff` states only the "if and only if"; its docstring adds the splitting "compatibly with the inclusion of `O(n + 2)`". The bare splitting elaborates at the pins with `sorry` as its only warning:

```lean
theorem probe_splitting (n : ℕ) :
    Nonempty (ContinuousMap.HomotopyEquiv
      (Matrix.orthogonalGroup (Fin (n + 2)) ℝ × TauCeti.DiscDiff (n + 1))
      (TauCeti.Diff (𝓡 (n + 1)) (sphere (0 : EuclideanSpace ℝ (Fin (n + 2))) 1) ∞)) := by
  sorry
```

Would you state it beside the "if and only if", or reword the docstring so that it describes the route and not a second conclusion?

## N01 — The *Needs:* line of §7.1 omits two sections its deformation theorem uses

The proof of Theorem 8.1 takes the uniform extinction time from Theorem 3.30 and the preservation of positive scalar curvature from Theorem 3.28 (BK2019 lines 4155–4157): SingularRicciFlows §7.3 item 7 and §4.1. Line 964 lists §§1.4, 2.2, 4.3 and 6.2 only.

## N02 — §5.2 cites RiemannianGeometry/MinimalSurfaces MS5 and MS7, which the Layer 5 Dependencies and the supplier contracts do not list

Unchanged since the previous review; add them to both, so that the contracts are the complete list.

## N03 — Hanner's theorem in §1.1 has no theorem number

Line 153 gives the journal and year only; the other targets of §1.1 carry a theorem number. Unchanged.

## N04 — In §8.1 the bicollar is `S² × [−1, 1]` and its slices are written `{x} × S²`

Lines 1066–1068 and 1073; `S² × {x}` matches the bicollar and `S² × S¹` as written. Unchanged.

## N05 — One line of the module docstring of `Suggested.lean` is 114 characters long

The line beginning "SingularRicciFlows roadmap, which need Ricci flow spacetimes" (line 54); rewrap it under 100.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 CW type; `cwType_diff`, `cwType_discDiff` | `n = 1, 2`; `v` on `Dⁿ`; `M` with boundary | `n = 2`: mean of `id` and rotation by `π` has `D = 0` at the centre; degree `0` outside `Dⁿ`, `1` inside, interior point cannot map to `∂` | true; Dugundji, Hanner, Hirsch not readable | C04, N03 |
| 1.3 splitting and iff | `n = 1, 6`; Lean `n = 0` | `Diff(S¹) ≃ O(2)`; `π₀ Diff⁺(S⁶) = ℤ/28`; Gram–Schmidt frame of `A ∘ f` is `A` times that of `f`; splitting elaborates | true; Hatcher 1983 not readable | C05 |
| 2.1 action, isometry groups | flat `ℝ³/ℤ³` | point group `2³ · 3! = 48`; `GL₃(ℤ)` infinite | true | none |
| 2.2 uniqueness | `T³`; genus two; `L(5,1)`, `L(5,2)`; `S¹` | lengths `2^{−1/3} ≈ 0.794` vs `1`; `6g − 6 = 6`; `2 ≢ ±1 mod 5`; circles of length 1, 2 | true | none |
| 2.4 metric form | BK2017 Lemma 2.2; `S²` | BK2017 lines 272–296: fibration, CW type, four equivalent statements for `k = ±1`; `Met_1(S²) ≅ Diff(S²)/O(3)` | true | none |
| 3.1 equivalent forms | (5) ⇔ (6); `k = 1` | `O(4)/O(2)` of dimension 5, `O(4)/(O(2) × O(2))` of dimension 4; `π₁`-surjectivity ⇔ `π₀ Diff(D³, ∂) = 0` since `Emb⁺(D³, ℝ³) ≃ SO(3)` is connected | true; source not readable | none |
| 3.2 cutting | round sphere, three planes | two halves elementary; vertical line meets the uncut sphere in 2 points, not connected | consistent; source not readable | none |
| 3.4 `contractibleSpace_discDiff_three`, `smaleConjecture` | `π₁`, `π₃`; `Diff(D⁴)` | `π₁ O(4) = ℤ/2`, `π₃ O(4) = ℤ²`; `A ∘ f` restricts to `A` on `S³`, map of fibrations over `O(4) ≃ Diff(S³)` | true | none |
| 4.1 incompressible surfaces | Hatcher1999 Theorem 1; pseudo-Anosov fibre | lines 38–63 match (a), (b) and the three cases of `π₁ E`; `π₁ Diff(S) = 0` in genus 2, so `π₁ E = 0`, `π₁ Ê = ℤ` | true | none |
| 4.3 and four Lean statements | Hatcher1999 Theorem 2; trivial `ρ`; flat `ℤ/2` manifold | lines 65–110 match; trivial `ρ` fixes every point, so `hS` is not vacuous; `s = 1/2` fixes 4 orbits, action not free, no fixed point | true | none |
| 5.1 fibre-preserving | HKMR2012 Theorems 3.9.1, 3.9.2 | lines 2154–2155: identity components, Haken Seifert fibred; line 2176: components of the space of fiberings | true | none |
| 5.2 bounded deviation | McCulloughSoma2013 Lemma 2.1; Klein bottle example | lines 230–248, 249–293 match; involution free (`x + 1/2`), `det = +1`; `f(0) = 1`, `f(1) = 2`, areas `f(s)² → 1`, value 1 only on the double cover | true | N02 |
| 5.3 and two Lean statements | Main Theorem, Theorem 9.3, Corollary 9.2; `Σ(2,3,7)` | lines 32–34, 107–110, 122–123 match; `1/2 + 1/3 + 1/7 = 41/42 < 1` | true | none |
| 6.1 interface | SingularRicciFlows §§1.1–1.4, Layer 2, §3.3, Layer 4, §5.3, §7.1, §7.2 item 1, §7.3 items 1–7; BK2019 | every cited section and item exists there with the statement named; Definition 3.15, Theorems 3.2, 3.3, Lemmas 3.4, 3.8, 3.27, 3.32 at BK2019 lines 509, 322, 337, 344, 384, 662, 731 | true | none |
| 6.2 families | SingularRicciFlows §§6.1–6.2; round `λ² g_{S³}` | BK2019 lines 843–859 (Theorems 4.1–4.3); `Ric = 2g` gives `λ² − 4t`, extinct at `λ²/4` | true | none |
| 7.1 deformation theorem | BK2019 Theorem 8.1, Definition 7.1 | lines 4141–4150: (a)–(d) as stated; line 3231: CC-metric means homothetic to a quotient; proof uses Theorems 3.28, 3.30 | true | N01 |
| 7.2 PSC and CC metrics; `isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics` | Theorem 9.1; `T³`; round `S³` in Lemma 9.2 | lines 4517–4529 match; `ℤ³` not a free product of cyclic groups; `F(c) = √(1 + |c|²) · vol`, minimum at `c = 0`, so `φ = 0` | true; CW type of `Met_CC` on cylinder quotients unprovided | C01 |
| 7.3 hyperbolic metrics; `isEmpty_or_contractibleSpace_hyperbolicMetrics` | BK2017 Theorem 1.2, §6, Lemma 6.1, Proposition 4.1, Lemmas 4.3, 2.1 | lines 58–61, 1002–1070, 751–759, 800–812, 245–254 match, with the two-sided `RP²` argument at 1063–1067 | true | none |
| 7.4 `generalizedSmaleConjecture` | spherical space form; `κ > 0` without orientability | `Met_CC = Met_1` there; an element of `O(4)` with `det = −1` has eigenvalue `+1`, a fixed point; BK2019 line 56 | true | none |
| 8.1 `S² × S¹`, `RP³ # RP³` | `π₀`; `ΩSO(3)` | `(ℤ/2)³`; `2 · 2 = 4` components; `ΩSO(3) ≃ ℤ/2 × ΩS³`, homology in every even degree; BK2019 lines 114–119 | true; Hatcher 2003 not readable | N04 |
| 8.2 Nil | BK2023 Theorem 1.1, §2.1, Lemmas 2.4–2.13, 3.1–3.2; `H(ℝ)/H(ℤ)` | lines 23–25, 104–106 (`g = λ² φ* g_Nil`), 128, 167, 273, 314, 379, 467, 487; `Out` onto `GL₂(ℤ)`, infinite | true | C03 |
| 8.3 assembly | eight geometries; nontrivial JSJ | spherical, hyperbolic → 1; `S² × S¹` → 2; non-Haken Nil → 3; non-Haken `ℍ² × ℝ`, `SL₂~` → 4; an incompressible torus, Euclidean, Sol and the rest → 5 | exhaustive | none |

- Source locators checked against the text in this round: about 55, in Bamler–Kleiner 2017, 2019 and 2023, Hatcher 1999, McCullough–Soma and Hong–Kalliongis–McCullough–Rubinstein.
- Library declarations opened at the pin: `TauCeti.IsConnectedSumOf` (`TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`, its smoothness argument is in `ℕ∞`, so `⊤` is `C^∞`), `TauCeti.MostowRigidity`, `TauCeti.GeometrizationConjecture`, `TauCeti.CerfTheorem`, `TauCeti.SmaleConjecture.cerfTheorem`, `TauCeti.IsSeifertFibered`, `TauCeti.ModelGeometry`, `TauCeti.degreeAtRegularValue`, `ContMDiffMap.manifoldWeakWhitneyTopology`, `TauCeti.RiemannianIsometry.isEmbedding_toDiffeomorph`; all exist.
- Cross-roadmap citations resolved: SingularRicciFlows (every section and item of §§6.1–6.2, the *Needs:* lines of §§7.1–7.3, 8.2 and the contract) and GeometricTopologyPartII §§1.1 (items 2 and 4), 1.3, 8.3, Layer 10 step 5, at their open heads; CerfTheory §§5.2, 5.3, 6.1, 6.2; GeometricTopology §§1.1, 1.3–1.5, 3.1–3.4, 7.2, 8.1–8.4, 8.6; PositiveScalarCurvature §§1.1, 1.2, 2.1, Layer 3; AlgebraicTopology §8.11a; RiemannianGeometry/MinimalSurfaces MS5; FourManifolds' contract on GeometricTopology. All resolve.
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else; the eighteen elaborated types match their README statements, and the section binders (`ConnectedSpace`, `Orientable`, `T2Space`, `CompactSpace`) are present where the statements need them.
- One-tactic probe: `infer_instance`, `rfl`, `simp`, `constructor <;> simp` and `exact?` close none of the fifteen sorried statements; the three proved corollaries are marked as checks.
- Dependency check: `depcheck: 45 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Title and description agree with the head: a new roadmap, with Layers 7–8 consuming singular Ricci flows from SingularRicciFlows through Layer 6.
- Previous review (at 4846a40, no findings): C01 and N01 there are settled by the move of the extinction and long-time results to SingularRicciFlows, whose §7.2 item 2 names Poincare3D Layers 9–11 and whose items 3 and 5 name Bamler's papers; C02 and C03 there are not repaired (C04, C05 here); N02–N04 there are not repaired (N02–N04 here).

Downstream use: Smale conjecture (§3.4; `contractibleSpace_discDiff_three`, `smaleConjecture`), 5 clauses: `O(4)` → Mathlib `Matrix.orthogonalGroup`; `Diff(S³)` → `TauCeti.Diff`; the inclusion → `TauCeti.continuousOrthogonalToDiffSphere`; homotopy equivalence of that map → `TauCeti.SmaleConjecture`; `Diff(D³, ∂)` → `TauCeti.DiscDiff 3`. Route §§3.1–3.3.

Downstream use: generalized Smale conjecture (§7.4; `generalizedSmaleConjecture`), 7 clauses: closed connected 3-manifold → Mathlib instances; `g` → `RiemannianBundle` with `IsContMDiffRiemannianBundle`; curvature `κ` → `IsConstantCurvatureTensor`; `κ ≠ 0` → hypothesis; `Isom(M, g)` → `TauCeti.Isom`; inclusion → `RiemannianIsometry.toDiff`; homotopy equivalence → `ContinuousMap.HomotopyEquiv`. Route: §§7.2, 7.3 on SingularRicciFlows Layers 1–7 through §6.1.

Downstream use: classification for prime manifolds (§8.3), 6 clauses: geometrization → `TauCeti.GeometrizationConjecture`; constant curvature → §7.4; `S² × S¹` → §8.1; non-Haken Nil with a Nil metric → §8.2; small Seifert → §5.3; Haken → §4.3 with GeometricTopologyPartII §8.3. Not statable at the pins (Nil metrics), as the module docstring says.

Overlap check: read SingularRicciFlows, GeometricTopologyPartII, GeometricTopology, CerfTheory, Poincare3D, and FourManifolds for Hanner's theorem; singular Ricci flows, their families and the long-time theorems are SingularRicciFlows' and are cited by section, and it lists rounding, partial homotopies and spaces of metrics as this roadmap's; Lemmas 2.7 and 2.9 of Bamler–Kleiner 2023 are SingularRicciFlows' and should be marked so in §8.2 (C03); the CW type of finite-dimensional manifolds is assigned to GeometricTopology by FourManifolds and also deduced here (C04); Cerf's theorem is CerfTheory's, the statement of the Smale conjecture GeometricTopology §3.4's and its proof this roadmap's; no other roadmap, on main or open, states the Hatcher–Ivanov theorem, McCullough–Soma's theorem or the generalized Smale conjecture.

Source independence: 12 passages compared with 6 sources, none shared beyond what the mathematics forces; largest share Bamler–Kleiner 2019, about 34 of about 100 locators; contents compared with Bamler–Kleiner 2019: independent (§7.1 bundles its §§5–8 and §7.2 is its §9, in the order the *Needs:* lines force; its §§3–4 are consumed from SingularRicciFlows; Layers 1–5 and 8 rest on other sources). Hatcher 1983 and 2003 could not be read.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): not in the sources cache; five addresses tried on the author's page returned "not found".
- Freedman–Hass–Scott 1983 and Soma 2006 (§5.2): paywalled; not read.
- Dugundji 1951, Hanner 1951, Hirsch, Palais 1966 (§1.1): not readable from a legal place.
- Milnor 1966, Weil 1964, Raghunathan, Grove–Karcher 1973 (§§2.2, 2.3): not read; de Rham 1950 was not re-read in this round.
- Hatcher 1976, Laudenbach–Zambrano 1979, Ivanov 1979 and 1984, Gabai 2001 (§§3.1, 4.3, 7.3): not read; Hatcher 1999 states what the first three are cited for.

## Source issues

- **Error** in BK2023 at Theorem 1.1, p. 1 (arXiv v2): the source says the inclusion of the isometry group is a homotopy equivalence for every compact connected manifold modelled on Nil; it should be for non-Haken ones, as the abstract and Lemmas 2.4, 2.5 and 2.7 assume; affects a stated result.
- **Gap** in BK2023 at Theorem 2.6(4), p. 5 (arXiv v2): the source says the flow of any manifold modelled on Nil is eventually non-singular and almost flat; it should assume the manifold is not Haken, as Lemma 2.7, used in its proof, does; affects the proof.
- **Misprint** in BK2023 at the proof of Lemma 3.1, p. 12 (arXiv v2): the source says the singular Ricci flow has time-`t` slice the given manifold; it should be the time-zero slice; affects nothing.
- **Misprint** in BK2019 at the proof of Theorem 3.30, p. 17 (arXiv v1): the source refers to part (b) of Theorem 2.16 of the 2017 paper; it should be part (3), that theorem having parts (1)–(5); affects nothing.
- **Misprint** in BK2017 at the proof of Lemma 2.1, p. 7 (arXiv v1): the source concludes twice that assertion (a) holds; the second conclusion should be assertion (b), the lifting statement; affects nothing.
- **Misprint** in BK2017 at §6, p. 27 (arXiv v1): the source says the two metrics on the double cover are the pullbacks of the given metric and of a metric on the cover; it should be of the given metric and of the hyperbolic metric of the base; affects nothing.
- **Misprint** in Hatcher1999 at the proof of Theorem 2, case (iii), p. 3: the source says a nontrivial monodromy of finite order has no real eigenvalues; it should be that it has no eigenvalue 1, since minus the identity has eigenvalue −1; affects nothing.

## For the human reviewers

- none
