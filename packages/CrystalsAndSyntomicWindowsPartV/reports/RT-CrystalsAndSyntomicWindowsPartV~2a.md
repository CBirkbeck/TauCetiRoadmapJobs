<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48393#issuecomment-8150623882 -->
Red team round 2 pass a (claude) of 5d7c8dc

Verdict: accepted

**Source independence:** 7 passages compared with 3 sources (Stix12, Proposition 48 and its proof, against the unit §R07.1.45 and §1.1 (b); OAI26lib, `orbitProd` and `CrystalTrace`, against §2.2 (d), (e) and the module docstring; OAI26TCD, Definition 13.5, (13.2) and Lemma 13.12, against the last paragraph of §2.2), none shared beyond formulas and standard names; five further passages (the paragraph "Without the inputs", the docstring of the new theorem, the comparison sentence of §0.4, the gloss of (Mod), the unit §A6.44) have no prose source; largest share OAI26lib, about 40 of 46 locators; contents compared with OAI26lib by the file names of the Provenance, one file of it being in the cache: Layer 0 gathers two lemmas of separate files, the order §1.1 → §2.2 (c) → (e) is forced by the needs of §2.2 on §0.4 and §1.1, and §§1.1 (f), 2.2 (f), (g) are the roadmap's own: independent. Demazure 1972 was not read (uncertified).

**Research link:** §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input at the characteristic of its proof that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the trace identity, the degree bound and the trace criterion, carried by OAI26lib (github.com/openai/math, not refereed); height one is Demazure, Lecture Notes in Mathematics 302, Springer 1972 (not opened) and Stix's 2012 notes; field arithmetic geometry; no cited author matches the pull request's author; Layer 0 is statable at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second pass. Both findings of the first round are repaired at this head, and so are the
small corrections and the format note that were applied; the one note that was disputed was an offer,
and its answer holds. The repairs introduced no error that I could find: the new Lean statement of
§2.2 (f), its three restated definitions, the paragraph "Without the inputs", the new gloss of (Mod)
and the comparison sentence of §0.4 were each recomputed on instances (tables below). The full pass,
run again on every section, both added units and all seven declarations, gives no finding; one small
correction and one format note, neither blocking.

## C01 — The last sentence of Scope and ownership says the roadmap "does not treat the instance routes of (FP) and (Det)", while §2.2 (f) now derives both from named sections

A reader who meets that sentence (Scope and ownership, last paragraph, line 813) after the paragraph
"Without the inputs" of §2.2 (f) cannot tell which is meant: the paragraph says that (FP) is
NeronModelsAndHeightsPartII §1.6 and that (Det) follows from AbelianSchemesAndArithmeticModuli §§A4.1,
A6.1, A6.10 and A6.11, and lists these in the Needs line and the Dependencies of Layer 2. The sentence
was written before that paragraph existed and means the formal library's own closed terms for the two
classes (those the Provenance describes as taking the Weil statements, the Gysin sequence and the
resolution statement). Nothing false is asserted. Say "It does not treat the formal library's instance
routes of (FP) and (Det); the form of §2.2 (f) without the inputs takes both from the sections named
there."

## N01 — "by its filed target" and "whose filed target applies" (Summary, line 8; Downstream consumers, line 715; Scope and ownership, line 772) are words of the board that a reader of the roadmap repository does not have; "a planned roadmap" alone says what the reader needs.

## Verified sound

