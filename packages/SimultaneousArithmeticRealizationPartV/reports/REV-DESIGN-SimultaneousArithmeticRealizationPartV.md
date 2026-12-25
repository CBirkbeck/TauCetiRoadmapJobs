<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45024#issuecomment-8072329965 -->
Review (claude) of b28c7ab

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (six of OAI26TSF and OAI26BSD at the locators above, seven docstrings of OAI26lib beside 1.1, 1.4, 1.6, 2.8, 4.17, 5.22 and 5.24), none shared beyond five consecutive words of a theorem reference; largest share OAI26lib, 26 of the 38 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: the order of the layers is forced by the dependency lines named above, independent.

**Research link:** 5.24 is Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Consistency of (g) and (i)" of 1.3 asserts that (x_h, z_h) determines (x_h, y_h), which is false: the motor's symbol is needed as well

   A reader who takes the Check at its word concludes that H(pair_h) ≥ 2·e(p) is a determinacy fact, and an implementer who tries to prove it that way is stuck, because the claimed function does not exist. In the Check of 1.3 (line 162) the bound H(pair_h) ≥ 2·e(p) is said to agree "with the fact that (x_h, z_h) determines (x_h, y_h), whose entropy is 2·e(p) by independence".

   By the definition of 1.1, z_h = y_h + σ·T x_h with T the translator of the hinge's motor, and by SimultaneousArithmeticRealizationPartII §4.11(b) with ActivationOfProjectedProductsPartII §4.16(d) each ear of T x_h is a beam proj_J(ear(x_h)·gas), which depends on the motor's bit. The three roots are distinct, so the symbols of left, right and the motor vary independently. Take two symbol points with the same x_h (with some ear whose projection is not 0), gas bit 0 at the first and 1 at the second, and y_h at the second equal to y_h at the first minus σ·T x_h: both have the same pair (x_h, z_h) and different y_h. So the pair does not determine y_h. The roadmap's own route for 1.3(c) says the correct thing: "the seats are recovered from the pair and the gas". The formal library agrees: the two feet are compared with the gas read on both sides (OAI26lib, Gate/Hinge/Open.lean, `ready`, `cut`), and the bound H(pair_h) ≥ 2·e(p) at the clean frame comes only from (i) with gain(h) ≥ 0.

   The smallest change: end the Check after "in agreement with (g)", or replace the last clause by "and with route (c): the pair together with the motor's symbol determines (x_h, y_h)". With that wording the instance above is no longer contradicted, and the stated inequality still rests on (i) and 1.1(a), which are correct (see the table).

2. **F02** (P2) The *Needs:* lines and Dependencies paragraphs cite nine supplier roadmaps without a section sign, so the section check reads none of these supplier edges

   The schedule and the merge order are built from the *Needs:* lines. As written, every citation of SimultaneousArithmeticRealization, its Parts II, III and IV, SimultaneousFeasibilityOfPrices, its Parts III and IV, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII on those lines has the bare form "Name 4.13" (for example the *Needs:* line of 1.1, line 84, and of 3.16, line 514, which holds "SimultaneousArithmeticRealization 3.13" in a roadmap that has its own section 3.13). The section check on the design reads only five suppliers (output below): it lists PressureLawsAndTaggedPackets and its Parts III, IV and V and SimultaneousFeasibilityOfPricesPartII, and none of the nine. So more than 200 supplier citations are neither resolved nor turned into edges, and several of the bare ids (1.1, 1.2, 1.5–1.7, 2.8, 2.9, 2.11, 2.12, 3.13–3.16, 4.17) are ids of this roadmap's own sections.

   The bare form was the only one the check accepted while these suppliers were board designs. That no longer holds for seven of them: SimultaneousArithmeticRealizationPartII (roadmap pull request 8905), PartIII (8995), PartIV (8832), SimultaneousFeasibilityOfPrices (8975), its PartIII (8736) and PartIV (8871), and ActivationOfProjectedProductsPartII (8982) are open roadmap pull requests. I tested the repair: on a copy with the sign added to those seven roadmaps' ids on the *Needs:* lines and in the Dependencies paragraphs (204 citations), the section check reads twelve suppliers at their heads and reports 0 findings.

   The smallest change: write those seven with the sign (`SimultaneousArithmeticRealizationPartIV §4.13`, `SimultaneousFeasibilityOfPrices §1.6`). SimultaneousArithmeticRealization and ActivationOfProjectedProducts have no roadmap pull request yet (the first is a board design, the second an accepted board package), so their signed form cannot be checked today; they take the sign as soon as those roadmaps can be read, and the design's report should say which two remain.

