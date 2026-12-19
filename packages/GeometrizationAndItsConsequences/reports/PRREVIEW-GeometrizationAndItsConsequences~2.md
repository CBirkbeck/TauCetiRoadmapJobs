# Review of GeometrizationAndItsConsequences (pull request #7213 at 6230f97)
**Verdict:** needs changes

**Summary.** Changes are needed. The mathematics of the headline theorems is sound and their Lean statements say what the README says. There are four findings:
- The deductions of the geometric decomposition theorem (Aschenbrenner–Friedl–Wilton, Theorem 1.19) in §§3.5 and 4.1 rest on geometric structures on Seifert pieces with torus boundary, which no cited section provides.
- Two Checks of Layer 5 assert false facts about their examples.
- The connected-sum form of elliptization (§2.1), a headline, can be stated at the pins but is missing from `Suggested.lean`, and the module docstring gives a wrong reason for it and for several other statements.
- §5.1 cites a SeifertFiberedSpaces section for a fact that section does not state.

There are seven small corrections and four format notes. Nothing is left for a human to decide.

## R01 (P2) — The geometric form of the decomposition in §§3.5 and 4.1 needs finite-volume geometric structures on Seifert pieces with torus boundary, and no cited section provides them

**Why it matters.** An implementer of the deduced Theorem 1.19 (§3.5, lines 532–539; §4.1, lines 581–585) has to give each Seifert JSJ piece a finite-volume geometric structure. For a closed manifold with a nonempty JSJ family, such as two glued trefoil exteriors, every piece has torus boundary, and no supplier states that such a piece carries a complete ℍ²×ℝ or Euclidean structure of finite volume.

**How I know.** §4.1 says GeometricTopology §8.6 "states their Theorems 1.17 and 1.18". GeometricTopology §8.6 states only that a *closed* orientable Seifert fibred manifold carries one of the six geometries. Aschenbrenner–Friedl–Wilton's Theorem 1.17 covers compact manifolds with toroidal boundary, outside S¹×D², T²×I and the twisted I-bundle over the Klein bottle. SeifertFiberedSpaces §4.1 gives only transverse structures on the base. I searched GraphManifolds, GeometricTopologyPartII and CharacteristicSubmanifoldsOfThreeManifolds and found no bounded statement. GeometricTopology §8.6 is also missing from §4.1's *Needs* line and from Layer 4's Dependencies.

**Smallest change.** State the bounded case here as a section of its own: a compact orientable Seifert fibred manifold with nonempty toroidal boundary, other than those three, has interior with a complete finite-volume ℍ²×ℝ or Euclidean structure (Aschenbrenner–Friedl–Wilton, Theorem 1.17). Add a sentence that it belongs in SeifertFiberedSpaces Layer 4, which is still a pull request. Cite the new section from §§3.5 and 4.1, and add GeometricTopology §8.6 to §4.1's *Needs* line.

## R02 (P2) — Two Checks of Layer 5 are false

**Why it matters.** A Check is read as a verified fact about its example. Both of these say something false about the example they use.

**The §5.1 handlebody Check (lines 672–674).** It calls a genus-two handlebody "acylindrical in the weak sense of having no incompressible annuli". The genus-two handlebody is F × [0,1] with F a once-punctured torus. For an essential simple closed curve γ ⊂ F, the annulus γ × [0,1] is π₁-injective (γ ≠ 1 in F₂) and non-separating, so it is not ∂-parallel: it is an essential annulus. §5.3's own Check "Products are excluded" (lines 805–809) uses exactly this annulus. The smallest repair is to drop the acylindricity clause and keep what the Check needs: the boundary compresses and the double #₂(S² × S¹) is reducible.

**The §5.3 Check "∂_h Â ≠ ∅ is needed" (lines 792–795).** It says that for T² × [0,1] with P = ∂Â "the other conditions concern only tori". But π₁ = ℤ² is virtually abelian, so the hypothesis "π₁(Â) is not virtually abelian" fails as well, and the Check itself notes that the pair is not pared. The hypothesis is also not needed for the conclusion. If ∂_h Â = ∅, then P = ∂Â consists of tori, every ℤ² is peripheral, and π₁ is not virtually abelian. Then the interior is atoroidal and not Seifert fibred: a Seifert piece with such a group has a non-peripheral ℤ², spanned by the fibre and a lift of a non-peripheral element of the base group. So §4.2 makes Â ∖ P = int Â finite-volume hyperbolic with empty totally geodesic boundary, which is the conclusion. A Check that would be true: "with ∂_h Â = ∅ the statement is §4.2; the route needs ∂_h Â ≠ ∅ because the double along the empty surface is two copies of Â." The alternative is to delete this Check.

## R03 (P2) — The connected-sum form of elliptization (§2.1), a headline, can be stated at the pins but is missing from `Suggested.lean`, and the docstring's reason is wrong

