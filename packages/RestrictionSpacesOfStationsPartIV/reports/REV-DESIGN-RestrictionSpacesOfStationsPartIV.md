<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45071#issuecomment-8073637513 -->
Review (claude) of e8bcd2d

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: commutative algebra and algebraic number theory. Three headlines (2.8(b), 3.13, 3.11(c)) are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The fourth, 1.3(g), with the primed clauses resting on it, is in neither development (the README says so; no such declaration in Prism.lean) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the repository user.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 3 sources, one seven-word run shared (C01); largest share OAI26lib, 338 of 354 locators; contents compared with OAI26lib's folders: independent.

**Research link:** the README's Summary and Provenance, with OAI26TSF §§16.1 and 16.3 and OAI26BSD §3.4 as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Ш and on BSD over ℚ, and feeds their formal assemblies through Parts V and VI.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of RestrictionSpacesOfStationsPartII on the Needs lines of 4.16, 5.20 and 5.21 are written without a section sign, which hides from the checks that the cited roadmap has no text, so lattice modes, tensor lifts, tensor units and universal orders have no owner that can be opened.

   An implementer of 4.16 (power lattices at a lattice mode), 5.20(d)–(e) (tensor lifts and tensor units in the cable) or 5.21(c) (the boost from a universal order) is sent to "RestrictionSpacesOfStationsPartII 1.6" and "RestrictionSpacesOfStationsPartII 4.18" (the Needs lines at lines 569, 727 and 759, and the Dependencies paragraphs at lines 621 and 776). No such sections exist: that roadmap is not on main, is not an open roadmap pull request, is not in the merge order, and on the board it is a filed target with no design and no README, so the ids 1.6 and 4.18 are a forecast of a numbering nobody has written. The scheduling consequence is concrete: the dependency check places this roadmap right after PressureLawsAndTaggedPacketsPartIII and reports 137 roadmaps, 668 edges and no problem, because it never sees the edge to Part II; and the section check reports nothing. I rewrote the five citations with the sign (`RestrictionSpacesOfStationsPartII §1.6`, `§4.18`) on a copy and ran the section check again: it then reports, for lines 569, 727 and 759, that no roadmap has that name. So the bare form is what makes the README pass, and the plan's own supplier list already writes the same two ids with the sign.

   The smallest change a design can make is to plan the three definitions here, as the rules on filed citations that the checks refuse provide. The text exists already: the entry "From TauCetiRoadmap.RestrictionSpacesOfStationsPartII" of the supplier contracts (lines 838–839) states lattice modes, tensor lifts, tensor units and universal orders in full. Make them `gaps` entries of the plan with this roadmap as supplier, state them in a section of their own that says they belong to RestrictionSpacesOfStationsPartII (its sections on lattice modes and on tensor units and universal orders), let 4.16, 5.20 and 5.21 need that section, and remove the three bare citations from the Needs lines and the two Dependencies paragraphs. Tested on the instance above: with no citation of a roadmap without text left on a Needs line, the section check has nothing to refuse and nothing to miss. The alternative, if the family is to be designed in order, is to keep the citation, written with the sign, and hold this design until Part II has a README whose numbering can be read; the signed form is then refused until that day, which is the true state of affairs. Either way the choice should be the one stated route, not a form of citation chosen because the check does not parse it.

**Summary.** Possibly out of scope: one of the four headlines (1.3(g), a prism forces K to be Galois) is the design's own, carried by neither formal development nor a refereed source. The mathematics of all 21 sections was recomputed and no false statement was found; every library name resolves at the pins and all 338 formal-library locators and the 16 manuscript locators check out. One finding blocks: the three `*Needs:*` lines that rest on RestrictionSpacesOfStationsPartII cite it in a form the section check cannot read, and that roadmap has no text anywhere, so the definitions 4.16, 5.20 and 5.21 stand on have no owner a reader can open. There are one small correction and three format notes, none blocking.

## C01 — Provenance item 9 repeats a seven-word clause of the manuscript.

The sentence on OAI26TSF Definition 16.8 (line 853) ends "so that changing the shift relabels the branch actions"; the source's paragraph (OAI26TSF line 21955, printed p. 440) ends with the same seven consecutive words, and the preceding clause follows the source's sentence on labelling a component by its branch closely. Nothing mathematical depends on it, and it is the only run of that length I found in 14 passages compared. Say it in the roadmap's own words, for instance "so the action attached to a branch at one shift is attached to another branch at the next".

## N01 — "filed there as §6(a)" and "filed there as §18(a)" (lines 549, 711, 715, 749, 800, 838, 839) refer to the board's filing, which a reader of the roadmap a year from now cannot look up; once R01 is settled the definitions are cited by their place in a roadmap, and the clause can go.

