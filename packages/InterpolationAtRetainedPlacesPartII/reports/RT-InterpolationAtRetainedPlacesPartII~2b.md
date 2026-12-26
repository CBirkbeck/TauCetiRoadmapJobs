<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8100082586 -->
Red team round 2 pass b (claude) of b5d1d34

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (the eight lines of 5.35 and the locator sentence of 4.27 against OAI26TSF and OAI26BSD, and 2.13 against the one file of OAI26lib that is held), none shared beyond one five-word run that the fact forces (OAI26TSF line 19875, against the first line of 5.35); largest share OAI26lib, 35 of 48 locators; contents compared with OAI26lib: its folder listing could not be read (one file is held), and by the README's own locators Layers 3, 4 and 5 correspond to its folders Ambient/Menu, Ambient/Supply and Ambient/Offers, an arrangement that is the filed text's and whose order the needs force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → 4.21 → 4.23 → 4.24 → 4.25 → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); contents compared with OAI26TSF and OAI26BSD: independent (only 5.35 and one sentence of 4.27 cite them).

**Research link:** The four supplies 4.27 are the formal library's form of OAI26TSF Theorem 8.19 (OpenAI, 2026), and the roadmap is the second of five parts toward OAI26TSF Theorem 15.1, which the collection's formal proofs behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness use; this rests on the README's Summary and 5.35 and on OAI26TSF pp. 175 and 399.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection (OAI26lib, with the unrefereed preprints OAI26TSF and OAI26BSD, OpenAI Math Release 2026, venue read from their running heads and the manifest). Field: number theory with nonstandard analysis, mathematics. No author's own source: the three sources name OpenAI.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections (C01–C03) and two format notes (N01, N02), none blocking. Every line of `packages/InterpolationAtRetainedPlacesPartII/README.md` (933 lines, 36 sections) and of `Suggested.lean` (6 declarations) was read again at this head. The one finding and the eight corrections and notes of round 1 are repaired or settled, and no repair introduced an error. The filed text was compared section by section. 220 supplier citations were resolved; 34 of them, all of SimultaneousArithmeticRealization, still have no text to be read against (For the human reviewers).

Source independence: 10 passages compared with 3 sources (the eight lines of 5.35 and the locator sentence of 4.27 against OAI26TSF and OAI26BSD, and 2.13 against the one file of OAI26lib that is held), none shared beyond one five-word run that the fact forces (OAI26TSF line 19875, against the first line of 5.35); largest share OAI26lib, 35 of 48 locators; contents compared with OAI26lib: its folder listing could not be read (one file is held), and by the README's own locators Layers 3, 4 and 5 correspond to its folders Ambient/Menu, Ambient/Supply and Ambient/Offers, an arrangement that is the filed text's and whose order the needs force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → 4.21 → 4.23 → 4.24 → 4.25 → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); contents compared with OAI26TSF and OAI26BSD: independent (only 5.35 and one sentence of 4.27 cite them).

Research link: The four supplies 4.27 are the formal library's form of OAI26TSF Theorem 8.19 (OpenAI, 2026), and the roadmap is the second of five parts toward OAI26TSF Theorem 15.1, which the collection's formal proofs behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness use; this rests on the README's Summary and 5.35 and on OAI26TSF pp. 175 and 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection (OAI26lib, with the unrefereed preprints OAI26TSF and OAI26BSD, OpenAI Math Release 2026, venue read from their running heads and the manifest). Field: number theory with nonstandard analysis, mathematics. No author's own source: the three sources name OpenAI.

