# PKG-AlgebraicFoliations: package report

Deliverables: `packages/AlgebraicFoliations/README.md` (TauCetiRoadmap form, Layers 0–11 with the ids,
subjects and 42 targets of the accepted design), `packages/AlgebraicFoliations/Suggested.lean` (3 simple
definitions, 9 headline theorems with `sorry`), `packages/AlgebraicFoliations/metadata.toml`
(`topic = "math.AG"`, as NashBlowups and DynamicalDegreesOfRationalMaps on main). The manifest
`packages/AlgebraicFoliations/sources.toml` is unchanged: the package cites no new work and every new
locator falls under a recorded one (`sources check`: 0 problems). `design/plan.json` is unchanged: no
supplier gap was needed (its `gaps` list stays empty). No `needs-references.toml` was written.

## Headline theorems

| Headline (README) | Status at the pins | Lean name or what it lacks |
|---|---|---|
| Stable primary decomposition, Brown–Kuan Theorem 1 (§1.4) | stated | `stable_associatedPrimes_and_primaryDecomposition`, with `IsHigherDerivationStable` |
| Seidenberg's theorem, domain containing `ℚ` (§2.1) | stated | `derivation_mem_completeIntegralClosure` |
| Seidenberg's theorem for higher derivations, any characteristic (§2.3) | stated | `higherDerivation_mem_completeIntegralClosure` |
| Splitting along a parameter, Brown–Kuan Theorem 6 (§3.1) | stated | `exists_powerSeries_equiv_of_higherDerivation` |
| Zariski's lemma (§3.2) | stated | `exists_powerSeries_equiv_ker_derivation` |
| Formal Jordan decomposition (§4.4) | stated | `existsUnique_formalJordanDecomposition` |
| Poincaré–Dulac normal form (§5.2) | stated | `exists_formalCoordinates_poincareDulac`, with `coefficientJacobian` |
| Birational description of foliations (§7.3) | not statable | no carrier for a foliation: a saturated quasi-coherent submodule of `SheafOfModules.dual (Scheme.relativeDifferentials k X)` closed under the bracket; neither library has quasi-coherent submodules of a sheaf of modules with saturation |
| Integrability criterion `dω_i ∧ ω_1 ∧ ⋯ ∧ ω_q = 0` (§8.1) | not statable | the de Rham differential on exterior powers of Kähler differentials (DiophantineApproximationAndTranscendence §5.6); grep of both pins for de Rham on `Ω[·⁄·]` finds only the dagger-algebra and manifold versions |
| Codimension-`q` and twisted-form correspondences (§§8.2–8.3) | not statable | both carriers above |
| Fitting ideals of `Ω_{A/k}` are stable under derivations (§9.3) | stated | `fittingIdeal_kaehlerDifferential_stable` (imports `TauCeti.RingTheory.FittingIdeal.Basic`) |
| Saito's criterion, vector-field half (§10.2) | stated | `free_logDerivations_iff`, with `logDerivations` |
| Discrepancies of foliated pairs, crepant pullback (§§11.1–11.3) | not statable | foliations, `K_F`, transforms, pullback of `ℚ`-Cartier Weil divisors (MultiplierIdealsOfPairsAndPointSeparation §9.10a) |

The module docstring of `Suggested.lean` names the four non-statable headlines and what each lacks. No
weakened or affine substitute is stated for them. The Noetherian corollary of §2.1 (preservation of the
integral closure) is one rewrite by Mathlib `completeIntegralClosure_eq_integralClosure` and is named in
the docstring of `derivation_mem_completeIntegralClosure`, not restated.

Encoding choice: a higher derivation is the ring homomorphism `τ : A →+* A⟦X⟧` with
`constantCoeff (τ a) = a` (over `ℤ`, as in Brown–Kuan and Seidenberg). This is exactly the data of
JetSchemesAndArcSpaces §0.2's infinite-order Hasse–Schmidt derivations `A → A` over `ℤ`, and it avoids a
second definition of that roadmap's object. The README Conventions say so ("Lean form").

## Elaboration

`lake env lean packages/AlgebraicFoliations/Suggested.lean`, run from the content checkout. Its one
`TauCeti.*` import already had its object file. Outcome: **9 warnings `declaration uses 'sorry'`** (lines 68,
83, 93, 107, 119, 135, 169, 190 and 213, one per theorem), no other message.

