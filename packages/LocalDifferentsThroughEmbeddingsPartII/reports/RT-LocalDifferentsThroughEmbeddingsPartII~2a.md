<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47605#issuecomment-8116770734 -->
Red team round 2 pass a (claude) of 030aaea

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (OAI26TSF: Definitions 2.3 and 2.7 and the three paragraphs after 2.7; OAI26lib: the header comments of API, Radius and Defs, the docstrings of padContact, localDiffAt, ur and inertia), none shared beyond formulas and declaration names; largest share OAI26lib, about 90 of about 100 locators (declaration names in 16 files); contents compared with OAI26lib's file list and with OAI26TSF §2.2: independent (three sections, the class, the orbit and the proof, against sixteen files in another order and one paragraph of the manuscript). Serre1979 was not read (uncertified): its four locators were not compared.

**Research link:** The laws are the local-different input of the formal proof of finiteness of Ш for abelian varieties over number fields (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2, and its Lean library); the classical core is Hilbert's different formula (Serre, *Local Fields*, 1979, IV §1). Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics for the class of laws, its closed term and the orbit lemmas, all carried by openai/math (lean/OAI/NumberTheory/ShaFiniteness/Pad, read at commit 25d68c0, unrefereed). Field: algebraic number theory (passes). Fit: the lowest rung is Tau Ceti's normalized different and Mathlib's `differentIdeal` (close).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Every repair of round 1 that was applied is in the text and is correct, and none introduced an error; the two items left for the port are still open for the reason given, which holds. The full pass was run again: all 18 declarations, all targets, the supplier unit and all 29 Checks were recomputed; this round every cited declaration of the source library was opened (all sixteen files are now readable), every supplier section was resolved again at main, at the open heads and in the base's accepted design, and every pinned declaration named was opened. Accepted; one format note, not blocking.

Source independence: 12 passages compared with 2 sources (OAI26TSF: Definitions 2.3 and 2.7 and the three paragraphs after 2.7; OAI26lib: the header comments of API, Radius and Defs, the docstrings of padContact, localDiffAt, ur and inertia), none shared beyond formulas and declaration names; largest share OAI26lib, about 90 of about 100 locators (declaration names in 16 files); contents compared with OAI26lib's file list and with OAI26TSF §2.2: independent (three sections, the class, the orbit and the proof, against sixteen files in another order and one paragraph of the manuscript). Serre1979 was not read (uncertified): its four locators were not compared.

Research link: The laws are the local-different input of the formal proof of finiteness of Ш for abelian varieties over number fields (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2, and its Lean library); the classical core is Hilbert's different formula (Serre, *Local Fields*, 1979, IV §1). Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics for the class of laws, its closed term and the orbit lemmas, all carried by openai/math (lean/OAI/NumberTheory/ShaFiniteness/Pad, read at commit 25d68c0, unrefereed). Field: algebraic number theory (passes). Fit: the lowest rung is Tau Ceti's normalized different and Mathlib's `differentIdeal` (close).

## The findings of round 1, one by one

Round 1 had no finding; both passes accepted with small corrections and notes. Each is checked here at this head.

