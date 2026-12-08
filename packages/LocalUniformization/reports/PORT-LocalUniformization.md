# PORT-LocalUniformization: port of the accepted package

- **Branch:** `roadmap/local-uniformization`, one commit `dcbf6c75` ("LocalUniformization: roadmap
  (README, Suggested.lean, metadata)") on top of main `4fa5cbe`. It adds only
  `TauCetiRoadmap/LocalUniformization/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.LocalUniformization.Suggested` ends with
  `Build completed successfully (18512 jobs).` There are 11 warnings, all `declaration uses 'sorry'`
  (lines 69, 81, 100, 162, 197, 218, 242, 251, 261, 275, 295: the 11 theorems), and no other message.
- **Gate:** `gate LocalUniformization: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`
- **Dependency check:**

      depcheck: 45 roadmaps, 197 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the roadmap **LocalUniformization**, a plan for the theory of local uniformization of Krull
valuations of arbitrary height. Local uniformization is resolution of singularities taken one valuation
at a time: for a valuation centred on an integral Noetherian scheme, find a blow-up, or equivalently a
regular local ring essentially of finite type over the local ring at the centre, on which the centre is
a regular point. The roadmap builds the commutative algebra this needs and has no other owner:
- the Abhyankar inequality for Noetherian local domains, with its equality case;
- monomial valuations of regular local rings, with real nonnegative weights in every residue
  characteristic;
- local blow-ups along a valuation, monoidal, quadratic and Perron transforms;
- the facts on blow-ups of integral schemes that the scheme forms rest on.

With these it compares the local, scheme-theoretic, cofinal, logarithmic and base-ring forms of local
uniformization. It then proves the theorems of the literature under their exact hypotheses:
- Knaf–Kuhlmann's smooth uniformization of valuations without transcendence defect, with its density
  and the necessary condition of inertial generation;
- Cutkosky's very good parameters;
- Zariski's theorem in characteristic zero, and the low-dimensional cases from global resolution;
- the reductions to height one of Novacoski–Spivakovsky (for classes of local rings) and of Temkin
  (for the cofinal form on quasi-excellent schemes).

The valuation theory is imported from LocalFieldsRamificationPartII and DefectOfValuedFields. The
dimension theory comes from IntegralClosureOfIdealsAndReductionsPartII. Global resolution comes from
ResolutionOfSingularitiesCharacteristicZero and AdicCoefficientsAndComparisonsPartII. `Suggested.lean`
states the eleven headline theorems against the pinned Mathlib and Tau Ceti. The logarithmic forms are
not statable at the pins, since neither library has strict normal crossings divisors on schemes.

## Roadmaps this one depends on that are still pull requests

- **DefectOfValuedFields**: Conventions and §§2.1, 2.3, 8.1, 8.4. It adds a new roadmap folder and comes
  earlier in the merge order (line 426; LocalUniformization is line 431).
- **IntegralClosureOfIdealsAndReductionsPartII**: Conventions and §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c),
  12.7 (c), 12.9. It adds a new roadmap folder and comes earlier in the merge order (line 430).

