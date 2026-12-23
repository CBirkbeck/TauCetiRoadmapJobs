# PORT-SymplecticContactAndFloerTopologyDictionary

- **Branch:** `roadmap/symplectic-contact-and-floer-topology-dictionary`, one commit on `ce93c2e`.
- **Head commit:** `e2b248f` (`e2b248f418bb78c79c16b3289ba356490886cf20`),
  "SymplecticContactAndFloerTopologyDictionary: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/SymplecticContactAndFloerTopologyDictionary/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.SymplecticContactAndFloerTopologyDictionary.Suggested`:

    ⚠ [5627/5628] Built TauCetiRoadmap.SymplecticContactAndFloerTopologyDictionary.Suggested (2.6s)
    warning: TauCetiRoadmap/SymplecticContactAndFloerTopologyDictionary/Suggested.lean:107:8: declaration uses `sorry`
    warning: TauCetiRoadmap/SymplecticContactAndFloerTopologyDictionary/Suggested.lean:115:8: declaration uses `sorry`
    Build completed successfully (5628 jobs).

Outcome line: `Build completed successfully (5628 jobs).` Warnings: **2**, both `declaration uses
`sorry`` (the two theorems). No other message.

## Gate

    gate SymplecticContactAndFloerTopologyDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)

## Draft pull request body

This roadmap is a dictionary of the definitions that recent research in symplectic embeddings,
Legendrian knots and three-dimensional gauge theory uses to state its theorems. It covers symplectic
capacities of subsets of `ℂⁿ` and of symplectic manifolds (Gromov width, cylindrical,
Hofer–Zehnder, Ekeland–Hofer–Zehnder and Ekeland–Hofer capacities), ellipsoid embedding functions,
full fillings and infinite staircases. It covers relative Euler and first Chern numbers of surfaces
whose boundary lies on weighted links. For Legendrian links in the standard contact three-space it
covers Maslov potentials, the Chekanov–Eliashberg algebra and its augmentations, exact Lagrangian
fillings, Lagrangian disk surgery and merodromies, with Liouville manifolds and pseudoholomorphic
polygons beside them. For closed three-manifolds with a Spinᶜ structure it covers the
Chern–Simons–Dirac functional, the blown-up configuration space, the monopole Floer complexes and
groups, and the Seiberg–Witten Floer homotopy type in Manolescu's equivariant suspension category.
Each definition is stated in the generality the papers need, with Checks that tell it apart from its
plausible wrong variants. Research theorems such as nonsqueezing, `∂² = 0` and invariance enter only
as cited facts. The roadmap names no end goal: it was filed for the 25 definitions that fourteen
papers of 2024–2026 need to state their main results, so that later roadmaps on these subjects cite
its sections instead of restating them. Its headline facts are three:
- the action spectrum of the ellipsoid `Ē(a)` is `{m a_j}`, and so `c_EHZ(Ē(a)) = min_j a_j`;
- the Chern–Simons–Dirac functional changes by `2π²([u] ∪ c₁(s))[Y]` under a gauge transformation;
- no irreducible trajectory leaves a boundary-stable reducible critical point.

`Suggested.lean` states the first, the one statable at the pins. The module docstring names the
other two and the carrier each lacks.

## Roadmaps this one depends on that are still pull requests

- EmbeddedContactHomologyDictionary (§§1.3, 1.4 and 3.1, read at the head of its pull request,
  `ad50762`; it stands directly above this roadmap in the merge order).

Every other supplier is on main: HeegaardFloer, DGFloer, SymplecticGeometry (HamiltonianReduction,
ContactGeometry, CotangentLagrangian), ConvexAnalysisAndDuality, GeneralizedCohomology,
CharacteristicClasses, AlgebraicTopology, DGAInfinity, SymplecticFieldTheory,
CombinatorialHeegaardFloer, SmoothBundlesConnections, DifferentialGeometry, ClusterAlgebras,
WrappedFukayaCategoriesDictionary, FukayaTheory, HamiltonianFloerOperations,
PseudoholomorphicCurveAnalysis, SpinGeometry, FourManifolds and SeibergWittenTheory.
SurfacesInFourManifolds, cited in prose only, is on main as well.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the acceptance-test form, and it is kept
byte for byte:
- the headline statable at the pins, as `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid`
  and `ehzCapacity_closedEllipsoid`;
- the four definitions it needs: `closedEllipsoid`, `IsGeneralizedClosedCharacteristic`,
  `closedCharacteristicAction` and `ehzCapacity`;
