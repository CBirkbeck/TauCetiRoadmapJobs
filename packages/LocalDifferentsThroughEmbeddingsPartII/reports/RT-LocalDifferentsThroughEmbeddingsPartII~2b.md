<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47605#issuecomment-8116800701 -->
Red team round 2 pass b (claude) of 030aaea

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources (OAI26lib: 6; OAI26TSF: 4), none shared beyond formulas and declaration names; largest share OAI26lib, 14 of 21 locator groups (OAI26TSF 3, Serre1979 4); contents compared with OAI26lib (a list of 16 files, no table of contents: 1.1 draws on one file, 1.3 on one, 1.2 on twelve in its own clause order) and with OAI26TSF §2.2 (one paragraph, pp. 20–21): independent. Serre1979 could not be read (uncertified, settled); its four locators were not compared.

**Research link:** The laws are the ramification input of the formal proof of finiteness of Ш for abelian varieties over number fields in the OpenAI collection (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2); the classical core is Serre, *Local Fields* (1979), III §§4–6, IV §1. Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the class of laws, pads and inertia orbits, carried by openai/math (unrefereed; files read at commit 25d68c0). Field: algebraic number theory. Personal mathematics: no author match (OpenAI against the pull request's author). Fit: Serre, *Local Fields*, Springer GTM 67, 1979 (venue from the README; text not read); lowest rung is Tau Ceti's normalized different.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Second round. Every round-1 remark is repaired or settled with a reason that holds, and no repair introduced an error. The full pass was run again on the README, on `Suggested.lean` (18 declarations) and on the supplier unit `additions/normalised-differents-perfect-residue.md`; every statement was recomputed on instances, every library name was opened at the pins, every supplier section was opened where it stands today, and the library and manuscript locators were read in the texts. No finding. One format note, not blocking.

Source independence: 10 passages compared with 2 sources (OAI26lib: 6; OAI26TSF: 4), none shared beyond formulas and declaration names; largest share OAI26lib, 14 of 21 locator groups (OAI26TSF 3, Serre1979 4); contents compared with OAI26lib (a list of 16 files, no table of contents: 1.1 draws on one file, 1.3 on one, 1.2 on twelve in its own clause order) and with OAI26TSF §2.2 (one paragraph, pp. 20–21): independent. Serre1979 could not be read (uncertified, settled); its four locators were not compared.

Research link: The laws are the ramification input of the formal proof of finiteness of Ш for abelian varieties over number fields in the OpenAI collection (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2); the classical core is Serre, *Local Fields* (1979), III §§4–6, IV §1. Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the class of laws, pads and inertia orbits, carried by openai/math (unrefereed; files read at commit 25d68c0). Field: algebraic number theory. Personal mathematics: no author match (OpenAI against the pull request's author). Fit: Serre, *Local Fields*, Springer GTM 67, 1979 (venue from the README; text not read); lowest rung is Tau Ceti's normalized different.

## Round 1 remarks, at this head

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| pass a, C01 and pass b, N01: needs lines of 1.1–1.3 name Part I without ids and the added unit by layer and title | settled (not actionable now); the reason holds | LocalDifferentsThroughEmbeddings is neither on main nor in an open pull request (it is an accepted design on the board), and RamificationOfCompleteDiscretelyValuedFields on main has no 4a.4 yet, so a signed id on a needs line cannot resolve before the port. The ids stand, signed, in the Dependencies paragraph (README line 235); I rechecked each against the base design and the supplier (table below). |
| pass a, C02: two Checks of 1.1 used unlisted inputs | repaired | "From Tau Ceti" (line 273): "`TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (for intermediate fields K and F of a number field, K Galois over ℚ and disc K, disc F coprime, …), … used in the Checks of 1.1"; Dependencies (line 235): "its Checks alone also use RamificationOfCompleteDiscretelyValuedFields §4a.4, clause (iii) of (A2), and Tau Ceti's …". The declaration is at the pin in NumberTheory/NumberField/Discriminant/Compositum.lean with `[IsGalois ℚ K]` and `IsCoprime (discr K) (discr F)`. |
| pass a, C03: the polynomial X² − 3 for ℚ_2(√3) | repaired | Line 107: "with derivative 2√3 of valuation 2, ℤ_2[√3] being the integer ring as 3 ≡ 3 modulo 4". Recomputed: disc(X² − 3) = 12, v_2 = 2 = δ; −5·3 = −15 ≡ 1 mod 8, so ℚ_2(√−5) = ℚ_2(√3); d = 2/2 = 1. |
| pass a, N01: consumer lines of the supplier and of the base | settled (not actionable here); the reason holds | The unit file holds the unit alone, and the base's consumer line (it still names its 3.6 and 4.12 for this roadmap) is in the base's own design. Nothing in this README is wrong. |
| pass a, N02: `numberField` | no change asked | — |
| pass b, C01: the two lower bounds of the Summary's first headline absent from the Lean file | repaired | `log_div_idx_le_neg_log_norm_sub` and `localDiff_eq_zero_or_log_div_two_le` are stated (`Suggested.lean` lines 179–195), named in 1.2(b) (line 133), in "Formal statements" (line 55) and in the module docstring. Both true as typed (table below); both agree with cost_lb and diff_lb of SF/Pad/Contact.lean (OAI26lib, that file, lines 122 and 146). |
| pass b, C02: comparison with SmallRamificationAndAbelianVarietyBaseCases §1.1 | repaired | Scope bullet (line 261). I opened §1.1 on main: it lists the tower value, vanishing exactly for unramified extensions, invariance under unramified extension, the tame value 1 − 1/e, and the local-to-global formula for a Galois number field. The bullet says exactly this. |
| pass b, C03: the Eisenstein generator is in the proof of §4a.3 | repaired | Line 170: "the proof of RamificationOfCompleteDiscretelyValuedFields §4a.3 uses the same for the integer ring of a totally ramified Galois extension"; §4a.3 is gone from the needs line of 1.2 and from the Dependencies; lines 259 and 285 say "compared … and not used". In §4a.3 on main the generator and Serre I §6, Proposition 18 are indeed in the *Proof*. No statement of this roadmap uses §4a.3, so dropping the edge is right. |
| pass b, N02: "the two outer bounds" in the unit | repaired | Unit, proof of (iii), last sentence: "the first two bounds are Tau Ceti's `TauCeti.ramificationIndex_sub_one_le_differentExponent` and `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` for `F′/F` divided by `e(F′/K)`". Checked: for totally ramified F′/F of degree r, δ ≤ r − 1 + v_F′(r) and v_F′(r)/e(F′/K) = v_K(r). |

No repair introduced an error: the two new theorems are true as typed, the new Scope bullet and the new contract entry state what the cited section and declaration say, and no citation of §4a.3 as a supplier remains.

## N01 — "its filed §6" in the Conventions speaks of a text the reader does not have

In the Conventions bullet "Citations of other roadmaps" (README line 40), "PressureLawsAndTaggedPacketsPartIII is cited at its own ids (its filed §6 is PressureLawsAndTaggedPacketsPartIII §3.6)" refers to a filing; a reader of the roadmap repository sees only §3.6. "(the family's §6 of that roadmap is its §3.6)" says the same in the terms the numbering table already uses.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes: n_K = [K : ℚ], R_K = log abs(d_K)/n_K | earlier in the merge order |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes, open head | yes: Unram(K, p) ⟺ p ∤ disc K; diffLog(K, p) = −log\|disc K\|_p/n_K | |
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 (through the Dependencies) | yes, accepted board design | yes: 1.1(d)–(e) fixed fields and fixing; 1.2(a)–(c); 2.3(a), (e); 2.4(a) localDiffAt = d(K_v)·log p and contact, 2.4(b) ur, inertia, every element of inertia fixes padQ | ids on the needs line at the port (settled) |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes: (c) integral weak approximation; (d′) π ∈ O_K with \|w(π)\| = p^(−1/e(𝔭_w)) for every w, every number field | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII (Conventions), PressureLawsAndTaggedPackets (Conventions) | yes | yes, as for 1.1 | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes, main | yes: monogenicity for separable residue extension, `conductor_mul_differentIdeal` at a generator, lower index at a generator, Hilbert's formula, H_i = H ∩ G_i, the criterion G_0 ≤ H | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the unit §4a.4 of this package) | the unit; Layer 4a on main ends at 4a.3 and names 4a.4 nowhere | yes: (i)–(vi) as used in (a), (b′), (c)–(h) | id 4a.4 is the next free one |
| 1.2 | PadicPeriodRings §0.5 | yes, main | yes: the residue-trivial automorphisms are the inertia group I_K = Gal(K̄/K^un) for an algebraic closure | |
| 1.2 | PadicPeriodRings §1.1 | yes, main | yes: every K-automorphism of K̄ preserves the extended valuation and extends uniquely and isometrically | |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 3.9 (through the Dependencies) | yes, accepted board design | yes: 2.3(c) transport of embeddings with equal absolute values; Remark of 2.4 (v_𝔭(𝔇_K) is the different exponent of the completion); 3.5(e) "those inducing 𝔭 number n_𝔭"; 3.8(b) statement 7 as quoted in (e′), 3.8(c) R_K = Σ_(p∈s) diffLog; 3.9(a)–(b) | |
| 1.3 | PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the unit §4a.4) | the unit | yes: (i)–(iv) for laws 4–7 | |
| 1.3 | PadicPeriodRings §0.5 | yes, main | yes (law 2) | |
| 1.3 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.8 (through the Dependencies) | yes, accepted board design | yes | |
| unit 4a.4 | (its own roadmap) 3a.1 | yes, main | yes: each of the seven facts its needs line lists is in §3a.1 | written as the layer's units write it |

Comparisons outside the needs lines, also opened: SmallRamificationAndAbelianVarietyBaseCases §1.1 (law 9 and the Scope bullet) and PadicExtensionFamilies §2.3 (the subgroup sum Σ(#G_t − #(G_t ∩ H_E)) is in its proof, as the Scope bullet says).

## Adversarial pass

Units of log p unless written out; ζ = ζ_8.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `ur`, `inertia`, `stab`, `idx` | ℚ; ℚ(i) at 2 and 5; ℚ(ζ) at 2 | idx = 1; 2 and 1; 4; index finite since Aut(ℂ/K) has index [K : ℚ] | determined; idx = e_𝔭 | none |
| `contact` | v = w; ℚ(i) at 2 (v, v̄); ℚ(i) at 3 | −log 0 = 0; −log\|2i\| = 1; −log 1 = 0 (sup over O_K bounded by 1) | sign and junk value right | none |
| `localDiffAt`, `localDiff` | ℚ(i), ℚ(√2), ℚ(ζ) at 2; cubic of disc −23 over 𝔭₁, 𝔭₂ | 2/2 = 1; 3/2; 8/4 = 2; 0 and 1/2. `P.ramificationIdx ℤ` at the pin is e(P \| P ∩ ℤ) | equals d(K_v) | none |
| Law 1 | ℚ(i) at 2, 5 | x = 1 + i, 2^(−1/2) maximal below 1; x = 5 (or 2 + i), 1/5 | holds | none |
| Law 2 | g ∈ inertia, x = √3 at 3; g ∉ inertia, x = ζ at 3 acting as ζ ↦ ζ³ | \|2√3\| = 3^(−1/2) < 1; \|ζ³ − ζ\| = 1, so inertia is needed | holds | none |
| Laws 3–5 | ℚ(i), ℚ(√−5) at 2 (no inclusion); ℚ(√−3) at 2 | 1 ≤ 1; 0 with K ⊆ ur e | hold | none |
| Law 6 | ℚ(i), ℚ(√2) at 2 | 2 ≤ 1 + 3/2 | holds | none |
| Law 7 | ℚ(√2) ⊆ ℚ(ζ), d = 2; d = 0 | 2 ≤ 3/2 + 1 + 1; hypothesis finrank L ≤ 0 is false | holds; no junk at d = 0 | none |
| Law 8 (Lean: `(g).trans e` is x ↦ e(g x)) | any | image of e on g(K) is the image of e∘g on K | holds, direction right | none |
| Law 9 | ℚ(ζ) at 2; cubic at 23 (not Galois) | 2 = log 256/(4 log 2); 0 and 1/2 against 1/3 | holds; hypothesis needed | none |
| Law 10 | cubic at 23; ℚ(√−3) at 2 | 23 \| −23 and a nonzero value exists; 2 ∤ −3 and all zero | holds | none |
| Law 11 | ℚ(i), ℚ(√2); ℚ(i), ℚ(√5) | 2 log 2 < log 2 + (3/2) log 2; log 400/4 = log 2 + (log 5)/2 | holds, equality possible | none |
| Law 12 | K = ℚ, L = ℚ(i): S = {2}, c(2) = log 2; S = ∅ | log 2 ≤ log 2; with S = ∅ the hypothesis at 2 reads log 2 ≤ 0, false, and nothing is asserted | holds | none |
| Law 13 | any g | isomorphic fields | holds | none |
| `localDiff_eq_finsum_cost` | ℚ; ℚ(i) at 2, x = 1 + i; ℚ(ζ), x = ζ − 1 | x = p, one term −log 0 = 0 = 0; 0 + 1 = 1; 0 + 1/2 + 1 + 1/2 = 2 | holds for every uniformiser and every choice in the coset | none |
| `log_div_idx_le_neg_log_norm_sub` | ℚ(√3) at 3; ℚ(ζ) at 2; K = ℚ | 1/2 ≤ 1/2; 1/4 ≤ 1/2, 1, 1/2; no g with g ∉ fixingSubgroup, vacuous | holds; each of the three hypotheses is needed (x = 2 in ℚ(i); g fixing K; g ∉ inertia at 5) | none |
| `localDiff_eq_zero_or_log_div_two_le` | ℚ(√3) at 3; ℚ(√−3) at 2 | 1/2 = 1/2 (sharp); 0 | holds; "≥ log p" fails at the first | none |
| `idx_eq_ramificationIdx` | ℚ(i) at 2, 3, 5 | 2 = 2; 1 = 1 (inert, f = 2); 1 = 1 | holds; not the degree | none |
| `localDiffAt_eq_sum_contact` | ℚ(i) at 2, 3; cubic at 23 over 𝔭₂ | 0 + 1 = 1; 0 + 0 = 0; 0 + 1/2 + 0 = 1/2 | holds | none |
| `localDiff_le_add_log_sub_log_norm_relIndex` | ℚ ⊆ ℚ(i); ℚ(√2) ⊆ ℚ(ζ); K = L | 1 ≤ 0 + 1 + 1; 2 ≤ 3/2 + 1 + 1; r = 1, d ≤ d + 1. `H.relIndex K` at the pin is [K : H ⊓ K] | holds; direction of relIndex right | none |
| `neg_log_norm_discr_eq_sum_localDiffAt` | ℚ(i) at 2; cubic at 23; ℚ(i) at 5 | 2 = 1 + 1; 1 = 0 + 1/2 + 1/2; 0 = 0 | holds | none |
| `exists_lastBreak` | ℚ(ζ) at 2, g = σ_5; a g outside inertia in ℚ(i, ζ_3) at 2 | 2 ≤ 2·(3/2) twice; 1 ≤ 2·0 false, so g ∈ inertia is needed and is stated | holds | none |
| 1.1(c), each bullet | ℚ(√−5) ⊆ ℚ(i) ⊔ ur e; ℚ(ζ) | 1 ≤ 1; 2 ≤ 1 + log 4/log 2 = 3 | follow from the laws as routed | none |
| 1.2(a), clusters | ℚ(i) at 3 (two maps, different residue maps); at 2 | \|2i\| = 1, not in the cluster; 1/2 < 1, in it | holds both ways | none |
| 1.2(c), (d) | ℚ(√2) ⊆ ℚ(ζ) | r = 2, 2·2 = 4, (2^(−1/4))² = 2^(−1/2); 1/2 + 1 = 3/2 over a, 0 + 1/2 over 1 | hold | none |
| 1.2(e), F′ | same, x = ζ − 1 | \|ζ − ζ⁷\| = 2^(−1/2) ≥ (1/2)(1/2) | holds | none |
| 1.2(e′) | L = ℚ(ζ) at 2; ℚ(√3) at 3 | 2 ≤ 1 + 2; 1/2 ≤ 1 + 0 | holds; idx(L, e) divides [L : ℚ] for L Galois | none |
| 1.2(f) | ℚ(i) → ℚ(ζ) | mean over 4 maps of 1 is 1 = diffLog(ℚ(i), 2) | holds | none |
| 1.2(j)–(l) | x = 2 in ℚ(i) (not a uniformiser) | both conjugates equal, as the Check says | radius hypothesis needed | none |
| Unit (i) | ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ) | 2 = 2/4 + 3/2; with e(F″/F′) in the denominator 5/2 ≠ 2 | normalisation by e(·/K) is the right one | none |
| Unit (ii) | ℚ_2(i)·ℚ_2(ζ_3) | e = 2, ν = 1 for both | holds | none |
| Unit (iii) | r = 2 over ℚ_2(√2) (wild); r = 2 over ℚ_3 (tame); r = p in equal characteristic p | 1/4 ≤ 1/2 ≤ 5/4; 1/2 ≤ 1/2 ≤ 1/2; upper bound ∞, lower bound r − 1 still holds | holds in all three; the congruence argument needs only v_F′ = r·v_F on F | none |
| Unit (iv) | ℚ_2(ζ): U = {1, 7}, {1, 5}, 1 | (2 + 2 + 1 + 1)/4 = 3/2; (2 + 2)/4 = 1; 8/4 = 2; 2 ≤ 3/2 + 1 | holds | none |
| Unit (v) | ℚ_2(ζ), j = 3, g = 5; ℚ_2(i, ζ_3) with a Frobenius lift | 2 ≤ 3; 1 ≤ 0 false outside G_0 | holds; G_0 is needed and stated | none |
| Unit (vi) | N = ℚ_2(ζ), U = 1, U′ = {1, 7}, σ = 5 | 6 = 4 + 2; the Tau Ceti formula is stated for a coset σ·H with σ arbitrary, so non-normal subgroups are covered | holds | none |

## Verified sound

- Declarations read: 18 of `Suggested.lean` (1 instance, 7 definitions, the structure `Pads` with 13 fields, 9 theorems), each compared with its elaborated type and with its README statement; no `variable` block, so no binder can be lost; no `set_option`, no sorry'd data, `theorem` throughout, four specific imports. Every headline of the Summary (contact formula with its two bounds and the sum of contacts, sharp extension bound, sum formula, the class and the theorem that it holds) is stated; nothing is padding by the one-tactic probe.
- Targets read: 1.1(a) with 13 laws and (c) with 6 consequences, 1.2(a)–(l) with (b′) and (e′), 1.3, and the six clauses of the unit.
- Locators verified: 16 library files by path and declaration name (every name cited in the locators of 1.1–1.3 found in the file named; the 13 fields of the class in the order given; the closed term `pads` with the 13 lemmas named in 1.3); 3 manuscript locators (Definition 2.3 on printed p. 18, Definition 2.7 on p. 20, the bounds on pp. 20–21).
- Checks tested: 18 in the README, its 5 convention witnesses and 6 in the unit, all recomputed; none false, none vacuous.
- Library names: the 26 Tau Ceti and 10 Mathlib declarations the README and the unit cite, opened at the pins, each with the namespace the README writes and the hypotheses the routes use. No pinned declaration proves a headline (searched the root-discriminant and local-global different files).
- Sibling citations checked: 15 rows above, plus 2 comparisons.
- Ownership: searched main and the open roadmap pull requests by object (local differents through embeddings into ℂ_p, inertia orbits of an embedding, subadditivity of root discriminants under composita, the class of laws); no other owner. The hits on the word "Pads" in three open roadmaps are other notions.
- The addition: placed at the end of Layer 4a under the next free id, in the form of §4a.3 (heading, statement, source line, proof, needs line, Checks); it carries no record line and no gap; its Serre locators are those this README's References give; its statement is over every complete discretely valued base with perfect residue field and is not shaped by the number-field case.
- The dependency check:

```
depcheck: 173 roadmaps, 1013 edges, 0 problem(s)
```

- The section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 6553f03fb9e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Filed text: 3 sections compared (§§1–3 of board issue 42587, with its opening paragraphs on scope, statuses, ownership and notation); departures: none. The thirteen laws, the six consequences, (a)–(l), the three comparisons argued in the filed text, the Checks, the statuses and the two differences from the manuscript are carried; (A2) is carried as the unit, with ν for the normalized different because the supplier writes d for the exponent; (A1) follows the base to its §3.5(e), where the count is stated; line numbers of the library are replaced by declaration names.

## Not verifiable

- Serre, *Local Fields*: the text is not available to me (settled as uncertified). The four locators agree with those the supplier's README and the pinned Tau Ceti docstrings give for the same facts; I could not confirm that the upper bound e − 1 + v(e) stands in III §6, Proposition 13 itself and not in the remark after it. The unit proves the bound in its own route, so nothing rests on this.
- The base, LocalDifferentsThroughEmbeddings, exists as an accepted design only; its sections were read there and may be renumbered before it reaches main.
- `Suggested.lean` was not elaborated in this pass (no build is run here); the elaborated types supplied with the package were read instead.

## Source issues

- none

## Beyond the filed text

- none added in this round by this review.

## For the human reviewers

- Licence: `Pads` (13 fields in the same order), `ur`, `inertia`, `contact`, `localDiffAt`, `localDiff` and `pads` in `Suggested.lean` agree in statement, and partly in name, with openai/math, lean/OAI/NumberTheory/ShaFiniteness/Pad/API.lean, Defs.lean and Global.lean (Apache-2.0; the files carry no copyright line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "030aaea251c299f5e026f8fe3c598238828f48fd", "job": "RT-LocalDifferentsThroughEmbeddingsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
