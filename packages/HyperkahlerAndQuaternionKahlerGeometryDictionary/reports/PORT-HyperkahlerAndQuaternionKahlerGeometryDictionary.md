# PORT-HyperkahlerAndQuaternionKahlerGeometryDictionary

- Branch: `roadmap/hyperkahler-and-quaternion-kahler-geometry-dictionary`, created at `eba4099`
  (main `8cfa2e6` plus the worker's supplier-addition commit for RealSemisimpleLieGroups §5.8).
- Head commit: `4c4ca03` — "HyperkahlerAndQuaternionKahlerGeometryDictionary: roadmap (README,
  Suggested.lean, metadata)". It adds only `TauCetiRoadmap/HyperkahlerAndQuaternionKahlerGeometryDictionary/{README.md,Suggested.lean,metadata.toml}`.

## Checks

- Build (`lake build TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary.Suggested`):
  `Build completed successfully (11246 jobs).` There are 4 warnings, all `declaration uses 'sorry'`
  (lines 123, 140, 168 and 241). No other warning and no error.
- Gate: `gate HyperkahlerAndQuaternionKahlerGeometryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (the brief's `gate --depcheck … --movable` command), full output:

      depcheck: 37 roadmaps, 146 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- `roadmaps resolve` on the ported README lists one lead: `RealSemisimpleLieGroups §5.8: RealSemisimpleLieGroups has no 5.8 (checked main, #5417)`. This is not a defect. The section is the
  supplier addition that commit `eba4099` on this branch applies (`### 5.8 Quaternionic hyperbolic
  space`, at the end of RealSemisimpleLieGroups Layer 5). It reaches main with this pull request.
  "Lean names found nowhere": none.
- `#min_imports` (appended temporarily, then removed) printed "Imports are minimal." The header has
  `Mathlib.Geometry.Manifold.Instances.Sphere` and four `TauCeti.*` modules, and all exist at the
  pins: Tau Ceti `f98bd9c`, Mathlib `9a422c5`.

## Draft pull request body

This roadmap sets out the vocabulary in which work on hyperkähler 4-manifolds, hyperkähler moduli
spaces and quaternion-Kähler geometry states its theorems. It covers quaternionic Hermitian
structures and definite triples of 2-forms, hyperkähler structures with the closed-triple
criterion and Ricci-flatness, hyperkähler moment maps and quotients, and the Gibbons–Hawking
construction with multi-centre and Taub–NUT metrics. It then defines gravitational instantons
and the six families of model ends (ALE, ALF, ALG, ALG*, ALH, ALH*), special Kähler manifolds
with their period matrix, quaternion-Kähler structures on ℍP^m and on quotients of quaternionic
hyperbolic space, the ADHM quotient with the Nakajima metric, and monopoles on ℝ³ with their
moduli spaces. Each object is stated in the generality the literature needs (the
Sun–Zhang classification of gravitational instantons, the Chen–Viaclovsky–Zhang Torelli theorems,
Kottke–Rochon's L²-cohomology of Nakajima and monopole metrics, Humbert's entropy rigidity). Each
comes with the facts that make it meaningful and computed Checks that pin every sign and
normalisation. The roadmap proves no classification, existence or Torelli theorem: it gives later
roadmaps on those results a single owner for these definitions. `Suggested.lean` states the
headlines that are statable at the pins:
- the closed-triple criterion and Ricci-flatness of hyperkähler metrics;
- the form-level Gibbons–Hawking closedness criterion on a smooth principal circle bundle;
- the freeness of the U(n) action on the ADHM levels t ≠ 0.

## Dependencies still in pull requests

- LengthSpacesAndPointedLimitsDictionary: §3.1 and §3.5 (the flat cones C_β), cited in §4.5 and in a
  Check of §5.1. It comes before this roadmap in the merge order. I checked the citation against
  its open head.

Every other supplier is on main: ComplexKahlerGeometry, SymplecticGeometry/HamiltonianReduction,
SmoothBundlesConnections, RiemannianGeometry, DifferentialGeometry,
YangMillsConnectionsAndCaloricGauge, RealSemisimpleLieGroups (with §5.8 from the addition commit on
this branch) and K3Surfaces.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already meets the rule:
- It has four headline theorems: `isHyperkahler_iff_isClosed_kahlerTwoForm`,
  `IsHyperkahler.ricciTensor_eq_zero`, `gibbonsHawking_isClosed_iff` and
  `ADHMData.eq_one_of_unitaryAction_eq`.
- It has only the four definitions those statements need: `IsHyperkahler`, `ADHMData`,
  `ADHMData.unitaryAction` and `ADHMData.realMoment`, all with real bodies.
- It has no sorry'd data, no `set_option`, no padding and no examples.
- Its docstring names the headlines that are not statable at the pins, each with the carrier that
  is missing: the hyperkähler quotient and the ADHM quotient, the Gibbons–Hawking metric, and the
  quaternion-Kähler structure of ℍH^m.

The file is byte-identical to the package's. No headline that is statable at the pins is missing:
- The hyperkähler quotient needs a smooth group action on the level of three moment maps. The
  pins have one only for a single equivariant moment map.
- The Gibbons–Hawking metric needs a metric on the total space built from the forms, with its
  smoothness proofs.
- ℍH^m needs a Riemannian manifold the pins lack.

**Signature check.** I appended `#check @name` for all eight declarations to the file, elaborated it
once with the build command, and removed the lines again. I compared each elaborated type with its
README statement:
- `IsHyperkahler` and the closed-triple criterion carry `[RiemannianBundle]` and
  `[IsContMDiffRiemannianBundle I ∞ E]` explicitly, with `[FiniteDimensional ℝ E]` from the
  section.
- The Ricci statement carries `[T2Space M]`, which `CovariantDerivative.ricciTensor` requires.
- `gibbonsHawking_isClosed_iff` carries the orientation, the closed orthonormal coframe with
  `hvol`, the principal `Circle`-bundle instances, `hθ`, `ℓ` and `V`.
- The ADHM declarations carry `[Fintype n] [DecidableEq n] [Fintype r]`.

No section binder is lost and the Lean file did not change. One README change came out of this
comparison (fix 3 below): the README now says that the two closedness criteria are made without
the Hausdorff hypothesis, as the Lean states them, while Ricci-flatness keeps it.

## Supplier replacements and duplication removals

- **Supplier replacements.** I found no restatement of something a supplier or the pinned libraries
  already provide.
  - The gap `gap:quaternionic-hyperbolic-space` is settled by the supplier addition RealSemisimpleLieGroups §5.8
    (`additions.json`), which the worker applied in `eba4099`. The README cites it as
    RealSemisimpleLieGroups §5.8 in §6.2, in Scope and in the supplier contracts. The contract
    entry agrees with the applied unit (Killing metric `8(m + 2)·g_ℍ𝔹`, curvature in `[−4, −1]`,
    `Ric = −4(m + 2)·g_ℍ𝔹`).
  - I removed RealSemisimpleLieGroups §0.4 from the contract under "From
    TauCetiRoadmap.RealSemisimpleLieGroups". No section of this roadmap cites it; only the
    supplier's own §5.8 uses it. The §5.6 entry now says what is used.
- **Duplication sweep.** I searched by object across main, all 351 open roadmap pull requests at
  their heads (`roadmaps grep`) and the board's packages, for these terms:
  - hyperkähler, quaternion-Kähler, Gibbons–Hawking, Taub–NUT, gravitational instanton;
  - special Kähler, ADHM, Nakajima, Bogomolny, monopole;
  - quaternionic hyperbolic / Sp(n, 1), Eguchi–Hanson, twistor.

  Nothing needs removing:
  - K3Surfaces §2.1 and §5.2 state the K3 cases only. They are cited as Checks and already listed
    in Scope.
  - YangMillsConnectionsAndCaloricGauge's Bogomol'nyi hits are the four-dimensional energy bound,
    a different statement.
  - The Gibbons–Hawking hits elsewhere (HorizonThermodynamicsAndUnruh, CosmologyFLRW) are horizon
    thermodynamics.
  - The Nakajima hits (McKaySkewGroup, KacMoodyPartII and others) cite other works of Nakajima,
    not his metric.
  - The monopole hits (SeibergWittenTheory, TaubesGromov, HeegaardFloer) are Seiberg–Witten
    monopoles.
  - SpecialFunctionsRankOneSymmetricSpaces only mentions `Sp(n, 1)/(Sp(n) × Sp(1))` for harmonic
    analysis and leaves the geometry to RealSemisimpleLieGroups.
  - In the board's packages, only LengthSpacesAndPointedLimitsDictionary (the supplier) mentions
    these objects.

  No declaration of `Suggested.lean` has the fully qualified name of another roadmap's
  declaration. Ownership was checked against the open pull requests through `roadmaps grep`, which
  reads every open head, including the 39 checkouts the brief lists. This roadmap owns the
  twenty-five sections in its Scope because no roadmap on main or open defines them.
- **Overlaps** (`scratch/overlaps.md`): no other open pull request changes this roadmap, no cited
  id is dropped, and no id is added twice. The closest roadmaps (HamiltonianReduction,
  SmoothBundlesConnections, ComplexKahlerGeometry) are suppliers, cited by section. None of them
  owns a hyperkähler object.

## Review remarks and fixes from the final upstream-reviewer reading

The accepted review (REV-PKG, of `3e4d34e`) raised C01–C03 and N01. C01, C02 and C03 were applied
in the package by the later repair rounds. I confirmed each in the ported text:
- C01: the module docstring's reasons now hold at the pin.
- C02: §4.6 says that the length 1 is forced by the degree, not stated by SZ24.
- C03: §6.1 attributes the parallel condition to Sal82/Bes87, with Hit92 §9.2 as the open source,
  and Hum26 to the local frames only.

Fixes made in the port:

1. **N01 applied.** "uncertified", a word of the source manifest, is removed from §2.2, §6.1, §7.1,
   §7.3 and the five reference entries. The References now say that HKLR87, Sal82, Bes87, Nak99
   and AH88 are cited by locator with their text not consulted. Each is cited for a result the
   roadmap does not state, or beside an open source giving the same statement (Hit92 §9.2 for the
   parallel condition of §6.1). This also finishes C03's request about the References sentence.
2. **Opening overview, headline 3.** It said "for a positive harmonic function V … is a hyperkähler
   triple exactly when dθ = ∗dV". §3.1 states it for every smooth positive V, with harmonicity a
   consequence, and with the triple pointwise hyperkähler for the metric in all cases. It now says
   exactly that, with the same hypotheses as §3.1.
3. **Hausdorff hypothesis.** The Conventions made all manifolds Hausdorff, while
   `isHyperkahler_iff_isClosed_kahlerTwoForm` and `gibbonsHawking_isClosed_iff` carry no
   `T2Space`. The two criteria are local, so the Lean is right. The Conventions now say that the
   two closedness criteria are made without the Hausdorff hypothesis, and that Ricci-flatness
   keeps it because Tau Ceti's Ricci tensor needs it (checked in
   `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Ricci.lean`, line 69).
   README and Lean generality now agree.
