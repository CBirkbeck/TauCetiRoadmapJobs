<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46303#issuecomment-8093144529 -->
Review (claude) of 3a28fc4

Verdict: accepted

**Source independence:** 31 passages compared with 3 sources (21 with files of OAI26lib, 5 with OAI26BSD, 5 with OAI26TSF), none shared beyond section titles and formulas; largest share OAI26lib, 37 of 53 locators; contents compared with OAI26lib through the paths and imports of the cited modules: the sections follow one or a few modules each, as the filed text prescribes, and the layers are forced by the dependency lines listed above (independent). The repository's complete file list was not read.

**Research link:** OpenAI (2026), OAI26TSF Theorem 15.1 (interpolation at all retained places) and Theorem 8.19 (simultaneous divisibility), and OAI26BSD Proposition 3.43, are the manuscript statements whose formal route this part prepares; its consumers state the zeros and rank theorems for elliptic curves over ℚ and finiteness of Ш. Rests on the README's Summary and 5.35 and on the passages opened.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: both findings of the previous review are repaired, and the adversarial pass over the repaired passages, the fifteen sampled targets and the four headline theorems found no false, vacuous or unowned statement. Four small corrections remain for the package stage (a misread symbol in the manuscript comparison, one missing item on a *Needs:* line, a sentence about the suppliers that is no longer accurate, and a planned Lean statement that would be padding); there are no format notes, and none of this blocks. No Lean file exists at this stage and this lane does not elaborate, so nothing was elaborated.

## C01 — The comparison of 5.35 reads the manuscript's R as "discriminant and regulator"; it is the normalised logarithm of the discriminant, and the manuscript does not mention the regulator

A reader who opens the manuscript to check the first line of 5.35 ("The field", line 781 of the design README) finds no regulator there and cannot match the sentence. OAI26TSF Section 15.1.1 (p. 398; OAI26TSF lines 19872–19875) sets D = [K : ℚ] and R = D⁻¹·log|disc K|, and says that D, R and the row norms of the embedding matrix of the integral basis and of its inverse do not depend on the internal scales. The filed text (its §35, board issue 41809) writes only "D, R". The sentence is true of every standard field, so no mathematics is wrong; the attribution is.

Smallest change: "takes K standard, with its degree D, R = D⁻¹·log|disc K| and the row norms of the basis matrix and its inverse independent of the internal scales". This also makes the parallel with the second half of the line (log dg, rd and the cost of the kit) exact.

## C02 — The route of the stock theorem 5.36 takes Grading from Score, which passes through the pressure laws; the section that says so is not on its *Needs:* line

