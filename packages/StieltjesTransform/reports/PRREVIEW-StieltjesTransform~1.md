# Review of StieltjesTransform (pull request #6096 at 9a7a8dc)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences beside the stated results: the last step of the proof route of 1.5 fails for a point mass at the origin (the section's own first Check), and a Check of 1.1 says that the order-1 transform of `f = 1` diverges at every `s`, which is false on the cut. Every stated theorem and every Lean statement survived the computed pass. There are six small corrections and one format note, none blocking. None of the five cited books could be read legally, so no source locator was checked against its text; that, the licence of the reused formalization and the scope are left to the human reviewers.

## R01 (P2) — The route of 1.5 ends with a step that is false when `μ` charges `[0, ε]`, for instance `μ = δ₀`

An implementer who follows the route cannot prove the theorem for the measures it is about. The route says (lines 230–232) that Tonelli turns the Taylor series at `−ε` "into `∫ (x − ε)⁻¹ dμ(x)` over `x > ε`, which must then be finite", and that these integrals "are unbounded as `ε → 0+`, a contradiction".

The series at `−ε` is `∑ₙ (1 + ε)ⁿ ∫ (1 + x)^{−n−1} dμ`, and Tonelli gives `∫ ∑ₙ (1 + ε)ⁿ (1 + x)^{−n−1} dμ(x)` over all of `[0, ∞)`. The inner sum is `(x − ε)⁻¹` for `x > ε` and `+∞` for `x ≤ ε`. For `μ = δ₀` (the first Check of 1.5) the series is `∑ (1 + ε)ⁿ = ∞`, while `∫_{x>ε} (x − ε)⁻¹ dδ₀ = 0` for every `ε > 0`: the integrals are not unbounded, and the stated contradiction does not arise. For Lebesgue measure on `[0, 1]` each integral is already `+∞`.

The smallest repair replaces the last two sentences: Tonelli gives `∫ ∑ₙ (1 + ε)ⁿ (1 + x)^{−n−1} dμ(x)`, whose integrand is `+∞` on `[0, ε]`; convergence of the series therefore forces `μ([0, ε]) = 0`, contradicting `μ([0, ε')) > 0` for `ε' ≤ ε`. The headline itself is true (checked independently: an analytic continuation across `0` kills the jump on `(−r, 0)` and the residue at `0`).

## R02 (P2) — The Check "`StieltjesConvergent`, `f = 1`, `ρ = 1`: false at every `s`" is false on the cut

In 1.1 (lines 127–128) the Check gives the reason "the truncations `log((s + R)/s)` diverge", which holds only on the cut plane. At `s = −1/2` the integrand `(t − 1/2)⁻¹` is not interval integrable on `[0, R]` for `R > 1/2`, every such truncation is the junk value `0`, `f = 1` is locally integrable, and so `HasStieltjesTransform 1 1 (−1/2) 0` holds: the integral "converges". This is the phenomenon the negative control of 1.2 (lines 160–163) exhibits for `1_{[0,1]}`, so the two Checks contradict each other. Write "false at every `s` of the cut plane", as the Check before it does.

## C01 — The converse in 2.1 says the right side is the transform "on the cut plane", but the right side exists only on a half-plane

Line 263–264: for `f(t) = e^{−t}` the inner transform is `1/(1 + x)` and `∫ e^{−sx}/(1 + x) dx` diverges for `Re s < 0`. Say that the right side converges for `s > 0` (or `Re s > 0`) and equals the transform there, which then continues to the cut plane by 1.3.

## C02 — The second use of Landau's lemma in the route of 4.2 does not get its second-derivative bound from `t f(t) ≥ −K` alone

Line 503–505: with `F(u) = ∫₀^u w ψ(w) dw`, `F″(u) = ∫ e^{−ut} t f(t) (1 − ut) dt`, and the factor `1 − ut` changes sign, so `t f(t) ≥ −K` gives no one-sided bound directly. The bound `F″ ≥ −C/u` does hold, but through `H(u) = ψ(u) + K/u`, the Laplace transform of `t f(t) + K ≥ 0`: the Karamata step gives `H(u) = O(1/u)`, and convexity of `H` then gives `−u H′(u) = O(1/u)`. Either add that sentence, or skip Landau here: `H` is decreasing and `∫₀^u w H(w) dw ∼ K u`, so comparing on `[u, λu]` and letting `λ → 1` gives `u H(u) → K`, that is `ψ(u) = o(1/u)`. I checked the conclusion this second way.

