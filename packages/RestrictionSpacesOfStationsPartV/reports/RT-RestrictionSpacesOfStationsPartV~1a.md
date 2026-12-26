<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8083045995 -->
Red team round 1 pass a (claude) of 9720dc0

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (the seven items of the Provenance with OAI26TSF and OAI26BSD at their locators, and the statements of 0.22 and 1.6 with the declarations of OAI26lib R/Engine/Volume.lean), none shared beyond 5 consecutive words; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 comparison lines of the Provenance); contents compared with the folder tree of OAI26lib as the Locators name it (Engine, Deck, Dock, Lens, Compass, Probe, Local): independent, since Layer 1 draws on Engine, Deck, Probe and Basin, Layer 2 on Engine/Rod, Deck and Basin, Layer 4 on Lens and Compass, and Layer 0 has no counterpart; the order of the layers is forced by the needs lines (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 3.14 needs 3.13; 4.19 needs 3.14 and 4.18; 4.20 needs 3.16). Only one of the library's files is in the worker's cache; the other files' declarations could not be set beside the text (see Not verifiable and the last section).

**Research link:** The lands, volumes and berths are the formal library's form of the local length and lattice options of OpenAI 2026 (OAI26TSF Definitions 16.5 and 16.9; OAI26BSD Definition 3.33), which that collection's assemblies use toward the zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and Provenance and on the manuscripts at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: Layers 1–4 are carried by openai/math (lean/OAI, commit 25d68c0, unrefereed; read in the cache). Field: mathematics. Layer 0 follows from pinned Mathlib lemmas.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary says the volume sums lengths with the weight b(1/a − 1/b) of the cell, but 1.6 weights a length by (1/a − 1/b)/([k:ℚ]·area)

   A reader who takes the Summary's sentence as the definition gets a different function of the lands from the one every later statement is about. In the second paragraph of the Summary (line 5): "the *volume* of two lands sums their lengths with the weight b(1/a − 1/b) of the cell [a, b]". By 1.3(a), b_i·(1/a_i − 1/b_i) = e^δ − 1 = err is the same for every cell; it is the weight the measure gives a chip, and it multiplies the *density* len_c/(freq_c·area), not the length. The definition in 1.6 (line 296) is vol(X, Y) = Σ_(v,i) (1/a_i − 1/b_i)·len_(v,i)(X, Y)/([k:ℚ]·area), so the weight on a length is 1/a_i − 1/b_i up to the constant 1/([k:ℚ]·area), and it depends on the cell. At p = 2 and N = 10 (the mesh of the Checks): b_i(1/a_i − 1/b_i) = 0.071773 at every cell, while 1/a_i − 1/b_i = 1 − 2^(−0.1) ≈ 0.066967 at the cell 0 and 2^(−0.9) − 1/2 ≈ 0.035887 at the cell 9; the two weightings differ by the factor b_i, which runs from 1.0718 to 2. The cell-dependent weight is the one the later results use: the slope ν_s = s.t·(1/s.a − 1/s.b) of 3.12(c), 3.13(d) and 4.19(e) comes from Σ_(i active) p^(−lap)·(1/a_i − 1/b_i) ≈ 1/s.a − 1/s.b (3.12(b)), a sum of the weights 1/a_i − 1/b_i. Smallest repair, in that sentence only: "the *volume* of two lands sums their lengths with the weight 1/a − 1/b of the cell [a, b], divided by [k:ℚ]·area" (checked on the instance: at the cells 0 and 9 above this gives 0.066967 and 0.035887 times len/([k:ℚ]·area), which is the formula of 1.6).

**Summary.** One finding (P2): the Summary's description of the volume gives the lengths the wrong weight. Every numbered statement, every Check and every Lean signature I recomputed is true as stated. Four small corrections and two format notes, none blocking.

