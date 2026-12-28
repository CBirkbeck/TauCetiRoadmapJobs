<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48300#issuecomment-8152050023 -->
Red team round 2 pass a (claude) of 40ec6ac

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test: headline 3.7 (abelian schemes with no projectivity, any base) is stated by no cited source; Milne, Arithmetic Duality Theorems (first edition Academic Press 1986, second BookSurge 2006, title page read), III Theorem 5.1, gives its vector part. Headlines 3.4 and 1.5 are carried by the OpenAI formal library, covered by maintainers' decision 1. Field: arithmetic geometry. No cited author is the pull request's. Lowest rung: Tau Ceti's weak completions and Gröbner bases.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 7 passages compared with 3 sources (MilneADT III §5, Asok09 §4, OAI26lib `ASSpec.lean`), none shared beyond hypothesis lists the mathematics forces (at most 10 consecutive words, MilneADT line 9617); largest share OAI26lib, 40 of 46 locators; contents compared with OAI26lib by the folders its locators name, its listing not readable: independent (its folders are split across 1.1(l), 1.2, 1.5, 2.3 and 3.4; the order rings, maps, sequence is forced by the needs of 2.3(h) and 3.4).

**Research link:** 3.4 is the step at the characteristic in the formal proof (OpenAI 2026) that the rank and leading-coefficient formula over function fields, as Kato and Trihan state it, follows from finiteness of one primary part of `Ш`; its nearest published form is Milne 2006, III Theorem 5.1. Rests on the README's Summary, OAI26TCD line 50 and MilneADT.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline 3.7 goes beyond what the OpenAI formal library carries (abelian schemes with no projectivity) and cites no source that states it. No finding (P1 or P2) is raised: the two findings of round 1 are repaired, no repair introduced an error, and the second full pass found no false statement. One small correction and one format note, none blocking. Every clause of the README and the supplier unit was recomputed (tables below); the library names were opened at the pins; AbelianDualityAndLifting was read at the head of its open pull request and AbelianDualityAndLiftingPartII as its package on the board, which round 1 could read only in part.

## Earlier findings, checked at this head

**Round 1, pass a, F01 (P2), weak-completion facts cited one hop short: repaired.** The opening of 1.2 now reads "Clause (a) of the section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1, from which AbelianDualityAndLiftingPartII §1.1(a) takes its definitions, gives what the routes below use of them", and the needs lines of 1.1(c), 1.1(e), 1.2(a)–(d), 1.2(g), 1.2(i) and 1.6 name that section. I opened the unit that the package of AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1 (headed "weak completeness relative to a subring"): its clause (a) states `W/pⁿW ≅ A/pⁿA`, weak completeness of `W` over the image of `C`, the unique extension of ring maps, regularity of `p`, the units `1 − pa` and the integral clause, in the hypotheses the README quotes. §1.1(a) of that package keeps the definitions and (i)–(v), as the README now says. No new error: the six facts listed in the Conventions (lines 103–107) are the six of the unit.

**Round 1, pass a, F02 (P2), and pass b, C01, the vector group cited to a section that has only the sheaf: repaired.** 3.4(h) now reads "`Z` is the affine space `𝔸ⁿ_R = Spec R[x_1, …, x_n]` (Mathlib `AlgebraicGeometry.AffineSpace`) with the addition of its ring-scheme structure (Tau Ceti `AlgebraicGeometry.AffineSpace.commRingObjAsOver`) … smooth of relative dimension `n` over `Spec R` (Mathlib `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`)". All three declarations exist at the pins under those names (the Mathlib instance asks for `[Finite n]` and gives relative dimension `Nat.card n`; the Tau Ceti instance is a `CommRingObj` on `𝔸(n; S)` over `S`). The same repair in 3.7 cites `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`; the pinned file has it with `isAddMonHom_totalSpaceFreeIso_hom`, so "an isomorphism of additive group schemes" in the contract is supported.