The route (line 798) says "the transferred Score supplies Grading (SimultaneousArithmeticRealization §4.17(a))". That section defines Score(P, K0) as Laws(P), Harvest(P) and Packets(P, K0/10^8); Grading is not among them. It is a conjunct of Laws by PressureLawsAndTaggedPackets §2.5 ("Laws(P) = Probing(P) ∧ Grading(P) ∧ Angular(P) ∧ Sensors(P)", in that roadmap's README at the head of its open pull request), which the *Needs:* line of 5.36 (line 800) and the Layer 5 Dependencies do not list for 5.36. The library's proof makes the same step (OAI26lib AM/Offers/Ticket.lean, `stock`, line 99 of its extraction, takes the laws out of the score before calling the listing lemma).

Smallest change: add "PressureLawsAndTaggedPackets §2.5" to the *Needs:* line of 5.36 and to the plan's prerequisites for 5.36, and write the route's clause as "the transferred Score supplies Laws (SimultaneousArithmeticRealization §4.17(a)), hence Grading (PressureLawsAndTaggedPackets §2.5)". The same step is implicit in 5.31, whose *Needs:* line already lists §2.5.

## C03 — The five Dependencies paragraphs say that RestrictionSpacesOfStationsPartII "has no roadmap text in the repository"; it is now an open roadmap pull request

Each layer's Dependencies paragraph (lines 243, 363, 452, 631 and 813) introduces a list with "the family's suppliers that have no roadmap text in the repository", and the Conventions bullet "Needs lines and Dependencies" (line 50) puts RestrictionSpacesOfStationsPartII among the suppliers cited there without ids on the *Needs:* lines. RestrictionSpacesOfStationsPartII is now pull request 9230 of the roadmap repository, with the sections cited here under the ids the design expects (§§1.1–1.4, 3.8, 3.9, 3.13 and 5.19, all present at its head). The sentence is therefore out of date for that supplier, and it describes a state of the repository that changes again as the other six suppliers arrive, so a reader a year on cannot rely on it.

Smallest change, for the package stage: cite RestrictionSpacesOfStationsPartII §… on the *Needs:* lines of 1.9, 3.16, 4.22, 5.29, 5.30, 5.32 and 5.33, as the other suppliers with a text are cited, and replace the clause by wording that does not describe the repository ("Each section also uses, section by section: …"). The same move applies to each of the other six suppliers once it has a text; the plan's prerequisites already carry every id.

## C04 — The count of retained places 1.2(c) is planned as a Lean acceptance statement, but it follows from Mathlib's count of embeddings in one simplification

The "Formal statements" paragraph (line 63) plans to state 1.2(c) in the roadmap's Lean file. Its three clauses are: the cardinality of a finite disjoint union of the sets of ring maps K → ℂ_p, each of cardinality [K : ℚ] by Mathlib `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean) with `PadicComplex.isAlgClosed` and `PadicComplex.charZero`; the sum of [K : ℚ] copies of 1/[K : ℚ]; and the disjointness of fibres of a projection. The collection proves its case in one call: OAI26lib AM/Scenery.lean, `retain_card` (lines 65–67 of its extraction) is `simp` with the definitions and `Embeddings.card`, and `group_mass` (lines 97–99) likewise. I could not elaborate, so this is decided by reading: a statement that one `simp` with one library lemma closes is padding in an acceptance file, and the pull-request review of the package would ask for its deletion.

The README keeps 1.2(c) as it is. For the Lean file, the author would either leave 1.2(c) out (the file then states 3.19(a), whose proof is a real finiteness argument, and names the other headlines in its docstring), or keep it and say why it is a headline; if it is left out, the Summary would present the count as a convention with its witness rather than as the first headline theorem, so that no statable headline is absent from the file.

## Questions for the author

- 4.27 carries the hypotheses m(n) > 0 and N ≥ 1 for a flyer of a scenery. SimultaneousArithmeticRealization §2.7 (its Statement) gives N ≥ 10^6 and n ≥ 10^6 for every dial, and a stamp has s.t > 0, so m(n) = ⌈n·s.t⌉ > 0 and N ≥ 1 hold for every flyer. Are the two hypotheses kept only because the library's declarations carry them? If so, one clause saying that they hold automatically would spare an implementer the search. (No statement is affected.)

## Verified sound

**What was read.** The design README (930 lines), the plan (5 layers, 36 targets, 33 tests, no planned supplier addition), the source manifest (3 entries), the filed text (35 numbered sections and its scope, status and notation paragraphs), the previous review and its repair. No maintainer notes were supplied. The design holds no algorithm, no machine path, no pull-request number, no LaTeX delimiter and no copied passage; it re-plans nothing (parent InterpolationAtRetainedPlaces is cited, never restated) and has no upward or cyclic supply.

### The previous review's findings

| Finding | Repaired passage | Result |
| --- | --- | --- |
| F01 (P2), the bounded-conjugates contract lacked the normed ℚ-algebra hypothesis | Exact supplier contracts, From Mathlib (line 848): "for a number field K, a real B and an algebraically closed normed field A that is a normed ℚ-algebra (so that its norm restricts to the usual absolute value on ℚ; ℂ is one), the algebraic integers of K all of whose images under ring maps K → A have norm at most B form a finite set. … in ℂ_2 the integers 2^k have norm 2^(−k) ≤ 1, infinitely many. Named in 3.19(a), with A = ℂ" | Repaired. At the pin the binders are `{K} [Field K] [NumberField K]` and `{A} [NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]` and the theorem is `finite_of_norm_le (B : ℝ)` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean). With K = ℚ, B = 1: in ℂ the set is {−1, 0, 1}; in ℂ_2 the norms of 1, 2, 4 are 1, 0.5, 0.25, so the set is infinite; the added hypothesis forces ‖2‖ = 2. The route of 3.19(a) (line 426) now says "applied with its target field ℂ". The library's own proof of the finiteness uses exactly this instance (OAI26lib AM/Menu/Baskets.lean, `baskets`, line 18). |
| F02 (P2), the laws of 4.22 were confined to Galois fields and nonempty lanes | 4.22(d) (line 510): "Let K be any number field with a kit k …, L and J finite types, L possibly empty … **Statement.** bound(k, u, v) is monotone in u and v; 1 is a common denominator of the columns 0 and form(0, 1, σ)(x, y) = y; and (a) and (b) hold, for every d ∈ O_K, every σ ∈ Gal(K/ℚ) … For every field K … 0 is blurred by every m, and n·A is blurred by m for A integral and m \| n; for L finite, a matrix A blurred by m has act(A)x ∈ m·O_K^L … The monotonicity in 4.20(a), 4.21(b) and (a)–(c) are the case K Galois and L nonempty"; the Layer 4 introduction (line 456) names the exception | Repaired. The hypotheses equal the library's: AM/Supply/Tempo.lean has `[Field K] [NumberField K]` only (line 18), `fits_scalar` (27–28), `Room` (42–46), `curtain` (48–49), `Room.size` under `[Fintype J] [Fintype L]` (56–60); AM/Supply/MuteSign.lean has `Blurred`, `blurred_zero`, `blurred_multiple` over `[Field K]` (18–30), `Blurred.act` with `[Fintype L]` (32–35), `blurred_coord` with `[NumberField K] [Fintype J]` (46–50); AM/Supply/Ensemble.lean states `bound`, `fits_mono`, `bound_mono` (26–35) before the Galois variable of line 37; AM/Supply/Steps.lean omits the Galois, PrismAPI and nonemptiness variables for `coherent_zero` and `form_zero` (45–54). The filed (a)–(c) stay as targets. |

