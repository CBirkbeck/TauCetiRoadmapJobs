<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46303#issuecomment-8091752633 -->
Review (codex) of 3f5083c

Verdict: needs_changes

**Source independence:** 20 target passages compared with 3 sources; no copied nonmathematical prose or reused table/figure identified. OAI26lib has the largest share, 37 of 53 explicit source-key references, including conventions and references. The manuscript contents and opened module dependencies do not give a one-to-one chapter sequence for the five layers: objects → premises/menus → supplies → stock is forced by their cited inputs. The complete formal-repository contents comparison remains unverified.

**Research link:** OpenAI (2026), OAI26TSF Theorems 8.19 and 15.1, connects supply and stock estimates to simultaneous divisibility and interpolation at retained places. OAI26BSD Proposition 3.43 concerns uniform arithmetic interpolation. This rests on the opened source passages, not independent verification of the final arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The bounded-conjugates contract needs the normed-algebra hypothesis.

   The Mathlib contract in `packages/InterpolationAtRetainedPlacesPartII/design/README.md`, line 845, permits a false application to nonarchimedean conjugates. It says that the integral elements of K whose images under every ring map K → A have norm at most B form a finite set, without restricting A's norm. At the pin, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`, lines 88–89 and 109, `NumberField.Embeddings.finite_of_norm_le` assumes `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`. The last condition uses the usual norm on ℚ. Take K = ℚ, A = ℂ₂ and B = 1: all the distinct integers 2^k qualify, since their norms are 2^(−k) ≤ 1. In particular the norms of 1, 2 and 4 are 1, 1/2 and 1/4. Algebraic closedness and characteristic zero alone, as in the preceding contracts, do not prevent this counterexample.

   Add the pinned theorem's full hypotheses to this sentence: K is a number field, B is real, and A is an algebraically closed normed field with a normed ℚ-algebra structure. Equivalently, specify that its norm restricts to the usual rational absolute value. This excludes the counterexample because the image of 2 would have to have norm 2, not 1/2. The application in 3.19(a) already takes complex conjugates and needs no change.

2. **F02** (P2) The generic coordinate laws are confined to Galois fields and nonempty lanes.

   The standing assumptions of Layer 4, line 456 of the design README, restrict every statement there to K Galois and L nonempty, explicitly retaining this restriction even for constructions that allow empty L. Thus 4.22(a)–(c), lines 504–508, does not deliver the general scalar, curtain and divisibility laws supported by its sources. This is a restriction to the intended application, contrary to the general-library requirement. OAI26lib, `EllipticRank/Ambient/Supply/Tempo.lean`, lines 18–19, 27–28 and 56–60, states the scalar and curtain bounds over an arbitrary number field, with finite L and J for the sum bound and no nonemptiness assumption. `Ambient/Supply/MuteSign.lean`, lines 18–35 and 46–50, states the algebraic blurring laws over a field and its final coordinate law over a number field; neither requires Galoisness or nonempty L.

   Add these general forms in 4.22 and identify the filed scenery forms as their special cases; retain the filed statements. The scalar and curtain laws should allow every number field and finite L, J, and the blurring laws should have the hypotheses of the corresponding source declarations. For a concrete excluded case, K = ℚ(∛2), one lane, one input, A = 1/2, d = 2 and (x,y) = (2,1) give the same integral residual 2·1 − 2 = 0; blurring A = 2 by m = 2 sends x = 3 to 6 = 2·3. With L empty, the residual is the unique empty vector and every coordinate inequality is vacuous. These cases require neither a scenery nor a Galois hypothesis. No supplier addition or change of the four-supplies hypotheses is needed.

**Summary.** The earlier findings are resolved, including the availability of the three previously missing suppliers. Two findings remain: the bounded-conjugates contract omits the compatibility of the norm with the rational absolute value, and the general coordinate laws in 4.22 are restricted to the scenery's special hypotheses. There are no small corrections or format notes; both dependency checks pass.

## Verified sound

This review read the design README, the 36 targets of the plan, the three-entry source manifest, the previous review and repair, and the 35 numbered sections of the filed text. It inspected the repaired passages first, then the new seeded sample and the remaining mathematical routes and Checks. Earlier adversarial rows were reused only for unchanged passages with explicit computed values; the table below includes fresh checks of the sampled targets and repaired objects. No maintainer notes were supplied.

The design contains no executable algorithm, sorry'd data, `set_option`, machine path or source-code reproduction. It imports the earlier roadmaps' objects rather than planning them again. The plan has no supplier additions and `gaps` is empty. The stock theorem's separate section 5.36 removes the apparent definition/theorem cycle with 5.30 while retaining the filed theorem.

### Earlier findings, checked individually

The previous review's findings are F01–F05 in the repair report. These identifiers below refer to that review, not the new R01–R02 above.

