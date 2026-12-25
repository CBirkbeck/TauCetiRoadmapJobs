<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45024#issuecomment-8075070983 -->
Review (claude) of 09e7c38

Verdict: needs_changes

**Source independence:** 17 passages compared with 3 sources (fourteen docstrings of OAI26lib beside 1.1–1.4, 1.6, 1.7, 2.8, 2.9, 2.11, 3.14, 3.15, 4.18, 4.19 and 5.24; the statement and the data paragraph of Theorem 9.27 of OAI26TSF; Proposition 3.43 of OAI26BSD), none shared beyond six consecutive words that name a theorem; largest share OAI26lib, 27 of 39 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: independent, the order of the layers being forced by the needs named above.

**Research link:** 5.24 is the formal library's form of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Consistency of (g) and (i)" of 1.3 evaluates the translate at single symbol points, which the translator's definition does not allow, and attributes this to a section that does not state it

   A reader of the Check concludes that T x_h is a pointwise function of x_h and of the motor's bits, and that the pair with the motor's symbol determines the seats pointwise; an implementer who tries to prove 1.3(c) that way is stuck, because the function does not exist. The Check (1.3, line 162) says "T x_h is 0 at a symbol point where the motor's bits are 0 and in general not 0 where they are 1 (SimultaneousArithmeticRealizationPartII §4.11(b))", builds two symbol points from this, and ends "Only the pair together with the motor's symbol determines (x_h, y_h), through y_h = z_h − σ·T x_h".

   How I know. SimultaneousArithmeticRealizationPartII §4.11(b) defines each ear of T_w f off row 0 as a beam, and proves that T_w f is tuned, live where f and w are, and linear up to ≡; it states no value at a point. By ActivationOfProjectedProductsPartII §4.16(d) the beam is proj_J(x·ȳ), and by its §3.12(c) the angular projection is trim(t_J, origin(x), x): at a face where the sector is split, it replaces the signal by "the first coordinate of the split pad" at it. By ActivationOfProjectedProducts §1.1(c)–(d) with ActivationOfProjectedProductsPartII §2.6(a), that pad is the symbol of a declaration, a coordinate of Ω with alphabet ℤ/m × ℤ/m, not a function of the value of the signal. So at an ear where the projection takes a split, with g = ear(x_h)·(gas bit) not constant and a its first declaration, the ear of T x_h at ω is a coordinate of ω(a). Ω is the product over all spots, so there is ω with all motor bits 0 and that coordinate equal to 1: the translate is not 0 there. In the same way two points that agree on x_h, z_h and the motor's symbol and differ at ω(a) have different y_h (whenever both values of y_h occur), so the pair with the motor's symbol does not determine y_h pointwise either. The only vanishing the suppliers state is beam_J(0, y) ≡ 0, for the zero signal and up to agreement; the library proves exactly that (OAI26lib Gate/Drum/Beam.lean, `beam.zero`, an `Agree` statement, lines 51–55 of the extraction). The roadmap's own Check of 1.2 says it correctly: "At x = 0, T x ≡ 0". I did not determine at which ears of the translator the projection takes a split; the Check's sentences are unconditional, and for a site of row i and the product of a signal on the site of row i − 1 with the fuel bit a split is the general case.

   What is true, and what route (c) uses, is the statement about liveness: T x_h is live where x_h and the motor are (SimultaneousArithmeticRealizationPartII §4.11(b)), so y_h = z_h − σ·T x_h is live at the pair and the gas, and the two feet know each other (the library's `recover` in Gate/Hinge/Poster.lean argues so, with `pass_live`).

   The smallest change: keep the first sentence of the Check and replace the rest by "The bound is not a statement about the pair alone: route (c) recovers the seats from the pair together with the gas, T x_h being live where x_h and the motor are (SimultaneousArithmeticRealizationPartII §4.11(b)), so that y_h = z_h − σ·T x_h is live at the pair and the gas." This wording asserts nothing about values at a point, so the instance above no longer contradicts it. The third Check of 1.1 has the same looseness in a counterfactual ("would be a function of x_h and of the motor alone"); "would be supported on the roots of x_h and of the motor" says what is meant.

**Summary.** Both findings of the first round are repaired as asked, and the fifteen sampled sections, the headlines and every supplier section I opened agree with the design. Changes are needed for one finding, in the passage the repair of the first finding wrote: the Check of 1.3 now argues with values of the translate at single symbol points, which the supplier's definition of the translator does not give and its cited section does not state. There are one small correction and one format note, neither blocking.

## The earlier findings

- **F01 (the Check "Consistency of (g) and (i)" of 1.3): repaired as asked, and the new text needs R01.** The false clause ("(x_h, z_h) determines (x_h, y_h)") is gone. The Check now reads "Since gain(h) ≥ 0 and arm > 0, (i) forces H(pair_h) ≥ 2·e(p), the lower bound that (g) gives at the open frame", which is correct (table below), and continues with a pointwise counterexample and the sentence "Only the pair together with the motor's symbol determines (x_h, y_h)". That continuation is the subject of R01.
- **F02 (unsigned supplier citations): repaired.** Eight suppliers are signed on the *Needs:* lines and in the Dependencies paragraphs (for example "SimultaneousArithmeticRealizationPartII §2.5; SimultaneousArithmeticRealizationPartII §3.6" in 1.1). The section check now reads thirteen suppliers at their heads and reports no finding (output below). The parent stays unsigned, as the first round allowed: see C01.
- The small corrections C01–C08 and the notes N01–N03 of the first round are applied; I checked each changed passage (table below; the Shannon pairing of Scope against EntropyAndSourceCoding §1.4 at the head that adds it, the splitting statement against SimultaneousArithmeticRealizationPartIV §2.5(b), the tensorization against its §3.8(e), `perform` against the library file).

## C01 — The 46 citations of the parent roadmap are still written without a section sign, and no tool reads an edge to it

On the *Needs:* lines and in the Dependencies paragraphs the parent is cited as "SimultaneousArithmeticRealization 3.13", "SimultaneousArithmeticRealization 2.10" and so on (2.8, 2.9, 2.10, 2.11, 2.12, 3.13, 3.14, 3.16, 4.17, 4.20, 5.21, 5.22, 5.23, 5.24), in a roadmap that has sections 2.9–2.11 and 3.12–3.15 of its own. The dependency check names four suppliers outside the merge order and does not name the parent, so the edge to it is not read. The first round allowed this until the parent can be read, and that is still the state: on a copy with these citations signed, the section check gives 23 lines of the form "SimultaneousArithmeticRealization §3.15: no roadmap has that name". The parent is neither on main nor an open roadmap pull request; it is a design under review on the board. The package stage should sign the 46 citations as soon as the parent has a roadmap pull request, and resolve them again then. I resolved them against the parent's design at one of its board submissions (see "Not verifiable").

## N01 — In the Conventions, "The sign of a hinge" names the hinge of 4.18 "(left z, right x, motor f, sign −1)" with "z = note_x − T_f note_z"; in 4.18 the seats are w and z and the route writes "(left z, right w, motor f, sign −1)" and note_w. Use one letter.

## Questions for the author

- Is there an ear of the translator at which the angular projection takes no split (the origin of ear(x_h)·gas lying in the site of the target row)? I could not settle it from the sections I read; R01 does not depend on the answer.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no `set_option`, no Lean file at this stage. The plan has 5 layers, 24 targets with ids equal to the README's section ids, 25 tests, an empty `gaps` list, and no `gap:` prerequisite; the README has no "must provide" line.

**Sources: the seeded sample, read in the formal library at commit 25d68c0** (the extractions in the sources cache; a new fetch answered "HTTP 503", so I used the cached texts, which carry the commit in their header).

- 1.1: Gate/Hinge/Triad.lean: `Hinge` (two seats, a motor, three inequalities of roots, a sign), `z := y + push`, `gain := z.H − p.e`, `base`, `gain_nn` (data processing with the zero homomorphism), `Pile.Steady`, `.mono`, `.full`; (d) is `Pile.Steady.rate` in Gate/Hinge/Turn.lean.
- 1.2: Gate/Hinge/Turn.lean: `bend`, `bend_pair` (second term `z.pair (v + turn (!j) u)`, fee `s^8·c.vol`).
- 1.3: Gate/Hinge/Poster.lean: `sum_ht` (= p.ht + p.ht), `triple`, `rolls`, `recover`, `center := tap gas (−1) + tap pair`, `center_good`, `center_H`; Gate/Hinge/Wind.lean: `arm := 2/v`, `previous`, `moved (l d c)` with c ≤ l(1 − q) + d·q, `tail` (bid −2e − fuel), `head` (at (0, 1, arm)), `incline`, `spin` (= (i)); Gate/Hinge/Open.lean: `credit`, `credit_large`, `credit_nn`, `cut` (k unrestricted), `value`, `drop`. This file group was not compared line by line in the first round; it is now.
- 1.4: Gate/Hinge/Loot.lean: `Loot` (cost, rate, drop, fee) and `collect`.
- 1.6: Gate/Hinge/Toll.lean: `duo`, `duoDeck := (x.pile.prod (haze.prod haze)).map duo` (the association the repair wrote), `ask_duo` (ent/E/2), `squeeze`; Gate/Hinge/Winner.lean: `test_low`, `winner_steady` (dust^64, #I ≤ H², vol dst ≤ H², dust^8).
- 1.7: Gate/Hinge/Flat.lean: `launch` (2·(vol/N), vol ≤ H²), `display_sum`, `Steady.flat`.
- 2.8: Gate/Tag/Print.lean: `mist`, `fog` (ε^100000, ε^10000 times D/Z), `page_fee`, `Marked`, `Manuscript`, `publish` (k ≤ 2, E s = k·E r, w ≤ N^10; k·ht ≤ Σ ht, H ≤ k·e + ε^16; under WAPI with an estate).
- 2.9: Gate/Tag/Ink.lean: `Ink`, `Marked.ink` (WAPI, estate), `Ink.draft` (PrismAPI, WAPI omitted), `Ink.dye` (m + 2ε, e^(w + N/2), mist).
- 2.11: Gate/Tag/Poster.lean: `slotPlay`, `playPair`, `slotBlock`, `playBlock` (coefficients a(z, u, y)), `poster_slot` (PrismAPI only, a scalar), `poster_play` (WAPI, estate, a signed cell table). Not compared in the first round; it is now.
- 3.14: Gate/Run.lean: `nil_steady` (vol ≤ M_I, dust), `Theater.House.rolling` (WAPI), `origin` (dust^64), `winner` (scope H², dust^8), `social`, `Script.Play.steady` (plain keys, dust).
- 3.15: Gate/RunInitial.lean: `Script.play` (WAPI, PrismAPI; fill from rolling, the initial supplies and the fountain; then play).
- 4.18: Gate/Trip/Steady.lean: `absorb`; the hinge is ⟨z, x, f, …, false⟩, the table case uses `quality` and the band's `absorb`.
- 4.19: Gate/Trip/Cash.lean: `cost`, `Soft`, `point_cash`, `pay`, `pay_lot` (the house only through `rolling` and `social`).
- 4.20: Gate/Trip/Ready.lean: `ready`, sixteen fields; `issue_price` from `issue_fee … d 0` with leak ≤ s^5 ≤ dust, `issue_leak` from `issue_fee … 0 (−1)`.
- 5.24: Gate/Curtain.lean: `relax` (by `convexHull_mono`), `audience` (inventory as a hypothesis; play, meets, `ready … .bank`, `relax`, `price_readout`, `chorus`, `voice`); Gate/Audience.lean: `fullAudience [WAPI] [PrismAPI] : Audience := audience Inv.Palette.inventory`; Gate/House.lean: `Theater.House` (estate; the activation inequality at every spaceAt), `Audience`; Production.lean: `prismAPI`, `Spectrum.wapi_of_prism`, `Gate.fullAudience`.

**Manuscript locators of the sample.** OAI26TSF: Lemma 9.7 (line 11498, p. 231); Theorem 9.6 (11361, p. 228); Theorem 9.9 (11824, p. 238); Theorem 9.27 (12961, p. 260) with n between e_99 and e_101, M = exp(d^.001), p = d + g, 1 ≤ g ≤ 10·log d (12968–12970) and "at most M distinct places of total weight at most e_14" (12977); Definitions 9.29 and 9.30 (13043, 13046, p. 262); "Bounding the cost of adding a linear image" (13066, p. 262); Section 9.5 (13072, p. 262); "One repetition count for all optimizers" (13491, p. 270). OAI26BSD Proposition 3.43 (3077, p. 63), whose proof cites Theorem 9.27 (3084). All as the README states them. No locator is flagged by the author as unverified.

**Adversarial table** (sampled sections, headlines, every passage the repairs changed, and the section of R01).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) | data processing (PartIV §1.1(d)) with x = y_h, y = σ·T x_h, f = 0; null pile, s = 10^(−6), vol = 1 | 0 ≤ H(z_h) − H(y_h) + 0; gain ∈ [0, 10^(−48)] | holds | none |
| 1.1(c), (d) | e(p) = vol(a); both signs | H(z_h) ≤ vol = e, gain = 0; library `rate` gives e + δ for j = true and false | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0; (b) from (a) | T0 ≡ 0, H equal for ≡ signals: H(z∘ψ) ≤ H(z∘ψ) + s^8·vol c; 0 ≤ s^8·vol c; (z, w − Tu) + (Tx, Tu) = (z + Tx, w) | holds | none |
| 1.3(d), (e) | (0, 1, arm) at q = (1 − s^10)v; (−1, −1, −1) | arm·q = 2 − 2·10^(−60) ≥ 1; −1 ≤ −(1 − q) − q = −1 | holds | none |
| 1.3(g) | bid of `tail`, (f) at k = 1, rebate | open price ≤ −2e − fuel + fuel − credit; 0 ≤ price + H_open, so H_open ≥ 2e + credit ≥ 2e | holds | none |
| 1.3(h) | N = 10^6, row 1; rise(i) = 5i instead | rise(0)(1 − q) − arm·q ≥ 10^7 − 1 − 4 = rise(1); with 5i: 5 ≤ 0 − 4 fails | holds; wrong ramp excluded | none |
| 1.3(i) | gain = 0; gain > 0 | p_τ(C_h) ≤ H(pair) − 2e − fuel, so gain ≤ arm·(H(pair) − 2e) and H(pair) ≥ 2e + gain·v/2 | holds | none |
| 1.3 Check, repaired text | an ear where the projection splits; ω with motor bits 0 and pad coordinate 1 | ear of T x_h at ω = first coordinate of ω(a) = 1, not 0; same (x_h, z_h, gas), different pad, different y_h | pointwise claims fail | R01 |
| 1.4 | full pile | 2·vol a ≤ e(q) ≤ vol(a × a) = 2·vol a | holds | none |
| 1.5 duoDeck, repaired | domain of duo_θ against the deck | (m, (n, n′)) on both; library `x.pile.prod (haze.prod haze)` | types agree | none |
| 1.6(b) | merit = score − dust^8·ramp (PartIV §2.3); H = L = 10^6 | twice the merit inequality with the four hypotheses: dust^8·g ≤ 2·dust^64 + 4L·dust^48 = 2·10^(−384) + 4·10^(−282) ≤ 10^(−96) | holds | none |
| 1.6(c) | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(c) | triangle (PartIV §1.1(e)) with z = x_z, x = T x_u, y = T x_w; H = 10^6 | (e + δ) + (e + δ) − e = e + 2δ; 2·10^(−48) ≤ 10^(−24); 2/N ≤ 2G^(−10000) ≤ G^(−100) | holds | none |
| 1.7 Check, repaired | fountain; the shape with no slots | defect/E ≤ vol − vol = 0; at vol = 0: 0 ≤ dust^4 | holds | none |
| 2.8 | #slots = 1/ε, n = 1, W = ε^101, λ = 2; fee ε^100 instead | 2·ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16; with ε^100: 2ε^(−2) | holds; wrong scale excluded | none |
| 2.9 Check, repaired | ℤ/4 at the pin; widths 0 and log 4 | valMinAbs: 0, 1, 2, −1; width 0: 1 ≤ 1 and 3 > 1; width log 4: 3 ≤ 4 | holds | none |
| 2.9(c) | w = N^10, width n·G | N^10 + n·G ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; 2·#D ≤ 2/s ≤ 1/ε | holds | none |
| 2.11 | 𝒯 = 0; identity scalar; s = 10^(−6) | every coefficient 0, sum 0; Σ_u δ(z, u)·block(i, u) = block(i, z); (1 + 10^(−48))·ε·10^(−120) ≤ ε | holds | none |
| 3.14(a), (f) | vol = M_I | s^8·M_I ≤ H^(−80000)·H ≤ H^(−1); M_I ≤ H², dust^8 ≤ dust, dust^64 ≤ dust | holds | none |
| 3.15 | script with no demands | play = mask supply; fountain has e = vol Pair, ht = 0 | holds | none |
| 4.17, repaired | twin's packet; 𝒯 = 0; a table with an entry 2 | twin = fountain(S r)'s packet mapped by v ↦ (v, v) (PartIV §4.13(b)), same station; note on S(r), duplex on S × S; fix = 0 gives (note, 0) | well-typed | none |
| 4.18 | nil key; sign; table mark | H ≤ s^8·vol ≤ dust; hinge (left z, right w, f, −1): z_h = note_w − T_f note_z; vol S + dust by PartII §6.21(d), rate = vol S | holds | none |
| 4.19 | empty list | Pay reads 0 ≤ spent; spent ≥ ht of a matched pile ≥ 0 by (a) | holds | none |
| 4.20 | clauses (7), (13), (14) of readiness | (7) asks ≤, equality given; (13) \|d\|·leak ≤ \|d\|·dust, leak ≤ H^(1 − 10^10 − 200000); (14) \|0 − (−1)\|·leak = leak | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; convexHull ∅ = ∅, no contract | holds | none |
| 5.24(c), (e) | instances of the library's term | `fullAudience` takes only WAPI and PrismAPI; both hold (PartIII of the pressure laws §§3.8, 4.9(d)) | holds | none |
| 5.24(d) | hypotheses of the two composed statements | wallet bank for every environment, palette and ready expedition, no instance (SimultaneousFeasibilityOfPricesPartIV §5.20); contract for every palette, extra and bank (PartII §5.17(e)) | holds | none |
| Summary, Readiness (repaired) | hypotheses against 3.14 and 4.20(b) | rolling: WAPI and a house; Social and steadiness: PrismAPI as well; activation inequality: in the house | as written | none |

**Supplier citations, resolved at the heads the section check names.** I read, for what each use needs: SimultaneousArithmeticRealizationPartII §§2.5, 3.6(c)–(e), 4.11, 4.12, 4.13, 5.14, 6.18, 6.21 and its (F1), (F2); PartIII §2.7; PartIV §§1.1, 1.2, 2.3, 2.5, 2.6, 3.8(e), 4.13; SimultaneousFeasibilityOfPricesPartII §5.17(e), PartIII §§2.6, 2.7, PartIV §5.20; ActivationOfProjectedProducts §1.1; ActivationOfProjectedProductsPartII §§2.6, 2.8, 3.12, 4.16; ActivationOfProjectedProductsPartIV §2.5 (voices) and its bank arenas; SimultaneousFeasibilityOfPrices §4.17 (plays and threats); EntropyAndSourceCoding §1.4 at the head of the pull request of PressureLawsAndTaggedPacketsPartV. Each states what the README uses of it, with hypotheses that cover the use; the one place where the README says more than its supplier is R01.

**Library names at the pin.** `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean): present. No `structure`, `def`, `class` or `abbrev` named Hinge, Loot, Expedition, Theater, WalletBank, Palette, Pile, Booking, Script, Manuscript or Chorus in the pinned Mathlib or Tau Ceti.

**Dependency check.**

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProducts of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier ActivationOfProjectedProductsPartII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousArithmeticRealizationPartIII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousFeasibilityOfPrices of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
depcheck: 138 roadmaps, 691 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Completeness and organisation.** Every section has its hypotheses, a *Needs:* line, a Locators line and a status; every layer ends with Examples and Dependencies. The order of the five layers is forced by the needs (2.12 needs 1.1 and 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17), and Layers 3 and 5 each draw on several folders of the library. The README does not say it follows a source. No process words, pull-request numbers, LaTeX delimiters or machine paths in the README or the manifest. All three cited works are in the manifest.

**Headlines and downstream use.** The four headlines of the Summary are 5.24(c) with (e), 5.24(d), 1.6(c) with 1.7(c), and 4.20; the Conventions say that none is statable at the pins and name the missing carriers, which is right at the pins (search above). A design has no Lean file, and this lane does not elaborate.

- Downstream use: the realization theorem 5.24(c) (the filed headline; taken as the hypothesis Audience by the planned consumers InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervalsPartVIII, which have filed targets on the board), 6 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; script → the parent's §3.12(d); house → its §3.15(d); booking (shard, cast with Quality and Meets, contract of the palette at extra(x)) → its §3.15(c) with SimultaneousFeasibilityOfPrices §1.7(h); the proof → 3.13, 3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e).
- Downstream use: ready expeditions have contracts, 5.24(d), 5 clauses: environment → ActivationOfProjectedProducts §1.1(a); palette → SimultaneousFeasibilityOfPrices §1.6(c); expedition and readiness → SimultaneousFeasibilityOfPricesPartIII §§2.5 and 2.6; extra laws → its §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h).

**Duplication and overlap.** No object of this roadmap is stated by Mathlib, the pinned Tau Ceti, a roadmap on main or an open roadmap. Screens, notes of seats, the twin, flatness and matched tracks are cited from SimultaneousArithmeticRealizationPartIV and not restated. The composition 5.24(d) is handed to this part by both feasibility roadmaps (SimultaneousFeasibilityOfPricesPartIV, Scope: "Composing the two headline theorems of the family … is done where it is applied, in SimultaneousArithmeticRealizationPartV"; SimultaneousFeasibilityOfPricesPartII, Scope: "to SimultaneousArithmeticRealizationPartV the composition of the inventory theorem with that construction"). No open pull request changes this roadmap or drops an id it cites. Ownership against the open roadmap pull requests was checked by search at their heads.

Overlap check: read SimultaneousArithmeticRealizationPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; the composition of the wallet bank with the inventory theorem is owned by this roadmap, by the two feasibility roadmaps' own scope sentences; nothing else shared.

Source independence: 17 passages compared with 3 sources (fourteen docstrings of OAI26lib beside 1.1–1.4, 1.6, 1.7, 2.8, 2.9, 2.11, 3.14, 3.15, 4.18, 4.19 and 5.24; the statement and the data paragraph of Theorem 9.27 of OAI26TSF; Proposition 3.43 of OAI26BSD), none shared beyond six consecutive words that name a theorem; largest share OAI26lib, 27 of 39 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: independent, the order of the layers being forced by the needs named above.

Research link: 5.24 is the formal library's form of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

Filed text: 31 sections compared (the six opening paragraphs and §§1–25 of board issue 41551, with "Why it matters"); departures: none. Every filed statement and status is carried (the statuses T1 and T2 section by section, and "proved in the collection's Lean development" for §24(c)). The repairs reworded §5 (the product of duoDeck written prod(deck x, prod(haze b, haze b)), as duo's domain and the library have it) and §17 (the note at a table mark, as the filed route says), and now carry the filed sentence on Part IV's §§8(e) and 5(b); none changes a statement. The route of §14(b) cites the sections that state the fact, as the first round recorded. The additions 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) stand beside the filed forms.

## Not verifiable

- The parent, SimultaneousArithmeticRealization, is not on main and has no roadmap pull request; it is a design under review on the board, with three submissions open. I resolved the 46 citations against one of them: §§1.1(e), 1.2(a), (e), 1.6(g), 2.7–2.11 (with ε^101 ≤ W in 2.10(b) and the bound s^40 in 2.11(d)), 3.12(a)–(d), 3.13(a)–(e), 3.14(a), (b) and 3.15(a)–(e) exist there with the content used. Its ids can still move.
- Elaboration is not available in this lane, and a design has no Lean file.
- A new fetch of library files answered "HTTP 503"; every file named above was read from the cached extraction of the same commit. Gate/Hinge/Stable.lean, Gate/Bridge/Timer.lean, Gate/Tag/Seal.lean, Gate/Tag/Pass.lean, Gate/Cash/Company.lean, Gate/Cash/Direct.lean, Gate/Trip/Lineup.lean, Gate/Trip/Direct.lean and Gate/Encore (1.5, 2.10, 2.12, 3.13, 3.16, 4.17, 5.21–5.23, outside the sample) were not reread this round; for them I rely on the first round's rows, which carry computed values.

## Source issues

- none

## For the human reviewers

- Licence: the README's vocabulary (hinge, loot, seal, poster, chorus, trip, horn, duplex) is that of declarations in openai/math, lean/OAI/NumberTheory/EllipticRank/Gate, Apache-2.0 per the manifest; the plan proposes other Lean names.
- The parent roadmap SimultaneousArithmeticRealization is a design under review on the board, with three open submissions; this part cannot merge before it, and cites it by ids that may still move (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "09e7c38d9031978988ce5718b0c77f98f5586a70", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
