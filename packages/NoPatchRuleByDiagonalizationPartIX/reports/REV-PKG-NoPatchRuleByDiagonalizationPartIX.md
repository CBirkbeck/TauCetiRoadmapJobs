<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8003108639 -->
Review (claude) of 6b3c963

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source (the 15 sampled sections and the module headers of D/SeparatorGraded.lean, D/MesoSpec.lean, D/SeparatorMeso.lean, D/PhaseALoom.lean and D/PhaseA.lean), none shared: the source is Lean code and the README is prose in its own words; largest share OAI26lib, 37 of 37 sections; contents compared with the module list of OAI26lib: Layers 1–11 correspond closely to its modules, in an order that the dependency lines force (2.2 needs 1.2 and 1.3; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.1–6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2; 11.1 needs 10.1), the library having no linear contents; Layer 0 and the split of D/PhaseA.lean over Layers 8 and 11 are the roadmap's own.

**Research link:** the routes of (GA), (MS) and "compression implies phase A" are inputs of the failure of the patch rule (OAI26lib, FunctionFieldBSD/SpectralPrices/NoPatch.lean, `no_patch`, read here), which the README's Summary says serves the statements on divisor classes of surfaces over finite fields and on Ш and rank of the OpenAI Math Release preprints (2026); rests on the README and that file.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by the OpenAI mathematics collection (openai/math, commit 25d68c0, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (combinatorics of maps and Boolean circuit complexity); no cited repository is the pull request author's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "One bonus" of 6.3 gives the gate's limit as l(δ) − g(δ)·i, but the gate accepts cost(δ) ≤ l(δ) + g(δ)·i

   A reader who uses this Check to fix the sign of the offset gets the opposite convention from the one 6.5 proves, and an implementer who tests the definition of the loom of a bus against it would reject the correct definition.

   The Check (README, section 6.3, line 597) says that with the bonus at every marked record "6.5(i) would compare the cost with N·l(δ) − N·g(δ)·i instead of the limit l(δ) − g(δ)·i that the gate accepts". By NoPatchRuleByDiagonalization §3.4 the gate accepts (j, c) when c(δ) + g(δ)·j ≤ l(δ); a deal is accepted at j = −i (6.4), so the gate accepts cost(δ) ≤ l(δ) + g(δ)·i. This is also what 6.5(i) states (total charge cost(δ) − g(δ)·i − l(δ) ≤ 0) and what the library has (OAI26lib, D/PhaseABus.lean, `offset` = slope·shift − limit with shift i = −i, and `accepted_iff`). The roadmap's own instance refutes the sentence: in the Check "The sign of the offset" of 6.5, g(δ) = 1, l(δ) = 0 and i = 2 give acceptance exactly when c(δ) ≤ 2 = l + g·i, while l − g·i = −2. The first half of the sentence is right (the total charge would be cost(δ) − N·(g(δ)·i + l(δ))), and it gives the comparison cost(δ) ≤ N·l(δ) + N·g(δ)·i, not N·l(δ) − N·g(δ)·i.

   The smallest change: write "would compare the cost with N·l(δ) + N·g(δ)·i instead of the limit l(δ) + g(δ)·i that the gate accepts". At g = 1, l = 0, i = 2 this reads 2N against 2, in agreement with 6.5. No statement, route or Lean declaration is affected.

**Summary.** The package is sound in its statements, its sources and its supply: every sampled locator holds, the 46 budget inequalities and the ledger of grades recompute, the Lean file elaborates with `sorry` as its only warning, and the filed text is carried without departure. One sentence must change before acceptance: the Check "One bonus" of 6.3 states the limit of the gate with the wrong sign, against the roadmap's own Check in 6.5. There are three small corrections and no format note, none blocking.

## C01 — In `Suggested.lean` the two statements of Layer 11 each follow from the other in one term

`phaseA_of_compressionProperty_of_sparseMinorClass` (11.2) is closed by `exact phaseA_of_compressionProperty φ hSR (msClass_of_gaClass gaClass)`, and conversely 11.1 follows from 11.2 by discarding the hypothesis (MS); both were elaborated on a copy of the file. So one of the two asks an implementer for nothing beyond the other four theorems. The README rightly keeps both 11.1 and 11.2 as targets (11.2 has a three-line route). In the Lean file it would be enough to keep one: 11.1 is the filed statement and the input (I3_φ) that the base roadmap names, so the natural repair is to delete the declaration of 11.2 from `Suggested.lean` and drop its "Lean: …" sentence in 11.2 and its line in the module docstring.