**Small corrections and notes of round 1.** Pass a: C01 (constant relative dimension) repaired by the paragraph of 3.7 beginning "The constancy of the relative dimension is no restriction", which is correct (the dimension is locally constant, and each clause of (c) is local on `S`); C02 repaired (`WittVector.isAdicCompleteIdealSpanP` is named in 1.1(e) and exists at the pin for a perfect ring of characteristic `p`); C03 repaired (needs line of 2.3(e)); N02 repaired (the roadmap's name stands before each id in the Comparisons of 1.1(h) and 3.4(d)); N03 repaired in the unit. Pass b: C02 repaired (the Check of 3.4(d) now uses `K[w]/(w^p)`, where `1, …, w^(p−1)` are independent and `w^p = 0`: it can fail and does not); C04, N01, N02, N03 repaired as described. Pass a N01 and pass b C03 (the id 4.27) need no edit; see N01 below.

No finding S01 is raised.

## C01 — "In particular an abelian scheme" in 1.2(i) is covered by no convention

The Conventions fix the meaning of *abelian scheme* for 2.3 and 3.4 (projective) and for 3.7 (Tau Ceti's, no projectivity), and say nothing for 1.2. In 1.2(i) (line 654) the surjectivity of `A(s) → A(φ∘s)` is claimed for "a commutative group `A` over `Spec k` that is smooth and quasi-projective, in particular an abelian scheme". Read with the projective meaning this is right; read with Tau Ceti's it claims quasi-projectivity that no cited section gives: AbelianDualityAndLifting §1.1(a3), at the head of its open pull request, says that projectivity of every abelian scheme over a general base is not asserted. Writing "In 1.2(i), 1.2(j), 2.3 and 3.4" in the Conventions (line 71), or "a projective abelian scheme" in 1.2(i), settles it. No stated result changes.

## N01 — The id 4.27 of the supplier unit is claimed by several other additions

On main, Layer 4 of SchemeAndStackFoundations ends at 4.26 and its README names 4.27 nowhere as a section, so 4.27 is the id the unit should carry today. The open revision of SchemeAndStackFoundations adds a section of another subject under that id (connectedness of zero schemes of sections of ample line bundles), and so does the package of AbelianDualityAndLiftingPartII on the board (smoothness of Hilbert schemes); both were opened. The second to merge renumbers its addition and its citations.

## The pass: declarations of `Suggested.lean`

No Lean was run. The elaborated types were compared with README 1.5; no binder is lost.

| declaration | context | README | instances computed | result |
|---|---|---|---|---|
| `boxIdeal` (def, real body) | `(R) [CommRing R] {I} [Fintype I] (p : ℕ) (a : I → I → R)`; no section variable | 1.5, `(x_i^p − Σ_j a_ij x_j)` | `I = ∅`: span of `∅`, `⊥`; `I = {1}`, `p = 2`: `(x² − ax)` | agrees |
| `BoxAlgebra` (abbrev, real body) | same | 1.5, `K(a)` | `I = ∅`: `R`; `R = 𝔽_p`, `a = 1`: `𝔽_p[x]/(x^p − x)`, `p` points | agrees |
| `exists_basis_boxMonomials` (theorem, `sorry`) | adds `{p} (hp : 1 < p)` | 1.5 | `R = 0`: zero module, a basis on any index; `I = ∅`: one function `∅ → Fin p`, basis `{1}`; `p = 1`, `a = 1`, `R = ℤ`: `ℤ[x]`, one index, false, excluded by `hp`; swap matrix, `p = 2`: `1, x₁, x₂, x₁x₂`, `4 = 2²` | true as typed, at the README's generality |

Headlines: 1.5 (stated), 3.4 and 3.7 (named in the module docstring as not statable; the pins have no universal vector extension and no Verschiebung of a group over a base). No padding: the theorem needs the S-polynomial computation of the route before `MonomialOrder.IsGroebnerBasis.basisQuotient` applies.

## The pass: statements of the README and the unit

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1(a) | `𝔽_8`, `p = 2`; identity map | `a(α² + α) = α⁴ + α² = α`; period lcm closes sums and products | holds | none |
| 1.1(c) Frobenius lift, `δσ = pσδ` | `x = y + pz`; `T⁻¹`, `p = 2`; `d/dT` | `(Σ a_i T^i)^p ≡ Σ a_i T^(pi)`; `−2T⁻²` both sides; `pT^(p−1)` against `p` | holds | none |
| 1.1(d) | uniqueness on `x − y = pⁿz` | `f(x) − f(y) = pⁿ f(z)`; `c_i(1/(1 − pT)) = p^i` | holds | none |
| 1.1(e) | `F∘ev_u` and `ev_u∘σ` on `T` | `F[u] = [u^p] = [u]^p`; `p = 2`, `u = 1`: `1/(1 − 2) = −1` | holds | none |
| 1.1(f)(ii), (vi) | cited lemma with `f = d`, `s = {0, 1}`, `a_0 = 1`, `a_1 = −1`; `a₁ = 1`, `a₂ = 1 + p^m` | sum is `x − F^d x`, `constantCoeff a_0 = 1 ≠ 0`; `F(x) = (1 + p^m)x`; `p = 2`, `m = 0`: zeroth coefficient of `2` is `0` | holds; the pinned lemma on `W(k)` asks for `k` an algebraically closed field | none |
| 1.1(g) | inverse; saturation; `k((T))` | `1 − f^(−d) = −f^(−d)(1 − f^d)`; `p(f^m x − x) ∈ p^(n+1)A ⇒ f^m x − x ∈ pⁿA`; with `p = 0`, `px = 0` periodic | holds | none |
| 1.1(h), (i) | `cT^i` at both ends; lift of a returning series | `δ_v σ(cT^i) = a_W(c) ε_v p i T^(pi) = pσδ_v(cT^i)`; coefficients in `W(𝔽_q)` are fixed by `a^m` | holds | none |
| 1.1(j) | truncation at `n`; `1/(1 − pT)`; `n = 0` | `k + 1 ≤ n` factors, order `≥ −cn`; coefficient of `T` at `n = 2` is `p ≠ 0`; ring `0` | holds | none |
| 1.1(k)(ii) | prescriptions for `g`; `j = 0`, `g = 1` | `g_i = (x_0)_i` for `i < j`, `g_i = (x_∞)_(−i)` for `i > −j`, compatible iff projection `0`; `g = 1 ≠ 0` in both tails of order `0` | holds, `j > 0` where stated | none |
| 1.1(k)(iii) | coefficient at the end `∞`; `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | `Σ_k b_(i+pk) a(x_(∞,k)) = Σ_k b_(i−pk) a(x_(∞,−k))`; `|i − pk| > (p − 1)j ≥ cn`; `(0, 0, 1)` both sides | holds | none |
| 1.1(l) | `ℤ/9`, `p = 3` | `D(3, 0) = (9, 0) = 0` | holds | none |
| 1.2(a), (b) | free module; pair `(b, b′)` | `⋂ pⁿ(⊕A) = ⊕⋂ pⁿA`; `(X − (b, b))(X − (b′, b′))` vanishes at `(b, b′)` | holds | none |
| 1.2(c) | `x = i(ψ_0 x) + uy` | `δ(x) = ψ_0(x) + ε·ψ_0(y)`, so `ψ_0(x) = 0` then `ψ_0(y) = 0`; `A = 𝔽_p`: kernel `(X²)` | holds | none |
| 1.2(e) | `m = 0, 1`; kernel of `P/(X)^m → A/I^m`; `ℤ[x]/(2x)` | `0`, `R`; constant term lies in `R ∩ I = 0`; `ℤ ⊕ (ℤ/2)x` | holds | none |
| 1.2(f) | `R = ℤ`, `f = 2`; `R = ℤ_p`, `M = N = ℚ_p`, `f = 0` | `𝔽_2 ⊗ f = 0`; `ℚ_p ⊗ f = 0` on a nonzero module, hypothesis fails | holds | none |
| 1.2(g) | `A = R × R`; `p = 0` | `(x)^m = (x)`, `x ↦ 0` in every jet; `A† = A`, Krull and (f) give `⋂ I^m = 0` | holds | none |
| 1.2(h) | fibres of `R ⊗_K A` over `R` | `k ⊗_R (R ⊗_K A) = k ⊗_K A`, a domain | holds | none |
| 1.2(i), (j) | lift for `E`; `𝔾_m`, `(ℤ_5, (5))`, `(ℤ, (5))` | `q` onto on points by the definition of a vector extension, vector difference lifts since `φ` is onto; `2 ∈ 𝔽_5^×` has no lift in `{±1}` | holds | C01 |
| 1.5 route | S-polynomial; `L_i = 0`; both nonzero | `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`; exponent of `x_i`: `≥ p` against `≤ 1` | remainder `0` | none |
| 1.6 | Leibniz on `c·s_1⋯s_r`; `T d/dT` on `Σ p^m T^m` | terms `d(c)·∏s` and `c·∏` with one factor in `d(s)`, at most `m + 1` factors; `pT/(1 − pT)²` | holds | none |
| 2.3(b) | `𝔾_a`, `𝔾_m` | `V = 0`; `V = 1` | holds | none |
| 2.3(d), (e) | `ι = ∅`; difference of two solutions | `Γ` a graph, `F = γ∘q`; a splitting of the zero cocycle, `0` by universality | holds | none |
| 2.3(g) | surjectivity of `Tan_s E → Tan_s A` | lift over `R[ε]`, subtract `i` of the vector part of its reduction | holds | none |
| 2.3(h) | `n = 1`, `M = 0`, `R = 𝔽̄_p[w]/(w^p)` | `v = w^(p−1)`: `w·v = 0`, `u·v ≠ 0` in `R[u]/(u^p)` | holds; local rings needed | none |
| 2.3(i) | `x ∈ E(t)`; vector point `w = v^(p)` | `Fr_E V_E x − F̃r Ṽ x = px − px`; `V_E(i w) = p·i(v) = 0` | holds | none |
| 3.4(a) | `0 → 𝔾_a → 𝔾_a²`; `g = F` on `𝔾_a`; `0 → 0 → ℤ/2` | `2 ≠ 1`; kernel `α_p` has points over `K[ε]/(ε^p)`; open immersion, smooth, not onto (not claimed) | holds | none |
| 3.4(d) | functionals with `λ_j(1) = 0`; relation with top exponent `b`; `R = 0` | `(Λ_b * λ_j)(w^d) = (b_j + 1)[d = b + e_j]` for `deg d ≤ deg b + 1`; `Λ_b` gives `α_b·∏ b_i! = 0`; no `e : 0 → K` | holds | none |
| 3.4(e)–(g) | two writings of `z`; `v = 0` | differ by `g(y − y′) = i(w′ − w)`, so `j(v)·(w′ − w) = 0`; unique `y = 0` | holds | none |
| 3.4 headline | `R = 𝔽_p`; `R = 0` | image of `pc` has `pⁿ` elements; all groups `0` | holds | none |
| 3.7 | rigidity; (b) with `λ = −u_V`; `y² = x³ + x` over `𝔽_5`; `g = 0` | `f(z + z′) − f(z) − f(z′)` descends to `A × A`, `0`; `D(z + v) = D(z) − u_V(v)`; points `(0,0), (2,0), (3,0), ∞`, trace `2`, `t⁴ = m` solvable in `𝔽_5^×` iff `m = 1`; trivial groups | holds; agrees with Milne's sequence on the vector part | none |
| unit 4.27 | `m = 0`; `ℙ^m`; one section on `ℙ¹` | `X̃ = X`; `Σ λ_j(s_j) = λ(s) = 1`; `π` the inclusion of `𝔸¹` | holds | N01 |

## Supplier citations

AbelianDualityAndLifting: head of its open pull request. AbelianDualityAndLiftingPartII: its package on the board. NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartII: heads of their open pull requests. The others: main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), (b) | NeronModelsAndHeights §1.1(a) | yes | yes | end maps, coefficient maps |
| 1.1(c), (e), 1.2(a)–(d), (g), (i), 1.6 | AdicSpacesPartIV Layer F1 (section on weak completeness relative to a subring) | as the unit of AbelianDualityAndLiftingPartII | yes | clause (a), all six facts |
| 1.1(c), (e), (j), 1.2(a)–(d), (g), (h), 1.6 | AbelianDualityAndLiftingPartII §1.1(a) | yes | yes | definitions, (i)–(iv); linear growth with at most `n + 1` factors |
| 1.1(f)–(i), (l) | AbelianDualityAndLiftingPartII §1.1(b) | yes | yes | reductions |
| 1.2(i) | AbelianDualityAndLiftingPartII §§1.2(c), 2.3(a), 3.5(d) | yes | yes | `q` onto on points is in §1.2(b); second statement of §3.5(d) |
| 1.2(i), (j) | SchemeAndStackFoundations §4.27 | this package's unit | yes | N01 |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes | yes | *henselian_smooth_lifting* |
| 2.3(a), (g) | AbelianDualityAndLifting §1.1(g) | yes | yes | |
| 2.3(a)–(c), 3.4(b), (h) | AbelianDualityAndLiftingPartII §1.1(c) | yes | yes | |
| 2.3(b), (c), (i), 3.7 | AbelianDualityAndLifting §3.5(a) | yes | yes | uniqueness of `V` with `V∘F = pⁿ` |
| 2.3(d)–(g), (i), 3.4 | AbelianDualityAndLiftingPartII §1.2(b), (c) and its Comparison | yes | yes | universality: unique splittings and constant rules on `A × A` |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 2.3(g) | SchemeAndStackFoundations Layer 3 (tangent modules of a group scheme over a base) | as the section the AbelianDualityAndLifting pull request adds | yes | |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle of a smooth group scheme) | as an addition of the NeronModelsAndHeights pull request | yes | |
| 3.4(a), headline | AbelianDualityAndLifting §1.1(a) | yes | yes | (a3) |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes | |
| 3.4(g), headline, 3.7 | AbelianDualityAndLifting §3.5(c) | yes | yes | degree `(pⁿ)^(dim A)` |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes | yes, for the sheaf | scheme from the libraries |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 (A3.5, Check only) | yes | yes | A0.3(1) for every `T → S`; A4.2 with base change |
| unit 4.27 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | yes | yes | |

Dependency check: `depcheck: 158 roadmaps, 1036 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it read DivisorClassesOnSurfacesOverFiniteFieldsPartII at the head of its open pull request.

## Verified sound

- Declarations read: 3 of 3. Targets read: 42 clauses (1.1(a)–(l), 1.2(a)–(j), 1.5, 1.6, 2.3(a)–(i), 3.4 with (a), (b), (d)–(h), 3.7) and the unit; every line of the README and of the Lean file was read.
- Checks tested: the 50 Checks of the README and the 3 of the unit; none false, none vacuous.
- Pinned declarations opened: 41 (those named in the needs lines and contracts, among them the five the repair added), each under the name, namespace and file the README gives.
- Locators verified in the texts: 6. MilneADT III Theorem 5.1 and Lemma 5.3, printed p. 267 (MilneADT lines 9595–9620); Asok09 Definition 4.1, Proposition 4.3, Remark 4.4 (Asok09 lines 94–127); OAI26lib, the class `AS` with its four fields (OAI26lib lines 22–47).
- Sibling citations checked: the 20 rows above. Ownership of Jouanolou's device searched by object on main and at the open heads: no other owner.
- Supplier unit: general (any scheme with such sections), precise, placed after 4.26 in the form of that heading; its two sources carry locators the README gives; its route follows from §§2.3 and 2.6 as it says. `additions.json` has a record for it and one for 1.6, which says where it belongs.
- Policy: no `lemma`, no `set_option`, no pull-request number, no machine path, no process narrative; the pull request changes only the package folder.
- Filed text: 4 sections compared (with the scope, ownership, notation and "Known" paragraphs); departures: none. The rows `corrected:` of the repair of round 1 (the opening of §2 and the "Owned elsewhere" paragraph, board issue 45401) match the findings they name; the route of §1(j) stands as corrected in an earlier round; §4(c) is 1.5 with the filed statement.

## Not verifiable

- The files of the formal library other than `CrystallineCohomology/ASSpec.lean`: not readable here, so the declaration names in the other locators were not checked. No remark rests on them.
- Jou73, Lemme 1.5: paywalled, cited by its locator; Asok09 confirms the number.
- The existence steps of the T2 routes of 2.3(d) and 3.4(b): read for consistency with the supplier's definitions; uniqueness and the degenerate cases were recomputed.

## Questions for the author

- Is there a published statement of the sequence of 3.7 (the description of `E(A)` in characteristic `p` as the push-out of `A^(p)` along `ker V → V(ω_{A^∨})`, in Mazur and Messing or a later text) that can be cited there? I opened none.

Source independence: 7 passages compared with 3 sources (MilneADT III §5, Asok09 §4, OAI26lib `ASSpec.lean`), none shared beyond hypothesis lists the mathematics forces (at most 10 consecutive words, MilneADT line 9617); largest share OAI26lib, 40 of 46 locators; contents compared with OAI26lib by the folders its locators name, its listing not readable: independent (its folders are split across 1.1(l), 1.2, 1.5, 2.3 and 3.4; the order rings, maps, sequence is forced by the needs of 2.3(h) and 3.4).

Research link: 3.4 is the step at the characteristic in the formal proof (OpenAI 2026) that the rank and leading-coefficient formula over function fields, as Kato and Trihan state it, follows from finiteness of one primary part of `Ш`; its nearest published form is Milne 2006, III Theorem 5.1. Rests on the README's Summary, OAI26TCD line 50 and MilneADT.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test: headline 3.7 (abelian schemes with no projectivity, any base) is stated by no cited source; Milne, Arithmetic Duality Theorems (first edition Academic Press 1986, second BookSurge 2006, title page read), III Theorem 5.1, gives its vector part. Headlines 3.4 and 1.5 are carried by the OpenAI formal library, covered by maintainers' decision 1. Field: arithmetic geometry. No cited author is the pull request's. Lowest rung: Tau Ceti's weak completions and Gröbner bases.

## Source issues

- **Misprint** in MilneADT at III §5, before Theorem 5.1, p. 266: the source says the relative Frobenius is that of the vector group of `ω_A`; it should be the vector group of `ω_N`; affects nothing.
- **Gap** in Asok09 at Proposition 4.3, p. 3: the source says to choose sections of the line bundles, without saying which; it should be the sections of Definition 4.1, with affine non-vanishing loci covering the scheme; affects nothing.

## For the human reviewers

- **Scope.** Section 3.7, a headline of the Summary, is derived in the README for Tau Ceti's abelian schemes over any base of characteristic `p` and cites no source stating it; the formal library carries the projective case over a ring (3.4).
- **Licence.** `sources.toml` records OAI26lib and OAI26TCD with `licence_class = "author-page"` for files of github.com/openai/math (Apache-2.0 by its LICENSE); `boxIdeal` and `BoxAlgebra` state the objects that the README's locator of 1.5 names `ideal` and `AlgebraK` in its `CrystallineCohomology/Box.lean` (not opened here).
- **Not tested.** OAI26lib has the largest share of locators; only `CrystallineCohomology/ASSpec.lean` was readable, so wording and arrangement were compared with that file and by the paths cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40ec6ac6083625b5d7b32f2dfeaffac2b409e1ec", "job": "RT-CrystalsAndSyntomicWindows~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