## N02 — The paragraph "Words with other meanings" (line 50) lists cables and letters but not *cabin*, which ActivationOfProjectedProductsPartIV and PartV use for another object (the Ψ of their conventions); one clause there would spare a reader the search.

## N03 — Two letters do double duty: in 1.1 the ring is A and so is a submodule in "X ≤ A and B ≤ Y" ((a), (b), (c)); in 5.21 h is both the order of a spring in its definition and the exponent of the universal order in (c). And in 5.19(c) the exponent k is introduced inside the second alternative but used in the hypothesis a(σ) = b(Frob_v^k·σ) under both; "for a k ∈ ℕ fixed beforehand" would say what the formal statement says (the case m_X = m_Y = 0 is true for every k, the zero map realising every message at order 0).

## Questions for the author

- 1.3(g) is listed among the four headlines although the README says the library has no declaration for it and its consequences (the primed clauses) only remove a hypothesis. Is it meant as a headline, or as a remark that makes "If K is Galois" redundant? (The proof is correct; see the table. The question bears on the scope line below, not on the mathematics.)

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) transfer; lanes | f = id with X′ = lat(y), Y′ = L (the use in 2.8(d)); Λ empty with ind = 0 | Y/(X∩Y) → Y′/(X′∩Y′) injective by the first hypothesis, surjective by the third; 0^0 = 1 = index of 0 in 0 | holds | none |
| 1.1(c) additivity of len | ind(X,Y) = 2, ind(Y,Z) = 0 | left log 2·μ/log q, right 0: fails without ind(X,Z) ≠ 0, which is assumed | holds as stated | none |
| 1.1(d) and its Check | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ | [3ℤ:6ℤ] = 2, [2ℤ:6ℤ] = 3, gap = log(2/3); log(2/3) + log(3/5) = log(2/5); second triple 0 + (−log 2) ≠ 0 | Check true, hypothesis needed | none |
| 1.2(a) symmetry, powers | x^0 = 1; the pair (2, 2) in ℤ | (1, y^m) bi-regular; 2 divides 2·1 and not 1 | holds | none |
| 1.2(b) and Checks | ℤ[t]: N(2, t(t²+t+1)), N(4, t³); ℤ: N(2, 4) | 8 = 2·4; #(ℤ/4)[t]/(t³) = 64 = 2^6; 2 against 2·2 = 4 | holds; negative control true | none |
| 1.2(c) exponent bound; coats | z = x + y in ℤ[x, y], (n, m, k) = (2, 1, 2) and (2, 1, 1); two factors, n = 2, m₁ = m₂ = 1, k = 3 | (x+y)² ∈ (x², y), x + y ∉ (x², y); z³ ∈ (x², ab) by expanding z·z² with z = ux + va = u′x + v′b | holds, sharp | none |
| 1.3(c), (e) e_max | ℤ_3[[u]], e_0 = 162, e_1 = 54 | (Ξ_0, Ξ_1) = (3, u^54), count 3^54; e_min would give 3^162 | holds | none |
| 1.3(e) last clause | e_k·N ≤ e_j | U^(e_k·N) ∈ (X_k^N, π) with exponents N, 1 and power N (N + 1 ≤ N + 1); both counts q^(n_K·e_k·N) | holds | none |
| 1.3(f) | e_j·m + b ≤ e_j·a; e_j·(m + a) ≤ b | exponents m, a − m, power a: a ≤ a + 1; exponents m, a, power m + a | holds | none |
| 1.3(g) (headline) | K = ℚ; K = ℚ(∛2); q finite | N(U, X_j) = Π_σ N(U, β(j, σ)) = q^(#Aut K) and = #T/(π, U) = q^(n_K); 1 ≠ 3 for ℚ(∛2); q > 1 as a `Nat.card` excludes an infinite residue ring | holds for every prism | none |
| 1.4(c) step and sign | K = ℚ, U and p on lat(Ξ_j) | [L : U·L] = #R/(p, u) = q, step +μ; #R/(u^(e_j), p) = q^(e_j), step e_j·μ; ρ_j has step 0 | holds; sign pinned | none |
| 1.5(c) and Check | x = π | ι(π) unit of F, ι(1) ≡ 0 mod π, π ∤ 1 | cleanness needed | none |
| 2.6(c) | cut(x, 1), cut(x, x) | lat(x), I(x); index N(x, x) = #T/(x), 0 when infinite (ℤ_p[[u]]/(p − u^e)) | holds with the junk value explained | none |
| 2.8(a)–(d) (headline (b)) | y = 1; K = ℚ, x = Ξ_j, y = Ξ_k; (d) with L = lat(y) | index 1 = N(x, 1); q^(e_k); (d) reduces to (b) | holds; route recomputed through f·a ≡ ι(t) mod xy | none |
| 2.9(b), (c) | k = 0; d = 0; K = ℚ, (1, 1) | q^0 = 1; q; yz ∈ (x, ya) ⟺ z ∈ (x, a) with x = π^k, y = U^d | holds | none |
| 3.10 | K = ℚ; m = 0 | O_σ = 1, e_σ ≡ 1; all B_σ = 1 | holds | none |
| 3.11(c) (headline) | s empty; two nodes with c > 0 and equal values; unequal values with c = 0 | r = 0; correction term ι(wda)(κ(y_t) − κ(y_t′)) = 0; f_t′ divides d | holds | none |
| 3.12(a), (c) | K = ℚ; m = 0; padding m ≤ n | sep = lat(X_j^m); F; st_n(ι∘r) ≡ ι(r_σ) mod β^m | holds | none |
| 3.13(a)–(e) (headline) | ℚ(i) at 2; ℚ(√−3) at 3; p ∤ disc; cl = 0; m = 0 | diffLog = log 2, cl = 1, contact = 2e_j, gap = m²·2^(−j)·log 2 (0.693147, 2.772589, 6.238325 at j = 0); Σc = e_j/2 ≤ e_j, floor would give ≤ 0; index 1 | holds; ceiling pinned | none |
| 3.14(a), (b) | (a, b) = (m + 1, −e_j); a = −1, b = e_j(m + 1); m = 0 | e_j·m ≤ e_j·m; equality; L = F | holds | none |
| 4.15(a), (c) | Λ empty; ℓ = p | X^Λ ⊆ Y^Λ always; M(p, 1)·O = p·O ≠ O | hypotheses needed, both stated | none |
| 4.16(c), (d) | m_X = 0; K = ℚ, m = 1 | all options F, steps 0; steps μ and e_j·μ | holds | none |
| 5.18(b), (c) | room e = 2, d = 3, m = 1, n = 3; K = ℚ, orders 1; n ≥ m_X | k = 2: 3 ≤ 4, 3 ≤ 3; both indices q^(e_k); truncated exponent 0 gives slit ⊆ lat | holds | none |
| 5.19(a), (b) | ℚ(i) at 3 and 5; k = 0 inside one shift | v(conj i) = v(i)³; 5^k ≡ 1 mod 4; g = colour(i)·colour(i′)^(−1) inertial | holds | none |
| 5.20(b) and Check | r = π, r = U, r = 1 | abs. values 1/p, p^(−1/e_j) = e^(−p^j·μ), 1 | holds | none |
| 5.21(c) inequality | (m, h, n) = (2, 3, 0), (3, 2, 1), (m, 0, 0) | 2 ≤ 3; 3 ≤ 3; min(m, 1) ≤ min(m, 1) | holds | none |
| Needs of 4.16, 5.20, 5.21 | the five citations of Part II, with and without the sign | bare: section check silent; signed: refused at lines 569, 727, 759 | R01 | plan the definitions here |

## Verified sound

- Mathematics: all 21 sections recomputed (statements and routes), 27 rows above; no false statement, no vacuous Check found.
- Library names at the pins, opened: the nine `AddSubgroup.relIndex_*` lemmas (additive versions of the declarations in `Mathlib/GroupTheory/Index.lean`), `AddSubgroup.Commensurable.equivalence` (`Mathlib/GroupTheory/Commensurable.lean`; its `map` and `comap` lemmas there carry no additive version, as the README says), `Submodule.pi`, `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`, `Ring.ord_mul` (`Mathlib/RingTheory/OrderOfVanishing/Basic.lean`), `RingTheory.Sequence.IsWeaklyRegular`, `IsGalois.of_card_aut_eq_finrank`, `Ideal.quotientInfRingEquivPiQuotient`, `Ideal.quotientInfToPiQuotient`, `IsCoprime.mul_dvd`, `Localization.Away`, `IsLocalization.Away`, `IsLocalization.lift`, `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis`, `PadicComplex`; Tau Ceti `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (hypothesis: h a nonzerodivisor modulo f, as the README reads it), `Submodule.shortExact_quotientInfSupShortComplex`, `IsArithFrobAt.mk_pow_smul`, `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`. All exist where cited.
- Supplier PressureLawsAndTaggedPacketsPartIII at its open head: Conventions (Frobenius at v, diffLog), §3.6(a), §3.7 (every condition the README lists, word for word in substance, and the three consequences), §3.8 (PrismAPI holds, local fractions from 3.6(c)) read and matched. GroebnerEliminationAndBezout §6.4 and the contract *Different and discriminant* of the completed LocalFieldsRamification exist as cited in prose.
- Sources, the seeded sample (1.1, 1.2, 1.5, 2.8, 2.9, 3.10, 3.11, 3.12, 3.14, 4.15, 4.16, 5.18, 5.19, 5.20, 5.21): for each, the library files named in its Locators were opened and the declarations' statements compared with the clauses (hypotheses included: `[PrismAPI]` on node_den, interpolate, cable_lift, lift_at; `[Nonempty ι]` on lanes_le; `[IsGalois ℚ K]` on fee_U, fee_P, contact_mass, gap_sep). Beyond the sample, all 338 declaration names of the 21 Locators lines were found in their files. Manuscript locators of the Provenance: 9 of OAI26TSF (pp. 436, 439, 440, 441, 442, 446, 447, 449, 450) and 7 of OAI26BSD (pp. 50, 52, 53, 54, 58, 59, 104) agree with the texts.
- Dependency check: `candidate: RestrictionSpacesOfStationsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)`; `depcheck: 137 roadmaps, 668 edges, 0 problem(s)`. No UPWARD or CYCLE line; the placement does not see Part II (R01).
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. On the copy with signed citations: three lines `UNRESOLVED: … RestrictionSpacesOfStationsPartII §1.6 / §4.18: no roadmap has that name`.
- Planned additions: the plan declares none (`gaps` is empty); R01 asks for them.
- Organisation: the layers are ordered by their Needs lines (each layer needs the previous ones), and they do not follow the library's folders: Local feeds Layers 1–3 and 4.15, Probe 2.9, Dock 4.16–4.17, Lens and Compass Layer 5.
- Elaboration: not available in this lane, and a design has no Lean file.

Downstream use: the gap of separation 3.13(e′), 7 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; shift and order → Conventions; lat → 2.6; sep → 3.12; gap with μ, q → 1.1; diffLog → PressureLawsAndTaggedPacketsPartIII Conventions; no Galois hypothesis → 1.3(g).

Downstream use: interpolation 3.11(c′), 6 clauses: nodes and overlaps → PressureLawsAndTaggedPacketsPartIII §3.7; integrality at a node → Conventions; κ and ι → 1.4; congruence → 1.5; branch elements → §3.7; local fractions → PressureLawsAndTaggedPacketsPartIII §3.8.

Downstream use: the boost 5.21(c′), 7 clauses: cabin → 4.16; trim, whirl, spring → 5.21; lifted unit → 5.20; realises → 4.17; integer matrices → Mathlib; tensor unit → no text (R01); universal order → no text (R01).

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartX, PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProductsPartV; len(X, Y) is written inline in the route of PressureLawsAndTaggedPacketsPartIV §3.7, whose scope says such intermediate objects are not stated there: owner this roadmap (1.1); prisms: owner PressureLawsAndTaggedPacketsPartIII §3.7, cited; nothing else shared.

Filed text: 22 sections and the scope paragraph compared; departures: none. (1.1 is stated for a module over any ring and for any μ > 0, q > 1, with the filed case said in the same paragraph; 1.3(g) and the primed clauses are additions; the filed citations of Part II sections 6(a) and 18(a) are the subject of R01.)

Source independence: 14 passages compared with 3 sources, one seven-word run shared (C01); largest share OAI26lib, 338 of 354 locators; contents compared with OAI26lib's folders: independent.

Research link: the README's Summary and Provenance, with OAI26TSF §§16.1 and 16.3 and OAI26BSD §3.4 as read: the roadmap restates the local lattice calculus of the Lean library behind OpenAI's 2026 preprints on finiteness of Ш and on BSD over ℚ, and feeds their formal assemblies through Parts V and VI.

Scope: POSSIBLY OUT OF SCOPE — field: commutative algebra and algebraic number theory. Three headlines (2.8(b), 3.13, 3.11(c)) are carried by the Lean library of openai/math (commit 25d68c0, no refereed venue; read as text), which maintainers' decision 1 covers. The fourth, 1.3(g), with the primed clauses resting on it, is in neither development (the README says so; no such declaration in Prism.lean) and in no refereed source: the test of published mathematics fails for it alone. Source authors (OpenAI) do not match the repository user.

## Not verifiable

- RestrictionSpacesOfStationsPartII sections 1.6 and 4.18: no text to open (R01). The definitions were compared with that target's filed sections 6(a) and 18(a) instead, and agree.
- Whether the library's closed terms build: nothing was built; the status "proved in the collection's Lean development" is carried as filed.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The scope flag: headline 1.3(g) (a prism at (v, J) forces K Galois; README line 142, route line 151) and the primed clauses (e′) of 1.3, 3.13, 4.16, 5.18 are the design's own; OAI26lib states the unprimed forms under `[IsGalois ℚ K]`. The proof given is correct.
- Licence: the sources are OpenAI's repository openai/math at commit 25d68c0 (Apache-2.0 per the manifest; unrefereed, machine-written); the roadmap restates a formal library file by file, in its own words and order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e8bcd2d3ef06ee9da6ff00d73a174fe6acf90417", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartIV", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
