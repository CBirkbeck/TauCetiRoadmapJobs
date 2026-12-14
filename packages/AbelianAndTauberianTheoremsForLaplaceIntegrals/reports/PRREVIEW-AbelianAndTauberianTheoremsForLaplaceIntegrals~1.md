# Review of AbelianAndTauberianTheoremsForLaplaceIntegrals (pull request #5881 at 2a09875)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: a Check of 2.1 states a false closed form (`s F(s)` for `f = sin`). Every stated theorem, its Lean signature and every other Check that I recomputed is sound, all supplier sections exist and state what is used, and the file elaborates with `sorry` as the only warning. There are four small corrections and one format note, none blocking. None of the three books cited (Doetsch, Arendt–Batty–Hieber–Neubrander, Widder) could be read legally, so no page or theorem number was checked against the text; that, and the relation of `Suggested.lean` to the author's lean-SFIT, are left to the human reviewers.

## R01 (P2) — The negative control of 2.1 gives `s F(s) = s²/(s² + 1)` for `f = sin`; the transform of `sin` is `1/(s² + 1)`, so `s F(s) = s/(s² + 1)`

A Check is what an implementer tests a statement against, and this one asserts an identity that is false. In the Checks of 2.1 (line 240): "`f = sin` has `s F(s) = s²/(s² + 1) → 0` and `F(s) → 1`". With `F(s) = ∫₀^∞ e^{−st} sin t dt = 1/(s² + 1)` (which the same sentence uses for `F(s) → 1`, and which the negative control of 4.1 writes as `1/(s² + 1)`), `s F(s) = s/(s² + 1)`; at `s = 1` the two are `1/2` and `1/2`, but at `s = 2` they are `2/5` and `4/5`. The expression `x²/(x² + 1)` is `x F(x)` for `f = cos` (the first Check of 3.1), which is where it seems to come from. The conclusion of the Check (both limits, and that `sin` has no limit and no convergent integral) is unaffected.

Smallest change: replace `s²/(s² + 1)` by `s/(s² + 1)` in that Check.

## C01 — The Conventions say "5.2 is stated for `ℂ`", but 5.2 is `E`-valued in the README and in Lean; the scalar section is 5.3

In Conventions, "Values" (line 54): "5.2 is stated for `ℂ`, where the Radon–Nikodym property holds". The norm identity of 5.2 is stated for `f` essentially bounded with no restriction, `eLpNorm_top_eq_widderNorm` takes `f : ℝ → E`, and its route (the Gamma average for `≤`, the isometry of 5.1 and Lebesgue points for `≥`) uses no Radon–Nikodym property. It is 5.3 (`r : ℝ → ℂ`) that needs it. The same sentence calls "the rest" `E`-valued although 3.6 (`g ≥ 0`) and the density statement of 3.1 (real `L¹`) are scalar. Write "5.3" for "5.2", and add 3.6 and the density statement to the scalar list if you want the list complete.

## C02 — The uniqueness step of 5.1 cites the supplier's §4.2, which is stated for scalar functions, and applies it to an `E`-valued `Φ`

The route of 5.1 ends "Uniqueness of `Φ` (the transform determines a Lipschitz `Φ`) identifies it in the isometry", and its *Needs:* line and the supplier contract give LaplaceTransformConditionalConvergenceAndAbscissae §4.2 for it. That section reads "let the improper integral of `f : ℝ → ℂ` converge at some `s₀`", so it does not cover a Banach-valued `Φ` as cited. The step is still correct: for each continuous functional `ℓ` on `E`, `ℓ ∘ (Φ − Φ′)` is a continuous scalar function with zero transform, so it vanishes by §4.2 at `h = 0`, and Hahn–Banach gives `Φ = Φ′`. Say so in the route ("applied to `ℓ ∘ Φ` for each continuous functional `ℓ`"), so that an implementer does not look for a vector-valued §4.2.

## C03 — At `ψ = π` the sector of 4.1, read with the principal argument, is the punctured plane, so that case covers only `F` single-valued around `α₀`

The statement of 4.1 (line 433) and `hasAsymptoticExpansion_atTop_of_singularity` allow `π/2 < ψ ≤ π` and ask `F` to be holomorphic on `{s ≠ α₀ : |arg(s − α₀)| ≤ ψ}`. Since `|arg| ≤ π` always, at `ψ = π` this is `ℂ ∖ {α₀}`, an open set, and a branch-point model such as `(s − α₀)^{−1/2}` (principal, as in the Conventions) is not holomorphic there; with it, an expansion with a nonzero coefficient at a non-integer `ν_n` is impossible, because `F` is continuous across the negative ray and the principal power is not. The statement stays true, and the first Check (`(s + 1)^{−1/2}`) is covered by any `ψ < π`. One sentence in 4.1 saying that branch points need `ψ < π` in this formulation (or stating the theorem for `ψ < π`) would stop a reader from expecting the two-sided cut at `ψ = π`.

