# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at 8d62e66)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 201 changed lines since `8d192db`. Every passage the change adds or alters was read with its supplier sections and sources: the gap closures of §§2.3–2.6, 3.4 and 8.2, the supplier contracts, the new targets of §§2.5–2.6 (the rational cusp family without common zero, the comparison that makes its Fourier coefficients rational, and the decay estimate), and the locators that lost their extraction line numbers. The previous finding is repaired: the analytic Fourier expansion, Koecher's principle and the cusp criterion are now taken from SiegelModularForms §§2.2, 2.4 and 3.2, which state them, and the algebraic-to-analytic comparison for `g ≥ 2` is stated as part of the target of §2.5. No finding remains; there are two small corrections (one on untouched text) and two format notes, none blocking, and one question for the author. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says that SlopesOfHermitianVectorBundles' Downstream consumers paragraph "omits §3.4 (ii)"; at this head that paragraph names 3.4 (ii), and what is out of date in it is the gap it attributes to this roadmap

A reader of the two roadmaps together is told two different things. The Downstream consumers paragraph of SlopesOfHermitianVectorBundles says that Bost's semistability of the section lattices "rests on the invariance of the Harder–Narasimhan filtration under isometries (3.4 (ii)) and on the theta-group action; it is `gap:cubist-model-symmetric-ample` of FaltingsFinitenessAndIsogenyTheoremsPartII, addressed to ArakelovGeometryAndAbelianHeights §5.8". At this head this roadmap declares no such gap: §2.3 and the supplier contracts take the model and the isometric irreducible theta action from ArakelovGeometryAndAbelianHeights §5.10 and read the semistability off SlopesOfHermitianVectorBundles §3.4 (ii).

The smallest change: in the description, say that the paragraph still attributes a gap to this roadmap (it does not omit 3.4 (ii)); or, since that paragraph is a consumer line of a folder this pull request already edits, replace its clause by "FaltingsFinitenessAndIsogenyTheoremsPartII derives it from 3.4 (ii) and ArakelovGeometryAndAbelianHeights §5.10" and drop the sentence from the description.

## C02 — Untouched text: §§2.7 and 2.10 (their *Needs:* lines) and the supplier contracts cite GeometryOfNumbersAndQuadraticArithmetic §1.3, a section that roadmap does not have

An implementer who follows the citation for the real body minima and the upper product bound `(∏λ_i) μ(K) ≤ 2^d covol(L,μ)` finds nothing: Layer 1 of GeometryOfNumbersAndQuadraticArithmetic has the sections 1.1 (volume bounds) and 1.2 (squared-norm minima) only, at this head, at the merge base and on `main`, and its summary says that the upper half of Minkowski's second theorem "is Tau Ceti's `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` and is not restated". The statement itself is sound and owned: that declaration is in `TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean` at the pin, with `ZLattice.successiveMin_pos` and `ZLattice.monotone_successiveMin` in `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`, and SuccessiveMinima Layer 1 states the calculus of the body minima.

The change did not write these lines, so this is for a separate pull request: in the two *Needs:* lines and in the contract paragraph for GeometryOfNumbersAndQuadraticArithmetic, replace "§1.3" by the three pinned declarations (and SuccessiveMinima Layer 1 for the body minima), keeping §§0.2–0.3 as they are.

## N01 — The page range of Noot's Corollary 1.5 in §8.1

§8.1 cites "noot95, Corollary 1.5 proof pp 164–165"; the corollary and its proof (1.5–1.6) are both on p. 165, as the sentence this change adds two lines below says ("proof of Corollary 1.5, p. 165"). Proposition 1.3 and its proof are pp. 163–165, as §8.2 has it.

## N02 — AutomorphicBundles is cited in two numberings

§§2.5–2.6 write "§11.9 (B4.9)" and "§12.2 (B5.1a)" in the statement and "§§B4.2, B4.9, B5.1a" in the route, the *Needs:* line and the Layer 2 Dependencies. Both resolve (that roadmap maps B4 to Layer 11 and B5.1a to 12.2), but a reader who searches its headings finds only 11.2, 11.9, 12.2 and 12.14; the section numbers alone, or the pair everywhere, would do.

## Questions for the author

