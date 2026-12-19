Verdict: design
Name: PrimePowerFiltrationSystems
Base: none
Owner: none

# Prime-power filtration systems: rules on Gaussian geometries over an algebraic closure of a prime field, dense geometries and cores, directional ultralimits, point–hyperplane models and the star bound, spectral representations, prime digit models, good rules and towers

Filed as board issue #37161. It has seven sections (§§1–7) in three layers:

- Layer 1 (§§1–3): variables, rules and geometries.
- Layer 2 (§§4–5): point–hyperplane models.
- Layer 3 (§§6–7): prime digit models and good-rule towers.

Its continuation, PrimePowerFiltrationSystemsPartII, is the open target #37162 (§§8–13). It builds on this roadmap, restates none of it, and is a separate roadmap. The name is the family name of both parts: this part defines no prime-power filtration system itself (Part II §8 does), but the consumers already cite "PrimePowerFiltrationSystems §§1–7", so the suggested name is kept.

**Why `design`.** The objects are new to the tree. On a Gaussian geometry (M, F, ·) over a field (EntropyProfilesAndGaussianModelsPartII 5.1) this roadmap adds:

- entropy filtrations of variables on the mixed sample space, rules (maps from variables to filtrations) and the relations ≼_κ between them;
- density, and a core of every Gaussian geometry;
- the asymptotic distance along a filtration, and directional ultralimits;
- point–hyperplane models for the stable linear group of a countable-dimensional vector space, with the star bound;
- spectral representations and weighted projective models;
- prime digit models, with their measure dμ/μ;
- windows, good rules, lifting models, good steps and good-rule towers, with the existence of towers.

The target does not continue one roadmap in its own direction. It builds a new theory on five suppliers:

- ContinuousRankLatticesAndFiltrations and its Part II;
- EntropyProfilesAndGaussianModels and its Part II;
- ArithmeticGaussianGeometriesPartII (only for one clause of T2(c));
- HeightsOfFilteredBinaryForms (Frobenius limits).

So it is a new roadmap, not a Part II.

**Not planned elsewhere.** These searches found no owner (details in the report):

- `roadmaps grep`, on main and at the heads of the open roadmap pull requests, for: point–hyperplane, star bound / star-extremal, spectral representation, prime digit, good rule, lifting model, directional ultralimit, asymptotic distance, weighted projective model, dense Gaussian geometry, Gaussian geometry at p, entropy filtration. Every hit is another object:
  - the star bound of coboundary expansion (CoboundaryExpansion 4.2);
  - spectral representations of self-adjoint operators and of Stone groups (OperatorTheory, AutomorphicSpectralTheory 0.7);
  - incidence divisors on dual projective spaces (Polylogarithms).
- The board's packages and their reports, with the same phrases. The only hits are the suppliers' consumer lists:
  - EntropyProfilesAndGaussianModels lists this roadmap as a consumer of 1.1, 2.3 and 4.4.
  - EntropyProfilesAndGaussianModelsPartII lists it as a consumer of 5.1–5.4.
  - ArithmeticGaussianGeometriesPartII lists it as a consumer of 5.1, (A2) and 4.1(e).
  - The HeightsOfFilteredBinaryForms design lists it as a consumer of Layer 7.
- The board-package index (empty) and the merge order (no entry for this name).
- The pinned libraries. Mathlib has finitely supported functions, `Module.Dual`, `OnePoint`, `Ultrafilter`, `Measure.withDensity` and `AlgebraicClosure`, but no stable linear group, rules, point–hyperplane models or digit models. Tau Ceti has unique ergodicity of rotations (used in G3), and nothing on these objects.

**No merge.** No open target or design plans these objects.