## C04 — `heatKernel` is already the name of the Gauss–Weierstrass kernel in the pinned Tau Ceti, and the kernels of 6.1 and 6.2 are multiples of it that the README does not mention

Scope and ownership says every target becomes a theorem of the `TauCeti` namespace. There `TauCeti.heatKernel t x = (4πt)^{−n/2} exp(−‖x‖²/(4t))` exists (`TauCeti/Analysis/PDE/HeatKernel/Basic.lean`), with a different argument order and meaning from the `heatKernel a t = ψ_a(t)` defined here. For real `a > 0` and `n = 1`, `ψ_a(t) = (a/t) · K_t(a)` and the companion kernel of 6.2 is `(πt)^{−1/2} e^{−a²/(4t)} = 2 K_t(a)` (direct computation: `(a/t)(4πt)^{−1/2} = a/(2√π) t^{−3/2}`). Would you give the kernel of 6.1 a name that does not collide (the first-passage kernel, say) and add a Check or a line in 6.1 relating it to the library's kernel, as the README already does for the Lévy density?

## N01 — The docstring of `Suggested.lean` says each statement carries "every conclusion the README attaches to it", but 3.1's "The transform converges absolutely for `x > 0`" (line 252) is not in `tendsto_average_of_tendsto_smul_improperLaplace`, while 2.1 and 3.2 do carry their absolute-convergence conjunct. Either add the conjunct or soften the docstring.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Abelian theorem at infinity | `sin t/t`, `ν=0`; `(πt)^{−1/2}cos(1/t)`, `ν=−1/2`; `1_{[0,1]}` on `s=iy` | `s·arctan(1/s)` at `100+100i`: `1+1.67e−5 i`; at `s=2`: `2^{−1/2}e^{−2}cos 2 = −0.039824`; `1−e^{−iy}` no limit | holds; controls correct | none |
| 1.2 logarithmic Abelian | `log(1/t)`, `β=0`; `β=1/2, x=7`; `A=0` with `t^{1/2}` | `1+γ/log 10⁸ = 1.0313`; `Γ(3/2)7^{−3/2}(log 7−ψ(3/2)) = 0.09137`; `Γ(3/2)/log 10⁸ = 0.04811` | holds; Tau Ceti log moment gives the same formula | none |
| 1.3 Watson, conditional | `sin t/t`; `(1+t)^{−1}` | `Γ(2n+1)c_n = 1/(2n+1)`: series of `arctan(1/s)`; 7th term at `5+3i`: `34^{−6.5}/13 ≈ 8.5e−12`; `∑(−1)ⁿn!s^{−n−1}` diverges | holds; scale `s^{−ν−1}` comparable to `(Re s)^{−Re ν−1}` in sector | none |
| 2.1 Abelian at origin | `(1+t)^{−1/2}`; `(1+t)^{−1}` (`ν=−1`); `sin` | `√π e^s erfc√s` at `1e−6+5e−7i`: `1.7704−0.0005i`; `e^sE₁(s)` at `1e−8`: `17.84`; `sF(s)=s/(s²+1)`, README has `s²/(s²+1)` | theorem holds; one Check formula false | R01 |
| 2.1 Cesàro and final-value corollaries | `Φ(t)/t→A`, `ν=1` on `Φ` | `s²G(s)→Γ(2)A`, `F=sG` so `sF→A`; `Φ=O(t)` gives `σ_c ≤ 0` by supplier §1.4 | hold | none |
| 3.1 Abel to Cesàro; density | `cos`; `t sin t`; monomial under the isometry | `x²/(x²+1)→0`, `sin t/t→0`; `F(3)=6/100`, mean `sin t/t−cos t`; `∫₀¹v^{β−1}=1/β=∫e^{−βt}` | holds; boundedness needed | none |
| 3.2 Hardy–Littlewood | `sin t/t`; `cos`; `M<0`; `τ<0` | `π/2−arctan x→π/2`; `x/(x²+1)→0`, `sin T` diverges; `M<0` hypothesis a.e. false (vacuous) | holds | none |
| 3.3 oscillation bound | `Si`; `sin`; route recomputed | transform of `f_δ` → `A−δ⁻¹∫₀^δ f`; `arctan(1/2)=0.46365`; `‖f(t)−mean‖ ≤ M/t` | holds; Lean hypothesis equals README's | none |
| 3.4 Tauber equivalence | `cos`; `sin t/t`; `1/((1+t)log(2+t))` | `7 sin 7+cos 7−1 = 4.3528`; `1−cos t = o(t)`; `t/log t = o(t)` but `F→∞` | both directions hold; Abel hypothesis needed | none |
| 3.5 one-sided | `sin t/t`; `i cos t`; bumps `n·1_{width n⁻³}`; `K=0` | `F″ ≥ −K/x²`; Karamata `ρ=1`: `U(t)/t→K/Γ(2)`; `∑n⁻²<∞`, `t g` unbounded; supplier allows `c=0` | holds | none |
| 3.6 Karamata for functions | `g=t, ρ=2`; `1+t sin t`; Cesàro form by parts | `x²·x⁻²=1`, `(t²/2)/t²=1/Γ(3)`; `1+2x²/(x²+1)²→1`, mean has no limit; `c/(β+1)+βc/(β+1)=c` | holds; matches supplier §6.4 form | none |
| 4.1 singular expansion | `(s+1)^{−1/2}`; `e^{−√s}/√s`; `ψ=π` | `t^{−1/2}/Γ(1/2)` exact; coefficients `1, −1/(4t), 1/(32t²)` from `Γ(−1/2)=−2√π`, `Γ(−3/2)=4√π/3`; at `ψ=π` set is `ℂ∖{α₀}` | holds; `ψ=π` degenerate | C03 |
| 5.1 Widder norm, representation, isometry | `1/x`; `(x+1)^{−2}`; `e^{−x}`; `Φ=1`; `x^k/k!` weight | terms `1`; max `((k+1)/(k+2))^{k+2}`, `0.36696` at `k=199`; `√((k+1)/2π)≈4.0` at `k=100`; `k=0` term `x` unbounded | holds; `ℝ≥0∞` and `Φ(0)=0` needed | C02 (route) |
| 5.2 norm identity | `f=1`; `t e^{−t}`; `1_{\{1\}}`; `E`-valued route | `1=1`; `1/e` both sides; `0=0`; route uses no Radon–Nikodym property | holds for `E` as in Lean | C01 |
| 5.3 Widder's characterization | `(x+1)^{−2}`; `x^{−1/2}` | finite norm `1/e`; `k=0` term `x^{1/2}` unbounded, norm `⊤` | holds (scalar) | none |
| 6.1 heat-kernel pair | `a=1,s=2`; `a=1+0.5i, s=2+i`; `a=1+i`; Lévy `c=a²/2` | `e^{−√2}=0.243117`; `a√s=1.28357+1.07124i`, `e^{−a√s}=0.13272−0.24319i`; `|ψ|∝t^{−3/2}`; `√(c/2π)=a/(2√π)` | holds; agrees with Tau Ceti Lévy density and mgf | C04 (name) |
| 6.2 companion pair | `a=0,s=3`; complex `a,s`; `a=√2(1∓i)` | `1/√3`; `0.04902−0.17868i`; `a²=∓4i`, mean `= 2^{−1/2}e^{−2}cos 2 = −0.039824` | holds incl. boundary `Re a²=0` | none |
| 6.3 convolution semigroup | `a=1,b=0.7,t=1.3` | `ψ_{1.7}(1.3)=0.47956·0.67466·0.57363=0.18559` | holds | none |
| 6.4 Bessel pairs | `μ=1,0,ν+1` in 10.22.49; 10.22.51 with `t=u²`; `J₀(2t)` at `s=1` | regularized `Γ(ν+1)` cancels: `a^ν/(√(s²+a²)(s+√(s²+a²))^ν)`; `(a/2)^ν e^{−a²/4s}/s^{ν+1}`; `5^{−1/2}`; `1+a²/s²` in slit plane | hold; domain of supplier §4.1 covers `Re s>0` | none |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LaplaceTransformConditionalConvergenceAndAbscissae §2.1 | yes (open pull request, named in the description) | yes | sector with arbitrary vertex |
| 1.1 | LaplaceTransformConditionalConvergenceAndAbscissae §3.1 | yes | yes | damping, advance with `f` integrable on `[0,b]` |
| 1.1 | LaplaceTransformConditionalConvergenceAndAbscissae §3.3 | yes | yes | formula agrees with the corollary after multiplying by `s` |
| 1.1 | AsymptoticExpansions §4.1 | yes (main) | yes | `Re s>0`, `Re z>0` |
| 1.2 | LaplaceTransformConditionalConvergenceAndAbscissae §§2.1, 3.1 | yes | yes | |
| 1.3 | LaplaceTransformConditionalConvergenceAndAbscissae §§2.1, 3.1 | yes | yes | |
| 1.3 | AsymptoticExpansions §§4.1, 4.2 | yes | yes | §4.2 scalar; the `E`-valued bound is the cited Tau Ceti remainder |
| 2.1 | LaplaceTransformConditionalConvergenceAndAbscissae §§1.4, 3.1, 3.2 | yes | yes | §3.2 needs `Re s>0`, as used |
| 2.1 | AsymptoticExpansions §4.1 | yes | yes | |
| 3.2 | LaplaceTransformConditionalConvergenceAndAbscissae §§3.1, 3.2 | yes | yes | |
| 3.3 | LaplaceTransformConditionalConvergenceAndAbscissae §§3.1, 3.2 | yes | yes | |
| 3.5 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes (main) | yes | every real `c`, so `K=0` covered; integrability argued in route |
| 3.5 | LaplaceTransformConditionalConvergenceAndAbscissae §1.5 | yes | yes | transforms of `(−t)ⁿ f` |
| 3.6 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes | yes | origin form needs `L` measurable, as the README says |
| 4.1 | SpecialFunctionsGamma §8.1 | yes (main) | yes | stated on the negative axis; rotation is a step of the route |
| 4.1 | AsymptoticExpansions §4.2 | yes | yes | scalar; `E`-valued bound from Tau Ceti remainder |
| 5.1 | LaplaceTransformConditionalConvergenceAndAbscissae §§1.5, 3.1 | yes | yes | |
| 5.1 | LaplaceTransformConditionalConvergenceAndAbscissae §4.2 | yes | scalar only | C02 |
| 5.2 | LaplaceTransformConditionalConvergenceAndAbscissae §3.2 | yes | yes | |
| 5.3 | LaplaceTransformConditionalConvergenceAndAbscissae §3.2 | yes | yes | |
| 6.1 | LaplaceTransformConditionalConvergenceAndAbscissae §3.2 | yes | yes | |
| 6.2 | AsymptoticExpansions §4.1 | yes | yes | |
| 6.3 | LaplaceTransformConditionalConvergenceAndAbscissae §§3.4, 4.2 | yes | yes | scalar; one factor absolutely convergent |
| 6.4 | SpecialFunctionsBessel §11.2 | yes (main) | yes | 10.22.41, 10.22.49, 10.22.51 |
| 6.4 | SpecialFunctionsHypergeometric §4.1 | yes (main) | yes | 15.4.6, 15.4.17, 15.4.18 on `1−z ∈ slitPlane` |
| 6.4 | LaplaceTransformConditionalConvergenceAndAbscissae §§3.4, 4.2 | yes | yes | |