- The description's merge-order list gives, for this roadmap, "this pull request → #4628" only. The open revision that divides the remaining large layers into sections also changes this README and appears to conflict with this head in it. Is it meant to be in that line? Its head was not available to this review, so the conflict was not confirmed.

## Previous findings

- R01 (the analytic Fourier expansion cited to AutomorphicBundles sections that do not state it) — repaired. §2.6 now reads "its expansion converges absolutely on H_g (SiegelModularForms §2.2); its coefficients vanish unless T is positive semidefinite (Koecher's principle, SiegelModularForms §2.4, for g≥2 …); and they vanish at every singular T≥0 (… SiegelModularForms §3.2)", and §2.5 states "The comparison that makes the coefficients rational is part of this target", with its frames and its route. The *Needs:* lines of §§2.5–2.6, the Layer 2 Dependencies, Scope and ownership and a new contract subsection for SiegelModularForms carry the citation. The three sections state what is used (table below).
- N01 (extraction line numbers in locators; file line numbers after declaration names) — repaired: none remains in the README or in `Suggested.lean`; the two declarations that were given only by line are now named (`TauCeti.zHat.continuous_component`, `TauCeti.zHat.component_surjective`, both in `ZHat/Component.lean` at the pin).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.5 comparison: analytic `a_s(T)` equals the Fourier–Jacobi coefficient in the frame `∧dw_i/w_i` | `w_i=e(z_i)`; `g=1`, `Δ`, weight 12 | `dw_i/w_i=2πi dz_i`; monomial of degree `T` is `e(tr(Tτ))`; `Δ`: `1, −24` at `T=1,2` | Holds; frames agree |
| §2.5 Check: frame `dz^⊗12` gives irrational coefficients | `Δ`, `T=1,2` | `(2πi)¹²=(2π)¹²` since `i¹²=1`; coefficients `(2π)¹²`, `−24(2π)¹²` | Check true, separates the two frames |
| §2.5 existence: rational cusp family, no common zero | `g=1`: `A₁^*=ℙ¹`, `m=12`; general `g` via ample `L` | `g=1`: `Δ` alone, zero-free on `H`; general: `D(s)⊂A_g` cover, finitely many, `s^(N/j)` keeps `D(s)` | Holds; each input cited (§5.0b, 11.2, 11.9, SMF §3.2) |
| §2.6 decay `\|u\|≤M exp(−πδ tr y)`, `M=Σ\|a(T)\|exp(−πδ² tr T)` | `T>0` half-integral; `g=1`, `T=n`, `y=δ` | `t_ii y_i ≥ ½y_i+½δt_ii` from `t_ii≥1`, `y_i≥δ`; `g=1`, `y=δ`: `2πnδ ≥ πδ²+πδ²n` iff `2n ≥ δ(1+n)`, true for `δ≤1`, `n≥1` | Holds; `M` is the series at `i(δ²/2)·1` in absolute values |
| §2.6 bound `y_i ≤ C D max(1,h_F)` | combine §2.5 and decay | `πδ tr y ≤ log M + C_g D max(1,h_F)`; `y_i ≤ tr y` | Holds, `C=C(g,δ)` |
| §2.3 and contracts: section lattice semistable via Slopes §3.4 (ii) | first Harder–Narasimhan step under theta action | `E_{≥μ̂_max}≠0`, stable under isometric automorphisms, action irreducible ⇒ all of `E_K` | Holds; §5.10 supplies action and irreducibility |
| Contract: symmetric-power constant of Slopes §4.5 (b2) | `r=1,2,3`; `Sym²(ℤ²)` | `0`; `2 log 2`; `log 3+3 log 2≈3.18` vs `2 log 3≈2.20`; `½log 2 ≤ 4 log 2` | "equals `2 log r` for `r≤2`" true; Checks agree |
| Contract: rescaling squared norms by `c₀` | trivial line, `c₀=4` | norm `×2=e^(−c)`, `c=−log 2`; slope `−log 2=−½ log 4` | Agrees with Slopes §2.1 and Arakelov §1.3 |
| Contract: degree identity of §5.10 at type (1,2), power `n` | rank `2n²` vs principal `n²` | `¼log(2n²/(2π)²)−¼log(n²/(2π)²)=¼log 2` | Check true |
| §3.4 with §R02.4.8 | supplier statement read | cyclic `E/F` of degree `n`, `D=⊕uⁱE`, `uⁿ=a∈Fˣ`, every `n` | States exactly the presentation used |
| §8.2 with §A6.40 | `ℤ→ℤ[i]`, `n=2` | cokernel `≅ℤ`; `2φ∈ℤ` forces `φ∈ℤ` | Holds; Noot's 1.6 uses the same torsion-freeness |
| 1.2 Rosati length | `v=[−1]` | `q=Tr(1)=2g`, `ℓ=√(2g)`; mz20 remark after Lemma 4.1 gives `ℓ(n)=√(2g)n` | Locator and normalisation confirmed |
| 1.3 Rosati discriminant | `ℤ[i]`, basis `1,i` | Gram `[[2,0],[0,2]]`, det 4 | Agrees with Conventions; mw94 Lemma 2.1 p. 2, mz20 p. 655 |
| 1.4 submultiplicativity | `v=w=[n]` | `2gn⁴ ≤ 4g²n⁴` | mw94 Lemma 2.2, p. 3 |
| 1.8 weak Siegel bounds | `v=[n]` | `a=nI`: `n ≤ C√(2g)n`; `b=c=0` | mz20 Lemma 4.1, pp. 653–654; hypotheses match (23), `\|x\|≤δ⁻¹` |
| 2.1 minimal period subvariety | `ω=0` | `G_0=0`, `Δ_L(0)=1` | mw94 §4, p. 6, (4.1) |
| 2.7 short period bases | `B=0` | empty basis | mw93-isog Lemmas 4.1–4.2, pp. 5–6 |
| 2.9 endomorphism discriminant | non-CM elliptic curve | `D_λ(ℤ)=Tr(1)=2` | mw94 Theorem p. 1; mz20 Lemma 4.4, p. 657 |
| 2.10 short off-diagonal isogeny | `A=B=E`, `f=f̃=1` | `ℓ(v)²=Tr(1_{E×E})=4` | mz20 Lemma 4.2, pp. 655–656 |
| 3.5 class-index bound | `O=ℤ[2i]`, `M=ℤ[i]`, `e=1` | `\|disc\|=16`, bound 4, least index 2 | mw95 Class Index Lemma, p. 8 |
| 4.2 product discriminants | `End=ℤ`, `m=1` | `(−1)·2⁴·1=−16=disc M₂(ℤ)` | mw95 Lemma 5.1, p. 17 |
| 5.2 simple factorization | `A` simple | identity, degree 1 | mw95 Theorem I, p. 5; closing remark p. 23 for `max{d,h}` |
| 5.4 relative-field estimate | `K=k̄` | `k₁=k(A[3],A*[3])∩K`, degree bounded in `g` | mw95 Lemma 7.2, p. 22, and p. 23 |
| 5.5 geometric isogeny | form of bound | `N ≪_g max(h_F,[k:ℚ])^{c_g}` | ts18 Theorem 2.3, pp. 382–383; mw95 Theorem II, p. 6 |
| 7.2 adelic product comparison | `U′=U` | `Ẑ[U′]=∏_ℓ ℤ_ℓ[U′]` | ry25 proof of Theorem 4.7, p. 261; deligne84 Théorème 2.7 |
| 8.1 Tate over finitely generated fields | `E/ℚ(t)`, `End=ℤ` | rank 1 on both sides | noot95 1.5–1.6, p. 165, citing [FW, VI, 3] |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianSchemesAndArithmeticModuli §§A5.1, A5.2–A5.4, A6.10–A6.12 | yes | yes | untouched citation; lattice `Λ=ker exp`, Riemann forms and types; characteristic polynomial and trace, also on the Tate module |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.9, A6.10–A6.12, A6.14 | yes | yes | untouched citation; `α†=λ⁻¹α^∨λ` on `End⁰`; `Tr` with `Tr(1)=2g`; `Tr(αβ†)` symmetric positive definite |
| 1.3 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | untouched citation; `Hom(A,B)` free of rank `≤4 dim A·dim B` |
| 1.3 | GeometryOfNumbersAndQuadraticArithmetic §0.3 | yes | yes | untouched citation; covolumes of projections, duals and primitive intersections in a real inner-product space |
| 1.5 | AbelianSchemesAndArithmeticModuli §§A5.1, A6.1, A6.6 | yes | yes | untouched citation; degree of a homomorphism (0 off isogenies); homogeneous polynomial of degree `2g` on `End⁰` |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A6.1, A6.6 | yes | yes | untouched citation; as for 1.5 |
| 1.7 | AbelianSchemesAndArithmeticModuli §§A5.2–A5.4 | yes | yes | untouched citation; Riemann forms, Appell–Humbert, symplectic bases and types |
| 2.1 | EllipticCurveModularityPartII §6.0f | yes | yes | untouched citation; defines the minimal period subvariety `A_ω` over an algebraically closed `K⊆ℂ`, existence by Cartier; names this roadmap as consumer |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.4, A5.1, A5.2–A5.4 | yes | yes | untouched citation; ample vanishing, `h⁰=χ=c₁(L)^g/g!`; uniformization; restricted Riemann form |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A3.3, A5.2–A5.4, A6.5 | yes | yes | untouched citation; quotients by finite locally free subgroups; Poincaré reducibility |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A5.1–A5.4 | yes | yes | untouched citation; exponential, periods, line sections, intersection degree |
| 2.3 | ArakelovGeometryAndAbelianHeights §§1.1–1.6, 2.4, 2.7, 3.4, 5.8 | yes | yes | untouched citation; §1.3 rescaling law read |
| 2.3 | ArakelovGeometryAndAbelianHeights §5.10 | yes, at this head | yes | model, cubist extension, rank `χ(L)`, degree identity, isometric irreducible theta action, base change |
| 2.3 | ArakelovGeometryAndAbelianHeights §3.7 | yes | yes | semistable tangent bundle; `t̄(A,L^{⊗m})=t̄(A,L)(−½ log m)` |
| 2.3 | SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.4, 3.5, 4.5 (in RiemannHypothesisForDirichletLFunctions) | yes, all nine | yes | heights of maps; quotient norms on `Symⁿ`; rescaling; attained `μ̂_max`; duality; 2.4 (a); 3.4 (ii); base change; 4.5 (b2) |
| 2.4 | ArakelovGeometryAndAbelianHeights §§3.4, 3.7, 5.8, 5.10 | yes | yes | as for 2.3 |
| 2.4 | SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.4, 3.5, 4.5 (in RiemannHypothesisForDirichletLFunctions) | yes | yes | as for 2.3 |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A5.2–A5.4 | yes | yes | untouched citation; as for 2.3 |
| 2.5 | ArakelovGeometryAndAbelianHeights §3.4 | yes | yes | untouched citation; stable height |
| 2.5 | ArakelovGeometryAndAbelianHeights §§5.0a–5.0b, 5.7–5.8 | yes | yes | Mumford chart, level pullback preserves charts; `A_g^*` over `ℤ`, ample `L`, `π^*L≅ω̄^m`; theta height and comparison |
| 2.5 | AutomorphicBundles §§B4.2, B4.9 (= 11.2, 11.9) | yes | yes | cusp sections as kernel of restriction to the reduced boundary; analytic comparison |
| 2.5 | AutomorphicBundles §B5.1a (= 12.2); §B5.13 (= 12.14) for `g=1` | yes | yes, as the algebraic expansion | analytic identification for `g≥2` now a target of §2.5; rank-one Tate and analytic comparison |
| 2.5 | SiegelModularForms §§2.2, 3.2 | yes, on `main` | yes | expansion over half-integral `T`, unique coefficients; at `Γ_g` cuspidal iff `a(T)=0` for singular `T≥0` |
| 2.6 | SiegelModularForms §§2.2, 2.4, 3.2 | yes | yes | as for 2.5; Koecher for `g≥2`, arithmetic `Γ`, stated to fail for `g=1`, as §2.6 allows for |
| 2.6 | AutomorphicBundles §11.9 (B4.9) | yes | yes | analytic comparison of cusp sections |
| 2.6 | ArakelovGeometryAndAbelianHeights §§5.7–5.8 | yes | yes | untouched citation; theta height, comparison with stable height, matrix lemma |
| 2.7 | AbelianSchemesAndArithmeticModuli §A5.1 | yes | yes | untouched citation; period lattice |
| 2.7 | GeometryOfNumbersAndQuadraticArithmetic §1.3 | no | — | untouched citation; Layer 1 of that roadmap has only 1.1 and 1.2 at this head, at the merge base and on `main` (C02) |
| 2.7 | SuccessiveMinima §1.5 | yes | yes | untouched citation; numbered item of Layer 1: one real basis of lattice vectors attaining all minima; body need not be symmetric |
| 2.7 | HeightsAndUnits Layer 2, §2.1 (in Completed) | yes | yes | untouched citation; a lattice basis from the minima, for a discrete lattice and a convex symmetric body with interior |
| 2.7 | ArakelovGeometryAndAbelianHeights §§3.4, 5.7–5.8 | yes | yes | untouched citation; as for 2.6 |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.6, A3.11, A4.1, A6.20 | yes | yes | untouched citation; principal quotient `u` with `deg u=h⁰(L)` over an algebraically closed field; `Hom` defined over `K(A[n],B[n])`, `n≥3` |
| 2.8 | ArakelovGeometryAndAbelianHeights §§3.4, 4.4 | yes | yes | untouched citation; `|h(B)−h(A)|≤½ log d`, also for stable heights |
| 2.9 | HeightsAndUnits Layer 2, §2.1 (in Completed) | yes | yes | untouched citation; as for 2.7 |
| 2.9 | SuccessiveMinima §0.1 | yes | yes | untouched citation; Gram determinants and Hadamard: `‖det_b(v)‖≤∏‖v_i‖` |
| 2.9 | AbelianSchemesAndArithmeticModuli §A6.20 | yes | yes | untouched citation; as for 2.8 |
| 2.10 | GeometryOfNumbersAndQuadraticArithmetic §1.3 | no | — | as for 2.7 (C02) |
| 2.10 | SuccessiveMinima §1.5 | yes | yes | untouched citation; as for 2.7 |
| 2.10 | HeightsAndUnits Layer 2, §2.1 (in Completed) | yes | yes | untouched citation; as for 2.7 |
| 2.10 | AbelianSchemesAndArithmeticModuli §§A6.1, A6.6, A6.8 | yes | yes | untouched citation; degree polynomial; `End⁰(A)≅∏M_{n_i}(D_i)` |
| 2.11 | ArakelovGeometryAndAbelianHeights §4.4 | yes | yes | untouched citation; as for 2.8 |
| 2.11 | AbelianSchemesAndArithmeticModuli §§A6.1, A6.6, A6.8 | yes | yes | untouched citation; as for 2.10 |
| 3.1 | SemisimpleAlgebras Layers 2–3, 6 (in RepresentationTheory) | yes | yes | untouched citation; Artin–Wedderburn with uniqueness; double centralizer; Brauer group and splitting fields |
| 3.2 | SemisimpleAlgebras Layers 2–3, 6 (in RepresentationTheory) | yes | yes | untouched citation; as for 3.1 |
| 3.4 | SemisimpleAlgebras Layers 2–3, 6 (in RepresentationTheory) | yes | yes | untouched citation; as for 3.1 |
| 3.4 | ArithmeticGaloisDuality §R02.4.8 | yes | yes | cyclic presentation, every degree |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A6.4, A6.8 | yes | yes | untouched citation; simple abelian varieties, `End⁰` a division algebra; isotypic decomposition of `End⁰` |
| 4.1 | AbelianSchemesAndArithmeticModuli §§A6.4, A6.7 | yes | yes | untouched citation; as for 3.6 and 1.3 |
| 4.2 | AbelianSchemesAndArithmeticModuli §A6.8 | yes | yes | untouched citation; as for 2.10 |
| 4.3 | AbelianSchemesAndArithmeticModuli §§A6.1, A6.6 | yes | yes | untouched citation; as for 1.5 |
| 4.4 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.4 | yes | yes | untouched citation; `f=[n]∘h` iff `f` kills `A[n]`; quotients |
| 4.5 | ArakelovGeometryAndAbelianHeights §§3.5, 6.1, 6.2 | yes | yes | untouched citation; `h_st` of products, duals, powers; Zarhin product principally polarized; `h_st((A×A^t)^4)=8h_st(A)` |
| 4.6 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | untouched citation; complement `B′` with `B×B′→A` an isogeny |
| 4.6 | ArakelovGeometryAndAbelianHeights §§3.5, 6.5 | yes | yes | untouched citation; `h_st(A)≥c(g)` |
| 4.7 | ArakelovGeometryAndAbelianHeights §§3.5, 6.5 | yes | yes | untouched citation; as for 4.6 |
| 5.1 | ArakelovGeometryAndAbelianHeights §§6.1, 6.2 | yes | yes | untouched citation; as for 4.5 |
| 5.1 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | untouched citation; quotients |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | untouched citation; as for 4.6 |
| 5.2 | ArakelovGeometryAndAbelianHeights §4.4 | yes | yes | untouched citation; as for 2.8 |
| 5.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4 | yes | yes | untouched citation; as for 4.4 |
| 5.3 | ArakelovGeometryAndAbelianHeights §4.4 | yes | yes | untouched citation; as for 2.8 |
| 5.4 | AbelianSchemesAndArithmeticModuli §§A6.20, A6.25 | yes | yes | untouched citation; full-level descent of homomorphisms; relative Hom and extension over normal bases |
| 5.5 | ArakelovGeometryAndAbelianHeights §3.4 | yes | yes | untouched citation; stable height |
| 5.5 | AbelianSchemesAndArithmeticModuli §A6.25 | yes | yes | untouched citation; as for 5.4 |
| 6.1 | EllipticCurveModularityPartII §6.0f | yes | yes | untouched citation; geometric isogeny of degree `≤10⁷d²(max{h_F,985}+4 log d)²`, every `d≥1`, CM included |
| 6.1 | ArakelovGeometryAndAbelianHeights §5.9 | yes | yes | untouched citation; `h_st(E)≤h(j)/12+3` in Faltings’ normalisation |
| 7.1 | AbelianSchemesAndArithmeticModuli §§A4.1, A5.1, A6.22 | yes | yes | untouched citation; integral Tate module; coefficient Hom spaces |
| 7.2 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | untouched citation; Serre’s independence: over some finite `L/K` the adelic image is `∏U_ℓ` |
| 7.3 | AbelianSchemesAndArithmeticModuli §§A5.1, A6.7 | yes | yes | untouched citation; `Hom⊗ℤ_ℓ→Hom(T_ℓ,T_ℓ)` injective |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems §§R28.4.5–R28.4.6 | yes | yes | untouched citation; number fields: semisimple `V_ℓ`, integral Tate comparison for End and Hom |
| 7.4 | ArithmeticGaloisRepresentations §5.8 | yes | yes | untouched citation; compact `P≤GL_n(E)`: normal open uniform pro-`ℓ` subgroup, the one the route of 7.4 uses |
| 7.5 | AbelianSchemesAndArithmeticModuli §§A4.1, A6.7 | yes | yes | untouched citation; as for 7.1, 7.3 |
| 7.6 | FaltingsFinitenessAndIsogenyTheorems §R28.6.7 | yes | yes | untouched citation; integral commutant generated at almost all primes, number fields |
| 7.7 | FaltingsFinitenessAndIsogenyTheorems §R28.6.7 | yes | yes | untouched citation; as for 7.6 |
| 8.1 | FaltingsFinitenessAndIsogenyTheorems §§R28.4.5–R28.4.6 | yes | yes | untouched citation; as for 7.4 |
| 8.1 | AbelianSchemesAndArithmeticModuli §§A6.25, A6.7, A3.3–A3.4, A4.1 | yes | yes | untouched citation; as for 5.4, 7.3, 4.4, 7.1 |
| 8.1 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | untouched citation; Noot’s specialisation |
| 8.1 | InverseGaloisAndArithmeticFundamentalGroups §§IG.2.4, IG.2.6 | yes | yes | untouched citation; Hilbert subsets and Hilbertian fields; full-group specialization |
| 8.1 | ArithmeticGaloisRepresentations §§5.8, 6.4a | yes | yes | untouched citation; compact subgroup charts; Frattini detection of full image when `Φ(P)` is open |
| 8.2 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | untouched citation; as for 8.1 |
| 8.2 | InverseGaloisAndArithmeticFundamentalGroups §§IG.2.4, IG.2.6 | yes | yes | untouched citation; as for 8.1 |
| 8.2 | AbelianSchemesAndArithmeticModuli §§A6.7, A6.40 | yes | yes | no `n`-torsion in the cokernel; saturation of Hom under specialization, torsion-free in characteristic 0 |
| 8.3 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | untouched citation; as for 7.2 |
| 8.3 | ArithmeticGaloisRepresentations §7.6 | yes | yes | untouched citation; Zariski closure of a subgroup of `G(K)` and identity component |
| 8.4 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | untouched citation; as for 7.2 |