## C03 — The *Needs* line of 1.5 points at a file that has no iterated derivatives

Line 235–236 names "the iterated derivatives of `TauCeti/Analysis/CompletelyMonotone/Stieltjes/Holomorphic.lean`". At the pin that file has `hasDerivAt_stieltjesExtension`, `differentiableOn_stieltjesExtension` and `analyticOnNhd_stieltjesExtension` and no `iteratedDeriv` statement. The iterated derivative is `TauCeti.iteratedDeriv_integral_inv_add` in `TauCeti/Analysis/CompletelyMonotone/Stieltjes/CompletelyMonotone.lean`, for real `t > 0`, which is what the route needs at `1`. Name it.

## C04 — The route of 5.1 takes the real case from AsymptoticExpansions §9.1 although the pinned Tau Ceti proves it in the module the route already names

`Complex.integral_cpow_mul_add_cpow` in `TauCeti/Analysis/SpecialFunctions/Beta/Complex.lean` is DLMF 2.6.4 for complex exponents and real `x > 0`, and `Complex.integral_cpow_neg_mul_inv_add` there is the order-1 case on the slit plane (the route describes the latter without its name). Naming both, in the route and under *From Tau Ceti*, tells an implementer that only the continuation in `z` and the bridge of 1.1 remain.

## C05 — The route of 5.3 calls the two integrals "the Fourier transforms of the even and odd parts of `1/(u² + z)`"

Line 605–606: `1/(u² + z)` is even, so its odd part is `0`. The integrals are the sine transform of `u/(u² + z)` and the cosine transform of `1/(u² + z)`.

## C06 — `HasStieltjesTransform.stieltjesTransform_eq` is proved in one term and asks an implementer for nothing

It is `h.2.limUnder_eq`. The README already says it is to be moved as it stands; marking it in its docstring as a sanity check of the definition (the limit and `limUnder` agree) would say why it is in an acceptance test.

## N01 — A docstring names a declaration that is not in the file

The copied docstring of `hilbertTruncated` cites `integrableOn_inv_sub_smul_of_memLp`, which belongs to HilbertTransformOnTheLine and is declared nowhere here; say whose it is, or drop the name from the copy's note.

## Questions for the author

