<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8152150506 -->
Red team round 2 pass b (claude) of 40ec6ac

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test: headline 3.7 (the sequence for `E(A)` over a base) is carried by no cited source, refereed or formal; nearest text Milne, Arithmetic Duality Theorems, second edition, BookSurge 2006 (title page read; first edition Academic Press 1986), III Theorem 5.1, another object. Headlines 3.4 and 1.5 are carried by the OpenAI formal library (one file read), which maintainers' decision 1 covers. Field: arithmetic geometry. No cited author is the pull request's.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 4 sources (MilneADT, Asok09, OAI26TCD, OAI26lib), none shared beyond hypotheses the mathematics forces (at most 10 consecutive words, MilneADT line 9617); largest share OAI26lib, 43 of 53 locators; contents compared with OAI26lib by the folders its locators name, its files not being readable: independent (1.5 and 1.1(l) come from the folder of Layer 3's files, 1.6 from that of 1.1, and the order rings, maps, sequence is forced by the needs lines of 2.3 and 3.4).

**Research link:** 3.4 and the rings of 1.1 are steps of the formal proof (OpenAI 2026, library and preprint) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`; the nearest published form is Milne 2006, III Theorem 5.1. Rests on the README's Summary, OAI26TCD §1.2 and MilneADT, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline 3.7 is stated by no cited source; the other two headlines rest on the OpenAI formal library, which a maintainers' decision covers. Second round. Every finding, small correction and format note of round 1 is repaired at this head (list below), and no repair introduced an error: each changed passage was recomputed. The full pass was run again on every statement of the README, on the three Lean declarations and on the supplier unit; no finding (P1 or P2) results. One small correction and two format notes, none blocking. Two limits: AbelianDualityAndLiftingPartII could be read only as its accepted design, and of the formal library only one file was readable (see `## Not verifiable`).

No finding S01 is raised.

## Round 1, finding by finding

Pass a.

- F01 (P2), facts about weak completions cited one hop short: **repaired**. The opening of 1.2 now reads "Clause (a) of the section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1, from which AbelianDualityAndLiftingPartII §1.1(a) takes its definitions, gives what the routes below use of them", followed by the quotients, the weak completeness of `W`, the extension property, the regularity of `p`, the units `1 − pa` and the integral clause. The routes and needs lines of 1.1(c), 1.1(e), 1.2(b)–(d), 1.2(g) and 1.6, the Dependencies of Layer 1, the Conventions and both contract entries follow. Witness: the accepted design of AbelianDualityAndLiftingPartII states exactly these clauses in the section it adds at the end of AdicSpacesPartIV Layer F1 (its entry under `### From TauCetiRoadmap.AdicSpacesPartIV`), and its §1.1(a) keeps the definitions and (i)–(v). The companion repair in 1.2(i) (the pair `(R, ker φ)` is henselian by §§2.3(a) and 3.5(d)) agrees with those two clauses as the design states them: §2.3(a) defines a henselian surjection by the lifting of smooth algebras and proves it equivalent to a henselian kernel, and §3.5(d), second statement, with `A = R` and `i = id`, is that lifting.
- F02 (P2), the vector group of 3.4(h) cited to a section that has only the sheaf (the same point as pass b, C01): **repaired**. 3.4(h) now reads "`Z` is the affine space `𝔸ⁿ_R = Spec R[x_1, …, x_n]` (Mathlib `AlgebraicGeometry.AffineSpace`) with the addition of its ring-scheme structure (Tau Ceti `AlgebraicGeometry.AffineSpace.commRingObjAsOver`) … so that its sheaf of points is the `n`-th power of the `𝔾_a` of SchemeAndStackFoundations §2.9". Witness at the pins: `commRingObjAsOver` (TauCeti/AlgebraicGeometry/AffineSpace/Ring.lean) is a `CommRingObj` on `𝔸(n; S)` over `S` whose points are `Γ(T, ⊤)ⁿ`; `smoothOfRelativeDimension` (Mathlib/AlgebraicGeometry/AffineSpace.lean) needs `[Finite n]`, met; and `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`, cited in 3.7, is an isomorphism of additive group schemes by `isAddMonHom_totalSpaceFreeIso_hom` in the same file, as the contract entry says.
- C01: **repaired** (the paragraph of 3.7 that begins "The constancy of the relative dimension is no restriction"; recomputed on `S = Spec(K × K)` with fibres of dimensions 1 and 2: two sequences, one on each piece, and a local `S`-scheme is connected, so lies over one piece).
- C02: **repaired** (1.1(e) names Mathlib `WittVector.isAdicCompleteIdealSpanP`; at the pin it is an instance for a perfect ring of characteristic `p`, the hypothesis of 1.1(e)).
- C03: **repaired** (the needs line of 2.3(e) and the Dependencies of Layer 2 cite AbelianDualityAndLiftingPartII §1.2, clause (c)).
- N01 (and pass b, C03), the shared id 4.27: nothing to repair in this package; it stands as N02 below.
- N02: **repaired** ("AdditivePolynomialsAndWoundUnipotentGroups §3.3", "§3.4" and "PadicDifferentialEquationsAndRigidCohomology §RD.0.4" are written out).
- N03: **repaired** (the unit says what it takes from §2.3 and from §2.6).

Pass b.

- C02: **repaired**. The Check of 3.4(d) is now `R = K[w]/(w^p)`; recomputed: `(w ⊗ 1 + 1 ⊗ w)^p = w^p ⊗ 1 + 1 ⊗ w^p = 0`, the monomials `1, …, w^(p−1)` are independent and `w^p = 0`, and the inductive step of the route to the exponent `p` multiplies by `b_j + 1 = p = 0`. It can fail, and it separates the bounded statement from the unbounded one.
- C04: **repaired** ("the first Check of (f)").
- N01: **repaired** ("(clause (c) of the first, clause (a) of the second and clause (d) of the third)" and the like).
- N02: **repaired** (1.1(l) is off the needs line of 2.3(g); the Dependencies say "its Check also uses 1.1(l)").
- N03: **repaired** ("holds trivially").

## C01 — "In particular an abelian scheme" in 1.2(i) is true only for projective abelian schemes, and the Conventions fix that meaning for 2.3 and 3.4 alone

A reader of 1.2(i) and 1.2(j) cannot tell which abelian schemes the lifting of points is claimed for. The Conventions say that "in 2.3 and 3.4" an abelian scheme over `Spec k` is a projective one and that in 3.7 it is Tau Ceti's, with no projectivity; 1.2 is not mentioned. With Tau Ceti's meaning the sentence "smooth and quasi-projective, in particular an abelian scheme" (1.2(i), line 654) is false: a first-order deformation over `ℂ[ε]` of an abelian surface with Néron–Severi group `ℤ`, in a direction along which the polarisation does not lift, is an abelian scheme over `Spec ℂ[ε]` with no ample line bundle, hence not quasi-projective over that affine base. With the projective meaning it is true, and the route (an ample line bundle, then Jouanolou's device) is the one written. The stated result itself carries the hypothesis "smooth and quasi-projective", so nothing false is proved; the smallest change is in the Conventions: "In 1.2(i), 1.2(j), 2.3 and 3.4 an *abelian scheme* over `Spec k` is …".

## N01 — The Comparison with 3.4 inside 3.7 uses sections that the needs line of 3.7 does not list

"This section gives (1)–(3) of 3.4" is argued from the Comparison of AbelianDualityAndLiftingPartII §1.2, the Comparison of 2.3(e), and 2.3(h), (i); neither the needs line of 3.7 nor the Dependencies of Layer 3 name them. Mark them as used by the Comparison only, as the last Check's needs are marked.

## N02 — Several texts add a section 4.27 to SchemeAndStackFoundations

On main the last unit of its Layer 4 is 4.26, so 4.27 is the id this unit takes today. An open revision of SchemeAndStackFoundations and four other board packages add a section under the same id, each of another subject; the second to merge renumbers its addition and its citations. The citation of §4.27 here is of this package's own unit, not of the revision's section, so no dependency on that revision follows. No other text states Jouanolou's device (searched by object on main, at the open heads and in the board's packages).

## The pass: declarations of `Suggested.lean`

No Lean was run. The elaborated types supplied for the three declarations were compared with the README.

| declaration | context | README | values computed | result |
|---|---|---|---|---|
| `boxIdeal` (def, real body) | `(R) [CommRing R] {I} [Fintype I] (p : ℕ) (a : I → I → R)`; no section variable | 1.5, the ideal `(x_i^p − Σ_j a_ij x_j)` | `I = ∅`: span of the empty set, `0`; `I = {1}`, `p = 2`: `(x² − ax)` | agrees |
| `BoxAlgebra` (abbrev, real body) | same binders, `Type (max u_1 u_2)` | 1.5, `K(a)` | `I = ∅`: `R`; `R = 0`: `0` | agrees |
| `exists_basis_boxMonomials` (theorem, `sorry`) | adds `{p : ℕ} (hp : 1 < p)`; elaborated type keeps `[CommRing R]`, `[Fintype I]`, `1 < p` | 1.5 | `R = 0`: quotient subsingleton, the empty-relation basis exists; `I = ∅`: index type `∅ → Fin p` has one element, basis `{1}` of `R`; `p = 1`, `a = 1`, `R = ℤ`: `ℤ[x]` on a one-element index type, false, excluded by `hp`; `p = 2`, swap matrix: `1, x₁, x₂, x₁x₂`, `4 = 2²` | true as typed, at the README's generality |

Headline theorems of the README: the Artin–Schreier sequence (3.4), the sequence over a base (3.7), the box algebra (1.5). Statable at the pins: 1.5, stated. 3.4 and 3.7 need a universal vector extension and a Verschiebung over a base; the pinned Tau Ceti has Verschiebung for elliptic curves and for Witt schemes only and no universal vector extension, and the module docstring names both headlines as not statable with the missing carriers. Padding: none; the theorem is not one library lemma (`MonomialOrder.IsGroebnerBasis.basisQuotient` needs the Gröbner basis that the S-polynomial computation supplies), and `TauCeti.AlphaP.powerBasis` is only the case `|I| = 1`, `a = 0`.

## The pass: statements of the README and of the supplier unit

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1(a) `φ = a⁻¹`, `ℓ` | `𝔽_8`, `p = 2`; coefficients generating `𝔽_(p^(2^i))` | `α⁴ = α² + α`, `a(α² + α) = α⁴ + α² = α`; no common finite field | holds | none |
| 1.1(c) `δσ = pσδ`, Frobenius lift, `1 − pT` | `T⁻¹`, `p = 2`; `d/dT` at `T`; `Σ p^m T^m` | `−2T⁻²` both sides; `pT^(p−1)` against `p`; degree `m` at order `m`, growth constant `1` | holds; wrong model excluded | none |
| 1.1(d) `c_i` | `1/(1 − pT)`; `T·T⁻¹` | `c_i = p^i`; `c_0 = 1 ≠ 0·0` | holds | none |
| 1.1(e) `ev_u` | `𝔽_p`, `u = 1`, `p = 2`; `𝔽_4` | `1/(1 − 2) = −1`; `[u]² = [u²] ≠ [u]` | holds | none |
| 1.1(f)(ii) | `s = {0, 1}`, `a_0 = 1`, `a_1 = −1`, `f = d` in `surjective_sum_mul_iterate_frobenius`; root of `X^(p^d) − X + b` | sum is `x − F^d x`, hypothesis `0 < d` and a coefficient with nonzero constant term met; `x − x^(p^d) = b` | holds | none |
| 1.1(f)(vi) | `a₁ = 1`, `a₂ = 1 + p^m`; `m = 0`, `p = 2`; `p` odd, `m = 0`; `n ≤ m` | `F(x)·1 = x·(1 + p^m)`; zeroth component of `2` is `0`; for `p` odd `2` is a unit, so the Check rightly says "when `p = 2`"; `x = 1` | holds | none |
| 1.1(g) | `A = k((T))`; inverse; additive `i` | `px = 0` periodic, `x` not; `x − f^(−d)x = f^(−d)(f^d x − x)`; `g^m(ix) − ix = i(f^m x − x) ∈ pⁿB` | holds | none |
| 1.1(h), (i) | `T` at `∞`; `cT^i`; Teichmüller series | `δ_∞(T⁻¹) = (−1)(−1)T⁻¹ = ι_∞(δT)`; `a_W(c)ε_v p i T^(pi)` both sides; kernel of `L_c → ℓ` is `pL_c` by saturation | holds | none |
| 1.1(j) | truncation at `n`; `p = 0`; `n = 0`; `1/(1 − pT)` | `k + 1 ≤ n` factors, order `≥ −cn`; `x = y_0`, one factor; approximant `0`; support `1`, not `0` (`p ≠ 0` in `ℤ/p²` at `i = 1`) | holds | none |
| 1.1(k)(i)–(iii) | `j = 0`; coefficient at `∞`; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | `g_0` free, `g = 1` in both tails; `Σ_k c_(i+pk)(b)a(x_(∞,k)) = Σ_k c_(i−pk)(b)a(x_(∞,−k))`; `(0, 0, 1)` both sides; `\|i − pk\| > (p − 1)j ≥ cn` | holds | none |
| 1.1(l) | `p = 3`, `ℤ/9` | `DE = diag(3, 3)`; `D(3, 0) = 0` | holds | none |
| 1.2(a)–(d) | `B = 0`; pair `(b, b′)`; `A = 𝔽_p` | `p = 0` in `B`; `(0, b′ − b)(b − b′, 0) = 0`; `S = 𝔽_p[X]`, `ker δ = (X²)`, `δ(uy) = ε·y(0)` | holds | none |
| 1.2(e) | `m = 0, 1`; `ℤ[x]/(2x)`; kernel of `P/(X)^m → A/I^m` | `0`, `R`; `ℤ ⊕ (ℤ/2)x`; constant term is `ε` of the image, `0` | holds | none |
| 1.2(f) | `R = ℤ`, `f = 2`; zero ring | `𝔽_2 ⊗ f = 0`; `M = N = 0` | holds | none |
| 1.2(g) | `R × R` over `ℤ_p`; `p = 0`; route of (ii) | `(x)^m = (x)`; `A† = A` and (i) is `⋂ I^m = 0`; (ii) uses (i) over `R` only, `B† = B`, `B → S ⊗_R B` injective for `B` projective | holds | none |
| 1.2(h)(i) | hypotheses of (g)(ii) for `R ⊗_K A` over `R` | section from the retraction, fibres `k ⊗_K A` domains, `R` Noetherian | holds | none |
| 1.2(i), (j) | `𝔾_m`, `(ℤ_5, (5))`, `(ℤ, (5))`; `p = 1`; a non-projective abelian scheme | units lift; `2` has no lift among `±1`; `R = 0`; no ample line bundle over `ℂ[ε]` | holds for smooth quasi-projective `X` | C01 |
| 1.5 | S-polynomial; `L_i = 0`; `R = 0`; `ℤ/4`, `a = 0`; swap matrix over `𝔽_4` | `x_i^p L_j − x_j^p L_i = L_j g_i − L_i g_j`, `x_i`-exponents `≥ p` and `≤ 1`; one product; basis exists; roots `0, 2`; four pairs `(y, y²)` | holds; `p > 1` needed | none |
| 1.6 | `T d/dT` and `d/dT` on `Σ p^m T^m`; Leibniz on `c·s_1 ⋯ s_r`; uniqueness | `pT/(1 − pT)²`, `p/(1 − pT)²`; factors in `s ∪ d(s)`, coefficients `c`, `d(c)` in `C`; `D(W) ⊂ ⋂ pⁿW = 0` | holds | none |
| 2.3(b) | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0`; `V = 1` | holds | none |
| 2.3(d) | uniqueness and existence against the supplier's definition of universality | difference of two solutions is a splitting of the zero cocycle, `0`; `F = y∘q − vec∘σ` is natural, lies in `Γ`, linear on vectors, and its additivity defect descends to `A × A`, constant `0` | holds | none |
| 2.3(g) | surjectivity of `Tan_s E → Tan_s A` | lift to `E(R[ε])`, subtract the lift of the vector point `i(v_0)` | holds | none |
| 2.3(h) | `n = 1`, `M = 0`, `R = 𝔽_p`; `R = S = 𝔽̄_p[w]/(w^p)`; `n = 0`; `R = 0` | over fields `v = 1` passes; `w·w^(p−1) = 0`, `u·w^(p−1) ≠ 0`; empty; no local target | holds; local rings needed | none |
| 2.3(i) | `x ∈ E(t)`; `x ∈ E(s)` | `Fr_E V_E x − F̃r Ṽ x = px − px`; `ṽ(q Fr_E x) = V_E Fr_E x = px` | holds | none |
| 3.4 headline | `R = 𝔽_p`; `R = 0` | image of `pc` has `pⁿ\|A(s)\|/\|A(t)\| = pⁿ` elements; zero groups | holds; the four fields of the class `AS` of the formal library, with the same hypotheses | none |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`; over a field | `2 + 0 ≠ 1`, not smooth; `Lie(ker g) = ker(dg)` has dimension `dim Lie A`, so `dg` has rank `dim Lie C` | holds | none |
| 3.4(d) | functional `Λ_(b+e_j) = (Λ_b ⊗ λ_j)∘Δ` on box `w^d`, `\|d\| ≤ \|b\| + 1`, with `λ_j(1) = 0` | only `c = b` and `c = d` contribute; value `(b_j + 1)δ_(d, b+e_j)`; `1` and the `w_i` independent by `e`; no coassociativity used | holds | none |
| 3.4(e), (f) | well-definedness; `(f)` from `(e)` over `R = K` | `g(y − y′) = i(w′ − w)` gives `j(v)·(w′ − w) = 0`; the function is a splitting of the zero cocycle; every `y` in the kernel is the image of the universal point | holds | none |
| 3.4(g), (h) | `z = ṽ(y) + i(w)`; dimension count | `pc(iw) = 0`, `i(w) = ṽ(x)`; `n + n = 2n` | holds | none |
| 3.7 | `g = 0`; `y² = x³ + x` over `𝔽_5`; rigidity; `u_V`; independence of the `w_i` | trivial groups; points `(0,0), (2,0), (3,0), ∞`, trace `2`, `t⁴ = m` solvable in `𝔽_5^×` iff `m = 1`; `c(z + v, z′) = c(z, z′)`, `c` vanishes on the axes; difference of `V_E` and `E(V)` is linear `−u_V` on the kernel, `0`; two writings differ by `ṽ` of a point of `ker V` | holds | none |
| unit 4.27 | `m = 0`; `ℙ^m`; one section on `ℙ¹` | `X̃ = X`; `Σ λ_j x_j = 1`; `π` the inclusion of `𝔸¹`; `Σ_j λ_j(s_j) = 1` | holds; covering needed | N02 |

## Supplier citations of the sections

AbelianDualityAndLifting, NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartII were read at the heads of their open pull requests; AbelianDualityAndLiftingPartII as its accepted design on the board; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), 1.1(b) | NeronModelsAndHeights §1.1 (clause (a)) | yes, open head | yes | end maps over every ring, injectivity, square with coefficient maps |
| 1.1(c), 1.1(e), 1.1(j), 1.2(a)–(d), 1.2(g), 1.2(h), 1.6 | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | design | yes | definitions; (i) complete rings; (iii) Noetherian; (iv) dagger-finite subrings; growth with at most `n + 1` factors |
| 1.1(c), 1.1(f)–(i), 1.1(l) | AbelianDualityAndLiftingPartII §1.1 (clause (b)) | design | yes | reductions, `ker π = pR` |
| 1.1(c), 1.1(e), 1.2(a)–(d), 1.2(g), 1.2(i), 1.6 | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | as the unit AbelianDualityAndLiftingPartII adds; not on main | yes, in the design's text of the unit | quotients, weak completeness, extension, regularity, units `1 − pa`, integral clause |
| 1.2(i), 1.2(j) | SchemeAndStackFoundations §4.27 | this package's unit | yes | N02 |
| 1.2(i) | AbelianDualityAndLiftingPartII §§1.2, 2.3 and 3.5 (clauses (c), (a), (d)) | design | yes | second statement of 3.5(d); henselian surjections |
| 1.2(j) | SchemeAndStackFoundations §0.14 | main | yes | *henselian_smooth_lifting*, for Mathlib's `HenselianRing R I` |
| 1.2(j) | AbelianDualityAndLiftingPartII §1.2 (clause (c)) | design | yes | |
| 2.3(a), 2.3(g) | AbelianDualityAndLifting §1.1 (clause (g)) | open head | yes | |
| 2.3(a)–(c) | AbelianDualityAndLiftingPartII §1.1 (clause (c)) | design | yes | Cartesian description |
| 2.3(b), 2.3(c), 2.3(i) | AbelianDualityAndLifting §3.5 (clause (a)) | open head | yes | uniqueness of `V` gives its naturality in homomorphisms |
| 2.3(d), 2.3(e), 2.3(f), 2.3(g), 2.3(i) | AbelianDualityAndLiftingPartII §1.2 (clauses (b), (c)) | design | yes | universality includes that natural rules on `A × A` are constant |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | |
| 2.3(g) | SchemeAndStackFoundations Layer 3 (its section on tangent modules of a group scheme over a base) | in the pull request of AbelianDualityAndLifting, which adds it | yes | |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme) | in the pull request of NeronModelsAndHeights | yes | |
| 3.4(a) | AbelianDualityAndLifting §1.1 (clause (a)) | open head | yes | |
| 3.4(b) | AbelianDualityAndLifting §2.3; AbelianDualityAndLiftingPartII §1.1 (clause (c)) | open head; design | yes | |
| 3.4(g), headline | AbelianDualityAndLifting §§1.1 and 3.5 (clauses (a), (c)) | open head | yes | degree `(pⁿ)^(dim A)`; the status there is as 3.4 reports it |
| 3.4(h) | SchemeAndStackFoundations §2.9 | main | yes, for the sheaf `𝔾_a` | the scheme is from the libraries |
| 3.4(h) | AbelianDualityAndLiftingPartII §1.1 (clause (c)) | design | yes | |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2 and A4.2 | main | yes | universal property with linear kernel maps over any base, base change |
| 3.7 | AbelianDualityAndLifting §3.5 (clauses (a), (c)) | open head | yes | (a) for any smooth commutative group over `S` |
| 3.7, last Check | AbelianDualityAndLifting §3.5 (clause (b)); AbelianSchemesAndArithmeticModuli §A3.5 | open head; main | yes | |
| unit 4.27 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | main | yes | |