Source independence: 9 passages compared with 3 sources (the seven items of the Provenance with OAI26TSF and OAI26BSD at their locators, and the statements of 0.22 and 1.6 with the declarations of OAI26lib R/Engine/Volume.lean), none shared beyond 5 consecutive words; largest share OAI26lib, 22 of 22 Locators lines (the manuscripts carry the 7 comparison lines of the Provenance); contents compared with the folder tree of OAI26lib as the Locators name it (Engine, Deck, Dock, Lens, Compass, Probe, Local): independent, since Layer 1 draws on Engine, Deck, Probe and Basin, Layer 2 on Engine/Rod, Deck and Basin, Layer 4 on Lens and Compass, and Layer 0 has no counterpart; the order of the layers is forced by the needs lines (1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 3.14 needs 3.13; 4.19 needs 3.14 and 4.18; 4.20 needs 3.16). Only one of the library's files is in the worker's cache; the other files' declarations could not be set beside the text (see Not verifiable and the last section).

Research link: The lands, volumes and berths are the formal library's form of the local length and lattice options of OpenAI 2026 (OAI26TSF Definitions 16.5 and 16.9; OAI26BSD Definition 3.33), which that collection's assemblies use toward the zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and Provenance and on the manuscripts at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: Layers 1–4 are carried by openai/math (lean/OAI, commit 25d68c0, unrefereed; read in the cache). Field: mathematics. Layer 0 follows from pinned Mathlib lemmas.

## C01 — `weightedLength_comap_eq_map` is Mathlib's `AddSubgroup.relIndex_comap` applied to each summand

In `Suggested.lean` (the theorem of README 0.22(e)), after unfolding `weightedLength` the two sums agree term by term as soon as (comap r_c Y_c).relIndex X_c = Y_c.relIndex (map r_c X_c), which is the pinned `AddSubgroup.relIndex_comap` (Mathlib/GroupTheory/Index.lean, the additive form of `Subgroup.relIndex_comap`: relIndex (comap f H) K = relIndex H (map f K)), with no hypothesis and no case on infinite indices. The README's route for (e) says the same in one line. As an acceptance test it asks an implementer for nothing beyond that lemma. Delete it from `Suggested.lean`; README 0.22(e) keeps the statement, and the lists of stated declarations in the Conventions ("Formal statements") and in the module docstring lose its name.

## C02 — The Lean file calls 0.23 a headline theorem, but the Summary's list of headline theorems does not have it, and its statement is about bare reals

The module docstring and the Conventions say the file "states the roadmap's headline theorems", and it states `telescoping_geometricMesh`. The Summary lists four headlines (weighted lengths, the floor, clearing exponents and depths, the node of a pairing); 0.23 is not among them, and the README introduces it as a tool of which 1.3(b) is an instance. Its Lean statement has only free reals δ, α, β, e and a free function f, and no object the roadmap defines. The statement is true (see the table below). Would the author either remove it from `Suggested.lean`, the README keeping 0.23 as a target, or name it in the Summary's list so that the file and the README agree on what the headlines are? The same holds, more weakly, for `weightedDebt_add`, which the Summary's bullet on weighted lengths does not mention.

## C03 — The Conventions attribute the condition b ≤ 2a on a band to PressureLawsAndTaggedPackets, whose bands are only 0 < a < b

In "Slots and their numbers" (line 43): "A stamp has a band (a, b) with 0 < a < b ≤ 2a (PressureLawsAndTaggedPackets, Conventions)". At its open head, the Conventions of PressureLawsAndTaggedPackets define a band as a pair with 0 < a < b and nothing more; b ≤ 2a is a condition of a stamp in RestrictionSpacesOfStations §1.6 ("A *stamp* is a band (a, b) with a thickness t > 0 and b ≤ 2a"). The supplier contracts at the end of the README have it right (bands 0 < a < b from the one, b ≤ 2a from the other). Move the parenthesis after "band (a, b)" and let b ≤ 2a stand with the citation of RestrictionSpacesOfStations §1.6 that closes the sentence. Nothing depends on it: 1.3 assumes β ≤ p·α separately, and 3.10 uses s.b ≤ 2·s.a for stamps.