| Earlier remark | Repaired passage or disposition | Verification and result |
| --- | --- | --- |
| F01, unavailable suppliers | The contracts still cite “§6.20 … broad scripts … richness” of InterpolationAtRetainedPlaces, “§4.16 … hosts and Hospitality” and “§4.17 … Score … Uniform” of SimultaneousArithmeticRealization, and “§6.21 … the veto … the goal” of ObstructionToMixingPartIII. | Resolved by availability. Read the actual design heads: board pull request 46294 at b0e679d, 45053 at 0a2018a, and 46257 at 99e8136. Their cited sections exist and supply the objects; details below. The repair's “not actionable in this package” disposition is justified. It is not re-raised, and no duplicate planning is requested. |
| F02, level attribution | 2.14, line 330: “The momentum space has level 5 …; the pages therefore have level 6”. | Repaired. OAI26lib `Ambient/Booking.lean`, `Scenery.space`, lines 26–27, bounds the momentum type; `spines`, lines 29–39, takes a subtype of its power set and a product with ℕ. The plan agrees. |
| F03, logarithmic house | Supplier contract, line 881: “logHouse(x) ≤ r exactly when r ≥ 0 and every |σ(x)| ≤ e^r”. | Repaired. RestrictionSpacesOfStations §1.1(a), `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, line 55, has this condition. At (0,−1) both sides are false; at (1,0) both true; at (1/2,−1/2) both false. The one-way uses in 3.19 and 4.22 remain valid. |
| F04, artificial Print predicate | Formal-statements paragraph, line 63: the module docstring is to name “Retail and the item of least regret 3.18” as not statable, identifying flyers, SKUs, stripes, items and Print. | Repaired. No arbitrary Print predicate remains in the Lean plan. OAI26lib `Ambient/Menu/Retail.lean`, `index_spec`, lines 65–71, uses actual flyers and items and concludes actual Print. |
| F05, cart Stock assumptions | 5.33, line 747: “under OffBook and PrismAPI, with NilSale (5.32), Stock(earn, cashBound(c))”. | Repaired. OAI26lib `Ambient/Offers/Boxcar.lean`, `cart_stock`, lines 96–98, has both instance arguments. Structural cart facts remain separate. The plan agrees; the repair records filed §33 as `corrected: F05`. |
| C01, elementary Lean padding | Line 63: “The forms and common denominators of 3.16(a), the box lemma of 3.19(b), blurring 4.22(c) and every other statement are stated in this README only.” | Repaired. The elementary blurring test still computes 0 = 0·0 and 0 = 2·0, but is no longer proposed as a sorried acceptance theorem. |

The changed numbering sentence is accurate: InterpolationAtRetainedPlaces has the additional §5.22, “Mesh coupons and their price”, outside the family's original numbering. The repaired level, house and instance-assumption patterns were checked elsewhere: 2.15 and 5.34 use the same input/scale conventions; 3.19 and 4.22 use the nonnegative logarithmic house; 5.31, 5.32 and 5.34 retain their OffBook/PrismAPI hypotheses.

### Source verification

All 15 requested seeded targets were compared with the cited source text at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. No locator in the design is expressly marked unverified. The formal sources have paths and declaration names, not printed theorem/page numbers. In the next table their paths are relative to `lean/OAI/NumberTheory/EllipticRank`; line numbers refer to the OAI26lib extractions. Source headers identify the authors' repository and the same commit. No new source or manifest edit was needed.

| Sample | Locator opened | Comparison |
| --- | --- | --- |
| 1.5 Ink and performances | `Ambient/Ink.lean`, wf, ink, Inked, lines 16–23; `Ambient/Performance.lean`, Runnable through label, lines 18–59 | The fixed-frame label test, inclusion of ink, seven runnable conditions, internal production and standard-prime labels agree. |
| 1.6 Pads and raw registers | `Arrow/Raw.lean`, pick, pack, raw_vol, poke, strut, one, add, mul, block, lines 26–111; `Arrow/Screen.lean`, volume, Airy, Small, wires and arrows, lines 25–117 | Domains, left inverse, order of composition, airiness and transferred bounds agree. |
| 1.9 The canopy | `Dense/Canopy.lean`, logUnit, base, slide, Canopy, lines 15–30 | Natural floor, scalar strut, zero power, penultimate kernel and dimension cap agree; large W excludes W = 0 and 1. |
| 2.11 The pitch | `Ambient/Pitch.lean`, floor estimate, W, offset, width, env, d, On, start, lines 27–134 | N, n, k, bell, ballast and the four logarithms agree. The natural subtraction issue is avoided by reading x − 1 in the ordered field in the inequality. |
| 2.12 Capacities | `Ambient/Capacity.lean`, padCount, pad_large, degree, padCard, pad_capacity, place_capacity, four fits, lines 17–69 | Cloud indices 640000000 and 630000000, factors and four capacity inequalities agree. |
| 2.13 The premises | `Ambient/Premises.lean`, Privileges, Premises and premises, lines 21–39, proof through line 90 | WAPI, Goal, Hospitality, Uniform, equality of K0 and an internal square root of −1 all retained. |
| 3.19 Finite menus | `Ambient/Menu/Baskets.lean`, baskets, lines 14–30; `Ambient/Menu/Placard.lean`, box, Code, Bid, cover, program, works, lines 24–90; `Ambient/Choreography.lean`, Choreography and retail | Arbitrary finite matrix-family indices, strict price bound, floor boxes, realised-code representatives and WAPI on choreography agree. |
| 4.22 Rooms, curtains and blurring | `Ambient/Supply/Tempo.lean`, fits_scalar, Room, curtain, Room.size, lines 27–76; `MuteSign.lean`, Blurred and its laws, lines 18–55 | Formulas, nonzero denominator and two surcharges agree. The sources have the wider hypotheses described in R02. |
| 4.23 Rollers | `Ambient/Supply/Roller.lean`, Roller, Ready, spin, lines 27–54, branch calculation lines 76–78 | Finite nonempty blocks/lanes, Galoisness, positive order, w ≥ 10, g ≥ 1 and Packets retained. Entropy and height use the correct degree factor. |
| 4.27 The four supplies | `Ambient/Supply/Supply.lean`, depth, sale, room, cash, entry, due, boxOffice, cube, direct, generic, rebate, lines 21–90 and rebate proof | Zero-column, direct, room and discounted branches are distinct; Grading, PrismAPI, Packets and Harvest occur where required. The correction for gap has the stated sign. |
| 5.32 Nil sales | `Ambient/Offers/NilSale.lean`, coupon, NilSale, lines 23–35; `PlayerCredit.lean`, lint, voucher, voucher_est, sale_voucher, lines 25–66; `Payback.lean`, fits, refund, nilSale, lines 23–60 | Normalisation by area, clearing allowance, local different, light sum and OffBook/PrismAPI on nilSale agree. |
| 5.33 Cards, cubes and carts | `Ambient/Offers/Headliner.lean`, card through card_stock, lines 21–127; `Repertoire.lean`, width_size through cart_fit, lines 24–68; `Boxcar.lean`, cart_kind, blur, cart_coupon, cart_cash, cart_stock, lines 26–113 | The repaired final clause matches the source. Cube stock is at total, whereas card stock is at earn. |
| 5.34 Keys | `Ambient/Offers/Reservations.lean`, Keeps, look, Stock.keeps, key definitions, legality and keeps theorems, lines 23–79 | Stock gives both rate and cost inequalities with genuine Print; Quality contributes 1/fader, tiny at either view. |
| 5.35 What the manuscripts state | OAI26BSD Definitions 3.29–3.30, printed pp. 50–51; §3.5.1, p. 62; Definition 3.42 and Proposition 3.43, p. 63. OAI26TSF §15.1.1, p. 398; Theorem 15.1, p. 399; §15.1.4, p. 401; cancellation paragraph, p. 412; Theorem 8.19, p. 175 | Checked the printed page numbers, internal versus standard field, retained-prime bounds, the square-root distinction, two-sided Δ conditions, mesh, three alternatives and kernel-height assumptions. These are comparisons, not imported substitutes for the library statements. |
| 5.36 The stock theorem | `Ambient/Offers/Ticket.lean`, Stock, OffBook, stock, lines 52–108 | Clipping of entropy, upward clipping of height, caps, actual Retail and the quantifiers in Stock agree. PrismAPI is not an extra hypothesis of this particular theorem. |

Five further passages were compared against their sources: 1.1 with `Ambient/Budget.lean` (View, StageLimits, params); 2.14 with `Ambient/Booking.lean` (space and spines); 3.16 with `Ambient/Menu/Usher.lean` (Coherent and form_value); 3.18 with `Ambient/Menu/Retail.lean` (Retail and index_spec); and 5.30(e) with `Ambient/Offers/HouseFull.lean` (Fit.slop and Fit.house, lines 31–50). Budget is readable now; the previous supplemental-fetch limitation is closed. For the manuscript comparisons, inspected passages include OAI26BSD extraction lines 2451–2492 and 3054–3096, and OAI26TSF lines 8643–8683, 19872–19916, 20017–20053 and 20565–20591. None of these comparisons exposed copied nonmathematical prose or a reused source table or figure.

### Adversarial calculations

These are checks of statements and conventions, not numerical substitutes for the existence theorems. Nonstandard comparisons use exponent ratios and the cited scale laws; no ordinary finite number is treated as infinite. Zero rings are excluded by the field/number-field hypotheses. Positive orders, nonzero clearing denominators, nonempty block sets and the scene's nonempty lanes are checked before divisions; R02 concerns the generic laws that need no such lane restriction.

| Statement | Instances tried | Values computed on the two sides | Result / change |
| --- | --- | --- | --- |
| 1.2(c), count and weights | ℚ(i), Π = {2,3}; ℚ, empty Π; ℚ(∛2) | 4 = 2·2 embeddings; each prime has mass 2·(1/2) = 1; empty count 0 = 0·1; cubic count 3 per prime | Ramification does not identify embeddings; non-Galois general form retained. |
| 1.3–1.4, keys and matching | Empty item set; one-slot integer tables; change K0 | Option ∅ has 1 member; integer tables give ℵ₀ keys; equality at unchanged K0 is 0 = 0, after changing it to 1 is 0 = 1 | Countability is not nonemptiness of the menu; Like keeps parameter equality. |
| 1.5, ink and Runnable | F = wf and F ≠ wf; A = 0 and A = 1 | Ink predicate is true and false respectively; the lower age condition is 1 ≤ 0, false, versus 1 ≤ 1, true | An unrestricted book does not define this ink. Other Runnable fields remain necessary. |
| 1.6, projections and order | Two pads; two noncommuting row shears M = ((1,1),(0,1)), N = ((1,0),(1,1)) | pick₁(poke₁(3)) = 3; poke₁(pick₁(2,3)) = (0,3); MN(1,0) = (2,1), NM(1,0) = (1,1) | The inverse is on the indicated side; strut(MN) = strut(M) ∘ strut(N). |
| 1.7, six pairs and gong | Volume 1; φ = 2, x = (1,3), y = (4,5) | Six has 4 + 8 = 12 scalar coordinates; gong = (4,5)+(2,6) = (6,11); gate/full rates 1 and 2 | Pairing, plus sign and factor 2 agree with Quality. |
| 1.8, airiness | pad = Ej₁₄, width ≤ rolls | volume ≤ Ej₁₄·Q₅₀₀₀₀₀₀₀₀; log₂ upper bound = Qbits_K^15 + 2^(idx^500000001), below Qbits_K^18 = log₂ Ej₁₇ | Both view bounds have room; this uses the actual scale definitions. |
| 1.9, canopy floor | n = 0,1,2,10 | logUnit = 0,1,2,14; base = 1,2,4,16384; at 10, 16384 ≤ exp(10) ≈ 22026.466, while 32768 exceeds it | Correct floor. W = 0 or 1 cannot satisfy the canopy's largeness condition. |
| 2.10, drum | Exponents 4 and 5 | 512/2²⁰ = .00048828125 < .00057 < 640/2²⁰ = .0006103515625; 10000 log H/N0⁴⁰ = 10000 log 2/N0¹⁰ tends to 0 | The exponent 5 and power 40 have the required direction. |
| 2.11, pitch | x = 0,1,2,10; bell indices 4 and 20 | Floor products 0, .693147, 1.386294, 9.704061 lie in [x−1,x]; nearest integer at 2 gives 2.079442 > 2. Ej₄/Ej₄ = 1, but Ej₂₀/Ej₄^k = 2^(Qbits_K^21−kQbits_K^5) is infinite for fixed k | Floor and the strict largeness condition are essential. |
| 2.12, capacities | Maximal lane/degree bounds | padCard ≤ Ej₁₄·Cloud₆₄₀₀₀₀₀₀₀²; logarithm = log Ej₁₄ + 2 Slack₆₄₀₀₀₀₀₀₀. Slack₆₃₀₀₀₀₀₀₀/Slack₆₄₀₀₀₀₀₀₀ = 2^(floor(Qbits_K/idx^630000000)−floor(Qbits_K/idx^640000000)), infinite | The smaller Cloud index gives the larger capacity. |
| 2.13, premises | ℚ(i) and ℚ(√−3) | i² = −1; (a+b√−3)² = −1 forces ab = 0 and then a² = −1 or b² = 1/3, impossible for rational a,b | Totally complex and Galois do not imply the extra square-root condition. |
| 2.14–2.15, repaired levels and scalar agreement | Momentum bound ℶ₅; both views | Power-set bound 2^ℶ₅ = ℶ₆, subtype and product with ℕ remain ≤ ℶ₆; transferred l = Ej₁₅ and L = Ej₁₆ at both views | F02 repaired; scalar agreement does not dispense with Ready or delivery. |
| 3.16, denominator and empty lanes | A = 1/2, d = 2, (x,y) = (2,1); d = 1 | Integral residual 2·1−2 = 0 = 2(1−(1/2)·2); without clearing, the integral-entry action gives 1 rather than 0 | The nonintegral-entry junk action is correctly excluded. |
| 3.17–3.18, tolerances and regret | tix at n = 0,1; printing items (1,1),(0,0), request (1,1/2) | tix = 1,1/4; regrets max(0,1/2) = 1/2 and max(1,−1/2) = 1 | Both shortfalls count. Constant-true Print preserves these numbers but loses stripe information; F04 repaired. |
| 3.19(a), finite families | ℚ, one entry, r = 1; r = 0; empty index | Exactly 0, ±1, ±2, ±1/2, seven families. Numerator and nonzero denominator have absolute value ≤ 2. At r = 0 the strict-price set is empty; the empty family's price is 0 | The denominator is bounded too; bounded rational conjugates alone would leave infinitely many 2^(−k). |
| 3.19(b), boxes | ε = 1/4 on [−1,1]; ε = 1/2 at ±.4 | Range −4,…,4 has 9 values; floors at ±.4 are −1 and 0, whereas truncations are both 0 and the distance .8 > .5 | Floor convention tests a genuine wrong variant. |
| 4.20–4.21, normalisation and fresh inputs | D = 2, two lanes, three pads, n = 5; u = (−1,−2) | base = 5·(3·2·2)/3 = 20 = par; omitting lanes gives 10. At negative widths fresh coordinates are 0, entropy 0 ≥ 4(−3) = −12 | No division by zero; negative widths are allowed. |
| 4.22, curtain | Over ℚ, #J = 2981, all A_j = 1, d = 1, x_j = −1, y = 1, q = 0, surcharge = 1 | Residual 2982; full bound 2982 exp(8) ≈ 8889216.717; omitted-log bound exp(8) ≈ 2980.958 < 2982 | The input-count term is necessary. |
| 4.22, generality and blurring | K = ℚ(∛2), A = 2, m = 2, x = 3; A = 1; L empty; m = 0 | 6 = 2·3 versus 3 not in 2O_K; empty vector has no failing coordinate; blurred by 0 means A = 0 | R02 adds the source's general forms. The number-field example 3/2 is not integral, so the negative control persists. |
| 4.23, roller factor | ℚ(i), two lanes, three blocks | D = 2, C = 4; sum over colours of #L·p = 4p = C·p; pad coordinates number 3·2·2·2 = 24 | Galois degree, lanes and block division are distinct factors. |
| 4.24, loom slack | g = 1; m = 1 | 1+2exp(−5) ≈ 1.013476 ≤ exp(exp(−1)) ≈ 1.444668; without slack 1+2exp(−1) ≈ 1.735759; log m = 0 | The four units of curtain slack suffice; m = 0 is excluded from separation. |
| 4.25–4.27, savings and four supplies | Zero columns; zero savings and zero gap; J empty for the fresh part | Entropy target C Σu, height 0. Subtracted savings and correction are both 0, recovering the ordinary bound. Empty sum C·0 = 0 | No claim that a scenery's marked prime set can be empty. Direct and discounted terms retain their separate hypotheses. |
| 5.28–5.31, scales and fees | Band (1,2), thickness 1, x=y=0; orders 8 and 3 | μ = log 2 ≈ .693147, ν = 1/2, earn = −log 2; discriminant factor 1 versus 4, fee rd/4 versus rd. Ej₅₀^k/Ej₇₅ = 2^(kQbits_K^51−Qbits_K^76), infinitesimal | Negative earn is allowed; dyadic orders are essential to cancellation. |
| 5.32, nil sale | ℚ(i), p = 2 and an unramified p = 3, thickness 1 and ν = 1/2 | diff(2) = rd = log 2, diff(3) = 0; saving ≈ log 2/4 ≈ .173286795; fare's discriminant contribution minus saving ≈ 0 | The local sum and sign of the cancellation agree. |
| 5.33, cards/cubes/carts | Cube x = 2, y = 0; structural cart without menu assumptions | Cube target (2,0), card entropy 2−log 2 ≈ 1.306853. With U empty, Stock's nonemptiness conjunct is false for every pair | F05 repaired: the final cart theorem now carries OffBook and PrismAPI. |
| 5.34, keys | Quality error δ = Ej₇₅^(−1) | rate ≥ e_k−δ and cost ≤ h_k+δ; multiplying δ by Ej₅₀^k gives 2^(kQbits_K^51−Qbits_K^76), infinitesimal | Errors pass to both views in the correct direction. |
| 5.35, manuscript comparison | Endpoint mesh 1/n; n = 10, endpoint .26; discriminant cancellation | Adjacent mesh endpoints .2 and .3 differ by .1 = 1/n; each is within .1 of .26. For t = 1, ν = 1/2, R = log 2, R/4−Σ R_p/4 = 0 | This checks the comparison, not an identification of the manuscript's scales with Ej. |
| 5.36, clipping | (e,r/par,h,p/rent) = (−1,0,3,2), (2,2,3,3) | (a,b) = (0,3), (2,3); max(e−a,b−h) = 0 in both cases; tix is tiny | Upward height clipping makes the maximum nonnegative; together with its tiny upper bound it is approximately 0. |
| Mathlib contract, R01 | K = ℚ, B = 1, A = ℂ₂ versus ℂ | For integers 2^k the norms are 2^(−k) versus 2^k; first three 1,.5,.25 versus 1,2,4. The first bound admits infinitely many, the second only k = 0 | Missing norm compatibility is a real counterexample. |

### Library, duplication and supplier audit

Opened at the pins: `NumberField.Embeddings.card`, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61`; `NumberField.Embeddings.finite_of_norm_le`, the same file at line 109 and its binders at lines 88–89; `PadicComplex.charZero` and `PadicComplex.isAlgClosed`, `Mathlib/NumberTheory/Padics/Complex.lean:248` and 252; `IsGalois.card_aut_eq_finrank`, `Mathlib/FieldTheory/Galois/Basic.lean:106`; `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and `TauCeti.finite_setOf_absMulHeight₁_le`, `TauCeti/NumberTheory/Height/Absolute.lean:161` and 190. The Northcott declaration includes algebraicity and the degree bound. DiophantineApproximationAndTranscendence §0.3, lines 222–235 of its README on main, records these declarations.

Object searches covered the pinned libraries, board packages, main and indexed open roadmap heads: clearing prices/bounded conjugates, retained places, scenery, soundstage, canopy, cart stock and nil sales. The relevant existing owners are the cited embeddings/Northcott declarations and the station/register/arithmetic-realisation roadmaps. No second copy of this roadmap on main, conflicting edit, dropped cited id or dependency on a revision-only id was found. Similar vocabulary about retained places in GeometryOfNumbersAndQuadraticArithmetic concerns localization and genera, not this interpolation construction. The five closest open scopes were read; the other two closest-roadmap lists had no entries.

The following summarises the resolved supplier interfaces. For open content roadmaps the paths are `TauCetiRoadmap/<name>/README.md`; for board designs they are `packages/<name>/design/README.md`. Section numbers, rather than similar words in unrelated sections, were matched to the uses.

| Supplier and sections read | What is supplied and checked |
| --- | --- |
| InterpolationAtRetainedPlaces §§1.1, 1.3, 2.6–2.7, 2.9–2.11, 3.12–3.14, 5.19, 6.20; board pull request 46294, b0e679d | Mark laws; hues; loads; integer boxes; slush and entropy ceiling; Fits/caps; chunks/exact sequences; bill/duty, paints, Copy and fresh rods; twist comparison; Discount; finite lines and broad scripts. In particular §3.12 at lines 390–427 and §3.13 at 428–459 give the paints and spin with their stated hypotheses; §6.20 at 705–735 gives the broad-script contract. |
| SimultaneousArithmeticRealization §§1.1–1.2, 2.7–2.9, 3.12–3.15, 4.16–4.17; board pull request 45053, 0a2018a | Environments/Fits, tables, dials, stages and theaters; SKU/Item/Script, Limit, actions/lyrics, Quality, houses/Audience; Hospitality and Uniform. §§3.12–3.15 occupy lines 415–539, hosts 552–581, scores 583–627. The item base n·#D/ρ, Quality errors 1/N and Score's Packets constant K0/10^8 match the uses here. |
| ObstructionToMixingPartIII §§6.20–6.21; board pull request 46257, 99e8136 | N0, ballast, env, Large(Ej_j) for j > 4, Veto and Goal. No reverse prerequisite on this roadmap occurs in these three suppliers; mentions in summaries/consumers are forward uses. |
| GlobalAndLocalRegisters §§1.1–1.4, 2.5, 3.7–3.9, 5.15; pull request 9167, 7c69287 | Cardinal levels, spines/books, readers/frames, reader existence, input side conditions, registers/arrows, bundles, zooms/delivery class. The level operation used by the repaired 2.14 is power set followed by subtype/product. |
| HyperfiniteLengthCategories §§2.4–2.5, 3.6–3.8, 4.9–4.11; board design | Internal types and maps, named-parameter transfer, internal cardinality/arithmetic/testability and legality. The latter applies to internal key maps. |
| HyperfiniteLengthCategoriesPartII §§1.1–1.2, 4.12(a), 5.14; board design | Orders, moderate/tiny, light sets, Q/Slack/Cloud/Ej sequences. §4.12(a), lines 1308–1315, still states the small/light closure rules despite the added earlier layer; §5.14(b)–(e), lines 1479–1498, has the exact sequences used in the exponent checks. |
| HyperfiniteLengthCategoriesPartV §§1.1(c), 1.2(d); board design | The oracle width and Ready proposition. No proof of Ready is assumed from the definition. |
| RestrictionSpacesOfStations §§1.1–1.2, 1.4–1.7; pull request 9131, 6d21986 | Nonnegative logarithmic house, row sums and clearing prices; kits and station parameters; stamp bounds. The repaired r ≥ 0 equivalence is present. Empty-family commonPrice has the total infimum value 0, as §1.2's Check states. |
| RestrictionSpacesOfStationsPartII §§1.1–1.4, 3.13, 5.19 | Live/dyadic widths, priceB/htB, integral-entry action, coordinates and surcharge, sheets, booking and plus slots. The action's treatment of a nonintegral entry agrees with the 3.16 negative control. |
| RestrictionSpacesOfStationsPartIII §§1.2(d), 1.6(d), 2.7, 2.9; pull request 9112, cd41dea | Sum of local differents, clearing estimate, grid actions, clients/carts/cashBound. These are inputs to the application in 5.32–5.34, not duplicated constructions. |
| RestrictionSpacesOfStationsPartV §§1.5, 3.10–3.14; pull request 9182, 6bc38e1 | Loads, rooms/berths, clearing exponents, volumes, debt/depth and the inward exchange. The local coupon use retains the live-slot and parameter conditions. |
| SimultaneousFeasibilityOfPrices §§1.3, 1.5–1.6; pull request 8975, a3ca37f | Invariance, scale inequalities and rolls. The drum/pitch route checks all named inequalities before constructing a dial. |
| PressureLawsAndTaggedPackets Conventions, §§1.1, 1.4–1.5, 1.7, 1.9, 2.1, 2.3, 2.5–2.6, 2.12; pull request 7656, 4300cfd | Scenes, labels, flows/tests, tags, WAPI, Grading, Laws, Harvest and Packets, including discFactor. Definitions are not substituted for the conditional hypotheses of 4.27. |
| PressureLawsAndTaggedPacketsPartII §1.3; PartIII §§3.7–3.8, 4.9; PartIV §§1.1, 2.2, 5.10; PartXI §1.2 | Costs; PrismAPI and the cited WAPI implications; exact tests, kits/estates/charts; reveals and products. Heads inspected are 8410/b8bf580, 8415/2c122f3, 8422/9924448 and 8338/820666f respectively. |
| DiophantineApproximationAndTranscendence §0.3, main | The finiteness input and its Tau Ceti realisation, with degree and height bounds. |

Overlap check: read RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStations and SimultaneousArithmeticRealizationPartIII; shared objects and owners: clients/carts and local differents → RestrictionSpacesOfStationsPartIII §§1.2, 2.9; frames/readers/inputs/delivery class → GlobalAndLocalRegisters §§1.3, 1.4, 2.5, 5.15; Audience construction → SimultaneousArithmeticRealizationPartV §5.24; clearing prices/kits/station parameters → RestrictionSpacesOfStations §§1.2, 1.4, 1.7; initial item supply → SimultaneousArithmeticRealizationPartIII §3.16. This roadmap owns the flyer-to-stock application.

Dependency check output:

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 808 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was returned. The manual board-head resolution above is needed in addition to these outputs; absence from the current order is not a design-stage finding.

### Headline tests and downstream use

The summary's four headlines are the count of retained places, premises, finite menus with Retail, and the four supplies. The planned acceptance file retains 1.2(c) and 3.19(a) on pinned number-field, matrix, finite-set and real carriers. It names premises, full Retail/choreography and four supplies in its proposed module docstring with the unavailable internal/scenery/desk/SKU infrastructure. The source's public declaration names are locators, expressly not proposed declarations of this roadmap. The removed elementary forms/box/blurring API is not padding in the new plan.

There is no `Suggested.lean` in this design. Elaboration: **not available (this lane does not elaborate; say so in the report)**. Consequently there was no one-tactic elaboration, import test or `#check @` binder test. By reading the definitions and pinned declarations, the planned finite-family theorem is a real finiteness argument, not an unfolded definition. The retained-place count combines embedding counts over distinct primes and its weight/disjointness clauses; it does not restate a single existing theorem under another name. A future file must still be checked declaration by declaration.

