# Review of MathematicalBilliards (pull request #6303 at e8f9cfb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 104 lines changed since `cbb6e21`, with the pull request's title and description read against this head. It is accepted with no finding: the new existence theorem for geodesic triangulations of translation surfaces and the presentation of `H₁(X, Σ_X; ℤ)` by edges and faces (§10.11) are correct as stated and their Checks recompute, the new clause of §5.7 on open sets that are not invariant is true with its counterexample, and both small corrections of the previous review are repaired. There are three small corrections, none blocking, and no format note. One scope point and one untested comparison are left for the human reviewers.

## C01 — The description does not state what this head adds to §10.11 and §5.7

The description's items on this roadmap list the dropped line numbers, the suppliers of §§10.11–10.12 and the targets of §§10.6, 10.8, 10.10, 10.12 and 10.13. Since they were written, §10.11 has gained two targets (every translation surface with `Σ_X ≠ ∅` has a geodesic triangulation; the edges generate `H₁(X, Σ_X; ℤ)` with the faces as relations, free of rank `2g + |Σ_X| − 1`), a new reference (Chaika–Smillie–Weiss, arXiv 2004.04027v2) and two new library contracts (`Topology.RelCWComplex`, `TauCeti.cellularSingularHomologyIso`); §5.7 now says that the infinitesimal criterion `dF(V) = 0` characterises first integrals only on invariant open sets, with a Check; and the Scope excludes the existence of geodesic triangulations of half-translation surfaces that are not translation surfaces. A sentence for each in the two MathematicalBilliards items, and the exclusion among the open points, would make the description match the head.

## C02 — "These are listed under Downstream consumers" is no longer true of the first item of the list it closes

In the Scope paragraph beginning "Not part of this roadmap", the change puts "the existence of geodesic triangulations of half-translation surfaces that are not translation surfaces" at the head of a list that ends "these are listed under Downstream consumers". None of the five entries of Downstream consumers mentions that existence theorem, so a reader looking for its owner finds none. Either end that first item with a full stop and its own sentence saying that no roadmap states it, or add it to the Downstream consumers entry on translation surfaces and Teichmüller dynamics.

## C03 — The existence theorem of §10.11 is cited to a text that states it and proves it elsewhere, and the section gives no route

The second paragraph of §10.11 asks for a proof that every translation surface with `Σ_X ≠ ∅` has a geodesic triangulation, and says of its one source that "it refers to another work for the proof"; that is accurate (ChaikaSmillieWeiss2020, Section 2.2, sends the reader to §4 of the work it lists as Masur–Smillie, Ann. Math. 134 (1991)). An implementer therefore has a statement and no argument: the relative-homology paragraph has a route, this one has neither a route nor a reference that contains one. Adding the work the source names to the References with the locator the source gives, or one sentence of route (for instance the Delaunay cells of the finite set `Σ_X`, subdivided), would close this. I did not open the 1991 article, so this is an offer, not a required change.

## Previous findings