## C04 — The Locators of 0.22 say the library's volume laws are "stated there at an atlas"; in the library they are stated at a station

In the Locators line of 0.22 (line 89): "R/Engine/Volume.lean (vol_add, vol_inf, vol_sup, vol_zero, Link.mono, vol_trim, stated there at an atlas)". In that file the six lemmas are about `z.vol` for station parameters z, under the instance argument PrismAPI, on lands `z.Land p I` (OAI26lib line 32–34, 44, 56, 64, 73, 82, 116); only the definition `Atlas.Link` is at an atlas (line 26). The next sentence of the same Locators line says "only for lands of a station", which is right. Write "stated there at a station".

## N01 Two Checks use supplier sections that the section's needs line does not list: the Check of 2.7 uses RestrictionSpacesOfStationsPartIV §§2.9(b) and 4.16(d), and the Check of 4.18 uses RestrictionSpacesOfStationsPartIV §§1.2(b) and 1.3(e). Both suppliers are already needed by other sections, so no edge of the merge order is missing; add them to the two needs lines, or mark them as used by the Check only.

## N02 Section 2.9 uses crates_j and Fl (1.2) and K_p (1.1) in its statement, and reaches 1.1 and 1.2 only through 1.6 on its needs line; 3.10 likewise uses O^L of 1.2. Listing 1.1 and 1.2 on those lines would match the rule the other sections follow (3.14 and 4.19 list 1.1).

## Verified sound

**Counts.** Declarations read: 7 of 7 (2 definitions, 5 theorems). README targets read: 22 sections of 22, every clause, every route and every Check, with the Conventions, Provenance, consumers, scope and supplier contracts. Locators verified: 11 into the manuscripts (OAI26TSF §16.1 p. 436, Definitions 16.5 and 16.6, the text after 16.5 and Example 16.7 on p. 439, Definition 16.9 and Theorem 16.10 on p. 441; OAI26BSD Definition 3.33 p. 52, Theorem 3.34 p. 53, Definition 3.81 p. 104 and the inequality after it p. 105, each read against the running head of its page) and 12 declaration names of OAI26lib R/Engine/Volume.lean (Link, vol_nonneg, vol_add, vol_inf, vol_sup, vol_zero, Link.mono, link_ground, link_rect, vol_le, mod_vol, vol_trim; the file has no `sorry`, axiom or `native_decide`). Checks tested: 57 of 57, the numerical ones recomputed and the others re-derived from the statements they cite (values below). Sibling citations checked: 111 items of needs lines (table below), 41 distinct sections. Pinned declarations opened: 29 of Mathlib (the nine relative-index lemmas, `AddSubgroup.Commensurable` and its `equivalence`, the instance `IsModularLattice` on `Submodule R M`, `sup_inf_assoc_of_le`, `Finset.sum_range_sub`, `Submodule.map_inf`, `map_sup`, `comap_inf`, `map_comp`, `comap_comp`, `gc_map_comap`, `mem_sup`, `Submodule.pi`, `IsLocalization.linearMap_compatibleSMul`, `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`) and 2 of Tau Ceti (`TauCeti.Prism`, `TauCeti.MapFiber.Atlas`), all present with the hypotheses the routes use (`relIndex_le_of_le_left` and `relIndex_le_of_le_right` need the larger index nonzero, which 0.22(c) gets from `relIndex_ne_zero_trans` with X.relIndex W = 1).

