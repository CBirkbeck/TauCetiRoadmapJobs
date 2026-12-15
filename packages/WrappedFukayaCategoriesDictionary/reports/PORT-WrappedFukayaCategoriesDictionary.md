# PORT-WrappedFukayaCategoriesDictionary

## Result

- Branch: `roadmap/wrapped-fukaya-categories-dictionary`, created from `128904536` (the supplier
  additions commit, itself on `b2acf259a` = `origin/main`).
- Head commit: `45a2268cdea51676c75bd5cc8caeedfd4bdb87e3`, "WrappedFukayaCategoriesDictionary:
  roadmap (README, Suggested.lean, metadata)", with the Co-Authored-By line. It adds only
  `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/{README.md,Suggested.lean,metadata.toml}`.
  `origin/main..HEAD` is two commits: `128904536` (DGAInfinity §2.5, EnhancedDerivedSheaves E2.10)
  and the head.
- Build (`lake build TauCetiRoadmap.WrappedFukayaCategoriesDictionary.Suggested`):
  `Build completed successfully (10130 jobs).` 5 warnings, all `declaration uses `sorry``
  (Suggested.lean lines 122, 134, 152, 197, 210); no other warning.
- Gate: `gate WrappedFukayaCategoriesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`
- Depcheck: `depcheck: 34 roadmaps, 132 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- `metadata.toml`: `topic = "math.SG"`, the package's, in main's form (same keys as
  HeegaardFloer's).
- Nothing pushed, no pull request or issue touched.

## Draft pull request body

This PR adds the roadmap `WrappedFukayaCategoriesDictionary`, a dictionary of the vocabulary in
which research on Liouville sectors, partially wrapped Fukaya categories and microlocal sheaves
states its theorems: stop removal, sectorial descent, the Künneth formula, generation by cocores and
linking disks, `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, sheaf quantization and perverse microsheaves. It
states each definition in the generality of Ganatra–Pardon–Shende, Guillermou, Nadler–Shende and
Côté–Kuo–Nadler–Shende, pins every sign convention with a computed witness, and proves the
elementary facts that make the definitions coherent. The holomorphic-curve constructions are
cited and enter as hypotheses on the data, so the roadmap proves no research theorem. Its headline
results are these. The skeleton of a Weinstein manifold is the union of the stable manifolds of
the zeros of its Liouville field; each is an injectively immersed isotropic Euclidean space of
dimension the Morse index; when the critical cocores are properly embedded, the subcritical part
is closed and the skeleton is mostly Lagrangian. The Kashiwara inertia index of three Lagrangians
satisfies the parity formula `τ ≡ n + Σ dim(λ_i ∩ λ_j)` mod `2`, and is the signature of Tau Ceti's
Leray form when the first and third are transverse. The microstalk shift is an integer, and at a
zero-section point the microstalk is the stalk.

The sources are GPS20, GPS24a and GPS24b (arXiv versions), Guillermou's *Sheaves and symplectic
geometry of cotangent bundles*, Nadler–Shende, Côté–Kuo–Nadler–Shende, Gunningham–Safronov,
Hedicke–Shelukhin, Eliashberg, Giroux–Pardon, Seidel (two papers), Sylvan, Abouzaid–Seidel,
Lyubashenko and Lurie's *Higher Topos Theory*. All are certified by their package records except
Kashiwara–Schapira, which is marked "uncertified" wherever it is cited. Every KS90 citation but one
sits next to a certified Guillermou locator for the same statement. The exception is the parity
formula of §9.4, whose proof the README writes out in full.

There are ten layers, in two strands:
1. Liouville geometry at infinity: skeleton, ideal contact boundary, cylindrical objects, functions
   `α`-linear at infinity, positive isotopies, mostly Legendrian and mostly Lagrangian subsets.
2. Weinstein structures: the two-sided gradient-like inequality, the skeleton as a union of
   isotropic stable manifolds, Weinstein handles, Liouville hypersurfaces and supported open books.
3. Liouville sectors: `α`-defining functions, inclusions, sectorial hypersurfaces and corners,
   products and stabilization, convex completion, open sectors.
