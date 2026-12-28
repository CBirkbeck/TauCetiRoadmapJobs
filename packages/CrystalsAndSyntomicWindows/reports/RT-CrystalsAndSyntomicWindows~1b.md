<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8149040925 -->
Red team round 1 pass b (claude) of 5b99b0e

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test: headline 3.7 is stated by no cited source; its nearest text, Milne, Arithmetic Duality Theorems, III Theorem 5.1 (second edition, BookSurge 2006, read on the author's page), treats another object. Field: arithmetic geometry. Headlines 3.4 and 1.5 are carried by the OpenAI formal library (a repository, not refereed; one file read), which maintainers' decision 1 covers. No cited author matches the pull request's author. Lowest rung: Tau Ceti's weak completions, Witt vectors, Gröbner bases.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 8 passages compared with 4 sources (MilneADT, Asok09, OAI26TCD, OAI26lib), none shared beyond lists of hypotheses the mathematics forces (at most 9 consecutive words, MilneADT line 9602); largest share OAI26lib, 43 of 52 lines that carry a source key; contents compared with OAI26lib by the folders its locators name (not by its files, which could not be read): the layers do not follow its folders (1.5 and 1.1(l) come from the folder of Layer 3's files, 1.6 from that of 1.1, the folder of 1.2 is split between 1.2 and 2.3): independent.

**Research link:** 3.4, 3.7 and the rings of 1.1 are inputs of the formal proof (OpenAI, 2026, formal library) that the rank and leading-coefficient formula over function fields follows from finiteness of one primary part of `Ш`, the statement of Kato and Trihan as OpenAI (2026), §1.2, cites it; rests on the README's Summary and OAI26TCD line 50.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline of 3.7 (the sequence over a base) is stated by no cited source; the other two headlines rest on the OpenAI formal library, which a maintainers' decision covers. No finding (P1 or P2). Four small corrections and three format notes, none blocking. Every statement of the README and of the supplier unit was recomputed on boundary cases (tables below); every pinned declaration named was opened at the pin; the supplier sections on main and at the open heads were opened. Two limits: the two roadmaps cited most (AbelianDualityAndLifting and its Part II) could be read only as their accepted designs, and of the formal library only one file was readable, so its other locators are not verified (see `## Not verifiable`).

No finding R01 is raised.

## C01 — In 3.4(h) the vector group `Z = 𝔾_aⁿ` is cited to a section that states the sheaf, not the group scheme the step uses

The step applies the fibrewise criterion 3.4(a) to `X → Y → Z`, and 3.4(a) asks for smooth commutative groups over `Spec R` (group objects of `Over S`, separated and of finite type), with a Lie algebra of dimension `n` and connected fibres for `Z`. SchemeAndStackFoundations §2.9, opened on main, defines `bigSheaf F` and says that the abelian sheaf under `(O_S)^a` is `𝔾_a`; it has no statement that this sheaf (or its `n`-th power) is represented by a smooth group scheme. An implementer who follows the citation finds a sheaf on the big site and has to supply the scheme. The smallest change, in 3.4(h) (line 1127) and in the contract line for §2.9 (line 1464): say that `Z` is the affine space `Spec R[x_1, …, x_n]` with its additive group law, whose sheaf of points is the `n`-th power of the `𝔾_a` of §2.9 (Mathlib has `AlgebraicGeometry.AffineSpace`; AbelianSchemesAndArithmeticModuli §A4.2 writes the same object as `V(F) = Spec_S Sym(F^∨)` and cites AlgebraicVectorBundles L2B for it). The citation is the filed one (filed text, §4(h), board issue 45401), so it stays; only the sentence on what is taken from it changes.

## C02 — The Check of 3.4(d) on "the exponent bound uses characteristic `p`" does not test the bound

Its first half looks at `K[w]` in characteristic `0`, outside the hypothesis of (d), and observes that `1, w, …, w^p` are independent there; the same is true of `K[w]` in characteristic `p`, so nothing about the bound `b_i < p` is shown. A Check that could fail: in characteristic `p`, for `R = K[w]/(w^p)` with `Δ(w) = w ⊗ 1 + 1 ⊗ w` and `e(w) = 0`, the monomial `w^p` is `0`, so independence stops exactly at exponent `p − 1` (the functional of the route has value `b! = p! = 0` at `b = p`). The second half of the Check (`K(0) ≅ K[w]/(w^p)`) is correct and stays.

## C03 — The id 4.27 of the supplier unit is also taken by an open revision of SchemeAndStackFoundations

On main the last unit of Layer 4 of SchemeAndStackFoundations is 4.26 and no sentence of its README mentions 4.27, so 4.27 is the right id today. The open revision of SchemeAndStackFoundations (pull request 7915) adds a section 4.27 of another subject (connectedness of zero schemes of sections of ample line bundles), and a second board package (TwistedBundlesAndHermitianPencilsPartII) adds that same section under 4.27. The second to merge renumbers its addition and its citations (here lines 630, 648, 773–774, 1338, 1465 of the README and the record in `additions.json`). Nothing else follows from it: no roadmap on main or at an open head states Jouanolou's device (searched by object: "Jouanolou", "torsor under a vector bundle", "affine torsor"), so the unit duplicates nothing.

## C04 — The second Check of 1.1(g) points to (f)(iii) for an element that (f)(iii) does not give

(f)(iii) says that every element of `W` is periodic; the element that is periodic and does not return is in the first Check of (f) (coordinates generating an infinite extension of `𝔽_p`). Write "the first Check of (f)" (line 314).

## N01 — Two Dependencies paragraphs repeat another roadmap's ids bare, in parentheses

"AbelianDualityAndLiftingPartII §§1.2 and 3.5 (clauses 1.2(c) and 3.5(d))" (line 772) and "AbelianDualityAndLifting §§1.1 and 3.5 (clauses 1.1(a) and 3.5(c))" (line 1282): the ids inside the parentheses carry no sign and this roadmap has sections 1.1 and 1.2 of its own. The citation with its sign stands just before, so no supplier edge is lost today, and the check of sections reports nothing; writing "(clause (c) of the first and clause (d) of the second)" removes the ambiguity for a reader and for any tool.

## N02 — The needs line of 2.3(g) lists 1.1(l), which only its Check uses

The statement and route of 2.3(g) do not use the matrices `D`, `E`; mark 1.1(l) as used by the Check only (line 915), as the Dependencies of Layer 3 do for the last Check of 3.7.

## N03 — "At `n = 0` every condition is empty" in the second Check of 1.1(j)

The conditions are not empty (there are indices `i` with `0 < |i|`); they hold because the ring `(ℤ/p⁰)[T, T⁻¹]` is `0`. One word: "holds trivially".

## Questions for the author

- 3.7 is stated with a complete route and no source that states it. The classical description of `E(A)` in characteristic `p` as the push-out of `A^(p)` along `ker V → V(ω_{A^∨})` would give it at once with Milne's sequence; is there a published statement (Mazur–Messing, or a later text) that can be cited at 3.7? I did not open one, so this is a question and no remark.
- 1.2(a) cites "the integral clause" in a section that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1. In that roadmap's accepted design the clause reads: `A` weakly complete over `C`, `f : A → B` integral, `⋂ pⁿB = 0`, then `B` is weakly complete over `f(C)`. The package of that roadmap was not readable here; does its unit still state the clause in this form?

## The pass: declarations of `Suggested.lean`

| declaration | context | README statement | values computed | result |
|---|---|---|---|---|
| `boxIdeal` (def, real body) | `R` explicit, `[CommRing R]`, `{I}`, `[Fintype I]`, `p : ℕ`, `a : I → I → R`; no section variable | 1.5, the ideal `(x_i^p − Σ_j a_ij x_j)` | `I = ∅`: span of the empty set, `0`; `I = {1}`, `p = 2`: `(x² − a x)` | agrees |
| `BoxAlgebra` (abbrev, real body) | same binders | 1.5, `K(a)` | `I = ∅`: `R`; `R = 𝔽_p`, `a = 1`, `|I| = 1`: `𝔽_p[x]/(x^p − x) ≅ 𝔽_p^p` | agrees |
| `exists_basis_boxMonomials` (theorem, `sorry`) | same, `{p : ℕ}`, `hp : 1 < p` in the signature | 1.5, free on the `p^|I|` box monomials | `R = 0`: both sides `0`, a basis exists on any index type; `I = ∅`: index type `∅ → Fin p` has one element, basis `{1}` of `R`; `p = 1` excluded by `hp` (for `p = 1`, `a = 1`, `R = ℤ`: `K(a) = ℤ[x]`, index type of one element, false); `I = {1}`, `p = 2`: basis `1, x` of `R[x]/(x² − ax)`; two variables, `p = 2`, swap matrix: `1, x₁, x₂, x₁x₂`, rank `4` | true as typed, at the README's generality; the elaborated type keeps `hp` and every binder |

Headline theorems of the README: the Artin–Schreier sequence (3.4), the sequence over a base (3.7), the box algebra (1.5). Statable at the pins: 1.5 only, and it is stated. 3.4 and 3.7 need universal vector extensions and a Verschiebung over a base; the pinned Tau Ceti has a Verschiebung only for elliptic curves and Witt schemes and no universal vector extension (searched by object), and the module docstring names both as not statable with the missing carriers. No padding: three declarations, two of them the definitions the theorem needs. The pinned libraries do not have the box basis (`TauCeti.AlphaP.powerBasis` is the case `|I| = 1`, `a = 0`; `MonomialOrder.IsGroebnerBasis.basisQuotient` is the general tool the route applies).

## The pass: statements of the README and of the supplier unit

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1(a) returning elements, `φ = a⁻¹` | `𝔽_8`, `p = 2` | `α⁴ = α·α³ = α² + α`; `a(α² + α) = α⁴ + α² = α` | holds | none |
| 1.1(b) coefficient maps, end maps | `ι_∞` over any ring | coefficient of `T^i` in `ι_e(a)` is that of `T^(sgn·i)`; injective | holds (NeronModelsAndHeights §1.1(a) has injectivity and the square) | none |
| 1.1(c) `GW`, `σ`, `δ`, `δσ = pσδ` | `T⁻¹`, `p = 2`; `d/dT` as wrong model | `δσ(T⁻¹) = −2T⁻²`, `2σδ(T⁻¹) = −2T⁻²`; `d/dT`: `pT^(p−1)` against `p` | holds; wrong model excluded | none |
| 1.1(d) `c_i` | `1/(1 − pT)`; `T·T⁻¹` | `c_i = p^i`, reduction mod `p²` is `1 + pT`; `c_0(T T⁻¹) = 1 ≠ 0·0` | holds | none |
| 1.1(e) `ev_u` | `R = 𝔽_p`, `u = 1`, `p = 2`; `𝔽_4` | `ev_1(1/(1 − 2T)) = 1/(1 − 2) = −1`; `[u]² = [u²] ≠ [u]` | holds | none |
| 1.1(f)(i)–(vi) | `d`, `s = {0, 1}`, `a_0 = 1`, `a_1 = −1` in the cited lemma; `m = 0`, `p = 2`; `n ≤ m` | the lemma's sum is `x − F^d x`; `1 − φ^d = −φ^d(1 − a^d)`; zeroth coefficient of `1 + 2⁰ = 2` is `0`, lemma not applicable; `x = 1` for `n ≤ m` | holds; the hypotheses of each cited declaration (domain, perfect domain, absolutely integrally closed, algebraically closed field) are met by `k` | none |
| 1.1(g) Lang, periodic, saturation | `A = k((T))`, `p = 0` | `pⁿA = 0` for `n ≥ 1`, periodic = returning; `p·x = 0` periodic for a non-returning `x` | holds; regularity needed | C04 (pointer) |
| 1.1(h) `G_c`, `L_f`, `ε_∞ = −1` | `T` at the end `∞`; `cT^i` | `ι_∞(δT) = T⁻¹`, `δ_∞(T⁻¹) = (−1)(−1)T⁻¹`; `δ_vσ(cT^i) = a_W(c)ε_v p i T^(pi) = pσδ_v(cT^i)` | holds | none |
| 1.1(i) `L_c` | Teichmüller series with coefficients of unbounded degree | in `L_f`, reduction not in `ℓ` | holds; image mod `pⁿ` = returning series (lift coefficientwise through `W(𝔽_q)`) | none |
| 1.1(j) order bound, supports | `1/(1 − pT)`; `n = 0` | truncation `Σ_{k<n} p^k y_k`, each `y_k` with at most `k + 1 ≤ n` factors, order `≥ −cn`; support `1`, not `0` (`n = 2`, `i = 1`: coefficient `p ≠ 0` in `ℤ/p²`); at `n = 0` the approximant is `0` | holds; agrees with the definition of linear growth (at most `n + 1` factors) in AbelianDualityAndLiftingPartII §1.1(a) | N03 |
| 1.1(k)(i)–(iii) windows | `j = 0`; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)`; general coefficient formula | `j = 0`, `n = 1`: `g = 1` in both tails, nonzero; left side `(0, 0, 1)`, right side `c_i(T)·1 = (0, 0, 1)`; coefficient at `∞`: `Σ_k b_(i+pk) a(x_(∞,k)) = Σ_k b_(i−pk) a(x_(∞,−k))`; `|i − pk| ≥ p|k| − |i| > (p − 1)j ≥ cn` | holds | none |
| 1.1(l) `D`, `E` | `I = {1}`, `p = 3`, `ℤ/9` | `DE = diag(3, 3)`; `D(3, 0) = (9, 0) = 0` | holds | none |
| 1.2(a) finite projective algebras | free module over a separated ring | `⋂ pⁿ(⊕A) = ⊕ ⋂ pⁿA = 0` | holds | none |
| 1.2(b) congruence | the pair `(b, b′)` | `((b, b′) − (b, b))((b, b′) − (b′, b′)) = (0, b′ − b)(b − b′, 0) = 0` | holds | none |
| 1.2(c) interpolation | `A = 𝔽_p` | `S = 𝔽_p[X]`, `ker δ = (X²)`; `x = uy`, `δ(x) = ε·y(0)` | holds | none |
| 1.2(d) testers | `p = 0` in `R` | `p = 0` in `W`; flat base change keeps `p` regular | holds | none |
| 1.2(e) jets | `m = 0, 1`; `ℤ[x]/(2x)` | `0`, `R`; `ℤ ⊕ (ℤ/2)x` not projective; kernel of `P/(X)^m → A/I^m` has constant term `0` | holds | none |
| 1.2(f) fibrewise injectivity | `R = ℤ`, `f = 2`; zero ring | `𝔽_2 ⊗ f = 0`; hypothesis empty, `M = N = 0` | holds | none |
| 1.2(g) Taylor coefficients | `A = R × R`, `R = ℤ_p` | `(x)^m = (x)`, `x ≠ 0` dies in every jet; fibre `k × k` | holds; domain hypothesis needed | none |
| 1.2(h) descent | hypotheses of (g)(ii) for `R ⊗_K A` over `R` | fibres `k ⊗_K A`, domains; `R` Noetherian (dagger-finite) | holds | none |
| 1.2(i), (j) lifting points | `𝔾_m`, `(ℤ_5, (5))` and `(ℤ, (5))` | units of `𝔽_5` lift to `ℤ_5`; `2 ∈ 𝔽_5^×` has no lift to `{±1}` | holds; henselian needed | none |
| 1.5 box algebra | see the table above; S-polynomial | `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`; leading monomials have `x_i`-exponent `≥ p` and `≤ 1` | holds; `p > 1` needed | none |
| 1.6 derivations | `T d/dT` on `Σ p^m T^m`; `d/dT` | `Σ m p^m T^m = pT/(1 − pT)²`; `p/(1 − pT)²`; `d(c s_1 ⋯ s_r)` has factors in `s ∪ d(s)`, coefficients in `C` | holds | none |
| 2.3(a)–(c) | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0`; `V = 1`, `V∘Fr = p` is `x ↦ x^p` | holds | none |
| 2.3(d), (e) | the Check of the supplier (an additive polynomial as a second lift) | linearity clause excludes `t ↦ t^p − at` | holds as the supplier defines universality | none |
| 2.3(f), (g) | elliptic curve | `1`, `2`; coordinates of `i(εv)` are `(0, v)` | holds | N02 |
| 2.3(h) `pc`, totality | `n = 1`, `M = 0`; `R = 𝔽̄_p[w]/(w^p)`; `n = 0`; `R = 0` | over fields only `w = 0`; `v = w^(p−1)` has `w·v = 0`, `u·v ≠ 0` in `R[u]/(u^p)`; empty; no local target | holds; local rings needed | none |
| 2.3(i) `ṽ` | `x ∈ E(t)` | `i(pc(ṽ q x)) = Fr_E V_E x − F̃r Ṽ x = px − px` | holds | none |
| 3.4 headline (1)–(4) | `R = 𝔽_p`; `n = 0` | image of `pc` has `pⁿ|A(s)|/|A(s)| = pⁿ` elements; zero groups | holds; agrees with the class `AS` of the formal library (four fields, same hypotheses) | none |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`; `𝔾_a = 𝔾_a` | `2 + 0 ≠ 1`, `g` not smooth; `1 + 0 = 1`, smooth | holds; dimension hypothesis needed | none |
| 3.4(b) | kernel of an isogeny | `Spec R`, `dim R = deg f` | holds | none |
| 3.4(d) | functional of the route on `w^c`, `deg c ≤ deg b` | `0` unless `c = b`, then `∏ b_i! ≠ 0` for `b_i < p` | holds; `Δ` and `e` need no axioms | C02 |
| 3.4(e)–(h) | `z = ṽ(y) + i(w)` | `pc(i w) = 0`, `i(w) = ṽ(x)`; `n + n = 2n` | holds | C01 |
| 3.7 (a)–(c) | `g = 0`; `y² = x³ + x` over `𝔽_5`; supersingular | trivial groups; points `(0,0), (2,0), (3,0), ∞`, trace `2`, coefficient of `x⁴` in `(x³ + x)²` is `2`, so `m = 2 ≠ 1`, `t⁵ = 2t` has the root `0` only; `ker V = α_p` iff `m = 0` | holds; rigidity, `u_V = 0`, independence of the `w_i` and the count `g + g = 2g` recomputed | none |
| unit 4.27 (Jouanolou) | `m = 0`; `ℙ^m`; one section on `ℙ¹` | `X̃ = X`; `Σ λ_j x_j = 1`; `π` not onto; `Σ_j λ_j(s_j) = λ(s) = 1` | holds; covering needed | C03 |

## Supplier citations of the sections

AbelianDualityAndLifting and AbelianDualityAndLiftingPartII are neither on main nor open pull requests; their accepted designs are in the board checkout and were read (their packages were not readable). NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartII were read at the heads of their open pull requests; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), 1.1(b) | NeronModelsAndHeights §1.1 (clause (a)) | yes, open head | yes | injectivity of `ι_e`, square with coefficient maps |
| 1.1(c) | AbelianDualityAndLiftingPartII §1.1 (clauses (a), (b)) | design only | yes | weak completion, test and dagger-finite rings, reductions; its Comparison identifies Tau Ceti's weak completion |
| 1.1(e), 1.1(j) | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | design only | yes | extension property; linear growth with at most `n + 1` factors |
| 1.1(f), (g), (h), (i), (l) | AbelianDualityAndLiftingPartII §1.1 (clause (b)) | design only | yes | reductions |
| 1.2(a) | AbelianDualityAndLiftingPartII §1.1 (clause (a)); AdicSpacesPartIV Layer F1 (section on weak completeness relative to a subring) | design only; the Layer F1 section is not on main, it is the unit that roadmap adds | yes, in the design's contract | integral clause; see the questions |
| 1.2(b), (c), (d), (g), (h) | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | design only | yes | (ii) regularity of `p`, (iii) Noetherian, (iv) subrings |
| 1.2(i) | AbelianDualityAndLiftingPartII §§1.2, 3.5 (clauses 1.2(c), 3.5(d)); SchemeAndStackFoundations §4.27 | design only; §4.27 is this package's unit | yes | second statement of 3.5(d) |
| 1.2(j) | SchemeAndStackFoundations §§0.14, 4.27; AbelianDualityAndLiftingPartII §1.2 (clause (c)) | §0.14 on main | yes | *henselian_smooth_lifting* |
| 1.6 | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | design only | yes | `W/pⁿW = A/pⁿA`, completion for `C = A` |
| 2.3(a) | AbelianDualityAndLifting §1.1 (clause (g)); AbelianDualityAndLiftingPartII §1.1 (clause (c)) | designs only | yes | |
| 2.3(b), (c), (i) | AbelianDualityAndLifting §3.5 (clause (a)); AbelianDualityAndLiftingPartII §1.1 (clause (c)), §1.2 (clause (c)) | designs only | yes | uniqueness of `V` gives its naturality in homomorphisms |
| 2.3(d) | AbelianDualityAndLiftingPartII §1.2 (clauses (b), (c)) | design only | yes | |
| 2.3(f) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; AbelianDualityAndLiftingPartII §1.2 (clause (c)) | open head; design | yes | Lie algebra by dual numbers |
| 2.3(g) | AbelianDualityAndLifting §1.1 (clause (g)); SchemeAndStackFoundations Layer 3 (tangent modules of a group scheme over a base); NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle of a smooth group scheme); AbelianDualityAndLiftingPartII §1.2 (clause (b)) | designs; the Layer 3 section is a unit AbelianDualityAndLifting adds (not on main); the Layer 1 section is §1.13 at the head of the NeronModelsAndHeights pull request | yes | |
| 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; AbelianDualityAndLifting §1.1 (clause (a)) | open head; design | yes | |
| 3.4(b) | AbelianDualityAndLifting §2.3; AbelianDualityAndLiftingPartII §1.1 (clause (c)) | designs only | yes | |
| 3.4(g), headline | AbelianDualityAndLifting §§1.1, 3.5 (clauses 1.1(a), 3.5(c)); AbelianDualityAndLiftingPartII §1.2 (clause (c)) | designs only | yes | degree `(pⁿ)^(dim A)` |
| 3.4(h) | SchemeAndStackFoundations §2.9; AbelianDualityAndLiftingPartII §1.1 (clause (c)) | main; design | §2.9: the sheaf `𝔾_a`, not the group scheme | C01 |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 (and §A3.5, Check only); AbelianDualityAndLifting §3.5 (clauses (a), (c); (b), Check only) | main; design | yes | universal property with linear kernel maps, base change; the last Check of §A4.2 |
| unit 4.27 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | main | yes | relative spectrum, torsor classes, vanishing on affine schemes |

The comparisons (AdicSpacesPartIV §F1.5, PadicDifferentialEquationsAndRigidCohomology §§RD.0.4 and RD.0.5, ReductiveGroupsPartII §RG2.3.7, ReductiveGroups §7a.2, AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4) exist on main under those ids and say what is attributed to them.

## The mechanical checks

Dependencies: `depcheck: 157 roadmaps, 1022 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Sections: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all absent); it read DivisorClassesOnSurfacesOverFiniteFieldsPartII at the head of its open pull request.

