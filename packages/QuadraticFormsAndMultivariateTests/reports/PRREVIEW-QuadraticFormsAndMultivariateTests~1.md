# Review of QuadraticFormsAndMultivariateTests (pull request #3199 at 5213fe7)

**Verdict:** accepted

**Summary.** Accepted: every statement of the four layers was recomputed (the determinant identity and its two controls, the singular-covariance criteria of 2.1–2.3, the covariance formula of 2.4 against exact Gaussian moments, the constants and noncentrality of 3.2–3.3, the coverage and the four shapes of Fieller's set) and no stated result, Check or route step was found false; `Suggested.lean` states all ten theorems at the pins and none closes with one tactic. There are three small corrections and two format notes, none blocking. Two of the four sources (Ogawa–Olkin 2008 and Styan 1969) could not be read, so the locators of 1.1 and 2.1–2.4 are unverified; that, and the kind of sources Layer 3 rests on, is left to the human reviewers.

## C01 — The centred case of 2.4 is already a Tau Ceti theorem, and neither 2.4 nor the scope's "Already in the library" list says so

A reader of 2.4 is told the formula is "Proved here" and that the only earlier case is `C = 1`, `μ = 0` in Ogawa–Olkin; an implementer would then prove the term `2 tr(ACBC)` from fourth moments although the library has it. At the pin, `TauCeti.Probability.covariance_trace_mul_wishartGramMeasure` (`TauCeti/Probability/Distributions/Wishart/Moments.lean`) gives, for `S ⪰ 0` and symmetric `Θ`, `Φ`, the covariance `2 ν tr(Θ S Φ S)` of `tr(Θ W)` and `tr(Φ W)` under `wishartGramMeasure ν S`; at `ν = 1`, `W = x xᵀ` with `x` of law `N(0, S)` and `tr(Θ x xᵀ) = xᵀ Θ x`, so this is 2.4 with `μ = 0` on `Fin p`, for every `C ⪰ 0`.

The smallest change: in the parenthesis of 2.4 (line 210) and in the "Already in the library" bullet of the scope (line 459), name that declaration as the centred case, and say that 2.4 adds the mean term `4 ⟪μ, ACBμ⟫` and a general finite index type. The route may keep the Wick computation or use the declaration for the centred part.

## C02 — The source cited for 4.1 proves coverage in a model that is not an instance of 4.1

The statement of 4.1 (line 378) has a covariance `σ² V` with `V` known and one independent scalar estimate `s²`; its citation reads "(von Luxburg–Franz 2007, §2.2, Definition 2 and Theorem 3, pp. 8–9, for a paired normal sample; Fieller 1954.)". Theorem 3 there is for an i.i.d. bivariate sample with the whole covariance matrix unknown, and its set is built with the sample covariance matrix `Ĉ` in place of `V` (the statistic (2.1), p. 9). No fixed `V` and scalar `s²` give `Ĉ = s² V`, since `Ĉ` has three random entries, so the paired-sample theorem does not follow from 4.1 as stated, and 4.1 does not follow from it. The statement of 4.1 itself is correct and its route is complete (the pivot `D/(|s|√v)` is recomputed below).

The smallest change is in the citation: say that the source treats a paired sample with an estimated covariance matrix, that this is a different model from the one of 4.1, and that the pivot argument is the same. If the paired-sample case is wanted (it is the one the source and most applications use), it would be a second statement: for `n ≥ 2` pairs with law `N(μ, C)`, `C ≻ 0`, the set `fiellerSet x̄ Ĉ (q²/n)` with `Ĉ` the sample covariance matrix covers `ρ` with probability `t(n − 1)([−|q|, |q|])`.

## C03 — The description's "(9.5 there)" points at the wrong roadmap of the two it has just named

The description says of MathematicalStatisticsAsymptotic and MathematicalStatisticsFoundations: "the Mahalanobis noncentral chi-squared law and its Moore–Penrose singular form (1.3 there; …) and the scatter-matrix algebra (9.5 there) are left to them". Section 1.3 is in MathematicalStatisticsAsymptotic and the scatter matrix is in MathematicalStatisticsFoundations 9.5; section 9.5 of MathematicalStatisticsAsymptotic is Hampel's optimality. The README's scope has it right. Text that would be right: "(MathematicalStatisticsAsymptotic 1.3; …) and the scatter-matrix algebra (MathematicalStatisticsFoundations 9.5)".

## N01 — Works named in the text without a References entry, and lecture notes cited without a version

Fieller 1954 (line 381), Kac 1945 (line 190) and Khatri 1963 (line 155) are named in the layers and have no entry under References. The Wilkinson notes are a web book whose proposition numbers can change; a year or a date of the version read beside "§7.1–§7.3" would let a reader find Proposition 7.4 and Corollary 7.4 again.

## N02 — The two-sample Example of Layer 3 uses the additivity of independent Wishart laws without naming it

"the pooled scatter has law `W(n₁ + n₂ − 2, S)` by 3.1 twice" (line 363) also needs that independent `W(a, S)` and `W(b, S)` add to `W(a + b, S)` (Wilkinson, §7.2, Proposition 7.9). Adding that clause would complete the sentence.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 determinant identity | `A=[[0,−1],[−1,0]]`, `B=diag(1,−1)`; non-symmetric `A=diag(1,0)`, `B=[[0,1],[0,0]]`; the 3×3 pair | difference `−s²t²`, `AB≠0`; both sides `1−s` with `AB=B≠0`; `h''(0)=314`, `2tr(GGᵀ)+tr(G²)=157` | holds; symmetry needed | none |
| 1.1 route, steps 3–5 | general `X`; `R'=RBR`, `R''=2RBRBR` | `h''(0)=4tr(A²B²)+2tr(ABAB)`; `2tr(GGᵀ)+tr(G²)=tr(GGᵀ)+½tr((G+Gᵀ)²)` | identity holds | none |
| Layer 2 matrix lemma | `CMC=K(KMK)K`; `N=KMK` on `range K ⊕ ker K` | `NKu ∈ ker K ∩ range K = 0`; `N` kills `ker K` | holds | none |
| 2.1 chi-squared forms | `C=diag(1,0)`, `A=[[1,5],[5,7]]`; `A=[[0,1],[1,0]]`; `C=0`; `r=0` | `CACAC=CAC=diag(1,0)`, `tr(AC)=1`, form `x₁²`; `CAC=0`, `tr=0`, `(AC)²=0≠AC`; `χ²(0)=δ₀` at the pin | both directions hold | none |
| 2.2 Craig | `C=1` with the 1.1 pair; `C=diag(1,0)`, `A=diag(1,0)`, `B=[[0,1],[1,0]]` | `tr(AB)=0`, `AB≠0`: dependent; `AB=[[0,1],[0,0]]≠0`, `CACBC=0`, form of `B` is `0` a.s. | holds | none |
| 2.3 Kac | `a=e₁`, `A=e₂e₂ᵀ` and `A=e₁e₁ᵀ`; `a=0`; `Ca=0` | `Aa=0` independent; `Aa=e₁` dependent; `C aaᵀ CAC=(Ca)(CACa)ᵀ` | holds | none |
| 2.4 covariance | `L=[[2,0],[1,3]]`, `μ=(1,−2)`; singular `L=[[1,0],[2,0]]`, `μ=(3,1)`; antisymmetric `A` | exact moments `−3644` vs formula `−3644`; `603` vs `603`; control `0` vs `4` | holds; symmetry needed | C01 |
| 3.1 multivariate Student | `n=1`; `n=0`, `μ≠0`; `n=p=2` sample | scatter `0`, `W(0,S)=δ₀`; `x̄=0` vs `δ_μ` (fails, excluded by `1 ≤ n`); scatter `½(1,3)(1,3)ᵀ`, det `0` | holds for `n ≥ 1` | none |
| 3.2 Gaussian against Wishart | `p=1`; `m<p`; mean at `p=2`, `k=5`, `λ=3` | `m y²/W` is `F(1,m;λ)`; statistic `0` vs zero measure; `k(p+λ)/(p(k−2))=25/6` both sides | holds; `p ≤ m` needed | none |
| 3.3 Hotelling | five-point sample, `μ₀=(1,1)`; `n ≤ p`; against Wilkinson Cor. 7.4 (divisor `n`) | `W=[[10,8],[8,21.2]]`, det `148`, `T²=8/37`, scaled `3/37`; `T²=0` vs zero measure; `(n−p)/p · dᵀ(W/n)⁻¹d` equals the README's statistic | holds | none |
| 4.1 Fieller coverage | `μ=0`; `q=0`; `s<0`; `s` not assumed measurable | `D~N(0,σ²v)`, `v=wᵀVw>0`; both sides `0`; event depends on `s²` only, a.e.-measurable from the hypothesis on `νs²/σ²` | holds | C02 |
| 4.2 shape | `V=[[2,1],[1,1]]`, `c=1`, `y=(3,4),(3,½),(3,1),(½,¼),(1,1)`; `c=0` | `[7/15,1]`, disc `16=c·detV·(Q−c)`; roots `−2/3±2√22/3`; `[7/4,∞)`; `Q=1/8`; `a=0,Q=1`, `b=0`, `e=−1<0`; `{3/4}` | all four cases hold | none |
| `hotellingTSq`, `fiellerSet` | wrong variants: divisor `n`; `V⁻¹` in place of `V` | divisor `n` gives `T²·n/(n−1)`, excluded by the 3.3 Check `8/37`; `fiellerSet` at `V=[[2,1],[1,1]]` matches `v(r)=2−2r+r²` | definitions fix their object | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (route, Needs) | GaussianLinearModels 3.3 | yes, on main | yes: `hasLaw_inner_apply_chiSquared_iff`, standard Gaussian of any finite-dimensional `F`, symmetric `A`, idempotent of rank `r`, `r = 0` included | |
| 2.1 (Check) | MathematicalStatisticsAsymptotic 1.3 | yes, on main | yes: the singular form with the Moore–Penrose inverse is its second item | |
| Layer 2 Dependencies | GaussianLinearModels 3.3 | yes | yes | |
| Scope | GaussianLinearModels 2.2, 3.3 | yes | yes: means of quadratic forms (2.2), Cochran (3.1–3.2) | |
| Scope | MathematicalStatisticsFoundations 9.5 | yes, on main | yes: the scatter matrix is defined there | |

- Downstream use: Hotelling's theorem (Summary; WilksLambdaAndMANOVA cites 3.1–3.3), 6 clauses: sample law → Mathlib `Measure.pi`, `multivariateGaussian`; statistic → `hotellingTSq` (3.3) on Tau Ceti `wishartGram`; `1 ≤ p < n`, `S ≻ 0` → stated; `F` law → Tau Ceti `noncentralFMeasure`; noncentrality → `Real.toNNReal`, `Matrix.inv`; joint law of mean and scatter → 3.1.
- Downstream use: Craig's theorem (Summary; NoncentralQuadraticFormsAndGeneralizedCochran cites 2.1–2.4), 5 clauses: `C ⪰ 0` → `Matrix.PosSemidef`; symmetric `A`, `B` → `Matrix.IsHermitian`; forms → `Matrix.toEuclideanLin`; independence under `N(0, C)` → Mathlib `IndepFun`, `multivariateGaussian`; `CACBC = 0` → stated.
- Downstream use: Fieller's theorem (Summary), 6 clauses: law of `Y` → `multivariateGaussian`; law of `νs²/σ²` → Tau Ceti `chiSquaredMeasure`; independence → `IndepFun`; `μ₀ = ρμ₁` → stated; the set → `fiellerSet` (4.1); Student mass → Tau Ceti `studentTMeasure`. All three are in `Suggested.lean`.
- Source locators checked against the text: 8 (Wilkinson Prop. 7.4, 7.10, 7.11, 7.12, Def. 7.4, Cor. 7.4; von Luxburg–Franz Def. 2, Thm 3, printed pp. 8–9); 9 not readable (below).
- Library declarations opened at the pins: 17 of Tau Ceti cited in the contracts and 6 definitions (`wishartGram`, `wishartGramMeasure`, `chiSquaredMeasure`, `noncentralChiSquaredMeasure`, `noncentralFMeasure`, `studentTMeasure`), each with the hypotheses the README gives; 13 of Mathlib, by name and file, read from the pinned commit.
- Cross-roadmap citations resolved: 5, all on main (table above).
- Automatic checks: all passed at this head, the targeted build included; none set aside. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`.
- Elaboration: a scratch copy with each `sorry` replaced by `first | rfl | simp | infer_instance` gives exactly 10 errors, one per theorem, and none elsewhere: the statements elaborate and no theorem closes in one tactic. The 12 elaborated types were compared with the README statements; no binder is lost and none changed.
- Duplication by object: no Hotelling, Craig, Kac or Fieller statement in the pinned Mathlib or Tau Ceti, on main, or in another open roadmap; the one library overlap is the centred case of 2.4 (C01).
- Overlap check: read NoncentralQuadraticFormsAndGeneralizedCochran, WilksLambdaAndMANOVA, GaussianLinearModels, RandomProjectionsAndSketching, StandardDistributions; nothing shared: the two open roadmaps cite 2.1–2.4 and 3.1–3.3 here as a consumer and restate none, GaussianLinearModels owns the standard-Gaussian criterion (cited), StandardDistributions owns the laws.

Source independence: 13 passages compared with 2 sources (Wilkinson's notes, von Luxburg–Franz), none shared; largest share Ogawa–Olkin 2008 and Wilkinson's notes, 6 of 17 locators each; contents compared with Wilkinson ch. 7 (3.1 draws on §7.1 and §7.2, 3.2 and 3.3 split §7.3): independent; the text and contents of Ogawa–Olkin 2008 could not be read.

Research link: Layer 1 and 2.2 are the Craig–Sakamoto–Matusita theorem as surveyed by Ogawa–Olkin (2008, README); Layer 4 is the classical set that von Luxburg–Franz (2007, read) generalise geometrically and by bootstrap; Layers 2 and 3 are prerequisites of the open roadmaps on generalized Cochran theorems and on Wilks' Λ.

## Not verifiable

- Ogawa–Olkin 2008 (1.1: §2, (C), (O) and §3, (3.2); 2.2: §2, §5; 2.3: §7; 2.4: §3, (3.1)): the DOI resolves only to a paywalled page; no legal copy found.
- Styan 1969, Technical Report 122 (2.1: Theorems 2 and 3, p. 2; 2.2: Theorem 5, p. 6, and the attribution to Khatri 1963): held by the University of Minnesota Digital Conservancy, a host the sources service does not classify; not read.
- Fieller 1954 (named in 4.1 without a locator): not read.
- The pinned package directory was removed from the checkout while the review ran, after the Tau Ceti declarations had been opened and the probe elaborated; the Mathlib declarations were then read from the pinned commit of another clone, by file.

## Source issues

- **Error** in von Luxburg–Franz 2007 (arXiv:0711.0198v1) at Definition 2, printed p. 9: the source says that outside its two unbounded cases the set is the bounded interval between `l₁` and `l₂`; it should be a closed half-line when `q²` equals the exclusive threshold, where the formula for `l₁`, `l₂` divides by zero; affects nothing.

## For the human reviewers

- Scope: the subject is classical multivariate statistics (1930s–1960s). The located sources are one journal survey, a 1969 technical report, an arXiv preprint and course lecture notes; Hotelling 1931, Craig 1943, Fieller 1954 and Anderson's textbook are not cited with locators.
- Scope: Layer 3's only located source is R. Wilkinson's MATH3030 lecture notes, whose Proposition 7.12 (the `F` law of `T²`) is stated there without proof; the README proves it by its own route (3.2).
- Licence: Styan's report is held by the University of Minnesota Digital Conservancy, which the sources service does not classify; Wilkinson's notes were read from the author's own page, where no licence statement was looked for.
- Not tested: Ogawa–Olkin 2008, which shares the largest share of the locators (6 of 17), could not be read; the wording and the arrangement were not compared with it.