Downstream use: premises, 6 clauses: soundstage → 1.1; K0 matching and internal i → 2.13; dial and four fits → 2.11–2.12; snapshot equality → 1.4; premise fields → 2.13; Goal/Hospitality/Uniform → ObstructionToMixingPartIII §6.21 and SimultaneousArithmeticRealization §§4.16–4.17, resolved above.

Downstream use: finite menus and Retail, 5 clauses: finite number-field matrix families → 3.19(a), RestrictionSpacesOfStations §1.2 and the pinned finiteness input in its complex case; finite codes → 3.19(b); genuine flyers/Print → 3.16–3.17 and SimultaneousArithmeticRealization §3.12; actual items and bounded comparison → 3.18; realised-code coverage and choreography → 3.19(b)–(c). The planned Lean file does not replace the last four clauses with an arbitrary predicate.

Downstream use: cart Stock and keys, 6 clauses: client/filled cart → RestrictionSpacesOfStationsPartIII §2.9; fitting advert → 5.29 and 5.33; supply → 4.27; NilSale → 5.32; Stock under OffBook and PrismAPI → repaired 5.33 with 5.31 and 5.36; rate/cost/Print at both views → 5.34 and Quality in SimultaneousArithmeticRealization §3.15.

Filed text: 35 sections compared; departures: none.