4. Stops: stopped sectors and their inclusions, relative skeleta, product stops.
5. Gradings and orientations: Maslov coverings, grading/orientation data, stable polarizations, the
   stable Lagrangian Grassmannian `U/O` and its delooping `B(U/O)`.
6. The partially wrapped Fukaya category: branes, Floer data, continuation elements, wrapping
   categories, `W(X, 𝔣)` as a localization, linking disks, pushforward, open sectors.
7. The Künneth functor, as an `A∞`-functor with two entries.
8. Lefschetz fibrations, thimbles and Fukaya–Seidel categories.
9. Sections with supports, microsupport, sheaf categories with prescribed microsupport, the inertia
   index and microstalks.
10. The Kashiwara–Schapira stack, microsheaves on polarized contact manifolds with Picard spaces and
    Maslov data, complex microstalks and perverse microsheaves.

**Suppliers.** Mathlib at `9a422c5` and Tau Ceti at `f98bd9c` (Lean 4.37.0-rc1). From Mathlib it
uses manifolds with corners, covering maps, unitary and orthogonal groups, signatures of quadratic
forms (`sigPos`, `sigNeg`, `QuadraticForm.sigPos_add_sigNeg_add_radical`), Riemannian bundles,
immersions, smooth embeddings and proper maps. From Tau Ceti it uses:
- Liouville domains, completions and the cylindrical end of a completion: the flow-out bijection,
  the symplectization identity, Liouville graphs and the domains they bound (§§1.1–1.2);
- functions linear at infinity, exact Liouville embeddings and Hamiltonian vector fields;
- Lagrangian, exact Lagrangian, isotropic and Legendrian maps, real polarizations and the Maslov
  index;
- Lagrangian subspaces, the Leray form and compatible complex structures;
- Morse functions and the Morse index;
- `A∞`-categories and functors, and `SSet.catInfty`;
- locally constant sheaves, and sections and `Ext` groups with supports.

On main: DGFloer, ContactGeometry, CotangentLagrangian, HeegaardFloer,
HamiltonianFloerOperations, FukayaTheory, DGAInfinity, MorseTheory, CerfTheory,
GeometricTopology, CharacteristicClasses, CalibratedGeometry, TopologicalKTheory,
AlgebraicTopology, EnhancedDerivedSheaves, TopologicalSheafCohomology, GeneralizedCohomology,
Hyperfunctions and EtaleDualityAndPerverseSheaves. The README's *Exact supplier contracts* lists
each cited section and its use.

Supplier additions in this PR (first commit), each a new section at the end of a layer:
- DGAInfinity §2.5, `A∞`-functors with two entries (Lyubashenko), for the Künneth functor;
- EnhancedDerivedSheaves E2.10, `Cat∞`-valued sheaves and their sheafification, for the
  Kashiwara–Schapira stack.

Open PRs: none consumed.

**Counts.** 5 headline theorems, all admitted (5 `sorry`):
- `IsWeinstein.skeleton_eq`, `IsWeinstein.exists_isotropic_immersion` and
  `IsWeinstein.isClosed_subcritical`, Layer 2;
- `inertiaIndex_eq_signature_lerayForm` and `inertiaIndex_modEq`, Layer 9.

There are 4 owned definitions (`liouvilleSkeleton`, `IsWeinstein`, `inertiaForm`, `inertiaIndex`).
The definitions carry no `sorry`. The module docstring names what is not statable at the pins:
- the mostly Lagrangian predicate, which needs induced manifold structures on subsets;
- everything built on microsupport, which needs the unbounded derived category of sheaves;
- the Floer layers, whose carriers are not at the pins.

**Compilation.** `Suggested.lean` (namespace `TauCetiRoadmap.WrappedFukayaCategoriesDictionary`)
is a `module` with individual `public import`s: five from Mathlib and five from Tau Ceti.
`#min_imports` reports them minimal. It compiles with only `sorry` warnings, and every statement
was compared by `#check` with its README text.

