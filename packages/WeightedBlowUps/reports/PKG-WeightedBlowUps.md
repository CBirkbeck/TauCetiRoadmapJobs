# PKG-WeightedBlowUps: package report

Output: `packages/WeightedBlowUps/README.md` (1634 lines, 8 layers 0–7, every target, Check and
worked example of the accepted design kept), `packages/WeightedBlowUps/Suggested.lean` (134 lines, five
`sorry` theorems, no definitions), `packages/WeightedBlowUps/metadata.toml` (`topic = "math.AG"`, as
NashBlowups, StackPointsAndResidualGerbes and ResolutionOfSingularitiesCharacteristicZero on main),
`packages/WeightedBlowUps/sources.toml` (13 keys, two `cited_for` entries extended), and the top-level
`gaps` of `packages/WeightedBlowUps/design/plan.json` (one `neededBy` list extended; nothing else in the
plan changed, checked by `jq -S 'del(.gaps)'` on both versions; the worker's `design.validate_plan`
returns no error and `design_summary` gives "8 layers, 39 targets, 85 tests, 3 gaps (3 for
suppliers)"). No `needs-references.toml`: no new source was needed.

## 1. Headline theorems

| Headline | README | At the pins | Lean name |
|---|---|---|---|
| Noetherian multigraded rings (Brenner–Schröer, Lemma 2.4): ACC on homogeneous ideals ⇔ Noetherian ⇔ `A₀` Noetherian and `A` of finite type over `A₀`, for gradings by a finitely generated abelian group | 0.1 | stated | `isNoetherianRing_tfae` |
| Same lemma, last assertion: `A_N` Noetherian for a finitely generated submonoid `N` | 0.1 | stated | `isNoetherianRing_subring_of_fg` |
| Coarse spaces, weighted projective part: `P(d w) ≅ P(w)` for `d ≥ 1` | 2.2 | stated (over `Spec R`, any `w ∈ ℕ^{n+1}`) | `exists_iso_weightedProj_smul` |
| Coarse spaces, weighted blow-up part, scheme half: `Proj(⊕ I_n tⁿ) ≅ Bl_{I_d}` for every positive multiple `d` of some `e ≥ 1` | 4.5 (affine form) | stated, affine form | `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` |
| Rees algebras and valuations, ring form (Quek, Proposition 2.9) | 5.3 | stated | `isIntegral_coeffSubalgebra_iff` |
| `Proj_X(R)` is the coarse moduli space of `𝒫roj_X(R)`; `P(w)` is that of `𝒫(w)`; `𝒫(d w) → 𝒫(w)` is a `μ_d`-gerbe; the classical weighted blow-up is the coarse space of `𝒫roj_X(I_•)` | 1.3, 2.2, 4.5 | not statable: no algebraic stacks, quotient stacks, gerbes or coarse moduli spaces in Mathlib or Tau Ceti (searched for `QuotientStack`, `AlgebraicStack`, `CoarseModuli`, `StackInGroupoids`, `IsCoarseModuliSpace`: no hit) | — |
| Global form of the 4.5 identity over a quasi-compact scheme | 4.5 | not statable: needs the graded quasi-coherent algebra of a filtration of ideal sheaves (a construction of 3.1); Tau Ceti has it only for the powers of one ideal sheaf (`IdealSheafData.reesAlgebra`) | — |
| The model over any base (`B_w` a quotient stack, smooth, Deligne–Mumford exactly where the weights are invertible, flat pullback) | 6.1 | not statable: quotient stacks and the Deligne–Mumford property | — |
| Idealistic exponents ↔ nonzero integrally closed Rees algebras on an integral Noetherian Nagata scheme (Quek, Corollary 2.11) | 5.3 | not statable: no Zariski–Riemann space with its sheaf of value groups at the pins (searched `RiemannZariski`, `ZariskiRiemann`: no hit in Mathlib or Tau Ceti) | — |

The module docstring of `Suggested.lean` names each non-statable headline with what it lacks. The
four statable statements need no definition: every carrier is Mathlib's or Tau Ceti's
(`TauCeti.coeffSubalgebra` with `TauCeti.coeffSubalgebra.grade`, `reesAlgebra.grade`,
`AlgebraicGeometry.Proj.toSpecCoeff`, `MvPolynomial.weightedHomogeneousSubmodule` with
`MvPolynomial.weightedGradedAlgebra` as a local instance through `attribute [local instance] … in`,
not a `set_option`).