`#check` comparison: a scratch copy with `#check @name` for all 12 declarations was elaborated once. The
types match the README statements. Every binder is in the declaration's own signature, and no section
`variable` is used. Nothing had to change after the comparison. Two errors of a first draft were fixed
before this run: `Module.End.IsSemisimple` instead of dot notation on a linear map, and `noncomputable`
on `coefficientJacobian`.

## Review notes applied (REV-DESIGN-AlgebraicFoliations~3)

- **C01** (saturation already on main in a special case): Scope and ownership now names VectorBundlesAndIsocrystals,
  "Saturation and torsion degree on the geometric curve", as the case of 6.1 with `X` that curve and `E`
  locally free. A new Check in 6.1 records the agreement (inverse image of the torsion of `E/F`). It also
  separates saturation from the reflexive hull: `O·(x, 0) ⊂ O²` on `𝔸¹` is free, hence its own double
  dual, while its saturation is `O·(1, 0)`.
- **N01** (3.1 expansion written as a Taylor series): the route now says "write `y − τ_x(y) = x·y_1` and
  repeat", with the reviewer's non-iterative witness: `τ_δ(x) = x + t`, `τ_δ(y) = y + t²` gives
  `O_1 = k⟦y + x²⟧` and `y = (y + x²) − x²`, while `τ_x(δ_2 y) = 1`.
