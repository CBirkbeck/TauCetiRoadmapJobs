<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8150718325 -->
Red team round 2 pass b (claude) of 5d7c8dc

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (Stix12 Proposition 48 and its proof against §R07.1.45, a different argument: invariant derivations where the source uses the freeness of differentials; OAI26TCD §1.2, Definitions 13.5 and 13.10, (13.2), Lemma 13.12 against the last paragraph of §2.2; OAI26lib `orbitProd`, `CrystalTrace` and the statement `criterion` against §2.2 (b), (d), (e)), none shared beyond formulas, standard names and one clause of 12 words on point counts at good reduction (OAI26TCD line 61); largest share OAI26lib, 40 of 46 locators, unchanged by the repair; contents compared with OAI26lib's folder FrobeniusPolynomials (a file list, not a table of contents): Layer 0 gathers two lemmas the library keeps apart, §2.2 (f), (g) and §1.1 (f) have no file, and the order of Layers 1 and 2 is forced by §2.2 (c) needing §1.1 (e): independent. Demazure 1972 was not read.

**Research link:** §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input of its proof of the Birch–Swinnerton-Dyer formula over function fields; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and on OAI26lib and Stix as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §§1.1 (c)–(e) and 2.2, carried by github.com/openai/math (not refereed). Field: arithmetic geometry. Height one: Demazure, Springer LNM 302 (1972), text not opened. No cited author is the pull request's author. Layer 0 is stated at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Both findings of round 1 and the seven small corrections and notes that were
applied are repaired at this head, and no repair introduced an error. The new Lean statement of
§2.2 (f), its three restated definitions and the new paragraph "Without the inputs" were recomputed
on four instances and compared with the supplier they restate; the full pass was run again on every
target, on both supplier additions and on all seven declarations. No finding; one format note.
Accepted; one format note, not blocking.

## The findings of round 1 at this head

| earlier remark | state | the repaired passage (witness) |
|---|---|---|
| pass a, finding 1 (P2): the gloss of (Mod) dropped "`p` a non-zero-divisor of `R`" | repaired | Conventions, Inputs, lines 163–165: "for every ring `R` weakly complete and dagger-finite at `p` on which `p` is a non-zero-divisor and every reduction `π : R → k` at `p` onto a field, every group over `k` with a universal vector extension has a model over `π`". On `R = k = 𝔽_p`, `π = id`, `p = 0` is a zero divisor, so nothing is claimed. It agrees with clause (field) of (Mod) in AbelianDualityAndLiftingPartII §3.5 (e), read in that roadmap's package. The module docstring (first "Not statable" bullet) has the same hypothesis. |
| pass b, finding 1 (P2): the trace headline §2.2 (f) is statable and was absent | repaired | `charpoly_eq_scaleRoots_of_degree_dvd_det` (`Suggested.lean`, line 206), with `IsFittedToCounts`, `pointOver`, `transportHom`; the docstring lists it under "Stated below"; README §2.2 (f), paragraph "Without the inputs" (lines 609–622). Checked below: true on the instances tried, agrees with the README, definitions identical to the supplier's. |
| pass a, C01: consumers named as if they existed | repaired | Summary, lines 7–9: "through the planned roadmaps FunctionFieldLeadingTermsPartIII, whose filed target applies … and FunctionFieldLeadingTermsPartIV, which takes that identity among the inputs of its assembly"; Downstream consumers calls both "a planned roadmap". FunctionFieldLeadingTermsPartIV has an accepted design on the board that lists "CrystalTrace (CrystalsAndSyntomicWindowsPartV §2.2 (e))" among its inputs; FunctionFieldLeadingTermsPartIII has a filed target only. |
| pass a, C02: "commutative bialgebra" | repaired | Tau Ceti contracts, line 861, and step (iii) of the added unit §R07.1.45: "for a commutative Hopf algebra" / "for the commutative Hopf algebra `Λ`". |
| pass a, C03: the Example of Layer 0 | repaired | lines 285–287: "the invariance that the proof of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 derives from its conjugation hypothesis". |
| pass a, C04 and pass b, C03: the second Example of Layer 1 | repaired | lines 462–465: "`det(P · E) = det P · p^(dim A)` with `P` invertible, in agreement with the divisibility of (e)". Values: `dim A = 1`, `E = diag(1, p)`, `det = det P · p`. |
| pass a, N01: the Summary on §0.4 | repaired | lines 45–49: "`Q` a monic rational polynomial of the same degree such that … ; then `Q` has `p`-integral coefficients and `P` is its image". |
| pass a, N02: the general form of §1.1 (b) in Lean | disputed by the repair, with a reason that holds | a `k`-module structure on the dual-number tangent space carries proofs about the group law; the docstring's statement about the pins is true. Not raised again. |
| pass b, C01: the pointer to §F2.3 | repaired | §0.4, lines 257–261, now carries the comparison; AbelianSchemesAndArithmeticModuliPartII §F2.3 on main and `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` at the pin are both the two-sided form with monic integer tests at which both resultants are nonzero, as the sentence says. |
| pass b, C02: §0.3 is used by no section | repaired | §0.3, lines 208–209: "stands on its own: the sections below use only its local case". |