**Summary.** The design carries every filed statement with its status, its statements agree with the formal library wherever I opened it (all fifteen sampled sections and the headline), and every one of its 771 cross-roadmap section citations resolves. Changes are needed for two findings: a Check of 1.3 gives a false reason (the hinge pair alone does not determine the two seats), and the *Needs:* lines cite nine supplier roadmaps without a section sign, so that the section check reads none of those edges although seven of the nine roadmaps are now readable. There are eight small corrections and three format notes, none blocking.

## C01 — The "Formal statements" paragraph plans a Lean file of scalar inequalities, which are not headline statements

The paragraph (Conventions, line 57) says the Lean file is to state the rise inequality of 1.3(h), the squeeze arithmetic of 1.6, the page count of 2.8 and the bounds of 2.10(a) and 2.12(b) as real inequalities with the dial's inequalities as hypotheses. Each is algebra on free reals and names none of the roadmap's objects, so the package stage would be led to write declarations that a later review asks to delete. The headline statements (5.24(c)–(e), 5.24(d), 1.6(c) with 1.7(c), 4.20) are not statable at the pins: theaters, piles, expeditions, palettes and contracts are in neither pinned library (a search of the pinned Tau Ceti for hinges, expeditions and theaters finds only homonyms in knot theory). The paragraph should say that: the file states no theorem and its docstring names each headline with the carrier it lacks. The arithmetic stays in the Checks, where it already is.

## C02 — In 4.17 the issue at a table mark is defined with "note_w", which for the cast's packet there is the diagonal, not the register note that the route and the library use

By 3.13 the supplier at a table mark is the twin, whose packet is that of fountain(S r) mapped by v ↦ (v, v) (SimultaneousArithmeticRealizationPartIV §4.13(b)); with the Conventions' definition note_w = sig_p∘sym_w the note of a seat of that packet has values in Label(Pair r), and O_(horn, fix 𝒯)(note_w) is not defined on it. The route of the same section says what is meant ("the seat w is a seat of the station of fountain(S r), whose signal is the identity"), and the library defines the issue on seats of the source pile (OAI26lib, Gate/Trip/Lineup.lean, `GateSeat`, `duplex`). Say it in the definition: "at a table mark, with note_w the note of w as a seat of fountain(S r), which has the twin's station".

## C03 — The Summary's "a house gives all four" omits PrismAPI

The Readiness headline (line 11) is stated under WAPI and ends "a house gives all four". By 3.14, rolling and the activation inequality come from a house under WAPI, while Social(t) and the steadiness of the suppliers are 3.14(e), (f), stated "under PrismAPI moreover". Nothing false follows, PrismAPI being a theorem, but the Summary should carry the hypotheses of the layers: "under PrismAPI as well, a house gives all four".

## C04 — The Check of 2.9 on the class 3 of ℤ/4 holds only at a lane of width 0

"A letter with the class 3 is clear at side 1 through the representative −1 and not through 3" (line 323): fitting asks |x| ≤ side·e^(width) (SimultaneousArithmeticRealizationPartIII §2.7(a)), so at a lane of width log 4 both −1 and 3 fit side 1. State the lane's width (0), or say what the representative is used for: by SimultaneousArithmeticRealizationPartIII §3.13(c) an integer letter within the bound is its own least absolute residue. The values 0, 1, 2, −1 are right at the pin (`ZMod.valMinAbs`, Mathlib/Data/ZMod/ValMinAbs.lean).