Choice of the two scheme-level statements. The accepted review said that headlines 2 and 3 need
stacks. The Summary's second headline now states explicitly its two scheme-level clauses (`P(d w) ≅
P(w)`; `Proj_X(I_•)` is the blow-up along `I_d`), which are README targets of 2.2 and 4.5 in their own
right, as the design report proposed (H2, H3). They are stated as such, with README items of the same
generality, not as stand-ins: the coarse-space clauses stay in the docstring's non-statable list. The
4.5 item is the affine form (the README states it first, then the global form); 2.2 is over a ring
`R`, and the README says the scheme form follows by base change.

## 2. Review notes applied (REV-DESIGN-WeightedBlowUps~3)

- C01 (0.5): the gluing now takes `n ≥ 1` and says why such `n` and `v` exist; new Check with
  `f = x`, `g = y` in `k[x, y]`: `n = 0` gives `k[y/x] ≠ k[(y/x)^{±1}]`.
- C02 (6.1, 6.3): the identification `E = 𝒫_S(w)` (6.1) and `E = 𝒫_{V(x)}(w)` (6.3) is stated for
  `k ≥ 1`; for `k = 0` both say that `B_w` and `E` are empty.
- N01 (2.2): "over a nonempty `S`" added to `𝒫_S(d w) ≇ 𝒫_S(w)`.
- N02: Needs of 4.4 lists SchemeAndStackFoundations §4.11 (comparison only); 4.6 lists 3.3; 2.3 lists
  the gap ssf-finite-flat-quotient-coarse. 2.2's Needs now lists it too (through 1.3).

Own correction of the reviews: REV-DESIGN-WeightedBlowUps~2 and ~3 propose the Lean form of the
fourth headline as "`m·v(f_n) ≥ n·v(g)` for all nonzero `g tᵐ ∈ R`, `m ≥ 1`". That quantifier is
wrong: it bounds `v(f_n)` by `n` times the largest ratio `v(g)/m`, not the least. Instance: `R = A[It]`,
`I = (x, y) ⊆ k[x, y]`, `f = x t ∈ R`, monomial valuation `v(x) = 1`, `v(y) = 2`, `g = y`: `1 ≥ 2` fails,
so `x t` would not be integral over the algebra containing it. The stated form is existential, with
the disjunct `f_n = 0` for the empty case; it equals `v(f_n) ≥ n·γ_{R,v}` because the minimum is
attained at a homogeneous generator (README 5.3 now says so, with the argument, and carries the
instance as a Check).

## 3. What the README could not support; notions moved down

- Nothing in the README is unsupported beyond the three declared supplier gaps, unchanged in
  substance: ssf-finite-flat-quotient-coarse (SchemeAndStackFoundations §1.23),
  ssf-graded-algebras-on-stacks (§1.22), eit-m-graded-unit-degrees (EquivariantIntersectionTheory
  §0.1). Each is written under its supplier's subsection in the required form "What <Supplier> must
  provide (gap:<slug>): …". The plan's `neededBy` of ssf-graded-algebras-on-stacks gained "6.5"
  (centres on Deligne–Mumford stacks use 4.7), matching the README.
- No notion moved down from a later roadmap.
- Open roadmap pull requests this package consumes, all earlier in the merge order:
  IntegralClosureOfIdealsAndReductionsPartII (§§5.2, 6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4, 12.10),
  LocalUniformization (§§1.1, 1.2), ConeComplexesAndSubdivisions (§§1.4, 3.1–3.3, 7.1, 7.2). Each
  cited section was found at its head (headings of 6.1, 6.2, 6.3, 6.4, 6.7, 7.2, 7.3, 7.4, 11.4,
  12.10; LU 1.1, 1.2; CCS 1.4, 3.1, 3.2, 3.3, 7.1, 7.2).

## 4. Duplication sweep

Removals: none. Nothing the design owns is stated elsewhere, by object:

- `roadmaps grep` over main and the open heads: "idealistic", "valuative ℚ-ideal", "cyclotomic stack",
  "stack-theoretic Proj / 𝒫roj" have no match outside this package; "weighted blow" occurs only in
  consumer or out-of-scope lists of LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII
  and ConeComplexesAndSubdivisions; "multigraded" hits (ReducibilityIdealsAndUltrafilterPatching,
  AbelianSchemesAndArithmeticModuliPartII, AutomorphicPadicLFunctionsPartII, GroebnerGeometry) are
  Koszul Euler characteristics, divided powers and Hilbert series, not the Noetherian criterion;
  "homogeneous spectrum" in AlgebraicModuliForArithmeticGeometryPartII is the classical `Proj`;
  "extended Rees" is GroebnerGeometry §4.2 (cited) and IntegralClosureOfIdealsAndReductionsPartII §6.3
  (integral closure of `R[It, t⁻¹]`; the filtrations of ideal sheaves of 3.3 stay here).
- Pins: Mathlib has `GradedRing.GradeZero.isNoetherianRing` (`A₀` Noetherian for gradings by a
  canonically ordered monoid, `Mathlib/RingTheory/GradedAlgebra/Noetherian.lean`), now cited in 0.1;
  the group-graded criterion is not at the pins. Tau Ceti's `RingTheory/GradedAlgebra/FiniteType.lean`
  proves Hilbert's finite-generation argument for ℕ-graded subalgebras, not the criterion. No `Proj`
  Veronese isomorphism and no valuative criterion for graded subalgebras of `A[t]` at the pins.
- Ownership found on main and now cited: StableReduction §2.5 states, for every graded
  quasi-coherent algebra, base change and Veronese invariance of the relative Proj, and its scope
  says these "belong to §2.5"; SchemeAndStackFoundations §0.3 states the same as `relativeProj_veronese`
  and its base-change comparison. Both are on main, so this is a double owner between two roadmaps
  on main, not of this package's making; the README cites StableReduction §2.5 as owner and names
  SchemeAndStackFoundations §0.3's declaration (Scope; new `### From TauCetiRoadmap.StableReduction`).
