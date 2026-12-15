# FIX-PKG-WrappedFukayaCategoriesDictionary~2

This round repairs the findings of `REV-PKG-WrappedFukayaCategoriesDictionary`, the review of the
package at head 6dbaa95. The review has:
- one finding, F01 (P2);
- three small corrections, C01–C03;
- two notes, N01–N02.

Files changed:
- `packages/WrappedFukayaCategoriesDictionary/README.md`
- `packages/WrappedFukayaCategoriesDictionary/Suggested.lean`
- `packages/WrappedFukayaCategoriesDictionary/sources.toml`
- `packages/WrappedFukayaCategoriesDictionary/additions/cat-valued-sheafification.md`

`design/plan.json`, `additions.json` and `metadata.toml` are unchanged. I settled each item on the
mathematics and against the cached source at its locator. Source line numbers below refer to the
worker's cached extractions.

## REV-PKG-WrappedFukayaCategoriesDictionary/F01 (P2) — applied

§10.2 *Needs* "AlgebraicTopology §8.8" (discrete groups only) → new §5.4 states `U/O`,
`B(U/O) = Ω^∞ cofib(ko → ku)`, `BO → BU → B(U/O)`, `π₁`, `π₂`, null-homotopies as stable real
forms and the canonical `BSp` null-homotopy. §10.2 defines `Pic(C)`, `BⁿPic(C)` and the Maslov map
(delooping cited); §10.3 cites §5.4.

### Evidence

- **Diagnosis confirmed.** AlgebraicTopology §8.8 on main is the classifying space of a discrete
  group. Nothing cited stated the topological classifying spaces, `U/O` with a delooping, `Pic(C)`
  or the map to `B²Pic(C)`. §10.3 named no supplier for `BSp → BU → B(U/O) → B(τ_(≤2)(U/O))`.
- **Owners found for what exists.**
  - TopologicalKTheory T1.6a defines the stable Grassmannians `BO` and `BU` as rank-colimits of the
    fixed-rank carriers. It proves the fixed-rank `BO(n)`/`BU(n)` classification over paracompact
    Hausdorff bases and the stable pullback classification. This is the "numerable `BO`/`BU`
    classification" the review traced to TopologicalKTheory T1.
  - GeneralizedCohomology owns the other inputs:
    - §2.4: the stable category and cofibre triangles;
    - §2.8: the Γ-space machine, with very special Γ-spaces giving Ω-spectra, and bipermutative
      input;
    - §2.11: cores, marked straightening, symmetric monoidal ∞-categories as coCartesian
      fibrations over `N(Fin_*)` with Segal fibres, and rectification of diagrams;
    - §4.0: `Sp(r)` connected and simply connected, the first-column fibration
      `Sp(r−1) → Sp(r) → S^(4r−1)`, `BSp(r)` and the complex restriction;
    - §4.5: stable `BSp`;
    - §5.4: connective `ko` and `ku` from the skeletal bipermutative categories with endomorphisms
      `O(r)` and `U(r)`, compared with `ℤ × BO` and `ℤ × BU`.
- **No owner for the rest.**
  - I searched the READMEs on main, under `Completed/` and at the open heads for `U/O`, `B²Pic`,
    "Picard space", "Picard spectrum" and "invertible objects".
  - `U/O` occurs only in HomotopySpheres, which may not be cited, and in an unrelated arithmetic
    roadmap.
  - "Picard space" occurs only in the algebraic-geometry sense, for the Picard algebraic space of a
    morphism.
  - EnhancedDerivedSheaves has 1-categorical invertible objects (`MonoidalCategory.IsInvertible`)
    and no Picard space. StableHomotopyKTheory §4.26 has 1-categorical Picard groupoids only.