- none: the previous report (of `cbb6e21`) had no finding. Its small corrections at this head:
- C01 (description omits the well-definedness targets of §10.8) — repaired: the last open point now ends "in §10.8, that two developing coordinates differ by a locally constant function … so that it defines `hol_X : H₁(X, Σ_X; ℤ) → ℂ`".
- C02 (source locators ending in line numbers of a text extraction) — repaired: no locator of the README carries a line number; §5.2 now reads "Herman1983, Appendice, printed p. 41", and the description says so.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result | Change |
|---|---|---|---|---|---|
| §10.11 presentation: `H₁(X, Σ_X; ℤ)` = oriented edges modulo faces, free of rank `E − F + 1 = 2g + |Σ_X| − 1` | relative cellular complex of `(X, Σ_X)`; general `g`, `n = |Σ_X|` | `C₀ = 0`, so `H₁ = C₁/∂C₂`; `ker ∂₂ = H₂(X, Σ_X) ≅ H₂(X) ≅ ℤ`, rank `E − (F − 1)` | `E − F + 1 = (6g − 6 + 3n) − (4g − 4 + 2n) + 1 = 2g + n − 1`; `0 → H₁(X) → H₁(X, Σ_X) → H̃₀(Σ_X) → 0` gives `2g + (n − 1)`, free | true; needs `X` compact connected orientable, which §10.2 and §10.6 give | none |
| §10.11 Check, torus marked at `0` | faces `(0, 1, 1+i)`, `(0, 1+i, i)` | boundaries `e₁ + e₂ − e₃` and `e₃ − e₁ − e₂` | one relation; rank `3 − 2 + 1 = 2 = 2·1 + 1 − 1`; `hol(e₁) = 1`, `hol(e₂) = i` | true | none |
| §10.11 Check, torus marked at `0` and `1/2` | the four listed triangles | they tile `[0,1]²`; all vertices in `ℤ + iℤ` or `1/2 + ℤ + iℤ`; diagonal `(t/2, t)` meets no marked point for `0 < t < 1` | `V = 2`, `E = 2 + 2 + 2 = 6`, `F = 4`, `2 − 6 + 4 = 0`; rank `6 − 4 + 1 = 3`; vectors generate `(1/2)ℤ + iℤ ⊋ ℤ + iℤ` | true | none |
| §10.11 existence, as stated | torus with `Σ = ∅`; torus with one marked point, `k_p = 1`; source's class | `Σ = ∅`: no saddle connection, so none; excluded by hypothesis | §10.2 allows `k_p ≥ 1`; source has `Σ ≠ ∅`, angles `2π(r_j + 1)`, `r_j ≥ 0`, so `k_p = r_j + 1 ≥ 1` | hypothesis `Σ_X ≠ ∅` necessary and present; classes agree | C03 |
| §10.11: homomorphisms on `H₁(X, Σ_X; ℤ)` from edge values | values `1, i, 1 + i` and `1, i, 0` on `e₁, e₂, e₃` of the one-point torus | `1 + i − (1 + i) = 0`: defines `hol_X` | `1 + i − 0 ≠ 0`: no homomorphism | the face condition is exactly the constraint | none |
| §5.7: on open `U`, first integral ⇒ `dF(V) = 0`; converse only for invariant `U` | `V = ∂_x` on `ℝ²`, `U = {|x| > 1}`, `F = sign x`; `U′ = {|y| > 1}`, `G = sign y` | `dF = 0` on `U`; `φ_4(−2, 0) = (2, 0)`, `F = −1` and `1` | `φ_2(−2, 0) = (0, 0) ∉ U`; `U′` invariant, `G ∘ φ_t = G` | Check true; statement true in both directions on invariant `U` (orbit segments stay in `U` since `D_t ⊆ D_s` for `s` between `0` and `t`) | none |
| §5.7: definition of an invariant set for a family `φ_t : D_t → X` | full action (`D_t = X`); maximal local flow | reduces to `φ_t(U) ⊆ U` for all `t` | for a local flow, the condition is only on `U ∩ D_t` | agrees with the API's use for actions of `ℝ` | none |
| Scope: "these are listed under Downstream consumers" | the new first item | existence for half-translation surfaces that are not translation surfaces | five consumer entries, none names it | not listed | C02 |

The rows for the untouched statements stand as in the previous review, of `cbb6e21`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.11 | GeometricTopology §1.7 | yes, on main ("Compact smooth surfaces") | yes: genus and orientable compact surfaces | supplier, unchanged citation |
| 5.7 | DGFloer §6.0 (item *First integrals*) | yes, on main | yes: boundaryless manifold, `C¹` field, differentiable `f`, `df(X) = 0` everywhere iff constant along integral curves on open intervals | prose; the changed sentence now quotes the hypotheses exactly |
| 5.7 | IntegrableSystems Convention 4 (in SymplecticGeometry) | yes, at this head | yes: `{g, f} = 0`, `TauCeti.SmoothTwoForm.IsFirstIntegral` | prose |
| 1.2 | Surfaces §3.1 (in RiemannianGeometry) | yes, on main ("The turning theorem with corners", `integral_signedCurvature_add_sum_exteriorAngle_eq_two_pi`) | yes: positively oriented piecewise `C²` unit-speed planar Jordan curve, `∫ k ds + Σ αᵢ = 2π`, degree `1`; used with no corners, `−2π` by reversing the parameter | *Needs:* line unchanged; the section's locators lost line numbers |
| 1.5 | CotangentLagrangian §3.1 (in SymplecticGeometry) | yes, on main (paragraph "Convex planar billiards") | yes: smooth `L`-periodic unit-speed `χ`, injective on `[0, L)`, positively oriented, each tangent line met only at its point of tangency; the hypotheses of `exists_billiard_periodic_reflection` are stated there | *Needs:* line unchanged |
| 2.5 | CotangentLagrangian §3.1 (in SymplecticGeometry) | yes, on main (same paragraph and its disc example) | yes: `β` on `AddCircle L × (−1, 1)` with `v` the tangential component of the outgoing velocity; `β(s, v) = (s + 2R arccos v, v)`, periodic iff `(arccos v)/π` is rational | *Needs:* line unchanged |
| 3.2 | IntegrableSystems §5.0 (in SymplecticGeometry) | yes, at this head (item *Generating convention*; the head records that I5.0 is now §5.0) | yes: `y = −∂₁S`, `Y = ∂₂S`, the negative of CotangentLagrangian Layer 3's generator; with `∂_s L = y`, `∂_{s₁} L = −Y` this gives `S = −L` | sign convention only; *Needs:* line unchanged |
| 4.4 | CotangentLagrangian §3.1 (in SymplecticGeometry) | yes, on main (paragraph "Finite-volume recurrence") | yes: measurable self-map, Borel σ-algebra, finite invariant measure of full support; every nonempty open set contains a point returning to it after a positive number of iterates | *Needs:* line unchanged |
| 5.3 | GeometricTopology §2.3 | yes, on main ("The annulus theorem") | yes: `TauCeti.AnnulusConjecture n` for locally flat spheres in `ℝⁿ⁺¹`, proved there for `n + 1 ≤ 3`; used with `n + 1 = 2` | *Needs:* line unchanged; the contract's "Consumed by §5.2" names the section the region is handed to, the citation stands in §5.3 |