- QuasicoherentSheavesOnPrestacks (open, earlier in the order) treats ∞-categorical `QCoh` of
  prestacks, not graded algebras on algebraic stacks: it is no better owner for the gap
  ssf-graded-algebras-on-stacks. SchemeAndStackFoundationsPartII (flat cohomology) and the open
  revision of SchemeAndStackFoundations (quasi-affine descent, quasi-finite spaces, fppf cohomology
  with supports) do not close ssf-finite-flat-quotient-coarse. ReesValuationsAndNormalizedBlowUps
  on the board is a target folded into IntegralClosureOfIdealsAndReductionsPartII.

Ownership against open pull requests was checked through `roadmaps grep` and `roadmaps show` of
IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization, ConeComplexesAndSubdivisions,
SchemeAndStackFoundations(PartII), QuasicoherentSheavesOnPrestacks and ToricWeakFactorization.
No `Suggested.lean` name is a fully qualified name of a declaration of a roadmap I could read.

## 5. Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 `isNoetherianRing_tfae` | `M = 0`; zero ring; `k[x^{±1}]`, `deg x = 1`; `k[x, y]`, degrees `1, −1` | `M = 0`: `𝒜 0 = A`, all three read "`A` Noetherian"; zero ring: all true; `k[x^{±1}]`: homogeneous ideals `0, A`, `A₀ = k`, generators `x, x⁻¹`; `A₀ = k[xy]`, generators `x, y` | true | Lean name added |
| 0.1 `isNoetherianRing_subring_of_fg` | `N = 0`; `N = ℕ` in `k[x, y]` (degrees `1, −1`); `N = {0} ∪ {a ≥ 1}` in `ℤ²` | `A_0 = A₀`, a direct summand; `k[xy, x]`; `𝔪 = x·k[x, y]`, `𝔪/𝔪² ≅ x·k[y]` of infinite `k`-dimension | true; `N` f.g. needed | none |
| `Subring.closure (⋃_{m∈N} A_m)` = `⊕_{m∈N} A_m` | `N` any submonoid | `⊕_{m∈N} A_m` contains `1 ∈ A₀`, is closed under `A_m A_n ⊆ A_{m+n}` and negation, contains the union and lies in the closure | equal | none |
| 0.5 gluing | `k[x, y]`, `f = x`, `g = y`, `n = 0, 1` | `n = 0`, `v = 1`: `k[y/x] ≠ k[(y/x)^{±1}]`; `n = 1`, `v = x`: `k[y/x]` localized at `y/x`; existence: `M/D′` finite gives `n ≥ 1` with `n d ∈ D′` | needs `n ≥ 1` | C01; Check |
| 2.2 `exists_iso_weightedProj_smul` | `d = 0, 1`; `w = (0, 1)`, `(0, 0)`; `n = 0`; `R = 0`; `(1, 2)` vs `(2, 4)` | `d = 0`: all of `R[x]` in degree `0`, `Proj = ∅`, while `P_R(w)` for `w > 0`, `R ≠ 0` has the chart `D₊(x₀)` whose degree-zero ring maps onto `R`; `(0, 1)`: both `Spec R[x₀]`; `(0, 0)`: both `∅`; `n = 0`: both `Spec R` (if `w₀ > 0`) or both `∅`; `R = 0`: both `∅`; degree `m` for `(2, 4)` = degree `m/2` for `(1, 2)` | true for `d ≥ 1`, any `w` | README: "any `w`", positivity unused; `d = 0` Check |
| 2.2 gerbe non-isomorphism | `S = ∅` | both stacks empty | needs `S ≠ ∅` | N01 |
| 4.5 `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` | zero family; unit family; `(x^{⌈n/2⌉})`; weights `(1, 2)`, `d = 1, 2`; `(x, y)ⁿ`, `d = 0`; non-decreasing `I_n = A` (`n` even), `(x)` (`n` odd); `A = k[ε]/(ε²)`, `I₁ = (ε)`, `I_n = 0` (`n ≥ 2`) | `∅ ≅ ∅`; `Spec A ≅ Spec A`; `e = 2`, both `𝔸¹`; `d = 1`: `Bl₀𝔸²` smooth vs `Bl_{(x², y)}𝔸²` with an `A₁` point, `d = 2`: `I_{2r} = (x², y)^r` (odd `a`: `b ≥ r − i`); `d = 0`: `𝔸²` vs `Bl₀𝔸²`; alternating: `e = 2`, Veronese `A[t²]`, both `Spec A`; `k[ε]`: `e = 1`, positive part nilpotent, both `∅` | true for positive multiples; decreasing condition unused | README says the decreasing condition is not used; Lean drops it |
| Tau Ceti `exists_grade_mul_eq_pow` at `e′ = 0` | `e′ = 0` | `𝒜 0 ^ m = 𝒜 0` holds, but the Proj identity is false at `d = 0` | Lean quantifies `0 < d` | none (kept) |
| 5.3 `isIntegral_coeffSubalgebra_iff` | `R = A`; `R = A[t]`; `R = A[It]`, `I = (x, y)`, `f = x t`, `f = t`; trivial `V = K`; non-domain | `R = A`: no nonzero `g`, forces `f_n = 0`, and an integral `f` of `t`-degree `d ≥ 1` would have top coefficient `f_d^n = 0`; `A[t]`: `g = 1`, `v(f_n)^m ≤ 1` always; `x t`: `g = x`, `m = 1`; `t`: `0 ≥ v(g)` fails for `g ∈ (x)^m` and the `x`-adic `v`; non-domain: `FractionRing` not a field, excluded by `IsDomain` | true with `∃ g` | quantifier fixed against the reviews' suggestion; two Checks |
| 5.3 sign of multiplicative valuations | `f = x`, `g = x²`, `m = n = 1`, `x`-adic | additive `1 ≥ 2` false; multiplicative `c ≤ c²` with `0 < c < 1` false | consistent | none |
| 5.3 minimum attained at a generator | products and `A`-combinations of generators `g_j t^{m_j}` | `v(Σ a ∏ g_j^{k_j}) ≥ Σ k_j v(g_j) ≥ (Σ k_j m_j)·min_j v(g_j)/m_j` | true | sentence added |
| 5.3 route with `I_e = 0` | `R = A ⊕ 0 ⊕ ⋯` | `A[I_e t^e] = A`; `f tⁿ` integral iff `f^e ∈ 0̄ = 0` in a domain | true | route now covers it, cites ICP2 §6.1 for gradedness |
| Conventions, ring-level carriers | `R ⊆ A[t]` graded, `R₀ = A` | `A·R_n ⊆ R_n` since `A = R₀`, so `R_n` are ideals with `R_m R_n ⊆ R_{m+n}`; `reesAlgebra I = coeffSubalgebra (n ↦ Iⁿ)` is Tau Ceti `reesAlgebra_eq_coeffSubalgebra` | true | new bullet |
| 6.1, 6.3 at `k = 0` | `k = 0`; `k = 1`, `w = (d)` | only monomial `1`, `w·b = 0 < m`: `I_{w,m} = 0` for `m ≥ 1`, `B_w = E = ∅`; `E = Bμ_d` over `V(x)` | true | C02 |
| 4.5 Needs | the scheme identity | needs no stack, only 3.2, 4.3 and Veronese invariance | Needs marked "coarse space only" for 1.3 and the gap | change |
| Summary, headline 2 | rows 2.2 and 4.5 | same statements and hypotheses as 2.2 and 4.5 | true | rewritten |
| 5.3 Check `R = A` | domain `A` | monic equation of `f` of `t`-degree `d ≥ 1`: coefficient of `t^{dn}` is `f_d^n ≠ 0` | true | new Check |
| 2.2 Check `d = 0` | `R ≠ 0`, `w > 0` | chart `D₊(x₀)` of `P_R(w)`: degree-zero part of `R[x][x₀⁻¹]` surjects onto `R` (setting `x_j = 0`, `j ≥ 1`) | true | new Check |

