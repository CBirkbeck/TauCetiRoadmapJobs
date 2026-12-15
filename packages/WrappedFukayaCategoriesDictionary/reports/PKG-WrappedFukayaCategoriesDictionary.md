# PKG-WrappedFukayaCategoriesDictionary

The accepted design (10 layers, 38 targets, 2 gaps) is written out as `README.md`, `Suggested.lean`
and `metadata.toml` (`topic = "math.SG"`, as FukayaTheory's). The two `gaps` entries of the plan are
realised as supplier additions (`additions.json`, `additions/*.md`). The review notes of the
accepting review (REV-DESIGN~4: C01, C02, N01) are applied. `Suggested.lean` elaborates against the
pins with exactly 5 `sorry` warnings and no other message. The full gate on a scratch copy passes
every check except `git`, which a scratch copy cannot pass. The depcheck reports 0 problems, and the
additions check reports 0 problems.

## Headline theorems

The design's summary names three groups of facts. Each is listed with its status at the pins.

1. **Weinstein skeleta (README §2.1).** Stated, as three theorems about the predicate `IsWeinstein`
   (README §2.1) and the skeleton `liouvilleSkeleton` (README §1.1):
   - `IsWeinstein.skeleton_eq`: the skeleton is the union of the stable sets of the zeros of `Z`,
     for any metric;
   - `IsWeinstein.exists_isotropic_immersion`: for a continuous metric, each stable set is the image
     of an injective immersion of `ℝ^k`, `k` the Morse index, with isotropic tangent images, and
     `k ≤ n`;
   - `IsWeinstein.isClosed_subcritical`: for a continuous metric and properly embedded index-`n`
     cocores, the union of the stable sets of the zeros of index `< n` is closed.

   **Not statable at the pins:** the conclusion "the skeleton is mostly Lagrangian" as a predicate
   (README §1.5). The predicate quantifies over an auxiliary second-countable manifold of dimension
   `< n`, and over a Lagrangian submanifold of an open complement, each with its own charted-space
   and manifold instances. Mathlib has no bundled type of manifolds to quantify over, and an
   encoding through existentially quantified types and instances would be ad hoc. The substantive
   content (closedness of the subcritical union, and the isotropic parametrizations of dimension
   `≤ n`) is stated.
2. **The inertia index (README §9.4).** Stated:
   - `inertiaIndex_eq_signature_lerayForm`: for Lagrangian `λ₁, λ₂, λ₃` with `λ₁`, `λ₃`
     complementary, `τ` is the signature of Tau Ceti's `LinearMap.BilinForm.lerayForm`;
   - `inertiaIndex_modEq`: the parity formula
     `τ ≡ n + dim(λ₁ ∩ λ₂) + dim(λ₂ ∩ λ₃) + dim(λ₃ ∩ λ₁) (mod 2)`.

   The definitions `inertiaForm` and `inertiaIndex` are stated with them.
3. **Microstalks (README §9.5).**
   - The integrality of the microstalk shift is stated through `inertiaIndex_modEq`, which is the
     whole of its content: applied in `T_p(T*M)`, it gives `τ_φ ≡ n + d_p` mod `2`.
   - **Not statable at the pins:** "at a point of the zero section the microstalk computed with a
     positive definite quadratic test function is the stalk". It needs the unbounded derived
     category of sheaves of `k`-modules on a manifold, with derived direct images and sections with
     supports (`RΓ_(φ ≥ φ(x))`). Neither pinned library has these (README Conventions, item 6, takes
     them from EnhancedDerivedSheaves E1.3–E1.4, which is a roadmap). Everything built on
     microsupport (§§9.1–9.3, Layer 10) is unstatable for the same reason.

The Floer-theoretic layers (3–8) are definitions over cited constructions. Liouville sectors, stops,
moduli of discs with noncompact boundary conditions and wrapped Floer cohomology are not at the
pins, and the roadmap proves no research theorem about them. The module docstring of
`Suggested.lean` says all of this.

## Review notes applied

### REV-DESIGN~4/C01 (small correction) — applied

§8.1 now reads "over an oriented surface `S`, possibly with boundary and not necessarily compact". A
sentence then says that compactness of `S` belongs to particular constructions, namely Seidel's
relative invariants over a compact surface with boundary (Sei01 §(3a)). The gluing of those
invariants produces an exact Morse fibration over a surface with marked boundary points removed.
Checked against Sei01 §(2a)–(2b): there `S` is a smooth manifold with boundary, and in (2b)
two-dimensional and oriented, with no compactness. Also checked against §(3a), the compact warm-up,
and the gluing paragraph after it. The `sources.toml` entry for Sei01 now has §(3a) in its locator
and the corresponding `cited_for` item.

### REV-DESIGN~4/C02 (small correction) — applied

§9.3, second Check:
- For the empty subset of `T*M`, `Sh_∅(M) = 0`.
- For the empty subset of `S*M`, the convention "`Sh` of `0_M ∪ ℝ_(>0)·Λ`" gives `Sh_(0_M)(M)`,
  which contains `k_M`.
- The two conventions differ exactly at `Λ = ∅`.

§10.1, second Check, now says "`Sh_∅ = 0` for the empty subset of `T*M` (§9.3)".

### REV-DESIGN~4/N01 (note) — applied

§3.1 calls the leaf space `(∂X)/C` the symplectic reduction of GPS20 Definition 2.10, and records
that GPS24a §1.1 and §12.3 (after Example 12.16) name it the symplectic boundary. Both locators were
checked in the texts read. The GPS20 and GPS24a `cited_for` lists in `sources.toml` say this.

## Corrections made at the package stage

- **§2.1, Weinstein manifolds and the Lean carrier of the metric.** The design's inequality
  `dφ(Z) ≥ δ(|Z|² + |dφ|²)`, "for some `δ > 0` and a Riemannian metric", is HS26's, with a smooth
  metric. Mathlib's `Bundle.RiemannianBundle` is a family of inner products with no continuity
  condition. For such a family the inequality degenerates: wherever `dφ(Z) > 0`, the inner product
  making `Z` the gradient of `φ` gives `|Z|² = |dφ|² = dφ(Z)`, so `δ = ½` works.
  - Witness: `φ = |z|⁴` on `ℂ` with radial `Z` is not Weinstein for any continuous metric. With the
    metric `8|z|²·g_std` off `0`, both sides equal `2|z|⁴` at `δ = ½`.
  - The README now defines `IsWeinstein σ λ Z φ` with the metric of a `RiemannianBundle` instance.
    It says that `IsWeinstein.skeleton_eq` holds for every metric, and that the other two theorems
    use hyperbolicity of the zeros, so they assume `IsContinuousRiemannianBundle`. It adds the
    witness as a fourth Check.
  - This follows Mathlib's own convention: its Riemannian module docstring asks for
    `IsContinuousRiemannianBundle` as an explicit binder, because it cannot be inferred from
    `IsContMDiffRiemannianBundle`.
  - The prove-bullets are split into the three stated theorems, each with a route. Skeleton: limit
    sets of a gradient-like flow. Isotropy: hyperbolicity, the stable manifold theorem of
    HeegaardFloer §1.0a, and `ψ_t^*σ = e^t σ`. Closedness: chains of flow lines, which a properly
    embedded cocore excludes. The T*S¹ Check now also computes the unstable manifold of `(π, 0)`
    and the closed subcritical part.
- **§1.1.** Adds `liouvilleSkeleton Z`, the points whose forward `TauCeti.flowOf` trajectory stays in
  a compact set. This is the skeleton without reference to a domain `X₀`.
- **§9.4.**
  - The definitions are named `inertiaForm` and `inertiaIndex`, and `inertiaForm` is
    `LinearMap.BilinMap.toQuadraticMap` of the sum of three composed bilinear forms.
  - The Leray comparison now states its hypotheses: finite dimension, Lagrangian entries, `λ₁` and
    `λ₃` complementary. It describes Tau Ceti's Leray form on the reduction `R^σ/R` and gives the
    route (substitution `x₁ ↦ x₁ − a`, `x₃ ↦ x₃ − c`).
  - In Lean the three Lagrangian hypotheses of the Leray comparison are written
    `σ.orthogonal Lᵢ = Lᵢ`. That is the body of `TauCeti.SymplecticForm.IsLagrangian`, but
    `IsLagrangian` is not exposed, so `lerayForm` cannot consume it.
  - A Check shows that the cyclic order of the three terms matters.
- **§9.5.** The integrality bullet cites `inertiaIndex_modEq` and writes the congruence as
  `τ_φ ≡ n + d_p + 0 + 0`.
- **Summary.** The headline bullets now carry the hypotheses of the Lean statements: continuous
  metric, finitely many critical points, properly embedded index-`n` cocores. The neighbours
  paragraph names DGAInfinity's two-entry functors and EnhancedDerivedSheaves' sheaves of
  ∞-categories.
- **Exact supplier contracts.**
  - The design's unit texts for DGAInfinity and EnhancedDerivedSheaves became "Assumed of §2.5"
    and "Assumed of E2.10" paragraphs. The units themselves are in `additions/`.
  - From Mathlib adds `LinearMap.BilinMap.toQuadraticMap`, `Bundle.RiemannianBundle`,
    `IsContinuousRiemannianBundle`, `Manifold.IsImmersion`, `Manifold.IsSmoothEmbedding`,
    `IsProperMap` and `mvfderiv`.
  - From Tau Ceti adds `TauCeti.SymplecticForm.orthogonal`,
    `LinearMap.BilinForm.lerayForm_mk_eq_lerayGraphForm`, `TauCeti.flowOf` and
    `TauCeti.SmoothTwoForm.IsNondegenerate.IsIsotropicMap`, and drops
    `TauCeti.tensorEnrichedCategory`, which only the DGAInfinity unit uses.
  - The *Needs* lines of §§1.1, 2.1 and 9.4 list the same names.

## What the README could not support

- The mostly-Lagrangian predicate and the zero-section microstalk (see Headline theorems).
- Nothing in the README is weakened to fit Lean.
- **Possible generalisation, recorded but not made.** The transversality hypothesis of
  `inertiaIndex_eq_signature_lerayForm` appears unnecessary. On 163 random Lagrangian triples with
  `λ₁ ∩ λ₃ ≠ 0` (dimension ≤ 6), `τ` equals the signature of Tau Ceti's Leray form on the
  reduction. The general statement needs the invariance of `τ` under reduction by the Leray radical.
  No source this roadmap reads states that (KS90 §A.3 is uncertified). The accepted plan states the
  comparison for transverse `λ₁`, `λ₃`, and the README's route uses transversality, so the statement
  is kept as planned.

## Notions moved down from later roadmaps

None.

## The gap record (supplier additions)

| slug | supplier | layer | id | unit |
|---|---|---|---|---|
| `cat-valued-sheafification` | EnhancedDerivedSheaves | Layer E2: Repleteness, inverse limits, Postnikov convergence and descent | E2.10 | `additions/cat-valued-sheafification.md` |
| `ainfinity-two-entry-functors` | DGAInfinity | Layer 2: `A∞` algebras, categories, morphisms, functors, modules, and bimodules | 2.5 | `additions/ainfinity-two-entry-functors.md` |

- **Ids.** Both ids are the next free ids of their layers on main: EDS Layer E2 ends at E2.9, and
  DGAInfinity Layer 2 ends at §2.4. `roadmaps grep '^### (2\.5 |E2\.10)'` finds neither id in
  either supplier, on main or in any open pull request.
- **Other packages.** PresentableNCategories (E0.9, E5:presentability.7/.8) and StefanichRings
  (E5:abstract.6) also add to EnhancedDerivedSheaves, in other layers, so there is no conflict.
- **No `.lean` units.** Neither supplier's `Suggested.lean` carries signatures for these layers
  (DGAInfinity states Layers 0 and 3, EnhancedDerivedSheaves Layers 0, E1 and E4).
- **Style.** The units are written in the suppliers' own style: a bold label with italic names and
  a *Proof route.* paragraph in EDS, a `### 2.5` section with Prove bullets in DGAInfinity. Each has
  Checks and a *Needs* line. They carry no record line and no gap.
- **Citations.** The README cites them as `EnhancedDerivedSheaves … E2.10` and `DGAInfinity §2.5`
  (§§7.1, 10.1, Downstream consumers, Exact supplier contracts).
- **Check.** `additions.package_problems` (the worker's check, run on the package against main)
  reports `0 problem(s)`.

## Duplication sweep

Searched with `roadmaps grep` (main and every open roadmap pull request) and in the pinned Tau
Ceti sources:

| notion | search | result |
|---|---|---|
| Weinstein predicate | `IsWeinstein\|isWeinstein\|WeinsteinManifold\|WeinsteinStructure`; `Weinstein (manifold\|domain\|structure)… is/are`, `**Weinstein (manifold\|domain)` | no match in any roadmap; Tau Ceti: only the author name Weinstein (Hansen–Kaletha–Weinstein) |
| Liouville skeleton | `liouvilleSkeleton\|skeleton of a Liouville\|Liouville skeleton` | no match |
| triple inertia (Kashiwara/Maslov) index | `inertia ?[Ii]ndex\|Kashiwara index\|Maslov triple\|Wall.Kashiwara\|kashiwaraIndex\|inertiaForm`; `three Lagrangian\|triple of Lagrangian\|Lagrangian triple\|lerayForm` | the "inertia index" hits are other notions: the negative inertia index of a Hessian (CerfTheory, MorseTheory, LorentzianGeometry) or a ramification index (NumberFieldArithmetic, NonabelianLevelStructures). MetaplecticAutomorphicForms (#2772, #3027) restates a `lerayForm` with graph and reduction lemmas but defines no triple index; this roadmap uses Tau Ceti's `LinearMap.BilinForm.lerayForm`. |
| two-entry `A∞` functors, `Cat∞`-valued sheaves | `two entries\|several entries\|A∞ bifunctor\|Cat∞-valued sheaves\|sheaves of ∞-categories\|catInftySheaf` | only unrelated uses of "two entries" |

- `roadmaps resolve` on the README lists one citation found nowhere, `EnhancedDerivedSheaves
  E2.10`. That is this package's addition, as the gap record says. It finds no Lean name missing.
- The worker's overlap report names no open pull request that changes this roadmap and no cited id
  that an open pull request drops.
- Removals: none needed.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | DGFloer §6.2 | yes, main | yes: Tau Ceti's Liouville domains and completions; owns the completion of an abstract Liouville domain | |
| §2.1 | MorseTheory §1.2 | yes, main | yes: critical set `{x \| mvfderiv I f x = 0}`, Morse index = negative inertia index of the critical Hessian | |
| §2.1 | MorseTheory §3.2 | yes, main | yes: proper Morse function bounded below, `TauCeti.exists_isMorse_isProperMap_bddBelow` | |
| §2.1 | CerfTheory §3.1 | yes, main | yes: gradient-like vector fields | |
| §2.1 | HeegaardFloer §1.0a | yes, main | yes: C^k stable/unstable manifolds at hyperbolic zeros on finite-dimensional models, with injectively immersed open-ball parametrizations, tangent eigenspaces, flow invariance and the global embedding properties | used in the isotropy route |
| §3.1 | DGFloer §6.0 | yes, main | yes: `ι_X ω = df`, `TauCeti.SmoothTwoForm.hamiltonianVectorField` | |
| §7.1 | DGAInfinity §§2.3, 2.4 | yes, main | yes: `A∞` categories, functors, modules, bimodules | |
| §7.1 | DGAInfinity §2.5 | addition of this package | yes: two-entry `A∞` functors, restrictions to one entry, composition | `additions/ainfinity-two-entry-functors.md` |
| §8.1 | DGFloer §6.2 | yes, main | yes | |
| §8.1 | ContactGeometry §5.3 | yes, main | yes: Legendrian submanifolds | |
| §8.1 | CotangentLagrangian §2.2 | yes, main | yes: exact Lagrangians | |
| §9.5 | CotangentLagrangian §1.2 | yes, main | yes: Liouville and canonical forms, `ω = −dλ` | |
| §10.1 | EnhancedDerivedSheaves E0.5 | yes, main | yes: `Cat∞` | |
| §10.1 | EnhancedDerivedSheaves E2.10 | addition of this package | yes: `Cat∞`-valued sheaves, sheafification, stalk criterion under hypercompleteness | `additions/cat-valued-sheafification.md` |
| §10.1 | GeneralizedCohomology §2.11 | yes, main | yes: quotient of a small stable enhancement by a full stable subcategory, with its universal property | |

§§9.3 and 9.4 cite no other roadmap.

## Adversarial pass

The statements written or changed at this stage, with values recomputed by exact rational
arithmetic in a scratch script (signatures by symmetric elimination) or by hand where marked.

| statement | test | computed | verdict |
|---|---|---|---|
| `inertiaForm` is `σ(x₁,x₂)+σ(x₂,x₃)+σ(x₃,x₁)` | Lean `example`, closed by `simp [inertiaForm]` | elaborates | definition as README |
| `inertiaIndex` sign (§9.4 first Check) | `T*ℝ`, `σ = dξ∧dx`, `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x ∓ ∂_ξ))` | `+1` for `φ = −x²/2`, `−1` for `φ = +x²/2` | matches |
| cyclic order matters | `ab + bc + ca` | (pos, neg) = (1, 2): signature `−1` | matches the new Check |
| sign change with `σ` | first Check with `−σ` | `−1` | matches |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))` and alternated | `τ = −1`, Leray `ce₁ ↦ −c²/2` (by hand, via `lerayForm_mk`: `z = ce₀`); alternated `+1`, `c²/2` | matches |
| `inertiaIndex_eq_signature_lerayForm` | 349 random transverse Lagrangian triples, dim ≤ 6 | 0 mismatches between `τ` and the signature of `y ↦ σ(a, c)` | holds |
| the same without transversality | 400 random triples, 163 with `λ₁ ∩ λ₃ ≠ 0`, Leray form computed on `λ₂ ∩ R^σ` | 0 mismatches | hypothesis looks unnecessary; kept (see above) |
| `inertiaIndex_modEq` | 300 random triples, dim ≤ 6, fibres and graphs | 0 failures | holds |
| `inertiaIndex_modEq`, degenerate | all equal (`n = 2`); `λ₁ = λ₂` transverse to `λ₃` (`n = 2`); `V = 0` | `τ = 0`, radical 6, rhs `8`; `τ = 0`, radical 2, rhs `4`; `0 ≡ 0` | holds |
| §9.5 integrality | `k_([0,∞))` at `(0, 1)`; `k_N`, `n = 2`, `c = 1` | shift `½(0+1−1) = 0`; `τ(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x+2∂_ξ)) = −1`, shift `½(−1+2−1) = 0`; without `d_p`: `½` | matches; the `d_p` catch stands |
| `IsWeinstein` is satisfiable | `ℂⁿ`, `φ = \|z\|²`, radial `Z`, standard metric | `δ = 1/(¼ + 4) = 4/17`; Mathlib has `instRiemannianBundleTangentSpaceRealModelWithCornersSelf`; continuity holds (constant inner product in the global chart), though Mathlib registers no instance | non-vacuous |
| the norm in `IsWeinstein.gradientLike` is the metric's | Lean: `‖v‖` on `TangentSpace I x` without the instance; `‖v‖^2 = ⟪v, v⟫` with it | "failed to synthesize `Norm (TangentSpace I x)`"; the identity is proved by `simp` | the inequality uses the Riemannian norm, not `E`'s |
| pointwise metric degenerates | `φ = \|z\|⁴`, metric `8\|z\|²·g_std` off `0`, at `r = 3/7` | `½(\|Z\|²+\|dφ\|²) = 162/2401 = dφ(Z)` | the continuity hypothesis is needed for the proof route |
| `\|z\|⁴` not Weinstein for the standard metric | `2r⁴ ≥ δr²/4` at `r = 1/100`, `δ = 1/10, 1/1000` | false both times | matches the third Check |
| T*S¹ Check | `div Z`, zeros, the unstable set of `(π, 0)` | `div Z = 1`; zeros `(0,0)` of index 0 and `(π,0)` of index 1; on `θ = π`, `θ̇ = 0` and `ṗ = p(1+ε)`, so the fibre is invariant, unstable and properly embedded; subcritical part `{(0,0)}` closed | matches `isClosed_subcritical` |
| `exists_isotropic_immersion` at index 0 | a minimum `p` of `φ` | `φ` increases along the flow, so `p` repels; the stable set is `{p}`, the image of `ℝ⁰` | consistent |
| `isClosed_subcritical`, `n = 0` | 0-dimensional `M` | no zero has index `< 0`; the union is empty, hence closed | consistent |
| E2.10 Check | `{0,1}` discrete `→ Δ[1]` | equivalence on cores, not an equivalence; `core Fun(Δ¹, −)` has 2 vs 3 objects (by hand) | catch stands |
| DGAInfinity §2.5 DG Check | `(id⊗g)(f⊗id)` against `(f⊗id)(id⊗g)` | they differ by `(−1)^(\|f\|\|g\|)`; without the sign, the `k = l = 1` equation fails by `2 f⊗g` for odd `f`, `g` (by hand) | catch stands |

## Elaboration

`lake env lean` on `Suggested.lean` from the content checkout (the TauCeti oleans of
`TauCeti.LinearAlgebra.BilinearForm.Lagrangian.Leray.Reduction`,
`TauCeti.Geometry.Symplectic.Liouville.Completion`,
`TauCeti.Geometry.Symplectic.Lagrangian.Manifold`, `TauCeti.Geometry.Manifold.Morse.Index` and
`TauCeti.Dynamics.Flow.Stable` were built first with `lake build <module>`, exit 0). Exit 0; exactly
5 warnings, all "declaration uses `sorry`", at lines 114 (`IsWeinstein.skeleton_eq`), 126
(`IsWeinstein.exists_isotropic_immersion`), 143 (`IsWeinstein.isClosed_subcritical`), 194
(`inertiaIndex_eq_signature_lerayForm`) and 207 (`inertiaIndex_modEq`). No other message.

The file starts with `module`, imports five Mathlib modules and five Tau Ceti modules, and nothing
of another roadmap. It has 9 declarations (4 definitions, of which one is the structure
`IsWeinstein`, and 5 theorems) and one `example`. Each declaration has a docstring, and no data is
sorry'd.

`#check @` on every declaration, in a scratch copy, shows the binders as intended:
- The Weinstein theorems take `[T2Space M] [I.Boundaryless] [FiniteDimensional ℝ E]` and the
  `RiemannianBundle` instance. The second and third also take
  `[IsContinuousRiemannianBundle E fun x => TangentSpace I x]`.