Comparisons (no needs): AdicSpacesPartIV §F1.5, PadicDifferentialEquationsAndRigidCohomology §§RD.0.4 and RD.0.5 (the integral Amice ring there, with `O_K = W`, is the `p`-adic completion of `W((T))`), ReductiveGroupsPartII §RG2.3.7, ReductiveGroups §7a.2, AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4: present on main under those ids.

## The mechanical checks

    depcheck: 158 roadmaps, 1036 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or `moved:` line. The suppliers AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartII stand before this roadmap in the merge order.

## Verified sound

- Declarations read: 3 of 3, against their elaborated types; no binder lost, no `set_option`, no sorry'd data, `theorem` throughout, imports by module.
- Targets read: every line of the README (1.1(a)–(l), 1.2(a)–(j), 1.5, 1.6, 2.3(a)–(i), 3.4 with (a), (b), (d)–(h), 3.7) and the supplier unit; 31 rows recomputed above.
- Checks: the 50 Check bullets of the README, its 7 Examples and the 3 Checks of the unit were read and recomputed; none false, none vacuous, none a restatement.
- Pinned declarations opened this round: 24 of Tau Ceti and 14 of Mathlib, each under the name, namespace and file the README gives, with the hypotheses it attributes to them.
- Locators verified in the texts: 9. MilneADT III Theorem 5.1 and Lemma 5.3, printed p. 267 (MilneADT lines 9595–9620; the last map is the Verschiebung map minus the relative Frobenius, as the README says); OAI26TCD §1.2 (line 61), Definition 13.3 (line 3145), the two uses of Lang's theorem (lines 3321 and 3328), `FV = VF = p` (line 3441); Asok09 Proposition 4.3 and Remark 4.4 (lines 104–127); OAI26lib, the class `AS` (lines 22–47).
- Sibling citations checked: 23 rows above and 7 comparison citations.
- Ownership, by object, on main and at the open heads: lifting of points of smooth schemes along henselian pairs (1.2(j)), fibrewise injectivity (1.2(f)), derivations of weak completions (1.6), Teichmüller evaluation (1.1(e)), Jouanolou's device: no second owner. In the board's packages only Jouanolou's device was searched.
- Supplier unit: general (any scheme with such a family of sections), at the end of Layer 4 under the next free id, its two sources cited with the locators the README gives; `additions.json` has a record for it and one for the planned statement on derivations, which is 1.6 with the sentence saying where it belongs.
- Policy: no pull-request number, no machine path, no process narrative, no line number of a source or of a library file in the README, the Lean file or the unit; the pull request changes only the package folder.
- Filed text: 4 sections compared (with the scope, ownership, notation, "Known" and "Nearest text" paragraphs); departures: none. Filed §4(c) is 1.5, moved, with the same statement; the route of filed §1(j) and the two citations of filed §2 and of the ownership paragraph stand as corrected by earlier rounds (rows `corrected: F01` of the third package repair and `corrected:` pass a F01 and F02 of round 1), each checked against its finding; Jouanolou's device, filed as an addition of TransferToTheTorus at SchemeAndStackFoundations §4.1, is the unit of this package in the same roadmap and layer, and the package of TransferToTheTorus does not state it.