4. **Opening overview, headline 2.**
   - It used n both for the dimension 4n of the hyperkähler manifold and for the ADHM rank. The
     manifold's dimension is now 4m.
   - It omitted r ≥ 1, which §7.1 needs: for r = 0 and n ≥ 1 the level is empty.
   - It spoke of "the level of the ADHM moment maps at the real value t". Freeness holds on the
     level `(t/2i)·1` of the real moment map alone, as §7.1 and the Lean state.

   All three are corrected.
5. **§4.9, last-but-one Check.** It said "ALG* with the scale LL₀ in place of L₀", but no L₀ is
   defined anywhere, and §4.6 calls the scale L, the same letter as the rescaling factor. It now
   reads "ALG* with its scale multiplied by L".
6. **Conventions, Kähler forms.** `Compatible.metric` is now written with its full name,
   `TauCeti.SmoothTwoForm.Compatible.metric`. I checked it at the pin
   (`TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/CompatibleMetric.lean`, line 259:
   `g(u, w) = σ(u, J w)`, the README's convention).
7. **Form.**
   - The opening overview went from 576 to 520 words: the layer guide became one paragraph and
     "How it sits in Tau Ceti" was tightened. Its content is unchanged and it adds no claim.
   - The "Manifolds and metrics" bullet, which stated the standing hypotheses, sat after a blank
     line at the end of the Conventions list. It now opens the list.

The README was already in the TauCetiRoadmap order (overview, Conventions, Layers 0–7, Downstream
consumers, Scope and ownership, Exact supplier contracts, References), so no section moved.
`metadata.toml` (`topic = "math.DG"`) follows the folders on main.

## Library names

I checked all 77 backticked library names of the README, and the names in the Lean docstring, at
the pinned sources: Tau Ceti `f98bd9c`, Mathlib `9a422c5`. I parsed declarations with their
namespaces, and opened by hand the few that the parser missed:
- `TauCeti.SmoothForm.descendedForm` (`…/DifferentialForm/Pullback/Submersion.lean`, line 143);
- `CovariantDerivative.leviCivitaConnection` and `CovariantDerivative.IsLeviCivitaConnection`
  (Mathlib `…/CovariantDerivative/LeviCivita.lean`, lines 359 and 201);
- `complete_of_proper` (Mathlib `Topology/MetricSpace/ProperSpace.lean`, line 104);
- the `to_additive` names `TauCeti.SmoothForm.addDescend` and `TauCeti.instIsManifoldAddQuotient`;
- `TauCeti.HasLocalContMDiffSubbundleFrames`, `TauCeti.quaternionicUnitaryLieAlgebra` and
  `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace`.

None is missing.

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ComplexKahlerGeometry §1.3 | yes | yes | type calculus, Nijenhuis tensor, eigenbundles |
| §1.1, §5.1 | ComplexKahlerGeometry §6.1 | yes | yes | "prove equivalence to ∇J=0 for Levi-Civita" |
| §4.5 | ComplexKahlerGeometry §7.6 | yes | yes | complex tori E/L |
| §2.1 | HamiltonianReduction §R1.3 | yes | yes | moment maps and operations |
| §2.1, §2.2 | HamiltonianReduction §R3.0 | yes | yes | shared level data, differential identity, descent |
| Conventions | HamiltonianReduction Conventions 2 | yes | yes | boundaryless, second countable |
| §2.2 | SmoothBundlesConnections B1.4 | yes | yes | slices and quotients |
| §7.3 | SmoothBundlesConnections B2.2 | yes | yes | L² sections |
| §3.1, §7.2 | SmoothBundlesConnections B3.1, B4.1, B4.2 | yes | yes | connections, curvature, gauge group |
| §5.1 | SmoothBundlesConnections B5.2 | yes | yes | flat connections |
| §3.1, §3.2, §4.4, §4.6, §4.8 | SmoothBundlesConnections B6.2, B6.3, B6.5 | yes | yes | Chern class, Chern–Weil, torsor |
| §1.1, §6.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| §2.2, §6.1 | RiemannianGeometry §1.3 | yes | yes | submersions, HP^d quotient metric, curvature in [1, 4] |
| §1.1, §4.3, §6.2 | RiemannianGeometry R4 item 7 | yes | yes | "for a free properly discontinuous group of smooth isometries of any Riemannian manifold … quotient" |
| §3.1, §4.1, §7.2 | DifferentialGeometry 12.3, 12.4, Layers 0–2 | yes | yes | Laplacian, volume, forms |
| §7.2, §7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes | yes | compact matrix structure group, gauge identities |
| §6.2 | RealSemisimpleLieGroups §5.6 | yes | yes | free action of a torsion-free Λ, complete quotient |
| §6.2 | RealSemisimpleLieGroups §5.8 | yes (this branch) | yes | ball model, metric, curvature range, Ricci |
| Checks of §1.1, §1.3 | K3Surfaces §2.1, §5.2 | yes | yes | σ = ω_J + iω_K normalisation; twistor families |
| §4.5, §5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 (open head) | yes | yes | cone metric; C_β flat of dimension 2 |

## Adversarial mathematics pass

Every value below was computed by hand for this port.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, I = L_i, IJ = K | basis 1, i, j, k | I: (1,i,j,k) ↦ (i,−1,k,−j); IJ(1) = ij = k = K(1); R_iR_j(q) = qji = −qk | holds; right multiplications give IJ = −K | none |
| Conventions, right lines not quaternionic | q = (1, i) | J q = (j, −k); q·j = (j, k) | J q ∉ qℍ | none |
| Kähler-form witness | ω_A(u,v) = g(Au,v) on ℍ | ω_I(e₀,e₁) = 1, ω_I(e₂,e₃) = g(k,k) = 1; ω_J(e₁,e₃) = g(−k,k) = −1; ω_K(e₁,e₂) = g(j,j) = 1 | ω_I = e⁰¹+e²³, ω_J = e⁰²−e¹³, ω_K = e⁰³+e¹² | none |
| self-duality and ω_a ∧ ω_b = 2δ dvol | vol = e⁰¹²³ | e⁰² ∧ (−e¹³) = e⁰¹²³; e⁰³ ∧ e¹² = e⁰¹²³; (e⁰¹+e²³)² = 2e⁰¹²³ | holds | none |
| σ = ω_J + iω_K of type (2,0) | σ(Iu, v) | JI = −K, KI = J give −ω_K + iω_J = iσ | holds | none |
| moment-map witness | circle q ↦ qe^{it}, q = 1, v = j | μ(1) = (−½,0,0); dμ(j) = −½(ji + i(−j)) = k; g(I_a·i, j) = (0,0,1) | agree | none |
| dμ₁ = ι ω_I in general | μ₁ = ½Re(iq̄iq) | dμ₁(v) = Re(iq̄iv) = ω_I(qi, v) | agree | none |
| Hopf bundle Chern number −1 | z ↦ [1:z] at z = 0 | ∂_u ↦ −e₃, ∂_v ↦ −e₂; det(e₁, −e₃, −e₂) = −1 | negative frame, −1 | none |
| Gibbons–Hawking orientation witness | y = ½qiq̄ at q = 1 | dy = (dx₀, dx₃, −dx₂), θ = dx₁; dy₁₂₃ ∧ θ = dx₀₁₂₃; ω₁ = e⁰¹+e²³, ω₂ = e⁰²−e¹³, ω₃ = e⁰³+e¹² | (ω₁,ω₂,ω₃) = (ω_I,ω_J,ω_K) | none |
| \|Rm\|² normalisation | unit S⁴ | 2n(n−1) = 24 over all indices; n(n−1)/2 = 6 over i<j, k<l | holds | none |
| 𝔰𝔲(2) inner product | Φ = iσ₃ | −½tr((iσ₃)²) = 1; −tr gives 2 | \|Φ\| = 1 | none |
| §0.1 forms determine structure | I = (ω_K♭)⁻¹ω_J♭ | Kw = Ju ⇒ w = −KJu = Iu; at u = 1: ω_J♭(1) = e², ω_K♭(i) = e² | I(1) = i | none |
| §0.1 anticommutation | (I+J)², (I+I)² | −2 = −(1+1); −4 | formula needs IJ = −JI | none |
| §0.2 metric of a definite triple | cω, Aω, μ ↦ fμ, (ω_I, ω_J, ω_J+ω_K) | det(c²Q)^{1/3} = c²det(Q)^{1/3} ⇒ g ↦ \|c\|g; det(Q/f)^{1/3}fμ unchanged; Q rows (1,0,0),(0,1,1),(0,1,2), det 1, \|ω_J+ω_K\|² = 4 ≠ 2 | definite, not hyperkähler | none |
| §1.1 conformal non-example | f = 4/(1+\|x\|²)² on ℝ⁴ | d(fω_I) = df ∧ ω_I ≠ 0 (L: Λ¹ → Λ³ injective); Ric = 3g | not closed, not Ricci-flat | none |
| §1.1 Ricci-form identity | unit S², R(X,Y)Z = ⟨Y,Z⟩X − ⟨X,Z⟩Y | l=1: ⟨−Ie₁, Ie₁⟩ = −1; l=2: ⟨e₁, −e₁⟩ = −1; sum −2; ρ(e₁,Ie₁) = 1 | factor −½ | none |
| §1.1 trace lemma | A commuting with J | tr(IA) = tr(J⁻¹IJ·J⁻¹AJ) = −tr(IA) | 0 | none |
| §1.1 / Lean, degenerate dimensions | dim 0; dim 2 | dim 0: both sides true; dim 2: J₃ = J₁J₂ = ±1 contradicts J₃² = −1, hypotheses inconsistent | vacuous, consistent | none |
| §1.3 rotation of determinant −1 | A = diag(1,1,−1) | (I, J, −K): IJ = K ≠ −K | excluded | none |
| §2.1 adjoint-action sign | μ₁ = [A₀,A₁] + [A₂,A₃] | d⟨μ₁,ξ⟩(v) = ⟨v₀, −[ξ,A₁]⟩ + ⟨v₁, [ξ,A₀]⟩ + ⟨v₂, −[ξ,A₃]⟩ + ⟨v₃, [ξ,A₂]⟩ = ω_I(ξ_X, v) | agree | none |
| §2.1 left circle | e^{it} acting on the left | e^{it}je^{−it} = je^{−2it}; ω_I-moment map −½\|q\|² | not triholomorphic | none |
| §2.2 level 0 on ℍ² | q₂ = qju | q₂iq̄₂ = −q(jij)q̄ = −qiq̄; action gives u ↦ ue^{2it}; slice (q, qj) horizontal: ⟨(v, vj), (qi, qji)⟩ = 0 | ℍ/{±1}, metric 2\|dq\|² | none |
| §2.2 boundary non-example | closed unit ball of ℍ², ζ = −½i | Z = S³ ⊂ ℂ² (dim 3 ≠ 5), Z/S¹ = S² (dim 2 ≠ 4) | boundary hypothesis needed | none |
| §3.1 closedness | general V, θ | dω_i = dx_i ∧ (∗dV − F); 2-form killed by three independent covectors in dim 4 is 0 | ⟺ F = ∗dV | none |
| §3.1 flux | V = 1/(2\|x\|) | ∗dV = −½ dΩ, ∫ = −2π | Chern −1, consistent with Hopf | none |
| §3.1 F = −∗dV | V nonconstant | dω_i = 2dx_i ∧ ∗dV ≠ 0; ASD triple: −dx_i∧F − dV∧dx_jk = 0 | as stated | none |
| §3.2 smooth extension | V = V₀(1+2rh) | P₀((1+2rh)⁻¹ − (1+2rh)) = −⟨qi,dq⟩²(2h + \|q\|²h²)/(1+2rh) | smooth | none |
| §3.2 completeness | \|x\| ≥ max\|p_j\| | \|x−p_j\| ≤ 2\|x\| ⇒ V ≥ N/(4\|x\|) | a = N/4 | none |
| §3.2 Taub–NUT volume | ρ → ∞ | 2π·λ·(4/3)πρ³ = (8π²λ/3)ρ³ | cubic | none |
| §4.2 order Check | g = (1 + (1+\|x\|²)^{−1/2})g_E | \|g_E\| = 2; 2(1+\|x\|²)^{−1/2} ≥ 1/\|x\| ⟺ 3\|x\|² ≥ 1 | order 1, not 2 | none |
| §4.2 bound on r∘φ | E = T³ × ℝ, r = e^t, φ(t,x) = (−t,−x) | r∘φ = 1/r; dt∧dx_i and dx_j∧dx_k fixed | Composition needs the bound | none |
| §4.3 | Γ = ⟨L_i⟩ | L_iL_jL_i⁻¹ = L_{−iji} = −L_j | not a model end | none |
| §4.4 D_k bundle | k > 2 and k < 2 | Chern 4−2k = −n (Hopf quotient) or +n (reversed); curvature ±n∗dV₀ = ∗d((k−2)/\|x\|); (qj)i(qj)‾ = −qiq̄ | as stated | none |
| §4.5 ALG triple | q = U + Vj | (i/2)dU∧dŪ = e⁰¹; dU∧dV = (e⁰²−e¹³) + i(e⁰³+e¹²) | (ω_I, ω_J, ω_K) | none |
| §4.5 crystallographic | β = 2/5; e^{2πiβ}-twisted V | order 5 preserves no lattice; e^{4πiβ} ≠ 1 for β ∉ {½, 1} | as stated | none |
| §4.6 ALG* | torus area, volume, SZ24 normalisation | (ν/π)·2π·(2π²/ν) = 4π²; vol ≈ 2π³ρ²V(ρ); κ₀ = −(ν/π)log 2π from V' = 2πκ₀ + 2ν log 2π + 2ν log r' | as stated | none |
| §4.8 ALH* | flux, growth, scaling | (2πb/A)·A = 2πb; d ≈ (2/3)(2πb/A)^{1/2}z^{3/2}; vol = 2π²bρ²; (AV)(4π²/V) = 4π²A | as stated | none |
| §4.9 scaling Check | ALF | V/L² = c/L² + (k+1)/(2\|x'\|) | holds | "LL₀ in place of L₀" (L₀ undefined) replaced by "its scale multiplied by L" |
| §5.1 F = z³/6 | upper half-plane | g = y\|dz\|²; K = −(1/y)Δ(½log y) = 1/(2y³) | as stated | none |
| §5.1 non-special connection | y' = y + x² | Δ(y + x²) = 2 ≠ 0; (x, x+y): w = (−1+i)z, Re w = −x−y, τ = −1+i | as stated | none |
| §5.2 Checks | P = (0,−1,1,0); cone C_β; ℂ/ℤ; opposite sign | τ = −1/τ̃; rotation by 2πβ; translation (1, i); τ = −i gives −ω | as stated | none |
| §6.1 parallelism Check | X = ½(L_i + R_i) | [X, L_j] = ½[L_i, L_j] = L_k on the first factor, not in span(I,J,K) | Q' not parallel | none |
| §6.2 differential | f = (Ax+b)(cx+d)⁻¹ | df(u) = (A − yc)u(cx+d)⁻¹; conjugation gives R_{s⁻¹qs} | Q preserved | none |
| §6.2 Ricci | unit v, m = 1, 2 | 3·(−4) + (4m−4)(−1) = −4(m+2); −12, −16 | as stated | none |
| §7.1 J² and μ_ℝ | ADHM data | J² = −1; (1/2i)H skew-Hermitian for H Hermitian | as stated | none |
| §7.1 freeness / Lean | g fixing x, V' = im(g−1) | compressions of [B,B*] trace 0, of ii* and j*j zero ⇒ 0 = t dim V' | g = 1 | none |
| §7.1 degenerate n, r | n = 0; r = 0, n ≥ 1; n = r = 1 | point of dim 0 = 4nr; tr H = 0 ≠ nt, level empty; quotient ℂ², dim 4 | as stated; overview now says r ≥ 1 | overview headline 2 |
| §7.1 non-emptiness | B₁e_m = b_m e_{m+1}, \|b_m\|² = (n−m)t, \|c\|² = nt | diagonal of H: t, t, …, t | level non-empty | none |
| §7.1 t < 0 map | (B₁*, −B₂*, j*, i*) | H ↦ −H; μ_ℂ ↦ μ_ℂ* | level t ↦ −t | none |
| §7.2 second-order | d* on ℝ³ | p = 2: sign (−1)^{10} = +; p = 1: −; ∗∗ = 1 | as stated | none |
| §7.2 charge-one action | tail beyond r = 40 | ∫ 4πr²·(1/(2r⁴)) = 2π/40 = 0.157; 4π − 0.157 = 12.409 | consistent with 12.41 | none |
| §7.3 period | e^{πΦ} at infinity | e^{πiσ₃} = −1 | effective period π | none |
| Overview headline 3 | V = 1 + x₁² (positive, not harmonic) | §3.1: closed ⟺ F = ∗dV, impossible as ΔV = 2 | old wording narrowed to harmonic V | reworded to "smooth positive V; V is then harmonic" |
| Conventions, Hausdorff vs Lean | `isHyperkahler_iff…`, `gibbonsHawking_isClosed_iff` without `T2Space` | local identities; `ricciTensor` needs `[T2Space M]` (Ricci.lean line 69) | Lean more general than the README text | README Conventions state it |

## Unresolved

- Nothing blocks.
- RealSemisimpleLieGroups' "Downstream consumers" has no line for this roadmap. The brief allows
  an addition to add one, but the applied addition (`eba4099`) carries only the unit, and the port
  does not edit other folders.
- The review's question for human reviewers stands. §7.3 names the monopole moduli spaces as
  Riemannian objects whose smoothness and hyperkähler property are cited (KS15, AH88) and owned by
  no roadmap. Downstream consumers says so.
- No passage in the sources, reviews or other roadmaps read for this port tried to give
  instructions.


Pull request: #6774 (roadmap/hyperkahler-and-quaternion-kahler-geometry-dictionary at 4c4ca03)