- Source locators checked against the text: 21 (mw94-preprint §§1, 2, 4, 5; mw93-isog-preprint Lemmas 4.1–4.2; mz20 (21)–(22), Lemmas 4.1–4.4; mw95 Theorems I–II, Class Index Lemma, Lemmas 5.1, 7.2, p. 23; ts18 Theorem 2.3; ry25 Theorem 4.7 and §4.6.1; deligne84 Théorème 2.7; noot95 1.3–1.6; gr14 introduction p. 344; bost95 Proposition 5.3 and the start of §5.3, p. 138).
- Library declarations opened at the pin: 2 (`TauCeti.zHat.continuous_component`, `TauCeti.zHat.component_surjective`, in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/Component.lean`).
- Cross-roadmap citations resolved at this head: 85 rows above, one per changed section and roadmap cited (one does not resolve: C02); LevelOneAutomorphicFormsForClassicalGroups §6.1 and AutomorphicBundles' numbering key (B4 = Layer 11, B5.1a = 12.2) opened as well. The suppliers ArithmeticGaloisDuality, AbelianSchemesAndArithmeticModuli, ArakelovGeometryAndAbelianHeights and SlopesOfHermitianVectorBundles are unchanged since the head the previous review read.
- Record against the merge-base README: 8 layers, none removed or retitled; no item removed; no Lean declaration removed, added or restated. The supplier-contract subsection for ClassFieldTheory is replaced by one for ArithmeticGaloisDuality and one is added for SiegelModularForms, as the description says.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. SiegelModularForms is on `main`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): two `sorry` warnings (lines 47 and 68), nothing else. Elaborated types compared with the README statements of `class_index_bound` and `elliptic_isogeny_j_height_bound`: no binder lost, nothing changed.
- Automatic checks: all passed on this head; no gap token and no contract sentence asking a supplier for a statement remains.
- Pull request's text: the paragraph on this roadmap states the closures as the head has them, SiegelModularForms as a further new supplier included; one sentence is imprecise (C01). No change outside roadmap folders.

Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles, FaltingsFinitenessAndIsogenyTheorems. Cubist models and section lattices: owner ArakelovGeometryAndAbelianHeights §5.10, cited. Invariance of Harder–Narasimhan steps and the slope statements: owner SlopesOfHermitianVectorBundles, cited. FaltingsFinitenessAndIsogenyTheorems shares none of the changed objects. Beyond the three lists: the Fourier expansion, Koecher's principle and the cusp criterion are owned by SiegelModularForms and cited; the rational cusp family without common zero, the level-one comparison of expansions for `g ≥ 2` and the decay on `y ≥ δ diag(y)` are stated nowhere else (AutomorphicBundles leaves that comparison to its consumers) and stay here.

Source independence: changed passages only; 7 passages compared with 5 sources (mz20, noot95, mw94-preprint, mw95, ry25), none shared; largest share mw95, 21 of 102 locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem; Layers 3–5 are the Masser–Wüstholz endomorphism, isogeny and factorization estimates (mw94-preprint, mw95); Layers 7–8 give the uniform integral Tate bound that Richard–Yafaev (ry25, 2025) use. Rests on the README's summary and the sources read.

## Not verifiable

- mw93-periods and mw95-refine (waived), igusa and fw84 (uncertified): Lemmas 8.4 and 8.6 and equation (7.4) of the periods paper were checked only as mz20 quotes them; the decay estimate attributed to Igusa's Lemma 20 was checked by direct computation.
- The other open revision of this README: its head was not among the files available, so the conflict and the order were not checked (question above).

Automatic checks set aside as false positives: the report that SuccessiveMinima §1.5 is defined only by an open revision (on `main`, 1.5 is a numbered item of its Layer 1, so the citation resolves); the report that AutomorphicBundles has no B4.2 (that README maps B4 to Layer 11, so B4.2 is its §11.2); the report that `ScalarFourierJacobi.torsorDescription` is found nowhere (it is the name AutomorphicBundles gives its own target §12.2, cited here as that supplier's).

## Source issues

- none

## For the human reviewers

- none