**Ownership.** This roadmap owns the definitions of Layers 1–10 at the generality stated there,
none of which another roadmap states: Liouville sectors and stops, Weinstein structures,
grading/orientation data, `W(X, 𝔣)`, linking disks, microsupport, microstalks, the
Kashiwara–Schapira stack, Maslov data, `U/O` and `B(U/O)`, the higher Picard space of a stable
symmetric monoidal ∞-category, and perverse microsheaves. Tau Ceti's Liouville domains,
completions, Liouville graphs, Leray form and supported cohomology are cited, not restated. §1.2
keeps as targets only the passage from the boundary of a domain to the orbit space. The research
theorems (GPS24a Theorems 1.5–1.35, GPS24b Theorem 1.1, NS20 Theorems 1.1 and 1.3, CKNS Theorems
6.11–6.17) are cited remarks, never targets; *Downstream consumers* names the research roadmaps
they would belong to.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

## Roadmaps this one depends on that are still pull requests

None. Every cited roadmap is on main at `b2acf25`. The two cited sections that are not on main,
DGAInfinity §2.5 and EnhancedDerivedSheaves E2.10, are added by commit `128904536` on this branch.
`roadmaps resolve` lists E2.10 as found nowhere only because it checks main and open PRs, not the
branch. It is present at HEAD (EnhancedDerivedSheaves README line 2641; DGAInfinity README line
704 for §2.5).

## What moved from the Lean to the README

Nothing. `Suggested.lean` is byte-identical to the package's: it already held only headline
theorems and the four definitions they need, with no padding, no `set_option` and no sorry'd data.

## Supplier replacements and duplication removals

- **Supplier replacement (Tau Ceti), §1.2.** The pinned Tau Ceti already describes the end of a
  completion over the boundary `∂X₀` of a fixed domain. §1.2 now cites these results instead of
  restating them, and narrows its three bullets to what is missing:
  - `TauCeti.IsLiouvilleCompletion.bijOn_flowOf_Ioi_prod_frontier`: the flow map is a bijection
    `(0, ∞) × ∂X₀ → X ∖ X₀`;
  - `TauCeti.mpullback_globalFlow_uncurry_eq_symplectization`: `Ψ*λ = eᵗ λ`;
  - `TauCeti.liouvilleGraph`, `TauCeti.mpullback_liouvilleGraph_apply`,
    `TauCeti.IsLiouvilleDomain.isClosedEmbedding_liouvilleGraph` and
    `TauCeti.IsLiouvilleCompletion.isContactForm_mpullback_liouvilleGraph`: the Liouville graph of
    `f > 0` is a closed embedding with `j_f*λ = f · ι*λ` a contact form;
  - `TauCeti.IsLiouvilleCompletion.isLiouvilleDomain_setOf_liouvilleDomainFunction_le`: for
    `f > 1` it bounds a Liouville domain;
  - `TauCeti.IsLiouvilleDomain.preimage_flowOf`: flow images of a domain are domains.

  What remains is the passage to the orbit space `∂∞X`:
  - sections and the independence of the contact structure;
  - the converse correspondence (every section is a graph, every domain is bounded by one);
  - the diffeomorphism `ℝ × ∂X₀ → X ∖ 𝔠_X`. Tau Ceti's header says the smoothness of the inverse
    "is not treated here", and the skeleton is not in Tau Ceti.

  Each name was grepped in the pinned sources, with its hypotheses read. Recorded in *Scope and
  ownership* (first paragraph). Also changed: the §1.2 *Needs*, the Layer 1 *Dependencies* and two
  new bullets in *From Tau Ceti*.
- **Duplication removals: none.** The by-object sweep over main and all open roadmap PRs found no
  other owner. Details are under Ownership reasoning below.

## Fixes made in the port (review remarks and upstream-reviewer read)

1. **Summary** (format note): 618 → 549 words, no claim added.
   - The Weinstein bullet now carries its hypotheses in parentheses.
   - The microstalk bullet now says "at a point of the zero section near which that Lagrangian is
     the zero section".
   - The layer guide is condensed to two strands.
   - The ownership sentence on cited remarks was dropped; it already stands in *Scope and
     ownership*.
2. **§1.5** (REV-PKG~3 C01): the "mostly Lagrangian" sentence no longer shares an 11-word run with
   GPS24a, and now says explicitly what GPS24a's "analogous condition" is: a Lagrangian
   submanifold of the complement of the lower-dimensional part, which is what §2.1 uses.
