<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45711#issuecomment-8080822938 -->
Red team round 2 pass a (claude) of fbcc88a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, unrefereed), which maintainers' decision 1 covers. The headlines 1.3(g) and 2.8(e) are carried by neither development (the README's Status lines say so) and by no refereed source: published mathematics fails for these two. Cited authors (OpenAI) do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 7 passages compared with 3 sources (Provenance items 1, 2, 3, 8 and 10 against OAI26TSF Definition 16.14, 16.3.2, 16.3.3, Definition 16.11(4) and OAI26BSD §3.4.4; 3.12 and its definitions against the library file read), none shared beyond four-word terms; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts: 32 page locators, all in the Provenance and References); contents compared with OAI26lib's file list as the README gives it: each section restates one or two files, the layers do not follow its folders (Local is spread over Layers 1 to 4), and the order is forced by the `*Needs:*` lines: independent at the level of layers; the file-by-file correspondence is reported to the human reviewers.

**Research link:** The sections restate the lattice calculus over a prism ring of the OpenAI formal library (2026), which the family's headline feeds into the formal assemblies of the OpenAI 2026 preprints on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups; the classical counterpart named is the different of a monogenic extension. Rests on the README's Summary and Provenance and on OAI26TSF §16.3.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: two headlines the package adds (1.3(g) and the general form 2.8(e)) are carried by neither formal development nor a refereed source. No finding; two small corrections and three format notes, none blocking. The one finding of round 1 and its five accompanying remarks are repaired at this head, with one of the format notes repaired for two sections only (N01 below). Every statement, route and Check of the 22 sections was recomputed, the supplier sections were opened at the head of the open pull request that adds them, and the library names were opened at the pins.

## Earlier findings at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a F01 and pass b F01 (P2): the parenthesis in the route of 2.8(e) derived (x) ∩ (y) = (xy) from a false divisibility | repaired | `packages/RestrictionSpacesOfStationsPartIV/README.md`, route of 2.8(e): "a multiple yt of y lying in (x) has ι_s(x) \| ι_s(y)·ι_s(t), so ι_s(x) \| ι_s(t) by coprimality, that is ι_s(t) ∈ I_s(x); hence x \| t and yt ∈ (xy)". Recomputed on A = ℤ, s = 1, x = 2, y = 3: 3t ∈ (2) gives 2 \| 3t, 2 \| t, 3t ∈ (6); and on A = ℤ[t], s = t, x = 2, y = 2 + t: (2 + t)r ∈ (2) gives 2 \| r in ℤ[t, 1/t], then t^n·r = 2a and 2 \| r in ℤ[t]. "ι_s(t) ∈ I_s(x) exactly when x \| t" is proved two sentences earlier in the same route. No new error. |
| the same, Known paragraph of 2.8 | repaired (wording) | "since for a multiple yt of y lying in (x), ι(x) \| ι(y)·ι(t) gives ι(x) \| ι(t) by coprimality and then x \| t by 1.5(c)": true as written. |
| pass a C01 and pass b C01: "that roadmap precedes this one" | repaired | Boundaries, first item: "that roadmap cites nothing of this one". `merge-order/ORDER.txt` has PressureLawsAndTaggedPacketsPartIII, this roadmap, and PressureLawsAndTaggedPacketsPartIV two lines later; the open head of PressureLawsAndTaggedPacketsPartIV names this family once, in its Downstream consumers, and cites no section of this roadmap. |
| pass a N01: "its §4.16", "its §3.7" | repaired | Conventions, "Words with other meanings": "ActivationOfProjectedProductsPartIV §4.16" and "PressureLawsAndTaggedPacketsPartV §3.7"; both headings exist at the open heads (`### 4.16 Cabins, shields and the radar statement`, `### 3.7 Barriers, cabins and consoles`). The dependency check shows no new problem. |
| pass a N02: `cited_for` of the two manuscripts | repaired | `packages/RestrictionSpacesOfStationsPartIV/sources.toml`: `cited_for = ["Provenance"]` for OAI26TSF and OAI26BSD. |
| pass b N01: `*Needs:*` lines that reach 1.4 only through another section | partly repaired | 2.6 now lists "§§1.1, 1.2, 1.4 and 1.5" and 2.7 "§§1.3, 1.4 and 1.5", and the Layer 2 Dependencies paragraph follows. The same pattern stands in six other sections: N01 below. |

