# Review of IsotropicConvexBodies (pull request #5737 at 60ce3e9)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: two statements that the README's summary lists among its headline theorems, the thin-shell bound for convex bodies (6.5) and the central limit theorem with the rate `n^{−1/3}` (8.4), can be written against the pinned libraries and are absent from `Suggested.lean`. No stated result was found false: every identity, constant and Check recomputed agrees with the text, and every locator opened in Chen–Klartag, Cordero-Erausquin–Klartag, Klartag 2014, the Klartag–Lehec notes, Eldan–Klartag, Fresen, Giannopoulos–Paouris–Vritsiou, Barthe–Klartag and Berman–Berndtsson is right. There are four small corrections and three format notes, none blocking, one question for the author, and two points for the human reviewers (the main source of the first headline theorem is a 2026 preprint).

## R01 (P2) — Two headline statements of the summary are statable at the pins and are not in `Suggested.lean`

The summary's first headline theorem has two halves, and its third has two rates; the Lean file states one of each. An implementer who takes the file as the acceptance test would finish the roadmap without the bound `Var ‖X‖² ≤ 4n(n+1)²/((n+3)(n+4))` for `X` isotropic and uniform on a convex body (6.5, [CK, Corollary 1.3]) and without the central limit theorem of 8.4. Neither is implied by what is stated: the convex-body constant is below `8n` (it is `4/5` against `8` for `n = 1`), and in 8.4 the exceptional set has measure `C√n exp(−c n^{1/3})`, which for large `n` is smaller than the `C√n exp(−c (log n)⁴)` of `exists_clt`. The module docstring does not name either as not statable, and both are statable with the file's own definitions. I elaborated the following against the pins, appended to a copy of the file (`sorry` the only warning):

```lean
theorem thinShellVar_le_of_convexBody {K : ConvexBody (Eₙ n)}
    (hK : (interior (K : Set (Eₙ n))).Nonempty)
    (hiso : IsIsotropic (lcMeasure (uniformDensity K))) :
    thinShellVar (lcMeasure (uniformDensity K)) ≤
      4 * n * (n + 1) ^ 2 / ((n + 3) * (n + 4)) := by
  sorry
```