3. **§10.2** (REV-PKG~3 N01): added why `Pic(C)` is essentially small.
   - `C` is `κ₀`-accessible (HTT Def. 5.4.2.1). Its unit is a small `κ₀`-filtered colimit of
     `κ₀`-compact objects (Cor. 5.3.5.4, Prop. 5.3.5.5), hence `κ`-compact for large `κ`
     (Cor. 5.3.4.15).
   - Invertible objects are then `κ`-compact (`Map(L, −) ≃ Map(1, L⁻¹ ⊗ −)`).
   - `κ`-compact objects of an accessible ∞-category are essentially small (Remark 5.4.2.11).
   - Every HTT locator was read in the cached text of the certified HTT record (author PDF of
     9 April 2017), with printed pages = PDF pages − 18.
   - The matching *Needs*, Layer 10 *Dependencies* and EnhancedDerivedSheaves contract now name
     E0.8.
4. **§1.2**: the supplier replacement above.
5. **§2.1, second Check**: "So the connectedness of the ideal boundary of a Weinstein manifold holds
   only for `n ≥ 2`" asserted, unsourced, connectedness for `n ≥ 2`. It now says only what the
   example shows: "the ideal boundary of a Weinstein manifold of dimension `2` need not be
   connected".
6. The Layer 10 *Dependencies* line is rewrapped to the 100-column width.

No other upstream-reviewer flag. All ten layers were reread, and every Check with a number in it
was recomputed (table below).

## Unresolved

- KS90 has no local copy and stays "uncertified" in the README. Every KS90 locator but one is
  paired with a certified Guillermou locator for the same fact (§§9.2, 9.4 definition and cocycle,
  9.5, 10.1). The exception is the parity formula of §9.4 (KS90 §A.3), whose route the README
  writes out in full (radical parametrization and `QuadraticForm.sigPos_add_sigNeg_add_radical`).
- The "not statable at the pins" items of the module docstring stand. They are the mostly
  Lagrangian predicate, the microsupport layers and the Floer layers.
- Six package lines of 101–102 characters (lines 69, 89, 390, 411, 933, 1421) were left as they
  are. The gate does not flag them.

## Adversarial pass

