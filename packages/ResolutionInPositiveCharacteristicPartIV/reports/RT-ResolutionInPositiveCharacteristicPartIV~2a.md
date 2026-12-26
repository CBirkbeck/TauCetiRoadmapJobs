<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45688#issuecomment-8083413710 -->
Red team round 2 pass a (claude) of c6d22a0

Verdict: needs_changes

**Source independence:** 24 passages compared with 1 source (the docstrings of OAI26lib at `ContractiveRadius`, `exists_greatest`, `exists_boundary_rescaling`, `IsPBasis.dist_le_of_near`, `ext_of_near`, `exists_boundedSeries`, `exists_tate_perturbation`, `exists_metricUltrapower`, `IsMetricUltrapower`, `DefectField` and six of its derived notions, three statements of ResidueBasis.lean, `CartierFrame` and `InSpan`, `exists_cover_of_finite`, `MonomialGrid`, `exists_orthonormal_frame`, `Plucker.exists_integral_coordinates`, beside 3.4, 3.5, 3.6, 6.2, 6.4, 7.1, 8.1, 8.2, 8.3 and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, the only source, all 27 locator blocks; contents compared with the folders of OAI26lib: independent (the folder of arcs is divided among Layers 5, 7, 8 and 9, and Layers 3 and 4 each draw on two folders).

**Research link:** 9.2 is the potent-arc statement from which the Lean development of the OpenAI Math Release (OpenAI, 2026) reaches its log resolution in positive characteristic, an input to finiteness of Tate–Shafarevich groups over global function fields; 7.2 ties its hypothesis to inseparable defect (Kuhlmann 2010, after Delon 1981, as DefectOfValuedFields §2.5 cites them). Rests on the README and the source files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and central notion is a declaration of github.com/openai/math (unrefereed; 11 files read this round), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (normed fields of characteristic `p`). The pull request's author is not an author of the source. Contact with the pins: unitriangular groups, bounded series, p-bases, spherical completeness.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 4.1 states (a) and (b) for an arbitrary finite family `P`; both need `P` to be an anisotropic presentation over `k`

   An implementer who states 4.1(a) as it is written proves a false statement, and the section's own
   first Check is the counterexample. The opening paragraph of 4.1 introduces "a finite family
   `P = (P_i)` in `k[X]`", defines when its leading terms are anisotropic and when it is an
   anisotropic presentation, defines the column map, and then says "Prove" (line 692) with no
   sentence making `P` an anisotropic presentation. So (a), "if `x ∈ k[X]^ι` and `Σ_i P_i(x_i)` is
   constant, every `x_i` is constant" (line 697), is asserted of every finite family: for
   `P = (X^p, −X^p)` and `x = (X, X)` the sum is `X^p − X^p = 0`, constant, with `x` nonconstant and
   `x(0) = 0`, so both clauses of (a) fail (this is the Check "Anisotropy is needed in (a)", line
   734). And (b), "then `P` is an anisotropic presentation over `L`" (line 699), fails for `P = (0)`
   or for the same `(X^p, −X^p)` with `L = k`. The filed text has the hypothesis (board issue 40713,
   §7, Statement: "Let k have characteristic p and P be an anisotropic presentation", before (i) and
   (iv)), and so does the source (OAI26lib, RingTheory/AnisotropicPresentation.lean:
   `eq_zero_of_columnMap_eq_zero` and `map_of_isPIndependent` both take
   `hP : AnisotropicPresentation p P`). The routes use it (step 1: "the value of the leading terms at
   a nonzero tuple of `k`, hence not `0`"; step 3: "against anisotropy over `k`"), and 4.2, 4.4 and
   5.3 state it where they need it, so only this sentence is off. Smallest repair: in line 692 write
   "Prove, for an anisotropic presentation `P` over `k`". On the instance above the statement then
   makes no claim, since the leading terms of `(X^p, −X^p)` vanish at `(1, 1)`; on `P = (X^p − X)`
   over `𝔽_p(t)` (a) reads: `x^p − x` constant forces `x` constant, true by degrees.

**Summary.** One finding (S01, P2), one small correction and two format notes. Every finding and
correction of round 1 is repaired at this head, and no repair introduced an error. The README (2004
lines), `Suggested.lean` (456 lines), the supplier addition and the filed text were read whole;
the supplier sections were opened again on main and at the two open heads; the statements that the
README makes and the Lean file does not were put beside the source's declarations.

## The findings of round 1 at this head

| round-1 item | repaired passage at this head | status |
|---|---|---|
| pass a C01, pass b F01 (3.5(c), (e) without `r ≥ 0`) | 3.5(c): "where `r ≥ 0` and `a²r < 1`"; 3.5(e): "`‖Y_i − f(x_i)‖ ≤ r·‖x_i‖`, `r ≥ 0`, `a²r < 1`"; new Check "*`r ≥ 0` is needed in (c) and (e).*" | repaired. Recomputed on the refuting instance (`E` perfect, empty p-basis, `a = 1`, `r = −1`): the statement now makes no claim; for `r = 0` it gives `g = f`, `dist = 0 ≤ 0`. The source has the same pair (OAI26lib, RingTheory/Frobenius/NormedLift.lean, `IsPBasis.dist_le_of_near`: `hr : 0 ≤ r`; Analysis/Nonarchimedean/BoundedSeries/Perturbation.lean, `exists_tate_perturbation`: `hd₀ : 0 ≤ d`, `hd : a ^ 2 * d < 1`). The new Check is true: a nonempty p-basis has `x_i ≠ 0`, so `0 ≤ ‖Y_i − f(x_i)‖ ≤ r‖x_i‖` forces `r ≥ 0` |
| pass a C02, pass b C01 (Gauss norm at §0.1) | 2.1: "the norm is the Gauss norm of RestrictedPowerSeries §1.1" | repaired; §1.1 on main is "Norms, completeness and approximation" |
| pass a C03 (single prolongation) | contract: "§1.1: the fundamental inequality `Σ e·f ≤ [L : K]` over the prolongations; 7.2 uses its term for the one prolongation given by the norm, `e·f ≤ [L : K]`" | repaired |
| pass a C04 (7.3 vacuous under 9.1) | 7.3: "Once the named statement 9.1 holds, no defect field exists in such a `Z` and the statement is vacuous. It is a step of the route of 9.1, and its own route does not use 9.1."; the same in the Summary and in the docstring | repaired; the binders of `EmptinessOfDefectFields` and of the theorem agree (`CharP Z p`, `CompleteSpace Z`, `IsAlgClosed Z`, one universe), and the `*Needs:*` of 7.3 does not list 9.1 |
| pass a N01 ("the collection") | statuses of 9.1 and 9.2: "proved in OAI26lib"; no occurrence of "the collection" is left in the README, the Lean file or the unit | repaired |
| pass a N02, pass b N01 (other adders of PadicFunctionalAnalysis §1.5) | unchanged | settled as not actionable; the reason holds (Layer 1 on main ends with §1.4). Listed once more as N02 below, as the rule on two adders asks |
| pass a N03 (8.2 cites the added section by its layer) | unchanged: "PadicFunctionalAnalysis Layer 1 (its section on the shear form of orthogonalisation, which this roadmap adds)" | disputed by the repair; the reason holds (the section is not on main until the port), and the Conventions explain the form. Not raised again |
| pass b C02 (comparison sections off the `*Needs:*` lines) | 3.2: "DefectOfValuedFields §§2.3 and 2.5 (comparison)"; 5.5: "AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1 (comparison)"; 8.1: "AlgebraicModuliForArithmeticGeometry §1.3 (comparison); GroebnerGeometry §5.2 (comparison)"; 4.3 no longer lists 4.2 | repaired; the six sections exist on main under those ids; the Dependencies paragraphs agree |
| pass b C03 (contract for ProfiniteCohomologyPartII) | "§§1.1 and 1.3: the factorisation of `U_(n+1)(R)` into elementary matrices and the adjacent quotient. Both work with Tau Ceti's group …" | repaired; §1.1 on main is "Factorization in increasing distance", §1.3 "The adjacent quotient" |
| pass b C04 (6.4 in the Lean file) | `exists_isMetricUltrapower_diagonalStable` | repaired, and compared with the source's `exists_metricUltrapower` (Analysis/Nonarchimedean/Saturation/Ultrapower.lean): same hypotheses (`NontriviallyNormedField F`, `IsUltrametricDist F`, `CompleteSpace F`), same conclusion (`Z` in the universe of `F`, ultrametric, algebraically closed, complete; `E ≤ Ω`; an isometric ring isomorphism `F ≅ E`; metric ultrapower; `Ω` diagonal-stable) |
| pass b N02 (the name "defect field") | 7.1: "The name is OAI26lib's. It is unrelated to the independent defect fields of DefectOfValuedFields §7.1 …" | repaired; §7.1 on main is "Independent defect fields" |
| pass b N03 (date in the References) | "commit 25d68c0, Apache-2.0, machine-written and not refereed" | repaired |

## C01 — The Summary's sentence on what a defect field is leaves out three clauses of 7.1

The Summary (lines 17–20) says that a defect field "is the closure `F` in `Z` of the field
generated by a p-basis … such that the residue field of `F` has no `n` p-independent elements, `F`
has no potent arc of radius one, and `F` has a metric ultrapower inside `Z`". By 7.1 it is a
configuration: it also carries a diagonal datum on `Z`, asks that the ultrapower `Ω` be
diagonal-stable, and carries markers in `k[t]` whose residues form a p-basis of `κ_F`. The second
of these is what makes `Ω` spherically complete, on which 7.1(a) and the Check "`F` is not
spherically complete" rest. A reader of the Summary alone takes the object for a field with three
properties. Would write "consists of the closure `F` …, a metric ultrapower `Ω` of `F` inside `Z`
that is stable for a diagonal datum on `Z`, and lifts of a residue p-basis, such that …", or say
that the sentence abridges 7.1.

## N01 — 4.1 compares its hypothesis with the Conventions of DefectOfValuedFields, which its `*Needs:*` line does not name

After the route of 4.1 (line 722) Mac Lane's criterion is taken "as recalled in the Conventions of
DefectOfValuedFields" (it is there, under "Separable and regular extensions"). The citation names
no numbered section, so nothing is lost in the supplier edges; the other comparison citations are
marked "(comparison)" on their `*Needs:*` lines since the last round, and this one could be named
in the Dependencies of Layer 4 in the same way.

## N02 — PadicFunctionalAnalysis §1.5 has other adders

Two open pull requests and two other board packages add a section with the id 1.5 to Layer 1 of
PadicFunctionalAnalysis: the second to merge renumbers its addition and its citations.

## Verified sound

Counts: 30 declarations of `Suggested.lean` read (8 theorems, 1 instance, 21 definitions and
structures); 33 numbered sections of the README read, with the Conventions, the Scope and the
contracts; 72 Checks of the README and the 2 of the addition read, of which 11 quote a supplier
section (opened) and the rest were recomputed, the values being in the table below; every supplier
section cited on a `*Needs:*` line found under its id on main or at the open head, 24 of them read
at the statement used (the rows of the table below) and the rest by their opening statement; 30
pinned declarations found at the pins in the files the contracts name; 37 declarations of the
source opened in 11 files and compared with the README's statement of them.

**Tools.** Direction of supply: `depcheck: 143 roadmaps, 705 edges, 0 problem(s)`; no UPWARD,
CYCLE or `moved:` line. Needs of the sections: `sections: 0 finding(s)`, with the citations of
MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartV read at the heads of
the open pull requests that add them. Both are earlier than this roadmap in the merge order; the
other ten suppliers are on main. No list of another roadmap's sections after a singular or bare
opener, and no shorthand for another roadmap, on any `*Needs:*` line or in any Dependencies
paragraph.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §§1.1 and 1.3 | yes (main) | yes | they work with Tau Ceti's group and map, as 1.1 does |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes (main) | yes | comparison; the Gauss norm is §1.1 |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | Hasse–Schmidt derivations |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | distortion of a finite p-basis by coordinates; (a), (b) and the Check on `𝔽_p(t, s)` |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes (main) | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | the three conditions agree in ultrametric spaces |
| 3.2 | DefectOfValuedFields §§2.3 and 2.5 | yes (main) | yes | comparison |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes (main) | yes | |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes (main) | yes | property (W) |
| 5.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | named input, as the filed text has it |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes (open head) | yes | a sequence with `limsup ≤ 1` is bounded, so the coarse reduction is the residue ring of the reduced product |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1 | yes (main) | yes | comparison |
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes (open head) | yes | same definition, by finitely many polynomials and `ε` |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes (open head) | yes | §6.4(b) is for closed conditions on finitely many polynomial norms, which a distortion bound is; §6.5(d) asks completeness, as 6.2(d) does |
| 6.3 | MetricUltraproductsOfNormedRings §§5.3 and 5.4 | yes (open head) | yes | |
| 6.4 | MetricUltraproductsOfNormedRings §§2.4, 5.1, 5.5 and 6.1 | yes (open head) | yes | §5.5(a) and §6.3(a) ask a countably incomplete filter, which `U` is |
| 7.2 | DefectOfValuedFields §§1.1, 2.1 and 2.5 | yes (main) | yes | §2.5: for finite `[K : K^p]`, inseparably defectless exactly when `[K : K^p] = (Γ : pΓ)·[κ : κ^p]` |
| 8.1 | AlgebraicModuliForArithmeticGeometry §1.3; GroebnerGeometry §5.2 | yes (main) | yes | comparison |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients and (a) |
| 8.2 | PadicFunctionalAnalysis Layer 1 (the added §1.5) | the unit of this package | yes | (b) with `C = 1` |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | |

Citations in prose were opened as well: MetricUltraproductsOfNormedRings §§3.7 (proper spaces: the
diagonal is onto; `ℚ^U ≅ ℝ`), 5.5 and 6.3(a); DefectOfValuedFields §7.1 and its Conventions; the
section on p-bases of local rings that ResolutionInPositiveCharacteristicPartV adds to Layer 0 of
DerivedDeRhamCohomology (there as §0.27). ResolutionInPositiveCharacteristicPartII, PartIII, PartVI
and PartVII are on the board (PartVI as a design, the others as filed targets), so the sentences
that name them as consumers and owners name roadmaps that are planned there.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | `e₀₁(a)e₁₂(b)`, the reverse, their ratio | corners `ab`, `0`; `e₀₁(a)e₁₂(b)e₀₁(−a)e₁₂(−b) = e₀₂(ab)` | Check true | none |
| 1.2, `frameNorm` | `n ≤ 1`; `(p⁻¹, 1, p⁻³)` in `U_3(ℚ_p)`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; ratio clause | empty supremum `0`, `max 1 0 = 1`; `max(1, p, 1, p^(3/2))`; `max(p, p, p) = p`; `‖y/z‖ ≤ max(‖y/x‖, ‖x/z‖) = ‖x/z‖` when `‖x/y‖ ≤ 1` | true | none |
| 1.3 | `e₀₁(p⁻¹)`, `e₀₁(1 − p⁻¹)` | `‖1 − p⁻¹‖ = p`; reductions `1`, `1`; product `e₀₁(1)` | Check true | none |
| 2.1 | `‖a_m‖ = 1 − 1/(m+2)`; `C(p⁻¹)C(p)` | `sup = 1`, every residue `0`; `1` against `0·0` | Checks true | none |
| 2.2 | `f ↦ f(t + tT)`; `f ↦ f(s + T, t)` | coefficient of `T^m` at `Σ a_i t^i` is `Σ a_i·binom(i, m)·t^i`, norm `≤ ‖f‖`; `‖tT‖ = ‖t‖`; `1/(s + T) = Σ (−1)^m s^(−m−1) T^m`, coefficients of norm `1` | Checks true | none |
| 3.1, `HasDistortionLE` | empty family; `(0)`; `(1 + t)`, `p` odd and `p = 2`; trivial norm | `‖c^p‖ ≤ a‖c^p‖`, least `a = 1`; p-sums `c_0^p`; `1 − (1 + t) = −t`, `1 ≤ a/2`; nonzero p-sums have norm `1` | (a)–(d), Checks true | none |
| 3.2 | step 3 with `y = a − s`; `𝔽_p((t))`; Hahn field | `‖y − t^(−p)·lift‖ < ‖t‖^(−p) = ‖y‖`, and `t^(−p)Σγ_e^p u^e = Σ(γ_e/t)^p u^e` is a p-sum; ranks `1`, `0`; `K = ⊕_(i<p) s^i K^p` | true | none |
| 3.3 | `m = n`; `m > n`; `𝔽_p(t, s)` | `Fin 0`; `hx` impossible; a bound would pass to `𝔽_p((t))` and give 2 p-independent elements in p-rank `1` | true; Lean equals the README | none |
| 3.4 | step 1; `n = 0` | `a/b = (ca)/(cb)`, `‖ca‖ = ‖cb‖ = 1`; empty basis | true; source asks the closure of the fraction field to be the field, the README density | none |
| 3.5 | (a): `δ ≤ a·max(δ^p, r)`; (c) with `e`; (d) uniqueness; Checks | `aδ^p ≤ (aδ)δ < δ`; `e∘g`, `e∘f` agree on `x` and `a·dist ≤ a²r < 1`, so (b) gives equality; `(u + T^(p^m)v)^p = u^p + T^(p^(m+1))v^p`; `1/(t + T)` has coefficients of norm `2^(m+1)` | true | none (round-1 repair holds) |
| 3.6 | `σ(s) = s + T` on the Hahn field; `r = 0`; source | largest radius `1`, rescaling has `red σ(s) = s̄ + c̄T`, distance `1`; `0^0 = 1`; `exists_boundary_rescaling` has the same hypotheses, all radii as `hP` | true | none |
| 4.1 | `(X^p, −X^p)`, `x = (X, X)`; `(0)`; `(X^p, aX^p)` over `k(a^(1/p))`; route step 2 | sum `0` with `x` nonconstant; `(0)` is no presentation over any `L`; `a + a(−1)^p = 0` for all `p`; `ℓ_r(y^(p^i)) = ℓ_(r−i)(y)^(p^i)` | (a), (b) false as written, true for an anisotropic presentation | S01 |
| 4.2 | `x^p y − xy^p` over `𝔽_p`; `P = (X^p − X)`, `F = 1` | `0` on lines, `T^(p+2) − T^(2p+1)` on `(T, T²)`; `1 − 1 = 0` | true | none |
| 4.3, `Presents` | `xy`; `x^p + b^p y^p`, `p = 2` too | values all of `A`; `(−b)^p + b^p = 0`, shear to `X^p` | Checks true | none |
| 4.4 | (a); `χ = g₀₁`, `g₀₁^p` on `U_2` | `c(πg·s(cπg)⁻¹) = c(πg) − c(πg) = 0`; `c = g₀₁`, `s = e₀₁` | true | none |
| 5.1–5.2 | standard action, both ranks; trivial action; `(0, p)` over `ℚ_p` | `Σ_(j>i) g_ij x_j`, weight `≤ n`; `e₀₁(X)` fixes all; residue `(0, 0)` | Checks true | none |
| 5.3, `IsDescentDiagram` | (b) from (a); `R = 0` | `C = k`: first clause empty, test gives `x_j ∈ B + k = B`, compatibility `1`; then `C = k` forced | true | none |
| 5.4 | (b) with `R = L[X]`, `B = L` | 4.1(b) then 4.1(a) over `L` give constant `x`; a constant path with value `1` at `0` is `1` | true | none |
| 5.5, `exists_norm_gap` | step 1 with ties; `v = (u/t, 1/t)` | `v_i^(p^(d_i))/v_t^(p^(d_t)) = (v_i/v_t^(p^(d_t−d_i)))^(p^(d_i))`, a unit exactly at the attaining indices; `u^p/t^p − s/t^p = 0`, norms `2` | true | none |
| 5.6 | `K = M`; `g = e₀₁(c)`, `‖c‖ = 1` | `a = g`; `‖e₀₁(−c)‖ = 1`, reduction `e₀₁(−c̄) ≠ 1` | true | none |
| 6.1, `IsPotentArc` | `c ≤ 0`; `t⁻¹` under `f ↦ f(t + tT)` | clause holds with `f = 1` once some `a_m ≠ 0`, which `c` near `1` forces; norms `2` | (a)–(c) true | none |
| 6.2, `IsMetricUltrapower` | kernel of `g`; (c) | `{lim_U ‖a_m‖ = 0}`; `‖c_e^p x^e‖ ≤ a‖Σ c_(e′)^p x^(e′)‖` is a closed condition on two polynomial norms | equivalent form correct | none |
| 6.3, `DiagonalDatum` | (b), (c); cofinite filter on `ℕ → ℕ` | `‖c_k − c_m‖ ≤ r_m` for `k ≥ m` gives the limit `≤ r_m`; cocountable is not cofinite | true | none |
| 6.4, new theorem | source; `F = 𝔽_p((t))` | hypotheses and conclusion as `exists_metricUltrapower`; diagonal onto, value group of `Z` is `ℝ_(>0)` | true | none |
| 7.1, `DefectField` | `n = 0`; (a); (c); source structure | empty family p-independent; spherically complete gives complete gives closed; `D = D^p(X) ⊆ D̂^p(t)`; fields agree one by one | true | C01 on the Summary |
| 7.2 | Hahn field; `𝔽_p((t))`; `𝔽_p(t, s)` | `m = n = 1`; `p = p·1`; `p² ≠ p·1` | true | none |
| 7.3 | `σ = C(x^(p^e))`; step 2 | all hypotheses hold, every `c` serves; `τ(w^(p^m)) = Σ τ_j(w)^(p^m) T^(jp^m)` | true; vacuous under 9.1, as said | none |
| 8.1 | `n = d = r = 1`; `n = 2`; source | `(−Y_1, 1)`, `ℓ_∗ = −ℓ_1Y_1`; mark unchanged; `exists_integral_coordinates` has the README's five hypotheses | true | none |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(t^(p²)) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)`; a vertical axis on `D = L` | `(t^p)` p-spans `D`; `p²` reduced monomials, `[L : D] = p²`; `C_(j,e)(d·t^(pf+e)) = d_j·t^f`; `(1)` does not p-span `𝔽_p(t)`, so no such grid | true | none |
| 8.3 | `(1, 1)`, `(1, 1 + t)`; source structure | `(0, 1) = t⁻¹(Y_2 − Y_1)`; `n·p + p + 1 ≤ degree`, covers over `D ∩ k[X]` | true | none |
| 9.1, 9.2 | `n = 0`; spherically complete `F` | 9.1 holds, hypothesis of 9.2 fails; residue rank `n` | definitions, asserted nowhere | none |
| PadicFunctionalAnalysis §1.5 | `((1,1), (1,1+p))`; `x_i` in the earlier span; trivially normed `K`; induction step | shear `((1,1), (0,p))`, `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ ‖a_2p‖`; `e_i` of seminorm `0`, replaced by `0`; finitely many norm values on a finite-dimensional span; `‖s‖ ≤ max(‖a_iy_i + s‖, ‖a_iy_i‖) ≤ λ‖a_iy_i + s‖` | (a)–(c) true | none |

**The Lean file.** Each declaration was read with its binders and compared with its README
section; the README's generality equals the Lean's in all 30 (index types `Fin m`, algebras in the
universe of `k`, `CharP Z p` on the ambient field of a defect field and `CharP L p` on the target
of the norm gap, each said in the README). No `set_option`, no `sorry` in a definition, no
`lemma`, no placeholder. No declaration follows by one tactic or restates a library notion; the
instance `charP_residueField` and the map `residue` carry the residue p-bases of four statements.
Headlines of the Summary: 3.3, 4.4(b) with 4.3, 5.3(a), 5.5(a) and 7.3 are stated; 7.2 and 8.3(i)
are named in the module docstring as not statable, and neither pin has inseparably defectless
fields or any of the file's notions (searched by object).

**The supplier addition.** PadicFunctionalAnalysis §1.5: Layer 1 on main ends with `### 1.4`, and
the README on main writes "1.5" only inside "Lemma 1.1.5" after a source's key, so the id is the
one the rule gives; the unit has the form of §1.4, no record line and no source line; its route
derives the statement from the five Tau Ceti declarations on its needs line, all found at the pin
(`TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` is over a complete normed field and an
ultrametric seminormed space, for `t < 1`, as the route uses it). `additions.json` has a record for
each of the three planned statements; 3.1 and 3.5 are stated here and say where they belong.

**Policy.** The pull request changes only the package folder. No pull-request number, process
word, machine path, gap or "must provide" line in the README, the Lean file or the unit.

Filed text: 14 sections compared, with the preamble, the two additions in the Needs of §3 and the end goal (board issue 40713); departures: S01 (§7, Statement: the hypothesis that `P` is an anisotropic presentation is not carried into 4.1). As in round 1: the filed addition on distortion to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is carried as 3.1 and 3.3 here, said to belong with Layer 6 of MetricUltraproductsOfNormedRings, whose §6.5 owns the distortion of a p-basis; §14(c) is carried as a citation of its owner; the citations of MetricUltraproductsOfNormedRings follow that roadmap's present numbering; every status is as filed.

Source independence: 24 passages compared with 1 source (the docstrings of OAI26lib at `ContractiveRadius`, `exists_greatest`, `exists_boundary_rescaling`, `IsPBasis.dist_le_of_near`, `ext_of_near`, `exists_boundedSeries`, `exists_tate_perturbation`, `exists_metricUltrapower`, `IsMetricUltrapower`, `DefectField` and six of its derived notions, three statements of ResidueBasis.lean, `CartierFrame` and `InSpan`, `exists_cover_of_finite`, `MonomialGrid`, `exists_orthonormal_frame`, `Plucker.exists_integral_coordinates`, beside 3.4, 3.5, 3.6, 6.2, 6.4, 7.1, 8.1, 8.2, 8.3 and the docstrings of `Suggested.lean`), none shared; largest share OAI26lib, the only source, all 27 locator blocks; contents compared with the folders of OAI26lib: independent (the folder of arcs is divided among Layers 5, 7, 8 and 9, and Layers 3 and 4 each draw on two folders).

Research link: 9.2 is the potent-arc statement from which the Lean development of the OpenAI Math Release (OpenAI, 2026) reaches its log resolution in positive characteristic, an input to finiteness of Tate–Shafarevich groups over global function fields; 7.2 ties its hypothesis to inseparable defect (Kuhlmann 2010, after Delon 1981, as DefectOfValuedFields §2.5 cites them). Rests on the README and the source files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and central notion is a declaration of github.com/openai/math (unrefereed; 11 files read this round), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (normed fields of characteristic `p`). The pull request's author is not an author of the source. Contact with the pins: unitriangular groups, bounded series, p-bases, spherical completeness.

## Not verifiable

- The proofs behind the statements marked T2 (3.3, 3.5(c), 3.6, 4.3, 4.4(b), 5.3(a), 5.5, 5.6(b),
  6.4, 7.3, 8.1(b), 8.2): the statements were compared with the source and the outlined steps
  recomputed on instances; the source's proofs were not followed, and no Lean was run in this pass.
- The elaboration of `Suggested.lean`: the types read are those recorded for the file at this
  head; the repair's report says the file elaborates with eight `sorry` warnings.
- The statuses of 9.1 and 9.2 ("in the import closure of RES/Graded/AffineResolution.lean"): the
  two declarations were not reopened this round and the import graph was not followed.
- What ResolutionInPositiveCharacteristicPartII, PartIII and PartVII will state: they are filed
  targets on the board with no roadmap text.
- Eleven Checks rest on a supplier section that was opened, not on a computation of mine (the
  ultrapower of `ℚ`, the diagonal of a proper space, spherical completeness of ultrapowers, the
  value group in 6.4, `ℂ_p` not spherically complete, the Checks quoting DefectOfValuedFields §2.5
  and MetricUltraproductsOfNormedRings §6.5).

## Source issues

- none

## For the human reviewers

- **Licence.** Structure, field and theorem names of `Suggested.lean` follow the Apache-2.0
  formalisation github.com/openai/math, folder `lean/OAI` (for example `DefectField` with `ground`,
  `rational`, `ultrapower`; `IsPotentArc`; `exists_strict_bound_of_frobenius_twist`).
- **Licence.** `sources.toml` records one raw file of that repository with
  `licence_class = "author-page"`; the other cited files are named in its `locator` only, and the
  filed text says the repository's LICENSE has an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c6d22a0523c2b5981121c429dffebd943fe53574", "job": "RT-ResolutionInPositiveCharacteristicPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