- Source locators checked against the text: 0 of about 57 (Doetsch 17, ABHN 18, Widder 10, DLMF 12 by count of citations); the three books are unreadable here. The DLMF equations 7.14.4, 10.22.41, 10.22.49, 10.22.51, 15.4.6, 15.4.17, 15.4.18 were checked by recomputation and against the owners' sections.
- Library declarations opened at the pins: `TauCeti.HasLaplace` and `TauCeti.differentiableOn_of_hasLaplace_re_gt` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`), `Asymptotics.HasAsymptoticExpansion` and `.isLittleO` (`TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`), `integral_cpow_mul_log_mul_exp_neg_mul_Ioi` and `integral_exp_neg_mul_rpow_mul_abs_log_le` (`.../Gamma/IntegralComplexRate.lean`), `isBigO_integral_cexp_neg_mul_smul` (`.../LaplaceTransform/Remainder.lean`), `integral_gammaMeasure_eq_smul_iteratedDeriv` (`.../PostWidder.lean`), `mgf_id_levyMeasure` and `levyPDFReal` (`TauCeti/Probability/Distributions/Levy/`), the two real-rate Abelian theorems named in Scope, `TauCeti.heatKernel`; the eleven Mathlib declarations pinned by `#check` all elaborate.
- Cross-roadmap citations resolved: 26 rows above, plus the Scope citations AsymptoticExpansions §§3.3, 3.4, 4.4, 4.5, SpecialFunctionsEiLiErfIncompleteGamma §12.4, StochasticCalculus §6.2, TauberianBoundaryConvergence N1; all exist. The three definitions copied from the supplier agree with its `Suggested.lean` character for character and live in a different namespace.
- Elaboration: `Suggested.lean` elaborates, 18 `sorry` warnings and nothing else; `#check @name` types compared with the README for all 23 declarations (the three copied definitions do not mention `CompleteSpace`, correctly; no theorem lost a binder).
- Padding probe: each of the 18 theorems tried with `first | rfl | simp | infer_instance` on a scratch copy; none closes.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Automatic checks: all passed on this head.
- Duplication by object: no Widder norm, real representation theorem, Hardy–Littlewood or Tauber theorem for Laplace integrals, singular expansion or first-passage Laplace pair in the pinned libraries or in another roadmap; the real-rate Abelian theorems of Tau Ceti are special cases of 2.1 and are named in Scope.

