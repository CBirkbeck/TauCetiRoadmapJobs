<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45711#issuecomment-8078968913 -->
Red team round 1 pass b (claude) of caed0c8

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The headline 1.3(g) and the general form 2.8(e) are in neither development (the README says so; none found in the files read) and in no refereed source: the test of published mathematics fails for these two. Source authors (OpenAI) do not match the repository user.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 3 sources (OAI26TSF, OAI26BSD, OAI26lib docstrings), none shared beyond two-word terms; largest share OAI26lib, 345 of 364 locators; contents compared with OAI26lib's folders (Rectangle/Local, Probe, Dock, Lens, Compass): independent (Local is spread over Layers 1 to 4, Layer 5 joins Lens and Compass, and the order of the sections is forced by their Needs lines).

**Research link:** per the README's Summary and Provenance and the texts read (OAI26TSF §16.3, OAI26lib): the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ, feeding their formal assemblies through Parts V and VI of the family.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.8(e) says that a multiple xt of x lying in (y) has ι_s(x) | ι_s(t)·ι_s(y), which is false; the divisibility that holds, and that the argument needs, is ι_s(y) | ι_s(x)·ι_s(t)

   An implementer following the route of 2.8(e) (the parenthesis that proves (x) ∩ (y) = (xy), README line 359) is given a step that fails and a conclusion, x | t, that would put xt in (x²) and not in (xy). Instance: A = ℤ, s = 1 (so A[1/s] = ℤ, and (1, 2), (1, 3) are bi-regular pairs), x = 2, y = 3, t = 3. Then xt = 6 lies in (y) = (3), but ι_s(x) | ι_s(t)·ι_s(y) reads 2 | 9, false; and x | t reads 2 | 3, false, while (x) ∩ (y) = (6) = (xy) is true. The sentence was obtained from the Known paragraph of the same section (line 361), where the element is a multiple yt of y lying in (x) and the divisibility ι(x) | ι(y)·ι(t) is correct; in (e) the element was renamed and the divisibility was not. The stated result 2.8(e) is unaffected: it is true (see the adversarial pass), and the cokernel of A → A/(x) × A/(y) is A/(x, y) whether or not that map is injective.

   Smallest repair: in the parenthesis, replace "a multiple xt of x lying in (y) has ι_s(x) | ι_s(t)·ι_s(y), so ι_s(x) | ι_s(t) by coprimality and x | t" by "a multiple yt of y lying in (x) has ι_s(x) | ι_s(y)·ι_s(t), so ι_s(x) | ι_s(t) by coprimality and x | t, (x, s^n) being bi-regular". On the instance: yt ∈ (x) with y = 3, x = 2 forces t even, 2 | 3t gives 2 | t, and yt ∈ (6).

**Summary.** Possibly out of scope: the headline 1.3(g) and the general form 2.8(e) are the roadmap's own statements, carried by neither formal development nor a refereed source. One finding (P2): a sentence of the route of 2.8(e) asserts a divisibility that is false as written (the letters of the element are exchanged); the stated result 2.8(e) is true and the repair is one clause. Beyond it: one small correction and one format note, none blocking. Every statement of the 22 sections and the Lean theorem were recomputed on degenerate instances without a further defect; the supplier sections, the 52 pinned library names and 345 locators into the formal library were opened and agree with the text.

## C01 — The Boundaries paragraph says that PressureLawsAndTaggedPacketsPartIV "precedes this one", but the merge order lists it after this roadmap

In "Scope and ownership", Boundaries, first item (README line 875), the sentence "that roadmap precedes this one and cites nothing of it" reads as a statement about the order of the two roadmaps. `merge-order/ORDER.txt` has PressureLawsAndTaggedPacketsPartIII, then RestrictionSpacesOfStationsPartIV, then (two lines later) PressureLawsAndTaggedPacketsPartIV; so the rebates roadmap comes after this one. The second half is right: the README of PressureLawsAndTaggedPacketsPartIV at its open head names no section of this roadmap. Since neither cites the other, the order between them is free; "that roadmap cites nothing of this one, and this one nothing of it" says what is true without an order.