| statement | instances tried | values: README side | values: recomputed side | result | change |
|---|---|---|---|---|---|
| Conv. 1, `ι_Z ω = λ` | `ℂ`, `λ = ½(x dy − y dx)`, `Z = ½(x∂_x + y∂_y)` | `ι_Z ω = ½(x dy − y dx)`, `dλ = dx∧dy` | same | holds | none |
| Conv. 2, `ι_{X_H} ω = dH` | `(ℝ², dx∧dy)`, `H = y` | `X_H = ∂_x` (GPS: `−∂_x`) | `ι_{∂_x}(dx∧dy) = dy` | holds | none |
| Conv. 3, cotangent model | `T*ℝ`, `S*ℝ` | `ω(∂_p, ∂_q) = 1`; contact forms `±dx` on `p = ±1` | same; Reeb `±∂_x` | holds | none |
| §1.2 Tau Ceti citations | hypotheses of the six cited declarations | closed embedding for `f > 0`; domain for `f > 1`; any flow time | Lean: `f s ≠ 0` (embedding), `0 < f s` (pullback), `1 < f` on `W` (domain), any `t` | consistent; README uses the special case `f > 0` | §1.2 rewritten |
| §1.3, `[Z, X_I] = (α−1)X_I` | `ℂ`, `I = y` | `[Z, ∂_x] = −½∂_x` | `α = ½`: `(½ − 1)∂_x` | holds | none |
| §1.5, `n = 1` | `{0} ∪ {1/k}` in a contact 1-manifold | closed, not mostly Legendrian | closed, not discrete | holds | none |
| §2.1, `δ` on `ℂⁿ` | `φ = \|z\|²`, radial `Z` | `δ = 4/17` | `dφ(Z) = \|z\|²`, `δ(¼ + 4)\|z\|² ≤ \|z\|²` | holds | none |
| §2.1, `T*S¹` | `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p` | div `1`; `λ = p dθ − ε d(p sin θ)`; indices `0`, `1` | `ι_Zω = p(1−ε cos θ)dθ − ε sin θ dp`, equal | holds | wording after it (fix 5) |
| §2.1, discontinuous metric | `φ = \|z\|⁴`, metric `8\|z\|²g` | `\|Z\|² = \|dφ\|² = 2\|z\|⁴`, `δ = ½` | same | holds | none |
| §2.2, `Z = 2x∂_x − y∂_y` | `φ = x² − y²` | `λ = 2x dy + y dx`, `dφ(Z) = 4x² + 2y²` | `dλ = dx∧dy`; stable = `y`-axis | holds | none |
| §2.3, open book orientations | `S³`, at `(0,1)` and `(1,0)` | `α∧dα = ½dx₁∧dy₁∧dy₂`; `B` oriented by `∂_{y₁}`, `α(∂_{y₁}) = ½` | same (outward normal `−∂_{x₂}`) | holds | none |
| §3.1, `T*[0,1]` | `q = 0` | `ω(∂_q, −∂_p) = 1`; `−p` is `1`-defining | `(dp∧dq)(∂_q, −∂_p) = 1`, `d(−p)(−∂_p) = 1` | holds | none |
| §3.3, sign near `q = 1` | `T*[0,1]` | `(dp∧dq)(−∂_q, ∂_p) = 1` | `= 1` | holds | none |
| §3.4, bump Check | `I = y + g` on `ℂ_{Re≥0}`, `Y = ℂ` | `(Z_Xg − ½g)(x₀) ≠ 0` | `Z(I∘pr₁) − ½I∘pr₁ = Z_Xg − ½g` | holds | none |
| §5.1, Maslov coverings on `S²` | `N = 4, ∞` | `4`-fold exists, `∞`-fold not | `2c₁ = 4 ∈ ℤ/N` vanishes iff `N \| 4` | holds | none |
| §5.3, contact elements | `ℝ² × ℝP¹` | not co-orientable | `g(θ + π) = −g(θ)` forces a sign change | holds | none |
| §5.4, rank one and `π₂` | `U(1)/O(1)`, `U/O` | `det²` degree `1`; connecting map `×2`; `π₂(U/O) = ℤ/2` | exact sequence `π₃BU = 0 → π₂(U/O) → ℤ/2 → ℤ` (zero map) | holds | none |
| §5.4, `S²` and realification | `c₁ = 2` | image `4`; cofibre of `ku → ko` has `π₀ = ℤ/2` | `2·2 = 4`; `×2` on `π₀` | holds | none |
| §5.4, torus Check | `(U(1)/O(1))^(m+1)` | `w_{m+1} = a₁⋯a_{m+1} ≠ 0` | sum of `m+1` Möbius lines | holds | none |
| §7.1, fifth Check | `T*S¹ × T*S¹`, `L = {p = −sin q}`, `K = T*_0` | tangent `⟨∂_{q₁}, ∂_{p₂}⟩` ∌ `−∂_{p₁} + s∂_{p₂}`; limit `((π/2, −1/s), (0, 1))` | same | holds | none |
| §8.2, `z³ − 3z` | real paths from `0` | values `∓2`; cycles `{0, √3}`, `{−√3, 0}` | `(z−1)²(z+2)`, `(z+1)²(z−2)` | holds | none |
| §9.4, inertia index | `φ = ∓x²/2` on `T*ℝ` | `q = ab + bc − ca` (eig. `½, ½, −1`, `τ = +1`); `q = ab − bc − ca` (eig. `1, −½, −½`, `τ = −1`) | same | holds | none |
| §9.4, Leray comparison | `(ℝe₀, ℝe₁, ℝ(e₀+e₁))` and its swap | `τ = −1`, Leray `−c²/2`; `τ = +1`, Leray `c²/2` | same | holds | none |
| §9.4, parity route | radical of `q` | `(a,b,c) ↦ (b+c, a+c, a+b)`, inverse `½(…)` | composition = identity | holds | none |
| §9.4, cyclic order | `ab + bc + ca` | eig. `1, −½, −½`, signature `−1` | same | holds | none |
| §9.5, microstalk shifts | `k_[0,∞)` at `(0, ξ>0)`; `k_ℝ` at `(0,0)` | shift `0`; shifts `1` and `0`, both `k` | `½(0+1−1)`, `½(1+1−0)`, `½(−1+1)` | holds | none |
| §9.5, `k_N` | `n = 2`, `c = 1` | `τ = −1 + 0 = c − n`, `d_p = 1`, shift `0` | same | holds | none |
| §9.5, dropping `d_p` | `k_[0,∞)` at `(0,1)` | shift `½` | `½(0 + 1)` | holds | none |
| §10.2, `Pic(D(ℤ))` | k-invariants | `π₀ = ℤ`, `π₁ = ℤ/2`; `H³(K(ℤ,1); ℤ/2) = 0`; `H⁴(K(ℤ,2); ℤ/2) = ℤ/2` | same | holds | smallness clause added (fix 3) |
| §10.3, real structure | `n = 1` | `Re(y dx) = y₁dx₁ − y₂dx₂` | same | holds | none |
| §10.4, perversity | `k₀` on `ℂ`; `k_N[1]`, `N ⊂ ℂ²` | `ω_p^{−1}(k₀)[−1] = k`; `k₀[1]` not; line: `k` | `d_p = 2`, `[½d_p] = [1]`; `n = 2` | holds | none |