No repair introduced an error: each new sentence was recomputed (table of the adversarial pass, rows
marked "new").

## N01 — The Summary's second headline still reads as conditional, while §2.2 (f) and the Lean file now also state it without the three inputs

The Summary (lines 29–31) ends the trace headline with "this holds given the Frobenius-polynomial
hypothesis, the identity of degrees with determinants on Tate modules, and the image and degree
theorems for isogenies", and `Suggested.lean` states it with none of them. Only the Acceptance-test
bullet and the paragraph "Without the inputs" explain why. A clause in the Summary ("for abelian
varieties over finite fields the three are theorems of the cited roadmaps, §2.2 (f)") would spare a
reader the search. Wording only; the filed status of §2.2 (b), (c), (e) stays as it is.

## Verified sound

**Declarations of `Suggested.lean` (7 read; every line of the file read).** No `variable` block, no
`set_option`, no `lemma`, no sorry'd data, imports by module. The elaborated types were compared with
the README statements.

| declaration | section | context (binders, instances) | README side | Lean side | result |
|---|---|---|---|---|---|
| `det_mem_maximalIdeal_pow_of_rank` | §0.3 | `[CommRing R]`, `[Fintype n] [DecidableEq n]`, `𝔪` with `[𝔪.IsMaximal]` | `det M ∈ 𝔪^(N − r)` | `M.det ∈ 𝔪 ^ (card n − rank (M mod 𝔪))`; `rank ≤ card n`, so the subtraction is not junk | agree |
| `eq_map_of_resultant_tests_of_fixed` | §0.4 | `[Fact p.Prime]`, `[CommRing R] [Nontrivial R]`, `hR`, `ι`, `s`, `hs`, `hP`, `hsP`, `hQ`, `hdeg`, `htest` | `Q₀ ∈ ℤ_p[X]` with images `Q` and `P`; `j(P) = Q` | the same conjunction, resultants at natural degrees | agree |
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel` | §1.1 (b), abelian varieties | `[Field K]`, `[Fact p.Prime] [CharP K p]`, `hf`, `hker` over `T : Scheme.{u}` with `p = 0` on `T` | `deg f = p^(dim ker Tan f)` | rank at `B.zeroPoint` `= p ^ finrank K (ker (tangentSpaceMap f))`; `hker` is `F_T ≫ x = F_T ≫ t ≫ 0_A` with Tau Ceti's absolute Frobenius | agree |
| `pointOver` | §2.2 (f) | `[Field k] [CommRing R]`, `i : k →+* R` | points over `i` | `Over.mk (Spec.map i)` | identical to the supplier's body |
| `transportHom` | §2.2 (f) | `σ`, `hσ : σ.comp i = i`, `[GrpObj G]` | `τ_*` | `a ↦ Spec σ ≫ a`, a monoid homomorphism | identical to the supplier's body |
| `IsFittedToCounts` | §2.2 (f) | `k`, `G`, `d`, `P` | fitted to the counts | monic, `P(0) ≠ 0`, `‖α‖² ≤ 1/#k`, `∏(1 − αⁿ) = #G(k′)/(#k′)^d` | identical to the supplier's body |
| `charpoly_eq_scaleRoots_of_degree_dvd_det` | §2.2 (f), form without the inputs | every hypothesis its own binder: `[Finite k]`, `hg`, `hP`, `[Nontrivial R]`, `hR`, `ι`, `s`, `hs`, `hI`, `ρ`, `hρ`, `v`, `hv` (over `Ω : Type u`), `hsv` | `χ(ρ(v)) = ι(b_G)`, `j(χ) = b_G`, `j(trace) = q · tr G` | `Q₀` with images `scaleRoots P q` and `(ρ v).charpoly`; for every `j`, the polynomial and trace clauses; the determinant clause of the README is not restated, as the README says | agree |

The three restated definitions were set beside `Suggested.lean` of the NeronModelsAndHeightsPartII
package at its board head b8c6103: the bodies are the same character for character (`pointOver`
differs only by the keyword `noncomputable`). The namespaces differ, so no fully qualified name is
declared twice.

Headlines: degree against determinant (not statable: no universal vector extensions with
coordinates, models or comparisons at the pins; named in the docstring), traces from matrix
realisations (stated), the trace identity (not statable, same carriers; named), height one (stated
for abelian varieties; the general form named with what it lacks). None of the four theorems follows
by one tactic or one library lemma: the pinned Tau Ceti has only the local principal case of §0.3
(`Matrix.pow_finrank_residueKer_dvd_det`) and the two-sided monic form of the recognition; no pinned
declaration and no `Suggested.lean` on main or at an open head states any of the four.

**Adversarial pass (rows marked "new" are statements the repair added or changed).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Lean (f), new | `g = 0`, `G = Spec k`, `I = ∅`, `P = 1` | counts `1 = ` empty product; `charpoly = 1 = scaleRoots 1 q`; trace `0 = −q · nextCoeff 1` | true | none |
| Lean (f), new | `E : y² = x³ + x + 1` over `𝔽_5`, `v = π̂_E = −3 − π_E` | `#E(𝔽_5) = 9`, `a = −3`; `P = X² + (3/5)X + 1/5`, `P(1) = 9/5`, `‖α‖² = 1/5`; `scaleRoots P 5 = X² + 3X + 5`; trace `−3 = −5 · (3/5)` | true | none |
| Lean (f), hypothesis on `v`, new | `v = π_E` against `v = π̂_E` | `τ_*` is `x ↦ x ∘ Spec τ`, `τ` the inverse of the `q`-power map, so `τ_* = π_E⁻¹` on points; `[5] ∘ π_E⁻¹ = π̂_E ≠ π_E` (`π_E² = −3π_E − 5 ≠ 5`) | the hypothesis singles out `π̂_E`; not vacuous (`Ω` an algebraic closure in `Type u`) | none |
| Lean (f), a wrong realisation, new | `E` ordinary over `𝔽_p`, `End E = ℤ[π]`, `R = ℤ_p`, `s = id`, `ρ(π) = α · 1` for the unit root `α` | `deg F(π) = F(α)F(β)`, `det ρ = F(α)²`; `F = X − c` with `c ≡ β` to high order: `v_p(F(β))` large, `v_p(F(α)) = 0`, so `deg ∤ det` | `hρ` excludes it, as the conclusion requires | none |
| Lean (f), uniqueness of the fitted polynomial, new | `|α| < 1`, `α ≠ 0` | `∏(1 − α_iⁿ) = Σ_S (−1)^{#S} β_Sⁿ`; the terms of largest modulus below `1` are the `α_i` of largest modulus, then divide by `1 − [α]` and repeat | unique, so "any fitted `P`" is `P_G` (NeronModelsAndHeightsPartII §§1.1 (b) (ii), 1.6) | none |
| "Without the inputs", (Det) from the cited sections, new | `f` finite flat of constant rank `N`; `f` not an isogeny | `f` is open and closed, so onto, an isogeny with `deg f = N`; `det V_ℓ(f) = P_f(0) = deg f` since `2g` is even (§§A6.10, A6.11); `deg = 0` off isogenies (§A6.1) | the three clauses of (Det) follow | none |
| `scaleRoots` convention, new | `P = X − 1/q`; `P_E` above | `X − 1 = q · P(X/q)`; `X² + 3X + 5 = 25 · P_E(X/5)` | true | none |
| (Mod), new gloss | `R = k = 𝔽_p`; `R = W(𝔽_q)` | hypothesis fails at `𝔽_p`; `W(𝔽_q)` meets it, as §2.2 (c) uses | true | none |
| §0.4 comparison sentence, new | `P = X + p`, `Q = X`, `ψ = X + p²` | `v_p(p² − p) = 1 ≠ 2`: both the two-sided and the one-sided test separate them | true | none |
| §0.3 | `N = 0`; `[1]` over `ℤ`, `𝔪 = 2ℤ`; `[[2,1],[2,3]]`; `diag(1,…,1,p)`, `diag(p,p)` over `ℤ_p`; a field | `1 ∈ 𝔪⁰`; `1 ∈ ℤ`; rank `1`, `det = 4 ∈ 2ℤ`; `p ∈ 𝔪 ∖ 𝔪²`, `p² ∈ 𝔪²`; singular gives `0` | true; route: `det Z` is a unit of the local ring `R/𝔪^(N−r)` | none |
| §0.4 | degree `0` with `F = 0`; `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `R = W(κ)²`, `s(x, y) = (F(y), x)` | `Res(1, 0) = 1`; `p ∤ 1 + p`; `1/p ∉ ℤ`; fixed elements `(x, x)` with `F(x) = x` | true | none |
| added §A6.44 | degree `0`; `P = X + p`, `Q = X`; `P = X`, `Q = X − 1`; `P = X`, `Q = X − 1/p` with `F = pT − 1 + p^N` | empty products; `p⁻¹ > p⁻²`; `1 > p⁻¹`; `|F(0)| = 1 > p^(−N) = |F(1/p)|` | true; the extension step and the cancellation of `Res(d, F)` were followed again | none |
| added §R07.1.45 | `α_p`, `μ_p`, trivial group, unitriangular Frobenius kernel, kernel of the `p²`-power map of `𝔾_a` | orders `p`, `p`, `1`, `p³`, and `p² ≠ p¹` without height one; `D_i = (id ⊗ d_i) ∘ Δ` is a derivation with `ι ∘ D_i = d_i` | true | none |
| §1.1 (a) | `3 ∣ 4` in `ℤ_(2)`, not in `ℤ`; `8 ∤ 4`; `R = k` | unit `3`; `π : ℤ → 𝔽_2` not local; `0^(dim ker) ∣ det` holds in both cases | true | none |
| §1.1 (b) | `id`; relative Frobenius of `E`; `[p]` on `E` ordinary and supersingular; characteristic `0` | `1 = p⁰`; `p = p¹`; `p² ≠ p`, with `e^p = e ≠ 0` and `u^p ≠ 0` in `k[u]/(u^(p²))` (the kernel of `[p]` in the formal group of height `2`, over any field); `deg [2] = 4` with vacuous hypothesis | true | none |
| §1.1 (c) | `[p]`, `[p²]` on ordinary `E`, `K = 𝔽̄_p` | `p = p¹`; `ℤ/p²` not killed by `p` | true; steps (2)–(5) followed again (`Φ(z) = z` on the basis gives `σ(c_z) = c_z`) | none |
| §1.1 (d) | `[p]` on ordinary `E`; `Ver : E^(p) → E` | `q = Fr`, `r = Ver`; `q = Ver` with `p` points, `r` an isomorphism | true | none |
| §1.1 (e), (f) | `[n]`; `dim A = 0`; `p ∤ deg f`; the kernel comparison | `det = n^(2g) = deg [n]`; `det = 1`; a unit; `dim ker Tan f = dim coker Tan f ≤ dim coker Θ = dim ker Θ` | true | none |
| Frobenius polynomials, resultants (Conventions) | `E` above; `Res(X + p, X + p²)` | `P_E(1) = 9/5`, `b_E = X² + 3X + 5`; `F(−p) = p² − p` | true | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `F = X − 1` | `1 = i · (−i)`; `det [[−1,−1],[1,−1]] = 2 = (i − 1)(−i − 1)` | true | none |
| §2.2 (c) | matrix sizes; `v = π̂_E`, `v = π_E` | `B` is `J × I`, `D` is `I × J`, `X^(#I) χ(BD) = X^(#J) χ(DB)` is `Matrix.charpoly_mul_comm'` with `A` of size `m × n`; `π̂π = 5` | true | none |
| §2.2 (d) | `d = 0, 1, 2`; `V = [[1,T],[T²,0]]`; twisted conjugation; composites | trace `1 + xy² + yz² + x²z`, reversed `1 + zy² + yx² + z²x`, difference `(y − x)(z − x)(z − y)`; the product telescopes; `c(t_(a_(n+1)), t_a)(v ∘ g) = O(n) · e_(a_n)(V_m)` by (C2) | true; (C4) used in the direction of CrystalsAndSyntomicWindowsPartIV §3.4 (g) | none |
| §2.2 (e), (g) | constant family, `k = 𝔽_5` and `𝔽_25` | `5 · 4 · (−3/5) = −12`; `#E(𝔽_25) = 27`, `α² + ᾱ² = −1`, `25 · 24 · (−1/25) = −24`; wrong variants `−12/5`, `−60`; `det O = p^(dg) ∏ e(det P)` | true; the order of the factors and the factor `p^d` agree with OAI26lib lines 40 and 48 | none |

Targets read: every clause of §§0.3, 0.4, 1.1 (a)–(f), 2.2 (a)–(g) and both added units. Checks
tested: 27, none false, vacuous or a restatement.

**Supplier additions.** Both units keep their ids: A6.43 is the last unit of Layer A6 of
AbelianSchemesAndArithmeticModuli on main and R07.1.44 the last of Layer R07.1 of
FiniteFlatGroupsAndIntegralPadicHodgeTheory; neither README mentions A6.44 or R07.1.45, and no other
board package or open pull request adds either id. Each unit is in its supplier's style and
generality, has its needs line, no record line and no gap. §R07.1.45 cites Stix 2012,
Proposition 48, p. 43 and Demazure 1972, Chapter II, §5, the locators the README's References give;
Stix12 lines 2269–2285 state the isomorphism for a finite group of Frobenius height one over a
field, with lifts of a basis of `𝔪/𝔪²`, and line 2219 names Demazure for that section.

**Supplier citations (the roadmaps on main; the family's suppliers where they now stand:
CrystalsAndSyntomicWindowsPartIII and PartIV at the heads of their open pull requests,
CrystalsAndSyntomicWindows, AbelianDualityAndLiftingPartII and NeronModelsAndHeightsPartII in their
packages on the board, AbelianDualityAndLifting in its accepted package). Each cited section was
opened.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6 (§A6.44, added) | the unit of this package | yes | one-sided test over `ℚ_p`; main has only the two-sided §A6.9 |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (b), (e), (f), (g), (h), (i) | yes | yes | clauses present under these letters in the package |
| 1.1 | CrystalsAndSyntomicWindows §3.4, §3.4 (a), §3.4 (b) | yes | yes | fibrewise criterion; kernels of isogenies |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes | yes | `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)` and `Tan(f̃)(i(εv)) = i′(ε·L_f(v))`; good test rings in its Conventions |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes | yes | comparisons with (C1)–(C4), crystal theories as data |
| 1.1 | AbelianDualityAndLifting §§1.1 (g) and 2.3 | yes | yes | tangent modules; the clauses (image), (surjectivity criterion), (dim), (positive degree), (degree of a composite), (rank) are there under these names |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1 (b), 1.2 (c) and 3.5 (e) | yes | yes | reductions; universality; models with `p` a nonzerodivisor of `R` |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | kernel finite locally free, `f` a torsor under it, rank of `f` the rank of the kernel |
| 1.1 | SchemeAndStackFoundations §§3.8 and 4.1 | yes | yes | `Ω¹_(G/S) ≅ f^* e^* Ω¹_(G/S)`; formally étale morphisms |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 (§R07.1.45, added) | the unit of this package | yes | order `p^(dim Lie N)` |
| 1.1 (Example) | AbelianDualityAndLifting §3.5 (c); CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes | yes | degree of Verschiebung; `V = P·E`, (L3) `P` invertible, naturality of `P` |
| 2.2 | CrystalsAndSyntomicWindows §§1.1 (c), 1.1 (e), 1.1 (f) and 2.3 (b) | yes | yes | `GW`; Teichmüller evaluation; Witt vectors of `k`; `Ver ∘ Fr = p` |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4 (e) and 3.4 (g) | yes | yes | as above |
| 2.2 | AbelianDualityAndLifting §2.3 | yes | yes | (Isog); six clauses proved there, the others cited |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e) and 3.5 (e) | yes | yes | dagger-finiteness of a weakly complete ring mapping onto a finite ring with kernel `pT`; (UV) for a principal ideal domain; (Mod), clause (field) |
| 2.2 | NeronModelsAndHeightsPartII §§1.1 (a), 1.1 (b) and 1.1 (c) | yes | yes | fitted polynomials and `P_G`; the theorem for `G` with `σ(x)^q = x`, `σ ∘ i = i`; (FP) |
| 2.2 | NeronModelsAndHeightsPartII §1.6 | yes | yes | the theorem for every good commutative group over every finite field, status T1 there |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.9, A6.10 and A6.11 | yes | yes | `V_ℓ = T_ℓ ⊗ ℚ_ℓ` of rank `2g`; `deg`, `0` off isogenies; second lemma; constant coefficient `deg α`; `P_α = det(X − V_ℓ α)` |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes | yes | Frobenius-fixed Witt vectors, any field of characteristic `p` |
| A6.44 (added) | AbelianSchemesAndArithmeticModuli A6.9 | yes | yes | first lemma, two-sided |
| R07.1.45 (added) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; SchemeAndStackFoundations §0.29 | yes | yes | `F_G`; scheme Frobenius |

Sections cited for comparison only were found under their ids on main:
AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3; AbelianVarietiesOverFiniteFields §§1.2,
6.2; PadicDifferentialEquationsAndRigidCohomology §§RD.6.23, RD.7.7;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19; KloostermanSheavesAndBesselIsocrystals §4.4.
Sibling citations checked: 43 clauses in 12 roadmaps.

**Pinned declarations opened this round (18).** `Matrix.pow_finrank_residueKer_dvd_det`,
`Matrix.det_mem_prod_col_ideals`, `Matrix.det_aeval_eq_resultant` (Tau Ceti);
`Matrix.exists_rank_normal_form`, `Matrix.charpoly_mul_comm'`, `Matrix.charpoly_mul_comm` (Mathlib);
`Polynomial.Monic.eq_of_forall_valuation_resultant_eq`; `TauCeti.derivationLinearEquivTangentKer`;
`AlgebraicGeometry.Scheme.frobenius` (hypothesis `(p : Γ(X, ⊤)) = 0`);
`TauCeti.AlgebraicGeometry.AbelianVariety` (`toOver`, `grpObj`), `zeroPoint`, `tangentSpaceMap`,
`End` with `instRing` and `toHom_mul` (`toHom (x * y) = toHom y ≫ toHom x`, so multiplication is
composition), `mulBy` (on `ℤ`), `IsIsogeny`, `Hom.toOverHom`, `Hom.toSchemeHom`, `dim`.

**Ownership.** No roadmap on main and no open head states the theorems of §§0.3, 0.4, 1.1 or 2.2;
FunctionFieldLeadingTermsPartIV cites §2.2 (e) and does not restate it; TransferToTheTorus is still
a filed target without a design. The closest open roadmaps (Parts III and IV of the family) are
suppliers and own what is cited from them.

**Policy.** The pull request changes only this package's folder (README, `Suggested.lean`, the two
additions, `additions.json`, `metadata.toml`, `sources.toml`, reports). No pull-request number, no
process narrative, no machine path, no gap wording in the README, the Lean file or the additions.