## C05 — The Check "The fountain is flat" of 1.7 argues with uniform labels, which is the Shannon picture the roadmap says it does not use

The reason given (line 265), "the sum of two independent uniform labels is uniform", is a statement about Shannon entropy; the deck entropy is a flow cost, and the Scope section says the Shannon forms are compared only. The conclusion is right by the roadmap's own means: by 1.7(b) ent(deck + deck)/E(r) is the entropy of a track on a, at most vol(a) = e(p) by the cap (SimultaneousArithmeticRealizationPartII §6.18(a)), so the defect is at most 0. Give that reason.

## C06 — duoDeck is written with the product associated differently from the map duo_θ

In 1.5 (line 185) duo_θ is defined on Label(src × src) × Label(Π_j fog_j)², that is on (m, (n, n′)), but duoDeck(x, θ) = push(prod(prod(deck x, haze b), haze b), duo_θ) is a deck on ((m, n), n′). The library has prod(deck x, prod(haze, haze)) (OAI26lib, Gate/Hinge/Toll.lean, `duoDeck`). Write it so.

## C07 — The Shannon counterparts are named by a description; they are EntropyAndSourceCoding §1.4 at the head that adds them

Scope and ownership (line 815) speaks of "the second and first statements of the section … that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1". At the head of the pull request of PressureLawsAndTaggedPacketsPartV that section is EntropyAndSourceCoding §1.4, "Entropy of products of independent labels in groups", and its first item states the inequality with a homomorphism with Ruzsa's triangle as its special case, so the ordinals are hard to match. Cite "EntropyAndSourceCoding §1.4, added by PressureLawsAndTaggedPacketsPartV" and drop "second and first"; it is a comparison, so no dependency arises.

## C08 — The downstream consumers are planned roadmaps

InterpolationAtRetainedPlaces with its Parts II–V and RestrictionToSynchronizedIntervalsPartVIII (Downstream consumers, lines 788–789) are filed on the board and have neither a design nor a pull request; their filed texts do cite §24(c). Say that they are planned.

## N01 — `Ambient/Perform.lean` stands in the References and in the manifest but in no section; cite it where the hypothesis Audience is consumed (Downstream consumers) or drop it from the list.

## N02 — The comparison paragraph of the filed text on the splitting of decks with small doubling (Part IV, the family's §5(b)) has no counterpart in the README; one clause in Scope and ownership naming SimultaneousArithmeticRealizationPartIV §2.5 would carry it.

## N03 — "The roadmap's Lean file is to state" (line 57) and "nothing is built from the library" (line 23) describe the work, not the mathematics; reword timelessly when C01 is applied.

## Questions for the author

- Conventions, "Words with other meanings": the voices and the bank arenas of ActivationOfProjectedProductsPartIV are named, but that roadmap has only a filed target where I could read. Which sections are meant?

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap (the siblings' texts name none of this part's objects: no hinge, steadiness, loot, poster, chorus or trip in Parts I–IV), no upward or cyclic supply, no algorithm, no `set_option`, no Lean file at this stage. `gaps` is empty and no `gap:` token or "must provide" line occurs.

**Sources: the seeded sample against the formal library at commit 25d68c0.** The author's report lists eighteen library files as not opened; I fetched and read them through the sources service. For every sampled section the statement, its hypotheses and its constants agree with the declaration:

