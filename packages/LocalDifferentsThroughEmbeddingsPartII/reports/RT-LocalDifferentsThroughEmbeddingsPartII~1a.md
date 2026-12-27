<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47605#issuecomment-8115403490 -->
Red team round 1 pass a (claude) of 83a9656

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (OAI26TSF: 4; OAI26lib: 7), none shared beyond formulas and declaration names; largest share OAI26lib, 14 of 21 locator groups (OAI26TSF 3, Serre1979 4); contents compared with OAI26lib (its file list SF/Pad, a formal library with no table of contents) and with OAI26TSF §2.2: independent (the manuscript treats this material in one paragraph on pp. 20–21; the roadmap's three sections are the class, the orbit and the proof). Serre1979 could not be read (uncertified, settled): its four locators were not compared.

**Research link:** The laws are the ramification input of the source collection's formal proof of finiteness of Ш for abelian varieties over number fields (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2); the classical content is Serre, *Local Fields* (1979), III §§4–6 and IV §1. Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics and personal-mathematics tests fail on their own (the class of laws, pads and inertia orbits are carried only by openai/math, unrefereed, read at commit 25d68c0) and are met by it. Field: algebraic number theory. Fit: the classical core (differents, Hilbert's formula) is Serre, *Local Fields*, Springer GTM 67, 1979 (venue from the README, text not read); lowest rung is Tau Ceti's normalized different.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Every stated result, Check and worked value was recomputed and holds; the thirteen laws, their consequences and the headline lemmas agree with the source collection's Lean text where it is cached; every supplier section cited exists and states what is used; the supplier unit §4a.4 is sound, correctly placed and correctly numbered. Three small corrections and two format notes, none blocking.