**Dependency check.**

```
depcheck: 157 roadmaps, 1032 edges, 0 problem(s)
```

**Section check.**

```
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 19 sections compared (scope and statuses; owned elsewhere; notation and the crystal; §1 (a)–(e); additions (1) and (2); §2 (a), (b) with "what tr is", the recovery lemma, the class arguments, (c), (d), (e), the comparison; the Needs and Source lines; why it matters); departures: none. The statuses of §2 (b), (c) and (e) of board issue 45405 are carried as filed (given the named inputs); the form of §2.2 (f) without the inputs is an addition beside them. The filed citation of TransferToTheTorus §1(c) is carried as the sum written out, as the earlier reports record: that roadmap is still a filed target outside the merge order.

## Not verifiable

- Demazure 1972, Chapter II, §5: paywalled, recorded as uncertified; cited beside Stix 2012,
  Proposition 48, which was read.
- That `Suggested.lean` elaborates: no Lean was run in this pass. The elaborated types of the seven
  declarations at this head were compared with the README.
- "Proved in the collection's Lean development" for §2.2 (e): the class `CrystalTrace` (OAI26lib
  lines 42–50) and the closed term were read as text; nothing was built.

## Source issues

- none

Source independence: 8 passages compared with 3 sources (Stix12 Proposition 48 and its proof against §R07.1.45, a different argument: invariant derivations where the source uses the freeness of differentials; OAI26TCD §1.2, Definitions 13.5 and 13.10, (13.2), Lemma 13.12 against the last paragraph of §2.2; OAI26lib `orbitProd`, `CrystalTrace` and the statement `criterion` against §2.2 (b), (d), (e)), none shared beyond formulas, standard names and one clause of 12 words on point counts at good reduction (OAI26TCD line 61); largest share OAI26lib, 40 of 46 locators, unchanged by the repair; contents compared with OAI26lib's folder FrobeniusPolynomials (a file list, not a table of contents): Layer 0 gathers two lemmas the library keeps apart, §2.2 (f), (g) and §1.1 (f) have no file, and the order of Layers 1 and 2 is forced by §2.2 (c) needing §1.1 (e): independent. Demazure 1972 was not read.

Research link: §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input of its proof of the Birch–Swinnerton-Dyer formula over function fields; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and on OAI26lib and Stix as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §§1.1 (c)–(e) and 2.2, carried by github.com/openai/math (not refereed). Field: arithmetic geometry. Height one: Demazure, Springer LNM 302 (1972), text not opened. No cited author is the pull request's author. Layer 0 is stated at the pins.

## For the human reviewers

- Licence: `charpoly_eq_scaleRoots_of_degree_dvd_det` states more than `criterion` of github.com/openai/math
  (lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusPolynomials/Criterion.lean, Apache-2.0); it
  shares the binder names `ρ`, `v`, `s`, `hs`, `hv`; carriers, hypotheses and conclusion differ.
- Licence: `eq_map_of_resultant_tests_of_fixed` generalises `frobenius_recovery` of the same repository
  (FrobeniusPolynomials/Recover.lean); hypotheses, binder names and conclusion differ.
- Not tested: Demazure 1972 (LNM 302), cited for §R07.1.45 and §1.1 (b), is paywalled and was not read;
  the statement was checked against Stix 2012, Proposition 48 (author's page) and the addition's own proof.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d7c8dcc1a3c12c823892009b5b0ee0acc60d9a9", "job": "RT-CrystalsAndSyntomicWindowsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