- 1.1: Gate/Hinge/Triad.lean (`Hinge`, `gain`, `base`, `gain_nn`, `Pile.Steady`, `.mono`, `.full`); (d) is `Pile.Steady.rate` of Gate/Hinge/Turn.lean.
- 1.2: Gate/Hinge/Turn.lean, `bend` and `bend_pair` (second term (z, w − T u), fee s^8·vol c).
- 1.4: Gate/Hinge/Loot.lean, `Loot` (four fields) and `collect`.
- 1.5: Gate/Bridge/Timer.lean `time` (a); Gate/Hinge/Stable.lean `fog_price`, `fog_steady`, `screened` (b), (c); Gate/Hinge/Winner.lean `test_low` (d).
- 1.6 (headline): Gate/Hinge/Toll.lean `ask_duo`, `squeeze`; Gate/Hinge/Winner.lean `winner_steady`.
- 1.7: Gate/Hinge/Flat.lean `launch`, `display_sum`, `Steady.flat`.
- 2.8: Gate/Tag/Print.lean `Marked`, `Manuscript`, `publish`, `page_fee` (the library's `mist` and `fog` are dyefee and pagefee).
- 2.9: Gate/Tag/Ink.lean `Ink`, `Marked.ink` (WAPI, estate), `Ink.draft` (PrismAPI only), `Ink.dye`.
- 2.12: Gate/Tag/Pass.lean `print`, `steady`.
- 3.16: Gate/Cash/Direct.lean `direct`, `role_small`, `fog_small`.
- 4.17: Gate/Trip/Lineup.lean `horn`, `fix`, `duplex`, `issue`, `trip`, `issue_typed`, `issue_perm`, `issue_raw`, `issue_fee`, `issue_live`.
- 4.18: Gate/Trip/Steady.lean `absorb`; the house enters only through `Script.Play.steady` and `rolling`, as 4.18(b) says.
- 4.20: Gate/Trip/Ready.lean `ready`, sixteen fields.
- 5.21: Gate/Trip/Direct.lean `start_price`, `price_readout`.
- 5.23: Gate/Encore/Stage.lean `solo`, `rate`, `graph`, `active`; Gate/Encore/End.lean `echo`, `quiet`, `voice`.
- 5.24: Gate/Curtain.lean `relax`, `audience`; Gate/Audience.lean `fullAudience`; Production.lean (`prismAPI`, `wapi_of_prism`); Ambient/Perform.lean (`perform` takes `Gate.Audience`).
- Also read: Gate/Cash/Company.lean (3.13), Gate/Run.lean (3.14), Gate/RunInitial.lean (3.15), Gate/Trip/Cash.lean (4.19), Gate/Encore/Soloist.lean (5.22), Gate/Hinge/Open.lean (1.3(e)–(h)).

**Manuscript locators (all nine).** OAI26TSF: Theorem 9.6 (line 11361, printed p. 228), Lemma 9.7 with the loss 2LC + δ_9 (11498–11508, p. 231), Theorem 9.9 (11824, p. 238), Theorem 9.27 with n between e_99 and e_101, M = exp(d^.001), d + g coordinates (12961–12970, p. 260), Definitions 9.29 and 9.30 with e_22 bits (13043–13046, p. 262), "Bounding the cost of adding a linear image" with e(z) + v·n^(−.8) (13066–13071, p. 262), Section 9.5 (13072, p. 262), "One repetition count for all optimizers" and |S| ≤ M^5 (13491, 13513, pp. 270–271). The locator the author flagged as not re-read, "at most M retained places of total weight at most e_14", is at OAI26TSF line 12977 (p. 260) and is as stated. OAI26BSD Proposition 3.43 (line 3077, p. 63) cites Theorem 9.27 in its proof (line 3084).

**Adversarial table** (sampled sections, headlines, and the section of R01).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (c) | null pile, s = 10^(−6), vol = 1; full pile | gain ∈ [0, 10^(−48)]; H(z_h) ≤ vol = e(p), gain = 0 | holds | none |
| 1.1(a) route | data processing of PartIV §1.1(d) with f = 0 | 0 ≤ H(z_h) − H(y_h) + 0 | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0; (b) from (a) | H(zψ) ≤ H(zψ) + s^8·vol c; 0 ≤ s^8·vol c; (z, w − Tu) + T(x, u) = (z + Tx, w) | holds | none |
| 1.3(d), (e), (g) | depths (0, 1, arm), (−1, −1, −1); q = (1 − s^10)v | 2q/v = 2 − 2s^10 ≥ 1; −1 ≤ −(1 − q) − q = −1; open price ≤ −2e − credit, rebate gives H_open ≥ 2e + credit | holds | none |
| 1.3(f) | k = 1, arm; k real | x − k·charge = x + k·fuel − k·credit; library `cut` has k an unrestricted real | holds | none |
| 1.3(h) | N = 10^6, i = 1 | rise(1) = 10^7 − 5 ≤ rise(0)(1 − q) − arm·q needs rise(0)·q + arm·q ≤ 5; computed: ≤ 2·10^7·ε² + 2(1 + s^10) < 2.01 | holds | none |
| 1.3 Check (g)/(i) | two symbol points, gas bit 0 and 1 | same (x_h, z_h), y_h differing by σ·T x_h | reason false | R01 |
| 1.4 | full pile | 2·vol a ≤ e(q) ≤ vol(a × a) = 2·vol a | holds | none |
| 1.5(a), (c) | n = 0; I = ∅; #I = 3, δ = 0 | equality with ask_θ(p); 0 ≤ 0; Σe ≤ Σe | holds | none |
| 1.5(d) | types of duo_θ and of the deck | (m, (n, n′)) against ((m, n), n′) | notation | C06 |
| 1.6(b) | H = L = 10^6 | merits: dust^8·g ≤ 2·dust^64 + 4L·dust^48 = 2·10^(−384) + 4·10^(−282) ≤ 10^(−96) = dust^16 | holds | none |
| 1.6(c) | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(c) | triangle of PartIV §1.1(e) with x = T x_u, y = T x_w, z = x_z; H = 10^6 | H(Tx_u + Tx_w) ≤ (e + δ) + (e + δ) − e; 2·10^(−48) ≤ 10^(−24); 2/N ≤ 2G^(−10000) ≤ G^(−100) | holds | none |
| 1.7 Check, fountain | cap and 1.7(b) | defect ≤ vol − vol = 0 | conclusion holds, reason Shannon | C05 |
| 2.8 | #slots = 1/ε, n = 1, W = ε^101, λ = 2 | #pages·pagefee ≤ 2·ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16 | holds | none |
| 2.9(c) | w = N^10, width ≤ n·G (item widths, parent §3.12(b)) | w + width ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; #lanes ≤ 2/s ≤ 1/ε | holds | none |
| 2.9 Check | ZMod 4 at the pin; lane widths 0 and log 4 | 0, 1, 2, −1; at width log 4, 3 ≤ 4 fits | needs the width | C04 |
| 2.12(a) | N = 10^6; knob b and b + ε^16 | 1 + e^(N^6 − N^8) ≤ e^(ε^16) iff N^8 − N^6 ≥ 16·log(1/ε); 10^48 − 10^36 ≥ 16·N^(1/10000); at b it reads 1 + positive ≤ 1 | holds; ε^16 needed | none |
| 2.12(b) | ε ≤ H^(−10^10) | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64) | holds | none |
| 3.16 | M_I = 2; near-winner | 3 ≤ 32; award ≤ merit + dust^64 ≤ score + dust | holds | none |
| 4.17 | table with an entry 2; zero table; note at a table mark | fix = 0, 0 is a signed cell table; twin's note is (v, v), the issue uses v | holds; wording | C02 |
| 4.18 | nil key; sign of the hinge | s^8·M_I ≤ H^(−79999) ≤ dust; hinge (left z, right w, f, −1) has z = note_w − T_f note_z | holds | none |
| 4.19(d), 4.20(b) | which hypotheses each input carries | ledger under WAPI, Rolling, Social (PartIV §3.10(d)); machine clauses carry no WAPI or PrismAPI (PartII §4.13) | hypotheses exact | none |
| 4.20 | sixteen clauses of SimultaneousFeasibilityOfPricesPartIII §2.6 | (13) fee \|d\|·leak ≤ \|d\|·dust since H·ε·s^15 ≤ 1; (14) at (0, −1) fee leak | holds | none |
| 5.21 | one-slot context | read = Q/Z + u·rate(k) = physical | holds | none |
| 5.23(d), (e) | s = 10^(−6) | s² + 6s^5 = 10^(−12) + 6·10^(−30) ≤ s; ε^16 + 6s^5 ≤ s | holds | none |
| 5.24(a), (b) | E′ = E; E(m) = ∅ | identity; convexHull ∅ = ∅, no contract | holds | none |
| 5.24(d) | types of the composition | bank for (P, extra D) from SimultaneousFeasibilityOfPricesPartIV §5.20; inventory for every (P, E) | holds | none |
| Summary, Readiness | hypotheses against 3.14 | (e), (f) need PrismAPI | omitted | C03 |