Downstream use: initial value theorem 1.1 (Summary), 6 clauses: improper transform and convergence at `s₀` → supplier §1.1 (copied); `Re ν > −1` → hypothesis; limit of `t^{−ν}f` at `0+` → Mathlib `𝓝[>] 0`, `Complex.cpow`; sector filter → Conventions, Mathlib `cocompact`; `Γ` → Mathlib `Complex.Gamma`; conclusion → 1.1.
Downstream use: Hardy–Littlewood 3.2 (Summary), 5 clauses: local integrability → Mathlib `LocallyIntegrableOn`; a.e. bound `t‖f‖ ≤ M` on `[τ,∞)` → Mathlib restricted measure; Abel limit at `0+` → `improperLaplace`; absolute convergence → Mathlib `IntegrableOn`; improper convergence at `0` → `HasImproperLaplace f 0 A`.
Downstream use: Widder's characterization 5.3 (Summary), 4 clauses: smoothness on `(0,∞)` → Mathlib `ContDiffOn`; Widder norm → 5.1 `widderNorm`; essentially bounded `f` → Mathlib `MemLp f ∞`; transform equality on `(0,∞)` → `TauCeti.HasLaplace`.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae (open), AsymptoticExpansions (main), InfinitelyDivisibleLawsAndTriangularArrays (main); nothing shared: the improper transform, its rules and Post–Widder inversion are the first's, absolutely convergent Watson and the Gamma integral the second's, Karamata for measures the third's, and each names Abelian and Tauberian theorems for Laplace integrals or the function forms as outside it.

