Verdict: design
Name: RicciFlatManifoldsAndSpecialHolonomyDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It states definitions in the generality the research papers under Sources
need. With each definition it states the few computed checks that show the formal definition is
the intended one. It proves no theorem of those papers. The filed text (packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/filed.md)
is its specification, with the corrections below.

**Owned here.** No roadmap on main, in an open roadmap pull request or on the board defines any of
these:

- **G₂ linear algebra.** The standard 3-form φ₀ on ℝ⁷. Positive 3-forms on a 7-dimensional space
  and the metric and orientation they determine. The compact group G₂ as the stabiliser of φ₀ in
  GL(7, ℝ).
- **Calabi–Yau geometry with model ends.** Metric Calabi–Yau manifolds: Kähler, with a normalised
  parallel holomorphic volume form. Riemannian, Kähler and Calabi–Yau cones. Asymptotically
  conical (AC) Riemannian, Kähler and Calabi–Yau manifolds. The Candelas–de la Ossa metrics.
  Asymptotically cylindrical (ACyl) Riemannian manifolds, Calabi–Yau cylinders and ACyl Calabi–Yau
  manifolds.
- **G₂-structures and holonomy.** G₂-structures on 7-manifolds and torsion-free G₂-structures. The
  Riemannian holonomy group and metrics with holonomy G₂. Homotopy of G₂-structures, spin
  diffeomorphisms, and the moduli space of G₂-metrics with its variants.
- **Hypersymplectic 4-manifolds.** Hypersymplectic structures, the G₂-structure they define on
  X × T³, and torsion-free hypersymplectic structures.
- **Twisted connected sums.** Building blocks. Polarising lattices and configurations. The
  ϑ-hyperkähler rotation between two K3 surfaces. The ϑ-twisted (extra-twisted) connected sum,
  with the rectangular case ϑ = π/2.
- **Compact irreducible holomorphic symplectic (IHS) manifolds.** The real and the primitive
  integral Beauville–Bogomolov–Fujiki (BBF) form. Its ℓ-adic transport along specified lifting and
  comparison data. The Fujiki constant and the Riemann–Roch polynomial. Deformation equivalence of
  compact complex manifolds and the K3^[n] deformation type. Lagrangian fibrations.

**Organisation (for the design to fix).** The filed text has three layers. The mathematics needs
more, and the design should derive the layers from what the final targets need:

- G₂ linear algebra comes first. Both the G₂-structures and the T³ × X form of hypersymplectic
  structures use it.
- Calabi–Yau manifolds, cones and ends come next. The twisted connected sum uses ACyl Calabi–Yau
  threefolds. The Candelas–de la Ossa metric uses AC Calabi–Yau manifolds.
- G₂-structures and holonomy follow, then hypersymplectic structures, which use the G₂-structure
  on X × T³.
- Twisted connected sums use ACyl, G₂-structures and lattices.
- The IHS layer is independent of the others.

The filed list puts "Homotopy of G₂-structures" after the moduli space that uses it. That order is
reversed: a definition comes before its first use.

**Cited, not redefined (filed entries that are owned elsewhere).** The census reading behind the
filed text says that no roadmap states the 22 definitions. That is wrong for three of them, all in
the open pull request #6774 (HyperkahlerAndQuaternionKahlerGeometryDictionary, position 513 of the
merge order):

- **"Hyperkähler manifold"** (the filed entry with 6 papers) is
  HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1. That section covers every dimension 4m,
  the closed-triple criterion and Ricci-flatness. Hyperkähler triples on oriented 4-manifolds are
  its §1.2.
- **"Hyperkähler rotation"**, the rotation of the triple on one hyperkähler manifold, is its §1.3,
  the twistor sphere.
- **"Definite triple of 2-forms"** is its §0.2, with the normalisation ω_a ∧ ω_b = 2Q_ab μ.

This roadmap cites those sections and does not restate them. The filed checks of these three
entries become checks of the sections here that use them.

There is a homonym to keep apart. The "hyperkähler rotation r : Σ₊ → Σ₋" of the twisted connected
sum is a different object: an isometry between two K3 surfaces with a prescribed action on their
triples (CHNP15 Definition 3.9; Nor23 Definition 1.8 with angle ϑ). It is owned here, under the
name *ϑ-hyperkähler rotation between K3 surfaces*, and is compared with §1.3 there.

**Comparison only.**

- ExceptionalThetaCorrespondencesForG2 §0.1 (main) defines Aut(O) for an octonion algebra over a
  field, that is the split group G₂. The compact G₂ here is a different real form. The design
  compares the two through the real division octonions `TauCeti.DivisionOctonionReal`.