## C01 — The Numbering paragraph lists the clauses that lie outside the family's numbering and leaves out 2.8(e)

In the Conventions, the sentence after the numbering table says that the clause letters are those of the family's citations and that "the clauses 1.3(g) and the primed clauses (1.3(e′), 3.11(b′), …) lie outside that numbering, and so does section 0.23". Clause 2.8(e) is outside it as well: §8 of the filed text of board issue 41563 has clauses (a) to (d) only, and the Status line of 2.8 itself says that (e) is a route written here. A reader of another part of the family who meets "§8(e)" would take it for a clause the family cites. Adding 2.8(e) to the list makes the sentence complete.

## C02 — The Downstream consumers line locates "the polar of two cabins" in 2.7, which defines the focus; the polar is named in 5.18

In "Downstream consumers", the item on RestrictionSpacesOfStationsPartVI reads "the polar of two cabins (2.7)". Section 2.7 defines the focus f(x, y) of a forking pair and never uses the word polar; the polar f(c_X, c_Y) of two cabins is defined in the opening paragraph of 5.18, which that item does not list. A reader looking for the polar in 2.7 does not find it. Either "the focus of a forking pair (2.7)" (what the filed text of RestrictionSpacesOfStationsPartVI cites from this part) or "the polar of two cabins (2.7, 5.18)" would match the text.

## N01 — Six `*Needs:*` lines still reach section 1.4 only through another section

2.8, 3.10, 3.12 and 5.18 work with lattices and units of F, and 3.11 and 5.20 state congruences with ι and κ (1.4(a)); none lists §1.4, which round 1 added to 2.6 and 2.7 for the same reason. Scheduling is unaffected (each lists 1.5 or a section that needs 1.4). Listing 1.4 would make the lines uniform; the Check of 2.8 also uses 1.3(e) and could be marked as used by the Check only.

## N02 — Section 5.19 uses the index type Λ without declaring it

5.19(c) speaks of K^(Λ×Λ), F^Λ and O^Λ, but the section opens with "Let K be Galois and P a prism at (v, J)" only; 4.15, 4.17 and 5.21 say "Λ a finite type". Add it to the opening line of 5.19.

## N03 — The Check of 3.11 could give its witness

"Coherence is needed" shows that Ξ_j and Ξ_k are not coprime over ℚ and concludes that the two values must agree. The instance that fails is y_j = 0, y_k = 1 (r ≡ 0 mod Ξ_j and r ≡ 1 mod Ξ_k would put 1 in (Ξ_j, Ξ_k) ⊆ (p, u)); the values 0 and p, which differ, are interpolated, since p ∈ (Ξ_j, Ξ_k) = (p, u^(e_k)). Naming the failing pair would say exactly what the hypothesis excludes.

## Verified sound

Counts: 3 declarations read (2 definitions, 1 theorem); 22 sections read whole with every clause, route, Check and `*Needs:*` line, and the Summary, Conventions, Provenance, consumers, scope and contracts; 42 Checks recomputed; 10 manuscript locators and the 14 declaration names of one library file verified (below); 55 names in code font resolved (52 at the pins, 3 declared in `Suggested.lean`), 24 statements opened; 13 supplier citations on `*Needs:*` lines opened, with the Conventions of the supplier.

Headline theorems (README Summary): relaxed lattices in the general form 2.8(e), stated in Lean; the exact gap of separation (3.13(c), (d), (e′)); interpolation at nodes (3.11(c′)); prisms live over Galois fields (1.3(g)). The last three need the prisms of PressureLawsAndTaggedPacketsPartIII §3.7, which neither pinned library has; the module docstring names each with the carrier it lacks. No padding: the two definitions are needed by the one theorem, which is no one-lemma consequence of the pins.

Declarations of `packages/RestrictionSpacesOfStationsPartIV/Suggested.lean` (no `variable` block; every binder is in the signature; the elaborated types supplied agree with the source text):