Context: every hypothesis of the five theorems is a binder of its own signature (no `variable`
block). The `#check @name` comparison (five checks on a scratch copy of the file) prints the
signatures; each matches its README item: `M` f.g. abelian, `σ` additive subgroups, `GradedRing`;
`N.FG` and `IsNoetherianRing A`; `R` a ring, `w : Fin (n + 1) → ℕ`, `0 < d`, the isomorphism
commuting with `Proj.toSpecCoeff`; `I` a `SetLike.GradedMonoid` family of ideals, `(coeffSubalgebra I).FG`,
`0 < e`, `0 < d`, `e ∣ d`; `IsDomain A`, all `V ⊇ A`, `n ≥ 1`, the disjunction. Nothing changed after the
comparison.

## 6. Elaboration

`lake env lean packages/WeightedBlowUps/Suggested.lean`, run from the content checkout (all three
`TauCeti.*` modules imported had their object files): exit 0, exactly 5 warnings, each
"declaration uses `sorry`" (lines 64, 74, 89, 106, 123); no other message.

## 7. Dependency check and gate

    depcheck: 47 roadmaps, 208 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line; WeightedBlowUps is in the merge order directly after
ConeComplexesAndSubdivisions, its last open supplier. StableReduction (new edge) is on main.

Full gate on a scratch copy of the three package files: every check 0 (readme-ids-missing,
statement-hygiene, imports, latex, tex, prnum, private-paths, layer-ids, target-ids, depcheck,
metadata …) except `git=1`, "not a git repository", an artefact of the scratch copy.

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It does not
check library names on this host; every Mathlib and Tau Ceti name of the README was checked at the
pins instead, by `#check` (Mathlib names and the built Tau Ceti modules) or in the source with its
namespace (`gradedRelativeSpec`, `relativeProjTwistingSheaf`, `puncturedAffineSpace`,
`Comodule.isInternal_weightSpace`, `Toric.Fan.starSubdivisionAlong`, whose modules are not built).
SchemeAndStackFoundations names (`StackInGroupoids.ofSheaf`, `IsTame` with `.geometric_fibres`,
`finite_quotient_coarse`, `relativeProj_veronese`, …) were found in its README on main.

## 8. Sources

No new source; no request. `sources.toml`: abramovich-temkin-wlodarczyk2024 gained "4.5: coarse space of
a weighted blow-up (§3.4)"; abramovich-hassett2011's first `cited_for` names the Veronese invariance
and the gerbe (text after Definition 2.1.1, read: abramovich-hassett2011 lines 228–234). Brenner–Schröer
Lemma 2.4 reread at brenner-schroer2003 lines 289–335; Quek, Definition 2.5, Lemma 2.8, Proposition
2.9, Corollary 2.11 at quek2022 lines 326–331, 443–465, 554–555.

Nothing in the texts read asked for any action; no suspicious passage.
