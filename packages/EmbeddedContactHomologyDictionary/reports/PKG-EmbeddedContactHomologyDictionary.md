# PKG-EmbeddedContactHomologyDictionary

The package expands the accepted design (`packages/EmbeddedContactHomologyDictionary/design/`,
accepted with 0 findings, one small correction C01 and two notes N01, N02) into
`packages/EmbeddedContactHomologyDictionary/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.SG"`) and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged; its
`gaps` list is empty, so the package writes no supplier addition. `sources.toml` is unchanged: no new
work is cited, all 12 entries are certified arXiv texts, and no `needs-references.toml` was written.

The README keeps all 8 layers and 23 targets (1.1–8.2) of the design, with every Check (82 in the
design, 83 here: one Check added in 1.1), every Examples and Dependencies section, the Downstream
consumers, Scope and ownership, supplier contracts and References. It has 1568 lines.

## Headline theorems

| headline | README | status | Lean name or what is missing |
|---|---|---|---|
| Mapping tori are stable Hamiltonian, and their characteristic flow is the suspension flow (any dimension) | 1.1 | stated | `TauCetiRoadmap.EmbeddedContactHomologyDictionary.isStableHamiltonian_timeForm_fiberForm` |
| The ECH index: independence of `τ`, additivity, index ambiguity, parity | 3.3 | not statable | relative first Chern number of the plane field `ξ` over a surface with boundary on orbits, relative to trivializations of `ξ` (Tau Ceti's `TauCeti.cylinderClutchingNumber` is for a cylinder in a complex bundle); braids in a tubular neighbourhood of an orbit with writhe and linking read in a trivialization, on which `Q_τ` rests (Tau Ceti's `TauCeti.OrientedPDCode.writhe` is for planar diagrams). `H₂(Y, α, β)` itself could be cut out of Tau Ceti's `TauCeti.TopPair.singularHomologyFunctor`. |
| The ellipsoid formula and the bijection onto `2ℕ` | 3.3 | not statable | the same carriers; without them it is arithmetic on `m₁, m₂, a, b` and names no object of the roadmap |
| Monotonicity: equal ECH index gives equal `ω_φ`-area | 5.3 | not statable | needs the ECH index. Its step, the fibre value `⟨c₁(V) + 2 PD(Γ), [Σ]⟩ = χ(Σ) + 2d`, has its Euler-class half in Tau Ceti (`TauCeti.SmoothMappingTorus.evalFundamentalClass_mk_eulerClass_verticalOrientation`, coefficients `ULift ℤ`). Forming `c₁(V) + 2 PD(Γ)` as one class needs an ad hoc encoding: the inverse of the cap bijection `TauCeti.HomologicalOrientation.bijective_singularCapLinearMap_intFundamentalClass` (coefficients `𝟙_ (ModuleCat ℤ)`), a homological orientation of the mapping torus, and a change of coefficients. |

`Suggested.lean` states only the first. Its module docstring names the other three and what each
lacks. It has no other declaration: the statement needs no definition beyond the pinned
`TauCeti.SmoothForm.IsStableHamiltonian`, `TauCeti.SmoothForm.characteristicVectorField`,
`TauCeti.SmoothMappingTorus.timeForm`, `TauCeti.SmoothMappingTorus.fiberForm`,
`TauCeti.SmoothMappingTorus.flow`, `TauCeti.SmoothTwoForm.IsSymplectic` and Mathlib's
`IsMIntegralCurve`.

The headline is not in the pinned Tau Ceti. `TauCeti.SmoothForm.isStableHamiltonian_of_isClosed`
asks for the contact condition of `dt` for `σ_v` at every point, and no pinned declaration proves it
for a mapping torus. Ownership: no roadmap on main or at an open head states it. The searches were
`roadmaps grep` for "stable Hamiltonian", "mapping torus.*stable", "suspension flow",
`IsStableHamiltonian|characteristicVectorField|timeVectorField`. The hits are QuantitativeOrbitMethod
("stable Hamiltonian reduction", another meaning), HyperbolicDynamics §9.2 (Anosov suspensions),
MorseNovikov (uses `timeVectorField` for Novikov theory) and progress files.