| declaration | context | README | values computed |
| --- | --- | --- | --- |
| `IsBiregularPair` | `{A : Type*} [CommRing A] (x y : A)` | 1.2 | x, y ∈ nonZeroDivisors and ∀ z, x ∣ y·z → x ∣ z. (2, t) in ℤ[t]: holds. (2, 2) in ℤ: 2 ∣ 2·1, 2 ∤ 1, fails. (1, y): holds for y a nonzerodivisor. Zero ring: holds. |
| `canonicalLattice` | `{A} [CommRing A] (s x : A) : Submodule A (Localization.Away s)` | 2.8(e) | range of A ⊔ span{ι x} restricted to A = ι(A) + ι(x)·A[1/s]. s = 1: all of A. x = 1: all of A[1/s]. x = 0: ι(A). |
| `relIndex_canonicalLattice_mul` | `{A} [CommRing A] {s x y : A}`, `IsBiregularPair s x`, `IsBiregularPair s y`, `IsCoprime` of the images | 2.8(e), Summary | `H.relIndex K` = [K : H ⊓ K] with H = lat(xy), K = lat(x) ⊓ lat(y). ℤ[t], s = t, x = 2, y = 2 + t: 2 = #ℤ[t]/(2, t). ℤ, s = 2, x = 3, y = 5: 1 = #ℤ/(3, 5). s = 1: 1 = #A/(x, y) = 1 by coprimality. Zero ring: 1 = 1. ℤ, s = 1, x = y = 2: 1 ≠ 2, excluded by the coprimality hypothesis. Infinite quotient: both 0. Summary's hypotheses (s, x, y nonzerodivisors; x, y nonzerodivisors modulo s; unit ideal in A[1/s]) are the same three. |