- Widder's Definition 9 (p. 345): is the operator printed there in the form `(−t)^{k−1}/(k!(k−2)!) · [t^k F(t)]^{(2k−1)}`, or in the form with `[x^{2k−1} F^{(k−1)}(x)]^{(k)}`? I could not read the book; the README's form is self-consistent (kernel and mass computed below), so only the attribution is in question.
- Widder's Theorem 4c (p. 335): does it assume convergence of `∫₀^∞ f`, as the converse of 2.1 states, or a weaker condition on the inner Laplace transform? Under the stated hypothesis the converse is 1.4 followed by the conditional form, as the Lean docstring says, and adds nothing to it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 definitions and Checks | `f=1, ρ=2, s=2`; `sin √t, s=1`; `cos, s=1`; `e^{−t}`; `f=1/t`; `f=1, ρ=1, s=−1/2` | `1/2 − 1/(2+R) → 1/2`; `π/e = 1.155727`; `−Ci(1)cos1 − si(1)sin1 = 0.343378`; `eE₁(1)=0.596347`; junk `0`; truncations `0` for `R>1/2` | all but one Check true | R02 |
| 1.2 convergence from one point | general real `ρ`; `s₀=−1/2`, `f=1_{[0,1]}` | `φ′ = ρ(s−s₀)(s₀+t)^{ρ−1}(s+t)^{−ρ−1} = O(t⁻²)`; junk limit `0` vs `log((s+1)/s)` | true for every real `ρ` | none |
| 1.3 derivatives | `k=0`; `k=1`, `f ≥ 0` | empty product `1`, order `ρ+0`; `d/ds (s+t)^{−ρ} = −ρ(s+t)^{−ρ−1}` | sign and Pochhammer factor right | none |
| 1.4 growth | `f=1, ρ=2`; `α′=1/log(u+2)`, `ρ=1`, `s=2` | `α=t=o(t²)`; truncation `log log 102 − log log 2 = 1.8980` at `R=100` | true; control diverges | none |
| 1.5 singularity | `δ₀`; Lebesgue on `[0,1]`; Lebesgue on `[1,2]` | `1/z`; series at `−ε` is `∑(1+ε)ⁿ=∞` while `∫_{x>ε}=0`; `log 3 = 1.098612` at `−1/2` | headline true, route false | R01, C03 |
| 2.1 absolute and conditional forms | `e^{−t}, ρ=2, s=1`; `sin, s=1`; `f=1, ρ=1`; `e^{−t}`, `Re s<0` | `1 − eE₁(1) = 0.403653` both sides; `0.62145`; inner `1/x`, outer diverges; `∫e^{−sx}/(1+x)` diverges | headlines true | C01 |
| 2.2 uniqueness | `1_{[0,1]} − c·1_{[1,2]}`, `c=log2/log(3/2)` | `c=1.709511`; `S f(1)=0`; `S f(2)=0.405465−0.491796=−0.086331` | true | none |
| 3.1 jump | kernel identity; `sin √t`, `x=1` | `(2πi)⁻¹[1/(t−x−iη) − 1/(t−x+iη)] = π⁻¹η/((t−x)²+η²)`; `π(eⁱ−e⁻ⁱ)/(2πi)=sin 1` | sign and factor right | none |
| 3.2 Hilbert boundary value | kernel identity; `1/(t²+4)`, `x=1`; `1_{[0,1]}` off support | mean `= π⁻¹∫f(t)(x−t)/((x−t)²+ε²)`; p.v. `(π/4−log2)/(5π)=0.0058729` both ways; `∫₀^∞ψ = ½log2 − ½log2 = 0`; `log 2` | true | none |
| 3.3 Widder operator | `F=1/(x+a)`, `a=2,k=3,t=1.3`; mass; `1_{[0,1]}`, `t=1/2`, `k=2`; `(k−1)!` variant | `(−1)^{k−1}∂^{2k−1}[t^k/(t+u)] = (2k−1)!u^k/(t+u)^{2k}`; `0.20937`; `B(k+1,k−1)=k!(k−2)!/(2k−1)!`; `1.5×0.197531=0.296296`; mass `1/(k−1)` | true | none |
| 4.1 Abelian theorem | `α=Act^{ρ−γ}`; `t^{β−1}`, `β=.4,ρ=1.5,γ=1.1`; `1+cos log t`, `ρ=2,γ=1`; `γ=ρ` | `ρAc·B(ρ−γ+1,γ)s^{−γ}=As^{−γ}`; `c=1.04991`, `1/(βc)=2.38116=Γ(.4)Γ(1.1)/Γ(1.5)`; `1/√2` vs `Γ(1+i)Γ(1−i)=π/sinh π=0.27203`; `c=1` | true, both ends | none |
| 4.2 Tauberian theorem and its lemmas | `G=s²Sf`; Landau with `[x,x(1±δ)]`; `sin t/t`, `s=10`; `cos`, `s=10`; `K<0` | `G″=∫2t²f/(s+t)³ ≥ −K/s`; `G′−sS=∫f·st/(s+t)²`; `π/2−0.098191=1.47260`; `10·0.0094885=0.094885`; hypothesis void | true | C02 |
| 4.3 moment expansion | `e^{−t}`, `n=2,1`, `x=5`; `n=0`; `z=−1+0.01i` | `0.1704222−0.16=0.0104222 ≤ 0.016`; `−0.0295778`, `≤0.04`; `‖Sf(x)‖≤C/x`; `|log(0.01i/z)|=4.8625 > 0.99995` | true | none |
| 5.1 powers, `1/(t+a)` | `β=1/2,ρ=1,z=1`; `z=a`; `β=ρ` | `B(1/2,1/2)=π`; limit `1/a`; `Γ(ρ−β)` pole | true | C04 |
| 5.2 `1/(t²+a²)` | partial fractions; `z=ia`, `a=2` | `(t²+a²)+(z−t)(z+t)=z²+a²`; limit `(π/4+i/2)/(4i)=0.125−0.19635i` | true | none |
| 5.3 oscillatory pairs | `t=u²`; `k=1,z=1` | `2∫u sin(ku)/(u²+z)=πe^{−k√z}`; `2∫cos(ku)/(u²+z)=πe^{−k√z}/√z`; `π/e` | true | C05 |
| 5.4 exponentials | `w=a(z+t)` against the pinned definition of `Complex.upperIncompleteGamma` | `∫e^{−at}(z+t)^{−ρ}dt = a^{ρ−1}e^{az}Γ(1−ρ,az)`; `ρ=1`: `e^{az}E₁(az)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1, 2.2 | LaplaceTransformConditionalConvergenceAndAbscissae §1.1 | yes, at its open head | yes | the three definitions agree character for character with the copies |
| 2.1 | LaplaceTransformConditionalConvergenceAndAbscissae §1.2 | yes | yes | representation through the bounded primitive, `Re s > Re s₀` |
| 2.1 | LaplaceTransformConditionalConvergenceAndAbscissae §1.4 | yes | yes | `α = o(t)` gives `σ_c ≤ 0` in both cases of the section |
| 2.1, 2.2 | LaplaceTransformConditionalConvergenceAndAbscissae §1.5 | yes | yes | holomorphy on `Re s > σ_c`, hence continuity on `(0, ∞)` |
| 2.2 | LaplaceTransformConditionalConvergenceAndAbscissae §4.1 | yes | yes | prose uniqueness corollary, `f : ℝ → ℂ`, agreement on a half-plane |
| 2.1 | AsymptoticExpansions §4.1 | yes, on main | yes | `Re s > 0`, `Re z > 0` |
| 5.1 | AsymptoticExpansions §9.1 | yes, on main | yes | real `x > 0`, complex exponents |
| Conventions, 3.2 | HilbertTransformOnTheLine §1.1 | yes, at its open head | yes | two definitions, copied with `ℝ` replaced by the underlying real structure |
| 4.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, on main | yes | headline at `s ↓ 0` and the prose target at the origin; both measures are nonnegative with integrable kernel |

- Source locators checked against the text: 0 of the sampled 15 targets (no cited book is legally readable); every sampled statement was instead recomputed, as in the table.
- Library declarations opened at the pin: `TauCeti.stieltjesExtension`, `TauCeti.stieltjesWeight`, `TauCeti.hasDerivAt_stieltjesExtension`, `TauCeti.analyticOnNhd_stieltjesExtension` (`TauCeti/Analysis/CompletelyMonotone/Stieltjes/Holomorphic.lean`, `Basic.lean`), `TauCeti.iteratedDeriv_integral_inv_add`, `Complex.upperIncompleteGamma`, `Complex.integral_cpow_mul_add_cpow`, `integral_Ioi_inv_mul_inv_add`, the Fatou module, `expIntegralE_one`, Mathlib `MeasureTheory.resolventTransform`.
- Cross-roadmap citations resolved: 9 supplier citations (table above) and 8 scope citations by heading (AsymptoticExpansions §9.2, MellinTransformOnWeightedSpaces §§5.1–5.2, AbelianAndTauberianTheoremsForLaplaceIntegrals §3.5, HilbertTransformOnTheLine §2.1, HankelFormsAndRealMomentProblems §3.1, FreeProbability §5.3, RandomMatrices §3.1, OperatorMonotoneFunctionsAndMatrixMeans §4.3).
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. The two open suppliers are new roadmap folders and are named in the description.
- Elaboration: the file elaborates with `sorry` the only warning (the worker's targeted build); the elaborated types of all 31 declarations were compared with the README statements. The ten flagged binders are `[CompleteSpace E]` on definitions and on the proved lemma, none of which needs it; every `sorry`'d theorem keeps it. Nothing changed.
- One-tactic probe (`simp`, `rfl`, `exact?`) on a scratch copy: 0 of 21 `sorry`'d theorems closed.
- Headlines: all 22 named headlines are in `Suggested.lean`; the nine prose corollaries are listed in its docstring.
- Downstream use: the improper transform and its convergence (Summary), 4 clauses: locally integrable `f` → `HasStieltjesTransform`; principal power on the cut plane → Mathlib `Complex.slitPlane`; convergence from one point → 1.2; value → `stieltjesTransform`, 1.1.
- Downstream use: jump inversion (Summary; the function form of the formula the README's spectral consumers use), 4 clauses: convergence at one point → 1.2; one-sided limits at `x > 0` → hypotheses of 3.1; boundary values → 1.3; limit `(a+b)/2` → 3.1.
- Downstream use: the Hilbert transform as boundary value (named for ConjugateFunctionAndFiniteHilbertTransform), 5 clauses: principal value → HilbertTransformOnTheLine §1.1; support in `[0, ∞)` and integrability of `f(t)/(1+t)` → hypotheses of 3.2; Lebesgue point → Conventions; boundary mean → 1.1 bridge; the iff → 3.2.

Overlap check: read AbelianAndTauberianTheoremsForLaplaceIntegrals, LaplaceTransformConditionalConvergenceAndAbscissae, ConjugateFunctionAndFiniteHilbertTransform, InfinitelyDivisibleLawsAndTriangularArrays (and, outside the lists, MellinTransformOnWeightedSpaces and AsymptoticExpansions); nothing shared. FourierCosineSineAndHankelTransforms, FractionalIntegralsAndAbelIntegralEquations, SpecialFunctionsHypergeometric and SpecialFunctionsEiLiErfIncompleteGamma were searched for the transform, its kernel and the pairs of Layer 5, not read in full: no statement of them found (the last defines the incomplete Gamma function that 5.4 consumes through Tau Ceti). Landau's lemma is a prose target here only (the Tauberian roadmap uses it inside a route, at exponent `0`); the measure-form transform is Tau Ceti's; the Mellin form of the Stieltjes–Hilbert relation is MellinTransformOnWeightedSpaces §§5.1–5.2. Ownership against the 30 open pull requests whose files were given was checked by search of all open heads.

Source independence: 0 passages compared with 0 sources (none of Widder, Zayed, King, Debnath–Bhatta is legally readable); largest share Widder, 47 of 82 source mentions; contents compared with Widder: not possible. From the README's own locators, 1.2, 1.4, 2.1, 2.2, 1.5, 3.1, 3.3 draw on Widder VIII §§2, 3, 4, 5, 6, 7, 9; the layers regroup them (§6 into Layer 1, King's and Zayed's material interleaved, Chapter V in Layer 4), and the order 1.2 → 1.4 → 2.1 → 2.2 is forced by the *Needs* lines.

Research link: classical theory of Widder (1946, Chapters V and VIII) with the Hardy–Littlewood Tauberian theorem, and King (2009) for the Hilbert relation; the README's consumers are ConjugateFunctionAndFiniteHilbertTransform and, through Tau Ceti's measure form, FreeProbability §5.3 and RandomMatrices §3.1. No research article is named. Rests on the README.

## Not verifiable

- Widder, *The Laplace Transform* (all locators of 1.1–1.5, 2.1, 2.2, 3.1, 3.3, 4.1, 4.2): no legal copy found by the sources service; not in the cache.
- Zayed, *Handbook of Function and Generalized Function Transformations* (1.1–1.3, 1.5, 2.1, 2.2, 3.1, 3.3, 4.1, 4.2): no legal copy found.
- King, *Hilbert Transforms*, vol. 1 (3.2, 4.3, 5.2): the DOI resolves to the publisher's paywalled page.
- Debnath–Bhatta, *Integral Transforms and Their Applications* (2.1, 3.1, 3.3, 4.3, Layer 5): the publisher's paywalled page only.
- The two misprints the README reports in Debnath–Bhatta, (9.7.7) and (9.11.4), could not be confirmed in the book; the corrected formulas the README states were recomputed and are right.

## Source issues

- none

## For the human reviewers

- **Not tested.** Widder's book carries the largest share of the locators (47 of 82 source mentions) and could not be read: neither the wording nor the arrangement was compared with it, nor with the other three books.
- **Licence.** `Suggested.lean` and the README's "Prior formalization" section follow the author's own lean-SFIT and lean-DLMF (stated Apache 2.0, commits `33d8c89`, `6f46232b`); the docstring of `hilbertTruncated` says its form is that of `SFIT.Hilbert.Basic.PrincipalValue`.
- **Scope.** All sources are textbooks, a handbook and tables (1946–2015); the README names no research article and its consumers are other roadmaps of the same family. The subject is classical analysis with a refereed literature.