- the two headlines that are not statable, named in the module docstring with the carrier each
  lacks (the three-dimensional spinor bundle, and the blown-up configuration space).

There is no sorry'd data, `example`, `set_option` or padding. The file has four Mathlib imports and
uses the module system, as other folders on main do. No import or supplier needed repair.

**Binder check.** `#check @name` was elaborated once for all six declarations. They were appended
temporarily to `Suggested.lean` and built with the build command above; the file was then restored
and rebuilt.
- `closedEllipsoid : {ι} → [Fintype ι] → (ι → ℝ) → Set (EuclideanSpace ℂ ι)`.
- `IsGeneralizedClosedCharacteristic`, `closedCharacteristicAction` and `ehzCapacity` carry
  `{ι} [Fintype ι]`.
- `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` carries `(∀ j, 0 < a j)` and the
  hypothesis `IsGeneralizedClosedCharacteristic (closedEllipsoid a) γ T`. Its conclusion is
  `∃ j m, 1 ≤ m ∧ closedCharacteristicAction γ T = ↑m * a j`.
- `ehzCapacity_closedEllipsoid` carries `[Nonempty ι]` and `(∀ j, 0 < a j)`, with conclusion
  `= ⨅ j, a j`.

Each matches README §§1.1, 2.1 and 2.2 ("finite `a_j > 0`", "`n ≥ 1`"). Nothing changed.

## Supplier replacements and duplication removals

**No removals.** The duplication sweep was made by object, after the edits. It covered main, the
open heads (`roadmaps grep`, 35 patterns) and the pinned libraries.

- **No owner elsewhere, on main or at any open head:** Gromov width, cylindrical capacity,
  Ekeland–Hofer capacities, Fadell–Rabinowitz index, ellipsoid embedding function, infinite
  staircase, Maslov potential, Chekanov–Eliashberg algebra, augmentation variety, exact Lagrangian
  filling, Lagrangian disk surgery and compressing disks, merodromy, Reeb chords, Conley index,
  Chern–Simons–Dirac functional, blown-up configuration space, Seiberg–Witten Floer homotopy type,
  and the three-dimensional Spinᶜ structure.
- **Hofer–Zehnder capacity.** The hits on main and in the two open DGFloer revisions are the
  `π₁`-sensitive capacity (DGFloer §6.5 and DGFloerPartII). §1.5 already compares with it, and no
  cited DGFloer id is dropped (overlaps: none).
- **Liouville manifolds.** WrappedFukayaCategoriesDictionary §1.1 owns the finite-type case, as
  before; DGFloer only mentions them.
- **Rational homology sphere.** It is used only as a hypothesis on main (AlgebraicTopology,
  CombinatorialHeegaardFloer, GraphManifolds, HeegaardFloer, RiemannianGeometry) and at the open
  heads.
- **Relative Euler numbers.** GraphManifolds §2.4 (main) is the relative Euler number of a Seifert
  piece, a different invariant. TaubesGromov §6.1 (main) has a relative Euler degree of disc maps.
  SurfacesInFourManifolds §2.4 (main) covers normal bundles, the narrower case §4.1 already names.
  The open SuturedManifoldsAndTautFoliations (Layer 6) defines relative Euler classes of the plane
  fields of taut foliations of sutured three-manifolds. It is not in the merge order, so it is later
  than this roadmap, and its object is the class of a plane field on a three-manifold, not the
  number over a surface. §4.1 stays this roadmap's own, as the accepted plan has it.
- **Relative first Chern number.** Only EmbeddedContactHomologyDictionary §3.1 (open, earlier in
  the merge order) has it; §4.3 cites it and is the general form.
- **Global Coulomb slice.** The open BauerFurutaInvariants has a four-dimensional one; §8.3 is the
  three-dimensional slice and cites SeibergWittenTheory §4.3 for the four-dimensional gauge.
- **Equivariant graded suspension category.** It occurs nowhere. The one Spanier–Whitehead hit, in
  an open ∞-category revision, is the nonequivariant notion.

**Library declarations.** All 45 dotted or library names that the README backticks were found at
the pin by declaration grep of `.lake/packages/{mathlib,TauCeti}`. The contract file paths were
checked for `IsDGAlgebra`, `IsSymplectomorphism`, `hamiltonianVectorField`, `SpinCStructure`,
`IsLiouvilleDomain`, `IsLiouvilleCompletion`, `Flow.exitTime`, `AssociatedBundle.covariantDerivative`,
`IsCliffordCompatible`, `HasSymplecticTangentImages`, `MeasureTheory.integral`
(`Bochner/Basic.lean` line 157) and `AddCircle.fourierCoeff` (`Fourier/AddCircle.lean` line 302).