## Elaboration

`lake env lean packages/EmbeddedContactHomologyDictionary/Suggested.lean` was run from the content
checkout. Three `TauCeti.*` imports had no object files, so they were first built with
`lake build TauCeti.Geometry.Manifold.VectorField.MappingTorus TauCeti.Geometry.Contact.StableHamiltonian TauCeti.Geometry.Manifold.DifferentialForm.MappingTorus`
("Build completed successfully (10918 jobs)"). The outcome is exactly **1** `sorry` warning and no
other message:

    Suggested.lean:70:8: warning: declaration uses `sorry`

The header comes from `#min_imports`. The first header also imported
`Mathlib.Geometry.Manifold.IntegralCurve.Basic` and `TauCeti.Geometry.Manifold.VectorField.MappingTorus`,
and `#min_imports` reported both as redundant. The final header is `module` plus three
`public import` lines: `TauCeti.Geometry.Contact.StableHamiltonian`,
`TauCeti.Geometry.Manifold.DifferentialForm.MappingTorus` and
`TauCeti.Geometry.Symplectic.Manifold.TwoForm`. The file was re-elaborated with that header and gave
the same single warning. There is no `set_option`, no sorry'd data and no `example`.

**`#check @` comparison.** A scratch copy of the file had
`#check @TauCetiRoadmap.EmbeddedContactHomologyDictionary.isStableHamiltonian_timeForm_fiberForm`
appended. Its elaborated type is:
`∀ {E} [NormedAddCommGroup E] [NormedSpace ℝ E] {H} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} {M} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M] (φ : M ≃ₘ⟮I, I⟯ M) {σ : SmoothTwoForm I M} (hσ : mpullback φ _ σ = σ), σ.IsSymplectic → (timeForm φ).IsStableHamiltonian (fiberForm φ σ hσ) ∧ ∀ y, IsMIntegralCurve (fun s ↦ flow φ s y) ((timeForm φ).characteristicVectorField (fiberForm φ σ hσ))`.
All binders are in the declaration's own signature, and none was lost from a `variable` block. This
is the README 1.1 statement: Hausdorff, locally compact, any dimension, boundary allowed, `σ`
symplectic and `φ`-invariant. Nothing changed.

## Full gate on a scratch copy and the dependency check

Gate run on a scratch tree holding `README.md`, `Suggested.lean` and `metadata.toml`:

    gate EmbeddedContactHomologyDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure, `git=1`, is an artefact of the scratch copy, which is not a repository.

Dependency check, as the brief gives it:

    depcheck: 29 roadmaps, 118 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap last, after
HigherTeichmullerTheoryDictionary, and every supplier (ContactGeometry, AlgebraicTopology,
CharacteristicClasses, GeometricTopology, HeegaardFloer, MorseNovikov,
SurfaceBundlesAndMappingClassGroupsOfSpheres) is on main.