**Scale facts.** (D1)–(D5) against SimultaneousArithmeticRealization §2.7, §1.1(e), §2.10(b) and SimultaneousFeasibilityOfPrices §1.5: each inequality is one of the dial's or follows in one line (1/s ≤ M from s^(−1000) ≤ zmin ≤ M; 2M/s ≤ 2M² ≤ 1/ε).

**Supplier citations.** A script resolved all 771 cited section ids against the suppliers' texts (seven at the heads of their roadmap pull requests, the five of the section check at theirs, ActivationOfProjectedProducts in its accepted board package, SimultaneousArithmeticRealization in its board design): none missing. I then read the cited clauses for what is used: SimultaneousArithmeticRealizationPartIV §§1.1(a), (d), (e), 1.2, 2.3, 2.6, 2.7, 3.9–3.11, 4.12, 4.13; PartII §§2.3, 2.5, 3.6, 4.10–4.13, 5.14, 5.17, 6.18, 6.21, 6.22 and its (F1); PartIII §§2.7–2.9, 2.11, 2.12, 3.13, 3.16; the parent's §§1.1(e), 1.2, 1.6(g), 2.7–2.11, 3.12–3.15, 4.17(c); SimultaneousFeasibilityOfPrices §§1.5, 1.7, 3.13, PartII §5.17(e), PartIII §§1.2, 2.5–2.7, PartIV §5.20; ActivationOfProjectedProducts §§4.10, 4.11, 5.12, 5.13, PartII §§4.15, 4.16, PartV §3.14(d); the pressure-law roadmaps §§2.1, 3.7, 3.8, 4.9(d), 2.2, 2.3(a), 1.1, 1.2. Each states what the README uses, with hypotheses that cover the use.