## C02 — Section 6.1 lists the library's `header_len` under "Proved in", but the library proves ℓ_h ≤ 3L + 2 and the section states ℓ_h = 3L + 2

OAI26lib, D/HostCodec.lean has `pin_len : … ≤ 2·L + 1` and `header_len : … ≤ 3·L + 2`. The equality stated in 6.1 is true (D + 1 = 2^(2L) + 1, so ⌈log₂(D + 1)⌉ = 2L + 1, as the Conventions compute), but by the convention "Reading the library" a reader takes "Proved in OAI26lib at …" to mean that the library has the statement of the section. One clause would settle it, as 5.2 does for its bound: "the library proves the bound ℓ_h ≤ 3L + 2; the equality is the witness of the Conventions".

## C03 — The Check of 4.2 cites NoPatchRuleByDiagonalizationPartIV §4.1 for "at cost 0 only the zero vector is emitted", which that section does not state

Part IV §4.1 states monotonicity, pullback, composition with easy maps and padding; that the zero vector is emitted at cost 0 is the opening of its §4.2 and NoPatchRuleByDiagonalization §1.4, and "only" holds by the definition of an emission in NoPatchRuleByDiagonalization §1.4 (at most k slots, so none at k = 0). Point the parenthesis at NoPatchRuleByDiagonalization §1.4. The Check itself is true.

## Questions for the author

