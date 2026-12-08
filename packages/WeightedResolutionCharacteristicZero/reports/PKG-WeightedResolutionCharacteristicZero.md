# PKG-WeightedResolutionCharacteristicZero

This job expands the accepted design (`packages/WeightedResolutionCharacteristicZero/design/README.md`,
`design/plan.json`, accepted by REV-DESIGN-WeightedResolutionCharacteristicZero~4 with two small corrections
and no finding) into the package: `packages/WeightedResolutionCharacteristicZero/README.md`, `Suggested.lean`
and `metadata.toml` (`topic = "math.AG"`, as on the main-branch roadmaps StackPointsAndResidualGerbes and
ResolutionOfSingularitiesCharacteristicZero). `sources.toml` needed no change: no new work is cited, and every
work the README cites is recorded (all certified except `wlodarczyk2023`, settled as uncertified).
`design/plan.json` is unchanged: its three gaps (`wbu-stack-strict-transform`, `ssf-birational-stack-morphisms`,
`ssf-dm-local-structure`) still stand, and each is stated under its supplier in `## Exact supplier contracts`.
No text was missing, so no `needs-references.toml` was written.

The README keeps every layer, target, Check and worked example of the design, in the design's order and with its
numbering (Layers 0–6, §§0.1–6.5); the shape (Summary, How to read the build, Conventions, layers, Downstream
consumers, Scope and ownership, Exact supplier contracts, References) is the upstream one.

## Headline theorems

| Headline (README) | Status | Lean name / what is missing |
|---|---|---|
| The values of the invariant are well-ordered: `Γ̄_n` is well-founded for the invariant order (0.2) | stated | `isWF_valueSet` (with `Invariant`, `valueSet`) |
| Unique admissibility at any point of a smooth `k`-scheme, `char k = 0`: a maximal admissible centre exists, its invariant lies in `Γ_k`, and it is the only admissible centre with that invariant (3.4, items 1–3) | stated, in the local ring | `exists_maximal_admissible_centre` (with `CentrePresentation`, `CentrePresentation.ideal`, `CentrePresentation.invariant`) |
| Smooth invariance `inv_{I𝒪_{Y′}}(p′) = inv_I(g(p′))` (3.2) | stated, in the local rings | `exists_admissible_le_stalkMap_iff` |
| Upper semicontinuity of the invariant (3.3) | stated | `isClosed_setOf_exists_admissible_le` (with `stalkIdeal`) |
| Finitely many values on a quasi-compact smooth `k`-scheme (3.3) | stated | `finite_setOf_maximal_admissible_inv` |
| The maximal admissible centre `J(I)` on a smooth scheme and on a DM stack (4.1–4.2) | not statable | a centre is a valuative `ℚ`-ideal on the Zariski–Riemann space (WeightedBlowUps §§5.1, 6.5); the pins have neither that space nor algebraic stacks |
| The invariant drops; principalization by weighted blow-ups (5.1–5.3) | not statable | weighted blow-ups are DM stacks; no algebraic stacks at the pins |
| Weighted embedded resolution of DM pairs; non-embedded resolution (6.2, 6.4) | not statable | stacks, strict transforms over stacks, birational and generically representable stack morphisms |
| Abelian stabilisers of the output; abelian quotient singularities of coarse spaces (6.5) | not statable | automorphism groups of stack points, coarse moduli spaces, algebraic spaces |

Each not-statable headline is named in the module docstring with what it lacks. I confirmed the absence at the
pins: no `IsDeligneMumford`/algebraic-stack declaration and no Zariski–Riemann space in the pinned Mathlib or Tau
Ceti (searched with `/usr/bin/grep -E`).

How the local statements read the README: a centre at `p` is read through a presentation in `𝒪_{Y,p}` (elements of
`𝔪_p` with linearly independent classes in `𝔪_p/𝔪_p²`, exponents `0 < a₁ ≤ ⋯ ≤ a_k`), admissibility is the monomial
test `I ≤ CentrePresentation.ideal c 1` of 2.1, and "the same centre" is equality of the monomial ideals for every
rational `q`. The README now states this reading as a target (2.1, *local reading*, with its route through
WeightedBlowUps §§5.3, 6.2) and spells out in 3.4 (*In the local ring*) how each Lean theorem is the corresponding
README statement, including the two edge cases the Lean reading handles differently (unit stalks admit no
presentation; zero stalks admit the empty family of invariant `()`).

