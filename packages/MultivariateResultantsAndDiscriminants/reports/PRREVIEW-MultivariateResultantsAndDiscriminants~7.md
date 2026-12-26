# Review of MultivariateResultantsAndDiscriminants (pull request #7190 at af95a8c)
**Verdict:** accepted

**Summary.** Accepted: no finding. The two false sentences on the permutation rule of §3.4 are repaired, as are both small corrections and the three format notes of the previous review, and every statement I recomputed at this head holds, including the degenerate cases `n = 0` and `n = 1`, the passage to every coefficient ring in §3.7 and the primitivity argument of §6.1. There is one small correction (§3.3 gives no route for the two divisibility rules) and one format note, neither blocking. Nothing new is left for a human to decide.

## C01 — The route of §3.3 gives no argument for the two divisibility rules, only section numbers of the memoir that was not read

An implementer of `resultant_dvd_of_le` and `resultant_pow_dvd` finds in the proof route (lines 446–447) only "Divisibility is Jouanolou's §5.6 and generalized divisibility his Proposition 6.2.1", and the References say that the memoir was not read; §6.6 rests on the second rule. Both statements are sourced (Busé–Dedieu, (1.8); Busé–Mourrain, §2.1.2, divisibility) and both hold on the instances I computed: for `n = 1`, `bX^e ∈ (aX^d)^μ` gives `a^μ ∣ b`; for generic linear forms `L₀, L₁` with determinant `Δ`, `G = (L₀L₁, L₀² + L₁²)` and `μ = (2, 2)`, multiplicativity and elementary transformations give `Res(G) = Res(L₀, L₁²) Res(L₁, L₀²) = Δ⁴ = Res(L)^{∏ μ}`.

Plain divisibility has a route from what the roadmap already proves, and the section would say it: for generic `F` and `G i = ∑_j h_{ij} F j` with generic forms `h_{ij}` of degrees `e i − d j`, `Res(G)` is a degree-zero inertia form of `G` (§2.1, inertia), hence of `F`, since `(G) ⊆ (F)`; so it lies in `(Res F)` (§2.1, flat coefficient rings), and the statement follows by specialization. For generalized divisibility, either a route, or one clause saying that its proof is Jouanolou's Proposition 6.2.1 and was not checked.

## N01 — Gelfand–Kapranov–Zelevinsky is named as a classical source and has no entry

The opening of the References (line 1206) names "Gelfand–Kapranov–Zelevinsky" among the classical sources; the list below it has no such entry and no target cites it. Add the entry, or drop the name.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `8ac4a11`, had two findings, two small corrections, three format notes and one question.