Source independence: 11 passages compared with 2 sources (OAI26TSF: 4; OAI26lib: 7), none shared beyond formulas and declaration names; largest share OAI26lib, 14 of 21 locator groups (OAI26TSF 3, Serre1979 4); contents compared with OAI26lib (its file list SF/Pad, a formal library with no table of contents) and with OAI26TSF §2.2: independent (the manuscript treats this material in one paragraph on pp. 20–21; the roadmap's three sections are the class, the orbit and the proof). Serre1979 could not be read (uncertified, settled): its four locators were not compared.

Research link: The laws are the ramification input of the source collection's formal proof of finiteness of Ш for abelian varieties over number fields (OpenAI 2026, preprint, Definitions 2.3 and 2.7, §2.2); the classical content is Serre, *Local Fields* (1979), III §§4–6 and IV §1. Rests on the README's Summary and on OAI26TSF pp. 18–21 and OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics and personal-mathematics tests fail on their own (the class of laws, pads and inertia orbits are carried only by openai/math, unrefereed, read at commit 25d68c0) and are met by it. Field: algebraic number theory. Fit: the classical core (differents, Hilbert's formula) is Serre, *Local Fields*, Springer GTM 67, 1979 (venue from the README, text not read); lowest rung is Tau Ceti's normalized different.

## C01 — The needs lines of 1.1–1.3 name Part I with no section, and the added unit by layer and title, so the exact supplier sections stand only in the Dependencies paragraph

A reader of a needs line cannot see which sections of LocalDifferentsThroughEmbeddings a section rests on, and the content repository's tools read no section edge from these lines. The lines of 1.1, 1.2 and 1.3 (README lines 98, 183, 220) end with "the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section", and those of 1.2 and 1.3 cite "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents …)" where the Conventions and the Dependencies write §4a.4. The Conventions (line 40) say this is deliberate, and the Dependencies paragraph (line 235) does carry every id, each of which I checked; nothing is unowned. The smallest change, to be made when the roadmap is ported and the two suppliers resolve: write the ids on the needs lines as the Dependencies have them (`LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4` on 1.1; the same with `§§3.5, 3.8 and 3.9` on 1.2 and `§3.8` on 1.3; `RamificationOfCompleteDiscretelyValuedFields §4a.4` on 1.2 and 1.3), and drop the Conventions sentence that explains the detour.

## C02 — Two Checks of 1.1 use inputs that neither its needs line, the Dependencies nor the supplier contracts list

The first Check of 1.1 (line 105) evaluates (A2)(iii), that is RamificationOfCompleteDiscretelyValuedFields §4a.4, and the Check on law 11 (line 108) invokes Tau Ceti's `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`. The declaration exists at the pin with the hypotheses the Check states (NumberTheory/NumberField/Discriminant/Compositum.lean: the first field Galois over ℚ, coprime discriminants), but "From Tau Ceti" (line 272) does not list it, and the Dependencies entry of 1.1 (line 235) names neither input. Add the declaration to "From Tau Ceti", and say in the Dependencies that the Checks of 1.1 alone use §4a.4(iii) and that declaration.

## C03 — The Check on law 4 names a polynomial for ℚ_2(√3) without saying why its derivative computes the different

In the Check "Law 4 without an inclusion" (line 107) the parenthesis "X² − 3 for ℚ_2(√−5) = ℚ_2(√3), with derivative 2√3" follows a Check where X² − 2 is used because it is Eisenstein; X² − 3 is not Eisenstein at 2, and a reader may doubt the value. The value is right: 3 ≡ 3 modulo 4, so ℤ_2[√3] is the full integer ring, and 2√3 has valuation 2 in the ramified quadratic field, giving δ = 2, e = 2 and localDiff = log 2 (equivalently, (X + 1)² − 3 = X² + 2X − 2 is Eisenstein with root √3 − 1). Add "ℤ_2[√3] being the integer ring, as 3 ≡ 3 modulo 4".

## N01 — The supplier's consumer list and the base's consumer line will need this roadmap's sections at the port

The unit carries no entry for RamificationOfCompleteDiscretelyValuedFields' "Downstream consumers" (this roadmap, §4a.4, with §§3a.1 and 4a.3), which the port adds. The board design of LocalDifferentsThroughEmbeddings lists, for this roadmap, its 3.6 and 4.12 and omits 1.2(c), 2.3(c), 3.5(e), 3.8(b) and 3.9, which the routes here use (and 3.6 and 4.12 are not used here); that line is the base's to correct, and nothing changes in this README.

## N02 — `numberField` has no README statement beyond the "Formal statements" bullet

The instance is needed for every later declaration and has a real body; the bullet (line 55) names it. No change asked.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes: n_K, R_K = log abs(d_K)/n_K | |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes, open head | yes: Unram(K, p) ⟺ p ∤ disc K; diffLog | its Lean names are not reused here |
| 1.1 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4, by the Dependencies) | yes, board design | yes: 1.1(d)–(e), 1.2(a)–(c), 2.3(a), 2.4(a)–(b) | C01 |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes: (c) integral weak approximation; (d′) an element of valuation 1 at every prime above p | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes, main | yes: H_i = H ∩ G_i, G_0 ≤ H criterion, monogenicity, lower index at a generator, Hilbert's formula, `conductor_mul_differentIdeal` at a generator | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes, main | yes: integer ring of L over K_0 generated by a uniformizer with Eisenstein minimal polynomial (in its proof, for Galois L) | the README says so and also cites Serre I §6 Prop. 18 |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the added §4a.4) | the unit of this package | yes: (i)–(vi) as summarised in the contracts | id 4a.4 is the next free one; the supplier mentions no 4a.4 |
| 1.2 | PadicPeriodRings §0.5 | yes, main | yes: residue-trivial automorphisms are the inertia group Gal(K̄/K^un) | |
| 1.2 | PadicPeriodRings §1.1 | yes, main | yes: isometric extension of Galois automorphisms to the completion | |
| 1.2 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 3.9) | yes, board design | yes: 2.3(c), (e); 2.4(b) surjection onto inertia of ℚ_p; 2.4 Remark; 3.5(e) the count n_𝔭; 3.8(b) statement 7, (c) and its Remark; 3.9(a)–(b) | C01 |
| 1.3 | PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a (the added §4a.4) | the unit | yes: (i)–(iv) | |
| 1.3 | PadicPeriodRings §0.5 | yes | yes | |
| 1.3 | LocalDifferentsThroughEmbeddings (§§1.1, 1.2, 2.3, 2.4, 3.8) | yes, board design | yes: 3.8(c) R_K = Σ_(p∈s) diffLog(K, p) | C01 |
| 4a.4 (unit) | its own roadmap's 3a.1 | yes, main | yes: every item its needs line names | |

