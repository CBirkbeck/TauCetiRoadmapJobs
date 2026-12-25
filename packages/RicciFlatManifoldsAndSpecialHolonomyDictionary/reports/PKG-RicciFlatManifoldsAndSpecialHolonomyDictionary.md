# PKG-RicciFlatManifoldsAndSpecialHolonomyDictionary

The accepted design (nine layers, 31 sections) is written out as `README.md`, `Suggested.lean`,
`metadata.toml` and `sources.toml`. Four supplier units are under `additions/`, and
`additions.json` has five records (the four units plus §1.4 of this roadmap). The plan is unchanged:
each of its five `gaps` entries is realised, and none turned out to be stated already.

## Headline theorems

The four statements of the Summary:

| headline | status | Lean name, or what it lacks |
| --- | --- | --- |
| Linear G₂ (§§1.1–1.2): the stabiliser G₂ of φ₀ in GL(7, ℝ) lies in SO(7), is compact and has dimension 14 (its Lie algebra lies in 𝔰𝔬(7)), and the orbit of φ₀ is open | stated | `g2_le_specialOrthogonalGroup`, `isCompact_g2`, `g2LieAlgebra_le_skew`, `finrank_g2LieAlgebra`, `isOpen_range_pullbackThreeForm_standardThreeForm`; definitions `elementaryThreeForm`, `standardThreeForm`, `pullbackThreeForm`, `g2`, `g2LieAlgebra` |
| Hypersymplectic structures (§§1.4, 7.1–7.2): `dt¹²³ − Σ dtᵃ ∧ ωₐ` is a closed G₂-structure on X × T³, and it is coclosed iff `d(Q⁻¹ω) = 0` | not statable at the pins | It needs the metric `g_φ` of a G₂-structure as a smooth Riemannian metric (built in §5.1, a heavy definition) and the Hodge star of that metric. The pinned `TauCeti.SmoothForm.hodgeStar` takes the metric as given. It also needs the definite triples of HyperkahlerAndQuaternionKahlerGeometryDictionary, which the pins lack. |
| Matching condition (§§8.3–8.4) | not statable at the pins | It needs ACyl Calabi–Yau threefolds and hyperkähler K3 surfaces. The pins have only algebraic K3 surfaces over a field (`TauCeti/AlgebraicGeometry/K3Surface`). |
| Riemann–Roch for IHS manifolds (§9.5) | not statable at the pins | It needs Todd classes of a compact complex manifold, `χ(X, L)` of a holomorphic line bundle and integration of top-degree classes. None of these is at the pins (grep for Todd classes finds only unrelated modules). |

The module docstring of `Suggested.lean` names the three that are not statable, with what each lacks.

## What the README could not support

- Only the linear G₂ headline is in Lean; the other three are README targets, for the reasons in the
  table above.
- `Suggested.lean` states the metric and orientation of a G₂-form through `g2 ≤ SO(7)`. The
  formula `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g(u, v) vol` is a finite computation on φ₀ and stays a Check of
  §1.1. The README states it in general.

## Supplier additions

| slug | supplier, layer | id | title |
| --- | --- | --- | --- |
| riemannian-holonomy | RiemannianGeometry, Layer 1: curvature and connection algebra | 1.4 | The Riemannian holonomy group and the holonomy principle |
| spin-diffeomorphism | SpinGeometry, Layer 4: Spin lifts, obstruction and classification | 4.5 | Spin diffeomorphisms (G4.5) |
| deformation-equivalence | ComplexKahlerGeometry, Layer 1: complex structures and type calculus (K1) | 1.5 | Families of compact complex manifolds and deformation equivalence |
| normal-complex-space | ComplexComparisonPartII, Layer C-1: Analytic local foundations | C-1.6 | Normal complex spaces |
| positive-definite-triples | this roadmap, Layer 1 | 1.4 | Positive definite triples and their G₂-forms |

