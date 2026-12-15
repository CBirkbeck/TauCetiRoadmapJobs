Verdict: design
Name: WrappedFukayaCategoriesDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It states the definitions that research papers on Liouville sectors, stops, partially wrapped Fukaya categories and microlocal sheaves need to state their main theorems. Each definition comes with basic facts and Checks that show it is the intended notion. The roadmap states no research theorem. These are cited remarks, never targets:
- stop removal, sectorial descent, the Künneth formula (full faithfulness), generation by cocores and linking disks;
- invariance of `W(X, 𝔣)` under deformation, independence of the linking disk from its choices, invertibility of continuation maps in the wrapped category;
- the comparison of wrapped Fukaya categories with microlocal sheaves, sheaf quantization, the microlocal Riemann–Hilbert correspondence;
- that the microstalk conditions of §10.5 give a t-structure.

A later research roadmap cites these sections for its definitions.

**Boundaries with other roadmaps.**
- Compact branes and their Fukaya categories stay in FukayaTheory.
- Conic sheaves, the Fourier–Sato transform and Sato's microlocalization stay in Hyperfunctions Layer 3a.
- Enhanced derived categories of sheaves stay in EnhancedDerivedSheaves.
- Smooth handles, cores and cocores of smooth handles stay in GeometricTopology Layer 1.
- Generation of an A∞-category is owned by the board target TriangulatedGenerationAndDecompositionsDictionary (#34611). This roadmap uses no generation notion.

**Two strands.** Layers 1–8 are the Floer strand, organised from the geometry outwards:
1. Liouville geometry at infinity;
2. Weinstein structures;
3. Liouville sectors;
4. stops;
5. gradings and orientations;
6. the partially wrapped Fukaya category;
7. products of categories;
8. Lefschetz fibrations.

Layers 9–10 are the sheaf strand: microsupport and microstalks, then sheaves of categories of microsheaves. The two strands share only §1.5 and §5.3. The numbering below is a proposal for the design.

How the layers depend on each other:
- Layer 2 needs Layer 1.
- Layer 3 needs Layer 1 and §2.3.
- Layer 4 needs Layers 1 and 3.
- Layer 5 needs only the symplectic manifold.
- Layer 6 needs Layers 1, 3, 4 and 5.
- Layer 7 needs Layer 6 and §§3.5, 4.3.
- Layer 8 needs Layers 2, 4 and 6.
- Layer 9 needs only cotangent bundles.
- Layer 10 needs Layer 9, §5.3 and §1.5.

**Sign conventions, fixed once.** The roadmap uses `ω = dλ` and `ι_Z ω = λ`, as Tau Ceti, DGFloer and GPS do. For the Hamiltonian vector field it uses Tau Ceti's and DGFloer's `ι_{X_H} ω = dH`. Two sources differ:
- GPS use `ω(X_H, ·) = −dH` (GPS20 (2.1)), and so does FukayaTheory's Conventions. So GPS's "`X_I` points outward" is `X_{−I}` outward here.
- SymplecticGeometry/ContactGeometry uses `ω = −dλ`. Its §6.4 is the adapter.

§3.1 states the sector condition through the oriented characteristic foliation, which uses `ω` only, so it does not depend on the Hamiltonian convention. §9.3 fixes the sign of the inertia index with `ω = dλ` on `T*M`.

**Changes to the filed scope.**

1. **Missing notions get their own sections.** The filed rule says "No gaps". The filed Needs lines name notions that no roadmap on main, in an open pull request or on the board states, and that neither library has. Each gets a section here, before its first use:
   - ideal contact boundary and cylindrical objects (§1.1);
   - skeleton (§1.2);
   - positive isotopies at infinity (§1.4);
   - singular isotropic, mostly Legendrian and mostly Lagrangian subsets (§1.5);
   - Weinstein manifolds and handles (§§2.1–2.2);
   - Liouville hypersurfaces, pairs and open books (§2.3);
   - sectorial hypersurfaces and sectors with corners (§3.2);
   - products of sectors (§3.5);
   - gradings, grading/orientation data and stable polarizations (§§5.1–5.3).

     The filed text calls three of these "planned units" of FukayaTheory: Grading of a Lagrangian submanifold, Relative Pin structure and Stable polarization. They are planned nowhere. FukayaTheory FK1.1 is narrower: compact oriented branes with relative spin structures.
   - cylindrical exact branes (§6.1) and Floer data (§6.2);
   - A∞-functors with two entries (§7.1). DGAInfinity has A∞-functors with one entry only;
   - the inertia index of three Lagrangians (§9.3);
   - sheafification of presheaves of ∞-categories on a space (§10.1);
   - Maslov data and complex contact manifolds (§§10.3–10.4).
2. **Liouville sector, Check 2 is false as filed.** "`N = [0, ∞)` gives the half-plane" fails. `T*N` with its tautological form is not a Liouville manifold(-with-boundary) when `N` is not compact (GPS20 Example 2.3). The sector example needs a compact `N` with boundary (GPS20 Example 2.7). The half-plane `ℂ_{Re≥0}` is a sector with its radial Liouville field, not as `T*[0, ∞)` (GPS20 Example 2.27).
3. **Liouville sector, Check 3 is wrong as filed.** The function `I` pulled back from the first factor is not linear at infinity on `X × Y`. Infinity of the product contains (compact part of `X`) × (end of `Y`), where `Z_X I_X = I_X` need not hold. A product of sectors is also only a sector after making `Z` tangent to the boundary and smoothing corners (GPS20 Lemma 2.21, its proof, Remark 2.12 and Proposition 2.28). §3.5 states the product correctly.
4. **Convex completion, Check 2 is false as filed.** "`T*[0, ∞) = ℂ_{Re≥0}` completes to `T*ℝ = ℂ`" fails twice:
   - `T*[0, ∞)` is not a sector (item 2);
   - the convex completion glues `F × ℂ_{Re≤0}` using the radial form on `ℂ` (`α = ½`, GPS20 (2.16)–(2.17)).

   The `α = 1` construction attaches a cotangent end. It is not convex: it gives an open sector (GPS20 Remark 2.30, where `T*Bⁿ` becomes `T*ℝⁿ`). §3.4 replaces the Check by the half-plane completing to `ℂ`, and states the `α = 1` contrast as a non-example.
5. **Stopped Liouville manifold, Check 3 needs `M` closed.** For `M` non-compact, `T*M` is not a Liouville manifold (item 2).
6. **The product stop is for stopped Liouville manifolds.** GPS24a (1.5) defines it for manifolds. The filed half-plane formula "`(X, Λ) × (ℂ_{Re≥0}, ∞)` has the stop `(𝔠_X × ∞) ∪ (Λ × ℝ_{>0})`" is not in the sources read, and this triage could not derive it. It is dropped. The design may restore it as a Check if it derives it from (1.5) after convex completion.
7. **The Kashiwara–Schapira stack is ∞-categorical.** The open source for the classical definition, Gui23 Definition 10.1.1, stackifies bounded derived categories as a stack of 1-categories, and its Remark 10.1.3 notes that the triangulated structure is lost. The papers use NS20 §6: sheafify a presheaf of stable ∞-categories in `Cat∞`. NS20 Remark 6.1 explains why it sheafifies in `Cat∞` and not in `Pr^L`. §10.2 uses the ∞-categorical definition. Sheafification of presheaves of ∞-categories on a space has no owner on main, so §10.1 states it.
8. **Perverse microsheaves are defined by microstalks.** CKNS Definitions 6.12 and 6.16 put the degree conditions on the microstalks of the canonical microsheaves. That the two conditions form a t-structure is CKNS Theorem 6.13, a theorem. So the definition needs:
   - no analytic perverse t-structure, which no roadmap owns: EtaleDualityAndPerverseSheaves §3.5 covers only the algebraic case;
   - the complex microstalk of CKNS Corollary 1.3, with its own normalization.

   The filed description, local representation by perverse sheaves, is the comparison theorem (CKNS Theorem 6.11 with Proposition 6.9), not the definition.
9. **Lefschetz fibrations: both models.** GPS24a footnote 5 takes the handle model as its definition: critical Weinstein handles attached to `F × ℂ_{Re≥0}`, as in GiP17 Definitions 1.9 and 6.3. Seidel takes exact Morse fibrations (Sei01 §(2b)). §8.1 states both. Their comparison is a cited theorem (GiP17 §6.2).
10. **Theorems removed from definitions.** These filed clauses are cited remarks:
    - "the thimbles generate" the Fukaya–Seidel category;
    - "independent of the choices up to isomorphism (a theorem)" for linking disks;
    - "that these become invertible in the wrapped category is a theorem" for continuation maps.
11. **Microstalk normalization.** The filed "shifted by the index of the Lagrangian triple … so as not to depend on φ" fixes the shift only up to a constant depending on the point. §9.4 fixes it: the microstalk at a zero-section point is the stalk. A Check computes it.
12. **No "tensor product of A∞-categories".** GPS24a footnote 1 attaches no meaning to `W(X) ⊗ W(Y)` on its own: it denotes an A∞-functor with two entries in the sense of Lyu15. The filed Künneth Need "DGAInfinity (tensor products of A∞-categories)" is replaced by §7.1. DGAInfinity §2.1 builds the tensor product of two `A∞`-algebras only for a chosen diagonal of the associahedra, and no tensor product of `A∞`-categories. The Künneth functor does not need either.

## Final targets

Every section has a statement in this roadmap's own words, a *Needs* line, locators and Checks. Locators are to the arXiv versions read (see Sources).

### Layer 1: Liouville geometry at infinity

**§1.1 Liouville manifolds, the ideal contact boundary and cylindrical objects.**
- Definition: a Liouville manifold is an exact symplectic manifold `(X, λ)` that is the completion of a Liouville domain `X₀ ⊆ X`. Precisely, `Z` is complete and its positive flow of `∂X₀` fills `X ∖ X₀`. This is the finite-type notion of the papers. It is Tau Ceti's `TauCeti.IsLiouvilleCompletion` for some `X₀`, and is not restated.
- Definition: the ideal contact boundary `∂∞X` is the space of positive Liouville rays of `X ∖ (core)`, with the contact structure induced by `λ`. Each contact-type hypersurface transverse to `Z` near infinity is a model, and the Liouville flow identifies the models.
- Definition: a subset or function is cylindrical (at infinity) when it is invariant under the Liouville flow outside a compact set.
- Facts: there is a canonical embedding of the full symplectization of `∂∞X` into `X`. Contact forms on `∂∞X` correspond to Liouville domains whose completion is `X`.
- Locator: GPS20 §2.2 (the two equivalent conditions and the paragraph after them); GPS24a §1.1; HS26 §2.3.
- Checks:
  - `ℝ²ⁿ` with `Z = ½ Σ (xᵢ ∂_{xᵢ} + yᵢ ∂_{yᵢ})` is a Liouville manifold. `X₀` is the unit ball and `∂∞X` is the standard contact `S²ⁿ⁻¹` (GPS20 Example 2.2).
  - For a closed manifold `Q`, `T*Q` with the tautological form is a Liouville manifold, with `∂∞X = S*Q` (GPS20 Example 2.3). For `Q = ℝ` it is not one: the zero section is not compact, so no compact `X₀` works.
  - The symplectization of a contact manifold is not of finite type. Its core is empty but it has two ends.
- *Needs:* Tau Ceti `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`, `TauCeti.IsLiouvilleVectorField`, `TauCeti.IsContactType`, `TauCeti.liouvilleRadialCoordinate`; DGFloer §6.2 (completion of an abstract Liouville domain); SymplecticGeometry/ContactGeometry §§4.1, 4.3 (symplectization, Liouville collars), §6.4 (sign adapter).

**§1.2 The skeleton.**
- Definition: the skeleton, or core, `𝔠_X` of a Liouville manifold is the set of points that do not escape to infinity under the positive Liouville flow. Equivalently it is `⋂_{t>0} φ_{−t}(X₀)` for any Liouville domain `X₀` whose completion is `X`.
- Facts: `𝔠_X` is compact and does not depend on `X₀`. `X ∖ 𝔠_X` is the symplectization of `∂∞X`.
- Locator: GPS20 Remark 2.1; HS26 §2.3; Eli18 §1.
- Checks:
  - The core of `ℝ²ⁿ` with radial `Z` is the origin (GPS20 Example 2.2).
  - The core of `T*Q`, `Q` closed, is the zero section: the fibrewise flow `p ↦ eᵗ p` escapes unless `p = 0`.
  - The core of a product of Liouville manifolds is the product of the cores. The core of the stabilization `W × ℂ` is `𝔠_W × {0}` (HS26 §3.8).
- *Needs:* §1.1.

**§1.3 Functions linear at infinity.** (filed: Hamiltonian linear at infinity)
- Definition: let `X` be a Liouville manifold or sector, or a cylindrical closed subset of one, and `α > 0`. A function `I` is `α`-linear at infinity when `Z I = α I` outside a compact set. Equivalently, `I ∘ φ^Z_t = e^{αt} I` there. "Linear" means `α = 1`.
- In coordinates `(r, y) ∈ ℝ_{>0} × ∂∞X` on the end, with `Z = r ∂_r`, a `1`-linear function is `r h(y)` for a function `h` on `∂∞X`. So the slope may vary along `∂∞X`.
- Facts:
  - The Hamiltonian vector field of a `1`-linear function commutes with `Z`.
  - `1`-linear functions near infinity correspond bijectively to contact vector fields on `∂∞X`.
- **Widening.** Tau Ceti's `TauCeti.IsLinearAtInfinity` (`F = a r + b` outside a compact set, constant slope) is consumed by DGFloer §6.2 and FukayaTheory. It is the special case `h` constant, up to the constant `b`. This section states the general notion and says so.
- Locator: GPS20 §2.3 (the bijection with contact vector fields); GPS20 Definition 2.4 (the `α`-version).
- Checks:
  - On `ℂⁿ` with `Z = ½ Σ (x ∂_x + y ∂_y)`, `I = |z|²` satisfies `Z I = I`: constant slope.
  - `Z I = I` outside a compact set iff `I ∘ φ^Z_t = eᵗ I` there, by solving the linear ODE along flow lines.
  - A nonzero constant `c` is linear at infinity with slope `0` in Tau Ceti's affine sense. It is not linear in the homogeneous sense, since `Z c = 0 ≠ c`.
  - If `Z I = I`, then `[Z, X_I] = 0`. This follows from `L_Z ω = ω` and does not depend on the sign convention for `X_I`.
- *Needs:* §1.1; DGFloer §6.0 (Hamiltonian vector fields), §6.2; Tau Ceti `TauCeti.IsLinearAtInfinity`, `TauCeti.liouvilleRadialCoordinate`; SymplecticGeometry/ContactGeometry §4.1 (contact vector fields and the symplectization).

**§1.4 Positive isotopies at infinity.**
- Definition: a Legendrian isotopy `Λ_t` in a co-oriented contact manifold is positive (non-negative, negative) when `α(∂_t Λ_t) > 0` (`≥ 0`, `< 0`) for one, equivalently every, positive contact form `α`.
- Definition: an isotopy `L_t` of cylindrical Lagrangians in a Liouville manifold or sector is positive at infinity when its boundary at infinity `∂∞L_t` is positive.
- Definition: given a closed subset `𝔣`, a positive isotopy avoiding `𝔣` keeps `∂∞L_t` disjoint from `𝔣` for all `t`.
- Locator: GPS20 Definition 3.22; GPS24a §2.1 (positive Legendrian isotopies).
- Checks:
  - The positive Reeb flow of `α` is a positive isotopy of any Legendrian.
  - The sign does not depend on `α`: two positive contact forms differ by a positive function.
  - In `ℂ` with the radial form `½ r² dθ`, the contact form on `∂∞ℂ = S¹` is a positive multiple of `dθ`. Rotating the line `iℝ` anticlockwise moves both points of `∂∞L` anticlockwise: a positive isotopy. Rotating it clockwise gives a negative one.
- *Needs:* §1.1; SymplecticGeometry/ContactGeometry §5.3 (Legendrians), Layer 2 (Reeb fields); Tau Ceti `TauCeti.IsLegendrianEmbedding`.

**§1.5 Singular isotropic, mostly Legendrian and mostly Lagrangian subsets.** (filed: Mostly Lagrangian subset)
- Definition: in a contact manifold `Y` of dimension `2n − 1`, a closed subset `𝔣` is mostly Legendrian when it is the union of:
  - a part `𝔣^{crit}`, a smooth Legendrian submanifold that need not be closed;
  - a closed part `𝔣^{subcrit}`, contained in the image of a smooth map from a second-countable manifold of dimension `< n − 1`.
- Definition: in a symplectic manifold of dimension `2n`, a closed subset is mostly Lagrangian when it is a smooth Lagrangian locus together with a closed part contained in the image of a smooth map from a second-countable manifold of dimension `< n`.
- Definition: a singular isotropic subset is one stratified by isotropic submanifolds. Every such subset is mostly Lagrangian (resp. mostly Legendrian).
- Locator: GPS24a Definition 1.7 and the sentence after it.
- Checks:
  - A closed Lagrangian (Legendrian) submanifold is mostly Lagrangian (Legendrian), with empty lower-dimensional part.
  - The union of the zero section and one cotangent fibre of `T*Q` is mostly Lagrangian: off the intersection point it is a smooth Lagrangian.
  - In `ℂ`, the union of the two axes is mostly Lagrangian. A closed disc is not, since its interior is 2-dimensional.
  - For `n = 1`, a finite set of points in a contact 1-manifold is mostly Legendrian, and an arc is not.
- *Needs:* SymplecticGeometry/CotangentLagrangian §2.3 (Lagrangian submanifolds); Tau Ceti `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianEmbedding`, `TauCeti.IsLegendrianEmbedding`; Mathlib manifolds and smooth maps.

### Layer 2: Weinstein structures

**§2.1 Weinstein manifolds and domains.**
- Definition: a Weinstein manifold is a Liouville manifold `(X, λ)` with an exhausting Morse function `φ` (proper and bounded below) for which `Z` is gradient-like. Gradient-like means: for some `δ > 0` and some Riemannian metric, `dφ(Z) ≥ δ (|Z|² + |dφ|²)`. It has finitely many critical points (finite type).
- Definition: a Weinstein domain is a compact Liouville domain with a Morse function `φ` having `∂X` as a regular level set `{φ = 0}`, for which `Z` is gradient-like.
- Definition: a Weinstein manifold is subcritical when every critical point of `φ` has index `< n`.
- Facts: the core of a Weinstein manifold is the union of the stable manifolds of the critical points. It is stratified by isotropic submanifolds, so it is singular isotropic (§1.5).
- Locator: HS26 §2.3; GiP17 Definition 1.8; GPS24a §1.3 (the definition of Weinstein manifold and of subcriticality); Eli18 §1 (conditions (L1)–(L2)).
- Checks:
  - `ℂⁿ` with `φ = |z|²` and radial `Z` is Weinstein and subcritical for `n ≥ 1`. Its only critical point has index `0`.
  - For `Q` closed with a Morse function `f` and gradient-like field `V`, `T*Q` with `λ_{taut}` modified by the Hamiltonian lift of `εV` is Weinstein. Its critical points are those of `f`, with the same indices (GPS24a §5.3, the cotangent model (5.6)).
  - `W × ℂ` is Weinstein and subcritical whenever `W` is Weinstein (HS26 §1, on subcritical manifolds `W × ℂ`).
  - Eli18's Lyapunov condition alone allows non-Morse `φ`. The design must fix the Morse version: the census papers (HS26, GPS24a) assume it.
- *Needs:* §§1.1–1.2; MorseTheory (Morse functions, indices, stable manifolds); GeometricTopology §1.3.1 (Morse functions on manifolds with boundary).

**§2.2 Weinstein handles, cores and cocores.** (filed: Cocore disk)
- Definition: a Weinstein `k`-handle of dimension `2n` (`0 ≤ k ≤ n`) is the germ of a Liouville cobordism near a zero `p` of `Z` at which `Z` is gradient-like for a function with a Morse critical point of index `k`. The standard handle is `ℝ²ᵏ × ℝ²⁽ⁿ⁻ᵏ⁾` with the explicit `Z` of GPS24a (5.4).
- Definition: the core of the handle is the stable manifold of `p`, an isotropic `k`-disc. The cocore is the unstable manifold of `p`, a coisotropic `(2n − k)`-disc. For `k = n` both are Lagrangian. The cocore of a critical (`k = n`) handle, extended by the Liouville flow through the completion, is a properly embedded cylindrical exact Lagrangian whose boundary at infinity is the belt Legendrian sphere.
- Definition: a coupled Weinstein `(k, ℓ)`-handle adds a germ of `Z`-invariant Lagrangian through `p` on which the function has a critical point of index `ℓ` (standard model GPS24a (5.5)).
- Smooth handles, their cores and cocores, and attaching and belt spheres are GeometricTopology §1.3 and CerfTheory §3.2. They are cited, not restated. This section adds the symplectic structure.
- Locator: GPS24a §5.2 ((5.4), (5.5) and the sentence after (5.5)); GiP17 Definition 6.3 and Lemma 6.6 (attachment along Legendrians).
- Checks:
  - On `(ℝ², dx ∧ dy)`, `Z = 2x ∂_x − y ∂_y` is Liouville (`L_Z ω = ω`) and gradient-like for `x² − y²`, whose zero has index `1`. The core is the `y`-axis (stable) and the cocore is the `x`-axis (unstable). Both are Lagrangian lines.
  - In `T*Sⁿ`, with the Weinstein structure of §2.1 from a Morse function with two critical points, the index-`n` zero lies over the maximum. Its unstable manifold is the cotangent fibre there: the base directions contract and the fibre directions expand.
  - The core and cocore of a handle meet only at `p`, transversely. A point on both would flow to `p` forwards and backwards, so the Lyapunov function would be constant along its orbit.
- *Needs:* §2.1; GeometricTopology §1.3 (smooth handles); CerfTheory §3.2 (attaching and belt spheres); SymplecticGeometry/ContactGeometry §5.3 (Legendrians).

**§2.3 Liouville hypersurfaces, Liouville pairs, sutured domains and open books.**
- Definition: a Liouville hypersurface in a contact manifold `Y` is a hypersurface-with-boundary `F₀ ⊂ Y` with a contact form `α` on `Y` such that `(F₀, α|_{F₀})` is a Liouville domain. A Liouville pair `(X̄, F₀)` is a Liouville manifold with a Liouville hypersurface in `∂∞X̄`. A Weinstein hypersurface is a Liouville hypersurface whose induced structure is Weinstein.
- Definition: a sutured Liouville domain is a Liouville domain with a Liouville hypersurface in its boundary (GPS20 Definition 2.14).
- Definition: an open book on a closed manifold `M` is a codimension-2 binding `K` with a trivial tubular neighbourhood, and a fibration `θ : M ∖ K → S¹` that is the angular coordinate near `K`. A contact form supported by it is positive on `K` and makes each page a Liouville domain (with `dα` symplectic there).
- Facts: the core of a Liouville hypersurface does not depend on the contact form chosen (Eli18 §2).
- Locator: GPS24a §1.1 (Liouville pair and hypersurface); GPS20 Definitions 2.14 and 2.17, Examples 2.19–2.20; Eli18 §2 (Weinstein hypersurfaces); HS26 §2.4 (open books and supported contact structures).
- Checks:
  - A page of the trivial open book on `S³` (binding an unknot, pages discs) is a Liouville hypersurface in `∂∞ℂ²`.
  - A small Legendrian neighbourhood: the cotangent disc bundle `D*Λ` of a Legendrian `Λ`, placed in a standard neighbourhood, is a Liouville hypersurface with core `Λ` (GPS20 Example 2.15).
- *Needs:* §§1.1–1.2, 2.1; SymplecticGeometry/ContactGeometry Layer 2 (contact forms, Reeb fields), §5.3.

### Layer 3: Liouville sectors

**§3.1 Liouville manifolds-with-boundary and Liouville sectors.** (filed: Liouville sector)
- Definition: a Liouville manifold-with-boundary is an exact symplectic manifold-with-boundary in which a neighbourhood of infinity is the positive half of the symplectization of a contact manifold-with-boundary `∂∞X`. `Z` may be non-tangent to `∂X` only over a compact set.
- Definition: it is a Liouville sector when there are `α > 0` and `I : ∂X → ℝ` with `Z I = α I` near infinity and `dI(C) > 0`. Here `C` is the characteristic foliation of `∂X`, oriented so that `ω(N, C) > 0` for inward `N`.
  - In GPS's convention this says `X_I` points outward. In this roadmap's convention it says `X_{−I}` points outward.
  - That `α` may be chosen freely is GPS20 Lemma 2.5, a cited fact.
- Definition: the symplectic boundary `F` is the Liouville manifold with `∂X ≅ ℝ × F` (the leaves of `C` are the lines). The boundary is exact when `λ|∂X` is the pullback of `λ_F` up to `d` of a compactly supported function.
- Definition: an open Liouville sector is a pair `(X, ∂∞X)` with a germ at `+∞` of an embedding of the symplectization of `∂∞X`, exhausted by Liouville sectors (GPS20 Remark 2.8).
- Cited facts, not targets: the boundary normal form `X ≅ F × ℂ_{Re≥0}` near `∂X` with `λ = λ_F + λ^α_ℂ + df` (GPS20 Proposition 2.25); the deformation to exact boundary (Proposition 2.28).
- Locator: GPS20 §2.4, Definition 2.4, Lemma 2.5, Remark 2.8, Definition 2.10, Proposition 2.25, Definition 2.26; GPS24a Definition 1.1, Remark 1.2.
- Checks:
  - A Liouville manifold (empty boundary) is a sector.
  - For a compact manifold-with-boundary `Q`, `T*Q` is a sector. The defining function is the fibrewise-linear Hamiltonian of a vector field on `Q` transverse to `∂Q` (GPS20 Example 2.7). (The filed `N = [0, ∞)` fails; see Scope, item 2.)
  - `ℂ_{Re≥0}` with `ω = dx ∧ dy` and radial `Z` is a sector with `I = y` (GPS20 Example 2.27). Its symplectic boundary is a point.
  - Orientation check: for `ℂ_{Re≥0}` and `I = y`, the inward normal is `∂_x` and `C` is spanned by `∂_y`. With `ω = dx ∧ dy`, `ω(∂_x, ∂_y) = 1 > 0` and `dI(∂_y) = 1 > 0`, so `I` is a defining function.
    - In this roadmap's convention `ι_{X_H} ω = dH`, `X_I = ∂_x` points inward and `X_{−I}` outward.
    - In GPS's convention `ω(X_H, ·) = −dH`, `X_I = −∂_x` points outward, as in the paragraph after GPS20 Definition 2.4.
- *Needs:* §§1.1, 1.3; DGFloer §6.0 (Hamiltonian vector fields); Mathlib manifolds with boundary (`ModelWithCorners`, `ModelWithCorners.boundary`).

**§3.2 Sectorial hypersurfaces and sectors with corners.**
- Definition: cylindrical hypersurfaces `H₁, …, H_m` (possibly the local branches of one immersed hypersurface) are sectorial when:
  - their characteristic foliations are `ω`-orthogonal over the intersections;
  - there are functions `Iᵢ` near `Hᵢ`, linear near infinity, with `dIᵢ|_{Cᵢ} ≠ 0`, `dIᵢ|_{Cⱼ} = 0` (`i ≠ j`) and `{Iᵢ, Iⱼ} = 0`.
- Definition: a Liouville sector with (sectorial) corners is a Liouville manifold-with-corners whose boundary, as an immersed hypersurface, is sectorial. Its wrapped category is that of its smoothing, or equivalently of its interior.
- Facts (cited): sectorial hypersurfaces are mutually transverse with coisotropic intersections (GPS24a Lemma 12.4). A sector with sectorial corners is a sector with naive corners, and smoothing gives a sector (GPS24a Remark 12.15).
- Locator: GPS24a Lemma 12.1, Definition 12.2, Remark 12.3, Remark 12.13, Definition 12.14, Remark 12.15, Example 12.16.
- Checks:
  - `ℂ_{Re≥0} × ℂ_{Re≥0}` is a sector with corners, with `I₁ = y₁` and `I₂ = y₂`. They Poisson-commute, and each is constant along the other's characteristic line.
  - Remark 12.3 is a warning, kept as a Check of scope: the space of tuples `(Iᵢ)` is not known to be connected, so a construction must record its choice of `(Iᵢ)`.
- *Needs:* §3.1; Mathlib manifolds with corners.

**§3.3 Inclusions of Liouville sectors.** (filed)
- Definition: an inclusion of Liouville sectors `ι : X ↪ X′` is a proper map that is a diffeomorphism onto its image, with `ι*λ′ = λ + df` for compactly supported `f`. Both sectors have the same dimension. A trivial inclusion is one whose image can be deformed to `X′` through included sectors.
- Locator: GPS20 §2.4 (the paragraph after Definition 2.4), Example 2.7 (the last sentence).
- Checks:
  - The identity is an inclusion.
  - Inclusions compose: `λ″` pulls back to `λ + d(f + f′ ∘ ι)`, and `f + f′ ∘ ι` has compact support since `ι` is proper.
  - For compact codimension-0 `Q₀ ⊆ Q₁`, `T*Q₀ ↪ T*Q₁` is an inclusion (GPS20 Example 2.7).
- *Needs:* §3.1; Tau Ceti `TauCeti.IsExactLiouvilleEmbedding` (the exactness condition; the design checks whether its primitive condition matches "compactly supported `f`").

**§3.4 Convex completion.** (filed)
- Definition: let `X` be a Liouville sector with boundary chart `F × ℂ_{Re≥0}` taken with `α = ½`, the radial Liouville field on `ℂ`. The convex completion is `X̄ = X ∪ (F × ℂ_{Re≤0})`, glued along a neighbourhood of `∂(F × ℂ_{Re≥0})`. Its Liouville form is `λ_F + λ_ℂ + df`, where `f` is extended from the chart.
- Definition: for a sector with corners, complete along a product chart `F × ℂ^k_{Re≥0}`, or smooth the corners first (GPS24a §7.1 and §12.3).
- Cited facts: for extensions `f` bounded in `C^∞`, `X̄` is a Liouville manifold and `X ↪ X̄` is an inclusion (GPS20 Lemmas 2.31–2.32). Sectors correspond to Liouville pairs up to contractible choice (GPS24a §1.1, the paragraph on Liouville pairs).
- Locator: GPS20 §2.7, (2.16)–(2.17), Remarks 2.29–2.30, Lemmas 2.31–2.32; GPS24a §1.1.
- Checks:
  - For `X = F × ℂ_{Re≥0}` (`F` Liouville, radial `λ_ℂ`), `X̄ = F × ℂ`.
  - For `ℂ_{Re≥0}` with radial `Z`, `X̄ = ℂ` with radial `Z`, a Liouville manifold.
  - Non-example: with `α = 1`, gluing a cotangent end, the result for `T*Bⁿ` is `T*ℝⁿ`. It is an open sector, not a Liouville manifold (GPS20 Remark 2.30). (This replaces the filed Check 2; see Scope, item 4.)
  - `ℂ_{Re≥0} × ℂ_{Re≥0}` completes to `ℂ²`.
- *Needs:* §§3.1–3.3, 3.5; DGFloer §6.2 (completion); GeometricTopology §1.3 (gluing along boundaries, smoothing corners).

**§3.5 Products of Liouville sectors and stabilization.**
- Definition: for Liouville sectors `X` and `Y`, the product is the following sector:
  - first deform `X` and `Y` so that `Z` is tangent to the boundary (GPS20 Proposition 2.28 with Lemma 2.11);
  - give `X × Y` the form `λ_X + λ_Y`, a sector with corners;
  - smooth the corners.

  For Liouville manifolds no step is needed.
- Definition: the `k`-stabilization of `X` is `X × ℂᵏ` with the radial form on `ℂᵏ`. Stabilization by `T*[0, 1]` is the product with that sector.
- Locator: GPS20 Lemma 2.21 and its proof, Remarks 2.12 and 2.22; GPS24a Remark 12.13, Example 12.16; HS26 §1 and §3 (stabilizations `W × ℂᵏ`).
- Checks:
  - For finite-type Liouville manifolds `X, Y`, `X × Y` is a Liouville manifold with core `𝔠_X × 𝔠_Y`, which is compact.
  - The filed Check fails: for a sector `X` and a Liouville manifold `Y`, `I_X ∘ pr₁` is not linear at infinity on `X × Y`. Over (compact part of `∂X`) × (end of `Y`), `Z I = (Z_X I_X) ∘ pr₁` need not equal `I_X ∘ pr₁`. The proof of GPS20 Lemma 2.21 repairs this.
  - Exchanging the factors gives an isomorphic sector.
- *Needs:* §§1.1–1.2, 3.1–3.2.

### Layer 4: stops

**§4.1 Stopped Liouville manifolds and sectors.** (filed: Stopped Liouville manifold; Inclusion of Liouville sectors, stopped part)
- Definition: a stop in a Liouville manifold `X` is a closed subset `𝔣 ⊆ ∂∞X`. For a sector, `𝔣` lies in the interior `(∂∞X)° = ∂∞X ∖ ∂∂∞X`. The pair `(X, 𝔣)` is a stopped Liouville manifold (sector). Lagrangians of `(X, 𝔣)` are disjoint from `𝔣` at infinity, and wrappings avoid `𝔣` (§1.4).
- Definition: an inclusion of stopped sectors `(X, 𝔣) ↪ (X′, 𝔣′)` is an inclusion `X ↪ X′` (§3.3) with `𝔣′ ∩ (∂∞X)° ⊆ 𝔣`. Identity maps `(X, 𝔣) → (X, 𝔣′)` with `𝔣′ ⊆ 𝔣` are inclusions. This is stop removal.
- Definition: a stop is mostly Legendrian when it is mostly Legendrian in the sense of §1.5. The research theorems need this; the definition of `W(X, 𝔣)` does not.
- A Liouville hypersurface `F₀ ⊂ ∂∞X̄` (§2.3) is a stop, and so is its core `𝔠_F`. Cited facts, not targets: the sector `X̄ ∖ Nbd F₀`, `(X̄, F₀)` and `(X̄, 𝔠_F)` have quasi-equivalent wrapped categories (GPS24a (1.2)–(1.3), Corollary 3.9).
- Locator: GPS24a §1.1 (stops, stopped sectors, inclusions; the sentence on `𝔣′ ∩ (∂∞X)° ⊆ 𝔣`; (1.2)–(1.3)), Definition 1.7, Remark 2.33; GPS20 Definition 2.33 (Sylvan stops as Liouville hypersurfaces); Syl19 Definitions 2.3, 2.5, 2.9.
- Checks:
  - `𝔣 = ∅` gives the Liouville manifold itself.
  - `(ℂ, {p})` with `p ∈ S¹ = ∂∞ℂ` is the plane with one stop. `k` points give `k` stops.
  - For a closed manifold `M` and a closed submanifold `N ⊂ M`, the unit conormal of `N` is a smooth Legendrian, hence mostly Legendrian, stop in `S*M`. `M` must be closed (Scope, item 5).
  - `(X, ∅) → (X, 𝔣)` with `𝔣 ≠ ∅` is not an inclusion: it would need `𝔣 ⊆ ∅`.
- *Needs:* §§1.1, 1.4, 1.5, 3.1, 3.3, 3.4; SymplecticGeometry/ContactGeometry §§5.3, 5.6 (Legendrians, unit conormals).

**§4.2 The relative skeleton.** (filed: Relative skeleton of a stopped Liouville manifold)
- Definition: for a stopped Liouville manifold `(X, 𝔣)`, the relative skeleton `𝔠_{X,𝔣}` is the set of points whose positive Liouville flow does not escape to `∂∞X ∖ 𝔣`. Equivalently it is `𝔠_X ∪ (𝔣 × ℝ)`, where `𝔣 × ℝ` is the union of the Liouville trajectories asymptotic to `𝔣`.
- Locator: GPS24a §1.2 (the definition of the relative core after (1.5)); GPS20 Remark 2.16.
- Checks:
  - With `𝔣 = ∅` it is the core. For `T*N`, `N` closed, it is the zero section.
  - For `ℂ` with `λ = ½ (x dy − y dx)` and `𝔣 = {e^{iθ₀}}`, it is the ray `{r e^{iθ₀} : r ≥ 0}`.
  - Enlarging the stop enlarges the relative skeleton.
- *Needs:* §§1.2, 4.1.

**§4.3 Product stops.** (filed: Product of stopped Liouville manifolds)
- Definition: for stopped Liouville manifolds `(X, 𝔣)` and `(Y, 𝔤)`, the product `(X, 𝔣) × (Y, 𝔤)` is `X × Y` with `λ_X + λ_Y` and the stop `(𝔣 × 𝔠_Y) ∪ (𝔣 × 𝔤 × ℝ) ∪ (𝔠_X × 𝔤)`. This uses the decomposition of `∂∞(X × Y)` into `∂∞X × 𝔠_Y`, `∂∞X × ∂∞Y × ℝ` and `𝔠_X × ∂∞Y`.
- Fact (immediate from the definitions): `𝔠_{(X,𝔣)×(Y,𝔤)} = 𝔠_{X,𝔣} × 𝔠_{Y,𝔤}`. So the product stop is the ideal boundary of the product of relative skeleta.
- Definition: Liouville stabilization is `(X, 𝔣) × (ℂᵏ, ∅)`. The stabilization by `(ℂ, {±∞})` is GPS24a (1.9).
- Products of stopped sectors go through §3.5 and §3.2.
- Locator: GPS24a §1.2, (1.5), (1.8)–(1.9); GPS24a §7.1 (Proposition 7.1 and Lemmas 7.2–7.3, products of sectors and convex completions).
- Checks:
  - With both stops empty and `X, Y` of finite type, `𝔠_X × 𝔠_Y` is compact and the product stop is empty.
  - Exchanging the factors exchanges the stops.
  - For `𝔤 = ∅` and `Y = ℂ` (`𝔠_ℂ = {0}`), the product stop is `𝔣 × {0}`, the ideal boundary of `𝔠_{X,𝔣} × {0}`.
- *Needs:* §§1.2, 3.5, 4.1–4.2.

### Layer 5: gradings and orientations

**§5.1 Maslov coverings and graded Lagrangians.** (planned unit: Grading of a Lagrangian submanifold)
- Definition: let `(M, ω)` be symplectic, with Lagrangian Grassmannian bundle `𝓛 → M`, and `1 ≤ N ≤ ∞`. An `N`-fold Maslov covering is a `ℤ/N`-covering `𝓛^N → 𝓛` restricting on each fibre to the standard one. Equivalently it is a global Maslov class mod `N`, or an `N`-th root of `(Λⁿ_ℂ TM)^{⊗2}`.
- Definition: an `𝓛^N`-grading of a Lagrangian `L` is a lift of its tangent section `L → 𝓛` to `𝓛^N`. `ℤ/N` acts freely on gradings by deck transformations (shifts).
- Locator: Sei00 §2b (definitions (a)–(d), Lemmas 2.2–2.3), Example 2.10; GPS24b §5.3 (the Maslov class and `det²`).
- Checks:
  - `M` admits an `N`-fold Maslov covering iff `2c₁(M)` vanishes in `H²(M; ℤ/N)`. Coverings then form a torsor under `H¹(M; ℤ/N)` (Sei00 Lemma 2.2).
  - A Lagrangian distribution gives an `∞`-fold covering. For `T*Q` with the vertical distribution, cotangent fibres and the zero section are gradable (Sei00 Example 2.10).
  - Shifting a grading by `k` shifts Floer degrees by `k`. This is the meaning of `[k]` on objects.
- *Needs:* Tau Ceti `TauCeti.TotallyRealLoop.maslovIndex` (the Maslov index of loops); Mathlib covering maps; SymplecticGeometry/CotangentLagrangian §2.3.

**§5.2 Grading/orientation data.** (planned unit: Relative Pin structure)
- Definition: grading/orientation data on a symplectic manifold `X` is a pair:
  - a map `X → K(ℤ/2, 2)`, the background class;
  - a map `𝓛(X) → K(ℤ, 1)` restricting on each fibre to the Maslov class.

  Together they give a `(ℤ × ℝP^∞)`-bundle `𝓛(X)^# → 𝓛(X)`.
- Definition: grading/orientation data on a Lagrangian `L` is a lift of its tangent section to `𝓛(X)^#`. Equivalently, it is a grading (§5.1) together with a Pin-type structure on `L` relative to the background class.
- Facts: the obstruction lies in `H¹(L; ℤ) ⊕ H²(L; ℤ/2)`. Choices form a torsor under `H⁰(L; ℤ) ⊕ H¹(L; ℤ/2)`.
- **Widening.** FukayaTheory FK1.1 uses compact oriented Lagrangians with relative spin structures for a class `b ∈ H²(X; ℤ/2)`. This section is the general form:
  - it drops compactness;
  - it takes the background as a map to `K(ℤ/2, 2)`, not only a class;
  - it allows non-orientable Lagrangians when only `ℤ/2N`-gradings are used (§5.1 with `N < ∞`).

  For an oriented `L`, a Pin-type lift relative to the background is a relative spin structure. GPS20 §3.2 (3.29) asks for Spin-type lifts with `ℤ/2` gradings.
- Locator: GPS24b §5.3 (definition of grading/orientation data, Remark 5.2 with (5.4)–(5.6)); GPS20 §3.2 (3.29)–(3.30); Sei00 §2b.
- Checks:
  - A `ℤ`-graded Lagrangian is orientable. The mod-2 reduction of its Maslov class is `w₁(TL)`, and a `ℤ`-grading kills the Maslov class. So in the `ℤ`-graded setting of GPS24b, the widening over FK1.1 is compactness and the background map, not orientability.
  - For a cotangent fibre in `T*Q` with the fibre polarization (§5.3), the data is canonical.
  - The torsor: on `L = S¹`, the choices form a torsor under `H⁰(S¹; ℤ) ⊕ H¹(S¹; ℤ/2) = ℤ ⊕ ℤ/2`: gradings differ by shifts, and Pin-type lifts by the nontrivial double cover.
- *Needs:* §5.1; FukayaTheory FK1.1 (narrower), Conventions; CharacteristicClasses (Stiefel–Whitney classes); AlgebraicTopology (Eilenberg–MacLane spaces, `H¹`, `H²`).

**§5.3 Polarizations and stable polarizations.** (planned unit: Stable polarization)
- Definition: a (Lagrangian) polarization of `X` is a section of `𝓛(X)`. A stable polarization is a section of `𝓛(TX ⊕ ℂᵏ)` for some `k`. Each gives grading/orientation data (§5.2). A Lagrangian tangent to the polarization gets canonical data.
- Definition: a stable normal polarization of a contact manifold `U` is a section of the Lagrangian Grassmannian of the stable symplectic normal bundle of `U` in a high-dimensional `ℝ^{2N+1}`. This is equivalent to a stable polarization of `ξ` (NS20 Lemma 9.1).
- Tau Ceti's `TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` requires an involutive distribution: the geometric-quantization notion, which is narrower. This section uses arbitrary sections.
- Locator: GPS24b §5.3 (polarizations and stable polarizations, the cotangent case); NS20 §9.1 (Lemma 9.1, Definition 9.2); CKNS §4.4.
- Checks:
  - The vertical distribution of `T*M` is a polarization, and an involutive one.
  - A Lagrangian distribution on `ℂ` (a line field) is a polarization. The constant line field `ℝ` grades every straight line.
  - On `S²` with an area form, `c₁(TS²) = 2`, so `2c₁ = 4 ≠ 0` in `H²(S²; ℤ) = ℤ`. A stable polarization would make `TS² ⊕ ℂᵏ` a complexification, whose `2c₁` vanishes. So none exists.
- *Needs:* §§5.1–5.2; Tau Ceti `TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` (narrower).

### Layer 6: the partially wrapped Fukaya category

**§6.1 Cylindrical exact Lagrangian branes.** (filed Need: Cylindrical Lagrangian submanifold)
- Definition: in a stopped Liouville manifold or sector `(X, 𝔣)`, a brane is a properly embedded exact Lagrangian `L`, disjoint from `∂X`, with these properties:
  - it is cylindrical at infinity;
  - its boundary at infinity `∂∞L` is a Legendrian disjoint from `𝔣`;
  - it carries grading/orientation data (§5.2).

  Compact exact Lagrangians are the case `∂∞L = ∅`.
- **Widening.** HeegaardFloer §5.1 treats proper cylindrical exact pairs with disjoint Legendrian ends only, and FukayaTheory compact branes only. This section states the general notion.
- Locator: GPS24a §1.1, §2.4 (the objects of `S(X, 𝔣)`); GPS20 §3.2.
- Checks:
  - A cotangent fibre of `T*Q`, `Q` closed, is a brane in `(T*Q, ∅)`. It is conic, and `λ_{taut}` vanishes on it.
  - The zero section is a compact brane.
  - In `(ℂ, {1, −1})`, the line `iℝ` is a brane, while `ℝ` is not: its ends are the stop.
- *Needs:* §§1.1, 4.1, 5.2; SymplecticGeometry/CotangentLagrangian §2.2 (exact Lagrangians); Tau Ceti `TauCeti.SmoothTwoForm.IsNondegenerate.IsExactLagrangianMap`; HeegaardFloer §5.1 (narrower).

**§6.2 Floer data for stopped sectors.** (filed Need: Floer datum)
- Definition: an abstract Floer setup for `(X, 𝔣)` is:
  - a class of composable tuples of branes, mutually transverse and disjoint at infinity in the required order;
  - for each, choices of strip-like ends and families of almost complex structures `J` that are cylindrical (contact type) at infinity and make the boundary projection `π : Nbd ∂X → ℂ_{Re≥0}` holomorphic;
  - compatible with gluing.

  These are the data on which the `A∞`-operations are counted.
- Definition: the dissipative variant replaces "contact type at infinity" by the dissipativity conditions of GPS24a §2.5.
- Locator: GPS24a Definitions 2.8, 2.10–2.11, 2.15, 2.25, 2.34, 2.36, 2.38, 2.41; GPS20 Definitions 2.42, 2.45, §3.2.
- Checks:
  - For `X` without boundary and `𝔣 = ∅`, the holomorphic-projection condition is empty and the setup is the usual cylindrical one.
  - For transverse compact exact branes, the counted strips are those of HeegaardFloer §5.2. This is agreement with the compact exact case.
- *Needs:* §§3.1, 6.1; HeegaardFloer §4.1 (almost complex structures), §5.1; HamiltonianFloerOperations §2.2 (perturbation data); FukayaTheory FK2.1, FK2.1a (allowed data, compact case).

**§6.3 Continuation elements.** (filed)
- Definition: for a positive isotopy `L_t`, `t ∈ [0, 1]`, of branes avoiding `𝔣`, the continuation element is the class `c(L_t) ∈ HF⁰(L₁, L₀)`, built as follows:
  - for a short isotopy, it is the unit of `HF(L₀, L₀)` transported by the deformation isomorphism `HF(L₀⁺, L₀) ≅ HF(L₁, L₀)`;
  - in general, subdivide the isotopy into short ones and compose.
- Multiplication by `c(L_t)` gives the continuation maps `HF(L₀, K) → HF(L₁, K)`. Non-negative isotopies are handled by a small positive perturbation.
- Cited facts: existence of units (GPS20 Proposition 3.23). Well-definedness, deformation invariance, composition and naturality (GPS20 Lemma 3.26). That continuation maps become invertible in `W` is the definition of `W` as a localization (§6.5), not a property of `c`.
- Locator: GPS20 Definition 3.25, Lemma 3.26, (3.44); GPS24a Lemma-Definition 2.28.
- Checks:
  - For the constant isotopy, `c` is the unit of `HF(L, L)`.
  - The continuation element of a concatenation is the product of the two elements, in the order fixed by FukayaTheory's Conventions.
  - With FukayaTheory's input order, `μ²(a, c)` for `a ∈ HF(L₀, K)` lies in `HF(L₁, K)`, the direction of the transition maps.
- *Needs:* §§1.4, 6.1–6.2; HeegaardFloer §5.2 (exact Floer cohomology and invariance); FukayaTheory FK9 (continuation, products), Conventions.

**§6.4 Wrapping categories and wrapped Floer cohomology.**
- Definition: the wrapping category of a brane `L` in `(X, 𝔣)` is the category of positive isotopies `L ⇝ L^w` avoiding `𝔣`, up to deformation rel endpoints. It is filtered (GPS20 Lemma 3.27).
- Definition: wrapped Floer cohomology is `HW(L, K) = colim HF(L^w, K)` over the wrapping category of `L`, with transition maps the continuation maps of §6.3.
- Remark (rival model, cited): for Liouville domains, `HW` is also the direct limit of `HF(L; wH)` over slopes `w` of a Hamiltonian linear at infinity (AS10 §1 and §3). The comparison is GPS20 Lemma 3.37.
- Locator: GPS20 §3.4, Lemma 3.27; GPS24a §2.1 (Lemma 2.2, cofinality), Lemma-Definition 2.28 and the formula for `HW` after it.
- Checks:
  - For compact `L`, every isotopy is positive at infinity vacuously. Continuation maps are then the invariance isomorphisms, so `HW(L, K) = HF(L, K)`: agreement with the compact case.
  - If `𝔣 ⊆ 𝔣′`, every wrapping avoiding `𝔣′` avoids `𝔣`. This gives a map of colimits `HW_{𝔣′} → HW_𝔣`.
- *Needs:* §§1.3–1.4, 6.3.

**§6.5 The partially wrapped Fukaya category.** (filed)
- Definition: `W(X, 𝔣)` is defined in three steps:
  - choose, for each brane, a cofinal sequence of positive wrappings, and form the directed `A∞`-category `O` of sufficiently transverse wrapped copies, ordered by the sequences;
  - count Floer discs for the data of §6.2 to get its operations;
  - localize at the continuation elements `C`: `W(X, 𝔣) := O[C⁻¹]`, the `A∞`-quotient of `O` by the cones of `C`.

  It is a `ℤ`-linear, `ℤ`-graded (with §5.2 data), cohomologically unital `A∞`-category. With `ℤ/2` data it is `ℤ/2`-graded. `𝔣 = ∅` gives the wrapped Fukaya category `W(X)`.
- Locator: GPS20 §3.1 (Definitions 3.10, 3.17), §3.5 (Definitions 3.34–3.36); GPS24a Definition 2.31, Remark 2.32; GPS24b §5.2.
- Checks:
  - Morphism cohomology is `HW` of §6.4 (GPS24a Lemma 2.16, cited).
  - For `X` with only compact exact branes and no wrapping (for example `𝔣 = ∂∞X`), `W` is the exact compact Fukaya category: agreement with FukayaTheory's exact compact case.
  - With `ℤ/2` data only, the category is `ℤ/2`-graded.
- *Needs:* §§6.1–6.4; DGAInfinity §2.3 (`A∞`-categories and functors), §§7.1–7.3 (DG and `A∞`-quotients); LocalizationOfDGCategories §4 (open PR #3788; optional, for the comparison with Toën localization); FukayaTheory (Floer cochains of compact branes).

**§6.6 Linking disks.** (filed)
- Definition: let `p` be a point of `𝔣` near which `𝔣` is a smooth Legendrian `Λ`. Take a contact Darboux chart in which `Λ` is flat, and the small Legendrian `(n−1)`-sphere `S_p` there that links `Λ` once (the meridian). The linking disk `D_p` is the cylindrical exact Lagrangian disc in the symplectization filling `S_p`, as in GPS24a Figure 9. Equivalently, it is the cotangent fibre over the index-`0` zero of a cancelling pair of coupled Weinstein handles introduced along `ℝ × Λ`. It is a brane of `(X, 𝔣)`.
- Cited facts, not targets:
  - independence of the choices up to isotopy (GPS24a §5.3);
  - the wrapping exact triangle `L^w → L → D_p` (GPS24a Theorem 1.10);
  - stop removal is localization at the linking disks (GPS24a Theorem 1.20);
  - generation by cocores and linking disks (GPS24a Theorem 1.13).
- Locator: GPS24a §5.3 (Figures 8–9, the coupled-handle description), §1.4.
- Checks:
  - For `X = ℂ` with one stop `p ∈ S¹` (`n = 1`), `D_p` is an arc with both ends at infinity, one on each side of `p`.
  - In `(ℂ, {1, −1})`, the linking disk at `1` is an arc with ends at `e^{±iε}`. Sliding its ends to `±i` inside `∂∞ℂ ∖ 𝔣` isotopes it to `iℝ`, the cotangent fibre of `T*ℝ = ℂ`, through branes avoiding the stop.
  - `∂∞D_p = S_p` is disjoint from `𝔣` (it lies in a small neighbourhood of `p` minus `Λ`), so `D_p` is an object of `W(X, 𝔣)`.
- *Needs:* §§2.2, 4.1, 6.1, 6.5; SymplecticGeometry/ContactGeometry §3.2 (contact Darboux), §5.3.

**§6.7 Pushforward functors.** (filed)
- Definition: for an inclusion of stopped sectors `(X, 𝔣) ↪ (X′, 𝔣′)` (§4.1), the pushforward `W(X, 𝔣) → W(X′, 𝔣′)` sends a brane to its image. Branes and wrappings allowed in `X` stay allowed in `X′`.
  - It is first defined on the directed categories `O`, with cofinal sequences and Floer data on `X′` extending those on `X`.
  - It then descends through the localizations, since continuation elements go to continuation elements (GPS20 Lemma 3.26, naturality).
- Locator: GPS20 §3.6; GPS24a §1.1 ((1.1) and the stopped-sector sentence), §2.4 (the paragraph on inclusions of stopped sectors).
- Checks:
  - The identity inclusion gives a functor quasi-isomorphic to the identity.
  - For stop removal `(X, 𝔣) → (X, 𝔣′)`, `𝔣′ ⊆ 𝔣`, the functor is the identity on objects. On morphisms it is the map of colimits of §6.4.
- *Needs:* §§3.3, 4.1, 6.5; DGAInfinity §2.3 (`A∞`-functors), §7.3.

### Layer 7: products of Fukaya categories

**§7.1 A∞-functors with two entries.** (gap: DGAInfinity has one entry only)
- Definition: for `A∞`-categories `A, B, C`, an `A∞`-functor with two entries (`A∞`-bilinear functor) `F : A, B → C` consists of:
  - a map on objects `Ob A × Ob B → Ob C`;
  - multilinear components `F^{k,l}` (`k + l ≥ 1`) from composable chains `a₀ → ⋯ → a_k` in `A` and `b₀ → ⋯ → b_l` in `B` to `C(F(a₀, b₀), F(a_k, b_l))`, of degree `1 − k − l` in the unshifted grading.

  These make the induced map of bar constructions, on the external product of the quivers, a dg-coalgebra map. A trimodule is such a functor with values in modules.
- Locator: Lyu15 §0.2 (external product of quivers), §0.25 (morphisms with several arguments and equation (0.10)), §2.6; GPS24a footnote 1, §8.2 ((8.12), trimodules).
- Checks:
  - For one-object `A, B, C` (`A∞`-algebras), this is Lyu15's `A∞`-morphism with two arguments (§0.25).
  - The equations with `l = 0` say that, for fixed `b`, the components `F^{k,0}` form an `A∞`-functor `F(−, b) : A → C`. Symmetrically for `k = 0`.
  - The equation with `k = l = 1` says that the square built from `F^{1,0}(f)` and `F^{0,1}(g)` commutes up to the Koszul sign and up to `μ¹` of `F^{1,1}(f, g)`. So on cohomology `H(F)` is a functor in each variable whose two composites agree up to sign.
- *Needs:* DGAInfinity §§2.3–2.4 (`A∞`-categories, functors, bar constructions); Tau Ceti `TauCeti.tensorEnrichedCategory` (dg case).

**§7.2 Cylindrization of products and the Künneth functor.** (filed: Künneth functor)
- Definition: for branes `L ⊆ X` and `K ⊆ Y`, the product `L × K` is not cylindrical for `λ_X + λ_Y` in general. Its cylindrization `L ×̃ K` is a canonical compactly supported perturbation that is cylindrical, and is unique up to contractible choice. If `λ_X|_L = 0` and `λ_Y|_K = 0`, no perturbation is needed.
- Definition: the Künneth functor is the `A∞`-functor with two entries `W(X, 𝔣), W(Y, 𝔤) → W((X, 𝔣) × (Y, 𝔤))` sending `(L, K)` to `L ×̃ K`. It is built from product Floer data and a Künneth trimodule shown to be representable.
- Definition: fixing `K` gives a one-entry functor, such as the stabilization `L ↦ L ×̃ iℝ` of GPS24a (1.8)–(1.9).
- Cited fact, not a target: full faithfulness (GPS24a Theorem 1.5).
- Locator: GPS24a §1.2 (Theorem 1.5 statement, (1.6)–(1.9), footnote 1), §7 (cylindrization), §§8.1–8.4.
- Checks:
  - For `Y` a point, the functor is the identity of `W(X, 𝔣)`.
  - Swapping the factors intertwines the functors for `(X, Y)` and `(Y, X)`.
  - The cotangent fibres of `T*ℝ` at `q₁` and `q₂` are conic. Their product is the cotangent fibre of `T*ℝ²` at `(q₁, q₂)`, with no perturbation.
- *Needs:* §§3.5, 4.3, 6.5, 6.6, 7.1.

### Layer 8: Lefschetz fibrations

**§8.1 Lefschetz fibrations, vanishing cycles and thimbles.** (filed: Lefschetz fibration)
- Definition (exact model): an exact Lefschetz fibration over a compact surface `S` is a proper map `π : E → S` with the following properties:
  - `E` has codimension-2 corners and closed forms `Ω = dΘ`, nondegenerate on fibres;
  - it is trivial near the horizontal boundary;
  - it has finitely many critical points, at most one per fibre, none on `∂E`;
  - near each critical point, in Kähler coordinates, `π = z₁² + ⋯ + z_n²`.

  Parallel transport along a vanishing path gives the vanishing cycle, a framed exact Lagrangian sphere in a fibre. The thimble is the disc swept out.
- Definition (handle model, used by GPS): given a Liouville (Weinstein) manifold `F` and exact Lagrangian spheres `V₁, …, V_m ⊆ F`, the total space is obtained from `F × ℂ_{Re≥0}`, or `F × D²`, by attaching critical Weinstein handles along Legendrian lifts of the `Vⱼ`. The lifts sit at successive positions in the boundary circle. The cocores of the handles are the Lefschetz thimbles.
- Cited fact: the two models agree up to deformation (GiP17 §6.2).
- Locator: Sei01 §(2a)–(2b), Definition 2.1 (configurations, Hurwitz moves); GiP17 Definitions 1.4, 1.8–1.9, 6.3–6.4; GPS24a footnote 5.
- Checks:
  - `π = Σ zⱼ²` on `ℂⁿ`, truncated to a fibration over a disc, has one critical point. Its regular fibre is the affine quadric `≅ T*S^{n−1}`, and its vanishing cycle over `[0, 1]` is the real sphere `{x ∈ ℝⁿ : Σ xⱼ² = 1}`.
  - The projection `F × D² → D²` is a Lefschetz fibration with no critical points and no vanishing cycles. In the handle model it is `m = 0`.
  - For `n = 1`, `π(z) = z²` has fibre two points and vanishing cycle the 0-sphere `{±1}`.
- *Needs:* §§2.1–2.2, 2.3 (open books: for compact critical locus, `F` is a page of `∂∞E`); DGFloer §6.2; SymplecticGeometry/ContactGeometry §5.3; SymplecticGeometry/CotangentLagrangian §2.2; LefschetzPencilsAndVanishingCycles (algebraic vanishing cycles, for comparison only).

**§8.2 Fukaya–Seidel categories.** (filed)
- Definition (GPS): for a Lefschetz fibration with total space `X̄` and fibre `F` with core `𝔠_F`, the Fukaya–Seidel category is `W(X̄, 𝔠_F × {−∞})`, partially wrapped with stop the fibre core over a point at infinity of the base.
- Definition (thimble-like model): fix a proper codimension-0 Liouville embedding `σ : F × ℂ_{Re≥0} ↪ E`. Thimble-like Lagrangians agree at infinity with finitely many `L_θ × e^{iθ}ℝ_{≥0}`. Wrapping is positive rotation of their asymptotic angles. This abstract wrapped Floer setup gives `FS(E, σ)`.
- Definition (directed model): for a distinguished basis with vanishing cycles `(V₁, …, V_m)` in general position, the directed `A∞`-category `Lag→` has these morphisms: `CF(Vᵢ, V_k)` for `i < k`, the ground ring for `i = k`, and `0` for `i > k`.
- Cited facts, not targets: `FS(E, σ) ↪ W(E, 𝔣)` is fully faithful (GPS24a Proposition 8.20). Thimbles generate (GPS24a Corollaries 1.17, 1.27).
- Locator: GPS24a footnote 4, Example 1.23, §8.6 (Definition 8.19, Proposition 8.20); Sei01 §(5b) (directed `A∞`-categories), §6 (directed Fukaya category).
- Checks:
  - For `π(z) = z²` on `ℂ` there is one thimble, with endomorphisms the ground ring in degree `0`.
  - For `π(z) = z³ − 3z` (critical values `∓2`, fibre three points), a distinguished basis gives two thimbles whose vanishing cycles share one point. So `Hom(T₁, T₂)` has rank one and `Hom(T₂, T₁) = 0`: the directed `A₂` quiver.
  - In the directed model, `Hom(Tᵢ, Tⱼ) = 0` for `i > j`, and `Hom(Tᵢ, Tᵢ)` is the ground ring. These are the defining conditions of Sei01 §(5b).
- *Needs:* §§4.1, 6.5, 8.1; DGAInfinity §2.3 (directed `A∞`-categories); FukayaTheory (Floer cochains of compact exact branes).

### Layer 9: microsupport and microstalks

Throughout, `M` is a smooth manifold, `k` a commutative ring of finite global dimension (`k = ℤ` allowed), and `Sh(M)` the unbounded enhanced derived category of sheaves of `k`-modules (EnhancedDerivedSheaves E1.3 on the ringed site of `M`).

**§9.1 Microsupport.** (filed)
- Definition: `SS(F) ⊆ T*M` is the closure of the set of `(x, ξ)` such that some real `C¹` function `φ` with `dφ(x) = ξ` has `(RΓ_{{φ ≥ φ(x)}} F)_x ≠ 0`. Equivalently, `(i^! F)_x ≠ 0` for the inclusion `i` of the superlevel set. `ṠS(F)` is its part off the zero section. Its image in `S*M` is the microsupport at infinity.
- Facts (immediate): `SS(F)` is closed and `ℝ_{>0}`-conic, and `SS(F) ∩ 0_M = π(SS(F)) = supp F`. For a triangle `F₁ → F₂ → F₃`, `SS(Fᵢ) ⊆ SS(Fⱼ) ∪ SS(F_k)`.
- Locator: Gui23 §1.2, Definition 1.2.1, properties (a)–(c), Example 1.2.3; GPS24b §4.3; KS90 Definition 5.1.2 (uncertified). Unbounded complexes: Gui23 §1 (the paragraph on unbounded categories), GPS24b §4.3 footnote 8.
- Checks:
  - `SS(k_M)` is the zero section.
  - On `ℝ`, `SS(k_{[0,∞)}) = {(x, 0) : x ≥ 0} ∪ {(0, ξ) : ξ ≥ 0}`. For `φ = ξx`, the triangle `RΓ_{{φ≥0}} F → F → Rj_* j^{−1} F` gives a stalk `k` at `0` for `ξ > 0` and `0` for `ξ < 0`. This agrees with Gui23 Example 1.2.3 (iii).
  - `SS(F[1]) = SS(F)` and `SS(F ⊕ G) = SS(F) ∪ SS(G)`.
  - `SS(F)` projects onto `supp F`.
- *Needs:* EnhancedDerivedSheaves §0.1, E1.3–E1.4; Hyperfunctions §3a.1 (conic sheaves; there for `ℂ` and `D⁺`, narrower); TopologicalSheafCohomology (sections with support, stalks); ComplexComparisonPartII §C6.1 (sheaf functors on manifolds).

**§9.2 Sheaf categories with prescribed microsupport.** (filed)
- Definition: for `Λ ⊆ T*M` closed and conic, `Sh_Λ(M) ⊆ Sh(M)` is the full subcategory of `F` with `SS(F) ⊆ Λ`. For `Λ ⊆ S*M`, it is `Sh` of `0_M ∪ ℝ_{>0}·Λ`.
- Locator: Gui23 Notation 1.2.2; GPS24b §4.3 (the definition of `Sh_X(M)`); NS20 §6.
- Checks:
  - `Sh_{T*M}(M) = Sh(M)`, and `Λ ⊆ Λ′` gives a full inclusion.
  - `Sh_Λ(M)` is closed under shifts and cones, by the triangle inequality of §9.1.
  - `Sh_{0_M}(M)` is the category of locally constant objects (Gui23 Example 1.2.3 (i)).
- *Needs:* §9.1.

**§9.3 The inertia index of three Lagrangians.** (gap: no roadmap or library states it)
- Definition: for Lagrangian subspaces `λ₁, λ₂, λ₃` of a symplectic vector space `(E, σ)`, `τ(λ₁, λ₂, λ₃)` is the signature of the quadratic form `q(x₁, x₂, x₃) = σ(x₁, x₂) + σ(x₂, x₃) + σ(x₃, x₁)` on `λ₁ ⊕ λ₂ ⊕ λ₃`.
- Facts (cited): `τ` is alternating under permutations, satisfies the cocycle identity, and `τ ≡ n + dim(λ₁∩λ₂) + dim(λ₂∩λ₃) + dim(λ₃∩λ₁) (mod 2)`.
- Locator: Gui23 (1.4.3); KS90 §A.3 (uncertified).
- Checks (with `σ = dξ ∧ dx` on `T*ℝ`, that is `ω = dλ`):
  - `τ(λ₀, λ₀, λ) = 0` for the vertical line `λ₀` and any `λ`: the form `σ(x₂ − x₁, x₃)` has signature `0`.
  - With `λ_h` the horizontal line and `λ_φ` the graph of the derivative of `−x²/2`, `τ(λ₀, λ_h, λ_φ) = +1`. For `+x²/2` it is `−1`. (Computed by this triage: the form has eigenvalue signs `(+, +, −)`, resp. `(−, −, +)`.)
  - Parity: in both computations `τ ≡ n + Σ dim(λᵢ ∩ λⱼ) (mod 2)`.
- *Needs:* Mathlib `QuadraticForm`, `sigPos`, `sigNeg` (Mathlib's `QuadraticForm/Signature`); Tau Ceti symplectic linear algebra (Lagrangian subspaces).

**§9.4 Microstalks.** (filed)
- Definition: let `p = (x, ξ)` be a point where `Λ` is a smooth conic Lagrangian, and `F ∈ Sh(M)` with `SS(F) ⊆ Λ` near `p`. For a test function `φ` with `dφ(x) = ξ` and graph `Λ_φ` transverse to `Λ` at `p`, put `τ_φ = τ(λ₀(p), T_pΛ, T_pΛ_φ)`, where `λ₀` is the fibre. The microstalk is `μ_p(F) = (RΓ_{{φ≥φ(x)}} F)_x [½(τ_φ + n − dim(λ₀(p) ∩ T_pΛ))]`, with `n = dim M`.
  - The shift is an integer by the parity fact of §9.3.
  - It does not depend on `φ`, because Gui23 Proposition 1.4.1 compares two test functions by `½(τ_{φ₀} − τ_{φ₁})`.
  - At zero-section points it is the stalk: see the Checks.
- The design must confirm this normalization against KS90 §7.5. Other papers fix the constant differently (GPS24b §4.4 fixes it only "using the index"). Only the normalization "stalk on the zero section" is required of the definition.
- Locator: Gui23 §1.4 ((1.4.1)–(1.4.4), Proposition 1.4.1, Definition 1.4.2); GPS24b §4.4 ((4.9), Lemma 4.9, Proposition 4.10); KS90 Proposition 7.5.3, Definition 7.5.4 (uncertified).
- Checks:
  - For `F = k_{[0,∞)}` on `ℝ` and `p = (0, ξ)`, `ξ > 0`: `Λ` is the fibre near `p`, `τ = 0` and `dim(λ₀ ∩ T_pΛ) = 1`. So the shift is `0` and `μ_p(F) = k` in degree `0`.
  - `F = k_ℝ` at `p = (0, 0)`:
    - `φ = −x²/2` gives `RΓ = k[−1]`, `τ = +1` and shift `1`, so `μ_p = k`, the stalk;
    - `φ = +x²/2` gives `RΓ = k`, `τ = −1` and shift `0`, so `μ_p = k` again. The two test functions agree.
  - The microstalk vanishes at `p ∉ SS(F)`.
  - `μ_p(F[1]) = μ_p(F)[1]`.
  - The microstalks at Lagrangian points detect microsupport: `Sh_X(M) ⊆ Sh_{X∪Λ}(M)` is the kernel of the microstalks at the Lagrangian points of `Λ` (GPS24b Proposition 4.10, cited).
- *Needs:* §§9.1–9.3; SymplecticGeometry/CotangentLagrangian §1.2 (Liouville form of `T*M`).

### Layer 10: microsheaves

**§10.1 Sheafification of presheaves of ∞-categories on a space.** (gap at main)
- Definition: for a topological space `T`, a presheaf of ∞-categories `P : Open(T)^op → Cat∞` is a sheaf when `P(U) → lim P(Uᵢ, …)` is an equivalence for every open cover, that is, a `Cat∞`-valued sheaf on the site of opens. Sheafification is the left adjoint of the inclusion of sheaves into presheaves. It exists since `Cat∞` is presentable.
- If InfinityCategoryTheory/InfinityTopoi §8.2.2 (open PR #2270, `𝒞`-valued sheaves on a site) merges first, the sheaf notion is cited from it and only sheafification is stated here.
- Locator: NS20 §6, Remark 6.1; InfinityTopoi §8.2.2 (open PR #2270), which cites SAG Definition 1.3.1.1.
- Checks:
  - The empty cover of `∅` forces every sheaf to take a terminal value on the empty open set.
  - A presheaf that is already a sheaf is unchanged.
  - `U ↦ Sh(U)` is a sheaf of ∞-categories on a manifold (NS20 Remark 6.1). Its stalk in `Cat∞` is not the category of sheaves at the point, while its stalks in `Pr^L` are: NS20 Remark 6.1 states this, and it is why NS20 sheafify in `Cat∞`.
- *Needs:* EnhancedDerivedSheaves E0.5 (`Cat∞`, spaces), E5:presentability.3; InfinityCategoryTheory/InfinityTopoi §8.2 (open PR #2270, optional); Mathlib `TopologicalSpace.Opens`.

**§10.2 The Kashiwara–Schapira stack.** (filed)
- Definition: on `T*M`, `μsh^{pre}(Ω) = Sh(M)/Sh_{T*M ∖ Ω}(M)`, the Verdier quotient by objects microsupported off `Ω`. Restrictions are induced by the inclusions of the kernels. `μsh` is its sheafification in `Cat∞` (§10.1).
- Definition: for `Λ`, `μsh_Λ ⊆ μsh` is the subsheaf of objects microsupported in `Λ`. `μsh` is pulled back from the conic topology, and off the zero section from a sheaf on `S*M` (conic descent).
- Definition: `m_Λ : Sh_Λ(M) → μsh_Λ(Λ)` is the canonical functor.
- The 1-categorical stack of Gui23 Definition 10.1.1 is the homotopy-category shadow. It is not the definition here (Scope, item 7).
- Locator: NS20 §6 (definition of `μsh^{pre}`, `μsh` and `μsh_Λ`); Gui23 §10.1 (Notation 10.0.1, Definition 10.1.1, Remark 10.1.3, Corollary 10.1.6); CKNS Definitions 4.4–4.5.
- Checks:
  - `μsh^{pre}(∅) = Sh(M)/Sh(M) = 0`, and the sheaf value at `∅` is terminal.
  - For `M` a point, `T*M` is a point and `μsh(T*pt) = Mod_k`.
  - If `SS(F) ∩ Ω = ∅`, the image of `F` in `μsh(Ω)` is zero.
  - Restriction from `Ω` to `Ω′` and then to `Ω″` agrees coherently with restriction to `Ω″`. This is part of the presheaf structure.
  - Homs: for `Ω = ℝ_{>0}·p`, `H⁰` of morphisms is `H⁰ μhom(F, G)_p` (Gui23 Theorem 10.1.5, cited; Hyperfunctions §3a.3 supplies `μhom` for `ℂ` and `D⁺` only).
- *Needs:* §§9.1–9.2, 10.1; EnhancedDerivedSheaves E5:presentability.3 (Verdier quotients); Hyperfunctions §3a.3 (`μ_M`, `μhom`, narrower).

**§10.3 Maslov data and microsheaves on contact manifolds.** (filed: polarized version of the Kashiwara–Schapira stack)
- Definition: for a contact manifold `U` with a stable normal polarization `σ` (§5.3), thicken an embedding `U ⊂ S*ℝ^N` along `σ` to get `U^σ`. Then `μsh_{U;σ} := μsh_{U^σ}|_U`, and `μsh_{Λ,σ} ⊆ μsh_{U;σ}` is the subsheaf microsupported in `Λ`.
- Definition (general Maslov data): a `C`-Maslov datum is a null-homotopy of `U → B(U/O) → B² Pic(C)`. `μsh_{U,η}` is defined for each datum `η`.
- Cited facts: independence of the embedding and the dependence only on the Maslov datum (NS20 §§9.1, 10; CKNS Corollary 4.25).
- Locator: NS20 §9.1 (Lemma 9.1, Definitions 9.2 and 9.4, Remark 9.5), §10 (Definitions 10.16, 10.18); CKNS §4.4, Theorem 4.22, Definitions 4.23–4.24.
- Checks:
  - For `U = S*M` with the fibre polarization, `μsh_{S*M,fibres}` agrees with the `μsh` of §10.2 (NS20 Remark 9.5, cited).
  - The datum depends only on the homotopy class of `σ`.
  - A polarization of the contact structure gives a stable normal polarization (NS20 Lemma 9.1).
- *Needs:* §§5.3, 10.2; SymplecticGeometry/ContactGeometry Layers 4–5 (symplectization, isotropic neighbourhoods).

**§10.4 Complex contact manifolds and canonical microsheaves.**
- Definition: a complex contact manifold is a complex manifold `V` of complex dimension `2n − 1` with a holomorphic contact structure. Its symplectization `Ṽ → V` is the `ℂ^×`-bundle of local holomorphic contact forms, an exact complex symplectic manifold. An exact complex symplectic manifold is a complex manifold with a holomorphic 1-form `λ` such that `dλ` is holomorphic symplectic. Its real structure is `Re λ`.
- Definition: the canonical grading/orientation (Maslov) datum of a stable quaternionic, in particular a complex symplectic, bundle is the datum of CKNS Definition 3.8. `μsh_W` is the microsheaf category for that datum (CKNS Corollary 1.2).
- Definition: the complex microstalk `ω_p^{−1}` at a point where the support is a conic complex Lagrangian is CKNS Corollary 1.3. It is well defined up to non-canonical isomorphism.
- Cited fact: the canonicity (CKNS Theorem 1.1).
- Locator: CKNS Definitions 2.1, 2.3, §3 (Definitions 3.5, 3.8, Proposition 3.10), §5.2, Theorem 1.1, Corollaries 1.2–1.3; GS26 §1 (the paragraph on microlocal sheaves), §8.3.
- Checks:
  - `P*X` for a complex manifold `X` is a complex contact manifold, with symplectization `T*X ∖ 0_X`.
  - For `X = ℂ`, `P*ℂ ≅ ℂ`, of complex dimension `1 = 2n − 1` with `n = 1`.
  - The real symplectic form `Re dλ` on `T*X ∖ 0_X` is the real cotangent form of the underlying real manifold, up to the standard identification. The design fixes the factor.
- *Needs:* §10.3; Mathlib complex manifolds (`ModelWithCorners` over `ℂ`); SymplecticGeometry/ContactGeometry (real contact structures).

**§10.5 Perverse microsheaves.** (filed)
- Definition: let `V` be a complex contact manifold of complex dimension `2n − 1`, and fix the standard t-structure on `C = Mod_R` (`R` a commutative ring). Inside `μsh_{Ṽ,ℂ-c}`, the objects whose support is a complex analytic Lagrangian, put:
  - `(·)^{≤0}` = the objects with `ω_p^{−1} F [−n] ∈ C^{≤0}` at every smooth point `p` of the support;
  - `(·)^{≥0}` = the same with `C^{≥0}`.

  Perverse microsheaves `Perv_V` are the objects in both, pushed forward to `V`.
- Definition: the general version uses a `(C, {C^{≤0}, C^{≥0}})`-orientation datum `o` (CKNS Definition 6.16).
- Cited facts, not targets: the pair is a t-structure and `Perv_V` is a sheaf of abelian categories (CKNS Theorems 6.13 and 6.17). Locally, `Perv` is the category of perverse sheaves (CKNS Theorem 6.11 with Definitions 6.7–6.8 and Proposition 6.9).
- Locator: CKNS Definition 1.4, Definitions 6.12, 6.15–6.16, Theorems 6.13 and 6.17, Remarks 6.18–6.21; GS26 §1, §8.3 (usage).
- Checks:
  - The skyscraper `k₀` on `ℂ` is perverse. Its microsupport is `T*₀ℂ`, so it is a nonzero object of `Perv` at the point of `P*ℂ` over `0`. `k_ℂ[1]` has microsupport the zero section and is zero there.
  - `k₀[1]` is not perverse. Its microstalk is that of `k₀` shifted by one, so it fails one of the two degree conditions.
  - A local system on `X` shifted by `dim_ℂ X` is zero in `Perv_{P*X}`: its microsupport is the zero section.
  - Restricting a perverse microsheaf to an open subset of `V` gives a perverse one, since the conditions are pointwise.
  - Consistency check of normalizations: `k₀` must satisfy CKNS Definition 6.8 at its microsupport. This pins the shift between `ω_p^{−1}` and the real microstalk of §9.4.
- *Needs:* §§9.4, 10.2–10.4; EtaleDualityAndPerverseSheaves Layer 2 (abstract hearts and t-structures; its §3.5 is algebraic only and is not needed for the definition).

## Suppliers

All are on main unless marked.

- **DGFloer:** §6.0 (Hamiltonian vector fields, `ι_{X_H} ω = dH`); §6.2 (Liouville domains and completions).
- **SymplecticGeometry/ContactGeometry:** Layer 2 (contact forms, Reeb fields); §3.2 (Darboux); §§4.1, 4.3, 4.4 (symplectization, Liouville collars, contactization); §§5.3, 5.6 (Legendrians, unit conormals); §6.4 (sign adapter); Layers 4–5 (isotropic neighbourhoods).
- **SymplecticGeometry/CotangentLagrangian:** §1.2 (Liouville form); §2.2 (exact Lagrangians, conormals); §2.3 (Lagrangian embeddings); §4.7 (Weinstein neighbourhoods).
- **HeegaardFloer:** §4.1 (almost complex structures); §5.1 (exact strips; narrower); §5.2 (exact Floer cohomology, invariance).
- **FukayaTheory:** FK1.1 (narrower branes); FK2.1, FK2.1a (data); FK9 (continuation, products); Conventions.
- **HamiltonianFloerOperations:** §2.2 (perturbation data).
- **DGAInfinity:** §§2.3–2.4 (`A∞`-categories, functors, bar constructions); §5.2 (twisted complexes); §§7.1–7.3 (DG and `A∞`-quotients).
- **LocalizationOfDGCategories:** §4 (open PR #3788; optional, for a comparison only).
- **MorseTheory:** Morse functions, indices, stable and unstable manifolds.
- **GeometricTopology:** §1.3 (smooth handles, gluing, corner smoothing); §1.3.1 (Morse functions on manifolds with boundary).
- **CerfTheory:** §3.2 (attaching and belt spheres).
- **EnhancedDerivedSheaves:** §0.1; E1.3–E1.4 (enhanced derived categories of sheaves); E0.5 (`Cat∞`); E5:presentability.3 (Verdier quotients).
- **Hyperfunctions:** §§3a.1–3a.3 (conic sheaves, Fourier–Sato, `μ_M`, `μhom`; narrower: `ℂ` and `D⁺`).
- **TopologicalSheafCohomology:** sections with supports, stalks.
- **ComplexComparisonPartII:** §C6.1 (sheaf functors on manifolds).
- **EtaleDualityAndPerverseSheaves:** Layer 2 (abstract hearts).
- **LefschetzPencilsAndVanishingCycles:** algebraic vanishing cycles (comparison only).
- **CharacteristicClasses**, **AlgebraicTopology:** Stiefel–Whitney classes, Eilenberg–MacLane spaces, low-degree cohomology.
- **InfinityCategoryTheory/InfinityTopoi:** §8.2.2 (open PR #2270; optional for §10.1).
- **Tau Ceti** (at the pin):
  - `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`, `TauCeti.IsLiouvilleVectorField`, `TauCeti.IsContactType`, `TauCeti.IsLinearAtInfinity`, `TauCeti.liouvilleRadialCoordinate`, `TauCeti.IsExactLiouvilleEmbedding`;
  - `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianEmbedding`, `TauCeti.SmoothTwoForm.IsNondegenerate.IsExactLagrangianMap`, `TauCeti.IsLegendrianEmbedding`;
  - `TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` (narrower);
  - `TauCeti.TotallyRealLoop.maslovIndex`;
  - `TauCeti.tensorEnrichedCategory`.

  The design checks the exact namespaces of the contact and Legendrian names against the pin, as this triage read only the files' headers.
- **Mathlib:** manifolds with corners; `QuadraticForm` with `sigPos` and `sigNeg`; `TopologicalSpace.Opens`; derived categories; covering maps.

Not suppliers:
- **SymplecticFieldTheory:** contact homology; it shares the contact foundations only.
- **FourManifolds:** its Lefschetz fibrations are topological and 4-dimensional.
- **SpringerResolutionAndCharacteristicCycles:** its "characteristic cycles" are D-module notions.
- **SchemeAndStackFoundations** §1.18: stackification of groupoid stacks only.
- **TriangulatedGenerationAndDecompositionsDictionary** (board, #34611): owns generation; nothing here uses it.
- **EmbeddedContactHomologyDictionary** (board, #34737): shares the word "open book" only.
- **DonaldsonThomasDictionary** (board, #34608): shares the Gunningham–Safronov source. It owns d-critical loci and the DT perverse sheaf, which are different objects.

## Consumers

- Later research roadmaps on the census papers:
  - GPS24b (microlocal Morse theory): Layers 1–6 and 9–10;
  - GPS24a (sectorial descent): Layers 1–8;
  - GS26 (deformation quantization and perverse sheaves): §§10.2–10.5;
  - HS26 (contact Hofer norm): §§1.1–1.2, 2.1, 2.3, 3.5, 4.3.
- Likely later consumers: a roadmap on Nadler–Shende sheaf quantization (§§10.1–10.3); a homological mirror symmetry roadmap (Layers 6–8); TriangulatedGenerationAndDecompositionsDictionary for examples of generation (§§6.6, 8.2).
- No roadmap on main or in an open pull request consumes these sections yet.

## Sources

All texts except KS90 are open arXiv versions, read through the sources service. Locators are to the arXiv versions read. Published versions keep the numbering except where the design finds otherwise (see Risks).

| Key | Work | Used for (locators) |
|---|---|---|
| GPS20 | Ganatra, Pardon, Shende, *Covariantly functorial wrapped Floer theory on Liouville sectors* (Publ. IHÉS 131, 2020; arXiv:1706.03152 v3) | §§2.2–2.4, Examples 2.2–2.3, 2.7, Definitions 2.4, 2.10, 2.14, 2.17, 2.26, 2.33, Lemma 2.5, Remarks 2.1, 2.8, 2.12, 2.16, Lemma 2.11, Examples 2.15, 2.19–2.20, Lemma 2.21, Remark 2.22, Definitions 2.42, 2.45, Proposition 2.25, Example 2.27, Proposition 2.28, §2.7, (2.16)–(2.17), Remarks 2.29–2.30, Lemmas 2.31–2.32; §3.1, Definitions 3.10, 3.17; §3.2, (3.29)–(3.30), Proposition 3.19 (cited); Definitions 3.22, 3.25, Proposition 3.23, Lemmas 3.26–3.27, 3.37; §3.4; Definitions 3.34–3.36; §3.6 |
| GPS24a | Ganatra, Pardon, Shende, *Sectorial descent for wrapped Fukaya categories* (JAMS 37, 2024; arXiv:1809.03427 v4) | §§1.1–1.4, Definitions 1.1, 1.7, Remark 1.2, (1.1)–(1.9), Theorems 1.5, 1.10, 1.13, 1.20 (cited), Corollaries 1.17, 1.27 (cited), footnotes 1, 4, 5, Example 1.23; §§2.1, 2.3–2.5, Definitions 2.8, 2.10–2.11, 2.15, 2.25, 2.31, 2.34, 2.36, 2.38, 2.41, Lemmas 2.2, 2.16, Lemma-Definition 2.28, Remarks 2.32–2.33; Corollary 3.9 (cited); §§5.2–5.3, (5.4)–(5.6), Figures 8–9; §7, Proposition 7.1, Lemmas 7.2–7.3; §§8.1–8.4, (8.12); §8.6, Definition 8.19, Proposition 8.20; §12, Lemmas 12.1, 12.4, Definitions 12.2, 12.14, Remarks 12.3, 12.13, 12.15, Example 12.16 |
| GPS24b | Ganatra, Pardon, Shende, *Microlocal Morse theory of wrapped Fukaya categories* (Ann. of Math. 199, 2024; arXiv:1809.08807 v3) | §4.3, footnote 8; §4.4, (4.9), Lemma 4.9, Proposition 4.10; §5.2; §5.3, Remark 5.2, (5.2)–(5.6) |
| Gui23 | Guillermou, *Sheaves and symplectic geometry of cotangent bundles* (arXiv:1905.07341 v3) | §1 (unbounded categories); §1.2, Definition 1.2.1, Notation 1.2.2, Example 1.2.3; §1.4, (1.4.1)–(1.4.4), Proposition 1.4.1, Definition 1.4.2; §10.1, Notation 10.0.1, Definitions 10.1.1–10.1.2, Remark 10.1.3, Theorem 10.1.5, Corollary 10.1.6 |
| NS20 | Nadler, Shende, *Sheaf quantization in Weinstein symplectic manifolds* (arXiv:2007.10154 v4) | §6, Remark 6.1; §9.1, Lemma 9.1, Definitions 9.2, 9.4, Remark 9.5; §10, Definitions 10.16, 10.18 |
| CKNS | Côté, Kuo, Nadler, Shende, *Perverse microsheaves* (Compositio Math. 162, 2026; arXiv:2209.12998 v4) | Theorem 1.1, Corollaries 1.2–1.3, Definition 1.4; Definitions 2.1, 2.3; §3, Definitions 3.5, 3.8, Proposition 3.10; §4.4, Definitions 4.4–4.5, Theorem 4.22, Definitions 4.23–4.24, Corollary 4.25; §5.2; Definitions 6.7–6.8, Proposition 6.9, Theorem 6.11, Definitions 6.12, 6.15–6.16, Theorems 6.13, 6.17, Remarks 6.18–6.21 |
| GS26 | Gunningham, Safronov, *Deformation quantization and perverse sheaves* (Duke Math. J. 175, 2026; arXiv:2312.07595 v3) | §1 (microlocal sheaves paragraph); §8.3 (usage of `μsh` and `Perv`) |
| HS26 | Hedicke, Shelukhin, *Non-orderability and the contact Hofer norm* (Duke Math. J. 175, 2026; arXiv:2411.19887 v2) | §1 (stabilizations, subcritical `W × ℂ`); §2.3 (Liouville and Weinstein manifolds, skeleton, ideal boundary); §2.4 (open books); §3.8 (the skeleton of a 1-stabilization) |
| Eli18 | Eliashberg, *Weinstein manifolds revisited* (Proc. Sympos. Pure Math. 99, 2018; arXiv:1707.03442 v2) | §1 ((L1)–(L2), core); §2 (Weinstein hypersurfaces) |
| GiP17 | Giroux, Pardon, *Existence of Lefschetz fibrations on Stein and Weinstein domains* (Geom. Topol. 21, 2017; arXiv:1411.6176 v3) | Definitions 1.4, 1.8–1.9; §6.2, Definitions 6.3–6.4; Lemma 6.6 |
| Sei00 | Seidel, *Graded Lagrangian submanifolds* (Bull. SMF 128, 2000; arXiv:math/9903049 v2) | §2b, Lemmas 2.2–2.3, Example 2.10 |
| Sei01 | Seidel, *Vanishing cycles and mutation* (European Congress of Mathematics 2000, Vol. II; arXiv:math/0007115 v3) | §(2a)–(2b), Definition 2.1; §(5b); §6 |
| Syl19 | Sylvan, *On partially wrapped Fukaya categories* (J. Topol. 12, 2019; arXiv:1604.02540 v3) | Definitions 2.3, 2.5, 2.9 (stops and pumpkin domains, the rival model) |
| AS10 | Abouzaid, Seidel, *An open string analogue of Viterbo functoriality* (Geom. Topol. 14, 2010; arXiv:0712.3177 v2) | §1 and §3 (wrapped Floer cohomology through Hamiltonians linear at infinity; rival model) |
| Lyu15 | Lyubashenko, *A∞-morphisms with several entries* (Theory Appl. Categ. 30, 2015; arXiv:1205.6072 v1) | §0.2, §0.25 ((0.10)), §2.6 |
| KS90 | Kashiwara, Schapira, *Sheaves on manifolds* (Grundlehren 292, Springer, 1990), paywalled, **uncertified** | Definition 5.1.2; §7.5, Proposition 7.5.3, Definition 7.5.4; §A.3; Definition 10.3.7. These locators are as quoted by Gui23 (Definition 1.2.1, Proposition 1.4.1, Definition 1.4.2) and CKNS (Definition 6.7); the text was not read. |

No needed text is missing, so there is no `needs-references.toml`. KS90 is cited by locator only. Cieliebak–Eliashberg's book and Seidel's book on Fukaya categories and Picard–Lefschetz theory are not cited: the open sources above cover every definition used. The design may add them if it cites them.

## Risks

- **Floer foundations far above the library.** Tau Ceti has no moduli spaces of holomorphic discs with boundary on noncompact Lagrangians, no `A∞`-operations from them, and no Fukaya categories.
  - §§6.2–6.7, 7.2 and 8.2 are README targets only. Their Checks are statements about objects and directions, plus cited comparisons.
  - The design must not promise a construction theorem. That the operations exist (transversality, compactness, the maximum principle near `∂X`) is a cited theorem (GPS20 Proposition 3.19; GPS24a §2.5).
- **Sign conventions** (see Scope).
  - Hamiltonian vector fields: GPS and FukayaTheory use `ω(X_H, ·) = −dH`; Tau Ceti and DGFloer use `ι_{X_H} ω = dH`.
  - ContactGeometry uses `ω = −dλ`.
  - The inertia index flips sign with `σ`. The Checks of §9.3 and §9.4 pin it for `ω = dλ`.
  - Positivity of isotopies depends on the co-orientation of `∂∞X`, which `λ` induces.
- **Microstalk normalization.** §9.4 gives one normalization, computed by this triage; KS90 §7.5 was not read. CKNS's complex microstalk (§10.4) has its own normalization. The Check of §10.5 on `k₀` ties them together, and the design must verify both against the sources.
- **Missing categorical carriers.**
  - Mathlib has no ∞-categories of sheaves with Verdier quotients, so Layers 9–10 rest on EnhancedDerivedSheaves.
  - §10.1 rests on `Cat∞`-valued sheaves; InfinityTopoi §8.2.2 is at open PR #2270.
  - `A∞`-functors with two entries (§7.1) are new.
  - §§9.1–9.2, 10.1–10.5 are README targets unless EnhancedDerivedSheaves' pinned carriers allow `RΓ_Z` and stalks.
- **Open-PR suppliers.** LocalizationOfDGCategories (PR #3788) and InfinityTopoi (PR #2270) are optional. Neither is in `merge-order/ORDER.txt`. If neither merges, §6.5 uses DGAInfinity §7.3 and §10.1 states the sheaf condition itself.
- **Lean carriers (proposal for the design).**
  - Statable at the pins:
    - §1.1 (Liouville manifold as `∃ X₀, TauCeti.IsLiouvilleCompletion ω λ X₀`);
    - §1.3 (homogeneous linearity: a predicate on a function and the Liouville field);
    - §1.5 (mostly Lagrangian, with countable images of smooth maps from lower-dimensional manifolds);
    - §3.1 (the sector predicate, if the characteristic foliation of `∂X` can be phrased through `ModelWithCorners.boundary` and the kernel of `ω` restricted to it);
    - §3.3 (inclusions);
    - §9.3 (the inertia index on `ℝ²ⁿ` with Mathlib's `sigPos − sigNeg`, and its Checks).
  - The ideal contact boundary has no carrier. A stop can be stated as a `Z`-invariant closed subset of the complement of a compact set, which avoids constructing `∂∞X`.
  - Everything in Layers 6–8 and 10 is README-only.
- **Published versus arXiv numbering.**
  - GPS20 (Publ. IHÉS 2020), GPS24a (JAMS 2024), GPS24b (Annals 2024), CKNS (Compositio 2026), GS26 and HS26 (Duke 2026) were read in their arXiv versions. The design checks the numbering against the published versions.
  - Gui23 and NS20 were read on arXiv only.
- **Scope pressure.** The census asks for 21 definitions. The no-gaps rule adds about a dozen foundational sections (Layers 1, 2 and 5, §§3.2, 3.5, 6.1–6.2, 7.1, 9.3, 10.1, 10.3–10.4). If the design finds a section with no consumer among the census papers, it may turn that section into a cited remark.