**Why it matters.** The overview's elliptization headline (lines 19–21) includes "a closed orientable 3-manifold whose prime decomposition has no aspherical summand is a connected sum of spherical space forms and copies of S² × S¹". The module docstring (lines 30–35) says this and other statements need connected-sum and boundary carriers that "Tau Ceti does not provide at the pin". It does provide them.

**How I know.** The statement below elaborates against the pinned Tau Ceti (`TauCeti.IsIteratedConnectedSum`, `TauCeti.IsPrimeManifold` in `Geometry/Manifold/ConnectedSum/Prime.lean`; `TauCeti.IsAspherical` in `AlgebraicTopology/EilenbergMacLane/Basic.lean`):

```lean
theorem connectedSum_of_no_aspherical_summand (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hM : ∀ (k : ℕ) (P : Fin k → Type u) [∀ i, TopologicalSpace (P i)] [∀ i, T2Space (P i)]
      [∀ i, CompactSpace (P i)] [∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 3)) (P i)]
      [∀ i, IsManifold (𝓡 3) ∞ (P i)], (∀ i, IsPrimeManifold 3 (P i)) →
        IsIteratedConnectedSum 3 P M → ∀ i (x : P i), ¬ IsAspherical (P i) x) :
    ∃ (k : ℕ) (P : Fin k → Type u) (_ : ∀ i, TopologicalSpace (P i)) (_ : ∀ i, T2Space (P i))
      (_ : ∀ i, CompactSpace (P i)) (_ : ∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 3)) (P i))
      (_ : ∀ i, IsManifold (𝓡 3) ∞ (P i)),
      (∀ i, HasGeometricStructure (P i) .spherical ∨
        Nonempty (P i ≃ₜ (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 × Circle))) ∧
      IsIteratedConnectedSum 3 P M := sorry
```

The docstring's reason fails for other statements too. In the same scratch file these elaborated:
- coherence (§8.2): every finitely generated subgroup of π₁ of a compact or noncompact 3-manifold modelled on `EuclideanHalfSpace 3` is `Group.IsFinitelyPresented` (Mathlib `GroupTheory/FinitelyPresentedGroup.lean`);
- Aschenbrenner–Friedl–Wilton's Theorem 2.2(1) (§8.5): closed prime manifolds with isomorphic π₁ that are not homeomorphic to any `TauCeti.LensSpace` are homeomorphic;
- §2.4: spherical space forms with isomorphic non-cyclic π₁ are homeomorphic.

**Smallest change.** State the §2.1 theorem in `Suggested.lean`; also state whichever of the Layer 8 statements the author counts as headlines. Restrict the docstring to what is really missing, for example metrics with totally geodesic boundary in Layer 5 and the Ricci-flow slices of §3.2.

## R04 (P2) — §5.1 cites SeifertFiberedSpaces §3.3 for the essentiality of the vertical annulus, and that section does not state it

**Why it matters.** The step "Such an I-bundle contains the vertical annulus over an essential simple closed curve, which is essential (SeifertFiberedSpaces §3.3)" (line 666) is written as if it were supplied.

**How I know.** SeifertFiberedSpaces §3.3 (at its head) states the classification of I-bundles, the incompressibility of ∂ₕN and π₁(N) ≅ π₁(F). It says nothing about vertical annuli. CharacteristicSubmanifoldsOfThreeManifolds §2.2 states it: essential annuli with boundary in ∂ₕN are vertical, and an I-bundle over a base with χ < 0 is not acylindrical relative to ∂ₕN.

**Smallest change.** Cite CharacteristicSubmanifoldsOfThreeManifolds §2.2 in that sentence and add it to §5.1's *Needs* line. Layer 5's Dependencies already list it.

## C01 — `hasTorusEnds_of_compactSpace` mirrors the `k = 0` Check of §1.3

It is proved by a one-line term and asks an implementer for nothing. Since the author keeps it, would its docstring say it is a sanity check of `HasTorusEnds`?

## C02 — §5.3 points to a later roadmap for the definition it uses

§5.3 cites "the definition of Convention 3 of HyperbolizationOfHakenManifolds" (lines 741–742). That roadmap is an open pull request that consumes this roadmap's §1.3. The definition is written out in full here, so the pointer can be dropped, or HyperbolizationOfHakenManifolds can cite §5.3 instead.

## C03 — §5.3 does not say which "embedded-annulus wording" of CharacteristicSubmanifoldsOfThreeManifolds §1.5 it means

