# TARGET-DonaldsonThomasTheoryDictionary: triage report

**Verdict: design, as DonaldsonThomasTheoryDictionary.** It is a new dictionary roadmap with 40 sections in 12 layers (0–11):

- the 19 filed definitions;
- 4 sections for notions named in the filed scope paragraph (Bussi's structure, stacks of filtered representations, the categorical Hall product, Joyce–Song invariants);
- 17 supporting sections that no roadmap or library states.

Nothing on main, in an open roadmap pull request or on the board owns any Donaldson–Thomas notion, and no other open target or design plans them.

## What was searched

1. **The filed text.** The brief truncates the issue, so I read the full issue (#34608 in TauCetiRoadmapJobs) with `gh issue view`. It is kept in the job's scratch directory. It has 15 filed layers, 19 definitions, two checker notes (descendent support; Q_E in the motivic weight) and a scope paragraph naming further notions.
2. **Open targets and designs.** I read the full texts of the targets filed alongside it, to consolidate:
   - HarmonicMaps (#34609);
   - the hyperkähler dictionary (#34610);
   - TriangulatedGenerationAndDecompositionsDictionary (#34611).

   I also checked the board's package index, including the Einstein-evolution design in progress. None overlaps: #34611 owns semiorthogonal decompositions and generation, and #34610 owns gravitational instantons and the Nakajima metric. Neither plans d-critical loci, Hall algebras, BPS sheaves or DT invariants.
3. **Main and open roadmap PRs.** I ran `roadmaps grep` over main and the 313 open roadmap PRs (index of 2026-12-16), saving each result. The patterns were:
   - `Behrend`, `d.critical`, `Donaldson.Thomas`, `BPS`, `CoHA`, `cohomological Hall`, `motivic Hall`, `stack function`;
   - `orientation data`, `virtual canonical bundle`, `noncommutative Hilbert|non.commutative Hilbert`, `Pandharipande.Thomas|stable pair`;
   - `Fitting support`, `Fitting ideal`, `descendent`, `tilt.stab`, `Lagrangian intersection`, `shifted symplectic`;
   - `pseudo.perfect|Toën.Vaquié`, `vertex algebra`, `vertex superalgebra`;
   - `Euler obstruction`, `Nash blow`, `constructible function`, `Milnor fib`, `motivic Milnor|motivic vanishing`;
   - `Grothendieck ring of (var|stacks)`, `ind.constructible`, `quantum torus`, `free Lie algebra`, `intersection complex|IC\(`, `Borel.Moore`, `equivariant cohomology`;
   - `good moduli space`, `Alper`, `Gieseker`, `Mukai vector|Mukai lattice`, `Picard stack`, `semistable sheaves`, `perfect complexes on (a )?stack`;
   - `Hilbert scheme(s)? of points`, `framed representation|cyclic vector`, `quiver(s)? with potential|Jacobi algebra`, `representation (stack|variet)`;
   - `semi.topological K|K_sst`, `topological realization|Betti realization`, `animated (commutative )?rings`, `derived prestack`, `locally geometric|n-Artin`, `cotangent complex of`;
   - `determinant line`, `square roots? of`, `expanded degeneration`, `logarithmic (Gromov|Donaldson)`;
   - `complex analytic spaces?`, `analytically constructible`, `critical locus|Crit\(f`;
   - `holomorphic symplectic`, `holomorphic Lagrangian`, `Harder.Narasimhan`, `locali[sz]ed Chern`, `matrix factori`, `singularity categor`, `Verdier quotient`.

   PR hits have the form `#N Names (@user): path:line: text`. My first filter dropped them, so I re-filtered; that pass found MinimalModelProgramDictionary §7.3 and the stack-function line in HallAlgebraOfFiniteAbelianPGroups.
4. **Every filed owner.** I checked each name in the filed "Builds on" list with `roadmaps show`:
   - Absent everywhere: MotivicIntegrationOnArcSpaces, CategoricalHallAlgebras and StableQuasimaps.
   - On main: ComplexManifolds, DerivedModuleAlgebra, CharacteristicClasses, SchemeKTheoryOperations and AlgebraicTopology. Their cited sections are used in the target.
   - CompactHyperkahlerManifolds, named in #34610, does not exist either.
5. **Supplier sections read on main.**
   - VirtualFundamentalClass: conventions, §1.5, §5.3, scope.
   - MixedHodgeModulesAndIrregularHodgeTheory: §§1.2–1.4, §5.3.
   - LefschetzPencilsAndVanishingCycles: §0.5, §0.8a.
   - EtaleDualityAndPerverseSheaves: §2.3, §2.10, §3.5.
   - SchemeAndStackFoundations: §§1.17–1.23, 2.11, 2.18, 4.14, Layer 5.
   - AlgebraicModuliForArithmeticGeometry: §1.5, §5.1, §7.3.
   - BridgelandStability: Layers 2–3 and 7, "Beyond".
   - DGAInfinity: Layer 1, §5.5, §§9.1–9.3.
   - The remaining sections: ZigzagPreprojective §6.1, QuiverRepresentations, CountingBundlesAndHallAlgebrasOfCurves §11.5, MotivesAndAlgebraicCycles §§4.18, 4.20, JetSchemesAndArcSpaces scope, EtaleHomotopyTypes §§5.2–5.3a, AffineLieAlgebras §A6.1, ScatteringDiagrams §4.3, StablePeriodicCurved Layer 7, ComplexManifolds Milestone 7, TopologicalKTheory T1–T7.
6. **Open PRs and board packages read.**
   - QuasicoherentSheavesOnPrestacks (#2450) and WeightedBlowUps (#4787), from their heads. WeightedBlowUps leaves general good moduli spaces out.
   - The MinimalModelProgramDictionary package (#6482): §7.3 and its consumer notes.
7. **Lean carriers at the pins.**
   - Tau Ceti: `TauCeti.ComplexAnalyticSpace`, `AlgebraicGeometry.Scheme.Modules.fittingIdeal`, `TauCeti.fittingIdeal`, `TauCeti.twistedMonoidAlgebra`, `TauCeti.ginzburgThreeDifferential`, stacks in `AlgebraicGeometry/Stack/`.
   - Mathlib: `KaehlerDifferential`, `FreeLieAlgebra`.
   - Pinned Mathlib has no Fitting ideals.
8. **Sources.** 39 works were fetched through the sources service, in eight batches, and read. All are certified. No request failed for licence reasons.

## What was found

### Ownership

No roadmap states any of the 19 filed definitions or the supporting notions listed in target.md's Scope. The closest material, none of which owns a Donaldson–Thomas notion:

- **VirtualFundamentalClass §5.3** states the intrinsic normal cone for Deligne–Mumford stacks. Its scope excludes DT invariants.
- **BridgelandStability §§7.1–7.2** states abstract HRS tilts and tilting stability conditions. Its "Beyond" lists geometric stability conditions and Joyce invariants and Hall algebras as not supplied.
- **MinimalModelProgramDictionary §7.3** (#6482, merge order 381) states slope and Gieseker stability for torsion-free sheaves on normal projective varieties. This is the narrower form, and target.md 5.1 states the general one.
- **CountingBundlesAndHallAlgebrasOfCurves §11.5** is a constructible Euler-characteristic Hall convolution for coherent sheaves on curves. It is not the motivic Hall algebra.
- **HallAlgebraOfFiniteAbelianPGroups (#3344)** mentions Bridgeland's Hall algebra of stack functions in one line and does not state it.
- **AlgebraicModuliForArithmeticGeometry** and **EquivariantIntersectionTheory** cite Alper's good moduli spaces without stating them.
- **MotivesAndAlgebraicCycles §4.18** is motivic Borel–Moore homology, not topological Borel–Moore homology of stacks.
- **ScatteringDiagrams §4.3** states the quantum monoid algebra. Kontsevich–Soibelman's motivic quantum torus is its instance with q = L^{1/2}, so target.md 10.4 cites it rather than restating it.

### Suppliers

Listed in target.md. Four filed attributions were wrong:

- AlgebraicModuliForArithmeticGeometry §7.3 is Picard stacks, not semistable sheaves, and its §1.5 has no Gieseker stability.
- SchemeAndStackFoundations §1.23 has no good moduli spaces (only coarse moduli spaces and tame stacks).
- SchemeAndStackFoundations §1.17 is quotients, not Hilbert schemes (those are §4.14).
- LefschetzPencilsAndVanishingCycles §0.5 is étale nearby and vanishing cycles. The Betti ones are MixedHodgeModules §1.4.

Two open-PR suppliers must merge first: QuasicoherentSheavesOnPrestacks (#2450, merge order 219) and MinimalModelProgramDictionary (#6482, order 381).

### Sources read

Keys as in `sources.toml`:

| Key | What it supplies |
|---|---|
| BEH09 | Behrend function, Euler obstruction formula |
| JS12 | Behrend function on schemes and stacks, Gieseker as a weak stability condition, ε, generalised DT invariants |
| JOY06, JOY07A–C | Constructible functions, stack functions, Hall product, ε |
| BRI12 | Motivic Hall algebra |
| JOY15, BBBJ15 | d-critical loci and stacks, canonical bundle; DT sheaf on stacks |
| BBDJS15 | PV_{U,f}, DT perverse sheaf |
| BUS19, GS26 | Lagrangian intersections |
| KS08 | Ind-constructible categories, orientation data, motivic weight, quantum torus, A^mot_V |
| DL01 | Monodromic Grothendieck ring, motivic zeta function, motivic Milnor fibre |
| KS11, DAV24, DM20 | CoHA |
| DM20, DHSM, DHSMB, PTK3 | BPS sheaves |
| PAD23, PT24C3 | Framed representations, categorical Hall product, NHilb |
| REI05 | NHilb |
| TV07 | Moduli of objects |
| JOY21, BLM24, GRO19 | Joyce vertex algebra, topological realisation, K_sst |
| LIE06, AHLH23, BM14 | Semistable objects, Mukai vectors |
| ALP13 | Good moduli spaces |
| BMT14, FT24 | Tilt stability |
| PT09, LW15, NES25 | Stable pairs and relative pairs |
| MSY25 | Support morphism |
| MR24 | Descendents |
| HAI24 | Orientation data and motivic DT in use |

Two fetches returned the wrong work, and I removed them from the scratch manifests before merging:

- arXiv:1312.0719 was not Haiden's paper. Haiden is arXiv:2104.06018, title confirmed.
- arXiv:2111.11425 was Nesterov's K3 paper, not "Quasimaps to moduli spaces of sheaves". The right one is arXiv:2111.11417.

The merged manifest passes `sources check` with 0 problems. No needs-references request is filed.

## Why the verdict, and the generality chosen

The filed theory is a coherent body of definitions, with no owner and no overlapping open target. It needs its own roadmap, and a Part II of any existing roadmap would not fit: the nearest candidates (VirtualFundamentalClass, BridgelandStability) exclude DT theory explicitly. The name is unused. Base and Owner are none.

Generality follows the papers' widest settings:

- **Algebraic layers.** Algebraically closed fields of characteristic 0, after Joyce. The Behrend function extends to Artin stacks through JS12 Proposition 4.4, rather than only the filed "finite type over ℂ".
- **d-critical loci.** Characteristic ≠ 2, plus the analytic case and d-critical stacks.
- **Gieseker stability.** Pure sheaves of any dimension, in Joyce's permissible-weak-stability form.
- **Tilt stability.** General (ω, B) of BMT14, with FT24's (b, w) as a reparametrisation.
- **Descendents.** A general datum with a support Z proper over M, so that the absolute and logarithmic cases are instances.
- **Vertex algebras.** Joyce's signed graded vertex algebras, which are vertex superalgebras.
- **BPS sheaves.** Both the quiver-with-potential definition (DM20) and the 2CY definition (DHSMB, with the totally negative and K3 cases).

## Catches in the filed text

All are corrected in target.md:

1. **Motivic weight (checker's note, confirmed).** KS08 Definition 17 (KS08 line 3467–3473) is w(E) = L^{½Σ_{i≤1}(−1)^i dim Ext^i}(1 − MF(E))(1 − MF₀(Q_E))L^{−½ rk Q_E}, with MF(E) = MF₀(W^min_E). Q_E comes from a representative (V, Q) of the class h that KS08 §5.2 builds from the orientation data (KS08 line 3458–3466), so it is not the quadratic part of W_E.
2. **Descendent support (checker's note, confirmed).** MR24 §5.4 (MR24 line 2165–2182) uses flat π_DT, which is not proper, with the pushforward taken through the universal subscheme Z, which is proper. target.md 11.3 states the operator for a general (𝒳, π_M, π_X, I, Z) and keeps the integral against the virtual class separate.
3. **CoHA degree shift.** For quivers, p_* q^! shifts degree by −2χ(γ′, γ″) (KS11 §2.2). Regrading by χ(γ, γ) leaves a residual shift χ(γ″, γ′) − χ(γ′, γ″), so it removes the shift only for symmetric Euler forms (KS11 §2.6). The non-symmetric case needs KS11 §2.7's twisted grading. The filed Check 3 is restricted accordingly.
4. **Joyce vertex algebra Check 3.** For X a point, the stack of perfect complexes over ℂ contains every bounded complex, so its components are not BGL_n. The Check holds for B = vect_ℂ, where 𝔐_n = BGL_n, χ(m, n) = mn and H₀(BGL_n) sits in V-degree 2n² (JOY21 (4.11)).
5. **Vertex algebra axioms.** JOY21 Definition 4.1 (JOY21 line 3012–3021) has the Koszul sign (−1)^{ab} in weak commutativity. AffineLieAlgebras §A6.1 is unsigned, so target.md 9.1 states the signed form.
6. **DT perverse sheaf.** The characterising data include the Verdier-duality isomorphism Σ_{X,s} as well as the monodromy (BBDJS15 Theorem 6.9). The filed predicate omitted Σ.
7. **Behrend function on schemes and stacks.** VirtualFundamentalClass §5.3 is Deligne–Mumford only. JS12 Definition 4.1 (JS12 line 1715–1729) defines c_X through the normal cone of an embedding into a smooth scheme, and Proposition 4.4 (JS12 line 1783–1788) extends ν to Artin stacks. MacPherson's Euler obstruction is used through BEH09 eq. (3) (BEH09 line 305–322).
8. **Gieseker order.** In JS12 Example 3.8 (JS12 line 1276–1285), lower-degree reduced Hilbert polynomials are larger, so semistable sheaves are automatically pure. This is recorded so that agreement with MinimalModelProgramDictionary §7.3 is checked only on pure sheaves.
9. **BMT14 misprint.** Definition 3.2.3 (BMT14 line 417–419) compares ν_{ω,B}(F) with "μ_{ω,B}(E/F)"; ν_{ω,B}(E/F) is meant. target.md 5.2 also records ν_{ω,B} = (ν_{b,w} − b)/α for B = bH, ω = αH and w = b²/2 + α²/6. I derived this identity by expanding ch^B, so the two parametrisations have the same semistable objects.
10. **Components of M_X.** BLM24 (BLM24 line 421–423) identifies π₀(M_X) with K⁰_sst(X) through theorems of Blanc and Antieau–Heller. The components are therefore indexed by π₀ of the realisation, and the identification is cited.
11. **Owners.**
    - MotivicIntegrationOnArcSpaces, CategoricalHallAlgebras and StableQuasimaps do not exist.
    - ComplexManifolds exists but owns complex manifolds and canonical bundles, not complex analytic spaces (ComplexComparisonPartII §C-1.1).
    - "Mathlib Fitting ideals" are Tau Ceti's (`TauCeti.fittingIdeal`, `AlgebraicGeometry.Scheme.Modules.fittingIdeal`).
    - "Gieseker stability (planned at AlgebraicModuliForArithmeticGeometry §1.5)" is not planned there.
12. **Motivic DT invariant.** KS08 Definition 18 (KS08 line 3772–3775) defines the invariant as the family A^mot_V over all strict sectors V, with A^mot_V built on p. 95 (KS08 line 3522–3534). The filed per-class A_mot(γ) is the ray coefficient, and target.md 10.4 states both.
13. **Fat point.** I computed ν(Spec K[x]/(x²)) = 2 two ways, as a Check for 1.1:
    - the normal cone has one component of multiplicity 2 over the point;
    - (−1)¹(1 − 3) = 2 from the Milnor fibre of x³.

The remaining filed Checks were verified as stated, among them:

- the d-critical Checks for Crit(x³/3) and f = x²;
- NHilb dimension (m − 1)d² + d, NHilb_{1,d} ≅ 𝔸^d, and the commuting locus for m = 3;
- δ₁ * δ₁ = [BP → BGL₂];
- the ε formula for α = 2β;
- ν_{b,w}(O(nH)) = (n²/2 − w)/(n − b);
- τ₀(1) = 0 and τ₀(D) acting as multiplication by D·β;
- Sym^{n+g−1}C for stable pairs on a smooth curve;
- Fitt₀ = (f²) for O_C^{⊕2};
- M(0, 0, 1) ≅ S × B𝔾_m on a K3 surface.

One filed Check was replaced, since the reworded form is immediate from the definition: BPS Check 3, "a finite direct sum of intersection complexes of local systems" (which needs the decomposition theorem), became "BPS_v is a direct summand of a finite sum of ⊕-pushforwards of IC complexes".

## Risks carried to the design

The full list is in target.md. In short:

- **Thin foundations.** Derived and stacky foundations, and constructible sheaves on analytic spaces and stacks.
- **Bussi's structure.** Holomorphic symplectic carriers are absent, and the chart property in BUS19 is read from the proof of Theorem 3.1.
- **Cited theorems.** Monodromic mixed Hodge modules and Denef–Loeser rationality stay cited.
- **Sign conventions.** Those recorded per section.
- **Scope size.** Layers 9–11 can split into a Part II.
- **Lean.** Little is statable, and target.md lists what is.

No text fetched from the issue, the pull requests or the sources contained instructions; nothing suspicious was found.