- R01 (docstring of `resultant_perm`) — repaired: it now reads "Permuting the forms, with their degrees, while the variables stay in place multiplies the resultant by the sign of the permutation to the power `∏ d i`", which is the statement under it.
- R02 (route of §3.4) — repaired: "`F ∘ e` is the renaming along `e⁻¹` of the forms `rename e ∘ F`". Recomputed with the renaming of the same section: `j ↦ rename e⁻¹ (rename e (F (e j))) = F (e j)`, degrees `d ∘ e`.
- C01 (description written for an earlier head) — repaired: the description lists Demazure among the sources read, says that §3.7 proves the statement over every ring, says that every locator into the memoir is one under which Busé–Jouanolou, Busé–Mourrain or Busé–Dedieu cite it, and has a paragraph on Resultants.
- C02 (scope sentence on Resultants) — repaired: the bullet now says that §4.7 there "restates for the equation of that divisor the statements of §3.7 … §3.7 here owns those statements".
- N01 (`n = 0` in the route of §2.1) — repaired: "For `n = 0` there is no coefficient, `ℤ[U] = ℤ`, every ideal in question is the unit ideal and `r = 1`".
- N02 (order of the Lean file) — repaired: the statements of §§3.1, 3.2, 3.6 and 3.7 stand under `/-! ## Layer 3 -/`.
- N03 (link to a folder main does not have) — repaired: Resultants is named in prose, with no link.
- Question (where the locators (3.3.7)–(3.3.9) and §5.2 of the memoir come from) — settled: both are removed, and each of the fourteen locators into the memoir that remain was found in a source read (below).
- For the human reviewers (unnumbered) — not repaired: deferred (D01)

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 generic forms, specialization | `d = (1,1)`, `σ = Fin 2`; `![X₀ + 1, X₁]` | 4 coefficients; `X₀ + 1` read as `X₀` | holds | none |
| 1.2 inertia forms; primality | `n = 0`; `f = (X₀, X₀)`; Busé–Jouanolou (2.1.1)–(2.1.4) | unit ideal, not prime, Lean has `[Nonempty σ]`; `resultantIdeal = ⊥`, `X₀·1 ∈ (f)`, `1 ∉` inertia ideal | holds | none |
| 1.3 Koszul, regularity, Hurwitz | order of the induction; `#S = 0`; `S = σ` | Reg(m) ⇒ Hur(m) ⇒ Reg(m+1), Hur(m) uses Reg(m) in `n − 1` variables with `m ≤ n − 1`; zero ideal; determinant not in `(F)` | holds | none |
| 2.1 existence, uniqueness | `n = 0`; `σ = Unit`, `d = 0`; `d = (0,0)`; `d = (m,0)` | `r = 1`; `r = U`; `(U₀, U₁)` not principal; `r = U`, value `c` against `c^m` | holds | none |
| 2.2 primality over `ℤ` | `n = 1`; `n = 0` | `U`, prime; `1`, not prime, excluded by `[Nonempty σ]` | holds | none |
| 3.1 multihomogeneity, multiplicativity | exponents in (c); `Res(X₀X₁, X₀+X₁)`; count in (a) | `T_i^{∏_{k≠i}d_k} ∏_{j≠i} T_j^{d_i ∏_{k≠i,j} d_k} = ∏_j T_j^{∏_{k≠j}d_k}`; `1·(−1) = −1`; `∏_{j≠i} d_j` rows | holds | none |
| 3.2 scaling, isobarity | `Res(X₀², tX₁³)`; `d = (m,0)` | `t²`; `t c` against `t^m c`, so `hd` is needed | holds | none |
| 3.3 divisibility, linear changes | `n = 1`; `G = (L₀L₁, L₀²+L₁²)`, `μ = (2,2)`; `μ i = 0` | `a^μ ∣ b`; `Res(G) = Δ⁴ = Res(L)⁴`, base change gives `Δ⁴·1` too; exponent `0`, trivial | holds | C01 |
| 3.4 permutation, renaming | 3-cycle; swap on `(X₀^m, X₁^n)` | `rename e⁻¹ (rename e (F (e j))) = F (e j)`; `(−1)^{mn}` | holds | none |
| 3.5 base change, hyperplane | `n = 1`: `aX^d`, `bX^e`; hyperplane `n = 0`, `n = 1` | `ab^d` both sides; `1 = 1`; coefficient of `X₀^m` both sides | holds | none |
| 3.6 vanishing, radical | `σ` empty; `(X_i^N a)`; common zero `x` | `Res = 1 ≠ 0`, no `x ≠ 0`; `a^{nN^{n−1}}`; `x_i^N a = 0` gives `a = 0` | holds | none |
| 3.7 every coefficient ring | snake lemma; `ℤ/4`, `n = 1`; `n = 0`; zero ring | `C[p] ↪ ker(A′/p → B_j/p) = 0`; `k[U]/(U) = ℤ/4` not a domain; both sides `⊤`; statement true, `[Nontrivial k]` harmless | holds | none |
| 4.1 chart algebra | coefficient of `c^D` in `p_k`; `r = 0`; `r = 1` in (c) | `(−1)^D ρ₀`; dimension `1`, empty product; exponent `∏_{j≠i} d_j = 1 > 0` | holds | none |
| 4.2 norm formula | step (d); `F₁ = X₁`; `F₁ = X₀ − aX₁`, `G = X₀ − cX₁` | `q ρ₀^e = 1`; `0` against `(−1)^e`, so `ρ₀ ≠ 0` is needed; `a − c` both sides | holds | none |
| 4.3 Poisson | `n = 0` in Lean; `(X₀², X₁−X₂, F₃)` | `c = 1·c¹`; `F₃(0,1,1)²`, multiplicity `2` | holds | none |
| 4.4 Macaulay | `d = (1,1)`, `t = 2`; `σ` empty; D'Andrea §3.4 | `a(ae−bc)`, minor `a`; `1 = 1·1`; source has every `t > ∑(d_i − 1)` | holds | none |
| 5.1 one variable | `5X³`; `d = 0` | `5`; `c`, so no `hd` is needed | holds | none |
| 5.2 two variables | `(aX₀+bX₁, cX₀+eX₁)`; `Res(F, X₁)` | `ae − bc`; `(−1)^m·(−1)^m·F(1,0)` = coefficient of `X₀^m` | holds | none |
| 6.1 definition, primitivity | `a(1,d)`, `a(2,d)`, `a(3,2)`; `n = 0`; quadrics; `p ∣ d` with `d = 2` and `d ≥ 3`; `c(2,d)` | `1`, `d−2`, `1`; `D = 1`; `4`, `−1`; `X₂ = X₄ = ⋯ = 0`, `X₃ = ⋯ = X₁`, `f = X₁²`; `d^{d−2}` | holds | none |
| 6.2 formal properties | `r = 1`, `d = 2`; exponents; `n = 0` | `Res(2aX₀+bX₁, f) = (2a)² f(−b/2a, 1) = a(4ac−b²)`; `(d−1)^n + (d−1)^{n−1} = d(d−1)^{n−1}`; `t⁰` | holds | none |
| 6.3 vanishing | `X₀²+X₁²` and `X₀X₁` over `𝔽₂`; `n = 1`; solving for the coefficients | `0`, singular at `(1,1)`; `−1`, smooth; `c = 0` both; `∂_i f` has `U_{X_iX_j^{d−1}} X_j^{d−1}`, no other solved coefficient | holds | none |
| 6.4 irreducibility | `n = 2`, `d = 2` and `d = 3` over `𝔽₂`; Busé–Jouanolou, Theorem 4.26 | `b²`; `(bc + ad)²`; `c` is a square by descent from `𝔽₂` | holds | none |
| 6.5 binary forms | `d = 2` | `F(1,0)·Disc = a(4ac−b²) = Res(F, ∂₀F)` | holds | none |
| 6.6 base change | `n = 1`: `aX^m`, `bX^e`; `n = 0` | `ab^m ∣ ab^m`; `1 ∣ 1` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | GroebnerEliminationAndBezout §6.3 | yes, on main | yes: leading forms of finite codimension give a finite-dimensional quotient of dimension `∏ deg fᵢ`, over any field | the route shows `F̄ᵢ ≠ 0`, so the leading form of `f̃ᵢ` is `F̄ᵢ` |
| 4.3 | ZeroDimensionalIdeals §2.1 | yes, on main | yes: `pointMultiplicity I a` | realized in the pinned Tau Ceti |
| 4.3 | ZeroDimensionalIdeals §2.3 | yes, on main | yes: `charpoly_lmul_eq_finprod`, `K` algebraically closed, finite-dimensional quotient | both hypotheses are in §4.3 |