`roadmaps resolve` on the ported README found no cross-roadmap citation and no Lean name found
nowhere. It did not check library names on this host, hence the grep.

No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's.

## Review remarks applied (REV-PKG, of `b42f57c`)

- **C01 (§10.3, `σ(X)`), applied.** §10.3 now says that `σ(X)` is the signature of the
  intersection form on `H₂(X; ℚ) ≅ H²_c(X; ℚ)`. The form is nondegenerate because Lefschetz duality
  makes the cup pairing `H²_c × H² → ℚ` perfect and `H²_c → H²` is an isomorphism, with the witness
  `σ = 0` for the closed four-ball. AlgebraicTopology §6.4 is added to the Needs line of §10.3, to
  the Layer 10 Dependencies (as a sentence for §10.3) and to the AlgebraicTopology contract.
- **C02 (§5.4, citations for links), applied.**
  - The cited facts are now attributed by case: EN18 Theorems 3.8 and 3.10 and ENS02 §3 for a knot
    with one base point, and Ng03 §2.5 with EN18 Remark 3.4 for a link with one base point on each
    component. I opened EN18 (arXiv v5): Theorems 3.8 and 3.10 are stated for a knot and a base
    point, and Remark 3.4 extends to links with one base point on each component.
  - The `A′_Λ` sentence now says EN18 uses it in those two cases.
  - For several base points on a component, §5.4 now states the reduction to one base point per
    component by a change of variables. Moving a base point past a chord endpoint replaces `a` by
    `t^{±1}a`. Adjacent base points enter `∂` only through their product. `R_Λ` is free over the
    Laurent ring in the products.
- **C03 (§2.3, Borel cochains), applied.** "The Borel construction `ES¹ ×_{S¹} X` is that of
  GeneralizedCohomology §5.7 for the torus `S¹`, and its rational cohomology is the singular
  cohomology of that space", with AlgebraicTopology §2.1 for singular cohomology. The Scope line
  and the GeneralizedCohomology contract now say "the Borel construction" (§5.7 at main writes
  `ET ×_T Y`).
- **C04 (staircase name).** This was already settled before the port by RT~1a/F01: the filed name
  is restored, and CGHMP's notion stands beside it. No change.
- **N01 (Convention 1), applied.** Convention 1 now records CHLS07's `Σ dy_j ∧ dx_j` and HKO26's
  `Σ dp_i ∧ dq_i` as `−ω₀`. Conjugation exchanges them, and the model domains are invariant. I did
  not open CHLS07 or HKO26 at those lines; the forms are as the review quotes them.
- **Question 1 (`ehzCapacity` versus the minimum over `W^{1,2}` loops), answered in the text.** §2.2
  now gives the reparametrization argument in both directions:
  - A `W^{1,2}` loop is absolutely continuous.
  - Conversely, with `0 ∈ int K` and `B(ρ) ⊂ K`, `h_K(n) ≥ ρ|n|`. Reparametrizing by
    `σ(t) = ∫₀ᵗ h_K(n)` gives a `1/ρ`-Lipschitz generalized characteristic of the same action, the
    line integral of `½ ω₀(z, dz)`.

  The cited minimum (AAO14 Proposition 2.7; HK19 §2.3) is now said to be over HK19's `W^{1,2}`
  class.
- **Question 2 (end goal).** None is given. The filed "Why it matters" counts papers and names no
  headline or consumer, and no downstream roadmap cites this one. So the Summary names no end goal.

## Fixes made on the upstream read

- **Summary.** The second and third headline bullets now carry their hypotheses: a closed oriented
  Riemannian `Y` with Spinᶜ structure `s`, and connected `Y` with the perturbed blown-up flow. The
  layers make these statements under exactly these hypotheses.
- **Filed citations the package had not carried, now carried** (see the table below):
  - SmoothBundlesConnections Layer 3 becomes §B3.3: `B^t` is the exterior-power induced connection.
    It is on §8.2's Needs line and in the Layer 8 Dependencies, the contract and the Scope.
  - SeibergWittenTheory Layers 3–4 become §3.1, the four-dimensional Dirac operator of the equations
    on `ℝ × Y`. It is on §9.2's Needs line and in the Layer 9 Dependencies, the contract and the
    Scope; Layer 4 was already carried through §8.3.
  - SpinGeometry Layer 5 becomes §5.1, as a comparison in §8.2. For a spin structure, the
    chosen-factor spinor bundle, of rank two, is a Spinᶜ structure with trivial determinant, since
    `Spin(3) = SU(2)`. It stays off the Needs lines, following the precedent of CotangentLagrangian
    §2.3.
  - WrappedFukayaCategories (microlocal sheaves) becomes WrappedFukayaCategoriesDictionary §§9.3
    and 9.5, as a comparison in §6.3: a microlocal rank-one sheaf is a sheaf with microsupport at
    infinity in `Λ` whose microstalks at the smooth points have rank one. It also appears in the
    contract and the Scope.
