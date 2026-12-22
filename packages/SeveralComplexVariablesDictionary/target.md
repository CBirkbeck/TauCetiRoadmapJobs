Verdict: design
Name: SeveralComplexVariablesDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap, as filed (board issue #41464; the whole filed text is
`packages/SeveralComplexVariablesDictionary/filed.md`). It states definitions in the generality the
research papers need, each with a few checks (computed values, degenerate cases, agreement with a
familiar notion, non-examples). It states nothing else. The existence and independence theorems
that a definition needs before it makes sense (Kashiwara's existence of the microdifferential
algebroid, Milnor's fibration theorem, independence of the link and of p_g from the choices) are
cited targets, with a locator, and are not planned.

Four layers, each named by its mathematics. Within a layer the order is the order of construction.

- **Layer 1: microdifferential operators and microlocal modules on complex manifolds.**
  - The projectivized cotangent bundle P*X as a complex contact manifold.
  - Formal and analytic microdifferential operators Ê_X ⊃ E_X.
  - Kashiwara's microdifferential algebroid on a complex contact manifold, with quantized contact
    transformations.
  - Holonomic and regular holonomic modules over E_X and Ê_X.
  - De Rham microlocalization along a smooth Legendrian.
  - Simple modules along a Legendrian.
  - WKB-differential operators Ŵ on T*X and their algebroid on a complex symplectic manifold.
- **Layer 2: holomorphic flexibility.**
  - ℂ-complete holomorphic vector fields.
  - The density property, absolute and fibred.
  - Holomorphic sprays, dominating sprays and (Gromov) elliptic manifolds.
  - Oka manifolds, by the convex approximation property.
  - The Oka property of a holomorphic submersion, in lifting–approximation form.
  - Non-autonomous basins of attraction, and uniformly attracting sequences of automorphisms.
- **Layer 3: bounded domains and their boundaries.**
  - The Kobayashi pseudodistance and Kobayashi hyperbolicity.
  - Bounded symmetric domains, irreducibility and tube type.
  - The Shilov boundary.
  - The complex tangent space (the Levi or CR distribution) of a real hypersurface.
  - Kohn's commutator type and domains of finite type.
- **Layer 4: isolated hypersurface singularities.**
  - Isolated hypersurface singularities.
  - Links, with their contact structure of complex tangencies.
  - The Milnor fibration. The Milnor fibre itself is cited, not restated: see "Owned elsewhere".
  - Embedded topological type.
  - The geometric genus of a normal surface singularity, and rational surface singularities.

**Owned elsewhere, cited and not restated.**

- **Milnor fibre MF_f(x).** Defined, for a holomorphic function on a complex manifold, by
  DonaldsonThomasTheoryDictionary §0.3 (open pull request #6898, earlier in the merge order). That
  section also carries the χ = k check for z^k.
  - This roadmap does not define the Milnor fibre again.
  - The filed unit's other content goes with the Milnor fibration section (4.3): the finite CW
    type and the diffeomorphism-type independence (Milnor's theorems, cited targets, so that
    χ(MF) is defined), and the checks for a regular point and for z₀² + ⋯ + z_n².
- **Complex contact manifolds and the complex symplectization (TV/H)^∨ ∖ 0.**
  WrappedFukayaCategoriesDictionary §10.3 (main) defines both. That section has P*X only as a
  check, so 1.2 defines P*X and cites §10.3 for the contact structure.
- **Algebraic D-modules, characteristic varieties, holonomic and regular holonomic D-modules.**
  SpringerResolutionAndCharacteristicCycles §§8.1–8.6, 9.4, 9.7.
- **The rational Kashiwara–Malgrange filtration.** MixedHodgeModulesAndIrregularHodgeTheory §4.2.
- **Symmetric cones.** EuclideanJordanAlgebras (Conventions; §§3.3–3.4; Layer 5, Koecher–Vinberg).
- **Hermitian symmetric domains of Shimura data, with their bounded realization.**
  ShimuraVarieties P.2.
- **The ball and its biholomorphism group.** BallQuotientsAndComplexHyperbolicLattices §§1.3,
  2.1, 2.4.
- **The Poincaré distance and Schwarz–Pick.** Completed/ConformalMapping Layer 2, with Tau Ceti
  `TauCeti.hyperbolicDist`.
- **Algebraic rational singularities.** JetSchemesAndArcSpaces §7.4.
- **Algebraic Milnor fibres and nearby cycles.** LefschetzPencilsAndVanishingCycles §0.5.
- **Milnor numbers of tame polynomials and the tame fibre bouquet theorem.**
  AlgebraicTopologyPartII §§4.1–4.2.
- **Microsupport.** WrappedFukayaCategoriesDictionary Layer 9.
- **Stein theory and Oka–Weil approximation.** SteinFunctionAlgebras §0.2 and
  RealAnalyticGeometry R3.1.
- **Bergman kernels and pseudoconvex domains.** SingularHermitianMetricsAndL2Methods.

**Notions the filed Needs lines place in a supplier that does not have them.** The "No gaps" rule
of the filed text makes each of these a section of this roadmap, placed before its first use.

1. **The analytic sheaf D_X of holomorphic differential operators on a complex manifold, with its
   order filtration, symbols and π⁻¹D_X ⊂ Ê_X.**
   - SpringerResolutionAndCharacteristicCycles §8.1 is algebraic: smooth varieties over a field,
     with ComplexComparisonPartII C5.1's algebraic operator sheaf.
   - Hyperfunctions §3.1 is on a real-analytic manifold, acting on hyperfunctions.
   - So D_X is section 1.1 here. Its check: on the analytification of a smooth variety it agrees
     with the analytification of Springer §8.1's D_Y.
2. **Holomorphic vector fields and holomorphic submersions.**
   - On a complex manifold, a holomorphic vector field is a holomorphic section of T^{1,0}
     (ComplexKahlerGeometry §1.3). On a reduced complex space it is a ℂ-derivation of the
     structure sheaf (TauCeti.ComplexAnalyticSpace, ComplexComparisonPartII C-1.1).
   - The Lie algebra of holomorphic vector fields carries the compact-open topology.
   - A holomorphic submersion is defined for reduced complex spaces.
   - The filed text calls these "new units" of ComplexComparisonPartII. That roadmap (main) uses
     holomorphic submersions in C5.2 but defines neither.
   - Tau Ceti has `TauCeti.IsCompleteVectorField` for real flows only, and holomorphic vector
     fields only on ℙ¹ (`OnePoint.holomorphicVectorFields`). So this is section 2.1 here.
3. **The holomorphic case of the symplectization.** SymplecticGeometry/ContactGeometry §4.1 is
   real only. The holomorphic case is WrappedFukayaCategoriesDictionary §10.3, as above.
4. **The Shilov boundary.** BanachAlgebras (main) has only Šilov's idempotent theorem, not the
   Shilov boundary. So 3.5 defines it.
5. **Conic Lagrangians and V-filtrations along a Legendrian.**
   - SymplecticGeometry/CotangentLagrangian has no conic Lagrangians.
   - The homogeneous lift Λ̃ of a Legendrian Λ ⊂ P*X, and the canonical V-filtration of a
     microdifferential module along Λ, are stated in 1.7. The microdifferential V-filtration is
     not the filtration of D-modules along a hypersurface in
     MixedHodgeModulesAndIrregularHodgeTheory §4.2: that section is a comparison, not a
     supplier.
6. **Stacks of linear categories (algebroids).**
   - EnhancedDerivedSheaves is ∞-categorical.
   - The algebroid of 1.5 is a stack of ℂ-linear categories, locally equivalent to one-object
     categories, in the sense of Kashiwara–Schapira's §2.1. It is built on Mathlib's
     `CategoryTheory/Sites/Descent/IsStack`.

**Boundaries.** As filed, the following are left out:

- quantized contact transformations as a theory (only their definition enters 1.5);
- the structure theorems for regular holonomic modules and the microlocal Riemann–Hilbert
  correspondence;
- Andersén–Lempert theory and the Oka principles;
- the classification of bounded symmetric domains;
- the theorems of Catlin and D'Angelo;
- Milnor's fibration and bouquet theorems, which are cited only to make the definitions
  meaningful.

## Final targets

Section numbers are proposals for the design. Every section has its own *Needs* line and its
checks. The filed checks were each verified as true and non-empty during triage, and none is
dropped. Where the filed wording is a special case, the general form is a final target beside it,
and the filed form stays a final target as filed.

**Layer 1 (GS26 §§1, 3–4; PS04 §8; KS12 §2.1; DS07).**

- **1.1 Holomorphic differential operators D_X** (new; see "Notions…" item 1).
- **1.2 P*X.**
  - P*X = (T*X ∖ 0_X)/ℂ^×, a ℙ^{n−1}-bundle over X.
  - The tautological form descends to an O(1)-valued contact form. This makes P*X a complex
    contact manifold of dimension 2n − 1 (WrappedFukayaCategoriesDictionary §10.3), with
    symplectization T*X ∖ 0_X.
  - J¹X = T*X × ℂ with dt − λ is the open subset of P*(X × ℂ) where the t-covector is nonzero.
  - Filed checks 1–3. Check 3 analytifies SchemeAndStackFoundations §5.4's bundle of lines in
    T*X.
- **1.3 Formal microdifferential operators Ê_X(m), Ê_X.** Filed definition (GS26 §3.1), Leibniz
  product, order filtration, gr Ê_X, π⁻¹D_X ⊂ Ê_X. Filed checks 1–3.
- **1.4 Microdifferential operators E_X ⊂ Ê_X.** The Sato–Kawai–Kashiwara growth condition (GS26
  §3.1). Filed checks 1–3.
- **1.5 Quantized contact transformations and the microdifferential algebroid E_Y, Ê_Y** on a
  complex contact manifold Y.
  - The local models are the half-twisted E_X ⊗ K_X^{1/2} (GS26 §3.3).
  - The anti-involution is the formal adjoint.
  - Quantized contact transformations follow GS26 §3.5, Definitions 3.12–3.13.
  - The gluing follows GS26 §3.6.
  - Kashiwara's existence and uniqueness theorem is a cited target, through GS26 §3.6.
  - Filed checks 1–3.
- **1.6 Holonomic and regular holonomic E_X- and Ê_X-modules.** GS26 Definitions 3.2–3.3, and
  their invariance under quantized contact transformations. Filed checks 1–2.
- **1.7 De Rham microlocalization μ_Λ^{dR} along a smooth Legendrian Λ ⊂ P*X.** GS26 §3.2,
  Definition 3.6. It includes the homogeneous lift Λ̃ and the twist by K_{Λ̃|X}^{1/2}. Filed
  check 1.
- **1.8 Modules regular and simple along Λ, and the order of a simple module.** GS26
  Definitions 3.8–3.9; DS07. Filed checks 1–2.
- **1.9 WKB-differential operators Ŵ_{T*X}.**
  - The ∂_t-commuting part of ρ_*Ê_{X×ℂ} on J¹X, with ℏ = ∂_t⁻¹ (GS26 §4.1, PS04 §8).
  - Ŵ(0)/ℏ ≅ O_{T*X} (GS26 Remark 4.3).
  - The ℂ((ℏ))-algebroid on a complex symplectic manifold, with the anti-involution ℏ ↦ −ℏ
    (GS26 §4.2; KS12 §2.1).
  - Filed checks 1–3.

**Layer 2 (Kus24; FL11; FK22; BV24; AAF16).**

- **2.1 Holomorphic vector fields and holomorphic submersions** (new; see "Notions…" item 2).
- **2.2 ℂ-complete holomorphic vector fields** on complex manifolds and reduced complex spaces.
  Filed checks 1–3, with Tau Ceti's real `IsCompleteVectorField` as a comparison.
- **2.3 Density property.**
  - Absolute form, FK22 Definition 1.2.
  - Fibred form for a holomorphic submersion of reduced complex spaces, Kus24 Definition 3.1,
    with the point base as the absolute case.
  - Filed checks 1–3.
- **2.4 Holomorphic sprays and dominating sprays**, Gromov's form on a holomorphic vector bundle.
  - Kusakabe's local π-sprays over a map (Kus24 Definition 2.1) are recorded as the relative
    variant used for submersions.
  - Filed checks 1–3.
- **2.5 Elliptic manifolds.** Filed checks 1–3.
- **2.6 Oka manifolds.** The convex approximation property, Kus24 Definition 1.1 and FL11.
  Filed checks 1–3.
- **2.7 The Oka property of a holomorphic submersion of reduced complex spaces.**
  - The lifting–approximation form, Kus24 §2, the paragraph after Definition 2.2.
  - Kus24 records, after Definition 2.2, that a submersion onto a point has it exactly when its
    total space is Oka (2.6). This is a further check if its proof from the two definitions is
    short, and a Remark otherwise.
  - Filed checks 1–2.
- **2.8 Non-autonomous basin of attraction.**
  - General form (beside the filed one): for a sequence of self-maps of a topological space and a
    point p, the set of points whose forward compositions converge to p.
  - Filed form: holomorphic automorphisms of ℂ^k with a common fixed point (BV24 §1).
  - Filed checks 1–3.
- **2.9 Uniformly attracting sequence and uniform basin.** BV24 (1.1). Filed checks 1–3.

**Layer 3 (Dem20 §1.A; Kim25 §2.1; MilSVI §1; FKW24; SX25 §2).**

- **3.1 Kobayashi pseudodistance and Kobayashi hyperbolicity.**
  - General form (beside the filed one): on a reduced complex space, by chains of holomorphic
    discs (Dem20 §1.A states it for complex spaces).
  - Filed form: on a complex manifold.
  - Comparison: EntireCurvesAndGeneralType §1(c) (DESIGN-EntireCurvesAndGeneralType, board issue #38246, not yet a
    pull request; its Parts II–IV are #7261, #7264, #7268), whose chain pseudo-distance on the punctured
    cone S(V) is by that design's own Remark the Kobayashi pseudo-distance of the image of S(V)
    in projective space, lifted to the cone. A comparison check here should identify the two.
  - Filed checks 1–3.
- **3.2 Bounded symmetric domain.**
  - Cartan's definition (MilSVI §1, example "Bounded symmetric domains"), with products and the
    zero-dimensional factor.
  - Comparison: ShimuraVarieties P.2 and BallQuotientsAndComplexHyperbolicLattices §2.1.
  - Filed checks 1–3. D_{p,q} is as in Kim25 §2.1.
- **3.3 Irreducible bounded symmetric domain.** Filed checks 1–3.
- **3.4 Tube type.**
  - Biholomorphic to V + iC for an open convex cone C containing no line.
  - Comparison: EuclideanJordanAlgebras, symmetric cones.
  - FKW24 Theorem 3 and Corollary 3.3.19 use tube type through the root-theoretic condition
    c(Σ) = Σ. That equivalence is a theorem, recorded as a Remark, not a check.
  - Filed checks 1–3.
- **3.5 Shilov boundary.**
  - General form (beside the filed one): for a uniform algebra A on a compact Hausdorff space K
    (a closed subalgebra of C(K) that contains the constants and separates points), a closed
    boundary is a closed set on which every |f| attains its maximum. The Shilov boundary is the
    intersection of all closed boundaries. That it is itself a boundary is Shilov's theorem, a
    cited target.
  - Filed form: A(D) on D̄ for a bounded domain D ⊂ ℂⁿ.
  - Filed checks 1–3. A further compatibility, that for D_{p,q} it is Kim25 §2.1's closed orbit
    S_{p,q,0}, is a theorem, recorded as a Remark only.
- **3.6 Complex tangent space and the Levi (CR) distribution.**
  - General form (beside the filed one): of a real C¹ hypersurface in a complex manifold.
  - Filed form: in ℂⁿ, with T^{1,0} computed from ∂ρ.
  - Comparison: Tau Ceti `TauCeti.distributionLeviForm` and `TauCeti.manifoldLeviForm`.
  - Filed checks 1–3.
- **3.7 Kohn (commutator) type and finite type.**
  - For smooth real hypersurfaces in complex manifolds of dimension ≥ 2 (SX25 §2, (2.2); BG77,
    uncertified).
  - A Remark: in dimension 2 this agrees with D'Angelo and Bloom–Graham type, and not in general.
  - Filed checks 1–3.

**Layer 4 (KLMM26 §1.1; Sea19 §§3–4; CNPP06; FdBP24).**

- **4.1 Isolated hypersurface singularity**, at a point of any complex manifold (through charts),
  with ℂ^{n+1} as filed. Filed checks 1–3.
- **4.2 Link of an isolated singularity.**
  - The oriented manifold V ∩ S_ε with its contact structure of complex tangencies.
  - Independence of ε and of the embedding (Milnor; Varchenko; CNPP06) is a cited target.
  - Filed checks 1–3.
- **4.3 Milnor fibration.**
  - General form (beside the filed one): for every holomorphic germ f with f(0) = 0, both the
    tube form over a punctured disc and Milnor's f/|f| on S_ε ∖ f⁻¹(0) (Sea19 §4). Existence and
    independence are cited targets.
  - Filed form: an isolated critical point, where the fibre is a compact 2n-manifold with
    boundary.
  - The Milnor fibre is cited from DonaldsonThomasTheoryDictionary §0.3. The filed checks of the
    "Milnor fiber" unit (regular point; z^k; the quadric with χ = 1 + (−1)ⁿ) and the filed
    fibration checks 1–3 are stated here.
- **4.4 Embedded topological type.** FdBP24 §1. Filed checks 1–3.
- **4.5 Geometric genus and rational surface singularities.**
  - The filed surface case: p_g = dim (R¹π_*O)_0 of a normal surface singularity (KLMM26 §1.1).
    Finiteness and independence of the resolution are cited targets.
  - General form (beside it): for a normal isolated singularity of dimension n ≥ 2,
    p_g = dim (R^{n−1}π_*O)_0.
  - A comparison check: for algebraic surface singularities, p_g = 0 agrees with
    JetSchemesAndArcSpaces §7.4's rationality, since R^i vanishes for i ≥ 2 when the fibres
    have dimension at most one.
  - Filed checks 1–3.

**Suggested.lean.** It states, against the pinned Mathlib and Tau Ceti, the definitions whose
carriers exist, and their short checks. Probably expressible:

- the basins (2.8–2.9);
- ℂ-completeness of holomorphic fields on ℂⁿ and on complex manifolds (2.2);
- the Oka convex approximation property (2.6);
- the Kobayashi pseudodistance on complex manifolds (3.1), through `TauCeti.hyperbolicDist`;
- bounded symmetric domains and tube type (3.2–3.4), with Mathlib's convex cones;
- the Shilov boundary of a uniform algebra (3.5);
- T^{1,0} of a hypersurface in ℂⁿ (3.6);
- isolated critical points, links as sets and embedded topological type (4.1, 4.2, 4.4).

The design decides which definitions are README-only: the microdifferential sheaves and
algebroids (Layer 1), sprays on holomorphic bundles (2.4–2.5), the density property (2.3) and p_g
(4.5).

## Suppliers

All are on main, except DonaldsonThomasTheoryDictionary, which is an open pull request at position 405
of the merge order. This roadmap goes after it in the merge order.

**Complex manifolds, spaces and bundles.**

- ComplexManifolds §7.1 (holomorphic trivializations and bundles) and §7.5 (holomorphic
  cotangent and canonical bundles).
- ComplexKahlerGeometry:
  - §1.2 (holomorphic submanifolds);
  - §1.3 (type calculus, eigenbundles, T^{1,0});
  - §3.4 (local algebra, singular loci);
  - §4.1 (holomorphic bundles and section sheaves).
- ComplexComparisonPartII:
  - C-1.1 (analytic local models, TauCeti.ComplexAnalyticSpace);
  - C0.1 (coherent analytic modules);
  - C0.3 (holomorphic bundles);
  - C0.5 (higher direct images);
  - C5.1 (algebraic D_Y, for the comparison in 1.1).
- SchemeAndStackFoundations §5.4 (projective bundles).

**Contact, symplectic and microlocal structures.**

- SymplecticGeometry/ContactGeometry §§1.1–1.2 (contact distributions, the Levi form) and §5.3
  (one-jet spaces, Legendrians).
- SymplecticGeometry/CotangentLagrangian §1.2 (Liouville form).
- WrappedFukayaCategoriesDictionary §10.3 (complex contact manifolds, complex symplectization).
- Hyperfunctions Layer 3a (§3a.1 conic sheaves; §3a.3 microfunctions), for comparison with
  Sato–Kawai–Kashiwara.

**D-modules.**

- SpringerResolutionAndCharacteristicCycles §§8.1–8.6, 9.4, 9.7.
- MixedHodgeModulesAndIrregularHodgeTheory §4.2 (comparison for 1.7).

**Approximation and Stein theory.**

- RealAnalyticGeometry R3.1 (Oka–Weil approximation).
- SteinFunctionAlgebras §0.2 (Stein manifolds).

**Domains and symmetric spaces.**

- Completed/ConformalMapping Layer 2 (Schwarz–Pick, Poincaré distance).
- BallQuotientsAndComplexHyperbolicLattices §§1.3, 2.1, 2.4.
- ShimuraVarieties P.2 (comparison).
- EuclideanJordanAlgebras (symmetric cones).
- RealSemisimpleLieGroups (Riemannian symmetric spaces, comparison).

**Singularities, resolution and topology.**

- ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.8 (resolution; see Risks for the analytic
  case).
- JetSchemesAndArcSpaces §7.4 (rational singularities, comparison).
- LefschetzPencilsAndVanishingCycles §0.5 (algebraic Milnor fibres, comparison).
- AlgebraicTopologyPartII §§4.1–4.2 (tame polynomials, local Milnor fibres).
- AlgebraicTopology Layer 7 (§7.1, Euler characteristic of finite CW complexes).
- AffineMorseLefschetz (complex Morse theory, comparison).
- DonaldsonThomasTheoryDictionary §0.3 (Milnor fibre).

**Pinned libraries.**

- Tau Ceti:
  - `TauCeti.ComplexAnalyticSpace`;
  - `TauCeti.IsCompleteVectorField`;
  - `TauCeti.distributionLeviForm`, `TauCeti.manifoldLeviForm`;
  - `TauCeti.hyperbolicDist`.
- Mathlib:
  - complex manifolds (`ModelWithCorners` over ℂ, `MDifferentiable`);
  - `VectorField.lieBracket` and `VectorField.mlieBracket`;
  - integral curves and local flows;
  - the compact-open topology, `ConvexCone` and `PointedCone`;
  - the maximum modulus principle;
  - `Complex.UnitDisc`;
  - `CategoryTheory/Sites/Descent/IsStack`;
  - `Bundle.Trivialization`.

## Consumers

- **SheafConvolutionOnAbelianVarieties §4.3** (main). Its "microdifferential localization
  contract", which it assigns to SpringerResolutionAndCharacteristicCycles (gap
  microdifferential-localization), needs the sheaf of microdifferential operators and the
  microlocalization of coherent D-modules. Sections 1.1–1.4 and 1.6 supply the definitions. The
  exactness and multiplicity statements stay theorems for a later roadmap.
- **EntireCurvesAndGeneralType** (design on the board) and its Parts II–IV (#7261, #7264,
  #7268): §1(c) compares its chain pseudo-distance with 3.1. Also the hyperbolicity roadmap
  that BallQuotientsAndComplexHyperbolicLattices announces.
- **SingularHermitianMetricsAndL2Methods** (pseudoconvex domains, Bergman kernels): finite type,
  3.6–3.7.
- **ShimuraVarieties** and **GammaBetaAndLaplaceIntegralsOnMatrixCones**: tube type and Shilov
  boundary, 3.4–3.5.
- **DonaldsonThomasTheoryDictionary** (Layer 10, the motivic Milnor fibre), **FourManifolds**,
  **GraphManifolds** and **GeometricMotivicIntegration** (#7175): links and Milnor fibrations,
  4.2–4.3.
- **Later roadmaps on the census papers.** The papers listed under Sources, whose main theorems
  (Kusakabe's Oka complements, Bera–Verma's uniform basins, Kim's rationality, Savale–Xiao,
  Konno–Lin–Mukherjee–Muñoz-Echániz, Fernández de Bobadilla–Pełka, Gunningham–Safronov) are
  outside this dictionary.

## Sources

All are recorded in `packages/SeveralComplexVariablesDictionary/sources.toml`. All are
open-repository and certified, except BG77, which is uncertified (paywalled, cited by its locator
alone). The arXiv versions read are named in each entry's version note. The design checks
published numbering where it cites a published version.

**The census papers.**

- **GS26** Gunningham–Safronov, *Deformation quantization and perverse sheaves*, Duke Math. J.
  175 (2026), arXiv:2312.07595v3:
  - §§1.1–1.2;
  - §3.1;
  - Definitions 3.2–3.3, 3.6, 3.8–3.9, 3.12–3.13;
  - §§3.3, 3.5–3.6;
  - §4.1 with Remark 4.3, and §4.2.
- **Kus24** Kusakabe, *Oka properties of complements of holomorphically convex sets*, Ann. of
  Math. 199 (2024), arXiv:2005.08247v2:
  - Definition 1.1 and §1;
  - Definitions 2.1–2.2 and the paragraph after them;
  - Definition 3.1.
- **Kim25** Kim, Duke Math. J. 174 (2025), arXiv:2305.01875v1 (arXiv title "…of the first kind"):
  §1 and §2.1.
- **KLMM26** Konno–Lin–Mukherjee–Muñoz-Echániz, Duke Math. J. 175 (2026), arXiv:2409.11961v1:
  §1.1.
- **BV24** Bera–Verma, Invent. Math. 238 (2024), arXiv:2211.15169v4: §1, (1.1), Theorem 1.1.
- **SX25** Savale–Xiao, Duke Math. J. 174 (2025), arXiv:2309.10595v2: §2, (2.1)–(2.2).
- **FKW24** Farb–Kisin–Wolfson, Duke Math. J. 173 (2024), arXiv:2110.05534v2: Theorem 3 and
  Corollary 3.3.19.
- **FT24** Feyzbakhsh–Thomas, Duke Math. J. 173 (2024), arXiv:2103.02915v3: equation (67).
  - Its use of Milnor fibres is through the Behrend function, which is
    DonaldsonThomasTheoryDictionary §1.1.
- **FdBP24** Fernández de Bobadilla–Pełka, Ann. of Math. 200 (2024), arXiv:2204.07007v5: §1,
  Question 1.2 and the definition before it; §8.

**Background, open.**

- **PS04** Polesello–Schapira, arXiv:math/0305171v2: §8, WKB-differential operators.
- **KS12** Kashiwara–Schapira, *Deformation quantization modules*, arXiv:1003.3304v3: §2.1,
  algebroids.
- **DS07** D'Agnolo–Schapira, arXiv:math/0506064v2: regular and simple modules along a
  Lagrangian.
- **FL11** Forstnerič–Lárusson, *Survey of Oka theory*, arXiv:1009.1934v3: CAP, sprays,
  ellipticity.
- **FK22** Forstnerič–Kutzschebauch, arXiv:2111.08802v2: Definition 1.2 and §1.
- **AAF16** Abbondandolo et al., *A survey on non-autonomous basins…*, arXiv:1311.3835v2: §1.
- **Dem20** Demailly, arXiv:1801.04765v2: §1.A, the Kobayashi pseudodistance on complex spaces.
- **MilSVI** Milne, *Introduction to Shimura varieties* (author's notes, 2017 revision): §1,
  Theorems 1.21 and 1.25.
- **Sea19** Seade, Bull. Amer. Math. Soc. 56 (2019), arXiv:1810.08673v1: §§3–4.
- **CNPP06** Caubel–Némethi–Popescu-Pampu, arXiv:math/0409160v2: contact structure on links.

**Background, uncertified.** BG77 Bloom–Graham, Invent. Math. 40 (1977), DOI
10.1007/BF01425739: type conditions.

**Not requested; for the design.**

- **Kashiwara 1996**, *Quantization of contact manifolds* (Publ. RIMS 32), and
  **Kashiwara–Kawai 1981**, *On holonomic systems of microdifferential equations III*
  (Publ. RIMS 17).
  - These are the original sources of the algebroid theorem and of the regular holonomic
    definition.
  - Both are open on the publisher's archive (ems.press), which the sources service does not
    classify, so they were not fetched.
  - GS26 §3.6 and Definition 3.3 state both results with the locators a design needs. Should
    the design want to cite the originals, it should request them in its own
    `needs-references.toml`, naming the host.
- **Kobayashi 1976** (Bull. AMS) and **Kohn 1972** (J. Differential Geom.). The service could
  not fetch these, and they are replaced by Dem20 §1.A and SX25 §2.
- **The standard monographs, all paywalled and not read:** Milnor's *Singular points of complex
  hypersurfaces*, Kashiwara's *D-modules and microlocal calculus*, Forstnerič's *Stein manifolds
  and holomorphic mappings*, and Gamelin's *Uniform algebras*. A design that cites one records it
  as uncertified, by its locator.
- No `needs-references.toml` request is made by this triage: no text it needs is missing.

## Risks

- **Holomorphic carriers.** Pinned Mathlib and Tau Ceti have complex manifolds and
  `TauCeti.ComplexAnalyticSpace`. They do not have holomorphic vector bundles in general,
  holomorphic vector fields (except on ℙ¹), holomorphic flows, or the Lie algebra of holomorphic
  vector fields with its compact-open topology.
  - Layer 2's sprays and density property, and 2.1, may therefore be README-only.
  - ComplexManifolds Milestone 7 plans the bundles.
- **Layer 1 sits far above the library.**
  - Ê_X and E_X live on P*X, or as conic sheaves on T*X ∖ 0.
  - The algebroid needs stacks of linear categories and Kashiwara's gluing.
  - μ^{dR} needs V-filtrations along a Legendrian and half-twists.
  - Only the local coordinate models (symbols on open sets of ℂⁿ × (ℂⁿ ∖ 0) with the Leibniz
    product) are likely expressible in Suggested.lean. The design should keep every Layer 1
    definition sheaf-theoretic in the README, and test it on the coordinate model.
- **Analytic resolution (4.5).** ResolutionOfSingularitiesCharacteristicZero resolves
  quasi-excellent schemes and affinoids (§§7.5, 7.8), not complex analytic germs.
  - Existence of a resolution of a normal surface singularity's Stein representative must be a
    cited target, for example through the excellence of convergent power series rings with
    §7.5, or through algebraization of isolated singularities.
  - Otherwise p_g is stated for a given resolution, with independence cited.
  - The design must say which, with a locator.
- **Wrong filed Needs lines.** The filed Needs lines name suppliers for D_X, holomorphic vector
  fields and submersions, the holomorphic symplectization, conic Lagrangians and the Shilov
  boundary that do not contain them. Each becomes a section here (see "Notions…" above). A
  design that copies the filed Needs lines verbatim would leave gaps.
- **The Milnor fibre's owner is an open pull request.** DonaldsonThomasTheoryDictionary #6898
  could renumber §0.3 before it merges. The design cites it by section and checks the head it
  reads.
- **Version numbering.**
  - Kim25 was read as arXiv v1; its published title differs ("type one").
  - KLMM26 was read as arXiv v1.
  - The design checks section and definition numbers against the Duke versions before citing
    published numbering, or cites the arXiv version read.
- **Scope breadth.** Four largely separate areas share one dictionary.
  - Across layers there are only two dependencies. 2.7 uses 2.1. 4.2 uses 3.6: the link's contact
    structure is the complex tangent distribution of the real hypersurface L of V ∖ {0}, which is
    why 3.6 is stated in complex manifolds.
  - So the design can be written and reviewed layer by layer.
  - Splitting into two dictionaries (microlocal and singularities; flexibility and domains) is
    a fallback if one README becomes too long.
