# Review of GraphManifolds (pull request #3772 at 96fb9d7)

**Verdict:** needs changes

**Summary.** The verdict is needs changes. The main problem is the graph-manifold decomposition of 4.1 and `Suggested.lean`. It lets two Seifert pieces meet in any part of their boundaries, so every closed orientable 3-manifold counts as a graph manifold, and the JSJ characterization, the only headline stated in Lean, is false for closed hyperbolic manifolds. The relative Euler number is a `sorry`'d definition whose type does not mention the manifold's boundary tori. The other blocking points are a supply cycle with GeometricTopologyPartII; the topological gluing, which this roadmap and GraphsOfSpaces both claim to own; an unowned comparison between Seifert interiors and compact pieces, which 6.1 needs; Waldhausen's uniqueness theorem, which can be stated at the pins but is absent from the Lean file; a missing orientation hypothesis in 3.4; and a sign error in the cable-space Check. There are also nine small corrections and two format notes. The human reviewers decide only about sources that could not be read, Neumann (1981) above all.

## R01 (P1) — The decomposition of 4.1 lets pieces meet in any part of their boundaries, so every closed orientable 3-manifold is a graph manifold and the JSJ characterization in `Suggested.lean` is false

Every statement of Layers 4–6 is about `IsGraphManifold`. As defined, it holds for every closed orientable 3-manifold. This falsifies the headline `isGraphManifold_iff_of_isJSJDecomposition`, the first claim of 4.1 that "two pieces meet in a union of whole boundary tori of both" (README lines 458–459), and the Check *Hyperbolic* of 6.1 (line 650).

The only contact condition is the field `range_inter_range_subset` (`Suggested.lean` lines 172–173). It asks that two images meet inside the boundary of each piece. Here is a witness. A genus-two handlebody is two solid tori sharing one disc in their boundaries. It satisfies every field, and the two pieces share no boundary torus. More generally, a genus-`g` Heegaard splitting cuts any closed orientable `M` into `2g` solid tori. Any two of them meet in a disc or in a subsurface of the Heegaard surface, always in the boundary of both. Solid tori are compact, connected and Seifert fibred (`TauCeti.SolidTorus.isSeifertFibration_fiberSetoid` with `p = 0`, `q = 1`, then `Homeomorph.isSeifertFibered_iff`). Now take a closed hyperbolic `M`, such as the Weeks manifold. It is atoroidal, so the empty family is a JSJ decomposition (`TauCeti.isJSJDecomposition_of_isEmpty`). With `n = 0` the right-hand side of the theorem becomes `IsSeifertFibered M`, which is false, while the left-hand side holds by the decomposition above.

Smallest change, either of the following:

- Add a field requiring, for `i ≠ j`, that the intersection of the two images be a union of images of connected components of `(𝓡∂ 3).boundary (piece i)`, each homeomorphic to a torus. By symmetry the same then holds for piece `j`.
- Define `IsGraphManifold` as Convention 11 does: a finite family of disjoint locally flat tori whose complementary components are Seifert fibred, in the shape of `TauCeti.IsTorusDecomposition`.

## R02 (P1) — `relEulerNumber` is a `sorry`'d definition whose type does not tie the boundary tori or the sections to the manifold

A roadmap's acceptance test may not contain `sorry`'d data, and this declaration is also vacuous as a signature. The definition at `Suggested.lean` lines 214–217 has body `sorry`. Its type takes an arbitrary family `T : β → BoundaryTorus` and arbitrary slopes on it. `TauCeti.BoundaryTorus` (`TauCeti/LowDimTopology/DehnSurgery/Slope.lean`) is an abstract torus with no map to `M`. The type has no orientation and no condition that a slope meets the fibre once. So no value is wrong for it, and no theorem in the file uses it.

Smallest change: delete it. The module docstring would then say that the relative Euler number, and with it the change-of-section, filling, homology and additivity theorems of 2.4–2.5, cannot be stated at the pins. The missing ingredient is the boundary tori of `M` as oriented boundary tori with their fibre slopes. Alternatively, give the definition a real body on carriers that exist.

## R03 (P2) — The roadmap and GeometricTopologyPartII supply each other, so neither can merge first