- The Checks "Random multisets (computed)" of 4.1 (5,000 multisets, 3,820 balanced) and "Random maps (computed)" of 4.3 (3,000 maps, equality in 1,280) do not say how the samples were drawn, so the counts cannot be recomputed; a share of 76% balanced multisets suggests that balanced ones were generated on purpose. Would one clause on the sampling be possible? The statements they test were checked here by their routes and on the two-term instances.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M8) | exponents of 2 at T > 10^5000 | M2: 1 + 2·10^900·T ≤ 10^902·T; M4: (45056·10^905 + 10^902)·T + 3 ≤ 10^950·T, ratio 10^950/4.5056·10^909 ≈ 2.22·10^40; M5: 10^24·2^170 ≈ 1.4966·10^75, 10^24·2^250 ≈ 1.809·10^99 ≤ 10^100 < 10^24·2^255 ≈ 5.79·10^100; M7: 10 + 10^902·T ≤ T² ≤ 2^T | hold | none |
| 0.2 (L1), (L2) (sampled) | v at its maximum; c, d at their maxima | L1: left ≤ N·2^(1 + (peak + 10^20)·T), right N·2^((peak + 5·10^899)·T), exponent gap (5·10^899 − 10^20)·T − 1 > 0; right side: 2·gap + peak − 15·10^899 = peak + 5·10^899. L2: left ≤ 8C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)·T), gap (5·10^899 − 1)·T − 3 > 0 | hold | none |
| 0.3 (A1)–(A6) | — | A1: 3L + 2 + B(peak + 10^6) ≤ 2·B(peak + 10^6) ≤ B(peak + 10^10); A2: D + 1 = 2^(2L) + 1 ≤ 2^(2L+1); A6: 81·B(4·10^1200) ≤ B(10^1300) | hold | none |
| 0.4, 0.5 | count and leading monomials | 2 + 6 + 10 = 18 and 2 + 8 + 1 = 11; with 8 + 2 + 7 this is 46, of which 8 + 2 + 4 = 14 written; C6 ≤ 4·Q₉²·R₁₀ = 2^(2 + 1.2·10^10·T) ≤ B(10^12); D5 ≤ 49·B(10^100); least margins B(800) (S1) and B(999) (W1) | hold | none |
| 1.1 growth of fuels (sampled) | f(n) = 4096^(3^n); f(n) = 2^(3^n) | first: f(0)³ = 2^36 = f(1), f(0)^32 = 2^384 > 2^36, cubic and not a budget; second: 4096·f(0) = 8192 > 8 = f(1), jump fails; in general 3F + 1 ≤ 4096·F ≤ F² ≤ F³ | holds; both Checks true | none |
| 1.3 (GA) at cubic budgets, `gradedArithmeticAt_of_isCubicBudget`, `gaClass` | f = 4096; k = 0 and k = 1 in clause (1) | costs 4099·8194 = 33,587,206; 8194·28678 = 234,987,532; 4099·8195 = 33,591,305; 4098·8194 = 33,579,012; all < 1024·f² = 17,179,869,184 < f³ = 68,719,476,736; k = 0, 1: no digit, indicator constant, cost 0; budget ⇒ cubic elaborated | holds | none |
| 2.2 ledger of grades | every clause, by max and + 1 | (v) 13, 14; (viii) 13, 14, 15, 16, 13, 18; (iii) 17, 18, 21, 25, 26, 28; (vi) 13, 13, 17, 19; (vii) 20, 21, 24; (xi) 31 → 32 → 33 → 34; (i) 1, 3, 5, 6, 8 | as stated | none |
| 3.1 cheap separator (sampled) | (M, Q, t) = (0, 0, 0) | hypotheses 1 ≤ 2^(f(0)), 0 ≤ 2^(f(0)), 1 ≤ f(0) hold; no label, empty presentation fast at 0, test vacuous; f(8) ≤ f(34) ≤ k | holds; library `cheap` has the same four hypotheses | none |
| 3.3 (MS), `msClass_of_gaClass` (sampled) | the eight budgets against the hypotheses of Part III §7.3 and of 3.1 | (M2)–(M4) ↔ 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K; (M6), (M7), (M8), (M5) ↔ the four of 3.1; 4096·log₂ 1025 ≈ 40965.77 | holds | none |
| 4.1 balance (sampled) | (a,b),(b,a),(c,c),(c,c); (a,b),(a,b),(b,a),(c,c) | charge 0 everywhere, balanced; charge 2 − 1 = 1 at (a,b), not balanced | holds both ways | none |
| 4.3 sparsity (sampled) | one edge, distinct keys and one key | 2 + 2 ≤ 2·2, equality; 0 ≤ 0 | holds | none |
| 5.1 neat, regular (sampled) | one vertex, test always true | woven on all 10 involutions of 4 darts, so not neat | Check true | none |
| 5.2 values of a connected partition | every connected map on ≤ 3 vertices, every κ into 3 values (recomputed) | 10, 764, 140,152 maps; 10, 664, 119,232 connected; 3,225,270 cases, 0 violations, equality in 914,214; two stub vertices: 2 values, cross 0 | holds | none |
| 5.3 soup of a cut (sampled) | M = 0; the tickets | M = 0 forces no label: no valid multiset on either side, both values 0; ticket signs: +1 at (1, p, β), −1 at (0, p, β) for a marked row, the opposite for a processor | determines the object; Lean `soupOfCut` agrees with the library's `CutParams.soup` | none |
| 5.4 validity, value, smallness (sampled) | two marked labels at p (three cases); empty multiset | charges 2 − 1, 1 − 0, 2 − 0 > 0; 0 + 1 > 0 at (0, p, x(p)); (iii): margin 2^((5·10^899 − 1)·T − 3) | hold | none |
| 6.1 headers, queries, calls (sampled) | lengths; two calls with different pins | L + 1 + (2L + 1) = 3L + 2; ⌊log₂(D + 1)⌋ = 2L digits miss the pin 2^(2L); pins read at the origin's header | holds | C02 |
| 6.3 loom of a bus | g = 1, l = 0, i = 2 | gate accepts c ≤ 2 = l + g·i; the Check says l − g·i = −2 | Check false | R01 |
| 6.5 value of the loom (sampled) | g = 1, l = 0, i = 2; i = 3, c(τ) = 1 | charge c − 2 ≤ 0 ⇔ acceptance of (−2, c); exponent −2, ω = 1/4 dyadic, 0 modulo 2 | holds | none |
| 7.1 extraction (sampled) | n = 0 | no slot, pins of neighbours not compared: n ≥ 1 is used and holds at a scale | holds | none |
| 7.2 runs (sampled) | n = 2, contents [k = 0] | satisfy c_p(j, k) = c_ν(j, k) but 1 = c_p(j, 0) ≠ c_ν(j, 1) = 0: the reversal is needed | Check true | none |
| 8.2 host regrouped (sampled) | F = 0 | both sides 0; the identity is the definition of F_φ with S(q(u)) = F(u), q injective | holds | none |
| 8.3 error budget | k = N·B(z), l = 2, n = N·B(z)·B(1) | k + l ≤ n is (A4); err(2) = 1/4 | holds | none |
| 11.1, 11.2 (sampled) | one-term probe | 11.2 closes from 11.1, 3.3, 1.3; 11.1 closes from 11.2 | hold | C01 |