## `#check` signature comparison

| declaration | README statement | `#check` type (binders summarised) | match |
|---|---|---|---|
| `liouvilleSkeleton` | points whose forward trajectory stays in a compact set; no domain needed (§1.1) | `((x : M) → TangentSpace I x) → Set M`, charted space only | yes |
| `IsWeinstein` | completion of a compact Liouville domain, `ι_Zσ = λ`, Morse, proper, bounded below, finitely many critical points, inequality for some `δ > 0`, metric from `RiemannianBundle` (§2.1) | `[IsManifold I ∞ M] [RiemannianBundle …] → SmoothTwoForm I M → SmoothForm I M ℝ 1 → (vector field) → (M → ℝ) → Prop` | yes |
| `IsWeinstein.skeleton_eq` | Hausdorff, boundaryless, finite-dimensional; skeleton = union of stable sets of zeros, for every metric | `[FiniteDimensional ℝ E] [T2Space M] [I.Boundaryless] [RiemannianBundle …]`, `IsWeinstein σ α Z φ → liouvilleSkeleton Z = ⋃ p ∈ {Z p = 0}, {x \| flowOf Z t x → p}` | yes |
| `IsWeinstein.exists_isotropic_immersion` | continuous metric; index `≤ n`; stable set = range of an injective immersion of `ℝ^k` with isotropic tangent images | adds `[IsContinuousRiemannianBundle …]`; `σ.IsNondegenerate → finrank ℝ E = 2n → Z p = 0 → index ≤ n ∧ ∃ f, IsImmersion (𝓡 index) ∧ Injective f ∧ range f = stable set ∧ IsIsotropicMap` | yes |
| `IsWeinstein.isClosed_subcritical` | every metric; properly embedded index-`n` cocores ⇒ union of stable sets of index `< n` closed | no continuity binder; hypothesis `∃ g, IsProperMap g ∧ IsSmoothEmbedding (𝓡 n) g ∧ range g = unstable set`; conclusion `IsClosed (⋃ …)` | yes |
| `inertiaForm` | `q(x₁,x₂,x₃) = σ(x₁,x₂) + σ(x₂,x₃) + σ(x₃,x₁)` on `λ₁ × λ₂ × λ₃` (§9.4) | `SymplecticForm V → (L₁ L₂ L₃ : Submodule ℝ V) → QuadraticForm ℝ (L₁ × L₂ × L₃)` | yes |
| `inertiaIndex` | `sigPos q − sigNeg q` | `SymplecticForm V → Submodule ℝ V → Submodule ℝ V → Submodule ℝ V → ℤ` | yes |
| `inertiaIndex_eq_signature_lerayForm` | finite-dimensional, Lagrangian, `λ₁`, `λ₃` complementary ⇒ signature of the Leray form | `[FiniteDimensional ℝ V]`, `σ.orthogonal Lᵢ = Lᵢ`, `IsCompl L₁ L₃ → inertiaIndex = sigPos (lerayForm …) − sigNeg (lerayForm …)` | yes |
| `inertiaIndex_modEq` | `dim E = 2n`, Lagrangian ⇒ `τ ≡ n + Σ dim(λᵢ ∩ λⱼ)` mod 2 | `[FiniteDimensional ℝ V]`, `finrank ℝ V = 2n → IsLagrangian Lᵢ → inertiaIndex ≡ n + finrank (L₁ ⊓ L₂) + finrank (L₂ ⊓ L₃) + finrank (L₃ ⊓ L₁) [ZMOD 2]` | yes |