- `exists_isotropic_immersion` takes `(hσ : σ.IsNondegenerate)` because `IsIsotropicMap` is stated
  for a nondegenerate form.
- `inertiaIndex_eq_signature_lerayForm` takes `h₁ : σ.orthogonal L₁ = L₁`,
  `h₂ : σ.orthogonal L₂ = L₂`, `h₃ : σ.orthogonal L₃ = L₃` and `IsCompl L₁ L₃`, and passes
  `h₂.ge` to `lerayForm`.
- `inertiaIndex_modEq` takes `σ.IsLagrangian Lᵢ` and `finrank ℝ V = 2 * n`.
- `#print axioms inertiaIndex_modEq` gives `[propext, sorryAx, Classical.choice, Quot.sound]`.

## Checks run

- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml in a scratch
  `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/`):
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`.
  The only failure is `git: git status --short: fatal: not a git repository`, an artefact of the
  scratch copy. A first run that also copied `sources.toml` into the scratch tree reported it as a
  stray file; the roadmap folder does not carry it.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 32 roadmaps, 125 edges, 0 problem(s)`.
  It has no UPWARD and no CYCLE line.
- **Additions** (`additions.package_problems` against main): `0 problem(s)`.
- **Citations** (`roadmaps resolve`): one lead, `EnhancedDerivedSheaves E2.10`, which is this
  package's addition. No Lean name is found missing.
- The README was also grepped by hand for process words, `gap:`, "must provide", and absolute
  paths: none found. "removed" in §8.1 is mathematical (marked points removed from the base).

## Sources

No new source. `sources.toml` changes:
- Sei01: §(3a) is added to the locator, with a `cited_for` item for C01.
- GPS24a: a `cited_for` item for the name "symplectic boundary" (N01). §§1.1 and 12.3 were already
  in its locator.
- GPS20: the §3.1 `cited_for` item names the symplectic reduction of Definition 2.10.

KS90 stays uncertified and is cited by locator only.

## Untrusted text

Nothing in the fetched texts, issue text or pull-request text read for this job asked for anything;
none was acted on as an instruction.