**The Lean statements against the README.** The elaborated types the worker recorded agree binder for binder with 0.22 and 0.23; no section variable is in play (every binder is in each signature). `(X c).toAddSubgroup.relIndex (Y c).toAddSubgroup` is [Y_c : X_c ∩ Y_c], the README's index. I ran no Lean.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `weightedLength_add`, 0.22(a) | C empty; ℤ: 4ℤ ≤ 2ℤ ≤ ℤ; 0 ≤ 2ℤ ≤ ℤ (not linked); w = −1 | 0 + 0 = 0; log 2 + log 2 = log 4 = 1.386294; 0 + 0.693147 ≠ 0; −log 2 − log 2 = −log 4 | true with ⇄, for every sign of w; false without ⇄ | none |
| `weightedLength_le_of_commensurable`, 0.22(c) | W = 4ℤ, X = 2ℤ, Y = Z = ℤ with w = 1 and w = −1; W = 0 (not linked); W ≰ Z: W = 2ℤ ⊕ ℤ, Z = ℤ ⊕ 2ℤ in ℤ², X = W, Y = Z | 0.693147 ≤ 1.386294; −0.693147 > −1.386294; 0.693147 > 0; log 2 ≤ log 2 | true as stated; w ≥ 0 and ⇄ both needed | none |
| `weightedLength_comap_eq_map`, 0.22(e) | r = 2· on ℤ, X = ℤ, Y = 4ℤ; r = 0, Y = 0, X = ℤ; infinite index: r = id, Y = 0, X = ℤ | log 2 = log 2; [ℤ : ℤ] = 1 = [0 : 0]; 0 = 0 | true, no hypothesis | C01 |
| `weightedDebt_add`, 0.22(f) | ℤ: X = 2ℤ, Y = 3ℤ, Z = ℤ; X = Y = Z; one pair not linked: X = 0, Y = Z = ℤ excluded by hypothesis | debt(2ℤ, 3ℤ) = log[3ℤ : 6ℤ] − log[2ℤ : 6ℤ] = log 2 − log 3 ≈ −0.405465, debt(3ℤ, ℤ) = log 3 ≈ 1.098612, sum log 2 ≈ 0.693147 = debt(2ℤ, ℤ); 0 + 0 = 0 | true | none |
| 0.22(b), (d) | (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ); Y ≤ X | [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; log 2 against log 4; index 1, log 1 = 0 | true; Y ≤ X + E needed | none |
| `telescoping_geometricMesh`, 0.23 | δ = (log 2)/10, (1.05, 1.9), f = log and −1/x; α = β = pt(3); α = β = 1.3; f = −log; e forced ≥ 0 | 0.593064 − 0.554518 = 0.038546 ∈ [0, 0.138629]; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; 0 ∈ [0, 2e] since the increment at z_α − 1 is ≥ 0 and ≤ e; −0.038546 < 0 | true; monotonicity needed; both cases z_β ≥ z_α and z_β < z_α of the route close | C02 |
| 1.1(b), (c), (d) | p = 2, n = 1: N = 2, 3; μ = 1/100, b_i = 3/2, h = 1, 1.001, −1; n = 0 | bound 2.2127; err 0.414214 > 0.367879 ≥ 0.259921; depths 150, 151, 0; 1.5015 ≤ 1.51 ≤ 1.5115; 0 ≤ −1.49 fails; 8·beat·μ ≥ 8·b_i·bn/4 = 2bn·b_i | true; h ≥ 0 and n > 0 needed | none |
| 1.3(a)–(d) | p = 2, N = 10; N = 1 with the band (0.9, 9.5); Fog(3, 3.8) | weight err = 0.071773 at every cell, M = 0.717735 ∈ [0.693147, 0.742897]; 2.356653 − 0.693147 = 1.663506 > 1.386294; cells 6–8 at lap 1, 0.236389 ≤ 0.358867 and 0.215320 ≤ 0.253355 | true; β ≤ p·α needed; uniqueness of laps and the last fog clause re-derived | none |
| 1.4(a)–(c) | counting measure on H = n points, f = 1/H, g = 0; x = y | ∫f = 1, ∫g = 0 with mass not ≼ 1; empty fog, 0 = 0 | true; mass condition needed | none |
| 1.5(b)–(e) | h = −1; r = 8; b = min(h, x − 1/n), b = max(h, 0, x) | pulse 0, height 0 ≉ −1; heights in [2·bar, 2·bar + 8/n²]; heights ≤ x − 1/n + 1/n² ≤ x, resp. ≥ x | true | none |
| 1.6 definition, (f), (h) | sum over embeddings of weight × density; I = L, twin; 0 ≤ C(1, 1)^I ≤ O^I | Σ (1/a_i − 1/b_i)·len/([k:ℚ]·area); multiple·(K_p/n)·(8·beat·tick/(freq·n)); log p·(bar²/log p)·2·bar = 2·bar³, 4·bar³; 0 + positive ≠ 0 | true | R01 (the Summary's sentence, not 1.6) |
| 2.7(b), 2.8, 2.9 | r = U·, X = lat, Y = U²·lat; O in place of lat; x₁ + x₂ on O × 0, 0 × O; W(j, 8) ⊔ U^(4)·W(j, 2); raise; bows (1.05, 1.9), (1.9, 3.8) at p = 2; bar = 1 | both sides (1/a_i − 1/b_i)·μ_c/area; 0 = 0; 0 against O; p^j·O + U^(6β)·O; W(j, 6) ⊓ (Fl ⊔ U^(2)·O) = Fl ⊔ U^(2)·W(j, 4) by the modular law with Fl ≤ W(j, 6); cells 1–8 in both fogs, 3.8 > 2.1; 2 > 1 | true; bow(a, b)·bow(a, b′) = bow(a, min(b, b′)) holds with no condition (take the smaller lap) | none |
| 3.10 | bands (3, 3.8) and (0.55, 0.9) at p = 2, N = 10; t ≤ s unlit by t | pitches 3.24901, 3.48220, 3.73213; cells 2–7 at lap −1, pitches 0.615572 to 0.870551; order 0 divides every cabin (RestrictionSpacesOfStationsPartIV §4.16) | true | none |
| 3.11 | ℚ(i) at 2; ℚ(√−3) at 3; unramified p | diffLog = 2·log 2/2 = log 2, cl = 1, b_full = 3m; (log 3)/2, cl = 1; 0 | true; ceiling needed | none |
| 3.12 | m = 1 at a lit chip; band (3, 3.8); the three Δ formulas from the steps m·n_K·μ, m·n_K·p^(−j)·log p and the gap m²·n_K·p^(−j)·diffLog/2 | height·runs, fare·runs/pitch, (diff/2)·runs²/pitch; ∫alt = 0.061934 against 0.070175, difference 0.008242 ≤ 0.047849 | true | none |
| 3.13 | band (1, 2), t = 1, e = n, p = 2; e = 1; an unstowed mode | ν_s = 1/2, fare·ν_s = 0.346574, dep(canon.twist n) = −res(0.346574) < 0; residue 0; dep = 0 | true; sign pinned by drag ≤ 0 | none |
| 3.14 | p = 3, j = 1, m = 2, n = 10; y = −d and x ↦ −x in (b); the constants of (f) | score = 2·log 3/10 = 0.219722; tax ≤ e_j·x − d and tax ≤ d − e_j·x; 2·bar·s.b + s.t·log p + 2 < bar² | true | none |
| 3.15(a), 3.16 | m = 2, k = 1, d = e_j; m = 1, k = 1; Tax(a, a.twist e, ·) for e of either sign; Tax(a, a.twist 1, 1) | X_j² ∈ (p, U^(e_j)); only d = 0; p^(−e)·p^e = 1; \|1/p\| = p > 1 | true | none |
| 4.17–4.20 | bands (1.05, 1.9), (2.1, 3.8) at p = 2; t.t·n = 5, p^k = 2; bands (1, 2), (3, 6) at p = 3; notch(s, 0); the five clauses of RestrictionSpacesOfStationsPartIV §5.18(c) with e = e_(j+k), f = p^k | laps 0 and 1; j = 3, 5 ≤ 6; ν_t = t.t/6, 0.183102·s.t·t.t; order 1; d + e·m_s ≤ e·m_t, e·p^k = e_j, g = m_s + j and max(m_s − j, 0) | true | none |

**Supplier citations of the needs lines.** The package adds no supplier section and declares no gap; the one statement that belongs elsewhere, 1.4(a), is stated in a section of this roadmap with the sentence saying where it belongs, the owner being a roadmap that is not on main. Where a supplier has an open head I read it there; RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII have no README I can read except their accepted designs on the board, and I read those.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head of the roadmap | yes |  |
| 1.1 | RestrictionSpacesOfStations 1.5 | yes, open head of the roadmap | yes |  |
| 1.1 | RestrictionSpacesOfStations 1.7 | yes, open head of the roadmap | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.1 | yes, open head of the roadmap | yes |  |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.4 | yes, open head of the roadmap | yes |  |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.6 | yes, open head of the roadmap | yes |  |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.9 | yes, open head of the roadmap | yes |  |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes |  |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes, open head of the roadmap | yes |  |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | heading and the uses in 1.2, 2.6 read |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes |  |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | yes, accepted design on the board | yes |  |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | heading and the uses in 1.2, 2.6 read |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes |  |
| 1.6 | RestrictionSpacesOfStations 1.7 | yes, open head of the roadmap | yes |  |
| 1.6 | RestrictionSpacesOfStationsPartIV 1.1 | yes, open head of the roadmap | yes |  |
| 1.6 | RestrictionSpacesOfStationsPartIV 2.9 | yes, open head of the roadmap | yes |  |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.6 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartIV 1.4 | yes, open head of the roadmap | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartIV 4.15 | yes, open head of the roadmap | yes |  |
| 2.9 | RestrictionSpacesOfStations 1.5 | yes, open head of the roadmap | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | yes, accepted design on the board | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartIV 2.9 | yes, open head of the roadmap | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartIV 4.15 | yes, open head of the roadmap | yes |  |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 3.10 | RestrictionSpacesOfStations 1.6 | yes, open head of the roadmap | yes |  |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | yes, accepted design on the board | yes |  |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | yes, accepted design on the board | yes |  |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.15 | yes, open head of the roadmap | yes |  |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.16 | yes, open head of the roadmap | yes |  |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | yes, accepted design on the board | yes |  |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.13 | yes, open head of the roadmap | yes |  |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.14 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStations 1.6 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.1 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.4 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStationsPartIV 3.13 | yes, open head of the roadmap | yes |  |
| 3.12 | RestrictionSpacesOfStationsPartIV 4.16 | yes, open head of the roadmap | yes |  |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | yes, accepted design on the board | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | yes, accepted design on the board | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | yes, accepted design on the board | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head of the roadmap | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.6 | yes, open head of the roadmap | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartIV 1.1 | yes, open head of the roadmap | yes |  |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | heading and Checks read |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | yes, accepted design on the board | yes |  |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes |  |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | yes, accepted design on the board | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head of the roadmap | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartIV 3.14 | yes, open head of the roadmap | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartIV 4.16 | yes, open head of the roadmap | yes |  |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | heading and the uses in 1.2, 2.6 read |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.2 | yes, open head of the roadmap | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.3 | yes, open head of the roadmap | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.5 | yes, open head of the roadmap | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartIV 2.9 | yes, open head of the roadmap | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartIV 4.16 | yes, open head of the roadmap | yes |  |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | yes, accepted design on the board | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes, accepted design on the board | yes | permit and Pairing read; the other operations not |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes, accepted design on the board | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartIII 1.2 | yes, open head of the roadmap | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartIV 4.17 | yes, open head of the roadmap | yes |  |
| 3.16 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | heading and opening clauses of the design read |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | yes, accepted design on the board | yes | permit and Pairing read; the other operations not |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.6 | yes, open head of the roadmap | yes |  |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.7 | yes, open head of the roadmap | yes |  |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.8 | yes, open head of the roadmap | yes |  |
| 4.17 | RestrictionSpacesOfStationsPartIV 5.18 | yes, open head of the roadmap | yes |  |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.7 | yes, open head of the roadmap | yes |  |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.8 | yes, open head of the roadmap | yes |  |
| 4.18 | RestrictionSpacesOfStationsPartIV 5.18 | yes, open head of the roadmap | yes |  |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes, accepted design on the board | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes, accepted design on the board | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes, accepted design on the board | yes | permit and Pairing read; the other operations not |
| 4.19 | RestrictionSpacesOfStationsPartIV 1.3 | yes, open head of the roadmap | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartIV 5.18 | yes, open head of the roadmap | yes |  |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | heading and the uses in 1.2, 2.6 read |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes |  |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head of the roadmap | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes, accepted design on the board | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes, accepted design on the board | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartIV 5.21 | yes, open head of the roadmap | yes |  |

**Other checks.**

- Ownership and duplication: the one-module case of 0.22(a)–(c) and (f), with weight μ/log q, is RestrictionSpacesOfStationsPartIV §1.1(c)–(d); the README says so under Boundaries and in the route of 1.6, and 0.22 is the weighted sum over a family, which that roadmap does not state. Meshes, panes and scanners occur in PressureLawsAndTaggedPacketsPartIV only inside the route of its §3.7 (steps 1 and 2, read there), so 1.1 is their only statement. No declaration of `Suggested.lean` has a name another roadmap's file declares (RestrictionSpacesOfStationsPartIV's file has `relIndex_canonicalLattice_mul`, another statement). Ownership against board packages whose README is not in this checkout (RestrictionSpacesOfStationsPartVI, the InterpolationAtRetainedPlaces parts) was checked against the design of the former only.
- Headlines: the four of the Summary. The first is stated in Lean; the other three are named in the module docstring as not statable, with the missing carriers; no stand-in is stated. No `set_option`, no `lemma`, no sorry'd definition, no process words or machine paths in the README or the Lean file.
- The dependency check: `depcheck: 141 roadmaps, 704 edges, 0 problem(s)`.
- The section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)` and `sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Merge order: every supplier named is earlier than this roadmap (PressureLawsAndTaggedPackets, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII); RestrictionSpacesOfStationsPartVI and InterpolationAtRetainedPlaces appear as consumers only.