### The findings of the first round, at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the gloss of (Mod) drops "`p` a non-zero-divisor" | repaired | Conventions, Inputs: "(Mod), for every ring `R` weakly complete and dagger-finite at `p` on which `p` is a non-zero-divisor and every reduction `π : R → k` at `p` onto a field, every group over `k` with a universal vector extension has a model over `π`". On the refuting instance `R = k = 𝔽_p`, `π = id`: `p = 0` is a zero divisor, the hypothesis fails, nothing is claimed. The supplier's clause (AbelianDualityAndLiftingPartII §3.5 (e), "(Mod) … `R` weakly complete at `p` with `p` a nonzerodivisor … (field)") agrees. The module docstring's first "Not statable" bullet carries the same hypothesis. |
| pass b, F01 (P2): §2.2 (f) is statable and absent | repaired | `charpoly_eq_scaleRoots_of_degree_dvd_det` in `Suggested.lean`, with `IsFittedToCounts`, `pointOver`, `transportHom`; the docstring's bullet "Traces from matrix realisations" is now under "Stated below"; README §2.2 (f), paragraph "Without the inputs". Checked as a new statement below. |
| pass a, C01: consumers in the present tense | repaired | Summary: "through the planned roadmaps FunctionFieldLeadingTermsPartIII, whose filed target applies …"; Downstream consumers: both "a planned roadmap". FunctionFieldLeadingTermsPartIV has an accepted design on the board that lists "CrystalTrace (CrystalsAndSyntomicWindowsPartV §2.2 (e))" among its assembly's inputs, so the sentence on it is true. |
| pass a, C02: "commutative bialgebra" | repaired | "for a commutative Hopf algebra" in the Tau Ceti contract entry and in step (iii) of the unit §R07.1.45 |
| pass a, C03: the Example of Layer 0 | repaired | "the invariance that the proof of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19 derives from its conjugation hypothesis" |
| pass a, C04 and pass b, C03: the second Example of Layer 1 | repaired | "`det(P · E) = det P · p^(dim A)` with `P` invertible, in agreement with the divisibility of (e)" |
| pass a, N01: the Summary on §0.4 | repaired | "… and `Q` a monic rational polynomial of the same degree such that …; then `Q` has `p`-integral coefficients and `P` is its image" |
| pass a, N02: an offer to state the general form of §1.1 (b) | not taken, with a reason that holds | the docstring's third "Not statable" bullet stays true of the pins; a `k`-module structure on dual-number points of a group object carries proofs, which the file may not leave as `sorry` in a definition |
| pass b, C01: the pointer to a comparison with §F2.3 | repaired | §0.4: "The two-sided integer-test form, for monic polynomials over `ℤ_p` with equal valuations of both resultants at every monic test in `ℤ[X]` at which both are nonzero, is AbelianSchemesAndArithmeticModuliPartII §F2.3 (Tau Ceti's `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`)"; Scope: "compared in §0.4 and at the end of §2.2" |
| pass b, C02: §0.3 is used by no section | repaired | §0.3: "§0.3 is the general form of the bound and stands on its own: the sections below use only its local case, through Tau Ceti's `Matrix.pow_finrank_residueKer_dvd_det` in §1.1 (a)" |

### Declarations of `Suggested.lean` (7 read, every line of the file read)

The file has no `variable` or `include` block, so every hypothesis is a binder of its own declaration;
the elaborated types agree with the source binder for binder.