- **N02** (open-PR suppliers): JetSchemesAndArcSpaces (§0.2), FormalLagrangeInversion (§§3.1–3.2) and
  LogCalabiYauPairs (§1.2) are still open new-roadmap pull requests by other authors: #3792, #4333 and
  #4246 in `roadmaps list`. None is on main or in the merge order. The merge-order paragraph of the pull
  request should name all three. IntegralClosureOfIdealsAndReductions (#4514, open, new) is named only
  in Scope and ownership, as the owner of a neighbouring subject; it is not consumed. The process phrase
  "or in open work" is gone.
- **N03** (last item of 10.1): it is now stated under generic smoothness of the components, always true in
  characteristic zero. A new Check gives the failing instance: on `𝔸¹` over `𝔽_p(s)` with `h = x^p − s`,
  `d/dx` is logarithmic with determinant `1 ∉ (h)`.

## Other corrections made in the package

- Proposed declaration names in italics (`*Derivation.stabilizer R I*`, `*Scheme.Modules.saturation*`,
  `*Foliation.pullback*`, …, 26 in all) are now prose. A backticked name of this roadmap now always
  belongs to `Suggested.lean`. The italic-names convention became the "Lean form" convention.
- 1.1: "citing Heerema for the group structure" named a work absent from the manifest. It is now
  "Brown–Kuan, Preliminaries, p. 402" (the group statement is brownKuan1972 line 103, printed p. 402).
- 1.1, third item: the README attributed "an ideal is `D`-stable iff it is stable under the exponential" to
  JetSchemesAndArcSpaces §0.2, Checks. Read at the head, those Checks contain the exponential but not the
  stability statement. The item now cites §0.2 for the exponential and gives the one-line argument.
- 3.1, 3.2: each now says how the ring-isomorphism form of the Lean statement gives the three bullets (an
  isomorphism `O_1⟦X⟧ → O` with `X ↦ x` maps `XⁿO_1⟦X⟧` onto `xⁿO`, and `⋂ xⁿO = 0`).
- 4.2: defines `coefficientJacobian D` and records its orientation against the linear part (transpose) in a
  Check. 4.4: "exactly one pair", both preserving every `mʲ`. 5.1: locator "§1.2, Proposition 1"
  (Martinet), as the manifest already records.
- 5.2: the Poincaré–Dulac item is restated as the Lean statement (coordinates `φ`, scalars `μ`, resonant `N`
  with nilpotent linear part), with the argument that this pair is `(D_S, D_N)`.
- 9.3: the target is now stated for a finitely generated `k`-algebra, then sheafified. A new Check covers
  characteristics 2 and 3.
- 10.1: defines `logDerivations h`, with a Check against the variant "`∂(h) = 0`". 10.2: Saito's
  criterion is stated for the local ring, as in Lean, with a route (Cramer's rule, order one along each
  component). The forms half is a separate item with its locator (1.8) i.
- Overview rewritten in the new shape: no Lean names, no locators, four headlines with hypotheses, four
  neighbouring roadmaps plus the two library areas, and a one-paragraph layer guide.
- Supplier contracts: the Mathlib carriers of `Suggested.lean` were added, and `TauCeti.fittingIdeal` with
  what is assumed of it.

## What the README could not support

Nothing of the design was dropped. Saito's criterion for logarithmic forms (the (1.8) i half) is
statable only with the de Rham differential, so `Suggested.lean` states the vector-field half; the README
keeps both. No notion was moved down from a later roadmap.

## Duplication sweep and ownership

Searched by object in the pinned Mathlib and Tau Ceti; on main; at all 373 open heads with
`roadmaps grep` (which covers the 45 listed in the scratch list); and in the board package index. The
searches covered:

- higher or Hasse–Schmidt derivations;
- `completeIntegralClosure` together with derivations;
- logarithmic derivations, Saito, free divisors;
- Poincaré–Dulac and resonance;
- Jordan–Chevalley parts of derivations;
- saturation of subsheaves;
- foliations on schemes, `K_F`, foliated pairs;
- stability of the conductor under derivations.

The pins have no higher derivation structure, no logarithmic derivations, no Jordan parts of associative
derivations (only `LieDerivation.exists_isNilpotent_isSemisimple`, cited), no saturation and no
algebraic foliation. The Tau Ceti hits for "resonan" are unrelated (`NormTwoShell`, contours). On main:
VectorBundlesAndIsocrystals (curve-case saturation, C01) and PadicDifferentialEquationsAndRigidCohomology
(saturation of `∇`-submodules, another object). "Seidenberg" and "Zariski's lemma" occur only as
Tarski–Seidenberg, Seidenberg 1950 and the Nullstellensatz / regular-surface lemmas. Open heads:
JetSchemesAndArcSpaces owns Hasse–Schmidt derivations (cited). The foliations of LongitudinalIndexTheory,
GeometricTopology and ConformalMapping are on manifolds. EnriquesSurfacesAndIntegralNonexistence (board
package) uses a characteristic-2 conductrix foliation, which is `p`-closed and outside this scope.
MotivesAndAlgebraicCycles (open revision) matched only "divisor". **Removals: none.** Every
`Suggested.lean` declaration lives in `TauCetiRoadmap.AlgebraicFoliations`, and no fully qualified name
coincides with a declaration of a roadmap I read.

`roadmaps resolve` on the package README: no cross-roadmap citation and no Lean name found nowhere. It
did not check library names on this host, so every backticked Lean name (134) was grepped in the pinned
sources. The hits it could not match were all mathematical notation (`D_S`, `T_X`, …) or declarations
of roadmaps found there:

- `existsUnique_subst_inverse_iff`: FormalLagrangeInversion §3.2 at its head;
- `lieDerivativeOneForm_eq_cartan` and `lieDerivativeOneForm_evaluate`: DiophantineApproximationAndTranscendence §5.6;
- `reflexive_extension_normal`: SchemeAndStackFoundations §0.6.

`KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale` is `Mathlib/RingTheory/Etale/Kaehler.lean:36`.

## Dependency check

```
depcheck: 50 roadmaps, 255 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. AlgebraicFoliations is in the merge order right after
DynamicalDegreesOfRationalMaps, its last supplier in the order. The design README gives the same counts
today, so the difference from the review's 51/256 comes from the order and index, not from these edits.

Full gate on a scratch copy of the three files laid out as `TauCetiRoadmap/AlgebraicFoliations/`:

```
gate AlgebraicFoliations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
```

`git=1` comes from the scratch directory not being a git checkout; every other check is 0.

## Adversarial pass

Each row is a statement written or changed in this package.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsHigherDerivationStable` | exp of `D = x∂_x + (x+y)∂_y` on `ℚ[x,y]`; Taylor `x ↦ x + t` on `𝔽_p[x]` | `(x², xy)`: `D(x²) = 2x²`, `D(xy) = 2xy + x²`, and the higher components `Dⁱ/i!` also stay in it; `(x², y)`: `D(y) = x + y ∉`. `(x^p)`: `δ_1(x^p) = 0`, `δ_p(x^p) = 1 ∉ (x^p)`, separating it from single-derivation stability | right object | none |
| `stable_associatedPrimes_and_primaryDecomposition` | the `(x², xy)` example; `I = A`; zero ring; `I = 0` in a domain; `τ` the trivial higher derivation | Ass = `{(x), (x, y)}`, `D(y) = x + y ∈ (x, y)`, and `(x) ∩ (x, y)²` is stable (`D(y²) = 2xy + 2y²`). `I = A`: Ass `= ∅`, `t = ∅`, `⨅ ∅ = ⊤`. `I = 0`: `t = {0}` | holds | none |
| route of 1.4 | `Q_i = (I + P_iⁿ)^{A∖P_i}` | stable by 1.2; `P_i`-primary; `⊆ q_i`; `⋂ Q_i = I`; distinct radicals, so minimal | holds | none |
| 1.1 group law | composite; inverse | coefficient of `tⁿ` in `τ̃_δ(τ_{δ'}(a))` is `Σ_{i+j=n} δ_iδ'_j(a)`; `Σ_{i=0}^n δ_iδ⁻¹_{n−i} = 0` for `n ≥ 1` | holds | locator changed (Heerema removed) |
| `derivation_mem_completeIntegralClosure` | `ℚ[t², t³]`, `D = t d/dt`; `y^p = x^p + x^{p+1}` in char `p`; `A = K` | `D(t) = t ∈ ℚ[t] = A'`. Char `p`: `(y/x)^p = 1 + x` while `D(y/x) = 1/x ∉ A'`, so the `ℚ` hypothesis is needed. `A = K`: trivial | holds | none |
| route of 2.1 | lowest coefficient | `d·E(d)·(E(α) − α)^p` has `t^p`-coefficient `d²(Dα)^p` | holds | none |
| `higherDerivation_mem_completeIntegralClosure` | cusp `k[t², t³]` with `τ: t ↦ t(1+s)`, any characteristic; Seidenberg's char-`p` curve | `τ(t^m)` has coefficients `binom(m, i)t^m ∈ A` for `m ≥ 2`, and `δ_i(t) = binom(1, i)t ∈ k[t] = A'`. In the char-`p` curve, `D` would give `D(y/x) ∈ A'`, so `D` is not a `δ_1` | holds | "of any characteristic" added to README |
| route of 2.3 | step `i`, denominators | `d' = Π d_j` clears every monomial in `α, δ_1α, …, δ_{i−1}α`; `τ(d'α^a) ∈ A⟦t⟧`; the `t^{ip}` coefficient is `d'²(δ_iα)^p` | holds | none |
| `exists_powerSeries_equiv_of_higherDerivation` | `k⟦x,y⟧`, Taylor in `y`; `τ(x) = x + t`, `τ(y) = y + t²` with parameter `x`; `O` a field | `O_1 = k⟦x⟧`, `Y ↦ y`. Second case: `O_1 = k⟦y + x²⟧` and `(x, y + x²)` are coordinates. Field: `x = 0`, so `coeff 1 (τ 0) = 0` is not a unit and the hypotheses are empty | holds | none |
| 3.1 iso ⇔ bullets | `φ(Xⁿ) = xⁿ` | `φ(f) − Σ_{i<n} a_i xⁱ ∈ xⁿO` for every `n`, and `⋂ xⁿO = 0`, so `φ` is the evaluation | holds | sentence added |
| 3.1 expansion (N01) | `τ(y) = y + t²` | `y − τ_x(y) = −x²`; `y_1 = −x`, `τ_x(y_1) = 0`; `y_2 = −1`; so `y = (y + x²) + 0·x − x²` | holds | route rewritten |
| `exists_powerSeries_equiv_ker_derivation` | `ℚ⟦x,y⟧`, `D = (1 + x)∂_y`; `𝔽_p⟦x,y⟧`, `∂_y` | `ker D = ℚ⟦x⟧` and `O = ℚ⟦x⟧⟦y⟧`. Char `p`: `y^p ∈ ker`, and `φ(Y^p) = φ(C(y^p))` would contradict injectivity | holds; `ℚ` needed | none |
| `existsUnique_formalJordanDecomposition` | `(x+y)∂_x + y∂_y`; `x∂_x + (2y + x²)∂_y` in char 0 and 2; `x∂_x + (3y + x²)∂_y`; `O = k`; `j = 0` | `D_N = y∂_x`. `[x∂_x + 2y∂_y, x²∂_y] = (2 − 2)x²∂_y = 0`; char 2: `[x∂_x, x²∂_y] = 2x²∂_y = 0`. Wrong model "linearisation": `[x∂_x + 3y∂_y, x²∂_y] = −x²∂_y ≠ 0`, excluded by the bracket condition. `O = k`: the pair `(0, 0)`. `O/m⁰ = 0` | holds | statement phrasing |
| `coefficientJacobian` | `y∂_x`; `x∂_x + (2y + x²)∂_y` | entry `(x, y) = 1`, the matrix of `D̄` having it at `(y, x)`; `diag(1, 2)`, with `x²` ignored. Same charpoly and nilpotency as `D̄` (transpose) | right object | Checks added |
| `exists_formalCoordinates_poincareDulac` | `x∂_x + (2y + x²)∂_y`; `x∂_x + (3y + x²)∂_y`; `−y∂_x + x∂_y` over `ℝ`; `n = 0`; nilpotent linear part; `λ = (1,1)` in char `p` | First: `φ = id`, `μ = (1, 2)`, `N = x²∂_y`, resonance `2·1 = 2`. Second: `φ(Y) = y + x²`, `φ⁻¹Dφ(Y) = 3Y`, `N = 0`. Over `ℝ`: charpoly `t² + 1` does not split, so the hypothesis fails. `n = 0`: trivial. Nilpotent linear part: `μ = 0`, `N = D`. Char `p`: `x^{p+1}∂_x` is resonant | holds; `μ` forced to the eigenvalues (linear part of `N` commutes with `diag μ`) | none |
| `fittingIdeal_kaehlerDifferential_stable` | cusp over `ℚ`, `𝔽_3`, `𝔽_2`; `k`, `k[x]`; `k[x]/(x²)` | Over `ℚ`: `Fitt_1 = (x², y)`, `∂(x²) = 4x²`. `𝔽_3`: `Fitt_1 = (y)` and `D(y) = 0`. `𝔽_2`: `Fitt_1 = (x²)` and `D(x) = 0`. `k[x]/(x²)`, char ≠ 2: `Fitt_0 = (x)` and `D(x) ∈ (x)`; char 2: `Fitt_0 = 0` | holds in every characteristic | Check added |
| route of 9.3 | derivative of a minor | `∂R = RC − BR`; the `RC` terms are minors of columns of `R`, and the `BR` terms are row replacements, again minors | holds | none |
| `logDerivations` | `h = xy`; `h` a unit; `h = 0` | contains `x∂_x`, `y∂_y`, not `∂_x`. Variant "`∂h = 0`" drops `x∂_x` (`x∂_x(xy) = xy`) and has rank `n − 1`. Unit or `0`: all of `Der_k(O)` | right object | Check added |
| `free_logDerivations_iff` | `xy`; cusp, char 0; `h` a unit; `n = 0`; `O = k[x,y]_{(x)}`, `h = x`; char-`p` instance `𝔽_p(s)[x]_{(x^p−s)}` | `xy`: determinant `xy = h`. Cusp: `E = 2x∂_x + 3y∂_y`, `H = 2y∂_x + 3x²∂_y`, determinant `6x³ − 6y² = −6h`. Unit: `v = b`, determinant `1`. `n = 0`: both sides true. `(x)`: basis `x∂_x, ∂_y`, determinant `x`. Char `p`: `h·d/dx` has determinant `h` but is no basis, since `d/dx` is logarithmic, so `CharZero` is used | holds | README statement in local form |
| 10.1 fifth item (N03) | `xy` over `𝔽_p`; `x^p − s` over `𝔽_p(s)` | determinant `xy ∈ (h)`; `d/dx` with determinant `1 ∉ (h)` | holds under generic smoothness | restated, Check added |
| 6.1 C01 Check | `O·(x, 0) ⊂ O²` on `𝔸¹` | torsion of `O²/F` is `k[x]/(x)`, with inverse image `O·(1, 0) = F^sat`; `F` is free, so `F^{∨∨} = F ≠ F^sat` | holds | Check added |
| overview headlines | as in 1.4, 2.1, 2.3, 4.4, 5.2, 7.3, 8.1–8.2 | same hypotheses as the layers: Noetherian; `ℚ ⊆ A` (any characteristic for higher derivations); perfect `k` and residue field `k`; eigenvalues in `k`; char 0 for codimension `q` | agrees | rewritten |

## Ownership against open pull requests

Checked: the 45 open roadmap pull requests listed in the scratch list, and every open head through
`roadmaps grep` (373, index of 2026-12-07T14:04:53Z). No open roadmap owns an object of this roadmap. The
`scratch/overlaps.md` report lists no pull request that changes this roadmap and no dropped id. Its
closest roadmaps (LogCalabiYauPairs, JetSchemesAndArcSpaces, MultiplierIdealsOfPairsAndPointSeparation;
on main NashBlowups, AdoIwasawa, PCurvature) were compared by scope. The first three and NashBlowups are
cited suppliers; PCurvature is cited for the restricted `p`-th power; AdoIwasawa shares only vocabulary.

## Suspicious text

None found in the issue, design, reviews, roadmaps or sources read.