## Corrections and additions to the design

- Review note C01 (4.2, second Check) applied: the incompatible centre now sits on the étale `U′ = 𝔸² ∖ {0}` on its
  own, compared with the preimage of `(y², x³)` under the open immersion, which is the unit centre.
- Review note C02 (6.2, route) applied: the route now states that each `X_i` is again generically reduced and of
  constant codimension `c` (components are closures of those of `X_{i−1}` off a nowhere dense centre), before using
  `(1, …, 1)` as the least value at every point.
- Quasi-compactness. The design made every smooth `k`-scheme quasi-compact. The local results do not need it, and the
  Lean statements of 3.2–3.4 hold without it, so the convention now reads: smooth `k`-schemes need not be
  quasi-compact; statements that maximise over `Y` assume it (or finitely many values) and say so. Consequential
  edits: Summary ("takes finitely many values when `Y` is quasi-compact"), 1.2 (`max-ord(I)` is the supremum, finite
  and attained for `Y` quasi-compact), 3.3 (finiteness and constructibility for `Y` quasi-compact; semicontinuity
  for every `Y`), 4.1 (hypothesis: `inv_I` takes finitely many values, as on a quasi-compact `Y` or on a `Y` smooth
  over one with a pulled-back ideal, which is what 4.2 needs for étale `U` that are not quasi-compact). Mathlib's
  `AlgebraicGeometry.Smooth` is locally of finite presentation, which the convention now says.
- 2.1: new item *local reading* (stalks of `I_{qJ}` are monomial ideals; two centres with the same invariant agree
  near `p` exactly when these stalks agree), needed to read 3.4 in the local ring; WeightedBlowUps §5.3 added to the
  *Needs* of 2.1, to Layer 2's Dependencies and to the supplier contract.
- Names: the Conventions bullet on names now admits the declarations of `Suggested.lean`; the README names each of
  them where its object is defined (0.1, 0.2, 2.1, 3.2–3.4).

## Duplication sweep

By object, against main, the 404 open roadmap pull requests (`roadmaps grep` on maximal contact, coefficient ideal,
weighted blow-up, admissible centre, weak transform, abelian quotient singularity, invariant order,
principalization, MC-invariant, D-balanced, derivative ideal; and, in Lean files, stalk ideals and centre
presentations), the board packages and the pinned libraries:

- Roadmaps: only ResolutionOfSingularitiesCharacteristicZero (classical algorithm; its order, derivative ideals,
  tangent ideal and worked-example coefficient ideal are already cited), AlgebraicModuliForArithmeticGeometry
  (Layer 9 consumes ResolutionOfSingularitiesCharacteristicZero; owns nothing of this roadmap) and WeightedBlowUps
  (supplier; its Scope leaves the invariant, maximal contact, coefficient ideals and admissibility in the algorithm
  to this roadmap). "admissible centre" in AdicSpacesPartIII is the admissible blow-up of formal/adic geometry, a
  different object. No roadmap declares a stalk ideal, a centre presentation or the invariant order in Lean.
