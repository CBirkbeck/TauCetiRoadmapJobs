# PORT-RicciFlatManifoldsAndSpecialHolonomyDictionary

- **Branch:** `roadmap/ricci-flat-manifolds-and-special-holonomy-dictionary`, one commit on top of
  `2c2cc45` (the supplier additions): head `4113bcab4`, "RicciFlatManifoldsAndSpecialHolonomyDictionary:
  roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/RicciFlatManifoldsAndSpecialHolonomyDictionary/` with `README.md`,
  `Suggested.lean`, `metadata.toml` (`topic = "math.DG"`, `core = true`: differential geometry is a
  core area). Nothing outside the folder changed in this commit.
- **Build:** `lake build TauCetiRoadmap.RicciFlatManifoldsAndSpecialHolonomyDictionary.Suggested`
  ends with `Build completed successfully (6762 jobs).` Warnings: 6, all `declaration uses 'sorry'`
  (lines 81, 146, 151, 156, 163, 169), nothing else.
- **Gate:** `gate RicciFlatManifoldsAndSpecialHolonomyDictionary: set_option=0 blob=0 latex=0 tex=0
  prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK` (the first run, before the
  commit, failed only on `dirty=1`, the uncommitted folder).

## Draft pull request body

This roadmap is the dictionary of Ricci-flat and special-holonomy geometry. It defines, in the
generality that recent research uses, Calabi–Yau manifolds with conical and cylindrical ends
(Calabi–Yau cones, asymptotically conical Calabi–Yau manifolds and the Candelas–de la Ossa metrics,
asymptotically cylindrical Calabi–Yau threefolds); G₂-structures, torsion-free G₂-structures and
metrics with holonomy G₂, with their homotopy classes and moduli spaces; hypersymplectic
four-manifolds; Kovalev's twisted and Nordström's extra-twisted connected sums with their
polarising lattices; and compact irreducible holomorphic symplectic manifolds with the
Beauville–Bogomolov–Fujiki form and its ℓ-adic transport, the Fujiki constant, the Riemann–Roch
polynomial, the K3^[n] deformation type and Lagrangian fibrations. Each definition comes with the
short facts and computed Checks that fix its conventions. Four statements show what the definitions
say: a G₂-form determines its metric and orientation, and its stabiliser G₂ is a compact
14-dimensional subgroup of SO(7) with open orbit (stated in `Suggested.lean`); a positive
hypersymplectic triple gives a closed G₂-structure on X × T³, coclosed exactly when the triple is
torsion-free; the gluing map of a twisted connected sum matches the G₂-structures of the two ends
exactly when the K3 surfaces are related by a hyperkähler rotation; and the holomorphic Euler
characteristic of a line bundle on an irreducible holomorphic symplectic manifold is a polynomial in
its Beauville–Bogomolov–Fujiki square. The roadmap serves no single end theorem: it is the
vocabulary in which Crowley–Goette–Nordström (the ν̄-invariant and G₂ moduli), Conlon–Hein (AC
Calabi–Yau manifolds), Liu (hypersymplectic four-manifolds), and Debarre–Huybrechts–Macrì–Voisin and
Charles (hyper-Kähler manifolds) state their theorems, and later roadmaps on those results cite its
sections. Hyperkähler structures, definite triples and hyperkähler rotations come from
HyperkahlerAndQuaternionKahlerGeometryDictionary, Kähler metrics and normalised holomorphic volume
forms from CalibratedGeometry, and hyperkähler K3 surfaces and the K3 lattice from K3Surfaces.

End goal: the filed "Why it matters for the library" names no end goal and no consumer roadmap (it
counts ten papers), so the Summary names none.

## Dependencies that are still pull requests

- HyperkahlerAndQuaternionKahlerGeometryDictionary (§§0.2, 1.1, 1.2, 1.3, 2.2 and Layer 4), read at
  its open head `dcb1c3c`.
- LengthSpacesAndPointedLimitsDictionary (§3.1), at its open head `53b7c0e`.
- MinimalModelProgramDictionary (§6.2), at its open head `392e33b`.

All three are earlier than this roadmap in the merge order (lines 408, 518 and 522; this roadmap is
line 523). No id cited here comes only from an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the acceptance-test form: the module docstring
names the four headline theorems and says which three are not statable at the pins and why; the file
states the linear G₂ headline in full (`wedge_curryLeft_pullbackThreeForm_eq_iff`,
`g2_le_specialOrthogonalGroup`, `isCompact_g2`, `g2LieAlgebra_le_skew`, `finrank_g2LieAlgebra`,
`isOpen_range_pullbackThreeForm_standardThreeForm`) with the five definitions they need
(`elementaryThreeForm`, `standardThreeForm`, `pullbackThreeForm`, `g2`, `g2LieAlgebra`, all with real
bodies) and one proved `example` (`−Id ∉ g2`, which needs the value `φ₀(e₁, e₂, e₃) = 1` and so tests
that `standardThreeForm` is nonzero and `g2` proper). No padding, no sorry'd data, no `set_option`.
The imports are five individual Mathlib and Tau Ceti modules, all present at the pins of the
worktree's manifest (Tau Ceti `f98bd9c3c20`, Mathlib `9a422c5b432`). I left the file unchanged.

**Signature check.** I elaborated a scratch copy of `Suggested.lean` with `#check @name` for all 11
declarations (`lake env lean`, exit 0). The file has no section `variable`s; every elaborated type
agrees with its README statement (§1.1: for `h`, `φ = h*φ₀`, any matrix `G` and real `c` with
`c² = det G`, the identity for all `u, v` iff `G = hᵀh ∧ c = det h`; §1.2: `g2 : Subgroup (GL (Fin 7)
ℝ)`, `g2LieAlgebra : Submodule ℝ (Matrix (Fin 7) (Fin 7) ℝ)`, `∀ h ∈ g2, ↑h ∈ specialOrthogonalGroup
(Fin 7) ℝ`, `IsCompact ↑g2`, `∀ a ∈ g2LieAlgebra, aᵀ = −a`, `finrank = 14`, `IsOpen (Set.range …)`).
Nothing changed.