The repaired patterns were looked for in the rest of the design. *Library contracts without their hypotheses:* `NumberField.Embeddings.card` is quoted with "algebraically closed field of characteristic 0" (pin: `[Field A] [CharZero A]`, `[NumberField K]`, `[IsAlgClosed A]`), `IsGalois.card_aut_eq_finrank` with "finite Galois extension" (pin: `[FiniteDimensional F E] [IsGalois F E]`, Mathlib/FieldTheory/Galois/Basic.lean), and the two Tau Ceti declarations with "field of characteristic 0", degree and height bounds (pin: TauCeti/NumberTheory/Height/Absolute.lean, `finite_setOf_absMulHeight₁_le (d : ℕ) (B : ℝ)` on algebraic elements with `natDegree ≤ d`). *Statements narrower than their sources:* 3.16(a) is already stated for every number field and finite L, J (AM/Menu/Usher.lean, lines 19–51); 4.21(a) is under Grading with L and I nonempty and no Galois hypothesis in its source (Steps.lean, lines 26–32), as the design states it; the marks, batches, rollers, looms, discounts, the guest ceiling and the supplies use tags or the count #Gal(K/ℚ) = [K : ℚ] and their sources carry `IsGalois` (Ensemble.lean line 37; Steps.lean line 43).

### Sources: the seeded sample

All fifteen sampled targets were compared with the text at the locator; no locator is flagged as unverified by the author. Paths are relative to lean/OAI/NumberTheory/EllipticRank at commit 25d68c0; line numbers are those of the worker's extraction of each file.

