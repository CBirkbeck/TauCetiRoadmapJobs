Verdict: design
Name: EmbeddedContactHomologyDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It covers the definitions that research papers on embedded contact homology (ECH) and periodic Floer homology (PFH) need to state their main theorems. Each definition comes with basic facts and Checks that show it is the intended notion. The roadmap states no research theorem. Transversality, `∂² = 0`, the index inequality, the partition conditions, invariance, and the isomorphisms with monopole and Heegaard Floer homology are cited remarks, never targets. A later research roadmap cites these sections for its definitions.

**One setting for both theories.** ECH (contact forms) and PFH (mapping tori of area-preserving surface maps) are both built on a closed oriented three-manifold with a *stable Hamiltonian structure*. Hutchings sets up the ECH index in exactly this generality (Hut09 §1.2.5 and §2; CGHS §3.1, Remark 3.4). So orbit sets, relative classes, trivializations, braids, `c_τ`, `Q_τ`, the ECH index, currents and the action filtration are each stated **once**, for stable Hamiltonian structures. The contact case and the mapping-torus case are Checks. The filed text states each notion twice, "in a contact three-manifold or mapping torus".

**Proposed layers.** The numbering is a proposal for the design.

- Layer 1, stable Hamiltonian three-manifolds, orbits and relative classes: §1.1 stable Hamiltonian structures; §1.2 Reeb orbits and their types; §1.3 orbit sets; §1.4 symplectic cobordisms and admissible almost complex structures; §1.5 relative second homology classes.
- Layer 2, trivializations and braids: §2.1 trivializations over orbits and the ECH Conley–Zehnder index; §2.2 braids around an orbit, writhe and linking number; §2.3 admissible representatives and their asymptotic writhe.
- Layer 3, relative intersection theory and the ECH index: §3.1 the relative first Chern number; §3.2 the relative intersection pairing; §3.3 the ECH index.
- Layer 4, currents: §4.1 pseudoholomorphic curves and currents with orbit-set ends.
- Layer 5, chain complexes: §5.1 the ECH chain complex; §5.2 the U-map; §5.3 periodic Floer homology.
- Layer 6, contact class and hat version: §6.1 the ECH contact invariant; §6.2 hat ECH and the hat contact class.
- Layer 7, Morse–Bott tori: §7.1 Morse–Bott tori and their sign; §7.2 complexes with a negative Morse–Bott boundary torus.
- Layer 8, action: §8.1 the action of generators, filtered homology and spectral invariants.

How the layers depend on each other:
- Layer 2 needs Layer 1.
- Layer 3 needs Layers 1–2.
- Layer 4 needs Layer 1 and §3.3.
- Layer 5 needs Layers 3–4.
- Layer 6 needs §§5.1–5.2.
- Layer 7 needs §1.2, §3.3 and Layer 5.
- Layer 8 needs §1.5 and Layer 5.

**Changes to the filed scope.**

1. **Stable Hamiltonian generality** (see above). The filed entries become instances:
   - contact form `λ` ↦ the structure `(λ, dλ)`;
   - mapping torus `Y_φ` ↦ the structure `(dt, ω_φ)`.

   Hut09 Definitions 2.1, 2.4–2.6, 2.11–2.15 and 4.1–4.3 are stated in this generality.
2. **Missing notions get their own sections.** The filed rule says "No gaps", so each of these is stated here, before its first use:
   - **Stable Hamiltonian structures (§1.1).** Tau Ceti's `TauCeti.SmoothForm.IsStableHamiltonian` lacks the orientation condition `λ ∧ ω > 0`. §1.1 adds it.
   - **Symplectic cobordisms between stable Hamiltonian ends, and admissible `J` (§1.4).** The filed text calls the cobordism a "planned unit". It is planned nowhere: no roadmap on main, in an open pull request or on the board states it. SymplecticFieldTheory's Conventions state the narrower exact cobordism between contact ends.
   - **Braids in a solid torus around an orbit (§2.2).** GeometricTopology §4.1 and §4.2 treat links and closed braids in `S³` only.
   - **Admissible representatives (§2.3).**
   - **The relative first Chern number (§3.1).** CharacteristicClasses has Euler classes and transverse zero counts (C2.2–C2.3) but no relative Chern number with boundary trivializations. Tau Ceti has only the cylinder case, `TauCeti.cylinderClutchingNumber`.
   - **Currents with Reeb ends in a stable Hamiltonian symplectization (§4.1).** Two existing sections are narrower:
     - SymplecticFieldTheory §§1.2–1.4: punctured maps, contact ends only;
     - TaubesGromov §1.1: closed configurations.

     The filed "Asymptotic end of a punctured pseudoholomorphic curve" is not a separate unit. It is SymplecticFieldTheory §1.3 in the contact case, and §4.1 states it for stable Hamiltonian ends.
3. **Conley–Zehnder normalization.** HeegaardFloer §3.4 owns the Conley–Zehnder index, normalized so that `CZ = −μ_RS`. Under that convention a small positive rotation has index `−1`. Tau Ceti's `GLSymplectic.conleyZehnderIndex` uses the same convention.

   ECH uses the opposite sign: `CZ_τ(γ^k) = 2⌊kθ⌋ + 1` for an elliptic orbit (HutLN (3.2); Hut09 (2.3)).

   §2.1 therefore defines `μ_τ := −CZ^{HF}_τ`. A Check pins the sign: for the irrational ellipsoid, `I(γ₁, ∅) = 2`, while the unadapted library sign gives `0`.