§5.3 says the embedded-annulus wording of CharacteristicSubmanifoldsOfThreeManifolds §1.5 "is weaker" (lines 744–745), and its Check (lines 796–798) calls (P₀ × [0,1], ∂P₀ × [0,1]) acylindrical in that wording. That roadmap's Conventions ask an incompressible annulus with boundary in ∂M ∖ P to be parallel into ∂M ∖ P. Under that wording the vertical annulus over a peripheral curve of P₀ is not parallel into P₀ × {0,1}, so the example is *not* acylindrical. Say that the comparison uses the essential annuli of Convention 3 here (not parallel into ∂Â).

## C04 — The ℝP² × S¹ Check of §8.1 points to the wrong item

The Check (lines 1017–1018) says orientability is needed "in the third item". The torsion statements it tests are in the second item; the third is Aschenbrenner–Friedl–Wilton's Lemma 1.5.

## C05 — The Check "Irreducible M" of §9.2 has its items reversed

In an irreducible M, any two embedded spheres are isotopic as images by the first item (single spheres). The second item (systems with no member bounding a ball) is the vacuous one (lines 1219–1220).

## C06 — "Downstream consumers" lists three suppliers

SeifertFiberedSpaces, GeometricTopologyPartII and GeometricTopology are listed as consumers (lines 1242–1248). They supply this roadmap and take geometrization as a hypothesis; none of them cites this roadmap. Would a sentence such as "§3.4 discharges the geometrization hypothesis of SeifertFiberedSpaces §§5.4 and 6.2, GeometricTopologyPartII §8.4 and GeometricTopology §8.6" fit better than listing them as consumers?

## C07 — The pull-request description's supplier and consumer lists do not match the head

- The description names ten suppliers. The README also consumes GraphsOfSpaces, FreeGroupsAndLimitGroups, TeichmullerGeometry and DifferentialGeometry.
- It says the roadmap "supplies … SeifertFiberedSpaces, GeometricTopologyPartII", which are suppliers.
- Its sentence about unresolved supplier citations is out of date: every cited section now resolves at the suppliers' heads.

Suggested text: "It consumes SingularRicciFlows, Poincare3D, GeometricTopology, GraphManifolds, GraphsOfSpaces, FreeGroupsAndLimitGroups, TeichmullerGeometry and DifferentialGeometry, and the roadmaps GeometricTopologyPartII, SeifertFiberedSpaces, ResidualFinitenessAndSubgroupSeparability, SphereSystemsInThreeManifolds, MinimalSurfacesInThreeManifolds and CharacteristicSubmanifoldsOfThreeManifolds. It discharges the geometrization hypothesis of SeifertFiberedSpaces and GeometricTopologyPartII, and supplies TopologicalQuantumFieldTheories, SuturedManifoldsAndTautFoliations, TamenessAndTheCoveringTheorem and the virtual Haken and universal pairing endpoints."

## N01 — Pull-request numbers in six supplier-contract headings

Six headings of "Exact supplier contracts" carry "(pull request NNNN)" (lines 1350–1399). Cite suppliers by name alone.

## N02 — Citation lists mix a section and a layer without repeating the roadmap

These lines mix a section and a layer under one roadmap name:
- "SeifertFiberedSpaces §6.2, Layer 2" (§6.1, line 840; Layer 6 Dependencies, line 862);
- "FreeGroupsAndLimitGroups §4.11, Layer 4" (§8.4, line 1125);
- "FreeGroupsAndLimitGroups §§4.3, 4.11, Layer 4" (Layer 8 Dependencies, line 1153).

Write the roadmap's name before each kind, for example "SeifertFiberedSpaces §6.2 and SeifertFiberedSpaces Layer 2".

## N03 — Lean declaration names are missing from the README

Ten of the eleven declarations of `Suggested.lean` are named nowhere in the README (only `HasTorusEnds` is). Name each one beside the section it formalises.

## N04 — Layer 8 is described by a source's chapters

The overview (line 34) and the scope (line 1266) describe Layer 8 as "after Aschenbrenner–Friedl–Wilton, Chapters 1–3". Describing it by its mathematics would avoid saying that the layer follows a source.

## Questions for the author