| Target | Opened | Result |
| --- | --- | --- |
| 1.3 Programs and productions | AM/Production.lean, lines 19–97 | Program, the script with the dyadic roll, the lines as J and a sidecar with no auxiliaries; `broad`; `countable_key` through the surjection from (U ⊔ none) ⊕ tables ⊕ J ⊕ small codes; the frame with depth 2·bar, labels the primes, the groups; `rich`. As stated. |
| 1.5 Ink and performances | AM/Ink.lean, 16–23; AM/Performance.lean, 18–59 | The ink admits exactly the labels with F = wf; Inked; the seven clauses of Runnable; `runnable`; the input; labels the primes. As stated. |
| 1.6 Pads and raw registers | AR/Raw.lean, 19–128; AR/Screen.lean, 25–122 | pick, poke, strut, block with the stated index conventions; pack, raw_vol, pick_poke, strut_one, strut_add, strut_mul (strut(MN) = strut M ∘ strut N), block_eq; volume_eq, N_size, s_size; dimensions, the two wires, the four arrows, block_lane, proj_lane. As stated. |
| 1.7 The stencil, chords and notes | AR/Stencil.lean, 14–35; AR/Refrain.lean, 27–112; AR/Score.lean, 22–88 | Six, braid, chord, first, note, chorus, gong; full_note and face_note without invariance, chorus_ent and gong_ent with it; the rates and costs of gate and full; Limit, Sharp; note of count 1, fine. As stated. |
| 2.10 The drum | AM/Drum.lean, 21–90 | J, M, H, G, l, L, B; core, age, width, logM, logH, large, gap; On; On.h; start with the eight inequalities of a scale. As stated. |
| 2.12 Capacities | AM/Capacity.lean, 17–69 | Cloud indices 640000000 and 630000000; padCard = padCount·\|L\|ₕ·dg; the four fits under On. As stated. |
| 2.15 Provisions | AM/Provisions.lean, 22–89 | WAPI as a variable; the three fields; privileges, pitch, runnable (seven clauses, in the design's order), playhouse. As stated. |
| 3.17 Flyers | AM/Menu/Flyer.lean, 16–88 | fold, trim, tix, raw; stripe with the embedding σ; sku; sku_band; Print with a common denominator and a band within ε in logarithm; print_sku. As stated. |
| 4.21 Fresh inputs; the cube and direct walks | AM/Supply/Steps.lean, 26–106 | (a) under Grading with L, I nonempty; (b) with the omitted variables; (c) and (d) under PrismAPI and Galois, (d) with Packets, 0 < m(n), 0 ≤ v, 1 ≤ g and the stated bounds with bill(·, 1) and duty(·, v, 0). As stated. |
| 4.27 The four supplies | AM/Supply/Supply.lean, 21–107 | depth, sale, room, cash, entry, due, boxOffice; the four theorems with their hypotheses, (iv) with Harvest, room(1, y), x_j ≥ 0, y ≥ 0, depth ≥ 0 and the correction #primes·depth·(boxOffice − entry). As stated. |
| 5.30 Units | AM/Offers/Balcony.lean, 23–99; Aisle.lean, 23–79; FrontDesk.lean, 26–71; Dues.lean, 24–68; HouseFull.lean, 23–50 | Which clauses need OffBook agrees clause by clause (for example `Fit.nominal` and `Fit.logs` omit it, `Fit.widths` and `Fit.box` use it; HouseFull has none). tax, due, fare, slop and X are the library's expressions. As stated. |
| 5.32 Nil sales | AM/Offers/NilSale.lean, 23–35; PlayerCredit.lean, 25–87; Payback.lean, 23–60 | coupon, NilSale, lint, voucher, lint_tiny, voucher_est, sale_voucher; `Playhouse.nilSale` under OffBook and PrismAPI with save = voucher. As stated. |
| 5.33 Cards, cubes and carts | AM/Offers/Headliner.lean, 21–127; Repertoire.lean, 24–68; Boxcar.lean, 26–113 | card, cube (the default slot), tab = master + 2·master; card_ready without Spot, card_fit with it; cube_stock, opened, card_stock under PrismAPI and OffBook; cart_kind, blur, cart_coupon, cart_cash; `cart_stock [z.OffBook] [PrismAPI]` with NilSale. As stated (the correction of the earlier round to the last clause stands). |
| 5.35 What the manuscripts state | OAI26BSD Definition 3.29 (p. 50), Definition 3.30 (p. 51), Section 3.5.1 (p. 62), Definition 3.42 and Proposition 3.43 (p. 63); OAI26TSF Section 8.2 (p. 171), Theorem 8.19 (p. 175), Section 15.1.1 (p. 398), Theorem 15.1 (p. 399), Section 15.1.4 (p. 401), the paragraph on the cancellation of the discriminant (p. 412) | Every number, page and hypothesis quoted is there (the running heads give the printed pages): λ ≤ .61 (OAI26TSF line 8527), the three conditions and ε∗ = exp(−n^.25), n^(−.5) (8643–8662), log p ≤ e_12 (19885), the mesh 1/n (20028), Z ≥ 6tR (20044), the scales e_50, e_17, e_13, e_9 (OAI26BSD 3067–3068), d^.0001 (3086), Δ ≥ −μν and Δ ≤ C·t·ν·log(2/λ) (2491–2492). One slip: C01. |
| 5.36 The stock theorem | AM/Offers/Ticket.lean, 52–108 | Stock with its existential nonemptiness; `stock` under OffBook, Fit, Backed, e and h moderate, the two ≲ hypotheses; a = max(min(e, r/par), 0), b = max(p/rent, h). As stated; C02 concerns its *Needs:* line. |

Further passages compared: 1.2 with AM/Scenery.lean (21–107); 2.13 with AM/Premises.lean (21–60); 3.16 with AM/Menu/Usher.lean; 3.18 with AM/Menu/Retail.lean (21–76); 3.19 with AM/Menu/Baskets.lean, Placard.lean (18–100) and AM/Choreography.lean (17–29); 4.20(a) with AM/Supply/Ensemble.lean; 4.22 with Tempo.lean and MuteSign.lean. All agree with the design.

### Adversarial table

Nonstandard comparisons are made on exponents, with Qb = Qbits_K = 2^(idx^(K+1)), Ej_j = 2^(Qb^(j+1)), N0 = 2^(Qb/2^13) (ObstructionToMixingPartIII §6.20(a)).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.2(c), headline | ℚ(i), Π = {2, 3}; ℚ(∛2), Π = {5}; Π = ∅; K = ℚ | 2·2 = 4 places, each group 2·(1/2) = 1; 1·3 = 3 places, weight 3·(1/3) = 1 although the field is not Galois; 0 = 0·D; one place per prime of weight 1 | True; counting prime ideals over {2, 3} in ℚ(i) gives 2, which the witness excludes. |
| 1.3(b) | U = ∅, one slot, one label | keys: mask(none), ℤ-valued tables on a one-point set (ℵ₀), lines, small codes: countable, infinite | Countable, not finite, as stated. |
| 1.5 Runnable | A = 1/2; A = J | 1 ≤ 1/2 false; J ≺ J false | Both age bounds bind. |
| 1.6 | pad = 2, one row, x = (3, 7); M = N = swap on two rows | pick_1(poke_1(5)) = 5; poke_1(pick_1(3, 7)) = (0, 7) ≠ (3, 7); strut(M)strut(M)(a, b) = (a, b) = strut(M²) | pick is a left inverse only; multiplicative in the stated order. |
| 1.7 gong and rates | φ = 2, x = (1, 3), y = (4, 5); volume 1 | (4 + 2, 5 + 6) = (6, 11); rate(gate) = 1, rate(full) = 2 = vol(Pair) | Sign + and the factor 2 as stated. |
| 1.9, witness | n = 10 | 10/log 2 = 14.43, floor 14; 2^14 = 16384 ≤ e^10 = 22026.5 < 2^15 = 32768 | Floor, not ceiling. |
| 2.10 | exponents 4, 5; width; scale clauses | 512/2^20 = 0.000488 < 0.00057 ≤ 640/2^20 = 0.000610; (2·N0^5)^(17/16) has exponent 85/16 = 5.31 < 6; log₂ H = J^5 = N0^30, so 10000·log H = 10000·N0^30·log 2 ≤ N0^40; Ej_15^32 = 2^(32·Qb^16) ≤ 2^(Qb^17); 64·Qb^56 ≤ 2^(6·Qb/2^13) | True; the exponent 5 is least. |
| 2.11 | x = 0, 2; clauses of a dial | 0 − 1 ≤ 0 ≤ 0; ⌊2.885⌋ = 2, 2·log 2 = 1.386 ∈ [1, 2], nearest integer 3 gives 2.079 > 2; d^10000 = N0^(2·10^6) = 2^(244.1·Qb) ≤ 2^(Qb^76); bell^300000 = 2^(300000·Qb^21) ≤ 2^(Qb^76); 1000·N0^40 ≤ 2^(Qb^21) | True. |
| 2.12 | Slack against N0^40 | Qb/idx^(6.3·10^8) ≤ 40·Qb/8192 exactly when idx^(6.3·10^8) ≥ 204.8, true for idx infinite; Ej_14 ≤ Ej_55 | True. |
| 2.13, headline | ℚ(i); ℚ(√−3) | i² = −1; (a + b√−3)² = −1 forces ab = 0 and a² = −1 or 3b² = 1, impossible in ℚ | The hypothesis on √−1 is used: Uniform and Hospitality speak only of such fields (SimultaneousArithmeticRealization §§4.16(a), 4.17(a)). Large(Ej_20) needs 20 > 4 (ObstructionToMixingPartIII §6.20(c)). |
| 2.15 | L_I and G_I at level(v) | Ej_16/Ej_17 = 2^(Qb^17 − Qb^18) infinitesimal; Ej_55 against Ej_50^k: Qb^56 − k·Qb^51 > 0 for every standard k | Moderate, respectively not moderate, as stated. |
| 3.17 | Print(sku(d), ε) at ε = 0, −1/10; tix at n = 0, 1 | width ≤ width + 0 true; width ≤ width − 0.1 false on the nonempty set of lanes; 1, 1/4 | The Check is true; tix > 0. |
| 3.18 Check | (e_u, h_u) = (1, 1), (e_w, h_w) = (0, 0), request (1, 1/2) | regret(u) = max(0, 1/2) = 1/2, regret(w) = max(1, −1/2) = 1 | pick = u; both shortfalls count. |
| 3.19(a), headline | K = ℚ, one entry, r = 1; r = 0; r = −1; σ = ∅; ι = ∅ | b ∈ {±1, ±2} (log 3 = 1.0986 > 1), b·a ∈ {0, ±1, ±2}: a ∈ {0, ±1, ±2, ±1/2}, seven families, each of price ≤ log 2 < 1; for r ≤ 0 and σ nonempty the set is empty since prices are ≥ 0 (RestrictionSpacesOfStations §1.2(c)); one family; one family | Finite in every case; without clearing, 2^(−k) gives infinitely many. |
| 3.19(b) | ε = 1/2 at ±0.4; ε = 1/4 on [−1, 1] | boxes −1 and 0; truncation gives 0 and 0 although 0.8 > 1/2; values −4, …, 4, nine | Floor boxes separate. |
| 4.21(a) Check | u_j = −1 | side(−1) = ⌈0.3679⌉ = 1, the box is {0} (InterpolationAtRetainedPlaces §2.7), the fresh desk has e = log 1 = 0 ≥ C·(−#J) | True. |
| 4.22(a)–(b), (d) | ℚ, kit (1): surcharge = log 1 + 0 + 1 = 1 (RestrictionSpacesOfStationsPartII §1.3(b)); x_j = −1, y = 1, #J = 2981; J = ∅; L = ∅ | form = 2982 ≤ 2982·e^8 = 8889217; without log(#J + 1): e^8 = 2980.96 < 2982; curtain − g − 4 = q + 2·surcharge + 6 and (b) is (a) for d·y; the empty vector | True; the term log(#J + 1) is needed. |
| 4.22(c), (d) blurring | ℚ(∛2), A = (2), m = 2, x = 3; A = (1); 𝔽_2, m = 2; m = 0 | 6 = 2·3; 3/2 not integral; A = 2·B = 0, act(0)x = 0 ∈ {0}; A = 0 and the coordinates are 0 in ℤ/0 = ℤ | True over every field; junk values agree. |
| 4.22(d) Check | ℚ(∛2): #Aut, #Arch, the count of 4.24 | 1, 3; #I·1·#L·3 = 3·#I·#L against #I·C·D = 9·#I·#L | The count needs Galois, the laws do not. |
| 4.24(i), Check | g = 1 | 1 + 2e^(−5) = 1.0135 ≤ e^(e^(−1)) = 1.4447; with slack 0, 1 + 2e^(−1) = 1.7358 > 1.4447 | The four units of slack are needed. |
| 4.26 Check | A = 0, u = v = 0, coordinates in {−1, 0, 1} | Grading's fresh desk on a finite set has e = log # (PressureLawsAndTaggedPackets §2.3): #J·C·log 3 = 1.0986·#J·C ≤ C·(2·#J + slush) | True; the term 2·#J is needed. |
| 4.27, headline | A = 0, x_j = 1, y = 0; zero savings; the dial | entropy rods·pad·n·(1 − 2·fold), height 0; (iv) with save = 0 has height rods·(due(y) + #primes·depth·(boxOffice − entry)) ≥ rods·due(y), the height of (iii), since rods·entry + gap ≤ rods·boxOffice with gap ≥ 0; N ≥ 10^6 and n ≥ 10^6 for every dial | True; (iv) improves on (iii) only through the savings. See the question on m(n) > 0 and N ≥ 1. |
| 5.30(a) | band (1, 2), s.t = 1; n = 10, s.t = 1/4 | ℓ = 0.6931, μ_b = 0.5: 1/b = 0.5 ≤ μ_b/ℓ = 0.7213 ≤ 1/a = 1; μ_b/2 = 0.25 ≤ μ_b·log(2/ℓ) = 0.5299 ≤ 2; m = ⌈2.5⌉ = 3, m/n − s.t = 0.05 ∈ [0, 0.1) | True; the identity due(W, d)/n² = (m/n)·((W/n)·μ_b + (m/n)·κ + (μ_b/ℓ)·coeff·fader⁶/n) checked by expansion. |
| 5.30(d)–(e) | W; n = 100, overhead = 1, y = 1, s.t = 1 | overhead + curtain(n·w, fader) = n·w + 3·overhead + log(#Pod + 1) + fader + 10; X = 4 + 1 + 100 + 202 = 307 ≥ 6, M = 10, (n + 1)·M = 1010 ≥ 307, 2nM = 2000 < n² = 10000 | True. |
| 5.32 | ℚ(i) | rd = log 4/2 = log 2 = 0.6931 = diff(2); vouchers sum to s.t·ν·0.3466, the discriminant term of fare at factor 1 | The cancellation has the stated sign. |
| 5.33 | cube(x); tab | μ = log 2, ν = 1/2; Stock(x, 0) against the card value x − 0.693; tab = master + 2·master | Cube at its total, card at its earn. |
| 5.36 | (e, r/par, h, p/rent) = (−1, 0, 3, 2); (2, 2, 3, 3); (2, 1, 3, 5) | (a, b) = (0, 3), max(e − a, b − h) = 0; (2, 3), 0; (1, 5), max = 2 with both ≲ hypotheses violated | max(e − a, b − h) ≥ 0 always and ≈ 0 under the hypotheses; both hypotheses are needed. |
| Mathlib contract (F01) | K = ℚ, B = 1, A = ℂ, ℂ_2 | {−1, 0, 1}; norms 1, 0.5, 0.25, … | Repaired. |

For the sections no repair touched and the sample did not reach (1.1, 1.4, 1.8, 2.14, 3.16, 4.20, 4.23, 4.25, 5.28, 5.29, 5.31, 5.34), the previous review's rows carry computed values and were relied on; I recomputed those of 5.28 (2·Qb^75 < 100·Qb^76; 40·Qb/8192 against 1000·Qb^76·log 2 on exponents), 5.29 (earn = −log 2 at the slot (1, 2)) and 4.20 (base = n·pad·#L·deg/pad = n·rods), with the same results.

### Duplication, ownership and suppliers

Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean); `PadicComplex.charZero` and `PadicComplex.isAlgClosed` (Mathlib/NumberTheory/Padics/Complex.lean); `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean); `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and `TauCeti.finite_setOf_absMulHeight₁_le` (TauCeti/NumberTheory/Height/Absolute.lean). DiophantineApproximationAndTranscendence §0.3 exists on main ("0.3 Finiteness and size estimates"). Each is cited and not restated; 3.19(a) is a corollary with its own statement (families of matrices of bounded clearing price), and 1.2(c) is the subject of C04.

Searches by object over main and the open roadmap pull requests (soundstage, scenery, playhouse, "blurred by", guest ceiling) found no other roadmap that states them. The design proposes no fully qualified Lean name. The list of board packages under review that I was given names none, so ownership against board packages was checked only against the designs I could read (below).

Every cross-roadmap citation was resolved again at the heads of today:

| Supplier | Where read | Sections confirmed |
| --- | --- | --- |
| InterpolationAtRetainedPlaces | its board design, board pull request 46294 at head 9069861 (it has moved since the previous round) | 1.1, 1.3, 2.6, 2.7, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14, 5.19, 6.20 exist, with 5.22 outside the family's numbering as the Conventions say. Read for content: §2.7 (boxes {0, …, side − 1}), §2.9 (slush, the ceiling), §2.10 (Fits, the masked cap u + 2 + max(0, v − n·t·ℓ) + slush, which is utility at #J = 1), §2.11(a)–(c), §3.12 (bill, duty, the two paints with w ≥ 10 and w ≥ 0, Copy), §3.13 (dutyB, fresh rods, the spin with w ≥ 10 and g ≥ 1), §5.19 (Masked, Discount with the bound h·m·log p·D²·#L − ρ(v)), §6.20(a)–(d). Each states what is used, with hypotheses that cover the use. |
| SimultaneousArithmeticRealization | its board design, board pull request 45053 at 0a2018a | 1.1, 1.2, 2.7 (the clauses of a dial, as 2.11 lists them), 2.8 (vol S(r) = ρ·width), 2.9 (#retain·wt_K ≤ l), 3.12 (Supply, Short, TrueOn at trim 0 is PowerTag), 3.13, 3.14, 3.15, 4.16(a), 4.17(a). |
| ObstructionToMixingPartIII | its board design as submitted (board pull request 46257, now merged into the board) | 6.20 (bit = Qbits_K/2^20 exact, N0 = n^128, ballast, env(L) with the four exponents, Large, (c) for j > 4), 6.21(b), (d). |
| HyperfiniteLengthCategories and its Parts II and V | their board designs | 2.4, 2.5, 3.6, 3.7, 3.8, 4.9–4.11; 1.1, 1.2 (with (e)), 4.12, 5.14; 1.1 (with the width of (c)), 1.2. |
| RestrictionSpacesOfStations and its Parts II, III, V, VI | open roadmap pull requests (Part II is pull request 9230) | 1.1 (logHouse(x) ≤ r exactly when r ≥ 0 and all \|σ(x)\| ≤ e^r), 1.2 (with (c) for a finite nonempty family; price 0 for the empty family), 1.4–1.7; Part II 1.1–1.4 (act over every field, surcharge = log[K : ℚ] + cost + 1), 3.8, 3.9, 3.13, 5.19; Part III 1.2, 1.6, 2.7, 2.9; Part V 1.5, 3.10–3.14; Part VI 1.2 (the three page classes are fields of Fair). |
| PressureLawsAndTaggedPackets and its Parts II, III, IV, XI | open roadmap pull requests | Conventions, 1.1, 1.4, 1.5, 1.7, 1.9, 2.1, 2.3 (fresh desks with e = log #α, image, kernel, block), 2.5, 2.6, 2.12 (discFactor 1 on powers of 2, else 4); II 1.3; III 3.7, 3.8, 4.9; IV 1.1, 2.2, 5.10; XI 1.2. |
| GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices | open roadmap pull requests | 1.1 (levels, with (b) and (c)), 1.2, 1.3, 1.4, 2.5, 3.7–3.9, 5.15(b), (d); 1.3, 1.5, 1.6. |
| SimultaneousNearMinimizers §4.21, SimultaneousArithmeticRealizationPartV §5.24 (named under Downstream consumers) | open roadmap pull requests | Both headings exist with the stated subjects. |

No supplier is later than this roadmap's place, none is on the list of roadmaps never to be cited as suppliers, and the plan declares no supplier addition, so there is none to review.

Overlap check: read RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, SimultaneousArithmeticRealizationPartIII and RestrictionSpacesOfStations (the five open roadmaps closest in vocabulary; the two other lists are empty); shared objects and their owners: clients, carts, cashBound and the local differents → RestrictionSpacesOfStationsPartIII §§1.2 and 2.9; frames, readers, inputs and deliveries → GlobalAndLocalRegisters §§1.3, 1.4, 2.5 and 5.15; the proof of Audience → SimultaneousArithmeticRealizationPartV §5.24; clearing prices, kits and station parameters → RestrictionSpacesOfStations §§1.2, 1.4 and 1.7. This roadmap cites each and owns none of them. SimultaneousArithmeticRealizationPartV §2.9 uses the word Ink for a predicate on signals of a play, a different object from the ink of 1.5 (a book of a scenery); SimultaneousArithmeticRealizationPartIII owns the initial stock of a theater (its §3.16), which this roadmap does not state. No other open pull request changes this roadmap, none drops an id it cites, and it cites no id that only a revision defines.

The dependency check:

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 808 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. Inside the roadmap the dependency lines force the order of the layers: 2.11 needs 1.1 and 1.9, 2.13 needs 1.1–1.4; 3.16 needs 1.2 and 3.19 needs 2.13; 4.20 needs 3.16 and 3.17; 5.28 needs 2.15 and 3.19, and 5.31 needs 4.27. 5.31 needs 5.36 and 5.36 needs 5.28–5.30 only, so the stock theorem's place at the end of the layer creates no cycle.

### Completeness, headlines and downstream use

Every section has its hypotheses, a locator, a status and a *Needs:* line; every layer ends with Examples and Dependencies. Every Check was evaluated (the table above, and the previous round's rows for the rest): all are true and each separates a named wrong variant (prime ideals against embeddings, ceiling against floor, truncation against floor, the missing lanes in par, the missing log(#J + 1), the missing 2·#J, the slack of the curtain, the exponent 4 against 5).

Headline theorems of the Summary: the count of retained places (1.2(c)), the premises (2.13), finite menus (3.19) and the four supplies (4.27). The plan for the Lean file states 1.2(c) and 3.19(a) against Mathlib alone and names the other three in the module docstring with the carriers each lacks; I checked those reasons against the suppliers as they are now: internal types, dials, stocks, theaters, hosts, the veto, SKUs, items, setups, desks and tags are stated only in roadmaps that are designs or open pull requests, none in the pinned libraries, so none of those headlines is statable at the pins. There is no `Suggested.lean` at the design stage and this lane does not elaborate: no file was elaborated, no one-tactic probe was run, and C04 is decided by reading.

Downstream use: the premises (2.13; consumed by Part III), 10 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Hospitality → SimultaneousArithmeticRealization §4.16(a); Uniform(K0) → SimultaneousArithmeticRealization §4.17(a); a soundstage z → 1.1(b); z.K0 = ★K0 and the internal u with u² = −1 → HyperfiniteLengthCategories §§2.4–2.5; an internal scenery → 1.2(a); Premises → 2.13 (StageLimits 1.1, On 2.11, padCount 2.12, Score and a house, the veto of ObstructionToMixingPartIII §6.21(b)); snapshot(s) = z → 1.4.

Downstream use: the choreography of Retail (3.19(c); consumed by Parts III and V), 6 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; every internal scenery with Premises → 2.13; an internal program on it → 1.3(a); ★bits = runbits = Ejbits_30 − 1 → HyperfiniteLengthCategoriesPartII §5.14(e); Retail → 3.18 (boxed flyers and Print of 3.17, items of SimultaneousArithmeticRealization §3.12(b)); the finiteness that makes the menu finite → 3.19(a)–(b).

Downstream use: the cart key keeps (5.34 with 5.33; consumed by Parts III–V), 8 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; OffBook → 5.28; NilSale → 5.32; a client and a cart filled at raw(v) → RestrictionSpacesOfStationsPartIII §2.9(b) and 1.1(c); Stock(earn, cashBound(c)) → 5.33 through 5.31 and 5.36; look = index → 5.29 and 3.18; the rate and cost of mask(k) in showing(v) → 1.7(c) and 1.8; Quality's error 1/N → SimultaneousArithmeticRealization §3.15(c).

The Summary opens with the end goals the filed text names (the zeros and the rank statements for elliptic curves over ℚ, finiteness of Ш), the roadmaps that state them and the parts in between.

### The filed text

Compared section by section with the filed text of board issue 41809.

| Filed section | Here | Comparison |
| --- | --- | --- |
| Scope, Statuses, Notation, "Owned elsewhere" (unnumbered) | Summary, Conventions, Downstream consumers, Scope and ownership | carried; the headline, the six hypotheses and their suppliers are cited with the suppliers' own section ids (§21(d) is §6.21(d), and so on, by the table of the Conventions); the later parts of the family are cited by name |
| 1–9 | 1.1–1.9 | reworded; 1.2(c) added beside the filed statement of §2 |
| 10–15 | 2.10–2.15 | reworded; in §10 the filed 2^⌊Qbits_K/2^20⌋ is written with the exact quotient, the same number (ObstructionToMixingPartIII §6.20(a)) |
| 16–19 | 3.16–3.19 | reworded; the route of 19(a) names Mathlib's direct statement beside the filed route |
| 20–21, 23–27 | 4.20, 4.21, 4.23–4.27 | reworded |
| 22 | 4.22 | (a)–(c) reworded; (d) added as the general form they follow from |
| 28, 30–32, 34 | 5.28, 5.30–5.32, 5.34 | reworded |
| 29 | 5.29 and 5.36 | moved: the theorem stands in 5.36, its statement unchanged |
| 33 | 5.33 | corrected: F05 of the first review (the final cart clause carries OffBook and PrismAPI, as the library's declaration does) |
| 35 | 5.35 | reworded comparison; R misread (C01) |

Filed text: 35 sections compared; departures: none.

## Not verifiable

- No Lean was elaborated: the design has no `Suggested.lean` and this lane does not elaborate. Imports, binders and the padding probe remain for the package stage.
- The formal library was read, not rebuilt: that each cited declaration has a closed proof term was checked by reading the sampled files, not by the kernel.
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers as the place where a delivery is constructed, could not be opened: that roadmap is a board package whose design I had no copy of. No statement of this roadmap depends on it; the delivery class consumed here is GlobalAndLocalRegisters §5.15(d), which I read.
- The complete file list of the formal repository was not retrieved; the arrangement was compared against the modules the family cites (their paths and import lines).

Automatic checks set aside as false positives: the list of cross-roadmap citations "found nowhere" (InterpolationAtRetainedPlaces, HyperfiniteLengthCategories and its Parts II and V, SimultaneousArithmeticRealization, ObstructionToMixingPartIII): each is a design on the board, which that search does not read, and each cited section was confirmed above; the seventh, GlobalAndLocalRegistersPartV, is the item under "Not verifiable".

Source independence: 31 passages compared with 3 sources (21 with files of OAI26lib, 5 with OAI26BSD, 5 with OAI26TSF), none shared beyond section titles and formulas; largest share OAI26lib, 37 of 53 locators; contents compared with OAI26lib through the paths and imports of the cited modules: the sections follow one or a few modules each, as the filed text prescribes, and the layers are forced by the dependency lines listed above (independent). The repository's complete file list was not read.

Research link: OpenAI (2026), OAI26TSF Theorem 15.1 (interpolation at all retained places) and Theorem 8.19 (simultaneous divisibility), and OAI26BSD Proposition 3.43, are the manuscript statements whose formal route this part prepares; its consumers state the zeros and rank theorems for elliptic curves over ℚ and finiteness of Ш. Rests on the README's Summary and 5.35 and on the passages opened.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

## Source issues

- none

## For the human reviewers

- Not tested: the complete file list of the formal repository (OAI26lib, 37 of 53 locators) was not read; arrangement was compared only against the cited modules' paths and imports.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3a28fc4992350376061e07e7155d629f4a964115", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