- DonaldsonThomasTheoryDictionary (open pull request #6898) defines algebraic Calabi–Yau
  threefolds (smooth projective with K_X ≅ O_X). The metric notion here is compared with it.
- MeanCurvatureFlowDictionary §2.4 (open pull request #6329) defines asymptotically conical
  *hypersurfaces*, a different object with the same words.

**Outside this roadmap.** These are left out, as filed:

- the existence theorems (Tian–Yau, Conlon–Hein, Joyce, Kovalev's gluing theorem: Kov03
  Theorem 5.34, CGN25 Theorem 2.1);
- gluing and deformation theory, Joyce's moduli theorem, the G₂-Laplacian and hypersymplectic
  flows;
- Beauville's decomposition, the global Torelli theorem, and Matsushita's theorems (Mat99
  Theorem 2, Mat01 Theorem 1, Mat00 Theorem 1), which are cited, not stated.

Other roadmaps keep their objects: asymptotically Euclidean ends (PositiveMass), gravitational
instantons and ALE/ALF/... ends (HyperkahlerAndQuaternionKahlerGeometryDictionary Layer 4), K3
surfaces (K3Surfaces), calibrations (CalibratedGeometry), and the resolved conifold as a variety
(MinimalModelProgramDictionary §6.2).

## Final targets

Each final target is a numbered definition section with its own Needs line and its checks. The
filed checks (filed.md) are kept unless a check turns out false. Notation and normalisations are
fixed once in Conventions with computed witnesses (see Risks: conventions). Where the filed wording
is a special case, the general definition is a final target beside it, and the filed one stays as
filed.

**G₂ linear algebra**

1. **The standard 3-form and positive 3-forms.**
   - Statement: φ₀ = e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶ on ℝ⁷. The symmetric form
     B_φ(u, v) = (1/6)(ι_uφ)∧(ι_vφ)∧φ is valued in Λ⁷. A 3-form φ on a 7-dimensional real space
     is *positive* (a G₂-form) when some linear isomorphism carries it to φ₀. A positive φ
     determines a metric g_φ and an orientation with B_φ = g_φ ⊗ vol_φ.
   - Locators: CHNP15 eqs. (2.2)–(2.3), Definitions 2.11–2.12; Bry05 eq. (2.1), Definition 3.
   - Checks (filed): B_{φ₀}(e₁, e₁) = e¹²³⁴⁵⁶⁷ (verified: (ι_{e₁}φ₀)² ∧ φ₀ = 6e¹²³⁴⁵⁶⁷); e¹²³ is
     not positive; the dimension count 49 − 35 = 14.
2. **The compact group G₂.**
   - Statement: G₂ = {g ∈ GL(7, ℝ) : g*φ₀ = φ₀}, a closed subgroup of SO(7).
   - Cited theorems: compactness, connectedness, dimension 14, and the open orbit of φ₀ (CHNP15
     Proposition 2.4; Bry05 Definition 1 and the theorem of Schouten it quotes). The comparison
     with the automorphisms of the octonions preserving 1 is the opening of CHNP15 §2. The
     comparison with the split G₂ is ExceptionalThetaCorrespondencesForG2 §0.1.
   - Note: the filed text says that "RepresentationTheory/RootSystems has only its root system".
     The search agrees: no roadmap or library defines the compact G₂.

**Calabi–Yau manifolds, cones and ends**

3. **Calabi–Yau manifold (metric).**
   - Statement: a Kähler manifold (M, g, J) with a normalised holomorphic volume form Ω in the
     sense of CalibratedGeometry 5.3, which is then parallel, so g is Ricci-flat.
   - Normalisation: the papers' normalisation ωⁿ = i^{n²} Ω ∧ Ω̄ (CH24 Definitions 1.3–1.4)
     differs from CalibratedGeometry's unitary-frame one by a positive constant. Both are stated,
     with the constant computed (n = 1: |Ω(e)|² = 1/2 against 1).
   - Comparison: HHN15 Remark 1.2 defines Calabi–Yau by holonomy in SU(n).
4. **Riemannian, Kähler and Calabi–Yau cones.**
   - Statement: the cone metric dr² + r²g_L on ℝ_{>0} × L over a closed connected Riemannian
     manifold L (LengthSpacesAndPointedLimitsDictionary §3.1; RiemannianGeometry §1.3 warped
     products). A Kähler cone is such a cone with a parallel complex structure J₀, with
     ω₀ = (i/2)∂∂̄r². A Calabi–Yau cone is a Ricci-flat Kähler cone with trivial K_C and a
     parallel holomorphic volume form Ω₀ normalised as in item 3.
   - Locators: CH24 Definitions 1.1–1.3; CH13 Definitions 1.5, 1.7, 1.9.
   - Checks (filed, all verified): flat ℂⁿ with dilations acting by e^{nt} on Ω₀; ℂ⁴/{±1} is a
     Calabi–Yau cone and ℂ³/{±1} is not; on the conifold r ∝ |z|^{2/3} and the residue form has
     degree 3 in r.
5. **Asymptotically conical manifolds.**
   - General final target: a complete Riemannian manifold asymptotic to a Riemannian cone through
     a diffeomorphism of ends, with polynomial decay of all g₀-covariant derivatives of Φ*g − g₀
     (CH13 Definition 1.11).
   - Filed target, kept: the AC Kähler metric, which adds decay of Φ*J − J₀ with a second rate;
     Φ need not be holomorphic (LZ26 Definition 2.5).
   - Filed target, kept: the AC Calabi–Yau manifold, which adds decay of Φ*Ω − Ω₀, with the
     papers' negative-rate convention λ₁, λ₂ < 0 (CH24 Definition 1.4, Remark 1.5).
   - Checks:
     - the Eguchi–Hanson space (HyperkahlerAndQuaternionKahlerGeometryDictionary §2.2 and §3.2) is
       AC Calabi–Yau with cone ℂ²/{±1} and rate −4;
     - in complex dimension 2 with a flat cone ℂ²/Γ, the AC condition agrees with the ALE ends of
       HyperkahlerAndQuaternionKahlerGeometryDictionary §4.2–§4.3;
     - with the flat cone ℝ^{2n}, the AE ends of PositiveMass 0.1 decay only for |α| ≤ 2, which
       makes them a weaker class: the AC condition implies the AE one, not conversely;
     - scaling and phase rotation e^{iθ}Ω (filed).
6. **Candelas–de la Ossa metrics.**
   - Statement: on the small resolution of the conifold (MinimalModelProgramDictionary §6.2, whose
     equation xy = zw is a linear change of the filed z₁² + ⋯ + z₄² = 0), the
     SU(2) × SU(2)-invariant Ricci-flat Kähler metrics g_a, a > 0, given by an explicit Kähler
     potential in the radial variable.
   - Locators: CdlO90 (uncertified: paywalled; cite only by its pages, or through an open
     restatement); CH24 Theorem C(1).
   - Checks (filed): homothety in a; AC Calabi–Yau with the conifold cone; the exceptional ℂP¹ is
     calibrated by CalibratedGeometry 4.3; the SU(2) × SU(2) action.
7. **Asymptotically cylindrical manifolds.**
   - General final target: an ACyl Riemannian manifold with exponential decay to a product
     cylinder over a closed cross-section (HHN15 Definition 1.1). An ACyl Calabi–Yau manifold of
     any complex dimension is a Calabi–Yau manifold that is ACyl.
   - Filed target, kept: the ACyl Calabi–Yau threefold with a Calabi–Yau cylinder
     ℝ₊ × S¹ × Σ over a hyperkähler K3 surface Σ, with Ψ*ω − ω∞ and Ψ*Ω − Ω∞ exact with
     exponentially decaying primitives (CHNP15 Definitions 3.1 and 3.3; CGN25 §2.1, eq. (7)).
   - Checks (filed): ω₀³/6 = (i/8)Ω₀ ∧ Ω̄₀ = dt ∧ du ∧ vol_Σ (verified with ω_I² = 2 vol_Σ); the
     model is closed; phase rotation.

**G₂-structures and holonomy**

8. **G₂-structure on a 7-manifold.**
   - Statement: a smooth 3-form that is positive at every point (item 1). The design states it
     equivalently as a reduction of the frame bundle to G₂ (SmoothBundlesConnections B2.5). On a
     spin manifold it corresponds to a unit spinor up to sign (SpinGeometry Layers 4–5), as a
     cited comparison.
   - Locators: CHNP15 Definition 2.29 and Remark 2.30; Bry05 Definition 2; CGN25 §1.1.
9. **Torsion-free G₂-structure.**
   - Statement: ∇^{g_φ}φ = 0.
   - Cited theorem: the equivalence with dφ = 0 and d∗_φφ = 0 (Bry05 Proposition 2 and Remark 6,
     after Fernández–Gray).
   - Locator: CHNP15 Definition 2.31.
   - Checks (filed): φ₀ on ℝ⁷ and T⁷; dθ∧ω + Re Ω on S¹ × V for a Calabi–Yau threefold, with the
     sign checked against the convention (CGN25 eq. (8)); λ³φ.
10. **Riemannian holonomy group.**
    - Statement: the holonomy group, based at a point, of the Levi-Civita connection on the
      orthonormal frame bundle. These are SmoothBundlesConnections B5.2 and B2.5 specialised.
    - Why here: no roadmap names it (see Risks). The filed text needs it for "holonomy G₂".
11. **G₂-holonomy metric.**
    - Statement: Hol(g) is conjugate to G₂ in SO(7). The variant "holonomy contained in G₂" is
      the metric of a torsion-free G₂-structure.
    - Locator: CHNP15 Definition 2.32 and the remark before it.
    - Checks (filed): T⁷ is in the "contained in" variant only; the holonomy principle.
12. **Spin diffeomorphism and homotopy of G₂-structures.**
    - Statement: a spin diffeomorphism is a diffeomorphism with a lift to a fixed spin structure
      (SpinGeometry §4.4 for the torsor of lifts). G₂-structures are homotopic when joined by a
      path of G₂-structures. They are homotopic up to (spin) diffeomorphism when one is homotopic
      to a pullback of the other by such a map.
    - Cited comparison: homotopy classes of G₂-structures correspond to homotopy classes of
      nowhere-vanishing spinors (CGN25 §1.1 and Introduction).
    - Checks (filed): equivalence relations; φ₀ and −φ₀ are not homotopic; isotopic
      diffeomorphisms act trivially.
13. **Moduli space of G₂-metrics.**
    - Statement: the metrics with holonomy G₂ (or contained in G₂) on a closed 7-manifold, with the
      C^∞ topology, modulo pullback by Diff(M) (GeometricTopology §3.1). The variants fix a
      homotopy class of G₂-structures, or divide by spin diffeomorphisms.
    - Locator: CGN25 Introduction (questions (i)–(iii) and the paragraph after them).
    - Note: Joyce's theorem that this space is a manifold is not part of the definition.

**Hypersymplectic 4-manifolds**

14. **Hypersymplectic structure.**
    - Statement: on an oriented 4-manifold, a triple of closed 2-forms that is definite at every
      point (HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2). Each form is then symplectic.
      With a computed orientation check, the 3-form dt¹²³ − Σ dt^i ∧ ω_i on X × T³ is a closed
      G₂-structure exactly when the triple is hypersymplectic.
    - Locators: FY17 §1, eq. (2), Lemma 2.2; Liu24 eq. (1) and Definition 2.1; SZ24
      Definition 2.9.
    - Checks (filed): hyperkähler triples of K3Surfaces §2.1 and of
      HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 are hypersymplectic; GL(3)-invariance.
15. **Torsion-free hypersymplectic structure.**
    - Statement: with ω_i ∧ ω_j = 2Q_ij μ and det Q = 1, the condition d(Q^{ij}ω_j) = 0 for each i.
      Equivalently, the G₂-structure of item 14 is torsion-free (a lemma).
    - Locators: Liu24 Definition 2.1 and §5.1, eq. (45); FY17 §2.
    - Checks (filed): hyperkähler triples are torsion-free hypersymplectic; Q does not depend on μ.

**Twisted connected sums**

16. **Building block.**
    - Statement: a nonsingular projective threefold Z with a fibration f : Z → ℙ¹ satisfying the
      following. The class −K_Z is primitive. The fibre S = f*(∞) is a smooth K3 surface with
      S ∼ −K_Z. The image N of H²(Z) → H²(S) is primitive in the K3 lattice. H³(Z) is
      torsion-free.
    - Locator: CHNP15 Definition 3.5.
    - Cited comparison: Z ∖ S carries ACyl Calabi–Yau structures (CHNP15 Theorem 3.4).
17. **Polarising lattice and configuration.**
    - Statement: N is the image of H²(V; ℤ) → H²(Σ; ℤ), or of H²(Z; ℤ) → H²(S; ℤ), with the
      induced form. A configuration of two such lattices is a pair of embeddings into the K3
      lattice L, up to O(L).
    - Locators: CGN25 Definitions 2.2–2.3; CHNP15 Definition 3.5.
    - Lattices are those of Completed/IntegralLattices; the K3 lattice is K3Surfaces §2.1.
    - Checks (filed): N is even; the ℙ³ block gives ⟨4⟩; primitivity is a hypothesis, not part of
      the definition.
18. **ϑ-hyperkähler rotation between K3 surfaces.**
    - Statement: r : Σ₊ → Σ₋ with r*ω^K₋ = −ω^K₊ and r*(ω^I₋ + iω^J₋) = e^{iϑ}(ω^I₊ − iω^J₊). The
      case ϑ = π/2 is r*ω^I₋ = ω^J₊, r*ω^J₋ = ω^I₊.
    - Locators: Nor23 eq. (1.7), Definition 1.8; CHNP15 Definition 3.9; CGN25 eq. (10); Kov03 §4.
    - Note: this is distinct from HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 (see
      Scope).
19. **Twisted connected sum.**
    - General final target: Nordström's ϑ-twisted (extra-twisted) connected sum of two ACyl
      Calabi–Yau threefolds with free cyclic actions, glued at neck length ℓ along T² × Σ by a
      ϑ-hyperkähler rotation and an orientation-reversing isometry of tori. It carries a closed
      G₂-structure of exponentially small torsion (Nor23 eqs. (1.6)–(1.7), Theorem 1.9 and
      Construction 1.10; CGN25 §2.2, eqs. (10)–(15)).
    - Filed target, kept: the rectangular case ϑ = π/2 with trivial groups (Kov03; CHNP15
      eqs. (3.10)–(3.11)).
    - Gluing along the boundary is GeometricTopology §1.3.
    - Checks (filed): (θ, t, α, x) ↦ (α, −t, θ, r(x)) pulls φ₋ back to φ₊ exactly for a π/2-rotation
      (verified term by term); ϑ = π/2 recovers the rectangular sum.

**Compact IHS manifolds**

20. **Compact irreducible holomorphic symplectic manifold.**
    - Statement: a compact, Kähler, simply connected complex manifold with H⁰(Ω²) spanned by an
      everywhere nondegenerate form (Huy99 1.1).
    - Why here: HyperkahlerAndQuaternionKahlerGeometryDictionary puts these explicitly outside its
      scope.
    - Comparison: with HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1 through the Calabi–Yau
      theorem (cited).
21. **Beauville–Bogomolov–Fujiki form.**
    - Statement: the real form f(α) = (n/2)∫α²(σσ̄)^{n−1} + (1 − n)(∫ασ^{n−1}σ̄ⁿ)(∫ασⁿσ̄^{n−1}) with
      ∫(σσ̄)ⁿ = 1. The form q_X is the positive multiple of f that is a primitive integral form on
      H²(X, ℤ), positive on Kähler classes.
    - Locators: Huy99 1.9; DHMV24 §2.1.
    - ℓ-adic transport, general form: for a smooth projective variety over a field with specified
      smooth proper lifting to characteristic zero, with a complex fibre that is IHS and with
      specified comparison data, the form transported to H²_ét(X_k̄, ℤ_ℓ(1)). The data and any
      independence statement are kept explicit (EtaleCohomologyFoundations §F.2.2 and Layer EC.6).
    - ℓ-adic transport, filed instance: moduli spaces of sheaves on K3 surfaces, with the form
      characterised by (2n)! q(α)ⁿ = (n!)2ⁿ α^{2n} (Cha16 Theorem 2.4 (iii), eq. (2.1)).
    - Checks (filed): n = 1 gives the cup product; σ ↦ e^{iθ}σ leaves f unchanged.
22. **Fujiki constant.**
    - Statement: the positive rational c_X with ∫α^{2n} = c_X q_X(α)ⁿ. Fujiki's relation is a cited
      input.
    - Locators: DHMV24 §2.1, eq. (3); Huy99 1.11.
    - Checks (filed): K3 gives 1; rescaling q by λ rescales c_X by λ^{−n}.
23. **Riemann–Roch polynomial.**
    - Statement: P_X(t) = Σ a_i tⁱ, with ∫α^{2i} td_{2n−2i}(X) = (2i)! a_i q_X(α)ⁱ. Todd classes
      come from CharacteristicClasses. The identity χ(L) = P_X(q_X(c₁L)) is cited, and so are the
      properties P_X(0) = n + 1 and a_n = c_X/(2n)!.
    - Locator: DHMV24 §2.2, eq. (6), properties (a)–(b).
    - Checks (filed, verified): K3 gives t/2 + 2; K3^[2] gives (t + 6)(t + 4)/8; P(0) = n + 1;
      a_n = c_X/(2n)!.
24. **Deformation equivalence and K3^[n] type.**
    - General final target: compact complex manifolds are deformation equivalent when chains of
      smooth proper holomorphic families over connected bases join them. Non-projective Kähler
      fibres are allowed.
    - Filed target, kept: X is of K3^[n] type when deformation equivalent to the Hilbert scheme
      S^[n] of a K3 surface (SchemeAndStackFoundations §4.14 for S projective, analytified by
      ComplexComparisonPartII §C-1.1).
    - Locators: MSYZ25 §1 and footnote 1; Cha16 Theorem 2.4 (i).
    - Checks (filed): dimension; n = 1 gives the K3 surfaces. Optional check: the lattice
      Λ_K3 ⊕ ⟨2 − 2n⟩ for n ≥ 2 (MSYZ25 §1), cited.
25. **Lagrangian fibration.**
    - Statement: for a holomorphic symplectic manifold (X, σ) of dimension 2n, a proper surjective
      holomorphic map with connected fibres onto a normal complex space of dimension n whose
      smooth fibres are Lagrangian.
    - Locators: DHMV24 §3, opening paragraphs; Mat99 Theorem 2 and the Example after it (S^[n] → ℙⁿ).
    - Cited theorems (Matsushita): Mat01 Theorem 1 (fibrations of projective IHS manifolds are
      Lagrangian) and Mat00 Theorem 1 (equidimensionality).
    - Checks (filed): elliptic K3; S^[n] → ℙⁿ; the product S₁ × S₂ → S₁ is not Lagrangian.

Each Needs line names the sections it uses and nothing else. `Suggested.lean` declares the
definitions the pinned libraries can express: items 1–2, 8–9 and 14–15 are statable with Mathlib's
alternating maps and Tau Ceti's smooth forms, Hodge star and Kähler forms; items 3–5 and 7 with Tau
Ceti's Levi-Civita connection and Kähler carriers. It states the short checks as theorems. Items
whose carriers are missing are README targets only (see Risks).

## Suppliers

All are on main or earlier in the merge order. Three are open dictionary pull requests, already in
the merge order before this roadmap.

**Open pull requests.**

- **HyperkahlerAndQuaternionKahlerGeometryDictionary** (#6774, order 513): §0.2 definite triples;
  §1.1 hyperkähler structures; §1.2 hyperkähler triples on 4-manifolds; §1.3 twistor sphere and
  rotations; §2.2 and §3.2 the Eguchi–Hanson space; §4.2–§4.3 model ends and ALE ends (checks).
- **MinimalModelProgramDictionary** (#6482, order 404): §6.2 the resolved conifold.
- **LengthSpacesAndPointedLimitsDictionary** (#6314, order 511): §3.1 the cone metric; §2.4
  asymptotic cones (check).

**On main.**

- **CalibratedGeometry:** 5.3 (normalised holomorphic volume forms); 4.3 (Kähler metrics, complex
  submanifolds calibrated); Layer 1 (comass, for the comparison check of item 1). It excludes
  exceptional holonomy.
- **ComplexKahlerGeometry:** Kähler manifolds, canonical bundle, Hodge decomposition.
- **RiemannianGeometry:** §1.1 curvature identities, §1.3 warped products; Levi-Civita connection
  and Ricci tensor through Tau Ceti.
- **SmoothBundlesConnections:** B2.5 (frame bundles and reductions to closed subgroups); B3.3;
  B5.2 (holonomy and Ambrose–Singer).
- **SpinGeometry:** Layer 4 (§4.2 spin lifts, §4.4 the torsor of lifts) and Layer 5 (spinor
  bundles).
- **GeometricTopology:** §1.3 (gluing along the boundary); §3.1 (Diff(M)).
- **PositiveMass:** 0.1 (AE ends, comparison).
- **K3Surfaces:** §2.1 (Ricci-flat metrics, quaternionic structure, cup lattice Λ); §3.1
  (families); §5.2 (twistor families).
- **Completed/IntegralLattices:** lattices, primitivity, signature.
- **Completed/HopfRinow:** completeness.
- **FourManifolds:** intersection forms.
- **DifferentialGeometry:** Layers 0–2 (forms, d, orientation).
- **AlgebraicTopology:** singular cohomology and cup products.
- **CharacteristicClasses:** Chern and Todd classes.
- **SchemeAndStackFoundations:** §4.14 (Hilbert schemes); §5.8 (HRR, algebraic case, comparison).
- **ComplexComparisonPartII:** §C-1.1 and §C-1.3 analytification; complex analytic spaces.
- **ComplexTori.**
- **EtaleCohomologyFoundations:** §F.2.2 (smooth base change); Layer EC.6 (adic coefficients).
- **ExceptionalThetaCorrespondencesForG2:** §0.1 (comparison only).

**Libraries.**

- **Mathlib:** exterior powers and alternating maps; `Matrix.PosDef`; quadratic forms;
  `IsManifold`; `CovariantDerivative.leviCivitaConnection`.
- **Tau Ceti:** `TauCeti.SmoothForm`, `TauCeti.SmoothForm.hodgeStar`,
  `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`, `CovariantDerivative.ricciTensor`,
  `TauCeti.DivisionOctonionReal`.

Nothing here is supplied back to any of them, so there is no cycle.
HyperkahlerAndQuaternionKahlerGeometryDictionary lists compact IHS manifolds and AC Calabi–Yau
metrics in higher dimension as outside its scope.

## Consumers

Later roadmaps on the theorems of the source papers:

- the ν̄-invariant and disconnected G₂ moduli (CGN25), with items 8–13 and 16–19;
- the classification and uniqueness of AC Calabi–Yau manifolds (CH24 Theorems A–C), with items
  3–6;
- the Kähler compactification of ℂⁿ (LZ26 Theorem 1.3), with item 5;
- compactness of hyperkähler and torsion-free hypersymplectic 4-manifolds with boundary (Liu24),
  with items 14–15;
- Riemann–Roch polynomials and hyper-Kähler fourfolds (DHMV24), with items 20–25;
- D-equivalence for K3^[n] type (MSYZ25), with items 20–21 and 24;
- birational boundedness and the Tate conjecture for K3 surfaces (Cha16 §3), with item 21.

The hyperkähler papers SZ24, CVZ24 and KR24 consume HyperkahlerAndQuaternionKahlerGeometryDictionary
directly, not this roadmap.

## Sources

All are read from arXiv (licence class open-repository) unless marked. Every entry is recorded in
packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml. Published numbering should be
checked against the arXiv version at design time.

**G₂ geometry and twisted connected sums.**

- CGN25: Crowley, Goette, Nordström, *An analytic invariant of G₂ manifolds*, Invent. Math. 239
  (2025); arXiv:1505.02734v5. Locators: §1.1; §2.1 eqs. (7)–(8); §2.2 eq. (10); Definitions
  2.2–2.3; Theorem 2.1; Introduction.
- CHNP15: Corti, Haskins, Nordström, Pacini, *G₂-manifolds and associative submanifolds via
  semi-Fano 3-folds*, Duke Math. J. 164 (2015); arXiv:1207.4470v3. Locators: eqs. (2.2)–(2.3);
  Proposition 2.4; Definitions 2.11, 2.12, 2.29, 2.31, 2.32, 3.1, 3.3, 3.5, 3.9; Theorem 3.4;
  eqs. (3.10)–(3.11).
- Kov03: Kovalev, *Twisted connected sums and special Riemannian holonomy*, J. reine angew. Math.
  565 (2003); arXiv:math/0012189v4. Locators: §4 (the Definition of matching K3 surfaces); Theorem
  5.34.
- Nor23: Nordström, *Extra-twisted connected sum G₂-manifolds*; arXiv:1809.09083v3. Locators:
  eqs. (1.6)–(1.7); Definition 1.8; Theorem 1.9; Construction 1.10.
- Bry05: Bryant, *Some remarks on G₂-structures*; arXiv:math/0305124v5. Locators: eq. (2.1);
  Definitions 1–3; Proposition 2; Remark 6.

**Calabi–Yau cones and ends.**

- CH24: Conlon, Hein, *Classification of asymptotically conical Calabi–Yau manifolds*, Duke Math.
  J. 173 (2024); arXiv:2201.00870v1. Locators: Definitions 1.1–1.4; Remark 1.5; Proposition 1.6;
  Theorem C.
- CH13: Conlon, Hein, *Asymptotically conical Calabi–Yau manifolds, I*, Duke Math. J. 162 (2013);
  arXiv:1205.6347v2. Locators: Definitions 1.5, 1.7, 1.9, 1.11.
- LZ26: Li, Zhou, *Kähler compactification of ℂⁿ and Reeb dynamics*, Invent. Math. 243 (2026);
  arXiv:2409.10275v3. Locator: Definition 2.5.
- HHN15: Haskins, Hein, Nordström, *Asymptotically cylindrical Calabi–Yau manifolds*, J. Differential
  Geom. 101 (2015); arXiv:1212.6929v4. Locators: Definition 1.1; Remark 1.2; Theorem B.
- CdlO90: Candelas, de la Ossa, *Comments on conifolds*, Nuclear Phys. B 342 (1990), 246–268.
  Paywalled, recorded `uncertified`; cite by locator only.

**Hypersymplectic and hyperkähler.**

- Liu24: Liu, *A compactness theorem for hyperkähler 4-manifolds with boundary*, Duke Math. J. 173
  (2024); arXiv:2202.07151v1. Locators: eq. (1); Definition 2.1; §5.1 eq. (45).
- FY17: Fine, Yao, *Hypersymplectic 4-manifolds, the G₂-Laplacian flow and extension assuming
  bounded scalar curvature*, Duke Math. J. 167 (2018); arXiv:1704.07620v2. Locators: §1 eq. (2); Lemma 2.2.
- SZ24 (arXiv:2108.12991v2, §2.4, Definitions 2.9–2.10), CVZ24 (arXiv:2112.07504v2, Definition 1.1)
  and KR24 (arXiv:2103.16655v3, Theorems 4.5 and 6.5) are the filed hyperkähler papers. They are
  cited for the Scope correction only.

**Compact IHS manifolds.**

- Huy99: Huybrechts, *Compact hyperkähler manifolds: basic results*, Invent. Math. 135 (1999);
  arXiv:alg-geom/9705025v1. Locators: 1.1, 1.9, 1.11.
- DHMV24: Debarre, Huybrechts, Macrì, Voisin, *Computing Riemann–Roch polynomials and classifying
  hyper-Kähler fourfolds*, J. Amer. Math. Soc. 37 (2024); arXiv:2201.08152v3. Locators: §2.1
  eq. (3); §2.2 eq. (6) and properties (a)–(c); §3.
- Cha16: Charles, *Birational boundedness for holomorphic symplectic varieties, Zarhin's trick for
  K3 surfaces, and the Tate conjecture*, Ann. of Math. 184 (2016); arXiv:1407.0592v2. Locators:
  Theorem 2.4 (i)–(iii), eq. (2.1).
- MSYZ25: Maulik, Shen, Yin, Zhang, *The D-equivalence conjecture for hyper-Kähler varieties via
  hyperholomorphic bundles*, Invent. Math. 241 (2025); arXiv:2408.14775v5. Locator: §1 and
  footnote 1.
- Mat99: Matsushita, *On fibre space structures of a projective irreducible symplectic manifold*,
  Topology 38 (1999); arXiv:alg-geom/9709033v1. Locator: Theorem 2 and the Example after it.
- Mat01: Matsushita, *Addendum*, Topology 40 (2001); arXiv:math/9903045v1. Locator: Theorem 1.
- Mat00: Matsushita, *Equidimensionality of complex Lagrangian fibrations*, Math. Res. Lett. 7
  (2000); arXiv:math/9911166v2. Locator: Theorem 1.

**Withdrawn.** Beauville, *Variétés kählériennes dont la première classe de Chern est nulle*,
J. Differential Geom. 18 (1983). The publisher page offers no PDF. Its definitions are restated
openly in Huy99 1.1 and 1.9 and in DHMV24 §2.1, which are cited instead.

No text is requested.

## Risks

**Foundations far above the library.** Each item below is missing everywhere. Under the "no gaps"
rule the roadmap states it as a section of its own before first use, with its own checks:

- the compact G₂ (item 2);
- the Riemannian holonomy group of a metric, as SmoothBundlesConnections B5.2 applied to the
  Levi-Civita connection on the orthonormal frame bundle of B2.5 (item 10);
- spin diffeomorphisms (item 12);
- the C^∞ topology on the space of metrics and its quotient by Diff(M) (item 13);
- deformation equivalence of compact complex manifolds through families with non-projective
  fibres (item 24).

The design must check each in SpinGeometry, SmoothBundlesConnections, K3Surfaces §3.1 and
ComplexCurveModuli Layer 2 before stating it. Other gaps to check:

- normal complex spaces (item 25): ComplexComparisonPartII has complex analytic spaces but no
  named normality section, and BallQuotientsAndComplexHyperbolicLattices §7.1 (open pull request
  #5447) builds one example;
- the analytic Douady space of a non-projective K3 is not needed if item 24 uses projective S;
- Todd classes of the holomorphic tangent bundle in rational singular cohomology
  (CharacteristicClasses);
- the singular-to-étale comparison for the ℓ-adic transport.

Items 6, 10–13, 16, 19, 23–25 are likely README targets only in `Suggested.lean`.

**Conventions.** These conflicts must be fixed once, with computed witnesses:

- **The 3-form attached to a hypersymplectic triple.** The filed entries use both
  dt¹²³ + Σ dt^i ∧ ω_i and dt¹²³ − Σ ω_i ∧ dt^i. FY17 eq. (2) and Liu24 eq. (1) use
  dt¹²³ − Σ dt^i ∧ ω_i. The filed check writes φ₀ as dt¹²³ + Σ dt^i ∧ ω_i, with e¹, e², e³ = dt¹,
  dt², dt³ and e⁴, …, e⁷ = dx⁰, …, dx³. The triple read off that way is (ω_I, ω_J, −ω_K) (verified
  term by term), which is an *unoriented* hyperkähler triple in the sense of
  HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2. The design must choose the orientation of
  X × T³ and the sign so that item 14's closed G₂-structure and §0.2's orientation agree.
- **The normalisation of definite triples.** The filed definite-triple entry has the factor 2 and
  the torsion-free entry has none. Follow §0.2's 2Q; the normalised Q is unaffected.
- **The Calabi–Yau normalisation.** CH24 and CalibratedGeometry 5.3 differ (item 3).
- **The phase of Ω on the cylinder.** CHNP15 Definition 3.1 and CGN25 eq. (7) agree.
- **The sign of φ = dθ∧ω + Re Ω**, and its orientation, for item 9's check.

**Sources.**

- The Candelas–de la Ossa paper is paywalled. The explicit Kähler potential must come from an
  open restatement, which the design should look for (e.g. among Conlon–Hein's open papers), or
  item 6 states the metric by its characterising properties with CdlO90 cited by pages only.
- The arXiv versions read here may differ from the published numbering. CHNP15 v3, HHN15 v4 and
  DHMV24 v3 are the final arXiv versions; LZ26 v3 should be checked against the published version.

**Dependence on open pull requests.** HyperkahlerAndQuaternionKahlerGeometryDictionary,
MinimalModelProgramDictionary and LengthSpacesAndPointedLimitsDictionary are not on main. If one is
revised, the section numbers cited here (§0.2, §1.1–§1.3, §6.2, §3.1) must be rechecked with
`roadmaps overlaps`.

**Scope creep.** The filed BBF entry asks for ℓ-adic forms on good reductions. The design must keep
it a transport along explicitly supplied data, not a theorem of independence of ℓ, which is Cha16's
result.