- In §2.4 the free orthogonal actions are classified up to conjugacy with the locator "Orlik, Chapter 6, Theorems 1 and 2, as cited by Aschenbrenner–Friedl–Wilton, §1.5". Aschenbrenner–Friedl–Wilton cite Theorem 1 there for the list of groups and Theorem 2 for the Seifert structure. For the homeomorphism classification they cite "Orlik, p. 113" (§2.1, before Theorem 2.2). Is the conjugacy classification among Orlik's Theorems 1 and 2? I could not read Orlik (Springer LNM, paywalled).

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.4 assembly | S³ = solid torus ∪ figure-eight exterior; Anosov torus bundle | π₁(T²)=ℤ² → π₁(S³)=1 not injective, hypothesis fails; S³ Seifert, empty family. Bundle: H=∅, family {fibre}, piece T²×(0,1) Seifert | holds |
| §2.1 extinction ⇒ connected sum | ℝP³#ℝP³; T³ | ℤ/2∗ℤ/2 free product of finite groups → L(2,1)#L(2,1), true; T³ aspherical summand, ℤ³ not a free product of cyclics → excluded | holds; Lean absent (R03) |
| §2.2 elliptization (Lean) | Poincaré sphere; π₁=1; nonorientable | \|π₁\|=120 → S³/P₁₂₀; π₁=1 → S³; closed nonorientable has infinite π₁ (AFW (D.6)), so orientability is harmless | holds |
| §2.3 finite groups | ℤ/2×ℤ/2; Q₈; ℤ/p×ℤ/p | 3 involutions, non-cyclic abelian → excluded; Q₈ one central involution −1; each character of (ℤ/p)² has kernel ≥ p, so a fixed point exists | holds |
| §2.4 classification | L(5,1), L(5,2); Q₈ left/right | ±q^{±1} mod 5 for q=1 is {1,4}, 2 ∉; x↦x̄ conjugates L_q to x↦xq̄, det = −1 | holds |
| §3.1 Check | hyperbolic g₀ | Ric = −2g₀, ∂g/∂t = 4g₀ → g_t = (1+4t)g₀ | holds |
| §3.2 thin part | KL2014 Thm 16.1 (1)–(4) vs route | (1),(2) truncation collars; (3) thick part removed; (4) KL2008 Lemma 92.13 + Lemma 88.1: matches KL2014 proof of Thm 17.3; curvature −1/4 for t⁻¹g | holds |
| §3.4 geometrization (Lean) | S³/Q₈; T³; Weeks | finite π₁ → Seifert, empty family; T³ Seifert, JSJ empty; Weeks hyperbolic, empty | holds |
| §3.5 iff (Lean) | Σ(2,3,7); Weeks; S³; S²×S¹ | Σ: ℤ²≤π₁ → RHS F, not hyperbolic F; Weeks T/T; S³ π₁ finite F/F; S²×S¹ reducible F/F | holds both directions |
| §3.5, §4.1 Thm 1.19 | two glued trefoil exteriors | JSJ pieces Seifert with torus boundary need finite-volume ℍ²×ℝ structure; GeometricTopology §8.6 closed only | unowned (R01) |
| §4.1 (Lean) | open solid torus; T²×ℝ | k=1 resp. 2 ends; both irreducible and Seifert (local fibred-solid-torus charts) → empty family | holds |
| §4.2 (Lean) | T²×ℝ; figure-eight interior; ℝ³ | T²×ℝ Seifert → excluded; figure-eight: all hypotheses, vol 2v₃ > 0; ℝ³ end S²×[0,∞), π₁ at ∞ trivial ≠ ℤ² → not torus-ended | holds |
| AFW Thm 1.13 remark (§4.2) | S¹×D²; T²×I; K̃ | no ℤ² in ℤ; π₁(T²×I)=ℤ² peripheral; (ab^n)²=a² so all ℤ² ⊂ ⟨a²,b⟩ peripheral; none finite-volume hyperbolic | README correct |
| `HasTorusEnds` | compact N; T²×ℝ; wild level-0 torus | k=0, complement univ compact; T²×ℝ two ends, core T²×[−1,1]; README uses the core at level 1 (bicollared) | right object |
| §5.1 handlebody Check | genus-2 handlebody = F×I | γ×I π₁-injective (γ≠1 in F₂), non-separating → essential | false (R02) |
| §5.2 reflection step | det −1 involutions in O⁺(3,1) | −1-eigenspace spacelike of dim 1 (plane reflection) or 3 (point inversion, finite centralizer); σ̃² centralizes lattice → 1 | holds |
| §5.3 Check ∂_h ≠ ∅ | T²×[0,1]; ∂_h=∅ pared | π₁=ℤ² virtually abelian → hypothesis fails; ∂_h=∅: all ℤ² peripheral, §4.2 gives int Â hyperbolic | false (R02) |
| §5.3 map-based Check | P₀×I, P=∂P₀×I | figure-eight γ non-peripheral, γ×I not homotopic into ∂Â; double P₀×S¹ Seifert | holds |
| §6.1 (Lean) | T³; Sol bundle; Weeks | T³ normal ℤ, Seifert; Sol normal ℤ forces A^n=I or eigenvalue ±1, none, not Seifert; Weeks trivial centre | holds |
| §6.2 torus theorem | Σ(2,3,7) | ℤ² ≤ π₁, no incompressible torus → Seifert alternative | holds |
| §7.1 Checks | figure-eight group | ker(π₁→ℤ/k)∩⟨μ,λ⟩=⟨μᵏ,λ⟩ ∋ λ ≠ n⟨μ,λ⟩ for k≥2; ℤ[ω]/2 = 𝔽₄ (x²+x+1 irreducible mod 2) | holds |
| §7.2 Check | T²×I | K_n = nℤ², A∩K = nA, μ=1 | holds |
| §7.3 (H3) | M_v = K_v∩N_v | M_v∩A_e = νnA_e∩N_v = νnA_e since νnA_e ⊆ nA_e ⊆ N_v | holds |
| §7.4 (Lean) | handlebody; ℝP²×S¹ | F_g retract of π₁(#_g S²×S¹)=F_g; ℤ/2×ℤ RF; half-space charts cover boundary, any orientability = README | holds |
| §8.1 torsion (Lean) | T³; ℝP³#ℝP³; ℝP²×S¹ | ℤ³ torsion-free; ℤ/2∗ℤ/2 excluded by irreducibility; ℤ/2×ℤ excluded by orientability | holds |
| §8.2 core/coherence | ℚ; F₂×F₂ | ℚ not f.g. → no claim; F₂×F₂ not coherent → not a 3-manifold group | holds |
| §8.3 K̃ Check | ⟨a,b \| aba⁻¹=b⁻¹⟩ | a²ba⁻² = b, so a² central; C(a²) = π₁ non-abelian ⊃ ⟨a²,b⟩ index 2 | holds |
| §8.4 Table 2 | orientable list; AFW nonorientable | 1, ℤ/n, ℤ (S²×S¹, S¹×D²), ℤ², ℤ³; AFW omits S¹×Mb (ℤ²) and solid Klein bottle (ℤ) | README correct |
| §8.5 | L(7,1), L(7,2) | ±1^{±1} mod 7 = {1,6}, 2 ∉ → not homeomorphic | holds |
| §9.2 ℝP³#ℝP³ Check | deck action on π₂ = ℤ | −1, so f∘ρ ≃ f freely; inner automorphisms of D_∞ keep the factor classes, so Φ₁ keeps sides and orientation of the sphere | holds |

- Downstream use: `TauCeti.GeometrizationConjecture`, 7 clauses: closed orientable irreducible smooth M → Tau Ceti carriers; surgery flow → Poincare3D §§1.3, 7.2; late slices ≅ M → §3.1 (SingularRicciFlows §7.2 items 2–3); thick part → §3.2 (SingularRicciFlows §7.2 item 4, KL2008 Prop. 90.1/91.2); thin part graph manifold → §3.2 (KL2014 Thm 16.1 proved here); assembly → §1.4 (GraphManifolds §6.1, GeometricTopologyPartII §§8.1–8.2); finite π₁ → §§2.2–2.3.
- Downstream use: hyperbolization with cusps (§4.2), 6 clauses: torus-ended → §1.3 `HasTorusEnds`; irreducible → `TauCeti.IsSphereBoundsBall`; atoroidal → `TauCeti.IsAtoroidal` (GeometricTopologyPartII §8.2); not Seifert → `TauCeti.IsSeifertFibered`; closed case → §3.5; ends → GeometricTopologyPartII §8.4 with §3.4, transport by §1.3 and GeometricTopology §11.2 (Convention 1).
- Downstream use: residual finiteness (§7.4), 5 clauses: nonorientable → DifferentialGeometry Layer 2 plus ResidualFinitenessAndSubgroupSeparability §2.2; boundary → double (GeometricTopology §1.3, AFW Lemma 1.6) and Mathlib `Group.instResiduallyFiniteSubtypeMemSubgroup`; prime decomposition → GeometricTopology §8.2; free products → ResidualFinitenessAndSubgroupSeparability §8.2; irreducible pieces → §7.3.
- Source locators checked against the text: KL2008 Prop. 90.1, 91.2, (92.11), 92.12, Lemma 92.13, Remark 92.7, App. I; KL2014 Def. 1.2, §1.3, Thms 1.3, 16.1, 17.1, 17.3; AFW §§1.3–1.7, Lemmas 1.5–1.6, Thms 1.7–1.20, 2.1–2.5, 3.1–3.11, Table 2, (C.4); CFW §4.1, Remark 5.2, Thm 5.5; Thurston HS-I §7; Wilton–Zalesskii Def. 3.1, Lemmas 3.3–3.5, Thms 3.2, 3.6, 3.7; Morgan–Tian Thm 0.1, Cor. 0.2, Claim 18.8; Hatcher–Wahl Prop. 2.2 proof, §9.
- Library declarations opened at the pin: `TauCeti.GeometrizationConjecture`, `IsGeometricTorusDecomposition`, `isGeometricTorusDecomposition_of_isEmpty_of_isSeifertFibered` (`LowDimTopology/Geometrization.lean`); `IsPeripheralTorus`, `IsAtoroidal`, `isAtoroidal_iff_of_compactSpace` (`LowDimTopology/JSJDecomposition.lean`); `IsSeifertFibration`, `IsSeifertFibered`, `SolidTorus` (`LowDimTopology/SeifertFibration.lean`); `HyperbolicMetric` (completeness for its own distance), `IsHyperbolic` (`Riemannian/Hyperbolic.lean`); `IsFiniteVolumeHyperbolic`, `isFiniteVolumeHyperbolic_iff_isHyperbolic` (`Hyperbolic/FiniteVolume.lean`); `IsConnectedSumOf`, `IsPrimeManifold`, `IsIteratedConnectedSum`, `KneserPrimeDecompositionTheorem`, `IsAspherical`, `LensSpace`; Mathlib `Group.ResiduallyFinite`, `Group.IsFinitelyPresented`.
- Cross-roadmap citations resolved: 85, in the table below (main: GeometricTopology, GraphManifolds, SingularRicciFlows, Poincare3D, GraphsOfSpaces, FreeGroupsAndLimitGroups, TeichmullerGeometry, DifferentialGeometry; open heads: GeometricTopologyPartII, SeifertFiberedSpaces, ResidualFinitenessAndSubgroupSeparability, SphereSystemsInThreeManifolds, MinimalSurfacesInThreeManifolds, CharacteristicSubmanifoldsOfThreeManifolds, HyperbolizationOfHakenManifolds). All sections exist; 3 do not state what is used (R01, R04).
- Elaboration: `lake env lean` of `Suggested.lean` gives only `declaration uses sorry` warnings (9 theorems); `HasTorusEnds` and `hasTorusEnds_of_compactSpace` have real bodies; no `set_option`, no sorry'd data.
- Signatures: I put `#check @name` for all 11 declarations in one scratch copy and compared each elaborated type with its README statement. They agree in generality; no binder was lost (the file has no section `variable`s). One-tactic probe: only `hasTorusEnds_of_compactSpace` closes in one step (C01).
- Dependency check: `depcheck: 47 roadmaps, 157 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Overlap check: I read the scope of CharacteristicSubmanifoldsOfThreeManifolds, SeifertFiberedSpaces, HyperbolizationOfHakenManifolds, ScalarCurvatureAndHyperbolicVolume, PositivityOfUniversalPairings, SingularRicciFlows, GraphManifolds and GeometricTopology. Shared objects and their owners:
  - Seifert fibre space theorem: Haken and conditional cases are SeifertFiberedSpaces §6.2; the unconditional closed case is here, §6.1.
  - Torus theorem: the Haken and group forms are CharacteristicSubmanifoldsOfThreeManifolds §§5.3–5.4; the general form is here, §6.2. Its §5.4 says so.
  - Hyperbolization statements: here. HyperbolizationOfHakenManifolds says it gives a second proof of the Haken case and consumes only §1.3.
  - Statement of geometrization: GeometricTopology §8.6; its proof is here, §3.4.
  - Elliptization: proved here, §2.2, which discharges GeometricTopology §8.6's statement.
  - Laudenbach in M_{n,s}: SphereSystemsInThreeManifolds §4.3, which excludes the general case owned here.
  - Ownership against the open pull requests was checked through their heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphManifolds §2.1 | yes | yes | boundary, interior comparison |
| 1.1 | GraphManifolds §4.1 | yes | yes | graph-manifold decompositions |
| 1.1 | GeometricTopology §1.3 | yes | yes | collars, gluing |
| 1.1 | GeometricTopology §2.1 | yes | yes | smooth embeddings locally flat |
| 1.1 | GeometricTopology §8.4 | yes | yes | V(p, q) models |
| 1.2 | GeometricTopology §§1.3, 8.1–8.3 | yes | yes | loop theorem, prime, Haken |
| 1.2 | GraphsOfSpaces §6.2 | yes | yes | gluing along collars |
| 1.2 | FreeGroupsAndLimitGroups §4.3 | yes | yes | vertex groups inject |
| 1.3 | GeometricTopology §§1.3, 7.3 | yes | yes | collars; cusps |
| 1.3 | GeometricTopologyPartII §8.2 | yes | yes | peripheral-torus comparison |
| 1.3 | CharacteristicSubmanifoldsOfThreeManifolds §2.1 | yes | yes | applied in compact T²×[a,b] |
| 1.4 | GraphManifolds §6.1 | yes | yes | under JSJ hypotheses |
| 1.4 | GeometricTopologyPartII §§8.1, 8.2 | yes | yes | discharge those hypotheses |
| 1.4 | GeometricTopology §§7.3, 8.4 | yes | yes | |
| 2.1 | SingularRicciFlows §7.2 | yes | yes | item 2 extinction |
| 2.1 | Poincare3D §§1.3, 6.2, 7.2, 12.1 | yes | yes | reconstruction from finite history |
| 2.1 | GeometricTopology §§8.1, 8.2 | yes | yes | |
| 2.1 | FreeGroupsAndLimitGroups §4.11 | yes | yes | Kurosh |
| 2.2 | GeometricTopology §8.6 | yes | yes | elliptization statement |
| 2.3 | GeometricTopology §8.6 | yes | yes | closed spherical ⇒ Seifert |
| 2.4 | GeometricTopology §5.4.2 | yes | yes | lens classification |
| 2.4 | GeometricTopology §§8.4, 8.6 | yes | yes | |
| 3.1 | SingularRicciFlows §7.2 | yes | yes | items 2 (uniform form), 3 |
| 3.1 | Poincare3D §12.1 | yes | yes | |
| 3.1 | GeometricTopology §8.1 | yes | yes | asphericity |
| 3.2 | SingularRicciFlows §7.2 | yes | yes | items 3, 4, 6 |
| 3.2 | Poincare3D §7.2 | yes | yes | |
| 3.4 | Poincare3D §1.3 | yes | yes | normalized metric |
| 3.4 | GeometricTopology §§8.1, 8.6 | yes | yes | |
| 3.4 | GeometricTopologyPartII §§8.1, 8.4 | yes | yes | §8.4 under hypothesis |
| 3.5 | SingularRicciFlows §7.2 | yes | yes | homotopy-ball step |
| 3.5 | GeometricTopology §7.2 | yes | yes | no ℤ² stated in a Check |
| 3.5 | GeometricTopology §§7.3, 8.4 | yes | yes | |
| 3.5 | GeometricTopology §8.6 | yes | no | closed Seifert only (R01) |
| 3.5 | GeometricTopologyPartII §8.1 | yes | yes | |
| 4.1 | GeometricTopology §8.1 | yes | yes | |
| 4.1 | GeometricTopologyPartII §§8.2, 8.4 | yes | yes | |
| 4.1 | MinimalSurfacesInThreeManifolds §6.6 | yes | yes | closed case, as used |
| 4.1 | CharacteristicSubmanifoldsOfThreeManifolds §6.5 | yes | yes | Prop. 1.9 |
| 4.1 | GeometricTopology §8.6 (text only) | yes | no | closed only; not on *Needs* (R01) |
| 4.2 | GeometricTopology §7.3 | yes | yes | Mostow–Prasad |
| 4.2 | GeometricTopologyPartII §8.4 | yes | yes | |
| 5.1 | GeometricTopology §§8.3, 8.4 | yes | yes | vertical/horizontal |
| 5.1 | GraphManifolds §2.8 | yes | yes | cut ⇒ I-bundle |
| 5.1 | SeifertFiberedSpaces §3.3 | yes | no | vertical annulus not stated (R04) |
| 5.1 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | yes | yes | gluing lemma |
| 5.2 | GeometricTopology §§7.1, 7.2, 11.2 | yes | yes | |
| 5.2 | TeichmullerGeometry §5.1 | yes | yes | |
| 5.2 | CharacteristicSubmanifoldsOfThreeManifolds §§2.1, 2.2 | yes | yes | |
| 5.3 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1, 3.1 | yes | yes | §1.5 wording (C03) |
| 5.3 | GeometricTopology §§7.3, 11.2 | yes | yes | |
| 5.3 | HyperbolizationOfHakenManifolds Convention 3 | yes | yes | later roadmap (C02) |
| 6.1 | SeifertFiberedSpaces §6.2, Layer 2 | yes | yes | |
| 6.2 | CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 5.4 | yes | yes | |
| 6.2 | GeometricTopology §8.1 | yes | yes | |
| 7.1 | GeometricTopology §§7.1, 7.3 | yes | yes | |
| 7.1 | GeometricTopologyPartII §1.2 | yes | yes | Culler lifting |
| 7.1 | ResidualFinitenessAndSubgroupSeparability §§3.1, 3.2 | yes | yes | module form in §3.1 |
| 7.2 | SeifertFiberedSpaces §§7.1, 7.3 | yes | yes | product cover, LERF |
| 7.2 | GraphManifolds §2.7 | yes | yes | |
| 7.3 | GeometricTopologyPartII §8.1 | yes | yes | |
| 7.3 | SeifertFiberedSpaces §7.3 | yes | yes | |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §9.2 | yes | yes | (H1)–(H3) match |
| 7.4 | DifferentialGeometry Layer 2 | yes | yes | orientation double cover |
| 7.4 | GeometricTopology §8.2 | yes | yes | |
| 7.4 | ResidualFinitenessAndSubgroupSeparability §§2.2, 8.2 | yes | yes | Gruenberg |
| 8.1 | GeometricTopology §§8.1, 8.2 | yes | yes | |
| 8.1 | FreeGroupsAndLimitGroups §§4.3, 4.11 | yes | yes | |
| 8.2 | GeometricTopology §§1.3, 8.1 | yes | yes | |
| 8.2 | FreeGroupsAndLimitGroups §§4.3, 4.11 | yes | yes | Grushko |
| 8.3 | GeometricTopology §7.3 | yes | yes | |
| 8.3 | GeometricTopologyPartII §8.1 | yes | yes | |
| 8.3 | SeifertFiberedSpaces Layer 2 | yes | yes | |
| 8.3 | FreeGroupsAndLimitGroups §4.3 | yes | yes | |
| 8.3 | CharacteristicSubmanifoldsOfThreeManifolds §6.5 | yes | yes | centralizer theorem |
| 8.4 | GeometricTopology §§8.2, 8.4, 8.6 | yes | yes | |
| 8.4 | FreeGroupsAndLimitGroups §4.11, Layer 4 | yes | yes | |
| 8.5 | GeometricTopology §§7.3, 8.3 | yes | yes | |
| 8.5 | SeifertFiberedSpaces Layer 2 | yes | yes | §2.4 |
| 8.5 | CharacteristicSubmanifoldsOfThreeManifolds §§7.1–7.2 | yes | yes | |
| 9.1 | SphereSystemsInThreeManifolds §§1.3, 4.2 | yes | yes | |
| 9.2 | SingularRicciFlows §7.2 | yes | yes | |
| 9.2 | SphereSystemsInThreeManifolds §§4.2, 4.3 | yes | yes | |
| 9.2 | GeometricTopology §3.3 | yes | yes | disc theorem |

Source independence: 14 passages compared with 7 sources (Aschenbrenner–Friedl–Wilton, KL2008, KL2014, Calegari–Freedman–Walker, Wilton–Zalesskii, Thurston HS-I, Hatcher–Wahl), none shared beyond forced definitions and formulas; largest share Aschenbrenner–Friedl–Wilton, 32 of about 140 source mentions; contents compared with Aschenbrenner–Friedl–Wilton (arXiv v3 contents): independent (Layer 8 takes its selection from their Chapters 1–3 in its own order: 8.3 ↔ Ch. 3 before 8.4 ↔ §1.7 and 8.5 ↔ Ch. 2).

Research link: Layers 3–4 prove Perelman's geometrization (Perelman 2003; Kleiner–Lott 2008, 2014; Morgan–Tian 2007), the input of Agol's virtual Haken theorem (2013); Calegari–Freedman–Walker (2010) use the acylindrical hyperbolization of §§5.2–5.3 (their Remark 5.2) and residual finiteness. This rests on the README and on Calegari–Freedman–Walker §5, which I read.

Scope: mainstream mathematics — geometrization and its consequences, carried by Kleiner–Lott, Geom. Topol. 12 (2008), and Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010) (venues verified from the arXiv journal references); Morgan–Tian, Clay Math. Monogr. 3 (2007), and Aschenbrenner–Friedl–Wilton, EMS (2015), as cited. No cited author matches the pull request's author.

## Not verifiable

- Laudenbach, Astérisque 12 (1974), Théorème III.1.3 and Lemme V.4.2: the sources service found no legal copy; Hatcher–Wahl, §9, cite the same locators.
- Thurston, Bull. Amer. Math. Soc. 6 (1982), Theorem 2.6: the publisher's page refused access (HTTP 403).
- Scott, J. London Math. Soc. (2) 7 (1973): the publisher's page refused access (HTTP 403); the statement was checked through Aschenbrenner–Friedl–Wilton (C.4).
- Orlik, LNM 291, Chapter 6: paywalled; read only as Aschenbrenner–Friedl–Wilton cite it.
- Hempel 1987 and Hempel 1976, Jaco–Shalen Memoir 220, Hamilton 2001, Long–Niblo 1991, Scott 1983: not fetched; read through Aschenbrenner–Friedl–Wilton and Wilton–Zalesskii, who quote them.
- Aschenbrenner–Friedl–Wilton: read in arXiv v3; numbering not compared with the EMS edition.

Automatic checks set aside as false positives: one TeX-syntax hit on README line 1076, a superscript `x^{±1}` that lies inside a code span opened on the previous line.

## Source issues

- **Error** in Aschenbrenner–Friedl–Wilton (arXiv:1205.0202v3) at Theorem 1.13, p. 13: the source says a compact orientable irreducible manifold with empty or toroidal boundary, atoroidal and with infinite π₁, is hyperbolic; it should exclude S¹×D², T²×[0,1] and the twisted I-bundle over the Klein bottle, which satisfy the hypotheses; affects a stated result.
- **Error** in Aschenbrenner–Friedl–Wilton (arXiv:1205.0202v3) at Table 2, p. 20: the source says the table lists all compact 3-manifolds with abelian π₁; it should also list the nonorientable S¹ × Möbius band (ℤ²) and the solid Klein bottle (ℤ); affects a stated result.

## For the human reviewers

- none