and `exists_clt` with the threshold `C * (n : ℝ) ^ (-(1 : ℝ) / 3)`, the bound `C * Real.sqrt n * Real.exp (-c * (n : ℝ) ^ ((1 : ℝ) / 3))` and `1 ≤ n`. The smallest change is to add these two statements (under names of the author's choice) with their docstrings, and to list them in the module docstring's paragraph of stated headlines.

## C01 — In 7.4, "stated there with `σ_n`" refers to a different quantity from this README's `σ_n`

In 7.4 (line 744) the parenthesis says that [KLn, Theorem 84] is stated with `σ_n`. In those notes `σ_n` is `sup √(Var(‖X‖²)/n)` (defined just before Theorem 84), whereas the Conventions here define `σ_n` as the supremum of `(𝔼(‖X‖ − √n)²)^{1/2}`, which is Eldan–Klartag's (their (2)) and is the smaller of the two by 4.1. A reader would take the notes to prove `L_K ≤ C σ_n` in this README's sense. The proof in 7.4 is unaffected: it uses `σ̲_n`, and the gradient bound at the origin is the definition of `σ̲_μ`. Write "(stated there with `sup_μ (thinShellVar μ / n)^{1/2}` in place of `σ̲_n`)".

## C02 — 4.1 presents the thin-shell conjecture as a proposition that is not a target, but the roadmap proves it

In 4.1 (lines 309–310) the statement `∃ C, ∀ n, σ_n ≤ C` is defined "as a proposition and not as a target". By the first inequality of the same section, `σ_μ² ≤ thinShellVar μ / n`, and 6.4, `σ_n ≤ √8` for every `n`, so the proposition is a corollary of the roadmap. As written, a reader concludes that it stays open here. Say in 4.1 that it follows from 6.4 with `C = √8`, or state it as a corollary in 6.4.

## C03 — The summary says the roadmap follows [BGVV], which covers only Layers 1–3

The opening sentence (lines 3–5) says the theory is built "following Brazitikos, Giannopoulos, Valettas and Vritsiou [BGVV]". [BGVV] is cited five times, by chapter only, in the source lines of Layers 1–3; the three headline theorems and Layers 4–8 rest on [CK], [CEK], [Kla14], [KLn], [GPV], [Fre] and [NSV], all outside that book, and the layers are not its chapters. The sentence misdescribes the plan, and a roadmap's organisation is its own. Drop "following …" and say what is taken from the book ("the background on log-concave measures and isotropic position is that of [BGVV, Chapters 2–3]"). The pull request description's "after Brazitikos–Giannopoulos–Valettas–Vritsiou" would change with it.

## C04 — The last clause of 5.3 is not in [Kla14, Proposition 2.1]

5.3 (lines 448–451) asks to prove [Kla14, Proposition 2.1] and includes "and then `∇ψ_l → ∇ψ` at every point of differentiability of `ψ`". The proposition states the equivalence of pointwise convergence of the potentials and weak convergence of the moment measures, nothing about gradients. The clause is true (pointwise convergence of finite convex functions gives convergence of gradients at the points where the limit is differentiable), but the locator does not cover it. Separate it: "…; consequently, by convexity, `∇ψ_l → ∇ψ` at every point of differentiability of `ψ`", with its own reference or as a statement derived here.

## N01 — `Suggested.lean` imports another roadmap's Lean file to obtain `convexPolar`

Line 5 imports the `Suggested` module of ConvexAnalysisAndDuality for the one-line definition used in `polar`, so the acceptance test depends on a file of admitted statements outside the pinned libraries, while the module docstring says the statements are against the pinned Mathlib and Tau Ceti. Give `polar` its body, `{y | ∀ x ∈ (K : Set _), ⟪x, y⟫ ≤ 1}`, keep the docstring's pointer to ConvexAnalysisAndDuality §2.2, and drop the import.

## N02 — Several targets have no locator finer than a chapter or a whole paper

Borell's lemma and the reverse Hölder inequality (1.3), the bounds `1/12 ≤ (ess sup g)² s² ≤ 1` (1.4), 2.1–2.2, Hensley's theorem (3.1) and 8.2 carry only the layer's source line ([BGVV, Chapter 2] and the like); [AKM], [Bor75], [Fra], [Hen], [MP] and [PW] are cited without a theorem number or page. A theorem number at each claim would let a reader check the hypotheses.

## N03 — Three points of wording

Line 706 has a doubled comma ("the gauge of `K`,, Markov's"). "No roadmap on `main` consumes these results yet" (line 886) is tied to a moment in time. The summary calls [KLn] "Klartag's notes" (line 22); the reference and Layer 7 give Klartag and Lehec.

## Questions for the author

- In 5.2 the functional Santaló inequality is a target with [AKM] and [CEK, (53)] as its sources and no route, and the *Needs:* line lists MeanWidthAndCauchyFormulas §2.2 (Rogers–Shephard), which the route of 5.2 does not use anywhere I can see. Is §2.2 meant for the Santaló inequality, and by which route is that inequality proved for a function with barycenter `0` that is not even? If the route is the reduction to the Blaschke–Santaló inequality for convex bodies, that inequality is stated by no layer and no supplier. I could not read [AKM] (paywalled), so this is a question and not a remark.

## Verified sound

Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 Borell's characterization | uniform on `[0,1]∪[2,3]`, `A=[0,ε]`, `B=[3−ε,3]`, `λ=1/2`; `A=∅`, `λ=0` | midpoint set `[(3−ε)/2,(3+ε)/2] ⊂ (1,2)`: measure 0 vs `ε²/4 > 0`; empty case `0` vs `μ(B)` | Check true; nonemptiness needed | none |
| 1.3 Borell's lemma, reverse Hölder | `A` with `θ → 1`; `p=1,q=2` exponential | right side `→ 0`; ratio `√2 ≤ 2C` | consistent | N02 (no locator) |
| 1.4 one-dimensional densities | uniform on `[−√3,√3]`; `e^{−x}` on `[0,∞)`; centred exponential | `(1/(2√3))²·1 = 1/12`; `1·1 = 1`; `g(0)=e^{−1}`, `sup g = 1` | both equalities hold | N02 |
| 1.5 density at barycenter | weight `(t−1−n)tⁿe^{−t}`; `f=e^{−(x+1)}` | `Γ(n+2)−(n+1)Γ(n+1)=0`, one sign change at `n+1`; `f(0)=e^{−1}`, `sup f=1` | route and Check true | none |
| 2.3 symmetrization | i.i.d. centred exponentials | `L_μ = 1`; Laplace density `2^{−1/2}e^{−√2|t|}`, `L_Y = 2^{−1/2}` | equality in `L_Y ≥ L_μ/√2` | none |
| 2.4 maximizer | triangle with barycenter 0; chain `−K⊆nK` | `−v₁=(2v₂+2v₃)/2 ∈ ∂(2K)`; `x/n ∈ K∩−K`, so `K ⊆ n^{3/2}𝓔` | true; John for symmetric bodies is BanachSpaceTheory §7.2 | none |
| 3.1 Hensley | cube, `θ=e₁`; from 1.4 | `1·1/√12`; `g(0)L_K ≤ sup g·s ≤ 1`, `≥ e^{−1}/√12` | constants follow from 1.4 | N02 |
| 4.1 thin-shell quantities | Gaussian; exponentials; cube | `2n`; `𝔼Y⁴=9`, `8n`, `Σ𝔼Y_j³/√n = 2√n` so `σ̲ ≥ 2`; `9/5−1 = 4/5` per coordinate | Checks true; `2 ≤ σ̲_n ≤ √8` consistent | C02 |
| 4.2 elementary relations | Gaussian; uniform on `[0,1]`; Dirac; two atoms | `2n ≤ 4n·1`; `C_P=1/π²=diam²/π²`; `h=∞`, `C_P=0`; `h=0`, bound `∞` | true with Tau Ceti's `PoincareInequality` (`Var ≤ C∫‖∇f‖²`) | none |
| 4.4 `H⁻¹` bound | centred exponential, `τ(y)=y+1`; smoothing step | `𝔼τ² = 2`, `Var(Y²)=8=4·2`; cross term `δ𝔼∂_i g ≤ δ` | constant 4 attained; `+δ` correct | none |
| 5.1 moment measures | `‖x‖²/2`; `Σ2 log cosh(x_i/2)`; `‖x‖` | `(2π)^{n/2}γ`; `sech²(x/2)dx = 2dy`, so `2ⁿ·Leb` on `(−1,1)ⁿ`; mass on sphere | Checks true; [CEK, Def. 2, Prop. 1, Lemmas 4–6] match | none |
| 5.2 existence, uniqueness | hypotheses against [CEK, Theorem 2]; `n=0`, `n=1` in Lean | (i)–(iii) there = finite, nonzero, barycenter 0, no hyperplane; point mass: `D=univ`, constant `ψ` | statement and Lean agree with source | question on Santaló |
| 5.3 stability | [Kla14, Prop. 2.1] hypotheses | centred, finite convex, supports in compact `Ω`: (i)⇔(ii) | first two clauses match | C04 |
| 5.5 Hessian bound | Gaussian `N(0,s²)` | `ε₀=1/s²`, `ψ=s²‖x‖²/2+c`, `‖∇²ψ‖=s² ≤ 4s²` | scaling consistent with [Kla14, Remark 3.5] | none |
| 5.6 weighted manifold | `ψ=e^t−t` on `ℝ` (centred exponential) | `∫ψ''dν=1=∫ψ'²dν`; `∫ψ'''dν=1=∫ψ''ψ'dν`; `∫ψ'³dν=2=2·1` | identities of [CK, Lemma A.3] hold; (7)–(9), A.1, A.2 match | none |
| 6.1–6.2 tensor identities, `∫‖H‖²` | same `ψ`; chain `N₂=D₂+A₂+Q₂`, `Q₂≥D₂`, `N₂−n≤D₂` | `d₂=q₂=e^t`; `∫H²dν=𝔼E²=2`; `N₂ ≥ 2(N₂−n)` | `N₂ ≤ 2n`, attained | none |
| 6.3 Stein kernel | `T_{ijk}` on the exponential; Bessel | `T=2`, `T²=4=4n`; `Σ_k T_{ijk}² ≤ 4‖H_{ij}−δ_{ij}‖²` | [CK, (23), Lemma 3.7] match | none |
| 6.4 general case | `n=1`: uniform, exponential; `∇²(ρ∘T⁻¹)` | `4/5 ≤ 8`, `8 = 8`; `T^{−ᵀ}∇²ρT⁻¹ ≥ ε‖T‖⁻²` | [CK, Thms 1.1, 1.2, 1.4] match | none |
| 6.5 convex bodies | `n=1,k=2`, uniform; general `k` | `(5/6)(4·4/5+16)=16=8k`; solving gives `4k²(k−1)/((k+2)(k+3))` and `4(k−1)(k−2)(k+1)/(k+2)²` | formulas of [CK, Lemma 4.2, Cor. 1.3] recovered | R01 |
| 7.1 log-Laplace | uniform on `[−1,1]` | `Λ=log(sinh ξ/ξ)`, `Λ'=coth ξ−1/ξ ∈ (−1,1)` | Check true; [KLn, Lemma 86] matches | none |
| 7.2 Hessian metric | Gaussian | length `‖y‖ ≤ (2 log 2)^{1/2}‖y‖`; half sublevel radius `√(r/2) ≤ √r`; `σ̲=0` | [KLn, Lemmas 87–88] match | none |
| 7.3 Bourgain–Milman | cube; `ε=1/2` step; width bound | `4ⁿ/n! ≥ (4/n)ⁿ`; `ns ≥ c'(ns)^{1/2}`; `b ≤ n/g(0) ≤ e√12 nL_K` | [GPV, Props 3.1–3.2, Thm 3.3] match | N01 (Lean import) |
| 7.4 slicing | chain with `r=n/σ̲_n²` | `|F|≤n`; `vol K ≥ (2e)^{−n}vol{Λ≤r}`; `L_K^{−1} ≥ cL_K/σ̲_n²` | `L_K ≤ Cσ̲_n`, with 6.4 `≤ C√8` | C01 |
| 7.5 Busemann–Petty | `n=1`; `K=λT`; section Jacobian | sections `1,1`, conclusion fails; `λ^{n−1}≤1`; factor `|det A|/‖Aᵀθ‖`; exponent `n/(n−1) ≤ 2` | true for `n ≥ 2`; Lean has `2 ≤ n` | none |
| 8.2 sphere marginals | `n=3` | `sup_t|(t+√3)/(2√3)−Φ(t)|` at `t=0.8044`: `0.7322` vs `0.7894`, gap `0.0572` | Check true | N02 |
| 8.4 rate `n^{−1/3}` | `ε=3n^{−1/3}` | `8/(ε²n)=(8/9)n^{−1/3} < ε`; exception `C√n exp(−9cn^{1/3})` | true; [Fre, Theorem 2] matches | R01 |
| 8.5 rate `(log n)²/√n` | `P=‖x‖²−n`; Remez constant | `M ≤ √e‖P‖₂ ≤ √(8en)`, `λ=c√s`; `(2d)^d/d! ≤ (2e)^d` | exception `C√n exp(−c(log n)⁴)` as in Lean | none |
| `thinShellVar_le`, `sum_hMinusOneNorm_sq_le` (Lean) | `n=0`; one-tactic `simp` | both sides `0`; `simp` leaves the goal | not padding; hypotheses as in 6.4 | none |
| `exists_bourgainMilman`, `exists_isotropicConstant_le`, `exists_section_ge`, `exists_busemannPetty`, `exists_clt` (Lean) | `n=0,1` junk values; `simp` probe | `1/n` at `n=0` excluded by `0<n`; `μHE[0]` counting at `n=1` excluded by `2≤n`; `simp` fails | constants precede `n`; not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | BanachSpaceTheory §7.2 | yes | yes: John's position `B ⊆ K ⊆ √n B` for symmetric bodies | |
| 4.4 | MarkovDiffusionOperators §2.2 | yes | yes: generator as self-adjoint operator | |
| 4.4 | MarkovDiffusionOperators §4.2 | yes | yes: `∫Γ₂(f) = ∫(Lf)²` on `A₀` | |
| 4.4 | MarkovDiffusionOperators (Layer 9) | yes | yes: Gibbs triples are essentially self-adjoint and ergodic; `Γ₂ = ‖∇²f‖² + ⟪∇²V∇f,∇f⟫` | |
| 5.1, 5.2 | ConvexAnalysisAndDuality §§3.2–3.3 | yes | yes: subgradients, differentiability off a null set | |
| 5.2 | OptimalTransport §2.4 | yes | yes: strong Kantorovich duality | |
| 5.2 | OptimalTransport §5.5 | yes | yes: Brenier's theorem, absolutely continuous source | |
| 5.2 | MeanWidthAndCauchyFormulas §2.2 | yes | section states Rogers–Shephard; use in 5.2 not visible | question |
| 5.4 | OptimalTransport §6.8 | yes | yes: affine and John normalization of sections | |
| 5.4 | OptimalTransport §6.9 | yes | yes: `C^{0,α}` density gives `C^{2,α}`, bootstrap to smooth | |
| 5.4 | ConvexAnalysisAndDuality §4.3 | yes | yes: `∇f` bijection onto `int dom f*` for Legendre type | |
| 5.6 | MarkovDiffusionOperators (Layer 11) | yes | yes: Brascamp–Lieb for smooth `V` with positive-definite Hessian, lower integral | |
| 7.3 | ConvexAnalysisAndDuality §2.2 | yes | yes: `convexPolar`, one-sided | |
| 7.3 | MeanWidthAndCauchyFormulas §2.2 | yes | yes: `vol(K−K) ≤ C(2n,n) vol K` | |
| 8.3 | BanachSpaceTheory §7.3 | yes | yes: mean-centred concentration for Lipschitz functions on the sphere, `n ≥ 2` | |

- Downstream use: sharp thin shell (summary, 6.4), 4 clauses: `ℝⁿ` → Mathlib `EuclideanSpace`; log-concave law → Tau Ceti `LogConcave` and `lcMeasure`; isotropic → `IsIsotropic` (2.1); `𝔼(‖X‖²−n)² ≤ 8n` → `thinShellVar_le`. Convex-body clause → 6.5, no Lean statement (R01).
- Downstream use: slicing (summary, 7.4), 4 clauses: `L_μ` → `isotropicConstant` (2.2); universal `C` before `n` → `exists_isotropicConstant_le`; section through the barycenter → `bodyBarycenter`, Mathlib `μHE[n−1]`, `exists_section_ge`; Bourgain–Milman → 7.3.
- Downstream use: central limit theorem (summary, 8.4–8.5), 4 clauses: sphere measure → Tau Ceti `uniformSphereMeasure`; Kolmogorov distance → `kolmogorovDist`; marginal → `marginal`; rate `(log n)²/√n` → `exists_clt`; rate `n^{−1/3}` → 8.4, no Lean statement (R01).
- Source locators checked against the text: 60 in 9 sources (CK 22, CEK 13, Kla14 5, KLn 5, EK 4, GPV 6, Fre 1, BK 2, BB 2 of its 5); all match.
- Library declarations opened at the pins: 14 (`TauCeti.LogConcave`, `hasPrekopaLeindler_volume`, `LogConcave.lintegral_prod_right`, `PoincareInequality`, `poincareConstant`, `uniformSphereMeasure`, `exists_isKantorovichOptimalTransportMap_gradient`, `mongeAmpereMeasure_eq_withDensity_inv_of_convex`, `enorm_sub_setAverage_le_of_convex_of_finrank_lt`, `volume_rpow_add_volume_rpow_le`, `HasPrekopaLeindler`; Mathlib `euclideanHausdorffMeasure`, `CompactSpace (Closeds α)`, `stdGaussian`); all exist in the files the README names.
- Cross-roadmap citations resolved on main: 15 of 15 (table above); all five suppliers are on main and earlier in the merge order.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9); `#check` of the theorems shows every binder explicit and equal to the README statements on `ℝⁿ`; `simp` closes none of the theorems tried.
- Automatic checks: all pass except the import of another roadmap's module (N01); the bare `import Mathlib` is not raised. Nothing outside the folder changes.
- Duplication by object: Borell's lemma, isotropic constant, Bourgain–Milman, moment measures of convex functions, Hensley, Busemann–Petty, log-Laplace transform, thin shell, needle decomposition, `H⁻¹(μ)` searched in every README on main and in the pinned libraries: no other owner.
- Overlap check: read MarkovDiffusionOperators, LogConcaveFunctionalInequalities, GaussianIsoperimetryAndClusters; nothing shared (Brascamp–Lieb and the Poincaré inequality under curvature are cited from the first, not restated). Ownership against the open pull requests listed for this review: none of them touches these objects.

