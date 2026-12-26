<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45688#issuecomment-8081572713 -->
Red team round 1 pass a (claude) of 5d028d8

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (the docstrings and statements of OAI26lib at `DescentDiagram`, `descendsModuloConstants`, `FrameAction`, `ClosedUnderAdditiveRoots`, `IsPotentArc`, `DefectField`, `CartierFrame`, `exists_isPBasis_pMonomialBound_mem`, `exists_boundary_rescaling`, `exists_potent_arc_of_residue_rank_lt`, the module text of AR/StrictDisplacement.lean), none shared beyond a run of eight words that the mathematics forces; largest share OAI26lib, 46 of 46 locators; contents compared with OAI26lib's folders: independent (Layers 5, 7, 8 and 9 all draw on one folder, Layers 2 and 6 on another, Layer 4 on two).

**Research link:** the README's Summary places the roadmap on the route to the log resolution statement of ResolutionInPositiveCharacteristic, an input to finiteness of Tate–Shafarevich groups over global function fields in the OpenAI Math Release (2026). Its sections compare with inseparable defect (Kuhlmann 2010, after Delon 1981) and Tits' lemma (Conrad 2015), as the supplier roadmaps cite them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is a declaration of github.com/openai/math (39 files read, no `sorry`), which meets the tests of published and personal mathematics and of fit. Field: mathematics (valued fields of characteristic `p`). The pull request's author is not an author of the source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Four small corrections and three format notes, none blocking. Every
statement of `Suggested.lean` was compared with the declaration of OAI26lib it restates (the 39
cited files were read at commit 25d68c0); every Check of the README was recomputed; every supplier
section cited on a `*Needs:*` line was opened on main or at the head of its open pull request.

## C01 — In 3.5(c) and 3.5(e) the constant `r` is not said to be nonnegative, and for a perfect field the statement then fails

An implementer who states 3.5(c) as written gets a false statement in one degenerate case. Take `E`
perfect, so that the empty family is a p-basis (distortion `a = 1`), and `r = −1`: the hypothesis on
the `Y_i` is empty, `a²r = −1 < 1`, and the conclusion asks for a contractive `g` with
`dist(g, f) ≤ a·r = −1`, which no map satisfies. For a nonempty p-basis a negative `r` is excluded
by the hypothesis itself (`‖Y_i − f(x_i)‖ ≥ 0`, `x_i ≠ 0`), so only this case is touched. 3.5(a)
says "where `r ≥ 0`" for its own `r`, and the source carries the hypothesis in each statement
(OAI26lib, FR/NormedLift.lean, `IsPBasis.exists_contractive_perturbation`, hypothesis `0 ≤ r`
beside `a² r < 1`). In (c), line 568, write "where `r ≥ 0` and `a²r < 1`"; in (e), line 579,
"`r ≥ 0`, `a²r < 1`". With that the instance above is excluded and (b), the case `r = 0`, is
unchanged.

## C02 — The Gauss norm of restricted series is RestrictedPowerSeries §1.1, not §0.1

In 2.1 (line 281) the norm on the Tate subring is called "the Gauss norm of RestrictedPowerSeries
§0.1". On main, §0.1 of that roadmap ("Native restricted-series algebra") defines restrictedness and
the subring and has no norm; the Gauss norm is its §1.1 ("Norms, completeness and approximation":
the restricted series form a normed ring "whose norm is the Gauss norm"). A reader who opens §0.1
finds nothing to compare with. Write "§1.1" there; the `*Needs:*` line of 2.1 already lists both
sections, and the route's sentence "RestrictedPowerSeries §§0.1, 1.1, 7.1 and 3.3" is right as it
stands.

## C03 — DefectOfValuedFields §1.1 does not state that a purely inseparable extension has a single prolongation