Context of the Lean statements: all seven theorems carry their hypotheses as explicit binders (the loom, the scheme, the naming, injectivity and regularity in Layer 5; the classes in Layers 3 and 11); the elaborated signatures agree with the README statements. The one-tactic probe (`rfl`, `simp`, `trivial`) fails on the first six theorems.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1–0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | 10^5000 ≤ f < T, B, L, N, n, D |
| 0.1–0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b), below h = 10^5000 |
| 1.1 | NoPatchRuleByDiagonalization §§1.4 and 4.1 | yes | yes | budgets and the four words |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | amounts |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2 and 2.3 | yes | yes | costs k + l + 1, k + 1, #I(k + 1), len c·(k + l + 2) as used |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§3.3 and 3.4 | yes | yes | (n + 2)(k + l + 2), (n + 2)(k + l + 3(n + 2)), (n + 3)(k + l + 3), 3(⌈log₂ m⌉ + 3) |
| 1.3 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (GA) is §2.2(f) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2 and 2.3 | yes | yes | len c + 1 for short codes |
| 2.1 | NoPatchRuleByDiagonalization §1.4; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3 | yes | yes | carriers of the labels |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3 | yes | yes | the tests whose grades are computed |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | key κ_t |
| 3.2 | NoPatchRuleByDiagonalization §§1.3 and 4.1 | yes | yes | its Check has this budget |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | the three hypotheses, t = 4096b |
| 3.3 | NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (MS) is §2.2(g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §§2.3 and 4.2; NoPatchRuleByDiagonalization §1.4 | yes | yes | single entries at k ≥ 1, sums |
| 4.3 | NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads on finite sets; Mathlib for any set |
| 5.1 | NoPatchRuleByDiagonalization §3.5; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 5.2 | NoPatchRuleByDiagonalization Layer 2; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps stand in the layer's opening, which has no section id |
| 5.3 | NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5 and 4.1 | yes | yes | |
| 5.3 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | soups; schemes (e) |
| 5.4 | NoPatchRuleByDiagonalization §§2.3, 3.3 and 3.5 | yes | yes | (a)(i) of §3.3 |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1; NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | environment sockets; (M3) |
| 5.4 | ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | type A; loads |
| 6.1 | NoPatchRuleByDiagonalization §§1.3, 1.4 and 3.1; NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | wirings |
| 6.2 | NoPatchRuleByDiagonalization §§3.3 and 3.4 | yes | yes | kits, gates |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | acceptance c + g·j ≤ l |
| 6.5 | NoPatchRuleByDiagonalization §§3.4 and 3.5; NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3 | yes | yes | §1.3 has "at most one root" |
| 7.1 | NoPatchRuleByDiagonalization §§3.3 and 3.4; NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a) constancy |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M2) |
| 7.2 | NoPatchRuleByDiagonalization §§3.3, 3.4 and 4.1; NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (b), (c): limited by 2^L·L |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.1 | yes | yes | distinct sockets at distinct darts |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4; NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | (b + k + 6)⁴, w + 10; B(peak + 10^9) |
| 8.1 | ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes | fast hosts |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | pin counts |
| 8.3 | NoPatchRuleByDiagonalization §§1.2 and 3.4 | yes | yes | (b)(ii) with k + l ≤ n |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bounds of a compression at t = 100 |
| 9.2 | NoPatchRuleByDiagonalization §§1.4 and 3.5 | yes | yes | |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3 and 3.4 | yes | yes | 1.8(b): one gate when len c ≤ r |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1; NoPatchRuleByDiagonalization §1.4 | yes | yes | headers at B(10^9) |
| 10.1 | NoPatchRuleByDiagonalization §4.1; ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §§1.5, 2.2, 2.3, 3.4, 3.5 and 4.2 | yes | yes | ν for m ≥ 2^(len c) |
| 11.1 | NoPatchRuleByDiagonalization §§3.4, 4.2 and 4.3 | yes | yes | (I3_φ) names this part |