Adversarial pass (values on each side):

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.23 definitions, (a)–(c) | K = ℚ; ℚ(i) at 5 and at 2; rows (1, −2, 1) and (1, −1, 0); h = 0 | T_p(ℚ) = ℤ_(p); (i, i)(i, −i) = (−1, 1), ½((1, 1) − (−1, 1)) = (1, 0); at 2, g(i) − g(−i) ∈ 2·O and 1 ∉ 2·O; (ξ − 1)² = 9 ≠ 0 in ℤ/27, ξ − 1 = 3 ≠ 0 in ℤ/9; I⁰ = S | true | none |
| 0.23, universe remark | S₀ = ℤ[ξ^(±1)], I₀ = (ξ − 1) → (S, I, ξ) | image of I₀^h lies in I^h | true | none |
| 1.1(a) transfer, lanes | Y/(X ∩ Y) → Y′/(X′ ∩ Y′); Λ empty; infinite index | injective by the first hypothesis, surjective by the third; 1 = 0⁰; 0 = 0^n | true | none |
| 1.1(d) | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ | log(2/3) + log(3/5) = log(2/5); 0 + (−log 2) ≠ 0 | additive only under commensurability, as stated | none |
| 1.2(a)–(c) | ℤ[t] at 2; (2, 2) in ℤ; x + y in ℤ[x, y]; x = 0; coat induction | 8 = 2·4; 64 = 2⁶; 2 ≠ 4; z^k ∈ (x^n, y^m) iff n + m ≤ k + 1; N = 0 = 0 with (t²) ≠ (t); step needs n + m ≤ k twice | true | none |
| 1.3(a)–(f) | ℤ_p[[u]], Ξ_j = p − u^(e_j), p = 3, e_0 = 162, e_1 = 54; N = 0 in (e) | (Ξ_0, Ξ_1) = (3, u^54), count 3^54 = q^(e_max); (1, X_j) = (1, π); π^a ∈ (X_j^m, U^(e_j(a−m))) with m + (a − m) ≤ a + 1 | true | none |
| 1.3(g), (e′) | K = ℚ; ℚ(∛2) | N(U, X_j) = q^(#Aut) from the count #T/(β, U) = q, and = #T/(π, U) = q^(n_K) as e_j > 0; q¹ ≠ q³ | true; uses only the product, the count and q > 1 | none |
| 1.4, Conventions witness | K = ℚ: U, p, U⁻¹, p·U^(−e_j) on lat(Ξ_j) | #R/(pa, u) = q, #R/(u^(e_j)b, p) = q^(e_j); steps μ, e_j·μ, −μ, 0 | sign consistent in 1.4, 2.6, 4.16 | none |
| 1.5(c), (e) | x = π; a = xs + bt | ι(1) ≡ 0 mod π, π ∤ 1; ι(a)L ⊆ u·ι(t)L + I(x) ⊆ uL | true; cleanness needed | none |
| 2.6, 2.7 | cut(x, 1), cut(x, x); β(i) with itself and with 1 | lat(x); I(x), index #T/(x) (0 when infinite); no fork; focus 1 | true | none |
| 2.8(a)–(d) | y = 1; K = ℚ, Ξ_j, Ξ_k; (d) with w ≡ 0 mod x, w ≡ z mod y | 1 = N(x, 1); q^(e_k); w ∈ lat(x) ∩ L, z − w ∈ I(y) | true | none |
| 2.8(e), statement and route | the instances of the Lean row; repaired parenthesis on ℤ and ℤ[t] | as above | true | none |
| 2.9 | k = 0; d = 0; C(1, 1) over ℚ; (c) with x = U^d·ι(y) | 1; 1; q, length μ; y ∈ (π^k, U^e) | true | none |
| 3.10–3.12 | K = ℚ; m = 0; induction step of 3.11(c) modulo f_t and f_t′ | st(a) ≡ a; sep = lat; ι(r′) ≡ κ(y_t); correction ≡ 0 or f_t′ ∣ d | true | none |
| 3.11 Check | K = ℚ, y = (0, 1) and (0, p) | 1 ∉ (Ξ_j, Ξ_k) ⊆ (p, u); p ∈ (p, u^(e_k)) | hypothesis needed; N03 | none |
| 3.13(a)–(e′) | ℚ(i) at 2; ℚ(√−3) at 3; p ∤ disc; cl = 0; m = 0 | c = e_j, contact 2e_j, gap m²·2^(−j)·log 2 = 0.693147, 2.772589, 6.238325 at j = 0; Σc = e_j/2, ⌈1/2⌉ = 1 against ⌊1/2⌋ = 0; index 1; π⁰ = 1 | true; Summary's m²·p^(−j)·v_p(disc K)·log p/2 equals (e), and its "length of sep over lat" is len(lat, sep) | none |
| 3.14 | a ≥ 0 > b; a < 0; a = m + 1, b = −e_j; m = 0 | 1.3(f) first and second clause apply; e_j·m ≤ e_j·m; F | true | none |
| 4.15–4.17 | Λ empty; Λ infinite in (a); ℓ = p; m_X = 0; colour clause at m = 0 | first clause of (a) fails for Λ empty; sums of lanes agree coordinatewise; p·O ≠ O; all options F; τσ⁻¹ inertial | true | none |
| 5.18(a)–(c′) | e = 2, d = 3, m = 1, n = 3; K = ℚ, orders 1; n ≥ m_X; f = 0 | k = 2; both indices q^(e_k); truncated exponent 0 gives slit ⊆ lat; m_Y = 0 and all lattices F | true | none |
| 5.19 | ℚ(i) at 3 and 5; g = Frob^k·colour(i)·colour(i′)⁻¹ | v(conj i) = −v(i) = v(i)³; v(i)^5 = v(i); \|v(gx) − v(x)\| < 1 from both colour clauses and (a) | true | none |
| 5.20 | x = a/b; π, U, r = 1; constants and σ ↦ σ⁻¹(a) | both sides of (a) say β(i) ∣ r(1 ⊗ b) − 1 ⊗ a; \|eval(π)\| = 1/p; \|eval(U)\| = p^(−1/e_j) = e^(−p^j·μ); r_0 ⊗ 1 with ζ_j(r_0) = v(a) | true | none |
| 5.21 | h = 0; m_X = 0; n = 0; (m, h, n) = (2, 3, 0), (3, 2, 1) | min(m, max(h, 1)) ≤ min(h, m) + min(m, 1): 2 ≤ 3; 3 ≤ 3; equality at h = 0 | true | none |

Supplier citations on `*Needs:*` lines, read at the head of the open pull request that adds PressureLawsAndTaggedPacketsPartIII (earlier in the merge order):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (`### 3.7 Witt prisms`) | yes | base, mesh, Eisenstein, branch and overlap conditions, both overlap sums; β(i) prime, eval_i(β(k)) ≠ 0; the product runs over the automorphism group with no Galois hypothesis |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | every integer prime to p is a unit of R (stated consequence) |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | invertibility modulo β(i) when \|eval_i\| = 1; PrismAPI with the clause local fractions |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (`### 3.8 The prism statement holds`) | yes | status T2 there; the clause used has its route written from its 3.6(c) |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the overlap sum of one shift; c symmetric, c(i, i) = 0 |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | as 1.4 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the colour clause at m = 0 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.12(c′) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (`### 3.6 Places`, clause (a)) | yes | a Frobenius at v exists for K Galois |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | both colour clauses |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | lifting; β(i) ∣ t iff eval_i(t) = 0 |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | through 3.11(c′) |

The list of conditions in the Conventions was set beside the Definition of that §3.7 clause by clause: the seven groups used are stated there with the same hypotheses, and the three said to be unused (the Teichmüller condition on map(u), the Frobenius coupling at unramified p, the discriminant bound) are the remaining ones. Its Conventions define Frobenius elements at v, Frob_v, diffLog and Gal(K/ℚ) as cited, and say that the entries of A_inf have norm at most 1, which the Check of 5.20 uses. Step 6 of the route of its 3.8 is the overlap sum that the Known paragraph of 3.13 names. Other mentions opened: GroebnerEliminationAndBezout §6.4 (main), the contract *Different and discriminant* of the completed LocalFieldsRamification, PrismaticCohomologyPartIII §7.12 (main), ActivationOfProjectedProductsPartIV §4.16 and PressureLawsAndTaggedPacketsPartV §3.7 (open heads); ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests) and TateShafarevichFiniteness (main) exist under those names.