- **Reflow.** Lines that the edits made long were reflowed, with no wording change.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GeneralizedCohomology §5.7 | yes (main) | yes | Borel construction `ET ×_T Y` for a torus |
| 2.3 | AlgebraicTopology §2.1 | yes (main) | yes | singular (relative) chains |
| 5.4 | (sources only: EN18, ENS02, Ng03) | EN18 opened | yes | EN18 Thms 3.8, 3.10 (knot, one base point); Remark 3.4 (links) |
| 6.3 | WrappedFukayaCategoriesDictionary §§9.3, 9.5 | yes (main) | yes (comparison only) | `Sh_Λ(M)`; microstalks at smooth Lagrangian points |
| 8.2 | SmoothBundlesConnections §B3.3 | yes (main) | yes | induced exterior-power connections on associated bundles |
| 8.2 | SpinGeometry §5.1 | yes (main) | yes (comparison only) | complex spinor bundle, rank 2 on a three-manifold (chosen factor) |
| 9.2 | SeibergWittenTheory §3.1 | yes (main) | yes | `D_A` on `W = W⁺ ⊕ W⁻` from SpinGeometry §6.1 |
| 10.3 | AlgebraicTopology §6.4 | yes (main) | yes | Poincaré–Lefschetz isomorphisms with boundary (prose target of §6.4) |
| 4.2, 4.3 | EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 | yes (open head `ad50762`) | yes | unchanged; headings verified |

## Dependency check

    depcheck: 85 roadmaps, 341 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The counts drift between runs as the index refreshes;
an earlier run the same hour printed 89 and 368.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against ce93c2e2eb7a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Ownership against open pull requests

Checked with `roadmaps grep` over the open heads and main (the sweep above) and `roadmaps overlaps`.
`overlaps.md` reports no open pull request changing this roadmap, no cited id that one drops, and no
id this package adds that another adds. The closest roadmaps are:
- EmbeddedContactHomologyDictionary: cited, and earlier in the merge order;
- WrappedFukayaCategoriesDictionary, HeegaardFloer and DGFloer: on main, cited;
- BauerFurutaInvariants and SurfacesInFourManifolds: nothing shared beyond the comparisons above.

This roadmap owns the five statements of the accepted plan's gap list as sections of its own
(§§4.1, 4.2, 8.1, 10.1, 10.2), each with its "belongs in" sentence. `additions.json` records them
with this roadmap as supplier, and no other folder is touched.

## Unresolved

- **The filer's addition to AlgebraicTopology.** The filed "Builds on" names AlgebraicTopology
  ("extension after §6.5: rational homology spheres") as the place of the rational homology sphere.
  The accepted plan (gap `rational-homology-spheres`, supplier this roadmap) states it here as §8.1,
  with a sentence that it belongs in AlgebraicTopology Layer 6. The port edits no other folder and
  does not re-plan, so this stays as planned. A review may raise it.
- **Main has moved.** `roadmaps resolve` read main at `751e8df`, while the branch is on `ce93c2e`.
  The worker rebases.
- **EN18 grading of `t_i`.** EN18 Remark 3.4, in my extraction of arXiv v5, prints the grading of
  `t_i` as `2 rot(Λ_i)`, while EN18 §3.1 and the README's §5.3 have `−2 rot`. The README's sign is
  recomputed in §5.3's Check (`U − D = −2 rot`). The REV-PKG review noted the same.
- **Several base points (§5.4).** The reduction is a derivation in the text, not a cited theorem;
  no source treating several base points on one component was opened.
- **Licence.** The filed licence class is "Unknown" (REV-PKG, for the human reviewers).