## Verified sound

- Declarations read: 3 of 3, each against its elaborated type; no binder lost, no `set_option`, no sorry'd data, `theorem` throughout, imports by module.
- Targets read: every line of the README (4 sections of Layer 1 with 12 + 10 clauses, 1 section of Layer 2 with 9 clauses, 2 sections of Layer 3) and the supplier unit; 37 rows recomputed above.
- Checks tested: 53 Checks (50 of the README, 3 of the supplier unit) and 7 Examples recomputed; none false, none a restatement; C02 and N03 concern two of them.
- Pinned declarations opened: 25 of Tau Ceti and 12 of Mathlib, all present under the names and namespaces the README writes, with the hypotheses it attributes to them.
- Locators verified in the text: MilneADT III Theorem 5.1 and Lemma 5.3 (printed p. 267; MilneADT lines 9595–9620); Asok09 Definition 4.1, Proposition 4.3, Remark 4.4 and its pointer to Jouanolou's Lemme 1.5 (Asok09 lines 80, 94–127); OAI26TCD §1.2 p. 2, Definition 13.3 p. 63, §13.2.2 and the proof of Lemma 13.7 p. 67, §13.3.1 p. 69 (OAI26TCD lines 61, 3145, 3321, 3327, 3441, printed pages read from the running heads); OAI26lib, the class `AS` (OAI26lib lines 22–47). 10 locators.
- Sibling citations checked: 20 rows above; ownership searched by object on main and at the open heads for Jouanolou's device, the box algebra, the Artin–Schreier sequence of a universal vector extension and derivations of weak completions: no second owner.
- Supplier unit: belongs to SchemeAndStackFoundations Layer 4 by the filed text (filed text, §2(i), board issue 45401, which names that roadmap as its home); general (any scheme with such sections), precise, its sources are the two locators the README gives; `additions.json` has a record for it and one for the planned statement on derivations, stated here as 1.6 with the sentence saying where it belongs.
- Policy: no pull-request number, no machine path, no process narrative in the README, the Lean file or the unit; the pull request changes only the package folder.
- Filed text: 4 sections compared (with the scope, conventions, "Known" and "Nearest text" paragraphs); departures: none. The one difference of wording, "at most `k + 1` multiplications" in the route of 1.1(j), is the row `corrected: F01` of the third repair's report and agrees with the supplier's definition of linear growth. Section 1.5 (filed §4(c)) keeps the filed statement; its route is another one, written in full, and the filed route is recorded beside it.