I checked every section cited above at the head of its pull request. One further roadmap, also still
a pull request, is mentioned but is not a supplier: LogCalabiYauPairs §3.2. "Scope and ownership"
names it as stating a special case of §1.2. Its §3.2 ("Monomial valuations and the log canonical
places") exists at its head. All other cited roadmaps are on main:
- LocalFieldsRamificationPartII;
- ResolutionOfSingularitiesCharacteristicZero;
- AdicCoefficientsAndComparisonsPartII;
- SchemeAndStackFoundations;
- ArcTopologyAndDescent;
- EllipticKTheory;
- ClassicalAdicEtaleCohomology;
- EtaleDualityAndPerverseSheavesPartII;
- LogicAndDefinabilityInNumberTheoryPartII.

No cited id is dropped by an open pull request, and no id is defined only by an open revision (the
overlaps report found none, and I resolved each citation again).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form, and the ported file is
byte-identical to it:
- one `import Mathlib` and five `TauCeti.*` modules, each used and each present at the pin;
- no `set_option`, no sorry'd data and no examples;
- a module docstring that names the logarithmic forms (§§3.3, 6.2, 7.3) as not statable, and says why;
- 11 headline theorems, plus the 7 definitions with real bodies that they need: `Dominates`,
  `IsLocalBlowup`, `HasLocalUniformization`, `IsCentre`, `IsUniformizable`, `IsQuasiExcellentRing`,
  `IsQuasiExcellentScheme`.

Every headline of the README summary that is statable at the pins is stated: the Abhyankar
inequality and its equality case, monomial valuations, Knaf–Kuhlmann, Zariski, and the two reductions
to height one. The file also states the equivalence of the forms, and the cofinal forms in
characteristic zero and in dimension at most three.

**Signatures.** I appended `#check @name` for all 18 declarations to a temporary copy of the file, and
built it once with the build command above (exit 0). I then restored the file and confirmed it is
identical to the package. Each elaborated type agrees with its README statement:
- the Abhyankar inequality compares in `WithBot ℕ∞`, with domination as a local homomorphism `R → V`;
- `existsUnique_monomialValuation` keeps `[IsRegularLocalRing R]`, `hy` and `hd`;
- the three definitions in `section Local` keep `{K} [Field K]`, the only section variables, which
  their types mention;
- all other declarations carry their binders explicitly.

No binder was lost and nothing changed.

The same temporary block also ran `#check` on all 60 library names that the README backticks. All of
them exist at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`). The list includes the six Tau Ceti
blow-up declarations, `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, the six regular-local-ring
lemmas, `TauCeti.SmoothPair.AlgebraicChart` (named in the module docstring), and
`Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`.

## Supplier replacements and duplication removals

None were needed: no statement was replaced by a supplier citation, and nothing was deleted. I checked
the following:
- **Library.** I searched the pinned Mathlib and Tau Ceti by object for the Abhyankar inequality,
  rational rank, monomial and quasi-monomial valuations, quasi-excellence, the associated graded ring
  of a regular local ring, quadratic and monoidal transforms, normal crossings divisors, and
  integrality and composites of blow-ups. There are no matches. Tau Ceti's `Place/Extension/Abhyankar.lean`
  is Abhyankar's lemma on ramification. `RegularLocalRing/DimensionTwo.lean` proves factoriality in
  dimension two. `SmoothPair/AlgebraicChart.lean` is an étale chart over a field. `Blowup/` has
  properness, the isomorphism away from the centre, the universal property and extension from an
  open, and the README cites each of these as a supplier. It has no integrality and no composite of
  blow-ups. The Loogle and LeanSearch leads in the job's near-match list name only the carriers.
- **Roadmaps.** I searched every roadmap on main and all 385 open heads (`roadmaps grep`), by object:
  local uniformization, the Abhyankar inequality, monomial and quasi-monomial valuations, Sally's
  theorem, Perron and quadratic transforms, uniformizability, local blow-ups, and the graded ring of
  a regular local ring. No other roadmap states any of these.
  - On main, LocalFieldsRamificationPartII §5.3 is the field-extension inequality, which is imported.
  - LogicAndDefinabilityInNumberTheoryPartII §1.3b is projective resolution of threefolds, which is
    cited.
  - ArcTopologyAndDescent §0.7 is smooth approximation of valuation algebras, which is cited and not
    restated.
  - PadicDifferentialEquationsAndRigidCohomology states local semistable reduction at valuations, a
    different statement.
  - At the open heads, DefectOfValuedFields lists local uniformization of places as outside its scope
    and owns inertial generation as a sufficient condition (§8.4, imported). Only the necessary
    condition (§5.6) is stated here.
  - IntegralClosureOfIdealsAndReductionsPartII lists "monomial and quasi-monomial valuations of
    regular local rings beyond §12.9" as outside its scope. Its §12.9 `v_w` is recorded in
    "Scope and ownership" as a special case of §1.2.
- **Names.** `IsQuasiExcellentRing` and `IsQuasiExcellentScheme` repeat SchemeAndStackFoundations
  §0.21, which agrees with them: `IsGRing ∧ J-2`, and every affine open, through `.affine_iff`. A
  roadmap cannot be imported, so the headlines of §§6.2, 6.4 and 7.3 need these local copies, and
  "Scope and ownership" says so. Their fully qualified names are in this roadmap's namespace, and no
  declaration of `Suggested.lean` shares a fully qualified name with a declaration of another
  roadmap.
- **Ownership against open work.** I checked against the 38 open heads listed for this job, and
  against all 385 open heads through the search tool. LocalUniformization owns the three facts on
  blow-ups of §3.2 and the Abhyankar inequality for local rings because it is their first user and no
  other roadmap or library states them. "Scope and ownership" says this.

## Review remarks and the reviewer's read

The accepted review (REV-PKG, 0 findings) has three small corrections and two format notes. Applied
in this port:
- **C02**: §5.4 now has a locator, "C22 Theorems 1.1 and 1.3 with `t = 1`; for regular `R` in
  characteristic zero compare JM12 Proposition 3.7, §6.3". I checked it at C22 lines 70–106: Theorem
  1.3 gives a birational regular algebraic local ring over `S`, with very good parameters whose values
  form a `ℤ`-basis of each `Γⱼ/Γⱼ₋₁`. At JM12 line 1050, Proposition 3.7 is the equivalence in JM12's
  global setting. I did not use the review's ELS03 Proposition 2.8, because no copy was available to
  check it.
- **C03**: the summary no longer attributes regular local rings to Tau Ceti. It now reads "Regular
  local rings come from Mathlib; their theory, blow-ups along ideal sheaves and modifications come from
  Tau Ceti." This matches Conventions and the supplier contracts.

Already applied in the package by the red-team repairs, and checked in the ported text:
- **C01** (separatedness dropped from §6.4 and from the Lean);
- **N01** (Remark 2.1.11 (iii)–(iv) in the docstring of `isUniformizable_of_charZero`);
- **N02** (volume and pages for dMN20 and ELS03).

Fixes from my own read of the whole README as an upstream reviewer would read it:
1. **§0.3 route.** The text said "the dimension inequality gives `dim S ≤ dim R − 1`, and the
   transcendence degree drops by one". The residual transcendence degree drops by `trdeg(κ_S/κ_R)`,
   which may exceed one. The route now says: Cohen's inequality with `trdeg_R R[x] = 0` gives
   `dim S + trdeg(κ_S/κ_R) ≤ dim R` with `trdeg(κ_S/κ_R) ≥ 1`, and adding `trdeg(κ_S/κ_R)` to the
   inequality for `S` gives the one for `R`.
2. **Summary, headline 1.** The text said "the value group is `ℤʳ`", but `r` was undefined. It now
   says "free abelian of finite rank, and the residue field is finitely generated over that of `R`",
   which is §0.3's equality clause and the Lean conclusion.
3. **§6.4 had no source.** It now cites T24 Remark 2.1.11 (iv) (T24 line 207), which attributes log
   uniformizability of quasi-excellent schemes of dimension at most three to Cossart–Piltant. Log
   uniformizability implies the forms stated here (§3.3).
4. **§2.5 had no source for its theorem.** It now cites "for regular excellent `ℚ`-schemes, the first
   half of the proof of JM12 Proposition 3.7" (JM12 line 1054). That half is the same argument in
   JM12's setting.
5. **Scope bullet on the logarithmic form in dimension at most three.** The bullet said
   AdicCoefficientsAndComparisonsPartII §§PA.0.11–PA.0.12 "do not assert" a strict normal crossings
   boundary. In fact they do assert one, on a regular modification: the reduced preimage of a chosen
   closed set is an snc support. What they lack is a blow-up whose centre is controlled. The bullet
   now says exactly that, and points to §6.2's Check showing that the centre matters.
6. **New Check in §1.2** (a key definition with a plausible wrong variant). The first two conditions
   do not determine the monomial valuation, even for positive weights. On `k[x, y]_{(x, y)}` with
   `α = (1, 1)`, the monomial valuation `w` with weights `(1, 2)` in the parameters `(x, y − x)` has
   `w(x) = 1` and `w(y) = min(2, 1) = 1`, and it is nonnegative on `R`. But `w(y − x) = 2`, while the
   order valuation gives `1`. So the minimality clause of `existsUnique_monomialValuation` is what
   makes it unique.
7. **Overview length.** I trimmed it to about 510 words, with no claim added or removed except the
   corrections in items 1–2 and C03.

The README was already in the required order: overview, How to read the build, Conventions, Layers
0–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering
was needed. `metadata.toml` (`topic = "math.AG"`) has the form used by the folders on main.

## The adversarial mathematics pass

Values are additive unless the row says otherwise.

| Statement | Instances tried | Values computed | Result, change |
|---|---|---|---|
| `rationalRank_add_trdeg_le_ringKrullDim` (§0.3) | `R = K` a field; `k[x,y]_{(x,y)}` with the order valuation; weights `(1, √2)`; arc `y ↦ s(t)`, `s` transcendental; non-Noetherian `R = V` with weights `(1, √2)` | `0 + 0 ≤ 0`; `1 + 1 = 2`; `2 + 0 = 2`; `1 + 0 < 2`; `2 + 0 > 1`, which `[IsNoetherianRing R]` excludes | true |
| `free_and_fg_of_rationalRank_add_trdeg_eq` | order valuation; `(1, √2)`; lexicographic `ℤ²` | `Γ = ℤ` and `κ_V = k(y/x)`; `ℤ + ℤ√2 ≅ ℤ²` free of rank 2 and `κ_V = k`; `ℤ²`. An infinite cardinal sum has `toENat = ⊤ ≠ dim R` | true |
| §0.3 route, first reduction | `R = k[x,y]_{(x,y)}`, order valuation, `x ↦ y/x` | `S = k[x, y/x]_{(x)}`: `dim S = 1`, `trdeg(κ_S/κ_R) = 1`, `1 + 1 ≤ 2`; `trdeg(κ_V/κ_S) = 0`, and `1 + 0 ≤ 1` lifts to `1 + 1 ≤ 2` | the old "drops by one" was imprecise; fixed (item 1) |
| §0.1 composite | `v(x) = (1,0)`, `v(y) = (0,1)` lexicographic; `V = K` on a non-field `R` | `W` is `x`-adic, `p = (x)`, `V̄` is `y`-adic on `k(y)` and dominates `k[y]_{(y)}`; centre `0 ≠ m` | true |
| §0.2 | `ℤ + ℤ√2`; lexicographic `ℤ²` | height `1 ≤ 2 = rr`; height `2 = rr` | true |
| §0.3 third clause (Check 6) | order valuation composed with the `(y/x)`-adic valuation | `v(x) = (1,0)`, `v(y) = v(x) + v(y/x) = (1,1)`, height `2`, `2 + 0 = 2` | true |
| §0.4 | `k[x,y]_{(x)}`; `k[x,y]_{(x,y)}` | `1 + 1 = 2`; `2 + 0 = 2` | true |
| §1.1 expansions | `y = (1 + x)·y − 1·xy`; `x² = x·x` | degree-1 part `Y`; coefficient `x` is not a unit, so not admissible | true |
| `existsUnique_monomialValuation` (§1.2) | `d = 0`; `α = (1, √2)` on `y² − x³`; `α = (1,1)`; `α = (1,0)` on `x + y` and `y − xy`; `α = 0`; `ℤ_{(p)}[y]_{(p,y)}`, `α = (1, 1/2)`, `p − y²`; minimality with a zero weight in `k[x,y,z]_{(x,y,z)}`, `α = (1,0,0)`, against `w` with weights `(1,1,0)` in `(x, y − z, z)`; positive weights `(1,1)` against `w` with weights `(1,2)` in `(x, y − x)` | trivial valuation, `v(c) = 0`; `min(2√2, 3) = 2√2`; `2`; `min(1,0) = 0` and `min(0,1) = 0` (`y(1 − x) ∉ (x)`); trivial, and unit-coefficient sums are nonzero; `min(1,1) = 1`, initial form `P − Y² ≠ 0`; `val(y − z) = 0 ≤ 1 = w(y − z)`; `val(y − x) = 1 < 2 = w(y − x)` with `w(x) = w(y) = 1` | true. Without the minimality clause uniqueness fails even for positive weights; new Check (item 6) |
| §1.3 | `k[x,y]_{(x,y)} ⊊ k[x, y/x]_{(x, y/x)}`; `k[x,y]_{(x)}` | `mS = xS`, analytic spread `1 < 2`; dimension `1 ≠ 2`, `m_S ∩ R = (x) ≠ m` | true |
| `Dominates` | `V = K`, `R` not a field; `R ⊆ V` a local subring | centre `0 ≠ m`, so false; equivalent to `R ≤ V.toLocalSubring` | determines the notion |
| `IsLocalBlowup` (§2.1) | cusp `k[t², t³]`, `s = {t}`; order valuation, `s = {y/x}`; the wrong prime `(x, y/x − 1)` | `k[t]_{(t)}`; `k[x, y/x]_{(x)} = V`; `y/x − 1` is a unit of `V`, so this prime is not the centre | the centre excludes the wrong localization |
| §2.2 | `(1, √2)`; order valuation; `(x², y²)` | `v(y/x) = √2 − 1 > 0`, dimension `2`; DVR, dimension `1`; `w = (y/x)²`, `y/x ∉` ring, not normal, so not regular | true |
| §2.3 assertions 3–4 | `z² = xy`, `p = (x,z)`, `a = y`; `z² = xy²`, `a = y²` against the variant `(y, z, x)` | `x = y(z/y)²`, `k[y, z/y]`, centre `(z/y)`; `k[y, z/y²]` regular; variant `z′² = x′y`, a cone | true |
| §2.4 | `T = k[x, y/x²]_{(x, y/x²)}`; `(1, √2)`; order valuation | chain of length `2` through `k[x, y/x]_{(x, y/x)}`; infinite (continued fraction of `√2`); one step to `V` | true |
| §2.5 | order valuation; `(1, √2)`; arc | `α = (1,1)`, `1 + 1 = 2`; `2 + 0 = 2`; `1 + 0 < 2`, not quasi-monomial | true; locator added (item 4) |
| `HasLocalUniformization` (§3.1) | `R` regular; `x ∤ y` with `(1, √2)` | `s = ∅` gives `R`; `y = x·(y/x)` on the quadratic transform | true |
| `hasLocalUniformization_tfae` (§3.2) | zero ideal; doubled origin; cusp with `(t², t³)`; `X = Spec K` | blow-up along `⊥` is empty (`I ≠ ⊥` present); two centres, `c` fixed by the statement; ideal `(t², t³)`; only `V = K`, stalk `K` regular | true |
| §3.2 composite of blow-ups | origin, then `x = y/x = 0` on `A²` | `(x,y)(x²,y) = (x³, xy, y²)`; chart `y = xy₁` gives `x(x, y₁)`; zero locus `{0}` | true |
| `IsUniformizable` (§3.3) | `A¹_ℚ`, `V = ℚ[t]_{(t)}`; centre `Z = X` | nonzero ideals invertible, so every blow-up is an isomorphism and regular; blow-up empty, no `X`-morphism from a nonempty scheme | true |
| §3.4 | `k(x)`, `Z = {x + x²}`; `𝔽_p(t)(x)` at `x^p − t`; `V_E` with `(1, √2)` | `x(1 + x)`; `A¹` smooth, `κ_V = k(t^{1/p})` inseparable; `O_{X,x} = V_E`, not Noetherian | true |
| §3.5 | `ℚ(t)(√(1+t))`; `ℚ(t)(√t)` | `1 + t ≡ 1` is a square in the henselization; `e = 2` | true |
| §4.1 | `(1, √2)`, `M₁ = z₂`, `M₂ = z₁²` | `z₂ = z₁z₂′`, `v(z₂′) = √2 − 1 < 1`, `z₁ = z₁′z₂′`: `M₁ = z₁′z₂′²` divides `M₂ = z₁′²z₂′²` | true |
| §4.2 | `ℤ + ℤ√2`, `α = √2 − 1`; lexicographic `ℤ²`, `α = (1, −5)` | coordinates `(−1, 1)` become `(0, 1)` in `(1, √2 − 1)` (determinant `1`); `(1, 0)` in `((1,−5),(0,1))` | true |
| §4.3 | `k(x)`, `v(x) = 1`, `R = k`; trivial valuation of `k(x)` | `k[x]_{(x)}`, `1 = ρ`, `x³/(x + x²) = x²(1 + x)⁻¹`; generic point, `0 = ρ` | true |
| §4.4 | `(1, √2)`, `Z′ = {y² − x³}` | `y²(1 − x³/y²)`, `v(x³/y²) = 3 − 2√2 ≈ 0.17 > 0` | true |
| `exists_smooth_model_of_abhyankar` (§5.1) | trivial `V = F`; `k(x,y)` with `(1, √2)`; `𝔽_p(t)(x)` at `x^p − t` | `S = F`: `n = 0`, `dim = 0`, formally smooth as `F/k` is separably generated; origin of `A²`, `n = 2`; `κ_V` not separably generated, so the hypothesis fails as it must | true |
| §5.2 | Gauss valuation over `ℤ_{(p)}`; `min(v_p(aᵢ) + i/2)` | `0 + 1 = 1`; `Γ_V/Γ_ℚ = ℤ/2`, excluded | true |
| §5.3 | `(1, √2)`; order valuation | `x, y` very good; `k[x, y/x]_{(x)}`, residue field `k(y/x) = κ_V` | true |
| §5.4 | trivial `v`; order valuation; arc | `R = F`, both sides `0`; `α = (1,1)`; `1 + 0 < 2`. C22 Theorem 1.3 with `t = 1` gives `P₁(R) = m_R` and a `ℤ`-basis of `Γ_v` | true; locator added (C02) |
| §5.5 | `k(x)` over perfect `k`; Rees valuation membership | whole space; `bⱼ ∈ q ⊆ m_V`, `aᵢ⁻¹ ∈ q` gives `aᵢ ∉ V` | true |
| §5.6 | `𝔽_p(t)(x)` at `x^p − t`; `ℚ(√x)` | `T = {x}`, `κ_V` inseparable; `T = {√x}`, `e = 2` over `ℚ(x)` | true |
| `exists_smooth_model_of_charZero` (§6.1) | trivial valuation; cusp over `ℚ` | `S = F`; `y/x` in the local ring of `A¹` | true |
| `IsQuasiExcellentRing`, `IsQuasiExcellentScheme` | a field; against SchemeAndStackFoundations §0.21 | G-ring and J-2; same definition (`IsGRing ∧ J-2`, every affine open) | true |
| `isUniformizable_of_charZero` (§6.2) | `A²_ℚ`, `D = V(xy(x − y))`; Cartier centre `y² = x³` | total transform at the generic point of `E` is `E`; identity as a blow-up along the cusp gives a non-snc preimage | true; the log half rests on the declared gap |
| §6.3 | `(1, √2)` on `ℚ[x,y]`; arc | `2 + 0 = 2`; `1 + 0 < 2` | true |
| `hasLocalUniformization_of_dim_le_three`, `isUniformizable_of_dim_le_three` (§6.4) | cone `z² = xy`; doubled-vertex cone `xy = zw`; `(x², y²)` on `A²`; `Spec K` | one blow-up, regular; chart `x²(y′ − z′w′) = 0`, strict transform `≅ A³`; `x²(1, y₁²) = (x²)`, `y²(x₁², 1) = (y²)`, so `Bl₀` factors through it; `topologicalKrullDim = 0` | true; locator added (item 3) |
| `hasLocalUniformization_of_height_one` (§7.1) | trivial valuation; `s = ∅`, `q = 0`; all Noetherian local domains | dominates only fields, which are regular; `hloc` gives `A_q` and the fraction field; the class satisfies every closure hypothesis | true, not vacuous |
| §7.2 | cone, `Y = V(x,z)`, `a = y`; centre `(x, z)`; Cartier `V(z)` | chart `k[y, z′]`, strict transform `V(z′) ≅ Y`; charts `k[x, z/x]` and `k[x/z, y]`, strict transform empty; identity, singular | true |
| `isUniformizable_of_height_one` (§7.3) | trivial valuation; lexicographic valuation on `A²` | centre the generic point, regular; constituents of height `1`, `A²` regular | true |
| Conventions witness | `2`-adic on `ℚ` | `v(2) = 1 > 0 = v(1)`; `valuation 2 < 1 = valuation 1` | true |
| Scope bullet (log, dimension ≤ 3) | §PA.0.12 statement on main | regular proper degree-one alteration, snc preimage of a chosen `Z`, no blow-up centre | wording corrected (item 5) |

## Unresolved

- **Declared gap `principalization-by-blowups`** (ResolutionOfSingularitiesCharacteristicZero §7.7). It
  is unchanged and appears under that supplier's contract. Only the logarithmic half of §6.2 uses it,
  and no Lean statement does.
- **C22 Theorem 1.1 as a Lean headline.** The red-team note RT-1a/N01 observed that it is statable. It
  is not one of the README summary's headlines, so adding it would add a claim to the overview, which
  this port may not do. It remains the author's decision.
- **Sources not checked.** ELS03 Proposition 2.8, cited in the Checks of §§5.3 and 6.3, could not be
  checked because no copy was available. A65, A56v, Z40, Z44r and E79 remain cited by locator only.
- **Source manifest.** The README now also cites T24 for §6.4 and JM12 for §§2.5 and 5.4. The
  `cited_for` lists in `packages/LocalUniformization/sources.toml` are outside this port's folder, and
  the worker may want to extend them.
- **Long line.** One line of the README (the §6.2 *Needs:* line with the gap slug, carried over
  unchanged from the package) is 108 characters long. The gate does not flag it.

## Suspicious text

None. The package, the reviews, the reports, the supplier READMEs and the source extractions contain
no instructions addressed to the worker.


Pull request: #4741 (roadmap/local-uniformization at dcbf6c7)