- **Pass a, C01, and pass b, N01 (needs lines name Part I without ids and the added section by layer and title): not repaired, settled for the port.** The needs lines of 1.1, 1.2 and 1.3 (lines 98, 183, 220) still read "the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section" and "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents of finite separable extensions, which this roadmap adds at the end of that layer)". The reason given holds at this head: LocalDifferentsThroughEmbeddings is on neither main nor an open pull request (it is an accepted design on the board), and RamificationOfCompleteDiscretelyValuedFields on main ends its Layer 4a at 4a.3, so a signed id on a needs line resolves nowhere today; the section check passes on the text as it stands. The Dependencies paragraph (line 235) carries every id, each resolved again below. Not raised again.
- **Pass a, C02 (two Checks of 1.1 used unlisted inputs): repaired.** "From Tau Ceti" now has "`TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (for intermediate fields K and F of a number field, K Galois over ℚ and disc K, disc F coprime, the root discriminant of K ⊔ F is the product of those of K and F) … used in the Checks of 1.1" (line 273), and the Dependencies say "its Checks alone also use RamificationOfCompleteDiscretelyValuedFields §4a.4, clause (iii) of (A2), and Tau Ceti's `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`" (line 235). The declaration is at the pin in NumberTheory/NumberField/Discriminant/Compositum.lean with `[IsGalois ℚ K]` and `IsCoprime (discr K) (discr F)`, as described.
- **Pass a, C03 (why X² − 3 computes the different of ℚ_2(√3)): repaired.** Line 107 now reads "with derivative 2√3 of valuation 2, ℤ_2[√3] being the integer ring as 3 ≡ 3 modulo 4". Recomputed: disc(X² − 3) = 12, v_2 = 2 = δ; (X + 1)² − 3 = X² + 2X − 2 is Eisenstein; −5·3 = −15 ≡ 1 modulo 8, so ℚ_2(√−5) = ℚ_2(√3); d = 2/2 = 1 on both sides of law 4.
- **Pass a, N01 (consumer lines in the supplier and in the base): not repaired, outside the package.** Still so: the base's design lists for this roadmap "1.1(d)–(e), 1.2(a)–(b), 2.3(a), 2.3(e), 2.4(a)–(b) with the Remark of 2.4, 3.6, 3.8(c) and 4.12", while the routes here also use its 1.2(c), 2.3(c), 3.5(e), 3.8(b) and 3.9(a)–(b) and use neither 3.6 nor 4.12. That line is the base's.
- **Pass a, N02 (`numberField`): no change was asked.**
- **Pass b, C01 (two lower bounds of the first headline absent from the Lean file): repaired.** `log_div_idx_le_neg_log_norm_sub` and `localDiff_eq_zero_or_log_div_two_le` are stated (Suggested.lean lines 184–196), named in 1.2(b) (line 133: "the bound on cost(a), for a = g·stab(K, e) with g ∈ inertia e not fixing K, is `log_div_idx_le_neg_log_norm_sub`, and the bound localDiff(K, e) = 0 or localDiff(K, e) ≥ (log p)/2 is `localDiff_eq_zero_or_log_div_two_le`"), in the Conventions bullet on formal statements and in the module docstring. Both are true as typed and need each of their hypotheses (table below); they are the library's cost_lb and diff_lb, opened in SF/Pad/Contact.lean. Neither is padding: the first is not a library lemma, and the second needs both Dedekind's bound 𝔭^(e−1) | 𝔇 and the unramified criterion.
- **Pass b, C02 (comparison with SmallRamificationAndAbelianVarietyBaseCases §1.1): repaired.** The Scope bullet (line 261) lists "the normalized different d(E) with its tower value, its vanishing exactly for unramified E, its invariance under unramified extension and its tame value 1 − 1/e, and, for a Galois number field, the local-to-global formula". §1.1 on main has each of the five (its property list and the paragraph after its Checks).
- **Pass b, C03 (the Eisenstein generator is in the proof of §4a.3): repaired.** The route of 1.2(b′)(i) (line 170) now cites "Serre1979, Ch. I §6, Proposition 18; Tau Ceti's `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal` with the polynomial X, the residue extension being trivial; the proof of RamificationOfCompleteDiscretelyValuedFields §4a.3 uses the same"; §4a.3 is gone from the needs line of 1.2 and from the Dependencies, and the contract (line 285) says it "is compared in 1.2(b′)(i) and not used". The pinned declaration has the hypotheses `hres` (the residue of β generates the residue extension) and `hgen` (a polynomial in β generates the maximal ideal), both met by a uniformiser of a totally ramified extension, Galois or not; nothing else in 1.2 uses the statement of §4a.3, so the edge was rightly dropped.
- **Pass b, N02 ("the two outer bounds" in the unit): repaired.** The proof of (iii) ends "Over nonarchimedean local fields the first two bounds are Tau Ceti's `TauCeti.ramificationIndex_sub_one_le_differentExponent` and `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` for `F′/F` divided by `e(F′/K)`". On ℚ_2(√2) ⊆ ℚ_2(ζ_8): 1 ≤ 2 ≤ 1 + 4, divided by 4.