| declaration | section | context | README side | Lean side | result |
|---|---|---|---|---|---|
| `det_mem_maximalIdeal_pow_of_rank` | §0.3 | `[CommRing R] [Fintype n] [DecidableEq n] (𝔪) [𝔪.IsMaximal] (M)` | `det M ∈ 𝔪^(N − r)` | `M.det ∈ 𝔪 ^ (card n − rank (M.map (Quotient.mk 𝔪)))`; `rank ≤ card n`, so the subtraction has no junk value | agree |
| `eq_map_of_resultant_tests_of_fixed` | §0.4 | `[Fact p.Prime] [CommRing R] [Nontrivial R]`, `hR`, `ι`, `s`, `hs`, `hP`, `hsP`, `hQ`, `hdeg`, `htest` | `Q₀ ∈ ℤ_p[X]` over `Q` and over `P`; `j(P) = Q` for every `j` | the same conjunction, resultants at natural degrees | agree |
| `isogeny_degree_eq_pow_of_frobenius_kills_kernel` | §1.1 (b), abelian varieties | `[Field K] [Fact p.Prime] [CharP K p]`, `hf`, `hker` over `T : Scheme.{u}` | `deg f = p^(dim ker Tan f)` | rank of `f` at `B.zeroPoint` equals `p ^ finrank K (ker (tangentSpaceMap f))`; `hker` at `T = ker f` gives `a^p = ι(a)^p`; for the relative Frobenius the hypothesis holds by naturality of the absolute Frobenius | agree |
| `pointOver` | §2.2 (f) | `{k R : Type u} [Field k] [CommRing R] (i)` | points over `i` | `Over.mk (Spec.map i)`; body identical to the one of NeronModelsAndHeightsPartII's file | agree |
| `transportHom` | §2.2 (f) | `(σ) (hσ : σ.comp i = i) (G) [GrpObj G]` | `σ_* : a ↦ a ∘ Spec σ` | body identical to that roadmap's; for `σ` the inverse of the `q`-power map it sends a point to the point with `q`-th roots of its coordinates | agree |
| `IsFittedToCounts` | §2.2 (f), Conventions | `(k) [Field k] (G) (d) (P)` | monic, `P(0) ≠ 0`, roots of square norm `≤ 1/q`, `∏(1 − αⁿ) = #G(k′)/#k′^d` | the same four clauses, body identical to that roadmap's | agree |
| `charpoly_eq_scaleRoots_of_degree_dvd_det` | §2.2 (f), form without the inputs | `[Fact p.Prime] (k) [Field k] [Finite k] (G) (g) (hg) (P) (hP)`, `[CommRing R] [Nontrivial R] (hR) (ι) (s) (hs)`, `[Fintype I] [DecidableEq I] (hI) (ρ) (hρ) (v) (hv) (hsv)` | `χ(ρ(v)) = ι(b_G)`, `j(χ) = b_G`, `j(trace) = q · tr G` | `∃ Q₀`, `Q₀ ↦ scaleRoots P q` in `ℚ_p[X]` and `Q₀.map ι = charpoly`; for every `S`, `j`: `charpoly.map j = (scaleRoots P q).map`, `j trace = −(q · nextCoeff P)` | agree; the determinant clause of the README is not in the Lean, and the README says which clauses are |

Headlines: degree against determinant (not statable; named in the docstring with the carriers it
lacks), traces from matrix realisations (stated), the trace identity (not statable; named), height one
(stated for abelian varieties, the general form named). No `set_option`, no `lemma`, no sorry'd data
(the three definitions have real bodies), no `True` placeholder, 230 lines, none over 100 columns.
Padding probe: none of the four theorems follows from one tactic or one library lemma (the nearest
pinned statements are the local principal case of §0.3, the two-sided monic-test recognition, and
nothing for the other two); the three definitions are there only to state the trace headline.

