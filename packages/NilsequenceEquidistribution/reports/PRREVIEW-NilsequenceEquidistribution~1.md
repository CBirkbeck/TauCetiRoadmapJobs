# Review of NilsequenceEquidistribution (pull request #3272 at 157ad9b)
**Verdict:** needs changes

**Summary.** Changes are needed, for three findings. Twelve supplier sections cited on the `*Needs:*` lines are lost because they stand in bare lists; the Lean form of 4.1 claims a Mal'cev presentation of efficient complexity on the output subgroup, which no section states or plans; and the Summary states the factorisation theorem without the side-length hypothesis that 4.3 rightly adds for `ℓ ≥ 2`. The sampled statements agree with Green–Tao, Leng and Leng–Sah–Sawhney at their locators, and the counterexamples the README gives were recomputed. There are three small corrections and two format notes, none blocking, and three points for the human reviewers.

## R01 (P2) — Twelve supplier sections cited on the `*Needs:*` lines are not read as needs, because they stand in bare lists after the roadmap's name

The project schedules work from these lines, so a lost citation is a lost supplier edge: 2.2, for instance, could be scheduled before the rational points of NilmanifoldsAndNilsequences 4.3 exist, and nothing reports it.

The content repository's reader of `*Needs:*` lines, run on this README beside current main and the two open suppliers, records for 2.2 (line 371, `NilmanifoldsAndNilsequences 3.2, 4.1, 4.3`) only NilmanifoldsAndNilsequences 3.2. In all it drops: NilmanifoldsAndNilsequences 4.1 and 4.3 in 2.2; NilmanifoldsAndNilsequences 4.3 and NilpotentLieHeightsAndFiltrations 2.3 in 2.3 (line 399); NilmanifoldsAndNilsequences 2.5 and 4.2 in 2.4 (line 431); NilmanifoldsAndNilsequences 4.1 in 2.5 (line 459); PolynomialOrbitsAndCubeGroups 4.1 and NilmanifoldsAndNilsequences 2.4 in 2.6 (line 488); NilmanifoldsAndNilsequences 4.3 in 4.3 (line 650); NilmanifoldsAndNilsequences 2.1 and 2.5 in 4.5 (line 684). Each dropped id is also the number of a section of this roadmap.

Write each list with the roadmap's full name and a sign: `NilmanifoldsAndNilsequences §§3.2, 4.1 and 4.3`; `NilmanifoldsAndNilsequences §§2.2 and 4.3; NilpotentLieHeightsAndFiltrations §§1.2 and 2.3`; `PolynomialOrbitsAndCubeGroups §§0.4 and 4.1`; and so on for the seven lines. The single citations (`PolynomialOrbitsAndCubeGroups 5.1`) and the range `2.1–2.2` are read correctly as they stand; giving them the sign as well would keep them safe if sections are added.

## R02 (P2) — The Lean form of 4.1 asserts a Mal'cev presentation of efficient complexity on the output subgroup, which no section of the README states or plans

An implementer of `exists_factorization_of_verticalFrequency` must produce a presentation `PH` of `H` with `IsRationalSubgroup P PH ⌈(M/δ)^(C d^E)⌉₊`, the constants `C`, `E` chosen before `d`. The README's 4.1 gives less: `H` is `(M/δ)^{C d^E}`-rational in the sense of Convention 7 (heights of a basis of the Lie algebra). The only bridge from that notion to a presentation is the sentence of Convention 7 (line 120) citing NilmanifoldsAndNilsequences 2.2 for complexity `C (MQ)^E`, and by Convention 4 those constants depend on `d`. NilmanifoldsAndNilsequences 2.2 and 2.3 at the open head indeed state their bounds as `C M^E` with `C`, `E` depending on `d` and `s`. So the Lean conclusion is stronger than the README's, and the step it needs has no provider. The same step is used silently in 2.5, where factorisation lemma I asserts that `⋂_j ker η_j` has complexity at most `(ML)^{C d^E}`, and in the hypothesis `IsRationalSubgroup P PT M` on `T`.