- **Placement.** I stated these objects in this roadmap, the first of the two options the review
  offers:
  - `U/O` and `B(U/O)` go in a new §5.4, at the end of the layer whose §5.3 needs them;
  - `Pic(C)`, `BⁿPic(C)` and the Maslov map go into §10.2 itself.

  The Maslov map is built from microsheaves (NS20 §10.1 (23)–(24)), so it belongs to this roadmap.
  Its `E∞` delooping stays a cited fact: NS20 Proposition 10.7, Corollary 10.9, Theorem 10.10 and
  Proposition 10.11, and CKNS Theorem 4.22.
- **Locators read** (NS20 = `7959d581…`, CKNS = `275b7c07…`, GPS24b = `c69aff05…`):
  - NS20:
    - the coefficient category and `Pic` at the opening of §10 (NS20 lines 2157–2162);
    - (23)–(24) (NS20 lines 2182–2206);
    - footnote 11 (NS20 line 2248);
    - classification by `B²Pic(C)` (NS20 lines 2363–2365);
    - Proposition 10.7 to Proposition 10.11 (NS20 lines 2382–2443).
  - CKNS:
    - Definition 3.1 (CKNS line 264) and lifts as null-homotopies (CKNS lines 282–290);
    - the stabilized groups and `LGr = U/O` (CKNS lines 299–314);
    - `det²` on `τ_(≤1)` (CKNS line 322), Definition 3.5 and Remark 3.6 (CKNS lines 325–341);
    - Lemma 3.7 (CKNS line 342) and the proof of Lemma 3.9 (CKNS lines 360–369);
    - Theorem 4.22 and Definition 4.23 (CKNS lines 771–782);
    - functoriality in `C` (CKNS lines 822–824) and Theorem 4.26 (CKNS lines 831–837);
    - Lemma A.1 (CKNS line 1483), Proposition A.3 and the paragraph after it (CKNS lines
      1560–1578).
  - GPS24b: §5.3 and Remark 5.2 (GPS24b lines 1440–1540).
- **A false Check, found by the repair.** The old second Check of §10.2 said:

  > `Pic(C) = ℤ × B(ℤ/2)` (GPS24b Remark 5.2), so `B²Pic(C) = B²ℤ × B³(ℤ/2)`

  The second equality is false. The symmetry of `ℤ[1] ⊗ ℤ[1]` is `−1`, so the k-invariant of the
  spectrum `pic` is `Sq²` after reduction mod `2`. On `B²Pic` it is `ι² mod 2 ≠ 0` in
  `H⁴(K(ℤ, 2); ℤ/2)`. CKNS Remark 3.6 and Appendix A say the same.

  The replacement Check:
  - splits the space statement from the infinite-loop statement;
  - identifies `ℤ`-Maslov data with grading/orientation data through CKNS Theorem 4.26;
  - shows that orientation data exist given a grading and form an `H²(U; ℤ/2)`-torsor;
  - matches them with §5.2's background maps after one choice (CKNS Proposition A.3).
- **Pattern repaired everywhere.**
  - §5.2 sentence: "rewrites it as a null-homotopy of `X → B²ℤ × B³(ℤ/2)`, which §10.2 uses" →
    "…of a map `X → B²ℤ × B³(ℤ/2)`; §10.2 compares it with `ℤ`-Maslov data, whose target does not
    split as that product".
  - Summary: the layer guide for (5) and the sentence on where the strands meet.
  - Layer 5 Examples and Dependencies; Layer 10 Dependencies (AlgebraicTopology §8.8 dropped).
  - Scope and ownership: the CharacteristicClasses/AlgebraicTopology bullet, now §8.8c only plus
    the TopologicalKTheory and GeneralizedCohomology owners, and a paragraph saying `U/O`,
    `B(U/O)`, `Pic(C)`, its deloopings and the Maslov map are stated here.
  - Supplier contracts:
    - AlgebraicTopology: now §8.8c only, used in §§5.2, 5.4;
    - GeneralizedCohomology: §§2.4, 2.8, 2.11, 4.0, 4.5, 5.4;
    - new `### From TauCetiRoadmap.TopologicalKTheory`;
    - Mathlib: `Matrix.unitaryGroup` and `Matrix.orthogonalGroup`;
    - Tau Ceti: `TauCeti.SymplecticForm.exists_compatible`.
  - `sources.toml`:
    - locators and `cited_for` of NS20, CKNS and GPS24b;
    - a GPS24b `version_note` recording the Remark 5.2 error.

