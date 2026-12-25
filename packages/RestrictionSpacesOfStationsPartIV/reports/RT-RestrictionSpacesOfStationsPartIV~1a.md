<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45711#issuecomment-8078868916 -->
Red team round 1 pass a (claude) of caed0c8

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources (Provenance items 1, 2, 3, 4, 5, 9, 10 against OAI26TSF 16.3.2–16.3.4, Definitions 16.8, 16.9, 16.14 and OAI26BSD §3.4.4; 0.23 and two docstrings against the library's files), none shared beyond formulas; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts: 17 locators, all in the Provenance); contents compared with OAI26lib's file list: each section restates one or two files, in an order the `*Needs:*` lines force, while the six layers do not follow the library's folders (its folder Local is spread over Layers 1–4; Layers 4 and 5 each join two folders): independent at the level of layers, as the filed text specifies.

**Research link:** The sections restate the lattice calculus in a prism ring of the OpenAI formal library (2026), used through the family's headline in its formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups (OpenAI 2026 preprints); the classical counterpart named is the different of a monogenic extension. Rests on the README's Summary and Provenance.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, which carries every headline here (library files opened at commit 25d68c0; preprints unrefereed). Field: number theory and commutative algebra. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.8(e) derives (x) ∩ (y) = (xy) from a divisibility that does not hold

   In the route of 2.8(e) (`packages/RestrictionSpacesOfStationsPartIV/README.md`, line 359) the parenthesis reads: a multiple xt of x lying in (y) has ι_s(x) | ι_s(t)·ι_s(y), so ι_s(x) | ι_s(t) and x | t. An implementer following it is stuck at the first step, and the conclusion x | t is not the one needed. Instance: A = ℤ, s = 1, x = 2, y = 3, t = 3. The pairs (1, 2) and (1, 3) are bi-regular and 2, 3 are coprime, so the hypotheses of (e) hold; xt = 6 lies in (3); but 2 does not divide t·y = 9, and x = 2 does not divide t = 3. What xt ∈ (y) gives is ι_s(y) | ι_s(x)·ι_s(t), hence y | t. The Known paragraph of the same section (line 361) has the argument the right way round (a multiple of y lying in (x)).

   Smallest repair: exchange the roles in the parenthesis, "a multiple yt of y lying in (x) has ι_s(x) | ι_s(y)·ι_s(t), so ι_s(x) | ι_s(t) by coprimality and x | t, the pair (x, s^n) being bi-regular". On the instance: yt = 3t ∈ (2) gives 2 | 3t, so 2 | t and yt ∈ (6). The statement of (e), the Summary and `relIndex_canonicalLattice_mul` need no change.

**Summary.** One finding (a false sentence in the route of 2.8(e); the theorem it serves is true and its Lean statement is correct), one small correction and two format notes. Every statement, Check, supplier citation, library name and source locator was otherwise recomputed or opened and found sound.

## C01 — The Boundaries line on the rebates says PressureLawsAndTaggedPacketsPartIV precedes this roadmap, and it does not

In "Scope and ownership", Boundaries, first bullet (line 875): "that roadmap precedes this one and cites nothing of it". In the merge order this roadmap stands directly after PressureLawsAndTaggedPacketsPartIII and before PressureLawsAndTaggedPacketsPartIV (`merge-order/ORDER.txt`, lines 557 and 559), so a reader takes the wrong direction of supply from the sentence. The second half is true: the head of PressureLawsAndTaggedPacketsPartIV defines its length inline in its §3.7 (item 2 of its route) and names no section of this roadmap. Repair: drop "precedes this one and", keeping "that roadmap cites nothing of this one".

## N01 — "its §4.16" and "its §3.7" in the Conventions are shorthands for other roadmaps' sections

In "Words with other meanings" (line 50) the cabins of two other roadmaps are located as "its §4.16" and "its §3.7"; this roadmap has a section 4.16 of its own. Writing `ActivationOfProjectedProductsPartIV §4.16` and `PressureLawsAndTaggedPacketsPartV §3.7` removes the ambiguity. Both sections exist at the open heads with those subjects.

## N02 — The manifest lists the two manuscripts as cited for sections that do not cite them

`sources.toml` gives OAI26TSF `cited_for` 1.1, 1.2, 2.8, 2.9, 3.11–3.14, 4.16, 4.17, 5.18, 5.19 and OAI26BSD 2.9, 3.11, 3.12, 5.18, 5.20, 5.21; in the README both are cited only in the Conventions, the Provenance and the References. `cited_for = ["Provenance"]` would match the text.

## Verified sound

Counts: 3 declarations read (2 definitions, 1 theorem); 22 sections read whole (0.23, 1.1–1.5, 2.6–2.9, 3.10–3.14, 4.15–4.17, 5.18–5.21) with the Conventions, Provenance, consumers, scope and contracts; 42 Checks recomputed; 17 manuscript locators verified; every declaration name on the 22 Locators lines resolved in the library file it names (40 files at commit 25d68c0; the three names of `Prism.lean` are structure fields); 52 backticked library names resolved at the pins (by their last component; the statements listed below were opened); 8 sibling `*Needs:*` citations opened.

Headline theorems (README Summary): relaxed lattices (stated in Lean, 2.8(e)); the exact gap of separation (3.13); interpolation at nodes (3.11(c′)); prisms live over Galois fields (1.3(g)). The last three need the prisms of PressureLawsAndTaggedPacketsPartIII §3.7, which neither pinned library has (the pinned Tau Ceti has only the prisms of prismatic cohomology, `TauCeti/RingTheory/Prismatic/Prism.lean`); the module docstring names each with what it lacks. No padding: both definitions are needed by the one theorem.

Declarations of `Suggested.lean` (no `variable` block; all binders are in the signatures, and the elaborated types agree with them):

| declaration | context | README | compared |
| --- | --- | --- | --- |
| `IsBiregularPair` | `{A} [CommRing A] (x y : A)` | 1.2 | both nonzerodivisors and x ∣ y·z → x ∣ z: same; (2, 2) in ℤ fails (2 ∣ 2·1, 2 ∤ 1), (2, t) in ℤ[t] holds |
| `canonicalLattice` | `{A} [CommRing A] (s x : A)` | 2.8(e) | range of A ⊔ span{ι x} restricted to A = ι(A) + ι(x)·A[1/s]: same; s = 1 gives ⊤ |
| `relIndex_canonicalLattice_mul` | `{A} [CommRing A] {s x y}`, two bi-regular pairs, `IsCoprime` in `Localization.Away s` | 2.8(e), Summary | `H.relIndex K` is [K : H ⊓ K] with H = lat(xy), K = lat(x) ⊓ lat(y): same direction; zero ring 1 = 1; s = 1, x, y coprime: 1 = #A/(1); ℤ[t], s = t, x = 2, y = 2 + t: 2 = #ℤ[t]/(2, t); ℤ, s = 2, x = 3, y = 5: 1 = 1; without coprimality (ℤ, s = 1, x = y = 2) 1 ≠ 2 |

Adversarial pass (instances and values; "ok" means both sides computed and equal):

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| 0.23 definitions, (a)–(c) | K = ℚ; ℚ(i) at 5 and 2; first and second differences in ℤ/27, ℤ/9 | T_p(ℚ) = ℤ_(p); (i,i)(i,−i) = (−1,1), (1,0) = ½((1,1) − (−1,1)); at 2 the two values differ by 2·O, 1 ∉ 2·O; (ξ−1)² = 9 ≠ 0 mod 27, ξ−1 = 3 ≠ 0 mod 9 | ok; agrees with the library's `TensorLift`, `TensorUnit`, `UniversalOrder`, `Gauge` |
| 1.1 (a)–(d) | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ; Λ empty | ind 2, 3; gaps log(2/3) + log(3/5) = log(2/5); 0 + (−log 2) ≠ 0; 0⁰ = 1 | ok; (d) needs its hypothesis, as the Check says |
| 1.2 (a)–(c) | ℤ[t] with 2; (2, 2) in ℤ; x + y in ℤ[x, y]; x = 0; n = 0; zero ring | 8 = 2·4; 64 = 2⁶; 2 ≠ 4; z^k ∈ (x^n, y^m) iff k ≥ n + m − 1; N = 0 = 0 with (t²) ≠ (t) | ok |
| 1.3 (a)–(g), (e′) | ℤ_p[[u]], Ξ_j = p − u^(e_j), p = 3, e = 162, 54; K = ℚ; ℚ(∛2) | (Ξ_0, Ξ_1) = (3, u^54), count 3^54; N(U, X_j) = q^(#Aut) and = #T/(π, U) = q^(n_K); q¹ ≠ q³ | ok; (g) is true and uses only the product, the count and q > 1 |
| 1.4, 1.5 | K = ℚ; x = π | κ(1/p) ∉ ι(T); steps μ, 2μ, −μ, 0 for ρ_j; ι(1) ≡ 0 mod π with π ∤ 1 | ok |
| 2.6, 2.7 | cut(x, 1), cut(x, x); β(i) with itself and with 1 | lat(x), I(x), index #T/(x) (0 when infinite); no fork; focus 1 | ok |
| 2.8 (a)–(e) | y = 1; K = ℚ two shifts; the instances of the Lean row | 1 = N(x, 1); q^(e_k) | ok (the route of (e): R01) |
| 2.9 | k = 0 or d = 0; C(1, 1) over ℚ | index 1; q, length μ | ok |
| 3.10–3.12 | K = ℚ; m = 0; overlapping nodes over ℚ | st(a) ≡ a; sep = lat; (Ξ_j, Ξ_k) ⊆ (p, u) | ok; the induction of 3.11(c) recomputed modulo f_t and f_t′ |
| 3.13 (a)–(e′) | ℚ(i) at 2; ℚ(√−3) at 3; p ∤ disc; cl = 0 | c = e_j, contact 2e_j, gap m²·2^(−j)·log 2 = 0.693147, 2.772589, 6.238325; Σc = e_j/2, ⌈1/2⌉ = 1; index 1 | ok; Summary's m²·p^(−j)·v_p(disc K)·log p/2 equals (e) |
| 3.14 | a = m + 1, b = −e_j; a = −1; m = 0 | e_j·m ≤ e_j·m; b ≥ e_j(m + 1); F | ok, three sign cases of (a) |
| 4.15–4.17 | ℓ = p; Λ empty; m_X = 0; one colour | p·O ≠ O; first clause of (a) fails for Λ empty; all options F; τσ⁻¹ inertial from the colour condition at m = 0 | ok |
| 5.18 (a)–(c′) | e = 2, d = 3, m = 1, n = 3; K = ℚ, orders 1; n ≥ m_X; f = 0 | k = 2; both indices q^(e_k); truncated exponent 0 gives slit ⊆ lat; m_Y = 0 | ok |
| 5.19 | ℚ(i) at 3 and 5; k = 0 inside one shift | v(conj i) = v(i)³; Frob = 1 | ok |
| 5.20, 5.21 | π, U, r = 1; h = 0; m_X = 0; n = 0 | \|eval(π)\| = 1/p, \|eval(U)\| = p^(−1/e_j) = e^(−p^j·μ); min(m, max(h, 1)) ≤ min(h, m) + min(m, 1) | ok |

Supplier citations on `*Needs:*` lines (opened at the head of the open pull request that adds PressureLawsAndTaggedPacketsPartIII):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | base, mesh, Eisenstein, branch and overlap conditions; β(i) prime, eval_i(β(k)) ≠ 0 |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | integers prime to p are units of R |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | invertibility modulo β(i); PrismAPI with its clause local fractions, and that it holds |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the overlap sum of one shift, c symmetric, c(i, i) = 0 |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | as 1.4 |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | the colour condition at m = 0 |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7 and 3.8 | yes | yes | 3.6(a) for K Galois; both colour conditions |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | lifting; β(i) ∣ t iff eval_i(t) = 0 |

Also opened: the Conventions of PressureLawsAndTaggedPacketsPartIII (Frobenius at v, Frob_v, diffLog, Gal(K/ℚ), A_inf with entries of norm at most 1); GroebnerEliminationAndBezout §6.4 (names the Tau Ceti file); the contract *Different and discriminant* of the completed LocalFieldsRamification; PrismaticCohomologyPartIII §7.12; the cabins of ActivationOfProjectedProductsPartIV §4.16 and PressureLawsAndTaggedPacketsPartV §3.7. Library statements opened at the pins with their hypotheses: the two cardinality theorems and `Ideal.Quotient.isLeftRegular_mk_iff` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`), `Submodule.shortExact_quotientInfSupShortComplex`, `IsArithFrobAt.mk_pow_smul`, the two `TauCeti.`-namespaced theorems, `IsGalois.of_card_aut_eq_finrank`, `Ideal.pow_le_pow_right`, the `relIndex` lemmas (additive by `to_additive`; `relIndex_sup_left` needs normality, automatic here), `index_pi`, and `Commensurable.equivalence`. The claim that the map lemmas of commensurability exist only multiplicatively is correct (`Mathlib/GroupTheory/Commensurable.lean`: `map`, `comap` carry no `to_additive`).

Supplier addition: the one planned statement is written as section 0.23 of this roadmap, says where it belongs, has a needs line citing only Mathlib, and leaves no gap wording anywhere. `additions.json` records it with this roadmap as supplier and no unit file. The pull request changes only this folder and the package report.

Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers, no machine paths, no extraction line numbers; every section has a `*Needs:*` line and a locator.

Dependency check:

    depcheck: 138 roadmaps, 678 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Source independence: 10 passages compared with 3 sources (Provenance items 1, 2, 3, 4, 5, 9, 10 against OAI26TSF 16.3.2–16.3.4, Definitions 16.8, 16.9, 16.14 and OAI26BSD §3.4.4; 0.23 and two docstrings against the library's files), none shared beyond formulas; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts: 17 locators, all in the Provenance); contents compared with OAI26lib's file list: each section restates one or two files, in an order the `*Needs:*` lines force, while the six layers do not follow the library's folders (its folder Local is spread over Layers 1–4; Layers 4 and 5 each join two folders): independent at the level of layers, as the filed text specifies.

Research link: The sections restate the lattice calculus in a prism ring of the OpenAI formal library (2026), used through the family's headline in its formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups (OpenAI 2026 preprints); the classical counterpart named is the different of a monogenic extension. Rests on the README's Summary and Provenance.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, which carries every headline here (library files opened at commit 25d68c0; preprints unrefereed). Field: number theory and commutative algebra. No cited author matches the pull request's author.

Filed text: 22 sections compared (§§1–22 of board issue 41563, with its Scope, conventions and sources); departures: none. Carried by citation or as planned: Part II §6(a) and §18(a) are stated in 0.23 (the planned section; its definitions agree with those sections of the filed text of RestrictionSpacesOfStationsPartII); the monogenic formula of §13 is cited by its Tau Ceti name where the filed text names it through HodgeTateAndCanonicalSubgroups; line ranges of library files are replaced by declaration names. Added beyond the filed text, all checked true: 1.3(g) and the primed clauses, 2.8(e) with its Lean statement, 0.23(b)–(c), the Checks.

## Not verifiable

- Ownership of 0.23 against RestrictionSpacesOfStationsPartII: that roadmap has no README on the board yet (its filed text states the same definitions in its §6(a) and §18(a)), so whether it will cite 0.23 or state them again cannot be checked here.
- "Used in ActivationOfProjectedProductsPartV" (Conventions, line 50) was not opened.
- The library was read as text; nothing was built, so "proved in the collection's Lean development" was checked only as far as each named declaration existing with the statement described (statements opened for `rix_double`, `rix_relax`, `sep_sq`, `gap_sep`, `conduct`, `interpolate`, `common`, `cable_lift`, `boost_ghost`, `spring`, `clearance`, `contact`, `len`, `gap`, `rix`).
- The power 2nt of Provenance item 3 was located in OAI26TSF 16.3.3 only by its surrounding text, not recomputed.

## Source issues

- none

## For the human reviewers

- Licence: all three sources are from the repository openai/math (Apache-2.0 per the filed text, machine-written, unrefereed); `sources.toml` classes them `author-page`.
- Arrangement: each README section restates one or two files of the formal library (for example 2.8 and `Rectangle/Local/Double.lean`); the layers are the roadmap's own grouping. The filed text of board issue 41563 specifies this arrangement.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "caed0c89d8dd52a6ba5671faeb02d6f4a8b45a92", "job": "RT-RestrictionSpacesOfStationsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