- Removals (Tau Ceti already has the statement; cited, not restated):
  - 1.1, fourth item ("an element of `𝔪_p` is part of a regular system of parameters exactly when its order is one"):
    no longer a target; kept as a cited fact with Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton_iff`
    (`TauCeti/RingTheory/RegularLocalRing/Basic.lean`).
  - 1.1, second item: the regularity, dimension and parameters of `𝒪_{Y,p}/(x₁, …, x_i)` are now cited to
    `TauCeti.IsRegularLocalRing.quotient_span_singleton` (same file), applied `i` times; the smoothness of
    `V(x₁, …, x_i)` near `p` stays a target.
  - 3.5, route: "a regular quotient is cut out by part of a regular system of parameters" is cited to Tau Ceti
    `Ideal.exists_regularSystem_of_quotient` (`TauCeti/RingTheory/RegularLocalRing/Quotient.lean`).
  All three are added to "Scope and ownership" and to the Tau Ceti supplier contract.
- Ownership: `Suggested.lean` declares only `TauCetiRoadmap.WeightedResolutionCharacteristicZero.*` names, none the
  name of a declaration in any roadmap I can read. `CentrePresentation` is a local carrier for the centres of
  WeightedBlowUps §6.5 at a point, which WeightedBlowUps does not declare in Lean (its `Suggested.lean` declares no
  centre); this roadmap owns it as the reading of its own monomial test (2.1).

No notion moved down from a later roadmap.

## Citations checked

- WeightedBlowUps: an accepted board package, now also an open roadmap pull request (draft). Its headings at the
  pull-request head are identical to the board package; §§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5 exist,
  and I reread §4.7 (no strict transform over a stack, so `wbu-stack-strict-transform` stands), §5.3 (the inverse
  bijection between integrally closed Rees algebras and idealistic exponents), §6.2 (regular smooth atlas `W`,
  `I_{x,w} = R_γ`) and §6.5 (centres, unit centre, centres on DM stacks, root-stack blow-ups) at the head.
- SchemeAndStackFoundations on main (§§1.3–1.8, 1.19–1.23 with `IsDeligneMumford`, `SmoothLocal`, `Stacks.points`
  and `.atlasOpenSurjective`, `inertia`, `relativeInertia`, `IsSeparatedStack`, `IsProperStack`,
  `stack_presentation`, `rootStack`, `Stacks.QCoh`, `IsCoarseModuliSpace`, `keel_mori`, `finite_quotient_coarse`,
  `tame_local_structure`); an open pull request revises it, which is not a dependency, and no open pull request drops
  an id this README cites. StackPointsAndResidualGerbes §§0.1–0.5, 1.3; VirtualFundamentalClass §0.2;
  ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1: all on main under those numbers.
- Library declarations, at the pins: every Mathlib name the README cites elaborated under `#check` (list in the
  Lean section); Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`,
  `AdicCompletion.faithfullyFlat_of_isLocalRing`, `TauCeti.IsRegularLocalRing.quotient_span_singleton` and `_iff`
  by `#check` (object files present); `AlgebraicGeometry.Smooth.exists_etale_affineSpace`,
  `TauCeti.formallySmooth_of_perfectField` (an instance), `TauCeti.residueFieldSection`,
  `TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal`, `TauCeti.exists_coordinates` and
  `Ideal.exists_regularSystem_of_quotient` read in source (object files not built; I did not build them, as
  `Suggested.lean` imports no Tau Ceti module).
- `roadmaps resolve` on the final README: no cross-roadmap citation and no Lean name found nowhere.

## Suggested.lean

Single `import Mathlib`, no Tau Ceti import, no `set_option`, no sorry'd data. Definitions, all with real bodies:
`Invariant` (`List ℚ` with the order lifted from Mathlib's lexicographic order on `List (WithTop ℚ)` along
`s ↦ s ++ [⊤]`, injectivity proved), `valueSet` (structural recursion), `CentrePresentation` (structure on native
carriers), `CentrePresentation.ideal` (an `Ideal.span`), `CentrePresentation.invariant` (`List.ofFn`),
`stalkIdeal` (a supremum of `Ideal.map` along germs). One proved `example` pins the direction of the order
(`(1, 2, 1) < (1, 2)` by `decide`), the convention whose plausible wrong model is Mathlib's list order.

**Elaboration** (`lake env lean` on the file, from the content checkout): exactly 5 warnings, all
`declaration uses 'sorry'` (lines 86, 146, 162, 176, 186: the five theorems); no other message.

