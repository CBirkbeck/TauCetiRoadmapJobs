<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45688#issuecomment-8081531989 -->
Red team round 1 pass b (claude) of 5d028d8

Verdict: needs_changes

**Source independence:** 15 passages compared with 1 source (the docstrings of OAI26lib at `DefectField`, `CartierFrame`, `IsPotentArc`, `HasPotentExtension`, `DescentDiagram`, `ClosedUnderAdditiveRoots`, `Saturation`, `ContractiveRadius`, `exists_boundary_rescaling`, `Presents`, `exists_anisotropicPresentation`, `exists_strict_bound_of_frobenius_twist`, `SatisfiesEquations`, `SpansRelations` and `MonomialGrid`, beside the README's sections 3.6, 4.3, 5.3, 5.6, 6.1, 6.3, 7.1, 7.3, 8.1, 8.2 and 8.3 and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, the only source, 46 of 46 locators; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and the folder of arcs is divided among Layers 5, 7, 8 and 9).

**Research link:** 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.5(c) and 3.5(e) omit `r ≥ 0`, and are false for the empty p-basis of a perfect field

   An implementer who states 3.5(c) as written proves a false statement in the smallest case, and the
   section is one this roadmap says belongs with another roadmap, at that roadmap's generality. In
   3.5(c) (README line 567) the data are `Y_i` with `‖Y_i − f(x_i)‖ ≤ r·‖x_i‖`, "where `a²r < 1`",
   and the conclusion is a contractive `g` with `dist(g, f) ≤ a·r`. Take `E = A` a complete perfect
   field of characteristic `p` (for example `𝔽_p` with the trivial norm), `x` the empty p-basis
   (distortion `1`, so `a = 1`; the README uses this case in the Checks of 3.4 and 7.1), `f` the
   identity and `r = −1`. The hypotheses on the `Y_i` are empty, `a²r = −1 < 1`, and the conclusion
   asks for `dist(g, f) ≤ −1`, which no map satisfies since `dist ≥ 0`. For a nonempty p-basis the
   inequality on `Y_i` forces `r ≥ 0` (the `x_i` are nonzero), which is why the omission is invisible
   there. 3.5(a) carries the hypothesis ("where `r ≥ 0`", line 565), and so does the source: in
   OAI26lib, RingTheory/Frobenius/NormedLift.lean, `IsPBasis.exists_contractive_perturbation` has
   `hr₀ : 0 ≤ r` beside `hr : a ^ 2 * r < 1` (lines 61–66 of the worker's extraction of that file),
   and `IsPBasis.exists_contractive_perturbation_over` likewise (lines 81–88). 3.5(e) (line 579) repeats
   the same pair of conditions without `r ≥ 0` and concludes "within `a·r < 1` of `f`". Smallest
   repair: in (c) write "where `r ≥ 0` and `a²r < 1`", and in (e) "`0 ≤ r`, `a²r < 1`". On the
   instance above the statement then makes no claim for `r = −1`, and for `r = 0` it gives `g = f`,
   `dist = 0 ≤ 0`, which is true.

One finding (R01, P2), four small corrections and three format notes. The README (1978 lines),
`Suggested.lean` (439 lines), the supplier addition and the filed text were read whole; every
supplier citation was opened at main or at the supplier's open head; every declaration named in a
locator was looked up in the cached files of OAI26lib, and the signatures behind the seven stated
theorems, the definitions of Layers 5 to 7 and the two named statements were compared hypothesis by
hypothesis.

## C01 — 2.1 attributes the Gauss norm to RestrictedPowerSeries §0.1; that section has no norm

In the opening paragraph of 2.1 (line 281) the Tate series are said to carry "the Gauss norm of
RestrictedPowerSeries §0.1". On main, RestrictedPowerSeries §0.1 ("Native restricted-series
algebra") states restrictedness and the subring only; the normed ring whose norm is the Gauss norm
is its §1.1 ("Norms, completeness and approximation"). The `*Needs:*` line already lists §1.1, so
only the pointer is off: write "the Gauss norm of RestrictedPowerSeries §1.1".

## C02 — Three routes cite comparison sections that their `*Needs:*` lines do not list

5.5 (route step 1, line 1044) cites AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1; 8.1
(route, lines 1523–1524) cites AlgebraicModuliForArithmeticGeometry §1.3 and GroebnerGeometry §5.2;
3.2 (line 460) cites DefectOfValuedFields §§2.3 and 2.5. None is on the section's `*Needs:*` line,
while 2.1 and 5.2 do list their comparison sections (RestrictedPowerSeries, and
AdditivePolynomialsAndWoundUnipotentGroups §5.1), and the filed text has each of them on the Needs
line of its section, marked as a comparison (filed §§3, 10 and 11, board issue 40713). All six
sections exist on main and say what the README says of them, so nothing is unsupported; a reader
of the `*Needs:*` lines alone does not see these suppliers. Would add them to the three lines,
marked "(comparison)". In the other direction, 4.3 lists 4.2, which its route does not use.

## C03 — The contract for ProfiniteCohomologyPartII §§1.1 and 1.3 names content those sections do not state

Under "From TauCetiRoadmap.ProfiniteCohomologyPartII" (line 1916) the two sections are described as
"the unitriangular group over a commutative ring and its base change". On main §1.1 is the
factorisation of `U_(n+1)(R)` into elementary matrices in increasing distance and §1.3 the adjacent
quotient `U/U¹ ≅ Rⁿ`; both use Tau Ceti's group, and §1.3 its map, but neither defines them. What
1.1 uses is all in the four Tau Ceti declarations on its `*Needs:*` line, so no statement rests on
the description; it would mislead someone who opens those sections for the definition. The
Dependencies paragraph of Layer 1 has the accurate wording ("as ProfiniteCohomologyPartII §§1.1 and
1.3 use them"); the contract entry would say the same.

## C04 — The existence statement 6.4 is statable with the file's own definitions and would be its only test that they are jointly satisfiable

`DefectField` asks for a `DiagonalDatum`, a diagonal-stable subfield and an `IsMetricUltrapower`
inclusion. If one of these three definitions had a slip that made it unsatisfiable, `DefectField`
would be empty for that reason, `EmptinessOfDefectFields` would hold trivially and the stated 7.3
would be vacuous; no declaration of the file would show it. 6.4 (a complete nontrivially normed
ultrametric field embeds, as the small field of a metric ultrapower with diagonal-stable large
field, in a complete algebraically closed field with a diagonal datum) uses only those three
definitions and Mathlib classes. I compared the three definitions with the source's (`Saturation`,
`DiagonalStable`, `IsMetricUltrapower`, and `exists_metricUltrapower` in
Analysis/Nonarchimedean/Saturation/{Diagonal, Ultrapower}.lean) and found them equivalent, so
this is not a defect of the text. The author would consider stating 6.4 in `Suggested.lean`; the
README does not list it among the headlines, so its absence is not a finding.

## N01 — PadicFunctionalAnalysis §1.5 is added by others too

Two open pull requests and two other board packages add a section with the id 1.5 to Layer 1 of
PadicFunctionalAnalysis (on descent of max-norm distances and on distances for weighted max-norms,
other statements than the shear form): the second to merge renumbers its addition and its
citations.

## N02 — "Defect field" beside the "independent defect fields" of DefectOfValuedFields §7.1

7.1 names a configuration (a structure of subfields, coordinates and a diagonal datum) a "defect
field", while the supplier it cites for inseparable defect uses "independent defect field" for a
class of valued fields (DefectOfValuedFields §7.1). A clause in 7.1 saying the two are unrelated
would spare a reader the search.

## N03 — A calendar date in the References

The entry for OAI26lib (line 1966) gives "the update of December 19, 2026" beside the commit;
the commit identifies the version, and the date could go to `sources.toml`.

## Verified sound

Counts: 30 declarations of `Suggested.lean` read (7 theorems, 21 definitions and structures, 1
instance, 1 `def` of a residue map), with the elaborated types the worker recorded; 33 numbered
targets read; 71 Checks read, 64 recomputed (the 7 not recomputed are in the list under "Not
verifiable"); 180 declaration names in the 44 OAI26lib locators looked up in the cached files, all
present in the file named (162 as written, 18 inside a namespace or named in a phrase); 48
declarations of the source opened and their hypotheses compared; 36 distinct supplier sections
opened (29 on `*Needs:*` lines, 7 cited in routes or Checks only); 26 pinned declarations opened at the pins.

The supplier citations of the `*Needs:*` lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §§1.1 and 1.3 | yes, on main | partly | they use Tau Ceti's group and map; 1.1 uses only the Tau Ceti declarations (C03) |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes, on main | yes | comparison; §3.3 is for a complete nontrivially normed field, 2.1 proves its own statement for rings; Gauss norm is §1.1 (C01) |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | infinite-order Hasse–Schmidt derivations are the algebra maps into power series |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes, open head | yes | distortion of a finite p-basis by coordinates; (a), (b) and the Check on `𝔽_p(t, s)` as cited |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes, open head | yes | equivalence of the three conditions in ultrametric spaces |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes, on main | yes | §1.1 calls the exponent condition "p-polynomial" and proves it equivalent to additivity when `p = 0`; §3.6 has (1) ⇒ (2) and the descent of zeros |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes, on main | yes | the shear of (2) ⇒ (3) |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes, on main | yes | (W) as triviality of pointed maps from the affine line |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes, open head | yes | norm `limsup`, ring structure for bounded `‖1‖` |
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes, open head | yes | same definition of specialisation, for an isometric embedding |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes, open head | yes | §6.4(a), (b) and §6.5(d) as used; §6.5(d) asks completeness, as 6.2(d) does |
| 6.3 | MetricUltraproductsOfNormedRings §§5.3 and 5.4 | yes, open head | yes | |
| 6.4 | MetricUltraproductsOfNormedRings §§2.4, 5.1, 5.5 and 6.1 | yes, open head | yes | |
| 7.2 | DefectOfValuedFields §§1.1, 2.1 and 2.5 | yes, on main | yes | §2.5: for `[K : K^p]` finite, inseparably defectless iff `[K : K^p] = (Γ : pΓ)·[κ : κ^p]` |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | Cartier coefficients with (a) |
| 8.2 | PadicFunctionalAnalysis Layer 1 (the added section) | Layer 1 on main ends at §1.4; the unit is `additions/shear-orthogonalisation.md`, id 1.5 | yes | (b) with `C = 1` over a spherically complete field |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | |

The addition to PadicFunctionalAnalysis cites no roadmap; its five Tau Ceti declarations exist at the
pin with hypotheses that cover the route (`TauCeti.IsTOrthogonalFamily K t e` is
`t·max ‖a_i e_i‖ ≤ ‖Σ a_i e_i‖`, so `C`-orthogonal is `t = 1/C`; the approximate Gram–Schmidt
lemma is over a complete normed field and a seminormed ultrametric space, for `t < 1`;
`IsTOrthogonalFamily.finCons` at `t = 1`). The unit takes the form of the layer's last unit (a
`###` heading, `Target:` and an inline `*Needs:*`), carries no record line and no source line, and
its route derives the statement. The supplier's `Suggested.lean` has no declarations for its
Layer 1 sections, so no Lean addition is owed.

The dependency check, run at this head: `depcheck: 140 roadmaps, 689 edges, 0 problem(s)`; no
UPWARD, CYCLE or moved line. The section check, run at this head, reads
MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartV at the heads of the
open pull requests that add them and reports 0 findings. No `*Needs:*` line or Dependencies
paragraph has a list after a singular or bare section sign, and no shorthand for another roadmap.
The `*Needs:*` lines agree with the Dependencies paragraphs of all nine layers.

Ownership against open work, searched by object in the 133 open heads, the roadmaps on main and
the board packages: potent arcs, wound stabilisers and wound reduction, anisotropic presentations,
retract subgroups, monomial grids, Plücker data on words, closure under additive roots and the
distortion of a family that need not span have no other owner. MetricUltraproductsOfNormedRings
names `IsMetricUltrapower` only as a locator into OAI26lib. The pinned Mathlib and Tau Ceti have
none of the roadmap's objects and no inseparably defectless fields, so 7.2 is rightly named as not
statable.

The adversarial pass, README targets:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | `U_3`, `e₀₁(a)e₁₂(b)` and the reverse | corners `ab` and `0`; commutator `e₀₂(ab)` | agrees | none |
| 1.2 frame norm | `ℚ_p`, `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `ℝ`, `e₀₁(1)²`; `n ≤ 1` | `max(1, p, 1, p^(3/2)) = p^(3/2)`; product norm `max(p, p, p) = p`; `‖e₀₁(2)‖ = 2 > 1`; empty supremum gives `1` | agrees, Lean `frameNorm` gives `max 1 0 = 1` for `n ≤ 1` | none |
| 1.3 | `e₀₁(p⁻¹)`, `e₀₁(1 − p⁻¹)` | both entries of norm `p`, reductions `1`; product `e₀₁(1)` reduces to `e₀₁(1)` | agrees | none |
| 2.1 | `Σ T^m`; `‖a_m‖ = 1 − 1/(m+2)`; `C(p⁻¹)·C(p)` | norm `1`, not Tate; `‖f‖ = 1`, `red f = 0`; `red(C(p)) = 0 ≠ 1` | agrees | C01 |
| 2.2 | `f ↦ f(t + tT)` on `𝔽_p((t))`; `f ↦ f(s + T, t)` on `𝔽_p(s)((t))` | `‖σ(t) − t‖ = ‖t‖`, `dist = 1`, `σ(a + y) = a + σ(y)`; `red σ(s) = s + T` | agrees | none |
| 3.1 | `(0)`; `(t)`; `(1 + t)` with `c = (1, −1)`; trivial norm | p-sums `c_0^p`, distortion `1`, not p-independent; cosets `2^(−e)·2^(pℤ)` distinct; `‖−t‖ = 1/2` against term `1`, so `≥ 2`; every nonzero p-sum of norm `1` | agrees | none |
| 3.2 | `𝔽_p((t))`; Hahn field `𝔽_p(s)((t^ℝ))`; route step 3 | ranks `1` and `0`; ranks `1` and `1`; `‖t^p y′‖ < 1` gives `‖y′‖ < ‖y‖` | agrees | none |
| 3.3 | `m = n`; `m = 0`, `b = 1`; `𝔽_p(t, s)` | the family itself is the p-basis; p-bases of distortion `≤ a` for every `a > 1`; a bound would give 2 p-independent elements in p-rank `1` | agrees with the source `PMonomialBound.extend_mem` (`pRank = card + n`, `b < a`, `Dense s`) | none |
| 3.4 | `n = 0`; orthonormal `b` with a residue relation | empty basis; `‖Σ c_e^p b^e‖ < 1` against a term of norm `1` | agrees | none |
| 3.5(a) | `δ ≤ a·max(δ^p, r)` with `aδ < 1`, `δ ≤ 1` | `aδ^p ≤ (aδ)δ < δ` unless `δ = 0`, so `δ ≤ ar` | agrees | none |
| 3.5(c), (e) | `E = A = 𝔽_p` trivially normed, empty p-basis, `r = −1`; `E = A = 𝔽_p((t))`, `Y = 0`, `r = 1` | hypotheses hold, conclusion `dist ≤ −1` false; `a²r = 1`, no ring map kills `t` | (c), (e) false at the first instance | R01 |
| 3.5(d) | `Y = t + T` in `𝔽_p((t))`; uniqueness by degree | `t⁻¹ ↦ Σ (−1)^m t^(−1−m) T^m`, norms `2^(m+1)`; coefficient `k` of `g(c)^p` uses coefficient `k/p < k` | agrees | none |
| 3.6 | `σ(y) = y + T`; constant map; `r = 0` | `r ≤ ‖y‖`; contractive at all radii; `0^m = 0` for `m ≥ 1` | agrees with the source `exists_boundary_rescaling` | none |
| 4.1 | `(X^p, −X^p)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p` odd and `p = 2`; empty family; `(X^p, X^(p²))` over a perfect field | zero `(1, 1)`; `a + a(−1)^p = 0` in both cases; anisotropic; zero `(−y^p, y)` | agrees | none |
| 4.2 | `𝔽_p`, `x^py − xy^p` on lines and on `(T, T²)`; `P = (X^p − X)`, constant law `1`; `k = 𝔽_p`, `P = (X^p − X)`, law `G` with `G^p = G` | `0` on lines, `T^(p+2) − T^(2p+1) ≠ 0`; `1 − 1 = 0`; `G` constant and `G(0) = 0` give `0` | agrees, also over a finite field | none |
| 4.3 | `f = 0`; `xy`; `x^p + b^py^p`; char 2, monomials `x` and `x³` over `𝔽_2(t)` | empty family; values all of `A`; `(x + by)^p`; the group generated by `ab(a+b)` is stable under cubes, and sums of cubes are all of `𝔽_2(t)`, so it is everything | agrees | none |
| 4.4 | `χ(g) = g₀₁`, `g₀₁^p` on `U_2`; `n ≤ 1` | `c = g₀₁`, `s = e₀₁`; `χ(1) = 2χ(1)` gives `χ = 0`, empty presentation | agrees | none |
| 5.1 | standard action, ranks `n − 1 − i` and `i`; trivial action | `Σ_(j>i) g_ij x_j`, weight `≤ n`; `g₀₁x_1` has larger rank; degree `1` | agrees | none |
| 5.2 | trivial action; `U_2` on a field; `(0, p)`, `(0, 1)` over `ℚ_p` | `e₀₁(X)` fixes all; `a(X)x_1 = 0` iff `a = 0` when `x_1 ≠ 0`; residues `(0, 0)` and `(0, 1)` | agrees | none |
| 5.3 | (b) from (a) with `C = k`, `λ = ρ′ = id`; `R = 0` | test becomes `x_j ∈ B`; `c(a)⁻¹` over `B`; frames trivial | agrees with the source `DescentDiagram` field by field | none |
| 5.4 | contractive `f` between normed fields | `‖f(x)‖ ≤ ‖x‖` and the same for `x⁻¹` give an isometry | agrees | none |
| 5.5 | trivial action, `e₀₁(c)` with `1 < ‖c‖ ≤ Δ`; `K = 𝔽_p(s)((t)) ⊂ 𝔽_p(u)((t))`, `v = (u/t, 1/t)` | non-integral with `g·x = x`; `v_1^p − sv_2^p = 0`, norms `2` | agrees; hypothesis on the residues of `f(z)` present in README and Lean | none |
| 5.6 | `K = M`; `U_2`, standard action, `g = e₀₁(c)`, `‖x_1‖ = 1` | `a = g`; `c` within `1` of `−x_0/x_1 ∈ K` without the closure hypothesis | agrees | none |
| 6.1 | constant motion; `f ↦ f(t + tT)` at `t⁻¹`; (a) | displacement `0`; coefficients `±t⁻¹`, norm `2`, not Tate; `dist = sup ‖a_m(f)‖/‖f‖` | agrees | none |
| 6.2 | `E → E^U`; `ℚ_p → ℂ_p`; `ℚ` with `‖√2² − 2‖` | identity; not spherically complete; limit `0` of positive values | agrees | none |
| 6.3 | route (b); `ℚ`; cofinite filter | `‖c_k − c_m‖ ≤ r_m` for `k ≥ m` gives the limit `≤ r_m`; not complete; not countably complete | agrees | none |
| 6.4 | `F = 𝔽_p((t))` | diagonal onto, value group of `Z` is `ℝ_(>0)` | agrees | C04 |
| 7.1 | `n = 0`; `F` against 3.2(b); `(t; Ω)`; route (c) with `a(i) ≥ 1` | empty family p-independent; ranks `n` and `< n`; `X_i = (t^(p^(a−1)))^p ∈ D̂^p` | agrees | N02 |
| 7.2 | Hahn field; `𝔽_p((t))`; `n = 0` | `m = n = 1`; `p = p·1` with value group `2^ℤ`; perfect, (defect) fails, defectless | agrees | none |
| 7.3 | constant `σ`; `n = 0` | hypotheses hold, conclusion for every `c`; no defect field | agrees with the source signature clause by clause | none |
| 8.1 | `n = d = r = 1`; `n = 2`, marks | `w = (−Y_1, 1)`, `ℓ_a = ℓ_1w_a`; `w_1(Y_1 + cY_2) + (w_2 − cw_1)Y_2 = w_1Y_1 + w_2Y_2` | agrees | none |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)`; (v) after the shear | basis `1, …, t^(p−1)`; `C_(0,e)(t^(pf+e)) = t^f`; `Y_i = y_i + Σ_(j<i) (c_id_j/c_j) y_j` | agrees | none |
| 8.3 | `(1, 1)`, `(1, 1 + t)` | `(0, 1) = t⁻¹(Y_2 − Y_1)`, coordinates of norm `2` | agrees with the source structure (`n·p + p + 1 ≤ degree`) | none |
| 9.1, 9.2 | `n = 0`; spherically complete `F` | (defect) fails; residue rank `n` | agrees with the source statements | none |
| addition, PadicFunctionalAnalysis §1.5 | `((1, 1), (1, 1 + p))` over `ℚ_p`; a vector in the span of the earlier ones; trivially normed `K` | `‖x_2 − x_1‖ = 1/p < 1`; shear `((1, 1), (0, p))` with `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ ‖a_2p‖`; `y_i = 0` keeps the constant; norm balls are subspaces, so finitely many norm values and distances attained | agrees | N01 |

`Suggested.lean` against the README and the source:

| declaration | context in scope | compared with | result |
|---|---|---|---|
| `charP_residueField`, `residue` | ultrametric normed field, `CharP K p` | Tau Ceti `isLocalRing_unitClosedBall`, `maximalIdeal_unitClosedBall` | needed by every residue p-basis below; not padding |
| `frameNorm` | `NormedCommRing` | 1.2 | same; `n ≤ 1` gives `1` |
| `HasDistortionLE` | `NormedField` | 3.1; source `PMonomialBound` | same |
| `exists_isPBasis_hasDistortionLE_append` | `CharP`, `CompleteSpace`, p-basis of length `n` | 3.3; source `PMonomialBound.extend_mem` | same; `Fin (n − m)` harmless, `m ≤ n` being forced |
| `IsAdditivePolynomial`, `IsAnisotropicPresentation`, `Presents` | field `k`, algebras in the universe of `k` | 4.1, 4.3; source definitions | same |
| `exists_isAnisotropicPresentation_presents` | `CharP k p`, `Infinite k`, `Finite σ` | 4.3; source `exists_anisotropicPresentation` | same |
| `RetractSubgroup`, `.Character`, `.Character.Splitting` | algebras in the universe of `k` | 4.4 | every axiom of 4.4 present, none added |
| `RetractSubgroup.Character.exists_splitting` | `CharP k p`, `Infinite k` | 4.4(b) | same |
| `FrameAction`, `.WoundStabilizer`, `.WoundReduction` | rings in one universe | 5.1, 5.2 | same |
| `IsDescentDiagram` | field `C`, algebras over `k` | 5.3; source `DescentDiagram` | same, the conclusion of the test written as `x_j = y + c(b)` |
| `exists_frameOver_mul_inv_of_woundStabilizer` | `CharP k p`, `Infinite k`, `Finite ι` | 5.3(a); source `descendsModuloConstants` | same |
| `exists_norm_gap` | `CharP K p`, infinite residue field, `L` in the universe of `K` | 5.5(a); source `exists_norm_gap_of_residue_pBasis` | same, the residue p-basis given by integral lifts |
| `ClosedUnderAdditiveRoots`, `exists_integral_ratio` | `CharP M p`, infinite residue field of `K` | 5.6; source | same |
| `IsPotentArc`, `IsMetricUltrapower`, `DiagonalDatum`, `.DiagonalStable` | normed fields | 6.1–6.3; source `IsPotentArc`, `IsMetricUltrapower`, `Saturation` | same; the ultrapower in the surjection form the README states |
| `DefectField` | `CharP Z p` in the parameters | 7.1; source structure | same fields; the characteristic is the README's stated reading |
| `DefectField.exists_strict_bound_of_frobenius_twist` | `CompleteSpace Z`, `IsAlgClosed Z`, `CompleteSpace L` | 7.3; source | same, coefficientwise as the docstring says |
| `EmptinessOfDefectFields`, `PotentArcTheorem` | definitions of propositions, real bodies | 9.1, 9.2; source `DefectField.isEmpty`, `exists_potent_arc_of_residue_rank_lt` | same hypotheses |

No declaration follows from the definitions or from one library lemma: the seven theorems are the
headline statements, and each definition is used by one of them or by a named statement. No
`set_option`, no `sorry` in a definition, `theorem` throughout. The docstring names 7.2 and 8.3(i)
as not statable, with the missing carrier of each.

Policy: the pull request changes only the package folder (README, Lean file, manifest, metadata,
`additions.json`, the one unit and three reports). No pull-request number, process word, machine
path, gap or "must provide" line in the README, the Lean file or the unit. `additions.json` has a
record for each of the three planned statements: one unit for PadicFunctionalAnalysis, and 3.1 and
3.5 stated here with the sentence saying they belong with Layer 6 of
MetricUltraproductsOfNormedRings, which is not on main.

Filed text: 14 sections compared, with the preamble, the two additions in the Needs of §3 and the end goal (board issue 40713); departures: none. Every status is as filed (T1, T2, source form, and "proved in the collection's Lean development" for §14(a), (b)). §14(c) is carried as the citation of its owner, ResolutionInPositiveCharacteristicPartIII, as the triage and both design reviews recorded; the filed additions to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 and to PadicFunctionalAnalysis §1.3 are carried as 3.1 with 3.3 and as the new §1.5; §7(ii) stays as 4.2(b) beside the added 4.2(a). R01 concerns 3.5, which the filed text does not state.

Source independence: 15 passages compared with 1 source (the docstrings of OAI26lib at `DefectField`, `CartierFrame`, `IsPotentArc`, `HasPotentExtension`, `DescentDiagram`, `ClosedUnderAdditiveRoots`, `Saturation`, `ContractiveRadius`, `exists_boundary_rescaling`, `Presents`, `exists_anisotropicPresentation`, `exists_strict_bound_of_frobenius_twist`, `SatisfiesEquations`, `SpansRelations` and `MonomialGrid`, beside the README's sections 3.6, 4.3, 5.3, 5.6, 6.1, 6.3, 7.1, 7.3, 8.1, 8.2 and 8.3 and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, the only source, 46 of 46 locators; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and the folder of arcs is divided among Layers 5, 7, 8 and 9).

Research link: 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

## Not verifiable

- The proofs behind the T2 statements (3.3, 3.5(c), 4.3, 4.4(b), 5.3(a), 5.5, 5.6(b), 6.4, 7.3,
  8.1(b), 8.2, 8.3) were not followed line by line. For each I compared the statement with the
  source's declaration and searched the cited files for `sorry`, `admit`, `axiom` and
  `native_decide` (none); I ran no Lean, so that the source compiles is taken from the filed text.
- The elaboration of `Suggested.lean` was not rerun (no Lean command is allowed in this pass); the
  types compared are those the worker recorded for the 30 declarations.
- Seven Checks rest on facts I did not recompute beyond reading the cited section: that `ℂ_p` is
  not spherically complete (6.2), the value group of the ultrapower in 6.4, the three Checks
  that quote MetricUltraproductsOfNormedRings §§3.7, 5.5 and 6.5, and the two that quote
  DefectOfValuedFields §2.5.
- The statuses of 9.1 and 9.2 ("in the import closure of
  AlgebraicGeometry/Resolution/Graded/AffineResolution.lean"): I opened the two declarations and
  their hypotheses, not the import graph.
- ResolutionInPositiveCharacteristicPartII, PartIII and PartVII are filed targets on the board
  with no roadmap text, and PartVI is a design; what the README says they prove or own could be
  compared only with their filed texts' section lists, not with a roadmap.

## Source issues

- none

## For the human reviewers

- **Licence.** Names, field names and binder names in `Suggested.lean` follow the Apache-2.0 formalisation openai/math, folder `lean/OAI` (for example `DefectField` with `ground`, `rational`, `ultrapower`; `IsPotentArc`; `exists_strict_bound_of_frobenius_twist`, in `AlgebraicGeometry/Resolution/Arcs/`). The filed text says its LICENSE has an unfilled copyright line.
- **Licence.** `sources.toml` records the repository's raw file URL with `licence_class = "author-page"`; the source is a machine-written, unrefereed library, cited as text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d028d8cc55f819b56c32290f1a943408181e065", "job": "RT-ResolutionInPositiveCharacteristicPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