Comparisons outside the needs lines, also opened: SmallRamificationAndAbelianVarietyBaseCases §1.1 (the local-to-global formula for a Galois field is in that section), PadicExtensionFamilies §2.3 (its proof has the regrouping Σ(#G_t − #(G_t ∩ H_E))).

## Adversarial pass

Units of log 2 unless said; ζ = ζ_8.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `ur`, `inertia`, `stab`, `idx` (Lean) | K = ℚ; m = 0 | stab = ⊤, index 1; 2 ∣ 0 so m = 0 excluded | as README | none |
| `contact` (Lean) | v = w; ℚ(i) at 2, 3 | sup 0 → 0; sup 1/2 → 1; sup 1 → 0 | holds | none |
| `localDiffAt` (Lean) | ℚ(i), ℚ(√2), ℚ(ζ) at 2 | 2/2 = 1; 3/2; 8/4 = 2; `ramificationIdx ℤ` is the length of S_q/pS_q = e | equals d·log p | none |
| Law 1 | ℚ(i) at 2 | 2^(−1/2) at 1 + i, the largest value below 1 | holds; library has ∃ x : K too | none |
| Law 4 | ℚ(i), ℚ(√−5) at 2 | −5/3 ≡ 1 mod 8; 1 ≤ 1 | holds | C03 |
| Law 6 | δ(KL/K) ≤ e(KL/L)·δ(L) | 2 ≤ 1 + 3/2 | holds | none |
| Law 7 | d = 0; ℚ(√2) ⊆ ℚ(ζ) | hypothesis false for d = 0; 2 ≤ 3/2 + 1 + 1 | holds | none |
| Law 8 | direction | library: `localDiff (K.map g) e = localDiff K (g.trans e)`; Lean `(g).trans e` = e∘g | same | none |
| Law 9 | cubic of disc −23 | 0 and 1.5677 against 1.0452 (nats) | Galois needed | none |
| Law 10, 1.2(g) | cubic at 23 | 0 + 2·(log 23)/2 = log 23 | holds | none |
| Law 11 | ℚ(i), ℚ(√5) | (log 400)/4 = (log 4)/2 + (log 5)/2 | equality | C02 |
| Law 12 | negative c; S = ∅ | averaged over maps of K ⊔ L, summed over S ∪ ramified primes; c(3) = −1 makes the hypothesis false | holds | none |
| 1.1(c) | ℚ(ζ) | 2 ≤ 1 + 2 | holds | none |
| 1.2(b), contact formula (Lean) | ℚ(ζ); coset 1 | 1/2 + 1 + 1/2 = 2; `a.out` in the trivial coset fixes x, −log 0 = 0 | holds; independent of representatives | none |
| 1.2(b′)(i) | ℚ(i) at 2, 3, 5 | idx 2, 1, 1 = e_𝔭; contact sums 1, 0, 0 | holds | none |
| 1.2(c)–(d) | ℚ(√2) ⊆ ℚ(ζ) | σ_3, σ_5 over a: 1/2 + 1 = 3/2 = −log abs(2√2); over 1: σ_7, 1/2 | holds | none |
| 1.2(e) (Lean: `relIndex (stab L) (stab K)`) | same tower; ℚ ⊆ ℚ(i) | 2 ≤ 3/2 + 1 + 1; abs F′ = 2^(−1/2) ≥ 1/4; 1 ≤ 0 + 1 + 1 | holds | none |
| 1.2(e′) | L Galois | idx divides [L : ℚ], so the norm of [L : ℚ] is at most that of idx | holds | none |
| 1.2(h) | ℚ(ζ), g = σ_5 and g = σ_3 | 2 ≤ 3; for σ_3 also K′ = ℚ(i): 2 ≤ 2 | holds | none |
| 1.2(j)–(l) | x = 2 in ℚ(i) | conjugates coincide below the radius; p·rad^(idx−1) = p^(1/idx) > 1 | routes sound | none |
| §4a.4(i)–(iii) | ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ) | 8 = 2 + 2·3; 1/4 ≤ 1/2 ≤ 5/4; term valuations ≡ i − 1 mod r | holds | none |
| §4a.4(iv) | U = {1, 7}, {1, 5} | (2+2+1+1)/4 = 3/2; (2+2+0+0)/4 = 1; pinned form e(N/F)·d(F/K) = Σ | holds | none |
| §4a.4(v) | ℚ_2(ζ); ℚ_2(i, ζ_3) with a Frobenius lift | j = 3; outside G_0: 1 ≤ 0 false | g ∈ G_0 needed, stated | none |
| §4a.4(vi) | U = 1, U′ = {1, 7}, σ = 5; non-normal U | 6 = 4 + 2; the divisibility argument uses no normality | holds | none |

## Verified sound

- Declarations read: 17 (1 instance, 7 definitions, the structure `Pads` with 13 fields, 7 theorems), each against its elaborated type and its README statement; no section variables are used, so no binder is lost. No `set_option`, no sorry'd data, `theorem` throughout, four module imports.
- Headline theorems (the class and 1.3; the contact formula; idx = e_𝔭 and the contact sum; the sharp extension bound; the sum formula; the last break): all stated, none through a stand-in; `localDiffAt` is the equal quantity (v_𝔭(𝔇_K)/e_𝔭)·log p, as the docstring says. No padding: none of the seven theorems follows from one library lemma.
- Targets read: 1.1(a) laws 1–13 and (c); 1.2 Notation, (a)–(l), (b′), (e′), Remark; 1.3; the unit §4a.4(i)–(vi). All routes checked step by step; no unowned input, no cycle (1.1 ← nothing; 1.2 ← suppliers; 1.3 ← 1.1, 1.2).
- Checks tested: 6 (1.1) + 9 (1.2) + 3 (1.3) + 5 conventions witnesses + 6 (unit); all values recomputed, none false or vacuous.
- Locators verified: OAI26TSF Definition 2.3 (p. 18), Definition 2.7 (p. 20), the paragraph on pp. 20–21 (OAI26TSF lines 853, 971, 981–1014; running head of p. 21 read); OAI26lib API.lean (class Pads, 13 fields in the README's order, and the 11 consequences), Global.lean (pads, diffLog_avg_up, diffLog_sup, diffLog_le), Contact.lean (cost, Uniform.cost, cost_lb, diff_eq, diff_lb, diff_zero_iff), Extension.lean (relative_log, derivative_le, extension_rel), Join.lean (last_break), Discr.lean (discr_sum, diffLog_avg).
- Pinned declarations opened: 22 of Tau Ceti and 9 of Mathlib named by the README and the unit, all present with the stated content.
- Sibling citations checked: 17 rows above. Ownership: no roadmap on main or open, and no pinned declaration, states the class, the inertia-orbit lemmas, subadditivity of normalized differents or the compositum bound for root discriminants; no fully qualified Lean name is shared.
- Policy: the pull request changes only the package folder (README, Suggested.lean, metadata, sources, additions, report); no pull-request numbers, process words or machine paths in the README, the Lean file or the unit.
- Dependency check: `depcheck: 173 roadmaps, 1005 edges, 0 problem(s)`.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: 31 sections compared (board issue 42587: scope, statuses, owned elsewhere, notation, §1(a)–(c) with route, needs, source, check, status; §2 opening, (a)–(l), route, remark, needs, source, check, status; §3; the end goal); departures: none. Carried by following the board's placement: (A2) at RamificationOfCompleteDiscretelyValuedFields §4a.4 (filed at §3a.1), (A1) at LocalDifferentsThroughEmbeddings §3.5(e) (filed at Part I §6). The filed pointers "cited in ReductiveGroupsPartII §RG2.0.4" and "cited in RamificationOfCompleteDiscretelyValuedFields §4a.3" for two Tau Ceti names are carried as the pinned declarations themselves.

## Not verifiable

- Serre1979 (I §6 Prop. 18; III §4; III §6 Prop. 13; IV §1 Props. 2 and 4): uncertified, text not held; the four locators agree with those RamificationOfCompleteDiscretelyValuedFields gives.
- OAI26lib files not in the cache (Defs, Orbit, Radius, North, Expansion, Columns, Det, Fiber, Relative; RC/Place/Wild): the declaration names cited from them were not opened.
- No Lean was run in this pass; elaboration rests on the supplied elaborated signatures.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses names and statement shapes of openai/math, lean/OAI/NumberTheory/ShaFiniteness/Pad/API.lean (`Pads`, `pads`, `ur`, `inertia`, `uniformizer`, `residue`, `localDiff_nonneg`, `localDiff_map`, `unram_iff`); that repository is Apache-2.0 with an unfilled copyright line.
- **Not tested.** Serre, *Local Fields*, was not read (paywalled, settled as uncertified); wording and locators were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "83a96565293aa70380cbf26101d74ce5fedfb69b", "job": "RT-LocalDifferentsThroughEmbeddingsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