The *Needs:* line of 6.1 (line 653) and the supplier contracts (lines 789–793) take GeometricTopologyPartII §§8.1–8.2 as a supplier. At its open head, GeometricTopologyPartII takes this roadmap's §§3.2 and 5.1–5.6 as suppliers: in its 8.2 Check, in the *Needs:* of its 12.2, and in its "From the GraphManifolds roadmap" contract. A supply cycle leaves no merge order. The dependency check reports this cycle, and a third roadmap, TanglesLongKnotsAndSatellites, also lies on a cycle through the two.

The repair must be made on this side. 6.1 and 6.2 use only the JSJ theorem, and GeometricTopology 8.5 and 8.5.1 already state it on main. One way: state 6.1 and 6.2 under the hypothesis `TauCeti.JSJTheorem`, as Tau Ceti's own `TauCeti.JSJTheorem.exists_isJSJDecomposition` is stated. Then cite GeometricTopology 8.5 and 8.5.1 alone, and remove GeometricTopologyPartII from the *Needs:* line and the supplier contracts. It would then appear only in *Scope and ownership*, as the roadmap that proves the JSJ theorems and owns four-dimensional plumbing.

## R04 (P2) — The topological gluing along boundary tori is owned both here and by GraphsOfSpaces §6.2

Section 1.3 (lines 172–177) defines `M ∪_φ N` and `M / φ` as quotients and proves that the seam is bicollared, and *Scope and ownership* (lines 691–692) claims "the topological gluing of 3-manifolds along boundary tori". At its open head, GraphsOfSpaces §6.2 defines the same quotients for collared maps, `glueAlong` and `selfGlue`, and proves that the seam is bicollared. Its scope claims "topological gluing along collared pieces". Section 1.3 itself says those gluings "are these quotients". One object should have one owner, and GraphsOfSpaces is the supplier.

Smallest change: define `M ∪_φ N` as GraphsOfSpaces §6.2's gluing of the inclusion of `T` with the inclusion of `T'` composed with `φ`, collared by Brown's theorem, and `M / φ` as its self-gluing. Take the bicollared seam from there. Keep here the charts, the boundary, the invariance under isotopy and the orientations. Then list the quotient and the seam as GraphsOfSpaces' in *Scope and ownership*.

## R05 (P2) — Nothing relates a Seifert fibration of a JSJ component's interior to one of the compact piece, and 6.1 needs both directions

Without this comparison the 6.1 statement cannot be proved from the plan. `IsGraphManifold` is built from compact pieces with boundary. The right-hand side of `isGraphManifold_iff_of_isJSJDecomposition` (lines 201–202) asks instead that the open components of the complement of the tori be Seifert fibred, following `TauCeti.IsTorusDecomposition`. The direction "every JSJ component is Seifert fibred, so `M` is a graph manifold" therefore needs this statement: if the interior of a compact piece `N` with torus boundary is Seifert fibred in Tau Ceti's sense, then so is `N`. The other direction needs the converse.

Neither this README, nor GeometricTopology 8.4, 8.5 or 8.5.1 on main, nor GeometricTopologyPartII 8.1–8.2 at its head states the comparison. GeometricTopology 8.5.1 and GeometricTopologyPartII 8.2 relate interiors to compact cores only for `TauCeti.IsAtoroidal` and `TauCeti.IsPeripheralTorus`.

Smallest change: add a target, in 2.1 or 6.1, saying that a compact 3-manifold with nonempty torus boundary is Seifert fibred exactly when its interior is. Give it a route and add it to the *Needs:* line of 6.1. Alternatively, cite a roadmap that owns it.

## R06 (P2) — Waldhausen's uniqueness of the minimal decomposition is a headline that can be stated at the pins, but `Suggested.lean` neither states it nor names it as not statable

The Summary lists this theorem among the headlines (lines 26–27). The module docstring (lines 39–42) excludes only statements about the gluing of 1.3 and the plumbed manifold `M(Γ)`. Uniqueness up to isotopy involves neither: it is about tori in `M`, exactly like `TauCeti.JSJTheorem`.

The following statement elaborates against the file and the pins, with `sorry` as its only warning:

```lean
structure IsGraphTorusFamily {M : Type*} [TopologicalSpace M] {ι : Type*}
    (T : ι → C(Circle × Circle, M)) : Prop where
  finite : Finite ι
  isLocallyFlat (i : ι) : IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ (T i)
  isIncompressible (i : ι) : IsIncompressible (T i)
  pairwise_disjoint : Pairwise (Disjoint on fun i ↦ range (T i))
  isSeifertFibered (x : M) (hx : x ∉ ⋃ i, range (T i)) (U : Opens M)
    (hU : (U : Set M) = connectedComponentIn (⋃ i, range (T i))ᶜ x) : IsSeifertFibered U