## The findings and remarks of round 1 at this head

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| Pass a, F01 (P2): SimultaneousArithmeticRealization, of which eleven sections are cited, has no accepted text and no place in the merge order | settled as not actionable in this package; not raised again | The reason given holds: the filed text cites that roadmap by section (the filed text, Scope and "Owned elsewhere" paragraphs, board issue 41809), so the package may neither restate its objects nor re-point the citations, and the placing of that roadmap is not a change this folder can make. The state is unchanged: no line of the merge order names it, and its board folder holds a filed text and reviews but no design. Recorded for the human reviewers. |
| Pass a, C01: "every definition of Layers 3 and 4" overlooked Choreography | repaired | Conventions, WAPI bullet (line 55): "Score, Booking, OffBook and every other definition of Layers 3 and 4 are WAPI-free", after "the choreography of 2.13, 2.15 and 3.19(c) … are defined under WAPI". See N01 below for a wording point left in the contract entry. |
| Pass a, C02 and pass b, C02: the Check "ℚ" of 1.2 evaluated a scenery at an empty set of primes | repaired | Line 120: "For Π = ∅ in (c), there are no places and both counts are 0; the set primes of a scenery is never empty, as it contains q (a)." Computed: 0·[K : ℚ] = 0. |
| Pass a, C03: 3.16(a) and the twist of InterpolationAtRetainedPlaces §3.14 | repaired | Line 377: "With one input and d a positive integer, form(A, d, σ) is the twist and a common denominator is Denom of InterpolationAtRetainedPlaces §3.14". Read in that roadmap's design: Denom(A, d) asks d ∈ ℕ, d > 0 and every d·A(σ) integral; twist(A, d, σ)(p₁, p₂) = d·p₂ − act(d·A(σ))(p₁). At ℚ, A = (1/2), d = 2, (2; 1): both give 2·1 − 2 = 0. |
| Pass a, N01: ids of ObstructionToMixingPartIII on the needs lines | repaired | Lines 149, 263, 285, 318 carry `ObstructionToMixingPartIII §6.21`, `§6.20`, `§6.20`, `§§6.20 and 6.21`; both sections exist at that roadmap's open head and state N0 = n^128 with n = 2^(Qbits_K/2^20), env(L), Large, the veto and the goal. |
| Pass a, N02: tix at n = 0 and 1 | repaired | Line 62: "as values of the formula, it is 1 at n = 0 and 1/4 at n = 1. These are not the tix of a flyer"; line 448 restates the Example at n = 10^6: (10^6 + 1)^(−2) = 1/(10^12 + 2·10^6 + 1) < 10^(−12). |
| Pass a, N03: the pages of OAI26BSD Definition 3.29 | repaired | "pp. 50–51" in 5.35, in References and in the manifest. OAI26BSD line 2451 (the definition opens, p. 50) and lines 2458–2473 (the cited clauses, p. 51 by its running head). |
| Pass b, C01: the bound ht_k + rebate ≤ ht_x of 4.24(vi) | repaired | Line 553: "the kernel clause of PressureLawsAndTaggedPackets §2.3, satisfied by the reveal (k, r) of PressureLawsAndTaggedPacketsPartXI §1.2(a), at the ticket 0 and the depths 0, with r ≥ 0 and the monotonicity of tickets of the same section". Read at the open heads: the kernel clause has liquid_k(t) + r + rebate_a(x, f) + wt·Σ d_σ·H_x(f) ≤ liquid_x(σ ↦ t_σ + exact(d_σ, f)); at t = 0, d = 0 and r ≥ 0 this is ht_k + rebate_a(x, f) ≤ liquid_x(exact(0, f)) ≤ ht_x by the monotonicity bullet. The two contract entries (lines 903 and 919) agree. |
| Pass b, N01: needs lines of 5.33 and 5.34 | repaired | Line 756 lists 1.1; line 774 lists 1.1 and 1.8; lines 216, 412 and 792 carry the three further ids the repair added (1.4, 1.3, 5.31). Each needs line agrees with its layer's Dependencies paragraph, and the added edges make no cycle (1.4 → {1.1, 1.2}; 1.3 → {1.2}; 5.31 → {4.27, 5.28–5.30, 5.36}; 5.36 → {3.18, 4.20, 5.28–5.30}). |

The sentence the repair added to the Conventions, that gate(g) is the mark SimultaneousArithmeticRealization §3.12(d) writes table(g), agrees with the filed text of this roadmap (§3(b): "mask, table, win, nil") and could not be read against that roadmap (no text).

## C01 — The route of 5.32 uses an object "dusk" that the README never defines, on an operator U that shares its letter with the scale U of 1.1

A reader of the route of 5.32 (line 732) meets "the inward comparison gives U^dusk·berth(sep) ≤ plain (RestrictionSpacesOfStationsPartV §3.14(f)), with dusk at least rhythm(1)" and cannot tell what dusk is: the word occurs in that sentence alone, apart from the locators (where `dusk` and `dusk_long` are named as declarations of the formal library), and RestrictionSpacesOfStationsPartV does not use it (its §3.14(f) states U^(1)·B_s(a) ≤ B_s(a′) and U^(i′)·B_s(a) ≤ U^(i)·B_s(a′) for i < i′). The U of that sentence is the operator of that roadmap's §3.14, while U in 1.1 and 5.30 is the scale QS_(2·10^8); the Conventions bullet on letters with two meanings does not list it. No statement depends on it. The smallest change: say in the route what dusk is (the pulse, or the index, at which the comparison of §3.14(f) is applied, and why it is at least rhythm(1)), and add U to the bullet on letters with two meanings.

## C02 — The line of 5.35 on OAI26BSD Definition 3.30 reads as if the two-sided hypotheses added the lower bound

In 5.35 (line 787), "OAI26BSD Definition 3.30 (p. 51) adds Δ ≤ C·t·ν·log(2/λ) … and Δ ≥ −μν" attributes both bounds to the two-sided hypotheses. At the locator (OAI26BSD lines 2490–2491) the lower bound Δ ≥ −μν belongs to the one-sided hypotheses, and the two-sided ones add only the upper bound. The comparison states nothing and no target uses it; the identification of the upper bound with coeff·self is right (C·t·ν·log(2/λ) = (K0/10^8)·s.t·ν·hlog(2/ℓ)). The smallest change: "keeps the one-sided bound Δ ≥ −μν and adds Δ ≤ C·t·ν·log(2/λ), here coeff·self …".

## C03 — The needs of 1.5, 1.6 and 1.7 do not name the section that gives internal types and transfer

1.5 defines Runnable on an internal frame with ★J, ★M, ★L; 1.6(b)–(c) are proved by "transfer of (a)"; 1.7(a) is "the transfers of the definitions". The internal types and transfer are HyperfiniteLengthCategories §§2.4 and 2.5 (Conventions, "The universe and the scales"), but the Dependencies paragraph of Layer 1 (line 243) gives 1.5 only HyperfiniteLengthCategoriesPartII and PartV, 1.6 only HyperfiniteLengthCategoriesPartII §4.12, and 1.7 no section of that family; none of the three reaches 1.1 or 1.4, which do list §§2.4 and 2.5. Nothing is unowned and no order changes. Adding "HyperfiniteLengthCategories §§2.4 and 2.5" to the entries of 1.5, 1.6 and 1.7 in that paragraph, and the roadmap's name to the pointer clause of their needs lines, would let a reader find them.