The statement needed is true and sourced: Leng, Lemmas B.11 and B.12 (with B.1 for the product polynomials) give an adapted Mal'cev basis of a `Q`-rational subgroup whose elements are `Q^{O(d^{O(1)})}`-rational combinations of the ambient basis. The smallest repair is one more bullet in 2.3: a `Q`-rational subgroup of a presentation of complexity at most `M` carries a Mal'cev presentation with lattice `Γ ∩ G′`, filtration `G_• ∩ G′`, and complexity and basis coordinates at most `(MQ)^{C d^E}`, and conversely; then say in Convention 7 that this, and not the bound of NilmanifoldsAndNilsequences 2.2, is what `IsRationalSubgroup` records in the efficient statements. Convention 7 would also be clearer if it said what "the Mal'cev basis" of a presentation is, since NilmanifoldsAndNilsequences 2.4 notes that a presentation need not come from coordinates of the second kind.

## R03 (P2) — The Summary states the factorisation theorem for every polynomial sequence, but for `ℓ ≥ 2` it fails on boxes with a short side

The fourth headline bullet (line 30) reads "Every polynomial sequence factors as `g = ε g′ γ`, where `ε` is smooth, `γ` is rational and periodic, and `g′` is totally `M^{−A}`-equidistributed in a rational sub-nilmanifold", after an opening that lets `n` run over a box `[N₁] × ⋯ × [N_ℓ]`. Section 4.3 assumes `min_i N_i ≥ C M₀^E` when `ℓ ≥ 2`, and that hypothesis cannot be dropped.

On the circle of degree 2 take `g(n) = √2 n₁ n₂`, `N⃗ = (2, N)`, `M₀ = 2`, `A = 5`, and `N` large against the bound `C M₀^E` on `M`. The subgroup `G′` is `ℝ` or `0`. If `G′ = ℝ`, then on `{0} × P₂`, with `P₂` of difference 1 and length `⌈N/M⁵⌉`, `g = 0`, `γ` takes at most `M` values and `ε` moves by at most `M^{−4}`, so the values of `g′` lie in at most `M` arcs of total length `M^{−3}`; the distance to that set has Lipschitz norm at most `3/2` and integral at least `9/(64M)`, which exceeds `(3/2) M^{−5}`. If `G′ = 0`, then `√2 n₂ = ε(1, n₂) + γ(1, n₂)` gives `‖q√2‖ ≤ M²/N` for some `q ≤ M`, against `‖q√2‖ ≥ 1/(3q)`. The erratum of Green and Tao gives the same kind of example for their Theorem 8.6.

Add the hypothesis to the bullet: "for `ℓ = 1`, or when every side is at least `C M₀^E`". The third bullet would likewise be exact with the hypothesis `N ≥ (M/δ)^{C d^E}` of 4.1; I did not find an instance where that one fails.

## C01 — The route of 0.5 yields lags of all signs, while the statement counts shifts in `[N⃗]`

The route (line 241) takes the finite lag inequality of PolynomialOrbitsAndCubeGroups 5.1 "with lags in a box" and then counts. That inequality bounds the squared average by a sum over differences `h − h′` with `h, h′ ∈ [0, H)^ℓ`, which PolynomialOrbitsAndCubeGroups 5.1 itself describes as lags in `(−H, H)^ℓ` in all sign orthants. For `ℓ ≥ 2` a lag with coordinates of mixed sign is not conjugate to one in `[N⃗]`, so the counting step does not give the stated conclusion.

The statement is true. Average over a chain of translates `x₀ < x₁ < ⋯ < x_m` with `m ≥ 4/δ²`, each `x_j − x_{j−1}` uniform in a box of sides `ηN_i/m`: Cauchy–Schwarz gives `Σ_{j>k} |c(x_j − x_k)| ≥ m²δ²|N⃗|/8`, where `c(h) = Σ_n b(n+h) conj b(n)`, and every `x_j − x_k` with `j > k` lies in `[N⃗]` with density at most `m^ℓ` times uniform. A sentence saying that the translates are taken along such a chain would make the route match the statement.

## C02 — The sentence of 2.1 on quotients cites a lemma for the opposite operation and states no bound