-- closed orientable irreducible M as in `TauCeti.JSJTheorem`; T, T' minimal such families:
--   ∃ Φ : AmbientIsotopy M, Φ.final '' ⋃ i, range (T i) = ⋃ j, range (T' j)
```

Smallest change: state it in this form, with a minimality hypothesis as in `TauCeti.IsJSJDecomposition`, or say in the docstring why it cannot be stated.

## R07 (P2) — Section 3.4 claims that the mapping torus of every periodic surface homeomorphism is Seifert fibred by its suspended orbits, which fails for orientation-reversing maps under Tau Ceti's definition

The roadmap's Seifert fibrations are Tau Ceti's (Convention 1), and their only local models are the fibred solid tori `V(p, q)`. Every chart of `TauCeti.IsSeifertFibration` therefore has an orientable saturated source.

Take the reflection `(x, y) ↦ (x, ȳ)` of `S¹ × S¹`, of period two. It fixes the two circles `y = ±1`. In its mapping torus, the suspended orbit through a fixed point is a circle along which the local orientation reverses. That orbit has no orientable saturated neighbourhood, so the decomposition into suspended orbits is not a Seifert fibration in this sense. The target at lines 436–438 asserts that it is.

Smallest change: add the hypothesis "orientation-preserving homeomorphism of a compact orientable surface" (equivalently, an orientable mapping torus).

## R08 (P2) — The Check on `C(1, 2)` in 3.2 gives `σ · σ' = 1`; the value is `−1`

The Check (lines 403–404) says it matches 2.4, but with the value it states it contradicts 2.4. Its sections are `σ = μ + λ` and `σ' = −λ`, with fibre `h = μ + 2λ` and `μ · λ = 1` (Convention 3). Then `σ · σ' = −(μ · λ) = −1`, and `σ' = σ − h`. With the stated value, 2.4's rule `e(σ') = e(σ) + σ · σ'` would give `3/2`. With the correct value it gives `1/2 − 1 = −1/2`, which agrees with the Check's own value of `e`.

Smallest change: write "`σ · σ' = −1`, so `e(σ') = e(σ) − 1`".

## C01 — Most of `Suggested.lean` restates README Checks or holds by computation, and the definitions behind them serve no headline

Taken as targets, these ask an implementer for nothing:

- `torusIntersection_swap` holds by `ring` and `torusIntersection_basis` by `decide`.
- `eulerNumber_cons_regular` holds by one `simp`. Its docstring calls it the change of section, but it is arithmetic on a record.
- `eulerNumber_trefoilExterior`, `eulerNumber_poincare` and `homologyOrder_poincare` hold by `simp` and `norm_num`.
- `det_e8Plumbing_intersectionMatrix` computes an eight-by-eight determinant. It mirrors the *E₈* Check of 5.3.
- `torusIntersection`, `SeifertPair`, `SeifertInvariant`, `homologyOrder` and the records `poincare` and `trefoilExterior` are needed by no headline.

The README already carries all of these as Checks (2.6, 2.7, 3.3, 5.3). Would you mark the block (lines 52–150 and 275–278) as sanity checks, or leave these items to the README? `intersectionMatrix_ofPlumbingGraph` is a genuine comparison with Tau Ceti's notion: it does not close by `simp` and can stay.

## C02 — The module docstring does not name every headline that cannot be stated at the pins

Lines 39–42 omit the relative Euler number theorems of 2.4–2.5 (see R02), the classification relative to boundary sections in 2.6, and the case of 6.1 with boundary. The boundary case is a headline in the Summary (lines 24–26), and 6.1 says only the closed case is stated. Name each one together with the missing carrier. For the boundary case, Tau Ceti's JSJ carriers are written for interiors, as GeometricTopology 8.5.1 notes.