## Beyond the filed text

The design adds the general count in 1.2(c), explicit convention witnesses and negative controls, expanded scale comparisons and supplier-number translations, and the Lean acceptance plan. It separates the theorem of filed §29 into 5.36 without changing its mathematical statement. R01 concerns an added supplier-contract sentence. R02 asks for general forms alongside the filed scenery statements, not their replacement.

## Filed text

The specification is the filed text of board issue 41809. Its numbered clauses, constants, cited owners and T1/T2 statuses were compared with the design. Public file/declaration locators replace extraction-line locators without repointing the cited development. The repaired §14 attribution now agrees; §33 carries the authorised mathematical correction.

| Filed section | Design section | Comparison |
| --- | --- | --- |
| 1 | 1.1 | reworded |
| 2 | 1.2(a)–(b), Statement | reworded; general (c) added |
| 3 | 1.3 | reworded |
| 4 | 1.4 | reworded |
| 5 | 1.5 | reworded |
| 6 | 1.6 | reworded |
| 7 | 1.7 | reworded |
| 8 | 1.8 | reworded |
| 9 | 1.9 | reworded |
| 10 | 2.10 | reworded; exponent comparisons expanded |
| 11 | 2.11 | reworded |
| 12 | 2.12 | reworded |
| 13 | 2.13 | reworded; conditional hypotheses retained |
| 14 | 2.14 | reworded; momentum level 5 and pages level 6 restored |
| 15 | 2.15 | reworded |
| 16 | 3.16 | reworded |
| 17 | 3.17 | reworded |
| 18 | 3.18 | reworded |
| 19 | 3.19 | reworded |
| 20 | 4.20 | reworded |
| 21 | 4.21 | reworded |
| 22 | 4.22 | reworded; R02 requests additional general forms |
| 23 | 4.23 | reworded |
| 24 | 4.24 | reworded |
| 25 | 4.25 | reworded |
| 26 | 4.26 | reworded |
| 27 | 4.27 | reworded |
| 28 | 5.28 | reworded |
| 29 | 5.29 and 5.36 | moved: theorem separated, statement retained |
| 30 | 5.30(a)–(e) | reworded |
| 31 | 5.31 | reworded |
| 32 | 5.32 | reworded |
| 33 | 5.33 | corrected: F05; filed cart Stock omitted OffBook and PrismAPI, now both explicit |
| 34 | 5.34 | reworded |
| 35 | 5.35 | reworded comparison |