"Equidistribution passes to quotients by rational normal subgroups, with the Lipschitz norm of the descended function controlled as in LSS, Lemma 3.10" (line 326). To pass equidistribution from `G/Γ` to the quotient one pulls a Lipschitz function on the quotient back to `G/Γ`; LSS, Lemma 3.10 bounds the descent of an `H`-invariant function, for central `H` only. As written the target has no stated loss in `δ`. State it: if `(g(n)Γ)` is `δ`-equidistributed then its image is `K δ`-equidistributed, with `K` the Lipschitz constant of the projection, and say which bound on `K` is meant (efficient, or `C M^E`).

## C03 — One sentence of the description reverses the one-parameter and multiparameter cases

"The multiparameter forms of 3.2 and 4.3 keep a smallness alternative that Green–Tao state only for one parameter." Green and Tao's one-parameter Theorems 1.16, 1.19 and 2.9 have no such alternative; the 2015 note at Theorem 8.6 and the erratum add it for several parameters. The head agrees: in 3.2 the alternative is absorbed when `ℓ = 1`, and 4.3 assumes long sides only when `ℓ ≥ 2`. Text that would be right: "The multiparameter forms of 3.2 and 4.3 exclude short sides, as the erratum requires; for one parameter no such condition is needed."

## N01 — `fourierCoeff` in the needs of 0.3 is the circle's coefficient

On `T^m` the declaration is `UnitAddTorus.mFourierCoeff` (Mathlib/Analysis/Fourier/AddCircleMulti.lean); the same name stands in the Mathlib contract.

## N02 — The description's line for Layer 0 leaves out 0.5