## C03 — The solid-torus case of 4.5 cites `TauCeti.GraphOfGroups.π₁TreeCover`, which cannot carry non-injective edge maps

`TauCeti.GraphOfGroups` has the field `ω_injective` (`TauCeti/GroupTheory/GraphOfGroups/Basic.lean`), so the sentence at lines 534–536 names a carrier that cannot express its own statement. The right supplier is GraphsOfSpaces Layer 1: pre-graphs of groups with arbitrary edge homomorphisms and their `π₁Tree`. Its §3.3 holds without injectivity, as the supplier contracts already note.

## C04 — Section 2.1 says that removing the exceptional fibres leaves a circle bundle over a surface with nonempty boundary, which fails for closed `M` without exceptional fibres

Layer 2 allows `r = 0`, and the Hopf fibration then leaves `B₀ = S²`, which has no boundary (lines 221–223). The text could say "nonempty boundary when `∂M ≠ ∅` or there is an exceptional fibre", or remove the regular fibre `N₀` here, as 2.3 does.

## C05 — The *Solid torus absorption* Check of 4.3 is false read literally

The Check (lines 501–502) says the result is "a Seifert piece again exactly when the meridian is not the fibre slope". Read literally, this fails in two cases. Filling `T² × [0, 1]` along its fibre slope gives a solid torus. Filling `M(0, 1; 1/2, 1/2)` along its fibre slope gives `ℝP³ # ℝP³`. Both are Seifert fibred. Saying "the fibration of the piece extends over `V(p, q)` exactly when …" would make it true.

## C06 — A boundary component of `M : Type u` is a `TauCeti.BoundaryTorus` only when `u = 0`

`TauCeti.BoundaryTorus.carrier` has type `Type`, so 1.2's "made into a `TauCeti.BoundaryTorus`" (line 153) needs `M` in `Type`, or a `ULift`. Section 2.4 and the change-of-section theorems inherit this. Would you state the universe in Convention 1?

## C07 — Many targets carry no locator, and 6.4 cites Neumann's theorem without its number

The following carry no source locator: the characterization of 6.1, the homology and van Kampen statements of 4.4–4.5, the relative Euler number and its additivity in 2.4–2.5, the cable-space computation of 3.2, and the homology and star-plumbing statements of 5.3–5.4. Give the theorem or section where each is proved. In 6.4 (line 681), give the theorem number of [Neu81] for the completeness of the calculus and for the uniqueness of the normal form.

## C08 — The reference entry places Hatcher's Theorem 2.6 under §2.1

Theorem 2.6 is in §2.2 (Torus Bundles and Semi-Bundles), on printed page 46. The References entry (lines 803–804) lists it under §2.1.

## C09 — The description's list of main suppliers leaves out two the head uses

The description says: "Its main suppliers are GeometricTopology (…), FreeGroupsAndLimitGroups Layer 4 and Tau Ceti's `GraphOfGroups`, AlgebraicTopology, and the sibling GraphsOfSpaces and SurfaceBundlesAndMappingClassGroupsOfSpheres roadmaps." The head also takes GeometricTopologyPartII §§8.1–8.2 (6.1–6.2) and CombinatorialHeegaardFloer (Convention 9, §4.7) as suppliers. Add both, or drop the first after R03.

## N01 — `Suggested.lean` imports eight `Mathlib.*` submodules instead of the single line `import Mathlib`

## N02 — In `Suggested.lean` the Layer 2 section comment (line 205) comes after Layer 4; README order puts it before

## Questions for the author