Source independence: 0 passages compared with 0 sources (none of the three books could be read); largest share ABHN, 18 of about 57 locators; contents not compared with any source. From the README's own locators the layers draw on Doetsch (Layers 1, 2, 4, 6), ABHN and Widder together (Layers 3, 5), so no layer sequence is a run of one book, but this was not checked against a table of contents.

Research link: the README names no research article as its goal; its targets are the Abelian and Tauberian chapters of Arendt–Batty–Hieber–Neubrander (2011), Doetsch (1974) and Widder (1946), and the supplier's consumer list names companion roadmaps on the Stieltjes and Kontorovich–Lebedev transforms. Rests on the README and the supplier's README only.

## Not verifiable

- Every locator into Doetsch 1974 (Theorems 33.3, 33.4, 33.6, 33.7, 33.9, 34.1, 34.3, 34.4, 37.1; §11; table nos. 49, 50, 53, 57; pp. 56–57, 226–233, 254–255, 320–321): Springer, paywalled; the sources service records it as uncertified.
- Every locator into Arendt–Batty–Hieber–Neubrander 2011 (Lemma 1.7.1; (2.1); Theorems 2.2.1, 2.2.3; Propositions 4.1.3, 4.1.4; Theorem 4.1.2; Corollary 4.1.5; Theorems 4.2.5, 4.2.7, 4.2.8, 4.2.9, 4.2.14, 4.2.15; Lemma 4.2.12; Example 4.2.10): Birkhäuser, paywalled; uncertified.
- Every locator into Widder 1946 (Chapter V, Theorems 3a, 3b, 4.3, 4.4, 4.5, Corollaries 1a, 4.5a; Chapter VII, §16, Theorems 16a, 16b): the sources service found no legal copy.
- The digits attributed to mpmath beyond the four or five I recomputed by hand.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Arendt–Batty–Hieber–Neubrander, 18 of about 57) and the other two books could not be read; wording and arrangement were not compared with any of them.
- **Licence.** The README's "Prior formalization" section says lean-SFIT (the author's repository, Apache 2.0, commit `33d8c89`) states 1.1–1.3, 2.1, 3.2, 4.1 and Layer 5 with `sorry`; I did not compare `Suggested.lean` with that repository.
- **Scope.** All sources are published monographs (1946, 1974, 2011); the README names no research article or later theory that the headline theorems serve beyond companion transform roadmaps.