4. **The PFH energy statement is corrected** (the checker's note in the filed text). Monotonicity does not make the energy a function of the index and `Γ` alone. For fixed ends `α, β`, any two classes `Z, Z′ ∈ H₂(Y_φ, α, β)` with `I(Z) = I(Z′)` have the same `ω_φ`-area. Equivalently, `∫_Z ω_φ = κ I(α, β, Z) + c(α, β)`, with a constant depending on the ends. This is what makes the counts finite (HS05 §2, "The chain complex", by (7) and (8); LT12 §1.1, the consequence of monotonicity stated before Theorem 1.2).
5. **The Morse–Bott torus has no supplier.** The filed text cites "HeegaardFloer 7.2 (Morse–Bott periodic data of stable Hamiltonian structures)". HeegaardFloer §7.2 is in fact varying-domain compactness. HeegaardFloer §1.7 is Morse–Bott theory for *functions* (Bott complexes and cascades).

   §7.1 therefore defines Morse–Bott tori of a stable Hamiltonian field. Its sign follows CGH0 Definition 4.1.1.

   §7.2 defines the boundary-torus complexes by the nondegenerate perturbation near the torus (CGH1 §3.7; HS06 §11.2.3). This route does not use holomorphic cascades. Cascades are left out: none of the census papers needs them to state a main theorem.
6. **Hat ECH is defined once.** The filed ECH, U-map and hat entries each define it. Here it is §6.2 only, with the cone convention of CGH3 §6.1.
7. **Action filtration in stable Hamiltonian generality.** The filed entry is for PFH only. §8.1 defines the twisted action `∫_Z ω` of a generator `(α, Z)` for any stable Hamiltonian structure. Two instances:
   - filtered ECH: for a contact form, the twisted action descends to `A(α) = Σ m_i ∫_{α_i} λ` (HutLN §1.4 item 3);
   - filtered twisted PFH (CGHS §3.3).

   The PFH spectral invariants of CGHS are included, because CGHS's main theorems (Theorems 1.10–1.11) are stated with them.
8. **Dropped from the filed text.**
   - The sentence "in the page mapping-torus model of an open book the corresponding generator is `e^{2g}`". It is a theorem: CGH1 Theorem 6.2.4 and Lemma 6.2.3, via the chain map `Φ`. §6.1 keeps it as a cited remark.
   - The planned unit "Contact structure supported by an open book". No definition here needs it. CGH's main theorems (CGH1 Theorem 1.2.1; CGH3 Theorem 1.0.1) are stated without open books.
   - ECH capacities (HutLN §1.5). Not filed, and not needed by the census papers.

**Boundaries.**
- *Owned elsewhere and cited, not restated:*
  - punctured maps, energy and buildings for contact ends: SymplecticFieldTheory §§1.2–1.4;
  - the Conley–Zehnder index: HeegaardFloer §3.4;
  - simple maps, positivity of intersections and adjunction in dimension four: HeegaardFloer §§4.6b, 4.6e;
  - closed Taubes configurations: TaubesGromov §1.1;
  - Reeb fields and the symplectization: ContactGeometry Layer 2 and §4.1;
  - mapping tori as bundles over the circle: SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3;
  - linking numbers and diagram writhe: GeometricTopology §4.1, §4.5.4;
  - intersection pairings of closed manifolds: AlgebraicTopology §§6.4–6.5;
  - completed group rings: MorseNovikov Layer 1.
- *Not stated anywhere in this roadmap* (cited theorems only):
  - transversality, compactness and `∂² = 0` (HT07; HutLN §§5.3–5.4);
  - invariance (Taubes; LT12 Theorem 1.2 and Corollary 1.3);
  - HF = ECH (CGH1 Theorem 1.2.1; CGH2 Theorems 1.0.1–1.0.2; CGH3 Theorem 1.0.1);
  - the index inequality and partition conditions (HutLN (3.8)–(3.9), §3.9);
  - the Calabi property (CGHS Theorem 1.11).

## Final targets

Every section has a statement in this roadmap's own words, a *Needs* line, locators and Checks. Locators are to the arXiv versions read (see Sources).

### Layer 1: stable Hamiltonian three-manifolds, orbits and relative classes

**§1.1 Stable Hamiltonian structures on oriented three-manifolds.**
- Setting: `Y` is a closed oriented three-manifold.
- Definition: a stable Hamiltonian structure is a pair `(λ, ω)` with:
  - `λ` a 1-form and `ω` a closed 2-form;
  - `λ ∧ ω > 0` for the given orientation;
  - `ker ω ⊆ ker dλ`.

  This is Tau Ceti's `TauCeti.SmoothForm.IsStableHamiltonian` plus the orientation condition.
- Definition: the plane field `ξ = ker λ`, oriented by `ω`.
- Definition: the Reeb field `R`, characterized by `λ(R) = 1` and `ι_R ω = 0`. This is Tau Ceti's `TauCeti.SmoothForm.characteristicVectorField`.
- Facts: `R` is transverse to `ξ`; `ω|ξ` is nondegenerate; the flow of `R` preserves `λ` and `ω`.
- Locator: Hut09 Definition 2.1; CGHS §3.1.
- Checks:
  - A contact form `λ` (`λ ∧ dλ > 0`) gives `(λ, dλ)`. Its `R` is the usual Reeb field (Tau Ceti `TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`; Hut09 Example 2.2).
  - For an area-preserving `φ` of a closed surface `(Σ, ω_Σ)`, the mapping torus `Y_φ` (Tau Ceti `TauCeti.SmoothMappingTorus`) carries `(dt, ω_φ)` with `ω_φ = TauCeti.SmoothMappingTorus.fiberForm`. Here `R = ∂_t` and `ξ` is the vertical tangent bundle `V` (Hut09 Example 2.3; CGHS Example 3.2).
  - Reversing the orientation of `Y` makes `λ ∧ ω < 0`. So `(λ, dλ)` is a stable Hamiltonian structure for `Y` but not for `−Y`. Tau Ceti's predicate alone cannot tell them apart.
- *Needs:* Tau Ceti `TauCeti.SmoothForm.IsStableHamiltonian`, `TauCeti.SmoothForm.characteristicVectorField`, `TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`, `TauCeti.SmoothMappingTorus`, `TauCeti.SmoothMappingTorus.fiberForm`; ContactGeometry Layer 2 (Reeb fields).

**§1.2 Reeb orbits, return maps and their types.**
- Definition: a Reeb orbit is a closed orbit of the flow of `R`, up to rotation of the parameter. It has a period, a multiplicity and iterates. Every orbit is the `m`-fold iterate of a unique embedded orbit.

  Carrier: Tau Ceti `Flow.ClosedOrbit`, `Flow.ClosedOrbit.multiplicity`, `Flow.ClosedOrbit.iterate`, `Flow.ClosedOrbit.IsPrimitive` and `Flow.ClosedOrbit.equivPrimitiveProdPNat`. The flows are:
  - `TauCeti.SmoothForm.IsContactForm.reebFlow` for a contact form;
  - `TauCeti.SmoothMappingTorus.flow` for a mapping torus.
- Definition: the linearized return map `P_γ` on `(ξ, ω)`. Its eigenvalues do not depend on the base point.
- Definition: `γ` is nondegenerate when `1` is not an eigenvalue of `P_γ`. The structure is nondegenerate when every orbit is. A mapping torus is `d`-nondegenerate when every periodic orbit of period at most `d` is.
- Definition: a nondegenerate orbit is:
  - elliptic, when the eigenvalues lie on the unit circle;
  - positive hyperbolic, when they are real and positive;
  - negative hyperbolic, when they are real and negative.
- Definition: the Lefschetz sign `ε(γ) = sign det(1 − P_γ)`. It is `−1` exactly for positive hyperbolic orbits.
- Locator: Hut09 §2.2; HutLN §1.3; Hut02 §1.2; CGHS §3.2 (d-nondegeneracy).
- Checks:
  - For the irrational ellipsoid `∂E(a, b)` (`a/b ∉ ℚ`) there are exactly two embedded orbits `γ₁, γ₂`. Both are elliptic, of actions `a` and `b` (HutLN Example 1.8).
  - For a mapping torus, embedded Reeb orbits correspond to periodic orbits of `φ`. The period of the orbit is its intersection number with a fibre (Hut02 §1.2; LT12 §1.1).
  - Nondegeneracy of `γ` does not imply nondegeneracy of `γ²`: a rotation by `π` is nondegenerate, and its square is the identity. This is why nondegeneracy is imposed on all iterates (compare SymplecticFieldTheory §0.1, Checks).
- *Needs:* §1.1; Tau Ceti `Flow.ClosedOrbit`, `TauCeti.SmoothForm.IsContactForm.reebFlow`, `TauCeti.SmoothForm.IsContactForm.IsNondegenerateOrbit`, `TauCeti.SmoothForm.IsContactForm.periodicLinearizedReturn`, `TauCeti.SmoothMappingTorus.flow`; SymplecticFieldTheory §0.1 (contact case, narrower); HeegaardFloer §2.8 (return germs of closed orbits of vector fields).

**§1.3 Orbit sets.**
- Definition: an orbit set is a finite set `α = {(α_i, m_i)}` of distinct embedded Reeb orbits `α_i` with positive multiplicities `m_i`. Equivalently, a finitely supported function from embedded orbits to `ℕ`.
- Definition: its homology class is `[α] = Σ m_i [α_i] ∈ H₁(Y)`.
- Definition: `α` is admissible when `m_i = 1` for every hyperbolic `α_i`.
- Definition: for a mapping torus, the degree of `α` is `[α] · [fibre] = Σ m_i p_i`, where `p_i` is the period.
- Locator: Hut09 Definition 2.4; HutLN §1.3; Hut02 Definition 1.1; HS06 Definition 11.6.
- Checks:
  - The empty orbit set `∅` is admissible, of class `0` (and of degree `0`).
  - `{(h, 2)}`, with `h` hyperbolic, is an orbit set but not admissible.
  - For the irrational ellipsoid, the admissible orbit sets are `γ₁^{m₁} γ₂^{m₂}` with `m₁, m₂ ≥ 0`, all of class `0`, since `H₁(S³) = 0`.
  - A degree-`d` orbit set involves only periodic orbits of period at most `d`. So `d`-nondegeneracy suffices for the orbit sets of degree `d`.
- *Needs:* §1.2; Tau Ceti `TauCeti.HurewiczOne.loopClass`, `AddCircle.fundamentalClass` (the class of an orbit); Mathlib singular homology.

**§1.4 Symplectic cobordisms and admissible almost complex structures.**
- Definition: a symplectic cobordism from `(Y₊, λ₊, ω₊)` to `(Y₋, λ₋, ω₋)` is:
  - a compact symplectic four-manifold `(X̄, ω)` with `∂X̄ = Y₊ ⊔ −Y₋` and `ω|Y± = ω±`;
  - completed by the ends `[0, ∞) × Y₊` and `(−∞, 0] × Y₋`.
- Definition: the symplectization `ℝ × Y` is the case `X̄ = ∅`. Two instances:
  - for a contact form, with `d(e^s λ)`, which is `d` of Tau Ceti's `TauCeti.SmoothForm.symplectization λ`;
  - for a mapping torus, with `ds ∧ dt + ω_φ`.
- Definition: an almost complex structure `J` is admissible when:
  - on the ends it is `s`-invariant;
  - it sends `∂_s` to `R`;
  - it preserves `ξ` with `ω(v, Jv) > 0` for nonzero `v ∈ ξ`;
  - on `X̄` it is tamed by `ω`.
- Locator: Hut09 Definitions 4.1–4.2; CGHS §3.1 (admissible `J`); HT07 Definition 1.1; HS05 §2 (admissible `J` for mapping tori); CGH1 Definition 3.2.1.
- Checks:
  - In `ℝ × Y` with the contact symplectization, an admissible `J` makes `ℝ × γ` `J`-holomorphic for every Reeb orbit `γ`, because `J∂_s = R`.
  - For `ℝ × Y_φ`, each fibre `{(s, t)} × Σ` is a closed `J`-holomorphic curve, because `J` preserves `V`. In the contact case closed curves do not exist (exactness).
  - The empty core `X̄ = ∅` is allowed only when the two ends are the same stable Hamiltonian manifold (Hut09 Definition 4.1). The result is the symplectization, not a cobordism between different ends.
  - The sign of the contact symplectization matches ContactGeometry §4.1 through its stated adapter (`ω = dθ = −dλ` there).
- *Needs:* §1.1; ContactGeometry §4.1; Tau Ceti `TauCeti.SmoothForm.symplectization`, `TauCeti.SmoothMappingTorus.suspensionForm` (the four-dimensional suspension, a related carrier); SymplecticFieldTheory Conventions (exact cobordisms between contact ends, narrower); HeegaardFloer §4.1 (almost complex structures, taming).

**§1.5 Relative second homology classes between orbit sets.**
- Definition: for orbit sets `α, β` in `Y` with `[α] = [β]`, `H₂(Y, α, β)` is the set of 2-chains `Z` with `∂Z = Σ m_i α_i − Σ n_j β_j`, modulo boundaries of 3-chains. It is an affine space over `H₂(Y)`.
- Definition: concatenation `H₂(Y, α, β) × H₂(Y, β, δ) → H₂(Y, α, δ)`.
- Definition: in a cobordism `X`, `H₂(X, α₊, α₋)` is defined in the same way, as an affine space over `H₂(X)`. For `ℝ × Y` it is identified with `H₂(Y, α, β)` by projection.
- Definition (reference classes): fix a reference 1-cycle `γ₀` in a class `Γ`. Then `H₂(Y, α, γ₀)` is defined for every `α` of class `Γ`. This gives the generators `(α, Z)` of the twisted complexes in §5.3 and §8.1.
- Locator: Hut09 Definition 2.5 and §4.2; HutLN §3.1; Hut02 §1.4; HS06 Definition 11.8 (reference cycle); CGHS §3.3.
- Checks:
  - For `Y = S³`, `H₂(Y) = 0`, so `H₂(Y, α, ∅)` has exactly one element for every orbit set `α`.
  - The trivial cylinder over `α` gives the zero element of `H₂(Y, α, α)`. Concatenation with it is the identity.
  - For `S² × S¹` (every `Y_φ` with `φ` on `S²`), `H₂(Y) = ℤ[S²]`. Adding `[S²]` changes the class but not its ends.
- *Needs:* §1.3; AlgebraicTopology Layer 2 (relative singular chains); Mathlib singular homology.

### Layer 2: trivializations and braids

**§2.1 Trivializations over orbits and the ECH Conley–Zehnder index.**
- Definition: `T(γ)` is the set of homotopy classes of symplectic trivializations of `γ*ξ`. It is an affine space over `ℤ`, with Hut09's difference convention (2.1).
- Definition: `μ_τ(γ^k)` is the Conley–Zehnder index of the linearized flow along `γ^k`, read in `τ`, in the **ECH normalization**. Explicitly:
  - hyperbolic `γ`: `μ_τ(γ^k) = kn`, where the eigendirections rotate by `nπ`;
  - elliptic `γ` with monodromy angle `θ`: `μ_τ(γ^k) = 2⌊kθ⌋ + 1`.
- Definition: in terms of the library, `μ_τ = −CZ^{HF}_τ`. Here `CZ^{HF}` is HeegaardFloer §3.4's index, which is Tau Ceti's `TauCeti.SmoothTwoForm.frameConleyZehnderIndex` along the orbit.
- Facts:
  - Change of trivialization: `μ_τ(γ^k) − μ_{τ′}(γ^k) = 2k(τ′ − τ)` (Hut09 (2.4)).
  - Parity: `μ_τ(γ)` is even exactly for positive hyperbolic `γ`.
- Locator: Hut09 §2.3 and (2.1)–(2.4), footnote 5; HutLN §3.2 and (3.2); Hut02 Proposition 2.1.
- Checks:
  - Ellipsoid, standard trivialization: `μ_τ(γ₁^k) = 2⌊ka/b⌋ + 1`. For `a < b`, `μ_τ(γ₁) = 1`. The library index of the same path is `−1` (HeegaardFloer §3.4: a small positive rotation has `CZ = −1`).
  - Changing `τ` by one unit shifts `Σ_{k=1}^{m} μ_τ(γ^k)` by `m(m + 1)` (Hut09 (2.12)).
  - **Convention trap.** Hut02 states the opposite difference convention for `T(γ)` (Hut02 §2.1). Hut09 footnote 5 records the discrepancy. The design fixes Hut09's convention and adds a Check reproducing (2.6), (2.11) and (2.12) with one sign.
- *Needs:* §1.2; HeegaardFloer §3.4; Tau Ceti `TauCeti.SmoothTwoForm.frameConleyZehnderIndex`, `TauCeti.GLSymplectic.conleyZehnderIndex`, `TauCeti.SymplecticForm.conleyZehnderIndex`.

**§2.2 Braids around an orbit: writhe and linking number.**
- Definition: a braid around an embedded orbit `γ` with `m` strands is an oriented link `ζ` in a tubular neighbourhood `N` of `γ`. Its projection to `γ` must be an orientation-preserving degree-`m` submersion.
- Definition: `τ` identifies `N` with `S¹ × D²`, which is embedded in `ℝ³` by Hut09's explicit map.
- Definition: the writhe `w_τ(ζ)` is the signed crossing count of the projection, **with counterclockwise twists counted positively**. This is opposite to the usual knot-theory convention for the annulus projection (HutLN §3.3).
- Definition: the linking number `ℓ_τ(ζ₁, ζ₂)` of disjoint braids.
- Locator: Hut09 Definitions 2.7–2.10 and (2.7)–(2.9); Hut02 §3.1 and (11); HutLN §3.3.
- Checks:
  - The trivial braid of `m` parallel `τ`-constant push-offs has writhe `0`, and so does a single strand.
  - Changing `τ` by `k` units changes the writhe of an `m`-strand braid by `k·m(m − 1)` up to the sign fixed in §2.1 (Hut09 (2.7)), and changes `ℓ_τ` by `k·m₁m₂` (Hut09 (2.8)).
  - A two-strand braid with one positive half twist has writhe `+1`. The full twist has writhe `+2`.
  - `w_τ(ζ₁ ∪ ζ₂) = w_τ(ζ₁) + w_τ(ζ₂) + 2ℓ_τ(ζ₁, ζ₂)` (Hut09 (2.9)).
  - Comparison with GeometricTopology §4.5.4 (diagram writhe) and §4.1 (linking number): the closure in `ℝ³` of the positive half twist has the knot-theory writhe of the sign the design pins. This Check fixes the relation between the two conventions.
- *Needs:* §2.1; GeometricTopology §4.1 (linking numbers), §4.2 (braids and closures), §4.5.4 (writhe of diagrams); Tau Ceti `TauCeti.OrientedPDCode.writhe` (diagram writhe).

**§2.3 Admissible representatives and their asymptotic writhe.**
- Definition: an admissible representative of `Z ∈ H₂(Y, α, β)` is a map `f : S → [−1, 1] × Y` from a compact oriented surface such that:
  - `f` is an embedding on the interior and transverse to `{±1} × Y`;
  - its boundary covers `{1} × α_i` positively with total multiplicity `m_i`, and `{−1} × β_j` negatively with total multiplicity `n_j`;
  - its projection represents `Z`.
- Definition: near `s = ±1` the slices `S ∩ ({±(1 − ε)} × Y)` are braids `ζ_i^±` around the orbits.
- Definition: the asymptotic writhe is `w_τ(S) = Σ_i w_τ(ζ_i^+) − Σ_j w_τ(ζ_j^−)`.
- Definition: the cobordism version, in `X` with orbit-set ends, is the same.
- Definition (`τ`-representative): every end braid consists of `τ`-trivial parallel strands.
- Locator: Hut09 Definition 2.11; Hut02 Definitions 2.2–2.3 and §3.1 (total writhe); HutLN §3.3 (the writhe of the ends of a curve).
- Checks:
  - Every class has an admissible representative (Hut09 after Definition 2.11).
  - For the trivial cylinder `[−1, 1] × γ` over an embedded orbit, `w_τ = 0`.
  - A `τ`-representative has `w_τ(S) = 0`.
- *Needs:* §§1.5, 2.2.

### Layer 3: relative intersection theory and the ECH index

**§3.1 The relative first Chern number.**
- Definition: `c_τ(Z)` is the signed zero count of a generic section of `f*ξ` over a representative `f : S → Y` of `Z`. The section must be nonvanishing on `∂S`, with winding number `0` relative to `τ`.
- Definition (cobordisms): use `∧²_ℂ TX` with the boundary trivialization induced by `τ` and `(∂_s, R) ↦ (1, i)`.
- Facts:
  - `c_τ(Z)` depends only on `α, β, Z, τ`.
  - `c_τ(Z) − c_τ(Z′) = ⟨c₁(ξ), Z − Z′⟩`.
  - Its change under `τ` is given by Hut09 (2.6).
- Locator: Hut09 Definition 2.6, (2.5)–(2.6) and §4.2; HutLN §3.2 and Exercise 3.2; Hut02 §2.2.
- Checks:
  - Trivial cylinder over `α`, with `τ` along it: `c_τ = 0`.
  - Ellipsoid, standard `τ`: `c_τ(γ₁^{m₁} γ₂^{m₂}) = m₁ + m₂` (HutLN Exercise 3.10).
  - Mapping torus, fibre class: `c_τ([Σ]) = ⟨c₁(V), [Σ]⟩ = χ(Σ)`.
  - On a cylinder `c_τ` agrees with Tau Ceti's `TauCeti.cylinderClutchingNumber`. Its change of trivialization is `TauCeti.SmoothTwoForm.two_mul_cylinderClutchingNumber_add_frameConleyZehnderIndex_sub_eq` (with the sign of §2.1).
- *Needs:* §§1.5, 2.1; CharacteristicClasses C2.2–C2.3 (Euler classes, transverse zero counts); Tau Ceti `TauCeti.cylinderClutchingNumber`, `TauCeti.SmoothMappingTorus.verticalTorusChernNumber`.

**§3.2 The relative intersection pairing.**
- Definition: for `Z ∈ H₂(Y, α, β)` and `Z′ ∈ H₂(Y, α′, β′)`,

  `Q_τ(Z, Z′) = #(interior intersections of S and S′) − ℓ_τ(S, S′)`,

  for admissible representatives with transverse interiors that are disjoint near the boundary. Here `ℓ_τ(S, S′)` is the signed sum of the linking numbers of their end braids.
- Definition: `Q_τ(Z) = Q_τ(Z, Z)`.
- Equivalent form: for an admissible representative `S` with normal bundle `N_S`,

  `Q_τ(Z) = c₁(N_S, τ) − w_τ(S)`.

  Here `c₁(N_S, τ)` is the zero count of a normal section that is `τ`-trivial at the ends.
- Definition (cobordism): the cobordism version (Hut09 §4.2).
- Definition (variant with Lagrangian boundary and chord ends): as in CGH's cobordism `W₊`. The pushoff equals `J₊τ` along the Lagrangian part of the boundary, and only the orbit ends contribute writhe.
- Locator:
  - Hut09 Definitions 2.11–2.12, (2.10)–(2.11) and §4.2;
  - Hut02 Definition 2.4, Lemma 2.5 and Proposition 3.1(b) (13), which is the equivalent form;
  - HutLN §3.3;
  - variant: CGH1 Definitions 4.5.1–4.5.2 and 5.6.1–5.6.2, Lemma 5.6.3.
- Checks:
  - Trivial cylinder `[−1, 1] × γ` over an embedded orbit: `c₁(N, τ) = 0` and `w_τ = 0`, so `Q_τ = 0`.
  - `Q_τ(Z + A) = Q_τ(Z) + 2Γ · A` for `A ∈ H₂(Y)`, where `Γ = [α]` (Hut09 (2.10)).
  - In `ℝ × Y` a closed class `A ∈ H₂(Y)` (ends `∅, ∅`) has `Q_τ(A) = 0`. In a cobordism with empty ends (a closed four-manifold) `Q(A)` is the ordinary self-intersection `A · A` of AlgebraicTopology §6.5. This is the closed case TaubesGromov uses.
  - Ellipsoid: `Q_τ(γ₁^{m₁} γ₂^{m₂}) = 2m₁m₂` (HutLN Exercise 3.10).
  - Changing `τ` changes `Q_τ(Z)` by Hut09 (2.11), with quadratic coefficients `m_i²`.
- *Needs:* §§2.2, 2.3, 3.1; AlgebraicTopology §§6.4–6.6 (duality, intersection pairing); HeegaardFloer §7.1 (cylindrical Heegaard Floer setting, for the variant only).

**§3.3 The ECH index.**
- Definition: for orbit sets `α, β` with `[α] = [β] = Γ` and `Z ∈ H₂(Y, α, β)`,

  `I(α, β, Z) = c_τ(Z) + Q_τ(Z) + Σ_i Σ_{k=1}^{m_i} μ_τ(α_i^k) − Σ_j Σ_{k=1}^{n_j} μ_τ(β_j^k)`.
- Definition (cobordism): the cobordism index uses §§3.1–3.2 in `X`.
- Definition (twisted absolute grading): fix a reference cycle `γ₀` and a trivialization `τ₀` over it. For a twisted generator `(α, Z)` with `Z ∈ H₂(Y, α, γ₀)`, the grading is `I(α, Z)`, given by the same formula without the `β` term (CGHS (22)).
- Facts:
  - `I` does not depend on `τ`.
  - Index ambiguity: `I(Z) − I(Z′) = ⟨c₁(ξ) + 2PD(Γ), Z − Z′⟩`.
  - Additivity under concatenation.
  - Parity: for admissible `α, β`, `(−1)^I = ε(α)ε(β)`.
  - Relative grading: `I(α, β)` is well defined in `ℤ/d`, where `d` is the divisibility of `c₁(ξ) + 2PD(Γ)` modulo torsion.
- Locator: Hut09 Definitions 2.14–2.15, Remark 2.16, Definition 4.3; HutLN Definition 3.5, (3.4)–(3.7); Hut02 Definition 1.5, Proposition 1.6; CGHS (17), (18), (22); HS05 (5)–(7).
- Checks:
  - Trivial cylinder over `α` with its class: `c_τ = Q_τ = 0` and the Conley–Zehnder sums cancel, so `I = 0`. Also `I(∅, ∅, 0) = 0`.
  - Changing `τ` along one orbit `α_i` by one unit changes the three terms by `m_i`, `m_i²` and `−(m_i² + m_i)`, up to the common sign fixed in §2.1. They cancel (Hut09 (2.6), (2.11), (2.12)).
  - Ellipsoid, a computed value: `I(γ₁^{m₁} γ₂^{m₂}, ∅) = 2((m₁ + 1)(m₂ + 1) − 1 + Σ_{k≤m₁} ⌊ka/b⌋ + Σ_{k≤m₂} ⌊kb/a⌋)` (HutLN (3.12)). For example, `I(γ₁, ∅) = 2` when `a < b`. With the unadapted library sign the same data give `0`.
  - Mapping torus, fibre class from `∅` to `∅`: `I = c_τ([Σ]) + Q([Σ]) = χ(Σ)`. This is even, so a fibre never has index `1`.
- *Needs:* §§2.1, 3.1, 3.2; Mathlib Poincaré-dual pairing through AlgebraicTopology §6.4.

### Layer 4: currents

**§4.1 Pseudoholomorphic curves and currents with orbit-set ends.**
- Setting: an admissible `J` on a symplectization or cobordism (§1.4).
- Definition: a `J`-holomorphic curve with Reeb ends:
  - a nonconstant map from a punctured compact Riemann surface, modulo reparametrization;
  - each puncture is a positive or negative end asymptotic to `ℝ × γ^k`;
  - asymptotic markings as in HT07 §1.1.
- Definition: a `J`-holomorphic current from `α` to `β` is a finite set `{(C_k, d_k)}` such that:
  - the `C_k` are distinct irreducible somewhere-injective curves and the `d_k ≥ 1`;
  - the total covering multiplicity of the ends over each `α_i` is `m_i`, and over each `β_j` is `n_j`.
- Definition: the class `[C] ∈ H₂(Y, α, β)` and the ECH index `I(C) = I(α, β, [C])`.
- Definition: trivial cylinders, and somewhere-injective and embedded currents.
- Definition: `ℳ(α, β)` and `ℳ_k(α, β) = {C : I(C) = k}`, with the `ℝ`-action on the symplectization.
- Fact: `ω` is pointwise nonnegative on every `J`-holomorphic curve, so `∫_C ω ≥ 0` (CGHS Lemma 3.3).
- Locator: HutLN §3.1; Hut09 §4.3 and Definition 4.4; CGHS §3.1; HT07 Definition 1.1 and §1.1; HS05 §2 ("Flow lines").
- Checks:
  - `{(ℝ × γ, m)}` is a current from `{(γ, m)}` to itself, of class `0` and ECH index `0`.
  - Contact case: a current with empty positive end is empty. By Stokes and `dλ ≥ 0` on curves, its energy is `−A(β) ≤ 0`. So `β = ∅` and the current has no ends. A closed curve cannot exist in an exact symplectization.
  - Mapping torus: this fails. Every fibre `{(s, t)} × Σ` is a closed `J`-curve, a current from `∅` to `∅` of class `[Σ]` and index `χ(Σ)` (§3.3).
  - `∂[C] = α − β` as chains, so `[α] = [β]` in `H₁(Y)`.
- *Needs:* §§1.4, 1.5, 3.3; SymplecticFieldTheory §§1.2–1.4 (punctured maps, energy, asymptotics, buildings: contact case, narrower); HeegaardFloer §§4.6b, 4.6e (simple maps; positivity of intersections and adjunction in dimension four); TaubesGromov §1.1 (closed configurations, narrower).

### Layer 5: chain complexes

**§5.1 The embedded contact homology chain complex.**
- Setting: `Y` is closed with a nondegenerate contact form `λ`, `Γ ∈ H₁(Y)`, and `J` is generic admissible.
- Definition: `ECC(Y, λ, Γ, J)` is the `𝔽₂`-vector space on the admissible orbit sets of class `Γ`.
- Definition: the differential `⟨∂α, β⟩ = #(ℳ₁(α, β)/ℝ) mod 2`.
- Definition: the relative `ℤ/d`-grading by `I`. When `Γ = 0`, the absolute grading has `∅` in degree `0`.
- Definition: `ECH(Y, λ, Γ, J)` is the homology. The sum over `Γ` is also allowed.
- Variants:
  - `ℤ` coefficients, with orderings of the positive hyperbolic orbits (HS06 Definition 11.7);
  - twisted coefficients over `𝔽[H₂(Y)]`, or relative to a reference cycle (HS06 Definition 11.8; CGH1 §2.4).
- Cited theorems: well-definedness and `∂² = 0` (HutLN §§5.3–5.4; HT07); independence of `λ` and `J` (Taubes; HutLN Theorem 1.6).
- Locator: HutLN §1.3, §§3.5–3.6, Remarks 3.9; HS06 §11.2; CGH1 §1.1.
- Checks:
  - `∅` is a generator, in class `0`.
  - `∂` preserves `Γ` (§4.1, last Check).
  - A union of trivial cylinders has `I = 0`, so it never alone forms an index-`1` current.
  - Ellipsoid: every generator is a product of elliptic orbits, so all index differences are even (parity, §3.3). Hence `∂ = 0` for every `J` (HutLN §3.7).
- *Needs:* §§1.3, 3.3, 4.1; Mathlib `ZMod 2`-modules, `HomologicalComplex`, `HomologicalComplex.homology`; SymplecticFieldTheory §0.1 (nondegeneracy, contact case).

**§5.2 The U-map.**
- Setting: `Y` is connected and the complex of §5.1 is defined. Choose a point `z` on no Reeb orbit.
- Definition: `U_z⟨α, β⟩ = #{C ∈ ℳ₂(α, β) : (0, z) ∈ C} mod 2`, with no quotient by translation. It lowers the grading by `2`.
- Definition: for disconnected `Y`, there is one U-map per component.
- Cited theorems: `U_z` is a chain map, and its homology class does not depend on `z` (HutLN §3.8, (3.15)).
- Locator: HutLN §1.4 item 1 and §3.8; CGH3 §3.
- Checks:
  - `U_z` lowers `I` by `2`, by the choice of counted currents.
  - Contact case: `U_z(∅) = 0`. A current from `∅` is empty (§4.1), so it does not pass through `(0, z)`.
  - Ellipsoid: `U` sends each generator to the one of index two lower. The design keeps this as a cited computation only (HutLN Proposition 4.1), not as a target.
- *Needs:* §5.1.

**§5.3 Periodic Floer homology of a surface map.**
- Setting: `φ` is an area-preserving diffeomorphism of a closed surface `(Σ, ω_Σ)`, with `(Y_φ, dt, ω_φ)` as in §1.1, `Γ ∈ H₁(Y_φ)` of degree `d`, and `φ` `d`-nondegenerate.
- Definition: `(φ, Γ)` is monotone when `[ω_φ] = κ (c₁(V) + 2PD(Γ))` in `H²(Y_φ; ℝ)` for some real `κ` (HS05 (8)). LT12 Definition 1.1 writes the same condition with the opposite sign.
- Fact: for fixed ends `α, β`, classes of the same index then have the same `ω_φ`-area (see Scope, change 4).
- Definition: `PFC(φ, Γ, J)` is the `𝔽₂`-vector space on the admissible orbit sets of class `Γ`. The differential counts index-`1` currents in `ℝ × Y_φ` modulo translation, for generic admissible `J`.
- Definition: `PFH(φ, Γ)` is the homology, and `PFH_d(φ) = ⊕_{deg Γ = d} PFH(φ, Γ)`, when every such class carrying an orbit set is monotone.
- Definition (twisted): generators are pairs `(α, Z)` with `Z ∈ H₂(Y_φ, α, γ₀)`. A current from `(α, Z)` to `(β, Z′)` satisfies `Z′ + [C] = Z`.
- Definition (general case): completed in the direction of decreasing `∫_Z ω_φ`. This is a Novikov completion, or equivalently the `(c_Γ, [ω_φ])`-complete local coefficients of LT12 §6.2. It needs no monotonicity.
- Definition (bordered surfaces): see §7.2.
- Cited theorems: `∂² = 0` (HT07 and its sequel); invariance (LT12 Theorem 1.2, Corollary 1.3).
- Locator: HS05 §2 ((5)–(8), "The chain complex"); Hut02 §§1.2–1.4; LT12 Definition 1.1, (1.3), §1.1 and §6.2 ((6.6)); CGHS §§3.2–3.3, (17)–(19), (22)–(23).
- Checks:
  - `d = 0`: the only generator is `∅`, in class `0`. An index-`1` current from `∅` to `∅` would be a union of fibres, of even index `kχ(Σ)` (§§3.3, 4.1). So `∂ = 0` and `PFH(φ, 0) = 𝔽₂` wherever it is defined, for instance for every `φ` on `S²`.
  - The differential preserves `Γ`, hence the degree.
  - Every `φ` on `S²` is monotone for every `d ≥ 0`. `H²(Y_φ; ℝ) ≅ ℝ` is detected on the fibre, where `[ω_φ]` gives the area and `c₁(V) + 2PD(Γ)` gives `2 + 2d ≠ 0`. So `κ = area/(2 + 2d) > 0` in HS05's sign, and the class is "negative monotone" in LT12's.
  - Irrational rotation of `S²`: both simple orbits are elliptic, so the twisted differential vanishes by parity (CGHS (24)).
- *Needs:* §§1.1, 1.3, 1.5, 3.3, 4.1, 5.1; SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 (mapping tori); MorseNovikov Layer 1 (period-controlled completed group rings, for the completion).

### Layer 6: contact class and hat version

**§6.1 The ECH contact invariant.**
- Definition: for a closed contact three-manifold, `c(ξ)` is the class of `∅` in `ECH(Y, λ, 0, J)`.
- Cited theorems: it is independent of `λ` and `J` (cobordism maps; Taubes); `c(ξ) = 0` for overtwisted `ξ` (HutLN §1.4 item 2).
- Remark: in the open-book model of CGH, `c(ξ)` corresponds to `e^{2g} ∈ PFC_{2g}(N)` (CGH1 Theorem 6.2.4). This is a theorem, not part of the definition.
- Locator: HutLN §1.4 item 2 and Remarks 3.9(1); CGH1 Theorem 1.2.1.
- Checks:
  - `∂∅ = 0`, because a current from `∅` is empty (§4.1).
  - `c(ξ)` lies in the `Γ = 0` summand, in absolute degree `0`.
- *Needs:* §5.1.

**§6.2 Hat ECH and the hat contact class.**
- Definition: `ECĈ(Y, λ, Γ, J)` is the mapping cone of `U` on `ECC(Y, λ, Γ, J)`: `ECC ⊕ ECC` with `D(a, b) = (∂a, Ua + ∂b)`. This is CGH3 §6.1's matrix convention. The degree shift is fixed by the design so that `D` has degree `−1`: `a` sits one degree above `b`.
- Definition: `ECĤ` is its homology. The construction is the same with twisted coefficients.
- Definition: the hat contact class is the class of `(∅, 0)`.
- Cited theorem: `ECĤ(M) ≅ HF̂(−M)` (CGH1 Theorem 1.2.1).
- Locator: CGH1 §1.1 (hat ECH as the homology of the mapping cone of `U`), §2.4; CGH3 §6.1 (cone convention); CGH2 Theorem 1.0.2.
- Checks:
  - The cone gives the exact triangle `ECH → ECĤ → ECH → ECH`, whose third map is `U`.
  - If `U = 0` on homology, then `ECĤ ≅ ECH ⊕ ECH`, with one copy shifted, as `𝔽₂`-vector spaces.
  - `D(∅, 0) = (∂∅, U∅) = (0, 0)`, so `(∅, 0)` is a cycle. Its projection to the source copy is `c(ξ)`. It is not the image `(0, ∅)` of `∅` under the inclusion.
- *Needs:* §§5.2, 6.1; Mathlib `CochainComplex.mappingCone` (or its chain-complex form).

### Layer 7: Morse–Bott tori

**§7.1 Morse–Bott tori of a stable Hamiltonian field and their sign.**
- Definition: a Morse–Bott torus `T` is an embedded torus foliated by simple Reeb orbits of one period. For each orbit, the linearized return map has eigenvalue `1` with eigenspace exactly `T_pT ∩ ξ`.
- Definition (sign): in an oriented basis `(v₁, v₂)` of `ξ` with `v₁` transverse to `T` and `v₂` tangent to `T`, the return map is `[[1, 0], [a, 1]]` with `a ≠ 0`. The torus is positive when `a > 0` and negative when `a < 0`.
- Fact (cited, not part of the definition): a small perturbation near `T` replaces the family by one elliptic orbit `e` and one hyperbolic orbit `h`.
- Locator: CGH0 §4.1 and Definition 4.1.1; HS06 §11.2.3; CGH1 Lemma 2.1.2(2), §2.2.
- Checks:
  - The mapping torus of the shear `(y, θ) ↦ (y, θ − y)`, in the orientation `dy ∧ dθ > 0`, has `{y = 0}` foliated by orbits. Here `Dh = [[1, 0], [−1, 1]]` in `(∂_y, ∂_θ)`, so `a = −1` and the torus is negative. This is CGH's boundary torus (CGH1 Lemma 2.1.2, §2.2).
  - For `h = id`, the eigenvalue-`1` eigenspace is all of `ξ`, so `{y = 0}` is not a Morse–Bott torus.
  - The shear `(y, θ) ↦ (y, θ + y)` has `a = +1` and gives a positive torus. Reversing the shear exchanges the signs.
- *Needs:* §§1.1, 1.2; Mathlib `Matrix`, `Module.End.eigenspace`.

**§7.2 Complexes with a negative Morse–Bott boundary torus.**
- Setting: `(S, h)` is a bordered surface with connected boundary. The monodromy is the shear of §7.1 near `∂S`, and `N` is its mapping torus with the stable Hamiltonian structure of CGH1 §3.1 (contact, or `(dt, ω)`). So `∂N` is a negative Morse–Bott torus with orbits `e, h`.
- Definition: `PFC_j(N)` and `ECC_j(N)` are generated by the orbit sets of degree `j` built from the interior orbits together with `e` and `h`:
  - `e` with any multiplicity;
  - `h` at most once.
- Definition: the `♭` versions use only `e`.
- Definition: the maps `I_j : γ ↦ eγ`, and the direct limits.
- Definition: the differential is the count of §5.1 for the nondegenerate perturbation below the relevant action, as in CGH1 §3.7.
- Definition: zero flux of `h` replaces monotonicity: the `ω`-area of a class in `H₂(N, γ, γ′)` depends only on `γ, γ′` (CGH1 §3.3).
- Locator: CGH1 §§2.2–2.3, 3.1–3.3, 3.7; CGH0 §4.1 and Definition 4.3.1 (Morse–Bott Conley–Zehnder conventions for `e^j` and `h`); CGH2 Theorems 1.0.1–1.0.2 (degree `2g`).
- Checks:
  - `[e] = 0` in `H₁(N, ∂N)`, so `I_j` preserves the class splitting (CGH1 §2.3).
  - Zero flux holds for a first-return map of a Reeb field (CGH1 §3.3). The flux is the homomorphism on `ker(h_* − 1) ⊆ H₁(S)` sending `[ζ]` to the area of a 2-chain bounded by `ζ − h(ζ)`. A non-example: the translation `x ↦ x + v` of `T² = ℝ²/ℤ²` has `h_* = 1`, and its flux sends a loop `ζ` to the signed area `v × [ζ]` swept by it, which is nonzero for `v ≠ 0`.
  - Degree `j = 0`: the only generator is `∅`.
- *Needs:* §§5.1, 5.3, 7.1.

### Layer 8: action

**§8.1 The action of generators, filtered homology and spectral invariants.**
- Definition: for a twisted generator `(α, Z)` with `Z ∈ H₂(Y, α, γ₀)`, the action is `A(α, Z) = ∫_Z ω`.
- Definition: for a contact form, `∫_Z dλ = A(α) − A(γ₀)` with `A(α) = Σ m_i ∫_{α_i} λ`. So the twisted action descends to the untwisted ECH action.
- Fact: the differential does not increase action, since `ω ≥ 0` on curves (§4.1). So the generators of action at most `L` span a subcomplex.
- Definition: filtered ECH `ECH^L` and filtered twisted PFH `PFH^L`.
- Definition: the spectral invariant `c_σ` of a nonzero class `σ` is the infimum of the `L` for which `σ` lies in the image of `H(C^L) → H(C)`.
- Locator: HutLN §1.4 item 3 and (1.15)–(1.16); CGHS §3.3 (action filtration and spectral invariants, (25)); DGFloer §7.4 (action-filtered Floer complexes, the analogous Hamiltonian construction).
- Checks:
  - Changing `Z` by `S ∈ H₂(Y_φ)` changes the action by `∫_S ω_φ`. For `φ` on `S²` and `S = [S²]`, this is the area of `S²`.
  - Ellipsoid: `A(γ₁^{m₁} γ₂^{m₂}) = am₁ + bm₂` (HutLN (1.16)).
  - `c_σ` is the action of some generator, because the action values in a fixed degree form a discrete set (CGHS §3.3, observations 1–2). It depends on `γ₀` and not on `J` (CGHS Remark 3.10, cited).
- *Needs:* §§1.5, 4.1, 5.1, 5.3; DGFloer §7.4.

## Suppliers

All are on main.

- **SymplecticFieldTheory:** Conventions (exact cobordisms); §0.1 (Reeb orbits, contact case); §§1.2–1.4 (punctured maps, energy, asymptotics, buildings, contact case).
- **HeegaardFloer:** §2.8 (return germs); §3.4 (Conley–Zehnder, with the sign adapter of §2.1); §4.1; §§4.6b, 4.6e; §7.1 (for the Lagrangian-boundary variant of §3.2 only).
- **SymplecticGeometry/ContactGeometry:** Layer 2 (Reeb fields); §4.1 (symplectization and its sign).
- **TaubesGromov:** §1.1 (closed configurations, the closed case of currents).
- **GeometricTopology:** §4.1 (linking numbers); §4.2 (braids); §4.5.4 (diagram writhe).
- **AlgebraicTopology:** Layer 2 (relative singular chains); §§6.4–6.6 (duality and the intersection pairing).
- **CharacteristicClasses:** C2.2–C2.3 (Euler classes, transverse zero counts).
- **SurfaceBundlesAndMappingClassGroupsOfSpheres:** §5.3 (mapping tori as bundles over the circle). It is on main; the filed text's "pr 3775" is stale.
- **MorseNovikov:** Layer 1 (completed group rings, for the twisted and completed PFH).
- **DGFloer:** §7.4 (action-filtered Floer complexes, the analogous construction).
- **Tau Ceti** (all at the pin):
  - `TauCeti.SmoothForm.IsStableHamiltonian`, `TauCeti.SmoothForm.characteristicVectorField`, `TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`;
  - `TauCeti.SmoothForm.IsContactForm.reebFlow`, `TauCeti.SmoothForm.IsContactForm.IsNondegenerateOrbit`, `TauCeti.SmoothForm.IsContactForm.periodicLinearizedReturn`;
  - `Flow.ClosedOrbit` (with `IsPrimitive`, `multiplicity`, `iterate`, `equivPrimitiveProdPNat`);
  - `TauCeti.SmoothMappingTorus`, `TauCeti.SmoothMappingTorus.flow`, `TauCeti.SmoothMappingTorus.fiberForm`, `TauCeti.SmoothMappingTorus.suspensionForm`, `TauCeti.SmoothMappingTorus.verticalTorusChernNumber`;
  - `TauCeti.SmoothForm.symplectization`;
  - `TauCeti.GLSymplectic.conleyZehnderIndex`, `TauCeti.SymplecticForm.conleyZehnderIndex`, `TauCeti.SmoothTwoForm.frameConleyZehnderIndex`;
  - `TauCeti.cylinderClutchingNumber`;
  - `TauCeti.HurewiczOne.loopClass`, `AddCircle.fundamentalClass`;
  - `TauCeti.OrientedPDCode.writhe`.
- **Mathlib:** `ZMod 2`, `HomologicalComplex` and its homology, `CochainComplex.mappingCone`, singular homology (`AlgebraicTopology.singularHomologyFunctor`), `Matrix`, `Module.End.eigenspace`.

Not suppliers:
- **PseudoholomorphicCurveAnalysis:** reached only through HeegaardFloer and SymplecticFieldTheory.
- **SeibergWittenTheory:** states that three-dimensional monopole Floer theory is out of its scope (its "Not in scope" paragraph). ECH = HM is a cited theorem here.
- **HeegaardFloer Layer 6:** used only by the cited HF = ECH theorem.
- **WrappedFukayaCategoriesDictionary** (board target #34603): it shares the word "open book" but no object.

## Consumers

- Later research roadmaps on the papers of the filed census:
  - CGH I–III (HF = ECH): §§1.1–1.5, Layers 2–3, §§4.1, 5.1–5.3, 6.1–6.2, 7.1–7.2;
  - CGHS (the simplicity conjecture): §§1.1–1.5, 3.3, 5.3, 8.1 (PFH spectral invariants; CGHS Theorems 1.10–1.11).
- Likely later consumers: a quantitative ECH roadmap (ECH capacities, HutLN §1.5, which needs §§5.2, 8.1); an ECH = HM roadmap; PFH closing-lemma papers (PFH spectral invariants, §8.1).
- No roadmap on main or in an open pull request consumes these sections yet. TaubesGromov Layer 11 computes the four-dimensional count of a mapping torus (the zeta function). It is related to the PFH Euler characteristic but does not use this roadmap.

## Sources

All texts are open arXiv versions, read through the sources service. Locators are to the arXiv versions read. Published versions keep the theorem, definition and equation numbers, except where the design finds otherwise (see Risks).

| Key | Work | Used for (locators) |
|---|---|---|
| HutLN | Hutchings, *Lecture notes on embedded contact homology* (Bolyai Soc. Math. Stud. 26, 2014; arXiv:1303.5789 v2) | §1.3, §1.4 items 1–3, (1.15)–(1.16), Example 1.8; §3.1; §3.2 (3.1)–(3.2), Exercise 3.2; §3.3 (3.3); Definition 3.5, (3.4)–(3.7); §§3.5–3.8, Remarks 3.9, (3.12), Exercise 3.10, (3.15); Proposition 4.1 |
| Hut09 | Hutchings, *The embedded contact homology index revisited* (CRM Proc. Lecture Notes 49, 2009; arXiv:0805.1240 v3) | §1.2.5; Definitions 2.1, 2.4–2.15, Examples 2.2–2.3, (2.1)–(2.13), footnote 5, Remark 2.16; Definitions 4.1–4.4 |
| Hut02 | Hutchings, *An index inequality for embedded pseudoholomorphic curves in symplectizations* (JEMS 4, 2002; arXiv:math/0112165 v1) | §1.2, Definitions 1.1, 1.5, Proposition 1.6; §2.1; Proposition 2.1; Definitions 2.2–2.4, Lemma 2.5; §3.1 (11); Proposition 3.1 (12)–(13) |
| HS05 | Hutchings, Sullivan, *The periodic Floer homology of a Dehn twist* (AGT 5, 2005; arXiv:math/0410059 v2) | §2: (5)–(8), "Almost complex structure", "Flow lines", "The chain complex" |
| HS06 | Hutchings, Sullivan, *Rounding corners of polygons and the embedded contact homology of T³* (G&T 10, 2006; arXiv:math/0410061 v3) | Definitions 11.6–11.8; §11.2.3 |
| HT07 | Hutchings, Taubes, *Gluing pseudoholomorphic curves along branched covered cylinders I* (JSG 5, 2007; arXiv:math/0701300 v3) | Definition 1.1, §1.1 (ends, asymptotic markings); `∂² = 0` (cited) |
| LT12 | Lee, Taubes, *Periodic Floer homology and Seiberg–Witten–Floer cohomology* (JSG 10, 2012; arXiv:0906.0383 v3) | Definition 1.1, (1.3), §1.1, Theorem 1.2, Corollary 1.3; §6.2 (6.6) |
| CGHS | Cristofaro-Gardiner, Humilière, Seyfaddini, *Proof of the simplicity conjecture* (Annals 199, 2024; arXiv:2001.01792 v2) | §3.1 (SHS, Examples 3.1–3.2, admissible `J`, Lemma 3.3), Remark 3.4; §3.2 (17)–(19), Proposition 3.5; §3.3 (22)–(25), Remark 3.10; Theorems 1.10–1.11 |
| CGH0 | Colin, Ghiggini, Honda, *Embedded contact homology and open book decompositions* (G&T 29, 2025; arXiv:1008.2734 v9) | §4.1, Definition 4.1.1, Definition 4.3.1 |
| CGH1 | Colin, Ghiggini, Honda, *…via open book decompositions I* (Publ. IHÉS 139, 2024; arXiv:1208.1074 v2) | §1.1, Theorem 1.2.1; Lemma 2.1.2; §§2.2–2.4; §§3.1–3.3, 3.7; Definitions 4.5.1–4.5.2, 5.6.1–5.6.2, 5.6.5–5.6.6, Lemma 5.6.3; Lemma 6.2.3, Theorem 6.2.4 |
| CGH2 | Colin, Ghiggini, Honda, *…via open book decompositions II* (Publ. IHÉS 139, 2024; arXiv:1208.1077 v2) | Theorems 1.0.1–1.0.2; §5.2 |
| CGH3 | Colin, Ghiggini, Honda, *…III: from hat to plus* (Publ. IHÉS 139, 2024; arXiv:1208.1526 v2) | Theorem 1.0.1; §3 (the geometric U-map); §6.1 (cone convention, Lemmas 6.1.2–6.1.3) |

No text is missing, so there is no `needs-references.toml`. Taubes's ECH = HM papers and HT09 (`∂² = 0`, part II) appear only as cited theorems, through HutLN Theorem 1.6 and §5.4. The design may add them if it states those remarks with their own locators.

## Risks

- **Sign conventions.** Each one has a Check, but a design that imports a supplier's convention without its adapter gets wrong values.
  - Conley–Zehnder: HeegaardFloer §3.4 and Tau Ceti use `−μ_RS`, ECH uses `+`.
  - Trivialization differences: Hut02 and Hut09 use opposite conventions (Hut09 footnote 5).
  - Braid writhe: HutLN says the ECH convention is opposite to knot theory, and Hut09 fixes it through an explicit embedding into `ℝ³`. It must be compared with GeometricTopology §4.5.4.
  - Monotonicity: HS05 writes `[ω] = κ c(h)` and allows `κ = 0`; LT12 writes `[w_f] = −λ c_Γ` with `λ ≠ 0`.
  - The contact symplectization: ContactGeometry §4.1 uses `ω = dθ = −dλ`.
  - The Morse–Bott sign: it depends on the orientation of the basis (transverse, tangent).
- **Holomorphic-curve foundations above the library.** The chain complexes of Layers 5–8 are definitions only for `J` at which the counted moduli spaces are finite and cut out transversely. That is a cited theorem (HutLN §§5.3–5.4; HT07).
  - SymplecticFieldTheory states punctured maps and compactness for contact ends only. Their stable Hamiltonian form (BEHWZ, used by Hut09 §4 and CGHS §3.1) is not planned anywhere.
  - §4.1 states the objects. The design must not promise a compactness theorem.
  - Tau Ceti has no moduli spaces of punctured curves. So §§4.1, 5.1–5.3, 6.1–6.2, 7.2 and 8.1 are README targets only.
- **Fibres in mapping tori.** Closed fibres `{(s, t)} × Σ` are `J`-holomorphic for every admissible `J` on `ℝ × Y_φ`. Statements copied from the contact case ("a current from `∅` is empty") are false there. The design keeps both Checks of §4.1.
- **Lean carriers.**
  - Statable at the pins: §1.1 (Tau Ceti stable Hamiltonian structures plus an orientation hypothesis); §§1.2–1.3 (orbit sets as finitely supported functions on `Flow.ClosedOrbit` of a flow, with admissibility relative to a hyperbolicity predicate); the class `[α]` through `TauCeti.HurewiczOne.loopClass`; the Conley–Zehnder adapter of §2.1; the Morse–Bott matrix Checks of §7.1; the mapping-cone algebra of §6.2 on a given complex with a degree `−2` chain map (Mathlib `CochainComplex.mappingCone`, after reindexing).
  - Needs a construction: `H₂(Y, α, β)` (2-chains with prescribed boundary modulo boundaries) needs a short construction on singular chains. Braids in a solid torus and their writhe have no carrier: Tau Ceti has only planar diagram writhe and braid words.
  - The ECH grading is only a relative `ℤ/d`-grading, while Mathlib's mapping cone is for `ℤ`-graded cochain complexes. The design may use a `ℤ/2`-graded or differential-module form.
- **Published versus arXiv numbering.**
  - CGH I–III were revised (arXiv v2, 2017) before publication (Publ. IHÉS 2024). Theorem and section numbers were read in v2 and the design should check them against the published version. CGH3's internal references call I and II "[CGH2], [CGH3]".
  - CGH0 was read in arXiv v9 (2023). It was published in Geom. Topol. 29 (2025), as recorded by the sources service; the numbering was not checked against that version.
  - HS05 and HS06 are the published layouts.
- **Scope pressure.** The Lagrangian-boundary variant of §3.2 (CGH's `W₊`) is used only inside CGH's proofs. If the design finds that it needs HeegaardFloer Layer 7 beyond §7.1, it may become a cited remark instead.