- Section 2.7 cites Scott, §3, for `e(M̃) = (m/l) e(M)`. Which theorem is it? The text could not be read here.
- Section 6.2 says a homeomorphism can be made fibre-preserving on every piece other than the twisted `I`-bundle over the Klein bottle. Under the subdivision convention of 4.1, an Anosov torus bundle has pieces `T² × [0, 1/2]`, whose Seifert fibrations come in every slope. Is the claim meant for reduced decompositions only? Waldhausen's paper could not be read here.
- Are the numbers of Moser's Propositions 3.1, 3.2 and 4 in 3.3 those of the published paper? The text could not be read here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 1.3 gluing Checks | `φ(μ)=μ, φ(λ)=−λ`; swap; identity | dets `−1, −1`; `H₁ = ℤ`, `S³`; identity keeps both orientations, double `= S² × S¹` | true; overlap R04 |
| 1.4 Dehn filling | GeometricTopology 1.7.2 on main | `Mod(T²) ≅ GL₂(ℤ)` stated there; meridian-fixing maps extend | sound; no locator (C07) |
| 2.1 base | Hopf; `F × S¹` | Hopf: no exceptional fibre, `B₀ = S²` closed; product slopes `{pt} × S¹` | C04 |
| 2.2 `V(p, q)` | `σ = aμ + bλ`, `aq − bp = 1`; `V(1,3)`, `V(2,3)` | `qσ − bh = μ`, pair `(q, −b)`; `β ≡ 1`, `2β ≡ 1 ⇒ β ≡ 2` | true |
| 2.3 sections | `H²(B₀, ∂B₀; ℤ_w)` | `= ℤ`, cokernel `ℤ` detected by `Σ n_C` | true |
| 2.4 change of section | `V(0,1)`, `σ = μ + nλ` | `m = q₀ − nh`, `β₀ = −n`, `e = n`; `σ = nλ` in `H₁` | true |
| 2.5 additivity | `φ(μ₁)=μ₂+nλ₂, φ(λ₁)=−λ₂` | det `−1`; `e = 0 + n`; `H₁ = ℤ/n` | true |
| 2.6 classification | Poincaré, CombinatorialHeegaardFloer data | `(1,2),(2,−1),(3,−2),(5,−4) →` moves `→ (1,−1),(2,1),(3,1),(5,1)`; both `e = −1/30` | true; Hatcher Prop. 2.1, p. 34 |
| 2.7 `|H₁|` | `Σ(2,3,5)`; `S³/Q₈`; `L(n,1)` cover | `(1/30)·30 = 1`; `e = −1/2`, `(1/2)·8 = 4`; `(1/n)(−n) = −1` | true; Scott unread |
| 3.2 cable space | change of section; `C(1,2)` | `(b+nq)/q = b/q + n`; `(μ+λ)·(−λ) = −1` vs stated `1` | R08 |
| 3.3 trefoil | `M(0;1;(2,1),(3,−1))`; closed `S³` | `−(1/2 − 1/3) = −1/6`; `(1,−1),(2,1),(3,2)`: `e = −1/6 = −1/(2·3·1)` | true |
| 3.4 periodic maps | reflection `(x,ȳ)` of `T²`; `T_{−I}` | short fibre has nonorientable neighbourhood vs orientable `V(p,q)` charts; pillowcase `S²(2,2,2,2)` | R07 |
| 4.1 decomposition | genus-2 handlebody, Heegaard splitting | two solid tori meet in a disc; all fields hold; no shared torus | R01 |
| 4.2 realization | datum ↔ decomposition | consistent with 4.1 after subdividing loops; no locator | sound modulo R01 |
| 4.3 Checks | plumbing edge; `T² × I` along fibre | `a=d=0, b=c=−ε`, `ad−bc=−1`, `p=1`; filling gives solid torus | C05 |
| 4.4 `H₁` | Anosov `T_A`; lens gluing | `H₁(Γ)=ℤ`, `det(A−I) = 2 − tr A ≠ 0`, rank 1; `ℤ/n` | true |
| 4.5 graph of groups | solid-torus piece | `ℤ² → ℤ` not injective; `ω_injective` field | C03 |
| 5.1 Neumann graph | loop of sign `ε`; simple graph | two darts, `2ε` on diagonal; comparison not closed by `simp` | true |
| 5.2 plumbed manifold | chain `(e₁,e₂)`; one vertex `−1` | `det = e₁e₂ − 1`; `S³` (Hopf `e = −1`) | true; Neumann unread |
| 5.3 sign Check | triangle, weights 1 | `+` off-diagonal: det `0`; `−`: det `−4`; `E₈`: `det(−C) = 1` | true |
| 5.4 star plumbing | `Σ(2,3,5)` | centre `−(−1+3) = −2`; legs `[2],[2,2],[2,2,2,2]`; Schur `−2 + 59/30 = −1/30` | true |
| 5.6 blow-down | `(−2,−1) → (−1)` | `−2 + 1 = −1`; dets `1`, `1` | true; Neumann unread |
| 6.1 headline (Lean) | closed hyperbolic `M`, `n = 0` | right side `IsSeifertFibered M` false; left side true by R01's decomposition | false (R01); gap R05 |
| 6.2 Waldhausen uniqueness | probe statement on torus families | elaborates, `sorry` the only warning | statable, absent (R06) |
| `relEulerNumber` | `#check @relEulerNumber` | `T : β → BoundaryTorus` free of `M`; body `sorry` | R02 |
| Conventions 9–10 | `(x,y)↦(y,x)`, `(ȳ,x̄)` | `σ₁=−μ₁ ↦ −h₂`, `h₁ ↦ −σ₂`; `ε=−1`: `h₂`, `σ₂`; det `−1` | true |
| Convention 6 pin | Hopf as boundary of `O(−1)` | `e = −1 = k` | true |