The counting form of van der Corput on boxes is a section of Layer 0 and is not in the list.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 norms and representation change | `n²/2`; `binom(n,2)` | `α₁ = 1/2`, `α₂ ≡ 0`, norm `N/2`; `β₂ = 1/2`, `β₁ = −1/2`: `q = 1` fails, `q = 2` gives 0 | Checks true | none |
| 0.1 slow variation (Lean) | `N_i = 0`; general `n` | box empty; each of `(s+1)^ℓ` terms is at most `‖p‖/N_i` | holds | none |
| 0.2 recurrence | `N = 1`, `ε = 0`, `p = α₁n`; `N = 2`, `δ = 1/2` | hypothesis holds at `n = 0`; conclusion forces `‖qα₁‖ = 0` | lower bound needed, present | none |
| 0.2 many shifts | `N⃗ = (1,N)`, `Q = √2 n₁n₂` | norm `‖√2h₂‖ ≤ 1/2`; `‖q√2‖ ≥ 1/(3q)`: `.414 ≥ .333`, `.0294 ≥ .0278` at `q = 1, 12` | lower bound needed, present | none |
| 0.3 Fourier approximation | `f = c·e(x)`; `m = 1` | sum at least `|c|(1 − 3(1+2π)δ)`; Leng's `(CL/δ)³ < L` when `L² < δ³/C³`; `(2K+1)^m ≤ (C/δ)^{3m²}` | README form holds | none |
| 0.4 Weyl on tori | `p = n/2`, `F = cos 4πx`; `m = 0`; `ℓ = 0` | average of `e(n/2)` at most `1/N`; average of `F` is 1, integral 0; `k = 2` norm 0, `k = 1` norm `N/2`; `δ(A+L) < 0` impossible | holds | none |
| 0.5 lag counting | `N⃗ = (1)`, `b = 1`; chain of `m ≥ 4/δ²` translates | `h = 0` gives 1; `Σ_{j>k}|c(x_j − x_k)| ≥ m²δ²|N⃗|/8` | statement true; route gives all signs | C01 |
| 1.2 refined bracket lemma | `d = 0`; `d = 1, a = 1, α = 0`; `d = 1, a = 0` | `0⁰ = 1`, `r = 0`; `η₁ = 1`, `‖η₁α‖ = 0`; `w₁ = 1`, `|w₁a| = 0` | holds; matches Leng 3.1 | none |
| 2.1 equidistribution | circle, `g = 1`, `F = 1/2 − ‖x‖` | `‖F‖_Lip = 3/2`, `F(0) − ∫F = 1/4 = (1/6)(3/2)` | Check true | C02 |
| 2.2 smooth, rational | `n/N`; `n/2`; LSS against GT | steps `1/N`; step `1/2 > 1/(4N)`; `d(ε(n),1) ≤ K + ℓK` | holds | none |
| 2.3 rational conjugates | Heisenberg, `τ = exp(nY)` | `X ↦ X ∓ nZ`; heights `h` of `a/b` and `na/b` force `n ≤ h²` | bound on `ψ(τ)` needed, present | R02 |
| 2.4 basepoint | `g = 0.7 + 0.9n` | `g₁ = 0.9n`, `g̃ = −0.1n`; with parts of `g`: `[1.6] = 2`, `−1.1n` | Check true | none |
| 2.5 factorisations | LSS B.1, B.2; Leng A.1, A.2 | hypotheses and conclusions agree at the locators | holds | none |
| 2.6 derivative sequences | Leng §4.1 | bracket terms `Σ_i n_i η₂([g(e_i),{g_lin(h)}])`, `Σ_{i<j} h_i n_j η₂([g(e_i),g(e_j)])` agree | holds | none |
| 3.1 Leng's theorem | `t = 1` circle; class below `t`; `d = 0`; `N_i = 0` | `‖α‖ ≤ 1/(2δN)`, norm at most `1/(2δ)`; `ξ(1) = 2ξ(1)` contradicts `ξ ≠ 0`; average `0 < δ` | holds | none |
| 3.2 quantitative Leibman | `d = 0`; `ℓ = 1`, small `N`; circle, `F = e` | discrepancy 0; first coordinate has size 1, norm at most `N^s/2`; `15/δ ≤ δ⁻⁵` | holds | none |
| 4.1 central frequency | `T` one-dimensional; `ξ` not assumed continuous in Lean | `ξ` injective on `T`, so `H ∩ T = 1`; `e∘ξ = F(ux₀)/F(x₀)` continuous, additive `ℝ^k → ℤ` is 0 | holds | R02 |
| 4.2 poorly distributed | `ℓ = 1`; `d = 0` | sub-box side at least `δN`, alternative absorbed; vacuous | holds | none |
| 4.3 factorisation | `ℓ = 2`, `N⃗ = (2,N)`, `g = √2 n₁n₂`, `A = 5` | `G′ = ℝ`: `9/(64M) > (3/2)M⁻⁵`; `G′ = 0`: `‖q√2‖ ≤ M²/N` against `1/(3M)` | hypothesis needed; in 4.3, not in Summary | R03 |
| 4.4 Ratner-type | `N = 1` | one point, `G′` trivial, `x = g(1)` | holds | none |
| `*Needs:*` lines | the content repository's reader on this README | 12 cited supplier sections not recorded | edges lost | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ProbabilisticAndMetricNumberTheory §2.5a | yes, main | yes: `vinogradov_lemma`, `weyl_sum_coefficients_inverse` | |
| 0.4 | ProbabilisticAndMetricNumberTheory §2.5a | yes, main | yes | |
| 0.5 | PolynomialOrbitsAndCubeGroups 5.1 | yes, open head | yes: finite lag inequality on `ℤ^m` | lags of all signs, C01 |
| 0.5 | ProbabilisticAndMetricNumberTheory §2.5a | yes, main | yes: `weyl_sum_lag_count` | |
| 1.1 | SuccessiveMinima Layer 2 | yes, main | yes: lower inequality, its 2.1 | |
| 1.1 | AlmostPeriodicityAndBohrSets 3.1 | yes, main | yes: covering lemma for measures | pairs `(B, A)`, `(−B, A)` checked |
| 2.1 | PolynomialOrbitsAndCubeGroups 2.1–2.2 | yes, open head | yes | |
| 2.1 | NilmanifoldsAndNilsequences 2.5, 3.3, 3.4 | yes, open head | yes | |
| 2.2 | NilmanifoldsAndNilsequences 3.2, 4.1, 4.3 | yes | yes | 4.1, 4.3 not read, R01 |
| 2.3 | NilmanifoldsAndNilsequences 2.2, 4.3 | yes | yes, with constants depending on `d` | 4.3 not read, R01; R02 |
| 2.3 | NilpotentLieHeightsAndFiltrations 1.2, 2.3 | yes, main | yes: annihilators, generated subalgebras | 2.3 not read, R01 |
| 2.4 | NilmanifoldsAndNilsequences 2.4, 2.5, 4.2, 5.3 | yes | yes | 2.5, 4.2 not read, R01 |
| 2.5 | NilmanifoldsAndNilsequences 0.5, 4.1 | yes | yes | 4.1 not read, R01 |
| 2.5 | NilpotentLieHeightsAndFiltrations 1.1 | yes, main | yes: Cramer | |
| 2.5 | PolynomialOrbitsAndCubeGroups 3.2 | yes | yes: level characters | |
| 2.6 | PolynomialOrbitsAndCubeGroups 0.4, 4.1 | yes | yes | 4.1 not read, R01 |
| 2.6 | NilmanifoldsAndNilsequences 0.3, 2.4 | yes | yes | 2.4 not read, R01 |
| 4.3 | NilmanifoldsAndNilsequences 2.2, 4.3 | yes | yes | 4.3 not read, R01 |
| 4.4 | PolynomialOrbitsAndCubeGroups 2.3 | yes | yes: Haar measure of translates | |
| 4.5 | NilmanifoldsAndNilsequences 0.2, 2.1, 2.5 | yes | yes | 2.1, 2.5 not read, R01 |

