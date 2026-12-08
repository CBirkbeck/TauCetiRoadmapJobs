# PORT-WeightedResolutionCharacteristicZero

Port of the accepted package `packages/WeightedResolutionCharacteristicZero/` (accepted by
REV-PKG-WeightedResolutionCharacteristicZero~2, conditional on the gaps `wbu-stack-strict-transform`,
`ssf-birational-stack-morphisms`, `ssf-dm-local-structure`, then two accepted red-team rounds) into
`TauCetiRoadmap/WeightedResolutionCharacteristicZero/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/weighted-resolution-characteristic-zero`, from `4ee38b4` (clean worktree checked first).
- **Head commit:** `4918aad` (`4918aad9e5060a5201fa4a29601a3757c34d1bc4`), "WeightedResolutionCharacteristicZero: roadmap
  (README, Suggested.lean, metadata)". Three files added, nothing outside the folder.
- **Build:** `lake build TauCetiRoadmap.WeightedResolutionCharacteristicZero.Suggested` ends with
  `Build completed successfully (18239 jobs).` Warnings: **6**, each `declaration uses 'sorry'` (lines 91, 151, 172, 191,
  205, 215, one per theorem). No other warning, no error.
- **Gate:** `gate WeightedResolutionCharacteristicZero: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0
  layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check** (`gate --depcheck … --movable`), full output:
  ```
  depcheck: 47 roadmaps, 176 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or `moved:` line. In `ORDER.txt` this roadmap is line 463, right after WeightedBlowUps (462).

## Draft pull request body

Build the weighted resolution of singularities of Abramovich, Temkin and Włodarczyk (found independently by McQuillan) over
a field of characteristic zero: to a coherent ideal on a smooth scheme or smooth Deligne–Mumford stack it attaches, at
every point, a rational invariant read off iterated maximal contact hypersurfaces and coefficient ideals, together with a
canonical weighted centre. The roadmap proves that this centre is the unique admissible centre of maximal invariant, that
the invariant is upper semicontinuous, takes finitely many values and is unchanged by smooth morphisms, that one weighted
blow-up of the maximal centre makes the maximal invariant drop, and hence principalization, embedded resolution of
Deligne–Mumford pairs and non-embedded resolution of reduced pure-dimensional Deligne–Mumford stacks, all functorial for
smooth morphisms and memoryless (no exceptional history), with abelian stabilisers and coarse spaces with abelian quotient
singularities when the ambient space is a scheme. It is the consumer for which WeightedBlowUps builds weighted blow-ups,
centres and valuative `ℚ`-ideals, and it complements ResolutionOfSingularitiesCharacteristicZero, whose derivative and
tangent ideals it reuses and whose classical Bierstone–Milman route by ordinary blow-ups it does not repeat.
`Suggested.lean` states the well-ordering of the values of the invariant and, in the local rings of a smooth `k`-scheme,
unique admissibility, the support of the centre near the point, smooth invariance, upper semicontinuity and finiteness;
the statements on stacks are specified in the README, as the pins have no algebraic stacks.

AI assistance: Claude (Opus 5.5) performed the port, the supplier and ownership checks, the mathematical self-review and
the Lean signature validation.

## Dependencies still in pull requests

- **WeightedBlowUps** (open roadmap pull request, earlier in the merge order, line 462): cited throughout as the supplier
  of Rees algebras, weighted blow-ups over schemes and stacks, valuative `ℚ`-ideals, weighted regular parameters and
  centres (§§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5), and asked for the stack strict transform
  (`gap:wbu-stack-strict-transform`, its §4.7). Every cited section was read at its head and exists with the content cited.

