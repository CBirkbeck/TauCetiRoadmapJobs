# Review of ShimuraCompactifications (pull request #4246 at 08eb500)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `52ce718`. The change adds one unit, §0.22, at the end of Layer 0 and no list line. Its statement, route and Checks were recomputed, its locator was read in Lan, and its clauses were set against the pinned Tau Ceti. The mathematics of §0.22 is correct, but one finding blocks acceptance: the pinned Tau Ceti already proves every clause of it, in wider generality than a field, so the section restates the library instead of citing it. There are two small corrections, neither blocking (another open pull request adds a different §0.22; one on untouched text), and nothing is left for the human reviewers.

## R01 (P2) — §0.22 restates, over a field only, what the pinned Tau Ceti already proves over more general coefficient rings

An implementer who takes §0.22 as a target finds nothing left to prove, and the two roadmaps of this pull request that cite it (AnalyticToricGeometryPartII §0.1 and LogCalabiYauPairs) are pointed at a planned statement when a library declaration exists. At the pin of `lake-manifest.json` (Tau Ceti `f98bd9c`):

| clause of §0.22 (line 642 onwards) | Tau Ceti declaration | its hypotheses |
|---|---|---|
| `X_{Σ,k}` is normal | `TauCeti.Toric.Fan.isNormalScheme_finiteFanScheme` | any integrally closed domain `R`; fan may be empty |
| geometrically integral | `TauCeti.Toric.Fan.geometricallyIntegral_finiteFanSchemeToSpec` (and `isIntegral_finiteFanScheme`) | any commutative ring `R`, nonempty fan |
| `D_ρ` prime, generic point of codimension one | `TauCeti.Toric.Fan.rayGenericPoint`, with `TauCeti.Toric.isPrime_rayChartIdeal`, `height_rayChartIdeal` | Noetherian domain `R` |
| the ideal of `D_ρ` on a chart containing `ρ`; empty on a chart omitting `ρ` | `coe_rayGenericPoint_eq_affineChartι`, `rayGenericPoint_mem_range_affineChartι_iff` | Noetherian domain `R` |
| rays ↦ generic points is injective | `TauCeti.Toric.Fan.rayGenericPoint_injective` | Noetherian domain `R` |
| compatibility with field extension | `AddSubmonoid.faceIdeal_map` (the ray ideal is a face ideal) with `TauCeti.Toric.Fan.isPullback_finiteFanSchemeMap`; in the roadmap, 0.7 and 0.16 | any coefficient map |

The files are `TauCeti/Geometry/Toric/Algebraic/BaseChange/FieldFibres.lean`, `InvariantDivisor.lean` and `RayIdeal.lean`, and `TauCeti/Algebra/MonoidAlgebra/Face.lean`. A test file importing the first two elaborates the conjunction "normal ∧ geometrically integral ∧ ray-point map injective" for a field `k` and a fan with `[Nonempty Φ.cones]` by `⟨inferInstance, inferInstance, Φ.rayGenericPoint_injective k⟩`, with no error. The same file already contains `invariantWeilDivisor`, the map AnalyticToricGeometryPartII §0.1 builds on these facts.

The smallest change: remove §0.22, and in those two consumers replace "ShimuraCompactifications §0.22" by the declarations above (listed under their `From Tau Ceti` contracts), citing ShimuraCompactifications §§0.7 and 0.16 for the field-extension compatibility. If the author wants the global form of that last clause as a named statement (the generic point of `D_ρ` over an extension `K` maps to that of `D_ρ` over `k`), it is the one clause without a single declaration at the pin; it would then be the whole of the new unit, stated for a map of Noetherian domains as the library's carriers allow, not for fields only.

## C01 — Another open pull request adds a different §0.22 to Layer 0, and the two heads conflict in this README

Pull request #5133 adds `### 0.22 Formal series on a monoid with finite decompositions` (and 0.23) at the same place; merging its head with this one conflicts in `TauCetiRoadmap/ShimuraCompactifications/README.md`. The second to merge renumbers its addition and its citations. Applying R01 removes this unit and with it the clash; otherwise the description should say which of the two is rebased on the other.

## C02 — Untouched text: items 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 of `README.md` are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5