All of these roadmaps are open pull requests that add a new roadmap folder and stand earlier in the merge order; each was read at its head. NoPatchRuleByDiagonalizationPartX, named as a consumer only, is a package on the board and later in the order.

## Checks run

Dependency check: `depcheck: 97 roadmaps, 422 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Section check: `sections: 0 finding(s)`; the citations of the nine roadmaps not on main were read against the heads of the pull requests that add them.

Elaboration of `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` from the content repository: seven warnings "declaration uses `sorry`", nothing else. No `set_option`, no sorry'd definition, no `lemma`.

## Duplication and ownership

Searched by object, on main and at the open heads: the environment presentation, socket charges, cubic budgets, regular looms and neat labellings, the soup of a cut, the count of values of a connected partition, the loom of a bus: no other roadmap states them. (GA), (MS) and (I3_φ) are named in NoPatchRuleByDiagonalization §§4.1 and 4.3, which assigns their routes to this part; PlanarPricesInPositiveCharacteristic §2.2(f), (g) and §2.4 and ArithmeticTensorPricesPartII §8.1(d) state them with outlines or locators, and the README says so. NoPatchRuleByDiagonalizationPartIV §8.2 states no budget inequality as a target, so Layer 0 restates nothing. The definitions that `Suggested.lean` restates from the suppliers (46 compared with the file of NoPatchRuleByDiagonalization, and the kits, slabs, compressions, cuts and schemes with that of NoPatchRuleByDiagonalizationPartVIII) agree with them word for word, in this roadmap's own namespace; the pinned Mathlib and Tau Ceti have none of them. The package adds nothing to a supplier.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIII; shared: the classes (GA) and (MS) and the input (I3_φ), named by NoPatchRuleByDiagonalization (owner of the statements as named classes) with their routes owned here, as both texts say; nothing else shared.

## Headline theorems

From the Summary: phase A given (SR) (11.2) and its form (I3_φ) given (SR) and (MS) (11.1); graded arithmetic at every cubic budget and the class (GA) (1.3); the mesoscopic separator (3.3); the soup of a cut, value and smallness (5.4(ii), (iii)). All are stated in `Suggested.lean`; none is declared not statable. Padding: C01 only.

## Copyright, licences and scope

Source independence: 20 passages compared with 1 source (the 15 sampled sections and the module headers of D/SeparatorGraded.lean, D/MesoSpec.lean, D/SeparatorMeso.lean, D/PhaseALoom.lean and D/PhaseA.lean), none shared: the source is Lean code and the README is prose in its own words; largest share OAI26lib, 37 of 37 sections; contents compared with the module list of OAI26lib: Layers 1–11 correspond closely to its modules, in an order that the dependency lines force (2.2 needs 1.2 and 1.3; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.1–6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2; 11.1 needs 10.1), the library having no linear contents; Layer 0 and the split of D/PhaseA.lean over Layers 8 and 11 are the roadmap's own.

Research link: the routes of (GA), (MS) and "compression implies phase A" are inputs of the failure of the patch rule (OAI26lib, FunctionFieldBSD/SpectralPrices/NoPatch.lean, `no_patch`, read here), which the README's Summary says serves the statements on divisor classes of surfaces over finite fields and on Ш and rank of the OpenAI Math Release preprints (2026); rests on the README and that file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by the OpenAI mathematics collection (openai/math, commit 25d68c0, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (combinatorics of maps and Boolean circuit complexity); no cited repository is the pull request author's.

## Verified sound

- Sources: the 15 sampled sections checked against the text of OAI26lib at the declarations named (D/SeparatorGraded.lean, SeparatorMeso.lean, MesoSpec.lean, SocketCharge.lean, PhaseALoom.lean, SeparatorSpec.lean, PhaseABus.lean, HostCodec.lean, PhaseAWeave.lean, PhaseA.lean, Final.lean, and SpectralPrices/NoPatch.lean): statements, hypotheses and constants agree; the differences the README declares (cubic budgets, any set of keys, any scheme, cross/2 + 1, 11.2) are stated as its own. No locator was flagged as unverified by the author.
- All 46 inequalities of Layer 0 recomputed; every Check recomputed (one false: R01); the exhaustive Check of 5.2 rerun (914,214 equalities, no violation).
- Library declarations opened at the pin: `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (Mathlib/Combinatorics/SimpleGraph/Acyclic.lean; it concludes Nat.card V ≤ Nat.card G.edgeSet + 1), `Finsupp.support_add` (Mathlib/Algebra/Group/Finsupp.lean), `Multiset.map_univ_coe` (Mathlib/Data/Multiset/Fintype.lean), `Nat.clog` and `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `Nat.testBit_eq_false_of_lt` (Mathlib/Data/Nat/Bitwise.lean), `Finsupp` (Mathlib/Data/Finsupp/Defs.lean).
- Every backticked name the README gives as its own is declared in `Suggested.lean`; no process residue, machine path or pull-request number in the README, the Lean file or the manifest; `metadata.toml` has `core = true` under math.CO, which fits.
- Downstream use: (I3_φ), 6 clauses: reading → NoPatchRuleByDiagonalization §1.1 (`Reading`); (SR) → §4.1 and PlanarPricesInPositiveCharacteristic §2.2(b) (`SparseMinorClass`); (MS) → 3.3 (`MSClass`); CP_φ → NoPatchRuleByDiagonalization §3.4 (`CompressionProperty`); PA_φ → §4.2 (`PhaseA`); fast hosts, soups of type A, nearness → ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalization §§1.2, 3.1. Stated in Lean and elaborated.
- Downstream use: the class (GA), 3 clauses: budgets → NoPatchRuleByDiagonalization §4.1 (`IsBudget`); the four clauses → 1.1 (`GradedArithmeticAt`); costs → NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4. Stated in Lean and elaborated.
- Downstream use: the class (MS) given (GA), 4 clauses: separator schemes → PlanarPricesInPositiveCharacteristic §2.2(e) (`SeparatorScheme`); the constants → NoPatchRuleByDiagonalization §4.1; fast, easy, derivable → §1.4; the environment presentation → 2.1 (`Presentation.env`). Stated in Lean and elaborated. The socket charges that NoPatchRuleByDiagonalizationPartX takes are 4.1 and 4.2.
- Filed text: 11 sections compared; departures: none. The filed lettered citations follow the cited texts to their present ids (PlanarPricesInPositiveCharacteristic §1(b)(d_m) of board issue 40917 is cited as §2.4 (d_m), where that roadmap has it). Beyond the filed text: Layer 0 as a layer, cubic budgets, any keys in Layer 4, any scheme and (iv) in 5.4, the sharp count of 5.2, 11.2, and the Checks of 0.1, 0.4, 0.5, 1.1, 2.1, 3.2, 4.2, 5.1, 6.1, 6.3, 6.5, 7.2, 8.1, 8.3, 9.3; all true except the Check of R01.

## Not verifiable

- The counts of the two random Checks (4.1 and 4.3): the sampling is not described.
- The cost clauses of 9.3 and 10.1 are outlines by the roadmap's own statement; their closing inequalities were recomputed, the intermediate cost formulas were compared with Part IV's rules but not with a built library (the library was read as text, not built).
- Automatic checks set aside as false positives: the names reported as occurring nowhere in the pinned libraries are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline rests on the unrefereed formal library openai/math (commit 25d68c0); in scope by maintainers' decision 1, as the `Scope:` line records.
- **Arrangement.** Layers 1–11 match the library's modules nearly one to one (README Dependencies; OAI26lib folder Diagonal); judged forced by the dependencies, since a Lean library has no contents order.
- **Licence.** The source is Apache-2.0 with an unfilled copyright placeholder (manifest `version_note`); the README restates and quotes no line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6b3c963682c4a8bc74725ecb9716042a3246fb60", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