- Source locators checked against the text: 82 (GT 33, Leng 28, LSS 20, GT-E 1).
- Library declarations opened at the pins: `ZLattice.successiveMin`, `ZLattice.exists_linearIndependent_gauge_eq_successiveMin` (TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean), `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean), `TauCeti.binomialPolynomialBasis`, and Mathlib's `Ring.choose`, `UnitAddTorus.mFourier`, `fourierCoeff`, `MeasureTheory.convolution`, `ConvexBody`, `Fintype.piFinset`, `Height.mulHeight₁`.
- Cross-roadmap citations resolved: 37 section citations in six roadmaps (four on main, NilmanifoldsAndNilsequences and PolynomialOrbitsAndCubeGroups at their open heads); 27 supplier Lean names found; the prototype of `MalcevPresentation` agrees with the supplier's field for field.
- Dependency check: `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: unavailable in the pull request's checkout. The content repository's script, run on a copy of current main with this folder and the two open suppliers added, prints 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED.
- Elaboration of `Suggested.lean` at the pins: exit 0, ten `sorry` warnings, all on theorems. One-tactic probe on a scratch copy (`simp`, `rfl`, `trivial`): all ten remain open.
- The elaborated types of the 39 declarations were compared with the README; no needed binder is lost (`SmoothNormLE` does not use the topology).
- Filed text: none found.