**Library names.** A second scratch file with `#check` of every library declaration the README names
elaborated (`lake env lean`) for every one in a module built at the pin; the seven in modules without
built objects
(`CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`,
`TauCeti.IntegralLattice.k3Lattice`, `TauCeti.IntegralLattice.IsPrimitiveEmbedding`,
`TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`,
and the new `TauCeti.CayleyDickson.associativeForm`) I read at the pin in their files with their
namespaces. All exist.

## Supplier replacements and duplication removals

No target was deleted: the duplication sweep found no second owner.

- **By object, open heads and main** (`roadmaps grep` over the 504 open pull requests and main, and a
  direct grep of main): G₂-structures, G₂-forms and G₂-holonomy, Calabi–Yau cones, hypersymplectic
  structures, twisted connected sums, polarising lattices, Candelas–de la Ossa, Beauville–Bogomolov,
  Fujiki, Riemann–Roch polynomials and Lagrangian fibrations occur in no other roadmap.
  "Asymptotically conical/cylindrical" occurs only in MeanCurvatureFlowDictionary (ends of
  hypersurfaces) and in a scope sentence of HyperkahlerAndQuaternionKahlerGeometryDictionary, whose
  "Outside this roadmap" leaves compact irreducible holomorphic symplectic manifolds and AC
  Calabi–Yau metrics out. "K3^[n]-type" occurs in MotivesAndAlgebraicCycles (a scope Check citing
  Charles–Markman) and its open revisions, used, not defined. "Holomorphic symplectic manifold" is
  used without definition by SeveralComplexVariablesDictionary (WKB algebroids) and
  DonaldsonThomasTheoryDictionary. CalibratedGeometry puts exceptional holonomy outside its scope.