- **Ids.** I took each id from `additions.accepted_ids`, which returns exactly one id per layer:
  `['1.4']`, `['4.5']`, `['1.5']`, `['C-1.6']`. `apply_package` places the units under these ids,
  and `package_problems` returns `[]`.
- **Two adders of ComplexComparisonPartII §C-1.6.** The open pull request that adds
  SeveralComplexVariablesDictionary (#8696) also adds a §C-1.6 to ComplexComparisonPartII: "Holomorphic
  vector fields and holomorphic submersions of complex spaces", a different subject. The second
  of the two to merge renumbers its addition and its citations. That pull request revises a roadmap
  on main, so it is not a dependency.
- **"R1.4".** RiemannianGeometry uses the label "R1.4" for its §2.2 (normal-coordinate jets). The
  check treats `1.4` as free, and no roadmap cites `RiemannianGeometry §1.4`
  (`roadmaps grep` finds no match).
- **Positivity of definite triples.** Its owner, HyperkahlerAndQuaternionKahlerGeometryDictionary, is
  still a pull request, so this section stays §1.4 of this roadmap. A sentence there says it belongs
  at the end of that roadmap's Layer 0.
- **No `.lean` units.** The four suppliers' `Suggested.lean` files are acceptance tests of headline
  theorems. These definitions with their basic facts are not headlines, so the units are README text
  only.
- **Supplier section checks.** I ran `gate --sections` on each supplier README with its unit applied
  : 0 findings against main for all four. On main, ComplexComparisonPartII alone
  reports 2 findings, which are older than this change.
- **Citation form.** Prose, Scope and ownership and the supplier contracts cite the units as
  `RiemannianGeometry §1.4`, `SpinGeometry §4.5`, `ComplexKahlerGeometry §1.5` and
  `ComplexComparisonPartII §C-1.6`. The `*Needs:*` lines use the layer form ("SpinGeometry Layer 4
  (its section on spin diffeomorphisms)"), because the section check reads suppliers as they are on
  main, without the package's units.

## Corrections applied

- **C01 (review notes; §9.6).** The relative-moduli datum is now stated "for every embedding
  `ι : K̄ → ℂ`". Such an embedding exists exactly when `|k| ≤ 2^ℵ₀`, since K̄ has characteristic 0 and
  cardinality `|k|^ℵ₀`; `k = 𝔽̄_p` is the example.
- **N01 (§3.2).** "CH13, discussion after Example 4.1" now reads "CH13, Example 4.1". The manifest
  locator is changed to match.
- **N02 (Conventions, §1.1, contracts).** The pointwise Hodge star of forms is Tau Ceti's
  `Orientation.formHodgeStar`, the exterior-power star `Orientation.hodgeStar` transported to
  continuous alternating forms. On manifolds it is `TauCeti.SmoothForm.hodgeStar`. Both are checked
  at the pin.
- **The review's question (§9.3).** For non-projective S I added a cited fact: the Douady space is a
  compact connected IHS manifold of dimension 2n (Huy99, 2.2, printed pp. 13–14). I read it at Huy99
  lines 518–533. The filed Check stays as corrected by F03 (projective S).
- **Diff₀(M) (§§5.3, 6.2).** The design used "the identity component Diff₀(M)" in a chain that needs
  "isotopic to the identity". Diff₀(M) is now the subgroup of final maps of smooth diffeotopies:
  `TauCeti.Diffeotopy`, a subgroup by `TauCeti.Diffeotopy.trans` and `.symm`, as the filed text
  says. It lies in the identity component (GeometricTopology §3.1). Equality with the identity
  component would need the smoothing of paths, which GeometricTopology §3.1 attributes to
  TeichmullerGeometry §0.2, so I do not claim it. SpinGeometry §4.5 proves that diffeotopies
  preserve every spin structure, so the chain Diff₀ ⊂ spin diffeomorphisms ⊂ Diff holds.
- **Process wording.** The "A section the package adds" entries of the contracts now cite the
  supplier sections by id, timelessly. "Exact supplier contracts" no longer appears as a locator in
  §§5.3, 6.x, 9.3 and 9.7.
- **Layout.** The overview was 607 words. The layer guide now stands under `## How to read the
  build`, which leaves the overview at 484 words. "How it sits" names five roadmaps.
- **Library names in §1.1.** The Needs line and the contracts add `Matrix.detRowAlternating` and
  `AlternatingMap.toContinuousAlternatingMap`, which the Lean definitions use. The contracts add
  `TauCeti.Diffeotopy` and its `trans`/`symm`, and `TauCeti.SmoothForm.hodgeStar`.

## Notions moved down from later roadmaps

None.

## Duplication sweep

I searched main and the 500 open roadmap heads by object with `roadmaps grep`. The board packages
index lists no package under review. Terms searched: G₂-structure; holonomy group; deformation
equivalence; normal complex/analytic space; spin diffeomorphism; Fujiki constant or relation;
Beauville–Bogomolov; Calabi–Yau cone; twisted connected sum; hypersymplectic; Lagrangian fibration;
asymptotically conical or cylindrical; Candelas; irreducible (holomorphic) symplectic;
Riemann–Roch polynomial; K3^[n].

None of these objects is defined elsewhere. The matches are:
- holonomy of foliations (FoliationCStarAlgebras, LongitudinalIndexTheory);
- Kleinian holonomy groups (GeometricConvergenceOfHyperbolicManifolds);
- flat holonomy groupoids through SmoothBundlesConnections B5 (GaugeQuiltFieldTheory);
- irreducible symplectic *representations*;
- AC self-shrinkers (MeanCurvatureFlowDictionary);
- normal spaces used in passing (ShimuraVarieties, TropicalAndBerkovichArithmetic, and the surface
  germs of SeveralComplexVariablesDictionary);
- spin diffeomorphisms used without a definition (TangentialBordism, FourManifolds);
- K3^[n]-type used in a Check of MotivesAndAlgebraicCycles.

Removal: the design's §9.3 proved that deformation equivalence is an equivalence relation and that
it implies diffeomorphism. Both now belong to ComplexKahlerGeometry §1.5, which §9.3 cites (and
`SmoothBundlesConnections §B1.5` left §9.3's Needs line with them). Nothing else was removed. The
ownership comparison with the closest roadmaps (HyperkahlerAndQuaternionKahlerGeometryDictionary,
K3Surfaces, CalibratedGeometry) is the design's and still holds; their scope sections are
unchanged at the heads read.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `elementaryThreeForm` normalisation | e¹²³(e₁, e₂, e₃) | row matrix of (e₁, e₂, e₃) at coordinates (1, 2, 3) is I₃, det = 1; index map e¹²³…e³⁵⁶ → (0,1,2), (0,3,4), (0,5,6), (1,3,5), (1,4,6), (2,3,6), (2,4,5), signs + + + + − − − | agrees with the Conventions | none |
| `g2` (subgroup) | 1, products, inverses; −Id | closure proved in Lean; `(−Id)*φ₀ = (−1)³φ₀ = −φ₀`, `φ₀(e₁,e₂,e₃) = 1 ≠ −1` (proved `example`) | −Id ∉ G₂ | example added |
| `g2_le_specialOrthogonalGroup` | diagonal `e^(iα_j)` on (z₁, z₂, z₃) with Σα = 0; α = (π, 0, 0) | first fixes `dx¹`, ω₀, `dz₁dz₂dz₃`, det 1, orthogonal; second multiplies `Re Ω₀` by −1, so it is not in G₂ | consistent | none |
| `finrank_g2LieAlgebra`, `g2LieAlgebra_le_skew` | the 35 × 49 matrix of `a ↦ a·φ₀` on the triples i<j<k | exact rational elimination in pure Python: rank 35, kernel 14, every kernel vector skew; scalar `cI` gives `3cφ₀`, so it lies in the kernel only for c = 0 | true | none |
| open orbit | rank of the orbit differential | the same rank 35 = `dim Λ³(ℝ⁷)*` = 49 − 14 | true | none |
| `isCompact_g2` | GL topology through `(h, h⁻¹)` | h ∈ SO(7) gives `h⁻¹ = hᵀ`, so the image is bounded; it is closed as a stabiliser | true | none |
| RiemannianGeometry §1.4, holonomy and base points | n = 1; flat Tⁿ; round S²; ℝP²; flat cone of angle 2πβ | n = 1: O(1) = {±1}, but transport around a loop of a curve is +1; S²: the disc of radius ρ has area `2π(1 − cos ρ)`, which covers (0, 4π), so Hol = SO(2) = Hol⁰; ℝP²: Hol = O(2), Hol⁰ = SO(2); cone: Hol = ⟨rotation by 2πβ⟩, dense for β irrational, Hol⁰ = 1 | true | Checks written |
| RiemannianGeometry §1.4, principle | S² vector vs area form; disconnected M | SO(2) fixes no nonzero vector, so there is no parallel field; it fixes `dA`, which is parallel; uniqueness needs M connected (it is assumed) | true | none |
| RiemannianGeometry §1.4, naturality | f : N → M | `(d_y f)⁻¹ h (d_y f)` acts on `T_y N` for h ∈ Hol_(f(y))(g); `c²g` has the same connection (RiemannianGeometry §1.3) | types and claims consistent | none |
| SpinGeometry §4.5, lifts | connected M; k components | Aut(P) = H⁰(M; ℤ/2): 2 lifts, or 2^k | true | none |
| SpinGeometry §4.5, T² | R(x, y) = (−y, x) | R* on H¹(T²; ℤ/2): dx ↦ dy, dy ↦ dx (mod 2); fixes 0 and dx + dy, swaps dx and dy; R*P₀ ≅ P₀ (constant frame turned by 90°, lifted to Spin(2)) | two of four preserved | none |
| SpinGeometry §4.5, orientation | reflection of S¹; −Id on ℝ⁷ (det −1) | frame map lands in the opposite orientation, so not equivalent to P | not spin diffeomorphisms | none |
| SpinGeometry §4.5, isotopies | S¹ rotations; T⁷ translations | final maps of diffeotopies; H¹(I × M) → H¹(M) is an isomorphism at both ends | preserved | none |
| ComplexKahlerGeometry §1.5 | B = point; 0-dimensional fibres; elliptic family over ℍ; ℙ¹ vs E; ℂ²∖0 → ℂ | B a point: family = one manifold; j = 1728 and j = 0, automorphism orders 4 and 6; b₁ = 0 vs 2; fibres ℂ∖0 and ℂ | true; properness needed | Checks written |
| ComplexComparisonPartII §C-1.6 | node, cusp, double point, complex manifold | xy = 0 with x, y ≠ 0; `(y/x)² = y²/x² = x³/x² = x`, and t = y/x has t-coefficient 1, which no element of ℂ{t², t³} has; ε² = 0; ℂ{z} factorial, hence integrally closed | normal exactly where claimed | Checks written |
| §5.3, three relations | φ₀ and −φ₀ on ℝ⁷ | `(−Id)*φ₀ = −φ₀`, det(−Id₇) = −1, `vol` changes sign | not homotopic; homotopic up to diffeomorphism; not up to spin diffeomorphism | none |
| §6.2, Diff₀ ⊂ spin ⊂ Diff | T⁷ translations; −Id | translations are diffeotopy final maps; −Id reverses orientation, so it lies in Diff and not in the spin group | strict chain where expected | Diff₀ made precise |
| §9.3, cited Douady fact | S not projective | Huy99, 2.2: compact connected, dimension 2n, Kähler (Varouchas), irreducible symplectic (Beauville) | as cited | added |
| §9.6, C01 | k = 𝔽̄_p; `abs(k) > 2^ℵ₀` | `abs(W(𝔽̄_p)) = 2^ℵ₀`, embedding exists; `abs(K̄) = abs(k)^ℵ₀ > 2^ℵ₀`, none | true with the clause | clause added |
| Conventions, Hodge star | `Orientation.formHodgeStar` on k-forms, k + l = dim | its docstring at the pin: transported along `TauCeti.alternatingFormEquiv`, with `α ∧ ⋆β = ⟨α, β⟩ vol` | matches the use for `∗_φ φ` | clause added |

## Elaboration

- Command: `lake env lean <absolute path>/Suggested.lean`, run from the content checkout. Result: 5
  warnings `declaration uses 'sorry'`, at lines 124, 129, 134, 141 and 147. These are the five
  headline theorems, and there is no other message.
- `set_option`: none. Sorry'd data: none. The proved `example` (−Id ∉ G₂) and the subgroup and
  submodule closure proofs elaborate.
- Imports: the three modules `#min_imports` printed, `Mathlib.LinearAlgebra.UnitaryGroup`,
  `Mathlib.Topology.Algebra.Module.Alternating.Topology` and
  `TauCeti.Topology.Algebra.Module.FiniteDimension`. All have object files.
- `#check` comparison: I put `#check @name` for all ten declarations in one scratch copy and
  elaborated it once. The elaborated types:
  - `g2_le_specialOrthogonalGroup : ∀ h ∈ g2, ↑h ∈ specialOrthogonalGroup (Fin 7) ℝ`;
  - `isCompact_g2 : IsCompact ↑g2`;
  - `g2LieAlgebra_le_skew : ∀ a ∈ g2LieAlgebra, aᵀ = -a`;
  - `finrank_g2LieAlgebra : Module.finrank ℝ ↥g2LieAlgebra = 14`;
  - `isOpen_range_pullbackThreeForm_standardThreeForm : IsOpen (Set.range fun h => pullbackThreeForm h standardThreeForm)`.

  Each matches its README statement (§§1.1–1.2, on ℝ⁷ = `Fin 7 → ℝ`, as the Conventions say), and no
  binder was lost: the declarations take no section variables.
- Library names: every backticked Mathlib or Tau Ceti name of the README and the units was
  elaborated with `#check @…` in a scratch file, with no error. The four without object files at the
  pin were confirmed in the pinned source instead:
  `TauCeti.ComplexAnalyticSpace.ofManifold` (`Geometry/ComplexAnalyticSpace/Manifold.lean`),
  `TauCeti.IntegralLattice.k3Lattice` and `IsPrimitiveEmbedding`,
  `CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`,
  and `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`.

## Dependency check

```
depcheck: 128 roadmaps, 606 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 7d764fec28ab (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- The worker's folder scan `gates.scan_folder` reports every count 0: set_option, blob, latex,
  tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines,
  statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels,
  long-fences, layer-ids, target-ids, depcheck.
- `additions.package_problems`: `[]`.
- The never-cite names appear nowhere in the README, the Lean file or the units.
- Sources: no new work was fetched and nothing is missing. In `sources.toml` I changed three
  locators to match the README: CH13 "Example 4.1", Huy99 "2.2", Bry05 "Section 2.1".
- End goal: the filed "Why it matters for the library" names no end goal and no consumer roadmap,
  so the Summary names none.
- Ownership against open work: checked through `roadmaps grep` at the heads of the open roadmap
  pull requests, and on main. The board packages index lists no package under review.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Calabi–Yau cone | §2.3 (with §§2.1–2.2) | reworded: normalisation of §2.1; `ω₀ = (i/2)∂∂̄r²` with the d^c convention under which the filed `(1/2)dd^c r²` holds; Checks same |
| Asymptotically conical Kähler metric | §3.2 (with §3.1) | same; Check 1 locator now CH13, Example 4.1 |
| Asymptotically conical Calabi–Yau manifold | §3.3 | same |
| Candelas–de la Ossa metric | §3.4 | reworded: defined by its properties, size the area of E; potential, existence and uniqueness cited (CdlO90 uncertified) |
| Asymptotically cylindrical Calabi–Yau manifold | §4.2 | corrected: F01 (second design review): the compactness of `V ∖ Ψ((1, ∞) × S¹ × Σ)` added; decay `O(e^(−λt))` |
| Definite triple of 2-forms | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 (Layer 7 opening) | same normalisation `2Q`; the filed Checks are §0.2's |
| G₂-structure | §5.1, with §§1.1–1.2 | moved: linear algebra and Checks to §§1.1–1.2; spinor correspondence a cited fact; the linear headline in `Suggested.lean` |
| Hypersymplectic structure | §7.1 | same |
| G₂-holonomy metric | §6.1 | corrected: C02 (first design review): "a nonzero parallel spinor for some spin structure" |
| Moduli space of G₂-holonomy metrics | §6.2 | reworded: "isotopic to the identity" is the diffeotopy subgroup Diff₀(M); spin diffeomorphisms cited: SpinGeometry §4.5 |
| Polarising lattice | §8.2 (with §8.1) | same; the "usual hypotheses" sentence a cited fact with split locators |
| Torsion-free G₂-structure | §5.2 | same |
| Torsion-free hypersymplectic structure | §7.2 | corrected: F02 (first design review): "equivalently, for ω positive at every point (§1.4), …" |
| Twisted connected sum | §8.4 (rotation §8.3) | corrected: F01 (third design review): circle lengths `S¹_(ζ∓)` and the gluing map `F(θ, t, u, x) = (u, 2T + 2 − t, θ, r(x))` |
| Homotopy of G₂-structures | §5.3 | same; spin variant through SpinGeometry §4.5, isotopies through `TauCeti.Diffeotopy` |
| Beauville–Bogomolov–Fujiki form | §9.2, §9.6 | moved: ℓ-adic transport its own section; C01 clause on ι added |
| Fujiki constant | §9.4 | same |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: F03 (second design review): projective S; deformation equivalence cited: ComplexKahlerGeometry §1.5 |
| Riemann–Roch polynomial of a hyper-Kähler manifold | §9.5 | same |
| Lagrangian fibration | §9.7 | same; normal complex spaces cited: ComplexComparisonPartII §C-1.6 |
| Hyperkähler manifold | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §§1.1, 1.2 | same (§1.2 asks the four-dimensional triple to be oriented) |
| Hyperkähler rotation | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 | same |

Citations as filed:
- "HyperkahlerAndQuaternionKahlerGeometry", "MinimalModelProgram" and
  "LengthSpacesAndPointedLimits" follow to the names the board gave them, with "Dictionary"
  appended.
- "CanonicalKahlerMetrics (proposed)" exists nowhere. The objects it was meant for are §§2.1 and 3.3.
- The filed suppliers SmoothBundlesConnections B5, SpinGeometry Layer 4 and ComplexComparisonPartII
  are now cited at the new sections RiemannianGeometry §1.4, SpinGeometry §4.5 and
  ComplexComparisonPartII §C-1.6.
- ComplexKahlerGeometry is cited at the new §1.5.

## Beyond the filed text

- Layer 1 (§§1.1–1.4): linear G₂-forms, the group G₂, the SU(3) and definite-triple splittings.
- §2.1 (Calabi–Yau manifolds), §2.2 (cones), §3.1 (AC Riemannian), §4.1 (ACyl Riemannian), §8.1
  (building blocks), §8.3 (ϑ-hyperkähler rotations) and §9.1 (IHS manifolds), as sections of their
  own.
- §9.6's sheaf-moduli instance; the Douady-space cited fact of §9.3.
- The four supplier units: RiemannianGeometry §1.4, SpinGeometry §4.5, ComplexKahlerGeometry §1.5
  and ComplexComparisonPartII §C-1.6.
- `Suggested.lean`: the linear G₂ headline, with one proved test.

## Doubts about the filed text

None new.
- The earlier rounds corrected the filed statements listed above, after review findings.
- One error in a source is carried forward from the review: FY17, Lemma 2.2 asks only for a
  maximal definite triple, where positivity is needed (§1.4, third Check).
- Slips corrected in this package: none.