## N01 — The contract entry for SimultaneousArithmeticRealization §4.17 can be read against the Conventions

The Conventions (line 55) say that Score is WAPI-free and that Uniform(K0) is defined under WAPI; the contract entry (line 863) reads "§4.17 (Score(P, K0) and Uniform(K0) under WAPI, its clause (a))", which a reader can take as putting both under WAPI. "§4.17 (Score(P, K0); Uniform(K0), under WAPI; its clause (a))" would remove the doubt.

## N02 — Keeps is defined with five arguments and used with four

In 5.34 (lines 768 and 770), Keeps(f, v, k, e, h) becomes "Keeps(v, look(e, h), e, h)" in the statement; write the advert f in both, or say that it is fixed.

## Questions for the author

- The statements taken from SimultaneousArithmeticRealization (the clauses of a dial and N, n ≥ 10^6 in §2.7; base = n·#D/ρ in §3.12(b); Score giving Laws, Harvest and Packets(P, K0/10^8) in §4.17(a); Uniform over Galois fields with a square root of −1 only) could not be read: that roadmap has no text on main, at an open head or as a design in the board checkout. The 34 rows of the table below that cite it are open for this reason.

## Verified sound

Counts: 6 declarations read; 36 sections (every bold target) read; 11 source locators verified with their printed pages; 32 Checks and 4 convention witnesses recomputed; 220 supplier citations resolved (186 found: 111 at an open head, 74 in a board design, 1 on main; 89 of them with the cited statement read in this round; 34 with no text); 7 library declarations opened at the pins.

**Suggested.lean, declaration by declaration.** The file has no `variable` block, so every binder is in each signature; the elaborated types supplied with the review agree with the signatures written and with the README; one `sorry`, in the theorem; no `set_option`, no sorry'd data, one Mathlib import, `theorem` throughout.

| Declaration | Section and context | Values computed | README side |
| --- | --- | --- | --- |
| `rowSumSize` | Layer 3; `[Field K] [NumberField K] [Fintype m] [Fintype n]`; value in `NNReal` | no rows: sup over the empty set = 0; (1, i) over ℚ(i): 2; the column (1; i): 1 | RestrictionSpacesOfStations §1.20 at its open head: same definition, same value 0 on no rows |
| `logHouse` | Layer 3; number field K | logHouse 0 = log max(1, 0) = 0; logHouse 2 = 0.6931 | §1.1 there; house(d) of 4.22 |
| `rowHt` | as `rowSumSize` | rowHt (1/2) = 0; rowHt (2) = 0.6931 | §1.1 there |
| `Clears` | as above | b = 0 is excluded; over ℚ, b clears (1/2) only for b even, least level log 2 | §1.2 there: the same five conjuncts |
| `commonPrice` | index type unconstrained | empty index: the set of levels is ℝ, `sInf` = 0; finite nonempty: the set is nonempty, upward closed, bounded below by 0 | §1.2 there |
| `finite_setOf_commonPrice_lt` | `[Finite σ] [Fintype ι] [Fintype κ]`, universes free | σ empty, ι empty or κ empty: at most one family; r ≤ 0 with σ nonempty: the empty set; K = ℚ, one-point types, r = 1: b ∈ {±1, ±2}, \|b·a\| ∈ {0, 1, 2}, a ∈ {0, ±1, ±2, ±1/2}, seven families; σ = ℕ would give infinitely many families of price 0 (entries in {0, ±1}), so `Finite σ` is needed and present | 3.19(a), same generality |

The five definitions repeat those of RestrictionSpacesOfStations in this roadmap's namespace, so no fully qualified name is declared twice. Headlines: the premises 2.13, finite menus 3.19(a) with Retail 3.18 and 3.19(b)–(c), the four supplies 4.27, the stock at a playhouse 5.31 with 5.36, 5.32 and 5.34. Only 3.19(a) is statable at the pins; the module docstring names the others with the carriers they lack (internal types and scales, dials, SKUs and items, desks and tags, playhouses), and none of those carriers is in the pinned Mathlib or Tau Ceti. One-tactic probe: the theorem needs the clearing scalar of a family, a finiteness of algebraic integers with bounded conjugates and a quotient argument; nothing is padding.

**Library declarations at the pins.** `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean), `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` (TauCeti/NumberTheory/Height/Absolute.lean, for every field of characteristic 0): present, with the hypotheses the contracts state.

**Adversarial pass** (values computed in this round).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1, order of scales and settings | Qbits_i = 2^(idx^(i+1)), Q_i = 2^(Qbits_i), Ej_j = 2^(Qb^(j+1)), Slack_i = 2^⌊Qb/idx^i⌋, Qb = Qbits_K | Slack_0 = 2^Qb = Q_K = Ej_0; idx^(K+2) > 55·idx^(K+1), so Ej_54 < Q_(K+1) ≤ Q_(7·10^8); Qb/idx^i ≫ k·2^(idx^K), so 1 ≺_(Q_(K−1)) Slack_i | holds | none |
| 1.2(c), its Checks, the convention witness | ℚ(i) at {2, 3}; ℚ; ℚ(∛2); Π = ∅ | 2·2 = 4 places, 2·(1/2) = 1 per prime; prime ideals give 1 + 1 = 2 and weight 1/2; 3·#Π; 0 | holds | none |
| 1.6(a) and Checks | one slot, one row, pad = 2; block(j, k, M) | laneMul(block)(x)(l, e) = [e.1 = j]·Σ_i′ M(e.2, i′)·x(l, k, i′) = poke_j(strut(M)(pick_k x)); poke_1∘pick_1(x_0, x_1) = (0, x_1) | holds | none |
| 1.9, 2.11 logUnit | n = 10; x = 2 | ⌊14.427⌋ = 14, 14·log 2 = 9.704 ∈ [9, 10]; 2^14 = 16384 ≤ e^10 = 22026.5 < 32768; ⌊2.885⌋ = 2, 1.386 ∈ [1, 2]; 3·log 2 = 2.079 > 2 | holds | none |
| 2.10 | N0 = 2^(Qb/2^13), J = N0^6, H = 2^(J^5) | 57/10^5 = 0.00057 ≤ 5/8192 = 0.00061035; 4/8192 = 0.000488 < 0.00057; (2·N0^5)^(17/16) = 2.09·N0^5.3125 ≤ N0^6/2; 10000·N0^30·log 2 ≤ N0^40; 64·Qb^56 ≤ 2^(6Qb/2^13); idx^(2·10^9+1) ≤ 6Qb/2^13 | holds, and the Check on the exponent 5 | none |
| 2.11 | clauses of a dial | N0^(2·10^6) = 2^(2·10^6·Qb/2^13) ≤ 2^(Qb^76); bell^300000 = 2^(300000·Qb^21) ≤ 2^(Qb^76); 1000·N0^40 ≤ 2^(Qb^21); N0^200 ≤ bell^9, so 10^5·d·bell^20 ≤ bell^30; W ∈ [(n − 1)/n·rolls, rolls]; Large(Ej_20) as 20 > 4, and 1 ≺_(Ej_4) Ej_4 fails | holds | none |
| 2.12 | Cloud_i = exp(Slack_i) | Ej_14 = 2^(Qb^15) < exp(2^(Qb/idx^i)); Ej_14·Cloud_(6.4·10^8)² ≤ Cloud_(6.3·10^8); Slack_(6.3·10^8) ≤ 2^(40Qb/2^13) = N0^40 = log(1/s) | holds | none |
| 2.13 | a soundstage over a field that is not Galois; the formal statement | a station field is a Galois number field (RestrictionSpacesOfStations §1.5), so every soundstage has an internally Galois field and the snapshot of a scenery can equal it; OAI26lib lines 23–39 carry the same five fields of Premises and the same hypotheses | holds | none |
| 3.16 Check, Example | ℚ, A = (1/2), d = 2 and d = 1, (2; 1) | 2·1 − act((1))(2) = 0; act((1/2)) = 0 (RestrictionSpacesOfStationsPartII §1.3(a), its Check), so form(A, 1) = y ≠ y − x/2 | holds | none |
| 3.17 | ε < 0; d a common denominator | widths of sku(d) equal the flyer's, so not ≤ flyer + ε; Print(sku(d), 0) with b the band of s | holds | none |
| 3.18 and its Check | (e_u, h_u) = (1, 1), (e_w, h_w) = (0, 0), ask (1, 1/2) | regret u = max(0, 1/2) = 1/2; regret w = max(1, −1/2) = 1; by height alone w is picked, shortfall 1 > 1/2 + tix | holds | none |
| 3.19(a) Check and route | K = ℚ, r = 1; an algebraic integer of degree e with conjugates ≤ e^r | log 3 = 1.0986 > 1; seven families; Mahler measure ≤ e^(r·e), absolute height ≤ e^r; 2^(−k) has house ≤ 1 for every k | holds | none |
| 3.19(b) | ε = 1/4, b = 1; ε = 1/2, x = ∓0.4 | boxes −4, …, 4; ⌊−0.8⌋ = −1, ⌊0.8⌋ = 0; equal boxes give \|x − y\| < ε; log b.a ≤ log s_y.a ≤ log s_x.a + tix | holds | none |
| 4.20 Check; 4.20(iii) with 5.36 | D = Pad × L × Arch K, ρ = pad; a = max(min(e, r/par), 0), b = max(p/rent, h) | base = n·pad·#L·deg/pad = n·rods; a ≤ max(r/par, 0), 0 ≤ a ≤ Ej_55⁴; b − h ∈ [0, tiny], e − a ≤ tiny, so max(e − a, b − h) + tix ≈ 0 | holds | none |
| 4.21(a) and its Check | u < 0; u = 1/2; u ≥ 0 | coordinates 0, entropy 0 ≥ C·Σu; {−1, 0, 1}, log 3 = 1.0986 ≥ 1/2; log(2⌊e^u⌋ + 1) ≥ u | holds | none |
| 4.22 and Checks | kit (1) over ℚ; #J = 2979, 2980; d = 0; ℚ(∛2) | surcharge = log 1 + 0 + 1 = 1; curtain − g − 4 = 8 + log(#J + 1); e^8 = 2980.96 < 2981 = 1 + 2980; logHouse 0 = 0; 1·#I·#L·3 against #I·C·D = 9·#I·#L | holds | none |
| 4.24(i), (iv), (v), (vii) | g = 1; m = 1 | 2 ≤ e^4; 1 + 2/e = 1.736 > e^(1/e) = 1.445; floor ≥ e_x/#I − H_x(output)/#I ≥ C·(Σu + v − bill − 2D·e^(−g)) + gap; W ≥ top + g + 10 ≥ 11 | holds | none |
| 4.25(i) | D²·#L = C·D; m·log p ≤ top | h·#I·C·D·(W − m·log p + 2e^(−g)) + #I·h·m·log p·C·D = h·#I·C·D·(W + 2e^(−g)); W − m·log p ≥ g + 10 | holds | none |
| 4.26 Check | A = 0, u = v = 0 | entropy #J·C·log 3 against C·(2·#J + slush(n, b, 1, 0, surcharge)) | holds | none |
| 4.27(iii), (iv) | g = N, top = n·w; savings save·rent | floor ≥ rods·entry + gap, floor ≤ rods·boxOffice, so gap ≤ rods·(boxOffice − entry); price ≤ rods·due(y) + #primes·depth·rods·(boxOffice − entry) − Σ save·rent | the stated Backed | none |
| 5.28 and its Check | n = Q_(10^9) against Ej_75; n = Ej_74 | 40·Qb/2^13 exponent against log₂(1000·Qb^76); tix < fader^(−100)/2; 2^(−2Qb^75) > 2^(−100·Qb^76) | holds | none |
| 5.29, 5.33 Checks | band (1, 2), thickness 1 | b = 2a; μ = log 2 = 0.693, ν = 1/2; earn = −0.693 at x = y = 0; 1, 2, 1 ≤ master as bar ≥ 2 | holds | none |
| 5.30(a) | t = b/a ∈ (1, 2] | μ_b/ℓ = (t − 1)/(t·log t)/a ∈ [1/b, 1/a]; log(2/ℓ) ≥ log(2/log 2) = 1.06 ≥ 1/2; ℓ·log(2/ℓ) ≤ 2/e; both sides of due(W, d)/n² equal s.t·(w·μ_b + s.t·κ) up to tiny terms | holds | none |
| 5.30(c), (d), (e) | n = 10, s.t = 1/4; slush of InterpolationAtRetainedPlaces §2.9 at (n, s.t, 1, n·y, overhead) | m = 3, 0.3 − 0.25 = 0.05 ∈ [0, 0.1); W = n·w + 3·overhead + hlog(Ej_14 + 1) + fader + 10; overhead + 100·log(4 + overhead + n·y + 2(n·s.t + 1)) = slop; X ≤ (n + 1)·M | holds | none |
| 5.31(iii), (iv), 5.33 | factor 1; card with Handy(A) | fare(y) − s.t·ν·rd/2 = y·ν + coeff·self; #primes·2·bar·(boxOffice − entry)/n tiny; commonPrice ≤ n·master < 2·master·n, so u + rowHt ≤ 3·master·n = n·tab | holds | none |
| 5.32 Check | ℚ(i) | rd = (1/2)·log 4 = log 2 = diff(2) | holds | none |

**Suppliers and order.** Every cited id exists wherever its roadmap has a text (table below); no section cites a roadmap later in the merge order; none of the roadmaps that may not be cited is cited; `additions.json` is empty and the text holds no gap. The roadmaps named under Downstream consumers and in the Summary exist as folders on the board, at an open head or on main, and the ids cited there for roadmaps with a text (SimultaneousArithmeticRealizationPartV §5.24, SimultaneousNearMinimizers §4.21, RestrictionSpacesOfStationsPartVI §1.2, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9, RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19) are headings there. No other roadmap read states the finiteness 3.19(a) or owns soundstages, sceneries, flyers, Retail, rollers, looms or playhouses.

Dependency check:

```text
depcheck: 150 roadmaps, 803 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at 2c1a1af); ObstructionToMixingPartIII (#9311 at d047899); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 2da4c884b393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** OAI26TSF: Section 8.2 (p. 171, line 8440), Theorem 8.19 (p. 175, line 8643: three conditions, ε∗ and the two error terms), Section 15.1.1 (p. 398, line 19872; the bound on log p at line 19885), Theorem 15.1 (p. 399, line 19906), Section 15.1.4 (p. 401, line 20017: the mesh 1/n, the sides chosen uniformly, the bound Z ≥ 6tR), the paragraph on the cancellation of the discriminant (p. 412, line 20565). OAI26BSD: Definition 3.29 (pp. 50–51, lines 2451–2473), Definition 3.30 (p. 51, line 2480), Section 3.5.1 (p. 62, line 3054), Definition 3.42 and Proposition 3.43 (p. 63, lines 3067 and 3077; the bound d^.0001 in its proof, line 3086). Each page is the number in the running head. OAI26lib lines 23–39 bear out the statement and the status of 2.13. No locator in the README or in a docstring is a line of an extraction or of a library file.

**Policy.** The pull request changes only the package folder and its reports; the README and the Lean file hold no pull-request number, process narrative, `lemma`, `set_option` or machine path; every section has a locator (5.35 inline) and a needs line.

Filed text: 35 sections compared, with the unnumbered Scope, Statuses, Notation and layer paragraphs; departures: none (§33 is carried as corrected: F05 of the first repair of the design, whose row I read: the clause on carts carries OffBook and PrismAPI, as 5.31 does; the theorem of §29 stands unchanged in 5.36; 1.2(c), 4.22(d) and the remark after 4.27 are additions beside the filed statements, each true by the rows above; the filed n₀ = 2^⌊Qbits_K/2^20⌋ is written with the exact quotient, which ObstructionToMixingPartIII §6.20 states).

## Not verifiable

- The 34 citations of SimultaneousArithmeticRealization: no text (Questions for the author).
- The statuses "proved in the collection's Lean development" of every theorem but 2.13: one file of the formal library is held; the statuses stay as filed.
- The bodies of 97 cited sections whose heading and subject agree with the use but which were not compared line by line in this round (marked in the table); among them the sections of HyperfiniteLengthCategories and its Parts II and V, read as headings of their board designs, whose sequences were used above as the README's own routes state them.
- What the later parts of the family and the three RestrictionToSynchronizedIntervals parts named under Downstream consumers use: they have filed texts only, and consumer notes are not needs.

## Supplier citations

Ids named on a needs line, and, for the five suppliers a needs line names without ids, the ids the layer's Dependencies paragraph gives for the section. In the table: "heading only" means the cited heading exists and its subject agrees, its body not compared in this round; "no text" means the roadmap is not on main, has no open head and no design on the board; "settled" means the earlier finding on that roadmap is settled as not actionable (see For the human reviewers); "id from Dependencies" means the id is given in the Dependencies paragraph of the layer.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.4 | yes (open head) | yes | a kit: a ℤ-basis of O_K indexed by Arch K with its matrix, inverse and cost |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes | a station field is a Galois number field; dg ≥ 1, rd ≥ 0, kitCost ≥ 0 |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | (b) 0 < ℓ < 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a, nt ≤ m(n) < nt + 1 |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | (d) the fit: log dg, rd, kit cost moderate at u, Ram(p) in primes |
| 1.1 | HyperfiniteLengthCategories §2.4 | yes (board design) | heading only | id from Dependencies |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes (board design) | heading only | id from Dependencies |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | heading only | id from Dependencies |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | heading only | id from Dependencies |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 1.2 | RestrictionSpacesOfStations §1.4 | yes (open head) | yes | a kit: a ℤ-basis of O_K indexed by Arch K with its matrix, inverse and cost |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes | a station field is a Galois number field; dg ≥ 1, rd ≥ 0, kitCost ≥ 0 |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | heading only |  |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open head) | heading only |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | heading only |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | (f) charts |
| 1.2 | SimultaneousArithmeticRealization §1.1 | no text | not checked | settled; id from Dependencies |
| 1.2 | SimultaneousArithmeticRealization §2.7 | no text | not checked | settled; id from Dependencies |
| 1.2 | SimultaneousArithmeticRealization §2.8 | no text | not checked | settled; id from Dependencies |
| 1.2 | SimultaneousArithmeticRealization §2.9 | no text | not checked | settled; id from Dependencies |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | yes | (a) rolls with a fair bit |
| 1.3 | GlobalAndLocalRegisters §1.2 | yes (open head) | yes | (b) spines with keys of level 6, (d) books |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes (open head) | heading only |  |
| 1.3 | SimultaneousArithmeticRealization §3.12 | no text | not checked | settled; id from Dependencies |
| 1.3 | SimultaneousArithmeticRealization §3.13 | no text | not checked | settled; id from Dependencies |
| 1.3 | SimultaneousArithmeticRealization §3.14 | no text | not checked | settled; id from Dependencies |
| 1.3 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (board design) | heading only | id from Dependencies |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | (b) the veto, (d) the goal |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading only | id from Dependencies |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | heading only |  |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | heading only |  |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | (f) charts |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | heading only | id from Dependencies |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | heading only | id from Dependencies |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design) | heading only | id from Dependencies |
| 1.6 | GlobalAndLocalRegisters §3.7 | yes (open head) | heading only |  |
| 1.6 | GlobalAndLocalRegisters §3.8 | yes (open head) | heading only |  |
| 1.6 | SimultaneousArithmeticRealization §2.7 | no text | not checked | settled; id from Dependencies |
| 1.6 | SimultaneousArithmeticRealization §2.8 | no text | not checked | settled; id from Dependencies |
| 1.6 | SimultaneousArithmeticRealization §3.14 | no text | not checked | settled; id from Dependencies |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | heading only | id from Dependencies |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | yes | (b) Invariant |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | heading only |  |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | heading only |  |
| 1.7 | SimultaneousArithmeticRealization §1.1 | no text | not checked | settled; id from Dependencies |
| 1.7 | SimultaneousArithmeticRealization §1.2 | no text | not checked | settled; id from Dependencies |
| 1.7 | SimultaneousArithmeticRealization §3.13 | no text | not checked | settled; id from Dependencies |
| 1.7 | SimultaneousArithmeticRealization §3.14 | no text | not checked | settled; id from Dependencies |
| 1.7 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | heading only |  |
| 1.8 | SimultaneousArithmeticRealization §2.7 | no text | not checked | settled; id from Dependencies |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | heading only |  |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | heading only |  |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading only | id from Dependencies |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes | (a) the inequalities of a scale |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | bit, N0 = n^128, ballast, env(L), Large, (c) |
| 2.10 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading only | id from Dependencies |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | heading only | id from Dependencies |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 2.10 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | heading only | id from Dependencies |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | bit, N0 = n^128, ballast, env(L), Large, (c) |
| 2.11 | SimultaneousArithmeticRealization §1.1 | no text | not checked | settled; id from Dependencies |
| 2.11 | SimultaneousArithmeticRealization §2.7 | no text | not checked | settled; id from Dependencies |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading only | id from Dependencies |
| 2.11 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading only | id from Dependencies |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (board design) | heading only | id from Dependencies |
| 2.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | heading only | id from Dependencies |
| 2.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | heading only |  |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | heading only |  |
| 2.13 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | bit, N0 = n^128, ballast, env(L), Large, (c) |
| 2.13 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | (b) the veto, (d) the goal |
| 2.13 | SimultaneousArithmeticRealization §1.1 | no text | not checked | settled; id from Dependencies |
| 2.13 | SimultaneousArithmeticRealization §2.7 | no text | not checked | settled; id from Dependencies |
| 2.13 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 2.13 | SimultaneousArithmeticRealization §4.16 | no text | not checked | settled; id from Dependencies |
| 2.13 | SimultaneousArithmeticRealization §4.17 | no text | not checked | settled; id from Dependencies |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading only | id from Dependencies |
| 2.14 | GlobalAndLocalRegisters §1.1 | yes (open head) | heading only |  |
| 2.14 | GlobalAndLocalRegisters §1.2 | yes (open head) | yes | (b) spines with keys of level 6, (d) books |
| 2.14 | GlobalAndLocalRegisters §1.3 | yes (open head) | heading only |  |
| 2.14 | GlobalAndLocalRegisters §1.4 | yes (open head) | yes | existence of a price reader under the contract |
| 2.14 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | heading only |  |
| 2.14 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | heading only |  |
| 2.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | heading only |  |
| 2.14 | SimultaneousArithmeticRealization §3.12 | no text | not checked | settled; id from Dependencies |
| 2.14 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | heading only |  |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | heading only |  |
| 2.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 2.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | heading only | id from Dependencies |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design) | heading only | id from Dependencies |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) coeff, act (0 on entries that are not integral), coord_L; (b) surcharge = log[K:ℚ] + cost + 1 and the three bounds; (c) overhead |
| 3.17 | SimultaneousArithmeticRealization §3.12 | no text | not checked | settled; id from Dependencies |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes | Clears, commonPrice as sInf, (c) for a finite nonempty family, the empty family |
| 3.18 | SimultaneousArithmeticRealization §3.12 | no text | not checked | settled; id from Dependencies |
| 3.19 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | sizes, (a) both ≥ 0 and the criterion for logHouse(x) ≤ r |
| 3.19 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes | Clears, commonPrice as sInf, (c) for a finite nonempty family, the empty family |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | heading only |  |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes | bounded-degree Northcott finiteness with the Tau Ceti declaration |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading only | id from Dependencies |
| 4.20 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | heading only |  |
| 4.20 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.20 | SimultaneousArithmeticRealization §3.12 | no text | not checked | settled; id from Dependencies |
| 4.20 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 4.20 | InterpolationAtRetainedPlaces §1.1 | yes (board design) | heading only | id from Dependencies |
| 4.20 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | heading only | id from Dependencies |
| 4.20 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | heading only | id from Dependencies |
| 4.20 | InterpolationAtRetainedPlaces §2.10 | yes (board design) | yes | Fits, Bounds, (a) H ≤ C(u + 2), the masked cap; id from Dependencies |
| 4.21 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.21 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | (a) reveals: e_k = e_x − H_x(f), r ≥ 0, ht_k + r ≤ ht_x |
| 4.21 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | heading only | id from Dependencies |
| 4.21 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes | duty, bill, (b) both paints, (d); id from Dependencies |
| 4.21 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 4.22 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | sizes, (a) both ≥ 0 and the criterion for logHouse(x) ≤ r |
| 4.22 | RestrictionSpacesOfStations §1.4 | yes (open head) | yes | a kit: a ℤ-basis of O_K indexed by Arch K with its matrix, inverse and cost |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) coeff, act (0 on entries that are not integral), coord_L; (b) surcharge = log[K:ℚ] + cost + 1 and the three bounds; (c) overhead |
| 4.23 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.23 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | (a) reveals: e_k = e_x − H_x(f), r ≥ 0, ht_k + r ≤ ht_x |
| 4.23 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | heading only | id from Dependencies |
| 4.23 | InterpolationAtRetainedPlaces §2.7 | yes (board design) | heading only | id from Dependencies |
| 4.23 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes | duty, bill, (b) both paints, (d); id from Dependencies |
| 4.23 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 4.24 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | heading only |  |
| 4.24 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.24 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | (a) reveals: e_k = e_x − H_x(f), r ≥ 0, ht_k + r ≤ ht_x |
| 4.24 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | heading only | id from Dependencies |
| 4.24 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | heading only | id from Dependencies |
| 4.24 | InterpolationAtRetainedPlaces §2.7 | yes (board design) | heading only | id from Dependencies |
| 4.24 | InterpolationAtRetainedPlaces §2.11 | yes (board design) | heading only | id from Dependencies |
| 4.24 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes | duty, bill, (b) both paints, (d); id from Dependencies |
| 4.24 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 4.25 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | heading only |  |
| 4.25 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.25 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | heading only | id from Dependencies |
| 4.25 | InterpolationAtRetainedPlaces §2.11 | yes (board design) | heading only | id from Dependencies |
| 4.25 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 4.25 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes | Masked, read, Discount with its nine arguments; id from Dependencies |
| 4.26 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.26 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading only |  |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | (a) reveals: e_k = e_x − H_x(f), r ≥ 0, ht_k + r ≤ ht_x |
| 4.26 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | heading only | id from Dependencies |
| 4.26 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | heading only | id from Dependencies |
| 4.26 | InterpolationAtRetainedPlaces §2.9 | yes (board design) | yes | slush(n, b, d, w, o) = o + 100·log(4 + o + w + 2d(nb + 1)); (b) the ceiling; id from Dependencies |
| 4.26 | InterpolationAtRetainedPlaces §2.10 | yes (board design) | yes | Fits, Bounds, (a) H ≤ C(u + 2), the masked cap; id from Dependencies |
| 4.27 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | image and kernel clauses, the monotonicity of tickets |
| 4.27 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading only |  |
| 4.27 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 4.27 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes | duty, bill, (b) both paints, (d); id from Dependencies |
| 4.27 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 4.27 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes | Masked, read, Discount with its nine arguments; id from Dependencies |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | heading only |  |
| 5.28 | SimultaneousArithmeticRealization §4.17 | no text | not checked | settled; id from Dependencies |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | (b) 0 < ℓ < 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a, nt ≤ m(n) < nt + 1 |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | heading only |  |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 5.30 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes | a station field is a Galois number field; dg ≥ 1, rd ≥ 0, kitCost ≥ 0 |
| 5.30 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | (b) 0 < ℓ < 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a, nt ≤ m(n) < nt + 1 |
| 5.30 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | floorWide, live slots, widths |
| 5.30 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | heading only |  |
| 5.30 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) coeff, act (0 on entries that are not integral), coord_L; (b) surcharge = log[K:ℚ] + cost + 1 and the three bounds; (c) overhead |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 5.30 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 5.30 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 5.30 | InterpolationAtRetainedPlaces §2.9 | yes (board design) | yes | slush(n, b, d, w, o) = o + 100·log(4 + o + w + 2d(nb + 1)); (b) the ceiling; id from Dependencies |
| 5.30 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes | duty, bill, (b) both paints, (d); id from Dependencies |
| 5.30 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes | dutyB, (a) fresh rods, the wheel; id from Dependencies |
| 5.31 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.31 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading only |  |
| 5.31 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | discFactor, the branch and all-colour clauses of Packets |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 5.31 | SimultaneousArithmeticRealization §4.17 | no text | not checked | settled; id from Dependencies |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | (d) the fit: log dg, rd, kit cost moderate at u, Ram(p) in primes |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes | (d) diff(p) ≥ 0, sum over the menu rd |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes | (d) sepBill and its bound |
| 5.32 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.11 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.12 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.13 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.14 | yes (open head) | yes | (f) the inward comparisons U^(i)·B_s(a) ≤ B_s(a′) |
| 5.32 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | floorWide, live slots, widths |
| 5.32 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | heading only |  |
| 5.32 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | heading only |  |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes | Masked, read, Discount with its nine arguments; id from Dependencies |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes | Clears, commonPrice as sInf, (c) for a finite nonempty family, the empty family |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 5.33 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | floorWide, live slots, widths |
| 5.33 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | heading only |  |
| 5.33 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | heading only |  |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | (b) clients |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | the definition of PrismAPI |
| 5.34 | SimultaneousArithmeticRealization §3.15 | no text | not checked | settled; id from Dependencies |
| 5.34 | HyperfiniteLengthCategories §4.9 | yes (board design) | heading only | id from Dependencies |
| 5.34 | HyperfiniteLengthCategories §4.10 | yes (board design) | heading only | id from Dependencies |
| 5.34 | HyperfiniteLengthCategories §4.11 | yes (board design) | heading only | id from Dependencies |
| 5.34 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading only | id from Dependencies |
| 5.34 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading only | id from Dependencies |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.36 | SimultaneousArithmeticRealization §4.17 | no text | not checked | settled; id from Dependencies |

## Source issues

- none

## For the human reviewers

- Merge order: SimultaneousArithmeticRealization, eleven of whose sections are cited (34 citations), has no line in `merge-order/ORDER.txt`, no open head and no design on the board; round 1's finding on it was settled as not actionable here.
- Licence: the names and bodies of `rowHt` and `commonPrice` in `Suggested.lean` follow the library's (OAI26lib, RankCircuits/Square/RowHt.lean and RowPrice.lean, by the locators of RestrictionSpacesOfStations §§1.1–1.2); that library is Apache-2.0; the two files were not opened.
- Not tested: OAI26lib has the largest share of the locators (35 of 48) and one of its files is held; the wording of 35 sections and the library's folder listing were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b5d1d34686e404adba1e661939e0336f2fc5f516", "job": "RT-InterpolationAtRetainedPlacesPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