## REV-PKG-WrappedFukayaCategoriesDictionary/C01 (small correction) — applied

§3.5: "for extensions `f` bounded in `C^∞`, `X̄` is a Liouville manifold" → "for extensions `f`
bounded in `C^∞` that keep the two properties of GPS20 Proposition 2.25 (support in `F₀ × ℂ` for a
Liouville domain `F₀ ⊆ F`, and agreement with functions `f_(±∞)` on `F` for `|I|` large), `X̄` is a
Liouville manifold". The sources are GPS20 lines 789–796 (Proposition 2.25) and GPS20 line 878
(Lemma 2.31). Both were already in the GPS20 locator.

## REV-PKG-WrappedFukayaCategoriesDictionary/C02 (small correction) — applied

§9.1: "Hyperfunctions §0.1 owns supported cohomology …, which is narrower" → Tau Ceti's four
`CategoryTheory.Sheaf` carriers:
- `supportedSubmodule`, `supportedSubmoduleSheaf`;
- `supportedModuleH` = `Extⁿ(Q_S(W), F)`;
- `rightDerivedSupportedSubmoduleSectionsIso`.

Hyperfunctions §0.1 builds on them, and both are narrower than `RΓ_Z`. There is a new Prove bullet:
`Hⁿ RΓ(W, RΓ_Z F) ≅ H_Zⁿ(W, F)` for a sheaf in degree `0`, with a route. A new Check computes it on
`ℝ`.

Also repaired:
- §9.1 *Needs* and Layer 9 Dependencies;
- the Scope bullet on Hyperfunctions;
- "From Tau Ceti", with the four names, their files and the universe constraint
  `X : TopCat.{u}`, `R : Type u`;
- "From Hyperfunctions";
- the "Not statable" item of the `Suggested.lean` docstring. It now names
  `TauCeti/Topology/Sheaves/SupportedCohomology/` and says what is missing: `RΓ_Z` on unbounded
  complexes of sheaves.

The verdict stands, as the review says. The four names were opened at the pin:
- `supportedSubmodule` and `supportedModuleH` in `SupportedCohomology/Module.lean`;
- `supportedSubmoduleSheaf` in `SupportedCohomology/Sections.lean`;
- `rightDerivedSupportedSubmoduleSectionsIso` in `SupportedCohomology/Derived.lean`.

## REV-PKG-WrappedFukayaCategoriesDictionary/C03 (small correction) — applied

`Suggested.lean`: the proved `example` after `inertiaIndex` (`inertiaForm σ L₁ L₂ L₃ (x₁, x₂, x₃) =
σ x₁ x₂ + σ x₂ x₃ + σ x₃ x₁ := by simp [inertiaForm]`) → deleted. The README §9.4 Check on the cyclic
order, with signature `−1` against `+1`, stays.

## REV-PKG-WrappedFukayaCategoriesDictionary/N01 (note) — applied

§2.1, two edits:
- "for a finite-dimensional manifold `X` modelled on `E`" → "for a manifold `X` modelled on a real
  normed space `E`";
- "Prove, for a Hausdorff Weinstein manifold `X` of dimension `2n` without boundary" → "…without
  boundary, modelled on a finite-dimensional `E` of dimension `2n`".

The `#check` output below confirms it. `IsWeinstein` has no `FiniteDimensional` binder, and the
three theorems have one.

## REV-PKG-WrappedFukayaCategoriesDictionary/N02 (note) — applied