## Not verifiable

- No design-stage Lean elaboration is available. No acceptance file, imports, elaborated binders or successful tactic probes are certified.
- The external formal development was read, not rebuilt or audited for axioms. Closed proof bodies were inspected at the sampled declarations; their presence is not a fresh kernel check of the entire repository.
- The full repository-wide contents of OAI26lib were not retrieved as a contents listing. Arrangement was compared through the opened formal modules and the manuscripts' contents/sections. The target's layers combine several modules and follow their actual prerequisites; no exhaustive conclusion about the repository's entire selection and arrangement is claimed.
- Unchanged, unsampled source locators outside the additional passages listed above are not independently certified line by line by this round. Their mathematical statements and supplier uses were read; this is distinct from opening every formal-source proof.
- The downstream-only reference to GlobalAndLocalRegistersPartV §6.16(d) could not be resolved to a supplied design head. Its filed text, §16(d), does state the delivery construction and its Layer 6 placement. The delivery class consumed here is available in GlobalAndLocalRegisters §5.15(d); no missing premise is inferred from this downstream publication-stage limitation.

Automatic checks set aside as false positives: none. The zero gate counts do not replace manual resolution of the board designs.

Source independence: 20 target passages compared with 3 sources; no copied nonmathematical prose or reused table/figure identified. OAI26lib has the largest share, 37 of 53 explicit source-key references, including conventions and references. The manuscript contents and opened module dependencies do not give a one-to-one chapter sequence for the five layers: objects → premises/menus → supplies → stock is forced by their cited inputs. The complete formal-repository contents comparison remains unverified.

Research link: OpenAI (2026), OAI26TSF Theorems 8.19 and 15.1, connects supply and stock estimates to simultaneous divisibility and interpolation at retained places. OAI26BSD Proposition 3.43 concerns uniform arithmetic interpolation. This rests on the opened source passages, not independent verification of the final arithmetic assemblies.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

## Source issues

- none

## For the human reviewers

- The complete OAI26lib repository contents were not retrieved; arrangement was compared using the opened modules and manuscript contents/sections. The complete-repository selection and arrangement comparison remains untested.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3f5083cd4f3253d4f5534fd200e0f33eb6a82cad", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