- **At the pins:** no Tau Ceti or Mathlib declaration states G₂, the coordinate form φ₀, a G₂-structure,
  a Calabi–Yau or hyperkähler carrier, or a Fujiki constant (`library-matches.md` gives no match; the
  pinned files grepped by object). Tau Ceti does have the octonionic trilinear form
  `TauCeti.CayleyDickson.associativeForm` (`g(u × v, w)` on the imaginary octonions,
  `TauCeti/Algebra/CayleyDickson/Imaginary.lean`), on another carrier than the coordinate φ₀ on
  `Fin 7 → ℝ` and with no G₂ group: it is now named as a comparison in §1.2, in "Scope and ownership"
  and under "From Tau Ceti".
- **Ownership against open work:** the three open suppliers read at their heads; definite triples,
  hyperkähler structures and rotations are HyperkahlerAndQuaternionKahlerGeometryDictionary's and
  cited. §1.4 (positivity of definite triples) belongs with that roadmap's Layer 0, which is still a
  pull request, so it is stated here with the sentence saying where it belongs, as the brief requires.

## Fixes made in the port

Each is a small correction or a clarification; no statement of a layer changed.

1. **Summary, undefined symbols.** Headline 1 names vol ("the unit volume form of g positive for that
   orientation"); headline 2 says `ω_a ∧ ω_b = 2 Q_ab μ` with `det Q = 1` and g_ω the metric with
   volume form μ for which every ω_a is self-dual (from §1.4 and HyperkahlerAndQuaternionKahlerGeometryDictionary
   §0.2); headline 4 names q_X as the primitive integral Beauville–Bogomolov–Fujiki form, the range
   `α ∈ H²(X; ℚ)` and the Todd classes `td_k` (from §§9.2 and 9.5). A reader could not evaluate the
   three formulas cold.
2. **Exact supplier ids.** The Needs lines of §§5.3, 6.1, 6.2, 9.3 and 9.7 and the Dependencies of
   Layers 5, 6 and 9 cited the four supplier additions as "SpinGeometry Layer 4 (its section on spin
   diffeomorphisms)" and the like, which the tools read as an edge to the whole layer. They now cite
   SpinGeometry §4.5, RiemannianGeometry §1.4, ComplexKahlerGeometry §1.5 and ComplexComparisonPartII
   §C-1.6, the ids the units carry on this branch (headings checked at `2c2cc45`).