- Source locators checked against the text: 4 (Hatcher Propositions 2.1 and 2.2(b) on p. 34, Theorem 2.3 on p. 37, Theorem 2.6 on p. 46). Not readable: 17 (Neumann 1981 ×7, Moser ×3, Neumann–Raymond ×2, Jankins–Neumann ×2, Waldhausen ×2, Scott ×1).
- Library declarations opened at the pin: `TauCeti/LowDimTopology/SeifertFibration.lean` (`IsSeifertFibration`, `IsSeifertFibered`, `IsSeifertChart`, `SolidTorus.fiberSetoid`); `TauCeti/LowDimTopology/JSJDecomposition.lean` (`IsAtoroidal`, `IsTorusDecomposition`, `IsJSJDecomposition`, `isJSJDecomposition_of_isEmpty`, `JSJTheorem`); `TauCeti/Geometry/Manifold/Basic.lean`; `TauCeti/LowDimTopology/DehnSurgery/Slope.lean` (`BoundaryTorus`); `TauCeti/GroupTheory/GraphOfGroups/Basic.lean` (`ω_injective`); `TauCeti/LowDimTopology/Plumbing/IntersectionForm.lean`, `E8.lean`; `TauCeti/KnotTheory/TorusKnot.lean`. All 40 `TauCeti.*` names of the README resolve.
- Cross-roadmap citations resolved: GeometricTopology on main (1.3, 1.7, 1.7.2, 4.11, 5.1, 5.2, 5.4, 8.1, 8.3 with `waldhausen_theorem`, 8.4, 8.5, 8.5.1, 11.2; unchanged at its open revision); AlgebraicTopology (1.3, 1.4, 2.6, 3.4, 5.4, 6.3, 6.4); FreeGroupsAndLimitGroups (4.1–4.5, 4.7); CombinatorialHeegaardFloer (Convention 9, §4.7); GraphsOfSpaces (§§3.3, 5.1, 6.2); SurfaceBundlesAndMappingClassGroupsOfSpheres (§§4.1, 4.4); GeometricTopologyPartII (§§8.1, 8.2, 12.2). All exist.
- Dependency check output: `CYCLE among: GeometricTopologyPartII, GraphManifolds, TanglesLongKnotsAndSatellites`; `CYCLE through open pull requests: GraphManifolds (#3772) cites GeometricTopologyPartII; GeometricTopologyPartII (#3784) cites GraphManifolds`; `depcheck: 49 roadmaps, 240 edges, 2 problem(s)` (R03).
- Automatic checks: the `sorry` body (R02), the imports (N01) and the cycle (R03) are real. The TeX hit is a false positive (below).
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. I ran `#check @` on the Layer 4–5 declarations and `relEulerNumber`; no section binder is lost, and the elaborated types agree with the README except as raised in R01 and R02.
- Probes: Waldhausen's uniqueness elaborates (R06); `intersectionMatrix_ofPlumbingGraph` is not closed by `simp`; the `E₈` determinant is not closed by one `simp` within the default heartbeats.
- Downstream use: 6.1, closed case (Summary, 6.1, Lean), 6 clauses: closed orientable irreducible `M` → pinned instances and `TauCeti.IsSphereBoundsBall`; JSJ decomposition → `TauCeti.IsJSJDecomposition`; graph manifold → 4.1 `IsGraphManifold` (defective, R01); Seifert pieces → `TauCeti.IsSeifertFibered` on components; JSJ uniqueness → `TauCeti.JSJTheorem` (GeometricTopology 8.5; supplied through the cycle, R03); open component ↔ compact piece → none (R05). Downstream use: Neumann's theorem (6.4), 5 clauses: `M(Γ)` → 5.2; moves → 5.6; graph manifolds plumbed → 5.5; Waldhausen classification → 6.3; orientation-preserving homeomorphism → `Homeomorph` with `TauCeti.HomologicalOrientation`. Downstream use: additivity of `e` (2.5, used through 3.2–3.3 by TanglesLongKnotsAndSatellites and GeometricTopologyPartII), 5 clauses: pieces → `TauCeti.IsSeifertFibration` and 2.1; gluing → 1.3 (GraphsOfSpaces §6.2, R04); boundary sections → `TauCeti.Slope` on `TauCeti.BoundaryTorus.firstHomology` (universe, C06); `e` → 2.4; fibre-preserving isotopy of `φ` → 2.1 collars.