- Change since `cbb6e21`: one file, 56 lines added and 48 removed; 37 lines only lose line numbers from locators; §5.7 gains three sentences and one Check; §10.11 gains two targets, a source and one Check; Scope, two contracts and one reference follow. No heading, id or Lean declaration changed.
- Source locators checked against the text: ChaikaSmillieWeiss2020 (fetched from arXiv, v2) Section 2.1 (nonempty labelled `Σ`, cone angles, lines 351–359) and Section 2.2 (definition and existence by reference, lines 427–431; edges generate `H₁(S, Σ)`, lines 451–452); Herman1983 Appendice, printed p. 41 (line 1155); BialyMironov2022 Sections 1.3 and 2 on its pages 2 and 4. Of the seeded sample, §§1.2, 4.3 and 10.2 fall in changed lines only by the dropped line numbers; their kept locators are those the full review read.
- Library declarations opened at the pin: `TauCeti.cellularSingularHomologyIso` (`TauCeti/AlgebraicTopology/Cellular/Comparison.lean`; relative CW complex, iso for finite-dimensional complexes, as the contract says); `TopPair.singularHomology` (`TauCeti/AlgebraicTopology/Singular/Relative.lean`); `TopPair.ofSubset` (`Mathlib/Topology/Category/TopPair.lean`); `Topology.RelCWComplex` (`Mathlib/Topology/CWComplex/Classical/Basic.lean`).
- Cross-roadmap citations resolved: 9 in the changed sections (table above; 3 in changed sentences, 6 on unchanged *Needs:* lines of sections whose locators changed); none broken. Overlap facts: no dropped or revision-only id; one other open pull request changes this folder and merges cleanly.
- Automatic checks: all passed on this head; the note on the bare `import Mathlib` is unchanged text. Nothing changed outside the pull request's own folders. Dependency check output: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `cbb6e21`): exit 0, `sorry` warnings and nothing else.
- Description: the full text was read; the two MathematicalBilliards items, the table row and the open points were compared with the head; one omission (C01).

Overlap check: read CircleHomeomorphismsAndDenjoy, IntegrableSystems, ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, TeichmullerGeometry, HardSphereDynamicsAndKineticLimits; nothing shared (as in the previous review). The objects the change adds, geodesic triangulations' existence and the cellular presentation of `H₁(X, Σ_X; ℤ)`, were searched for in the roadmaps on main and at the open heads through the citations resolver and the library at the pin: the comparison of cellular and relative singular homology is Tau Ceti's and is cited, not restated.

Source independence: changed passages only; 9 added sentences and one Check compared with 3 sources (ChaikaSmillieWeiss2020, Herman1983, BialyMironov2022), none shared; largest share BialyMironov2022, 16 of 89 locators; arrangement not compared, no layer being added, removed or reordered. MasurTabachnikov2002 could not be read.

Research link: §§10.8–10.11 define the holonomy, saddle connections, cylinders and geodesic triangulations that Chaika–Forni (2020) use for weak mixing of polygonal billiards and Chaika–Smillie–Weiss (2020) use for period coordinates, and the README's Downstream consumers name a roadmap on Kerckhoff–Masur–Smillie (1986) as a consumer of Layers 10–11; this rests on the README, ChaikaForni2026 and ChaikaSmillieWeiss2020.

## Not verifiable

- The proof of the existence theorem of §10.11: ChaikaSmillieWeiss2020 refers it to Masur–Smillie (1991), which the README does not cite and which was not opened.
- MasurTabachnikov2002 (settled as uncertified): not readable, so the wording of §§10.6–10.12 was not compared with it.
- The description's account of how the text was checked (second readers, repair rounds): not checkable against the head.

Automatic checks set aside as false positives: when the checks are rerun without being told which other roadmap folders belong to this pull request, the check for changes outside the folder flags those folders; they are the pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- Scope: §10.11 defines geodesic triangulations for half-translation surfaces but proves existence only for translation surfaces; the Scope section excludes the other case and no roadmap is named for it (README, Scope, "Not part of this roadmap").
- Not tested: §§4.5, 5.7, 10.6–10.10, 10.12 and 10.13 state that they cite no source; the changed wording was compared with ChaikaSmillieWeiss2020, Herman1983 and BialyMironov2022 only. MasurTabachnikov2002, closest to §§10.6–10.12, is uncertified and was not read.