`additions/cat-valued-sheafification.md`: the E2.10 `*Needs:*` line moved from after the Checks to
before them, as in E2.9 and in the DGAInfinity §2.5 unit. The References lines are for the port, as
the review says: Lyubashenko for DGAInfinity, Nadler–Shende for EnhancedDerivedSheaves. So are the
downstream-consumer lines naming this roadmap. A package unit file carries only the unit, so no
file here can hold them.

## Checks

**Elaboration.** I ran `lake env lean` on
`packages/WrappedFukayaCategoriesDictionary/Suggested.lean` from the content checkout. It exits 0
with five warnings, all `declaration uses sorry`, at lines 118, 130, 147, 193 and 206. These are
the five theorems. The line numbers moved because the docstring gained four lines and the example
went.

**`#check @name`**, in a scratch copy with the declarations appended:

The run exits 0: 16 `#check`s and the five `sorry` warnings. The nine own declarations are in
namespace `TauCetiRoadmap.WrappedFukayaCategoriesDictionary`. Elaborating the four Tau Ceti
supported-cohomology names needed their object files, which I built with `lake build <module>`.

| name | binders and statement as printed (abridged) | README | agrees? |
|---|---|---|---|
| `liouvilleSkeleton` | `E` normed, no `FiniteDimensional`; `((x : M) → TangentSpace I x) → Set M` | §1.1 | yes |
| `IsWeinstein` | `E` normed, `IsManifold I ∞ M`, `[RiemannianBundle …]`, no `FiniteDimensional`; `SmoothTwoForm → SmoothForm 1 → field → (M → ℝ) → Prop` | §2.1 "a manifold `X` modelled on a real normed space `E`" | yes (N01) |
| `IsWeinstein.skeleton_eq` | `[FiniteDimensional ℝ E]`, `[T2Space M]`, `[I.Boundaryless]`, any `RiemannianBundle`; skeleton = `⋃` stable sets of zeros | §2.1 Prove: Hausdorff, no boundary, finite-dimensional `E`; first statement for every metric | yes |
| `IsWeinstein.exists_isotropic_immersion` | as above plus `[IsContinuousRiemannianBundle E …]`, `σ.IsNondegenerate`, `finrank ℝ E = 2 * n`; index `≤ n`, injective immersion of `ℝ^k` onto the stable set, isotropic | §2.1 second statement, continuous metric, dimension `2n` | yes |
| `IsWeinstein.isClosed_subcritical` | as above; properly embedded index-`n` unstable sets ⇒ union of stable sets of index `< n` closed | §2.1 third statement | yes |
| `inertiaForm` | `SymplecticForm V → (L₁ L₂ L₃) → QuadraticForm ℝ (L₁ × L₂ × L₃)` | §9.4 | yes |
| `inertiaIndex` | `… → ℤ` | §9.4 | yes |
| `inertiaIndex_eq_signature_lerayForm` | `[FiniteDimensional ℝ V]`, `σ.orthogonal Lᵢ = Lᵢ`, `IsCompl L₁ L₃`; `sigPos − sigNeg` of `lerayForm` | §9.4 | yes |
| `inertiaIndex_modEq` | `[FiniteDimensional ℝ V]`, `finrank = 2n`, `σ.IsLagrangian Lᵢ`; `≡ n + Σ finrank (Lᵢ ⊓ Lⱼ) [ZMOD 2]` | §9.4 | yes |
| `CategoryTheory.Sheaf.supportedSubmodule` | `{X : TopCat}`, `{R : Type u_1}` (same universe), `F`, `Closeds`, `Opens` → `Submodule R (F(W))` | §9.1, From Tau Ceti | yes |
| `CategoryTheory.Sheaf.supportedSubmoduleSheaf` | `F → Closeds → Sheaf … (ModuleCat R)` | §9.1, From Tau Ceti | yes |
| `CategoryTheory.Sheaf.supportedModuleH` | `F → Closeds → Opens → ℕ → Type u_1` (`Ext`) | §9.1, From Tau Ceti | yes |
| `CategoryTheory.Sheaf.rightDerivedSupportedSubmoduleSectionsIso` | right derived functors of supported sections `≅` supported `Ext` presheaf at `W` | §9.1, From Tau Ceti | yes |
| `TauCeti.SymplecticForm.exists_compatible` | `[FiniteDimensional ℝ V]`; `∃ J, ω.Compatible J` | §5.4 "on each fibre", From Tau Ceti | yes |
| `Matrix.unitaryGroup`, `Matrix.orthogonalGroup` | `Submonoid (Matrix n n α)` of unitary (orthogonal) matrices, with its group structure | §5.4, From Mathlib | yes |