Library statements opened at the pins and compared with what the README says of them: `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.natCard_quotient_span_singleton_mul`, `Ideal.Quotient.isLeftRegular_mk_iff` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`); `Submodule.shortExact_quotientInfSupShortComplex`; `IsArithFrobAt.mk_pow_smul` (the exponent is #(R/𝔮)^n, as the contract says); `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`; `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`; Mathlib `relIndex_sup_left` (normality, automatic here), `relIndex_comap`, `relIndex_le_of_le_left`, `relIndex_le_of_le_right`, `relIndex_ne_zero_trans`, `index_pi` (finite index type), all with additive forms; `Commensurable` and `Commensurable.equivalence` (additive forms; `map` and `comap` carry none, as the contract says); `Ideal.pow_le_pow_right` (order reversed, as the contract says), `Ideal.one_eq_top`, `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`, `Ring.ord_mul`, `IsGalois.of_card_aut_eq_finrank`, `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis`.

Sources. OAI26TSF: Definitions 16.6, 16.8, 16.9, 16.11(4), 16.14 and 16.3.1 to 16.3.4 stand on the printed pages the README gives (running heads read at pp. 442, 443, 446; OAI26TSF lines 21918, 21941, 21989, 22075, 22287, 22319, 22336, 22400, 22457). OAI26BSD: the paragraph "Characters on the full module" is on printed p. 59 (OAI26BSD line 2862) and Provenance item 10 describes it. OAI26lib: the 14 names of the Locators line of 3.12 are declarations of `Rectangle/Local/Sep.lean`, and PrismAPI stands there exactly on the three clauses of 3.12(c) (OAI26lib line 78).

Supplier addition: the one planned statement is section 0.23 of this roadmap, which says where it belongs, cites only Mathlib and carries no gap wording; `packages/RestrictionSpacesOfStationsPartIV/additions.json` records it with this roadmap as supplier and no unit file. Its three definitions agree with §6(a) and §18(a) of the filed text of RestrictionSpacesOfStationsPartII, which has no README yet. The pull request changes only this folder and its reports.

Ownership against open work: a search of the roadmaps on main and of the open heads for bi-regular pairs, canonical lattices of a localisation, relaxed lattices and the three names of `Suggested.lean` finds no owner (the hits are other uses of the words: biregular trees and maps, a relaxed Selmer condition), and no fully qualified name of `Suggested.lean` is declared elsewhere. The scope sections of the closest open roadmaps were not read one by one in this round.

Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number, no machine path and no extraction line number in the README, the Lean file or the manifest; every section has a `*Needs:*` line and a Locators line.

Dependency check:

    depcheck: 140 roadmaps, 689 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Source independence: 7 passages compared with 3 sources (Provenance items 1, 2, 3, 8 and 10 against OAI26TSF Definition 16.14, 16.3.2, 16.3.3, Definition 16.11(4) and OAI26BSD §3.4.4; 3.12 and its definitions against the library file read), none shared beyond four-word terms; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts: 32 page locators, all in the Provenance and References); contents compared with OAI26lib's file list as the README gives it: each section restates one or two files, the layers do not follow its folders (Local is spread over Layers 1 to 4), and the order is forced by the `*Needs:*` lines: independent at the level of layers; the file-by-file correspondence is reported to the human reviewers.

Research link: The sections restate the lattice calculus over a prism ring of the OpenAI formal library (2026), which the family's headline feeds into the formal assemblies of the OpenAI 2026 preprints on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups; the classical counterpart named is the different of a monogenic extension. Rests on the README's Summary and Provenance and on OAI26TSF §16.3.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. The gap of separation, interpolation at nodes, 2.8(b) and the notions of 0.23 are carried by the Lean library of openai/math (commit 25d68c0, unrefereed), which maintainers' decision 1 covers. The headlines 1.3(g) and 2.8(e) are carried by neither development (the README's Status lines say so) and by no refereed source: published mathematics fails for these two. Cited authors (OpenAI) do not match the pull request's author.

Filed text: 22 sections compared (§§1–22 of board issue 41563, with its Scope, conventions and sources); departures: none. Carried by citation: Part II §6(a) and §18(a) as section 0.23; the monogenic formula of §13 by its Tau Ceti name; line ranges of library files by declaration names. Beyond the filed text and checked true: Layer 0, 1.3(g), the primed clauses, 2.8(e) with its Lean statement, 0.23(b)–(c), the Checks, the general μ and q of 1.1.

## Not verifiable

- The other 39 files of OAI26lib named in the Locators lines: only `Rectangle/Local/Sep.lean` is among the texts at hand, and the sources service refused the repository's raw files as a host of no licence class. The declaration names of 21 Locators lines, the claim that the library has no declaration for 1.3(g), the Galois hypotheses on the library's clauses and "proved in the collection's Lean development" outside 3.12 were therefore not rechecked in this round; round 1, pass b, reports having opened all 40 files.
- The import closure of the rebates of PressureLawsAndTaggedPacketsPartIV (last paragraph of the Provenance): the library files between the rebates and the six named were not read.
- OAI26BSD locators other than p. 59 (§3.4.1, Definitions 3.32, 3.33, 3.35, 3.81, §§3.4.2, 3.4.4) were not reopened in this round; round 1 verified them.
- Nothing was elaborated here; the repair report of round 1 records that `Suggested.lean` elaborates with the one expected `sorry` warning, and the file is unchanged since.

## Source issues

- none

## For the human reviewers

- Scope: the headlines 1.3(g) (a prism forces K Galois) and 2.8(e) (relaxed lattices over any commutative ring) are derived in the README (routes of 1.3 and 2.8) and have no source; all else is carried by openai/math.
- Licence: the three sources are from the repository openai/math (Apache-2.0 per `sources.toml`), machine-written and unrefereed; the manifest classes them `author-page`.
- Arrangement: each section restates one or two files of the formal library (3.12 and `Rectangle/Local/Sep.lean`, read here); the layers are the roadmap's own. The filed text of board issue 41563 specifies this correspondence.
- Not tested: OAI26lib has the largest share of the locators and only one of its 40 files could be read in this round; wording and contents were compared with that file and with the README's own file list.
- Section 0.23 and the lattice modes, tensor units and universal orders of RestrictionSpacesOfStationsPartII (no README yet) will need one owner when that roadmap is written.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fbcc88a0c3c195bf2bab3dcdf2d3a3c02fbeb7f4", "job": "RT-RestrictionSpacesOfStationsPartIV~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x67"} -->