Overlap check: read TanglesLongKnotsAndSatellites, GeometricTopologyPartII, FourDimensionalTorusSurgery, GraphsOfSpaces, GeometricTopology (main and its open revision), CombinatorialHeegaardFloer, MorseNovikov. Shared objects and their owners: the topological gluing along collared boundary tori is claimed here and by GraphsOfSpaces §6.2 (R04). The JSJ theorems are stated by GeometricTopology 8.5/8.5.1 and proved by GeometricTopologyPartII. Four-dimensional plumbing belongs to GeometricTopologyPartII §12.2. The Seifert structures of cable spaces and torus-knot exteriors are owned here, and TanglesLongKnotsAndSatellites cites them. The combinatorial star plumbing belongs to CombinatorialHeegaardFloer §4.7. FourDimensionalTorusSurgery and MorseNovikov share nothing.

Source independence: 9 passages compared with 1 source (Hatcher: 2.6, 2.8, 3.4 and 4.3 at their locators; 2.1, 2.2, 2.3, 2.7 and Convention 5 against Hatcher §2.1), none shared beyond forced wording. Largest share is Neu81, 7 of 21 locators; its text and contents could not be read. Contents compared with Hatcher (4 of 21): independent, since its §§2.1–2.2 fall inside Layers 2 and 3.4 and nothing maps one to one.

Research link: The roadmap develops Waldhausen's graph manifolds (Waldhausen 1967) and Neumann's plumbing calculus (Neumann 1981). Its 5.4 identifies the Seifert-fibred plumbings used for lattice homology (CombinatorialHeegaardFloer §4.7), and GeometricTopologyPartII §12.2 consumes Layer 5 for four-dimensional plumbings. This rests on the README and on the two roadmaps read.

## Not verifiable

- Neu81 (5.2, 5.5, 5.6, 6.4, Conventions 7 and 9): the publisher's landing page refused the sources service; listed as missing.
- Mos71 (3.3): the Project Euclid copy was blocked; the publisher's host is unclassified; listed as missing.
- Sco83 (2.7): the publisher's landing page refused; listed as missing.
- JN83 (Convention 5, 2.6): no legal copy found; listed as missing.
- NR78 (Convention 5, 2.6) and Wal67 (Convention 11, 6.2): paywalled publisher; uncertified, cited by locator only.

Automatic checks set aside as false positives: the TeX-syntax hit on README line 349, which lies inside an inline code span that continues onto line 350.

## Source issues

- none

## For the human reviewers

- Not tested: Neumann 1981 (Trans. AMS 268), the source with the largest share of locators (7 of 21), could not be read. Neither wording nor arrangement was compared against it.
- Licence: Waldhausen 1967 and Neumann–Raymond 1978 resolve only to paywalled pages. Moser 1971, Scott 1983 and Jankins–Neumann 1983 were not read. Their locators in 2.6, 2.7, 3.3 and 6.2 are unverified.