Under *Exact supplier contracts*, the entry for DefectOfValuedFields §1.1 (line 1899) reads "the
fundamental inequality `Σ e·f ≤ [L : K]`, with a single prolongation for purely inseparable `L/K`".
§1.1 on main states the inequality, the degree formula and the defect; uniqueness of the prolongation
along a purely inseparable extension is not stated there (the only place the two words meet in that
section is a Check on `𝔽_p(t, s)/𝔽_p(t, sᵖ)`). The route of 7.2 does not need it: one term of the
sum already gives `(Γ : pΓ)·[κ_F : κ_F^p] ≤ [F : F^p]` for the restricted valuation, and the
criterion is taken whole from §2.5. Drop the clause "with a single prolongation for purely
inseparable `L/K`" from the contract entry, or say there that 7.2 uses the inequality for the one
prolongation given by the norm.

## C04 — The strict bound 7.3 holds vacuously once 9.1 holds, and its docstring does not say so

`DefectField.exists_strict_bound_of_frobenius_twist` takes a defect field in a complete
algebraically closed `Z`; the named statement 9.1 says there is none. The opening of Layer 7 says
this in prose ("the configuration that the named statement 9.1 says cannot exist"), and the route
of 7.3 does not use 9.1, so nothing is circular. But the Summary lists it among the headline
theorems and the Lean docstring states it as a theorem about an object, so a reader of the Lean
file alone cannot tell that the statement is a step inside a proof by contradiction, and that with
`EmptinessOfDefectFields` in hand it follows by eliminating the empty type. It would help to add
one sentence to the docstring of the theorem (and, if wished, to the Summary's fourth bullet): that
the statement is used in the route of 9.1 and is not to be proved from 9.1. The same holds of 8.3
for a complete `Z`, which is not in the Lean file.

## N01 — "The collection" is used without being introduced

The statuses of 9.1 and 9.2 (lines 1699, 1729) and the Scope (line 1781) speak of "the collection's
Lean development" and "the collection's own structure"; the Conventions introduce only OAI26lib,
"the formal library of the repository openai/math". Say "OAI26lib" in those three places, or
introduce the word once in the Conventions.

## N02 — Two other additions take the id PadicFunctionalAnalysis §1.5

The open pull requests of ArithmeticTensorProductFormulaPartIII and
ActivationOfProjectedProductsPartIII each add a §1.5 to Layer 1 of PadicFunctionalAnalysis, which on
main ends with §1.4. The second to merge renumbers its addition and its citations.

## N03 — The `*Needs:*` line of 8.2 cites the added section by its layer

"PadicFunctionalAnalysis Layer 1 (its section on the shear form of orthogonalisation, which this
roadmap adds)" becomes "PadicFunctionalAnalysis §1.5" once the unit stands in the supplier; the
route of 8.2, the Dependencies of Layer 8 and the contract entry already use the id.

## Verified sound

Counts: 29 declarations of `Suggested.lean` read (7 theorems, 1 instance, 21 definitions and
structures); 33 numbered sections of the README read, with the Conventions, the Scope and the
contracts; 46 locator blocks into OAI26lib, naming 39 files and about 230 declarations, each name
found in its file; 71 Checks of the README and the 2 of the addition recomputed; 20 supplier citations on `*Needs:*` lines opened; 1
supplier addition reviewed.