Filed text: 21 sections compared (with the Scope, the statuses, the Conventions, "Owned elsewhere" and "Why it matters"); departures: none. Every filed clause of §§1–20 is carried under the minor id of its number with its status; §21 is the Provenance; the end goal of "Why it matters" is the Summary's first paragraph. The filed citation of PressureLawsAndTaggedPacketsPartIV §7(1)–(2) for meshes, panes and scanners is carried as the statement of them in 1.1, that roadmap stating none of them (read at its head); the package's report records it. 0.22, 0.23 and the Checks are additions, true by the table above.

## Not verifiable

- The declaration names of the other 45 library files the Locators lines cite (Engine other than Volume, Deck, Dock, Lens, Compass, Probe, Local, Basin): the worker's cache holds R/Engine/Volume.lean alone for OAI26lib, so the names, and the status "proved in the collection's Lean development" for the sections other than 0.22 and 1.6, were not checked against the text.
- The statements of RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII as they stand in their packages: only their accepted designs are in this checkout. The citations were checked against those.
- What the InterpolationAtRetainedPlaces parts use (the second bullet of "Downstream consumers"): those packages have no README in this checkout.
- How the section check resolves the needs-line citations written without a section sign (`RestrictionSpacesOfStationsPartIV 2.9`): its output names only the two PressureLaws roadmaps as read at their heads. It reports no finding; I could not see from its output whether it read the other six suppliers' sections.
- No Lean was run: C01 rests on reading the definition and the pinned lemma.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 22 of 22 Locators lines; only R/Engine/Volume.lean of it is in the cache, so the wording and the declaration names of the other 45 files were not compared.
- **Licence.** The sources are in openai/math at commit 25d68c0, recorded as Apache-2.0 and machine-written; the README restates the library's definitions under new names and cites its declaration names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9720dc088f129441fe7bc66693f24bbd32a63f07", "job": "RT-RestrictionSpacesOfStationsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