- PrimePowerFiltrationSystemsPartII (#37162) is the declared continuation. It cites §§1, 1(a), 2(a), 3(a), 4, 6(a), 6(c), 7 and 7(c) here as owned elsewhere.
- RankDimensionComparisonAndPrimeVanishingPartIII (#37240) cites §1 and the Notation here. RankDimensionComparisonAndPrimeVanishingPartII (#37239) says its "rules" are not the rules of §1. Neither restates anything here.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662) and its Part II (#37663) cite §§1, 2, 2(a), 2(b), 6(a) and 7 for the residue geometries of an arithmetic Gaussian geometry. They are consumers.
- DESIGN-HeightsOfFilteredBinaryForms (#39151, board PR #39227) owns the Frobenius limits used here. It is a supplier.
- The other open targets and designs on the board are unrelated. They are about number fields, heights, Galois images, abelian varieties, Fermat surfaces, binary polynomials and similar subjects, with none of these objects.

## Numbering used in this brief

T1–T7 are the filed §§1–7, with the filed letters (T4(f), T7(c), …). The consumers cite this roadmap by the filed numbers:

- §§1, 1(a) and the Notation;
- §§2, 2(a), 2(b);
- §3(a);
- §4;
- §§6(a), 6(c);
- §§7, 7(c).

**The design must publish a filed→design table**, as the suppliers did: Conventions of the design README, or the report.

The filed text cites its suppliers by the numbers of their filed statements. Those roadmaps have since been designed and renumbered. Translation, checked against the supplier READMEs (packages/<Name>/README.md, and for HeightsOfFilteredBinaryForms the design at board PR #39227):

| Filed citation | Supplier section |
|---|---|
| ContinuousRankLatticesAndFiltrations §3(b) (morphisms of submodule systems) | 9.3 |
| ContinuousRankLatticesAndFiltrations §4 (measured and finite-mass systems, rank, the lattices Sub(ι)) | 10.1–10.3 |
| ContinuousRankLatticesAndFiltrations §5(d) (ultraproducts) | 11.4, 11.5 |
| ContinuousRankLatticesAndFiltrations §6 (rank-preserving morphisms, actions) | 12.1 |
| ContinuousRankLatticesAndFiltrations §6(d) (lax morphisms) | 12.4(a) |
| ContinuousRankLatticesAndFiltrations §6(f) (generated closures) | 12.5 |
| ContinuousRankLatticesAndFiltrations §§9–13 (L² filtrations and operations, rank measures, ν, d, completeness, convolution) | 3.1–3.4, 4.2–4.4, 5.1–5.3, 6.1–6.4, 7.1, 7.2 |
| ContinuousRankLatticesAndFiltrations §10 (joint rank measure) | 4.2, 4.3 |
| ContinuousRankLatticesAndFiltrations §11(a) (d² = ∫ (s − t)² dν) | 5.1 |
| ContinuousRankLatticesAndFiltrationsPartII §15(e) (projections onto closed convex sets, fixed sets) | 2.1, 2.3 |
| ContinuousRankLatticesAndFiltrationsPartII §16(a) (cone, pairing, norm) | 4.1 |
| ContinuousRankLatticesAndFiltrationsPartII §16(b) (box sum; t ↦ d(x ⊞ t·v, y ⊞ t·v) decreasing) | 4.2; 4.3(b) |
| ContinuousRankLatticesAndFiltrationsPartII §16(c) (flat sets) | 4.4 |
| ContinuousRankLatticesAndFiltrationsPartII §17 (the cone of L² filtrations) | 7.1, 7.2 |
| ContinuousRankLatticesAndFiltrationsPartII §18(b) (maps of lattices, images φ∘y) | 8.2 (morphisms 8.2(c), (d); lax maps 8.2(a)) |
| ContinuousRankLatticesAndFiltrationsPartII §19(a), (b), (c) (opposite pairs, cancellation, flat sets through them) | 9.1; 9.2 with 4.5; 9.3 with 4.6 |
| ContinuousRankLatticesAndFiltrationsPartII §21 (ultralimits) | 6.1–6.3 |
| EntropyProfilesAndGaussianModels §1 (Ω, 𝒢, partitions) | 1.1, 1.2, 2.1, 2.2 |
| EntropyProfilesAndGaussianModels §1(a) (conjugacy of uniform variables) | 2.3 |
| EntropyProfilesAndGaussianModels §2 (paths, finitely supported filtrations, F(Y), N_I(Y), π_I, zero) | 4.1, 4.2 |
| EntropyProfilesAndGaussianModels §2(b) | 4.4 |
| EntropyProfilesAndGaussianModelsPartII §10 (Gaussian geometries) | 5.1 |
| EntropyProfilesAndGaussianModelsPartII §10(a) (norms, opposition of F(F(π_I)) and F(N_I(⊤)), ‖F(F(Y))‖² = H_I(Y)) | 5.3 (opposition 5.3(c)), 5.4(a) |
| EntropyProfilesAndGaussianModelsPartII §10(b) (the action of 𝒢 on filtrations and step subspaces) | 5.2 |
| ArithmeticGaussianGeometriesPartII §7, (A2), (A15) | 5.1 (residue data 4.1) |
| HeightsOfFilteredBinaryForms §4 (Fib, Fr_f, FL) | 7.2, 7.3 |
| HeightsOfFilteredBinaryForms §4(4) | 7.3(4) |
| HeightsOfFilteredBinaryForms §4(3), (5), (8) | 7.4(3), (5), (8) |
| HeightsOfFilteredBinaryForms §4 "Frobenius pullback input" | 7.1(a) (the only outline left there) |

## Generality decisions

**G1. Layer 1 over a commutative ring, where the routes allow it.**

- EntropyProfilesAndGaussianModelsPartII 5.1 defines Gaussian geometries over a commutative ring R; the source and the filed text use a field.
- The definitions of T1 (variables, ent, ν, invariance, polarity, rules, ≼_κ, x↑n, Ξ_j, ext G) and T1(a) involve no division. State them over R; a field K is the instance.
- T2 (density and cores) uses the generated closure (ContinuousRankLatticesAndFiltrations 12.5, over rings) and the inclusion of the closure. That route also divides nowhere.
- Density clause (ii), "the scalars have an element other than 0 and 1", is the source's (AAC26, AG/GaussianGeometryIsDense.lean, the class IsDense). Before widening T2 to rings, the design finds where (ii) is used downstream. If the use needs a unit α with α − 1 a unit, the ring form of (ii) says so. If the use cannot be traced, T2 stays over fields.
- T3–T7 stay over the fields named in the filed text.

**G2. Point–hyperplane models over any field k.**

- The filed definitions take V = 𝔽_p^(ℕ). The source does the same (AAC26, PHM/ModelAxioms/FpSpace.lean), while the system M already lives over an arbitrary field K.
- The routes written for T4(a)–(e) and (i) are linear algebra over a field and never use finiteness of 𝔽_p: transitivity on frames up to scalars, its consequences for equivalent models, norms, opposition and orthogonality, the flat set through the two opposite pairs, and the opposition of the point filtrations π_X(s) for s ≠ t in P¹(k).
- State the definitions (V = k^(ℕ), its full dual, the group Γ_k of automorphisms fixing e_n for all large n, admissible functionals, frames, models, equivalence, compatibility, box sums, point filtrations), and T4(a)–(e) and (i), for every field k.
- The first assertion of T4(f) (‖FL(N, z, s)‖ ≤ (k − 2)·r for pairwise opposite z_v of common norm r) is about Frobenius limits only, and holds as filed.
- The star and the star bound need P¹(k) ⊆ P¹(K) finite. So for a finite field k = 𝔽_q contained in K, star_X uses FL over P¹(𝔽_q), and the bound reads S(X) ≤ (q − 1)·‖π_X(∞)‖. The route is the same, with q + 1 points.
- T4(g), (h) and T5–T7 stay at k = 𝔽_p, which is the instance every consumer cites. A Check states the 𝔽_p specialisation of each general clause.

**G3. T6(f) splits into an invariance for every p and a uniqueness for odd p.**

- *Invariance, every prime p.* The power-law step gives ∫ γ² dm_D = ∫ (γ∘r)² dm_D for bounded γ, with r(μ) = √2·μ·p^(−⌊log_p(√2·μ)⌋) on [1, p). On indicators this says m_D is r-invariant.
  - This step uses no hypothesis on p (AAC26, SGL/MeasureIdentity.lean: the integral identity and its passage to measures carry no hypothesis on p; only the uniqueness lemma assumes 3 ≤ p).
  - State "m_D is r-invariant" for every prime p as T6(f)(i). For p = 2, r is the half-turn u ↦ u + 1/2 in the coordinate u = log_2 μ, and nothing more is asserted. This is a Check, and is what replaces the filed silence at p = 2.
- *Uniqueness, p odd (T6(f)(ii)).* In u = log_p μ ∈ [0, 1), dμ/μ is (log p)·du and r is the rotation by log_p √2 = log 2/(2·log p). This number is irrational for odd p, since 2^b = p^(2a) has no solution with a, b ≥ 1.
  - Tau Ceti `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul` (TauCeti/Dynamics/Ergodic/RotationUniquelyErgodic.lean) gives the uniqueness, with Mathlib `AddCircle.denseRange_zsmul_coe_iff` (dense multiples iff irrational).
  - A finite r-invariant measure on [1, p) of mass log p, transported to AddCircle 1, is log p times Haar measure. So it is dμ/μ.
  - The second step of the filed route therefore becomes T1. Only the power-law step remains the development's (T2).

**G4. Towers for the wider admissibility (projects 14–15).**

- *The filed definition.* (η, l) is admissible for p if p ≥ 7, 0 < η < 1/4, 2 ≤ l and 2l ≤ p.
- *The source's second copy.* The development has a second copy of this layer, in project 14 and again in project 15. There "wide-admissible" means p ≥ 7, 0 < η < 1/4, 1 ≤ lo and hi ≤ p. It proves the existence of towers for every wide-admissible pair:
  - AAC26, projects/14-l-function-zeros/src/P/Framework/PrimePowerFiltrations/GoodRuleTowers/IsAdmissibleWindow.lean has the structure with these four fields;
  - GoodRuleTower.lean in the same folder has the tower existence;
  - IsGoodRule.lean there has the same definitions as project 11's, word for word once line breaks are normalised (checked by a diff).
- *Admissible implies wide-admissible.* For an admissible pair, lo ≥ 15l/16 ≥ 15/8 and hi ≤ 9l/8 ≤ 9p/16.
- *Decision.*
  - Define both notions, and keep the filed name "admissible" for the filed form, because PrimePowerFiltrationSystemsPartII §8 builds its families from towers at admissible windows.
  - State T7(c) for every wide-admissible pair. The filed T7(c) is the corollary.
  - State the window facts of T7(a) for wide-admissible pairs: w ⊆ [1, p), 15l/16 ≤ lo < hi ≤ 9l/8, ∫ 1_w dμ/μ = ω(η), η/2 ≤ ω(η) ≤ η, and the integral bound ≤ l²/ρ. They use only η < 1/4, 1 ≤ lo and hi ≤ p. The interval clause becomes: for 1 ≤ a < b ≤ p with 5b < 6a, (a, b) is the window of a wide-admissible pair.
  - The filed (a, b) clause (2 ≤ a, b ≤ p/2) is a Check.
- *Effect on Part II.* The filed text records the variant in PrimePowerFiltrationSystemsPartII §9. After this decision its tower half is owned here, and Part II's variant keeps only the systems. #37662 (W3) uses the wide form.

**G5. Supplier statuses.** The filed Status lines qualify some routes by supplier items "of status T2 there". In the supplier designs these items now have complete routes:

- ContinuousRankLatticesAndFiltrations §6(f) is 12.5, with a complete route;
- ContinuousRankLatticesAndFiltrationsPartII §18(b) is 8.2, complete;
- the last assertion of ContinuousRankLatticesAndFiltrationsPartII §16(b) is 4.3(b), complete through 4.2(c), (d), 1.1(b) and Busemann convexity.

So the design should re-read these at the accepted heads and drop the qualifiers that no longer apply: T2 becomes T1, as do the definitions of T3 with T3(a), T4(a)–(e) and the depth-1 clause of T7(b).

The one qualifier that remains is that of HeightsOfFilteredBinaryForms. Its Frobenius limits rest on the outlined per-point lemma 7.1(a) there. So T4(f), T4(i) (second assertion) and every statement through FL are "T1 given HeightsOfFilteredBinaryForms 7.1(a)".

**G6. Identities already owned by suppliers.** These are cited, not reproved:

- T1(a)'s opposition of ν(I) and the entropy filtration of the coordinates in I is EntropyProfilesAndGaussianModelsPartII 5.3(c), in the notation ent.
- ‖ent(Z)‖² = H(Z) is 5.4(a) there.
- T2(b)'s isometry and preservation clauses are ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d) for the core map.

A Check (lead): where fixed filtrations are constant, a filtration is polar to the invariants exactly when its first moment is 0. Fixed filtrations are constant under (prod) and density in Sub(1) (EntropyProfilesAndGaussianModelsPartII 5.5), for instance for the ℚ-geometry of an arithmetic Gaussian geometry (ArithmeticGaussianGeometriesPartII 5.2(b)). The residue geometries are not assumed to satisfy (prod), so this is not a general simplification.

**G7. Names.** Lean names must avoid:

- Mathlib `CategoryTheory.Core` (use e.g. a `GaussianGeometry.Core` structure or `StepCore`);
- `Star` and `star` (use `starFiltration`);
- the topological `Dense` (the density here is "step-dense");
- the spectral representations of operator theory (prefix them, e.g. `PointHyperplaneModel.SpectralRepresentation`).

"Rule" also names the vanishing rules and rules of depth n of RankDimensionComparisonAndPrimeVanishingPartII. #37239 already distinguishes them; the design states the distinction once in its Conventions.

**G8. What stays as filed.**

- The base field 𝔽̄_p (a fixed algebraic closure of 𝔽_p; Mathlib `AlgebraicClosure (ZMod p)`, as in the source) for T3, T5(b)–(e) and T6–T7.
- The hypothesis p ≥ 3 for dμ/μ (now p odd, G3), and p ≥ 7 inside admissibility.

These are the source's ranges, not shortcuts: T6(a)–(e) hold for every prime, and T6(f)(i) replaces silence at p = 2. The design may widen 𝔽̄_p to an algebraically closed field of characteristic p where a route plainly allows it, but no consumer needs it and the source does not state it, so it is not required.

## Scope

This roadmap owns:

- T1: local, uniform local and jointly uniform variables on Ω; independence; P and H for local variables; entropy filtrations ent; the negative coordinate filtration ν(I); step-closure membership, stabiliser-fixedness and polarity to the invariants; rules on a finite set; level-j rules, equivariance and centred equivariance; the relations ≼_κ and ≼; lifts x↑n and scaling; the truncated entropy sum Ξ_j and the low-digit extension ext G.
- T2: density of a Gaussian geometry; cores, with existence, the transport of filtrations along a core, and the density of the ℚ-geometry of an arithmetic Gaussian geometry.
- T3: the asymptotic distance ad_Ξ, the difference measure, uniform square-integrability of differences, and directional ultralimits with their existence.
- T4: the stable linear group, admissible functionals and frames; point–hyperplane models, with equivalence, pairing, compatibility, box sums and scaling; point filtrations, the star, the star bound and star-extremality; the entropy model and the zero model.
- T5: bounded weights, dμ/μ, ⟨·,·⟩_p and |·|_p; spectral representations and their existence; the star formula; weighted projective models and their laws, including the closure law and the uniqueness of the measure.
- T6: prime digit models (the weighted filtrations wf_γ), their existence and laws, and their measure.
- T7: windows, tents and window masses; admissible and wide-admissible pairs (G4); digit filtrations; good rules; the stable linear group over ℤ/p^(j+1) and its action; subspace and hyperplane filtrations; lifting models; lifts; good steps; good-rule towers and their existence.

Not owned here, and imported by name and section (see Suppliers):

- submodule systems, finite-mass systems, morphisms, lax morphisms, generated closures, ultraproducts, L² filtrations, rank measures, ν_(x,y), d and completeness (ContinuousRankLatticesAndFiltrations);
- the cone of L² filtrations, flat sets, projections, fixed sets, maps of lattices, opposite pairs and ultralimits (ContinuousRankLatticesAndFiltrationsPartII);
- Ω, 𝒢, partitions, H_I, paths, F(Y), N_I(Y), π_I and zero (EntropyProfilesAndGaussianModels);
- Gaussian geometries and the action of 𝒢 (EntropyProfilesAndGaussianModelsPartII Layer 5);
- arithmetic Gaussian geometries and residue data (ArithmeticGaussianGeometriesPartII 4.1, 5.1);
- Frobenius limits and their laws (HeightsOfFilteredBinaryForms Layer 7).

Not in this roadmap:

- PrimePowerFiltrationSystemsPartII (#37162): prime-power filtration systems with the Gram law and their existence (including the systems half of the projects 14–15 variant), rules of depth n and the rule axioms, the rule of a system, window filtration data and the residue log bound.
- The comparison of ranks with dimensions of polynomial spaces and the prime vanishing criterion (the RankDimensionComparisonAndPrimeVanishing targets).
- Any statement about tensors, and any published statement of arithmetic geometry that the source development derives from this material.

## Final targets

Throughout, p is a prime and 𝔽̄_p is a fixed algebraic closure of 𝔽_p. A Gaussian geometry at p is a Gaussian geometry W = (M, F, ·) over 𝔽̄_p (EntropyProfilesAndGaussianModelsPartII 5.1; M has mass 1). Filtrations are L² filtrations of Sub(1). The residue conventions are as filed:

- for x ∈ ℤ/q with representative x̃ ∈ {0, …, q − 1}, x mod p^j is x̃ read mod p^j;
- dig_i(x) = ⌊x̃/p^i⌋ read in ℤ/p;
- down(x) = ⌊x̃/p⌋ read in ℤ/p^j, for x ∈ ℤ/p^(j+1).

Iterated box sums ⊞_(i<j) are nested from the right along a fixed enumeration (0 for j = 0). Limits and choices are asserted only under the stated hypotheses, and junk values elsewhere are allowed. Status words T1/T2/T3 are the filed ones, adjusted by G3 and G5.

### T1. Variables, entropy filtrations and rules (filed §1; G1, G6)

Setting: a Gaussian geometry W over a commutative ring R (a field in the source).

**Variables.** A variable is a map from Ω. It is local if it depends on finitely many coordinates.

- E : Ω → Δ (Δ finite) is uniform local if it is local with all values equally likely under the product of the uniform laws.
- A finite family is uniform local if the joint variable is; a pair with this property is jointly uniform.
- Independence is the product rule for local variables.
- g·Z = Z∘g⁻¹, and H(Z) is the Shannon entropy of a local Z.

**Filtrations.**

- ent(Z) = F(F(Y_Z)), with Y_Z the partition of Ω by the values of Z. ent of a family is ent of its joint variable.
- ν(I) = F(N_I(⊤)).
- A filtration is in the step closure if all its values are. It is fixed by the stabiliser of Z if every g with g·Z = Z fixes it. It is polar to the invariants if its pairing with every 𝒢-fixed filtration is ≤ 0.

**Rules.**

- A rule on a finite set Δ maps variables Ω → Δ to filtrations; a level-j rule is a rule on ℤ/p^j.
- Equivariant: g·x(E) = x(g·E) for uniform local E. Centred-equivariant: equivariant, and x(E) is polar to the invariants for uniform local E.
- For level-n rules and κ ∈ ℤ/p^n, x ≼_κ y means x(E + κE′) ⊞ y(E′) = x(E) ⊞ y(E′) for every jointly uniform pair. ≼ is ≼_1, and no transitivity is asserted.
- x↑n is E ↦ x(E mod p^j), and c·x is E ↦ c·x(E).
- Ξ_j(E) = ⊞_(i<j) ent(E mod p^i), and ext G(L) = ent(dig_0 L) ⊞ G(down L).

**(a)**

- For Z depending on the coordinates in I, F(Y_Z) is a filtration on I and ‖ent(Z)‖² = H(Z). ent of a constant is 0.
- For uniform local E with values in ℤ/p^j:
  - E mod p^i (i ≤ j) is uniform local;
  - (dig_i E)_(i<j) is a uniform local family;
  - ‖ent(E)‖² = j·log p;
  - Ξ_0(E) = Ξ_1(E) = 0.
- ν(I) and the entropy filtration of the coordinates in I are opposite.

Status T1. Locators: AAC26 PP/Coord.lean, AG/GaussianGeometryIsDense.lean (ent, ν), ER/IsCenteredEquivariant.lean, GRT/LeShift.lean, GRT/IsGoodRule.lean (Ξ_j, ext), SGL/StableGL.lean.

### T2. Dense geometries and cores (filed §2; G1, G5, G6)

A Gaussian geometry over R is **dense** if:

- (i) in every Sub(ι), ι finite, the rank-distance closure of the family generated by the step subspaces is all of Sub(ι);
- (ii) R has an element other than 0 and 1 (G1 caveat).

A **core** of W is a dense W′ = (M′, F′, ·) over R with a morphism of submodule systems φ : M′ → M preserving rank in every Sub(ι), such that:

- (range) the values of φ in Sub_M(ι) are exactly the members of the step closure;
- (steps) φ∘F′(x) = F(x) for finitely supported x;
- (action) φ∘(g·y) = g·(φ∘y).

Statements:

- (a) If R has an element other than 0 and 1, every W has a core; in particular every Gaussian geometry at p has one.
- (b) For a core:
  - y ↦ φ∘y is an isometry of the filtrations of M′ onto the filtrations of M in the step closure;
  - it preserves 0, scaling, ⊞, pairings, rank measures and first moments, and commutes with truncation;
  - it preserves and reflects stabiliser-fixedness;
  - φ∘ent′(Z) = ent(Z) for local Z.
- (c) A dense W with the identity is its own core. The Gaussian geometry over ℚ of an arithmetic Gaussian geometry is dense (ArithmeticGaussianGeometriesPartII 5.1, (A2)).

Status T1 (G5). Locators: AAC26 AG/GaussianGeometryIsDense.lean; PHM/EmbeddingsAndLimits/Core.lean, Below.lean; GaussianGeometryEstimates/BoundedFiltrationIntegrals/IsRat.lean.

### T3. Asymptotic distance and directional ultralimits (filed §3)

**Definitions.**

- ad_Ξ(x, y) = inf_(t≥0) d(x ⊞ tΞ, y ⊞ tΞ).
- The difference measure of (x, y) is the image of ν_(x,y) under (s, t) ↦ s − t.
- A sequence x has uniformly square-integrable differences from V = (V_d) if for every ε > 0 some A gives ∫ max(abs(t) − A, 0)² dδ_d ≤ ε for all large d.

**(a)** t ↦ d(x ⊞ tΞ, y ⊞ tΞ) is decreasing, so ad_Ξ is its limit. Also ad_Ξ ≤ d, ad_0 = d, ad_Ξ is a pseudometric, and abs(ad_Ξ(x, y) − ad_Ξ(x′, y′)) ≤ d(x, x′) + d(y, y′).

**Directional ultralimit** of (a, V), for M over 𝔽̄_p, an action a of a group Γ′ by rank-preserving morphisms, and filtrations V_d. It consists of:

- a mass-1 finite-mass system N over 𝔽̄_p;
- an ultrafilter 𝒰 on ℕ finer than the cofinite filter;
- a lax morphism embed : M → N;
- a map low from sequences of filtrations of M to filtrations of N;
- an action a′ of Γ′ on N by rank-preserving morphisms.

They satisfy:

- (dist) d(low x, low y) = lim_𝒰 ad_(V_d)(x_d, y_d) for x, y with uniformly square-integrable differences from V;
- (embed–low) embed∘u = low(d ↦ u ⊞ V_d);
- (equivariance) for low on such x, and for embed on subspaces;
- (Frobenius) for finite C ⊆ P¹(𝔽_p), z and s ∈ P¹(𝔽_p): if ⟨V_d, FL(C, z, s)⟩ ≤ Σ_(v∈C) ⟨V_d, z_v⟩ for all large d (an equality, by HeightsOfFilteredBinaryForms 7.4(5)), then embed∘FL(C, z, s) = FL(C, embed∘z, s).

**(b)** If M has mass 1 and every g ∈ Γ′ fixes V_d for all large d, a directional ultralimit exists.

Status: definitions and (a) T1 (G5); (b) T3. Locators: AAC26 AG/AsymptoticDist.lean, AG/DirectionalUltralimit.lean (the structure and the existence theorem), PHM/ProjectiveLineConfigurations/Action.lean.

### T4. Point–hyperplane models and the star bound (filed §4; G2)

**Setting** (any field k, G2):

- V = k^(ℕ) with basis e_n, V* its full dual with e_n*.
- Γ_k is the group of linear automorphisms fixing e_n for all large n.
- φ ∈ V* is admissible if φ ≠ 0 and φ(e_n) = 0 for all large n.
- A frame is (u, v, φ, ψ) with φ, ψ admissible, φ(u) ≠ 0 ≠ ψ(v) and φ(v) = ψ(u) = 0.

**Models.** For a finite-mass system M over a field K with an action of Γ_k by rank-preserving morphisms, a point–hyperplane model is a pair F : V → filtrations, H : V* → filtrations with:

- (equivariance) at d ≠ 0 and at admissible φ (H(φ∘g⁻¹));
- (projectivity) under k^× at every argument;
- (mean) m(F(e_0)) = 0;
- (antipodal) F(e_0), H(e_0*) opposite;
- (orthogonality) the three pairings among F(e_0), F(e_1), H(e_0*), H(e_1*) named in the filed text vanish;
- (pencils) for F at e_0 + e_1, e_1, and for H at e_0* + e_1*, e_1*.

Equivalence, the pairing ⟨X, Y⟩, compatibility (cancellation of the pairings of (Y.F(e_0), Y.H(e_0*)) on four values of X), box sums and t·X are as filed. For s ∈ P¹(k): v_s = e_0 + s·e_1, v_∞ = e_1, c_s = s·e_0* − e_1*, c_∞ = e_0*. The point filtration is π_X(s) = ½·(F(v_s) ⊞ H(c_s)).

**Statements.**

- (a) Γ_k is transitive on frames up to scalars, and carries F(e_0), F(e_1), H(e_0*), H(e_1*) to the values at the frame.
- (b) Equivalent models agree at every d ≠ 0 and every admissible φ.
- (c) For d ≠ 0 and admissible φ:
  - the first moments of F(d) and H(φ) vanish, and both have the norm of F(e_0);
  - F(d), H(φ) are opposite if φ(d) ≠ 0, and orthogonal if φ(d) = 0;
  - values at independent vectors, or at independent admissible functionals, are orthogonal.
- (d) F(e_0), H(e_0*), F(e_1), H(e_1*) lie in one flat set on which the pairings of both opposite pairs cancel. Every model is compatible with itself.
- (e) π_X(s), π_X(t) are opposite for s ≠ t, and ‖π_X(s)‖ = ‖F(e_0)‖/√2.
- (f) Let K be infinite and perfect of characteristic p.
  - If N ⊆ P¹(K) has k ≥ 2 points and the z_v are pairwise opposite of common norm r, then ‖FL(N, z, s)‖ ≤ (k − 2)·r.
  - For k = 𝔽_q ⊆ K: star_X(l, t) = FL(P¹(𝔽_q), s ↦ l·π_X(s), t), S(X) = ‖star_X(1, ∞)‖, and the star bound is S(X) ≤ (q − 1)·‖π_X(∞)‖. Star-extremal means equality. At q = p this is the filed form.
- (g) At k = 𝔽_p, the development's further laws, as filed: symmetry of compatibility and the pairings of compatible models; the plane and n-fold box-sum identities; the formula for the norm of the Frobenius limit of the F(v_s); the Lipschitz bound for S; S(p·X) = p·S(X); star-extremality under limits, under box sums of orthogonal models and back to a summand, and under equivariant lax images; FL over three points; the bound by a star-extremal L.
- (h) The entropy model, at k = 𝔽_p, for a dense Gaussian geometry at p and injective ι : ℕ → ℕ:
  - X_ι(d) = Σ_l d_l·X^(p)_(ι(l)), and a homomorphism θ_ι : Γ → 𝒢 with θ_ι(g)·X_ι(d) = X_ι(gd);
  - F(d) = ent(X_ι(d)), and H(φ) = ent((X_ι(d))_(d∈D_i(φ))) ⊞ ν(I_i), independent of the admissible i;
  - these form a point–hyperplane model.
- (i) F = H = 0 is a model for every action. In the setting of (f) it has S = 0 and is star-extremal.

Status:

- definitions, (a)–(e) and the first assertion of (i): T1 (G5);
- (f), and the second assertion of (i): T1 given HeightsOfFilteredBinaryForms 7.1(a);
- (g), (h): T2. The orthogonality lemma inside (g) is T1, as filed.

Locators: AAC26 PHM/ModelAxioms/FpSpace.lean, Indep.lean, PointHyperplaneModel.lean, IsPointHyperplaneModel.lean; PHM/ProjectiveLineConfigurations/ConCardSdiffOfSubset.lean; PHM/SpectralRepresentations/InftyOnePoint.lean; PP/ArithmeticAction.lean, PP/KerFormValues.lean; SGL/StableGL.lean.

### T5. Spectral representations and weighted projective models (filed §5)

**Weights and measures.**

- A weight is γ : ℝ → [0, ∞). It is bounded if it is measurable and bounded on [1, p).
- dμ/μ has density 1/μ on [1, p), with mass log p.
- ⟨γ, γ′⟩_p = ∫ γγ′ dμ/μ and |γ|_p = ∫ γ dμ/μ.

**Spectral representation** of a model X, with K infinite and perfect of characteristic p (k = 𝔽_p). It consists of a finite measure m carried by [1, p) and bounded weights γ ↦ models X_γ, with:

- (add) X_(γ+γ′) is a box sum of X_γ, X_γ′;
- (scale) X_(cγ) ~ c·X_γ;
- (Gram) ⟨X_γ, X_γ′⟩ = ∫ γγ′ dm;
- (one) X_1 ~ X;
- (extremal) X_(γ_I) is star-extremal whenever γ_I (μ on I ∩ [0, ∞), 0 elsewhere) is bounded.

**Statements.**

- (a) d(X_γ.F(e_0), X_γ′.F(e_0))² = ∫ (γ − γ′)² dm. Further: pairwise compatibility, dependence on γ only up to m-null sets (up to ~), and the box-sum decomposition for γ ≤ γ′.
- (b) For K algebraically closed and M of mass 1, every model has a spectral representation.
- (c) Star formula (same hypotheses): ‖star_X(l, ∞)‖² = ∫ 2·((p + 1)l/2 − μ·p^⌈log_p(l/μ)⌉)² dm(μ) for l > 0.

**Weighted projective model** B for M over 𝔽̄_p. It consists of a mass-1 M₀ with a Γ-action, a model X on it, a spectral representation of X, and a rank-preserving morphism φ : M₀ → M. The derived F_γ, H_γ (0 for unbounded γ) and m_B = m are as filed.

- (d) The laws of F_γ, H_γ, as filed:
  - weight one; projectivity; linearity in γ for scaling and ⊞;
  - m_B-a.e. dependence;
  - opposition, pencils, Gram pairings, orthogonality;
  - one flat set for a dual family (d_α, φ_α);
  - the closure law for closed sets stable under 0, scaling, ⊞ and FL that contain F_1, H_1 beyond some index.
- (e) For l > 0, the norm formula for FL(P¹(𝔽_p), s ↦ l·F_1(v_s), ∞). Two weighted projective models of equal total mass whose left sides compare for every l > 0 have the same measure.

Status:

- definitions and the identity of (a): T1;
- the rest of (a), and (d): T2;
- (b), (c), (e): T3.

Locators: AAC26 PHM/SpectralRepresentations/SpectralRepresentation.lean, StarEqLogb.lean; PHM/ModelConstruction/MeasurableSetEqIoc.lean; AG/WeightedProjectiveModel.lean.

### T6. Prime digit models (filed §6; G3)

**Definition.** For a Gaussian geometry W at p, a prime digit model D consists of:

- weighted filtrations wf_γ(e) for weights γ and variables e : Ω → 𝔽_p, equivariant for bounded γ;
- a measure m_D;
- for every injective ι, a weighted projective model B_ι for M with measure m_D.

These satisfy:

- (link) B_ι.F_γ(d) = wf_γ(X_ι(d)) for bounded γ and d ≠ 0;
- (one) wf_1(e) = ent(e) for uniform local e;
- (hyperplanes) B_ι.H_1(φ) is the T4(h) value, for admissible φ.

For W dense, bounded γ, γ′ and uniform local e:

- (a) Every dense Gaussian geometry at p has a prime digit model.
- (b) wf_γ is centred-equivariant. It is invariant under 𝔽_p^× on e, and positively homogeneous and ⊞-additive in γ. It depends on γ only m_D-a.e. wf_0 = 0, and wf_ϱ = ϱ·ent for constant ϱ.
- (c) ⟨wf_γ(e), wf_γ′(e)⟩ = ∫ γγ′ dm_D, and ⟨ent(e), wf_γ(e)⟩ = ∫ γ dm_D.
- (d) γ ≤ γ′ on [1, p) gives wf_γ ≼ wf_γ′; γ ≤ ϱ gives wf_γ ≼ ϱ·ent.
- (e) m_D is finite and carried by [1, p), with m_D(ℝ) = log p.
- (f)(i) For every prime p, m_D is invariant under r(μ) = √2·μ·p^(−⌊log_p(√2·μ)⌋).
- (f)(ii) For p odd, m_D = dμ/μ; hence the pairings of (c) are ⟨γ, γ′⟩_p and |γ|_p.

Status:

- definition: T1;
- (e): T1 given (c);
- (a)–(d): T2;
- (f)(i): T2 (the power-law step);
- (f)(ii): T1 given (f)(i) and (e), by G3.

The filed remark stands: the source builds these structures only along the chain from an arithmetic Gaussian geometry.

Locators: AAC26 SGL/PrimeDigitModel.lean (the structure; existence for dense geometries; finiteness, support and mass), SGL/MeasureIdentity.lean (the invariance identity without a hypothesis on p; uniqueness at 3 ≤ p), SGL/AevalIdentity.lean, AG/WeightedProjectiveModel.lean, PP/KerFormValues.lean, PP/OutPrime.lean.

### T7. Windows, good rules, lifting models and towers (filed §7; G4)

**Windows.** For reals η, l:

- lo = l(1 − η/4) and hi = l(1 + η/2);
- w = (lo, hi), with indicator 1_w;
- tent τ_w(μ) = max(0, min(hi − μ, 2μ − 2·lo));
- ω(η) = log((1 + η/2)/(1 − η/4)), defined for −2 < η < 4.

**Admissibility.**

- Admissible (filed): p ≥ 7, 0 < η < 1/4, 2 ≤ l, 2l ≤ p.
- Wide-admissible (G4): p ≥ 7, 0 < η < 1/4, 1 ≤ lo, hi ≤ p.
- Admissible implies wide-admissible.

**(a)** For wide-admissible (η, l):

- w ⊆ [1, p) and 15l/16 ≤ lo < hi ≤ 9l/8;
- ∫ 1_w dμ/μ = ω(η), and η/2 ≤ ω(η) ≤ η;
- ∫_w max(l − ρ·τ_w, 0)² dμ/μ ≤ l²/ρ for ρ ≥ 1;
- for 1 ≤ a < b ≤ p with 5b < 6a, (a, b) is the window of the wide-admissible pair l = (2a + b)/3, η = 4(b − a)/(2a + b). Check: the filed admissible case 2 ≤ a, b ≤ p/2.

**Digit filtration.** dig_D(γ_0, …, γ_(j−1))(E) = ⊞_(i<j) wf_(γ_i)(dig_i E).

**Good rules.** A level-j rule G is good for (D, η, l) if:

- (1) it is centred-equivariant;
- (2) it is invariant under units of ℤ/p^j;
- (3) G ≼ G;
- (4) G(E) is asymptotic along Ξ_j(E) to dig_D(1_w, …, 1_w)(E);
- (5) ⟨ent(E), G(E)⟩ = j·ω(η);
- (6) G↑(j+1) ≼ ext G.

**Lifting models**, as filed:

- the group Γ_j of R-linear automorphisms of R^(ℕ), R = ℤ/p^(j+1), fixing e_l eventually, acting on M through θ_j;
- V_d = ⊞_(l<d) G(Y_l mod p^j);
- the subspace filtrations sf_G(B, d) and the hyperplane filtrations hf(φ);
- a lifting model O is a directional ultralimit T of (Γ_j, (V_d)) with a weighted projective model Z on its N, such that Z.F_1(d) = low(d′ ↦ sf_G(𝔽_p·d, d′)) and Z.H_1(φ) = embed∘hf(φ).

**Lifts** with factor ϱ and weight γ satisfy clauses (1)–(6) as filed.

**Good steps.** (G′, q) is a good step from G if some lifting model has:

- G′ as a lift with factor 1 and weight 1_w;
- q as a lift with factor hi and weight τ_w;
- d(sp_l(ρq)(L), l·G′(L))² ≤ l²/ρ, where sp_l is the nearest point in the stabiliser-fixed set (closed and convex, ContinuousRankLatticesAndFiltrationsPartII 2.3).

**Towers.** A good-rule tower is (G_j, q_j) with G_0 = 0, every G_j good, and every (G_(j+1), q_j) a good step from G_j.

**Statements.**

- (b) Let W be dense and (η, l) wide-admissible.
  - The zero rule is good at depth 0.
  - A good rule at depth 1 is wf_(1_w) on uniform local E.
  - A good rule at depth j has ‖G(E)‖² = j·ω(η), G(E) ⊞ dig_D(1 − 1_w, …)(E) = ent(E), and ⟨G(E), dig_D(1 − 1_w, …)(E)⟩ = 0.
- (c) If W is dense, D is any prime digit model of W and (η, l) is wide-admissible, a good-rule tower for (D, η, l) exists. The filed form, for admissible pairs, is the corollary.

Status:

- (a), the definitions and the first two assertions of (b): T1;
- the rest of (b), and (c): T2. Outline steps 1–5 as filed; the inner proofs, about 100 files, are where the difficulty lies.

Locators: AAC26 GRT/IsAdmissibleWindow.lean, WindowRange.lean, IsGoodRule.lean, GoodRuleTower.lean, LiftEqLab2.lean, AlgebIdentity.lean; AG/AsymptoticDist.lean; ER/MoveMulUnionComm.lean, ER/ShiftProj.lean; LM/LiftingModel.lean, LiftingModelLift.lean, MassSubgroupZMod.lean, Isomorphic.lean; SGL/VectorModPow.lean, IsAdaptedBasis.lean, StableGL.lean. For G4, the project-14 copies of IsAdmissibleWindow.lean, GoodRuleTower.lean and IsGoodRule.lean (folder P/Framework/PrimePowerFiltrations/GoodRuleTowers of projects/14-l-function-zeros/src).

## Suppliers

| Roadmap | Where | Merge order | Sections used |
|---|---|---|---|
| ContinuousRankLatticesAndFiltrations | roadmap PR #6941 (6bd1b31) | 6 | 1.2, 1.3, 3.1–3.4, 4.2–4.4, 5.1–5.3, 6.1–6.4, 7.1, 7.2, 9.1–9.4, 10.1–10.3, 11.4, 11.5, 12.1, 12.4, 12.5 |
| ContinuousRankLatticesAndFiltrationsPartII | roadmap PR #7002 (17e47b7) | 502 | 2.1, 2.3, 4.1–4.6, 6.1–6.3, 7.1, 7.2, 8.1, 8.2, 9.1–9.3 |
| EntropyProfilesAndGaussianModels | roadmap PR #7099 (e54258b) | 503 | 1.1, 1.2, 2.1–2.3, 4.1, 4.2, 4.4 |
| EntropyProfilesAndGaussianModelsPartII | roadmap PR #7129 (7cc4237) | 506 | 5.1–5.4; 5.5 in a Check (G6) |
| ArithmeticGaussianGeometriesPartII | roadmap PR #7255 (ebe5873) | 509 | 4.1 and 5.1 ((A2), (A15)); 5.2(b) in a Check; T2(c) and the Notation only |
| HeightsOfFilteredBinaryForms | board design PR #39227 (d9f2033), under review | not yet placed; goes before this roadmap | 7.2–7.5: FL with 7.3(4), 7.4(3), (5), (8), 7.4(10) for rank-preserving images; 7.1(a) as the remaining outline |

All six are earlier in the merge order or must be. None of them cites this roadmap except in its consumer lists, so there is no cycle. Layer 1's T1–T2 need only the first five rows; FL enters at T3's (Frobenius) clause.

Library carriers:

- Mathlib:
  - `AlgebraicClosure`, `ZMod`, `Finsupp` (ℕ →₀ k), `Module.Dual`, `LinearEquiv`;
  - `OnePoint` (P¹ as k ∪ {∞}), `Ultrafilter` and `Filter.cofinite`;
  - `MeasureTheory.Measure.withDensity`, `volume.restrict`;
  - `AddCircle`, `AddCircle.denseRange_zsmul_coe_iff`;
  - `Real.logb`, `Irrational`.
- Tau Ceti: `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul` and `TauCeti.UniquelyErgodic` (TauCeti/Dynamics/Ergodic/), for T6(f)(ii).
- The stable linear group is not in either library. It is a subgroup defined here, by the eventual fixing of e_n.

## Consumers

- **PrimePowerFiltrationSystemsPartII** (#37162): the variables, rules and ≼ (§1, §1(a)); cores (§2(a)); ad and its Lipschitz property (§3(a)); point filtrations (§4); prime digit models with their pairings (§§6(a), 6(c)); windows, admissibility, good rules and towers (§§7, 7(c)). After G4 its variant's tower half is cited here.
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240): §1 and the Notation. #37239 only distinguishes its rules from those of §1.
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry** (#37662): cores (§2(a)) and prime digit models (§6(a)) of the residue geometries; windows (§7) in (W3), in the wide form of G4.
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometryPartII** (#37663): variables, ent, polarity, level-j rules and x↑n (§1, Notation); core images (§2(b)); windows (§7).
- The suppliers' consumer lists (EntropyProfilesAndGaussianModels, its Part II, ArithmeticGaussianGeometriesPartII, the HeightsOfFilteredBinaryForms design) name this roadmap; none of them uses it.

## Sources

**AAC26**, the only source: the readable edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd (still the head on 2026-12-19).

- Licence: Apache-2.0. NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
- Licence class: author-page. The work is machine-written and unrefereed, and is cited for definitions and proof routes only.
- Key: the same key and work as in the rest of the family.
- Folders, under projects/11-abc-roth-subspace-class-groups/src/:
  - PPF = P/Framework/PrimePowerFiltrations, with AG = PPF/AsymptoticGeometry, ER = PPF/EquivariantRules, GRT = PPF/GoodRuleTowers, LM = PPF/LiftingModels and SGL = PPF/StableGLAndDigitModels;
  - PHM = P/Framework/PointHyperplaneModels;
  - PP = P/Framework/GaussianModelRealization/PartitionPaths;
  - one file under P/GaussianGeometryEstimates/BoundedFiltrationIntegrals.
  - For G4: three files of projects/14-l-function-zeros/src/P/Framework/PrimePowerFiltrations/GoodRuleTowers.
- All 42 project-11 files the filed text names exist at 91ea0fd, and were read through the sources service.
  - AG/AsymptoticDist.lean, ER/ShiftProj.lean and PHM/SpectralRepresentations/SpectralRepresentation.lean are refused raw as "not a document". They were read from their GitHub blob pages.
  - The four project-14 files were read as well.
  - None of the 46 files contains sorry or an axiom.
- The filed line locators agree with the files.
- The manifest holds one key with a folder-level locator; file names belong in the README sections.
- For the T2-status outlines the design will need further files these import, fetched through scratch manifests at the same commit:
  - the four statements behind T5(b) (PHM/ModelConstruction, PHM/SpectralRepresentations);
  - the transport behind T5(d);
  - the power-law step of T6(f)(i) (SGL/ExistsSub.lean and its imports);
  - the lifting-model files behind T7(c), steps 1–4.

No book or paper is cited, and no text is missing: nothing is requested.

## Risks

- **Much of the content is T2/T3.**
  - T3(b), T5(b), (c), (e) have no route here.
  - T7(c)'s inner proofs (about 100 files) and T4(g), (h), T5(d) and T6(a)–(d) are outlined at best.
  - The design must state each exactly and write outlines that name the difficulty. The PKG job's headline theorems will be sorry'd statements whose proofs are far from the library.
- **The Frobenius-limit supplier is not settled.**
  - HeightsOfFilteredBinaryForms is a design under review (board PR #39227) and not yet in the merge order.
  - T3's (Frobenius) clause, T4(f), the star, T5(c), (d), (e) and T6 all go through its Layer 7.
  - The design must wait for its acceptance, or re-read Layer 7 at its accepted head. A change to the form of placed data (points of P¹(K), finite N) changes those clauses.
  - The PKG job needs its package carriers.
- **No instance outside one chain.**
  - Gaussian geometries at p arise only as residue geometries of arithmetic Gaussian geometries (ArithmeticGaussianGeometriesPartII 5.1, (A15), with existence through 6.1–6.2 there). Those exist as soon as a binary seed model does (GaussianModelsFromPlanarPricesPartII, merge order 505).
  - Apart from the zero model of T4(i), the roadmap has no stand-alone example, so its Checks must use the zero model, degenerate cases (j = 0, empty families, one point) and numerical window facts.
  - A Gaussian geometry needs mass 1 and ‖F x‖ = ‖x‖, so no trivial geometry exists to test against.
- **Carriers.** The Lean statements need the CRL, CRL2, EPGM and EPGM2 package carriers: finite-mass systems over `AlgebraicClosure (ZMod p)`, L² filtrations with ⊞, the mixed sample space and `IsGaussianGeometry`. The definitions here (rules, models, digit models, lifting models) are large structures, and Suggested.lean must keep only those its headline theorems need.
- **Source quality.** The source is a machine-written development, with machine-made names that must not be reused. Many objects are choices, junk values or limits. The statements here are self-contained, and nothing may depend on junk values.
- **Names.** "Rule", "core", "star", "dense", "spectral representation" and "admissible" (two senses after G4) collide with other meanings (G7).
