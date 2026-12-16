Verdict: design
Name: DonaldsonThomasTheoryDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap for Donaldson–Thomas theory. It states the definitions that Donaldson–Thomas papers use to state their main theorems, each with a few Checks that test the definition. It states no theorem of a paper, no existence, gluing, integrality or wall-crossing result, and no construction or projectivity statement for a moduli space. Where a definition is a characterising predicate whose existence is a research theorem (the DT perverse sheaf, the canonical bundle of a d-critical locus, Bussi's structure, the motivic Milnor fibre), the predicate is stated and the existence theorem is cited.

**What no roadmap owns today.** No roadmap on main, in an open pull request or among the board packages owns any of the following, so this roadmap owns them:

- constructible functions on Artin stacks and their weighted Euler characteristics;
- MacPherson's local Euler obstruction and the Behrend function;
- critical loci of functions, the sheaf S_X, d-critical loci and d-critical stacks, their canonical bundles and orientations;
- Bussi's d-critical structure on complex Lagrangian intersections;
- perverse sheaves with monodromy twisted by ℤ/2-bundles, the perverse sheaf of vanishing cycles with its Verdier-duality and monodromy data, and the DT perverse sheaf on schemes and on Artin stacks;
- the Toën–Vaquié moduli of pseudo-perfect modules, heart substacks, stacks of quiver representations and of filtered representations, framed representations and noncommutative Hilbert schemes;
- the stack of perfect complexes with its direct sum, BG_m-action, rigidification, component decomposition and stack of pairs;
- topological realisations and Borel–Moore homology of Artin stacks;
- Gieseker stability for pure sheaves of any dimension, tilt stability on threefolds, good moduli spaces, Mukai vectors, and moduli stacks of semistable objects;
- stack functions, motivic Hall algebras, Joyce's ε stack functions and Joyce–Song generalised invariants;
- cohomological Hall algebras and the categorical Hall product;
- Lie algebra objects in perverse sheaves on a monoid, and BPS sheaves;
- graded vertex algebras with Koszul signs, and Joyce's vertex algebra with its pair variant;
- ind-constructible categories, monodromic Grothendieck rings, the motivic Milnor fibre, orientation data and the Kontsevich–Soibelman motivic DT invariant;
- Pandharipande–Thomas stable pairs with their Li–Wu relative and admissible variants, the Fitting support morphism, and descendent insertions.

The owners named in the filed text "MotivicIntegrationOnArcSpaces", "CategoricalHallAlgebras" and "StableQuasimaps" exist nowhere: not on main, not in a pull request, not as a board package. ComplexManifolds is on main. It owns complex manifolds, holomorphic bundles and the holomorphic cotangent and canonical bundles (§§7.1–7.5), but not complex analytic spaces. Complex analytic spaces are ComplexComparisonPartII §C-1.1 (Tau Ceti `TauCeti.ComplexAnalyticSpace`). JetSchemesAndArcSpaces (§§4.1, 4.4) supplies jet schemes but excludes motivic integration. So the motivic Milnor fibre is stated here as a supporting section (10.2). Quasimaps stay out of scope.

**Generality.** The papers need the following settings, and each section states the widest one its sources support.

- **Algebraic layers.** These are over an algebraically closed field K of characteristic 0: constructible functions, the Behrend function, stack functions, Hall algebras and ε. This follows JOY06, JOY07A–C and JS12. The filed "of finite type over ℂ" is the special case K = ℂ.
- **Behrend function.** It is defined on schemes, algebraic spaces and Artin stacks locally of finite type (JS12 Proposition 4.4, p. 37). VirtualFundamentalClass §5.3 (the intrinsic normal cone) covers Deligne–Mumford stacks only, so the scheme case is stated through the normal cone of an embedding into a smooth scheme (JS12 Definition 4.1, p. 36). The extension to Artin stacks goes through smooth atlases.
- **d-critical loci.** They are stated over an algebraically closed field of characteristic ≠ 2 and in the complex analytic category (JOY15 conventions), together with d-critical Artin stacks (JOY15 Definition 2.53; BBBJ15 Definition 3.12).
- **Sheaf-theoretic layers.** These are over ℂ with Betti coefficients in ℚ: vanishing cycles, the DT perverse sheaf, CoHA, BPS sheaves and the vertex algebra. Their supplier is MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4. BBDJS15 Theorem 6.9 and BBBJ15 Theorem 4.8 also give ℓ-adic and D-module versions; these are recorded as cited remarks through EtaleDualityAndPerverseSheaves §3.5 and LefschetzPencilsAndVanishingCycles §0.5.
- **Moduli of objects.** A dg category of finite type over a field k (TV07). Perfect complexes on a smooth proper k-scheme (TV07 Definition 3.28). Topological realisation over ℂ.
- **Gieseker stability.** It is stated for pure sheaves of any dimension on a projective scheme, in Joyce's form as a permissible weak stability condition on all of coh(X) (JS12 Example 3.8). MinimalModelProgramDictionary §7.3 (open pull request #6482) states it only for torsion-free sheaves on normal projective varieties. That is the narrower form, and it becomes an agreement Check.
- **Tilt stability.** It is stated on smooth projective threefolds over ℂ for real classes (ω, B), ω ample (BMT14 §3). The (b, w)-form of FT24 is a reparametrisation.
- **Descendents.** They are stated for a general datum: a flat π_M : 𝒳 → M, a map π_X : 𝒳 → X, a perfect complex I on 𝒳 and a closed Z ⊆ 𝒳 proper over M off which I is trivialised. The absolute, relative and logarithmic cases are instances. This follows the checker's note and MR24 §5.4, where π_DT is not proper but is proper on the universal subscheme.
- **Stable pairs.** They are defined on any quasi-projective scheme over ℂ. Threefolds come from PT09. S × C, expanded degenerations and relative divisors come from LW15 and NES25.

**Out of scope.** These are excluded from statement. Some appear as cited remarks:

- existence of d-critical structures on −1-shifted symplectic derived schemes and stacks;
- existence of orientations and of orientation data;
- the gluing theorems for the DT perverse sheaf and for the motive MF_{X,s};
- the integration map from the Hall algebra to the quantum torus (KS08 Theorem 8, JS12 Theorems 3.16 and 5.14), wall-crossing formulae and integrality;
- Joyce's theorem that the vertex-algebra axioms hold;
- local geometricity of moduli of objects, existence of good moduli spaces, openness of semistability;
- the DT/PT and GW/DT correspondences;
- associativity, PBW, purity and dimensional-reduction theorems for Hall algebras;
- the Denef–Loeser rationality theorem;
- construction and projectivity of the moduli spaces;
- shifted symplectic derived geometry beyond the cited statements;
- quasimaps;
- K-theoretic Hall algebras beyond the categorical product of 7.2.

Virtual classes stay in VirtualFundamentalClass and its Part II. Stability conditions and slicings stay in BridgelandStability. Hall algebras of constructible functions stay in CountingBundlesAndHallAlgebrasOfCurves §11.5 and HallAlgebraOfFiniteAbelianPGroups (#3344).

**Layers.** Twelve layers, 0–11, derived from the order of construction:

- Layer 0: constructible functions, Euler obstructions and critical loci.
- Layer 1: the Behrend function.
- Layer 2: d-critical loci.
- Layer 3: vanishing-cycle and DT perverse sheaves.
- Layer 4: moduli of objects and their homology.
- Layer 5: stability and semistable moduli.
- Layer 6: motivic Hall algebras and generalised invariants.
- Layer 7: cohomological and categorical Hall algebras.
- Layer 8: BPS sheaves.
- Layer 9: vertex algebras.
- Layer 10: Kontsevich–Soibelman motivic DT invariants.
- Layer 11: curve-counting objects.

**Section numbering and Lean.** Each definition below is one numbered section with its own Needs line, so that a consumer can cite it alone. The numbering is a proposal; the design fixes it.

Suggested.lean declares only what the pinned libraries can express. Stacks, perverse sheaves on analytic spaces, derived moduli, Borel–Moore homology and Grothendieck rings of varieties are absent at the pins. What is statable is listed under Risks.

## Final targets

The 19 filed definitions are marked *(filed)*. Four further notions from the filed scope paragraph are marked *(filed scope)*: Bussi's structure, stacks of filtered representations, the categorical Hall product and Joyce–Song invariants. The rest are supporting definitions that no roadmap or library states. The rule "no gaps" makes them part of this roadmap, each in its own section before its first use.

Locators use the numbering of the versions recorded in `sources.toml`. Page numbers are printed pages of those versions; where a page is not given, the locator is the theorem or section number.

### Layer 0: constructible functions, Euler obstructions and critical loci

**0.1 Constructible functions on Artin stacks** (supporting).

- **Setting.** K algebraically closed of characteristic 0. F is an Artin K-stack, locally of finite type, with affine geometric stabilisers.
- **Definitions.**
  - A subset C ⊆ F(K) is constructible when it is a finite union of F_i(K) for finite-type substacks F_i. It is locally constructible when its intersection with every constructible set is constructible.
  - A function f : F(K) → ℚ (or ℤ) is constructible when it has finite image and constructible level sets off 0. CF(F) and LCF(F) denote the constructible and locally constructible functions.
  - The naive Euler characteristic χ^na(C) is χ(Y) for a finite-type K-scheme Y pseudo-isomorphic to C. Over ℂ this is the compactly supported topological Euler characteristic. The naive weighted Euler characteristic of f is Σ_c c·χ^na(f⁻¹(c)).
  - The stack pushforward along a 1-morphism φ is the naive pushforward of m_φ·f, where m_φ(x) = χ(Iso(φ_*x)/φ_*Iso(x)) divided by χ(Ker φ_*). It is defined when every χ(Ker φ_*) is nonzero.
- **Locator.** JOY06 Definitions 4.1 and 4.3 (p. 12), Definition 4.8 (pp. 14–15), Definition 5.1 with (12)–(13) (pp. 19–20); JS12 §2.
- **Checks.**
  - For F a variety, CF(F) is the usual ring of constructible functions, and χ^na is additive on disjoint constructible pieces.
  - χ^na([Spec K/𝔾_m]) = 1, computed on the K-point. The stack pushforward to Spec K of the constant function 1 on [Spec K/𝔾_m] is not defined, since χ(𝔾_m) = 0.
  - χ^na(ℙ¹) = 2 and χ^na(𝔸¹) = 1.
- *Needs:* SchemeAndStackFoundations §§1.18–1.21 (algebraic stacks).

**0.2 Local Euler obstruction and the Euler-obstruction map** (supporting).

- **Setting.** X is a scheme of finite type over K, or a Deligne–Mumford stack (as in BEH09).
- **Definition.**
  - Let V ⊆ X be a prime cycle of dimension p, and let μ : Ṽ → V be its Nash blow-up. This is the closure, in the Grassmannian of rank-p quotients of Ω_V, of the generic quotient. T̃ is the dual of the universal quotient bundle.
  - Eu(V)(P) is the degree of c(T̃) ∩ s(μ⁻¹(P), Ṽ), where s is the Segre class of the normal cone of μ⁻¹(P) in Ṽ.
  - Eu extends linearly to Z_*(X) → CF_ℤ(X).
- **Locator.** BEH09 §1.2, eq. (3), p. 8. MacPherson's original definition is cited there.
- **Checks.**
  - For V smooth, Eu(V) is the indicator function of V.
  - For a reduced curve V, Eu(V)(P) is the multiplicity of V at P.
  - Eu commutes with étale pullback, which is what makes it well defined on Deligne–Mumford stacks.
- *Needs:* SchemeAndStackFoundations §4.14 (Quot schemes and Grassmannians of quotients), §5.4 (Chern classes), §5.5 (normal cones and Segre classes); VirtualFundamentalClass §1.5.

**0.3 Critical loci** (supporting).

- **Setting.** U is a smooth K-scheme (or a complex manifold) and f : U → 𝔸¹ is regular (or holomorphic).
- **Definition.** Crit(f) ⊆ U is the closed subscheme (or complex analytic subspace) cut out by df ∈ Γ(Ω_U). Its ideal is the image of df : T_U → O_U.
- **Locator.** JOY15 Definition 2.5 and the discussion before it, p. 11; JS12 Definition 4.6.
- **Checks.**
  - Crit(x³/3) on 𝔸¹ is Spec K[x]/(x²).
  - Crit(0) = U.
  - For f a nondegenerate quadratic form, Crit(f) is the reduced origin.
- *Needs:* Mathlib `KaehlerDifferential`; ComplexComparisonPartII §C-1.1.

### Layer 1: the Behrend function

**1.1 Behrend function** *(filed)*.

- **Setting.** K algebraically closed of characteristic 0. X is a K-scheme, algebraic K-space or Artin K-stack, locally of finite type.
- **Definitions.**
  - For X of finite type with a closed embedding into a smooth M, let c_{X/M} = Σ_{C′} (−1)^{dim π(C′)} mult(C′) π(C′), summed over the irreducible components C′ of the normal cone C_X M. This cycle is independent of M; that is Behrend's theorem, cited. It glues to c_X étale-locally.
  - The Behrend function is ν_X := Eu(c_X) (0.2).
  - For Artin stacks, ν_X is the unique locally constructible function with φ^*ν_X = (−1)^n ν_W for every smooth φ : W → X of relative dimension n from a finite-type scheme.
  - Behrend's Milnor-fibre formula is a cited theorem: ν_{Crit(f)}(x) = (−1)^{dim U}(1 − χ(MF_f(x))) for f holomorphic on a complex manifold U.
- **Locator.** BEH09 §1.1 and Definition 1.4, p. 8, with eq. (4); JS12 Definition 4.1 (p. 36), Theorem 4.3 and Proposition 4.4 (p. 37), Definition 4.6 and Theorem 4.7.
- **Relation to existing sections.** VirtualFundamentalClass §5.3 states the intrinsic normal cone of Deligne–Mumford stacks. For such X, c_X is the signed support of that cone, and this agreement is a Check.
- **Checks.**
  - For X smooth of dimension n, ν_X ≡ (−1)^n.
  - For φ : X → Y smooth of relative dimension n, ν_X = (−1)^n φ^*ν_Y.
  - ν_{X×Y} = ν_X ⊠ ν_Y.
  - For X = Spec K[x]/(x²) ⊂ 𝔸¹, ν_X(0) = 2. The normal cone is X × 𝔸¹, one component of multiplicity 2 over a point, so c_X = 2[0]. The Milnor-fibre formula agrees: X = Crit(x³/3), the Milnor fibre of x³ is 3 points, and (−1)¹(1 − 3) = 2.
- *Needs:* 0.1, 0.2, 0.3; VirtualFundamentalClass §1.5, §5.3; SchemeAndStackFoundations §§1.18–1.21, §5.5.

### Layer 2: d-critical loci

**2.1 The sheaf S_X** (supporting).

- **Setting.** X is a complex analytic space, or a scheme over K with char K ≠ 2.
- **Definition.**
  - S_X is the sheaf of K-vector spaces characterised as follows. For every open R ⊆ X and closed embedding i : R ↪ U into a smooth U with ideal I, S_X|_R ≅ ker(d : i⁻¹(O_U/I²) → i⁻¹(Ω_U/IΩ_U)).
  - The identifications are compatible along morphisms of embeddings.
  - There is a decomposition S_X = K_X ⊕ S⁰_X. Here S⁰_X is the kernel of the composite S_X → O_X → O_{X_red}.
- **Locator.** JOY15 Theorem 2.1.
- **Checks.**
  - For X smooth over a field of characteristic 0 (or a complex manifold), embedded in itself, S_X = K_X, the locally constant functions. In characteristic p > 2 the kernel of d also contains p-th powers, so this Check needs characteristic 0.
  - For X = Spec K[x]/(x²) ⊂ 𝔸¹, the class of x³ lies in S⁰_X and is nonzero. x³ ∉ (x⁴), and d(x³) = 3x²dx ∈ IΩ.
- *Needs:* 0.3; Mathlib `KaehlerDifferential`; ComplexComparisonPartII §C-1.1.

**2.2 d-critical locus and critical charts** *(filed)*.

- **Definitions.**
  - A d-critical structure on X is a section s ∈ H⁰(S⁰_X) such that X is covered by critical charts. A critical chart is (R, U, f, i) with R ⊆ X open, U smooth, f regular or holomorphic with f|_{R_red} = 0, and i : R ↪ U a closed embedding with i(R) = Crit(f) and s|_R = i⁻¹(f) + I².
  - An embedding of critical charts Φ : (R, U, f, i) ↪ (S, V, g, j) is a locally closed embedding with Φ ∘ i = j|_R and f = g ∘ Φ.
  - Smooth pullback of d-critical structures is defined.
- **Locator.** JOY15 Definition 2.5 (p. 11), Proposition 2.8, Definition 2.26 (p. 20).
- **Checks.**
  - For f with f|_{Crit(f)_red} = 0, (Crit(f), f + I²) is a d-critical locus with one chart. Without the vanishing on Crit(f)_red, the class f + I² does not lie in S⁰.
  - A smooth X with s = 0 is d-critical, with the chart (X, X, 0, id).
  - Spec K[x]/(x²) with s = x³/3 + (x⁴) is d-critical. The embedding into 𝔸¹ with f = 0 is not a critical chart, since Crit(0) = 𝔸¹.
- *Needs:* 2.1.

**2.3 d-critical stacks** (supporting).

- **Definition.**
  - An Artin stack X has a sheaf S_X on the lisse-étale site with S_X(T, t) = S_T for smooth t : T → X.
  - A d-critical stack is (X, s) with s ∈ H⁰(S⁰_X) such that t^*(s) makes T a d-critical locus for every smooth t.
- **Locator.** JOY15 Definition 2.53; BBBJ15 Definition 3.12 and Theorem 3.15.
- **Checks.**
  - For X a scheme, the definition agrees with 2.2.
  - Let a smooth affine group G act on a smooth U, with f G-invariant. The structure f + I² on Crit(f) is G-invariant and descends to a d-critical structure on [Crit(f)/G].
- *Needs:* 2.2; SchemeAndStackFoundations §§1.18–1.21.

**2.4 Virtual canonical bundle and orientations** *(filed)*.

- **Definitions.**
  - For an embedding Φ of critical charts, N_{UV} is the normal bundle and q_{UV} the nondegenerate normal Hessian. J_Φ : i^*(K_U^{⊗2})|_{R_red} ≅ j^*(K_V^{⊗2})|_{R_red} is built from the determinant of the dual of (2.15) and det(q_{UV}).
  - K_{X,s} is the line bundle on X_red with isomorphisms ι_{R,U,f,i} : K_{X,s}|_{R_red} ≅ i^*(K_U^{⊗2})|_{R_red} for every chart, satisfying ι_{S,V,g,j} = J_Φ ∘ ι_{R,U,f,i}. The datum is unique up to canonical isomorphism.
  - The predicate is stated here. Existence is JOY15 Theorem 2.28, cited.
  - An orientation is a line bundle K^{1/2} on X_red with K^{1/2}⊗K^{1/2} ≅ K_{X,s}.
  - For a chart, Q_{R,U,f,i} is the principal ℤ/2-bundle of local isomorphisms α : K^{1/2}|_{R_red} → i^*(K_U)|_{R_red} with α ⊗ α = ι_{R,U,f,i}. This is the μ₂-torsor of SchemeAndStackFoundations §2.11.
  - On d-critical stacks, K_{X,s} is a line bundle on X_red compatible with smooth pullback.
- **Locator.** JOY15 Definition 2.26 and (2.27) (p. 20), Theorem 2.28 (p. 21), Definition 2.31 (pp. 22–23), Theorem 2.56 and Definition 2.57; BBBJ15 Definition 3.16.
- **Checks.**
  - For X = Crit(f) with its one chart, K_{X,s} ≅ K_U^{⊗2}|_{X_red}.
  - For f = 0 on a smooth U, X = U and K_{X,s} = K_U^{⊗2}, so K_U is an orientation.
  - Stabilising (U, f) to (U × 𝔸¹, f ⊞ z²): J_Φ sends ξ^{⊗2} to (ξ ∧ dz)^{⊗2} times det of the one-dimensional normal Hessian of z². The design records the constant from JOY15 Proposition 2.25.
  - At a point, κ_x identifies K_{X,s}|_x with (Λ^top T^*_x X)^{⊗2} (JOY15 (2.31)).
- *Needs:* 2.2, 2.3; SchemeAndStackFoundations §2.11; AlgebraicVectorBundles Layers 0B–0C (determinant lines); ComplexManifolds §7.5 (holomorphic canonical bundles), with ComplexKahlerGeometry K4.

**2.5 Bussi's d-critical structure on a Lagrangian intersection** *(filed scope)*.

- **Setting.** (S, ω) is a complex symplectic manifold: a complex manifold with a closed holomorphic 2-form that is nondegenerate at every point. L, M ⊆ S are complex Lagrangian submanifolds: closed complex submanifolds of half dimension on which ω vanishes.
- **Definitions.**
  - X = L ∩ M is the complex analytic intersection.
  - The d-critical structure s_{L,M} is the one whose critical charts include every (X ∩ V, L ∩ V, f, inclusion) for which a symplectomorphism of an open V ⊆ S onto an open subset of T^*L carries L to the zero section and M to the graph of df.
  - Existence, uniqueness and K_{X,s} ≅ K_L|_{X_red} ⊗ K_M|_{X_red} are BUS19 Theorem 3.1, cited.
  - An orientation of a complex Lagrangian is a square root K_L^{1/2}. Orientations of L and M orient (X, s_{L,M}).
- **Locator.** BUS19 Theorem 3.1 (p. 25) with its proof in §3.2, Definition 1.16; GS26 Definition 1.17 (the same notion, called "orientation data").
- **Checks.**
  - For S = T^*U with L the zero section and M = Γ_{df}, X = Crit(f) with s = f + I², as in 2.2.
  - For L = M, X = L is smooth with s = 0.
  - For transverse L and M, X is a finite set of reduced points.
- *Needs:* 2.2, 2.4; ComplexManifolds §§7.1–7.5 (complex manifolds, holomorphic cotangent and canonical bundles, normal bundles); ComplexComparisonPartII §C-1.1. No roadmap states a holomorphic symplectic form or a complex Lagrangian; see Risks.

### Layer 3: vanishing-cycle and DT perverse sheaves

**3.1 Perverse sheaves with monodromy and ℤ/2-twists** (supporting).

- **Definitions.**
  - On a complex analytic space or a complex variety X, a perverse sheaf with monodromy is a pair (P, T) with P a perverse sheaf of ℚ-vector spaces (MixedHodgeModulesAndIrregularHodgeTheory §1.3) and T ∈ Aut(P).
  - For a principal ℤ/2-bundle Q → X, P ⊗_{ℤ/2} Q is the twist of P by the rank-one local system Q ×_{ℤ/2} ℚ, with sign action.
  - Verdier duality 𝔻_X is that of MHM §1.2.
- **Locator.** BBDJS15 Definition 2.9 and §2.1–2.2.
- **Checks.**
  - Twisting twice by the same Q is canonically trivial.
  - Twisting commutes with restriction to opens and with 𝔻_X.
- *Needs:* MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; SchemeAndStackFoundations §2.11.

**3.2 The perverse sheaf of vanishing cycles PV_{U,f}** (supporting).

- **Setting.** U is a complex manifold and f : U → ℂ is holomorphic, with X = Crit(f).
- **Definition.**
  - PV_{U,f} := ⊕_{c ∈ f(X)} φ^p_{f−c}(ℚ_U[dim U])|_{X ∩ f⁻¹(c)}. This is a perverse sheaf on X, locally finite in c.
  - It carries the Verdier-duality isomorphism σ_{U,f} : PV ≅ 𝔻_X(PV) and the twisted monodromy τ_{U,f} = (−1)^{dim U} M_{U,f}.
  - The Thom–Sebastiani isomorphism for f ⊞ g is BBDJS15 Theorem 2.13, cited.
- **Locator.** BBDJS15 Definition 2.12 with (2.6)–(2.7), p. 12.
- **Relation to existing sections.** φ^p and its monodromy are MHM §1.4 (pφ = Rφ[−1]). The étale analogue is LefschetzPencilsAndVanishingCycles §0.5 with the Betti comparison of §0.8a.
- **Checks.**
  - For f = 0, PV = ℚ_U[dim U] with τ = (−1)^{dim U}.
  - For f = x² on ℂ, PV is the skyscraper ℚ_0. The monodromy on H̃⁰ of the two-point Milnor fibre is −1, so τ = (−1)·(−1) = id.
  - For f Morse at a point, PV is the skyscraper of rank one there.
- *Needs:* 0.3, 3.1; MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4.

**3.3 The DT perverse sheaf** *(filed)*.

- **Setting.** (X, s, K^{1/2}) is an oriented complex analytic or algebraic d-critical locus over ℂ.
- **Definition (predicate).** A DT perverse sheaf is a triple (P_{X,s}, Σ_{X,s}, T_{X,s}). P_{X,s} is perverse on X, Σ_{X,s} : P ≅ 𝔻_X(P) is a Verdier-duality isomorphism, and T_{X,s} ∈ Aut(P) is the monodromy. For every critical chart there is ω_{R,U,f,i} : P|_R ≅ i^*(PV_{U,f}) ⊗_{ℤ/2} Q_{R,U,f,i} carrying Σ and T to σ_{U,f} and τ_{U,f}. These isomorphisms are compatible along embeddings of charts through the Thom–Sebastiani stabilisation isomorphism Θ_Φ (BBDJS15 Theorem 5.4).
- **Locator.** BBDJS15 Theorem 6.9, (6.6) and (6.9)–(6.10), pp. 62–63. Existence and uniqueness up to canonical isomorphism are that theorem, cited.
- **Checks.**
  - For X smooth with s = 0, P ≅ ℚ_X[dim X] ⊗_{ℤ/2} Q, where Q compares K^{1/2} with K_X.
  - For X a reduced point presented as Crit(x²), the stalk is rank one with trivial twisted monodromy. It agrees with the chart (pt, pt, 0) under stabilisation.
  - Restriction to an open subset gives the DT perverse sheaf of the restricted oriented d-critical locus.
  - Changing K^{1/2} by a ℤ/2-bundle twists P by it.
- *Needs:* 2.4, 3.2.

**3.4 Perverse sheaves on Artin stacks and the DT perverse sheaf of a d-critical stack** (supporting).

- **Definitions.**
  - A perverse sheaf on an Artin ℂ-stack X locally of finite type is a compatible family P(T, t) ∈ Perv(T)[n] over smooth t : T → X of relative dimension n, with isomorphisms for smooth morphisms of atlases satisfying cocycle conditions. This descent description uses that perverse sheaves form a stack in the smooth topology (BBBJ15 Theorem 4.2, cited).
  - The DT perverse sheaf of an oriented d-critical stack is the family restricting to P_{T, s(T,t)}[n] with its Σ and T data.
- **Locator.** BBBJ15 Definition 4.6 and Theorem 4.8.
- **Checks.**
  - For X a scheme, the definition agrees with 3.3.
  - For X = [Crit(f)/G] with G connected, the pullback to Crit(f) is PV_{U,f} up to orientation twist and shift.
- *Needs:* 2.3, 3.3; EtaleHomotopyTypes §5.3a (Betti descent for smooth surjections).

### Layer 4: moduli of objects and their homology

**4.1 Moduli of pseudo-perfect modules over a dg category** *(filed)*.

- **Setting.** k is a field and T is a dg category of finite type over k (homotopically finitely presented). The base is connective commutative dg k-algebras or animated k-algebras.
- **Definitions.**
  - A T^op ⊗ R-module E is pseudo-perfect when E(a) is a perfect R-module for every object a.
  - M_T is the derived prestack sending R to the ∞-groupoid of pseudo-perfect T^op ⊗ R-modules and their equivalences, functorial by base change.
  - Toën–Vaquié's theorem that M_T is locally geometric and locally of finite presentation is cited.
  - For a t-structure, the heart substack consists of objects whose fibres at points lie in the heart. Its openness and its 1-Artin truncation are cited.
- **Locator.** TV07 Definition 2.7, Definition 3.2, Theorem 0.2 (= Theorem 3.6), Corollary 0.5.
- **Checks.**
  - For T = k, M_T is the stack of perfect complexes over k. Its heart substack for the standard t-structure has classical truncation ⊔_n BGL_n.
  - For T = kQ with Q a finite quiver, the heart substack is ⊔_d [Rep_d(Q)/GL_d] (4.2).
  - A dg functor T → T′ induces M_{T′} → M_T by restriction.
- *Needs:* DGAInfinity Layer 1 and §5.5 (perfect modules); DerivedModuleAlgebra Layer 4 (perfect complexes); QuasicoherentSheavesOnPrestacks (#2450) (prestacks, Perf, geometric stacks); EnhancedDerivedSheaves E5:animation.

**4.2 Stacks of representations and of filtered representations** *(filed scope)*.

- **Setting.** Q is a finite quiver, I a two-sided ideal of relations, and d, e ∈ ℕ^{Q₀}.
- **Definitions.**
  - Rep_d(Q, I) ⊆ ⊕_{a : i→j} Hom(k^{d_i}, k^{d_j}) is the closed subscheme of representations satisfying I. G_d = Π GL_{d_i} acts by conjugation, and 𝔐_d := [Rep_d(Q, I)/G_d].
  - The stack of filtered representations 𝔐_{d,e} = [Rep_{d,e}/G_{d,e}] parametrises pairs of representations 0 ⊆ A ⊆ B with dim A = d and dim B = d + e. Rep_{d,e} consists of representations preserving a fixed flag, and G_{d,e} is the parabolic.
  - It comes with q : 𝔐_{d,e} → 𝔐_d × 𝔐_e (subobject, quotient) and p : 𝔐_{d,e} → 𝔐_{d+e}.
  - Rep_d(Q) with potential W carries the function Tr(W). Its critical locus is the stack of representations of the Jacobi algebra.
- **Locator.** KS11 §§2.1–2.2 (pp. 8–11); PT24C3 (2.1); PAD23 §§2.1–2.2.
- **Checks.**
  - p is proper and representable, and q is a vector bundle stack when I = 0.
  - For the one-vertex quiver with no arrows, 𝔐_n = BGL_n and 𝔐_{1,1} = BP with P ⊂ GL₂ the Borel subgroup.
  - Crit(Tr(z[x, y])) on Rep_d of the three-loop quiver is the commuting variety.
- *Needs:* RepresentationTheory/QuiverRepresentations; SchemeAndStackFoundations §1.17, §1.21 (quotient stacks); DGAInfinity Layer 1.

**4.3 Framed representations and noncommutative Hilbert schemes** *(filed)*.

- **Setting.** m, n, d ≥ 0 and A = k⟨x₁, …, x_m⟩.
- **Definitions.**
  - X = Hom(kⁿ, k^d) ⊕ End(k^d)^m. A tuple (f, φ₁, …, φ_m) is stable (cyclic) when k⟨φ₁, …, φ_m⟩ · f(kⁿ) = k^d.
  - GL_d acts freely on the stable locus X^s, and H^{(m)}_{d,n} := X^s/GL_d is the geometric quotient. It is the moduli of n-framed representations of the m-loop quiver, a stability locus of the framed quiver Q^{(m)}_n.
  - NHilb_{m,d} := H^{(m)}_{d,1} parametrises left ideals of codimension d in A.
  - For m = 3, NHilb(d) carries Tr W = Tr Z[X, Y].
- **Locator.** REI05 Definition 1.1 and Lemma 1.2 (pp. 2–3); PT24C3 §2.10 (p. 19); PAD23 §2.3.
- **Checks.**
  - H^{(m)}_{0,n} is a point and NHilb_{m,1} ≅ 𝔸^m.
  - dim H^{(m)}_{d,n} = nd + (m − 1)d². For n = 1 this is the filed (m − 1)d² + d.
  - NHilb_{1,d} ≅ 𝔸^d: cyclic pairs (v, X) up to conjugation are classified by the characteristic polynomial of X.
  - For m = 3, the closed locus where X, Y, Z commute is Hilb^d(𝔸³). Its identification with Crit(Tr W) is a cited theorem (PT24C3 §2.10).
- *Needs:* 4.2; SchemeAndStackFoundations §1.17 (geometric quotients), §4.14 (Hilbert schemes).

**4.4 The moduli stack of perfect complexes** *(filed)*.

- **Setting.** X is a smooth proper scheme over k. More generally, Perf(X) may be replaced by a smooth proper dg category.
- **Definitions.**
  - M_X := M_{Perf(X)}, the D⁻-stack of perfect complexes on X, with universal complex 𝒢 on M_X × X.
  - The direct-sum map Σ : M_X × M_X → M_X satisfies (Σ × id)^*𝒢 = 𝒢_{13} ⊕ 𝒢_{23}.
  - The action ρ : BG_m × M_X → M_X is determined by (ρ × id)^*𝒢 = 𝒬 ⊠ 𝒢, with 𝒬 the universal line bundle.
  - M_X^rig is the rigidification along scalar automorphisms.
  - Over ℂ, M_X = ⊔_α M_α over α ∈ π₀(M_X^top). Blanc's identification with K⁰_sst(X) is a cited theorem.
  - The Ext complex is Ext = (π₁₂)_*(𝒢_{13}^∨ ⊗ 𝒢_{23}) on M_X × M_X.
  - The stack of pairs P_X = M_X × M_X carries Σ^pa, ρ^pa and Ext^pa.
  - The open substack of coherent sheaves is the heart substack of 4.1 for the standard t-structure.
- **Locator.** TV07 Definition 3.28; BLM24 Definition 4.1 (p. 43) and Definition 4.4 (pp. 44–45); JOY21 Assumption 4.4 (pp. 69–70).
- **Checks.**
  - For X = Spec k, the objects k^n form BGL_n ⊆ M_X.
  - At a point E, ρ is the inclusion of scalars 𝔾_m ⊆ Aut(E). Σ is associative and commutative up to coherent equivalence, with unit the zero object.
  - For a smooth projective curve, the open substack of degree-d line bundles is AlgebraicModuliForArithmeticGeometry §7.3's Picard stack, and its rigidification is the Picard space.
  - Ext restricted to M_α × M_β has rank χ(α, β).
- *Needs:* 4.1; SchemeAndStackFoundations §2.18; SchemeKTheoryOperations §1.3 (perfect objects); AlgebraicModuliForArithmeticGeometry §5.1 (rigidification), §7.3 (Picard stacks); TopologicalKTheory T2.

**4.5 Topological realisation, homology and Borel–Moore homology of stacks** (supporting).

- **Definitions.**
  - For an Artin ℂ-stack 𝔛 locally of finite type, 𝔛^top is its topological realisation, natural up to homotopy. For a simplicial atlas it is the geometric realisation of the Betti realisation of the nerve. For [S/G] it is (S^an × EG^an)/G^an.
  - H_*(𝔛) := H_*(𝔛^top; ℚ) and H^*(𝔛) := H^*(𝔛^top; ℚ).
  - Chern classes of a perfect complex come through 𝔛^top → BU × ℤ.
  - Borel–Moore homology of a quotient stack [S/G] is defined through finite-dimensional approximations S ×^G U, with U open in a G-representation, G acting freely on U and complement of large codimension. Its shift and the pushforwards and pullbacks it needs follow DAV24 §2.3.
- **Locator.** JOY21 Definition 2.2; BLM24 Definition 4.1 (Blanc's construction); DAV24 §2.3; GRO19 Definition 4.8 (class D).
- **Checks.**
  - BG_m^top ≃ ℂP^∞, so H^*(BG_m) = ℚ[t] with deg t = 2.
  - H^*(BGL_n) = ℚ[x₁, …, x_n]^{S_n}.
  - For a variety, these are the usual homology and Borel–Moore homology of S^an.
  - H^BM_*([pt/G]) is H^{−*}(BG) shifted by 2 dim G.
- *Needs:* EtaleHomotopyTypes §§5.2–5.3a; AlgebraicTopology Layers 2 and 6 (singular homology, cohomology, cap products), §8.8 (classifying spaces); CharacteristicClasses C3.2 (Chern classes), C5.2 (Borel's theorem); MixedHodgeModulesAndIrregularHodgeTheory §1.2 (dualising complexes); TopologicalKTheory T2.

### Layer 5: stability and semistable moduli

**5.1 Pure sheaves and Gieseker stability** (supporting; general form of MinimalModelProgramDictionary §7.3).

- **Setting.** X is a projective scheme over K with an ample line bundle O_X(1).
- **Definitions.**
  - A coherent sheaf is pure of dimension e when every nonzero subsheaf has support of dimension e.
  - The reduced Hilbert polynomial is p_E = P_E/r_E, with r_E the leading coefficient.
  - Joyce's total order on monic polynomials puts lower-degree polynomials above higher-degree ones. With it, τ(α) = p_α is a permissible weak stability condition on coh(X), and τ-semistable sheaves are automatically pure.
  - On pure sheaves of a fixed dimension, semistability means p_F ≤ p_E for all 0 ≠ F ⊊ E, and stability means <.
- **Locator.** JS12 Example 3.8 (pp. 27–28); JOY07C Definitions 4.1–4.2; PT09 §1 (purity), p. 3.
- **Checks.**
  - On torsion-free sheaves on a normal projective variety, this is MinimalModelProgramDictionary §7.3's Gieseker stability.
  - O_C ⊕ O_p is not pure. Under Joyce's order its subsheaf O_p destabilises it.
  - Line bundles on an integral curve are stable.
- *Needs:* SchemeAndStackFoundations §2.6 (cohomology of coherent sheaves), §4.14 (Hilbert polynomials); MinimalModelProgramDictionary §7.3 (#6482).

**5.2 Tilt stability on threefolds** *(filed)*.

- **Setting.** X is a smooth projective threefold over ℂ, with ω ample and B real classes in NS(X)_ℝ.
- **Definitions.**
  - B_{ω,B} is the tilt of Coh(X) at the torsion pair (T_{ω,B}, F_{ω,B}) defined by μ_{ω,B}-Harder–Narasimhan slopes > 0 and ≤ 0.
  - ν_{ω,B}(E) = (ω·ch₂^B(E) − (ω³/6) ch₀^B(E))/(ω²·ch₁^B(E)), with value +∞ when the denominator vanishes.
  - E ∈ B_{ω,B} is ν-semistable (stable) when ν(F) ≤ ν(E/F) (resp. <) for every nonzero proper subobject F.
  - FT24's form, for ω ∝ H and B = bH with w > b²/2, uses A_b = {E^{−1} → E⁰ : μ_H^+(ker) ≤ b, μ_H^−(coker) > b} and ν_{b,w} = (ch₂·H − w ch₀H³)/(ch₁·H² − b ch₀H³). Objects of D^b(X) are semistable when a shift lies in A_b and has no destabilising subobject.
- **Locator.** BMT14 Definition 3.1.2 (p. 10), (7) and Definition 3.2.3 (p. 12); FT24 (6)–(9) (p. 4) and Definition 1.1 (p. 5).
- **Relation to existing sections.** The tilt construction is BridgelandStability §7.1 and tilting stability conditions are §7.2. Tilt stability is a weak stability condition, outside BridgelandStability's §2.1 stability functions. This roadmap states the slope and the predicate.
- **Checks.**
  - O_x ∈ A_b with ν_{b,w}(O_x) = +∞.
  - For n > b, O(nH) ∈ A_b and ν_{b,w}(O(nH)) = (n²/2 − w)/(n − b).
  - The denominator ch₁·H² − b ch₀H³ is ≥ 0 on A_b.
  - With B = bH, ω = αH (α > 0) and w = b²/2 + α²/6, ν_{ω,B} = (ν_{b,w} − b)/α. The two parametrisations have the same semistable objects.
- *Needs:* 5.1; BridgelandStability §§7.1–7.2; SchemeAndStackFoundations §§5.4, 5.8 (Chern character), Layer 5 (intersection numbers); MinimalModelProgramDictionary §7.3 (slope stability).

**5.3 Good moduli spaces** (supporting).

- **Definition.** A quasi-compact, quasi-separated morphism φ : 𝔛 → Y from an Artin stack to an algebraic space is a good moduli space when φ is cohomologically affine and O_Y → φ_*O_𝔛 is an isomorphism.
- **Locator.** ALP13 Definition 4.1 (p. 2362), Examples 8.1–8.4.
- **Relation to existing sections.** Cohomological affineness is SchemeAndStackFoundations §1.22a. The tame coarse spaces of §1.23 are good moduli spaces (ALP13 Remark 4.2). AlgebraicModuliForArithmeticGeometry and EquivariantIntersectionTheory use the notion by citation without stating it.
- **Checks.**
  - [𝔸¹/𝔾_m] → Spec k is a good moduli space.
  - [ℙ¹/𝔾_m] → Spec k is not.
  - For G linearly reductive acting on an affine X, [X/G] → X//G is one.
- *Needs:* SchemeAndStackFoundations §1.22a, §1.23.

**5.4 Mukai vectors** (supporting).

- **Definition.** On a K3 or abelian surface S, v(E) = ch(E)·√td(S) ∈ H^*_alg(S, ℤ). The Mukai pairing is (v, w) = −∫ v^∨·w. A vector is primitive when it is indivisible.
- **Locator.** BM14 §5 (p. 18).
- **Checks.**
  - v(k(x)) = (0, 0, 1) and v(O_S) = (1, 0, 1) on a K3 surface.
  - (v(E), v(F)) = −χ(E, F).
- *Needs:* SchemeAndStackFoundations §5.8; K3Surfaces.

**5.5 Moduli stack of semistable objects** *(filed)*.

- **Setting.** X is smooth projective, with σ a Bridgeland stability condition with heart A and a phase interval, a tilt stability (5.2), or Gieseker stability (5.1). v is a class.
- **Definitions.**
  - For σ Bridgeland or tilt, M^σ(v) is the substack of the stack of relatively perfect, universally gluable complexes on X × T whose fibres at geometric points are σ-semistable of class v with phase in the fixed interval.
  - Universally gluable means Rf_*RHom(E, E) ∈ D^{≥0} after every base change.
  - For Gieseker stability, M(v) is the stack of semistable sheaves of class v.
  - Openness, the good moduli space whose points are S-equivalence classes, and the derived enhancement as an open substack of M_X are cited.
- **Locator.** LIE06 Definition 2.1.8 (p. 5) and Theorem 4.2.1; AHLH23 Examples 7.26 and 7.29; PTK3 §8.2; BM14 §5.
- **Checks.**
  - On a smooth projective curve with v = (1, d), M(v) is the Picard stack Pic^d.
  - On a K3 surface with v = (0, 0, 1), the semistable sheaves are the skyscrapers k(x), and M(v) ≅ S × B𝔾_m.
  - Shifting by [1] identifies M^σ(v) with M^σ(−v) for the shifted phase interval.
- *Needs:* 4.4, 5.1, 5.2, 5.3, 5.4; BridgelandStability Layers 2–3.

### Layer 6: motivic Hall algebras and generalised invariants

**6.1 Stack functions and relative Grothendieck groups of stacks** (supporting).

- **Definitions.**
  - For F an algebraic K-stack with affine geometric stabilisers, SF(F) is the ℚ-vector space on classes [(R, ρ)]. Here R is of finite type with affine stabilisers and ρ : R → F, up to 1-isomorphism over F. The relations are [(R, ρ)] = [(S, ρ|_S)] + [(R∖S, ρ|_{R∖S})] for closed S.
  - The representable version requires ρ representable.
  - K(St/F) adds the Zariski-fibration relations (BRI12).
  - Pushforward, pullback and the fibre-product multiplication are defined.
- **Locator.** JOY07B Definition 3.1 (p. 8); BRI12 Definitions 3.6 and 3.10.
- **Relation to existing sections.** For F = Spec k and varieties this is MotivesAndAlgebraicCycles §4.20's K₀Var.
- **Checks.**
  - [GL_n] is invertible in K(St/ℂ) after inverting L and L^i − 1, and [BGL_n] = [GL_n]^{-1}.
  - [B𝔾_m] = 1/(L − 1).
- *Needs:* 0.1; MotivesAndAlgebraicCycles §4.20.

**6.2 Motivic Hall algebra** *(filed)*.

- **Setting.** A is an abelian category whose objects form an algebraic stack 𝔐 with affine stabilisers, for example Coh(X) for X projective.
- **Definitions.**
  - 𝔐(n) is the stack of n-step flags 0 = E₀ ⊆ ⋯ ⊆ E_n with flat factors. a_i takes the i-th factor and b the total object.
  - The Hall product of [U → 𝔐] and [V → 𝔐] is [W → 𝔐], where W = (U × V) ×_{𝔐×𝔐} 𝔐(2) via (a₁, a₂) (subobject first), mapped to 𝔐 by b.
  - The unit is [𝔐₀ ⊆ 𝔐].
- **Locator.** BRI12 §4.1 (pp. 16–17) and §4.2 with Theorem 4.3 (pp. 18–19); JOY07A Definition 5.1 (p. 31).
- **Checks.**
  - [𝔐₀ ⊆ 𝔐] is a two-sided unit.
  - For A = Vect_k and δ_n = [BGL_n → 𝔐], δ₁ * δ₁ = [BP → BGL₂].
  - Both triple products are represented by 𝔐(3) (BRI12 Lemma 4.4).
- *Needs:* 4.2, 4.4, 6.1.

**6.3 Joyce's ε stack function** *(filed)*.

- **Setting.** (τ, T, ≤) is a permissible weak stability condition on A, for example Gieseker stability (5.1). δ^α_ss(τ) is the characteristic stack function of the τ-semistable locus of class α.
- **Definition.** ε̄^α(τ) = Σ_{n≥1} ((−1)^{n−1}/n) Σ δ^{α₁}_ss * ⋯ * δ^{α_n}_ss, summed over α₁ + ⋯ + α_n = α with τ(α_i) = τ(α) and nonempty semistable loci. The sum is finite by permissibility.
- **Locator.** JS12 Definition 3.10, (3.4), p. 28; JOY07C Definition 8.1, (107), where it is written δ̄^α_si(τ).
- **Cited theorem.** ε̄^α(τ) lies in the Lie subalgebra of stack functions supported on virtual indecomposables (JS12 Theorem 3.11; JOY07C Theorem 8.7).
- **Checks.**
  - If α has no decomposition α₁ + α₂ with τ(α_i) = τ(α) and nonempty semistable loci, ε̄^α = δ^α_ss.
  - If the only such decompositions of α = 2β are α and β + β, then ε̄^α = δ^α_ss − ½ δ^β_ss * δ^β_ss.
  - In the completed algebra graded by the classes of a fixed τ-value t, 1 + Σ_{τ(β)=t} δ^β_ss = exp(Σ_{τ(β)=t} ε̄^β).
- *Needs:* 5.1, 6.2.

**6.4 Joyce–Song generalised DT invariants** *(filed scope)*.

- **Setting.** X is a projective Calabi–Yau threefold over ℂ with Gieseker stability τ.
- **Definitions.**
  - L̃(X) is the Lie algebra on symbols λ̃^α with [λ̃^α, λ̃^β] = (−1)^{χ̄(α,β)} χ̄(α, β) λ̃^{α+β}.
  - Ψ̃ is the ℚ-linear map from stack functions supported on virtual indecomposables to L̃(X). It weights the virtual-indecomposable representative by the Behrend function and takes χ.
  - DT̄^α(τ) is defined by Ψ̃(ε̄^α(τ)) = −DT̄^α(τ) λ̃^α. Equivalently, DT̄^α(τ) = −χ^na(M^α_ss, Π^CF ∘ Π̄^{χ,ℚ}(ε̄^α(τ)) · ν_M).
  - That Ψ̃ is a Lie algebra morphism is JS12 Theorem 5.14 and is not stated.
- **Locator.** JS12 Definition 5.13 with the projection Π^CF defined before (5.6), Definition 5.15 and (5.7)–(5.8); JOY07B Definition 5.13 (the projections Π^vi_n).
- **Checks.**
  - If M^α_ss = M^α_st, then DT̄^α(τ) is the Behrend-weighted Euler characteristic of the coarse stable moduli space (JS12 Proposition 5.17, cited).
  - (−1)^{χ̄(α,β)} χ̄(α, β) is antisymmetric, so L̃(X) satisfies the Jacobi identity.
- *Needs:* 1.1, 6.3.

### Layer 7: cohomological and categorical Hall algebras

**7.1 Cohomological Hall algebra** *(filed)*.

- **Setting.** 𝔐 = ⊔_γ 𝔐_γ is a moduli stack of objects of an abelian category with the stack 𝔐_{γ′,γ″} of short exact sequences, q : 𝔐_{γ′,γ″} → 𝔐_{γ′} × 𝔐_{γ″} and proper p : 𝔐_{γ′,γ″} → 𝔐_{γ′+γ″}. Examples are quiver representations with or without potential, sheaves, and objects of 2CY or 3CY categories.
- **Definitions.**
  - The CoHA is ⊕_γ H(𝔐_γ), with H the equivariant cohomology (KS11), the Borel–Moore homology (DAV24), or the hypercohomology of φ_{Tr W} (KS11 §4.7), each with its shift.
  - The product is p_* ∘ q^!. Here q^! is smooth pullback for quivers, or virtual pullback when q is quasi-smooth (2CY).
  - The relative CoHA lives in the derived category of the good moduli space.
- **Locator.** KS11 §§2.1–2.2 (pp. 8–11), §2.5 (p. 13), §§2.6–2.7, §4.7; DAV24 §2.3; DM20 Definition 5.2.
- **Checks.**
  - The class 1 ∈ H(𝔐₀) = H(pt) is the unit.
  - For one vertex and no arrows, 𝔐_n = BGL_n and H(𝔐_n) = ℚ[x₁, …, x_n]^{S_n}.
  - For quivers, the product H(𝔐_{γ′}) ⊗ H(𝔐_{γ″}) → H(𝔐_{γ′+γ″}) shifts cohomological degree by −2χ_Q(γ′, γ″). Regrading H(𝔐_γ) by χ_Q(γ, γ) removes the shift exactly when χ_Q is symmetric (KS11 §2.6). In general a twisted grading is needed (KS11 §2.7).
- *Needs:* 4.2, 4.5, 3.2; SchemeAndStackFoundations §5.5 (refined Gysin maps); VirtualFundamentalClass (virtual pullback); GrothendieckEulerForms (Euler pairing).

**7.2 The categorical Hall product** *(filed scope)*.

- **Definitions.**
  - For a quiver, the categorical Hall product is D^b(𝔐_d) ⊗ D^b(𝔐_e) → D^b(𝔐_{d+e}), F ⊠ G ↦ Rp_* Lq^*(F ⊠ G) (q is smooth, so Lq^* = q^*).
  - With a potential, the same formula on singularity categories of the zero fibres D_sg(𝔐_{d,0}) is precomposed with the Thom–Sebastiani equivalence. D_sg := D^b coh / Perf is the Verdier quotient.
- **Locator.** PAD23 Definition 3.1 (p. 29) and §§2.10–2.13; PT24C3 (1.6).
- **Checks.**
  - For one vertex and no arrows, O_{BGL_d} * O_{BGL_e} = Rp_*O_{BP_{d,e}}, the pushforward along BP_{d,e} → BGL_{d+e}.
  - The product is compatible with the grading by 𝔾_m-weights of the diagonal cocharacter, which adds.
- *Needs:* 4.2; SchemeAndStackFoundations §1.22 (QCoh on stacks); InfinityCategoryTheory/StableInfinityCategories §6.3 (Verdier quotients); StablePeriodicCurved Layer 7 (matrix factorisations, local form).

### Layer 8: BPS sheaves

**8.1 Lie algebra objects in perverse sheaves on a monoid** (supporting).

- **Setting.** (M, ⊕) is a commutative monoid in complex varieties with ⊕ finite. Perv(M) is symmetric monoidal under F ⊠_⊕ G := ⊕_*(F ⊠ G), with Koszul signs, and ψ-twisted signs where needed.
- **Definitions.**
  - The free Lie algebra object Free_{⊠-Lie}(V) is the image of V in the tensor algebra object under the Lie operad.
  - The generalised half Kac–Moody Lie algebra object n^+_{M,G} is generated by G with Serre relations.
- **Locator.** DHSMB §3.5; DHSM p. 8.
- **Checks.**
  - For M = ℕ (a point in each degree), these are the free Lie superalgebra and the half Kac–Moody algebra on graded vector spaces.
  - The degree-two part of Free_{⊠-Lie}(V) for V in degree one is the anti-invariant part of ⊕_*(V ⊠ V) under the swap.
- *Needs:* MixedHodgeModulesAndIrregularHodgeTheory §1.3; Mathlib `FreeLieAlgebra` (agreement Check).

**8.2 BPS sheaf** *(filed)*.

- **Definitions.**
  - **Quivers with potential.** For (Q, W) and a μ-generic King stability ζ, BPS^ζ_{W,d} := φ^mon_{Tr(W)^ζ_d} IC_{M^{ζ-ss}_d}(ℚ) on the coarse moduli space if M^{ζ-st}_d ≠ ∅, and 0 otherwise.
  - **2CY categories.** For a 2-Calabi–Yau category A satisfying DHSMB's Assumptions with good moduli space JH : 𝔐_A → M_A, BPS_{A,Lie} := n^+_{M_A, G_A}.
  - In the totally negative case BPS_{A,Lie} = Free_{⊠-Lie}(⊕_{a∈Σ_A} IC(M_{A,a})). In the K3 case v = dv₀ with ⟨v₀, v₀⟩ ≥ 2, BPS_v is the degree-d part of Free_{⊠-Lie}(⊕_{e≥1} IC(M(ev₀))).
  - BPS cohomology is hypercohomology.
- **Locator.** DM20 Theorem A and §4.2 (with Definition 3.1 for μ-genericity); DHSMB Definition 7.15 (p. 37); DHSM p. 8; PTK3 §8.2.
- **Checks.**
  - BPS_{v₀} = IC(M(v₀)), and its hypercohomology is IH^*(M(v₀)).
  - BPS_{2v₀} = IC(M(2v₀)) ⊕ (the swap-anti-invariant part of ⊕_*(IC(M(v₀)) ⊠ IC(M(v₀)))).
  - BPS_v is a direct summand of a finite sum of ⊕_*(IC(M(e₁v₀)) ⊠ ⋯ ⊠ IC(M(e_kv₀))) with Σe_i = d. In particular it is supported on M(v).
  - For the Jordan quiver with W = 0, BPS_1 = ℚ_{𝔸¹}[1].
- *Needs:* 3.2, 5.3, 5.5, 8.1; MixedHodgeModulesAndIrregularHodgeTheory §1.3 (IC), §5.3.

### Layer 9: vertex algebras

**9.1 Graded vertex algebras** (supporting; signed extension of AffineLieAlgebras §A6.1).

- **Definition.** A graded vertex algebra (V_*, 1, e^{zD}, Y) is a ℤ-graded ℚ-vector space with:
  - a vacuum 1 ∈ V₀;
  - a translation D of degree 2;
  - a degree-preserving state-field map Y(u, z) = Σ u_n z^{−n−1}, where u_n has degree a − 2n − 2 for u ∈ V_a.
  - The axioms are Y(1, z) = id, Y(v, z)1 = e^{zD}v, and weak commutativity with the Koszul sign (−1)^{ab}.
  - The parity is degree mod 2, so these are vertex superalgebras.
- **Locator.** JOY21 Definition 4.1.
- **Relation to existing sections.** For V concentrated in even degrees this is AffineLieAlgebras §A6.1's formal vertex algebra. The lattice examples are VertexOperatorAlgebrasAndTensorCategories §0.3c.
- **Checks.**
  - The commutative example: a graded-commutative algebra with a degree-2 derivation D and Y(u, z)v = (e^{zD}u)v.
  - D1 = 0.
- *Needs:* AffineLieAlgebras §A6.1.

**9.2 Joyce's vertex algebra** *(filed)*.

- **Setting.** The data of JOY21 Assumption 4.4: an additive ℂ-linear category B with moduli stack 𝔐 = ⊔_α 𝔐_α, direct sum Φ, BG_m-action Ψ, a form χ, and a perfect complex E• on 𝔐 × 𝔐 of rank χ(α, β) with its additivity isomorphisms. 4.4 is an instance.
- **Definitions.**
  - V_* = ⊕_α H_{*−2χ(α,α)}(𝔐_α).
  - The vacuum is the class of the zero object. D is defined by Ψ_*(t ⊠ −), with t dual to c₁.
  - Y(u, z)v = (−1)^{χ(α,β)} Σ_{i,j≥0} z^{χ(α,β)+χ(β,α)−i+j} (Φ_{α,β} ∘ (Ψ_α × id))_*(t_j ⊠ ((u ⊠ v) ∩ c_i(E•_{α,β} ⊕ σ^*(E•_{β,α})^∨))).
  - The pair variant V^pa on P_X uses Ext^pa (BLM24 Definition 4.4).
  - That these satisfy 9.1 is JOY21 Theorem 4.6 and BLM24 Theorem 4.3, cited.
- **Locator.** JOY21 Assumption 4.4 (pp. 69–70), Definition 4.5 with (4.10)–(4.11); BLM24 Definition 4.1 (p. 43), Definition 4.4 (pp. 44–45).
- **Checks.**
  - Y(1, z) = id: Φ restricted to {0} × 𝔐 is the identity, and E• vanishes there.
  - D(1) = 0, since H₂(𝔐₀) = H₂(pt) = 0.
  - For B = vect_ℂ, 𝔐_n = BGL_n, χ(m, n) = mn, and the class of a point in H₀(BGL_n) has V-degree 2n². The filed text took B = Perf(pt), whose components are not BGL_n.
- *Needs:* 4.4, 4.5, 9.1; CharacteristicClasses C3.2 (Chern classes of the realised K-theory class).

### Layer 10: Kontsevich–Soibelman motivic DT invariants

**10.1 Ind-constructible categories** (supporting).

- **Definition.** Constructible and ind-constructible sets over a field k of characteristic 0. An ind-constructible A∞-category over k is one whose spaces of objects and morphisms are ind-constructible, with ind-constructible structure maps. 3CY categories are those with a cyclic pairing of degree 3, and they carry potentials W_E on Ext¹(E, E).
- **Locator.** KS08 §3.1, Definitions 6–8, and §3.3.
- **Checks.**
  - The category of finite-dimensional modules over a finitely generated algebra is ind-constructible.
  - The minimal potential W^min_E of a 3CY object begins in degree 3.
- *Needs:* DGAInfinity §9.2 (Calabi–Yau structures), Layer 1.

**10.2 Monodromic Grothendieck rings and the motivic Milnor fibre** (supporting).

- **Definitions.**
  - K₀^μ̂(Var_S) is generated by S-varieties with good μ̂-action, modulo scissor relations and [X × V] = [X × 𝔸ⁿ] for V an affine space with good action. M^μ̂_S = K₀^μ̂(Var_S)[L⁻¹].
  - For f : X → 𝔸¹ on a smooth X of dimension d, X_{n,1} is the space of n-jets γ with ord_t f(γ) = n and ac(f(γ)) = 1, with its μ_n-action. Z_f(T) := Σ_{n≥1} [X_{n,1}] L^{−nd} Tⁿ.
  - The motivic Milnor fibre is S_f := −lim_{T→∞} Z_f(T). The rationality of Z_f(T) that makes this meaningful is Denef–Loeser's theorem, cited. S_{f,x} is the fibre at x.
  - The motivic vanishing cycle is S^φ_f := (−1)^{d−1}(S_f − [X₀]).
  - KS08's MF(E) := MF₀(W^min_E) is the fibre at 0.
- **Locator.** DL01 p. 6 (the monodromic Grothendieck group), Definition 3.2.1 (p. 9), Theorem 3.3.1, Definition 3.5.3 (p. 12), Notation 3.5.4; KS08 §4.
- **Relation to existing sections.** This extends MotivesAndAlgebraicCycles §4.20 equivariantly. Jet schemes are JetSchemesAndArcSpaces §4.1.
- **Checks.**
  - For f a nondegenerate quadratic form in one variable, S_{f,0} = [μ₂] with its translation action.
  - For f smooth at x, S_{f,x} = 1.
  - The Euler characteristic of S_{f,x} is that of the topological Milnor fibre at x (DL01 §3.5, cited, from Theorem 3.5.2).
- *Needs:* 0.3, 6.1; JetSchemesAndArcSpaces §4.1; MotivesAndAlgebraicCycles §4.20.

**10.3 Orientation data** *(filed)*.

- **Setting.** C is an ind-constructible 3CY category (10.1), and D_E = sdet Ext^•(E, E).
- **Definition.** Orientation data is an ind-constructible super line bundle √D on the space of objects, with an isomorphism (√D)^{⊗2} ≅ D. It must be compatible with extensions: for an extension E of E₂ by E₁, the canonical isomorphism expressing D_E through D_{E₁}, D_{E₂} and the square of sdet Ext^•(E₁, E₂) lifts to the square roots.
- **Locator.** KS08 §5.2, Definition 15; HAI24 §5.1.
- **Checks.**
  - Two orientation data differ by an ind-constructible super line L with L^{⊗2} trivialised, multiplicative under extensions.
  - Ext^•(E[1], E[1]) = Ext^•(E, E), so D is shift-invariant.
- *Needs:* 10.1; AlgebraicVectorBundles Layers 0B–0C (determinant lines).

**10.4 Motivic quantum torus and the motivic DT invariant** *(filed)*.

- **Setting.**
  - C is an ind-constructible 3CY category with orientation data.
  - (Γ, ⟨·,·⟩, Q) is a lattice with a skew form and a quadratic form, and cl : K₀(C) → Γ is compatible with the forms.
  - σ is a constructible stability structure compatible with Q.
- **Definitions.**
  - The motivic weight is w(E) = L^{½Σ_{i≤1}(−1)^i dim Ext^i(E,E)} (1 − MF(E)) (1 − MF₀(Q_E)) L^{−½ rk Q_E}. Here W_E^min is the minimal potential and Q_E is the quadratic form representing the orientation-data class h(E). Q_E is not part of W_E.
  - The coefficient ring is D^μ = M^μ(Spec k)[L^{−1/2}, [GL(n)]^{−1}].
  - The quantum torus is R_{Γ,D^μ} = ⊕ D^μ ê_γ with ê_{γ₁}ê_{γ₂} = L^{½⟨γ₁,γ₂⟩}ê_{γ₁+γ₂}. R_V is its completion over the cone of a strict sector V.
  - A^mot_V := Σ_γ (∫_{C_{V,γ}} w) ê_γ.
  - The motivic DT invariant is the family (A^mot_V) over strict sectors. For a ray ℓ, the coefficient of ê_γ integrates w over semistable objects of class γ with Z(γ) ∈ ℓ, which is the filed A_mot(γ).
- **Locator.** KS08 §6.2: the ring D^μ (pp. 92–93), Definition 17 (p. 93), the quantum torus (p. 94), A^mot_V (p. 95), Definition 18 (p. 101); HAI24 §5.1.
- **Relation to existing sections.** R_{Γ,C} is ScatteringDiagrams §4.3's *QuantumMonoidAlgebra* C q β with q = L^{1/2} and β = ⟨·,·⟩. Its completion is ScatteringDiagrams §0.3. Stability structures are BridgelandStability Layers 2–3.
- **Checks.**
  - ê_γ ê_{−γ} = 1, and ê_{γ₁} and ê_{γ₂} commute when ⟨γ₁, γ₂⟩ = 0.
  - w(E[1]) = w(E) when the orientation data is shift-invariant. Every factor of w depends only on Ext^•(E, E) with its A∞-structure and on h(E).
  - The image of w does not depend on the choice of Q_E representing h(E) (KS08, after Definition 17).
- *Needs:* 6.2, 10.1, 10.2, 10.3; ScatteringDiagrams §§0.3, 4.3; BridgelandStability Layers 2–3.

### Layer 11: curve-counting objects

**11.1 Stable pairs and relative stable pairs** *(filed)*.

- **Setting.** Y is a quasi-projective scheme over ℂ, for example a smooth threefold, S × C, or an expanded degeneration.
- **Definitions.**
  - A stable pair (F, s) is a coherent sheaf F pure of dimension one with a section s : O_Y → F whose cokernel has zero-dimensional support. Equivalently it is the two-term complex I• = [O_Y → F] in degrees 0 and 1. Its data are β = [supp F] and χ(F).
  - Families are flat families over a base.
  - For a simple degeneration or a relative pair (Y, D), the expansions X[n]₀ and Y[n]₀ glue ℙ(N ⊕ O)-bubbles along the divisor.
  - A sheaf is admissible when it is normal to the singular divisors D_i, meaning Tor₁(F, O_{D_i}) = 0. A coherent system O → F is admissible (relative) when F and its cokernel are, and stable when it is admissible with finite automorphisms.
  - Determinant conditions such as trivial determinant are imposed as stated in the using paper.
- **Locator.** PT09 §1, Lemma 1.3 (p. 7) and Lemma 1.6; LW15 Definitions 2.1–2.5, 3.1, 3.9, 3.11, 4.8 (p. 23) and 4.11 (pp. 23–24); NES25 §6.3 (p. 42).
- **Checks.**
  - For a smooth curve C ⊂ Y and an effective divisor D on C, (O_C(D), s_D) is a stable pair with cokernel O_D. For D = 0, I• ≅ I_C.
  - (O_C ⊕ O_p, s) is not a stable pair, since the sheaf is not pure. (O_C, 0) is not one either, since its cokernel has dimension one.
  - χ(O_C(D)) = deg D + 1 − g, so for smooth C the pairs with χ = n are Sym^{n+g−1}C.
  - On a smooth Y every coherent system is admissible.
- *Needs:* 5.1; SchemeAndStackFoundations (coherent sheaves, Tor, effective Cartier divisors); EnhancedDerivedSheaves (derived categories).

**11.2 Support morphism of one-dimensional sheaves** *(filed)*.

- **Setting.** S is a smooth projective surface, β a curve class and χ ∈ ℤ. M_{β,χ} is a moduli space of semistable pure one-dimensional sheaves F with [supp F] = β and χ(F) = χ.
- **Definitions.**
  - The Fitting support of F is the closed subscheme cut out by the zeroth Fitting ideal. On a smooth surface it is an effective Cartier divisor of class β, since F has a two-term locally free resolution of equal ranks.
  - Fitting ideals commute with base change, so families give families of divisors. This defines the support (Hilbert–Chow) morphism M_{β,χ} → Chow or |β|. For S = ℙ² and β = rH the target is ℙH⁰(ℙ², O(r)).
  - Properness is cited.
- **Locator.** MSY25 §0.3.3 (p. 6) and §5.3.1 (p. 48).
- **Checks.**
  - For F = O_C with C a reduced curve of class β, the Fitting support is C.
  - O_C^{⊕2} has zeroth Fitting ideal (f²) locally, so its Fitting support is 2C, as is that of O_{2C}.
  - On ℙ², M_{1,χ} ≅ |O(1)|, the sheaves O_L(χ − 1) on lines L. The support morphism is the identity onto the dual plane.
- *Needs:* 5.1, 5.5; Tau Ceti `AlgebraicGeometry.Scheme.Modules.fittingIdeal` and `TauCeti.fittingIdeal`; SchemeAndStackFoundations (effective Cartier divisors, linear systems).

**11.3 Descendent insertions** *(filed)*.

- **Setting.**
  - X is a smooth projective threefold and M a moduli space or stack.
  - π_M : 𝒳 → M is flat and π_X : 𝒳 → X is a morphism. I is a perfect complex on 𝒳.
  - Z ⊆ 𝒳 is a closed subset, proper over M, with I|_{𝒳∖Z} trivialised as O.
  - Instances: 𝒳 = M × X with Z = 𝒳 for ideal sheaves and stable pairs; the universal expanded target with Z the universal subscheme for logarithmic DT theory.
- **Definitions.**
  - ch^Z_k(I) ∈ H^{2k}_Z(𝒳; ℚ), for k ≥ 1, is the Chern character with supports given by the trivialisation.
  - For γ ∈ H^*(X; ℚ) and k ≥ 0, τ_k(γ) : H_*(M) → H_*(M) is c ↦ (−1)^{k+1} (π_M|_Z)_*(ch^Z_{k+2}(I) · π_X^*γ ∩ π_M^*c).
  - Descendent invariants are the separate integrals deg(Π τ_{k_i}(γ_i) ∩ [M]^vir).
  - For stable pairs, papers that use ch_{k+2}(𝔽) of the universal sheaf differ by the sign (−1)^k from the convention above. The section records it.
- **Locator.** MR24 §5.4 (pp. 54–55); BLM24 §§1.3 and 2.2.
- **Checks.**
  - For 𝒳 = M × X, τ₀(1) = 0: integration over X sends H⁴ to H^{−2}(M) = 0.
  - For a divisor class D and curves of class β, ch₂(I) = −β fibrewise, so τ₀(D) acts as multiplication by D·β.
  - τ_k(γ) is linear in γ.
  - Changing Z to a larger closed set proper over M does not change τ_k.
- *Needs:* 4.5, 11.1; SchemeAndStackFoundations §5.8 (Chern character); TopologicalKTheory T3 (relative K-theory and compact supports); VirtualFundamentalClass (virtual classes, for the invariants only).

## Suppliers

All the following are on main unless marked.

- **SchemeAndStackFoundations.**
  - §1.17 quotients; §§1.18–1.21 stacks and quotient stacks; §1.22 QCoh on stacks; §1.22a cohomologically affine morphisms; §1.23 coarse moduli spaces and tame stacks.
  - §2.6 cohomology; §2.11 μ_n-torsors; §2.18 derived categories.
  - §4.14 Hilbert and Quot schemes.
  - §§5.1–5.5 Chow groups, Chern classes, normal cones, Segre classes and refined Gysin maps; §5.7 K₀; §5.8 Chern character and GRR.
- **VirtualFundamentalClass.** §1.5 normal cones; §5.3 intrinsic normal cone (Deligne–Mumford stacks); virtual classes and virtual pullback.
- **MixedHodgeModulesAndIrregularHodgeTheory.** §1.2 constructible Betti complexes and Verdier duality; §1.3 perverse sheaves and IC; §1.4 nearby and vanishing cycles with monodromy; §5.3 Hodge vanishing cycles.
- **LefschetzPencilsAndVanishingCycles.** §0.5 étale RΨ/RΦ and §0.8a Betti comparison, for cited remarks.
- **EtaleDualityAndPerverseSheaves.** §2.3 torsion t-structures; §2.10 IC; §3.5 comparison with X^an, for cited ℓ-adic remarks.
- **ComplexComparisonPartII §C-1.1.** Complex analytic spaces (Tau Ceti `TauCeti.ComplexAnalyticSpace`).
- **ComplexManifolds §§7.1–7.5.** Holomorphic bundles, normal bundles of hypersurfaces, holomorphic cotangent and canonical bundles.
- **AlgebraicTopology.** Layers 2 and 6 (singular homology, cohomology, cap products and duality); Layer 7 (Euler characteristics); §8.8 (classifying spaces).
- **CharacteristicClasses.** C3.2 Chern classes; C5.2 Borel's theorem.
- **DerivedModuleAlgebra Layer 4.** Perfect complexes.
- **SchemeKTheoryOperations §1.3.** Perfect objects on schemes.
- **EtaleHomotopyTypes §§5.2–5.3a.** Betti realisation and Betti descent.
- **AlgebraicModuliForArithmeticGeometry.** §5.1 rigidification; §7.3 Picard stacks.
- **BridgelandStability.** Layers 2–3 stability conditions and slicings; §§7.1–7.2 tilts.
- **DGAInfinity.** Layer 1 dg categories and modules; §5.5 perfect modules; §§9.1–9.3 smooth and proper, Calabi–Yau structures, Ginzburg algebras.
- **ZigzagPreprojective §6.1.** Γ₃(Q, W) (Tau Ceti `TauCeti.ginzburgThreeDifferential`, `TauCeti.PathAlgebra.cyclicDerivative`), for quiver-with-potential examples.
- **RepresentationTheory/QuiverRepresentations.** Path algebras and representations.
- **GrothendieckEulerForms.** Euler pairings.
- **MotivesAndAlgebraicCycles §4.20.** K₀Var.
- **JetSchemesAndArcSpaces §4.1.** Jet schemes.
- **ScatteringDiagrams §§0.3, 4.3.** Completions and the quantum monoid algebra (Tau Ceti `TauCeti.twistedMonoidAlgebra`).
- **AffineLieAlgebras §A6.1.** Formal vertex algebras.
- **VertexOperatorAlgebrasAndTensorCategories §0.3c.** Lattice vertex algebras.
- **TopologicalKTheory T2–T3.** K-rings; relative and compactly supported K-theory.
- **AlgebraicVectorBundles Layers 0B–0C.** Determinant lines.
- **ComplexKahlerGeometry K4.** Canonical bundles.
- **K3Surfaces.** K3 surfaces.
- **InfinityCategoryTheory/StableInfinityCategories §6.3.** Verdier quotients.
- **StablePeriodicCurved Layer 7.** Matrix factorisations, for the local agreement of 7.2.
- **EnhancedDerivedSheaves.** E5:animation and derived categories.
- **Open pull request: QuasicoherentSheavesOnPrestacks (#2450).** Prestacks, QCoh, Perf, geometric stacks. Merge-order entry 219.
- **Open pull request: MinimalModelProgramDictionary (#6482).** §7.3 slope and Gieseker stability (the narrower form). Merge-order entry 381. Its README lists this roadmap as a planned consumer of its 6.2 (resolved conifold), 2.4 (flops) and 6.4 (contraction algebras). The design decides whether any Check uses them.
- **Libraries.**
  - Mathlib: `KaehlerDifferential`, `FreeLieAlgebra`, matrices, singular homology, complex manifolds.
  - Tau Ceti: `TauCeti.ComplexAnalyticSpace`, `AlgebraicGeometry.Scheme.Modules.fittingIdeal`, `TauCeti.fittingIdeal`, `TauCeti.twistedMonoidAlgebra`, stacks in `AlgebraicGeometry/Stack/`.
  - Pinned Mathlib has no Fitting ideals, so the filed "Mathlib Fitting ideals" is Tau Ceti.
- **Single direction of supply.** None of these suppliers depends on this roadmap. CountingBundlesAndHallAlgebrasOfCurves §11.5 and HallAlgebraOfFiniteAbelianPGroups (#3344) are related owners, not suppliers.

## Consumers

- **A later Donaldson–Thomas research roadmap.** It would cite these sections for its definitions, as the filed text says. This includes the gluing theorems, the integration map, wall-crossing, integrality, DT/PT, GW/DT, Virasoro constraints, PBW and purity.
- **BridgelandStability's "Beyond" list.** Geometric stability conditions and Joyce invariants and Hall algebras would cite Layers 5–6.
- **ScatteringDiagrams and ClusterAlgebras.** They could use 10.4 for motivic wall-crossing examples.
- **VirtualFundamentalClassPartII.** Behrend-weighted Euler characteristics (1.1) for symmetric obstruction theories.

## Sources

All texts are recorded in `packages/DonaldsonThomasTheoryDictionary/sources.toml`.

**Certified.**

| Keys | Licence | Notes |
|---|---|---|
| BEH09, JOY15, BBDJS15, BUS19, KS08, KS11, DM20, DAV24, DHSM, DHSMB, PTK3, JOY06, JOY07A, JOY07B, JOY07C, JS12, BRI12, TV07, JOY21, GRO19, BLM24, LIE06, AHLH23, PT09, LW15, MR24, BMT14, FT24, MSY25, REI05, PT24C3, GS26, DL01, PAD23, BM14, HAI24, BBBJ15, NES25 | arXiv (open-repository) | Numbering and pages are those of the recorded arXiv version. |
| ALP13 | Numdam (open-repository) | Published version. Printed page = PDF page + 2347. |

**Uncertified.** None. MacPherson's Euler obstruction is used through BEH09 §1.2. Gieseker stability and purity are used through JS12 Example 3.8 and PT09 §1, so Huybrechts–Lehn is not needed. No reference request is filed.

## Risks

- **Derived and stacky foundations are thin.** 4.1 and 4.4 need derived prestacks of pseudo-perfect modules. Only QuasicoherentSheavesOnPrestacks (#2450, open) supplies prestacks and Perf. Local geometricity, openness of heart substacks and the derived enhancement of 5.5 can only be cited. The design must keep these sections as definitions on prestacks plus cited theorems.
- **Sheaf theory on analytic spaces and stacks.** MixedHodgeModules §§1.2–1.4 is stated for complex algebraic varieties. 2.5 and the analytic variant of 3.3 need perverse sheaves and vanishing cycles on complex analytic spaces. 3.4 and 8.2 need them on Artin stacks and on good moduli spaces. EtaleDualityAndPerverseSheaves §3.5 covers only the analytification of algebraic objects. The design must either restrict 2.5 and 3.3 to algebraic germs or state a supporting section for constructible sheaves on complex analytic spaces.
- **Holomorphic symplectic geometry.** No roadmap states a holomorphic symplectic form or a complex Lagrangian submanifold. ComplexManifolds §7.5 supplies the holomorphic cotangent bundle, so a holomorphic 2-form is a section of its second exterior power. Closedness, nondegeneracy and Lagrangians are stated in 2.5. SymplecticGeometry/CotangentLagrangian is real, and the filed "Lagrangian neighbourhood theorem" is not its holomorphic form. The holomorphic Darboux–Weinstein charts are cited from BUS19. The design should check K3Surfaces and ComplexKahlerGeometry before adding the carriers.
- **Bussi's characterisation.** BUS19 Theorem 3.1 says "extends naturally". The chart property of 2.5 is read from its proof in §3.2. The design must confirm it there, or state the structure through BUS19's explicit construction.
- **Monodromic mixed Hodge modules.** DM20's φ^mon and DHSMB's mixed Hodge module statements need monodromic MHM. These are stated with constructible-sheaf coefficients and the Hodge refinements are remarks.
- **Motivic layer.** 10.2 depends on Denef–Loeser rationality (cited). KS08 is an unpublished preprint (v1 numbering) whose integral identity is conjectural there. 10.4 states only the definitions.
- **Sign and convention traps recorded in the sections.**
  - JOY21's E• versus BLM24's Ext and Θ.
  - The (−1)^{χ(α,β)} sign system in 9.2.
  - ch_{k+2}(I•) versus ch_{k+2}(𝔽) in 11.3.
  - Joyce's reversed degree order in Gieseker stability.
  - BMT14's ν_{ω,B} versus FT24's ν_{b,w}.
  - The constant det(q_{UV}) in J_Φ.
- **Catches in the filed text, all corrected above.**
  - Q_E is the orientation-data quadratic form and not part of W_E (KS08 Definition 17).
  - The descendent support is a closed subset of the universal target that is proper over M (MR24 §5.4).
  - The CoHA degree shift is removed by the Euler-form twist only for symmetric χ.
  - Joyce's vertex algebra Check 3 needs B = vect_ℂ.
  - The DT perverse sheaf predicate includes Σ_{X,s}.
  - BMT14 Definition 3.2.3 prints μ_{ω,B}(E/F) for ν_{ω,B}(E/F).
  - AlgebraicModuliForArithmeticGeometry §7.3 is Picard stacks, not semistable sheaves, and its §1.5 has no Gieseker stability.
  - SchemeAndStackFoundations §1.23 has no good moduli spaces, and §1.17 is quotients, not Hilbert schemes (§4.14).
  - LefschetzPencilsAndVanishingCycles §0.5 is étale.
  - VirtualFundamentalClass §5.3 is Deligne–Mumford only.
  - ComplexManifolds owns complex manifolds and canonical bundles, not complex analytic spaces.
  - "Mathlib Fitting ideals" are Tau Ceti's.
- **Scope size.** There are 19 filed definitions, 4 filed-scope sections and 17 supporting sections. If the design cannot fit one roadmap, Layers 9–11 split cleanly into a Part II. They depend on Layers 0–8 but are not used by them.
- **Little can be stated in Lean.** Stacks, perverse sheaves on analytic spaces, Borel–Moore homology of stacks and K₀Var are absent at the pins. Suggested.lean may state:
  - S_X at the affine level as ker(A/I² → Ω_A/IΩ_A) with Mathlib `KaehlerDifferential`, and the Check that x³ gives a nonzero section on K[x]/(x²);
  - the cyclic locus of 4.3 on k^d × Matrix^m, triviality of stabilisers, and the dimension count;
  - the tilt slopes of 5.2 as functions of (ch₀H³, ch₁H², ch₂H) with values in `WithTop ℝ`, the O(nH) value and the BMT/FT reparametrisation identity;
  - the quantum torus of 10.4 as `TauCeti.twistedMonoidAlgebra` with the ê-relations;
  - the Fitting-support Check of 11.2 through `TauCeti.fittingIdeal`;
  - the Lie algebra L̃(X) of 6.4 on a lattice with an antisymmetric form.
- **Open-pull-request suppliers.** #2450 (QuasicoherentSheavesOnPrestacks) and #6482 (MinimalModelProgramDictionary) must merge first.