**The Lean file against its source.** Each stated theorem and each definition was put beside the
declaration of OAI26lib it restates. Differences, all harmless: index types `Fin m` where the source
has a finite type (reindexing); `[CharP L p]` on the target field of the norm gap (automatic for a
ring map out of a field of characteristic `p`); `CharP Z p` on the ambient field of a defect field
(forced by `TauCeti.IsPBasis`, as 7.1 says); the residue field as Mathlib's
`IsLocalRing.ResidueField` of Tau Ceti's unit ball; metric ultrapowers through the surjection from
`lpInftySubring`; the series of 7.3 as a ring map into `L⟦X⟧` with coefficient bounds; p-rank `n`
given by a p-basis of length `n`, with the new members indexed by `Fin (n − m)` (for `m > n` the
hypothesis of p-independence is impossible, `[F : F^p] = pⁿ`). None of the 39 files contains
`sorry` or `axiom`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `charP_residueField`, `residue` | `K = 𝔽_p((t))` | `ZMod p → O_K → κ_K` injective from a field; `residue(t⁻¹) = 0`, `residue(1 + t) = 1` | as README Conventions | none |
| `frameNorm` (1.2) | `n ≤ 1`; `U_3(ℚ_p)`, `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `ℝ`, `e₀₁(1)²` | empty supremum `0`, `max 1 0 = 1`; `max(1, p, 1, p^(3/2)) = p^(3/2)`; corner `p⁻²`, norm `max(p, p, p) = p`; `‖e₀₁(2)‖ = 2 > 1` | Checks true; exponent `1/(j−i)` with `j − i ≥ 1` | none |
| 1.1, 1.3 | `e₀₁(a)e₁₂(b)` in `U_3`; `e₀₁(p⁻¹)`, `e₀₁(1 − p⁻¹)` over `ℚ_p` | `(0,2)` entries `ab` and `0`; reductions `1`, `1`, product reduces to `e₀₁(1)` | Checks true | none |
| 2.1 | `Σ T^m`; `a_m` of norm `1 − 1/(m+2)`; `C(p⁻¹)·C(p)` | norm `1`, not restricted; `‖f‖ = 1`, `red f = 0`; product `1`, zero-extended reductions multiply to `0` | Checks true | none |
| 2.2 | `f ↦ f(t + tT)` on `𝔽_p((t))`; `f ↦ f(s + T, t)` on `𝔽_p(s)((t))` | coefficient of `T^m` in the image of `t^i` is `binom(i, m) t^i`, norm `≤ ‖t‖^i`; `‖σ(t) − t‖ = ‖t‖`, distance `1`; reduction trivial resp. `s + T` | Checks true | none |
| `HasDistortionLE` (3.1) | empty family; `(0)`; `(t)`, `(1 + t)` in `𝔽_p((t))`, also `p = 2` | `‖c^p‖ ≤ a‖c^p‖`, least `a = 1`; `(0)`: sums `c_0^p`, distortion `1`, not p-independent; cosets `2^(−e)·2^(pℤ)` distinct; `1 − (1+t) = −t`: `1 ≤ a/2` | (a)–(d) and Checks true | none |
| 3.2 | `𝔽_p((t))`; `𝔽_p(s)((t^ℝ))` | p-ranks `1` and `0` without all radii; `(s)` orthonormal | route recomputed: the improved p-sum is `s + Σ (d_e/t)^p u^e` | none |
| `exists_isPBasis_hasDistortionLE_append` (3.3) | `m = n`; `m > n`; trivial norm; `𝔽_p(t, s)` | `Fin 0` extension, `b < a` suffices; vacuous; every nonzero p-sum has norm `1`; incomplete field has no p-basis of finite distortion (limit to `𝔽_p((t))`, p-rank `1`) | true; equals the source's `PMonomialBound.extend_mem` | none |
| 3.4 | orthonormal `b`; `n = 0` | `‖Σ c_e^p b^e‖ < 1` with a term of norm `1` contradicts distortion `1` | true | none |
| 3.5 | (a): `δ ≤ a·max(δ^p, r)`, `aδ < 1`; (c): `E = A = 𝔽_p((t))`, `Y = 0`, `r = 1`; `E` perfect, `r = −1`; (d): `Y = t + T` | `aδ^p ≤ (aδ)δ < δ`; a field map cannot kill `t`; conclusion `dist ≤ −1` impossible; `t⁻¹ ↦ Σ (−1)^m t^(−1−m) T^m` unbounded | (a), (b), (d) true; (c), (e) need `r ≥ 0` | C01 |
| 3.6 | `σ(y) = y + T`; the constant map; `r = 0` | weight of `T` is `r ≤ ‖y‖`; contractive at every radius; `0^0 = 1` gives `‖y‖ ≤ ‖y‖` | true | none |
| `IsAdditivePolynomial`, `IsAnisotropicPresentation` (4.1) | `(X^p, −X^p)`; `(X^p, aX^p)`, `a` in a p-basis, over `k(a^(1/p))`, `p = 2` and odd; empty family; (a) with `x_i` constant or not | zero `(1, 1)`; `a + a(−1)^p = 0`, and `2a = 0`; only tuple `0`; top coefficient `Σ lc(P_i) lc(x_i)^(deg P_i)` over the indices attaining `max deg P_i·deg x_i ≥ 1` | (a), (b) and Checks true; forms `m_r(y^(p^i)) = ℓ_(r−i)(y)^(p^i)` recomputed | none |
| 4.2 | `k = 𝔽_p`, `x^p y − x y^p`; `P = (X^p − X)`, `F = 1`; `k = 𝔽_p`, `P = (X^p − X)`, `F(0) = 0` | lines: `T^(p+1)(a^p b − ab^p) = 0`; path `(T, T²)`: `T^(p+2) − T^(2p+1) ≠ 0`; `1 − 1 = 0`; `G^p = G` in `𝔽_p[x]` forces `G` constant, `= 0` | (a) true over every field | none |
| `Presents`, `exists_isAnisotropicPresentation_presents` (4.3) | `σ = ∅`; `f = xy`; `f = x^p + b^p y^p`; `f = x^p y − xy^p`, `k` infinite; the shear | empty family, both sides vacuous; values are all of `A`; `(X^p)` presents; `λ^p u + λ v` for two `λ` of ratio outside `𝔽_p` separates `u`, `v`; `P_t′(X) = Σ P_i(a_i X^(p^(r−d_i)))`, `a_i = y_i/y_t^(p^(r−d_i))`, same generated group, lower `Σ(deg + 1)` | true; equals the source | none |
| `RetractSubgroup`, `Character`, `Splitting`, `exists_splitting` (4.4) | trivial subgroup; `H = U_2`, `χ = g₀₁`, `g₀₁^p`; (a) | `c(1) = y` for all `y` forces `ι = ∅`, and `χ(1) = 0`; `c = g₀₁`, `s = e₀₁`; `c(π g·s(c(π g))⁻¹) = 0` | true | none |
| `FrameAction` (5.1) | standard action, ranks `n−1−i` and `i`; trivial action | displacement `Σ_(j>i) g_ij x_j`, weights `(j−i)+1 ≤ n`; with rank `i`, `g₀₁x_1` has larger rank | Checks true | none |
| `WoundStabilizer`, `WoundReduction` (5.2) | trivial action, `n = 2`; `U_2` standard on a field; `(0, p)`, `(0, 1)` over `ℚ_p` | `e₀₁(X)` fixes all; `a(X)x_1 = 0` iff `a = 0` iff `x_1 ≠ 0`; residue `(0, 0)` not wound | true | none |
| `IsDescentDiagram`, `exists_frameOver_mul_inv_of_woundStabilizer` (5.3) | `n ≤ 1`; `R = 0`; `U_2` standard, `w_1 ≠ 0`; (b) from (a) | `a = 1`; `C = k`, trivial; `c(w_1) ∈ R₀` gives `w_1 ∈ k`, `r − c(−w_0/w_1) ∈ R₀`; `C = k`, `λ = ρ′ = id`, `R₀ = S₀ = B` satisfies every clause | true; equals the source's `descendsModuloConstants` | none |
| 5.4 | (c): `f` contractive between fields | `‖f(x)‖ ≥ ‖x‖` from `f(x⁻¹)`, so isometric | true | none |
| `exists_norm_gap` (5.5) | `U_2` standard; trivial action; `K = 𝔽_p(s)((t)) ⊂ 𝔽_p(u)((t))`, `(X^p, −sX^p)`, `v = (u/t, 1/t)`; step 1 with ties | `c·f(x_1)` integral, `‖f(x_1)‖ = 1`; `e₀₁(c)` with `1 < ‖c‖ ≤ Δ`; `v_1^p − sv_2^p = 0`, `‖v_i‖ = 2`, and `u^p` a p-th power in `κ_L`; quotient by `v_t^(p^(d_t))` with `d_t` largest has residue a zero with `t`-th entry `1` | true; equals the source | none |
| `ClosedUnderAdditiveRoots`, `exists_integral_ratio` (5.6) | `K = M`; `U_2` standard, any `K` | `a = g`; `‖x_1‖ = 1` and `x_0 + cx_1` integral give `c ∈ −x_0/x_1 + O_M`, `a = e₀₁(−x_0/x_1)` | true | none |
| `IsPotentArc` (6.1) | constant map; `f ↦ f(t + tT)`; `c ≤ 0` | displacement `0`; `t⁻¹ ↦ Σ(−1)^m t⁻¹T^m`, norms `2`, not Tate; clause trivial | (a)–(c) true | none |
| `IsMetricUltrapower` (6.2) | `E → E^U`; `ℚ → ℝ`; `ℚ_p → ℂ_p` | kernel of `g` is `{lim_U ‖a_m‖ = 0}`, `j` isometric from the constants; `‖q_m² − 2‖ → 0`; ultrapowers spherically complete | equivalent form correct | none |
| `DiagonalDatum`, `DiagonalStable` (6.3) | `Z = ℚ`; the cofinite filter on `ℕ → ℕ`; (b) without ultrametricity | `ℚ` would be spherically complete; cocountable sets are not cofinite; decreasing balls are centre-nested in any metric space | true | none |
| 6.4 | `F = 𝔽_p((t))` | diagonal onto, `E = Ω ≅ F`, `Z` the ultrapower of the algebraic closure | consistent with the suppliers | none |
| `DefectField` (7.1) | `n = 0`; `(t; Ω)`; (c) | empty family p-independent, clause fails; p-basis by 6.2(d); `D̂^p(t)` closed, contains `D` and `t` | field by field as the source | none |
| 7.2 | `𝔽_p(s)((t^ℝ))`; `𝔽_p((t))`; `𝔽_p(t, s)` | `m = n = 1`; `p = p·1`, defectless though the residue clause holds; `p² > p·1` | true | none |
| `DefectField.exists_strict_bound_of_frobenius_twist` (7.3) | `σ = C(x^(p^e))`; `y = w^(p^m)` | all hypotheses hold, any `c`; `τ(y) = Σ τ_j(w)^(p^m) T^(jp^m)` | equals the source; vacuous under 9.1 | C04 |
| 8.1 | `n = d = r = 1`; `n = 2`, `g(Y) = (Y_1 + cY_2, Y_2)` | relations `(−Y_1, 1)`, `w_∗ + w_1Y_1 = 0`, `ℓ_a = ℓ_1w_a`; `w_1(Y_1 + cY_2) + (w_2 − cw_1)Y_2` unchanged; ranks rise with letters | true | none |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)`; a vertical axis over a perfect `D` | basis `1, …, t^(p−1)`; `C_(0,e)(t^(pf+e)) = t^f`; `r_i` algebraic over `D` would lie in `D(r_i^p) ⊆ L^p` | true | none |
| 8.3 | `Y_1 = (1, 1)`, `Y_2 = (1, 1 + t)` | `(0, 1) = t⁻¹(Y_2 − Y_1)`, coordinates `∓t⁻¹` | Check true | none |
| `EmptinessOfDefectFields` (9.1), `PotentArcTheorem` (9.2) | `n = 0`; spherically complete `F` with all radii | 9.1 holds, hypothesis of 9.2 fails; residue p-rank `n` | definitions, asserted nowhere; equal to the source's statements | none |
| PadicFunctionalAnalysis §1.5 (addition) | `((1,1), (1,1+p))` in `ℚ_p²`; dependent family `(x_1, x_1)`; trivially normed `K` | `‖x_2 − x_1‖ = 1/p < 1`; shear `((1,1), (0,p))`, `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖)`; shear `(x_1, 0)`; norms on a finite-dimensional span take finitely many values, distances attained | (a)–(c) true; induction step gives `λD` | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §§1.1 and 1.3 | yes (main) | yes | `U_(n+1)(R)` over commutative rings, with Tau Ceti's group; the base change appears in §1.3 |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes (main) | yes | comparison; §3.3 is over a complete nontrivially normed field; the Gauss norm is §1.1 (C02) |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | infinite-order Hasse–Schmidt derivations as algebra maps into `B⟦u⟧` |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | distortion of a finite p-basis, (a), (b) and the Check on `𝔽_p(t, s)` |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes (main) | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | centre-nested completeness and the ultrametric equivalence |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes (main) | yes | additive exactly p-polynomial when `p = 0`; Tits' lemma, descent of zeros |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | the automorphism of (2) ⇒ (3) |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes (main) | yes | (W) by pointed morphisms |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes (open head) | yes | reduced product with the limsup norm, ring structure |
| 6.1 | JetSchemesAndArcSpaces §0.2; MetricUltraproductsOfNormedRings §6.4 | yes | yes | specialisation of polynomial norms |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes (open head) | yes | §3.6 speaks of classes of families bounded for `U`-most indices; the ring of such families is its preimage |
| 6.3 | MetricUltraproductsOfNormedRings §§5.3 and 5.4 | yes (open head) | yes | |
| 6.4 | MetricUltraproductsOfNormedRings §§2.4, 5.1, 5.5 and 6.1 | yes (open head) | yes | |
| 7.2 | DefectOfValuedFields §§1.1, 2.1 and 2.5 | yes (main) | yes | the contract entry adds a clause §1.1 does not state (C03) |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients and (a) |
| 8.2 | PadicFunctionalAnalysis Layer 1 (the added §1.5) | the unit of this package | yes | (b) with `C = 1` (N03) |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | |

Comparison citations in prose were opened too: DefectOfValuedFields §2.3 and its Conventions (Mac
Lane), AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1, MetricUltraproductsOfNormedRings
§§3.7, 5.5, 6.3 and its Conventions, AlgebraicModuliForArithmeticGeometry §1.3 ("chart coordinates
are signed maximal minors"), GroebnerGeometry §5.2.

**Pinned libraries.** Every Tau Ceti and Mathlib name of the README was found at the pins, in the
file the contracts name where one is named. Neither pin has inseparably defectless fields or a
defect (the docstring's reason for not stating 7.2), nor any of the notions the file defines.
DefectOfValuedFields states `IsInseparablyDefectlessField` in its own `Suggested.lean`, on
definitions of its own, so 7.2 is not statable without copying another roadmap's definitions.

**Padding and headlines.** No declaration follows by one tactic, restates a library notion or
mirrors a Check; every definition is used by a stated theorem or by `DefectField`, apart from the
two named statements of Layer 9, which are the layer's content. Headlines of the Summary: 3.3,
4.4(b) with 4.3, 5.3(a), 5.5(a), 7.3 stated; 7.2 and 8.3(i) named in the docstring as not statable.

**Supplier addition.** PadicFunctionalAnalysis §1.5: Layer 1 on main ends with §1.4, so the id is
the next free one; the unit has the form of §§1.3 and 1.4 (heading, prose, "Target:", inline
`*Needs:*`); it is general (any ultrametric seminormed space over a complete field), it is not
stated in §1.3 (orthogonal bases over discretely valued fields) nor at the pin (the approximate
process with equal initial spans is `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`; the
shear form and the constant `1` over spherically complete fields are new); it has no source line and
its route derives it from the five declarations of its needs line, each found at the pin.

**Tools.** Direction of supply: `depcheck: 140 roadmaps, 689 edges, 0 problem(s)`. Needs of the
sections: `sections: 0 finding(s)` (citations of MetricUltraproductsOfNormedRings and
ResolutionInPositiveCharacteristicPartV read at the heads of their open pull requests).

**Ownership.** No other roadmap on main or at an open head, and neither pinned library, declares
the frame norm, the distortion of families, potent arcs, diagonal data, defect fields, frame
actions, retract subgroups or anisotropic presentations. The predicate `IsAdditivePolynomial` here
is the exponent condition that AdditivePolynomialsAndWoundUnipotentGroups calls `IsPPolynomial`;
the docstring says so and the namespaces differ.

Filed text: 14 sections compared, with the preamble, "Owned elsewhere" and "Not in this entry";
departures: none. Noted: the filed addition on distortion to
PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is carried as 3.1 and 3.3 of this roadmap,
said to belong with Layer 6 of MetricUltraproductsOfNormedRings, whose §6.5 already owns the
distortion of a p-basis (one owner for one object); the statement of board issue 40713 §14(c) is
carried as a citation of ResolutionInPositiveCharacteristicPartIII's named input; every status is as
filed.

Source independence: 11 passages compared with 1 source (the docstrings and statements of OAI26lib
at `DescentDiagram`, `descendsModuloConstants`, `FrameAction`, `ClosedUnderAdditiveRoots`,
`IsPotentArc`, `DefectField`, `CartierFrame`, `exists_isPBasis_pMonomialBound_mem`,
`exists_boundary_rescaling`, `exists_potent_arc_of_residue_rank_lt`, the module text of
AR/StrictDisplacement.lean), none shared beyond a run of eight words that the mathematics forces;
largest share OAI26lib, 46 of 46 locators; contents compared with OAI26lib's folders: independent
(Layers 5, 7, 8 and 9 all draw on one folder, Layers 2 and 6 on another, Layer 4 on two).

Research link: the README's Summary places the roadmap on the route to the log resolution statement
of ResolutionInPositiveCharacteristic, an input to finiteness of Tate–Shafarevich groups over global
function fields in the OpenAI Math Release (2026). Its sections compare with inseparable defect
(Kuhlmann 2010, after Delon 1981) and Tits' lemma (Conrad 2015), as the supplier roadmaps cite them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is a declaration of github.com/openai/math (39 files read, no `sorry`), which meets the tests of published and personal mathematics and of fit. Field: mathematics (valued fields of characteristic `p`). The pull request's author is not an author of the source.

## Not verifiable

- The proofs behind the routes marked T2 (3.3, 3.5(c), 3.6, 4.3, 4.4(b), 5.3(a), 5.5, 5.6(b), 6.4,
  7.3, 8.1(b), 8.2): I compared statements with the source and checked the outlined steps on
  instances; I did not check the source's proofs, and nothing was built.
- The status of 9.1 and 9.2, "a closed term in the import closure of
  RES/Graded/AffineResolution.lean": the two theorems have proof terms in AR/BasisDescent.lean and
  AR/RationalPotency.lean, and the 39 files read hold no `sorry`; the files of the import closure
  outside those 39 were not read.
- What ResolutionInPositiveCharacteristicPartVII and ResolutionInPositiveCharacteristicPartIII will
  state: both are on the board without a roadmap text yet, so the sentences of Layer 9 and of
  *Downstream consumers* about them rest on the filed text alone.
- The search by docstring in the pinned libraries returned errors for every declaration; duplication
  was checked by object with searches of the pinned sources instead.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` restates structures of github.com/openai/math (Apache-2.0) with
  near-identical fields: `FrameAction`, `IsPotentArc`, `DefectField`, `DiagonalDatum` (there
  `Saturation`), `RetractSubgroup`, `Presents`; files AR/FrameAction.lean, NA/PotentArc.lean,
  AR/DefectField.lean, NA/Saturation/Diagonal.lean, UT/Character.lean.
- **Licence.** `sources.toml` records the address and hash of one file of OAI26lib
  (AR/CartierFrame.lean); the other 38 cited files are named in its `locator` only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d028d8cc55f819b56c32290f1a943408181e065", "job": "RT-ResolutionInPositiveCharacteristicPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