3. **Supplier contracts.**
   - "the last section of Layer N" removed from the four addition entries: it stops being true as
     soon as the supplier grows.
   - The grouped "From completed roadmaps" and "From the other named roadmaps" became one `### From …`
     subsection per supplier (17 subsections), the shape the brief asks for.
   - K3Surfaces: §9.1's Needs cites K3Surfaces §§1.1 and 2.1, but the contract listed §1.1 only for
     9.3 and §2.1 without 9.1; both now list 9.1.
   - SpinGeometry: the bare "§4.2" inside the §4.5 entry now reads "SpinGeometry §4.2", which a tool
     could otherwise read as this roadmap's §4.2 (ACyl Calabi–Yau threefolds).
   - ExceptionalThetaCorrespondencesForG2 §0.1 and ComplexCurveModuli §2.3 got their one-line
     descriptions (read on main: "The octonion model of G₂", split over any field; "Proper families,
     base change and Cartesian morphisms", which defines restricted analytic nodal families).
4. **CdlO90.** The References said "its text not consulted", which is process narrative. §3.4 now cites
   "CdlO90, as presented in CH13, Example 4.4", and the References say the paper is cited through that
   example. The mathematical content is unchanged (CH13, Example 4.4 and CH24, Theorem C (1) are what
   the accepted review checked the facts against).
5. **Octonion comparison** (above).

The README was already in the target order (overview with `**Summary.**`, `## How to read the
build`, Conventions, Layers 1–9 each ending with Examples and Dependencies, Downstream consumers,
Scope and ownership, Exact supplier contracts, References), so no reordering was needed.

## Checks

Dependency check, on the committed README:

```
depcheck: 134 roadmaps, 655 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check, on the committed README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the changed Needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.3 | SpinGeometry §4.5 | yes (`### 4.5 Spin diffeomorphisms (G4.5)`) | yes | the diffeomorphisms preserving a spin structure form a subgroup; final maps of diffeotopies preserve every spin structure |
| 6.1 | RiemannianGeometry §1.4 | yes (`### 1.4 The Riemannian holonomy group and the holonomy principle`) | yes | `Hol_x(g) ⊂ O(T_x M)`, conjugation under base point, frame and diffeomorphism; the holonomy principle with uniqueness |
| 6.2 | SpinGeometry §4.5 | yes | yes | as for 5.3: Diff₀(M) lies in the group preserving P |
| 6.2 | RiemannianGeometry §1.4 | yes | yes | naturality `Hol_y(f*g) = (d_y f)⁻¹ Hol_(f(y))(g) (d_y f)` and `Hol(c²g) = Hol(g)` |
| 9.3 | ComplexKahlerGeometry §1.5 | yes (`### 1.5 Families of compact complex manifolds and deformation equivalence`) | yes | families as proper surjective holomorphic submersions onto connected bases; equivalence relation; deformation equivalent manifolds diffeomorphic |
| 9.7 | ComplexComparisonPartII §C-1.6 | yes (`### C-1.6 Normal complex spaces`) | yes | normal at a point: stalk an integrally closed domain; normal spaces are reduced; manifolds are normal |

## Adversarial pass (the reread)

Values recomputed by me in the reread; the accepted review's full table (every layer) stands, and
these rows cover the statements I touched and the ones I re-derived.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary 1 / §1.1 scaling | `8φ₀ = (2Id)*φ₀`; c = −1 | `g = ⟨2u, 2v⟩ = 4g₀ = 8^(2/3) g₀`, `vol = 2⁷ = 8^(7/3)`; `B_(cφ) = c³B_φ` with `g′ = ag`, `vol′ = a^(7/2)vol` gives `a^(9/2) = c³`, `a = c^(2/3)`; `(−Id)`: `⟨−u, −v⟩ = ⟨u, v⟩`, `det = −1` | true | vol named in Summary |
| §1.1 last Check | `(λId, λ⁻¹)`; h = 2Id | `λ⁻² = λ⁷ ⇔ λ⁹ = 1 ⇔ λ = 1`; `det(4Id) = 4⁷ = 2¹⁴ = (2⁷)²` | true | none |
| §1.3 splitting | `Ω₀ = dz₁dz₂dz₃` | `Re Ω₀ = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶`, `Im Ω₀ = dx²⁴⁷ + dx²⁵⁶ + dx³⁴⁶ − dx³⁵⁷`; `ω₀²/2 − dx¹ ∧ Im Ω₀ = e²³⁴⁵ + e²³⁶⁷ + e⁴⁵⁶⁷ − e¹²⁴⁷ − e¹²⁵⁶ − e¹³⁴⁶ + e¹³⁵⁷ = ψ₀` | true | none |
| §1.2 third Check | α = (π, 0, 0) | `z₁ ↦ −z₁` sends `dx²`, `dx³` to their negatives: `e²⁴⁶ ↦ −e²⁴⁶`, `Re Ω₀ ↦ −Re Ω₀` | true | none |
| §1.4 β and positivity | θ standard, v = ∂₀ | `ι_v θ = (dx¹, dx², dx³)`; `Σ ε_abc ι_vθ_a ∧ ι_vθ_b ∧ θ_c = 2(dx²³∧ω_I + dx³¹∧ω_J + dx¹²∧ω_K) = 6 dx⁰¹²³` (permutations (2,3,0,1), (3,1,0,2), (1,2,0,3) all even), so `β_θ(∂₀, ∂₀) = dx⁰¹²³` | true | none |
| §1.4 metric, ω = Aθ | A ∈ SO(3); A = 2·Id | SO(3): `s = Aᵀt`, `ds¹²³ = dt¹²³`, `φ_ω = φ_θ` in s, metric `Σ(dtᵃ)² + g`; 2θ: pullback by `Id ⊕ √2 Id` gives `dt² + 2g`, and HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 gives `g_(2θ) = 2g` | true | none |
| Summary 2 / §7.2, `∗φ_θ` | θ standard | `ψ₀ = μ + dt²³∧ω_I + dt³¹∧ω_J − dt¹²∧ω_K` under `(e¹…e⁷) = (dt, dx)`; pullback by `t¹, t² ↦ −t¹, −t²` (det 1) gives `μ − dt²³∧ω_I − dt³¹∧ω_J − dt¹²∧ω_K`; then `d∗φ = Σ dtᵇᶜ ∧ d(Q⁻¹ω)_a`, zero iff each `d(Q⁻¹ω)_a = 0` | true | Q, μ, g_ω defined in Summary |
| §7.2 last Check | `f = 1 + ½ sin x⁰` | `(f dx⁰³ + dx¹²)² = 2f dx⁰¹²³`; mixed wedges 0; `Q⁻¹ = f^(1/3) diag(1, 1, 1/f)`; `d(f^(1/3)ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³` | true | none |
| §4.2 first Check | model cylinder | `(du − idt)∧(du + idt) = −2i dt∧du`; `σ∧σ̄ = ω_J² + ω_K² = 4 vol`; `(i/8)(−8i) = 1`; `ω_∞³ = 3 dt du ω_I² = 6 dt du vol` | true | none |
| §4.2 orientation clause | IJ = K | `ω_J(Iu, v) = g(JIu, v) = −ω_K(u, v)`, `ω_K(Iu, v) = g(KIu, v) = ω_J(u, v)`, so `σ(Iu, v) = iσ(u, v)`: type (2, 0) | true | none |
| §8.3 | general ϑ; ϑ = π/2; flat ℝ⁴ map | `e^(iϑ)(ω^I − iω^J) = (cos ϑ ω^I + sin ϑ ω^J) + i(sin ϑ ω^I − cos ϑ ω^J)`; `det A_ϑ = (−cos²ϑ − sin²ϑ)(−1) = 1`; `x¹ ↔ x², x³ ↦ −x³` pulls `(ω_I, ω_J, ω_K)` to `(ω_J, ω_I, −ω_K)` | true | none |
| §3.4 dilation | `δ_λ` | fixes E pointwise, so `∫_E δ_λ*ω = a`; cone radius `∝ abs(z)^(2/3)` scales by `λ^(2/3)`, `δ_λ*g₀ = λ^(4/3) g₀`; `λ^(−4/3)δ_λ*g` has size `λ^(−4/3)a` and cone g₀ | true | CdlO90 citation made secondary |
| §9.2 Beauville form | `α = λσ + β + λ̄σ̄` | type-(2n, 2n) part of `α²(σσ̄)^(n−1)`: `β²(σσ̄)^(n−1) + 2λλ̄(σσ̄)ⁿ`; second term `(1 − n)λλ̄`; total `(n/2)∫β²(σσ̄)^(n−1) + λλ̄`; `f(σ + σ̄) = 1` | true | none |
| §9.4 polarisation | `tα + β`, `q(α) = 0` | `c(2t q(α, β) + q(β))ⁿ` has tⁿ-coefficient `2ⁿ c q(α, β)ⁿ`; left side `C(2n, n)∫αⁿβⁿ` | true | none |
| Summary 4 / §9.5 | K3; K3^[2] | `t/2 + 2`; `(t/2 + 3)(t/2 + 2)/2 = (t + 6)(t + 4)/8`, value 3 at 0, leading `1/8 = 3/4!`; `∫l²m² = (c/3)(q(l)q(m) + 2q(l, m)²) = 2` with c = 3 | true | q_X, td_k named in Summary |
| §9.6 cardinality | `k = 𝔽̄_p`; `abs(k)` above the continuum | `abs(K̄) = abs(k)^ℵ₀`: continuum for `𝔽̄_p`; `K ↠ k` through R forces `abs(K) ≥ abs(k)`, so no embedding in ℂ for larger k | true | none |
| §1.2 octonion comparison | Tau Ceti `associativeForm` | read at the pin: `cross.compr₂ imaginaryForm`, alternating by `associativeForm_swap`/`_rotate`, defined on the whole Cayley–Dickson double, no group G₂ | comparison only, no duplication | named in §1.2, Scope, From Tau Ceti |

## Unresolved

- **ComplexComparisonPartII §C-1.6.** The open pull request that adds SeveralComplexVariablesDictionary
  (and its board package) adds a different unit ("holomorphic vector fields and holomorphic
  submersions of complex spaces") under the same id. The second to merge renumbers its addition and
  its citations (here: §9.7's Needs, the Layer 9 Dependencies, Scope and the ComplexComparisonPartII
  contract).
- **End goal.** The accepted review's question for the humans (is there one result the dictionary was
  written for first?) stands; the files give none, so the Summary names none.
- **CdlO90** stays uncertified in the manifest; the README now cites it through CH13, Example 4.4.
- **Ownership against open pull requests** was checked through the search of all open heads and by
  reading the three open suppliers and SeveralComplexVariablesDictionary at their heads, not by
  reading every open roadmap.

## Filed text

The filed text (board issue 41467) is a dictionary of 22 definitions, each with its Checks, under
three filed layers. One row per filed definition.

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Calabi–Yau cone | §2.3, with §§2.1–2.2 | reworded: the normalisation of §2.1 (CalibratedGeometry §5.3, constant rescaling of the papers' `ω₀ⁿ = i^(n²) Ω₀ ∧ Ω̄₀`); `ω₀ = (i/2)∂∂̄r²`, which is the filed `(1/2)dd^c r²` for `d^c = (i/2)(∂̄ − ∂)`; the three Checks same |
| Asymptotically conical Kähler metric | §3.2, with §3.1 | same; Check 1 located at CH13, Examples 4.1 and 4.5 |
| Asymptotically conical Calabi–Yau manifold | §3.3 | same |
| Candelas–de la Ossa metric | §3.4 | reworded: defined by its properties with size the area of E; the explicit potential, existence and uniqueness cited (CdlO90 through CH13, Example 4.4) |
| Asymptotically cylindrical Calabi–Yau manifold | §4.2 | corrected: REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~2/F01 (filed: "a compact K in V … a diffeomorphism Psi … → V minus K"; now also "such that `V ∖ Ψ((1, ∞) × S¹_ζ × Σ)` is compact", with decay `O(e^(−λt))`) |
| Definite triple of 2-forms | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 (opening of Layer 7) | same normalisation `ω_a ∧ ω_b = 2Q_ab μ`; the filed Checks are §0.2's; the filed "HyperkahlerAndQuaternionKahlerGeometry" is the roadmap the board named HyperkahlerAndQuaternionKahlerGeometryDictionary |
| G₂-structure | §5.1, with §§1.1–1.2 | moved: the linear algebra and its Checks to §§1.1–1.2; the spinor correspondence a cited fact; the linear headline in `Suggested.lean` |
| Hypersymplectic structure | §7.1 | same |
| G₂-holonomy metric | §6.1 | corrected: REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary/C02 (filed: "iff (on a spin manifold) it carries a nonzero parallel spinor"; now "… a nonzero parallel spinor for some spin structure") |
| Moduli space of G₂-holonomy metrics | §6.2 | reworded: "isotopic to the identity" is the diffeotopy subgroup Diff₀(M); spin diffeomorphisms cited: SpinGeometry §4.5 |
| Polarising lattice | §8.2, with §8.1 | same; the "usual hypotheses" sentence a cited fact with split locators |
| Torsion-free G₂-structure | §5.2 | same |
| Torsion-free hypersymplectic structure | §7.2 | corrected: REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary/F02 (filed: "equivalently (a lemma) the 3-form … is a torsion-free G₂-structure"; now "equivalently, for ω positive at every point (§1.4), …") |
| Twisted connected sum | §8.4, rotation §8.3 | corrected: REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~3/F01 (filed: "the truncations at neck length T of S¹ × V_± … exchanging the extra circle with the circle of the cylindrical end"; now the external circle of each side has the length ζ∓ of the other's internal circle, with the gluing map `F(θ, t, u, x) = (u, 2T + 2 − t, θ, r(x))`); the filed Check 1 map `(α, −t, θ, r(x))` is the case c = 0 of the first Check |
| Homotopy of G₂-structures | §5.3 | same; spin variant through SpinGeometry §4.5, isotopies through `TauCeti.Diffeotopy` |
| Beauville–Bogomolov–Fujiki form | §9.2; ℓ-adic transport §9.6 | moved: the ℓ-adic transport has its own section, the lifting and comparison data and the independence question explicit, as filed |
| Fujiki constant | §9.4 | same (existence Fujiki's relation, an input, as filed) |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~2/F03 (filed: "S^[n] of n points on a K3 surface S … for n = 1 these are the K3 surfaces"; now S projective, "a manifold of K3^[1]-type is a K3 surface" and "every projective K3 surface is of K3^[1]-type" as targets, every K3 surface a cited fact); deformation equivalence cited: ComplexKahlerGeometry §1.5; the filed ComplexCurveModuli Layer 2 a comparison through its §2.3 |
| Riemann–Roch polynomial of a hyper-Kähler manifold | §9.5 | same; Hirzebruch–Riemann–Roch from IndexTheory §7.3, the filed SchemeAndStackFoundations §5.8 kept as the algebraic comparison |
| Lagrangian fibration | §9.7 | same; normal complex spaces cited: ComplexComparisonPartII §C-1.6; Matsushita's theorems cited, as filed |
| Hyperkähler manifold | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §§1.1, 1.2 | same (its §1.2 asks the four-dimensional triple to be oriented) |
| Hyperkähler rotation | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 | same |

Citations as filed: "HyperkahlerAndQuaternionKahlerGeometry", "MinimalModelProgram" and
"LengthSpacesAndPointedLimits" follow to the names the board gave them (each with "Dictionary").
"CanonicalKahlerMetrics (proposed)" exists nowhere; its objects are §§2.1 and 3.3 here. The filed
suppliers SmoothBundlesConnections B5 (holonomy), SpinGeometry Layer 4 and ComplexComparisonPartII
(complex analytic spaces) are cited at RiemannianGeometry §1.4 (with SmoothBundlesConnections §B5.2),
SpinGeometry §4.5 and ComplexComparisonPartII §§C-1.1 and C-1.6; ComplexKahlerGeometry at §1.5 among
its other sections; FourManifolds (filed for orientations) is not needed, orientations coming from
Mathlib and HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2. The filed rule "Suggested.lean
declares the definitions that the pinned libraries can already express, and the checks as
statements" is carried as the brief's acceptance-test form: the definitions and Checks are README
targets, and the file states the headline that is statable.

The port changed no filed statement: the Summary clarifications and the exact supplier ids touch the
wording of the overview and of Needs lines only.

## Beyond the filed text

- Layer 1 (§§1.1–1.4): linear G₂-forms, the group G₂ and its open orbit, the SU(3) and
  definite-triple splittings.
- §2.1 (Calabi–Yau manifolds), §2.2 (cones), §3.1 (AC Riemannian), §4.1 (ACyl Riemannian), §8.1
  (building blocks), §8.3 (ϑ-hyperkähler rotations) and §9.1 (IHS manifolds), each a section of its
  own.
- §9.6's sheaf-moduli instance; the Douady-space cited fact of §9.3.
- The four supplier units on this branch: RiemannianGeometry §1.4, SpinGeometry §4.5,
  ComplexKahlerGeometry §1.5, ComplexComparisonPartII §C-1.6.
- `Suggested.lean`: the linear G₂ headline with one proved test.
- This port: the comparison with Tau Ceti's `TauCeti.CayleyDickson.associativeForm` in §1.2.

## Doubts about the filed text

None new. The earlier rounds corrected the five filed statements listed above after review findings,
and those corrections stand. The source error the accepted review recorded is carried forward:
FY17, Lemma 2.2 (printed p. 5) asks only that the triple span a maximal definite subspace, where
positivity is needed (§1.4, third Check: `(ω_I, ω_J, −ω_K)` gives signature (3, 4)). Slips corrected
in this port: none in filed statements.


Pull request: #9035 (roadmap/ricci-flat-manifolds-and-special-holonomy-dictionary at 4113bca)