The worker's additions check (`additions.package_problems` with the worker's Python) reports
`0 []`. `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found
nowhere. Library names are outside its scope, so all 72 backticked library names of the README
were checked by grep at the pins. All exist. `CategoryTheory.ShortComplex.ShortExact.homology_exact₂`
and `homology_exact₃` (Mathlib `Algebra/Homology/HomologySequence.lean`, lines 297 and 312) were
confirmed by hand after a regex miss.

## Review notes applied

## REV-DESIGN~3/C01 (small correction) — applied

5.2 now opens: "`J` admissible and such that the sets below are finite and, for each `α`, only
finitely many `β` give a nonempty set, as in the second condition of ECH-regularity (5.1)". It says
why the condition holds for contact forms (Stokes, 4.1, with 1.3) and on mapping tori (degree,
1.3). 5.2's *Needs:* line and the Layer 5 Dependencies now name 1.3 and 4.1. `plan.json` is not
edited, as the brief requires.

## REV-DESIGN~3/N01 (note) — applied

8.1 defines `c_k = inf{L > 0 : …}` and adds: "`∅ ∈ ECC^L` exactly when `L > 0`, and for `L ≤ 0`
the complex `ECC^L` is zero and has no class `[∅]`".

## REV-DESIGN~3/N02 (note) — applied

6.2 says the `ℤ/d(Γ)` grading of `ECC` is absolute for `Γ = 0` (with `∅` in degree `0`). For
`Γ ≠ 0` it is made absolute by choosing a generator of degree `0`; another choice shifts every
degree of `ECC` and `ECĈ` by one constant.

## Other changes to the design text

- **Opening overview** rewritten to the package shape. The headlines now carry their hypotheses as
  the layers state them: nondegenerate orbits for the ECH index; the bijection onto `2ℕ` for the
  ellipsoid; `d`-nondegenerate `φ`, `d ≥ 1` and the same ends for monotonicity. The neighbours are
  cut to Tau Ceti and four roadmaps (ContactGeometry, AlgebraicTopology, HeegaardFloer, MorseNovikov).
  The layer guide is kept.
- **1.1, mapping tori.** The bullet now states the Lean generality: Hausdorff, locally compact,
  possibly with boundary, `σ` symplectic, `φ*σ = σ`. It names `isStableHamiltonian_timeForm_fiberForm`,
  gives a route through the pinned suspension-field API, and justifies surface positivity by
  `(dt ∧ σ_v)(T, e₁, e₂) = σ(e₁, e₂)` for Tau Ceti's mapping-torus orientation.
- **1.1, new Check** (negative control): with `φ = id` on `S²` and `σ = f σ₀`, where `f` vanishes at
  one point, the structure fails there.
- **3.3** now says that the orbits of `α, β`, with their iterates up to the multiplicities, are
  nondegenerate. The integrality of `μ_τ` needs this, and it is weaker than full nondegeneracy, so
  the `d`-nondegenerate use in 5.3 is covered.
- **5.3, fibre value.** The route now cites Tau Ceti for `⟨e(V), [Σ]⟩ = χ(Σ)` and proves only
  `⟨PD(Γ), [Σ]⟩ = d` (see removals below).
- **Wording.** "The direct formula is kept" became "is used here". "Later work on ECH capacities"
  became "Work on ECH capacities".

## Duplication sweep and removals

The sweep was done by object against main, the open heads (`roadmaps grep` over 320 heads) and the
pins. Searches: "orbit set", "ECH index", "periodic Floer", "embedded contact homology",
"Morse.Bott tor", "writhe", "reference cycle", "admissible orbit", "stable Hamiltonian",
"suspension flow". No roadmap states ECH, PFH, the ECH index, orbit sets of Reeb orbits, Morse–Bott
tori or ECH/PFH spectral invariants. "Writhe" hits are knot diagrams (GeometricTopology, Khovanov
family); "orbit set" hits are group-action orbit sets.

Removals and citations new at this stage, all from the pinned Tau Ceti. None deletes a target; each
replaces a proof obligation by a citation:

1. **5.3, fibre value, Euler-class half.** `⟨c₁(V), [Σ]⟩ = χ(Σ)` is Tau Ceti's
   `TauCeti.SmoothMappingTorus.evalFundamentalClass_mk_eulerClass_verticalOrientation`, for
   `TauCeti.SmoothMappingTorus.verticalOrientation` (`Geometry/Manifold/Instances/MappingTorus/EulerClass.lean`).
   That orientation is `T` followed by a basis, positive for `dt` followed by the fibre orientation,
   which is `ξ = V` oriented by `σ`. The target keeps its full statement and proves only
   `⟨PD(Γ), [Σ]⟩ = d`.
2. **1.1, route.** The suspension field `TauCeti.SmoothMappingTorus.timeVectorField`, with
   `timeForm_timeVectorField`, `eval₂_fiberForm_timeVectorField_left` and `isMIntegralCurve_flow`,
   and the kernel `TauCeti.SmoothMappingTorus.ker_bilinFormAt_fiberForm` are cited; the 1.1 route
   uses them instead of proving these facts. The headline itself is not in Tau Ceti and stays.
3. **1.1, positivity.** The orientation of the mapping torus is `TauCeti.SmoothMappingTorus.orientation`.
4. **1.4 and 5.3/7.2.** Relative singular homology of pairs (`TauCeti.TopPair.singularHomologyFunctor`)
   and the Wang connecting morphism (`TauCeti.MappingTorus.wangδ`, through
   `TauCeti.SmoothMappingTorus.homeomorphMappingTorus`) are named next to AlgebraicTopology §§2.1
   and 5.2, which remain the cited roadmap sections.
5. **5.3, S² Check support.** Detection of `H²(Y_φ)` on the fibre modulo torsion when
   `det(1 − φ_*) ≠ 0` is `TauCeti.SmoothMappingTorus.isOfFinAddOrder_of_evalFundamentalClass_fiberInclusion_eq_zero`.
6. **Compared, not consumed** (new Scope bullet). Tau Ceti's block almost complex structures on
   `(ℝ/ℤ) × Y_φ` (`TauCeti.SmoothMappingTorus.blockAlmostComplexStructure`, compatibility criterion
   `compatible_suspensionForm_blockAlmostComplexStructure_iff`) are the circle-factor counterparts
   of 1.5's admissible `J` for `(dt, ω_φ)`. 1.5 needs `ℝ × Y_φ`.

There are no notions moved down from later roadmaps and nothing the README could not support. The
statements cited rather than proved are the analytic inputs: compactness, transversality,
`∂² = 0`, invariance, adjunction and the index inequality. Each is cited with its locator, as the
design has it.

## Supplier citations (checked on main)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.5 | ContactGeometry Layer 2, §4.1 | yes (`TauCetiRoadmap/SymplecticGeometry/ContactGeometry`, "Layer 2: Reeb dynamics…", "4.1 The symplectization of a contact structure") | yes | Reeb field; symplectization |
| 1.4, 3.2, 5.3 | AlgebraicTopology §2.1, §6.4 | yes ("2.1 Relative chain quotients", "6.4 Poincaré–Lefschetz duality") | yes | relative homology; duality |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes ("5.2 Wang sequence") | yes | |
| 3.1 | CharacteristicClasses §2.2, §2.3 | yes (C2.2, C2.3) | yes | |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | |
| 1.5, 4.1 | HeegaardFloer §4.1, §4.6b, §4.6e | yes (F2.1, F2.6b, F2.6e) | yes | |
| 5.3 | MorseNovikov §1.1 | yes ("1.1 Completion coefficients and convolution") | yes | |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes ("5.3 Bundles over the circle") | yes | |

The overlap report lists no open pull request that changes this roadmap and no id it cites that an
open pull request drops.

## Adversarial pass

Rows cover every statement written or changed in this package, and the headline statements of the
overview checked against the layers. The design's rows for the unchanged text stand; see the three
design reviews.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 headline (Lean): `(dt, σ_v)` SHS, flow lines integral curves of `R` | `M = S²`, `φ = id`; `M = ℝ²`, rotation by `θ`; `M` a point (dim 0); `M` the closed disc (boundary); `M = ∅` | `Y = S¹ × S²`, `R = ∂_t`; `ker dt = 0 × T_xM`, where `σ_v = σ_x`, nondegenerate; dim 0: `ker dt = 0`, contact condition vacuous, `Y` a circle (odd dimension 1, as `IsStableHamiltonian.odd_finrank` requires); boundary: all conditions pointwise; empty: vacuous | true | none |
| 1.1 headline, characteristic field | `dt(T)`, `σ_v(T, ·)` | `1`, `0`; uniqueness via `eq_characteristicVectorField_iff` gives `R = T`; flow lines integral curves by `isMIntegralCurve_flow` | true | none |
| 1.1 surface positivity | `(dt ∧ σ_v)(T, e₁, e₂)` with `e₁, e₂` vertical | `dt(T)σ(e₁,e₂) − dt(e₁)σ_v(T,e₂) + dt(e₂)σ_v(T,e₁) = σ(e₁,e₂) − 0 + 0`; `> 0` for `o`-positive `(e₁, e₂)` | true | none |
| 1.1 new Check, degenerate `σ` | `φ = id` on `S²`, `σ = fσ₀`, `f(x) = 0` | `dσ = 0` (top form); `φ*σ = σ`; at `[t, x]`, `σ_v|Ker dt = 0` on a 2-plane | contact condition fails, as claimed | added |
| 5.2 finiteness (C01) | contact `∂E(1, √2)`; mapping torus, degree `d`; general SHS | `U` lowers action (`2 → 1.41` etc.), finitely many orbit sets below `A(α)`; orbit sets of degree `d` finite for `d`-nondegenerate `φ` (1.3); no bound in general | hypothesis needed only outside these cases | applied |
| 5.3 fibre value | `S²`, `T²`, genus 2 with `d = 1` | `χ + 2d = 2 + 2d`, `0 + 2d`, `−2 + 2 = 0`; Tau Ceti gives `e(V)[S²] = 2`; `[S²] · [S¹ × pt] = +1` (Conventions witness), so `⟨PD(dΓ₀), [S²]⟩ = d` | consistent with the 3.3 and 5.3 Checks | route cites Tau Ceti |
| 5.3 Needs, `S²` detection | `H₁(S²) = 0` | `det(1 − φ_*)` of the `0 × 0` matrix is `1 ≠ 0`; symplectomorphisms of `(S², σ)` preserve orientation | hypotheses of the Tau Ceti theorem hold | none |
| 6.2 grading (N02) | `Γ = 0` on the ellipsoid; `Γ ≠ 0` with base change by `k` | `∅` in degree `0`; `ECĈ_n = ECC_n ⊕ ECC_{n−1}` becomes `ECC_{n+k} ⊕ ECC_{n+k−1} = ECĈ_{n+k}` | shift by `k` throughout | applied |
| 8.1 `L > 0` (N01) | `c₀`; `c₁` on `∂E(1, √2)`; `L ≤ 0` | `η = [∅]` for every `L > 0`, so `c₀ = 0`; `Uζ₁ = ζ₀`, `ζ₁ ∈ ECC^L` iff `L > 1`, so `c₁ = 1`; `ECC^L = 0` for `L ≤ 0` | true | applied |
| overview, ECH index (3.3) | ellipsoid parity; additivity `γ₁γ₂ → γ₂ → ∅` | all generators elliptic, `ε = 1`, indices `2, 4, …` even; `8 = 4 + 4` (4.2 Check) | consistent | 3.3 hypothesis made explicit |
| overview, ellipsoid formula | `a = 1`, `b = √2`; `(m₁, m₂) = (1,0), (0,1), (2,0), (1,1), (0,2), (3,0)` | `2(1+0) = 2`; `2(1+1) = 4`; `2(2+1) = 6`; `2(3+1) = 8`; `2(2+1+2) = 10`; `2(3+0+1+2) = 12` (`⌊2/√2⌋ = 1`, `⌊3/√2⌋ = 2`, `⌊2√2⌋ = 2`) | agrees with the 3.3 Check | none |
| overview, monotonicity | `S²`, `T²` with `d[S¹ × pt]`, genus 2 | `ν = A/(2 + 2d)`; `ν = A/(2d)`; `0 · ν = A` impossible | hypotheses (`d ≥ 1`, `d`-nondegenerate, same ends) as in 5.3 | none |

## Notes

- The memory note from the design suggested stating headlines on a "positive stable Hamiltonian"
  carrier. The only statable headline is the any-dimension mapping-torus statement, which needs no
  orientation, so `Suggested.lean` defines nothing. Surface positivity is a README statement.
- Nothing suspicious was found in the text read (reviews, roadmaps, sources).