**Depcheck** (`gate --depcheck … --movable`):

```
depcheck: 33 roadmaps, 131 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. TopologicalKTheory is the one new supplier.

**Full gate on a scratch copy** (`gate <scratch>/gatewt WrappedFukayaCategoriesDictionary`):

```
gate WrappedFukayaCategoriesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

`git=1` comes from the scratch copy not being a repository. Every other check is `0`.

**Supplier additions.** `additions.package_problems` with the package's plan and the content
checkout reported `0 problem(s)`.

**Style.** A scan of the added lines found:
- no `_{`, `^{` or backslash command outside code;
- no machine paths, PR numbers or round labels;
- no code span split across lines.

## Adversarial pass

| changed statement | instance | computed | verdict |
|---|---|---|---|
| §5.4 `B(U/O)` connected, `Ω B(U/O) ≃ U/O` | `π₀ cofib(c)` | `coker(ℤ →(id) ℤ) ⊕ ker(π₋₁ ko → π₋₁ ku) = 0 ⊕ 0`; the fibre of `BO(n) → BU(n)` is `U(n)/O(n)` | true |
| wrong variant: cofibre of realification `ku → ko` | `π₀` | `coker(ℤ →(×2) ℤ) = ℤ/2 ≠ 0`, so not a delooping of `U/O` | rejected; recorded as the fourth Check |
| §5.4 `π₁(U/O) = ℤ` via `det²` | `U(1)/O(1)`, loop `θ ↦ e^(iθ)ℝ`, `θ ∈ [0, π]` | `det² = e^(2iθ)`, degree `1` | true |
| §5.4 connecting map `π₂ BU → π₁(U/O)` | generator `θ ↦ e^(iθ)` of `π₁ U(1)` | image `e^(iθ)ℝ` for `θ ∈ [0, 2π]`: degree `2`; cokernel `ℤ/2 = π₁ BO` | true; exactness checked |
| §5.4 `π₂(U/O) = ℤ/2` | LES of `U/O → BO → BU` | `π₃ BU = 0`, `π₂ BO = ℤ/2 → π₂ BU = ℤ` zero, so `ℤ/2`; CKNS Lemma 3.9 proof gives `π₁ O` (CKNS line 368) | true |
| unstable variant | `U(1)/O(1) ≅ S¹` | `π₂ = 0 ≠ ℤ/2` | rejected; second Check |
| §5.4 S² | `c₁(TS²) = χ = 2` | image `2 · 2 = 4 ≠ 0` in `π₁(U/O)`; matches §5.3's `2c₁ = 4` | true |
| §5.4 `Sp` `2`-connected | `r = 1`: `Sp(0) → Sp(1) → S³` | `π₂ S³ = 0`, so `π₂ Sp(1) = 0`; for `r ≥ 2`, `π₂, π₃ S^(4r−1) = 0`, so iso | true; `BSp` `3`-connected, target `3`-truncated, so the null-homotopy is canonical |
| §10.2 `Pic(D(ℤ))` as a space | components | `π₀ = ℤ`, `π₁ = {±1}`, `π_k = H^(1−k)(ℤ) = 0` for `k ≥ 2` | `ℤ × B(ℤ/2)` as a space: true |
| §10.2 one delooping | `BPic` k-invariant | `H³(K(ℤ, 1); ℤ/2) = H³(S¹; ℤ/2) = 0` | splits as a space: true |
| §10.2 two deloopings | `B²Pic` k-invariant | `Sq²(ρι₂) = (ρι₂)² ≠ 0` in `H⁴(ℂP^∞; ℤ/2) = ℤ/2` | does not split; the old Check was false |
| detecting the difference | `ℂP²` with `h ∈ H²(ℂP²; ℤ)` | `h` lifts to `B²ℤ × B³(ℤ/2)` but not to `B²Pic(ℤ)`, since `h² mod 2 ≠ 0` | the two targets differ on a 4-dimensional space |
| §10.2 grading exists iff `2c₁ = 0` | `BU → K(ℤ, 2)` | determined on `π₂`, where it is `×2`, so the class `2c₁` (CKNS Example 3.3 gives the same obstruction) | true |
| §10.2 orientation data exist given a grading | obstruction `Sq² ∘ Bdet ∘ f` | `Sq²(w₁) = 0` in `H³(ℝP^∞; ℤ/2)` (degree `1 < 2`) | true; torsor `[U, B²(ℤ/2)] = H²(U; ℤ/2)` |
| §10.3 canonical datum is a `ℤ`-Maslov datum | `B(τ_(≤2)(U/O))` | `π₂ = ℤ`, `π₃ = ℤ/2`, `= τ_(≤3) B(U/O) ≃ B²Pic(ℤ)` (CKNS Theorem 4.26) | true |
| §9.1 agreement | `W = ℝ`, `Z = {0}`, `F = k_ℝ` | `H_Z⁰ = ker(k → k²) = 0`, `H_Z¹ = k²/k = k`, `H_Zⁿ = 0` for `n ≥ 2`; `RΓ(ℝ, RΓ_({0})k) = k[−1]` | true; agrees with the first Check |
| §9.1 route | injective `I` | flasque, so `I(W) → I(W ∖ Z)` is onto and the fibre is `Γ_Z(W, I)` in degree `0` | true |
| §3.5 (C01) | `F = pt` | `F₀ = pt`, `f_(±∞)` constants: both properties automatic | Checks unchanged and true |
| §6.4 rival model (answer to the review's question) | AS10 §3g | the chain-level telescope `CW*`; Lemma 3.12 and (3.40) give `HW = lim_w H*(C_w)` | sentence repaired |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | TopologicalKTheory T1.6a | yes (main) | yes: stable `BO`, `BU` as rank-colimits, fixed-rank classification over paracompact Hausdorff bases, stable pullback classification | new supplier |
| §5.4 | GeneralizedCohomology §2.4 | yes | yes: stable category, cofibre triangles | |
| §5.4, §10.2 | GeneralizedCohomology §2.8 | yes | yes: Γ-spaces, very special ⇒ Ω-spectrum, bipermutative input and functoriality | |
| §10.1, §10.2 | GeneralizedCohomology §2.11 | yes | yes: cores (Tau Ceti `SSet.core`), marked straightening, symmetric monoidal ∞-categories over `N(Fin_*)`, rectification, stable quotient | |
| §5.4 | GeneralizedCohomology §4.0 | yes | yes: `Sp(r)` connected and simply connected, first-column fibration, `BSp(r)`, complex restriction | |
| §5.4 | GeneralizedCohomology §4.5 | yes | yes: stable `BSp` with `H*(BSp; ℤ)` | |
| §5.4 | GeneralizedCohomology §5.4 | yes | yes: connective `ko`, `ku` from the skeletal `O(r)`/`U(r)` bipermutative categories, zeroth spaces `ℤ × BO`, `ℤ × BU` | complexification on the connective level is built in §5.4 here from the inclusion `O(r) ⊂ U(r)` |
| §§5.2, 5.4 | AlgebraicTopology §8.8c | yes | yes: Eilenberg–MacLane models | §8.8 no longer cited |
| §10.2 | ContactGeometry Layers 4–5 | yes | yes (unchanged) | |
| §10.3 | ContactGeometry §1.2 | yes | yes (unchanged) | |
| §9.1 | Hyperfunctions §0.1 | yes | yes, for the comparison: built on Tau Ceti's supported cohomology | description corrected (C02) |
| §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes: stable `Sh(M)`, `RΓ(W, −)` as pushforward | route of the new Prove bullet |
| §9.1 | Tau Ceti `CategoryTheory.Sheaf.supportedSubmodule`, `.supportedSubmoduleSheaf`, `.supportedModuleH`, `.rightDerivedSupportedSubmoduleSectionsIso` | yes (pin) | yes | universe `X : TopCat.{u}`, `R : Type u` |
| §5.4 | Tau Ceti `TauCeti.SymplecticForm.exists_compatible` | yes (pin) | yes: compatible `J` on a finite-dimensional symplectic vector space | |
| §5.4 | Mathlib `Matrix.unitaryGroup`, `Matrix.orthogonalGroup` | yes (pin) | yes | |

No new supplier is on an open PR only, and no supplier on the never-cite list is cited.

## Source issues

- **Error** in GPS24b at Remark 5.2, printed pp. 37–38: the source calls
  `ℤ × B(ℤ/2) → Pic ℤ` an isomorphism of infinite loop spaces and maps to `B²ℤ × B³(ℤ/2)` in (5.6).
  It should say an equivalence of spaces only, with target `B²Pic ℤ`, a nontrivial extension of
  `B²ℤ` by `B³(ℤ/2)`. The reason is that the symmetry of `ℤ[1] ⊗ ℤ[1]` is `−1` (CKNS Remark 3.6,
  Lemma A.1).

  This affects the old second Check of §10.2, now replaced. Recorded in the GPS24b `version_note`.
- **Misprint** in CKNS at Remark 3.6, printed p. 8 (CKNS lines 333–341): the source writes
  `B(ℤ/2) → τ_(≤1)(U/O) → ℤ` and `B²τ_(≤1)(U/O)`. It should have `Ω(U/O)` for `U/O`, since `U/O`
  is connected with `π₁ = ℤ`, while the sequence written has base `ℤ`. Its Lemma A.1 uses the
  correct indexing. This affects nothing, since the README cites the remark only for the
  non-splitting.

## Maintainer notes

- **Lean.** No Lean name changed; the one deletion is the proved `example`. Every backticked
  own-roadmap name is declared in `Suggested.lean` (gate `readme-ids-missing=0`).
- **Building object files.** The scratch `#check` file needed the object files of
  `TauCeti.Topology.Sheaves.SupportedCohomology.{Module,Sections,Derived}`, which were missing. I
  built them with `lake build <module>`, as the brief allows. `Suggested.lean` does not import
  them.
- **Plan gaps.** Unchanged. The new objects are stated in this roadmap, not taken from a missing
  supplier, so no gap entry is needed.
- **Answers to the review's questions.**
  - AS10 §3: it defines the chain-level telescope `CW*(L; H)` in §3g (Remark 3.13 calls it the
    homotopy direct limit). Lemma 3.12 identifies its cohomology with the direct limit of the
    `H*(C_w)` in (3.40). The §6.4 sentence now says so, and the AS10 locator follows.
  - Stable quotient: GeneralizedCohomology §2.11 does state `C/D` with its universal property, and
    it remains the owner cited in §10.1. EnhancedDerivedSheaves's attribution to BordismFormalGroups
    F6.5 is that roadmap's matter.
- **Human-reviewer items** (scope, licences of NS20/Gui23/KS90, bibliographic data): unchanged and
  still open.
- **Notation.** In §10.2, `U` is both the contact manifold and the stable unitary group in
  `U → BU`. The overloading was there before and I left it.