**Library names at the pin.** `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean): all present.

**Plan.** 24 targets, ids equal to the README's section ids, every plan prerequisite on its section's *Needs:* line.

**Dependency check.**

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProductsPartII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousArithmeticRealizationPartIII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousFeasibilityOfPrices of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
depcheck: 134 roadmaps, 648 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check** (the design as written).

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca)
sections: 0 finding(s) against 71a3330c7179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Downstream use.**

- Downstream use: the realization theorem 5.24(c) (the filed headline; Audience, taken as a hypothesis by the planned consumers), 6 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; script → SimultaneousArithmeticRealization §3.12(d); house → its §3.15(d); booking (shard, cast with Quality and Meets, contract of the palette at extra(x)) → its §3.15(c) with SimultaneousFeasibilityOfPrices §1.7(h); the proof → 3.15, 3.13, 4.20, SimultaneousFeasibilityOfPricesPartIV §5.20, SimultaneousFeasibilityOfPricesPartII §5.17(e), 5.21–5.23.
- Downstream use: ready expeditions have contracts, 5.24(d), 5 clauses: environment → ActivationOfProjectedProducts §1.1; palette → SimultaneousFeasibilityOfPrices §1.6(c); expedition and readiness → SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6; extra laws → its §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h).
- In Lean: a design has no Lean file, and this lane does not elaborate. No carrier of either statement exists at the pins (C01).

**Duplication and overlap.** No object of this roadmap is stated by a sibling, by Mathlib or by the pinned Tau Ceti. Screens and covering notes are cited from SimultaneousArithmeticRealizationPartIV §4.13 and not restated. The composition 5.24(d) is handed to this part by SimultaneousFeasibilityOfPricesPartII (Scope: "to SimultaneousArithmeticRealizationPartV the composition of the inventory theorem with that construction") and by SimultaneousFeasibilityOfPricesPartIV (Scope). No open pull request changes this roadmap or drops an id it cites.

Overlap check: read SimultaneousArithmeticRealizationPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; screens and notes of seats are owned by SimultaneousArithmeticRealizationPartIV, the composition of the wallet bank with the inventory theorem by this roadmap; nothing else shared.

**Organisation.** The five layers form one chain that the *Needs:* lines force (2.12 needs 1.1 and 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17), and it is the filed numbering. Layers 3 and 5 each draw on several folders of the library, so the scope of the layers is not the library's folder list.

Source independence: 13 passages compared with 3 sources (six of OAI26TSF and OAI26BSD at the locators above, seven docstrings of OAI26lib beside 1.1, 1.4, 1.6, 2.8, 4.17, 5.22 and 5.24), none shared beyond five consecutive words of a theorem reference; largest share OAI26lib, 26 of the 38 source mentions (OAI26TSF 8, OAI26BSD 4); contents compared with the folders of OAI26lib under EllipticRank/Gate: the order of the layers is forced by the dependency lines named above, independent.

Research link: 5.24 is Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026 preprint), used in Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (2026 preprint); it rests on the README's Summary and on both texts, read at pp. 260 and 63.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the headline is `fullAudience` of the OpenAI collection (Gate/Audience.lean, Gate/Curtain.lean, opened at commit 25d68c0); both manuscripts are unrefereed preprints. Field: mathematics. No cited author matches the roadmap's author.

Filed text: 31 sections compared (the six opening paragraphs and §§1–25 of board issue 41551, with "Why it matters"); departures: none. Every statement and status is carried; the filed route of §14(b) points at Part II §4(b), which states joint packets, and the design cites the sections that state the fact (PressureLawsAndTaggedPacketsPartIV §2.3(a), SimultaneousArithmeticRealizationPartIV §4.13(g)): a wrong section number followed to its owner. The additions 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) are true by the checks above, and the filed forms stay beside them.

## Not verifiable

- SimultaneousArithmeticRealization, the parent, exists only as a board design that is not yet accepted and is not in the merge order. I resolved its citations against that design as I hold it; its ids may still move, and the package stage must resolve them again.
- ActivationOfProjectedProductsPartIV has only a filed target where I could read, so the two remarks on its voices and bank arenas in "Words with other meanings" were not checked.
- Elaboration is not available in this lane, and a design has no Lean file.
- Of the library files, Gate/Hinge/Poster.lean, Gate/Hinge/Wind.lean, Gate/Tag/Seal.lean and Gate/Tag/Poster.lean (1.3(a)–(d), 2.10, 2.11, outside the sample) were fetched but not compared line by line.

## Source issues

- none

## For the human reviewers

- Licence: the README's vocabulary (hinge, loot, seal, poster, chorus, trip, horn, duplex) is that of declarations in openai/math, lean/OAI/NumberTheory/EllipticRank/Gate (Apache-2.0 per the manifest); the plan proposes other Lean names.
- The parent roadmap SimultaneousArithmeticRealization is a board design only; this part cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b28c7abded401a55786aee14ed1cf35c69f9cb25", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