### Adversarial pass (values computed)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Lean §2.2 (f): is the fitted `P` unique | two multisets `A`, `B` of roots, all of modulus `< 1`, with `∏_A(1 − αⁿ) = ∏_B(1 − βⁿ)` for all `n ≥ 1` | logarithms: `Σ_m (p_(nm)(A) − p_(nm)(B))/m = 0` for all `n`; Möbius inversion gives equal power sums, so `A = B` | `P` is determined, so quantifying over a fitted `P` is quantifying over `P_G` | none |
| Lean §2.2 (f), `g = 0` | `G = Spec k`, `I = ∅`, `P = 1` | counts `1 = ` empty product; `charpoly = 1 = scaleRoots 1 q`; `trace = 0 = −q · nextCoeff 1 = 0` | true | none |
| Lean §2.2 (f), elliptic curve | `E : y² = x³ + x + 1` over `𝔽_5`, `v = π̂_E` | `#E(𝔽_5) = 2 + 0 + 2 + 2 + 2 + 1 = 9`; `P = X² + (3/5)X + 1/5`, `P(1) = 9/5`; `scaleRoots P 5 = X² + 3X + 5`; `−(5 · 3/5) = −3 = trace` | true; without the factor `q` the trace clause would read `−3/5` | none |
| Lean §2.2 (f), the condition `hv` | `v = π_E`, `v = π̂_E`; is `hv` ever vacuous | `π̂(x) = π̂(π(τ_* x)) = [5](τ_* x)`; `π(x) = φ_* x ≠ [5](τ_* x)`; an algebraic closure of `k` lies in `Type u` and its inverse Frobenius is a `τ`, so `hv` is never vacuous, and it pins `v` on a dense set of points | true, not vacuous | none |
| Lean §2.2 (f), `p ≠ char k` | `p = 2`, `k = 𝔽_5`, `R = ℤ_2`, `s = id`, `ρ` on `T_2` | divisibility holds with equality; `χ = X² + 3X + 5 ∈ ℤ_2[X]` | true | none |
| Lean §2.2 (f), the test `F = 0` and constants | `F = 0`, `g > 0`; `F = c ≠ 0` | `Res(b_G, 0) = 0^(2g) = 0`, excluded; `Res(b_G, c) = c^(2g) = deg [c]` | consistent with §0.4 and §2.2 (a) | none |
| "Without the inputs": (Det) from the supplier | `f` finite flat of constant rank `N`; `f` not an isogeny | `N ≥ 1` (the identity lies over itself), so `f` is surjective, an isogeny, `det V_ℓ(f) = deg f = N`; off isogenies both are `0` | (Det) follows from AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10, A6.11 as the paragraph says | none |
| (Mod), new gloss | `R = k = 𝔽_p`; `R = W(𝔽_q)` | hypothesis fails; `W(𝔽_q)` is a domain of characteristic `0`, weakly complete, dagger-finite | true | none |
| §0.3 | `N = 0`; `[1]` over `ℤ`, `𝔪 = 2ℤ`; `[[2,1],[2,3]]`; `diag(1,…,1,p)`, `diag(p,p)` | `1 ∈ 𝔪⁰`; `1 ∈ ℤ`; reduction `[[0,1],[0,1]]`, rank `1`, `det = 4 ∈ 2ℤ`; `p ∈ 𝔪 ∖ 𝔪²`, `p² ∈ 𝔪²` | true; `det Z` is a unit of the local ring `R/𝔪^(N−r)` | none |
| §0.4 | degree `0` with `F = 0`; `P = X − 1`, `Q = X`, `F = X + p`; `Q = X − 1/p`, `F = X`; `R = W(κ)²` | `Res(1, 0) = 0⁰ = 1`; `p ∤ 1 + p`; `1/p ∉ ℤ`; fixed points `(x, x)` with `F(x) = x` | true; `ι` injective because `p^k ≠ 0` in `R` | none |
| §0.4, the new comparison sentence | `P = X + p`, `Q = X`, `ψ = X + p²` | two-sided: `v_p(p² − p) = 1 ≠ 2`; one-sided: `p⁻¹ > p⁻²` | both forms exclude `P ≠ Q`; the route has only a divisibility, so it needs the one-sided form | none |
| unit §A6.44 | degree `0`; `P = X + p`, `Q = X`; `P = X`, `Q = X − 1` (also `p = 2`); `Q = X²`, `P = X(X − p^100)`, `F = X + p^N` | empty products; `p⁻¹ > p⁻²`; `1 > p⁻¹`; `|p^N (p^100 + p^N)| = p^(−100−N) > p^(−2N)` for `N > 100`, so the hypothesis fails for a double root as well | true; the cancellation step is restored to all `F` by the tests `F + p^N` before the induction | none |
| unit §R07.1.45 | `α_p`, `μ_p`, the trivial group, the unitriangular Frobenius kernel, the kernel of the `p²`-power map of `𝔾_a` | `r = 1`, order `p`; `u = X − 1`, `u^p = 0`; `r = 0`; `r = 3`, order `p³`, `Δ(z)` not symmetric; `dim Lie = 1`, order `p²`, `X^p ≠ 0` | true; `D(ab) = aD(b) + bD(a)` from `(id ⊗ ι)Δ = id`, `ι ∘ D_i = d_i` | none |
| §1.1 (a) | `3 ∣ 4` in `ℤ_(2)` and in `ℤ`; `8 ∣ 4` | unit; `3 ∤ 4`; `8 ∤ 4` | true with locality | none |
| §1.1 (b) | `id`; `Fr` of `E`; `[p]`, `E` ordinary and supersingular; characteristic `0` | `1 = p⁰`; `p = p¹`; `p² ≠ p`, hypothesis fails (`e^p = e ≠ 0`; `u^p ≠ 0` in `k[u]/(u^(p²))`); hypothesis vacuous and `deg [2] = 4` | true | none |
| §1.1 (c) | `[p]`, `[p²]` on ordinary `E` over `𝔽̄_p` | `p ≤ p¹`; `p² > p¹`, hypothesis fails | true; steps (2)–(5) recomputed (`Φ(z) = z` on the basis gives `σ(c_z) = c_z`) | none |
| §1.1 (d) | `[p]` and `Ver` on ordinary `E/𝔽_p` | `q = Fr`, `r = Ver`, `deg q = p`; `q = Ver`, `p` points, `r` an isomorphism | true | none |
| §1.1 (e), (f) | `[n]`; `dim A = 0`; `p ∤ deg f` | `det(n·1) = n^(2g) = deg [n]`; empty determinant `1`; unit | true; `dim ker Tan f = dim coker Tan f ≤ dim coker Θ = dim ker Θ` | none |
| Conventions, Frobenius polynomials | `E` above over `𝔽_5`, `𝔽_25` | `a = −3`, `b_E = X² + 3X + 5`; `a_2 = 9 − 10 = −1`, `#E(𝔽_25) = 27`, trace `−1/25` | true | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X − 1` | `1 = i·(−i)`; `det [[−1,−1],[1,−1]] = 2 = (i − 1)(−i − 1)` | no sign, `χ` first | none |
| §2.2 (c) | `v = π̂_E`, `π_E`; sizes | `π̂π = 5`; `π² = −3π − 5 ≠ 5`; `B : J × I`, `D : I × J`, `X^(#I)χ(BD) = X^(#J)χ(DB)` | true; (C2) gives `BD = c(x,x)(v)`, `DB = ρ_n(a⁻¹va)` | none |
| §2.2 (d) | `V = [[1,T],[T²,0]]` at `x, y, z`; twisted conjugation; (C4) | traces `1 + xy² + yz² + x²z` and `1 + zy² + yx² + z²x`, difference `(y − x)(z − x)(z − y)`; telescopes to `e_a(U)·O·e_(a^(p^d))(U)⁻¹`; (C4) with `x = t_a`, `y = t_(a^p)` gives `c(t_(a^p), t_a)(Ver) = e_a(V_m)` | true | none |
| §2.2 (e), (g) | constant family `E × 𝔾`, `d = 1, 2` | `5·4·(−3/5) = −12 = 4·(−3)`; `25·24·(−1/25) = −24`; wrong variants `−12/5`, `−60`; `det O = p^(dg)·∏ e(det P)` | true; factor order and `p^d` as in the formal library's `orbitProd` and `CrystalTrace` (OAI26lib lines 37–50) | none |

Counts: 7 declarations read; 4 README sections (17 lettered targets), the Conventions and 2 added units
read in full; 32 Checks and Examples recomputed, none false or vacuous; 9 source locators verified;
37 sibling citations checked (27 rows of the table below and 10 comparison ids); 28 pinned declarations located and read at the pins in this pass.

### Pinned declarations opened in this pass

Tau Ceti: `AbelianVariety.dim` (the topological Krull dimension), `AbelianVariety.zeroPoint`,
`zeroSection`, `AbelianVariety.End` with `instRing` (`toHom (x * y) = toHom y ≫ toHom x`, so the product
is composition, as the contract says), `AbelianVariety.mulBy` (the image of `n : ℤ` in `End`),
`Hom.toOverHom`, `IsIsogeny`, `tangentSpaceMap`, `Scheme.frobenius` (with `hX : (p : Γ(X, ⊤)) = 0`),
`Matrix.pow_finrank_residueKer_dvd_det`, `Matrix.rank_map`, `Matrix.det_aeval_eq_resultant`
(`(aeval A f).det = A.charpoly.resultant f (card ι) m` for `f.natDegree ≤ m`),
`TauCeti.GroupScheme.finrank_hom_hom_left`, `formallyEtale_iff_bijective_mapBaseChange`,
`padicConstants_injective`, `frobenius_eq_self_iff`, `exists_padic_charpoly`,
`TauCeti.Dagger.weakCompletion`, `TauCeti.DeltaRing.IsFrobeniusLift`. Mathlib:
`Matrix.exists_rank_normal_form` (the reindexing `e` is an equivalence with `Fin r ⊕ Fin (N − r)`),
`Matrix.charpoly_mul_comm'`, `Matrix.charpoly_map`, `Matrix.trace_eq_neg_charpoly_coeff`
(`[Nonempty n]`), `Polynomial.scaleRoots`, `Polynomial.nextCoeff`, `Polynomial.resultant_map_map`,
`Polynomial.resultant_mul_left`, `Polynomial.resultant_eq_prod_eval`. No pinned declaration proves any
of the four theorems of the file.

### Supplier citations

The six roadmaps of the family were read as they stand on the board: packages for
AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV and
NeronModelsAndHeightsPartII (the last at its package head), accepted designs for
CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII. All are earlier in the merge order. The
others are on main of the roadmap repository.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6 (§A6.44, added) | the added unit; A6.43 is the last unit of Layer A6 on main, A6.44 is free and is mentioned nowhere on main | yes | one-sided test over `ℚ_p` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 (b), (e), (f), (g), (h), (i) | yes | yes | unchanged since the first round |
| 1.1 | CrystalsAndSyntomicWindows §3.4, §3.4 (a), §3.4 (b) | yes | yes | (b): "Kernels of isogenies", for groups over a field |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes, package | yes | "Tangent maps of lifts"; good test rings in its Conventions, with the definition the README quotes |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes, package | yes | (C1)–(C4); (C4) in the direction the README has |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (e) | yes, package | yes | packages, (L3) `P` invertible; Example only |
| 1.1 | AbelianDualityAndLifting §§1.1 (g), 2.3 | yes, package | yes | the six clauses of (Isog) under those names |
| 1.1 | AbelianDualityAndLifting §3.5 (c) | yes, package | yes | degree of Verschiebung; Example only |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1 (b), 1.2 (c), 3.5 (e) | yes | yes | (Mod) with `p` a nonzerodivisor and its (field) clause |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, main | yes | kernel finite locally free of rank the rank of `f`; torsor under the kernel |
| 1.1 | SchemeAndStackFoundations §§3.8 and 4.1 | yes, main | yes | unchanged |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 (§R07.1.45, added) | the added unit; R07.1.44 is the last unit of Layer R07.1 on main, R07.1.45 is free | yes | order `p^(dim Lie N)` |
| 2.2 | CrystalsAndSyntomicWindows §§1.1 (c), (e), (f), 2.3 (b) | yes | yes | (e) for a perfect ring and a unit |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4 (e), (g) | yes, package | yes | naturality of `P`; crystal theories |
| 2.2 | AbelianDualityAndLifting §2.3 | yes, package | yes | (surjectivity criterion), (rank) |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e), 3.5 (e) | yes | yes | (UV) "for `R` a principal ideal domain and `A` an abelian scheme" |
| 2.2 | NeronModelsAndHeightsPartII §§1.1 (a), (b), (c) | yes, package | yes | fitted polynomial, trace `0` in degree `0`, clauses (i)–(vi), the hypothesis |
| 2.2 | NeronModelsAndHeightsPartII §1.6 | yes, package | yes | "for every finite field `k` and every good commutative group `G` over `k`, the theorem of §1.1 (b) holds"; an abelian variety is good |
| 2.2 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, main | yes | `T_ℓ` free of rank `2g`, `V_ℓ = T_ℓ ⊗ ℚ_ℓ`, on `A(K^sep)` |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.1 | yes, main | yes | the rank at the zero point for an isogeny, `0` otherwise |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | second lemma |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.10 | yes, main | yes | constant coefficient of `P_α` is `deg α` |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.11 | yes, main | yes | "`Tr α` and `deg α` are the trace and determinant of `α` on `V_ℓ A`", `ℓ` different from the characteristic |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, main | yes | unchanged |
| A6.44 (added) | AbelianSchemesAndArithmeticModuli A6.9 | yes, main | yes | the two-sided first lemma |
| R07.1.45 (added) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | yes, main | yes | `F_G = F_{G/Spec k}` |
| R07.1.45 (added) | SchemeAndStackFoundations §0.29 | yes, main | yes | absolute and relative scheme Frobenius, "no group, field … or finiteness assumption"; Layer R07.1's Dependencies already list §0.29 |