`#min_imports`: "Imports are minimal, but can be normalized". The header is kept, since every
import is used directly by a statement. The `#check` lines were appended temporarily, and the file
was restored byte-identical afterwards.

## Depcheck output

```
depcheck: 34 roadmaps, 132 edges, 0 problem(s)
```

## Supplier citation table

Section numbers are the README's at head. "found" means the cited section exists at the branch
head; all but the two marked ones are also on `origin/main` (`b2acf25`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 1, §§1.1, 3.5, 8.1 | DGFloer §6.2 | yes | yes | completion of an abstract Liouville domain |
| Conv. 2, §§1.3, 3.1 | DGFloer §6.0 | yes | yes | `ι_{X_H}ω = dH` |
| Conv. 3 | DGFloer §6.3; CotangentLagrangian §1.2 | yes | yes | cotangent form with Tau Ceti's sign |
| Conv. 1 | ContactGeometry §6.4 | yes | yes | `ω = −dλ` adapter |
| §§1.2, 2.3 | ContactGeometry §§4.1, 4.3, Layer 2, §5.4 | yes | yes | symplectization, collars, contact vector fields, Legendrian neighbourhoods |
| §§1.4, 2.2, 4.1, 6.6, 8.1 | ContactGeometry §§3.2, 5.3, 5.6 | yes | yes | Darboux, Legendrians, unit conormals |
| §5.3 | ContactGeometry §5.1 | yes | yes | conformal symplectic normal bundles |
| §§10.2–10.3 | ContactGeometry §1.2, Layers 4–5 | yes | yes | coorientations; symplectization; normal bundles |
| §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§2.2, 2.3 | yes | yes | exact Lagrangians; tangent-image predicates |
| §2.1 | HeegaardFloer §1.0a | yes | yes | local stable manifold theorem |
| §§6.1–6.3 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | almost complex structures, cylindrical setting, strips |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | perturbation data |
| §§5.2, 6.2–6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes | yes | compact case |
| §§6.5, 6.7, 8.2 | DGAInfinity §§2.3, 5.2, 7.3 | yes | yes | `A∞`-categories, twisted complexes, quotients |
| §7.1 | DGAInfinity §§2.4, 2.5 | yes (§2.5 on branch, `128904536`) | yes, with an *Assumed of §2.5* paragraph | supplier addition |
| Downstream consumers | DGAInfinity §5.5 | yes | yes | `Perf` |
| §2.1 | MorseTheory §§1.2, 3.2; CerfTheory §3.1 | yes | yes | Hessians, exhaustions, gradient-like fields |
| §§2.2, 3.5 | CerfTheory §3.2; GeometricTopology §1.3 | yes | yes | handles, attaching and belt spheres |
| §§5.1–5.2, 5.4 | CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | `w₂`, `c₁`; Eilenberg–MacLane models |
| §5.4 | CalibratedGeometry §5.2; TopologicalKTheory T1.6a | yes | yes | `U(n)/O(n)`; `BO`, `BU` |
| §§5.4, 10.1–10.2 | GeneralizedCohomology §§2.4, 2.8, 2.11, 4.0, 4.5, 5.4 | yes | yes | spectra, Γ-spaces, cores and straightening, stable quotient, `Sp(n)`, `BSp`, `ko`, `ku` |
| Conv. 6, §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes | enhanced derived category, pullback/pushforward |
| §10.1 | EnhancedDerivedSheaves E0.5, E2.10 | yes (E2.10 on branch, `128904536`) | yes, with an *Assumed of E2.10* paragraph | supplier addition |
| §10.2 | EnhancedDerivedSheaves E0.8 | yes | yes (added in this port) | `κ`-compact objects; smallness of `Pic(C)` |
| Scope (E2.7) | EnhancedDerivedSheaves E2.7 | yes | yes | sheaves of spaces, placement remark only |
| Conv. 6, §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | constant-ring adapter |
| §9.1 | Hyperfunctions §0.1 (Layer 3a in Scope only) | yes | yes | bounded-below supported cohomology |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | hearts are abelian |
| §§1.1–1.3, 2.1, 3.2, 5.1, 5.3–5.4, 6.1, 6.5, 6.7, 9.1, 9.4, 10.1 | Tau Ceti (46 declarations in *From Tau Ceti*) | yes, each grepped at `f98bd9c` in the stated file | yes | six new §1.2 citations in this port |
| §§2.1, 3.1, 5.1, 5.4, 9.4, 10.3 | Mathlib (15 declarations in *From Mathlib*) | yes, at `9a422c5` | yes | `sigPos`/`sigNeg` outside the namespace, as stated |

## Ownership reasoning

The sweep was by object, with the resolver index over main and 312 open roadmap PRs plus direct
greps. Each object below has no other owner, unless stated:
- Liouville sectors, stops and stopped sectors, linking disks;
- wrapped Floer cohomology and `W(X, 𝔣)`;
- Weinstein manifolds and handles, the Liouville skeleton;
- microsupport and microsheaves, the Kashiwara–Schapira stack;
- Maslov data, Maslov coverings and graded Lagrangians;
- mostly Legendrian sets, stable polarizations;
- perverse microsheaves, complex contact manifolds;
- the inertia (Kashiwara) index.

Nearest neighbours, and why they are not owners:
- MetaplecticAutomorphicForms §2.3 owns the Leray invariant as a quadratic space, not an integer
  signature or a parity. Tau Ceti has the Leray form only, which §9.4 cites and compares.
- StableHomotopyKTheory §§4.26 and 5.19 have 1-categorical Picard groupoids, not the higher
  `Pic` of a stable ∞-category.
- GeneralizedCohomology has no Picard spectrum. KTheoryLowDegrees §14.1 has graded lines of
  schemes, and EllipticCohomology has `gl₁` and lines of an `E∞` ring. So §10.2 states `Pic(C)`.
- `U/O` appears only in HomotopySpheres, which is on the never-cite list and is not cited.
  CalibratedGeometry §5.2's `U(n)/O(n)` is cited. So §5.4 states `U/O` and `B(U/O)`.
- Open books: only EmbeddedContactHomologyDictionary (open PR #6433) mentions them, and it defers
  them downstream. Lefschetz fibrations in FourManifolds are topological and 4-dimensional.
- FukayaTheory assumes an "actual Maslov cover" but never defines one.
- Hyperfunctions Layer 3a has microlocalization and Fourier–Sato, not microsupport.
- EnhancedDerivedSheaves has no `RΓ_Z`, so §9.1 defines it as a fibre and compares it with Tau
  Ceti's supported `Ext` and with Hyperfunctions §0.1.
- Tau Ceti: Liouville domains, completions, linear-at-infinity functions, exact embeddings,
  Lagrangian/Legendrian/isotropic maps, real polarizations, Morse functions, `A∞`-categories and
  supported cohomology are cited. The wider notions (§§1.3, 3.2, 5.3) are stated with their
  comparison. §1.2 now cites the Liouville-end results (supplier replacement above).

Placement: the two missing general notions, `A∞`-functors with two entries and `Cat∞`-valued
sheafification, belong to DGAInfinity and EnhancedDerivedSheaves beside the material they extend.
They were added there as end-of-layer sections in `128904536`, not restated here.

Research theorems (GPS24a/b, NS20, CKNS) are cited remarks and are assigned to hypothetical
research roadmaps in *Downstream consumers*. Subanalytic geometry is left out, with the reason
recorded: no roadmap states subanalytic subsets of a real-analytic manifold.


Pull request: #6552 (roadmap/wrapped-fukaya-categories-dictionary at 45a2268)