## N01 — Some Needs lines reach a notion only through another section: 2.6(c) states a step of a unit (defined in 1.4) and lists §§1.1, 1.2 and 1.5; 2.7 works in F (1.4) and lists §§1.3 and 1.5. Scheduling is unaffected, 1.5 needing 1.4; listing 1.4 would make the lines complete item by item.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (`### 3.7 Witt prisms`, open head) | yes | base, mesh, Eisenstein, branches (incl. #T/(β(i), U) = q), overlaps with both sums, β(i) prime, eval_i(β(k)) ≠ 0; the product Π_σ β(j, σ) runs over Gal(K/ℚ) = Aut(K/ℚ) with no Galois hypothesis, as 1.3(g) needs |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | "every integer prime to p is a unit of R" is a stated consequence |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | "every x with \|eval_i(x)\| = 1 is invertible modulo β(i)"; PrismAPI with the clause local fractions (a, b ∈ O_K, \|v(a)\| = 1, ax = b) |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (`### 3.8 The prism statement holds`) | yes | status T2 there; the clause used (local fractions) has its route written from its 3.6(c) |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | (Σ_τ c((j,σ),(j,τ)))·μ = p^(−j)·diffLog(K, p); c symmetric, c(i, i) = 0 |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | integers prime to p are units of R |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | colour condition at m = 0 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.12(c′) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (`### 3.6 Places`, clause (a)) | yes | existence of a Frobenius at v for K Galois |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | both colour clauses (the p^m congruence and equality of absolute values) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | lifting condition v(x) ∈ ζ_j(R); β(i) \| t iff eval_i(t) = 0 |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |

The Conventions of PressureLawsAndTaggedPacketsPartIII (Frobenius at v, Frob_v, diffLog, Gal(K/ℚ) as the automorphism group) exist as cited. The non-supplier mentions were opened too: GroebnerEliminationAndBezout §6.4 (main), LocalFieldsRamification contract *Different and discriminant* (Completed), ActivationOfProjectedProductsPartIV §4.16, PressureLawsAndTaggedPacketsPartV §3.7, PrismaticCohomologyPartIII §7.12: all exist under those ids.

## Suggested.lean: declarations

| declaration | context | README | compared | result |
| --- | --- | --- | --- | --- |
| `IsBiregularPair` (def, real body) | `{A : Type*} [CommRing A] (x y : A)`, no section variables | 1.2 | x, y ∈ nonZeroDivisors and ∀ z, x ∣ y·z → x ∣ z; (2, t) in ℤ[t]: true; (2, 2) in ℤ: 2 ∣ 2·1, 2 ∤ 1, false | agrees |
| `canonicalLattice` (def, real body) | `{A} [CommRing A] (s x : A) : Submodule A (Localization.Away s)` | 2.8(e) | range of A ⊔ span{ι x} restricted to A = ι(A) + ι(x)·A[1/s]; s = 1: all of A; x = 1: all of A[1/s] | agrees |
| `relIndex_canonicalLattice_mul` (theorem, sorry) | `{A} [CommRing A] {s x y : A}`, hypotheses bi-regular (s, x), (s, y), `IsCoprime` of the images | 2.8(e), Summary | A = ℤ[t], s = t, x = 2, y = 2 + t: both sides 2. s = 1, coprime x, y: 1 = #A/(1). Zero ring (s = 0): 1 = 1. A = ℤ, s = 1, x = y = 2 (not coprime): 1 ≠ 2, excluded by the hypothesis. Infinite case: both 0 | true as typed, at the README's generality |

The elaborated types supplied with the brief were compared with the README statements; no binder is lost (the file has no `variable`). No `set_option`, no sorry'd data, `theorem` only, imports by module. The three headlines that need a prism are named in the module docstring with the carrier they lack. Nothing is padding: the one theorem is not a one-lemma consequence of the pinned libraries (no declaration about `Localization.Away` lattices or their relative index exists in the pinned Tau Ceti; `Ideal.natCard_quotient_span_singleton_mul` and `Submodule.shortExact_quotientInfSupShortComplex` are its inputs, not the statement).