## Not verifiable

- AbelianDualityAndLiftingPartII as its package stands now: this checkout has its accepted design only. The ids, clause letters and statements cited agree with the design.
- The formal library's files other than `CrystallineCohomology/ASSpec.lean` (about 80 files named in the clause locators, `Box.lean` among them): the sources service refuses the repository's host, so the declaration names in those locators were not checked. No remark rests on them.
- Jou73, Lemme 1.5: recorded as uncertified and cited by its locator; Asok09 attributes the device to it.
- The printed page numbers of OAI26TCD: the places were found in the text; the page numbers are those round 1 read from the running heads and were not read again.

## Questions for the author

- The question of round 1 stands: is there a published statement of the sequence of 3.7 (in Mazur–Messing or a later text) that can be cited there? None was opened, so this is no remark.

Source independence: 9 passages compared with 4 sources (MilneADT, Asok09, OAI26TCD, OAI26lib), none shared beyond hypotheses the mathematics forces (at most 10 consecutive words, MilneADT line 9617); largest share OAI26lib, 43 of 53 locators; contents compared with OAI26lib by the folders its locators name, its files not being readable: independent (1.5 and 1.1(l) come from the folder of Layer 3's files, 1.6 from that of 1.1, and the order rings, maps, sequence is forced by the needs lines of 2.3 and 3.4).

Research link: 3.4 and the rings of 1.1 are steps of the formal proof (OpenAI 2026, library and preprint) that the Birch and Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of `Ш`; the nearest published form is Milne 2006, III Theorem 5.1. Rests on the README's Summary, OAI26TCD §1.2 and MilneADT, read.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test: headline 3.7 (the sequence for `E(A)` over a base) is carried by no cited source, refereed or formal; nearest text Milne, Arithmetic Duality Theorems, second edition, BookSurge 2006 (title page read; first edition Academic Press 1986), III Theorem 5.1, another object. Headlines 3.4 and 1.5 are carried by the OpenAI formal library (one file read), which maintainers' decision 1 covers. Field: arithmetic geometry. No cited author is the pull request's.

## Source issues

- **Gap** in Asok09 at Proposition 4.3, p. 3: the source says to choose sections of the line bundles of an ample family, without saying which; it should be the sections of its Definition 4.1, with affine non-vanishing loci covering the scheme; affects nothing.

## For the human reviewers

- Scope: 3.7, a headline in the Summary, is derived in the README from 3.4(a), (b), (d) and AbelianSchemesAndArithmeticModuli §A4.2 and cites no source that states it; MilneADT III Theorem 5.1 is given as the nearest text.
- Licence: `sources.toml` records OAI26lib and OAI26TCD with `licence_class = "author-page"` on a host that the sources service now places in no licence class.
- Licence: `boxIdeal` and `BoxAlgebra` have the mathematical shape of the ideal and algebra of `CrystallineCohomology/Box.lean` in github.com/openai/math (Apache-2.0), under other names; that file could not be opened this round.
- Not tested: OAI26lib has the largest share of the locators; only one of its files was readable, so wording and arrangement were compared there and by the paths cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40ec6ac6083625b5d7b32f2dfeaffac2b409e1ec", "job": "RT-CrystalsAndSyntomicWindows~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x73"} -->