Downstream use: Leng's theorem 3.1 (Summary; GowersInverseTheorem's needs), 9 clauses: presentation and complexity → NilmanifoldsAndNilsequences 2.4; step and `G_(t)` → Mathlib `Subgroup.lowerCentralSeries`; polynomial `g` → NilmanifoldsAndNilsequences 0.2; Lipschitz `F` → NilmanifoldsAndNilsequences 3.3; frequency and its size → Convention 6; box average → Convention 2; characters and real lifts → NilmanifoldsAndNilsequences 4.4, `horizLift`; smoothness norm → 0.1; commutator → `leftNormedComm`.
Downstream use: factorisation along a central frequency 4.1 (GowersInverseTheorem's needs), 8 clauses: central rational `T` → Convention 7; frequency → Convention 6; cube average → Convention 2; polynomial factors → NilmanifoldsAndNilsequences 0.2–0.3; smooth `ε` → 2.2; rational `γ` → 2.2; `ξ(H ∩ T) = 0` → 4.1; `H` with a presentation of efficient complexity → no provider (R02).
Downstream use: factorisation theorem 4.3 (Summary), 7 clauses: complexity `M₀` → NilmanifoldsAndNilsequences 2.4; side lengths → 4.3; `G′` with presentation → Convention 7 and NilmanifoldsAndNilsequences 2.2; smooth and rational factors → 2.2; periodicity → 2.2; total equidistribution → 2.1; invariant probability of `G′/Γ′` → PolynomialOrbitsAndCubeGroups 2.1.

Overlap check: read NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, ProbabilisticAndMetricNumberTheory; nothing shared. The vertical decomposition is NilmanifoldsAndNilsequences 5.3 with constants depending on `d`, and 2.4 here is the efficient form for rational central subgroups, as both texts say.

Source independence: 82 locators and 6 further passages (the routes of 0.3, 2.4, 3.1, 4.1, 4.3 and the docstring of `exists_factorization`) compared with 4 sources, none shared beyond formulas; largest share Leng, about 27 of 76 locators; contents compared with Leng: Layer 1 alone corresponds to its §3, an order the needs of 1.2 force: independent.

Research link: 3.1 and 4.1 are the equidistribution inputs of the quasi-polynomial inverse theorem for the Gowers norms (Leng–Sah–Sawhney 2024, Theorems 5.2 and 5.4, read); 3.2 and 4.3 are Green–Tao 2012, which its introduction applies to the Möbius and nilsequences conjecture.

Scope: mainstream mathematics — Green–Tao, Ann. of Math. (2) 175 (2012) 465–540 (venue read in the erratum's abstract) carries 3.2, 4.3 and the notions; Leng (arXiv:2312.10772v5) and Leng–Sah–Sawhney (arXiv:2402.17994v3) carry 3.1 and 4.1 as preprints, counted with Green–Tao; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Tao–Vu, *Additive combinatorics*: not read; 1.1 cites it through Leng, whose statements were checked.
- The openai/math repository at `adc7f124` and the Lean development named under Provenance: not opened.
- The publication venues of Leng and of Leng–Sah–Sawhney: only the arXiv versions were read.

Automatic checks set aside as false positives: the section check, whose three lines say that ProbabilisticAndMetricNumberTheory has no §2.5a: that section is on main (its heading "2.5a Single-scale Weyl sums of polynomial phases"), the check was resolved against the pull request's merge base, which predates it, and on current main it prints no line; the check that backticked names of this roadmap are declared in its Lean file, whose four hits are declarations of NilmanifoldsAndNilsequences listed under that supplier's contract and declared in its `Suggested.lean`.

## Source issues

- **Error** in Leng at Lemma A.5, printed p. 42: the source says the coefficient sum is at most `(δ/(CL))^{−3d²}` with frequencies up to `(Cδ)^{−2d−1}`; it should be `L (C/δ)^{3d²}` with frequencies up to `(C/δ)^{3d}`, as its proof gives; affects a stated result.
- **Error** in Leng at Lemma A.11, printed p. 45: the source says the conclusion holds for all side lengths; it should assume every side at least `C δ^{−C}` (it fails for `N = 2`, `δ = 1/2`, `ε = 0`, a linear irrational phase); affects a stated result.
- **Error** in Leng at Lemma 4.2, printed p. 23: the source says the conclusion holds for all side lengths; it should assume every side at least `C ρ^{−C}` (it fails for sides `(1, N)` and `Q = √2 n₁n₂`); affects a stated result.
- **Error** in GT at Lemma 4.5: the source says the conclusion holds for every `N`; it should assume `N` at least `C δ^{−C}` (it fails for `N = 2` and a linear irrational phase as `ε → 0`); affects a stated result.
- **Error** in GT at Theorems 8.6 and 10.2 and Proposition 9.2: the source says they hold for all side lengths; it should exclude a short side when there are several parameters; affects a stated result; corrected in print at the 2015 note to Theorem 8.6 and in GT-E, §1.

## For the human reviewers

- Provenance (README, last section before the references) says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, `adc7f124`); neither was opened, so `Suggested.lean` was not compared with them.
- The efficient bounds of 3.2, 0.4 and 4.2 are derived in the roadmap from Leng's theorem; I found no source that states them with these bounds, and the description says so.
- Leng and Leng–Sah–Sawhney were read as arXiv preprints; their publication venues were not verified.