Proof of the Lean statement, checked: with I(z) = ι(z)·A[1/s], bi-regularity of (s, x) gives (x, s^n) bi-regular, so ι(A) ∩ I(x) = ι(xA) and lat(x)/I(x) ≅ A/(x); coprimality gives I(x) ∩ I(y) = I(xy) and A[1/s]/I(xy) ≅ A[1/s]/I(x) × A[1/s]/I(y); so (lat(x) ∩ lat(y))/I(xy) ≅ A/(x) × A/(y), lat(xy)/I(xy) is the image of A, and the cokernel of A → A/(x) × A/(y) is A/(x, y).

## Adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 0.23 Check ℚ(i), p = 5 | (i, i)·(i, −i); (1/2, 1/2)·((1,1) − (−1,1)) | (−1, 1); (1, 0) | a tensor lift, as stated |
| 0.23 Check ℚ(i), p = 2 | g(i) − g(−i) for g ∈ O[x] | Σ c_n(i^n − (−i)^n) ∈ 2·O; (1, 0) has difference 1 ∉ 2·O | not a tensor lift, as stated |
| 0.23 universal orders | row (1, −2, 1), k = (2, 1, 0); S = ℤ/27, ξ = 4 | entry (ξ − 1)² = 9; I³ = 0 | exponent 2, not 3 |
| 0.23(c) | h = 0; h′ ≤ h | I⁰ = S; I^h ⊆ I^(h′) | true |
| 1.1(a) transfer | Y/(X ∩ Y) → Y′/(X′ ∩ Y′) | injective by hyp. 1, surjective by hyp. 3 (x′ = y′ − f(y) ∈ X′ ∩ Y′) | true |
| 1.1(a) lanes | Λ empty; infinite index, Λ nonempty | 1 = 0⁰; 0 = 0^n | true with the junk values |
| 1.1(d) | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ | log(2/3) + log(3/5) = log(2/5); 0 + (−log 2) ≠ 0 | additive only when commensurable, as stated |
| 1.2(a) symmetry, powers | (x^n, y^m) with n = 0 | (1, y^m): bi-regular | true |
| 1.2(b) | ℤ[t]: N(2, t(t²+t+1)); N(4, t³); ℤ: N(2, 4) vs N(2, 2)² ; an infinite factor | 8 = 2·4; 64 = 2^6; 2 ≠ 4; 0 = 0 by the tower | true; hypothesis needed |
| 1.2(c) exponent bound | z = x + y in ℤ[x, y] | z^k ∈ (x^n, y^m) iff k ≥ n + m − 1 | sharp |
| 1.2(c) coat induction | n + m ≤ k | ux·z^k needs n + m + 1 ≤ k + 1; va·z^k needs n + 1 + m ≤ k + 1 | both hold |
| 1.3(c), (e) | ℤ_p[[u]], Ξ_j = p − u^(e_j), p = 3, e_0 = 162, e_1 = 54 | (Ξ_0, Ξ_1) = (p, u^54), count 3^54 = q^(e_max) | true; e_min would give 3^162 |
| 1.3(e) last clause | U^(e_k·N) ∈ (X_k^N, π): exponents N, 1, power N | N + 1 ≤ N + 1; both counts q^(n_K·e_k·N) | true |
| 1.3(f) | a = m (so a − m = 0); b = e_j(m + a) | (X_j^m, U⁰) = T; m + a ≤ m + a + 1 | true |
| 1.3(g) | K = ℚ; K = ℚ(∛2) | q¹ = q¹; q¹ = q³ impossible for q > 1 | true; N(U, X_j) = q^(#Gal) from the prism's count #T/(β, U) = q and = q^(n_K) from T/(π, U) ≅ (R/m_R)^(n_K) |
| 1.4(c), Conventions witness | K = ℚ, U, p, U⁻¹, p·U^(−e_j) on lat(Ξ_j) | μ, e_j·μ, −μ, 0 | signs consistent in 1.4, 2.6, 4.16 |
| 1.5(c) | x = π (not clean) | ι(1) ≡ ι(0) mod π, π ∤ 1 | hypothesis needed, as the Check says |
| 2.6(c) | y = 1; y = x | index 1 = N(x, 1); #T/(x), 0 when infinite | true |
| 2.8(a)–(d) | y = 1; K = ℚ, x = Ξ_j, y = Ξ_k | 1 = N(x, 1); q^(e_k) | true |
| 2.8(e) route | A = ℤ, s = 1, x = 2, y = 3, t = 3 | "ι(x) \| ι(t)ι(y)": 2 \| 9 false | R01 |
| 2.9(b), (c) | C(0, d), C(k, 0), C(1, 1) over ℚ | 1, 1, q | true |
| 3.11(c) induction | new node t; old t′ with y_t′ = y_t; with y_t′ ≠ y_t | ι(r′) ≡ κ(y_t); correction ≡ 0; f_t′ \| d | true; coherence used exactly where c > 0 |
| 3.13(a), (b) | ℚ(i) at 2; ℚ(√−3) at 3; cl = 0 | e_j ≤ e_j; e_j/2 ≤ e_j (floor would give e_j/2 ≤ 0); π⁰ = 1 ∈ T | true |
| 3.13(d), (e) | ℚ(i) at 2, j = 0, m = 1, 2, 3 | contact = 2e_j; index q^(m²e_j); gap 0.693147, 2.772589, 6.238325 | (d) and (e) agree; Summary's m²·p^(−j)·v_p(disc K)·log p/2 equals (e) |
| 3.14(a) | a ≥ 0 > b; a < 0; m = 0 | 1.3(f) first and second clause apply; L = F | true |
| 4.16(d) | m = 0; K = ℚ, m = 1 | steps 0; μ and e_j·μ | true |
| 4.17(e) | c((j,σ),(j,τ)) > 0, colour clause at m = 0 | τσ⁻¹ inertial, M(τ) = M(σ) | true |
| 5.18(b), (c) | room e = 2, d = 3, m = 1, n = 3; K = ℚ orders 1; n ≥ m_X | k = 2; both indices q^(e_k); truncated exponent 0 gives slit ⊆ lat | true |
| 5.19(a), (b) | ℚ(i) at 3 and 5 | v(conj i) = −v(i) = v(i)³; v(i)^5 = v(i) | true; g = Frob^k·colour(i)·colour(i′)⁻¹ is inertial by the two colour clauses |
| 5.20(a), (b), Check | x = a/b; r = π, U | both sides say β(i) \| r(1⊗b) − 1⊗a (κ(b) a unit of F); \|eval\| = 1/p and p^(−1/e_j) = e^(−p^j·μ) | true |
| 5.21(c) inequality | m = 2, h = 3, n = 0; m = 3, h = 2, n = 1; h = 0 | 2 ≤ 3; 3 ≤ 3; equality | true |

## Verified sound

- Declarations read: 3 of 3 (table above). README targets read: all 22 sections (0.23, 1.1–1.5, 2.6–2.9, 3.10–3.14, 4.15–4.17, 5.18–5.21) with every clause, route, Check and Needs line, plus Conventions, Provenance, consumers, scope and contracts.
- Checks tested: 42 Checks recomputed; none false, none vacuous (each names the variant it excludes: floor against ceiling, e_min against e_max, the opposite sign of a step, p-integral values against generated maps).
- Pinned names: the 52 library names in code font (45 Mathlib, 7 Tau Ceti) all exist at the pins under those names; 35 were opened and their statements compared with what the README says of them, among them `AddSubgroup.relIndex_sup_left` (needs normality, automatic here), `AddSubgroup.index_pi` (finite index type), `Ideal.pow_le_pow_right` (reverses the order, as the contract says), `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.Quotient.isLeftRegular_mk_iff`, `Submodule.shortExact_quotientInfSupShortComplex`, `IsArithFrobAt.mk_pow_smul`, `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`. The claim that the map lemmas of commensurability exist only for multiplicative subgroups is right at the pin (`Subgroup.Commensurable.map` carries no additive form).
- Locators verified: OAI26lib, 345 declaration names in 40 files: 342 are declarations of the named file and the 3 cited as fields (prod_beta, beta_card, q_gt) are fields of the prism structure in Prism.lean, which carries no Galois hypothesis. Statements compared in full for Prism, Mode, TensorLift, Gauges, Axes, Split, Sep, SepGap, Double, Conduct and Gap: the Galois hypothesis stands exactly on the clauses the README marks (mult_X_U, mult_X_pi, mult_X_X, contact_mass, gap_sep), and PrismAPI exactly on the clauses marked "under PrismAPI" in 3.12 (in Sep.lean, OAI26lib line 78). OAI26TSF: 11 locators (§16.1 p. 436 to 16.3.4 p. 450) and OAI26BSD: 8 locators (§3.4.1 p. 50 to Definition 3.81 p. 104) agree with the printed numbers and running heads; Provenance items 1 to 5, 9 and 10 describe what those passages contain (OAI26TSF lines 22319–22376, 22400–22466, 21941–21999; OAI26BSD lines 2862–2876).
- Sibling citations checked: 13 Needs citations of PressureLawsAndTaggedPacketsPartIII (table above) and 5 non-supplier mentions.
- Layer 0 against its intended owner: the definitions of 0.23 agree with what was filed for RestrictionSpacesOfStationsPartII (lattice modes; tensor lifts and units; universal orders) and with the library's `Gauge`, `TensorLift`, `TensorUnit`, `UniversalOrder` (ring in the lowest universe). `additions.json` records it as a section of this roadmap, which is right while that roadmap has no README on main; no `gap:` token and no "must provide" line occurs.
- Ownership: no roadmap on main or at an open head states bi-regular pairs, canonical lattices of a localisation or their relative index (searched by object); no fully qualified name of `Suggested.lean` occurs elsewhere.
- Policy: the pull request changes only this package's folder and its report; no pull-request number, machine path, `lemma` or `set_option` in the README or the Lean file.
- Dependency check: `depcheck: 138 roadmaps, 678 edges, 0 problem(s)`.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: 22 sections compared; departures: none. (The filed citations of Part II §6(a) and §18(a) are carried as section 0.23 of this roadmap, as a supplier gap is recorded; 1.3(g), the primed clauses and 2.8(e) are additions beside the filed statements, which all stand with their statuses.)

Source independence: 12 passages compared with 3 sources (OAI26TSF, OAI26BSD, OAI26lib docstrings), none shared beyond two-word terms; largest share OAI26lib, 345 of 364 locators; contents compared with OAI26lib's folders (Rectangle/Local, Probe, Dock, Lens, Compass): independent (Local is spread over Layers 1 to 4, Layer 5 joins Lens and Compass, and the order of the sections is forced by their Needs lines).

Research link: per the README's Summary and Provenance and the texts read (OAI26TSF §16.3, OAI26lib): the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Tate–Shafarevich groups and on Birch–Swinnerton-Dyer over ℚ, feeding their formal assemblies through Parts V and VI of the family.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The headline 1.3(g) and the general form 2.8(e) are in neither development (the README says so; none found in the files read) and in no refereed source: the test of published mathematics fails for these two. Source authors (OpenAI) do not match the repository user.

## Not verifiable

- That the formal library has no declaration for 1.3(g) (Status of 1.3): no such declaration in the 40 files the README names, which is all that was read; the rest of the library was not searched.
- That the import closure of the rebates of PressureLawsAndTaggedPacketsPartIV contains exactly the six files of Rectangle/Local named at the end of Provenance: the imports of those six files chain as stated (Annex → Axes → Gap, Coat → Box → Rix), but the files between the rebates and them were not read; the other roadmap's README counts seven files under that folder.
- That "nothing is built": the library was read as text; none of its declarations was elaborated here, so "proved in the collection's Lean development" rests on the presence of the declarations with closed terms in the files read.
- Truth of PrismAPI's clause *fine* and of the T2 route of PressureLawsAndTaggedPacketsPartIII §3.8 beyond the clause on local fractions: not used by this roadmap and not reviewed here.

## Source issues

- none

## For the human reviewers

- Scope: headline 1.3(g) (a prism forces K Galois) and the general form 2.8(e) have no source; they are derived in the README (lines 189, 198, 352, 359) from the prism's conditions and pinned library lemmas. All else is carried by openai/math.
- Licence: all three sources are from the repository openai/math (Apache-2.0 per `sources.toml`), machine-written and unrefereed; the README restates definitions of its Lean library in its own words, and `Suggested.lean` shares no declaration name with it.
- RestrictionSpacesOfStationsPartII has no README yet; when it gets one, section 0.23 here and that roadmap's lattice modes, tensor units and universal orders need one owner (this roadmap is earlier in the merge order).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "caed0c89d8dd52a6ba5671faeb02d6f4a8b45a92", "job": "RT-RestrictionSpacesOfStationsPartIV~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