Comparison-only citations found under the cited ids: AbelianSchemesAndArithmeticModuliPartII §§F1.1,
F1.3, F2.3; AbelianVarietiesOverFiniteFields §§1.2, 6.2; PadicDifferentialEquationsAndRigidCohomology
§§RD.6.23, RD.7.7; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19;
KloostermanSheavesAndBesselIsocrystals §4.4 (headings re-read on main in this pass);
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (its package on the board).

### The two additions

Each is one unit in the form of its layer's last unit (a `###` heading with the next free id, its
needs written as the layer writes them), at the supplier's generality (any prime and any monic pair
over `ℚ_p`; any field of characteristic `p`, the group not necessarily commutative), with no record
line and no gap. §A6.44 has no source line and its statement is derived in its own text. §R07.1.45
cites Stix 2012, Proposition 48, p. 43 and Demazure 1972, Chapter II, §5, both locators of this
README's References; its route (derivations `D_i`) is not the source's (differentials), and Stix's
proposition is stated for a finite flat group over a field with no commutativity assumed, so "not
necessarily commutative" does not go beyond it. Neither id is added by another open pull request or
board package.

### Mechanical checks

Dependency check: `depcheck: 157 roadmaps, 1032 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The Needs lines of §§1.1 and 2.2 still name the family's roadmaps and leave the ids to the
Dependencies paragraphs; an earlier repair settled that with a reason (the section check cannot
resolve roadmaps that are not yet in the roadmap repository), which still holds for
CrystalsAndSyntomicWindows, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
NeronModelsAndHeightsPartII, and I do not raise it. Every listed citation in the Needs lines and the
Dependencies paragraphs carries its roadmap's full name and a section sign. No pull-request number,
machine path, `gap:` token, "must provide", `lemma` or `set_option` in the README, the Lean file, the
two units or the manifest. The pull request changes only the package folder.

### Ownership

Searched by object on main and in the board's packages: the height-one structure theorem, the
one-sided resultant recognition, the determinant bound over a maximal ideal and the ordered products at
Teichmüller lifts have no other owner. `IsFittedToCounts`, `pointOver` and `transportHom` are owned by
NeronModelsAndHeightsPartII §1.1; they are restated under this roadmap's namespace with identical
bodies (compared line by line), and the README says so, so no fully qualified name is shared. No open
pull request changes this roadmap, drops an id it cites or adds either of its two new ids; the 159 open
heads were not searched file by file for these objects.

### Filed text

Filed text: 19 sections compared (scope and statuses; owned elsewhere; notation and the crystal; §1 (a)–(e); additions (1) and (2); §2 (a), (b) with "what tr is", the recovery lemma, the class arguments, (c), (d), (e), the comparison; the Needs and Source lines; why it matters); departures: none

The repairs of the first round touched four filed places (board issue 45405): the gloss of models
"over a weakly complete lift of a field" in "Owned elsewhere", now with the hypothesis "`p` regular in
`R`" that the filed Notation gives; §2 (b), which stays as filed and gains a form without the inputs
beside it; the parenthesis of addition (1) on §F2.3, restored in §0.4; and the consumers of "Why it
matters". None is a departure. Beyond the filed text, all reviewed above: §0.3, §1.1 (f), §2.2 (f) with
its form without the inputs and its Lean statement, §2.2 (g), the twisted conjugation of §2.2 (d), the
comparisons with PadicDifferentialEquationsAndRigidCohomology, Stix 2012 and Demazure 1972.

Source independence: 7 passages compared with 3 sources (Stix12, Proposition 48 and its proof, against the unit §R07.1.45 and §1.1 (b); OAI26lib, `orbitProd` and `CrystalTrace`, against §2.2 (d), (e) and the module docstring; OAI26TCD, Definition 13.5, (13.2) and Lemma 13.12, against the last paragraph of §2.2), none shared beyond formulas and standard names; five further passages (the paragraph "Without the inputs", the docstring of the new theorem, the comparison sentence of §0.4, the gloss of (Mod), the unit §A6.44) have no prose source; largest share OAI26lib, about 40 of 46 locators; contents compared with OAI26lib by the file names of the Provenance, one file of it being in the cache: Layer 0 gathers two lemmas of separate files, the order §1.1 → §2.2 (c) → (e) is forced by the needs of §2.2 on §0.4 and §1.1, and §§1.1 (f), 2.2 (f), (g) are the roadmap's own: independent. Demazure 1972 was not read (uncertified).

Research link: §2.2 (e) is the class `CrystalTrace` of the OpenAI formal library (2026), an input at the characteristic of its proof that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; §1.1 (b) is the structure of group schemes of Frobenius height one (Demazure 1972; Stix 2012). Rests on the README's Summary and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the trace identity, the degree bound and the trace criterion, carried by OAI26lib (github.com/openai/math, not refereed); height one is Demazure, Lecture Notes in Mathematics 302, Springer 1972 (not opened) and Stix's 2012 notes; field arithmetic geometry; no cited author matches the pull request's author; Layer 0 is statable at the pins.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean was run in this pass. The elaborated types of the seven
  declarations were compared with the source and the README, and every carrier of the new theorem was
  opened at the pin.
- The Provenance's statements about files of OAI26lib other than FrobeniusPolynomials/CrystalSpec.lean
  (the hypotheses of `frobenius_recovery`, `degree_height` and `det_matrix`, the closed term
  `CrystalTrace.functionBSD` and its arguments): only that one file is in the cache. They are carried
  from the filed text.
- Demazure 1972, Chapter II, §5: uncertified; I checked only that Stix names it as the reference for
  the section containing Proposition 48 (Stix12 line 2219).
- CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII were read as accepted designs, not
  packages; their clause letters can still move.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib has the largest share of the locators (about 40 of 46); one of its 32 cited
  files is in the cache, so wording and arrangement were compared against that file and the file names.
- **Licence.** OAI26lib and OAI26TCD are Apache-2.0 by the repository's licence file, as the manifest
  records; the Lean statements here are on Mathlib and Tau Ceti carriers and share no declaration name
  with the file read.
- **Licence.** Stix12 is course notes on the author's page, cited for one proposition beside Demazure
  (Springer, 1972).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d7c8dcc1a3c12c823892009b5b0ee0acc60d9a9", "job": "RT-CrystalsAndSyntomicWindowsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