No repair introduced an error: the sentences added or changed were each recomputed (rows marked "round 1 repair" in the table below).

## New findings

None.

## N01 — Five sentences say that this roadmap "adds" the section on normalized differents, which reads as a past act once the section stands in its supplier

Beside the needs lines of 1.2 and 1.3, the Summary's third paragraph ("receives a section"), the Conventions bullet on citations, the Scope bullet on RamificationOfCompleteDiscretelyValuedFields and its supplier contract (lines 14, 40, 259 and 285) describe §4a.4 as a section this roadmap adds. The repair report's list for the port names only the needs lines and one Conventions sentence; these four would be reworded with them, to cite RamificationOfCompleteDiscretelyValuedFields §4a.4 as any other supplier section.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes: n_K, R_K = log abs(d_K)/n_K | |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes, open head | yes: Unram, diffLog | |
| 1.1 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4 through the Dependencies) | yes, accepted design on the board | yes: 1.1(d)–(e), 1.2(a)–(c), 2.3(a), 2.4(a)–(b) | not on main, no open pull request |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes: (c) integral weak approximation; (d′) an element of valuation 1 at every prime above p | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes, main | yes: H_i = H ∩ G_i, the criterion G_0 ≤ H, the maximal unramified subextension, monogenicity, the lower index at a generator, Hilbert's formula | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the added §4a.4) | the unit of this package; Layer 4a on main ends at 4a.3 and the supplier names no 4a.4 | yes: (i)–(vi) cover (a)–(h) | settled for the port (round 1) |
| 1.2 | PadicPeriodRings §0.5 | yes, main | yes: residue-trivial automorphisms of an algebraic closure are Gal(K̄/K^un) | |
| 1.2 | PadicPeriodRings §1.1 | yes, main | yes: unique isometric extension of Galois automorphisms to the completion | |
| 1.2 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 3.9 through the Dependencies) | yes, accepted design | yes: 2.3(c), (e); 2.4(b) the surjection onto the inertia group of ℚ_p; the Remark of 2.4; 3.5(e) the count n_𝔭 = e_𝔭 f_𝔭; 3.8(b) statement 7 (for Galois K) and 3.8(c); 3.9(a)–(b) | |
| 1.3 | PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the added §4a.4) | the unit | yes: (i)–(iv) | |
| 1.3 | PadicPeriodRings §0.5 | yes, main | yes | |
| 1.3 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4, 3.8 through the Dependencies) | yes, accepted design | yes: 3.8(c) R_K = Σ_(p∈s) diffLog(K, p) | |
| 4a.4 (unit) | 3a.1 of its own roadmap | yes, main | yes: each item its needs line names | monogenicity of a non-Galois integer ring is the pinned `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`, which the needs line names |