**`#check` pass.** A scratch copy with `#check @name` for all eleven declarations elaborated; each elaborated type
matches its README statement. Every binder is in the declaration's own signature (the file has no `variable` used
by a `sorry`'d declaration apart from `{R}` in `namespace CentrePresentation`, which both definitions there mention);
`set_option pp.explicit true` (in the scratch file only) shows `isWF_valueSet` uses `instLinearOrderInvariant`, not
the list order. One thing changed through this pass: an order test written as `((l : List ℚ) : Invariant) < …`
elaborated at `List ℚ` (a type ascription keeps the inferred type), so the example in the file and the scratch tests
use `@LT.lt Invariant _`; the theorems are unaffected, since their operands have declared type `Invariant`. I also
renamed `CentrePresentation.inv` to `CentrePresentation.invariant` (no clash with the README's `inv_I`, no reading
as an inverse).

Scratch tests, all elaborated: at `Invariant`, `(1,2,1) < (1,2)`, `(1,1,1) < (1,1,2)`, `(1,2) < (2,2,1)`,
`(2,2,1) < ()`, `(0) < (1)`, `(1,1) < (1)`, `(5,15/2) < (6,6)`, `(1,2,3) < (1)`, `(2,2,2) < (2,3,3,3)` by `decide`;
negative control `(1,2) < (1,2,1)` in Mathlib's `List ℚ`; `(5, 15/2) ∈ valueSet 2` and `(1, 1/2) ∉ valueSet 2`
proved; a length-zero presentation has `ideal 1 = ⊥` proved.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `Invariant` order (0.1) | prefixes, `()`, `(0)`, the README chain | the nine comparisons above hold at `Invariant` by `decide`; Mathlib's order gives `(1,2) < (1,2,1)` | holds; wrong model excluded | `example` added |
| `valueSet` (0.2) | `n = 0, 1, 2, 3`; `(5,15/2)`, `(4,4,4)`, `(2,1)`, `(1,1/m)`, `(0)` | `Γ₀ = ∅`; `Γ₁ = {(b)}`; `4!·15/2 = 180`; tail `3!·(4,4) = (24,24)`, then `23!·24`; `1!·1 = 1`; `0!·(1/m) ∉ ℤ` for `m ≥ 2`; `b ≥ 1` excludes `(0)` | agrees with the explicit `b`-description | none |
| `isWF_valueSet` | `n = 0, 1, 2`; no length bound; no integrality | `{(0),()}`; `(0) < (1) < (2) < ⋯ < ()`; per `a`, `(a, t/(a−1)!)` for `t ∈ Γ₁` then `(a)`: type `ω + 1`, total `ω²`; `(1) > (1,1) > ⋯` lies in `⋃Γ_n`; `(1,1/m)` decreasing but outside `Γ₂` | holds; both hypotheses needed (README Checks) | none |
| `CentrePresentation` | cusp `(y, x; 2, 3)`; `y² − x³` as a parameter; duplicates `(x, x)` | classes of `y, x` independent; `y² − x³ ∈ 𝔪²` has class `0`, excluded; duplicates dependent, excluded | defines presentations as intended | none |
| `CentrePresentation.ideal` | cusp, `q = 1, 2`; `q ≤ 0`; empty family | `y²`, `x²y` (`1/2+2/3 ≥ 1`), `x³`; `xy` excluded (`5/6`); `= I_{x,(3,2),6}`; `q ≤ 0`: `1` is a generator, `⊤`; empty: `⊥` for `q > 0`, `⊤` for `q ≤ 0` | matches 2.1 and WeightedBlowUps §5.1 Checks | README says unit ideal for `q ≤ 0` |
| `stalkIdeal` | `Y = Spec A`, ideal `𝔞`, prime `p` | every affine `U ∋ p` gives `𝔞A_p` | the stalk | none |
| `exists_maximal_admissible_centre` | cusp at `0`; `(x²y)` at the generic point of `V(x)`; `𝔪²`; `I = ⊥`; `I = ⊤`; `p` a generic point | `(y,x;2,3)`, `[2,3] ∈ Γ₂` (`1!·3 = 3`), `(y,x;2,2)` admissible with `(2,2) < (2,3)`, `((y+x²),x;2,3)` same ideals; `y` a unit, `(x;2)`, `(2) ∈ Γ₁`; `(x,y;2,2)`, `(x+y,y;2,2)` same ideal `𝔪²`; `⊥`: max `()` but `[] ∉ valueSet 0`, so `I ≠ ⊥` is needed; `⊤`: no presentation, `I ≠ ⊤` needed; field stalk: no proper nonzero ideal | holds; both hypotheses used | none |
| `exists_admissible_le_stalkMap_iff` | projection `𝔸³ → 𝔸²`, cusp, at the origin and at the generic point of the fibre; `I = ⊥, ⊤`; closed immersion `V(y) → 𝔸²` | `(2,3)` on both sides for `α = (2,3)`, false for `α = (3)`; both sides true / false; restriction `(x³)` has `(3) > (2,3)`, so `α = (3)` separates | holds for smooth `g`; smoothness needed | none |
| `isClosed_setOf_exists_admissible_le` | cusp with `α = (2,3), (1), (1,1), (0), ()`; `I = 0`, `I = 𝒪` | `{0}`; curve (`(2,3) > (1)`); curve; `V(I)` = curve; `∅`; `Y`; `∅` | closed in each case; equals `{inv ≥ α}` for `α > (0)` and `V(I)` for `α ≤ (0)` | README 3.4 explains both cases |
| `finite_setOf_maximal_admissible_inv` | cusp; `I = 0`; `⊔_{n≥1} 𝔸¹` with `(xⁿ)` | `{(2,3), (1)}`; `{()}`; `{(n) : n ≥ 1}` infinite, excluded by `[CompactSpace Y]` | holds; compactness needed | Conventions: quasi-compact only where maximised |
| 1.1 cited fact | `y`, `y² − x³`, `0` at the origin of `𝔸²` | order `1`, quotient regular; order `2`, class `0`, cusp not regular; `0 ∈ 𝔪²` with regular quotient | "nonzero" needed, as in Tau Ceti's iff | wording |
| 1.2 `max-ord` as supremum | `⊔ 𝔸¹` with `(xⁿ)`; cusp | supremum `∞`, `D^a(I) ≠ 𝒪` for all `a`; `max-ord = 2`, `D²(I) = 𝒪` | holds | supremum, attained for quasi-compact `Y` |
| 2.1 local reading | cusp, `q = 1`; `J`, `J′ = ((y+x²)², x³)` | `qJ = (x^{qa})`: `Σ b_i/(q a_i) ≥ 1 ⟺ Σ b_i/a_i ≥ q`; same ideals for all `q` (2.2, Checks), same centre | holds | new item |
| 4.1 hypothesis | `U′ = 𝔸² ∖ {0}` étale over `𝔸²` | values on `U′` ⊆ values on `𝔸²` (3.2), finite | max exists without quasi-compactness of `U′` | hypothesis reworded |
| 4.2 Check (C01) | cusp, `U′ = 𝔸² ∖ {0}` | `max inv = (1)`, `J(I𝒪_{U′}) = (y² − x³)`; preimage of `(y², x³)` (support `{0}`) is the unit centre | incompatible, as the Check says | applied |
| 6.2 route (C02) | `V(x) ∪ {(1,0)} ⊂ 𝔸²` (no constant codimension); cusp `X₁` | `(1,1) < (1)` at the isolated point; strict transform components `V(y′²−1)`, `V(1−x′³)` of codimension `1` | constant codimension passes to `X_i`, needed for the least value | applied |

## Dependency check

    depcheck: 46 roadmaps, 166 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line; the merge order lists this roadmap right after WeightedBlowUps.

Full gate on a scratch copy of the three package files, laid out as `TauCetiRoadmap/WeightedResolutionCharacteristicZero/` in a plain directory:

    gate WeightedResolutionCharacteristicZero: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is the scratch copy not being a git repository; every other check is `0`, `readme-ids-missing` included.

## Not verifiable

- Kollár's book (Theorems 3.67, 3.92, Proposition 3.99): not held; the correspondence with the Seattle lecture rests
  on the manifest's note. Włodarczyk 2023 is uncertified (cited by locator only). Bergh 2017, Bergh–Rydh,
  Abramovich–Quek and the 2025 preprints are named in the scope only; I did not reopen them.
- The proofs of the five Lean theorems are the README's; I did not attempt them.

No suspicious instruction was found in the texts read (reviews, roadmaps, pull-request heads).