Source independence: 39 passages compared with 9 sources, none shared beyond formulas and lists of hypotheses; largest share CK, 23 of 144 bracketed citations; contents compared with CK (§§1–4 and Appendix A): independent, its Appendix A is placed in 5.6, its Lemma 3.7 in 6.3, and the order of 6.1–6.5 is forced by their *Needs:* lines. The table of contents of BGVV could not be read.

Research link: the sharp thin-shell inequality is Chen–Klartag (arXiv 2026, [CK]); the slicing theorem follows by Eldan–Klartag (2011) and was first proved by Klartag–Lehec (2024) after Guan; the central limit theorem for convex bodies is Klartag (2007); README summary and [CK] §1, [KL25] §1.

## Not verifiable

- [BGVV] (Layers 1–3): AMS monograph, no open copy; chapter-level citations not checked.
- [Bor74], [Bor75] (1.2), [Fra] (1.5), [PW] (4.2), [MP] (2.1, 7.5), [AKM] (5.2), [Kla05], [Kla06], [Caf90], [CEFM], [Kla09]: Springer, Elsevier, Cambridge or JSTOR, paywalled; the statements taken from them were recomputed or are standard, the locators were not opened.
- [KL25, Corollary 1.3] (8.5): the arXiv copy is partly an image scan; the inequality `ℙ(|‖X‖²−n| ≥ t√n) ≤ C exp(−c√t)` is there as its (4), the corollary's heading is lost in the recognised text.
- [Dub], [Hen], [Bal88], [DPF], [NSV], [Kla07a]: open copies exist; outside the sample and not opened beyond [NSV]'s fetch.

## Source issues

- **Misprint** in KLn at Lemma 88, proof, printed page 75: the source says a curve of Riemannian length at most `r` is to be found; it should be at most `√r`, as the computation and the statement give; affects nothing.

## For the human reviewers

- **Scope.** The first headline theorem and Layer 6 rest on [CK] (arXiv:2607.23307, 2026), an unrefereed preprint whose AI-use statement says a language model produced the initial proof, verified and rewritten by its authors. The subject itself is mainstream.
- **Not tested.** [BGVV], which the summary names as the text followed, could not be read; wording and arrangement were compared with the nine open sources only.