## Not verifiable

- AbelianDualityAndLifting and AbelianDualityAndLiftingPartII at the state their packages have now: only their accepted designs were readable. The ids and clause letters cited agree with the designs.
- The locators into the formal library other than the one file read (about 80 files named in the clause locators): the sources service refused the repository's host, so those files were not opened and the declaration names in the locators were not checked. No remark rests on them.
- Jou73, recorded as uncertified: cited by its locator; Asok09 confirms the number of the lemma.
- Ownership against board packages not in this checkout was not checked.

Source independence: 8 passages compared with 4 sources (MilneADT, Asok09, OAI26TCD, OAI26lib), none shared beyond lists of hypotheses the mathematics forces (at most 9 consecutive words, MilneADT line 9602); largest share OAI26lib, 43 of 52 lines that carry a source key; contents compared with OAI26lib by the folders its locators name (not by its files, which could not be read): the layers do not follow its folders (1.5 and 1.1(l) come from the folder of Layer 3's files, 1.6 from that of 1.1, the folder of 1.2 is split between 1.2 and 2.3): independent.

Research link: 3.4, 3.7 and the rings of 1.1 are inputs of the formal proof (OpenAI, 2026, formal library) that the rank and leading-coefficient formula over function fields follows from finiteness of one primary part of `Ш`, the statement of Kato and Trihan as OpenAI (2026), §1.2, cites it; rests on the README's Summary and OAI26TCD line 50.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test: headline 3.7 is stated by no cited source; its nearest text, Milne, Arithmetic Duality Theorems, III Theorem 5.1 (second edition, BookSurge 2006, read on the author's page), treats another object. Field: arithmetic geometry. Headlines 3.4 and 1.5 are carried by the OpenAI formal library (a repository, not refereed; one file read), which maintainers' decision 1 covers. No cited author matches the pull request's author. Lowest rung: Tau Ceti's weak completions, Witt vectors, Gröbner bases.

## Source issues

- **Gap** in Asok09 at Proposition 4.3, p. 3: the source says to choose sections of the line bundles of an ample family, without saying which; it should be the sections of Definition 4.1, whose non-vanishing loci are affine and cover the scheme; affects nothing.

## For the human reviewers

- Scope: section 3.7 (README lines 1171–1267), listed as a headline in the Summary, is derived in the README and cites no source that states it; MilneADT III Theorem 5.1 is given as the nearest text.
- Licence: `sources.toml` records OAI26lib and OAI26TCD with `licence_class = "author-page"` on the host raw.githubusercontent.com; the sources service now answers that this host is in no licence class.
- Not tested: OAI26lib has the largest share of the locators; only `CrystallineCohomology/ASSpec.lean` was readable, so wording and arrangement were not compared with its other files, nor `exists_basis_boxMonomials` with its `Box.lean`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5b99b0e7c92558815f101d8edd8eaa06c7a7553a", "job": "RT-CrystalsAndSyntomicWindows~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x73"} -->