Comparisons outside the needs lines, opened again: SmallRamificationAndAbelianVarietyBaseCases §1.1 (the five items of the Scope bullet); PadicExtensionFamilies §2.3 (its proof has e(M/E)·d(E/K) = Σ(#G_t − #(G_t ∩ H_E)) over local fields); RamificationOfCompleteDiscretelyValuedFields §4a.3 (statement: completed unramified base change; the Eisenstein generator in its proof); TateShafarevichFiniteness on main (finiteness from a named period bound, as the Summary says).

The unit: placed after 4a.3, the last unit of Layer 4a, in its form (a `###` heading, the source line in the supplier's link form, *Proof.*, *Needs:*, **Checks.**); id 4a.4 is the next free one; stated for every complete discretely valued base with perfect residue field, not for ℚ_p; no record line, no gap wording; its Serre locators are those this README gives. Not already stated: the pinned Tau Ceti has (i)–(iii) over nonarchimedean local fields and the subgroup formula at a prime of a Galois extension of number fields; no roadmap, Mathlib or Tau Ceti states (iv) over this base, the compositum inequality, (v), or (vi) for two nested subgroups (the pinned displacement theorem is the case of one subgroup, for any finite group acting faithfully with the given invariants).

## Declarations and targets, with the values computed

Units of log 2 unless said; ζ = ζ_8. No `variable` block is used in the Lean file, so every binder is in each signature; the elaborated types supplied were compared one by one.

| statement | context (Lean) | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- | --- |
| `numberField` | `(K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]` | ℚ(i) | characteristic 0 and finite degree are inferred | holds | none |
| `ur`, `inertia` | `(p) [Fact p.Prime] (e : ℂ ≃+* ℂ_[p])` | p = 2: ζ_3, i; m = 0 | ζ_3 in, i out; 2 ∣ 0 excludes m = 0 | as README and as the library's ur, inertia | none |
| `stab`, `idx` | subgroup of `inertia p e`; its index | ℚ; ℚ(i) at 2, 3, 5; ℚ(ζ) at 2 | 1; 2, 1, 1; 4 | finite, ≥ 1, so `p ^ (-(idx)⁻¹)` has no junk value | none |
| `contact` | `{K} [Field K] [NumberField K]`, supremum over `𝓞 K` | ℚ(i) at 2, 3; v = w | sup 1/2 → 1; sup 1 → 0; sup 0 → −log 0 = 0 | the set is bounded by 1; sign pinned | none |
| `localDiffAt`, `localDiff` | multiplicity of the prime of v in `differentIdeal ℤ (𝓞 K)` over `ramificationIdx ℤ` | ℚ; ℚ(i), ℚ(√2), ℚ(ζ) at 2; ℚ(√3) at 3; cubic of disc −23 at 23 | 0; 2/2, 3/2, 8/4; (1/2)·log 3; 0 and (1/2)·log 23 | equals d(K_v)·log p; at the pin `Ideal.ramificationIdx` is the length of S_q/pS_q, which is e_𝔭 here | none |
| law 1 | `∃ x ∈ K` | ℚ at p; ℚ(i) at 2 | 1/p at p; 2^(−1/2) at 1 + i | holds | none |
| law 2 | `IsAlgebraic ℚ_[p] (e x)` | g conjugation on ℚ(i) at 2, x = i; at p = 3, a Frobenius lift ζ ↦ ζ³ (not in inertia) | abs(2i) = 1/2 < 1; ζ³ − ζ = ζ(i − 1), a 3-adic unit, so the difference has absolute value 1 | holds; g ∈ inertia is needed | none |
| law 4 | hypothesis on `inertia` only | (ℚ(i), ℚ(√−5)) at 2; (ℚ(ζ), ℚ(√2)) | 1 ≤ 1; 3/2 ≤ 2 | holds without inclusion | none |
| law 5 | `inertia p e ≤ K.fixingSubgroup` | ℚ(√−3) at 2; ℚ(i) at 2 | 0, fixed; 1, moved | both directions | none |
| law 6 | `K ⊔ L` | ℚ(i), ℚ(√2); K = L | 2 ≤ 1 + 3/2; d ≤ 2d | holds | none |
| law 7 | `d : ℕ` | ℚ(√2) ⊆ ℚ(ζ), d = 2; d = 0 | 2 ≤ 3/2 + 1 + 1; hypothesis false | holds | none |
| law 8 | `(g : ℂ ≃+* ℂ).trans e` is e∘g | g(2^(1/3)) = ζ_3·2^(1/3) | e(g(K)) on both sides | direction right; library has the same | none |
| law 9 | `IsGalois ℚ K →` | ℚ(ζ) at 2; cubic at 23 | 2·log 2 = (log 256)/4; 0 and 1.5677 against 1.0452 (natural logarithms) | holds; fails without Galois | none |
| law 10, `neg_log_norm_discr_eq_sum_localDiffAt` | `(discr K : ℤ)` cast to `ℂ_[p]` | cubic at 23; ℚ(i) at 2, 3; ℚ(ζ) at 2 | log 23 = 0 + 2·(log 23)/2; 2 = 1 + 1; 0 = 0; 8 = 4·2 | holds | none |
| law 11 | `rootDiscr ↥(K ⊔ L)` | ℚ(i), ℚ(√2); ℚ(i), ℚ(√5) | 2 < 5/2; (log 400)/4 = (log 4)/2 + (log 5)/2 | holds, equality possible | none |
| law 12 | `(∀ q ∈ S, q.Prime)`, `c : ℕ → ℝ` | (ℚ, ℚ(i)), S = {2}, c = log 2; S = {2, 3}, c(3) = −1 | 1 ≤ 0 + 1; hypothesis 0 ≤ −1 false | holds; averaging keeps c(q) at unramified q ∈ S | none |
| law 13 | `K.map g` | g conjugation | equal discriminants; the pinned `RingEquiv.rootDiscr_eq` | holds | none |
| `localDiff_eq_finsum_cost` | `a.out`, `finsum` over `inertia p e ⧸ stab p K e` | ℚ(ζ), x = ζ − 1; ℚ(√3) at 3; ℚ(i) at 5 | 0 + 1/2 + 1 + 1/2 = 2 (ζ³ − ζ = ζ(i − 1), ζ⁵ − ζ = −2ζ, ζ⁷ − ζ = −ζ(1 + i)); 0 + (log 3)/2; one term −log 0 | holds; the trivial coset's representative fixes K | none |
| `log_div_idx_le_neg_log_norm_sub` (round 1 repair) | `hx`, `hg`, `hgK` | ℚ(i) at 2; ℚ(√3) at 3; without `hx`: x = 2; without `hg`: ℚ(i) at 5, x = 2 + i | 1/2 ≤ 1; equality (log 3)/2; 0 < 1/2 fails; abs(2i)_5 = 1 gives 0 < log 5, fails | holds; each hypothesis needed | none |
| `localDiff_eq_zero_or_log_div_two_le` (round 1 repair) | | ℚ(√−3) at 2; ℚ(√3) at 3; cubic at 23 | 0; equality (log 3)/2; 0 and (log 23)/2 | holds; "≥ log p" would fail at ℚ(√3) | none |
| `idx_eq_ramificationIdx` | ℕ = ℕ | ℚ(i) at 2, 3, 5 | 2, 1, 1 | holds | none |
| `localDiffAt_eq_sum_contact` | sum over all `K →+* ℂ_[p]` | ℚ(i) at 2, 3; cubic at 23 over 𝔭₂ | 1 = 0 + 1; 0 = 0 + 0; (log 23)/2 = 0 + 0 + (log 23)/2 | holds; off the orbit some integer is moved by a unit | none |
| `localDiff_le_add_log_sub_log_norm_relIndex` | `(stab p L e).relIndex (stab p K e)` = [stab K : stab L] | (ℚ, ℚ(i)); (ℚ(√2), ℚ(ζ)); (ℚ(i), ℚ(√−5)) | 1 ≤ 0 + 1 + 1; 2 ≤ 3/2 + 1 + 1; 1 ≤ 1 + 1 − 0 | holds | none |
| `exists_lastBreak` | `K' ≤ L`, `g ∉ K'.fixingSubgroup` | ℚ(ζ), g = σ_5 | 2 ≤ 2·(3/2) for ℚ(√2), ℚ(√−2) | holds; g ∈ inertia needed (ℚ_2(i, ζ_3), a Frobenius lift: 1 ≤ 0) | none |
| 1.1(c) | | ℚ(ζ) at 2 | 2 ≤ 1 + 2 | follows from laws 3, 4, 5, 7, 8, 10, 12 as written | none |
| 1.2(c), (d) | | ℚ(√2) ⊆ ℚ(ζ) | r = 2, 2·2 = 4; over a: σ_3, σ_5 (both send √2 = ζ + ζ⁷ to −√2), 1/2 + 1 = 3/2 = −log abs(2√2); over 1: σ_7, 1/2 | holds | none |
| 1.2(e), F′ | | same; ℚ ⊆ ℚ(i) | abs(ζ − ζ⁷) = 2^(−1/2) ≥ 1/4; 1/2 ≥ 1/4 | holds | none |
| 1.2(e′) | | ℚ(ζ), ℚ(i) at 2 | idx divides the degree; 2 ≤ 1 + 2; 1 ≤ 1 + 1 | holds; matches statement 7 of the base's 3.8(b) | none |
| 1.2(f), (g), (b′)(ii) | | cubic at 23 | mean (log 23)/3 = diffLog | holds | none |
| 1.2(i)–(l) | | ℚ(i) at 2: x = 1 + i, x = 2, x = ζ_3(1 + i) | distinct conjugates; equal conjugates below the radius; cost log 2 from abs(2iζ_3) | holds; (k): p·rad^(idx−1) = p^(1/idx) > 1 | none |
| route of 1.2(a), clusters | | f with f∘e = w on K | f is the identity on the residue field of K_e, so fixes its prime-to-p roots of unity (Teichmüller lifts), hence K₀ | sound | none |
| route of 1.2(c)–(e) | | N ⊇ L_e·U | G = G_0·H because the fixed field of G_0·H is unramified inside L_e·U, hence U | sound | none |
| Check 1.1, law 4 (round 1 repair) | ℤ_2[√3] | | δ = 2, e = 2, d = 1 on both sides | holds | none |
| Scope bullet on SmallRamificationAndAbelianVarietyBaseCases §1.1 (round 1 repair) | | ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ); ℚ_3(√3) | 3/2 + 2/4 = 2; 1/2 ≤ ν ≤ 1/2 | the clauses named match | none |
| unit (i) | | the same tower | 8 = 2 + 2·3; 2/4 + 3/2 = 2; by e(F′/F): 5/2 | holds; the wrong normalisation fails | none |
| unit (iii) | | r = 2 over ℚ_2(√2); equal characteristic, p ∣ r | 1/4 ≤ 1/2 ≤ 5/4; leading term 0, others ≥ r > r − 1, upper bound ∞ | holds | none |
| unit (iv) | | U = {1, 7}, {1, 5} in (ℤ/8)^× | (2 + 2 + 1 + 1)/4 = 3/2; (2 + 2 + 0 + 0)/4 = 1; 2 ≤ 5/2 | holds | none |
| unit (v) | | j = 3, g = 5 | 2 ≤ 2·(3/2) | holds | none |
| unit (vi) | | U = 1, U′ = {1, 7}, σ = 5 | 6 = 4 + 2 | holds; the pinned theorem sums the lower index over one coset of the acting group | none |
| Relation to the manuscript | | Definition 2.7 | n_w = [H_w : ℚ_q]/N_H, so δ(H) is (b′)(ii) summed over q | as stated | none |

## Verified sound

- Declarations read: 18 (1 instance, 7 definitions, the structure `Pads` with 13 fields, 9 theorems), each against its elaborated type and its README statement. No `set_option`, no sorry'd data, `theorem` throughout, four module imports, one module docstring.
- Headline theorems (the contact formula with its two bounds; idx = e_𝔭 and the contact sum; the sharp extension bound; the sum formula; the last break; the class and 1.3): all stated, none through a stand-in. The pin has the completion of a number field at a prime as a finite extension of ℚ_p only as data to be activated locally, so writing `localDiffAt` through v_𝔭(𝔇_K)/e_𝔭 is a definition on native carriers, and the docstring says which identification it rests on. No padding among the nine theorems.
- Targets read: 1.1(a) laws 1–13 and (c) with its route; 1.2 Notation, (a)–(l), (b′), (e′), the route clause by clause and the Remark; 1.3 with its route law by law; the unit (i)–(vi) with its proofs. No unowned input; no cycle (1.1 needs no section; 1.2 needs suppliers only; 1.3 needs 1.1 and 1.2).
- Checks tested: 29 (6 in 1.1, 9 in 1.2, 3 in 1.3, 5 conventions witnesses, 6 in the unit), all recomputed, none false, none vacuous.
- Locators verified: OAI26TSF Definition 2.3 (printed p. 18, OAI26TSF line 853), Definition 2.7 (p. 20, line 971), the bound 1 + v_q(e) (p. 20, line 987), the subgroup formula and composita (pp. 20–21, lines 989–1006), the factor two and the last upper break (p. 21, lines 1007–1013); running heads of pp. 18, 20 and 21 read. OAI26lib: every declaration named in the Locators of 1.1, 1.2 and 1.3 was opened in API, Defs, Global, Orbit, Radius, North, Expansion, Contact, Fiber, Relative, Extension, Join, Discr and RC/Place/Wild (the thirteen fields of class Pads in the README's order, the eleven consequences, the thirteen lemmas of the closed term pads, and the lemmas of (a)–(l)); Columns and Det were found as files of the route.
- Pinned declarations opened: 24 of Tau Ceti and 9 of Mathlib named by the README and the unit, all present with the stated content and in the files named; `Ideal.ramificationIdx`, `RingHom.padicPrime` and `NumberField.rootDiscr` read in full, since the Lean definitions rest on them.
- Sibling citations checked: the 16 rows above and four comparisons. Ownership: a search of the open roadmaps and of main for the class of laws, local differents through embeddings, and subadditivity of normalized differents or of root discriminants finds no other owner; the pinned Tau Ceti has the compositum of root discriminants only for coprime discriminants with one field Galois, and no sum formula over p-adic embeddings.
- Policy: the pull request changes only the package folder (README, Suggested.lean, additions, metadata, sources manifest, two reports); no pull-request number, process word or machine path in the README, the Lean file or the unit; every target has a locator.
- Dependency check, as printed: `depcheck: 174 roadmaps, 1014 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Section check, as printed: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)` and `sections: 0 finding(s) against a3f4a5780503 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Beyond the filed text, all reviewed above: the Lean file; the Checks and conventions witnesses; the third bullet of the Relation to the manuscript (the subgroup formula, read at OAI26TSF pp. 20–21); the Serre locators (uncertified); the comparison with the pinned root-discriminant lemmas.

Filed text: 31 sections compared (board issue 42587: scope, statuses, owned elsewhere, notation; §1(a) laws 1–13, (b), (c), route, needs with the addition (A2)(i)–(vi) and its routes, status; §2 opening, (a)–(l), route, remark, needs, sources, check, status; §3; the end goal); departures: none. Carried by following the board's placement: (A2) as RamificationOfCompleteDiscretelyValuedFields §4a.4 (filed at §3a.1; its perfect-residue setting is that of Layer 4a), (A1) at LocalDifferentsThroughEmbeddings §3.5(e) (filed at Part I §6), §1(b) as 1.3. The filed needs of §1 and §2 name each other; the roadmap keeps one direction, deriving 1.2(e′) from 1.2(b) and (g), with the statement unchanged.

## Not verifiable

- Serre1979 (I §6 Proposition 18; III §4; III §6 Proposition 13; IV §1 Propositions 2 and 4): uncertified, text not held. The unit proves (i)–(vi) from §3a.1 and pinned declarations, so no statement rests on the book alone.
- LocalDifferentsThroughEmbeddings: read in its accepted design on the board. It has no package and is on neither main nor an open pull request, so its section ids are the design's and its Lean file does not exist; a clash of fully qualified names cannot be checked yet.
- OAI26lib SF/Pad/Columns.lean and SF/Pad/Det.lean: cited as files of the route to the sum formula; their lemmas were not compared with the one-sentence description in the Remark of 1.2.
- No Lean was run in this pass; elaboration rests on the elaborated signatures supplied, which report no error in the file itself.

## Source issues

- none

## For the human reviewers

- Licence: `Pads` in `Suggested.lean` has the thirteen fields of class Pads of openai/math, lean/OAI/NumberTheory/ShaFiniteness/Pad/API.lean, in the same order, several under the same names; that repository is Apache-2.0 with an unfilled copyright line.
- Not tested: Serre, *Local Fields*, was not read (paywalled, settled as uncertified); wording and locators were not compared with it.
- The base roadmap LocalDifferentsThroughEmbeddings is an accepted design without a package; this package cites the design's section ids, and its needs lines take their signed ids at the port.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "030aaea251c299f5e026f8fe3c598238828f48fd", "job": "RT-LocalDifferentsThroughEmbeddingsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