For a separate pull request (#5133 already makes this repair): a reader takes these items for open work. At the pin, 8.1–8.3, 8.5, 8.7 and 8.8 are in `TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.lean` (`NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one`, `NumberField.not_isTotallyPositive_iff_exists_lt_zero`, and `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive`, `bounded_cusp_support_is_positive`, `sub_one_mul_apply_zero_eq_zero`, `apply_zero_eq_zero_of_isLeftRegular`), and 0.19 is `TauCeti.Toric.completedChartCoeffEquiv`. The repair is an *In Tau Ceti:* line on each item and dropping the 8.5 restatement from `Suggested.lean`; the items stay.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22 normality | zero cone; ray; quadrant; cone `⟨(1,0),(1,2)⟩`; rank 0 | `k[M]`; `k[x,y^{±1}]`; `k[x,y]`; `k[σ^∨∩M] = k[ρ₁^∨∩M] ∩ k[ρ₂^∨∩M]`, saturated monoid, normal though singular; `Spec k` | true | R01 (already at the pin) |
| 0.22 geometric integrality | empty fan; nonempty fan over `K/k` | empty scheme not integral, so "nonempty" is needed; `K[P_σ]` domain, torus dense | true; hypothesis needed | R01 |
| 0.22 `D_ρ` prime of codimension one | ray chart; quadrant; chart omitting `ρ` | ideal `(x)` principal, height 1; quotient `k[P_σ ∩ ρ^⊥]`, a domain of dimension `n − 1`; ray monomial of pairing 1 is a unit, ideal is the unit ideal | true | R01 |
| 0.22 injectivity | `ℙ¹` fan; quadrant | `U_ρ ∩ U_ρ′ = U_0`, the torus; neither generic point lies in it; two points | true | R01 |
| 0.22 field extension | `k ⊂ K`, quadrant | face ideal `(x)·K[x,y] = (x)`; quotient `K[y]` still a domain | true; given by 0.7 with 0.16 | R01 |
| 0.22 route: intersection of ray rings | zero cone (no rays); non-full-dimensional ray in rank 2 | empty intersection gives `k[M]`; `σ^∨ = ρ^∨` | true | none |
| 0.22 Check 1 | fan `{0}` | `Spec k[M]`, ray set empty, no divisors | true | none |
| 0.22 Check 2 | quadrant in `ℤ²` | `V(x)`, `V(y)` in `𝔸²_k`; generic points `(x) ≠ (y)` over every `K`; both contain the origin | true | none |
| `Suggested.lean` (unchanged) | elaboration | two `sorry` warnings, lines 45 and 62 | as on `main` | C02 for 8.5 |

- Citations of other roadmaps in the changed section: none. The *Needs:* line of 0.22 names only 0.4–0.5, 0.7, 0.9–0.11 and 0.16 of this roadmap, each read at this head and each stating what the route uses, so the table `| section | cites | found | states what is used? | note |` has no row.
- Source locators checked against the text: 1. [Lan] 6.1.1.7–6.1.2.8 lies on printed pp. 442–445 (Lan lines 19641–19775): faces, dual monoids, charts (6.1.2.3), face embeddings (6.1.2.4), strata (6.1.2.6–6.1.2.7), gluing and closure relations (6.1.2.8). It supports "the chart and stratum construction", which is all §0.22 cites it for, and 0.16 already gives the locator.
- Library declarations opened at the pin: 11 for R01 (four files named there), by `#check` in a test file that elaborates; 7 for C02.
- Seeded sample: none of the fifteen targets lies in or depends on the changed passage; no untouched passage cites 0.22. The README flags no locator as unverified.
- Supplier addition: the old text stands line for line; 0.22 follows 0.21 at the end of Layer 0 before `### Examples`; no list line and no contents line was added; no record line, no gap wording.
- Record: against `52ce718`, 30 insertions and no deletion; no heading, layer or `Suggested.lean` declaration removed.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 30 roadmaps, 155 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Pull request text: the description's sentence on this folder ("ShimuraCompactifications §0.22 states the field-fibre properties of toric schemes used for toric pairs") agrees with the head; the change outside the five named folders is empty.

Downstream use: AnalyticToricGeometryPartII §0.1 (invariant Weil divisors over a field), 4 clauses: `X_{Σ,k}` normal and geometrically integral → Tau Ceti `FieldFibres.lean`; `D_ρ` a codimension-one point → `rayGenericPoint`; injective ray-point map → `rayGenericPoint_injective`; field extension → 0.7, 0.16 and `AddSubmonoid.faceIdeal_map`. Every clause has a provider without §0.22 (R01).

Overlap check: read AutomorphicBundles (on `main` and at #5133), PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups, and by object AnalyticToricGeometry, AnalyticToricGeometryPartII, ToroidalEmbeddings, ToricWeakFactorization and ConeComplexesAndSubdivisions. Field fibres and ray divisors of `X_{Σ,k}`: no other roadmap states them (AnalyticToricGeometryPartII on `main` asked this roadmap for them); the owner is the pinned Tau Ceti (R01). Nothing else is shared. #5133 changes this roadmap, adds the same id 0.22 and conflicts (C01); #4856 merges cleanly.

Source independence: changed passages only. Three passages (the statement, the route and the closing sentence of 0.22) were compared with one source (Lan, 6.1.2.3–6.1.2.8, pp. 444–445); none shared, the longest common run being the object names. Largest share of the README's locators: Pink (81 mentions against Dimitrov 69). Contents were not compared, since the change adds, removes and reorders no layer.

Research link: Layer 0's toric schemes over arbitrary rings are the charts of Lan's (2013) and Pink's (1990) toroidal compactifications; the field-fibre facts of 0.22 are what Scholze (2012, §8, Proposition 8.4) uses for toric divisors, as AnalyticToricGeometryPartII §0.1 cites. This rests on the READMEs and on Lan pp. 442–445.

Previous findings: the previous review read another pull request's head (#4856 at `0eb9d1b`). Its R01–R03, C01–C03 and N01 concern §§7.35–7.36 and a Dependencies sentence, none of which this head contains. Its C04 holds here as untouched text and is C02 above.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