All other suppliers are on main: ResolutionOfSingularitiesCharacteristicZero, SchemeAndStackFoundations,
StackPointsAndResidualGerbes, VirtualFundamentalClass. SchemeAndStackFoundations has an open revision; per the rules it is
cited as on main, and `roadmaps overlaps` reports that no open pull request drops an id this README cites.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form: one `import Mathlib`, no `TauCeti.*` import (none
is used), no `set_option`, no sorried data, `theorem` throughout, docstrings on every declaration, and only the definitions
the headline statements need (`Invariant` with its order, `valueSet`, `CentrePresentation` with `.ideal` and `.invariant`,
`stalkIdeal`). Six headline theorems are stated; the one proved `example` (`decide`) pins the reversal of Mathlib's prefix
order and is kept, as the accepted review decided. No headline statable at the pins is missing: the maximal admissible
centre, the drop, principalization, embedded and non-embedded resolution and the stabiliser/coarse-space statements all
need algebraic stacks or Zariski–Riemann spaces, which neither pinned library has (checked: no `IsDeligneMumford`,
algebraic-stack or Zariski–Riemann declaration in Mathlib `1b1ccf4` or Tau Ceti `2fd255d`; Tau Ceti's
`TauCeti.AlgebraicGeometry.SchPseudofunctor` and Mathlib's `CategoryTheory.Pseudofunctor.IsStack` are stacks without atlas).

The only Lean change is in the module docstring (see "Fixes" below). **Signature check:** before the change I appended
`#check @name` for all 12 declarations plus the `LinearOrder Invariant` instance to the module, built it once with the
command above, compared each elaborated type with its README statement (0.2; 2.1; 3.2; 3.3; 3.4 *In the local ring*), and
removed the lines. Every theorem carries `k`, `[Field k]`, `[CharZero k]`, `f`, `[Smooth f]` in its own signature;
`exists_admissible_le_stalkMap_iff` carries `[Smooth g]`, `finite_setOf_maximal_admissible_inv` carries
`[CompactSpace Y]`, the two `_centre` theorems carry `hI : … ≠ ⊥`, `hI' : … ≠ ⊤`. No binder is lost; nothing changed. The
docstring edit does not touch any signature (rebuild green, same six warnings).

## Supplier replacements and duplication removals

Duplication sweep by object (maximal contact, coefficient ideal, weak transform, admissible centre, abelian quotient
singularity, weighted resolution, D-balanced / MC-invariant, Whitney umbrella, unique admissibility) over main and the
open heads with `roadmaps grep`, plus a reading of the scope and ownership of ResolutionOfSingularitiesCharacteristicZero
(main), WeightedBlowUps and LocalUniformization (open heads). The other hits are unrelated uses of the words or contract
tables of AlgebraicModuliForArithmeticGeometry that cite ResolutionOfSingularitiesCharacteristicZero. Three restatements
were found and settled, each recorded in "Scope and ownership":

- **1.2, derivative ideals.** `I ⊆ D(I)`, `D(0) = 0` and `D(𝒪) = 𝒪` are ResolutionOfSingularitiesCharacteristicZero §2.15's
  ("retains I, handles the zero and unit ideals"); deleted from 1.2's list and cited in its opening paragraph. The *order*
  item now says that on `𝔸ⁿ_k` the order-one element of `D^{d−1}(I)` at a point of order `d` is §2.15's, and keeps as this
  roadmap's the sharper statement (drop by exactly one under each `D`, at every point of a smooth `k`-scheme), from which
  the upper semicontinuity of the order and the `max-ord` facts follow.
- **1.3, existence of a maximal contact element.** The first item now cites §2.15 for the `𝔸ⁿ_k` case; the statement stays
  (it is a one-line consequence of 1.2 at every point).
- **2.1, `I_J = I_{x,w,⌈ℓ⌉}`.** For integral `ℓ` this is the degree-`ℓ` part of WeightedBlowUps §6.2's `I_{x,w} = R_{J̄}`
  (stated there for integral Noetherian `Y`); the item now says so and keeps the rational-`ℓ` statement as a kept variant.

Ownership against the 40 open pull requests listed for this job: none states the invariant, coefficient algebras,
admissibility calculus, maximal admissible centre, the drop or the resolution theorems. WeightedBlowUps places "the
invariant, admissibility in the resolution algorithm, maximal contact, coefficient ideals and the resolution theorem"
outside its scope and lists this subject among its consumers; LocalUniformization owns monomial valuations (§1.2), used
here only through WeightedBlowUps §6.2, which cites it. No declaration of `Suggested.lean` shares a fully qualified name
with a declaration of another roadmap: `roadmaps grep --lean-only` finds no `Suggested.lean` on main or at an open head
that mentions the namespace `TauCetiRoadmap.WeightedResolutionCharacteristicZero`, `CentrePresentation`,
`exists_maximal_admissible_centre` or `isWF_valueSet`.

Supplier declarations checked at the pins (file and line): Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`
(`AlgebraicGeometry/Morphisms/Smooth/Regular.lean:43`, needs a locally Noetherian base with regular stalks, as `Spec k`
is), `AlgebraicGeometry.Smooth.exists_etale_affineSpace` (`…/Smooth/EtaleCoordinates.lean:98`),
`TauCeti.formallySmooth_of_perfectField` (`RingTheory/Smooth/Field.lean:253`), `TauCeti.residueFieldSection` and
`TauCeti.eq_residueFieldSection` (`RingTheory/LocalRing/CoefficientField.lean:95, 110`),
`MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete` (`RingTheory/MvPowerSeries/Evaluation.lean:336`),
`AdicCompletion.faithfullyFlat_of_isLocalRing` (`RingTheory/AdicCompletion/Flat.lean:63`),
`TauCeti.IsRegularLocalRing.quotient_span_singleton` and `…_iff` (`RingTheory/RegularLocalRing/Basic.lean:188, 199`,
hypotheses as the contract states), `Ideal.exists_regularSystem_of_quotient` (`RingTheory/RegularLocalRing/Quotient.lean:98`),
`TauCeti.exists_coordinates` (`RingTheory/LocalRing/Coordinates.lean:222`, `[Algebra.FormallyEtale K (ResidueField Q)]`).
Mathlib: `IsRegularLocalRing` (`RingTheory/RegularLocalRing/Defs.lean:52`), `MvPowerSeries.pderiv`
(`RingTheory/MvPowerSeries/Derivative.lean:117`), `upperSemicontinuous_iff_isClosed_preimage`
(`Topology/Semicontinuity/Basic.lean:811`), `Ideal.iInf_pow_eq_bot_of_isLocalRing` (`RingTheory/Filtration.lean`),
`IsLocalRing.CotangentSpace` / `toCotangentSpace` (`RingTheory/Ideal/Cotangent.lean:295, 305`), `LinearOrder.lift'`
(`Order/Basic.lean:774`), `AlgebraicGeometry.Scheme.IdealSheafData` (`AlgebraicGeometry/IdealSheaf/Basic.lean:64`),
`Scheme.Hom.stalkMap` (`AlgebraicGeometry/Scheme.lean:235`). Cross-roadmap citations: ResolutionOfSingularitiesCharacteristicZero
§§1.1, 1.2, 1.10, 2.15, 4.1, 5.1 and its worked examples; SchemeAndStackFoundations §§1.3–1.8, 1.19–1.23 with
`IsDeligneMumford`, `SmoothLocal`, `Stacks.points`, `.atlasOpenSurjective`, `IsProperStack`, `stack_presentation`,
`relativeInertia`, `IsSeparatedStack`, `rootStack`, `Stacks.QCoh`, `IsCoarseModuliSpace`, `keel_mori` (flat base change
stated), `finite_quotient_coarse`, `tame_local_structure`; StackPointsAndResidualGerbes §§0.1–0.5, 1.3;
VirtualFundamentalClass §0.2 — all found on main under the titles cited. `roadmaps resolve` on the final README: no
cross-roadmap citation and no Lean name found nowhere (the earlier lead `Stacks.points.atlasOpenSurjective` is
SchemeAndStackFoundations §1.20's `.atlasOpenSurjective` of `Stacks.points`).

## Fixes from the review and the upstream read

- **REV-PKG~2 / C02 (applied).** 3.4, route of the second and third items: the exchange lemma needs `x₁` together with the
  other parameters of `J′` to be a regular system. Now: since `J′^{1/a₁}` is `(x₁)`-admissible, the class of `x₁` in
  `𝔪_p/𝔪_p²` is a nonzero combination of the classes of the parameters of `J′` with exponent `a₁` (monomial test); after
  reordering these the exchange lemma applies. Witness added inline: `I = (x², y²)`, `x₁ = y`, `J′` presented by `(x, y)`
  is reordered to `(y, x)`.
- **REV-PKG~2 / C01** was already applied in the package (red-team round 1); I tightened it further: the Lean module
  docstring said the stabiliser/resolution statements need "stacks … none of which is at the pins", but Mathlib has stacks
  for a Grothendieck topology (`CategoryTheory.Pseudofunctor.IsStack`); it now says "algebraic stacks" in both places and
  adds one sentence that Mathlib's stacks carry no atlas.
- **Downstream consumers, WeightedBlowUpsPartII** read "if it states coarse resolution", an indefinite clause; it now says
  that this is the Part II on destackification that WeightedBlowUps places outside its scope, and that coarse resolution
  (Abramovich–Temkin–Włodarczyk, Theorem 8.1.3) destackifies the output of 6.2, whose stabilisers 6.5 describes.
- The three duplication edits above.

Form: the package README was already in the required order (Summary overview, `## How to read the build`, Conventions,
Layers 0–6 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts,
References); no reordering was needed. The overview names five neighbours and runs to about 540 words, which I left as it
is, since it states the three headline theorems with their full hypotheses. `metadata.toml` is `topic = "math.AG"`, as the
folders on main.

## Adversarial mathematics pass

Values computed in this session (by hand, recomputing the package's Checks; elaboration only where stated).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 `Invariant` order (lift along `s ↦ s ++ [⊤]`) | `[1,2,1]` vs `[1,2]`; `[]`; `(2,2),(2,3),(2),(3,3)` | `[1,2,1,⊤]` vs `[1,2,⊤]`: `1 < ⊤` at index 3, so `(1,2,1) < (1,2)` (also `decide` in the file, elaborated); `[⊤]` beats every `[a, …]` as `a < ⊤`, so `()` is largest; chain: `2<3`, prefix, `2<3` | holds; Mathlib's raw list order gives `(2) < (2,3)` and would break the chain | none |
| 0.1 items | `λ = 2`, `(1,2) < (1,3)`; `(a,s) < (a)` with `s = (5)`; `(0) < (1/2)` | `(2,4) < (2,6)`; `(a,5,⊤)` vs `(a,⊤)`: `5 < ⊤`; `0 < 1/2` | hold | none |
| 0.2 `valueSet` = README `Γ_n` | `(5,15/2)`, `(2,1)`, `(4,4,4)`, `(1,1/2)`, `n = 0` | `(15/2)·4! = 180`; `b = (2, 1·1!) = (2,1)`; `b = (4, 4·3!, 4·3!·23!) = (4,24,24·23!)`; `(1/2)·0! ∉ ℤ`; `valueSet 0 = ∅`. Recursion: `(b−1)!·(a₂,…)` has `b′_i = b_{i+1}` (checked by induction) | definitions agree | none |
| 0.2 `isWF_valueSet` | `(1) > (1,1) > ⋯` (unbounded length); `(1,1) > (1,1/2) > ⋯` (non-integral) | both outside every `Γ̄_n`; `a ↦ b` preserves the order (common factor `∏(b_j−1)! > 0` at the first difference); order type `Σ_{a≥1}(Γ_{n−1} + 1)` | holds; least `(0)`, largest `()` | none |
| Conventions normalisation `(b_j − 1)!` | `x⁵ + x³y³ + y⁸` | `D⁴ ∋ 120x`, `x₁ = x`; restrictions to `x = 0`: `I:(y⁸)` wt 5, `D:(y⁷)` wt 4, `D²:(y⁶)` wt 3, `D³:(y³)` wt 2 (from `∂_x³(x³y³) = 6y³`), `D⁴:(y²)` wt 1; least ratio `3/2` gives `b₂ = 180`; `180/4! = 15/2 ≥ 5`, `180/5! = 3/2 < 5` | `(b−1)!` right, printed `b!` wrong | none |
| 1.1 Check | generic point of `V(x) ⊂ 𝔸²` | `r = 1`, `n = 2`, `Ô = k(y)[[x]]`, `Ω_{k(y)/k} = k(y)dy ≠ 0` so `k(y)` not formally étale over `k` | no `TauCeti.exists_coordinates` there | none |
| 1.2 derivative facts | `(x³)` over `ℚ`, `𝔽₃`; `(x²y)` at generic point of `V(x)`; `(xy + y³)`, `H = V(x)`; `(xy)` | `(x²)`, `(x)`, `(1)`; over `𝔽₃` `(x³)`; `D = (x²y, 2xy, x²)`, order 1; `D_H = (y²) ⊊ (y) = D(I)|_H`; `D(xy) = (x,y) = (y) + (x)` | hold | §2.15 facts cited, not restated |
| 1.2 order equivalences | `I = (x²)` on `𝔸¹`, `a = 1, 2, 3`; zero stalk | `V(D⁰) = V(x)`, `V(D¹) = V(x)`, `V(D²) = ∅`; `ord_0 = 2`: `≥ a` iff `a ≤ 2` ✓; `D^a(0) = 0` so `p ∈ V` and `ord = ∞` ✓ | hold | none |
| 1.3 maximal contact | cusp; `(x)` with `a = 1`; MC-invariance | `D = (y, x²)`: `y` in, `x` out; `MC((x),1) = (x)`: `y` not; `(y,x²)² = (y², x²y, x⁴) ⊄ (y² − x³)` | hold | §2.15 cited |
| 1.4 `G(I,a)`, `C(I,a)` | cusp `a = 2`; `(x⁴,y³)`, `a = 3`; `(x²)`, `a = 1`; `(x₁x₂)`; `(x³)`, `a = 3` | `C = (y², x²y, x³)`, `|_{y=0} = (x³)`; `x⁷y ∈ I·D·D²` (weight 6) and not in `(x⁸, x⁹, x¹², x¹⁰y, …)`; `D(G₂) = D(x⁴) = (x³) ≠ (x²)`; `(x₁,x₂)²`; `(x⁶)` | hold; "`≥ j`" and "`= j`" give the same `G_j` (raise an index or drop a weight-one factor) | none |
| 1.4 Veronese bound | `N = a!` vs `r·lcm` | `a = 6`: `5·60 = 300 ≤ 720`; `a = 3, 4, 5`: `r = 1, 2, 2 < a − 1`, so checked directly; cusp: `(G₂)² = G₄` (both `(y⁴, x²y³, x³y², x⁴y², x⁵y, x⁶)`) | holds | none |
| 1.5 homogeneity | cusp, `y ↦ y + x²`, `y ↦ y + x`; non-closed point | `x²·(y,x²) = (x²y, x⁴) ⊆ G₂`; `y² + 2x²y + x⁴ − x³ ∉ (y² − x³)` (`x²(2y + x²)` has `y`-degree 1); `x² ∉ G₂`; `{x = x̃(1+ỹ), y = ỹ}` with both projections open immersions on `1 + y ≠ 0`, `κ(p̃) = k(y)` | hold | none |
| 1.6 decomposition | cusp, `x₁ = y` | `C₁ = (x²)`, `C₂ = (x³)`, `Ĝ₂ = (y²) + y(x²) + (x³)`; `C̃₁² = (x⁴) ⊆ (x³)` | holds | none |
| 2.1 `I_J`, `CentrePresentation.ideal` | `(x^{1/2})`; empty family; `q ≤ 0`; unit stalk | `I_J = (x) = I_{x,1,1}` (rounding down gives `(1)`); `ideal ∅ 1 = span ∅ = ⊥`; `b = 0` gives `1`, so `⊤`; a nonempty family's `ideal 1` lies in `𝔪` | hold; integral case is WeightedBlowUps §6.2 | attribution added |
| 2.1 monomial test Checks | `(x₁³x₂³)` vs `(x₁⁶,x₂⁶)`, `(x₁⁵,x₂^{15/2})`; `y⁷` vs `(x⁵,y^{15/2})` | `1/2 + 1/2 = 1`; `3/5 + 2/5 = 1`; `14/15 < 1` | hold | none |
| 2.2 calculus | `(x²,y³)` and `D`; `(x₁)`, `m = 2`; `(x³)` vs `(x²)`; exchange `(y+x²)²` | `J^{1/2} = (x, y^{3/2})` ok, `J^{2/3}`: `3/4 < 1`; `C = (x₁,x₂)²`, `x₂²`: `0 < 1`; `2/3 < 1`; weights `(3,2)`: `6, 7, 8 ≥ 6`; coefficient criterion `(a₁−i)/a₁ ≥ (m−i)/m` iff `m ≤ a₁` | hold | none |
| 3.4 route, exchange step (REV C02) | `I = (x², y²)`, `x₁ = y`, `J′ = (x², y²)` by `(x, y)` | `(y, y)` not a regular system; `y = 0·x + 1·y` mod `𝔪²`, coefficient on the exponent-2 parameter `y` nonzero; reordered `(y, x)` is | step correct after reordering | applied |
| 2.3 weak transform | cusp `ℓ = 6, 7`; `(x^a)`, `ℓ < a` | `u⁶(y′² − 1)`, `u⁶(1 − x′³)`; `y²` weight `6 < 7`, `u ∤ y′² − 1`; `(x^{a−ℓ})` | hold | none |
| 2.4 derivatives, coefficient ideals, hypersurface | cusp `x`-chart; `H = V(y)`, `c′ = 2` | `D(I)𝒪 = (u³y′, u⁴) ⊆ u³·(1)`, `(2−1)·3·1 = 3`; `C𝒪 = (u⁶y′², u⁷y′, u⁶)`, `C′ = (1)`; `x = v²`, `(x³) ↦ v⁶`, exponent `6/2 = 3`; `(x⁶)` not `(x³)`-admissible | hold | none |
| 3.1 invariant | cusp; `(x²,y²)`; Whitney umbrella; `x² − y₁y₂y₃`; `x⁵+x³y³+y⁷` | `(2,3)`; `(2,2)`; `I[2] = (y²z, y⁴)`, `I[3] = (z⁶)`, `(2,3,3)`, off-origin `(2,2)`; `b = (2,3,6,720)`, `a₄ = 720/(1!·2!·5!) = 3`; `168/4! = 7` | hold | none |
| 3.2 independence | cusp with `y + x²` and with `y + x` | `(x⁴, x⁴, x³) = (x³)`, `b₂ = 3`; `(x², x³) = (x²)`, wrong `(2,2)` | holds, hypothesis needed | none |
| 3.3 semicontinuity | cusp `α = (−1/2), (2,3), (1), (2,−1)`; umbrella `(2,2)`, `(2,3,3)` | `𝔸²`; `{0}`; the curve; `{0}` (`(1) < (2,−1) < (2,3)`); `z`-axis; origin | hold | none |
| `isClosed_setOf_exists_admissible_le` | `α = ()`, `α ≤ (0)`, `α = (1/2)` | zero-stalk locus = union of components (open and closed on a locally Noetherian scheme); `V(I)` (unit stalks admit no presentation, zero stalks the empty one); `V(I)` | closed in each case | none |
| `exists_maximal_admissible_centre` | `(x²)` in `k[x]_{(x)}`; `(x²)` at origin of `𝔸²`; `(x₁³x₂³)`; field | `(2)`; `(x², t^N)` has `(2,N) < (2)`; `(6,6) > (5,15/2)`; no nonzero proper ideal | holds; empty family excluded by `I ≠ ⊥` | none |
| `exists_maximal_admissible_centre_nhds` | unit stalk `q` in `U`; zero stalk near `p` | `I_q = ⊤`: no admissible `c′` (left side false) and `V(x) ⊆ V(I)` near `p` since `I_p ≤ c.ideal 1 ⊆ (x)` (right side false); `I_p ≠ 0` on the integral component through `p` forces `I_q ≠ 0` near `p` | holds | none |
| `exists_admissible_le_stalkMap_iff` | `I = ⊤`; `I = ⊥`; `(x²)` along `𝔸² → 𝔸¹` | both sides false; both true (empty family, `()`); `(2)` on both sides | holds | none |
| `finite_setOf_maximal_admissible_inv` | cusp on `𝔸²`; `I` zero on one component of `𝔸¹ ⊔ 𝔸¹` | `{(2,3), (1)}`; `{()} ∪ …` | finite; `()` counted, as README says | none |
| 3.5 powers, coefficient ideals, monotonicity, smooth points | `((x²,y²)²)`; `(x³)`, `m = 2, 3`; `(x)`, `m = 2`; `V(x) ∪ {(1,0)}` | `D³ ∋ 24x`, all ratios 1, `b₂ = 24`, `24/3! = 4`: `(4,4)`; `(x³)`, `(x⁶)`; `C = 𝒪`, `(0)`; `c = 2`, `(1,1) < (1)` | hold; bounds needed | none |
| 4.1, 4.2 | cusp, open immersion of `𝔸² ∖ 0`; `[𝔸¹/μ₂]`, `(x²)` | preimage `0`, `J(I𝒪) = (y² − x³)` of `(1)`; `(x²)` is `μ₂`-stable | dichotomy needed | none |
| 5.1 drop | cusp; `k ≥ 8` curves, `m = 2k − 15`; `k = 7`; `x² − y₁y₂y₃`; total transform | `(1) < (2,3)`; `y = v², x = v³x′`: `v¹⁵(x′⁵ + x′³ + v^m)`, ratios `m/3 ≤ (m−1)/2, m − 2` for `m ≥ 3`, `b₂ = 2m`, `(3, m)`; `w = (7,5)`: `v³⁵(x′⁵ + vx′³ + 1)`, `u³⁵(1 + uy′³ + y′⁷)`, smooth; `(2,2,2)`; order `6 + 1 = 7` | hold; exponent `a₁!w₁c/(cc′) = b₂w₂/c′` checked (`3·2/2 = 3`) | none |
| 5.3 Check `x²yz + yz⁴` | `z`-chart, `y`-chart | `z⁴·y₃(x₃² + z)`; `y⁴·z₂(x₂² + yz₂³)`, order 3 along `x₂ = z₂ = 0` | holds | none |
| 6.1–6.3 | cusp; `V(x²)`; node; plane ∪ cuspidal curve; cusp in `𝔸³` | `X₁` smooth, `(1)`; `X₁ = ∅`; two lines; `(1) > (1,2,3)`, `F` empty; `(1,2,3)`, `w = (6,3,2)`, `gcd(3,2) = 1` | hold | none |
| 6.5 stabilisers | weights `(1,2)`, `(3,2)`; `[𝔸²/S₃]` | `k[u²,uv,v²]`; `μ₃` with `(−1,2) ≡ (2,2)`: `1/3(1,1)`; `μ₂` by `(−1,−1)`: `A₁`; the orbit's centres avoid `0`, `S₃` survives | hold; scheme hypothesis needed | none |

## Unresolved

- The acceptance remains conditional on the three supplier gaps the README states under "Exact supplier contracts":
  `wbu-stack-strict-transform` (WeightedBlowUps §4.7), `ssf-birational-stack-morphisms` and `ssf-dm-local-structure`
  (SchemeAndStackFoundations §§1.20, 1.23). None of them is provided by a roadmap on main or at an open head (checked again
  at the WeightedBlowUps head: §4.4 defines strict transforms over a scheme only, §4.7 none).
- The overview is about 540 words, slightly above the guideline of about 500; it was not shortened, to keep the
  hypotheses of the three headline theorems.
- Suspicious text: none found in the reviews, reports, roadmaps or pull-request heads read.


Pull request: #4797 (roadmap/weighted-resolution-characteristic-zero at 4918aad)