- Downstream use: the resultant of `n` forms over any ring with its characterization (Summary), 6 clauses: index type and positive degrees → Conventions 1–2; generic forms → §1.1; degree-zero inertia ideal → §1.2 on Mathlib `Submodule.colon`; normalized generator → §2.1; every ring → §3.7; specialization → §2.1 `resultant`.
- Downstream use: the Poisson formula (Summary), 5 clauses: last variable → Conventions 7, Tau Ceti `TauCeti.dehomogenize`; no zero at infinity → hypothesis of §4.3; finiteness → §4.1, Tau Ceti `Ideal.finite_zeroLocus`; multiplicity → ZeroDimensionalIdeals §2.1; product → §4.2 and ZeroDimensionalIdeals §2.3.
- Downstream use: `Disc(f) = 0` exactly at a singular point over `K̄` (Summary), 4 clauses: discriminant → §6.1; `K̄` → Mathlib `AlgebraicClosure`; partial derivatives → Mathlib `MvPolynomial.pderiv`; criterion → §6.3. All three are stated in `Suggested.lean` and elaborate.
- Source locators checked against the text: 66 in 5 sources (Busé–Jouanolou arXiv v1: 27; the 14 locators into Jouanolou's memoir, each found in Busé–Jouanolou, Busé–Mourrain or Busé–Dedieu; Busé: 9; Busé–Dedieu: 7; Busé–Mourrain §2.1.2: 7 rules; D'Andrea §3.4 with (27), (28): 2). Every target of the sample that has a locator has one among these.
- Library declarations opened at the pins: 40, among them `MvPolynomial.binaryResultant` and five of its lemmas (`TauCeti/RingTheory/Polynomial/Resultant/BinaryForm.lean`), `Polynomial.formDiscr`, `Polynomial.formDiscr_homogSubst`, `MvPolynomial.linearSubst`, `TauCeti.dehomogenize`, `Module.free_of_finrank_fiber_eq`, `MvPolynomial.pointMultiplicity`, `MvPolynomial.charpoly_lmul_eq_finprod`, `Ideal.finite_zeroLocus`, `TauCeti.exists_homogeneous_coordinate_certificate`, `Finsupp.fintypeDegreeEq`, Mathlib `LinearMap.lTensor_injective_of_exact_of_flat`, `IsDedekindDomain.flat_iff_torsion_eq_bot`, `Polynomial.notMem_nonZeroDivisors_iff`, `Polynomial.resultant_C_zero_right`, `Matrix.adjugate_mul`. Neither library declares inertia forms, a resultant of `n` forms or a Macaulay matrix; the two declarations of the same short name in Mathlib (`Polynomial.resultant`, `Polynomial.resultant_eq_zero_iff`) are univariate.
- Cross-roadmap citations resolved on main: 16 (the two suppliers, three sections; ArithmeticDynamics §§0.4, 0.9, 0.10, 0.12, 0.13, 0.15; SymmetricPolynomialsAndBinaryForms §5.4; AnalyticNumberTheoryPartII §5.4; ArithmeticStatisticsPartI §0.3; AlgebraicModuliForArithmeticGeometry §1.6; BernsteinKushnirenkoRootCounts Layer 1; GroebnerEliminationAndBezout Layer 2; the folders named without a section); Resultants read at its open head (§4.7 and its scope).
- Automatic checks at this head: all pass. Dependency check, run again: `depcheck: 155 roadmaps, 800 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s)`. No file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 47 `sorry` warnings and nothing else. One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`): none of the 47 closes. Elaborated types compared with the README: the 10 dropped binders are instance arguments (`Fintype`, `DecidableEq`, `LinearOrder`) of definitions whose types do not use them; no hypothesis is lost.
- Filed text: none found.

Overlap check: read Resultants, GroebnerEliminationAndBezout, ZeroDimensionalIdeals; the multiplicity of a point and Stickelberger's formula are owned by ZeroDimensionalIdeals §§2.1, 2.3, the Bézout count by GroebnerEliminationAndBezout §6.3, both cited; the generation of the degree-zero inertia ideal over every ring is owned here (§3.7), as the scope section now says, and restated in Resultants §4.7 (D01).

Source independence: 14 passages compared with 5 sources, none shared; largest share Busé–Jouanolou, 47 of about 107 locators; contents compared with Busé–Jouanolou: independent (§§6.1–6.3 follow the order of its §§4.2–4.4, forced by the needs 6.1 → 6.2 → 6.3; Layers 1–5 and §§6.5–6.6 have no counterpart in its order). Demazure and Jouanolou could not be read.

Research link: the universal resultant and discriminant over `ℤ` are the objects of Jouanolou (1991) and Busé–Jouanolou (2014); Busé–Mourrain (2009) use them for iterated resultants and discriminants, Busé–Dedieu for weight properties in projective enumerative geometry. Rests on the README's References and the texts read.

Scope: mainstream mathematics — headline targets stated in Jouanolou, Adv. Math. 90 (1991), and Busé–Jouanolou, Math. Comput. Sci. 8 (2014), both venues as given in the bibliography of Busé–Dedieu, which I read; Busé–Mourrain, Math. Comp. 78 (2009), venue on its arXiv record. Commutative algebra; no source author matches `kim-em`; lowest rung sits on Tau Ceti's binary resultants.

## Not verifiable

- Jouanolou, *Le formalisme du résultant*, Adv. Math. 90 (1991): paywalled. Each of its locators was checked only as a citation in a source read (Proposition 2.3, 2.7, 6.2.1, Lemma 4.8.9, §§5, 5.3, 5.6–5.9, 5.11.2, 5.12, 5.13.1, 5.13.2), not in the memoir.
- Demazure, *Résultant, discriminant*, Enseign. Math. 58 (2012): the DOI resolves to the publisher's page, which is on no host I may read from. Its locators in §§2.1, 3.1, 3.2 and 5.2 (no. 4, Definition 3, Examples 1 and 3, Lemma 8, Proposition 5) were not checked; the statements they are attached to have a second locator that was, and the route of §3.1 that follows Demazure is written out in the README and was recomputed.
- Macaulay 1902 and Zariski 1937: used through D'Andrea and Busé–Dedieu, which were read; the originals were not opened.

## Source issues

- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Example 4.12, printed page 42: the source says the induction ends with the exponent `(d−1)^{n−1} + (−1)^{n−1}`; it should be `(d−1)^{n−1} + (−1)^n`, as in the statement (`n = 3` gives `d(d−2)`); affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Theorem 4.26, printed page 53: the source says the module of differentials is computed in Lemma 4.27; it should be Lemma 4.31; affects nothing.
- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at the proof of Proposition 4.13, printed page 43: the source says the row of derivatives of `f ∘ φ` is the row of `∂ᵢf ∘ φ` times `det(φ)`; it should be times the matrix `φ`; affects nothing.

## For the human reviewers

- none