No suspicious passage (an instruction in data) was met.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conv. 1 `ω₀` | `u = 1, v = i` on `ℂ`; conjugation | `Im⟨1, i⟩ = 1 = ⟨J1, i⟩ = dx∧dy(∂x, ∂y)`; `dy∧dx(∂x,∂y) = −1`; `z ↦ z̄`: `dx∧d(−y) = −ω₀` | holds; CHLS07/HKO26 forms are `−ω₀` | N01 clause |
| Conv. 2 `X_H` | `H = π|z|²` | `∇H = 2πz`, `X_H = −J∇H = −2πiz`; `ω₀(X_H, v) = ⟨−J²∇H, v⟩ = dH(v)`; period `1` | holds | none |
| Conv. 4 volume | `E(1, 1)` as a manifold | Lebesgue mass `1·1/2! = ½`; top-form integral `0` | witness holds | none |
| Conv. 5 `α₀` | `∂_x` at `(0, 1, 0)` | `dz − y dx = −1`; `dz − x dy = 0` | separates the two Tau Ceti forms | none |
| 1.1 volume, `N_k` | `E(1, x)`; `B⁴(r)`; `(1, 2)`; ball; cylinder | `x/2`; `(πr²)²/2`; `1,2,2,3,4,4,5,6,6`; `⌈k/n⌉πr²`; `kπr²` | hold | none |
| 1.1 `closedEllipsoid` | `ι` one point, `a = π`; `ι` empty | closed unit disc, area `π = a`; `0 ≤ 1`, whole space | as stated (empty `ι` excluded where it matters by `[Nonempty ι]`) | none |
| 1.2 non-capacity `πρ²` | `S = (2x₁ + iy₁/2, z₂)` | `ρ(S B(1)) = ½`; monotonicity would give `π ≤ π/4` | non-example excluded | none |
| 1.2 1-normalized | `a = (2, 3)` | `B((2/π)^{1/2}) ⊂ E(a) ⊂ Z((2/π)^{1/2})` after permutation: `2 ≤ c ≤ 2` | holds | none |
| 1.4 `d` | `B(1)`, `Z(1)`, bounded→unbounded | `d(B(1)) = π`, `d(Z(1)) = 2π`; `c_Z(A) ≤ 2c_Z(A′)`; unbounded→bounded impossible (homeomorphisms keep compact closures) | 1-normalized, not normalized | none |
| 1.5 HZ ball | `F = f(π|z|²)`, `|f′| < 1` | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`; `m < πr²` attainable | `c_HZ(B²(r)) ≥ πr²` | none |
| 2.1 action | `∂B(r)`; face of `P̄(π,π)`; reversed loop | `πr²`; `½∫₀¹⟨2π(z₁,0), (z₁,z₂)⟩ = π`; `−A` | hold | none |
| 2.1 Lean theorem | route on `Ē(a)`; `Ē(1, √2)` | `γ̇ = s J∇q`, `A = ½∫s·2q = σ(T)`; `σ(T)/a_j ∈ ℤ_{>0}`; `ℤ ∩ √2ℤ = {0}` | true | none |
| 2.2 reparametrization | `B̄(r)`, `γ = re^{2πit/T}` | `n = (2π/T)γ`, `h_K(n) = 2πr²/T`, `σ(T) = 2πr² = 2A`; new speed `(2πr/T)/(2πr²/T) = 1/r = 1/ρ` | Lipschitz `1/ρ`, action kept | added (Question 1) |
| 2.2 Lean theorem | coordinate circle `j₀`; `ι` empty | `|z|² = a/π`, `q = 1`, `γ̇ = (2πi/a)γ`, action `½·a·(2π/a)(a/π) = a`; `⨅∅ = 0` vs `sInf ∅ = 0`, excluded | true | none |
| 2.3 F–R index | free orbit; unit sphere of `ℂᵏ`; `S¹/(ℤ/2)` | `1`; `k` (`ℂP^{k−1}`); `1` over `ℚ`, `∞` over `ℤ` (`H^{2j}(ℝP^∞;ℤ) = ℤ/2`) | hold | C03 wording |
| 2.4 loop space | single mode `k` | `−Jẋ = 2πkx`, `A₀ = πk|x_k|²` from `½·2π|k||x_k|²·sign k` | holds | none |
| 2.5 EH values | ball, `n = 2`, `k = 3` | `⌈3/2⌉ = 2 = ⌊4/2⌋`, `c₃ = 2πr²` | holds | none |
| 3.1 embedding fn | `X = E(1,1)`, `x = 4` | constraint `√(4/(2·½)) = 2 ≤ c ≤ 4`; `c_X(1) = 1/w = 1` | holds | none |
| 3.2 full filling | `E(1,x)` in `X`; ball in `P(1,1)` | `sup s²x/2` over `s ≤ 1/c_X` `= x/(2c_X²)`; ball volume `≤ ½ < 1` | holds | none |
| 3.3 staircase | model on `[1,2)` | rise `½ + ⅛ + … = 2/3`, limit `5/3`; outer corners `2 − 2^{−k−1}`, `k` even | holds | none |
| 3.4 stabilized | `E(1,x) × ℂ^N` | `c_{X×ℂ^N} ≤ c_X` by product with identity; `µω` divides by `µ` | holds | none |
| 4.1 rel. Euler | disc, `z^d`, `z̄` | `d` zeros of index `+1`; one of index `−1` | holds | none |
| 4.3 change of `τ` | disc, `s_{τ′} = z s_τ`, `m = 1` | `0 + 1·1 = 1` | holds | none |
| 5.1 unknot | front `±(1−x²)^{3/2}` | `y = ∓3x(1−x²)^{1/2}`; one chord, length `2`; `(f₊−f₋)″(0) = −6 ≠ 0` | holds | none |
| 5.2 tb, rot | unknot | writhe `0 − ½·2 = −1`; `½(1 − 1) = 0` | holds | none |
| 5.3 degrees | unknot chord; crossing `z = 0, z = x` | `1 − 0 + 1 − 1 = 1`; `0 − 1 = −1` | holds | none |
| 5.4 differential | unknot; odd `|t|`; odd chord | `∂(1 + t^{−1}) = 0`; `∂(ta − at) = −t∂a − (∂a)t ≡ −2t∂a`; `[a,a] = 2a²` | hold | C02 citations |
| 5.4 base-point reduction | two adjacent base points `t₁, t₂` on the unknot | every boundary path crossing one crosses both, so `w(u)` has `(t₁t₂)^{±1}`; `ℤ[t₁^{±1}, t₂^{±1}] = ℤ[s^{±1}][t₁^{±1}]`, `s = t₁t₂`, free | `∂a = 1 + s^{−1}`, `∂² = 0` | added |
| 5.5 augmentations | unknot over `𝔽₂`, `ℚ`, `t = 1` | `ε(t) = 1`; `ε(t) = −1`; `ε(2) = 2 ≠ 0`, none | hold | none |
| 6.1 cobordism | trivial cylinder | `e^sα₀|_{ℝ×Λ} = 0` | holds | none |
| 6.2 surgery model | moment map; torus period | `ω₀((−i,0),(1,0)) = Im(i) = 1 = dµ(1,0)`; `½∫_{|w|<ε}|w|^{−1}dA = πε` | hold | none |
| 6.3 merodromy | disc, two marked points; connected `L`, `t` points | `H₁(L∖T, ∂L∖T) ≅ H̃₀(two arcs) = ℤ`; `rank H₁(L,T) = b + t − 1` | hold | microsheaf comparison |
| 7.1 Liouville | `ℂⁿ`; `T*M`; symplectization | `ι_Z ω₀ = ½(x dy − y dx)`; `ι_{p∂p}(dp∧dq) = p dq`; `ι_{∂s}(e^s ds∧α + e^s dα) = e^sα` | hold | none |
| 7.2 polygons | `k = 1, 2, 3` | `dim R_{k+1} = −1 (strip, ℝ-action), 0, 1` | holds | none |
| 8.1 QHS | `L(p,q)`, `S¹×S²` | `H₁ = ℤ/p`, `ℤ` | holds | none |
| 8.2 Clifford | `ω = e₁e₂e₃`; spin structure | `ω² = e₂²e₃² = 1`; `det` of `SU(2)` on `ℂ²` is `1` | hold | comparison added |
| 8.2 `B^t` | `B ↦ B + b⊗1` | `tr(b ⊗ 1_S) = 2b` | holds | §B3.3 cited |
| 8.4 gauge change | `h = 2πiη`, `F₀ = −2πiϕ` | `¼∫h∧(2F₀ + dβ) = ½∫h∧F₀ = 2π²∫η∧ϕ`; `∫h∧dβ = −∫d(h∧β) = 0` | holds | none |
| 9.2 normal operator | `λ₁ > 0 > λ₂`; `λ₁ > λ₂ > 0` | kernel `e^{−∫Λ}` grows at both ends, cokernel `e^{∫Λ}` decays at both; second case invertible | hold | SWT §3.1 cited |
| 9.2 headline | boundary-stable `𝔞`, `λ > 0` | `r(t) = r(t₀)e^{−∫_{t₀}^tΛ} ≈ r(t₀)e^{−λ(t−t₀)} → ∞` as `t → −∞` unless `r ≡ 0` | holds | Summary hypotheses |
| 10.1 Conley index | linear flow | `N/L = D(V⁻)/S(V⁻) ∧ D(V⁺)₊ ≃ (V⁻)⁺` | holds | none |
| 10.3 `σ(X)` | closed four-ball; LES of `(X, ∂X)` | `H₂ = 0`, `σ = 0`; `H¹(Y;ℚ) = H²(Y;ℚ) = 0` gives `H²(X,∂X;ℚ) ≅ H²(X;ℚ)` | nondegenerate form | C01 |
| 10.3 cutoff | `u(a) = ½`, `u(ia) = ¼` | `F(ia) = −ia/4 ≠ iF(a) = −ia/2` | non-equivariant, excluded | none |
| 10.3 splitting | `(z g̃)^p`, `z^p = c^{−1}` | `z^p c = 1` | holds | none |

Context (item 2 of the pass): the only section variables of `Suggested.lean` are `{ι} [Fintype ι]`.
The `#check` output above shows them on every declaration, with each theorem's hypotheses in its own
signature.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Gromov width | §1.3 (embeddings §1.2) | reworded (absolute and relative width; "the smallest one" is the Check `w ≤ c`); its Needs CotangentLagrangian §2.3 is cited as a comparison (`RT-SymplecticContactAndFloerTopologyDictionary~2b/F01`) |
| Cylindrical capacity | §1.4 | reworded ("the largest one" is the Check `c ≤ c_Z`) |
| Hofer–Zehnder capacity | §1.5 | reworded (compared with Tau Ceti's `contractibleHZCapacity` and DGFloer §6.5) |
| Ekeland–Hofer–Zehnder capacity | §§2.1–2.2 | moved (characteristics to §2.1); filed Checks carried; the port adds the reparametrization argument that the absolutely continuous class has the cited minimum |
| Ekeland–Hofer capacity | §§2.3–2.5 | reworded (pseudo-index `inf_h ind_FR(ξ ∩ h(S⁺))`, the filed `h(ξ) ∩ S⁺` beside it as a Check, verified in `RT-SymplecticContactAndFloerTopologyDictionary~2b/N03`) |
| Ellipsoid embedding function | §3.1 | reworded (`vol X` as the Liouville mass, `RT-SymplecticContactAndFloerTopologyDictionary~2a/F01`) |
| Full filling | §3.2 | reworded (a supremum of volumes) |
| Infinite staircase | §3.3 | reworded (filed definition under its filed name, CGHMP's notion beside it, `RT-SymplecticContactAndFloerTopologyDictionary~1a/F01`); "SymplecticCapacitiesAndEmbeddings", a name with no roadmap, is this roadmap (§§3.1–3.2), where the board placed that text; "DifferentialGeometry (symplectic volume)" is carried as §5.5a |
| Stabilized ellipsoid embedding function | §3.4 | same |
| Relative first Chern number | §§4.1–4.3 | reworded (any complex bundle over any manifold; the filed cases are instances); "EmbeddedContactHomology" is EmbeddedContactHomologyDictionary, the name under which the board placed that text |
| Maslov potential | §5.3 (strands §5.1) | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~10/F01` (filed: "a function from the front minus its cusps … constant on each strand"; now on `Λ` minus its cusp points) |
| Legendrian contact differential graded algebra | §5.4 (augmentations §5.5) | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F03`, `/F04`, `/F09` (filed: "base points … and a Maslov potential"; now a base-pointed potential with even jumps); the port attributes `∂² = 0` and invariance by case (REV-PKG C02) and adds the several-base-point reduction |
| Lagrangian disk surgery | §6.2 | corrected: `RT-SymplecticContactAndFloerTopologyDictionary~1b/F01` (existence of surgery data a target, for `D` meeting the closure of `L` only in `∂D`); filed "Generalized Dehn twist" not used (design doubt) |
| Microlocal merodromy | §6.3 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~8/F01` and `~9/F01` (the cluster statement a cited theorem for canonical fillings; form verified in `RT-SymplecticContactAndFloerTopologyDictionary~2b/N03`); filed "Augmentation variety" not used by the definition |
| Liouville manifold | §7.1 | corrected: `RT-SymplecticContactAndFloerTopologyDictionary~2b/N03` (filed Check 4's `T*U` replaced by `T*[−n, n]`; "in general exhausted by Liouville domains" false for symplectizations, now a Check) |
| Pseudoholomorphic polygon | §7.2 | reworded (filed Checks 1–4 carried) |
| Lagrangian brane | cited: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 | cited; the cited notion takes the background as a map to `K(ℤ/2, 2)` and allows non-orientable branes, of which the filed class version is the case of a class |
| Lagrangian Floer cochain complex | cited: WrappedFukayaCategoriesDictionary §§6.2–6.5 and HeegaardFloer §5.2 | cited; WrappedFukayaCategoriesDictionary localizes along wrapping categories rather than wrapping positively, and HeegaardFloer §5.2 is the exact strip complex |
| Blown-up configuration space | §8.5 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F05` (connected `Y`; product over components otherwise) |
| Moduli space of Seiberg–Witten trajectories | §§9.1–9.2 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F05` (connected `Y`); the port carries the filed "SeibergWittenTheory Layers 3–4" as §3.1 on §9.2's Needs line (Layer 4 through §8.3) |
| Monopole Floer chain complex | §9.3 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F05` and, for filed Check 1, `RT-SymplecticContactAndFloerTopologyDictionary~2b/N03` (the `∂^u_s` term kept) |
| Monopole Floer homology | §9.4 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F05` (connected `Y`); completed groups beside the filed ones (`/F06`) |
| Seiberg–Witten Floer homotopy type | §§10.1–10.3 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~8/F03` and `~8/C01` (formal desuspension, not a space; chosen splitting of `G_s`, every `p`); object written out per `RT-SymplecticContactAndFloerTopologyDictionary~2a/C02`; the port defines `σ(X)` (REV-PKG C01) |
| Chern–Simons–Dirac functional | §8.4 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~2/C01` (filed "for flat B₀"; now `F_{B₀^t} = 0`); filed Needs "SpinGeometry Layer 5" carried as §5.1, a comparison in §8.2 |
| Seiberg–Witten configuration space | §§8.2–8.3 | corrected: `REV-DESIGN-SymplecticContactAndFloerTopologyDictionary/F05` (stabilizers for connected and disconnected `Y`); filed Needs "SmoothBundlesConnections Layer 3 (connections)" carried as §B3.3 on §8.2's Needs line, "SpinGeometry (spinor bundles)" as §5.1 |
| Builds on | Needs lines and supplier contracts | same, with the name changes above; WrappedFukayaCategories (microlocal sheaves) carried as WrappedFukayaCategoriesDictionary §§9.3, 9.5 (comparison in §6.3); "AlgebraicTopology (extension after §6.5: rational homology spheres)" **moved**: stated here as §8.1 with its "belongs in AlgebraicTopology Layer 6" sentence, as the accepted plan's gap entry names this roadmap as supplier (Unresolved) |
| Rules for this roadmap | whole README; `Suggested.lean` | same, except the `Suggested.lean` rule, carried in the acceptance-test form the brief binds (headline statements only, Checks in the README) |
| Why it matters (no end goal) | Summary | the Summary names no end goal, as none is filed |

## Beyond the filed text

Added by this port:
- the reparametrization argument in §2.2;
- the several-base-point reduction in §5.4;
- the CHLS07 and HKO26 sign clause in Convention 1;
- the definition of `σ(X)` with its witness in §10.3;
- the comparison sentences in §6.3 (microlocal rank-one sheaves through
  WrappedFukayaCategoriesDictionary §§9.3, 9.5) and in §8.2 (the spin spinor bundle of SpinGeometry
  §5.1);
- the citations SmoothBundlesConnections §B3.3, SeibergWittenTheory §3.1 and AlgebraicTopology §6.4
  (for §10.3), with their contract and Scope entries;
- the explicit hypotheses in the Summary's bullets.

One new source was opened: EN18 (arXiv v5), at Remark 3.4 and Theorems 3.8 and 3.10, for the C02
attribution. No other source was fetched. `sources.toml` is unchanged, because EN18's locators
"Remarks 3.3–3.4, Theorems 3.8 and 3.10" are already recorded there.

## Doubts about the filed text

- The filed "Generalized Dehn twist" (disk surgery) and "Augmentation variety" (merodromy) appear
  among the Needs but are used by neither definition. They are not cited, as in the design.
- The filed "Pseudoholomorphic curve count" for the Chekanov–Eliashberg algebra has no roadmap
  section. §5.4 defines `∂` combinatorially and cites the disc-count comparison to ENS02 and
  EN18 §3.1.
- Filed `∂a = 1 + t^{±1}`: in EN18's conventions it is `1 + t^{−1}` (EN18 Example 3.5), as the design
  fixed.
- The earlier doubts of the design report stand.


Pull request: #8127 (roadmap/symplectic-contact-and-floer-topology-dictionary at e2b248f)
